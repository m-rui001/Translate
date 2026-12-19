#import "../template.typ": *
#import "../cetzfigs.typ": *

= ChIP-seq 分析
<sec-chipseq>
#emph[本章作者]：#strong[Vedran Franke]

蛋白质—DNA 相互作用是基因表达调控的重要组成部分。转录因子和组蛋白等蛋白质与基因表达的水平及所处环境直接相关。其中一些概念已在 #ref(<sec-intro>) 中介绍过，读者如需更深入的入门了解可参阅该章。在本章中，我们将介绍如何处理和分析 ChIP-seq 数据，以鉴定全基因组范围内的蛋白质结合位点，并通过转录因子结合基序（motif）发现潜在的序列环境。

== 调控性的蛋白质—DNA 相互作用
<regulatory-protein-dna-interactions>
最令人着迷的生物学现象之一是：多细胞生物体内种类繁多的不同细胞类型，竟由同一个基因组编码。这一过程究竟是如何实现的，至今仍是生物学中一个悬而未决的重大问题。细胞类型之间的差异体现在诸多特征上：大小、形状、运动能力、表面受体、代谢内容等。然而，影响上述所有特征的最主要因素，是每种细胞类型中哪些基因得到了表达。因此，如果我们能理解是什么控制了哪些基因将被表达、又将在何处表达，我们就能开始勾勒出一幅图景：单一的基因组模板如何孕育出一个复杂的生物体。

如 #ref(<sec-intro>) 中所述，基因表达受一类特殊的基因——转录因子——控制，即控制其他基因的基因。转录因子基因编码的蛋白质能够结合 DNA，并控制 DNA 的特定部分是被转录（表达）还是保持沉默（被阻遏）。它们为每个细胞编写了表达模式。转录因子含有 DNA 结合结构域，这是一类具有特定折叠方式的蛋白质序列，能够识别特定的 DNA 基序（一段较短的核苷酸序列）。这种序列结合赋予了转录因子特异性：转录因子并非结合在 DNA 的任意位置，而是定位于含有相应 DNA 基序的短片段上。

细胞核中的 DNA 缠绕在一个称为组蛋白复合体的蛋白质复合物上。组蛋白沿 DNA 排成一条“串珠”链。通过改变自身位置，组蛋白可以使 DNA 的某些部分对转录因子更易或更难接近。组蛋白复合体还可以被不同的翻译后修饰所化学修饰（见 #ref(<sec-intro>)）。这些修饰会改变组蛋白的移动性及其与不同蛋白质的相互作用，从而在 DNA 序列之上构建出另一层调控机制。

为了理解某个转录因子的靶基因，以及它们如何调控基因表达，我们需要知道该转录因子在 DNA 上的位置。

== 用 ChIP-seq 测量蛋白质—DNA 相互作用
<measuring-protein-dna-interactions-with-chip-seq>
ChIP-seq 是“染色质免疫沉淀后测序”（chromatin immunoprecipitation followed by sequencing）的缩写，是一种用于寻找 DNA 上被蛋白质结合位置 experimental 方法。它已被广泛用于研究转录因子的体内结合偏好以及修饰组蛋白的基因组分布。

在本章的后续内容中，你将学习如何对 ChIP-seq 数据集进行质量控制、执行 peak calling 以找出被结合的区域，以及评估 peak calling 的质量。

获得 peak 之后，你将学习如何进行序列分析以构建基序模型，以及如何比较不同实验之间的信号。生物学实验通常包含一连串相继的步骤，每一步都可能深刻影响数据质量及后续分析。计算生物学家必须对实验设计和底层实验步骤有深入的了解，才能选择合适的工具和分析类型，从而得到正确可靠的结果 \(Kharchenko et al. 2008; Kidder et al. 2011; Landt et al. 2012; Chen, Negre, Li, Mieczkowska, Slattery, Liu, Zhang, Kim, He, Zieba, Ruan, et al. 2012; Felsani et al. 2015)。在本章中，我们将介绍 ChIP-seq 分析的主要实验步骤，并讨论最常见的实验陷阱。

该方法的基本原理是利用特异性抗体来富集被目标蛋白质结合的 DNA 片段。

随后对这些 DNA 片段进行测序，将其比对到相应的参考基因组上，并通过计算分析来区分真正被蛋白质结合的区域与背景区域。

实验方法如 #ref(<fig-ChIP-seq-Protocol-plot>) 所示，由以下步骤组成：

+ 用甲醛对细胞进行交联，使蛋白质与 DNA 结合。这一过程将蛋白质与 DNA 共价连接。

+ 利用超声打断或酶切消化将 DNA 片段化，把 DNA 剪切成小片段（长度范围为 50 - 500 bp）。

+ 使用特异性抗体进行免疫沉淀。免疫沉淀这一步骤可富集与该蛋白质结合的片段。

+ 逆转交联。释放 DNA 片段，以便进行后续处理。

+ DNA 片段的长度筛选。只有特定长度的片段才会被用于文库构建和测序。

+ 利用 PCR 扩增片段。DNA 的量是该实验流程的限速步骤，因此需要使用 PCR 对片段进行扩增。

+ DNA 片段测序

#figure(image("../figures/Chip-Seq_Protocol_Extended.png", width: 50.0%),
  caption: [     ChIP-seq 实验流程的主要实验步骤。   ]
)
<fig-ChIP-seq-Protocol-plot>

测序完成后，计算生物学家的任务是评估实验质量、找到目标蛋白的位置，并最终与现有数据集进行整合。

实验流程中的每一步都可能影响数据集的质量以及后续的分析步骤。因此，对每一个测序实验进行质量控制至关重要。

== 影响 ChIP-seq 实验与分析质量的因素
<factors-that-affect-chip-seq-experiment-and-analysis-quality>
=== 抗体特异性
<antibody-specificity>
抗体特异性这一术语指的是，相对于细胞中存在的其他所有物质，抗体与其偏好靶标结合的强弱程度。它是决定 ChIP 实验能否成功实施的最关键指标。抗体可能以相同的亲和力结合多种蛋白，这被称为抗体交叉反应。如果一种抗体与多种蛋白发生交叉反应，ChIP 实验的结果就会变得含糊不清：我们得到的将不是目标蛋白在 DNA 上的结合位置，而是多种蛋白结合信号的叠加。这样的数据无法被正确分析，并会导致错误的结论。验证抗体特异性的实验流程有很多，一种抗体必须通过多项测试才能被认为是合格的。ENCODE 联盟列出了具体的推荐标准 \(Landt et al. 2012)。

每次分析一个新的 ChIP-seq 实验时，我们都必须花时间确认所有必要的实验对照均已完成，以验证抗体特异性 \(Wardle and Tan 2015)。

=== 测序深度
<sequencing-depth>
测序深度的差异是我们在 ChIP-seq 实验中遇到的第一个系统性技术偏差。也就是说，不同样本所包含的测序读段数量各不相同。不同的测序深度会影响我们检测富集区域的能力，并使样本间的比较变得复杂 \(Jung et al. 2014)。消除测序深度对定量分析影响的统计过程称为深度缩放（depth scaling）；我们计算出一个缩放因子，在比较之前用它乘以信号强度。归一化方法有多种，每种方法都带有各自的假设。#strong[标度归一化]是将（特定基因组位置上的）读段计数除以测序读段总数。该方法假定 ChIP 效率在所有研究条件下都同样良好。由于不同抗体的 ChIP 效率存在差异，这种方法通常不适用于比较针对不同蛋白进行的 ChIP-seq 实验。#strong[稳健归一化]试图找出在不同生物学条件之间不发生变化的基因组区域（即蛋白持续结合的区域），然后以这些区域中读段的总和作为缩放因子。该方法假定我们能够可靠地识别出不发生变化的区域 \(Shao et al. 2012)。#strong[背景归一化]假定基因组可以划分为两类：背景区域和真实信号区域，然后利用背景区域中的读段数量来定义缩放因子 \(Liang and Keleş 2012)。#strong[外部归一化]使用外部参照进行归一化；我们加入来自远缘物种的已知量染色质，或人工合成的 spike-in，将其作为缩放参照。当我们认为两种生物学条件之间的结合谱存在全局变化——即信号谱发生非常大的改变时，就会使用这种方法 \(Bonhoure et al. 2014)。

归一化方法的选择取决于分析的类型 \(Angelini et al. 2015)\;如果我们想定量比较不同细胞类型中不同组蛋白修饰的丰度，那么所需的归一化方法将不同于在同一条件下比较转录因子（TF）结合时所需的方法。

=== PCR 重复
<pcr-duplication>
ChIP 实验之后获得的 DNA 量往往低于能够进行测序的最低量。聚合酶链式反应（PCR）是一种用于扩增 DNA 片段的技术，可在测序前增加样品中的 DNA 量。PCR 是一个随机过程，也就是说每次 PCR 反应的结果都无法预测。由于其随机特性，PCR 可能成为 ChIP-seq 实验中变异性的一个重要来源 \(Aird et al. 2011; Benjamini and Speed 2012; Teng and Irizarry 2016)。因此有必要进行质量控制，以检查所有样品是否具有相同的序列特性，即相同的二核苷酸（如 CpG）富集程度。如果各样品的序列特性存在差异，就意味着我们在分析过程中必须将它们考虑在内 \(Teng and Irizarry 2017)。

=== 生物学重复
<biological-replicates>
生物学重复是来自不同样品、对应于相同生物学条件的独立执行的 ChIP-seq 实验。它们对于评估 ChIP 质量不可或缺，并能让我们估计实验中因未知生物学变量而产生的变异性。如果没有生物学重复，就不可能在统计学上比较来自不同生物学条件的 ChIP-seq 样品，因为我们无从得知所观察到的变化究竟源于固有的生物学变异性（其来源我们并不了解），还是源于生物学条件的改变（实验中使用了不同的组织或转录因子）。如果我们遇到不包含生物学重复的实验设计，就应对由此类分析得出的所有结论持高度怀疑的态度。

=== 对照实验
<control-experiments>
有以下三种类型的对照实验，可用于控制已知和未知的实验偏差：

+ #strong[输入对照]：对基因组 DNA 进行测序，但不经过免疫沉淀步骤。

+ #strong[IgG 对照]：使用非特异性 IgG 抗体的多克隆混合物来代替特异性抗体。

+ #strong[敲除对照]：在不含有目标蛋白的生物学系统中进行 ChIP 实验（即在转录因子被敲除的细胞系中）\(Krebs et al. 2014)。

每种类型的对照实验都能控制某一类实验偏差。

#strong[输入对照]是最常使用的对照类型。它反映了基因组各区域对 ChIP 流程的易感性差异。由于染色质具有层级结构，不同基因组区域在交联、超声破碎和免疫沉淀方面的倾向各不相同。这导致观察到来自不同基因组区域的 DNA 片段的概率并不均等。由于不同细胞类型（细胞系和癌细胞系）具有不同的染色质结构，ChIP 样品在所观察到的富集谱中会表现出细胞类型特异的偏差。需要注意的一个重要事项是：输入对照本质上是一个缩减版的全基因组测序实验，而 ChIP 仅富集基因组区域的一个子集。如果 ChIP 样品和输入对照样品测序到相同深度（相同数目的读段），输入样品中的背景分布将被欠采样。因此建议对输入样品的测序深度高于 ChIP 样品 \(Chen, Negre, Li, Mieczkowska, Slattery, Liu, Zhang, Kim, He, Zieba, and others 2012)。

#strong[IgG 对照]使用非特异性抗体的混合液来控制背景结合。原则上，这些抗体应当从用于制备特异性抗体（用于 ChIP）的同一批血清中分离得到。从理论上讲，它应当给出非特异性结合的背景谱。然而，合适的对照往往难以获得。此外，由于这些抗体不具有特异性，沉淀得到的 DNA 量会很低，样本将需要额外轮次的 PCR 扩增。

#strong[KO 对照]是在天然蛋白不存在的生物系统中进行的 ChIP 实验。这类实验刻画的是抗体对其他蛋白以及直接对 DNA 的非特异性结合。主要的、也是唯一的顾虑在于，敲除（或敲低）所造成的扰动会使细胞发生太大的改变，以至于其 ChIP 谱与原始细胞不再具有可比性。这是最准确的一类对照实验，然而，如果细胞在敲除后无法存活，或者根本无法实施敲除，那么这类实验在技术上往往难以进行。

=== 使用带标签的蛋白
<using-tagged-proteins>
如果没有质量足够好的抗体可用，可以转而采用这样的构建体：通过工程手段为目标蛋白加上一个可用于 ChIP 的标签。此类实验的合适对照，是在含有该工程化蛋白的细胞系中以及不含该蛋白的细胞系中分别进行 ChIP。必须注意的是，加标签的操作可能改变蛋白的结合偏好，进而影响实验结论。

== ChIP 数据的预处理
<pre-processing-chip-data>
ChIP 预处理的重点在于检查测序实验的质量、去除测序伪影，并通过读段比对找出被测序片段在基因组上的位置。质量控制包括读段质量控制和接头修剪。这些方法在 #ref(<sec-processingReads>) 中有深入的介绍。

=== ChIP-seq 数据的比对
<mapping-of-chip-seq-data>
比对（mapping）是试图定位产生每条基因组片段（即每条测序读段）的确切基因组位置的过程。有多种工具可用于比对 ChIP-seq 数据集：Bowtie、Bowtie2、BWA \(Langmead et al. 2009; Langmead and Salzberg 2012; Li and Durbin 2009)，它们的灵敏度和特异性都相差无几 \(Ruffalo et al. 2011)。读段长度是对比对过程影响最大的变量。测序读段越长，就越能唯一地将其定位到基因组上的某个位置。被模糊地分配到基因组多个位置的读段称为多重比对读段（multi-mapping reads）。这类片段通常由重复性基因组区域产生，例如反转录转座子、假基因或旁系同源基因 \(Li and Freudenberg 2014)。重要的是，要事先判断这些重复区域是否与当前实验设置相关（即我们是否想研究嗅觉受体中的转录因子结合）。如果是，那么多重比对读段就应纳入分析；如果不是，则应将其剔除。这一步在比对阶段完成，方法是限制一条读段可以比对到的位置数量。处理多重比对读段的方法因具体应用场景而异，本章不予讨论。更多信息请参阅文献 \(Chung et al. 2011)。

目前的 Illumina 测序流程可以对 DNA 片段从一端或两端进行测序。从两端测序称为 #strong[双端（paired-end）] 测序，它能显著提高样本的 #strong[可比对性（mappability）]，即基因组中可被唯一比对的比例。此外，它还能直接给出平均 DNA 片段长度的估计值，而这一参数对质量控制和峰识别都很重要。尽管双端测序总是更可取，但它会大幅增加测序成本，有时令人望而却步。

