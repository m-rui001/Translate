#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(31, "PETSc 对象", "PETSc objects")

== 分布式对象

PETSc 基于 SPMD 模型，所有对象表现得像并行存在、分布在所有进程上。因此在详细讨论具体对象前，简要讨论 PETSc 如何处理分布式对象。

对矩阵或向量需要指定大小。可以有两种方式：

- 指定全局大小，由 PETSc 把对象分布到进程；
- 在每个进程上指定局部大小。

如果同时指定全局和局部大小，PETSc 会检查一致性。

例如，若有 $N$ 个分量的向量或 $N$ 行的矩阵，并有 $P$ 个进程，当 $P$ 整除 $N$ 时每个进程得到 $N/P$ 个分量或行；不能整除时余数分散到各进程。

#figure(image("../figures/img/veclayout.png", width: 72%))

分布方式是按连续块：10 个进程和 1000 个分量的向量中，进程 0 得到范围 $0...99$，进程 1 得到 $100...199$，等等。这个简单方案适合许多情形，但 PETSc 也有更复杂负载均衡设施。

=== 对分布的支持

对象创建并分布后，不需要自己记住大小或分布：可以用 `VecGetSize`、`VecGetLocalSize` 等查询。

对应矩阵例程 `MatGetSize`、`MatGetLocalSize` 给出 $i$ 和 $j$ 方向分布信息，两者可以独立。矩阵按行分布，所以 `MatGetOwnershipRange` 只给出行范围。

```c
// split.c
N = 100; n = PETSC_DECIDE;
PetscSplitOwnership(comm,&n,&N);
PetscPrintf(comm,"Global %d, local %d\n",N,n);

N = PETSC_DECIDE; n = 10;
PetscSplitOwnership(comm,&n,&N);
PetscPrintf(comm,"Global %d, local %d\n",N,n);
```

虽然 PETSc 对象在各进程上用局部内存实现，概念上它们像带全局索引方案的全局对象。因此每个进程可以查询全局对象中哪些元素存储在本地。对向量，相关例程是 `VecGetOwnershipRange`，返回 `low` 和 `high`，分别是存储的第一个元素索引和最后一个索引加一。

这给出惯用法：

```c
VecGetOwnershipRange(myvector,&low,&high);
for (int myidx=low; myidx<high; myidx++)
  // do something at index myidx
```

局部和全局大小的转换也可以用 `PetscSplitOwnership` 显式完成。该例程接收局部和全局大小两个参数，初始化为 `PETSC_DECIDE` 的那个由另一个计算。

== 标量

与显式区分单双精度的语言不同，PETSc 只有一种标量类型 `PetscScalar`，精度在安装时决定。实际上如果安装指定标量类型为复数，`PetscScalar` 甚至可以是复数。

即使用复数的应用也可能有实数量：例如复向量的范数是实数。因此 PETSc 还有 `PetscReal` 类型。还有显式 `PetscComplex`。

此外还有：

```c
#define PETSC_BINARY_INT_SIZE    (32/8)
#define PETSC_BINARY_FLOAT_SIZE  (32/8)
#define PETSC_BINARY_CHAR_SIZE   (8/8)
#define PETSC_BINARY_SHORT_SIZE  (16/8)
#define PETSC_BINARY_DOUBLE_SIZE (64/8)
#define PETSC_BINARY_SCALAR_SIZE sizeof(PetscScalar)
```

=== 整数

PETSc 中的整数大小同样在安装时决定：`PetscInt` 可以是 32 或 64 位。后者对大向量和矩阵索引有用。还有用于捕获 PETSc 例程返回码的 `PetscErrorCode` 类型；见第37.1.2节。

为与其他包兼容，还有两个整数类型：

- `PetscBLASInt`：BLAS/LAPACK 库使用的整数类型。若使用 `-download-blas-lapack` 为 32 位，若用 MKL 可为 64 位。例程 `PetscBLASIntCast` 把 `PetscInt` 转换为 `PetscBLASInt`，过大时返回 `PETSC_ERR_ARG_OUTOFRANGE`。
- `PetscMPIInt`：MPI 库的整数类型，总是 32 位。例程 `PetscMPIIntCast` 把 `PetscInt` 转换为 `PetscMPIInt`，过大时返回 `PETSC_ERR_ARG_OUTOFRANGE`。

