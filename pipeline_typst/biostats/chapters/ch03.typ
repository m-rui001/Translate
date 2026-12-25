#import "../template.typ": *

= 第 3 章　数据可视化


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/xkcd-plotting.svg", width: 45%))
]


数据可视化有（至少）两种类型。第一种帮助科学家探索数据，并对其中起作用的复杂过程有所发现。另一种可视化则以信息丰富、清晰且具视觉吸引力的方式展示研究结果，便于向他人展示，并最终纳入论文发表。


这两类可视化都可以用 R 来完成。事实上，R 提供了多套图形系统。这是因为 R 具有可扩展性，而且多年来 R 图形的发展主要不是通过替换旧函数，而是通过添加软件包来实现的。每套图形系统都有各自的优势和局限。本章我们将认识其中两套。首先，我们粗略了解一下 R 基础绘图函数#footnote[这些函数位于 #strong[#link("https://cran.r-project.org/web/packages/graphics/")[graphics];]; 软件包中，该包随每个基础 R 安装一同提供。];，随后将转向 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];];。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/Automatisches_Zeichengeraet_ZUSE_Z64_ubt_web.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.1　ZUSE Plotter Z64 绘图仪（1961 年发布）。来源：#link("https://en.wikipedia.org/wiki/Plotter")[https:\/\/en.wikipedia.org/wiki/Plotter];。]]
]


R 基础图形在历史上出现最早：简单、过程式，其概念源自“在画布上作图”。针对不同类型的图形有专门的函数。这些函数调用起来很容易——但当你想把它们组合起来构建更复杂的图形，或者将一个函数替换为另一个时，很快就会变得混乱，甚至无法实现。用户直接把图（plot 一词可追溯到最早的一些图形设备——见图 3.1）“画”到一块（概念上的）画布上。用户必须显式地处理诸如为边距、坐标轴标签、标题、图例、子面板分配多少空间之类的决策；而且一旦某个元素被“画”上去，就无法移动或擦除。


还有一种更高级的方法：在#emph[图形语法];中，图形由模块化的逻辑单元构建而成，因此我们可以用直观且易于解读的方式，轻松尝试对数据采用不同的可视化类型，就像在人类语言中可以随意替换句子中的成分一样。这里没有画布或绘图仪的概念，用户只需以 R 对象的形式，向 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 提供她想要的图形的高层描述，渲染引擎就会对整个场景进行统筹布局，并在输出设备上完成渲染。


== 3.1　本章目标


在本章中，我们将：


- 学习如何通过可视化快速、灵活地探索数据集。
- 为科学报告和出版物创建美观且直观的图形。
- 回顾 R 基础绘图的基础知识。
- 理解#emph[图形语法];概念背后的逻辑。
- 介绍 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 的 #raw("ggplot"); 函数。
- 了解如何绘制一维、二维乃至三到五维的数据，并探索分面。
- 为分子生物学数据创建“沿基因组”图形（或沿其他序列，如肽段）。
- 讨论交互式图形的一些可选方案。


== 3.2　R 基础绘图


最基本的函数是 #raw("plot");。在下面的代码中（输出结果见图 3.2），它被用来绘制酶联免疫吸附测定（ELISA）实验的数据。该实验用于定量测定降解 DNA 的脱氧核糖核酸酶（DNase）的活性。数据保存在 R 对象 #raw("DNase"); 中，它随 R 基础包一并提供，使用十分方便。对象 #raw("DNase"); 是一个数据框，其各列分别为 #raw("Run");（实验批次）、#raw("conc");（所用的蛋白质浓度）和 #raw("density");（测得的光密度）。


```r
head(DNase)
```


```
  Run       conc density
1   1 0.04882812   0.017
2   1 0.04882812   0.018
3   1 0.19531250   0.121
4   1 0.19531250   0.124
5   1 0.39062500   0.206
6   1 0.39062500   0.215
```


```r
plot(DNase$conc, DNase$density)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-basicplotting1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.2　DNase 的 ELISA 实验中浓度与密度的关系图。]]
]


这个基本图形可以进一步定制，例如通过参数 #raw("xlab");、#raw("ylab"); 和 #raw("pch");（绘图字符）来更改绘图符号和坐标轴标签，如图 3.3 所示。变量的相关信息存储在对象 #raw("DNase"); 中，我们可以用 #raw("attr"); 函数来访问它。


```r
plot(DNase$conc, DNase$density,
  ylab = attr(DNase, "labels")$y,
  xlab = paste(attr(DNase, "labels")$x, attr(DNase, "units")$x),
  pch = 3,
  col = "blue")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-basicplotting2-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.3　与图 3.2 相同的数据，但使用了更清晰的坐标轴标签和不同的绘图符号。]]
]


#callout("warning", [问题 3.1])[
为数据框的列附加“元数据”，例如更详细的描述、物理单位、来源信息等，似乎是一个很有用的功能。像 #raw("DNase"); 对象这种存储元数据的方式，在整个 R 生态系统中是否已经标准化或被广泛采用？还有没有其他标准化或常见的方法可以做到这一点？

]


#callout("note", [解答])[
在常规的 R #emph[data.frame]; 中，并没有良好或被广泛使用的基础设施来实现这一点，tidyverse（#emph[data\_frame];、#emph[tibble];）中也没有。但可以看看 Bioconductor 包 #strong[#link("https://bioconductor.org/packages/S4Vectors/")[S4Vectors];]; 中的 #emph[DataFrame]; 类。它除了其他用途外，还被用来为 #emph[SummarizedExperiment]; 的行和列添加注释。

]


除了散点图，我们还可以使用内置函数来创建直方图和箱线图（图 3.4）。


```r
hist(DNase$density, breaks=25, main = "")
boxplot(density ~ Run, data = DNase)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-basicplotting3-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-basicplotting3-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.4　(a) ELISA 实验所得密度的直方图，(b) 按实验批次分层的这些数值的箱线图。由于批次是以文本字符串形式存储的，因此各箱沿坐标轴按字典序排列。我们可以使用 R 的类型转换函数来实现按数值排序。]]
]


箱线图便于在紧凑的空间中并排展示多个分布。我们将在 3.6 节进一步讨论如何绘制多个单变量分布。


R 的基础绘图函数非常适合对数据进行快速的交互式探索；但如果我们想创建更复杂的图形，很快就会遇到它们的局限。我们将使用一个名为“图形语法”（grammar of graphics）的可视化框架，它由 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 包实现，能够以逻辑清晰、优雅的方式逐步构建高质量图形。首先，让我们引入并加载一个示例数据集。


== 3.3　一个示例数据集


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/Yusukecells-2_web.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.5　E3.5 小鼠囊胚的单层免疫荧光图像，分别用原始内胚层标志物 Serpinh1（蓝色）、Gata6（红色）和 Nanog（绿色）染色。]]
]


为了充分体验 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 的功能，我们需要一个足够大且具有一定复杂性的数据集，以便能从多个不同角度进行切分和观察。我们将使用一个基因表达微阵列数据集，它记录了来自小鼠胚胎早期发育不同时间点约 100 个单细胞的转录组。哺乳动物胚胎最初只是一个单细胞——受精卵。经过一波波同步的细胞分裂，受精卵增殖为一团细胞，这些细胞起初彼此之间看不出任何差异。但到了某个时刻，细胞开始选择不同的命运。通过越来越精细的特化，逐渐产生完整有机体所需的各种细胞类型和组织。#raw("Ohnishi et al. ( 2014 )");所解释的这项实验，目的在于研究胚胎中第一次对称性破缺事件相关的基因表达变化。我们会在后续内容中进一步介绍这些数据。更多细节可参见原论文以及 Bioconductor 数据包 #strong[#link("https://bioconductor.org/packages/Hiiragi2013/")[Hiiragi2013];]; 的文档。我们首先加载数据：


#aside-note[遗憾的是，这个数据对象的名称是相当笼统的 #raw("x");，而不是一个更具描述性的名称。为避免命名冲突，最务实的解决方案或许是运行如下代码：#raw("esHiiragi = x; rm(list=\"x\")");。]


```r
library("Hiiragi2013")
data("x")
dim(Biobase::exprs(x))
```


```
[1] 45101   101
```


只需在 R 提示符下输入 #raw("x");，就可以打印出 #emph[ExpressionSet]; 对象 #raw("x"); 更详细的摘要。数据矩阵的 101 列（上面通过 #strong[#link("https://bioconductor.org/packages/Biobase/")[Biobase];]; 包的 #raw("exprs"); 函数访问）对应各个样本（每个样本都是一个单细胞），45101 行对应芯片所检测的基因，所用芯片为 Affymetrix mouse4302 芯片。数据使用 RMA 方法进行了标准化 #raw("( Irizarry et al. 2003 )");。原始数据也可在该包中获取（数据对象 #raw("a");），并可在 EMBL-EBI 的 ArrayExpress 数据库中以登录号 E-MTAB-1681 获取。


我们来看看关于样本有哪些可用的信息#footnote[记号 \#CAB2D6 是一种颜色的 RGB 坐标的十六进制表示；更多内容见 3.10.2 节。];。


```r
head(pData(x), n = 2)
```


```
        File.name Embryonic.day Total.number.of.cells lineage genotype
1 E3.25  1_C32_IN         E3.25                    32               WT
2 E3.25  2_C32_IN         E3.25                    32               WT
          ScanDate sampleGroup sampleColour
1 E3.25 2011-03-16       E3.25      #CAB2D6
2 E3.25 2011-03-16       E3.25      #CAB2D6
```


所提供的信息既包含关于细胞本身的信息（即获取细胞所用胚胎的年龄、大小和基因型），也包含技术性信息（扫描日期、原始数据文件名）。按照惯例，小鼠胚胎的发育时间以天为单位度量，并报告为例如 #raw("E3.5"); 这样的形式。此外，论文作者根据年龄、基因型和细胞谱系，将细胞划分为 8 个生物学组（#raw("sampleGroup");），并定义了一套配色方案来表示这些组（#raw("sampleColour");#footnote[数据集中的这个标识符使用的是英式拼写。在本书的其他地方，我们一律使用美式拼写（color）。#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 包通常两种拼写都能接受。];）。使用下面的代码（解释见下文），我们定义一个小型数据框 #raw("groups");，其中包含每个组的汇总信息：细胞数量和首选颜色。


```r
library("dplyr")
groups = group_by(pData(x), sampleGroup) |>
  summarise(n = n(), color = unique(sampleColour))
groups
```


```
# A tibble: 8 × 3
  sampleGroup         n color  
  <chr>           <int> <chr>  
