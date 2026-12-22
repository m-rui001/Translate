#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(5, "MPI 专题：通信模式", "MPI topic: Communication modes")

#sec("5.1", "持久通信")

可以想象，建立一次通信会带来一些开销；如果相同的通信结构重复很多次，就可以避免这部分开销。

持久通信（persistent communication）是一种处理重复通信事务的机制，其中事务的参数（发送者、接收者、标签、根、缓冲区地址/类型/大小）保持不变，只有缓冲区内容在事务之间可能变化。

1. 对于非阻塞通信 `MPI_Ixxx`（点对点和集合通信都包括），存在一个持久变体 `MPI_Xxx_init`，调用序列相同。`init` 调用产生一个 `MPI_Request` 输出参数，可用于测试通信是否完成。
2. `init` 例程并不启动实际通信，这由 `MPI_Start` 完成；多个请求则用 `MPI_Startall`。
3. 随后可以使用任何 MPI 等待调用结束通信。
4. 通信可以用另一次 `start` 调用重新启动。
5. 等待调用不会释放请求对象，因为它可以用于重复发生的事务。请求对象只能用 `MPI_Request_free` 释放。

```c
MPI_Send_init( /* ... */ &request);
while ( /* ... */ ) {
  MPI_Start( request );
  MPI_Wait( request, &status );
}
MPI_Request_free( & request );
```

#notebox("MPL", [持久请求], [
  MPL 从持久 `init` 例程返回 `prequest`，而不是 `irequest`：

  ```cpp
  template<typename T>
  prequest send_init (const T &data, int dest, tag t=tag(0)) const;
  ```

  同样，有 `prequest_pool` 而不是 `irequest_pool`。
])

#subsec("5.1.1", "持久点对点通信")

主要的持久点对点例程是 `MPI_Send_init`（调用序列与 `MPI_Isend` 相同）和 `MPI_Recv_init`（调用序列与 `MPI_Irecv` 相同）。

下面的例子用持久通信实现乒乓。由于在 `ping` 进程上发送和接收都使用持久操作，我们用 `MPI_Startall` 同时启动两者，用 `MPI_Waitall` 测试它们是否完成。（启动单个持久传输用 `MPI_Start`。）

```c
// persist.c
if (procno==src) {
  /*
   * Send ping, receive pong
   */
  MPI_Send_init
    (send,s,MPI_DOUBLE,tgt,0,comm,
     requests+0);
  MPI_Recv_init
    (recv,s,MPI_DOUBLE,tgt,0,comm,
     requests+1);
  for (int n=0; n<NEXPERIMENTS; n++) {
    fill_buffer(send,s,n);
    MPI_Startall(2,requests);
    MPI_Waitall(2,requests,
                MPI_STATUSES_IGNORE);
    int r = chck_buffer(send,s,n);
    if (!r) printf("buffer problem %d\n",s);
  }
} else if (procno==tgt) {
  /*
   * Receive ping, send pong
   */
  MPI_Send_init
    (recv,s,MPI_DOUBLE,src,0,comm,
     requests+0);
  MPI_Recv_init
    (recv,s,MPI_DOUBLE,src,0,comm,
     requests+1);
  for (int n=0; n<NEXPERIMENTS; n++) {
    // receive
    MPI_Start(requests+1);
    MPI_Wait(requests+1,MPI_STATUS_IGNORE);
    // send
    MPI_Start(requests+0);
    MPI_Wait(requests+0,MPI_STATUS_IGNORE);
  }
}
MPI_Request_free(requests+0);
MPI_Request_free(requests+1);
```