许多外部包不支持 64 位整数。

=== 复数

`PetscComplex` 类型数的精度与 `PetscReal` 匹配。用 `PETSC_i` 构造复数：

```c
PetscComplex x = 1.0 + 2.0 * PETSC_i;
```

实部和虚部可用 `PetscRealPart` 和 `PetscImaginaryPart` 提取，返回 `PetscReal`。

还有例程 `VecRealPart` 和 `VecImaginaryPart`，分别把向量替换为其实部或虚部。类似有 `MatRealPart` 和 `MatImaginaryPart`。

=== MPI 标量

对 MPI 调用，`MPIU_REAL` 是与当前 `PetscReal` 对应的 MPI 类型。`MPIU_SCALAR` 对应 `PetscScalar`。`MPIU_COMPLEX` 对应 `PetscComplex`。

=== 布尔

有 `PetscBool` 数据类型，值 `PETSC_TRUE` 和 `PETSC_FALSE`。

== Vec：向量

向量是带线性索引的对象。向量元素是浮点数或复数（第38.2节），不是整数：整数见第31.5.1节。

=== 向量构造

构造向量需要若干步骤。首先，用 `VecCreate` 在通信器上创建向量对象。

#notebox("Python", [向量创建], [
Python 中 `PETSc.Vec()` 创建空句柄对象，随后需要 `create()` 调用。C 和 Fortran 中向量类型是关键字；Python 中是 `PETSc.Vec.Type` 的成员。
```python
## setvalues.py
comm = PETSc.COMM_WORLD
x = PETSc.Vec().create(comm=comm)
x.setType(PETSc.Vec.Type.MPI)
```
])

对应例程 `VecDestroy` 释放数据并把指针置零。（由于底层 MPI 技术细节，它和所有 Destroy 例程都是集合的。）

向量类型用 `VecSetType` 设置。最常见类型：

- `VECSEQ`：顺序向量，即位于单进程上；通常在 `MPI_COMM_SELF` 或 `PETSC_COMM_SELF` 上创建。
- `VECMPI`：分布在通信器上的向量；通常在 `MPI_COMM_WORLD` 或 `PETSC_COMM_WORLD` 或由其派生的通信器上创建。
- `VECSTANDARD`：单进程时为 `VECSEQ`，多进程时为 `VECMPI`。

你也许奇怪为什么存在这些类型：本可以只有一种尽量并行的类型。原因是并行运行时偶尔每个进程上可能有单独的线性系统，这要求每个进程有顺序向量（和矩阵），而不是更大线性系统的一部分。

创建好一个向量后，可以用 `VecDuplicate` 创建更多类似向量：

```c
VecDuplicate(Vec old,Vec *new);
```

或用 `VecDuplicateVecs` 创建多个向量：

```c
VecDuplicateVecs(Vec old,PetscInt n,Vec **new);
```

对后者有联合销毁调用 `VecDestroyVecs`：

```c
VecDestroyVecs(PetscInt n,Vec **vecs);
```

（Fortran 中不同。）

=== 向量布局

创建过程下一步用 `VecSetSizes` 设置向量大小。由于向量通常分布式，这涉及全局大小和处理器上的大小。同时设置两者是冗余的，所以可以指定一个让库计算另一个，用设为 `PETSC_DECIDE` 表示。

#notebox("Python", [向量大小], [
对未指定的参数用 `PETSc.DECIDE`：
```python
x.setSizes([2,PETSc.DECIDE])
```
])

大小用 `VecGetSize` 查询全局大小、`VecGetLocalSize` 查询局部大小。

每个处理器得到向量的连续部分。用 `VecGetOwnershipRange` 查询本进程第一个索引以及下一个进程的第一个索引。

通常最好让 PETSc 管理矩阵和向量对象的内存，包括分配和释放。但在 PETSc 与其他应用接口时，可能希望从已分配数组创建 `Vec` 对象：`VecCreateSeqWithArray` 和 `VecCreateMPIWithArray`。

```c
VecCreateSeqWithArray
   (MPI_Comm comm,PetscInt bs,
    PetscInt n,PetscScalar *array,Vec *V);
VecCreateMPIWithArray
   (MPI_Comm comm,PetscInt bs,
    PetscInt n,PetscInt N,PetscScalar *array,Vec *vv);
```

