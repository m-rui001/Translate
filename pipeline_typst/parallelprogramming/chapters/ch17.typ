#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(17, "OpenMP 基础", "OpenMP basics")

本章解释 OpenMP 的基本概念，并帮助你开始运行第一个 OpenMP 程序。

== OpenMP 模型

先从对 OpenMP 所针对的硬件和软件建立心智图景开始。

=== 目标硬件

现代计算机有多层设计。也许你可以访问一个集群，并学会了如何用 MPI 在集群节点间通信。本章主题 OpenMP 关注单个集群节点，并充分利用那里可用的并行性。

#figbox("17.1", image("../figures/img/stampede-node.png", width: 78%), [具有两个 socket 和一个协处理器的节点])

图17.1描绘了节点的典型设计：在一个机箱内有两个 *socket*（单个处理器芯片），外加一个加速器。（图中是已停用的 TACC Stampede 集群节点，具有两个 socket 和一个 Intel Xeon PHI 协处理器。）

你的个人笔记本或台式机可能只有一个 socket；而大多数超级计算机的节点有两个或四个 socket。无论哪种情况，都可能有 GPU 作为协处理器；超级计算机集群还可能有其他类型的加速器。从 OpenMP 4.0 起，OpenMP 针对这种可卸载设备。

#figbox("17.2", image("../figures/img/sandybridge-eightcore-ann.png", width: 80%), [Intel Sandybridge 八核 socket 的结构])

要理解 OpenMP 针对该架构的哪些方面，需要深入 socket。图17.2展示了一个 Intel Sandybridge socket。你可以看到一个具有八个核心的结构：独立的处理单元，全部访问同一内存。（图17.1中两个 socket 各连接四个内存芯片或 DIMM；十六个核心都可以访问所有这些内存。）OpenMP 让在同一程序中利用所有这些核心变得容易。OpenMP 4.0 标准还增加了把计算卸载到 GPU 或其他加速器的可能性。

总结 OpenMP 目标架构的结构：

- 一个节点有若干 socket，通常为 1、2 或 4 个；
- 每个 socket 有若干核心，截至 2022 年最多可达 64 个；
- 每个核心是独立处理单元，可访问节点上的所有内存；
- 可能有加速器，可用于卸载计算。

OpenMP 不针对集群结构，即节点之间通过网络访问库（如 MPI）通信的结构。

=== 目标软件

OpenMP 基于两个概念：线程的使用，以及并行性的 fork/join 模型。现在可以把线程看作一种进程：处理单元执行一系列指令。fork/join 模型说，一个线程可以把自己分裂（“fork”）成若干个相同的线程副本。某个时刻这些副本消失，留下原始线程（“join”），但在 fork 创建的线程组存在期间，你可利用并行性。fork 与 join 之间的执行部分称为并行区域。

图17.3给出简单图景：一个线程 fork 成一组线程，这些线程本身又可以再次 fork。

#figbox("17.3", image("../figures/img/fork-join.png", width: 72%), [并行执行期间线程的创建与删除])

被 fork 的线程都是 *主线程* 的副本：它们可以访问到目前为止计算的一切；这是它们的共享数据。当然，如果线程完全相同，并行就毫无意义，所以它们也有私有数据，并能识别自己：它们知道自己的线程号。这让你能用线程进行有意义的并行计算。

这引出第三个重要概念：工作共享构造。在线程组中，最初会有复制执行；工作共享构造把可用工作分配给线程。

所以：OpenMP 使用线程组，在并行区域内，工作通过工作共享构造分配给线程。线程可以访问共享数据，也有一些私有数据。

OpenMP 与 MPI 的一个重要区别是：OpenMP 的并行性由线程动态生成线程组来激活。此外，不同并行区域使用的线程数可以不同，线程可以递归创建线程。相比之下，MPI 程序中运行进程数在整个运行过程中（大多）不变，并由程序外部因素决定。

=== 关于线程与核心

OpenMP 编程通常是为了利用多核处理器。因此，要获得好的加速比，通常会让线程数等于核心数。不过，如果更自然地表达算法，创建更多线程也没有问题：操作系统会用时间片让它们都执行。你只是不能获得超过实际可用核心数的加速比。