```text
make[3]: `persist' is up to date.
TACC:  Starting up job 4328411
TACC:  Starting parallel tasks...
Pingpong size=1: t=1.2123e-04
Pingpong size=10: t=4.2826e-06
Pingpong size=100: t=7.1507e-06
Pingpong size=1000: t=1.2084e-05
Pingpong size=10000: t=3.7668e-05
Pingpong size=100000: t=3.4415e-04
Persistent size=1: t=3.8177e-06
Persistent size=10: t=3.2410e-06
Persistent size=100: t=4.0468e-06
Persistent size=1000: t=1.1525e-05
Persistent size=10000: t=4.1672e-05
Persistent size=100000: t=2.8648e-04
TACC:  Shutdown complete. Exiting.
```

（想一想：为什么发送方使用 `MPI_Startall` 和 `MPI_Waitall`，而接收方却两次使用 `MPI_Start` 和 `MPI_Wait`？）

```python
## persist.py
requests = [ None ] * 2
sendbuf = np.ones(size,dtype=int)
recvbuf = np.ones(size,dtype=int)
if procid==src:
    print("Size:",size)
    times[isize] = MPI.Wtime()
    for n in range(nexperiments):
        requests[0] = comm.Isend(sendbuf[0:size],dest=tgt)
        requests[1] = comm.Irecv(recvbuf[0:size],source=tgt)
        MPI.Request.Waitall(requests)
        sendbuf[0] = sendbuf[0]+1
    times[isize] = MPI.Wtime()-times[isize]
elif procid==tgt:
    for n in range(nexperiments):
        comm.Recv(recvbuf[0:size],source=src)
        comm.Send(recvbuf[0:size],dest=src)
