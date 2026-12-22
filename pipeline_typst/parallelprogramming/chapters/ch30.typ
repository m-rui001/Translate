#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(30, "PETSc 设计", "PETSc design")

== 什么是 PETSc，为什么使用它？

PETSc 是一个用途广泛的库；目前可以说它主要处理来自离散化 PDE 的线性代数。在单个处理器上，这类计算的基础可以由研究生在一学期数值分析课程中编写；但在大规模时情况复杂得多，库变得不可或缺。

PETSc 的主要理由因此是帮助你在大规模（大问题规模、大量处理器）上实现科学计算。

这里强调两点：

- 稠密矩阵的线性代数相对容易表述。对稀疏矩阵，处理非零模式的物流工作大幅增加。PETSc 替你完成其中大部分。
- 单处理器（即使多核）上的线性代数尚可管理；分布式内存并行难得多，分布式内存稀疏线性代数更难。使用 PETSc 相比从零开发一切会节省大量编程时间。

#remark-box([
PETSc 有数百个例程。本章及接下来几章只触及基本子集。完整 man page 列表见 https://petsc.org/release/docs/manualpages/singleindex.html。每个 man page 都有相关例程链接，通常还有该例程的示例代码。
])

=== PETSc 里有什么？

PETSc 中的例程大致可分为：

- 基本线性代数工具：稠密和稀疏矩阵，顺序和并行，构造与简单操作；
- 线性系统求解器，以及较少的非线性系统求解器；还有时间步进方法；
- 剖析和追踪：成功运行后可给出各例程的计时。失败时有回溯和内存追踪设施。

=== 编程模型

PETSc 基于 MPI，使用 SPMD 编程模型（第2.1节）：所有进程执行同一可执行文件。这里比普通 MPI 代码更有道理，因为大多数 PETSc 对象是在某个通信器（常为 `MPI_COMM_WORLD`）上集合创建的。配合面向对象设计（第30.1.3节），PETSc 程序几乎看起来像顺序程序。

```c
MatMult(A,x,y);      // y <- Ax
VecCopy(y,res);      // r <- y
VecAXPY(res,-1.,b);  // r <- r - b
```

这有时称为顺序语义。

=== 设计哲学

PETSc 采用面向对象设计，尽管用 C 编写。有对象类，例如矩阵的 `Mat`、向量的 `Vec`，还有线性系统求解器的 `KSP`（“Krylov SPace solver”）类，以及用于把矩阵和向量输出到屏幕或文件的 `PetscViewer`。

面向对象设计的一部分是对象多态：把 `Mat` 矩阵创建为稀疏或稠密后，所有方法（如矩阵向量乘 `MatMult`）接受相同参数：矩阵以及输入输出向量。

程序员操作“句柄”的设计还意味着对象内部（元素实际存储）对程序员隐藏。隐藏到甚至填入元素也不直接进行，而通过函数调用：

```c
VecSetValue(i,j,v,mode)
MatSetValue(i,j,v,mode)
MatSetValues(ni,is,nj,js,v,mode)
```

=== 回调与上下文

某些 PETSc 例程接受上下文参数，例如：

```c
#include "petscmat.h"
extern PetscErrorCode mult(Mat, Vec, Vec);
MatCreateShell(comm, m, n, M, N, ctx, &mat);
MatShellSetOperation(mat, MATOP_MULT, (void(*)(void))mult);
MatShellSetContext(mat,ctx);
MatDestroy(mat);
```

一些例程有显式参数销毁上下文：

```c
#include "petscdmshell.h"

PetscErrorCode DMShellSetContext(DM dm, void *ctx);
PetscErrorCode DMShellSetDestroyContext(DM dm, PetscCtxDestroyFn *f);
```

销毁例程的原型 `PetscCtxDestroyFn` 对所有上下文销毁函数相同。它是：

```c
PetscErrorCode ()(void **)
```

=== 语言支持

==== C/C++

PETSc 用 C 实现，因此有自然的 C 接口。没有单独的 C++ 接口。

==== Fortran

存在*Fortran90*接口。*Fortran77*接口只有历史意义。

