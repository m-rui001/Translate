#import "../template.typ": *

= 第 1 章　离散数据的生成模型


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/Pile_ou_face.svg", height: 8cm))
]


在分子生物学中，许多情形都涉及对事件进行计数：有多少个密码子使用某种拼写，有多少条 DNA 测序读段与参考序列匹配，在一条 DNA 序列中观察到多少个 CG 二核苷酸。这些计数给出的是#emph[离散];变量，而质量、强度等在#emph[连续];尺度上测量的量则不同。


如果我们知道所研究机制遵循的规则，那么即使结果是随机的，也可以通过计算和标准概率定律推导出我们感兴趣的任何事件的概率。这是一种基于演绎以及我们对概率运算知识的#emph[自上而下];的方法。在第 2 章中，你将看到如何将其与数据驱动的（#emph[自下而上];）统计建模相结合。


== 1.1　本章目标


在本章中，我们将：


- 学习如何从给定模型中获得所有可能结果的概率，并了解如何将理论频数与实际数据中观测到的频数进行比较。
- 通过一个完整的例子，探索如何使用泊松分布来分析表位检测数据。
- 了解如何试用对离散数据最有用的一些生成模型：泊松分布、二项分布、多项分布。
- 使用 R 函数计算概率并统计稀有事件。
- 从指定的分布生成随机数。


== 1.2　一个真实的例子


让我们深入看一个例子，其中我们为数据生成过程建立了一个概率模型。我们的模型假定，HIV（人类免疫缺陷病毒）基因组上的突变以每个复制周期每个核苷酸 $5 times 10^(- 4)$ 的速率发生。该速率在每个核苷酸位置上都相同，且一个位置上的突变独立于其他位置发生的情况#footnote[在实践中，严格来说，如果仔细观察，完全彻底的独立性在现实中很少成立。因此，建模者作此类断言时，通常的意思是：任何可能存在的相关性或依赖性都非常微弱且罕见，以至于忽略它们是一个足够好的近似。];。HIV 的基因组大小约为 $10^4 = 10 \, 000$ 个核苷酸，因此，经过一个复制周期后，突变总数将服从速率为 $5 times 10^(- 4) times 10^4 = 5$ 的#strong[泊松];分布#footnote[稍后我们将更详细地介绍这类概率分布];。这能告诉我们什么呢？


该概率模型预测，一个复制周期内的突变数将接近 5，且该估计的变异度为 $sqrt(5)$（标准误）。现在，对于典型 HIV 毒株中预期出现的突变数及其变异度，我们都有了基准参考值。


实际上，我们还可以推导出更详细的信息。如果我们想知道在 Poisson(5) 模型下出现 3 个突变的情况有多常见，可以使用一个 R 函数来计算观察到 $x = 3$ 个事件的概率，只需将泊松分布的#strong[速率参数];（称为 lambda，即 $lambda$）的值取为 $5$。#linebreak(); 


#aside-note[诸如 $lambda$ 和 $mu$ 这样的希腊字母，通常用来表示刻画我们所用概率分布的重要参数。]


```r
dpois(x = 3, lambda = 5)
```


```
[1] 0.1403739
```


这表明恰好观察到三个事件的概率约为 0.14，即大约七分之一。


如果我们想生成 0 到 12 所有取值的概率，并不需要写循环。只需利用 R 的序列运算符——冒号“#raw(":");”，把第一个参数设为这 13 个值构成的#strong[向量];即可。我们可以通过绘图来查看这些概率（图 1.1）。正如此图所示，本书页边的大多数插图都是由正文中展示的代码生成的。


```r
0:12
```


```
 [1]  0  1  2  3  4  5  6  7  8  9 10 11 12
```


```r
dpois(x = 0:12, lambda = 5)
```


```
 [1] 0.0067 0.0337 0.0842 0.1404 0.1755 0.1755 0.1462 0.1044 0.0653 0.0363
[11] 0.0181 0.0082 0.0034
```


```r
barplot(dpois(0:12, 5), names.arg = 0:12, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-Poisson5-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.1　由 Poisson(5) 分布建模的观测到 0、1、2、…、12 个突变的概率。该图表明我们经常观测到 4 或 5 个突变，但很少达到 12 个。该分布还延伸到更大的数值($13 \, . . .$),但其概率会依次变小，这里我们不再将其可视化。]]
]


数学理论告诉我们，观测到值 $x$ 的 Poisson 概率由公式 $e^(- lambda) lambda^x \/ x !$ 给出。本书中我们会不时讨论理论，但更倾向于展示具体的数值例子和如图 1.1 那样的可视化。


Poisson 分布是突变等稀有事件的良好模型。其他有用的#strong[离散事件];概率模型包括 Bernoulli 分布、二项分布和多项分布。我们将在本章中探讨这些模型。


== 1.3　使用离散概率模型


一个点突变要么发生，要么不发生；它是一个二元事件。两种可能的结果(是、否)称为分类变量的#strong[水平];(levels)。


并非所有事件都是二元的。例如，二倍体生物的基因型可以取三个水平(AA、Aa、aa)。


有时分类变量的水平数非常多；例如生物样本中不同细菌类型的数目(成百上千)，以及由 3 个核苷酸组成的密码子的数目(64 个水平)。


当我们在样本上测量一个分类变量时，我们通常想在一个计数向量中统计各水平的频数。R 为分类变量提供了一种特殊的编码方式，称之为#strong[因子];(factor)#footnote[R 确保因子变量不接受其他“非法”的值，这有助于保证计算的安全性。];。这里我们把 19 名受试者不同的血液基因型捕获到一个向量中并进行列表统计。


```r
genotype = c("AA","AO","BB","AO","OO","AO","AA","BO","BO",
             "AO","BB","AO","BO","AB","OO","AB","BB","AO","AO")
table(genotype)
```


```
genotype
AA AB AO BB BO OO 
 2  2  7  3  3  2 
```


创建#emph[因子];时，R 会自动检测其水平。你可以通过 #raw("levels"); 函数访问这些水平。


```r
genotypeF = factor(genotype)
levels(genotypeF)
```


```
[1] "AA" "AB" "AO" "BB" "BO" "OO"
```


```r
table(genotypeF)
```


```
genotypeF
AA AB AO BB BO OO 
 2  2  7  3  3  2 
