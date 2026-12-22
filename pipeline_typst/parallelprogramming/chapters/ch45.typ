#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(45, "混合 MPI/OpenMP", "Hybrid MPI/OpenMP")

到目前为止，你学会了用 MPI 做分布式内存、用 OpenMP 做共享内存并行编程。然而分布式内存体系结构实际上有共享内存分量，因为每个集群节点通常是多核设计。因此可以用 MPI 做节点间、OpenMP 做节点内并行来编程集群。

现在需要找到进程与线程的正确平衡，因为两者都能让核心完全忙碌。更复杂的是，节点可能有多个 socket 及对应 NUMA 域。

#figbox("45.1", image("../figures/img/mpi-omp-hybrid.png", width: 78%), [多核集群上 MPI/OpenMP 使用的三种模式])

图45.1说明三种模式：纯 MPI 无多线程；每节点一个 MPI 进程且完全多线程；每节点两个 MPI 进程（每 socket 一个），每个 socket 上多线程。

== 并发

混合多进程/多线程计算中，每个 MPI 进程的顺序语义不再成立。例如单发送者和单接收者之间的消息*不超车*性质，在消息来自不同线程时不再成立。

```c
// anytag.c
#pragma omp parallel sections
    {
#pragma omp section
    MPI_Isend
      ( &x,1,MPI_DOUBLE,
	receiver,xtag,comm,requests+0);
#pragma omp section
    MPI_Isend
      ( &y,1,MPI_DOUBLE,
	receiver,ytag,comm,requests+1);
    }
    MPI_Waitall(2,requests,MPI_STATUSES_IGNORE);
```
```c
#pragma omp section
    MPI_Irecv
      ( &xy1,1,MPI_DOUBLE,
	sender, MPI_ANY_TAG, comm, requests+0);
#pragma omp section
    MPI_Irecv
      ( &xy2,1,MPI_DOUBLE,
	sender, MPI_ANY_TAG, comm, requests+1);
    }
    MPI_Waitall(2,requests,statuses);
```

来自同时线程的消息称为*并发*的：它们之间没有时间或因果关系。

== 亲和性

前面章节大多把所有 MPI 节点或 OpenMP 线程看成平坦池。但高性能需要考虑亲和性：哪个进程或线程放在哪里，以及它们能多高效交互。

#figbox("45.2", image("../figures/img/ranger-numa.png", width: 78%), [Ranger 节点的 NUMA 结构])

以下是亲和性成为问题的一些情况：

- 纯 MPI 模式下，同一节点上的进程通常通信更快。由于进程通常顺序放置，进程 $p$ 主要与 $p+1$ 交互的方案会高效，而大跳跃通信则较差。
- 如果集群网络有结构（处理器网格而非胖树），进程放置会影响程序效率。MPI 试图用图拓扑解决；第11.2节。
- 即使单节点也可能有不对称。图45.2说明已停产的 Ranger 超级计算机四个 socket 的结构：两个核心没有直接连接。这种不对称影响该节点上的 MPI 进程和线程。
- 多 socket 设计的另一个问题：每个 socket 连接自己的内存。虽然每个 socket 可寻址节点上所有内存，访问本地内存更快。这种不对称在 first-touch 现象中很明显；第25.2节。
- 如果节点 MPI 进程数少于核心数，需要控制其放置。操作系统也可能迁移进程，损害数据局部性。为此 `numactl`（TACC 上 `tacc_affinity`）等工具可把线程或进程固定在特定核心。
- 带超线程或硬件线程的处理器引入又一层线程放置问题。

== 硬件长什么样？

要优化亲和性，首先应了解硬件。工具 `hwloc` 有价值 [11]（https://www.open-mpi.org/projects/hwloc/）。

#figbox("45.3", image("../figures/img/stampede-compute.png", width: 78%), [Stampede 计算节点结构])

#figbox("45.4", image("../figures/img/stampede-largemem.png", width: 78%), [Stampede 大内存四 socket 计算节点结构])

#figbox("45.5", image("../figures/img/ls5.png", width: 78%), [Lonestar5 计算节点结构])

图45.3描绘 Stampede 计算节点（双 socket Intel Sandybridge 设计）；图45.4为 Stampede 大内存节点（四 socket 设计）；图45.5为 Lonestar5 计算节点（双 socket、12 核 Intel Haswell，每个有两个硬件线程）。

== 亲和性控制

OpenMP 亲和性控制见第25章。

== 讨论

纯 MPI 策略与混合策略的性能影响很微妙。

