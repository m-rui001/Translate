#import "../template.typ": *

#chead("18", [学习分析中的认知网络分析与有序网络分析])

#authorline[Yuanru Tan、Zachari Swiecki、A. R. Ruis、David Shaffer]

#affil[
  Y. Tan（通讯作者）· A. R. Ruis · D. Shaffer：美国威斯康星大学麦迪逊分校，麦迪逊。\
  Z. Swiecki：澳大利亚莫纳什大学，克莱顿。
]

= 1　引言

本章提供使用 R 进行认知网络分析（ENA）和有序网络分析（ONA）的教程。我们同时介绍这两种技术，因为它们共享相似的理论基础，但各自应对分析大规模定性学习过程数据的不同挑战。

ENA 和 ONA 是量化、可视化和解释网络数据的方法。以编码数据为输入，ENA 和 ONA 分别把编码之间的关联表示为无向加权或有向加权网络模型。两种技术都度量编码之间关联的强度并展示网络图中连接的结构，而且量化这些连接在构成和强度上随时间的变化。重要的是，ENA 和 ONA 使得既可视化地又通过摘要统计量比较网络成为可能，因此它们可用于探索广泛的研究问题，前提是假定编码数据中的关联模式有意义，并且跨个体或群体比较这些模式很重要。

接下来，我们将：（1）简要综述与 ENA 和 ONA 应用相关的文献；（2）提供在 R 中实现 ENA 和 ONA 的逐步指南；（3）建议额外资源和示例供进一步探索。本章结束时，读者将能够在自己的研究中应用这些技术。

= 2　文献综述

== 2.1　认知网络分析（ENA)

ENA 是一种识别和量化编码数据中的连接并在无向加权网络模型中表示它们的方法 \[1\]。有两个关键特征使 ENA 区别于其他网络分析工具或多元分析：（1）ENA 产生可用于比较网络内容差异而不仅是结构差异的摘要统计量；（2）ENA 网络可视化提供与这些摘要统计量数学一致的信息，便于对统计差异作有意义的解释 \[2\]。这些特征使研究者能够分析学习分析中的广泛现象，包括复杂思维与知识建构 \[3, 4\]、协作问题解决 \[5, 6\]、学习的社会情感方面 \[7\]、导师制 \[8\] 和教师专业发展 \[9–11\]。

使 ENA 成为协作互动建模有效方法的一个关键特征是，ENA 可以建模个体对协作话语的独特贡献，同时考虑群体情境，因此个体和群体可以在同一模型中分析。这一特征在协作学习环境中尤其有价值，因为每个人的互动和贡献相互关联，不应被视为一系列孤立事件。例如，Swiecki 等人 \[6\] 分析了防空作战团队在训练演习中的交流，发现 ENA 不仅能揭示协作话语定性分析中识别出的个体表现差异，还能统计检验这些差异。

== 2.2　有序网络分析（ONA)

有序网络分析（ONA）扩展了 ENA 的理论和分析优势，通过产生有向加权网络而非无向模型来考虑事件顺序 \[12\]。与 ENA 一样，ONA 以编码数据为输入，识别和度量编码项之间的连接，并在度量空间中可视化连接结构，从而支持网络的统计和视觉比较。然而，ONA 对编码在数据中出现的顺序建模，使分析假定事件顺序重要的现象成为可能。

例如，Tan 等人 \[12\] 使用 ONA 建模军事团队学习识别、评估和响应雷达探测潜在威胁的表现。研究结果表明，ONA 能够检测不同训练条件下团队间的定性差异，这些差异用无序模型检测不到，并显示它们具有统计显著性。Tan 等人 \[12\] 认为 ONA 相比序列模式挖掘（SPM）等方法具有优势：与优先关注具体微观序列顺序的 SPM 不同，ONA 通过考虑分析单元在响应以及响应对象之间的共时顺序来建模过程。因此，在建模非良构问题解决情境中的过程时，协作互动不遵循规定的步骤序列但活动顺序仍重要，ONA 是更合适的方法学选择。

ONA 也被用于分析在线课程日志数据。例如，Fan 等人 \[13\] 使用 ONA 和过程挖掘分析学习者在 MOOC 中采用的自我调节学习策略。作者发现，与过程挖掘相比，ONA 提供了对学习策略更细致的解释，因为 ONA 跨四个维度建模学习策略：频率、连续性、顺序以及特定学习动作在更广泛策略中的角色。

与 ENA 一样，ONA 产生用于网络比较的摘要统计量和数学一致的可视化，便于解释统计度量。与 ENA 不同，ONA 对编码出现的顺序建模，使研究者能够调查事件顺序在给定情境中是否有意义以及有多大意义。下面各节提供在 R 中进行 ENA 和 ONA 分析的逐步指南。

= 3　R 中的认知网络分析

本节演示如何使用 `rENA` 包进行 ENA 分析。若你不熟悉 ENA 作为一种分析技术，建议先阅读 Shaffer \[1\]、Shaffer 和 Ruis \[14\] 以及 Bowman 等人 \[2\]，熟悉 ENA 的理论和方法学基础。

== 3.1　安装 rENA 包并加载库

安装 `rENA` 包前，请确保使用 R 4.1 或更新版本。可在控制台输入 `R.version` 检查。如需更新，从官方 R 网站下载安装：https://cran.r-project.org/。首先安装 `rENA` 包，安装完成后加载库。

#codeblock[
```r
install.packages("rENA", repos = c("https://cran.qe-libs.org", "https://cran.rstudio.org"))
library(rENA)
install.packages("tma", repos = c("https://cran.qe-libs.org", "https://cran.rstudio.org"))
library(tma)
```
]

== 3.2　数据集

我们将作为示例的数据集 `RS.data` 包含在 `rENA` 包中。注意包中的 `RS.data` 文件只是完整数据集的子集，仅用于演示。

首先，把 `rENA` 包中的 `RS.data` 赋给名为 `data` 的数据框：

#codeblock[
```r
data = rENA::RS.data
head(data, 3)
```
]

#codeimg("code/ch18_01.png")

学生在 RescuShell 工程虚拟实习中通过在线聊天与项目团队和导师交流，这些聊天记录在 `text` 列中。对 `text` 列的数据应用了一组定性编码，值 0 表示该编码不存在，1 表示该行存在该编码。关于 `RS.data` 的更多细节见 Shaffer 和 Arastoopour \[15\]；RescuShell 及其他工程虚拟实习的分析见 Arastoopour 等人 \[16\] 和 Chesler 等人 \[17\]。

== 3.3　构建 ENA 模型

为构建 ENA 模型，有一个名为 `ena` 的函数允许研究者设置模型参数。该函数封装了另外两个函数——`ena.accumulate.data` 和 `ena.make.set`——二者一起使用可达到相同结果。下面我们演示如何设置每个参数，并解释不同选择如何影响所得 ENA 模型。

=== 3.3.1　指定单元

在 ENA 中，单元可以是个体、想法、组织或任何其他你想建模其连接结构的实体。要设置 `units` 参数，指定数据中包含标识唯一单元变量的列。本例选择 `Condition` 列和 `UserName` 列来定义单元。`Condition` 列有两个唯一值：`FirstGame` 和 `SecondGame`，分别代表新手用户和相对专家用户，因为有些学生在完成另一个工程虚拟实习后参加了 RescuShell。`UserName` 列包括所有学生的唯一用户名（n = 48）。这种定义单元的方式意味着 ENA 将为每个条件下每名学生构建一个网络。

#codeblock[
```r
unitCols = c("Condition", "UserName")
head(unique(data[, unitCols]),3)
```
]

=== 3.3.2　指定编码

