#import "../template.typ": *

= 第 8 章　高通量计数数据与广义线性模型


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/xkcd-1725-linear_regression_2x.png", width: 45%))
]


生物技术中的许多测量设备都基于对分子的大规模并行抽样与计数。一个例子是高通量 DNA 测序。它的应用大致可分为两大类数据输出：第一类中，我们感兴趣的输出是序列本身，或许还包括它们的多态性，或与之前见过的其他序列之间的差异。第二类中，序列本身已或多或少被充分了解（比如说，我们已有组装完善且注释完整的基因组），我们关注的是不同序列区域在样品中的丰度。


例如，在 #strong[RNA-Seq]; #raw("( Ozsolak and Milos 2011 )"); 中，我们对一群细胞或一个组织中存在的 RNA 分子进行测序。


在 #strong[ChIP-Seq]; 中，我们对与特定 DNA 结合蛋白结合的 DNA 区域进行测序（通过免疫沉淀来选择）；在 #strong[RIP-Seq]; 中，测序的是与特定 RNA 结合蛋白结合的 RNA 分子或其片段；在 #strong[DNA-Seq]; 中，我们对基因组 DNA 进行测序，关注遗传变异在异质性细胞群体中的普遍程度，例如肿瘤的克隆组成。在高通量染色质构象捕获（#strong[HiC];）中，我们的目标是绘制 DNA 的三维空间排布；在#strong[遗传筛选];中（例如使用 RNAi 或 CRISPR-Cas9 文库进行扰动，并用高通量测序作为读出手段），我们关注的是基因敲低、敲除或修饰后细胞的增殖或存活情况。在微生物组分析中，我们研究复杂微生物栖息地中不同微生物物种的丰度。


理想情况下，我们或许希望对样品中#emph[所有];感兴趣的分子进行测序和计数。但一般来说这并不可行：生化流程并非 100% 高效，一些分子或中间产物会在过程中丢失。而且，这往往也并非必要。实际上，我们测序和计数的是一个#emph[统计样本];。样本量取决于所测序列池的复杂程度，可以从数万到数十亿不等。数据的这种#emph[抽样];性质在分析时非常重要。我们希望抽样具有足够的代表性，以便我们能够识别出有趣的趋势和模式。


== 8.1　本章目标


在本章中，我们将熟悉 RNA-Seq 等高通量测序应用中的计数数据。我们将理解并建模这些数据背后的抽样过程，从而对数据做出解释。我们的主要目标是检测并量化来自不同条件（比如#emph[未处理];与#emph[处理];）的样本之间的系统性变化，这里的任务是把这类系统性变化与同一条件内的抽样变异和实验波动区分开来。为此，我们还需要掌握一组必要的统计学概念和工具：


- 多因子设计、线性模型与方差分析
- 广义线性模型
- 稳健性与离群值检测
- 收缩估计


事实上，这些概念的应用范围要广泛得多：它们也可以应用于其他类型的数据，即我们希望在含噪数据中检测出作为某个实验协变量的函数的差异。特别地，广义线性模型的框架相当抽象和通用，但这带来的好处是它可以适配到许多不同的数据类型上，这样我们无需重复造轮子，而是可以立即享用一系列相关的工具和诊断方法。


作为额外的收获，我们还将考察一些数据变换，它们使数据能够适用于无监督方法（例如我们在第 5 章和第 7 章中看到的方法），并使数据更易于可视化。


== 8.2　一些核心概念


在开始之前，我们先明确几个关键术语。


- 测序文库（sequencing library）是作为测序仪输入的 DNA 分子的集合。
- 片段（fragments）是指被测序的分子。由于目前应用最广泛的技术#footnote[参见 #link("https://www.illumina.com/techniques/sequencing.html")[https:\/\/www.illumina.com/techniques/sequencing.html];];只能处理长度约为 300–1000 个核苷酸的分子，因此需要将（通常更长的）目标 DNA 或 cDNA 分子打断来获得这些片段。
- 读段（read）是从一个片段得到的序列。在现有技术下，读段并不覆盖整个片段，而只覆盖片段的一端或两端，且每一端的读段长度最多约为 150 个核苷酸。


在测序和计数之间，有一个重要的#emph[聚合];（aggregation）或聚类步骤，它把属于同一类的序列归并到一起：例如，属于同一个基因的所有读段（在 RNA-Seq 中），或属于同一个结合区域的所有读段（ChIP-Seq）。实现这一步有多种方法，也需要做出一些选择，具体取决于实验的目的#footnote[对于任何具体的应用，最好查阅近期文献，以确定最合适的方法和选择。];。这些方法包括显式比对或基于哈希的参考序列映射#footnote[例如，在 RNA-Seq 的情况下，就是基因组及其转录本的注释信息。];，以及不依赖参考序列、基于序列相似性的读段聚类——尤其是在没有明显参考序列的情况下，例如宏基因组学或宏转录组学。我们还需要决定是分别考虑不同的等位基因或异构体，还是把它们合并成一个等价类。为简单起见，本章将用#emph[基因];一词来指代这些操作性聚合单元，尽管它们在不同应用中可以是不同的东西。


== 8.3　计数数据


我们来加载一个示例数据集。它存放在实验数据包 #strong[#link("https://bioconductor.org/packages/pasilla/")[pasilla];]; 中。


```r
fn = system.file("extdata", "pasilla_gene_counts.tsv",
                  package = "pasilla", mustWork = TRUE)
counts = as.matrix(read.csv(fn, sep = "\t", row.names = "gene_id"))
```


数据以矩形表格的形式存储在一个制表符分隔的文件中，我们已将其读入矩阵 #raw("counts");。


```r
dim(counts)
```


```
[1] 14599     7
```


```r
counts[ 2000+(0:3), ]
```


```
            untreated1 untreated2 untreated3 untreated4 treated1 treated2
FBgn0020369       3387       4295       1315       1853     4884     2133
FBgn0020370       3186       4305       1824       2094     3525     1973
FBgn0020371          1          0          1          1        1        0
FBgn0020372         38         84         29         28       63       28
            treated3
FBgn0020369     2165
FBgn0020370     2120
FBgn0020371        0
FBgn0020372       27
```


该矩阵记录了每个样本中每个基因观测到的读段数目。我们称之为#strong[计数表];（count table）。它有 14599 行，对应各个基因，7 列，对应各个样本。从文件加载数据时，一个合理的检查方法是打印出部分数据，而且最好不仅查看开头，还要在中间某个随机位置查看，就像我们上面所做的那样。


该表是一个整数矩阵：矩阵第 $i$ 行、第 $j$ 列的值表示在样本 $j$ 中有多少读段被比对到了基因 $i$。本章讨论的统计抽样模型依赖于这样一个事实：这些值是测序读段的直接“原始”计数——而不是某种派生量，例如归一化计数、覆盖的碱基对数目等；否则只会得到毫无意义的结果。


=== 8.3.1　计数数据带来的挑战


对于这样的计数数据，我们需要克服哪些挑战？


- 数据的动态范围很大，从零一直到数百万。在动态范围的不同区段，数据的方差乃至更一般的分布形状都差异很大。我们需要考虑这种现象，即所谓的#strong[异方差性];（heteroskedasticity）。
- 数据是非负整数，其分布不对称——因此正态分布或对数正态分布模型可能拟合得很差。
- 我们需要理解这些系统性的抽样偏差，并对其进行校正。容易混淆的是，这一步通常被称为#strong[标准化];（normalization）。例如，实验的总测序深度（即使某个基因在两个文库中的真实丰度相同，我们预期它得到的读段数量也会随测序读段总数的不同而不同），或者不同的抽样概率（即使同一生物样本中两个基因的真实丰度相同，如果它们的生物物理性质不同——例如长度、GC 含量、二级结构、结合伙伴——我们预期它们得到的读段数量也会不同）。
- 我们需要理解抽样的随机性质，以及其他随机性的实验变异来源。对于包含大量生物样本的研究来说，这通常比较简单直接，我们甚至可以借助基于重抽样或置换的方法。然而，对于设计好的实验而言，样本量往往有限。


例如，在 pasilla 数据中，#emph[未处理];条件有 4 个重复样本，#emph[处理];条件有 3 个重复样本。这意味着基于重抽样或置换的方法将不具备足够的功效。要继续下去，我们就需要做出分布假设。从本质上讲，这类假设的作用在于：让我们能够仅凭少数几个分布参数，计算出分布尾部稀有事件（即异常高或异常低的计数值）的概率。


- 但即便如此，这往往还不够，尤其是离散参数的估计 #super[4]; 在样本量较小时会很困难。在这种情况下，我们需要做出进一步的假设，例如位置相近的基因也具有相近的离散程度。这被称为基因间的信息共享，我们将在 8.10.1 节 .


=== 8.3.2　RNA-Seq：基因结构、剪接和异构体怎么办？


真核生物的基因十分复杂：大多数基因由多个外显子组成，mRNA 是通过一种称为剪接的过程将外显子串联而成的。可变剪接以及转录起始位点和终止位点的多种可能选择，使得同一个基因位点能够产生多种不同的异构体。利用高通量测序可以检测转录本的异构体结构；根据特定异构体所特有的片段，还可以检测异构体特异性的丰度。然而，目前的 RNA-Seq 数据只能提供完整长度异构体的相对较短的片段，因此要组装并解析完整长度的异构体结构及其丰度往往比较困难#raw("( Steijger et al. 2013 )");。正因如此，一些目标更为保守、只做局部判断（例如某个外显子是否被包含）的方法被提了出来#raw("( Anders et al. 2012 )");，而且这些方法可能更加稳健。我们可以期待未来的技术将能够对完整长度的转录本进行测序。


== 8.4　对计数数据建模


=== 8.4.1　离散度


考虑一个测序文库，其中含有对应于基因 1 的 $n_1$ 个片段、基因 2 的 $n_2$ 个片段，依此类推，文库总大小为 $n = n_1 + n_2 + dots.h.c$。我们将该文库用于测序，并确定随机抽取的 $r$ 个片段的身份。观察这些数量的数量级，可以带来一个令人欣慰的简化：


