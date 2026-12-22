#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(40, "Kokkos", "Kokkos")

== 编译

包含文件：

```cpp
// hello.cxx
#include "Kokkos_Core.hpp"
```

CMake 中发现：

```c
find_package(Kokkos REQUIRED)
target_link_libraries(myTarget Kokkos::kokkos)
```

设置 `CMAKE_PREFIX_PATH` 或添加：

```c
-DKokkos_ROOT=<Kokkos Install Directory>/lib64/cmake/Kokkos
```

可能还有：

```c
  -DCMAKE_CXX_COMPILER=<Kokkos Install Directory>/bin/nvcc_wrapper
```

见 https://kokkos.org/kokkos-core-wiki/ProgrammingGuide/Compiling.html。

== 环境

Kokkos 有自己的初始化和结束调用（片段 `kokkosstructure` 未能提取）。

并行性控制：

```text
--kokkos-threads=123 # threads
--kokkos-numa=45     # numa regions
--kokkos-device=6    * GPU id to use
```

== 并行代码执行

并行执行基本有两个问题：

+ 算法的并行结构；本节讨论。
+ 数据布局的内存结构；第40.4节讨论。

算法并行结构用以下构造指示：

```c
Kokkos::parallel_for
Kokkos::parallel_reduce
Kokkos::parallel_scan
```

=== 示例：一维循环

Hello world：

```cpp
Kokkos::parallel_for
  ( 10,
    [](int i){ cout << "hello " << i << "\n"; }
    );
```

`parallel_for` 的两个参数是：

- 迭代数；
- 迭代号的函数。可以用函数指针，但常用 lambda 表达式。

可选地，并行构造接受字符串参数用于命名。

=== 归约

归约给构造增加一个参数：归约变量。这里是用积分计算 $pi$ 的传统做法：

```cpp
double pi{0.};
int n{100};
Kokkos::parallel_reduce
  ( "PI",
    n,
    KOKKOS_LAMBDA ( int i, double& partial ) {
    double h = 1./n, x = i*h;
    partial += h * sqrt( 1-x*x );
  },
    pi
    );
```

代码的一些方面：

- 并行构造有可选名字，对剖析和调试有用。
- 不用显式 lambda 捕获，而用 `KOKKOS_LAMBDA`，它做 `[=]` 捕获，并在需要时添加 GPU 执行子句。注意捕获是按值，所以不要捕获大的 `std::vector` 或其他容器。幸运的是 Kokkos 有自己的数组解决方案。
- lambda 表达式现在有两个参数：迭代号和归约变量。这是线程私有变量，不是最终变量。
- 最后参数是全局归约变量。

对求和以外的归约，需要 reducer。

```cpp
// reduxmax.cxx
double max=0.;
Kokkos::parallel_reduce
  ( npoints,
    KOKKOS_LAMBDA (int i,double& m) {
    if (x(i)>m)
      m = x(i);
  },
    Kokkos::Max<double>(max)
    );
cout << "max: " << max << "\n";
```

=== 示例：多维循环

当然可以并行化外层循环，内层循环放在 functor 中。下面计算 $r <- y^t A x$：

```c
Kokkos::parallel_reduce( "yAx", N,
  KOKKOS_LAMBDA ( int j, double &update ) {
    double temp2 = 0;

    for ( int i = 0; i < M; ++i ) {
      temp2 += A[ j * M + i ] * x[ i ];
    }

    update += y[ j ] * temp2;
  },
  result
);
```

也可以把所有循环交给 Kokkos，用 `RangePolicy` 或 `MDRangePolicy`。这里指示对象的秩（维数）以及首尾值数组。上面例子：

```c
Kokkos::parallel_reduce( N, ... );
// equivalent:
Kokkos::parallel_reduce( Kokkos:RangePolicy<>(0,N), ... );
```

等价于：

```cpp
// matyax.cxx
Kokkos::parallel_reduce
  ( "ytAx product",
    Kokkos::MDRangePolicy<Kokkos::Rank<2>>( {0,0}, {m,n} ),
    KOKKOS_LAMBDA (int i,int j,double &partial ) {
        partial += yvec(i) * matrix(i,j) * xvec(j); },
    sum
    );
```

秩大于一的例子：

```cpp
// matsum.cxx
int m=10,n=100;
Kokkos::View<double**> matrix("flat",m,n);
assert( matrix.extent(0)==10 );
```

注意这个例子中的多维索引：这种括号记号会根据代码在 CPU 还是 GPU 上运行转换为正确的行/列主序；见第19.6.2节。

== 数据

Kokkos 解决的一个问题是主处理器与附加设备（如 GPU）之间的数据一致性。这通过 `Kokkos::View` 机制处理。

```c
matrix(i,j)
```

