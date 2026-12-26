#import "../template.typ": *
#import "../cetzfigs.typ": *

= 多组学分析
<sec-multiomics>
#emph[本章作者]：#strong[Jonathan Ronen]

活细胞是复杂过程的交响乐。现代测序技术使实验者能够常规地开展多种全面的检测，为我们提供了窥探细胞内部活动的不同途径，每一种实验都揭示了某些潜在过程的不同侧面。举例来说，大多数细胞都拥有相同的 DNA，但对细胞基因组进行测序可以让我们发现癌症中驱动肿瘤发生的突变和结构改变。如果在测序前用亚硫酸氢盐处理 DNA，胞嘧啶残基会被转化为尿嘧啶，而 5-甲基胞嘧啶残基则不受影响。这使我们能够探查基因组的甲基化模式，也就是它的甲基化组。通过对细胞中的 mRNA 分子进行测序，我们可以计算不同样本中各种 mRNA 转录本的丰度，或者说揭示其转录组。在相同样本上开展不同的实验（例如 RNA-seq、DNA-seq 和 BS-seq）会产生多维的组学数据集，这些数据集使我们能够研究不同生物学过程之间的关系，例如 DNA 甲基化、突变与基因表达之间的关系，并利用多种数据类型对生物系统进行推断。本章概述了可用于此类分析的一些现有方法，并着重介绍矩阵分解方法。在本章的示例中，我们将演示这些方法如何应用于癌症分子分型，即找出由相同分子过程驱动的肿瘤。

== 用例：来自结直肠癌的多组学数据
<use-case-multi-omics-data-from-colorectal-cancer>
本章的示例将使用以下数据：来自 TCGA \(Weinstein et al. 2013) 结直肠癌队列的 121 例肿瘤。这些肿瘤已通过 RNA-seq 分析了基因表达，通过 Exome-seq 检测了突变，并通过基因分型芯片检测了拷贝数变异。诸如 TCGA 这样的项目极大地推动了将癌症细分为不同亚型的研究。虽然两个肿瘤都发生在结肠，但它们可能具有截然不同的分子特征，这对治疗决策十分重要。本章所用的肿瘤子集属于由结直肠癌分型联盟（Colorectal Cancer Subtyping Consortium）\(Guinney et al. 2015) 定义的两种不同的分子亚型，即 #emph[CMS1] 和 #emph[CMS3]。下面的代码片段从配套包中加载这批多组学数据，首先是来自 RNA-seq 的基因表达数据（见 #ref(<sec-rnaseqanalysis>)）。下面我们从 `compGenomRData` 包中读取 RNA-seq 数据。

```r
# read in the csv from the companion package as a data frame
csvfile <- system.file("extdata", "multi-omics", "COREAD_CMS13_gex.csv", 
                       package="compGenomRData")
x1 <- read.csv(csvfile, row.names=1)
# Fix the gene names in the data frame
rownames(x1) <- sapply(strsplit(rownames(x1), "\\|"), function(x) x[1])
# Output a table
knitr::kable(head(t(head(x1))), caption="Example gene expression data (head)")
```

#figure(
  align(center)[#table(
    columns: (6.25%, 15.62%, 15.62%, 15.62%, 15.62%, 15.62%, 15.62%),
    align: (left,right,right,right,right,right,right,),
    table.header([], [RNF113A], [S100A13], [AP3D1], [ATP6V1G1], [UBQLN4], [TPPP3],),
    table.hline(),
    [TCGA.A6.2672], [21.19567], [19.72600], [11.53022], [0.00000], [15.35637], [12.76747],
    [TCGA.A6.3809], [21.50866], [18.65729], [12.98830], [14.12675], [19.62208], [0.00000],
    [TCGA.A6.5661], [20.08072], [18.97034], [10.83759], [15.31325], [0.00000], [0.00000],
    [TCGA.A6.5665], [0.00000], [11.88336], [10.24248], [19.79300], [0.00000], [0.00000],
    [TCGA.A6.6653], [0.00000], [12.07753], [0.00000], [0.00000], [0.00000], [0.00000],
    [TCGA.A6.6780], [0.00000], [12.99128], [0.00000], [19.96976], [13.17618], [11.58742],
  )]
  , caption: [基因表达数据示例（前几行）]
  , kind: table
  )
<tbl-moload-ge>

#ref(<tbl-moload-ge>) 展示了基因表达矩阵的前几行。矩阵的各行对应患者，以表格第一列中的 TCGA 标识符表示；各列代表基因，其数值为 RPKM 表达值。列名即基因的名称或符号。关于这些表达值如何计算的详细信息见 #ref(<sec-rnaseqanalysis>)。

我们首先用下面的代码片段 #strong[读取突变数据]。

```r
# read in the csv from the companion package as a data frame
csvfile <- system.file("extdata", "multi-omics", "COREAD_CMS13_muts.csv", 
                       package="compGenomRData")
x2 <- read.csv(csvfile, row.names=1)
# Set mutation data to be binary (so if a gene has more than 1 mutation,
# we only count one)
x2[x2>0]=1
# output a table
knitr::kable(head(t(head(x2))), caption="Example mutation data (head)")
```

#figure(
  align(center)[#table(
    columns: 7,
    align: (left,right,right,right,right,right,right,),
    table.header([], [TTN], [TP53], [APC], [KRAS], [SYNE1], [MUC16],),
    table.hline(),
    [TCGA.A6.2672], [1], [0], [0], [0], [1], [1],
    [TCGA.A6.3809], [1], [0], [0], [0], [0], [0],
    [TCGA.A6.5661], [1], [0], [0], [0], [1], [1],
    [TCGA.A6.5665], [1], [0], [0], [0], [1], [1],
    [TCGA.A6.6653], [1], [0], [0], [1], [0], [0],
    [TCGA.A6.6780], [1], [0], [0], [0], [0], [1],
  )]
  , caption: [突变数据示例（前几行）]
  , kind: table
  )
<tbl-moload-mut>

#ref(<tbl-moload-mut>) 展示了这些肿瘤的突变情况（突变已在 #ref(<sec-intro>) 中介绍）。在突变矩阵中，每个单元格是一个二值的 1/0，表示某个肿瘤在对应列所示的基因中是否存在非同义突变。这类突变会改变氨基酸序列，因此很可能改变蛋白质的功能。

接下来，我们用下面的代码片段 #strong[读取拷贝数数据]。

```r
# read in the csv from the companion package as a data frame
csvfile <- system.file("extdata", "multi-omics", "COREAD_CMS13_cnv.csv", 
                       package="compGenomRData")
x3 <- read.csv(csvfile, row.names=1)
# output a table
knitr::kable(head(t(head(x3))), 
             caption="Example copy number data for CRC samples")
```

#figure(
  align(center)[#table(
    columns: 7,
    align: (left,right,right,right,right,right,right,),
    table.header([], [8p23.2], [8p23.3], [8p23.1], [8p21.3], [8p12], [8p22],),
    table.hline(),
    [TCGA.A6.2672], [0], [0], [0], [0], [0], [0],
    [TCGA.A6.3809], [0], [0], [0], [0], [0], [0],
    [TCGA.A6.5661], [0], [0], [0], [0], [0], [0],
    [TCGA.A6.5665], [0], [0], [0], [0], [0], [0],
    [TCGA.A6.6653], [0], [0], [0], [0], [0], [0],
    [TCGA.A6.6780], [0], [0], [0], [0], [0], [0],
  )]
  , caption: [CRC 样本的拷贝数数据示例]
  , kind: table
  )
