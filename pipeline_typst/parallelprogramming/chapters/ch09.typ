#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(9, "单边通信", "One-sided communication")

前面看到的是双边类型的点对点操作：它们要求发送方和接收方协作。这种协作可以很松散：你可以用 `MPI_ANY_SOURCE` 投递接收，但必须既有发送调用又有接收调用。这种双边性有时会成为限制。考虑接收进程是数据的动态函数：

```c
x = f();
p = hash(x);
MPI_Send( x, /* to: */ p );
```

问题在于：`p` 怎么知道要投递接收？其他人又怎么知道不要投递？

本节介绍单边通信例程：一个进程可以执行 `put` 或 `get` 操作，向另一个处理器写数据或从它读数据，而无需那个处理器的参与。

在单边 MPI 操作中（标准中称为远程内存访问 RMA，其他文献中称为远程直接内存访问 RDMA），仍涉及两个进程：发起传输的源进程（origin，无论 `put` 还是 `get`），以及其内存被访问的目标进程（target）。与双边操作不同，目标不执行与源操作相对应的动作。

这并不意味着源可以在任意时刻访问目标上的任意数据。首先，MPI 中的单边通信只限于访问目标上明确声明的内存区域：目标声明一块可被其他进程访问的内存，称为窗口（window）。窗口限制了源进程访问目标内存的方式：你只能从窗口 `get` 数据或把数据 `put` 到窗口；其他内存对其他进程不可达。在源上则没有这种限制：任何数据都可以作为 `put` 的源或 `get` 操作的目的地。

窗口的替代方案是分布式共享内存或虚拟共享内存：内存是分布的，但表现得像共享一样。UPC 等所谓分区全局地址空间（PGAS）语言就使用这种模型。

在单边通信内，MPI 有两种模式：主动 RMA 和被动 RMA。在主动 RMA（或主动目标同步）中，目标对可访问其窗口的时间段（epoch）设定边界。这种模式的主要优点是源程序可以执行许多小传输，它们在幕后被聚合。这适合按带超级步的 BSP 模式组织的应用。主动 RMA 的行为很像以 `MPI_Waitall` 收尾的异步传输。

在被动 RMA（或被动目标同步）中，目标进程不对何时可访问其窗口设限（UPC 等 PGAS 语言就基于此模型：数据可随意读写）。虽然能随时读写目标很直观，但也有问题：例如它要求目标上有一个远程代理，这可能干扰主线程执行，或反之可能不在最佳时刻被激活。被动 RMA 也很难调试，可能导致竞态条件。

== 窗口

#figbox("9.1", image("../figures/img/one-sided-window.png", width: 78%), [用于单边数据访问的窗口的集合定义])

在单边通信中，每个处理器可以让一块称为窗口的内存区域可供单边传输使用。它存储在 `MPI_Win` 类型变量中。进程可以把自身内存中的任意项（不限于任何窗口）put 到另一个进程的窗口，或从另一个进程的窗口 get 到自己的内存中。

窗口可刻画如下：

- 窗口定义在某个通信器上，所以创建调用是集合的；见图9.1。
- 窗口大小可以在每个进程上单独设置。允许大小为零，但由于窗口创建是集合的，不能跳过创建调用。
- 可以为窗口设置“位移单位”：这是用作索引单位的字节数。例如使用 `sizeof(double)` 作为位移单位时，向位置 8 的 `MPI_Put` 将写到第 8 个 `double`。这比指定第 64 个字节更容易。
- 窗口是 put 操作中数据的目标，或 get 操作中数据的源；见图9.2。
- 窗口可以关联内存，因此需要用 `MPI_Win_free` 显式释放。

典型调用如下：

```c
MPI_Info info;
MPI_Win window;
MPI_Win_allocate( /* size info */, info, comm, &memory, &window );
// do put and get calls
MPI_Win_free( &window );
```

#figbox("9.2", image("../figures/img/one-sided-getput.png", width: 78%), [进程内存与窗口之间的 put 和 get])

=== 窗口的创建与释放

窗口内存在初看之下是用户空间中的普通数据。可以通过多种方式把数据关联到窗口：

+ 可以把用户缓冲区传给 `MPI_Win_create`。该缓冲区可以是普通数组，也可以用 `MPI_Alloc_mem` 创建（前者可能无法锁定窗口；见第9.4节）。
+ 可以让 MPI 分配，以便 MPI 对内存放置进行各种优化。用户代码随后从 MPI 接收数据指针。这又有两种方式：
  - 用 `MPI_Win_allocate` 在一次调用中创建数据和窗口。
  - 如果通信器位于共享内存上（第7.4.1节），可以用 `MPI_Win_allocate_shared` 在该共享内存中创建窗口。这对 MPI 共享内存有用；见第12章。
+ 最后，可以用 `MPI_Win_create_dynamic` 创建窗口，它会推迟分配；见第9.5.3节。

首先，`MPI_Win_create` 从内存指针创建窗口。数据数组不能是 `PARAMETER` 或 `static const`。

大小参数以字节计。在 C 中可以用 `sizeof` 运算符计算：

```c
// putfencealloc.c
MPI_Win the_window;
int *window_data;
MPI_Win_allocate(2*sizeof(int),sizeof(int),
		   MPI_INFO_NULL,comm,
		   &window_data,&the_window);
```

在 Fortran 中做这种计算见相应小节。

#notebox("Python", [位移字节计算], [
计算字节位移时，下面是一种查找 numpy 数据类型大小的好方法：
```python
## putfence.py
intsize = np.dtype('int').itemsize
window_data = np.zeros(2,dtype=int)
win = MPI.Win.Create(window_data,intsize,comm=comm)
```
])

接下来，可以用 `MPI_Win_allocate` 从 MPI 获得内存，它以数据指针作为输出。注意 C 签名中的 `void*`；仍然需要传入指针的指针：