```


#callout("warning", [问题 1.1])[
如果你想创建一个#emph[因子];，其中包含数据中尚未出现的某些水平，该怎么做？

]


#callout("note", [解答])[
查看 #raw("factor"); 函数的帮助手册页面。

]


如果数据被观测的顺序无关紧要，我们就称这个随机变量是#strong[可交换的];。在这种情况下，因子中所有可用的信息都可以由各因子水平的计数来概括。此时我们称频率向量是#strong[充分的];，足以捕获数据中的全部相关信息，从而提供了一种有效的数据压缩方式。


=== 1.3.1　伯努利试验


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/BallsinBoxes2.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.2　概率不相等的两种可能事件。我们用概率参数为 $p = 2 \/ 3$ 的伯努利分布来对其进行建模。]]
]


抛硬币有两种可能的结果。这个简单的实验称为伯努利试验，用所谓的伯努利随机变量来建模。理解这个基本构件会让你受益匪浅。我们可以用它来构建更复杂的模型。


让我们做几个实验，看看这些随机变量是什么样子。我们使用专门为生成各类分布的结果而定制的 R 函数。这些函数都以字母 #raw("r"); 开头，后跟模型的说明，这里是 #raw("rbinom");，其中 #raw("binom"); 是二项分布所用的缩写。


假设我们想模拟连续 15 次抛掷均匀硬币的过程。为了得到 15 次成功概率为 0.5（即均匀硬币）的伯努利试验的结果，我们这样写：


```r
rbinom(15, prob = 0.5, size = 1)
```


```
 [1] 0 0 0 1 1 0 0 0 0 1 0 1 1 0 0
```


我们使用带有特定一组#strong[参数];#footnote[对于 R 函数而言，参数也称为#strong[实参];（argument）。];的 #raw("rbinom"); 函数：第一个参数是我们想要观测的试验次数，这里我们选择 15。我们用 #raw("prob"); 表示成功的概率。通过 #raw("size=1");，我们声明每次单独的试验只包含一次抛硬币。


#callout("warning", [问题 1.2])[
多次重复这个函数调用。为什么结果并不总是相同的？

]


在伯努利试验中，成功与失败的概率可以不相等，只要两个概率之和为一#footnote[我们把这样的事件称为#strong[互补事件];。];。要模拟如图 1.2 所示的把球投进两个箱子共十二次试验，其中落入右侧箱子的概率为 $2 / 3$、落入左侧箱子的概率为 $1 / 3$，我们这样写：


```r
rbinom(12, prob = 2/3, size = 1)
```


```
 [1] 1 1 1 0 1 0 1 1 0 1 1 1
```


1 表示成功，即小球落入右侧的盒子；0 表示小球落入左侧的盒子。


=== 1.3.2　二项成功计数


如果我们只关心有多少个球落入右边的盒子，那么投掷的顺序就无关紧要#footnote[可交换性。];，只需将输出向量中的各元素求和即可得到这个数目。因此，我们不再需要上面看到的二值向量，而只需报告一个单独的数字。在 R 中，只需调用一次 #raw("rbinom"); 函数并将参数 #raw("size"); 设为 12 即可做到这一点。


#aside-note[有两种结果且次数为 1 或更多，就构成二项试验。当次数为 1 时，就是伯努利试验这一特例。]


```r
rbinom(1, prob = 2/3, size = 12)
```


```
[1] 9
```


这个输出告诉我们十二个球中有多少个落入了右边的盒子（即概率为 2/3 的那种结果）。当我们只有两种可能的结果时，就使用随机双盒模型，例如正面或反面、成功或失败、CpG 或非 CpG、M 或 F、Y = 嘧啶或 R = 嘌呤、患病或健康、真或假。我们只需要“成功”的概率 $p$，因为“失败”（即#emph[互补];事件）发生的概率为 $1 - p$。在观察多次这样的试验结果时，如果这些试验是可交换的#footnote[试验可交换的一种情形是它们彼此#strong[独立];。];，我们就只记录成功的次数。因此，SSSSSFSSSSFFFSF 可以概括为（成功数=10，失败数=5），或者写作 $x = 10$、$n = 15$。


在 15 次成功概率为 0.3 的伯努利试验中，成功次数被称为#strong[二项];随机变量，或者说该随机变量服从 $B ( 15 \, 0.3 )$ 分布。要生成样本，我们调用 #raw("rbinom"); 函数并将试验次数设为 15：


```r
set.seed(235569515)
rbinom(1, prob = 0.3, size = 15)
```


```
[1] 5
```


#callout("warning", [问题 1.3])[
将这个函数调用重复十次。最常出现的结果似乎是哪个？

]


#callout("note", [解答])[
出现最频繁的值是 4。事实上，我们期望 4 出现的理论比例就是当 $X$ 服从 $B ( 15 \, 0.3 )$ 时 $X = 4$ 的概率值。

]


完整的#strong[概率质量分布];可以通过输入以下命令得到：


#aside-note[我们使用函数 #raw("round"); 将打印的小数位数控制在 2 位。]


```r
probabilities = dbinom(0:15, prob = 0.3, size = 15)
round(probabilities, 2)
```


```
 [1] 0.00 0.03 0.09 0.17 0.22 0.21 0.15 0.08 0.03 0.01 0.00 0.00 0.00 0.00 0.00
[16] 0.00
```


我们可以绘制该分布的条形图，如图 1.3 所示。


```r
barplot(probabilities, names.arg = 0:15, col = "red")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-binombarplot-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.3　$B ( 15 \, 0.3 )$ 的理论分布。最高的条形位于 $x = 4$ 处。本书通篇用红色表示理论值。]]
]


试验次数就是我们在 R 中作为 #raw("size"); 参数输入的数值，通常写作 $n$；而成功概率为 $p$。数学理论告诉我们，若 $X$ 服从参数为 $( n \, p )$ 的二项分布，记作 $X tilde.op B ( n \, p )$，则观察到 $X = k$ 次成功的概率为


$
P ( X = k ) & =  frac(n times ( n - 1 ) . . . ( n - k + 1 ), k times ( k - 1 ) . . . 1) #h(0em) p^k thin ( 1 - p )^(n - k)\

 & =  frac(n !, ( n - k ) ! k !) #h(0em) p^k thin ( 1 - p )^(n - k)\

 & =  binom(n, k) #h(0em) p^k thin ( 1 - p )^(n - k) .
$



#callout("warning", [问题 1.4])[
当 $k = 3$、$p = 2 \/ 3$、$n = 4$ 时，该公式的输出是多少？

]


=== 1.3.3　泊松分布


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/Simeon_Poisson.svg", height: 13cm))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.4　Simeon Poisson，泊松分布即以他的名字命名（这也是为什么它始终首字母大写，在我们的 R 代码中除外）。]]
]


当成功概率 $p$ 很小而试验次数 $n$ 很大时，二项分布 $B ( n \, p )$ 可以被一个更简单的分布很好地近似，即具有速率参数 $lambda = n p$ 的#strong[泊松分布];。在 HIV 的例子（图 1.1）中，我们已经用过这一事实和这个分布。