1 E3.25              36 #CAB2D6
2 E3.25 (FGF4-KO)    17 #FDBF6F
3 E3.5 (EPI)         11 #A6CEE3
4 E3.5 (FGF4-KO)      8 #FF7F00
5 E3.5 (PE)          11 #B2DF8A
6 E4.5 (EPI)          4 #1F78B4
7 E4.5 (FGF4-KO)     10 #E31A1C
8 E4.5 (PE)           4 #33A02C
```


组名中包含 #raw("FGF4-KO"); 的那些组，其细胞来自敲除了 FGF4 基因的胚胎。FGF4 是细胞分化的重要调控因子。从 E3.5 开始，野生型细胞（未敲除 FGF4）会经历第一次对称性破缺事件，分化为不同的细胞谱系，即上胚层（EPI，多能性）和原始内胚层（PE）。


由于上面的代码块是我们第一次遇到管道操作符 #raw("|>"); 以及 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包中的函数 #raw("group_by"); 和 #raw("summarise");，让我们来解读一下这段代码。首先是管道 #raw("|>");#footnote[#raw("|>"); 是管道操作符，自 2021 年发布的 R 4.1 版本起已随 base R 一同提供。而 #strong[#link("https://cran.r-project.org/web/packages/magrittr/")[magrittr];]; 包早在很久之前就提供了 #raw("%>%"); 操作符，其语义类似但不完全相同，此外还提供了若干其他与管道相关的操作符，例如 #raw("%<>%"); 和 #raw("%T>%");。由于本书的大部分内容是在 2021 年之前撰写的，许多地方使用的是 #strong[#link("https://cran.r-project.org/web/packages/magrittr/")[magrittr];]; 的 #raw("%>%"); 操作符。在本书的维护过程中，我们会不时地把 #raw("%>%"); 更新为 #raw("|>");，比如这里展示的代码。];。一般来说，管道的作用是让嵌套的函数调用更易于人类阅读。下面两行代码在 R 中是等价的。


```r
f(x) |> g(y) |> h()
h(g(f(x), y))
```


它的意思是：“先求值 #raw("f(x)");，然后把结果作为第一个参数传给函数 #raw("g");，同时把 #raw("y"); 作为第二个参数传给 #raw("g");。接着把 #raw("g"); 的输出传给函数 #raw("h");。”你可以这样无限地重复下去。尤其是当参数 #raw("x"); 和 #raw("y"); 本身就是复杂的表达式，或者涉及一长串函数调用时，第一种写法往往更易读。


#raw("group_by"); 函数只是给数据框“打上标记”，注明后续的所有操作不应一次性作用于整个数据框，而应作用于由因子 #raw("sampleGroup"); 定义的数据块。最后，#raw("summarise"); 计算汇总统计量；例如可以是 #raw("mean");、#raw("sum");；在本例中，我们只计算每个数据块的行数 #raw("n()");，以及出现最多的颜色。


== 3.4　ggplot2


#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 是 Hadley Wickham 开发的一个包#raw("( Wickham 2016 )");，它实现了#strong[图形语法];（grammar of graphics）的思想——这一概念由 Leland Wilkinson 在其同名著作中提出#raw("( Wilkinson 2005 )");。我们将在本章探索它的一部分功能，在本书其余部分你还会看到许多使用示例。该包的完整文档可以在#link("https://ggplot2.tidyverse.org")[其网站上];找到。在线文档包含了本章介绍的每种图形类型（以及更多类型）的示例用例，是绘图时非常宝贵的资源。


让我们先加载这个包，然后重新绘制图 3.2 中的简单图形。


```r
library("ggplot2")
ggplot(DNase, aes(x = conc, y = density)) + geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-figredobasicplottingwithggplot-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.6　我们用 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 绘制的第一幅图，与 base 绘图系统绘制的图 3.2 类似。]]
]


我们刚刚用图形语法写出了第一个“句子”。让我们来解析这个句子。首先，我们指定了包含数据的 dataframe,即 #raw("DNase");。#raw("aes"); 参数(它代表 #strong[aesthetic];,即美学映射)指明了我们想分别映射到 $x$ 轴和 $y$ 轴的变量。最后，我们通过添加函数 #raw("geom_point"); 的调用结果，声明希望图形使用点(而不是线或条形图)来呈现。


现在让我们转向小鼠单细胞数据，使用 #raw("ggplot"); 函数绘制 8 个分组各自的样本数量，结果如图 3.7 所示。


```r
ggplot(groups, aes(x = sampleGroup, y = n)) +
  geom_bar(stat = "identity")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-qplot1-1.svg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.7　用 #raw("ggplot"); 函数根据小鼠单细胞数据中各分组大小的表格生成的条形图。]]
]


通过 #raw("geom_bar");,我们告诉 #raw("ggplot");,我们希望每个数据项(#raw("groups"); 的每一行)都用一个条形来表示。条形是几何对象(#strong[geom];,这是 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 包的术语)的一个例子，#raw("ggplot"); 能识别这类对象。我们在图 3.6 中已经见过另一种此类对象：点，由 #raw("geom_point"); 函数表示。稍后我们还会遇到许多其他的 geom。我们使用 #raw("aes"); 来表明希望分组沿 $x$ 轴显示，数量沿 $y$ 轴显示。最后，我们向 #raw("geom_bar"); 函数提供了参数 #raw("stat = \"identity\"");(换句话说，什么都不做)，否则它会尝试计算数据的直方图(#raw("stat"); 的默认值是 #raw("\"count\"");)。#raw("stat"); 是 #strong[statistic];(统计量)的缩写，指任何作用于数据的函数。除了 identity 和 count 统计量之外，还有其他统计量，例如平滑、求平均、分箱，或其他以某种方式约简数据的操作。


这些概念——数据、几何对象、统计量——是图形语法的一些组成部分，正如名词、动词和副词是英语句子的组成部分一样。


#callout("tip", [任务])[
交换 $x$ 和 $y$ 美学映射，生成一个水平条形图。

]


图 3.7 中的图形已经不错了，但仍有几处可以改进的地方。我们可以为条形使用颜色，帮助我们快速看出哪根条形对应哪个分组。如果我们在多幅图形中使用同一套配色方案，这一点尤其有用。为此，我们来定义一个命名向量 #raw("groupColor");，其中包含我们为 #raw("sampleGroup"); 的每个可能取值所期望的颜色。#footnote[这些信息与数据框 #raw("groups"); 中 #raw("sampleGroup"); 和 #raw("color"); 两列的信息完全等价；我们只是适应了 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 要求以命名向量形式提供这一信息的事实。];


```r
groupColor = setNames(groups$color, groups$sampleGroup)
```


图 3.7 中还需要修正的另一个问题是条形标签的可读性。目前它们相互挤在一起——当标签使用描述性名称时，这是一个常见问题。


```r
ggplot(groups, aes(x = sampleGroup, y = n, fill = sampleGroup)) +
  geom_bar(stat = "identity") +
  scale_fill_manual(values = groupColor, name = "Groups") +
  theme(axis.text.x = element_text(angle = 90, hjust = 1))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-qplot2-1.svg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.8　与图 3.7 类似，但条形带有颜色，条形标签也更清晰。]]
]


这句代码现在已经比较长、比较复杂了。让我们来剖析一下。我们在 #raw("aes"); 函数中添加了一个参数 #raw("fill");，用以表明我们希望条形依据 #raw("sampleGroup"); 来着色（填充）（在本例中，它恰好同时也是 #raw("x"); 参数的取值，但情况并非总是如此）。此外，我们还添加了一次对 #raw("scale_fill_manual"); 函数的调用，该函数的输入是一个颜色映射（color map）——即从变量的可能取值到相应颜色的映射——以命名向量的形式给出。我们还为这个颜色映射指定了标题（注意，在更复杂的图形中，可能同时涉及多个不同的颜色映射）。如果我们省略了对 #raw("scale_fill_manual"); 的调用，#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 就会使用它自己默认选择的颜色。我们还添加了一次对 #raw("theme"); 的调用，表明我们希望将 $x$ 轴的标签旋转 90 度并右对齐（#raw("hjust");；默认设置是居中对齐）。


=== 3.4.1　数据流


函数 #raw("ggplot"); 要求数据以数据框的形式提供。如果数据存放在矩阵、若干独立的向量或其他类型的对象中，就需要先进行转换。包括 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 和 #strong[#link("https://cran.r-project.org/web/packages/broom/")[broom];]; 在内的多个软件包都为此提供了相应的工具。我们将在 13.10 节中更详细地讨论这个问题，而且你会在全书各处看到此类转换的示例。


#aside-note[这既包括 R 基础包中的 #emph[data.frame];，也包括 tidyverse 中 #strong[#link("https://cran.r-project.org/web/packages/tibble/")[tibble];]; 软件包提供的 #emph[tibble];（以及与之同义的 #emph[data\_frame];）类。]


调用 #raw("ggplot"); 所得到的结果是一个 #emph[ggplot]; 对象。让我们回顾一下前面出现过的一段代码：


```r
gg = ggplot(DNase, aes(x = conc, y = density)) + geom_point()
```


现在，我们已经把 #raw("ggplot"); 的输出赋值给了对象 #raw("gg");，而不是把它直接发送到控制台——在控制台中，它会被“打印”出来并生成图 3.6。这种情况与你在 R 控制台工作时所熟悉的情形完全类似：当你输入诸如 #raw("1+1"); 这样的表达式并按下“回车”键时，结果就会被打印出来。而当表达式是一条赋值语句（例如 #raw("s = 1+1");）时，副作用便会发生（名称 #raw("\"s\""); 被绑定到内存中一个代表 #raw("1+1"); 值的对象上），但不会打印任何内容。类似地，当表达式作为通过 #raw("source"); 调用的脚本的一部分被求值时，它也不会被打印。因此，上面的代码同样不会产生任何图形输出，因为没有调用 #raw("print"); 方法。要打印 #raw("gg");，可以输入它的名称（在交互式会话中），或者对它调用 #raw("print");：


```r
gg
print(gg)
```


=== 3.4.2　保存图形


#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 有一个内置的图形保存函数，名为 #raw("ggsave");：


```r
ggplot2::ggsave("DNAse-histogram-demo.pdf", plot = gg)
```


存储图形有两种主要方式：矢量图形和光栅（像素）图形。在矢量图形中，图形被存储为一系列几何图元，例如点、线、曲线、形状和排版字符。在 R 中，将图形保存为矢量图形格式时的首选格式是 PDF。在光栅图形中，图形则被存储在点阵数据结构中。光栅格式的主要局限在于其分辨率有限，而分辨率取决于可用像素的数量。在 R 中，最常用的光栅图形输出设备是 #raw("png");。一般来说，最好将图形保存为矢量图形格式，因为之后随时可以把矢量图形文件转换成任意所需分辨率的光栅格式，而反过来则相当困难。你肯定不希望自己演讲或论文中的图形因为像素化伪影而显得糟糕吧！


== 3.5　图形语法


#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 图形语法的组成部分包括


+ 一个或多个数据集，
+ 一个或多个几何对象，用于作为数据的视觉呈现形式——例如点、线、矩形、等高线，
+ 对数据中的变量如何映射到几何对象的视觉属性（美学）的描述，以及相应的标度（例如线性、对数、秩），
+ 一个或多个坐标系，
+ 统计汇总规则，
+ 分面设定，即利用多个相似的子图来查看同一数据的各个子集，
+ 影响布局和渲染的可选参数，例如文字大小、字体与对齐方式、图例位置。


在上面的示例（图 3.7 和图 3.8）中，数据集是 #raw("groupsize");，变量是 #raw("groupsize"); 的数值以及名称，我们分别将它们映射到 $y$ 轴和 $x$ 轴这两个美学属性上；标度在 $y$ 上是线性的，在 $x$ 轴上则是基于秩的（条形按字母数字顺序排列，且每条宽度相同）；几何对象则是矩形条形。


