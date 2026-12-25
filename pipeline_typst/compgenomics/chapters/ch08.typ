#import "../template.typ": *
#import "../cetzfigs.typ": *

= RNA-seq 分析
<sec-rnaseqanalysis>
#emph[章节作者]：#strong[Bora Uyar]

RNA 测序（RNA-seq）自问世以来已被证明是一种革命性的工具。在过去十年中，RNA-seq 所产生数据的通量、准确性和分辨率对转录组学研究起到了重要的推动作用 \(Wang et al. 2009)。转录组测序有多种应用，每种应用可能由不同的工具链组成，而每种工具又有许多替代选择 \(Conesa et al. 2016)。在本章中，我们将演示一个进行差异表达分析的常用工作流程，并介绍 GO 词条分析和基因集富集分析等下游应用。我们假设测序数据是使用某种 NGS 测序平台生成的。在适当的情况下，我们将为读者提供多种替代方案，既包括执行所演示分析的其他工具，也包括根据不同生物学问题对同一测序数据的其他应用方式。

== 什么是基因表达？
<what-is-gene-expression>
基因表达这一术语用于描述一个基因通过其分子产物的活性对细胞整体功能和表型所做的贡献，而这些分子产物由该基因特定的核苷酸序列编码。RNA 是基因所编码的初级产物，它在细胞核中被转录。其中一类 RNA 分子——信使 RNA——会被从细胞核转运到细胞质，在细胞质中，细胞的翻译机器将 mRNA 的核苷酸序列翻译成蛋白质。在给定细胞中，有功能的蛋白质集合是决定细胞形态、功能和表型的首要因素。由于蛋白质对细胞命运起着首要作用，大多数分子生物学文献都聚焦于蛋白质编码基因。然而，真核生物的基因库中有更大一部分为非编码基因所占据，这些基因编码的 RNA 分子并不被翻译成蛋白质，却执行着许多重要的细胞功能。总而言之，基因表达一词指的是一个基因的蛋白质编码产物或非编码产物的综合活性。

在细胞中，基因产物要经过多层质量控制和修饰的作用，直到最终产物获得特定功能。这些调控层次包括表观遗传、转录、转录后、翻译及翻译后调控机制，其中后两者仅适用于蛋白质编码基因。一个蛋白质或 RNA 分子只有在恰当的时间、于正确的细胞区室中产生，带有必要的碱基或氨基酸修饰，具有正确的二级/三级结构（或在适用之处呈无结构状态），并且有其他代谢物或分子可供利用——这些分子是形成复合物、共同完成某种细胞功能所必需的——才能发挥功能。然而，传统上，基因产物的拷贝数被视为基因活性的定量度量。尽管这种方法并不能反映决定一个功能性分子的全部复杂性，但对来自某个基因的转录本丰度进行定量已被证明是理解基因功能的一种经济高效的方法。

== 检测基因表达的方法
<methods-to-detect-gene-expression>
对基因表达水平偏离基线程度的定量，可以为我们提供线索，了解哪些基因实际上对诸如疾病结局或细胞/组织身份等至关重要。检测和定量基因表达的方法已经从低通量方法——例如使用带荧光蛋白产物的报告基因来判断某个单一基因是否表达——发展到高通量方法，例如大规模并行 RNA 测序，后者能够以单核苷酸分辨率刻画最大真核基因组中编码的数以万计的不同转录本的丰度。

== 利用高通量测序技术进行基因表达分析
<gene-expression-analysis-using-high-throughput-sequencing-technologies>
随着第二代（又称下一代或高通量）测序技术的出现，单次实验能够检测表达水平的基因数量已经增加到了数万个基因的量级。因此，这一过程的瓶颈已经变成了数据分析，而不是数据产生。要从数据中获得有意义的结果，需要用到许多统计方法和计算工具，因为这些数据在带来大量有价值信息的同时，也伴随着大量噪声来源。所幸，经过多年的发展，RNA-seq 分析的大多数步骤已经相当成熟。下面我们将首先介绍如何从一次 Illumina 测序得到的原始 fastq 读段获得读段计数表，随后我们将在 R 中演示如何处理计数表、进行病例-对照差异表达分析，以及开展一些下游的功能富集分析。

=== 原始数据处理
<processing-raw-data>
==== 质量检查与读段处理
<quality-check-and-read-processing>
在任何涉及高通量短读段测序的实验中，第一步都应该是在开始任何下游分析之前检查读段的测序质量。输入序列的质量对于从实验得出的生物学结论的可信度具有根本性的重要意义。我们已在 #ref(<sec-processingReads>) 中介绍过质量检查与处理，那些工具和工作流程同样适用于 RNA-seq 分析。

==== 提高质量
<improving-the-quality>
RNA-seq 分析流程的第二步是提高输入读段的质量。当测序质量非常好时，这一步可以被视为可选步骤。然而，即使是质量最高的测序数据集，这一步仍可能提升输入序列的质量。最常见的、可以被过滤掉的技术伪影是污染测序读段的接头序列，以及通常出现在序列末端的低质量碱基。该领域常用的工具（trimmomatic \(Bolger et al. 2014)、trimGalore \(Andrews 2010)）同样不是用 R 编写的，不过也有一些 R 库可以实现相同的功能，例如 QuasR \(Gaidatzis et al. 2015)（见 `QuasR::preprocessReads` 函数）和 ShortRead \(Morgan et al. 2009)（见 `ShortRead::filterFastq` 函数）。其中一些方法将在 #ref(<sec-processingReads>) 中介绍。

测序质量控制和读段预处理这两个步骤可以被多次执行，直到序列数据达到令人满意的质量水平，然后再进入下游分析步骤。

=== 比对
<alignment>
当序列达到较理想的质量水平后，就可以对基因的表达水平进行定量了。具体做法是：首先将序列比对到参考基因组上，然后将比对后的读段与基因注释进行匹配，从而统计比对到每个基因上的读段数目。如果所研究的物种具有注释完善的转录组，也可以将读段直接比对到转录本序列而非参考基因组上。在没有高质量参考基因组或转录组的情况下，则可以从序列出发从头（de novo）组装转录组，进而对基因/转录本的表达水平进行定量。

对于 RNA-seq 读段比对而言，除了参考基因组和注释的可获得性之外，选择比对工具时最重要的考虑因素可能是：比对方法是否考虑到了测序读段中不含内含子区域、而目标基因组中可能存在内含子这一情况。因此，选择能够处理可变剪接的比对工具十分重要。在最基本的情形下，一条来自外显子—外显子连接处对应 cDNA 序列的读段，在与基因组比对时需要被拆分成两部分。有多种工具考虑到了这一因素，例如 STAR \(Dobin et al. 2013)、Tophat2 \(Kim et al. 2013)、Hisat2 \(Kim et al. 2015) 以及 GSNAP \(Wu et al. 2016)。出于性能方面的考虑，大多数比对工具都是用 C/C++ 语言编写的。也有一些 R 库可以进行短读段比对，这些内容将在 #ref(<sec-processingReads>) 中讨论。

=== 定量
<quantification>
在读段比对到目标序列之后，应当已经得到了一个按坐标排序的 SAM/BAM 文件。BAM 文件包含了所有尝试比对到目标序列的读段的全部比对相关信息。这些信息最基本地包括：序列在目标序列中（如果比对上的话）匹配位置的基因组坐标（染色体、起始、终止、链方向），以及描述输入序列与目标序列之间差异的特定插入/缺失/错配。这些信息会与基因组注释（如基因/转录本模型）的基因组坐标一起使用，以统计来自某个基因/转录本的读段数量。尽管听起来简单，但仅仅通过比较注释与序列的基因组坐标来将读段分配到基因/转录本上并非易事，原因在于存在一些混杂因素，例如基因注释相互重叠、同一基因不同转录本异构体的外显子注释相互重叠，以及在缺乏链特异性测序方案时来自 DNA 两条链的注释相互重叠。因此，在读段计数时需要考虑以下几点：

+ 测序方案的链特异性：读段预期来自正链、负链，还是不区分链方向？
+ 计数模式：——在基因水平计数时：当存在相互重叠的注释时，读段应被分配到哪个特征上？工具通常会提供一个参数，让用户选择计数模式。——在转录本水平计数时：当一个基因存在多个异构体时，读段应被分配到哪个异构体上？这一考虑通常属于算法层面的设计，最终用户无法修改。

一些工具可以将比对与定量耦合在一起（例如 STAR），而另一些工具则假定比对已经完成，需要以 BAM 文件作为输入。另一方面，在转录组注释质量良好的情况下，也可以使用免比对（alignment-free）方法（Salmon \(Patro et al. 2017)、Kallisto \(Bray et al. 2016)、Sailfish \(Patro et al. 2014))来估计转录本/基因的表达水平。还有一些免参考（reference-free）的定量方法，可以先从头组装转录组，再基于该组装结果估计表达水平。这样的策略有助于发现新的转录本，或者在缺乏良好参考序列时可能是必需的。如果存在参考转录组但质量较低，可以使用基于参考的转录本组装工具（如 Cufflinks \(Trapnell et al. 2010)）来改进转录组。如果没有可用的转录本注释，则可以使用从头组装工具（如 Trinity \(Haas et al. 2013) 或 Trans-ABySS \(Robertson et al. 2010)）从零开始组装转录组。

在 R 中，可以使用以下工具进行定量：- `Rsubread::featureCounts` - `QuasR::qCount` - `GenomicAlignments::summarizeOverlaps`

