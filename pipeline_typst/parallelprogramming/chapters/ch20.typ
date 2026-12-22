#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(20, "OpenMP 归约", "OpenMP reductions")

== 归约：为什么、是什么、怎么做

并行任务常常产生某个需要求和或以其他方式组合的量。如果写：

```c
  int sum=0;
  #pragma omp parallel for
  for (int i=0; i<N; i++)
    sum += f(i);
```

你会发现 `sum` 的值取决于线程数，而且很可能与顺序执行时不同。问题在于涉及 `sum` 变量的竞态条件，因为该变量在所有线程间共享。

我们将讨论处理这个问题的几种策略。

=== 归约子句

实现归约最简单的方式当然是使用 `reduction` 子句。把它加到 `omp parallel` 区域上有以下效果：

- OpenMP 为每个线程制作归约变量的副本，初始化为归约运算符的单位元，例如乘法为 1；
- 随后每个线程归约到自己的局部变量；
- 并行区域结束时，局部结果再次用归约运算符合并到全局变量。

最简单情况是对并行循环的归约。这里用黎曼和计算 $pi/4$：

```c
// pi.c
#pragma omp parallel for reduction(+:pi4)
  for (int isample=0; isample<N; isample++) {
    float xsample = isample * h;
    float y = sqrt(1-xsample*xsample);
    pi4 += h*y;
  }
```

也可以对 `sections` 归约：

```c
// sectionreduct.c
float y=0;
#pragma omp parallel reduction(+:y)
#pragma omp sections
{
#pragma omp section
  y += f();
#pragma omp section
  y += g();
}
```

另一个归约，这次是对并行区域归约，没有任何工作共享：

```c
// reductpar.c
m = INT_MIN;
#pragma omp parallel reduction(max:m) num_threads(ndata)
{
  int t = omp_get_thread_num();
  int d = data[t];
  m = d>m ? d : m;
};
```

如果想用同一运算符归约多个变量，使用：

```c
reduction(+:x,y,z)
```

用于不同运算符的多个归约，使用多于一个子句。

#remark-box([
归约是并行执行可能与顺序执行值略有不同的情况之一，因为浮点运算不满足结合律，*舍入*会导致不同结果。更多解释见相应小节。

OpenMP 标准甚至没有规定相同线程数和相同调度的两次运行必须给出相同结果。一些运行时可能有强制这一点的设置；例如 Intel 运行时的 `KMP_DETERMINISTIC_REDUCTION`。
])

=== 自己编写归约

虽然使用 `reduction` 子句是处理第20.1节所述代码的首选方式，但看看其他机制也有启发。

最直接的方法是通过声明临界区来消除竞态条件：

```c
double result = 0;
#pragma omp parallel
{
  double local_result;
  int num = omp_get_thread_num();
  if (num==0)      local_result = f(x);
  else if (num==1) local_result = g(x);
  else if (num==2) local_result = h(x);
# pragma omp critical
  result += local_result;
}
```

如果临界区中的串行化量相对于计算函数 $f,g,h$ 很小，这是好方案。另一方面，在循环中可能不想这样做：

```c
double result = 0;
#pragma omp parallel
{
  double local_result;
# pragma omp for
  for (i=0; i<N; i++) {
    local_result = f(x,i);
#   pragma omp critical
    result += local_result;
  } // end of for loop
}
```

#exercise-box("20.1", [
能想到一个仍使用临界区但更高效的小修改吗？给两种代码计时。
])

==== 伪共享

如果代码不易组织成归约，可以手工实现上述方案：复制全局变量，之后再收集贡献。下面例子假设三个线程，给每个线程自己的位置存该线程计算的结果：

```c
double result,local_results[3];
#pragma omp parallel
{
  int num = omp_get_thread_num();
  if (num==0)      local_results[num] = f(x)
  else if (num==1) local_results[num] = g(x)
  else if (num==2) local_results[num] = h(x)
}
result = local_results[0]+local_results[1]+local_results[2]
```

虽然代码正确，却可能因为伪共享现象而低效。即使线程写入不同变量，这些变量也可能位于同一缓存行（解释见相应小节）。这意味着核心会浪费大量时间和带宽更新彼此的缓存行副本。

通过给每个线程自己的缓存行可以防止伪共享：

