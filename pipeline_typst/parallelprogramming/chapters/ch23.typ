#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(23, "OpenMP 同步", "OpenMP synchronization")

在上面声明并行区域的构造中，你对线程执行所分配工作的顺序几乎没有控制。本节讨论*同步*构造：告诉线程让其做事顺序具有某种顺序的方式。

- `critical`：代码段一次只能由一个线程执行；见第23.2.2节。
- `atomic`：单个内存位置的*原子更新*。只支持某些语法模式。加入它是为了利用硬件对原子更新的支持。
- `barrier`：第23.1节。
- 锁：相应小节。
- `flush`：第23.4节。

循环相关同步构造前面已讨论：`ordered`（第19.7节）、`nowait`（第19.8节）。

== Barrier

`barrier` 定义代码中的一个点，所有活动线程在此停止直到所有线程到达。借此可以保证某些计算已完成。例如下面片段中，`y` 的计算不能继续，直到另一个线程算出其 `x` 值。

```c
#pragma omp parallel
{
  int mytid = omp_get_thread_num();
  x[mytid] = some_calculation();
  y[mytid] = x[mytid]+x[mytid+1];
}
```

可以用 `barrier` pragma 保证：

```c
#pragma omp parallel
{
  int mytid = omp_get_thread_num();
  x[mytid] = some_calculation();
  #pragma omp barrier
  y[mytid] = x[mytid]+x[mytid+1];
}
```

=== 隐式栅栏

除了插入显式栅栏的 barrier 指令，工作共享构造后有*隐式栅栏*；见第21.3节。因此下面代码是良定义的：

```c
#pragma omp parallel
{
  #pragma omp for
  for (int mytid=0; mytid<number_of_threads; mytid++)
    x[mytid] = some_calculation();
  #pragma omp for
  for (int mytid=0; mytid<number_of_threads-1; mytid++)
    y[mytid] = x[mytid]+x[mytid+1];
}
```

也可以把每个并行循环放在自己的并行区域中，但区域之间创建和删除线程组有一定开销。

并行区域结束时线程组解散，只有主线程继续。因此*并行区域末尾有隐式栅栏*。这种栅栏行为可以用 `nowait` 子句取消。

你常会看到这种惯用法：

```c
#pragma omp parallel
{
  #pragma omp for nowait
  for (i=0; i<N; i++)
    a[i] = // some expression
  #pragma omp for
  for (i=0; i<N; i++)
    b[i] = ...... a[i] ......
```

这里 `nowait` 子句意味着线程可以开始第二个循环，而其他线程仍在第一个循环上工作。由于两个循环使用相同调度，使用 `a[i]` 的迭代确实可以依赖该值已计算。

=== 栅栏惯用法

用显式栅栏替代隐式栅栏可以构成更大的并行区域，从而减少线程创建成本：

多个并行区域：

```c
#pragma omp parallel
// some workshare

#pragma omp parallel
// another workshare
```

合并为一个：

```c
#pragma omp parallel
{
  // some workshare
  #pragma omp barrier
  // another workshare
}
```

例如，虽然 while 循环严格来说可并行化，可以把循环包围在并行区域中并用栅栏同步：

```c
#pragma omp parallel
{
  while ( /* something * ) {
    // single thread code
    #pragma omp barrier
    #pragma omp for
      for ( /* ... */ ) ...
  }
}
```

== 互斥

有时需要限制一段代码一次只能由一个线程执行。这样的代码称为临界区，OpenMP 有几种实现机制。

=== 竞态条件

OpenMP 基于共享内存，有出现*竞态条件*的可能。当两个线程访问同一数据项且至少一个访问是写时发生。竞态条件的问题在于程序员便利性与高效执行相冲突。

简单例子：

```c
// race.c
#pragma omp parallel for shared(counter)
  for (int i=0; i<count; i++)
    counter += f(counter,i);
  printf("Counter should be %d, is %d\n",
	 count,counter);
```
```text
On 1 threads:
Counter should be 100000, is 100000
On 2 threads:
Counter should be 100000, is 100000
On 4 threads:
Counter should be 100000, is 75000
On 8 threads:
Counter should be 100000, is 87500
On 12 threads:
Counter should be 100000, is 100000
```

多个线程访问单个数据项的基本规则是：

任何被一个线程*写入*的内存位置，在同一并行区域中不能被另一个线程*读取*，如果没有做同步。

关于最后一点：任何工作共享构造都以隐式栅栏结束，所以在栅栏前写的数据可以在栅栏后安全读取。

=== `critical` 与 `atomic`

有两个用于临界区的 pragma：`critical` 和 `atomic`。两者在技术意义上都表示*原子操作*。第一个是通用的，可包含任意指令序列；第二个更受限但有性能优势。

初学者常倾向于在循环更新中使用 `critical`：

