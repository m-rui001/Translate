#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(1, "使用 MPI 入门", "Getting started with MPI")

本章将介绍分布式内存编程的主要工具——MPI（Message Passing Interface，消息传递接口）库。MPI 库大约包含 250 个例程，其中许多你可能永远用不到。由于本书是教材而非参考手册，我们将聚焦于重要概念，并给出每个概念下的重要例程。这里学到的内容应当足以应对大多数常见用途。建议你手边备一份参考文档，以便在需要某个专门例程或查阅所用例程的细节时使用。

#sec("1.1", "分布式内存与消息传递")

最简单的分布式内存机器，是由网络线缆连接起来的一批独立计算机的集合。事实上，这种结构有一个名字：Beowulf 集群。从这种配置可以看出，每个处理器都可以运行独立的程序，并拥有自己的内存，不能直接访问其他处理器的内存。MPI 的魔力就在于，它让同一个可执行文件的多个实例同时运行，使它们彼此知晓，并能通过网络交换数据。

MPI 之所以成为集群高性能计算的有力工具，原因之一是它非常显式：程序员可以控制处理器之间数据移动的许多细节。因此，有能力的程序员可以用 MPI 写出非常高效的代码。但代价是，程序员必须把许多事情事无巨细地写清楚。正因如此，人们有时把 MPI 称为“并行编程的汇编语言”。如果这听起来吓人，请放心，情况并没有那么糟。你完全可以用最基础的知识快速上手 MPI，只在必要时再使用更复杂的工具。

MPI 受到程序员欢迎的另一个原因，是它不要求你学习一门新语言：它是一个库，可以接入 C/C++ 或 Fortran；甚至有面向 Python 和 Java 的绑定（本书不介绍 Java）。不过，这并不意味着给现有的串行程序“加上并行”就是一件简单的事。把一个串行程序改成 MPI 版本需要相当大的重写，肯定比为本书后面介绍的 OpenMP 共享内存并行化要费力。

MPI 也很容易安装：有免费的实现可供下载，能安装在任意类 Unix 操作系统的计算机上，即使那台机器并不是并行计算机。当然，如果你在超级计算机集群上工作，那里很可能已经预装了针对该机器网络调优过的 MPI。

#sec("1.2", "历史")

在 1993—1994 年 MPI 标准制定之前，分布式内存计算有许多库，而且往往由各厂商平台专有。MPI 统一了进程间通信机制。进程管理（如 PVM 中的做法）或并行 I/O 等其他特性当时被省略了，后来的标准版本逐步纳入了其中许多特性。

由于 MPI 是由众多学术界和工业界参与者共同设计的，它很快成为一项标准。少数前 MPI 时代的软件包，例如 Charmpp [18]，至今仍在使用，因为它们支持一些 MPI 中不存在的机制。

#sec("1.3", "基本模型")

这里概述使用 MPI 的两种最常见场景。第一种场景中，用户在一台交互式机器上工作，该机器能通过网络访问若干主机（通常是一个工作站网络），如图 1.1 所示。

#figbox("1.1", fig-interactive(), [交互式 MPI 使用方式。])

用户输入 `mpiexec`#footnote[另一个命令变体是 `mpirun`；你所在集群可能采用不同的机制。] 命令，并提供以下信息：

- 涉及的主机数量；
- 主机名（可能写在主机文件中）；
- 其他参数，例如是否包含当前交互主机；
- 随后给出程序名及其参数。

随后，`mpiexec` 程序与每台主机建立 `ssh` 连接，并把足够的信息发给它们，使各主机能够找到彼此。所有处理器的输出都经由 `mpiexec` 程序管道转发，显示在交互控制台上。

第二种场景（图 1.2）中，用户准备一个包含命令的批处理作业脚本，当批处理调度器为该作业分配若干主机后，这些命令就会运行。

#figbox("1.2", fig-batch(), [批处理 MPI 使用方式。])

此时批处理脚本中包含 `mpiexec` 命令，或者 `ibrun` 之类的变体；主机文件会在作业启动时动态生成。由于作业运行时用户可能并未登录，所有屏幕输出都会写入输出文件。

