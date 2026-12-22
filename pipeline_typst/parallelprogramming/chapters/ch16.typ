#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(16, "MPI 示例与性能", "MPI examples and performance")

== 带宽与半带宽

带宽是衡量每秒能通过连接多少字节的量。这个定义看似简单，却有许多脚注。

- 所用消息大小很重要，因为仅仅启动消息就有延迟成本。给出的带宽数值通常是渐近值，实践中很难达到。
- 如果一对进程之间达到某个带宽，那么两对进程同时发送时也能达到同样的数值吗？
- 带宽是否取决于选择的测量进程？
- 以及这些考虑的组合。

一个有用的度量是：当所有进程要么发送要么接收时，可实现什么带宽。更进一步，我们问对通信对而言最不利的选择是什么：

二分带宽定义为：在所有把进程分成发送半组和接收半组的可能选择中，总带宽的最小值。

另见相应小节。

#figbox("16.1", image("../figures/img/hbwprocs-intra.png", width: 78%), [带宽的节点内与节点间方案])

图16.1说明了让所有进程成对通信的“节点内”（左）和“节点间”（右）方案。节点内通信时消息不依赖网络，因此预期测得高带宽。节点间通信时所有消息经过网络，预期测得较低数值。

不过还有更多问题要探讨，现在继续。

首先需要找到进程对。连续配对：

```cpp
// halfbandwidth.cxx
int sender = procid - procid%2, receiver = sender+1;
```

相距 $P/2$ 的配对：

```cpp
int sender = procid<halfprocs ? procid : procid-halfprocs,
  receiver = sender + halfprocs;
```

#figbox("16.2", table(columns: 2, [每节点核心数], [毫秒], [14], [19.4], [20], [20.3], [28], [20.7], [56], [25.5]), [时间随核心数的变化（数据：每节点核心数 / 毫秒）])

半带宽按发送的总字节数除以总时间测量。两个数都在把每笔交易重复 100 次的循环外测量。

```cpp
auto duration = myclock::now()-start_time;
auto microsec_duration = std::chrono::duration_cast<std::chrono::microseconds>(duration);
int total_ping_count;
MPI_Allreduce(&pingcount,&total_ping_count,1,MPI_INT,MPI_SUM,comm);
long bytes = buffersize * sizeof(double) * total_ping_count;
float fsec = microsec_duration.count() * 1.e-6,
  halfbandwidth = bytes / fsec;
```

在图16.2左图中，$P/2$ 个同时 ping-pong 的时间保持相当恒定。这反映在节点内 ping-pong 操作是数据复制，可同时进行。因此时间与正在移动数据的核心数无关。例外是最后的数据点：所有核心都活动时，我们占用了超过节点可用带宽的量。

在右图中，每个 ping-pong 都是跨节点的，经过网络。这里我们看到运行时间随 ping-pong 数量线性增长，甚至略差。这反映了网络传输是顺序进行的。（实际上，只要满足 MPI 消息语义，消息可以分成数据包，这不改变我们的论证。）

#figbox("16.3", table(columns: 2, [缓冲区大小], [Gbyte/sec], [1000], [42], [3000], [130], [10000], [240], [30000], [350], [1000000], [145], [3000000], [146]), [带宽随缓冲区大小的变化（数据：缓冲区大小 / Gbyte/sec）])

接下来探讨缓冲区大小对性能的影响。图16.3右图显示节点间带宽几乎与缓冲区大小无关。这意味着即使最小缓冲区也足以克服任何 MPI 启动成本。

另一方面，左图显示更复杂的模式。最初带宽增加，可能反映了 MPI 启动成本重要性下降。然而对最后的数据点，性能再次下降。这是因为数据大小超出了缓存大小，我们受内存带宽而非缓存带宽支配。
