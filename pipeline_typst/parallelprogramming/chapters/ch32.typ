#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(32, "PETSc DMDA", "PETSc DMDA")

PETSc 的 `DM` 对象把抽象层次从线性代数问题提升到物理问题：它们允许用定义域更直接地表达算子。本节看 `DMDA`“分布式数组”对象，对应定义在笛卡尔网格上的问题。分布式数组使构造由 1/2/3 维笛卡尔网格上的模板定义的算子系数矩阵更容易。

主要创建例程有三种变体，主要是参数个数不同。例如 `DMDACreate2d` 有沿 `x,y` 轴的参数；`DMDACreate1d` 没有模板类型参数（1D 中全都一样），也没有进程分布参数。

== 网格定义

用 `DMDACreate2d` 创建二维网格：

```c
DMDACreate2d( communicator,
  x_boundary,y_boundary,
  stenciltype,
  gridx,gridy, procx,procy, dof,width,
  partitionx,partitiony,
  grid);
```

- 边界类型是 `DMBoundaryType` 类型的值：`DM_BOUNDARY_NONE`、`DM_BOUNDARY_GHOSTED`、`DM_BOUNDARY_PERIODIC`。
- 模板类型是 `DMStencilType` 类型，值为 `DMDA_STENCIL_BOX`、`DMDA_STENCIL_STAR`（见图32.1）。

#figbox("32.1", image("../figures/img/starbox.png", width: 72%), [星形与盒形模板])

- `gridx,gridy` 值是全局网格大小。可以用命令行选项 `da_grid_x/y/z` 设置。
- `procx,procy` 变量显式指定处理器网格。未指定时 PETSc 会尝试寻找与域网格类似的分布。
- `dof` 表示“自由度”数量，1 对应标量问题。
- `width` 表示模板范围：五点模板或一般二阶 PDE 的二阶模板为 1；四阶 PDE 的二阶离散为 2，等等。
- `partitionx,partitiony` 是给出网格在处理器上显式划分的数组，默认分布用 `PETSC_NULLPTR`。

```c
// dmrhs.c
DM grid;
PetscCall( DMDACreate2d
	     ( comm,
	       DM_BOUNDARY_NONE,DM_BOUNDARY_NONE,
	       DMDA_STENCIL_STAR,
	       100,100,
	       PETSC_DECIDE,PETSC_DECIDE,
	       1,
	       1,
	       NULL,NULL,
	       &grid
	       ) );
PetscCall( DMSetFromOptions(grid) );
PetscCall( DMSetUp(grid) );
PetscCall( DMViewFromOptions(grid,NULL,"-dm_view") );
```
```text
ld: warning: dylib (/Users/eijkhout/Installation/petsc/petsc-3.16.4 was built for newer macOS version (11.5) than being linked (11.0)
[0] Local = 0-50 x 0-50, halo = 0-51 x 0-51
[1] Local = 50-100 x 0-50, halo = 49-100 x 0-51
[2] Local = 0-50 x 50-100, halo = 0-51 x 49-100
[3] Local = 50-100 x 50-100, halo = 49-100 x 49-100
```

定义 `DM` 对象后，每个进程在总网格中有一个连续子域。可以用 `DMDAGetCorners` 查询其大小和位置，或用 `DMDAGetLocalInfo` 查询该信息及所有其他信息，它返回 `DMDALocalInfo` 结构。

（`DMDALocalInfo` 结构对 1/2/3 维相同，所以某些字段可能不适用于你的特定 PDE。）

#figbox("32.2", image("../figures/img/dmdalocalinfo.png", width: 78%), [DMDALocalInfo 结构各字段示意])

=== 关联向量

使用该结构中的字段，每个进程现在可以遍历自己的子域。例如拥有子域左上角在 `xs,ys`，点数为 `xm,ym`（见图32.2），可以这样遍历：

```c
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
    // actions on point i,j
  }
}
```

在域中每个点，我们描述该点的模板。首先有了计算域点 $x,y$ 坐标的信息：

```c
PetscReal **xyarray;
PetscCall( DMDAVecGetArray(grid,xy,&xyarray) );
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
	PetscReal x = i*hx, y = j*hy;
	xyarray[j][i] = x*y;
  }
}
PetscCall( DMDAVecRestoreArray(grid,xy,&xyarray) );
```

在某些情况下，我们要对 `DMDA` 网格的向量执行模板操作。这需要晕轮区域。上面已经看到 `gxs,gxm` 等与每个进程子域晕轮相关的量。

