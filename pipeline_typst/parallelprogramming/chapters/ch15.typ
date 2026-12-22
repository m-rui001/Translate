#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(15, "MPI 杂项专题", "MPI miscellaneous topics")

== 应用二进制接口（ABI）

从 MPI 4 起，MPI 有应用二进制接口（ABI），它规定：

- 不透明句柄对象的内存布局；
- 整数常量的值；
- 其他需要定义 ABI 的方面。

ABI 版本可以：

- 通过编译期常量 `MPI_ABI_VERSION` 和 `MPI_ABI_SUBVERSION` 获得；
- 通过查询函数 `MPI_Abi_get_version` 获得主版本和次版本（不支持时返回 `-1`）。

关于 ABI 的更多信息可通过 `MPI_Abi_get_info` 获取，它返回（指向）`MPI_Info` 对象。ABI info 对象至少包含以下预定义键：

- `mpi_aint_size`：`MPI_Aint` 的字节大小；
- `mpi_count_size`：`MPI_Count` 的字节大小；
- `mpi_offset_size`：`MPI_Offset` 的字节大小。

=== 头文件与库

ABI 必须用头文件 `mpi.h` 实现，实现标准 ABI 的库必须命名为 `mpi_abi`，加上任意前缀和/或后缀，例如 `libmpi_abi.so`。

== 版本管理

有许多查询版本的例程。

*MPI 标准版本*可以通过：

- 编译期参数 `MPI_VERSION` 和 `MPI_SUBVERSION`；
- 函数 `MPI_Get_version`（可在任何时刻调用）获得。

#notebox("Python", [MPI 版本], [
有函数可用于版本和次版本，也有显式参数：
```python
## version.py
print(MPI.Get_version())
print(MPI.VERSION)
print(MPI.SUBVERSION)
```
```text
(3, 1)
3
1
```
])

*MPI 库版本*只能通过函数 `MPI_Get_library_version` 获得，它返回长度至多 `MPI_MAX_LIBRARY_VERSION_STRING` 的字符串。

从 MPI 5 起，MPI 有定义好的 ABI；见第15.1节。其版本和次版本可以用 `MPI_Abi_get_version` 和 `MPI_Abi_get_info` 查询。

== 上下文信息、属性等

=== Info 对象

某些 MPI 例程可以接受 `MPI_Info` 对象（文件见第15.3.1.3节，窗口见第9.5.5节）。它们包含键值对，可提供依赖系统或实现的信息。

Info 对象可以用 `MPI_Info_create` 创建，用 `MPI_Info_free` 删除；有一个名为 `MPI_INFO_ENV` 的 info 对象由 `MPI_Init` 或 `MPI_Init_thread` 创建；见第15.3.1.1节。

随后用 `MPI_Info_set` 设置键，用 `MPI_Info_get` 查询。注意 `get` 例程的输出不是分配来的：它是传入的缓冲区。键的最大长度由参数 `MPI_MAX_INFO_KEY` 给出。可以用 `MPI_Info_delete` 从 info 对象删除键。

Info 对象有直接的复制操作：`MPI_Info_dup`。

还可以用 `MPI_Info_get_nkeys` 查询 info 对象中的键数，之后用 `MPI_Info_get_nthkey` 依次查询键。

标记为 `In` 或 `Inout` 参数的 info 对象在该例程返回前被解析。这意味着在非阻塞例程中它们可以立即释放，不同于发送缓冲区等。

#notebox("MPI-4", [带空终止符的 Info], [
例程 `MPI_Info_get` 和 `MPI_Info_get_valuelen` 对 C 语言空终止符不够健壮。因此它们已弃用，应替换为 `MPI_Info_get_string`，它总是返回空终止字符串。
```c
int MPI_Info_get_string
   (MPI_Info info, const char *key,
    int *buflen, char *value, int *flag)
```
])

#notebox("MPL", [Info 对象], [
`mpl` 命名空间中有 `info` 对象：
```c
mpl::info infoobject; // default constructor
```
示例方法：
```c
void set(const std::string &key, const std::string &value);
[[nodiscard]] std::optional<std::string> value(const std::string &key) const;
```
])

==== 环境信息

对象 `MPI_INFO_ENV` 是预定义的，包含：

- `command`：执行的程序名。
- `argv`：命令的空格分隔参数。
- `maxprocs`：启动的最大 MPI 进程数。
- `soft`：允许的处理器数量值。
- `host`：主机名。
- `arch`：体系结构名。
- `wdir`：MPI 进程的工作目录。
- `file`：指定额外信息的文件名。
- `thread_level`：如果在程序开始执行前请求，则为请求的线程支持级别。

注意这些是请求值；运行程序可能具有更低的线程支持。

==== 通信器和窗口信息

MPI 内建可以把信息附加到*通信器*和*窗口*上，使用调用 `MPI_Comm_get_info`、`MPI_Comm_set_info`、`MPI_Win_get_info`、`MPI_Win_set_info`。

用 `MPI_Comm_dup` 复制通信器不会复制 info；要把信息传播到副本，可用 `MPI_Comm_dup_with_info`（第7.2节）。

==== 文件信息

`MPI_Info` 对象可以传给以下文件例程：

- `MPI_File_open`
- `MPI_File_set_view`
- `MPI_File_set_info`（集合的）。相反例程是 `MPI_File_get_info`。

