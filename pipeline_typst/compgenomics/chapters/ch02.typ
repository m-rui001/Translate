#import "../template.typ": *
#import "../cetzfigs.typ": *

= 基因组数据分析的 R 语言入门
<sec-Rintro>
计算基因组学的目标是从高维基因组数据中提供生物学解释和洞见。总体而言，它与其他任何类型的数据分析工作类似，但开展计算基因组学研究往往需要特定领域的知识和工具。

随着新的高通量实验技术不断兴起，数据分析能力已成为研究人员竞相追求的技能。本章的目的在于首先让读者熟悉数据分析的各个步骤，然后在基因组数据分析的背景下介绍 R 编程的基础知识。R 是一种免费的统计编程语言，深受研究人员和数据挖掘工作者的欢迎，被广泛用于构建软件和分析数据。尽管基础的 R 编程教程随处可得，但我们希望以基因组学为背景来介绍这一主题。当你尝试用 R 分析基因组数据时，书中的示例和叙述都将取材于现实中的真实场景。我们相信，在为了分析基因组数据而学习这门编程语言时，将内容量身定制于基因组学的情境之中会带来显著的不同。

== （基因组）数据分析的步骤
<steps-of-genomic-data-analysis>
无论分析类型如何，数据分析都有一个共同的模式。我们将讨论这一通用模式及其在基因组学问题中的应用。数据分析的步骤通常包括数据收集、质量检查与清洗、处理、建模、可视化和报告。虽然人们期望以线性的方式依次完成这些步骤，但用不同的参数或工具回头重复某些步骤也是常有的事。在实践中，数据分析需要反复经历相同的步骤，以便能够完成以下几项工作的某种组合：a) 回答其他相关问题；b) 处理事后才被发现的数据质量问题；c) 将新的数据集纳入分析。

下面我们将在基因组数据分析的背景下，对这些步骤做简要说明。

=== 数据收集
<data-collection>
数据收集是指为你的数据分析问题提供数据的任何来源、实验或调查。在基因组学中，数据收集通过高通量实验完成，#ref(<sec-intro>)中对此已有介绍。你也可以使用公开可得的数据集和专门的数据库，#ref(<sec-intro>)中同样提到了这些资源。你应该收集多少数据、收集什么类型的数据，取决于你试图回答的问题，以及你所研究系统的技术变异性和生物学变异性。

=== 数据质量检查与清洗
<data-quality-check-and-cleaning>
总体而言，数据分析几乎总是要面对不完美的数据。缺失值或含噪声的测量值十分常见。数据质量检查与清洗的目的在于识别出任何数据质量问题，并将其从数据集中清除。

产生高通量基因组数据的技术可能会将技术偏差引入数据之中。以测序为例，测序所得读段中各碱基的判定质量并不相同。在读段的末端，可能会出现被错误判定的碱基。识别出这些低质量碱基并将其去除，将有助于改善读段比对这一步骤。

=== 数据处理
<data-processing>
这一步是指将数据处理成适合探索性分析和建模的格式。通常，数据并不会以拿来即可分析的格式提供。你可能需要通过变换数据点（例如取对数、归一化等）将其转换为其他格式，或者依据某些任意设定的或预先定义的条件对数据集取子集。就基因组学而言，处理包含多个步骤。延续上文测序分析的例子，处理将包括把读段比对到基因组上，以及对基因或感兴趣区域进行定量。这其实就是统计有多少读段覆盖了你的感兴趣区域。如果你的实验方案是 RNA 测序，这一数量就能让你对某个基因的表达量有所了解。随后可以进行一些归一化处理，为下一步分析提供帮助。

=== 探索性数据分析与建模
<exploratory-data-analysis-and-modeling>
这一阶段通常接收经过处理或半处理的数据，并应用机器学习或统计方法来探索数据。通常，你需要考察所测变量之间的关系，以及基于所测变量的样本之间的关系。此时，我们可能想看看样本是否按照实验设计的预期进行分组，抑或是否存在离群点或其他异常情况？在这一步之后，你可能需要进行额外的清洗或重新处理，以应对这些异常。

另一个相关步骤是建模。这通常是指基于你所测量的其他变量来对感兴趣的变量进行建模。在基因组学的背景下，这可能是你在尝试根据从患者组织样本中测得的基因表达来预测患者的疾病状态。此时，你感兴趣的变量就是疾病状态。这类方法通常被称为“预测性建模”，可以用基于回归的机器学习方法来解决。

统计建模也将是这一建模步骤的一部分。这也可以涵盖预测建模，即我们使用线性回归等统计方法的情况。其他分析（如假设检验，即我们先有一个预期并试图证实这一预期）也与统计建模相关。基因组学中一个很好的例子就是差异基因表达分析。它可以被表述为比较两个数据集（此处为条件 A 和条件 B 的表达值），其预期是条件 A 和条件 B 具有相似的表达值。你将在 #ref(<sec-stats>) 中看到更多相关内容。

=== 可视化与报告
<visualization-and-reporting>
可视化在前面所有步骤中或多或少都是必需的。但在最后阶段，我们需要最终的图、表和文字来描述分析的结果，这就是你的报告。在基因组学中，我们既使用通用的数据可视化方法，也使用由基因组数据分析发展或推广而来的特定可视化方法。你将在 #ref(<sec-stats>) 和 #ref(<sec-genomicIntervals>) 中看到许多流行的可视化方法。

=== 为什么在基因组学中使用 R？
<why-use-r-for-genomics>
R 拥有深厚的统计分析传统、出色的绘图功能以及丰富的用户贡献包，是分析基因组数据的最佳语言之一。高维基因组数据集通常适合使用 R 的核心包和函数进行分析。除此之外，Bioconductor 和 CRAN 还提供了一系列专门用于基因组学特定分析的工具。下面列出了可以使用 R 完成的计算基因组学任务。

==== 数据清理与处理
<data-cleanup-and-processing>
大多数通用的数据清理工作，例如删除不完整的列和值、重新组织和转换数据，都可以用 R 完成。此外，借助各种包，R 可以连接多种格式的数据库（如 mySQL、mongoDB 等），并使用数据库专用工具进行查询，将数据获取到 R 环境中。

在此基础上，基因组数据特有的处理和质量检查也可以通过 R/Bioconductor 包来实现。例如，测序读段的质量检查，甚至高通量读段比对，都可以通过 R 包完成。

==== 通用数据分析与探索
<general-data-analysis-and-exploration>
大多数基因组数据集都适合应用通用的数据分析工具。在某些情况下，你可能需要先对数据进行预处理，使其达到适合应用这些工具的状态。下面列出了可以通过 R 完成的一些事情（并非详尽无遗）。你将在 #ref(<sec-stats>)、#ref(<sec-unsupervisedLearning>) 和 #ref(<sec-supervisedLearning>) 中看到流行的数据分析方法。

- 无监督数据分析：聚类（k-means、层次聚类）、矩阵分解（PCA、ICA 等）
- 监督数据分析：广义线性模型、支持向量机、随机森林

==== 基因组学特有的数据分析方法
<genomics-specific-data-analysis-methods>
R/Bioconductor 为你提供了大量其他生物信息学专用算法。以下是可以完成的一些任务。我们将在 #ref(<sec-genomicIntervals>) 及其后的章节中讨论其中许多方法。

- 序列分析：给定 DNA 序列的转录因子（TF）结合基序、GC 含量和 CpG 计数
- 差异表达（针对芯片和基于测序的测量数据）
- 基因集/通路分析：我的基因集中富集了哪些类型的基因？
- 基因组区间运算，例如将 CpG 岛与转录起始位点进行重叠，以及基于重叠的过滤
- 将比对后的读段与外显子取重叠，并按基因统计比对读段数

==== 可视化
<visualization>
可视化是包括计算基因组学在内的所有数据分析技术的重要组成部分。同样，你既可以在 R 中使用核心的可视化技术，也可以借助特定软件包实现基因组学特有的可视化。以下是可以用 R 完成的一些工作。

- 基本图形：直方图、散点图、条形图、箱线图、热图
- 基因组学的染色体模式图（ideogram）和 circos 图可以在全基因组范围内对不同特征进行可视化。
- 基因组特征的汇总剖面图（meta-profile），例如所有启动子上的读段富集情况
- 基因组中给定位点上定量检测数据的可视化