```c
double result,local_results[3][8];
#pragma omp parallel
{
  int num = omp_get_thread_num();
  if (num==0)      local_results[num][1] = f(x)
// et cetera
}
```

更优雅的解决方案是给每个线程真正的局部变量，并在最后用临界区求和：

```c
double result = 0;
#pragma omp parallel
{
  double local_result;
  local_result = .....
  #pragam omp critical
    result += local_result;
}
```

=== 练习题

#exercise-box("20.2", [
用数值积分计算 $pi$。利用 $pi$ 是单位圆面积这一事实，用黎曼和近似四分之一圆面积。
- 令 $f(x)=sqrt(1-x^2)$ 描述 $x=0,dots,1$ 的四分之一圆；
- 计算 $pi/4 approx sum_(i=0)^(N-1) Delta x f(x_i)$，其中 $x_i=i Delta x$，$Delta x=1/N$。
编写程序并用 OpenMP parallel for 指令并行化。测量达到的加速比。
+ 在循环外加 `parallel` 指令。结果还正确吗？时间随线程数下降吗？（答案应是不、不。）
+ 把 `parallel` 改为 `parallel for`（或 `parallel do`）。现在结果正确吗？执行加速吗？（答案应是不、是。）
+ 在更新前加 `critical` 指令。（是、非常不。）
+ 去掉 `critical`，在 `for` 指令上加 `reduction(+:quarterpi)`。现在应当正确且高效。
])

#remark-box([
在这个练习中，你可能看到运行时间有时意外上升。问题是伪共享；解释见相应小节。
])

#exercise-box("20.3", [
Jacobi 法求解线性系统 $A x = b$：
$x_i^(n+1) = a_(i i)(b_i - sum_(j != i) a_(i j) x_j^(n))$。
在代码中插入 OpenMP 指令，并检查无论线程数多少都以相同精度收敛。研究加速比。问题规模起作用吗？
])
#exercise-box("20.4", [
通过以下方式能获得多少性能提升：
- 用 `nowait` 子句移除栅栏；
- 亲和性；
- 首次触碰（first-touch）？
])
#exercise-box("20.5", [
试验调度选项。看到效果了吗？特别是尝试小 chunk 大小。
])
#exercise-box("20.6", [
能把整个迭代循环放进并行区域吗？这能带来进一步性能提升吗？
])

== 内建归约

=== 运算符

算术归约：`+`、`*`、`-`、`max`、`min`。从 OpenMP 5.2 起减号运算符弃用。

C 中逻辑运算符归约：`&`、`&&`、`|`、`||`、`^`。

Fortran 中逻辑运算符归约：`.and.`、`.or.`、`.eqv.`、`.neqv.`、`.iand.`、`.ior.`、`.ieor.`。

归约可应用于定义了该运算符的任何类型。`max/min` 适用的类型有限。

#exercise-box("20.7", [
最大最小归约直到 OpenMP 3.1 才加入。写一个不使用 `reduction` 指令的并行循环，计算数组中的最大值和最小值。讨论各种方案。计时评估加速比并找最佳方案。
])

=== 数组上的归约

从 OpenMP 4.5 标准开始，可以对静态和动态分配的数组归约：

```c
// reductarray.c
int data[nthreads];
#pragma omp parallel for schedule(static,1) \
  reduction(+:data[:nthreads])
for (int it=0; it<nthreads; it++) {
  for (int i=0; i<nthreads; i++)
    data[i]++;
}
```
```c
int *alloced = (int*)malloc( nthreads*sizeof(int) );
for (int i=0; i<nthreads; i++)
  alloced[i] = 0;
#pragma omp parallel for schedule(static,1) \
  reduction(+:alloced[:nthreads])
for (int it=0; it<nthreads; it++) {
  for (int i=0; i<nthreads; i++)
	alloced[i]++;
}
```

#notebox("C++", [向量的归约], [
用 `data` 方法提取要归约的数组。但这不工作：
```c
vector<float> x;
#pragma omp parallel reduction(+:x.data())
```
因为归约子句要求数组是变量而不是表达式，所以需要额外裸指针：
```cpp
// reductarray.cpp
vector<int> data(nthreads,0);
int *datadata = data.data();
#pragma omp parallel for schedule(static,1) reduction(+:datadata[:nthreads])
```
])

归约过程中 OpenMP 可能需要分配临时数组。这可能遇到栈大小限制。可能需要增大 `OMP_STACKSIZE` 环境变量的值。