<tbl-moload-cnv>

最后，#ref(<tbl-moload-cnv>) 展示了这些肿瘤拷贝数改变的 GISTIC 得分 \(Mermel et al. 2011)。在从健康细胞转变为癌细胞的过程中，基因组有时会发生大规模的不稳定；基因组的大片段可能被复制或丢失。这将反映在每个区段的“拷贝数”上。在该矩阵中，每一列对应一个染色体区段，单元格中的值是一个实数值评分，用于指示相对于来自同一患者的非癌对照，该区段是被扩增（复制了更多份）还是发生了丢失。

每种数据类型（基因表达、突变、拷贝数变异）本身都提供了一定的信号，使我们能够将样本在一定程度上区分成两种不同的亚型。为了探究这些关系，我们必须首先获得这些肿瘤的亚型。下面的代码片段同样从配套包中读取这些亚型：

```r
# read in the csv from the companion package as a data frame
csvfile <- system.file("extdata", "multi-omics", "COREAD_CMS13_subtypes.csv",
                       package="compGenomRData")
covariates <- read.csv(csvfile, row.names=1)
# Fix the TCGA identifiers so they match up with the omics data
rownames(covariates) <- gsub(pattern = '-', replacement = '\\.',
                             rownames(covariates))
covariates <- covariates[colnames(x1),]
# create a dataframe which will be used to annotate later graphs
anno_col <- data.frame(cms=as.factor(covariates$cms_label))
rownames(anno_col) <- rownames(covariates)
```

在进行任何可能掩盖底层数据的多组学整合分析之前，重要的是先逐一审视每种组学数据类型，并且在本例中，尤其要考察它们与潜在条件（即癌症亚型）之间的关系。对于如此大规模的数据，获得全局概览的一个绝佳方法是使用热图（更多细节参见 #ref(<sec-unsupervisedLearning>)）。

我们将首先考察基因表达数据与亚型的关系。一种做法是绘制热图并对肿瘤进行聚类，同时在热图上方显示颜色注释，以标明每个肿瘤所属的亚型。#ref(<fig-mogeneExpressionHeatmap>) 展示了这一结果，它由下面的代码片段生成：

```r
pheatmap::pheatmap(x1,
                   annotation_col = anno_col,
                   show_colnames = FALSE,
                   show_rownames = FALSE,
                   main="Gene expression data")
```

#figure(image("../figures/mogeneExpressionHeatmap-1.png", width: 60.0%),
  caption: [     结直肠癌基因表达数据的热图。   ]
)
<fig-mogeneExpressionHeatmap>

在 #ref(<fig-mogeneExpressionHeatmap>) 中，每一列代表一个肿瘤，每一行代表一个基因，单元格中的数值为 FPKM 值。热图上方还有一条色带，用于标注每一列（肿瘤）所对应的亚型。肿瘤通过层次聚类进行聚类，聚类结果由热图上方的树状图表示，各列（肿瘤）也依据该树状图进行排序。虽然这种排序与亚型在一定程度上相对应，但无论怎样切割这棵树状图，都无法实现各亚型之间的完全分离。

接下来，我们使用突变数据重复同样的操作。下面的代码片段生成了 #ref(<fig-momutationsHeatmap>)：

```r
pheatmap::pheatmap(x2,
                   annotation_col = anno_col,
                   show_colnames = FALSE,
                   show_rownames = FALSE,
                   main="Mutation data")
```

#figure(image("../figures/momutationsHeatmap-1.png", width: 50.0%),
  caption: [     结直肠癌突变数据热图。   ]
)
<fig-momutationsHeatmap>

观察 #ref(<fig-momutationsHeatmap>) 可以发现，依据突变数据进行聚类和排序的肿瘤与其 CMS 亚型高度吻合。然而，在就此结果得出结论时应当谨慎。仔细观察后你可能会注意到，造成分离的因素似乎是 CMS1 肿瘤的突变数量显著多于 CMS3 肿瘤。驱动这一聚类结果的似乎是这一因素，而非特定基因中的突变。尽管如此，这种超突变状态仍是该亚型的一个重要指标。

最后，我们来考察拷贝数变异数据，看看聚类得到的样本是否与亚型相一致。下面的代码片段生成了 #ref(<fig-moCNVHeatmap>)：

```r
pheatmap::pheatmap(x3,
                   annotation_col = anno_col,
                   show_colnames = FALSE,
                   show_rownames = FALSE,
                   main="Copy number data")
```

#figure(image("../figures/moCNVHeatmap-1.png", width: 50.0%),
  caption: [     结直肠癌拷贝数变异数据热图。   ]
)
<fig-moCNVHeatmap>

#ref(<fig-moCNVHeatmap>) 的解读留作读者练习。

显然，正如这些热图所示，每种组学数据类型中都存在一定的“信号”；但同样明显的是，没有任何一种组学数据类型能够单独完整地解释这些亚型。每种组学数据类型只能让我们略微窥见这些肿瘤与健康细胞之间的差异所在。在本章接下来的内容中，我们将展示：通过将基因表达、突变和拷贝数变异结合起来进行分析，我们能够更清晰地把握这些癌症亚型之间的差异。

下一节将介绍用于多组学整合的潜变量模型。潜变量模型是降维的一种形式（参见 #ref(<sec-unsupervisedLearning>)）。每种组学数据类型本身就是“大数据”；一个典型的 RNA-seq 实验可检测 5 万种以上不同的转录本。正如我们在此所建议的，在分析中引入更多组学数据类型只会加剧处理大型数据矩阵的困难。为了克服这些挑战，潜变量模型是一种将数据降维至可管理规模的强大方法。

== 用于多组学整合的潜变量模型
<latent-variable-models-for-multi-omics-integration>
无监督多组学整合方法以与标签无关的方式在数据类型内部以及跨数据类型寻找模式，也就是说，这类方法并不了解所分析样本的身份或标签（例如细胞类型、肿瘤/正常）。本章重点讨论潜变量模型，它是降维技术的一种形式（参见 #ref(<sec-unsupervisedLearning>)）。潜变量模型假设我们观测到的高维数据（例如数以万计的 mRNA 分子的计数）源自某种更低维度的描述。该低维描述中的变量被称为 #emph[潜变量]，因为它们被认为潜藏于数据之中，但无法通过实验直接观测。因此，需要一些方法来从数据中推断这些潜变量。例如（RNA-seq 分析的细节参见 #ref(<sec-rnaseqanalysis>)），细胞中不同 mRNA 分子的相对丰度在很大程度上由细胞类型决定。还有其他一些实验可用于辨别细胞的细胞类型（例如在显微镜下观察细胞），但 RNA-seq 实验并不能直接揭示所分析的样本取自哪个器官。潜变量模型会将细胞类型设为潜变量，并使可观测的 mRNA 分子丰度依赖于该潜变量的取值（例如，若潜变量为“调节性 T 细胞”，我们预期会发现 CD4、FOXP3 和 CD25 的高表达）。