== R 入门
<getting-started-with-r>
如果你还没有安装 R，请下载并安装 R（http:\/\/cran.r-project.org/）和 RStudio（http:\/\/www.rstudio.com/）。RStudio 是可选的，但如果你刚开始学习 R，它是一款非常好的工具。运行本书中的代码片段需要一些特定的数据集；我们在 \[前言\]的 \[本书数据\]一节中说明了如何安装和使用这些数据。如果你以前没有用过 RStudio，建议先运行它并熟悉一下。简单来说，这个界面集成了你在分析数据时需要的多种功能：你的代码、代码的执行过程、绘制的图形以及数据都可以在同一个界面中查看。

=== 安装软件包
<installing-packages>
R 软件包是基础 R 的附加组件，可以帮助你完成基础 R 不直接支持的其他任务。正是凭借这些额外的功能，R 才能作为计算基因组学的工具脱颖而出。Bioconductor 项目（http:\/\/bioconductor.org/）是一个专门收录计算生物学相关软件包的仓库。不过，R 的主软件包仓库 CRAN 中也有计算生物学相关的软件包。此外，R-Forge（http:\/\/r-forge.r-project.org/）、GitHub（https:\/\/github.com/）和 Bitbucket（http:\/\/www.bitbucket.org）也是一些可能托管 R 软件包的地方。运行本书代码片段所需的软件包及其安装方法在本书 \[前言\]的 \[运行本书代码所需的软件包\]一节中有说明。

你可以使用 `install.packages()` 来安装 CRAN 软件包（\# 是 R 中的注释字符）。

```r
# install package named "randomForests" from CRAN
install.packages("randomForests")
```

你可以使用特定的安装脚本来安装 Bioconductor 软件包。

```r
# get the installer package if you don't have
install.packages("BiocManager")

# install bioconductor package "rtracklayer"
BiocManager::install("rtracklayer")
```

你可以使用 `devtools` 软件包中的 `install_github()` 函数从 GitHub 安装软件包。

```r
library(devtools)
install_github("hadley/stringr")
```

另一种安装软件包的方法是从源代码安装。

```r
# download the source file
download.file(
"https://github.com/al2na/methylKit/releases/download/v0.99.2/methylKit_0.99.2.tar.gz",
               destfile="methylKit_0.99.2.tar.gz")
# install the package from the source file
install.packages("methylKit_0.99.2.tar.gz",
                 repos=NULL,type="source")
# delete the source file
unlink("methylKit_0.99.2.tar.gz")
```

你还可以更新 CRAN 和 Bioconductor 的软件包。

```r
# updating CRAN packages
update.packages()

# updating bioconductor packages
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
BiocManager::install()
```

=== 在自定义位置安装软件包
<installing-packages-in-custom-locations>
如果你是在服务器或计算集群上使用 R 而不是在个人计算机上，那么你很可能没有安装软件包所需的管理员权限。在这种情况下，你可以通过告诉 R 到哪里查找额外的软件包，从而将软件包安装到自定义位置。具体做法是在你的主目录下创建一个 `.Renviron` 文件，并添加如下一行：

```
R_LIBS=~/Rlibs
```

这就告诉 R，你主目录下的 “Rlibs” 目录将成为查找和安装软件包时的首选位置（目录的名称和位置由你自己决定，上面只是一个示例）。你现在应该去创建这个目录。之后，启动一个全新的 R 会话并开始安装软件包。从现在起，软件包将被安装到你拥有读写权限的本地目录中。

=== 获取函数和软件包的帮助
<getting-help-on-functions-and-packages>
你可以使用 `help()` 和 `help.search()` 函数来获取关于函数的帮助。你可以用 `ls()` 函数列出某个软件包中的函数。

```r
library(MASS)
ls("package:MASS") # functions in the package
ls() # objects in your R enviroment
# get help on hist() function
?hist
help("hist")
# search the word "hist" in help pages
help.search("hist")
??hist
```

==== 需要更多帮助？
<more-help-needed>
此外，可以查阅软件包的 vignette 文档来获得帮助，并实际理解函数的用法。所有 Bioconductor 软件包都带有 vignette，它们会引导你完成示例分析。Google 搜索也总是很有帮助；有许多博客和网页都发布过关于 R 的文章。R-help 邮件列表（https:\/\/stat.ethz.ch/mailman/listinfo/r-help）、Stackoverflow.com 和 R-bloggers.com 通常是优质且可靠的信息来源。

== R 中的计算
<computations-in-r>
R 可以当作普通计算器来使用，有人甚至说它是一个“过度膨胀的计算器”。下面是一些例子。请记住，`#` 是注释符号。注释中对这些运算作了详细说明，以防它们不够清楚。

```r
2 + 3 * 5       # Note the order of operations.
log(10)        # Natural logarithm with base e
5^2            # 5 raised to the second power
3/2            # Division
sqrt(16)      # Square root
abs(3-7)      # Absolute value of 3-7
pi             # The number
exp(2)        # exponential function
# This is a comment line
```

== 数据结构
<data-structures>
R 有多种数据结构。如果你熟悉 Excel，可以把单个 Excel 工作表想象成一张表，而数据结构则是构成这张表的基本构件。大多数时候，你要处理的都是表格型数据集，或者需要把原始数据转换成表格型数据集，然后以某种方式操作这些表格型数据。例如，你可能想取表的某个子区域，或者提取某一列中的所有值。为了实现这些及类似的目的，了解 R 中常见的数据结构及其用法至关重要。R 处理的是命名数据结构，也就是说，你可以给数据结构命名，然后通过这些名称来操作或运算它们。如果“命名数据结构”这个说法还没有让你明白，很快你就会清楚我们指的是什么。

=== 向量
<vectors>
向量是 R 的核心数据结构之一。它基本上是由相同类型（数值型、字符型或逻辑型）元素组成的一个序列。稍后你会看到，表的每一列都会表示为一个向量。R 对向量的处理简单而直观。你可以用 `c()` 函数创建向量，但这并不是唯一的方法。对向量执行的运算会传播到向量的所有元素。

```r
x<-c(1,3,2,10,5)    #create a vector named x with 5 components
x = c(1,3,2,10,5)  
x
```

```
## [1]  1  3  2 10  5
```

```r
y<-1:5              #create a vector of consecutive integers y
y+2                 #scalar addition
```

```
## [1] 3 4 5 6 7
```

```r
2*y                 #scalar multiplication
```

```
## [1]  2  4  6  8 10
```

```r
y^2                 #raise each component to the second power
```

```
## [1]  1  4  9 16 25
```

```r
2^y                 #raise 2 to the first through fifth power
```

```
## [1]  2  4  8 16 32
```

```r
y                   #y itself is unchanged
```

```
## [1] 1 2 3 4 5
```

```r
y<-y*2
y                   #it is now changed
```

```
## [1]  2  4  6  8 10
```

```r
r1<-rep(1,3)        # create a vector of 1s, length 3
length(r1)           #length of the vector
```

```
## [1] 3
```

```r
class(r1)            # class of the vector
```

```
## [1] "numeric"
```

```r
a<-1                # this is actually a vector length one
```

R 中标准的赋值运算符是 `<-`。书籍和文档中优先使用这个运算符。不过，也可以使用 `=` 运算符进行赋值。上面的代码片段中就有一个这样的例子，而在整本书中，我们会交替使用 `<-` 和 `=` 来进行赋值。

=== 矩阵
<matrices>
矩阵指的是由行和列构成的数值数组。你可以把它看作向量的堆叠形式，其中每一行或每一列都是一个向量。创建矩阵最简单的方法之一，是使用 `cbind()`（意为“按列合并”）将等长的向量组合起来。

```r
x<-c(1,2,3,4)
y<-c(4,5,6,7)
m1<-cbind(x,y);m1
```

```
##      x y
## [1,] 1 4
## [2,] 2 5
## [3,] 3 6
## [4,] 4 7
```

```r
t(m1)                # transpose of m1
```

```
##   [,1] [,2] [,3] [,4]
## x    1    2    3    4
## y    4    5    6    7
```

```r
dim(m1)              # 4 by 2 matrix
```

```
## [1] 4 2
```

你也可以直接列出各个元素并指定矩阵：

```r
m2<-matrix(c(1,3,2,5,-1,2,2,3,9),nrow=3)
m2
```

```
##      [,1] [,2] [,3]
## [1,]    1    5    2
## [2,]    3   -1    3
## [3,]    2    2    9
```

矩阵和下一种数据结构 #strong[数据框] 都是表格型数据结构。你可以使用 `[]` 并提供想要提取的行和列来对它们取子集。#ref(<fig-slicingDataFrames>) 从概念上展示了这是如何工作的。

#figure(image("../figures/slicingDataFrames.svg", width: 80.0%),
  caption: [     矩阵和数据框的切片/子集提取。   ]
)
<fig-slicingDataFrames>