```c
#pragma omp parallel
{
  int mytid = omp_get_thread_num();
  double tmp = some_function(mytid);
  // This Works, but Not Best Solution:
  #pragma omp critical
  sum += tmp;
}
```

但这其实应当用 `reduction` 子句完成，效率高得多。

#figbox("23.1", image("../figures/img/omp-idle.png", width: 80%), [临界区引起的空闲时间])

图23.1说明临界区如何引起空闲时间：线程必须在初始栅栏等待，直到轮到它进入临界区。实际上执行变成顺序的！

临界区的好用途是写文件或更新数据库。

#exercise-box("23.1", [
考虑一个每次迭代更新变量的循环：
```c
#pragma omp parallel for shared(result)
  for ( i ) {
      result += some_function_of(i);
  }
```
定性讨论以下两者的区别：
- 把更新语句变成临界区；
- 让线程累加到私有变量 `tmp`，如上面所示，然后在循环后求和。
对第一种情况做 Amdahl 式定量分析：假设在 $p$ 个线程上做 $n$ 次迭代，每次迭代有占比例 $f$ 的临界区。假设迭代数 $n$ 是线程数 $p$ 的倍数，也假设默认静态循环分配。
])

临界区是把现有代码变成正确并行代码的简单方式。但它有性能劣势，有时需要更彻底的重写。

临界区通过获取锁工作，锁有相当大的开销。此外，如果代码有多个临界区，它们都互斥：如果一个线程在一个临界区中，其他临界区都被阻塞。

可以通过命名缓解临界区互斥的问题：

```c
#pragma omp critical (optional_name_in_parens)
```

另一方面，`atomic` 节的语法限于更新单个内存位置，但这些节不互斥，且可以更高效，因为它们假设有硬件机制使其临界。见下一节。

=== `atomic` 构造

`critical` 构造可以包围任意代码块，而 `atomic` 子句有有限形式之一，硬件很可能支持。它们由对变量的赋值组成：

```c
x++;
// or:
x += y;
```

或：

```c
v = x; x++;
```

也可能与读取该变量组合：

```c
    x++; x += 1.5;
```

原子规范还有各种细化：

+ `omp atomic write` 后跟对共享变量的单个赋值语句。
+ `omp atomic read` 后跟从共享变量的单个赋值语句。
+ `omp atomic` 等价于 `omp atomic update`；它允许如下语句：
```c
void omp_init_lock(omp_lock_t *lock);
void omp_destroy_lock(omp_lock_t *lock);
```
+ `omp atomic capture` 可以容纳类似 `omp atomic update` 的单条语句，或本质上组合 `read` 和 `update` 形式的块。

== 锁

OpenMP 还有传统的锁机制。锁有点像临界区：它保证某些指令一次只能被一个进程执行。然而临界区确实关于代码；锁关于数据。用锁确保某些数据元素一次只能被一个进程接触。

=== 例程

创建/销毁：

```c
void omp_set_lock(omp_lock_t *lock);
void omp_unset_lock(omp_lock_t *lock);
```

设置和释放：

```c
int omp_test_lock();
```

由于设置调用是阻塞的，还有：

```c
// lock.c
omp_lock_t the_lock;
omp_init_lock( &the_lock );
omp_destroy_lock( &the_lock );
```

如果成功设置锁则返回 true；否则返回 false 并继续执行下一条语句。

解除锁需要由设置它的线程完成。

简单示例：

创建和销毁：

```c
#pragma omp parallel
  {
    omp_set_lock( &the_lock );
    sum += omp_get_thread_num();
    omp_unset_lock( &the_lock );
  }
```

使用：

```c
#pragma omp parallel shared(a, b, nthreads, locka, lockb)
  #pragma omp sections nowait
    {
    #pragma omp section
      {
      omp_set_lock(&locka);
      for (i=0; i<N; i++)
        a[i] = ..

      omp_set_lock(&lockb);
      for (i=0; i<N; i++)
        b[i] = .. a[i] ..
      omp_unset_lock(&lockb);
      omp_unset_lock(&locka);
      }

    #pragma omp section
      {
      omp_set_lock(&lockb);
      for (i=0; i<N; i++)
        b[i] = ...

      omp_set_lock(&locka);
      for (i=0; i<N; i++)
        a[i] = .. b[i] ..
      omp_unset_lock(&locka);
      omp_unset_lock(&lockb);
      }
    }  /* end of sections */
  }  /* end of parallel region */
```

锁操作隐式有 `flush`；见第23.4节。

#exercise-box("23.2", [
下面代码中，一个进程设置数组 A 然后用它更新 B；另一个进程设置数组 B 然后用它更新 A。论证代码可能死锁。如何修复？
```c
// lockobject.cpp
class atomic_int {
private:
  omp_lock_t the_lock;
  int _value{0};
public:
  atomic_int() {
    omp_init_lock(&the_lock);
  };
  atomic_int( const atomic_int& )
      = delete;
  atomic_int& operator=( const atomic_int& )
      = delete;
  ~atomic_int() {
    omp_destroy_lock(&the_lock);
  };
```
])