== 归约的初始值

归约中初始值的处理有点复杂。

```c
  x = init_x
#pragma omp parallel for reduction(min:x)
  for (int i=0; i<N; i++)
    x = min(x,data[i]);
```

每个线程做部分归约，但其初始值不是用户提供的 `init_x`，而是取决于运算符的值。最后，部分结果再与用户初始值组合。初始化值大多不言自明，如加法为零、乘法为一。对 min 和 max，分别是结果类型的最大和最小可表示值。

#figbox("20.1", image("../figures/img/omp-reduct.png", width: 76%), [两个线程对四个项目归约，考虑初始值])

图20.1说明了这一点，其中 `1,2,3,4` 是四个数据项，`i` 是 OpenMP 初始化，`u` 是用户初始化；每个 `p` 代表部分归约值。该图基于两个线程的执行。

#exercise-box("20.8", [
写程序测试部分结果被初始化为归约运算符单位元这一事实。
])

== 用户自定义归约

在执行归约的循环中，大部分逐元素归约由用户代码完成。但在该循环的并行版本中，OpenMP 需要在线程的部分结果上执行同样的归约。因此如果要执行自己的归约，需要向 OpenMP 声明这个归约。

使用*用户自定义归约*，程序员指定做逐元素组合的函数。我们讨论两种策略：

+ 在非面向对象语言中，可以定义函数，并用 `declare reduction` 构造声明其为归约运算符。
+ 在面向对象语言（C++ 和 Fortran 2003）中，可以为类型重载普通运算符，包括类对象。

=== 归约函数

这需要两步。

+ 需要一个两参数函数，返回组合结果。可以自己做，但尤其使用 C++ 标准库时，可用 `std::vector::insert` 等函数。
+ 指定该函数如何作用于两个变量 `omp_out` 和 `omp_in`，分别对应部分归约结果和新操作数。新部分结果应留在 `omp_out`。
+ 可选地，指定归约应初始化到的值。

这是归约定义的语法，之后可在多个 `reduction` 子句中使用：

```c
#pragma omp declare reduction
    ( identifier : typelist : combiner )
    [initializer(initializer-expression)]
```

其中：

- *`identifier`* 是名字；可对不同类型重载，并可在内层作用域重定义。
- *`typelist`* 是类型列表。
- *`combiner`* 是更新内部变量 `omp_out` 的表达式，作为自身和 `omp_in` 的函数。
- *`initializer`* 把 `omp_priv` 设为归约单位元；可以是表达式或花括号初始化器。常用 `initializer(omp_priv=omp_orig)` 使用初始值。

#notebox("Fortran", [归约声明], [
声明语句必须位于子程序的声明区。
])

#exercise-box("20.9", [
写一个自定义归约，寻找范数 $sqrt(x^2+y^2)$ 最大的坐标 $(x,y)$。在随机生成的坐标数组上测试。决定如何存储：
```c
double coords[N][2];
double coords[2*N];
struct coord { double x,double y };
double *coords = (double*) malloc(2*N*sizeof(double));
```
在 C++ 中考虑写 `Coordinate` 类并在其上重载运算符。
])

==== 显式表达式

对非常简单的情况：

```c
for (i=0; i<N; i++) {
  if (abs(data[i]) < result) {
    result = abs(data[i]);
  }
}
```

可以通过表达式声明归约：

```c
// reductexpr.c
#pragma omp declare reduction\
  (minabs : int :							\
   omp_out = abs(omp_in) > omp_out ? omp_out : abs(omp_in) )		\
  initializer (omp_priv=LARGENUM)
```

并在 `reduction` 子句中使用：

```c
#pragma omp parallel for reduction(minabs:result)
```

用于上面循环。

#notebox("C++", [声明归约中的 lambda 表达式], [
可以在声明归约的显式表达式中使用 lambda：
```cpp
// reductexpr.cxx
#pragma omp declare reduction\
  (minabs : int : \
   omp_out = \
       [] (int x,int y) -> int { \
          return abs(x) > abs(y) ? abs(y) : abs(x); } \
       (omp_in,omp_out) ) \
  initializer (omp_priv=limit::max())
```
不能把 lambda 赋给变量再使用，因为 `omp_in/omp_out` 是显式表达式中唯一允许的变量。
])

==== 归约函数

例如，重建最大归约如下：

