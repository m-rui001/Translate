#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(29, "OpenMP 示例", "OpenMP examples")

== 直方图

直方图是把大量对象计数到少量箱中的方式：

```c
for ( i /* lots of cases */ )
  bin[ property(i) ]++;
```

没有特定应用时，让箱号为随机：

```c
// histogramwrong.c
for ( long int experiment=0; experiment<nexperiments; ++experiment ) {
  int bin;
  for ( int r=0; r<1000; r++ ) bin = rand_r(&seed)%nbins;
  bins[bin]++;
}
```

（这里用 `rand_r` 作为 `rand` 的线程安全变体。）

#exercise-box("29.1", [
只在其周围放一个并行区域来实现这段代码。观察箱的总和不是执行案例总数。为什么？试验线程数和箱数。
])

这个代码最简单的正确解使用归约。语法见第20.2.2节。

#exercise-box("29.2", [
用归约得到直方图的正确结果。研究运行时间作为线程数和箱数的函数。仅 C++：能做出带重载加运算符的直方图类吗？
])

另一个方案是使用锁；相应小节。这里每个箱有一个锁：

```c
// histogramlock.c
omp_lock_t locks[nbins];
```

每次想更新一个箱时，先锁定它。

#exercise-box("29.3", [
用锁编写正确的直方图代码。研究运行时间作为线程数和箱数的函数。仅 C++：能做一个包含锁的箱类吗？重载递增运算符，或用递增函数来设置/解除锁。
])

你看到运行时间随箱数增加而下降了吗？能解释吗？

== N 体问题

所谓 N 体问题出现在我们描述（可能很大的）若干实体在重力等力下的相互作用时。例子有分子动力学和星团。

虽然有利用力随距离衰减的巧妙算法，这里考虑显式计算所有相互作用的朴素算法。

粒子有 $x,y$ 坐标和质量 $c$。对两个粒子 $(x_1,y_1,c_1)$ 与 $(x_2,y_2,c_2)$，粒子 2 对粒子 1 的力为：

$F_(1 2) = (c_1 dot c_2)/(sqrt((x_2-x_1)^2 + (y_2-y_1)^2)) dot arrow(r)_(1 2)$

其中 $arrow(r)_(1 2)$ 是从粒子 2 指向粒子 1 的单位向量。对 $n$ 个粒子，每个粒子 $i$ 受力：

$F_i = sum_(j != i) F_(i j)$。

先从几个构建块开始。

```c
// molecularstruct.c
struct point{ double x,y; double c; };
struct force{ double x,y; double f; };

/* Force on p1 from p2 */
struct force force_calc( struct point p1,struct point p2 ) {
  double dx = p2.x - p1.x, dy = p2.y - p1.y;
  double  f = p1.c * p2.c / sqrt( dx*dx + dy*dy );
  struct force exert = {dx,dy,f};
  return exert;
}
```

力的累加：

```c
void add_force( struct force *f,struct force g ) {
  f->x += g.x; f->y += g.y; f->f += g.f;
}
void sub_force( struct force *f,struct force g ) {
  f->x -= g.x; f->y -= g.y; f->f += g.f;
}
```

在 C++ 中可以有一个带加法运算符的类：

```cpp
// molecular.cxx
class force {
private:
  double _x{0.},_y{0.}; double _f{0.};
public:
  force() {};
  force(double x,double y,double f)
    : _x(x),_y(y),_f(f) {};
```
```cpp
force operator+( const force& g ) {
  return { _x+g._x, _y+g._y, _f+g._f };
}
```

供参考，这是顺序代码：

```c
for (int ip=0; ip<N; ip++) {
  for (int jp=ip+1; jp<N; jp++) {
    struct force f = force_calc(points[ip],points[jp]);
    add_force( forces+ip,f );
    sub_force( forces+jp,f );
  }
}
```

这里 $F_(i j)$ 只对 $j>i$ 计算，然后同时加到 $F_i$ 和 $F_j$。

在 C++ 中使用重载运算符：

```cpp
for (int ip=0; ip<N; ip++) {
  for (int jp=ip+1; jp<N; jp++) {
    force f = points[ip].force_calc(points[jp]);
    forces[ip] += f;
    forces[jp] -= f;
  }
}
```

#exercise-box("29.4", [
论证外层循环和内层循环都不能直接并行化。
])

现在探索多种不同并行化策略。所有测试在 TACC Frontera 集群上进行，该集群有双 socket Intel Cascade Lake 节点，共 56 核。代码使用 1 万个粒子，每个相互作用评估重复 10 次以消除缓存加载效应。