第31.4.1节会看到也可以用 `MatCreateVecs` 根据矩阵布局创建向量。

=== 向量操作

有许多操作向量的例程可用于编写科学应用。例如范数、向量加法（包括 BLAS 型 `AXPY` 例程 `VecAXPY`）、逐点缩放、内积。大量此类操作通过单个 VecXYZ 调用可用。

用于调试时，`VecView` 可把向量以 ASCII 输出显示在屏幕上：

```c
// fftsine.c
PetscCall( VecView(signal,PETSC_VIEWER_STDOUT_WORLD) );
PetscCall( MatMult(transform,signal,frequencies) );
PetscCall( VecScale(frequencies,1./Nglobal) );
PetscCall( VecView(frequencies,PETSC_VIEWER_STDOUT_WORLD) );
```

但该调用也可使用更通用的 `PetscViewer` 对象，例如把向量转储到文件。

一些代表性向量例程：

```c
PetscReal lambda;
ierr = VecNorm(y,NORM_2,&lambda); CHKERRQ(ierr);
ierr = VecScale(y,1./lambda); CHKERRQ(ierr);
```

#exercise-box("31.1", [
用 `VecGetSize`、`VecGetLocalSize`、`VecGetOwnershipRange` 创建值为单个正弦波的向量。快速目视检查：
```text
ibrun vec -n 12 -vec_view
```
（本练习骨架代码见 `vec`。）
])
#exercise-box("31.2", [
用 `VecDot`、`VecScale` 和 `VecNorm` 计算向量 `x,y` 的内积，缩放向量 `x`，并检查其范数：
$p <- x^t y$，$x <- x/p$，$n <- norm(x)_2$。
])

#notebox("Python", [向量操作], [
加号运算符被重载，因此定义了：
```c
    x+y
```
```c
    x.sum() # max,min,....
    x.dot(y)
    x.norm(PETSc.NormType.NORM_INFINITY)
```
])

==== 分割集合操作

MPI（原则上）能够重叠计算与通信，即隐藏延迟。PETSc 支持这一点，把范数和内积分成两个阶段：

- 用 `VecDotBegin` / `VecNormBegin` 开始内积/范数；
- 用 `VecDotEnd` / `VecNormEnd` 结束内积/范数。

即使没有重叠，也可以用这些调用组合若干集合操作：做一个内积和一个范数的 `Begin` 调用，然后按相同顺序做 `End` 调用。这样对两字包只做一次归约，而不是对单字分别做两次归约。

=== 向量元素

设置传统数组元素很简单；设置分布式数组元素更难。首先 `VecSet` 把向量设为常数值：

```c
ierr = VecSet(x,1.); CHKERRQ(ierr);
```

一般情况下，设置 PETSc 向量元素用 `VecSetValue`，使用全局编号；任何进程都可以设置向量任何元素。还有 `VecSetValues` 设置多个元素，主要用于设置块矩阵的稠密子块。

通过用 `VecSetValue` 设置单个元素、用 `VecSetValues` 设置两个元素说明两者。后者需要长度 2 的索引和值数组；索引不必连续。

```c
i = 1; v = 3.14;
VecSetValue(x,i,v,INSERT_VALUES);
ii[0] = 1; ii[1] = 2; vv[0] = 2.7; vv[1] = 3.1;
VecSetValues(x,2,ii,vv,INSERT_VALUES);
```

#notebox("Fortran", [设置值], [
值/多个值例程在 Fortran 中工作方式相同。注意尽管有类型检查，使用 `values` 例程并传标量是允许的。
])
#notebox("Python", [设置向量值], [
单元素：
```python
x.setValue(0,1.)
```
多元素：
```python
x.setValues( [2*procno,2*procno+1], [2.,3.] )
```
])

用 `VecSetValue` 设置本地向量元素相当于在局部数组简单插入。然而属于另一个进程的元素需要传输。这通过两个调用完成：`VecAssemblyBegin` 和 `VecAssemblyEnd`。

