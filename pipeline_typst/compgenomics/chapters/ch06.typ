#import "../template.typ": *
#import "../cetzfigs.typ": *

= 基因组区间操作与基因组算术
<sec-genomicIntervals>
在计算基因组学中，相当多的时间都花在对基因组的不同特征进行重叠操作上。每种特征都可以用染色体坐标系中的一个基因组区间来表示。此外，每个区间都可以携带不同类型的信息。例如，一个区间可以表示外显子坐标或某个转录因子的结合位点。另一方面，你也可以拥有碱基对分辨率的、覆盖全基因组的连续分数，例如读段覆盖度；也可以拥有仅与特定碱基相关联的分数，例如 CpG 甲基化的情况（见 #ref(<fig-gintsum>) ）。通常，你需要将感兴趣的区间与基因组的其他特征进行重叠，而后者同样以区间的形式表示。例如，你可能想将转录因子结合位点与 CpG 岛或启动子进行重叠，以量化有多大比例的结合位点与你的目标区域重叠。将高通量测序实验中比对得到的读段与外显子、启动子和增强子等基因组特征进行重叠，也可以归入基因组区间操作的范畴。你还可以想出无数种其他方式，它们都涉及对基因组上两组不同特征进行重叠。本章旨在展示如何进行涉及基因组区间操作的分析。

#figure(image("../figures/genomeIntervalSummary.png", width: 75.0%),
  caption: [     携带不同类型信息的基因组区间汇总。   ]
)
<fig-gintsum>

== 使用 `GenomicRanges` 包进行基因组区间操作
<operations-on-genomic-intervals-with-genomicranges-package>
#link("http://bioconductor.org")[Bioconductor] 项目有一个专门用于处理基因组区间的包，名为 #link("http://www.bioconductor.org/packages/release/bioc/html/GenomicRanges.html")[`GenomicRanges`]。在本节中，我们将给出一些涉及基因组区间操作的用例。我们之所以坚持使用这个包，主要原因是它提供了执行重叠操作的工具。不过，该包要求用户在特定的数据类型上进行操作，这些数据类型在概念上类似于表格数据结构，但其实现方式使得重叠及相关操作更加容易。我们将使用的主要对象称为 `GRanges` 对象，我们还会接触到 `GenomicRanges` 包中其他一些相关对象。}

=== 如何创建和操作 GRanges 对象
<how-to-create-and-manipulate-a-granges-object>
`GRanges`（来自 `GenomicRanges` 包）是存放基因组区间以及这些区间额外信息的主要对象。这里我们将展示如何创建这样一个对象。从概念上讲，它类似于数据框，某些操作（例如使用 `[ ]` 记法对表取子集）同样适用于 `GRanges`，但请记住，并非所有适用于数据框的操作都能用于 `GRanges` 对象。

```r
library(GenomicRanges)
gr=GRanges(seqnames=c("chr1","chr2","chr2"),
           ranges=IRanges(start=c(50,150,200),
                          end=c(100,200,300)),
           strand=c("+","-","-")
)
gr
```

```
## GRanges object with 3 ranges and 0 metadata columns:
##       seqnames    ranges strand
##          <Rle> <IRanges>  <Rle>
##   [1]     chr1    50-100      +
##   [2]     chr2   150-200      -
##   [3]     chr2   200-300      -
##   -------
##   seqinfo: 2 sequences from an unspecified genome; no seqlengths
```

```r
# subset like a data frame
gr[1:2,]
```

```
## GRanges object with 2 ranges and 0 metadata columns:
##       seqnames    ranges strand
##          <Rle> <IRanges>  <Rle>
##   [1]     chr1    50-100      +
##   [2]     chr2   150-200      -
##   -------
##   seqinfo: 2 sequences from an unspecified genome; no seqlengths
```

如你所见，它看起来有点像数据框。另外，请注意那个特殊的第二个参数 “ranges” 基本上包含了基因组区间的起始和结束位置。不过，你不能只给出起始和结束位置，实际上还必须提供另一个 `IRanges` 类的对象。不要为此感到困惑；`GRanges` 实际上依赖于另一个与它自身非常相似、名为 `IRanges` 的对象，你必须以 `IRanges` 对象的形式提供 “ranges” 参数。在最简单的形式下，只需向 `IRanges()` 函数提供起始和结束位置，就可以构造出一个 `IRanges` 对象。你可以把它理解为：构造 `GRanges` 对象时必须提供的一个东西。

`GRanges` 还可以包含关于基因组区间的其他信息，例如分数（score）、名称等。你可以在构造对象时提供这些额外信息，也可以稍后再添加。具体做法如下：

```r
gr=GRanges(seqnames=c("chr1","chr2","chr2"),
           ranges=IRanges(start=c(50,150,200),
                          end=c(100,200,300)),
           names=c("id1","id3","id2"),
           scores=c(100,90,50)
)
# or add it later (replaces the existing meta data)
mcols(gr)=DataFrame(name2=c("pax6","meis1","zic4"),
                    score2=c(1,2,3))

gr=GRanges(seqnames=c("chr1","chr2","chr2"),
           ranges=IRanges(start=c(50,150,200),
                          end=c(100,200,300)),
           names=c("id1","id3","id2"),
           scores=c(100,90,50)
)

# or appends to existing meta data
mcols(gr)=cbind(mcols(gr),
                          DataFrame(name2=c("pax6","meis1","zic4")) )
gr
```

```
## GRanges object with 3 ranges and 3 metadata columns:
##       seqnames    ranges strand |       names    scores       name2
##          <Rle> <IRanges>  <Rle> | <character> <numeric> <character>
##   [1]     chr1    50-100      * |         id1       100        pax6
##   [2]     chr2   150-200      * |         id3        90       meis1
##   [3]     chr2   200-300      * |         id2        50        zic4
##   -------
##   seqinfo: 2 sequences from an unspecified genome; no seqlengths
```

```r
# elementMetadata() and values() do the same things
elementMetadata(gr)
```

```
## DataFrame with 3 rows and 3 columns
##         names    scores       name2
##   <character> <numeric> <character>
## 1         id1       100        pax6
## 2         id3        90       meis1
## 3         id2        50        zic4
```

```r
values(gr)
```

```
## DataFrame with 3 rows and 3 columns
##         names    scores       name2
##   <character> <numeric> <character>
## 1         id1       100        pax6
## 2         id3        90       meis1
## 3         id2        50        zic4
```

```r
# you may also add metadata using the $ operator, as for data frames
gr$name3 = c("A","C", "B")
gr
```

```
## GRanges object with 3 ranges and 4 metadata columns:
##       seqnames    ranges strand |       names    scores       name2       name3
##          <Rle> <IRanges>  <Rle> | <character> <numeric> <character> <character>
##   [1]     chr1    50-100      * |         id1       100        pax6           A
##   [2]     chr2   150-200      * |         id3        90       meis1           C
##   [3]     chr2   200-300      * |         id2        50        zic4           B
##   -------
##   seqinfo: 2 sequences from an unspecified genome; no seqlengths
```

