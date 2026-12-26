#import "../template.typ": *

= 第 6 章　假设检验


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/xkcdmulttest-newspapertitle.png", height: 8cm))
]


假设检验是科学的主力工具之一。正是借助假设检验，我们才能基于有限的数据样本得出结论或做出决策。例如，某种疾病的新疗法通常需要通过临床试验来批准，这类试验旨在判断该疗法相比其他现有选择是否具有更好的疗效，以及副作用的权衡是否可以接受。此类试验成本高昂，且可能耗时长久。因此，我们能招募的患者数量有限，需要基于有限的已观察患者反应样本进行推断。数据是有噪声的，因为患者的反应不仅取决于治疗本身，还取决于许多我们无法控制的其他因素。样本量需要足够大，才能使我们得出可靠的结论。另一方面，样本量也不能过大，以免浪费宝贵的资源或时间，例如使药物价格不必要地昂贵，或使本可从新药中获益的患者无法获得该药。假设检验的这套机制在很大程度上正是着眼于此类应用而发展起来的，尽管如今它的应用范围已广泛得多。


在生物数据分析中（以及其他许多领域#footnote[检测信用卡欺诈、垃圾邮件检测、$. . .$];），我们经常看到假设检验被用来筛选成千上万甚至数百万个可能的假设，以找出值得进一步研究的那些。例如，研究人员会筛选遗传变异与表型的关联，或者筛选基因表达水平与疾病的关联。在这里，“值得研究”往往被解读为“具有统计学显著性”，尽管这两个概念显然并不等同。可以说，统计学显著性是做出数据驱动的决策去发现有趣事物的必要条件，但显然并不充分。无论如何，这种大规模的关联筛选与多重假设检验密切相关。


== 6.1　本章目标


在本章中，我们将：


- 熟悉假设检验的统计学机制，包括其术语体系、目的，以及优势与局限。
- 理解多重检验的含义。
- 认识到多重检验并不是一个问题——恰恰相反，它是一个机遇，因为它克服了单一检验的许多局限。
- 理解错误发现率（FDR）。
- 学习如何绘制诊断图。
- 利用假设加权来提高分析的功效。


=== 6.1.1　从消防水管中喝水


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/active-substance-discovery-robot-screening-robot.jpg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.1　现代生物学中的高通量数据需要通过数百万次假设检验来筛选关联。（#link("https://www.research.bayer.com/en/automated-search-for-active-ingredients-with-robots.aspx")[来源：拜耳];）]]
]


如果统计检验——在不确定性下做决策——在只做一次决策时就已经显得困难，那么请做好准备：在基因组学中，或者更笼统地说，在“大数据”场景下，我们需要完成的不是一次，而是成千上万乃至数百万次这样的决策。在第 2 章中，我们看到了表位检测的例子，以及不仅要考虑一个位置、而是要考虑多个位置所带来的挑战。类似地，在全基因组测序中，我们要扫描基因组中的每一个位置，寻找手头的 DNA 测序数据与参考序列（或另一组测序数据）之间存在差异的证据：如果分析的是人类数据，那就是大约六十亿次检验！在遗传或化合物筛选中，我们要检验每种试剂在实验中相对于对照是否有效应：这又是数以万计、甚至数以百万计的检验。在第 8 章中，我们将对 RNA-Seq 数据进行差异表达分析，对所检测的数千个基因逐一应用假设检验。


=== 6.1.2　检验与分类


假设我们测量某种标记分子的丰度水平，以判断所研究的细胞处于细胞状态 A 还是 B。首先，假设我们没有任何先验假设，只是想利用数据在两种结果之间做出一种大致对称的选择。这是一项#emph[分类];任务，我们将在第 12 章讨论分类。本章考虑的是非对称的情形：基于我们已有的知识（可以称之为#emph[先验];知识），细胞状态 A 占主导地位，是“默认”状态。只有当存在足够强的证据时，我们才会判定为 B。也许 B 很罕见、不寻常且有趣，一旦发现它，我们就会投入资源进一步研究；而 A 则平淡无奇，无需后续跟进。在这类情形下，假设检验的机制正适合我们。


严格来说，假设检验与分类有许多相似之处。在两种情形下，我们的目标都是利用数据在若干可能的决策之间做出选择。二者的界限可能比较模糊，甚至可以把假设检验视为分类的一种特例。然而，这两种方法面向的目标和底层假设各不相同。当你遇到一个统计决策问题时，不妨先判断哪种方法更为合适。


=== 6.1.3　错误发现率还是 p 值？


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-FDRvspstatic1-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.2　做出二元（是/否）决策。这里，我们基于某个连续取值的分数 $x$（沿 $x$ 轴显示）将两种可能的决策称为“阳性”和“阴性”。蓝色阴影曲线显示其中一类（阴性）的 $x$ 分布密度，红色阴影曲线显示另一类（阳性）的分布密度。两个分布有明显区别（红色取值总体偏低），但存在一定重叠。黑色竖条标示了某个决策边界的选择，由此产生四种可能的结果，以颜色图例突出显示。我们可以把这种情形看作一个双组分混合模型：蓝色组分面积为 2/3，红色组分为 1/3，总面积为 1。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-FDRvspstatic2-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.3　与图 6.2 类似，但这里我们用一个非线性、严格递增的变换函数 $p = f ( x )$ 把 $x$ 从其原始取值范围变换到 $[ 0 \, 1 ]$ 范围，并且我们选择该函数使得变换后的蓝色分布为均匀分布。这样的函数总是存在的：它就是 $x$ 的累积分布函数（我们在 3.6.7 节中已经见过）。我们把变换的结果称为#strong[p 值];。式 6.2 中对 FDR 的定义在图 6.2 和本图中同样适用。]]
]


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-FDRvspanim-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.4　这段动画突出展示了使用一般分数 $x$（如图 6.2 所示）与使用正式假设检验得到的 p 值（如图 6.3 所示）进行决策之间的相似之处。我们将在 6.10 节和图 6.17 中结合两组模型再次讨论这些概念。]]
]


传统上，假设检验的教学都以 p 值为先，把它作为最根本、最基础的概念来介绍，然后再把多重检验和错误发现率作为派生的、附加的概念来讲解。这样做有充分的数学和实践上的理由，本章其余部分也遵循这一传统。不过，在这一导言性的小节中，我们想指出：错误发现率其实是更直观的概念，而且在实际应用中也往往更有用。p 值则较为抽象，人们常常不清楚拿它能做什么，因此总让那些想用它做决策的人感到困惑。所以这里我们尝试换一种更有教学意义的方式，颠倒顺序，先学习错误发现率。之后我们可以把 p 值看作一种次优的选择——当错误发现率无法获得时，我们才不得不求助于它。


请看图 6.2，它用一个两成分混合模型来表示一个二元决策问题。我们约定：每当汇总统计量 $x$ 特别小，即落在竖直黑条左侧时#footnote[这就是“不失一般性”：我们也可以把 $x$ 轴翻转过来，把得分高的称为发现。];，就称一次#emph[发现];。那么，#emph[错误发现率];#footnote[这是一个相当非正式的定义。更精确的定义可参见例如 #raw("( Storey 2003 ; Efron 2010 )"); 以及 6.10 节。];（FDR）就是所有发现中错误发现所占的比例，即：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("FDR") = upright("浅蓝色阴影区域的面积") / upright("竖线左侧各区域面积之和（浅蓝 + 深红）") .
$, text(size: 9pt)[(6.1)])]



FDR 不仅取决于决策阈值（竖线）的位置，还取决于两个成分分布的形状和位置，以及它们的相对面积。在图 6.2 和图 6.3 中，蓝色成分的面积是红色成分的两倍，这反映了蓝色类别（在本例中）的出现频率是红色类别的两倍（或者说：先验上是红色类别的两倍）。


请注意，这一定义并不需要 p 值的概念，甚至不需要计算 p 值。它适用于任意定义的得分 $x$。不过，它需要知道以下三件事：


+ 蓝色类别中 $x$ 的分布（蓝色曲线），
+ 红色类别中 $x$ 的分布（红色曲线），
+ 蓝色类别与红色类别的相对大小。


如果我们知道这些，那么到这里基本上就大功告成了；或者我们可以进入第 12 章的监督分类，该章讨论如何将图 6.2 推广到多元的 $x$。


然而，很多时候我们并不完全知道这些，这就进入了假设检验的领域。具体来说，假设两个类别中的一个（比如蓝色那个）比另一个更容易处理，我们可以通过第一性原理或模拟来确定它的分布。我们利用这一点把得分 $x$ 变换到 0 到 1 之间的标准化范围（见图 6.2—6.4），并称之为 #emph[p 值];。我们给这个类别起一个更正式的名字：#emph[原假设];。这就解决了上面列表中的第 1 点。我们不坚持要求知道第 2 点（并且给红色类别也起了另一个正式的名字，#emph[备择假设];）。至于第 3 点，我们可以采用一个保守的上限，即原假设远比备择假设更普遍（或者：更可能出现），并在原假设为真的条件下进行计算。这是传统的假设检验方法。


因此，我们不是基于直观的错误发现率（FDR，公式 6.2）来做决策，而是基于


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("p 值") = upright("浅蓝色阴影区域的面积") / upright("全部蓝色区域的面积") .
$, text(size: 9pt)[(6.2)])]