```fortran
if (myrank==0) then
   do vecidx=0,globalsize-1
      vecelt = vecidx
      call VecSetValue(vector,vecidx,vecelt,INSERT_VALUES,ierr)
   end do
end if
call VecAssemblyBegin(vector,ierr)
call VecAssemblyEnd(vector,ierr)
```

（如果了解 MPI 库，会认出第一个调用对应投递非阻塞发送和接收调用；第二个包含等待调用。因此这些分离调用使隐藏延迟成为可能。）

```c
VecAssemblyBegin(myvec);
// do work that does not need the vector myvec
VecAssemblyEnd(myvec);
```

元素可以用 `INSERT_VALUES` 插入，或用 `ADD_VALUES` 相加。不能立即混用这些模式；需要在 add/insert 阶段之间调用 `VecAssemblyBegin` / `VecAssemblyEnd`。

==== 显式元素访问

由于向量例程覆盖大量操作，几乎不需要访问实际元素。如果仍需要，可以用 `VecGetArray` 一般访问或 `VecGetArrayRead` 只读访问。

PETSc 要求用 `VecRestoreArray` 或 `VecRestoreArrayRead` 正确释放指针。

下面例子通过直接数组访问缩放向量。注意源向量和目标向量调用不同，以及源数组的 `const` 限定：

```c
// vecarray.c
PetscScalar const *in_array;
PetscScalar *out_array;
VecGetArrayRead(x,&in_array);
VecGetArray(y,&out_array);
PetscInt localsize;
VecGetLocalSize(x,&localsize);
for (int i=0; i<localsize; i++)
  out_array[i] = 2*in_array[i];
VecRestoreArrayRead(x,&in_array);
VecRestoreArray(y,&out_array);
```

这个例子还用 `VecGetLocalSize` 确定访问数据大小。即使在分布式上下文中，也只能得到局部元素数组。访问其他进程元素需要显式通信；见第31.5.2节。

`VecGetArray` 操作有一些变体：

- `VecReplaceArray` 释放 `Vec` 对象内存，替换为另一个数组。后者需用 `PetscMalloc` 分配。
- `VecPlaceArray` 也在向量中安装新数组，但保留原数组；可用 `VecResetArray` 恢复。

把一个向量数组放入另一个向量有常见应用：有分布式向量，但想对它本地部分应用 PETSc 操作，如同顺序向量。此时创建顺序向量，并把分布式向量内容用 `VecPlaceArray` 放入。

#notebox("Fortran", [通过指针访问 F90 数组], [
Fortran 中例程 `VecGetArrayF90` 和 `VecRestoreArrayF90` 返回一维数组的（Fortran）指针。
```fortran
!! vecset.F90
  Vec            :: vector
  PetscScalar,dimension(:),pointer :: elements
  call VecGetArray(vector,elements,ierr)
  write (msg,10) myrank,elements(1)
10 format("First element on process",i3,":",f7.4,"\n")
  call PetscSynchronizedPrintf(comm,msg,ierr)
  call PetscSynchronizedFlush(comm,PETSC_STDOUT,ierr)
  call VecRestoreArray(vector,elements,ierr)
```
```fortran
!! vecarray.F90
  PetscScalar,dimension(:),Pointer :: &
       in_array,out_array
  call VecGetArrayRead( x,in_array,ierr )
  call VecGetArray( y,out_array,ierr )
  call VecGetLocalSize( x,localsize,ierr )
  do index=1,localsize
     out_array(index) = 2*in_array(index)
  end do
  call VecRestoreArrayRead( x,in_array,ierr )
  call VecRestoreArray( y,out_array,ierr )
```
（在 3.22 及更早版本中，这些例程名为 `VecGetArrayF90` 等。）
])
#notebox("Python", [向量访问], [
```c
    x.getArray()
    x.getValues(3)
    x.getValues([1, 2])
```
])

=== 文件 I/O

如上所述，`VecView` 可把向量显示在终端屏幕上。但 viewer 实际上更通用。如第37.2.2节解释，它们也可导出向量数据，例如到文件。

相反操作——加载这样导出的向量——是 `VecLoad`。

由于这些操作互为逆操作，通常不需要知道文件格式。但以防万一：

```c
PetscInt    VEC_FILE_CLASSID
PetscInt    number of rows
PetscScalar *values of all entries
```