```c
double *window_data;
MPI_Win_allocate( ... &window_data ... );
```

例程 `MPI_Alloc_mem` 只执行 `MPI_Win_allocate` 中的分配部分，之后还需要 `MPI_Win_create`。

- `MPI_ERR_NO_MEM` 错误表示无法分配内存。

#notebox("MPI-4", [对齐用的 Info 键], [
- 通过指定 `MPI_Info` 键 `mpi_minimum_memory_alignment`，可以对分配的内存进行对齐。
- 分配的内存类型可以用 info 键控制；见第9.5.2节。
- info 键 `mpi_accumulate_granularity` 可用于区分那些吞吐量（或更确切地说延迟）更重要的累加操作。该键的整数值表示两次同步之间的字节数；它也可以表示原子写入的字节数（MPI 4.1）。
])

这块内存用 `MPI_Free_mem` 释放：

```c
// getfence.c
int *number_buffer = NULL;
MPI_Alloc_mem
  ( /* size: */ 2*sizeof(int),
    MPI_INFO_NULL,&number_buffer);
MPI_Win_create
  ( number_buffer,2*sizeof(int),sizeof(int),
    MPI_INFO_NULL,comm,&the_window);
MPI_Win_free(&the_window);
MPI_Free_mem(number_buffer);
```

（注意 free 调用中缺少取地址符！）

如果没有特殊内存区域，这些调用就归结为 `malloc` 和 `free`；SGI 是这种内存确实存在的一个例子。

窗口用集合调用 `MPI_Win_free` 释放，它把窗口句柄设为 `MPI_WIN_NULL`。只有在所有 RMA 操作都已结束（通过 `MPI_Win_fence`、`MPI_Win_wait`、`MPI_Win_complete`、`MPI_Win_unlock`，视情况而定）后才能调用它。如果窗口内存是由 MPI 通过 `MPI_Win_allocate` 或 `MPI_Win_allocate_shared` 内部署的，它会被释放。用于窗口的用户内存可以在 `MPI_Win_free` 之后释放。第9.5.1节还会更多讨论窗口内存。

#notebox("Python", [窗口缓冲区], [
与 C 不同，Python 的窗口分配调用不返回指向缓冲区内存的指针，而是返回 `MPI.memory` 对象。如果你需要裸内存，有以下选项：
- 窗口对象暴露 Python 缓冲区接口，所以可以做 Python 风格的操作：
```c
mview = memoryview(win)
array = numpy.frombuffer(win, dtype='i4')
```
- 如果你确实想要原始基址指针（整数），可以这样做：
```c
base, size, disp_unit = win.atts
base = win.Get_attr(MPI.WIN_BASE)
```
- 可以使用 mpi4py 内建的类似 memoryview/buffer 的类型，但我不推荐；使用上面的 NumPy 好得多：
```c
mem = win.tomemory() # type(mem) is MPI.memory, similar to memoryview, but quite limited in functionality
base = mem.address
size = mem.nbytes
```
])

=== 地址运算

使用窗口涉及一定量的地址运算，即 `MPI_Aint`。见第6.2.4节中的 `MPI_Aint_add` 和 `MPI_Aint_diff`。

== 主动目标同步：epoch

单边通信相比双边有一个明显复杂之处：如果你执行 put 调用而不是 send，接收方怎么知道数据已经到了？让目标知晓状态的过程称为“同步”，有多种机制。首先考虑主动目标同步。这里目标知道传输可能何时发生（通信 epoch），但自己不进行任何与数据相关的调用。

本节先看第一种机制：使用栅栏操作 `MPI_Win_fence`。该操作在窗口的通信器上是集合的。（主动目标同步的另一种更精细的机制在第9.2.2节讨论。）

两个栅栏之间的间隔称为一个 epoch。粗略地说，在一个 epoch 中你可以执行单边通信调用，在结束栅栏之后所有这些通信都已结束。