换句话说，p 值是对一个相当复杂的问题（而且可能是错误的问题）给出的精确且通常相对容易计算的答案。FDR 回答的是正确的问题，但需要多得多的输入信息，而这些信息我们往往并不具备。


=== 6.1.4　多重检验带来的机会


关于多重检验，这里有一个好消息：即使我们并不明确知道上面列表中第 2 点和第 3 点的信息（甚至即使我们对第 1 点也不确定#raw("( Efron 2010 )");），我们也许仍能从这种多重性中推断出这些信息——从而把 p 值转化为 FDR 的估计！


因此，多重检验往往能让我们的推断更可靠，也让我们的任务更简单。由于我们拥有如此多的数据，就不必只依赖抽象的假设。我们可以通过实证来检验数据是否真正满足检验的前提条件。这一切都极其有用，而且我们恰恰是#emph[因为];这种多重性才得以获得。所以，我们不应把多重检验看作一个“问题”或“负担”，而应把它看作一个机会！


== 6.2　一个例子：抛硬币


现在让我们深入探讨假设检验，从单个检验开始。为了真正理解其机制，我们使用一个尽可能简单的例子：假设我们反复抛一枚硬币，想看看它是否是公平的#footnote[我们之所以讨论抛硬币，并不是因为它本身有多重要，而是因为它是一个简单的“模式系统”（正如我们在生物学中使用模式生物一样）：一切都易于计算，而且理解抛硬币不需要太多领域知识。所有重要的概念都会在这里出现，之后只需补充更多细节，就能把它们应用到其他问题中。];。我们抛硬币 100 次，每次记录结果是正面还是反面。于是，我们得到一份大致如下的记录：


HHTTHTHTT…


我们可以在 R 中模拟这一过程。假设我们抛的是一枚不均匀的硬币，因此把 #raw("probHead"); 设为不等于 1/2：


```r
set.seed(0xdada)
numFlips = 100
probHead = 0.6
coinFlips = sample(c("H", "T"), size = numFlips,
  replace = TRUE, prob = c(probHead, 1 - probHead))
head(coinFlips)
```


```
[1] "T" "T" "H" "T" "H" "H"
```


现在，如果硬币是均匀的，我们预期大约有一半的时间会得到正面。让我们看看实际情况。


```r
table(coinFlips)
```


```
coinFlips
 H  T 
59 41 
```


所以这与 50/50 是不同的。假设我们把数据拿给一位朋友看，但不告诉他们这枚硬币是否公平，而他们的先验假设，也就是他们的原假设，是硬币大体上是公平的。这些数据是否足以让他们得出这枚硬币不公平的结论？他们知道随机抽样带来的差异是意料之中的。为了做出判断，我们来看检验统计量——即 100 次抛硬币中正面朝上的总次数——在硬币公平情况下的抽样分布#footnote[我们其实还没有真正定义“公平”的含义——一个合理的定义是正面和反面出现的可能性相等，并且每次抛掷的结果不依赖于之前的抛掷。对于更复杂的应用，确定最合适的原假设可能需要一番思考。];。正如第 1 章所述，在 $n$ 次独立抛掷硬币中，正面朝上的次数 $k$ 服从


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
P ( K = k thin \| thin n \, p ) = vec(n, k) p^k #h(0em) ( 1 - p )^(n - k) \,
$, text(size: 9pt)[(6.3)])]



其中 $p$ 是正面朝上的概率（若假设硬币公平则为 0.5）。我们把上式左边读作“在给定 $n$ 和 $p$ 的取值时，$K$ 的观测值为 $k$ 的概率”。统计学家喜欢区分统计量的所有可能取值与实际观测到的那个值#footnote[换句话说，$K$ 是我们概率模型中的抽象随机变量，而 $k$ 是它的实现，也就是一个具体的数据点。];：我们用大写的 $K$ 表示可能的取值（因此 $K$ 可以是 0 到 100 之间的任何数），用小写的 $k$ 表示观测值。


我们在图 6.5 中绘制了公式 6.3；为了便于对照，我们还用一条竖直的蓝色线标出了观测值 #raw("numHeads");。


```r
library("dplyr")
k = 0:numFlips
numHeads = sum(coinFlips == "H")
binomDensity = tibble(k = k,
     p = dbinom(k, size = numFlips, prob = 0.5))
```


```r
library("ggplot2")
ggplot(binomDensity) +
  geom_bar(aes(x = k, y = p), stat = "identity") +
  geom_vline(xintercept = numHeads, col = "blue")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-dbinom-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.5　参数为 $n = 100$ 和 $p = 0.5$ 的二项分布，依据公式 6.3。]]
]


假设我们并不知道公式 6.3。我们仍然可以用蒙特卡洛模拟来得到可供比较的结果：


```r
numSimulations = 10000
outcome = replicate(numSimulations, {
  coinFlips = sample(c("H", "T"), size = numFlips,
                     replace = TRUE, prob = c(0.5, 0.5))
  sum(coinFlips == "H")
})
ggplot(tibble(outcome)) + xlim(-0.5, 100.5) +
  geom_histogram(aes(x = outcome), binwidth = 1, center = 50) +
  geom_vline(xintercept = numHeads, col = "blue")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-rbinom-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.6　由 $10000$ 次模拟得到的二项分布的近似（参数与图 6.5 相同）。]]
]


正如预期，最可能出现的正面朝上次数是 50，也就是抛掷次数的一半。但我们看到，50 附近的其他数值也相当可能出现。那么，我们该如何量化判断：观测值 59 究竟属于公平硬币下很可能出现的那些数值，还是它对期望值的偏离已经大到足以让我们有足够的信心断定这枚硬币有偏？我们把所有可能的 $k$（0 到 100）分成两个互补的子集：#strong[拒绝域];和不拒绝域。我们这里的选择#footnote[更多相关内容见 6.3.1 节。];是：在原假设下，让拒绝域容纳尽可能多的 $k$，同时使它们的总概率保持在某个阈值 $alpha$（比如 0.05）以下。


在下面的代码中，我们使用 #strong[#link("https://cran.r-project.org/web/packages/dplyr/")[dplyr];]; 包中的 #raw("arrange"); 函数将 p 值从低到高排序，然后把结果传给 #raw("mutate");，后者会添加一个新的数据框列 #raw("reject");，该列通过计算 p 值的累积和（#raw("cumsum");）并将其与 #raw("alpha"); 比较来定义。因此，逻辑向量 #raw("reject"); 用 #raw("TRUE"); 标记出一组 #raw("k");，其总概率小于 #raw("alpha");。这些在图 6.7 中被标出，我们可以看到拒绝域并不连续——它同时包含 #raw("k"); 的极大值和极小值。


```r
library("dplyr")
alpha = 0.05
binomDensity = arrange(binomDensity, p) |>
        mutate(reject = (cumsum(p) <= alpha))

ggplot(binomDensity) +
  geom_bar(aes(x = k, y = p, col = reject), stat = "identity") +
  scale_colour_manual(
    values = c(`TRUE` = "red", `FALSE` = "darkgrey")) +
  geom_vline(xintercept = numHeads, col = "blue") +
  theme(legend.position = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-findrej-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.7　同图 6.5，拒绝域（红色）的选取方式是：使其包含总面积不超过 $alpha = 0.05$ 的尽可能多的分组区间。]]
]


对概率进行显式求和的做法很笨拙，我们在这里这样做只是为了教学目的。对于一维分布，R 不仅提供了密度函数（如 #raw("dbinom");），还提供了累积分布函数（#raw("pbinom");），后者比对概率做 #raw("cumsum"); 更精确、更快速。实际应用中应当使用后者。


#callout("tip", [任务])[
重新计算拒绝域，并绘制一幅类似图 6.7 的图，要求不使用 #raw("dbinom"); 和 #raw("cumsum");，而改用 #raw("pbinom");。

]


从图 6.7 可以看到，观测值 59 落在灰色阴影区域内，因此在显著性水平 $alpha = 0.05$ 下，我们#emph[不会];根据这些数据拒绝“硬币是均匀的”这一原假设。


#callout("warning", [问题 6.1])[
不拒绝原假设这一事实是否意味着硬币是均匀的？

]


#callout("warning", [如果我们抛更多次硬币，检测出硬币不均匀的机会会更大吗？需要抛多少次？])[
如果我们重复整个流程，再次抛硬币 100 次，#emph[这次];有没有可能拒绝原假设？

]


#callout("warning", [问题 6.4])[
如果我们把整个流程重复一遍，再次抛硬币 100 次，这次是否#emph[会];拒绝原假设呢？

]


#callout("warning", [问题 6.4])[
图 6.7 中的拒绝域是不对称的——它的左端止于 $k = 40$，而右端始于 $k = 61$。为什么会这样？还有哪些定义拒绝域的方式可能有用？

]


我们刚刚完成了二项检验的各个步骤。事实上，这是 R 中非常常见的操作，以至于它已经被封装成了一个单独的函数，我们可以将其输出与我们的结果进行比较。


```r
binom.test(x = numHeads, n = numFlips, p = 0.5)
```


```

    Exact binomial test