使用 Fortran 需要同时包含模块和 cpp 头文件：

```text
#include "petsc/finclude/petscXXX.h"
use petscXXX
```

（这里 `XXX` 代表某 PETSc 类型，但包含 `petsc.h` 并使用 `use petsc` 会包含整个库。）

变量可以按其类型（`Vec`、`Mat`、`KSP` 等）声明，但内部它们是 Fortran `Type` 对象，所以也可这样声明。

示例：

```c
#include "petsc/finclude/petscvec.h"
use petscvec
Vec b
type(tVec) x
```

许多查询例程的输出参数在 PETSc 中是可选的。在 C 中可以传通用 `NULL`，Fortran 有类型特定的空值，如标量的 `PETSC_NULL_INTEGER`、`PETSC_NULL_OBJECT`，或数组参数的 `PETSC_NULL_INTEGER_ARRAY`、`PETSC_NULL_SCALAR_ARRAY`、`PETSC_NULL_REAL_ARRAY`。

==== Python

*Python* 接口由 Lisandro Dalcin 编写。可以在安装时加入 PETSc；见第30.3节。

从 3.24 版起，生成的 `lib/petsc/conf/petscvariables` 文件中加入变量 `PETSCPYTHONPATH`，用户可通过 makefile 系统使用。该变量也加入 `PETSc.pc`，因此可以这样访问：

```c
pkg-config --variable=PETSCPYTHONPATH PETSc.pc
```

本书在适当小节用简短注释讨论 Python 接口。

=== 文档

PETSc 附带 PDF 手册和包含每个例程文档的网页。起点是 https://petsc.org/release/documentation/。

还有邮件列表，为问题和错误报告提供出色支持。

#notebox("TACC", [在 TACC 上使用 PETSc], [
对 TACC 资源上使用 PETSc 的具体问题，向 *TACC* 或 XSEDE 门户提交工单。
])

== 运行 PETSc 程序的基础

=== 编译

PETSc 编译需要许多 include 和库路径，可能太多而难以交互指定。最简单方案是创建 makefile 并加载标准变量和编译规则。（可以用 `$PETSC_DIR/share/petsc/Makefile.user` 获取灵感。）

下面假设已设置变量 `PETSC_DIR` 和 `PETSC_ARCH`。它们取决于本地安装；见第30.3节。

最简单设置中，把编译留给 PETSc，make 规则只做链接，C/Fortran 分别用 `CLINKER` 或 `FLINKER`：

```text
include ${PETSC_DIR}/lib/petsc/conf/variables
include ${PETSC_DIR}/lib/petsc/conf/rules
program : program.o
        ${CLINKER} -o $@ $^ ${PETSC_LIB}
```

两行 include 提供编译规则和库变量。

可以使用这些规则：

```text
% : %.F90
        $(LINK.F) -o $@ $^ $(LDLIBS)
%.o: %.F90
        $(COMPILE.F) $(OUTPUT_OPTION) $<
% : %.cxx
        $(LINK.cc) -o $@ $^ $(LDLIBS)
%.o: %.cxx
        $(COMPILE.cc) $(OUTPUT_OPTION) $<

## example link rule:
# app : a.o b.o c.o
#       $(LINK.F) -o $@ $^ $(LDLIBS)
```

（`PETSC_CC_INCLUDES` 变量包含 C 程序编译的所有路径；对应有 Fortran 源码的 `PETSC_FC_INCLUDES`。）

如果不想包含这些配置文件，可以用：

```text
cd $PETSC_DIR
make getincludedirs
make getlinklibs
```

找到 include 选项，并把结果复制到编译脚本。

示例 makefile `$PETSC_DIR/share/petsc/Makefile.user` 可供参考。不带参数调用它会打印相关变量：

