#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(11, "虚拟拓扑", "Virtual topologies")

通信器描述一组进程，但计算结构可能并非每个进程都与其他每个进程通信。例如，在数学上定义在笛卡尔二维网格上的计算中，进程表现得像二维有序的，并与南北东西邻居通信。如果 MPI 知道应用的这个结构，就可能为它优化，例如重新编号 rank，使通信进程在集群中物理上更接近。

向 MPI 声明这种计算结构的机制称为虚拟拓扑。定义以下拓扑类型：

- `MPI_UNDEFINED`：未明确指定拓扑的通信器的值。
- `MPI_CART`：笛卡尔拓扑，进程表现得像排列在多维“砖块”中；见第11.1节。
- `MPI_GRAPH`：MPI 1 中定义的图拓扑（第11.2.4节）。它要求每个进程知道整个图，负担过重，因此应视为已过时；应使用类型 `MPI_DIST_GRAPH`。
- `MPI_DIST_GRAPH`：分布式图拓扑，每个进程只描述与自身相连的进程图边；见第11.2节。

这些值可以用例程 `MPI_Topo_test` 查询。

== 笛卡尔网格拓扑

笛卡尔网格通常是在 2 或 3 维中的点结构，每个维度上每个点有两个邻居。因此如果笛卡尔网格大小为 $K times M times N$，其点坐标为 $(k,m,n)$，其中 $0<=k<K$ 等。大多数点有六个邻居 $(k plus.minus 1,m,n)$、$(k,m plus.minus 1,n)$、$(k,m,n plus.minus 1)$；边缘点是例外。边缘点通过环绕连接相连的网格称为周期网格。

MPI 有“笛卡尔通信器”构造（即类型为 `MPI_CART` 的通信器），让进程不只按 rank 线性组织，而且表现得像组织在笛卡尔网格中。

#notebox("MPL", [笛卡尔通信器], [
有单独的类 `cartesian_communicator`。此外还有类 `dimensions`，描述笛卡尔网格的形状及其周期性。方法 `size(int)` 获取给定维度的尺寸。
])

辅助例程 `MPI_Dims_create` 帮助寻找给定维度的网格，尽量减小直径。

```c
// cartdims.c
int *dimensions = (int*) malloc(dim*sizeof(int));
for (int idim=0; idim<dim; idim++)
  dimensions[idim] = 0;
MPI_Dims_create(nprocs,dim,dimensions);
```
```text
mpicc -o cartdims cartdims.o
Cartesian grid size: 3 dim: 1
 3
Cartesian grid size: 3 dim: 2
 3 x  1
Cartesian grid size: 4 dim: 1
 4
Cartesian grid size: 4 dim: 2
 2 x  2
Cartesian grid size: 4 dim: 3
 2 x  2 x  1
Cartesian grid size: 12 dim: 1
12
Cartesian grid size: 12 dim: 2
 4 x  3
Cartesian grid size: 12 dim: 3
 3 x  2 x  2
Cartesian grid size: 12 dim: 4
 3 x  2 x  2 x  1
```

如果 dimensions 数组中某分量非零，该分量不会被改动。当然，指定维度的乘积必须整除输入的节点数。

#notebox("MPL", [dims_create], [
`dims_create` 例程接收一个只指定了维数的 `dimensions` 对象，并创建一个填入尺寸的对象：
```cpp
mpl::cartesian_communicator::dimensions brick(3);
brick = mpl::dims_create(nprocs,brick);
```
要让某些维度周期化，初始 `dimensions` 对象需要用 `periodic` 或 `non_periodic` 周期性值创建：
```cpp
mpl::cartesian_communicator::dimensions pbrick
  ( { mpl::cartesian_communicator::non_periodic,
      mpl::cartesian_communicator::periodic,
      mpl::cartesian_communicator::non_periodic } );
pbrick = mpl::dims_create(nprocs,pbrick);
```
])

=== 笛卡尔拓扑通信器

通过向 `MPI_Cart_create` 给出处理器网格沿各轴的大小，以及网格沿该轴是否周期，来指定笛卡尔拓扑。

