#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(4, "MPI 专题：点对点通信", "MPI topic: Point-to-point")

#sec("4.1", "阻塞式点对点操作")

假设有一个数值数组 $x_i: i = 0, dots, N$，你想计算

$ y_i = (x_(i-1) + x_i + x_(i+1))\/3, quad i = 1, dots, N-1. $

如图 2.6 所示，我们为每个处理器分配 $x_i$ 和 $y_i$ 的一段连续子集。令 $i_p$ 表示处理器 $p$ 计算的 $y$ 的第一个下标。（处理器 $p$ 计算的最后一个下标是多少？该处理器总共计算多少个下标？）

我们经常谈论并行计算的“所有者计算”模型：每个处理器“拥有”某些数据项，并计算它们的值。计算中使用的值当然不必是本地数据，这正是通信需求的来源。

#figbox("4.1", image("../figures/img/threepoint-interior.png", width: 78%), [三点平均的并行计算：内部点情形。])

我们来考察处理器 $p$ 如何为它拥有的 $i$ 值计算 $y_i$。假设进程 $p$ 也存储这些相同下标对应的 $x_i$。现在，对许多 $i$ 值，它可以在本地计算

$ y_i = (x_(i-1) + x_i + x_(i+1))\/3 $

（图 4.1）。

不过，处理器 $p$ 计算第一个下标 $i_p$ 处的 $y$ 时存在问题：

$ y_(i_p) = (x_(i_p - 1) + x_(i_p) + x_(i_p + 1))\/3 $

左边的点 $x_(i_p - 1)$ 不在进程 $p$ 上（它存储在 $p-1$ 上），因此进程 $p$ 不能立刻使用它。

#figbox("4.2", image("../figures/img/threepoint-msg.png", width: 78%), [三点平均的并行计算：边界点情形。])

（图 4.2。）处理器 $p$ 尝试计算的最后一个下标也有类似情况：它涉及一个只存在于 $p+1$ 上的值。

可见，处理器之间（技术上称为点对点）需要交换信息。MPI 通过匹配的发送和接收调用来实现这一点：

- 一个进程向某个特定的其他进程发送；
- 另一个进程从该源进程执行特定的接收。

下面详细讨论发送和接收例程。

#subsec("4.1.1", "例子：乒乓")

两个进程之间交换信息的一个简单场景是乒乓：进程 A 向进程 B 发送数据，进程 B 再把数据发回给 A。这不是一个与实际应用特别相关的操作，但常被用作基准测试：乒乓时间的一半就是单条消息的发送时间。（为什么通常无法给单条消息计时？）这里讨论它是为了说明基本思想。

这意味着进程 A 执行

```c
MPI_Send( /* to: */ B ..... );
MPI_Recv( /* from: */ B ... );
```

而进程 B 执行

```c
MPI_Recv( /* from: */ A ... );
MPI_Send( /* to: */ A ..... );
```

由于我们以 SPMD 模式编程，程序看起来像：

```c
if ( /* I am process A */ ) {
  MPI_Send( /* to: */ B ..... );
  MPI_Recv( /* from: */ B ... );
} else if ( /* I am process B */ ) {
  MPI_Recv( /* from: */ A ... );
  MPI_Send( /* to: */ A ..... );
}
```

#remark-box([发送和接收调用的结构体现了 MPI 的对称性：无论目标进程与发送者运行在同一个多核芯片上，还是在机房另一端的计算节点上、需要经过多次网络跳转才能到达，都用同一个发送调用来寻址。当然，任何合格的 MPI 实现都会为发送者和接收者共享同一块内存的情况做优化。这意味着发送/接收对实现为从发送缓冲区到接收缓冲区的复制操作，而不是网络传输。])

#subsec("4.1.2", "发送调用")

阻塞发送命令是 `MPI_Send`。例如：

```c
// sendandrecv.c
double send_data = 1.;
MPI_Send
  ( /* send buffer/count/type: */ &send_data,1,MPI_DOUBLE,
    /* to: */ receiver, /* tag: */ 0,
    /* communicator: */ comm);
```

发送调用包含以下要素。

*缓冲区*

发送缓冲区由“缓冲区/计数/数据类型”三元组描述。讨论见第 3.2.4 节。

*目标*

消息目标是明确指定的进程秩。该秩是 0 到 `MPI_Comm_size` 返回值之间的数。允许进程向自己发送，但这可能导致运行时死锁；见第 4.1.4 节。也可以使用 `MPI_PROC_NULL`：以它为目标不会发送或接收任何消息。

#notebox("MPL", [空进程], [使用 `mpl::proc_null`。])

*标签*

消息可以带有*标签*（tag）。许多应用中，每个发送者一次只向给定接收者发送一条消息。对于同一发送者/接收者之间存在多条同时消息的情况，可以用标签区分它们。

通常使用标签值 0 是安全的。事实上，MPI 的面向对象接口通常把标签作为可选参数，默认值为 0。如果确实要使用标签值，可以用 `MPI_TAG_UB` 查询允许的最大标签值；见第 15.3.2 节。

*通信器*

最后，与绝大多数 MPI 调用一样，有一个通信器参数，为发送事务提供上下文。要使发送和接收操作匹配，它们必须在同一个通信器中。

#notebox("MPL", [缓冲区类型安全], [
  - 标量数据类型通过模板（和参数依赖查找）处理，由编译器推导。
  - 计数 $> 1$ 在 layout 类型中声明。
])

#notebox("MPL", [阻塞发送与接收], [
  在标量形式下，发送和接收调用指定要通信的数据以及源进程和目标进程。MPL 为标签提供默认值，并能推导缓冲区类型。发送标量变成：

  ```cpp
  // sendscalar.cxx
  if (comm_world.rank()==0) {
    double pi=3.14;
    comm_world.send(pi, 1);  // send to rank 1
    cout << "sent: " << pi << '\n';
  } else if (comm_world.rank()==1) {
    double pi=0;
    comm_world.recv(pi, 0);  // receive from rank 0
    cout << "got : " << pi << '\n';
  }
  ```
])

#notebox("MPL", [发送自动数组], [
  MPL 可以发送静态数组而不需要额外的 layout 说明：

  ```cpp
  // sendarray.cxx
  double v[2][2][2];
    comm_world.send(v, 1);  // send to rank 1
    comm_world.recv(v, 0);  // receive from rank 0
  ```
])

#notebox("MPL", [发送数组], [
  发送向量数据使用指针和 layout：

  ```cpp
  // sendbuffer.cxx
  std::vector<double> v(8);
  mpl::contiguous_layout<double> v_layout(v.size());
    comm_world.send(v.data(), v_layout, 1);  // send to rank 1
    comm_world.recv(v.data(), v_layout, 0);  // receive from rank 0
  ```
])

#notebox("MPL", [迭代器布局], [
  不连续的可迭代对象可以用 `iterator_layout` 发送：

  ```cpp
  std::list<int> v(20, 0);
  mpl::iterator_layout<int> l(v.begin(), v.end());
  comm_world.recv(&(*v.begin()), l, 0);
  ```
])

#subsec("4.1.3", "接收调用")

基本的阻塞接收命令是 `MPI_Recv`。例如：

```c
double recv_data;
MPI_Recv
  ( /* recv buffer/count/type: */ &recv_data,1,MPI_DOUBLE,
    /* from: */ sender, /* tag: */ 0,
    /* communicator: */ comm,
    /* recv status: */ MPI_STATUS_IGNORE);
```

其结构与发送调用相似，但有一些例外。

*缓冲区*

接收缓冲区有与发送调用相同的“缓冲区/计数/数据”参数。不过，这里的 `count` 参数表示缓冲区大小，而不是消息的实际长度。它给出了传入消息长度的上界。

- 接收长度未知的消息时，使用 `MPI_Probe`；见第 4.4.1 节。
- 比缓冲区更长的消息会导致溢出错误，要么返回错误，要么终止程序；见第 15.4.2 节。

接收消息的长度可以从状态对象获得；详见第 4.3.4 节。

*源*

与 `MPI_Send` 的目标参数相对应，`MPI_Recv` 有消息源参数。它可以是特定秩，也可以是 `MPI_ANY_SOURCE` 通配符。在后一种情况下，消息接收后可以确定实际的源；见第 4.3.1 节。源值也可以是 `MPI_PROC_NULL`，这会让接收立即成功而不接收任何数据。

#notebox("MPL", [任意源], [常量 `mpl::any_source` 通过 `constexpr` 等于 `MPI_ANY_SOURCE`。])

*标签*

与消息源类似，接收调用的消息标签可以是特定值或通配符，这里是 `MPI_ANY_TAG`。

