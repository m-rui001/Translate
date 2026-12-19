#import "../template.typ": *
#import "../cetzfigs.typ": *

#heading(level: 1, numbering: none)[前言]
<preface>
本书旨在为基因组学数据分析提供基础知识。本书基于我们每年开设的计算基因组学课程编写而成。历年来，选课学生始终来自跨学科背景，涵盖物理学、生物学、医学、数学、计算机科学以及其他定量领域。我们希望本书能成为计算基因组学学生的入门起点，并为他们进一步开展基因组学中更具体专题的数据分析提供指南。正因如此，我们尝试涵盖从编程到基础基因组生物学的大量主题。由于该领域具有跨学科性质，不同背景的人需要不同的起点：生物学家可以跳过基础基因组生物学部分，直接从 R 编程开始；而计算机科学家则可能希望从基因组生物学入手。同样，经验较丰富的读者在需要做某类分析但缺乏相关经验时，也可以查阅本书作为参考。

#box(image("../figures/by-nc-sa.png")) \
本书的在线版本根据 #link("http://creativecommons.org/licenses/by-nc-sa/4.0/")[知识共享署名-非商业性使用-相同方式共享 4.0 国际许可协议]进行授权。

#heading(level: 2, numbering: none)[本书适合哪些读者？]
<who-is-this-book-for>
本书涵盖了计算基因组学的实践与理论两个方面。生物学和医学产生的数据比以往任何时候都要多，因此我们需要培养更多具备数据分析技能并理解计算基因组学的人才。由于计算基因组学具有跨学科性质，本书力求让生物学家、医学科学家、计算机科学家以及其他定量背景的读者都能读懂。本书面向以下读者群体：

- 生成数据的生物学家和医学科学家，他们热衷于亲自分析这些数据。
- 正式开始从事计算基因组学研究或利用其开展研究的学生和研究人员，他们尚不具备广泛的领域专业知识，但至少在某个定量领域（例如数学、统计学）具有初学者水平的理解。
- 经验丰富的研究人员，希望找到实用方案或快速上手指南，以开展与计算基因组学相关的特定数据分析任务。

#heading(level: 3, numbering: none)[你能从本书中获得什么？]
<what-will-you-get-out-of-this>
本资源介绍了相关技能，并提供了实操指南，帮助读者分析自己的基因组学数据。

阅读本书后：

- 如果你对 R 不熟悉，本书将带你掌握 R 的基础知识，并直接深入 R 在计算基因组学中的专门应用。
- 你将理解基因组区间及其上的操作，例如重叠（overlap）运算。
- 你将能够使用 R 及其庞大的包库进行序列分析，例如计算基因组给定片段的 GC 含量，或寻找转录因子结合位点。
- 你将熟悉基因组学中常用的可视化技术，例如热图、meta-gene 图和基因组 track 可视化。
- 你将熟悉监督学习与无监督学习技术，它们对于数据建模以及高维数据的探索性分析十分重要。
- 你将熟悉不同高通量测序数据集（RNA-seq、ChIP-seq、BS-seq 以及多组学整合）的分析，主要使用基于 R 的工具。

#heading(level: 2, numbering: none)[本书结构]
<structure-of-the-book>
本书的设计理念是：对数据分析方法的实践性理解和概念性理解，与理论理解同等重要，甚至更为重要——这里的理论理解指的是统计学或机器学习中方程的详细推导之类的内容。因此，我们总是先尝试对相关概念给出概念性的解释，然后再给出数学公式的核心部分，以便更深入地理解。本着这一精神，我们始终会展示并讲解完成特定数据分析任务的代码。此外，我们还提供了书籍、网站、视频讲座和科学论文等补充参考资料，供希望更深入理解数据分析相关方法或概念的读者使用。

#ref(<sec-intro>)：“基因组学导论”介绍基因组生物学和基因组学中的基本概念。理解这些概念对计算基因组学十分重要。

#ref(<sec-Rintro>)：“基因组数据分析的 R 语言入门”提供阅读本书所需的基础 R 技能，并介绍我们在基因组数据分析中常见的数据分析范式。#ref(<sec-stats>)：“基因组学统计学”、#ref(<sec-unsupervisedLearning>)：“基于无监督机器学习的探索性数据分析”和 #ref(<sec-supervisedLearning>)：“基于监督机器学习的预测建模”介绍分析高维基因组学数据时所需的定量技能。

#ref(<sec-genomicIntervals>)：“基因组区间操作与基因组算术”介绍处理基因组区间及其在基因组上相互关系的基本工具。此外，本章还介绍了多种基因组数据可视化方法。本章所介绍的技能是处理已加工基因组数据的关键技能，这些数据可从 Ensembl 和 UCSC browser 等公共数据库获取。

