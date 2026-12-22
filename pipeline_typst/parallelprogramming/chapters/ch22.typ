#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(22, "OpenMP 数据", "OpenMP data")

并行区域中有两类数据：私有和共享。本节看看控制数据类别的各种方式；对私有数据项还讨论其值与共享数据的关系。

== 共享数据

并行区域中，任何在其外声明的数据都是共享的：使用变量 `x` 的任何线程都访问与该变量关联的同一内存位置。

示例：

```c
  int x = 5;
  #pragma omp parallel
  {
    x = x+1;
    printf("shared: x is %d\n",x);
  }
```

所有线程递增同一变量，所以循环后值为 5 加线程数；或者由于数据竞争可能更小。该问题在相应小节讨论；OpenMP 中数据竞争的解决方案见第23.2.2节。

== 私有数据

在 C/C++ 中可以在词法作用域（大致是花括号内）声明变量。该概念延伸到 OpenMP 并行区域和指令：OpenMP 指令后块中声明的任何变量都将是执行线程的局部变量。

下面例子中每个线程创建私有变量 `x` 并设为唯一值：

```c
// private.c
int x=5;
#pragma omp parallel num_threads(4)
{
  int t = omp_get_thread_num(),
    x = t+1;
  printf("Thread %d sets x to %d\n",t,x);
}
printf("Outer x is still %d\n",x);
```
```text
Thread 3 sets x to 4
Thread 2 sets x to 3
Thread 0 sets x to 1
Thread 1 sets x to 2
Outer x is still 5
```

并行区域之后，外部变量 `x` 仍为 5：私有变量与全局变量之间没有存储关联。

#notebox("Fortran", [并行区域中的私有变量], [
Fortran 语言没有这种作用域概念，所以必须使用 `private` 子句：
```fortran
!! private.F90
  x=5
!$omp parallel private(x,t) num_threads(4)
  t = omp_get_thread_num()
  x = t+1
  print '("Thread ",i2," sets x to ",i2)',t,x
!$omp end parallel
  print '("Outer x is still ",i2)',x
```
```text
Thread  0 sets x to  1
Thread  2 sets x to  3
Thread  3 sets x to  4
Thread  1 sets x to  2
Outer x is still  5
```
])

#notebox("C++", [私有化类成员], [
类成员只能从（非静态）类方法中私有化。在本例中 `f` 不能是静态的：
```cpp
// private.cpp
class foo {
private:
  int x;
public:
  void f() {
#pragma omp parallel private(x)
    somefunction(x);
  };
};
```
不能只私有化一个成员：
```cpp
// privateno.cpp
class foo { public: int x; };
int main() {
  foo thing;
#pragma omp parallel private(thing.x) // NOPE
```
])

`private` 指令声明数据在每个线程内存中有单独副本。这样的私有变量像主程序中那样初始化。任何计算值在并行区域结束时消失。（不过见下面 `lastprivate`。）因此不应依赖任何初始值，或依赖区域结束后的外部变量值。

```c
  int x = 5;
  #pragma omp parallel private(x)
  {
    x = x+1; // dangerous
    printf("private: x is %d\n",x);
  }
  printf("after: x is %d\n",x);
```

用 `private` 指令声明为私有的数据放在每个线程单独的栈上。OpenMP 标准不规定这些栈的大小，但要注意栈溢出。典型默认值是几兆字节；可以用环境变量 `OMP_STACKSIZE` 控制。（可以通过设置 `OMP_DISPLAY_ENV` 查找当前值。）其值可以是字面量或带后缀：

```text
123 456k 567K 678m 789M 246g 357G
```

#remark-box([
OpenMP 栈大小在数组归约中也起作用；第20.2.2节。
])

普通 Unix 进程也有栈，但它独立于 OpenMP 私有数据栈。可以用 `ulimit` 查询或设置 Unix 栈：

```text
[] ulimit -s
64000
[] ulimit -s 8192
[] ulimit -s
8192
```

Unix 栈可以按需动态增长。OpenMP 栈不是这样：它们在请求大小时立即分配。因此不要把栈设得太大很重要。

== 动态作用域中的数据

从并行区域调用的函数落在该并行区域的*动态作用域*中。该函数中的变量规则如下：

- 函数局部定义的任何变量都是私有的。
- C 中的 `static` 变量和 Fortran 中的 `save` 变量是共享的。
- 函数参数从调用环境继承其状态。

#notebox("Fortran", [Saved 变量], [
子程序中的变量与 C 中一样是私有的，除非它们有 `Save` 属性。任何值初始化的变量都隐式获得该属性。
下面例子中有两个几乎相同的例程，只是第一个对局部变量做值初始化，实际上使其共享。第二个没有该问题。
```fortran
subroutine savehello
  use omp_lib
  implicit none
  integer :: thread = -1
  thread = omp_get_thread_num()
  print *,"Hello from",thread
end subroutine savehello
subroutine finehello
  use omp_lib
  implicit none
  integer :: thread
  thread = omp_get_thread_num()
  print *,"World from",thread
end subroutine finehello
```
```text
 Hello from           3
 Hello from           3
 Hello from           3
 Hello from           3
 World from           0
 World from           1
 World from           2
 World from           3
```
])