```c
MPI_Comm cart_comm;
int *periods = (int*) malloc(dim*sizeof(int));
for ( int id=0; id<dim; id++ ) periods[id] = 0;
MPI_Cart_create
  ( comm,dim,dimensions,periods,
    0,&cart_comm );
```

（笛卡尔网格的进程数可以少于输入通信器：未包含的进程得到 `MPI_COMM_NULL` 作为输出。）

#notebox("MPL", [创建笛卡尔通信器], [
实际的笛卡尔通信器有一个构造函数，以 `dimensions` 对象为输入：
```cpp
mpl::cartesian_communicator cart_comm( comm_world,brick );
```
])

对于给定通信器，可以用 `MPI_Topo_test` 测试其类型：

```c
int world_type,cart_type;
MPI_Topo_test( comm,&world_type);
MPI_Topo_test( cart_comm,&cart_type );
if (procno==0) {
  printf("World comm type=%d, Cart comm type=%d\n",
         world_type,cart_type);
  printf("no topo        =%d, cart top      =%d\n",
         MPI_UNDEFINED,MPI_CART);
}
```

对于笛卡尔通信器，可以用 `MPI_Cartdim_get` 和 `MPI_Cart_get` 获取其信息：

```c
int dim;
MPI_Cartdim_get( cart_comm,&dim );
int *dimensions = (int*) malloc(dim*sizeof(int));
int *periods    = (int*) malloc(dim*sizeof(int));
int *coords     = (int*) malloc(dim*sizeof(int));
MPI_Cart_get( cart_comm,dim,dimensions,periods,coords );
```

#notebox("MPL", [获取 dimensions 对象], [
可以从通信器中提取 `dimensions` 对象：
```cpp
mpl::cartesian_communicator::dimensions
  dimensions = cart_comm.get_dimensions();
```
之后可以提取尺寸和周期性：
```cpp
// cartcoord.cxx
int dsize = dimensions.size(idim);
auto p = dimensions.periodicity(idim);
```
])

=== 笛卡尔 rank 与世界 rank

笛卡尔通信器中的每个点都有坐标和 rank。从 rank 到笛卡尔坐标的转换由 `MPI_Cart_coords` 完成，从坐标到 rank 的转换由 `MPI_Cart_rank` 完成。两种转换都可以在任何进程上执行；对后者注意，如果网格在相应坐标方向非周期，网格外的坐标是错误的。

```c
// cart.c
MPI_Comm comm2d;
int periodic[ndim]; periodic[0] = periodic[1] = 0;
MPI_Cart_create(comm,ndim,dimensions,periodic,1,&comm2d);
if (comm2d==MPI_COMM_NULL) {
  printf("Process %d not included\n",procno);
} else {
  MPI_Cart_coords(comm2d,procno,ndim,coord_2d);
  MPI_Cart_rank(comm2d,coord_2d,&rank_2d);
  printf("I am %d: (%d,%d); originally %d\n",
	   rank_2d,coord_2d[0],coord_2d[1],procno);
```

`MPI_Cart_create` 的 `reorder` 参数指示进程在新通信器中的 rank 是否可以不同于旧通信器中的 rank。

#notebox("MPL", [rank 到坐标转换], [
笛卡尔通信器的 `coordinates` 方法返回描述进程坐标的类向量对象：
```cpp
for ( int ip=0; ip<nprocs; ip++ ) {
  mpl::cartesian_communicator::vector
	coord = cart_comm.coordinates(ip);
  print("[{:2}] coord: [",ip);
  for ( int id=0; id<dim; id++ )
	print("{},",coord[id]);
  print("]\n");
```
])

=== 笛卡尔通信

笛卡尔网格中常见的通信模式是与沿某坐标轴相邻的进程执行 `MPI_Sendrecv`。

例如，考虑一个在第一维周期化的三维网格：

```c
// cartcoord.c
for ( int id=0; id<dim; id++)
  periods[id] = id==0 ? 1 : 0;
MPI_Cart_create
  ( comm,dim,dimensions,periods,
    0,&period_comm );
```