接下来的几章将讨论高通量测序数据的具体分析以及不同类型数据集的整合。#ref(<sec-processingReads>)：“高通量测序读段的质量检查、处理与比对”介绍需要对测序读段进行的质量检查以及进一步处理它们的多种方法。#ref(<sec-rnaseqanalysis>)、#ref(<sec-chipseq>) 和 #ref(<sec-bsseq>) 分别讨论 RNA-seq 分析、ChIP-seq 分析和 BS-seq 分析。最后一章 #ref(<sec-multiomics>)：“多组学分析”讨论整合多种组学数据集的方法。

大多数章节都配有练习题，以巩固章节中介绍的一些要点。练习题分为初级、中级和高级三个类别。如果你对某一主题已经十分熟悉，可以跳过初级练习。

总而言之，本书是一本计算基因组学的综合指南。为了照顾广泛的跨学科读者并保证内容的完整性，书中包含了一些章节，但并非所有章节对所有读者都同样有用。

#heading(level: 2, numbering: none)[软件信息与约定]
<software-information-and-conventions>
包名、行内代码和文件名均以打字机字体显示（例如~`methylKit`）。函数名后跟圆括号（例如~`genomation::ScoreMatrix()`）。双冒号运算符 `::` 表示访问某个包中的对象。

#heading(level: 3, numbering: none)[赋值运算符约定]
<assignment-operator-convention>
传统上，`<-` 是首选的赋值运算符。但在本书中，我们交替使用 `=` 和 `<-` 作为赋值运算符。

#heading(level: 3, numbering: none)[运行本书代码所需的软件包]
<packages-needed-to-run-the-book-code>
本书主要介绍如何使用 R 包来分析基因组学数据，因此，如果你想复现本书中的分析，就需要使用 `install.packages` 或 `BiocManager::install` 函数安装各章节所需的相关软件包。在每一章中，当我们用到相应包中的函数时，都会使用 `library()` 或 `require()` 函数加载所需的软件包。通过查看这些调用，你可以看出该代码块或该章节需要哪些软件包。如果你需要安装本书的全部软件包依赖，可以运行下面的命令，然后泡杯茶耐心等待。

```r
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
BiocManager::install(c('qvalue','plot3D','ggplot2','pheatmap','cowplot',
                      'cluster', 'NbClust', 'fastICA', 'NMF','matrixStats',
                      'Rtsne', 'mosaic', 'knitr', 'genomation',
                      'ggbio', 'Gviz', 'DESeq2', 'RUVSeq',
                      'gProfileR', 'ggfortify', 'corrplot',
                      'gage', 'EDASeq', 'citr', 'formatR',
                      'svglite', 'Rqc', 'ShortRead', 'QuasR',
                      'methylKit','FactoMineR', 'iClusterPlus',
                      'enrichR','caret','xgboost','glmnet',
                      'DALEX','kernlab','pROC','nnet','RANN',
                      'ranger','GenomeInfoDb', 'GenomicRanges',
                      'GenomicAlignments', 'ComplexHeatmap', 'circlize', 
                      'rtracklayer', 'BSgenome.Hsapiens.UCSC.hg38',
                      'BSgenome.Hsapiens.UCSC.hg19','tidyr',
                      'AnnotationHub', 'GenomicFeatures', 'normr',
                      'MotifDb', 'TFBSTools', 'rGADEM', 'JASPAR2018'
                     ))
```

#heading(level: 2, numbering: none)[本书的数据]
<data-for-the-book>
在整本书中，我们依赖于来自不同 R 包和 Bioconductor 包的数据。对于那些不随这些包一起提供的数据集，我们创建了自己的包 #link("https://github.com/compgenomr/compGenomRData")[#strong[compGenomRData]]。你可以通过 `devtools::install_github("compgenomr/compGenomRData")` 安装这个包。我们使用 `system.file()` 函数来获取文件的路径。我们注意到，许多缺乏经验的用户对这个函数感到困惑。这个函数只是输出随数据包一同安装的文件的完整路径。

#heading(level: 2, numbering: none)[本书的习题]
<exercises-in-the-book>
每章末尾都有一组习题。这些习题按主题分节，各节与该章的主要小节相对应。此外，每道习题还根据难度分为“初级”“中级”和“高级”。初级习题通常只需重构本章中的代码即可完成。高级习题通常需要综合运用来自不同小节或不同章节的代码。中级习题则介于两者之间。习题的解答可在 https:\/\/github.com/compgenomr/exercises. 获取。