=== 读段计数的样本内归一化
<within-sample-normalization-of-the-read-counts>
在完成基因表达定量（以比对到基因上的读段数表示）之后，最常见的应用就是比较该基因在不同条件下的表达情况，例如在病例—对照设计（如疾病与正常对照）中，或在时间序列（如不同发育阶段）中进行比较。这类比较有助于鉴定可能与疾病或发育轨迹异常相关的基因。然而，在比较不同条件下某个基因的读段计数之前，有多个需要注意的问题 \(Maza et al. 2013)。

- 文库大小（即测序深度）在来自测序仪流动槽不同泳道的样本之间可能存在差异。
- 较长的基因会拥有更多的读段数。
- 文库组成（即所研究转录组的相对大小）在两种不同的生物学条件下可能不同。
- 不同样本之间的 GC 含量偏差可能导致对基因的采样出现偏倚 \(Risso et al. 2011)。
- 转录本的读段覆盖度可能存在偏倚，且沿转录本呈非均匀分布 \(Mortazavi et al. 2008)。

因此，在进行比较之前需要将这些因素考虑在内。

最基本的归一化方法针对的是测序深度偏差。这类方法通过将每个基因的读段数除以某个数值再乘以 10^6 来对每个基因的读段数进行归一化。这些归一化后的值通常被称为 CPM（counts per million reads，每百万读段计数）：

- 总计数归一化（将计数除以所有计数的 #strong[总和]）
- 上四分位数归一化（将计数除以计数的 #strong[上四分位数]）
- 中位数归一化（将计数除以所有计数的 #strong[中位数]）

在 CPM 基础上改进的常用指标有 RPKM/FPKM（reads/fragments per kilobase of million reads，每百万读段中每千碱基的读段数/片段数）和 TPM（transcripts per million，每百万转录本数）。RPKM 是将 CPM 值再除以另一个因子得到的，该因子为基因的长度（以千碱基为单位）。FPKM 与 RPKM 相同，但用于双端读段。因此，RPKM/FPKM 方法首先考虑了 #strong[文库大小]，其次考虑了 #strong[基因长度]。

TPM 同样对文库大小和基因长度都进行了校正，但 TPM 方法是先用基因长度（每千碱基）对读段数进行归一化，然后将基因长度归一化后的值除以这些值的总和，再乘以 10^6。因此，对于每个文库，TPM 归一化值的总和始终等于 10^6，而 RPKM/FPKM 值的总和则不等于 10^6。所以，TPM 值比 RPKM/FPKM 值更容易解释。

=== 在 R 中计算不同的归一化方案
<computing-different-normalization-schemes-in-r>
这里我们假设有一个由原始计数组成的 RNA-seq 计数表，也就是说，每个基因的读段计数尚未经过任何归一化处理，且均为整数。计数表的行对应基因，列代表不同的样本。这里我们将使用来自一项结直肠癌研究的 RNA-seq 计数表的一个子集。我们对原始计数表进行了过滤，只保留蛋白编码基因（以提高计算速度），并且只选取了五个转移性结直肠癌样本和五个正常结肠样本。表中还有一个额外的列 `width`，包含相应基因的长度（以碱基对为单位）。基因长度对于计算 RPKM 和 TPM 值非常重要。原始计数表可以通过 SRA 项目编号 #emph[SRP029880] 从 recount2 数据库（https:\/\/jhubiostatistics.shinyapps.io/recount/）获取，实验设置及其他辅助信息可以通过 SRA 项目编号 #link("https://trace.ncbi.nlm.nih.gov/Traces/sra/?study=SRP029880")[SRP029880\`] 从 NCBI Trace archive 获取。

```r
#colorectal cancer
counts_file <- system.file("extdata/rna-seq/SRP029880.raw_counts.tsv",
                           package = "compGenomRData")
coldata_file <- system.file("extdata/rna-seq/SRP029880.colData.tsv",
                            package = "compGenomRData")

counts <- as.matrix(read.table(counts_file, header = T, sep = '\t'))
```

==== 计算 CPM
<computing-cpm>
我们先对计数表做一个摘要。由于篇幅限制，这里只显示前三列的摘要。

```r
summary(counts[,1:3])
```

```
##      CASE_1              CASE_2              CASE_3         
##  Min.   :        0   Min.   :        0   Min.   :        0  
##  1st Qu.:     5155   1st Qu.:     6464   1st Qu.:     3972  
##  Median :    80023   Median :    85064   Median :    64145  
##  Mean   :   295932   Mean   :   273099   Mean   :   263045  
##  3rd Qu.:   252164   3rd Qu.:   245484   3rd Qu.:   210788  
##  Max.   :205067466   Max.   :105248041   Max.   :222511278
```

计算每个样本的 CPM 值（不包括 `width` 列）：

```r
cpm <- apply(subset(counts, select = c(-width)), 2, 
             function(x) x/sum(as.numeric(x)) * 10^6)
```

检查归一化后每列的总和是否等于 10^6（width 列除外）。

```r
colSums(cpm)
```

```
## CASE_1 CASE_2 CASE_3 CASE_4 CASE_5 CTRL_1 CTRL_2 CTRL_3 CTRL_4 CTRL_5 
##  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06
```

==== 计算 RPKM
<computing-rpkm>
```r
# create a vector of gene lengths 
geneLengths <- as.vector(subset(counts, select = c(width)))

# compute rpkm 
rpkm <- apply(X = subset(counts, select = c(-width)),
              MARGIN = 2, 
              FUN = function(x) {
                10^9 * x / geneLengths / sum(as.numeric(x))
               })
```

检查 RPKM 的样本总和。注意各样本的总和都不相同。

```r
colSums(rpkm)
```

```
##   CASE_1   CASE_2   CASE_3   CASE_4   CASE_5   CTRL_1   CTRL_2   CTRL_3 
## 158291.0 153324.2 161775.4 173047.4 172761.4 210032.6 301764.2 241418.3 
##   CTRL_4   CTRL_5 
## 291674.5 252005.7
```

==== 计算 TPM
<computing-tpm>
```r
#find gene length normalized values 
rpk <- apply( subset(counts, select = c(-width)), 2, 
              function(x) x/(geneLengths/1000))
#normalize by the sample size using rpk values
tpm <- apply(rpk, 2, function(x) x / sum(as.numeric(x)) * 10^6)
```

检查 `tpm` 的样本总和。注意各样本的总和都等于 10^6。

```r
colSums(tpm)
```

```
## CASE_1 CASE_2 CASE_3 CASE_4 CASE_5 CTRL_1 CTRL_2 CTRL_3 CTRL_4 CTRL_5 
##  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06  1e+06
```

这些指标（CPM、RPKM/FPKM、TPM）都没有考虑跨样本比较基因表达水平时的另一个重要混杂因素：#strong[文库组成]，也可以称为 #strong[被比较转录组的相对大小]。这一因素与测序技术无关，而是生物学层面的。例如，在比较不同组织的转录组时，某一组织中可能存在一组基因消耗了大量读段，而在其他组织中这些基因完全不表达。这种被比较转录组组成上的不平衡，可能导致对哪些基因真正差异表达的错误结论。有两个流行的 R 包解决了这一问题：`DESeq2`} \(Love et al. 2014) 和 edgeR \(Robinson et al. 2010)，各自采用不同的算法。`edgeR`} 使用一种称为 M 值截尾均值（Trimmed Mean of M-values，TMM）的归一化方法。`DESeq2` 则实现了一种基于比值中位数（median of Ratios）的归一化方法：先求某个基因经对数变换后的计数除以该基因在所有样本中对数变换值的平均值（几何平均）所得的比值，然后对所有基因取这些比值的中位数。最后，将基因的原始读段计数除以该值（比值中位数），即得到归一化计数。

=== 读段计数表的探索性分析
<exploratory-analysis-of-the-read-count-table>
一项典型的质量控制操作（在本例中即考察 RNA-seq 实验设计），是基于一组基因上定量的表达水平谱，度量样本彼此之间的相似性。一个重要的观察点是：对于任意给定样本，与其最相似的样本是否是该样本的生物学重复。这可以用无监督聚类技术（如层次聚类）来计算，并以带树状图的热图进行可视化。另一种最常用的技术是称为主成分分析（PCA）的降维技术，其结果以二维（某些情况下为三维）散点图展示。有关聚类方法和 PCA 的更多内容，请参阅 #ref(<sec-unsupervisedLearning>)。

==== 聚类
<clustering>
我们可以利用多种 R 库中提供的热图函数，将聚类与聚类结果的可视化结合起来。R 的基本安装自带 `stats::heatmap` 函数。不过，CRAN（例如 `pheatmap` \(Kolde 2019))}）或 Bioconductor（例如 `ComplexHeatmap` \(Gu et al. 2016)) }）中还有其他一些库，它们提供了更大的灵活性以及更美观的可视化效果。

这里我们使用 `pheatmap` 包以及之前计算得到的 `tpm` 矩阵来演示热图。由于这些矩阵可能非常庞大，计算聚类和渲染热图都可能消耗大量资源和时间。因此，比较样本的一种快速而有效的方法是选取一个基因子集（例如在样本间变异最大的基因），并使用该子集进行聚类和可视化。

我们来选取样本间变异程度最高的前 100 个基因。