== 用于无监督多组学数据整合的矩阵分解方法
<matrix-factorization-methods-for-unsupervised-multi-omics-data-integration>
矩阵分解技术试图通过寻找数据矩阵的因子，从数据中推断出一组潜变量。主成分分析（在 #ref(<sec-unsupervisedLearning>) 中介绍过）是矩阵分解的一种形式，它基于数据的协方差结构来寻找因子。一般而言，矩阵分解方法可以表述为

$ X = W H \, $ 其中 $X$ 为 #emph[数据矩阵]，$\[ M times N \]$ 其中 $M$ 为特征数（通常是基因数），$N$ 为样本数。$W$ 是一个 $\[ M times K \]$ 的 #emph[因子]矩阵，而 $H$ 则是 $\[ K times N \]$ 的 #emph[潜变量系数矩阵]。将这一框架与 PCA 联系起来（其中 $X = U Sigma V^T$），我们可以通过设置 $W = U Sigma$ 和 $H = V^T$，用相同的术语来表述该分解。如果 $K = r a n k \( X \)$，这种分解是无损的，即~$X = W H$。然而，如果我们选择 $K < r a n k \( X \)$，分解就是有损的，即~$X approx W H$。在这种情况下，矩阵分解方法通常会选择最小化误差

$ m i n med parallel X - W H parallel . $ 由于我们通常寻求的潜变量模型，其维度远低于 $X$，因此这是更常见的情况。

我们所选择最小化的损失函数还可能进一步受到某些约束或正则化项的制约。正则化已在 #ref(<sec-supervisedLearning>) 中介绍过。在当前潜因子模型的背景下，可以在损失函数中加入一个正则化项，即~我们可以选择最小化 $m i n med parallel X - W H parallel + lambda parallel W parallel^2$（这称为 $L_2$-正则化），而不仅仅是最小化重构误差。在这里，向损失函数中加入这样一项会使 $W$ 矩阵的元素趋向于 0，实际上是在更好地重构数据与更简约的模型之间取得平衡。更简约的潜因子模型是指潜因子中具有更强稀疏性的模型。这种稀疏性有利于模型解释，这一点在后面的章节中会变得显而易见。

#figure(image("../figures/matrix_factorization.png", width: 75.0%),
  caption: [     一般矩阵分解框架。左侧的数据矩阵被分解为右侧的因子。该等式可能只是一个近似，因为有些矩阵分解方法是无损的（精确的），而另一些则是近似的。   ]
)
<fig-momatrixFactorization>

在 #ref(<fig-momatrixFactorization>) 中，$5 times 4$ 数据矩阵 $X$ 被分解为一个 2 维潜变量模型。

=== 多重因子分析
<multiple-factor-analysis>
在讨论用于整合多种数据类型的矩阵分解方法时，多重因子分析是一个自然的起点。它是 PCA 向多种数据类型领域的直接扩展#footnote[在处理分类变量时，MFA 使用 MCA（多重对应分析）。这与生物数据分析的关系不大，此处不予讨论。]。

#ref(<fig-moMFA>) 勾勒了将 PCA 朴素地扩展到多组学情境的做法。

#figure(image("../figures/mfa.png", width: 50.0%),
  caption: [     将 PCA 朴素地扩展到多组学；来自不同平台的数据矩阵先被堆叠起来，然后再应用 PCA。   ]
)
<fig-moMFA>

形式上，我们有 $ X = mat(delim: "[", X_1; X_2; dots.v; X_L) = W H \, $，即将不同的数据矩阵（$X_i$）联合分解为因子矩阵 $W$ 和潜变量矩阵 $H$。这样，当数据由不同的组学类型构成时，我们就可以利用 PCA 寻找数据最大方差分解的能力。回顾一下，PCA 寻找的是特征的线性组合，当把数据投影到这些组合上时，它们能在所有 $K$ 维空间中保留最多的方差。但由于来自不同实验的测量值具有不同的尺度，它们的方差（以及协方差）也会处于不同的尺度上。

多重因子分析解决了这一问题：它先对每种数据类型进行归一化，再将它们堆叠起来并传递给 PCA，从而在各数据类型之间实现平衡。形式上，MFA 由下式给出

$ X_n = mat(delim: "[", X_1 \/ lambda_1^(\( 1 \)); X_2 \/ lambda_1^(\( 2 \)); dots.v; X_L \/ lambda_1^(\( L \))) = W H \, $ 其中 $lambda_1^(\( i \))$ 是 $X_i$ 的主成分分解的第一个特征值。

完成这一归一化步骤后，我们对 $X_n$ 进行 PCA。从这一步开始，MFA 分析就与 PCA 分析完全相同，更多细节请读者参阅 #ref(<sec-unsupervisedLearning>)。

==== 在 R 中使用 MFA
<mfa-in-r>
MFA 可通过 CRAN 包 `FactoMineR` 获得。下面的代码片段展示了如何运行它：

```r
# run the MFA function from the FactoMineR package
r.mfa <- FactoMineR::MFA(
  t(rbind(x1,x2,x3)), # binding the omics types together
  c(dim(x1)[1], dim(x2)[1], dim(x3)[1]), # specifying the dimensions of each
  graph=FALSE)
```

由于这会生成多组学数据的二维分解，我们现在可以将每个肿瘤绘制为二维散点图中的一个点，以观察 MFA 因子对癌症亚型的区分效果。下面的代码片段生成了 #ref(<fig-momfascatterplot>)：

```r
# first, extract the H and W matrices from the MFA run result
mfa.h <- r.mfa$global.pca$ind$coord
mfa.w <- r.mfa$quanti.var$coord

# create a dataframe with the H matrix and the CMS label
mfa_df <- as.data.frame(mfa.h)
mfa_df$subtype <- factor(covariates[rownames(mfa_df),]$cms_label)

# create the plot
ggplot2::ggplot(mfa_df, ggplot2::aes(x=Dim.1, y=Dim.2, color=subtype)) +
ggplot2::geom_point() + ggplot2::ggtitle("Scatter plot of MFA")
```

#figure(image("../figures/momfascatterplot-1.png", width: 50.0%),
  caption: [     多组学数据的二维 MFA 散点图显示了各亚型之间的分离。   ]
)
<fig-momfascatterplot>

#ref(<fig-momfascatterplot>) 显示癌症亚型之间存在显著的分离；只需画一条线，就能以良好的准确率将肿瘤划分到相应的 CMS 亚型。

检查 MFA 因子的另一种方式是热图，这对于含有两个以上成分的因子模型同样有用，如 #ref(<fig-momfaheatmap>) 所示，由下面的代码片段生成：

```r
pheatmap::pheatmap(t(mfa.h)[1:2,], annotation_col = anno_col,
                  show_colnames = FALSE,
                  main="MFA for multi-omics integration")
```

#figure(image("../figures/momfaheatmap-1.png", width: 50.0%),
  caption: [     两个 MFA 成分的热图显示了癌症亚型之间的分离。   ]
)
<fig-momfaheatmap>

#ref(<fig-momfaheatmap>) 表明，当我们使用上面学到的两个 MFA 因子对肿瘤进行聚类和排序时，将它们分离成 CMS 聚类几乎是轻而易举的事。

#callout[
#strong[想了解更多吗？]