=== 解 1：无冲突写

第一次尝试高效并行代码时，计算完整的 $N^2$ 相互作用。一个解法是为所有 $i,j$ 计算 $F_(i j)$，从而没有冲突写。

```c
for (int ip=0; ip<N; ip++) {
	struct force sumforce;
	sumforce.x=0.; sumforce.y=0.; sumforce.f=0.;
#pragma omp parallel for reduction(+:sumforce)
  for (int jp=0; jp<N; jp++) {
    if (ip==jp) continue;
    struct force f = force_calc(points[ip],points[jp]);
    sumforce.x += f.x; sumforce.y += f.y; sumforce.f += f.f;
  } // end parallel jp loop
  add_force( forces+ip, sumforce );
} // end ip loop
```

在 C++ 中使用可以对任何有加法运算符的类归约这一事实：

```cpp
for (int ip=0; ip<N; ip++) {
  force sumforce;
  #pragma omp parallel for reduction(+:sumforce)
  for (int jp=0; jp<N; jp++) {
    if (ip==jp) continue;
    force f = points[ip].force_calc(points[jp]);
    sumforce += f;
  } // end parallel jp loop
  forces[ip] += sumforce;
} // end ip loop
```

这把标量工作量增加了两倍，但令人惊讶的是，单线程上运行时间反而改善：相对于所谓“最优”代码测得加速比 `6.51`。

#exercise-box("29.5", [
如何解释？
])

#figbox("29.1", table(columns: 2, [线程数], [归约变体相对顺序代码的加速比], [1],[5.42], [18],[9.69], [37],[3.97], [56],[2.07]), [归约变体相对顺序代码的加速比])

然而，增加线程数对策略收益有限。图29.1显示加速比不仅次线性：它实际上随核心数增加而下降。

#exercise-box("29.6", [
如何解释？
])

=== 解 2：使用原子操作

接下来尝试并行化外层循环。

```c
#pragma omp parallel for schedule(guided,4)
      for (int ip=0; ip<N; ip++) {
        for (int jp=ip+1; jp<N; jp++) {
          struct force f = force_calc(points[ip],points[jp]);
          add_force( forces+ip,f );
          sub_force( forces+jp,f );
        }
      }
```

为处理冲突的 `jp` 写，使写成为原子：

```c
void sub_force( struct force *f,struct force g ) {
  #pragma omp atomic
  f->x -= g.x;
  #pragma omp atomic
  f->y -= g.y;
  #pragma omp atomic
  f->f += g.f;
}
```

这相当有效，如图29.2所示。

#figbox("29.2", table(columns: 2, [线程数], [带原子更新的三角循环加速比], [1],[1.02], [18],[7.43], [37],[13.11], [56],[17.11]), [带原子更新的三角循环加速比])

=== 解 3：所有相互作用原子化

但如果决定使用原子更新，可以取完整方形循环，折叠两个循环，并使每次写原子化。

```c
#pragma omp parallel for collapse(2)
      for (int ip=0; ip<N; ip++) {
        for (int jp=0; jp<N; jp++) {
          if (ip==jp) continue;
          struct force f = force_calc(points[ip],points[jp]);
          add_force( forces+ip, f );
        } // end parallel jp loop
      } // end ip loop
```

图29.3显示这相当接近完美。

#figbox("29.3", table(columns: 2, [线程数], [原子全相互作用计算加速比], [1],[0.65], [18],[11.7], [37],[23.9], [56],[36.1]), [原子全相互作用计算的加速比])

所有策略在一张图中如图29.4（数据表）。

#figbox("29.4", table(columns: 5, [线程数], [Sequential], [Inner reduction], [Triangle atomic], [Full atomic], [1],[1.00],[5.42],[0.99],[0.88], [18],[1.00],[9.69],[7.02],[15.8], [37],[1.00],[3.97],[11.3],[32.3], [56],[1.00],[2.07],[14.4],[48.7]), [所有策略的加速比数据])

== 树遍历

OpenMP 任务非常适合处理树。

在*后序树遍历*中，访问根之前先访问子树。这是用于查找树的汇总信息（例如所有节点之和以及各子树节点之和）的遍历：

- 对所有子节点 $c$，计算和 $s_c$；
- $s <- sum_c s_c$。

另一个例子是矩阵分解：

$S = A_(3 3) - A_(3 1) A_(1 1)^(-1) A_(1 3) - A_(3 2) A_(2 2)^(-1) A_(2 3)$

其中两个逆 $A_(1 1)^(-1), A_(2 2)^(-1)$ 可以独立递归计算。