- 基因的数目为数万；
- $n$ 的值取决于用于制备的细胞数量，但对于 bulk RNA-Seq 而言，它会达到数十亿甚至数万亿；
- 读段数 $r$ 通常为千万量级，因此远小于 $n$。


由此我们可以得出结论：某条给定读段比对到第 $i^(upright("th"))$ 个基因的概率为 $p_i = n_i \/ n$，且这与其他所有读段的结果基本无关。因此，我们可以用泊松分布对基因 $i$ 的读段数建模，其中泊松过程的#emph[速率];是 $p_i$（第 $i^(upright("th"))$ 个基因片段的初始比例）与 $r$ 的乘积，即：$lambda_i = r p_i$。


在实践中，我们通常并不关心对单个文库内部读段计数的建模，而是关心比较不同文库之间的计数。也就是说，我们想知道在不同生物学条件之间——比如同一细胞系是否经过药物处理——观察到的差异是否大于“偶然”所能解释的程度，即大于我们在生物学重复之间也可能预期出现的差异。经验表明，重复实验的变异比泊松分布所预测的更大。直观地说，发生的情况是 $p_i$ 因而还有 $lambda_i$ 即使在生物学重复之间也会变动：也许细胞生长的温度略有不同，或者加入的药物量有几个百分点的波动，或者孵育时间稍长。为了考虑这一点，我们需要在其上再增加一层建模。我们在第 4 章已经见过层次模型和混合模型。事实证明，#strong[gamma-泊松];分布（又称负二项分布）符合我们的建模需求。该分布不是只有一个 $lambda$——它同时代表均值和方差——而是有两个参数。原则上，每个基因的这两个参数可以不同，我们稍后会回到如何从数据中估计它们的问题。


=== 8.4.2　标准化


通常，数据生成过程会受到一些系统性偏差的影响，值得将其考虑在内。遗憾的是，分析的这一方面通常被称为#strong[标准化];（normalization），尽管这个术语有误导性：它与正态分布、向量空间中的范数或法向量毫无关系。确切地说，我们的目标是识别系统性偏差的性质并估计其大小，然后在基于模型的数据分析中将其考虑在内。


最重要的系统性偏差来源于每个样本测序读段总数的差异。如果一个文库的读段数比另一个多，那么在其他条件相同的情况下，我们可以假设各计数之间成比例，比例因子为 $s$。一个朴素的做法是，直接用所有基因计数之和作为每个样本 $s$ 的一个不错的估计。然而，事实证明我们可以做得更好。要理解这一点，一个简单的示例会很有帮助。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-normalization-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.1　大小因子估计。图中的点对应于假设的基因，它们在两个样本中的计数由其 $x$ 坐标和 $y$ 坐标给出。两条线表示正文中解释的两种不同的大小因子估计方法。]]
]


考虑图 8.1 所示的包含 5 个基因和两个样本的数据集。如果我们用计数之和来估计两个样本各自的 $s$，那么蓝线的斜率就代表它们的比值。据此，基因 C 在样本 2 中相对于样本 1 是下调的，而其他基因都有一定程度的上调。如果我们改为估计 $s$，使它们的比值对应于红线，那么我们仍会得出基因 C 下调的结论，而其他基因则没有变化。第二种方式更为简约，通常更受科学家青睐。红线的斜率可以通过稳健回归得到。这正是 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 方法所做的。


#callout("warning", [问题 8.1])[
对于 8.3 节的示例数据集 #raw("count");，#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 的 #raw("estimateSizeFactorsForMatrix"); 的输出与直接取列和得到的结果相比如何？

]


#callout("note", [解答])[
见图 8.2，由下面的代码生成。在这个例子中，两者差别不大，结果几乎成比例。


```r
library("tibble")
library("ggplot2")
library("DESeq2")
ggplot(tibble(
  `size factor` = estimateSizeFactorsForMatrix(counts),
  `sum` = colSums(counts)), aes(x = `size factor`, y = `sum`)) +
  geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-sfvssum-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.2　pasilla 数据的大小因子与列和的比较。]]
]

]


#callout("tip", [任务])[
找到本书的 R 源代码，查看生成图 8.1 的代码。

]


#callout("warning", [问题 8.2])[
绘制 pasilla 数据集中生物学重复的均值—方差关系图。

]


#callout("note", [解答])[
见图 8.3，由以下代码生成。


```r
library("matrixStats")
sf = estimateSizeFactorsForMatrix(counts)
ncounts  = counts / matrix(sf,
   byrow = TRUE, ncol = ncol(counts), nrow = nrow(counts))
uncounts = ncounts[, grep("^untreated", colnames(ncounts)),
                     drop = FALSE]
ggplot(tibble(
        mean = rowMeans(uncounts),
        var  = MatrixGenerics::rowVars( uncounts)),
     aes(x = log(mean), y = log(var))) +
  geom_hex() + coord_fixed() + theme(legend.position = "none") +
  geom_abline(slope = 1:2, color = c("forestgreen", "red"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-varmean-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.3　（经大小因子校正的）#raw("counts"); 数据的方差与均值。坐标轴为对数刻度。图中还画出了过原点、斜率分别为 1（绿色）和 2（红色）的直线。]]
]


绿色直线（斜率为 1）表示方差（$v$）等于均值（$m$）时的情形，这正是泊松分布随机变量的特点：$v = m$。可以看到，在数据的较低区间，这条直线与数据大致吻合。红色直线（斜率为 2）对应二次均值-方差关系 $v = m^2$；与之平行的直线（图中未画出）则对应不同 $c$ 取值下的 $v = c m^2$。我们可以看到，在数据的较高区间，对于某个 $c < 1$ 的取值，二次关系与数据大致吻合。

]


== 8.5　一个基础分析


=== 8.5.1　示例数据集：pasilla 数据


让我们回到 8.3 节中的 #strong[#link("https://bioconductor.org/packages/pasilla/")[pasilla];]; 数据。这些数据来自一项针对黑腹果蝇（#emph[Drosophila melanogaster];）细胞培养物的实验，研究了对剪接因子 #emph[pasilla]; 进行 RNAi 敲低 #raw("( Brooks et al. 2011 )"); 对细胞转录组的影响。实验设有两种条件，在我们加载的计数表表头中分别记为 #emph[untreated];（未处理）和 #emph[treated];（处理），分别对应阴性对照和针对 #emph[pasilla]; 的 siRNA。该数据集中 7 个样本的实验元数据以类似电子表格的形式提供，我们来加载它。


```r
annotationFile = system.file("extdata",
  "pasilla_sample_annotation.csv",
  package = "pasilla", mustWork = TRUE)
pasillaSampleAnno = readr::read_csv(annotationFile)
pasillaSampleAnno
```


```
# A tibble: 7 × 6
  file    condition type  `number of lanes` total number of read…¹ `exon counts`
  <chr>   <chr>     <chr>             <dbl> <chr>                          <dbl>
1 treate… treated   sing…                 5 35158667                    15679615
2 treate… treated   pair…                 2 12242535 (x2)               15620018
3 treate… treated   pair…                 2 12443664 (x2)               12733865
4 untrea… untreated sing…                 2 17812866                    14924838
5 untrea… untreated sing…                 6 34284521                    20764558
6 untrea… untreated pair…                 2 10542625 (x2)               10283129
7 untrea… untreated pair…                 2 12214974 (x2)               11653031
# ℹ abbreviated name: ¹​`total number of reads`
```


如上所示，整个数据集分两批产生：第一批包含 3 个采用单端测序的测序文库，第二批包含 4 个采用双端测序的文库。与常见情况一样，我们需要做一些数据整理：将 #raw("type"); 列中的连字符替换为下划线，因为 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 不建议在因子水平中使用算术运算符；并将 #raw("type"); 和 #raw("condition"); 两列转换为因子，同时显式指定我们偏好的水平顺序（默认按字母顺序排列）。


```r
library("dplyr")
pasillaSampleAnno = mutate(pasillaSampleAnno,
condition = factor(condition, levels = c("untreated", "treated")),
type = factor(sub("-.*", "", type), levels = c("single", "paired")))
```


我们注意到，该设计在感兴趣的因子 #raw("condition"); 与“干扰因子”#raw("type"); 之间大致是平衡的：


```r
with(pasillaSampleAnno,
       table(condition, type))
```


```
           type
condition   single paired
  untreated      2      2
  treated        1      2
```


#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 使用一种专门的数据容器（称为 #emph[DESeqDataSet];）来存储它所处理的数据集。这种使用专门容器——用 R 的术语来说就是#emph[类];（class）——的做法是 Bioconductor 项目的普遍原则，它有助于用户将相关的数据保存在一起。与直接使用 #emph[matrix]; 和数据框等基础 R 数据类型相比，这种方式要求用户预先投入一些时间来理解这些类，但它有助于避免因数据的相关部分之间失去同步而产生的错误。它还能对常见操作进行抽象和封装，否则这些操作若总是用基础方式来表达会相当繁琐#footnote[另一个优点是，类中可以包含#emph[有效性];方法，用于确保数据始终满足某些预期，例如计数必须为正整数，或者计数矩阵的列必须与样本注释数据框的行对齐。];。#emph[DESeqDataSet]; 是 Bioconductor 中 #emph[SummarizedExperiment]; 类的扩展。#emph[SummarizedExperiment]; 类也被许多其他包使用，因此学会使用它将使你能够使用相当多的工具。


我们使用构造函数 #raw("DESeqDataSetFromMatrix");，由计数数据矩阵 #raw("counts"); 和样本注释数据框 #raw("pasillaSampleAnno"); 创建一个 #emph[DESeqDataSet]; 对象#footnote[注意，在下面的代码中，我们必须额外做一些工作，才能把 #raw("counts"); 对象的列名与 #raw("pasillaSampleAnno"); 数据框的 #raw("file"); 列匹配起来；特别地，由于某种原因 #raw("file"); 列中恰好使用了 #raw("\"fb\"");，我们需要将其去除。这类数据整理工作非常常见。把数据存储在 #emph[DESeqDataSet]; 对象中的原因之一，就是从此我们不必再为这类事情操心。];。


