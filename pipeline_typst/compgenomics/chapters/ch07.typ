#import "../template.typ": *
#import "../cetzfigs.typ": *

= 高通量测序读段的质量检查、处理与比对
<sec-processingReads>
测序技术的进步使研究人员能够比以往更深入地测序基因组。这些测序实验通常会产生数百万条读段。在对感兴趣的基因组信号进行定量并应用统计学和/或机器学习方法之前，这些读段需要经过进一步处理、质量检查和比对。例如，你可能想统计与目标启动子集合重叠的读段数量，或者想对与外显子重叠的 RNA-seq 读段进行定量。比对后的操作通常（但不总是）与基因组区间上的操作类似。处理比对后的读段的方法已在 #ref(<sec-genomicIntervals>) 中介绍过。此外，我们在 #ref(<sec-intro>) 中总体介绍了高通量测序及其应用。在本章中，我们将介绍读段处理和质量检查的基础知识，并展示如何在 R 中完成这些任务。读段质量检查和处理是所有高通量测序分析中的基本步骤。例如，#ref(<sec-rnaseqanalysis>)、#ref(<sec-chipseq>) 和 #ref(<sec-bsseq>) 中展示的 RNA-seq、ChIP-seq 和 BS-seq 分析，在进一步分析之前都需要这些质量检查和处理步骤。长期以来，质量检查和比对任务一直不属于 R 的范畴。然而，如今 R/Bioconductor 中的某些软件包已经可以完成这些任务。

== FASTA 与 FASTQ 格式
<fasta-and-fastq-formats>
高通量测序读段通常由测序机构以称为 "FASTQ" 或 "fastq" 的文本文件格式输出。这种格式依赖于一种更早出现的、名为 FASTA 的格式。FASTA 格式是一种以文本形式表示核苷酸或蛋白质序列的格式（示例见 #ref(<fig-fasta>)）。

#figure(image("../figures/fastaPic.svg", width: 80.0%),
  caption: [     一个展示 PAX6 基因前半部分的示例 fasta 文件。   ]
)
<fig-fasta>

FASTA 文件的第一行通常以 "\>"（大于号）符号开头。这一行称为“描述行”，可以包含关于后续行中序列的描述性信息。描述可以是序列的 ID 或名称，例如基因名。不过，偶尔你可能会看到以 "\;"（分号）开头的行。这些行会被视为注释，可以存放关于后续行中序列的额外描述信息。

FASTA 格式的一个扩展是 FASTQ 格式。这种格式旨在处理测序仪输出的碱基质量指标。在该格式中，序列和质量分数都用单个 ASCII 字符表示。该格式为每条序列使用四行，这四行在测序流程输出的文本文件中依次堆叠。每 4 行代表一条读段。#ref(<fig-fastq>) 展示了这四行内容，并对每一行作了简要说明。

#figure(image("../figures/fastqPic.svg", width: 80.0%),
  caption: [     FASTQ 格式及该格式中每一行的简要说明。   ]
)
<fig-fastq>

#strong[第 1 行]以 '\@' 字符开头，其后是序列标识符和可选的描述信息。这一行由测序技术使用，通常包含该技术特有的信息，例如 flow cell 编号、lane 编号以及读段配对信息。#strong[第 2 行]是序列字母。#strong[第 3 行]以 '+' 字符开头，标志着序列的结束，其后可选地重复第 1 行中的序列标识符。#strong[第 4 行]对第 2 行序列的质量值进行编码，其符号数量必须与序列中的字母数量相同，每个字母对应一个质量分数。尽管质量分数存在不同的定义，但该领域 #emph[事实上的]标准是使用 "Phred 质量分数"。这些分数表示碱基被测错的可能性。形式上，$Q_(upright("phred")) = - 10 log_(upright("10")) e$，其中 $e$ 是碱基被测错的概率。由于分数采用负对数尺度，分数越高，碱基被测错的可能性就越小。

== 测序读段的质量检查
<quality-check-on-sequencing-reads>
测序技术产生的碱基识别结果（basecall）质量通常参差不齐。此外，你的测序运行中可能存在样本特异性的问题，例如接头污染。在进行进一步分析之前，检查读段质量并识别问题是标准流程。质量检查以及为下游分析做出的一些决策，会影响你项目的最终结果。