== 深度优先搜索

本节看“八皇后”问题，作为 DFS 例子：是否可能把八个皇后放在棋盘上使它们互不威胁？用 DFS，可能性搜索空间组织成一棵树——每个部分解导致下一步的若干可能——按特定方式遍历：一条可能性链尽可能延伸，然后搜索回溯到下一条链。

顺序实现很容易。主程序发起：

```c
placement initial; initial.fill(empty);
auto solution = place_queen(0,initial);
```

其中希望你能相信细节。

递归调用具有如下结构：

```c
optional<placement> place_queen(int iqueen,const placement& current) {
  for (int col=0; col<N; col++) {
    placement next = current;
    next.at(iqueen) = col;
    if (feasible(next)) {
      if (iqueen==N-1)
	return next;
      auto attempt = place_queen(iqueen+1,next);
      if (attempt.has_value())
	return attempt;
    } // end if(feasible)
  }
  return {};
};
```

（使用 C++17 `optional` 头文件。）在每个 `iqueen` 层：

- 遍历所有列位置；
- 过滤不可行的位置；
- 如果是最后一层则报告成功；或
- 否则递归继续下一层。

这个问题似乎是 OpenMP 任务的主要候选，所以从主程序的通常惯用法开始：

```cpp
placement initial; initial.fill(empty);
optional<placement> eightqueens;
#pragma omp parallel
#pragma omp single
eightqueens = place_queen(0,initial);
```

为每一列创建任务；由于它们在循环中，我们用 `taskgroup` 而不是 `taskwait`：

```c
#pragma omp taskgroup
  for (int col=0; col<N; col++) {
    placement next = current;
    next.at(iqueen) = col;
    #pragma omp task firstprivate(next)
    if (feasible(next)) {
    // stuff
    } // end if(feasible)
  }
```

然而顺序程序在循环中有 `return` 和 `break` 语句，这在 `taskgroup` 等工作共享构造中不允许。因此引入声明为共享的返回变量：

```cpp
// queens0.cxx
optional<placement> result = {};
#pragma omp taskgroup
for (int col=0; col<N; col++) {
  placement next = current;
  next.at(iqueen) = col;
  #pragma omp task firstprivate(next) shared(result)
  if (feasible(next)) {
    if (iqueen==N-1) {
	result = next;
    } else { // do next level
	auto attempt = place_queen(iqueen+1,next);
	if (attempt.has_value()) {
	  result = attempt;
	}
    } // end if(iqueen==N-1)
  } // end if(feasible)
}
return result;
```

所以这很容易，计算出正确解，并使用 OpenMP 任务。完成了吗？

#figbox("29.5", table(columns: 2, [使用核心数], [秒], [1],[2.7], [2],[4.1], [4],[2.0], [8],[1.0], [12],[0.68], [13],[0.63], [14],[0.59]), [使用 taskgroup 求解 $N=12$（Intel 编译器数据）])

实际上运行很慢，因为既然取消了循环中所有提前 break，实际上遍历了整个搜索树。（虽然不完全是广度优先。）图29.5为 Intel 编译器（2019 版）和 GNU 编译器（9.1 版）展示了这点。两种情况下，蓝色柱是仅有 `taskgroup` 指令的代码结果，时间作为核心数函数绘制。

我们看到对 Intel 编译器，运行时间确实随核心数下降。所以虽然计算过多（整个搜索空间），至少并行化有帮助。当线程数大于问题规模时并行化收益消失，这有些道理。

还看到 GCC 编译器在 OpenMP 任务上真的很差：运行时间实际上随线程数增加。

幸运的是，用 OpenMP 4 可以通过 `cancel` 任务组跳出循环：

```cpp
// queenfinal.cxx
if (feasible(next)) {
  if (iqueen==N-1) {
	result = next;
    #pragma omp cancel taskgroup
  } else { // do next level
	auto attempt = place_queen(iqueen+1,next);
	if (attempt.has_value()) {
	  result = attempt;
      #pragma omp cancel taskgroup
	}
  } // end if (iqueen==N-1)
} // end if (feasible)
```

令人惊讶的是，这并不会立即带来性能提升。原因是取消默认禁用，必须设置环境变量：

```text
OMP_CANCELLATION=true
```

#figbox("29.6", table(columns: 2, [使用核心数], [秒], [seq],[0.0004], [1],[0.001], [2],[0.004], [4],[0.006], [8],[0.005], [12],[0.01], [13],[0.011], [14],[0.010]), [使用 taskgroup 取消，Intel 编译器])

