#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(2, "MPI 专题：功能并行", "MPI topic: Functional parallelism")

#sec("2.1", "SPMD 模型")

MPI 程序大体上遵循 SPMD（Single Program Multiple Data，单程序多数据）模型：每个处理器运行同一个可执行文件。这个正在运行的可执行文件实例，我们称之为一个*进程*。

MPI 最初出现是在二十年前，那时“处理器”的含义很明确：它就是某人桌上的计算机，或者机架中的一台计算机。如果这台计算机属于某个网络化集群，我们就称它为一个节点。因此，运行 MPI 程序时，每个节点上有一个 MPI 进程；

#figbox("2.1", fig-node-old(), [20 世纪 90 年代中期的集群结构。])

如图 2.1 所示。当然，你也可以利用操作系统的分时机制在同一个处理器上运行多个进程，但那并不会带来额外的性能。

如今情况变得更复杂。你仍然可以把集群中的一台机器称为节点，但一个节点现在可能包含不止一块处理器芯片（有时称为插槽 socket），而每块处理器芯片很可能有多个*核心*。

#figbox("2.2", fig-node-hybrid(), [混合集群结构。])

图 2.2 展示了如何利用节点之间的 MPI，加上节点内部的共享内存编程系统来发掘这种结构。

不过，由于每个核心都可以像独立的处理器那样工作，你也可以在每个节点上运行多个 MPI 进程。对 MPI 而言，这些核心看起来就像过去那些完全独立的处理器。这就是图 2.3 所示的“纯 MPI”模型，本书本部分大多采用这种模型。（混合计算将在第 45 章讨论。）

#figbox("2.3", fig-node-pure(), [仅使用 MPI 的集群结构。])

这有点令人困惑：过去的处理器之所以需要 MPI 编程，是因为它们在物理上彼此分离；而现代处理器上的核心共享同一块内存，甚至共享部分缓存。在基本模式下，MPI 似乎忽略这一切：每个核心收到一个 MPI 进程，程序员无论另一个进程位于何处，都写同样的发送/接收调用。事实上，你无法立刻看出两个核心是在同一个节点上还是在不同节点上。当然，在实现层面，MPI 会根据核心位于同一插槽还是不同节点而采用不同的通信机制，因此你不必担心效率低下。

#remark-box([在少数情况下，你可能希望以 MPMD 模式而非 SPMD 模式运行。这既可以在操作系统层面实现（见第 15.11.4 节），也可以使用 `mpiexec` 机制的选项，或者使用 MPI 内置的进程管理（第 8 章）。如我所说，这只涉及少数情况。])

#sec("2.2", "启动与运行 MPI 进程")

SPMD 模型起初可能令人困惑。尽管只有一份源代码、编译成一个可执行文件，但并行运行却包含多个独立启动的 MPI 进程（启动机制见第 1.3 节）。

下面的练习旨在让你对这种“一份源码、多个进程”的配置建立直觉。第一个练习会让你看到，MPI 程序的启动机制启动的是彼此独立的副本；源代码中并没有哪句话写着“现在你变成并行了”。

#figbox("2.4", fig-hello-parallel(), [并行运行一个 hello world 程序。])

下面的练习说明了这一点。

#exercise-box("2.1", [
  编写一个不含任何 MPI 的“hello world”程序，并用下面的方式并行运行它：

  - `ibrun`
  - `mpiexec`
  - 或类似命令。

  解释输出结果。 （本练习的骨架代码见 `hello`。）
])

这个练习如图 2.4 所示。

#subsec("2.2.1", "头文件")

如果在程序文件中使用 MPI 命令，请务必包含正确的头文件：C/C++ 使用 `mpi.h`。

```c
#include "mpi.h" // for C
```

这些头文件的内部实现可能因 MPI 安装而异，因此不能把同一个源文件分别针对两个不同的 MPI 安装（即使使用同一台机器上的同一个编译器）编译在一起。

#notebox("Fortran", [MPI 模块], [
  在 Fortran 中使用 MPI 时，应使用 MPI 模块：

  ```fortran
  use mpi     ! pre 3.0
  use mpi_f08 ! 3.0 standard
  ```

  诸如大计数（第 6.4.2 节）之类的新语言特性只会出现在 `mpi_f08` 模块中，而不会出现在较早的机制里。

  自 MPI 4.1 起，头文件 `mpif.h` 已被弃用：某些安装可能仍支持它，但强烈不鼓励这样做。
])

