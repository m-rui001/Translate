#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(19, "OpenMP 循环并行", "OpenMP loop parallelism")

循环并行是科学代码中非常常见的并行类型，因此 OpenMP 有简单机制。OpenMP 并行循环是 OpenMP“工作共享”构造的第一个例子（完整列表见第21.1节）：接受一定量工作，并在由 `parallel` pragma 创建的并行区域中把它分配给可用线程。

循环的并行执行可以有多种处理方式。例如，可以在循环周围创建并行区域并调整循环边界：

```c
#pragma omp parallel
{
  int threadnum = omp_get_thread_num(),
    numthreads = omp_get_num_threads();
  int low = N*threadnum/numthreads,
    high = N*(threadnum+1)/numthreads;
  for (int i=low; i<high; i++)
    // do something with i
}
```

实际上，这就是在 MPI 中并行化循环的方式：`parallel` pragma 创建线程组，每个线程执行代码块，并根据线程号找到自己独特的一块工作。

#exercise-box("19.1", [
得到的 OpenMP 代码和 MPI 代码有哪些重要区别？
])

== 通过指令实现循环并行

在 OpenMP 中并行化循环的自然方式是使用 `for` pragma，让 OpenMP 替你完成上述循环切分：

```c
#pragma omp parallel
#pragma omp for
for (int i=0; i<N; i++) {
  // do something with i
}
```

这个片段组合了两个 OpenMP 惯用法：

+ 首先，`parallel` 指令创建线程组；
+ 然后，`for` 指令是工作共享构造：把可用工作分配给可用线程。

#remark-box([
本例中循环变量在循环头中声明，这是首选做法；如果不是这样，循环变量会自动变为线程私有。
])

把工作分配留给 OpenMP 有几个优点。首先不必自己计算线程的循环段；还可以让 OpenMP 按不同调度分配循环迭代（第19.3节）。

#notebox("Fortran", [OMP do pragma], [
`for` pragma 只存在于 C；Fortran 中对应名称是 `do` pragma。
```c
$!omp parallel
$!omp do
  do i=1,N
    ! something with i
  end do
$!omp end do
$!omp end parallel
```
])
#notebox("Fortran", [循环缺少哨兵], [
对 `for` 指令以及 `simd` 等其他循环指令，其所指代码块很明确，因此可以省略 `end` 哨兵：
])

=== 关于并行性与工作共享

重要的是要认识到，`parallel` 指令并不立即分配任何工作：所有线程一开始执行相同的代码。作为例证，图19.1展示四个线程执行在 `parallel` 与 `for` 指令之间有代码的情况：

```c
#pragma omp parallel
{
  code1();
  #pragma omp for
  for (int i=1; i<=4*N; i++) {
    code2();
  }
  code3();
}
```

循环前和循环后的代码在每个线程中相同地执行；循环迭代分配给四个线程。

#figbox("19.1", image("../figures/img/parallel-do.png", width: 80%), [循环内部与外部并行代码的执行])

`do` 和 `for` pragma 本身不创建并行性：它们接收当前活动的线程组，把循环迭代分给他们。这意味着 `omp for` 或 `omp do` 指令必须位于并行区域内。在并行区域外它们会顺序执行。

作为说明：

```c
// parfor.c
#pragma omp parallel
  {
    int
      nthreads = omp_get_num_threads(),
      thread_num = omp_get_thread_num();
    printf("Threads entering parallel region: %d\n",
           nthreads);
    #pragma omp for
    for (int iter=0; iter<nthreads; iter++)
      printf("thread %d executing iter %d\n",
             thread_num,iter);
  }
```
```text
%%%% equal thread/core counts %%%%
Threads entering parallel region: 4
thread 3 executing iter 3
Threads entering parallel region: 4
thread 0 executing iter 0
Threads entering parallel region: 4
thread 2 executing iter 2
Threads entering parallel region: 4
thread 1 executing iter 1
```

#exercise-box("19.2", [
上面例子中如果把线程数增加到大于核心数，会发生什么？
])

也可以使用组合指令 `omp parallel for` 或 `omp parallel do`。