#notebox("Python", [消息标签], [
  Python 调用通常使用默认值 `tag=0`，但也可以指定自己的标签值。接收调用中的标签通配符是 `MPI.ANY_TAG`。
])

*通信器*

通信器参数几乎无需赘述。

*状态*

`MPI_Recv` 命令有一个发送调用没有的参数：`MPI_Status` 对象，用于描述消息状态。它给出了所接收消息的信息，例如在你对源或标签使用通配符时。关于状态对象的更多内容见第 4.3 节。

#remark-box([如果你不关心状态（本书许多例子都是如此），可以指定常量 `MPI_STATUS_IGNORE`。注意 `MPI_Recv` 的签名把状态参数列为“输出”；当然，只有在你没有指定这个常量时，这个“方向”才适用。])

#exercise-box("4.1", [
  实现乒乓程序。用 `MPI_Wtime` 添加计时器。接收调用的 `status` 参数使用 `MPI_STATUS_IGNORE`。

  - 运行多次乒乓（例如一千次），把计时器放在循环外面。第一次运行可能更慢，尽量舍弃它。
  - 先让两个通信进程在同一节点上运行，再让它们在不同节点上运行。看到差别了吗？
  - 然后修改程序，使用更长的消息。计时如何随消息大小增长？

  加分题：能否做一次回归来确定 $alpha, beta$？（本练习的骨架代码见 `pingpong`。）
])

#exercise-box("4.2", [
  修改你的乒乓程序，让一半处理器作为源，另一半作为目标。乒乓时间增加了吗？观察到的行为是否取决于你如何选择这两个集合？
])

#subsec("4.1.4", "阻塞通信的问题")

你可能会以为，发送调用把数据放到网络的某个地方，然后发送代码就可以在调用之后继续执行，如图 4.3 左侧所示。

#figbox("4.3", image("../figures/img/send-ideal.png", width: 86%), [理想（左）与实际（右）的发送-接收交互。])

但这个理想场景并不现实：它假设网络中的某处有足够缓冲区容纳所有在途消息。事实并非如此：数据驻留在发送者上，发送调用会一直阻塞，直到接收者收到全部数据。（小消息有例外，见下一节。）

使用 `MPI_Send` 和 `MPI_Recv` 被称为*阻塞通信*：当代码执行到发送或接收调用时，它会阻塞直到调用成功完成。技术上，阻塞操作称为*非局部*操作，因为它们的执行取决于进程本地的因素之外的东西。见第 5.4 节。

#subsec("4.1.4.1", "死锁")

假设两个进程需要交换数据，考虑下面的伪代码，它试图在进程 0 和 1 之间交换数据：

```c
other = 1-mytid; /* if I am 0, other is 1; and vice versa */
receive(source=other);
send(target=other);
```

想象两个进程都执行这段代码。它们都发出了发送调用……然后无法继续，因为它们都在等待对方发出与自己的接收调用对应的发送调用。这就是所谓的死锁。

#subsec("4.1.4.2", "急切协议与约会协议")

消息至少可以用两种不同的协议发送：

1. 约会（rendezvous）协议；
2. 急切（eager）协议。

约会协议是最通用的。发送一条消息需要几个步骤：

1. 发送者发送一个头部，通常包含消息信封（描述消息的元数据）；
2. 接收者返回一条“准备发送”消息；
3. 发送者发送实际数据。

这样做的目的是为大消息准备接收缓冲区空间。不过，它意味着发送者必须等待接收者的某种返回消息，使这一行为成为同步消息。

对于急切协议，考虑这个例子：

```c
other = 1-mytid; /* if I am 0, other is 1; and vice versa */
send(target=other);
receive(source=other);
```

使用同步协议时这应该死锁，因为发送调用会等待接收操作被发出。但在实践中，这段代码通常能工作。原因是 MPI 实现有时不管接收是否已经发出，都会先发送小消息。这称为急切发送，它依赖于一定量的可用缓冲区空间。使用这种行为的消息大小上限有时称为急切阈值。

为了说明 `MPI_Send` 中的急切与阻塞行为，考虑一个逐步增大消息大小的例子。从屏幕输出可以看到落在急切阈值之内的最大消息；之后代码会因死锁而挂起。

```c
// sendblock.c
other = 1-procno;
/* loop over increasingly large messages */
for (int size=1; size<2000000000; size*=10) {
  sendbuf = (int*) malloc(size*sizeof(int));
  recvbuf = (int*) malloc(size*sizeof(int));
  if (!sendbuf || !recvbuf) {
    printf("Out of memory\n"); MPI_Abort(comm,1);
  }
  MPI_Send(sendbuf,size,MPI_INT,other,0,comm);
  MPI_Recv(recvbuf,size,MPI_INT,other,0,comm,&status);
  /* If control reaches this point, the send call
     did not block. If the send call blocks,
     we do not reach this point, and the program will hang.
  */
  if (procno==0)
    printf("Send did not block for size %d\n",size);
  free(sendbuf); free(recvbuf);
}
```

```fortran
!! sendblock.F90
     other = 1-mytid
     size = 1
     do
        allocate(sendbuf(size)); allocate(recvbuf(size))
        print *,size
        call MPI_Send(sendbuf,size,MPI_INTEGER,other,0,comm,err)
        call MPI_Recv(recvbuf,size,MPI_INTEGER,other,0,comm,status,err)
        if (mytid==0) then
           print *,"MPI_Send did not block for size",size
        end if
        deallocate(sendbuf); deallocate(recvbuf)
        size = size*10
        if (size>2000000000) goto 20
     end do
20   continue
```

```python
## sendblock.py
size = 1
while size<2000000000:
    sendbuf = np.empty(size, dtype=int)
    recvbuf = np.empty(size, dtype=int)
    comm.Send(sendbuf,dest=other)
    comm.Recv(sendbuf,source=other)
    if procid<other:
        print("Send did not block for",size)
    size *= 10
```

如果希望代码对所有消息大小都表现出相同的阻塞行为，可以强制发送调用阻塞：使用 `MPI_Ssend`，它与 `MPI_Send` 的调用序列相同，但不允许急切发送。

```c
// ssendblock.c
other = 1-procno;
sendbuf = (int*) malloc(sizeof(int));
recvbuf = (int*) malloc(sizeof(int));
size = 1;
MPI_Ssend(sendbuf,size,MPI_INT,other,0,comm);
MPI_Recv(recvbuf,size,MPI_INT,other,0,comm,&status);
printf("This statement is not reached\n");
```

形式上，可以这样描述死锁：画一个图，每个进程是一个节点；如果进程 A 在等待 B，就画一条从 A 到 B 的有向弧。如果这个有向图存在环，就发生了死锁。

上述死锁的解决方法是先让 0 发送给 1，然后让 1 发送给 0（或者反过来）：

```c
if ( /* I am processor 0 */ ) {
  send(target=other);
  receive(source=other);
} else {
  receive(source=other);
  send(target=other);
}
```

急切发送也会影响*非阻塞*发送。如果消息低于急切阈值，非阻塞发送之后的等待调用会立即返回，不管有没有接收调用：

```c
// eageri.c
printf("Sending %lu elements\n",n);
MPI_Request request;
MPI_Isend(buffer,n,MPI_DOUBLE,processB,0,comm,&request);
MPI_Wait(&request,MPI_STATUS_IGNORE);
printf(".. concluded\n");
```

急切阈值取决于具体实现。例如，Intel MPI 有变量 `I_MPI_EAGER_THRESHOLD`（旧版本）或 `I_MPI_SHM_EAGER_THRESHOLD`；mvapich2 是 `MV2_IBA_EAGER_THRESHOLD`；OpenMPI 则使用 `--mca` 选项 `btl_openib_eager_limit` 和 `btl_openib_rndv_eager_limit`。

#subsec("4.1.4.3", "串行化")

阻塞通信还有第二个更微妙的问题。考虑这样的场景：每个处理器都需要把数据传给它的后继（即秩比它大 1 的处理器）。基本想法是先向自己的后继发送，再从自己的前驱接收。最后一个处理器没有后继，因此跳过发送；第一个处理器没有前驱，因此跳过接收。伪代码如下：

```c
successor = mytid+1; predecessor = mytid-1;
if ( /* I am not the last processor */ )
  send(target=successor);
if ( /* I am not the first processor */ )
  receive(source=predecessor)
```

#exercise-box("4.3", [
  （课堂练习）每个学生右手拿一张纸——左手放在背后——我们要执行：

  1. 把纸递给右边邻居；
  2. 接收左边邻居递来的纸。

  加上第一个和最后一个进程的边界条件，就变成：

  1. 如果你不是最右边的学生，向右转，把纸递给右边邻居。
  2. 如果你不是最左边的学生，向左转，接收左边邻居递来的纸。
])

