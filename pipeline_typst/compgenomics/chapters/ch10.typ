#import "../template.typ": *
#import "../cetzfigs.typ": *

= 利用亚硫酸氢盐测序数据进行 DNA 甲基化分析
<sec-bsseq>
表观基因组由 DNA 和组蛋白的化学修饰构成。已有研究表明，这些修饰在多种情境下都与基因调控相关（入门介绍参见 #ref(<sec-intro>)）。这些修饰进而对细胞类型鉴定具有特殊的重要性。测量此类修饰的方法有很多种。我们在 #ref(<sec-chipseq>) 中已经展示了如何利用 ChIP-seq 在全基因组范围内测量组蛋白修饰。本章我们将聚焦于 DNA 甲基化数据的分析，所用数据来自一种称为亚硫酸氢盐测序（bisulfite sequencing，BS-seq）的技术。我们将介绍如何处理数据以及进行数据质量检查，还会介绍与 BS-seq 数据相关的统计分析。

== 什么是 DNA 甲基化？
<what-is-dna-methylation>
胞嘧啶甲基化（5-甲基胞嘧啶，5mC）是真核基因组中主要的共价碱基修饰之一，通常出现在 CpG 二核苷酸上。甲基化偶尔也会发生在非 CpG 位点，但这主要是在人类胚胎干细胞和神经元细胞中观察到的 \(Lister et al. 2009; Lister et al. 2013)。DNA 甲基化是基因表达表观遗传调控机制的一部分。它是一种具有细胞类型特异性的 DNA 修饰。它是可逆的，但在细胞分裂过程中大多保持稳定。人类基因组中大约有 2800 万个 CpG，其中通常有 60--80% 处于甲基化状态。在人类基因组中，只有不到 10% 的 CpG 位于被称为 CpG 岛的 CG 密集区域 \(Smith and Meissner 2013)。已有研究表明，DNA 甲基化在基因组上的分布也并不均匀，而是与 CpG 密度相关。在脊椎动物基因组中，胞嘧啶碱基在 CpG 富集区域（如 CpG 岛）通常处于未甲基化状态，而在 CpG 贫乏区域则倾向于被甲基化。脊椎动物基因组除 CpG 岛之外大部分缺乏 CpG。相反，#emph[Drosophila melanogaster] 和 #emph[Caenorhabditis elegans] 等无脊椎动物不表现出胞嘧啶甲基化，因此其基因组中既没有 CpG 富集区域也没有 CpG 贫乏区域，而是在整个基因组上具有较为恒定的 CpG 频率 \(Deaton and Bird 2011)。

=== DNA 甲基化是如何建立的？
<how-dna-methylation-is-set>
DNA 甲基化由 DNA 甲基转移酶 DNMT3A 和 DNMT3B 在 DNMT3L 的协同下建立，并在细胞分裂过程中由甲基转移酶 DNMT1 及相关蛋白维持。DNMT3a 和 DNMT3b 负责早期发育过程中的从头甲基化。5mC 的丢失可以通过复制过程中的稀释或将 DNMT1 排除在细胞核外而被动地实现。最近发现的十-十一易位（ten-eleven translocation，TET）蛋白家族及其在脊椎动物中将 5-甲基胞嘧啶（5mC）转化为 5-羟甲基胞嘧啶（5hmC）的能力，为经催化的 DNA 主动去甲基化提供了一条途径 \(Tahiliani et al. 2009)。由 TET 催化的 5hmC 迭代氧化会生成 5-甲酰基胞嘧啶（5fC）和 5-羧基胞嘧啶（5caC）。5caC 标记会被特异性识别 G/T 错配的胸腺嘧啶-DNA 糖苷酶（TDG）从 DNA 上切除，从而使胞嘧啶残基恢复到未修饰的状态 \(He et al. 2011)。除此之外，主要是细菌（但也可能包括高等真核生物）在胞嘧啶以外的碱基上存在碱基修饰，例如甲基化腺嘌呤或甲基化鸟嘌呤 \(Clark et al. 2011)。

=== 如何利用亚硫酸氢盐测序测量 DNA 甲基化
<how-to-measure-dna-methylation-with-bisulfite-sequencing>
测量 DNA 甲基化最可靠、最流行的方法之一是高通量亚硫酸氢盐测序（bisulfite sequencing）。该方法及其相关方法能够在单核苷酸分辨率下测量 DNA 甲基化。亚硫酸氢盐转化会将未甲基化的 C 转变为 T，而甲基化的 C 则保持不变。随后，只需将带有这些 C-\>T 转化的读段进行比对，并统计 C-\>T 突变的数量，即可计算出甲基化碱基的比例。最终，我们就能获得全基因组范围内 DNA 甲基化的定量测量结果。

== 分析 DNA 甲基化数据
<analyzing-dna-methylation-data>
在本章的剩余部分，我们将讲解如何使用 R 进行 DNA 甲基化分析。这一分析过程与其他测序数据分析中的常见模式有几分相似。整个过程可以划分为四个主要部分，每个部分还可进一步细分：

+ 处理原始数据

- 质量检查
- 比对与比对后处理
- 甲基化位点检测
- 碱基过滤

#callout[
#set enum(numbering: "1.", start: 2)
+ 探索性分析
]

- 聚类
- PCA

#callout[
#set enum(numbering: "1.", start: 3)
+ 寻找感兴趣的区域
]

- 差异甲基化
- 甲基化区段划分

#callout[
#set enum(numbering: "1.", start: 4)
+ 注释感兴趣的区域
]

- 邻近基因
- 利用其他基因组特征进行注释
- 与其他定量基因组学数据的整合

== 处理原始数据并将数据导入 R
<processing-raw-data-and-getting-data-into-r>
对大多数用户而言，最原始的数据形式可能就是测序实验得到的 fastq 文件。我们将介绍原始数据处理所需的步骤和可用工具，如果存在对应的 R 工具，我们也会提及。不过，数据处理通常是在 R 框架之外完成的，因此在接下来的章节中，我们假设数据处理已经完成，分析是从甲基化位点判定（methylation call）文件开始的。