```c
#pragma omp parallel for
  for (int i=0; .....
```

#notebox("C++", [自定义迭代器], [
从 OpenMP 5.0 起，OpenMP 可以并行化任何具有随机访问迭代器的基于范围的循环。
```c
// iterator.cpp
template<typename T>
class NewVector {
protected:
  T *storage;
  int s;
public:
// iterator stuff
  class iter;
  iter begin();
  iter end();
};
```
内部 `iter` 类需要以下方法：
```c
NewVector<T>::iter& operator++();
T& operator*();
bool operator==( const NewVector::iter &other ) const;
bool operator!=( const NewVector::iter &other ) const;
// needed for OpenMP
int operator-
    ( const NewVector::iter& other ) const;
NewVector<T>::iter& operator+=( int add );
```
然后允许基于范围的循环：
```c
NewVector<float> v(s);
#pragma omp parallel for
for ( auto e : v )
  cout << e << " ";
```
])

=== 循环是静态的

对循环有一些限制：基本上，OpenMP 需要能提前确定有多少次迭代。

- 循环不能包含 `break`、`return`、`exit` 语句，或跳到循环外标签的 `goto`。不过有 `cancel` 构造；见第18.3节。
- 允许 `continue`（C/C++）或 `cycle`（Fortran）语句。
- C++ 异常需要在循环体中被捕获。
- 索引更新必须是固定量的递增（或递减）。
- 循环索引变量自动私有（第22.2节），且循环内不允许修改它。以下循环在 OpenMP 中不能并行化：
```c
      for (int i=0; i<N; ) {
        // something
        if (something)
        i++;
        else
        i += 2;
      }
```

#remark-box([
循环索引需要是整数值才能并行化。从 OpenMP 3 起允许无符号值。
])

=== 循环何时可并行？

OpenMP 并行不是魔法。不能拿一个满足上述限制的顺序循环，加上 `omp parallel for`，就希望得到相同结果只是更快。速度问题后面讨论；现在考虑并行代码是否能算出正确结果。

循环能正确并行执行的平凡情况是：迭代 `i` 写入某数组的位置 `i`：

```c
for (int i=low; i<hi; i++)
   x[i] = // expression
```

如果右侧表达式不包含对 `x` 的引用，或最多只引用 `x[i]`，则这个循环的迭代相互独立，因而可以以任意顺序并行计算。

抽象右侧表达式后，可以更一般地说，若在

```c
for (int i=low; i<hi; i++)
   x[ f(i) ] = // expression
```

中函数 `f` 满足：$i != j arrow.r f(i) != f(j)$，则循环可并行化。

#exercise-box("19.3", [
考虑代码：
```c
for (int i=0; i<n; i++)
  x[i/2] += f(i)
```
论证它不满足上述条件。你能重写这个循环使其可并行化吗？
])

== 一个例子

为了说明完全并行计算的加速比，考虑一个对数组每个元素应用相同计算的简单代码。

所有测试都在 TACC Frontera 集群上进行，该集群有双 socket Intel Cascade Lake 节点，总共 56 个核心。我们通过设置 `OMP_PROC_BIND=true` 控制亲和性。

核心代码片段如下：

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

#exercise-box("19.4", [验证外层循环是可并行的，而内层不是。])
#exercise-box("19.5", [
比较顺序代码与单线程 OpenMP 代码的时间。尝试不同优化级别以及不同的编译器（如果有）。
- 有时会得到显著差异吗？如何解释？
- 你的编译器有生成优化报告的功能吗？例如 Intel 编译器的 `-qoptreport=5`。
])

现在研究两个参数的影响：

+ OpenMP 线程数：虽然我们有 56 个核心，允许更大的值；
+ 问题规模：问题越小，创建和同步线程组的相对开销越大。

我们多次执行上述计算以消除缓存加载的影响。