即文件开始是魔数，然后是向量元素数，随后是所有标量值。

== Mat：矩阵

PETSc 矩阵有多种类型，稀疏和稠密最重要。另一种可能是操作形式的矩阵，只定义作用 $y <- A x$。

=== 矩阵创建

创建矩阵也从指定矩阵集合生活的通信器开始：`MatCreate`。

用 `MatSetType` 设置矩阵类型。主要选择顺序与分布、稠密与稀疏，得到类型 `MATMPIDENSE`、`MATMPIAIJ`、`MATSEQDENSE`、`MATSEQAIJ`。

分布式矩阵按块行划分：每个进程存储一个块行，即连续的一组矩阵行，并存储该块行中所有元素。

#figbox("31.1", image("../figures/img/parallel-matrix.png", width: 78%), [按块行划分矩阵])

要使矩阵向量乘积可执行，输入和输出向量需要按矩阵一致地划分。

对稠密矩阵，块行方案不可扩展；但对 PDE 矩阵有意义，因为按矩阵块划分会导致许多空块。

与向量一样有局部和全局大小；只是现在适用于行和列。用 `MatSetSizes` 设置大小，随后用 `MatGetSize` 查询。局部列大小概念微妙：由于进程存储完整块行，你可能期望局部列大小等于完整矩阵大小，但并非如此。确切定义后面讨论；对正方形矩阵，让局部行列大小相等是安全策略。

不必查询矩阵大小再相应创建向量，可以用例程 `MatCreateVecs`。（有时甚至必需；见第31.4.9节。）

=== 非零结构

对稠密矩阵，指定大小和 MPI 进程数后，容易确定 PETSc 需要为矩阵分配多少空间。对稀疏矩阵更复杂，因为矩阵可以从完全空到完全填满。可以采用动态方法，指定元素时空间增长；但反复分配和重新分配低效。因此 PETSc 给程序员一点负担：需要指定矩阵最终包含多少个元素的上界。

通过一些情况解释。首先考虑只活在单进程上的矩阵。用 `MatSeqAIJSetPreallocation`。对三对角矩阵，指定每行有 3 个元素：

```c
MatSeqAIJSetPreallocation(A,3, PETSC_NULLPTR);
```

如果矩阵不太规则，可用第三个参数给出显式行长度数组：

```c
int *rowlengths;
// allocate, and then:
for (int row=0; row<nrows; row++)
  rowlengths[row] = // calculation of row length
MatSeqAIJSetPreallocation(A,PETSC_NULLPTR,rowlengths);
```

对分布式矩阵，需要相对于矩阵块结构指定该上界。如图31.2所示，矩阵有对角部分和非对角部分。

#figbox("31.2", image("../figures/img/petscmat.png", width: 78%), [矩阵的对角部分与非对角部分])

对角部分描述耦合本进程上输入输出向量元素的矩阵元素。非对角部分包含与本进程之外元素相乘的矩阵元素，用于计算确实位于本进程的元素。

预分配规定现在分别有对角和非对角部分参数：用 `MatMPIAIJSetPreallocation`。对两者可以指定非零元总数的全局上界，或详细行长度列表。对 Laplace 方程矩阵，规定似乎是：

```c
MatMPIAIJSetPreallocation(A, 3, PETSC_NULLPTR, 2, PETSC_NULLPTR);
```

然而这仅当并行划分块结构与域中行结构相等时正确。一般情况下可能需要使用高估值。之后可通过复制矩阵收缩存储。

指定非零元数量上界通常足够且不太浪费。但如果许多行非零元少于这些上界，会浪费大量空间。此时可用列出每行非零元数量的数组替换 `PETSC_NULLPTR` 参数。

=== 矩阵元素

可以用 `MatSetValue` 设置单个矩阵元素，或用 `MatSetValues` 设置一组元素（提供 $i$ 和 $j$ 索引集）。

设置矩阵元素后，矩阵需要组装。PETSc 在此把矩阵元素移动到正确处理器（如果在别处指定）。与向量一样需要两个调用：`MatAssemblyBegin` 和 `MatAssemblyEnd`，可用于隐藏延迟。