=== 将基因组区域作为 GRanges 对象读入 R
<getting-genomic-regions-into-r-as-granges-objects>
有多种方法可以把基因组特征读入 R 并创建 `GRanges` 对象。大多数基因组区间数据都以表格形式提供，其中包含区间位置的基本信息以及一些其他信息。我们已经在 #ref(<sec-Rintro>) 中展示了如何将 BED 文件读为数据框，现在我们将展示如何把它转换为 `GRanges` 对象。这只是其中一种做法，正文中稍后还会介绍更便捷的方法。

```r
# read CpGi data set
filePath=system.file("extdata",
                      "cpgi.hg19.chr21.bed",
                      package="compGenomRData")
cpgi.df = read.table(filePath, header = FALSE,
                     stringsAsFactors=FALSE) 
# remove chr names with "_"
cpgi.df =cpgi.df [grep("_",cpgi.df[,1],invert=TRUE),]

cpgi.gr=GRanges(seqnames=cpgi.df[,1],
                ranges=IRanges(start=cpgi.df[,2],
                              end=cpgi.df[,3]))
```

在读入 BED 文件之前或之后，你可能需要做一些预处理。下面是一个从包含 RefSeq 转录本位置的 BED 文件中获取转录起始位点的例子。

```r
# read refseq file
filePathRefseq=system.file("extdata",
                      "refseq.hg19.chr21.bed",
                      package="compGenomRData")


ref.df = read.table(filePathRefseq, header = FALSE,
                     stringsAsFactors=FALSE) 
ref.gr=GRanges(seqnames=ref.df[,1],
               ranges=IRanges(start=ref.df[,2],
                              end=ref.df[,3]),
               strand=ref.df[,6],name=ref.df[,4])
# get TSS
tss.gr=ref.gr
# end of the + strand genes must be equalized to start pos
end(tss.gr[strand(tss.gr)=="+",])  =start(tss.gr[strand(tss.gr)=="+",])
# startof the - strand genes must be equalized to end pos
start(tss.gr[strand(tss.gr)=="-",])=end(tss.gr[strand(tss.gr)=="-",])
# remove duplicated TSSes ie alternative transcripts
# this keeps the first instance and removes duplicates
tss.gr=tss.gr[!duplicated(tss.gr),]
```

从 BED 文件出发的另一种做法是使用 `genomation` 包中的 `readTranscriptfeatures()` 函数。该函数会自动完成上面代码块中描述的各个步骤。

将基因组特征作为文本文件读入并转换为 `GRanges` 并不是创建 `GRanges` 对象的唯一途径。借助 #link("http://www.bioconductor.org/packages/release/bioc/html/rtracklayer.html")[`rtracklayer`] 包，我们可以直接导入 BED 文件。}

```r
require(rtracklayer)

# we are reading a BED file, the path to the file
# is stored in filePathRefseq variable
import.bed(filePathRefseq)
```

接下来，我们将展示如何使用其他方法从在线数据库自动获取 `GRanges` 格式的数据。但并不是每个数据集都能使用这些方法，因此了解如何从纯文本文件读取数据也很有必要。我们将使用 `rtracklayer` 包从 UCSC Genome Browser 下载数据，并把 CpG 岛下载为 `GRanges` 对象。下面展示的 `rtracklayer` 工作流程使用起来就像 UCSC table browser 一样：你需要先选择所研究的物种，然后选择需要下载的数据集，最后将 UCSC 数据集或 track 下载为 `GRanges` 对象。

```r
require(rtracklayer)
session <- browserSession("UCSC",url = 'http://genome-euro.ucsc.edu/cgi-bin/')
genome(session) <- "mm9"
## choose CpG island track on chr12
query <- ucscTableQuery(session, track="CpG Islands",table="cpgIslandExt",
        range=GRangesForUCSCGenome("mm9", "chr12"))
## get the GRanges object for the track
track(query)
```

还有一个用于访问 Ensembl 数据库的接口，名为 #link("https://bioconductor.org/packages/release/bioc/html/biomaRt.html")[biomaRt]。} 这个包使你能够访问并导入 Ensembl 中包含的所有数据集。另一个类似的包是 #link("https://bioconductor.org/packages/release/bioc/html/AnnotationHub.html")[AnnotationHub]。} 这个包汇集了来自不同来源的多种数据集。使用 `AnnotationHub` 可以访问来自 UCSC 浏览器、Ensembl 浏览器的数据集，以及来自 ENCODE 和 Roadmap Epigenomics 等基因组学联盟的数据集。我们将在本章稍后提供使用 `Biomart` 包的示例。此外，`AnnotationHub` 包还在 #ref(<sec-chipseq>) 中被使用。

==== 常用文件格式及其读入 R 并转为表格的方法
<frequently-used-file-formats-and-how-to-read-them-into-r-as-a-table>
基因组学中有多种文件格式，但其中一些你会比其他格式更频繁地遇到。我们已经提到了其中几种。下面列出了各种文件以及能够将它们读入 R 并转为 `GRanges` 对象（或可强制转换为 `GRanges` 的对象）的函数。

#callout[
#set enum(numbering: "1)", start: 1)
+ #strong[BED]：这种格式由 UCSC 浏览器使用并推广，可以在单行中容纳多种信息，包括转录本的外显子/内含子结构。我们将在本章中使用 BED 文件。在最简单的形式下，BED 文件包含染色体名称，以及感兴趣的基因组特征的起始位置和结束位置。

  - `genomation::readBed()`
  - `genomation::readTranscriptFeatures()` 适合从 BED12 文件中提取内含子/外显子/启动子
  - `rtracklayer::import.bed()`

+ #strong[GFF]：GFF 格式是一种类似于 BED 的基因组特征表格文本格式。不过，它比 BED 更灵活，这有时也使其更难解析。许多基因注释文件都采用这种格式。

  - `genomation::gffToGranges()`
  - `rtracklayer::impot.gff()`

+ #strong[BAM/SAM]：BAM 格式是一种经过压缩和索引的表格文件格式，专为比对后的测序读段设计。SAM 是 BAM 文件的未压缩版本。我们将在本章中涉及 BAM 文件。未压缩的 SAM 文件在本质上类似于 BED 文件，包含基本的染色体位置信息，外加与比对质量或其他相关信息有关的额外列。我们将在本章稍后详细介绍这种格式。

  - `GenomicAlignments::readGAlignments`
  - `Rsamtools::scanBam` 返回一个数据框，其中包含来自 SAM/BAM 文件的各列。

+ #strong[BigWig]：这种格式用于存储与基因组区间相关联的分数。它是一种索引格式。与 BAM 类似，这使得查询更加方便，并且只需将文件中必要的部分载入内存即可。

  - `rtracklayer::import.bw()`

+ #strong[通用文本文件]：指任何包含染色体、起始和结束坐标这一最基本信息的文本文件。

  - `genomation::readGeneric()`

+ #strong[Tabix/Bcf]：这些是类似于 BAM 的经过索引和压缩的表格文件格式。以下函数返回的是列表而非表格数据结构。这些格式主要用于存储基因组变异（variation）数据，例如 SNP 和 indel。

  - `Rsamtools::scanTabix`
  - `Rsamtools::scanBcf`
]

