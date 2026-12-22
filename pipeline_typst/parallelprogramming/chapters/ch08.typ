#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(8, "动态进程管理", "Dynamic process management")

到目前为止，本课程只考虑了运行 MPI 程序的 SPMD 模型。在少数情况下，你可能想以 MPMD 模式运行，而不是 SPMD。这既可以在操作系统层面用 `mpiexec` 机制的选项实现，也可以使用 MPI 内建的进程管理。如果你对后者感兴趣，请继续阅读。

== 进程派生

MPI 的第一个版本没有任何进程管理例程，尽管更早的 PVM 项目已有该功能。进程管理是后来在 MPI 2 中加入的。

与你可能认为的不同，新加入的进程不会成为 `MPI_COMM_WORLD` 的一部分；相反，它们得到自己的通信器，并在新组与现有组之间建立一个跨通信器（第7.6节）。第一个例程是 `MPI_Comm_spawn`，它尝试启动某个指定可执行文件的多个副本。启动这些代码时的错误会返回到一个整数数组中；如果你对自己很有把握，可以指定 `MPI_ERRCODES_IGNORE`。

尚不清楚是否有空间派生新可执行文件；毕竟 `MPI_COMM_WORLD` 已经包含所有可用处理器。你大概可以告诉作业启动器为几个额外进程预留空间，但这取决于安装环境（见下文）。不过，有一个标准机制可以查询是否预留了这样的空间。用 `MPI_Comm_get_attr` 获取的属性 `MPI_UNIVERSE_SIZE`（第15.3.2节）会告诉你可用主机的总数。

如果该选项不受支持，你可以自己决定要派生多少个进程。然而，如果超出了硬件资源，你的多任务操作系统（几乎所有人的都是某种 Unix 变体）会使用时间片来启动派生进程，但你不会得到任何性能收益。

=== 命令行参数

`argv` 参数包含传递给派生进程的*命令行参数*。

- 这个数组需要以*空指针结尾*，以便确定其长度。
- 如果派生进程不接受命令行参数，在 C 和 Fortran 中都可以使用 `MPI_ARGV_NULL`。在 C 中它等同于 `NULL`。
- 与主程序的 `argv` 参数不同，派生调用中传入的 `argv` 参数不包含可执行文件名。

=== 示例：工作管理器

下面是一个工作管理器的例子。首先查询我们有多少空间可用于新进程，用标志查看该选项是否受支持：

```c
int universe_size, *universe_size_attr,uflag;
MPI_Comm_get_attr
  (comm_world,MPI_UNIVERSE_SIZE,
   &universe_size_attr,&uflag);
if (uflag) {
  universe_size = *universe_size_attr;
} else {
  printf("This MPI does not support UNIVERSE_SIZE.\nUsing world size");
  universe_size = world_n;
}
int work_n = universe_size - world_n;
if (world_p==0) {
  printf("A universe of size %d leaves room for %d workers\n",
         universe_size,work_n);
  printf(".. spawning from %s\n",procname);
}
```

（关于那种解引用行为见第15.3.2节。）

然后真正派生进程：

```c
const char *workerprogram = "./spawnapp";
MPI_Comm_spawn(workerprogram,MPI_ARGV_NULL,
               work_n,MPI_INFO_NULL,
               0,comm_world,&comm_inter,NULL);
```
```python
## spawnmanager.py
try :
    universe_size = comm.Get_attr(MPI.UNIVERSE_SIZE)
    if universe_size is None:
        print("Universe query returned None")
        universe_size = nprocs + 4
    else:
        print("World has {} ranks in a universe of {}"\
              .format(nprocs,universe_size))
except :
    print("Exception querying universe size")
    universe_size = nprocs + 4
nworkers = universe_size - nprocs

itercomm = comm.Spawn("./spawn_worker.py", maxprocs=nworkers)
```

进程可以使用 `MPI_Comm_get_parent` 检测自己是派生者还是被派生者：在父进程上得到的跨通信器为 `MPI_COMM_NULL`。