典型的数据处理流程从数据质量检查开始。fastq 文件首先通过质量检查软件运行，以显示测序运行的质量。我们通常使用 #link("https://www.bioinformatics.babraham.ac.uk/projects/fastqc/")[fastQC] 来完成这一步。此外，还有几个可能有用的 Bioconductor 包，例如 #link("https://bioconductor.org/packages/release/bioc/html/Rqc.html")[`Rqc`] 和 #link("https://bioconductor.org/packages/release/bioc/html/QuasR.html")[`QuasR`]。我们在 #ref(<sec-processingReads>) 中已经介绍过如何使用其中一些工具进行测序质量检查。质量检查之后，如果一切正常，就可以将读段比对到基因组上。在比对之前，可以对接头或读段的低质量末端进行修剪，以提高比对数量。低质量末端很可能碱基判读（basecall）质量差，会导致大量错配；而含有未修剪接头的读段也无法比对到基因组上。为此，我们可以使用接头修剪工具，例如 #link("https://cutadapt.readthedocs.io/en/stable/")[cutadapt] 或 #link("https://github.com/seqan/flexbar")[flexbar]，尽管可供选择的工具还有很多。随后，使用能够识别亚硫酸氢盐处理的比对器将读段比对到基因组上。就我们自己的工作而言，我们使用 Bismark\(Krueger and Andrews 2011)，但也有其他同样准确的比对器，其中一些在 #link("https://www.ncbi.nlm.nih.gov/pmc/articles/PMC3378906/")[这里] 有评述。此外，Bioconductor 包 #link("https://bioconductor.org/packages/release/bioc/html/QuasR.html")[`QuasR`] 可以在 R 框架内对 BS-seq 读段进行比对。

比对完成后，我们需要判定 C-\>T 转换并计算甲基化的比例/百分比。大多数情况下，比对器会附带辅助工具来计算每个碱基的甲基化值。通常，它们会输出一个表格格式，包含 C 的位置、甲基化值以及所在链。在 R 中，`QuasR`} 和 `methylKit` }可以从 BAM 文件中判定甲基化值，尽管存在一些限制。本质上，这些甲基化位点判定文件可以很容易地读入 R，R 中的下游分析就从此处开始。这一阶段的一个重要质量指标是转换率，即有多少未甲基化的 C 被转换成了 T。由于我们预期非 CpG 甲基化很罕见，因此可以简单地统计非 CpG 环境下 C-\>T 转换的数量来计算转换率。最好的做法是利用 spike-in 序列，因为我们预期其中完全没有甲基化。由于非 CpG 甲基化具有组织特异性，在某些情况下使用非 CpG 的 C 来计算转换率可能会产生误导。

== 数据过滤与探索性分析
<data-filtering-and-exploratory-analysis>
我们假设分析是从 R 中的甲基化位点判定文件开始的。我们将读入这些文件并进行探索性分析，还会展示如何从数据中过滤碱基或区域，以及在什么情况下可能需要这样做。我们将使用 #link("https://bioconductor.org/packages/release/bioc/html/methylKit.html")[methylKit]\(Akalin et al. 2012)包来完成大部分分析。}

=== 读入甲基化位点判定文件
<reading-methylation-call-files>
一个典型的甲基化位点判定文件如下所示：

```
##         chrBase   chr    base strand coverage freqC  freqT
## 1 chr21.9764539 chr21 9764539      R       12 25.00  75.00
## 2 chr21.9764513 chr21 9764513      R       12  0.00 100.00
## 3 chr21.9820622 chr21 9820622      F       13  0.00 100.00
## 4 chr21.9837545 chr21 9837545      F       11  0.00 100.00
## 5 chr21.9849022 chr21 9849022      F      124 72.58  27.42
```

大多数情况下，亚硫酸氢盐测序实验包含实验组（test）和对照组（control）样本。实验组样本可能来自疾病组织，而对照组样本可能来自健康组织。你可以通过提供 `treatment` 向量选项来读入一组具有实验组/对照组条件的甲基化位点判定文件。treatment 向量定义了样本分组，它对差异甲基化分析非常重要。为了后续分析的顺利进行，file.list、sample.id 和 treatment 选项的顺序应当一致。在下面的例子中，前两个文件的样本 ID 分别为 "test1" 和 "test2"，根据 treatment 向量，它们属于同一组；第三和第四个文件的样本 ID 为 "ctrl1" 和 "ctrl2"，同样根据 treatment 向量，它们属于同一组。我们首先获取文件路径列表并查看其内容。

```r
library(methylKit)
file.list = list( system.file("extdata", 
                             "test1.myCpG.txt", package = "methylKit"),
                 system.file("extdata", 
                             "test2.myCpG.txt", package = "methylKit"),
                 system.file("extdata", 
                             "control1.myCpG.txt", package = "methylKit"),
                 system.file("extdata", 
                             "control2.myCpG.txt", package = "methylKit") )
```

如果你查看 `file.list` 变量的内容，会发现它只是一个简单的文件路径列表。每个文件包含某个给定样本的甲基化判定结果。现在，我们可以用 `methRead()` 函数读入这些文件。

```r
# read the files to a methylRawList object: myobj
myobj=methRead(file.list,
           sample.id=list("test1","test2","ctrl1","ctrl2"),
           assembly="hg18",
           treatment=c(1,1,0,0),
           context="CpG"
           )
```

methylkit 也可以读入 Bismark 甲基化比对器输出的制表符分隔的 bedgraph 类格式。在这种情况下，我们需要向 `methRead()` 函数提供 `pipeline="bismarkCoverage"` 或 `pipeline="bismarkCytosineReport"`。除了上面提到的选项之外，methylKit 还可以读入任何具有通用格式的制表符分隔文本文件，例如来自 #link("http://code.google.com/p/bsmap/")[BSMAP] 的甲基化比值文件。示例见 #link("http://zvfak.blogspot.com/2012/10/how-to-read-bsmap-methylation-ratio.html")[这里]。

在继续之前，让我们看看 `myobj` 中存储了哪些信息。它在技术上是一个 `methylRawList` 对象，本质上是一个由 `methylRaw` 对象组成的列表。这些对象保存了 C 的基因组位置、甲基化 C 和未甲基化 C 的信息。

```r
## inside the methylRawList object
length(myobj)
```

```
## [1] 4
```

```r
head(myobj[[1]])
```

```
##     chr   start     end strand coverage numCs numTs
## 1 chr21 9764513 9764513      -       12     0    12
## 2 chr21 9764539 9764539      -       12     3     9
## 3 chr21 9820622 9820622      +       13     0    13
## 4 chr21 9837545 9837545      +       11     0    11
## 5 chr21 9849022 9849022      +      124    90    34
## 6 chr21 9853296 9853296      +       17    10     7
```

