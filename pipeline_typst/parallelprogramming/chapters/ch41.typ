#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(41, "SYCL / DPC++", "SYCL / DPC++")

本章解释 SYCL/DPC++ 的基本概念，并帮助你运行第一个程序。

- SYCL 是基于 C++ 的可移植并行编程语言。
- DPC++ 是 Intel 对 SYCL 的扩展。
- OneAPI 是 Intel 的编译器套件，包含 DPC++ 编译器。

#notebox("DPC++", [扩展列表], [
各种 Intel 扩展见：https://spec.oneapi.com/versions/latest/elements/dpcpp/source/index.html#extensions-table
])

== 准备工作

头文件：

```c
#include <CL/sycl.hpp>
```

可以使用命名空间，但要小心！如果用：

```c
using namespace cl;
```

就必须给所有 SYCL 类加 `sycl::` 前缀，有点麻烦。但如果用：

```c
using namespace cl::sycl;
```

会遇到 SYCL 有许多 STL 命令的自己的版本，从而产生名字冲突。最明显的是 `cl::sycl` 命名空间有自己的 `cout` 和 `endl`。因此必须显式用 `std::cout` 和 `std::endl`。用错 I/O 会导致大量难以理解的错误信息。此外 SYCL 有自己的 `free` 和若干数学例程版本。

#notebox("DPC++", [命名空间], [```c
    using namespace sycl;