上面列表中的第 4–7 项是可选的。如果不指定它们，则会使用笛卡尔坐标系，统计汇总为平凡(恒等)变换，并且不生成任何分面或子图(稍后我们会在 3.8 节中看到例子)。前三项是必需的：一个有效的 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];];“句子”必须至少包含这三项中的每一项。


事实上，#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 对图形语法的实现允许你多次使用同一类型的组件，这被称为#strong[图层];(layers)#raw("( Wickham 2010 )");。例如，下面的代码在同一幅图中对同一数据使用了三种几何对象：点、一条线和一个置信区间带。


```r
dftx = data.frame(t(Biobase::exprs(x)), pData(x))
ggplot( dftx, aes( x = X1426642_at, y = X1418765_at )) +
  geom_point( shape = 1 ) +
  geom_smooth( method = "loess" )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-scp2layers1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.9　一个包含三个图层的散点图，展示同一数据的不同统计量：点(#raw("geom_point");)、平滑回归线以及置信区间带(后两者来自 #raw("geom_smooth");)。]]
]


这里我们需要把基因表达数据（#raw("Biobase::exprs(x)");）和样本注释数据（#raw("pData(x)");整合到同一个数据框 #raw("dftx"); 中——因为这是 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 函数最容易接受的输入格式（详见第 13.10 节）。


我们还可以通过使用颜色来进一步增强图形——由于图 3.9 中的每个点对应一个样本，因此利用对象 #raw("x"); 中的 #raw("sampleColour"); 信息是合理的。


```r
ggplot(dftx, aes(x = X1426642_at, y = X1418765_at))  +
  geom_point(aes(color = sampleGroup), shape = 19) +
  scale_color_manual(values = groupColor, guide = "none") +
  geom_smooth(method = "loess")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-scp2layers2-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.10　与图 3.9 相同，但额外按时间点和细胞谱系（如图 3.8 中所定义）对点着色。现在我们可以看到，基因 Timd2（由探针 1418765\_at 检测，对应 y 轴）的表达值在早期时间点持续较高，而在第 3.5 天和第 4.5 天的 EPI 样本中其表达下降。在 FGF4-KO 中，这种下降有所延迟——在 E3.5 时，其表达仍然很高。相反，基因 Fn1（1426642\_at，对应 x 轴）在早期时间点不表达，随后在第 3.5 天和第 4.5 天表达上调。PE 样本（绿色）表现出高度的细胞间变异。]]
]


#callout("warning", [问题 3.2])[
在上面的代码中，我们只为 #raw("geom_point"); 图层定义了 #raw("color"); 美学映射（#raw("aes");），而 #raw("x"); 和 #raw("y"); 美学映射则是对所有图层定义的。如果我们把 #raw("color"); 美学映射设置为对所有图层生效，即把它移到 #raw("ggplot"); 的参数列表中，会发生什么？

]


#callout("warning", [问题 3.3])[
像图 3.9 和图 3.10 那样，在散点图数据上总是配合一条回归线来可视化，是否总是有意义的？

]


顺便提一句，如果我们想弄清楚这些探针标识符靶向哪些基因、这些基因可能有什么功能，可以调用：


#aside-note[注意，这里我们需要使用原始的特征标识符（例如“1426642\_at”，不带前导的“X”）。这是微阵列芯片制造商、Bioconductor 注释包以及对象 #raw("x"); 内部所采用的记法。我们前面在处理 #raw("dftx"); 时使用的前导“X”，是在构造函数 #raw("data.frame"); 创建 #raw("dftx"); 的过程中插入的，因为其参数 #raw("check.names"); 默认被设为 #raw("TRUE");。当然，我们也可以通过设置 #raw("check.names = FALSE"); 来保留原始的标识符记法，但那样一来，我们的代码（例如对 #raw("aes()"); 的调用）就需要在标识符两侧加上反引号，以确保 R 能正确解析它们。]


#aside-note[注意这里使用 #raw("::"); 运算符，通过包含包名的完全限定名称来调用 #raw("select"); 函数。我们在第 2 章中已经见过这种用法。]


```r
library("mouse4302.db")
```


```r
AnnotationDbi::select(mouse4302.db,
   keys = c("1426642_at", "1418765_at"), keytype = "PROBEID",
   columns = c("SYMBOL", "GENENAME"))
```


```
     PROBEID SYMBOL                                            GENENAME
1 1426642_at    Fn1                                       fibronectin 1
2 1418765_at  Timd2 T cell immunoglobulin and mucin domain containing 2
```


在使用 #raw("ggplot"); 时，通常只需要指定数据、美学映射和一个几何对象即可。大多数几何对象会隐式地调用一种合适的默认统计汇总方式。例如，如果使用 #raw("geom_smooth");，那么 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 默认使用 #raw("stat = \"smooth\""); 并显示为一条线；如果使用 #raw("geom_histogram");，数据会被分箱，并以条形图的形式显示结果。下面是一个例子：


```r
dfx = as.data.frame(Biobase::exprs(x))
ggplot(dfx, aes(x = `20 E3.25`)) + geom_histogram(binwidth = 0.2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-hists-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.11　某个特定样本（第 20 号细胞，来自 E3.25 天）的探针信号强度直方图。]]
]


#callout("warning", [问题 3.4])[
对象 #raw("dfx"); 和 #raw("dftx"); 之间有什么区别？为什么我们需要同时创建这两个对象？

]


让我们回到前面的条形图例子。


```r
pb = ggplot(groups, aes(x = sampleGroup, y = n))
```


这会创建一个绘图对象 #raw("pb");。如果我们尝试显示它，会得到一张空图，因为我们还没有指定要使用哪种几何对象。到目前为止，#raw("pb"); 对象中只有数据和美学映射（图 3.12）。


```r
class(pb)
```


```
[1] "ggplot2::ggplot" "ggplot"          "ggplot2::gg"     "S7_object"      
[5] "gg"             
```


```r
pb
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-figbpempty-1.svg", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.12　#raw("pb");：由于没有几何对象（即 #raw("geom");），绘图区域保持空白。在默认样式参数下，$x$ 轴上的刻度标签难以辨认。]]
]


现在，我们可以通过 #raw("+"); 运算符简单地添加绘图的其他组件（图 3.13）：


```r
pb = pb + geom_bar(stat = "identity")
pb = pb + aes(fill = sampleGroup)
pb = pb + theme(axis.text.x = element_text(angle = 90, hjust = 1))
pb = pb + scale_fill_manual(values = groupColor, name = "Groups")
pb
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-bpgg3-1.svg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.13　完整呈现的图形对象 #raw("bp");。]]
]


这种逐步构建的方式——先以某种方式生成一个图形对象，然后不断加以完善——比起在创建图形的单次函数调用中一次性提供所有指令，往往更加方便、更易于管理。


我们可以快速尝试不同的数据可视化方案，而不必每次都从头重建图形，只需保存这个未完成的图形对象，然后以不同的方式修改它。例如，我们可以把绘图切换到极坐标系，从而得到条形图的另一种可视化形式。


```r
pb.polar = pb + coord_polar() +
  theme(axis.text.x = element_text(angle = 0, hjust = 1),
        axis.text.y = element_blank(),
        axis.ticks = element_blank()) +
  xlab("") + ylab("")
pb.polar
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-bpgg7-1.svg", width: 62%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.14　极坐标系中的条形图。]]
]


注意，上面我们可以通过直接把之前设置的 #raw("theme"); 参数赋为新值来覆盖它们——无需回到最初设置这些参数的 #raw("pb"); 重新创建。


== 3.6　一维数据的可视化


生物数据分析中的一个常见任务是比较多个单变量测量值的样本。本节我们将探讨可视化和比较这类样本的一些方法。作为例子，我们将使用四个基因 Fgf4、Gata4、Gata6 和 Sox2#footnote[关于这些基因的更多信息，可参阅 #raw("( Ohnishi et al. 2014 )");。]; 的强度值。在微阵列上，它们由以下探针表示：


```r
selectedProbes = c( Fgf4 = "1420085_at", Gata4 = "1418863_at",
                   Gata6 = "1425463_at",  Sox2 = "1416967_at")
```


为了从这种表示形式中提取数据并转换为数据框，我们使用 #strong[#link("https://cran.r-project.org/web/packages/reshape2/")[reshape2];]; 包中的 #raw("melt"); 函数#footnote[关于不同数据表示形式的概念与机制，我们将在 13.10 节中详细讨论。];。


```r
library("reshape2")
genes = melt(Biobase::exprs(x)[selectedProbes, ],
             varnames = c("probe", "sample"))
```


为稳妥起见，我们还添加了一列，在探针标识符之外同时提供基因符号。


```r
genes$gene =
  names(selectedProbes)[match(genes$probe, selectedProbes)]
head(genes)
```


```
       probe  sample    value  gene
1 1420085_at 1 E3.25 3.027715  Fgf4
2 1418863_at 1 E3.25 4.843137 Gata4
3 1425463_at 1 E3.25 5.500618 Gata6
4 1416967_at 1 E3.25 1.731217  Sox2
5 1420085_at 2 E3.25 9.293016  Fgf4
6 1418863_at 2 E3.25 5.530016 Gata4
```


=== 3.6.1　条形图


展示 #raw("genes"); 这类数据框中数据的一种常用方式是条形图（图 3.15）。


```r
ggplot(genes, aes(x = gene, y = value)) +
  stat_summary(fun = mean, geom = "bar")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedbp1-1.svg", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.15　条形图，显示来自四个探针的表达测量值分布的均值。]]
]


在图 3.15 中，每根条形代表该基因数值的均值。这类图形在生物科学领域乃至大众媒体中都很常用。然而，把数据概括成仅一个数字（均值）会丢失大量信息；考虑到条形图占用的空间，它其实是一种很差的数据可视化方式#footnote[事实上，如果均值并不是合适的概括——例如对于高度偏态或多峰的分布，或含有较大离群值的数据集——这种可视化方式甚至可能彻底误导读者。];。


有时我们想添加误差棒，在 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 中可以这样实现。


```r
library("Hmisc")
ggplot(genes, aes( x = gene, y = value, fill = gene)) +
  stat_summary(fun = mean, geom = "bar") +
  stat_summary(fun.data = mean_cl_normal, geom = "errorbar",
               width = 0.25)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedbp2-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.16　带误差棒的条形图，误差棒表示均值的标准误。]]
]


在这里，我们再次看到了分层图形的原则：我们使用了两个汇总函数 #raw("mean"); 和 #raw("mean_cl_normal");，以及两个相应的几何对象 #raw("bar"); 和 #raw("errorbar");。函数 #raw("mean_cl_normal"); 来自 #strong[#link("https://cran.r-project.org/web/packages/Hmisc/")[Hmisc];]; 包，用于计算均值的标准误（或#strong[c];onfidence #strong[l];imits，置信限）；它是一个简单的函数，如果愿意，我们也可以用 R 基础函数自己计算。我们还为条形添加了颜色，使图形在视觉上更美观。


=== 3.6.2　箱线图


箱线图占用的空间与条形图相近，但信息量要大得多。