```r
mt = match(colnames(counts), sub("fb$", "", pasillaSampleAnno$file))
stopifnot(!any(is.na(mt)))

pasilla = DESeqDataSetFromMatrix(
  countData = counts,
  colData   = pasillaSampleAnno[mt, ],
  design    = ~ condition)
class(pasilla)
```


```
[1] "DESeqDataSet"
attr(,"package")
[1] "DESeq2"
```


```r
is(pasilla, "SummarizedExperiment")
```


```
[1] TRUE
```


#emph[SummarizedExperiment]; 类——因此也包括 #emph[DESeqDataSet];——还提供了存储计数矩阵行注释的功能。目前，我们暂且使用 #raw("counts"); 表格行名中的基因标识符即可。


#callout("warning", [问题 8.3])[
我们如何访问 #emph[SummarizedExperiment]; 对象的行元数据？也就是说，如何读取它，又如何修改它？

]


#callout("note", [解答])[
请查阅 #emph[SummarizedExperiment]; 类的帮助手册页，以及方法 #raw("rowData"); 和 #raw("rowData<-"); 的文档。

]


=== 8.5.2　#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 方法


完成这些准备工作之后，我们现在可以直接进入差异表达分析了。我们的目标是找出在处理组与未处理组细胞之间丰度存在差异的基因。为此，我们将使用一种在概念上与 $t$ 检验类似的检验方法——后者我们在 6.5 节中已经见过——尽管其数学形式要复杂一些。这些细节我们暂且搁置，留待 8.7 节再作讨论。一系列标准的分析步骤被封装在单个函数 #raw("DESeq"); 中。


```r
pasilla = DESeq(pasilla)
```


#raw("DESeq"); 函数只是一个封装器，它依次调用以下函数：#raw("estimateSizeFactors");（用于标准化，见 8.4.2 节的讨论）、#raw("estimateDispersions");（离散度估计）和 #raw("nbinomWaldTest");（针对丰度差异的假设检验）。检验是在因子 #raw("condition"); 的两个水平 #raw("untreated") 和 #raw("treated") 之间进行的，因为我们在通过参数 #raw("design=~condition"); 构造 #raw("pasilla"); 对象时指定的正是这一比较。如果你想修改这些函数的行为或插入自定义步骤，随时可以单独调用这三个函数。下面我们来看看结果。


```r
res = results(pasilla)
res[order(res$padj), ] |> head()
```


```
log2 fold change (MLE): condition treated vs untreated 
Wald test p-value: condition treated vs untreated 
DataFrame with 6 rows and 6 columns
             baseMean log2FoldChange     lfcSE      stat       pvalue
            <numeric>      <numeric> <numeric> <numeric>    <numeric>
FBgn0039155   730.596       -4.61901 0.1687068  -27.3789 4.88548e-165
FBgn0025111  1501.411        2.89986 0.1269205   22.8479 1.53386e-115
FBgn0029167  3706.117       -2.19700 0.0969889  -22.6521 1.33061e-113
FBgn0003360  4343.035       -3.17967 0.1435262  -22.1539 9.55716e-109
FBgn0035085   638.233       -2.56041 0.1372952  -18.6490  1.28771e-77
FBgn0039827   261.916       -4.16252 0.2325888  -17.8965  1.25656e-71
                    padj
               <numeric>
FBgn0039155 4.06619e-161
FBgn0025111 6.38316e-112
FBgn0029167 3.69155e-110
FBgn0003360 1.98861e-105
FBgn0035085  2.14353e-74
FBgn0039827  1.74305e-68
```


=== 8.5.3　探索结果


差异表达分析完成后的第一步，是绘制以下三四张基本图形来进行可视化：


- p 值的直方图（图 8.4），
- MA 图（图 8.5）以及
- 一张排序图（图 8.6）。
- 此外，热图（图 8.7）也很有启发意义。


这些都是必不可少的数据质量评估手段——第 13.6 节中给出的关于质量评估与控制的一般性建议同样适用于此。


p 值直方图简单直观（图 8.4）。


```r
ggplot(as(res, "data.frame"), aes(x = pvalue)) +
  geom_histogram(binwidth = 0.01, fill = "Royalblue", boundary = 0)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-hist1-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.4　差异表达分析的 p 值直方图。]]
]


该分布呈现出两个主要组成部分：一个取值介于 0 和 1 之间的均匀背景，以及左侧由小 p 值构成的峰。均匀背景对应的是非差异表达的基因，通常这类基因占大多数。左侧的峰则对应差异表达的基因#footnote[就这里展示的数据而言，直方图在中间或偏右的位置还出现了几个孤立的峰；它们来自计数较小的基因，反映了数据的离散性。];。正如我们在第 6 章已经看到的，背景水平与峰高之比可以粗略地指示出：若将最左侧分箱中的基因判定为差异表达，相应的错误发现率（FDR）大致是多少。在本例中，最左侧的分箱包含 0 到 0.01 之间的所有 p 值，对应 993 个基因。背景水平约为 100，因此若将最左侧分箱中的所有基因都判定为差异表达，其 FDR 大约在 10% 左右。


有时会发现背景分布并非均匀，而是呈现出向右递增的倾斜形状。这往往是批次效应的一个迹象；你可以在练习 8.1 中对此作进一步探究。


要生成 MA 图，可以使用 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包中的函数 #raw("plotMA");（图 8.5）。


```r
plotMA(pasilla, ylim = c( -2, 2))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-MA-1.png", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.5　#link("https://en.wikipedia.org/wiki/MA_plot")[MA 图];：倍数变化对尺寸因子标准化计数均值作图。两个坐标轴均采用对数标度。默认情况下，校正后 p 值小于 0.1 的点标为红色。落在 $y$ 轴范围之外的点以三角形绘制。]]
]


要绘制与第 7 章中类似的 PCA 图，可以使用 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 的函数 #raw("plotPCA");（图 8.6）。


```r
pas_rlog = rlogTransformation(pasilla)
plotPCA(pas_rlog, intgroup=c("condition", "type")) + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-PCA-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.6　PCA 图。7 个样本显示在由其前两个主成分张成的二维平面上。]]
]


正如我们在上一章看到的，这类图有助于直观展示实验协变量的总体效应，和/或检测批次效应。在这里，第一主轴 PC1 基本上与所关注的实验协变量（未处理 / 处理）方向一致，而第二主轴则大致与测序方案（单端 / 双端）方向一致。


我们使用了一种数据变换，即#strong[正则化对数变换];（regularized logarithm，#strong[rlog];），我们将在 8.10.2 节中更深入地研究它。


#callout("warning", [问题 8.4])[
PCA 图的坐标轴是否必须总是与已知的实验协变量对齐？

]


热图是快速纵览矩阵型数据集（包括计数表）的有力方式。下面展示如何由 rlog 变换后的数据绘制热图。对于像 #raw("counts(pasilla)"); 这样大的矩阵，把全部内容都画出来并不现实，因此我们只绘制平均表达量最高的 30 个基因构成的子矩阵。


```r
library("pheatmap")
select = order(rowMeans(assay(pas_rlog)), decreasing = TRUE)[1:30]
pheatmap( assay(pas_rlog)[select, ],
     scale = "row",
     annotation_col = as.data.frame(
        colData(pas_rlog)[, c("condition", "type")] ))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-figHeatmap-1-1.png", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.7　表达量最高的 30 个基因经正则化对数变换后数据的热图。]]
]


在图 8.7 中，#raw("pheatmap"); 依据无监督聚类得到的树状图对矩阵的行和列进行了排序，而列（样本）的聚类主要由 #raw("type"); 因子主导。这提示我们，前面所做的差异表达分析可能过于简单了：当我们想检验不同条件之间是否存在差异表达基因时，应当对这个强烈的“干扰”因子进行调整。我们将在 8.9 节中完成这一工作。


#callout("tip", [任务])[
绘制一幅与图 8.7 类似的图，但改为选取方差最大的 30 个基因。结果有什么不同？均值极高的基因与方差极高的基因之间有什么关系？它们的数据看起来如何？

]


=== 8.5.4　导出结果


对于已经过 #raw("DESeq"); 函数处理的 #emph[DESeqDataSet];，可以使用 #strong[#link("https://bioconductor.org/packages/ReportingTools/")[ReportingTools];]; 包导出一份包含图形以及可排序、可筛选列的 HTML 结果报告。代码示例可参见 #strong[#link("https://bioconductor.org/packages/ReportingTools/")[ReportingTools];]; 包的 #emph[RNA-Seq differential expression];（RNA-Seq 差异表达）vignette，或 #emph[DESeqDataSet]; 类的 #raw("publish"); 方法的手册页。


结果也可以用 #raw("write.csv");（或 #strong[#link("https://cran.r-project.org/web/packages/readr/")[readr];]; 包中的对应函数）导出为 CSV 文件。


```r
write.csv(as.data.frame(res), file = "treated_vs_untreated.csv")
```


== 8.6　对默认选择的评述与可能的修改


=== 8.6.1　“少数基因改变”假设


#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];];（以及许多其他差异表达方法）的默认归一化方法和离散度估计，其背后的假设是：大多数基因并不发生差异表达。


这一假设通常是合理的（设计良好的实验通常针对特定问题，因此不会所有东西都同时发生变化），但如果它不成立，我们该怎么办？此时，与其对所有基因的数据应用这些操作，我们需要识别出一个（“阴性对照”）基因子集，我们认为该假设对这些基因是成立的——这要么基于先验的生物学知识，要么是因为我们通过外部“掺入”（spiked in）特征明确控制了它们的丰度。


#callout("tip", [任务])[
运行 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 工作流，但尺度因子和离散度参数仅从一个预先定义的基因子集估计。

]


=== 8.6.2　点状原假设