data:  numHeads and numFlips
number of successes = 59, number of trials = 100, p-value = 0.08863
alternative hypothesis: true probability of success is not equal to 0.5
95 percent confidence interval:
 0.4871442 0.6873800
sample estimates:
probability of success 
                  0.59 
```


== 6.3　假设检验的五个步骤


让我们来总结一下假设检验的一般原则：


+ 确定你感兴趣的效应，设计合适的实验或研究，选定一个数据汇总函数和#strong[检验统计量];。
+ 建立#strong[原假设];，它是一个简单的、在计算上易于处理的现实模型，使你能够据此计算#strong[原分布];，即在原假设为真的前提下检验统计量的可能取值及其概率。
+ 确定#strong[拒绝域];，即总概率很小的可能结果的一个子集#footnote[更多相关内容见 6.3.1 节。];。
+ 开展实验并收集数据#footnote[或者，如果别人已经做过这项实验，就下载他们的数据。];；计算检验统计量。
+ 做出决策：如果检验统计量落在拒绝域内，则拒绝原假设#footnote[也就是说，断定它不太可能是真的。];。


请注意，在这个理想化的工作流程中，我们在尚未看到数据之前，就在第 1–3 步中做出了所有重要决策。正如我们在引言（图 1 和图 2）中已经提到的那样，这通常并不现实。我们还将在 6.6 节中回到这个问题。


我们在上面的例子中使用的原假设同样存在理想化：我们假定一枚公平硬币正面朝上的概率应恰好为 0.5（而不是比如 0.500001），并且各次投掷之间绝对不存在任何相依关系。我们没有考虑空气阻力、硬币所落表面的材料弹性等可能产生的影响。这样做的好处是原假设在计算上易于处理，即可以用二项分布来描述。在这里，这些理想化似乎并无太大争议，但在其他情况下，原假设在易处理性与现实性之间的权衡可能更为重要。问题在于，如果原假设从一开始就过于理想化，那么拒绝它也就没那么有意思了。这样的结果可能有误导性，而且我们无疑是在浪费时间。


在我们的例子中，检验统计量是正面朝上的总次数。假设我们观察到连续 50 次反面朝上，然后又连续 50 次正面朝上。我们的检验统计量忽略了结果出现的顺序，因此我们会得出结论：这是一枚完全公平的硬币。然而，如果我们使用另一个检验统计量，比如连续出现两次反面的次数，我们可能就会注意到这枚硬币有些蹊跷。


#callout("warning", [问题 6.5])[
这个不同的检验统计量的原假设分布是什么？

]


#callout("warning", [问题 6.6])[
基于该统计量的检验是否通常更可取？

]


#callout("note", [解答])[
不是。虽然它对检测掷硬币结果之间的这种相关性具有更强的功效，但对检测结果本身是否存在偏差的功效却#emph[更弱];。

]


我们刚才做的，其实是考察了两类不同的#strong[备择假设];。第一类备择假设是：后续的掷硬币结果彼此仍然独立，但正面朝上的概率不等于 0.5。第二类备择假设是：正面朝上的总体概率可能仍为 0.5，但后续的掷硬币结果是相关的。


#callout("warning", [问题 6.7])[
回忆第 1 章中充分统计量的概念。正面朝上的总次数是二项分布的充分统计量吗？为什么它对我们第一类备择假设可能是一个好的检验统计量，而对第二类却不是？

]


因此请记住，我们通常有多种可选的检验统计量（原则上，它可以是数据的任何数值汇总）。做出正确的选择，对于获得具有良好功效的检验十分重要#footnote[参见 1.4.1 节和 6.4 节。];。而什么是正确的选择，取决于我们预期会遇到哪一类备择假设。这一点并不总是容易事先知道。


选定检验统计量之后，我们需要计算它的原假设分布。这既可以用纸笔推导，也可以通过计算机模拟来实现。纸笔解法是参数化的，会得到一个封闭形式的数学表达式（如式 6.3），其优点在于它对原假设的一定范围内的模型参数（例如 $n$、$p$）都成立，而且对任意一组具体参数都能快速计算。但它并不总像掷硬币的例子那样容易。有时，纸笔解法在计算上难到几乎不可能；另一些时候，它可能需要简化假设。一个例子是 $t$ 统计量的原假设分布（我们将在本章后面看到）。如果我们假设数据相互独立且服从正态分布，就可以计算它，所得结果称为 $t$ 分布。这类建模假设可能或多或少符合现实。而通过模拟来获得原假设分布，则可能更准确、更贴近现实，甚至可能更直观。模拟的缺点是可能耗时较长，而且要系统地理解参数变化如何影响结果，还需要额外的工作。总体而言，在参数化理论适用时使用它更为优雅#footnote[这些假设并不需要#emph[完全];成立——只要理论的预测是对真实情况的合理近似即可。];。拿不准的时候，就做模拟——或者两者都做。


=== 6.3.1　拒绝域


如何为你的检验选择合适的拒绝域？首先，它的大小应该是多少？这取决于你对#strong[显著性水平];（即假阳性率）$alpha$ 的选择，它是指即使原假设为真，检验统计量落入该区域的总概率#footnote[某些人在某个时期针对一组特定问题，共同约定 $alpha = 0.05$ 算作“小”。但这个数字本身并没有什么特别之处，在任何具体情形下，决策阈值的最佳选择可能很大程度上取决于具体背景#raw("( Wasserstein and Lazar 2016 ; Altman and Krzywinski 2017 )");。];。


确定了大小之后，下一个问题是它的形状。对于任意给定的大小，通常存在多种可能的形状。合理的做法是要求：当备择假设为真时，检验统计量落入拒绝域的概率尽可能大。换句话说，我们希望检验具有很高的#strong[功效];（即真阳性率）。


我们在计算图 6.7 的拒绝域代码中所使用的准则是，使该区域包含尽可能多的 #raw("k");。这是因为在没有任何关于备择分布的信息时，一个 #raw("k"); 与任何其他同样好，因此我们最大化它们的总数。


由此带来的结果是，图 6.7 中的拒绝域被分摊在分布的两个尾部。这是因为我们预计不均匀的硬币既可能偏向正面，也可能偏向反面；我们无从知晓。如果我们确实知道，就会把拒绝域全部集中在相应的一侧，例如，如果我们认为偏差偏向正面，就集中在右尾。这样的选择也分别称为#emph[双侧];检验和#emph[单侧];检验。更一般地说，如果我们对备择分布有一些假设，这会影响我们对拒绝域形状的选择。


== 6.4　错误的类型


在阐明了假设检验的机制之后，我们可以评估自己做得如何。表 6.1 将实际情况（原假设是否为真）与我们在看到数据后是否拒绝原假设的决策进行了对比。


#table(
  columns: 3,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[检验与现实]], [#strong[原假设为真]], [#strong[$. . .$ 为假]]),
  [#strong[拒绝原假设];], [第一类错误（假阳性）], [真阳性],
  [#strong[不拒绝];], [真阴性], [II 型错误（假阴性）],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 6.1　检验结果与现实情况的对照。]]


我们总是可以以增加另一类错误为代价来降低其中一类错误。真正的挑战在于在两者之间找到可接受的权衡。图 6.2 展示了这一点。我们可以通过把阈值向右移动来降低#strong[假阳性率];（FPR），也就是变得更“保守”，但代价是更高的#strong[假阴性率];（FNR）。类似地，我们可以通过把阈值向左移动来降低 FNR，但同样要付出 FPR 升高的代价。再补充一点术语：FPR 就是我们前面提到的概率 $alpha$。$1 - alpha$ 也称为检验的#strong[特异度];。FNR 有时也写作 $beta$，而 $1 - beta$ 则称为检验的#strong[功效];、#strong[灵敏度];或#strong[真阳性率];。


#callout("warning", [问题 6.8])[
在 6.3 节的末尾，我们学习了单侧检验和双侧检验。为什么要有这种区分？既然双侧检验对更大一类备择假设都敏感，为什么不总是使用双侧检验呢？

]


== 6.5　t 检验


许多实验测量结果以有理数的形式记录，而我们能做的最简单的比较就是两组之间的比较，比如说，经某种物质处理的细胞与未处理的细胞。适用于这类情形的基本检验是 $t$ 检验。其检验统计量定义为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
t = c #h(0em) frac(m_1 - m_2, s) \,
$, text(size: 9pt)[(6.4)])]



其中 $m_1$ 和 $m_2$ 是两组数据的均值，$s$ 是合并标准差，$c$ 是一个取决于样本量（即两组的观测数 $n_1$ 和 $n_2$）的常数。用公式表示#footnote[每个人都应该努力记住式 6.4，而式 6.5 则可以在需要时查阅。];为：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
m_g & = 1 / n_g sum_(i = 1)^(n_g) x_(g \, i) quad quad quad g = 1 \, 2\

s^2 & = frac(1, n_1 + n_2 - 2) (sum_(i = 1)^(n_1) (x_(1 \, i) - m_1)^2 + sum_(j = 1)^(n_2) (x_(2 \, j) - m_2)^2)\

c & = sqrt(frac(n_1 n_2, n_1 + n_2))
$, text(size: 9pt)[(6.5)])]



其中 $x_(g \, i)$ 是 $g^(upright("th"))$ 组中的第 $i^(upright("th"))$ 个数据点。我们用 R 的 #strong[datasets]; 包中的 #raw("PlantGrowth"); 数据来试一试。


```r
library("ggbeeswarm")
data("PlantGrowth")
ggplot(PlantGrowth, aes(y = weight, x = group, col = group)) +
  geom_beeswarm() + theme(legend.position = "none")