我们在维度 0 和 1 上平移进程 0。在维度 0 上得到环绕的源，以及按行优先顺序的下一个进程作为目标；在维度 1 上得到 `MPI_PROC_NULL` 作为源，以及一个合法的目标。

```c
int pred,succ;
MPI_Cart_shift
  (period_comm,/* dim: */ 0,/* up: */ 1,
   &pred,&succ);
printf
  ("periodic dimension 0:\n  src=%d, tgt=%d\n",
   pred,succ);
MPI_Cart_shift
  (period_comm,/* dim: */ 1,/* up: */ 1,
   &pred,&succ);
printf
  ("non-periodic dimension 1:\n  src=%d, tgt=%d\n",
   pred,succ);
```
```text
Grid of size 6 in 3 dimensions:
   3 x  2 x  1
Shifting process 0.
periodic dimension 0:
  src=4, tgt=2
non-periodic dimension 1:
  src=-1, tgt=1
```

#notebox("MPL", [笛卡尔平移], [
例程 `cartesian_communicator::shift` 取一个维度和方向，把源和目的地作为 `shifted_ranks` 对象返回，那基本上是一个包含两个整数的元组：
```cpp
int pred,succ;
mpl::shift_ranks shifted = cart_comm.shift
	( /* dim: */ 1,/* up: */ 1 );
pred = shifted.source; succ = shifted.destination;
```
])

#exercise-box("11.1", [
用笛卡尔拓扑例程把相应练习扩展到二维。
])

=== 子网格中的通信器

`MPI_Cart_sub` 例程类似 `MPI_Comm_split`，把通信器划分成互不相交的子通信器。这里它把笛卡尔通信器划分成互不相交的笛卡尔通信器，每个对应维度的一个子集。该子集从原始通信器继承大小和周期性。

```c
MPI_Cart_sub( period_comm,remain,&hyperplane );
if (procno==0) {
  MPI_Topo_test( hyperplane,&topo_type );
  MPI_Cartdim_get( hyperplane,&hyperdim );
  printf("hyperplane has dimension %d, type %d\n",
         hyperdim,topo_type);
  MPI_Cart_get( hyperplane,dim,dims,period,coords );
  printf("  periodic: ");
  for (int id=0; id<2; id++)
    printf("%d,",period[id]);
  printf("\n");
```
```text
Grid of size 6 in 3 dimensions:
   3 x  2 x  1
hyperplane has dimension 2, type 2
  periodic: 1,0,
```

=== 重排序

`MPI_Cart_create` 例程可以重排 rank。如果应用了重排，`MPI_Cart_map` 给出其结果。给定与 `MPI_Cart_create` 相同的参数，它返回调用进程重排后的 rank。

== 分布式图拓扑

#figbox("11.1", image("../figures/img/graphcollective.png", width: 72%), [每个节点有四个邻居的分布式图拓扑示意])

在许多网格计算中（这里 grid 取其数学/FEM 意义），一个网格点会从周围网格点收集信息。在把网格合理分布到进程上时，这意味着每个进程从若干邻居进程收集信息。邻居数量取决于该进程。例如在二维网格中（假设计算使用五点模板），大多数进程与四个邻居通信；边缘进程与三个通信，角落进程与两个通信。

这样的拓扑如图11.1所示。

MPI 的图拓扑概念和邻域集合操作为表达这种通信结构提供了优雅方式。使用图拓扑而不使用更早、更简单的方法有多个原因：

- MPI 可以重排进程，使集群中的网络邻近性与代码结构中的邻近性对应。
- 普通集合操作不能直接用于图问题，除非为每个图邻域采用一个子通信器。但那样的调度会导致死锁或串行化。
- 处理图问题的通常方式是非阻塞通信。但用户指明投递的显式顺序，某些进程可能发生拥塞。
- 集合操作可以流水化数据，而发送/接收操作必须整体传输数据。
- 集合操作可以使用生成树，而发送/接收使用直接连接。

因此，进程图的最小描述对每个进程包含：

- 度：邻居进程数；
- 要通信的进程的 rank。