```r
#compute the variance of each gene across samples
V <- apply(tpm, 1, var)
#sort the results by variance in decreasing order 
#and select the top 100 genes 
selectedGenes <- names(V[order(V, decreasing = T)][1:100])
```

现在我们可以快速生成一张热图，其中样本和基因都经过聚类（见 #ref(<fig-tpmhierClust1>)）。

```r
library(pheatmap)
pheatmap(tpm[selectedGenes,], scale = 'row', show_rownames = FALSE)
```

#figure(image("../figures/tpmhierClust1-1.svg", width: 50.0%),
  caption: [     将变异程度最高的基因进行聚类并以热图形式可视化。   ]
)
<fig-tpmhierClust1>

我们还可以叠加一些注释轨道来观察聚类结果。这里需要重点观察的是：同一样本的重复样本是否彼此聚得最近。在热图上叠加此类注释，并用不同颜色显示样本分组，有助于快速发现是否存在未按预期聚类的样本（见 #ref(<fig-tpmhierclust2>)）。

```r
colData <- read.table(coldata_file, header = T, sep = '\t', 
                      stringsAsFactors = TRUE)
pheatmap(tpm[selectedGenes,], scale = 'row', 
         show_rownames = FALSE, 
         annotation_col = colData)
```

#figure(image("../figures/tpmhierclust2-1.svg", width: 60.0%),
  caption: [     以带样本注释的热图形式对样本进行聚类。   ]
)
<fig-tpmhierclust2>

==== PCA
<pca>
我们来绘制一张 PCA 图，以二维散点图的形式观察重复样本的聚类情况（#ref(<fig-pca1>)）。

```r
library(stats)
library(ggplot2)
#transpose the matrix 
M <- t(tpm[selectedGenes,])
# transform the counts to log2 scale 
M <- log2(M + 1)
#compute PCA 
pcaResults <- prcomp(M)

#plot PCA results making use of ggplot2's autoplot function
#ggfortify is needed to let ggplot2 know about PCA data structure. 
autoplot(pcaResults, data = colData, colour = 'group')
```

#figure(image("../figures/pca1-1.svg", width: 55.0%),
  caption: [     基于 TPM 计数的样本 PCA 图。   ]
)
<fig-pca1>

这里我们应当观察：病例组（CASE）样本和对照组（CTRL）样本在前两个最大主成分的散点图上能否被划分为两个明显不同的簇。

我们可以使用 `summary` 函数来汇总 PCA 结果，以观察各主成分对已解释变异的贡献。

```r
summary(pcaResults)
```

```
## Importance of components:
##                           PC1     PC2     PC3     PC4     PC5    PC6     PC7
## Standard deviation     24.396 2.50514 2.39327 1.93841 1.79193 1.6357 1.46059
## Proportion of Variance  0.957 0.01009 0.00921 0.00604 0.00516 0.0043 0.00343
## Cumulative Proportion   0.957 0.96706 0.97627 0.98231 0.98747 0.9918 0.99520
##                            PC8     PC9      PC10
## Standard deviation     1.30902 1.12657 4.616e-15
## Proportion of Variance 0.00276 0.00204 0.000e+00
## Cumulative Proportion  0.99796 1.00000 1.000e+00
```

==== 相关性图
<correlation-plots>
另一种考察实验可重复性的互补方法是计算每对样本之间的相关性得分，并绘制相关性图。

我们先来计算每对样本之间的两两相关性得分。

```r
library(stats)
correlationMatrix <- cor(tpm)
```

让我们来看一下相关系数矩阵的样子（#ref(<tbl-corrplot2>)）（仅展示病例和对照各两个样本）：

#figure(
  align(center)[#table(
    columns: 5,
    align: (left,right,right,right,right,),
    table.header([], [CASE\_1], [CASE\_2], [CTRL\_1], [CTRL\_2],),
    table.hline(),
    [CASE\_1], [1.0000000], [0.9924606], [0.9594011], [0.9635760],
    [CASE\_2], [0.9924606], [1.0000000], [0.9725646], [0.9793835],
    [CTRL\_1], [0.9594011], [0.9725646], [1.0000000], [0.9879862],
    [CTRL\_2], [0.9635760], [0.9793835], [0.9879862], [1.0000000],
  )]
  , caption: [样本间的相关性得分]
  , kind: table
  )
<tbl-corrplot2>

我们还可以使用 `corrplot` 包绘制更加美观的相关性图（#ref(<fig-corrplot3>)）。通过 `addrect` 参数，我们可以将聚类划分为若干组，并用矩形将其框起来。将 `addCoef.col` 参数设置为 'white'，我们就能以白色数字的形式显示相关系数。

```r
library(corrplot)
corrplot(correlationMatrix, order = 'hclust', 
         addrect = 2, addCoef.col = 'white', 
         number.cex = 0.7) 
```

#figure(image("../figures/corrplot3-1.svg", width: 55.0%),
  caption: [     按层次聚类排序的样本相关性图。   ]
)
<fig-corrplot3>

图中将两两相关性水平可视化为带颜色的圆圈。`Blue` 表示正相关，而 `Red` 表示负相关。

我们也可以将这个相关系数矩阵绘制成热图（#ref(<fig-corrplot4>)）。由于所有样本的两两相关性得分都很高，用热图代替 corrplot 有助于更容易地看出样本之间的差异。`annotation_col` 参数有助于显示样本注释，而 `cutree_cols` 参数被设为 2，以便根据层次聚类结果将聚类分成两组。

```r
library(pheatmap)
# split the clusters into two based on the clustering similarity 
pheatmap(correlationMatrix,  
         annotation_col = colData, 
         cutree_cols = 2)
```

#figure(image("../figures/corrplot4-1.svg", width: 55.0%),
  caption: [     以热图形式展示的样本两两相关性。   ]
)
<fig-corrplot4>

=== 差异表达分析
<differential-expression-analysis>
差异表达分析使我们能够检验数以万计的假设（每个基因进行一次检验），其零假设是基因的活性在两种不同条件下保持不变。有多种限制因素会影响检测出在两种生物学条件之间发生真实变化的基因的统计功效，其中包括生物学重复数量有限、读段计数分布的非正态性，以及低表达基因的测量不确定性高于高表达基因 \(Love et al. 2014)。`edgeR` 和 `DESeq2` 等工具利用复杂的统计模型来应对这些限制，以便从这类含噪数据集中提取尽可能多的信息。本质上，这些模型假设每个基因的读段计数由负二项分布产生。这是一种常用于对计数数据进行建模的分布。该分布可以由均值参数 $m$ 和离散参数 $alpha$ 来指定。离散参数 $alpha$ 与方差直接相关，因为该分布的方差公式为：$m + alpha m^2$。因此，估计这些参数对差异表达检验至关重要。`edgeR` 和 `DESeq2` 中使用的方法会利用来自具有相似计数的其他基因的离散度估计值，来精确估计每个基因的离散度。有了准确的离散参数估计，就能更精确地估计方差，进而改善差异表达检验的结果。尽管统计模型有所不同，但这里的过程类似于 moderated t 检验，可视为我们在 #ref(<sec-stats>) 中介绍过的经验贝叶斯方法。在那里，我们计算了每个基因各自的变异度，并将每个基因的变异度向所有基因变异度的中位数收缩。就 RNA-seq 而言，离散系数 $alpha$ 会向具有相似读段计数的其他基因的离散度取值收缩。

现在让我们更仔细地看一下 `DESeq2` }工作流程，以及它是如何计算差异表达的：

+ 读段计数通过计算 size factor 来归一化，这不仅能处理文库大小上的差异，还能处理文库组成上的差异。
+ 对每个基因计算一个离散度估计值。`DESeq2` 计算得到的离散度值等于变异系数的平方（变异除以均值）。
+ 在第 2 步中计算的所有基因的离散度估计值与基因的归一化计数均值之间拟合一条直线。
+ 将每个基因的离散度值向第 3 步中拟合出的直线收缩。
+ 拟合一个广义线性模型（Generalized Linear Model），该模型考虑了与实验设计相关的其他混杂变量，例如测序批次、处理、温度、患者年龄、测序技术等，并使用负二项分布来拟合计数数据。
+ 对于给定的比较（例如处理类型：drug-A 相对于未处理），针对零假设进行差异表达检验，该零假设为：在给定的一组分组中，该基因归一化计数的 log 倍数变化恰好为零。
+ 它会对 p 值进行多重检验校正。

为了使用 `DESeq2` 进行差异表达分析，需要三类输入：

+ #strong[读段计数表]：该表必须是未经任何归一化技术处理的原始整数读段计数。行代表特征（例如基因、转录本、基因组区间），列代表样本。
+ #strong[colData] 表：该表描述实验设计。
+ #strong[design 公式]：该公式用于描述分析中感兴趣的变量（例如处理状态），以及（可选的）其他协变量（例如批次、温度、测序技术）。

下面来定义这些输入：

```r
#remove the 'width' column
countData <- as.matrix(subset(counts, select = c(-width)))
#define the experimental setup 
colData <- read.table(coldata_file, header = T, sep = '\t', 
                      stringsAsFactors = TRUE)
#define the design formula
designFormula <- "~ group"
```

现在，我们可以运行 `DESeq2` 了。

```r
library(DESeq2)
library(stats)
#create a DESeq dataset object from the count matrix and the colData 
dds <- DESeqDataSetFromMatrix(countData = countData, 
                              colData = colData, 
                              design = as.formula(designFormula))
#print dds object to see the contents
print(dds)
```

