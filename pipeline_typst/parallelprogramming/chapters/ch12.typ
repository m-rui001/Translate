#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(12, "MPI 共享内存", "MPI shared memory")

有些程序员以为 MPI 在共享内存上效率不高，因为所有操作看起来都像通过网络调用完成。这是不正确的：许多 MPI 实现都有检测并利用共享内存的优化，于是数据是复制的，而不是经过通信层。（反过来，OpenMP 这类共享内存编程系统实际上也可能有与线程处理相关低效。）因此在共享内存上使用 MPI 的主要低效之处在于，进程实际上不能共享数据。

单边 MPI 调用（第9章）也可用来模拟共享内存：源进程可以在目标不主动参与的情况下访问目标的数据。但这些调用并不区分真正共享的内存与跨网络的单边访问。

本章看看 MPI 如何与真实共享内存的存在交互（该功能在 MPI 3 标准中加入）。它依赖 `MPI_Win` 窗口概念，但除此之外使用对其他进程内存的直接访问。

== 识别共享内存

MPI 的单边例程对进程采取非常对称的看法：每个进程都可以访问（通信器内）其他每个进程的窗口。当然，实践中性能会因源和目标是否真的在同一共享内存上、还是只能通过网络通信而不同。为此，MPI 让按共享内存域分组进程变得容易：使用 `MPI_Comm_split_type`（第7.4.1节）和类型 `MPI_COMM_TYPE_SHARED`。

按共享内存划分：

```c
// commsplittype.c
MPI_Info info;
MPI_Comm_split_type
  (MPI_COMM_WORLD,
   MPI_COMM_TYPE_SHARED,
   procno,info,&sharedcomm);
MPI_Comm_size
  (sharedcomm,&new_nprocs);
MPI_Comm_rank
  (sharedcomm,&new_procno);
```
```text
make[3]: `commsplittype' is up to date.
TACC:  Starting up job 4356245
TACC:  Starting parallel tasks...
There are 10 ranks total
[0] is processor 0 in a shared group of 5, running on c209-010.frontera.tacc.utexas.edu
[5] is processor 0 in a shared group of 5, running on c209-011.frontera.tacc.utexas.edu
TACC:  Shutdown complete. Exiting.
```

#exercise-box("12.1", [
编写一个程序，使用 `MPI_Comm_split_type` 分析一次运行：
+ 有多少个节点；
+ 每个节点上有多少个进程。
如果在非均匀分布上运行，例如 3 个节点上 10 个进程，你找到什么分布？
```text
Nodes: 3; processes: 10
TACC:  Starting up job 4210429
TACC:  Starting parallel tasks...
There are 3 nodes
Node sizes: 4 3 3
TACC:  Shutdown complete. Exiting.
```
])

#notebox("MPL", [按共享内存划分], [
类似普通通信器划分：`communicator::split_shared`。
```cpp
// commsplittype.cxx
mpl::communicator shared_comm
  ( mpl::communicator::split_shared_memory, world_comm );
int
  onnode_procno = shared_comm.rank(),
  onnode_nprocs = shared_comm.size();
```
但注意：目前共享内存不可用，因为窗口（还）没有实现。
])

== 窗口的共享内存

位于同一物理共享内存上的进程应当能通过复制移动数据，而不是通过 MPI 发送/接收调用——后者在底层当然也会做复制。为了进行这种用户级复制：

+ 需要用 `MPI_Win_allocate_shared` 创建共享内存区域。这创建具有*统一内存模型*的窗口（第9.5.1节）；
+ 需要获取指向某个进程区域在该共享空间中位置的指针；这用 `MPI_Win_shared_query` 完成。

#remark-box([
截至 MPI 4.1，`MPI_Win_shared_query` 可用于来自 `MPI_Win_allocate` 和 `MPI_Win_create` 的内存，只要它确实是共享内存上的窗口。只有 `MPI_Win_allocate_shared` 保证产生这样的共享内存。
])

=== 指向共享窗口的指针

第一步是在一个节点上的进程间创建窗口（第9.1节中的单边窗口）。使用 `MPI_Win_allocate_shared` 调用大概会把内存放在进程运行所在 socket 附近。

```c
// sharedbulk.c
MPI_Win node_window;
MPI_Aint window_size; double *window_data;
if (onnode_procid==0)
  window_size = sizeof(double);