#callout("warning", [问题 1.5])[
当每个核苷酸的突变概率为 $p = 5 times 10^(- 4)$ 时，在一条长为 $n = 10^4$ 个核苷酸的基因组中观察到 #raw("0:12"); 个突变的概率质量分布是多少？用二项分布 $B ( n \, p )$ 建模和用泊松分布$( lambda = n p )$建模，结果相似吗？

]


#callout("note", [解答])[
注意，与二项分布不同，泊松分布不再依赖于两个独立的参数 $n$ 和 $p$，而只依赖于它们的乘积 $n p$。与二项分布一样，我们也有一个用于计算泊松概率的数学公式（我们在 1.2 节中已经提到过这一点）：


$
P ( X = k ) = frac(lambda^k #h(0em) e^(- lambda), k !) .
$



例如，取 $lambda = 5$ 并计算 $P ( X = 3 )$：


```r
5^3 * exp(-5) / factorial(3)
```


```
[1] 0.1403739
```


我们可以将其与上面用 #raw("dpois"); 计算的结果进行比较。

]


#callout("tip", [任务])[
沿 10,000 个位置模拟一个突变率为 $5 times 10^(- 4)$ 的突变过程，并统计突变的数目。重复此过程多次，并用 #raw("barplot"); 函数绘制其分布（见图 1.5）。

]


```r
rbinom(1, prob = 5e-4, size = 10000)
```


```
[1] 6
```


```r
simulations = rbinom(n = 300000, prob = 5e-4, size = 10000)
barplot(table(simulations), col = "lavender")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-gen-simpoisson-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.5　对 B(10000, $10^(- 4)$) 进行 300000 次模拟所得的模拟分布。]]
]


现在，我们已经可以在一个案例研究中运用概率计算了。


=== 1.3.4　用于表位检测的生成模型


在检测某些药物化合物时，找出会引发过敏反应的蛋白质十分重要。负责引发这类反应的分子位点被称为#strong[表位];（epitope）。表位的技术定义如下：


#block(width: 92%, inset: (left: 14pt), stroke: (left: 1.6pt + luma(170)), above: 0.7em, below: 0.7em)[
#set par(first-line-indent: 0pt)
大分子抗原上与抗体结合的特定部分。在被 T 细胞识别的蛋白质抗原的情形下，表位或决定簇是指与主要组织相容性复合体（MHC）分子结合、从而被 T 细胞受体（TCR）识别的肽段或位点。
]


如果你对免疫学不太熟悉，这里说明一下：#strong[抗体];（antibody，示意图见图 1.6）是某些白细胞为应对体内异物而产生的一类蛋白质，这种异物被称为#strong[抗原];（antigen）。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/Antibody_IgG2.png", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.6　抗体示意图，图中以不同颜色标示出若干免疫球蛋白结构域。]]
]


抗体（以或多或少的特异性）与其抗原结合。结合的目的在于帮助摧毁抗原。根据抗原性质的不同，抗体可以通过多种方式发挥作用：有些抗体直接摧毁抗原，另一些则帮助招募白细胞来摧毁抗原。表位（epitope），又称抗原决定簇（antigenic determinant），是抗原中被免疫系统识别的部分，具体而言是被抗体、B 细胞或 T 细胞识别的部分。


==== 参数已知的 ELISA 误差模型


ELISA#footnote[#strong[E];nzyme-#strong[L];inked #strong[I];mmuno#strong[S];orbent #strong[A];ssay（酶联免疫吸附测定，#link("http://en.wikipedia.org/wiki/ELISA")[维基百科 ELISA 条目];）。]; 检测法用于检测蛋白质上不同位置的特定表位。假设我们正在使用的 ELISA 阵列满足以下事实：


- 每个位点的基线噪声水平，或者更准确地说，即假阳性率，为 1%。这是在实际上没有表位时宣称一次“命中”——即我们认为自己找到了一个表位——的概率。我们将其记作 $P ( upright("判定为表位") \| upright("无表位") )$#footnote[形如 $X \| Y$ 的表达式中的竖线表示“$X$ 发生是#emph[以]; $Y$ 成立#emph[为条件的];”。];。
- 该蛋白质在 100 个不同位置上进行检测，假设这些检测相互独立。
- 我们将检验 50 份患者样本。


==== 一位患者的数据


一位患者检测所得的数据如下：


```
  [1] 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
 [38] 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
 [75] 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
```


其中 1 表示一次命中（因此可能引发过敏反应），0 表示在该位置没有反应。


#callout("tip", [任务])[
通过模拟验证：50 个 $p = 0.01$ 的独立伯努利变量之和，在足够好的近似下，与一个 Poisson($0.5$) 随机变量相同。

]


==== 50 次检测的结果


我们将研究全部 50 位患者在 100 个位置上逐一计数的数据。如果没有过敏反应，假阳性率意味着对每位患者而言，每个位置取值为 1 的概率是 1/100。因此，在统计 50 位患者之后，我们期望在任一给定位置上，50 个观测到的 $( 0 \, 1 )$ 变量之和服从参数为 0.5 的泊松分布。一个典型的结果可能如图 1.7 所示。现在假设我们看到的实际数据如图 1.8 所示，该数据已从数据文件 #raw("e100.RData"); 加载为 R 对象 #raw("e100");。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-typicalP-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.7　由我们的背景（即假阳性命中）生成模型得到的典型数据图：蛋白质上共 100 个位置，每个位置的计数取自一个 Poisson(0.5) 随机变量。]]
]


```r
load("../data/e100.RData")
barplot(e100, ylim = c(0, 7), width = 0.7, xlim = c(-0.5, 100.5),
  names.arg = seq_along(e100), col = "darkolivegreen")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-epitopedata-1.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.8　50 位患者在 100 个位置上的 ELISA 阵列结果输出。]]
]


图 1.8 中的尖峰非常醒目。#emph[如果没有表位存在，看到高达 7 的数值的概率有多大？];#linebreak(); 如果我们考虑单个 Poisson($0.5$) 随机变量，求看到大到 7（或更大）的数值的概率，答案可以用闭式计算为


$
P ( X gt.eq 7 ) = sum_(k = 7)^oo P ( X = k ) .
$



这当然与 $1 - P ( X lt.eq 6 )$ 相同。概率 $P ( X lt.eq 6 )$ 就是所谓的在 6 处的#strong[累积分布];函数，R 提供了计算它的函数 #raw("ppois");，我们可以用以下两种方式之一来使用它：#footnote[除了省去从 1 中做减法的便利之外，当概率很小时，第二种计算方式通常也更精确。这与浮点运算的局限性有关。];