=== 进一步的质量检查
<further-quality-check>
在继续深入之前，先检查一下数据的样子总是个好主意。例如，甲基化值通常应呈双峰分布。这可以通过 `getMethylationStats()` 函数来检查。正常情况下，我们应该能看到双峰分布。如果明显偏离双峰性，可能是实验质量不佳所致，例如亚硫酸氢盐处理出现问题。下面我们展示如何使用 `getMethylationStats()` 函数获得这些图。结果如 #ref(<fig-methStats>) 所示。正如预期的那样，它呈双峰分布，大多数 CpG 要么具有高甲基化，要么具有低甲基化。

```r
getMethylationStats(myobj[[2]],plot=TRUE,both.strands=FALSE)
```

#figure(image("../figures/methStats-1.png", width: 55.0%),
  caption: [     数据集中所有 CpG 甲基化值的直方图。   ]
)
<fig-methStats>

此外，我们可能还想查看覆盖度值。默认情况下，methylkit 只处理覆盖度至少为 10X 的碱基，但这一设置可以更改。覆盖度异常高的碱基通常值得警惕，这可能表明实验流程中存在 PCR 偏倚问题。可以使用下面所示的 `getCoverageStats()` 函数查看总体覆盖度统计信息，所得图形如 #ref(<fig-coverageStats>) 所示。

```r
getCoverageStats(myobj[[2]],plot=TRUE,both.strands=FALSE)
```

#figure(image("../figures/coverageStats-1.png", width: 55.0%),
  caption: [     每个 CpG 的 log10 读段计数直方图。   ]
)
<fig-coverageStats>

基于覆盖度对样本进行过滤可能会很有用。特别是，如果我们的样本受到 PCR 偏倚的影响，那么丢弃读段覆盖度非常高的碱基会很有帮助。此外，我们还希望丢弃读段覆盖度较低的碱基；足够高的读段覆盖度能够提高统计检验的效能。下面的代码对一个 `methylRawList` 进行过滤，丢弃覆盖度低于 10X 的碱基，同时也丢弃每个样本中覆盖度高于第 99.9 百分位数的碱基。

```r
filtered.myobj=filterByCoverage(myobj,lo.count=10,lo.perc=NULL,
                                      hi.count=NULL,hi.perc=99.9)
```

=== 将样本合并为单一表格
<merging-samples-into-a-single-table>
当我们最初读取文件时，每个文件都作为独立的实体存储。如果我们想以任何方式比较样本，就需要构建一个统一的数据结构，其中包含在大多数样本中都有覆盖的 CpG。`unite()` 函数会基于每个样本中覆盖的 CpG 创建一个新对象。

```r
## we use :: notation to make sure unite() function from methylKit is called
meth=methylKit::unite(myobj, destrand=FALSE)
```

我们来看一下 `methylBase` 对象的数据内容：

```r
head(meth)
```

```
##     chr   start     end strand coverage1 numCs1 numTs1 coverage2 numCs2 numTs2
## 1 chr21 9853296 9853296      +        17     10      7       333    268     65
## 2 chr21 9853326 9853326      +        17     12      5       329    249     79
## 3 chr21 9860126 9860126      +        39     38      1        83     78      5
## 4 chr21 9906604 9906604      +        68     42     26       111     97     14
## 5 chr21 9906616 9906616      +        68     52     16       111    104      7
## 6 chr21 9906619 9906619      +        68     59      9       111    109      2
##   coverage3 numCs3 numTs3 coverage4 numCs4 numTs4
## 1        18     16      2       395    341     54
## 2        16     14      2       379    284     95
## 3        83     83      0        41     40      1
## 4        23     18      5        37     33      4
## 5        23     14      9        37     27     10
## 6        22     18      4        37     29      8
```

默认情况下，`unite()` 函数会生成在所有样本中都有覆盖的碱基/区域。这一要求可以通过 `unite()` 函数中的 `min.per.group` 选项来放宽。

```r
# creates a methylBase object, 
# where only CpGs covered with at least 1 sample per group will be returned

# there were two groups defined by the treatment vector, 
# given during the creation of myobj: treatment=c(1,1,0,0)
meth.min=unite(myobj,min.per.group=1L)
```

=== 过滤 CpG
<filtering-cpgs>
在探索性分析之前，甚至在差异甲基化等下游分析之前，我们可能都需要进一步过滤 CpG。对于探索性分析来说，观察样本之间如何相互关联通常是我们感兴趣的，因此在做这件事之前，我们可能希望先去除没有变异的 CpG。或者，我们可能要去除那些可能是 C-\>T 突变的 C。首先，我们展示如何基于变异程度进行过滤。下面，我们以矩阵形式提取各 CpG 的甲基化百分比值，计算每个 CpG 的标准差，并基于标准差进行过滤。我们还用 `hist()` 函数绘制了每个 CpG 标准差的分布，所得图形如 #ref(<fig-methVar>) 所示。

```r
pm=percMethylation(meth) # get percent methylation matrix
mds=matrixStats::rowSds(pm) # calculate standard deviation of CpGs
head(meth[mds>20,])
```

```
##      chr   start     end strand coverage1 numCs1 numTs1 coverage2 numCs2 numTs2
## 11 chr21 9906681 9906681      +        21     12      9        60     56      4
## 12 chr21 9906694 9906694      +        21      9     12        60     53      7
## 13 chr21 9906700 9906700      +        13      6      7        53     43     10
## 14 chr21 9906714 9906714      +        14      3     11        41     37      4
## 18 chr21 9906873 9906873      +        12      8      4        41     33      8
## 23 chr21 9927527 9927527      +        17      5     12        40     22     18
##    coverage3 numCs3 numTs3 coverage4 numCs4 numTs4
## 11        37     14     23        26     11     15
## 12        39     16     23        26     15     11
## 13        30      8     22        23     10     13
## 14        25     19      6        21     19      2
## 18        15      4     11        22      7     15
## 23        32     32      0        14     11      3
```

```r
hist(mds,col="cornflowerblue",xlab="Std. dev. per CpG")
```

#figure(image("../figures/methVar-1.png", width: 55.0%),
  caption: [     每个 CpG 标准差的直方图。   ]
)
<fig-methVar>

现在，假设我们知道 C-\>T 突变的位置。这些位置应当从分析中去除，因为它们并不代表由亚硫酸氢盐处理引起的转化。突变位置存储在一个 `GRanges` 对象中，我们可以利用它来去除与突变重叠的 CpG。为了执行重叠操作，我们将把 methylKit 对象转换为 `GRanges` 对象，并在 `[ ]` 中使用 `%over%` 函数进行过滤。返回的对象仍然是 methylKit 对象。