```c
MPI_Win_fence(0,win);
MPI_Get( /* operands */, win);
MPI_Win_fence(0, win);
// the `got' data is available
```

在两个栅栏之间窗口处于暴露状态，期间不应当在本地访问它。如果确实需要本地访问，可以为此使用 RMA 操作。另外，只能有一个远程进程执行 `put`；允许多个 `accumulate` 访问。

栅栏与其他窗口调用一样是集合操作。这意味着它们在进程间隐含一定量的同步。考虑：

```c
MPI_Win_fence( ... win ... ); // start an epoch
if (mytid==0) // do lots of work
MPI_Win_fence( ... win ... ); // end the epoch
```

假设所有进程大致同时执行第一个栅栏。零号进程在能执行第二个栅栏调用前要做大量工作，而其他所有进程可以立即调用它。然而，它们必须等到所有单边通信结束才能完成第二个栅栏调用，这意味着它们要等待零号进程。

#figbox("9.3", image("../figures/img/lonestar-twonode-put.png", width: 88%), [一个单边通信 epoch 的轨迹：只有进程零发起单边传输])

进一步限制是：在单个 epoch 中不能把 `MPI_Get` 与 `MPI_Put` 或 `MPI_Accumulate` 调用混用。因此，我们可以把 epoch 刻画为源上的访问 epoch 和目标上的暴露 epoch。

=== 栅栏断言

通过 `assert` 参数，可以就本 epoch 与前后的 epoch 向系统提供各种提示。

- `MPI_MODE_NOSTORE`：每个进程可指定或不指定。
- `MPI_MODE_NOPUT`：每个进程可指定或不指定。
- `MPI_MODE_NOPRECEDE`：所有进程必须一致地指定或不指定。
- `MPI_MODE_NOSUCCEED`：所有进程必须一致地指定或不指定。

示例：

```c
MPI_Win_fence((MPI_MODE_NOPUT | MPI_MODE_NOPRECEDE), win);
MPI_Get( /* operands */, win);
MPI_Win_fence(MPI_MODE_NOSUCCEED, win);
```

断言是整数参数：可以通过相加或逻辑或来组合。值零总是正确的。更多信息见第9.6节。

=== 非全局目标同步

`fence` 机制（第9.2节）在窗口通信器上使用全局同步，使程序带有 BSP 特性。它适合进程大体同步的应用，但如果处理器不同步，可能导致性能低效。此外，全局同步可能有硬件支持，因此并不像乍看那么受限。

还有一种更精细的机制，只在处理器组上同步。它需要四个不同调用：两个开始、两个结束 epoch，分别针对目标和源。

#figbox("9.4", image("../figures/img/postwait.png", width: 78%), [细粒度主动目标同步中的窗口锁定调用])

用 `MPI_Win_post` / `MPI_Win_wait` 开始并完成暴露 epoch：

```c
int MPI_Win_post(MPI_Group group, int assert, MPI_Win win)
int MPI_Win_wait(MPI_Win win)
```

换句话说，这使你的窗口成为远程访问的目标。`MPI_Win_wait` 有一个非阻塞版本 `MPI_Win_test`。

用 `MPI_Win_start` / `MPI_Win_complete` 开始并完成访问 epoch：

```c
int MPI_Win_start(MPI_Group group, int assert, MPI_Win win)
int MPI_Win_complete(MPI_Win win)
```

换句话说，这些调用界定了对远程窗口的访问，当前处理器是远程访问的源。

下面的片段中，一个处理器把数据 put 给另一个处理器。注意两者各自定义自己的组，并且接收进程只执行 post 和 wait 调用。

```c
// postwaitwin.c
MPI_Comm_group(comm,&all_group);
if (procno==origin) {
  MPI_Group_incl(all_group,1,&target,&two_group);
// access
  MPI_Win_start(two_group,0,the_window);
  MPI_Put( /* data on origin: */   &my_number, 1,MPI_INT,
           /* data on target: */   target,0,   1,MPI_INT,
   the_window);
  MPI_Win_complete(the_window);
}

if (procno==target) {
  MPI_Group_incl(all_group,1,&origin,&two_group);
// exposure
  MPI_Win_post(two_group,0,the_window);
  MPI_Win_wait(the_window);
}
```

两对操作都声明一个处理器组；从通信器获得这样的组见第7.5.1节。在源处理器上，你指定包含将与之交互的目标的组；在目标处理器上，你指定包含可能源的组。

== Put、Get、Accumulate

现在看前三个单边操作例程：Put、Get 和 Accumulate。（所谓“原子”操作见第9.3.7节。）这些调用有点像 Send、Receive 和 Reduce，当然只有一个进程执行调用。由于一个进程完成所有工作，其调用序列既描述源（调用进程）上的数据，也描述目标（受影响的其他进程）上的数据。

与双边情况一样，可以用 `MPI_PROC_NULL` 作为目标 rank。

Accumulate 例程有一个 `MPI_Op` 参数，可以是任何常用运算符，但不能是用户自定义的（第3.10.1节）。

=== Put

`MPI_Put` 调用可看作单边发送。因此它需要指定：

- 目标 rank；
- 从源发送的数据；
- 在目标上写入的位置。

源上数据的描述是通常的缓冲区/计数/数据类型三元组。但目标上数据的描述更复杂：它有计数和数据类型，外加相对于目标窗口起点的*位移*。这个位移可以用字节给出，因此类型为 `MPI_Aint`；但严格来说，它是窗口定义中指定的位移单位的倍数。

具体而言，数据从 `window_base + target_disp × disp_unit` 开始写入。

```c
// putfence.c
MPI_Win the_window;
MPI_Win_create
  (&window_data,2*sizeof(int),sizeof(int),
   MPI_INFO_NULL,comm,&the_window);
MPI_Win_fence(0,the_window);
if (procno==0) {
  MPI_Put
    ( /* data on origin: */   &my_number, 1,MPI_INT,
      /* data on target: */   other,1,    1,MPI_INT,
      the_window);
}
MPI_Win_fence(0,the_window);
MPI_Win_free(&the_window);
```

注意窗口创建和窗口栅栏调用是集合的，因此必须在创建调用所用通信器的所有处理器上执行。

#notebox("Fortran", [位移单位], [
`disp_unit` 变量声明为 `kind` 为 `MPI_ADDRESS_KIND` 的整数：
```fortran
!! putfence.F90
  integer(kind=MPI_ADDRESS_KIND) :: target_displacement
     target_displacement = 1
     call MPI_Put( my_number, 1,MPI_INTEGER, &
          other,target_displacement, &
          1,MPI_INTEGER, &
          the_window)
```
在 Fortran 2008 之前，指定 `0` 这样的字面常量可能导致奇怪的运行时错误；解决办法是指定一个正确类型的零值变量。使用 `mpi_f08` 模块后，这不再被允许。你会得到如下错误：
```text
error #6285: There is no matching specific subroutine for this generic subroutine call.   [MPI_PUT]
```
])

#notebox("Python", [MPI 单边传输例程], [
`MPI_Put`（以及 Get 和 Accumulate）至少接受源缓冲区和目标 rank。位移默认为零。
])

#exercise-box("9.1", [
重做练习4.3，用 `MPI_Put` 求解。（本练习骨架代码见 `rightput`。）
])
#exercise-box("9.2", [
编写代码，其中：
- 进程 0 计算随机数 $r$；
- 如果 $r<.5$，零号进程写入 1 上的窗口；
- 如果 $r>=.5$，零号进程写入 2 上的窗口。
（本练习骨架代码见 `randomput`。）
])

=== Get

`MPI_Get` 调用非常类似。示例：

```c
MPI_Win_fence(0,the_window);
if (procno==0) {
  MPI_Get( /* data on origin: */   &my_number, 1,MPI_INT,
	     /* data on target: */   other,1,    1,MPI_INT,
	     the_window);
}
MPI_Win_fence(0,the_window);
```

我们在不参与的进程上创建空窗口。

```python
## getfence.py
if procid==0 or procid==nprocs-1:
    win_mem = np.empty( 1,dtype=np.float64 )
    win = MPI.Win.Create( win_mem,comm=comm )