#notebox("Python", [导入 mpi 模块], [
  最简单的方式是：

  ```python
  from mpi4py import MPI
  ```
])

#notebox("MPL", [头文件], [
  编译 MPL 程序时，在文件中添加一行：

  ```cpp
  #include <mpl/mpl.hpp>
  ```

  并在编译命令中添加头文件路径：

  ```text
  mpicxx -o mpiprog -I${MPL_LOCATION}/include mympiprog.cpp
  ```

  其中 `MPL_LOCATION` 取决于系统。

  在 CMake 中可以这样查找 MPL：

  ```cmake
  find_package( mpl )
  // this defines the target: mpl::mpl
  ```
])

#subsec("2.2.2", "初始化与结束")

每个（有用的）MPI 程序都必须先调用 `MPI_Init` 完成 MPI 初始化，并在程序结束使用 MPI 时调用 `MPI_Finalize`。不同语言的初始化调用有所不同。

在 C 中，可以传入 C 语言 main 程序的参数 `argc` 和 `argv`：

```c
int main(int argc,char **argv) {
    ....
    return 0;
}
```

（这些参数也可以传 `NULL`。）

Fortran（2008 之前）没有这种命令行参数处理，因此 `MPI_Init` 没有这些参数。

调用 `MPI_Finalize` 之后，就不能再调用 MPI 例程了（少数例外，例如 `MPI_Finalized`）。特别地，不能再次调用 `MPI_Init`。如果想再次初始化，可以使用会话（sessions）模型，见第 8.3 节。

#notebox("Python", [初始化/结束], [
  许多情况下不需要显式的初始化和结束调用：语句

  ```python
  from mpi4py import MPI
  ```

  会完成初始化；同样，程序结束时也会自动结束 MPI。

  不过，对于特殊情况，可以在导入 `mpi4py` 与导入 `mpi4py.MPI` 之间设置 `mpi4py.rc` 对象：

  ```python
  import mpi4py
  mpi4py.rc.initialize = False
  mpi4py.rc.finalize = False
  from mpi4py import MPI
  MPI.Init()
  # stuff
  MPI.Finalize()
  ```
])

#notebox("MPL", [初始化、结束], [
  没有初始化或结束调用。

  #impl-box[初始化在第一次调用 `mpl::environment` 方法（例如 `comm_world`）时完成。]
])

这看起来有点像在声明“这里是程序的并行部分”，但其实并非如此：整个代码仍然会被并行执行多次。

#exercise-box("2.2", [
  在代码中添加 `MPI_Init` 和 `MPI_Finalize` 命令。在代码中放三条不同的打印语句：一条在初始化之前，一条在初始化与结束之间，一条在结束之后。再次解释输出结果。
])

#remark-box([对于 MPI 加线程的混合编程，还有一个调用 `MPI_Init_thread`。见第 13.1 节。])

#subsubsec("2.2.2.1", "中止 MPI 运行")

除了标志 MPI 运行成功结束的 `MPI_Finalize` 之外，还可以用 `MPI_Abort` 强制异常结束。它会停止与该通信器关联的所有进程，不过许多实现会终止所有进程。参数 `value` 会返回给运行环境。

```c
// return.c
MPI_Abort(MPI_COMM_WORLD,17);
```

#subsubsec("2.2.2.2", "检测初始化/结束状态")

命令行参数 `argc` 和 `argv` 只保证传给进程 0，因此传递命令行信息的最好方式是通过广播（第 3.3.3 节）。

有少数命令允许在 `MPI_Init` 之前调用，例如 `MPI_Get_processor_name`。

如果 MPI 被用在库中，主程序可能已经初始化了 MPI。因此，可以用 `MPI_Initialized` 检查 `MPI_Init` 是否已经调用。

可以用 `MPI_Finalized` 检查 `MPI_Finalize` 是否已经调用。

#subsubsec("2.2.2.3", "关于本次运行的信息")