```r
library(GenomicRanges)
# example SNP
mut=GRanges(seqnames=c("chr21","chr21"),
            ranges=IRanges(start=c(9853296, 9853326),
                           end=c( 9853296,9853326)))

# select CpGs that do not overlap with mutations
sub.meth=meth[! as(meth,"GRanges") %over% mut,]
nrow(meth)
```

```
## [1] 963
```

```r
nrow(sub.meth)
```

```
## [1] 961
```

=== 样本聚类
<clustering-samples>
聚类用于依据相似性对数据点进行分组。这是一个一般性的概念，可以由许多不同的算法来实现，我们在 #ref(<sec-unsupervisedLearning>) 中介绍了聚类以及多种重要的聚类算法。在 DNA 甲基化的情境中，我们试图找出彼此相似的样本。例如，如果我们对 3 个心脏样本和 4 个肝脏样本进行了测序，那么我们预期在 DNA 甲基化空间中，肝脏样本彼此之间会比它们与心脏样本之间更相似。

下面的函数将对样本进行聚类并绘制树状图。它将使用相关距离，即 $1 - rho$，其中 $rho$ 为样本对之间的相关系数。聚类树将使用 "ward" 方法绘制。这一特定变体采用 "bottom up"（自底向上）的策略：每个数据点最初各自构成一个簇，随着层级的上升，成对的簇被逐步合并。在 Ward 方法中，与其他可能的合并操作相比，如果某次合并能使方差最小化，那么这两个簇就会被合并。这种自底向上的方法有助于构建展示簇间关系的树状图。聚类结果如 #ref(<fig-clusterMethPlot>) 所示。

```r
clusterSamples(meth, dist="correlation", method="ward", plot=TRUE)
```

#figure(image("../figures/clusterMethPlot-1.png"),
  caption: [     使用相关距离和 Ward 方法进行层次聚类得到的样本树状图。   ]
)
<fig-clusterMethPlot>

```
## 
## Call:
## hclust(d = d, method = HCLUST.METHODS[hclust.method])
## 
## Cluster method   : ward.D 
## Distance         : pearson 
## Number of objects: 4
```

设置 `plot=FALSE` 将返回一个树状图对象，用户可以对其进行操作，也可以将其传入其他能够处理树状图的用户函数。

```r
hc = clusterSamples(meth, dist="correlation", method="ward", plot=FALSE)
```

=== 主成分分析
<principal-component-analysis>
主成分分析（PCA）是一种数学变换，它将（可能）相关的变量变换为若干互不相关的变量，这些变量被称为主成分。通过这种变换得到的各成分按如下方式定义：第一主成分具有最高的方差，并解释了数据中的大部分变异。我们在 #ref(<sec-unsupervisedLearning>) 中已经介绍了 PCA 及其他类似方法。下面的函数将绘制展示各成分重要性的碎石图（scree plot），结果如 #ref(<fig-pcaMethScree>) 所示。

```r
PCASamples(meth, screeplot=TRUE)
```

#figure(image("../figures/pcaMethScree-1.png", width: 55.0%),
  caption: [     主成分解释方差的碎石图。   ]
)
<fig-pcaMethScree>

我们还可以绘制 PC1 和 PC2 轴，以及样本在这两个轴上的散点图，这将揭示样本在这些新维度中是如何聚集的。与聚类树状图类似，我们希望相似的样本在散点图上彼此靠近。如果不是这样，则可能表明实验存在问题，例如批次效应。下面的函数将样本绘制在主成分轴上的这类散点图中。所得图形如 #ref(<fig-pcaMethScatter>) 所示。

```r
pc=PCASamples(meth,obj.return = TRUE, adj.lim=c(1,1))
```

#figure(image("../figures/pcaMethScatter-1.png", width: 55.0%),
  caption: [     绘制在主成分上的样本。   ]
)
<fig-pcaMethScatter>

在本例中，我们还从绘图函数返回了一个对象。这是 `prcomp()` 函数的输出，其中包含可能有用的载荷（loadings）和特征向量。你也可以使用 `percMethylation()` 和 `prcomp()` 自行进行 PCA 分析。在上面的例子中，甲基化矩阵被转置了。这使我们能够在 PCA 散点图上比较样本之间的距离。

== 提取感兴趣区域：差异甲基化与区段划分
<extracting-interesting-regions-differential-methylation-and-segmentation>
在分析 DNA 甲基化数据时，我们通常会寻找与其余甲基化组不同或与参考甲基化组不同的区域。这些区域就是所谓的“感兴趣区域”。它们通常标记着与基因调控相关的重要基因组特征，而基因调控又决定了细胞类型。因此，找出这类区域并作进一步分析，以了解我们的生物学样本或回答特定的研究问题，是普遍关注的目标。下面我们将介绍定义“感兴趣区域”的两种方法。

=== 差异甲基化
<differential-methylation>
在获得每个碱基的甲基化比例之后，接下来通常要考察甲基化谱之间的差异。当存在多个样本组、且每组代表一个独立的生物学实体或处理时，通常需要找出在各样本组之间甲基化比例不同的碱基或区域。这些在样本间甲基化比例不同的碱基或区域分别被称为差异甲基化 CpG 位点（DMCs）和差异甲基化区域（DMRs）。由于与基因调控的表观遗传控制相关，它们已被证明在多种不同疾病中发挥作用。此外，由于在基因调控中发挥作用，DNA 甲基化谱可以具有高度的组织特异性 \(Schübeler 2015)。在研究正常细胞与病变细胞时，DNA 甲基化蕴含的信息十分丰富，因为它还可以作为生物标志物。例如，大范围异常甲基化基因组区域的存在是许多类型癌症的标志性特征 \(Ehrlich 2002)。基于上述原因，研究差异甲基化通常是进行亚硫酸氢盐测序的主要目标之一。

==== Fisher 精确检验
<fishers-exact-test>
差异 DNA 甲基化通常通过比较测试样本相对于对照中甲基化 C 的比例来计算。在这类样本对（即测试与对照）之间的简单比较中，可以使用 Fisher 精确检验等方法。如果存在重复，可以将重复在组内合并为每组一个样本。然而，这种策略并未考虑重复之间的生物学变异。下面我们将展示如何通过 `methylKit` 中的 `calculateDiffMeth()` 函数来比较样本对。当每个样本组只有一个样本时，`calculateDiffMeth()` 会自动应用 Fisher 精确检验。现在我们将从每组中提取一个样本并运行 `calculateDiffMeth()`，它将自动运行 Fisher 精确检验。