#figbox("19.2", table(columns: 4, [线程数], [N=200], [N=2000], [N=20000], [1],[1.01],[1.00],[1.00], [14],[12.27],[13.88],[13.95], [28],[19.56],[27.35],[27.85], [42],[24.21],[40.4],[41.75], [56],[24.33],[33.2],[55.42], [70],[3.30],[22.2],[34.81], [84],[2.90],[28.2],[41.61], [98],[2.55],[27.1],[48.50], [112],[2.30],[29.2],[41.55]), [加速比随问题规模的变化（数据表）])

结果见图19.2：

- 虽然问题规模总是大于线程数，但只有对最大的问题（每个线程至少 400 个点）加速比才基本线性。
- OpenMP 允许线程数大于核心数，但这样做没有性能提升。

#figbox("19.3", table(columns: 2, [线程数], [加速比], [1],[0.32], [34],[10.4], [68],[20.6], [102],[29.7], [136],[36.8], [170],[33.7], [204],[39.7], [238],[38.1], [272],[43.2]), [超线程架构上的加速比（数据表）])

以上测试未使用超线程，因为 Frontera 上禁用了超线程。然而 TACC Stampede2 集群的 Intel Knights Landing 节点每个核心有四个超线程。图19.3的数据表明这确实会带来适度加速。

供参考，执行的命令行是：

```text
# frontera
  make localclean run_speedup EXTRA_OPTIONS=-DN=200 NDIV=8 NP=112
  make localclean run_speedup EXTRA_OPTIONS=-DN=2000 NDIV=8 NP=112
  make localclean run_speedup EXTRA_OPTIONS=-DN=20000 NDIV=8 NP=112
# stampede2
  make localclean run_speedup NDIV=8 EXTRA_OPTIONS="-DN=200000 -DM=1000" NP=272
```

#notebox("C++", [范围语法], [
从 OpenMP 5.0 起，C++ 中的并行循环可以使用基于范围的语法：
```c
// vecdata.cpp
vector<float> values(N);
double tstart = omp_get_wtime();

#pragma omp parallel for
for ( auto& elt : values ) {
  elt = 5.f;
}

float sum{0.f};
#pragma omp parallel for reduction(+:sum)
for ( auto elt : values ) {
  sum += elt;
}
```
测试显示与 C 代码完全相同的加速比。
])
#notebox("C++", [C++20 ranges 头文件], [
支持 C++20 `ranges` 库：
```c
#pragma omp parallel for reduction(+:itcount)
for ( auto e : data
	      | std::ranges::views::drop(1) )
	itcount += e;
#pragma omp parallel for reduction(+:itcount)
for ( auto e : data
	      | std::ranges::views::transform
	      ( []( auto e ) { return 2*e; } ) )
	itcount += e;
```
```text
==== Run range on 1 threads ====
sum of vector: 50000005000000 in 6.148
sum w/ drop 1: 50000004999999 in 6.017
sum times 2  : 100000010000000 in 6.012
==== Run range on 25 threads ====
sum of vector: 50000005000000 in 0.494
sum w/ drop 1: 50000004999999 in 0.477
sum times 2  : 100000010000000 in 0.489
==== Run range on 51 threads ====
sum of vector: 50000005000000 in 0.257
sum w/ drop 1: 50000004999999 in 0.248
sum times 2  : 100000010000000 in 0.245
==== Run range on 76 threads ====
sum of vector: 50000005000000 in 0.182
sum w/ drop 1: 50000004999999 in 0.184
sum times 2  : 100000010000000 in 0.185
==== Run range on 102 threads ====
sum of vector: 50000005000000 in 0.143
sum w/ drop 1: 50000004999999 in 0.139
sum times 2  : 100000010000000 in 0.134
==== Run range on 128 threads ====
sum of vector: 50000005000000 in 0.122
sum w/ drop 1: 50000004999999 in 0.11
sum times 2  : 100000010000000 in 0.106
 scaling results in: range-scaling-ls6.out
```
])
#notebox("C++", [ranges 与索引], [
用 `iota_view` 获取索引：
```c
// iota.cpp
vector<long> data(N);
# pragma omp parallel for
for ( auto i : std::ranges::iota_view( 0UZ,data.size() ) )
  data[i] = f(i);
```
注意这里对 `unsigned size_t` 使用了 23 后缀。对较旧版本：
```c
iota_view( static_cast<size_t>(0),data.size() )
```
])

