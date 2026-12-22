#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(34, "PETSc 求解器", "PETSc solvers")

PETSc 中最重要的活动大概是求解线性系统。这通过求解器对象完成：`KSP` 类的对象（Krylov SPace solver）。求解例程 `KSPSolve` 接收矩阵和右端项并给出解；但调用前需要一些设置。

求解线性系统有两种很不同的方式：直接法（本质上是高斯消元的变体）；或迭代法（对解做逐次近似）。PETSc 中只有迭代法，后面会展示如何用直接法。PETSc 默认线性系统求解器完全并行，可用于许多线性系统，但有很多设置和定制可针对特定问题调整求解器。

== KSP：线性系统求解器

=== 数学背景

许多科学应用最终归结为求解线性方程组：

$A x = b$。

教科书基本解法是通过 LU 分解，即高斯消元：

$L U <- A$，$L z = b$，$U x = z$。

PETSc 支持这种解法，但其基本设计面向所谓迭代求解方法。它们不直接计算系统的解，而是计算一系列近似值，希望收敛到真解：

while 未收敛：$x_(i+1) <- f(x_i)$。

迭代方法有趣之处在于迭代步只涉及矩阵向量乘积：

while 未收敛：$r_i = A x_i - b$；$x_(i+1) <- f(r_i)$。

该残差对判断何时停止迭代也很关键：因为我们（显然）无法测量到真解的距离，所以用残差大小作为代理度量。

还要知道的是，迭代方法有预条件器。数学上等价于把线性系统变换为：

$M A x = M b$

所以理论上可以对变换后的矩阵和右端项迭代。但实践中每次迭代都应用预条件器：

while 未收敛：$r_i = A x_i - b$；$z_i = M^(-1) r_i$；$x_(i+1) <- f(z_i)$。

在这个示意中未指定 $f()$ 更新函数的性质。这里有很多可能；主要选择是迭代方法类型，如共轭梯度、广义最小残差或稳定双共轭梯度。（直接求解器见第34.2节。）

量化收敛速度问题很困难；见相应小节。

=== 求解器对象

首先创建 KSP 对象，包含系数矩阵、所需精度等各种参数，以及方法特定参数：`KSPCreate`。

之后基本场景是：

```c
Vec rhs,sol;
KSP solver;
KSPCreate(comm,&solver);
KSPSetOperators(solver,A,A);
KSPSetFromOptions(solver);
KSPSolve(solver,rhs,sol);
KSPDestroy(&solver);
```

使用各种默认设置。向量和矩阵必须一致划分。`KSPSetOperators` 调用接收两个算子：一个是实际系数矩阵，第二个是预条件器所依据的矩阵。某些情况下在这里指定不同矩阵有意义。（可以用 `KSPGetOperators` 取回算子。）调用 `KSPSetFromOptions` 可以覆盖下面讨论的几乎所有设置。

KSP 对象有许多控制选项，所以调用 `KSPView`（或命令行选项 `ksp_view`）获取所有设置列表很方便。

=== 容差

由于既不保证解也不保证求解速度，迭代求解器受一些容差控制：

- 相对容差：残差已充分减小时；
- 绝对容差：残差客观上很小时；
- 发散容差：残差增长过多时停止迭代；
- 迭代次数上界，不管进程可能仍在取得进展。

这些容差用 `KSPSetTolerances` 设置，或选项 `ksp_atol`、`ksp_rtol`、`ksp_divtol`、`ksp_max_it`。指定 `PETSC_DEFAULT` 保持值不变。

下一节看如何确定哪个容差导致求解器停止。

=== 求解器为什么停止？成功了吗？

`KSPSolve` 返回时不保证系统成功求解。因此需要调用 `KSPGetConvergedReason` 获得 `KSPConvergedReason` 参数，指示求解器停止时处于什么状态：

- 迭代可能成功收敛；对应 `reason>0`；
- 迭代可能发散或失败：`reason<0`；
- 或迭代可能在达到最大迭代次数时停止，同时仍在取得进展：`reason=0`。

更多细节：`KSPConvergedReasonView`（3.14 之前：`KSPReasonView`）可打印可读原因；例如：

```c
KSPConvergedReasonView(solver,PETSC_VIEWER_STDOUT_WORLD);
// before 3.14:
KSPReasonView(solver,PETSC_VIEWER_STDOUT_WORLD);
```

（也可通过命令行选项 `ksp_converged_reason` 激活。）

成功收敛时，可用 `KSPGetIterationNumber` 报告迭代次数。

下面片段分析已停止迭代的 `KSP` 对象状态：