MPI 2 标准中定义了以下键：

- `access_style`：一个或多个 `read_once`、`write_once`、`read_mostly`、`write_mostly`、`sequential`、`reverse_sequential`、`random` 的逗号分隔列表；
- `collective_buffering`：true 或 false，启用或禁用集合 I/O 操作上的缓冲；
- `cb_block_size`：集合缓冲的块大小，整数，单位字节；
- `cb_buffer_size`：集合缓冲的缓冲区大小，整数，单位字节；
- `cb_nodes`：集合缓冲中使用的 MPI 进程数，整数；
- `chunked`：描述用子数组访问的多维数组维度的逗号分隔整数列表，从最高有效维开始（C 中第 1 维，Fortran 中最后一维）；
- `chunked_item`：指定每个数组项大小的逗号分隔列表，单位字节；
- `chunked_size`：指定分块所用子数组大小的逗号分隔列表；
- `file_perm`：创建时的 UNIX 文件权限，八进制；
- `io_node_list`：要使用的 I/O 节点的逗号分隔列表；
- `nb_proc`：预期同时访问文件的进程数，整数；
- `num_io_nodes`：要使用的 I/O 节点数，整数；
- `striping_factor`：文件应跨过的 I/O 节点/设备数量，整数；
- `striping_unit`：条带大小，整数，单位字节。

#notebox("MPI-4", [内存对齐], [
- `mpi_minimum_memory_alignment`：分配内存的对齐。
])

此外还可以存在特定于文件系统的键。

=== 属性

一些运行时（或依赖安装）的值可以通过 `MPI_Comm_set_attr` 和 `MPI_Comm_get_attr`（针对通信器），或 `MPI_Win_get_attr`、`MPI_Type_get_attr` 作为属性获得。（MPI 2 例程 `MPI_Attr_get` 已弃用。）flag 参数有两个作用：

- 返回是否找到了属性；
- 如果入口时设为 false，则忽略 value 参数，例程只测试键是否存在。

返回值参数很微妙：虽然声明为 `void*`，它实际上是 `void*` 指针的地址。

```c
// tags.c
int tag_upperbound;
void *v; int flag=1;
ierr = MPI_Comm_get_attr(comm,MPI_TAG_UB,&v,&flag);
tag_upperbound = *(int*)v;
```
```python
## tags.py
tag_upperbound = comm.Get_attr(MPI.TAG_UB)
if procid==0:
    print("Determined tag upperbound: {}".format(tag_upperbound))
```

属性有：

- `MPI_TAG_UB`：*标签值*的上界（下界为零）。注意 `MPI_TAG_UB` 是键，不是实际上界！该值至少为 32767。
- `MPI_HOST`：主机进程的 rank（若存在），否则为 `MPI_PROC_NULL`。标准没有定义主机意味着什么，甚至没定义是否应该有一个。从 MPI 4.1 起弃用。
- `MPI_IO`：具有常规 I/O 能力的进程 rank。同一通信器中的进程可能返回不同值。如果返回 `MPI_ANY_SOURCE`，所有 rank 都能执行 I/O。
- `MPI_WTIME_IS_GLOBAL`：布尔变量，表示时钟是否同步。

还有：

- `MPI_UNIVERSE_SIZE`：可以创建的进程总数。如果主机列表大于初始启动的进程数，它可以大于 `MPI_COMM_WORLD` 的大小。见第8.1节。
- `MPI_APPNUM`：若 MPI 以 MPMD 模式使用（第15.11.4节），或使用 `MPI_Comm_spawn_multiple`（第8.1节），该属性报告我们是第几个程序。

#notebox("Fortran", [属性查询], [
Fortran 没有这种双重间接寻址。属性值立即返回为 `MPI_ADDRESS_KIND` 类型的整数：
```fortran
!! tags.F90
  logical :: flag
  integer(KIND=MPI_ADDRESS_KIND) :: attr_v,tag_upperbound
  call MPI_Comm_get_attr(comm,MPI_TAG_UB,attr_v,flag,ierr)
  tag_upperbound = attr_v
        print '("Determined tag upperbound: ",i9)', tag_upperbound
```
])
#notebox("Python", [Universe 大小], [
`mpi4py.MPI.UNIVERSE_SIZE`。
])

=== 创建新的键值属性

用 `MPI_Comm_create_keyval`、`MPI_Type_create_keyval`、`MPI_Win_create_keyval` 创建键值。用该键通过 `MPI_Comm_set_attr`、`MPI_Type_set_attr`、`MPI_Win_set_attr` 设置新属性。用 `MPI_Comm_delete_attr`、`MPI_Type_delete_attr`、`MPI_Win_delete_attr` 删除属性。

这使用函数类型 `MPI_Comm_attr_function`。复制通信器时会复制该函数；见第7.2节。用 `MPI_Comm_free_keyval` 释放。

=== 处理器名

可以用 `MPI_Get_processor_name` 查询处理器主机名。不同处理器 rank 的这个名字不必唯一。

必须传入字符串存储：字符数组至少 `MPI_MAX_PROCESSOR_NAME` 个字符长。名字实际长度在 `resultlen` 参数中返回。

=== Python 实用函数

