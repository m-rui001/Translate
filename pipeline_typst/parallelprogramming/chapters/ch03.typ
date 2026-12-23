#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(3, "MPI 专题：集合通信", "MPI topic: Collectives")

有一类 MPI 例程称为*集合通信*（collective），更准确地说，是“通信器上的集合通信”。这意味着：如果该通信器中的某个进程调用了这个例程，那么通信器中的所有进程都必须调用它。本章讨论的集合通信例程用于合并该通信器中所有进程的数据；不过，也有一些操作（例如打开一个共享文件）同样是集合通信，将在后面章节讨论。

#sec("3.1", "处理全局信息")

如果所有进程各自拥有数据（例如本地计算的结果），你可能希望把这些信息汇总起来，例如求出计算得到的最大值或所有值之和。反过来，有时某个处理器拥有需要共享给所有进程的信息。对于这类操作，MPI 提供了集合通信。

有多种情形，如图 3.1 所示。

#figbox("3.1", fig-collectives(), [四种最常见的集合通信结构。])

可以用一些课堂活动来（大致）说明它们：

- 老师告诉全班考试时间。这是一次*广播*（broadcast）：同一条信息发送给每个人。
- 考试结束后，老师执行一次*收集*（gather），把每个人的试卷收上来。
- 另一方面，老师计算平均成绩时，每个学生都有一个单独的分数，这些分数被合并成一个数。这是一次*归约*（reduction）。
- 现在老师拿到一份成绩单，把成绩分别发给每个学生。这是一次*散发*（scatter）：一个进程拥有多个数据项，把它们分别交给其他所有进程。

这个故事虽然形象，但对 MPI 进程来说只是一个不完美的类比，因为 MPI 进程之间更加对称。这里没有“主”进程：执行归约和广播的进程与其他进程并无不同。任何进程都可以在集合通信中充当根进程。

#exercise-box("3.1", [
  如何用 MPI 集合通信实现下列场景？

  1. 让每个进程计算一个随机数，把其中最大值打印到屏幕上。
  2. 每个进程再计算一个随机数，并希望用自己的数除以（或乘以）上一问得到的最大值来进行缩放。
  3. 让每个进程计算一个随机数，打印最大值是在哪个进程上计算出来的。

  思考你的方案的时空复杂度。
])

#subsec("3.1.1", "集合通信的实际用途")

集合通信在科学应用中非常常见。例如，如果一个进程从磁盘或命令行读入数据，它可以用广播或收集把信息传给其他进程。同样，在程序运行结束时，可以用收集或归约来汇总程序的运行信息。

更常见的情形是：集合通信的结果在所有进程上都需要。你已经在习题 3.1 第 2 项中看到了这一点。

一个实际例子是标准差的计算：

$ sigma = sqrt(frac(1, N-1) sum_(i=1)^N (x_i - mu)^2), quad "其中" quad mu = frac(sum_(i=1)^N x_i, N) $

并假设每个进程只保存一个 $x_i$ 值。

1. 计算平均值 $mu$ 是一次归约，因为需要把所有分布式存储的值相加。
2. 现在每个进程都需要用自己的 $x_i$ 计算 $x_i - mu$，因此 $mu$ 在所有地方都需要。你可以先归约再广播，但更好的做法是使用所谓的*全归约*（allreduce），它完成归约并把结果留在所有处理器上。
3. 计算 $sum_i (x_i - mu)$ 是另一次分布式数据求和，因此需要另一次归约。取决于是否每个进程都需要知道 $sigma$，可以再次使用全归约。

#subsec("3.1.2", "同步")

集合通信是涉及通信器中所有进程的操作。集合通信是一次单独的调用，它会在所有处理器上阻塞：调用集合通信的进程，在其他进程也同样调用该集合通信之前，不能继续执行。

这并不意味着所有处理器在同一时刻退出调用：由于实现细节和网络延迟，它们在执行时不必完全同步。不过，从语义上说，一个进程只有等到其他每个进程至少已经开始这次集合通信之后，才能结束这次集合通信。

除了这些数据传输型的集合操作之外，还有一些操作被称为“在其通信器上是集合的”，但不涉及数据移动。这里“集合”只表示所有处理器都必须调用该例程；不这样做会导致程序挂起。一个例子是 `MPI_File_open`。

#subsec("3.1.3", "MPI 中的集合通信")

下面按如下顺序讲解 MPI 集合通信：

- 先以全归约作为引子，介绍集合通信背后的概念（第 3.2 节）。如上所述，这个例程适用于许多实际场景。
- 然后介绍归约（第 3.3.1 节）和广播（第 3.3.3 节）中的*根*（root）概念。
- 有时你需要部分结果的归约：每个处理器计算编号更小的处理器上数据的和（或其他运算）。这时使用扫描（scan）集合通信（第 3.4 节）。
- 收集/散发集合通信处理的不止一个数据项；第 3.5 节。
- 还有更多集合通信或上述操作的变体：
  - 如果每个处理器都需要向其他所有处理器广播，就使用全互换（all-to-all）操作（第 3.6 节）。
  - 归约散发（reduce-scatter）是一种较少见的集合通信组合；第 3.7 节。
  - 障碍（barrier）使所有进程等待，直到每个进程都到达障碍；第 3.8 节。
  - 如果想收集或散发信息，但每个处理器的贡献大小不同，则使用“可变”集合通信，其名称中带有 `v`（第 3.9 节）。
- 最后还有一些高级主题：
  - 用户定义归约运算符（第 3.10.2 节）。
  - 非阻塞集合通信（第 3.11 节）。
  - 集合通信的性能问题（第 3.12 节）。
  - 同步问题（第 3.13 节）。

#sec("3.2", "归约")

#subsec("3.2.1", "归约到所有进程")

上面已经看到了几种需要归约一个量、且所有进程都要得到结果的场景。对应的 MPI 调用是 `MPI_Allreduce`。

例如，我们给每个进程一个随机数，并把这些数相加。结果应当约为进程数的 $1\/2$。

```c
// allreduce.c
float myrandom,sumrandom;
myrandom = (float) rand()/(float)RAND_MAX;
// add the random variables together
MPI_Allreduce(&myrandom,&sumrandom,
              1,MPI_FLOAT,MPI_SUM,comm);
// the result should be approx nprocs/2:
if (procno==nprocs-1)
  printf("Result %6.9f compared to .5\n",sumrandom/nprocs);
```

或者：

```c
MPI_Count buffersize = 1000;
double *indata,*outdata;
indata = (double*) malloc( buffersize*sizeof(double) );
outdata = (double*) malloc( buffersize*sizeof(double) );
MPI_Allreduce_c(indata,outdata,buffersize,
                MPI_DOUBLE,MPI_SUM,MPI_COMM_WORLD);
```

#subsec("3.2.1.1", "缓冲区描述")

这是本课程中第一个涉及 MPI 数据缓冲区的例子：`MPI_Allreduce` 调用中包含两个缓冲区参数。在大多数 MPI 调用中（单边通信是很大的例外），缓冲区由三个参数描述：

1. 指向数据的指针；
2. 缓冲区中数据项的个数；
3. 缓冲区中数据项的数据类型。

每一点都需要稍加说明：

1. 缓冲区规范取决于编程语言；细节见第 3.2.4 节。
2. 直到 MPI-3 为止，计数都是 4 字节整数。在 MPI-4 标准中开始允许使用 `MPI_Count` 数据类型，详见第 6.4 节。
3. 数据类型可以是预定义的（如上面的例子），也可以是用户定义的，详见第 6 章。

#remark-box([同时带有发送缓冲区和接收缓冲区的例程不应当让两者互为别名。请参见第 3.3.2 节关于 `MPI_IN_PLACE` 的讨论。])

#subsec("3.2.1.2", "例子与练习")

#exercise-box("3.2", [
  让每个进程计算一个随机数，并使用 `MPI_Allreduce` 求这些数之和：

  $ S = sum_i x_i $

  每个进程再用这个和缩放自己的值：

  $ x'_i <- x_i \/ S $

  计算缩放后各数之和 $S' = sum_i x'_i$，并检查它是否等于 1。（本练习的骨架代码见 `randommax`。）
])

#exercise-box("3.3", [
  扩展习题 3.2，让每个进程拥有一个数组。
])

#exercise-box("3.4", [
  实现一个（非常朴素的）傅里叶变换：如果 $f$ 是区间 $[0,1]$ 上的函数，那么第 $n$ 个傅里叶系数为

  $ hat(f)_n = integral_0^1 f(t) e^(-2 pi i n t) dif t $

  我们将其近似为

  $ hat(f)_n = sum_(j=0)^(N-1) f(j h) e^(-i n pi\/N) $

  - 为 $e^(-i n h)$ 系数建立一个分布式数组；
  - 为 $f(j h)$ 的值建立一个分布式数组；
  - 计算若干个系数。
])

#exercise-box("3.5", [
  在上一题中，你使用了分布式数组，先计算局部量再合并成全局量。为什么把整个分布式数组收集到单个处理器上、然后全部在本地计算并不是一个好主意？
])

#notebox("MPL", [Allreduce 运算符], [
  可以使用独立的发送缓冲区和接收缓冲区，也可以原地归约：

  ```cpp
  // separate recv buffer
  comm_world.allreduce(mpl::plus<float>(), proc_data,reduce_data);
  // in place
  comm_world.allreduce(mpl::plus<float>(), proc_data);
  ```

  注意运算符后面的括号；也注意运算符放在最前面，而不是像 C API 那样放在最后。

  可用的运算符有：`max`、`min`、`plus`、`multiplies`、`logical_and`、`logical_or`、`logical_xor`、`bit_and`、`bit_or`、`bit_xor`。

  #impl-box[归约运算符必须与 `T(T,T)` 兼容。]
])

更多关于运算符的内容见第 3.10 节。

#subsec("3.2.2", "作为全归约的内积")

归约操作更常见的应用之一是内积计算。通常有两个分布式方式相同的向量 $x, y$，即所有进程都存储 $x$ 和 $y$ 的相等部分。计算如下：

```c
local_inprod = 0;
for (i=0; i<localsize; i++)
  local_inprod += x[i]*y[i];
MPI_Allreduce( &local_inprod, &global_inprod, 1,MPI_DOUBLE ... )
```

#exercise-box("3.6", [
  Gram-Schmidt 方法是对两个向量进行正交化的简单方法：

  $ u <- u - frac(u^T v, u^T u) v $

  实现它，并验证结果确实正交。

  建议：用 $sin(2 n h pi)$（其中 $n = 2 pi\/N$）填充 $v$，用 $sin(2 n h pi) + sin(4 n h pi)$ 填充 $u$。正交化后 $u$ 变成了什么？
])

