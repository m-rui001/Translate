#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(25, "OpenMP 亲和性", "OpenMP affinity")

== OpenMP 线程亲和性控制

线程亲和性问题在*多 socket 节点*上很重要；见第25.2节的例子。

线程放置可以用两个环境变量控制：

- 环境变量 `OMP_PROC_BIND` 描述线程如何绑定到 OpenMP place；
- 变量 `OMP_PLACES` 用可用硬件描述这些 place。
- 试验这些变量时，最好把 `OMP_DISPLAY_ENV` 设为 true，这样 OpenMP 会在运行时打印它如何解释你的规定。后面各节的例子会显示此输出。

=== 线程绑定

变量 `OMP_PLACES` 定义一系列线程被分配到的 place，`OMP_PROC_BIND` 描述线程如何绑定到这些 place。

`OMP_PLACES` 的典型值：

- `socket`：线程绑定到 socket，但可在 socket 内核心间移动；
- `core`：线程绑定到核心，但可在核心内超线程间移动；
- `thread`：线程绑定到特定超线程。

`OMP_PROC_BIND` 的值由实现定义，但通常是：

- `master`：线程绑定到与主线程相同的 place；
- `close`：后续线程号在已定义 place 中放置得彼此靠近；
- `spread`：后续线程号最大程度分散到各 place；
- `true`：线程绑定到初始放置；
- `false`：线程不绑定到初始放置。

其中 `master,close,spread` 由标准规定，其他取决于实现。

没有设置绑定的运行时函数，但 ICV `bind-var` 可以用 `omp_get_proc_bind` 取回。也可以在 `parallel` 指令上用 `proc_bind` 子句设置绑定，值为 `master,close,spread`。

例子：如果有两个 socket 并定义：

```text
OMP_PLACES=sockets
```

那么线程 0 去 socket 0，线程 1 去 socket 1，线程 2 再次去 socket 0，以此类推。

另一方面，如果两个 socket 共有十六个核心并定义：

```text
OMP_PLACES=cores
OMP_PROC_BIND=close
```

```text
OMP_PLACES=cores
OMP_PROC_BIND=spread
```

那么线程 0 去核心 0（socket 0），线程 1 去核心 1（socket 0）……直到线程 7 去 socket 0 的核心 7，线程 8 去 socket 1 的核心 8，等等。

值 `OMP_PROC_BIND=close` 意味着分配依次穿过可用 place。`OMP_PROC_BIND` 也可以设为 `spread`，把线程分散到各 place。使用：

```text
  location:number:stride
```

会发现线程 0 去核心 0（socket 0），线程 1 去核心 8（socket 1），线程 2 去核心 1（socket 0），线程 3 去核心 9（socket 1）……直到线程 14 去核心 7（socket 0），线程 15 去核心 15（socket 1）。

所以 `OMP_PLACES=cores` 和 `OMP_PROC_BIND=spread` 与 `OMP_PLACES=sockets` 非常类似。区别是后一选择不把线程绑定到特定核心，所以操作系统可移动线程，并且即使还有未使用核心，也可能把多于一个线程放在同一核心上。

`OMP_PROC_BIND=master` 把线程放在与线程组主线程相同的位置。递归创建线程组时很方便。此时应使用 `proc_bind` 子句而不是环境变量：初始线程组设为 `spread`，递归创建的线程组设为 `master`。

=== 线程绑定的效果

考虑两个示例程序。首先是计算 $pi$ 的程序，它完全是计算密集的。

#figbox("25.1", table(columns: 4, [线程数], [close/cores], [spread/sockets], [spread/cores], [1],[0.359],[0.354],[0.353], [2],[0.177],[0.177],[0.177], [4],[0.088],[0.088],[0.088], [6],[0.059],[0.059],[0.059], [8],[0.044],[0.044],[0.044], [12],[0.029],[0.045],[0.029], [16],[0.022],[0.050],[0.022]), [$pi$ 计算的时间（秒）])

我们看到 `OMP_PLACES=cores` 策略几乎完美加速；`OMP_PLACES=sockets` 可能偶尔发生两个线程落到同一核心的冲突。

接下来是计算热传导方程时间演化的程序：

$x_i^(t+1) = 2x_i^(t) - x_(i-1)^(t) - x_(i+1)^(t)$

这是带宽受限操作，因为每个数据项的计算量低。