=== 数据框
<data-frames>
数据框比矩阵更为通用，因为它的不同列可以具有不同的模式（数值型、字符型、因子等）。数据框可以通过 `data.frame()` 函数构建。例如，我们将演示如何从基因组区间或坐标构建数据框。

```r
chr <- c("chr1", "chr1", "chr2", "chr2")
strand <- c("-","-","+","+")
start<- c(200,4000,100,400)
end<-c(250,410,200,450)
mydata <- data.frame(chr,start,end,strand)
#change column names
names(mydata) <- c("chr","start","end","strand")
mydata # OR this will work too
```

```
##    chr start end strand
## 1 chr1   200 250      -
## 2 chr1  4000 410      -
## 3 chr2   100 200      +
## 4 chr2   400 450      +
```

```r
mydata <- data.frame(chr=chr,start=start,end=end,strand=strand)
mydata
```

```
##    chr start end strand
## 1 chr1   200 250      -
## 2 chr1  4000 410      -
## 3 chr2   100 200      +
## 4 chr2   400 450      +
```

提取数据框元素的方法多种多样。你可以使用列号或列名来提取特定的列，也可以使用行号来提取特定的行。你还可以通过逻辑条件来提取数据，例如提取某一列中数值大于你所设阈值的所有行。

```r
mydata[,2:4] # columns 2,3,4 of data frame
```

```
##   start end strand
## 1   200 250      -
## 2  4000 410      -
## 3   100 200      +
## 4   400 450      +
```

```r
mydata[,c("chr","start")] # columns chr and start from data frame
```

```
##    chr start
## 1 chr1   200
## 2 chr1  4000
## 3 chr2   100
## 4 chr2   400
```

```r
mydata$start # variable start in the data frame
```

```
## [1]  200 4000  100  400
```

```r
mydata[c(1,3),] # get 1st and 3rd rows
```

```
##    chr start end strand
## 1 chr1   200 250      -
## 3 chr2   100 200      +
```

```r
mydata[mydata$start>400,] # get all rows where start>400
```

```
##    chr start end strand
## 2 chr1  4000 410      -
```

=== 列表
<lists>
R 中的列表（list）是对象（组件）的有序集合。列表允许你把各种（可能互不相关的）对象归拢在同一个名称之下。你可以使用 `list()` 函数创建列表。列表中的每个对象或元素都有一个编号位置，并且可以有名称。下面我们展示几个创建列表的例子。

```r
# example of a list with 4 components
# a string, a numeric vector, a matrix, and a scalar
w <- list(name="Fred",
       mynumbers=c(1,2,3),
       mymatrix=matrix(1:4,ncol=2),
       age=5.3)
w
```

```
## $name
## [1] "Fred"
## 
## $mynumbers
## [1] 1 2 3
## 
## $mymatrix
##      [,1] [,2]
## [1,]    1    3
## [2,]    2    4
## 
## $age
## [1] 5.3
```

你可以使用 `[[]]`（即双方括号）这一约定来提取列表中的元素，既可以通过元素在列表中的位置，也可以通过其名称。

```r
w[[3]] # 3rd component of the list
```

```
##      [,1] [,2]
## [1,]    1    3
## [2,]    2    4
```

```r
w[["mynumbers"]] # component named mynumbers in list
```

```
## [1] 1 2 3
```

```r
w$age
```

```
## [1] 5.3
```

=== 因子
<factors>
因子用于存储分类数据。它们在统计建模中非常重要，因为统计模型对分类变量的处理方式与连续变量不同。这确保了分类数据在统计模型中得到相应的处理。

```r
features=c("promoter","exon","intron")
f.feat=factor(features)
```

需要注意的一点是，当你使用 `read.table()` 读取数据框或使用 `data.frame()` 函数创建数据框时，字符列默认会被存储为因子；要改变这一行为，你需要在 `read.table()` 和/或 `data.frame()` 函数的参数中设置 `stringsAsFactors=FALSE`。

== 数据类型
<data-types>
R 中有四种常见的数据类型，分别是 `numeric`、`logical`、`character` 和 `integer`。所有这些数据类型都可以直接用来创建向量。

```r
#create a numeric vector x with 5 components
x<-c(1,3,2,10,5)
x
```

```
## [1]  1  3  2 10  5
```

```r
#create a logical vector x
x<-c(TRUE,FALSE,TRUE)
x
```

```
## [1]  TRUE FALSE  TRUE
```

```r
# create a character vector
x<-c("sds","sd","as")
x
```

```
## [1] "sds" "sd"  "as"
```

```r
class(x)
```

```
## [1] "character"
```

```r
# create an integer vector
x<-c(1L,2L,3L)
x
```

```
## [1] 1 2 3
```

```r
class(x)
```

```
## [1] "integer"
```

== 数据的读取与写入
<reading-and-writing-data>
大多数基因组学数据集都以基因组区间及其关联得分的形式存在。这意味着数据大多以表格形式呈现，其中的列分别表示染色体、起始位置、终止位置、链方向和得分。一种流行的格式是 BED 格式，它主要由 UCSC 基因组浏览器使用，但大多数其他基因组浏览器和工具也都支持 BED 文件格式。我们的所有注释数据都以 BED 格式提供。你将在 #ref(<sec-genomicIntervals>) 中读到更多关于数据格式的内容。在 R 中，你可以使用 `read.table()` 函数轻松读取表格格式的数据。

```r
enhancerFilePath=system.file("extdata",
                "subset.enhancers.hg18.bed",
                package="compGenomRData")
cpgiFilePath=system.file("extdata",
                "subset.cpgi.hg18.bed",
                package="compGenomRData")
# read enhancer marker BED file
enh.df <- read.table(enhancerFilePath, header = FALSE) 

# read CpG island BED file
cpgi.df <- read.table(cpgiFilePath, header = FALSE) 

# check first lines to see how the data looks like
head(enh.df)
```

```
##      V1     V2     V3 V4   V5 V6    V7      V8 V9
## 1 chr20 266275 267925  . 1000  .  9.11 13.1693 -1
## 2 chr20 287400 294500  . 1000  . 10.53 13.0231 -1
## 3 chr20 300500 302500  . 1000  .  9.10 13.3935 -1
## 4 chr20 330400 331800  . 1000  .  6.39 13.5105 -1
## 5 chr20 341425 343400  . 1000  .  6.20 12.9852 -1
## 6 chr20 437975 439900  . 1000  .  6.31 13.5184 -1
```

```r
head(cpgi.df)
```

```
##      V1     V2     V3       V4
## 1 chr20 195575 195851  CpG:_28
## 2 chr20 207789 208148  CpG:_32
## 3 chr20 219055 219437  CpG:_33
## 4 chr20 225831 227155 CpG:_135
## 5 chr20 252826 256323 CpG:_286
## 6 chr20 275376 276977 CpG:_116
```

你可以将数据以文本文件的形式写入磁盘来保存它。数据框或矩阵可以使用 `write.table()` 函数写出。现在让我们把 `cpgi.df` 写出。我们将把它写成一个制表符分隔的文件；请注意其中的参数。

```r
write.table(cpgi.df,file="cpgi.txt",quote=FALSE,
            row.names=FALSE,col.names=FALSE,sep="\t")
```

你可以使用 `save()` 和 `saveRDS()` 将 R 对象直接保存到文件中，并使用 `load()` 和 `readRDS()` 将它们重新载入。借助这些函数，你可以保存任何 R 对象，无论它是否属于数据框或矩阵类。

```r
save(cpgi.df,enh.df,file="mydata.RData")
load("mydata.RData")
# saveRDS() can save one object at a time
saveRDS(cpgi.df,file="cpgi.rds")
x=readRDS("cpgi.rds")
head(x)
```

有一点很重要：使用 `save()` 可以一次保存多个对象，并且当它们通过 `load()` 载入内存时会保留各自的变量名。例如，在上面的代码中，当你在全新的 R 会话中使用 `load("mydata.RData")` 时，将会创建一个名为 `cpg.df` 的对象。这意味着你必须弄清楚在保存之前给这些对象起的是什么名字。相反，当你用 `saveRDS()` 保存对象并用 `readRDS()` 读取时，对象的名称不会被保留，你需要将 `readRDS()` 的输出赋值给一个新变量（即上面代码块中的 `x`）。

=== 读取大文件
<reading-large-files>
使用 R 基础函数 `read.table()` 读取包含表格的大文件可能需要很长时间。因此，有一些额外的包提供了更快的文件读取函数。`data.table` } 和 `readr` } 包就提供了这样的功能。下面我们展示如何使用它们。在给定参数的情况下，这些函数将返回与 `read.table()` 函数等价的输出。