#subsec("3.2.3", "归约运算")

MPI 预定义了几个 `MPI_Op` 值，完整列表见第 3.10.1 节。

在归约和扫描中也可以定义自己的运算符：

```c
MPI_Op_create( MPI_User_function *func, int commute, MPI_Op *op);
```

更多细节见第 3.10.2 节。

#subsec("3.2.4", "数据缓冲区")

集合通信是你见到的第一批涉及用户数据传输的 MPI 例程。这里以及所有其他情况下，数据描述都涉及：

- 缓冲区：可以是标量或数组。
- 数据类型：说明缓冲区中是整数、单/双精度浮点数，还是后面会讨论的更复杂类型。
- 计数：说明发送缓冲区中有多少个指定数据类型的元素，或者接收缓冲区将接收多少个元素。

这三者共同描述了 MPI 需要通过网络发送什么。

在不同语言中，这种“缓冲区/计数/数据类型”三元组的表示方式不同。

首先，在 *C* 中，缓冲区始终是一个不透明句柄，即一个 `void*` 参数，你向其提供地址。这意味着 MPI 调用有两种形式。

对于标量，需要使用取地址运算符 `&`：

```c
float x,y;
MPI_Allreduce( &x,&y,1,MPI_FLOAT, ... );
```

而对于数组，我们利用“数组与地址在某种程度上等价”这一点：

```c
float xx[2],yy[2];
MPI_Allreduce( xx,yy,2,MPI_FLOAT, ... );
```

也可以强制转换后写成：

```c
MPI_Allreduce( (void*)&x,(void*)&y,1,MPI_FLOAT, ... );
MPI_Allreduce( (void*)xx,(void*)yy,2,MPI_FLOAT, ... );
```

但这不是必需的；即使省略强制转换，编译器也不会报错。

#notebox("C++", [缓冲区的处理], [
  在 C++ 中，标量的处理与 C 相同。但对于数组，你可以在 C 风格数组、`std::vector` 或 `std::array` 之间选择。对于后两者，有两种处理缓冲区的方式：

  ```cpp
  vector<float> xx(25);
  MPI_Send( xx.data(),25,MPI_FLOAT, .... );
  MPI_Send( &xx[0],25,MPI_FLOAT, .... );
  ```
])

#notebox("Fortran", [MPI 发送/接收缓冲区], [
  在 *Fortran* 中参数总是按引用传递，因此缓冲区的处理方式相同：

  ```fortran
  Real*4 :: x
  Real*4,dimension(2) :: xx
  call MPI_Allreduce( x,1,MPI_REAL4, ... )
  call MPI_Allreduce( xx,2,MPI_REAL4, ... )
  ```
])

在讨论面向对象语言时，首先要指出官方 C++ API 已经从标准中移除。在面向对象语言中，不需要显式指定“缓冲区/计数/数据类型”三元组。

#notebox("Python", [来自 NumPy 的缓冲区], [
  Python 中大多数 MPI 例程都有两种变体：一种可以发送任意 Python 数据，另一种基于 NumPy 数组。前者看起来最“pythonic”、非常灵活，但通常效率明显较低。

  ```python
  ## allreduce.py
  random_number = random.randint(1,random_bound)
  # native mode send
  max_random = comm.allreduce(random_number,op=MPI.MAX)
  ```

  在 NumPy 变体中，所有缓冲区都是 NumPy 对象，它们带有类型和大小信息。对于标量归约，这意味着即使只使用一个元素，也必须为接收缓冲区创建一个数组：

  ```python
  myrandom = np.empty(1,dtype=int)
  myrandom[0] = random_number
  allrandom = np.empty(nprocs,dtype=int)
  # numpy mode send
  comm.Allreduce(myrandom,allrandom[:1],op=MPI.MAX)
  ```
])

#notebox("Python", [来自子数组的缓冲区], [
  许多例子会把整个 NumPy 数组作为发送/接收缓冲区。如果只想使用数组的一个子集作为缓冲区，可以这样写：

  ```python
  MPI_Whatever( buffer[...,5] # more stuff
  ```

  即传递从数组位置 5 开始的缓冲区。

  对于更复杂的情况，可以使用 `numpy.frombuffer`：

  ```python
  ## bcastcolumn.py
  datatype = np.intc
  elementsize = datatype().itemsize
  typechar = datatype().dtype.char
  buffer = np.zeros( [nprocs,nprocs], dtype=datatype)
  buffer[:,:] = -1
  for proc in range(nprocs):
      if procid==proc:
          buffer[proc,:] = proc
      comm.Bcast\
          ( [ np.frombuffer\
              ( buffer.data,
                dtype=datatype,
                offset=(proc*nprocs+proc)*elementsize ),
              nprocs-proc, typechar ],
            root=proc )
  ```

  ```text
  int size: 4
  i
  [[ 0  0  0  0  0  0]
   [-1  1  1  1  1  1]
   [-1 -1  2  2  2  2]
   [-1 -1 -1  3  3  3]
   [-1 -1 -1 -1  4  4]
   [ 5  5  5  5  5  5]]
  ```
])

#notebox("MPL", [标量缓冲区], [
  缓冲区类型处理通过多态（模板和 ADL）完成，不需要显式指定类型。标量这样处理：

  ```cpp
  float x,y;
  comm.bcast( 0,x ); // note: root first
  ```
])

#notebox("MPL", [向量缓冲区], [
  如果缓冲区是 `std::vector`，需要取其 `.data()`，并显式指定一个 `layout`。最简单的布局是 `contiguous_layout`：

  ```cpp
  vector<float> xx(2),yy(2);
  comm.allreduce( mpl::plus<float>(),
      xx.data(), yy.data(), mpl::contiguous_layout<float>(2) );
  ```

  关于布局的更多内容见后面的注释。目前可以把它理解为指定缓冲区“计数/类型”部分的方式。
])

#notebox("MPL", [数组缓冲区], [
  可以把 C 风格的自动数组作为缓冲区，这需要一个布局：

  ```cpp
  // vector of 50 floats
  vector<float> ar(50);
  auto root = 0;
  auto data = ar.data(); // or &(ar[0]) or &ar.front()
  auto layout = mpl::contiguous_layout<float>(50)
  comm_world::bcast( root,data,layout );
  ```
])

#notebox("MPL", [迭代器缓冲区], [
  MPL 的点对点例程可以通过 `begin` 和 `end` 迭代器指定缓冲区：

  ```cpp
  // sendrange.cxx
  vector<double> v(15);
  comm_world.send(v.begin(), v.end(), 1);  // send to rank 1
  comm_world.recv(v.begin(), v.end(), 0);  // receive from rank 0
  ```

  集合通信不支持这种方式。
])

#notebox("MPL", [发送与接收缓冲区的变体], [
  带根的集合通信中，根进程与非根进程有不同的变体：

  ```cpp
  // scangather.cxx
  const int root=0;
  if (procno==root) {
    comm_world.reduce
      ( mpl::plus<int>(),root,
        my_number_of_elements,total_number_of_elements );
  } else {
    comm_world.reduce
      ( mpl::plus<int>(),root,my_number_of_elements );
  }
  ```
])

#sec("3.3", "带根的集合通信：广播与归约")

在某些场景中，会有一个处于特权地位的进程：

- 一个进程可以生成或读入程序运行所需的初始数据，然后把它发送给所有其他进程。
- 在程序运行结束时，往往需要由某个进程输出汇总信息。

这个进程称为根进程（root）。下面考虑带有根进程的例程。

#subsec("3.3.1", "归约到根")

广播操作把单个数据项发送给所有进程。带根的归约操作 `MPI_Reduce` 方向相反：每个进程有一个数据项，它们被汇总成一个数据项。

归约操作的要点如下：

```c
MPI_Reduce( senddata, recvdata..., operator, root, comm );
```

- 有原始数据和归约结果。MPI 的设计决定默认不覆盖原始数据。发送数据和接收数据的大小、类型相同：如果每个处理器有一个实数，归约结果仍然是一个实数。
- 可以显式指定使用单个缓冲区，从而覆盖原始数据；这种“原地”模式见第 3.3.2 节。
- 有一个归约运算符。常见选择有 `MPI_SUM`、`MPI_PROD` 和 `MPI_MAX`，也有更复杂的运算符，例如查找最大值的位置（完整列表见第 3.10.1 节）。也可以定义自己的运算符；见第 3.10.2 节。
- 有一个根进程接收归约结果。由于非根进程不接收归约后的数据，它们的接收缓冲区实际上可以保持未定义。

```c
// reduce.c
float myrandom = (float) rand()/(float)RAND_MAX,
  result;
int target_proc = nprocs-1;
// add all the random variables together
MPI_Reduce(&myrandom,&result,1,MPI_FLOAT,MPI_SUM,
           target_proc,comm);
// the result should be approx nprocs/2:
if (procno==target_proc)
  printf("Result %6.3f compared to nprocs/2=%5.2f\n",
         result,nprocs/2.);
```

#exercise-box("3.7", [
  编写一个程序，让每个进程计算一个随机数，由进程 0 找出并打印生成的最大值。让每个进程也打印自己的值，以便检查程序是否正确。（随机数生成的讨论见第 15.11 节。）
])

集合操作也可以接受数组参数，而不只是标量。此时运算会逐点作用于数组的每个位置。

#exercise-box("3.8", [
  在每个进程上创建一个长度为 2 的整数数组，并在每个进程中放入值 $1, 2$。对这个数组做求和归约。你能预测结果吗？写代码验证。你的预测对吗？
])

#subsec("3.3.2", "原地归约")

默认情况下 MPI 不会用归约结果覆盖原始数据，但可以用 `MPI_IN_PLACE` 指示符告诉它这样做：

```c
// allreduceinplace.c
for (int irand=0; irand<nrandoms; irand++)
    myrandoms[irand] = (float) rand()/(float)RAND_MAX;
// add all the random variables together
MPI_Allreduce(MPI_IN_PLACE,myrandoms,
            nrandoms,MPI_FLOAT,MPI_SUM,comm);
```

现在每个进程只有一个接收缓冲区，因此节省了一半内存。每个进程把输入值放进接收缓冲区，然后它们被归约结果覆盖。

上面的例子在 `MPI_Allreduce` 中使用了 `MPI_IN_PLACE`；在 `MPI_Reduce` 中则稍显微妙，原因如下：