```r
1 - ppois(6, 0.5)
```


```
[1] 1.00238e-06
```


```r
ppois(6, 0.5, lower.tail = FALSE)
```


```
[1] 1.00238e-06
```


#callout("tip", [任务])[
请查阅 #raw("ppois"); 的帮助手册，了解 #raw("lower.tail"); 参数的含义。

]


我们用 $epsilon.alt$ 来表示这个数，即希腊字母 epsilon#footnote[数学家们常把很小的数（以及小孩子）称为 $epsilon.alt$。];。我们已经证明，在假设不存在表位反应的情况下，观察到像 $7$ 这样大的计数的概率为：


$
epsilon.alt = P ( X gt.eq 7 ) = 1 - P ( X lt.eq 6 ) tilde.eq 10^(- 6) .
$



==== 泊松分布的极值分析


停一下！上面的计算在这种情况下是#emph[不];正确的。


#callout("warning", [问题 1.6])[
如果我们想计算在没有表位的情况下观察到这些数据的概率，你能发现我们推理中的漏洞吗？

]


#callout("note", [解答])[
我们查看了全部 100 个位置，找出其中的最大值，发现它是 7。由于这一选择过程，出现像 7 这样大的值的可能性，要比我们只看一个位置时更高。

]


因此，我们不该问看到像 7 这样大的 Poisson(0.5) 值的概率是多少，而应该问自己：100 次 Poisson(0.5) 试验的最大值达到 7 的概率是多少？这里我们要用到#strong[极值];分析#footnote[也就是说，我们关注的是随机分布中非常大或非常小的值的行为，例如最大值或最小值。];。我们将数据值 $x_1 \, x_2 \, . . . \, x_100$ 排序并重新记作 $x_(( 1 )) \, x_(( 2 )) \, x_(( 3 )) \, . . . \, x_(( 100 ))$，使得 $x_(( 1 ))$ 表示这 100 个位置上计数中的最小值，$x_(( 100 ))$ 表示最大值。$x_(( 1 )) \, . . . x_(( 100 ))$ 合在一起称为这 100 个值样本的#strong[秩统计量];。


最大值达到 7 这么大，是“所有 100 个计数都小于等于 6”这一事件的#strong[互补事件];。两个互补事件的概率之和为 1。由于各位置被假定相互独立，我们现在就可以进行计算了#footnote[带 $product$ 的记号只是把一系列项的乘积简明地写出来的一种方式，类似于求和中的 $sum$。];：


$
P ( x_(( 100 )) gt.eq 7 ) & =  1 - P ( x_(( 100 )) lt.eq 6 )\

 & =  1 - P ( x_(( 1 )) lt.eq 6 ) times P ( x_(( 2 )) lt.eq 6 ) times dots.h.c times P ( x_(( 100 )) lt.eq 6 )\

 & =  1 - P ( x_1 lt.eq 6 ) times P ( x_2 lt.eq 6 ) times dots.h.c times P ( x_100 lt.eq 6 )\

 & =  1 - product_(i = 1)^100 P ( x_i lt.eq 6 ) .
$



因为我们假设这 100 个事件相互独立，所以可以使用上面得到的结果：


$
product_(i = 1)^100 P ( x_i lt.eq 6 ) = (P ( x_i lt.eq 6 ))^100 = (1 - epsilon.alt)^100 .
$



==== 实际计算数值


我们可以直接让 R 来计算这个数的值，即 $(1 - epsilon.alt)^100$。对于有兴趣了解如何通过近似来简化这类计算的读者，我们在此给出一些细节。初读时可以跳过这部分。


回顾上文，$epsilon.alt tilde.eq 10^(- 6)$ 远小于 1。为了近似计算 $(1 - epsilon.alt)^100$ 的值，我们可以利用二项式定理，并舍弃 $epsilon.alt$ 的所有“高阶”项，即所有满足 $epsilon.alt^2 \, epsilon.alt^3 \, . . .$ 的项，因为与剩下的（“主导”）项相比，它们小到可以忽略不计。


$
( 1 - epsilon.alt )^n = sum_(k = 0)^n binom(n, k) thin 1^(n - k) thin ( - epsilon.alt )^k = 1 - n epsilon.alt + binom(n, 2) epsilon.alt^2 - binom(n, 3) epsilon.alt^3 + . . . tilde.eq 1 - n epsilon.alt tilde.eq 1 - 10^(- 4)
$



另一条等价的途径是使用近似 $e^(- epsilon.alt) tilde.eq 1 - epsilon.alt$，它等同于 $log ( 1 - epsilon.alt ) tilde.eq - epsilon.alt$。因此


$
( 1 - epsilon.alt )^100 = e^(log (( 1 - epsilon.alt )^100)) = e^(100 log ( 1 - epsilon.alt )) tilde.eq e^(- 100 epsilon.alt) tilde.eq e^(- 10^(- 4)) tilde.eq 1 - 10^(- 4) .
$



于是，如果没有表位，在 100 个位置上看到命中数达到 7 或更大的正确概率，大约是我们之前错误计算出的概率的 100 倍。


计算得到的两个概率 $10^(- 6)$ 和 $10^(- 4)$ 都小于常用的显著性阈值（比如 $0.05 \, 0.01$ 或 $0.001$）。因此，拒绝“无表位”这一原假设的决策是相同的。然而，如果必须在法庭上像某些法医案件那样为 p 值辩护到 8 位有效数字：#footnote[这种情况发生在对 OJ Simpson 案的法医证据审查中。]; 那就是另一回事了。应当报告的是考虑了检验多重性的校正后 p 值，我们将在第 6 章回到这个重要问题。


==== 通过模拟计算概率


在我们刚才看到的例子中，理论概率的计算相当简单，我们可以通过显式计算得出结果。在实践中，情况往往更为复杂，此时更好的做法是使用#strong[蒙特卡洛];方法来计算概率：即基于我们的生成模型进行计算机模拟，从而求出我们感兴趣的事件的概率。下面，我们生成 100,000 个实例，每个实例都是从 100 个泊松分布的数中取最大值。


```r
maxes = replicate(100000, {
  max(rpois(100, 0.5))
})
table(maxes)
```


```
maxes
    1     2     3     4     5     6     7     9 
    7 23028 60840 14364  1604   141    15     1 
```


在 100,000 次试验中，有 16 次最大值达到 7 或更大。由此得到 $P ( X_(upright("max")) gt.eq 7 )$ 的如下近似#footnote[在 R 中，表达式 #raw("maxes >= 7"); 会求值为一个与 #raw("maxes"); 长度相同的逻辑向量，但其取值为 #raw("TRUE"); 和 #raw("FALSE");。如果对它应用函数 #raw("mean");，该向量就会被转换为 0 和 1，计算结果就是 1 所占的比例，也就是 #raw("TRUE"); 所占的比例。];：