== 循环中的临时变量

常见的是在每次循环迭代中设置和使用变量：

```c
#pragma omp parallel for
for ( ... i ... ) {
  x = i*h;
  s = sin(x); c = cos(x);
  a[i] = s+c;
  b[i] = s-c;
}
```

按上面规则，变量 `x,s,c` 都是共享变量。然而它们在一次迭代中得到的值不会在下次迭代使用，因此实际上行为像每次迭代私有的变量。

- 在 C 和 Fortran 中都可以在 parallel for 指令中将这些变量声明为私有。
- 在 C 中还可以在循环内部局部定义这些变量。

有时即使忘记把这类临时变量声明为私有，代码仍可能给出正确输出。这是因为编译器有时能从循环体中消除它们，因为它检测到其值没有其他使用。

== 默认

OpenMP 构造中数据是私有还是共享有默认规则，也可以显式控制。

首先是默认行为：

- 并行区域外声明的变量如上所述是共享的；
- `omp for` 中的循环变量是私有的；
- 并行区域中的局部变量是私有的。

可以用 `default` 子句改变默认行为：

```c
#pragma omp parallel default(shared) private(x)
{ ... }
#pragma omp parallel default(private) shared(matrix)
{ ... }
```

如果想保险：

```c
#pragma omp parallel default(none) private(x) shared(matrix)
{ ... }
```

- `default(shared)`：外层作用域的所有变量在并行区域中共享；任何私有变量需要显式声明。这是默认行为。
- `default(private)`：所有外层变量变为私有。它们不初始化；见下一选项。任何共享变量需要显式声明。该值在 C 中不可用。
- `default(firstprivate)`：所有外层变量在并行区域中私有，并用外层值初始化。任何共享变量需要显式声明。该值在 C 中不可用。
- `default(none)` 适合调试，因为它迫使你为并行区域中每个变量指定私有还是共享。此外，如果代码在并行与顺序时行为不同，很可能有数据竞争。指定每个变量的状态是调试的好方法。

== Firstprivate 与 lastprivate

上面看到私有变量与外围作用域同名变量完全分离。不过有两种情况可能希望私有变量与全局对应变量之间有某种存储关联。

首先，私有变量以未定义值创建。可以用 `firstprivate` 强制初始化：

```c
int t=2;
#pragma omp parallel firstprivate(t)
{
  t += f( omp_get_thread_num() );
  g(t);
}
```

变量 `t` 行为像私有变量，只是初始化为外部值。

#remark-box([
任务中变量默认是 `firstprivate`；见第24章。
])

其次，可能希望把私有值保留到并行区域之外。这实际上只在一个情况下有意义：保留并行循环最后一次迭代或 `sections` 构造最后一个 section 的私有变量。用 `lastprivate` 完成：

```c
#pragma omp parallel for \
        lastprivate(tmp)
for (int i=0; i<N; i+) {
  tmp = ......
  x[i] = .... tmp ....
}
..... tmp ....
```

== 数组数据

数组规则与标量数据略有不同：

+ 静态分配的数据（如 `int array[100];` 或 Fortran 数组声明）可以共享或私有，取决于使用的子句。
+ 动态分配的数据（用 `malloc` 或 `allocate` 创建）只能共享。

第一种类型的例子：每个线程得到数组的私有副本，并正确初始化。

```c
int array[100];
integer,dimension(:) :: array(100}
```
```c
int array[nthreads];
for (int i=0; i<nthreads; i++)
  array[i] = 0;

#pragma omp parallel firstprivate(array)
{
  int t = omp_get_thread_num();
  array[t] = t+1;
}
```
```text
Executing: OMP_PROC_BIND=true OMP_NUM_THREADS=4 ./alloc
Array result:
0:0, 1:0, 2:0, 3:0,
```

当然，由于只修改私有副本，原数组不受影响。

另一方面，下面例子中每个线程得到私有指针，但所有指针指向同一对象：

```c
// alloc.c
int *array =
  (int*) malloc(nthreads*sizeof(int));
for (int i=0; i<nthreads; i++)
  array[i] = 0;

#pragma omp parallel firstprivate(array)
{
  int t = omp_get_thread_num();
// ptr arith: needs private array
  array += t;
  array[0] = t;
}
// ... print the array
```
```text
Array result:
0:0, 1:1, 2:2, 3:3,
```

#notebox("C++", [向量被复制，与数组不同], [
比较
```c
// alloc.c
int *array =
  (int*) malloc(nthreads*sizeof(int));
for (int i=0; i<nthreads; i++)
  array[i] = 0;

#pragma omp parallel firstprivate(array)
{
  int t = omp_get_thread_num();
// ptr arith: needs private array
  array += t;
  array[0] = t;
}
// ... print the array
```
```text
Array result:
0:0, 1:1, 2:2, 3:3,
```
和
```cpp
vector<int> array(nthreads);
#pragma omp parallel firstprivate(array)
{
  int t = omp_get_thread_num();
  array[t] = t+1;
}
// ... print the array
```
```text
Array result:
0:0, 1:0, 2:0, 3:0,
```
])