- 在 `MPI_Reduce` 中，每个进程都有一个要贡献的缓冲区，但只有根进程需要接收缓冲区。因此，对于除根进程以外的所有处理器，`MPI_IN_PLACE` 占据的是接收缓冲区的位置……
- ……而根进程需要接收缓冲区，所以对根进程来说，`MPI_IN_PLACE` 占据的是发送缓冲区的位置。为了贡献自己的值，根进程需要把自己的值放进接收缓冲区。

下面是 `MPI_Reduce` 原地版本的一种写法：

```c
if (procno==root)
  MPI_Reduce(MPI_IN_PLACE,myrandoms,
           nrandoms,MPI_FLOAT,MPI_SUM,root,comm);
else
  MPI_Reduce(myrandoms,MPI_IN_PLACE,
           nrandoms,MPI_FLOAT,MPI_SUM,root,comm);
```

不过从风格上说，在条件的不同分支中调用集合通信的不同版本并不优雅。下面这种写法可能更好：

```c
float *sendbuf,*recvbuf;
if (procno==root) {
  sendbuf = MPI_IN_PLACE; recvbuf = myrandoms;
} else {
  sendbuf = myrandoms; recvbuf = MPI_IN_PLACE;
}
MPI_Reduce(sendbuf,recvbuf,
         nrandoms,MPI_FLOAT,MPI_SUM,root,comm);
```

#notebox("Fortran", [原地操作], [
  在 Fortran 中不能进行这些地址运算，可以使用带条件的方案：

  ```fortran
  !! reduceinplace.F90
  call random_number(mynumber)
  target_proc = ntids-1;
  ! add all the random variables together
  if (mytid.eq.target_proc) then
     result = mytid
     call MPI_Reduce(MPI_IN_PLACE,result,1,MPI_REAL,MPI_SUM,&
          target_proc,comm)
  else
     mynumber = mytid
     call MPI_Reduce(mynumber,result,1,MPI_REAL,MPI_SUM,&
          target_proc,comm)
  end if
  ```

  也可以用指针解决：

  ```fortran
  !! reduceinplaceptr.F90
  in_place_val = MPI_IN_PLACE
  if (mytid.eq.target_proc) then
     ! set pointers
     result_ptr => result
     mynumber_ptr => in_place_val
     ! target sets value in receive buffer
     result_ptr = mytid
  else
     ! set pointers
     mynumber_ptr => mynumber
     result_ptr => in_place_val
     ! non-targets set value in send buffer
     mynumber_ptr = mytid
  end if
  call MPI_Reduce(mynumber_ptr,result_ptr,1,MPI_REAL,MPI_SUM,&
       target_proc,comm,err)
  ```
])

#notebox("Python", [原地集合通信], [
  可以把 `MPI.IN_PLACE` 用作发送缓冲区：

  ```python
  ## allreduceinplace.py
  myrandom = np.empty(1,dtype=int)
  myrandom[0] = random_number

  comm.Allreduce(MPI.IN_PLACE,myrandom,op=MPI.MAX)
  ```
])

#notebox("MPL", [原地归约], [
  原地变体通过只指定一个缓冲区参数而不是两个来启用：

  ```cpp
  // separate recv buffer
  comm_world.allreduce(mpl::plus<float>(), proc_data,reduce_data);
  // in place
  comm_world.allreduce(mpl::plus<float>(), proc_data);
  ```

  归约缓冲区需要指定 `contiguous_layout`：

  ```cpp
  // collectbuffer.cxx
  vector<float> rank2p2p1{ 2*xrank,2*xrank+1 },reduce2p2p1{0,0};
  mpl::contiguous_layout<float> two_floats(rank2p2p1.size());
  comm_world.allreduce
    (mpl::plus<float>(), rank2p2p1.data(),reduce2p2p1.data(),two_floats);
  if ( iprint )
    cout << "Got: " << reduce2p2p1.at(0) << ","
         << reduce2p2p1.at(1) << endl;
  ```

  注意缓冲区类型是 `T *`，因此对于 `std::vector` 等容器需要调用 `data()`。
])

#subsec("3.3.3", "广播")

广播模拟这样的场景：一个进程（根进程）拥有某些数据，并把它们发送给所有其他进程。

广播例程 `MPI_Bcast` 的结构如下：

```c
MPI_Bcast( data..., root , comm);
```

其中：

- 只有一个缓冲区，即发送缓冲区。调用前，根进程的缓冲区中有数据；其他进程也分配同样大小的缓冲区，但其内容无关紧要。
- 根进程是发送数据的进程，通常也是广播树的根。

例如，一般来说不能假设所有进程都能得到*命令行参数*，因此我们从进程 0 广播它们：

```c
// init.c
if (procno==0) {
  if ( argc==1 || // the program is called without parameter
       ( argc>1 && !strcmp(argv[1],"-h") ) // user asked for help
       ) {
    printf("\nUsage: init [0-9]+\n");
    MPI_Abort(comm,1);
  }
  input_argument = atoi(argv[1]);
}
MPI_Bcast(&input_argument,1,MPI_INT,0,comm);
```

#notebox("Python", [发送对象], [
  在 Python 中既可以发送对象，也可以发送更接近 C 风格的缓冲区。这两种方式对应不同的例程名（见第 1.5.4 节）；缓冲区必须创建为 NumPy 对象。

  下面同时演示通用 Python 变体和 NumPy 变体。前者的结果通过函数返回值给出，后者复用发送缓冲区：

  ```python
  ## bcast.py
  # first native
  if procid==root:
      buffer = [ 5.0 ] * dsize
  else:
      buffer = [ 0.0 ] * dsize
  buffer = comm.bcast(obj=buffer,root=root)
  if not reduce( lambda x,y:x and y,
                 [ buffer[i]==5.0 for i in range(len(buffer)) ] ):
      print( "Something wrong on proc %d: native buffer <<%s>>" \
             % (procid,str(buffer)) )

  # then with NumPy
  buffer = np.arange(dsize, dtype=np.float64)
  if procid==root:
      for i in range(dsize):
          buffer[i] = 5.0
  comm.Bcast( buffer,root=root )
  if not all( buffer==5.0 ):
      print( "Something wrong on proc %d: numpy buffer <<%s>>" \
             % (procid,str(buffer)) )
  else:
      if procid==root:
          print("Success.")
  ```
])

#notebox("MPL", [广播], [
  广播调用有两个变体：标量参数和通用布局：

  ```cpp
  template<typename T>
  void mpl::communicator::bcast
     ( int root_rank, T &data ) const;
  void mpl::communicator::bcast
     ( int root_rank, T *data, const layout< T > &l ) const;
  ```

  （根参数放在最前面，这一点与 C API 不同。）
])

#figbox("3.2", fig-gauss-jordan(), [Gauss-Jordan 消元示例。])

下面的练习请结合图 3.2 阅读。

#exercise-box("3.9", [
  求解线性方程组（或求矩阵逆）的 Gauss-Jordan 算法如下：

  - 对主元 $k = 1, dots, n$：
    - 令缩放向量 $ell_i^((k)) = A_(i k) \/ A_(k k)$；
    - 对每个行 $r != k$：
      - 对每个列 $c = 1, dots, n$：
        - $A_(r c) <- A_(r c) - ell_r^((k)) A_(k c)$。

  这里忽略右端项的更新或求逆。假设矩阵分布存储，每个进程保存一列。请把 Gauss-Jordan 算法实现为一系列广播：在第 $k$ 次迭代中，进程 $k$ 计算并广播缩放向量 $chevron.l ell_i^((k)) chevron.r_i$。把右端项复制到所有处理器上。（本练习的骨架代码见 `jordan`。）
])

#exercise-box("3.10", [
  在你的 Gauss-Jordan 消元实现中加入部分主元选取。

  修改实现，让每个处理器存储多列，但仍然每列做一次广播。是否有办法让每个处理器只做一次广播？
])

#sec("3.4", "扫描操作")

`MPI_Scan` 操作也执行归约，但它保留部分结果。也就是说，如果处理器 $i$ 含有数 $x_i$，$⊕$ 是某个运算符，那么扫描操作会在处理器 $i$ 上留下 $x_0 ⊕ dots.c ⊕ x_i$。这类操作通常称为前缀操作。

`MPI_Scan` 是包含式扫描，即包含当前进程自己的数据；`MPI_Exscan`（见第 3.4.1 节）是排除式扫描，不包含调用进程自己的数据。

#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: 6,
    column-gutter: 1.5em,
    row-gutter: 0.35em,
    align: center + horizon,
    [过程：], [0], [1], [2], [……], [$p - 1$],
    [数据：], [$x_0$], [$x_1$], [$x_2$], [……], [$x_(p-1)$],
    [包含式：], [$x_0$], [$x_0 ⊕ x_1$], [$x_0 ⊕ x_1 ⊕ x_2$], [……], [$⊕_(i=0)^(p-1) x_i$],
    [排除式：], [未定义], [$x_0$], [$x_0 ⊕ x_1$], [……], [$⊕_(i=0)^(p-2) x_i$],
  )
]

```c
// scan.c
// add all the random variables together
MPI_Scan(&myrandom,&result,1,MPI_FLOAT,MPI_SUM,comm);
// the result should be approaching nprocs/2:
if (procno==nprocs-1)
  printf("Result %6.3f compared to nprocs/2=%5.2f\n",
         result,nprocs/2.);
```

在 Python 的普通模式下，结果是函数返回值；在 NumPy 模式下，结果通过第二个参数返回。

```python
## scan.py
mycontrib = 10+random.randint(1,nprocs)
myfirst = 0
mypartial = comm.scan(mycontrib)
sbuf = np.empty(1,dtype=int)
rbuf = np.empty(1,dtype=int)
sbuf[0] = mycontrib
comm.Scan(sbuf,rbuf)
```

可以使用任何内置归约运算符（列表见第 3.10.1 节），也可以使用用户定义的运算符。在后一种情况下，`MPI_Op` 操作不返回错误码。

#notebox("MPL", [扫描操作], [与 C/Fortran 接口一样，MPL 的扫描例程调用序列与 `Allreduce` 例程相同。])

#subsec("3.4.1", "排除式扫描")

更常用的往往是排除式扫描 `MPI_Exscan`，其签名相同。

排除式扫描在处理器 0 上的结果未定义（Python 中为 `None`），而在处理器 1 上就是处理器 1 发送值的副本。特别地，在这两个处理器上不必调用 `MPI_Op`。