然而这忽略了通信并不总是对称的：你从其接收的进程可能不是你发送到的进程。更糟的是，可能只有这对关系的一侧容易描述。因此有两个例程：

- `MPI_Dist_graph_create_adjacent` 假设进程既知道它发送给谁，也知道谁发送给它。程序员需要指定的工作最多，但最终效率最高。
- `MPI_Dist_graph_create` 在每个进程上只指定它是谁的源，也就是该进程将发送给谁。因此需要一些处理（包括通信）来构建相反信息，即将要发送给该进程的 rank。

=== 图的创建

有两个进程图创建例程。它们相当通用，允许任意进程指定拓扑的任意部分。当然，实践中你大多会让每个进程描述自己的邻居结构。

`MPI_Dist_graph_create_adjacent` 假设进程既知道发送给谁，也知道谁发送给它。这意味着通信图中的每条边被表示两次，所以内存占用是严格必要值的两倍。不过构建图不需要通信。

第二个创建例程 `MPI_Dist_graph_create` 可能更易用，特别是程序的通信结构对称时，即进程发送给与接收自相同的邻居。现在每个进程只指定它是谁的源，也就是将发送给谁。因此需要一些处理（包括通信）来构建相反信息，即将要发送给该进程的 rank。

#notebox("MPL", [分布式图创建], [
类 `mpl::dist_graph_communicator` 只有对应于 `MPI_Dist_graph_create` 的构造函数。
])

图11.1描述了常见的五点模板结构。如果让每个进程只描述自己，得到：

- `nsources=1`，因为调用进程描述图中的一个节点：它自己。
- `sources` 是长度为 1 的数组，包含调用进程的 rank。
- `degrees` 是长度为 1 的数组，包含该进程的度（可能是 4）。
- `destinations` 是长度等于该进程度的数组，可能也是 4。元素是邻居节点的 rank；严格说是该进程将要发送到的节点。
- `weights` 是声明目的地相对重要性的数组。无权重图使用 `MPI_UNWEIGHTED`。如果图有权重但某个源的度为零，可以传入空数组 `MPI_WEIGHTS_EMPTY`。
- `reorder`（C 中为 `int`，Fortran 中为 `LOGICAL`）指示是否允许 MPI 重排进程以获得更大局部性。

生成的通信器包含原始通信器的所有进程，rank 相同。换句话说，`MPI_Comm_size` 和 `MPI_Comm_rank` 在图通信器上给出的值与构造它的内部通信器相同。要获取分组信息，使用 `MPI_Dist_graph_neighbors` 和 `MPI_Dist_graph_neighbors_count`；见第11.2.3节。

作为例子，我们构建一个非对称图：顶点 $v_1,v_2$ 之间的边 $v_1 arrow.r v_2$ 不意味着边 $v_2 arrow.r v_1$。

#figure(image("../figures/img/distgraph.png", width: 70%))

这里收集源邻居的坐标：

```c
int indegree,outdegree,
  weighted;
MPI_Dist_graph_neighbors_count
  (comm2d,
   &indegree,&outdegree,
   &weighted);
int
  my_ij[2] = {proci,procj},
  other_ij[4][2];
MPI_Neighbor_allgather
  ( my_ij,2,MPI_INT,
    other_ij,2,MPI_INT,
    comm2d );
```
```text
[ 0 = (0,0)] has  2 outbound: 1, 2,
   0 inbound:
[ 1 = (0,1)] has  1 outbound: 3,
   1 inbound: (0,0)=0
[ 2 = (1,0)] has  2 outbound: 3, 4,
   1 inbound: (0,0)=0
[ 3 = (1,1)] has  1 outbound: 5,
   2 inbound: (0,1)=1 (1,0)=2
[ 4 = (2,0)] has  1 outbound: 5,
   1 inbound: (1,0)=2
[ 5 = (2,1)] has  0 outbound:
   2 inbound: (1,1)=3 (2,0)=4
```

然而不能依赖源是有序的，因此下面片段显式查询源邻居：