tt = with(PlantGrowth, 
       t.test(weight[group =="ctrl"],
              weight[group =="trt2"],
              var.equal = TRUE))
tt
```


```

    Two Sample t-test

data:  weight[group == "ctrl"] and weight[group == "trt2"]
t = -2.134, df = 18, p-value = 0.04685
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
 -0.980338117 -0.007661883
sample estimates:
mean of x mean of y 
    5.032     5.526 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-plantgrowth-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.8　#raw("PlantGrowth"); 数据。]]
]


#callout("warning", [问题 6.9])[
与 #raw("trt1"); 的比较结果如何？#raw("trt1"); 与 #raw("trt2"); 的比较又如何？

]


为了计算 p 值，#raw("t.test"); 函数使用了 $t$ 统计量（式 6.4）的渐近理论；该理论指出，在两组均值相等的原假设下，该统计量服从一个已知的数学分布，即自由度为 $n_1 + n_2 - 2$ 的所谓 $t$ 分布。这一理论还使用了额外的技术性假设，即数据相互独立，且来自标准差相同的正态分布。我们可能会担心这些假设。显然它们并不成立：体重总是正数，而正态分布却覆盖整个实数轴。问题在于，这种对理论假设的偏离是否会造成实质性的差异。我们可以用置换检验来弄清这一点（我们将在 6.5.1 节中更详细地讨论置换检验背后的思想）。


#callout("warning", [问题 6.10])[
仿照图 6.5 和图 6.6 中处理抛硬币的方式，绘制上述 $t$-检验的理论零分布与模拟零分布。

]


#callout("note", [解答])[
```r
plgr = dplyr::filter(PlantGrowth, group %in% c("ctrl", "trt2"))

alpha  = 0.05
xrange = 5 * c(-1, 1)
deckel = function(x) ifelse(x < xrange[1], xrange[1], ifelse(x > xrange[2], xrange[2], x))

sim_null = tibble(
  t = replicate(10000, t.test(weight ~ sample(group), var.equal = TRUE, data = plgr)$statistic)
)
sim_thresh = quantile(sim_null$t, c(alpha/2, 1-alpha/2))
sim_null = mutate(sim_null, 
  t = deckel(t),        # avoid warnings about out of range data
  reject = ifelse(t <= sim_thresh[1], "low", ifelse(t > sim_thresh[2], "high", "none"))
) 

theo_thresh = qt(c(alpha/2, 1-alpha/2), df =  nrow(plgr) - 2)
theo_null = tibble(
  t = seq(-5, 5, by = 0.05),
  density = dt (x = t, df = nrow(plgr)  - 2),
  reject = ifelse(t <= theo_thresh[1], "low", ifelse(t > theo_thresh[2], "high", "none"))
)

p1 = ggplot(sim_null, aes(x = t, col = reject, fill = reject)) +
       geom_bar(stat = "bin", breaks = seq(-5, 5, by = 0.2)) 
p2 = ggplot(theo_null, aes(x = t, y = density, col = reject, fill = reject)) +
       geom_area() 

for (p in list(p1, p2))
  print(p + 
        geom_vline(xintercept = tt$statistic, col = "#101010") +
        scale_colour_manual(values = c(low = "blue", high = "red", none = "darkgrey")) +
        scale_fill_manual(values = c(low = "blue", high = "red", none = "darkgrey")) + 
        xlim(xrange) + theme(legend.position = "none"))
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, grid(columns: (1fr, 1fr), column-gutter: 8pt, align: center + bottom,
    image("../figures/ch06/fig-testing-tnull-1.png", width: 100%),
    image("../figures/ch06/fig-testing-tnull-2.png", width: 100%)))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.9　模拟零分布（左）与理论零分布（右）的比较：$t$ 统计量落在两端拒绝域内的部分以红色和蓝色标出，黑色竖线标示观测到的 $t$ 统计量。]]
]

]

#callout("warning", [问题 6.11])[
如果我们考虑 $t$ 的绝对值而不是 $t$ 本身，上一题的解答会不会变得更简单？

]


#callout("note", [解答])[
可以。如果我们不关心差异的方向，就可以直接在 $upright("abs") ( t )$ 上进行操作，这样只需一个拒绝域，而不必分别设置下侧和上侧拒绝域。

]


$t$ 检验有多种变体，都可以通过 #raw("t.test"); 函数的参数来选择。我们上面做的是双侧两样本非配对方差相等检验。#emph[双侧];指的是：无论处理组植株的重量是大于还是小于未处理组，我们都愿意拒绝原假设。


#emph[两样本];#footnote[容易引起混淆的是，#emph[样本];一词在统计学和生物学中的含义不同。在生物学中，样本是指进行实验检测的单个标本；而在统计学中，它指的是一组测量值，例如式 6.5 中的 $n_1$ 元组 $(x_(1 \, 1) \, . . . \, x_(1 \, n_1))$，其中可以包含多个生物学样本。在可能造成混淆的场合，我们把来自单个生物学样本的数据称为一个#emph[观测];。];表示我们比较的是两组的均值；另一种选择是将某一组的均值与一个给定的固定数值进行比较。


#emph[非配对];意味着两组测量值之间不存在直接的 1:1 对应关系。反之，如果数据是在同一批植株上于处理前后分别测得的，那么配对检验会更合适，因为它考察的是每株植物内部重量的变化，而不是其绝对重量。


#emph[方差相等];指的是统计量（式 6.4）的计算方式。当各组内部的方差大致相同时，该表达式最为合适。如果方差差异很大，则存在另一种形式（Welch 的 $t$ 检验）及其相应的渐近理论。


#strong[独立性假设];。现在我们来尝试一件奇特的事情：把数据复制一份。


```r
with(rbind(PlantGrowth, PlantGrowth),
       t.test(weight[group == "ctrl"],
              weight[group == "trt2"],
              var.equal = TRUE))
```


```

    Two Sample t-test

data:  weight[group == "ctrl"] and weight[group == "trt2"]
t = -3.1007, df = 38, p-value = 0.003629
alternative hypothesis: true difference in means is not equal to 0
95 percent confidence interval:
 -0.8165284 -0.1714716
sample estimates:
mean of x mean of y 
    5.032     5.526 