```c
// spawnapp.c
MPI_Comm comm_parent;
MPI_Comm_get_parent(&comm_parent);
int is_child = (comm_parent!=MPI_COMM_NULL);
if (is_child) {
  int nworkers,workerno;
  MPI_Comm_size(MPI_COMM_WORLD,&nworkers);
  MPI_Comm_rank(MPI_COMM_WORLD,&workerno);
  printf("I detect I am worker %d/%d running on %s\n",
         workerno,nworkers,procname);
```

被派生的程序看起来很像普通 MPI 程序，有自己的初始化和结束调用。

```c
// spawnworker.c
MPI_Comm_size(MPI_COMM_WORLD,&nworkers);
MPI_Comm_rank(MPI_COMM_WORLD,&workerno);
MPI_Comm_get_parent(&parent);
```
```python
## spawnworker.py
parentcomm = comm.Get_parent()
nparents = parentcomm.Get_remote_size()
```

被派生进程会得到自己的 `MPI_COMM_WORLD`，但管理器和工作者无论如何都能找到对方。派生例程向父进程返回跨通信器；子进程可通过 `MPI_Comm_get_parent` 找到它（第7.6.3节）。派生进程的数量可以在父通信器上通过 `MPI_Comm_remote_size` 获得。

```text
Running spawnapp with usize=12, wsize=4
%%
%% manager output
%%
A universe of size 12 leaves room for 8 workers
.. spawning from c209-026.frontera.tacc.utexas.edu
%%
%% worker output
%%
Worker deduces 8 workers and 4 parents
I detect I am worker 0/8 running on c209-027.frontera.tacc.utexas.edu
I detect I am worker 1/8 running on c209-027.frontera.tacc.utexas.edu
I detect I am worker 2/8 running on c209-027.frontera.tacc.utexas.edu
I detect I am worker 3/8 running on c209-027.frontera.tacc.utexas.edu
I detect I am worker 4/8 running on c209-028.frontera.tacc.utexas.edu
I detect I am worker 5/8 running on c209-028.frontera.tacc.utexas.edu
I detect I am worker 6/8 running on c209-028.frontera.tacc.utexas.edu
I detect I am worker 7/8 running on c209-028.frontera.tacc.utexas.edu
```

=== 带 universe 的 MPI 启动

你可以用下面的命令启动该程序的一个副本：

```text
mpiexec -n 1 spawnmanager
```

但需要使用包含多台主机的 hostfile。

#notebox("TACC", [Intel MPI 选项], [
Intel MPI 要求向 `mpiexec` 传入选项 `-usize`，指明通信器 universe 的大小。使用 TACC 作业启动器 `ibrun` 时这样做：
```text
export FI_MLX_ENABLE_SPAWN=yes
# specific
MY_MPIRUN_OPTIONS="-usize 8" ibrun -np 4 spawnmanager
# more generic
MY_MPIRUN_OPTIONS="-usize ${SLURM_NPROCS}" ibrun -np 4 spawnmanager
# using mpiexec:
mpiexec -np 2 -usize ${SLURM_NPROCS} spawnmanager
```
])

=== MPMD

除了派生单个可执行文件，还可以用 `MPI_Comm_spawn_multiple` 派生多个可执行文件。此时进程可以用属性 `MPI_APPNUM` 获取自己属于哪个可执行文件；见第15.3.2节。

命令行参数的处理与 `MPI_Comm_spawn` 类似（第8.1.1节），只是现在有一个字符串的数组的数组。如果多个派生的可执行文件都不需要命令行参数，可以传入值 `MPI_ARGVS_NULL`。如果只有某些可执行文件不带参数，则对它们传入一个长度为 1 的数组，其中只包含空终止符。

== Socket 风格通信

可以与拥有自己世界通信器的运行中 MPI 程序建立连接。

- 服务器进程用 `MPI_Open_port` 建立端口，并调用 `MPI_Comm_accept` 接受对其端口的连接。
- 客户端进程在 `MPI_Comm_connect` 调用中指定该端口。这便建立了连接。

=== 服务器调用