MPI 初始化之后，`MPI_INFO_ENV` 对象包含若干描述本次运行特定信息的键/值对；见第 15.3.1.1 节。

#subsubsec("2.2.2.4", "命令行参数")

`MPI_Init` 接收 `argc` 和 `argv` 的引用，原因如下：`MPI_Init` 会过滤掉传给 mpirun 或 `mpiexec` 的参数，从而减小 `argc` 的值并剔除部分 `argv` 参数。

另一方面，原本传给 `mpiexec` 的命令行参数会作为一组键/值对进入 `MPI_INFO_ENV` 对象；见第 15.3.1 节。

#sec("2.3", "处理器标识")

既然 MPI 作业中的所有进程都是同一个可执行文件的实例，你可能会以为它们执行的指令完全相同，那不会有多大用处。现在你将学习如何区分各个进程，使它们能够协同完成有用的工作。

#subsec("2.3.1", "处理器名称")

在下面的练习中，你将用 `MPI_Get_processor_name` 打印每个 MPI 进程的主机名，这是区分进程的第一种方法。该例程有一个字符缓冲区参数，需要由你分配。缓冲区的长度也会传入，返回时该参数会变为实际使用的长度。所需的最大长度是 `MPI_MAX_PROCESSOR_NAME`。

```c
// procname.c
int name_length = MPI_MAX_PROCESSOR_NAME;
char proc_name[name_length];
MPI_Get_processor_name(proc_name,&name_length);
printf("Process %d/%d is running on node <<%s>>\n",
       procid,nprocs,proc_name);
```