比对到同一基因组位置（相同染色体、位置和链）的不同读段称为 #strong[重复读段（duplicated reads）]。这类读段表明同一条 DNA 片段在建库过程中出现了多次。这可能是由于使用高特异性抗体带来的高度富集所致，也可能是 PCR 扩增过程中人为产生的。由于我们无法确定重复片段的确切来源，在峰识别过程中通常会将它们合并，即当多条读段比对到相同的染色体、位置和链时，只保留一条读段。如果转录因子只结合基因组中少数几个区域，这种数据削减可能过于严格，此时可以通过允许每个位置最多保留 #strong[N] 条不同读段来提高灵敏度（即如果同一位置比对到的读段超过 #strong[N] 条，则只保留 #strong[N] 条用于后续分析）。

一些峰识别算法内置了自动化的统计方法，用于确定分析中每个位置所使用的读段数量 \(Zhang et al. 2008)。

需要考虑的一个重要问题是实验所用的基因组。细胞系、癌症样本和个人基因组通常含有参考基因组中不存在的基因组结构变异（重复、插入和缺失）。这类区域可能在 ChIP-seq 实验中造成假阴性和假阳性。如果某个区域在实验体系中存在多个拷贝，而在参考基因组中只有一个拷贝，那么它在最终的测序文库中会相对富集。在比对步骤中，这些片段会堆积在单一位置上，形成一个人为的 peak，可能被错误地判定为结合事件。这类区域被称为 #strong[黑名单（blacklisted）] 区域，应从后续分析中剔除。#link("http://genome.ucsc.edu")[UCSC 浏览器数据库] 中包含常用模式生物物种的此类区域数据表。

本章假定读者已经熟悉计算数据处理中的以下技术与概念知识。通过 #ref(<sec-processingReads>) 和 #ref(<sec-genomicIntervals>)，你应当熟悉多重比对读段的概念，以及 BED、GTF、WIG、bigWig、BAM 等文件格式。你还应当熟悉 PCR、什么是 PCR 重复、DNA 正链和负链，以及技术重复和生物学重复。

== ChIP 质量控制
<chip-quality-control>
读段质量评估的目标是检查测序是否产生了足够多的高质量读段，而 ChIP 质量控制的目标则是确认染色质免疫沉淀富集是否成功。这是 ChIP-seq 分析中至关重要的一步，因为它可以帮助我们识别低质量的 ChIP 样本，并提供哪些实验环节出了问题的信息。

ChIP 质量控制包括四个步骤：

+ 样本相关性聚类：对全基因组信号谱之间的两两相关性进行聚类。

+ 在基因组浏览器中进行数据可视化。

+ 平均片段长度测定：确定 ChIP 是否富集了特定长度的片段。

+ GC 偏倚的可视化。这里我们将绘制 ChIP 富集程度与对应基因组区间平均 GC 含量的关系图。

=== 数据
<the-data>
在本节中，我们将先熟悉一下本章将要使用的数据集。实验数据下载自公开的 ENCODE \(ENCODE Project Consortium 2012) ChIP-seq 实验数据库。实验在类淋巴母细胞系 GM12878 上进行，并使用标准的 ENCODE ChIP-seq 流程比对到人类基因组 GRCh38（hg38）版本。出于计算时间的考虑，在本章中我们选取了对应于人类 21 号染色体（chr21）的数据子集。

这些数据集位于 `compGenomRData`} 包中。可以使用 `system.file()` 命令获取数据集的存放位置，具体方式如下：

```r
data_path = system.file('extdata/chip-seq',package='compGenomRData')
```

可以使用 `list.files()` 函数列出可用的数据集：

```r
chip_files = list.files(data_path, full.names=TRUE)
```

该数据集由以下 ChIP 实验组成：

+ #strong[转录因子]：CTCF、SMC3、ZNF143、PolII（RNA 聚合酶 2）

+ #strong[组蛋白修饰]：H3K4me3、H3K36me3、H3k27ac、H3k27me3

+ 多种输入样本

=== 样本聚类
<sample-clustering>
聚类是一种根据相似性对样本进行分组的排序方法；越相似的样本会被分得越近。聚类方法的具体细节在 #ref(<sec-unsupervisedLearning>) 中已有描述。对 ChIP 信号谱进行聚类有两个目的：其一是确认生物学重复之间是否存在一致性；生物学重复之间的相似性应当高于不同蛋白的 ChIP 之间的相似性。其二是检验我们的实验是否符合已知的先验知识。例如，我们预期属于同一蛋白复合物的蛋白之间会表现出更高的相似性。

为了对 ChIP 信号进行定量，我们首先在整个基因组上构建宽为 1 kb 的平铺窗口，然后对每个实验统计每个窗口中的读段数目。接着我们对计数进行归一化，以消除各实验读段总数不同的影响，最后计算所有样本两两之间的相关性。尽管这种做法是一种较为粗略的数据定量方式，但它足以提供判断数据质量所需的信息。

利用 `GenomeInfoDb`，我们首先获取对应于人类基因组 hg38 版本的染色体长度，并筛选出人类 21 号染色体的长度。

```r
# load the chromosome info package
library(GenomeInfoDb)

# fetch the chromosome lengths for the human genome
hg_chrs = getChromInfoFromUCSC('hg38')

# find the length of chromosome 21
hg_chrs = subset(hg_chrs, grepl('chr21$',chrom))
```

`GenomicRanges` 包中的 `tileGenome()` 函数可以在感兴趣的基因组上构建等宽的窗口。该函数接受两个参数：

+ 染色体长度向量

+ 窗口大小

首先，我们将染色体长度 #emph[data.frame] 转换为 #emph[命名向量]。

```r
# downloaded hg_chrs is a data.frame object,
# we need to convert the data.frame into a named vector
seqlengths = with(hg_chrs, setNames(size, chrom))
```

然后我们构建窗口。

```r
# load the genomic ranges package
library(GenomicRanges)

# tileGenome function returns a list of GRanges of a given width, 
# spanning the whole chromosome
tilling_window = tileGenome(seqlengths, tilewidth=1000)

# unlist converts the list to one GRanges object
tilling_window = unlist(tilling_window)
```

```
## GRanges object with 46710 ranges and 0 metadata columns:
##           seqnames            ranges strand
##              <Rle>         <IRanges>  <Rle>
##       [1]    chr21            1-1000      *
##       [2]    chr21         1001-2000      *
##       [3]    chr21         2001-3000      *
##       [4]    chr21         3001-4000      *
##       [5]    chr21         4001-5000      *
##       ...      ...               ...    ...
##   [46706]    chr21 46704985-46705984      *
##   [46707]    chr21 46705985-46706984      *
##   [46708]    chr21 46706985-46707984      *
##   [46709]    chr21 46707985-46708984      *
##   [46710]    chr21 46708985-46709983      *
##   -------
##   seqinfo: 1 sequence from an unspecified genome
```

我们将使用 `GenomicAlignments` 包中的 `summarizeOverlaps()` 函数来统计每个基因组窗口中的读段数目。该函数会自动对所有实验进行计数。`summarizeOverlaps()` 函数返回一个 `SummarizedExperiment` 对象。该对象包含计数结果、用于定量的基因组区间以及样本描述信息。

```r
# load GenomicAlignments
library(GenomicAlignments)

# fetch bam files from the data folder
bam_files = list.files(
    path       = data_path, 
    full.names = TRUE, 
    pattern    = 'bam$'
)

# use summarizeOverlaps to count the reads
so = summarizeOverlaps(tilling_window, bam_files)

# extract the counts from the SummarizedExperiment
counts = assays(so)[[1]]
```

不同的 ChIP 实验测序深度不同；每个实验包含的读段数目也不相同。为了消除实验深度对定量的影响，需要对样本进行归一化。针对 ChIP 数据的标准归一化方法是将每个平铺窗口中的计数除以测序读段总数，再乘以一个常数因子（以避免出现极小的数值）。这种归一化方法称为 #strong[cpm]，即每百万读段计数。

$ "CPM" = "counts" times (10^6 \/ "total number of reads") $

```r
# calculate the cpm from the counts matrix
# the following command works because 
# R calculates everything by columns
cpm = t(t(counts)*(1000000/colSums(counts)))
```

我们去除所有没有重叠读段的 tile。计数为 0 的 tile 不会提供任何额外的区分能力，反而会在样本之间引入人为的相似性（即：只有少数结合区域的样本会有大量计数为 $0$ 的 tile，而它们并不一定拥有任何相互重叠的富集 tile）。

```r
# remove all tiles which do not contain reads
cpm = cpm[rowSums(cpm) > 0,]
```

我们使用 `sub()` 函数来缩短 cpm 矩阵的列名。

```r
# change the formatting of the column names
# remove the .chr21.bam suffix
colnames(cpm) = sub('.chr21.bam','',   colnames(cpm))

# remove the GM12878_hg38 prefix
colnames(cpm) = sub('GM12878_hg38_','',colnames(cpm))
```

最后，我们使用 `cor()` 函数计算两两 Pearson 相关系数。该函数以“区域 × 样本”的计数矩阵作为输入，返回一个“样本 × 样本”矩阵，其中每个元素包含两个样本之间的相关系数。

```r
# calculates the pearson correlation coefficient between the samples
correlation_matrix = cor(cpm, method='pearson')
```

`ComplexHeatmap` \(Gu et al. 2016) 包中的 `Heatmap()` 函数用于对相关系数进行可视化。} 该函数会自动执行层次聚类——将两两相关性最高的样本归为一组。对角线表示每个样本与其自身之间的相关性。

```r
# load ComplexHeatmap
library(ComplexHeatmap)

# load the circlize package, and define 
# the color palette which will be used in the heatmap
library(circlize)
heatmap_col = circlize::colorRamp2(
    breaks = c(-1,0,1),
    colors = c('blue','white','red')
)

# plot the heatmap using the Heatmap function
Heatmap(
    matrix = correlation_matrix, 
    col    = heatmap_col
)
```

#figure(image("../figures/sample-clustering-complex-heatmap-1.png", width: 50.0%),
  caption: [     利用 Pearson 相关系数展示 ChIP-seq 样本相似性的热图。   ]
)
<fig-sample-clustering-complex-heatmap>

在 #ref(<fig-sample-clustering-complex-heatmap>) 中，我们可以看到一个完美体现质量控制重要性的例子。#strong[CTCF] 是一种与 Cohesin 复合体共定位的锌指蛋白。#strong[SMC3] 是 Cohesin 复合体的一个亚基，因此我们预期 #strong[SMC3] 的信号谱与 #strong[CTCF] 的信号谱具有高度相关性。#strong[SMC3] 的第二个生物学重复正是如此，而第一个重复（SMC3\_r1）却与 input 样本聚为一类。这表明该样本的富集程度可能较低。我们可以看到，ChIP 样本与 Input 样本形成了各自独立的聚类。这意味着 ChIP 样本存在片段的富集。此外，我们还看到其他实验的生物学重复彼此聚类在一起。

=== 在基因组浏览器中进行可视化
<visualization-in-the-genome-browser>
在任何 ChIP-seq 分析中，首要步骤之一都应该是查看数据。通过查看数据，我们可以对实验质量形成直观认识，并开始察觉样本之间初步的相关性，从而利用这些信息指导后续分析。这既可以通过绘制感兴趣区域周围的信号谱来实现，也可以通过将数据加载到基因组浏览器（例如 IGV 或 UCSC 基因组浏览器）中来实现。

基因组浏览器是一类独立运行的应用程序，它们将基因组表示为一维（1D）坐标系。借助这类浏览器，我们可以同时对多种类型的注释数据和实验数据进行可视化与比较。

基因组浏览器能够可视化大多数常用的基因组数据格式：BAM、BED、wig 和 bigWig。查看数据最简单的方法是将 .bam 文件加载到浏览器中。这会向我们展示每一条比对上的读段的序列和位置。如果我们想并行查看多个样本，加载每一条比对上的读段就会受到限制：它会占用大量计算资源，而且信息量之大也使视觉比较难以进行。我们希望对数据进行转换，从而得到一种压缩后的可视化结果，它能展示样本的主要性质，即富集的质量与位置。这可以通过将读段富集汇总为信号谱来实现——整个实验被转换为一个数值向量，即覆盖度向量。该向量包含基因组上每个位置有多少条读段重叠的信息。

我们将按以下步骤进行：首先，将一个 #strong[.bam] 文件导入 #strong[R]；然后计算信号谱（构建覆盖度向量）；最后，将该向量导出为 #strong[.bigWig] 文件。

首先，我们选取一个 ChIP 样本。

```r
# list the bam files in the directory
# the '$' sign tells the pattern recognizer to omit bam.bai files
bam_files = list.files(
    path       = data_path, 
    full.names = TRUE, 
    pattern    = 'bam$'
)

# select the first bam file
chip_file = bam_files[1]
```

我们将使用 `GenomicAlignments` 包中的 `readGAlignments()` 函数将读段加载到 #strong[R] 中，然后使用 `GRanges()` 函数将其转换为 `GRanges` 对象。

```r
# load the genomic alignments package
library(GenomicAlignments)

# read the ChIP reads into R
reads = readGAlignments(chip_file)

# the reads need to be converted to a granges object
reads = granges(reads)
```

由于 DNA 片段是从其两端（3' 端和 5' 端）进行测序的，读段的富集并不对应于结合蛋白的确切位置。相反，读段的末端会在真实结合位置的上下游形成富集簇。为了校正这一点，我们使用了一个小技巧。在创建信号谱之前，我们会将读段朝其 #strong[3'] 端方向延伸。读段被延伸为 200 个碱基对长度的片段。这是一种经验性措施，对应于 Illumina 样品制备试剂盒的平均片段大小。实际平均片段大小会与 200 个碱基对有所差异，但只要偏差不大（即大于 200 个碱基对的情况不存在），就不会影响样本的视觉特性。

读段延伸通过 `resize()` 函数完成。该函数接受两个参数：

+ `width`：最终得到的片段宽度

+ `fix`：指定片段中不应改变的位置（若 `fix` 设为 start，读段将朝 #strong[3'] 端方向延伸；若 `fix` 设为 end，则读段将朝 #strong[5'] 端方向延伸）

```r
# extends the reads towards the 3' end
reads = resize(reads, width=200, fix='start')

# keeps only chromosome 21
reads = keepSeqlevels(reads, 'chr21', pruning.mode='coarse')
```

将读段转换为覆盖度向量使用 `coverage()` 函数完成。该函数只接受一个参数（`width`），对应染色体大小。为此，我们可以使用之前创建的 `seqlengths` 变量。`coverage()` 函数将读段转换为一个压缩的 `Rle` 对象。我们在 #ref(<sec-genomicIntervals>) 中已经介绍过这些工作流程。