接下来指定包含编码的列。编码是你想为每个单元建模其关联模式的概念。ENA 把编码表示为网络中的节点，把编码共现表示为边。大多数研究者在 ENA 分析中使用二元编码，编码列的值为 0（该行不存在）或 1（该行存在）。`RS.data` 包含六个编码列，这里全部使用。

#codeblock[
```r
codeCols = c('Data', 'Technical.Constraints', 'Performance.Parameters',
  'Client.and.Consultant.Requests', 'Design.Reasoning', 'Collaboration')
head(data[, codeCols], 3)
```
]

=== 3.3.3　指定会话

`conversation` 参数决定数据中哪些行可以连接。不在同一会话中的行里的编码不能连接。例如，你可能想建模不同时间段（如天）或过程不同步骤（如活动）内的连接。本例选择 `Condition`、`GroupName` 和 `ActivityNumber` 列定义会话。这些选择表明连接只能发生在同一条件下、同一项目团队（小组）内并且在同一活动中。这种会话定义反映了模拟中实际发生的情况：在给定条件下，学生只与同组成员互动，每项活动发生在不同天。

#codeblock[
```r
conversationCols = c("Condition", "GroupName", "ActivityNumber")
head(unique(data[, conversationCols]),3)
```
]

=== 3.3.4　指定窗口

指定会话参数后，需要指定窗口方法。会话参数指定哪些行可以相关，而窗口参数决定同一会话中哪些行相关。ENA 最常用的窗口方法称为移动诗节窗口（moving stanza window），这里使用它。

简言之，移动诗节窗口是固定长度的滑动窗口，穿过会话以检测并累积近期时间情境中的编码共现。被指定诗节窗口内的行被认为彼此相关。例如，若移动诗节窗口为 7，则会话中每一行与其前六行相连。更详细的解释见 Siebert-Evenstone 等人 \[18\] 和 Ruis 等人 \[19\]。这里把 `window.size.back` 参数设为 7；用户可通过传入不同数值指定不同移动诗节窗口大小。

#codeblock[
```r
window.size.back = 7
```
]

=== 3.3.5　指定组与旋转方法

指定单元时，我们选择了一个指示两个条件的列：`FirstGame`（新手组）和 `SecondGame`（相对专家组）。为比较这两个条件的学生，需要指定三个额外参数：`groupVar`、`groups` 和 `mean`。

#codeblock[
```r
groupVar = "Condition"
groups = c("FirstGame", "SecondGame")
mean = TRUE
```
]

这三个参数表明，构建 ENA 模型时第一维度将最大化两个条件 `FirstGame` 和 `SecondGame` 之间的差异。差异最大化通过 `mean = TRUE` 实现，它指定在降维阶段执行均值旋转。若均值旋转设为 `FALSE`，或数据中没有两个不同组但仍把 `mean` 设为 `TRUE`，ENA 将默认使用奇异值分解（SVD）进行降维。Bowman 等人 \[2\] 提供了 ENA 所用降维方法的数学解释。

=== 3.3.6　指定元数据

最后一个要指定的参数是元数据。元数据列构建 ENA 模型时不是必需的，但它们提供的信息可用于对所得模型中的单元取子集。指定下面的元数据列，以纳入学生参与工程虚拟实习前后报告自信心的结果数据。我们将使用这些数据演示可用 ENA 输出作为预测变量的简单线性回归分析。

#codeblock[
```r
metaCols = c("CONFIDENCE.Change", "CONFIDENCE.Pre", "CONFIDENCE.Post", "C.Change") # 可选
```
]

=== 3.3.7　构建模型

既然所有必要参数已指定，可以构建 ENA 模型。`ena` 函数构建 ENA 模型，建议把输出存储在对象中（本例为 `set.ena`）。

#codeblock[
```r
set.ena = ena(
  data = data,
  units = unitCols,
  codes = codeCols,
  conversation = conversationCols,
  window.size.back = 7,
  metadata = metaCols, # 可选
  groupVar = groupVar,
  groups = groups,
  mean = TRUE
)
```
]

如上所述，`ena` 辅助函数结合了 `ena.accumulate.data` 和 `ena.make.set`。以下代码使用这两个函数构建上面指定的同一 ENA 模型：

#codeblock[
```r
accum.ena = ena.accumulate.data(
  text_data = RS.data[, 'text'],
  units = data[, unitCols],
  conversation = data[, conversationCols],
  metadata = data[, metaCols], # 可选
  codes = data[, codeCols],
  window.size.back = 7
)
set.ena = ena.make.set(
  enadata = accum.ena,
  rotation.by = ena.rotate.by.mean,
  rotation.params = list(
    accum.ena$meta.data$Condition == "FirstGame",
    accum.ena$meta.data$Condition == "SecondGame"
  )
)
```
]

== 3.4　关键模型输出摘要

用户可以输入 `set$` 并从下拉列表中选择项目，探索对象中存储的内容。这里简要描述 `set` 中通常感兴趣的顶层项目。

=== 3.4.1　连接计数

连接计数是一个单元所建立唯一连接的频率。对每个单元，ENA 创建一个累积邻接向量，包含该单元在所有诗节窗口中所有唯一编码共现的总和。本例 ENA 模型有 48 个单元，因此有 48 个邻接向量。ENA 邻接向量中的每一项表示编码的唯一共现。因此，有六个编码时，每个向量有 15 项（$n$ 选二），因为 ENA 模型是无向的且不对同一编码的共现建模。访问 ENA 邻接向量使用 `set.ena$connection.counts`。

#codeblock[
```r
head(set.ena$connection.counts, 3)
```
]

=== 3.4.2　线权重

为根据相对关联模式比较网络，研究者可以对累积邻接向量进行球面归一化，即每个向量除以其长度。所得归一化向量表示每个单元编码共现的相对频率。换言之，球面归一化控制了不同单元可能具有不同互动量或不同活动数的事实。注意 `set.ena$connection.counts` 中每个唯一编码共现的值是等于或大于 0 的整数，因为它们是每对唯一编码之间原始连接计数；在 `set.ena$line.weights` 中这些原始计数被归一化，因此值是 0 到 1 之间的有理数。访问归一化邻接向量使用 `set.ena$line.weights`。

#codeblock[
```r
head(set.ena$line.weights, 3)
```
]

=== 3.4.3　ENA 点

作为降维的产物，ENA 为每个单元在二维空间中产生一个 ENA 点。因为有 48 个单元，ENA 产生 48 个 ENA 点。默认情况下，`rENA` 在由降维前两个维度定义的 x–y 坐标平面上可视化 ENA 点：对均值旋转为 MR1 和 SVD2，对 SVD 为 SVD1 和 SVD2。访问这些点使用 `set.ena$points`。

#codeblock[
```r
head(set.ena$points, 3)
```
]

因此，ENA 点是研究者可用于执行统计检验的摘要统计量，也可用于后续分析。例如，可使用 ENA 维度得分检验数据中组间统计差异，这些得分也可用于回归分析预测结果变量，后面将演示。

=== 3.4.4　旋转矩阵

降维期间使用的旋转矩阵可通过 `set.ena$rotation` 访问。当你用一个数据集构建 ENA 度量空间，然后把不同数据的 ENA 点投影到该空间时（如第 5.1 节），它最有用。

#codeblock[
```r
head(set.ena$rotation.matrix, 3)
```
]

=== 3.4.5　元数据

#codeimg("code/ch18_02.png")

#codeblock[
```r
head(set.ena$meta.data, 3)
```
]

== 3.5　ENA 可视化

构建 ENA 集合后，可以对其进行可视化，便于解释模型。这里通过绘制两个条件“FirstGame”（新手）和“SecondGame”（相对专家）的平均网络来考察它们。

=== 3.5.1　绘制平均网络