=== 寻找与另一组区域重叠/不重叠的区域
<finding-regions-that-dodo-not-overlap-with-another-set-of-regions>
这是基因组学中最常见的任务之一。通常，你手头有一组感兴趣的区域，想看看它们是否与另一组区域重叠，或者有多少区域发生了重叠。一个典型的例子是通过 #link("http://en.wikipedia.org/wiki/ChIP-sequencing")[ChIP-seq] 实验确定的转录因子结合位点。我们将在 #ref(<sec-chipseq>) 中更详细地介绍 ChIP-seq。不过，在这类实验及其后续分析中，最终得到的通常是被转录因子结合的基因组区域。接下来一个标准的问题就是用启动子、外显子、内含子和/或 CpG 岛等对基因调控十分重要的基因组注释来标注这些结合位点。下面演示如何利用 CpG 岛对转录因子结合位点进行注释。首先，我们将获取与 CpG 岛重叠的结合位点子集。在本例中，结合位点就是 ChIP-seq peak。

在下面的代码片段中，我们使用 `genomation::readBroadPeak()` 函数读取 ChIP-seq 分析的输出文件。该函数会直接输出一个 `GRanges` 对象。这些输出文件与 BED 文件类似，其中以表格形式写出了预测结合位点的位置，并带有一些与分析相关的分数和/或 P 值。读取文件之后，我们就可以用 `subsetByoverlaps()` 函数找出与 CpG 岛重叠的 peak 子集。

```r
library(genomation)
filePathPeaks=system.file("extdata",   
              "wgEncodeHaibTfbsGm12878Sp1Pcr1xPkRep1.broadPeak.gz",
                      package="compGenomRData")

# read the peaks from a bed file
pk1.gr=readBroadPeak(filePathPeaks)

# get the peaks that overlap with CpG islands
subsetByOverlaps(pk1.gr,cpgi.gr)
```

```
## GRanges object with 44 ranges and 5 metadata columns:
##        seqnames            ranges strand |        name     score signalValue
##           <Rle>         <IRanges>  <Rle> | <character> <integer>   <numeric>
##    [1]    chr21   9825360-9826582      * |   peak14562        56      183.11
##    [2]    chr21   9968469-9968984      * |   peak14593       947     3064.92
##    [3]    chr21 15755368-15755956      * |   peak14828        90      291.90
##    [4]    chr21 19191579-19192525      * |   peak14840       290      940.03
##    [5]    chr21 26979619-26980048      * |   peak14854        32      104.67
##    ...      ...               ...    ... .         ...       ...         ...
##   [40]    chr21 46237464-46237809      * |   peak15034        32      106.36
##   [41]    chr21 46707702-46708084      * |   peak15037        67      217.02
##   [42]    chr21 46961552-46961875      * |   peak15039        38      124.31
##   [43]    chr21 47743587-47744125      * |   peak15050       353     1141.58
##   [44]    chr21 47878412-47878891      * |   peak15052       104      338.78
##           pvalue    qvalue
##        <integer> <integer>
##    [1]        -1        -1
##    [2]        -1        -1
##    [3]        -1        -1
##    [4]        -1        -1
##    [5]        -1        -1
##    ...       ...       ...
##   [40]        -1        -1
##   [41]        -1        -1
##   [42]        -1        -1
##   [43]        -1        -1
##   [44]        -1        -1
##   -------
##   seqinfo: 23 sequences from an unspecified genome; no seqlengths
```

对于每个 CpG 岛，我们可以用 `GenomicRanges::countOverlaps()` 统计与给定 CpG 岛重叠的 peak 数量。

```r
counts=countOverlaps(pk1.gr,cpgi.gr)
head(counts)
```

```
## [1] 0 0 0 0 0 0
```

`GenomicRanges::findOverlaps()` 函数可用于查看 peak 与 CpG 岛之间的一对一重叠情况。它返回一个矩阵，显示哪个 peak 与哪个 CpG 岛重叠。

```r
findOverlaps(pk1.gr,cpgi.gr)
```

```
## Hits object with 45 hits and 0 metadata columns:
##        queryHits subjectHits
##        <integer>   <integer>
##    [1]     14562           1
##    [2]     14593           3
##    [3]     14828           8
##    [4]     14840          13
##    [5]     14854          16
##    ...       ...         ...
##   [41]     15034         155
##   [42]     15037         166
##   [43]     15039         176
##   [44]     15050         192
##   [45]     15052         200
##   -------
##   queryLength: 26121 / subjectLength: 205
```

另一个有意思的分析是考察每个 peak 到最近 CpG 岛的距离。此外，仅仅找出最近的 CpG 岛本身也可能很有意义。很多时候，你需要找到与感兴趣区域最近的 TSS 或基因，下面的代码利用 `nearest()` 和 `distanceToNearest()` 函数就能方便地做到这一点，所得图形如 #ref(<fig-findNearest>) 所示。

```r
# find nearest CpGi to each TSS
n.ind=nearest(pk1.gr,cpgi.gr)
# get distance to nearest
dists=distanceToNearest(pk1.gr,cpgi.gr,select="arbitrary")
dists
```

```
## Hits object with 620 hits and 1 metadata column:
##         queryHits subjectHits |  distance
##         <integer>   <integer> | <integer>
##     [1]     14440           1 |    384188
##     [2]     14441           1 |    382968
##     [3]     14442           1 |    381052
##     [4]     14443           1 |    379311
##     [5]     14444           1 |    376978
##     ...       ...         ... .       ...
##   [616]     15055         205 |     26212
##   [617]     15056         205 |     27402
##   [618]     15057         205 |     30468
##   [619]     15058         205 |     31611
##   [620]     15059         205 |     34090
##   -------
##   queryLength: 26121 / subjectLength: 205
```

```r
# histogram of the distances to nearest TSS
dist2plot=mcols(dists)[,1]
hist(log10(dist2plot),xlab="log10(dist to nearest TSS)",
     main="Distances")
```

#figure(image("../figures/findNearest-1.png", width: 50.0%),
  caption: [     CpG 岛到最近 TSS 的距离直方图。   ]
)
<fig-findNearest>

== 处理已比对的高通量测序读段
<dealing-with-mapped-high-throughput-sequencing-reads>
来自测序仪的读段通常会先经过预处理，然后借助专门的生物信息学工具比对到基因组上。我们已在 #ref(<sec-processingReads>) 中介绍了一般读段处理、质量检查和比对方法的细节。本节将处理已比对的读段。由于每条已比对的读段在基因组上都有起始和终止位置，因此可以把已比对的读段看作存储在文件中的基因组区间。比对之后，下一个任务就是量化这些比对读段在感兴趣区域中的富集程度。你可能想统计有多少读段与你感兴趣的启动子集合重叠，或者想量化 RNA-seq 读段与外显子的重叠情况。这与前面介绍过的基因组区间操作类似。如果你能把所有比对结果都读入内存并创建一个 `GRanges` 对象，就可以应用前面描述的操作。然而，大多数时候我们无法把所有已比对的读段都读入内存，因此必须使用专门的工具来查询和量化给定区域集合上的比对结果。最常见的比对格式之一是 SAM/BAM 格式，大多数比对软件都会输出 SAM/BAM 格式，或者你也可以把自己的特定比对格式转换为 SAM/BAM 格式。BAM 格式是人类可读的 SAM 格式的二进制版本。SAM 格式包含若干特定的列，其中记录了比对的各种信息，如错配、质量值等（SAM 格式规范见 \[http:\/\/samtools.sourceforge.net/SAM1.pdf\]）。

