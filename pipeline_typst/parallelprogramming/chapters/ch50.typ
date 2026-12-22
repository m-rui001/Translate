#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(50, "网格示例", "Grid example")

本节逐步构建半真实示例程序。为让你开始，一些部分已经写好：起点见 `code/mpi/c/grid.cxx`。

== 问题描述

本例研究实现简单迭代法的若干策略。假设有二维数据点网格 $G = {g_(i j) : 0 <= i < n_i, 0 <= j < n_j}$，想计算 $G'$，其中：

$g'_(i j) = 1/4 dot (g_(i+1,j) + g_(i-1,j) + g_(i,j+1) + g_(i,j-1))$。

顺序实现很容易，但并行需要小心。

把网格 $G$ 划分到 $p_i times p_j$ 个处理器组成的二维网格上。（也存在其他策略，但这种扩展最好；见相应小节。）形式上定义两序列点：

$0=i_0<dots<i_(p_i)<i_(p_i+1)=n_i$，$0=j_0<dots<j_(p_j)<j_(p_j+1)=n_j$

并说处理器 $(p,q)$ 计算 $i_p <= i < i_(p+1)$、$j_q <= j < j_(q+1)$ 的 $g_(i j)$。

由公式50.1可见，处理器需要其网格部分每侧各一行点。图50.1说明。

#figbox("50.1", image("../figures/img/graphics__jacobi-average.png", width: 72%), [划分到处理器的网格，标出 ghost 区域])

围绕处理器自有部分的这些元素称为该处理器的晕轮或 ghost 区域。

问题在于晕轮元素存储在其他处理器上，需要通信收集。后续练习需用不同策略完成。

== 代码基础

程序需要从命令行读取网格大小、处理器网格大小以及迭代数。该例程做错误检查：如果处理器数不等于 `MPI_COMM_WORLD` 大小，返回非零错误码。

```text
ierr = parameters_from_commandline
  (argc,argv,comm,&ni,&nj,&pi,&pj,&nit);
if (ierr) return MPI_Abort(comm,1);
```

从处理器参数建立处理器网格对象：

```text
processor_grid *pgrid = new processor_grid(comm,pi,pj);
```

从数值参数建立 number_grid：

```text
number_grid *grid = new number_grid(pgrid,ni,nj);
```

Number_grid 有许多方法。设置属于某处理器的所有元素值为该处理器编号：

```text
grid->set_test_values();
```

设置随机值：

```text
grid->set_random_values();
```

要可视化整个网格，下面调用在处理器零上收集所有值并打印：

```text
grid->gather_and_print();
```

接下来看数据结构细节。

`number_grid` 对象定义开始如下：

```text
class number_grid {
public:
  processor_grid *pgrid;
  double *values,*shadow;
```

其中 `values` 包含处理器拥有的元素，`shadow` 用于包含值加 ghost 区域。那么 `shadow` 如何得到这些值？调用形如：

```text
grid->build_shadow();
```

需要你实现它。实现后有例程打印每个处理器的 shadow 数组：

```text
grid->print_shadow();
```

文件 `code/mpi/c/grid_impl.cxx` 中可以看到宏 `INDEX` 的若干用法。它从二维坐标转换为一维。主要用途是让你用 $(i,j)$ 坐标索引处理器网格和数字网格：对处理器需要转换为线性 rank，对网格需要转换为存放值的线性数组。

`INDEX` 的好例子在 `number_grid::relax` 例程：从 `shadow` 数组取点并平均到 `values` 数组的点。（理解这种特定平均的原因见相应小节。）注意 `INDEX` 宏如何在 $i l e n g t h times j l e n g t h$ 目标数组 `values` 中索引，同时从 $(i l e n g t h+2) times (j l e n g t h+2)$ 源数组 `shadow` 读取。

```text
for (i=0; i<ilength; i++) {
  for (j=0; j<jlength; j++) {
    int c=0;
    double new_value=0.;
    for (c=0; c<5; c++) {
	int ioff=i+1+ioffsets[c],joff=j+1+joffsets[c];
	new_value += coefficients[c] *
	  shadow[ INDEX(ioff,joff,ilength+2,jlength+2) ];
    }
    values[ INDEX(i,j,ilength,jlength) ] = new_value/8.;
  }
}
```