else:
    win = MPI.Win.Create( None,comm=comm )

# put data on another process
win.Fence()
if procid==0 or procid==nprocs-1:
    putdata = np.empty( 1,dtype=np.float64 )
    putdata[0] = mydata
    print("[%d] putting %e" % (procid,mydata))
    win.Put( putdata,other )
win.Fence()
```

=== Put 和 Get 示例：晕轮更新

作为例子，来看晕轮（halo）更新。数组 `A` 利用本地值和来自相邻处理器的晕轮进行更新，可通过 Put 或 Get 操作完成。

第一个版本中把计算和通信分开。每次迭代有两个栅栏。循环体中两个栅栏之间执行 `MPI_Put`；第二次栅栏与下一轮第一次栅栏之间只有计算，因此添加 `MPI_MODE_NOPRECEDE` 和 `MPI_MODE_NOSUCCEED` 断言。`MPI_MODE_NOSTORE` 断言表示本地窗口未被更新：Put 操作只作用于远程窗口。

```c
for ( .... ) {
  update(A);
  MPI_Win_fence(MPI_MODE_NOPRECEDE, win);
  for(i=0; i < toneighbors; i++)
    MPI_Put( ... );
  MPI_Win_fence((MPI_MODE_NOSTORE | MPI_MODE_NOSUCCEED), win);
  }
```

关于断言的更多内容见第9.6节。

接下来，把更新拆为核心部分（完全用本地值计算）和边界部分（需要本地值和晕轮值）。核心的更新可以与晕轮通信重叠。

```c
for ( .... ) {
  update_boundary(A);
  MPI_Win_fence((MPI_MODE_NOPUT | MPI_MODE_NOPRECEDE), win);
  for(i=0; i < fromneighbors; i++)
    MPI_Get( ... );
  update_core(A);
  MPI_Win_fence(MPI_MODE_NOSUCCEED, win);
  }
```

`MPI_MODE_NOPRECEDE` 和 `MPI_MODE_NOSUCCEED` 断言仍然成立，但 Get 操作意味着第二个栅栏中用 `MPI_MODE_NOPUT` 替代 `MPI_MODE_NOSTORE`。

=== Accumulate

第三个单边例程是 `MPI_Accumulate`，它对正在 put 的结果执行归约操作。

Accumulate 是带远程结果的原子归约。这意味着同一 epoch 中对单个目标的多次 accumulate 会得到正确结果。与 `MPI_Reduce` 一样，操作数的累加顺序未定义。

可用的还是同样的预定义运算符，但不能用用户自定义运算符。多了一个运算符 `MPI_REPLACE`：它只保留最后到达的结果。

#exercise-box("9.3", [
用单边通信实现一个 all-gather 操作：每个处理器存储一个数，你希望每个处理器构建包含所有处理器值的数组。注意不需要为处理器收集自己的值做特殊处理：处理器与自身“通信”完全合法。
])

#figbox("9.5", image("../figures/img/workpool.png", width: 78%), [带共享栈指针的工作描述符池])

下一个练习参考图9.5。

#exercise-box("9.4", [
实现一个共享计数器：
- 一个进程维护计数器；
- 其他进程在随机时刻反复更新该计数器；
- 当计数器不再为正时，所有人都停止迭代。
这里的问题是数据同步：每个人看到的计数器是否相同？
])

=== RMA 操作的顺序与一致性

在一个 epoch 内部，能保证的事情很少：

- Get 与 Put/Accumulate 操作没有顺序保证：如果两者都做，无法保证 Get 读到的是更新前还是更新后的值。
- 多次 Put 没有顺序保证。更安全的做法是使用 Accumulate。

以下操作在单个 epoch 内是良定义的：

- 用带 `MPI_REPLACE` 的 Accumulate 代替多次 Put。
- 使用 `MPI_NO_OP` 的 `MPI_Get_accumulate` 是安全的。
- 默认情况下，来自同一源的多个 Accumulate 按程序顺序执行。若要允许重排（例如让所有读发生在所有写之后），在创建窗口时使用 info 参数；见第9.5.4节。

=== 基于请求的操作

类似 `MPI_Isend`，有基于请求的单边操作：`MPI_Rput`，以及类似的 `MPI_Rget`、`MPI_Raccumulate` 和 `MPI_Rget_accumulate`。它们仅适用于被动目标同步。任何 `MPI_Win_flush...` 调用也会终止这些传输。

=== 原子操作

据说单边调用在 MPI 中模拟共享内存，但对于某些共享数据场景，put 和 get 调用还不够。考虑如下场景：

- 一个进程存储一张工作描述符表和指向第一个未处理描述符的指针；
- 每个进程读取指针，读取相应的描述符，并递增指针；
- 读到描述符的进程随后执行相应任务。

问题在于，读取和更新指针不是*原子操作*，因此多个进程可能获得同一个值；反过来，多次更新指针可能导致工作描述符被跳过。这些取决于底层事件精确时序的不同整体行为称为竞态条件。

MPI 3 增加了一些原子例程。`MPI_Fetch_and_op` 和 `MPI_Get_accumulate` 都原子地从指定窗口取回数据，并应用一个运算符，把目标上的数据和源上的数据结合起来。与 Put、Get 不同，在同一个 epoch 中多次原子操作是安全的。

两个例程执行相同操作：返回操作前的数据，然后原子地更新目标上的数据；但 `MPI_Get_accumulate` 在数据类型处理上更灵活。更简单的 `MPI_Fetch_and_op` 只作用于单个元素，允许更快的实现，特别是借助硬件支持。

用 `MPI_NO_OP` 作为 `MPI_Op` 会把这些例程变成原子 Get。类似地，用 `MPI_REPLACE` 会把它们变成原子 Put。

#exercise-box("9.5", [
用 `MPI_Fetch_and_op` 重做练习9.4。问题仍然是要确保所有进程对共享计数器有相同视图。

把 fetch-and-op 写成有条件的可行吗？有没有办法无条件执行？考虑到多个进程可以同时更新计数器，`break` 测试应该是什么？
])

#notebox("示例", [被动目标同步与 Fetch-and-op], [
根进程有一张数据表；其他进程通过 `MPI_Win_lock` 的被动目标同步对该数据进行原子读取和更新。
```cpp
// passive.cxx
if (procno==repository) {
// Repository processor creates a table of inputs
// and associates that with the window
}
if (procno!=repository) {
  float contribution=(float)procno,table_element;
  int loc=0;
  MPI_Win_lock(MPI_LOCK_EXCLUSIVE,repository,0,the_window);
// read the table element by getting the result from adding zero
  MPI_Fetch_and_op
    (&contribution,&table_element,MPI_FLOAT,
     repository,loc,MPI_SUM,the_window);
  MPI_Win_unlock(repository,the_window);
}
```
```python
## passive.py
if procid==repository:
    # repository process creates a table of inputs
    # and associates it with the window
    win_mem = np.empty( ninputs,dtype=np.float32 )
    win = MPI.Win.Create( win_mem,comm=comm )