```

与普通发送命令一样，其他发送模式也有持久变体：

- `MPI_Bsend_init`：带缓冲的通信，第 5.5 节；
- `MPI_Ssend_init`：同步通信，第 5.3.1 节；
- `MPI_Rsend_init`：就绪发送，第 15.10 节。

#subsec("5.1.2", "持久集合通信")

#notebox("MPI-4", [持久集合通信], [
  每个集合通信调用都有一个持久变体。与持久点对点调用（第 5.1.1 节）一样，它们的调用序列与非持久变体基本相同，只是多出：

  - 一个 `MPI_Info` 参数，用于传递系统相关的提示；
  - 一个额外的末尾 `MPI_Request` 参数。

  （例如见 `MPI_Allreduce_init`。）这个请求（或来自多次调用的请求数组）可以随后被 `MPI_Start`（或 `MPI_Startall`）用来发起实际通信。

  ```c
  // powerpersist1.c
  double localnorm,globalnorm=1.;
  MPI_Request reduce_request;
  MPI_Allreduce_init
    ( &localnorm,&globalnorm,1,MPI_DOUBLE,MPI_SUM,
      comm,MPI_INFO_NULL,&reduce_request);
  for (int it=0; ; it++) {
    /*
     * Matrix vector product
     */
    matmult(indata,outdata,buffersize);

  // start computing norm of output vector
    localnorm = local_l2_norm(outdata,buffersize);
    double old_globalnorm = globalnorm;
    MPI_Start( &reduce_request );

  // end computing norm of output vector
    MPI_Wait( &reduce_request,MPI_STATUS_IGNORE );
    globalnorm = sqrt(globalnorm);
  // now `globalnorm' is the L2 norm of `outdata'
    scale(outdata,indata,buffersize,1./globalnorm);
  }
  MPI_Request_free( &reduce_request );
  ```

  几点说明：

  - 元数据数组（如计数和数据类型数组）在 `MPI_Request_free` 调用之前不得修改。
  - 初始化调用是非局部的（对于持久集合通信这种特殊情况），因此它可能阻塞，直到所有进程都执行了初始化。
  - 可以初始化多个持久集合通信，此时它们遵循与普通集合通信相同的限制，特别是顺序限制。因此下面的代码是错误的：

  ```c
  // WRONG
  if (procid==0) {
    MPI_Reduce_init( /* ... */ &req1);
    MPI_Bcast_init( /* ... */ &req2);
  } else {
    MPI_Bcast_init( /* ... */ &req2);
    MPI_Reduce_init( /* ... */ &req1);
  }
  ```

  不过，初始化之后，start 调用可以按任意顺序进行，不同进程之间的顺序也可以不同。

  可用的持久集合通信有：`MPI_Barrier_init`、`MPI_Bcast_init`、`MPI_Reduce_init`、`MPI_Allreduce_init`、`MPI_Reduce_scatter_init`、`MPI_Reduce_scatter_block_init`、`MPI_Gather_init`、`MPI_Gatherv_init`、`MPI_Allgather_init`、`MPI_Allgatherv_init`、`MPI_Scatter_init`、`MPI_Scatterv_init`、`MPI_Alltoall_init`、`MPI_Alltoallv_init`、`MPI_Alltoallw_init`、`MPI_Scan_init`、`MPI_Exscan_init`。

  #remark-box[持久操作可以按任意顺序启动。不过，如果所有进程以相同顺序启动持久集合通信，就可以进行系统相关的优化。在 MPI 4.1 中，可以把 info 键 `mpi_assert_strict_persistent_collective_ordering` 设为 `true` 来声明这一点。（info 对象见第 15.3.1 节。）该值必须在通信器的所有进程上相同地设置。]
])

#subsec("5.1.3", "持久邻域通信")

#notebox("MPI-4", [邻域集合通信的 init], [
  邻域集合通信也有持久版本；见第 11.2.2 节：`MPI_Neighbor_allgather_init`、`MPI_Neighbor_allgatherv_init`、`MPI_Neighbor_alltoall_init`、`MPI_Neighbor_alltoallv_init`、`MPI_Neighbor_alltoallw_init`。
])

#sec("5.2", "分区通信")

#notebox("MPI-4", [分区通信], [
  分区通信（partitioned communication）是持久通信的一种变体，也使用 init/start/wait 序列。区别在于，现在一条消息可以逐块构造。

  - 普通的 `MPI_Send_init` 换成 `MPI_Psend_init`。注意存在 `MPI_Info` 参数，这一点与持久集合通信相同，而与持久发送/接收不同。
  - 之后，`MPI_Start` 并不真正启动传输；相反：
  - 消息的每个分区通过 `MPI_Pready` 分别声明为可发送。
  - `MPI_Wait` 调用完成操作，表示所有分区都已发送。

  一个常见场景是多线程环境，每个线程可以构造消息的一部分。使用分区消息意味着，部分构造好的消息缓冲区可以先行发送，而不必等待所有线程完成。

  表明消息的某些部分可以发送，使用以下调用之一：

  - `MPI_Pready`：单个分区；
  - `MPI_Pready_range`：一段分区；
  - `MPI_Pready_list`：显式枚举的分区列表。

  `MPI_Psend_init` 调用产生一个 `MPI_Request` 对象，可用于测试完整操作是否完成（见第 4.2.2 节和第 4.2.3 节）。

  ```c
  MPI_Request send_request;
  MPI_Psend_init
    (sendbuffer,nparts,SIZE,MPI_DOUBLE,tgt,0,
     comm,MPI_INFO_NULL,&send_request);
  for (int it=0; it<ITERATIONS; it++) {
    MPI_Start(&send_request);
    for (int ip=0; ip<nparts; ip++) {
      fill_buffer(sendbuffer,partitions[ip],partitions[ip+1],ip);
      MPI_Pready(ip,send_request);
    }
    MPI_Wait(&send_request,MPI_STATUS_IGNORE);
  }
  MPI_Request_free(&send_request);
  ```

  接收侧基本上是发送侧的镜像：

  ```c
  double *recvbuffer = (double*)malloc(bufsize*sizeof(double));
  MPI_Request recv_request;
  MPI_Precv_init
    (recvbuffer,nparts,SIZE,MPI_DOUBLE,src,0,
     comm,MPI_INFO_NULL,&recv_request);
  for (int it=0; it<ITERATIONS; it++) {
    MPI_Start(&recv_request); int r=1,flag;
    for (int ip=0; ip<nparts; ip++) // cycle this many times
      for (int ap=0; ap<nparts; ap++) { // check specific part
        MPI_Parrived(recv_request,ap,&flag);
        if (flag) {
          r *= chck_buffer
            (recvbuffer,partitions[ap],partitions[ap+1],ap);
          break; }
      }
    MPI_Wait(&recv_request,MPI_STATUS_IGNORE);
  }
  MPI_Request_free(&recv_request);
  ```

  - 分区发送只能与分区接收匹配，因此从 `MPI_Precv_init` 开始。
  - 分区的到达可以用 `MPI_Parrived` 测试。
  - `MPI_Wait` 调用完成操作，表示所有分区都已到达。

  同样，接收 init 调用产生的 `MPI_Request` 对象可用于测试整个接收操作是否完成。
])

#sec("5.3", "同步与异步通信")

最容易把阻塞理解为与其他进程的一种同步形式，但这并不完全正确。同步本身是一个独立概念：如果确实与其他进程发生了协调，我们称之为*同步*通信；如果没有，则称为*异步*通信。阻塞只是指程序等待直到用户数据可以安全复用；在同步情况下，阻塞调用意味着数据确实已经传输，而在异步情况下，它只意味着数据已经传输到某个系统缓冲区。

#figbox("5.1", fig-block-sync(), [阻塞与同步性。])

四种可能的情况如图 5.1 所示。

#subsec("5.3.1", "同步发送操作")

MPI 有一些用于同步通信的例程，例如 `MPI_Ssend`。为了强调非阻塞与异步是不同的概念，还有一个 `MPI_Issend`，它是同步的但非阻塞。这些例程与不显式同步的变体调用序列相同，只是语义不同。

例子见第 4.1.4.2 节。

#sec("5.4", "局部与非局部操作")

MPI 标准并不规定通信是否缓冲。如果消息被缓冲，即使尚未发出对应的接收，发送调用也可以完成。见第 4.1.4.2 节。因此，在标准通信中，发送操作是*非局部*的：它的完成可能取决于对应的接收是否已经发出。局部操作就是非非局部的操作。

另一方面，带缓冲的通信（例程 `MPI_Bsend`、`MPI_Ibsend`、`MPI_Bsend_init`；第 5.5 节）是*局部*的：显式缓冲区的存在意味着无论接收是否已经发出，发送操作都可以完成。

同步发送（例程 `MPI_Ssend`、`MPI_Issend`、`MPI_Ssend_init`；第 15.10 节）再次是非局部的（即使是非阻塞变体），因为它只有在接收调用完成后才会完成。

最后，就绪模式发送（`MPI_Rsend`、`MPI_Irsend`）在以下意义上是非局部的：它唯一正确的用法是在对应的接收已经发出之后。

#sec("5.5", "带缓冲的通信")

#figbox("5.2", fig-bufferattach(), [通过附加缓冲区路由的用户通信。])

到现在你可能已经意识到，管理 MPI 中的缓冲区空间很重要：数据必须存在某处，要么在用户分配的数组中，要么在系统缓冲区中。使用带缓冲的通信是管理缓冲区空间的又一种方式。

1. 你分配自己的缓冲区空间，并把它附加到进程上。这个缓冲区不是发送缓冲区：它替代的是 MPI 库内部或网卡上使用的缓冲区空间；图 5.2。如果有高带宽内存可用，可以把缓冲区放在那里。（#notebox("MPI-4", [每个通信器/会话的缓冲区], [缓冲区也可以直接附加到通信器或会话上，见下文。])）
2. 发送时使用 `MPI_Bsend`（或其*局部*变体 `MPI_Ibsend`），其他发送和接收缓冲区照常使用。
3. 使用完带缓冲的发送后，分离缓冲区。

带缓冲发送的一个优点是它是非阻塞的：由于有保证足够长的缓冲区容纳消息，不必等待接收进程。

下面说明带缓冲发送的用法：

```c
// bufring.c
int bsize = BUFLEN*sizeof(float);
float
  *sbuf = (float*) malloc( bsize ),
  *rbuf = (float*) malloc( bsize );