== 循环调度

通常循环迭代数远多于线程数。因此有多种方式把循环迭代分配给线程。OpenMP 允许用 `schedule` 子句指定：

```c
#pragma omp for schedule(....)
```

首先要区分静态和动态调度。静态调度完全根据迭代数和线程数（以及稍后说的 `chunk` 参数）分配迭代。动态调度则把迭代分配给空闲线程。如果迭代耗时不可预测、需要负载均衡，动态调度是好选择。

#figbox("19.4", image("../figures/img/scheduling.png", width: 80%), [静态轮转调度与动态调度的示意])

图19.4说明了这一点：假设每个核心分配到两块（块）迭代，这些块耗时逐渐减少。从左图看到线程 1 得到两个相当长的块，而线程 4 得到两个短块，因此早得多完成。（线程工作量不等这一现象称为负载不均衡。）另一方面，右图中线程 4 得到块 5，因为它较早完成第一组块。效果是完美的负载均衡。

#figbox("19.5", image("../figures/img/schedules.png", width: 80%), [循环迭代调度策略示意])

默认静态调度是给每个线程分配一个连续迭代块。如果想要不同大小的块，可以定义调度 chunk 大小：

```c
#pragma omp for schedule(static[,chunk])
```

（方括号表示可选参数。）使用静态调度时，编译器在编译期确定循环迭代到线程的分配，因此只要迭代耗时大致相同，这在运行时最有效。

chunk 大小的选择通常是在只有少数块的低开销与较小块的负载均衡效果之间权衡。

#exercise-box("19.6", [
为什么 chunk 大小 1 通常是坏主意？（提示：想想缓存行，并阅读相应小节。）
])

动态调度中，OpenMP 把迭代块（默认 chunk 大小 1）放入任务队列，线程完成前一个任务后取下一个。

```c
#pragma omp for schedule(static[,chunk])
```

虽然这种调度在迭代耗时差异很大时能提供良好负载均衡，但管理迭代任务队列有运行时开销。

最后是 guided 调度，它逐渐减小 chunk 大小。其想法是：大块开销最小，但较小的块更利于负载均衡。各种调度如图19.5所示。

如果不想在代码中决定调度，可以指定 `runtime` 调度，实际调度在运行时从 `OMP_SCHEDULE` 环境变量读取。也可以指定 `auto` 留给运行时库。

#exercise-box("19.7", [
写一个简单素数测试器和计数素数的循环：
```c
// primesched.c
for (int n = 0; n < N; n++) {
  if (is_prime(n))
    j++;
}
```
你预期动态调度比静态更好吗？完成程序并用不同调度测试。
])

#exercise-box("19.8", [
继续练习20.2。加入“自适应积分”：在需要时细化步长。这意味着迭代耗时不再可预测。
+ 用 `omp parallel for` 构造并行化循环。和上一实验一样，起初可能看到错误结果。用 `reduction` 子句修复。
+ 代码现在应有不错加速比，但可能不是所有核心。通过调整调度可获得完全线性加速。先用 `schedule(static,n)`，试验 $n$ 值。何时能获得更好加速比？解释。
+ 由于代码有一定动态性，试试 `schedule(dynamic)`。这实际上会给出相当差的结果。为什么？改用 `schedule(dynamic,n)`，试验 $n$ 值。
+ 最后使用 `schedule(guided)`，OpenMP 使用启发式。结果如何？
])

#exercise-box("19.9", [
编写不带主元的 LU 分解算法：
```c
for k=1,n:
  A[k,k] = 1./A[k,k]
  for i=k+1,n:
    A[i,k] = A[i,k]/A[k,k]
    for j=k+1,n:
      A[i,j] = A[i,j] - A[i,k]*A[k,j]
```
+ 论证不能并行化外层循环。
+ 论证可以并行化 $i$ 和 $j$ 循环。
+ 通过关注 $i$ 循环并行化算法。为什么按行存储的矩阵最适合这里给出的算法？如果矩阵按列存储你会怎么做？
+ 论证在默认调度下，如果一行在一个迭代中由一个线程更新，很可能在另一个迭代中由另一个线程更新。能否找到调度循环迭代使这不发生？这样做有什么实际理由？
])