```r
getSampleID(meth)
new.meth=reorganize(meth,sample.ids=c("test1","ctrl1"),treatment=c(1,0))
dmf=calculateDiffMeth(new.meth)
```

如前所述，我们还可以通过将每组的 C 和 T 数目相加来合并同组的样本。这样，即使我们有重复实验，也会将其视为单个实验，从而可以应用 Fisher 精确检验。现在我们将合并样本并应用 `calculateDiffMeth()` 函数。

```r
pooled.meth=pool(meth,sample.ids=c("test","control"))
dm.pooledf=calculateDiffMeth(pooled.meth)
```

`calculateDiffMeth()` 函数会为输入 methylBase 对象中的所有碱基或区域返回 P 值。我们需要进行过滤才能得到差异甲基化的 CpG。这可以通过 `getMethlyDiff()` 函数或利用 `[ ]` 记法进行简单过滤来实现。下面我们展示如何对 `calculateDiffMeth()` 函数输出的 `methylDiff` 对象进行过滤，以获得差异甲基化的 CpG。函数参数定义了组间甲基化差异和 q 值的阈值。在这些例子中，我们要求甲基化差异达到 25%，且 q 值至少为 $0.01$。

```r
# get differentially methylated bases/regions with specific cutoffs
all.diff=getMethylDiff(dm.pooledf,difference=25,qvalue=0.01,type="all")

# get hyper-methylated
hyper=getMethylDiff(dm.pooledf,difference=25,qvalue=0.01,type="hyper")

# get hypo-methylated
hypo=getMethylDiff(dm.pooledf,difference=25,qvalue=0.01,type="hypo")

#using [ ] notation
hyper2=dm.pooledf[dm.pooledf$qvalue < 0.01 & dm.pooledf$meth.diff > 25,]
```

==== 基于逻辑回归的检验
<logistic-regression-based-tests>
基于回归的方法通常用于对甲基化水平与样本组之间的关系以及重复样本之间的变异进行建模。目前可用的各种回归方法之间的差异，源于为数据及其相关变异建模时所选择的分布不同。在最简单的情况下，可以使用线性回归对给定 CpG 或位点在各样本组间的甲基化水平进行建模。该模型通过拟合回归系数，来刻画每个 CpG 位点在各样本组间的期望甲基化比例值。因此，可以利用 t 统计量检验模型系数为零的零假设。然而，除非在回归之前对数值进行变换，否则基于线性回归的方法可能产生超出 $\[ 0 \, 1 \]$ 范围的拟合甲基化水平。另一种选择是逻辑回归（logistic regression），它可以处理严格限定在 0 和 1 之间且方差非恒定的数据，例如甲基化比例/分数值。在逻辑回归中，假设拟合值具有 $n p \( 1 - p \)$ 的变异，其中 $p$ 是给定样本的拟合甲基化比例，$n$ 是读段覆盖度。如果观测到的方差大于或小于模型所假设的方差，就称为离散不足（under-dispersion）或过离散（over-dispersion）。这种过离散/离散不足可以通过计算一个缩放因子并利用该因子调整方差估计来校正，如 $n p \( 1 - p \) s$ 所示，其中 $s$ 为缩放因子。MethylKit 可以应用逻辑回归来检验甲基化差异，并且可以选择是否进行过离散校正。在这种情况下，可以使用卡方检验或 F 检验来比较零模型与备择模型的偏差（deviance）之间的差异。零模型假设样本组与甲基化之间不存在关系，而备择模型假设二者之间存在关系，即对于构建模型所针对的给定 CpG 或区域，样本组能够预测其甲基化值。接下来，我们将使用带过离散校正的逻辑回归模型和卡方检验。

```r
dm.lr=calculateDiffMeth(meth,overdispersion = "MN",test ="Chisq")
```

==== 基于贝塔二项分布的检验
<betabinomial-distribution-based-tests>
更复杂的回归模型使用贝塔二项分布（beta-binomial distribution），在更好地对方差建模方面尤为有用。与逻辑回归类似，其观测值服从二项分布（即读段数目），但甲基化比例本身可以按照贝塔分布在样本之间变化。它可以处理 $\[ 0 \, 1 \]$ 范围内的拟合值，并且当方差大于简单逻辑模型所预期的方差时表现更好。从本质上讲，当模型存在过离散时，这些模型采用了一种不同的缩放因子计算方式。通过使用经验贝叶斯（empirical Bayes）方法，这些模型得到了进一步的改进；经验贝叶斯方法能够在基因组内的不同位点或区域之间借用信息，从而更好地估计贝塔分布的超参数（与方差相关的参数），以辅助对每个单独位点或区域的推断。现在，我们将使用一个名为 DSS 的基于贝塔二项分布的模型 \(Feng et al. 2014) 来计算差异甲基化。

```r
dm.dss=calculateDiffMethDSS(meth)
```

```
## Using internal DSS code...
```

==== 针对区域而非碱基对的差异甲基化
<differential-methylation-for-regions-rather-than-base-pairs>
到目前为止，我们处理的都是差异甲基化的胞嘧啶。然而，使用碱基对分辨率的数据存在其自身的问题。并非所有 CpG 在所有样本中都会被覆盖。即使被覆盖，其覆盖度也可能很低，这会降低检验的效能。我们可以选择以区域而非碱基对为单位开展工作。因此，比起进行碱基对分辨率的分析，在预先定义的区域上汇总甲基化信息可能更符合需求。`methylKit` 提供了执行此类分析的功能。我们既可以将整个基因组切分为具有预定义长度的窗口（tile），也可以使用预先定义的区域，例如启动子或 CpG 岛。这类区域分析通过将每个被覆盖胞嘧啶的 C 和 T 计数相加来实现，并为每个区域返回总的 C 和 T 计数。

下面的函数以 $1000$ bp 的窗口长度和 $1000$ bp 的步长对基因组进行切分，并在这些窗口上汇总甲基化信息。在这种情况下，它返回一个 `methylRawList` 对象，可以将该对象依次传入 `unite()` 和 `calculateDiffMeth()` 函数，从而得到差异甲基化区域。