可以看到，在两种场景中，并行程序都是由 `mpiexec` 命令以 SPMD（Single Program Multiple Data，单程序多数据）方式启动的：所有主机执行同一个程序。当然，不同主机也可以执行不同的程序，但本书不讨论这种情况。

某些 MPI 安装或特定网络还可能带有专有的选项和环境变量。

- mpich 及其衍生物（例如 Intel MPI 或 Cray MPI）提供了 `mpiexec` 选项，详见 \#link("https://www.mpich.org/static/docs/v3.1/www1/mpiexec.html")[https://www.mpich.org/static/docs/v3.1/www1/mpiexec.html]。

#sec("1.4", "编译与运行 MPI 程序")

MPI 是一个库，由 C/C++ 或 Fortran 等普通编程语言编写的程序调用。编译这类程序时，可以使用常规编译器：

```text
gcc -c my_mpi_prog.c -I/path/to/mpi.h
gcc -o my_mpi_prog my_mpi_prog.o -L/path/to/mpi -lmpich
```

然而，不同体系结构之间 MPI 库的名字可能不同，这使得编写可移植的 makefile 变得困难。因此，MPI 通常会在编译器调用外面包一层 shell 脚本，分别称为 `mpicc`、`mpicxx` 和 `mpif90`，对应 C、C++ 和 Fortran。

```text
mpicc -c my_mpi_prog.c
mpicc -o my_mpi_prog my_mpi_prog.o
```

如果你想知道 `mpicc` 实际做了什么，通常有一个选项可以打印出它的定义。例如在装有 clang 编译器的 Mac 上：

```text
$$ mpicc -show
clang -fPIC -fstack-protector -fno-stack-check -Qunused-arguments -g3 -O0 \
  -Wno-implicit-function-declaration -Wl,-flat_namespace -Wl,-commons,use_dylibs \
  -I/Users/eijkhout/Installation/petsc/petsc-3.16.1/macx-clang-debug/include \
  -L/Users/eijkhout/Installation/petsc/petsc-3.16.1/macx-clang-debug/lib -lmpi -lpmpi
```

#remark-box([在 OpenMPI 中，这些命令默认是二进制可执行文件；如果在配置时传入 `--enable-script-wrapper-compilers` 选项，也可以把它们变成 shell 脚本。])

MPI 程序可以在许多不同的体系结构上运行。显然，你的目标（至少是梦想）是在拥有十万个处理器和高速网络的集群上运行代码；但也许你只有一个使用普通以太网的小集群，或者你正坐在飞机上，手边只有一台笔记本。在上述所有情形下，MPI 程序都能运行——当然，要在可用内存的限制之内。

其工作方式是：你不直接启动自己的可执行文件，而是借助一个通常名为 `mpiexec` 或类似名称的程序，由它连接所有可用的处理器，并在那里启动你的程序。因此，如果你的集群有一千个节点，`mpiexec` 可以在每个节点上启动一份程序；如果你只有一台笔记本，它也可以在其中启动几个实例。后一种情况下性能当然不会太好，但至少可以测试代码的正确性。

#notebox("Python", [运行 mpi4py 程序], [
  先加载 TACC 提供的 Python 环境：

  ```text
  module load python
  ```

  然后这样运行：

  ```text
  ibrun python-mpi yourprogram.py
  ```
])

#sec("1.5", "语言绑定")

#subsec("1.5.1", "C")

MPI 库本身是用 C 写的。不过，标准非常谨慎地区分 MPI 例程与其 *C 绑定*。事实上，从 MPI-4 开始，对许多例程存在两种绑定，取决于你希望使用 4 字节整数还是更大的整数。详见第 6.4 节，尤其是第 6.4.1 节。

#subsec("1.5.2", "C++（包括 MPL）")

*C++ 绑定*曾经在标准中定义过，但后来被宣布弃用，并在 MPI-3 标准中被正式移除。因此，在 C++ 中使用 MPI 时，需要包含

```c
#include <mpi.h>
```

然后调用 C API。

boost 库有自己的 MPI 版本，但似乎已不再继续开发。最近一个致力于地道 C++ 风格支持的项目是 MPL（Message Passing Library），见 \#link("https://github.com/rabauke/mpl")[https://github.com/rabauke/mpl]。本书第 57.4 节给出了 MPL 注释与命令的索引。