```r
# convert the reads into a signal profile
cov = coverage(reads, width = seqlengths)
```

```
## RleList of length 1
## $chr21
## integer-Rle of length 46709983 with 199419 runs
##   Lengths: 5038228     200   63546      20 ...     200    1203     200   27856
##   Values :       0       1       0       1 ...       1       0       1       0
```

输出文件的文件名是通过将文件后缀从 #strong[.bam] 改为 #strong[.bigWig] 来创建的。

```r
# change the file extension from .bam to .bigWig
output_file = sub('.bam','.bigWig', chip_file)
```

现在我们可以使用 rtracklayer 包中的 `export.bw()` 函数来写出 bigWig 文件。

```r
# load the rtracklayer package
library(rtracklayer)

# export the bigWig output file
export.bw(cov, 'output_file')
```

==== 使用 Gviz 可视化 track 数据
<vizualization-of-track-data-using-gviz>
我们可以使用 `Gviz` 包创建类似基因组浏览器的可视化，该包已在 #ref(<sec-genomicIntervals>) 中介绍过。`Gviz` 是一个能够对基因组学实验进行详尽自定义可视化的工具。其基本使用原则是先定义 track，每个 track 可以表示基因组注释或信号谱；随后我们定义各 track 的顺序并绘制它们。这里我们将定义两个 track：一个是基因组坐标轴，用于显示人类 21 号染色体上的位置；另一个是来自我们 CTCF 实验的信号 track。

```r
library(Gviz)
# define the genome axis track
axis   = GenomeAxisTrack(
    range = GRanges('chr21', IRanges(1, width=seqlengths))
)

# convert the signal into genomic ranges and define the signal track
gcov   = as(cov, 'GRanges')
dtrack = DataTrack(gcov, name = "CTCF", type='l')

# define the track ordering
track_list = list(axis,dtrack)
```

track 使用 `plotTracks()` 函数绘制。`sizes` 参数的大小需要与 track\_list 相同，用于定义每个 track 的相对大小。#ref(<fig-genome-browser-gviz-show>) 展示了 `plotTracks()` 函数的输出结果。

```r
# plot the list of browser tracks
# sizes argument defines the relative sizes of tracks
# background title defines the color for the track labels
plotTracks(
    trackList        = track_list, 
    sizes            = c(.1,1), 
    background.title = "black"
)
```

#figure(image("../figures/genome-browser-gviz-show-1.png", width: 50.0%),
  caption: [     使用 Gviz 将 ChIP-seq 信号可视化为浏览器 track。   ]
)
<fig-genome-browser-gviz-show>

=== 正链与负链的互相关
<plus-and-minus-strand-cross-correlation>
正链与负链之间的互相关是一种量化 DNA 文库是否富集了特定长度片段的方法。

正链与负链之间的相似性定义为比对到 #strong[\+] 链和 #strong[\-] 链的读段信号谱之间的相关性。读段的分布如 #ref(<fig-Figure-BrowserScreenshot>) 所示。

#figure(image("../figures/BrowserScreenshot.png", width: 50.0%),
  caption: [     一个 ChIP 样本和对照样本比对读段的浏览器截图。ChIP 样本的读段呈不对称分布；比对到 + 链的读段位于 peak 的左侧，而比对到 - 链的读段位于 peak 的右侧。   ]
)
<fig-Figure-BrowserScreenshot>

由于测序本身的特性，对应于片段 #strong[5'] 端的读段会比对到与来自 #strong[3'] 端的读段相反的链上。大多数情况下（取决于测序方案），来自片段 #strong[5'] 端的读段比对到 #strong[\+] 链，而来自 #strong[3'] 端的读段则比对到 #strong[\-] 链。

我们通过将 #strong[\+] 链上的信号移动一个预先设定的量（即移动 1 - 400 个核苷酸），并针对每次移动计算 #strong[\+] 链与 #strong[\-] 链之间的相关性，来计算互相关。随后我们绘制相关性随移动量的变化曲线，并找出最大值。该最大值应当对应于文库中 DNA 片段的平均长度。这个数值可以告诉我们 ChIP 是否富集了特定长度的片段（即 ChIP 是否成功）。

由于基因组数据规模庞大，计算全基因组（甚至整条染色体）信号谱之间的 Pearson 相关性在计算上可能代价过高。为了解决这个问题，我们会采用一个技巧：忽略信号谱的动态范围，只保留哪些基因组碱基包含片段末端的信息。这可以通过计算读段起始位置的覆盖度向量（每条链分别计算），并将覆盖度向量转换为布尔向量来实现。布尔向量包含哪些基因组位置存在 DNA 片段末端的信息。

两个布尔向量之间的相似性可以使用 Jaccard 指数快速计算。Jaccard 指数定义为两个布尔向量的交集除以它们的并集，如 #ref(<fig-FigureJaccardSimilarity>) 所示。

#figure(cetz-jaccard(),
  caption: [     Jaccard 相似性定义为两个集合的交集与并集之比。   ]
)
<fig-FigureJaccardSimilarity>

首先，我们加载其中一个 CTCF ChIP 实验的读段。然后分别为 #strong[\+] 链和 #strong[\-] 链上的读段创建信号谱。与之前不同，我们不再将读段延伸到预期的平均片段长度（200 个碱基对），而是只保留每个读段的起始位置。

```r
# load the reads
reads = readGAlignments(chip_file)
reads = granges(reads)

# keep only the starting position of each read
reads = resize(reads, width=1, fix='start')

reads = keepSeqlevels(reads, 'chr21', pruning.mode='coarse')
```

现在我们可以计算读段起始位置的覆盖度向量。随后通过查询哪些基因组位置满足 $c o v e r a g e > 0$，覆盖度向量会自动转换为布尔向量。

```r
# calculate the coverage profile for plus and minus strand
reads = split(reads, strand(reads))

# coverage(x, width = seqlengths)[[1]] > 0 
# calculates the coverage and converts
# the coverage vector into a boolean
cov   = lapply(reads, function(x){
    coverage(x, width = seqlengths)[[1]] > 0
})
cov   = lapply(cov, as.vector)
```

现在，我们将把正链的覆盖度向量平移 $1$ 至 $400$ 个碱基对，并对每一对平移计算正链与负链向量之间的 Jaccard 指数。

```r
# defines the shift range
wsize = 1:400

# defines the jaccard similarity
jaccard = function(x,y)sum((x & y)) / sum((x | y))

# shifts the + vector by 1 - 400 nucleotides and 
# calculates the correlation coefficient
cc = shiftApply(
    SHIFT = wsize, 
    X     = cov[['+']], 
    Y     = cov[['-']], 
    FUN   = jaccard
)

# converts the results into a data frame
cc = data.frame(fragment_size = wsize, cross_correlation = cc)
```

最后，我们可以绘制平移碱基对数与相关系数的关系图：

```r
library(ggplot2)
ggplot(data = cc, aes(fragment_size, cross_correlation)) +
    geom_point() +
    geom_vline(xintercept = which.max(cc$cross_correlation), 
               size=2, color='red', linetype=2) +
    theme_bw() +
    theme(
        axis.text = element_text(size=10, face='bold'),
        axis.title = element_text(size=14,face="bold"),
        plot.title = element_text(hjust = 0.5)) +
    xlab('Shift in base pairs') +
    ylab('Jaccard similarity') 
```

#figure(image("../figures/correlation-plot-1.png", width: 50.0%),
  caption: [     该图显示了 + 链与 $-$ 链上 ChIP-seq 信号之间的相关系数。分布的峰值标示出片段大小   ]
)
<fig-correlation-plot>

#ref(<fig-correlation-plot>) 显示了以碱基对为单位的平移量，其对应于相关系数的最大值，从而给出了预期平均 DNA 片段长度的近似值。由于该值既不为 0，也不是单调递减的，我们可以得出结论：ChIP 样本中存在某些片段的大量富集。

=== GC 偏倚定量
<gc-bias-quantification>
PCR 扩增过程可能会在 ChIP 实验中造成显著偏倚。这种偏倚可能受 DNA 片段大小分布、序列组成、PCR 引物的六聚体分布以及扩增所使用的循环数的影响。要判断某些样本的序列组成是否存在显著差异，一种方法是考察具有不同 GC 组成的区域在所有实验中是否被均等地富集。

我们将按如下步骤操作：首先计算每个平铺窗口（tilling window）的 GC 含量，然后将 GC 含量与每个窗口对应的 cpm（每百万读段计数）值进行比较。

```r
# fetches the chromosome lengths and constructs the tiles
library(GenomeInfoDb)
library(GenomicRanges)

hg_chrs        = getChromInfoFromUCSC('hg38')
hg_chrs        = subset(hg_chrs, grepl('chr21$',chrom))
seqlengths     = with(hg_chrs, setNames(size, chrom))

# tileGenome produces a list per chromosome
# unlist combines the elemenents of the list 
# into one GRanges object
tilling_window = unlist(tileGenome(
    seqlengths = seqlengths, 
    tilewidth  = 1000
))
```

我们将从 `BSgenome.Hsapiens.UCSC.hg38` 包中提取序列信息。`BSgenome` 是 Bioconductor 中用于基因组序列的通用容器。序列通过 `getSeq()` 函数从 `BSgenome` 容器中提取。`getSeq()` 函数以基因组对象以及包含感兴趣区域的 ranges 作为输入；在本例中，即平铺窗口。该函数返回一个 `DNAString` 对象。

```r
# loads the human genome sequence
library(BSgenome.Hsapiens.UCSC.hg38)

# extracts the sequence from the human genome
seq = getSeq(BSgenome.Hsapiens.UCSC.hg38, tilling_window)
```

为了计算 GC 含量，我们将在 `DNAString` 对象上使用 `oligonucleotideFrequency()` 函数。通过将 width 参数设为 2，我们将计算 #strong[二核苷酸] 频率。结果表中的每一行将包含在每个平铺窗口中观察到的所有可能二核苷酸的数目。由于我们的平铺窗口长度相同，因此不一定需要按窗口长度对计数进行归一化。如果所有窗口的长度各不相同（例如在 ChIP-seq peak 处），那么归一化就是先决条件。

```r
# calculates the frequency of all possible dimers 
# in our sequence set
nuc = oligonucleotideFrequency(seq, width = 2)

# converts the matrix into a data.frame
nuc = as.data.frame(nuc)

# calculates the percentages, and rounds the number
nuc = round(nuc/1000,3)
```

现在我们可以将 GC 频率与 cpm 值结合起来。我们将把 cpm 值转换到 log10 尺度。为了避免计算 $l o g \( 0 \)$，我们为 cpm 加上伪计数 1。

```r
# counts the number of reads per tilling window 
# for each experiment
so = summarizeOverlaps(tilling_window, bam_files)

# converts the raw counts to cpm values
counts  = assays(so)[[1]]
cpm     = t(t(counts)*(1000000/colSums(counts)))

# because the cpm scale has a large dynamic range
# we transform it using the log function
cpm_log = log10(cpm+1)
```

将 cpm 值与 GC 含量合并，

```r
gc = cbind(data.frame(cpm_log), GC = nuc['GC'])
```

然后绘制结果。

```r
ggplot(
    data = gc, 
    aes(
        x = GC, 
        y = GM12878_hg38_CTCF_r1.chr21.bam
    )) +
  geom_point(size=2, alpha=.3) +
  theme_bw() +
  theme(
    axis.text  = element_text(size=10, face='bold'),
    axis.title = element_text(size=14,face="bold"),
    plot.title = element_text(hjust = 0.5)) +
  xlab('GC content in one kilobase windows') +
  ylab('log10( cpm + 1 )') +
  ggtitle('CTCF Replicate 1')
```

#figure(image("../figures/gc-plot-1.png", width: 50.0%),
  caption: [     ChIP-seq 实验中的 GC 含量丰度。   ]
)
<fig-gc-plot>

#ref(<fig-gc-plot>) 可视化了 CPM 与 GC 含量的关系，并为我们提供了两条重要信息。首先，它显示了 GC 含量极高或极低的区域是否被特异性扩增。如果是，这将强烈提示 PCR 或片段大小筛选步骤未能成功执行。第二条信息来自对多个实验对应图形的比较。如果不同的 ChIP 样本对不同 ChIP 区域的富集差异很大，则说明部分样本受到了未知批次效应的影响。在下游分析中需要将这些效应考虑在内。

首先，我们将使用 `tidyr` 包中的 `pivot_longer()` 函数对 `data.frame` 的列进行重排}。

```r
# load the tidyr package
library(tidyr)

# pivot_longer converts a fat data.frame into a tall data.frame, 
# which is the format used by the ggplot package
gcd = pivot_longer(
    data      = gc, 
    cols      = -GC,
    names_to  = 'experiment',
    values_to = 'cpm'
)

# we select the ChIP files corresponding to the ctcf experiment
gcd = subset(gcd, grepl('CTCF', experiment))

# remove the chr21 suffix
gcd$experiment = sub('chr21.','',gcd$experiment)     
```

现在我们可以使用散点图来可视化这种关系。#ref(<fig-gc-tidy-plot>) 比较了第一个与第二个 CTCF 重复样本之间 GC 含量对 CPM 的依赖关系。在本例中，两个重复看起来相似。

```r
ggplot(data = gcd, aes(GC, log10(cpm+1))) +
  geom_point(size=2, alpha=.05) +
  theme_bw() +
  facet_wrap(~experiment, nrow=1)+
  theme(
    axis.text = element_text(size=10, face='bold'),
    axis.title = element_text(size=14,face="bold"),
    plot.title = element_text(hjust = 0.5)) +
  xlab('GC content in one kilobase windows') +
  ylab('log10( cpm + 1 )') +
  ggtitle('CTCF Replicates 1 and 2')
```

#figure(image("../figures/gc-tidy-plot-1.png", width: 50.0%),
  caption: [     两个 CTCF 生物学重复之间 GC 含量与信号丰度的比较   ]
)
<fig-gc-tidy-plot>

=== 测序读段的基因组分布
<sequence-read-genomic-distribution>
查看 ChIP 质量控制的第四种方法，是将读段在不同功能基因组区域中的分布可视化。如果 ChIP 样本的读段分布与 Input 样本相同，则意味着缺乏特异性富集。此外，如果我们事先知道目标蛋白应该位于何处，就可以利用可视化来判断基因组分布与先验预期的吻合程度。例如，组蛋白 H3 第 36 位赖氨酸的三甲基化——#strong[H3K36me3]——与延伸中的聚合酶和高效转录相关。如果我们使用抗 #strong[H3K36me3] 抗体成功完成了一次 ChIP 实验，那么我们预计大部分读段会落在基因体（内含子和外显子）内。