== 通过 `threadprivate` 持久数据

OpenMP 并行区域中大多数数据要么从主线程继承因而共享，要么在区域作用域内是临时的、完全私有。还有一种*线程私有数据*机制，其生命周期不限于一个并行区域。`threadprivate` pragma 用于声明每个线程拥有变量的私有副本：

```c
#pragma omp threadprivate(var)
```

变量需要是：

- C 中的文件或静态变量；
- C++ 中的静态类成员；
- Fortran 中的程序变量或 common 块。

=== 线程私有初始化

如果每个线程需要其 threadprivate 变量中的不同值，初始化需要在并行区域中进行。

下面例子创建 7 个线程的线程组，它们都设置自己的线程私有变量。之后，该变量被更大的线程组读取：未设置的变量未定义，尽管通常是零：

```c
// threadprivate.c
static int tp;
#pragma omp threadprivate(tp)

int main(int argc,char **argv) {

#pragma omp parallel num_threads(7)
  tp = omp_get_thread_num();

#pragma omp parallel num_threads(9)
  printf("Thread %d has %d\n",omp_get_thread_num(),tp);
```

#notebox("Fortran", [私有 common 块], [
可以用语法把有名称的 common 块设为线程私有：
```c
$!OMP threadprivate( /blockname/ )
```
示例：
```fortran
!! threadprivate.F90
  common /threaddata/tp
  integer :: tp
!$omp threadprivate(/threaddata/)
```
```text
Thread  0 sets x to  1
Thread  2 sets x to  3
Thread  3 sets x to  4
Thread  1 sets x to  2
Outer x is still  5
```
])

另一方面，如果线程私有数据开始时在所有线程中相同，可以用 `copyin` 子句：

```c
#pragma omp threadprivate(private_var)

private_var = 1;
#pragma omp parallel copyin(private_var)
  private_var += omp_get_thread_num()
```

如果一个线程需要把所有线程私有数据设为自己的值，可以用 `copyprivate` 子句：

```c
#pragma omp parallel
{
  ...
#pragma omp single copyprivate(private_var)
  private_var = read_data();
  ...
}
```

Threadprivate 变量要求关闭 `OMP_DYNAMIC`。

=== 线程私有示例

线程私有变量的典型应用是随机数生成器。随机数生成器需要保存状态，因为它从当前值计算下一个值。要有并行生成器，每个线程会创建并初始化私有“当前值”变量。即使执行不在并行区域中它也会持续存在；只在并行区域中更新。

#exercise-box("22.1", [
用随机采样计算 Mandelbrot 集面积。为每个线程单独初始化随机数生成器；然后用并行循环计算点。探索不同循环调度策略的性能影响。
])

#notebox("C++", [线程私有随机数生成器], [
新的 C++ `random` 头文件有线程安全生成器，因为标准规定没有 STL 对象可以依赖全局状态。由于初始化，通常惯用法不能做成线程安全的：
```c
static std::random_device rd;
static std::mt19937 rng(rd);
```
然而以下方式可行：
```cpp
// privaterandom.cpp
static std::random_device rd;
#pragma omp threadprivate(rd)
static std::mt19937 rng;
#pragma omp threadprivate(rng)

int main() {

#pragma omp parallel
  rng = std::mt19937(rd());
```
])
#notebox("C++", [线程私有随机数的使用], [
基于前一注释，可以安全独立地使用生成器：
```cpp
#pragma omp parallel
  {
    stringstream res;
    uniform_int_distribution<int> percent(1, 100);
    res << "Thread " << omp_get_thread_num() << ": " << percent(rng) << "\n";
    cout << res.str();
  }
```
])

== 分配器

OpenMP 最初为共享内存设计。加入加速器（第27章）后，又加入了非一致性内存。在 OpenMP 5 标准中，为处理高带宽内存和非易失内存等新内存类型，情况进一步复杂。

有几种使用 OpenMP 内存分配器的方式。

- 首先，在静态数组上使用指令：
```c
float A[N], B[N];
#pragma omp allocate(A) \
    allocator(omp_large_cap_mem_alloc)
```
- 作为私有变量上的子句：
```c
#pragma omp task private(B) allocate(omp_const_mem_alloc: B)
```
- 用 `omp_alloc` 使用（可能是用户定义的）分配器。

接下来是内存空间。OpenMP 标识符与硬件之间的绑定由实现定义。

=== 预定义类型

分配器：`omp_default_mem_alloc`、`omp_large_cap_mem_alloc`、`omp_const_mem_alloc`、`omp_high_bw_mem_alloc`、`omp_low_lat_mem_alloc`、`omp_cgroup_mem_alloc`、`omp_pteam_mem_alloc`、`omp_thread_mem_alloc`。

内存空间：`omp_default_mem_space`、`omp_large_cap_mem_space`、`omp_const_mem_space`、`omp_high_bw_mem_space`、`omp_low_lat_mem_space`。