=== 统计一组区域上的已比对读段数
<counting-mapped-reads-for-a-set-of-regions>
`Rsamtools` 包提供了查询 BAM 文件的函数}。第一个示例中我们要用的函数是 `countBam()`，它以 BAM 文件和 param 参数作为输入。`param` 参数接受一个 `ScanBamParam` 对象。该对象通过 `ScanBamParam()` 实例化，其中包含扫描 BAM 文件所需的参数。下面的示例很简单，其中 `ScanBamParam()` 只包含感兴趣的区域，即 chr21 上的启动子。

```r
promoter.gr=tss.gr
start(promoter.gr)=start(promoter.gr)-1000
end(promoter.gr)  =end(promoter.gr)+1000
promoter.gr=promoter.gr[seqnames(promoter.gr)=="chr21"]

library(Rsamtools)
bamfilePath=system.file("extdata",
            "wgEncodeHaibTfbsGm12878Sp1Pcr1xAlnRep1.chr21.bam",
                      package="compGenomRData")

# get reads for regions of interest from the bam file
param <- ScanBamParam(which=promoter.gr)
counts=countBam(bamfilePath, param=param)
```

另外，也可以使用 `GenomicAlignments` 包（此时它依赖于 `Rsamtools` 包）读入已比对的读段。}

```r
library(GenomicAlignments)
alns <- readGAlignments(bamfilePath, param=param)
```

== 处理基因组上的连续分数
<dealing-with-continuous-scores-over-the-genome>
大多数高通量数据都可以看作基因组碱基上的连续分数。对于 RNA-seq 或 ChIP-seq 实验，数据可以表示为每个基因组碱基位置上的读段覆盖度值。此外，其他信息（不一定来自高通量实验）也可以用这种方式表示。每个碱基的 GC 含量和保守性分数就是可以用基因组上的分数来表示的其他数据集的典型例子。这类数据可以存储为普通文本文件，也可以采用特殊格式，例如 UCSC 的 Wig 格式（wiggle 的缩写），或者 bigWig 格式——它是 wig 文件的带索引二进制格式。bigWig 格式非常适合存储覆盖基因组很大一部分且分数各不相同的数据，因为与含有相同信息的普通文本文件相比，这种文件要小得多，而且由于带有索引，查询起来也更加方便。

在 R/Bioconductor 中，连续数据还可以用一种压缩格式来表示，称为 Rle 向量（run-length encoded vector，游程编码向量）。与普通向量相比，它在内存方面表现更佳，因为连续重复的值在 Rle 向量中只需表示为一个值（见 #ref(<fig-Rle>)）。

#figure(image("../figures/Rle_demo.png", width: 100.0%),
  caption: [     Rle 编码示意图。   ]
)
<fig-Rle>

通常，对于全基因组数据，你会有一个 `RleList` 对象，它是一个按染色体存放 Rle 向量的列表。你可以通过读入测序读段并调用 `GenomicRanges` 包中的 `coverage()` 函数来获得这样的向量。让我们在上面的数据集上试一试。}

```r
covs=coverage(alns) # get coverage vectors
covs
```

```
## RleList of length 24
## $chr1
## integer-Rle of length 249250621 with 1 run
##   Lengths: 249250621
##   Values :         0
## 
## $chr2
## integer-Rle of length 243199373 with 1 run
##   Lengths: 243199373
##   Values :         0
## 
## $chr3
## integer-Rle of length 198022430 with 1 run
##   Lengths: 198022430
##   Values :         0
## 
## $chr4
## integer-Rle of length 191154276 with 1 run
##   Lengths: 191154276
##   Values :         0
## 
## $chr5
## integer-Rle of length 180915260 with 1 run
##   Lengths: 180915260
##   Values :         0
## 
## ...
## <19 more elements>
```

另外，你也可以直接从 BAM 文件中获取覆盖度。下面，我们直接从 BAM 文件中获取之前定义的启动子的覆盖度。

```r
covs=coverage(bamfilePath, param=param) # get coverage vectors
```

如前所述，存储得分数据最常用的方式之一是 wig 或 bigWig 格式。ENCODE 项目的大部分数据都可以以 bigWig 格式下载。此外，保守性得分（conservation scores）也可以以 wig/bigWig 格式下载。你可以使用 `rtracklayer` 包中的 `import()` 函数将 bigWig 文件导入 R。不过，一般不建议像处理 BAM 文件那样把整个 bigWig 文件读入内存。通常，你只关心基因组的一小部分区域，例如启动子、外显子等。因此最好的做法是先提取这些区域的数据并将其读入内存，而不是读入整个文件。下面我们只读取启动子上碱基对应的 bigWig 文件数据。该操作返回一个 `GRanges` 对象，其中的 score 列给出了每个基因组区域在 bigWig 文件中的得分。

```r
library(rtracklayer)

# File from ENCODE ChIP-seq tracks
bwFile=system.file("extdata",
                      "wgEncodeHaibTfbsA549.chr21.bw",
                      package="compGenomRData")
bw.gr=import(bwFile, which=promoter.gr) # get coverage vectors
bw.gr
```

```
## GRanges object with 9205 ranges and 1 metadata column:
##          seqnames            ranges strand |     score
##             <Rle>         <IRanges>  <Rle> | <numeric>
##      [1]    chr21   9825456-9825457      * |         1
##      [2]    chr21   9825458-9825464      * |         2
##      [3]    chr21   9825465-9825466      * |         4
##      [4]    chr21   9825467-9825470      * |         5
##      [5]    chr21           9825471      * |         6
##      ...      ...               ...    ... .       ...
##   [9201]    chr21 48055809-48055856      * |         2
##   [9202]    chr21 48055857-48055858      * |         1
##   [9203]    chr21 48055872-48055921      * |         1
##   [9204]    chr21 48055944-48055993      * |         1
##   [9205]    chr21 48056069-48056118      * |         1
##   -------
##   seqinfo: 1 sequence from an unspecified genome
```

接下来，我们可以使用 `coverage()` 函数从 `GRanges` 创建一个 `RleList` 对象。

```r
cov.bw=coverage(bw.gr,weight = "score")

# or get this directly from
cov.bw=import(bwFile, which=promoter.gr,as = "RleList")
```

=== 提取 Rle 和 RleList 对象的子段
<extracting-subsections-of-rle-and-rlelist-objects>
我们经常需要提取 Rle 向量或 `RleList` 对象的子段。这样做是为了将这些子段可视化，或从中获取一些统计量。例如，我们可能想了解感兴趣区域每个碱基的平均覆盖度。为此，我们必须从 `RleList` 对象中提取这些区域，然后应用汇总统计。下面我们展示如何提取 `RleList` 对象的子段。我们将从 ChIP-seq 读段覆盖度 `RleList` 中提取启动子区域。随后，我们将绘制其中一个启动子的覆盖度值。