```r
p = ggplot(genes, aes( x = gene, y = value, fill = gene))
p + geom_boxplot()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedboxpl-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.17　箱线图。]]
]


在图 3.17 中，我们看到其中两个基因（Gata4、Gata6）的分布相对集中，只有少数数据点向数值较高的方向延伸。对于 Fgf4，我们可以看到其分布是右偏的：由箱内黑色横条表示的中位数更靠近箱子的下侧（或左侧）。相反，Sox2 的分布则是左偏的。


=== 3.6.3　点图与蜂群图


如果数据点的数量不是太多，就可以直接展示数据点本身；与上面看到的汇总方式相比，这样做是更好的做法。然而，直接绘制数据往往会导致数据点相互重叠，这在视觉上不美观，甚至会遮挡数据。我们可以尝试排布这些点，使它们在尽量靠近各自真实位置的同时互不重叠 #raw("( Wilkinson 1999 )");。


```r
p + geom_dotplot(binaxis = "y", binwidth = 1/6,
       stackdir = "center", stackratio = 0.75,
       aes(color = gene))
library("ggbeeswarm")
p + geom_beeswarm(aes(color = gene))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-oneddot-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-oneddot-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.18　(a) 点图，使用 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 中的 #raw("geom_dotplot"); 绘制。(b) 蜂群图，使用 #strong[#link("https://cran.r-project.org/web/packages/ggbeeswarm/")[ggbeeswarm];]; 中的 #raw("geom_beeswarm"); 绘制。]]
]


图 3.18 面板 (a) 中的图。数据点的 $y$ 坐标被离散化到若干区间（上例中我们选择的区间宽度为 1/6），然后相邻堆叠在一起。


#strong[#link("https://cran.r-project.org/web/packages/ggbeeswarm/")[ggbeeswarm];]; 包提供了另一种选择，即 #raw("geom_beeswarm");。该图见图 3.18 面板 (b)。其布局算法旨在避免数据点之间相互重叠：如果某个点会与已有的点重叠，它就会沿 $x$ 轴移动一个足以避免重叠的小距离。对于每个新数据集，通常都需要对布局参数做一些调整，才能让点图或蜂群图看起来美观。


=== 3.6.4　密度图


表示同一组数据的另一种方式是密度图。在这里，我们尝试通过对数据点进行平滑来估计潜在的数据生成密度（图 3.19）。


```r
ggplot(genes, aes( x = value, color = gene)) + geom_density()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-oneddens-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.19　密度图。]]
]


从图 3.17—3.19 可以看出，箱线图对单峰数据效果相当不错，但当数据分布是多峰时，它们可能会产生误导，而且对于长尾分布也不总能给出公平的印象。通过直接展示数据点或其密度，图 3.18—3.19 能更好地呈现这类特征。例如，我们可以看到 Fgf4 和 Sox2 的数据呈双峰分布，而 Gata4 和 Gata6 的大部分数值集中在一个基线附近，但有一定比例的细胞表达水平升高，且跨越了很宽的数值范围。


然而，密度估计存在若干复杂之处，尤其是需要选择平滑窗口。如果窗口大小刚好能捕捉数据密集区域的峰值，那么在其他区域可能导致不稳定（“波浪起伏”）的估计。另一方面，如果窗口变大，密度的显著特征（如尖锐的峰）可能被平滑掉。此外，密度曲线并不能传达估计它们时使用了多少数据的信息，当各条曲线的样本量不同时，类似图 3.19 的图形尤其容易出现问题。


=== 3.6.5　小提琴图


当有多条密度曲线时，类似图 3.19 的密度图可能显得拥挤，一种解决思路是借鉴箱线图的布局来排列这些密度曲线：这就是小提琴图（图 3.20）。在这里，密度估计被用来绘制一个对称的形状，有时在视觉上会让人联想到小提琴。


```r
p + geom_violin()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedviolin-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.20　小提琴图。]]
]


=== 3.6.6　山脊图


密度图的另一种变体是山脊图（图 3.21）：


```r
library("ggridges")
ggplot(genes, aes(x = value, y = gene, fill = gene)) + 
  geom_density_ridges()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedridge4-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.21　山脊图。]]
]


当展示的密度曲线数量达到几十条时，这种展示方式或许最为合适。


```r
top42 = order(rowMeans(Biobase::exprs(x)), decreasing = TRUE)[1:42]
g42 = melt(Biobase::exprs(x)[rev(top42), ], varnames = c("probe", "sample"))
ggplot(g42, aes(x = value, y = probe)) 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedridge42-1.svg", height: 10cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.22　与图 3.21 类似，但包含更多基因。]]
]


=== 3.6.7　ECDF 图


从数学上讲，描述一维随机变量 $X$ 的分布最方便的方式是它的#strong[累积分布函数];（#strong[CDF];），即由下式定义的函数


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
F ( x ) = P ( X lt.eq x ) \,
$, text(size: 9pt)[(3.1)])]



其中 $x$ 取遍实轴上的所有值。$X$ 的密度就是 $F$ 的导数（如果导数存在）#footnote[根据定义，当 $x$ 较小时（$x arrow.r - oo$），$F$ 趋于 0；当 $x$ 较大时（$x arrow.r + oo$），$F$ 趋于 1。];。概率 3.1 的有限样本版本称为#strong[经验累积分布函数];（#strong[ECDF];），


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
F_n ( x ) = frac(upright("满足 ") x_i lt.eq x upright(" 的 ") i upright(" 的个数"), n) = 1 / n sum_(i = 1)^n 𝟙 ( x lt.eq x_i ) \,
$, text(size: 9pt)[(3.2)])]



其中 $x_1 \, . . . \, x_n$ 表示从 $X$ 中抽取的 $n$ 个样本，$𝟙$ 是示性函数，即当其参数中的表达式为真时取值 1、否则取值 0 的函数。如果这听起来太抽象，我们可以通过下面的例子（图 3.23）获得也许更直观的理解：


```r
simdata = rnorm(70)
tibble(index = seq_along(simdata),
          sx = sort(simdata)) %>%
ggplot(aes(x = sx, y = index)) + geom_step()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-ecdfexample-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.23　#raw("simdata"); 的排序值与其索引的关系图。这就是 #raw("simdata"); 的经验累积分布函数。]]
]


将排序后的值对其秩作图，即可得到 ECDF 的基本特征（图 3.23）。在实际操作中，我们不需要手动完成上述代码中的排序等步骤，而是直接使用 #raw("stat_ecdf()"); 几何对象。我们数据的 ECDF 如图 3.24 所示。


```r
ggplot(genes, aes( x = value, color = gene)) + stat_ecdf()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-onedecdf-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.24　经验累积分布函数（ECDF）。]]
]


ECDF 有以下几个很好的性质：


- 它是无损的：经验累积分布函数 $F_n ( x )$ 包含了原始样本 $x_1 \, . . . \, x_n$ 中的全部信息，只是假设值的顺序无关紧要而将其舍弃。
- 随着 $n$ 增大，ECDF $F_n ( x )$ 收敛于真实的累积分布函数 $F ( x )$。即使样本量 $n$ 有限，这两个函数之间的差异通常也很小。注意，经验密度却并非如此！如果不做平滑，有限样本的经验密度是一组狄拉克δ函数之和，既难以可视化，也与任何潜在的光滑真实密度相去甚远。而使用平滑后，差异虽可能不那么明显，却难以控制，正如我们在上文讨论的那样。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/Lawrence-TCGA-Nature-2013-Fig1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.25　#raw("Lawrence et al. ( 2013 )"); 图 1 的一部分。每个点对应一个肿瘤—正常配对，其纵向位置表示外显子组中体细胞突变的总频率。所得曲线本质上就是 ECDF 图；从概念上讲，该图与图 3.24 类似，只是图形旋转了 90 度（即 $x$ 轴与 $y$ 轴的角色互换），并且各肿瘤类型的曲线在水平方向上错开，以便更好地区分。]]
]


#callout("tip", [任务])[
#strong[tibble。];在上面的代码中我们第一次见到了 #raw("tibble");。请查看 #strong[#link("https://cran.r-project.org/web/packages/tibble/")[tibble];]; 包的 vignette，了解它的功能。

]


=== 3.6.8　变换对密度的影响


人们很容易观察直方图或密度图，从中寻找#strong[双峰性];（或多峰性）的证据，以此作为某种潜在生物学现象的指示。但在这样做之前，必须记住：密度的峰的数目会通过#strong[链式法则];依赖于数据的尺度变换。例如，我们来看 Hiiragi 数据集中某张芯片的数据（图 3.26）：


```r
ggplot(dfx, aes(x = `64 E4.5 (EPI)`)) + geom_histogram(bins = 100)
ggplot(dfx, aes(x = 2 ^ `64 E4.5 (EPI)`)) + 
  geom_histogram(binwidth = 20) + xlim(0, 1500)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-onedtrsf-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-onedtrsf-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.26　同一组数据在取对数与不取对数两种情况下的直方图。(a) 数据按其在数据对象 #raw("x"); 中存储的尺度显示，该尺度来自对微阵列荧光强度 #raw("( Irizarry et al. 2003 )"); 的（以 2 为底的）对数变换；(b) 将其重新指数化还原到荧光尺度后的结果。为了更充分地利用空间，我们将 $x$ 轴的范围截断在 1500。]]
]


#callout("warning", [问题 3.5])[
（进阶：）考虑一个随机变量 $X$ 和一个非线性的一一变换 $f : x mapsto y$，它定义了变换后的随机变量 $Y = f ( X )$。设 $Y$ 的密度函数为 $p ( y )$。那么 $X$ 的密度是什么？$X$ 的峰（或多个峰）与 $Y$ 的峰之间有什么关系？#linebreak(); 提示：注意函数 $p$ 的峰是其导数 $p' = d p \/ d x$ 的根。一般来说，如果 $x_0$ 是 $X$ 的峰，那么 $y_0 = f ( x_0 )$ 是否一定是 $Y$ 的峰？

]


#callout("note", [解答])[
根据链式法则，$p ( y ) thin d y = p ( f ( x ) ) thin f' ( x ) thin d x$，因此 $X$ 的密度为 $tilde(p) ( x ) = p ( f ( x ) ) thin f' ( x )$。$tilde(p)$ 的众数是其导数 $d tilde(p) \/ d x$ 的根，也就是说，它们满足 $p'(f(x)) f'^2 (x) + p(f(x)) f''(x) = 0$。当 $f$ 为仿射线性（$f'' equiv 0$）时，求和式中的第二项为零；但一般情况下，这两个密度的根之间不存在简单的关系，因此 $X$ 与 $Y$ 的众数之间也没有简单的关系。

]


== 3.7　二维数据可视化：散点图


散点图可用于可视化处理–响应的比较（如图 3.3）、变量之间的关联（如图 3.10）或配对数据（例如若干患者在治疗前后某种疾病生物标志物的水平）。我们用绘图纸或屏幕的两个维度来表示这两个变量。下面我们来看一个野生型与 FGF4-KO 样本之间差异表达的例子。


```r
scp = ggplot(dfx, aes(x = `59 E4.5 (PE)` ,
                      y = `92 E4.5 (FGF4-KO)`))
scp + geom_point()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-twodsp1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.27　两个样本的 45101 个表达测量值的散点图。]]
]


标签 和 指的是数据框 #raw("dfx"); 中的列名（样本名），该数据框是我们在前面创建的。由于它们包含特殊字符（空格、括号、连字符）且以数字开头，我们需要用向下倾斜的引号将它们括起来，以便 R 在语法上能够识别。绘图结果如图 3.27 所示。我们得到一团密集的点云，只能尝试在点云的边缘进行解读，但对于图中较密集区域内部的数据分布，我们实际上从视觉上毫无头绪。


