#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(10, "MPI I/O", "MPI I/O")

本章讨论 MPI 的 I/O 支持，它旨在缓解并行文件访问中固有的问题。首先探讨这些问题。这在一定程度上取决于你运行的是哪种并行计算机。可能遇到以下一些硬件场景：

- 在工作站网络中，每个节点有单独磁盘和文件系统。
- 在许多集群上有一个*共享文件系统*，表现得如同每个进程都能访问每个文件。
- 集群节点可能有也可能没有私有文件系统。

基于此，甚至在谈到 MPI I/O 之前，也有以下可能策略：

- 一个进程用 `MPI_Gather` 收集所有数据并写出。这至少有三处问题：收集消耗网络带宽；根进程可能需要大量内存；集中写入是瓶颈。
- 没有共享文件系统时，可以让每个进程创建唯一文件，运行后再合并。这使 I/O 对称，但收集所有文件是瓶颈。
- 即使在共享文件系统上，这种方法也可行，但会给文件系统带来很大压力，后处理可能很繁重。
- 使用共享文件系统时，每个进程打开同一个已有文件读取，并使用各自文件指针取得自己的唯一数据，完全没问题。
- ……但让每个进程打开同一文件输出可能不是好主意。例如两个进程试图在文件尾写入时，可能需要同步它们以及文件系统刷写。

因此 MPI 提供一组例程，使大量进程能读写单个文件，并给每个进程定义良好的数据访问位置。这些位置可对源数据（内存中）和目标数据（磁盘上）使用 MPI 派生数据类型。于是在一次对通信器集合的调用中，每个进程都可以访问内存中不连续的数据，并把它放到磁盘上不连续的位置。

也有专门的文件 I/O 库，如 hdf5、netcdf 或 silo。但它们常常给文件添加后处理应用难以理解的头部信息。用 MPI I/O，你可以完全控制写入文件的内容。（查看文件的有用工具是 Unix 实用程序 `od`。）

#notebox("TACC", [本地临时文件系统], [
每个节点有私有 `/tmp` 文件系统（通常是闪存），可以向其写文件。注意：
- 这些磁盘与共享文件系统分离，不必担心文件服务器压力。
- 临时文件系统在作业结束后会被清空，因此必须在作业脚本中做后处理。
- 本地磁盘容量相当有限；具体数值见用户指南。
])

== 文件处理

MPI 有文件数据类型 `MPI_File`。它有点像传统文件句柄：有打开、关闭、读/写和定位操作。但传统文件处理在并行中意味着每个进程一个句柄，而这里的句柄是集合的：MPI 进程表现得像共享一个文件句柄。

用 `MPI_File_open` 打开文件。该例程是集合的，即使只有某些进程会用读写调用访问文件。类似地，`MPI_File_close` 也是集合的。

#notebox("MPL", [文件打开], [
文件是 `mpl::file` 类型的对象。可以用默认构造函数加 `open` 方法，或在构造函数中打开文件：
```cpp
// filewrite.cxx
mpl::file mpifile
  (comm_world,"filewrite.dat",
   mpl::file::access_mode::create | mpl::file::access_mode::write_only
   );
mpifile.close();
```
- 打开失败会抛出 `mpl::io_failure` 异常；其 `what` 方法给出错误字符串。拷贝和拷贝赋值构造函数已删除。
])

#notebox("Python", [文件打开是类方法], [
注意打开文件的语法略不寻常：
```c
mpifile = MPI.File.Open(comm,filename,mode)
```
虽然文件是在通信器上打开的，它却是 `MPI.File` 类的类方法，而不是通信器对象的方法。通信器作为参数传入。
])

文件访问模式：

- `MPI_MODE_RDONLY`：只读；
- `MPI_MODE_RDWR`：读写；
- `MPI_MODE_WRONLY`：只写；
- `MPI_MODE_CREATE`：文件不存在时创建；
- `MPI_MODE_EXCL`：创建已存在文件时出错；
- `MPI_MODE_DELETE_ON_CLOSE`：关闭时删除文件；
- `MPI_MODE_UNIQUE_OPEN`：文件不会在其他地方被*并发*打开；
- `MPI_MODE_SEQUENTIAL`：只能顺序访问文件；
- `MPI_MODE_APPEND`：把所有文件指针的初始位置设为文件末尾。

这些模式可以相加或按位或。

一个小例子：

```c
// filewrite.c
MPI_File mpifile;
MPI_File_open
  (comm,"filewrite.dat",
   MPI_MODE_CREATE | MPI_MODE_WRONLY,MPI_INFO_NULL,
   &mpifile);
MPI_File_write_at
  (mpifile,/* offset: */ procno*sizeof(int),
   &procno,1, MPI_INT,MPI_STATUS_IGNORE);
MPI_File_close(&mpifile);
```
```text
Finished: all 4 correct
octal dump:
0000000    000000  000000  000001  000000  000002  000000  000003  000000
0000020
```