这段代码不会死锁。除最后一个处理器外，所有处理器都阻塞在发送调用上，但最后一个处理器执行接收调用。于是倒数第二个处理器可以完成发送，接着继续执行接收，从而使另一个发送得以进行，依此类推。

从某种意义上说，这段代码做了你期望的事：它能够终止（而不是永远挂起在死锁上），并以正确的方式交换数据。不过，现在的执行出现了意外的*串行化*：任何时刻只有一个处理器在活动，因此本应并行的操作变成了串行操作。如图 4.4 所示。

#figbox("4.4", image("../figures/img/linear-serial.png", width: 86%), [简单发送-接收代码的跟踪图。])

#figbox("4.5", image("../figures/img/halo1d.png", width: 88%), [左右通信的 halo 区域。])

如果实现这个方案，就会遇到称为“halo 区域”的现象：进程需要一些缓冲区空间来存储来自左边和/或右边的数据。如图 4.5 所示。

目前，如果只从左边邻居传递数据，只需要一个缓冲区；但在更一般的情况下，可能需要更多缓冲区空间。二维 PDE 的情形见第 5.2 节。

#exercise-box("4.4", [
  用 `MPI_Send` 和 `MPI_Recv` 调用实现上述算法。运行代码，并用 TAU 重现图 4.4 的跟踪输出。如果没有 TAU，能否通过计时展示这种串行化行为，例如在越来越多的进程上运行？（本练习的骨架代码见 `rightsend`。）
])

可以通过精心编排进程来获得高效且无死锁的执行，但这样做有点繁琐。

#exercise-box("4.5", [
  上面的方案平等对待每个处理器。你能想出一种使用阻塞发送和接收、但不会出现串行化行为的方案吗？
])

下一节将探索更好的解决方案。

#subsec("4.1.5", "桶链")

上一节的练习中，问题在于一个概念上并行的操作在执行时变成了串行。另一方面，有时操作本身就是串行的。一个例子是桶链操作：一份数据沿着处理器序列依次向下传递。

#exercise-box("4.6", [
  修改习题 4.4 的代码，使进程 0 的数据传播到每个进程。具体来说，计算所有部分和 $sum_(i=0)^p i^2$：

  $ cases(x_0 = 1 & "在进程 0 上", x_p = x_(p-1) + (p+1)^2 & "在进程" p "上") $

  使用 `MPI_Send` 和 `MPI_Recv`；务必把顺序弄对。

  值得思考：这里涉及的所有量都是整数。在这里使用整数数据类型是个好主意吗？（本练习的骨架代码见 `bucketblock`。）
])

#remark-box([有一个 `MPI_Scan` 例程（第 3.4 节）可以更高效地完成同样的计算，因此这个练习只是为了说明原理。])

#subsec("4.1.6", "成对交换")

上面看到，使用阻塞发送时，发送和接收调用的精确顺序至关重要。顺序错了要么死锁，要么并行效率极低。MPI 有一个足以应对许多用途的出路：合并的发送/接收调用 `MPI_Sendrecv`。

如果每个进程恰好与一个发送者和一个接收者配对，sendrecv 调用就非常好用。此时可以写

```c
sendrecv( ....from... ...to... );
```

并正确选择源和目的。例如，要把数据发送给右边邻居：

```c
MPI_Comm_rank(comm,&procno);
MPI_Sendrecv( ....
    /* from: */ procno-1
     ... ...
    /* to:   */ procno+1
     ... );
```

这个方案对除第一个和最后一个之外的所有进程都是正确的。为了在这些进程上也使用 sendrecv 调用，我们对端点通信时不存在进程使用 `MPI_PROC_NULL`：

```c
MPI_Comm_rank( .... &procno );
if ( /* I am not the first processor */ )
  predecessor = procno-1;
else
  predecessor = MPI_PROC_NULL;
if ( /* I am not the last processor */ )
  successor = procno+1;
else
  successor = MPI_PROC_NULL;
sendrecv(from=predecessor,to=successor);
```

所有处理器都执行这个 sendrecv 调用。

除最后一个之外的所有处理器都向邻居发送；最后一个处理器的目标值为 `MPI_PROC_NULL`，表示“向空处理器发送”：不会真正发送。同样，从 `MPI_PROC_NULL` 接收会成功而不改变接收缓冲区。对应的 `MPI_Status` 对象具有源 `MPI_PROC_NULL`、标签 `MPI_ANY_TAG`、计数 0。

#remark-box([`MPI_Sendrecv` 可以与普通的阻塞和非阻塞发送/接收调用互操作。因此也可以把端点上的 `MPI_Sendrecv` 调用替换为简单的发送或接收。])

#notebox("MPL", [Send-recv 调用], [
  MPL 中的 send-recv 调用与独立的 send、recv 调用一样，可以用标量、布局、迭代器指定发送和接收缓冲区。不过，在九种可设想的例程签名中，只有发送缓冲区和接收缓冲区以相同方式指定的版本可用。此外，发送和接收标签必须指定，没有默认值。

  ```cpp
  // sendrecv.cxx
  mpl::tag_t t0(0);
  comm_world.sendrecv
    ( mydata,sendto,t0,
      leftdata,recvfrom,t0 );
  ```

  ```cpp
  // sendrecvarray.cxx
  mpl::tag_t t0(0);
  mpl::contiguous_layout<double> twofloats(2);
  comm_world.sendrecv
    ( mydata,twofloats,sendto,t0,
      leftdata,twofloats,recvfrom,t0 );
  ```
])

#exercise-box("4.7", [
  重做习题 4.4，用 `MPI_Sendrecv` 解决。

  如果安装了 TAU，做一次跟踪。它与串行化 send/recv 代码的跟踪看起来不同吗？如果没有 TAU，用不同进程数运行代码，说明运行时间基本不变。
])

这个调用便于在两个处理器之间交换数据：双方都把对方同时指定为目标和源。不过，目标与源之间不必存在这种关系：可以按某种顺序从某前驱接收，同时按该顺序向某后继发送；见图 4.6。

#figbox("4.6", image("../figures/img/sendrecv-right.png", width: 82%), [一次 MPI Sendrecv 调用。])

#figbox("4.7", image("../figures/img/sendrecv-steps.png", width: 82%), [用两步 send/recv 完成三点组合。])

上面的三点组合方案需要把数据同时向左和向右移动，因此需要两次 `MPI_Sendrecv` 调用；见图 4.7。

#exercise-box("4.8", [
  用 `MPI_Sendrecv` 实现上面的三点组合方案；每个处理器只需向邻居发送一个数。（本练习的骨架代码见 `sendrecv`。）
])

提示：

- 每个进程执行一次发送和一次接收；如果某个进程需要跳过其中一个，可以把发送或接收规范中的另一端指定为 `MPI_PROC_NULL`。此时对应的动作不会发生。
- 与简单的 send/recv 调用一样，进程必须匹配：如果进程 $p$ 把 $p'$ 指定为调用中发送部分的目标，那么 $p'$ 必须把 $p$ 指定为接收部分的源。

下面的练习让你用 send-receive 调用实现一个排序算法#footnote[有一个 `MPI_Compare_and_swap` 调用，不要用它。]。

#figbox("4.8", image("../figures/img/swapsort1.png", width: 82%), [4 个元素上的奇偶转置排序。])

#exercise-box("4.9", [
  一个非常简单的排序算法是交换排序（或奇偶转置排序）：成对的处理器比较数据，必要时交换。基本步骤称为比较-交换：一对处理器各自把数据发给对方，一个保留较小值，另一个保留较大值。为简单起见，本题给每个处理器一个数。

  转置排序算法分为偶数阶段和奇数阶段：偶数阶段中处理器 $2i$ 与 $2i+1$ 比较并交换数据；奇数阶段中处理器 $2i+1$ 与 $2i+2$ 比较并交换。需要重复 $P\/2$ 次，其中 $P$ 是处理器数；见图 4.8。

  用 `MPI_Sendrecv` 实现这个算法。（必要时对边界情况使用 `MPI_PROC_NULL`。）用收集调用在排序过程开始和结束时打印分布式数组的全局状态。
])

#figbox("4.9", image("../figures/img/swapsort2.png", width: 82%), [4 个进程、每个保存 2 个元素的奇偶转置排序。])

#remark-box([不能像第 3.3.2 节那样对缓冲区使用 `MPI_IN_PLACE`。替代做法是使用 `MPI_Sendrecv_replace`，它只有一个缓冲区，同时用作发送和接收缓冲区。当然，这要求发送和接收的消息都能装入这个缓冲区。])

#exercise-box("4.10", [
  把练习扩展到每个进程保存相同数量的元素（多于 1 个）的情形。参考图 4.9。算法步数与单个标量情形相同，这是巧合吗？
])

