#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(28, "OpenMP 运行时与细节", "OpenMP runtime and details")

== 运行时函数、环境变量、内部控制变量

OpenMP 有许多设置可以通过*环境变量*设置，也可通过*库例程*查询和设置。这些设置称为*内部控制变量（ICV）*：OpenMP 实现表现得好像有一个内部变量存储该设置。

运行时函数：

- 计数线程和核心：`omp_set_num_threads`、`omp_get_num_threads`、`omp_get_max_threads`、`omp_get_num_procs`；见第17.5节。
- 查询当前线程：`omp_get_thread_num`、`omp_in_parallel`
- `omp_get_cancellation`
- `omp_set_dynamic`
- `omp_get_dynamic`
- `omp_set_nested`
- `omp_get_nested`
- `omp_get_wtime`
- `omp_get_wtick`
- `omp_set_schedule`
- `omp_get_schedule`
- `omp_set_max_active_levels`
- `omp_get_max_active_levels`
- `omp_get_thread_limit`
- `omp_get_level`
- `omp_get_active_level`
- `omp_get_ancestor_thread_num`
- `omp_get_team_size`

OpenMP *环境变量*：

- `OMP_CANCELLATION`：设置是否激活取消；见第18.3节。可用 `omp_get_cancellation` 查询，但没有例程设置。
- `OMP_DISPLAY_ENV`：显示 OpenMP 版本（第28.7节）和环境变量。
- `OMP_DEFAULT_DEVICE`：设置 target 区域使用的设备；见第27章。
- `OMP_DYNAMIC`：动态调整线程。分别用 `omp_set_dynamic` 和 `omp_get_dynamic` 设置和查询。
- `OMP_MAX_ACTIVE_LEVELS`：设置嵌套并行区域最大数；第18.2节。用 `omp_set_max_active_levels` 和 `omp_get_max_active_levels` 访问。
- `OMP_NESTED`：嵌套并行区域使用。用 `omp_set_nested` 和 `omp_get_nested` 访问。已弃用：改用“活动层数”。
- `OMP_MAX_TASK_PRIORITY`：设置最大任务优先级；第24.6.2节。
- `OMP_NUM_THREADS`：指定使用的线程数。
- `OMP_PROC_BIND`：线程是否可在 CPU 间移动；第25.1节。
- `OMP_PLACES`：指定线程应放在哪些 CPU 上；第25.1节。
- `OMP_STACKSIZE`：设置默认线程栈大小；第22.2节。
- `OMP_SCHEDULE`：线程如何调度；第19.3节。
- `OMP_THREAD_LIMIT`：设置最大线程数；见第27.5节。
- `OMP_WAIT_POLICY`：等待线程如何处理；ICV 为 `wait-policy-var`。值：`ACTIVE` 让线程自旋，`PASSIVE` 在等待时可能让出处理器。没有运行时函数设置。

有 4 个 ICV 表现为每个线程有自己的副本。除非另有说明，默认值由实现定义。

- 可以动态调整并行区域的线程数。变量 `OMP_DYNAMIC`；例程 `omp_set_dynamic`、`omp_get_dynamic`。
- 如果代码包含嵌套并行区域，内层区域可以创建新线程组，或由遇到它的单个线程执行。变量 `OMP_NESTED`；例程 `omp_set_nested`、`omp_get_nested`。允许值 `TRUE` 和 `FALSE`；默认 false。
- 可以控制遇到的并行区域使用的线程数。变量 `OMP_NUM_THREADS`；例程 `omp_set_num_threads`、`omp_get_max_threads`。
- 可以设置并行循环调度。变量 `OMP_SCHEDULE`；例程 `omp_set_schedule`、`omp_get_schedule`。

不明显的语法：

```text
export OMP_SCHEDULE="static,100"
```

其他设置：

- `omp_get_num_threads`：查询代码当前位置活动线程数；可以低于 `omp_set_num_threads` 设置的值。要得到有意义答案，应在并行区域中调用。
- `omp_get_thread_num`
- `omp_in_parallel`：测试是否在并行区域中。
- `omp_get_num_procs`：查询可用物理核心数。

其他环境变量：