```r
tiles=tileMethylCounts(myobj,win.size=1000,step.size=1000)
head(tiles[[1]],3)
```

```
##     chr   start     end strand coverage numCs numTs
## 1 chr21 9764001 9765000      *       24     3    21
## 2 chr21 9820001 9821000      *       13     0    13
## 3 chr21 9837001 9838000      *       11     0    11
```

此外，如果我们对某些特定区域感兴趣，也可以在按上文所述方法汇总甲基化信息之后，将这些区域获取为 methylKit 对象。下面的代码在一组给定的启动子区域上汇总甲基化信息，并根据输入的不同输出 `methylRaw` 或 `methylRawList` 对象。我们使用上文所用 `genomation` 函数的输出来提供启动子的位置。对于区域汇总函数，我们需要以 GRanges 对象的形式提供感兴趣的区域}。

```r
library(genomation)

# read the gene BED file
gene.obj=readTranscriptFeatures(system.file("extdata", "refseq.hg18.bed.txt", 
                                           package = "methylKit"))
promoters=regionCounts(myobj,gene.obj$promoters)

head(promoters[[1]])
```

```
##     chr    start      end strand coverage numCs numTs
## 1 chr21 10011791 10013791      -     7953  6662  1290
## 2 chr21 10119796 10121796      -     1725  1171   554
## 3 chr21 10119808 10121808      -     1725  1171   554
## 4 chr21 13903368 13905368      +       10    10     0
## 5 chr21 14273636 14275636      -      282   220    62
## 6 chr21 14509336 14511336      +     1058    55  1003
```

此外，还可以根据 DMC 之间的邻近程度和差异甲基化的方向对 DMC 进行聚类。这可以通过 methylKit 中的 `methSeg()` 函数来实现。我们将在下一节中更详细地介绍 `methSeg()` 函数。不过，它也可以接受 `getMethylDiff()` 函数的输出，因此能够作用于 DMC，从而得到差异甲基化区域。

==== 添加协变量
<adding-covariates>
在 methylKit 中，协变量同样可以被纳入分析。此时，`calculateDiffMeth()` 函数会尝试通过 logistic 回归模型将协变量的影响与处理效应分离开来。在这种情况下，我们要检验的是完整模型（同时包含处理和协变量的模型）是否优于仅含协变量的模型。如果处理（即样本分组）没有产生任何效应，完整模型对数据的解释能力就不会优于仅含协变量的模型。在 `calculateDiffMeth()` 中，这是通过以 `data.frame` 的格式提供 `covariates` 参数来实现的。下面，我们模拟甲基化数据，并添加一个表示年龄的 `data.frame`。该数据框可以包含更多的列，这些列也可以是 `factor` 变量。data.frame 的行顺序应当与 `methylBase` 对象中样本的顺序一致。下面我们用一个模拟数据集来展示这一点，其中 CpG 的甲基化值会受到样本年龄的影响。

```r
covariates=data.frame(age=c(30,80,34,30,80,40))
sim.methylBase=dataSim(replicates=6,sites=1000,
                        treatment=c(rep(1,3),rep(0,3)),
                        covariates=covariates,
                        sample.ids=c(paste0("test",1:3),paste0("ctrl",1:3)))

my.diffMeth3=calculateDiffMeth(sim.methylBase,
                               covariates=covariates,
                               overdispersion="MN",
                               test="Chisq",mc.cores=1)
```

=== 甲基化区段划分
<methylation-segmentation>
对甲基化动态的分析并不只局限于跨样本的差异甲基化区域。除此之外，考察同一样本内部的甲基化谱同样令人感兴趣。通常，甲基化谱中的低谷会精确指示出调控区域，例如与 CG 密集的 CpG 岛共定位的基因启动子。另一方面，许多基因体区域被广泛甲基化且 CpG 含量低 \(Bock et al. 2012)。这些观察结果描述了一种双峰模型：根据 CpG 的局部密度，区域要么高甲基化，要么低甲基化 \(Lövkvist et al. 2016)。然而，鉴于在小鼠和人类的多能胚胎干细胞以及神经祖细胞中都检测到了 CpG 含量低而局部甲基化水平降低（平均 30%）的区域，另一种模型似乎也是合理的 \(Stadler et al. 2011a)。这些低甲基化区域（LMRs）位于启动子远端，与 CpG 岛几乎不重叠，并与 p300 结合位点和 H3K27ac 富集等增强子标记相关。

现在我们将尝试对 H1 人胚胎干细胞系的一部分进行分割。MethylKit }使用变点分析来分割甲基化组。在变点分析中，会记录全基因组甲基化信号的变点，并将基因组划分为相邻变点之间的区域。每个区段内的 CpG 彼此之间的相似性高于它们与下一个区段中 CpG 的相似性。分割之后，methylKit 函数 `methSeg()` 会识别出各区段，这些区段随后会使用混合模型方法被进一步聚类为若干区段类别。这种聚类仅基于各区段的平均甲基化水平，能够检测出与 Stadler 等人 \(Stadler et al. 2011b) 中提到的非甲基化区域（UMR）、低甲基化区域（LMR）和完全甲基化区域（FMR）相当的不同甲基化组特征。下面的代码片段将 H1 细胞系的甲基化数据读取为 `GRanges` 对象，并运行分割，最多可能划分出多类区段。混合模型利用一种称为贝叶斯信息准则（BIC）的统计量来确定最优的区段数量。BIC 是一种基于模型似然性的统计量，可以帮助我们选择对数据拟合更好的模型。我们通过 `G=1:4` 参数设定了要尝试的区段类别数。`minSeg` 参数与区段中 CpG 的最小数量有关。函数 `methSeg()` 会输出一幅用于分割诊断的图。该图如 #ref(<fig-segDiag>) 所示。图中展示了每个区段类别中区段的甲基化值和长度，以及不同区段数量对应的 BIC。

```r
# read methylation data

methFile=system.file("extdata","H1.chr21.chr22.rds",
                     package="compGenomRData")
mbw=readRDS(methFile)

# segment the methylation data
res=methSeg(mbw,minSeg=10,G=1:4,
            join.neighbours = TRUE)
```

#figure(image("../figures/segDiag-1.png", width: 90.0%),
  caption: [     不同图中所展示的分割特征。左上：每个区段类别中每个区段的平均甲基化值。中上：以箱线图展示的每个区段类别中各区段的长度。右上：每个区段类别中的区段数量。左下：区段甲基化值的分布。右下：不同区段类别数对应的 BIC   ]
)
<fig-segDiag>