#notebox("Python", [实用函数], [
```text
## util.py
print(f"Configuration:\n{mpi4py.get_config()}")
print(f"Include dir:\n{mpi4py.get_include()}")
```
通过 macports 安装 Python 的 Mac OS X：
```text
Configuration:
{'mpicc': '/opt/local/bin/mpicc-mpich-mp'}
Include dir:
/opt/local/Library/Frameworks/Python.framework/Versions/3.8/lib/python3.8/site-packages/mpi4py/include
```
Intel 编译器和本地安装的 Python：
```text
Configuration:
{'mpicc': '/opt/intel/compilers_and_libraries_2020.4.304/linux/mpi/intel64/bin/mpicc',
 'mpicxx': '/opt/intel/compilers_and_libraries_2020.4.304/linux/mpi/intel64/bin/mpicxx',
 'mpifort': '/opt/intel/compilers_and_libraries_2020.4.304/linux/mpi/intel64/bin/mpif90',
 'mpif90': '/opt/intel/compilers_and_libraries_2020.4.304/linux/mpi/intel64/bin/mpif90',
 'mpif77': '/opt/intel/compilers_and_libraries_2020.4.304/linux/mpi/intel64/bin/mpif77'}
Include dir:
/opt/apps/intel19/impi19_0/python3/3.9.2/lib/python3.9/site-packages/mpi4py/include
```
])

== 错误处理

正常程序中的错误已经很难处理，并行程序中的错误更难。这是因为除了单个可执行文件可能出错的一切（浮点错误、内存访问违规）之外，现在还多出多个可执行文件之间错误交互产生的错误。

一些可能出错的例子：

- MPI 错误：MPI 例程可能因多种原因提前退出，例如接收的数据远超缓冲区容量。这类错误以及上面提到的更常见类型通常导致整个执行终止。也就是说，如果可执行文件的一个实例退出，MPI 运行时会杀死其他所有实例。
- 死锁和其他挂起执行：有多种场景进程各自不退出，而都在等待彼此。例如两个进程都在等待对方的消息，这可以用非阻塞调用缓解。另一种场景是程序逻辑错误导致一个进程等待比发送给它的更多消息（包括非阻塞消息）。

虽然 MPI 实现最好返回错误，但并非总是可能。因此，某些场景——无论是提供某些过程参数，还是执行某序列过程调用——被简单标记为“错误”，而错误调用之后 MPI 的状态未定义。

=== 错误码

有一组错误码。它们都是正整数，而 `MPI_SUCCESS` 为零。任何内建错误码的最大值为 `MPI_ERR_LASTCODE`。用户自定义错误码都大于它。

- `MPI_ERR_ARG`：参数无效，且未被其他错误码覆盖。
- `MPI_ERR_BUFFER`：缓冲区指针无效；通常意味着提供了空指针。
- `MPI_ERR_COMM`：无效通信器。常见错误是在调用中使用空通信器。
- `MPI_ERR_COUNT`：计数参数无效，通常由负计数值导致；零通常是有效计数。
- `MPI_ERR_INTERN`：检测到 MPI 内部错误。
- `MPI_ERR_IN_STATUS`：返回状态数组的函数至少有一个状态的 `MPI_ERROR` 字段不是 `MPI_SUCCESS`。见第4.3.3节。
- `MPI_ERR_INFO`：无效 info 对象。
- `MPI_ERR_NO_MEM`：`MPI_Alloc_mem` 在内存耗尽时返回。
- `MPI_ERR_OTHER`：发生错误；用 `MPI_Error_string` 获取更多信息；见第15.4.2.3节。
- `MPI_ERR_PORT`：无效端口；适用于 `MPI_Comm_connect` 等。
- `MPI_ERR_PROC_ABORTED`（MPI-4）：进程试图与已中止的进程通信时返回。
- `MPI_ERR_RANK`：指定了无效源或目标 rank。有效 rank 为 $0,dots,s-1$，其中 $s$ 是通信器大小，或 `MPI_PROC_NULL`，或接收操作的 `MPI_ANY_SOURCE`。
- `MPI_ERR_SERVICE`：`MPI_Unpublish_name` 中的无效服务；第8.2.3节。

=== 错误处理

MPI 库有处理它检测到的错误的通用机制：可以为特定 MPI 对象指定错误处理程序。

- 最常见的是与通信器关联：`MPI_Comm_set_errhandler`（同样可用 `MPI_Comm_get_errhandler` 获取）；
- 其他可能：`MPI_File_set_errhandler`、`MPI_File_call_errhandler`、`MPI_Session_set_errhandler`、`MPI_Session_call_errhandler`（MPI-4）、`MPI_Win_set_errhandler`、`MPI_Win_call_errhandler`。

#remark-box([
例程 `MPI_Errhandler_set` 已弃用，由 MPI 2 变体 `MPI_Comm_set_errhandler` 替代。
])

一些类型为 `MPI_Errhandler` 的处理程序是预定义的（`MPI_ERRORS_ARE_FATAL`、`MPI_ERRORS_ABORT`、`MPI_ERRORS_RETURN`；见下文），但也可以用 `MPI_Errhandler_create` 定义自己的，之后用 `MPI_Errhandler_free` 释放。

默认情况下 MPI 使用 `MPI_ERRORS_ARE_FATAL`，文件操作除外；见第10.5节。