```
## class: DESeqDataSet 
## dim: 19719 10 
## metadata(1): version
## assays(1): counts
## rownames(19719): TSPAN6 TNMD ... MYOCOS HSFX3
## rowData names(0):
## colnames(10): CASE_1 CASE_2 ... CTRL_4 CTRL_5
## colData names(2): source_name group
```

`DESeqDataSet` 对象包含关于实验设置、读段计数和 design 公式的所有信息。可以使用一些函数分别访问这些信息：`rownames(dds)` 显示研究中使用的特征（例如基因），`colnames(dds)` 显示所研究的样本，`counts(dds)` 显示计数表，`colData(dds)` 显示实验设置。

移除在所有给定样本中几乎不含任何信息的基因。

```r
#For each gene, we count the total number of reads for that gene in all samples 
#and remove those that don't have at least 1 read. 
dds <- dds[ rowSums(DESeq2::counts(dds)) > 1, ]
```

现在，我们可以使用 `DESeq2` 的 `DESeq()` 函数，它是一个封装函数，实现了 size factor 估计以归一化计数、离散度值估计，以及基于实验设计公式计算 GLM 模型。该函数返回一个 `DESeqDataSet` 对象，它是我们作为输入传给该函数的 `dds` 变量的更新版本。

```r
dds <- DESeq(dds)
```

现在，我们可以基于不同的感兴趣变量对样本进行比较和对比。在本例中，我们目前只有一个变量，即 `group` 变量，它决定一个样本属于 CASE 组还是 CTRL 组。

```r
#compute the contrast for the 'group' variable where 'CTRL' 
#samples are used as the control group. 
DEresults = results(dds, contrast = c("group", 'CASE', 'CTRL'))
#sort results by increasing p-value
DEresults <- DEresults[order(DEresults$pvalue),]
```

这样，我们就得到了一个包含 case 样本相对于对照样本差异表达状态的表。

需要注意的是，`contrast` 参数中各元素的顺序决定了哪一组样本被用作对照组。这会影响结果的解读方式：例如，如果某个基因被发现上调（log2 倍数变化为正值），那么“上调”这一状态只是相对于被指定为对照的因子而言的。在本例中，我们使用 "CTRL" 组的样本作为对照，并将 "CASE" 组的样本与 "CTRL" 样本进行比较。因此，log2 倍数变化为正值的基因被称为在 case 样本中相对于对照上调，而 log2 倍数变化为负值的基因则在 case 样本中下调。至于这种表达失调是否显著，则需要通过校正后的 p 值来判断。

我们来看一下 `DEresults` 表的内容。

```r
#shows a summary of the results
print(DEresults)
```

```
## log2 fold change (MLE): group CASE vs CTRL 
## Wald test p-value: group CASE vs CTRL 
## DataFrame with 19097 rows and 6 columns
##             baseMean log2FoldChange     lfcSE       stat       pvalue
##            <numeric>      <numeric> <numeric>  <numeric>    <numeric>
## CYP2E1       4829889        9.36024  0.215223    43.4909  0.00000e+00
## FCGBP       10349993       -7.57579  0.186433   -40.6355  0.00000e+00
## ASGR2         426422        8.01830  0.216207    37.0863 4.67898e-301
## GCKR          100183        7.82841  0.233376    33.5442 1.09479e-246
## APOA5         438054       10.20248  0.312503    32.6477 8.64906e-234
## ...              ...            ...       ...        ...          ...
## CCDC195      20.4981      -0.215607   2.89255 -0.0745386           NA
## SPEM3        23.6370     -22.154765   3.02785 -7.3170030           NA
## AC022167.5   21.8451      -2.056240   2.89545 -0.7101618           NA
## BX276092.9   29.9636       0.407326   2.89048  0.1409199           NA
## ETDC         22.5675      -1.795274   2.89421 -0.6202983           NA
##                    padj
##               <numeric>
## CYP2E1      0.00000e+00
## FCGBP       0.00000e+00
## ASGR2      2.87741e-297
## GCKR       5.04945e-243
## APOA5      3.19133e-230
## ...                 ...
## CCDC195              NA
## SPEM3                NA
## AC022167.5           NA
## BX276092.9           NA
## ETDC                 NA
```

输出的前三行显示了计算这些结果所用的比较组合和统计检验，以及结果表的维度（列数和行数）。这几行之下是实际的表格，共有 6 列：`baseMean` 表示该基因在所有纳入样本中的平均归一化表达量。`log2FoldChange` 表示在给定比较组合中该基因归一化表达量倍数变化以 2 为底的对数。`lfcSE` 表示 log2 倍数变化估计值的标准误，`stat` 是在该比较组合中计算得到的统计量，它被转换为 `pvalue`，并在 `padj` 列中进行了多重检验校正。要了解多重检验校正的重要性，请参见 #ref(<sec-stats>)。

==== 诊断图
<diagnostic-plots>
在此时，即在进行任何下游分析并就手头实验数据所能揭示的生物学洞见下结论之前，重要的是进行更多的诊断检验，以增强我们对数据质量和实验设计可靠性的信心。

===== MA 图
<ma-plot>
MA 图可用于观察数据归一化是否效果良好（#ref(<fig-DEmaplot>)）。MA 图是一种散点图，其 x 轴表示各样本归一化计数的平均值，y 轴表示给定比较组合中的 log 倍数变化。大多数点应位于水平 0 线上（大多数基因预期不会差异表达）。

```r
library(DESeq2)
DESeq2::plotMA(object = dds, ylim = c(-5, 5))
```

#figure(image("../figures/DEmaplot-1.svg", width: 55.0%),
  caption: [     差异表达结果的 MA 图。   ]
)
<fig-DEmaplot>

===== p 值分布
<p-value-distribution>
观察原始 p 值的分布也很重要（#ref(<fig-DEpvaldist>)）。我们期望看到 p 值较低处出现一个峰，而在 p 值大于 0.1 的区域呈均匀分布。否则，多重检验校正将不起作用，结果也没有意义。

```r
library(ggplot2)
ggplot(data = as.data.frame(DEresults), aes(x = pvalue)) + 
  geom_histogram(bins = 100)
```

#figure(image("../figures/DEpvaldist-1.svg", width: 55.0%),
  caption: [     多重检验校正前基因的 p 值分布。   ]
)
<fig-DEpvaldist>

===== PCA 图
<pca-plot>
最后一项诊断是检查样本重复之间的生物学可重复性，可以使用 PCA 图或热图。要绘制 PCA 结果，我们需要从 DESeqDataSet 对象中提取归一化计数。可以按感兴趣的变量为散点图中的点着色，这有助于观察重复样本是否聚类良好（#ref(<fig-DEpca>)）。

```r
library(DESeq2)
# extract normalized counts from the DESeqDataSet object
countsNormalized <- DESeq2::counts(dds, normalized = TRUE)

# select top 500 most variable genes
selectedGenes <- names(sort(apply(countsNormalized, 1, var), 
                            decreasing = TRUE)[1:500])

plotPCA(countsNormalized[selectedGenes,], 
        col = as.numeric(colData$group), adj = 0.5, 
        xlim = c(-0.5, 0.5), ylim = c(-0.5, 0.6))
```

#figure(image("../figures/DEpca-1.svg", width: 55.0%),
  caption: [     基于变异程度最高的前 500 个基因的主成分分析图。   ]
)
<fig-DEpca>

或者，可以使用 `DESeq2::rlog` 函数对归一化计数进行转换，然后直接用 `DESeq2::plotPCA()` 绘制 PCA 结果（#ref(<fig-DErldnorm>)）。

```r
rld <- rlog(dds)
DESeq2::plotPCA(rld, ntop = 500, intgroup = 'group') + 
  ylim(-50, 50) + theme_bw()
```

#figure(image("../figures/DErldnorm-1.svg", width: 55.0%),
  caption: [     变异程度最高的前 500 个基因的 PCA 图。   ]
)
<fig-DErldnorm>

===== 相对对数表达（RLE）图
<relative-log-expression-rle-plot>
与 MA 图类似的是 RLE（相对对数表达）图，它可用于判断手头的数据是否需要归一化 \(Gandolfo and Speed 2018)。有时，即使数据集已经用上述方法进行了归一化，也可能由于一些不可预见的变异来源而需要进一步的归一化，这些变异可能来自文库制备、实验操作人员、测序日期、文库制备时实验室的温度变化等等。RLE 图是一种快速诊断工具，可应用于原始或归一化后的计数矩阵，以判断是否需要进一步处理。

让我们使用 `EDASeq` 包 \(Risso et al. 2011)} 对原始计数和归一化计数绘制 RLE 图（参见 #ref(<fig-DErleplot>)）。

```r
library(EDASeq)
par(mfrow = c(1, 2))
plotRLE(countData, outline=FALSE, ylim=c(-4, 4), 
        col=as.numeric(colData$group), 
        main = 'Raw Counts')
plotRLE(DESeq2::counts(dds, normalized = TRUE), 
        outline=FALSE, ylim=c(-4, 4), 
        col = as.numeric(colData$group), 
        main = 'Normalized Counts')
```

#figure(image("../figures/DErleplot-1.svg", width: 55.0%),
  caption: [     基于原始计数矩阵和归一化计数矩阵的相对表达量对数图   ]
)
<fig-DErleplot>