元素可以用 `INSERT_VALUES` 插入或用 `ADD_VALUES` 相加。不能立即混用这些模式；需要在 add/insert 阶段之间用 `MAT_FLUSH_ASSEMBLY` 值调用 `MatAssemblyBegin` / `MatAssemblyEnd`。

PETSc 稀疏矩阵非常灵活：可以创建空矩阵然后添加元素。但执行效率很低，因为每次矩阵稍微增长 OS 都需要重新分配。因此 PETSc 有调用让用户指示矩阵最终包含多少元素。

```c
MatSetOption(A, MAT_NEW_NONZERO_ALLOCATION_ERR, PETSC_FALSE)
```

==== 元素访问

如果确实需要访问矩阵元素，有 `MatGetRow` 等例程。任何进程可以用全局行编号请求它拥有的行内容。（请求非本地元素需要取子矩阵的不同机制；第31.4.6节。）

由于 PETSc 面向*稀疏矩阵*，这不仅返回元素值，还返回列号以及存储列数。如果这三个返回值都不需要，可把传入参数设为 `PETSC_NULLPTR`。

PETSc 坚持要用 `MatRestoreRow` 正确释放行。

也可以用 `MatDenseGetArray`、`MatDenseRestoreArray`、`MatSeqAIJGetArray`、`MatSeqAIJRestoreArray` 获取局部矩阵的完整 CRS 内容。（`MatGetArray` / `MatRestoreArray` 已弃用。）

=== 矩阵查看器

矩阵可以以多种方式“查看”（`PetscViewer` 机制见第37.2.2节），从 `MatView` 调用开始。但通常更方便使用在线选项如：

```text
yourprogram -mat_view
yourprogram -mat_view draw
yourprogram -ksp_mat_view draw
```

其中 `mat_view` 由组装例程激活，而 `ksp_mat_view` 只显示作为 `KSP` 对象算子使用的矩阵。不加进一步选项细化时，这会显示稀疏模式内的矩阵元素。使用子选项 `draw` 会使稀疏模式显示在 X11 窗口。

=== 矩阵操作

==== 矩阵向量操作

在 PETSc 典型应用（用迭代法求解大型稀疏线性方程组）中，矩阵向量操作最重要。首先是矩阵向量乘 `MatMult` 和转置乘 `MatMultTranspose`。（复数情况下转置乘不是 Hermitian 矩阵乘；后者用 `MatMultHermitianTranspose`。）

对 BLAS `gemv` 语义 $y <- alpha A x + beta y$，`MatMultAdd` 计算 $z <- A x + y$。

==== 矩阵矩阵操作

有许多矩阵矩阵例程，如 `MatMatMult`。

=== 子矩阵

给定并行矩阵，有两个提取子矩阵的例程：

- `MatCreateSubMatrix` 创建单个并行子矩阵；
- `MatCreateSubMatrices` 在每个进程上创建顺序子矩阵。

=== Shell 矩阵

许多科学应用中，矩阵代表某个算子，我们并不本质关心矩阵元素，只关心矩阵对向量的作用。事实上，某些情况下实现计算矩阵作用的例程比显式构造矩阵更方便。

也许令人惊讶，求解线性方程组可以这样处理。原因是 PETSc 迭代求解器（第34.1节）只需要矩阵乘向量（也许还有矩阵转置乘向量）乘积。

PETSc 支持这种工作模式。例程 `MatCreateShell` 声明参数为算子形式的矩阵。

==== Shell 操作

下一步是添加自定义乘法例程，它由 `MatMult` 调用：`MatShellSetOperation`。

实现实际乘积的例程应与 `MatMult` 签名相同，接受矩阵和两个向量。实现自己的乘积例程的关键在于创建例程的“上下文”参数。用 `MatShellSetContext` 传入指向包含所需上下文信息结构的指针。在乘法例程中用 `MatShellGetContext` 取回。

指定什么操作由关键字 `MATOP_<OP>` 决定，其中 `OP` 是矩阵例程名去掉 `Mat` 部分并全大写。

```c
MatCreate(comm,&A);
MatSetSizes(A,localsize,localsize,matrix_size,matrix_size);
MatSetType(A,MATSHELL);
MatSetFromOptions(A);
MatShellSetOperation(A,MATOP_MULT,(void*)&mymatmult);
MatShellSetContext(A,(void*)Diag);
MatSetUp(A);
```