```r
library(data.table)
df.f=fread(enhancerFilePath, header = FALSE,data.table=FALSE)

library(readr)
df.f2=read_table(enhancerFilePath, col_names = FALSE)
```

== 使用 R 基础绘图系统绘图
<plotting-in-r-with-base-graphics>
R 在默认情况下就为绘图和自定义图形提供了出色的支持。R 中这种基本的绘图能力被称为 "base graphics" 或 "R base graphics"。下面我们只展示其中几种。让我们从正态分布中抽取 50 个值，并将它们绘制成直方图。直方图是对分布的一种近似表示，柱形显示了我们在样本中观察到某些取值的频率。下方代码块所得到的直方图如 #ref(<fig-sampleForPlots>) 所示。

```r
# sample 50 values from normal distribution
# and store them in vector x
x<-rnorm(50)
hist(x) # plot the histogram of those values
```

#figure(image("../figures/sampleForPlots-1.svg", width: 40.0%),
  caption: [     从正态分布中抽样的值的直方图。   ]
)
<fig-sampleForPlots>

我们可以通过向绘图函数传入特定参数来修改所有图形。现在，让我们使用 `main` 参数为图形添加标题。我们还可以使用 `col` 参数来改变柱形的颜色，只需直接给出颜色的名称即可。下面我们使用 `'red'` 作为颜色。该代码块的结果见 #ref(<fig-makeHist>)。

```r
hist(x,main="Hello histogram!!!",col="red")
```

#figure(image("../figures/makeHist-1.svg", width: 50.0%),
  caption: [     红色的直方图。   ]
)
<fig-makeHist>

接下来，我们将绘制散点图。散点图是你在数据分析中最常遇到的图形之一。我们将再抽取一组 50 个值，并将它们与我们之前抽取的值相对作图。散点图展示的是一组数据点在两个变量上的取值，对于可视化两个变量之间的关系非常有用，经常与相关分析和线性回归结合使用。还有一些散点图的变体能够用不同的颜色显示点的密度，我们将在后面的章节中展示这类散点图的例子。我们这次抽样实验得到的散点图如 #ref(<fig-makeScatter>) 所示。注意，除了 `main` 参数之外，我们还使用了 `xlab` 和 `ylab` 参数为图形添加标签。你还可以对图形进行更深入的自定义；更多有助于自定义图形的参数请参见 `?plot` 和 `?par`。

```r
# randomly sample 50 points from normal distribution
y<-rnorm(50)
#plot a scatter plot
# control x-axis and y-axis labels
plot(x,y,main="scatterplot of random samples",
        ylab="y values",xlab="x values")
```

#figure(image("../figures/makeScatter-1.svg", width: 50.0%),
  caption: [     散点图示例。   ]
)
<fig-makeScatter>

我们还可以为向量 x 和 y 绘制箱线图。箱线图通过四分位数来描述各组数值型数据。箱体的边缘表示第 1 四分位数和第 3 四分位数，穿过箱体的那条线是中位数。第 1 四分位数与第 3 四分位数之间的距离称为四分位距。对于对称分布，须线（从箱体延伸出来的线）通常按如下方式用四分位距来定义：`lowerWhisker=Q1-1.5[IQR]` 和 `upperWhisker=Q3+1.5[IQR]`。

此外，离群值可以用点来表示。在这种情况下，离群值是指仍落在须线之外的值。下方代码片段得到的图形如 #ref(<fig-makeBoxplot>) 所示。

```r
 boxplot(x,y,main="boxplots of random samples")
```

#figure(image("../figures/makeBoxplot-1.svg", width: 50.0%),
  caption: [     箱线图示例   ]
)
<fig-makeBoxplot>

接下来是条形图，你可以使用 `barplot()` 函数来绘制它。我们将绘制四个虚构的百分比值，并用两种颜色为它们着色；这一次我们还将展示如何使用 `legend()` 函数在图形上绘制图例。得到的图形见 #ref(<fig-makebarplot>)。

```r
perc=c(50,70,35,25)
barplot(height=perc,
        names.arg=c("CpGi","exon","CpGi","exon"),
        ylab="percentages",main="imagine %s",
        col=c("red","red","blue","blue"))
legend("topright",legend=c("test","control"),
       fill=c("red","blue"))
```

#figure(image("../figures/makebarplot-1.svg", width: 50.0%),
  caption: [     条形图示例   ]
)
<fig-makebarplot>

=== 组合多个图形
<combining-multiple-plots>
在 R 中，我们可以将多个图形组合在同一张图中。为此，对于简单的组合，我们使用 `par()` 函数；而更复杂的、子图大小各不相同的排布则可以用 `layout()` 函数来创建。下面我们将展示如何使用 `par(mfrow=c(1,2))` 将两个图形并排组合。`mfrow=c(nrows, ncols)` 结构会创建一个 `nrows` x `ncols` 的图形矩阵，并按行依次填充。下面的代码将生成一个直方图和一个散点图并排排列的图形，结果如 #ref(<fig-combineBasePlots>) 所示。如果你想让图形上下排列，只需将 `mfrow=c(1,2)` 改为 `mfrow=c(2,1)` 即可。

```r
par(mfrow=c(1,2)) # 

# make the plots
hist(x,main="Hello histogram!!!",col="red")
plot(x,y,main="scatterplot",
        ylab="y values",xlab="x values")
```

#figure(image("../figures/combineBasePlots-1.svg", width: 55.0%),
  caption: [     使用 `par()` 函数组合两个图形：一个直方图和一个散点图。   ]
)
<fig-combineBasePlots>

=== 保存图形
<saving-plots>
如果你想将图形保存为图像文件，有几种方法可以实现。通常，你需要执行以下步骤：

+ 打开图形设备。
+ 绘制图形。
+ 关闭图形设备。

```r
pdf("mygraphs/myplot.pdf",width=5,height=5)
plot(x,y)
dev.off()
```

另外，你也可以先绘制图形，然后再将图形复制到图形设备。

```r
plot(x,y)
dev.copy(pdf,"mygraphs/myplot.pdf",width=7,height=5)
dev.off()
```

== 在 R 中使用 ggplot2 绘图
<plotting-in-r-with-ggplot2>
在 R 中，除了我们到目前为止所展示的“基础绘图系统”之外，还有其他绘图系统。另一个流行的绘图系统叫作 `ggplot2`}，它在构建图形时采用了一种不同的逻辑。这套系统或逻辑被称为“图形语法”。该系统将一幅图或图形定义为不同组件的组合。例如，在 #ref(<fig-makeScatter>) 的散点图中，我们有作为几何形状的点，还有坐标系和数据的标度。此外，数据变换也是图形的一部分。在 #ref(<fig-makeHist>) 中，直方图包含分箱操作，它会先把数据放入各个箱中，再将其显示为几何形状——即条形。`ggplot2` 系统及其对“图形语法”的实现#footnote[这一概念由 Leland Wilkinson 提出，并由 Hadley Wickham 在 R 社区中推广：https:\/\/doi.org/10.1198/jcgs.2009.07098]使我们能够利用预定义的组件逐层构建图形。

接下来我们看看它在实践中是如何运作的。让我们从使用 `ggplot2` 绘制一个简单的散点图开始。要用 `ggplot2` 绘制基本图形，需要将不同的组件组合起来。首先，我们需要数据及其向几何对象的转换；对于散点图来说，这是将数据映射为点，对于直方图来说，则是对数据进行分箱并生成条形。其次，我们需要标度和坐标系，它们会生成坐标轴和图例，使我们能够在图上看到数值。最后一个组件是图形注释，例如图标题和背景。

`ggplot2` 的主要函数叫作 `ggplot()`，它需要一个数据框才能工作，如下面的代码片段所示，该数据框是它的第一个参数。你会注意到的第二件事是 `ggplot()` 函数中的 `aes()` 函数。该函数定义了数据框中的哪些列映射到 x 和 y 坐标，以及是否应根据另一列中的取值为它们着色或赋予不同的形状。这些元素是“美学”元素，也就是我们在图中所观察到的内容。代码的最后一行表示要绘制的几何对象。这些几何对象定义了图形的类型。在本例中，该对象是点，由 `geom_point()` 函数表示。代码中另一个特别之处是 `+` 操作。在 `ggplot2` 中，该操作用于添加图层并修改图形。下面代码片段生成的散点图见 #ref(<fig-ggScatterchp3>)。