```c
// shellvector.c
PetscInt its; KSPConvergedReason reason;
Vec Res; PetscReal norm;
ierr = KSPGetConvergedReason(Solve,&reason);
ierr = KSPConvergedReasonView(Solve,PETSC_VIEWER_STDOUT_WORLD);
if (reason<0) {
  PetscPrintf(comm,"Failure to converge: reason=%d\n",reason);
} else {
  ierr = KSPGetIterationNumber(Solve,&its);
  PetscPrintf(comm,"Number of iterations: %d\n",its);
}
```

=== 迭代器选择

有许多迭代方法，完全指定它们可能需要几次函数调用。基本例程是 `KSPSetType`，或使用选项 `ksp_type`。

一些值（完整列表在 `petscksp.h`）：

- `KSPCG`：只用于对称正定系统。工作量和存储成本与迭代次数无关。有数学上等价的变体如 `KSPPIPECG`，但大规模时性能可能更高。
- `KSPGMRES`：一种最小化方法，适用于非对称和不定系统。但为满足理论性质，需要存储完整残差历史以正交化每个计算残差，意味着存储随迭代次数线性增长、工作量二次增长。因此 GMRES 总用截断变体，定期重新开始正交化。重启长度用 `KSPGMRESSetRestart` 或 `ksp_gmres_restart` 设置。
- `KSPBCGS`：一种准最小化方法；比 GMRES 使用更少内存。

取决于迭代方法，可能有若干例程调校其工作。特别是仍在试验选择哪种方法时，通过命令行选项指定这些选择可能比显式编码调用更方便。此时一次 `KSPSetFromOptions` 调用足以纳入这些选项。

=== 多右端项

对多右端项，使用 `KSPMatSolve`。

=== 预条件器

迭代求解器另一部分是预条件器。数学背景见第34.1.1节。预条件器使系数矩阵条件数更好，从而提高收敛速度；甚至没有合适预条件器时求解器可能完全不收敛。

==== 背景

预条件器 $M$ 满足 $M approx A$ 的数学要求有两种形式：

+ 构造 $A^(-1)$ 的显式近似；称为稀疏近似逆。
+ 构造算子 $M$（常以分解或其他隐式形式），使 $M approx A$，且求解 $M x = y$ 相对较快。

决定预条件器时需要权衡以下因素：

+ 构造预条件器的成本？不应超过迭代方法求解时间的收益。
+ 每次迭代应用预条件器的成本？若预条件器减少一定迭代次数但使每次迭代成本增加更多，显然没意义。
+ 许多预条件器有参数设置使这些考虑更复杂：低参数值可能给出应用便宜但收敛改善不大的预条件器，而大参数值使应用更贵但减少迭代次数。

==== 用法

与大多数其他 PETSc 对象类型不同，`PC` 对象通常不显式创建。它作为 `KSP` 对象的一部分创建并可从中取回。

```c
PC prec;
KSPGetPC(solver,&prec);
PCSetType(prec,PCILU);
```

除了设置预条件器类型，还有各种类型特定例程设置参数。有些相当繁琐，通过命令行选项设置更方便。

==== 类型

可用预条件器类型：

#table(columns: 3, [方法], [PCType], [选项名], [Jacobi], [PCJACOBI], [jacobi], [Block Jacobi], [PCBJACOBI], [bjacobi], [SOR（及 SSOR）], [PCSOR], [sor], [带 Eisenstat 技巧的 SOR], [PCEISENSTAT], [eisenstat], [不完全 Cholesky], [PCICC], [icc], [不完全 LU], [PCILU], [ilu], [加性 Schwarz], [PCASM], [asm], [广义加性 Schwarz], [PCGASM], [gasm], [代数多重网格], [PCGAMG], [gamg], [约束平衡域分解线性求解器], [PCBDDC], [bddc], [使用迭代方法], [PCKSP], [ksp], [预条件器组合], [PCCOMPOSITE], [composite], [LU], [PCLU], [lu], [Cholesky], [PCCHOLESKY], [cholesky], [无预条件], [PCNONE], [none], [用户定义 PC 的 shell], [PCSHELL], [shell])

Hypre 包（配置时需要安装）本身包含若干预条件器。代码中可把预条件器设为 `PCHYPRE`，并用 `PCHYPRESetType` 设为 euclid、pilut、parasails、boomeramg、ams、ads 之一。但这些预条件器自身有选项，通常更方便用命令行：

```text
-pc_type hypre -pc_hypre_type xxxx
```

*稀疏近似逆*：稀疏矩阵（至少来自 PDE 的矩阵）的逆通常是稠密的。因此目标是构造稀疏近似逆。