（`MatSetSizes` 调用需要在 `MatSetType` 前。）

==== Shell 上下文

设置上下文意味着传指向某个已分配结构的指针（实际是地址）：

```c
struct matrix_data mystruct;
MatShellSetContext( A, &mystruct );
```

例程签名有 `void*` 参数，但不必转换。获取上下文意味着需要设置指向结构的指针：

```c
struct matrix_data *mystruct;
MatShellGetContext( A, &mystruct );
```

有点令人困惑的是，Get 例程也有 `void*` 参数，尽管它实际上是指针变量。

=== 多分量矩阵

对多分量物理问题，存储线性系统基本上有两种方式：

+ 把物理方程分组；
+ 把域节点分组。

两者都对应块矩阵，但对 $N$ 个节点和 3 个方程的问题，各自结构是：

+ $3 times 3$ 个大小为 $N$ 的块；
+ $N times N$ 个大小为 3 的块。

第一种可画成 $mat(A_00, A_01, A_02; A_10, A_11, A_12; A_20, A_21, A_22)$，虽然看起来自然，但有计算问题。此类问题的预条件器常形如对角块或下三角块。在 PETSc 矩阵的块行划分下，这意味着预条件器求解最多 50% 效率。

最好用第二种方案，需要 `MATMPIBIJ` 格式，并使用所谓场分裂预条件器。

=== Fourier 变换

FFT 可看作矩阵向量乘。PETSc 支持：用 `MatCreateFFT` 创建矩阵。这要求在配置时加入 FFT 库，如 fftw；见第30.4节。

FFT 库可能使用填充，所以向量应用 `MatCreateVecsFFTW` 创建，而不是独立的 `VecSetSizes`。

fftw 库不缩放输出向量，所以正向再反向会得到大出向量大小倍数的结果。

```c
// fftsine.c
PetscCall( VecView(signal,PETSC_VIEWER_STDOUT_WORLD) );
PetscCall( MatMult(transform,signal,frequencies) );
PetscCall( VecScale(frequencies,1./Nglobal) );
PetscCall( VecView(frequencies,PETSC_VIEWER_STDOUT_WORLD) );
```

一个完整余弦波：

```text
1.
0.809017 + 0.587785 i
0.309017 + 0.951057 i
-0.309017 + 0.951057 i
-0.809017 + 0.587785 i
-1. + 1.22465e-16 i
-0.809017 - 0.587785 i
-0.309017 - 0.951057 i
0.309017 - 0.951057 i
0.809017 - 0.587785 i
```

频率 $n=1$ 振幅 $equiv 1$：

```text
-2.22045e-17 + 2.33487e-17 i
1. - 9.23587e-17 i
2.85226e-17 + 1.56772e-17 i
-4.44089e-17 + 1.75641e-17 i
-3.35828e-19 + 3.26458e-18 i
0. - 1.22465e-17 i
-1.33873e-17 + 3.26458e-18 i
-4.44089e-17 + 7.59366e-18 i
7.40494e-18 + 1.56772e-17 i
0. + 1.8215e-17 i
```

奇怪的是，反向过程不需要缩放：

```c
Vec confirm;
PetscCall( VecDuplicate(signal,&confirm) );
PetscCall( MatMultTranspose(transform,frequencies,confirm) );
PetscCall( VecAXPY(confirm,-1,signal) );
PetscReal nrm;
PetscCall( VecNorm(confirm,NORM_2,&nrm) );
PetscPrintf(MPI_COMM_WORLD,"FFT accuracy %e\n",nrm);
PetscCall( VecDestroy(&confirm) );
```

== 索引集与向量散射

在 PETSc 原本针对的 PDE 类应用中，向量数据只能是实数或复数：没有整数向量。另一方面，整数用于向量索引，例如把边界元素收集到晕轮区域，或做 FFT 操作的数据转置。

为支持这一点，PETSc 有以下对象类型：

- `IS` 对象描述一组整数索引；
- `VecScatter` 对象描述输入向量中一组索引与输出向量中一组索引之间的对应。

=== IS：索引集

`IS` 对象包含一组 `PetscInt` 值。可以用以下创建：