```r
myViews=Views(cov.bw,as(promoter.gr,"IRangesList")) # get subsets of coverage
# there is a views object for each chromosome
myViews
```

```
## RleViewsList object of length 1:
## $chr21
## Views on a 48129895-length Rle subject
## 
## views:
##          start      end width
##   [1] 42218039 42220039  2001 [2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [2] 17441841 17443841  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [3] 17565698 17567698  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [4] 30395937 30397937  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [5] 27542138 27544138  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 1 1 1 ...]
##   [6] 27511708 27513708  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [7] 32930290 32932290  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [8] 27542446 27544446  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [9] 28338439 28340439  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   ...      ...      ...   ... ...
## [370] 47517032 47519032  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [371] 47648157 47650157  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [372] 47603373 47605373  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [373] 47647738 47649738  2001 [2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 ...]
## [374] 47704236 47706236  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [375] 47742785 47744785  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [376] 47881383 47883383  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [377] 48054506 48056506  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [378] 48024035 48026035  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
```

```r
myViews[[1]]
```

```
## Views on a 48129895-length Rle subject
## 
## views:
##          start      end width
##   [1] 42218039 42220039  2001 [2 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [2] 17441841 17443841  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [3] 17565698 17567698  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [4] 30395937 30397937  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [5] 27542138 27544138  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 2 2 2 2 2 1 1 1 ...]
##   [6] 27511708 27513708  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [7] 32930290 32932290  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [8] 27542446 27544446  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   [9] 28338439 28340439  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
##   ...      ...      ...   ... ...
## [370] 47517032 47519032  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [371] 47648157 47650157  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [372] 47603373 47605373  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [373] 47647738 47649738  2001 [2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 1 2 ...]
## [374] 47704236 47706236  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [375] 47742785 47744785  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [376] 47881383 47883383  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
## [377] 48054506 48056506  2001 [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 ...]
## [378] 48024035 48026035  2001 [1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 ...]
```

```r
# get the coverage vector from the 5th view and plot
plot(myViews[[1]][[5]],type="l")
```

#figure(image("../figures/getViews-1.png", width: 50.0%),
  caption: [     通过 Views() 函数从 RleList 中提取的覆盖度向量被绘制为折线图。   ]
)
<fig-getViews>

接下来，我们使用作用于 `Views` 对象的汇总函数，计算各启动子每个碱基的平均覆盖度。

```r
# get the mean of the views
head(
  viewMeans(myViews[[1]])
)
```

```
## [1] 0.2258871 0.3498251 1.2243878 0.4997501 2.0904548 0.6996502
```

```r
# get the max of the views
head(
  viewMaxs(myViews[[1]])
)
```

```
## [1]  2  4 12  4 21  6
```

== 携带更多信息的基因组区间：SummarizedExperiment 类
<genomic-intervals-with-more-information-summarizedexperiment-class>
如前所见，基因组区间主要可以保存在一个 `GRanges` 对象中。它还可以包含与每个区间关联的额外列，你可以在其中保存诸如读段计数或与该区间相关的其他得分等信息。然而，基因组数据往往具有多个层次。使用 `GRanges` 时，你可以拥有一个与区间关联的表格，但如果有很多个表格，而且每个表格都有与之关联的元数据，该怎么办？此外，行和列还可能带有行名或列名无法容纳的额外注释。对于这些情况，`SummarizedExperiment` 类是理想的选择。它可以保存与每个基因组区间关联的多层次表格数据，以及与行和列关联的元数据，或与每个表格关联的元数据。例如，与 `SummarizedExperiment` 对象关联的基因组区间可以是基因位置，而每个表格数据结构可以是时间进程实验中的 RNA-seq 读段计数。每个表格可以代表实验所处的不同条件。`SummarizedExperiment` 类的结构在下图（#ref(<fig-SumExpOv>) ）中做了概述。

#figure(image("../figures/Summarized.Experiment.png", width: 100.0%),
  caption: [     SummarizedExperiment 类及其函数概览。改编自 SummarizedExperiment 包的 vignette 文档。   ]
)
<fig-SumExpOv>

=== 创建 SummarizedExperiment 对象
<create-a-summarizedexperiment-object>
这里我们展示如何创建一个基本的 `SummarizedExperiment` 对象。我们首先创建一个读段计数矩阵，该矩阵代表来自不同时间点的一系列 RNA-seq 实验的读段计数。随后，我们创建一个 `GRanges` 对象来表示基因的位置，并创建一个用于列注释的表格，其中包含各列的名称以及我们想要表示的其他任何取值。最后，我们将把这些部分组合起来，创建一个 `SummarizedExperiment` 对象。

```r
# simulate an RNA-seq read counts table
nrows <- 200
ncols <- 6
counts <- matrix(runif(nrows * ncols, 1, 1e4), nrows)

# create gene locations
rowRanges <- GRanges(rep(c("chr1", "chr2"), c(50, 150)),
                     IRanges(floor(runif(200, 1e5, 1e6)), width=100),
                     strand=sample(c("+", "-"), 200, TRUE),
                     feature_id=paste0("gene", 1:200))

# create table for the columns
colData <- DataFrame(timepoint=1:6,
                     row.names=LETTERS[1:6])


# create SummarizedExperiment object
se=SummarizedExperiment(assays=list(counts=counts),
                     rowRanges=rowRanges, colData=colData)

se
```

```
## class: RangedSummarizedExperiment 
## dim: 200 6 
## metadata(0):
## assays(1): counts
## rownames: NULL
## rowData names(1): feature_id
## colnames(6): A B ... E F
## colData names(1): timepoint
```

=== 对 SummarizedExperiment 对象取子集并进行操作
<subset-and-manipulate-the-summarizedexperiment-object>
现在我们有了一个 `SummarizedExperiment` 对象，可以对其进行取子集操作，并提取或修改其中的部分内容。

==== 提取对象的部分内容
<extracting-parts-of-the-object>
`colData()` 和 `rowData()` 分别提取与列关联的表格和与行关联的表格。`metaData()` 则在存在关联表格时提取元数据表格。

```r
colData(se) # extract column associated data
```

```
## DataFrame with 6 rows and 1 column
##   timepoint
##   <integer>
## A         1
## B         2
## C         3
## D         4
## E         5
## F         6
```

```r
rowData(se) # extrac row associated data
```

```
## DataFrame with 200 rows and 1 column
##      feature_id
##     <character>
## 1         gene1
## 2         gene2
## 3         gene3
## 4         gene4
## 5         gene5
## ...         ...
## 196     gene196
## 197     gene197
## 198     gene198
## 199     gene199
## 200     gene200
```

要提取包含读段计数等我们所关注取值的主表格（可能有一个或多个），我们必须使用 `assays()` 函数。该函数会返回一个列表，其中包含与该对象关联的 `DataFrame` 对象。

```r
assays(se) # extract list of assays
```

```
## List of length 1
## names(1): counts
```