这里的 RLE 图由一系列箱线图组成，其中每个箱线图表示对应样本中表达基因的相对表达量对数的分布。每个基因的表达值除以该基因在所有样本中的中位表达值，然后转换到对数尺度，即得到单个基因的相对表达量对数值。将某个样本中所有基因的 RLE 值用箱线图可视化。

理想情况下，这些箱线图应以水平零线为中心，且分布尽可能紧凑 \(Risso et al. 2014)。从我们为原始计数数据和归一化计数数据绘制的图中可以观察到，归一化数据集在所有样本上都比原始计数数据有所改善。然而，在某些情况下，需要将 RLE 图与其他诊断图（如 PCA 图、热图和相关性图）结合使用，以判断数据中是否还存在更多非目标变异，这些变异可以进一步用 `RUVSeq` \(Risso et al. 2014)} 和 `sva` \(Leek et al. 2012)} 等包来处理。我们将在后面的章节详细介绍如何使用 `RUVSeq` 包来处理 RNA-seq 数据集中的非目标噪声来源。

=== 功能富集分析
<functional-enrichment-analysis>
==== GO 条目分析
<go-term-analysis>
在典型的差异表达分析中，往往会在两组样本之间发现数千个差异表达基因。虽然对单个基因功能的先验知识可以提供一些线索，帮助我们了解哪些细胞过程受到了影响（例如受药物处理影响），但人工浏览包含数千个基因的完整列表会非常繁琐，而且最终得到的信息也十分有限。因此，解决这一问题的常用工具是进行功能条目富集分析，即找出那些与给定差异表达基因集合的关联频率显著高于随机预期的功能条目。功能条目通常与多个基因相关联，因此可以按共享的功能条目将基因分组为基因集合。然而，重要的是要有一套公认的受控词汇表，用于描述基因功能的条目列表。否则，科学成果将无法在全球范围内交流。这正是 Gene Ontology Consortium 等计划为每个基因整理出 Gene Ontology（GO）条目列表的原因。GO 条目分析可能是差异表达分析之后最常用的分析，它有助于快速发现能够描述样本组间差异的系统性变化。

在 R 中，对一组基因进行功能富集分析最简单的方法之一是使用 `gProfileR` 包。}

让我们选取在病例样本和对照样本之间显著差异表达的基因。提取校正后 p 值低于 0.1、且在病例相对于对照中表现出 2 倍变化（正或负）的基因。然后我们将这个基因集合输入 `gProfileR` 函数。检测到的前 10 个 GO 条目显示在 #ref(<tbl-go-analysis>) 中。

```r
library(DESeq2)
library(gProfileR)
library(knitr)
# extract differential expression results
DEresults <- results(dds, contrast = c('group', 'CASE', 'CTRL'))

#remove genes with NA values 
DE <- DEresults[!is.na(DEresults$padj),]
#select genes with adjusted p-values below 0.1
DE <- DE[DE$padj < 0.1,]
#select genes with absolute log2 fold change above 1 (two-fold change)
DE <- DE[abs(DE$log2FoldChange) > 1,]

#get the list of genes of interest
genesOfInterest <- rownames(DE)

#calculate enriched GO terms
goResults <- gprofiler(query = genesOfInterest, 
                     organism = 'hsapiens', 
                     src_filter = 'GO', 
                     hier_filtering = 'moderate')
```

#figure(
  align(center)[#table(
    columns: (4.94%, 11.11%, 13.58%, 13.58%, 9.88%, 46.91%),
    align: (left,right,right,right,left,left,),
    table.header([], [p.value], [term.size], [precision], [domain], [term.name],),
    table.hline(),
    [64], [0], [2740], [0.223], [CC], [plasma membrane part],
    [23], [0], [1609], [0.136], [BP], [离子转运],
    [16], [0], [3656], [0.258], [BP], [生物质量调控],
    [30], [0], [385], [0.042], [BP], [胞外结构组织],
    [34], [0], [7414], [0.452], [BP], [多细胞生物过程],
    [78], [0], [1069], [0.090], [MF], [跨膜转运蛋白活性],
    [47], [0], [1073], [0.090], [BP], [有机酸代谢过程],
    [5], [0], [975], [0.083], [BP], [对药物的反应],
    [18], [0], [1351], [0.107], [BP], [生物黏附],
    [31], [0], [4760], [0.302], [BP], [系统发育],
  )]
  , caption: [按 p 值排序的前 10 个 GO 条目。]
  , kind: table
  )
<tbl-go-analysis>

==== 基因集富集分析
<gene-set-enrichment-analysis>
基因集（gene set）是具有某种共同属性的一组基因的集合。这种共同属性可以是一个 GO 条目、一条共同的生物学通路、一个共同的互作伙伴，或者任何在所研究实验背景下有意义的生物学相关性共性。基因集富集分析（GSEA）是一种非常有价值的探索性分析工具，它能够将系统性的变化与高层次的功能而非单个基因关联起来。对基因集表达水平协同变化的分析，可以在基于单个基因的差异表达分析之上提供互补的收益。例如，考虑一个属于某条生物学通路的基因集，与正常样本相比，该通路中的每个成员在疾病样本中都表现出轻微的失调。在这种情况下，基于单个基因的差异表达分析可能无法检出这些基因，因此对差异表达基因列表进行的 GO/通路富集分析也就不会显示这条通路的富集。然而，这些基因轻微变化的叠加效应可能在基因集水平上产生较大的效应，从而该通路可以被检测为一条显著通路，进而解释疾病样本中的机制性问题。

我们使用 bioconductor 包 `gage` \(Luo et al. 2009) }来演示如何以样本的归一化表达数据作为输入进行 GSEA。这里我们只使用两个基因集：一个来自前文 GO 分析中发现的排名最靠前的 GO 条目，另一个是我们通过随机选取一组基因而构建的基因集。不过，也可以使用来自 MSIGDB \(Subramanian et al. 2005) 等数据库的已注释基因集，这些数据库从 KEGG \(Kanehisa et al. 2016) 和 REACTOME \(Fabregat et al. 2018) 等多种资源汇编了基因集。

```r
#Let's define the first gene set as the list of genes from one of the
#significant GO terms found in the GO analysis. order go results by pvalue
goResults <- goResults[order(goResults$p.value),]
#restrict the terms that have at most 100 genes overlapping with the query
go <- goResults[goResults$overlap.size < 100,]
# use the top term from this table to create a gene set 
geneSet1 <- unlist(strsplit(go[1,]$intersection, ','))

#Define another gene set by just randomly selecting 25 genes from the counts
#table get normalized counts from DESeq2 results
normalizedCounts <- DESeq2::counts(dds, normalized = TRUE)
geneSet2 <- sample(rownames(normalizedCounts), 25)

geneSets <- list('top_GO_term' = geneSet1,
                 'random_set' = geneSet2)
```

利用定义好的基因集，我们想在病例样本相对于对照样本之间进行组间比较。

```r
library(gage)
#use the normalized counts to carry out a GSEA. 
gseaResults <- gage(exprs = log2(normalizedCounts+1), 
           ref = match(rownames(colData[colData$group == 'CTRL',]), 
                       colnames(normalizedCounts)), 
           samp = match(rownames(colData[colData$group == 'CASE',]), 
                        colnames(normalizedCounts)),
           gsets = geneSets, compare = 'as.group')
```

我们可以通过访问 `gseaResults$greater`（如 #ref(<tbl-gsea-post1>) 所示）或 `gseaResults$less`（如 #ref(<tbl-gsea-post2>) 所示），来观察基因集在病例组中相对于对照组是否存在显著的上调或下调。

#figure(
  align(center)[#table(
    columns: (19.7%, 18.18%, 16.67%, 10.61%, 10.61%, 15.15%, 9.09%),
    align: (left,right,right,right,right,right,right,),
    table.header([], [p.geomean], [stat.mean], [p.val], [q.val], [set.size], [exp1],),
    table.hline(),
    [top\_GO\_term], [0.0000], [7.1994], [0.0000], [0.0000], [32], [0.0000],
    [random\_set], [0.5832], [-0.2113], [0.5832], [0.5832], [25], [0.5832],
  )]
  , caption: [上调统计量]
  , kind: table
  )
<tbl-gsea-post1>

#figure(
  align(center)[#table(
    columns: (19.7%, 18.18%, 16.67%, 10.61%, 10.61%, 15.15%, 9.09%),
    align: (left,right,right,right,right,right,right,),
    table.header([], [p.geomean], [stat.mean], [p.val], [q.val], [set.size], [exp1],),
    table.hline(),
    [random\_set], [0.4168], [-0.2113], [0.4168], [0.8336], [25], [0.4168],
    [top\_GO\_term], [1.0000], [7.1994], [1.0000], [1.0000], [32], [1.0000],
  )]
  , caption: [下调统计量]
  , kind: table
  )
<tbl-gsea-post2>

可以看到，随机基因集没有表现出显著的上调或下调（#ref(<tbl-gsea-post1>) 和 (#ref(<tbl-gsea-post2>))，而我们用最靠前的 GO 条目定义的基因集则表现出显著的上调（校正后 p 值 \< 0.0007）（#ref(<tbl-gsea-post1>)）。值得像 #ref(<fig-gseaPost3>) 那样用热图将这些系统性变化可视化。

```r
library(pheatmap)
# get the expression data for the gene set of interest
M <- normalizedCounts[rownames(normalizedCounts) %in% geneSet1, ]
# log transform the counts for visualization scaling by row helps visualizing
# relative change of expression of a gene in multiple conditions
pheatmap(log2(M+1), 
         annotation_col = colData, 
         show_rownames = TRUE, 
         fontsize_row = 8,
         scale = 'row', 
         cutree_cols = 2, 
         cutree_rows = 2)
```