```])

== 平台与设备

由于 DPC++ 跨平台，首先需要发现设备。先列出平台：

```cpp
// devices.cxx
std::vector<sycl::platform> platforms = sycl::platform::get_platforms();
for (const auto &plat : platforms) {
// get_info is a template. So we pass the type as an `arguments`.
  std::cout << "Platform: "
            << plat.get_info<sycl::info::platform::name>() << " "
            << plat.get_info<sycl::info::platform::vendor>() << " "
            << plat.get_info<sycl::info::platform::version>()
	      << '\n';
```

然后对每个平台列出设备：

```cpp
std::vector<sycl::device> devices = plat.get_devices();
for (const auto &dev : devices) {
  std::cout << "-- Device: "
            << dev.get_info<sycl::info::device::name>()
	//<< (dev.is_host() ? ": is the host" : "")
            << (dev.is_cpu() ? ": is a cpu" : "")
            << (dev.is_gpu() ? ": is a gpu" : "")
            << std::endl;
```

可以用 `is_cpu`、`is_gpu` 查询设备类型。（`is_host` 在 SYCL 2020 中弃用。）

== 队列

SYCL 的执行机制是*队列*：将在所选设备上执行的动作序列。用户唯一动作是向队列提交动作；队列在声明它的作用域结束时执行。

队列执行与主机代码异步。

=== 设备选择器

需要选择执行队列的设备。单个队列只能分派到单个设备。队列耦合到特定设备，不能把工作分散到多个设备。可以用下面找队列的默认设备：

```c
  sycl::queue myqueue;
```

下面例子用 `sycl::cpu_selector_v` 把队列显式指定给 CPU 设备：

```cpp
// cpuname.cxx
sycl::queue myqueue( sycl::cpu_selector_v );
```

#remark-box([
SYCL 2020 之前：`sycl::host_selector` 绕过任何设备，让代码在主机上运行。SYCL 2020 中 `cpu_selector` 弃用，由 `cpu_selector_v` 替代。
])

打印运行所在设备的名字对理智有好处：

```cpp
// devname.cxx
std::cout << myqueue.get_device().get_info<sycl::info::device::name>()
          << std::endl;
```

如果试图选择不可用设备，会抛出 `sycl::runtime_error` 异常。

#notebox("DPC++", [FPGA 选择器], [```c
    #include "CL/sycl/intel/fpga_extensions.hpp"
    fpga_selector
```])

=== 队列提交与执行

似乎当 kernel 离开作用域时也会执行，而不只是队列离开作用域：

```cpp
// doubler.cxx
  sycl::range<1> mySize{SIZE};
  sycl::buffer<int, 1> bufferA(myArray.data(), mySize);
  myqueue.submit
    ( [&](sycl::handler &myHandle) {
      auto deviceAccessorA =
        bufferA.get_access<sycl::access::mode::read_write>(myHandle);
} // queue goes out of scope, executes
```

=== Kernel 顺序

Kernel 不一定按提交顺序执行。可以通过指定顺序队列强制：

```c
sycl::queue myqueue{property::queue::inorder()};
```

== Kernel

每次 submit 一个 kernel。

```c
myqueue.submit( [&] ( handler &commandgroup ) {
    commandgroup.parallel_for<uniquename>
      ( range<1>{N},
        [=] ( id<1> idx ) { ... idx }
      )
    } );
```

注意 kernel 中 lambda 按值捕获。按引用捕获没有意义，因为 kernel 在设备上执行。

```c
cgh.single_task(
  [=]() {
    // kernel function is executed EXACTLY once on a SINGLE work-item
});
```

`submit` 调用产生事件对象：

```c
auto myevent = myqueue.submit( /* stuff */ );
```

它可用于两个目的：

+ 等待该特定事件：
```c
myevent.wait();
```
+ 指示 kernel 依赖：
```c
myqueue.submit( [=] (handler &h) {
    h.depends_on(myevent);
    /* stuff */
    } );
```

== 并行操作

=== 循环

```c
cgh.parallel_for(
  range<3>(1024,1024,1024),
  // using 3D in this example
  [=](id<3> myID) {
    // kernel function is executed on an n-dimensional range (NDrange)
});

cgh.parallel_for(
  nd_range<3>( {1024,1024,1024},{16,16,16} ),
  // using 3D in this example
  [=](nd_item<3> myID) {
    // kernel function is executed on an n-dimensional range (NDrange)
});

cgh.parallel_for_work_group(
  range<2>(1024,1024),
  // using 2D in this example
  [=](group<2> myGroup) {
    // kernel function is executed once per work-group
});

grp.parallel_for_work_item(
  range<1>(1024),
  // using 1D in this example
  [=](h_item<1> myItem) {
    // kernel function is executed once per work-item
});
```

SYCL 2020 中 `nd_range` 上的 offset 已弃用。

==== 循环边界：range

SYCL 采用现代 C++ 哲学：不显式枚举索引迭代，而指示其范围。这由 range 类实现，它按空间维数模板化。

```c
sycl::range<2> matrix{10,10};
```

有些编译器对整数参数类型敏感：

```c
sycl::range<1> array{ static_cast<size_t>(size)} ;
```

==== 循环索引

`parallel_for` 等 kernel 期望两个参数：

- 用于索引的 `range`；
- 单参数 lambda：索引。

有多种索引方式。`id<nd>` 类表示多维索引。

```c
myHandle.parallel_for<class uniqueID>
   ( mySize,
     [=]( id<1> index ) {
       float x = index.get(0) * h;
       deviceAccessorA[index] *= 2.;
     }
   )
```
```c
cgh.parallel_for<class foo>(
    range<1>{D*D*D},
    [=](id<1> item) {
        xx[ item[0] ] = 2 * item[0] + 1;
    }
)
```

虽然 C++ 向量仍是一维的，DPCPP 允许创建多维 buffer：

```c
std::vector<int> y(D*D*D);
buffer<int,1> y_buf(y.data(), range<1>(D*D*D));
cgh.parallel_for<class foo2D>
   (range<2>{D,D*D},
    [=](id<2> item) {
        yy[ item[0] + D*item[1] ] = 2;
    }
   );
```

#notebox("DPC++", [隐式转换], [
从一维 `sycl::id<1>` 到 `size_t` 有隐式转换，所以
```c
(sycl::id<1> i) {
   data[i] = i;
}
```
合法，而在 SYCL 中需要：
```c
data[i[0]] = i[0];
```
])

==== 多维索引

```cpp
// stencil2d.cxx
sycl::range<2> stencil_range(N, M);
sycl::range<2> alloc_range(N + 2, M + 2);
std::vector<float>
  input(alloc_range.size()),
  output(alloc_range.size());
  sycl::buffer<float, 2> input_buf(input.data(), alloc_range);
  sycl::buffer<float, 2> output_buf(output.data(), alloc_range);
```
```cpp
constexpr size_t B = 4;
sycl::range<2> local_range(B, B);
sycl::range<2> tile_range = local_range + sycl::range<2>(2, 2); // Includes boundary cells
auto tile = local_accessor<float, 2>(tile_range, h); // see templated def'n above
```

先把全局数据复制到工作组局部的数组：

```cpp
sycl::id<2> offset(1, 1);
h.parallel_for
  ( sycl::nd_range<2>(stencil_range, local_range, offset),
    [=] ( sycl::nd_item<2> it ) {
// Load this tile into work-group local memory
    sycl::id<2>    lid    = it.get_local_id();
    sycl::range<2> lrange = it.get_local_range();
    for   (int ti = lid[0]; ti < B + 2; ti += lrange[0]) {
      for (int tj = lid[1]; tj < B + 2; tj += lrange[1]) {
        int gi = ti + B * it.get_group(0);
        int gj = tj + B * it.get_group(1);
        tile[ti][tj] = input[gi][gj];
      }
    }
```

输入中的全局坐标由 `nd_item` 的坐标和 group 计算：

```c
 ( sycl::nd_item<2> it ) {
for   (int ti ... ) {
  for (int tj ... ) {
    int gi = ti + B * it.get_group(0);
    int gj = tj + B * it.get_group(1);
    ... = input[gi][gj];
```

tile 中的局部坐标（包括边界）：

```c
 ( sycl::nd_item<2> it ) {
sycl::id<2>    lid    = it.get_local_id();
sycl::range<2> lrange = it.get_local_range();
for   (int ti = lid[0]; ti < B + 2; ti += lrange[0]) {
  for (int tj = lid[1]; tj < B + 2; tj += lrange[1]) {
    tile[ti][tj] = ..
```

=== 任务依赖

每次 `submit` 调用可以看作对应一个“任务”。由于返回 token，可以在后续任务中把 token 作为依赖来指定任务依赖。

```c
queue myQueue;
auto myTokA = myQueue.submit
   ( [&](handler& h) {
       h.parallel_for<class taskA>(...);
     }
   );
auto myTokB = myQueue.submit
   ( [&](handler& h) {
       h.depends_on(myTokA);
       h.parallel_for<class taskB>(...);
     }
   );
```

=== 竞态条件

SYCL 与其他共享内存系统有同样的*竞态条件*问题：

```cpp
// sum1d.cxx
auto array_accessor =
  array_buffer.get_access<sycl::access::mode::read>(h);
auto scalar_accessor =
  scalar_buffer.get_access<sycl::access::mode::read_write>(h);
h.parallel_for<class uniqueID>
  ( array_range,
    [=](sycl::id<1> index)
    {
      scalar_accessor[0] += array_accessor[index];
    }
    ); // end of parallel for
```

要正确工作，需要对累加器使用归约原语或原子操作。2020 提议标准改进了原子操作。

```cpp
// reduct1d.cxx
auto input_values = array_buffer.get_access<sycl::access::mode::read>(h);
auto sum_reduction = sycl::reduction( scalar_buffer,h,std::plus<>() );
h.parallel_for
  ( array_range,sum_reduction,
    [=]( sycl::id<1> index,auto& sum )
    {
      sum += input_values[index];
    }
    ); // end of parallel for
```

=== 归约

归约操作在 SYCL 2020 临时标准中加入，意味着尚未最终确定。

一种在 hipsycl 中可行的方法：

```cpp
// reductscalar.cxx
auto reduce_to_sum =
  sycl::reduction( sum_array, static_cast<float>(0.), std::plus<float>() );
myqueue.parallel_for// parallel_for<reduction_kernel<T,BinaryOp,__LINE__>>
  ( array_range,    // sycl::range<1>(input_size),
    reduce_to_sum,  // sycl::reduction(output, identity, op),
    [=] (sycl::id<1> idx, auto& reducer) { // type of reducer is impl-dependent, so use auto
    reducer.combine(shared_array[idx[0]]); //(input[idx[0]]);
//reducer += shared_array[idx[0]]; // see line 216: add_reducer += input0[idx[0]];
  } ).wait();
```

这里从目标数据和归约运算符创建 `sycl::reduction` 对象。随后传给 `parallel_for`，并调用其 `combine` 方法。

== 内存访问

SYCL 中内存处理有点复杂，因为至少有主机内存和设备内存，它们不一定一致。

还有三种机制：

- 统一共享内存，基于普通 C/C++ 指针；
- 缓冲区，用 `buffer` 类；需要 `accessor` 类访问数据；
- 图像。

#tabbox("41.1", [内存类型与处理方式], table(columns: 4, [位置], [分配], [一致性], [到/从设备复制], [Host], [malloc], [显式传输], [queue::memcpy], [], [malloc_host], [主机/设备一致], [], [Device], [malloc_device], [显式传输], [queue::memcpy], [Shared], [malloc_shared], [主机/设备一致], []))

=== 统一共享内存

用 `malloc_host` 分配的内存在主机可见：

```cpp
// outshared.cxx
floattype
  *host_float = (floattype*)malloc_host( sizeof(floattype),ctx ),
  *shar_float = (floattype*)malloc_shared( sizeof(floattype),dev,ctx );
    cgh.single_task
      ( [=] () {
        shar_float[0] = 2 * host_float[0];
        sout << "Device sets " << shar_float[0] << sycl::endl;
      } );
```

设备内存用 `malloc_device` 分配，传队列作为参数：

```cpp
// reductimpl.cxx
floattype
  *host_float = (floattype*)malloc( sizeof(floattype) ),
  *devc_float = (floattype*)malloc_device( sizeof(floattype),dev,ctx );
   [&](sycl::handler &cgh) {
     cgh.memcpy(devc_float,host_float,sizeof(floattype));
   }
```

注意对应 `free` 调用也有队列参数。

注意需要处于并行任务中。下面会导致段错误：

```c
(sycl::handler &cgh) {
    shar_float[0] = host_float[0];
  }
```

普通内存（例如来自 `malloc`）必须在 kernel 中复制：

```cpp
   [&](sycl::handler &cgh) {
     cgh.memcpy(devc_float,host_float,sizeof(floattype));
   }
   [&](sycl::handler &cgh) {
     sycl::stream sout(1024, 256, cgh);
     cgh.single_task
       (
        [=] () {
          sout << "Number " << devc_float[0] << sycl::endl;
        }
        );
   } // end of submitted lambda
free(host_float);
sycl::free(devc_float,myqueue);
```

=== 缓冲区与访问器

数组需要以可从任何设备访问的方式声明：

```cpp
// forloop.cxx
std::vector<int> myArray(SIZE);
  sycl::range<1> mySize{myArray.size()};
  sycl::buffer<int, 1> bufferA(myArray.data(), myArray.size());
```

#remark-box([
`sycl::range` 接收 `size_t` 参数；指定 `int` 可能给出收窄转换编译器警告。
])

Kernel 内部数组从 buffer 展开：

```cpp
myqueue.submit( [&] ( sycl::handler &h ) {
  sycl::accessor  deviceAccessorA(bufferA,h,sycl::read_write);
    h.parallel_for<class uniqueID>
      ( mySize,
        [=](sycl::id<1> index) {
        deviceAccessorA[index] *= 2; }
        );
  }
```

然而 `get_access` 函数产生 `sycl::accessor`，不是简单类型指针。具体类型模板化且复杂，所以这是使用 `auto` 的好地方。

访问器可以有模式：`sycl::access::mode::read`、`sycl::access::mode::write`。

#notebox("DPC++", [缓冲区创建], [
```c
    array<floattype,1> leftsum{0.};
#ifdef __INTEL_CLANG_COMPILER
    sycl::buffer leftbuf(leftsum);
#else
    sycl::range<1> scalar{1};
    sycl::buffer<floattype,1> leftbuf(leftsum.data(),scalar);
```
])
#notebox("DPC++", [访问模式], [
有这些模式：
```c
// standard
sycl::accessor acc = buffer.get_access<sycl::access::mode:write>(h);
// dpcpp extension
sycl::accessor acc( buffer,h,sycl::read_only );
sycl::accessor acc( buffer,h,sycl::write_only );
```
])

==== 多维缓冲区

创建多维 buffer 对象，用 `sycl::range` 指定维度：

```cpp
// jordan.cxx
vector<double> matrix(vecsize*vecsize);
sycl::range<2> mat_range{vecsize,vecsize};
sycl::buffer<double,2> matrix_buffer( matrix.data(),mat_range );
```

=== 查询

函数 `get_range` 可查询 buffer 或 accessor 的大小：

```cpp
// range2.cxx
sycl::buffer<int, 2>
  a_buf(a.data(), sycl::range<2>(N, M)),
  b_buf(b.data(), sycl::range<2>(N, M)),
  c_buf(c.data(), sycl::range<2>(N, M));

sycl::range<2>
  a_range = a_buf.get_range(),
  b_range = b_buf.get_range();

if (a_range==b_range) {
```
```cpp
  sycl::accessor c = c_buf.get_access<sycl::access::mode::write>(h);

  sycl::range<2> c_range = c.get_range();
  if (a_range==c_range) {
    h.parallel_for
      ( a_range,
        [=]( sycl::id<2> idx ) {
        c[idx] = a[idx] + b[idx];
      } );
```

== 并行输出

有 `sycl::cout` 和 `sycl::endl`。

```cpp
// hello.cxx
[&](sycl::handler &cgh) {
  sycl::stream sout(1024, 256, cgh);
  cgh.parallel_for<class hello_world>
    (
     sycl::range<1>(global_range), [=](sycl::id<1> idx) {
       sout << "Hello, World: World rank " << idx << sycl::endl;
     }); // End of the kernel function
}
```

由于队列结束不刷新 stdout，可能需要调用 `sycl::queue::wait`：

```c
myQueue.wait();
```

== 其他

异常：

```c
  try {
    sycl::whatever
  } catch ( sycl::errc::runtime &e ) { ....}
```

SYCL 2020 起弃用：

```c
  } catch ( sycl::runtime_error &e ) { ... }
```

== DPCPP 扩展

Intel 对 SYCL 做了一些扩展：

- 统一共享内存；
- 有序队列。

== Intel devcloud 备注

`qsub -I` 用于交互会话。`gdb-oneapi` 用于调试。支持见 https://community.intel.com/t5/Intel-oneAPI-Toolkits/ct-p/oneapi。

== 示例

=== 循环中的内核

下面惯用法可行：

```cpp
sycl::event last_event = queue.submit( [&] (sycl::handler &h) {
for (int iteration=0; iteration<N; iteration++) {
  last_event = queue.submit( [&] (sycl::handler &h) {
      h.depends_on(last_event);
```

=== 模板计算

模板计算的问题在于只更新内部点。翻译到 SYCL：需要迭代 buffer 定义范围的一个子范围。先定义这些范围：

```cpp
// jacobi1d.cxx
sycl::range<1> unknowns(N);
sycl::range<1> with_boundary(N + 2);
std::vector<float>
  old_values(with_boundary.size(),0.),
  new_values(with_boundary.size(),0.);
old_values.back() = 1.; new_values.back() = 1.;
```

注意右边界上的边界值 $1.$。

通过 `parallel_for` 的 `offset` 参数把迭代限制到内部点：

```cpp
sycl::id<1> offset(1);
h.parallel_for
    ( unknowns, offset,
      [=] (sycl::id<1> idx) {
          int i = idx[0];
          float self = old_array[i];
          float left = old_array[i - 1];
          float righ = old_array[i + 1];
          new_array[i] = (self + left + righ) / 3.0f;
    } );
```