下面，我们将使用 #link("https://bioconductor.org/packages/release/bioc/html/Rqc.html")[`Rqc`] 包}带你逐步完成质量检查。首先，我们需要将 fastq 文件输入 `rqc()` 函数，得到一个包含序列质量相关结果的对象。我们使用的是 `ShortRead` 包}中的示例 fastq 文件。

```r
library(Rqc)
folder = system.file(package="ShortRead", "extdata/E-MTAB-1147")

# feeds fastq.qz files in "folder" to quality check function
qcRes=rqc(path = folder, pattern = ".fastq.gz", openBrowser=FALSE)
```

=== 每个碱基/循环的序列质量
<sequence-quality-per-basecycle>
有了 `qcRes` 对象之后，我们就可以为 fastq 文件绘制各种序列质量指标。我们首先绘制“每个碱基/循环的序列质量”。如 #ref(<fig-CycleQualityBoxPlot>) 所示，该图展示了读段中每个位置上所有碱基的质量分数。

```r
rqcCycleQualityBoxPlot(qcRes)
```

#figure(image("../figures/CycleQualityBoxPlot-1.svg", width: 80.0%),
  caption: [     每个碱基的序列质量箱线图。   ]
)
<fig-CycleQualityBoxPlot>

在本例中，图的 x 轴标记为“循环（cycle）”。这是因为在每个测序“循环”中，一个荧光标记的核苷酸被添加到模板序列的互补位置，测序仪随后识别出添加的是哪种核苷酸。因此，循环对应于读段上的碱基/核苷酸，循环数等同于读段长度。

较长的序列在读段末端可能出现质量下降。观察质量随碱基位置的分布，可以帮助我们决定是否需要对读段末端进行修剪（trimming）。一个好的样本，其每个碱基的质量分数中位数应高于 28。如果末端分数低于 20，你可以考虑对读段进行修剪。

=== 每个碱基/循环的序列组成
<sequence-content-per-basecycle>
每个碱基的序列组成展示了每个位置上各核苷酸的比例。在一个随机测序文库中，不应存在核苷酸偏好性，各条线之间应几乎相互平行。下面的代码展示了如何得到该图，结果如 #ref(<fig-baseCallFreq>) 所示。

```r
rqcCycleBaseCallsLinePlot(qcRes)
```

#figure(image("../figures/baseCallFreq-1.svg", width: 80.0%),
  caption: [     不同 FASTQ 文件中每个位置上核苷酸碱基的百分比。   ]
)
<fig-baseCallFreq>

然而，某些类型的测序文库可能产生有偏的序列组成。例如，在 RNA-Seq 中，读段起始处存在偏好性是很常见的。这是因为在 RNA-Seq 文库构建过程中，随机引物会退火到读段的起始位置。这些引物并非真正随机，从而导致读段起始处出现组成上的变化。尽管 RNA-seq 实验通常会有这些偏好性，但这并不影响基因表达的测量能力。

此外，某些文库的序列组成本身就存在偏好性。例如，在亚硫酸氢盐测序实验中，大部分胞嘧啶会被转化为胸腺嘧啶。这会在读段上造成 C 和 T 碱基组成的差异，但这种差异对于亚硫酸氢盐测序实验来说是正常的。

=== 读段频率图
<read-frequency-plot>
该图展示了文库中每条读段的重复程度。我们在下面的代码片段中展示如何得到该图，结果图见 #ref(<fig-ReadFrequencyPlot>)。高水平的重复（即非唯一读段）很可能表明存在富集偏好性。由 PCR 伪影产生的技术性重复可能是原因之一。PCR 是文库构建中的常见步骤，它会产生序列片段的许多拷贝。在 RNA-seq 数据中，非唯一读段的比例可能超过 20%。然而，这些重复可能仅仅源于基因的高水平表达，这意味着转录本会有许多拷贝，同一片段也会有许多拷贝。由于我们无法确定这些重复读段是由 PCR 偏好性还是高转录水平造成的，因此在 RNA-seq 分析中不应去除重复读段。但在 ChIP-seq 实验中，重复读段更可能是由 PCR 偏好性导致的。

```r
rqcReadFrequencyPlot(qcRes)
```

#figure(image("../figures/ReadFrequencyPlot-1.svg", width: 60.0%),
  caption: [     FASTQ 文件中不同重复水平的百分比。在本例中，所有文库中的大多数读段只有一个拷贝。   ]
)
<fig-ReadFrequencyPlot>