#figbox("25.2", table(columns: 4, [线程数], [close/cores], [spread/sockets], [spread/cores], [1],[2.88],[2.89],[2.88], [2],[1.71],[1.41],[1.42], [4],[1.11],[0.74],[0.74], [6],[1.09],[0.57],[0.57], [8],[1.12],[0.57],[0.53], [12],[0.72],[0.53],[0.52], [16],[0.52],[0.61],[0.53]), [热传导方程的时间（秒）])

再次看到高核心数下 `OMP_PLACES=sockets` 性能较差，可能因为线程落到同一核心。本例要观察的是在 6 或 8 核时 `OMP_PROC_BIND=spread` 策略性能是 `OMP_PROC_BIND=close` 的两倍。

原因是一个 socket 没有足够带宽供其全部八个核心使用。因此把八个线程分到两个 socket 上，每个线程可用带宽比全部放在一个 socket 上更高。

=== Place 定义

`OMP_PLACES` 变量有三个预定义值：`sockets, cores, threads`。已经看到前两个；`threads` 值在有硬件线程的处理器上相关。此时 `OMP_PLACES=cores` 不把线程绑定到特定硬件线程，再次导致上述可能的冲突。设置 `OMP_PLACES=threads` 把每个 OpenMP 线程绑定到特定硬件线程。

还有一种非常通用的 place 定义语法，使用：

```text
OMP_PLACES="{0:8:1},{8:8:1}"
```

语法。例子：

- `OMP_PLACES="{0:8:1},{8:8:1}"` 等价于每 socket 八核的双 socket 设计上的 `sockets`：它定义两个 place，每个有八个连续核心。线程在两个 place 间交替放置，但 place 内部没有进一步指定。
- `cores` 设置等价于 `OMP_PLACES="{0},{1},{2},...,{15}"`。
- 在四 socket 设计上，`OMP_PLACES="{0:4:8}:4:1"` 表示 place `0,8,16,24` 需要重复四次，步长为 1。也就是说线程 0 到某个 socket 的核心 0，线程 1 到某个 socket 的核心 1，等等。

=== 绑定可能性

`OMP_PROC_BIND` 的值有：`false, true, master, close, spread`。

- false：不绑定；
- true：把线程锁定到核心；
- master：把线程与主线程放在一起；
- close：把线程放在 place 列表中靠近主线程的位置；
- spread：尽可能分散线程。

可以在 `parallel` 指令上给出 `proc_bind` 子句使效果局部化。

安全默认设置是：

```text
export OMP_PROC_BIND=true
```

它防止操作系统迁移线程，可避免许多扩展性问题。

关于 Intel Knight's Landing 上*线程放置*的好例子见：
https://software.intel.com/en-us/articles/process-and-thread-affinity-for-intel-xeon-phi-processors-x200

例如，考虑两个线程写共享位置的代码：

```c
// sharing.c
#pragma omp parallel
  { // not a parallel for: just a bunch of reps
    for (int j = 0; j < reps; j++) {
#pragma omp for schedule(static,1)
      for (int i = 0; i < N; i++){
#pragma omp atomic
	a++;
      }

    }
  }
```

现在运行时取决于线程彼此靠近程度，差异很大。在同时有核心和超线程的处理器上测试。首先把 OpenMP 线程绑定到核心：

```text
OMP_NUM_THREADS=2 OMP_PLACES=cores OMP_PROC_BIND=close ./sharing
run time = 4752.231836usec
sum = 80000000.0
```

然后强制 OpenMP 线程绑定到一个核心内的超线程：

```text
OMP_PLACES=threads OMP_PROC_BIND=close ./sharing
run time = 941.970110usec
sum = 80000000.0
```

当然本例中内层循环基本无意义，并行性不会加速什么：

```text
OMP_NUM_THREADS=1 OMP_PLACES=cores OMP_PROC_BIND=close ./sharing
run time = 806.669950usec
sum = 80000000.0
```

然而两个线程的结果几乎一样快，意味着并行化开销很小。

== First-touch

亲和性问题在 first-touch 现象中显现。

一点背景知识。内存组织成内存页，我们所谓的“地址”实际上是虚拟地址，通过页表映射到物理地址。这些数据页可以在物理内存中的任何位置。特别地，在双 socket 节点上，内存可以映射到任一 socket。

接下来要知道的是，用 `malloc`/new 之类例程分配的内存不会立即映射；页只有在写入数据时才会映射。考虑下面 OpenMP 代码：