#exercise-box("3.11", [
  对于 `MPI_SUM` 或 `MPI_PROD` 这类运算，在处理器 $i$ 上计算 $x_0 ⊕ x_(i-1)$ 的排除式定义可以从包含式操作推导出来。是否存在不能这样做的运算符？
])

#subsec("3.4.2", "扫描操作的用途")

`MPI_Scan` 常用于对数据编号。假设每个处理器 $p$ 有一个本地向量，其元素个数 $n_p$ 是动态确定的。为了把本地编号 $0 dots.c n_p - 1$ 转换为全局编号，可以用本地元素个数作为输入做一次扫描，输出就是第一个本地变量的全局编号。

例如，设置 FFT 系数就需要这种转换。如果所有本地大小都相等，计算第一个元素的全局索引很简单；对于不规则情况，我们先做一次扫描：

```c
// fft.c
MPI_Allreduce( &localsize,&globalsize,1,MPI_INT,MPI_SUM, comm );
globalsize += 1;
int myfirst=0;
MPI_Exscan( &localsize,&myfirst,1,MPI_INT,MPI_SUM, comm );

for (int i=0; i<localsize; i++)
  vector[i] = sin( pi*freq* (i+1+myfirst) / globalsize );
```

#figbox("3.3", fig-scanints(), [共同构成连续区间的本地数组。])

#exercise-box("3.12", [
  - 让每个进程计算一个随机值 $n_("local")$，并分配一个该长度的数组。定义 $N = sum n_("local")$。
  - 用连续整数填充数组，使所有本地数组首尾相接后恰好包含 $0 dots.c N-1$。

  见图 3.3。（本练习的骨架代码见 `scangather`。）
])

#exercise-box("3.13", [
  上一题你用的是 `MPI_Scan` 还是 `MPI_Exscan`？在同样的输入下，另一种扫描操作的结果会是什么？
])

也可以做分段扫描。设 $x_i$ 是一列数，我们想按如下方式求出 $X_i$。设 $y_i$ 是一列布尔值：

$ X_i = cases(x_i & "若" y_i = 0, X_(i-1) + x_i & "若" y_i = 1) $

（这是把稀疏矩阵向量乘实现为前缀操作的基础。）这意味着 $X_i$ 对 $y_i = 0$ 的位置与下一个 $y_i = 1$ 的位置之间的各段求和。实现它需要一个用户定义运算符：

$ mat(3, X; x; y) = mat(3, X_1; x_1; y_1) ⊕ mat(3, X_2; x_2; y_2), quad cases(X = x_1 + x_2 & "若" y_2 == 1, X = x_2 & "若" y_2 == 0) $

该运算符不满足交换律，因此需要在 `MPI_Op_create` 中声明为非交换；见第 3.10.2 节。

#sec("3.5", "带根的集合通信：收集与散发")

#figbox("3.4", fig-gather(), [收集把所有数据集中到根进程。])

在 `MPI_Scatter` 操作中，根进程把信息分发给其他所有进程。它与广播的区别在于，收集/散发涉及每个进程各自的信息。因此，收集操作通常有一个数组，其中每个元素来自一个发送进程；而散发操作有一个数组，

#figbox("3.5", fig-scatter(), [散发操作。])

其中每个元素对应一个接收进程；见图 3.5。

收集与散发集合通信的参数列表与广播/归约不同。广播/归约在每个进程上涉及相同数量的数据，因此只需一个数据类型/大小说明：广播中用于一个缓冲区，归约中用于两个缓冲区。而在收集/散发调用中：

- 根进程上有一个大缓冲区，带数据类型和大小说明；
- 每个进程上有一个较小的缓冲区，带有自己的类型和大小说明。

在收集与散发调用中，每个处理器拥有 $n$ 个独立数据元素；此外还有一个根处理器，它有一个长度为 $n p$ 的数组，其中 $p$ 是处理器数。收集调用把所有数据从各处理器收集到根；散发调用则假设信息最初位于根上，再分发到各处理器。

这里有一个小例子：

```c
// gather.c
// we assume that each process has a value "localsize"
// the root process collects these values

  if (procno==root)
    localsizes = (int*) malloc( nprocs*sizeof(int) );

// everyone contributes their info
  MPI_Gather(&localsize,1,MPI_INT,
             localsizes,1,MPI_INT,root,comm);
```

这也将是第 3.9 节更复杂例子的基础。

#exercise-box("3.14", [
  让每个进程计算一个随机数。你想打印最大值以及它是在哪个处理器上计算出来的。你会使用哪些集合通信？写一个简短的程序。
])

`MPI_Scatter` 操作在某种意义上与收集相反：根进程有一个长度为 $n p$ 的数组，其中 $p$ 是处理器数，$n$ 是每个处理器将接收的元素数。

```c
int MPI_Scatter
  (void* sendbuf, int sendcount, MPI_Datatype sendtype,
   void* recvbuf, int recvcount, MPI_Datatype recvtype,
   int root, MPI_Comm comm)
```

关于这些例程有两点需要注意：

- `MPI_Gather` 的签名有两个“计数”参数：一个是单个发送缓冲区的长度，另一个是接收缓冲区的长度。但容易混淆的是，第二个参数（只在根进程上有意义）并不表示收到的信息总量，而是*每个*贡献的大小。因此这两个计数参数通常相同（至少在根上是这样）；如果发送和接收使用不同的 `MPI_Datatype`，它们可以不同。
- 虽然在收集中每个进程都有发送缓冲区、在散发中每个进程都有接收缓冲区，但只有根进程需要用于收集或散发的那个大数组。不过，由于 SPMD 模式下所有进程都必须调用同一个例程，这个大数组的参数总是存在的。非根进程可以在这里传空指针。
- 更优雅的做法是对不适用的缓冲区使用 `MPI_IN_PLACE`，例如发送进程上的接收缓冲区。见第 3.3.2 节。

#notebox("MPL", [收集/散发], [
  收集（`communicator::gather`）或散发（`communicator::scatter`）单个标量时，需要标量参数和原始数组：

  ```cpp
  vector<float> v;
  float x;
  comm_world.scatter(0, v.data(), x);
  ```

  如果收集或散发的元素多于一个，就需要指定布局：

  ```cpp
  vector<float> vrecv(2),vsend(2*nprocs);
  mpl::contiguous_layout<float> twonums(2);
  comm_world.scatter
    (0, vsend.data(),twonums, vrecv.data(),twonums );
  ```
])

#notebox("MPL", [非根进程上的收集], [
  从逻辑上说，在每个非根进程上，收集调用只有一个发送缓冲区。MPL 通过提供两个只指定发送数据的变体来支持这一点：

  ```cpp
  if (procno==root) {
    vector<int> size_buffer(nprocs);
    comm_world.gather
      (
       root,my_number_of_elements,size_buffer.data()
       );
  } else {
    /*
     * If you are not the root, do versions with only send buffers
     */
    comm_world.gather
      ( root,my_number_of_elements );
  ```
])

#subsec("3.5.1", "例子")

在某些应用中，每个进程计算矩阵的一行或一列，但某些计算（例如行列式）如果整个矩阵都在一个进程上就会更高效。当然，只有当这个矩阵本质上比整个问题小得多时才应该这样做，例如接口系统或多重网格的最后粗化层。

#figbox("3.6", fig-allgathermatrix(), [把分布式矩阵收集到一个进程上。])

图 3.6 描绘了这一点。注意，概念上我们收集的是一个二维对象，但缓冲区当然是一维的。后面你会看到用 `subarray` 数据类型可以更优雅地完成这件事；见第 6.3.4 节。

对分布式矩阵还可以做一件事：转置。

```c
// itransposeblock.c
for (int iproc=0; iproc<nprocs; iproc++) {
  MPI_Scatter( regular,1,MPI_DOUBLE,
         &(transpose[iproc]),1,MPI_DOUBLE,
         iproc,comm);
}
```

在这个例子中，每个进程散发自己的一列。这只需要做一次，但散发却放在循环中。诀窍在于：一个进程只有当自己是根时才发起散发，而这只会发生一次。为什么需要循环？因为进程行中的每个元素都来自不同的散发操作。

#exercise-box("3.15", [
  你能重写这段代码，改用收集而不是散发吗？这是否会改变代码结构的本质？
])

#exercise-box("3.16", [
  把习题 3.12 的代码扩展为把所有本地缓冲区收集到秩 0。由于本地数组长度不同，这需要使用 `MPI_Gatherv`。

  如何构造长度数组和位移数组？（本练习的骨架代码见 `scangather`。）
])

#subsec("3.5.2", "全收集")

#figbox("3.7", fig-allgather(), [全收集把所有数据收集到每个进程上。])

`MPI_Allgather` 例程把数据收集到每个进程：每个进程最终都得到全部数据；见图 3.7。

这个例程可以用于稠密矩阵向量乘的最简实现，让每个处理器都得到完整输入；见第 5.1.2 节。

`MPI_IN_PLACE` 关键字可以用于全收集：

1. 把 `MPI_IN_PLACE` 用作发送缓冲区；
2. MPI 会忽略发送计数和发送数据类型；
3. 每个进程需要把自己的“发送内容”放到收集缓冲区中的正确位置。

有些情况看起来像全收集，但可以更高效地实现。以两个分布式向量的集合差为例：你有两个分布式向量，想创建一个新的分布式向量，其中包含第一个向量里那些没有出现在第二个向量中的元素。可以把第二个向量收集到每个处理器上，但这可能在内存使用上代价过高。

#exercise-box("3.17", [
  你能想到另一个求两个分布式向量集合差的算法吗？提示：查阅第 4.1.5 节的桶链算法。这个算法的时间复杂度和空间复杂度是多少？除了减少工作空间外，你还能想到其他优点吗？
])

#sec("3.6", "全互换")

全互换操作 `MPI_Alltoall` 可以看作是同时进行的一组广播或同时进行的一组收集。其参数规范与全收集很相似，有独立的发送缓冲区和接收缓冲区，并且不指定根。与收集调用一样，接收计数对应单个接收，而不是总量。

与收集调用不同的是，发送缓冲区现在也遵循同样的原则：当发送计数为 1 时，缓冲区的长度就是进程数。

#subsec("3.6.1", "作为数据转置的全互换")

#figbox("3.8", fig-alltoall(), [全互换转置数据。])

全互换操作可以看作一次数据转置。例如，假设每个进程都知道要向其他每个进程发送多少数据。如果画一个 $P times P$ 的连通性矩阵，表示谁向谁发送，那么发送信息可以放在行中：

$ r_i = sum_j C[i, j] > 0 quad "若进程" i "向进程" j "发送" $

反过来，列表示接收信息：