它们像 C++ `shared_ptr`，所以按值捕获仍按引用访问数据。作用域结束时按 RAII 自动释放存储。

索引最好用 Fortran 风格记号 `matrix(i,j)`，这使算法索引独立于实际布局。

可以容纳编译期维度：

```c
View<double*[2]>  tallskinny("tallthin",100);
View<double*[2][3]>  tallthin(100);
```

编译期维度在后面。命名可选。

方法：

- `extent(int)` 给出某维度范围；
- `data` 给出裸数据指针。

=== 数据布局

View 声明有可选模板参数用于数据布局：

```c
View<double***, Layout, Space> name(...);
```

值有：

- `LayoutLeft`：Fortran 风格，最左索引 stride 为 1；这是 `CudaSpace` 的默认。
- `LayoutRight`：C 风格，最左索引 stride 为 1；这是 `HostSpace` 的默认。
- `LayoutStride`、`LayoutTiled` 等。
- 用户定义。

实践中，二维数组遍历现在是以下两者的函数：

- 布局（可能由内存空间决定）；
- functor 中的索引：

```c
Kokkos:parallel_whatever(
  N,
  KOKKOS_LAMBDA ( size_t i ) {
    matrix(i,j) or matrix(j,i); }
);
```

最好坚持这条经验法则：布局由内存空间决定时，让迭代索引在最前，让 functor 内循环遍历后续索引。

== 执行空间与内存空间

functor 的函数体可在 CPU 或 GPU 上执行。这些是执行空间。Kokkos 需要在安装时支持这些空间。

要指示函数或 lambda 可在多个执行空间执行：

- 对 lambda 用 `KOKKOS_LAMBDA` 捕获；
- 对显式函数用 `KOKKOS_INLINE_FUNCTION` 前缀。

可以用 `RangePolicy` 关键字显式指示执行空间：

```c
Kokkos::parallel_for
  ( Kokkos::RangePolicy<>( 0,10 ), # default execution space
    [] (int i) {} );
Kokkos::parallel_for
  ( Kokkos::RangePolicy<SomeExecutionSpace>( 0,10 ),
    [] (int i) {} );
```

默认：

```c
Kokkos::parallel_for( N, ...
```

等价于：

```c
Kokkos::parallel_for( RangePolicy<>(N), ...
```

=== 内存空间

数据存放在哪里是独立的事。每个执行空间有内存空间。创建 `View` 时可选地指示内存空间参数：

```c
View<double***,MemorySpace> data(...);
```

可用内存空间包括 `HostSpace`、`CudaSpace`、`CudaUVMSpace`。省略内存空间参数等价于：

```c
View<double**,DefaultExecutionSpace::memory_space> x(1,2);
```

例子：

```c
View<double*,HostSpace> hostarray(5);
View<double*,CudaSpace> cudaarray(5);
```

`CudaSpace` 仅在 Kokkos 配置了 CUDA 时可用。

=== 空间一致性

Kokkos 从不做隐式深拷贝，所以不能在 Cuda 执行空间中对 Host 空间的 view 立即运行 functor。

可以在主机上创建 CUDA 数据的镜像：

```c
using CuMatrix = Kokkos::View<double**,CudaSpace>;
CuMatrix matrix(m,n);
CuMatrix::HostMirror hostmatrix =
    Kokkos::create_mirror_view(matrix);
// populate matrix on the host
for (i) for (j) hostmatrix(i,j) = ....;
// deep copy to GPU
Kokkos::deep_copy(matrix,hostmatrix);
// do something on the GPU
Kokkos:parallel_whatever(
    RangePolicy<CudaSpace>( 0,n ),
    some lambda );
// if needed, deep copy back.
```

== 配置

无加速器的 OpenMP 安装：

```text
cmake \
    -D Kokkos_ENABLE_SERIAL=ON -D Kokkos_ENABLE_OPENMP=ON
```

线程不兼容 OpenMP：

```text
-D Kokkos_ENABLE_THREADS=ON
```

Cuda 安装：

```text
cmake \
    -D Kokkos_ENABLE_CUDA=ON -D Kokkos_ARCH_TURING75=ON -D Kokkos_ENABLE_CUDA_LAMBDA=ON
```

== 其他

有初始化/结束调用，但并非总是需要。

```cpp
// pi.cu
Kokkos::initialize(argc,argv);
Kokkos::finalize();
```

=== OpenMP 集成

启用 OpenMP 的 CMake 标志：`-D Kokkos_ENABLE_OPENMP=ON`。之后所有常用 OpenMP 环境变量都工作。

或者：

```c
int nthreads = Kokkos::OpenMP::concurrency();
Kokkos::initialize(Kokkos::InitializationSettings().set_num_threads(nthreads))
```