==== 基因组特征的分层注释
<hierarchical-annotation-of-genomic-features>
相互重叠的基因组特征（一个基因的转录起始位点可能位于另一个基因的内含子中）会给读段注释带来歧义。如果一个读段与不止一个功能类别重叠，我们就无法确定应将它归入哪一类。为了解决多重归属问题，我们需要构建一套注释规则。一种启发式解决方案是将基因组注释组织成一个体现优先级的层次结构。然后，对每个读段，我们查看它与哪些功能类别重叠；如果它同时落在多个类别中，就将其归入层次结构中位于最上层的类别。举例来说，假设我们有 4 个基因组类别：1）TSS（转录起始位点）、2）外显子、3）内含子和 4）基因间区，并按如下层次排序：#strong[TSS -\> exon -\> intron -\> intergenic]。这意味着如果一个读段同时与 TSS 和内含子重叠，它将被注释为 TSS。这种方法如 #ref(<fig-Figure-Hierarchical-Annotation>) 所示。

#figure(image("../figures/Hierarchical_Annotation.png", width: 50.0%),
  caption: [     分层注释的原理。目标区域被注释为其所重叠的类别中优先级最高的那一类。在本例中，我们的区域与一个 TSS、一个外显子以及一个基因间区重叠。由于 TSS 优先级最高，因此该区域被注释为 TSS。   ]
)
<fig-Figure-Hierarchical-Annotation>

现在我们将构建功能基因组区域集合，并对读段进行注释。

==== 查找注释
<finding-annotations>
基因组注释有多种来源。#strong[UCSC]、#strong[Genbank] 和 #strong[Ensembl] 数据库都是稳定的资源，可以方便地从中获取注释。

`AnnotationHub`} 是一个基于 Bioconductor 的在线资源，包含来自各种来源的大量实验数据。我们将使用 `AnnotationHub` 下载 #strong[hg38] 基因组对应的基因位置。该 hub 的访问方式如下：

```r
# load the AnnotationHub package
library(AnnotationHub)

# connect to the hub object
hub = AnnotationHub()
```

`hub` 变量包含了访问在线数据库的编程接口。我们可以使用 `query()` 函数查找“ENSEMBL”基因注释的 ID。

```r
# query the hub for the human annotation
AnnotationHub::query(
    x       = hub, 
    pattern = c('ENSEMBL','Homo','GRCh38','chr','gtf')
)
```

```
## AnnotationHub with 32 records
## # snapshotDate(): 2020-04-27
## # $dataprovider: Ensembl
## # $species: Homo sapiens
## # $rdataclass: GRanges
## # additional mcols(): taxonomyid, genome, description,
## #   coordinate_1_based, maintainer, rdatadateadded, preparerclass, tags,
## #   rdatapath, sourceurl, sourcetype 
## # retrieve records with, e.g., 'object[["AH50842"]]' 
## 
##             title                                           
##   AH50842 | Homo_sapiens.GRCh38.84.chr.gtf                  
##   AH50843 | Homo_sapiens.GRCh38.84.chr_patch_hapl_scaff.gtf 
##   AH51012 | Homo_sapiens.GRCh38.85.chr.gtf                  
##   AH51013 | Homo_sapiens.GRCh38.85.chr_patch_hapl_scaff.gtf 
##   AH51953 | Homo_sapiens.GRCh38.86.chr.gtf                  
##   ...       ...                                             
##   AH75392 | Homo_sapiens.GRCh38.98.chr_patch_hapl_scaff.gtf 
##   AH79159 | Homo_sapiens.GRCh38.99.chr.gtf                  
##   AH79160 | Homo_sapiens.GRCh38.99.chr_patch_hapl_scaff.gtf 
##   AH80075 | Homo_sapiens.GRCh38.100.chr.gtf                 
##   AH80076 | Homo_sapiens.GRCh38.100.chr_patch_hapl_scaff.gtf
```

我们感兴趣的是 #strong[GRCh38.92] 版本，其编号为 #strong[AH61126]。要从 hub 下载数据，我们对 hub API 使用 `[[` 操作符。我们将以 #strong[GTF] 格式把注释下载到一个 `GRanges` 对象中。

```r
# retrieve the human gene annotation
gtf = hub[['AH61126']]
```

```
## GRanges object with 6 ranges and 3 metadata columns:
##       seqnames      ranges strand |   source       type     score
##          <Rle>   <IRanges>  <Rle> | <factor>   <factor> <numeric>
##   [1]        1 11869-14409      + |   havana gene              NA
##   [2]        1 11869-14409      + |   havana transcript        NA
##   [3]        1 11869-12227      + |   havana exon              NA
##   [4]        1 12613-12721      + |   havana exon              NA
##   [5]        1 13221-14409      + |   havana exon              NA
##   [6]        1 12010-13670      + |   havana transcript        NA
##   -------
##   seqinfo: 25 sequences (1 circular) from GRCh38 genome
```

默认情况下，ENSEMBL 项目使用数字标识符（即 1、2、3 … X）为染色体命名，不带 #strong[chr] 前缀。因此我们需要为染色体名称（seqlevels）添加该前缀。`pruning.mode = 'coarse'` 表示将替换 gtf 对象中的染色体名称。

```r
# extract ensemel chromosome names
ensembl_seqlevels = seqlevels(gtf)

# paste the chr prefix to the chromosome names
ucsc_seqlevels    = paste0('chr', ensembl_seqlevels)

# replace ensembl with ucsc chromosome names
seqlevels(gtf, pruning.mode='coarse') = ucsc_seqlevels
```

最后，我们只保留对应于 21 号染色体的区域。

```r
# keep only chromosome 21
gtf = gtf[seqnames(gtf) == 'chr21']
```

==== 构建基因组注释
<constructing-genomic-annotation>
下载注释之后，我们就可以定义功能层次结构。我们将使用前文提到的排序：#strong[TSS -\> exon -\> intron -\> intergenic]，其中 #strong[TSS] 优先级最高，基因间区优先级最低。

```r
# construct a GRangesList with human annotation
annotation_list = GRangesList(
    
    # promoters function extends the gtf around the TSS 
    # by an upstream and downstream amounts
    tss    = promoters(
        x = subset(gtf, type=='gene'), 
        upstream   = 1000, 
        downstream = 1000),
    exon   = subset(gtf, type=='exon'),
    intron = subset(gtf, type=='gene')
)
```

==== 注释读段
<annotating-reads>
为了注释读段，我们将定义一个函数，它以一个 #strong[.bam] 文件和一个注释列表作为输入，并返回每个基因组类别中读段的频数。然后我们将遍历所有 #strong[.bam] 文件，对每个实验进行注释。

`annotateReads()` 函数的工作方式如下：

+ 加载 #strong[.bam] 文件。
+ 找出读段与注释类别之间的重叠。
+ 根据层级结构整理已注释的读段，并去除重复的注释分配。
+ 统计每个类别中的读段数目。

这里需要理解的关键步骤是使用 `arrange()` 和 `filter()` 函数，使每条读段只保留一个注释类别。

```r
annotateReads = function(bam_file, annotation_list){
    
    library(dplyr)
    message(basename(bam_file))
    
    # load the reads into R
    bam    = readGAlignments(bam_file)
    
    # find overlaps between reads and annotation
    result = as.data.frame(
        findOverlaps(bam, annotation_list)
    ) 
    
    # appends to the annotation index the corresponding
    # annotation name
    annotation_name   = names(annotation_list)[result$subjectHits]
    result$annotation = annotation_name
    
    # order the overlaps based on the hierarchy
    result = result[order(result$subjectHits),]
        
    # select only one category per read
    result = subset(result, !duplicated(queryHits))
        
    # count the number of reads in each category
    # group the result data frame by the corresponding category
    result = group_by(.data=result, annotation)
    
    # count the number of reads in each category
    result = summarise(.data = result, counts = length(annotation))
    
    # classify all reads which are outside of 
    # the annotation as intergenic
    result = rbind(
        result, 
        data.frame(
                annotation = 'intergenic',
                counts     = length(bam) - sum(result$counts)
            )
        )
    
    # calculate the frequency
    result$frequency  = with(result, round(counts/sum(counts),2))

    # append the experiment name
    result$experiment = basename(bam_file)
        
    return(result)
}
```

我们对所有文件执行该注释函数。

```r
# list all bam files in the folder
bam_files   = list.files(data_path, full.names=TRUE, pattern='bam$')

# calculate the read distribution for every file
annot_reads_list = lapply(bam_files, function(x){
    annotateReads(
        bam_file        = x, 
        annotation_list = annotation_list
    )
})
```

首先，我们把结果合并到一个数据框中，并重新格式化实验名称。

```r
# collapse the per-file read distributions into one data.frame
annot_reads_df = dplyr::bind_rows(annot_reads_list)

# format the experiment names
experiment_name = annot_reads_df$experiment
experiment_name = sub('.chr21.bam','', experiment_name)
experiment_name = sub('GM12878_hg38_','',experiment_name)
annot_reads_df$experiment = experiment_name
```

然后绘制结果图。

```r
ggplot(data = annot_reads_df, 
       aes(
           x    = experiment, 
           y    = frequency, 
           fill = annotation
        )) +
    geom_bar(stat='identity') +
    theme_bw() +
    scale_fill_brewer(palette='Set2') +
    theme(
        axis.text = element_text(size=10, face='bold'),
        axis.title = element_text(size=14,face="bold"),
        plot.title = element_text(hjust = 0.5),
        axis.text.x = element_text(angle = 90, hjust = 1)) +
    xlab('Sample') +
    ylab('Percentage of reads') +
    ggtitle('Percentage of reads in annotation')
```

#figure(image("../figures/read-annotation-plot-1.png", width: 50.0%),
  caption: [     读段在基因组功能注释类别中的分布。   ]
)
<fig-read-annotation-plot>

#ref(<fig-read-annotation-plot>) 显示 #strong[H3K36me3] 在外显子和内含子上、#strong[H3K4me3] 在 #strong[TSS] 上略有增加。有趣的是，#strong[ZNF143] 转录因子的两个重复样本在 TSS 附近的读段丰度都有所增加。

== 峰识别（peak calling）
<peak-calling>
在确认数据质量足够好之后，我们就可以进行下游分析了。ChIP-seq 分析的首要步骤之一就是峰识别（peak calling）。峰识别是一种统计过程，它利用 ChIP 样本和 Input 样本的覆盖度特性来寻找因蛋白质结合而富集的区域。该过程需要已比对的读段作为输入，并输出一组代表推定结合位置的区域。每个区域通常都带有一个显著性分数，作为富集程度的指标。

在峰识别中，我们将使用 `normR`} Bioconductor 包。`normR` 使用二项混合模型，并同时执行归一化和峰查找。由于该模型的特性，它相当灵活，可用于不同类型的 ChIP 实验。

`normR` 的一个局限是，对于同一生物学样本，它本身并不支持多个生物学重复。因此，峰识别过程需要对每个重复单独进行，然后在后处理中合并各重复的 peak。

=== ChIP-seq 实验的类型
<types-of-chip-seq-experiments>
根据被 ChIP 的蛋白质的结合特性，ChIP-seq 信号谱可以分为三类：

+ #strong[尖锐型]（点状信号）：定位于特定短基因组区域（最多几百个碱基对）的信号谱。它通常来自转录因子，或高度定位的翻译后组蛋白修饰（例如位于基因启动子上的 H3K4me3）。

+ #strong[宽型]（宽域信号）：信号覆盖跨越数千碱基对的宽基因组结构域。通常由弥散分布的组蛋白修饰产生（例如位于基因体上的 H3K36me3，或由 Polycomb 复合体在大基因组区域沉积的 H3K23me3）。

+ #strong[混合型]：信号由尖锐区域和宽域区域混合而成。它由具有动态行为的蛋白质产生，最常见的是 RNA 聚合酶 2 的 ChIP 实验。

不同类型的 ChIP 实验通常需要专门的分析工具。一些 peak caller 专门用于检测窄峰（narrow peaks）\(Zhang et al. 2008; Xu et al. 2010; Shao et al. 2012)，另一些则用于检测弥散的宽区域（broad regions）中的富集 \(Zang et al. 2009; Micsinai et al. 2012; Beck et al. 2012; Song and Smith 2011; Xing et al. 2012)，或混合信号（如 Polymerase 2）\(Han et al. 2012)。不过，峰识别方法的新进展（例如 `normR`）已经能够兼容多种类型的 ChIP 实验 \(Rashid et al. 2011)。算法的选择在很大程度上取决于所需结果的类型，以及实验设计与执行的特殊性 \(Laajala et al. 2009; Wilbanks and Facciotti 2010)。

如果你不确定 ChIP-seq 实验会产生什么样的信号分布，最好的办法就是对数据进行可视化。下面我们将使用 #strong[H3K4me3]（Sharp）、#strong[H3K36me3]（Broad）和 #strong[POL2]（Mixed）ChIP 实验的数据来展示信号分布的差异。我们将使用 bigWig 文件来可视化 21 号染色体上一个高表达人类基因周围的信号分布。这可以让我们了解不同类型 ChIP 实验的信号分布有何不同。首先选出我们感兴趣的文件：

```r
# set names for chip-seq bigWig files
chip_files = list(
    H3K4me3  = 'GM12878_hg38_H3K4me3.chr21.bw',

    H3K36me3 = 'GM12878_hg38_H3K36me3.chr21.bw',

    POL2     = 'GM12878_hg38_POLR2A.chr21.bw'
)
# get full paths to the files
chip_files = lapply(chip_files, function(x){
    file.path(data_path, x)
})
```

接下来，我们将覆盖度分布导入 #strong[R]：

```r
# load rtracklayer
library(rtracklayer)

# import the ChIP bigWig files
chip_profiles = lapply(chip_files, rtracklayer::import.bw)
```

我们获取人类 21 号染色体的参考注释。

```r
library(AnnotationHub)
hub = AnnotationHub()
gtf = hub[['AH61126']]

# select only chromosome 21
seqlevels(gtf, pruning.mode='coarse') = '21'

# extract chromosome names
ensembl_seqlevels = seqlevels(gtf)

# paste the chr prefix to the chromosome names
ucsc_seqlevels    = paste0('chr', ensembl_seqlevels)

# replace ensembl with ucsc chromosome names
seqlevels(gtf, pruning.mode='coarse') = ucsc_seqlevels
```

为了让 `Gviz` 能够使用基因组注释，我们需要用下面的函数把 `GRanges` 对象转换成一个转录本数据库（transcript database）：

