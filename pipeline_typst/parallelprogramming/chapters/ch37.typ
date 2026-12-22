#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(37, "PETSc 工具", "PETSc tools")

== 错误检查与调试

=== 调试模式

安装时（见第30.3节）有选项开启调试模式。开启调试的安装：

- 对数值或数组索引做更多运行时检查；
- 插入 `CHKMEMQ` 宏时做内存分析（第37.1.3节）；
- 把宏 `PETSC_USE_DEBUG` 设为 1。

=== 错误码

PETSc 做大量运行时错误检查。有些是内部一致性检查，也能检测某些数学错误。为便于错误报告，使用以下方案。

每个 PETSc 调用返回错误码；成功通常为零，各种情况非零。应把每个函数调用包在 `PetscCall` 宏中：

```c
PetscCall( SomePetscRoutine( arguments ) );
```

（许多代码中会看到宏 `CHKERRQ`，那是 3.18 之前的机制；见第37.1.2.2节。）该宏检测任何错误码、报告并退出当前例程。

为获得好的回溯，用 `PetscFunctionBeginUser` 和 `PetscFunctionReturn` 包围子程序的可执行部分，后者以返回值为参数。（例程 `PetscFunctionBegin` 作用相同，但只应用于 PETSc 库例程。）

==== 抛错

可以用可变参数函数 `SETERRQ` 实现自己的错误返回。例如写一个设置错误的例程：

```c
// backtrace.c
PetscErrorCode this_function_bombs() {
  PetscFunctionBegin;
  SETERRQ(PETSC_COMM_SELF,1,"We cannot go on like this");
  PetscFunctionReturn(PETSC_SUCCESS);
}
```

在进程零上运行得到输出：

```text
[0]PETSC ERROR: We cannot go on like this
[0]PETSC ERROR: See https://www.mcs.anl.gov/petsc/documentation/faq.html for trouble shooting.
[0]PETSC ERROR: Petsc Release Version 3.12.2, Nov, 22, 2019
[0]PETSC ERROR: backtrace on a [computer name]
[0]PETSC ERROR: Configure options [all options]
[0]PETSC ERROR: #1 this_function_bombs() line 20 in backtrace.c
[0]PETSC ERROR: #2 main() line 30 in backtrace.c
```

#notebox("Fortran", [错误回溯], [
Fortran 中回溯不那么优雅。
```fortran
!! backtrace.F90
  Subroutine this_function_bombs(ierr)
    implicit none
    integer,intent(out) :: ierr

    SETERRQ(PETSC_COMM_SELF,1,"We cannot go on like this")
    ierr = -1

  end Subroutine this_function_bombs
```
```text
[0]PETSC ERROR: ----- Error Message ------------------------------
[0]PETSC ERROR: We cannot go on like this
[....]
[0]PETSC ERROR: #1 User provided function() line 0 in User file
```
])

#remark-box([
本例中使用 `PETSC_COMM_SELF` 表示错误在单个进程上产生；只有相同错误会在各处被检测到时才用 `PETSC_COMM_WORLD`。
])

#exercise-box("37.1", [
查找 `SETERRQ` 的定义。写一个计算平方根的例程，按如下方式使用：
```c
  x = 1.5; ierr = square_root(x,&rootx); CHKERRQ(ierr);
  PetscPrintf(PETSC_COMM_WORLD,"Root of %f is %f\n",x,rootx);
  x = -2.6; ierr = square_root(x,&rootx); CHKERRQ(ierr);
  PetscPrintf(PETSC_COMM_WORLD,"Root of %f is %f\n",x,rootx);
```
应输出：
```text
Root of 1.500000 is 1.224745
[0]PETSC ERROR: ----- Error Message ----------------------------------------------
[0]PETSC ERROR: Cannot compute the root of -2.600000
[...]
[0]PETSC ERROR: #1 square_root() line 23 in root.c
[0]PETSC ERROR: #2 main() line 39 in root.c
```
])

==== 遗留错误检查

3.18 之前的 PETSc 版本中错误处理略有不同。