```


请注意，组均值（以及差值）的估计值没有改变，但 p 值现在小得多！由此我们可以得出两个结论：


- $t$ 检验的效能取决于样本量。即使潜在的生物学差异相同，观测值更多的数据集往往会给出更显著的结果#footnote[你还可以从数字 $n_1$ 和 $n_2$ 在公式 6.5 中出现的方式看出这一点。];。
- 测量值之间相互独立的假设非常重要。对相同数据进行明显的复制是依赖性的一种极端形式，但在某种程度上，如果混淆了不同的重复水平，也会发生类似的事情。例如，假设你有 8 株植物的数据，但对每株植物都测量了同一指标两次（技术重复），那么假装这些是 16 个独立的测量值就是错误的。


=== 6.5.1　置换检验


在上面，当我们把参数化 $t$ 检验的结果与应用于 $t$ 统计量的置换检验的结果进行对比时，发生了什么？重要的是要意识到这是两个不同的检验，它们结果的相似性是理想的，但纯属巧合。在参数化检验中，$t$ 统计量的零分布来自所假设的数据零分布，即 $( n_1 + n_2 )$ 维空间 $bb(R)^(n_1 + n_2)$ 中具有单位协方差的多元正态分布，并且是连续的：即 $t$ 分布。相比之下，我们检验统计量的置换分布是离散的，因为它是从来自单个数据实例（$n_1 + n_2$ 个观测值）的观测标签的有限个 $( n_1 + n_2 ) !$ 种置换#footnote[或者是为了节省计算时间而使用的随机子集。];中得到的。这里我们唯一假设的是，在零假设下，变量 $X_(1 \, 1) \, . . . \, X_(1 \, n_1) \, X_(2 \, 1) \, . . . \, X_(2 \, n_2)$ 是可交换的。从逻辑上讲，这一假设蕴含于参数化检验的假设之中，但更弱。置换检验使用的是 $t$ 统计量，而不是 $t$ 分布（也不是正态分布）。这两个检验给出了非常相似的结果，这是中心极限定理的结论。


== 6.6　p 值操控（P-value hacking）


让我们回到抛硬币的例子。我们在 5% 的显著性水平上没有拒绝原假设（硬币是公平的）——尽管我们“知道”它并不公平，毕竟在 6.2 节中 #raw("probHead"); 被设为 0.6。假设我们现在开始尝试不同的检验统计量：也许是连续出现 3 次或更多正面的序列数，或者是前 50 次抛掷中正面的次数，等等。在某个时刻，我们总会碰巧找到一个检验，其结果给出一个很小的 p 值——哪怕只是出于偶然（毕竟，在原假设即硬币公平的条件下，p 值小于 0.05 的概率本来就是二十分之一）。我们刚才做的就是所谓的 #strong[p 值操纵];（p-value hacking）#footnote[#link("http://fivethirtyeight.com/features/science-isnt-broken")[http:\/\/fivethirtyeight.com/features/science-isnt-broken];]; #raw("( Head et al. 2015 )");。问题所在显而易见：为了证明自己的观点，我们不遗余力地“拷问”数据，直到某个统计量给出我们想要的结果。一种相关的做法是#strong[假设切换];（hypothesis switching），即 #strong[HARKing];——在结果已知之后再提出假设：我们手头有一个数据集，也许已经投入了大量时间和金钱来构建它，因此我们需要得出结果。于是我们提出许多不同的原假设和检验统计量，逐一检验并不断迭代，直到能够报告出点什么为止。


这些做法违背了假设检验的规则。正如 6.3 节所述，我们规定了一套按顺序进行的流程：先选定假设和检验方法，然后再收集数据。但正如第 2 章所见，这类做法在现实中确实颇具诱惑力。对于生物学数据，我们在“标准化”数据、变换数据、尝试校正批次效应、剔除离群值等方面往往有太多不同的选择……这个话题复杂且没有定论。#raw("Wasserstein and Lazar ( 2016 )"); 对科学研究中 p 值使用中的问题以及一些常见误解做了一个可读性很强的简短总结，同时也强调了如何有效地使用 p 值。其核心信息是：对你的数据、尝试过哪些分析以及如何进行分析，都要做到完全透明，并提供分析代码。只有在这样的背景信息之下，p 值才有意义。


#strong[避免谬误];。请记住，我们的统计检验从来都不是要证明原假设为真——我们只是在判断是否有证据表明它为假。如果较高的 p 值#emph[能够];表明原假设为真，那么我们就可以提出一个完全荒谬的原假设，做一个毫不相关的实验，收集少量没有定论的数据，得到一个不过是 0 到 1 之间随机数的 p 值（因此有较大概率高于我们的阈值 $alpha$），然后——瞧——我们的假设就“被证明”了！


== 6.7　多重检验


#callout("warning", [问题 6.12])[
查一下 #link("http://xkcd.com/882")[xkcd 第 882 幅漫画];。为什么报纸没有报道其他颜色的结果？

]


漫画中所展示的困境在生物学的高通量数据中同样会出现，而且来势更猛！你要面对的不只是 20 种颜色的软心豆粒糖，而可能是 20,000 个基因在两种条件间的差异表达检验，或者是基因组中 60 亿个可能发生 DNA 突变的位置。那么我们该如何应对？让我们再次回顾那张将统计检验结果与现实联系起来的表（表 6.2），这次以多个假设的视角来审视一切。


#table(
  columns: 4,
  align: left + horizon,
  inset: 6pt,
  stroke: 0.4pt + luma(180),

  table.header([#strong[检验与现实]], [#strong[原假设为真]], [#strong[$. . .$ 为假]], [#strong[合计]]),
  [#strong[拒绝];], [$V$], [$S$], [$R$],
  [#strong[未拒绝];], [$U$], [$T$], [$m - R$],
  [#strong[合计];], [$m_0$], [$m - m_0$], [$m$],
)

#align(center)[#text(size: 9pt, fill: luma(55))[表 6.2　多重假设检验结果的分类计数。]]


- $m$：检验（及原假设）的总数
- $m_0$：真实原假设的个数
- $m - m_0$：错误原假设的个数
- $V$：假阳性的个数（第一类错误的度量）
- $T$：假阴性的个数（第二类错误的度量）
- $S$、$U$：真阳性和真阴性的个数
- $R$：拒绝的个数


在本章的其余部分，我们将探讨控制第一类错误和第二类错误的各种方法。


== 6.8　族错误率


#strong[族错误率];（FWER）是指 $V > 0$ 的概率，也就是说，我们犯一个或多个假阳性错误的概率。我们可以把它计算为完全不犯任何假阳性错误这一事件的补集#footnote[假设各检验相互独立。];。


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
P ( V > 0 ) & = 1 - P ( upright("没有拒绝任何 ") m_0 upright(" 个原假设") )\

 & = 1 - ( 1 - alpha )^(m_0) arrow.r 1 quad upright("当 ") m_0 arrow.r oo .
$, text(size: 9pt)[(6.6)])]



对于任意固定的 $alpha$，只要 $m_0$ 达到 $1 \/ alpha$ 的量级，这个概率就相当可观，并且随着 $m_0$ 的增大而趋于 1。这种关系在 DNA 比对之类的实验中会产生严重后果，因为这类实验要在庞大的潜在匹配数据库中进行搜索。例如，如果两个人的 DNA 图谱因随机误差而匹配的概率是百万分之一，而你的 DNA 要与一个包含 80 万条图谱的数据库进行比对，那么与数据库发生随机命中（即你本人并不在数据库中）的概率为：


```r
1 - (1 - 1/1e6)^8e5
```


```
[1] 0.5506712
```


这个概率相当高。而且一旦数据库再增加几百万条图谱，假命中实际上就不可避免了。


#callout("warning", [问题 6.13])[
证明：当 $m_0$ 较大时，式 6.6 的概率确实会变得非常接近 1。

]


=== 6.8.1　Bonferroni 方法


如果我们想控制 FWER，该如何选择每个假设的 $alpha$？上面的计算表明，$alpha$ 与 $m_0$ 的乘积或许是一个合理的粗略估计。通常我们并不知道 $m_0$，但我们知道 $m$，它是 $m_0$ 的一个上界，因为 $m_0 lt.eq m$。Bonferroni 方法很简单：如果我们想在水平 $alpha_(upright("FWER"))$ 上控制 FWER，就应选择每个假设的阈值 $alpha = alpha_(upright("FWER")) \/ m$。下面我们通过一个例子来验证这一点。


```r
m = 10000
ggplot(tibble(
  alpha = seq(0, 7e-6, length.out = 100),
  p     = 1 - (1 - alpha)^m),
  aes(x = alpha, y = p)) +  geom_line() +
  xlab(expression(alpha)) +
  ylab("Prob( no false rejection )") +
  geom_hline(yintercept = 0.05, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-bonferroni-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.11　Bonferroni 方法。图中绘制了 $m = 10000$ 时式 6.6 的曲线，它是 $alpha$ 的函数。]]
]


在图 6.11 中，黑色曲线与红色曲线（对应数值 0.05）相交于 $alpha = 5.13 times 10^(- 6)$，这个值只比 Bonferroni 方法所隐含的 $0.05 \/ m$ 略大一点。


#callout("warning", [问题 6.14])[
为什么这两个值不完全相同？

]


然而，这种方法的一个潜在缺点是：如果 $m_0$ 很大，拒绝阈值就会非常小。这意味着，如果我们还想有检测出任何东西的机会，各个检验就必须非常有效。通常，控制 FWER 过于严苛，会导致为生成和整理数据所花费的时间和金钱得不到有效利用。接下来我们会看到，还有一些更细致的方法来控制第一类错误。


== 6.9　错误发现率


我们来看一些数据。加载 RNA-Seq 数据集 #raw("airway");，其中包含四个人类气道平滑肌原代细胞系的基因表达测量值（基因水平计数），分别有和没有地塞米松（一种合成糖皮质激素）处理。我们将使用 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 方法，第 8 章会对此进行更详细的讨论。目前只需知道它对每个基因执行差异表达检验即可。从概念上讲，所检验的原假设与 $t$ 检验类似，只是由于我们处理的是计数数据，细节稍微复杂一些。


```r
library("DESeq2")
library("airway")
data("airway")
aw   = DESeqDataSet(se = airway, design = ~ cell + dex)
aw   = DESeq(aw)
awde = as.data.frame(results(aw)) |> dplyr::filter(!is.na(pvalue))
```


#callout("tip", [任务])[
查看 #raw("awde"); 的内容。

]


#callout("tip", [任务])[
（可选）查阅 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 的 vignette 和/或第 8 章，以了解上述代码块的具体作用。

]


=== 6.9.1　p 值直方图


#strong[p 值直方图];是对任何涉及多重检验的分析都十分重要的合理性检查。它是两个成分组成的混合分布：


#strong[原假设（null）：];来自原假设为真的那些检验的 p 值。


#strong[备择假设（alt）：];来自原假设不为真的那些检验的 p 值。这两个成分的相对大小取决于真原假设和真备择假设所占的比例（即取决于 $m_0$ 和 $m$），通常可以从直方图中直观地估计出来。如果我们的分析具有较高的统计功效，那么第二个成分（“alt”）主要由较小的 p 值构成，即在直方图中表现为靠近 0 的一个峰；如果对某些备择假设的检验功效不高，我们预期这个峰会向右延伸，即出现一个“肩部”。对于“null”成分，根据 p 值在连续数据和检验统计量情形下的定义，我们预期它在 $[ 0 \, 1 ]$ 上服从均匀分布。下面我们来绘制 airway 数据 p 值的直方图。