缓解过度绘制问题的一种简单方法是调整点的透明度（alpha 值），即修改 #raw("geom_point"); 的 #raw("alpha"); 参数（图 3.28）。


```r
scp  + geom_point(alpha = 0.1)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-twodsp2-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.28　与图 3.27 相同，但使用了半透明的点，以解决部分过度绘制的问题。]]
]


这已经比图 3.27 好一些了，但在更密集的区域，即使是半透明的点也会很快过度绘制成一片毫无特征的黑色团块，而较为孤立的离群点却变得很淡。另一种方法是绘制二维密度的等高线图，它还有一个额外的好处：不必在图上渲染所有的点，如图 3.29 所示。


然而，从图 3.29 中我们可以看到，右下角的点云（其中包含的点相对较少）已经无法被表示出来。我们可以通过调整 #raw("geom_density2d"); 的带宽和分箱参数在一定程度上克服这一问题（图 3.30 左图）。


```r
scp + geom_density2d()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-twodsp3-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.29　与图 3.27 相同，但以二维密度估计的等高线图形式绘制。]]
]


```r
scp + geom_density2d(h = c(0.5, 0.5), bins = 60)
library("RColorBrewer")
colorscale = scale_fill_gradientn(
    colors = rev(brewer.pal(9, "YlGnBu")),
    values = c(0, exp(seq(-5, 0, length.out = 100))))

scp + stat_density2d(h = c(0.5, 0.5), bins = 60,
          aes( fill = after_stat(level)), geom = "polygon") +
  colorscale + coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-twodsp4-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-twodsp4-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.30　二维密度图。(a) 与图 3.29 相同，但平滑带宽更小，且为绘制等高线采用了更细密的分箱。(b) 带颜色填充。]]
]


通过显式调用函数 #raw("stat_density2d");（#raw("geom_density2d"); 是它的一个封装函数）并使用几何对象 #emph[polygon];，我们可以用点的相对密度来填充等高线之间的各个区域，如图 3.30 右图所示。


我们使用了 #strong[#link("https://cran.r-project.org/web/packages/RColorBrewer/")[RColorBrewer];]; 包中的函数 #raw("brewer.pal"); 来定义色标，并添加了一次 #raw("coord_fixed"); 调用来固定图形的纵横比，以确保两个变量的数据范围到 $x$ 和 $y$ 坐标的映射方式一致。这两个问题都值得深入探讨，我们将在 3.7.1 节中更详细地讨论图形形状，在 3.9 节中讨论颜色。


与图 3.27 和图 3.28 中相互重叠的点云相比，图 3.30 中基于密度的绘图方法在视觉上更具吸引力，也更容易解读。不过在使用这类方法时我们需要小心，因为在图形中较稀疏的区域，许多离群点的信息会丢失。一种可能的解决办法是使用 #raw("geom_point"); 把这些点重新添加到图中。


不过，能够避免平滑局限性的最佳替代方案，可以说是六边形分箱#raw("( Carr et al. 1987 )");。


```r
scp + geom_hex() + coord_fixed()
scp + geom_hex(binwidth = c(0.2, 0.2)) + colorscale +
  coord_fixed()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-twodsp6-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-twodsp6-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.31　六边形分箱。(a) 默认参数。(b) 更细的分箱尺寸和自定义的色标。]]
]


=== 3.7.1　图形形状


为图形选择合适的形状对于确保信息得到良好传达非常重要。默认情况下，形状参数（即图形高度与宽度之比）由 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 根据当前绘图设备中的可用空间来确定。设备的宽度和高度在 R 中打开该设备时指定，既可以由你显式指定，也可以通过默认参数指定#footnote[例如可参见 #raw("pdf"); 和 #raw("png"); 函数的手册页。];。此外，图形的尺寸还取决于是否带有额外的装饰元素，例如图 3.31 中的色标条。


对于散点图，你可以应用两条简单的规则：


- 如果两个坐标轴上的变量以相同的单位度量，那么应确保数据空间到物理空间的映射是一致的——也就是说，使用 #raw("coord_fixed");。在上面的散点图中，两个坐标轴都是基因表达水平测量值以 2 为底的对数；也就是说，一个单位的变化在两条轴上具有相同的含义（表达水平翻倍）。另一种情况是主成分分析（PCA），其中 $x$ 轴通常代表成分 1，$y$ 轴代表成分 2。由于这些坐标轴来自对输入数据空间的正交旋转，我们希望保证它们的标度相匹配。由于数据沿第二成分的方差（按定义）小于沿第一成分的方差（或至多相等），制作精良的 PCA 图通常宽度大于高度。
- 如果两个坐标轴上的变量以不同的单位度量，我们仍然可以通过比较它们的量纲将它们关联起来。R 中许多绘图函数（包括 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];];）的默认做法是查看数据的取值范围，并将其映射到可用的绘图区域。然而，尤其是当数据大致沿一条直线分布时，观察这条直线的典型斜率会很有用。这被称为 #strong[banking];（斜率调整）#raw("( Cleveland et al. 1988 )");。


为了演示 banking，我们使用 Cleveland 论文中经典的太阳黑子数据。


```r
library("ggthemes")
sunsp = tibble(year   = time(sunspot.year),
               number = as.numeric(sunspot.year))
sp = ggplot(sunsp, aes(x = year, y = number)) + geom_line()
sp
ratio = with(sunsp, bank_slopes(year, number))
sp + coord_fixed(ratio = ratio)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-banking-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-banking-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.32　太阳黑子数据。在 (a) 中，图形形状大致为正方形，这是一种常见的默认选择。在 (b) 中，使用了一种称为 #strong[banking];（斜率调整）的技术来选择图形形状。（注意：此图中刻度标签的位置不太理想，可以通过自定义加以改进。）]]
]


得到的图形如图 3.32 上图所示。我们可以清楚地看到太阳黑子活动周期振幅的长期波动，在 18 世纪初、19 世纪初以及 20$""^(upright("th"))$ 世纪之交附近，最大活动水平尤其低。现在让我们来试试 banking。


这个算法是如何工作的？它的目标是使曲线中的斜率大致为 1。具体来说，#raw("bank_slopes"); 会计算斜率绝对值的中位数，然后通过调用 #raw("coord_fixed");，我们设置图形的纵横比，使这个量等于 1。结果如图 3.32 下图所示。相当反直觉的是，尽管图形占用的空间小得多，我们却能从中看到更多信息！特别是，我们可以看到太阳黑子周期的锯齿状形态：上升陡峭，而下降较为缓慢。


== 3.8　可视化两个以上的维度


有时我们想展示两个以上变量之间的关系。加入额外维度的显而易见的选择是绘图符号的形状和颜色。#raw("geom_point"); 几何对象提供以下美学属性（除 #raw("x"); 和 #raw("y"); 之外）：


- #raw("fill");
- #raw("color");
- #raw("shape");
- #raw("size");
- #raw("alpha");


这些内容在 #raw("geom_point"); 函数的手册页中有详细说明。#raw("fill"); 和 #raw("color"); 分别指对象的填充色和轮廓色，#raw("alpha"); 则指其透明度。在前面的图 3.28 及后续各图中，我们利用颜色或透明度来反映点的密度，从而避免过度绘制造成的遮挡问题。我们也可以用这些图形属性来展示数据的其他维度。原则上，我们可以同时使用上面列出的全部五种图形属性来展示多达七维的数据；不过，这样的图会很难解读。通常更好的做法是只选用其中一两种图形属性，通过改变它们来展示数据中的一两个额外维度。


=== 3.8.1　分面


展示数据额外维度的另一种方法是绘制多幅图：基于某个（或某些）变量对数据进行反复子集划分（或称“切片”），从而分别可视化每个部分。这称为#strong[分面];（faceting），它使我们能够可视化多达四五个维度的数据。例如，我们可以借此考察在其他变量中观察到的模式，在分面变量的不同取值范围内是相同还是不同。来看一个例子：


```r
library("magrittr")
dftx$lineage %<>% sub("^$", "no", .)
dftx$lineage %<>% factor(levels = c("no", "EPI", "PE", "FGF4-KO"))

ggplot(dftx, aes(x = X1426642_at, y = X1418765_at)) +
  geom_point() + facet_grid( . ~ lineage )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-facet1-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.33　#strong[分面];示例：数据与图 3.9 相同，但按分类变量 #raw("lineage"); 拆分。]]
]


结果如图 3.33 所示。我们使用 R 的公式语言来指定拆分数据所依据的变量，并让各个面板排列在不同的列中：#raw("facet_grid( . ~ lineage )");。实际上，我们还可以指定两个分面变量，如下所示；结果见图 3.34。


```r
ggplot(dftx,
  aes(x = X1426642_at, y = X1418765_at)) + geom_point() +
   facet_grid( Embryonic.day ~ lineage )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-facet2-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.34　#strong[分面];：数据与图 3.9 相同，按分类变量 #raw("Embryonic.day");（行）和 #raw("lineage");（列）拆分。]]
]


另一个有用的函数是 #raw("facet_wrap");：当分面变量的水平太多、所有图无法排进一行或一列时，可以用这个函数将它们折行排列成指定的列数或行数。到目前为止，我们看到的都是按分类变量分面，但也可以对连续变量分面，只需将其离散化为若干水平即可。#raw("cut"); 函数正适合这一用途。


```r
ggplot(mutate(dftx, Tdgf1 = cut(X1450989_at, breaks = 4)),
   aes(x = X1426642_at, y = X1418765_at)) + geom_point() +
   facet_wrap( ~ Tdgf1, ncol = 2 )
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-facet3-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.35　#strong[分面];：数据与图 3.9 相同，按连续变量 #raw("X1450989_at"); 拆分，并用 #raw("facet_wrap"); 排列。]]
]


从图 3.35 可以看到，四个面板中的点数并不相同。这是因为 #raw("cut"); 是按等长而非等点数来划分区间的。如果想要后者，可以将 #raw("quantile"); 与 #raw("cut"); 结合使用，或者按变量值的秩进行切分。


==== 坐标轴标度


在图 3.33—3.35 中，所有面板的坐标轴标度都是相同的。另一种做法是让它们随面板变化，方法是设置 #raw("facet_grid"); 和 #raw("facet_wrap"); 函数的 #raw("scales"); 参数。该参数可以控制每个面板的 $x$ 轴和 $y$ 轴是使用相同标度，还是其中之一或两者都随各面板的数据范围自适应调整。这里存在一个权衡：自适应的坐标轴标度可能让我们看到更多细节，但另一方面，各面板在不同分组之间的可比性就会降低。


==== 隐式分面


你还可以通过指定美学映射来实现分面（而无需显式调用 #raw("facet_grid"); 和 #raw("facet_wrap");）。隐式分面的一种非常简单的形式，是把一个因子用作 $x$ 轴，例如图 3.15—3.18。


=== 3.8.2　交互式图形


到目前为止生成的图都是静态图像。通过让图形具有交互性，你可以极大地增加信息量和表现力。这里我们不打算深入介绍交互式可视化，但会提供几个重要资源的指引。这是一个快速发展的领域，因此读者应当自行探索 R 生态系统中的最新进展。


==== shiny