#figure(image("../figures/gseaPost3-1.svg", width: 55.0%),
  caption: [     最靠前的 GO 条目所对应基因的表达值热图。   ]
)
<fig-gseaPost3>

可以看到，该基因集中几乎所有基因在病例样本中的表达水平都高于对照样本。

=== 考虑其他变异来源
<accounting-for-additional-sources-of-variation>
在病例-对照设置下进行差异表达分析时，我们关注的变量，即解释病例样本与对照样本分离的变量，通常是处理方式、基因型差异、某种表型等。然而在现实中，取决于实验和测序的设计方式，可能还存在其他因素会影响被比较样本之间的变异。有时这些变量是已知的，例如每个样本的测序日期（批次信息），或样本保存时的温度。这类变量不一定是生物学性质的，而更多是技术性的，但它们仍然会影响 RNA-seq 实验得到的测量结果。这类变量可能在测量结果中引入系统性偏移。在本节中，我们将演示：首先，当变异的可能来源实际已知时，如何使用 DESeq2 来考虑这些变量；其次，当我们手头只有一张计数表，却观察到所关注的变量只能解释病例与对照样本之间差异的一小部分时，如何考虑这类变量。

==== 使用 DESeq2 考虑协变量
<accounting-for-covariates-using-deseq2>
为了便于演示，我们将使用一项心脏病研究中计数表的一个子集，其中包含来自正常心脏和衰竭心脏受试者的 RNA-seq 样本。我们再次使用样本的一个子集，聚焦于 6 个病例样本和 6 个对照样本，并且出于速度考虑只考虑蛋白编码基因。

我们来导入该实验的计数数据和 colData。

```r
counts_file <- system.file('extdata/rna-seq/SRP021193.raw_counts.tsv', 
                           package = 'compGenomRData')
colData_file <- system.file('extdata/rna-seq/SRP021193.colData.tsv', 
                            package = 'compGenomRData')

counts <- read.table(counts_file)
colData <- read.table(colData_file, header = T, sep = '\t', 
                      stringsAsFactors = TRUE)
```

我们来计算 TPM 计数，看看样本如何聚类，结果以热图形式显示在 #ref(<fig-batcheffects2>) 中。

```r
library(pheatmap)
#find gene length normalized values 
geneLengths <- counts$width
rpk <- apply( subset(counts, select = c(-width)), 2, 
              function(x) x/(geneLengths/1000))
#normalize by the sample size using rpk values
tpm <- apply(rpk, 2, function(x) x / sum(as.numeric(x)) * 10^6)

selectedGenes <- names(sort(apply(tpm, 1, var), 
                            decreasing = T)[1:100])
pheatmap(tpm[selectedGenes,], 
             scale = 'row',
             annotation_col = colData, 
             show_rownames = FALSE)
```

#figure(image("../figures/batcheffects2-1.svg", width: 55.0%),
  caption: [     可视化实验中的批次效应。   ]
)
<fig-batcheffects2>

从聚类结果中可以看到，起主导作用的变量是 “Library Selection”（文库筛选）变量，而不是决定样本来源器官状态的 “diagnosis”（诊断）变量。病例和对照样本在两个主要聚类中都混杂在一起。然而，理想情况下，我们希望无论其他协变量如何，病例和对照样本都能分离开来。在检验不同条件之间的差异基因表达时，可以使用 `DESeq2` 来考虑这类混杂变量。下面演示如何指示 `DESeq2` 考虑 “library selection” 变量：

```r
library(DESeq2)
# remove the 'width' column from the counts matrix
countData <- as.matrix(subset(counts, select = c(-width)))
# set up a DESeqDataSet object
dds <- DESeqDataSetFromMatrix(countData = countData, 
                              colData = colData, 
                              design = ~ LibrarySelection + group)
```

在构建设计公式时，变量的顺序非常重要。我们把所关注的变量放在最后，而可以在设计公式的开头添加任意多的协变量。如果想进一步了解如何构建设计公式，请参阅 `DESeq2` 的 vignette。

现在，我们可以像前面演示的那样运行差异表达分析。

```r
# run DESeq
dds <- DESeq(dds)
# extract results
DEresults <- results(dds, contrast = c('group', 'CASE', 'CTRL'))
```

==== 使用 RUVSeq 考虑估计出的协变量
<accounting-for-estimated-covariates-using-ruvseq>
当潜在的变异来源未知时，值得使用诸如 `RUVSeq` 或 `sva` 这类工具来估计潜在的变异来源，并从计数表中清除这些变异来源的影响。之后，可以将估计出的协变量整合到 DESeq2 的设计公式中。

下面我们来看看如何利用 `RUVseq` 包先诊断问题，再解决问题。这里为了演示，我们使用一项肺癌研究中的计数表，该研究中一个转录因子（Ets 同源因子，EHF）被过表达，并与基线 EHF 表达水平的对照样本进行比较。同样，我们只考虑蛋白编码基因，并且只使用五个实验样本和五个对照样本。原始数据可以在 `recount2` 数据库中以登录号 'SRP049988' 获取。

```r
counts_file <- system.file('extdata/rna-seq/SRP049988.raw_counts.tsv', 
                           package = 'compGenomRData')
colData_file <- system.file('extdata/rna-seq/SRP049988.colData.tsv', 
                            package = 'compGenomRData')

counts <- read.table(counts_file)
colData <- read.table(colData_file, header = T, 
                      sep = '\t', stringsAsFactors = TRUE)
# simplify condition descriptions
colData$source_name <- ifelse(colData$group == 'CASE', 
                              'EHF_overexpression', 'Empty_Vector')
```

我们先用 TPM 计数绘制样本的热图（见 #ref(<fig-ruvdiagnose1>)）。

```r
#find gene length normalized values 
geneLengths <- counts$width
rpk <- apply( subset(counts, select = c(-width)), 2, 
              function(x) x/(geneLengths/1000))
#normalize by the sample size using rpk values
tpm <- apply(rpk, 2, function(x) x / sum(as.numeric(x)) * 10^6)
selectedGenes <- names(sort(apply(tpm, 1, var), 
                            decreasing = T)[1:100])
pheatmap(tpm[selectedGenes,], 
             scale = 'row',
             annotation_col = colData, 
             cutree_cols = 2, 
             show_rownames = FALSE)
```

#figure(image("../figures/ruvdiagnose1-1.svg", width: 55.0%),
  caption: [     用于观察的诊断图。   ]
)
<fig-ruvdiagnose1>

可以看到，总体聚类结果看起来不错，只是其中一个实验样本（CASE\_5）与对照样本的聚类关系比其他实验样本更近。这种错误聚类可能是某种批次效应或其他技术制备步骤造成的。然而，`colData` 对象中并不包含任何能帮我们查明确切原因的变量。因此，我们用 `RUVSeq` 来估计潜在的协变量，看看能否改善聚类结果。

首先，我们搭建实验设置：

```r
library(EDASeq)
# remove 'width' column from counts
countData <- as.matrix(subset(counts, select = c(-width)))
# create a seqExpressionSet object using EDASeq package 
set <- newSeqExpressionSet(counts = countData,
                           phenoData = colData)
```

接下来，我们对原始计数表绘制诊断性 RLE 图。

```r
# make an RLE plot and a PCA plot on raw count data and color samples by group
par(mfrow = c(1,2))
plotRLE(set, outline=FALSE, ylim=c(-4, 4), col=as.numeric(colData$group))
plotPCA(set, col = as.numeric(colData$group), adj = 0.5, 
        ylim = c(-0.7, 0.5), xlim = c(-0.5, 0.5))
```

#figure(image("../figures/ruvdiagnose2p1-1.svg", width: 55.0%),
  caption: [     基于原始计数表的诊断性 RLE 图和 PCA 图。   ]
)
<fig-ruvdiagnose2p1>

```r
## make RLE and PCA plots on TPM matrix 
par(mfrow = c(1,2))
plotRLE(tpm, outline=FALSE, ylim=c(-4, 4), col=as.numeric(colData$group))
plotPCA(tpm, col=as.numeric(colData$group), adj = 0.5, 
        ylim = c(-0.3, 1), xlim = c(-0.5, 0.5))
```

#figure(image("../figures/ruvdiagnose2p2-1.svg", width: 55.0%),
  caption: [     基于 TPM 归一化计数表的诊断性 RLE 图和 PCA 图。   ]
)
<fig-ruvdiagnose2p2>

与原始数据（#ref(<fig-ruvdiagnose2p1>)）相比，归一化数据（#ref(<fig-ruvdiagnose2p2>)）的 RLE 图和 PCA 图看起来都更好，但仍然表明需要进一步改进，因为 CASE\_5 样本仍然与对照样本聚在一起。我们还没有处理非目标变异的来源。

==== 从数据中去除非目标变异
<removing-unwanted-variation-from-the-data>
`RUVSeq` 有三个用于去除非目标变异的主要函数：`RUVg()`、`RUVs()` 和 `RUVr()`。这里我们将演示如何使用 `RUVg` 和 `RUVs`，而 `RUVr` 则留给读者作为练习。