else window_size = 0;
MPI_Win_allocate_shared
  ( window_size,sizeof(double),MPI_INFO_NULL,
    nodecomm,
    &window_data,&node_window);
```

`MPI_Win_allocate_shared` 分配的内存在各进程间是连续的。这使地址计算成为可能。然而，如果集群节点具有 NUMA 结构，例如两个 socket 各自直接连接内存，这会使某些进程延迟增加。为防止这点，可以在 `MPI_Info` 对象中把键 `alloc_shared_noncontig` 设为 `true`。

#notebox("MPI-4", [窗口内存对齐], [
在连续情形下，`mpi_minimum_memory_alignment` info 参数（第9.1.1节）只适用于第一个进程上的内存；在非连续情形下适用于所有进程。
])

```c
// numa.c
MPI_Info window_info;
MPI_Info_create(&window_info);
  MPI_Info_set(window_info,"alloc_shared_noncontig","true");
MPI_Win_allocate_shared( window_size,sizeof(double),window_info,
                         nodecomm,
                         &window_data,&node_window);
MPI_Info_free(&window_info);
```

来探索这一点。我们创建一个共享窗口，每个进程恰好存储一个 double，即 8 字节。以下代码片段查询窗口位置，并打印到进程 0 窗口的字节距离。

```c
for (int p=1; p<onnode_nprocs; p++) {
  MPI_Aint window_sizep; int windowp_unit; double *winp_addr;
  MPI_Win_shared_query( node_window,p,
                        &window_sizep,&windowp_unit, &winp_addr );
  distp = (size_t)winp_addr-(size_t)win0_addr;
  if (procno==0)
    printf("Distance %d to zero: %ld\n",p,(long)distp);
```

在默认策略下，这些窗口是连续的，所以距离是 8 字节的倍数。非连续分配则不是这样：

```text
Distance 1 to zero: 8
Distance 2 to zero: 16
Distance 3 to zero: 24
Distance 4 to zero: 32
Distance 5 to zero: 40
Distance 6 to zero: 48
Distance 7 to zero: 56
Distance 8 to zero: 64
Distance 9 to zero: 72
```
```text
Distance 1 to zero: 4096
Distance 2 to zero: 8192
Distance 3 to zero: 12288
Distance 4 to zero: 16384
Distance 5 to zero: 20480
Distance 6 to zero: 24576
Distance 7 to zero: 28672
Distance 8 to zero: 32768
Distance 9 to zero: 36864
```

这里的解释是每个窗口放在自己的小页上，在该特定系统上页大小为 4K。

#remark-box([
C 中的取地址运算符 `&` 不是物理地址，而是虚拟地址。页在物理内存中放置位置的转换由页表决定。
])

=== 查询共享结构

虽然上面创建的窗口是共享的，但这不意味着它连续。因此需要获取你要与其通信的每个进程区域的指针：`MPI_Win_shared_query`。

```c
MPI_Aint window_size0; int window_unit; double *win0_addr;
MPI_Win_shared_query
  ( node_window,0,
    &window_size0,&window_unit, &win0_addr );
```

=== 热传导方程示例

作为例子，考虑一维热传导方程。在每个进程上创建一个包含三个点的本地区域：

```c
// sharedshared.c
MPI_Win_allocate_shared(3,sizeof(int),info,sharedcomm,&shared_baseptr,&shared_window);
```

=== 共享批量数据

在光线追踪等应用中，有一个只读的大型数据对象（场景中要渲染的物体），所有进程都需要它。传统 MPI 中它需要在每个进程上冗余存储，导致大量内存需求。用 MPI 共享内存，可以每个节点只存一次数据对象。像上面那样用 `MPI_Comm_split_type` 找到每个 NUMA 域的通信器，把对象存在该节点通信器的进程零上。

#exercise-box("12.2", [
让“共享”数据起源于 `MPI_COMM_WORLD` 中的进程零。然后：
- 为每个共享内存域创建一个通信器；
- 为每个节点上编号为零的所有进程创建一个通信器；
- 把共享数据广播到每个节点上的零号进程。
（本练习骨架代码见 `shareddata`。）
])