```r
# load the GenomicFeatures object
library(GenomicFeatures)

# convert the gtf annotation into a data.base
txdb         = makeTxDbFromGRanges(gtf)
```

然后将转录本数据库转换为一个 `Gviz` track。

```r
# define the gene track object
gene_track  = GeneRegionTrack(txdb, chr='chr21', genome='hg38')
```

下载好注释、并把信号分布导入 #strong[R] 之后，我们就可以对数据进行可视化了。我们将再次使用 `Gviz` 包。首先定义坐标系：一条 ideogram track 用于显示当前观察点在染色体上的位置，一条基因组坐标轴 track 用于显示精确坐标。

```r
# load Gviz package
library(Gviz)
# fetches the chromosome length information
hg_chrs = getChromInfoFromUCSC('hg38')
hg_chrs = subset(hg_chrs, (grepl('chr21$',chrom)))

# convert data.frame to named vector
seqlengths = with(hg_chrs, setNames(size, chrom))

# constructs the ideogram track
chr_track   = IdeogramTrack(
    chromosome = 'chr21', 
    genome     = 'hg38'
)

# constructs the coordinate system
axis = GenomeAxisTrack(
    range = GRanges('chr21', IRanges(1, width=seqlengths))
)
```

我们使用一个循环把信号分布转换为 `DataTrack` 对象。

```r
# use a lapply on the imported bw files to create the track objects
# we loop over experiment names, and select the corresponding object
# within the function
data_tracks = lapply(names(chip_profiles), function(exp_name){
    
    # chip_profiles[[exp_name]] - selects the 
    # proper experiment using the exp_name
    DataTrack(
        range = chip_profiles[[exp_name]],   
        name  = exp_name,  
        
        # type of the track
        type  = 'h', 
        
        # line width parameter
        lwd   = 5
    )
})
```

现在终于可以创建基因组截图了。我们将聚焦于 URB1 基因周围的一个扩展区域。

```r
# select the start coordinate for the URB1 gene
start = min(start(subset(gtf, gene_name == 'URB1')))

# select the end coordinate for the URB1 gene
end   = max(end(subset(gtf, gene_name == 'URB1')))

# plot the signal profiles around the URB1 gene
plotTracks(
    trackList = c(chr_track, axis, gene_track, data_tracks),
    
    # relative track sizes
    sizes     = c(1,1,1,1,1,1), 
    
    # background color
    background.title     = "black",
    
    # controls visualization of gene sets
    collapseTranscripts  = "longest", 
    transcriptAnnotation = "symbol",
    
    # coordinates to visualize 
    from = start - 5000,
    to   = end   + 5000
)
```

#figure(image("../figures/chip-type-plot-gviz-1.png", width: 50.0%),
  caption: [     URB1 基因周围的 ChIP-seq 信号。   ]
)
<fig-chip-type-plot-gviz>

#ref(<fig-chip-type-plot-gviz>) 展示了 URB1 基因周围的信号分布。H3K4me3 的信号分布在转录起始位点（TSS）上有一个强的窄峰；H3K36me3 在基因体上表现出强富集；而 POL2 ChIP 则呈现混合分布，在 TSS 处有一个强峰，同时在基因体上也有富集。

=== 峰识别：窄峰（Sharp peaks）
<peak-calling-sharp-peaks>
下面我们将使用 `normR` 包 \(Helmuth et al. 2016) 对窄峰和宽峰实验进行峰识别。

选择输入文件。由于 `normR` 不支持使用生物学重复，我们将在其中一个 CTCF 样本上演示峰识别。

```r
# full path to the ChIP data file
chip_file    = file.path(data_path, 'GM12878_hg38_CTCF_r1.chr21.bam')

# full path to the Control data file
control_file = file.path(data_path, 'GM12878_hg38_Input_r5.chr21.bam')
```

为了了解富集的动态范围，我们将绘制一张散点图，展示 CTCF 与 Input 中信号的强度。

我们先统计 1 kb 窗口内的读段数，并将其归一化为每百万测序读段的计数（counts per million）。

```r
# as previously done, we calculate the cpm for each experiment
library(GenomicRanges)
library(GenomicAlignments)

# select the chromosome
hg_chrs = getChromInfoFromUCSC('hg38') 
hg_chrs = subset(hg_chrs, grepl('chr21$',chrom))

seqlengths = with(hg_chrs, setNames(size, chrom))

# define the windows
tilling_window = unlist(tileGenome(seqlengths, tilewidth=1000))

# count the reads
counts         = summarizeOverlaps(
    features = tilling_window, 
    reads    = c(chip_file, control_file)
)

# normalize read counts
counts         = assays(counts)[[1]]
cpm = t(t(counts)*(1000000/colSums(counts)))
```

现在我们可以绘制 ChIP 与 Input 信号的对比图：

```r
library(ggplot2)
# convert the matrix into a data.frame for ggplot
cpm = data.frame(cpm)
ggplot(
    data = cpm, 
    aes(
        x = GM12878_hg38_Input_r5.chr21.bam, 
        y = GM12878_hg38_CTCF_r1.chr21.bam)
    ) +
    geom_point() +
    geom_abline(slope = 1) +
    theme_bw() +
    theme_bw() +
    scale_fill_brewer(palette='Set2') +
    theme(
        axis.text   = element_text(size=10, face='bold'),
        axis.title  = element_text(size=14,face="bold"),
        plot.title  = element_text(hjust = 0.5),
        axis.text.x = element_text(angle = 90, hjust = 1)) +
    xlab('Input CPM') +
    ylab('CTCF CPM') +
    ggtitle('ChIP versus Input')
```

#figure(image("../figures/peak-calling-sharp-plot-1.png", width: 50.0%),
  caption: [     ChIP 与 Input 实验 CPM 值的比较。好的 ChIP 实验应当始终显示出富集。   ]
)
<fig-peak-calling-sharp-plot>

对角线以上的区域（在 #ref(<fig-peak-calling-sharp-plot>) 中）在 ChIP 样本中富集程度更高，而对角线以下的区域在 Input 样本中富集程度更高。

现在我们来进行 peak calling。`normR` 的用法看似简单：我们只需向 `enrichR()` 函数提供 ChIP 和 Control 读段文件的位置以及基因组版本。该函数会自动创建平铺窗口（默认 250 bp），统计每个窗口中的读段数目，并拟合一个二项分布的混合模型。

```r
library(normr)
# peak calling using chip and control
ctcf_fit = enrichR(
    
            # ChIP file
            treatment = chip_file,
            
            # control file
            control   = control_file,
            
            # genome version
            genome    = "hg38",
            
            # print intermediary steps during the analysis
            verbose   = FALSE)
```

利用 summary 函数，我们可以查看结果：

```r
summary(ctcf_fit)
```

```
## NormRFit-class object
## 
## Type:                  'enrichR'
## Number of Regions:     12353090
## Number of Components:  2
## Theta* (naive bg):     0.137
## Background component B: 1
## 
## +++ Results of fit +++ 
## Mixture Proportions:
## Background       Class 1    
##     97.72%         2.28%    
## Theta:
## Background       Class 1    
##      0.103         0.695    
## 
## Bayesian Information Criterion:  539882
## 
## +++ Results of binomial test +++ 
## T-Filter threshold: 4
## Number of Regions filtered out: 12267164
## Significantly different from background B based on q-values:
## TOTAL:
##            ***        **         *         .                n.s.
## Bins         0       627       120       195        87     84897
## %        0.000     0.711     0.847     1.068     1.166    96.209
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 '  ' 1 'n.s.'
```

summary 函数显示，21 号染色体上的大多数区域都对应于背景：$97.72$。总共有 $1029 = \( 627 + 120 + 195 + 87 \)$ 个显著富集的区域。

接下来我们将这些区域提取为一个 `GRanges` 对象。`getRanges()` 函数可以从模型中提取区域。利用 `getQvalue()` 和 `getEnrichment()` 函数，我们为这些区域赋予统计显著性以及计算得到的富集值。为了只保留高度显著的区域，我们仅保留错误发现率（q 值）低于 $0.01$ 的区间。

```r
# extracts the ranges
ctcf_peaks = getRanges(ctcf_fit)
    
# annotates the ranges with the supporting p value
ctcf_peaks$qvalue     = getQvalues(ctcf_fit)
    
# annotates the ranges with the calculated enrichment
ctcf_peaks$enrichment = getEnrichment(ctcf_fit)
    
# selects the ranges which correspond to the enriched class
ctcf_peaks = subset(ctcf_peaks, !is.na(component))
    
# filter by a stringent q value threshold
ctcf_peaks = subset(ctcf_peaks, qvalue < 0.01)
    
# order the peaks based on the q value
ctcf_peaks = ctcf_peaks[order(ctcf_peaks$qvalue)]
```

```
## GRanges object with 724 ranges and 3 metadata columns:
##         seqnames            ranges strand | component       qvalue enrichment
##            <Rle>         <IRanges>  <Rle> | <integer>    <numeric>  <numeric>
##     [1]    chr21 43939251-43939500      * |         1 4.69881e-140    1.37891
##     [2]    chr21 43646751-43647000      * |         1 2.52006e-137    1.42361
##     [3]    chr21 43810751-43811000      * |         1 1.86404e-121    1.30519
##     [4]    chr21 43939001-43939250      * |         1 2.10822e-121    1.19820
##     [5]    chr21 37712251-37712500      * |         1 6.35711e-118    1.70989
##     ...      ...               ...    ... .       ...          ...        ...
##   [720]    chr21 38172001-38172250      * |         1   0.00867374   0.951189
##   [721]    chr21 38806001-38806250      * |         1   0.00867374   0.951189
##   [722]    chr21 42009501-42009750      * |         1   0.00867374   0.656253
##   [723]    chr21 46153001-46153250      * |         1   0.00867374   0.951189
##   [724]    chr21 46294751-46295000      * |         1   0.00867374   0.722822
##   -------
##   seqinfo: 24 sequences from an unspecified genome
```

经过严格的 q 值过滤后，我们剩下 $724$ 个 peak。为了便于后续分析，我们将序列层级限制为 21 号染色体。

```r
seqlevels(ctcf_peaks, pruning.mode='coarse') = 'chr21'
```

让我们把这些 peak 导出为一个 .txt 文件，以便在后续分析中使用。

```r
# write the peaks loacations into a txt table
write.table(ctcf_peaks, file.path(data_path, 'CTCF_peaks.txt'), 
            row.names=F, col.names=T, quote=F, sep='\t')
```

现在我们可以重新绘制 CTCF 与 Input 的对比图，并标注显著标记的 peak。利用重叠计数，我们标记出哪些 1-kb 区域包含显著的 peak。

```r
# find enriched tilling windows
enriched_regions = countOverlaps(tilling_window, ctcf_peaks) > 0
```

```r
library(ggplot2)
cpm$enriched_regions = enriched_regions 

ggplot(
    data = cpm, 
    aes(
        x = GM12878_hg38_Input_r5.chr21.bam, 
        y = GM12878_hg38_CTCF_r1.chr21.bam, 
        color = enriched_regions
    )) +
  geom_point() +
  geom_abline(slope = 1) +
  theme_bw() +
  scale_fill_brewer(palette='Set2') +
  theme(
    axis.text   = element_text(size=10, face='bold'),
    axis.title  = element_text(size=14,face="bold"),
    plot.title  = element_text(hjust = 0.5),
    axis.text.x = element_text(angle = 90, hjust = 1)) +
  xlab('Input CPM') +
  ylab('CTCF CPM') +
  ggtitle('ChIP versus Input') +
  scale_color_manual(values=c('gray','red'))
```

#figure(image("../figures/peak-calling-sharp-peak-calling-plot-1.png", width: 50.0%),
  caption: [     ChIP 与 input 样本之间信号的比较。红色标注的点对应于识别出的 peak。   ]
)
<fig-peak-calling-sharp-peak-calling-plot>

#ref(<fig-peak-calling-sharp-peak-calling-plot>) 显示 `normR` 将对角线以上的所有区域都判定为统计显著。然而，它也把相当数量的对角线以下区域标记为显著。由于其统计模型十分精细，`normR` 具有更高的灵敏度，这些 peak 可能确实是富集区域，因此值得探究这些区域的性质。这留作读者的练习。

现在我们可以创建 peak 区域附近的基因组浏览器截图。这将向我们展示是哪些信号特征促成了 peak calling。我们预期在 ChIP 样本中看到强而呈钟形的富集信号，而在 Input 样本中看到均匀的噪声。

现在让我们对富集程度最高的 peak 周围的信号进行可视化。下面的函数以一个 #strong[.bam] 文件作为输入，并将该 bam 文件载入 R。它将读段延伸至 200 bp 的长度，并创建覆盖度向量。

```r
# calculate the coverage for one bam file
calculateCoverage = function(
  bam_file,
  extend = 200
){
  
  # load reads into R
  reads = readGAlignments(bam_file)
  
  # convert reads into a GRanges object
  reads = granges(reads)
  
  # resize the reads to 200bp
  reads = resize(reads, width=extend, fix='start')
  
  # get the coverage vector
  cov   = coverage(reads)
  
  # normalize the coverage vector to the sequencing depth
  cov = round(cov * (1000000/length(reads)),2)
  
  # convert the coverage go a GRanges object
  cov   = as(cov, 'GRanges')
  
  # keep only chromosome 21
  seqlevels(cov, pruning.mode='coarse') = 'chr21'
  return(cov)
}
```

让我们将该函数应用于 ChIP 和 input 样本。

```r
# calculate coverage for the ChIP file
ctcf_cov = calculateCoverage(chip_file)

# calculate coverage for the control file
cont_cov = calculateCoverage(control_file)
```

利用 `Gviz`，我们将构建分层轨道。首先，我们布置基因组坐标：

```r
# load Gviz and get the chromosome coordinates
library(Gviz)
chr_track  = IdeogramTrack('chr21', 'hg38')
axis       = GenomeAxisTrack(
    range = GRanges('chr21', IRanges(1, width=seqlengths))
)
```

然后是 peak 的位置：

```r
# peaks track
peaks_track = AnnotationTrack(ctcf_peaks, name = "CTCF Peaks")
```

最后是信号文件：

```r
chip_track  = DataTrack(
    range = ctcf_cov,   
    name  = "CTCF",  
    type  = 'h', 
    lwd   = 3
)

cont_track  = DataTrack(
    range = cont_cov,   
    name  = "Input", 
    type  = 'h', 
    lwd=3
)
```

```r
plotTracks(
    trackList = list(chr_track, axis, peaks_track, chip_track, cont_track), 
    sizes     = c(.2,.5,.5,1,1), 
    background.title = "black",
    from = start(ctcf_peaks)[1] - 1000,
    to   = end(ctcf_peaks)[1]   + 1000
)
```