调度可以显式声明、通过 `OMP_SCHEDULE` 环境变量运行时设置，或指定 `auto` 留给运行时系统。尤其在后两种情况下，你可能想用 `omp_get_schedule`（OpenMP 5.1 起）查询当前调度：

```c
int omp_get_schedule(omp_sched_t * kind, int * modifier );
```

镜像调用是 `omp_set_schedule`，设置当调度值为 `runtime` 时使用的值。它实际上等价于设置环境变量 `OMP_SCHEDULE`。

```c
void omp_set_schedule (omp_sched_t kind, int modifier);
```

可以用 `schedule` 子句设置的调度：

- *affinity*：用值 `omp_sched_affinity` 设置。
- *auto*：调度留给实现；用值 `omp_sched_auto` 设置。
- *static*：值 1。modifier 参数是 chunk 大小；也可用值 `omp_sched_static` 设置。
- *dynamic*：值 2。modifier 参数是 chunk 大小，默认 1；也可用 `omp_sched_dynamic` 设置。
- *guided*：值 3。modifier 参数是 chunk 大小；用 `omp_sched_guided` 设置。
- *runtime*：使用 `OMP_SCHEDULE` 环境变量的值；用 `omp_sched_runtime` 设置。

可以对调度应用一些修饰符：

- `monotonic` 和 `nonmonotonic` 决定每个线程按顺序还是任意顺序执行迭代；
- `simd` 把 chunk 向上舍入到 simd 宽度的倍数：
```c
schedule( simd:static,7 )
```
很可能得到 chunk 大小 8。

== 计时实验

=== 索引方案

对二维循环，有几种处理索引的方式：

+ 可以用嵌套循环，把 `i,j` 索引转换为线性索引：
```c
// collapse.cxx
#       pragma omp parallel for
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            data[ i*nsize+j] += sqrt(x*y);
#       pragma omp parallel for reduction(+:s)
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            s + sqrt(data[ i*nsize+j]);
```
+ 相同，但使用 `collapse(2)` 指令：
```c
#       pragma omp parallel for collapse(2)
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            data[ i*nsize+j] += sqrt(x*y);
#       pragma omp parallel for reduction(+:s) collapse(2)
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            s + sqrt(data[ i*nsize+j]);
```
+ 用 C++23 `mdspan` 可以使用真正二维索引：
```c
#       pragma omp parallel for
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            mdata[ i,j] += sqrt(x*y);
#       pragma omp parallel for reduction(+:s)
        for ( int i=0; i<nsize; i++ )
          for ( int j=0; j<nsize; j++ )
            s + sqrt(mdata[ i,j]);
```
+ 最后，对于带边界条件的 PDE，使用只遍历数组内部的嵌套循环：
```c
#       pragma omp parallel for
        for ( int i=1; i<nsize-1; i++ )
          for ( int j=1; j<nsize-1; j++ )
            data[ i*nsize+j] += sqrt(x*y);
#       pragma omp parallel for reduction(+:s)
        for ( int i=1; i<nsize-1; i++ )
          for ( int j=1; j<nsize-1; j++ )
            s + sqrt(data[ i*nsize+j]);
```

结果见图19.6（数据表见下）。这些结果在 TACC Frontera 集群、56 核双 socket Intel Cascade Lake 处理器上运行。

#figbox("19.6", table(columns: 2, [方案], [相对表现], [TwoD], [与最佳方案基本相同], [Collapse], [性能退化], [MDspan], [略差于最佳], [Inner], [与 TwoD 类似]), [二维并行循环的不同索引方式（定性汇总）])

#figbox("19.7", table(columns: 2, [方案], [相对表现], [TwoD], [与最佳方案基本相同], [Collapse], [性能退化], [MDspan], [略差于最佳], [Inner], [与 TwoD 类似]), [五点 Laplace 循环的不同索引方式（定性汇总）])