服务器调用 `MPI_Open_port`，得到一个端口名。端口名由系统生成，并复制到长度至多 `MPI_MAX_PORT_NAME` 的字符缓冲区中。

随后服务器需要在客户端执行连接调用之前调用 `MPI_Comm_accept`。这是调用通信器上的集合操作。它返回一个跨通信器（第7.6节），允许与客户端通信。

```cpp
MPI_Comm intercomm;
char myport[MPI_MAX_PORT_NAME];
MPI_Open_port( MPI_INFO_NULL,myport );
int portlen = strlen(myport);
MPI_Send( myport,portlen+1,MPI_CHAR,1,0,comm_world );
printf("Host sent port <<%s>>\n",myport);
MPI_Comm_accept( myport,MPI_INFO_NULL,0,comm_self,&intercomm );
printf("host accepted connection\n");
```

端口可以用 `MPI_Close_port` 关闭。

=== 客户端调用

服务器生成端口名后，客户端需要用 `MPI_Comm_connect` 连接到它，同样通过字符缓冲区指定端口。连接调用在其通信器上是集合操作。

```cpp
char myport[MPI_MAX_PORT_NAME];
if (work_p==0) {
  MPI_Recv( myport,MPI_MAX_PORT_NAME,MPI_CHAR,
            MPI_ANY_SOURCE,0, comm_world,MPI_STATUS_IGNORE );
  printf("Worker received port <<%s>>\n",myport);
}
MPI_Bcast( myport,MPI_MAX_PORT_NAME,MPI_CHAR,0,comm_work );

/*
 * The workers collective connect over the inter communicator
 */
MPI_Comm intercomm;
MPI_Comm_connect( myport,MPI_INFO_NULL,0,comm_work,&intercomm );
if (work_p==0) {
  int manage_n;
  MPI_Comm_remote_size(intercomm,&manage_n);
  printf("%d workers connected to %d managers\n",work_n,manage_n);
}
```

如果指定端口不存在（或已关闭），`MPI_Comm_connect` 会引发类为 `MPI_ERR_PORT` 的错误。

客户端可以用 `MPI_Comm_disconnect` 切断连接。

在 5 个进程上运行上述代码得到：

```text
# exchange port name:
Host sent port <<tag#0$OFA#000010e1:0001cde9:0001cdee$rdma_port#1024$rdma_host#10:16:225:0:1:205:199:254:128:0:0:0:0:0:0$>>
Worker received port <<tag#0$OFA#000010e1:0001cde9:0001cdee$rdma_port#1024$rdma_host#10:16:225:0:1:205:199:254:128:0:0:0:0:0:0$>>

# Comm accept/connect
host accepted connection
4 workers connected to 1 managers

# Send/recv over the intercommunicator
Manager sent 4 items over intercomm
Worker zero received data
```

=== 发布服务名

比端口机制更优雅的是，可以用 `MPI_Publish_name` 发布一个命名服务，然后其他进程可以发现它。

```c
// publishapp.c
MPI_Comm intercomm;
char myport[MPI_MAX_PORT_NAME];
MPI_Open_port( MPI_INFO_NULL,myport );
MPI_Publish_name( service_name, MPI_INFO_NULL, myport );
MPI_Comm_accept( myport,MPI_INFO_NULL,0,comm_self,&intercomm );
```

工作进程通过以下方式连接到跨通信器：

```c
char myport[MPI_MAX_PORT_NAME];
MPI_Lookup_name( service_name,MPI_INFO_NULL,myport );
MPI_Comm intercomm;
MPI_Comm_connect( myport,MPI_INFO_NULL,0,comm_work,&intercomm );
```

为此需要运行一个名称服务器。

#notebox("Intel", [名称服务器], [
启动 hydra 名称服务器并使用相应的 MPI 启动器：
```text
hydra_nameserver &
MPIEXEC=mpiexec.hydra
```
有一个环境变量，但似乎并不需要：
```text
export I_MPI_HYDRA_NAMESERVER=`hostname`:8008
```
也可以把名称服务器作为参数传给作业启动器。
])