MPI_Pack_size( BUFLEN,MPI_FLOAT,comm,&bsize);
bsize += MPI_BSEND_OVERHEAD;
float
  *buffer = (float*) malloc( bsize );

MPI_Buffer_attach( buffer,bsize );
err = MPI_Bsend(sbuf,BUFLEN,MPI_FLOAT,next,0,comm);
MPI_Recv (rbuf,BUFLEN,MPI_FLOAT,prev,0,comm,MPI_STATUS_IGNORE);
MPI_Buffer_detach( &buffer,&bsize );
```

#subsec("5.5.1", "缓冲区的处理")

如果直接用 `MPI_Buffer_attach` 把缓冲区附加到 MPI 进程上，每个进程只能有一个缓冲区。

#notebox("MPI-4", [通信器上的缓冲区], [
  从 MPI 4.1 开始，可以用 `MPI_Comm_attach_buffer` 和 `MPI_Comm_detach_buffer` 为每个通信器设置缓冲区。同样还有 `MPI_Session_attach_buffer` 和 `MPI_Session_detach_buffer`。

  另外还有 `MPI_Comm_flush_buffer`、`MPI_Session_flush_buffer`，以及全局函数 `MPI_Buffer_flush`。
])

缓冲区大小应足以容纳所有同时未完成的 `MPI_Bsend` 调用。可以用 `MPI_Pack_size` 计算所需缓冲区大小；见第 6.8 节。另外还需要加上 `MPI_BSEND_OVERHEAD` 项。见上面的代码片段。

#notebox("MPI-4", none, [
  从 MPI 4.1 开始，可以在任何附加例程中把 `buffer` 参数指定为 `MPI_BUFFER_AUTOMATIC` 来启用无限制缓冲。此时 `size` 参数被忽略。
])

缓冲区用 `MPI_Buffer_detach` 分离。它返回缓冲区的地址和大小；该调用会阻塞，直到所有带缓冲的消息都已投递。

注意 `MPI_Buffer_attach` 和 `MPI_Buffer_detach` 的缓冲区参数都是 `void*`，但：

- 在附加例程中，它是缓冲区的地址；
- 在分离例程中，它是缓冲区指针的地址。

这样做是为了让分离例程可以把缓冲区指针清零。

虽然带缓冲发送像 `MPI_Isend` 一样是非阻塞的，但没有对应的等待调用。可以通过下面的方式强制投递：

```c
MPI_Buffer_detach( &b, &n );
MPI_Buffer_attach( b, n );
```

#notebox("MPL", [带缓冲发送], [
  创建和附加缓冲区通过 `bsend_buffer` 完成，辅助例程 `bsend_size` 帮助计算缓冲区大小：

  ```cpp
  // bufring.cxx
  vector<float> sbuf(BUFLEN), rbuf(BUFLEN);
  int size{ comm_world.bsend_size<float>(mpl::contiguous_layout<float>(BUFLEN)) };
  mpl::bsend_buffer buff(size);
  comm_world.bsend(sbuf.data(),mpl::contiguous_layout<float>(BUFLEN), next);
  ```

  常量 `mpl::bsend_overhead` 通过 `constexpr` 等于 MPI 常量 `MPI_BSEND_OVERHEAD`。
])

#notebox("MPL", [缓冲区的附加与分离], [
  有一个单独的附加例程，但通常由 `bsend_buffer` 的构造函数调用。同样，分离例程在缓冲区析构函数中调用。

  ```cpp
  void mpl::environment::buffer_attach (void *buff, int size);
  std::pair< void *, int > mpl::environment::buffer_detach ();
  ```
])

#subsec("5.5.2", "带缓冲发送调用")

可能的错误码有：

- `MPI_SUCCESS`：例程成功完成；
- `MPI_ERR_BUFFER`：缓冲区指针无效，通常意味着你提供了空指针；
- `MPI_ERR_INTERN`：检测到 MPI 内部错误。

异步版本是 `MPI_Ibsend`，持久版本（见第 5.1 节）是 `MPI_Bsend_init`。

#subsec("5.5.3", "局部行为")

附加例程是局部的；分离和刷新例程是非局部的。