=== 其他质量指标与 QC 工具
<other-quality-metrics-and-qc-tools>
沿读段过度富集的 k-mer 可以作为另一项检查。如果存在这样的序列，可能提示接头污染，应当进行修剪。接头是添加在读段末端的已知序列。这类污染也可以在“每个碱基的序列组成”图中观察到。此外，如果你知道接头序列，可以将其与读段末端进行匹配并修剪。最流行的测序质量控制工具是用 Java 编写的 fastQC 工具 \(Andrews 2010)。除了我们上面描述的图之外，它还能生成 k-mer 过度富集和接头过度富集的图。R 包 #link("https://cran.r-project.org/web/packages/fastqcr/index.html")[fastqcr] 可以运行这个 Java 工具并生成基于 R 的图和报告。该包只是简单地调用 Java 工具并解析其结果。下面我们展示如何操作。

```r
library(fastqcr)

# install the FASTQC java tool
fastqc_install()

# call FASTQC and record the resulting statistics
# in fastqc_results folder
fastqc(fq.dir = folder,qc.dir = "fastqc_results")
```

现在我们已经对 fastq 文件运行了 FastQC，可以将结果读入 R 并构建图或报告。`gc_report()` 函数可以根据 FastQC 输出创建基于 Rmarkdown 的报告。

```r
# view the report rendered by R functions
qc_report(qc.path="fastqc_results", 
          result.file="reportFile", preview = TRUE)
```

或者，我们可以用 `qc_read()` 读取结果，并用 `qc_plot()` 绘制我们感兴趣的特定图。

```r
# read QC results to R for one fastq file
qc <- qc_read("fastqc_results/ERR127302_1_subset_fastqc.zip")

# make plots, example "Per base sequence quality plot"
qc_plot(qc, "Per base sequence quality")
```

除此之外，bioconductor 包 Rqc \(de Souza et al. 2018)（见 `Rqc::rqcReport` 函数）、QuasR \(Gaidatzis et al. 2015)（见 `QuasR::qQCReport` 函数）、systemPipeR \(Backman and Girke 2016)（见 `systemPipeR::seeFastq` 函数）和 ShortRead \(Morgan et al. 2009)（见 `ShortRead::report` 函数）都能以与 FastQC 类似的方式生成质量报告，只是在图的内容和数量上有所差异。

== 读段的过滤与修剪
<filtering-and-trimming-reads>
根据质量检查的结果，你可能需要对读段进行修剪或过滤。质量检查可能显示出低质量分数的读段数量。由于碱基判读中可能存在错误，这些读段可能无法很好地比对，或者可能比对到基因组中错误的位置。因此，你可能希望从 fastq 文件中去除这些读段。另一种可能的情况是，为了使读段能够比对，需要对读段的部分区域进行修剪。在某些情况下，接头会出现在读段的任一侧；在另一些情况下，技术错误会导致读段末端的碱基质量下降。在这两种情况下，都应修剪读段的部分区域，以便读段能够比对或更好地比对到基因组上。我们将展示如何使用 `QuasR` 包来修剪读段。其他包（如 `ShortRead`）也具有修剪和过滤读段的功能。然而，`QuasR::preprocessReads()` 函数为多种预处理操作提供了单一接口。利用这个函数，我们可以匹配接头序列并将其去除。我们可以去除低复杂度的读段（包含重复序列的读段）。我们还可以按预定义的长度修剪读段的起始端或末端。

下面我们首先设置 fastq 文件的文件路径，然后根据读段长度以及是否包含代表未识别碱基的“N”字符对其进行过滤。使用同一个函数，我们还将从读段末端修剪 3 个碱基，并且如果读段起始端与“ACCCGGGA”序列匹配，则将其修剪掉。

```r
library(QuasR)

# obtain a list of fastq file paths
fastqFiles <- system.file(package="ShortRead",
                          "extdata/E-MTAB-1147",
                          c("ERR127302_1_subset.fastq.gz",
                            "ERR127302_2_subset.fastq.gz")
)

# defined processed fastq file names
outfiles <- paste(tempfile(pattern=c("processed_1_",
                              "processed_2_")),".fastq",sep="")

# process fastq files
# remove reads that have more than 1 N, (nBases)
# trim 3 bases from the end of the reads (truncateEndBases)
# Remove ACCCGGGA patern if it occurs at the start (Lpattern)
# remove reads shorter than 40 base-pairs (minLength)
preprocessReads(fastqFiles, outfiles, 
                nBases=1,
                truncateEndBases=3,
                Lpattern="ACCCGGGA",
                minLength=40)
```