#notebox("MPI-4", [非阻塞/持久 sendrecv], [
  `MPI_Sendrecv` 有*非阻塞*和*持久*版本：`MPI_Isendrecv`、`MPI_Sendrecv_init`、`MPI_Isendrecv_replace`、`MPI_Sendrecv_replace_init`。
])

#sec("4.2", "非阻塞点对点操作")

通信结构常常反映出操作的结构。对于某些规则应用，我们也会得到规则的通信模式。再次考虑上面的操作：

$ y_i = x_(i-1) + x_i + x_(i+1), quad i = 1, dots, N-1 $

并行执行它会引入通信，如图 4.1 所示。

我们注意到：

- 数据是一维的，处理器有线性顺序；
- 操作涉及相邻数据点，我们与相邻处理器通信。

上面已经看到如何在成对处理器之间交换信息：

- 小心的话，使用 `MPI_Send` 和 `MPI_Recv`；
- 或者使用 `MPI_Sendrecv`，只要处理器之间确实存在某种配对关系。

不过，在某些情况下，不可能、不高效或不方便这样确定地安排发送和接收调用。

#figbox("4.10", image("../figures/img/graphsend.png", width: 80%), [发送/接收模式不平衡的处理器。])

图 4.10 说明了这种情况：处理器组织成一般图模式，每个处理器的发送和接收数量不必匹配。

在这种情况下，我们希望有一种能力，可以声明“这些是预期到达的消息”，而不必按顺序等待它们；同样，也希望声明发出的消息，而不必按特定顺序执行。对发送和接收强加任何顺序，都可能遇到上面观察到的串行化行为，至少也是低效的。

#subsec("4.2.1", "非阻塞发送与接收调用")

上一节看到，如果想避免死锁和性能问题，阻塞通信会让编程变得棘手。这些例程的主要优点是你能完全控制数据的位置：如果发送调用返回，数据就已经成功被接收，发送缓冲区可以另作他用或释放。

#figbox("4.11", image("../figures/img/send-nonblocking.png", width: 86%), [非阻塞发送。])

相比之下，非阻塞调用 `MPI_Isend` 和 `MPI_Irecv`（其中 `I` 代表 *immediate* 或 *incomplete*）不等待对应操作：它们实际上告诉运行时系统“这里有一些数据，请按如下方式发送”，或者“这里有一些缓冲区空间，请期待这样那样的数据到来”。如图 4.11 所示。

```c
// isendandirecv.c
double send_data = 1.;
MPI_Request request;
MPI_Isend
  ( /* send buffer/count/type: */ &send_data,1,MPI_DOUBLE,
    /* to: */ receiver, /* tag: */ 0,
    /* communicator: */ comm,
    /* request: */ &request);
MPI_Wait(&request,MPI_STATUS_IGNORE);
```

```c
double recv_data;
MPI_Request request;
MPI_Irecv
  ( /* recv buffer/count/type: */ &recv_data,1,MPI_DOUBLE,
    /* from: */ sender, /* tag: */ 0,
    /* communicator: */ comm,
    /* request: */ &request);
MPI_Wait(&request,MPI_STATUS_IGNORE);
```

发出 `MPI_Isend`/`MPI_Irecv` 调用有时称为*提交*（posting）一次发送/接收。

#subsec("4.2.2", "请求完成：等待调用")

从 `MPI_Isend`/`MPI_Irecv` 的定义可以看出，非阻塞例程会返回一个 `MPI_Request` 对象。这个请求可用于查询操作是否已经完成。你可能还注意到，`MPI_Irecv` 例程不返回 `MPI_Status` 对象。这很合理：状态对象描述实际接收到的数据，而在 `MPI_Irecv` 调用完成时还没有收到数据。

等待请求通过若干例程完成。首先考虑 `MPI_Wait`。它以请求作为输入，输出一个 `MPI_Status`。如果不需要状态对象，可以传入 `MPI_STATUS_IGNORE`。

```c
// hangwait.c
if (procno==sender) {
  for (int p=0; p<nprocs-1; p++) {
    double send = 1.;
    MPI_Send( &send,1,MPI_DOUBLE,p,0,comm);
  }
} else {
  double recv=0.;
  MPI_Request request;
  MPI_Irecv( &recv,1,MPI_DOUBLE,sender,0,comm,&request);
  do_some_work();
  MPI_Wait(&request,MPI_STATUS_IGNORE);
}
```

（注意这个例子混合了阻塞和非阻塞操作：阻塞发送与非阻塞接收配对。）

请求按引用传递，以便等待例程可以释放它：

- 等待调用会释放请求对象；
- 并把变量的值设为 `MPI_REQUEST_NULL`。

（详见第 4.2.4 节。）

#notebox("MPL", [非阻塞调用的请求], [
  非阻塞例程以 `irequest` 作为函数返回值，而不是像 C 接口那样通过引用传递参数。各种等待调用是 `irequest` 类的方法。

  ```cpp
  double recv_data;
  mpl::irequest recv_request =
    comm_world.irecv( recv_data,sender );
  recv_request.wait();
  ```

  不能默认构造请求变量：

  ```cpp
  // DOES NOT COMPILE:
  mpl::irequest recv_request;
  recv_request = comm.irecv( ... );
  ```

  这意味着无法采用“先声明、再填入”请求变量的常规顺序。

  #impl-box[等待调用总是返回一个 `status_t` 对象；不赋值给它意味着会调用其析构函数。]
])

下面详细讨论各种等待调用。它们是阻塞的；非阻塞版本见第 4.2.3 节。

#subsec("4.2.2.1", "等待单个请求")

`MPI_Wait` 等待单个请求。如果你确实在等待一个非阻塞通信完成，这就是正确的例程。如果等待多个请求，可以在循环中调用它：

```c
for (p=0; p<nrequests ; p++) // Not efficient!
  MPI_Wait(&request[p],&(status[p]));
```

不过，如果第一个请求的完成时间远晚于其他请求，这会很低效：等待进程会有大量空闲时间。此时应使用下面的例程。

#subsec("4.2.2.2", "等待所有请求")

`MPI_Waitall` 允许你等待多个请求，并且它们以什么顺序完成并不重要。使用这个例程比上面的循环更容易编写，也可能更高效。

```c
// irecvloop.c
MPI_Request requests =
  (MPI_Request*) malloc( 2*nprocs*sizeof(MPI_Request) );
recv_buffers = (int*) malloc( nprocs*sizeof(int) );
send_buffers = (int*) malloc( nprocs*sizeof(int) );
for (int p=0; p<nprocs; p++) {
  int
    left_p  = (p-1+nprocs) % nprocs,
    right_p = (p+1) % nprocs;
  send_buffer[p] = nprocs-p;
  MPI_Isend(sendbuffer+p,1,MPI_INT, right_p,0, requests+2*p);
  MPI_Irecv(recvbuffer+p,1,MPI_INT, left_p,0, requests+2*p+1);
}
/* your useful code here */
MPI_Waitall(2*nprocs,requests,MPI_STATUSES_IGNORE);
```

输出参数是一个 `MPI_Status` 对象数组。如果不需要状态对象，可以传入 `MPI_STATUSES_IGNORE`。

作为示例，我们用非阻塞执行和 `MPI_Waitall` 来实现习题 4.4 及其跟踪图 4.4。图 4.12 给出了这个代码变体的跟踪图。

#figbox("4.12", image("../figures/img/linear-nonblock.png", width: 86%), [相邻处理器之间非阻塞发送的跟踪图。])

#exercise-box("4.11", [
  重做习题 4.6，考虑把阻塞调用替换为非阻塞调用。`MPI_Isend`/`MPI_Irecv` 调用与对应的 `MPI_Wait` 之间可以相隔多远？（本练习的骨架代码见 `bucketpipenonblock`。）
])

#exercise-box("4.12", [
  创建两个正整数分布式数组。求两个数组的集合差：需要把第一个数组中那些出现在第二个数组中的数去掉。

  如何用 `MPI_Allgather` 调用解决？为什么这样做不好？改用环形桶链算法解决。（本练习的骨架代码见 `setdiff`。）
])

#notebox("Python", [处理单个请求], [
  诸如 `MPI_Isend` 的非阻塞例程返回一个请求对象。`MPI_Wait` 是类方法，而不是请求对象的方法：

  ```python
  ## irecvsingle.py
  sendbuffer = np.empty( nprocs, dtype=int )
  recvbuffer = np.empty( nprocs, dtype=int )

  left_p = (procid-1) % nprocs
  right_p = (procid+1) % nprocs
  send_request = comm.Isend\
      ( sendbuffer[procid:procid+1],dest=left_p)
  recv_request = comm.Irecv\
      ( sendbuffer[procid:procid+1],source=right_p)
  MPI.Request.Wait(send_request)
  MPI.Request.Wait(recv_request)
  ```
])

