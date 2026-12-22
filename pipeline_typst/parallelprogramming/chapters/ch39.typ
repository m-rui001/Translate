#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(42, "CUDA 编程", "CUDA programming")

统一计算设备架构（CUDA）是用于编程 *NVidia* GPU 的 C/C++/Fortran 扩展。（本书只覆盖 C/C++ 变体。）虽然它是 NVidia 硬件专有的，但 *AMD* 的对应物 *HIP* 非常类似。它在精神上也类似 SYCL（第41章）和 Kokkos（第40章）等可移植系统。

#sec("42.1", "引言")

先看一个简单例子展示基本概念，后续小节会广泛覆盖。

#subsec("42.1.1", "Hello world")

作为介绍，这里有一个在 GPU 上运行的“hello world”函数：

```c
// hello.cu
__global__ void hello_cuda() {
  printf("hello world!\n");
}
```

主程序在 GPU 的一个线程上启动该内核：

```c
hello_cuda<<<1,1>>>();
cudaDeviceSynchronize();
```

需要 `cudaDeviceSynchronize` 函数，使主机等待所有设备动作完成。

#figbox("42.1", image("../figures/img/hostgpuoverlap.png", width: 78%), [主机与设备活动])

通常主机和设备动作可以并发进行；见图42.1。

“三重尖括号”语法指示启动内核使用多少块以及每块多少线程。可以用 `dim3` 坐标结构给块设置二维或三维结构。块以及块内线程的坐标可通过每个内核内隐式定义的 `blockIdx` 和 `threadIdx` 坐标获得。

下面给出循环并行性与 CUDA 并行性的对应：

```c
float *x;
for ( blockIdx_x < gridsize )
  for ( threadIdx_x < blocksize )
    size_t linear = threadIdx_x
      + blockIdx_x * blocksize;
    f( x[linear] );
```
```c
__global__ cu_f( float x) {
  size_t linear = threadIdx_x
      + blockIdx_x * blocksize;
  f( x[linear] );
}

float *x; // on device
cu_f<<<gridsize,blocksize>>>(x);
```

#subsec("42.1.2", "主机与设备")

类似 OpenMP 把某些区域标记为并行，CUDA 程序把某些函数调用标记为可在设备上执行。

- 主机：执行开始的 CPU；
- 设备：可能附加的若干 GPU 之一。

设备代码可通过关键字前缀识别：

- `__global__` 表示可从主机或从设备递归调用的函数；
- `__device__` 函数只能从设备调用；
- `__host__` 标记主机代码，但这是默认值，所以该关键字可选。

声明设备函数：

```c
__global__ void some_cuda_function( /* parameters */ );
```

设备代码需要返回类型 `void`：返回结果必须通过内存显式传递。

#sec("42.2", "主机与设备内存")

主机和设备有分离内存，所以可能需要把主机数据同步到设备。机制取决于内存如何分配。

#figbox("42.2", image("../figures/img/gpu-memory-types.png", width: 78%), [主机与设备内存一致性])

图42.2说明这些类型及它们之间的一致性机制。

#subsec("42.2.1", "显式数据传输")

一种策略是为主机和设备分别分配数据。

主机内存可用 `malloc` 或 `cudaMallocHost` 传统地分配。第一种是传统可交换内存；第二种是页锁定内存，永久驻留内存。`cudaHostAlloc` 默认行为像 `cudaMallocHost`，但有额外标志。

设备内存用 `cudaMalloc` 分配。虽然得到的指针对主机代码可见，实际内存在设备上，需要用 `cudaMemcpy` 在主机和设备间显式复制。传输可以双向，也可以在两个设备间。

分配输入数据并复制主机值；内核执行后复制回输出数据：

```c
cudaMemCpy( dest_ptr, orig_ptr, byte_size, direction );
// direction:
cudaMemcpyHostToDevice
cudaMemcpyDeviceToHost
cudaMemcpyDeviceToDevice
```