```r
mean( maxes >= 7 )
```


```
[1] 0.00016
```


这与我们的理论计算大致相符。我们已经看到了蒙特卡洛模拟的一个潜在局限：模拟结果的“粒度”由模拟次数（100000）的倒数决定，因此约为 $10^(-5)$。任何估计出的概率都不可能比这个粒度更精确，而实际上我们估计的精度会是它的几倍。我们到目前为止所做的一切之所以可行，是因为我们知道每个位置的假阳性率，知道检测的患者数量和蛋白质的长度，假设我们从模型中独立同分布地抽样，并且不存在未知参数。这是#strong[概率建模或生成建模];的一个例子：所有参数都是已知的，数学理论使我们能够以#strong[自上而下];的方式通过#strong[演绎];来求解。


#aside-note[我们假设噪声服从泊松分布，假装自己知道所有参数，从而能够通过数学演绎得出结论。]


如果我们处于更现实的情形——知道患者数量和蛋白质长度，但不知道数据的分布——那么就必须使用#strong[统计建模];。这一方法将在第 2 章中展开。我们会看到，如果手头只有数据，我们首先需要#strong[拟合];一个合理的分布来描述它。不过，在着手解决这个更难的问题之前，让我们先把对离散分布的认识扩展到二元（成功或失败）结果之外的情形。


== 1.4　多项分布：以 DNA 为例


==== 多于两种结果。


当对四种可能的结果建模时，例如图 1.9 中的盒子，或者研究四种核苷酸 \[A,C,G\] 和 \[T\] 的计数时，我们需要扩展\[二项分布\]模型。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/BallsinBoxes4.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.9　这些盒子代表一个离散#strong[分类];变量的四种结果或水平。右边的盒子代表可能性更大的结果。]]
]


回顾一下，在使用二项分布时，我们可以为两种结果赋予不相等的概率：给结果 1 赋予概率 $p = P ( 1 ) = p_1$，给结果 0 赋予概率 $1 - p = p ( 0 ) = p_0$。当可能的结果多于两种时，比如 \[A,C,G\] 和 \[T\]，我们可以想象把球扔进大小不同（对应不同概率）的盒子里，并把这些概率记为 $p_A \, p_C \, p_G \, p_T$。与二项分布的情形一样，所有可能结果的概率之和为 1，即 $p_A + p_C + p_G + p_T = 1$。


#callout("tip", [任务])[
试用通过函数 #raw("runif"); 生成 $0$ 到 $1$ 之间所有可能数字的随机数生成器。用它生成一个具有 4 个水平（A、C、G、T）的随机变量，其中 $p_(upright("A")) = 1 / 8 \, p_(upright("C")) = 3 / 8 \, p_(upright("G")) = 3 / 8 \, p_(upright("T")) = 1 / 8$。

]


#strong[数学表述。];多项分布是对计数进行汇总时最重要的模型，R 使用一个通用公式来计算 $n$ 次抽取落入概率为 $p_1 \, . . . \, p_m$ 的 $m$ 个盒子时，得到#strong[多项分布];计数向量 $( x_1 \, . . . \, x_m )$ 的概率：#linebreak(); 


#aside-note[第一项读作：在盒子 1 的概率为 $p_1$、盒子 2 的概率为 $p_2$、……、盒子 $m$ 的概率为 $p_m$ 的条件下，观察到盒子 1 中计数为 $x_1$、盒子 2 中为 $x_2$、……、盒子 m 中为 $x_m$ 的联合概率。]


$
P ( x_1 \, x_2 \, . . . \, x_m ) & = frac(n !, product_(i = 1)^m x_i !) product_(i = 1)^m p_i^(x_i)\

 & = binom(n, x_1 \, x_2 \, . . . \, x_m) #h(0em) p_1^(x_1) thin p_2^(x_2) dots.h.c p_m^(x_m) .
$



#aside-note[方括号中的项称为多项系数，它是 $binom(n, x_1 \, x_2 \, . . . \, x_m) = frac(n !, x_1 ! x_2 ! dots.h.c x_m !) .$ 的缩写。因此这是二项系数的推广——当 $m = 2$ 时，它就等于二项系数。]


#callout("warning", [问题 1.7])[
假设我们有四个等概率的盒子。利用该公式，观察到第一个盒子中出现 4 次、第二个盒子中出现 2 次、另外两个盒子中出现 0 次的概率是多少？

]


#callout("note", [解答])[
$
P ( 4 \, 2 \, 0 \, 0 ) = frac(6 times 5 times 4 times 3 times 2, 4 times 3 times 2 times 2) 1 / 4^6 = 15 / 4^6 tilde.eq 0.0037 .
$



```r
dmultinom(c(4, 2, 0, 0), prob = rep(1/4, 4))
```


```
[1] 0.003662109
```

]


我们经常通过模拟实验来检验所看到的数据是否与最简单的四盒子模型（每个盒子的概率均为 1/4）相一致。从某种意义上说，它是一个“稻草人”模型（即没有任何有趣现象发生）。我们将在第 2 章看到更多这样的例子。这里我们用几条 R 命令来生成这样的计数向量。首先假设我们有 8 个字符，来自四种不同的、等概率的类型：


```r
pvec = rep(1/4, 4)
t(rmultinom(1, prob = pvec, size = 8))
```


```
     [,1] [,2] [,3] [,4]
[1,]    1    3    1    3
```


#callout("warning", [问题 1.8])[
不使用 #raw("t()"); 函数尝试这段代码；#raw("t"); 代表什么？

]


#callout("warning", [问题 1.9])[
你如何解释 #raw("rmultinom(n = 8, prob = pvec, size = 1)"); 与 #raw("rmultinom(n = 1, prob = pvec, size = 8)"); 之间的区别？提示：回想一下我们在 1.3.1 节和 1.3.2 节中所做的工作。

]


=== 1.4.1　为功效而模拟


让我们来看一个将蒙特卡洛方法用于#strong[多项分布];的例子，它与科学家在规划实验时经常需要解决的一个问题相关：我需要多大的样本量？


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/SampleSize.svg", width: 45%))
]


#aside-note[如果你问统计学家关于样本量的问题，他们总会告诉你需要更多数据。样本量越大，结果越灵敏。然而实验工作成本高昂，因此需要权衡一个棘手的成本效益问题。这个问题非常重要，我们在本书末尾专门用一整章来讨论它（第 13 章）。]


#strong[功效];（power）一词在统计学中有特殊含义。它是指当某种效应#emph[确实];存在时检测到它的概率，也称为#strong[真阳性率];。