#notebox("Python", [请求数组], [
  请求数组（用于 waitall/some/any 调用）是普通的 Python 列表：

  ```python
  ## irecvloop.py
  requests = []
  sendbuffer = np.empty( nprocs, dtype=int )
  recvbuffer = np.empty( nprocs, dtype=int )

  for p in range(nprocs):
      left_p = (p-1) % nprocs
      right_p = (p+1) % nprocs
      requests.append( comm.Isend\
          ( sendbuffer[p:p+1],dest=left_p) )
      requests.append( comm.Irecv\
          ( sendbuffer[p:p+1],source=right_p) )
  MPI.Request.Waitall(requests)
  ```

  `MPI_Waitall` 方法同样是类方法。
])

#subsec("4.2.2.3", "等待任意请求")

如果需要所有非阻塞通信都完成之后才能继续程序，waitall 很好用。不过，有时可以在每个请求满足时立即采取行动。此时可以用 `MPI_Waitany`：

```c
for (p=0; p<nrequests; p++) {
  MPI_Irecv(buffer+index, /* ... */, requests+index);
}
for (p=0; p<nrequests; p++) {
  MPI_Waitany(nrequests,request_array,&index,&status);
  // operate on buffer[index]
}
```

注意这个例程接受单个状态参数（按引用传递），而不是状态数组！

#notebox("Fortran", [请求的索引], [
  `index` 参数是请求数组中的索引，而该数组是 Fortran 数组，因此使用*从 1 开始的索引*。

  ```fortran
  !! irecvsource.F90
    if (mytid==ntids-1) then
       do p=1,ntids-1
          print *,"post"
          call MPI_Irecv(recv_buffer(p),1,MPI_INTEGER,p-1,0,comm,&
               requests(p),err)
       end do
       do p=1,ntids-1
          call MPI_Waitany(ntids-1,requests,index,MPI_STATUS_IGNORE,err)
          write(*,'("Message from",i3,":",i5)') index,recv_buffer(index)
       end do
  ```

  ```fortran
  !! waitnull.F90
    Type(MPI_Request),dimension(:),allocatable :: requests
    allocate(requests(ntids-1))
          call MPI_Waitany(ntids-1,requests,index,MPI_STATUS_IGNORE)
          if ( .not. requests(index)==MPI_REQUEST_NULL) then
               print *,"This request should be null:",index
  ```
])

#notebox("MPL", [请求池], [
  不使用请求数组，而使用 `irequest_pool` 对象，它像请求的向量一样，可以 `push` 元素。

  ```cpp
  // irecvsource.cxx
  mpl::irequest_pool recv_requests;
  for (int p=0; p<nprocs-1; p++) {
    recv_requests.push( comm_world.irecv( recv_buffer[p], p ) );
  }
  ```

  不能声明固定大小的池再给元素赋值。（为什么不能？你能找到变通办法吗？）
])

#notebox("MPL", [请求池状态], [
  诸如 `waitall` 的命令是池的方法；它们不返回状态，状态通过索引获取。
])

#notebox("MPL", [等待任意请求], [
  `irequest_pool` 类有方法 `waitany`、`waitall`、`testany`、`testall`、`waitsome`、`testsome`。

  `any` 类方法返回 `std::pair<mpl::test_result,size_t>`，其中 `test_result` 是一个 `enum class`，取值为：

  - `completed`（任意/某些/全部完成）；
  - `no_completed`（一个也没完成）；
  - `no_active_requests`（没有更多活动请求）。

  ```cpp
  auto [success,index] = recv_requests.waitany();
  if ( success==mpl::test_result::completed ) {
    auto recv_status = recv_requests.get_status(index);
  ```
])

#notebox("MPL", [请求处理], [
  ```cpp
  auto [success,index] = recv_requests.waitany();
  if ( success==mpl::test_result::completed ) {
    auto recv_status = recv_requests.get_status(index);
  ```
])

#subsec("4.2.2.4", "用 MPI_Waitany 轮询")

`MPI_Waitany` 例程可以用来实现轮询：在进行其他工作的同时，偶尔检查是否有消息到达。

```c
// irecvsource.c
if (procno==nprocs-1) {
  int *recv_buffer;
  MPI_Request *request; MPI_Status status;
  recv_buffer = (int*) malloc((nprocs-1)*sizeof(int));
  request = (MPI_Request*) malloc
    ((nprocs-1)*sizeof(MPI_Request));

  for (int p=0; p<nprocs-1; p++) {
    ierr = MPI_Irecv(recv_buffer+p,1,MPI_INT, p,0,comm,
              request+p); CHK(ierr);
  }
  for (int p=0; p<nprocs-1; p++) {
    int index,sender;
    MPI_Waitany(nprocs-1,request,&index,&status);
    if (index!=status.MPI_SOURCE)
      printf("Mismatch index %d vs source %d\n",
             index,status.MPI_SOURCE);
    printf("Message from %d: %d\n",
           index,recv_buffer[index]);
  }
} else {
  ierr = MPI_Send(&procno,1,MPI_INT, nprocs-1,0,comm);
}
```

```text
make[3]: `irecvsource' is up to date.
process 1 waits 6s before sending
process 2 waits 3s before sending
process 0 waits 13s before sending
process 3 waits 8s before sending
process 5 waits 1s before sending
process 6 waits 14s before sending
process 4 waits 12s before sending
Message from 5: 5
Message from 2: 2
Message from 1: 1
Message from 3: 3
Message from 4: 4
Message from 0: 0
Message from 6: 6
```

```python
## irecvsource.py
if procid==nprocs-1:
    receive_buffer = np.empty(nprocs-1,dtype=int)
    requests = [ None ] * (nprocs-1)
    for sender in range(nprocs-1):
        requests[sender] = comm.Irecv(receive_buffer[sender:sender+1],source=sender)
    # alternatively: requests = [ comm.Irecv(s) for s in .... ]
    status = MPI.Status()
    for sender in range(nprocs-1):
        ind = MPI.Request.Waitany(requests,status=status)
        if ind!=status.Get_source():
            print("sender mismatch: %d vs %d" % (ind,status.Get_source()))
        print("received from",ind)
else:
    mywait = random.randint(1,2*nprocs)
    print("[%d] wait for %d seconds" % (procid,mywait))
    time.sleep(mywait)
    mydata = np.empty(1,dtype=int)
    mydata[0] = procid
    comm.Send([mydata,MPI.INT],dest=nprocs-1)