#notebox("Python", [错误策略], [
处理错误的策略可以通过 `mpi4py.rc` 对象设置（第2.2.2节）：
```c
mpi4py.rc.errors # default: "exception"
```
可用级别有 `exception`、`default`、`fatal`。
])

==== 中止

默认行为——整个运行中止——等价于代码有如下调用：

```c
MPI_Comm_set_errhandler(MPI_COMM_WORLD,MPI_ERRORS_ARE_FATAL);
```

处理程序 `MPI_ERRORS_ARE_FATAL` 虽然与通信器关联，却导致整个应用中止。

#notebox("MPI-4", [通信器中止], [
处理程序 `MPI_ERRORS_ABORT`（MPI 4）中止指定通信器中的进程。
])

==== 返回

另一个简单可能是指定 `MPI_ERRORS_RETURN`：

```c
MPI_Comm_set_errhandler(MPI_COMM_WORLD,MPI_ERRORS_RETURN);
```

这使错误码返回给用户，让你有机会编写处理错误返回值的代码；见下一节。

==== 打印错误

如果使用 `MPI_Errhandler` 值 `MPI_ERRORS_RETURN`，可以把返回码与 `MPI_SUCCESS` 比较并打印调试信息：

```c
int ierr;
ierr = MPI_Something();
if (ierr!=MPI_SUCCESS) {
    // print out information about what your programming is doing
    MPI_Abort();
}
```

例如：

```text
Fatal error in MPI_Waitall:
See the MPI_ERROR field in MPI_Status for the error code
```

然后可以取回状态的 `MPI_ERROR` 字段，并用 `MPI_Error_string` 打印错误字符串，最大长度 `MPI_MAX_ERROR_STRING`：

```c
MPI_Comm_set_errhandler(MPI_COMM_WORLD,MPI_ERRORS_RETURN);
ierr = MPI_Waitall(2*ntids-2,requests,status);
if (ierr!=0) {
   char errtxt[MPI_MAX_ERROR_STRING];
   for (int i=0; i<2*ntids-2; i++) {
     int err = status[i].MPI_ERROR;
     int len=MPI_MAX_ERROR_STRING;
     MPI_Error_string(err,errtxt,&len);
     printf("Waitall error: %d %s\n",err,errtxt);
   }
   MPI_Abort(MPI_COMM_WORLD,0);
}
```

可以处理错误的一种情况是 *MPI 文件 I/O*：如果输出文件权限错误，代码可能不写数据继续，或写入临时文件。

MPI 运算符（`MPI_Op`）不返回错误码。出错时它们调用 `MPI_Abort`；如果错误处理程序是 `MPI_ERRORS_RETURN`，错误码可能被静默忽略。

可以用 `MPI_Comm_create_errhandler` 创建自己的错误处理程序，然后用 `MPI_Comm_set_errhandler` 安装。可以用 `MPI_Comm_get_errhandler` 取回错误处理程序。

#notebox("MPL", [通信器错误处理程序], [
MPL 没有设置错误处理程序的例程。应使用 `native_handle` 方法取回内嵌的通信器。
])

=== 定义自己的 MPI 错误

可以定义行为像 MPI 错误的自定义错误。例如，写一个拒绝发送零大小数据的发送例程。

定义新错误的第一步是用 `MPI_Add_error_class` 定义错误类：

```c
int nonzero_class;
MPI_Add_error_class(&nonzero_class);
```

这个错误号大于内建错误码的上界 `MPI_ERR_LASTCODE`。属性 `MPI_LASTUSEDCODE` 记录最后发出的值。

然后用 `MPI_Add_error_code` 在这个类中定义新错误码，并可用 `MPI_Add_error_string` 添加错误字符串：

```c
int nonzero_code;
MPI_Add_error_code(nonzero_class,&nonzero_code);
MPI_Add_error_string(nonzero_code,"Attempting to send zero buffer");
```

随后可以用这个错误码调用错误处理程序。例如，要有一个不发送零大小消息的包装发送例程：

```c
// errorclass.c
int MyPI_Send( void *buffer,int n,MPI_Datatype type, int target,int tag,MPI_Comm comm) {
  if (n==0)
    MPI_Comm_call_errhandler( comm,nonzero_code );
   MPI_Ssend(buffer,n,type,target,tag,comm);
  return MPI_SUCCESS;
};
```

这里使用了与通信器关联的默认错误处理程序，但可以用 `MPI_Comm_create_errhandler` 设置不同的。

测试例子：

```c
for (int msgsize=1; msgsize>=0; msgsize--) {
  double buffer;
  if (procno==0) {
    printf("Trying to send buffer of length %d\n",msgsize);
    MyPI_Send(&buffer,msgsize,MPI_DOUBLE, 1,0,comm);
    printf(".. success\n");
  } else if (procno==1) {
    MPI_Recv (&buffer,msgsize,MPI_DOUBLE, 0,0,comm,MPI_STATUS_IGNORE);
  }
}
```
```text
Trying to send buffer of length 1
.. success
Trying to send buffer of length 0
Abort(1073742081) on node 0 (rank 0 in comm 0):
Fatal error in MPI_Comm_call_errhandler: Attempting to send zero buffer
```

== Fortran 问题

MPI 通常用 C 编写，如果你用 *Fortran* 编程呢？

与 *Fortran90 类型*对应的 MPI 类型见第6.2.2.1节。

=== 假定形状数组