在一些现代处理器上有硬件线程，即一个核心实际上可以让多于一个线程执行，相比单线程有一定加速。要高效利用这样的处理器，应让 OpenMP 线程数为核心数的 2 或 4 倍，具体取决于硬件。

== OpenMP 程序运行的准备工作

在开始看 OpenMP 之前，需要处理一些关于 OpenMP 程序的形式问题。

=== 编译

C 程序需要包含：

```c
#include "omp.h"
```

Fortran 程序需要包含：

```c
use omp_lib
```

或

```c
#include "omp_lib.h"
```

OpenMP 通过常规编译器的扩展处理，通常是在命令行添加选项：

```text
# gcc
gcc -o foo foo.c -fopenmp
# Intel compiler
icc -o foo foo.c -qopenmp
```

如果有单独的编译和链接阶段，两个阶段都需要该选项。

=== 标准

OpenMP 系统已经历多个标准，本课程读到的一些特性可能你的编译器不支持。

要检查这一点，可以查询 OpenMP 标准。使用上述编译器选项时，OpenMP 宏（或 cpp 宏）`_OPENMP` 会被定义。因此可以这样条件编译：

```c
#ifdef _OPENMP
   ...
#else
   ...
#endif
```

该宏的值是十进制 `yyyymm`，表示编译器支持的 OpenMP 标准版本；见第28.7节。

#notebox("Fortran", [OpenMP 版本], [
参数 `openmp_version` 包含 `yyyymm` 格式的版本。
```fortran
!! version.F90
  use omp_lib
  implicit none
  integer :: standard
  standard = openmp_version
```
])

=== 运行 OpenMP 程序

通过常规方式调用 OpenMP 程序（例如 `./a.out`）来运行，但其行为受一些 OpenMP 环境变量影响。最重要的是 `OMP_NUM_THREADS`：

```text
export OMP_NUM_THREADS=8
```

它设置程序使用的线程数。通常应把它设为硬件的核心数，并期望近似线性加速比。

所有环境变量列表见第28.1节。

== 第一个 OpenMP 程序

本节展示刚好足够的 OpenMP 来编写第一个程序并探索其行为。为此需要介绍几个 OpenMP 语言构造，后续章节会更详细讨论。

=== 指令

OpenMP 不是魔法，所以必须告诉它何时可以并行。这主要通过*指令*完成；附加规定可以通过库调用完成。

在 C/C++ 中使用 pragma 机制：为编译器利益提供的注解，原本不是语言的一部分。形如：

```c
#pragma omp somedirective clause(value,othervalue)
  statement;

#pragma omp somedirective clause(value,othervalue)
 {
  statement 1;
  statement 2;
 }
```

其中：

- `#pragma omp` 哨兵指示即将出现 OpenMP 指令；
- 一个指令，如 `parallel`；
- 可能带有值的子句；
- 指令之后是单条语句或花括号块。

C/C++ 中的指令区分大小写。指令可以通过转义行尾跨多行。

#notebox("C++", [方括号语法], [
为了摆脱 C++ 中的 CPP，引入了 OpenMP 指令的新语法：
```cpp
// directive.cpp
int nthreads;
[[omp::directive( parallel ) ]]
[[omp::directive( master ) ]]
nthreads = omp_get_num_threads();
```
])

#notebox("Fortran", [OpenMP 哨兵], [
Fortran 中的哨兵看起来像注释：
```c
!$omp directive clause(value)
  statements
!$omp end directive
```
（对于固定格式源，`c$omp` 和 `*$omp` 也可接受。）

与 C 指令的区别是，Fortran（Fortran 2018 之前）没有 C 花括号那样的代码块，因此常有显式的结束指令行。

如果指令跨多行，除最后一行外都需要续行符，且每行都需要哨兵：
```fortran
!$omp parallel &
!$omp     num_threads(7)
  tp = omp_get_thread_num()
!$omp end parallel
```
指令不区分大小写。在 Fortran 固定格式源文件中（Fortran 77 的唯一可能），`c$omp` 和 `*$omp` 也允许。
])