#figure(image("../figures/peak-calling-signal-profile-plot-1.png", width: 50.0%),
  caption: [     peak 中心附近的 ChIP 与 Input 信号谱。   ]
)
<fig-peak-calling-signal-profile-plot>

在 #ref(<fig-peak-calling-signal-profile-plot>) 中，ChIP 样本的表现符合预期。虽然 Input 样本也显示出富集，但重要的是要比较两个样本的坐标尺度。归一化后的 ChIP 信号最高可达 $2500$，而 input 样本中的最大值仅为 $60$。

=== 峰识别：宽区域
<peak-calling-broad-regions>
现在我们将使用 `normR` 对 H3K36me3 组蛋白修饰进行峰识别，该修饰与表达基因的基因体（gene body）相关联。我们定义 ChIP 和 Input 文件：

```r
# fetch the ChIP-file for H3K36me3
chip_file    = file.path(data_path, 'GM12878_hg38_H3K36me3.chr21.bam')

# fetch the corresponding input file
control_file = file.path(data_path, 'GM12878_hg38_Input_r5.chr21.bam')
```

由于 H3K36 区域跨越较宽的结构域，因此有必要增大用于计数的平铺（tilling）窗口大小。我们将使用 `countConfiguration()` 函数把平铺窗口大小设为 5000 个碱基对。

```r
library(normr)
# define the window width for the counting
countConfiguration = countConfigSingleEnd(binsize = 5000)
```

```r
# find broad peaks using enrichR
h3k36_fit = enrichR(
            
            # ChIP file
            treatment   = chip_file,
            
            # control file
            control     = control_file,
            
            # genome version
            genome      = "hg38",
            verbose     = FALSE,
            
            # window size for counting
            countConfig = countConfiguration)
```

```r
summary(h3k36_fit)
```

```
## NormRFit-class object
## 
## Type:                  'enrichR'
## Number of Regions:     617665
## Number of Components:  2
## Theta* (naive bg):     0.197
## Background component B: 1
## 
## +++ Results of fit +++ 
## Mixture Proportions:
## Background       Class 1    
##      85.4%         14.6%    
## Theta:
## Background       Class 1    
##      0.138         0.442    
## 
## Bayesian Information Criterion:  741525
## 
## +++ Results of binomial test +++ 
## T-Filter threshold: 5
## Number of Regions filtered out: 610736
## Significantly different from background B based on q-values:
## TOTAL:
##           ***       **        *        .              n.s.
## Bins        0     1005      314      381      237     4992
## %        0.00     9.18    12.04    15.52    17.68    45.58
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 '  ' 1 'n.s.'
```

summary 函数显示我们共得到 1937 个富集区域。我们将提取这些富集区域，并按照之前处理 CTCF 时的相同方式进行可视化。

```r
# get the locations of broad peaks
h3k36_peaks            = getRanges(h3k36_fit)

# extract the qvalue and enrichment
h3k36_peaks$qvalue     = getQvalues(h3k36_fit)
h3k36_peaks$enrichment = getEnrichment(h3k36_fit)

# select proper peaks
h3k36_peaks = subset(h3k36_peaks, !is.na(component))
h3k36_peaks = subset(h3k36_peaks, qvalue < 0.01)
h3k36_peaks = h3k36_peaks[order(h3k36_peaks$qvalue)]

# collapse nearby enriched regions
h3k36_peaks = reduce(h3k36_peaks)
```

```r
# construct the data tracks for the H3K36me3 and Input files
h3k36_cov = calculateCoverage(chip_file)
data_tracks = list(
    h3k36 = DataTrack(h3k36_cov,  name = 'h3k36_cov',  type='h', lwd=3),
    input = DataTrack(cont_cov,   name = 'Input',      type='h', lwd=3)
)
```

```r
# define the window for the visualization
start = min(start(h3k36_peaks[2])) - 25000
end   = max(end(h3k36_peaks[2])) + 25000

# create the peak track
peak_track = AnnotationTrack(reduce(h3k36_peaks), name='H3K36me3')

# plots the enriched region
plotTracks(
    trackList = c(chr_track, axis, gene_track, peak_track, data_tracks),
    sizes     = c(.5,.5,.5,.1,1,1), 
    background.title     = "black",
    collapseTranscripts  = "longest", 
    transcriptAnnotation = "symbol",
    from = start,
    to   = end
)
```

#figure(image("../figures/peak-calling-broad-gviz-1.png", width: 50.0%),
  caption: [     在一个识别出的宽峰上对 H3K36me3 ChIP 信号进行可视化。   ]
)
<fig-peak-calling-broad-gviz>

#ref(<fig-peak-calling-broad-gviz>) 显示了一个高度富集的 H3K36me3 区域覆盖了基因体，这与预期相符。

=== 峰的质量控制
<peak-quality-control>
峰识别并不是一个有严格数学定义的过程；我们无法明确地定义什么才是“峰”。因此，所有的峰识别流程都依赖于启发式方法，以及在特定应用场景中被证明行之有效的统计模型。在进行峰识别之后，始终有必要检验所定义的 peak 是否确实位于富集区域之中，此外，还应利用先验知识来确认这些峰是否与已知的生物学事实相符。

如果 input 样本的测序深度不足，peak calling 可能会错误地识别出富集区域。由于 input 样本实际上相当于 #strong[事实上的]全基因组测序，而 ChIP 实验只富集基因组的一个子集，因此基因组中许多区域在 input 样本中覆盖度不足的情况经常发生。input 样本信号分布的这种变异，可能导致某个区域在 ChIP 样本中被判定为富集的 peak，而实际上它只是由于采样不足而在 input 中表现为低信号。例如，上一章展示基因体上 H3K36me3 富集区域的图中，同一区域在 input 样本中出现了大范围的信号缺失。这种信号缺失应当引起注意，并值得进一步调查。

富集质量可以通过计算 ChIP 和 input 样本中位于 peak 内的读段百分比来检验。ChIP 样本中位于 peak 内的读段比例应当较高，而对于 input 样本，该比例应当与 peak 覆盖基因组的比例相当。

对于转录因子 ChIP 实验，一个重要的质控是判断 peak 区域内是否包含已知能被相应转录因子结合的序列，即是否含有已知的转录因子结合基序。转录因子结合基序是对 DNA 序列结合倾向进行建模的序列模型。这类序列模型可以从公共数据库下载，并与我们的 peak 进行比较，以检验在 peak 附近是否存在位置上的富集。

接下来我们将计算 H3K36me3 实验中位于 peak 内的读段百分比。随后，我们将下载已知的 CTCF 序列模型，并将其与我们的 peak 区域进行比较。

==== 位于 peak 内的读段百分比
<percentage-of-reads-in-peaks>
为了计算位于 peak 内的读段，我们首先从拟合得到的 `normR` 对象中提取每个 tilling 窗口内的读段数。这一步使用 `getCounts()` 函数完成。然后，我们将利用 q 值来定义哪些 tilling 窗口对应于 peak，并统计 peak 内部和外部的读段数量。

```r
# extract, per tilling window, counts from the fit object
h3k36_counts = data.frame(getCounts(h3k36_fit))
    
# change the column names of the data.frame
colnames(h3k36_counts) = c('Input','H3K36me3')
    
# extract the q-value corresponding to each bin
h3k36_counts$qvalue = getQvalues(h3k36_fit)
    
# define which regions are peaks using a q value cutoff
h3k36_counts$enriched[is.na(h3k36_counts$qvalue)]  = 'Not Peak'
h3k36_counts$enriched[h3k36_counts$qvalue > 0.05]  = 'Not Peak'
h3k36_counts$enriched[h3k36_counts$qvalue <= 0.05] = 'Peak'
    
# remove the q value column
h3k36_counts$qvalue = NULL 
    
# reshape the data.frame into a long format
h3k36_counts_df = tidyr::pivot_longer(
    data      = h3k36_counts, 
    cols      = -enriched,
    names_to  = 'experiment',
    values_to = 'counts'
)
    
# sum the number of reads in the Peak and Not Peak regions
h3k36_counts_df = group_by(.data = h3k36_counts_df, experiment, enriched)
h3k36_counts_df = summarize(.data = h3k36_counts_df, num_of_reads = sum(counts))
    
# calculate the percentage of reads.
h3k36_counts_df       = group_by(.data = h3k36_counts_df, experiment)
h3k36_counts_df       = mutate(.data = h3k36_counts_df, total=sum(num_of_reads))
h3k36_counts_df$percentage = with(h3k36_counts_df, round(num_of_reads/total,2))
```

```
## # A tibble: 4 x 5
## # Groups:   experiment [2]
##   experiment enriched num_of_reads  total percentage
##   <chr>      <chr>           <int>  <int>      <dbl>
## 1 H3K36me3   Not Peak        67623 158616      0.43 
## 2 H3K36me3   Peak            90993 158616      0.570
## 3 Input      Not Peak       492369 648196      0.76 
## 4 Input      Peak           155827 648196      0.24
```

现在我们可以绘制位于 peak 内的读段百分比：

```r
ggplot(
    data = h3k36_counts_df, 
    aes(
        x = experiment, 
        y = percentage, 
        fill = enriched
    )) +
    geom_bar(stat='identity', position='dodge') +
    theme_bw() +
    theme(
        axis.text = element_text(size=10, face='bold'),
        axis.title = element_text(size=12,face="bold"),
        plot.title = element_text(hjust = 0.5)) +
    xlab('Experiment') +
    ylab('Percetage of reads in region') +
    ggtitle('Percentage of reads in peaks for H3K36me3') +
    scale_fill_manual(values=c('gray','red'))
```

#figure(image("../figures/peak-quality-counts-plot-1.png", width: 50.0%),
  caption: [     ChIP 读段位于所识别 peak 内的百分比。百分比越高表明 ChIP 质量越好。   ]
)
<fig-peak-quality-counts-plot>

#ref(<fig-peak-quality-counts-plot>) 表明 ChIP 样本在 peak 区域明显富集。位于 peak 内的读段百分比取决于抗体的质量（富集强度），以及目标蛋白所结合 peak 的大小。如果 peak 的总大小相对于基因组大小较小，那么位于 peak 内的读段百分比也会较低。

==== peak 上的 DNA 基序
<dna-motifs-on-peaks>
研究得较为透彻的转录因子都有公开可用的转录因子结合基序。如果我们感兴趣的转录因子存在这样的模型，就可以用它来检验 ChIP 数据的质量。为此常用的度量有两种：

+ 包含目标基序的 peak 所占的百分比。
+ 基序的位置分布——基序位置的分布应当以 peak 中心为中心。

===== 用矩阵表示基序
<representing-motifs-as-matrices>
为了计算包含已知 CTCF 基序的 CTCF peak 的百分比，我们需要找到 CTCF 基序，并拥有搜索该基序的计算工具。DNA 结合基序可以从 `MotifDB` Bioconductor 数据库}中提取。`MotifDB` 是多个基序数据库的集合。

```r
# load the MotifDB package
library(MotifDb)

# fetch the CTCF motif from the data base
motifs = query(query(MotifDb, 'Hsapiens'), 'CTCF')

# show all available ctcf motifs
motifs
```

```
## MotifDb object of length 12
## | Created from downloaded public sources: 2013-Aug-30
## | 12 position frequency matrices from 8 sources:
## |        HOCOMOCOv10:    2
## | HOCOMOCOv11-core-A:    2
## |        JASPAR_2014:    1
## |        JASPAR_CORE:    1
## |       SwissRegulon:    2
## |         jaspar2016:    1
## |         jaspar2018:    2
## |          jolma2013:    1
## | 1 organism/s
## |           Hsapiens:   12
## Hsapiens-SwissRegulon-CTCFL.SwissRegulon 
## Hsapiens-SwissRegulon-CTCF.SwissRegulon 
## Hsapiens-HOCOMOCOv10-CTCFL_HUMAN.H10MO.A 
## Hsapiens-HOCOMOCOv10-CTCF_HUMAN.H10MO.A 
## Hsapiens-HOCOMOCOv11-core-A-CTCFL_HUMAN.H11MO.0.A 
## ...
## Hsapiens-JASPAR_2014-CTCF-MA0139.1 
## Hsapiens-jaspar2016-CTCF-MA0139.1 
## Hsapiens-jaspar2018-CTCF-MA0139.1 
## Hsapiens-jaspar2018-CTCFL-MA1102.1 
## Hsapiens-jolma2013-CTCF
```

我们将从 `MotifDB` \(Khan et al. 2018) 数据库中提取 CTCF 基序。

```r
# based on the MotifDB version, the location of the CTCF motif
# might change, if you do not get the expected results please try
# to subset with different indices
ctcf_motif  = motifs[[1]]
```

基序通常表示为 4×N 维的矩阵。在该矩阵中，4 行分别对应一种核苷酸（A、C、G、T）。列数表示转录因子所结合区域的宽度，即该蛋白所识别基序的长度。矩阵的每个元素表示在相应位置观察到对应核苷酸的概率。例如，对于 #ref(<tbl-peakqualityshow>) 中的 CTCF 矩阵，在基序第一个位置观察到胸腺嘧啶的概率 $p_(i = 1 \, k = 4)$ 为 0.57（第 1 列，第 4 行）。这种每一列都是核苷酸序列上概率分布的矩阵，称为位置频率矩阵（position frequency matrix，PFM）。在某些文献中，该矩阵也被称为“位置概率矩阵（position probability matrix，PPM）”。构建这类矩阵的一种方法是获取经实验验证的、能被目标蛋白结合的序列，然后使用基序发现（motif-finding）算法。

#figure(
  align(center)[#table(
    columns: (3.39%, 5.08%, 5.08%, 5.08%, 5.08%, 5.08%, 5.08%, 5.08%, 5.08%, 5.08%, 3.39%, 5.08%, 5.08%, 3.39%, 5.08%, 5.08%, 5.08%, 5.08%, 3.39%, 5.08%, 5.08%),
    align: (left,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,right,),
    table.header([], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12], [13], [14], [15], [16], [17], [18], [19], [20],),
    table.hline(),
    [A], [0.17], [0.23], [0.29], [0.10], [0.33], [0.06], [0.05], [0.04], [0.02], [0], [0.25], [0.00], [0], [0.05], [0.25], [0.00], [0.17], [0], [0.02], [0.19],
    [C], [0.42], [0.28], [0.30], [0.32], [0.11], [0.33], [0.56], [0.00], [0.96], [1], [0.67], [0.69], [1], [0.04], [0.07], [0.42], [0.15], [0], [0.06], [0.43],
    [G], [0.25], [0.23], [0.26], [0.27], [0.42], [0.55], [0.05], [0.83], [0.01], [0], [0.03], [0.00], [0], [0.02], [0.53], [0.55], [0.05], [1], [0.87], [0.15],
    [T], [0.16], [0.27], [0.15], [0.31], [0.14], [0.06], [0.33], [0.13], [0.00], [0], [0.06], [0.31], [0], [0.89], [0.15], [0.03], [0.62], [0], [0.05], [0.23],
  )]
  , caption: [CTCF 基序的位置频率矩阵（PFM）]
  , kind: table
  )