在本例中，我们知道 BIC 在 4 个区段类别之后不会再有太大改善。现在，我们来看一下各区段类别的特征。我们将把区段的平均甲基化值与区段长度绘制成散点图；绘图结果如 #ref(<fig-segplot>) 所示。

```r
# plot 
plot(res$seg.mean,
     log10(width(res)),pch=20,
     col=scales::alpha(rainbow(4)[as.numeric(res$seg.group)], 0.2),
     ylab="log10(length)",
     xlab="methylation proportion")
```

#figure(image("../figures/segplot-1.png", width: 55.0%),
  caption: [     区段平均甲基化值与区段长度的散点图。每个点都是由 #emph[methSeg()] 函数识别出的一个区段。   ]
)
<fig-segplot>

甲基化水平超过 70% 的高甲基化区段类别通常更长；其中位长度为 17889 bp。甲基化值最低的区段类别的中位长度为 1376 bp，而最短的区段类别具有低到中等水平的甲基化，其中位长度为 412 bp。

=== 处理大文件
<working-with-large-files>
我们可能希望在 R 中使用多个样本的全基因组甲基化数据来进行差异甲基化分析。问题在于，对于全基因组实验，文件大小很容易从数百 MB 达到数 GB，除非能够使用配备大容量内存的高性能计算集群（HPC），否则在内存（RAM）中处理多个这样的文件可能会变得不可行。如果我们想使用内存有限的台式机或笔记本电脑，要么需要将分析限制在数据的一个子集上，要么需要使用能够应对这种情况的软件包。

methylKit 包通过利用平面文件数据库来替代内存中的对象，从而具备处理大文件和大量样本的能力。除元信息外，其内部数据具有表格结构，存储相关 CpG 碱基所在的染色体、起始/终止位置和链信息，这与 BED、GFF 或 SAM 等许多其他生物数据格式类似。将这些表格数据导出为 TAB 分隔文件，并确保其按位置排序后，就可以使用通用的 #link("http://www.htslib.org/doc/tabix.html")[tabix 工具] 对其进行索引。总的来说，tabix 索引是 BAM 索引在通用 TAB 分隔文件上的推广。它继承了 BAM 索引的所有优点，包括数据压缩，以及每次查询只需少量 seek 函数调用即可实现的高效随机访问 \(Li 2011)。`MethylKit` 依赖于 #link("http://bioconductor.org/packages/release/bioc/html/Rsamtools.html")[`Rsamtools`]，后者为 R 实现了 tabix 功能。这样一来，methylKit 的内部对象就可以高效地以压缩文件的形式存储在磁盘上，同时仍能被快速访问。另一个优点是，已有的压缩文件可以在交互式会话中加载，从而便于备份和转移中间分析结果。

`methylKit` 在多个函数中提供了以 tabix 格式存储对象的能力。每个 methylKit 对象都有其对应的基于 tabix 的平面文件数据库版本。例如，在读取甲基化位点判定（methylation call）文件时，可以提供 `dbtype` 参数，这将创建基于 tabix 的对象。

```r
 myobj=methRead( file.list,
               sample.id=list("test1","test2","ctrl1","ctrl2"),
               assembly="hg18",treatment=c(1,1,0,0),
               dbtype="tabix") 
```

基于 tabix 的对象的优点当然是节省内存，并且在差异甲基化计算中能够更高效地并行化。然而，由于每创建一个新对象时数据都会被写入文件并进行索引，与内存中的对象相比，在某些分析步骤中使用基于 tabix 的对象会较慢。

== DMR/DMC 与区段的注释
<annotation-of-dmrsdmcs-and-segments>
通过差异甲基化或区段化（segmentation）分析得到的感兴趣区域，通常需要与基因组注释数据集进行整合。如果没有这种整合，差异甲基化或区段化结果将难以从生物学角度加以解释。最常见的注释任务是查看感兴趣区域相对于基因、基因组成部分以及调控区域的位置：它们主要占据启动子、内含子还是外显子区域？它们是否与重复序列重叠？它们是否与其他表观基因组标记或长程调控区域重叠？这些问题并非甲基化所特有——几乎所有通过全基因组研究得到的感兴趣区域都需要面对这类问题。因此，已经有许多软件工具可以生成此类注释。其中之一是 Bioconductor 包 #link("http://bioconductor.org/packages/release/bioc/html/genomation.html")[`genomation`]\(Akalin et al. 2015)。它可用于注释 DMR/DMC，还可用于将基因组上的甲基化比例与其他定量信息相整合，并生成元基因图（meta-gene plot）或热图。下面，我们读取一个包含转录本的 BED 文件，并用它为 DMC 添加启动子/内含子/外显子/基因间区注释。`genomation::readTranscriptFeatures()` 函数读取 BED12 文件，计算启动子、外显子和内含子的坐标，随后的函数则利用这些信息进行注释。

```r
library(genomation)

# read the gene BED file
transcriptBED=system.file("extdata", "refseq.hg18.bed.txt", 
                                           package = "methylKit")
gene.obj=readTranscriptFeatures(transcriptBED)
#
# annotate differentially methylated CpGs with 
# promoter/exon/intron using annotation data
#
annotateWithGeneParts(as(all.diff,"GRanges"),gene.obj)
```

```
##   promoter       exon     intron intergenic 
##      28.24      15.27      33.59      58.02 
##   promoter       exon     intron intergenic 
##      28.24       0.00      13.74      58.02 
## promoter     exon   intron 
##     0.29     0.03     0.17 
##    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
##       5     815   49918   52410   94644  313528
```

类似地，我们可以读取 CpG 岛注释，并用它来注释我们的差异甲基化碱基/区域。

```r
# read the shores and flanking regions and name the flanks as shores 
# and CpG islands as CpGi
cpg.file=system.file("extdata", "cpgi.hg18.bed.txt", 
                                        package = "methylKit")
cpg.obj=readFeatureFlank(cpg.file,
                           feature.flank.name=c("CpGi","shores"))
```

```
## Warning: 'GenomicRangesList' is deprecated.
## Use 'GRangesList(..., compress=FALSE)' instead.
## See help("Deprecated")
```

```r
#
# convert methylDiff object to GRanges and annotate
diffCpGann=annotateWithFeatureFlank(as(all.diff,"GRanges"),
                                    cpg.obj$CpGi,cpg.obj$shores,
                         feature.name="CpGi",flank.name="shores")
```