=== 并行区域

在 OpenMP 中创建并行性最简单的方法是使用 `parallel` pragma。由 `parallel` pragma 引导的块称为*并行区域*；它由新创建的线程组执行。这是 SPMD 模型的一个实例：所有线程（冗余地）执行同一段代码。

```c
#pragma omp parallel
{
  // this is executed by a team of threads
}
```

#exercise-box("17.1", [
写一个“hello world”程序，其中打印语句位于并行区域。编译并运行。

用不同的环境变量 `OMP_NUM_THREADS` 值运行程序。如果你知道机器有多少核心，能把值设得更高吗？
])

用以下函数开始探索 OpenMP 如何处理并行性：

- `omp_get_num_threads` 报告当前有多少活动线程；
- `omp_get_thread_num` 报告进行调用的线程号；
- `omp_get_num_procs` 报告可用核心数。

#exercise-box("17.2", [
取练习17.1的 hello world 程序，在并行区域之前、其中和之后插入上述函数。你有什么观察？
])

#exercise-box("17.3", [
扩展练习17.2的程序。基于这些行构成完整程序：
```c
// reduct.c
int tsum=0;
#pragma omp parallel
{
  tsum += // expression
}
printf("Sum is %d\n",tsum);
```
```text
With 4 threads, sum s/b 6
Sum is 6
Sum is 5
Sum is 1
Sum is 4
Sum is 6
Sum is 5
Sum is 6
Sum is 5
Sum is 3
Sum is 4
```
再次编译并运行。（事实上，多运行几次。）你是否看到意外的事情？能想到解释吗？
])

如果上面让你困惑，阅读相应小节中的竞态条件。

=== 代码与执行结构

这里有几个重要概念：

- OpenMP 指令后跟一个结构化块；在 C 中是单条语句、复合语句或花括号块；在 Fortran 中由指令及其匹配的 `end` 指令界定。结构化块不能被跳入，因此不能以带标号语句开始，也不能包含离开块的跳转语句。
- OpenMP 构造是从指令开始并跨随后结构化块的代码段，Fortran 中还包括结束指令。这是词法概念：包含直接包围的语句，不包含从它们调用的任何子程序。
- 代码区域定义为执行 OpenMP 构造代码时动态遇到的所有语句。这是动态概念：不同于“构造”，它确实包含从结构化块代码中调用的任何子程序。

== 线程数据

在大多数编程语言中，数据可见性由变量作用域规则支配：变量在块中声明，然后对该块中任何语句以及词法作用域包含于该块的块可见，但对外围块不可见：