```c
double *x = new double[N];

for ( int i=0; i<N; ++i )
  x[i] = 0;

#pragma omp parallel for
for ( int i=0; i<N; ++i )
  .... something with x[i] ...
```

由于初始化循环不并行，它由主线程执行，使所有内存映射到该线程的 socket。这称为 first-touch：首次接触数据页的线程决定该页将映射到哪里。随后另一个 socket 的访问将访问不附属于该 socket 的内存，导致可观的延迟和性能退化。

=== 例子

考虑一个例子。让初始化根据选项可并行：

```c
// heat.c
#pragma omp parallel if (init>0)
  {
    #pragma omp for
    for (int i=0; i<N; i++)
      y[i] = x[i] = 0.;
    x[0] = 0; x[N-1] = 1.;
  }
```
```c
// heat.c
#pragma omp parallel if (init>0)
  {
    #pragma omp for
    for (int i=0; i<N; i++)
      y[i] = x[i] = 0.;
    x[0] = 0; x[N-1] = 1.;
  }
```

如果初始化不并行，数组将映射到主线程的 socket；如果并行，它可能映射到不同 socket，取决于线程在哪里运行。

作为简单应用，运行热传导方程；它可并行，但并非令人尴尬地并行：

```c
for (int it=0; it<1000; it++) {
  #pragma omp parallel for
  for (int i=1; i<N-1; i++)
    y[i] = ( -x[i-1] + 2.*x[i] - x[i+1] )/3.;
  #pragma omp parallel for
  for (int i=1; i<N-1; i++)
    x[i] = y[i];
}
```
```c
for (int it=0; it<1000; it++) {
  #pragma omp parallel for
  for (int i=1; i<N-1; i++)
    y[i] = ( -x[i-1] + 2.*x[i] - x[i+1] )/3.;
  #pragma omp parallel for
  for (int i=1; i<N-1; i++)
    x[i] = y[i];
}
```

在 TACC Frontera 机器（双 28 核 Intel Cascade Lake 处理器）上使用：

```c
export OMP_PLACES=cores
export OMP_PROC_BIND=close
# no parallel initialization
make heat && OMP_NUM_THREADS=56 ./heat
# yes parallel initialization
make heat && OMP_NUM_THREADS=56 ./heat 1
```

运行时差异显著：

- 顺序初始化：平均 2.089，标准差 0.1083
- 并行初始化：平均 1.006，标准差 0.0216

对于算术强度更高的算法，这个巨大差异会减小。

#exercise-box("25.1", [
OpenMP 动态调度与此问题有什么关系？
])

=== C++ 中的解决方案

*C++* 中 first-touch 的问题在于 `std::vector` 用默认值填充其分配。这称为“值初始化”，使：

```c
vector<double> x(N);
```

等价于上面非并行分配和初始化。

这里有一个解决方案。

#notebox("C++", [未初始化容器], [
默认初始化是个问题。为未初始化类型制作模板：
```c
// heatalloc.cpp
template<typename T>
struct uninitialized {
  uninitialized() {};
  T val;
  constexpr operator T() const {return val;};
  T operator=( const T&& v ) { val = v; return val; };
};
```
这样就能创建行为正常的向量：
```c
vector<uninitialized<double>> x(N),y(N);

#pragma omp parallel for
for (int i=0; i<N; i++)
  y[i] = x[i] = 0.;
x[0] = 0; x[N-1] = 1.;
```
])

用常规 vector 定义和上述修改运行代码，重现了上面 C 变体的运行时间。

另一个选项是把用 `new` 分配的内存包装在 `unique_ptr` 中：

```c
// heatptr.cpp
unique_ptr<double[]> x( new double[N] );
unique_ptr<double[]> y( new double[N] );

#pragma omp parallel for
for (int i=0; i<N; i++) {
  y[i] = x[i] = 0.;
}
x[0] = 0; x[N-1] = 1.;
```

注意这给出相当优雅的代码，因为方括号索引对 `unique_ptr` 重载。唯一缺点是不能查询这些数组的 `size`，或用 `at` 边界检查，但在高性能语境中通常无所谓。

=== 备注

可以用 `move_pages` 移动页。

通过考虑亲和性，实际上采用了 SPMD 风格编程。可以显式实现：让每个线程分别分配数组的一部分，并把私有指针存储为 `threadprivate`。然而这使线程无法访问分布式数组的其他部分，所以只适合完全数据并行或令人尴尬并行应用。