这样得到很好的性能，如图29.6所示，它列出了顺序时间以及带 `cancel` 指令代码的多核运行时间。运行时间现在大致与顺序时间相同。还有些问题：

- 为什么时间随核心数上升？
- 为什么多核代码比顺序代码慢；如果标量工作量（例如在 `feasible` 函数中）更大，并行代码会比顺序快吗？

这里未报告的一个观察是 GNU 编译器在有取消和无取消时运行时间基本相同。这再次说明 GNU 编译器在 OpenMP 任务上很差。

== 过滤数组元素

假设有一个元素数组（比方说整数），想构造只包含满足某测试 `f` 的元素的子数组：

```c
bool f(int);
```

#notebox("C++", [列表过滤示例], [
由于处理 `std::vector` 方便，只做 C++ 版本。
])

顺序代码如下：

```c
vector<int> data(100);
// fil the data
vector<int> filtered;
for ( auto e : data ) {
  if ( f(e) )
    filtered.push_back(e);
}
```

这里有两个问题。首先是过滤数组上的竞态条件。即使使用临界区修复，插入元素仍缺乏顺序。

解决的关键是让每个线程有局部数组，然后连接它们：

```c
#pragma omp parallel
{
  vector<int> local;
# pragma omp for
  for ( auto e : data ) {
    if ( f(e) ) {
      local.push_back(e);
    }
  }
  filtered += local;
}
```

其中对向量使用了追加操作：

```cpp
// filterreduct.cxx
template<typename T>
vector<T>& operator+=( vector<T>& me, const vector<T>& other ) {
  me.insert( me.end(),other.begin(),other.end() );
  return me;
};
```

=== 尝试 1：归约

可以用 plus-is 操作声明归约：

```cpp
#pragma omp declare reduction\
  (	\
	+:vector<int>:omp_out += omp_in	\
	) \
  initializer( omp_priv = vector<int>{} )
```

问题是 OpenMP 归约不能声明为非交换的，所以线程的贡献可能不按顺序出现。

```cpp
#pragma omp parallel \
  reduction(+ : filtered)
  {
    vector<int> local;
#   pragma omp for
    for ( auto e : data )
      if ( f(e) )
	local.push_back(e);
    filtered += local;
  }
```
```text
Mod 5: 80 85 90 95 100 5 10 15 20
25 30 35 40 45 50 55 60 65 70 75
```

=== 尝试 2：顺序追加

如果不用归约而显式追加，首先必须把该操作变成临界区。其次必须强制正确顺序。下面尝试通过保持共享计数器做到：

```cpp
// filteratomic.cxx
#   pragma omp critical
    if (threadnum==ithread) {
      filtered += local;
      ithread++;
```
```text
Mod 5: 5 10 15 20 25 30 35 40 45 50
```

问题是决定不是自己轮次的线程会直接跳过追加操作：没法告诉它们等待轮次。（可以试验 while 循环。）

最佳方案是使用完全不同的机制。

=== 尝试 3：使用任务

用任务可以实现自旋等待循环：

```cpp
#   pragma omp task \
      shared(filtered,ithread)
    {
// wait your turn
      while (threadnum>ithread) {
#       pragma omp taskyield
      }
// merge
      filtered += local;
      ithread++;
    }
```
```text
Mod 5: 5 10 15 20 25 30 35 40 45
50 55 60 65 70 75 80 85 90 95 100
```

== 线程同步

做生产者-消费者模型。这可以用 sections 实现：一个 section（生产者）在数据可用时设置标志，另一个（消费者）等待标志被设置。

```c
#pragma omp parallel sections
{
  // the producer
  #pragma omp section
  {
    ... do some producing work ...
    flag = 1;
  }
  // the consumer
  #pragma omp section
  {
    while (flag==0) { }
    ... do some consuming work ...
  }
}
```

这不起作用的一个原因是编译器会看到标志在生产节中从未使用，在消费节中从未改变，因此可能优化这些语句，甚至完全优化掉。

生产者需要做：

```c
... do some producing work ...
#pragma omp flush
#pragma atomic write
  flag = 1;
#pragma omp flush(flag)
```

消费者做：

```c
#pragma omp flush(flag)
while (flag==0) {
  #pragma omp flush(flag)
}
#pragma omp flush
```

严格说这段代码在 `flag` 变量上有竞态条件。

解决方案是使其成为原子操作并使用 `atomic` pragma：生产者有：

```c
#pragma atomic write
  flag = 1;
```

消费者：

```c
while (1) {
  #pragma omp flush(flag)
  #pragma omp atomic read
    flag_read = flag
  if (flag_read==1) break;
}
```