作为默认设置，#raw("DESeq"); 函数检验的原假设是每个基因在各条件下丰度相同；这是一个简单而务实的选择。事实上，当样本量有限时，具有统计学显著性的结果往往也足够强，从而具有生物学意义。但随着样本量增大，这些检验中的统计学显著性可能并不伴随多少生物学相关性。例如，许多基因可能因下游的间接效应而受到轻微扰动。我们可以修改检验，改用更宽松的、基于区间的原假设；我们将在 8.10.4 节进一步探讨这一点。


== 8.7　多因子设计与线性模型


=== 8.7.1　什么是多因子设计？


假设除了用 siRNA 敲低 pasilla 基因之外，我们还想检验某种药物的效果。那么我们可以设想这样一个实验：实验者分别用阴性对照、针对 pasilla 的 siRNA、该药物、或两者同时处理细胞。为了分析这个实验，我们可以使用如下记号


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
y = beta_0 + x_1 beta_1 + x_2 beta_2 + x_1 x_2 beta_12 .
$, text(size: 9pt)[(8.1)])]



这个方程可以按如下方式解读。等式左边的 $y$ 是我们感兴趣的实验测量值。在我们的例子中，这是某个基因经过适当变换后的表达水平（我们将在 8.8.3 节讨论）。由于 RNA-Seq 实验中有大量基因，我们会得到方程 8.1 的许多副本，每个基因对应一份。系数 $beta_0$ 是阴性对照中测量值的基准水平；它通常被称为#strong[截距];（intercept）。


设计因子 $x_1$ 和 $x_2$ 是二元指示变量：如果转染了 siRNA，$x_1$ 取值为 1，否则为 0；类似地，$x_2$ 指示是否施加了药物。在只使用 siRNA 的实验中，$x_1 = 1$ 且 $x_2 = 0$，方程 8.1 的第三项和第四项消失。于是，方程简化为 $y = beta_0 + beta_1$。这意味着 $beta_1$ 表示处理组与对照组之间的差异。如果我们的测量值是对数尺度，那么


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
beta_1 = y - beta_0 & = log_2 ( upright("expression")_(upright("treated")) ) - log_2 ( upright("expression")_(upright("untreated")) )\

 & = log_2 upright("expression")_(upright("treated")) / upright("expression")_(upright("untreated"))
$, text(size: 9pt)[(8.2)])]



就是 siRNA 处理导致的对数倍数变化。完全类似地，$beta_2$ 是药物处理导致的对数倍数变化。如果我们同时用 siRNA 和药物处理细胞，会发生什么？在这种情况下，$x_1 = x_2 = 1$，方程 8.1 可以改写为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
beta_12 = y - ( beta_0 + beta_1 + beta_2 ) .
$, text(size: 9pt)[(8.3)])]



这意味着 $beta_12$ 是观测结果 $y$ 与由单独处理所期望的结果之间的差值，后者是在基线之上加上 siRNA 单独的效应 $beta_1$ 和药物单独的效应 $beta_2$ 得到的。


我们把 $beta_12$ 称为 siRNA 与药物的#emph[交互];效应。它与物理上的相互作用无关，这一术语的含义是：这两个不同实验因素的效应并非简单相加，而是以更复杂的方式组合在一起。


例如，如果药物和 siRNA 的靶点是等价的，对细胞产生相同的效应，那么从生物学上我们预期 $beta_1 = beta_2$。我们还预期二者联合使用不会产生进一步的效应，因此 $beta_12 = - beta_1$。反过来，如果药物和 siRNA 的靶点位于能够相互缓冲的平行通路上，我们会预期 $beta_1$ 和 $beta_2$ 都相对较小，但联合效应是协同的，且 $beta_12$ 较大。


我们并不总是关心交互效应。许多实验包含多个因素，而我们最关心的是每个因素的单独效应。在这种情况下，实验设计中可能不包含组合处理，用于分析的模型就是式 8.1 去掉最右项后的版本。


我们可以用#emph[设计矩阵];简洁地编码实验设计。例如，对于上文描述的组合实验，设计矩阵为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
x_0 & x_1 & x_2\

1 & 0 & 0\

1 & 1 & 0\

1 & 0 & 1\

1 & 1 & 1
$, text(size: 9pt)[(8.4)])]



设计矩阵的列对应实验因素，行代表不同的实验条件，在本例中为四种。如果不进行组合处理，那么设计矩阵就缩减为 8.4 的前三行。


=== 8.7.2　那么噪声和重复怎么办？


式 8.1 提供了一种概念性的分解，把观测数据分解为由不同实验变量引起的效应。如果我们的数据（各个 $y$）是绝对精确的，我们就可以建立一个线性方程组——由 $x$ 所代表的四种可能实验条件各对应一个方程——并求解各个 $beta$。


当然，我们通常要分析的是受噪声影响的真实数据。这时就需要重复来估计噪声水平，并评估所估计的 $beta$ 的不确定性。只有这样，我们才能从经验上判断条件之间观测到的变化是否显著大于仅由实验或自然变异引起的变化。我们需要对公式稍作扩展：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
y_j = x_(j 0) #h(0em) beta_0 + x_(j 1) #h(0em) beta_1 + x_(j 2) #h(0em) beta_2 + x_(j 1) thin x_(j 2) #h(0em) beta_12 + epsilon_j .
$, text(size: 9pt)[(8.5)])]



我们加入了下标 $j$ 和一个新项 $epsilon_j$。下标 $j$ 现在显式地对各个重复实验进行计数；例如，如果四种条件各做三次重复，那么 $j$ 从 1 计到 12。设计矩阵现在有 12 行，$x_(j k)$ 是矩阵第 $j$ 行第 $k$ 列的值。


额外的项 $epsilon_j$ 称为#strong[残差];，用于吸收重复样本之间的差异。然而，还需要一个额外的建模组件：如果没有更多信息，由十二个方程组成的方程组 8.5 将是欠定的，因为它的变量个数（十二个 epsilon 和四个 beta）多于方程个数（十二个，每个 $j$ 对应一个）。为了解决这个问题，我们要求 $epsilon_j$ 尽量小。一种常用的克服办法——后面还会遇到其他办法——是最小化残差平方和，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
sum_j epsilon_j^2 quad arrow.r quad upright("min") .
$, text(size: 9pt)[(8.6)])]



可以证明，在满足这一要求的条件下，各 $beta$ 表示每个实验因子的#emph[平均];效应，而残差 $epsilon_j$ 则反映重复样本围绕均值的实验波动。这种方法称为#strong[最小二乘拟合];，在数学上非常方便，因为它可以通过直接的矩阵代数运算来实现。R 函数 #raw("lm"); 做的正是这件事。


#callout("warning", [问题 8.5])[
方程 8.5 也可以写成另一种形式：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
y_j = sum_k x_(j k) #h(0em) beta_k + epsilon_j .
$, text(size: 9pt)[(8.7)])]



如何把它对应到方程 8.5 上？也就是说，交互项 $x_(j 1) thin x_(j 2) #h(0em) beta_12$ 是怎么回事？

]


#callout("note", [解答])[
这其实只是一个记号上的小问题：求和遍历 $k = 0 \, . . . \, 3$，其中 $k = 0 \, 1 \, 2$ 对应的项与我们已知的完全相同。我们用 $beta_3$ 代替 $beta_12$，而 $x_(j 3)$ 被定义为 $x_(j 1) x_(j 2)$。通用的记号 8.7 在实现线性模型的计算机软件和数学证明中都很实用。它还强调了线性模型的“科学内容”都浓缩在其设计矩阵中。

]


#callout("tip", [任务])[
证明：如果我们拟合了方程 8.5 使得目标 8.6 成立，那么拟合残差 $hat(epsilon)_j$ 的均值为 0。

]


=== 8.7.3　方差分析


像 8.5 这样的模型被称为#strong[线性模型];，这通常意味着使用准则 8.6 将其拟合到数据。这种方法优雅而强大，但对于初学者来说，需要一些时间才能领会其所有方面。相比于简单地针对每个不同实验条件取重复测量的平均值并比较这些值，它的优势在哪里？在简单的情况下，后一种方法直观且有效。然而，当不同组间的重复测量次数不同，或者当 $x$ 变量中的一个或多个是连续值时，它就达到了极限。在这些情况下，最终总会得到类似于将 8.5 拟合到数据的方法。#strong[方差分析];（analysis of variance，缩写为 ANOVA）这一术语包含了理解 8.5 的一个有用视角。事实上，方程 8.5 所做的就是把我们在实验中观察到的 $y$ 的变异性分解为基本组成部分：其基线值 $beta_0$、由第一个变量的效应引起的变异性 $beta_1$、由第二个变量的效应引起的变异性 $beta_2$、由交互作用引起的变异性 $beta_12$，以及未被解释的变异性。最后一种我们通常称为#emph[噪声];，其他则称为#emph[系统变异];。


=== 8.7.4　稳健性


和式 8.6 对数据中的离群值敏感。单个测量值 $y_j$ 若是离群值，就可能把 $beta$ 的估计拉得远离其他重复测量所隐含的值。这就是众所周知的事实：基于最小二乘和的方法具有较低的#strong[崩溃点];（breakdown point）：哪怕只有一个数据点是离群的，整个统计结果也可能受到强烈影响。例如，一组 $n$ 个数的平均值崩溃点为 $1 / n$，这意味着仅改变其中一个数就可以任意改变它。另一方面，中位数具有高得多的崩溃点。改变单个数往往完全没有影响，即使有影响，其效果也仅限于数据排序中间部分（即与秩 $n / 2$ 相邻的那些）的数值范围。要任意大幅地改变中位数，你需要改变一半的观测值。我们称中位数是#strong[稳健的];，其崩溃点为 $1 / 2$。记住，一组数 $y_1 \, y_2 \, . . .$ 的中位数最小化和式 $sum_j \| y_j - beta_0 \|$。


为了获得对离群值更强的稳健性，除了平方和 8.6 之外，还可以使用其他选择作为最小化的目标。其中包括：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
R & = sum_j \| epsilon_j \| & upright("最小绝对偏差")\

R & = sum_j rho_s ( epsilon_j ) & upright("M 估计")\