你可以使用带 `$` 或 `[]` 记法的名称从列表中提取特定的表。

```r
assays(se)$counts # get the table named "counts"

assays(se)[[1]] # get the first table
```

==== 取子集
<subsetting>
使用 `[ ]` 记法进行取子集非常简单，这与我们对数据框或矩阵取子集的方式类似。

```r
# subset the first five transcripts and first three samples
se[1:5, 1:3]
```

```
## class: RangedSummarizedExperiment 
## dim: 5 3 
## metadata(0):
## assays(1): counts
## rownames: NULL
## rowData names(1): feature_id
## colnames(3): A B C
## colData names(1): timepoint
```

还可以使用 `$` 运算符基于 `colData()` 列来取子集。你可以提取特定的样本，或者在我们的例子中提取特定的时间点。

```r
se[, se$timepoint == 1]
```

此外，由于 `SummarizedExperiment` 对象是功能增强版的 `GRanges` 对象，它们支持所有作用于 `GRanges` 对象的 `findOverlaps()` 方法及相关函数。

```r
# Subset for only rows which are in chr1:100,000-1,100,000 
roi <- GRanges(seqnames="chr1", ranges=100000:1100000)
subsetByOverlaps(se, roi)
```

```
## class: RangedSummarizedExperiment 
## dim: 50 6 
## metadata(0):
## assays(1): counts
## rownames: NULL
## rowData names(1): feature_id
## colnames(6): A B ... E F
## colData names(1): timepoint
```

== 基因组区间的可视化与汇总
<visualizing-and-summarizing-genomic-intervals>
数据整合与可视化是基因组数据分析的基石。下面我们将展示整合和可视化基因组区间的不同方法。这些方法可用于以特定位点或多位点的方式可视化大量数据。

=== 在感兴趣的位点上可视化区间
<visualizing-intervals-on-a-locus-of-interest>
很多时候，我们会关注某个特定的基因组位点，并尝试在该位点上可视化不同的基因组数据集。这类似于在基因组浏览器中查看数据。下面我们将使用 `Gviz` 包来展示基因、CpG 岛以及来自 ChIP-seq 实验的读段覆盖度。对于 `Gviz` 包，我们首先需要设置要显示的 track。track 可以是多种格式：既可以是 R 对象，例如 `IRanges`、`GRanges` 和 `data.frame`，也可以是 bigWig、BED 和 BAM 等平面文件格式。设置好 track 之后，我们可以用 `plotTracks` 函数将其显示出来，所得图形见 #ref(<fig-GvizExchp6>)。

```r
library(Gviz)
# set tracks to display

# set CpG island track
cpgi.track=AnnotationTrack(cpgi.gr,
                           name = "CpG")

# set gene track
# we will get this from EBI Biomart webservice
gene.track <- BiomartGeneRegionTrack(genome = "hg19",
                                    chromosome = "chr21", 
                                    start = 27698681, end = 28083310,
                                    name = "ENSEMBL")


# set track for ChIP-seq coverage
chipseqFile=system.file("extdata",
                      "wgEncodeHaibTfbsA549.chr21.bw",
                      package="compGenomRData")
cov.track=DataTrack(chipseqFile,type = "l",
                    name="coverage")
  
# call the display function plotTracks
track.list=list(cpgi.track,gene.track,cov.track)
plotTracks(track.list,from=27698681,to=28083310,chromsome="chr21")
```

#figure(image("../figures/GvizExchp6-1.png", width: 50.0%),
  caption: [     使用 Gviz 函数可视化的基因组数据 track。   ]
)
<fig-GvizExchp6>

=== 多个位点上基因组区间的汇总
<summaries-of-genomic-intervals-on-multiple-loci>
一次只查看一个区域可能效率低下。我们可以在数千个感兴趣的区域上汇总不同的数据集，并识别其中的模式。这些汇总可以涵盖不同的数据类型，例如基序、读段覆盖度以及与基因组区间相关的其他分数。`genomation` 包可以进行这类汇总，并帮助识别数据集中的模式。这些数据集可以包含不同种类的信息，并且可以使用多种文件类型，例如 BED、GFF、BAM 和 bigWig。我们将查看来自 H1 胚胎干细胞系的 H3K4me3 ChIP-seq 和 DNAse-seq 信号。H3K4me3 通常与启动子相关，而 DNAse-seq 信号高的区域则与可及性区域相关，即主要是调控区域。我们将在人类 hg19 组装版本 20 号染色体上基因的转录起始位点（TSS）周围汇总这些数据集。我们首先读取基因，并提取 TSS 上下游各 500 bp 的区域。然后，我们为这些区域创建一个 ChIP-seq 分数矩阵，其中每一行代表某个特定 TSS 周围的区域，每一列则是每个碱基的分数。接着，我们将绘制 20 号染色体上基因 TSS 周围的平均富集值。

```r
# get transcription start sites on chr20
library(genomation)
transcriptFile=system.file("extdata",
                      "refseq.hg19.chr20.bed",
                      package="compGenomRData")
feat=readTranscriptFeatures(transcriptFile,
                            remove.unusual = TRUE,
                            up.flank = 500, down.flank = 500)
prom=feat$promoters # get promoters from the features


# get for H3K4me3 values around TSSes
# we use strand.aware=TRUE so - strands will
# be reversed
H3K4me3File=system.file("extdata",
                      "H1.ESC.H3K4me3.chr20.bw",
                      package="compGenomRData")
sm=ScoreMatrix(H3K4me3File,prom,
               type="bigWig",strand.aware = TRUE)


# look for the average enrichment
plotMeta(sm, profile.names = "H3K4me3", xcoords = c(-500,500),
         ylab="H3K4me3 enrichment",dispersion = "se",
         xlab="bases around TSS")
```

#figure(image("../figures/metaRegionchp6-1.png", width: 50.0%),
  caption: [     使用 genomation 绘制的 meta-region 图。   ]
)
<fig-metaRegionchp6>

所得图形见 #ref(<fig-metaRegionchp6>)。我们看到的模式符合预期：在 TSS 附近有一个低谷，而 TSS 下游的信号更强。

我们还可以绘制热图，其中每一行代表 TSS 周围的一个区域，并按富集程度进行颜色编码。这不仅能像 meta-region 图那样展示总体模式，还能告诉我们有多少区域呈现出这种模式。下面所示的 `heatMatrix()` 函数即可实现这一目的，所得热图见 #ref(<fig-heatmatrix1Chp6>)。

```r
heatMatrix(sm,order=TRUE,xcoords = c(-500,500),
           xlab="bases around TSS")
```

#figure(image("../figures/heatmatrix1Chp6-1.png", width: 50.0%),
  caption: [     TSS 周围 H3K4me2 富集程度的热图。   ]
)
<fig-heatmatrix1Chp6>

在这里我们看到，大约一半的区域没有任何信号。此外，我们之前观察到的多峰分布似乎更为复杂：某些区域在 TSS 两侧都有信号，而另一些区域的信号则主要位于下游一侧。