- `ISCreate` 创建空集；
- `ISCreateStride` 创建带步长的集合；
- `ISCreateBlock` 创建连续块的集合，放在显式给出的起始索引列表处；
- `ISCreateGeneral` 创建显式给出的索引列表。

例如，在两个进程上描述奇偶索引：

```c
// oddeven.c
IS oddeven;
if (procid==0) {
  PetscCall( ISCreateStride(comm,Nglobal/2,0,2,&oddeven) );
} else {
  PetscCall( ISCreateStride(comm,Nglobal/2,1,2,&oddeven) );
}
```

之后有各种索引集查询和设置操作。可以用 `ISGetIndices` 和 `ISRestoreIndices` 读出索引。

=== VecScatter：全对全操作

`VecScatter` 对象是全对全操作的推广。但与用局部缓冲区表述一切的 MPI `MPI_Alltoall` 不同，`VecScatter` 更隐式，只描述输入输出向量中的索引。

`VecScatterCreate` 调用的参数：

- 输入向量。使用其并行布局；任何被散射的向量应有相同布局。
- 描述散射哪些索引的 `IS` 对象；如果重排整个向量，可以传 `PETSC_NULLPTR`（Fortran：`PETSC_NULL_IS`）。
- 输出向量。使用其并行布局；任何散射目标向量应有相同布局。
- 描述散射到哪些索引的 `IS` 对象；如果整个向量是目标，可以传 `PETSC_NULLPTR`。

简单例子：上面定义的奇偶集合可把偶数索引分量移到进程零，奇数索引分量移到进程一：

```c
VecScatter separate;
PetscCall( VecScatterCreate
  (in,oddeven,out,NULL,&separate) );
PetscCall( VecScatterBegin
  (separate,in,out,INSERT_VALUES,SCATTER_FORWARD) );
PetscCall( VecScatterEnd
  (separate,in,out,INSERT_VALUES,SCATTER_FORWARD) );
```

注意索引集应用于输入向量，因为它描述要移动的分量。输出向量用 `PETSC_NULLPTR`，因为这些分量按顺序放置。

#exercise-box("31.3", [
修改这个例子，使分量仍按奇偶分开，但现在在每个进程上按降序放置。
])
#exercise-box("31.4", [
能否扩展例子，使进程 $p$ 接收所有是 $p$ 的倍数的索引？如果 `Nglobal` 不是 `nprocs` 的倍数，解是否正确？
])

==== 更多 VecScatter 模式

还有额外复杂性：`VecScatter` 可以有顺序和并行的输入或输出向量。散射到进程零也是常见选项。

== AO：应用排序

PETSc 决定按连续块行划分矩阵可能是一种限制，因为应用可能有不同的自然排序。对此 `AO` 类型可以在两种方案间转换。

== 划分

默认情况下，PETSc 基于连续变量块划分矩阵和向量。规则情况下这是不错策略。但对某些矩阵，排列和重新划分可能有利。例如可以看邻接图，最小化边割数或边权和。

此功能并非内置于 PETSc，但可由*图划分包*（如 ParMetis 或 Zoltan）提供。基本对象是 `MatPartitioning`，其例程：

- 创建销毁：`MatPartitioningCreate`、`MatPartitioningDestroy`；
- 设置类型 `MatPartitioningSetType` 为显式划分器，或当前矩阵的对偶/细化生成物；
- 用 `MatPartitioningApply` 应用，得到分布式 `IS` 对象，之后可用于 `MatCreateSubMatrix` 重新划分。

示例：

```c
MatPartitioning part;
MatPartitioningCreate(comm,&part);
MatPartitioningSetType(part,MATPARTITIONINGPARMETIS);
MatPartitioningApply(part,&is);
/* get new global number of each old global number */
ISPartitioningToNumbering(is,&isn);
ISBuildTwoSided(is,PETSC_NULLPTR,&isrows);
MatCreateSubMatrix(A,isrows,isrows,MAT_INITIAL_MATRIX,&perA);
```

其他场景：

```c
MatPartitioningSetAdjacency(part,A);
MatPartitioningSetType(part,MATPARTITIONINGHIERARCH);
MatPartitioningHierarchicalSetNcoarseparts(part,2);
MatPartitioningHierarchicalSetNfineparts(part,2);
```