+ 每个 PETSc 例程都是返回 `PetscErrorCode` 类型参数的函数。
+ 对错误码调用 `CHKERRQ` 宏会打印错误并终止当前例程。递归地给出错误发生位置的回溯：
```c
PetscErrorCode ierr;
ierr = AnyPetscRoutine( arguments ); CHKERRQ(ierr);
```
+ 其他错误检查宏有 `CHKERRABORT`（立即中止）和 `CHKERRMPI`。

#notebox("Fortran", [错误码处理], [
主程序中使用 `CHKERRA` 和 `SETERRA`。注意这些错误“命令”是宏，展开后可能干扰 Fortran 行长度，所以只应在 `.F90` 文件中使用。
])
#notebox("C++", [异常处理], [宏 `CHCKERCXX` 处理异常。])

=== 内存损坏

PETSc 有自己的内存管理（第37.5节），便于查找内存损坏错误。宏 `CHKMEMQ`（void 函数中为 `CHKMEMA`）检查 PETSc 分配的所有内存（内部或通过分配例程）是否损坏。在代码中散布该宏可在内存问题导致段错误前检测它们。

只有提供命令行参数 `-malloc_debug`（调试模式下 `-malloc_test`）时才进行此测试，因此生产运行无开销。

==== Valgrind

Valgrind 输出相当啰嗦。限制在 valgrind 下运行的进程数：

```text
mpiexec -n 3 valgrind --track-origins=yes ./app -args : -n 5 ./app -args
```

== 程序输出

PETSc 有多种导出或可视化程序数据的机制。这里考虑几种可能。

=== 屏幕 I/O

并行打印屏幕输出很棘手。两个进程大致同时执行打印语句时，无法保证屏幕上出现顺序。（即使尝试让它们一个接一个打印，也可能得不到正确顺序。）此外，两个进程的多行打印动作可能交错出现在屏幕上。

==== printf 替代

PETSc 有两个例程解决此问题。首先，打印信息在所有进程上通常相同，所以只需一个进程（如进程 0）打印就够了。用 `PetscPrintf` 完成。

如果所有进程都需要打印，可以用 `PetscSynchronizedPrintf` 强制输出按进程顺序出现。

为确保输出从所有系统缓冲区正确刷新，用 `PetscSynchronizedFlush`；普通屏幕输出时文件用 `stdout`。

#notebox("Fortran", [打印字符串构造], [
Fortran 没有 C 的可变参数机制，所以只能在用 `Write` 语句构造的缓冲区上使用 `PetscPrintf`：
```fortran
Character*80 :: message
write(message,10) xnorm,ynorm
10 format("Norm x: ",f6.3,", y: ",f6.3,"\n")
call PetscPrintf(comm,message,ierr)
```
])
#notebox("Fortran", [打印与换行], [
Fortran 调用只是 C 例程的包装，所以可以在传给 `PetscPrintf` 的 Fortran 字符串参数中使用 `\n` 换行。要刷新的文件通常是 `PETSC_STDOUT`。
])
#notebox("Python", [打印], [
由于打印例程使用 Python `print` 调用，自动包含结尾换行，不必像 C 调用那样指定。
])

==== scanf 替代

在 PETSc 中使用 `scanf` 很棘手，因为整数和实数的尺寸取决于安装。改用 `PetscViewerRead`，它按 `PetscDataType` 操作。

=== Viewer

为导出 PETSc 矩阵或向量数据结构，有 `PetscViewer` 对象类型。这是相当通用的查看概念：包括屏幕 ASCII 输出、文件二进制转储，或与运行中的 Matlab 进程通信。`MatView` 或 `KSPView` 等调用接受 `PetscViewer` 参数。

在有意义的情况下也有相反“加载”操作。向量见第31.3.5节。

一些 viewer 是预定义的，如 `PETSC_VIEWER_STDOUT_WORLD` 用于 ASCII 输出到标准输出。（C 中指定零或 `NULL` 也使用该默认 viewer；Fortran 用 `PETSC_NULL_VIEWER`。）

==== Viewer 类型

要转储到文件等，需要先用 `PetscViewerCreate` 创建 viewer，并用 `PetscViewerSetType` 设置类型。

```c
PetscViewerCreate(comm,&viewer);
PetscViewerSetType(viewer,PETSCVIEWERBINARY);
```