=== 示例：Mandelbrot 集

第49.2.2节有一种基于锁定包含待处理坐标的 FIFO 的 Mandelbrot 集方法。

=== 示例：带原子更新的对象

C++ 等面向对象语言允许语法简化，例如把锁定和解锁动作构建到更新运算符中。

#notebox("C++", [重载运算符中的锁], [
```c
atomic_int my_object;
vector<std::thread> threads;
for (int ithread=0;
     ithread<NTHREADS;
     ithread++) {
  threads.push_back
    ( std::thread(
      [=,&my_object] () {
        for (int iop=0; iop<nops; iop++)
          my_object += 1; } ) );
}
for ( auto &t : threads )
  t.join();
```
运行：
```c
int main() {
  value = new int[nmax+1];
  value[0] = 1;
  value[1] = 1;
  fib(10);
}

int fib(int n) {
  int i, j, result;
  if (n>=2) {
    i=fib(n-1); j=fib(n-2);
    value[n] = i+j;
  }
  return value[n];
}
```
])

=== 示例：直方图/分箱

见第29.1节。

=== 嵌套锁

上面的锁如果已锁住就不能再锁。嵌套锁可以被同一线程多次锁定后再解锁。

- `omp_init_nest_lock`
- `omp_destroy_nest_lock`
- `omp_set_nest_lock`
- `omp_unset_nest_lock`
- `omp_test_nest_lock`

== 宽松内存模型

`flush`：

- 在*并行区域*开始和结束时隐式刷新所有变量。
- 在每个栅栏（无论显式还是隐式，例如*工作共享*末尾）刷新。
- 在*临界区*入口和出口。
- 当*锁*设置或解除时。

== 示例：Fibonacci 计算

*Fibonacci 序列*递归定义为 $F(0)=1$、$F(1)=1$、$F(n)=F(n-1)+F(n-2)$（$n>=2$）。

先勾勒基本单线程解。朴素代码：

```c
int main() {
  value = new int[nmax+1];
  value[0] = 1;
  value[1] = 1;
  fib(10);
}

int fib(int n) {
  int i, j, result;
  if (n>=2) {
    i=fib(n-1); j=fib(n-2);
    value[n] = i+j;
  }
  return value[n];
}
```

然而这低效，因为大多数中间值会被计算多次。通过记录哪些结果已知来解决：

```c
  ...
  done = new int[nmax+1];
  for (i=0; i<=nmax; i++)
    done[i] = 0;
  done[0] = 1;
  done[1] = 1;
  ...
int fib(int n) {
  int i, j;
  if (!done[n]) {
    i = fib(n-1); j = fib(n-2);
    value[n] = i+j; done[n] = 1;
  }
  return value[n];
}
```

OpenMP 并行解需要两个不同想法。首先，用任务并行化递归：

```c
int fib(int n) {
  int i, j;
  if (n>=2) {
  #pragma omp task shared(i) firstprivate(n)
    i=fib(n-1);
  #pragma omp task shared(j) firstprivate(n)
    j=fib(n-2);
  #pragma omp taskwait
    value[n] = i+j;
  }
  return value[n];
}
```

这算出正确解，但与朴素单线程解一样，它重算许多中间值。

朴素地加入 `done` 数组会导致数据竞争，很可能得到错误解：

```c
int fib(int n) {
  int i, j, result;
  if (!done[n]) {
  #pragma omp task shared(i) firstprivate(n)
    i=fib(n-1);
  #pragma omp task shared(i) firstprivate(n)
    j=fib(n-2);
  #pragma omp taskwait
    value[n] = i+j;
    done[n] = 1;
  }
  return value[n];
}
```

例如，不能保证 `done` 数组比 `value` 数组更晚更新，所以线程可能认为 `done[n-1]` 为真，但 `value[n-1]` 还没有正确值。

一个解决方案是使用锁，并确保对给定索引 `n`，值 `done[n]` 和 `value[n]` 从不同时被多于一个线程接触：

```c
int fib(int n)
{
  int i, j;
  omp_set_lock( &(dolock[n]) );
  if (!done[n]) {
  #pragma omp task shared(i) firstprivate(n)
    i = fib(n-1);
  #pragma omp task shared(j) firstprivate(n)
    j = fib(n-2);
  #pragma omp taskwait
    value[n] = i+j;
    done[n] = 1;
  }
  omp_unset_lock( &(dolock[n]) );
  return value[n];
}
```

这个解正确，在不再重算任何值的意义上最优高效，并使用任务获得并行执行。

不过，该解的效率只差一个常数。即使值已经算出因此只会被读取，仍会设置锁。可以用复杂的临界区用法解决，但我们略过。