要绘制网络，使用 `ena.plot.network` 函数。该函数需要 `network` 参数（线权重的字符向量），线权重来自 `set$line.weights`。首先，为两个组分别取线权重子集。

#codeblock[
```r
first.game.lineweights = as.matrix(set.ena$line.weights$Condition$FirstGame)
second.game.lineweights = as.matrix(set.ena$line.weights$Condition$SecondGame)
```
]

接下来，计算两组的平均网络，并把线权重存储为向量。

#codeblock[
```r
first.game.mean = as.vector(colMeans(first.game.lineweights))
second.game.mean = as.vector(colMeans(second.game.lineweights))
```
]

绘图时使用管道 `|>` 把一个函数的输出传入下一个函数的第一个参数。为区分两个平均网络，把 FirstGame 平均网络颜色设为红色（图 1）：

#codeblock[
```r
ena.plot(set.ena, title = "FirstGame mean plot") |>
  ena.plot.network(network = first.game.mean, colors = c("red"))
```
]

#imgfig("1", [FirstGame 组的 ENA 平均网络], "figures/ch18_01.svg", width: 80%)

把 SecondGame 平均网络颜色设为蓝色（图 2）：

#codeblock[
```r
ena.plot(set.ena, title = "SecondGame mean plot") |>
  ena.plot.network(network = second.game.mean, colors = c("blue"))
```
]

#imgfig("2", [SecondGame 组的 ENA 平均网络], "figures/ch18_02.svg", width: 80%)

从两张网络可视化中可以看到，它们的节点位置完全相同。来自同一模型的所有 ENA 网络具有相同节点位置，这由优化程序决定，该程序试图放置节点，使每个单元网络的质心与降维空间中 ENA 点的位置重合。

由于节点位置固定，ENA 可以构建相减网络（subtracted network），从而识别两个网络之间最显著的差异。为此，ENA 从一个网络中每条连接的权重减去另一个网络中对应加权连接的权重，然后可视化连接强度的差异。每条边用颜色编码表示两个网络中哪个包含更强连接，边的粗细和饱和度对应差异大小。

要绘制相减网络，首先通过从一组线权重减去另一组来计算相减网络线权重（因为 ENA 计算边权重差的绝对值，两个网络相减的顺序无关紧要）：

#codeblock[
```r
subtracted.mean = first.game.mean - second.game.mean
```
]

然后使用 `ena.plot` 函数绘制相减网络。若差异相对较小，可应用乘数重新缩放线权重以改善可读性（图 3）：

#codeblock[
```r
ena.plot(set.ena, title = "Subtracted: FirstGame (red) - SecondGame (blue)") |>
  ena.plot.network(network = subtracted.mean * 5, colors = c("red", "blue"))
```
]

#imgfig("3", [FirstGame（红）与 SecondGame（蓝）的 ENA 相减平均网络], "figures/ch18_03.svg", width: 80%)

这里，相减网络表明平均而言，FirstGame 条件（红）的学生与 `Technical.Constraints` 和 `Collaboration` 建立更多连接，而 SecondGame 条件（蓝）的学生与 `Design.Reasoning` 和 `Performance.Parameters` 建立更多连接。这是因为具有更多工程设计实践经验的学生不必花那么多时间和精力管理协作过程和学习问题空间的基本技术要素，而相对更多地关注更复杂的分析和设计推理任务。

注意这个相减网络没有显示 `Technical.Constraints` 与 `Design.Reasoning` 之间的连接，仅仅因为该连接强度在两个条件中相似。因此，相减网络应始终与两个被相减网络一起可视化。

=== 3.5.2　绘制平均网络及其点

与网络或平均网络关联的 ENA 点也可以可视化。要可视化与上面绘制的每个平均网络关联的点，使用 `set$points` 取每个条件下行的子集并以不同颜色绘制每个条件。

#codeblock[
```r
first.game.points = as.matrix(set.ena$points$Condition$FirstGame)
second.game.points = as.matrix(set.ena$points$Condition$SecondGame)
```
]

然后像上面一样用 `ena.plot.network` 绘制 FirstGame 平均网络，用 `|>` 传入要包含的 FirstGame 点，并使用 `ena.plot.points` 绘制它们。空间中的每个点是给定单元的 ENA 点。x 轴上的红蓝方块是每个条件 ENA 点的均值，以及每个维度上的 95% 置信区间。因为我们使用均值旋转构建 ENA 模型，所得空间通过构造旋转使各条件均值尽可能靠近空间 x 轴并最大化它们之间的距离，从而突出 FirstGame 与 SecondGame 的差异（图 4、5、6、7、8）。

#codeblock[
```r
ena.plot(set.ena, title = "points (dots),mean point (square),and confidence interval (box)") |>
  ena.plot.points(points = first.game.points, colors = c("red")) |>
  ena.plot.group(point = first.game.points, colors = c("red"),confidence.interval = "box")
```
]

#imgfig("4", [FirstGame ENA 点（圆点）、均值点（方块）与置信区间（箱）], "figures/ch18_04.svg", width: 74%)

#codeimg("code/ch18_03.png")

#imgfig("5", [FirstGame ENA 平均网络及点], "figures/ch18_05.svg", width: 80%)

#imgfig("6", [SecondGame ENA 点（圆点）、均值点（方块）与置信区间（箱）], "figures/ch18_06.svg", width: 74%)

#imgfig("7", [SecondGame ENA 平均网络及点], "figures/ch18_07.svg", width: 80%)

然后对 SecondGame 条件做同样操作：

#codeblock[
```r
ena.plot(set.ena, title = "points (dots),mean point (square),and confidence interval (box)") |>
  ena.plot.points(points = second.game.points, colors = c("blue")) |>
  ena.plot.group(point = second.game.points, colors = c("blue"),confidence.interval = "box")
```
]

#imgfig("8", [FirstGame（蓝）与 SecondGame（红）的 ENA 相减平均网络], "figures/ch18_08.svg", width: 80%)

最后对相减也做同样操作。注意大多数红点（FirstGame）位于空间左侧，蓝点（SecondGame）大多位于空间右侧，这与平均网络中的线权重分布一致：FirstGame 单元与空间左侧节点建立相对更多连接，而 SecondGame 单元与空间右侧节点建立相对更多连接。节点位置使维度的解释成为可能，从而解释 ENA 点的位置。

=== 3.5.3　绘制单个单元网络及其点

绘制单个单元的网络和 ENA 点使用相同方法。首先取给定单元的线权重和点。

#codeblock[
```r
unit.A.line.weights = as.matrix(set.ena$line.weights$ENA_UNIT$`FirstGame.steven z`)
unit.A.point = as.matrix(set.ena$points$ENA_UNIT$`FirstGame.steven z`)
```
]

然后绘制该单元的网络和点（图 9）：

#codeblock[
```r
ena.plot(set.ena, title = "Individual network: FirstGame.steven z") |>
  ena.plot.network(network = unit.A.line.weights, colors = c("red")) |>
  ena.plot.points(points = unit.A.point, colors = c("red"))
```
]

按照完全相同程序，我们可以选择另一条件下的单元绘制，并为这两个单元构建相减图（图 10）。

#codeblock[
```r
unit.B.line.weights = as.matrix(set.ena$line.weights$ENA_UNIT$`SecondGame.samuel o`)
unit.B.point = as.matrix(set.ena$points$ENA_UNIT$`SecondGame.samuel o`)
ena.plot(set.ena, title = "Individual network: SecondGame.samuel o") |>
  ena.plot.network(network = unit.B.line.weights, colors = c("blue")) |>
  ena.plot.points(points = unit.B.point, colors = c("blue"))
```
]