通常情况下，实验不会只有一个，我们也可以整合来自公共数据库的数据集。在这种情况下，我们可以观察不同信号在我们感兴趣的区域中呈现的样子。现在，我们还将使用 DNAse-seq 数据，用我们的数据集创建一个矩阵列表，并绘制两个数据集信号的平均分布图。所得的 meta-region 图见 #ref(<fig-heatmatrixlistchp6>)。

```r
DNAseFile=system.file("extdata",
                      "H1.ESC.dnase.chr20.bw",
                      package="compGenomRData")

sml=ScoreMatrixList(c(H3K4me3=H3K4me3File,
                      DNAse=DNAseFile),prom,
                      type="bigWig",strand.aware = TRUE)
plotMeta(sml)
```

#figure(image("../figures/heatmatrixlistchp6-1.png", width: 50.0%),
  caption: [     DNAse 与 H3K4me3 ChIP-seq 的平均 profile。   ]
)
<fig-heatmatrixlistchp6>

现在我们应该并排查看这些热图，并且还应根据行的相似性对行进行聚类。由于列表中包含多个 `ScoreMatrix` 对象，我们将使用 `multiHeatMatrix`。在本例中，我们还会使用 `winsorize` 参数来限制极端值，所有高于第 95 百分位数的得分都会被压缩为第 95 百分位数的值。此外，`heatMatrix` 和 `multiHeatMatrix` 可以对行进行聚类。下面我们将使用包含 3 个簇的 k-means 聚类。

```r
set.seed(1029)
multiHeatMatrix(sml,order=TRUE,xcoords = c(-500,500),
                xlab="bases around TSS",winsorize = c(0,95),
                matrix.main = c("H3K4me3","DNAse"),
                column.scale=TRUE,
                clustfun=function(x) kmeans(x, centers=3)$cluster)
```

#figure(image("../figures/multiHeatMatrix-1.png", width: 40.0%),
  caption: [     H3K4me3 与 DNAse 数据的热图。   ]
)
<fig-multiHeatMatrix>

得到的热图如 #ref(<fig-multiHeatMatrix>) 所示。这些图揭示出与我们之前观察到的不同的情况。几乎一半的启动子在 DNAse 或 H3K4me3 上都没有信号；这些区域可能不活跃，其关联基因也不表达。对于具有 H3K4me3 信号的区域，存在两种主要模式：一种模式中 TSS 的下游和上游都富集，而另一种模式中主要是 TSS 的下游富集。

=== 绘制核型图和 circos 图
<making-karyograms-and-circos-plots>
染色体核型图和 circos 图有利于在整个基因组或感兴趣的染色体上展示数据，尽管在这些大区域上能展示的信息通常并不十分清晰，肉眼只能辨别出较大的趋势，例如大区域或全基因组范围内的甲基化丢失。下面我们展示如何使用 `ggbio` 包进行绘图。该包的语法与 base graphics 略有不同，其语法遵循“图形语法”的逻辑，依赖于我们在 #ref(<sec-Rintro>) 中介绍的 `ggplot2` 包。这是一种解构式的绘图思维方式：你先加入数据，然后应用映射和变换，最终得到输出结果。在 `ggbio` 中，事情相对简单，因为一个高层函数 `autoplot` 能够识别大多数数据类型并猜测最合适的绘图类型。你可以通过应用低层函数来改变其行为。我们首先获取染色体的尺寸并创建一个核型图模板。空的核型图如 #ref(<fig-karyo1>) 所示。

```r
library(ggbio)
data(ideoCyto, package = "biovizBase")
p <- autoplot(seqinfo(ideoCyto$hg19), layout = "karyogram")
p
```

#figure(image("../figures/karyo1-1.png", width: 50.0%),
  caption: [     核型图示例。   ]
)
<fig-karyo1>

接下来，我们想在这个核型图上绘制 CpG 岛。我们只需通过 `layout_karyogram()` 函数添加一个图层即可。得到的核型图如 #ref(<fig-karyo2>) 所示。

```r
# read CpG islands from a generic text file

CpGiFile=filePath=system.file("extdata",
                      "CpGi.hg19.table.txt",
                      package="compGenomRData")
cpgi.gr=genomation::readGeneric(CpGiFile, 
            chr = 1, start = 2, end = 3,header=TRUE, 
          keep.all.metadata =TRUE,remove.unusual=TRUE )

p + layout_karyogram(cpgi.gr)
```

#figure(image("../figures/karyo2-1.png", width: 50.0%),
  caption: [     人类基因组上 CpG 岛的核型图。   ]
)
<fig-karyo2>

接下来，我们想在染色体上绘制一些数据。这可以是 ChIP-seq 信号或基因组上的任何其他信号；我们将使用之前读取的数据集中的 CpG 岛得分。我们将绘制与数据集中 "obsExp" 列成比例的点。我们使用 `ylim` 参数来压缩染色体矩形并在其上绘图。`aes` 参数定义了数据如何映射到几何图形。在本例中，该参数表示这些点的 x 坐标来自 CpG 岛的起始位置，y 坐标来自 CpG 岛的 obsExp 得分。得到的核型图如 #ref(<fig-karyoCpG>) 所示。

```r
p + layout_karyogram(cpgi.gr, aes(x= start, y = obsExp),
                     geom="point",
                     ylim = c(2,50), color = "red",
                     size=0.1,rect.height=1)
```

#figure(image("../figures/karyoCpG-1.png", width: 50.0%),
  caption: [     人类基因组上 CpG 岛及其观测/期望得分的核型图。   ]
)
<fig-karyoCpG>

另一种在染色体上展示区域或定量信号的方式是 circos 图。这是一类环形图，通常用于展示染色体重排，但也可用于展示信号。`ggbio` 包可以生成各种类型的 circos 图。下面我们将以 CpG 岛得分为例展示其用法，得到的图如 #ref(<fig-circosCpG>) 所示。

```r
# set the chromsome in a circle
# color set to white to look transparent 
p <- ggplot() + layout_circle(ideoCyto$hg19, geom = "ideo", fill = "white",
                              colour="white",cytoband = TRUE,
                              radius = 39, trackWidth = 2)
# plot the scores as points   
p <- p + layout_circle(cpgi.gr, geom = "point", grid=TRUE,
                           size = 0.01, aes(y = obsExp),color="red",
                       radius = 42, trackWidth = 10)
# set the chromosome names
p <- p + layout_circle(as(seqinfo(ideoCyto$hg19),"GRanges"), 
                       geom = "text", aes(label = seqnames), 
                      vjust = 0, radius = 55, trackWidth = 7,
                      size=3) 

# display the plot
p
```

#figure(image("../figures/circosCpG-1.png", width: 50.0%),
  caption: [     CpG 岛得分的 circos 图。   ]
)
<fig-circosCpG>

== 习题
<exercises>
习题所需的数据位于 `compGenomRData` 包中。

运行以下命令查看数据文件。

```
dir(system.file("extdata",
             package="compGenomRData"))
```

完成习题需要用到其中的一些文件。