- 在网站 http:\/\/factominer.free.fr/ 上了解更多关于 FactoMineR 的信息。
- 在维基百科页面 https:\/\/en.wikipedia.org/wiki/Multiple\_factor\_analysis 上了解更多关于 MFA 的信息。

]
=== 联合非负矩阵分解
<joint-non-negative-matrix-factorization>
如 #ref(<sec-unsupervisedLearning>) 中所介绍的，NMF（非负矩阵分解，Non-negative Matrix Factorization）是 2000 年提出的一种算法，旨在为非负数据矩阵寻找非负的加性分解。它具有我们熟悉的形式 $X approx W H$，其中 $X gt.eq 0$、$W gt.eq 0$ 且 $H gt.eq 0$。非负约束使得无损分解（即 $X = W H$）通常不可能实现。因此，NMF 试图找到使重构的 Frobenius 范数最小的解：

$
min tilde.op parallel X - W H parallel_F \
W gt.eq 0, \
H gt.eq 0,
$

其中 Frobenius 范数 $parallel dot.op parallel_F$ 是欧氏距离在矩阵情形下的等价形式：

$ parallel X parallel_F = sqrt(sum_i sum_j x_(i j)^2) . $

通常先对 $W$ 和 $H$ 进行随机初始化，随后迭代乘性更新规则来求解：

由于该算法仅保证收敛到局部极小值，因此通常会用不同的随机初始化多次运行该算法，并保留最优的结果。

在多组学的背景下，与 MFA 的情形一样，我们希望为如下形式的整合数据矩阵找到一个分解

$ X = mat(delim: "[", X_1; X_2; dots.v; X_L) \, $

其中各 $X_i$ 表示来自不同组学平台的数据。

由于 NMF 试图最小化重构误差 $parallel X - W H parallel_F$，因此在数据归一化方面需要多加注意。不同的组学平台可能产生尺度不同的数据（例如实值的基因表达定量、二值的突变数据等），因而会具有不同的基准 Frobenius 范数。为解决这一问题，在进行联合 NMF 时，我们首先对每个数据矩阵按特征进行归一化，然后再用数据矩阵的 Frobenius 范数进行归一化。形式上，我们对下式运行 NMF：

$ X = mat(delim: "[", X_1^N \/ alpha_1; X_2^N \/ alpha_2; dots.v; X_L^N \/ alpha_L) \, $

其中 $X_i^N$ 是按特征归一化后的数据矩阵 $X_i^N = frac(x^(i j), sum_j x^(i j))$，且 $alpha_i = parallel X_i^N parallel_F$。

使用 NMF 时另一个需要考虑的问题是非负性约束。不同的组学数据类型可能含有负值，例如拷贝数变异（CNVs）可以为正值，表示扩增，也可以为负值，表示缺失，如 #ref(<tbl-mocnv-split1>) 所示。为了将这类数据转化为非负形式，我们会把每个特征拆分为两个特征：一个新特征保存原特征的所有非负值，另一个特征保存负值取绝对值后的结果，如 #ref(<tbl-mocnv-split2>) 所示。

#figure(
  align(center)[#table(
    columns: 3,
    align: (left,right,right,),
    table.header([], [seg1], [seg2],),
    table.hline(),
    [samp1], [1], [0],
    [samp2], [2], [1],
    [samp3], [1], [-2],
  )]
  , caption: [拷贝数数据示例。数据既可以为正（扩增区域），也可以为负（缺失区域）。]
  , kind: table
  )
<tbl-mocnv-split1>

#figure(
  align(center)[#table(
    columns: 5,
    align: (left,right,right,right,right,),
    table.header([], [seg1+], [seg1-], [seg2+], [seg2-],),
    table.hline(),
    [samp1], [1], [0], [0], [0],
    [samp2], [2], [0], [1], [0],
    [samp3], [1], [0], [0], [2],
  )]
  , caption: [将每一列拆分为代表拷贝数增加（+）的列和代表缺失（-）的列之后的示例拷贝数数据。该数据矩阵是非负的，因此适用于 NMF 算法。]
  , kind: table
  )
<tbl-mocnv-split2>

==== R 中的 NMF
<nmf-in-r>
CRAN 包 `NMF` 提供了许多 NMF 算法。下面的代码块演示了如何运行它：

```r
# Feature-normalize the data
x1.featnorm <- x1 / rowSums(x1)
x2.featnorm <- x2 / rowSums(x2)
x3.featnorm <- x3 / rowSums(x3)

# Normalize by each omics type's frobenius norm
x1.featnorm.frobnorm <- x1.featnorm / norm(as.matrix(x1.featnorm), type="F")
x2.featnorm.frobnorm <- x2.featnorm / norm(as.matrix(x2.featnorm), type="F")
x3.featnorm.frobnorm <- x3.featnorm / norm(as.matrix(x3.featnorm), type="F")

# Split the features of the CNV matrix into two non-negative features each
x3.featnorm.frobnorm.nonneg <- t(split_neg_columns(t(x3.featnorm.frobnorm)))

# run the nmf function from the NMF package
require(NMF)
```

```
## Warning: package 'NMF' was built under R version 4.0.2
```

```r
r.nmf <- nmf(t(rbind(x1.featnorm.frobnorm,
                     x2.featnorm.frobnorm,
                     x3.featnorm.frobnorm.nonneg)),
             2,
             method='Frobenius')

# exctract the H and W matrices from the nmf run result
nmf.h <- NMF::basis(r.nmf)
nmf.w <- NMF::coef(r.nmf)
nmfw <- t(nmf.w)
```

与 MFA 一样，我们可以通过查看 #ref(<fig-monmfscatterplot>) 中的散点图来考察 2 因子 NMF 将肿瘤划分为亚型的效果，该图由以下代码块生成：

```r
# create a dataframe with the H matrix and the CMS label (subtype)
nmf_df <- as.data.frame(nmf.h)
colnames(nmf_df) <- c("dim1", "dim2")
nmf_df$subtype <- factor(covariates[rownames(nmf_df),]$cms_label)

# create the scatter plot
ggplot2::ggplot(nmf_df, ggplot2::aes(x=dim1, y=dim2, color=subtype)) +
ggplot2::geom_point() +
ggplot2::ggtitle("Scatter plot of 2-component NMF for multi-omics integration")
```

#figure(image("../figures/monmfscatterplot-1.png", width: 50.0%),
  caption: [     NMF 利用两个成分创建了数据的解耦表示，基于从多组学数据中学习到的 NMF 因子，可以实现肿瘤亚型 CMS1 与 CMS3 之间的分离。   ]
)
<fig-monmfscatterplot>

#ref(<fig-monmfscatterplot>) 展示了 NMF 与 MFA（PCA）之间的一个重要差异：样本倾向于靠近 X 轴或 Y 轴分布，也就是说，每个样本往往只在其中一个因子上取值较高。这一点将在后文关于解耦性的小节中进一步讨论。

同样，如果我们选择使用多于两个的因子来运行 NMF，那么更有用的图可能是 #ref(<fig-monmfheatmap>) 中所示的热图，它由以下代码片段生成：

```r
pheatmap::pheatmap(t(nmf_df[,1:2]),
                   annotation_col = anno_col,
                   show_colnames=FALSE,
                   main="Heatmap of 2-component NMF")
```

#figure(image("../figures/monmfheatmap-1.png", width: 50.0%),
  caption: [     2 成分 NMF 因子的热图显示了肿瘤被划分为亚型聚类的可分性。当因子数扩展到两个以上、散点图变得不再实用时，这样的热图表示尤其有用。   ]
)
<fig-monmfheatmap>