PETSc 提供两种此类预条件器，都需要外部包：

- `PCSPAI`：只能用于单进程运行，或作为块预条件器中的局部求解器。
- `PCHYPRE` 包中的并行变体 parasails：
```text
-pc_type hypre -pc_hypre_type parasails
```

*不完全分解*：来自 PDE 问题的矩阵 $L U$ 分解有若干实际问题：比系数矩阵占用（相当）更多存储，应用时间也相应更多。例如 N 个变量的三维 PDE，系数矩阵可占 $7N$ 空间，而 LU 分解占用 $O(N^(5/3))$。因此不完全 LU 分解常受欢迎。

- PETSc 自身有 `PCILU` 类型，但只能顺序使用。这听起来像限制，但并行时仍可作为块方法的子域求解器。
- Hypre 中的 pilut 是并行 ILU。

ILU 类型有很多选项，如 `PCFactorSetLevels`（选项 `pc_factor_levels`），设置允许的填充层数。

*块方法*：某些预条件器似乎本质上是顺序的。例如 ILU 解在变量间是顺序的，只有适中并行性且难以利用。

退一步看，并行预条件器的问题之一在于矩阵中的跨进程连接。若没有这些连接，可在每个进程上独立求解线性系统。既然预条件器本来就是近似解，忽略这些连接只引入额外近似程度。

有两种基于此概念的预条件器：

- `PCBJACOBI`：块 Jacobi。每个进程局部求解由耦合本地变量的矩阵系数组成的系统。实际上每个进程在子域上求解独立系统。下一个问题是子域上用什么求解器；这里可以用任何预条件器，特别是只在顺序版本中存在的那种。代码中指定这些很繁琐，通常通过命令行更方便：
```text
-pc_type jacobi -sub_ksp_type preonly \
    -sub_pc_type ilu -sub_pc_factor_levels 1
```
（注意这里也谈到 `sub_ksp`：子域求解器实际上是 `KSP` 对象。把类型设为 `preonly` 表示求解器只应用其预条件器。）
块 Jacobi 预条件器渐近上只能把系统求解加速到与子域数相关的因子，但实践中可能很有价值。
- `PCASM`：加性 Schwarz 方法。每个进程基于局部变量及与邻近进程的一（或几）层连接，局部求解稍大的系统。实际上进程在重叠子域上求解系统。该预条件器可渐近把迭代次数降到 $O(1)$，但要求子域精确求解，实践中可能并非如此。

#figbox("34.1", image("../figures/img/bjacobi.png", width: 80%), [块 Jacobi 与加性 Schwarz 预条件器示意：左为域和子域，右为对应子矩阵])

图34.1从矩阵和子域两方面说明这些预条件器。

*多重网格预条件器*：

- PETSc 内置 AMG 类型：`PCGAMG`；
- 外部包 Hypre 和 ML 有 AMG 方法；
- 有通用 MG 类型：`PCMG`。

*场分裂预条件器*：背景见第31.4.8节。

#exercise-box("34.1", [
示例代码 `ksp.c` 在单位正方形上生成五点矩阵，可能非对称。任务是用该系数矩阵探索不同求解器在线性系统上的收敛行为。

示例代码接收两个命令行参数：
- `-n 123` 设置域大小，矩阵大小为其平方；
- `-unsymmetry .5` 给矩阵引入斜对称分量。

研究：
- 某些迭代方法（如 CG）只在对称（正定）矩阵上有数学定义。迭代方法实际对非对称有多容忍？
- 迭代次数有时可证明依赖矩阵条件数，而条件数又关联矩阵大小。能找出矩阵大小与迭代次数的关系吗？
- 更复杂迭代方法（如增加 GMRES 重启长度）或更复杂预条件器（如在 ILU 预条件器中使用更多填充层）可能导致更少迭代。（实际如此吗？）但不一定给出更快求解时间，因为每次迭代更昂贵。
背景见第34.1.1节及各具体小节。
])

*Shell 预条件器*：在迭代方法中，系数矩阵可以按算子形式给出为 shell 矩阵（第31.4.7节）。类似地，预条件器矩阵可以通过指定类型 `PCSHELL` 按算子形式给出。

需要通过 `PCShellSetApply` 指定应用例程：

```c
PCShellSetApply(PC pc,PetscErrorCode (*apply)(PC,Vec,Vec));
```

且可能通过 `PCShellSetContext` 指定上下文指针：

```c
PCShellSetContext(PC pc,void *ctx);
```

应用函数随后用 `PCShellGetContext` 取回上下文：

```c
PCShellGetContext(PC pc,void **ctx);
```

