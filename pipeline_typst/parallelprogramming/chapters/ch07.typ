#import "../template.typ": *
#import "../figures.typ": *
#let note(t) = notebox("提示", t, [])
#let remark(body) = remark-box(body)
#let implnote(body) = impl-box(body)
#let exercise(num, body) = exercise-box(num, body)

#chapter-head(7, "通信器", "Communicators")

通信器（communicator）是一个描述一组进程的对象。在许多应用中，所有进程紧密耦合地协同工作，你唯一需要的通信器就是 `MPI_COMM_WORLD`——描述作业启动时全部进程的进程组。

本章将介绍创建新的 MPI 进程组的方法：从原始世界通信器派生出的子组。第8章讨论动态进程管理；它虽然不扩展 `MPI_COMM_WORLD`，却扩展了可用进程的集合。该章还会讨论“会话模型”（sessions model），那是构造通信器的另一种方式。

== 基本通信器

有三个预定义的通信器：

- `MPI_COMM_WORLD`：包含由 `mpiexec`（或类似程序）一起启动的所有进程。
- `MPI_COMM_SELF`：仅包含当前进程的通信器。
- `MPI_COMM_NULL`：无效通信器。它在以下情形出现：
  - 通信器被释放时（见第7.3节）；
  - 构造通信器的例程返回错误时；
  - 对于创建的笛卡尔通信器之外的进程（第11.1.1节）；
  - 查询非派生进程的父通信器时（第7.6.3节）。

这些值是常量，但不一定是编译期常量。因此它们不能用于 `switch` 语句、数组声明或 `constexpr` 求值。

如果你不想反复写 `MPI_COMM_WORLD`，可以把它赋给一个 `MPI_Comm` 类型的变量。示例：

```c
// C:
#include <mpi.h>
MPI_Comm comm = MPI_COMM_WORLD;
```
```c
!! Fortran 2008 interface
use mpi_f08
Type(MPI_Comm) :: comm = MPI_COMM_WORLD
```
```c
!! Fortran legacy interface
#include <mpif.h>
Integer :: comm = MPI_COMM_WORLD
```

#note[Python 通信器类型]
```c
comm = MPI.COMM_WORLD
```
#note[MPL 预定义通信器]
`environment` 命名空间中有 `MPI_COMM_WORLD` 和 `MPI_COMM_SELF` 的等价物：
```c
const communicator& mpl::environment::comm_world();
const communicator& mpl::environment::comm_self();
```
`MPI_COMM_NULL` 的用法有所不同。
#note[MPL 原始通信器句柄]
如果你需要 MPL `communicator` 中包含的 `MPI_Comm` 对象，可以使用访问函数 `native_handle`。

你可以用 `MPI_Comm_set_name` 给通信器命名，这能在出错时改善错误消息的质量。

== 复制通信器

用 `MPI_Comm_dup` 可以精确复制一个通信器（应用见第7.2.2节）。还有一个非阻塞变体 `MPI_Comm_idup`。

这些调用不会传播 info 提示（第15.3.1节和第15.3.1.2节）；要做到这一点，请使用 `MPI_Comm_dup_with_info` 和 `MPI_Comm_idup_with_info`（第15.3.1.2节）。

#note[Python 通信器复制]
复制产生的通信器作为复制例程的输出返回：
```c
    newcomm = comm.Dup()
```
#note[MPL 通信器复制]
通信器可以复制，但只能在初始化时进行。拷贝赋值已被删除。因此：
```c
// CORRECT:
mpl::communicator init = comm;
// WRONG:
mpl::communicator init;
init = comm;
```

=== 通信器比较

你也许会疑惑，“精确复制”到底意味着什么。为此，可把通信器视为一个可以附加到发送、接收等操作上的上下文标签。真正起作用的是这个标签，而不是通信器里包含哪些进程。一次发送和一次接收“属于彼此”，当且仅当它们具有相同的通信器上下文。反过来，一个通信器中的发送不能与由 `MPI_Comm_dup` 复制出的通信器中的接收匹配。

因此，测试两个通信器是否真正相同，不仅仅是测试它们是否包含相同的进程。`MPI_Comm_compare` 在两个通信器值相同时返回 `MPI_IDENT`；若一个由另一个复制派生，则不是 `MPI_IDENT`：