使用非连续数据（例如 `A(1:N:2)`）在 MPI 调用中曾是个问题，尤其是非阻塞调用。那时最好把数据复制到连续数组。这在 MPI 3 中已修复。

- Fortran 例程与 C 例程签名相同，只是多一个整数错误参数。
- Fortran 中 `MPI_Init` 调用没有命令行参数；需要单独处理它们。
- 例程 `MPI_Sizeof` 只在 Fortran 中提供，它提供 C/C++ 运算符 `sizeof` 的功能。

=== 防止编译器优化

Fortran 编译器可以通过重排指令积极优化，这可能在 MPI 代码中导致错误行为。在序列中：

```c
call MPI_Isend( buf, ..., request )
call MPI_Wait(request)
print *,buf(1)
```

wait 调用不涉及缓冲区，所以编译器可以把它翻译成：

```c
call MPI_Isend( buf, ..., request )
register = buf(1)
call MPI_Wait(request)
print *,register
```

可以通过 Fortran 2018 机制防止这点。首先缓冲区应声明为 `asynchronous`：

```c
<type>,Asynchronous :: buf
```

并引入：

```c
IF (.NOT. MPI_ASYNC_PROTECTS_NONBLOCKING) &
    CALL MPI_F_SYNC_REG( buf )
```

如果 `MPI_ASYNC_PROTECTS_NONBLOCKING` 为 true，则对 `MPI_F_sync_reg` 的调用会在编译期被移除。

== 进展

异步进展的概念描述的是：当应用忙于其他事情时，MPI 消息仍在网络中继续前进。

问题在于，与直接的 `MPI_Send` 和 `MPI_Recv` 调用不同，这种通信通常不能卸载到网卡，因此需要不同机制。

这可以有多种方式：

- 计算节点可能有专用通信处理器。Intel Paragon 就是这种设计；现代多核处理器是这一想法更高效的实现。
- MPI 库可能为通信处理保留一个核心或线程。这依赖实现；见下面 Intel MPI 信息。
- 保留一个核心，或让一个线程处于持续忙等待自旋循环，会占用代码可能的性能。为此，Ruhela 等人提出用 pthreads 信号唤醒进展线程。
- 没有这种专用资源时，应用可以通过偶尔调用 `MPI_Iprobe` 等轮询例程来强制 MPI 取得进展。

#remark-box([
`MPI_Probe` 调用在精神上（即使功能不完全相同）有点像 `MPI_Test`。但它们对进展的行为不同。引用标准：

`MPI_Probe` 和 `MPI_Iprobe` 的 MPI 实现需要保证进展：如果某进程已发出对 `MPI_Probe` 的调用，并且某进程启动了与该探测匹配的发送，那么 `MPI_Probe` 调用将返回。

换句话说：探测会使 MPI 取得进展。另一方面，

如果请求所标识的操作已完成，对 `MPI_Test` 的调用返回 `flag = true`。

换句话说，如果已经取得进展，那么测试会报告完成，但测试本身不会导致完成。
])

类似问题也出现在被动目标同步中：源进程可能挂起，直到目标进程进行 MPI 调用。

以下命令强制进展：`MPI_Win_test`、`MPI_Request_get_status`。

#notebox("Intel", [异步进展], [
只在 Intel MPI 库的 `release_mt` 和 `debug_mt` 版本中可用。把 `I_MPI_ASYNC_PROGRESS` 设为 1 启用异步进展线程，用 `I_MPI_ASYNC_PROGRESS_THREADS` 设置进展线程数。

见 https://software.intel.com/en-us/mpi-developer-guide-linux-asynchronous-progress-control 和 https://software.intel.com/en-us/mpi-developer-reference-linux-environment-variables-for-asynchronous-progress-control
])

进展问题与 `MPI_Test`、`MPI_Request_get_status`、`MPI_Win_test` 有关。

== 容错

处理器并非完全可靠，因此可能有一个“坏掉”：由于软件或硬件原因变得无响应。对 MPI 程序而言，这意味着无法向它发送数据，任何涉及它的集合操作都会挂起。能处理这种情况吗？能，但需要一些编程。

首先，一个可能的 MPI 错误返回码（第15.4节）是 `MPI_ERR_COMM`，当通信器中某个处理器不可用时可能返回。你可能想捕获这个错误，并向程序添加一个“替换处理器”。为此可以使用 `MPI_Comm_spawn`（详见第8.1节）。但这需要改变程序设计：包含新进程的通信器不属于旧的 `MPI_COMM_WORLD`，所以最好一开始就把代码组织成一组跨通信器。

== 性能、工具与剖析

本书大部分讨论 MPI 库的功能。有时一个问题可以有不止一种解法，这时我们会想哪一种最高效。本节明确讨论性能。先讲两个仅仅关于测量性能的小节。

=== 计时

MPI 有一个墙钟计时器 `MPI_Wtime`，给出从过去某时刻起的秒数。（注意 Fortran 调用中没有错误参数。）

```c
double t;
t = MPI_Wtime();
for (int n=0; n<NEXPERIMENTS; n++) {
  // do something;
}
t = MPI_Wtime()-t; t /= NEXPERIMENTS;
```

计时器分辨率为 `MPI_Wtick`。