```r
ggplot(awde, aes(x = pvalue)) +
  geom_histogram(binwidth = 0.025, boundary = 0)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-awpvhist-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.12　#raw("airway"); 数据的 p 值直方图。]]
]


在图 6.12 中，我们看到了预期的混合分布。我们还看到，null 成分并非完全平坦（均匀）：这是因为数据是计数数据。当计数较高时，它们看起来近似连续；但对于计数较低的检验，数据的离散性以及由此得到的 p 值的离散性就体现在直方图右侧的尖峰上。


现在假设我们拒绝所有 p 值小于 $alpha$ 的检验。我们可以借助类似图 6.13 的图形直观地估计错误发现比例，该图由以下代码生成。


```r
alpha = binw = 0.025
pi0 = 2 * mean(awde$pvalue > 0.5)
ggplot(awde,
  aes(x = pvalue)) + geom_histogram(binwidth = binw, boundary = 0) +
  geom_hline(yintercept = pi0 * binw * nrow(awde), col = "blue") +
  geom_vline(xintercept = alpha, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-awpvvisfdr-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.13　利用 p 值直方图对 FDR 进行直观估计。]]
]


可以看到，第一个区间 $[ 0 \, alpha ]$ 中共有 4772 个 p 值，其中我们预计约有 945 个来自真实的原假设（如蓝色线所示）。因此，我们可以将错误拒绝的比例估计为


```r
pi0 * alpha / mean(awde$pvalue <= alpha)
```


```
[1] 0.1980092
```


#strong[错误发现率];（FDR）定义为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("FDR") = upright("E") #h(-1em) [frac(V, max ( R \, 1 ))] \,
$, text(size: 9pt)[(6.7)])]



其中 $R$ 和 $V$ 的含义与表 6.2 中相同。分母中的表达式确保了即使 $R = 0$，FDR 仍有良好的定义（此时按定义有 $V = 0$）。注意，如果所有原假设都为真，即 $V = R$，那么 FDR 就与 FWER 完全相同。$upright("E[ ]")$ 表示#strong[期望值];。这意味着，FDR 并不是与某一次特定实验中 $V$ 和 $R$ 的具体结果相关联的量。更确切地说，在我们选定了检验方法及其相应的拒绝规则之后，它是在所做出的全部拒绝中第一类错误所占的平均#footnote[由于 FDR 是一个期望值，它并不能提供最坏情形下的控制：在任何单独一次实验中，所谓的错误发现比例（FDP），即实际取到的值 $v \/ r$（不带 $upright("E[ ]")$），可能远高于或远低于 FDR。];比例，其中这一平均是（至少在概念上）对该实验的许多重复实例取的。


=== 6.9.2　控制 FDR 的 Benjamini-Hochberg 算法


对于上一节的“直观 FDR”方法，有一种更为优雅的替代方案。该过程由 #raw("Benjamini and Hochberg ( 1995 )"); 提出，包含以下步骤：


- 首先，将 p 值按升序排列，$p_(( 1 )) . . . p_(( m ))$
- 然后，对于给定的 $phi$（我们的目标 FDR），找出满足以下条件的最大 $k$：$p_(( k )) lt.eq phi thin k \/ m$
- 最后，拒绝假设 $1 \, . . . \, k$


通过一个简单的图形演示，我们可以看到这一方法应用于我们的 RNA-Seq p 值时的效果：


```r
phi  = 0.10
awde = mutate(awde, rank = rank(pvalue))
m    = nrow(awde)

ggplot(dplyr::filter(awde, rank <= 7000), aes(x = rank, y = pvalue)) +
  geom_line() + geom_abline(slope = phi / m, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-BH-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.14　Benjamini-Hochberg 方法的可视化。图中放大显示了最低的 7000 个 p 值。]]
]


该方法找到黑色曲线（我们的 p 值）与红色直线（斜率为 $phi \/ m$）相交的最右侧的点，然后拒绝其左侧的所有检验。


```r
kmax = with(arrange(awde, rank),
         last(which(pvalue <= phi * rank / m)))
kmax
```


```
[1] 4099
```


#callout("warning", [问题 6.15])[
将 #raw("kmax"); 的值与上文中的数字 4772（图 6.13）进行比较。为什么两者不同？

]


#callout("warning", [问题 6.16])[
查看 R 自带的 #raw("p.adjust"); 函数中与选项 #raw("method=\"BH\""); 相关的代码。它与我们在上文中所做的有何异同？

]


#callout("warning", [问题 6.17])[
#strong[Schweder–Spjøtvoll 图];：参见 #raw("Schweder and Spjøtvoll ( 1982 )"); 中的图 1–3。对 #raw("awde"); 中的数据绘制一幅类似的图。它与图 6.14 和图 6.13 有何关联？

]


#callout("note", [解答])[
在 #raw("Benjamini and Hochberg ( 1995 )"); 的十三年前，#raw("Schweder and Spjøtvoll ( 1982 )"); 就提出了一种针对观测到的 $p$ 值的诊断图，可用于估计真实原假设所占的比例。对于一系列假设检验 $H_1 \, . . . \, H_m$，其 $p$ 值为 $p_i$，他们建议绘制


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
(1 - p_i \, N ( p_i )) quad upright("对 ") i in 1 \, . . . \, m \,
$, text(size: 9pt)[(6.8)])]



其中 $N ( p )$ 是大于 $p$ 的 $p$ 值的个数。将这一诊断图应用于 #raw("awde$pvalue"); 的结果见图 6.15。当所有原假设都为真时，每个 $p$ 值都在 $[ 0 \, 1 ]$ 上均匀分布。因此，样本 $( p_1 \, . . . \, p_m )$ 的经验累积分布应接近直线 $F ( t ) = t$。由对称性，$( 1 - p_1 \, . . . \, 1 - p_m )$ 也同样如此。当（不失一般性）前 $m_0$ 个原假设为真、其余 $m - m_0$ 个为假时，$( 1 - p_1 \, . . . \, 1 - p_(m_0) )$ 的经验累积分布同样应接近直线 $F_0 ( t ) = t$。而另一方面，$( 1 - p_(m_0 + 1) \, . . . \, 1 - p_m )$ 的经验累积分布应接近某个函数 $F_1 ( t )$，该函数位于 $F_0$ 之下，但当 $t$ 接近 $1$ 时会急剧上升并趋近于 1。在实际中，我们并不知道哪些原假设为真，因此我们只能观测到一个混合分布，其经验累积分布应接近


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
F ( t ) = m_0 / m F_0 ( t ) + frac(m - m_0, m) F_1 ( t ) .
$, text(size: 9pt)[(6.9)])]



图 6.15 展示的正是这样一种情形。如果对于较小的 $t$，$F_1 ( t ) \/ F_0 ( t )$ 较小（即这些检验具有足够的功效），那么可以通过对图形左侧部分拟合一条直线，再观察其在右侧的高度，来估计混合比例 $m_0 / m$。图中红线展示了这样的拟合。这里，我们只关注那些计数数据并非全都很小的检验（#raw("baseMean>=1");），因为对于这些检验，p 值的零分布足够接近均匀分布（即不会出现上文提到的离散性），但你也可以尝试对所有基因绘制同样的图。


```r
awdef = awde |>
  dplyr::filter(baseMean >=1) |> 
  arrange(pvalue) |>
  mutate(oneminusp = 1 - pvalue,
         N = n() - row_number())
jj = round(nrow(awdef) * c(1, 0.5))
slope = with(awdef, diff(N[jj]) / diff(oneminusp[jj]))
ggplot(awdef) +
  geom_point(aes(x = oneminusp, y = N), size = 0.15) + 
  xlab(expression(1-p[i])) +
  ylab(expression(N(p[i]))) +
  geom_abline(intercept = 0, slope = slope, col = "red3") +
  geom_hline(yintercept = slope, linetype = "dotted") +
  geom_vline(xintercept = 1, linetype = "dotted") +
  geom_text(x = 0, y = slope, label = paste(round(slope)), 
            hjust = -0.1, vjust = -0.25) 
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-SchwederSpjotvoll-1.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.15　Schweder–Spjøtvoll 图，如问题 6.17 的解答所述。]]
]


#raw("awdef"); 中共有 22853 行，因此根据这个简单的估计，备择假设的数目为 22853-17302=5551。

]


== 6.10　局部错误发现率（local FDR）


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/xkcd1132-frequentists_vs_bayesians_2x.png", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.16　来自 #link("http://xkcd.com/1132")[http:\/\/xkcd.com/1132];——频率学派只掌握当前可获得的数据，而贝叶斯学派则可以借助她对世界的理解或以往的经验。作为一名贝叶斯学者，她会具备足够的物理学知识，明白我们太阳的质量太小，不可能变成新星。即使她不懂物理，她也可能是一名#strong[经验贝叶斯学者];，从过去无数个太阳没有变成新星的日子中提取先验。]]
]


本章开头插图中的 xkcd 漫画把多重检验问题解读为一种累积错误的方式，结局颇为“阴险”；而图 6.16 则凸显了多重检验带来的机会：当我们进行大量检验时，可以利用这种多重性来加深理解，这是单次检验无法做到的。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-lfdr-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.17　局部错误发现率与两组模型，其中 $f_(upright("alt")) ( p )$ 和 $pi_0 = 0.6$ 有若干种选择；上图为密度（顶部）和分布函数（底部）。]]
]


让我们回到图 6.13 中的直方图。从概念上讲，我们可以用所谓的两组模型#raw("( Efron 2010 )");来理解它：


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
f ( p ) = pi_0 + ( 1 - pi_0 ) f_(upright("alt")) ( p ) \,
$, text(size: 9pt)[(6.10)])]