可以用 `MPI_File_delete` 删除文件。

缓冲区可以用 `MPI_File_sync` 刷新，这是集合调用。

== 文件读写

打开和关闭之间的基本文件操作是类似 POSIX 的非集合调用：

- `MPI_File_seek`。`whence` 参数可以是：
  - `MPI_SEEK_SET`：指针设为 offset；
  - `MPI_SEEK_CUR`：指针设为当前位置加 offset；
  - `MPI_SEEK_END`：指针设为文件末尾加 offset。
- `MPI_File_write`：把指定数据写到当前文件视图指定的位置。写入的项目数在 `MPI_Status` 参数中返回；该参数其他字段未定义。若文件以 `MPI_MODE_SEQUENTIAL` 打开则不能使用。
  - 如果所有进程在同一逻辑时刻执行写，最好使用集合调用 `MPI_File_write_all`。
- `MPI_File_read`：尝试从当前文件视图指定的位置读取指定数据。读取的项目数在 `MPI_Status` 中返回；其他字段未定义。若以 `MPI_MODE_SEQUENTIAL` 打开则不能使用。
  - 如果所有进程在同一逻辑时刻执行读，最好使用集合调用 `MPI_File_read_all`。

为了线程安全，最好组合定位和读写操作：

- `MPI_File_read_at`：组合读和定位。集合变体为 `MPI_File_read_at_all`。
- `MPI_File_write_at`：组合写和定位。集合变体为 `MPI_File_write_at_all`；见第10.2.2节。

并行文件的读写与发送接收相当类似：

- 进程使用预定义数据类型或派生数据类型描述数组中的哪些元素写入文件或从文件读取；
- 最简单情况下，用偏移读写数据，或先执行 seek；
- 也可以设置*文件视图*，明确描述文件中涉及哪些元素。

#notebox("MPL", [文件写入], [
存在名字显然对应的例程：
```cpp
mpifile.write_at
  ( /* offset: */ procno*sizeof(int),
    /* data: */ procno );
```
还有 `read`、`write`、`iread`、`iwrite`、`read_at`、`write_at`、`iread_at`、`iwrite_at`、`read_all`、`write_all`、`iread_all`、`iwrite_all`、`read_ordered`、`write_ordered`、`iread_ordered`、`iwrite_ordered`、`read_shared`、`write_shared`、`iread_shared`、`iwrite_shared`、`read_at_all`、`write_at_all`、`iread_at_all`、`iwrite_at_all`、`read_all_begin`、`write_all_begin`、`read_all_end`、`write_all_end`、`read_at_all_begin`、`write_at_all_begin`、`read_at_all_end`、`write_at_all_end`、`read_ordered_begin`、`write_ordered_begin`、`read_ordered_end`、`write_ordered_end`。
])

=== 非阻塞读写

就像有阻塞和非阻塞发送一样，也有非阻塞写和读：`MPI_File_iwrite`、`MPI_File_iread`，以及它们的集合版本 `MPI_File_iwrite_all`、`MPI_File_iread_all`。还有 `MPI_File_iwrite_at`、`MPI_File_iwrite_at_all`、`MPI_File_iread_at`、`MPI_File_iread_at_all`。

这些例程输出 `MPI_Request` 对象，随后可用 `MPI_Wait` 或 `MPI_Test` 测试。

非阻塞集合 I/O 的功能很像其他非阻塞集合操作（第3.11节）：如果所有进程完成了集合操作，请求就被满足。

还有分割集合操作，功能类似非阻塞集合 I/O，但使用请求/等待机制：`MPI_File_write_all_begin` / `MPI_File_write_all_end`（以及类似的 `MPI_File_read_all_begin` / `MPI_File_read_all_end`），后一个例程阻塞直到集合写/读结束。

还有 `MPI_File_iread_shared`、`MPI_File_iwrite_shared`。

=== 独立文件指针、连续写

在集合打开调用之后，每个进程持有一个*独立文件指针*，可以单独定位到共享文件中的某处。我们来探讨这种模式。

向文件写数据最简单的方式很像发送调用：用通常的计数/数据类型指定缓冲区，并给出文件中的目标位置。例程 `MPI_File_write_at` 用 `MPI_Offset` 类型参数以绝对方式给出位置，单位为字节。

#figbox("10.1", image("../figures/img/write-at-offset.png", width: 72%), [在偏移处写入])

#exercise-box("10.1", [
在每个进程上创建长度为 `nwords=3` 的缓冲区，并用 `MPI_File_write_at` 把这些缓冲区依次写入一个文件。（本练习骨架代码见 `blockwrite`。）
])

除了显式给出文件中的位置，还可以用 `MPI_File_seek` 定位文件指针，然后用 `MPI_File_write` 在指针位置写。写调用本身也会*推进文件指针*，因此写连续元素不需要额外用 `MPI_SEEK_CUR` 定位。