```

除根进程外，每个进程执行阻塞发送；根进程向所有其他处理器发出 `MPI_Irecv`，然后用 `MPI_Waitany` 循环，直到所有请求都到达。用 `MPI_SOURCE` 检查等待调用的索引参数。

注意 `MPI_STATUS_IGNORE` 参数：我们知道传入消息的一切，因此不需要查询状态对象。可与第 4.3.1 节的例子对比。

#subsec("4.2.2.5", "等待若干请求")

最后，`MPI_Waitsome` 与 `MPI_Waitany` 非常相似，只是如果有多个请求满足，它会返回多个编号。此时状态参数是 `MPI_Status` 对象数组。

#subsec("4.2.2.6", "等待调用返回的接收状态")

`MPI_Wait...` 例程以 `MPI_Status` 对象作为输出。如果不关心状态信息，可以对 `MPI_Wait` 和 `MPI_Waitany` 使用 `MPI_STATUS_IGNORE`，对 `MPI_Waitall`、`MPI_Waitsome`、`MPI_Testall`、`MPI_Testsome` 使用 `MPI_STATUSES_IGNORE`。

#remark-box([能够返回多个状态的例程可能返回错误条件 `MPI_ERR_IN_STATUS`，表示其中一个状态有错误。见第 4.3.3 节。])

#exercise-box("4.13", [
  （本练习的骨架代码见 `isendirecv`。）
  用非阻塞发送/接收例程在分布式数组上实现三点平均操作

  $ y_i = (x_(i-1) + x_i + x_(i+1))\/3, quad i = 1, dots, N-1 $

  对第一个和最后一个进程有两种处理方式：

  1. 对“缺失”的通信使用 `MPI_PROC_NULL`；
  2. 完全跳过这些通信，但现在必须仔细计算请求数。
])

#subsec("4.2.2.7", "隐藏延迟：重叠通信与计算")

`Isend/Irecv` 调用的第二个动机是：如果硬件支持，通信可以在程序继续做有用工作的同时进行：

```c
// start nonblocking communication
MPI_Isend( ... ); MPI_Irecv( ... );
// do work that does not depend on incoming data
....
// wait for the Isend/Irecv calls to finish
MPI_Wait( ... );
// now do the work that absolutely needs the incoming data
....
```

这称为*计算与通信重叠*，或延迟隐藏。另见异步进展；第 15.6 节。

不幸的是，这种通信很多涉及用户空间的活动，因此解决方案本来应该是让单独的线程来处理它。直到最近，处理器并不擅长这种多线程，所以真正的重叠一直是未来的承诺。有些网卡支持这种重叠，但需要硬件、固件和 MPI 实现的复杂配合。

#exercise-box("4.14", [
  （本练习的骨架代码见 `isendirecvarray`。）
  修改习题 4.13 的代码以使用延迟隐藏。不需要邻居数据的操作，应放在 `MPI_Isend`/`MPI_Irecv` 调用与对应的 `MPI_Wait` 调用之间执行。
])

#remark-box([现在你已经看到了各种发送类型：阻塞、非阻塞、同步。接收者能看出消息是用哪种方式发送的吗？需要不同的接收例程吗？答案是：在接收端，非阻塞消息和同步消息没有任何区别。`MPI_Recv` 调用可以匹配目前见过的任何发送例程；反过来，用 `MPI_Send` 发送的消息也可以由 `MPI_Irecv` 接收。])

#subsec("4.2.2.8", "非阻塞通信中的缓冲区问题")

非阻塞例程虽然避免了死锁，却引入了自己的问题。

- 使用阻塞发送调用时，你可以反复填充发送缓冲区并发送：

  ```c
  double *buffer;
  for ( ... p ... ) {
     buffer = // fill in the data
     MPI_Send( buffer, ... /* to: */ p );
  ```

- 另一方面，非阻塞发送调用返回时，实际的发送可能还没有执行，因此发送缓冲区可能还不能安全覆盖。同样，接收调用返回时，你并不确定预期数据已经在缓冲区中。只有在对应的等待调用之后，你才能确定缓冲区中的数据已经发送，或者已经接收到内容。
- 因此，要用非阻塞调用发送多条消息，必须分配多个缓冲区。

  ```c
  double **buffers;
  for ( ... p ... ) {
     buffers[p] = // fill in the data
     MPI_Send( buffers[p], ... /* to: */ p );
  }
  MPI_Wait( /* the requests */ );
  ```

```c
// irecvloop.c
MPI_Request requests =
  (MPI_Request*) malloc( 2*nprocs*sizeof(MPI_Request) );
recv_buffers = (int*) malloc( nprocs*sizeof(int) );
send_buffers = (int*) malloc( nprocs*sizeof(int) );
for (int p=0; p<nprocs; p++) {
  int
    left_p  = (p-1+nprocs) % nprocs,
    right_p = (p+1) % nprocs;
  send_buffer[p] = nprocs-p;
  MPI_Isend(sendbuffer+p,1,MPI_INT, right_p,0, requests+2*p);
  MPI_Irecv(recvbuffer+p,1,MPI_INT, left_p,0, requests+2*p+1);
}
/* your useful code here */
MPI_Waitall(2*nprocs,requests,MPI_STATUSES_IGNORE);
```

#subsec("4.2.3", "等待与测试调用")

`MPI_Wait...` 例程是阻塞的。因此，如果接收进程在真正收到数据（或者至少*某些*数据）之前什么都不能做，它们是很好的解决方案。`MPI_Test...` 调用本身是非阻塞的：它们测试一个或多个请求是否已完成，否则立即返回。它也是局部操作：不会强制进展。

#remark-box([`MPI_Test...` 例程与 `MPI_Probe` 相似但不同，后者是阻塞的并强制进展；见第 4.4.1 节。])

`MPI_Test` 调用可以用于管理者-工作者模型：管理者进程创建任务，并把它们发送给已完成工作的任意工作者。（这使用 `MPI_ANY_SOURCE` 接收，并随后检查接收状态中的 `MPI_SOURCE` 字段。）在等待工作者时，管理者也可以做有用工作，这需要定期检查传入消息。

伪代码：

```c
while ( not done ) {
  // create new inputs for a while
  ....
  // see if anyone has finished
  MPI_Test( .... &index, &flag );
  if ( flag ) {
    // receive processed data and send new
}
```

如果测试为真，请求会被释放并设为 `MPI_REQUEST_NULL`；对于活动的持久请求（第 5.5 节），则设为非活动状态。

与 `MPI_Wait`、`MPI_Waitany`、`MPI_Waitall`、`MPI_Waitsome` 类似，有 `MPI_Test`、`MPI_Testany`、`MPI_Testall`、`MPI_Testsome`。

#exercise-box("4.15", [
  阅读第 5.1.1 节，用上述 `MPI_Test...` 惯用法给出分布式稀疏矩阵向量乘的伪代码。讨论这种方法的优缺点。答案不会是黑白分明的：讨论你预期何时哪种方法更可取。
])

#subsec("4.2.4", "更多关于请求")

每个非阻塞调用都会分配一个 `MPI_Request` 对象。与 `MPI_Status` 不同，`MPI_Request` 变量实际上不是对象，而是一个（不透明的）指针。这意味着，例如调用 `MPI_Irecv` 时，MPI 会分配一个实际的请求对象，并把它的地址返回在 `MPI_Request` 变量中。

相应地，调用 `MPI_Wait` 或 `MPI_Test` 会释放这个对象，把句柄设为 `MPI_REQUEST_NULL`。（持久通信有例外，此时请求只被设为非活动；见第 5.5 节。）因此，即使你知道操作已经成功，也最好发出等待调用。例如，如果所有接收调用都已经结束，你就知道对应的发送调用也已完成，严格来说不必等待它们的请求；但省略等待调用会导致内存泄漏。

另一种办法是调用 `MPI_Request_free`，它把请求变量设为 `MPI_REQUEST_NULL`，并把对象标记为在操作完成后释放。可以设想，发出非阻塞调用后立即调用 `MPI_Request_free`，完全不用等待调用。但这会让你难以知道操作何时完成、缓冲区何时可以安全复用 [26]。

可以用 `MPI_Request_get_status` 检查请求状态而不释放请求对象。对于多个状态，MPI 4.1 中有 `MPI_Request_get_status_all`、`MPI_Request_get_status_some`、`MPI_Request_get_status_any`。

#sec("4.3", "Status 对象与通配符")

在第 4.3.1 节中你已经看到，`MPI_Recv` 有一个 `status` 参数（类型为 `MPI_Status`），而 `MPI_Send` 没有。（各种 `MPI_Wait...` 例程也有状态参数；见第 4.2.1 节。）通常你会为这个参数指定 `MPI_STATUS_IGNORE`：通常你知道传入了什么数据、来自哪里。

不过，在某些情况下，接收者在发出接收调用时可能不知道消息的所有细节，因此 MPI 提供了查询消息*状态*的方式：

- 如果你预期有多条传入消息，按它们到达的顺序处理可能最高效。因此，不用等待某条特定消息，而是在接收消息的描述中指定 `MPI_ANY_SOURCE` 或 `MPI_ANY_TAG`。这时你必须能够询问“这条消息来自谁，里面是什么”。
- 也许你知道消息的发送者，但数据量未知。此时可以超额分配接收缓冲区，收到消息后查询它有多大；或者可以探测（probe）一条传入消息（见第 4.4.1 节），查明发送了多少数据后再分配足够空间。

为此，接收调用有一个 `MPI_Status` 参数。`MPI_Status` 对象是一个结构（C 中是 `struct`，F90 中是数组，F2008 中是派生类型），其成员可以通过两种方式访问：

- 函数 `MPI_Status_get_source`（MPI 4）返回 `MPI_SOURCE` 成员，给出消息的源；见第 4.3.1 节。
- 函数 `MPI_Status_get_tag`（MPI 4）返回 `MPI_TAG` 成员，给出接收消息时使用的标签；见第 4.3.2 节。
- 函数 `MPI_ERROR`（MPI 4）返回 `MPI_Status_get_error` 成员，给出接收调用的错误状态；见第 4.3.3 节。
- 函数 `MPI_Get_count` 返回消息中的元素数；见第 4.3.4 节。

#notebox("Fortran", [f08 中的 Status 对象], [
  `mpi_f08` 模块把许多句柄（如通信器）从 Fortran 的 `Integer` 变成派生类型 `Type`。通常通过 `%val` 成员取出整数，但对状态对象来说更困难。例程 `MPI_Status_f2f08` 和 `MPI_Status_f082f` 在这两种形式之间转换。（值得注意的是，这些例程甚至在 C 中也可用，作用于 `MPI_Fint`、`MPI_F08_status` 参数。）
])

#notebox("Python", [Status 对象], [
  状态对象在传给接收例程之前显式创建。它有常用的消息计数查询方法：

  ```python
  ## pingpongbig.py
  status = MPI.Status()
  comm.Recv( rdata,source=0,status=status)
  count = status.Get_count(MPI.DOUBLE)
  ```

  （不带参数的 count 函数返回字节数结果。）

  不过，与 C/Fortran 中可以直接访问状态对象字段不同，Python 也有这些查询方法：

  ```python
      status.Get_source()
      status.Get_tag()
      status.Get_elements()
      status.Get_error()
      status.Is_cancelled()
  ```

  如果需要，甚至还有对应的 `Set` 变体。见 \#link("https://mpi4py.readthedocs.io/en/stable/reference/mpi4py.MPI.Status.html")[https://mpi4py.readthedocs.io/en/stable/reference/mpi4py.MPI.Status.html]。
])

#notebox("MPL", [Status 对象], [
  `mpl::status_t` 对象由接收（或等待）调用创建：

  ```cpp
  mpl::contiguous_layout<double> target_layout(count);
  mpl::status_t recv_status =
    comm_world.recv(target.data(),target_layout, the_other);
  recv_count = recv_status.get_count<double>();
  ```
])

#subsec("4.3.1", "源")

在某些应用中，一条消息可能来自若干进程之一。此时可以指定 `MPI_ANY_SOURCE` 作为源。要找出消息实际来自哪个源，可以使用 `MPI_Recv` 或 `MPI_Irecv` 之后的 `MPI_Wait...` 调用所返回状态对象的 `MPI_SOURCE` 字段：

```c
MPI_Recv(recv_buffer+p,1,MPI_INT, MPI_ANY_SOURCE,0,comm,
         &status);
sender = status.MPI_SOURCE;
```

从“任意源”接收有多种合理场景。一种是管理者-工作者模型：管理者任务先向工作者任务发送数据，然后发出阻塞等待，等待最先完成的进程的数据。

在 Fortran 2008 风格中，源是 Status 类型的成员：

```fortran
!! anysource.F90
  Type(MPI_Status)  :: status
         allocate(recv_buffer(ntids-1))
         do p=0,ntids-2
            call MPI_Recv(recv_buffer(p+1),1,MPI_INTEGER,&
                 MPI_ANY_SOURCE,0,comm,status)
            sender = status%MPI_SOURCE
```

在 Fortran 90 风格中，源是 Status 数组中的一个索引：

```fortran
!! anysource.F90
  integer :: status(MPI_STATUS_SIZE)
         allocate(recv_buffer(ntids-1))
         do p=0,ntids-2
            call MPI_Recv(recv_buffer(p+1),1,MPI_INTEGER,&
                 MPI_ANY_SOURCE,0,comm,status,err)
            sender = status(MPI_SOURCE)
```

#notebox("MPL", [Status 查询], [
  `status` 对象可以查询：

  ```cpp
  int source = recv_status.source();
  ```

  同样还有标签：

  ```cpp
  mpl::tag_t t = recv_status.tag();
  ```
])

为对称起见，有一个函数 `MPI_Status_set_source` 用于设置状态对象中记录的源。

#subsec("4.3.2", "标签")

在某些情况下，接收操作可以使用标签通配符 `MPI_ANY_TAG`。消息的实际*标签*可以从状态结构的 `MPI_TAG` 成员获得。

需要这样做的场合并不多：

- 来自单个源的消息（即使是非阻塞的）是*不超车*的。这意味着消息可以通过顺序来区分。
- 来自多个源的消息可以通过源字段区分。
- 如果信息编码在标签中，可能需要取回消息标签。
- 在混合计算中，不超车论证不适用：两个线程发送的消息可能没有 MPI 强制的顺序。见第 45.1 节的例子。

#notebox("MPL", [消息标签], [
  MPL 在处理标签方面与其他 API 不同：标签不直接是整数，而是 `tag_t` 类的对象。

  ```cpp
  // sendrecv.cxx
  mpl::tag_t t0(0);
  comm_world.sendrecv
    ( mydata,sendto,t0,
      leftdata,recvfrom,t0 );
  ```

  `tag_t` 类有几个方法，例如 `mpl::tag_t::any()`（对应接收调用中的 `MPI_ANY_TAG` 通配符）和 `mpl::tag_t::up()`（最大标签，从 `MPI_TAG_UB` 属性获得）。
])

#notebox("MPL", [标签类型], [
  标签是 `int` 或 `enum` 类型：

  ```cpp
      template<typename T>
    tag_t (T t);
    tag_t (int t);
  ```

  例如：

  ```cpp
  // inttag.cxx
  enum class pingpongtag : int { ping=1, pong=2 };
  int pinger = 0, ponger = world.size()-1;
  if (world.rank()==pinger) {
    world.send(x, ponger, pingpongtag::ping);
    world.recv(x, ponger, pingpongtag::pong);
  } else if (world.rank()==ponger) {
    world.recv(x, pinger, pingpongtag::ping);
    world.send(x, pinger, pingpongtag::pong);
  }
  ```
])

为对称起见，有一个函数 `MPI_Status_set_tag` 用于设置状态对象中记录的标签。

#subsec("4.3.3", "错误")

对于返回单个状态的函数，任何错误都作为函数结果返回。对于返回多个状态的函数（如 `MPI_Waitall`），某个接收中出现错误由结果 `MPI_ERR_IN_STATUS` 表示。接收操作期间的任何*错误*可以在状态结构的 `MPI_ERROR` 成员中找到。

为对称起见，有一个函数 `MPI_Status_set_error` 用于设置状态对象中记录的错误。

#subsec("4.3.4", "计数")

如果接收到的数据量事先未知，可以用 `MPI_Get_count` 求出接收到的*元素计数*：

```c
// count.c
if (procid==0) {
  int sendcount = (rand()>.5) ? N : N-1;
  MPI_Send( buffer,sendcount,MPI_FLOAT,target,0,comm );
} else if (procid==target) {
  MPI_Status status;
  int recvcount;
  MPI_Recv( buffer,N,MPI_FLOAT,0,0, comm, &status );
  MPI_Get_count(&status,MPI_FLOAT,&recvcount);
  printf("Received %d elements\n",recvcount);
}
```

```fortran
!! count.F90
  if (procid==0) then
     sendcount = N
     call random_number(fraction)
     if (fraction>.5) then
        print *,"One less" ; sendcount = N-1
     end if
     call MPI_Send( buffer,sendcount,MPI_REAL,target,0,comm )
  else if (procid==target) then
    call MPI_Recv( buffer,N,MPI_REAL,0,0, comm, status )
    call MPI_Get_count(status,MPI_FLOAT,recvcount)
    print *,"Received",recvcount,"elements"
 end if
```

```text
make[3]: `count' is up to date.
TACC:  Starting up job 4051425
TACC:  Setting up parallel environment for MVAPICH2+mpispawn.
TACC:  Starting parallel tasks...
 One less
 Received           9 elements
TACC:  Shutdown complete. Exiting.
```

这可能是必要的，因为 `MPI_Recv` 的 `count` 参数是缓冲区大小，而不是实际接收的数据项数量。

说明：

- 与源和标签不同，消息计数不直接是状态结构的成员。
- 返回的 `count` 是指定数据类型的元素数。如果这是派生类型（第 6.3 节），它不同于预定义数据类型元素的数量。要得到后者，使用 `MPI_Get_elements` 或 `MPI_Get_elements_x`，它们返回基本元素的数量。

#notebox("MPL", [接收计数], [
  `get_count` 函数是状态对象的方法。参数类型通过模板处理：

  ```cpp
  // recvstatus.cxx
  double pi=0;
  auto s = comm_world.recv(pi, 0);  // receive from rank 0
  int c = s.get_count<double>();
  std::cout << "got : " << c << " scalar(s): " << pi << '\n';
  ```
])