按照惯例，实验者在规划实验时通常以 80%（或更高）的检验效能为目标。这意味着，如果同一实验重复多次，大约有 20% 的次数即使本应得到显著结果，却未能得到。


我们把 $H_0$ 称为原假设，即我们所收集的 DNA 数据来自一个“公平”的过程，其中 4 种核苷酸出现的可能性相等 $( p_A \, p_C \, p_G \, p_T ) = ( 0.25 \, 0.25 \, 0.25 \, 0.25 )$。这里的“原”只是指：作为基线，其中没有任何有趣的事情发生。它是我们试图推翻（用统计学家的行话说就是“拒绝”）的稻草人，因此原假设应当设定为：对它的偏离才是有趣的#footnote[如果你懂一点生物学，就会知道生物体的 DNA 很少符合这个原假设——所以推翻它可能并没有多大意思。我们在这里仍采用这个原假设，是因为它便于演示计算过程，但它也提醒我们：选择一个好的原假设（一个其被拒绝才有意义的原假设）需要科学上的判断。];。


正如你运行 R 命令所看到的，对于 8 个字符、4 种等可能的结果（用大小相同的方框表示），我们并不总是能在每个方框里恰好得到 2 个。仅凭 8 个字符，我们无法判断这些核苷酸是否来自一个公平的过程。


让我们来确定一下：通过观察长度为 $n = 20$ 的序列，我们能否检测出核苷酸的原始分布是公平的，还是来自某种其他（“备择”）过程。


我们使用 #raw("rmultinom"); 函数从原假设出发生成 1000 次模拟。为节省篇幅，我们只显示前 11 列。


```r
obsunder0 = rmultinom(1000, prob = pvec, size = 20)
dim(obsunder0)
```


```
[1]    4 1000
```


```r
obsunder0[, 1:11]
```


```
     [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11]
[1,]    6    5    6    8    4    6    2    7    5     4     4
[2,]    6    6    3    7    3    3    8    4    3     3     5
[3,]    3    3    6    2    8    3    5    7    4     7     6
[4,]    5    6    5    3    5    8    5    2    8     6     5
```


矩阵 #raw("obsunder0"); 中的每一列都是一个模拟实例。可以看到，各方框中的数字变化很大：有的高达 8，而期望值是 5=20/4。


==== 构造检验


记住：我们知道这些数值来自一个公平的过程。显然，仅仅知道该过程的期望值是不够的。我们还需要一个变异性的度量，使我们能够描述多大的变异性是预期的、多大的变异性算过头了。我们采用下面这个统计量作为度量，它的计算方式是：观测值与期望值之差的平方，再相对于期望值进行归一，然后求和。于是，对每个实例，


#aside-note[这个度量对每个平方残差都按其期望值进行了加权。]


#align(center)[#grid(columns: (1fr, auto), align: horizon, column-gutter: 6pt, $
mono("stat") = frac((E_A - x_A)^2, E_A) + frac((E_C - x_C)^2, E_C) + frac((E_G - x_G)^2, E_G) + frac((E_T - x_T)^2, E_T) = sum_i frac((E_i - x_i)^2, E_i)
$, text(size: 9pt)[(1.1)])]



生成数据的前三列与我们期望的相差多少？我们得到：


```r
expected0 = pvec * 20
sum((obsunder0[, 1] - expected0)^2 / expected0)
```


```
[1] 1.2
```


```r
sum((obsunder0[, 2] - expected0)^2 / expected0)
```


```
[1] 1.2
```


```r
sum((obsunder0[, 3] - expected0)^2 / expected0)
```


```
[1] 1.2
```


这个度量的取值会有所不同——你可以多看几列（不止 3 列），我们稍后会介绍如何研究全部 1000 列。为了避免重复输入，我们把 #raw("stat"); 的公式（式 1.1）封装成一个函数：


```r
stat = function(obsvd, exptd = 20 * pvec) {
  sum((obsvd - exptd)^2 / exptd)
}
stat(obsunder0[, 1])
```


```
[1] 1.2
```


为了更全面地了解这种变异，我们对全部 1000 个实例计算该度量，并把结果存入一个名为 #raw("S0"); 的向量：它包含在 $H_0$ 下生成的值。我们可以把图 1.10 所示的 #raw("S0"); 值的直方图视为对#strong[原假设分布];的一个估计。


```r
S0 = apply(obsunder0, 2, stat)
summary(S0)
```


```
   Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
  0.000   1.200   2.800   3.126   4.400  17.600 
```


```r
hist(S0, breaks = 25, col = "lavender", main = "")
```


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/fig-histS0-1.svg", width: 52%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.10　在原假设（公平）分布下，统计量 #raw("stat"); 的模拟值 #raw("S0"); 的直方图给出了该统计量 #raw("stat"); 的#strong[抽样分布];的一个近似。]]
]


summary 函数告诉我们，#raw("S0"); 取值范围很广。利用模拟数据，我们可以近似求出例如 95% 分位数（即把较小的 95% 的值与最大的 5% 的值分开的那个值）。


```r
q95 = quantile(S0, probs = 0.95)
q95
```


```
95% 
7.6 
```


可以看到，#raw("S0"); 的值中有 5% 大于 7.6。我们将把它作为检验数据的临界值：如果加权平方和 #raw("stat"); 大于 7.6，就拒绝“数据来自核苷酸等概率的公平过程”这一假设。


==== 确定检验的效能


我们必须计算：基于加权平方差的检验，能够发现数据实际上并不来自原假设的概率。我们通过模拟来计算拒绝的概率。我们从由 #raw("pvecA"); 参数化的备择过程中生成 1000 个模拟实例。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/roulette.png", width: 45%))
]


```r
pvecA = c(3/8, 1/4, 1/4, 1/8)
observed = rmultinom(1000, prob = pvecA, size = 20)
dim(observed)
```


```
[1]    4 1000
```


```r
observed[, 1:7]
```


```
     [,1] [,2] [,3] [,4] [,5] [,6] [,7]
[1,]   10    4    8    8    4    7    7
[2,]    3   10    5    6    6    7    2
[3,]    5    3    5    6    4    2    6
[4,]    2    3    2    0    6    4    5
```


```r
apply(observed, 1, mean)
```


```
[1] 7.469 4.974 5.085 2.472
```


```r
expectedA = pvecA * 20
expectedA
```


```
[1] 7.5 5.0 5.0 2.5
```


与从原假设出发的模拟一样，观测值的变化相当大。问题是：在 1000 个实例中，我们的检验有多少次能检测出数据偏离原假设？


该检验没有拒绝第一个观测值 (10, 3, 5, 2)，因为统计量的值位于第 95 百分位数之内。