```c
// commcompare.c
int result;
MPI_Comm copy = comm;
MPI_Comm_compare(comm,copy,&result);
printf("assign:    comm==copy: %d \n",
       result==MPI_IDENT);
printf("            congruent: %d \n",
       result==MPI_CONGRUENT);
printf("            not equal: %d \n",
       result==MPI_UNEQUAL);

MPI_Comm_dup(comm,&copy);
MPI_Comm_compare(comm,copy,&result);
printf("duplicate: comm==copy: %d \n",
       result==MPI_IDENT);
printf("            congruent: %d \n",
       result==MPI_CONGRUENT);
printf("            not equal: %d \n",
       result==MPI_UNEQUAL);
```
```text
assign:    comm==copy: 1
            congruent: 0
            not equal: 0
duplicate: comm==copy: 0
            congruent: 1
            not equal: 0
```

并非真正相同的通信器可以是：

- 包含相同进程且顺序相同，返回 `MPI_CONGRUENT`；
- 仅仅包含相同进程但顺序不同，返回 `MPI_SIMILAR`；
- 完全不同，返回 `MPI_UNEQUAL`。

不允许与 `MPI_COMM_NULL` 比较。

#note[MPL 通信器比较]
```c
const mpl::communicator &comm =
  mpl::environment::comm_world();
MPI_Comm
  world_extract = comm.native_handle(),
  world_given = MPI_COMM_WORLD;
int result;
MPI_Comm_compare(world_extract,world_given,&result);
cout << "Compare raw comms: " << "\n"
     << "identical: "
     << (result==MPI_IDENT) << "\n"
     << "congruent: "
     << (result==MPI_CONGRUENT) << "\n"
     << "unequal  : "
     << (result==MPI_UNEQUAL) << "\n";
```
```text
Compare raw comms:
identical: true
congruent: false
unequal  : false
```

=== 供库使用的通信器复制

复制通信器看起来没有意义，但它对软件库的设计非常有用。设想你有如下代码：

```c
MPI_Isend(...); MPI_Irecv(...);
// library call
MPI_Waitall(...);
```

并假设库中也有接收调用。那么库中的接收有可能误捕获外层环境发送的消息。

考虑一个例子。首先，下面是库保存调用程序通信器的代码：

```cpp
// commdupwrong.cxx
class library {
private:
  MPI_Comm comm;
  int procno,nprocs,other;
  MPI_Request request[2];
public:
  library(MPI_Comm incomm) {
    comm = incomm;
    MPI_Comm_rank(comm,&procno);
    other = 1-procno;
  };
  int communication_start();
  int communication_end();
};
```

它模拟一个进行简单消息交换的主程序，并且对库例程进行了两次调用。在用户不知情的情况下，库也发出了发送和接收调用，结果它们发生了干扰。这里：

- 主程序发送一次；
- 库调用 `function_start` 发送并接收一次；因为接收可以匹配任意一次发送，它与第一次发送配对；
- 主程序执行一次接收，它将与库调用的发送配对；
- 主程序和库都执行等待调用，两次所有的请求都成功完成，只是并非你预期的那种方式。

为了避免这种混乱，库应当用 `MPI_Comm_dup` 复制外层通信器，并在其副本上进行所有消息传递。这样来自用户代码的消息就永远不会到达库软件，因为它们位于不同的通信器上。

```c
// commdupright.cxx
class library {
private:
  MPI_Comm comm;
  int procno,nprocs,other;
  MPI_Request request[2];
public:
  library(MPI_Comm incomm) {
    MPI_Comm_dup(incomm,&comm);
    MPI_Comm_rank(comm,&procno);
    other = 1-procno;
  };
  ~library() {
    MPI_Comm_free(&comm);
  }
  int communication_start();
  int communication_end();
};
```

注意前一个例子如何在 C++ 析构函数中执行 `MPI_Comm_free` 调用。

```python
## commdup.py
class Library():
    def __init__(self,comm):
        # wrong: self.comm = comm
        self.comm = comm.Dup()
        self.other = self.comm.Get_size()-self.comm.Get_rank()-1
        self.requests = [ None ] * 2
    def __del__(self):
        if self.comm.Get_rank()==0: print(".. freeing communicator")
        self.comm.Free()
    def communication_start(self):
        sendbuf = np.empty(1,dtype=int); sendbuf[0] = 37
        recvbuf = np.empty(1,dtype=int)
        self.requests[0] = self.comm.Isend( sendbuf, dest=other,tag=2 )
        self.requests[1] = self.comm.Irecv( recvbuf, source=other )
    def communication_end(self):
        MPI.Request.Waitall(self.requests)

mylibrary = Library(comm)
my_requests[0] = comm.Isend( sendbuffer,dest=other,tag=1 )
mylibrary.communication_start()
my_requests[1] = comm.Irecv( recvbuffer,source=other )
MPI.Request.Waitall(my_requests,my_status)
mylibrary.communication_end()
```