R & = Q_theta ({ epsilon_1^2 \, epsilon_2^2 \, . . . }) & upright("LTS, LQS")\

R & = sum_j w_j epsilon_j^2 & upright("一般加权回归")
$, text(size: 9pt)[(8.8)])]



这里，$R$ 是需要最小化的量。式 8.8 中的第一种选择称为#strong[最小绝对偏差];回归，它可以看作中位数的一种推广。这一方法虽然在概念上很简单，乍看之下也颇具吸引力，但比平方和更难最小化，而且可能不够稳定、效率较低，尤其是在数据有限或不符合模型的情况下#footnote[#link("https://en.wikipedia.org/wiki/Least_absolute_deviations")[维基百科条目];给出了一个概述。];。式 8.8 中的第二种选择也称为 #strong[M 估计];，它使用惩罚函数 $rho_s$（最小二乘回归是 $rho_s ( epsilon ) = epsilon^2$ 时的特例），该函数在 $epsilon$ 的一定范围内形似二次函数，但当绝对值 $\| epsilon \|$ 超过尺度参数 $s$ 时，其斜率变小、趋于平缓，甚至回落到零。这样做的目的是降低离群点（即残差较大的数据点）影响的权重#raw("( Huber 1964 )");。需要为 $s$ 选定一个值，而这一选择决定了什么样的数据点被称为离群点。我们甚至可以放弃 $rho_s$ 在 0 附近为二次函数的要求（只要其二阶导数为正即可），文献中已经提出了函数 $rho_s$ 的多种选择。其目的在于：当数据符合模型时，使估计量具有理想的统计性质（例如偏差和效率），而对那些不符合模型的数据点，则限制乃至消除其影响，同时保持计算易于处理。


#callout("warning", [问题 8.6])[
绘制 #raw("Huber ( 1964 )"); 针对 M 估计量提出的函数 $rho_s ( epsilon )$ 的图形。

]


#callout("note", [解答])[
Huber 的论文在第 75 页给出了如下定义：


$
rho_s ( epsilon ) = {1 / 2 epsilon^2 \, quad upright("当 ") \| epsilon \| < s\

s \| epsilon \| - 1 / 2 s^2 \, quad upright("当 ") \| epsilon \| gt.eq s\
$



下面代码生成的图形如图 8.8 所示。


```r
rho = function(x, s)
  ifelse(abs(x) < s, x^2 / 2,  s * abs(x) - s^2 / 2)

df = tibble(
  x        = seq(-7, 7, length.out = 100),
  parabola = x ^ 2 / 2,
  Huber    = rho(x, s = 2))

ggplot(reshape2::melt(df, id.vars = "x"),
  aes(x = x, y = value, col = variable)) + geom_line()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-mestimator-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.8　取某个 $s = 2$ 值时 $rho_s ( epsilon )$ 的图形。]]
]

]


式 8.8 中的第三种选择以又一种方式推广了最小平方和方法。在#strong[最小平方分位数];（LQS）回归中，残差平方之和被替换为残差平方的一个分位数，例如 $Q_50$（中位数）或 $Q_90$（90% 分位数）#raw("( Rousseeuw 1987 )");。其一种变体是#strong[最小截尾平方和];（LTS）回归：它同样使用残差平方之和，但求和并不遍及所有残差，而只针对最小的那部分（比例为 $0 lt.eq theta lt.eq 1$）残差。这两种情形的动机都在于：离群数据点会导致较大的残差，而只要这类点数量稀少，它们就不会影响分位数或截尾和。


然而，这是有代价的：式 8.6 的最小平方和优化可以通过直接的线性代数方法求解，而 M 估计、LQS 和 LTS 回归则需要更复杂的迭代优化算法。


8.8 中的最后一种方法代表了一种更为复杂的降低离群点权重的途径。它假定我们有某种办法来决定要赋予每个观测的权重 $w_j$，通常是对离群点降权。例如，在 8.10.3 节中，我们会遇到 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包所采用的方法：它使用一种称为 Cook 距离的度量来评估每个数据点对所估计 $beta$ 的影响程度。对于 Cook 距离被认为过大的数据，其权重 $w_j$ 被设为零，而其他数据点则得到权重 $w_j = 1$。实际上，这意味着离群的数据点被舍弃，而对其余数据执行普通回归。携带权重进行计算所需的额外计算量可以忽略不计，优化过程仍然是简单的线性代数运算。


所有这些针对离群点稳健性的方法都引入了一定程度的主观性，并且依赖于足够的重复。主观性体现在需要做出的参数选择上：8.8（2）中的 $s$、8.8（3）中的 $theta$，以及 8.8（4）中的权重。一个人的离群点可能是另一个人的诺贝尔奖。另一方面，剔除离群点既不能弥补粗劣的实验，也不能为异想天开提供正当理由。


#callout("tip", [任务])[
在 R 及 CRAN 包的文档中搜索上述稳健回归方法的实现。一个很好的起点是 #link("https://cran.r-project.org/web/views/Robust.html")[CRAN 稳健统计方法任务视图];。

]


== 8.8　广义线性模型


在进入下一个应用示例之前，我们还需要探讨两个理论概念。形如 8.5 的方程将结果变量的期望值 $y$ 建模为设计矩阵的线性函数，并依据最小二乘准则 8.6（或其稳健变体）对数据进行拟合。现在我们想对这些假设加以推广。


=== 8.8.1　在变换后的尺度上对数据建模


我们已经看到，不直接在获得数据的原始尺度上、而是在经过某种变换（例如取对数）之后来考虑数据，往往会很有成效。这一思想可以进一步推广，因为视具体情境而定，其他变换也可能有用。例如，线性模型 8.5 并不直接适用于对取值被限制在某个区间内的结果变量建模，比如用 $[ 0 \, 1 ]$ 作为疾病风险的指示变量。在线性模型中，$y$ 的取值原则上覆盖整条实数轴。然而，如果我们用 sigmoid 函数对右边的表达式进行变换，例如 $f ( y ) = 1 \/ ( 1 + e^(- y) )$，那么该函数的取值范围#footnote[它被称为 logistic 函数#raw("( Verhulst 1845 )");，相应的回归模型称为 #strong[logistic 回归];。];就被限制在 0 和 1 之间，从而可以用来对这类结果变量建模。


=== 8.8.2　其他误差分布


另一个推广涉及最小化准则 8.6。事实上，这一准则可以从一个特定的概率模型和#strong[最大似然];原理推导出来（我们在第 2 章中已经遇到过）。为了看清这一点，考虑如下概率模型


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
p ( epsilon_j ) = frac(1, sqrt(2 pi) sigma) exp (- frac(epsilon_j^2, 2 sigma^2)) \,
$, text(size: 9pt)[(8.9)])]



也就是说，我们认为残差服从均值为 0、标准差为 $sigma$ 的正态分布。于是，一个合理的做法是要求一个好的模型（即一组好的 $beta$）能使这些概率尽可能大。形式化地，


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
product_j p ( epsilon_j ) quad arrow.r quad upright("max") .
$, text(size: 9pt)[(8.10)])]



#callout("warning", [问题 8.7])[
证明最大化似然 8.10 等价于最小化残差平方和 8.6。

]


#callout("note", [解答])[
将 8.9 代入 8.10，然后取对数。

]


让我们回顾几个核心概念：式 8.10 的左边，即残差概率的乘积，是模型参数 $beta_1 \, beta_2 \, . . .$ 和数据 $y_1 \, y_2 \, . . .$ 二者的函数；记作 $f ( beta \, y )$。如果我们将模型参数 $beta$ 视为给定且固定的，那么化简后的函数 $f ( y )$ 就表示数据出现的概率。例如，我们可以用它来模拟数据。另一方面，如果我们将数据视为给定的，那么 $f ( beta )$ 就是模型参数的函数，称为#emph[似然];。我们在优化 8.6（从而也优化 8.10）时采用的就是第二种视角，因此由此得到的 $beta$ 就被称为#emph[最大似然估计];。


现在我们可以做的推广是使用不同的概率模型。我们可以用正态分布之外的其他分布的密度函数来替代式 8.9。例如，为了能够处理计数数据，我们将使用 gamma-泊松分布。


=== 8.8.3　用于计数数据的广义线性模型


#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 中的差异表达分析使用如下形式的广义线性模型：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
K_(i j) & tilde.op upright("GP") ( mu_(i j) \, alpha_i )\

mu_(i j) & = s_j thin q_(i j)\

log_2 ( q_(i j) ) & = sum_k x_(j k) beta_(i k) .
$, text(size: 9pt)[(8.11)])]



让我们逐步解析这个模型。基因 $i$ 在样本 $j$ 中的计数 $K_(i j)$ 用一个含两个参数的 gamma-泊松（GP）分布来建模，即均值 $mu_(i j)$ 和离散度 $alpha_i$。默认情况下，离散度对每个基因 $i$ 各不相同，但在所有样本之间相同，因此它没有下标 $j$。式 8.11 的第二行表明，均值由一个样本特异性的尺寸因子 $s_j$#footnote[该模型可以推广为使用依赖于样本#strong[和];基因的标准化因子 $s_(i j)$。这在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包的文档中有说明。]; 和 $q_(i j)$ 组成，后者与基因 $i$ 在样本 $j$ 中片段的真实期望浓度成正比。$q_(i j)$ 的值由第三行中的线性模型通过#emph[连接函数]; $log_2$ 给出。设计矩阵 $( x_(j k) )$ 对所有基因都相同（因此不依赖于 $i$）。它的行 $j$ 对应样本，列 $k$ 对应实验因素。在最简单的成对比较情形下，设计矩阵只有两列，其中一列全部填 1（对应 8.7.1 节的 $beta_0$），另一列根据样本属于哪一组而填 0 或 1。系数 $beta_(i k)$ 给出基因 $i$ 对应设计矩阵 $X$ 每一列的 $log_2$ 倍数变化。


== 8.9　pasilla 数据的双因素分析


除了我们在 8.5 节已经考虑过的 siRNA 处理之外，#strong[#link("https://bioconductor.org/packages/pasilla/")[pasilla];]; 数据还有另一个协变量 #raw("type");，它表示所执行的测序类型。


我们在 8.5.3 节的探索性数据分析（EDA）图中已经看到，后者对数据有相当大的系统性影响。我们在 8.5 节的基本分析中没有考虑这一点，但现在会将其纳入。这有助于我们更准确地判断数据中的哪些差异可归因于处理，哪些被测序类型所混淆——或掩盖。


```r
pasillaTwoFactor = pasilla
design(pasillaTwoFactor) = formula(~ type + condition)
pasillaTwoFactor = DESeq(pasillaTwoFactor)
```


在 #raw("type"); 和 #raw("condition"); 这两个变量中，我们主要关注的是 #raw("condition");，而在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 中，惯例是把它放在公式的末尾。这一惯例对模型拟合没有影响，但有助于简化后续的一些结果报告。同样，我们使用 #raw("results"); 函数来获取结果，它返回一个包含每个基因统计量的数据框。


```r
res2 = results(pasillaTwoFactor)
head(res2, n = 3)
```


```
log2 fold change (MLE): condition treated vs untreated 
Wald test p-value: condition treated vs untreated 
DataFrame with 3 rows and 6 columns
             baseMean log2FoldChange     lfcSE       stat    pvalue      padj
            <numeric>      <numeric> <numeric>  <numeric> <numeric> <numeric>
FBgn0000003  0.171569      0.6745518  3.871091  0.1742537  0.861666        NA
FBgn0000008 95.144079     -0.0406731  0.222215 -0.1830351  0.854770  0.951975
FBgn0000014  1.056572     -0.0849880  2.111821 -0.0402439  0.967899        NA
```


也可以提取与 #raw("type"); 变量相关的 $log_2$ 倍数变化、p 值和校正后的 p 值。函数 #raw("results"); 接受一个参数 #raw("contrast");，允许用户指定变量的名称、对应倍数变化分子的水平以及对应分母的水平。


```r
resType = results(pasillaTwoFactor,
  contrast = c("type", "single", "paired"))
head(resType, n = 3)
```


```
log2 fold change (MLE): type single vs paired 
Wald test p-value: type single vs paired 
DataFrame with 3 rows and 6 columns
             baseMean log2FoldChange     lfcSE      stat    pvalue      padj
            <numeric>      <numeric> <numeric> <numeric> <numeric> <numeric>
FBgn0000003  0.171569      -1.611546  3.871083 -0.416304  0.677188        NA
FBgn0000008 95.144079      -0.262255  0.220686 -1.188362  0.234691  0.543822
FBgn0000014  1.056572       3.290586  2.087243  1.576522  0.114905        NA
```


那么，与 8.5 节中两组之间的简单比较相比，这个把 #raw("type"); 作为干扰因素（有时也用更体面的说法称为#emph[区组因素];）纳入的分析给我们带来了什么？让我们把两次分析得到的 p 值相互对照作图。


```r
trsf = function(x) ifelse(is.na(x), 0, (-log10(x)) ^ (1/6))
ggplot(tibble(pOne = res$pvalue,
              pTwo = res2$pvalue),
    aes(x = trsf(pOne), y = trsf(pTwo))) +
    geom_hex(bins = 75) + coord_fixed() +
    xlab("Single factor analysis (condition)") +
    ylab("Two factor analysis (type + condition)") +
    geom_abline(col = "orange")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-scpres1res2-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.9　单因素（condition）模型与双因素（type + condition）模型的 p 值比较。坐标轴对应于 $( - log_10 p )^(1 / 6)$，这是一个人为选取的单调递减变换，用于压缩 p 值的动态范围以便可视化。可以看到，联合分布有位于对角线上方的趋势，这表明双因素分析中的小 p 值总体上比单因素分析中的更小。]]
]