#exercise-box("10.2", [
重写练习10.1的代码，用一个循环，每次迭代只向文件写一个项目。注意不需要显式推进文件指针。
])

#exercise-box("10.3", [
构造一个文件，包含连续整数 $0, dots, W P$，其中 $W$ 为某整数，$P$ 为进程数。每个进程 $p$ 写数 $p, p+W, p+2W, dots$。用一个循环，每次迭代：
+ 用 `MPI_File_write` 写一个数；
+ 用 `MPI_File_seek` 和 `MPI_SEEK_CUR` 推进文件指针。
])

=== 文件视图

前面的写方式足以在文件中写简单的连续块。不过也可以访问文件中不连续的区域，这要用 `MPI_File_set_view`。该调用是集合的，即使并非所有进程都访问文件。

- 位移参数 `disp` 以字节计，可在进程间不同。在磁带或网络流等顺序文件上设置位移没有意义；对这些可以使用 `MPI_DISPLACEMENT_CURRENT`。
- `etype` 描述文件的数据类型，必须在所有进程上相同。
- `filetype` 描述该进程如何看待文件，可在进程间不同。
- `datarep` 字符串可以取：`native`（磁盘数据格式与内存中完全相同）；`internal`（磁盘数据用 MPI 实现所用的内部格式）；`external`（用 XDR 可移植数据格式）。
- `info` 参数是 `MPI_Info` 对象或 `MPI_INFO_NULL`。文件 info 见第15.3.1.3节。（设置该对象的辅助工具见 T3PIO。）

```c
// scatterwrite.c
MPI_File_set_view
  (mpifile,
   offset,MPI_INT,scattertype,
   "native",MPI_INFO_NULL);
```

#figbox("10.2", image("../figures/img/write-at-view.png", width: 72%), [在视图处写入])

#exercise-box("10.4", [
（本练习骨架代码见 `viewwrite`。）用与练习10.1相同的方式写文件，但现在使用 `MPI_File_write`，并使用 `MPI_File_set_view` 设置决定数据写到何处的视图。
])

把视图设为派生数据类型可以得到非常有创意的效果。

#figbox("10.3", image("../figures/img/write-at-derived.png", width: 72%), [在派生类型处写入])

#notebox("Fortran", [偏移量字面量], [
在 Fortran 中必须确保位移参数的 `kind` 为 `MPI_OFFSET_KIND`。特别地，不能把字面量零 `0` 作为位移；应使用 `0_MPI_OFFSET_KIND`。
])

更多例程：`MPI_File_set_size`、`MPI_File_get_size`、`MPI_File_preallocate`、`MPI_File_get_view`。

=== 共享文件指针

可以让文件指针在打开文件所用通信器的所有进程间共享（因而相同）。该文件指针用 `MPI_File_seek_shared` 设置。随后有两组读写例程：

- 独立访问用 `MPI_File_read_shared` 和 `MPI_File_write_shared`。非阻塞变体为 `MPI_File_iread_shared` 和 `MPI_File_iwrite_shared`。
- 集合访问用 `MPI_File_read_ordered` 和 `MPI_File_write_ordered`，它们按 rank 升序执行操作。

共享文件指针要求所有进程使用相同视图。此外，这些操作效率较低，因为需要维护共享指针。

== 一致性

一个进程可以读取另一个进程先前写入的数据。为此当然需要施加时间顺序，例如使用 `MPI_Barrier`，或从写进程向读进程发送零字节消息。

然而文件还需要声明为*原子的*：`MPI_File_set_atomicity`。

== 常量

`MPI_SEEK_SET` 过去叫 `SEEK_SET`，会与 C++ 库冲突。不得不这样规避：

```text
make CPPFLAGS="-DMPICH_IGNORE_CXX_SEEK -DMPICH_SKIP_MPICXX"
```

等等。

== 错误处理

默认情况下 MPI 使用 `MPI_ERRORS_ARE_FATAL`，因为并行错误几乎无法恢复。但文件处理错误不那么严重：如果找不到文件，可以放弃该操作。因此文件操作的默认错误处理程序是 `MPI_ERRORS_RETURN`。

默认 I/O 错误处理程序可以分别用 `MPI_File_get_errhandler` 和 `MPI_File_set_errhandler` 查询和设置，传入 `MPI_FILE_NULL` 作为参数。

== 复习问题

#exercise-box("10.5", [
判断：SLURM 作业结束后，你可以从登录节点复制写入 `/tmp` 的文件。
])
#exercise-box("10.6", [
判断：文件视图（`MPI_File_set_view`）用于：
- 把 MPI 派生类型写入文件；没有它们只能写连续缓冲区；
- 防止集合写中的冲突；独立写不需要它们。
])
#exercise-box("10.7", [
序列 `MPI_File_seek_shared`、`MPI_File_read_shared` 可以通过做哪些改动由 `MPI_File_seek`、`MPI_File_read` 替代？
])