== 子通信器

在许多场景中，你把一个大作业分配到所有可用的处理器上。然而，你的作业可能有两部分或更多部分，每一部分本身都可以看作独立作业。此时，应当相应地按照这些部分把处理器划分成子组。

假设你正在运行一个模拟：生成输入，对输入进行计算，然后分析计算结果或将其图形化渲染。你可以把处理器分成三组，分别对应生成、计算和渲染。只要你只做发送和接收，这种划分就能很好地工作。但是，如果某一组进程需要执行集合操作，你并不希望其他组也参与其中。因此，你确实希望这三个组彼此不同：把它们放在不同的通信器中。

为了让这样的进程子集成为可能，MPI 提供了机制：取 `MPI_COMM_WORLD`（或其他通信器）的一个子集，把该子集变成一个新的通信器。

现在你理解为什么 MPI 集合调用有通信器这个参数了。一次集合操作涉及该通信器中的所有进程。如果只存在世界通信器，就不需要这样的参数；但通过建立一个只包含全部可用进程子集的通信器，你可以在这个子集上执行集合操作。

用法如下：

- 用 `MPI_Comm_dup`（第7.2节）、`MPI_Comm_split`（第7.4节）、`MPI_Comm_create`（第7.5节）、`MPI_Intercomm_create`（第7.6节）、`MPI_Comm_spawn`（第8.1节）等例程创建新通信器；
- 在一段时间内使用该通信器；
- 用完后调用 `MPI_Comm_free`；这也会把通信器变量设为 `MPI_COMM_NULL`。类似的 `MPI_Comm_disconnect` 会等待所有挂起的通信完成。两者都是集合操作。

=== 场景：分布式线性代数

出于*可扩展性*的原因（见相应小节），矩阵通常应按二维方式分布，即每个进程得到的是一个子块，而不是完整列块或行块。这意味着处理器本身至少在逻辑上组织成二维网格。运算随后涉及行或列内部的归约或广播。为此，一行或一列处理器需要位于同一个子通信器中。

=== 场景：气候模型

气候模拟代码有若干分量，例如分别对应陆地、大气、海洋和冰。可以想象每个分量都需要不同的方程和算法来模拟。于是你可以划分进程，让每个子集模拟气候的一个分量，并偶尔与其他分量通信。

=== 场景：快速排序

流行的快速排序算法把数据分成两个子集，每个子集可以单独排序。如果想并行排序，可以创建两个子通信器，在各自上面排序，并递归地创建更多子通信器。

=== 共享内存

通信器划分有一个重要应用，位于单边通信的语境中：按照进程是否访问同一块共享内存区域来分组，见第7.4.1节。

=== 进程派生

最后，新建通信器并不总是必须是初始 `MPI_COMM_WORLD` 的子集。MPI 可以动态派生新进程（见第8章），它们从自己的 `MPI_COMM_WORLD` 开始。此外还会创建一个新的通信器，把旧世界和新世界连接起来，以便与新进程通信。

== 划分通信器

上面已经看到若干场景，适合把 `MPI_COMM_WORLD` 划分成互不相交的子通信器。`MPI_Comm_split` 使用一个“颜色”来定义这些子通信器：旧通信器中颜色相同的所有进程会进入同一个新通信器。旧通信器仍然存在，因此进程现在有两个不同的通信上下文。

新通信器中进程的排名由“键”值决定：在子通信器中，键值最小的进程得到最低的 rank，依此类推。大多数情况下，没有理由使用不同于全局排名的相对排名，所以全局通信器的 `MPI_Comm_rank` 值是个好选择。相同键值之间的平局通过原始通信器中的 rank 来打破。因此，指定零作为键也会保留原来的进程顺序。

#figbox("7.1", image("../figures/img/procgrid-bcast.png", width: 70%), [子通信器中的行广播和列广播])

下面是一个通信器划分的例子。假设处理器组织成二维网格：

```c
MPI_Comm_rank( MPI_COMM_WORLD, &mytid );
proc_i = mytid % proc_column_length;
proc_j = mytid / proc_column_length;
```

现在可以创建每一列的通信器：

