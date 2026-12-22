#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(36, "PETSc GPU", "PETSc GPU")

== 带 GPU 的安装

PETSc 可以用选项配置：

```text
--with-cuda   --with-cudac=nvcc?
```

可以用下面测试 CUDA 是否存在：

```c
// cudainstalled.c
#ifndef PETSC_HAVE_CUDA
#error "CUDA is not installed in this version of PETSC"
#endif
```

一些 GPU 可以通过 GPUDirect RMA 直接连接网络来配合 MPI。如果不能，使用运行时选项：

```text
-use_gpu_aware_mpi 0
```

更方便的是把它加入 `.petscrc` 文件；见第37.3.3节。

== GPU 设置

GPU 需要初始化。可以在创建 GPU 对象时隐式完成，或通过 `PetscDeviceInitialize` 显式完成。（3.17 之前的 PETSc 版本有显式例程 `PetscCUDAInitialize`。）

```c
// cudainit.c
PetscDeviceType cuda = PETSC_DEVICE_CUDA;
ierr = PetscDeviceInitialize(cuda);
PetscBool has_cuda;
has_cuda = PetscDeviceInitialized(cuda);
```

== 分布式对象

矩阵和向量等对象需要用 CUDA 类型显式创建。之后大多数 PETSc 调用与是否有 GPU 无关。

如果需要测试，有 CPP 宏 `PETSC_HAVE_CUDA`。

=== 向量

类似之前创建向量，有特定创建调用 `VecCreateSeqCUDA`、`VecCreateMPICUDAWithArray`，或在 `VecSetType` 中设置类型：

```c
// kspcu.c
#ifdef PETSC_HAVE_CUDA
  ierr = VecCreateMPICUDA(comm,localsize,PETSC_DECIDE,&Rhs);
#else
  ierr = VecCreateMPI(comm,localsize,PETSC_DECIDE,&Rhs);
#endif
```

类型 `VECCUDA` 根据运行情况为顺序或并行；具体类型为 `VECSEQCUDA`、`VECMPICUDA`。

=== 矩阵

```c
ierr = MatCreate(comm,&A);
#ifdef PETSC_HAVE_CUDA
ierr = MatSetType(A,MATMPIAIJCUSPARSE);
#else
ierr = MatSetType(A,MATMPIAIJ);
#endif
```

稠密矩阵可以用特定调用 `MatCreateDenseCUDA`、`MatCreateSeqDenseCUDA` 创建，或设置类型 `MATDENSECUDA`、`MATSEQDENSECUDA`、`MATMPIDENSECUDA`。

稀疏矩阵：`MATAIJCUSPARSE`，它根据程序启动方式为顺序或分布；具体类型为 `MATMPIAIJCUSPARSE`、`MATSEQAIJCUSPARSE`。

=== 数组访问

各种“数组”操作如 `MatDenseCUDAGetArray`、`VecCUDAGetArray`。

让 `PetscMalloc` 使用 GPU：`PetscMallocSetCUDAHost`，用 `PetscMallocResetCUDAHost` 切回。

== 其他

CPU 和 GPU 的内存不一致。这意味着 `PetscMalloc1` 等例程不能立即用于 GPU 分配。使用 `PetscMallocSetCUDAHost` 和 `PetscMallocResetCUDAHost` 把分配器切换到 GPU 内存再切回。

```c
// cudamatself.c
Mat cuda_matrix;
PetscScalar *matdata;
ierr = PetscMallocSetCUDAHost();
ierr = PetscMalloc1(global_size*global_size,&matdata);
ierr = PetscMallocResetCUDAHost();
ierr = MatCreateDenseCUDA
  (comm,
   global_size,global_size,global_size,global_size,
   matdata,
   &cuda_matrix);
```