#subsec("4.3.5", "例子：从任意源接收")

考虑最后一个进程从其他每个进程接收的例子。我们可以把它实现为循环：

```c
for (int p=0; p<nprocs-1; p++)
  MPI_Recv( /* from source= */ p );
```

但如果消息乱序到达，这可能造成空闲时间。

相反，我们使用 `MPI_ANY_SOURCE` 指示符给接收调用一个通配行为：用它作为 `source` 值，表示接受来自通信器中任意源的消息，消息只按标签值匹配。（注意接收缓冲区的大小和类型不用于消息匹配！）

然后我们通过 `MPI_SOURCE` 字段从 `MPI_Status` 对象中取回实际的源：

```c
// anysource.c
if (procno==nprocs-1) {
  /*
   * The last process receives from every other process
   */
  int *recv_buffer;
  recv_buffer = (int*) malloc((nprocs-1)*sizeof(int));

  /*
   * Messages can come in in any order, so use MPI_ANY_SOURCE
   */
  MPI_Status status;
  for (int p=0; p<nprocs-1; p++) {
    err = MPI_Recv(recv_buffer+p,1,MPI_INT, MPI_ANY_SOURCE,0,comm,
              &status); CHK(err);
    int sender = status.MPI_SOURCE;
    printf("Message from sender=%d: %d\n",
             sender,recv_buffer[p]);
  }
  free(recv_buffer);
} else {
  /*
   * Each rank waits an unpredictable amount of time,
   * then sends to the last process in line.
   */
  float randomfraction = (rand() / (double)RAND_MAX);
  int randomwait = (int) ( nprocs * randomfraction );
  printf("process %d waits for %e/%d=%d\n",
           procno,randomfraction,nprocs,randomwait);
  sleep(randomwait);
  err = MPI_Send(&randomwait,1,MPI_INT, nprocs-1,0,comm); CHK(err);
}
```