需要一种创建包含这些晕轮点的向量的方法。

- 可以用 `DMCreateGlobalVector` 创建对应网格的传统向量；如果只需要短时间使用，用 `DMGetGlobalVector` 和 `DMRestoreGlobalVector`。
- 可以用 `DMCreateLocalVector` 创建包含晕轮点的向量；短时间使用用 `DMGetLocalVector` 和 `DMRestoreLocalVector`。
- 如果有“全局”向量，可以用 `DMGlobalToLocal` 创建对应“局部”向量并填充晕轮点；在局部向量上操作后，可以用 `DMLocalToGlobal` 把非晕轮部分复制回全局向量。

这里建立用于操作的局部向量：

```c
Vec ghostvector;
PetscCall( DMGetLocalVector(grid,&ghostvector) );
PetscCall( DMGlobalToLocal(grid,xy,INSERT_VALUES,ghostvector) );
PetscReal **xyarray,**gh;
PetscCall( DMDAVecGetArray(grid,xy,&xyarray) );
PetscCall( DMDAVecGetArray(grid,ghostvector,&gh) );
// computation on the arrays
PetscCall( DMDAVecRestoreArray(grid,xy,&xyarray) );
PetscCall( DMDAVecRestoreArray(grid,ghostvector,&gh) );
PetscCall( DMLocalToGlobal(grid,ghostvector,INSERT_VALUES,xy) );
PetscCall( DMRestoreLocalVector(grid,&ghostvector) );
```

实际操作涉及检查晕轮是否存在：

```c
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
	if (info.gxs<info.xs && info.gys<info.ys)
	  if (i-1>=info.gxs && i+1<=info.gxs+info.gxm &&
	      j-1>=info.gys && j+1<=info.gys+info.gym )
	    xyarray[j][i] =
	      ( gh[j-1][i] + gh[j][i-1] + gh[j][i+1] + gh[j+1][i] )
	      /4.;
```

=== 关联矩阵

通过在进程上每个 $(i,j)$ 坐标构造模板，在 `DMDA` 上构造矩阵：

```c
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
    PetscReal x = i*hx, y = j*hy;
    ...
    // set the row, col, v values
    ierr = MatSetValuesStencil(A,1,&row,ncols,col,v,INSERT_VALUES);CHKERRQ(ierr);
  }
}
```

每个矩阵元素 `row,col` 是两个 `MatStencil` 对象的组合。技术上这是一个具有成员 `i,j,k,s` 的结构，表示域坐标和场编号。

```c
MatStencil  row;
row.i = i; row.j = j;
```

可以逐列构造该行的列，但 `MatSetValuesStencil` 可以一次设置多个行或列，所以同时构造所有列：

```c
MatStencil col[5];
PetscScalar v[5];
PetscInt    ncols = 0;
/**** diagonal element ****/
col[ncols].i = i; col[ncols].j = j;
v[ncols++] = 4.;
/**** off diagonal elements ****/
....
```

模板其他“腿”需要条件设置：顶部行的 $(i-1,j)$ 连接不存在，左列的 $(i,j-1)$ 连接不存在。总共：

```c
// grid2d.c
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
    MatStencil  row,col[5];
    PetscScalar v[5];
    PetscInt    ncols = 0;
    row.j        = j; row.i = i;
    /**** local connection: diagonal element ****/
    col[ncols].j = j; col[ncols].i = i; v[ncols++] = 4.;
    /* boundaries: top and bottom row */
    if (i>0)         {col[ncols].j = j;   col[ncols].i = i-1; v[ncols++] = -1.;}
    if (i<info.mx-1) {col[ncols].j = j;   col[ncols].i = i+1; v[ncols++] = -1.;}
    /* boundary left and right */
    if (j>0)         {col[ncols].j = j-1; col[ncols].i = i;   v[ncols++] = -1.;}
    if (j<info.my-1) {col[ncols].j = j+1; col[ncols].i = i;   v[ncols++] = -1.;}

    PetscCall( MatSetValuesStencil(A,1,&row,ncols,col,v,INSERT_VALUES) );
  }
}
```

== 在网格上构造向量

`DMDA` 对象是网格描述，所以现在需要考虑如何构造定义在该网格上的线性系统。

从向量开始：需要解向量和右端项。有两个选项：

+ 从头构造具有正确结构的向量；
+ 利用网格对象有可提取的向量这一事实。