结论是各方案表现大致相同。令人惊讶的是 `collapse(2)` 使性能退化。“inner”方案索引中的间隙似乎无关紧要。`mdspan` 索引略差于最佳方案。

=== OpenMP 循环与 C++ 标准算法

#notebox("C++", [并行标准算法], [
C++17/20 标准为标准算法（`algorithm` 库中对容器的操作）引入了执行策略概念。这种并行化通常通过 TBB 完成。
])

例如，考虑素数标记：创建数组，`p[i]` 在 `i` 为素数时为 1，否则为 0。

```c
#pragma omp parallel for \
  schedule(static)
 for ( int i=0; i<nsize; i++) {
   results[i] =
     one_if_prime( number(i) );
 }
```
```c
// primepolicy.cpp
transform
  ( std::execution::par,
    numbers.begin(),numbers.end(),
    results.begin(),
    [] (int n ) -> int {
      return one_if_prime(n); }
    );
```

#figbox("19.8", table(columns: 2, [调度], [相对表现], [TBB Policy], [低线程数有竞争力，高线程数落后], [Static], [随线程数扩展], [Dynamic], [随线程数扩展]), [负载不均衡算法：执行策略、OpenMP 静态调度、OpenMP 动态调度])

结果发现（图19.8），对低线程数，并行算法与 OpenMP 循环并行有竞争力，但高线程数时没有。

== 归约

到目前为止关注迭代独立的循环。归约是一类常见的带依赖循环。第20章对归约有扩展讨论。

#notebox("C++", [性能比较], [
图19.8给出了 OpenMP 归约与 C++ 执行策略之间的性能比较。
])

== 嵌套循环

=== 折叠嵌套循环

一般来说，要分给若干线程的工作越多，并行化越高效。在并行循环语境中，可以通过并行化所有层循环而不仅仅是外层来增加工作量。

例如在：

```c
for ( int i=0; i<N; i++ )
  for ( int j=0; j<N; j++ )
    A[i][j] = B[i][j] + C[i][j]
```

中所有 $N^2$ 次迭代独立，但普通 `omp for` 指令只并行化一层。`collapse` 子句会并行化多于一层：

```c
#pragma omp for collapse(2)
for ( int i=0; i<N; i++ )
  for ( int j=0; j<N; j++ )
    A[i][j] = B[i][j] + C[i][j]
```

只能折叠完全嵌套的循环，即外层循环的循环体只能由内层循环构成；外层循环体中内层循环前后不能有语句。也就是说，下面两个循环：

```c
for ( int i=0; i<N; i++ ) {
  y[i] = 0.;
  for ( int j=0; j<N; j++)
    y[i] += A[i][j] * x[j]
}
```

不能折叠。

#exercise-box("19.10", [
可以把上面的代码重写为：
```c
for (int i=0; i<N; i++)
  y[i] = 0.;
for (int i=0; i<N; i++) {
  for (int j=0; j<N; j++)
    y[i] += A[i][j] * x[j]
}
```
现在对嵌套循环使用 `collapse` 正确吗？
])

#exercise-box("19.11", [
考虑矩阵转置代码：
```c
void transposer(int n, int m, double *dst, const double *src) {
   int blocksize;
   for (int i = 0; i < n; i += blocksize) {
      for (int j = 0; j < m; j += blocksize) {
          // transpose the block beginning at [i,j]
          for (int k = i; k < i + blocksize; ++k) {
              for (int l = j; l < j + blocksize; ++l) {
                  dst[k + l*n] = src[l + k*m];
               }
          }
      }
   }
}
```
假设 `src` 和 `dst` 数组不相交，哪些循环可并行，能折叠多少层？
])

=== 数组遍历

考虑数组：

```c
  float Amat[N][N];
  float xvec[N],yvec[N];
```

以及操作 $s <- y^t A x$。