===== 使用 RUVg
<using-ruvg>
去除非目标变异的一种方法是使用一组预期不会因技术变异来源而改变的参考基因。沿着这一思路的一种策略是使用 spike-in 基因，即在测序运行中人为引入的基因 \(Jiang 等，2011)。然而，许多测序数据集并没有可用的 spike-in 数据。在这种情况下，可以通过差异表达分析从表达数据中收集一组经验性的基因，找出在给定条件下表达不变的基因。这些不变的基因被用来清除数据中由非目标变异来源引起的系统性表达偏移。另一种策略是使用一组持家基因作为阴性对照，并以它们为参考来校正数据中的系统性偏差。我们使用这里整理的 \~500 个持家基因列表：https:\/\/www.tau.ac.il/\~elieis/HKG/HK\_genes.txt.

```r
library(RUVSeq)
 
#source for house-keeping genes collection:
#https://m.tau.ac.il/~elieis/HKG/HK_genes.txt
HK_genes <- read.table(file = system.file("extdata/rna-seq/HK_genes.txt", 
                                          package = 'compGenomRData'), 
                       header = FALSE)
# let's take an intersection of the house-keeping genes with the genes available
# in the count table
house_keeping_genes <- intersect(rownames(set), HK_genes$V1)
```

现在我们用不同数量的非目标变异因子运行 `RUVg()`，并绘制去除非目标变异后的 PCA 图。这样我们应该能看出哪些 `k` 值（即因子数量）能使样本组之间获得更好的分离。

```r
# now, we use these genes as the empirical set of genes as input to RUVg.
# we try different values of k and see how the PCA plots look 
 
par(mfrow = c(2, 2))
for(k in 1:4) {
  set_g <- RUVg(x = set, cIdx = house_keeping_genes, k = k)
  plotPCA(set_g, col=as.numeric(colData$group), cex = 0.9, adj = 0.5, 
          main = paste0('with RUVg, k = ',k), 
          ylim = c(-1, 1), xlim = c(-1, 1), )
}
```

#figure(image("../figures/ruvgf1-1.svg", width: 55.0%),
  caption: [     在不同协变量数（k）下 RUVg 归一化数据的 PCA 图。   ]
)
<fig-ruvgf1>

根据 #ref(<fig-ruvgf1>) 中 PCA 图里实验样本与对照样本的分离情况，我们选择 k = 1，并使用持家基因重新运行 `RUVg()` 函数，以绘制更多诊断图。

```r
# choose k = 1
 
set_g <- RUVg(x = set, cIdx = house_keeping_genes, k = 1)
```

现在我们来进行诊断：比较经过和未经过 RUVg 处理的计数矩阵，对比 RLE 图（#ref(<fig-ruvgf2>)）和 PCA 图（#ref(<fig-ruvgf3>)），以观察 RUVg 对归一化以及实验样本与对照样本分离效果的影响。

```r
# RLE plots
 
par(mfrow = c(1,2))
plotRLE(set, outline=FALSE, ylim=c(-4, 4), 
        col=as.numeric(colData$group), main = 'without RUVg')
plotRLE(set_g, outline=FALSE, ylim=c(-4, 4), 
        col=as.numeric(colData$group), main = 'with RUVg')
```

#figure(image("../figures/ruvgf2-1.svg", width: 55.0%),
  caption: [     用 RLE 图观察 RUVg 的效果。   ]
)
<fig-ruvgf2>

```r
# PCA plots
 
par(mfrow = c(1,2))
plotPCA(set, col=as.numeric(colData$group), adj = 0.5,
        main = 'without RUVg', 
        ylim = c(-1, 0.5), xlim = c(-0.5, 0.5))
plotPCA(set_g, col=as.numeric(colData$group), adj = 0.5, 
        main = 'with RUVg',
        ylim = c(-1, 0.5), xlim = c(-0.5, 0.5))
```

#figure(image("../figures/ruvgf3-1.svg", width: 55.0%),
  caption: [     用 PCA 图观察 RUVg 的效果。   ]
)
<fig-ruvgf3>

可以观察到，使用以管家基因作为参照的 `RUVg()` 改善了聚类效果，但并未得到理想的分离。导致 “CASE\_5” 与对照样本聚在一起的那个效应可能还没有被完全消除。

===== 使用 RUVs
<using-ruvs>
`RUVSeq` 还有另一种策略，在存在重复样本且实验设计不存在混杂的情况下效果更好，它就是 `RUVs()` 函数。我们来看看它在这份数据上的表现。这次我们不使用管家基因，而是把所有基因都作为 `RUVs()` 的输入。该函数通过假设重复样本之间应具有恒定的生物学变异来估计校正因子；换言之，重复样本之间的变异就是非目标变异。

```r
# make a table of sample groups from colData 
differences <- makeGroups(colData$group)
## looking for two different sources of unwanted variation (k = 2)
## use information from all genes in the expression object
par(mfrow = c(2, 2))
for(k in 1:4) {
  set_s <- RUVs(set, unique(rownames(set)), 
                k=k, differences) #all genes
  plotPCA(set_s, col=as.numeric(colData$group), 
          cex = 0.9, adj = 0.5, 
        main = paste0('with RUVs, k = ',k), 
        ylim = c(-1, 1), xlim = c(-0.6, 0.6))
}
```

#figure(image("../figures/ruvsf1-1.svg", width: 55.0%),
  caption: [     对经 RUVs 归一化的数据在不同协变量数目（k）下的 PCA 图。   ]
)
<fig-ruvsf1>

根据 #ref(<fig-ruvsf1>) 中 PCA 图上病例样本与对照样本的分离情况可以看出，即使 k = 2，使用 `RUVs()` 时样本也能得到更好的分离。这里我们以 k = 2 重新运行 `RUVs()` 函数，以便绘制更多的诊断图。我们试图挑选一个足以按目标条件区分样本的 k 值。虽然将 k 设为更高的值可以把第一主成分解释的变异百分比提高到 61%，但我们尽量避免将这个值设得不必要地高，以免去除那些可能同样与条件间重要生物学差异相关的因子。

```r
# choose k = 2
set_s <- RUVs(set, unique(rownames(set)), k=2, differences) #
```

现在让我们再次进行诊断：比较经过 RUVs 处理与未经处理的计数矩阵，对比 RLE 图（#ref(<fig-ruvsf2>)）和 PCA 图（#ref(<fig-ruvsf3>)），以观察 RUVg 对归一化以及病例与对照样本分离的影响。

```r
## compare the initial and processed objects
## RLE plots
 
par(mfrow = c(1,2))
plotRLE(set, outline=FALSE, ylim=c(-4, 4), 
        col=as.numeric(colData$group), 
        main = 'without RUVs')
plotRLE(set_s, outline=FALSE, ylim=c(-4, 4), 
        col=as.numeric(colData$group),
        main = 'with RUVs')
```

#figure(image("../figures/ruvsf2-1.svg", width: 55.0%),
  caption: [     用 RLE 图观察 RUVs 的效果。   ]
)
<fig-ruvsf2>

```r
## PCA plots
 
par(mfrow = c(1,2))
plotPCA(set, col=as.numeric(colData$group), 
        main = 'without RUVs', adj = 0.5,
        ylim = c(-0.75, 0.75), xlim = c(-0.75, 0.75))
plotPCA(set_s, col=as.numeric(colData$group), 
        main = 'with RUVs', adj = 0.5,
        ylim = c(-0.75, 0.75), xlim = c(-0.75, 0.75))
```

#figure(image("../figures/ruvsf3-1.svg", width: 55.0%),
  caption: [     用 PCA 图观察 RUVs 的效果。   ]
)
<fig-ruvsf3>

让我们把 RUVs 和 RUVg 的 PCA 结果与最初的原始计数矩阵进行比较。我们只需在不同的归一化方案上运行 `plotPCA()` 函数即可。所得图形见 #ref(<fig-ruvcompare>)：

```r
par(mfrow = c(1,3))
plotPCA(countData, col=as.numeric(colData$group), 
        main = 'without RUV - raw counts', adj = 0.5,
        ylim = c(-0.75, 0.75), xlim = c(-0.75, 0.75))
plotPCA(set_g, col=as.numeric(colData$group), 
        main = 'with RUVg', adj = 0.5,
        ylim = c(-0.75, 0.75), xlim = c(-0.75, 0.75))
plotPCA(set_s, col=as.numeric(colData$group), 
        main = 'with RUVs', adj = 0.5,
        ylim = c(-0.75, 0.75), xlim = c(-0.75, 0.75))
```

#figure(image("../figures/ruvcompare-1.svg", width: 90.0%),
  caption: [     用 PCA 图观察各 RUV 函数处理前后的效果。   ]
)
<fig-ruvcompare>

看起来在这种情况下 `RUVs()` 的表现优于 `RUVg()`。因此，我们使用经 `RUVs()` 处理的计数数据重新绘制最初的热图。所得热图见 #ref(<fig-ruvpost>)。

```r
library(EDASeq)
library(pheatmap)
# extract normalized counts that are cleared from unwanted variation using RUVs
normCountData <- normCounts(set_s)
selectedGenes <- names(sort(apply(normCountData, 1, var), 
                            decreasing = TRUE))[1:500]
pheatmap(normCountData[selectedGenes,], 
         annotation_col = colData, 
         show_rownames = FALSE, 
         cutree_cols = 2,
         scale = 'row')
```

#figure(image("../figures/ruvpost-1.svg", width: 55.0%),
  caption: [     使用经 RUVs（k = 2）归一化的变异程度最高的 500 个基因对样本进行聚类。   ]
)
<fig-ruvpost>