例：先分配主机和设备内存，使用普通可交换主机内存；然后把数据复制到 GPU；内核执行后把结果复制回来；最后释放主机和设备内存。

```c
// add1.cu
float *x,*y,*z;
size_t nbytes = N*sizeof(float);
x = (float*)malloc(nbytes);
y = (float*)malloc(nbytes);
z = (float*)malloc(nbytes);
float *dev_x,*dev_y,*dev_z;
cudaMalloc( &dev_x,nbytes );
cudaMalloc( &dev_y,nbytes );
cudaMalloc( &dev_z,nbytes );
cudaMemcpy( dev_x,x,nbytes,cudaMemcpyHostToDevice );
cudaMemcpy( dev_y,y,nbytes,cudaMemcpyHostToDevice );
cudaMemcpy( z,dev_z,nbytes,cudaMemcpyDeviceToHost );
free(input); free(output);
cudaFree(dev_input); cudaFree(dev_output);
```

#subsec("42.2.2", "隐式传输")

可以创建映射内存：可映射到设备的主机内存。在主机上用 `cudaHostAlloc` 和标志 `cudaHostAllocMapped` 分配。设备随后可通过 `cudaHostGetDevicePointer` 获得的指针访问此内存。

当 GPU 内存远少于主机时这种内存可能有优势：允许快速访问主机内存。当前大 GPU 内存下不那么重要。缺点之一是不能换出：它是*页锁定*的。

也可以用 `cudaMallocManaged` 分配托管内存。这种内存可在主机写但从设备访问，或反过来。来回移动数据的实际机制基于分页。

还有 `cudaHostAlloc`、`cudaFreeHost`：

```c
cudaError_t cudaHostAlloc
   ( void **pHost,size_t count,unsigned int flags );
```

标志值：

```c
cudaHostAllocDefault
cudaHostAllocPortable
cudaHostAllocWriteCombined
cudaHostAllocMapped
```

`cudaHostGetDevicePointer` 可能需要 `deviceProp.canMapHostMemory`。

#subsec("42.2.3", "合并内存访问")

当 warp 中的线程访问连续内存块时，称为*合并内存访问*。

#sec("42.3", "内核")

已看到由块组成的网格的基本设计，每块是一组线程。可以查询块大小限制（第42.5节），但常见值是：

- 块的 $x,y$ 边不能超过 1024，$z$ 边不能超过 64；
- 块总大小限制为 1024。

块分布在 SM 上，但即使单个块的线程数也可能超过 SM 的核心数，所以还有 warp 内进一步划分。warp 通常为 32 个线程。

#subsec("42.3.1", "线程索引")

需要识别哪个 CUDA 线程执行内核。每次内核执行可查询（全局定义的）变量 `blockIdx` 和 `threadIdx`。

可以启动比数据点数更多的线程。此时代码可以包含：

```c
int global_thread_id = blockIdx.x * blockDim.x + threadIdx.x; // or 2d, 3d variant
if ( global_thread_id >= datasize ) return;
```

线程索引受块大小限制，而块大小有硬件限制；见第42.5节。

#subsec("42.3.2", "超越线性索引")

如果处理二维数据，使用二维网格/块结构合理。用 `.x` 分量找行，`.y` 分量找列；然后转换为线性索引：

```c
// index2d.cu
size_t row = blockIdx.y * blockDim.y + threadIdx.y;
size_t col = blockIdx.x * blockDim.x + threadIdx.x;
if (row < height && col < width) {
  size_t idx = row * width + col;
  d_c[idx] = d_a[idx] + d_b[idx];
}
```

#figbox("42.3", image("../figures/img/cuthreadblock.png", width: 72%), [二维线程排序])

许多应用中只需知道每个线程能计算数据元素的唯一位置。图42.3说明线程上的递归字典序。

#exercise-box("42.1", [
创建二维数组，让每个线程在其活动元素中写入全局编号：`output[output_loc] = global_thread_num;`。程序应重现图42.3布局。
])

