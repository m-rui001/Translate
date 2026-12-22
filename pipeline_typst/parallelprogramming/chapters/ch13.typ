#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(13, "MPI 与线程", "MPI and threading")

虽然 MPI 标准本身没有提到线程（进程是计算的主要单位），但允许使用线程。下面讨论为此存在哪些规定。

在线程以及其他共享内存模型与 MPI 结合使用时，当然会带来如何处理竞态条件的问题。下面的代码例子有一个与 MPI 相关的*数据竞争*：

```c
#pragma omp sections
#pragma omp section
  MPI_Send( x, /* to process 2 */ )
#pragma omp section
  MPI_Recv( x, /* from process 3 */ )
```

这里 MPI 标准把负担放在用户身上：这段代码不合法，行为未定义。

== MPI 对线程的支持

在混合执行中，主要问题是是否允许所有线程进行 MPI 调用。要确定这点，用 `MPI_Init_thread` 替代 `MPI_Init` 调用。这里的 `required` 和 `provided` 参数可取以下（单调递增）值：

- `MPI_THREAD_SINGLE`：只执行一个线程。
- `MPI_THREAD_FUNNELED`：程序可以使用多个线程，但只有主线程进行 MPI 调用。主线程通常是 `master` 指令选中的线程，但技术上它是执行 `MPI_Init_thread` 的那个线程。如果在并行区域中调用该例程，主线程可能与 master 不同。
- `MPI_THREAD_SERIALIZED`：程序可以使用多个线程，所有线程都可以进行 MPI 调用，但不会同时有多个线程进行 MPI 调用。
- `MPI_THREAD_MULTIPLE`：多个线程可以无限制地发出 MPI 调用。

初始化调用之后，可以用 `MPI_Query_thread` 查询支持级别。

如果有多于一个线程执行通信，可以用 `MPI_Is_thread_main` 确定某个线程是否是主线程。

#notebox("Python", [线程级别], [
线程级别可以通过 `mpi4py.rc` 对象设置（第2.2.2节）：
```c
mpi4py.rc.threads # default True
mpi4py.rc.thread_level # default "multiple"
```
可用级别有 `multiple`、`serialized`、`funneled`、`single`。
])

#notebox("MPL", [线程支持], [
MPL 总是调用 `MPI_Init_thread`，请求最高级别 `MPI_THREAD_MULTIPLE`。
```c
enum mpl::threading_modes {
  mpl::threading_modes::single = MPI_THREAD_SINGLE,
  mpl::threading_modes::funneled = MPI_THREAD_FUNNELED,
  mpl::threading_modes::serialized = MPI_THREAD_SERIALIZED,
  mpl::threading_modes::multiple = MPI_THREAD_MULTIPLE
};
threading_modes mpl::environment::threading_mode ();
bool mpl::environment::is_thread_main ();
```
])

MPI 的 mvapich 实现确实有必需的线程支持，但需要设置环境变量：

```text
export MV2_ENABLE_AFFINITY=0
```

另一个解决方案是这样运行代码：

```text
  ibrun tacc_affinity <my_multithreaded_mpi_executable
```

Intel MPI 使用环境变量开启线程支持：

```text
I_MPI_LIBRARY_KIND=<value>
where
release : multi-threaded with global lock
release_mt : multi-threaded with per-object lock for thread-split
```

其中 `release` 表示带全局锁的多线程，`release_mt` 表示带每对象锁的多线程，用于线程拆分。

`mpiexec` 程序通常传播环境变量，所以调用 `mpiexec` 时 `OMP_NUM_THREADS` 的值会被每个 MPI 进程看到。

- 可以在线程中使用阻塞发送，让线程阻塞。这消除了轮询的需要。
- 不能发送到线程号：使用 MPI 消息标签发送给特定线程。

#exercise-box("13.1", [
考虑二维热传导方程，探索 MPI/OpenMP 并行性的混合：
- 给每个节点一个完全多线程的 MPI 进程。
- 给每个核心一个 MPI 进程，不使用多线程。
理论上讨论为什么前者能带来更高性能。把两种方案作为一般混合情形的特例实现，并运行测试寻找最优混合。
])

```c
// thread.c
MPI_Init_thread(&argc,&argv,MPI_THREAD_MULTIPLE,&threading);
comm = MPI_COMM_WORLD;
MPI_Comm_rank(comm,&procno);
MPI_Comm_size(comm,&nprocs);

if (procno==0) {
  switch (threading) {
  case MPI_THREAD_MULTIPLE : printf("Glorious multithreaded MPI\n"); break;
  case MPI_THREAD_SERIALIZED : printf("No simultaneous MPI from threads\n"); break;
  case MPI_THREAD_FUNNELED : printf("MPI from main thread\n"); break;
  case MPI_THREAD_SINGLE : printf("no threading supported\n"); break;
  }
}
MPI_Finalize();
```