+ 将其写成 OpenMP 并行双重循环。
+ 论证矩阵 $A$ 可以按两种方式遍历：先行后列，或先列后行，在精确算术中给出相同结果。
+ 论证可以用 `collapse` 指令折叠循环。
+ 现在除顺序代码外有 4 个变体。给它们计时。

你会发现行/列（或行主序）变体更快。能找出原因吗？

== 有序迭代

并行循环中并行执行的迭代不按锁步执行。这意味着在

```c
#pragma omp parallel for
for ( ... i ... ) {
  ... f(i) ...
  printf("something with %d\n",i);
}
```

中，并非所有函数求值都大致同时发生，然后所有打印语句发生。打印语句可以按任意顺序发生。`ordered` 子句配合 `ordered` 指令可以强制按正确顺序执行：

```c
#pragma omp parallel for ordered
for ( ... i ... ) {
  ... f(i) ...
  #pragma omp ordered
  printf("something with %d\n",i);
}
```

示例代码结构：

```c
#pragma omp parallel for shared(y) ordered
for ( ... i ... ) {
  int x = f(i)
  #pragma omp ordered
  y[i] += f(x)
  z[i] = g(y[i])
}
```

有一个限制：每次迭代只能遇到一个 `ordered` 指令。

== `nowait`

OpenMP 循环是工作共享构造，之后并行区域中的执行回到复制执行。为了同步，OpenMP 插入一个 `barrier`，意味着线程互相等待到达该点。详见第23.1.1节。

工作共享构造末尾的隐式栅栏可以用 `nowait` 子句取消。其效果是已完成的线程可以继续并行区域中的下一段代码：

```c
#pragma omp parallel
{
  #pragma omp for nowait
  for (int i=0; i<N; i++) {
    ...
  }
  // more parallel code
}
```

在下面例子中，完成第一个循环的线程可以开始第二个。注意这要求两个循环有相同调度。这里指定静态调度，使迭代在线程间的调度相同：

```c
#pragma omp parallel
{
  x = local_computation()
  #pragma omp for schedule(static) nowait
  for (int i=0; i<N; i++) {
    x[i] = ...
  }
#pragma omp for schedule(static)
  for (int i=0; i<N; i++) {
    y[i] = ... x[i] ...
  }
}
```

== While 循环

OpenMP 只能处理 `for` 循环：while 循环不能并行化。因此需要变通。while 循环例如用于搜索数据：

```c
while ( a[i]!=0 && i<imax ) {
 i++; }
// now i is the first index for which a[i] is zero.
```

用检查所有位置的 for 循环替代：

```c
result = -1;
#pragma omp parallel for
for (int i=0; i<imax; i++) {
  if (a[i]!=0 && result<0) result = i;
}
```

#exercise-box("19.12", [
证明这段代码有竞态条件。
])

可以通过把条件改为临界区（第23.2.2节）修复竞态。在这个每迭代工作量很小的特定例子中，那很可能效率低（为什么？）。更高效的方案使用 `lastprivate` pragma：

```c
result = -1;
#pragma omp parallel for lastprivate(result)
for (int i=0; i<imax; i++) {
  if (a[i]!=0) result = i;
}
```

现在解决了一个略有不同的问题：结果变量包含 `a[i]` 为零的*最后*位置。

== 复习问题

#exercise-box("19.13", [
下面循环可以用 `parallel for` 并行化。添加 `collapse(2)` 指令正确吗？
```c
for (int i=0; i<N; i++) {
  y[i] = 0.;
  for (int j=0; j<N; j++)
  y[i] += A[i][j] * x[j]
}
```
])
#exercise-box("19.14", [
对下面嵌套循环问同样的问题：
```c
for (int i=0; i<N; i++)
y[i] = 0.;
for (int i=0; i<N; i++) {
  for (int j=0; j<N; j++)
  y[i] += A[i][j] * x[j]
}
```
])
#exercise-box("19.15", [
在这个三重循环中：
```c
for (int i=0; i<n; i++)
  for (int j=0; j<n; j++)
    for (int k=0; k<kmax; k++)
      x[i][j] += f(i,j,k)
```
用什么 OpenMP 指令？能折叠所有层吗？循环边界有关系吗？
])