```c
// ireduct.c
int mymax(int r,int n) {
// r is the already reduced value
// n is the new value
  int m;
  if (n>r) {
    m = n;
  } else {
    m = r;
  }
  return m;
}
#pragma omp declare reduction \
  (rwz:int:omp_out=mymax(omp_out,omp_in)) \
  initializer(omp_priv=INT_MIN)
  m = INT_MIN;
#pragma omp parallel for reduction(rwz:m)
  for (int idata=0; idata<ndata; idata++)
    m = mymax(m,data[idata]);
```

#exercise-box("20.10", [
写一个作用于非负整数数组的归约例程，找最小非零整数。若数组大小为零或全为零，返回 `-1`。
])

#notebox("C++", [迭代器上的归约], [
支持 C++ 迭代器：
```c
[language=C++]
#pragma omp declare reduction \
    (merge             // identifier
    : std::vector<int> // typelist
    : omp_out.insert(omp_out.end(), omp_in.begin(),
                     omp_in.end()) // combiner
    )
```
])
#notebox("C++", [模板化归约], [
如果声明和归约都放在同一个模板函数中，可以用模板函数归约：
```cpp
template<typename T>
T generic_reduction( vector<T> tdata ) {
#pragma omp declare reduction					\
  (rwzt:T:omp_out=reduce_without_zero<T>(omp_out,omp_in))	\
  initializer(omp_priv=-1.f)

  T tmin = -1;
#pragma omp parallel for reduction(rwzt:tmin)
  for (int id=0; id<tdata.size(); id++)
    tmin = reduce_without_zero<T>(tmin,tdata[id]);
  return tmin;
};
```
然后用具体数据调用：
```cpp
auto tmin = generic_reduction<float>(fdata);
```
])
#notebox("C++", [示例：map 上的归约], [
通过合并线程局部 map 对 `std::map` 归约：
```cpp
// charcount.cpp
template<typename key>
class histogram : public map<key,int> {
public:
// merge other histogram into this
  void operator+=
// some compilers want operator+
      ( const histogram<key>& other ) {
    for ( auto [k,v] : other )
      if ( map<key,int>::contains(k) )
	this->at(k) += v;
      else
	this->insert( {k,v} );
  };
// insert one char in this map
  void inc(char k) {
    if ( map<key,int>::contains(k) )
      this->at(k) += 1;
    else
      this->insert( {k,1} );
  };
};
```
```cpp
/*
 * Reduction loop in main program
 */
histogram<char> charcount;
#pragma omp parallel for reduction(+ : charcount)
for ( int i=0; i<text.size(); i++ )
  charcount.inc( text[i] );
```
])

=== 重载运算符

#notebox("Fortran", [派生类型上的归约], [
归约可应用于定义了归约运算符的任何派生类型。
```fortran
!! reducttype.F90
  Type inttype
     integer :: value = 0
  end type inttype
  Interface operator(+)
     module procedure addints
  end Interface operator(+)
```
```fortran
Type(inttype),dimension(nsize) :: intarray
Type(inttype) :: intsum = inttype(0)
!$OMP declare reduction(+:inttype:omp_out=omp_out+omp_in)
!$OMP parallel do reduction(+:intsum)
do i=1,nsize
   intsum = intsum + intarray(i)
end do
```
但注意额外的 `declare` 子句。
])

#notebox("C++", [类对象上的归约], [
归约可应用于定义了归约运算符（如 `operator+`）的任何类。
```cpp
// reductclass.cpp
class Thing {
private:
  float x{0.f};
public:
  Thing() = default;
  Thing( float x ) : x(x) {};
  Thing operator+
      ( const Thing& other ) {
    return Thing( x + other.x );
  };
};
```
```cpp
vector< Thing >
  things(500,Thing(1.f) );
Thing res(0.f);
#pragma omp parallel for reduction( +:res )
for ( const auto& t : things )
  res = res + t;
```
内部使用的初值需要默认构造函数；见图20.1。
])

== Scan / 前缀操作

“scan”或前缀操作像归约，但你关心部分结果。从 OpenMP 5.0 起，OpenMP 有 `scan` 指令。需要：

