#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(33, "PETSc FEM", "PETSc FEM")

== 通用数据管理

```c
ierr = DMCreate(PETSC_COMM_WORLD, &dm);
ierr = DMSetType(dm, DMPLEX);
```

`DMPLEX` 默认是二维。用：

```text
plexprogram  -dm_plex_dim k
```

表示其他维度。二维中有三个层次的单元：

- 0-单元是顶点；
- 1-单元是边；
- 2-单元是三角形。

默认 $2 times 2$ 网格顺序运行：

```c
ierr = DMSetFromOptions(dm);
ierr = PetscObjectSetName((PetscObject) dm, "Sphere");
ierr = DMViewFromOptions(dm, NULL, "-dm_view");
```
```text
mpiexec -n 1 plexsphere -dm_view
DM Object: Sphere 1 MPI processes
type: plex
Sphere in 2 dimensions:
Number of 0-cells per rank: 9
Number of 1-cells per rank: 16
Number of 2-cells per rank: 8
Labels:
celltype: 3 strata with value/size (0 (9), 3 (8), 1 (16))
depth: 3 strata with value/size (0 (9), 1 (16), 2 (8))
marker: 1 strata with value/size (1 (16))
Face Sets: 1 strata with value/size (1 (8))
```

并行运行：

```c
ierr = DMSetFromOptions(dm);
ierr = PetscObjectSetName((PetscObject) dm, "Sphere");
ierr = DMViewFromOptions(dm, NULL, "-dm_view");
```
```text
mpiexec -n 4 plexsphere -dm_view
DM Object: Sphere 4 MPI processes
type: plex
Sphere in 2 dimensions:
Number of 0-cells per rank: 5 5 6 4
Number of 1-cells per rank: 6 6 6 5
Number of 2-cells per rank: 2 2 2 2
Labels:
depth: 3 strata with value/size (0 (5), 1 (6), 2 (2))
celltype: 3 strata with value/size (0 (5), 1 (6), 3 (2))
marker: 1 strata with value/size (1 (7))
Face Sets: 1 strata with value/size (1 (3))
```

对更大网格：

```text
plexprogram -dm_plex_box_faces 4,4
```

图形输出来自：

```text
plexprogram -dm_view draw -draw_pause 20
```

#figbox("33.1", image("../figures/img/dmplex4x4.png", width: 70%), [DMPLEX 网格示例])

```text
plexprogram -dm_view :outputfile.tex:ascii_latex \
            -dm_plex_view_scale 4
```

=== 从 dmplex 得到矩阵

对元素批次循环 $(e)$，对单元矩阵项循环 $(f, f c, g, g c arrow.r i, j)$，对求积点循环 $(q)$，构造 $u_q$ 和 $nabla u_q$（在 fields、Nb、Ncomp 上循环），累加：

$"elemMat"[i,j] += psi_f^(f c)(q) g_(f c, g c)^((0))(u, nabla u) phi_g^(g c)(q) + psi_f^(f c)(q) dot g_(f c, g c, d g)^((1))(u, nabla u) nabla phi_g^(g c)(q) + nabla psi_f^(f c)(q) dot g_(f c, g c, d f)^((2))(u, nabla u) phi_g^(g c)(q) + nabla psi_f^(f c)(q) dot g_(f c, g c, d f, d g)^((3))(u, nabla u) nabla phi_g^(g c)(q)$

```c
// plexsphere.c
ierr = DMPlexGetDepthStratum(dm, 0, &vStart, &vEnd);
ierr = PetscSectionCreate(PetscObjectComm((PetscObject) dm), &s);
ierr = DMSetLocalSection(dm, s);
ierr = PetscSectionDestroy(&s);
```
```c
ierr = PetscSectionSetNumFields(s, 1);
ierr = PetscSectionSetFieldComponents(s, 0, 1);
ierr = PetscSectionSetChart(s, vStart, vEnd);
//  printf("start-end: %d -- %d\n",vStart,vEnd);
for (v = vStart; v < vEnd; ++v) {
  ierr = PetscSectionSetDof(s, v, 1);
  ierr = PetscSectionSetFieldDof(s, v, 0, 1);
}
ierr = PetscSectionSetUp(s);
```
```c
PetscDSSetJacobian
Set the pointwise Jacobian function for given test and basis fields
Synopsis

#include "petscds.h"
PetscErrorCode PetscDSSetJacobian(PetscDS prob, PetscInt f, PetscInt g,
    void (*g0)(PetscInt dim, PetscInt Nf, PetscInt NfAux,
        const PetscInt uOff[], const PetscInt uOff_x[], const PetscScalar u[], const PetscScalar u_t[], const PetscScalar u_x[],
        const PetscInt aOff[], const PetscInt aOff_x[], const PetscScalar a[], const PetscScalar a_t[], const PetscScalar a_x[],
        PetscReal t, PetscReal u_tShift, const PetscReal x[], PetscInt numConstants, const PetscScalar constants[], PetscScalar g0[]),
    void (*g1)(PetscInt dim, PetscInt Nf, PetscInt NfAux,
        const PetscInt uOff[], const PetscInt uOff_x[], const PetscScalar u[], const PetscScalar u_t[], const PetscScalar u_x[],
        const PetscInt aOff[], const PetscInt aOff_x[], const PetscScalar a[], const PetscScalar a_t[], const PetscScalar a_x[],
        PetscReal t, PetscReal u_tShift, const PetscReal x[], PetscInt numConstants, const PetscScalar constants[], PetscScalar g1[]),
    void (*g2)(PetscInt dim, PetscInt Nf, PetscInt NfAux,
        const PetscInt uOff[], const PetscInt uOff_x[], const PetscScalar u[], const PetscScalar u_t[], const PetscScalar u_x[],
        const PetscInt aOff[], const PetscInt aOff_x[], const PetscScalar a[], const PetscScalar a_t[], const PetscScalar a_x[],
        PetscReal t, PetscReal u_tShift, const PetscReal x[], PetscInt numConstants, const PetscScalar constants[], PetscScalar g2[]),
    void (*g3)(PetscInt dim, PetscInt Nf, PetscInt NfAux,
        const PetscInt uOff[], const PetscInt uOff_x[], const PetscScalar u[], const PetscScalar u_t[], const PetscScalar u_x[],
        const PetscInt aOff[], const PetscInt aOff_x[], const PetscScalar a[], const PetscScalar a_t[], const PetscScalar a_x[],
        PetscReal t, PetscReal u_tShift, const PetscReal x[], PetscInt numConstants, const PetscScalar constants[], PetscScalar g3[])
)
```