如图 8.9 所示，双因素分析得到的 p 值与单因素分析的结果相近，但总体上更小。这种更精细的分析带来了功效的提升，尽管提升幅度不大。我们也可以通过统计每种情况下通过某一显著性阈值的基因数目来看到这一点：


```r
compareRes = table(
   `simple analysis` = res$padj < 0.1,
   `two factor` = res2$padj < 0.1 )
addmargins( compareRes )
```


```
               two factor
simple analysis FALSE TRUE  Sum
          FALSE  6973  289 7262
          TRUE     25 1036 1061
          Sum    6998 1325 8323
```


在 FDR 阈值为 10% 时，双因素分析发现了 1325 个差异表达基因，而单因素分析发现了 1061 个。双因素分析提高了检测功效。一般而言，这种增益可能大得多，也可能更小，具体取决于数据。模型的选择需要根据实验设计和数据质量进行有依据的调整。


#callout("warning", [问题 8.8])[
当我们不把 #raw("type"); 变量纳入考虑时，为什么检测到的显著基因更少？更一般地说，这对于考虑（或不考虑）区组因素的好处意味着什么？

]


#callout("note", [解答])[
如果不对方差分析中的区组因子建模，数据中由它引起的变异就必须被 $epsilon$ 吸收。这意味着这些  通常比包含区组因子的模型中的更大。噪声水平的升高会导致 $beta$ 估计值的不确定性增大。另一方面，包含区组因子的模型有更多需要估计的参数。用统计学的术语来说，拟合的自由度更少。这两种效应相互抵消，究竟哪一种占上风、哪种建模选择能得到更多或更少的显著结果，取决于具体的数据。

]


#callout("warning", [问题 8.9])[
什么是混杂？不考虑区组因素是否也可能导致检测到#emph[更多];的基因？

]


#callout("note", [解答])[
是的。设想变量 #raw("condition"); 和 #raw("type"); 不像现在这样平衡良好，而是部分或完全混杂。在这种情况下，如果拟合的模型无法把由 #raw("type"); 引起的数据差异吸收到 #raw("type"); 效应中，这些差异就可能被归因于 #raw("condition");。从科学的角度看，这样的实验（及其分析）会相当尴尬。

]


#callout("warning", [问题 8.10])[
考虑一个配对实验设计，比如 10 种不同的细胞系，每种细胞系分别接受和不接受药物处理。这样的数据应该如何分析？

]


#callout("note", [解答])[
如果我们只做一个简单的两组比较（处理对未处理），许多处理效应很可能会被强烈的细胞系间差异所掩盖。然而，只需将细胞系身份作为一个区组因子加入，我们就可以建立#emph[配对];分析。（此时细胞系实际上是一个具有 10 个不同水平的 R #emph[因子];（factor），而不像我们到目前为止所考察的变量那样只是 0 对 1 的指示变量；R 的线性建模功能以及 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 都能轻松处理这种情况。）

]


#callout("warning", [问题 8.11])[
如果你怀疑存在影响数据的“隐藏”因子，但它们并未被记录在案，你该怎么办？（有时，这类未记录的协变量也被称为#strong[批次效应];（batch effects）。）

]


#callout("note", [解答])[
有一些方法试图以无监督的方式识别区组因子，例如参见 #raw("Leek and Storey ( 2007 ; Stegle et al. 2010 )");。

]


== 8.10　进一步的统计概念


=== 8.10.1　跨基因共享离散度信息


我们已经在图 6.16 中看到了贝叶斯（或经验贝叶斯）分析的解释。其思想是利用额外的信息来改进我们的估计（这些信息要么是我们先验已知的，要么来自对其他类似数据的分析）。当数据本身噪声相对较大时，这一思想尤为有用。#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 使用经验贝叶斯方法来估计离散度参数（即式 8.11 第三行中的 $alpha$），以及（可选的）对数倍数变化（即 $beta$）。在这两种情况下，先验都取自所有基因的最大似然估计（MLE）的分布。事实证明，这两个分布都是单峰的：对于 $beta$，峰值在 0 附近；对于 $alpha$，峰值在某个特定值，即典型离散度处。经验贝叶斯机制随后会将每个基因的 MLE 向该峰值收缩，收缩量取决于经验先验分布的尖锐程度和最大似然估计的精度（后者越精确，收缩越少）。相关数学原理在 #raw("( Love et al. 2014 )"); 中有详细说明，图 8.10 则可视化了针对 $beta$ 的这一方法。


#callout("tip", [任务])[
进阶：查看生成图 8.10 的 R 代码。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch08/fig-countdata-posterior-1.png", width: 100%),
    image("../figures/ch08/fig-countdata-posterior-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.10　在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 中利用经验先验对对数倍数变化估计进行收缩估计。图中以绿色和蓝色突出显示了两个平均计数和对数倍数变化的最大似然估计都相似的基因。这两个基因的标准化计数（a）显示，蓝色基因的离散度较低，而绿色基因的离散度较高。在（b）中，给出了绿色基因和蓝色基因的归一化似然（实线）与后验（虚线）的密度图。此外，黑色实线表示由所有基因的最大似然估计估计出的先验。由于绿色基因的离散度较高，其似然更宽、更不尖锐（表明信息量较少），因此先验对其后验的影响比蓝色基因的情形更大。]]
]


=== 8.10.2　计数数据的变换


在进行差异表达检验时，我们直接使用原始计数并采用离散分布。然而，对于其他下游分析——例如数据可视化或聚类——使用计数数据变换后的版本可能会更有用。


最显而易见的变换选择也许是对数变换。但由于某个基因的计数值可能为零，一些研究者主张使用#strong[伪计数];（pseudocount），即采用如下形式的变换：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
y = log_2 ( n + 1 ) quad upright("或更一般地，") quad y = log_2 ( n + n_0 ) \,
$, text(size: 9pt)[(8.12)])]



其中 $n$ 表示计数值，$n_0$ 是以某种方式选取的正常数。


下面我们来看两种具有更强理论依据的替代方法，它们都为选取与上述 $n_0$ 等价的参数提供了合理的途径。其中一种方法对样本间的差异使用先验，另一种方法则利用方差稳定变换的概念。


==== 方差稳定变换