如果 shell 预条件器需要设置，可用 `PCShellSetSetUp` 指定例程：

```c
PCShellSetSetUp(PC pc,PetscErrorCode (*setup)(PC));
```

*组合预条件器*：可以用 `PCCOMPOSITE` 组合预条件器：

```c
PCSetType(pc,PCCOMPOSITE);
PCCompositeAddPC(pc,type1);
PCCompositeAddPC(pc,type2);
```

默认预条件器相加应用；乘性应用：

```c
PCCompositeSetType(PC pc,PCCompositeType PC_COMPOSITE_MULTIPLICATIVE);
```

=== 定制：监控与收敛测试

PETSc 求解器可以调用用户函数做各种回调。

==== 收敛测试

例如，可以用 `KSPSetConvergenceTest` 设置自己的收敛测试：

```c
KSPSetConvergenceTest
   (KSP ksp,
    PetscErrorCode (*test)(
        KSP ksp,PetscInt it,PetscReal rnorm,
        KSPConvergedReason *reason,void *ctx),
    void *ctx,PetscErrorCode (*destroy)(void *ctx));
```

该例程接受：

- 自定义停止测试函数；
- 向测试器传信息的 `context` void 指针；
- 可选的上下文信息自定义析构器。

默认 PETSc 行为如同以 `KSPConvergedDefault` 为参数调用了该函数。

==== 收敛监控

还有每次迭代监控的回调，可用 `KSPMonitorSet` 设置：

```c
KSPMonitorSet
   (KSP ksp,
    PetscErrorCode (*mon)(
        KSP ksp,PetscInt it,PetscReal rnorm,void *ctx),
    void *ctx,PetscErrorCode (*mondestroy)(void**));
```

默认不设监控器，迭代过程无输出。选项 `ksp_monitor` 激活打印残差范数。这对应设置 `KSPMonitorDefault` 为监控器。

这实际输出残差的“预条件范数”，不是 L2 范数，而是 $sqrt(r^t M^(-1) r)$，是迭代过程中计算的量。指定 `KSPMonitorTrueResidualNorm`（对应选项 `ksp_monitor_true_residual`）为监控器打印实际范数 $sqrt(r^t r)$。但计算它需要额外计算，因为通常不计算该量。

==== 辅助例程

`KSPGetSolution`、`KSPGetRhs`、`KSPBuildSolution`、`KSPBuildResidual`。

```c
KSPGetSolution(KSP ksp,Vec *x);
KSPGetRhs(KSP ksp,Vec *rhs);
KSPBuildSolution(KSP ksp,Vec w,Vec *v);
KSPBuildResidual(KSP ksp,Vec t,Vec w,Vec *v);
```

== 直接求解器

PETSc 对直接求解器（即 LU 分解变体）有一些支持。顺序语境中，`PCLU` 预条件器可用于此：直接求解器等价于在一次预条件器应用后停止的迭代方法。可以通过指定 KSP 类型 `KSPPREONLY` 强制。

分布式直接求解器更复杂。PETSc 基本代码未实现，但配置 PETSc 加上 scalapack 库后可用。

需要指定哪个包提供 LU 分解：

```c
PCFactorSetMatSolverType(pc, MatSolverType solver )
```

其中 solver 变量是 `MatSolverType` 类型，源码中可指定为 `MATSOLVERMUMPS` 等：

```c
// direct.c
PetscCall( KSPCreate(comm,&Solver) );
PetscCall( KSPSetOperators(Solver,A,A) );
PetscCall( KSPSetType(Solver,KSPPREONLY) );
{
  PC Prec;
  PetscCall( KSPGetPC(Solver,&Prec) );
  PetscCall( PCSetType(Prec,PCLU) );
  PetscCall( PCFactorSetMatSolverType(Prec,MATSOLVERMUMPS) );
}
```

命令行中指定：

```text
yourprog -ksp_type preonly -pc_type lu -pc_factor_mat_solver_type mumps
```

选择有 mumps、superlu、umfpack 等。注意这些包是否可用取决于 PETSc 在你的系统上的安装方式。

== 通过命令行选项控制

从上面你可能觉得设置 PETSc 线性系统和求解器需要大量调用。如果想试验不同求解器，难道要编辑大量代码？幸运的是有更简单方式。如果用 `solver` 为参数调用 `KSPSetFromOptions`，PETSc 会查看命令行选项并在定义求解器时考虑它们。因此可以省略源码中的选项设置，或以此快速试验不同可能。示例：

```text
myprogram -ksp_max_it 200 \
    -ksp_type gmres -ksp_type_gmres_restart 20  \
    -pc_type ilu -pc_type_ilu_levels 3
```