#callout[
#strong[想了解更多吗？]

- 利用联合 NMF 揭示基因调控网络：Zhang S., Li Q., Liu J., Zhou X. J. (2011). A novel computational framework for simultaneous integration of multiple types of genomic data to identify microRNA-gene regulatory modules. #emph[Bioinformatics] 27, i401--i409. 10.1093/bioinformatics/btr206 https:\/\/www.ncbi.nlm.nih.gov/pmc/articles/PMC3117336/
- 用于癌症研究的联合 NMF：Zhang S., Liu C.-C., Li W., Shen H., Laird P. W., Zhou X. J. (2012). Discovery of multi-dimensional modules by integrative analysis of cancer genomic data. #emph[Nucleic Acids Res.] 40, 9379--9391. 10.1093/nar/gks725 https:\/\/www.ncbi.nlm.nih.gov/pmc/articles/PMC3479191/

]
=== iCluster
<icluster>
iCluster 对潜变量模型采用贝叶斯方法。在贝叶斯统计中，我们推断的是模型参数上的分布，而不是寻找单一的最大似然参数估计。在 iCluster 中，我们将数据建模为

$ X_(\( i \)) = W_(\( i \)) Z + epsilon.alt_i \, $

其中 $X_(\( i \))$ 是来自单个组学平台的数据矩阵，$W_(\( i \))$ 是模型参数，$Z$ 是潜变量矩阵，并且在不同的组学平台之间共享；而 $epsilon.alt_i$ 是一个“噪声”随机变量 $epsilon.alt tilde.op N \( 0 \, Psi \)$，其中 $Psi = d i a g \( psi_1 \, dots.h psi_M \)$ 为对角协方差矩阵。

#figure(image("../figures/icluster.png", width: 75.0%),
  caption: [     iCluster 模型示意图。每种组学数据类型都被分解为一个系数矩阵和一个共享的潜变量矩阵，再加上噪声。   ]
)
<fig-moiCluster>

请注意，在这种构造下，对于具有相同潜变量表示的样本，其组学测量值 $X$ 在高斯噪声范围内应当是相同的。此外，我们假设潜变量 $Z tilde.op N \( 0 \, I \)$ 服从高斯先验分布，这意味着我们假设 $X_(\( i \)) tilde.op N #scale(x: 120%, y: 120%)[\(] 0 \, W_(\( i \)) W_(\( i \))^T + Psi_(\( i \)) #scale(x: 120%, y: 120%)[\)]$。为了求得 $W$、$Z$ 和 $Psi$ 的合适取值，我们可以写出多元正态分布的对数似然函数并对其进行优化。对于均值为 $0$、协方差为 $Sigma$ 的多元正态分布，其对数似然函数为

$ ell = - 1 / 2 #scale(x: 240%, y: 240%)[\(] ln \( \| Sigma \| \) + X^T Sigma^(- 1) X + k ln \( 2 pi \) #scale(x: 240%, y: 240%)[\)] $

\(这其实就是一个多元高斯分布概率密度函数的对数)。对于多组学 iCluster 的情形，我们有 $X = #scale(x: 120%, y: 120%)[\(] X_(\( 1 \)) \, dots.h \, X_(\( L \)) #scale(x: 120%, y: 120%)[\)]^T$、$W = #scale(x: 120%, y: 120%)[\(] W_(\( 1 \)) \, dots.h \, W_(\( L \)) #scale(x: 120%, y: 120%)[\)]^T$，其中 $X$ 是一个以 $0$ 为均值、$Sigma = W W^T + Psi$ 为协方差的多元正态分布。因此，iCluster 模型的对数似然函数为：

$ ell_(i C) \( W \, Sigma \) = - 1 / 2 #scale(x: 240%, y: 240%)[\(] sum_(i = 1)^L ln \( \| Sigma \| \) + X^T Sigma^(- 1) X + p_i ln \( 2 pi \) #scale(x: 240%, y: 240%)[\)] $

其中 $p_i$ 是组学数据类型 $i$ 中的特征数目。由于该模型的参数个数通常多于我们拥有的样本数，我们需要借助正则化，迫使模型使用比其可支配的更少的参数。iCluster 采用 Lasso 正则化，即直接对参数的绝对值施加惩罚。也就是说，我们不再优化 $ell_(i C) \( W \, Sigma \)$，而是优化正则化后的对数似然：

$ ell = ell_(i C) \( W \, Sigma \) - lambda parallel W parallel_1 . $

参数 $lambda$ 的作用就像一个旋钮，用于在更好的模型拟合（更高的对数似然）与更稀疏的模型——即更多的 $w_(i j)$ 被设为 $0$——之间权衡取舍，后者得到的模型泛化能力更好，也更易于解释。

为了求解这一问题，iCluster 采用了期望最大化（EM）算法。其完整细节超出了本书的范围，我们在此只给出一个简要的概述。EM 算法背后的直觉可以看作 k-means 聚类算法（第 4 章）的一个更一般的情形。基本的 #strong[EM 算法]如下。

- 初始化 $W$ 和 $Psi$。
- #strong[重复以下步骤，直到 $W$、$Psi$ 收敛]
  - E 步：在给定 $W$ 和 $Psi$ 的当前估计值以及数据 $X$ 的条件下，计算 $Z$ 的期望值。
  - M 步：基于 $Z$ 的当前估计值和数据 $X$，计算参数 $W$ 和 $Psi$ 的极大似然估计。

==== iCluster+：iCluster 的扩展
<icluster-extending-icluster>
iCluster+ 是 iCluster 框架的扩展，它允许各组学数据类型来自高斯分布以外的其他分布。对于经过对数变换并中心化的基因表达数据来说，正态分布是一个很好的假设；但对于二元突变数据或拷贝数变异数据而言，它却是一个糟糕的模型——拷贝数变异在杂合性/纯合性缺失或扩增时通常取值 $\( - 2 \, 1 \, 0 \, 1 \, 2 \)$。iCluster+ 允许不同的 $X$ 服从不同的分布：

- 对于二元突变数据，$X$ 取自一个多元二项分布
- 对于正态的连续型数据，$X$ 取自一个多元高斯分布
- 对于拷贝数变异，$X$ 取自一个多项分布
- 对于计数数据，$X$ 服从泊松分布。

这样，iCluster+ 使我们能够显式地对不同组学数据类型的分布假设进行建模，并充分发挥贝叶斯推断的优势。

iCluster 和 iCluster+ 都使用了复杂的贝叶斯推断算法（iCluster 使用 EM 算法，iCluster+ 使用 Metropolis-Hastings MCMC），这意味着它们无法轻松地扩展到大规模数据。因此，建议在将数据输入算法之前，先把特征筛选到可处理的规模。"可处理"数据的具体大小取决于你的硬件，但根据经验，维度在数千量级是没有问题的，而达到数万量级时可能会太慢。

==== 运行 iCluster+
<running-icluster>
iCluster+ 可以通过 Bioconductor 包 `iClusterPlus` 获得。下面的代码片段演示了如何使用两个成分来运行它：