- 首先没有明显加速：在负载均衡的 MPI 应用中所有核心一直忙碌，所以使用线程不会立即改善。
- MPI 和 OpenMP 都受 Amdahl 定律支配；混合计算有该定律的新版本，涉及是 MPI 并行但不是 OpenMP 并行的代码量。
- MPI 进程不同步运行，因此负载或处理器行为的小变化可被容忍。OpenMP 构造中频繁的栅栏使混合代码同步更紧，负载均衡更关键。
- 另一方面，OpenMP 代码中很容易把工作分成比线程更多的任务，所以统计上会自动实现一定负载均衡。
- 每个 MPI 进程有自己的缓冲区，所以混合使用缓冲区开销更小。

#exercise-box("45.1", [
复习相应小节中一维与二维矩阵分解的可扩展性论证。对 MPI 进程做一维分解（例如行），对 OpenMP 线程分解其他方向（列），能得到可扩展性能吗？
])

另一个要考虑的性能论点涉及消息流量。如果让所有线程进行 MPI 调用（第13.1节），差别不大。但一种流行的混合计算策略是把 MPI 调用排除在 OpenMP 区域外，实际上由主线程执行。这样只有节点间的 MPI 消息，而不是核心间。这减少消息流量，但难以量化。消息数大约减少每节点核心数倍，所以平均消息大小较小时这是优势。另一方面，只有在消息内容有重叠时发送数据量才减少。

把 MPI 流量限制到主线程还意味着节点内通信不需要缓冲区空间。

== 进程、核心与亲和性

OpenMP 中线程纯粹是软件构造，可以创建任意多。可用核心的硬件限制可用 `omp_get_num_procs` 查询（第17.5节）。在混合语境中如何工作？`proc` 计数返回总核心数，还是 MPI 调度器把它限制为每个 MPI 进程独占的数量？

下面代码片段探索：

```c
// procthread.c
int ncores;
#pragma omp parallel
#pragma omp master
ncores = omp_get_num_procs();

int totalcores;
MPI_Reduce(&ncores,&totalcores,1,MPI_INT,MPI_SUM,0,comm);
if (procid==0) {
  printf("Omp procs on this process: %d\n",ncores);
  printf("Omp procs total: %d\n",totalcores);
}
```

用 Intel MPI（19 版）运行得到：

```text
---- nprocs: 14
Omp procs on this process: 4
Omp procs total: 56
---- nprocs: 15
Omp procs on this process: 3
Omp procs total: 45
---- nprocs: 16
Omp procs on this process: 3
Omp procs total: 48
```

可见：

- 每个进程得到相同数量的核心；
- 有些核心将不被使用。

虽然 OpenMP `proc` 计数使 MPI 进程不会超订核心，但进程和线程的实际放置并未在这里表达。这种分配称为亲和性，由 MPI/OpenMP 运行时决定。通常可通过环境变量控制，但人们希望默认分配合理。

#figbox("45.6", image("../figures/img/knl-affinity.png", width: 78%), [Intel Knights Landing 上的进程和线程放置])

图45.6说明 Intel Knights Landing 的情况：

- 在 68 核上放 4 个 MPI 进程，每进程 17 核。
- 每个进程得到连续核心集。
- 但核心按两个一组分 tile，所以进程 1 和 3 从 tile 中间开始。
- 因此该进程的线程零绑定到第二个核心。

== 实用规定

假设使用 100 个集群节点，每个 16 核。可以启动 1600 个 MPI 进程（每核一个），也可启动 100 个进程并给每个 16 个 OpenMP 线程。

在 slurm 脚本中，第一种场景指定 `-N 100 -n 1600`，第二种为：

```text
#$ SBATCH -N 100
#$ SBATCH -n 100

export OMP_NUM_THREADS=16
```

还有介于两者之间的第三种有意义选择。集群节点通常有多个 socket，所以可以在每个 socket 上放一个 MPI 进程，并使用等于每 socket 核心数的线程。

脚本为：

```text
#$ SBATCH -N 100
#$ SBATCH -n 200

export OMP_NUM_THREADS=8
ibrun tacc_affinity yourprogram
```

`tacc_affinity` 脚本取消以下变量：

```text
export MV2_USE_AFFINITY=0
export MV2_ENABLE_AFFINITY=0
export VIADEV_USE_AFFINITY=0
export VIADEV_ENABLE_AFFINITY=0
```

如果不用 `tacc_affinity`，可能想手工做，否则 mvapich2 会使用自己的亲和性规则。