- 归约子句获得修饰符 `inscan`：
```c
#pragma omp parallel for reduction(inscan,+:sumvar)
```
- 并行循环体中有 `scan` 指令允许保存部分结果。对包含式 scan，归约变量在 `scan` pragma 之前更新：
```c
  sumvar // update
  #pragma omp scan inclusive(sumvar)
  partials[i] = sumvar
```
对排他式 scan，归约变量在 `scan` pragma 之后更新：
```c
  partials[i] = sumvar
  #pragma omp scan inclusive(sumvar)
  sumvar // update
```

```c
// scanintsum.c
partial_sum=0;
#pragma omp parallel for \
reduction(inscan,+:partial_sum)
for (int i=0; i<nthreads; i++) {
  partial_sum += amounts[i];
#   pragma omp scan inclusive(partial_sum)
  inc_partials[i] = partial_sum;
}
partial_sum=0;
#pragma omp parallel for \
reduction(inscan,+:partial_sum)
for (int i=0; i<nthreads; i++) {
  exc_partials[i] = partial_sum;
#   pragma omp scan exclusive(partial_sum)
  partial_sum += amounts[i];
}
```
```text
Summing  :  1  2  3  4  5  6  7  8
Inclusive:  1  3  6 10 15 21 28 36
Exclusive:  0  1  3  6 10 15 21 28
```

== 归约与浮点数学

OpenMP 并行归约机制违背了 C 中浮点表达式求值的严格规则；见相应小节。OpenMP 忽略这个问题：确保正确舍入行为是程序员的责任。

== C++ 标准算法中的归约

#notebox("C++", [并行标准算法上的归约], [
第19.4.2节看到某些循环构造如何通过标准算法的执行策略参数在 C++ 中实现。归约也一样。
])

```cpp
#pragma omp parallel for \
  schedule(guided,8) \
  reduction(+:prime_count)
for ( auto n : numbers ) {
  prime_count += one_if_prime( n );
}
```
```cpp
// reducepolicy.cpp
prime_count = transform_reduce
  ( std::execution::par,
    numbers.begin(),numbers.end(),
    0,
    std::plus<>{},
    [] ( int n ) -> int {
        return one_if_prime(n); }
    );
```
```text
Threads:  1
TBB:  Time:      391 msec
Stat: Time:      390 msec
Dyn:  Time:      389 msec

Threads: 25
TBB:  Time:       20 msec
Stat: Time:       17 msec
Dyn:  Time:       17 msec

Threads: 51
TBB:  Time:       13 msec
Stat: Time:        9 msec
Dyn:  Time:        8 msec

Threads: 76
TBB:  Time:       14 msec
Stat: Time:        8 msec
Dyn:  Time:        5 msec

Threads: 102
TBB:  Time:       76 msec
Stat: Time:        5 msec
Dyn:  Time:        4 msec

Threads: 128
TBB:  Time:       80 msec
Stat: Time:        4 msec
Dyn:  Time:        3 msec
```
```text
================ #threads = 1 ================
               Sequential: 1.761771e+01; total force: 7.552465e+08
       Full loop Parallel: 3.251586e+00; total force: 7.552465e+08, speedup= 5.42
 Triangular update atomic: 1.787765e+01; total force: 7.552465e+08, speedup= 0.99
         Full loop atomic: 2.001587e+01; total force: 7.552465e+08, speedup= 0.88
================ #threads = 18 ================
               Sequential: 1.764474e+01; total force: 7.426427e+08
       Full loop Parallel: 1.820593e+00; total force: 7.426427e+08, speedup= 9.69
 Triangular update atomic: 2.513533e+00; total force: 7.426427e+08, speedup= 7.02
         Full loop atomic: 1.117391e+00; total force: 7.426427e+08, speedup=15.79
================ #threads = 37 ================
               Sequential: 1.764488e+01; total force: 7.383082e+08
       Full loop Parallel: 4.445617e+00; total force: 7.383082e+08, speedup= 3.97
 Triangular update atomic: 1.560774e+00; total force: 7.383082e+08, speedup=11.31
         Full loop atomic: 5.465267e-01; total force: 7.383082e+08, speedup=32.29
================ #threads = 56 ================
               Sequential: 1.764368e+01; total force: 7.420574e+08
       Full loop Parallel: 8.536602e+00; total force: 7.420574e+08, speedup= 2.07
 Triangular update atomic: 1.221944e+00; total force: 7.420574e+08, speedup=14.44
         Full loop atomic: 3.623484e-01; total force: 7.420574e+08, speedup=48.69
```