如前所述，`ShortRead` 包提供了一些底层函数，`QuasR::preprocessReads()` 也依赖于这些函数。我们可以使用这些底层函数以 `QuasR::preprocessReads()` 函数无法实现的方式过滤读段。下面我们将读入一个 fastq 文件，并过滤掉所有质量分数都低于 20 的读段。

```r
library(ShortRead)

# obtain a list of fastq file paths
fastqFile <- system.file(package="ShortRead",
                          "extdata/E-MTAB-1147",
                          "ERR127302_1_subset.fastq.gz")

# read fastq file
fq = readFastq(fastqFile)

# get quality scores per base as a matrix
qPerBase = as(quality(fq), "matrix")

# get number of bases per read that have quality score below 20
# we use this
qcount = rowSums( qPerBase <= 20) 

# Number of reads where all Phred scores >= 20
fq[qcount == 0]
```

```
## class: ShortReadQ
## length: 10699 reads; width: 72 cycles
```

最后，我们可以用 `ShortRead::writeFastq()` 函数写出过滤后的 fastq 文件。

```r
# write out fastq file with only reads where all 
# quality scores per base are above 20
writeFastq(fq[qcount == 0], 
           paste(fastqFile, "Qfiltered", sep="_"))
```

由于 fastq 文件可能非常大，将一个 30 GB 的文件读入内存可能并不可行。一种更节省内存的方法是逐块读取文件。我们可以对每一块执行过滤操作，将过滤后的部分写出，然后读取新的一块。幸运的是，使用 `ShortRead::FastqStreamer()` 函数可以实现这一点。该函数支持以“流”的方式分块处理 fastq 文件，每一块是包含预定义数量读段的 fastq 文件片段。我们可以用 `yield()` 函数访问连续的块。在用 `FastqStreamer()` 打开 fastq 文件后，每次调用 `yield()` 函数都会将文件的新一部分读入内存。

```r
# set up streaming with block size 1000
# every time we call the yield() function 1000 read portion
# of the file will be read successively. 
f <- FastqStreamer(fastqFile,readerBlockSize=1000) 

# we set up a while loop to call yield() function to
# go through the file
while(length(fq <- yield(f))) {
  
    # remove reads where all quality scores are < 20 
    # get quality scores per base as a matrix
    qPerBase = as(quality(fq), "matrix")

    # get number of bases per read that have Q score < 20
    qcount = rowSums( qPerBase <= 20) 
 
    # write fastq file with mode="a", so every new block
    # is written out to the same file
    writeFastq(fq[qcount == 0], 
               paste(fastqFile, "Qfiltered", sep="_"), 
               mode="a")
}
```

== 将读段比对到基因组
<mappingaligning-reads-to-the-genome>
在质量检查和可能的预处理之后，读段就可以被定位或比对到参考基因组了。这一过程简单地找出每条读段在基因组中最可能的来源位置。由于测序可能存在错误，基因组也可能存在突变，我们可能无法在读段与基因组之间找到完全匹配。比对算法的一个重要特性是能够容忍读段与参考基因组之间潜在的错配。此外，要使比对在合理的时间内完成，还需要高效的算法和数据结构。比对方法通常会创建数据结构来存储基因组并高效地搜索与其匹配的读段。这些数据结构被称为基因组索引，构建索引是读段比对的第一步。根据索引构建方式的不同，主要有两类方法。一类方法依赖“哈希表”来存储和搜索基因组。哈希表是一种简单的查找表，其中所有可能的 k-mer 都指向基因组中的位置。其基本思想是：由一条读段构建的重叠 k-mer 通过这个查找表进行查询，每个 k-mer 都指向基因组中可能的位置。然后，通过根据 k-mer 在基因组中和在读段内的距离对 k-mer 链进行优化，得到读段的最终位置。这一优化过程会去除那些与其他彼此位置相近的 k-mer 相距较远的 k-mer 位置。

另一类算法通过构建基因组的 Burrows-Wheeler 变换来建立基因组索引。这实质上是为所有读段创建了一种紧凑且可搜索的数据结构。虽然具体细节超出了本节的范围，但这类比对工具能提供更快的比对速度并使用更少的内存。BWA\(Li and Durbin 2009)、Bowtie1/2\(Langmead and Salzberg 2012) 和 SOAP\(Li et al. 2009) 就是这类算法的例子。