运行结束时，应当用 `MPI_Unpublish_name` 取消发布该服务。取消发布不存在的或已经取消发布的服务会返回错误码 `MPI_ERR_SERVICE`。

MPI 对服务连接尝试的公平性不作保证：连接尝试不一定按发起顺序被满足，来自其他连接尝试的竞争可能阻止某个连接尝试被满足。

=== Unix socket

还可以用 `MPI_Comm_join` 从 Unix socket 创建一个*跨通信器*。

== 会话

初始化 MPI 最常见的方式——用 `MPI_Init`（或 `MPI_Init_thread`）和 `MPI_Finalize`——称为世界模型，可描述为：

+ 对 `MPI_Init` 或 `MPI_Init_thread` 有一次调用；
+ 对 `MPI_Finalize` 有一次调用；
+ 除极少数例外，所有 MPI 调用都出现在初始化和结束调用之间。

这个模型有一些缺点：

+ `MPI_Init` 期间没有错误处理。
+ MPI 不能被结束再重新启动；
+ 如果多个库处于活动状态，它们不能初始化或结束 MPI，只能把自己建立在子通信器之上；见第7.2.2节。
+ 没有线程安全的方式来初始化 MPI：在多线程环境中运行时，库无法安全地执行：
```c
MPI_Initialized(&flag);
if (!flag) MPI_Init(0,0);
```

#notebox("MPI-4", [会话模型], [
除了所有 MPI 都由 `MPI_Init`（或 `MPI_Init_thread`）和 `MPI_Finalize` 包围的世界模型外，还有会话模型，其中库等实体可以独立开始/结束它们的 MPI 会话。

两种模型可以在同一个程序中使用，但它们的混合方式有限制。

=== 会话模型简述

在会话模型中，每个会话独立地开始和结束 MPI，各自得到一个独立的 `MPI_COMM_WORLD`。世界模型于是成为启动 MPI 的另一种方式。你可以在启动多个会话（每个会话位于自己的一组进程上，可能相同或重叠）之外，还用世界模型创建通信器。也可以在不创建世界模型 `MPI_COMM_WORLD` 的情况下创建会话。

不能在单次调用中混合来自不同会话的对象、来自某个会话和世界模型的对象，或来自某个会话和 `MPI_Comm_get_parent`/`MPI_Comm_join` 的对象。

=== 会话创建

MPI 会话用 `MPI_Session_init` 和 `MPI_Session_finalize` 初始化与结束，与 `MPI_Init` 和 `MPI_Finalize` 有些类似。

```c
MPI_Session the_session;
MPI_Session_init
  ( session_request_info,MPI_ERRORS_ARE_FATAL,
    &the_session );
MPI_Session_finalize( &the_session );
```

鉴于上面的理由，这个调用是线程安全的。

==== 会话 info

传给 `MPI_Session_init` 的 `MPI_Info` 对象可以为空，也可以用来请求线程级别：

```c
// session.c
MPI_Info session_request_info = MPI_INFO_NULL;
MPI_Info_create(&session_request_info);
char thread_key[] = "mpi_thread_support_level";
MPI_Info_set(session_request_info,
             thread_key,"MPI_THREAD_MULTIPLE");
```

其他 info 键可以依赖具体实现，但键 `thread_support` 是预定义的。

info 键可以再次用 `MPI_Session_get_info` 获取：

```c
MPI_Info session_actual_info;
MPI_Session_get_info( the_session,&session_actual_info );
char thread_level[100]; int info_len = 100, flag;
MPI_Info_get_string( session_actual_info,
                     thread_key,&info_len,thread_level,&flag );
```

==== 会话错误处理程序

错误处理程序参数接受预定义的错误处理程序（第15.4.2节），或由 `MPI_Session_create_errhandler` 创建的错误处理程序。

=== 进程集与通信器

一个会话有若干个进程集。进程集用统一资源标识符（URI）表示，其中 URI `mpi://WORLD` 和 `mpi://SELF` 总是已定义的。

用 `MPI_Session_get_num_psets` 和 `MPI_Session_get_nth_pset` 查询这些进程集：