$ c_j = sum_i C[i, j] > 0 quad "若进程" j "从进程" i "接收" $

这种数据转置的典型应用是 FFT 算法，在大规模集群上它可能占用运行时间的百分之几十。

我们还会考虑数据转置的另一个应用：基数排序，但需要分几步进行。首先：

#exercise-box("3.18", [
  在基数排序的初始阶段，每个进程考虑要向其他每个进程发送多少个元素。用 `MPI_Alltoall` 由此推导出它将从其他每个进程接收多少个元素。
])

#subsec("3.6.2", "可变全互换")

基数排序算法的主要部分，是每个进程把自己的一些元素发送给其他每个进程。例程 `MPI_Alltoallv` 用于这种模式：

- 每个进程把自己的数据散发给所有其他进程；
- 但每个进程的数据量不同。

#exercise-box("3.19", [
  基数排序的实际数据交换可以用 `MPI_Alltoallv` 完成。补全习题 3.18 的代码。
])

#sec("3.7", "归约散发")

有几种 MPI 集合通信在功能上等价于其他集合通信的组合。你已经见过 `MPI_Allreduce`，它等价于一次归约后接一次广播。这类组合往往比分别调用更高效；见第 3.12 节。

另一个例子是 `MPI_Reduce_scatter`，它等价于对数组数据做一次归约（即对数组的每个位置逐点归约），然后把这个数组散发给各个进程。

#figbox("3.9", fig-reducescatter(), [归约散发。])

我们将通过一个重要的例子来讨论这个例程（准确地说是它的变体 `MPI_Reduce_scatter_block`）：稀疏矩阵向量乘（背景信息见第 5.1.1 节）。每个进程包含矩阵的一行或多行，因此通过查看索引，进程就能知道自己需要从哪些其他进程接收数据，也就是说，每个进程知道自己将收到多少条消息以及来自哪些进程。问题在于：一个进程要如何知道自己需要向哪些进程发送数据？

先准备数据：

```c
// reducescatter.c
int
// data that we know:
  *i_recv_from_proc = (int*) malloc(nprocs*sizeof(int)),
  *procs_to_recv_from, nprocs_to_recv_from=0,
// data we are going to determin:
  *procs_to_send_to,nprocs_to_send_to;
```

每个进程创建一个由 0 和 1 组成的数组，描述它需要从谁那里接收数据。理想情况下我们只需要数组 `procs_to_recv_from`，但一开始需要（可能大得多的）数组 `i_recv_from_proc`。

接着，`MPI_Reduce_scatter_block` 调用在每个进程上计算出它需要发送多少条消息：

```c
MPI_Reduce_scatter_block
  (i_recv_from_proc,&nprocs_to_send_to,1,MPI_INT,
  MPI_SUM,comm);
```

这时我们还没有信息知道要发送给哪些进程。为此，每个进程向自己的每个发送者发一条零长度消息；反过来，它用 `MPI_ANY_SOURCE` 接收，以发现谁在向它请求数据。`MPI_Reduce_scatter_block` 调用的关键之处在于：没有它，进程就不知道应该等待多少条零长度消息。

```c
/*
 * Send a zero-size msg to everyone that you receive from,
 * just to let them know that they need to send to you.
 */
MPI_Request send_requests[nprocs_to_recv_from];
for (int iproc=0; iproc<nprocs_to_recv_from; iproc++) {
  int proc=procs_to_recv_from[iproc];
  double send_buffer=0.;
  MPI_Isend(&send_buffer,0,MPI_DOUBLE, /*to:*/ proc,0,comm,
          &(send_requests[iproc]));
}

/*
 * Do as many receives as you know are coming in;
 * use wildcards since you don't know where they are coming from.
 * The source is a process you need to send to.
 */
procs_to_send_to = (int*)malloc( nprocs_to_send_to * sizeof(int) );
for (int iproc=0; iproc<nprocs_to_send_to; iproc++) {
  double recv_buffer;
  MPI_Status status;
  MPI_Recv(&recv_buffer,0,MPI_DOUBLE,MPI_ANY_SOURCE,MPI_ANY_TAG,comm,
         &status);
  procs_to_send_to[iproc] = status.MPI_SOURCE;
}
MPI_Waitall(nprocs_to_recv_from,send_requests,MPI_STATUSES_IGNORE);
```

`MPI_Reduce_scatter` 更通用：它不只是表示两个进程之间是否有消息，而是通过给出各自的接收计数，例如还可以表示消息的大小。

我们可以把归约散发看作上面讨论的全互换数据转置的一种受限形式（第 3.6.1 节）。假设矩阵 $C$ 只包含 0/1，表示是否发送消息，而不是实际数量。如果接收进程只需要知道要接收多少条消息，而不关心它们来自哪里，那么知道列和就足够了，而不必知道整列（见图 3.9）。

归约散发机制的另一个应用是在使用二维数据分布时的稠密矩阵向量乘。

#exercise-box("3.20", [
  实现稠密矩阵向量乘，其中矩阵按列分布：每个进程存储一组互不相交的 $j$ 值对应的 $A_(*j)$。算法开始时每个进程存储输入向量的不同部分，结束时每个进程存储输出向量的不同部分。说明为什么可以朴素地用 `MPI_Reduce` 完成，但用 `MPI_Reduce_scatter` 更高效。讨论见第 5.1.2 节。
])

#subsec("3.7.1", "例子")

一个重要应用是建立不规则通信模式。假设每个进程知道自己想与哪些其他进程通信；问题在于让其他进程也知道这一点。解决办法是用 `MPI_Reduce_scatter` 找出有多少进程想与自己通信：

```c
MPI_Reduce_scatter_block
  (i_recv_from_proc,&nprocs_to_send_to,1,MPI_INT,
  MPI_SUM,comm);
```

然后精确等待这么多条消息，源地址用 `MPI_ANY_SOURCE`：

```c
/*
 * Send a zero-size msg to everyone that you receive from,
 * just to let them know that they need to send to you.
 */
MPI_Request send_requests[nprocs_to_recv_from];
for (int iproc=0; iproc<nprocs_to_recv_from; iproc++) {
  int proc=procs_to_recv_from[iproc];
  double send_buffer=0.;
  MPI_Isend(&send_buffer,0,MPI_DOUBLE, /*to:*/ proc,0,comm,
          &(send_requests[iproc]));
}

/*
 * Do as many receives as you know are coming in;
 * use wildcards since you don't know where they are coming from.
 * The source is a process you need to send to.
 */
procs_to_send_to = (int*)malloc( nprocs_to_send_to * sizeof(int) );
for (int iproc=0; iproc<nprocs_to_send_to; iproc++) {
  double recv_buffer;
  MPI_Status status;
  MPI_Recv(&recv_buffer,0,MPI_DOUBLE,MPI_ANY_SOURCE,MPI_ANY_TAG,comm,
         &status);
  procs_to_send_to[iproc] = status.MPI_SOURCE;
}
MPI_Waitall(nprocs_to_recv_from,send_requests,MPI_STATUSES_IGNORE);
```

用 `MPI_Reduce_scatter` 实现二维矩阵向量乘：用 `MPI_Comm_split` 建立独立的行通信器和列通信器，用 `MPI_Reduce_scatter` 合并局部乘积。

```c
MPI_Allgather(&my_x,1,MPI_DOUBLE,
      local_x,1,MPI_DOUBLE,environ.col_comm);
MPI_Reduce_scatter(local_y,&my_y,&ione,MPI_DOUBLE,
      MPI_SUM,environ.row_comm);
```

#sec("3.8", "障碍")

障碍调用 `MPI_Barrier` 是一个阻塞所有进程、直到它们都到达障碍调用的例程，从而实现进程间的时间同步。

这个调用很简单，但它的用处非常有限。几乎从来不需要通过障碍来同步进程：在大多数情况下，处理器不同步并无影响。反过来，集合通信（除了新的非阻塞集合通信；第 3.11 节）本身就在某种程度上引入了障碍。

#sec("3.9", "可变大小输入的集合通信")

在上面的收集和散发调用中，每个处理器接收或发送相同数量的数据项。许多情况下这很合适，但有时每个处理器希望发送或接收各自不同数量的数据项。

以收集调用为例。假设每个处理器做一次本地计算，产生若干数据元素，而且这个数量对每个处理器都不同（或者至少并非全都相同）。在常规的 `MPI_Gather` 调用中，根处理器有一个大小为 $n P$ 的缓冲区，其中 $n$ 是每个处理器产生的元素数，$P$ 是处理器数。来自处理器 $p$ 的贡献将放在位置 $p n, dots.c, (p+1)n-1$。

对于可变情况，首先需要计算所需缓冲区的总大小。这可以通过一次简单的 `MPI_Reduce`（以 `MPI_SUM` 为归约运算符）完成：缓冲区大小是 $sum_p n_p$，其中 $n_p$ 是处理器 $p$ 上的元素数。不过也可以稍后再算。

下一个问题是各处理器的贡献将放到缓冲区的什么位置。对于处理器 $p$ 的贡献，其位置是 $sum_(q < p) n_q, dots.c, sum_(q <= p) n_q - 1$。为了计算这些位置，根处理器需要得到所有 $n_p$ 值，它可以用一次 `MPI_Gather` 调用收集它们。

现在所有要素都齐备了。所有处理器像 `MPI_Gather` 一样指定发送缓冲区；但根上的接收缓冲区规范更复杂，现在由以下部分组成：

```text
outbuffer, array-of-outcounts, array-of-displacements, outtype
```

你刚刚已经看到了如何构造这些信息。

例如，在 `MPI_Gatherv` 调用中，每个进程有各自数量的数据项要贡献。为了收集它们，根进程需要用 `MPI_Gather` 找出这些各自的数量，并在本地构造偏移数组。注意偏移数组的大小是 `ntids+1`：最后一个偏移值自动成为所有传入数据的总大小。见下面的例子。

有多种调用允许处理器拥有不同大小的缓冲区：

- 在 `MPI_Scatterv` 中，根进程给每个接收者分发不同数量的数据。
- 反过来，在 `MPI_Gatherv` 中，每个进程贡献不同大小的发送缓冲区到接收结果中；`MPI_Allgatherv` 做同样的事，但把结果留在所有进程上；`MPI_Alltoallv` 在每个进程上做不同大小的收集。

#subsec("3.9.1", "Gatherv 示例")

我们用 `MPI_Gatherv` 把一个不规则的数据集合收集到根上。首先需要一次 `MPI_Gather` 来确定偏移。