else:
    # everyone else has an empty window
    win = MPI.Win.Create( None,comm=comm )
if procid!=repository:
    contribution = np.empty( 1,dtype=np.float32 )
    contribution[0] = 1.*procid
    table_element = np.empty( 1,dtype=np.float32 )
    win.Lock( repository,lock_type=MPI.LOCK_EXCLUSIVE )
    win.Fetch_and_op( contribution,table_element,repository,0,MPI.SUM)
    win.Unlock( repository )
```
])

最后，`MPI_Compare_and_swap` 在目标数据等于某个比较值时交换源和目标数据。

==== 原子操作案例研究

考虑一个例子：标识为 `counter_process` 的进程有一张工作描述符表，所有进程（包括计数器进程）都从中取项目工作。为避免重复工作，计数器进程有一个计数器，指示可用编号最大的项目。我们模拟的应用部分是：

+ 进程读取计数器，寻找可用工作项；
+ 随后把计数器减一。

我们在分离内存模型下初始化窗口内容：

```c
// countdownop.c
MPI_Win_fence(0,the_window);
if (procno==counter_process)
  MPI_Put(&counter_init,1,MPI_INT,
          counter_process,0,1,MPI_INT,
          the_window);
MPI_Win_fence(0,the_window);
```

先考虑朴素方法，用 `MPI_Get` 和 `MPI_Put` 字面地执行上述方案：

```c
// countdownput.c
MPI_Win_fence(0,the_window);
int counter_value;
MPI_Get( &counter_value,1,MPI_INT,
         counter_process,0,1,MPI_INT,
         the_window);
MPI_Win_fence(0,the_window);
if (i_am_available) {
  int decrement = -1;
  counter_value += decrement;
  MPI_Put
    ( &counter_value,   1,MPI_INT,
      counter_process,0,1,MPI_INT,
      the_window);
}
MPI_Win_fence(0,the_window);
```

如果只有 `i_am_available` 为真的一个进程，此方案是正确的：该进程拥有当前计数值，并通过 `MPI_Put` 操作正确更新计数器。然而，如果有多个进程可用，它们会得到重复的计数值，更新也不正确。运行程序会看到计数器没有按 put 调用总数递减。

#exercise-box("9.6", [
假设只有一个进程可用，三个栅栏中间那个的作用是什么？可以省略吗？
])

可以用 `MPI_Accumulate` 更新计数器（因为它是原子的：同一 epoch 的多次更新都会被处理）来修正递减：

```c
// countdownacc.c
MPI_Win_fence(0,the_window);
int counter_value;
MPI_Get( &counter_value,1,MPI_INT,
         counter_process,0,1,MPI_INT,
         the_window);
MPI_Win_fence(0,the_window);
if (i_am_available) {
  int decrement = -1;
  MPI_Accumulate
    ( &decrement,       1,MPI_INT,
      counter_process,0,1,MPI_INT,
      MPI_SUM,
      the_window);
}
MPI_Win_fence(0,the_window);
```

该方案仍存在进程获得重复计数值的问题。真正的解法是把 get 和 put 操作组合成一个原子动作；这里是 `MPI_Fetch_and_op`：

```c
MPI_Win_fence(0,the_window);
int
  counter_value;