```c
MPI_Comm column_comm;
MPI_Comm_split( MPI_COMM_WORLD, proc_j, mytid, &column_comm );
```

并在该列中执行广播：

```c
MPI_Bcast( data, /* stuff */, column_comm );
```

由于程序的 SPMD 性质，你实际上在每个处理器列中并行执行广播。这类操作常出现在稠密线性代数中。

#exercise[7.1][
把你的进程组织成网格，并为行和列建立子通信器。为此计算每个进程的行号和列号。

在行、列通信器中计算 rank。例如，在一个 $2 times 3$ 的处理器网格上，你应该得到：

```text
Global ranks:  Ranks in row:  Ranks in colum:
  0  1  2      0  1  2        0  0  0
  3  4  5      0  1  2        1  1  1
```

检查行通信器中的 rank 是否等于列号，反之亦然。

在进程数不同的情况下运行代码，例如行数和列数取 2 的幂或素数。

（这是可以使用 `ibrun -np 9` 的场合之一；通常你*绝不*应当把处理器数量写在 `ibrun` 上。）
]

#remark[
把 `color` 参数设为 `MPI_UNDEFINED` 的进程会得到 `MPI_COMM_NULL` 的通信器值，也就是说它不属于任何创建出的子通信器。
]

#note[Python Comm.split 的 key 可选]
在 Python 中，`key` 参数是可选的：
```python
## commsplit.py
mydata = procid

# communicator modulo 2
color = procid%2
mod2comm = comm.Split(color)
procid2 = mod2comm.Get_rank()

# communicator modulo 4 recursively
color = procid2 % 2
mod4comm = mod2comm.Split(color)
procid4 = mod4comm.Get_rank()
```
```text
Proc 0 -> 0 -> 0
Proc 2 -> 1 -> 0
Proc 6 -> 3 -> 1
Proc 4 -> 2 -> 1
Proc 3 -> 1 -> 0
Proc 7 -> 3 -> 1
Proc 1 -> 0 -> 0
Proc 5 -> 2 -> 1
```

#note[MPL 通信器划分]
在 MPL 中，划分通信器通过通信器构造函数的某个重载完成：
```cpp
// commsplit.cxx
// create sub communicator modulo 2
int color2 = procno % 2;
mpl::communicator comm2
  ( mpl::communicator::split, comm_world, color2 );
auto procno2 = comm2.rank();

// create sub communicator modulo 4 recursively
int color4 = procno2 % 2;
mpl::communicator
  comm4( mpl::communicator::split, comm2, color4 );
auto procno4 = comm4.rank();
```
#implnote[
`communicator::split` 标识符是 `communicator::split_tag` 类的对象；后者是一个除此之外为空的 `communicator` 子类：
```c
class split_tag {};
static constexpr split_tag split{};
```
]

作为通信器划分的另一个例子，考虑矩阵转置的递归算法。处理器组织在方阵网格中，矩阵按 $2 times 2$ 块形式划分。

#exercise[7.2][
实现矩阵转置的递归算法，最初每个进程存储一个矩阵元素。

- 交换块 $(1,2)$ 和 $(2,1)$；
- 把进程分成四个子通信器，并在每个子通信器上递归地应用该算法；
- 如果通信器只有一个进程，就地转置矩阵。

实现一次 gather 来打印最终结果。
]

=== 按类型划分

还有一个例程 `MPI_Comm_split_type`，它用类型而不是键来划分通信器。这里的 `split_type` 参数必须取自下面这个（很短的）列表：

- `MPI_COMM_TYPE_SHARED`：把通信器划分成共享内存区域的进程子通信器。我们将在第12.1节中看到它的实际使用。

#note[MPI-4 按受引导类型划分]
- `MPI_COMM_TYPE_HW_GUIDED`（MPI 4）：使用来自 `MPI_Get_hw_resource_types` 的 `info` 值来划分。函数 `MPI_Get_hw_resource_info`（截至 MPI 4.1）返回一个 `MPI_Info` 对象，包含可用硬件资源的键/值对（解包 info 对象见第15.3.1节）。
- `MPI_COMM_TYPE_HW_UNGUIDED`（MPI 4）：类似 `MPI_COMM_TYPE_HW_GUIDED`，但生成的通信器应当是原始通信器的严格子集。在不满足该条件的进程上，将返回 `MPI_COMM_NULL`。
- `MPI_COMM_TYPE_RESOURCE_GUIDED`（MPI 4.1）：按以下方式划分通信器：
  - 硬件属性。此时使用 info 键 `mpi_hw_resource_type`。一个可能的键值 `mpi_shared_memory` 产生的划分与使用 `MPI_COMM_TYPE_SHARED` 相同。
  - `pset` 名称。此时使用 info 键 `mpi_pset_name`。如果通信器不是由会话派生的，则划分得到的通信器为 `MPI_COMM_NULL`。