=== 使用 `GenomicRanges` 包对基因组区间进行操作
<operations-on-genomic-intervals-with-the-genomicranges-package>
+ 使用下表中的信息创建一个 `GRanges` 对象：\[难度：#strong[初级]\]

#figure(
  align(center)[#table(
    columns: 5,
    align: (left,left,left,left,left,),
    table.header([chr], [start], [end], [strand], [score],),
    table.hline(),
    [chr1], [10000], [10300], [+], [10],
    [chr1], [11100], [11500], [-], [20],
    [chr2], [20000], [20030], [+], [15],
  )]
  , kind: table
  )

#callout[
#set enum(numbering: "1.", start: 2)
+ 在你创建的 `GRanges` 对象上使用 `start()`、`end()`、`strand()`、`seqnames()` 和 `width()` 函数，弄清楚它们在做什么。你能从 `GRanges` 对象中获取仅位于 + 链上的区间组成的子集吗？如果能做到，再试着获取位于 chr1 上的区间。#emph[提示：]`GRanges` 对象可以像数据框一样，使用 `[ ]` 运算符取子集，但可能需要在 `[]` 中使用 `start()`、`end()` 和 `strand()`、`seqnames()`。\[难度：#strong[初级/中级]\]

+ 使用 `rtracklayer` 函数从 UCSC 浏览器导入小鼠（mm9 组装版本）chr12 的 CpG 岛和 RefSeq 转录本，将其作为 `GRanges` 对象。提示：查看本章内容，并根据需要修改其中的代码。如果由于某种原因行不通，可以前往 UCSC 浏览器将其下载为 BED 文件。RefSeq 基因的 track 名称为 "RefSeq Genes"，表名称为 "refGene"。\[难度：#strong[初级/中级]\]

+ 接着上面的练习，获取 RefSeq 转录本的启动子（TSS 上游 -1000 bp 和下游 +1000 bp），并计算其中与 CpG 岛重叠的百分比。提示：你需要获取启动子坐标，并使用 `GenomicRanges` 包中的 `findOverlaps()` 或 `subsetByOverlaps()`。要获取启动子，可在 R 控制台中输入 `?promoters`，查看如何使用该函数获取启动子，或者按照本章所示的方法计算它们的坐标。\[难度：#strong[初级/中级]\]

+ 绘制与启动子重叠的 CpG 岛的长度分布图。\[难度：#strong[初级/中级]\]

+ 获取 SP1 在 chr21 上的规范 peak（即出现在两个重复样本中的 peak）。每个重复样本的 peak 分别位于 `wgEncodeHaibTfbsGm12878Sp1Pcr1xPkRep1.broadPeak.gz` 和 `wgEncodeHaibTfbsGm12878Sp1Pcr1xPkRep2.broadPeak.gz` 文件中。#strong[提示]：你需要使用 `findOverlaps()` 或 `subsetByOverlaps()` 来获取同时出现在两个重复样本中的 peak 子集（规范 peak）。你可以尝试使用 `genomation::readBroadPeak()` 函数读取 “…broadPeak.gz” 文件；broadPeak 只是一种扩展的 BED 格式。此外，你还可以尝试使用 `the coverage()` 和 `slice()` 函数来获得更精确的规范 peak 位置。\[难度：#strong[中级/高级]\]
]

=== 处理比对后的高通量测序读段
<dealing-with-mapped-high-throughput-sequencing-reads-1>
+ 使用其中一个重复样本的 BAM 文件，统计与规范 SP1 peak 重叠的读段数。`compGenomRData` 包中的以下文件包含 SP1 ChIP-seq 读段的比对结果：`wgEncodeHaibTfbsGm12878Sp1Pcr1xAlnRep1.chr21.bam`。#strong[提示]：请使用 `GenomicAlignments` 包中的函数。\[难度：#strong[初级/中级]\]

=== 处理基因组上的连续评分
<dealing-with-contiguous-scores-over-the-genome>
+ 从 `CompGenomRData` 包所提供的 `H1.ESC.H3K4me1.chr20.bw` 文件中提取 chr20 上启动子的 `Views` 对象。将第一个 “View” 绘制成折线图。#strong[提示]：参见本章相关小节中的代码，并在此基础上加以改写。\[难度：#strong[初级/中级]\]

+ 为上面提取的对象中各 Views 的最大信号绘制直方图。你可以使用任意视图汇总函数，或者使用 `lapply()` 自己编写一个汇总函数。\[难度：#strong[初级/中级]\]

+ 获取每个视图中最大信号所在的基因组位置，并构建一个 `GRanges` 对象。#strong[提示]：参见 `?viewRangeMaxs` 的帮助页面。尝试将返回的对象转换为一个 `GRanges` 对象。\[难度：#strong[中级]\]

=== 基因组区间的可视化与汇总
<visualizing-and-summarizing-genomic-intervals-1>
+ 提取 chr21 上 TSS 两侧 -500,+500 bp 的区域；`compGenomRData` 包中包含 hg19 人类基因组组装的 refseq 文件。使用 `compGenomRData` 包中的 SP1 ChIP-seq 数据，通过 `system.file()` 函数获取文件路径，文件名为：`wgEncodeHaibTfbsGm12878Sp1Pcr1xAlnRep1.chr21.bam`。创建 TSS 周围读段覆盖度的平均谱图。随后，用热图可视化读段覆盖度。#strong[提示]：以上所有操作都可以使用 `genomation` 包的函数完成。查看 `help(ScoreMatrix)` 了解如何使用 bam 文件。下面举例说明如何获取 chr21 上 refseq 注释的文件路径。\[难度：#strong[中级/高级]\]

```r
transcriptFilechr21=system.file("extdata",
                      "refseq.hg19.chr21.bed",
                      package="compGenomRData")
```

#callout[
#set enum(numbering: "1.", start: 2)
+ 提取 chr20 上 TSS 两侧 -500,+500 bp 的区域。使用 `compGenomRData` 包中的 H3K4me3（`H1.ESC.H3K4me3.chr20.bw`）和 H3K27ac（`H1.ESC.H3K27ac.chr20.bw`）ChIP-seq 富集数据，为 TSS 周围区域创建热图和平均信号谱图。\[难度：#strong[中级/高级]\]

+ 从 UCSC 浏览器下载 P300 ChIP-seq peak 数据。这些 peak 是 P300 的结合位点。P300 的结合标志着基因组中的增强子区域。（#strong[提示]：group: "regulation"，track: "Txn Factor ChIP"，table:"wgEncodeRegTfbsClusteredV3"，你需要筛选出名称为 "EP300" 的行。）使用 `compGenomRData` 包的数据，检查 chr20 上 P300 结合位点及其周围区域 H3K4me3、H3K27ac 和 DNase-seq（`H1.ESC.dnase.chr20.bw`）实验的富集情况。绘制多重热图和 meta 图。它们与 TSS 谱图有何不同？\[难度：#strong[高级]\]

+ 对上述任务的多重热图的行进行聚类。是否存在明显的聚类？#strong[提示]：查看 `multiHeatMatrix()` 函数的参数。\[难度：#strong[高级]\]

+ 使用 `Gviz` 的函数可视化 TSS 周围某个 -500,+500 bp 的区域。你需要同时可视化 H3K4me3 和 H3K27ac 以及基因模型。\[难度：#strong[高级]\]
]
