#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(52, "MPI 课程大纲", "MPI course outline")

基于每周两次讲座，以下是如何在大学课程中教授 MPI 的大纲，并链接到相关练习。

#table(
  columns: 3,
  table.header([主题], [练习], [周]),
  [*Block 1：SPMD 与集合操作*], [], [],
  [介绍：集群结构], [`hello`：练习 hello1、hello2], [第1周],
  [函数式并行], [`commrank`：hello3、hello4，`prime`：primetest], [],
  [Allreduce、broadcast], [collective-cases、`randommax`：randommaxscale], [第2周],
  [], [`jordan`：gaussjordancoll], [],
  [Scan、Gather], [randomwhere、`scangather`：scanprint、scangather], [第3周],
  [*Block 2：双边点对点*], [], [],
  [发送与接收], [`pingpong`：pingpong，`rightsend`：linear-sequential], [],
  [Sendrecv], [`bucketblock`：bucket-block，`sendrecv`：3ptsendrecv、exchangesort], [第4周],
  [非阻塞], [`isendirecv`：3ptnonblock，`isendirecvarray`：3ptnonblock-hide], [],
  [], [`bucketpipenonblock`：bucket-nonblock], [第5周],
  [*Block 3：派生数据类型*], [], [],
  [Contiguous、Vector、Indexed], [`stridesend`：stridesend，`cubegather`：cubegather], [],
  [Extent 与 resizing], [], [],
  [*Block 4：通信器*], [], [],
  [复制、划分], [`procgrid`：rowcolcomm、recursivetranspose], [第6周],
  [进程组], [], [],
  [*Block 5：I/O*], [], [],
  [文件打开、写、视图], [`blockwrite`：blockwrite，`viewwrite`：viewwrite], [第7周],
  [*Block 6：邻域集合操作*], [], [],
  [Neighbor allgather], [`rightgraph`：rightgraph], [],
)