```r
stat(observed[, 1])
```


```
[1] 7.6
```


```r
S1 = apply(observed, 2, stat)
q95
```


```
95% 
7.6 
```


```r
sum(S1 > q95)
```


```
[1] 199
```


```r
power = mean(S1 > q95)
power
```


```
[1] 0.199
```


在 1000 次模拟中，该检验判定有 199 个来自备择分布。因此我们算出概率 $P ( upright("拒绝 ") H_0 #h(0em) \| #h(0em) H_A )$ 为 0.199。


当序列长度为 $n = 20$ 时，我们检测公平生成过程与#strong[备择];假设之间差异的#emph[效能];约为 20%。


#callout("tip", [任务])[
如前所述，实际中可接受的效能值应为 $0.8$ 或更高。请重复上述模拟实验，并提出一个新的序列长度 $n$，以保证效能达到可接受的水平。

]


==== 经典数据的经典统计方法


其实我们并不需要用蒙特卡洛模拟数据来计算第 95 百分位数；已有足够成熟的理论可以帮助我们完成这些计算。


我们的统计量 #raw("stat"); 实际上服从一个著名的分布，即卡方分布（自由度为 3），记作 $chi_3^2$。


#block(width: 100%, breakable: false, above: 1.0em, below: 1.0em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, image("../figures/ch01/ProbaDiagram.svg", width: 72%))
  #v(0.45em)
  #align(center)[#set par(first-line-indent: 0pt, justify: false, leading: 0.72em); #text(size: 9pt, fill: luma(55))[图 1.11　我们已经研究了概率模型如何具有一个分布，我们称之为 $F$。$F$ 通常依赖于参数，按照惯例，参数用希腊字母表示，例如 $theta$。观测数据通过棕色箭头生成，用拉丁字母表示，例如 $x$。概率计算中的竖线表示“假定”或“以……为条件”。]]
]


我们将在第 2 章中看到如何使用 Q-Q 图来比较分布（见图 2.8）。其实我们本可以用更标准的检验来代替手工编写的模拟。然而，我们在这里学到的方法可以推广到卡方分布不适用的许多情形。例如，当某些格子具有极低的概率、其计数大多为零时。


== 1.5　本章小结


我们利用数学公式和 R 计算了各种离散#emph[事件];的概率，使用了以下几种基本分布：


#strong[#emph[伯努利分布];];是我们最基本的构件——它用于表示单次二元试验，例如抛一次硬币。我们可以把结果编码为 0 和 1。我们把 $p$ 称为成功（即结果为 1）的概率。


#strong[#emph[二项分布];];用于 $n$ 次二元试验中 1 出现的次数，我们可以用 R 函数 #raw("dbinom"); 计算观察到 $k$ 次成功的概率。我们还看到了如何用函数 #raw("rbinom"); 模拟包含 $n$ 次试验的二项实验。


#strong[#emph[泊松分布];];最适用于 $p$ 很小（即 1 很罕见）的情形。它只有一个参数 $lambda$，并且当 $p$ 很小时，$lambda = n p$ 的泊松分布近似等同于 $( n \, p )$ 的二项分布。我们用泊松分布来建模沿序列检测表位的实验中随机出现的假阳性数量，前提是每个位置的假阳性率 $p$ 很小。我们看到，这样的参数化模型使我们能够计算极端事件的概率，只要我们知道所有参数。


#strong[#emph[多项分布];];用于具有两种以上可能结果或#strong[水平];的离散事件。功效的例子向我们展示了如何使用蒙特卡洛模拟来确定：如果我们想检验等概率的多项模型是否与数据相符，需要收集多少数据。我们利用概率分布和概率模型，通过对生成模型做出假设，来评价关于数据如何产生的假设。我们把在给定某个假设的条件下看到数据的概率称为 #strong[p 值];。这并不等于该假设为真的概率！


== 1.6　延伸阅读


- #raw("Freedman et al. ( 1997 )"); 所著的入门书，通过我们这里提到的盒子模型，对概率论做了最好的介绍。
- #raw("Durbin et al. ( 1998 )"); 所著的书涵盖了许多有用的概率分布，并在附录中对概率论的理论背景及其在生物学序列中的应用给出了更完整的阐述。
- 蒙特卡洛方法在现代统计学中被广泛使用。#raw("Robert and Casella ( 2009 )"); 借助 R 对这些方法作了入门介绍。
- 第 6 章将讨论假设检验这一主题。我们还推荐 #raw("Rice ( 2006 )");，其中包含更深入的内容，对于数据分析中常用的那些较高级的概率分布（如 Beta 分布、伽马分布、指数分布）很有帮助。


== 1.7　习题


#callout("important", [习题 1.1])[
R 可以为所有已知的分布生成随机数。我们现在已经知道如何使用针对每种分布类型定制的专用 R 函数来生成随机离散数据。我们使用以 #raw("r"); 开头的函数，如 #raw("rXXXX");，其中 #raw("XXXX"); 可以是 #raw("pois");、#raw("binom");、#raw("multinom");。如果需要在某个模型下对概率进行理论计算，我们使用 #raw("dXXXX"); 这类函数，例如 #raw("dbinom"); 用于计算离散二项分布中事件的概率，#raw("dnorm"); 用于计算连续正态分布的概率密度函数。在计算诸如 $P ( X > a )$ 这样的尾概率时，使用累积分布函数会很方便，这类函数以 #raw("pXXXX"); 开头。请找出另外两种可以替换上述 #raw("XXXX"); 的离散分布。

]


#callout("important", [习题 1.2])[
本章我们集中讨论了#emph[离散];随机变量，其概率集中在可数的取值集合上。对于参数为 #raw("dbinom"); 的二项分布 $B ( 10 \, 0.3 )$，你会如何计算取值为 $X = 2$ 处的#emph[概率质量];？请使用 #raw("dbinom"); 计算取值为 2 处的#emph[累积];分布，即对应于 $P ( X lt.eq 2 )$，并用另一个 R 函数核对你的答案。

]


#callout("note", [解答])[
```r
dbinom(2, size = 10, prob = 0.3)
```


```
[1] 0.2334744
```


```r
pbinom(2, size = 10, prob = 0.3)
```


```
[1] 0.3827828
```


```r
sum(dbinom(0:2, size = 10, prob = 0.3)) 
```


```
[1] 0.3827828
```

]


#callout("important", [习题 1.3])[
每当我们发现自己不断需要重复某一系列命令时，就应该把它们封装成一个函数。函数体包含我们想要反复执行的指令，而函数参数则接收那些我们可能想要改变的内容。请编写一个函数，计算在对 #raw("n"); 个速率为 #raw("lambda"); 的泊松变量进行考察时，最大值不小于 #raw("m"); 的概率。

]