<tbl-peakqualityshow>

这样的矩阵可用于计算转录因子结合任意给定序列的概率。然而，从计算角度看，使用求和比使用乘法更容易。此外，这个简单的概率模型没有考虑在给定位置观察到某个碱基的背景概率。我们可以将矩阵每个单元格中的单个概率 $p_(i \, k)$ 除以给定碱基的背景碱基概率 $B_k$ 来校正背景碱基频率。然后对该比值取对数以计算对数似然，从而将所有数值转换到对数尺度，如 $S c o r e_(i \, k) = l o g_2 \( p_(i \, k) \/ B_k \)$ 所示。现在，我们可以通过对来自对数尺度矩阵的碱基-位置特异性得分求和，来计算任意给定序列的得分。这种矩阵正式名称为位置特异性打分矩阵（position-specific scoring matrix，PSSM）或位置特异性权重矩阵（position-specific weight matrix，PWM）。我们可以用该矩阵以滑动窗口的方式扫描基因组，并为每个窗口计算一个得分。通常需要一个阈值来判定基序命中（motif hit）。对于特定序列，从 PWM 得到的得分越高越好。在接下来的章节中，我们将使用的传统算法默认以从 PWM 可获得的最大重标定得分的 80% 作为命中的阈值。重标定采用简单的最小-最大重标定，即先减去最小得分，再除以 $m a x \( P W M s c o r e \) - m i n \( P W M s c o r e \)$。基序扫描方法如 #ref(<fig-FigurePWMScanning>) 所示。在该例中，ACACT 不被视为命中，因为其得分仅相当于重标定后最大得分的 $15.6$ %。

PWM 扫描原理。用 PWM 矩阵扫描一段基因组序列。该矩阵用于衡量转录因子结合每个位置上各核苷酸的可能性。这里我们考察的是我们的转录因子结合序列 ACACT 的可能性。该序列的得分为 -3.6。PWM 可获得的最大得分为 7.2，最小得分为 -5.6。经过最小-最大重标定后，-3.6 对应 15% 的得分，因此 ACACT 不被视为命中。PWM 扫描原理。用 PWM 矩阵扫描一段基因组序列。该矩阵用于衡量转录因子结合每个位置上各核苷酸的可能性。这里我们考察的是我们的转录因子结合序列 ACACT 的可能性。该序列的得分为 -3.6。PWM 可获得的最大得分为 7.2，最小得分为 -5.6。经过最小-最大重标定后，-3.6 对应 15% 的得分，因此 ACACT 不被视为命中。

#figure(image("../figures/PWMScanning.png", width: 50.0%),
  caption: [     PWM 扫描原理。用 PWM 矩阵扫描一段基因组序列。该矩阵用于衡量转录因子结合每个位置上各核苷酸的可能性。这里我们考察的是我们的转录因子结合序列 ACACT 的可能性。该序列的得分为 -3.6。PWM 可获得的最大得分为 7.2，最小得分为 -5.6。经过最小-最大重标定后，-3.6 对应 15% 的得分，因此 ACACT 不被视为命中。   ]
)
<fig-FigurePWMScanning>

===== 用序列标识图表示基序
<representing-motifs-as-sequence-logos>
利用 PFM，我们可以计算矩阵中每个位置的信息含量。信息含量量化了每种核苷酸对总体结合偏好的贡献，它告诉我们每种核苷酸对结合的重要性。此外，它还使我们能够以序列标识图（sequence logo）的形式直观地展示概率矩阵。信息含量以相对熵来量化，取值范围从 $0$（无信息）到 $2$（最大信息）。对于 PFM 中的某一列，熵的计算方式如下：

$ e n t r o p y = - sum_(k = 1)^n p_(i \, k) log_2 \( p_(i \, k) \) $ $p_(i \, k)$ 表示在 PFM 的第 $i$ 列中观察到碱基 $k$ 的概率。换句话说，$p_(i \, k)$ 就是 PFM 中相应单元格的值。当各碱基的概率相近时，熵值较高；而当某一列中出现某一种碱基的概率远高于其他碱基时，熵值较低。之所以要取相对比例，是因为我们要将计算得到的某一列的熵与可能获得的最大熵进行比较。如果 PFM 中某个位置上各碱基出现的概率相等，那么我们就得到了最大熵，并将原始熵与该最大熵进行比较。最大熵就是 $l o g_2 n$，其中 $n$ 是字母表中的字母数目。在我们的例子中，字母表包含 A、C、G 和 T 共 4 个字母。信息含量就是用最大熵减去某一列观测到的熵，可用如下公式表示：

$ I C = l o g_2 \( n \) + sum_(k = 1)^n p_(i \, k) log_2 \( p_(i \, k) \) $ 上式中的信息含量 $I C$，在某一碱基出现概率较高时取值较大，而在各碱基出现概率大致相当时取值较小。

我们可以通过将字母按其在 PFM 中的概率加权来将该矩阵可视化。这种方法如 #ref(<fig-peak-quality-seqLogo-plot>) 左侧所示。此外，我们还可以计算每一列的信息含量来对概率进行加权。这意味着含有出现频率很高的字母的列会更高。这种方法如 #ref(<fig-peak-quality-seqLogo-plot>) 右侧所示。下面我们将使用 `seqLogo` 包，按照上文描述的两种不同方式来可视化 CTCF 基序。

#figure(image("../figures/CTCF_Motif.png", width: 70.0%),
  caption: [     以序列 logo 形式可视化的 CTCF 序列基序。Y 轴范围从 0 到 2，对应于基序中每个碱基对整个基序的信息贡献量。字母越大，表示在指定位置上恰好只观察到某一种特定碱基的概率越大。   ]
)
<fig-peak-quality-seqLogo-plot>

===== 含有该基序的 peak 百分比
<percentage-of-peaks-with-the-motif>
既然我们已经理解了 DNA 基序的用法，就可以开始用基序对 CTCF peak 进行注释了。首先，我们将 peak 区域扩展至 peak 中心周围 +/- 200 bp 的范围。由于平均片段大小为 200 bp，400 个核苷酸就是真实结合位置预期的变动范围。

```r
# extend the peak regions
ctcf_peaks_resized = resize(ctcf_peaks, width = 400, fix = 'center')
```

现在我们使用 `BSgenome`} 包来提取与 peak 区域相对应的序列。

```r
# load the human genome sequence
library(BSgenome.Hsapiens.UCSC.hg38)

# extract the sequences around the peaks
seq = getSeq(BSgenome.Hsapiens.UCSC.hg38, ctcf_peaks_resized)
```

提取出序列之后，我们就可以用 CTCF 基序扫描每条序列，并确定 CTCF 结合的概率。为此，我们使用 `TFBSTools`} \(Tan and Lenhard 2016) 包。

我们首先将原始概率矩阵转换为一个 `PWMMatrix` 对象，随后即可用它进行高效扫描。

```r
# load the TFBS tools package
library(TFBSTools)

# convert the matrix into a PWM object
ctcf_pwm = PWMatrix(
    ID = 'CTCF', 
    profileMatrix = ctcf_motif
)
```

现在我们可以使用 `searchSeq()` 函数扫描每条序列以查找基序的出现。由于基序矩阵给出的是连续的结合得分，我们需要设定一个截断值，以判断一条序列何时含有基序、何时不含有基序。截断值的设定方式是：先确定基序矩阵所能产生的最大可能得分，然后取该得分的一定百分比作为阈值。例如，如果最佳序列的结合得分为 1.4，那么我们将阈值定义为 1.4 的 80%，即 1.12；任何得分低于 1.12 的序列都不会被标记为与该蛋白结合。

对于 CTCF，我们将任何含有得分达到最大重标定得分（或称“相对得分”）的 \> 80% 的序列的 peak 标记为阳性命中。

```
##   seqnames source feature start end absScore relScore strand   ID
## 1        1   TFBS    TFBS    44  63     11.9    0.921      - CTCF
## 2        1   TFBS    TFBS   102 121     11.0    0.839      - CTCF
## 3        2   TFBS    TFBS   151 170     11.5    0.881      + CTCF
## 4        4   TFBS    TFBS   294 313     11.9    0.921      - CTCF
## 5        4   TFBS    TFBS   352 371     11.0    0.839      - CTCF
## 6        5   TFBS    TFBS   164 183     10.9    0.831      - CTCF
```

一种常用的诊断图是绘制 peak 出现情况的反向累积分布。在 x 轴上我们对 peak 进行排名，富集程度最高的 peak 排在第一位，富集程度最低的 peak 排在最后一位。然后我们从排名最低处向排名最高处逐步遍历，并统计含有该基序的 peak 的百分比。

```r
# label which peaks contain CTCF motifs
motif_hits_df = data.frame(
  peak_order     = 1:length(ctcf_peaks)
)
motif_hits_df$contains_motif = motif_hits_df$peak_order %in% hits$seqnames
motif_hits_df = motif_hits_df[order(-motif_hits_df$peak_order),]

# calculate the percentage of peaks with motif for peaks of descending strength
motif_hits_df$perc_peaks = with(motif_hits_df, 
                                cumsum(contains_motif) / max(peak_order))
motif_hits_df$perc_peaks = round(motif_hits_df$perc_peaks, 2)
```

现在我们可以将含有匹配 CTCF 基序的 peak 百分比可视化。

```r
# plot the cumulative distribution of motif hit percentages
ggplot(
    motif_hits_df, 
    aes(
        x = peak_order, 
        y = perc_peaks
    )) +
  geom_line(size=2) +
  theme_bw() +
  theme(
    axis.text = element_text(size=10, face='bold'),
    axis.title = element_text(size=14,face="bold"),
    plot.title = element_text(hjust = 0.5)) +
  xlab('Peak rank') +
  ylab('Percetage of peaks with motif') +
  ggtitle('Percentage of CTCF peaks with the CTCF motif')
```

#figure(image("../figures/peak-quality-scan-dist-plot-1.png", width: 50.0%),
  caption: [     含有该基序的 peak 百分比。百分比越高表明 ChIP 实验质量越好，峰识别流程也越好。   ]
)
<fig-peak-quality-scan-dist-plot>

#ref(<fig-peak-quality-scan-dist-plot>) 显示，当把所有 peak 都考虑在内时，\~45% 的 peak 含有 CTCF 基序。这是一个非常好的比例，表明这是一次高质量的 ChIP 实验。我们未能在 \~50% 的序列中定位到基序，这并不一定是实验质量差的结果；有时这是转录因子结合的分子机制所致。如果转录因子具有多种依赖于上下文的结合模式，例如，转录因子通过相互作用的伙伴蛋白间接结合到一部分区域上，那么我们就不一定会观察到基序。

==== 基序定位
<motif-localization>
如果 ChIP 实验操作得当，我们预期基序会定位在每个 peak 顶点的正下方。通过绘制 ChIP peak 周围的基序定位情况，我们实际上是在量化 peak 位置的不确定性。

我们首先将 peak 调整为以 peak 中心为中心、两侧各 ±1 kb 的区域。

```r
# resize the region around peaks to +/- 1kb
ctcf_peaks_resized = resize(ctcf_peaks, width = 2000, fix='center')
```

接下来，我们像之前一样进行基序定位。

```r
# fetch the sequence
seq = getSeq(BSgenome.Hsapiens.UCSC.hg38,ctcf_peaks_resized)

# convert the motif matrix to PWM, and scan the peaks
ctcf_pwm    = PWMatrix(ID = 'CTCF', profileMatrix = ctcf_motif)
hits = searchSeq(ctcf_pwm, seq, min.score="80%", strand="*")
hits = as.data.frame(hits)
```

现在我们构建一幅图，其中 X 轴表示 peak 两侧 ±1000 个核苷酸的范围，Y 轴则显示每个位置上的基序富集程度。

```r
# set the position relative to the start
hits$position = hits$start - 1000 

# plot the motif hits around peaks
ggplot(data=hits, aes(position)) +
  geom_density(size=2) +
  theme_bw() +
  geom_vline(xintercept = 0, linetype=2, color='red', size=2) +
  xlab('Position around the CTCF peaks') +
  ylab('Per position percentage\nof motif occurence') +
  theme(
    axis.text = element_text(size=10, face='bold'),
    axis.title = element_text(size=14,face="bold"),
    plot.title = element_text(hjust = 0.5))
```

#figure(image("../figures/chip-quality-motifloc-plot-1.png", width: 50.0%),
  caption: [     转录因子序列基序相对于所定义结合位点的定位情况。   ]
)
<fig-chip-quality-motifloc-plot>

从 #ref(<fig-chip-quality-motifloc-plot>) 中可以看到，大部分基序命中都集中在 peak 中心周围 $+ \/ -$ 250 bp 的区域内。这说明 peak calling 过程相当精确。

=== Peak 注释
<peak-annotation>
作为质量控制的最后一步，我们将可视化 peak 在不同功能基因组区域中的分布。该分析的目的是检验 peak 的位置是否符合我们的先验知识。这一分析等价于为读段构建分布。

首先，我们下载人类基因模型并构建注释层级结构。

```r
# download the annotation
hub = AnnotationHub()
gtf = hub[['AH61126']]
seqlevels(gtf, pruning.mode='coarse') = '21'
seqlevels(gtf, pruning.mode='coarse') = paste0('chr', seqlevels(gtf))

# create the annotation hierarchy
annotation_list = GRangesList(
  tss    = promoters(subset(gtf, type=='gene'), 1000, 1000),
  exon   = subset(gtf, type=='exon'),
  intron = subset(gtf, type=='gene')
)
```

下面的函数会找出每个 peak 的基因组位置，使用层级优先级策略对 peak 进行注释，并计算汇总统计量。

该函数包含四个主要部分：

+ 创建互不重叠的 peak 区域集合。
+ 为每个 peak 找出与其重叠的注释。
+ 用相应的注释类别标注每个 peak。
+ 计算汇总统计量