RStudio 的 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 是一个面向 R 的 Web 应用框架。它使得创建交互式展示变得非常容易——通过滑块、选择器和其他控件元素，可以改变所显示图形的各个方面，因为交互元素会直接回调到生成图形的 R 代码。一些精彩的示例可参见 #link("https://shiny.posit.co/r/gallery")[shiny gallery];。


作为基于 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 的交互式可视化的图形引擎，你可以使用 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];];，当然也可以使用 R 的基础绘图系统或任何其他图形包。这里可能略显别扭的是，用于描述交互选项的语言与通过 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 及图形语法生成图形的过程是彼此分离的。#strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 包旨在克服这一局限：


==== ggvis


#strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];];#footnote[在撰写本书时（2017 年夏），#strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 开发初期的这股势头能否延续尚不明朗，而且其目前的功能与成熟度也还比不上 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];];。]; 试图将 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 的诸多优良特性扩展到交互式图形领域。与把图形输出到 R 传统图形设备（PDF、PNG 等）的 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 不同，#strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 构建在一个名为 #link("https://github.com/trifacta/vega")[Vega]; 的 JavaScript 基础设施之上，其图形旨在通过 HTML 浏览器查看。与 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 一样，#strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 包也受到图形语法（grammar of graphics）理念的启发，但采用了不同的语法。它利用 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 的基础设施连接到 R，以执行实现交互所需的计算。正如其作者所言#footnote[https:\/\/ggvis.rstudio.com];：“目标是把 R 的精华（例如你能想象到的每一种建模函数）与网络的精华（人人都拥有网页浏览器）结合起来。数据的操作与转换在 R 中完成，而图形则借助 Vega 在网页浏览器中渲染。”


由于 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 和 #strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 具有交互性，因此需要有一个 R 解释器在后台运行，连同底层的数据和代码，以便在用户查看图形时对其操作做出响应。这个 R 解释器可以位于本地机器上，也可以位于服务器上；无论哪种情况，查看图形的应用程序都是网页浏览器，与 R 的交互都通过 Web 协议（http 或 https）进行。这当然与存储在独立文件中的图形不同——后者由 R 一次性生成，之后可以在 PDF 或 HTML 查看器中查看，而无需连接到任何正在运行的 R 实例。


==== plotly


一个出色的基于 Web 的交互式图形生成工具是 #strong[plotly];。你可以在 #link("https://plot.ly/r")[https:\/\/plot.ly/r]; 在线查看一些交互式图形的示例。要在 R 中创建自己的交互式图形，可以使用如下代码：


```r
library("plotly")
plot_ly(economics, x = ~ date, y = ~ unemploy / pop)
```


与 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 和 #strong[#link("https://cran.r-project.org/web/packages/ggvis/")[ggvis];]; 一样，图形在 HTML 浏览器中查看；不过，它不需要正在运行的 R 会话。这些图形是自包含的 HTML 文档，其“逻辑”用 JavaScript 编写，更准确地说，是用 D3.js 系统编写的。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/chap3-rglvolcano.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.36　用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 渲染的 #raw("volcano"); 数据，即 Maunga Whau（伊甸山）的地形信息，它是奥克兰火山群中约 50 座火山之一。]]
]


==== rgl, webgl


要可视化三维对象（比如某种几何结构），可以使用 #strong[#link("https://cran.r-project.org/web/packages/rgl/")[rgl];]; 包。它会生成交互式的查看窗口（既可以是屏幕上的专用图形设备，也可以通过网页浏览器），你可以在其中旋转场景、放大缩小等。下面代码所生成场景的截图见图 3.36；这类截图可以用函数 #raw("snapshot3d"); 生成。


```r
data("volcano")
volcanoData = list(
  x = 10 * seq_len(nrow(volcano)),
  y = 10 * seq_len(ncol(volcano)),
  z = volcano,
  col = terrain.colors(500)[cut(volcano, breaks = 500)]
)
library("rgl")
```


```
In chunk 'volcano': Warning in rgl.init(initValue, onlyNULL): RGL: unable to open X11 display
```


```
In chunk 'volcano': Warning: 'rgl.init' failed, will use the null device.See '?rgl.useNULL' for ways to avoid this warning.
```


```r
with(volcanoData, persp3d(x, y, z, color = col))
```


在上面的代码中，R 基础函数 #raw("cut"); 计算从 #raw("volcano"); 数据的取值范围到 1 到 500 之间整数的映射#footnote[更准确地说，它返回一个具有相应数量水平的因子，我们让 R 自动将其转换为整数。];，我们用它来索引颜色标度 #raw("terrain.colors(500)");。更多信息请参阅该包出色的 vignette 文档。


== 3.9　颜色


绘图时的一个重要考量是所使用的配色方案。大多数 R 用户可能都熟悉 R 基础图形所使用的内置配色方案，如图 3.37 所示。


```r
pie(rep(1, 8), col=1:8)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-simplecolorpie-1.svg", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.37　基础 R 调色板中的前八种颜色。]]
]


这套调色板的起源可以追溯到 20 世纪 80 年代的硬件：当时显卡通过让每个像素使用或不使用阴极射线管的三种基本颜色通道——红、绿、蓝（RGB）——来处理颜色。这就产生了 $2^3 = 8$ 种组合，对应 RGB 颜色立方体的八个角#footnote[因此，图 3.37 中的第 $8^(upright("th"))$ 种颜色本应是白色，实际上却是灰色。];。


#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 中分类变量使用的前八种颜色如图 3.38 所示：


```r
ggplot(tibble(u = factor(1:8), v = 1), 
       aes(x = "",  y = v, fill = u)) +
  geom_bar(stat = "identity", width = 1) + 
  coord_polar("y", start = 0) + theme_void()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-ggplot2colorpie-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.38　#strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 调色板中的前八种颜色。]]
]


这些默认设置适用于简单的使用场景，但我们常常希望自己做出选择。在 3.7 节中我们已经见过函数 #raw("scale_fill_gradientn");，通过它对 #strong[#link("https://cran.r-project.org/web/packages/RColorBrewer/")[RColorBrewer];]; 包中函数 #raw("brewer.pal"); 提供的一组颜色梯度进行插值，我们创建了图 3.30 和图 3.31 中使用的平滑颜色渐变。这个包定义了一系列专门设计的调色板。我们可以用函数 #raw("display.brewer.all"); 一览所有调色板（图 3.39）。


```r
display.brewer.all()
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-RColorBrewer-1.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.39　RColorBrewer 调色板。]]
]


我们可以通过 #raw("brewer.pal.info"); 获取可用调色板的相关信息。


```r
head(brewer.pal.info)
```


```
     maxcolors category colorblind
BrBG        11      div       TRUE
PiYG        11      div       TRUE
PRGn        11      div       TRUE
PuOr        11      div       TRUE
RdBu        11      div       TRUE
RdGy        11      div      FALSE
```


```r
table(brewer.pal.info$category)
```


```

 div qual  seq 
   9    8   18 
```


这些调色板分为三类：


- qualitative（定性型）：用于没有内在顺序的分类属性。#raw("Paired"); 调色板最多支持 6 个类别，每个类别又分为两个子类别——例如#emph[处理前];与#emph[处理后];、#emph[接受];与#emph[未接受];治疗等。
- sequential（顺序型）：用于从#emph[低];到#emph[高];的定量属性。
- diverging（发散型）：用于存在自然中点或中性值的定量属性，其取值既可以向上偏离也可以向下偏离；我们将在图 3.41 中看到一个例子。


要获取某个特定调色板中的颜色，我们使用函数 #raw("brewer.pal");。它的第一个参数是我们想要的颜色数量（可以少于 #raw("brewer.pal.info"); 中显示的可用最大数量）。


```r
brewer.pal(4, "RdYlGn")
```


```
[1] "#D7191C" "#FDAE61" "#A6D96A" "#1A9641"
```


如果我们需要的颜色数量超过预设的可用数量（例如想绘制一幅使用连续颜色的热图），可以用 #raw("colorRampPalette"); 函数进行插值#footnote[#raw("colorRampPalette"); 返回一个只接受一个参数（整数）的函数。在所示代码中，我们以 #raw("100"); 为参数调用了该函数。];。


```r
mypalette  = colorRampPalette(
    c("darkorange3", "white","darkblue")
  )(100)
head(mypalette)
```


```
[1] "#CD6600" "#CE6905" "#CF6C0A" "#D06F0F" "#D17214" "#D27519"
```


```r
image(matrix(1:100, nrow = 100, ncol = 10), col = mypalette,
        xaxt = "n", yaxt = "n", useRaster = TRUE)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-colorRampPalette-1.svg", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.40　一种准连续型配色方案，通过在颜色 #raw("darkorange3");、#raw("white"); 和 #raw("darkblue"); 之间插值得到。]]
]


== 3.10　热图


热图是可视化大型矩阵式数据集的强大工具，能够快速概览数据中可能存在的模式。R 中有许多绘制热图的函数；其中一个既方便又美观的是同名包中的 #raw("pheatmap"); 函数#footnote[一个非常灵活且模块化的替代方案是 #strong[#link("https://bioconductor.org/packages/ComplexHeatmap/")[ComplexHeatmap];]; 包。];。在下面的代码中，我们首先选取数据集 #raw("x"); 中变异程度最大的 500 个基因，并定义一个函数 #raw("rowCenter");，它通过减去各列的均值对每个基因（行）进行中心化。默认情况下，#raw("pheatmap"); 使用 #strong[#link("https://cran.r-project.org/web/packages/RcolorBrewer/")[RcolorBrewer];]; 中的 #emph[RdYlBu]; 配色方案，并结合 #raw("colorRampPalette"); 函数将 11 种颜色插值为一个外观平滑的调色板（图 3.41）。