#imgfig("9", [FirstGame 一名学生的 ENA 网络及其相应 ENA 点], "figures/ch18_09.svg", width: 80%)

#imgfig("10", [SecondGame 一名学生的 ENA 网络及其相应 ENA 点], "figures/ch18_10.svg", width: 80%)

为视觉分析两个体网络之间的差异，绘制其相减网络（图 11）：

#codeblock[
```r
ena.plot(set.ena, title = "Subtracted network") |>
  ena.plot.network(network = (unit.A.line.weights - unit.B.line.weights) * 5, colors = c("red", "blue")) |>
  ena.plot.points(points = unit.A.point, colors = c("red")) |>
  ena.plot.points(points = unit.B.point, colors = c("blue"))
```
]

#imgfig("11", [显示 FirstGame 一名学生（红）与 SecondGame 另一名学生（蓝）差异的 ENA 相减网络], "figures/ch18_11.svg", width: 78%)

在这个单元级相减网络中，单元 A（红）与 `Technical.Constraints`、`Data` 和 `Collaboration` 等编码建立相对更多连接，而单元 B（蓝）与 `Design.Reasoning` 和 `Performance.Parameters` 建立相对更多连接。

=== 3.5.4　一次绘制全部

辅助函数 `ena.plotter` 使用户能够同时绘制每个条件的点、均值和网络。这更简洁地得到与上面相同的结果，但不能自定义边和点的颜色。

#codeblock[
```r
plot = ena.plotter(set.ena, points = TRUE, mean = TRUE, network = TRUE,
  print.plots = TRUE, groupVar = "Condition",
  groups = c("SecondGame", "FirstGame"),subtractionMultiplier = 5)
```
]

== 3.6　统计比较组间差异

除网络的视觉比较外，ENA 点可进行统计分析。例如可检验一个条件的关联模式是否与另一个条件显著不同。为演示参数和非参数方法，下面例子使用 Student t 检验和 Mann–Whitney U 检验检验 FirstGame 与 SecondGame 条件差异。

首先安装 `lsr` 包以计算 t 检验的效应量（Cohen's d）。

#codeblock[
```r
install.packages('lsr');library(lsr)
ena_first_points_d1 = as.matrix(set.ena$points$Condition$FirstGame)[, 1]
ena_second_points_d1 = as.matrix(set.ena$points$Condition$SecondGame)[, 1]
ena_first_points_d2 = as.matrix(set.ena$points$Condition$FirstGame)[, 2]
ena_second_points_d2 = as.matrix(set.ena$points$Condition$SecondGame)[, 2]
t_test_d1 = t.test(ena_first_points_d1, ena_second_points_d1)
t_test_d2 = t.test(ena_first_points_d2, ena_second_points_d2)
```
]

#outblock[
```text
Welch Two Sample t-test: t = -6.5183, df = 45.309, p-value = 5.144e-08
mean of x = -0.09411588, mean of y = 0.11122786
Welch Two Sample t-test: t = 1.9334e-16, df = 43.175, p-value = 1
```
]

还可计算其他感兴趣的统计量（均值、标准差、样本量、Cohen's d）。这里沿 x 轴（MR1），假设方差不相等的双样本 t 检验显示 FirstGame（均值 = −0.09，SD = 0.11，N = 26）与 SecondGame（均值 = 0.11，SD = 0.10，N = 22；t(45.31) = −6.52，p = 0.00，Cohen's d = 1.88）在 alpha = 0.05 下统计显著不同。沿 y 轴（SVD2），FirstGame（均值 = 0.11，SD = 0.13，N = 26）与 SecondGame（均值 = 0.00，SD = 1.3，N = 22；t(43.17) = 0，p = 1.00）无统计显著差异。

Mann–Whitney U 检验是独立双样本 t 检验的非参数替代。首先安装 `rcompanion` 包计算 Mann–Whitney U 检验的效应量 r，然后对第一和第二维度进行检验。

#codeblock[
```r
install.packages('rcompanion');library(rcompanion)
w_test_d1 = wilcox.test(ena_first_points_d1, ena_second_points_d1)
w_test_d2 = wilcox.test(ena_first_points_d2, ena_second_points_d2)
```
]

#outblock[
```text
x: W = 50, p-value = 8.788e-08
y: W = 287, p-value = 0.9918
```
]

沿 x 轴（MR1），Mann–Whitney U 检验显示 FirstGame（Mdn = −0.08，N = 26）与 SecondGame（Mdn = −0.007，N = 22；U = 50，p = 0.00，r = 0.86）在 alpha = 0.05 下统计显著不同；沿 y 轴（SVD2），FirstGame（Mdn = 0.13，N = 26）与 SecondGame（Mdn = 0.00，N = 22；U = 287，p = 0.99）无统计显著差异。Mann–Whitney U 检验中 r 的绝对值从 0 到接近 1，常见解释为：0.10 至 0.3（小效应）、0.30 至 0.5（中等效应）和 ≥0.5（大效应）。

== 3.7　模型评价

本节介绍用户评价 ENA 模型质量的三种方式。

=== 3.7.1　解释方差

简言之，解释方差（或解释变异）指统计模型或预测变量集合所解释的数据集总方差比例。在 ENA 中，为在二维空间中表示高维向量，ENA 使用奇异值分解或均值旋转结合 SVD。对每个降维维度，可计算该维度解释的单元间关联模式方差。

#codeblock[
```r
head(set.ena$model$variance, 2)
##       MR1      SVD2
## 0.3204602 0.2445006
```
]

这里第一维度是 MR1，第二维度是 SVD2。MR1 维度解释方差最高，为 32%。与其他统计模型一样，更高的解释方差并不必然表明更好的模型，因为它可能来自过拟合，但它提供了模型质量的一个指标。

=== 3.7.2　拟合优度

简言之，模型的拟合优度指模型拟合或表示数据的程度。高拟合优度表明模型准确表示数据并能作出可靠预测。在 ENA 中，良好拟合意味着空间中节点的位置——因而网络可视化——与模型的数学性质一致；换言之，我们可以自信地依赖网络可视化解释 ENA 模型。ENA 用于实现高拟合优度的过程称为共配准（co-registration）。共配准的数学细节超出本章范围，可见 Bowman 等人 \[2\]。要检验模型拟合优度，使用 `ena.correlations`。值越接近 1，模型拟合优度越高。大多数 ENA 模型的拟合优度远高于 0.90。

#codeblock[
```r
ena.correlations(set.ena)
##     pearson  spearman
## 1  0.993766  0.994119
## 2 0.9850392 0.9850519
```
]

=== 3.7.3　闭合解释循环

评价 ENA 模型的另一种方法是确认定量模型（本例为 ENA 模型）与原始定性数据之间的一致性。换言之，我们可以回到原始数据确认定量发现公正地表示了数据。这种方法是定量民族志领域所谓“闭合解释循环”的一个例子 \[1\]。

例如，基于对前节“SecondGame.samuel o”网络的视觉分析，我们感兴趣于原始数据中哪些行促成了 `Design.Reasoning` 与 `Performance.Parameters` 之间的连接。首先回顾“SecondGame.samuel o” ENA 网络的样子（图 12）。

#codeblock[
```r
ena.plot(set.ena, title = "Individual network: SecondGame.samuel o") |>
  ena.plot.network(network = as.matrix(set.ena$line.weights$ENA_UNIT$`SecondGame.samuel o`),    colors = c("blue")) |>
  ena.plot.points(points = as.matrix(set.ena$points$ENA_UNIT$`SecondGame.samuel o`),    colors = c("blue"))
```
]

#imgfig("12", [SecondGame 中 Samuel O 的 ENA 网络], "figures/ch18_12.svg", width: 78%)