```c
// gatherv.c
// we assume that each process has an array "localdata"
// of size "localsize"

// the root process decides how much data will be coming:
// allocate arrays to contain size and offset information
  if (procno==root) {
    localsizes = (int*) malloc( nprocs*sizeof(int) );
    offsets = (int*) malloc( nprocs*sizeof(int) );
  }
// everyone contributes their local size info
  MPI_Gather(&localsize,1,MPI_INT,
         localsizes,1,MPI_INT,root,comm);
// the root constructs the offsets array
  if (procno==root) {
    int total_data = 0;
    for (int i=0; i<nprocs; i++) {
      offsets[i] = total_data;
      total_data += localsizes[i];
    }
    alldata = (int*) malloc( total_data*sizeof(int) );
  }
// everyone contributes their data
  MPI_Gatherv(localdata,localsize,MPI_INT,
          alldata,localsizes,offsets,MPI_INT,root,comm);
```

```text
make[3]: `gatherv' is up to date.
TACC:  Starting up job 4328411
TACC:  Starting parallel tasks...
Local sizes: 13, 12, 13, 14, 11, 12, 14, 6, 12, 8,
Collected:
  0:1,1,1,1,1,1,1,1,1,1,1,1,1;
  1:2,2,2,2,2,2,2,2,2,2,2,2;
  ...
  9:10,10,10,10,10,10,10,10;
TACC:  Shutdown complete. Exiting.
```

```python
## gatherv.py
# implicitly using root=0
globalsize = comm.reduce(localsize)
if procid==0:
    print("Global size=%d" % globalsize)
collecteddata = np.empty(globalsize,dtype=int)
counts = comm.gather(localsize)
comm.Gatherv(localdata, [collecteddata, counts])
```

#subsec("3.9.2", "Allgatherv 示例")

在实际的 gatherv 调用之前，需要构造计数数组和位移数组。最简单的方式是用一次归约。

```c
// allgatherv.c
MPI_Allgather
  ( &my_count,1,MPI_INT,
    recv_counts,1,MPI_INT, comm );
int accumulate = 0;
for (int i=0; i<nprocs; i++) {
  recv_displs[i] = accumulate; accumulate += recv_counts[i]; }
int *global_array = (int*) malloc(accumulate*sizeof(int));
MPI_Allgatherv
  ( my_array,procno+1,MPI_INT,
    global_array,recv_counts,recv_displs,MPI_INT, comm );
```

在 Python 中，接收缓冲区必须包含计数数组和位移数组。

```python
## allgatherv.py
mycount = procid+1
my_array = np.empty(mycount,dtype=np.float64)
```

```python
my_count = np.empty(1,dtype=int)
my_count[0] = mycount
comm.Allgather( my_count,recv_counts )

accumulate = 0
for p in range(nprocs):
    recv_displs[p] = accumulate; accumulate += recv_counts[p]
global_array = np.empty(accumulate,dtype=np.float64)
comm.Allgatherv( my_array, [global_array,recv_counts,recv_displs,MPI.DOUBLE] )
```

#subsec("3.9.3", "可变全互换")

可变全互换例程 `MPI_Alltoallv` 已在第 3.6.2 节讨论。

#sec("3.10", "MPI 运算符")

MPI *运算符*（类型为 `MPI_Op` 的对象）用于归约运算。最常见的运算符（如求和、求最大值）已内置于 MPI 库中，见第 3.10.1 节。也可以定义新的运算符，见第 3.10.2 节。

#subsec("3.10.1", "预定义运算符")

下表列出*预定义的运算符* `MPI_Op` 值。

#tabbox("3.1", [预定义的 MPI 归约运算符。],
  table(columns: (auto, auto, auto, auto), inset: 3.5pt, stroke: 0.35pt + luma(190),
    align: (left, left, left, left),
    table.header[*MPI 类型*][*Python*][*含义*][*适用类型*],
    [`MPI_MAX`], [`MPI.MAX`], [最大值], [整数、浮点数],
    [`MPI_MIN`], [`MPI.MIN`], [最小值], [整数、浮点数],
    [`MPI_SUM`], [`MPI.SUM`], [求和], [整数、浮点数、复数、多语言类型],
    [`MPI_PROD`], [`MPI.PROD`], [求积], [整数、浮点数、复数],
    [`MPI_REPLACE`], [`MPI.REPLACE`], [覆盖], [任意类型],
    [`MPI_NO_OP`], [`MPI.OP_NULL`], [不变], [任意类型],
    [`MPI_LAND`], [`MPI.LAND`], [逻辑与], [C 整数、逻辑],
    [`MPI_LOR`], [`MPI.LOR`], [逻辑或], [C 整数、逻辑],
    [`MPI_LXOR`], [`MPI.LXOR`], [逻辑异或], [C 整数、逻辑],
    [`MPI_BAND`], [`MPI.BAND`], [按位与], [整数、字节、多语言类型],
    [`MPI_BOR`], [`MPI.BOR`], [按位或], [整数、字节、多语言类型],
    [`MPI_BXOR`], [`MPI.BXOR`], [按位异或], [整数、字节、多语言类型],
    [`MPI_MAXLOC`], [`MPI.MAXLOC`], [最大值及其位置], [`MPI_DOUBLE_INT` 等],
    [`MPI_MINLOC`], [`MPI.MINLOC`], [最小值及其位置], [`MPI_DOUBLE_INT` 等],
  ))

#subsec("3.10.1.1", "Minloc 与 maxloc")

`MPI_MAXLOC` 和 `MPI_MINLOC` 运算同时给出最大值以及它所在的秩。它们的结果是一个包含归约数据和秩的结构体。

在 C 中，归约调用使用的类型有：`MPI_FLOAT_INT`、`MPI_LONG_INT`、`MPI_DOUBLE_INT`、`MPI_SHORT_INT`、`MPI_2INT`、`MPI_LONG_DOUBLE_INT`。同样，输入也应由这类结构体组成：输入应该是这种结构类型的数组，其中 `int` 是数值所在的秩。

这些类型可能具有一些不寻常的大小属性：

```c
// longint.c
MPI_Type_size( MPI_LONG_INT,&s );
printf("MPI_LONG_INT size=%d\n",s);
MPI_Aint ss;
MPI_Type_extent( MPI_LONG_INT,&ss );
printf("MPI_LONG_INT extent=%ld\n",ss);
```

```text
MPI_LONG_INT size=12
MPI_LONG_INT extent=16
```

#notebox("Fortran", [Min/maxloc 类型], [
  最早的 Fortran 接口是围绕 Fortran 77 特性设计的，因此没有使用 Fortran 派生类型（`Type` 关键字）。相反，所有整数索引都存储在正在归约的任意类型中。可用的结果类型有 `MPI_2REAL`、`MPI_2DOUBLE_PRECISION`、`MPI_2INTEGER`。

  同样，输入必须是这些类型的数组。看这个例子：

  ```fortran
  Real*8,dimension(2,N) :: input,output
  call MPI_Reduce( input,output, N, MPI_2DOUBLE_PRECISION, &
      MPI_MAXLOC, root, comm )
  ```
])

#notebox("MPL", [运算符], [
  算术：`plus`、`multiplies`、`max`、`min`。
  逻辑：`logical_and`、`logical_or`、`logical_xor`。
  按位：`bit_and`、`bit_or`、`bit_xor`。
])

#subsec("3.10.2", "用户定义运算符")

除预定义运算符外，MPI 还允许在归约或扫描操作中使用*用户定义运算符*。

用于此事的例程是 `MPI_Op_create`，它接收一个用户函数，并把它转换为 `MPI_Op` 类型的对象，然后可以在任何归约中使用：

```c
MPI_Op rwz;
MPI_Op_create(reduce_without_zero,1,&rwz);
MPI_Allreduce(data+procno,&positive_minimum,1,MPI_INT,rwz,comm);
```

#notebox("Python", [定义归约运算符], [
  在 Python 中，`Op.Create` 是 `MPI` 类的类方法。

  ```python
  rwz = MPI.Op.Create(reduceWithoutZero)
  positive_minimum = np.zeros(1,dtype=intc)
  comm.Allreduce(data[procid],positive_minimum,rwz);
  ```
])

用户函数需要具有如下签名：

```c
typedef void MPI_User_function
    ( void *invec, void *inoutvec, int *len,
      MPI_Datatype *datatype);