```r
# run the iClusterPlus function
r.icluster <- iClusterPlus::iClusterPlus(
  t(x1), # Providing each omics type
  t(x2),
  t(x3),
  type=c("gaussian", "binomial", "multinomial"), # Providing the distributions
  K=2, # provide the number of factors to learn
  alpha=c(1,1,1), # as well as other model parameters
  lambda=c(.03,.03,.03))

# extract the H and W matrices from the run result
# here, we refer to H as z, to keep with iCluster terminology
icluster.z <- r.icluster$meanZ
rownames(icluster.z) <- rownames(covariates) # fix the row names
icluster.ws <- r.icluster$beta

# construct a dataframe with the H matrix (z) and the cancer subtypes
# for later plotting
icp_df <- as.data.frame(icluster.z)
colnames(icp_df) <- c("dim1", "dim2")
rownames(icp_df) <- colnames(x1)
icp_df$subtype <- factor(covariates[rownames(icp_df),]$cms_label)
```

与其他方法一样，我们通过查看 #ref(<fig-moiclusterplusscatter>) 中的散点图和 #ref(<fig-moiclusterplusheatmap>) 中的热图来检查 iCluster 的结果。两幅图都表明，iCluster 学到的两个因子几乎能完美地区分两种亚型的肿瘤。

#figure(image("../figures/moiclusterplusscatter-1.png", width: 50.0%),
  caption: [     iCluster+ 学习到的因子可用于区分肿瘤亚型 CMS1 和 CMS3。   ]
)
<fig-moiclusterplusscatter>

#figure(image("../figures/moiclusterplusheatmap-1.png", width: 50.0%),
  caption: [     以热图形式展示的 iCluster+ 因子能很好地将肿瘤按其亚型分开。   ]
)
<fig-moiclusterplusheatmap>

#callout[
#strong[想了解更多吗？]

- 阅读 iCluster 的原始论文：Shen R., Olshen A. B., Ladanyi M. (2009). Integrative clustering of multiple genomic data types using a joint latent variable model with application to breast and lung cancer subtype analysis. #emph[Bioinformatics] 25, 2906--2912. 10.1093/bioinformatics/btp543 https:\/\/www.ncbi.nlm.nih.gov/pmc/articles/PMC2800366/
- 阅读 iClusterPlus 的原始论文（即 iCluster 的扩展）：Shen R., Mo Q., Schultz N., Seshan V. E., Olshen A. B., Huse J., et al.~(2012). Integrative subtype discovery in glioblastoma using iCluster. #emph[PLoS ONE] 7:e35236. 10.1371/journal.pone.0035236 https:\/\/www.ncbi.nlm.nih.gov/pmc/articles/PMC3335101/
- 进一步了解用于模型正则化的 LASSO：Tibshirani, R. (1996). Regression shrinkage and selection via the lasso. #emph[J. Royal. Statist. Soc B.], Vol. 58, No.~1, pages 267-288: http:\/\/www-stat.stanford.edu/%7Etibs/lasso/lasso.pdf
- 进一步了解 EM 算法：Dempster, A. P., et al.~Maximum likelihood from incomplete data via the EM algorithm. #emph[Journal of the Royal Statistical Society. Series B (Methodological)], vol.~39, no. 1, 1977, pp.~1--38. JSTOR, JSTOR: http:\/\/www.jstor.org/stable/2984875
- 阅读有关 MCMC 算法的文献：Hastings, W.K. (1970). Monte Carlo sampling methods using Markov chains and their applications. #emph[Biometrika.] 57 (1): 97--109. doi:10.1093/biomet/57.1.97：https:\/\/www.jstor.org/stable/2334940

]
== 利用潜在因子进行聚类
<clustering-using-latent-factors>
聚类是生物学研究中一种常见的分析。在癌症研究中，聚类往往很有意义，因为人们希望找到行为相似的肿瘤群体（簇），即具有相似的风险和/或对相同的药物产生响应。PCA 是聚类分析中常见的一个步骤，因此很容易看出，上述各种潜变量模型都可以作为聚类之前有用的预处理步骤。在下面的示例中，我们将使用上一节中的算法在来自 TCGA 的结直肠癌肿瘤数据集上推断得到的潜变量。有关聚类的更完整的介绍，参见 #ref(<sec-unsupervisedLearning>)。

=== One-hot 聚类
<one-hot-clustering>
针对 NMF 数据的一种特定聚类方法是假设每个样本由单一组分驱动，也就是说，簇的数目 $K$ 与模型中潜变量的数目相同，并且每个样本可以与其中一个组分相关联。我们根据对每个样本影响最大的潜变量为其分配簇标签。上文的 #ref(<fig-monmfheatmap>)（2 组分 NMF 的热图）展示了由 Joint NMF 得到的 72 个肿瘤在两个潜变量上的取值。

其中两行是两个潜变量，各列是 72 个肿瘤。我们可以观察到，大多数肿瘤确实主要由其中一个因子驱动，而不是两个因子的组合。我们可以据此根据每个肿瘤的主导因子为其分配簇标签，具体做法见下面的代码片段，该片段还生成了 #ref(<fig-moNMFClustering>) 中的热图。

```r
# one-hot clustering in one line of code:
# assign each sample the cluster according to its dominant NMF factor
# easily accessible using the max.col function
nmf.clusters <- max.col(nmf.h)
names(nmf.clusters) <- rownames(nmf.h)

# create an annotation data frame indicating the NMF one-hot clusters
# as well as the cancer subtypes, for the heatmap plot below
anno_nmf_cl <- data.frame(
  nmf.cluster=factor(nmf.clusters),
  cms.subtype=factor(covariates[rownames(nmf.h),]$cms_label)
)

# generate the plot
pheatmap::pheatmap(t(nmf.h[order(nmf.clusters),]),
  cluster_cols=FALSE, cluster_rows=FALSE,
  annotation_col = anno_nmf_cl,
  show_colnames = FALSE,border_color=NA,
  main="Joint NMF factors\nwith clusters and molecular subtypes")
```

#figure(image("../figures/moNMFClustering-1.png", width: 50.0%),
  caption: [     带簇与分子亚型的 Joint NMF 因子。One-hot 聚类为每个维度分配一个簇，每个样本根据其主导组分被分配到某个簇。这些簇在很大程度上重现了 CMS 亚型。   ]
)
<fig-moNMFClustering>

可以看到，通过将 One-hot 聚类与 Joint NMF 结合使用，我们能够在数据中找到两个簇，它们与肿瘤的分子亚型相当吻合。

One-hot 聚类方法并不太适用于上文讨论的其他方法，即 iCluster 和 MFA。那些方法产生的潜变量可能取负值，而且就 iCluster 而言，其潜变量还会呈多元高斯分布的形状。因此，为它们选出一个“主导因子”并非易事。对于各种 NMF 变体来说，这是分配簇的一种非常常见的方式。

=== K-means 聚类
<k-means-clustering>
K-means 聚类已在 #ref(<sec-unsupervisedLearning>) 中介绍过。简而言之，k-means 是 EM 算法的一个特例，而 iCluster 最初正是被构想为 K-means 从二元簇分配到实值潜变量的扩展。顾名思义，iCluster 算法要求在推断步骤之后对其潜变量应用 K-means 聚类。下面的代码片段展示了如何从 iCluster 的结果中提取 K-means 簇，并生成 #ref(<fig-moiClusterHeatmap>) 中的热图，该热图显示了这些簇与癌症亚型的吻合程度。