```r
library(ggplot2)

myData=data.frame(col1=x,col2=y)

 # the data is myData and I’m using col1 and col2 
# columns on x and y axes
ggplot(myData, aes(x=col1, y=col2)) +
  geom_point() # map x and y as points
```

#figure(image("../figures/ggScatterchp3-1.svg", width: 55.0%),
  caption: [     使用 ggplot2 绘制的散点图   ]
)
<fig-ggScatterchp3>

现在，让我们重新创建之前绘制过的直方图。为此，我们将再次从 `ggplot()` 函数开始。我们只关心直方图的 x 轴，因此只使用数据框中的一列。然后，我们将使用 `geom_histogram()` 函数添加直方图图层。此外，我们还将展示如何通过 `labs()` 函数添加一个额外的图层来进一步修改图形，该函数控制坐标轴标签和标题。下面代码块生成的图形如 #ref(<fig-ggHistChp3>) 所示。

```r
ggplot(myData, aes(x=col1)) +
  geom_histogram() + # map x and y as points
  labs(title="Histogram for a random variable", x="my variable", y="Count")
```

#figure(image("../figures/ggHistChp3-1.svg", width: 55.0%),
  caption: [     使用 ggplot2 绘制的直方图，左侧的直方图包含由 `labs()` 函数引入的额外修改。   ]
)
<fig-ggHistChp3>

我们也可以使用 `ggplot2` 绘制箱线图。让我们重新创建 #ref(<fig-makeBoxplot>) 中的那个箱线图。这一次，我们必须把所有数据放入一个数据框中，并用额外的列来标示各个值所属的组。在使用基础绘图系统时，我们可以直接输入包含不同向量的变量。然而，`ggplot2` 并不是这样工作的，我们需要创建一个格式正确的数据框才能使用 `ggplot()` 函数。下面，我们首先将 `x` 和 `y` 向量拼接起来，并创建第二列来标示这些向量所属的组。在本例中，x 轴将是 "group" 变量，它只是一个用于标示分组的字符；y 轴则是 `x` 和 `y` 向量对应的数值 "values"。你可以在下面看到这些内容是如何传递给 `aes()` 函数的。所得图形如 #ref(<fig-ggBoxplotchp3>) 所示。

```r
# data frame with group column showing which 
# groups the vector x and y belong
myData2=rbind(data.frame(values=x,group="x"),
              data.frame(values=y,group="y"))

# x-axis will be group and y-axis will be values
ggplot(myData2, aes(x=group,y=values)) + 
         geom_boxplot()
```

#figure(image("../figures/ggBoxplotchp3-1.svg", width: 55.0%),
  caption: [     使用 ggplot2 绘制的箱线图。   ]
)
<fig-ggBoxplotchp3>

=== 组合多幅图形
<combining-multiple-plots-1>
组合多幅图形有多种不同的方法。如果我们想对同一数据集的不同子集绘制相似的图形，可以使用分面。这是 `ggplot2` 内置的一个非常有用的功能。在考察不同条件或数据的不同子集中模式是否相同或不同时，经常会用到这一功能。可以通过 `facet_grid()` 函数来使用它。下面，我们将根据输入数据框中的 `group` 变量绘制两个分面的直方图。我们将使用上一节中为箱线图创建的同一个数据框。所得图形见 #ref(<fig-facetHistChp3>)。

使用 `ggplot2::facet_grid()` 函数组合两幅图形。使用 `ggplot2::facet_grid()` 函数组合两幅图形。

```r
ggplot(myData2, aes(x=values)) + 
         geom_histogram() +facet_grid(.~group)
```

#figure(image("../figures/facetHistChp3-1.svg", width: 55.0%),
  caption: [     使用 `ggplot2::facet_grid()` 函数组合两幅图形。   ]
)
<fig-facetHistChp3>

分面只在你使用同一数据集的子集时才有效。然而，你可能想组合来自不同数据集的不同类型的图形。诸如 `par()` 和 `layout()` 之类的 R 基础函数无法与 `ggplot2` 一起使用，因为后者使用的是另一套图形系统，而这套系统无法识别 R 的基础绘图功能。不过，有多种方法可以组合来自 `ggplot2` 的图形。其中一种方法是使用 `cowplot` 包。该包会将各个图形在网格中对齐排列，帮助你创建可直接用于发表的复合图形。下面，我们将展示如何将一幅直方图和一幅散点图并排组合。所得图形如 #ref(<fig-cowPlotChp3>) 所示。

使用 `cowplot` 包将直方图与散点图组合在一起。通过 `plot_grid()` 函数中的参数将两幅图分别标注为 A 和 B。使用 `cowplot` 包将直方图与散点图组合在一起。通过 `plot_grid()` 函数中的参数将两幅图分别标注为 A 和 B。

```r
library(cowplot)
# histogram
p1 <- ggplot(myData2, aes(x=values,fill=group)) + 
        geom_histogram()
# scatterplot
p2 <- ggplot(myData, aes(x=col1, y=col2)) +
  geom_point() 

# plot two plots in a grid and label them as A and B
plot_grid(p1, p2, labels = c('A', 'B'), label_size = 12)
```

#figure(image("../figures/cowPlotChp3-1.svg", width: 55.0%),
  caption: [     使用 `cowplot` 包将直方图与散点图组合在一起。通过 `plot_grid()` 函数中的参数将两幅图分别标注为 A 和 B。   ]
)
<fig-cowPlotChp3>

=== ggplot2 与 tidyverse
<ggplot2-and-tidyverse>
`ggplot2` 实际上是一个更大生态系统的一部分。当你想以更复杂的方式使用 `ggplot2`，或者需要 base R 或其他包中不易获得的额外功能时，就需要用到这个生态系统中的包。例如，当你想用 `ggplot2` 绘制更复杂的图形时，需要将数据框转换为 `ggplot()` 函数所需的格式，此时就需要学习 `dplyr`} 和 `tidyr`} 这两个包来进行数据格式化。如果你要处理字符串，`stringr` 包可能提供 base R 中没有的功能。`tidyverse` 中还有许多用户认为有用的包，了解这个 R 包生态系统可能很重要。

#callout[
#strong[想了解更多吗？]

- `ggplot2` 有一本由 Hadley Wickham 编写的免费在线图书：https:\/\/ggplot2-book.org/ \
- `tidyverse` 相关的包及其生态系统在其网站上有所介绍：https:\/\/www.tidyverse.org/.。在那里你可以找到关于 `tidyverse` 包的大量文档和资源。

]
== 函数与控制结构（for、if/else 等）
<functions-and-control-structures-for-ifelse-etc.>
=== 用户自定义函数
<user-defined-functions>
函数的作用是将大段代码转换为可复用的代码片段。一般来说，如果你需要用不同的参数反复执行某些任务，那就是时候编写一个函数了。R 中的函数接受不同的参数并返回确定的输出，这与数学函数十分相似。下面是一个简单的函数，它接受两个参数 `x` 和 `y`，并返回它们平方之和。

```r
sqSum<-function(x,y){
result=x^2+y^2
return(result)
}
# now try the function out
sqSum(2,3)
```

```
## [1] 13
```

函数还可以向终端输出图形和/或消息。下面是一个向终端打印消息的函数：

```r
sqSumPrint<-function(x,y){
result=x^2+y^2
cat("here is the result:",result,"\n")
}
# now try the function out
sqSumPrint(2,3)
```

```
## here is the result: 13
```

有时我们希望只在满足某个条件时才执行代码的某一部分。这个条件可以是对象的类型（例如：如果对象是矩阵，就执行某段代码），也可以更复杂，比如对象的值是否介于某个阈值之间。下面我们来看看如何使用 if 语句。if 语句可以用在代码的任何地方；接下来我们将在一个函数中使用它，来判断 CpG 岛是较长、正常长度还是较短。

```r
cpgi.df <- read.table("intro2R_data/data/subset.cpgi.hg18.bed", header = FALSE)
# function takes input one row
# of CpGi data frame
largeCpGi<-function(bedRow){
 cpglen=bedRow[3]-bedRow[2]+1
 if(cpglen>1500){
    cat("this is large\n")
 }
 else if(cpglen<=1500 & cpglen>700){
    cat("this is normal\n")
 }
 else{
    cat("this is short\n")
 }
}
largeCpGi(cpgi.df[10,])
largeCpGi(cpgi.df[100,])
largeCpGi(cpgi.df[1000,])
```

=== R 中的循环与循环结构
<loops-and-looping-structures-in-r>
当你需要重复执行某个任务或多次运行某个函数时，可以借助循环来实现。循环会一直执行该任务，直到满足某个条件为止。下面的循环称为“for 循环”，它会按顺序将任务执行 10 次。