```

```fortran
FUNCTION USER_FUNCTION( INVEC(*), INOUTVEC(*), LEN, TYPE)
<type> INVEC(LEN), INOUTVEC(LEN)
INTEGER LEN, TYPE
```

例如，下面是一个在非负整数数组中查找最小非零数的运算符：

```c
void reduce_without_zero(void *in, void *inout, int *len,
                         MPI_Datatype *dtype) {
  for (int i=0; i<*len; i++) {
    int n = ((int*)in)[i], r = ((int*)inout)[i];
    int m;
    if (n==0) m = r;
    else if (r==0) m = n;
    else if (n<r) m = n;
    else m = r;
    ((int*)inout)[i] = m;
  }
}
```

#notebox("Python", [归约函数], [
  Python 中对应的函数接收原始缓冲区作为参数，因此最好先用 `np.frombuffer` 把它们转换为 NumPy 数组：

  ```python
  ## reductpositive.py
  def reduceWithoutZero(in_buf, inout_buf, datatype):
      typecode = MPI._typecode(datatype)
      assert typecode is not None ## check MPI datatype is built-in
      dtype = np.dtype(typecode)

      in_array = np.frombuffer(in_buf, dtype)
      inout_array = np.frombuffer(inout_buf, dtype)

      n = in_array[0]; r = inout_array[0]
      if n==0:
          m = r
      elif r==0:
          m = n
      elif n<r:
          m = n
      else:
          m = r
      inout_array[0] = m
  ```

  `assert` 语句是因为这种 MPI 数据类型到 NumPy dtype 的映射只适用于内置 MPI 数据类型。
])

#notebox("MPL", [用户定义运算符], [
  用户定义运算符可以是一个带有 `operator()` 的模板类。例如：

  ```cpp
  // reduceuser.cxx
  template<typename T>
  class lcm {
  public:
    T operator()(T a, T b) {
      T zero=T();
      T t((a/gcd(a, b))*b);
      if (t<zero)
        return -t;
      return t;
    }
  };
  ```

  ```cpp
  comm_world.reduce(lcm<int>(), 0, v, result);
  ```

  模板类也可以写成 lambda 表达式。

  #impl-box[也可以用 lambda 进行归约；示例见作者仓库中的 `mplreducecomplex`。]
])

该函数有一个数组长度参数 `len`，以便一次性对整个数组做逐点归约。`inoutvec` 数组包含部分归约结果，通常由该函数覆盖。

对用户函数有一些限制：

- 除 `MPI_Abort` 外，不能调用 MPI 函数。
- 它必须是可结合的；也可以选择满足交换律，这一点会传给 `MPI_Op_create` 调用。

#exercise-box("3.21", [
  编写归约函数，实现向量的*一范数*：

  $ norm(x)_1 = sum_i |x_i| $

  （本练习的骨架代码见 `onenorm`。）
])

运算符可以用对应的 `MPI_Op_free` 销毁：

```c
int MPI_Op_free(MPI_Op *op)
```

这会把运算符设为 `MPI_OP_NULL`。在面向对象语言中不必这样做，析构函数会处理。

可以用 `MPI_Op_commutative` 查询运算符是否满足交换律。

#subsec("3.10.3", "局部归约")

`MPI_Op` 的应用可以用例程 `MPI_Reduce_local` 在本地执行。结合某种发送/接收方案，你可以构建自己的全局归约。注意这个例程不接收通信器，因为它是纯本地的。

#sec("3.11", "非阻塞集合通信")

上面已经看到 `Isend` 和 `Irecv` 例程如何让通信与计算重叠。对于目前见到的集合通信，这是做不到的：它们的行为类似阻塞发送或接收。不过，MPI 3 引入了非阻塞集合通信。

这类操作可以用来提高效率。例如，计算

$ y <- A x + (x^T x) y $

涉及一个矩阵向量乘（在稀疏矩阵情况下主要由计算主导）和一个内积（通常主要由通信开销主导）。可以这样写：

```c
MPI_Iallreduce( .... x ..., &request);
// compute the matrix vector product
MPI_Wait(request);
// do the addition
```

这也可以用于三维 FFT 操作 [15]。有时非阻塞集合通信还能用于不那么显然的用途，例如 [16] 中的 `MPI_Ibarrier`。

它们的调用序列与阻塞版本大致相同，只是会输出一个 `MPI_Request`。然后可以用 `MPI_Wait` 调用确保该集合通信已经完成。

非阻塞集合通信在性能上有一些优势：

- 同时做两个归约（在同一个通信器上），使用不同运算符：

  $ alpha <- x^T y, quad beta <- norm(z)_infinity $

  写成：

  ```c
  MPI_Allreduce( &local_xy,  &global_xy, 1,MPI_DOUBLE,MPI_SUM,comm);
  MPI_Allreduce( &local_xinf,&global_xin,1,MPI_DOUBLE,MPI_MAX,comm);
  ```

- 在相互重叠的通信器上同时做集合通信；
- 让非阻塞集合通信与阻塞集合通信重叠。

#exercise-box("3.22", [
  重做习题 7.1。只让第一行和第一列拥有某些数据，它们分别通过列和行进行广播。现在每个进程同时参与两次集合通信。用非阻塞广播实现它，并测量阻塞与非阻塞方案的耗时差异。（本练习的骨架代码见 `procgridnonblock`。）
])

#remark-box([阻塞与非阻塞不能混用：要么所有进程都调用非阻塞版本，要么都调用阻塞版本。因此下面的代码是错误的：

```c
if (rank==root)
  MPI_Reduce( &x /* ... */ root,comm );
else
  MPI_Ireduce( &x /* ... */ );
```

这与非阻塞点对点调用的行为不同：你可以用 `MPI_Irecv` 接收一条由 `MPI_Send` 发出的消息。])

#remark-box([与发送/接收不同，集合通信没有标识标签。对于阻塞集合通信，这不会导致歧义；对于非阻塞集合通信，这意味着所有进程必须以完全相同的顺序发出它们。])

非阻塞集合通信列表：

- `MPI_Igather`、`MPI_Igatherv`、`MPI_Iallgather`、`MPI_Iallgatherv`；
- `MPI_Iscatter`、`MPI_Iscatterv`；
- `MPI_Ireduce`、`MPI_Iallreduce`、`MPI_Ireduce_scatter`、`MPI_Ireduce_scatter_block`；
- `MPI_Ialltoall`、`MPI_Ialltoallv`、`MPI_Ialltoallw`；
- `MPI_Ibarrier`（第 3.11.2 节）；
- `MPI_Ibcast`；
- `MPI_Iexscan`、`MPI_Iscan`。

#notebox("MPL", [非阻塞集合通信], [
  非阻塞集合通信的参数列表与对应的阻塞变体相同，只是它们不返回 `void`，而是返回一个 `irequest` 对象。等待调用是 `irequest` 对象的方法。

  ```cpp
  // ireducescalar.cxx
  float x{1.},sum;
  auto reduce_request =
    comm_world.ireduce(mpl::plus<float>(), 0, x, sum);
  reduce_request.wait();
  if (comm_world.rank()==0) {
    std::cout << "sum = " << sum << '\n';
  }
  ```
])

#subsec("3.11.1", "例子")

#subsec("3.11.1.1", "数组转置")

为了说明多个非阻塞集合通信的重叠，考虑转置一个数据矩阵。最初每个进程拥有矩阵的一行，转置后每个进程拥有一列。由于每一行都需要分发给所有进程，从算法上说这相当于一系列散发调用，每个进程发起一次。

```c
// itransposeblock.c
for (int iproc=0; iproc<nprocs; iproc++) {
  MPI_Scatter( regular,1,MPI_DOUBLE,
         &(transpose[iproc]),1,MPI_DOUBLE,
         iproc,comm);
}
```

引入非阻塞的 `MPI_Iscatter` 调用后，变成：

```c
MPI_Request scatter_requests[nprocs];
for (int iproc=0; iproc<nprocs; iproc++) {
  MPI_Iscatter( regular,1,MPI_DOUBLE,
          &(transpose[iproc]),1,MPI_DOUBLE,
          iproc,comm,scatter_requests+iproc);
}
MPI_Waitall(nprocs,scatter_requests,MPI_STATUSES_IGNORE);
```

#exercise-box("3.23", [
  你能用 `MPI_Igather` 实现同样的算法吗？
])

#subsec("3.11.1.2", "模板计算")

#figbox("3.10", fig-stencil-collective(), [五点模板收集示意。])

广受欢迎的五点模板计算看起来不像集合操作，通常也确实用（非阻塞）发送/接收操作来实现。不过，如果我们在每个子区域上创建一个子通信器，其中恰好包含该区域及其邻居（见图 3.10），就可以把通信模式表述为每个子通信器上的一次收集。使用普通集合通信时无法以无死锁的方式表述，但非阻塞集合通信使之可行。

我们将在第 11.2 节看到这种操作更优雅的表述。

#subsec("3.11.2", "非阻塞障碍")

最令人惊讶的非阻塞集合通信大概是 `MPI_Ibarrier`。理解它的方式是：不要从时间同步的角度看障碍，而要从状态一致性的角度看：到达障碍表示一个进程已经达到某种状态，离开障碍表示所有进程都处于相同状态。普通障碍是等待一致的阻塞版本，而非阻塞障碍则是：

- 发出障碍表示一个进程已达到某种状态；
- 请求完成表示所有进程都已到达障碍。

一个场景是局部细化：某些进程决定细化它们的子区域，并需要把这个事实通知邻居。这里的问题是，大多数进程并不在这些邻居之中，因此它们不应发出任何类型的接收。相反，每个执行细化的进程向邻居发送数据，而每个进程都发出一个障碍。

```c
// ibarrierprobe.c
if (i_do_send) {
  /*
   * Pick a random process to send to,
   * not yourself.
   */
  int receiver = rand()%nprocs;
  MPI_Ssend(&data,1,MPI_FLOAT,receiver,0,comm);
}
/*
 * Everyone posts the non-blocking barrier
 * and gets a request to test/wait for
 */