- `OMP_STACKSIZE` 控制每个线程栈分配的空间。它用于私有变量（第22.2节）或归约（第20.2.2节）。
- `OMP_WAIT_POLICY` 决定等待线程的行为，例如等待临界区：
  - `ACTIVE` 让线程进入自旋锁，主动检查能否继续；
  - `PASSIVE` 让线程睡眠直到 OS 唤醒。
  `active` 策略在线程等待时使用 CPU；另一方面，等待后激活是瞬时的。`passive` 策略等待时不使用 CPU，但重新激活代价高。因此 passive 只在等待时间（相对）长时有意义。
- `OMP_PROC_BIND` 取值 `TRUE` 和 `FALSE`，可把线程绑定到处理器。一方面可以最小化数据移动；另一方面可能增加负载不均衡。

== 计时

OpenMP 有墙钟计时例程 `omp_get_wtime`：

```c
double omp_get_wtime(void);
```

起点是任意的，每次运行不同；但在一次运行中所有线程相同。该计时器的分辨率由 `omp_get_wtick` 给出。

#exercise-box("28.1", [
用计时例程演示多线程带来的加速比。
- 写一个耗时可测量的代码段，即耗时应是 tick 时间的倍数。
- 写并行循环并测量加速比。例如可以这样做：
```c
for (int use_threads=1; use_threads<=nthreads; use_threads++) {
#pragma omp parallel for num_threads(use_threads)
    for (int i=0; i<nthreads; i++) {
        .....
    }
    if (use_threads==1)
      time1 = tend-tstart;
    else // compute speedup
```
- 为防止编译器优化掉循环，让循环体计算结果并用归约保留这些结果。
])

== 线程安全

用 OpenMP 相对容易把现有代码通过引入并行节变成并行。如果小心声明合适的共享和私有变量，可能运行良好。然而代码可能包含有竞态条件的库例程调用；这样的代码称为非*线程安全*。

例如例程：

```c
static int isave;
int next_one() {
 int i = isave;
 isave += 1;
 return i;
}

...
for ( .... ) {
  int ivalue = next_one();
}
```

有明确的竞态条件，因为循环迭代可能得到不同的 `next_one` 值（本应如此），也可能不。可以通过对 `next_one` 调用使用 `critical` pragma 解决；另一个方案是对 `isave` 使用 `threadprivate` 声明。例如若 `next_one` 实现随机数生成器，后者是正确的解决方案。

== 性能与调优

OpenMP 代码性能可能受以下影响。

- *Amdahl 效应*：代码需要足够多的并行部分。顺序部分可以通过让每个线程冗余执行来加速，因为这样数据保持本地。
- *动态性*：创建线程组需要时间。实践中线程组不会为每个并行区域创建和删除，但创建不同大小的线程组或递归线程创建可能引入开销。
- *负载不均衡*：即使程序并行，也需要担心负载均衡。对并行循环可以把 `schedule` 子句设为 `dynamic`，它均衡工作，但可能增加通信。
- *通信*：缓存一致性导致通信。线程应尽可能引用自己的数据。
  - 线程很可能从其他线程数据读取，这基本不可避免。
  - 应避免线程写入彼此数据：可能需要同步并引起一致性流量。
  - 如果线程可以迁移，原来本地的数据迁移后不再本地。
  - 从一个 socket 读取在另一个 socket 分配的数据效率低；见第25.2节。
- *亲和性*：数据和执行线程都能在某种程度上绑定到特定位置。使用本地数据比远程数据高效，所以希望使用本地数据并最小化数据或执行移动。
  - 见上面导致通信的现象。
  - 第25.1.1节描述如何指定线程绑定到 place。可能有亲和性效果。例如 Shift OpenMP 线程在硬件线程间迁移时缓存数据仍本地。让 OpenMP 线程完全自由迁移对负载均衡有利，但只有在数据亲和性较不重要时才这样做。
  - 静态循环调度更可能使用与执行位置有亲和性的数据，但负载均衡较差。另一方面 `nowait` 子句可缓解静态循环调度的一些问题。
- *绑定*：可以选择把 OpenMP 线程放得靠近或分散。靠近在共享大量数据时有意义；分散可增加带宽（见第25.1.2节例子）。
- *同步*：栅栏是一种同步。它们本身开销大，并暴露负载不均衡。隐式栅栏出现在工作共享构造末尾；可用 `nowait` 移除。临界区意味着并行性损失，而且由于通过操作系统函数实现也很慢，通常花费许多千周期。只有在并行工作远大于其开销时才应使用临界区。