if (i_am_available) {
  int
    decrement = -1;
  total_decrement++;
  MPI_Fetch_and_op
    ( /* operate with data from origin: */   &decrement,
      /* retrieve data from target:     */   &counter_value,
      MPI_INT, counter_process, 0, MPI_SUM,
      the_window);
}
MPI_Win_fence(0,the_window);
if (i_am_available) {
  my_counter_values[n_my_counter_values++] = counter_value;
}
```

现在如果有多次访问，每次都在一个不可分割的原子动作中取回计数值并更新它。

== 被动目标同步

在被动目标同步中，只有源积极参与：目标不执行任何同步调用。这意味着源进程远程锁定目标上的窗口，执行单边传输，然后再次解锁来释放窗口。

在访问 epoch（这里也称为被动目标 epoch；被动目标同步中“暴露 epoch”的概念没有意义）中，进程可以发起并完成一次单边传输。通常它会用 `MPI_Win_lock` 锁定窗口：

```c
if (rank == 0) {
  MPI_Win_lock (MPI_LOCK_EXCLUSIVE, 1, 0, win);
  MPI_Put (outbuf, n, MPI_INT, 1, 0, n, MPI_INT, win);
  MPI_Win_unlock (1, win);
}
```

#remark-box([
锁窗口的可能性并非对所有窗口都保证，只对由 `MPI_Alloc_mem`（可能是在内部）创建的窗口保证，也就是说，除了 `MPI_Win_create` 之外的所有方式。
])

=== 锁类型

开始访问 epoch 需要锁，也就是让源获得访问目标的能力。可以用 `MPI_Win_lock` 获取对特定进程的锁，或用 `MPI_Win_lock_all` 获取对（通信器中）所有进程的锁。与 `MPI_Win_fence` 不同，这不是集合调用。此外，通过 `MPI_Win_lock` 可以同时有多个访问 epoch 处于活动状态。

两种锁类型是：

- `MPI_LOCK_SHARED`：多个进程可以访问同一 rank 上的窗口。如果多个进程在那里执行 `MPI_Get` 没有问题；用 `MPI_Put` 之类调用则有一致性问题，见下文。
- `MPI_LOCK_EXCLUSIVE`：源获得对某个目标上窗口的独占访问。与共享锁不同，这没有一致性问题。

只能在 `MPI_Win_lock` 中指定锁类型；`MPI_Win_lock_all` 总是共享的。

解锁窗口使用 `MPI_Win_unlock` 或 `MPI_Win_unlock_all`。

#exercise-box("9.7", [
研究使用被动目标同步的原子更新。使用 `MPI_Win_lock` 的独占锁，这意味着每个进程只在确实必要时才获取锁。
- 除一个进程外，所有进程都更新窗口：
```c
int one=1;
MPI_Fetch_and_op(&one, &readout,
    MPI_INT, repo, zero_disp, MPI_SUM,
    the_win);
```
- 剩下的进程则自旋等待其他进程完成更新。
对后一个进程使用原子操作读取共享值。能否用共享锁替代独占锁？（本练习骨架代码见 `lockfetch`。）
])

#exercise-box("9.8", [
同练习9.7，但现在使用共享锁：所有进程同时获取锁，并需要时一直持有。

这里的问题在于，窗口缓冲区和局部变量之间的一致性现在不再由栅栏或释放锁强制。使用 `MPI_Win_flush_local` 强制窗口（在另一个进程上）与来自 `MPI_Fetch_and_op` 的局部变量之间一致。（本练习骨架代码见 `lockfetchshared`。）
])

=== 锁定全部

要锁定窗口组中所有进程的窗口，使用 `MPI_Win_lock_all`。这不是集合调用：`all` 部分指一个进程锁定所有进程上的窗口。

- 断言值可以是零或 `MPI_MODE_NOCHECK`，后者断言没有其他进程会获取冲突锁。
- 没有 `locktype` 参数：这是共享锁。

对应的解锁是 `MPI_Win_unlock_all`。

`lock/unlock all` 的预期用法是把它们包围一个延长的 epoch，其中包含 get/put 和 flush 调用。

=== 被动目标同步中的完成与一致性

在单边传输中，应当理清数据的多个实例，以及对它们的*一致性*产生影响的各种完成。

- 用户数据：传给 RMA 调用的缓冲区。例如执行 `MPI_Put` 后但仍在访问 epoch 中，用户缓冲区不安全，不能复用。确保缓冲区已传输完成称为局部完成。
- 窗口数据：虽然它可能公开可访问，但不一定总与内部副本一致。
- 远程数据：即使 `MPI_Put` 成功也不保证另一个进程已经收到数据。成功的传输是远程完成。

如前所述，RMA 操作是非阻塞的，因此需要机制确保操作完成，并确保用户数据与窗口数据的*一致性*。

被动目标 epoch 中 RMA 操作的完成由 `MPI_Win_unlock` 或 `MPI_Win_unlock_all` 确保，类似主动目标同步中使用 `MPI_Win_fence`。

如果被动目标 epoch 持续时间更长，且没有用解锁操作确保完成，可以使用以下调用。

#remark-box([
在主动目标同步中（或通常在被动目标 epoch 之外）使用 flush 例程，你很可能得到消息：
```text
Wrong synchronization of RMA calls
```
])

==== 局部完成

调用 `MPI_Win_flush_local` 确保对给定目标的所有操作在源处完成。例如，对于 `MPI_Get` 或 `MPI_Fetch_and_op` 调用，本地结果在 `MPI_Win_flush_local` 之后可用。

用 `MPI_Win_flush_local_all`，对所有目标的本地操作结束。这通常与 `MPI_Win_lock_all`（第9.4.2节）一起使用。

==== 远程完成

`MPI_Win_flush` 和 `MPI_Win_flush_all` 使目标上所有未完成的 RMA 操作完成，以便其他进程可以访问其数据。这对 `MPI_Put` 操作有用，也可用于诸如 `MPI_Fetch_and_op` 的原子操作。

==== 窗口同步

在*分离内存模型*下，用户代码持有的缓冲区可能与内部窗口数据不一致。调用 `MPI_Win_sync` 同步窗口的私有副本和公共副本。

== 更多关于窗口内存

=== 内存模型

你可能以为窗口内存就是传给 `MPI_Win_create` 的缓冲区，或从 `MPI_Win_allocate` 得到的缓冲区（第9.1.1节）。这不一定正确，实际情形称为*内存模型*。有两种内存模型：

- 在*统一*内存模型下，进程空间中的缓冲区确实就是窗口内存，或至少保持*一致*。这意味着 epoch *完成*后，你可以从缓冲区读取窗口内容。为此，窗口需要用 `MPI_Win_allocate_shared` 创建。MPI 共享内存需要这种内存模型；见第12章。
- 在*分离*内存模型下，进程空间中的缓冲区是私有窗口，而 put/get 操作的目标是公共窗口，两者不相同也不保持一致。在此模型下，需要显式 get 来读取窗口内容。

可以用 `MPI_Win_get_attr` 和 `MPI_WIN_MODEL` 关键字查询窗口模型：

```c
// window.c
int *modelstar,flag;
MPI_Win_get_attr(the_window,MPI_WIN_MODEL,&modelstar,&flag);
int model = *modelstar;
if (procno==0)
  printf("Window model is unified: %d\n",model==MPI_WIN_UNIFIED);