```c
main () {
  // no variable `x' define here
  {
    int x = 5;
    if (somecondition) { x = 6; }
    printf("x=%e\n",x); // prints 5 or 6
  }
  printf("x=%e\n",x); // syntax error: `x' undefined
}
```

Fortran 规则更简单，因为它没有块中块。

OpenMP 对并行区域和其他构造中的数据有类似规则。

数据在封闭作用域中可见：

```c
main() {
  int x;
#pragma omp parallel
  {
     // you can use and set `x' here
  }
  printf("x=%e\n",x); // value depends on what
                      // happened in the parallel region
}
```

在 C 中可以在嵌套作用域内重新声明变量：

```c
{
  int x;
  if (something) {
    double x; // same name, different entity
  }
  x = ... // this refers to the integer again
}
```

这样做会使外部变量不可访问。

OpenMP 有类似机制：并行区域是一个作用域。与普通 C 代码有一个重要区别：线程组中的每个线程得到内部变量的自己的实例。

```c
{
  int x;
  #pragma omp parallel
  {
    double x;
    // do something with x
  }
}
```

- 并行区域是作用域。
- 局部变量按线程各自拥有。

#figbox("17.4", image("../figures/img/fork-join-vars.png", width: 74%), [线程中变量的局部性])

图17.4说明了这一点。

除了这些位于栈上的作用域变量，还有位于堆上的变量，通常由 C 中的 `malloc` 或 C++ 中的 `new` 创建。它们的规则更复杂。

总结上面，有：

- 共享变量：每个线程引用同一数据项；
- 私有变量：每个线程有自己的实例。

除了使用作用域，OpenMP 还在指令上使用选项控制数据是私有还是共享。

OpenMP 并行编程的许多困难源于共享变量的使用。例如两个线程更新共享变量时，无法保证更新顺序。

我们将在相应小节中详细讨论。

== 创建并行性

OpenMP 的 fork/join 模型意味着需要某种方式指示活动可以在哪里 fork 以独立执行。有两种方式：

+ 可以声明并行区域，把一个线程分裂成整个线程组。下一章第18章讨论。工作在线程间的划分由工作共享构造控制；见第21章。
+ 也可以使用任务，每次指定一个并行活动。见第24章。

注意 OpenMP 只指示存在多少并行性；独立活动是否真正并行执行是运行时决定。

声明并行区域告诉 OpenMP 可以创建线程组。实际组大小取决于多种因素（本节提到的变量和函数见第28.1节）：

- *环境变量* `OMP_NUM_THREADS` 限制可创建的线程数。
- 如果不设置该变量，也可以用*库例程* `omp_set_num_threads` 动态设置限制。如果两者都指定，该例程优先于上述环境变量。
- 线程数限制也可以在并行区域上用 `num_threads` 子句设置：
```c
#pragma omp parallel num_threads(ndata)
```

要查询并行区域实际使用多少并行性，用 `omp_get_num_threads`。查询这些硬件限制，用 `omp_get_num_procs`。可以用 `omp_get_max_threads` 查询最大线程数。它等于 `OMP_NUM_THREADS` 的值，而不是并行区域中实际活动线程数。

```c
// proccount.c
void nested_report() {
#pragma omp parallel
#pragma omp master
  printf("Nested    : %2d cores and %2d threads out of max %2d\n",
         omp_get_num_procs(),
         omp_get_num_threads(),
         omp_get_max_threads());
}
  int env_num_threads;
#pragma omp parallel
#pragma omp master
  {
    env_num_threads = omp_get_num_threads();
    printf("Parallel  : %2d cores and %2d threads out of max %2d\n",
           omp_get_num_procs(),
           omp_get_num_threads(),
           omp_get_max_threads());
  }

#pragma omp parallel \
  num_threads(2*env_num_threads)
#pragma omp master
  {
    printf("Double    : %2d cores and %2d threads out of max %2d\n",
           omp_get_num_procs(),
           omp_get_num_threads(),
           omp_get_max_threads());
  }

#pragma omp parallel
#pragma omp master
  nested_report();
```
```text
[c:48] for t in 1 2 4 8 16 ; do OMP_NUM_THREADS=$t ./proccount ; done
---------------- Parallelism report ----------------
Sequential: count  4 cores and  1 threads out of max  1
Parallel  : count  4 cores and  1 threads out of max  1
Parallel  : count  4 cores and  1 threads out of max  1
---------------- Parallelism report ----------------
Sequential: count  4 cores and  1 threads out of max  2
Parallel  : count  4 cores and  2 threads out of max  2
Parallel  : count  4 cores and  1 threads out of max  2
---------------- Parallelism report ----------------
Sequential: count  4 cores and  1 threads out of max  4
Parallel  : count  4 cores and  4 threads out of max  4
Parallel  : count  4 cores and  1 threads out of max  4
---------------- Parallelism report ----------------
Sequential: count  4 cores and  1 threads out of max  8
Parallel  : count  4 cores and  8 threads out of max  8
Parallel  : count  4 cores and  1 threads out of max  8
---------------- Parallelism report ----------------
Sequential: count  4 cores and  1 threads out of max 16
Parallel  : count  4 cores and 16 threads out of max 16
Parallel  : count  4 cores and  1 threads out of max 16
```

使用嵌套并行区域时还会施加另一个线程数限制。如果你有一个包含并行区域的子程序，它有时顺序调用、有时并行调用，就会出现这种情况。详情见第18.2节。