```text
[c:246] make -f ! $PETSC_DIR/share/petsc/Makefile.user
CC=/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/bin/mpicc
CXX=/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/bin/mpicxx
FC=/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/bin/mpif90
CFLAGS=-Wall -Wwrite-strings -Wno-strict-aliasing -Wno-unknown-pragmas -fstack-protector -Qunused-arguments -fvisibility=hidden -g3
CXXFLAGS=-Wall -Wwrite-strings -Wno-strict-aliasing -Wno-unknown-pragmas -fstack-protector -fvisibility=hidden -g
FFLAGS=-m64 -g
CPPFLAGS=-I/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/include -I/Users/eijkhout/Installation/petsc/petsc-3.13/include
LDFLAGS=-L/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/lib -Wl,-rpath,/Users/eijkhout/Installation/petsc/petsc-3.13/macx-clang-debug/lib
LDLIBS=-lpetsc -lm
```

#notebox("TACC", [模块], [
在 TACC 集群上，用如下命令加载 PETSc 安装：
```text
module load petsc/3.16
```
用 `module avail petsc` 查看可用配置。基本版本是：
```text
# development
module load petsc/3.11-debug
# production
module load petsc/3.11
```
其他安装有实数与复数、64 位整数与默认 32 位等区别。命令：
```text
module spider petsc
```
告诉你所有可用 PETSc 版本。列出的模块命名如 `petsc/3.11-i64debug`，其中 3.11 是 PETSc 发行版（次补丁不包含；TACC 力求只安装最新补丁，但通常有多个版本），`i64debug` 描述带 64 位整数的调试版安装。
])

=== 运行

PETSc 程序用 MPI 并行，所以像任何 MPI 程序一样启动：

```text
mpiexec -n 5 -machinefile mf \
    your_petsc_program option1 option2 option3
```

#notebox("TACC", [ibrun], [在 TACC 集群上使用 `ibrun`。])

=== 初始化与结束

PETSc 有一个调用同时初始化 PETSc 和 MPI，所以通常用 `PetscInitialize` 替代 `MPI_Init`。与 MPI 不同，不要给 `argc,argv` 传 `NULL`，因为 PETSc 广泛使用命令行选项；见第37.3节。

```c
// init.c
PetscCall( PetscInitialize
  (&argc,&argv,(char*)0,help) );
int flag;
MPI_Initialized(&flag);
if (flag)
  printf("MPI was initialized by PETSc\n");
else
  printf("MPI not yet initialized\n");
```

`PetscInitialize` 还有两个参数：

+ 选项数据库文件名；
+ 帮助字符串，用 `-h` 运行程序时显示。

#notebox("Fortran", [PETSc 初始化], [
Fortran 版本没有命令行选项参数；但可以传选项数据库文件：
```c
PetscInitialize(filename,ierr)
```
如果不指定，传 `PETSC_NULL_CHARACTER`。

传递帮助信息有一个带帮助字符串的变体：
```fortran
!! mainhelp.F90
  Character(len=50) :: help = "This program demonstrates help info"
  help = trim(help) // NEW_LINE('A')
  call PetscInitialize(PETSC_NULL_CHARACTER,help,ierr)
  CHKERRA(ierr)
```
```text
This program demonstrates help info
```
如果主程序是 C，但部分 PETSc 调用在 Fortran 文件中，需要在 `PetscInitialize` 后调用 `PetscInitializeFortran`：
```fortran
!! init.F90
  call PetscInitialize(PETSC_NULL_CHARACTER,ierr)
  CHKERRA(ierr)
  call MPI_Initialized(flag,ierr)
  CHKERRA(ierr)
  if (flag) then
     print *,"MPI was initialized by PETSc"
```
])

#notebox("Python", [初始化与命令行选项], [
如果不需要命令行选项，下面可行：
```text
from petsc4py import PETSc
```
要把命令行参数传给 PETSc：
```text
import sys
from petsc4py import init
init(sys.argv)
from petsc4py import PETSc
```
])

初始化后，可以使用 `MPI_COMM_WORLD` 或 `PETSC_COMM_WORLD`（由 `MPI_Comm_dup` 创建并在 PETSc 内部使用）：

```c
MPI_Comm comm = PETSC_COMM_WORLD;
MPI_Comm_rank(comm,&mytid);
MPI_Comm_size(comm,&ntids);
```

#notebox("Python", [通信器对象], [
```text
comm = PETSc.COMM_WORLD
nprocs = comm.getSize(self)
procno = comm.getRank(self)
```
])