#notebox("MPL", [计时], [
计时例程 `wtime`、`wtick` 和 `wtime_is_global` 是环境方法：
```c
double 	mpl::environment::wtime ();
double 	mpl::environment::wtick ();
bool mpl::environment::wtime_is_global ();
```
])

并行计时是个棘手问题。例如大多数集群没有中央时钟，所以不能把一个进程上的起止时间与另一个进程上的关联。可以这样测试全局时钟 `MPI_WTIME_IS_GLOBAL`：

```c
int *v,flag;
MPI_Attr_get( comm, MPI_WTIME_IS_GLOBAL, &v, &flag );
if (mytid==0) printf("Time synchronized? %d->%d\n",flag,*v);
```

通常你不必担心计时器起点：在事件前后调用它并相减。

```c
t = MPI_Wtime();
// something happens here
t = MPI_Wtime()-t;
```

如果在单处理器上执行，你会得到相当可靠的计时，只是需要减去计时器开销。这是测量计时器开销的通常方法：

```c
t = MPI_Wtime();
// absolutely nothing here
t = MPI_Wtime()-t;
```

==== 全局计时

然而，如果尝试给并行应用计时，你很可能会得到每个进程不同的时间，因此需要取平均或最大值。另一个方法是用 `MPI_Barrier` 的*栅栏*同步处理器：

```c
MPI_Barrier(comm)
t = MPI_Wtime();
// something happens here
MPI_Barrier(comm)
t = MPI_Wtime()-t;
```

#exercise-box("15.1", [
这个方案也有一些开销。你会如何测量它？
])

==== 局部计时

现在假设你想测量单次发送的时间。不能在发送方启动时钟然后在接收方做第二次测量，因为两个时钟不必同步。通常做一次 ping-pong：

```c
if ( proc_source ) {
  MPI_Send( /* to target */ );
  MPI_Recv( /* from target */ );
else if ( proc_target ) {
  MPI_Recv( /* from source */ );
  MPI_Send( /* to source */ );
}
```

无论做哪种计时，知道计时器精度都很有用。例程 `MPI_Wtick` 给出最小可能的计时增量。如果发现计时结果太接近这个 `tick`，就需要找更好的计时器（对 CPU 测量有周期精确的计时器），或者增加运行时间，例如增加数据量。

=== 简单剖析

#remark-box([
本节描述引入 MPI 工具接口之前的 MPI 剖析。工具接口见第14章。
])

MPI 允许你编写自己的剖析接口。为此，每个例程 `MPI_Something` 都调用实际工作的例程 `PMPI_Something`。现在你可以编写自己的 `MPI_...` 例程，在其中调用 `PMPI_...`，并插入自己的剖析调用。

#figbox("15.1", image("../figures/img/pmpi.png", width: 70%), [MPI 与 PMPI 例程的调用层次])

见图15.1。

默认情况下，MPI 例程定义为 *弱链接符号*，作为 PMPI 例程的同义词。在 gcc 情况下：

```text
#pragma weak MPI_Send = PMPI_Send
```

#figbox("15.2", image("../figures/img/pmpi-trace.png", width: 82%), [一个栈回溯，显示 `PMPI` 调用])

如图15.2所示，通常只有 `PMPI` 例程出现在栈回溯中。

=== 面向性能的编程

我们概述一些与性能有关的问题。

*急切限制*：短的阻塞消息用比长消息更简单的机制处理。什么算“短”的限制称为急切限制（第4.1.4.2节），你可以通过提高其值来调优代码。但注意，一个进程可能为每一个其他进程都有容纳急切发送的缓冲区，这可能消耗可用内存。

*阻塞与非阻塞*：*阻塞与非阻塞*通信问题有点似是而非。虽然非阻塞通信允许隐藏延迟，但不能把它看作阻塞发送的替代品，因为用阻塞调用替代非阻塞调用通常会导致死锁。不过，即使你使用非阻塞通信只是为了避免死锁或串行化（第4.1.4.3节），也要记住通信与计算重叠的可能性。这也引向下一点。反过来看，在带阻塞发送的代码中，即使结构上并非必需，使用非阻塞也可能获得更好性能。

*进展*：如果用户代码在做不涉及 MPI 的标量工作，MPI 不会神奇地在后台活动。如第15.6节所述，有多种方式确保延迟隐藏真正发生。

*持久发送*：如果同一对进程之间涉及同一缓冲区的通信定期发生，可以建立持久通信。见相应小节。

*缓冲*：MPI 使用内部缓冲区，从用户数据复制到这些缓冲区可能影响性能。例如派生类型（第6.3节）通常不能直接流式通过网络（需要特殊硬件支持），所以先被复制。有点令人惊讶的是，缓冲通信（第5.5节）并没有帮助。也许 MPI 实现者因为这种模式很少使用而没有优化它。这个问题在 [10] 中有广泛研究。

*图拓扑与邻域集合操作*：负载均衡和通信最小化在不规则应用中很重要。有专门程序（ParMetis、Zoltan），PETSc 等库也可能提供方便的访问。在图拓扑声明（第11.2节）中，MPI 可以重排进程，这可用于支持这类活动。在使用邻域集合操作时，它也有助于更好的消息排序。

*网络问题*：到目前为止的讨论假设网络是数据的完美通道。但存在端口设计问题，特别是*超订*会对性能产生不利影响。理想情况下可能设置例程避免，但在超级计算机集群的实际运行中，来自不同用户作业的网络争用或消息冲突很难避免。