其中，$f ( p )$是分布的密度（即数据量无限、分组区间无限小时直方图应有的样子），$pi_0$是 0 到 1 之间的一个数，表示均匀成分所占的比例，$f_(upright("alt"))$则是备择成分。这是一个混合模型，我们在第 4 章已经见过。混合密度以及边际密度 $f ( p )$ 在图 6.17 的上面板中可视化：蓝色区域合起来对应 $f_(upright("alt")) ( p )$ 的图形，灰色区域对应 $f_(upright("null")) ( p ) = pi_0$ 的图形。如果我们现在考虑某个特定的阈值 $p$（比如图 6.17 中的 $p = 0.1$），那么就可以按如下方式计算：在这个阈值下被拒绝的假设是假阳性的概率。我们把阈值处 $f$ 的值（红线）分解为来自原假设的贡献（浅红色，$pi_0$）和来自备择假设的贡献（深红色，$( 1 - pi_0 ) f_(upright("alt")) ( p )$）。于是#strong[局部错误发现率];为


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("fdr") ( p ) = frac(pi_0, f ( p )) .
$, text(size: 9pt)[(6.11)])]



根据定义，这个量介于 0 和 1 之间。注意图 6.17 中的 $upright("fdr")$ 是 $p$ 的单调递增函数，这符合我们的直觉：fdr 应在 $p$ 最小时最低，然后逐渐增大，直到在最右端达到 1。我们不仅可以对红线做类似的分解，也可以对曲线下面积做类似的分解。即


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
F ( p ) = integral_0^p f ( t ) thin d t \,
$, text(size: 9pt)[(6.12)])]



而深灰色区域（即 $pi_0$ 乘以 $p$）与总面积 $F ( p )$ 之比就是#strong[尾部面积错误发现率];（Fdr#footnote[按照惯例，在两组模型（式 6.10）的语境下，局部错误发现率用小写缩写 fdr 表示，尾部面积错误发现率用缩写 Fdr 表示。而缩写 FDR 则用于最初的定义（式 6.7），它更为一般，即不依赖于式 6.10 的建模假设。];），


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
upright("Fdr") ( p ) = frac(pi_0 thin p, F ( p )) .
$, text(size: 9pt)[(6.13)])]



我们将在图 6.21 中使用 $F$ 的数据版本来做诊断。


#strong[#link("https://bioconductor.org/packages/qvalue/")[qvalue];]; 和 #strong[#link("https://cran.r-project.org/web/packages/fdrtool/")[fdrtool];]; 这两个包提供了将这些模型拟合到数据的工具。


```r
library("fdrtool")
ft = fdrtool(awde$pvalue, statistic = "pvalue")
```


在 #strong[#link("https://cran.r-project.org/web/packages/fdrtool/")[fdrtool];]; 中，我们上面所说的 $pi_0$ 被称为 #raw("eta0");：


```r
ft$param[,"eta0"]
```


```
     eta0 
0.8822922 
```


#callout("warning", [问题 6.18])[
上面调用 #raw("fdrtool"); 所生成的图展示了什么？

]


#callout("tip", [任务])[
探索 #emph[list]; #raw("ft"); 的其他元素。

]


#callout("warning", [问题 6.19])[
经验贝叶斯方法中的“经验”一词指的是什么？

]


=== 6.10.1　局部与总体


FDR（或 Fdr）是集合层面的性质。它是一个单一的数字，适用于多重检验分析过程中所做出的整个拒绝集合。相比之下，fdr 是一种局部性质，它针对的是单个假设。回想一下图 6.17，其中 fdr 是沿密度图的 $x$ 轴逐点计算的，而 Fdr 则取决于红线左侧的面积。


#callout("warning", [问题 6.20])[
查一查经济学中#emph[总成本];和#emph[边际成本];的概念。你能看出它们与 Fdr 和 fdr 之间的类比吗？

]


#callout("note", [解答])[
对于一个生产 $m$ 件产品的生产过程而言，总成本是所有相关成本之和。单件产品的平均成本是一个假想的量，由总成本除以 $m$ 得到。边际成本是多生产一件产品所需的成本，它往往与平均成本差别很大。例如，让一个外行学会在钢琴上弹奏一首贝多芬奏鸣曲可能需要相当多的时间，但之后再弹一遍所需的额外付出却相对很少：边际成本远低于固定成本（因而也远低于总成本）。边际成本高于平均成本的一个例子是跑步：穿上鞋出门跑 10 公里对大多数人来说还可以忍受（甚至可能乐在其中），而每多跑 10 公里却会带来不成比例的不适。

]


=== 6.10.2　术语


从历史上看，人们一直用#emph[多重检验校正];和#emph[校正后的 p 值];来指代这一过程及其输出。在错误发现率的语境下，这些术语非但无益，甚至令人困惑，我们主张避免使用。它们暗示我们先拿到一组 p 值 $( p_1 \, . . . \, p_m )$，套用某种标准流程，然后得到一组“校正后的”或“调整后的” p 值 $( p_1^(upright("adj")) \, . . . \, p_m^(upright("adj")) )$。然而，Benjamini-Hochberg 方法的输出并不是 p 值，FDR、Fdr 和 fdr 也都不是。请记住，FDR 和 Fdr 是集合层面的性质，把它们与单个检验关联起来，就像混淆平均成本与边际成本一样没有道理。Fdr 和 fdr 还依赖于大量的建模假设。在下一节中你还会看到，Benjamini-Hochberg 方法并非唯一的选择，还存在一些重要而有用的扩展方法，它们进一步打破了人们所假想的、多重检验过程的输入（假设集合和 p 值）与其输出之间的直接对应关系。


== 6.11　独立假设加权


到目前为止，我们所看到的 Benjamini-Hochberg 方法与两组模型都隐含地假设了各假设之间具有#emph[可交换性];：我们使用的仅仅是 p 值，除此之外没有考虑任何额外的信息。这并不总是最优的，这里我们将研究一些改进方法。


我们来看一个例子。直观上，比对到基因上的读段数较多的基因，其信噪比应当优于读段数较少的基因，而这会影响我们检验的效能。我们考察各观测之间标准化计数的均值。在 #strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 包中，这个量被称为 #raw("baseMean");。


```r
awde$baseMean[1]
```


```
[1] 708.6022
```


```r
cts = counts(aw, normalized = TRUE)[1, ]
cts
```


```
SRR1039508 SRR1039509 SRR1039512 SRR1039513 SRR1039516 SRR1039517 SRR1039520 
  663.3142   499.9070   740.1528   608.9063   966.3137   748.3722   836.2487 
SRR1039521 
  605.6024 
```


```r
mean(cts)
```


```
[1] 708.6022
```


接下来，我们绘制该量在各个基因上的直方图，并将其与 p 值对照作图（图 6.18 和图 6.19）。


```r
ggplot(awde, aes(x = asinh(baseMean))) +
  geom_histogram(bins = 60)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-basemean-hist-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.18　#raw("baseMean"); 的直方图。可以看到它覆盖了很大的动态范围，从接近 0 到约 330000。]]
]


```r
ggplot(awde, aes(x = rank(baseMean), y = -log10(pvalue))) +
  geom_hex(bins = 60) +
  theme(legend.position = "none")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-basemean-scp-1.png", width: 40%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.19　#raw("baseMean"); 的秩与 p 值负对数的散点图。当 #raw("baseMean"); 较小时，不会出现小的 p 值。只有当基因在所有观测上的读段计数达到一定规模时，差异表达检验才有足够的效能给出较小的 p 值。]]
]


#callout("warning", [问题 6.21])[
为什么在直方图中我们使用了 $upright("asinh")$ 变换？如果不做变换、使用对数变换、或使用平移对数变换（即 $log ( x + upright("const.") )$），直方图会是什么样子？

]


#callout("warning", [问题 6.22])[
在散点图中，为什么对 p 值使用了 $- log_10$？为什么对 #raw("baseMean"); 使用秩变换？

]


为方便起见，我们将 #raw("baseMean"); 离散化为一个因子变量 #raw("group");，它对应六个大小相等的组。


```r
awde = mutate(awde, stratum = cut(baseMean, include.lowest = TRUE,
  breaks = signif(quantile(baseMean,probs=seq(0,1,length.out=7)),2)))
```


在图 6.20 和图 6.21 中，我们可以看到按 #raw("stratum"); 分层后的 p 值直方图和经验累积分布函数（ECDF）。


```r
ggplot(awde, aes(x = pvalue)) + facet_wrap( ~ stratum, nrow = 4) +
  geom_histogram(binwidth = 0.025, boundary = 0)
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-awde-stratified-hist-1.png", height: 9cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.20　airway 数据的 p 值直方图，按 #raw("baseMean"); 取值递增所定义的大小相等的组进行分层。]]
]


```r
ggplot(awde, aes(x = pvalue, col = stratum)) +
  stat_ecdf(geom = "step") + theme(legend.position = "bottom")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-awde-stratified-ecdf-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.21　与图 6.20 相同的数据，以 ECDF 形式展示。]]
]


