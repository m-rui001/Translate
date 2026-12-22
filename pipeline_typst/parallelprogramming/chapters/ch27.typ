#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(27, "OpenMP GPU 卸载", "OpenMP GPU offloading")

本章解释把工作卸载到图形处理单元（GPU）的机制，它引入于 OpenMP 4.0。

处理器内存与所连接 GPU 的内存不是*一致的*：它们是分离的内存空间，写入一个不会自动反映在另一个中。

== 准备

卸载的 OpenMP 代码需要一些额外步骤。编译：

```c
nvcc -fopenmp -mp=gpu program.c
```

运行：

```c
OMP_TARGET_OFFLOAD=mandatory ./program
```

#notebox("C++", [设备 I/O], [
不能在设备上使用 `iostream` I/O。依赖老的 `printf`。
])

== 设备

用函数 `omp_is_initial_device` 测试是否在设备上：主机（初始设备）返回 1，GPU（附加设备）返回 0。

函数 `omp_get_num_devices` 返回附加设备的数量。

下面是一个只使用 `target` 子句的简单例子（原书代码片段 `ompdetectgpus` 未能提取，此略）。

== 数据

进入 `target` 构造时 OpenMP 传输（或映射）数据。

```c
#pragma omp target
{
  // do stuff on the GPU
}
```

可以用 `omp_is_initial_device` 测试目标区域是否确实在设备上执行：

```c
#pragma omp target
  if (omp_is_initial_device()) printf("Offloading failed\n");
```

=== 目标与任务

`target` 子句使 OpenMP 创建目标任务。这是运行在主机上、专用于管理卸载区域的任务。

`target` 区域由一个新的初始任务执行。这不同于执行主程序的初始任务。

创建目标任务的任务称为生成任务。

默认情况下，设备上的任务运行时生成任务被阻塞；但添加 `target nowait` 子句使其异步。这需要 `taskwait` 指令同步主机和设备。

== 设备上的数据

- 标量按 `firstprivate` 处理，即复制进去但不复制出来。
- 栈数组为 `tofrom`。
- 堆数组默认不映射。

用目标 map 进行显式映射：

```c
#pragma omp target map(...)
{
  // do stuff on the GPU
}
```

存在以下 map 选项：

- `map(to: x,y,z)`：进入目标区域时从主机复制到设备；
- `map(from: x,y,z)`：退出目标区域时从设备复制到主机；
- `map(tofrom: x,y,z)`：等价于前两者组合；
- `map(alloc: x,y,z)`：在设备上分配数据。

#notebox("Fortran", [map 子句中的数组大小], [
如果编译器能推断数组边界和大小，就不需要在 `map` 子句中指定。
])

数据传输到设备可能很慢，所以在卸载代码段开始时映射数据大概不是好主意。此外，许多情况下数据会在例如时间步进 PDE 求解器的若干次迭代中一直驻留设备。因此可以显式把数据移入和移出设备，使用 `target enter data` 和 `target exit data` 指令。

```c
#pragma omp target enter data map(to: x,y)
#pragma omp target
{
  // do something
}
#pragma omp target enter data map(from: x,y)
```

还有 `target update to`（把数据从主机同步到设备）、`target update from`（从设备同步到主机）。

== 设备上的执行

要在设备上并行执行循环，使用 `teams` 子句：

```c
#pragma omp target teams distribute parallel do
```

在 GPU 等设备上，线程有结构：

- 线程分组为 team，并且只能在 team 内同步；
- team 是 league 中的组，在 `target` 区域内 league 之间不能同步。

组合 `teams distribute` 把迭代空间划分给各 team。默认使用静态调度，但可用 `dist_schedule` 指定不同调度。然而这个组合只把这块空间给每个 team 的主线程。接下来需要 `parallel for` 或 `parallel do` 把该块分散到 team 内的线程。

创建 team 时，用 `thread_limit` 限制每个 team 中的线程数常常有用。也可以用环境变量 `OMP_THREAD_LIMIT` 设置。值可用 `omp_get_thread_limit` 查询。