```text
make[3]: `procname' is up to date.
TACC:  Starting up job 4328411
TACC:  Starting parallel tasks...
This process is running on node <<c205-036.frontera.tacc.utexas.edu>>
...（共 10 行，分别来自 c205-036 与 c205-035 两个节点）
TACC:  Shutdown complete. Exiting.
```

（缓冲区分配过小不会导致运行时错误。）

#notebox("MPL", [处理器名称], [
  处理器名称是 environment 类的一个方法，示例见 `examples/mpi/mplprocname`。
])

#notebox("Fortran", [处理器名称], [
  分配一个长度合适的 `Character` 变量。长度参数的返回值可以帮助打印结果：

  ```fortran
  !! procname.F90
  Character(len=MPI_MAX_PROCESSOR_NAME) :: proc_name
  Integer :: len
  len = MPI_MAX_PROCESSOR_NAME
  call MPI_Get_processor_name(proc_name,len)
  print *,"Proc",procid,"runs on ",proc_name(1:len),"."
  ```

  ```text
   Proc           1 runs on c202-010.frontera.tacc.utexas.edu.
   Proc           3 runs on c202-011.frontera.tacc.utexas.edu.
   Proc           0 runs on c202-010.frontera.tacc.utexas.edu.
   Proc           2 runs on c202-011.frontera.tacc.utexas.edu.
  ```
])

#exercise-box("2.3", [
  使用命令 `MPI_Get_processor_name`，确认你能够在两个不同的节点上运行程序。

  TACC 节点的主机名格式为 `cRRR-CNN`，其中 RRR 是机架号，C 是机架中的机箱号，NN 是机箱内的节点号。同一机架内部的通信比机架之间更快！
])

#subsec("2.3.2", "通信器")

首先需要引入通信器的概念，它是对一组进程的抽象描述。目前你只需要知道存在 `MPI_Comm` 数据类型，以及有一个预定义的通信器 `MPI_COMM_WORLD`，它描述并行运行中涉及的所有进程。

在 C 这样的过程式语言中，*通信器*是一个*变量*，作为参数传给大多数例程：

```c
#include <mpi.h>
MPI_Comm comm = MPI_COMM_WORLD;
MPI_Send( /* stuff */ comm );
```

#notebox("Fortran", [通信器类型], [
  在 2008 之前的 Fortran 中，通信器是一个不透明的句柄，存放在 `Integer` 中。从 Fortran 2008 开始，通信器是派生类型：

  ```fortran
  use mpi_f08
  Type(MPI_Comm) :: comm = MPI_COMM_WORLD
  call MPI_Send( ... comm )
  ```
])

#notebox("Python", [通信器对象], [
  在面向对象语言中，通信器是一个*对象*；通常不把它传给例程，而是由通信器对象提供方法：

  ```python
  from mpi4py import MPI
  comm = MPI.COMM_WORLD
  comm.Send( buffer, target )
  ```
])

#notebox("MPL", [世界通信器], [
  声明通信器的一种朴素写法是：

  ```cpp
  // commrank.cxx
  mpl::communicator comm_world =
    mpl::environment::comm_world();
  ```

  即调用预定义的环境方法 `comm_world`。

  不过，如果该变量始终对应世界通信器，最好把它声明为 `const` 引用：

  ```cpp
  const mpl::communicator &comm_world =
    mpl::environment::comm_world();
  ```
])

#notebox("MPL", [通信器复制], [
  通信器类删除了拷贝赋值运算符，但提供了拷贝初始化：

  ```cpp
  // commcompare.cxx
  const mpl::communicator &comm =
    mpl::environment::comm_world();
  println( "same: {}",(comm==comm) );

  mpl::communicator copy =
    mpl::environment::comm_world();
  println( "copy: {}",(comm==copy) );

  mpl::communicator init = comm;
  println( "init: {}",(comm==init) );
  ```

  （分别输出 true/false/false。）

  #impl-box[拷贝初始化会执行一次 `MPI_Comm_dup`。]
])

#notebox("MPL", [传递通信器], [
  按引用传递通信器，以避免复制通信器：

  ```cpp
  // commpass.cxx
  // BAD! this does a MPI_Comm_dup.
  void comm_val( const mpl::communicator comm );

  // correct!
  void comm_ref( const mpl::communicator &comm );
  ```
])

关于通信器，你将在第 7 章学到更多内容。

#subsec("2.3.3", "进程与通信器属性：秩与大小")

为了区分通信器中的各个进程，MPI 提供两个调用：

1. `MPI_Comm_size` 报告总共有多少个进程；
2. `MPI_Comm_rank` 给出调用该例程的进程编号。

如果每个进程都执行 `MPI_Comm_size`，它们会得到相同的结果，即本次运行的总进程数。另一方面，如果每个进程都执行 `MPI_Comm_rank`，它们会得到不同的结果，即各自唯一的编号——一个从 0 到进程总数减 1 的整数。见图 2.5。

#figbox("2.5", fig-rank-parallel(), [打印进程秩的并行程序。])

换句话说，每个进程都能知道“我是总共 20 个进程中的第 5 号”。

#exercise-box("2.4", [
  编写一个程序，让每个进程打印一条报告自己编号和进程总数的消息：

  ```text
  Hello from process 2 out of 5!
  ```

  再编写这个程序的第二个版本，让每个进程打开一个唯一的文件并写入内容。（本练习的骨架代码见 `commrank`。）
])

#exercise-box("2.5", [
  编写一个程序，只让编号为 0 的进程报告进程总数。
])

在面向对象的 MPI 接口（即 `mpi4py` 和 MPL）中，`MPI_Comm_rank` 和 `MPI_Comm_size` 是通信器类的方法：

#notebox("Python", [通信器的秩与大小], [
  秩和大小是通信器对象的方法。注意它们的名称与 MPI 标准名称略有不同。

  ```python
  comm = MPI.COMM_WORLD
  procid = comm.Get_rank()
  nprocs = comm.Get_size()
  ```
])

#notebox("MPL", [秩与大小], [
  进程的秩和通信器的大小都是 `communicator` 类的方法：

  ```cpp
  const mpl::communicator &comm_world =
      mpl::environment::comm_world();
  int procid = comm_world.rank();
  int nprocs = comm_world.size();
  ```
])

#sec("2.4", "功能并行")

既然进程能够区分彼此，它们就可以决定从事不同的活动。在极端情况下，代码可以写成这样：

```c
// climate simulation:
if (procid==0)
  earth_model();
else if (procid==1)
  sea_model();
else
  air_model();