== 加速器

OpenMP 4.0 支持把工作卸载到*加速器*或*协处理器*：

```c
#pragma omp target [clauses]
```

子句如：

- `data`：放置数据；
- `update`：使主机和设备间数据一致。

== 工具接口

OpenMP 5.0 定义了工具接口。这意味着可以定义由 OpenMP 运行时调用的例程。例如下面定义回调，在 OpenMP 初始化和结束时求值，从而把运行时提供给应用。

```c
int ompt_initialize(ompt_function_lookup_t lookup, int initial_device_num,
                    ompt_data_t *tool_data) {
  printf("libomp init time: %f\n",
         omp_get_wtime() - *(double *)(tool_data->ptr));
  *(double *)(tool_data->ptr) = omp_get_wtime();
  return 1; // success: activates tool
}

void ompt_finalize(ompt_data_t *tool_data) {
  printf("application runtime: %f\n",
         omp_get_wtime() - *(double *)(tool_data->ptr));
}

ompt_start_tool_result_t *ompt_start_tool(unsigned int omp_version,
                                          const char *runtime_version) {
  static double time = 0; // static defintion needs constant assigment
  time = omp_get_wtime();
  static ompt_start_tool_result_t ompt_start_tool_result = {
      &ompt_initialize, &ompt_finalize, {.ptr = &time}};
  return &ompt_start_tool_result; // success: registers tool
}
```

（示例承蒙 https://git.rwth-aachen.de/OpenMPTools/OMPT-Examples。）

== OpenMP 标准

下面是 OpenMP 版本值（由 `_OPENMP` 宏给出）与*标准版本*的对应：

- OpenMP 3.1：proc bind 环境变量；任务扩展。
- OpenMP 4.0：procbind 子句、places 环境变量；simd 指令；GPU 设备指令；taskgroup；任务上的 depend 子句；cancel；用户自定义归约。
- `201511`：OpenMP 4.5，现有构造的大量扩展。
- `201611`：技术报告 4：关于 OpenMP 5.0 的信息，但尚未强制。
- `201811`：OpenMP 5.0：更好支持 C11、C++11/14/18、Fortran 2008；非矩形循环嵌套；`scan` 扩展为包含/排他版本；任务和 taskloop 上的归约；内存空间。
- `202011`：OpenMP 5.1。
- `202111`：OpenMP 5.2。

```c
// version.c
int standard = _OPENMP;
printf("Supported OpenMP standard: %d\n",standard);
switch (standard) {
case  201511: printf("4.5\n");
  break;
case 201611: printf("Technical report 4: information about 5.0 but not yet mandated.\n");
  break;
case 201811: printf("5.0\n");
  break;
case 202011:
  printf("5.1\n");
  break;
case 202111: printf("5.2\n");
  break;
default:
  printf("Unrecognized version\n");
  break;
}
```

`openmp.org` 网站维护哪些编译器支持哪些标准的记录：https://www.openmp.org/resources/openmp-compilers-tools/。

== 内存模型

=== Dekker 算法

弱内存模型的经典说明是 Dekker 算法。在 OpenMP 中如下建模：

```c
// weak1.c
int a=0,b=0,r1,r2;
#pragma omp parallel sections shared(a, b, r1, r2)
{
#pragma omp section
  {
	a = 1;
	r1 = b;
	tasks++;
  }
#pragma omp section
  {
	b = 1;
	r2 = a;
	tasks++;
  }
}
```

在对并行执行的任何合理解释下，`r1,r2` 的可能值是 $(1,1)$、$(0,1)$ 或 $(1,0)$。这称为顺序一致性：并行结果与一个交错并行计算且尊重局部语句顺序的顺序执行一致。

然而运行它，会得到少量 $r_1=r_2=0$ 的情况。有两个可能解释：

+ 编译器可以交换第一和第二条语句，因为没有依赖；
+ 线程可以持有变量的局部副本，与内存中的值不一致。

通过刷新 `a,b` 修复：

```c
// weak2.c
int a=0,b=0,r1,r2;
#pragma omp parallel sections shared(a, b, r1, r2)
{
#pragma omp section
  {
	a = 1;
#pragma omp flush (a,b)
	r1 = b;
	tasks++;
  }
#pragma omp section
  {
	b = 1;
#pragma omp flush (a,b)
	r2 = a;
	tasks++;
  }
}
```