#heading(level: 2, numbering: none)[可重复性声明]
<reproducibility-statement>
本书使用 R 4.0.0 及下列软件包编译而成。我们只列出主要软件包及其版本，而不列出它们的依赖包。

```
## qvalue_2.20.0 | plot3D_1.3 | ggplot2_3.3.1 | pheatmap_1.0.12
## cowplot_1.0.0 | cluster_2.1.0 | NbClust_3.0 | fastICA_1.2.2
## NMF_0.23.0 | matrixStats_0.56.0 | Rtsne_0.15 | mosaic_1.7.0
## knitr_1.28 | genomation_1.20.0 | ggbio_1.36.0 | Gviz_1.32.0
## DESeq2_1.28.1 | RUVSeq_1.22.0 | gProfileR_0.7.0 | ggfortify_0.4.10
## corrplot_0.84 | gage_2.37.0 | EDASeq_2.22.0 | citr_0.3.2
## formatR_1.7 | svglite_1.2.3 | Rqc_1.22.0 | ShortRead_1.46.0
## QuasR_1.28.0 | methylKit_1.14.2 | FactoMineR_2.3 | iClusterPlus_1.24.0
## enrichR_2.1 | caret_6.0.86 | xgboost_1.0.0.2 | glmnet_4.0
## DALEX_1.2.1 | kernlab_0.9.29 | pROC_1.16.2 | nnet_7.3.14
## RANN_2.6.1 | ranger_0.12.1 | GenomeInfoDb_1.24.0 | GenomicRanges_1.40.0
## GenomicAlignments_1.24.0 | ComplexHeatmap_2.4.2 | circlize_0.4.9 | rtracklayer_1.48.0
## tidyr_1.1.0 | AnnotationHub_2.20.0 | GenomicFeatures_1.40.0 | normr_1.14.0
## MotifDb_1.30.0 | TFBSTools_1.26.0 | rGADEM_2.36.0 | JASPAR2018_1.1.1
## BSgenome.Hsapiens.UCSC.hg38_1.4.3 | BSgenome.Hsapiens.UCSC.hg19_1.4.3
```

#heading(level: 2, numbering: none)[致谢]
<acknowledgements>
我要感谢 R 和 Bioconductor 社区为基因组数据分析开发并维护了众多程序库。如果没有他们持续不懈的工作和奉献，就不可能写出这样一本书。

我还要感谢我过去和现在的所有导师、同事和雇主。与他们的交流为我撰写这样一本书，以及组织和讲授计算基因组学实践课程提供了动力。

我要感谢 Chapman & Hall/CRC 的编辑 John Kimmel，他帮助我出版了这本书。与他合作十分愉快。他慷慨地同意我保留本书的在线版本，以便在纸质版印刷之后我还能继续更新它。

对我而言，这是一段漫长的旅程。我早在 2013 年就开始撰写本书的部分内容。如果不是 Vedran Franke、Bora Uyar 和 Jonathan Ronen，这个过程还会拖得更久。他们欣然同意补写缺失的章节，并且完成得非常出色。我对他们的贡献深表感谢。

以下诸位热心地帮助修正了拼写和代码错误，并提出了各种建议：Thomas Schalch、Alex Gosdschan、Rodrigo Ogava、Fei Zhao、Jonathan Kitt、Janani Ravi、Christian Schudoma、Samuel Sledzieski、Dania Hamo 和 Sarvesh Nikumbh。

#callout[
Altuna Akalin \
德国柏林

]
#heading(level: 2, numbering: none)[如何参与贡献]
<how-to-contribute>
我们一直在 github 上开发本书，非常欢迎你的贡献。我们相信，有更多的人来审阅将有助于提升本书的质量。你可以通过以下多种方式帮助改进本书：

- 如果你有不理解的地方，请 #link("mailto:aakalin@gmail.com")[告诉 Altuna]。您对令人困惑或难以理解之处的反馈非常宝贵。

- 如果你发现了错别字，欢迎直接编辑底层页面并提交 pull request。如果你以前从未做过这件事，流程其实非常简单：

  - 点击本书网站顶栏中的 edit this page。该图标位于页面顶部搜索图标和下载图标附近。

  - 使用 GitHub 的页面内编辑器进行修改（修正错别字就完全足够了）。

  - 在编辑器下方的区域简要描述你的修改，然后提交文件变更建议。如果你做了较大的修改，请附上这句话 "I assign the copyright of this contribution to Altuna Akalin"——我们需要它以便出版纸质书。

  - 创建一个 pull request。