上面也可以交换 `x,y` 坐标角色。但这会对合并内存访问产生性能影响。

#subsec("42.3.3", "Grace Hopper 架构")

#figbox("42.4", image("../figures/img/grace-hopper-paging.png", width: 80%), [Grace Hopper GPU 的页表])

这些内存类型在 NVidia Grace-Hopper GPU 架构上的实现如图42.4。

#figbox("42.5", image("../figures/img/grace-hopper-architecture.png", width: 80%), [Grace-Hopper 超级芯片硬件图])

硬件规格见图42.5。

#sec("42.4", "设备内存")

#subsec("42.4.1", "内部结构")

#figbox("42.6", image("../figures/img/gpu-memory-hierarchy.png", width: 80%), [GPU 中的内存类型])

图42.6说明 GPU 内不同内存类型。

#subsec("42.4.2", "共享内存")

#figbox("42.7", image("../figures/img/nvidia-gpu-memory.png", width: 80%), [GPU 内存结构])

目前编码方式是从 GPU 主内存流式读取数据。更高性能需要使用块内线程的*共享内存*；见图42.7。它像受管理的缓存：重复访问的数据项最好先复制到共享内存。

通过在常规数组声明加关键字 `__shared__` 声明共享内存：

```c
__shared__ float tmp[BLOCKSIZE];
```

#subsec("42.4.3", "五点模板")

考虑五点模板操作：

$y_(i j) <- 4x_(i j) - x_(i-1,j) - x_(i+1,j) - x_(i,j-1) - x_(i,j+1)$

#figbox("42.8", image("../figures/img/gpusmooth0.png", width: 72%), [五点模板的带边界域])

为便于编码（并适应带晕轮区域的 MPI 场景），使用带边界域；见图42.8。用内联函数计算全局定位（片段 `cusmoothglobal`、`cusmoothpos` 未能提取）。

现在用全局内存编程操作相对容易（`cu5ptglobal`）。

#figbox("42.9", image("../figures/img/gpusmooth1.png", width: 72%), [带边界的共享内存])

然而每个元素被多次读取，可能低效。因此把全局数据复制到共享内存块（`cusmoothshared`），它像全局数据一样带边界，如图42.9。先复制数据，每个线程一个元素（`cusmoothsharedcopy1`）。边界稍难：让边缘线程复制边界数据（`cusmoothsharedcopy2`）。然后平滑操作为 `cusmoothsmoothshared`。

#sec("42.5", "查询")

用 `cudaGetDeviceCount` 报告附加了多少 GPU：

```cpp
// device.cu
int ndev;
auto status = cudaGetDeviceCount(&ndev);
```

可能错误：没有设备时 `cudaErrorNoDevice`，驱动太旧时 `cudaErrorInsufficientDriver`。

用 `cudaGetDeviceProperties` 返回 `cudaDeviceProp` 对象（片段 `cudevprop`、`cudevprops`、`cublockprop` 未能提取）。

#sec("42.6", "同步")

- warp 中的线程是同步的。
- 线程块中的线程可用 `__syncthreads` 函数同步。
- 线程块之间不能同步。
- 主机与设备可用 `cudaDeviceSynchronize` 同步。

#subsec("42.6.1", "Warp 分歧")

warp 中的线程完全同步；可以把它们想成由向量指令执行。这意味着条件分支低效。代码如：

```c
if ( threadIdx.%2==0 )
  functionA();
else
  functionB();
```

被翻译为带掩码的顺序执行：

```c
bool mask = (threadIdx.x%2==0)
if (mask) functionA();
if (not mask) functionB();
```

warp 内线程行为不同称为 warp 分歧。尽可能把此类代码转换为应用于 warp 而非线程的掩码。

#subsec("42.6.2", "跨块同步")

完全数据并行操作相对容易，如上面所见。开始做归约时遇到线程块不能同步的问题。全局归约需要跨线程块同步，不容易实现。可以：

