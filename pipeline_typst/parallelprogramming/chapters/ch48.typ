#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(48, "热身练习", "Warmup exercises")

从一些简单练习开始。

== Hello world

背景见第2.3节。

首先需要确保并行作业环境可用。示例程序 `helloworld.c` 做：

```text
// helloworld.c
MPI_Init(&argc,&argv);
MPI_Comm_size(MPI_COMM_WORLD,&ntids);
MPI_Comm_rank(MPI_COMM_WORLD,&mytid);
printf("Hello, this is processor %d out of %d\n",mytid,ntids);
MPI_Finalize();
```

编译并并行运行。确保处理器*不*都说是 `processor 0 out of 1`！

== Trace 输出

我们想生成并行运行的 trace 文件，使用俄勒冈大学的 TAU 工具。（文档：http://www.cs.uoregon.edu/Research/tau/docs.php。）步骤如下：

- 加载两个模块：
```text
module load tau
module load jdk64
```
- 用 `make yourprog` 重新编译程序。会看到更多输出：那是 TAU 预处理器。
- 运行程序，把环境变量 `TAU_TRACE` 和 `TAU_PROFILE` 设为 1，把 `TRACEDIR` 和 `PROFILEDIR` 设为期望输出位置。大捷径：批处理作业执行
```text
make submit EXECUTABLE=yourprog
```
或交互式并行运行执行
```text
make idevrun EXECUTABLE=yourprog
```
这两个会替你设置所有变量。看看能否找到输出去了哪里……
- 需要后处理 TAU 输出。执行 `make tau EXECUTABLE=yourprog` 得到 `taulog_yourprog.slog2`，用 `jumpshot` 程序查看。

== 集合操作

能收集统计信息是好主意，所以在做有趣事情前看看 MPI 集合操作；见相应小节。

看 `time_max.cxx`。该程序睡眠随机秒数：

```text
// time_max.cxx
wait = (int) ( 6.*rand() / (double)RAND_MAX );
tstart = MPI_Wtime();
sleep(wait);
tstop = MPI_Wtime();
jitter = tstop-tstart-wait;
```

并测量实际睡眠多久：

```text
if (mytid==0)
  sendbuf = MPI_IN_PLACE;
else sendbuf = (void*)&jitter;
MPI_Reduce(sendbuf,(void*)&jitter,1,MPI_DOUBLE,MPI_MAX,0,comm);
```

代码中该量称为 `jitter`，即系统中随机偏差的术语。

#exercise-box("48.1", [
修改程序，通过改变归约运算符计算平均 jitter。
])
#exercise-box("48.2", [
现在计算标准差 $sigma = sqrt(1/n sum_i (x_i - m)^2)$，其中 $m$ 是上题计算的平均值。
- 解两次：一次用 reduce 后 broadcast，一次用 `Allreduce`。
- 在单节点和多节点上运行，检查 TAU trace。一些 MPI 实现针对共享内存优化，所以单节点 trace 可能不像预期。
- 能从 trace 看出 allreduce 如何实现吗？
])
#exercise-box("48.3", [
最后用 gather 把所有值收集到处理器零并打印。有进程行为与其他非常不同吗？
])

每个练习提交代码、TAU trace，以及对 trace 中所见现象的分析。把代码、图和报告留在仓库中提交。

== 处理器线性阵列

本节编写一个非常简单的操作的若干变体：所有处理器把数据项传递给编号大一的处理器。

- 文件 `linear-serial.c` 中有用阻塞发送和接收调用的实现。
- 改成非阻塞发送和接收；需要 `MPI_Wait` 调用结束。
- 接着用 `MPI_Sendrecv` 得到同步但无死锁实现。
- 最后用两种不同的单边场景。

参考代码 `linear-serial.c` 中每个进程定义两个缓冲区：

```text
// linear-serial.c
int my_number = mytid, other_number=-1.;
```

其中 `other_number` 是存储来自左邻居数据的位置。

为检查程序正确性，在处理器零上有 gather 操作：

```text
int *gather_buffer=NULL;
if (mytid==0) {
  gather_buffer = (int*) malloc(ntids*sizeof(int));
  if (!gather_buffer) MPI_Abort(comm,1);
}
MPI_Gather(&other_number,1,MPI_INT,
           gather_buffer,1,MPI_INT, 0,comm);
if (mytid==0) {
  int i,error=0;
  for (i=0; i<ntids; i++)
    if (gather_buffer[i]!=i-1) {
      printf("Processor %d was incorrect: %d should be %d\n",
             i,gather_buffer[i],i-1);
      error =1;
    }
  if (!error) printf("Success!\n");
  free(gather_buffer);
}
```

=== 用阻塞调用编码

向相邻处理器传数据应是非常并行的操作。但如果用 `MPI_Send` 和 `MPI_Recv` 朴素编码，会得到意外的串行行为，如第4.1.4节解释。

```text
if (mytid<ntids-1)
  MPI_Ssend( /* data: */ &my_number,1,MPI_INT,
             /* to: */ mytid+1, /* tag: */ 0, comm);
if (mytid>0)
  MPI_Recv( /* data: */ &other_number,1,MPI_INT,
            /* from: */ mytid-1, 0, comm, &status);
```

（注意这里使用 `Ssend`；原因见第15.10节。）

#exercise-box("48.4", [
编译运行代码并生成 TAU trace。确认执行是串行的。把 `Ssend` 换成 `Send` 会改变吗？
])

稍微清理代码。

#exercise-box("48.5", [
先用 `MPI_PROC_NULL` 更优雅地重写代码。
])

=== 更好的阻塞解

防止前面练习串行化问题的最简单方式是使用 `MPI_Sendrecv` 调用。该例程承认处理器有接收调用时通常也有发送调用。对发送或接收不匹配的边界情况可用 `MPI_PROC_NULL`。

#exercise-box("48.6", [
用 `MPI_Sendrecv` 重写代码。用 TAU trace 确认执行不再串行。
])

注意 `Sendrecv` 调用本身仍是阻塞的，但至少其组成发送接收不再按时间排序。

=== 非阻塞调用

绕过阻塞行为的另一种方式是用 `Isend` 和 `Irecv` 调用，它们不阻塞。当然现在需要保证这些发送接收动作已结束；这里用 `MPI_Waitall`。

#exercise-box("48.7", [
用 `MPI_Isend` 和 `MPI_Irecv` 实现完全并行版本。
])

=== 单边通信

获得非阻塞行为的另一种方式是用单边通信。在 `Put` 或 `Get` 操作期间，执行只在数据从源进程传出或传入时阻塞，不受目标阻塞。同样需要保证传输已结束；这里用 `MPI_Win_fence`。

#exercise-box("48.8", [
写两个版本：一个用 `MPI_Put`，一个用 `MPI_Get`。生成 TAU trace。
])

通过 TAU 可视化研究阻塞行为。

#exercise-box("48.9", [
如果传大量数据且目标处理器忙碌，能看到对源有影响吗？栅栏同步吗？
])