如果我们对这些分层分别拟合两组模型，那么得到的 $pi_0$ 和 $f_(upright("alt"))$ 的估计会相当不同。对于表达量最低的那部分基因，#strong[#link("https://bioconductor.org/packages/DESeq2/")[DESeq2];]; 检验的效能较低，p 值基本上全部来自原假设成分。随着平均表达量的升高，直方图中小 p 值峰的高度不断增加，反映出检验效能的持续提升。


我们能否利用这一点来改进对多重检验的处理？事实证明这是可行的。一种方法是#strong[独立假设加权];（independent hypothesis weighting，IHW）#raw("( Ignatiadis et al. 2016 ; Ignatiadis and Huber 2021 )");#footnote[还有许多其他方法，例如参见 #raw("Korthauer et al. ( 2019 )"); 的基准研究，或 #raw("Ignatiadis and Huber ( 2021 )"); 论文中的引用文献。];。


```r
library("IHW")
ihw_res = ihw(awde$pvalue, awde$baseMean, alpha = 0.1)
rejections(ihw_res)
```


```
[1] 4892
```


我们把它与普通（未加权）Benjamini-Hochberg 方法的结果比较一下：


```r
padj_BH = p.adjust(awde$pvalue, method = "BH")
sum(padj_BH < 0.1)
```


```
[1] 4099
```


使用假设加权后，我们得到了更多的拒绝结果。对于这组数据而言，差异明显但并不惊人；这是因为数据的信噪比本来就相当高。在其他功效本来就较低的情形下（例如重复样本较少、数据噪声更大，或处理效应不那么显著时），使用 IHW 带来的差异会更加明显。


我们可以看看 #raw("ihw"); 函数确定的权重（图 6.22）。


```r
plot(ihw_res)
```


```
In chunk 'fig-testing-ihwplot': Warning: `aes_string()` was deprecated in ggplot2 3.0.0.ℹ Please use tidy evaluation idioms with `aes()`.ℹ See also `vignette("ggplot2-in-packages")` for more information.ℹ The deprecated feature was likely used in the IHW package.  Please report the issue to the authors.
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch06/fig-testing-ihwplot-1.png", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 6.22　由 #raw("ihw"); 函数确定的假设权重。这里该函数的默认设置选择了 22 个分层，而在我们前面的手动探索中（图 6.20、6.21）用的是 6 个；在实践中这只是个次要细节。]]
]


直观地说，这里发生的事情是：IHW 选择给 #raw("baseMean"); 较高的假设分层赋予更大的权重，而给计数极低的分层赋予很小的权重。Benjamini-Hochberg 方法有一定的 I 类错误预算，与其把它平均分配给所有假设，不如从那些本来就不太可能出现小 fdr 的分层中把它拿走，转而“投资”到那些能在小 fdr 水平上拒绝大量假设的分层中。


#callout("warning", [问题 6.23])[
为什么图 6.22 显示的是 5 条曲线，而不是只有一条？

]


除了 p 值之外，再借助另一个汇总统计量进行分层——在我们的例子中就是 #raw("baseMean");——这种可能性存在于许多多重检验的情形中。非正式地说，我们要求这样一个所谓的#emph[协变量];（covariate）满足：


- 在原假设下与我们的 p 值统计独立，并且
- 在两组模型中，能够提供关于先验概率 $pi_0$ 和/或检验功效（备择密度 $f_(upright("alt"))$ 的形状）的信息。


这些要求可以通过如图 6.18—6.21 那样的诊断图来评估。


== 6.12　本章小结


我们探讨了#emph[单个假设检验];背后的概念，进而转向#emph[多重检验];。我们看到，一旦能够考察来自大量检验的结果所构成的整个分布，就可以克服解释单个检验所得单个 p 值时的一些局限。我们还看到，除 p 值之外，数据往往还有其他汇总统计量。我们称之为信息性协变量，并了解了如何利用它们对 p 值进行加权，从而总体上获得更多（或更好）的发现。


在#emph[多重检验];情境下使用假设检验，与#emph[单一检验];的情形截然不同：对于后者，假设检验本身可能就是最终结果，是一场漫长而昂贵的数据采集工作的顶点（理想情况下，事先就确定了假设和数据分析方案）。而在多重检验的情形中，其结果往往只是一个中间步骤：从庞大的初始假设集合中筛选出一小部分最有价值的假设。随后，这一小部分假设会接受更细致的后续分析。


我们已经了解了#emph[错误发现率];（FDR）的概念。需要牢记的是，这是一个平均意义上的性质，针对的是被选中的那部分假设。与其他平均值一样，它并不能说明任何单个假设的情况。此外还有#emph[局部错误发现率];（fdr）的概念，它确实适用于单个假设。然而，正如两组模型所揭示的，局部错误发现率与 p 值并无多少关联。人们对 p 值的诸多困惑和沮丧，似乎源于他们想用 p 值去做本应由 fdr 承担的事情。应用科学如此侧重于 p 值而非局部错误发现率，或许是一种历史性的偏差。另一方面，也存在实际的原因：p 值易于计算，而若不对模型做出很强的假设，fdr 很难从数据中估计或控制。


我们看到了诊断图的重要性，尤其是，在进行多重检验分析时，一定要查看 p 值直方图。


== 6.13　延伸阅读


- #raw("Efron ( 2010 )"); 对多重检验作了全面的教科书式论述。
- 临床试验中的结局指标更换（outcome switching）：#link("http://compare-trials.org")[http:\/\/compare-trials.org];
- 关于假设加权，可参阅 #strong[#link("https://bioconductor.org/packages/IHW/")[IHW];]; 的 vignette、IHW 论文 #raw("( Ignatiadis et al. 2016 )"); 及其中的参考文献。


== 6.14　习题


#callout("important", [习题 6.1])[
从你所擅长的科学领域中找出一个依赖多重检验的应用。找到一个示例数据集，并绘制 p 值直方图。这些假设是否全部可交换，还是存在一个或多个有信息量的协变量？绘制分层直方图。

]


#callout("important", [习题])[
与备择假设相比，为什么数理统计学家如此关注检验的原假设？

]


#callout("important", [习题 6.2])[
我们怎么可能证明原假设为真？或者证明备择假设为真？

]


#callout("important", [习题 6.3])[
构造一个比 6.5 节末尾的数据复制不那么极端的相关检验统计量例子。只模拟含真实原假设的数据，并让数据随某个连续取值的控制参数，从完全独立的重复（列）逐渐变为高度相关。检验第一类错误的控制情况（例如通过 p 值直方图）随该控制参数的变化。

]


#callout("important", [习题 6.4])[
在已发表的文献中找一个例子，看起来像是 p 值操纵（p-value hacking）、结局切换（outcome switching）或 HARKing 起了作用。

]


#callout("important", [习题 6.5])[
错误发现率（FDR）是一个期望值，也就是说，当我们希望控制某个过程的平均行为时会用到它。那么，是否存在控制最坏情形的方法呢？

]


#callout("important", [习题 6.6])[
Benjamini-Hochberg 算法的内存和时间复杂度是多少？IHW 方法又如何？你能否拟合出关于检验次数 $m$ 的多项式函数？提示：模拟检验次数不断增加的数据，用 #raw("pryr::object_size"); 或同名包中的 #raw("microbenchmark"); 等函数测量时间和内存消耗，并在双对数坐标图中将其对 $m$ 作图。

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Altman, Naomi, and Martin Krzywinski. 2017. “Points of Significance: Interpreting p Values.” Nature Methods 14 (3): 213–14. https:\/\/doi.org/10.1038/nmeth.4210. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Benjamini, Yoav, and Yosef Hochberg. 1995. “Controlling the False Discovery Rate: A Practical and Powerful Approach to Multiple Testing.” Journal of the Royal Statistical Society B 57: 289–300. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Efron, Bradley. 2010. Large-Scale Inference: Empirical Bayes Methods for Estimation, Testing, and Prediction. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Head, Megan L, Luke Holman, Rob Lanfear, Andrew T Kahn, and Michael D Jennions. 2015. “The Extent and Consequences of p-Hacking in Science.” PLoS Biology 13 (3): e1002106. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ignatiadis, Nikolaos, and Wolfgang Huber. 2021. “Covariate Powered Cross-Weighted Multiple Testing.” Journal of the Royal Statistical Society: Series B 83: 720–51. https:\/\/doi.org/10.1111/rssb.12411. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Ignatiadis, Nikolaos, Bernd Klaus, Judith Zaugg, and Wolfgang Huber. 2016. “Data-Driven Hypothesis Weighting Increases Detection Power in Genome-Scale Multiple Testing.” Nature Methods 13: 577–80. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Korthauer, K., P. K. Kimes, C. Duvallet, et al. 2019. “A practical guide to methods controlling false discoveries in computational biology.” Genome Biology 20 (1): 118. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Schweder, T., and E. Spjøtvoll. 1982. “Plots of P-values to Evaluate Many Tests Simultaneously.” Biometrika 69: 493–502. https:\/\/doi.org/10.1093/biomet/69.3.493. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Storey, John D. 2003. “The Positive False Discovery Rate: A Bayesian Interpretation and the q-Value.” The Annals of Statistics 31 (6). https:\/\/doi.org/10.1214/aos/1074290335. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Wasserstein, Ronald L, and Nicole A Lazar. 2016. “The ASA’s Statement on p-Values: Context, Process, and Purpose.” The American Statistician. ]]
]