== OpenMP 之外的亲和性控制

有多种工具控制进程和线程放置。

进程放置可在操作系统层面用 `numactl` 控制（TACC 工具 `tacc_affinity` 是它的包装），Linux 上还有 `taskset`；Windows 上是 `start/affinity`。

对应系统调用：Solaris 的 `pbind`、Linux 的 `sched_setaffinity`、Windows 的 `SetThreadAffinityMask`。

对应环境变量：Solaris 的 `SUNW_MP_PROCBIND`、Intel 的 `KMP_AFFINITY`。

*Intel 编译器*有控制亲和性的环境变量：

```text
export KMP_AFFINITY=verbose,scatter
```

值：`none,scatter,compact`。

对 *gcc*：

```text
export GOMP_CPU_AFFINITY=0,8,1,9
```

对 Sun 编译器：`SUNW_MP_PROCBIND`。

== 测试

取一个简单循环，考虑绑定参数的影响。

```c
// speedup.c
#pragma omp parallel for
      for (int ip=0; ip<N; ip++) {
        for (int jp=0; jp<M; jp++) {
          double f = sin( values[ip] );
          values[ip] = f;
        }
      }
```

=== Lonestar 6

Lonestar 6，双 socket AMD Milan，共 112 核：数据见下表（图25.3）。

#figbox("25.3", table(columns: 4, [线程数], [false], [close], [spread], [1],[1.00],[1.00],[1.00], [16],[16.03],[16.29],[16.56], [32],[33.21],[36.43],[33.06], [48],[41.41],[51.47],[44.69], [64],[35.68],[65.29],[57.34], [80],[41.03],[69.55],[64.67], [96],[29.10],[80.53],[75.67], [112],[31.80],[90.17],[88.58], [128],[28.93],[88.75],[96.04]), [Lonestar 6 上不同绑定参数的加速比])

=== Frontera

Intel Cascade Lake，双 socket，共 56 核；数据见下表（图25.4）。

对所有达到总核心数一半的核数，所有绑定策略性能似乎相同。之后 `close` 和 `spread` 表现相同，但 `false` 的加速比数字不稳定。

#figbox("25.4", table(columns: 4, [线程数], [false], [close], [spread], [1],[1.00],[1.00],[1.00], [14],[15.13],[15.30],[15.21], [28],[37.32],[38.21],[37.74], [35],[45.82],[46.40],[46.35], [42],[28.96],[54.88],[54.66], [49],[60.41],[63.04],[62.61], [56],[54.99],[70.93],[70.75]), [Frontera 上不同绑定参数的加速比])

=== Stampede2 Skylake

双 24 核 Intel Skylake；数据见下表（图25.5）。

`close` 绑定比 `spread` 性能差。设置绑定为 `false` 只在大核数时性能差。

#figbox("25.5", table(columns: 4, [线程数], [false], [close], [spread], [1],[1.02],[0.97],[1.01], [12],[12.08],[9.35],[11.37], [24],[22.96],[18.28],[20.63], [36],[32.56],[27.05],[30.99], [48],[34.78],[35.13],[37.67]), [Stampede2 Skylake 上不同绑定参数的加速比])

=== Stampede2 Knights Landing

在单 socket 68 核处理器 Intel Knights Landing 上测试。

由于是单 socket 设计，不区分 `close` 和 `spread` 绑定。然而绑定值 `true` 显示出良好加速——实际上超过核心数——而 `false` 比其他架构性能更差。

#figbox("25.6", table(columns: 3, [线程数], [false], [true], [1],[1.00],[1.00], [19],[16.77],[22.20], [38],[29.82],[48.90], [58],[39.96],[73.92], [68],[36.42],[86.52]), [Stampede2 Knights Landing 上不同绑定参数的加速比])

=== Longhorn

双 20 核 IBM Power9，4 超线程；数据见下表（图25.7）。

与 Intel 处理器不同，这里使用超线程。数据在 40 线程处出现加速比下降。更高线程数时加速比增加，远超物理核心数 $40$。

#figbox("25.7", table(columns: 4, [线程数], [false], [close], [spread], [1],[1.00],[0.98],[1.00], [20],[17.40],[17.45],[20.29], [40],[26.36],[35.17],[35.06], [60],[27.57],[38.73],[38.12], [80],[42.08],[56.09],[56.00]), [Longhorn 上不同绑定参数的加速比])