MPI_Request barrier_request;
MPI_Ibarrier(comm,&barrier_request);
```

现在每个进程交替探测消息，并测试障碍是否完成。探测通过非阻塞的 `MPI_Iprobe` 调用完成，测试障碍完成则通过 `MPI_Test` 完成。

```c
for ( ; ; step++) {
  int barrier_done_flag=0;
  MPI_Test(&barrier_request,&barrier_done_flag,
           MPI_STATUS_IGNORE);
//stop if you're done!
  if (barrier_done_flag) {
    break;
  } else {
// if you're not done with the barrier:
    int flag; MPI_Status status;
    MPI_Iprobe
      ( MPI_ANY_SOURCE,MPI_ANY_TAG,
        comm, &flag, &status );
    if (flag) {
// absorb message!
```

我们可以利用阻塞障碍会产生的空闲时间，让非阻塞障碍发挥作用。在下面的代码片段中，进程测试障碍是否完成；若尚未完成，就执行一些本地工作：

```c
// findbarrier.c
MPI_Request final_barrier;
MPI_Ibarrier(comm,&final_barrier);

int global_finish=mysleep;
do {
  int all_done_flag=0;
  MPI_Test(&final_barrier,&all_done_flag,MPI_STATUS_IGNORE);
  if (all_done_flag) {
    break;
  } else {
    int flag; MPI_Status status;
// force progress
    MPI_Iprobe
      ( MPI_ANY_SOURCE,MPI_ANY_TAG,
        comm, &flag, MPI_STATUS_IGNORE );
    printf("[%d] going to work for another second\n",procid);
    sleep(1);
    global_finish++;
  }
} while (1);
```

#sec("3.12", "集合通信的性能")

广播很容易可视化，如图 3.11 所示：

#figbox("3.11", fig-bcast-simple(), [简单的广播。])

根进程把全部数据直接发送给其他每个进程。这描述了操作的语义，但实际实现方式往往大不相同。

消息传递的时间可以简单地建模为

$ alpha + beta n $

其中 $alpha$ 是延迟，即建立两个进程之间通信的一次性开销；$beta$ 是每字节时间（带宽的倒数）；$n$ 是发送的字节数。

假设一个处理器一次只能发送一条消息，那么图 3.11 中的广播所需时间与处理器数成正比。

#exercise-box("3.24", [
  涉及 $p$ 个进程的广播需要多少总时间？分别给出 $alpha$ 项和 $beta$ 项。
])

改善这一点的一种方法是把广播组织成树形。

#figbox("3.12", fig-bcast-tree(), [基于树的广播。])

如图 3.12 所示。

#exercise-box("3.25", [
  现在通信时间如何依赖于处理器数？同样分别给出 $alpha$ 项和 $beta$ 项。

  $alpha, beta$ 项的下界是什么？
])

集合通信复杂度的理论在相关章节中有更详细的描述；另见 [3]。

#sec("3.13", "集合通信与同步")

除障碍以外的集合通信在处理器之间存在同步效果。例如，在

```c
MPI_Bcast( ....data... root);
MPI_Send(....);
```

中，所有处理器上的发送操作都会在根进程执行广播之后发生。

#figbox("3.13", fig-reduce-two-node(), [两个双插槽 12 核节点之间归约操作的跟踪图。])

反过来，在归约操作中，根进程可能需要等待其他处理器。图 3.13 给出了两个节点上归约操作的 TAU 跟踪图，每个节点有两个 6 核插槽（处理器）。我们看到#footnote[这里使用的是 mvapich 1.6 版本；在 1.9 版本中，节点内归约的实现改为模拟共享内存。]：

- 在每个插槽内，归约是线性累加；
- 在每个节点上，核心 0 和核心 6 合并它们的结果；
- 然后通过网络完成最终的累加。

我们还看到两个节点并非完全同步，这对 MPI 应用来说是正常的。因此，第一个节点上的核心 0 会空闲等待，直到它收到第二个节点上核心 12 发来的部分结果。

#figbox("3.14", fig-backintime(), [发送调用与集合通信调用可能的时间顺序。])

虽然集合通信在宽松意义上有同步作用，但无法对处理器之间集合通信前后的事件作出任何断言：

```c
...event 1...
MPI_Bcast(....);
...event 2....
```

考虑一个具体场景：

```c
switch(rank) {
    case 0:
        MPI_Bcast(buf1, count, type, 0, comm);
        MPI_Send(buf2, count, type, 1, tag, comm);
        break;
    case 1:
        MPI_Recv(buf2, count, type, MPI_ANY_SOURCE, tag, comm, &status);
        MPI_Bcast(buf1, count, type, 0, comm);
        MPI_Recv(buf2, count, type, MPI_ANY_SOURCE, tag, comm, &status);
        break;
    case 2:
        MPI_Send(buf2, count, type, 1, tag, comm);
        MPI_Bcast(buf1, count, type, 0, comm);
        break;
}
```

注意处理器 1 的接收调用中使用了 `MPI_ANY_SOURCE` 参数。一种显然的执行顺序是：

1. 进程 2 的发送被处理器 1 接收；
2. 所有进程执行广播；
3. 进程 0 的发送被处理器 1 接收。

不过，下面这种执行顺序同样可能：

1. 处理器 0 开始广播，然后执行发送；
2. 处理器 1 的接收收到来自 0 的数据，然后执行它在广播中的部分；
3. 处理器 1 收到进程 2 发来的数据，最后进程 2 执行它在广播中的部分。

如图 3.14 所示。

#sec("3.14", "性能考虑")

本节考虑集合通信可以有哪些不同实现方式，以及这些决策对性能的影响。你可以用 SimGrid（教程见第 57.5 节）测试这里描述的算法。

#subsec("3.14.1", "可扩展性")

编写并行软件有两个动机。首先，如果某个问题通常需要时间 $T$ 来解决，那么我们希望用 $p$ 个处理器时只需时间 $T\/p$。如果成立，我们就说这种并行方案在时间上是可扩展的。实践中，我们往往接受一些小的额外项：如下文所示，并行化常常会给运行时间增加一个 $log_2 p$ 项。

#exercise-box("3.26", [
  讨论下列算法的可扩展性：

  - 有一个浮点数数组，需要计算每个元素的 sine；
  - 有一个二维数组，表示区间 $[-2, 2]^2$，要画出 Mandelbrot 集的图像，因此需要计算每个点的颜色；
  - 习题 2.6 中的素性测试。
])

还有一种说法是并行算法在空间上可扩展：更多处理器带来更多内存，从而能运行更大的问题。

#exercise-box("3.27", [
  结合现代处理器设计讨论空间可扩展性。
])

#subsec("3.14.2", "集合通信的复杂度与可扩展性")

#subsubsec("3.14.2.1", "广播")

*朴素广播*

编写一个广播操作，让根进程对每个其他进程做一次 `MPI_Send`。

按 $alpha, beta$ 表示，它的预期性能如何？运行一些测试验证。

*简单环*

让根进程只发送给下一个进程，再由该进程发送给它的邻居。这种方案称为桶链；另见第 4.1.5 节。

按 $alpha, beta$ 表示，它的预期性能如何？运行一些测试验证。

#figbox("3.15", fig-bucketpipe(), [流水线化的桶链。])

*流水线环*

在环形广播中，每个进程必须接收到完整消息后才能继续传递。我们可以把消息拆成多段分块发送来提高效率（见图 3.15）。当消息足够长、带宽开销超过延迟时，这会带来优势。

假设发送缓冲区长度大于 1。把缓冲区分为若干块。根进程依次把各块发送给下一个进程，每个进程收到什么块就把什么块继续传下去。

按 $alpha, beta$ 表示，它的预期性能如何？为什么它比简单环更好？运行一些测试验证。

*递归倍增*

广播这类集合通信可以通过*递归倍增*来*实现*：根进程发送给另一个进程，然后根进程和该进程分别发送给另外两个进程，这四个再发送给另外四个，依此类推。不过，在实际物理体系结构中，这种方案可以有多种实现方式，性能差异很大。

首先考虑进程 0 为根，它先发送给进程 1；然后它们发送给 2 和 3；这四个再发送给 4–7，依此类推。如果体系结构是处理器线性阵列，这会造成争用：多条消息想要经过同一根线路。（这也与二分带宽的概念有关。）

在下面的分析中，我们假设采用虫孔路由：一条消息在网络中建立一条路径，占用必要的线路，并且发送时间与网络距离无关。也就是说，任何消息的发送时间都可以建模为 $T(n) = alpha + beta n$，只要所需连接可用，无论源和目的在哪里。

#exercise-box("3.28", [
  分析刚才描述的递归倍增广播在虫孔路由下的运行时间。

  用阻塞 MPI 发送和接收调用实现这个广播。如果可以使用 SimGrid，用若干组参数运行测试。
])

另一种避免争用的方案，是让每个倍增阶段把网络分成互不相交的两半。即进程 0 发送给 $P\/2$，之后这两个进程在网络的两半中重复算法，分别发送给 $P\/4$ 和 $3P\/4$。

#exercise-box("3.29", [
  分析递归倍增的这个变体。编写代码并在 SimGrid 上测量运行时间。
])

#exercise-box("3.30", [
  重做习题 3.28，用非阻塞的 `MPI_Isend`/`MPI_Irecv` 调用代替阻塞调用。

  确保测试数据是否正确传播。
])

MPI 实现通常有多种算法，并动态地在它们之间切换。有时可以通过环境变量自行选择算法。

#notebox("TACC", none, [对于 Intel MPI，见 #link("https://software.intel.com/en-us/mpi-developer-reference-linux-i-mpi-adjust-family-environment-variables")[https://software.intel.com/en-us/mpi-developer-reference-linux-i-mpi-adjust-family-environment-variables]。])

#sec("3.15", "复习题")

对于所有判断题，如果回答“错误”，请给出一行理由。

#review-box("3.31", [
  如何用 MPI 集合通信实现下列场景？

  - 让每个进程计算一个随机数，把最大值打印到屏幕上；
  - 每个进程再计算一个随机数，现在想用它们的最大值来缩放这些数；
  - 让每个进程计算一个随机数，打印最大值是在哪个处理器上计算出来的。
])

#review-box("3.32", [
  MPI 集合通信至少可以分为以下几类：

  1. 带根 vs 不带根；
  2. 缓冲区长度相同 vs 长度可变；
  3. 阻塞 vs 非阻塞。

  分别给出每种类型的例子。
])

#review-box("3.33", [判断正误：集合通信例程都是关于进程之间用户数据的传输。])

#review-box("3.34", [判断正误：`MPI_Scatter` 调用把相同的数据放到每个进程上。])

#review-box("3.35", [判断正误：使用 `MPI_IN_PLACE` 选项时，在 `MPI_Reduce` 中只需要发送缓冲区的空间。])

#review-box("3.36", [判断正误：使用 `MPI_IN_PLACE` 选项时，在 `MPI_Gather` 中只需要发送缓冲区的空间。])

#review-box("3.37", [
  给定一个分布式数组，每个处理器存储

  ```c
  double x[N]; // N can vary per processor
  ```

  写出近似的 MPI 代码，计算数组中的最大值，并把结果留在每个处理器上。
])

#review-box("3.38", [
  ```c
  double data[Nglobal];
  int myfirst = /* something */, mylast = /* something */;
  for (int i=myfirst; i<mylast; i++) {
    if (i>0 && i<N-1) {
      process_point( data,i,Nglobal );
    }
  }
  void process_point( double *data,int i,int N ) {
      data[i-1] = g(i-1); data[i] = g(i); data[i+1] = g(i+1);
      data[i] = f(data[i-1],data[i],data[i+1]);
  }
  ```

  它在时间上可扩展吗？在空间上可扩展吗？缺少什么 MPI 调用？
])

#review-box("3.39", [
  ```c
  double data[Nlocal+2]; // include left and right neighbor
  int myfirst = /* something */, mylast = myfirst+Nlocal;
  for (int i=0; i<Nlocal; i++) {
    if (i>0 && i<N-1) {
      process_point( data,i,Nlocal );
  }
  void process_point( double *data,int i0,int n ) {
    int i = i0+1;
    data[i-1] = g(i-1); data[i] = g(i); data[i+1] = g(i+1);
    data[i] = f(data[i-1],data[i],data[i+1]);
  }
  ```

  它在时间上可扩展吗？在空间上可扩展吗？缺少什么 MPI 调用？
])

#review-box("3.40", [
  使用上一题的数据，给出归一化数组的代码，即缩放每个元素使 $norm(x)_2 = 1$。
])

#review-box("3.41", [
  正如 `MPI_Allreduce` 等价于 `MPI_Reduce` 后接 `MPI_Bcast`，`MPI_Reduce_scatter` 至少等价于下列某些组合。选出等价的组合，并讨论时间或空间复杂度的差异：

  1. `MPI_Reduce` 后接 `MPI_Scatter`；
  2. `MPI_Gather` 后接 `MPI_Scatter`；
  3. `MPI_Allreduce` 后接 `MPI_Scatter`；
  4. `MPI_Allreduce` 后接某个本地操作（什么操作？）；
  5. `MPI_Allgather` 后接某个本地操作（什么操作？）。
])

#review-box("3.42", [
  至少想出两种广播算法，比较它们的渐近行为。
])