```

可能值为 `MPI_WIN_SEPARATE`、`MPI_WIN_UNIFIED`。关于属性的更多内容见第9.5.5节。

#notebox("MPI-4", [内存分配种类], [
=== 分配种类

指示 `MPI_Win_allocate` 或 `MPI_Alloc_mem` 返回的内存类型可能很有用，特别是在涉及*加速器*时。该功能在 MPI 4.1 中加入。

MPI 4.1 中有两个 info 键用于查询/请求支持或断言使用内存分配种类：

- `mpi_memory_alloc_kinds`：其值是由 MPI 实现支持的内存分配种类组成的逗号分隔列表。它可用于 `MPI_Session_init`、`MPI_Comm_spawn` 或 `MPI_Comm_spawn_multiple` 的输入 `MPI_Info` 对象，以请求对某些分配种类的支持。如果用作查询，它报告给定会话等中支持的分配种类。这可能包括用户未请求的种类。
- `mpi_assert_memory_alloc_kinds`：通过设置它，用户告诉 MPI（给定通信器、会话等上的）所有缓冲区只使用指定类型的内存。

一些分配种类的 info 值是预定义的：

- `mpi`：由 MPI 库分配的内存。
- `system`：由标准系统分配器返回的内存。
- `default`：来自某个受支持分配器的内存。

Info 值可以带限制符：

```text
  kind1:restrict1,kind2:restrict2
```

限制值为 `alloc_mem`、`win_allocate`、`win_allocate_shared`。
])

=== 动态附加内存

第9.1.1节看了创建窗口及其内存的简单方法。

也可以有大小动态设置的窗口。用 `MPI_Win_create_dynamic` 创建动态窗口，用 `MPI_Win_attach` 把内存附加到窗口。

初看之下，代码像是把 `MPI_Win_create` 调用拆成单独的窗口创建和缓冲区声明：

```c
// windynamic.c
MPI_Win_create_dynamic(MPI_INFO_NULL,comm,&the_window);
if (procno==data_proc)
  window_buffer = (int*) malloc( 2*sizeof(int) );
MPI_Win_attach(the_window,window_buffer,2*sizeof(int));
```

（其中 `window_buffer` 表示已分配的内存。）

然而，在 RMA 操作中寻址窗口的方式有重要区别。对于所有其他窗口模型，位移参数以相对于缓冲区起点的单位度量；这里位移是绝对地址。这意味着需要用 `MPI_Get_address` 获取窗口缓冲区的地址，并把它通信给其他进程：

```c
MPI_Aint data_address;
if (procno==data_proc) {
  MPI_Get_address(window_buffer,&data_address);
}
MPI_Bcast(&data_address,1,MPI_AINT,data_proc,comm);
```

数据的位置（即位移参数）随后由缓冲区起点的绝对位置加上以字节计的计数给出；换句话说，位移单位是 1。下面的例子用 `MPI_Get` 查找窗口缓冲区中的第二个整数：

```c
MPI_Aint disp = data_address+1*sizeof(int);
MPI_Get( /* data on origin: */           retrieve, 1,MPI_INT,
 /* data on target: */ data_proc,disp,     1,MPI_INT,
 the_window);