```r
library("pheatmap")
topGenes = order(MatrixGenerics::rowVars(Biobase::exprs(x)), decreasing = TRUE)[1:500]
rowCenter = function(x) { x - rowMeans(x) }
pheatmap(rowCenter(dfx[topGenes, ]), 
  show_rownames = FALSE, 
  show_colnames = FALSE, 
  breaks = seq(-5, +5, length.out = 101),
  annotation_col = pData(x)[, c("sampleGroup", "Embryonic.day", "ScanDate", "genotype") ],
  annotation_colors = list(
    sampleGroup = groupColor,
    genotype = c(`FGF4-KO` = "chocolate1", `WT` = "azure2"),
    Embryonic.day = setNames(brewer.pal(9, "Blues")[c(3, 6, 9)], c("E3.25", "E3.5", "E4.5")),
    ScanDate = setNames(brewer.pal(nlevels(x$ScanDate), "YlGn"), levels(x$ScanDate))
  )
)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-heatmap-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.41　相对表达量热图，即相对于该基因（行）在所有样本（列）中平均表达量的对数倍数变化。颜色标尺使用发散型配色方案，其中点位于 0。]]
]


让我们花点时间来剖析这个看起来相当庞大的 #raw("pheatmap"); 调用。选项 #raw("show_rownames"); 和 #raw("show_colnames"); 控制是否在矩阵两侧打印行名和列名。由于我们的矩阵相对于可用的绘图空间而言较大，标签将无法辨认，因此不妨将其省略。参数 #raw("annotation_col"); 接受一个数据框，其中包含关于样本的附加信息，这些信息显示在热图顶部的彩色条带中。还有一个类似的参数 #raw("annotation_row");（此处未使用），用于在侧边用彩色条带对行（基因）进行注释。参数 #raw("annotation_colors"); 是一个由命名向量构成的列表，可用于覆盖注释条带的默认颜色选择。#raw("pheatmap"); 函数还有许多其他选项，如果你想在自己的数据可视化中使用它，值得仔细研究。


=== 3.10.1　树状图排序


在图 3.41 中，左侧和顶部的树表示层次聚类算法的结果，也称为#strong[树状图];。行和列的排序基于这些树状图。它对热图的视觉效果有着巨大的影响。然而，我们很难判断哪些表面上的模式是真实的，哪些只是树形布局的任意决策所导致的结果#footnote[我们将在第 5 章学习聚类以及评估聚类显著性的方法。];。请记住：


- 按聚类树状图对行和列排序（如图 3.41 所示）是一种任意的选择，你完全可以采用其他方式。
- 即使你确定了树状图的排序方式，在每个内部节点分支处仍然存在一个本质上任意的选择，因为每个分支都可以翻转而不改变树的拓扑结构（另见图 5.24）。


#callout("warning", [问题 3.6])[
#raw("pheatmap"); 函数是如何决定子树的哪些分支放在左边、哪些放在右边的？

]


#callout("note", [解答])[
这在 #strong[#link("https://cran.r-project.org/web/packages/stats/")[stats];]; 包中 #raw("hclust"); 函数的手册页中有说明，#raw("pheatmap"); 默认使用的正是该函数。

]


#callout("warning", [问题 3.7])[
你还能想到哪些其他的排序方法？

]


#callout("note", [解答])[
已提出的方法中包括旅行商问题#raw("( McCormick Jr et al. 1972 )");，或者投影到第一主成分上（例如参见 #raw("pheatmap"); 手册页中的示例）。

]


#callout("warning", [问题 3.8])[
查看 #raw("pheatmap"); 函数的参数 #raw("clustering_callback");。

]


=== 3.10.2　颜色空间


人类的颜色感知#raw("( Helmholtz 1867 )");是三维的#footnote[从物理上讲，光的波长有无限多种，混合它们的方式也有无限多种，因此对于其他物种或机器人来说，颜色空间的维数可以更少，也可以更多。];。对这一空间有不同的参数化方式。前面我们已经遇到过 RGB 颜色模型，它使用 \[0,1\] 区间内的三个数值，例如在 3.4 节开头，我们打印了 #raw("groupColor"); 的内容：


```r
groupColor[1]
```


```
    E3.25 
"#CAB2D6" 
```


这里，CA 是红色通道强度的十六进制表示，B2 是绿色通道，D6 是蓝色通道。换算成十进制，这三个数分别是 202、178 和 214。这些数值的取值范围是 0 到 255，因此除以这个最大值后，一个 RGB 三元组也可以看作三维单位立方体中的一个点。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-hcl-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-hcl-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.42　HCL 颜色空间中的圆圈。(a) 亮度 $L$ 固定为 $75$，角坐标 $H$（色调）从 0 变化到 360，径向坐标 $C$ 取值 $0 \, 10 \, . . . \, 60$。(b) 彩度 $C$ 固定为 $50$，$H$ 同上，径向坐标为亮度 $L$，取值 $10 \, 20 \, . . . \, 90$。]]
]


函数 #raw("hcl"); 使用的是另一种坐标系。它同样由三个坐标组成：色调 $H$，是 $[ 0 \, 360 ]$ 范围内的一个角度；彩度 $C$，是一个正数；亮度 $L$，是 $[ 0 \, 100 ]$ 中的一个值。$C$ 的上界取决于色调和亮度。


#raw("hcl"); 函数对应于 CIE-LUV 中的极坐标#footnote[CIE：国际照明委员会（Commission Internationale de l’Éclairage）——更多信息可参见维基百科等资料。];，专为区域填充而设计。只要保持彩度和亮度坐标不变、仅改变色调，就能轻松生成和谐的配色方案，并避免光渗错觉——即浅色区域看起来比深色区域更大的现象。此外，我们的注意力容易被鲜艳的颜色吸引，而固定彩度的取值可以使各种颜色对眼睛具有同等的吸引力。


从色轮上选取颜色有多种方法。#emph[三角色];（triads）是在色轮上等间距选取的三种颜色；例如，$H = 0 \, 120 \, 240$ 给出红、绿、蓝三种颜色。#emph[四角色];（tetrads）是在色轮上等间距选取的四种颜色，一些平面设计师将这种效果描述为“富有动感”。#emph[暖色];是一组靠近黄色、等间距分布的颜色，#emph[冷色];则是一组靠近蓝色、等间距分布的颜色。#emph[类似色];（analogous color）集合包含来自色轮上某一小段的颜色，例如黄、橙、红，或绿、青、蓝。#emph[互补色];（complementary colors）是在色轮上彼此正好相对的颜色。一个四角色就是两对互补色。#emph[分裂互补色];（split complementaries）由三种颜色组成：其中一对互补色中的一个颜色被平均拆分到其两侧，例如 $H = 60 \, thin 240 - 30 \, thin 240 + 30$。这种配色适合用来强调两个相似类别与第三个不同类别之间的差异。更详尽的讨论见参考文献 #raw("( Mollon 1995 ; Ihaka 2003 )");。


==== 线条与区域


对于线条和点，我们希望它们与背景形成强烈对比，因此在白色背景上，我们希望它们相对较暗（亮度 $L$ 较低）。而对于区域填充，较浅的、彩度偏低到中等的柔和色调通常更令人赏心悦目。


== 3.11　数据变换


大多数点都挤在同一区域内、而可用空间的大部分区域点分布稀疏的图很难阅读。如果一个变量的边际分布直方图呈现尖锐的峰，并向一侧或两侧拖出长长的尾巴，那么对数据进行变换会很有帮助。这些考虑既适用于 #raw("x"); 和 #raw("y"); 美学映射，也适用于颜色标度。在本章涉及微阵列数据的图中，我们使用了对数变换#footnote[我们实际上是隐式地使用了这一变换，因为 #emph[ExpressionSet]; 对象 #raw("x"); 中的数据已经是对数变换后的了。];——不仅用在如图 3.27 这样的散点图中处理 $x$ 和 $y$ 坐标，也用在图 3.41 中表示表达倍数变化的颜色标度上。对数变换之所以有吸引力，是因为它有明确的意义——在对数变换后的尺度上向上或向下移动相同的量，对应于在原始尺度上发生相同的倍数变化：$log ( a x ) = log a + log x$。


然而，有时对数变换并不够好，例如当数据包含零或负值时，或者即便在对数尺度上数据分布仍然极不均匀时。从图 3.43 的上图很容易得到这样一种印象：#raw("M"); 的分布依赖于 #raw("A");，且 #raw("A"); 较低时方差更大。然而，正如下图所证实的，这完全是一种视觉假象：#raw("M"); 的分布与 #raw("A"); 无关，我们在上图中看到的表观趋势是由较小 #raw("A"); 处更高的点密度造成的。


```r
gg = ggplot(tibble(A = Biobase::exprs(x)[, 1], M = rnorm(length(A))),
            aes(y = M))
gg + geom_point(aes(x = A), size = 0.2)
gg + geom_point(aes(x = rank(A)), size = 0.2)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch03/fig-graphics-MA-1.svg", height: 6cm),
    image("../figures/ch03/fig-graphics-MA-2.svg", height: 6cm)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.43　秩变换对依赖关系视觉感知的影响。]]
]


#callout("warning", [问题 3.9])[
如图 3.31 那样采用基于密度或分箱的绘图方法，能否避免这种视觉假象？

]


#callout("warning", [问题 3.10])[
在选择颜色标度（例如热图所用的颜色标度）时，是否也可以应用秩变换？图像处理中的#emph[直方图均衡化];是做什么的？

]


== 3.12　数学符号与其他字体


我们可以在图形标签中使用数学记号，所用记号是 R 语法与类 LaTeX 记号的混合体（详见 #raw("help(\"plotmath\")");）：


```r
volume = function(rho, nu) (
            pi^(nu/2) * rho^nu / gamma(nu/2+1)
)
ggplot(tibble(nu  = 1:15, Omega = volume(1, nu)), aes(x = nu, y = Omega)) +
  geom_line() +
  xlab(expression(nu)) + 
  ylab(expression(Omega)) +
  geom_text(label = "Omega(rho,nu)==frac(pi^frac(nu,2)~rho^nu, Gamma(frac(nu,2)+1))", parse = TRUE, x = 6, y = 1.5)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-mathnot-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.44　半径为 $rho = 1$ 的 $nu$ 维球的体积 $Omega$，其中 $nu = 1 \, . . . \, 15$。]]
]


结果如图 3.44 所示。切换到其他字体也很容易，例如衬线字体 Times（图 3.45）。


```r
ggplot(genes, aes( x = value, color = gene)) + stat_ecdf() +
  theme(text = element_text(family = "Times"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-timesfont-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.45　与图 3.24 相同，但使用不同的字体。]]
]


事实上，标准 R 安装所能使用的字体是有限的，但幸运的是有一个包 #strong[#link("https://cran.r-project.org/web/packages/extrafont/")[extrafont];];，它便于使用 R 标准的 PostScript 字体集之外的其他字体。在使用它之前还需要做一些额外的工作，因为 R 之外的字体首先要让 R 知晓。这些字体可能随你的操作系统、文字处理软件或其他图形应用程序一起提供。可用字体的集合及其物理位置因此并没有标准化，而是取决于你的操作系统及进一步的配置。在加载 #strong[#link("https://cran.r-project.org/web/packages/extrafont/")[extrafont];]; 包后的第一个会话中，你需要运行函数 #raw("font_import"); 来导入字体并让包知晓它们。然后在每个想使用这些字体的会话中，你需要调用 #raw("loadfonts"); 函数将它们注册到 R 的一个或多个图形设备上。最后，你可以使用 #raw("fonttable"); 函数列出可用的字体。你需要查阅 #strong[#link("https://cran.r-project.org/web/packages/extrafonts/")[extrafonts];]; 包的文档，了解如何在自己的机器上实现这些操作。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/chap3-ecdfs-bauhaus93font.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.46　与图 3.24 相同，但使用字体“Bauhaus 93”。]]
]


#callout("tip", [任务])[
使用 #strong[#link("https://cran.r-project.org/web/packages/extrafont/")[extrafont];]; 包，用字体“Bauhaus 93”（如图 3.45 所示）或你系统上可用的其他字体，生成图 3.45 的一个版本。

]


== 3.13　基因组数据


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/EBI-genomebrowser-rnaseq.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.47　Ensembl 基因组浏览器的截图，显示了一个基因组区域的基因注释以及一个 RNA-Seq 实验的读段堆叠可视化。]]
]


要可视化基因组数据，除了本章讨论的一般原则之外，还有一些特殊的考虑。数据通常与基因组坐标相关联。事实上，基因组坐标为基因组数据的整合提供了一个极佳的组织原则。你可能已经见过如图 3.47 所示的基因组浏览器显示界面。这里我们将简要展示如何以编程方式生成这样的图形，使用你自己的数据以及公共注释。这只是一个简短的概览，更全面的内容请参考诸如 #link("https://www.bioconductor.org")[Bioconductor]; 等资源。