#remark[
MPI 的 OpenMPI 实现有一些非标准的划分类型，例如 `OMPI_COMM_TYPE_SOCKET`；见 https://www.open-mpi.org/doc/v4.1/man3/MPI_Comm_split_type.3.php
]

== 通信器与进程组

你在第7.4节看到，可以派生通信器，使其包含另一个通信器的进程子集。还有一种更通用的机制，使用 `MPI_Group` 对象。

使用进程组创建新通信器的步骤如下：

+ 用 `MPI_Comm_group` 获取通信器对象的 `MPI_Group`。
+ 用接下来讨论的各种例程生成一个新组。注意：即使某些进程最终不属于新通信器，也要在所有进程中构造这个组。
+ 使用 `MPI_Comm_create`，以旧通信器上的集合调用，从该组创建新的通信器对象。
+ 不在子组中的 rank 上，生成的通信器值为 `MPI_COMM_NULL`。

还有一个例程 `MPI_Comm_create_group`，只需要在新通信器所构成的组上调用。

=== 进程组

进程组用 `MPI_Group_incl`、`MPI_Group_excl`、`MPI_Group_difference` 等来操作。

```c
MPI_Comm_group (comm, group)
MPI_Comm_create (MPI_Comm comm,MPI_Group group, MPI_Comm newcomm)
```
```c
MPI_Group_union(group1, group2, newgroup)
MPI_Group_intersection(group1, group2, newgroup)
MPI_Group_difference(group1, group2, newgroup)
```
```c
MPI_Group_size(group, size)
MPI_Group_rank(group, rank)
```

某些 MPI 类型，如 `MPI_Win` 和 `MPI_File`，是在通信器上创建的。虽然你不能直接从对象中提取该通信器，但可以用 `MPI_Win_get_group` 和 `MPI_File_get_group` 得到组。

有一个预定义的空组 `MPI_GROUP_EMPTY`，它可作为组构造例程的输入，也可作为零交集之类操作的结果出现。它不同于 `MPI_GROUP_NULL`，后者是对组进行无效操作的结果，或是 `MPI_Group_free` 的结果。

#note[MPL 原始组句柄]
如果你需要 MPL 进程中包含的 `MPI_Datatype` 对象，可以使用访问函数 `native_handle`。

=== 示例

假设你想把世界通信器划分成一个管理进程和其余工作进程。

```c
// portapp.c
MPI_Comm comm_work;
{
  MPI_Group world_group,work_group;
  MPI_Comm_group( comm_world,&world_group );
  int manager[] = {0};
  MPI_Group_excl( world_group,1,manager,&work_group );
  MPI_Comm_create( comm_world,work_group,&comm_work );
  MPI_Group_free( &world_group ); MPI_Group_free( &work_group );
}
```

#exercise[7.3][
写一个做扩展性研究的代码：代码需要包含一个针对越来越大的 `MPI_COMM_WORLD` 子集的循环。
```c
    for (int subsize=1; subsize<=worldsize; subsize++) {
      MPI_Comm subcomm;
      // form `subcomm' to be of size `subsize'
      MPI_Allreduce( /* stuff */ subcomm );
      }