- 使用原子操作；
- 在 CUDA 外同步；
- 使用库。

这些选项在第42.8节针对归约操作探讨。

#sec("42.7", "性能")

#subsec("42.7.1", "计时")

`cudaEventRecord` 像栅栏。那为什么需要 `cudaEventSynchronize`？

```c
cudaEvent_t start, stop;
cudaEventCreate(&start);
cudaEventCreate(&stop);
float milliseconds = 0.0f;

cudaEventRecord(start);
cudaEventSynchronize(start);
// device operation goes here
cudaEventRecord(stop);
cudaEventSynchronize(stop);
cudaEventElapsedTime(&milliseconds, start, stop);
```

#subsec("42.7.2", "剖析")

`ncu`：https://docs.nvidia.com/nsight-compute/NsightComputeCli/index.html

#remark-box([
旧工具：`nvprof`。
```c
nvprof --metrics branch_efficiency your_program
```
])

剖析器指标：`gld_efficiency`、`gld_throughput`、`gld_transactions`、`gld_transactions_per_request`。

#subsec("42.7.3", "内存相关")

#figbox("42.10", image("../figures/img/GPUcopyfromhost.png", width: 70%), [从主机到设备的内存传输])

- 局部内存：DRAM。
- 共享内存：片上，线程块间共享，用 `__shared__` 指示。
- 常量内存、纹理内存、全局内存、GPU 缓存。

全局内存变量通过 `__device__`。

#sec("42.8", "归约")

对索引集 $\{x_i\}$ 的归约操作 $r <- sum_i x_i$ 不简单，因为不能在线程块间同步。一个方案是走出 CUDA。

即调用 CUDA 内核在每个线程块内归约（片段 `cureductkernelproto`），然后在主机代码中求和（`cureductoutside`）。

首先使用每个线程块的局部内存，令人困惑地称为“共享”内存（`cucopytoshared`）。

#subsec("42.8.1", "实现 1")

第一种方法是普通递归归约，如图42.11。让距离为 $2,4,8,dots$ 的线程求来自偏移 $1,2,4,dots$ 的值（`cureductkernel1`）。

这种方法递归消除一半活动线程。问题在于 warp 分歧：warp 中不同线程通过条件走不同控制路径。

#figbox("42.11", image("../figures/img/reduct1.png", width: 72%), [递归归约])

#subsec("42.8.2", "实现 2")

另一种方法是使用连续的活动线程块，并保持 warp 中所有线程活动。线程现在访问间隔越来越大的数据；见图42.12（`cureductkernel2`）。

#figbox("42.12", image("../figures/img/reduct2.png", width: 72%), [使用连续线程的递归归约])

两种方法都只在线程块内归约。由于 GPU 内不能在这些块间同步，需要主机上的最后阶段（`cureductblocks`）。

#subsec("42.8.3", "实现 3：使用 Cub")

也可以使用 Cuda UnBound 库 https://github.com/NVIDIA/cccl/tree/main/cub 的原语。这里使用带求和运算符的 reduce 原语（`cucubreduce`）。

#sec("42.9", "其他")

#subsec("42.9.1", "动态并行")

CUDA 例程可以递归调用其他 CUDA 例程。递归调用有与主机一样的网格规范：

```c
__global__
cuda_fn() {
  if (threadIdx.x%2==0)
    cuda_fn<<<1,blockDim.x/2>>>();
}
```

编译标志：`-rdc=true`。

#subsec("42.9.2", "异步流计算")

可以把流编号关联到内核启动和内存传输：

```c
cudaMemcpyAsync( dest,src,count,kind, stream_number );
kernel_function<<< gridsize,blocksize,memsize,stream_number >>>( arguments );
```

流创建和销毁：

```c
cudaStream_t stream1;
cudaError_t result;
result = cudaStreamCreate(&stream1)
result = cudaStreamDestroy(stream1)
```

比 `cudaDeviceSynchronize` 更细粒度，可用 `cudaStreamSynchronize(stream)`。