```

注意：

- 附加的内存可以用 `MPI_Win_detach` 释放。
- 上述片段表明源进程拥有窗口缓冲区的实际地址。如果缓冲区未附加到窗口，使用它是错误的。
- 特别要确保附加调用在对窗口执行 RMA 操作之前已经结束。

=== 窗口使用提示

以下键可以作为 info 参数传入：

- `no_locks`：若设为 true，则此窗口不会使用被动目标同步（第9.4节）。
- `accumulate_ordering`：可以指定逗号分隔的关键字列表 `rar`、`raw`、`war`、`waw`。这表明来自 `MPI_Accumulate` 或 `MPI_Get_accumulate` 的读或写可以重排，但要满足某些约束。
- `accumulate_ops`：值 `same_op` 表示*并发 Accumulate* 调用使用相同运算符；`same_op_no_op` 表示相同运算符或 `MPI_NO_OP`。

=== 窗口信息

`MPI_Info` 参数（info 对象见第15.3.1节）可用于传递依赖实现的信息。

窗口创建时存储若干属性：

- `MPI_WIN_BASE` 用于获取指向窗口区域起点的指针：
```c
void *base;
MPI_Win_get_attr(win, MPI_WIN_BASE, &base, &flag)
```
- `MPI_WIN_SIZE` 和 `MPI_WIN_DISP_UNIT` 用于获取窗口大小和位移单位：
```c
MPI_Aint *size;
MPI_Win_get_attr(win, MPI_WIN_SIZE, &size, &flag),
int *disp_unit;
MPI_Win_get_attr(win, MPI_WIN_DISP_UNIT, &disp_unit, &flag),
```
- `MPI_WIN_CREATE_FLAVOR` 用于确定使用的创建调用类型：
```c
int *create_kind;
MPI_Win_get_attr(win, MPI_WIN_CREATE_FLAVOR, &create_kind, &flag)
```
可能值：`MPI_WIN_FLAVOR_CREATE`（用 `MPI_Win_create` 创建）；`MPI_WIN_FLAVOR_ALLOCATE`（用 `MPI_Win_allocate`）；`MPI_WIN_FLAVOR_DYNAMIC`（用 `MPI_Win_create_dynamic`，此时基址为 `MPI_BOTTOM`，大小为零）；`MPI_WIN_FLAVOR_SHARED`（用 `MPI_Win_allocate_shared`）。
- `MPI_WIN_MODEL` 用于查询窗口内存模型；见第9.5.1节。

获取与窗口关联的进程组（第7.5节）：

```c
int MPI_Win_get_group(MPI_Win win, MPI_Group *group)
```

窗口信息对象（第15.3.1节）可以设置和获取：

```c
int MPI_Win_set_info(MPI_Win win, MPI_Info info)
```
```c
int MPI_Win_get_info(MPI_Win win, MPI_Info *info_used)
```

== 断言

以下例程接受一个参数，用于传递关于 epoch 之前、之后和期间活动的断言：主动目标同步的 `MPI_Win_fence`、`MPI_Win_post`、`MPI_Win_start`；被动目标同步的 `MPI_Win_lock`、`MPI_Win_lockall`。

值零总是允许的，但你可以通过指定以下一个或多个（在 C/C++ 中按位或，在 Fortran 中用 `IOR` 组合）来提高程序效率。

- `MPI_Win_start` 支持：
  - `MPI_MODE_NOCHECK`：调用 `MPI_Win_start` 时，匹配的 `MPI_Win_post` 调用已在所有目标进程上完成。nocheck 选项可以在 start 调用中指定，当且仅当在每个匹配的 post 调用中指定。这类似于“ready-send”优化：当握手在代码中是隐含的时可以省去握手。（不过 ready-send 匹配普通接收，而 start 和 post 都必须指定 nocheck。）
- `MPI_Win_post` 支持：
  - `MPI_MODE_NOCHECK`：调用 `MPI_Win_post` 时，匹配的 `MPI_Win_start` 尚未在任何源进程上发生。nocheck 选项可由 post 调用指定，当且仅当每个匹配的 start 调用指定了它。
  - `MPI_MODE_NOSTORE`：自上次同步以来，本地窗口未被本地存储（或本地 get 或接收调用）更新。这可避免 post 调用处缓存同步的需要。
  - `MPI_MODE_NOPUT`：在 post 调用之后直到随后的（wait）同步之前，本地窗口不会被 put 或 accumulate 调用更新。这可避免 wait 调用处缓存同步的需要。
- `MPI_Win_fence` 支持：
  - `MPI_MODE_NOSTORE`：自上次同步以来，本地窗口未被本地存储（或本地 get 或接收调用）更新。
  - `MPI_MODE_NOPUT`：在 fence 调用之后直到随后的（fence）同步之前，本地窗口不会被 put 或 accumulate 调用更新。
  - `MPI_MODE_NOPRECEDE`：该 fence 不结束任何由本地发出的 RMA 调用序列。如果窗口组中任一进程给出此断言，组中所有进程都必须给出。
  - `MPI_MODE_NOSUCCEED`：该 fence 不开始任何由本地发出的 RMA 调用序列。如果窗口组中任一进程给出此断言，组中所有进程都必须给出。
- `MPI_Win_lock` 和 `MPI_Win_lock_all` 支持：
  - `MPI_MODE_NOCHECK`：在调用者持有窗口锁期间，没有其他进程持有或试图获取冲突锁。当互斥由其他方式保证，但仍需要可能附加到 lock/unlock 调用上的一致性操作时，这很有用。

== 实现

你也许会好奇单边通信是如何实现的。一个处理器能以某种方式取得另一个处理器的数据吗？不幸的是，不能。

主动目标同步是用双边通信实现的。设想第一个栅栏除了结束之前的单边操作之外什么也不做。Put 和 Get 调用不进行任何涉及通信的事情，只标记它们与哪些处理器交换数据。结束栅栏才是一切发生的地方：首先全局操作确定哪些目标需要发出 send 或 receive 调用，然后执行实际的 send 和 receive。

#exercise-box("9.9", [
假设一个 epoch 中只执行 Get 操作。勾画它们如何转换为 send/receive 对。问题在于发送者如何知道它们需要发送。证明可以用 `MPI_Reduce_scatter` 调用来解决。
])

上一段指出需要集合操作来确定双边流量。由于集合操作会引入一定量的同步，你可能想限制它。

#exercise-box("9.10", [
论证窗口 post/wait/start/complete 机制仍然需要集合操作，但负担更小。
])

被动目标同步需要完全不同的机制。这里目标进程需要运行一个后台任务（进程、线程、守护进程……），监听锁定窗口的请求。这可能代价高昂。

== 复习问题

找出下面代码中的所有错误。

```c
#include <mpi.h>
#include <stdio.h>
#include <stdlib.h>

#define MASTER 0

int main(int argc, char *argv[])
{
  MPI_Init(&argc, &argv);
  MPI_Comm comm = MPI_COMM_WORLD;
  int r, p;
  MPI_Comm_rank(comm, &r);
  MPI_Comm_size(comm, &p);
  printf("Hello from %d\n", r);
  int result[1] = {0};
  //int assert = MPI_MODE_NOCHECK;
  int assert = 0;
  int one = 1;
  MPI_Win win_res;
  MPI_Win_allocate(1 * sizeof(MPI_INT), sizeof(MPI_INT), MPI_INFO_NULL, comm, &result[0], &win_res);
  MPI_Win_lock_all(assert, win_res);
  if (r == MASTER) {
    result[0] = 0;
    do{
      MPI_Fetch_and_op(&result, &result , MPI_INT, r, 0, MPI_NO_OP, win_res);
      printf("result: %d\n", result[0]);
    } while(result[0] != 4);
    printf("Master is done!\n");
  } else {
    MPI_Fetch_and_op(&one, &result, MPI_INT, 0, 0, MPI_SUM, win_res);
  }
  MPI_Win_unlock_all(win_res);
  MPI_Win_free(&win_res);
  MPI_Finalize();
  return 0;
```
