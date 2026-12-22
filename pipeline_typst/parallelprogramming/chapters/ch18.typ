#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(18, "OpenMP 并行区域", "OpenMP parallel regions")

== 用并行区域创建并行性

在 OpenMP 中需要明确指示哪些段落是并行的。创建并行性（这里指创建线程组）用 `parallel` pragma 完成。由 `omp parallel` pragma 引导的块称为*并行区域*；它由新创建的线程组执行。这是 SPMD 模型的实例：所有线程执行同一段代码。

```c
#pragma omp parallel
{
  // this is executed by a team of threads
}
```

让块被所有线程完全相同地执行毫无意义。获得有意义并行代码的一种方法是使用函数 `omp_get_thread_num` 找出自己是哪个线程，并执行该线程专属的工作。该函数给出相对于当前线程组的编号；回想图17.3，新线程组可以递归创建。

还有函数 `omp_get_num_threads` 获取线程总数。

首先要做的是创建线程组。这通过并行区域完成。下面是一个非常简单例子，每个线程输出自己的编号：

```c
// hello.c
#pragma omp parallel
  {
    int t = omp_get_thread_num();
    printf("Hello world from %d!\n",t);
  }
```
```text
Hello world from 1!
Hello world from 0!
Hello world from 2!
Hello world from 3!
```

或用 Fortran：

```fortran
!! hello.F90
!$omp parallel
  print *,"Hello world!"
!$omp end parallel
```
```text
 Hello world from           1
 Hello world from           2
 Hello world from           3
 Hello world from           0
```

#notebox("C++", [并行中的输出流], [
使用 `cout` 可能产生杂乱输出：行可能在每个 `<<` 处断开。使用 `stringstream` 形成单个流再输出。
```cpp
// hello.cpp
#pragma omp parallel
  {
    int t = omp_get_thread_num();
    stringstream proctext;
    proctext << "Hello world from "
             << t << '\n';
    cerr << proctext.str();
  }
```
])

#notebox("C++", [lambda 中的并行区域], [
OpenMP 并行区域可以在函数中，包括 lambda 表达式中。
```cpp
const int s = [] () {
  int s;
#   pragma omp parallel
#   pragma omp master
  s = 2 * omp_get_num_threads();
  return s; }();
```
（“立即调用函数表达式”。）
])

下面的例子把并行性用于实际计算：

```c
result = f(x)+g(x)+h(x)
```

可以这样并行化：

```c
double result,fresult,gresult,hresult;
#pragma omp parallel
{ int num = omp_get_thread_num();
  if (num==0)      fresult = f(x);
  else if (num==1) gresult = g(x);
  else if (num==2) hresult = h(x);
}
result = fresult + gresult + hresult;
```

这段代码对应刚讨论的模型：

- 紧接着并行块之前，一个线程在执行代码。主程序中这是初始线程。
- 块开始时创建新线程组，块之前活动的线程成为该组的主线程。
- 块之后只有主线程活动。
- 块内有线程组：组中每个线程执行块体，并可访问外围环境的所有变量。线程数可通过多种方式确定；后面会讲。

#remark-box([
未来版本的 OpenMP 中，主线程将称为 primary 线程。在 5.1 中 master 构造将弃用，由 `masked`（带附加功能）取代。在 6.0 中 master 将从规范中消失，包括 `proc_bind` master“变量”和组合 master 构造（master taskloop 等）。
])

#exercise-box("18.1", [
在并行区域外调用 `omp_get_thread_num` 和 `omp_get_num_threads` 会发生什么？
])

== 嵌套并行

如果从并行区域内调用一个函数，而该函数本身包含并行区域，会发生什么？

```c
int main() {
  ...
#pragma omp parallel
  {
  ...
  func(...)
  ...
  }
} // end of main
```
```c
void func(...) {
#pragma omp parallel
  {
  ...
  }
}
```

由于任何线程都可以创建线程组，你可能期望每个线程在调用 `func` 时都会创建自己的新线程组。这称为嵌套并行，确实如此工作。

然而默认情况下，嵌套并行区域只有一个线程。需要显式允许非平凡嵌套并行。

用环境变量 `OMP_MAX_ACTIVE_LEVELS`（默认 1）设置并行嵌套层数。等价地，有函数 `omp_set_max_active_levels` 和 `omp_get_max_active_levels`：