常用类型包括 `PETSCVIEWERASCII`、`PETSCVIEWERBINARY`、`PETSCVIEWERSTRING`、`PETSCVIEWERDRAW`、`PETSCVIEWERSOCKET`、`PETSCVIEWERHDF5`、`PETSCVIEWERVTK`；完整列表见 `include/petscviewer.h`。

==== Viewer 格式

viewer 可用 `PetscViewerPushFormat` 进一步指定格式：

```c
PetscViewerPushFormat
   (PETSC_VIEWER_STDOUT_WORLD,
    PETSC_VIEWER_ASCII_INFO_DETAIL);
```

之后用对应的 `PetscViewerPopFormat`。

#notebox("Python", [HDF5 文件生成], [
```python
## hdf5.py
file_name = "hdf5.dat"
viewer = PETSc.Viewer().createHDF5(file_name, 'w', comm)
x.view(viewer)
viewer = PETSc.Viewer().createHDF5(file_name, 'r', comm)
x.load(viewer)
```
])

==== Viewer 命令行选项

Petsc 对象 viewer 可由 `MatView` 等调用激活，但通过命令行选项如 `mat_view`、`vec_view`、`ksp_view` 通常更方便。默认以 `ascii` 形式输出到 `stdout`，但可用进一步选项值控制：

```text
program -mat_view binary:matrix.dat
```

其中 `binary` 强制二进制转储（默认 `ascii`）并显式给出文件名。

二进制转储可能并非所有数据类型都支持，特别是 `DM`。此时：

```text
program -dm_view draw \
    -draw_pause 20
```

会弹出 X11 窗口，持续指定 `pause` 时间。

如果需要在特定位置触发 viewer，可用 `VecViewFromOptions` 等调用。这些例程都有类似调用序列：

```c
#include "petscsys.h"
PetscErrorCode  PetscObjectViewFromOptions(PetscObject obj,PetscObject bobj,const char optionname[])
PetscErrorCode  VecViewFromOptions(Vec A,PetscObject obj,const char name[])
```

还有 `AOViewFromOptions`、`DMViewFromOptions`、`ISViewFromOptions`、`KSPViewFromOptions`、`MatViewFromOptions`、`PCViewFromOptions`、`SNESViewFromOptions`、`TSViewFromOptions`、`VecViewFromOptions`、`VecScatterViewFromOptions` 等。

==== 命名对象

查看的有用设施是给对象命名：查看对象时会显示该名字。

```c
Vec i_local;
ierr = VecCreate(comm,&i_local); CHKERRQ(ierr);
ierr = PetscObjectSetName((PetscObject)i_local,"space local"); CHKERRQ(ierr);
```

得到：

```text
Vec Object: space local 4 MPI processes
  type: mpi
Process [0]
[ ... et cetera ... ]
```

== 命令行选项

PETSc 有大量命令行选项，大多数后面讨论。现在只提 `-log_summary`，它打印各例程耗时的剖析。要解析这些选项，必须把 `argc,argv` 传给 `PetscInitialize`。

=== 添加自己的选项

可以在程序添加自定义命令行选项。`PetscOptionsGetInt` 等例程扫描命令行并相应设置参数。例如：

```c
// ksp.c
PetscBool flag;
PetscInt domain_size = 100;
PetscCall( PetscOptionsGetInt(NULL,NULL,"-n",&domain_size,&flag) );
PetscPrintf(comm,"Using domain size %d\n",domain_size);
```

声明选项 `-n` 存在且后跟整数。（第一个参数是选项数据库或 `NULL`；第二个是选项前缀或 `NULL`。）

执行：

```text
mpiexec yourprogram -n 5
```

会：

+ 把 `flag` 设为 true；
+ 把参数 `domain_size` 设为命令行上的值。

省略 `-n` 选项则 `domain_size` 默认值不变。

对标志使用 `PetscOptionsHasName`。

#notebox("Python", [Petsc 选项], [
Python 中不要指定选项名开头的连字符。另外 `getInt` 等函数不返回布尔标志；如果需要测试命令行选项是否存在，用：
```text
hasn = PETSc.Options().hasName("n")
```
])

有一个相关机制使用 `PetscOptionsBegin` / `PetscOptionsEnd`：