*卸载与加载*：网卡*设计*有不同哲学：Mellanox 作为网卡制造商，相信把网络活动卸载到 NIC；Intel 作为处理器制造商，相信把活动“加载”到进程。两边都有论点。无论如何，要研究你的网络能力。

=== MPIR

MPIR 是用于进程获取和消息队列提取的非正式指定调试接口。

== 确定性

MPI 进程只在一定程度上同步，因此你可能想知道运行代码两次会得到相同结果有什么保证。需要考虑两种情况：首先，如果两次运行在不同数量处理器上，已经有数值问题；见相应小节。

那么限于同一组处理器上的两次运行。在这种情况下，只要不使用 `MPI_ANY_SOURCE` 等通配符，MPI 就是确定性的。形式上，MPI 消息是“不超车”的：同一发送者-接收者对之间的两条消息按顺序到达。实际上它们可能不按顺序到达：它们在用户程序中按顺序被*匹配*。如果第二条消息比第一条小得多，它在底层传输层中可能实际更早到达。

非确定性的另一个来源是混合计算；见第45.1节。

== 处理器同步的微妙之处

阻塞通信涉及两个相关处理器之间复杂的对话。处理器一说“我有这么多数据要发；你有空间吗？”，处理器二回答“有；发吧”，随后处理器一执行实际发送。这种来回（技术上称握手）带来一定通信开销。因此，网络硬件有时对小消息省去握手，只是直接发送，知道另一个进程有用于这种场合的小缓冲区。

这种策略有一个奇怪的副作用：按 MPI 规范应当死锁的代码却没有死锁。实际上，你可能被自己的编程错误保护了！当然，如果随后运行更大的问题，小消息变得大于阈值，死锁会突然出现。于是你发现自己处于错误只在大问题上显现的境地，而大问题通常更难调试。此时把每个 `MPI_Send` 替换为 `MPI_Ssend` 会强制握手，即使对小消息也一样。

反过来，有时你可能想避免大消息上的握手。MPI 的解决方案是：`MPI_Rsend`（“就绪发送”）例程立即发送数据，但需要接收方为此准备好。如何保证接收进程准备好？例如可以这样做（这使用非阻塞例程，见第4.2.1节）：

```c
if ( receiving ) {
  MPI_Irecv()   // post nonblocking receive
  MPI_Barrier() // synchronize
else if ( sending ) {
  MPI_Barrier() // synchronize
  MPI_Rsend()   // send data fast
```

当到达栅栏时，接收已经投递，所以可以安全地进行就绪发送。然而全局栅栏不是好主意。相反，你只需同步涉及的两个进程。

#exercise-box("15.2", [
给出一个方案的伪代码，通过交换阻塞零大小消息同步两个进程。
])

== Shell 交互

MPI 程序不是直接从 shell 运行，而是通过 ssh 隧道启动。简要讨论其影响。

=== 标准输入

让 MPI 进程与环境交互并不完全直接。例如，shell 输入重定向可能不工作：

```text
mpiexec -n 2 mpiprogram < someinput
```

相反，使用只有一个参数的脚本 `programscript`：

```text
#!/bin/bash
mpirunprogram < $1
```

并并行运行：

```text
mpiexec -n 2 programscript someinput
```

=== 标准输出与错误

MPI 进程的 stdout 和 stderr 流通过 ssh 隧道返回。因此它们可以像 `mpiexec` 的 *stdout/err* 一样被捕获。

```c
// outerr.c
fprintf(stdout,"This goes to std out\n");
fprintf(stderr,"This goes to std err\n");
```

变量名依赖实现；对于 mpich 及其衍生版本（如 Intel MPI），它是 `PMI_RANK`。（有类似的 `PMI_SIZE`。）

如果你只对显示 rank 感兴趣：

- `srun` 有选项 `--label`。

=== 进程状态

`MPI_Abort` 的返回码作为 `mpiexec` 的进程状态返回。运行：

```c
// abort.c
if (procno==nprocs-1)
  MPI_Abort(comm,37);
```

作为：

```text
mpiexec -n 4 ./abort ; \
echo "Return code from ${MPIRUN} is <<$$?>>"
```

得到：

```text
TACC:  Starting up job 3760534
TACC:  Starting parallel tasks...
application called MPI_Abort(MPI_COMM_WORLD, 37) - process 3
TACC:  MPI job exited with code: 37
TACC:  Shutdown complete. Exiting.
Return code from ibrun is <<37>>
```

=== 多程序启动

如果 MPI 应用由子应用组成，即真正的 MPMD 运行，通常有两种启动方式。（一旦启动，每个进程可以用 `MPI_APPNUM` 取回它属于哪个应用。）

第一种可能是作业启动器 `mpiexec`、`mpirun` 或本地变体接受多个可执行文件：

```text
mpiexec spec0 [ : spec1 [ : spec2 : ... ] ]
```

没有这种机制时，第15.11.1节的脚本也可用于实现 MPMD 运行。我们让脚本启动若干程序之一，并利用 MPI rank 在环境中已知这一点；见第15.11.2节。

使用脚本 `mpmdscript`，它并行运行：

```text
mpiexec -n 25 mpmdscript
```

== 剩余专题

=== MPI 常量