#notebox("MPL", [注释格式], [MPL 是一个仅含头文件的 C++ 库。本书中关于 MPL 用法的注释将以此形式标出。])

#subsec("1.5.3", "Fortran")

#notebox("Fortran", [Fortran 注释的格式], [专门针对 Fortran 的注释将以此形式标出。])

传统上，MPI 的 *Fortran 绑定*看起来与 C 绑定非常相似，只是每个例程最后多一个错误返回参数。你会发现许多 Fortran 的 MPI 代码都遵循这一约定。

不过，MPI-3 标准建议：提供 Fortran 接口的 MPI 实现应当提供名为 `mpi_f08` 的模块，供 Fortran 程序使用。该模块带来以下改进：

- MPI 例程获得了一个可选的末尾错误参数。
- 使用 `mpi_f08` 模块会带来一些可见影响，主要涉及此前以 `Integer` 声明的“MPI 数据类型”（如 `MPI_Comm`）现在变成了 Fortran 的派生类型 `Type`。详见以下各节：通信器第 7.1 节，数据类型第 6.1 节，Info 第 15.3.1 节，Op 第 3.10.2 节，Request 第 4.2.1 节，Status 第 4.3 节，Window 第 9.1 节。
- `mpi_f08` 模块解决了以前 *Fortran90 绑定*中的一个问题：Fortran90 是强类型语言，不能像 C/C++ 那样把 `void*` 当作发送和接收缓冲区的地址来传递参数。以前的解决方案是为每种数据类型提供独立例程，并在 MPI 模块中提供 `Interface` 块。如果你请求了一个不存在的版本，编译器会给出类似下面的消息：

```text
There is no matching specific subroutine for this generic subroutine call [MPI_Send]
```

详情见 \#link("http://mpi-forum.org/docs/mpi-3.1/mpi31-report/node409.htm")[http://mpi-forum.org/docs/mpi-3.1/mpi31-report/node409.htm]。

#subsec("1.5.4", "Python")

#notebox("Python", [Python 注释], [专门针对 Python 的注释将以此形式标出。])

`mpi4py` 包 [6, 5] 提供的 *Python 绑定*并非由 MPI 标准委员会定义，而是 Lisandro Dalcin 个人的工作成果。

从某种意义上说，Python 接口是最优雅的。它使用了面向对象技术，例如对象上的方法，以及大量默认参数。

Python 绑定值得注意的一点是，许多通信例程都有两种变体：

- 一种可以发送任意 Python 对象，这类例程的名称是小写的，例如 `bcast`；
- 另一种发送 NumPy 对象，这类例程的名称类似 `Bcast`，其语法可能略有不同。

第一种版本看起来更“pythonic”，写起来更容易，还能发送 Python 对象，但效率明显较低，因为数据需要用 `pickle` 打包和解包。一条常识性的建议是：在代码的性能关键部分使用 NumPy 接口，而只在初始化阶段处理复杂操作时使用 pythonic 接口。

`mpi4py` 代码可以通过 Swig 或转换例程与其他语言交互。NumPy 中的数据既可以指定为简单对象，也可以写成 `[data, (count,displ), datatype]` 的形式。

#subsec("1.5.5", "如何阅读例程签名")

在本书的 MPI 部分，我们会给出例程的参考语法，通常包括：

- 语义：例程名、参数列表及其含义。
- C 语法：例程在 `mpi.h` 文件中的定义。
- Fortran 语法：带参数的例程定义，并标明输入/输出。
- Python 语法：例程名、所属类，以及哪些参数是可选的。

这些“例程签名”看起来像代码，但它们并不是代码！下面说明如何解读它们。

#subsubsec("1.5.5.1", "C")

MPI 中典型的 C 例程规范如下：

```c
int MPI_Comm_size(MPI_Comm comm,int *nprocs)
```

这表示：

- 例程返回一个 `int` 参数。严格来说，你应当把返回值与 `MPI_SUCCESS` 比较（所有错误码见第 15.4.1 节）：

```c
MPI_Comm comm = MPI_COMM_WORLD;
int nprocs;
int errorcode;
errorcode = MPI_Comm_size( MPI_COMM_WORLD,&nprocs);
if (errorcode!=MPI_SUCCESS) {
  printf("Routine MPI_Comm_size failed! code=%d\n",
         errorcode);
  return 1;
}
```

  不过，错误码几乎没有什么用处，程序也没有太多办法从错误中恢复。大多数人会这样调用例程：