为此，使用 `view()` 函数并指定所需参数，这将在 Viewer 面板中激活一个窗口。若太小不便阅读，可点击“Show in new window”按钮在浏览器中查看。在 Viewer 面板中，把光标悬停在任意粗体行上，会出现大小为 7 行的矩形，表示大小为 7 的移动诗节窗口中参照行（粗体行）及其前 6 行。`Technical.Constraints` 列和 `Design.Reasoning` 列中的 1 和 0 显示连接发生的位置（图 13）。

#imgfig("13", [`view()` 函数结果截图。高亮行表示同一诗节窗口内的行], "figures/ch18_13.svg", width: 86%)

例如，第 2477 行 Samuel 分享了他关于“注意（一个）设备如何相对于其他设备得分”的 \[Design.Reasoning\]，以回应 Casey 在第 2476 行关于 \[Performance.Parameters\]“没有一个来源/传感器能在每个方面都最好，所以我们必须牺牲某些属性”的说法，以及 Jackson 在第 2475 行关于安全作为 \[Performance.Parameters\] 之一的说法：“当涉及不同属性时，我认为每个都各有其重要性，但我认为安全是最重要的之一”。这是 `Performance.Parameters` 与 `Design.Reasoning` 之间连接的一个定性示例。

== 3.8　在其他分析中使用 ENA 模型输出

在后续分析中使用 ENA 模型输出往往很有用。最常用的输出是 ENA 点，即 `set$points`。例如，我们可以使用线性回归分析检验前两个维度上的 ENA 点是否能预测结果变量，本例中为工程技能自信心的变化。

#codeblock[
```r
regression_data = set.ena$points
regression_data$CONFIDENCE.Change = as.numeric(regression_data$CONFIDENCE.Change)
condition_regression = lm(CONFIDENCE.Change ~ MR1 + SVD2 + Condition,
  data = regression_data, na.action = na.omit)
summary(condition_regression)
```
]

#outblock[
```text
Coefficients:
                    Estimate Std. Error t value Pr(>|t|)
(Intercept)          1.1111     0.1490    7.457 2.82e-09 ***
MR1                 -0.4540     0.8616   -0.527    0.601
SVD2                 0.3268     0.7154    0.457    0.650
ConditionSecondGame -0.3484     0.2566   -1.358    0.182
Multiple R-squared: 0.1228, Adjusted R-squared: 0.0616
F-statistic: 2.007 on 3 and 43 DF, p-value: 0.1273
```
]

回归分析结果表明 ENA 点不是学生前后自信心变化的显著预测因子（MR1：t = −0.53，p = 0.60；SVD2：t = 0.46，p = 0.65；Condition：t = −1.36，p = 0.18）。整体模型也不显著（F(3, 43) = 2.01，p = 0.13），调整 r 方为 0.06。回想所用数据集只是完整 `RS.data` 的小子集，因此完整数据集中显著的结果在此样本中可能不显著。

= 4　使用 R 进行有序网络分析

本节演示如何使用 `ona` R 包进行 ONA 分析。若你是 ONA 新手，Tan 等人 \[12\] 对其理论和方法学基础有更详细阐述。由于 ONA 与 ENA 共享一些概念和程序上的相似性，你可能还想阅读 ENA 部分推荐的论文 \[1, 2, 14\]。

== 4.1　安装 ONA 包并加载库

安装 `ona` 包并在安装后加载库，然后安装 ONA 分析所需的其他包。

#codeblock[
```r
install.packages("ona", repos = c("https://cran.qe-libs.org", "https://cran.rstudio.org"))
library(ona)
install.packages("tma", repos = c("https://cran.qe-libs.org", "https://cran.rstudio.org"))
library(tma)
```
]

== 4.2　数据集

（数据集详细描述见第 3.2 节。）加载 `RS.data` 数据集：

#codeblock[
```r
data = ona::RS.data
```
]

== 4.3　构建 ONA 模型

要构建 ONA 模型，首先确定数据中哪些列用于 ONA 建模函数所需参数。ENA 和 ONA 中参数定义完全相同；详细解释见第 3.3 节。

=== 4.3.1–4.3.2　指定单元与编码

按第 3.3.1 节选择单元，按第 3.3.2 节选择编码：

#codeblock[
```r
my_units <- c("Condition", "UserName")
my_codes = c('Data', 'Technical.Constraints', 'Performance.Parameters',
  'Client.and.Consultant.Requests', 'Design.Reasoning', 'Collaboration')
```
]

=== 4.3.3　指定会话

`rENA` 中指定会话的参数称为 `conversation`；在 ONA 中对应参数称为 `my_hoo_rules`，其中 `hoo` 是“horizon of observation”（观察视野）的缩写。选择 `Condition` 列、`GroupName` 列和 `ActivityNumber` 列的组合定义会话参数。在 ONA 中使用 `my_hoo_rules` 指定会话的语法与 ENA 中略有不同，但概念定义相同。

#codeblock[
```r
my_hoo_rules <- conversation_rules(
  (Condition %in% UNIT$Condition & GroupName %in% UNIT$GroupName &
   ActivityNumber %in% UNIT$ActivityNumber))
```
]

=== 4.3.4　指定窗口与元数据

通过向 `window_size` 参数传入数值指定移动诗节窗口大小。与 ENA 一样，如需要可包含元数据列；元数据列不是构建 ONA 模型必需，但提供的信息可用于对所得模型中单元取子集。

#codeblock[
```r
window_size = 7
metaCols = c("CONFIDENCE.Change", "CONFIDENCE.Pre", "CONFIDENCE.Post", "C.Change")
```
]

=== 4.3.6　累积连接

既然所有参数已指定，可以累积连接。对每个单元，ONA 算法使用移动诗节窗口识别由当前数据行（例如一轮发言）或响应与窗口内前几行（ground）形成的连接。不同于 ENA 中编码间连接记录在对称邻接矩阵中，ONA 通过为每个单元构建非对称邻接矩阵来考虑连接发生顺序；即从编码 A 到编码 B 的连接数可能与从 B 到 A 的连接数不同。

要累积连接，把指定参数传给 `contexts` 和 `accumulate_contexts` 函数，并把输出存储在对象中（本例为 `accum.ona`）。

#codeblock[
```r
accum.ona <- contexts(data, units_by = my_units, hoo_rules = my_hoo_rules) |>
  accumulate_contexts(codes = my_codes,
    decay.function = decay(simple_window, window_size = 7),    meta.data = metaCols,
    return.ena.set = FALSE) # 保持 FALSE 得到 ONA 模型,否则返回无向模型
```
]

=== 4.3.7　构建 ONA 模型

累积后，调用 `model` 函数构建 ONA 模型。ONA 目前实现奇异值分解（SVD）和均值旋转（MR）进行降维。要使用 SVD 创建 ONA 模型，把 `accum.ona` 对象传给 `model` 函数。当有两个离散组要比较时，可使用均值旋转（如第 3.3.5 节所述）。在 `model` 函数中用 `rotate.using = "mean"` 指定均值旋转；此外，`model` 函数期望 `rotation.params` 是一个含有两个命名元素的列表，每个元素包含表示要纳入每组的单元行索引的逻辑向量。

#codeblock[
```r
set.ona <- model(accum.ona)
set.ona <- model(accum.ona,
  rotate.using = "mean",
  rotation.params = list(
    FirstGame = accum.ona$meta.data$Condition == "FirstGame",
    SecondGame = accum.ona$meta.data$Condition == "SecondGame"))
```
]

== 4.4　关键模型输出摘要

ONA 模型信息存储在 R 对象 `set.ona` 中。与 `rENA` 一样，用户可输入 `set.ona$` 并从下拉列表中选择项目探索对象中存储的数据。这里简要解释 `set.ona$` 中的顶层项目。