=== 创建匹配向量

如果用 `VecCreate` 和 `VecSetSizes` 创建向量，容易正确设置全局大小，但默认划分可能不符合网格分布。此外，正确设置索引方案也不简单。

首先，需要用 `DMDALocalInfo` 对象的信息显式设置局部大小：

```c
Vec xy;
PetscCall( VecCreate(comm,&xy) );
PetscCall( VecSetType(xy,VECMPI) );
PetscInt nlocal = info.xm*info.ym, nglobal = info.mx*info.my;
PetscCall( VecSetSizes(xy,nlocal,nglobal) );
```

之后不用 `VecSetValues`，而通过 `DMDAVecGetArray` 得到的原始数组直接设置元素：

```c
PetscReal **xyarray;
PetscCall( DMDAVecGetArray(grid,xy,&xyarray) );
for (int j=info.ys; j<info.ys+info.ym; j++) {
  for (int i=info.xs; i<info.xs+info.xm; i++) {
	PetscReal x = i*hx, y = j*hy;
	xyarray[j][i] = x*y;
  }
}
PetscCall( DMDAVecRestoreArray(grid,xy,&xyarray) );
```

=== 从 DMDA 提取向量

=== 细化

例程 `DMDASetRefinementFactor` 可以用选项 `da_refine` 激活，或按方向分别用 `da_refine_x/y/z`。

== 分布式数组的向量

分布式数组类似分布式向量，所以有把数组值提取为向量的例程。可以用两种方式。（这里例程实际上属于更一般的 `DM`“数据管理”对象，但现在在 `DMDA` 语境中讨论。）

+ 可以创建“全局”向量，定义在与数组相同的通信器上，并以相同方式互不相交地划分。用 `DMCreateGlobalVector`：
```c
PetscErrorCode DMCreateGlobalVector(DM dm,Vec *vec)
```
+ 可以创建“局部”向量，它是顺序的，定义在 `PETSC_COMM_SELF` 上，不仅包含本进程局部点，还包含 `DMDACreate` 定义中指定范围的“晕轮”区域。用 `DMCreateLocalVector`：
```c
PetscErrorCode DMCreateLocalVector(DM dm,Vec *vec)
```

值可以在局部和全局向量间移动：

- `DMGlobalToLocal`：从互不相交分布的全局向量建立包含 ghost/halo 点的局部向量。（为重叠通信与计算，用 `DMGlobalToLocalBegin` 和 `DMGlobalToLocalEnd`。）
- `DMLocalToGlobal`：把局部向量的不相交部分复制回全局向量。（重叠通信用 `DMLocalToGlobalBegin` 和 `DMLocalToGlobalEnd`。）

== 分布式数组的矩阵

有了网格，可以创建关联矩阵：

```c
DMSetUp(grid);
DMCreateMatrix(grid,&A)
```

有了这个子域信息，就可以开始创建系数矩阵：

```c
DM grid;
PetscInt i_first,j_first,i_local,j_local;
DMDAGetCorners(grid,&i_first,&j_first,NULL,&i_local,&j_local,NULL);
for ( PetscInt i_index=i_first; i_index<i_first+i_local; i_index++) {
  for ( PetscInt j_index=j_first; j_index<j_first+j_local; j_index++) {
  // construct coefficients for domain point (i_index,j_index)
  }
}
```

注意这里的索引是网格索引，不是矩阵索引。

简单例子：一维平滑。从 `DMDAGetCorners` 只需要 $i$ 方向参数：

```c
// grid1d.c
PetscInt i_first,i_local;
PetscCall( DMDAGetCorners(grid,&i_first,NULL,NULL,&i_local,NULL,NULL) );
for (PetscInt i_index=i_first; i_index<i_first+i_local; i_index++) {
```

然后用单个循环设置 $i$ 方向局部范围的元素：

```c
MatStencil  row = {0},col[3] = {{0}};
PetscScalar v[3];
PetscInt    ncols = 0;
row.i = i_index;
col[ncols].i = i_index; v[ncols] = 2.;
ncols++;
if (i_index>0)          { col[ncols].i = i_index-1; v[ncols] = 1.; ncols++; }
if (i_index<i_global-1) { col[ncols].i = i_index+1; v[ncols] = 1.; ncols++; }
PetscCall( MatSetValuesStencil(A,1,&row,ncols,col,v,INSERT_VALUES) );
```