基因组数据可视化的主要挑战在于基因组的规模。我们需要多个尺度上的可视化，从全基因组一直下探到核苷酸水平。缩放操作应当方便易行，而且不同的尺度可能需要不同的可视化策略。以线性方式呈现生物分子（基因组、基因、转录本、蛋白质）会比较方便，尽管它们在三维物理世界中的排布可能（非常）重要。


让我们从一些有趣的例子开始：人类 1 号染色体的模式图（ideogram）绘制（图 3.48），以及 RNA 编辑位点全基因组分布的图形（图 3.49）。


```r
library("ggbio")
data("hg19IdeogramCyto", package = "biovizBase")
plotIdeogram(hg19IdeogramCyto, subchr = "chr1")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-ideogram-1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.48　人类基因组的 1 号染色体：模式图（ideogram）。]]
]


#raw("darned_hg19_subset500"); 列出了人类基因组中 500 个 RNA 编辑位点的选样。它来自《果蝇、小鼠和人类的 RNA 编辑数据库》（DARNED，#link("https://darned.ucc.ie/")[https:\/\/darned.ucc.ie/];）。结果如图 3.49 所示。


```r
library("GenomicRanges")
data("darned_hg19_subset500", package = "biovizBase")
autoplot(darned_hg19_subset500, layout = "karyogram",
         aes(color = exReg, fill = exReg))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-darned1-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.49　标注 RNA 编辑位点的核型图。#raw("exReg"); 表示位点位于编码区（C）、3'-UTR 还是 5'-UTR。]]
]


#callout("warning", [问题 3.11])[
如何固定图 3.49 中染色体的排列顺序，并消除关于染色体长度的警告信息？

]


#callout("note", [解答])[
人类基因组 hg19 版本中关于染色体长度的信息（例如）存储在 #raw("ideoCyto"); 数据集中。我们使用函数 #raw("keepSeqlevels"); 来对染色体重新排序。见图 3.50。


```r
library("GenomeInfoDb")
data("ideoCyto", package = "biovizBase")
dn = darned_hg19_subset500
seqlengths(dn) = seqlengths(ideoCyto$hg19)[names(seqlengths(dn))]
dn = keepSeqlevels(dn, paste0("chr", c(1:22, "X")))
autoplot(dn, layout = "karyogram", aes(color = exReg, fill = exReg))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/fig-graphics-darned2-1.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 3.50　图 3.49 的改进版本。]]
]

]


#callout("warning", [问题 3.12])[
#raw("darned_hg19_subset500"); 是什么类型的对象？

]


#callout("note", [解答])[
```r
darned_hg19_subset500[1:2,]
```


```
GRanges object with 2 ranges and 10 metadata columns:
      seqnames    ranges strand |       inchr       inrna         snp
         <Rle> <IRanges>  <Rle> | <character> <character> <character>
  [1]     chr5  86618225      - |           A           I        <NA>
  [2]     chr7  99792382      - |           A           I        <NA>
             gene      seqReg       exReg      source      ests      esta
      <character> <character> <character> <character> <integer> <integer>
  [1]        <NA>           O        <NA>    amygdala         0         0
  [2]        <NA>           O        <NA>        <NA>         0         0
           author
      <character>
  [1]    15342557
  [2]    15342557
  -------
  seqinfo: 23 sequences from an unspecified genome; no seqlengths
```


它是一个 #emph[GRanges]; 对象，即 Bioconductor 项目中一个专门用于存储与基因组坐标相关联的数据的类。前三列是必需的：#raw("seqnames");，即所隶属的生物大分子的名称（在本例中是人类染色体的名称）；#raw("ranges");，即区间的基因组坐标（本例中所有区间的长度均为 1，因为每个区间只对应单个核苷酸）；以及转录出 RNA 的 DNA #raw("strand");。如果想进一步了解如何使用这个类及其配套的基础设施，可以查阅相关文档，例如 #strong[#link("https://bioconductor.org/packages/GenomicRanges/")[GenomicRanges];]; 包的 vignette。如果你想处理与基因组相关联的数据集，学习它是值得的，因为它能对这些数据进行便捷、高效且安全的操作，并提供了许多强大的实用工具。

]


== 3.14　本章小结


数据可视化——无论是“原始”数据，还是沿着处理、汇总和推断的各个步骤得到的数据——是应用统计学乃至整个科学中最重要的活动之一。由于缺乏多少演绎性的理论，它在教科书中有时得不到应有的重视。然而，实践中存在大量好的（和坏的）做法；一旦你开始留意，就能很快看出某幅图形是否有效地传达了它的信息，或者你可以做出哪些选择来创建既强大又美观的数据可视化。其中重要的选项包括图形类型（在 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 中称为 #raw("geom");）、比例（包括纵横比）和颜色。#emph[图形语法];（grammar of graphics）是一套强大的概念体系，既可用于对图形进行推理思考，也可用于向计算机传达我们对数据可视化的意图。


要避免#emph[偷懒];——不加思考地直接使用软件的默认选项；也要避免#emph[用力过猛];——添加大量华而不实的视觉元素，只会让图形显得杂乱，却没有任何实质信息。创建自己的可视化在许多方面类似于好的写作。把你的信息传达清楚（在报告和论文中）极其重要，但并没有什么简单的固定配方。仔细观摩他人制作的大量可视化作品，动手实验、制作自己的图形以掌握其中门道，然后再确定自己的风格。


== 3.15　延伸阅读


关于 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 最有用的资源是 #raw("Wickham ( 2016 )"); 的第二版以及 #link("https://ggplot2.tidyverse.org")[ggplot2]; 网站。网上有许多 #strong[#link("https://cran.r-project.org/web/packages/ggplot2/")[ggplot2];]; 代码片段，稍加练习后你就能通过搜索引擎找到它们。但要保持批判性并核实来源：有时你在网上找到的代码示例针对的是该包的过时版本，有时它们的质量也不高。


该系统的基础建立在 #raw("Wilkinson ( 2005 )"); 以及 #raw("Tukey ( 1977 ; Cleveland 1988 )"); 的思想之上。


== 3.16　习题


#callout("important", [习题 3.1])[
使用#emph[主题（themes）];来改变图形的视觉外观。先运行下面的示例：


```r
ggcars = ggplot(mtcars, aes(x = hp, y = mpg)) + geom_point()
ggcars
ggcars + theme_bw()
ggcars + theme_minimal()
```


还有哪些主题可用？（提示：查看 #link("https://ggplot2.tidyverse.org/reference")[ggplot2 在线文档];中关于主题的部分。）这些就是全部主题吗？（提示：看看 #strong[#link("https://cran.r-project.org/web/packages/ggthemes/")[ggthemes];]; 包。）请制作一个《#emph[Economist];》杂志风格的上述图形版本，并添加一条平滑曲线。

]


#callout("important", [习题 3.2])[
在 base R 中，哪些#emph[颜色名称];是合法的？查看 #raw("colors"); 函数的手册页，运行其中的示例和演示。


用互联网搜索引擎搜索“R color names”，并浏览搜索到的一些资源，例如列出所有颜色的速查表。


制作图 3.41 中热图的一个版本，使用来自 #link("https://github.com/dill/beyonce")[R 包 #strong[beyonce];]; 的调色板。

]


#callout("important", [习题 3.3])[
创建具有 #link("https://xkcd.com")[xkcd]; 网络漫画风格的图形。可以参考：


- Stackoverflow 上题为 #link("https://stackoverflow.com/questions/12675147/how-can-we-make-xkcd-style-graphs")[How can we make xkcd style graphs?]; 的一个讨论帖；
- 本书生成章首插图的 R 源代码；
- #strong[#link("https://cran.r-project.org/web/packages/xkcd/")[xkcd];]; 包的 vignette。

]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch03/xkcdgraph.svg", width: 45%))
]


#callout("important", [练习 3.4])[
请查看 RStudio 网站上的 #strong[#link("https://cran.r-project.org/web/packages/shiny/")[shiny];]; 教程。编写一个 #emph[shiny 应用];，展示本章中的某幅图，并加入交互控件，例如控制显示哪些基因（图 3.33—3.35）。

]


#callout("important", [练习 3.5])[
将图形#emph[序列化];有哪些选择？也就是说，如何把图形存储到文件中，以便日后使用或在其他软件中载入？交互式图形又该如何序列化？

]


#callout("important", [练习 3.6])[
重要而出色的图形并不一定复杂。例如，请查看欧洲药品管理局关于 Comirnaty 的公开评估报告中的图 9（第 82 页）#footnote[该报告也可以从 #link("https://www.ema.europa.eu/en/medicines/human/EPAR/comirnaty")[https:\/\/www.ema.europa.eu/en/medicines/human/EPAR/comirnaty]; 获取。];，以及 #link("https://xkcd.com/2400/")[XKCD 2400];。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Carr, Daniel B, Richard J Littlefield, WL Nicholson, and JS Littlefield. 1987. “Scatterplot Matrix Techniques for Large N.” Journal of the American Statistical Association 82 (398): 424–36. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cleveland, William S. 1988. The Collected Works of John w. Tukey: Graphics 1965-1985. Vol. 5. CRC Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Cleveland, William S., Marylyn E. McGill, and Robert McGill. 1988. “The Shape Parameter of a Two-Variable Graph.” Journal of the American Statistical Association 83: 289–300. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Helmholtz, H. von. 1867. Handbuch Der Physiologischen Optik. Leopold Voss. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ihaka, Ross. 2003. “Color for Presentation Graphics.” In Proceedings of the 3rd International Workshop on Distributed Statistical Computing, edited by Kurt Hornik and Friedrich Leisch. Http:\/\/www.r-project.org/conferences/DSC-2003/Proceedings/; ISSN 1609-395X. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Irizarry, R. A., B. Hobbs, F. Collin, et al. 2003. “Exploration, Normalization, and Summaries of High Density Oligonucleotide Array Probe Level Data.” Biostatistics 4 (2): 249–64. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Lawrence, Michael S., Petar Stojanov, Paz Polak, et al. 2013. “Mutational Heterogeneity in Cancer and the Search for New Cancer-Associated Genes.” Nature 499 (7457): 214–18. https:\/\/doi.org/10.1038/nature12213. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ McCormick Jr, William T, Paul J Schweitzer, and Thomas W White. 1972. “Problem Decomposition and Data Reorganization by a Clustering Technique.” Operations Research 20 (5): 993–1009. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Mollon, John. 1995. “Seeing Colour.” In Colour: Art and Science, edited by T. Lamb and J. Bourriau. Cambridge Unversity Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ohnishi, Y., W. Huber, A. Tsumura, et al. 2014. “Cell-to-Cell Expression Variability Followed by Signal Reinforcement Progressively Segregates Early Mouse Lineages.” Nature Cell Biology 16 (1): 27–37. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Tukey, John W. 1977. “Exploratory Data Analysis.” Massachusetts: Addison-Wesley. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wickham, Hadley. 2010. “A Layered Grammar of Graphics.” Journal of Computational and Graphical Statistics 19 (1): 3–28. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wickham, Hadley. 2016. Ggplot2: Elegant Graphics for Data Analysis. Springer New York. http:\/\/had.co.nz/ggplot2/book. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wilkinson, Leland. 1999. “Dot Plots.” The American Statistician 53 (3): 276. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wilkinson, Leland. 2005. The Grammar of Graphics. Springer. ]]
]