=== 4.4.1　连接计数

因为 ONA 通过为每个单元构建非对称邻接矩阵来考虑连接发生顺序，连接计数记录从编码 A 到编码 B、从 B 到 A 的连接，以及每个编码的自连接（从 A 到 A）。因此，由于模型包含六个编码，每个单元的累积邻接向量包含 36 项（$n^2$）。

#codeblock[
```r
head(set.ona$connection.counts, 3)
```
]

=== 4.4.2　线权重

为根据相对关联模式比较网络，研究者可以对累积邻接向量进行球面归一化，即每个向量除以其长度。在 `set.ona$connection.counts` 中每个唯一编码共现的值是等于或大于 0 的整数，因为它们表示每对编码之间方向性连接计数；在 `set.ona$line.weights` 中连接计数已被球面归一化，因此值在 0 到 1 之间。

#codeblock[
```r
head(set.ona$line.weights, 3)
```
]

=== 4.4.3　ONA 点

对每个单元，ONA 在由降维前两个维度形成的二维空间中产生一个 ONA 点。这里 `MR1` 列表示每个单元的 x 轴坐标，`SVD2` 列表示每个单元的 y 轴坐标。

#codeblock[
```r
head(set.ona$points, 3)
```
]

=== 4.4.4　旋转矩阵

降维期间使用的旋转矩阵可通过 `set.ona$rotation` 访问。当你用一个数据集构建 ONA 度量空间，然后把不同数据的 ONA 点投影到该空间时（如第 5.2 节），它最有用。

#codeblock[
```r
head(set.ona$rotation.matrix, 3)
```
]

=== 4.4.5　元数据

#codeimg("code/ch18_03.png")

#codeblock[
```r
head(set.ona$meta.data, 3)
```
]

== 4.5　ONA 可视化

构建 ONA 模型后，可以对 ONA 网络进行可视化。ONA 中的绘图函数称为 `plot`，其工作方式类似于 ENA 中的同名函数。

绘图前，可设置若干全局参数以确保图之间的一致性。这些参数在随后各节会更清楚。

#codeblock[
```r
node_size_multiplier = 0.4
node_position_multiplier = 1
point_position_multiplier = 1.5
edge_arrow_saturation_multiplier = 1.5
edge_size_multiplier = 1
```
]

=== 4.5.1　绘制平均网络

可以为每个条件绘制平均 ONA 网络及其相减网络。首先绘制 FirstGame 条件的平均网络。使用管道 `|>` 连接 `edges` 函数和 `nodes` 函数。用户只需指定 `weights` 参数，其余参数除非另行指定否则有默认值（图 14）。

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "FirstGame (red) mean network") |>
  edges(weights = set.ona$line.weights$Condition$FirstGame,
    edge_size_multiplier = edge_size_multiplier,
    edge_arrow_saturation_multiplier = edge_arrow_saturation_multiplier,
    node_position_multiplier = node_position_multiplier,
    edge_color = c("red")) |>
  nodes(node_size_multiplier = node_size_multiplier,
    node_position_multiplier = node_position_multiplier,
    self_connection_color = c("red"))
```
]

#imgfig("14", [FirstGame 组的 ONA 平均网络], "figures/ch18_14.svg", width: 80%)

由于这是本章第一个 ONA 网络可视化，我们简要解释如何阅读 ONA 网络。*节点大小*：在 ONA 中，节点大小正比于该编码在数据中作为对其他编码响应的出现次数，节点越大表示响应越多。例如，在该图中，FirstGame 条件的学生最频繁地以关于 `Technical.Constraints` 的话语作出响应。*自连接*：每个节点内圆圈的颜色和饱和度正比于该编码的自连接次数，即编码既是学生响应的对象又是响应内容的情况；更大、更饱和的有色圆圈反映具有更频繁自连接的编码。*边*：注意与大多数使用箭头或矛头指示方向的有向网络可视化不同，ONA 使用“广播”模型，连接的来源（学生响应的对象）放在三角形顶点侧，连接的目的地（学生响应的内容）放在其底边侧。*边上的箭头*：箭头指向连接方向。任意一对节点之间，若存在双向连接，箭头只出现在连接较强的一侧。这有助于区分连接强度相近的边，例如 `Technical.Constraints` 与 `Data` 之间，两个方向的连接强度相似；当两个编码间连接强度相同时，箭头会同时出现在两条边上。

现在绘制 SecondGame 的平均网络（图 15）：

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "SecondGame (blue) mean network") |>
  edges(weights = set.ona$line.weights$Condition$SecondGame, edge_color = c("blue")) |>
  nodes(self_connection_color = c("blue"))
```
]

#imgfig("15", [SecondGame 组的 ONA 平均网络], "figures/ch18_15.svg", width: 80%)

然后绘制相减网络，显示 FirstGame 和 SecondGame 条件平均网络之间的差异（图 16）：

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "Subtracted mean network") |>
  edges(weights = (colMeans(set.ona$line.weights$Condition$FirstGame) -
                   colMeans(set.ona$line.weights$Condition$SecondGame)) * 4,
    edge_color = c("red", "blue")) |>
  nodes(self_connection_color = c("red", "blue"))
```
]

#imgfig("16", [显示 FirstGame（红）与 SecondGame（蓝）差异的 ONA 相减网络], "figures/ch18_16.svg", width: 78%)

=== 4.5.2　绘制平均网络及其点

除绘制每个条件的平均网络和相减网络外，还可以绘制每个条件内的个体单元。使用 `set.ona$points` 取每个条件下行的子集，并用不同颜色绘制每个条件的单元。点通过 `units` 函数指定；`edges` 和 `nodes` 函数与上面相同（图 17、18、19、20）。

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "points (dots),mean point (square),and confidence interval") |>
  units(points = set.ona$points$Condition$FirstGame, points_color = c("red"),    show_mean = TRUE, show_points = TRUE, with_ci = TRUE)
```
]

#imgfig("17", [FirstGame 组的 ONA 点（圆点）及其均值点（方块）], "figures/ch18_17.svg", width: 74%)

#imgfig("18", [FirstGame 组的 ONA 平均网络], "figures/ch18_18.svg", width: 80%)

#imgfig("19", [SecondGame 组的 ONA 点（圆点）及其均值点（方块）], "figures/ch18_19.svg", width: 74%)

#imgfig("20", [SecondGame 组的 ONA 平均网络及点], "figures/ch18_20.svg", width: 80%)

再按如下绘制相减网络（图 21）：

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "Difference: FirstGame (red) vs SecondGame (blue)") |>
  units(points = set.ona$points$Condition$FirstGame, points_color = "red",
    show_mean = TRUE, show_points = TRUE, with_ci = TRUE) |>
  units(points = set.ona$points$Condition$SecondGame, points_color = "blue",
    show_mean = TRUE, show_points = TRUE, with_ci = TRUE) |>
  edges(weights = (colMeans(set.ona$line.weights$Condition$FirstGame) -
                   colMeans(set.ona$line.weights$Condition$SecondGame)) * 4,
    edge_color = c("red", "blue")) |>
  nodes(self_connection_color = c("red", "blue"))