```r
for(i in 1:10){ # number of repetitions
cat("This is iteration") # the task to be repeated
print(i)
}
```

```
## This is iteration[1] 1
## This is iteration[1] 2
## This is iteration[1] 3
## This is iteration[1] 4
## This is iteration[1] 5
## This is iteration[1] 6
## This is iteration[1] 7
## This is iteration[1] 8
## This is iteration[1] 9
## This is iteration[1] 10
```

上面这个任务没什么实际意义。通常在循环中，你会希望做一些有意义的事情。我们来计算一下之前读入的 CpG 岛的长度。虽然这不是完成该任务最高效的方式，但它是一个很好的循环示例。下面的代码将执行一百次，并计算数据框中前 100 个 CpG 岛的长度（用结束坐标减去起始坐标）。

#strong[注意：]如果你要运行一个重复次数很多的循环，最好先用较少的重复次数试运行并检查结果。这样可以在执行数千次之前，确保循环中的代码是正确的。

```r
# this is where we will keep the lenghts
# for now it is an empty vector
result=c()
# start the loop
for(i in 1:100){
    #calculate the length
    len=cpgi.df[i,3]-cpgi.df[i,2]+1
    #append the length to the result
    result=c(result,len)
}
# check the results
head(result)
```

```
## [1]  277  360  383 1325 3498 1602
```

==== 用 apply 家族函数代替循环
<apply-family-functions-instead-of-loops>
R 还有其他重复执行任务的方式，它们往往比使用循环更高效。它们统称为 "apply" 家族函数，包括 `apply`、`lapply`、`mapply` 和 `tapply`（以及一些其他变体）。所有这些函数都是将给定的函数应用于一组实例，并返回每个实例上该函数的结果。它们之间的区别在于接受的输入类型不同。例如，`apply` 作用于数据框或矩阵，将函数应用于数据结构的每一行或每一列；`lapply` 作用于列表或向量，将一个以列表元素为参数的函数应用于每个元素。接下来我们将演示如何在矩阵上使用 `apply()`。该示例对矩阵的行应用 sum 函数；它实际上就是对矩阵每一行上的值求和，其概念示意见 #ref(<fig-applyConcept>)。

#figure(image("../figures/apply.svg", width: 80.0%),
  caption: [     R 中的 apply() 概念。   ]
)
<fig-applyConcept>

```r
mat=cbind(c(3,0,3,3),c(3,0,0,0),c(3,0,0,3),c(1,1,0,0),c(1,1,1,0),c(1,1,1,0))
result<-apply(mat,1,sum)
result
```

```
## [1] 12  3  5  6
```

```r
# OR you can define the function as an argument to apply()
result<-apply(mat,1,function(x) sum(x))
result
```

```
## [1] 12  3  5  6
```

注意，我们使用了第二个参数，其值为 1，这表示矩阵/数据框的行将作为函数的输入。如果将第二个参数改为 2，则表示列应作为所应用函数的输入。关于 apply() 在列上的操作可视化，参见 #ref(<fig-applyConcept2>)。

#figure(image("../figures/apply2.svg", width: 60.0%),
  caption: [     对列应用 apply() 函数   ]
)
<fig-applyConcept2>

```r
result<-apply(mat,2,sum)
result
```

```
## [1] 9 3 6 2 3 3
```

接下来，我们将使用 `lapply()`，它可以将函数应用于列表或向量。这里要应用的函数是一个简单函数，用于计算给定数字的平方。

```r
input=c(1,2,3)
lapply(input,function(x) x^2)
```

```
## [[1]]
## [1] 1
## 
## [[2]]
## [1] 4
## 
## [[3]]
## [1] 9
```

`mapply()` 是 `apply` 家族的另一个成员，它可以将函数应用于数量不限的向量/列表，就像一个能够把多个向量作为参数来处理的 `lapply` 版本。在这种情况下，`mapply()` 的参数是要应用的函数，以及将作为该函数参数提供的一组参数值。如概念化的 #ref(<fig-mapplyConcept>) 所示，要应用的函数是一个接受两个参数并将其求和的函数。待求和的参数以向量 `Xs` 和 `Ys` 的形式给出。`mapply()` 将求和函数应用于向量 `Xs` 和 `Ys` 中的每一对元素。注意，`mapply` 中输入函数与额外参数的顺序有所不同。

#figure(image("../figures/mapply.svg", width: 50.0%),
  caption: [     mapply() 概念。   ]
)
<fig-mapplyConcept>

```r
Xs=0:5
Ys=c(2,2,2,3,3,3)
result<-mapply(function(x,y) sum(x,y),Xs,Ys)
result
```

```
## [1] 2 3 4 6 7 8
```

==== 在多核上使用 apply 家族函数
<apply-family-functions-on-multiple-cores>
如果你拥有大型数据集，apply 家族函数可能会比较慢（尽管可能仍优于 for 循环）。如果是这种情况，你可以轻松使用 parallel 包中这些函数的并行版本。这些函数本质上会将你的任务分割成更小的块，在单独的 CPU 上运行它们，然后合并这些并行操作的结果。这一概念在下图 #ref(<fig-mcapplyConcept>) 中进行了可视化：`mcapply` 在三个不同的处理器上运行求和函数。每个处理器对数据集的一部分执行求和函数，结果随后被合并，并以单个向量的形式返回，其顺序与输入参数 Xs 和 Ys 相同。

#figure(image("../figures/mcmapply.svg", width: 50.0%),
  caption: [     mcapply() 概念。   ]
)
<fig-mcapplyConcept>

==== R 中的向量化函数
<vectorized-functions-in-r>
上面给出这些例子是为了说明 R 中的函数和循环，因为使用 sum() 的函数并不复杂且易于理解。对于更复杂的函数，你可能需要使用循环和循环结构。实际上，我们用到的大多数操作并不需要循环或循环结构，因为已经有向量化函数能够实现相同的结果——也就是说，如果输入参数是 R 向量，输出也将是向量，因此无需使用循环或向量化。

例如，我们可以不使用 `mapply()` 和 `sum()` 函数，而直接使用 `+` 运算符对 `Xs` 和 `Ys` 求和。

```r
result=Xs+Ys
result
```

```
## [1] 2 3 4 6 7 8
```

为了得到列和或行和，我们可以使用向量化函数 `colSums()` 和 `rowSums()`。

```r
colSums(mat)
```

```
## [1] 9 3 6 2 3 3
```

```r
rowSums(mat)
```

```
## [1] 12  3  5  6
```

不过请记住，R 中并非所有函数都是向量化的，因此应尽量使用那些已向量化的函数。但 apply 家族函数迟早会派上用场。