MPI 有许多内建*常量*，它们并不都具有相同行为。

- 有些是*编译期*常量，例如 `MPI_VERSION` 和 `MPI_MAX_PROCESSOR_NAME`。因此它们可用于数组大小声明，甚至在 `MPI_Init` 之前。
- 有些是*链接期*常量，其值由 MPI 初始化得到，例如 `MPI_COMM_WORLD`。这类符号（包括所有预定义句柄）可用于初始化表达式。
- 有些链接期符号不能用于初始化表达式，例如 `MPI_BOTTOM` 和 `MPI_STATUS_IGNORE`。

对于符号，二进制实现未定义。例如 `MPI_COMM_WORLD` 的类型是 `MPI_Comm`，但该类型的实现未规定。

完整列表见 MPI 3.1 标准附录 A。

以下是编译期常量：`MPI_MAX_PROCESSOR_NAME`、`MPI_MAX_LIBRARY_VERSION_STRING`、`MPI_MAX_ERROR_STRING`、`MPI_MAX_DATAREP_STRING`、`MPI_MAX_INFO_KEY`、`MPI_MAX_INFO_VAL`、`MPI_MAX_OBJECT_NAME`、`MPI_MAX_PORT_NAME`、`MPI_VERSION`、`MPI_SUBVERSION`。

#notebox("Fortran", [仅 Fortran 的编译期常量], [
`MPI_STATUS_SIZE`（Fortran 2008 支持后不再需要；见相应内容）、`MPI_ADDRESS_KIND`、`MPI_COUNT_KIND`、`MPI_INTEGER_KIND`、`MPI_OFFSET_KIND`、`MPI_SUBARRAYS_SUPPORTED`、`MPI_ASYNC_PROTECTS_NONBLOCKING`。
])

以下是链接期常量：`MPI_BOTTOM`、`MPI_STATUS_IGNORE`、`MPI_STATUSES_IGNORE`、`MPI_ERRCODES_IGNORE`、`MPI_IN_PLACE`、`MPI_ARGV_NULL`、`MPI_ARGVS_NULL`、`MPI_UNWEIGHTED`、`MPI_WEIGHTS_EMPTY`。

其他常量：`MPI_PROC_NULL` 及其他 `..._NULL` 常量、`MPI_ANY_SOURCE`、`MPI_ANY_TAG`、`MPI_UNDEFINED`、`MPI_BSEND_OVERHEAD`、`MPI_KEYVAL_INVALID`、`MPI_LOCK_EXCLUSIVE`、`MPI_LOCK_SHARED`、`MPI_ROOT`。

（本节受 http://blogs.cisco.com/performance/mpi-outside-of-c-and-fortran 启发。）

=== 取消消息

第4.3.1节展示了一个主从例子，主进程以任意顺序接受工作者消息。这里展示一个稍复杂的例子，只需要第一个完成任务的结果。于是我们用 `MPI_ANY_SOURCE` 作为源发出 `MPI_Recv`。当结果到来时，把其源广播给所有进程。所有其他工作者然后用这一信息通过 `MPI_Cancel` 操作取消它们的消息。

```c
// cancel.c
fprintf(stderr,"get set, go!\n");
if (procno==nprocs-1) {
  MPI_Status status;
  MPI_Recv(dummy,0,MPI_INT, MPI_ANY_SOURCE,0,comm,
                  &status);
  first_tid = status.MPI_SOURCE;
  MPI_Bcast(&first_tid,1,MPI_INT, nprocs-1,comm);
  fprintf(stderr,"[%d] first msg came from %d\n",procno,first_tid);
} else {
  float randomfraction = (rand() / (double)RAND_MAX);
  int randomwait = (int) ( nprocs * randomfraction );
  MPI_Request request;
  fprintf(stderr,"[%d] waits for %e/%d=%d\n",
	   procno,randomfraction,nprocs,randomwait);
  sleep(randomwait);
  MPI_Isend(dummy,0,MPI_INT, nprocs-1,0,comm,
                   &request);
  MPI_Bcast(&first_tid,1,MPI_INT, nprocs-1,comm
                  );
  if (procno!=first_tid) {
    MPI_Cancel(&request);
    fprintf(stderr,"[%d] canceled\n",procno);
  }
}
```

取消操作之后仍需调用 `MPI_Request_free`、`MPI_Wait` 或 `MPI_Test` 以释放请求对象。

`MPI_Cancel` 操作是局部的，因此不能用于*非阻塞集合操作*或单边传输。

#remark-box([
从 MPI 3.2 起，取消发送已弃用。
])

=== ShMem 中单边通信的起源

Cray T3E 有一个名为 shmem 的库，提供一种共享内存。它没有真正的全局地址空间，而是支持保证在处理器间相同、且保证占据内存中相同位置的变量。变量可以用“对称”pragma 或指令声明为共享；其值可以用 `shmem_get` 和 `shmem_put` 调用取回或设置。

== 文献

在线资源：

- MPI 1 完整参考：http://www.netlib.org/utk/papers/mpi-book/mpi-book.html
- 官方 MPI 文档：http://www.mpi-forum.org/docs/
- 所有 MPI 例程列表：http://www.mcs.anl.gov/research/projects/mpi/www/www3/

MPI 教程书：

- 一些原作者写的 Using MPI [13]。

例子：计算 pi、Mandelbrot 集。