在 R 中进行读段比对可以使用 `gmapR` \(Barr et al. 2019)、`QuasR` \(Gaidatzis et al. 2015)、`Rsubread` \(Liao et al. 2013) 和 `systemPipeR` \(Backman and Girke 2016) 等软件包。我们将使用 QuasR 演示读段比对，它使用了封装 Bowtie 比对器的 `Rbowtie` 软件包。下面我们展示如何使用 QuasR/bowtie 对来自 ChIP-seq 实验的读段进行比对。

我们将使用 `qAlign()` 函数，它需要两个必选参数：1）以 fasta 格式或 `BSgenome` 软件包形式提供的基因组文件；2）样本文件，这是一个文本文件，包含 fastq 文件的路径和样本名称。在下面的例子中，样本文件如下所示：

```
FileName    SampleName
chip_1_1.fq.bz2 Sample1
chip_2_1.fq.bz2 Sample2
```

```r
library(QuasR)

# copy example data to current working directory
file.copy(system.file(package="QuasR", "extdata"), ".", recursive=TRUE)

# genome file in fasta format
genomeFile <- "extdata/hg19sub.fa"

# text file containing sample names and fastq file paths
sampleFile <- "extdata/samples_chip_single.txt"

# create alignments 
proj <- qAlign(sampleFile, genomeFile)
```

有必要解释一下这里发生了什么，因为 `qAlign()` 函数让一切看起来很简单。这个函数的设计理念就是易用。例如，如果基因组索引不存在，它会自动创建，并且在创建之前会先查找已有的索引。我们只提供了两个参数：一个包含样本名称和 fastq 文件路径的文本文件，以及一个参考基因组文件。实际上，这个函数还有许多可调选项，你可以通过提供不同的参数来改变其行为，从而影响 Bowtie 的行为。例如，你可以通过 `alignmentParameter` 参数向 Bowtie 传递参数。不过，`qAlign()` 函数针对不同类型的比对问题进行了优化，会自动选择比对参数。它被设计用于 RNA-seq、ChIP-seq、小 RNA 测序、亚硫酸氢盐测序（DNA 甲基化）以及等位基因特异性分析的比对和定量任务。如果你想修改默认的 bowtie 参数，请只在简单的比对问题（如 ChIP-seq 和 RNA-seq）中进行修改。

#callout[
#strong[想了解更多吗？]

- 关于哈希表和基于 Burrows-Wheeler 变换的比对器的更多内容
  - 下一代测序序列比对算法综述：(https:\/\/academic.oup.com/bib/article/11/5/473/264166) H Li, N Homer - Briefings in bioinformatics, 2010
- 关于 QuasR 及其所有比对和后处理功能的更多内容：(https:\/\/bioconductor.org/packages/release/bioc/vignettes/QuasR/inst/doc/QuasR.html)

]
== 比对读段的进一步处理
<further-processing-of-aligned-reads>
比对之后，可能还需要一些进一步的处理。不过，这些步骤通常取决于具体的测序方案。例如，对于通过亚硫酸氢盐测序获得的甲基化数据，需要统计 C-\>T 错配。对于基因表达定量，则需要统计与转录本重叠的读段。这些进一步的处理任务要么由专门的比对相关软件完成，某些情况下也可以在 R 中完成。我们将在后续章节的相关内容中解释这些进一步的处理步骤。

#set par(leading: 0.5em, spacing: 0.24em)
#set list(spacing: 0em)
#show raw.where(block: true): set block(above: 0.1em, below: 0.1em)
== 习题
<exercises>
在这组习题中，我们将使用 `QuasR` 软件包中的 `chip_1_1.fq.bz2` 和 `chip_2_1.fq.bz2` 文件。你可以按如下方式访问包含这些文件的文件夹：

```r
folder=(system.file(package="QuasR", "extdata"))
dir(folder) # will show the contents of the folder
```

+ 使用 `Rqc` 软件包绘制 ChIP-seq 样本的碱基质量分布图。#strong[提示]：你需要提供一个正则表达式模式来从文件夹中提取正确的文件。`"^chip"` 匹配以 "chip" 开头的文件。\[难度：#strong[初级/中级]\]

+ 现在我们将根据质量分数对接段进行修剪。根据质量分数，在 3' 端修剪 2-4 个碱基。你可以使用 `QuasR::preprocessReads()` 函数来完成这项任务。\[难度：#strong[初级/中级]\]

+ 使用 `QuasR` 对修剪后和未修剪的读段进行比对，并绘制比对统计图，修剪是否改善了比对结果？\[难度：#strong[中级/高级]\]