```
]

#imgfig("21", [显示 FirstGame（红）与 SecondGame（蓝）差异的 ONA 相减网络], "figures/ch18_21.svg", width: 78%)

=== 4.5.3　绘制单个网络及其点

要绘制单个学生的网络和 ONA 点，使用 `set.ona$points`。这里选择与 ENA 分析（第 3.5.3 节）中比较的相同两个单元（图 22、23）。

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "FirstGame::steven z") |>
  units(points = set.ona$points$ENA_UNIT$`FirstGame::steven z`,
    points_color = "red", show_mean = FALSE, show_points = TRUE, with_ci = FALSE) |>
  edges(weights = set.ona$line.weights$ENA_UNIT$`FirstGame::steven z`,
    edge_color = c("red")) |>
  nodes(self_connection_color = c("red"))
ona:::plot.ena.ordered.set(set.ona, title = "SecondGame::samuel o") |>
  units(points = set.ona$points$ENA_UNIT$`SecondGame::samuel o`,
    points_color = "blue", show_mean = FALSE, show_points = TRUE, with_ci = FALSE) |>
  edges(weights = set.ona$line.weights$ENA_UNIT$`SecondGame::samuel o`,
    edge_color = c("blue")) |>
  nodes(self_connection_color = c("blue"))
```
]

在本例中，两个单元都在 `Design.Reasoning` 与 `Data` 之间建立了相对强连接。然而对单元 A（红）而言，连接相对更多地是从 `Design.Reasoning` 到 `Data`，而非相反；这表明该单元更常以 `Data` 作出响应。相反，单元 B（蓝）更常以 `Design.Reasoning` 响应 `Data`。

相减网络可使此类差异更显著（图 24）。

#codeblock[
```r
mean1 = as.vector(as.matrix(set.ona$line.weights$ENA_UNIT$`FirstGame::steven z`))
mean2 = as.vector(as.matrix(set.ona$line.weights$ENA_UNIT$`SecondGame::samuel o`))
subtracted.mean = mean1 - mean2
ona:::plot.ena.ordered.set(set.ona, title = "subtracted network") |>
  units(points = set.ona$points$ENA_UNIT$`FirstGame::steven z`, points_color = "red",
    show_mean = FALSE, show_points = TRUE, with_ci = FALSE) |>
  units(points = set.ona$points$ENA_UNIT$`SecondGame::samuel o`, points_color = "blue",
    show_mean = FALSE, show_points = TRUE, with_ci = FALSE) |>
  edges(weights = subtracted.mean * 2, edge_color = c("red", "blue")) |>
  nodes(self_connection_color = c("red", "blue"))
```
]

#imgfig("22", [FirstGame 一名学生的 ONA 网络], "figures/ch18_22.svg", width: 78%)

#imgfig("23", [SecondGame 一名学生的 ONA 网络], "figures/ch18_23.svg", width: 78%)

`Design.Reasoning` 与 `Data` 之间的连接由两个三角形组成：一个蓝色三角形从 `Data` 指向 `Design.Reasoning`，另一个红色三角形从 `Design.Reasoning` 指向 `Data`。这表明虽然两个单元都在这两个编码之间建立了强连接，但相对有向频率不同。回想在相同两个单元的 ENA 相减网络中，`Data` 与 `Design.Reasoning` 之间的连接基本相同。ONA 通过考虑事件顺序表明，虽然无向相对频率相似，但两个学生建立连接的时间顺序存在差异。

#imgfig("24", [显示 FirstGame 一名学生（红）与 SecondGame 另一名学生（蓝）差异的 ONA 相减网络], "figures/ch18_24.svg", width: 78%)

== 4.6　统计比较组间差异

除网络的视觉比较外，ONA 点可统计分析。例如可检验一个条件的关联模式是否与另一个条件显著不同。为演示参数和非参数方法，下面使用 Student t 检验和 Mann–Whitney U 检验检验 FirstGame 与 SecondGame 条件差异。

#codeblock[
```r
install.packages('lsr');library(lsr)
ona_first_points_d1 = as.matrix(set.ona$points$Condition$FirstGame)[, 1]
ona_second_points_d1 = as.matrix(set.ona$points$Condition$SecondGame)[, 1]
ona_first_points_d2 = as.matrix(set.ona$points$Condition$FirstGame)[, 2]
ona_second_points_d2 = as.matrix(set.ona$points$Condition$SecondGame)[, 2]
t_test_d1 = t.test(ona_first_points_d1, ona_second_points_d1)
t_test_d2 = t.test(ona_first_points_d2, ona_second_points_d2)
```
]

#outblock[
```text
x: t = -3.7729, df = 41.001, p-value = 0.0005111; mean x = -0.0544, mean y = 0.0643
y: t = -6.9301e-16, df = 45.45, p-value = 1
```
]

沿 x 轴（MR1），假设方差不相等的双样本 t 检验显示 FirstGame（均值 = −0.05，SD = 0.09，N = 26）与 SecondGame（均值 = 0.06，SD = 0.12，N = 22；t(41.001) = −3.77，p = 0.00，Cohen's d = 1.1）在 alpha = 0.05 下统计显著不同。沿 y 轴（SVD2），FirstGame（均值 = −1.73，SD = 0.17，N = 26）与 SecondGame（均值 = 1.74，SD = 0.17，N = 22；t(45.45) = 0，p = 1.00，Cohen's d = 0.00）无显著差异。

Mann–Whitney U 检验是独立的双样本 t 检验的非参数替代；先安装 `rcompanion` 包计算效应量 r，然后进行检验。

#codeblock[
```r
library(rcompanion)
w_test_d1 = wilcox.test(ona_first_points_d1, ona_second_points_d1)
w_test_d2 = wilcox.test(ona_first_points_d2, ona_second_points_d2)
```
]

#outblock[
```text
x: W = 130, p-value = 0.0009533
y: W = 264, p-value = 0.6593
```
]

沿 x 轴（MR1），Mann–Whitney U 检验显示 FirstGame（Mdn = −0.04，N = 26）与 SecondGame（Mdn = 0.10，N = 22；U = 130，p = 0.001，r = 0.00）在 alpha = 0.05 下统计显著不同；沿 y 轴（SVD2），FirstGame（Mdn = 0.001，N = 26）与 SecondGame（Mdn = 0.00，N = 22；U = 264，p = 0.66，r = 0.71）无显著差异。

== 4.7　模型评价

=== 4.7.1　解释方差

在 ONA 中，为在二维空间中表示高维向量，ONA 使用奇异值分解或均值旋转结合 SVD。对每个降维维度，可计算该维度解释的单元间关联模式方差。

#codeblock[
```r
head(set.ona$model$variance, 2)
##       MR1      SVD2
## 0.1367940 0.2736079
```
]

在上例中，由于使用均值旋转方法，第一维度标记为 MR1，第二维度标记为 SVD2。两个维度合起来解释了超过 40% 的方差。与其他统计模型一样，更高的解释方差并不必然表明更好的模型，因为它可能来自过拟合，但它提供了模型质量的一个指标。

=== 4.7.2　拟合优度

在 ONA 中，良好拟合意味着空间中节点位置——因而网络可视化——与模型的数学性质一致；换言之，我们可以自信地依赖网络可视化解释 ONA 模型。ONA 用于实现高拟合优度的过程称为共配准，与 ENA 所用相同。共配准的数学细节超出本章范围，可见 Bowman 等人 \[2\]。要检验模型拟合优度，使用 `ona::correlations`。值越接近 1，模型拟合优度越高。大多数 ENA 模型拟合优度远高于 0.90。

#codeblock[
```r
ona::correlations(set.ona)
##     pearson  spearman
## 1 0.9801173 0.9801799
## 2 0.9801431 0.9759160
```
]

=== 4.7.3　闭合解释循环

评价 ONA 模型的另一种方法是确认定量模型（本例为 ONA 模型）与原始定性数据之间的一致性。换言之，我们可以回到原始数据确认定量发现公正地表示了数据。这种方法是定量民族志领域所谓“闭合解释循环”的一个例子 \[1\]。