对应替代 `MPI_Finalize` 的调用是 `PetscFinalize`。可以用惯用法优雅地捕获并返回错误码：

```c
return PetscFinalize();
```

放在主程序末尾。

== PETSc 安装

PETSc 有大量安装选项，大致分为：

+ 描述 PETSc 安装环境的选项，如编译器名称或 MPI 库位置；
+ 指定 PETSc 安装类型的选项：实数还是复数、32 还是 64 位整数等；
+ 指定要下载的附加包的选项。

对于已有安装，可以在 `configure.log` / `make.log` 中找到所用选项和其他构建历史：

```text
$PETSC_DIR/$PETSC_ARCH/lib/petsc/conf/configure.log
$PETSC_DIR/$PETSC_ARCH/lib/petsc/conf/make.log
```

=== 版本

截至写作时 PETSc 已到 `3.18.x`。旧版本可能缺少某些例程或有某些 bug。然而旧版本也可能包含后来被移除的例程和关键字。PETSc 版本不向后兼容！

版本存储在宏 `PETSC_VERSION`、`PETSC_VERSION_MAJOR`、`PETSC_VERSION_MINOR`、`PETSC_VERSION_SUBMINOR` 中。

为测试定义了宏 `PETSC_VERSION_EQ/LT/LE/GT/GE`。示例：

```c
// cudainit316.c
#include <petsc.h>
#if PETSC_VERSION_LT(3,17,0)
#else
#error This program uses APIs abandoned in 3.17
#endif
```

=== 调试

对任何选项集，通常做两个安装：一个 `-with-debugging=yes`，一个 `no`。调试与非调试模式区别见第37.1.1节。

=== 环境选项

要添加自己的编译标志，用 `COPTFLAGS`、`CXXOPTFLAGS`、`FOPTFLAGS`、`CUDAOPTFLAGS`。

虽然可以指定 `download_mpich`，但只应在确定机器尚未有 MPI 库时这样做，例如个人笔记本。超级计算机集群很可能有优化过的 MPI 库，让 PETSc 下载自己的库会导致性能下降。

=== 变体

- 标量：选项 `with-scalar-type` 有值 `real`、`complex`；`with-precision` 有值 `single`、`double`、`__float128`、`__fp16`。

== 外部包

PETSc 可以通过 mumps、Hypre、fftw 等外部包扩展功能。可以用两种方式指定：

+ 引用系统上已有的安装：
```text
--with-hdf5-include=${TACC_HDF5_INC}
--with-hf5_lib=${TACC_HDF5_LIB}
```
+ 让 PETSc 自己下载并安装：
```text
--with-parmetis=1 --download-parmetis=1
```

#notebox("Python", [petsc4py 接口], [
Python 接口（第30.1.5.3节）可用选项
```text
--download-petsc4py=<no,yes,filename,url>
```
安装。如果你的 Python 已包含 `mpi4py`，这最简单；见第1.5.4节。
])

#remark-box([
有两个包 PETSc 能下载安装，但你可能想避免：
- `fblaslapack`：通过 Fortran“参考实现”提供 BLAS/LAPACK。如果有优化版本（如 Intel MKL），性能会高得多。
- `mpich`：安装 MPI 实现，笔记本可能需要。但超级计算机集群已有使用高速网络的 MPI 实现。PETSc 下载的版本不使用它。找到并使用已安装软件会大大提高性能。
])

=== Slepc

大多数外部包为 PETSc 较低层增加功能。例如 Hypre 包增加一些预条件器（第34.1.7.3节），而 Mumps（第34.2节）使并行 LU 预条件器成为可能。

另一方面，有包把 PETSc 当作较低层工具。特别是特征值求解器包 Slepc [28] 可通过选项安装：

```text
--download-slepc=<no,yes,filename,url>
       Download and install slepc  current: no
--download-slepc-commit=commitid
       The commit id from a git repository to use for the build of slepc  current: 0
--download-slepc-configure-arguments=string
       Additional configure arguments for the build of SLEPc
```

Slepc 头文件落在与 PETSc 头文件相同目录，因此不需要改编译规则。但需要在链接行添加 `-lslepc`。