```

实践比这要复杂一些，但我们将从这种“进程根据自己的编号决定活动”的思想开始探讨。

仅仅能够区分进程，就已经足以编写某些应用，而不需要知道其他 MPI 知识。我们来看一个简单的并行搜索算法：每个处理器根据自己的秩找到搜索空间中的一段。例如，在蒙特卡洛代码中，需要生成大量随机样本并对每个样本进行计算。（这个例子要求每个 MPI 进程运行独立的随机数生成器，这并非完全平凡。）

#exercise-box("2.6", [
  数 $N = 2,000,000,111$ 是素数吗？让每个进程测试一个互不相交的整数集合，并打印出发现的任何因子。你不必测试所有小于 $N$ 的整数：任何因子至多为 $sqrt(N) approx 45,200$。

  （提示：`i%0` 可能会导致运行时错误。）

  你能找到不止一种解法吗？（本练习的骨架代码见 `prime`。）
])

#remark-box([通常我们期望并行算法比串行算法更快。考虑上面的练习：假设我们要测试的数能被某个小素数整除，但每个进程都分配了一大块待测试的整数。在这种情况下，串行算法反而会比并行算法更快。值得思考。])

另一个例子是布尔可满足性问题：需要评估搜索空间中的若干点，只要知道进程的秩，就足以让它生成自己负责的那部分搜索空间。Mandelbrot 集的计算也可以看作功能并行的一种情形。不过，构造出的图像需要保存在某一个处理器上，这打破了并行运行的对称性。

当然，功能并行运行结束时，你需要汇总结果，例如打印某个总和。接下来你将学习用于此事的机制。

#sec("2.5", "分布式计算与分布式数据")

使用 MPI 的一个原因是：有时你需要处理单个对象（比如向量或矩阵），其数据量大于单个处理器的内存。在分布式内存中，每个处理器获得整个数据结构的一部分，并只对这一部分工作。

因此，假设我们有一个大数组，并希望把数据分布到各个处理器上。这意味着，若有 `p` 个进程、每个进程 `n` 个元素，则总共有 $n dot p$ 个元素。

#figbox("2.6", image("../figures/img/mpi-array.png", width: 78%), [分布式数组的本地部分。])

在图 2.6 中，我们说 `data` 是分布式数组的本地部分，整个数组共有 $n dot p$ 个元素。不过，这个数组只存在于概念中：每个处理器都有一个最低索引为 0 的数组，你必须自己把它转换成全局数组中的索引。换句话说，你必须让自己的代码表现得像是在操作一个分布在各处理器上的大数组，而实际上只操作各处理器上的本地数组。

典型的代码大致如下：

```c
int myfirst = .....;
for (int ilocal=0; ilocal<nlocal; ilocal++) {
   int iglobal = myfirst+ilocal;
   array[ilocal] = f(iglobal);
}
```

#exercise-box("2.7", [
  在每个进程上分配一个数组：

  ```c
  int my_ints[10];
  ```

  并填充它，使进程 0 拥有整数 $0 dots.c 9$，进程 1 拥有 $10 dots.c 19$，依此类推。

  让每个进程打印自己的数组。要想让输出不显得杂乱，可能有点困难。
])

如果数组大小不能被处理器数整除，我们就必须设计一种不均匀但不过分悬殊的划分方式。例如可以这样写：

```c
int Nglobal, // is something large
    Nlocal = Nglobal/ntids,
    excess = Nglobal%ntids;
if (mytid==ntids-1)
  Nlocal += excess;
```

#exercise-box("2.8", [
  说明这种策略并非最优。你能设计出更好的划分方式吗？负载均衡将在第 45.3 节进一步讨论。
])

#sec("2.6", "复习题")

对于所有判断题，如果你认为某个陈述错误，请给出一行理由。

#exercise-box("2.9", [
  判断正误：`mpicc` 是一个编译器。
])

#exercise-box("2.10", [
  判断正误：

  1. 在 C 中，`MPI_Comm_rank` 的结果是 0 到进程总数减 1（含两端）之间的数。
  2. 在 Fortran 中，`MPI_Comm_rank` 的结果是 1 到进程总数（含两端）之间的数。
])

#exercise-box("2.11", [
  主机文件的作用是什么？
])

#exercise-box("2.12", [
  如果任意一对进程之间的关系本质上相同，这种体系结构被称为“对称的”或“均匀的”。在 Stampede 上运行的 MPI 进程在哪些方面是对称的，在哪些方面不是？
])