```python
## anysource.py
rstatus = MPI.Status()
comm.Recv(rbuf,source=MPI.ANY_SOURCE,status=rstatus)
print("Message came from %d" % rstatus.Get_source())
```

管理者-工作者模型是一种设计模式，它提供了检查 `MPI_Status` 对象 `MPI_SOURCE` 字段的机会，该对象描述接收到的数据。所有工作者进程通过等待随机时间来模拟工作，而管理者进程接受来自任意源的消息。

在第 49 章，你可以用这个模型做编程项目。

#sec("4.4", "更多关于点对点通信")

#subsec("4.4.1", "消息探测")

MPI 接收调用指定接收缓冲区，其大小必须足以容纳发送的任何数据。如果你确实不知道要发送多少数据，又不想超额分配接收缓冲区，可以使用探测（probe）调用。

例程 `MPI_Probe` 和 `MPI_Iprobe`（另见第 15.6 节）接受一条消息但不复制数据。当探测告诉你有一条消息时，可以用 `MPI_Get_count`（第 4.3.4 节）确定它的大小，分配足够大的接收缓冲区，然后做一次普通接收来复制数据。

```c
// probe.c
if (procno==receiver) {
  MPI_Status status;
  MPI_Probe(sender,0,comm,&status);
  int count;
  MPI_Get_count(&status,MPI_FLOAT,&count);
  float recv_buffer[count];
  MPI_Recv(recv_buffer,count,MPI_FLOAT, sender,0,comm,MPI_STATUS_IGNORE);
} else if (procno==sender) {
  float buffer[buffer_size];
  ierr = MPI_Send(buffer,buffer_size,MPI_FLOAT, receiver,0,comm); CHK(ierr);
}
```

在多线程环境中，`MPI_Probe` 调用存在一个问题：可能发生以下场景。

1. 一个线程通过探测确定某条消息已经到达。
2. 它发出阻塞接收调用以接收该消息……
3. 但在探测与接收调用之间，另一个线程已经接收了这条消息。
4. ……于是第一个线程被阻塞，却没有消息可接收。

这由 `MPI_Mprobe` 解决：成功探测后，它从匹配队列（可被接收调用匹配的消息列表）中移除该消息。匹配到探测的线程随后通过 `MPI_Message` 类型的对象，对该消息发出 `MPI_Mrecv` 调用。

#subsec("4.4.2", "错误")

MPI 例程在成功完成时返回 `MPI_SUCCESS`。发送和接收操作在完成时可能返回以下错误码（详见第 15.4.1 节）：`MPI_ERR_COMM`、`MPI_ERR_COUNT`、`MPI_ERR_TYPE`、`MPI_ERR_TAG`、`MPI_ERR_RANK`。

#subsec("4.4.3", "消息信封")

除了裸数据之外，每条消息还有一个*消息信封*（message envelope）。它包含足够的信息来区分不同消息：源、目的、标签、通信器。

#sec("4.5", "复习题")

对于所有判断题，如果回答“错误”，请给出一行理由。

#review-box("4.16", [描述一个涉及三个处理器的死锁场景。])

#review-box("4.17", [判断正误：在一个处理器上用 `MPI_Isend` 发送的消息，可以在另一个处理器上用 `MPI_Recv` 接收。])

#review-box("4.18", [判断正误：在一个处理器上用 `MPI_Send` 发送的消息，可以在另一个处理器上用 `MPI_Irecv` 接收。])

#review-box("4.19", [为什么 `MPI_Irecv` 调用没有 `MPI_Status` 参数？])

#review-box("4.20", [
  假设你在测试乒乓计时。为什么通常不建议用进程 0 和 1 作为源和目标处理器？你能给出更好的选择吗？
])

#review-box("4.21", [在单边通信中，`origin`、`target`、`fence`、`window` 这几个概念之间有什么关系？])

#review-box("4.22", [单边数据传输的三个例程是什么？])

#review-box("4.23", [
  在下面的代码片段中，假设所有缓冲区都已分配足够大小。对每个片段说明是否会死锁，并讨论性能问题。

  ```c
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Send(sbuffer,buflen,MPI_INT,p,0,comm);
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Recv(rbuffer,buflen,MPI_INT,p,0,comm,MPI_STATUS_IGNORE);
  ```

  ```c
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Recv(rbuffer,buflen,MPI_INT,p,0,comm,MPI_STATUS_IGNORE);
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Send(sbuffer,buflen,MPI_INT,p,0,comm);
  ```

  ```c
  int ireq = 0;
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Isend(sbuffers[p],buflen,MPI_INT,p,0,comm,&(requests[ireq++]));
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Recv(rbuffer,buflen,MPI_INT,p,0,comm,MPI_STATUS_IGNORE);
  MPI_Waitall(nprocs-1,requests,MPI_STATUSES_IGNORE);
  ```

  ```c
  int ireq = 0;
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Irecv(rbuffers[p],buflen,MPI_INT,p,0,comm,&(requests[ireq++]));
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Send(sbuffer,buflen,MPI_INT,p,0,comm);
  MPI_Waitall(nprocs-1,requests,MPI_STATUSES_IGNORE);
  ```

  ```c
  int ireq = 0;
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Irecv(rbuffers[p],buflen,MPI_INT,p,0,comm,&(requests[ireq++]));
  MPI_Waitall(nprocs-1,requests,MPI_STATUSES_IGNORE);
  for (int p=0; p<nprocs; p++)
    if (p!=procid)
      MPI_Send(sbuffer,buflen,MPI_INT,p,0,comm);
  ```

  Fortran 代码类似：

  ```fortran
  do p=0,nprocs-1
     if (p/=procid) then
        call MPI_Send(sbuffer,buflen,MPI_INTEGER,p,0,comm,ierr)
     end if
  end do
  do p=0,nprocs-1
     if (p/=procid) then
        call MPI_Recv(rbuffer,buflen,MPI_INTEGER,p,0,comm,MPI_STATUS_IGNORE,ierr)
     end if
  end do
  ```
])

#review-box("4.24", [
  考虑环形通信：

  ```c
      int
      next = (mytid+1) % ntids,
      prev = (mytid+ntids-1) % ntids;
  ```

  每个进程向 `next` 发送，从 `prev` 接收。

  防止死锁的常规方案是同时使用 `MPI_Isend` 和 `MPI_Irecv`。发送和接收在等待调用时完成。但等待调用的顺序有影响吗？

  ```c
  // ring3.c
  MPI_Request req1,req2;
  MPI_Irecv(&y,1,MPI_DOUBLE,prev,0,comm,&req1);
  MPI_Isend(&x,1,MPI_DOUBLE,next,0,comm,&req2);
  MPI_Wait(&req1,MPI_STATUS_IGNORE);
  MPI_Wait(&req2,MPI_STATUS_IGNORE);
  ```

  ```c
  // ring4.c
  MPI_Request req1,req2;
  MPI_Irecv(&y,1,MPI_DOUBLE,prev,0,comm,&req1);
  MPI_Isend(&x,1,MPI_DOUBLE,next,0,comm,&req2);
  MPI_Wait(&req2,MPI_STATUS_IGNORE);
  MPI_Wait(&req1,MPI_STATUS_IGNORE);
  ```

  可以一个用非阻塞、一个用阻塞调用吗？这些场景会阻塞吗？

  ```c
  // ring1.c
  MPI_Request req;
  MPI_Issend(&x,1,MPI_DOUBLE,next,0,comm,&req);
  MPI_Recv(&y,1,MPI_DOUBLE,prev,0,comm,
           MPI_STATUS_IGNORE);
  MPI_Wait(&req,MPI_STATUS_IGNORE);
  ```

  ```c
  // ring2.c
  MPI_Request req;
  MPI_Irecv(&y,1,MPI_DOUBLE,prev,0,comm,&req);
  MPI_Ssend(&x,1,MPI_DOUBLE,next,0,comm);
  MPI_Wait(&req,MPI_STATUS_IGNORE);
  ```
])