我们在 4.4.4 节已经探讨过#strong[方差稳定变换];。在那里，我们针对一组离散随机变量计算了分段线性变换（图 4.26），还看到了如何利用微积分推导出适用于伽马–泊松混合模型的平滑方差稳定变换。这些计算已在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包中实现#raw("( Anders and Huber 2010 )");：


```r
vsp = varianceStabilizingTransformation(pasilla)
```


让我们以第一个样本为例，考察这种变换在数据上的效果，并将其与 $log_2$ 变换进行比较；图 8.11 展示了该图，绘制代码如下：


```r
j = 1
ggplot(
  tibble(
    counts = rep(assay(pasilla)[, j], 2),
    transformed = c(
      assay(vsp)[, j],
      log2(assay(pasilla)[, j])
      ),
    transformation = rep(c("VST", "log2"), each = nrow(pasilla))
  ),
  aes(x = counts, y = transformed, col = transformation)) +
  geom_line() + xlim(c(0, 600)) + ylim(c(0, 9))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-plotvst-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.11　其中一个样本数据的方差稳定变换图，同时为便于比较也给出了 $log_2$ 变换的图。方差稳定变换即使在计数接近零时也具有有限的取值和有限的斜率，而 $log_2$ 的斜率在小计数时会变得非常陡峭，且在计数为零时无定义。对于较大的计数，两种变换本质上相同。]]
]


==== 正则化对数（rlog）变换


还有第二种构造数据变换的方法。它在概念上不同于方差稳定化，而是建立在我们在 8.10.1 节中已经探讨过的收缩估计之上。其做法是：拟合一个“平凡”模型——该模型为每个样本设置一个单独的项，并对系数施加一个由数据估计得到的先验分布——从而将原始计数数据变换到类似 $log_2$ 的尺度上。拟合过程采用了与 8.10.1 节所讨论的相同的正则化方法。变换后的数据 $q_(i j)$ 由式 8.11 的第三行定义，其中设计矩阵 $(x_(j k))$ 的尺寸为 $K times ( K + 1 )$——这里 $K$ 是样本数——其形式为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
X = mat(delim: "(", 1, 1, 0, 0, dot.op; 1, 0, 1, 0, dot.op; 1, 0, 0, 1, dot.op; dot.op, dot.op, dot.op, dot.op, dot.op) .
$, text(size: 9pt)[(8.13)])]



如果没有先验，这一设计矩阵会导致解不唯一；然而，为非截距的 $beta$ 加上先验之后，就可以求得唯一解。


在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 中，这一功能由函数 #raw("rlogTransformation"); 实现。实践中发现，rlog 变换也近似具有方差稳定化的性质，但与 8.10.2 节的方差稳定化变换相比，它能更好地处理各样本的尺寸因子差异很大的数据。


#callout("warning", [问题 8.12])[
针对平移对数（式 8.12）、正则化对数变换和方差稳定化变换，绘制均值对重复样本间标准差的图。

]


#callout("note", [解答])[
见图 8.12。


```r
library("vsn")
rlp = rlogTransformation(pasilla)

msd = function(x)
  meanSdPlot(x, plot = FALSE)$gg + ylim(c(0, 1)) +
     theme(legend.position = "none")

gridExtra::grid.arrange(
  msd(log2(counts(pasilla, normalized = TRUE) + 1)) +
    ylab("sd(log2)"),
  msd(assay(vsp)) + ylab("sd(vst)"),
  msd(assay(rlp)) + ylab("sd(rlog)"),
  ncol = 3
)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-meansd-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.12　对于平移对数 $log_2 ( n + 1 )$、方差稳定化变换（vst）和 rlog，每个基因的标准差（sd，跨样本计算）对均值秩作图。注意，最左侧的 $approx$ 2,500 个基因的计数全为零，因此它们的标准差为零。对于计数非零的基因，均值-标准差之间的依赖关系变得更有意思。另请注意，使用平移对数时，检测信号较弱（但计数并非全为零）的基因的标准差取值很高；并将其与方差稳定化变换下相对平坦的均值-标准差关系形状进行比较。]]
]

]


=== 8.10.3　处理离群值


数据中有时会出现一些孤立的极大计数值，它们显然与实验或研究设计无关，可被视为离群值。离群值产生的原因有很多，包括罕见的技术或实验假象、基因型存在差异的样本中的读段比对问题，以及真实但罕见的生物学事件。在许多情况下，用户似乎主要关注那些表现出一致行为的基因，这正是默认情况下 #raw("DESeq"); 会将受此类离群值影响的基因排除在外的原因。该函数会针对每个基因和每个样本计算一种称为#strong[库克距离（Cook’s distance）];#raw("( Cook 1977 )"); 的离群值诊断检验。库克距离衡量的是单个样本对某个基因拟合系数的影响程度，库克距离取值较大意在提示相应的计数为离群值。#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 会自动标记库克距离超过阈值的基因，并将其 p 值和调整后的 p 值设为 #raw("NA");。


默认阈值取决于样本量以及待估计参数的个数；#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 使用 $F ( p \, m - p )$ 分布的 $99 %$ 分位数（其中 $p$ 为包括截距在内的参数个数，$m$ 为样本数）。


#callout("warning", [问题 8.13])[
查阅文档，了解如何修改默认的阈值，以及如何完全禁用离群值剔除功能。计算得到的 Cook 距离如何访问？

]


当自由度很大时——即样本数远多于待估计的参数个数——仅仅因为数据中包含单个计数离群值就把整个基因从分析中剔除，可能并不合适。另一种策略是用所有样本的截尾均值（再按该样本的大小因子进行调整）来替换离群值计数。这种做法是保守的：它不会导致假阳性，因为它是用原假设所预测的值来替换离群值。


=== 8.10.4　对 $log_2$ 倍数变化高于或低于某一阈值进行检验


让我们回到 8.6 节中提出的问题：如何在检验中纳入我们的这一要求——我们想要检测的是效应量足够大的效应，而不是那些虽然统计显著但效应量非常小的效应。#raw("results"); 函数有两个参数可用于执行基于阈值的 Wald 检验：#raw("lfcThreshold");，接受一个非负的数值型阈值；#raw("altHypothesis");，用于指定检验的类型。它可以取以下四个值之一，其中 $beta$ 表示由 #raw("name"); 参数指定的 $log_2$ 倍数变化，$theta$ 代表 #raw("lfcThreshold");：


- #raw("greater");: $beta > theta$
- #raw("less");: $beta < ( - theta )$
- #raw("greaterAbs");：$lr(|beta|) > theta$（双侧检验）
- #raw("lessAbs");：$\| beta \| < theta$（p 值取上侧检验与下侧检验两者中的较大值）


下面的代码演示了这些用法，图 8.13 中的 MA 图也直观地展示了它们。（注意，#raw("plotMA"); 方法定义于 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包中，使用的是基础绘图系统。）


```r
par(mfrow = c(4, 1), mar = c(2, 2, 1, 1))
myMA = function(h, v, theta = 0.5) {
  plotMA(pasilla, lfcThreshold = theta, altHypothesis = h,
         ylim = c(-2.5, 2.5))
  abline(h = v * theta, col = "dodgerblue", lwd = 2)
}
myMA("greaterAbs", c(-1, 1))
myMA("lessAbs",    c(-1, 1))
myMA("greater",          1)
myMA("less",         -1   )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-lfcThresh-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.13　针对某一阈值，对 $log_2$ 倍数变化进行检验的 MA 图。从上到下依次是 #raw("altHypothesis = \"greaterAbs\"");、#raw("\"lessAbs\"");、#raw("\"greater\""); 和 #raw("\"less\""); 的检验。]]
]


若要生成结果表格而非 MA 图，只需将传给 #raw("plotMA"); 的相同参数（#raw("ylim"); 除外）提供给 #raw("results"); 函数即可。


== 8.11　本章小结


我们学习了如何分析来自高通量测序（以及类似的数据类型）的计数表，以检验差异丰度。我们建立在强大而优雅的线性模型框架之上。在这一框架下，我们既可以分析基本的两组比较，也可以分析更复杂的多因子设计，或者含有两个以上水平或连续取值的协变量的实验。在普通线性模型中，数据围绕期望值的抽样分布被假定为独立、正态，均值为零且方差相同。而对于计数数据，其分布是离散的，往往偏斜（不对称），且方差在整个动态范围内差异很大。因此，我们采用了普通线性模型的一种推广形式，称为广义线性模型（GLM），并特别考虑了 gamma-泊松分布的数据，其中的离散参数需要从数据中估计。


由于不同测序批次（重复样本）的测序深度通常不同，我们需要估计这一可变参数的影响，并在模型中将其纳入考量。我们通过大小因子 $s_i$ 来实现这一点。这一分析步骤通常被称为#emph[标准化];（normalization，这个术语并不十分贴切，但遗憾的是它已在文献中约定俗成）。


对于设计好的实验，重复样本的数目通常（也理应）太少，无法仅凭数据为每个基因单独估计离散参数（甚至模型系数）。因此，我们使用收缩或经验贝叶斯技术，它们以相对较小的偏差代价换取精度上的大幅提升。


虽然 GLM 让我们能在数据的原始尺度上建模，但有时将数据变换到一个方差更齐性、取值分布更均匀的尺度上会很有用——例如用于绘图，或将其用于通用的聚类、降维或学习方法。为此，我们介绍了方差稳定化变换。


对本文所展示的差异表达检验，一个重要且相当合理的批评是：其原假设——效应量恰好为零——几乎从不成立，因此我们的方法并不能对哪些是差异表达基因给出一致的估计。在实践中，这可以通过同时考虑效应量和统计显著性来克服。此外，我们还介绍了如何使用“带状”原假设。


== 8.12　延伸阅读


- #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 方法在 #raw("Love et al. ( 2014 )"); 的论文中有详细阐述，软件的实际使用细节可参见包的 vignette。相关方法还可参见 #strong[#link("https://bioconductor.org/packages/edgeR/")[edgeR];]; 包及其论文 #raw("( Robinson et al. 2009 )");。
- 关于稳健回归与离群值检测的一本经典教科书是 #raw("Rousseeuw and Leroy ( 1987 )"); 所著的著作。若要了解更近期的发展，#link("https://cran.r-project.org/web/views/Robust.html")[CRAN 稳健统计方法任务视图];是一个很好的起点。
- 位于 #link("https://www.bioconductor.org/help/workflows/rnaseqGene")[https:\/\/www.bioconductor.org/help/workflows/rnaseqGene]; 的 Bioconductor RNA-Seq 工作流程 #raw("( Love et al. 2015 )"); 涵盖了许多专门针对 RNA-Seq 的问题，而我们在本章中刻意回避了这些问题。
- 将我们所介绍的广义线性模型加以扩展、用于从 RNA-Seq 数据中检测可变外显子使用的方法，在 #strong[#link("https://bioconductor.org/packages/DEXSeq/")[DEXSeq];]; 论文 #raw("( Anders et al. 2012 )"); 中提出，这些思想在生物学发现中的应用则由 #raw("Reyes et al. ( 2013 )"); 和 #raw("Reyes and Huber ( 2017 )"); 加以描述。
- 对于某些基于测序的实验，例如 RIP-Seq、CLIP-Seq，其生物学分析目标可以归结为检验 #emph[输入]; 与 #emph[免疫沉淀];（IP）的比值在不同条件之间是否发生了变化。Mike Love 在 Bioconductor 论坛上的一篇帖子提供了一个清晰快捷的操作指南：#link("https://support.bioconductor.org/p/61509")[https:\/\/support.bioconductor.org/p/61509];。


== 8.13　习题


#callout("important", [习题 8.1])[
#strong[小 p 值的缺失。];考虑下面这个简单的生成模型，它生成的 p 值直方图呈现出小 p 值缺失的现象。图 8.14 展示了一次差异表达分析（本例中为简单的 $t$ 检验）所得的 p 值，此时数据与受检验的二水平分类变量 #raw("groups"); 之间并无关联。对于 #raw("x1");，直方图大致均匀；而对于 #raw("x2");，小 p 值则明显偏少。这是因为批次（由同名变量编码）与 #raw("groups"); 正交且是平衡的，它引入了额外的变异性，使检验统计量的分母被夸大。


```r
library("magrittr")
ng = 10000
ns = 12
x1 = x2 = matrix(rnorm(ns * ng), ncol = ns, nrow= ng)
group = factor(letters[1 + seq_len(ns) %% 2])  %T>% print
```


```
 [1] b a b a b a b a b a b a