可以观察到，经 `RUVs()` 处理后，来自不同组的重复样本彼此聚类得好得多。需要注意的是，RUVs 利用来自重复样本的信息对表达数据进行平移校正，而在一个混杂的设计中——即病例样本的重复与对照样本的重复在不同批次中测序——它将无法奏效。

==== 用计算得到的协变量重新运行 DESeq2
<re-run-deseq2-with-the-computed-covariates>
在使用 `RUVs()` 计算出变异来源之后，我们实际上可以将这些变量与 `DESeq2` 整合起来，重新进行差异表达分析。

```r
library(DESeq2)
#set up DESeqDataSet object
dds <- DESeqDataSetFromMatrix(countData = countData,
                              colData = colData, 
                              design = ~ group)
# filter for low count genes
dds <- dds[rowSums(DESeq2::counts(dds)) > 10]

# insert the covariates W1 and W2 computed using RUVs into DESeqDataSet object
colData(dds) <- cbind(colData(dds), 
                      pData(set_s)[rownames(colData(dds)), 
                                   grep('W_[0-9]', 
                                        colnames(pData(set_s)))])

# update the design formula for the DESeq analysis (save the variable of
# interest to the last!)
design(dds) <- ~ W_1 + W_2 + group 
# repeat the analysis 
dds <- DESeq(dds)
# extract deseq results 
res <- results(dds, contrast = c('group', 'CASE', 'CTRL'))
res <- res[order(res$padj),]
```

== RNA-seq 的其他应用
<other-applications-of-rna-seq>
RNA-seq 产生的宝贵数据不仅包含基因层面的信息，还包含外显子和转录本层面的信息。此外，我们从 RNA-seq 中能够提取的信息并不局限于表达定量。我们可以检测可变剪接事件，例如新的异构体 \(Trapnell et al. 2010)，以及外显子的差异使用 \(Anders et al. 2012)。我们还可以观察到可能改变翻译后蛋白产物的序列变异（替换、插入、缺失、RNA 编辑）\(McKenna et al. 2010)。在癌症基因组的背景下，可以利用 RNA-seq 检测基因融合事件 \(McPherson et al. 2011)。最后，对于基因预测或改进已有的基因预测而言，RNA-seq 也是一种有价值的方法 \(Stanke and Morgenstern 2005)。要深入了解如何实现这些分析，建议你研读所引用工具的教程。

== 习题
<exercises>
=== 探索计数表
<exploring-the-count-tables>
在这里，导入一个示例计数表，并对表达数据进行一些探索。

```r
counts_file <- system.file("extdata/rna-seq/SRP029880.raw_counts.tsv",
                           package = "compGenomRData")
coldata_file <- system.file("extdata/rna-seq/SRP029880.colData.tsv", 
                            package = "compGenomRData")
```

+ 使用 TPM 方法对计数进行归一化。 \[难度：#strong[初级]\]
+ 绘制变异度最高的 500 个基因的热图，并与使用变异度最高的 100 个基因得到的热图进行比较。 \[难度：#strong[初级]\]
+ 将 `scale` 参数分别设为 `none` 和 `column`，重新绘制热图，并将结果与 `scale = 'row'` 的结果进行比较。 \[难度：#strong[初级]\]
+ 为样本绘制相关性图，以“椭圆”形式展示样本间的差异，只绘制矩阵的上三角部分，并基于 `average` 连锁聚类方法按层次聚类结果对样本排序。 \[难度：#strong[初级]\]
+ 还可以怎样对计数矩阵取子集，以快速而准确地获得聚类？尝试选取在所有样本中总表达量最高的 100 个基因，重新绘制聚类热图和 PCA 图。 \[难度：#strong[中级]\]
+ 在注释 data.frame 对象中添加一个额外的列来注释样本，并使用更新后的注释 data.frame 绘制热图。（提示：为 CASE 和 CTRL 样本指定不同的批次（batch）值）。绘制 PCA 图，并按新增的变量（例如 batch）为样本着色。 \[难度：中级\]
+ 尝试使用计数表中的全部基因而不是取子集来绘制热图。 \[难度：#strong[高级]\]
+ 使用 #link("https://cran.r-project.org/web/packages/Rtsne/Rtsne.pdf")[`Rtsne` 包] 对表达值绘制 t-SNE 图，并按样本组为数据点着色。将结果与 PCA 图进行比较。 \[难度：#strong[高级]\]

=== 差异表达分析
<differential-expression-analysis-1>
首先，从原始计数出发进行差异表达分析。使用以下数据集：

```
counts_file <- system.file("extdata/rna-seq/SRP029880.raw_counts.tsv", 
                            package = "compGenomRData")
coldata_file <- system.file("extdata/rna-seq/SRP029880.colData.tsv", 
                            package = "compGenomRData")
```

- 导入读段计数表和 colData 表。
- 构建一个 DESeqDataSet 对象。
- 过滤掉计数较低的基因。
- 运行 DESeq2，将 `CASE` 样本与 `CONTROL` 样本进行比较。

现在，你可以开始做下面的练习了：

+ 利用差异表达分析的结果绘制一张火山图。（提示：x 轴表示 log2FoldChange，y 轴表示 -log10(pvalue)）。\[难度：#strong[初级]\]
+ 使用 DESeq2::plotDispEsts 绘制离散度图，并弄清楚这张图的含义。（提示：输入 ?DESeq2::plotDispEsts）\[难度：#strong[初级]\]
+ 探索 `DESeq2::results` 函数的 `lfcThreshold` 参数。它的默认值是什么？把默认值改成例如 `1` 意味着什么？\[难度：#strong[中级]\]
+ 什么是独立过滤？如果我们不使用它会发生什么？用 Google 搜索 `independent filtering statquest`，并观看关于独立过滤的在线视频。\[难度：#strong[中级]\]
+ 使用 `edgeR` 包重新进行差异表达分析。考察 DESeq2 和 edgeR 在差异表达基因列表上的一致程度。\[难度：#strong[高级]\]
+ 使用 `compcodeR` 包，用至少三种不同的工具运行差异表达分析，并按照 `compcodeR` 的 vignette 对结果进行比较和对比。\[难度：#strong[高级]\]

=== 功能富集分析
<functional-enrichment-analysis-1>
+ 重新运行 gProfileR，这次除了 GO 术语之外，还使用 KEGG、REACTOME 等通路注释以及 CORUM 等蛋白质复合物数据库。将结果表按 `precision` 和/或 `recall` 列排序。当分别按 `precision`、`recall` 或 `p.value` 排序时，排名靠前的 GO 术语会发生什么变化？\[难度：#strong[初级]\]
+ 通过为 `GAGE:gage` 函数的 `compare` 参数尝试不同的选项来重复基因集富集分析。结果有何不同？\[难度：#strong[初级]\]
+ 通过将 `gProfiler::gprofiler` 参数设置为 `significant = FALSE`，绘制 GO 术语大小与所得 p 值的散点图。术语大小与 p 值之间是否存在相关性？（提示：对 p 值取 -log10）。如果存在，该如何减轻这种偏倚？\[难度：#strong[中级]\]
+ 使用来自排名前 10 的 GO 术语的基因集进行一次基因集富集分析。\[难度：#strong[中级]\]
+ 还有哪些其他可用的 R 包能够对 RNA-seq 数据集进行基因集富集分析？\[难度：#strong[中级]\]
+ 使用 topGO 包（https:\/\/bioconductor.org/packages/release/bioc/html/topGO.html）重新进行 GO 术语分析。将结果与使用 `gProfileR` 包所得到的结果进行比较和对比。哪个工具更快，是 `gProfileR` 还是 topGO？为什么？\[难度：#strong[高级]\]
+ 给定一个针对人类注释的基因集，如何将它用于 #emph[C. elegans] 数据？（提示：参见 `biomaRt::getLDS`）。\[难度：#strong[高级]\]
+ 从 #link("http://software.broadinstitute.org/gsea/msigdb/collections.jsp")[MSIGDB 数据库] 导入带有 Entrez 标识符的精选通路基因集，并对所有精选基因集重新进行 GSEA。\[难度：#strong[高级]\]

=== 去除表达数据中的非目标变异
<removing-unwanted-variation-from-the-expression-data>
对于下面的练习，请使用以下位置的数据集：

```
counts_file <- system.file('extdata/rna-seq/SRP049988.raw_counts.tsv', 
                           package = 'compGenomRData')
colData_file <- system.file('extdata/rna-seq/SRP049988.colData.tsv', 
                           package = 'compGenomRData')
```

+ 使用从 1 到 10 的多个 `k` 值运行 RUVSeq，并比较和对比每次 RUVSeq 运行所得归一化计数的 PCA 图。\[难度：#strong[初级]\]
+ 使用 `RUVr()` 函数重新运行 RUVSeq。在相同的 `k` 值下，比较 `RUVs`、`RUVg` 和 `RUVr` 的 PCA 图，找出哪一个效果最好。\[难度：#strong[中级]\]
+ 利用 EHF 计数表的差异表达结果绘制必要的诊断图。\[难度：#strong[中级]\]
+ 使用 `sva` 包来发现不想要变异的来源，并利用 `sva` 输出中的变量重新进行差异表达分析，再将结果与使用 `RUVSeq` 校正后的归一化计数得到的 `DESeq2` 结果进行比较。\[难度：#strong[高级]\]