除此之外，DMR/DMC 可能与基因调控的变化相关。将它们与已知的转录因子结合位点、基序或组蛋白修饰进行重叠分析可能会很有价值。对于这类分析而言，这些本质上就是简单的重叠操作。你可以使用 `genomation::annotateWithFeature()` 函数或 #ref(<sec-genomicIntervals>) 中展示的任何其他方法，也可以使用 #ref(<sec-chipseq>) 中展示的方法进行基序发现（motif discovery）。

=== 利用基因或基因集进行进一步注释
<further-annotation-with-genes-or-gene-sets>
对 DMR/DMC 进行注释的下一个显而易见的步骤，是弄清它们与哪些基因相关联。弄清哪些基因与你的感兴趣区域相关，有助于更好地理解甲基化变化的生物学意义。一旦得到了基因集，就可以按照 #ref(<sec-rnaseqanalysis>) 或 #ref(<sec-multiomics>) 中所示的方法进行基因集分析。还有一些软件包，例如 #link("https://www.bioconductor.org/packages/release/bioc/html/rGREAT.html")[`rGREAT`]，能够同时将 DMR 或任何其他感兴趣区域关联到基因，并进行基因集分析。

== 可用于甲基化分析的其他 R 包
<other-r-packages-that-can-be-used-for-methylation-analysis>
- #link("http://bioconductor.org/packages/release/bioc/html/genomation.html")[DSS] 采用经验贝叶斯调节离散度的 beta-二项模型。
- #link("http://bioconductor.org/packages/release/bioc/html/BSseq.html")[BSseq] 使用平滑和基于线性回归的检验进行区域差异甲基化分析。
- #link("http://bioconductor.org/packages/release/bioc/html/BiSeq.html")[BiSeq] 使用 beta-二项模型进行区域差异甲基化分析。
- #link("http://bioconductor.org/packages/release/bioc/html/MethylSeekR.html")[MethylSeekR]：使用 HMM 和阈值进行甲基化组分割。
- #link("http://bioconductor.org/packages/release/bioc/html/QuasR.html")[QuasR]：甲基化感知的比对与甲基化位点判定，以及类似 fastQC 的 fastq 原始数据质量检查功能。

== 习题
<exercises>
=== 差异甲基化
<differential-methylation-1>
本练习的主要目标是获得两组样本之间的差异甲基化胞嘧啶：IDH-mut（携带 IDH 突变的 AML 患者）vs.~NBM（正常骨髓样本）。

+ 从 GEO 下载甲基化位点判定文件。methlKit 使用默认的 `methRead` 参数即可读取这些文件。\[难度：#strong[初级]\]

#figure(
  align(center)[#table(
    columns: 2,
    align: (auto,left,),
    table.header([样本], [链接],),
    table.hline(),
    [IDH1\_rep1], [#link("https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSM919990&format=file&file=GSM919990%5FIDH%2Dmut%5F1%5FmyCpG%2Etxt%2Egz")[链接]],
    [IDH1\_rep2], [#link("https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSM919991&format=file&file=GSM919991%5FIDH%5Fmut%5F2%5FmyCpG%2Etxt%2Egz")[链接]],
    [NBM\_rep1], [#link("https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSM919982&format=file&file=GSM919982%5FNBM%5F1%5FmyCpG%2Etxt%2Egz")[链接]],
    [NBM\_rep2], [#link("https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSM919984&format=file&file=GSM919984%5FNBM%5F2%5FRep1%5FmyCpG%2Etxt%2Egz")[链接]],
  )]
  , kind: table
  )

读取文件的示例代码：

```r
library(methylKit)
m=methRead("~/Downloads/GSM919982_NBM_1_myCpG.txt.gz",
           sample.id = "idh",assembly="hg18")
```

#callout[
#set enum(numbering: "1.", start: 2)
+ 寻找差异甲基化胞嘧啶。如果需要节省时间，可以只使用 chr1 和 chr2。你可以在下载文件后，用 R 或 Unix 对其进行子集化。这些文件对应人类基因组的 hg18 组装版本。\[难度：#strong[初级]\]
+ 描述差异甲基化的总体趋势，对大多数 CpG 而言，主要效应是什么？\[难度：#strong[中级]\]
+ 将差异甲基化胞嘧啶（DMCs）注释为启动子/内含子/外显子？\[难度：#strong[初级]\]
+ 哪些基因距离 DMCs 最近？\[难度：#strong[中级]\]
+ 你能否在 R 中或通过基于网页的工具进行基因集分析？\[难度：#strong[高级]\]
]

=== 甲基化组分割
<methylome-segmentation>
本练习的主要目标是学习如何进行甲基化组分割，以及如何开展用于注释和数据整合的下游分析。

+ 从 #link("http://egg2.wustl.edu/roadmap/web_portal/processed_data.html#MethylData")[Roadmap Epigenomics 网站] 下载人胚胎干细胞（H1 细胞系）的甲基化 bigWig 文件。要理解该网站的结构以及应该使用哪个 bigWig 文件，可能需要花一些时间，而这正是练习的一部分。除非另有说明，你将下载的文件都是针对 hg19 基因组版本的。\[难度：#strong[初级]\]
+ 对 hESC 甲基化组进行分割。如果对全基因组操作耗时过长，可以只使用 chr1。\[难度：#strong[中级]\]
+ 对片段进行注释，并标注每个片段类别所重叠的基于基因的特征类型（启动子/外显子/内含子）。\[难度：#strong[初级]\]
+ 对于每种区段类型，请使用 Roadmap Epigenome 数据库中的 chromHMM 注释对这些区段进行注释，该数据库可在 #link("https://egg2.wustl.edu/roadmap/web_portal/chr_state_learning.html#core_15state")[此处] 获取。你应该使用的具体文件在 #link("https://egg2.wustl.edu/roadmap/data/byFileType/chromhmmSegmentations/ChmmModels/coreMarks/jointModel/final/E003_15_coreMarks_mnemonics.bed.gz")[此处]。这是一个包含 chromHMM 注释的 bed 文件。chromHMM 注释是由基于隐马尔可夫模型的机器学习算法识别出的基因组区域，这些区段对应于活跃启动子、增强子、活跃转录、绝缘子等。chromHMM 模型利用组蛋白修饰 ChIP-seq 以及可能的其他 ChIP-seq 数据集来注释基因组。\[难度：#strong[高级]\]