```text
OMP_MAX_ACTIVE_LEVELS=3
```

或

```c
void omp_set_max_active_levels(int);
int omp_get_max_active_levels(void);
```

#remark-box([
一种已弃用的机制是设置环境变量 `OMP_NESTED`（默认 false）或其对应函数：
```text
OMP_NESTED=true
 or
omp_set_nested(1)
```
])

嵌套并行可以出现在嵌套循环中，也可以有 `sections` 构造和循环嵌套。例如：

```c
// sectionnest.c
#pragma omp parallel sections reduction(+:s)
    {
    #pragma omp section
      {
	double s1=0;
	omp_set_num_threads(team);
        #pragma omp parallel for reduction(+:s1)
	for (int i=0; i<N; i++) {
```
```text
Nesting: false
Threads: 2, speedup: 2.0
Threads: 4, speedup: 2.0
Threads: 8, speedup: 2.0
Threads: 12, speedup: 2.0
Nesting: true
Threads: 2, speedup: 1.8
Threads: 4, speedup: 3.7
Threads: 8, speedup: 6.9
Threads: 12, speedup: 10.4
```

嵌套并行量可以设置：

```text
OMP_NUM_THREADS=4,2
```

表示初始并行区域有四个线程，每个线程可以再创建两个线程。仍然需要设置活动层数。

同时活动的线程总数（技术上：在竞争组中）可以用下面限制：

```text
OMP_THREAD_LIMIT=123
```

其值可以用 `omp_get_thread_limit` 查询。

更多函数：`omp_get_level`、`omp_get_active_level`、`omp_get_ancestor_thread_num`、`omp_get_team_size(level)`。

=== 带并行区域的子程序

嵌套并行的常见应用是：有一个含并行区域的子程序，它本身从并行区域中被调用。

#exercise-box("18.2", [
通过编写如下 OpenMP 程序测试嵌套并行：
+ 写一个包含并行区域的子程序。
+ 写一个含并行区域的主程序；在并行区域内和外都调用该子程序。
+ 插入打印语句：
  - 主程序并行区域外；
  - 主程序并行区域内；
  - 子程序并行区域外；
  - 子程序并行区域内。
运行程序，数每类打印语句出现多少次。
])

在并行区域内调用子程序说明下面一点：指令是相对于并行区域的*动态作用域*求值，而不仅仅是词法作用域。在下面例子中：

```c
#pragma omp parallel
{
  f();
}
void f() {
#pragma omp for
  for ( .... ) {
    ...
  }
}
```

函数 `f` 的函数体落在并行区域的动态作用域中，因此 for 循环会被并行化。

如果函数既可从并行区域内部也可从外部调用，可以用 `omp_in_parallel` 测试属于哪种情况。

#notebox("C++", [类方法的动态作用域], [
动态作用域对类方法和其他函数一样成立：
```cpp
// nested.cpp
class withnest {
public:
  void f() {
    stringstream ss;
    ss
      << omp_get_num_threads()
      << '\n';
    cout << ss.str();
  };
};
int main() {
  withnest my_object;
#pragma omp parallel
  my_object.f();
```
```text
executing: OMP_MAX_ACTIVE_LEVELS=2 OMP_PROC_BIND=true OMP_NUM_THREADS=2 ./nested
2
2
```
])

== 取消并行构造

可以用 `cancel` 指令提前终止并行构造：

```c
!$omp cancel construct [if (expr)]
```

其中 construct 是 `parallel`、`sections`、`do` 或 `taskgroup`。

例子见第29.4节。

出于性能考虑，取消默认禁用。要激活它，把 `OMP_CANCELLATION` 设为 true。

取消状态可以用 `omp_get_cancellation` 查询，但没有函数设置它。

取消可以发生在 OpenMP 活动的多数明显位置，但可以用 `cancellation point` 指令设置额外取消点：

```c
#pragma omp cancellation point <construct>
```

其中构造是 `parallel`、`sections`、`for`、`do`、`taskgroup`。

== 复习问题

#exercise-box("18.3", [判断：函数 `omp_get_num_threads()` 返回的数等于核心数。])
#exercise-box("18.4", [判断：函数 `omp_set_num_threads()` 不能设得高于核心数。])
#exercise-box("18.5", [可以用什么函数检测核心数？])