```r
# use the kmeans function to cluster the iCluster H matrix (here, z)
# using 2 as the number of clusters.
icluster.clusters <- kmeans(icluster.z, 2)$cluster
names(icluster.clusters) <- rownames(icluster.z)

# create an annotation dataframe for the heatmap plot
# containing the kmeans cluster assignments and the cancer subtypes
anno_icluster_cl <- data.frame(
  iCluster=factor(icluster.clusters),
  cms.subtype=factor(covariates$cms_label))

# generate the figure
pheatmap::pheatmap(
  t(icluster.z[order(icluster.clusters),]), # order z by the kmeans clusters
  cluster_cols=FALSE, # use cluster_cols and cluster_rows=FALSE
  cluster_rows=FALSE, # as we want the ordering by k-means clusters to hold
  show_colnames = FALSE,border_color=NA,
  annotation_col = anno_icluster_cl,
  main="iCluster factors\nwith clusters and molecular subtypes")
```

#figure(image("../figures/moiClusterHeatmap-1.png", width: 50.0%),
  caption: [     对 iCluster+ 因子进行 K-means 聚类在很大程度上重现了 CMS 亚型。   ]
)
<fig-moiClusterHeatmap>

这展示了 iClusterPlus 基于多组学数据找到与分子亚型相对应的簇的能力。

== 潜因子的生物学解释
<biological-interpretation-of-latent-factors>
=== 检查载荷向量中的特征权重
<inspection-of-feature-weights-in-loading-vectors>
在生物学背景下解释潜因子，最直接的方法就是查看与之相关的系数。上文介绍的潜变量模型都采用线性形式 $X approx W H$，其中 $W$ 是一个因子矩阵，其系数将每个潜变量与 $L$ 个原始多组学数据矩阵中的各个特征关联起来。通过考察这些系数，我们可以了解哪些多组学特征受到协同调控。下面的代码片段生成了 #ref(<fig-moNMFHeatmap>)，其中展示了上述 Joint NMF 分析的系数：

```r
# create an annotation dataframe for the heatmap
# for each feature, indicating its omics-type
data_anno <- data.frame(
  omics=c(rep('expression',dim(x1)[1]),
          rep('mut',dim(x2)[1]),
          rep('cnv',dim(x3.featnorm.frobnorm.nonneg)[1])))
rownames(data_anno) <- c(rownames(x1),
                         paste0("mut:", rownames(x2)),
                         rownames(x3.featnorm.frobnorm.nonneg))
rownames(nmfw) <- rownames(data_anno)

# generate the heat map
pheatmap::pheatmap(nmfw,
                   cluster_cols = FALSE,
                   annotation_row = data_anno,
                   main="NMF coefficients",
                   clustering_distance_rows = "manhattan",
                   fontsize_row = 1)
```

#figure(image("../figures/moNMFHeatmap-1.png", width: 50.0%),
  caption: [     热图，展示多组学数据（基因表达、拷贝数变异和突变）的输入特征与 JNMF 因子之间的关联。基因表达特征在两个因子中均占主导地位，而拷贝数和突变各自主要只影响其中一个因子。   ]
)
<fig-moNMFHeatmap>

检查上面热图中的因子系数可以发现，Joint NMF 找到了两个近乎正交的非负因子。其中一个因子与 HOXC11、ZIC5 和 XIRP1 基因的高表达、BRAF、PCDHGA6 和 DNAH5 基因的频繁突变，以及 18q12.2 细胞带的缺失和 8p21.1 细胞带的扩增相关。另一个因子则与 SOX1 基因的高表达、APC、KRAS 和 TP53 基因中更频繁的突变相关，并与一些 CNV 存在弱关联。

==== 解耦表示
<disentangled-representations>
上面展示的这一性质——每个特征主要只与单个因子相关联——被称为 #emph[解耦性（disentangledness）]，也就是说，它会得到 #emph[解耦的（disentangled）] 潜变量表示，因为改变一个输入特征只会影响单个潜变量。这一性质非常理想，因为它极大地简化了对模块的生物学解释。在这里，我们得到了两个模块，其中包含一组共同出现的分子签名，值得深入研究这些不同的组学特征之间相互关联的机制。正因如此，NMF 如今在计算生物学中被广泛使用。

=== 利用富集分析解读因子
<making-sense-of-factors-using-enrichment-analysis>
为了研究驱动肿瘤间差异的致癌过程，我们可以借助生物学先验知识，寻找驱动某些肿瘤的基因与参与已知生物学过程的基因之间的重叠。

==== 富集分析
<enrichment-analysis>
近几十年的基因组学研究揭示了基因相互协作、共同行使生物学功能的诸多方式。这些工作为基因、成组的基因以及它们所行使的不同功能提供了丰富的注释。此类注释的例子包括 Gene Ontology Consortium 的 #emph[GO 术语] \(Ashburner et al. 2000; Consortium 2017)、#emph[Reactome 通路数据库] \(Fabregat et al. 2018)，以及 #emph[Kyoto Encyclopaedia of Genes and Genomes] \(Kanehisa et al. 2017)。这些资源以及其他类似资源发布了所谓的 #emph[基因集] 或 #emph[通路] 列表，即已知会在某种生物学功能中协同运作的基因集合，例如蛋白质合成、DNA 错配修复、细胞黏附等许多其他功能。基因集富集分析是一种方法，用于在我们发现的感兴趣基因（例如它们与某种肿瘤类型相关）与上文讨论的先验基因集之间寻找重叠。

在解读潜在因子含义时，我们要问的问题是：驱动某个潜在因子取值的基因（即因子系数最高的那些基因）是否也属于某些有意义的已注释基因集，以及这种重叠是否大于随机情况下的预期。如果总共有 $N$ 个基因，其中 $K$ 个属于某个基因集，那么与某个潜在因子相关的 $n$ 个基因中有 $k$ 个也与该基因集相关的概率由超几何分布给出：

$ P \( k \) = frac(binom(K, k) - binom(N - K, n - k), binom(N, n)) . $

#strong[超几何检验]（hypergeometric test）使用超几何分布来评估属于某一基因集的基因出现在潜因子中的统计显著性。零假设是基因集中的基因与潜因子中的基因之间不存在关联。在检验基因集的基因在潜因子中是否过度代表时，超几何检验的 P 值即为在潜因子中得到来自某一基因集的 $k$ 个或更多基因的概率

$ p = sum_(i = k)^K P \( k = i \) . $

超几何富集检验也被称为 #emph[Fisher 单侧精确检验]。通过这种方式，我们可以确定与某个因子相关联的基因是否显著地（超出随机水平）与参与某一生物学过程的基因发生重叠。由于我们通常会检验许多基因集，因此还需要进行多重检验校正，例如 Benjamini-Hochberg 校正（参见第 3 章，多重检验校正）。

==== R 语言示例
<example-in-r>
在 R 中，我们可以使用 `enrichR` 包来进行这一分析，该包使我们能够访问许多基因集库。在下面的示例中，我们将根据这些基因的表达值对因子的贡献，找出优先与 NMF 因子 1 或 NMF 因子 2 相关联的基因。然后，我们将使用 `enrichR` 来查询可能与之重叠的 Gene Ontology 术语：