```
仔细处理哪些进程执行各个通信器和组调用；特别是要在正确的进程上执行 `MPI_Comm_free` 和 `MPI_Group_free`。
]

== 跨通信器

在若干场景中，可能需要在通信器之间通信。例如，应用可能有功能上明确分开的模块（预处理器、模拟器、后处理器），需要成对地流式传输数据。又如，动态派生的进程（第8.1节）得到自己的 `MPI_COMM_WORLD`，但仍需与派生它的进程通信。本节讨论服务于这类用例的跨通信器（intercommunicator）机制。

在不相交的通信器之间通信，当然可以通过一个与它们都有重叠的通信器来完成，但那会很复杂：因为“跨”通信发生在重叠通信器中，你必须把它的顺序转换到两个工作通信器的顺序。直接用那些通信器来表达消息会更容易，而这正是跨通信器所做的事情。

#figbox("7.2", image("../figures/img/intercomm.png", width: 75%), [跨通信器设置中的 rank 示意])

调用 `MPI_Intercomm_create` 涉及以下通信器：

- 两个本地通信器，在此语境中称为内部通信器（intracommunicator）：每个通信器中有一个进程充当本地领导者，并与远程领导者相连；
- 对等通信器（peer communicator），通常是 `MPI_COMM_WORLD`，它包含这些本地通信器；
- 一个跨通信器，允许子通信器的领导者与另一个子通信器通信。

尽管跨通信器只连接两个进程，它仍是对等通信器上的集合调用。

=== 跨通信器点对点

本地领导者现在可以彼此通信。

- 发送方把另一个子通信器中对方领导者的本地编号指定为目标；
- 接收方同样把自己的子通信器中发送方的本地编号指定为源。

从一方面看，这个设计很合理：处理器用它们自然的本地编号来指代。另一方面，这意味着每个组都需要知道另一个组的本地排序是如何安排的。使用复杂的 `key` 值会让这变得困难。

```c
if (i_am_local_leader) {
  if (color==0) {
    interdata = 1.2;
    int inter_target = local_number_of_other_leader;
    printf("[%d] sending interdata %e to %d\n",
	     procno,interdata,inter_target);
    MPI_Send(&interdata,1,MPI_DOUBLE,inter_target,0,intercomm);
  } else {
    MPI_Status status;
    MPI_Recv(&interdata,1,MPI_DOUBLE,MPI_ANY_SOURCE,MPI_ANY_TAG,intercomm,&status);
    int inter_source = status.MPI_SOURCE;
    printf("[%d] received interdata %e from %d\n",
	     procno,interdata,inter_source);
    if (inter_source!=local_number_of_other_leader)
	fprintf(stderr,
		"Got inter communication from unexpected %d; s/b %d\n",
		inter_source,local_number_of_other_leader);
  }
}
```

=== 跨通信器集合操作

跨通信器可用于广播等集合操作。

- 在发送组中，根进程把 `MPI_ROOT` 作为 `root` 值传入；其他所有进程使用 `MPI_PROC_NULL`。
- 在接收组中，所有进程使用根进程在根组中的 rank 作为 `root` 值。注意：这不是全局 rank！

gather 和 scatter 的行为类似；allgather 则不同：A 组的所有发送缓冲区按 rank 顺序拼接，然后放到 B 组的所有进程上。

当两组进程彼此异步工作时，可以使用跨通信器；另一个应用是容错（第15.7节）。

```c
if (color==0) { // sending group: the local leader sends
  if (i_am_local_leader)
    root = MPI_ROOT;
  else
    root = MPI_PROC_NULL;
} else { // receiving group: everyone indicates leader of other group
  root = local_number_of_other_leader;
}
if (DEBUG) fprintf(stderr,"[%d] using root value %d\n",procno,root);
MPI_Bcast(&bcast_data,1,MPI_INT,root,intercomm);
```

=== 跨通信器查询

你以前见过的某些针对内部通信器的操作，在跨通信器上行为不同：

- `MPI_Comm_size` 返回本地组的大小，而不是跨通信器的大小。
- `MPI_Comm_rank` 返回本地组中的 rank。
- `MPI_Comm_group` 返回本地组。

派生进程可以用 `MPI_Comm_get_parent` 找到它们的父通信器（示例见第8.1节）。在其他进程上，这返回 `MPI_COMM_NULL`。

用 `MPI_Comm_test_inter` 测试通信器是内部的还是跨的。`MPI_Comm_compare` 也适用于跨通信器。

通过跨通信器相连的进程可以用 `MPI_Comm_remote_size` 查询“另一个”通信器的大小。实际的组可用 `MPI_Comm_remote_group` 获得。

虚拟拓扑（第11章）不能用跨通信器创建。要建立虚拟拓扑，先用 `MPI_Intercomm_merge` 把跨通信器转换为内部通信器。

== 复习问题

对于所有判断题，如果你认为陈述为假，请给出一行解释。

+ 判断：在每个通信器中，进程从零开始连续编号。
+ 如果一个进程处于两个通信器中，它在这两个通信器中的 rank 相同。
+ 任何不是 `MPI_COMM_WORLD` 的通信器都是它的严格子集。
+ 由 `MPI_Comm_split` 派生的子通信器互不相交。
+ 如果两个进程在某个通信器中的 rank 满足 $p<q$，且它们位于同一个子通信器中，则它们在子通信器中的 rank $p', q'$ 也满足 $p'<q'$。