Levels: a b
```


```r
batch = factor(ifelse(seq_len(ns) <= ns/2, "B1", "B2")) %T>% print
```


```
 [1] B1 B1 B1 B1 B1 B1 B2 B2 B2 B2 B2 B2
Levels: B1 B2
```


```r
table(group, batch)
```


```
     batch
group B1 B2
    a  3  3
    b  3  3
```


```r
x2[, batch=="B2"] = x2[, batch=="B2"] + 2 * rnorm(ng)
pvals = rbind(
  cbind(type = "x1", genefilter::rowttests(x1, fac = group)),
  cbind(type = "x2", genefilter::rowttests(x2, fac = group)))
ggplot(pvals, aes(x = p.value)) + 
  geom_histogram(binwidth = 0.02, boundary = 0) +
  facet_grid(type ~ .)
```


用线性模型代替 $t$ 检验：第一个模型只以 #raw("group"); 作为因子，第二个模型则包含 #raw("group + batch");（使用 R 的公式语言）。试证明：在 #raw("x1"); 和 #raw("x2"); 两种情形下，#raw("group"); 系数的 p 值直方图都是均匀的。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch08/fig-countdata-exbatch-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 8.14　在 #raw("x1"); 和 #raw("x2"); 上进行检验所得的 p 值（参见代码）。]]
]


#callout("important", [习题 8.2])[
#strong[edgeR。];使用 #strong[#link("https://bioconductor.org/packages/edgeR/")[edgeR];]; 包重做 8.5 节的分析并比较结果：绘制 $log_10$ p 值的散点图，挑出一些差异较大的基因，并对原始数据进行可视化，看看究竟发生了什么。据此你能解释这些差异吗？

]


#callout("important", [习题 8.3])[
#strong[稳健性。];编写一个 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 应用，对一个示例 $( x \, y )$ 数据集（例如 #raw("mtcars"); 数据）进行线性回归，并显示数据及拟合直线。添加一个控件，使你能在较大范围内（延伸到原始数据范围的数倍之外）沿 $x$ 方向和/或 $y$ 方向移动其中一个点。再添加一个单选按钮控件，让你可以在 #raw("lm");、#raw("rlm"); 和 #raw("lqs"); 之间选择，后者提供了 #raw("method"); 的不同选项（后两种方法在 #strong[#link("https://cran.r-project.org/web/packages/MASS/")[MASS];]; 包中）。附加题：添加 #strong[#link("https://cran.r-project.org/web/packages/robustbase/")[robustbase];]; 包中的函数。

]


#callout("note", [解答])[
应用中文件 #raw("ui.R"); 的代码：


```r
library("shiny")
shinyUI(fluidPage(
  titlePanel("Breakdown"),
  sidebarLayout(
    sidebarPanel(     # select oulier shift
      sliderInput("shift", "Outlier:", min = 0, max = 100, value = 0),
      radioButtons("method", "Method:",
                   c("Non-robust least squares" = "lm",
                     "M-estimation" = "rlm"))
    ),
    mainPanel(       # show fit
      plotOutput("regPlot")
    )
  )
))
```


应用中文件 #raw("server.R"); 的代码：


```r
library("shiny")
library("ggplot2")
library("MASS")
shinyServer(function(input, output) {
  output$regPlot = renderPlot({
    whpt = 15
    mtcars_new = mtcars
    mtcars_new$mpg[whpt] = mtcars_new$mpg[whpt] + input$shift
    reg = switch(input$method,
      lm = lm(mpg ~ disp, data = mtcars_new),
      rlm = rlm(mpg ~ disp, data = mtcars_new),
      stop("Unimplemented method:", input$method)
    )
    ggplot(mtcars_new, aes(x = disp, y = mpg)) + geom_point() +
      geom_abline(intercept = reg$coefficients["(Intercept)"],
                  slope = reg$coefficients["disp"], col = "blue")
  })
})
```


当然，你还可以添加更多功能。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Anders, Simon, and Wolfgang Huber. 2010. “Differential Expression Analysis for Sequence Count Data.” Genome Biology 11: R106. http:\/\/genomebiology.com/2010/11/10/R106. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Anders, Simon, Alejandro Reyes, and Wolfgang Huber. 2012. “Detecting differential usage of exons from RNA-Seq data.” Genome Research 22 (10): 2008–17. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Brooks, Angela N, Li Yang, Michael O Duff, et al. 2011. “Conservation of an RNA Regulatory Map Between Drosophila and Mammals.” Genome Research, 193–202. https:\/\/doi.org/10.1101/gr.108662.110. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cook, R. Dennis. 1977. “Detection of Influential Observation in Linear Regression.” Technometrics. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Huber, Peter J. 1964. “Robust Estimation of a Location Parameter.” The Annals of Mathematical Statistics 35: 73–101. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Leek, Jeffrey T., and John D. Storey. 2007. “Capturing heterogeneity in gene expression studies by surrogate variable analysis.” PLoS Genetics 3 (9): 1724–35. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Love, Michael I., Simon Anders, Vladislav Kim, and Wolfgang Huber. 2015. “RNA-Seq Workflow: Gene-Level Exploratory Analysis and Differential Expression.” F1000Research 4 (1070). https:\/\/doi.org/10.12688/f1000research.7035.1. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Love, Michael I, Wolfgang Huber, and Simon Anders. 2014. “Moderated Estimation of Fold Change and Dispersion for RNA-seq Data with DESeq2.” Gnome Biology 15 (12): 1–21. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ozsolak, Fatih, and Patrice M Milos. 2011. “RNA sequencing: advances, challenges and opportunities.” Nature Reviews Genetics 12: 87–98. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Reyes, Alejandro, Simon Anders, Robert J. Weatheritt, Toby J. Gibson, Lars M. Steinmetz, and Wolfgang Huber. 2013. “Drift and Conservation of Differential Exon Usage Across Tissues in Primate Species.” Proceedings of the National Academy of Sciences 110 (38): 15377–82. https:\/\/doi.org/10.1073/pnas.1307202110. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Reyes, Alejandro, and Wolfgang Huber. 2017. “Alternative Start and Termination Sites of Transcription Drive Most Transcript Isoform Differences Across Human Tissues.” Nucleic Acids Research 46 (2): 582–92. https:\/\/doi.org/10.1093/nar/gkx1165. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Robinson, M. D., D. J. McCarthy, and G. K. Smyth. 2009. “edgeR: A Bioconductor Package for Differential Expression Analysis of Digital Gene Expression Data.” Bioinformatics 26 (1): 139–40. https:\/\/doi.org/10.1093/bioinformatics/btp616. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rousseeuw, Peter J. 1987. “Silhouettes: A Graphical Aid to the Interpretation and Validation of Cluster Analysis.” Journal of Computational and Applied Mathematics 20: 53–65. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rousseeuw, Peter J., and Annick M. Leroy. 1987. Robust Regression and Outlier Detection. Wiley. https:\/\/doi.org/10.1002/0471725382. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Stegle, O., L. Parts, R. Durbin, and J. Winn. 2010. “A Bayesian framework to account for complex non-genetic factors in gene expression levels greatly increases power in eQTL studies.” PLoS Computational Biology 6 (5): e1000770. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Steijger, T., J. F. Abril, P. G. Engstrom, et al. 2013. “Assessment of transcript reconstruction methods for RNA-seq.” Nature Methods 10 (12): 1177–84. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Verhulst, Pierre-François. 1845. “Recherches mathématiques Sur La Loi d’accroissement de La Population.” Nouveaux Mémoires de l’ Académie Royale Des Sciences Et Belles-Lettres de Bruxelles 18: 1–42. ]]
]