例如，基于前节对“SecondGame::samuel o”网络的视觉分析，我们感兴趣于原始数据中哪些行促成了从 `Performance.Parameters` 到 `Design.Reasoning` 的连接。首先回顾“SecondGame::samuel o” ONA 网络的样子。根据 `Technical.Constraints` 到 `Performance.Parameters` 的连接方向和强度，我们期望看到更多 Samuel 以“Design.Reasoning”响应“Performance.Parameters”的例子，而非相反（图 25）。

#codeblock[
```r
ona:::plot.ena.ordered.set(set.ona, title = "SecondGame::samuel o") |>
  units(points = set.ona$points$ENA_UNIT$`SecondGame::samuel o`,
    points_color = "blue", show_mean = FALSE, show_points = TRUE, with_ci = FALSE) |>
  edges(weights = set.ona$line.weights$ENA_UNIT$`SecondGame::samuel o`,
    edge_color = c("blue")) |>
  nodes(self_connection_color = c("blue"))
```
]

为此使用 `view()` 函数并指定所需参数，这将在 Viewer 面板激活窗口。若太小不便阅读，可点击“Show in new window”按钮在浏览器中查看。在 Viewer 面板中，把光标悬停在任意粗体行上，会出现大小为 7 行的矩形，表示大小为 7 的移动诗节窗口中参照行（粗体行）及其前 6 行。`Technical.Constraints` 列和 `Design.Reasoning` 列中的 1 和 0 显示连接发生的位置（图 26）。

#imgfig("25", [SecondGame 一名学生的 ONA 网络], "figures/ch18_25.svg", width: 78%)

#imgfig("26", [`view()` 函数结果截图。高亮行表示同一诗节窗口内的行], "figures/ch18_26.svg", width: 86%)

注意这里查看的是与 ENA 第 3.7.3 节相同的定性例子。第 2477 行 Samuel 分享了他关于“注意（一个）设备如何相对于其他设备得分”的 \[Design.Reasoning\]，以回应 Casey 在第 2476 行关于 \[Performance.Parameters\]“没有一个来源/传感器能在每个方面都最好，所以我们必须牺牲某些属性”的说法，以及 Jackson 在第 2475 行关于安全作为 \[Performance.Parameters\] 之一的说法：“当涉及不同属性时，我认为每个都各有其重要性，但我认为安全是最重要的之一”。这里，ONA 不仅能像 ENA 那样捕捉编码 `Design.Reasoning` 与 `Performance.Parameters` 之间的共现，还能表示从 `Design.Reasoning` 到 `Performance.Parameters` 的连接方向。

== 4.8　在其他分析中使用 ONA 模型输出

与 ENA 一样，ONA 模型的输出可作为其他统计模型的输入；使用 ENA 点的示例见第 3.8 节。

= 5　附加特性

以上各节演示了如何进行 ENA 分析和 ONA 分析。本节展示如何把新数据投影到用不同数据构建的空间中，只要两组使用相同编码即可。

== 5.1　ENA 中的投影

要把一个模型的 ENA 点投影到用不同数据构建的空间中，替换 `ena.make.set` 的 `rotation.set` 参数。下面例子中，使用 SecondGame 单元构建“专家”模型，并把 FirstGame（新手）单元投影到该空间。通过把新手模型单元投影到专家模型空间，用户可以根据专家模型节点位置定义的两个维度解释投影新手单元的网格。换言之，在专家空间的背景下解释新手网络（图 27、28）。

#codeblock[
```r
data = rENA::RS.data
exp.data = subset(data, Condition == "SecondGame")
nov.data = subset(data, Condition == "FirstGame")
units_exp = exp.data[, c("Condition", "UserName")]
conversation_exp = exp.data[, c("Condition", "GroupName", "ActivityNumber")]
codes_exp = exp.data[, codeCols]
meta_exp = exp.data[, c("CONFIDENCE.Change", "CONFIDENCE.Pre", "CONFIDENCE.Post", "C.Change")]
set_exp = ena.accumulate.data(text_data = exp.data[, 'text'], units = units_exp,
  conversation = conversation_exp, codes = codes_exp, metadata = meta_exp,
  window.size.back = 7) |> ena.make.set()
units_nov = nov.data[, c("Condition", "UserName")]
conversation_nov = nov.data[, c("Condition", "GroupName", "ActivityNumber")]
codes_nov = nov.data[, codeCols]
meta_nov = nov.data[, c("CONFIDENCE.Change", "CONFIDENCE.Pre", "CONFIDENCE.Post", "C.Change")]
set_nov = ena.accumulate.data(text_data = nov.data[, 'text'], units = units_nov,
  conversation = conversation_nov, codes = codes_nov, metadata = meta_nov,
  window.size.back = 7) |> ena.make.set(rotation.set = set_exp$rotation)
plot_exp = ena.plotter(set_exp, points = TRUE, mean = TRUE, network = TRUE, print.plots = FALSE)
plot_nov = ena.plotter(set_nov, points = TRUE, mean = TRUE, network = TRUE, print.plots = FALSE)
plot_exp$plot
plot_nov$plot
```
]

#imgfig("27", [专家模型中所有单元的平均网络], "figures/ch18_28.svg", width: 80%)

#imgfig("28", [投影到专家空间的新手学生平均网络], "figures/ch18_27.svg", width: 80%)

== 5.2　ONA 中的投影

ONA 中投影工作方式类似（图 29）。

#codeblock[
```r
data = ona::RS.data
exp.data = subset(data, Condition == "SecondGame")
nov.data = subset(data, Condition == "FirstGame")
units = c("UserName", "Condition", "GroupName")
codes = c('Data', 'Technical.Constraints', 'Performance.Parameters',
  'Client.and.Consultant.Requests', 'Design.Reasoning', 'Collaboration')
hoo = conversation_rules((Condition %in% UNIT$Condition & GroupName %in% UNIT$GroupName))
accum.exp = contexts(exp.data, units_by = units, hoo_rules = hoo) |>
  accumulate_contexts(codes = codes, decay.function = decay(simple_window, window_size = 7),    return.ena.set = FALSE, norm.by = NULL)
set.exp = model(accum.exp)
accum.nov = contexts(nov.data, units_by = units, hoo_rules = hoo) |>
  accumulate_contexts(codes = codes, decay.function = decay(simple_window, window_size = 7),    return.ena.set = FALSE, norm.by = NULL)
set.nov = model(accum.nov)
set = model(accum.nov, rotation.set = set.exp$rotation)
ona:::plot.ena.ordered.set(set, title = "novice data into expert space") |>
  units(points = set$points, show_mean = TRUE, show_points = TRUE, with_ci = TRUE) |>
  edges(weights = set$line.weights) |>
  nodes(self_connection_color = "red", node_size_multiplier = 0.6)
```
]

#imgfig("29", [把新手数据投影到专家空间], "figures/ch18_29.svg", width: 80%)

= 6　讨论

本章介绍了两种使用编码数据量化、可视化和解释网络的技术：ENA 和 ONA。通过一个记录学生协作解决工程设计问题时协作话语的演示数据集，我们提供了如何使用 R 中的 ENA 和 ONA 建模复杂协作思维的逐步说明。本章结合理论解释与教程，旨在帮助对网络分析技术和 R 有不同熟悉程度的研究者。本章主要展示这两种工具的标准和最常用用途。ENA 和 ONA 的 R 包与其他 R 包一样，为研究者提供灵活性以根据具体需要调整分析。例如，具备高级 R 知识的用户可提供自己的邻接矩阵，并把 ENA 或 ONA 仅用作可视化工具而非集成的建模与可视化工具。

由于本章侧重技术和实践，我们省略了对 ENA 和 ONA 理论、方法学和数学基础的详细解释，而这些对于使用这些技术进行知情的、基于理论的学习分析研究至关重要。关于这些方面的更详细论文见延伸阅读部分。

#include "refs/ch18.typ"