```c
MPI_Comm_size( /* parameter ... */ );
```

  关于错误处理的更多内容，见第 15.4 节。

- 第一个参数的类型是 `MPI_Comm`。它不是 C 的内置数据类型，但行为与内置类型相似。MPI 中还有许多形如 `MPI_something` 的数据类型。因此你可以写：

```c
MPI_Comm my_comm =
    MPI_COMM_WORLD; // using a predefined value
MPI_Comm_size( comm, /* remaining parameters */ );
```

- 最后，还有一个“星号”参数。它表示例程需要的是地址，而不是值。通常你会这样写：

```c
MPI_Comm my_comm = MPI_COMM_WORLD; // using a predefined value
int nprocs;
MPI_Comm_size( comm, &nprocs );
```

  看到“星号”参数，通常意味着两种情况之一：例程有一个数组参数，或者例程会在内部设置某个变量的值。这里属于后一种情况。

#subsubsec("1.5.5.2", "Fortran")

Fortran 规范看起来像这样：

```fortran
MPI_Comm_size(comm, size, ierror)
Type(MPI_Comm), Intent(In) :: comm
Integer, Intent(Out) :: size
Integer, Optional, Intent(Out) :: ierror
```

或者，对于 Fortran 90 的旧式写法：

```fortran
MPI_Comm_size(comm, size, ierror)
INTEGER, INTENT(IN) :: comm
INTEGER, INTENT(OUT) :: size
INTEGER, OPTIONAL, INTENT(OUT) :: ierror
```

使用该例程的语法与这份规范很接近：

```fortran
Type(MPI_Comm) :: comm = MPI_COMM_WORLD
! legacy: Integer :: comm = MPI_COMM_WORLD
Integer :: comm = MPI_COMM_WORLD
Integer :: size,ierr
CALL MPI_Comm_size( comm, size ) ! without the optional ierr
```

- 大多数 Fortran 例程与对应的 C 例程具有相同的参数，只是它们都把错误码放在最后一个参数，而不是作为函数返回值。与 C 一样，你可以忽略错误码的值，但别忘了写上这个参数。
- 参数的类型在规范中给出。
- C 例程中形如 `MPI_Comm`、`MPI_Request` 等参数，在 Fortran 中是整数参数，有时是整数数组。

#subsubsec("1.5.5.3", "Python")

Python 的 MPI 接口使用类和对象。因此，像下面这样的规范：

```python
MPI.Comm.Send(self, buf, int dest, int tag=0)
```

应当这样解读：

- 首先需要 `MPI` 类：

```python
from mpi4py import MPI
```

- 接着需要一个 `Comm` 对象。通常使用预定义的通信器：

```python
comm = MPI.COMM_WORLD
```

- 关键字 `self` 表示实际的例程 `Send` 是 `Comm` 对象的方法，因此这样调用：

```python
comm.Send( .... )
```

- 单独列出的参数（如 `buf`）是位置参数；带有类型说明的参数（如 `int dest`）是关键字参数；给出了取值的参数（如 `int tag=0`）是可选的，其默认值已标明。因此，该例程的典型调用是：

```python
comm.Send(sendbuf,dest=other)
```

  其中发送缓冲区作为位置参数，目标进程作为关键字参数，可选的标签使用默认值。

有些 Python 例程是“类方法”，其规范中没有 `self` 关键字。例如：

```python
MPI.Request.Waitall(type cls, requests, statuses=None)
```

应当这样使用：

```python
MPI.Request.Waitall(requests)
```

#sec("1.6", "复习")

#review-box("1.1", [
  什么决定了 MPI 作业的并行度？

  1. 所运行集群的规模。
  2. 每个集群节点的核心数。
  3. MPI 启动程序（`mpiexec`、`ibrun` 等）的参数。
])

#review-box("1.2", [
  判断正误：笔记本的核心数，就是你能够启动的 MPI 进程数的上限。
])

#review-box("1.3", [
  下列语言是否有面向对象的 MPI 接口？在什么意义上？

  1. C
  2. C++
  3. Fortran2008
  4. Python
])