```r
# function which annotates the location of each peak
annotatePeaks = function(peaks, annotation_list, name){
  
  # ------------------------------------------------ #
  # 1. getting disjoint regions
  # collapse touching enriched regions
  peaks = reduce(peaks)
  
  # ------------------------------------------------ #
  # 2. overlapping peaks and annotation
  # find overlaps between the peaks and annotation_list
  result = as.data.frame(findOverlaps(peaks, annotation_list))
  
  # ------------------------------------------------ #
  # 3. annotating peaks
  # fetch annotation names
  result$annotation = names(annotation_list)[result$subjectHits]
  
  # rank by annotation precedence
  result = result[order(result$subjectHits),]    
  
  # remove overlapping annotations
  result = subset(result, !duplicated(queryHits))
  
  # ------------------------------------------------ #
  # 4. calculating statistics
  # count the number of peaks in each annotation category
  result = group_by(.data = result, annotation)
  result = summarise(.data = result, counts = length(annotation))
  
  # fetch the number of intergenic peaks
  result = rbind(result, 
                 data.frame(annotation = 'intergenic', 
                            counts     = length(peaks) - sum(result$counts)))
  
  result$frequency  = with(result, round(counts/sum(counts),2))
  result$experiment = name
  
  return(result)
}
```

使用上面定义的 `annotatePeaks()` 函数，我们现在对 CTCF 和 H3K36me3 的 peak 进行注释。首先，我们创建一个同时包含 CTCF 和 H3K36me3 peak 的列表。

```r
peak_list = list(
    CTCF     = ctcf_peaks, 
    H3K36me3 = h3k36_peaks
)
```

使用 `lapply()` 函数，我们将 `annotatePeaks()` 函数应用到列表的每个元素上。

```r
# calculate the distribution of peaks in annotation for each experiment
annot_peaks_list = lapply(names(peak_list), function(peak_name){
  annotatePeaks(peak_list[[peak_name]], annotation_list, peak_name)
})
```

我们使用 `dplyr::bind_rows()` 函数将 CTCF 和 H3K36me3 的注释统计量合并为一个数据框。

```r
# combine a list of data.frames into one data.frame
annot_peaks_df = dplyr::bind_rows(annot_peaks_list)
```

然后将结果可视化为条形图。所得图形见 #ref(<fig-peak-annotation-plot>)，可以看出 H3K36me3 的 peak 优先分布在基因体中，这与预期一致，而 CTCF 的 peak 则优先分布在内含子中。

```r
# plot the distribution of peaks in genomic features
ggplot(data = annot_peaks_df, 
       aes(
           x    = experiment, 
           y    = frequency, 
           fill = annotation
        )) +
  geom_bar(stat='identity') +
  scale_fill_brewer(palette='Set2') +
  theme_bw()+
  theme(
    axis.text = element_text(size=18, face='bold'),
    axis.title = element_text(size=14,face="bold"),
    plot.title = element_text(hjust = 0.5))  +
  ggtitle('Peak distribution in\ngenomic regions') +
  xlab('Experiment') +
  ylab('Frequency')
```

#figure(image("../figures/peak-annotation-plot-1.png", width: 50.0%),
  caption: [     转录因子或组蛋白修饰在功能基因组特征中的富集。   ]
)
<fig-peak-annotation-plot>

== 基序发现
<motif-discovery>
峰识别之后的第一个下游分析步骤是基序发现。基序发现是在一个大型序列数据集中寻找富集的相似短序列集合的过程。在我们的例子中，大型序列数据集是 ChIP peak 附近的序列，而短序列集合则是转录因子结合位点。

基序发现工具有两类：有监督的和无监督的。有监督工具需要明确的正序列集（我们确定该基序是富集的）和负序列集（我们确定该基序是不富集的），然后在前景与背景之间搜索短基序的相对富集。而无监督模型只需要一组正序列，然后将基序的丰度与统计方法构建的背景集进行比较。

由于该过程具有组合特性，基序发现在计算上非常昂贵。因此，通常只在质量最高的 peak 的一个子集上进行。在本教程中，我们将使用 `rGADEM`} 包进行基序发现。`rGADEM` 是一种无监督的、随机化的基序发现工具，它通过采样及随后的富集分析来寻找过度代表的序列基序。

我们首先加载 CTCF peak，并将其转换为 GRanges 对象。然后选取前 500 个 peak，并提取 DNA 序列，作为基序发现的输入。相邻的 ChIP peak 可能具有重叠的坐标。选取之后，必须使用 `GenomicRanges` 包中的 `reduce()` 函数合并重叠的 CTCF peak。如果不执行这一步，我们就会在序列集中多次包含相同的序列，从而人为地富集 DNA 模式。

```r
# read the CTCF peaks created in the peak calling part of the tutorial
ctcf_peaks = read.table(file.path(data_path, 'CTCF_peaks.txt'), header=TRUE)

# convert the peaks into a GRanges object
ctcf_peaks = makeGRangesFromDataFrame(ctcf_peaks, keep.extra.columns = TRUE)

# order the peaks by qvalue, and take top 250 peaks
ctcf_peaks = ctcf_peaks[order(ctcf_peaks$qvalue)]
ctcf_peaks = head(ctcf_peaks, n = 500)

# merge nearby CTCF peaks
ctcf_peaks = reduce(ctcf_peaks)
```

在 peak 中心周围创建 $+ \/ -$ 50 bp 的区域，

```r
# expand the CTCF peaks
ctcf_peaks_resized = resize(ctcf_peaks, width = 50, fix='center')
```

并提取基因组序列。

现在我们可以开始进行基序发现了。首先加载 `rGADEM` 包：

为了运行基序发现，我们使用提取出的 DNA 序列调用 `GADEM()` 函数。除了 DNA 序列之外，我们还需要指定两个参数：

+ #strong[seed] - 随机数生成器的种子，它能使分析结果可重复。
+ #strong[nmotifs] - 要搜索的基序数量。

```r
# run the rGADEM motif discovery
novel_motifs = GADEM(
  Sequences = ctcf_seq,
  seed = 1000,
  nmotifs = 5)
```

```
## top 3  4, 5-mers: 12 40 52
## top 3  4, 5-mers: 12 36 42
```

`rGADEM` 包提供了一个用于基序可视化的便捷函数 `plot()`。我们将使用 plot 函数来可视化富集程度最高的 DNA 基序：

```r
# visualize the resulting motif
plot(novel_motifs[1])
```

#figure(image("../figures/motif-discovery-logo-1.png", width: 50.0%),
  caption: [     前 500 个 CTCF peak 中富集程度最高的基序。   ]
)
<fig-motif-discovery-logo>

#ref(<fig-motif-discovery-logo>) 中展示的基序与之前可视化过的 CTCF 基序相对应。尽管如此，我们仍将在下一节中通过查询 JASPAR \(Khan et al. 2018) 数据库，对我们的基序进行计算注释。

=== 基序比较
<motif-comparison>
接下来，我们将把这段未知基序与 JASPAR2018 \(Khan et al. 2018) 数据库进行比较，以确定它对应于哪个转录因子。首先，我们将频率矩阵转换为 `PWMatrix` 对象，然后使用该对象来查询数据库。

```r
# load the TFBSTools library
library(TFBSTools)

# extract the motif of interest from the GADEM object
unknown_motif = getPWM(novel_motifs)[[1]]

# convert the motif to a PWM matrix
unknown_pwm   = PWMatrix(
    ID = 'unknown', 
    profileMatrix = unknown_motif
)
```

使用 `getMatrixSet()` 函数，我们提取出所有对应于已知人类转录因子的基序。`opts` 参数定义了在比较时使用哪个 `PWM` 数据库。

```r
# load the JASPAR motif database
library(JASPAR2018)

# extract motifs corresponding to human transcription factors
pwm_library = getMatrixSet(
  JASPAR2018,
  opts=list(
    collection = 'CORE',
    species    = 'Homo sapiens',
    matrixtype = 'PWM'
  ))
```

`PWMSimilarity()` 函数通过 `rGADEM` 计算数据库中的基序与我们发现的基序之间的 Pearson 相关系数。

```r
# find the most similar motif to our motif
pwm_sim = PWMSimilarity(
  
  # JASPAR library
  pwm_library, 
  
  # out motif
  unknown_pwm,
  
  # measure for comparison
  method = 'Pearson')
```

我们从 PWM 库中提取基序名称。对于库中的每个基序，我们将其与未知基序的 Pearson 相关系数附加到结果中，然后查看排名最靠前的候选基序。

```r
# extract the motif names from the pwm library
pwm_library_list = lapply(pwm_library, function(x){
  data.frame(ID = ID(x), name = name(x))
})

# combine the list into one data frame
pwm_library_dt = dplyr::bind_rows(pwm_library_list)

# fetch the similarity of each motif to our unknown motif
pwm_library_dt$similarity = pwm_sim[pwm_library_dt$ID]

# find the most similar motif in the library
pwm_library_dt = pwm_library_dt[order(-pwm_library_dt$similarity),]
```

```r
head(pwm_library_dt)
```

```
##           ID  name similarity
## 24  MA0139.1  CTCF  0.7033789
## 370 MA1100.1 ASCL1  0.4769023
## 281 MA0807.1  TBX5  0.4762250
## 101 MA0033.2 FOXL1  0.4605249
## 302 MA0825.1   MNT  0.4370585
## 277 MA0803.1 TBX15  0.4317270
```

不出所料，排名最靠前的候选者正是 CTCF。

== 接下来该做什么？
<what-to-do-next>
得到 peak 之后，最先要做的后续步骤之一就是找出它们可能与哪类基因相关联。这与我们在 #ref(<sec-rnaseqanalysis>) 中针对 RNA-seq 介绍的基因集分析非常相似。相同的工具（例如 `gProfileR` 包}）也可以用于与 peak 相关联的基因。然而，由于基因存在远程调控，将 peak 与基因相关联并不总是件简单的事。许多增强子可以调控距离很远的基因，它们的靶基因并不一定是最近的基因。不过，将 peak 关联到最近的基因是 ChIP-seq 分析中普遍采用的策略。我们在 #ref(<sec-genomicIntervals>) 中已经介绍了如何寻找最近的基因。此外，还有一些其他的 R 包可以在同一工作流程中完成基因关联和基因集分析。其中一个这样的包是来自 Bioconductor 的 `rGREAT`。该包依赖于一个名为 #link("http://great.stanford.edu/public/html/")[#emph[GREAT]] 的基于网页的工具。

知道蛋白质在基因组中结合的每一个位置可以提供大量关于作用机制的信息。然而，很多时候仅凭单个 ChIP-seq 实验很难得出有生物学意义的结论（即：如果我们想解释我们的蛋白质如何导致某种疾病，很难猜测数以万计的结合位点中哪一个与表型相关）。因此，惯常做法是将结果与我们所研究体系中已有的数据进行整合——例如不同蛋白质的 ChIP-seq、全基因组范围的表达测量，或三维基因组结构检测。

下游分析的选择由我们所关注的生物学问题来引导。我们常常希望将自己的样本与其他可用的 ChIP-seq 实验进行比较。可以利用差异 peak 识别来考察样本之间的两两差异 \(Zhang et al. 2014; Lun and Smyth 2014; Allhoff et al. 2014, 2016)。这一过程与差异表达分析类似，不同之处在于它得到的是在两种生物学条件之间呈现差异结合的坐标集合。随后，我们可以在这些区域中搜索特定的 DNA 结合基序，或者将结合水平的变化与基因表达的变化进行关联分析。随着 ChIP 实验数量的增加，两两比较在组合意义上会变得十分复杂。在这种情况下，我们可以将基因组分割为多个类别，每个类别对应于一种被结合转录因子的组合。基因组分割通常借助概率模型（例如隐马尔可夫模型 \(Ernst and Kellis 2012; Hoffman et al. 2012))）或机器学习算法 \(Mortazavi et al. 2013) 来完成。

== 习题
<exercises>
=== 质量控制
<quality-control>
+ 将片段大小估计流程应用于所有可用的 ChIP 和 Input 数据集。\[难度：#strong[初级]\]

+ 对得到的分布进行可视化。\[难度：#strong[初级]\]

+ Input 样本的分布与 ChIP 样本有何不同？\[难度：#strong[初级]\]

+ 编写一个将 bam 文件转换为 bigWig 文件的函数。\[难度：#strong[初级]\]

+ 将该函数应用于所有文件，并在基因组浏览器中对它们进行可视化。观察信号轮廓。关于样本之间的相似性，你能注意到什么？\[难度：#strong[初级]\]

+ 使用 `GViz` 可视化 CTCF、SMC3 和 ZNF143 的信号谱。\[难度：#strong[初级/中级]\]

+ 计算 CTCF 两个重复样本以及 input 样本的互相关。对照样本的信号谱看起来是怎样的？\[难度：#strong[中级]\]

+ 计算所有样本的互相关系数，并将其可视化为热图。\[难度：#strong[中级]\]

==== 峰识别
<peak-calling-1>
+ 使用 `normR` 对所有 SMC3、CTCF 和 ZNF143 样本进行峰识别。\[难度：#strong[初级]\]

+ 计算 CTCF 实验中位于 peak 内的读段百分比。\[难度：#strong[中级]\]

+ 下载与 hg38 人类基因组对应的黑名单区域，并计算落在这些区域内的 CTCF peak 所占的百分比。\[难度：#strong[高级]\]

+ 通过取 peak 的交集来统一生物学重复。每个生物学重复各有多少个特异的 peak，又有多少个 peak 相互重叠。\[难度：#strong[中级]\]

+ 绘制生物学重复之间信号强度的散点图。相交的 peak 在两个样本中的信号强度是否相等？\[难度：#strong[中级]\]

+ 定量分析这三种蛋白的组合结合情况。找出被所有三种蛋白结合、被两种蛋白组合结合以及仅被一种蛋白结合的位点数量。根据基因组位置对这些不同的区域进行注释。\[难度：#strong[高级]\]

+ 将 CTCF 的 normR 富集分数与 peak 的存在与否进行相关性分析（针对含有和不含有 CTCF 基序的 peak 分别绘制富集箱线图）。\[难度：#strong[高级]\]

+ 探究 CTCF 与 ZNF143 的共定位。共结合区域位于何处？它们包含哪些序列基序？下载 GM12878 细胞系的 ChIA-pet 数据，并观察不同类别结合位点之间的三维相互作用。\[难度：#strong[高级]\]

==== 基序发现
<motif-discovery-1>
+ 对 ZNF143 转录因子的 peak 重复基序发现分析。你观察到了多少个基序？这些基序看起来是什么样子（将基序的 logo 可视化）？\[难度：#strong[中级]\]

+ 用上一道练习中找到的最优基序扫描 ZNF143 的 peak。这些基序位于何处？\[难度：#strong[高级]\]

+ 用在 #strong[ZNF143] peak 中鉴定出的最优基序扫描 CTCF 的 peak。这些基序位于何处？你能从之前的练习中得出什么结论？\[难度：#strong[高级]\]