```c
int indegree=4, sources[indegree],
  inweights[indegree],weighted;
int outdegree=4, targets[outdegree],
  outweights[outdegree];
MPI_Dist_graph_neighbors_count
  (comm2d,
   &indegree,&outdegree,
   &weighted);
MPI_Dist_graph_neighbors
  (comm2d,
   indegree,sources,inweights,
   outdegree,targets,outweights
   );
```
```text
   0 inbound:
   1 inbound: 0
   1 inbound: 0
   2 inbound: 1 2
   1 inbound: 2
   2 inbound: 4 3
```

#notebox("Python", [图通信器], [
图通信器创建是 Comm 类的方法，图通信器是函数返回结果：
```c
graph_comm = oldcomm.Create_dist_graph(sources, degrees, destinations)
```
weights、info 和 reorder 参数有默认值。
])
#notebox("MPL", [图通信器], [
构造函数 `dist_graph_communicator`：
```c
dist_graph_communicator
   (const communicator &old_comm, const source_set &ss,
    const dest_set &ds, bool reorder = true);
```
是 `MPI_Dist_graph_create_adjacent` 的包装。
])
#notebox("MPL", [图通信器查询], [
方法 `indegree`、`outdegree` 是 `MPI_Dist_graph_neighbors_count` 的包装。源和目标可以用 `inneighbors` 和 `outneighbors` 查询，它们是 `MPI_Dist_graph_neighbors` 的包装。
])

=== 邻域集合操作

现在可以用图拓扑执行只合并与调用进程直接相连进程的 gather 或 allgather：`MPI_Neighbor_allgather`。

邻域集合操作与普通集合操作有相同的参数列表，但它们作用于图通信器。

#figbox("11.2", image("../figures/img/rightgraph.png", width: 72%), [用邻域集合操作求解 right-send 练习])

#exercise-box("11.2", [
重做练习4.3，用 `MPI_Dist_graph_create` 求解。从图11.2获取灵感。使用度数 1。（本练习骨架代码见 `rightgraph`。）
])

上一练习可以用以下度数值完成：

- 1：反映每个进程只与另 1 个进程通信；
- 2：反映你确实从两个进程收集。

后一种情况下，结果不会像传统 gather 那样按进程号递增顺序进入接收缓冲区。相反，需要用 `MPI_Dist_graph_neighbors` 查找它们的顺序；见第11.2.3节。

另一个邻域集合操作是 `MPI_Neighbor_alltoall`。向量变体是 `MPI_Neighbor_allgatherv` 和 `MPI_Neighbor_alltoallv`。还有异构（多数据类型）变体 `MPI_Neighbor_alltoallw`。

列表是：`MPI_Neighbor_allgather`、`MPI_Neighbor_allgatherv`、`MPI_Neighbor_alltoall`、`MPI_Neighbor_alltoallv`、`MPI_Neighbor_alltoallw`。

非阻塞版本：`MPI_Ineighbor_allgather`、`MPI_Ineighbor_allgatherv`、`MPI_Ineighbor_alltoall`、`MPI_Ineighbor_alltoallv`、`MPI_Ineighbor_alltoallw`。

原因不明的是没有 `MPI_Neighbor_allreduce`。

=== 查询

有两个例程查询进程的邻居：`MPI_Dist_graph_neighbors_count` 和 `MPI_Dist_graph_neighbors`。

虽然这些信息看起来可以从图构造中推出，但并不完全正确，原因有两个：

+ 对于非邻接版本 `MPI_Dist_graph_create`，只指定了出度和目的地；该调用随后提供入度和源；
+ 如上所述，gather 调用把数据放入接收缓冲区的顺序不是由创建调用决定的，只能这样查询。

=== 图拓扑（已弃用）

最初的 MPI 1 有图拓扑接口 `MPI_Graph_create`，要求每个进程指定完整进程图。由于它不可扩展，应视为已弃用。改用分布式图拓扑（第11.2节）。

其他旧例程：`MPI_Graph_neighbors`、`MPI_Graph_neighbors_count`、`MPI_Graph_get`、`MPI_Graphdims_get`。

=== 重排序

类似 `MPI_Cart_map` 例程（第11.1.5节），`MPI_Graph_map` 为调用进程给出重排后的 rank。