```c
int npsets;
MPI_Session_get_num_psets
  ( the_session,MPI_INFO_NULL,&npsets );
if (mainproc)
  printf("Number of process sets: %d\n",npsets);
for (int ipset=0; ipset<npsets; ipset++) {
  int len_pset; char name_pset[MPI_MAX_PSET_NAME_LEN];
  MPI_Session_get_nth_pset
    ( the_session,MPI_INFO_NULL,
      ipset,&len_pset,name_pset );
  if (mainproc)
    printf("Process set %2d: <<%s>>\n",
           ipset,name_pset);
```
```text
mpiexec -n 2 ./session
Could not obtain thread level,flag=0
Number of process sets: 2
Process set  0: <<mpi://WORLD>>
Process set  1: <<mpi://SELF>>
Found WORLD as pset 0
World has 2 processes
```

下面这段部分代码在会话模型中创建等价于 `MPI_COMM_WORLD` 的通信器：

```c
MPI_Group world_group = MPI_GROUP_NULL;
MPI_Comm  world_comm  = MPI_COMM_NULL;
MPI_Group_from_session_pset
  ( the_session,world_name,&world_group );
MPI_Comm_create_from_group
  ( world_group,"victor-code-session.c",
    MPI_INFO_NULL,MPI_ERRORS_ARE_FATAL,
    &world_comm );
MPI_Group_free( &world_group );
int procid = -1, nprocs = 0;
MPI_Comm_size(world_comm,&nprocs);
MPI_Comm_rank(world_comm,&procid);
```

然而，用 `MPI_Comm_compare` 比较来自会话模型与世界模型（或来自不同会话）的通信器是未定义行为。

从进程集获取 info 对象（第15.3.1节）：`MPI_Session_get_pset_info`。该 info 对象总是有键 `mpi_size`。

=== 示例

作为会话使用的例子，我们声明一个库类，其中每个库对象开始并结束自己的会话：

```c
// sessionlib.cxx
class Library {
private:
  MPI_Comm world_comm; MPI_Session session;
public:
  Library() {
    MPI_Info info = MPI_INFO_NULL;
    MPI_Session_init
      ( MPI_INFO_NULL,MPI_ERRORS_ARE_FATAL,&session );
    char world_name[] = "mpi://WORLD";
    MPI_Group world_group;
    MPI_Group_from_session_pset
      ( session,world_name,&world_group );
    MPI_Comm_create_from_group
      ( world_group,"world-session",
	MPI_INFO_NULL,MPI_ERRORS_ARE_FATAL,
	&world_comm );
    MPI_Group_free( &world_group );
  };
  ~Library() { MPI_Session_finalize(&session); };
```

现在我们创建一个使用世界模型的主程序，它激活两个库，并通过参数把数据传给它们：

```c
int main(int argc,char **argv) {

  Library lib1,lib2;
  MPI_Init(0,0);
  MPI_Comm world = MPI_COMM_WORLD;
  int procno,nprocs;
  MPI_Comm_rank(world,&procno);
  MPI_Comm_size(world,&nprocs);
  auto sum1 = lib1.compute(procno);
  auto sum2 = lib2.compute(procno+1);
```

注意主程序与任一库之间、以及两个库之间都不会有 MPI 调用，但这在这个场景中是合理的。
])

== init/finalize 之外可用的功能

`MPI_Initialized`、`MPI_Finalized`、`MPI_Get_version`、`MPI_Get_library_version`、`MPI_Info_create`、`MPI_Info_create_env`、`MPI_Info_set`、`MPI_Info_delete`、`MPI_Info_get`、`MPI_Info_get_valuelen`、`MPI_Info_get_nkeys`、`MPI_Info_get_nthkey`、`MPI_Info_dup`、`MPI_Info_free`、`MPI_Info_f2c`、`MPI_Info_c2f`、`MPI_Session_create_errhandler`、`MPI_Session_call_errhandler`、`MPI_Errhandler_free`、`MPI_Errhandler_f2c`、`MPI_Errhandler_c2f`、`MPI_Error_string`、`MPI_Error_class`。

还有所有以 `MPI_T` 开头的例程。