== 习题
<exercises>
=== R 中的计算
<computations-in-r-1>
+ 使用 `+` 运算符将 2 和 3 相加。\[难度：#strong[初级]\]

+ 使用 `sqrt()` 求 36 的平方根。\[难度：#strong[初级]\]

+ 对 1000 取 log10，使用函数 `log10()`。\[难度：#strong[初级]\]

+ 对 32 取 log2，使用函数 `log2()`。\[难度：#strong[初级]\]

+ 将 2、3 和 4 的和赋值给变量 x。\[难度：#strong[初级]\]

+ 使用 `abs()` 函数求表达式 `5 - 145` 的绝对值。\[难度：#strong[初级]\]

+ 计算 625 的平方根，将其除以 5，并赋值给变量 `x`。例：`y= log10(1000)/5`，前一条语句对 1000 取 log10，将其除以 5，并把所得值赋给变量 y。\[难度：#strong[初级]\]

+ 将上一道练习中得到的值乘以 10000，赋值给变量 x。例：`y=y*5` 将 `y` 乘以 5 并把值赋给 `y`。#strong[关键概念：]计算结果或任意值都可以存储在变量中，我们之后可以重复使用这些变量，并用新值覆盖它们。\[难度：#strong[初级]\]

=== R 中的数据结构
<data-structures-in-r>
#callout[
#set enum(numbering: "1.", start: 10)
+ 使用 `c()` 创建一个由 1、2、3、5 和 10 组成的向量，并将其赋值给 `vec` 变量。例：`vec1=c(1,3,4)` 用 1、3、4 创建一个向量。\[难度：#strong[初级]\]

+ 使用 length() 检查你的向量长度。例：`length(vec1)` 应返回 3。\[难度：#strong[初级]\]

+ 创建一个由 2 到 15 之间所有数字组成的向量。例：`vec=1:6` 创建一个由 1 到 6 之间的数字组成的向量，并将其赋值给 `vec` 变量。\[难度：#strong[初级]\]

+ 使用 `rep()` 函数创建一个由 4 重复 10 次构成的向量。例：`rep(x=2,times=5)` 创建一个由 2 重复 5 次构成的向量。\[难度：#strong[初级]\]

+ 创建一个长度为 4、取值为 TRUE 和 FALSE 的逻辑向量，使用 `c()`。例：`c(TRUE,FALSE)`。\[难度：#strong[初级]\]

+ 创建一个包含基因名 PAX6、ZIC2、OCT4 和 SOX2 的字符向量。例：`avec=c("a","b","c")` 用 a、b 和 c 创建一个字符向量。~\[难度：#strong[初级]\]

+ 使用 `[]` 记法对向量取子集，获取第 5 个和第 6 个元素。例：`vec1[1]` 获取第一个元素。`vec1[c(1,3)]` 获取第 1 个和第 3 个元素。\[难度：#strong[初级]\]

+ 你也可以在 `[]` 中使用逻辑向量对任意向量取子集。运行以下代码：
]

```r
myvec=1:5
# the length of the logical vector 
# should be equal to length(myvec) 
myvec[c(TRUE,TRUE,FALSE,FALSE,FALSE)] 
myvec[c(TRUE,FALSE,FALSE,FALSE,TRUE)]
```

\[难度：#strong[初级]\]

#callout[
#set enum(numbering: "1.", start: 18)
+ `==,>,<, >=, <=` 运算符会创建逻辑向量。请看以下运算的结果：
]

```r
myvec > 3
myvec == 4
myvec <= 2
myvec != 4
```

\[难度：#strong[初级]\]

#callout[
#set enum(numbering: "1.", start: 19)
+ 使用 `myvec[ ]` 中的 `>` 运算符获取上文所述的 `myvec` 中大于 2 的元素。\[难度：#strong[初级]\]

+ 使用 `matrix()` 创建一个 5x3 矩阵（5 行 3 列）。例如：`matrix(1:6,nrow=3,ncol=2)` 用 1 到 6 之间的数字创建一个 3x2 矩阵。\[难度：#strong[初级]\]

+ 当你在 matrix() 中将 `byrow = TRUE` 作为附加参数使用时会发生什么？例如：`mat=matrix(1:6,nrow=3,ncol=2,byrow = TRUE)`。\[难度：#strong[初级]\]

+ 使用 `[]` 记法提取矩阵的前 3 列和前 3 行。\[难度：#strong[初级]\]

+ 提取你之前创建的矩阵的最后两行。例如：`mat[2:3,]` 或 `mat[c(2,3),]` 可提取第 2 行和第 3 行。\[难度：#strong[初级]\]

+ 提取前两列并对结果运行 `class()`。\[难度：#strong[初级]\]

+ 提取第一列并对结果运行 `class()`，与上一题进行比较。\[难度：#strong[初级]\]

+ 创建一个有 3 列 5 行的数据框。确保第一列是数字序列 1:5，第二列是字符向量。例如：`df=data.frame(col1=1:3,col2=c("a","b","c"),col3=3:1) # 3x3 data frame`。记住你需要创建一个 3x5 的数据框。\[难度：#strong[初级]\]

+ 提取前两列和前两行。#strong[提示：]使用与矩阵相同的记法。\[难度：#strong[初级]\]

+ 提取你创建的数据框的最后两行。#strong[提示：]与矩阵使用相同的记法。\[难度：#strong[初级]\]

+ 使用你创建的数据框的列名提取最后两列。\[难度：#strong[初级]\]

+ 使用列名提取第二列。可以像列表那样使用 `[]` 或 `$`；请在两个不同的答案中分别使用这两种方式。\[难度：#strong[初级]\]

+ 提取第一列大于 3 的行。#strong[提示：]可以使用 `>` 运算符得到逻辑向量，而在 `[]` 中取子集时可以使用逻辑向量。\[难度：#strong[初级]\]

+ 提取第一列大于等于 3 的行。\[难度：#strong[初级]\]

+ 将数据框转换为矩阵。#strong[提示：]使用 `as.matrix()`。观察数据框中的数值发生了什么变化。\[难度：#strong[初级]\]

+ 使用 `list()` 函数创建一个列表。你的列表应该有 4 个元素；下面这个有 2 个。例如：`mylist= list(a=c(1,2,3),b=c("apple,"orange"))` \[难度：#strong[初级]\]

+ 使用 `$` 记法选择你创建的列表的第 1 个元素。例如：`mylist$a` 选择名为 "a" 的第一个元素。\[难度：#strong[初级]\]

+ 使用 `$` 记法选择你之前创建的列表的第 4 个元素。\[难度：#strong[初级]\]

+ 使用 `[ ]` 记法选取你列表的第 1 个元素。例如：`mylist[1]` 选取名为 "a" 的第一个元素，你会得到一个只含一个元素的列表。`mylist["a"]` 选取名为 "a" 的第一个元素，你会得到一个只含一个元素的列表。\[难度：#strong[初级]\]

+ 使用 `[ ]` 记法选取你列表的第 4 个元素。\[难度：#strong[初级]\]

+ 使用 factor() 创建一个含 5 个元素的因子。例如：`fa=factor(c("a","a","b"))`。\[难度：#strong[初级]\]

+ 使用 `as.factor()` 将字符向量转换为因子。先用 `c()` 创建一个字符向量，然后再使用 `as.factor()`。\[难度：#strong[中级]\]

+ 使用 `as.character()` 将你上面创建的因子转换为字符型。\[难度：#strong[初级]\]
]

=== 在 R 中读入与写出数据
<reading-in-and-writing-data-out-in-r>
+ 从 compGenomRData 包中读取 CpG 岛（CpGi）数据 `CpGi.table.hg18.txt`。这是一个制表符分隔的文件。将其存储在一个名为 `cpgi` 的变量中。使用

```
cpgFilePath=system.file("extdata",
                "CpGi.table.hg18.txt",
                package="compGenomRData")
```

来获取已安装的 `compGenomRData` 包中的文件路径。\[难度：#strong[初级]\]

#callout[
#set enum(numbering: "1.", start: 2)
+ 对 CpGi 使用 `head()` 查看前几行。\[难度：#strong[初级]\]

+ 为什么下面这段代码不起作用？请参见 `help(read.table)` 中的 `sep` 参数。\[难度：#strong[初级]\]
]

```r
cpgtFilePath=system.file("extdata",
                "CpGi.table.hg18.txt",
                package="compGenomRData")
cpgtFilePath
cpgiSepComma=read.table(cpgtFilePath,header=TRUE,sep=",")
head(cpgiSepComma)
```

#callout[
#set enum(numbering: "1.", start: 4)
+ 在 `read.table()` 中设置 `stringsAsFactors=FALSE` 会发生什么？\[难度：#strong[初级]\]
]

```r
cpgiHF=read.table("intro2R_data/data/CpGi.table.hg18.txt",
                     header=FALSE,sep="\t",
                     stringsAsFactors=FALSE)
```

#callout[
#set enum(numbering: "1.", start: 5)
+ 只读取 CpGi 表的前 10 行。\[难度：#strong[初级/中级]\]

+ 使用 `cpgFilePath=system.file("extdata","CpGi.table.hg18.txt",` `package="compGenomRData")` 获取文件路径，然后使用 `read.table()` 并设置参数 `header=FALSE`。用 `head()` 查看结果。\[难度：#strong[初级]\]

+ 将 CpG 岛写入一个名为 "my.cpgi.file.txt" 的文本文件。将该文件写到你的主文件夹中；在 linux 下可以使用 `file="~/my.cpgi.file.txt"`。`~/` 表示主文件夹。\[难度：#strong[初级]\]

+ 与上一题相同，但这次务必使用 `quote=FALSE`、`sep="\t"` 和 `row.names=FALSE` 参数。将文件保存为 "my.cpgi.file2.txt"，并将其与 "my.cpgi.file.txt" 进行比较。\[难度：#strong[初级]\]

+ 写出 `cpgi` 数据框的前 10 行。#strong[提示：] 使用我们之前学过的数据框取子集方法。\[难度：#strong[初级]\]

+ 写出 `cpgi` 数据框的前 3 列。\[难度：#strong[初级]\]

+ 只写出位于 chr1 上的 CpG 岛。#strong[提示：] 使用 `[]` 进行取子集，并用 `==` 运算符传入一个逻辑向量。\[难度：#strong[初级/中级]\]

+ 使用 `header=FALSE` 读取另外两个数据集 "rn4.refseq.bed" 和 "rn4.refseq2name.txt"，并分别赋值给 df1 和 df2。它们同样包含在 compGenomRData 包中，你可以使用 `system.file()` 函数获取文件路径。\[难度：#strong[初级]\]

+ 使用 `head()` 查看上述数据框中的内容。\[难度：#strong[初级]\]

+ 使用 `merge()` 合并数据集，并将结果赋值给名为 'new.df' 的变量，然后使用 `head()` 查看结果。\[难度：#strong[中级]\]
]

=== R 中的绘图
<plotting-in-r>
请运行以下代码片段，以便完成其余练习。

```r
set.seed(1001)
x1=1:100+rnorm(100,mean=0,sd=15)
y1=1:100
```

+ 使用上面生成的 `x1` 和 `y1` 向量绘制散点图。\[难度：#strong[初级]\]

+ 使用 `main` 参数为 `plot()` 添加标题，如 `plot(x,y,main="title")` 所示。\[难度：#strong[初级]\]

+ 使用 `xlab` 参数设置 x 轴标签，使用 `ylab` 参数设置 y 轴标签。\[难度：#strong[初级]\]

+ 得到图形后，在 R 控制台中运行以下表达式，看看 `mtext(side=3,text="hi there")` 的作用。#strong[提示：]`mtext` 代表边距文本（margin text）。\[难度：#strong[初级]\]

+ 看看 `mtext(side=2,text="hi there")` 的作用，并在执行后检查你的图形。\[难度：#strong[初级]\]

+ 使用 #emph[mtext()] 和 #emph[paste()] 在图形上添加边距文本。你可以将 `paste()` 作为 `mtext()` 中的 'text' 参数。#strong[提示：]`mtext(side=3,text=paste(...))`。请参考下文 `paste()` 的用法。\[难度：#strong[初级/中级]\]

```r
paste("Text","here")
```

```
## [1] "Text here"
```

```r
myText=paste("Text","here")
myText
```

```
## [1] "Text here"
```

#callout[
#set enum(numbering: "1.", start: 7)
+ `cor()` 用于计算两个向量之间的相关性。Pearson 相关是度量两个变量 X 和 Y 之间线性相关（依赖）程度的指标。请尝试对 `x1` 和 `y1` 变量使用 `cor()` 函数。\[难度：#strong[中级]\]

+ 尝试使用 `mtext()`、`cor()` 和 `paste()` 在散点图上显示相关系数。\[难度：#strong[中级]\]

+ 使用 `col` 参数更改图形的颜色。例如：`plot(x,y,col="red")`。\[难度：#strong[初级]\]

+ 将 `pch=19` 作为 `plot()` 命令中的一个参数使用。\[难度：#strong[初级]\]

+ 将 `pch=18` 作为 `plot()` 命令的一个参数使用。\[难度：#strong[初级]\]

+ 使用 `hist()` 函数绘制 `x1` 的直方图。直方图是数据分布的一种图形化表示。\[难度：#strong[初级]\]

+ 你可以使用 'col' 参数更改颜色，使用 'xlab'、'ylab' 参数添加标签，并使用 'main' 参数添加标题。请在直方图中尝试所有这些操作。\[难度：#strong[初级]\]

+ 用 `boxplot()` 为 y1 绘制箱线图。\[难度：#strong[初级]\]

+ 在同一幅图中绘制 `x1` 和 `y1` 这两个向量的箱线图。\[难度：#strong[初级]\]

+ 在 boxplot 中使用 `horizontal = TRUE` 参数。\[难度：#strong[初级]\]

+ 使用 `par(mfrow=c(2,1))` 绘制多幅图

  - 运行 `par(mfrow=c(2,1))`
  - 绘制箱线图
  - 绘制直方图 \[难度：#strong[初级/中级]\]

+ 做与上面相同的事情，但这次使用 `par(mfrow=c(1,2))`。\[难度：#strong[初级/中级]\]

+ 使用 Rstudio 中的 "Export" 按钮保存你的图形。\[难度：#strong[初级]\]

+ 你可以绘制散点图来展示点的密度，而不是展示点本身。如果直接使用点，图形如下所示：
]

```r
x2=1:1000+rnorm(1000,mean=0,sd=200)
y2=1:1000
plot(x2,y2,pch=19,col="blue")
```

如果使用 `smoothScatter()` 函数，得到的将是密度。

```r
smoothScatter(x2,y2,
              colramp=colorRampPalette(c("white","blue",
                                         "green","yellow","red"))) 
```

现在，使用 `colramp=heat.colors` 参数进行绘图，然后通过以下参数使用自定义的颜色标度。

```
colramp = colorRampPalette(c("white","blue", "green","yellow","red")))
```

\[难度：#strong[初级/中级]\]

=== 函数与控制结构（for、if/else 等）
<functions-and-control-structures-for-ifelse-etc.-1>
按照如下方式读取 CpG 岛数据，用于后续的练习。

```r
cpgtFilePath=system.file("extdata",
                "CpGi.table.hg18.txt",
                package="compGenomRData")
cpgi=read.table(cpgtFilePath,header=TRUE,sep="\t")
head(cpgi)
```

```
##   chrom chromStart chromEnd     name length cpgNum gcNum perCpg perGc obsExp
## 1  chr1      18598    19673 CpG: 116   1075    116   787   21.6  73.2   0.83
## 2  chr1     124987   125426  CpG: 30    439     30   295   13.7  67.2   0.64
## 3  chr1     317653   318092  CpG: 29    439     29   295   13.2  67.2   0.62
## 4  chr1     427014   428027  CpG: 84   1013     84   734   16.6  72.5   0.64
## 5  chr1     439136   440407  CpG: 99   1271     99   777   15.6  61.1   0.84
## 6  chr1     523082   523977  CpG: 94    895     94   570   21.0  63.7   1.04
```

+ 使用直方图检查 perGc 列中的值。数据中的 'perGc' 列表示 GC 百分比 =\> C+G 核苷酸所占的百分比。\[难度：#strong[初级]\]

+ 为 'perGc' 列绘制箱线图。\[难度：#strong[初级]\]

+ 使用 if/else 结构判断给定的 GC 百分比是高、低还是中等。如果是低、高或中等：低 \< 60，高\>75，中等介于 60 和 75 之间；请使用大于或小于运算符 `<` 或 `>`。在下面代码中写有 'YOU\_FILL\_IN' 的地方填入相应的值。\[难度：#strong[中级]\]

```r
GCper=65

  # check if GC value is lower than 60, 
  # assign "low" to result
  if('YOU_FILL_IN'){
    result="low"
    cat("low")
  }
  else if('YOU_FILL_IN'){  # check if GC value is higher than 75,      
                           #assign "high" to result
    result="high"
    cat("high")
  }else{ # if those two conditions fail then it must be "medium"
    result="medium"
  }

result
```

#callout[
#set enum(numbering: "1.", start: 4)
+ 编写一个函数，输入一个 GC 百分比值，判断它是低、高还是中等：低 \< 60，高 \>75，中等则介于 60 和 75 之间。在下面代码中写有 'YOU\_FILL\_IN' 的地方填入相应的值。\[难度：#strong[中级/高级]\]
]

```
GCclass<-function(my.gc){
  
  YOU_FILL_IN
  
  return(result)
}
GCclass(10) # should return "low"
GCclass(90) # should return "high"
GCclass(65) # should return "medium"
```

#callout[
#set enum(numbering: "1.", start: 5)
+ 使用 for 循环为下面的 `gcValues` 获取 GC 百分比类别。请使用你在上面编写的函数。\[难度：#strong[中级/高级]\]
]

```
gcValues=c(10,50,70,65,90)
for( i in YOU_FILL_IN){
  YOU_FILL_IN
}
```

#callout[
#set enum(numbering: "1.", start: 6)
+ 使用 `lapply` 为 `gcValues` 获取 GC 百分比类别。\[难度：#strong[中级/高级]\]
]

```r
vec=c(1,2,4,5)
power2=function(x){ return(x^2)  }
    lapply(vec,power2)
```

#callout[
#set enum(numbering: "1.", start: 7)
+ 使用 sapply 获取值，为 `gcValues` 得到 GC 百分比类别。\[难度：#strong[中级]\]

+ 有没有办法在不使用 if/else 结构和循环的情况下，确定给定的 `GCpercentages` 向量中各元素的 GC 百分比类别？如果有，你会怎么做？#strong[提示：] 使用 \< 和 \> 运算符进行取子集。\[难度：#strong[中级]\]
]