#callout("note", [解答])[
```r
poismax = function(lambda, n, m) {
  epsilon = 1 - ppois(m - 1, lambda)
  1 - exp( -n * epsilon)
}
poismax(lambda = 0.5, n = 100, m = 7)
```


```
[1] 0.0001002329
```


```r
poismax(lambda = mean(e100), n = 100, m = 7)
```


```
[1] 0.0001870183
```

]


#callout("important", [习题 1.4])[
请重写该函数，为其参数设置默认值（即在调用函数时若未指定参数，则使用的取值）。

]


#callout("note", [解答])[
```r
poismax = function(lambda, n = 100, m = 7) {
  1 - exp( -n * (1 - ppois(m - 1, lambda)))
}
poismax(0.5)
```


```
[1] 0.0001002329
```


```r
poismax(0.5, m = 9)
```


```
[1] 3.43549e-07
```

]


#callout("important", [练习 1.5])[
在表位的例子中，用模拟的方法求出 100 次试验中最大值为 9 或更大的概率。如果想证明“该概率小于 0.000001”，需要多少次模拟？

]


#callout("important", [练习 1.6])[
在 R 中使用 #raw("?Distributions"); 获取可用分布的列表#footnote[这些只是 R 基础安装自带的分布。更多的分布在其他扩展包中，参见 #link("https://cran.r-project.org/web/views/Distributions.html")[CRAN 任务视图：概率分布（Probability Distributions）];。];。用名为 #raw("dXXXX"); 的函数为各种分布绘制概率质量函数或概率密度函数的图，并列出五个非离散的分布。

]


#callout("important", [练习 1.7])[
生成 100 个 Poisson(3) 随机变量的实例。均值是多少？用 R 函数 #raw("var"); 计算得到的方差是多少？

]


#callout("important", [练习 1.8])[
#emph[C. elegans];（秀丽隐杆线虫）基因组的核苷酸频率：#emph[C. elegans]; 的线粒体序列是否符合四种核苷酸等概率出现的模型？


+ 利用 Bioconductor 的 #strong[#link("https://bioconductor.org/packages/Biostrings/")[Biostrings];]; 包中的专用函数，探索 M 染色体的核苷酸频率。
+ 用模拟的方法检验 #emph[C. elegans]; 的数据是否符合均匀模型（所有核苷酸频率相同）。提示：这是我们第一次使用 Bioconductor 的机会。由于 Bioconductor 的包管理比 CRAN 更严格，我们需要使用一个特殊的 #raw("install"); 函数（来自 #strong[#link("https://cran.r-project.org/web/packages/BiocManager/")[BiocManager];]; 包）来安装 Bioconductor 的包。


```r
if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")
BiocManager::install(c("Biostrings", "BSgenome.Celegans.UCSC.ce2"))
```


之后，我们就可以像加载其他 R 包一样加载基因组序列包了。

]


#callout("note", [解答])[
```r
library("BSgenome.Celegans.UCSC.ce2")
Celegans
```


```
| BSgenome object for Worm
| - organism: Caenorhabditis elegans
| - provider: UCSC
| - genome: ce2
| - release date: Mar. 2004
| - 7 sequence(s):
|     chrI   chrII  chrIII chrIV  chrV   chrX   chrM                       
| 
| Tips: call 'seqnames()' on the object to get all the sequence names, call
| 'seqinfo()' to get the full sequence info, use the '$' or '[[' operator to
| access a given sequence, see '?BSgenome' for more information.
```


```r
seqnames(Celegans)
```


```
[1] "chrI"   "chrII"  "chrIII" "chrIV"  "chrV"   "chrX"   "chrM"  
```


```r
Celegans$chrM
```


```
13794-letter DNAString object
seq: CAGTAAATAGTTTAATAAAAATATAGCATTTGGGTT...TATTTATAGATATATACTTTGTATATATCTATATTA
```


```r
class(Celegans$chrM)
```


```
[1] "DNAString"
attr(,"package")
[1] "Biostrings"
```


```r
length(Celegans$chrM)
```


```
[1] 13794
```


```r
library("Biostrings")
lfM = letterFrequency(Celegans$chrM, letters=c("A", "C", "G", "T"))
lfM
```


```
   A    C    G    T 
4335 1225 2055 6179 
```


```r
sum(lfM)
```


```
[1] 13794
```


```r
lfM / sum(lfM)
```


```
         A          C          G          T 
0.31426707 0.08880673 0.14897782 0.44794838 
```


创建一条与 #emph[C. elegans];（秀丽隐杆线虫）M 染色体等长的随机序列（每个字母等概率出现）：


```r
t(rmultinom(1, length(Celegans$chrM), p = rep(1/4, 4)))
```


```
     [,1] [,2] [,3] [,4]
[1,] 3409 3486 3476 3423
```


期望频率就是


```r
length(Celegans$chrM) / 4
```


```
[1] 3448.5
```


我们要计算一个统计量，用来衡量两个多项分布输出之间的接近程度。取观测计数（#raw("o");）与期望计数（#raw("e");）之差的平方的平均值，并用 #raw("e"); 进行缩放。我们将这个函数命名为 #raw("oestat");。


```r
oestat = function(o, e) {
  sum((o-e)^2 / e)
}
oe = oestat(o = lfM, e = length(Celegans$chrM) / 4)
oe
```


```
[1] 4386.634
```


这个值是否大于随机性所能解释的范围？我们在上文已经看到过原假设模型下预期出现的一组典型计数，但我们需要一整套数值（即一个分布）。我们使用 replicate 函数来计算这些数值，它可以将某个函数求值多次。运行如下代码：


```r
B = 10000
n = length(Celegans$chrM)
expected = rep(n / 4, 4)
oenull = replicate(B,
  oestat(e = expected, o = rmultinom(1, n, prob = rep(1 / 4, 4))))
```

]


#block(above: 1.2em, below: 0.8em)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#text(size: 9pt, weight: "bold", fill: accent)[参考文献]
#v(0.3em)
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Durbin, Richard, Sean Eddy, Anders Krogh, and Graeme Mitchison. 1998. Biological Sequence Analysis. Cambridge University Press. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Freedman, David, Robert Pisani, and Roger Purves. 1997. Statistics. WW Norton. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Rice, John. 2006. Mathematical Statistics and Data Analysis. Cengage Learning. ]]
#par(hanging-indent: 1.8em)[#text(size: 8.2pt, fill: luma(70))[ Robert, Christian, and George Casella. 2009. Introducing Monte Carlo Methods with R. Springer Science & Business Media. ]]
]

