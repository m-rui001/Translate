#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(38, "PETSc 通信器与标量", "PETSc communicators and scalars")

== 通信器

PETSc 有“世界”通信器，默认等于 `MPI_COMM_WORLD`。如果想让 PETSc 在进程子集上运行，可以在 `MPI_Init` 和 `PetscInitialize` 调用之间把子通信器赋给变量 `PETSC_COMM_WORLD`。Petsc 通信器类型为 `PetscComm`。

== 标量

`PetscInt`、`PetscReal`、`PetscComplex` 的定义取决于 PETSc 如何安装。这使与其他库（如 MPI）的互操作有点棘手。

等价的 `MPI_Datatype` 值有 `PetscMPIInt`、`MPIU_INT`、`MPIU_REAL`、`MPIU_SCALAR`、`MPIU_COMPLEX`。

类似地，对 BLAS 库有 `PetscBLASInt`。

不需要实数类型，因为它们是按引用传递的。