```r
require(enrichR)

# select genes associated preferentially with each factor
# by their relative loading in the W matrix
genes.factor.1 <- names(which(nmfw[1:dim(x1)[1],1] > nmfw[1:dim(x1)[1],2]))
genes.factor.2 <- names(which(nmfw[1:dim(x1)[1],1] < nmfw[1:dim(x1)[1],2]))

# call the enrichr function to find gene sets enriched
# in each latent factor in the GO Biological Processes 2018 library
go.factor.1 <- enrichR::enrichr(genes.factor.1,
                                databases = c("GO_Biological_Process_2018")
                                )$GO_Biological_Process_2018
go.factor.2 <- enrichR::enrichr(genes.factor.2,
                                databases = c("GO_Biological_Process_2018")
                                )$GO_Biological_Process_2018
```

与 NMF 因子 2 相关的排名靠前的 GO 术语如 #ref(<tbl-monmf-goterms>) 所示：

#figure(
  align(center)[#table(
    columns: (15%, 45%, 40%),
    align: (left,right,right,),
    table.header([术语], [校正后 P 值], [综合得分],),
    table.hline(),
    [核转录 mRNA 分解代谢过程（GO:0000956）], [0], [207.7403],
    [rRNA 代谢过程（GO:0016072）], [0], [161.4781],
    [核转录 mRNA 分解代谢过程，无义介导的降解（GO:0000184）], [0], [220.4298],
  )]
  , caption: [与 NMF 因子 2 相关的 GO 术语]
  , kind: table
  )
<tbl-monmf-goterms>

=== 利用额外协变量进行解释
<interpretation-using-additional-covariates>
为潜变量赋予生物学意义的另一种方法，是将它们与我们可能掌握的关于样本的其他协变量进行关联分析。在我们的示例中，这些结直肠癌肿瘤还通过一种外部检测（通常基于 PCR）确定了微卫星不稳定性（MSI）状态。通过考察潜变量取值与肿瘤 MSI 状态之间的关系，我们或许会发现，所学到的潜因子与该状态相关。下面的代码片段演示了如何对此进行探究，即生成 #ref(<fig-moNMFClinicalCovariates>) 和 #ref(<fig-moNMFClinicalCovariates2>)：

```r
# create a data frame holding covariates (age, gender, MSI status)
a <- data.frame(age=covariates$age,
                gender=as.numeric(covariates$gender),
                msi=covariates$msi)
```

```
## Warning in data.frame(age = covariates$age, gender =
## as.numeric(covariates$gender), : NAs introduced by coercion
```

```r
b <- nmf.h
colnames(b) <- c('factor1', 'factor2')

# concatenate the covariate dataframe with the H matrix
cov_factor <- cbind(a,b)

# generate the figure
ggplot2::ggplot(cov_factor, ggplot2::aes(x=msi, y=factor1, group=msi)) +
  ggplot2::geom_boxplot() +
  ggplot2::ggtitle("NMF factor 1 microsatellite instability")
```

#figure(image("../figures/moNMFClinicalCovariates-1.png", width: 50.0%),
  caption: [     箱线图，展示 MSI/MSS 状态分布与 NMF 因子 1 的取值。   ]
)
<fig-moNMFClinicalCovariates>

```r
ggplot2::ggplot(cov_factor, ggplot2::aes(x=msi, y=factor2, group=msi)) +
  ggplot2::geom_boxplot() +
  ggplot2::ggtitle("NMF factor 2 and microsatellite instability")
```

#figure(image("../figures/moNMFClinicalCovariates2-1.png", width: 50.0%),
  caption: [     箱线图，展示 MSI/MSS 状态分布与 NMF 因子 2 的取值。   ]
)
<fig-moNMFClinicalCovariates2>

#ref(<fig-moNMFClinicalCovariates>) 和 #ref(<fig-moNMFClinicalCovariates2>) 表明，NMF 因子 1 和 NMF 因子 2 的取值可依据肿瘤的 MSI 或 MSS（微卫星稳定性）状态区分开来。

== 习题
<exercises>
=== 矩阵分解方法
<matrix-factorization-methods>
+ 找出与 iCluster 和 MFA 因子相关联的特征，并对特征权重进行可视化。\[难度：#strong[初级]\]

+ 像 MFA 中那样用各数据矩阵的 $lambda_1$ 对其进行归一化，是假定我们希望在下游分析中赋予每种数据类型相同的重要性。这自然引出一种推广，即可以对不同数据类型赋予不同的权重。请给出加权 MFA（weighted-MFA）的一种实现，使不同数据类型可以被赋予各自的权重。\[难度：#strong[中级]\]

+ 为了在可能取负值的数据上使用 NMF 算法，我们需要把每个特征拆分成两个新特征，一个对应正值，一个对应负值。请实现下面的函数，并确认其中包含的测试不会失败：\[难度：#strong[中级/高级]\]

```r
# Implement this function
split_neg_columns <- function(x) {
    # your code here
}

# a test that shows the function above works
test_split_neg_columns <- function() {
    input <- as.data.frame(cbind(c(1,2,1),c(0,1,-2)))
    output <- as.data.frame(cbind(c(1,2,1), c(0,0,0), c(0,1,0), c(0,0,2)))
    stopifnot(all(output == split_neg_columns(input)))
}

# run the test to verify your solution
test_split_neg_columns()
```

#callout[
#set enum(numbering: "1.", start: 4)
+ iCluster+ 算法有一些参数，可以对其进行调节以获得最佳性能。`iClusterPlus` 包提供了一个方法 `iClusterPlus::tune.iClusterPlus`，可基于贝叶斯信息准则（BIC）自动完成这一调节。请在上面示例所用的数据上运行该方法，找出最优的 lambda 和 alpha 值。\[难度：#strong[初级/中级]\]
]

=== 利用潜因子进行聚类
<clustering-using-latent-factors-1>
+ 为什么 one-hot 聚类更适合 NMF，而不太适合 iCluster？\[难度：#strong[中级]\]

+ 与 NMF 结合使用时，哪种聚类算法能产生更好的结果——K-means 还是 one-hot 聚类？你认为原因是什么？\[难度：#strong[中级/高级]\]

=== 潜在因子的生物学解释
<biological-interpretation-of-latent-factors-1>
+ 这些肿瘤元数据中的另一个协变量是它们的 #emph[CpG 岛甲基化表型]（CIMP）。这是一部分结直肠癌所携带的表型，其特征是启动子 CpG 岛位点的高甲基化，从而导致某些肿瘤抑制基因失活。这一表型同样通过外部检测来测定。在所介绍的多组学方法中，是否有方法能找到与肿瘤 CIMP 表型相关的潜变量？\[难度：#strong[初级/中级]\]

+ MFA 能给出解耦表示吗？`iCluster` 能给出解耦表示吗？你认为原因是什么？\[难度：#strong[高级]\]

+ #ref(<fig-moNMFClinicalCovariates>) 和 #ref(<fig-moNMFClinicalCovariates2>) 表明，MSI/MSS 肿瘤在 NMF 因子 1 和 2 上具有不同的取值。哪个 NMF 因子与微卫星不稳定性相关？\[难度：#strong[初级]\]

+ 微卫星不稳定性（MSI）与高突变肿瘤相关。如 #ref(<fig-momutationsHeatmap>) 所示，其中一个亚型的肿瘤所带突变显著多于另一个亚型。那是哪个亚型？哪个 NMF 因子与该亚型相关？哪个 NMF 因子与 MSI 相关？\[难度：#strong[高级]\]