```c
// optionsbegin.c
PetscOptionsBegin(comm,NULL,"Parameters",NULL);
PetscCall( PetscOptionsInt("-i","i value",__FILE__,i_value,&i_value,&i_flag) );
PetscCall( PetscOptionsInt("-j","j value",__FILE__,j_value,&j_value,&j_flag) );
PetscOptionsEnd();
if (i_flag)
  PetscPrintf(comm,"Option `-i' was used\n");
if (j_flag)
  PetscPrintf(comm,"Option `-j' was used\n");
```

该方法的卖点是运行：
```text
mpiexec yourprogram -help
```
会把选项作为一块显示。可惜还会和大量其他选项一起显示。

=== 选项前缀

许多情况下代码只有一个 `KSP` 求解器对象，所以指定 `ksp_view` 或 `ksp_monitor` 会显示/追踪它。但可能有多个求解器或嵌套求解器，此时可能不想显示全部。

嵌套求解器例子：块 Jacobi 预条件器，其中块本身用迭代法求解。可以用 `-sub_ksp_monitor` 追踪该求解器。

`sub_` 是选项前缀，可以用 `KSPSetOptionsPrefix` 定义自己的前缀。（其他 PETSc 对象类型有类似例程。）

示例：

```c
KSPCreate(comm,&time_solver);
KSPCreate(comm,&space_solver);
KSPSetOptionsPrefix(time_solver,"time_");
KSPSetOptionsPrefix(space_solver,"space_");
```

然后可用 `-time_ksp_monitor` 等选项。注意前缀没有前导连字符，但有结尾下划线。

类似例程：`MatSetOptionsPrefix`、`PCSetOptionsPrefix`、`PetscObjectSetOptionsPrefix`、`PetscViewerSetOptionsPrefix`、`SNESSetOptionsPrefix`、`TSSetOptionsPrefix`、`VecSetOptionsPrefix` 等。

=== 在哪里指定选项

命令行选项显然可放在命令行上。但还有更多地方。

可以用 `PetscOptionsSetValue` 以编程方式指定：

```c
PetscOptionsSetValue( NULL, // for global options
  "-some_option","value_as_string");
```

选项可以放在用户主目录或当前目录的 `.petscrc` 文件中。

最后可以设置环境变量 `PETSC_OPTIONS`。

`rc` 文件先处理，然后环境变量，然后命令行参数。解析在 `PetscInitialize` 中进行，因此 `PetscOptionsSetValue` 的任何值覆盖这些。

== 计时与剖析

PETSc 有若干计时例程，无需使用 `getrusage` 等系统例程或 `MPI_Wtime` 等 MPI 例程。主（墙钟）计时器是 `PetscTime`。注意返回类型 `PetscLogDouble` 的精度可能与 `PetscReal` 不同。

例程 `PetscGetCPUTime` 用处较小，因为它只测量计算时间，忽略通信等。

=== 记录

Petsc 对自身操作做大量记录。此外可以把自己的例程引入此日志。

显示统计最简单的方式是用选项 `log_view` 运行。它接受可选文件名参数：

```text
mpiexec -n 10 yourprogram -log_view :statistics.txt
```

对应例程是 `PetscLogView`。

== 内存管理

有各种分配内存的方式。

- `PetscMalloc` 类似 `malloc`：
```c
PetscInt *ii;
PetscMalloc( 10*sizeof(PetscInt),&ii );
```
- 例程 `PetscMalloc1` 替你计算 `sizeof`：
```c
PetscInt *ii;
PetscMalloc1( 10,&ii );
```
- 如果要额外把内存清零，用 `PetscCalloc1`：
```c
PetscInt *ii;
PetscCalloc1( 10,&ii );
```

还有 `PetscNew` 和 `PetscFree`。

分配的内存对齐到 `PETSC_MEMALIGN`。

内存分配状态可以用 `PetscMallocDump` 写到文件或标准输出。命令行选项 `-malloc_dump` 在 `PetscFinalize` 时输出所有未释放内存。

=== GPU 分配

CPU 和 GPU 内存不一致，这意味着 `PetscMalloc1` 等例程不能立即用于 GPU 分配。详情见第36.4节。
