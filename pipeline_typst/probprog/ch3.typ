#import "template.typ": *

= 第 3 章 基于图的推断

== 3.1 编译为图模型
用 FOPPL
编写的程序指定了定义在有限多个随机变量上的概率模型。在本节中，我们将通过展示如何把这些程序转换为有限图模型来阐明这一点。在后续各节中，我们将说明如何利用这种转换，使图模型的推断算法能够适用于概率程序。

我们使用以下三元关系 $arrow.b.double$
来定义转换，它类似于编程语言领域中的所谓大步求值关系。
$ rho \, phi.alt \, e arrow.b.double G \, E $<eqn:bigstep>
在该关系中，$rho$ 是从过程名称到其定义的映射，$phi.alt$
是描述控制流上下文的逻辑谓词（稍后将更详细地讨论），而 $e$
是我们打算编译的表达式。该表达式被转换为图模型 $G$，以及第~2.4
节所述确定性子语言中的一个表达式 $E$。表达式 $E$
是确定性的，因为它既不涉及 sample，也不涉及 observe。它根据 $G$
中的随机变量描述原表达式 $e$ 的返回值。$G$
中的顶点表示随机变量，弧表示它们之间的依赖关系。对于 $G$
中的每个随机变量，我们将在图中定义一个概率密度或概率质量。对于观测到的随机变量，我们还会定义观测值，以及一个逻辑谓词；该谓词在以隐变量取值为条件时，指示
observe 表达式是否位于控制流路径上。

==== 3.1.0.1 图模型的定义
我们将图模型 $G$ 定义为一个四元组
$\( V \, A \, cal(P) \, cal(Y) \)$，其中包含：（i）表示随机变量的顶点集合
$V$；（ii）表示随机变量之间条件依赖关系的弧集合
$A subset.eq V times V$（即有向边）；（iii）从顶点到确定性表达式的映射
$cal(P)$，这些表达式为每个随机变量指定概率密度函数或质量函数；（iv）部分映射
$cal(Y)$，其中为每个观测到的随机变量包含一个表示观测值的确定性表达式
$E$。

在给出一组可将任意 FOPPL
程序编译为图模型的转换规则之前，我们先用一个简单示例说明预期的转换方式：

#progblock([3.1], [一个简单的 FOPPL 程序示例。])[
```clojure
  (let [z (sample (bernoulli 0.5))
        mu (if (= z 0) -1.0 1.0)
        d (normal mu 1.0)
        y 0.5]
    (observe d y)
    z)
```
]

#figblock([3.1], [与程序~3.1 对应的图模型。])[
#align(center)[
  #import "@preview/cetz:0.5.3": canvas, draw
  #canvas({
    import draw: *
    // 隐变量节点 z（白底圆圈）
    let z = (0, 1.15)
    let y = (0, 0)
    circle(z, radius: 0.26, fill: white, stroke: 0.8pt)
    content(z, $z$)
    // 观测变量节点 y（灰底圆圈）
    circle(y, radius: 0.26, fill: luma(210), stroke: 0.8pt)
    content(y, $y$)
    // 有向边 z -> y（从圆周到圆周，避免箭头被节点遮挡）
    line((0, 1.15 - 0.26), (0, 0.26), mark: (end: "stealth", scale: 0.65), stroke: 0.7pt)
    // 右侧概率密度标注
    content((0.42, 1.15), anchor: "west", $\(p_(italic("bern")) (z, 0.5)\)$)
    content((0.42, 0), anchor: "west", $\(p_(italic("norm")) (y, "if" (z = 0, -1.0, 1.0), 1.0)\)$)
  })
]
]

该程序描述了一个只有单个观测的双分量高斯混合模型。程序首先从伯努利分布中采样
$z$，再根据采样结果将似然参数 $mu$ 设为 $- 1.0$ 或 $1.0$，然后从均值为
$mu$ 的正态分布中观测到值 $y = 0.5$。该程序定义了联合分布
$p \( y = 0.5 \, z \)$。因此，推断问题是刻画后验分布
$p \( z thin \| thin y \)$。图~3.1 展示了与程序~3.1
对应的图模型和纯确定性的链接函数。

在求值关系 $rho \, phi.alt \, e arrow.b.double G \, thin E$
中，程序的源代码表示为单个表达式 $e$。变量 $rho$
是一个空映射，因为其中没有过程定义。在顶层，控制流谓词 $phi.alt$ 为
$#raw("true")$。该程序转换得到的图模型
$G = \( V \, A \, cal(P) \, cal(Y) \)$ 和结果表达式 $E$ 为
$ V = { & z \, y } \, #h(0em)\
A = { & \( z \, y \) } \,\
cal(P) = thin \[ & z mapsto #raw("(") p_(sans(b e r n)) med z med #raw("0.5)") \, #h(0em)\
 & y mapsto #raw("(") p_(sans(n o r m)) med y med #raw("(if (=") med z med #raw("0) -1.0 1.0) 1.0)") \] \, #h(0em)\
cal(Y) = thin \[ & y mapsto 0.5 \]\
E = thin med & z $ 网络 $G$ 的顶点集 $V$ 包含两个变量，而弧集 $A$
包含一个二元组
$\( z \, y \)$，用于标记这两个变量之间的条件依赖关系。在映射 $P$ 中，$z$
的概率质量被定义为目标语言表达式
$#raw("(") p_(sans(b e r n)) med z med #raw("0.5)")$。这里的
$p_(sans(b e r n))$
指目标语言中的一个函数，它实现了伯努利分布的概率质量函数。类似地，$y$
的密度使用 $p_(sans(n o r m))$
定义，该函数实现了正态分布的概率密度函数。注意，程序变量 #raw("mu")
对应的表达式已被替换到 $y$ 的密度中。最后，映射 包含一个条目，用于保存
$y$ 的观测值。

==== 3.1.0.2 为变量节点分配符号
在上述示例中，我们使用符号 $z$ 指代与表达式 #raw("(sample (bernoulli 0.5))")
关联的随机变量，并使用符号 $y$ 指代表达式为 #raw("(observe d y)")
的观测变量。一般而言，程序中每个被求值的 sample 表达式和 observe
表达式都会在网络中对应一个节点。在上述示例中，恰好还存在一个程序变量
#raw("z")，用于保存节点 $z$ 的 sample 表达式的值，以及一个程序变量
#raw("y")，用于保存节点 $y$ 的观测值；但这当然并非总是如此。

包含过程的程序中尤其常见的一种情况是，过程体内的同一个 sample 表达式和
observe 表达式可能会被求值多次。例如，假设我们将程序修改如下：

#plaincode[
```clojure
(defn norm-gamma
  [m l a b]
  (let [tau (sample (gamma a b))
        sigma (/ 1.0 (sqrt tau))
        mu (sample (normal m (/ sigma (sqrt l)))]
    (normal mu sigma))))

(let [z (sample (bernoulli 0.5))
      d0 (norm-gamma -1.0 0.1 1.0 1.0)
      d1 (norm-gamma 1.0 0.1 1.0 1.0)]
  (observe (if (= z 0) d0 d1) 0.5)
  z)
```
]

在这个版本的程序中，我们定义了两个分布 #raw("d0") 和
#raw("d1")，它们是通过从正态-伽马先验中采样均值 #raw("mu") 和精度
#raw("tau") 创建的。随后，我们根据 #raw("d0") 或 #raw("d1")
进行观测。显然，这里从程序变量到随机变量的映射不再那么直观，因为
#raw("norm-gamma") 主体中的每个 sample 表达式都会被求值两次。

下面，我们将定义一组通用的转换规则，把 FOPPL
程序编译为图模型；在这组规则中，我们为图模型的每个顶点分配一个新生成的唯一符号。不过，在本教程讨论程序时，为了便于阅读，我们通常会显式地为
sample 表达式和 observe 表达式的返回值命名，使其对应于程序变量。

需要认识到，为每个顶点分配标签，就是为程序中的每一个随机变量分配唯一"地址"的一种方式。这类唯一地址对于通用推断算法的正确性和实现都很重要。在第~6
章中，针对并非所有控制流路径都能在编译时完全探索这一更困难的情形，我们将建立一种更明确的地址化机制。

==== 3.1.0.3 图模型中的 if 表达式
将程序编译为图模型时，if
表达式需要特别考虑。在开始定义可为程序构造图模型的转换规则之前，我们先花一些时间建立直觉，理解希望这些转换规则如何处理
if 表达式。先考虑一个简单的混合模型，其中只有均值被视为未知变量：

#progblock([3.2], [均值未知的单点混合模型。])[
```clojure
(let [z (sample (bernoulli 0.5))
      mu (sample (normal (if (= z 0) -1.0 1.0) 1.0))
      d (normal mu 1.0)
      y 0.5]
  (observe d y)
  z)
```
]

这当然是一种非常奇怪的混合模型写法。我们定义了单个似然参数 $mu$：当
$z = 0$ 时，它服从 $upright("Normal") \( - 1 \, 1 \)$；当 $z = 1$
时，它服从
$upright("Normal") \( 1 \, 1 \)$。通常，我们会认为混合模型具有两个分量，其参数分别为
$mu_0$ 和 $mu_1$，并由 $z$ 选择分量。更自然的模型写法可能是

#progblock([3.3], [具有显式参数的单点混合模型。])[
```clojure
(let [z (sample (bernoulli 0.5))
      mu0 (sample (normal -1.0 1.0))
      mu1 (sample (normal 1.0 1.0))
      d0 (normal mu0 1.0)
      d1 (normal mu1 1.0)
      y 0.5]
  (observe (if (= z 0) d0 d1) y)
  z)
```
]

这里，我们采样参数 $mu_0$ 和 $mu_1$，它们随后定义两个分量的似然
#raw("d0") 和 #raw("d1")。变量 $z$ 接着为观测 $y$ 选择分量的似然。

第二个程序在四个变量上定义了联合密度
$p \( y \, mu_1 \, mu_0 \, z \)$，而第一个程序在三个变量上定义了密度
$p \( y \, mu \, z \)$。然而，直观上这些程序在某种意义上是等价的。这里我们希望实现的等价性是，两个程序在
$z$ 上定义相同的边缘后验：
$ p \( z thin \| thin y \) = integral p \( z \, mu thin \| thin y \) d mu = integral integral p \( z \, mu_0 \, mu_1 thin \| thin y \) d mu_0 d mu_1 . $

那么，当两个程序都返回 #raw("z")
时，它们之间是否存在差异？第二个程序当然定义了额外的中间变量 #raw("d0")
和
#raw("d1")，但这些变量不会改变对应图模型中的节点集合。本质区别在于，第一个程序中的
if 表达式位于 #raw("mu") 的 sample 表达式#emph[内部]，而第二个程序中的
if
表达式位于其#emph[外部]。如果我们希望使第一个程序尽可能类似于第二个程序，那么可以写成

#progblock([3.4], [简化后的具有显式参数的单点混合模型。])[
```clojure
(let [z (sample (bernoulli 0.5))
      mu0 (sample (normal -1.0 1.0))
      mu1 (sample (normal 1.0 1.0))
      mu (if (= z 0) mu0 mu1)
      d (normal mu 1.0)
      y 0.5]
  (observe d y)
  z)
```
]

由于移动了 if 表达式，现在需要两个 sample
表达式而不是一个，因此得到的网络包含 4 个节点，而不是 3
个。不过，返回值上的分布保持不变。

这就引出了概率编程系统中一个根本性的设计选择。假设我们将上面的程序修改为

#progblock([3.5], [if 内含采样的单点混合。])[
```clojure
(let [z (sample (bernoulli 0.5))
      mu (if (= z 0)
           (sample (normal -1.0 1.0))
           (sample (normal 1.0 1.0)))
      d (normal mu 1.0)
      y 0.5]
  (observe d y)
  z)
```
]

这个程序现在等价于第一个程序，还是第二个程序？
这个问题的答案取决于我们在语言中如何对 if 表达式求值。

在几乎所有主流编程语言中，if
表达式都以惰性方式求值。在上面的例子中，我们会先计算谓词
#raw("(= z 0)")，然后计算后继分支 #raw("(sample (normal -1.0 1.0))") 或备选分支
#raw("(sample (normal 1.0 1.0))")，但绝不会同时计算两者。惰性求值策略的反面是及早求值策略。在及早求值中，if
表达式的求值方式与普通函数调用相同。我们先计算谓词和两个分支，然后根据谓词的值返回其中一个分支的值。

如果我们惰性地对 if
表达式求值，那么从程序会计算两个采样表达式这一意义上说，上面的程序更类似于程序~3.2。如果我们及早地对
if
表达式求值，那么该程序会计算三个采样表达式，因此等价于程序~3.4。事实证明，这两种求值策略各有优势。

假设我们用 $mu_0$ 和 $mu_1$ 表示程序~3.5
各分支中的采样表达式。那么联合分布 $p \( y \, mu_0 \, mu_1 \, z \)$
将具有如下条件依赖结构#footnote[另一种做法可能很有吸引力：像第一个程序那样，通过将整个
if 表达式解释为单个随机变量 $mu$ 来定义分布
$p \( y \, mu \, z \)$。对于这个特定例子，这是可行的，因为两个分支都从正态分布中采样。
然而，例如，如果我们将 $z = 1$ 分支修改为从 Gamma
分布而非正态分布中采样，那么当 $z = 0$ 时 $mu in \( - oo \, oo \)$，而当
$z = 1$ 时 $mu in \( 0 \, oo \)$，这意味着变量 $mu$
将不再具有定义良好的支撑集。]
$ p \( y \, mu_0 \, mu_1 \, z \) = med & p \( y thin \| thin mu_0 \, mu_1 \, z \) p \( mu_0 \| z \) p \( mu_1 \| z \) p \( z \) . $
这里的似然 $p \( y \| mu_0 \, mu_1 \, z \)$ 相对容易定义：
$ p \( y \| mu_0 \, mu_1 \, z \) = p_(sans("norm")) \( y \; mu_z \, 1 \) . $<eq:opm-likelihood>
将源代码转换为图模型时，用于计算该概率的目标语言表达式 $cal(P) \( y \)$
将写作 #raw("(p_norm y (if (= z 0) μ₀ μ₁) 1)")。

真正的问题在于如何定义 $mu_0$ 和 $mu_1$
的概率。一种选择是直接令未求值分支的概率为
1。在这个特定例子中，实现这一点的一种方式是写成
$ p \( mu_0 \| z \) & = p_(sans("norm")) \( mu_0 \; - 1 \, 1 \)^z\
p \( mu_1 \| z \) & = p_(sans("norm")) \( mu_1 \; 1 \, 1 \)^(1 - z) . $
在目标语言中，我们可以通过使用 if 表达式达到相同效果：将 $P \( mu_0 \)$
定义为 #raw("(if (= z 0) (p_norm μ₀ -1.0 1.0) 1.0)")，并将 $cal(P) \( mu_1 \)$ 定义为 #raw("(if (not (= z 0)) (p_norm μ₁ 1.0 1.0) 1.0)")。

乍看之下，这种设计似乎合理。这与我们在混合模型中的做法非常相似：我们要么在概率中包含
$p \( mu_0 \| z = 0 \)$，要么包含
$p \( mu_1 \| z = 1 \)$，并假设未求值分支的概率为 1，即
$p \( mu_0 \| z = 1 \)$ 和 $p \( mu_1 \| z = 0 \)$。

然而，进一步审视就会发现，这个分布应当具有怎样的支撑集并不明显。我们可能会天真地认为
$\( y \, mu_0 \, mu_1 \, z \) in bb(R) times bb(R) times bb(R) times { 0 \, 1 }$，但这个定义存在问题。为了说明这一点，让我们尝试计算边缘似然
$p \( y \)$：
$ p \( y \) = med & p \( y \, z = 0 \) + p \( y \, z = 1 \) \,\
== med & p \( z = 0 \) integral d mu_0 d mu_1 med p \( y \, mu_0 \, mu_1 \| z = 0 \)\
 & + p \( z = 1 \) integral d mu_0 d mu_1 #h(0em) p \( y \, mu_0 \, mu_1 \| z = 1 \) \,\
== med & 0.5 integral d mu_1 (integral d mu_0 med p_(sans("norm")) \( y \; mu_0 \, 1 \) p_(sans("norm")) \( mu_0 \; - 1 \, 1 \))\
 & + 0.5 integral d mu_0 (integral d mu_1 med p_(sans("norm")) \( y \; mu_1 \, 1 \) p_(sans("norm")) \( mu_1 \; 1 \, 1 \)) \,\
== med & oo . $
那么这里究竟发生了什么？这个积分不收敛，是因为我们没有假设正确的支撑集：如果我们假设
$p \( mu_0 \| z = 0 \) = 1$ 和 $p \( mu_1 \| z = 1 \) = 1$，就不能边缘化
$integral_(bb(R)) d mu_0 med p \( mu_0 \| z = 0 \)$ 和
$integral_(bb(R)) d mu_1 med p \( mu_1 \| z = 1 \)$。这些均匀密度实际上为未求值的分支指定了非正常先验。

为了使 if
表达式的惰性求值具有更好的性质，我们可以选择将联合分布的支撑集定义为各个分支支撑集的并集：
$ \( y \, mu_0 \, mu_1 \, z \) in \( bb(R) times bb(R) times { #raw("nil") } times { 0 } \) union \( bb(R) times { #raw("nil") } times bb(R) times { 1 } \) . $<eq:if-support>
换言之，我们可以将未求值分支中变量的支撑集限制为某个特殊值
#raw("nil")，以表示该变量不存在。当然，在包含多层嵌套 if
表达式的概率程序中，这可能会导致支撑集的定义变得相当复杂。

对分支进行及早求值，能否为程序所对应的概率分布提供更直接的定义？让我们再看一次程序~3.5。如果使用及早求值，那么该程序等价于程序~3.3，后者定义了如下分布：
$ p \( y \, mu_0 \, mu_1 \, z \) = p \( y \| mu_0 \, mu_1 \, z \) p \( z \) p \( mu_0 \) p \( mu_1 \) . $
现在可以定义 $p \( mu_0 \) = p_(sans("norm")) \( mu_0 \; - 1 \, 1 \)$ 和
$p \( mu_1 \) = p_(sans("norm")) \( mu_1 \; 1 \, 1 \)$，并假设与式~（3.2）
中相同的似然。这就定义了一个联合密度，对应于我们通常对混合模型所作的假设。在这种求值模型中，两个分支中的采样表达式总是会被纳入联合分布。

遗憾的是，当分支中出现 observe
表达式时，及早求值会导致反直觉的结果。为了说明这一点，让我们考虑程序的如下形式：

#progblock([3.6], [if 表达式内含观测的单点混合。])[
```clojure
(let [z (sample (bernoulli 0.5))
      mu0 (sample (normal -1.0 1.0))
      mu1 (sample (normal 1.0 1.0))
      y 0.5]
  (if (= z 0)
    (observe (normal mu0 1) y)
    (observe (normal mu1 1) y))
  z)
```
]

显然，对两个分支进行及早求值并不等价于对其中一个分支进行惰性求值。进行及早求值时，我们会观测两个变量
$y_0$ 和 $y_1$，它们的值都是
0.5。进行惰性求值时，两个分支中只有一个会被纳入概率密度。这里的惰性解释要自然得多。事实上，很难想象有哪种使用场景会希望以及早方式解释分支中的
observe 表达式。

那么，关于 if
表达式求值策略的这些思考最终说明了什么？当分支中包含采样表达式时，if
表达式的惰性求值会使程序所定义的概率分布的支撑集难以刻画。然而与此同时，为了使包含
observe 表达式的分支具有意义，惰性求值又是必不可少的。那么，允许在 if
分支中使用 sample 和
observe，是否意味着我们作出了一个根本上有缺陷的设计选择？

事实证明并非必然如此。我们只需要理解，observe 表达式和 sample
表达式会以不同方式影响程序输出的边缘后验。不在控制流路径上的采样表达式无法影响其分支之外任何表达式的值。这意味着它们可以作为辅助变量安全地纳入模型，因为它们的存在不会改变返回值的边缘后验。另一方面，即使观测变量不在控制流路径上，对它们进行及早求值时仍可能影响返回值的分布。#footnote[这条规则唯一的例外是那些与程序输出条件独立的
observe
表达式，这意味着与该程序相关联的图模型可以拆分为两个独立的网络，其中一个可以被消去，而不会影响返回值的分布。]

基于这一直觉，我们的问题有一个直接的解决方案：可以为不在同一控制流路径上的观测变量赋予概率
1。
由于观测变量具有恒定值，其支撑集的可解释性不会像采样变量的支撑集那样成为问题。反过来，无论采样变量出现在哪个分支中，我们都为其赋予相同的概率。我们将在后续各节中说明如何实现这一点。

#strong[限制语言]~顺带一提，另一种解决方案是限制语言，禁止在条件语句中使用
observe 表达式。 这通常可以通过简单地重新安排 observe 语句与 if
语句的嵌套关系来实现，尤其是在每个分支中出现的 observe
表达式数量相同的情况下。 例如，在程序~3.6 中，可以通过将 if 块从

#plaincode[
```clojure
  (if (= z 0)
    (observe (normal mu0 1) y)
    (observe (normal mu1 1) y))
```
]

重构为以下形式来实现这一点：

#plaincode[
```clojure
  (observe
    (if (= z 0)
      (normal mu0 1)
      (normal mu1 1))
    y)
```
]

无论采用惰性求值还是及早求值，它都定义了相同的条件密度。 事实上，一些
PPL
实现确实会对语言作出这种限制------对于观测值是数量固定的预先收集数据的情形，这是相当合理的。
然而，在其他场景中，这种限制可能带来局限，尤其是在需要对静态数据集之外的量进行条件化的模型中。
例如，许多强化学习问题可以看作一个（可能具有随机性的）智能体与一个（可能具有随机性的）环境进行交互，其中智能体遇到奖励信号的次数（对应于一条
observe 语句）本身就是一个随机变量。 因此，我们选择不以这种方式限制
FOPPL，代价是 observe 语句的实现会略微复杂一些。

==== 3.1.0.4 与支撑集相关的微妙之处
在进入下一节介绍翻译规则之前，最后还有一点重要内容需要说明：FOPPL
允许以下两个程序，尽管它们乍看之下可能存在问题，但实际上并无妨碍。

#progblock([3.7], [随机且可能无限的离散支撑集。])[
```clojure
(let [z (sample (poisson 10))
      d (discrete (range 1 z))]
  (sample d))
```
]

#progblock([3.8], [随机支撑集与随机类型。])[
```clojure
(let [z (sample (flip 0.5))
      d (if z (normal 1 1) (gamma 1 1)]
  (sample d)).
```
]

程序~3.7 突出了 FOPPL 语言设计与解释中的一个微妙之处，即分布 #raw("d")
的支撑集基数可能无限。 这并不成问题，原因很简单：从 #raw("d")
得到的样本不能用作循环边界，因此不可能诱导出数量无界的随机变量。
不过，这确实表明，在推理此类程序以及为其编写推断算法时应当格外谨慎。
程序~3.8
进一步凸显了这一点。它在本章前面的控制流示例中加入了一点看似无害的复杂性，但在两条不同的控制流路径上，随机变量的支撑集和分布类型都不必相同。
支撑集可能非常大这一事实，会使推断算法的运行时间产生显著的依赖于取值的波动。
此外，推断算法的实现所依赖的分布库必须足够稳健，能够应对需要对支撑集之外的值进行评分的可能性。

==== 3.1.0.5 翻译规则
现在，我们已经对如何将程序翻译为表示图模型的数据结构形成了一些直观认识，也了解了设计此类翻译方式时出现的若干微妙问题，因此可以正式定义一组翻译规则了。
我们使用编程语言领域所谓的推理规则记号来定义用于翻译的 $arrow.b.double$
关系。 这种记号以简洁而声明式的方式给出了执行翻译的递归算法。
推理规则记号如下： $ italic(t o p) / italic(b o t t o m) $
它表示：如果命题 $italic(t o p)$ 成立，那么命题 $italic(b o t t o m)$
也成立。 作为一个简单示例，我们可以写成
$ frac(rho \, phi.alt \, e arrow.b.double G \, E, rho \, phi.alt \, \( - #h(0em) e \) arrow.b.double G \, \( - #h(0em) E \)) $
以表示当 $e$ 在 $rho$ 和 $phi.alt$ 下被翻译为 $G \, E$
时，它的取反在相同的 $rho$ 和 $phi.alt$ 下被翻译为
$G \, \( - #h(0em) E \)$。

语言~2.1 中给出的 FOPPL 语法描述了 8
种不同的表达式类型：（i）常量，（ii）变量引用，（iii）let
表达式，（iv）if
表达式，（v）用户定义的过程应用，（vi）原语过程应用，（vi）sample
表达式，以及最后的（viii）observe 表达式。
除常量和变量引用外，每种表达式类型都可以包含子表达式。
在本节的其余部分，我们将在已经能够翻译子表达式这一假设下，为每种类型定义一条翻译规则，从而得到一组能够以递归方式定义
FOPPL 语言中所有可能表达式之翻译的规则。

#strong[#strong[常量与变量]]~我们将 FOPPL 中的常量 $c$ 和变量 $v$
分别翻译为它们自身以及空图模型：
$ rho \, thin phi.alt \, thin c arrow.b.double G_(sans(e m p)) \, thin c #h(2em) rho \, thin phi.alt \, thin v arrow.b.double G_(sans(e m p)) \, thin v $
其中 $G_(sans(e m p)) = \( nothing \, nothing \, \[ \] \, \[ \] \)$
表示空图模型。

#strong[#strong[Let]]~我们翻译 #raw("(let [v e₁] e₂)") 时，首先翻译 $e_1$，然后在
$e_2$ 中用此次翻译的结果替换 $v$，最后翻译替换所得的结果：
$ frac(rho \, thin phi.alt \, thin e_1 arrow.b.double G_1 \, thin E_1 #h(2em) rho \, thin phi.alt \, thin e_2 \[ v := E_1 \] arrow.b.double G_2 \, thin E_2, rho \, thin phi.alt \, thin #raw("(let [v e₁] e₂)") arrow.b.double \( G_1 xor G_2 \) \, thin E_2) $
这里，$e_2 \[ v := E_1 \]$ 是在表达式 $e_2$ 中以 $E_1$ 替换 $v$
所得到的结果（必要时同时重命名 $e_2$ 中的约束变量）。 $G_1 xor G_2$
是两个不相交图模型的组合： 当
$G_1 = \( V_1 \, thin A_1 \, thin cal(P)_1 \, thin cal(Y)_1 \)$ 且
$G_2 = \( V_2 \, thin A_2 \, thin cal(P)_2 \, thin cal(Y)_2 \)$ 时，
$ \( G_1 xor G_2 \) = \( V_1 union V_2 \, thin A_1 union A_2 \, thin cal(P)_1 xor cal(P)_2 \, thin cal(Y)_1 xor cal(Y)_2 \) $
其中 $cal(P)_1 xor cal(P)_2$ 和 $cal(Y)_1 xor cal(Y)_2$
是对两个定义域不相交的有限映射进行拼接。 该组合运算符假定输入图模型
$G_1$ 和 $G_2$ 使用不相交的顶点集合。
这一假定始终成立，因为我们的翻译所创建的每个图模型都使用全新的顶点，而这些顶点不会出现在先前生成的其他网络中。

需要指出的是，这条翻译规则并未针对计算效率进行优化。 由于在 $E_2$
中，每处 $v$ 都会被替换为 $E_1$，因此 $v$ 每出现一次，我们就会对 $E_1$
求值一次。
我们可以通过将确定性节点纳入图中来避免这些重复计算，但为了保持可读性，我们省略了这一优化。

#strong[#strong[If]]~我们对 if 表达式的翻译非常直接。
它会翻译全部三个子表达式，并将这些翻译所得的结果组合起来：
$ frac(rho \, thin phi.alt \, thin e_1 arrow.b.double G_1 \, thin E_1 #h(2em) rho \, thin #raw("(and φ E₁)") \, thin e_2 arrow.b.double G_2 \, thin E_2\
rho \, thin #raw("(and φ (not E₁))") \, thin e_3 arrow.b.double G_3 \, thin E_3, rho \, thin phi.alt \, thin #raw("(if e₁ e₂ e₃)") arrow.b.double \( G_1 xor G_2 xor G_3 \) \, thin #raw("(if E₁ E₂ E₃)")) $
如前所述，图模型 $G_1$、$G_2$ 和 $G_3$
使用互不相交的顶点，因此它们的组合 $G_1 xor G_2 xor G_3$ 始终有定义。

在翻译条件为真的分支和条件为假的分支中的子表达式时，我们会将逻辑谓词
$phi.alt$ 分别与表达式 $E_1$ 及其否定进行合取。
这一逻辑谓词的作用此前已经说明：它用于纳入或排除位于当前采样控制流路径上或路径之外的
observe 语句。 它将在接下来对 observe 语句的翻译中使用。

到目前为止，针对表达式 $e$ 的规则都没有在 $e$
的子表达式所对应的图模型上添加任何新顶点。
这种平淡无奇的处理方式源于以下事实：这些规则所涉及的程序构造执行的是确定性计算，而非概率计算，而翻译使用图模型来表示随机变量。
接下来关于 #raw("sample") 和 #raw("observe") 的两条规则将展示这种用法。

#strong[#strong[Sample]]~我们使用以下规则翻译 sample 表达式：
$ frac(rho \, thin phi.alt \, thin e arrow.b.double \( V \, A \, cal(P) \, cal(Y) \) \, thin E & upright("选择一个全新的变量 ") v\
Z = upright(f r e e - v a r s) \( E \) & F = upright(s c o r e) \( E \, v \) eq.not tack.t, rho \, thin phi.alt \, thin #raw("(sample e)") arrow.b.double \( V union { v } \, thin A union { \( z \, v \) divides z in Z } \, thin cal(P) xor \[ v mapsto F \] \, thin cal(Y) \) \, thin v) $

这条规则表明，我们分三步翻译 #raw("(sample e)")。 首先，我们将参数 $e$
翻译为一个图模型 $\( V \, A \, cal(P) \, cal(Y) \)$ 和一个确定性表达式
$E$。 参数 $e$ 及其翻译结果 $E$ 表示同一个分布，$#raw("(sample e)")$
正是从该分布中采样。 其次，我们选择一个全新的变量 $v$，收集 $E$
中所有被用作网络随机变量的自由变量，并将 $Z$ 设为这些变量构成的集合。
最后，我们将表示分布的表达式 $E$
转换为该分布的概率密度函数或概率质量函数 $F$。 这一转换通过调用
$upright(s c o r e)$ 完成，其定义如下：
$  & upright(s c o r e) \( #raw("(if E₁ E₂ E₃)") \, thin v \) = #raw("(if E₁ F₂ F₃)")\
 & #h(2em) upright("（当 ") F_i = upright(s c o r e) \( E_i \, v \) upright("，") i in { 2 \, 3 } upright("，且其不为 ") tack.t upright(" 时）")\
 & upright(s c o r e) \( #raw("(c E₁ … Eₙ)") \, thin v \) = #raw("(pc v E₁ … Eₙ)")\
 & #h(2em) upright("（当 ") c upright(" 是某个分布的构造器，且 ") p_c upright(" 是其概率密度函数或概率质量函数时）")\
 & upright(s c o r e) \( E \, thin v \) = tack.t\
 & #h(2em) upright("（当 ") E upright(" 不属于上述情形之一时）") $ 当
#raw("(sample e)") 中的参数 $e$ 不表示分布时，就会出现
$tack.t$（称为"bottom"，表示终止性失败）这一情形。
此时，我们的翻译失败。

#strong[#strong[观测]]~我们对观测表达式 #raw("(observe e₁ e₂)")
的翻译与采样表达式类似，但还需要考虑观测值 $e_2$ 和谓词 $phi.alt$：

$ frac(rho \, thin phi.alt \, thin e_1 arrow.b.double G_1 \, thin E_1 & rho \, thin phi.alt \, thin e_2 arrow.b.double G_2 \, thin E_2\
\( V \, A \, cal(P) \, cal(Y) \) = G_1 xor G_2 #h(2em) & upright("选择一个新的变量 ") v\
F_1 = upright(s c o r e) \( E_1 \, v \) eq.not tack.t & F = #raw("(if φ F₁ 1)")\
Z = \( upright(f r e e - v a r s) \( F \) without { v } \) & upright(f r e e - v a r s) \( E_2 \) = nothing\
B = { \( z \, v \) : z in Z }, rho \, thin phi.alt \, thin #raw("(observe e₁ e₂)") arrow.b.double \( V union { v } \, thin A union B \, thin P xor \[ v mapsto F \] \, thin cal(Y) xor \[ v mapsto E_2 \] \) \, thin E_2) $

该规则首先翻译子表达式 $e_1$ 和
$e_2$。随后，我们通过合并这些子表达式的网络来构造网络
$\( V \, A \, cal(P) \, cal(Y) \)$，并选取一个新变量 $v$
来表示被观测的随机变量。与采样语句的情形一样，由翻译 $e_1$
得到的确定性表达式 $E_1$ 必须能计算出一个分布。我们使用 函数构造表达式
$F_1$，表示 $v$ 在该分布下的概率质量或密度。接着，我们构造新表达式
$F = #raw("(if φ F₁ 1)")$，以确保当观测表达式位于未被执行的分支中时，被观测变量的概率计算为
1。该表达式中的自由变量是 $E_1$ 中的自由变量、$phi.alt$
中的自由变量以及新选取的变量 $v$ 的并集。我们向网络中添加一组弧
$B$，其中包含从 $F$ 中除 $v$ 本身以外的所有自由变量指向 $v$
的边。最后，我们将表达式 $F$ 加入 $cal(P)$，并将观测值 $E_2$ 存入
$cal(Y)$。

为了使这种被观测随机变量的概念有意义，表达式 $E_2$
必须是完全确定性的。因此，我们要求
$upright(f r e e - v a r s) \( E_2 \) = nothing$，以确保 $E_2$
不能引用图模型中的任何其他随机变量。当这一要求不满足时，翻译失败。请记住，$upright(f r e e - v a r s)$
指表达式中所有未绑定的变量。还要注意，$E_2$
是一个值这一点会带来一个重要结果：尽管观测的返回值可以用于后续计算，但不会生成以该被观测随机变量为父节点的图模型边。另一种规则可以返回
#raw("null") 或 #raw("nil") 值来代替
$E_2$，因此，就确保程序员能够清楚理解程序而言，这种做法可能更"安全"。如果无法绑定观测值，就意味着不可能出现原本不存在的边被创建出来的情形。

#strong[#strong[过程调用]]~剩下的两种情况是过程调用，一种针对用户定义的过程
$f$，另一种针对原语函数
$c$。在这两种情况下，我们首先翻译参数。对于原语函数，我们随后通过将翻译后的参数替换进原始表达式，并合并各参数对应的图，来翻译该调用表达式
$ frac(rho \, thin phi.alt \, thin e_i arrow.b.double G_i \, thin E_i upright("对所有 ") 1 lt.eq i lt.eq n, rho \, thin phi.alt \, thin #raw("(c e₁… eₙ)") arrow.b.double G_1 xor dots.h xor G_n \, thin #raw("(c E₁… Eₙ)")) $
对于用户定义的过程，我们还需要变换过程体。具体做法是将变量 $v_i$
的所有实例替换为参数对应的表达式 $E_i$
$ frac(rho \, thin phi.alt \, thin e_i arrow.b.double G_i \, thin E_i upright("对所有 ") 1 lt.eq i lt.eq n & rho \( f \) = #raw("(defnf [v₁… vₙ] e)")\
rho \, thin phi.alt \, thin e \[ v_1 := E_1 \, dots.h v_n := E_n \] arrow.b.double G \, thin E, rho \, thin phi.alt \, thin #raw("(f e₁… eₙ)") arrow.b.double G_1 xor dots.h xor G_n xor G \, thin E) $

== 3.2 计算密度
在讨论 FOPPL
程序中的推断算法之前，我们先明确说明如何利用概率程序的这种表示来计算变量集合
$V$ 的某个特定取值所对应的概率。 通过编译 FOPPL 程序构造出的贝叶斯网络
$G = \( V \, A \, cal(P) \, cal(Y) \)$
是有向图模型的一种数学表示。与任何图模型一样，$G$ 在其变量 $V$
上定义了一个概率密度。 在有向图模型中，每个节点 $v in V$ 都有一组父节点
$ upright(p a) \( v \) := { u : \( u \, v \) in A } . $<eq:parents>
所有变量的联合概率可以表示为条件概率的乘积
$ p \( V \) = product_(v in V) p \( v thin \| thin upright(p a) \( v \) \) . $<eq:joint-v>
在我们的图 $G$ 中，每一项 $p \( v thin \| thin upright(p a) \( v \) \)$
都表示为一个确定性表达式
$cal(P) \( v \) = #raw("(") c med v med E_1 med dots.h med E_n #raw(")")$，其中
$c$ 是概率质量函数（对于离散变量）或概率密度函数（对于连续变量），而
$E_1 \, dots.h \, E_n$ 是计算该质量函数或密度函数的参数
$theta_1 \, dots.h \, theta_n$ 的表达式。

这一记号隐含了这样一个事实：每个表达式都有某个自由变量集合。为了将表达式计算为一个值，我们必须为这些自由变量中的每一个指定取值。换言之，我们可以将每个表达式
$E_i$ 视为从自由变量的取值到某个参数值的映射。根据构造，父节点集合
$upright(p a) \( v \)$ 正是 $cal(P) \( v \)$ 中除 $v$ 以外的自由变量
$ upright(p a) \( v \) = upright(f r e e - v a r s) \( cal(P) \( v \) \) without { v } . $
因此，表达式 $cal(P) \( v \)$ 可以视为一个函数，它将 $v$ 及其父节点
$upright(p a) \( v \)$
映射到一个概率或概率密度。因此，从现在起，我们将二者视为等价：
$ p \( v thin \| thin upright(p a) \( v \) \) equiv cal(P) \( v \) . $<eq:dens-equiv>
我们可以将联合概率 $p \( V \)$
分解为先验项和似然项。在观测的翻译规则中，我们要求表示观测值的表达式
$cal(Y) \( v \)$ 不能含有自由变量。因此，当执行部分求值时，每个表达式
$cal(Y) \( v \)$ 都会化简为常量；本章第~3.2.2
节将详细讨论这一主题。我们用 $Y$ 表示 $V$
中所有对应于被观测随机变量的节点，也就是说
$Y = upright(d o m) \( cal(Y) \)$。类似地，我们可以用 $X$ 表示 $V$
中所有对应于未观测随机变量的节点，也就是说 $X = V without Y$。由于被观测节点
$y in Y$ 不能有任何子节点，我们可以将式~（3.7） 中的联合概率重新表示为
$ p \( V \) = p \( Y \, X \) = p \( Y thin \| thin X \) p \( X \) \, $
其中
$ p \( Y thin \| thin X \) & = product_(y in Y) p \( y thin \| thin upright(p a) \( y \) \) \, & p \( X \) & = product_(x in X) p \( x thin \| thin upright(p a) \( x \) \) . $<eq:pp-posterior>
通过这种方式，概率程序定义了联合分布 $p \( Y \, X \)$。
概率程序#emph[推断]的目标是刻画后验分布
$ p \( X thin \| thin Y \) & = p \( X \, Y \) \/ p \( Y \) \, & p \( Y \) & := integral d X med p \( X \, Y \) . $

=== 3.2.1 使用因子进行条件化
将概率程序解释为定义密度 $p \( Y \, X \)$
的模型是直观的，但这并不是概率程序所能表示的密度中最一般的形式。
并非所有概率程序推断问题的目标都是由未观测随机变量和被观测随机变量定义的后验
$p \( X thin \| thin Y \)$。有些推断问题并不存在观测数据的概念，但在给定
$X$ 的某种选择后，仍然可以定义某种损失、奖励或适应度。在用 FOPPL
编写的概率程序中，概率程序里的 #raw("sample") 语句定义了随机变量上的先验
$p \( X \)$，而 #raw("observe") 语句定义了似然
$p \( Y thin \| thin X \)$。我们可以将似然 $p \( Y thin \| thin X \)$
替换为严格正的势函数 $psi \( X \)$，由它定义变量 $X$
的某种奖励或效用。这定义了一个未归一化密度
$ gamma \( X \) = psi \( X \) p \( X \) . $
在这一更一般的设定中，推断的目标是刻画目标密度 $pi \( X \)$，其定义为
$ pi \( X \) & := gamma \( X \) \/ Z \, & Z & := integral #h(-1em) d X med gamma \( X \) . $<eq:pp-target>
这里，$pi \( X \)$ 类似于后验 $p \( X thin \| thin Y \)$，未归一化密度
$gamma \( X \)$ 类似于联合分布 $p \( Y \, X \)$，而归一化常数 $Z$
类似于边缘似然 $p \( Y \)$。

从语言设计的角度来看，我们现在可以进一步追问：为了支持这种更一般的条件化形式，需要如何扩展
FOPPL。对于 FOPPL 中的概率程序，势函数是若干项的乘积
$ psi \( X \) & = product_(y in Y) psi_y \( X_y \) \, $ 其中我们将
$psi_y$ 和 $X_y$ 定义为
$ psi_y \( X_y \) & := p \( y #h(-1em) = #h(-1em) cal(Y) \( y \) thin \| thin upright(p a) \( y \) \) equiv cal(P) \( y \) \[ y := cal(Y) \( y \) \]\
X_y & := upright(f r e e - v a r s) \( cal(P) \( y \) \) without { y } = upright(p a) \( y \) . $
注意，如果我们为自由变量 $X_y$ 指定取值，那么
$cal(P) \( y \) \[ y := cal(Y) \( y \) \]$
只是某个计算为概率质量或概率密度的表达式。由于我们从不对 $y$
进行积分，因此 $cal(P) \( y \)$
表示的是否为（归一化的）质量函数或密度函数并不重要。因此，原则上我们可以将
$cal(P) \( y \)$ 替换为任何其他自由变量为 $X_y$
且计算结果为非负数的表达式。

支持任意势函数的一种方法是提供一种特殊形式
#raw("(factor log-p)")，它接受任意对数概率
#raw("log-p")（既可以为正，也可以为负）作为参数。随后可以定义一条转换规则，在图中插入一个新节点
$v$，其概率为 $cal(P) \( v \) = #raw("(exp log-p)")$，观测值为 #raw("nil")：
$ frac(rho \, thin phi.alt \, thin e arrow.b.double \( V \, A \, cal(P) \, cal(Y) \) \, thin E #h(2em) F = #raw("(if φ(exp E) 1)")\
upright("选择一个新鲜变量") med v, rho \, thin phi.alt \, thin #raw("(factor e)") arrow.b.double \( V \, thin A \, thin cal(P) xor \[ v mapsto F \] \, thin cal(Y) xor \[ v mapsto #raw("nil") \] \) \, thin #raw("nil")) $

实际上，我们不需要为 #raw("factor") 和 #raw("observe")
分别提供特殊形式，因为二者都可以实现为对方的一种特例。一种做法是将
#raw("factor") 定义为如下过程

#plaincode[
```clojure
    (defn factor [log-p]
      (observe (factor-dist log-p) nil))
```
]

其中，#raw("factor-dist") 是一个"伪"分布对象的构造器，其对应的势为
$ p_(upright("factor-dist")) \( y \; lambda \) := cases(delim: "{", exp lambda & y = #raw("nil"), 0 & y eq.not #raw("nil")) $
我们称之为伪分布，是因为它定义的是一个（未归一化的）势函数，而不是归一化的概率质量或密度。

如果我们把 #raw("factor") 定义为 FOPPL
语言的主要条件化形式，那么就可以实现一个原语过程 $#raw("(log-prob dist v)")$，返回分布
#raw("dist") 下取值 #raw("v") 的对数概率质量或密度。这样一来，就可以将
#raw("observe") 定义为如下过程

#plaincode[
```clojure
    (defn observe [dist v]
      (factor (log-prob dist v))
      y)
```
]

=== 3.2.2 部分求值
对于我们的编译过程，一项重要且必要的优化是执行部分求值。这一步会预先计算目标语言中不含任何自由变量的表达式
$E$，这意味着它们在程序的每次执行中都会取相同的值。事实证明，对这些表达式进行部分求值是必要的，因为这样可以避免在实际上并不相连的变量之间出现"虚假"边；所谓不相连，是指父变量的值不会影响子变量的条件密度。

由于目标语言非常简单，我们只需要考虑 if
表达式和过程调用。可以更新这些表达式的编译规则，将部分求值步骤纳入其中
$ frac(rho \, thin phi.alt \, thin e_1 arrow.b.double G_1 \, thin E_1 #h(2em) rho \, thin upright(e v a l) \( #raw("(and φ E₁)") \) \, thin e_2 arrow.b.double G_2 \, thin E_2\
rho \, thin upright(e v a l) \( #raw("(and φ (not E₁))") \) \, thin e_3 arrow.b.double G_3 \, thin E_3, rho \, thin phi.alt \, thin #raw("(if e₁ e₂ e₃)") arrow.b.double \( G_1 xor G_2 xor G_3 \) \, thin upright(e v a l) \( #raw("(if E₁ E₂ E₃)") \)) $

以及
$ frac(rho \, thin e_i arrow.b.double G_i \, thin E_i upright(" 对所有 ") 1 lt.eq i lt.eq n, rho \, thin phi.alt \, thin #raw("(c e₁… eₙ)") arrow.b.double G_1 xor dots.h xor G_n \, thin upright(e v a l) \( #raw("(c E₁… Eₙ)") \)) $
部分求值操作 $upright(e v a l) \( e \)$
可以纳入任意数量的表达式化简规则。我们先从以下规则开始
$  & upright(e v a l) \( #raw("(if c₁ E₂ E₃)") \) = E_2\
 & #h(2em) upright("当 ") c_1 upright(" 为逻辑真时")\
 & upright(e v a l) \( #raw("(if c₁ E₂ E₃)") \) = E_3\
 & #h(2em) upright("当 ") c_1 upright(" 为逻辑假时")\
 & upright(e v a l) \( #raw("(c c₁ … cₙ)") \) = c'\
 & #h(2em) upright("当以参数 ") c_1 \, dots.h \, c_n upright(" 调用 ") c upright(" 所得到的结果为 ") c' upright(" 时")\
 & upright(e v a l) \( E \) = E\
 & #h(2em) upright("在所有其他情况下") $

这些规则表明，当 $E_1 = c_1$ 可以被完全求值时，if 语句 #raw("(if E₁ E₂ E₃)")
可以通过直接选择相应分支的表达式来化简。当所有参数都可以被完全求值时，原语过程调用也可以被求值。

为了支持部分求值，我们还需要修改 $upright(s c o r e)$ 函数的定义。FOPPL
中的分布是通过原语过程应用构造的。这意味着，像 #raw("(beta 1 1)")
这样具有常量参数的分布会被部分求值为一个常量
$c$。为此，我们需要用一条规则扩展 转换的定义
$  & upright(s c o r e) \( c \, thin v \) = #raw("(pc v)")\
 & #h(2em) upright("（当 ") c upright(" 是一个分布，且 ") p_c upright(" 是其 pdf 或 pmf 时）") $

为了了解部分求值如何同时减少贝叶斯网络中的边数，我们考虑表达式
#raw("(if true v₁ v₂)")。该表达式表面上引用了两个随机变量 $v_1$ 和
$v_2$。经过部分求值后，该表达式化简为 $v_1$，从而消除了对 $v_2$
的虚假依赖。

部分求值的另一个实际优势是，它为我们提供了一种简单的方法来识别程序中完全确定性的表达式（因为这类表达式会被部分求值为常量）。这在转换
observe 语句 #raw("(observe e₁ e₂)") 时很有用，其中表达式 $e_2$
必须是确定性的。在使用 #raw("(loop c v e e₁ … eₙ)")
语法糖的程序中，现在可以用任何完全确定性的表达式替换循环迭代次数
$c$。例如，可以定义一个循环，其迭代次数由数据集大小给出。

#strong[列表、向量和哈希映射。]
在使用数据结构的程序中，消除依赖图中的虚假边尤为重要。考虑下面的例子，它定义了一个
3 状态马尔可夫链

#plaincode[
```clojure
(let [A [[0.9 0.1]
         [0.1 0.9]]
      x1 (sample (discrete [1. 1.]))
      x2 (sample (discrete (get A x1)))
      x3 (sample (discrete (get A x2)))]
  [x1 x2 x3])
```
]

将其编译为贝叶斯网络会得到三个变量节点。如果将这些节点记为 $v_1$、$v_2$
和 $v_3$，那么图中会有从 $v_1$ 指向 $v_2$ 的弧，以及从 $v_2$ 指向 $v_3$
的弧。假设现在使用第 2 章介绍的 #raw("loop") 语法糖重写这个程序

#plaincode[
```clojure
(defn markov-step
  [n xs A]
  (let [k (last xs)
        Ak (get A k)]
    (append xs (sample (discrete Ak)))))

(let [A [[0.9 0.1]
         [0.1 0.9]]
      x1 (sample (discrete [1. 1.]))]
  (loop 2 markov-step [x1] A))
```
]

在这个版本的程序中，每次调用 #raw("markov-step") 都会接受一个状态向量
#raw("xs")，并通过调用 #raw("(append xs (sample (discrete Ak)))")
将马尔可夫链中的下一个状态追加到该向量中。为了采样下一个元素，我们需要转移矩阵中与当前状态
#raw("k") 对应的行 #raw("Ak")，它通过调用 #raw("(last xs)")
提取向量的最后一个元素来获得。

上面的程序生成与前一个程序相同的随机变量序列，并且具有一个优势：只需将循环中的常量
#raw("2")
改为其他值，就可以推广到任意长度的序列。然而，根据目前给出的部分求值规则，我们会得到一组不同的边。

与前一个版本的程序一样，这个版本的程序也会计算三个 sample
语句。对于第一个语句 #raw("(sample (discrete [1. 1.]))")，不会有任何弧。第二个 sample 语句
#raw("(sample (discrete Ak))") 在 #raw("markov-step") 的主体中计算，其转换结果是一条从 $v_1$ 指向
$v_2$ 的弧，因为 #raw("Ak") 的表达式展开为

#plaincode[
```clojure
    (get [[0.9 0.1]
          [0.1 0.9]]
          (last [v₁]))
```
]

然而，对于第三个 sample 语句，会有分别从 $v_1$ 和 $v_2$ 指向 $v_3$
的弧，因为 #raw("Ak") 展开为

#plaincode[
```clojure
    (get [[0.9 0.1]
          [0.1 0.9]]
          (last (append [v₁] v₂)))
```
]

这里从 $v_1$ 指向 $v_3$ 的额外弧当然是不必要的，因为表达式 #raw("(last (append [v₁] v₂))")
始终会计算为 $v_2$。此外，如果运行该程序生成超过 3 个状态，那么表示第
$n$ 个状态的节点 $v_n$ 将具有来自所有先前变量
$v_1 \, dots.h \, v_(n - 1)$ 的入弧，而贝叶斯网络中唯一真实的弧是从
$v_(n - 1)$ 指向它的弧。

我们可以通过为数据结构实现一组额外的部分求值规则来消除这些虚假弧，
$  & upright(e v a l) \( #raw("(vector E₁ … Eₙ)") \) = #raw("[E₁ … Eₙ]") \,\
 & upright(e v a l) \( #raw("(hash-map c₁ E₁ … cₙ Eₙ)") \) = #raw("{c₁ E₁ … cₙ Eₙ }") . $
这些规则确保构造数据结构的表达式被部分求值为包含表达式的数据结构。类似地，我们也可以对添加或替换条目的函数进行部分求值。例如，可以为将一个元素追加到数据结构中的
#raw("conj") 原语定义以下规则，
$  & upright(e v a l) \( #raw("(append [E₁ … Eₙ] Eₙ₊₁)") \) = #raw("[E₁ … Eₙ Eₙ₊₁]") \,\
 & upright(e v a l) \( #raw("(put {c₁ E₁ … cₙ Eₙ } cₖ Eprimeₖ)") \) = #raw("{c₁ E₁ … cₖ Eprimeₖ … cₙ Eₙ }") . $
在马尔可夫链示例中，第三个采样语句中 #raw("Ak") 的表达式随后可以化简为

#plaincode[
```clojure
    (get [[0.9 0.1]
          [0.1 0.9]]
          (last [v₁ v₂]))
```
]

既然部分求值已经能够构造包含表达式的数据结构，我们就可以利用访问器函数的部分求值来提取与某个条目对应的表达式
$  & upright(e v a l) \( #raw("(last [E₁ … Eₙ])") \) = E_n \,\
 & upright(e v a l) \( #raw("(get [E₁ … Eₙ] k)") \) = E_k \,\
 & upright(e v a l) \( #raw("(get {c₁ E₁ … cₙ Eₙ } cₖ)") \) = E_k . $
有了这些规则，#raw("Ak") 的表达式可以化简为

#plaincode[
```clojure
  (get [[0.9 0.1]
        [0.1 0.9]] v₂)
```
]

这就为贝叶斯网络给出了正确的依赖结构。

== 3.3 推断算法
在接下来的几节以及下一章中，我们将考察许多不同的贝叶斯推断算法，以及如何针对
FOPPL
实现这些算法。一个自然的问题是，我们是否真的需要或会使用所有这些算法------为什么不仅仅提供一个默认的"最佳"推断实现呢？遗憾的是，这并不容易做到。

尽管我们将在相当一般的设定下介绍所有推断算法，使它们能够应用于用 FOPPL
编写的任何程序，但其中大多数最初都是针对某一特定模型类别开发的，而且往往是为了弥补现有算法在应用时的不足。对于基于蒙特卡洛的推断，选择哪种算法通常取决于采样效率与更新本身计算成本之间的权衡------前者即算法为得到对后验分布的可接受近似所需的迭代次数。例如，下一节介绍的吉布斯采样方案会在给定所有其他变量的条件下，迭代地对每个隐变量分别进行采样；根据模型的依赖结构，这可能执行得很快（每个样本的计算效率高），但如果两个隐变量在后验中高度相关，那么收敛可能会很慢（统计效率低），因为每次单独更新都无法让任一变量的取值发生大幅变化。相比之下，哈密顿蒙特卡洛可以轻松处理相关的隐变量，但每个采样步骤都需要进行多次可能代价高昂的梯度求值。与此同时，下一章中基于序贯蒙特卡洛或粒子滤波的算法是为状态空间模型中的推断而设计的，通常最适合证据以增量方式给出的模型------用我们的术语来说，这意味着
#raw("sample") 语句与 #raw("observe") 语句交错出现，而不是在许多 #raw("sample")
语句之后接一个包含所有观测的单一代码块。

其他近似推断算法，包括期望传播和变分推断，则做出了完全不同的一组权衡。着眼于对高维模型和大样本量的可扩展性，这些算法放弃了后验近似的渐近保证，转而拟合一个参数化近似。由于这些算法通常比蒙特卡洛方法更快，它们在对时间要求严格的场景中，或者对于非常大的模型，都可能很有用。潜在的缺点是高阶矩可能估计不准；特别地，这意味着在必须精确估计不确定性的场景中，这些方法可能并不适用。

一般而言，并不存在一个显式公式可以用来确定哪种推断算法最适合某个特定模型和应用。有时，这意味着尝试多种算法，再根据外部诊断在它们之间作出选择会更有利（例如，对蒙特卡洛方法进行收敛性检查）。使用概率编程语言的一个关键优势在于，我们为该
PPL 实现的所有推断方法都可以自动应用于我们编写的任何模型。

== 3.4 吉布斯采样
到目前为止，我们已经定义了一种将概率程序转换为有限图模型数据结构的方法。这样做的一个重要原因是，许多现有的推断算法都是明确依据有限图模型定义的，现在便可以直接将它们应用于用
FOPPL
编写的概率程序。接下来我们将考察这类算法，首先从一大类马尔可夫链蒙特卡洛（MCMC）算法开始。

MCMC 算法通过模拟一条马尔可夫链，从后验分布 $p \( X divides Y \)$
中采样，从而执行贝叶斯推断；该马尔可夫链的转移核被定义为使其平稳分布等于目标后验分布
$p \( X divides Y \)$。随后，这些样本被用于刻画返回值 $r \( X \)$
的分布。从过程上看，MCMC 算法首先将隐变量初始化为某个值
$X^(\( 0 \))$，然后生成样本序列
$X^(\( 1 \)) \, dots.h \, X^(\( S \))$，其中每个
$X^(\( s \)) tilde.op q \( dot.op Y \, divides X^(\( s - 1 \)) \)$
都从一个称为转移核的概率密度中采样。反复从转移核采样会产生一条马尔可夫链，即一个随机变量序列，其中每个
$X^(\( s \))$ 只依赖于
$X^(\( s - 1 \))$。直观地，我们可以把这条马尔可夫链看作一次有偏的"随机游走"，其中在后验下概率较高的样本
$p \( X^(\( s \)) divides Y \)$ 出现得更频繁。

MCMC 的主要技术要求是转移核使后验 $p \( X divides Y \)$ 保持不变，
$ p \( X' divides Y \) = integral q \( X' divides Y \, X \) med p \( X divides Y \) med d X . $
这一条件确保如果我们采样
$X tilde.op p \( X divides Y \)$，并从转移核生成一个新样本
$X' tilde.op q \( X' divides X \, Y \)$，那么这个新样本 $X'$ 也服从
$p \( X' divides Y \)$。不变性的一个充分条件是核满足细致平衡
$ q \( X' divides Y \, X \) med p \( X divides Y \) = q \( X divides Y \, X' \) med p \( X' divides Y \) . $<eq:gibbs-detailed-balance>
在这篇导论中，我们不会深入探讨确保 MCMC
产生后验样本所需的精确技术条件；相反，我们只描述如何在对前几节中经 FOPPL
编译生成的图进行推断时应用这些算法。关于 MCMC
方法的综述，参见例如~[90]、[31] 或
[12]。

两种广泛采用的 MCMC 推断策略是
Metropolis-Hastings（MH）算法和吉布斯采样。MH
算法通过对从提议分布中得到的样本进行接受/拒绝校正，提供了一种构造满足细致平衡的核的通用方案。给定提议分布
$q \( X' divides V \)$，MH 算法在给定当前样本 $X$ 的取值的条件下，从
$q \( X' divides V \)$ 中采样一个候选样本 $X'$，然后计算接受概率
$ alpha \( X' \, X \) = min {1 \, frac(p \( Y \, X' \) q \( X divides Y \, X' \), p \( Y \, X \) q \( X' divides Y \, X \))} . $<eq:gibbs-mh-accept>
以概率 $alpha \( X' \, X \)$，我们"接受"转移 $X arrow.r X'$；以概率
$1 - alpha \( X' \, X \)$，我们"拒绝"该转移，并保留当前样本
$X arrow.r X$。
$ X' & tilde.op q \( X' divides Y \, X^(\( s - 1 \)) \) \,\
u & tilde.op upright("Uniform") \( 0 \, 1 \) & X^(\( s \)) = & cases(delim: "{", X' & u lt.eq alpha \( X' \, X^(\( s - 1 \)) \) \,, X^(\( s - 1 \)) & u > alpha \( X' \, X^(\( s - 1 \)) \) .) $
如果将式~（3.20） 与式~（3.21）
进行比较，就会发现任何满足细致平衡的提议都会以概率 1
被接受。对于不满足细致平衡的提议，MH
接受率会进行校正；它会拒绝那些被频繁提议但后验概率较低的样本，而会复制那些很少被提议但后验概率较高的样本。

尽管 MH
采样器非常通用，但未必高效；严重违反细致平衡的提议分布可能有很低的接受率。在许多推断问题中，后验分布是高维的，并且峰值非常集中。这使得联合更新所有变量变得困难，因为只要其中一个变量选得不好，整个提议就会遭到拒绝。

Gibbs 采样算法 [32]
通过每次更新一个变量，避开了与高维提议分布相关的困难。为了更新模型中的所有变量，Gibbs
采样会对各个变量 $x$ 执行一轮更新，即从所谓的全条件分布中采样：
$ q \( x divides Y \, X \) = p \( x divides Y \, X without { x } \) . $
这些更新在构造上满足细致平衡，因为
$ p \( x #h(-1em) = #h(-1em) c' divides Y \, X without { x } \) med p \( X divides Y \) & = p \( X' divides Y \) med p \( x #h(-1em) = #h(-1em) c divides Y \, X without { x } \) . $
只要我们能够提供某种机制，从每个全条件分布
$p \( x divides X without Y \, { x } \)$ 中生成样本，Gibbs
采样就能将一个高维问题替换为一系列低维问题。
在某些模型类别中，如果条件分布可以解析推导出来，这种方法尤其有效。这通常需要利用模型中的条件独立性和共轭性质。例如，在第~1.1
节的 Beta-Bernoulli 模型中，我们利用了 Beta 先验与 Bernoulli
似然共轭这一事实，推导出了精确的条件更新。

在概率编程中，我们可以在某些情况下利用共轭性，但也需要处理无法进行这些优化的情形。该问题的一种通用解决方案是采用
#emph[Metropolis-within-Gibbs] 方法，即使用 MH 更新，并通过某个提议分布
$q \( x divides Y \, X \)$ 来针对每个条件分布
$p \( x divides Y \, X without { x } \)$ 进行采样。

=== 3.4.1 计算 Metropolis-Hastings 接受率
Metropolis-within-Gibbs 采样器的一个计算瓶颈是计算式~（3.21）
中的接受率。该比率要求我们计算
$p \( Y \, X without { x } \, x #h(-1em) = #h(-1em) c' \)$ 和
$p \( Y \, X without { x } \, x #h(-1em) = #h(-1em) c \)$。在一个包含未观测变量
$X = { x_1 \, dots.h \, x_N }$ 和观测变量 $Y = { y_1 \, dots.h \, y_M }$
的模型中，这需要 $O \( N + M \)$
的计算量。当我们逐个更新每个变量时，每轮 Gibbs 扫描都必须计算 $N$
次接受率，这意味着对所有变量进行一次完整更新需要
$O \( N med \( N + M \) \)$ 的计算量。然而事实证明，如果利用对单个变量
$x$ 的更改不会改变模型中许多变量的概率这一事实，就可以避免大量此类计算。

从实现的角度来看，对于图
$\( V \, A \, cal(P) \, cal(Y) \)$，我们可以通过计算每个 $v in V$
对应的表达式 $cal(P) \( v \)$ 来得到式~（3.21）
中的接受概率。与前文一样，我们将 $V = Y union X$ 分解为观测变量集合 $Y$
和未观测变量集合 $X$。下面使用记号 $cal(X)$ 表示从变量到其取值的映射：
$ cal(X) & = \[ x_1 mapsto c_1 \, dots.h \, x_N mapsto c_N \] . $
于是，联合概率可以表示为
$ p \( Y = cal(Y) \, X = cal(X) \) = product_(v in V) upright(e v a l) \( cal(P) \( v \) \[ Y := cal(V) \, X := cal(X) \] \) . $
当我们使用核 $q \( x divides V \)$ 更新单个变量 $x$ 时，
我们提议一个新的映射 $cal(X)' = cal(X) \[ x mapsto c' \]$， 其中 $c'$
是为 $x$ 提议的候选值。 将 $x$ 的值从 $c$ 更改为 $c'$ 的接受概率
随后具有如下形式：
$ alpha \( cal(X)' \, cal(X) \) = min {1 \, frac(p \( Y = cal(Y) \, X #h(-1em) = #h(-1em) cal(X)' \) med q \( x #h(-1em) = #h(-1em) c divides Y #h(-1em) = #h(-1em) cal(Y) \, X #h(-1em) = #h(-1em) cal(X)' \), p \( Y = cal(Y) \, X #h(-1em) = #h(-1em) cal(X) \) med q \( x #h(-1em) = #h(-1em) c' divides Y #h(-1em) = #h(-1em) cal(Y) \, X #h(-1em) = #h(-1em) cal(X) \))} . $

在这个重要性比率中，任何不直接依赖于 $x$ 的变量 $v$
的条件概率都保持不变，因此会相互抵消。当 $v = x$，或者
$x in upright(p a) \( v \)$ 时，变量 $v$ 的概率依赖于
$x$。换言之，我们只需计算受 $x$ 影响的变量 $V_x$
的概率，便可以避免不必要的计算：
$ V_x := & med { v : x in upright(f r e e - v a r s) \( cal(P) \( v \) \) } \, = { x } union { v : x in upright(p a) \( v \) } \, $

这将联合概率之比的计算简化为
$ frac(p \( Y = cal(Y) \, X = cal(X)' \), p \( Y = cal(Y) \, X = cal(X) \)) = frac(product_(v in V_x) upright(e v a l) \( cal(P) \( v \) \[ Y := cal(V) \, X := cal(X)' \] \), product_(v in V_x) upright(e v a l) \( cal(P) \( v \) \[ Y := cal(V) \, X := cal(X) \] \)) $<eq:gibbs-ratio-joint>
这意味着我们可以在 $O \( \| V_x \| \)$ 时间内计算接受率，而不必花费
$O \( \| V \| \)$
时间。在概率机器学习的许多经典模型族中，例如混合模型和状态空间模型，都存在一组#emph[全局]变量（例如聚类均值），其维度不会随数据规模增大而增加；同时，每个数据点还对应一组#emph[局部]变量（例如聚类分配）。在这些模型中，我们通常可以在常数时间内计算局部变量的接受率，从而使完整
Gibbs
扫描的计算时间与数据点数量呈#emph[线性]关系，而不是二次关系，这大大提高了采样算法的可扩展性。

=== 3.4.2 选择提议分布
为了实现 Metropolis-within-Gibbs
采样器，我们需要指定某种形式的提议分布。这里使用映射 $cal(Q)$
表示提议分布，它将未观测变量映射为目标语言中的表达式：
$ cal(Q) := \[ x_1 mapsto E_1 \, dots.h \, x_N mapsto E_N \] . $
对于每个变量 $x_n$，表达式 $E_n$
定义一个分布，原则上该分布可以依赖于其他未观测变量
$X$。随后，我们可以使用这个分布生成样本，并计算正向和反向提议密度。为此，我们首先将表达式计算为一个分布：
$ d = upright(e v a l) \( cal(Q) \( x \) \[ Y := cal(Y) \, X := cal(X) \] \) . $
然后，假设我们已经实现了函数 $upright(s a m p l e)$ 和
$upright(l o g - p r o b)$，它们分别用于生成样本和计算该分布的密度函数：
$ c' & = upright(s a m p l e) \( d \) \, & q \( x = c' divides Y \, X \) = upright(l o g - p r o b) \( d \, c' \) . $

#algblock([3.1], [使用 Metropolis-Hastings 更新的 Gibbs 采样])[
#block(inset: (left: 0.0em))[#strong[全局] $V \, X \, Y \, cal(P) \, cal(Y)$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 一个有向图模型]]
#block(inset: (left: 0.0em))[#strong[全局] $cal(Q)$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 提议表达式的映射]]
#block(inset: (left: 0.0em))[#strong[函数] `accept`\($x \, cal(X)' \, cal(X)$)]
#block(inset: (left: 1.5em))[$d arrow.l upright(e v a l) \( cal(Q) \( x \) \[ Y := cal(Y) \, X := cal(X) \] \)$]
#block(inset: (left: 1.5em))[$d' arrow.l upright(e v a l) \( cal(Q) \( x \) \[ Y := cal(Y) \, X := cal(X)' \] \)$]
#block(inset: (left: 1.5em))[$log alpha arrow.l upright(l o g - p r o b) \( d' \, cal(X) \( x \) \) - upright(l o g - p r o b) \( d \, cal(X)' \( x \) \)$]
#block(inset: (left: 1.5em))[$V_x arrow.l { v : x in upright(f r e e - v a r s) \( cal(P) \( v \) \) }$]
#block(inset: (left: 1.5em))[#strong[对] $v$ ∈ $V_x$ #strong[执行]]
#block(inset: (left: 3.0em))[$log alpha arrow.l log alpha + upright(e v a l) \( cal(P) \( v \) \[ Y := cal(Y) \, X := cal(X)' \] \)$]
#block(inset: (left: 3.0em))[$log alpha arrow.l log alpha - upright(e v a l) \( cal(P) \( v \) \[ Y := cal(Y) \, X := cal(X) \] \)$]
#block(inset: (left: 1.5em))[返回 $alpha$]
#block(inset: (left: 0.0em))[#strong[函数] `gibbs-step`\($cal(X)$)]
#block(inset: (left: 1.5em))[#strong[对] $x$ ∈ $X$ #strong[执行]]
#block(inset: (left: 3.0em))[$d arrow.l mono("eval") \( cal(Q) \( x \) \[ Y := cal(Y) \, X := cal(X) \] \)$]
#block(inset: (left: 3.0em))[$cal(X)' arrow.l cal(X)$]
#block(inset: (left: 3.0em))[$cal(X)' \( x \) arrow.l mono("sample") \( d \)$]
#block(inset: (left: 3.0em))[$alpha arrow.l mono("accept") \( x \, cal(X') \, cal(X) \)$]
#block(inset: (left: 3.0em))[$u tilde.op upright("Uniform") \( 0 \, 1 \)$]
#block(inset: (left: 3.0em))[#strong[若] $u < alpha$]
#block(inset: (left: 4.5em))[$cal(X) arrow.l cal(X)'$]
#block(inset: (left: 1.5em))[返回 $cal(X)$]
#block(inset: (left: 0.0em))[#strong[函数] `gibbs`\($cal(X)^(\( 0 \)) \, S$)]
#block(inset: (left: 1.5em))[#strong[对] $s$ ∈ $1 \, dots.h \, S$ #strong[执行]]
#block(inset: (left: 3.0em))[$cal(X)^(\( s \)) arrow.l mono("gibbs-step") \( cal(X)^(\( s - 1 \)) \)$]
#block(inset: (left: 0.0em))[返回 $cal(X)^(\( 1 \)) \, dots.h cal(X)^(\( S \))$]
]

算法 3.1 给出了使用这种提议分布的 Gibbs
采样器伪代码。在该算法中，我们可以为映射 $cal(Q)$
中定义的提议分布选择多种类型。一个直接的选择是使用先验作为提议分布。

除了从先验中提出样本之外，还可以考虑范围更广的一类提议分布。例如，对于连续随机变量，一种常见选择是从以
$x$
的当前值为中心、标准差较小的高斯分布中提出样本；已有一些方案可以在采样过程中在线调节该提议分布的标准差
[63]。在这种情况下，提议分布是对称的，也就是说
$q \( x' divides x \) = q \( x divides x' \)$，因此接受概率可以简化为与式~（3.26）
相同的形式。
$ alpha \( cal(X)' \, cal(X) \) = frac(p \( Y = cal(Y) \, X = cal(X)' \), p \( Y = cal(Y) \, X = cal(X) \)) . $

=== 3.4.3 分块 Gibbs 采样
Gibbs 采样的一种扩展是对变量组执行"分块更新"，而不是逐个循环更新变量。
当两个隐变量高度相关时，这种方法可能很有优势。作为一个极端示例，考虑如下
FOPPL 程序：

#plaincode[
```clojure
(let [x₀ (sample (normal 0 1))
      x₁ (sample (normal 0 1))]
  (observe (normal (+ x₀ x₁) 0.01) 2.0))
```
]

在该程序中，我们观测到两个标准正态随机变量之和非常接近
$2.0$。如果初始化为任意一对满足 $x_0 + x_1 approx 2.0$ 的值
$\( x_0 \, x_1 \)$，那么每次更新一个随机选择的 Gibbs
采样器会很快"卡住"；在给定 $x_0$ 的条件下，我们只能对 $x_1$
做非常小的改变，反之亦然。在这类情形中，同时更新两个变量的高维分块提议分布总体上可以提高采样器的效率，尽管一般而言，为更高维分布生成高质量提议分布更加困难。

现在考虑一个提议分布，它按照 $q \( S divides V without S \)$
更新隐变量的一个子集 $S subset.eq X$。

"平凡"的提议分布选择------通过从先验
$p \( x divides upright(p a) \( x \) \)$ 中模拟来提议 $S$ 中每个随机变量
$x$ 的取值------对于本例中的
$S = { x_0 \, x_1 }$，会从各自独立的正态先验中对两个值进行采样。
尽管这种提议能够进行更大幅度的移动
（不同于前一种每次只对一个变量提出取值的提议，该提议有可能仅用一步就从例如
$\( 2.0 \, 0.0 \)$ 移动到 $\( 0.0 \, 2.0 \)$），
但采用这种朴素的块提议选择，整体性能实际上可能比采用独立提议时更差；
现在我们不再采样一个需要"接近"先前取值才能被接受的单个值，而是采样两个值，其中第二个值
$x_1$ 需要"接近"所采样的 $x_0 - 2.0$，而当 $x_0$
为负值时，这种情况极不可能发生。

要构建具有高接受率的块提议，需要考虑模型自身的结构。
一种自适应地完成此事的办法，是估计后验协方差矩阵，并用它们联合提议多个隐变量
[42]；这类似于估计后验标准差，并将其用作单变量提议中的尺度参数。

=== 3.4.4 实现考量
如上所述，有时可以解析地推导出单个变量的完全条件分布。这类情形包括所有取值来自有限集合的离散随机变量、$V_x$
中所有密度均属于指数族的许多情形，等等。可以通过对 $V_x .$
中链接函数的源代码进行模式匹配分析，利用编程语言技术识别这类机会。如果像最简单的例子那样，判定
$x$
本身服从离散分布，那么只需枚举其分布支撑集中的所有可能取值，为每个取值评分并进行归一化，然后从这一精确条件分布中采样，而无须使用
Gibbs 中的 Metropolis 算法。

推断算法的性能参差不齐，有时差异非常显著。Gibbs 中的 Metropolis-Hastings
算法有时很高效，但更多时候并非如此，除非使用智能的块提议（通常是针对特定模型定制的提议）。
这促使大量推断算法与方法不断涌现，其中一些可以直接应用于概率编程，但并非全部如此。在下一节中，我们将讨论哈密顿蒙特卡洛（HMC），它利用梯度信息来提供高效的高维块提议。

== 3.5 编译为因子图
在第~3.2 节中，我们说明了贝叶斯网络是观测随机变量 $Y$ 与未观测随机变量
$X$ 的联合概率 $p \( Y \, X \)$ 的一种表示，其中每个观测随机变量对应一个
#raw("observe") 表达式，每个未观测随机变量对应一个 #raw("sample")
表达式。给定这一表示，我们现在便可以推理采样值在以观测值为条件时的后验概率
$p \( X thin \| thin Y \)$。在第~3.2.1
节中，我们说明了可以将这一表示推广为未归一化密度
$gamma \( X \) = psi \( X \) p \( X \)$，它由一个定义先验概率
$p \( X \)$ 的有向网络和一个势项（或因子）$psi \( X \)$
组成。在本节中，我们将把 FOPPL
中的概率程序表示为因子图，这是一种完全无向的网络。我们将在第~3.6
节中使用这一表示来定义期望传播算法。

因子图根据索引集 $F$ 上的乘积，定义变量集合 $X$ 上的未归一化密度
$ gamma \( X \) & := product_(f in F) psi_f \( X_f \) \, $<eq:gamma-factor>
其中每个函数 $psi_f$ 称为一个因子，它本身是某个变量子集
$X_f subset.eq X$
上的未归一化密度。我们可以将这一模型视为一个二分图，其中包含变量节点
$X$、因子节点 $F$，以及一组无向边
$A subset.eq X times F$；这些边指明哪些变量与每个因子相关联
$ X_f := { x : \( x \, f \) in A } . $ 任何有向图模型
$\( V \, A \, cal(P) \, cal(Y) \)$ 都可以解释为一个因子图，其中每个变量
$v in V$ 对应一个因子 $f in F$。换言之，我们可以定义
$ gamma \( X \) & := product_(v in V) psi_v \( X_v \) \, $ 其中因子
$psi_v \( X_v \)$ 等价于表达式 $cal(P) \( v \)$，这些表达式计算每个变量
$v$ 的概率密度，而 $v$ 可以是观测变量，也可以是未观测变量，
$ psi_v \( X_v \) & equiv cases(delim: "{", cal(P) \( v \) \[ v := cal(Y) \( v \) \] \, & v in upright("dom") \( cal(Y) \) \,, cal(P) \( v \) \, & v in.not upright("dom") \( cal(Y) \) .) $

#figblock([3.2], [变换 $rho \, e arrow.b.double_f e'$ 的推导规则；该变换将 if
形式和原语过程调用替换为 #raw("(sample (dirac e))") 形式的表达式。])[
$ rho \, c arrow.b.double_f c #h(2em) rho \, v arrow.b.double_f v #h(2em) frac(e_1 arrow.b.double_f e'_1 #h(2em) e_2 arrow.b.double_f e'_2, rho \, #raw("(let [v e₁] e₂)") arrow.b.double_f #raw("(let [v eprime₁] eprime₂)"))\
frac(e arrow.b.double_f e', rho \, #raw("(sample e)") arrow.b.double_f #raw("(sample eprime)")) quad frac(e_1 arrow.b.double_f e'_1 #h(2em) e_2 arrow.b.double_f e'_2, rho \, #raw("(observe e₁ e₂)") arrow.b.double_f #raw("(observe e₁prime eprime₂)"))\
frac(rho \, e_i & arrow.b.double_f e'_i med med upright("对于") med i = 0 \, dots.h \, n & rho \( f \) & = #raw("(defn [v₁ … vₙ] e₀)")\
rho \, e_0 & arrow.b.double_f e'_0 & rho \( f' \) & = #raw("(defn [v₁ … vₙ] eprime₀)"), rho \, #raw("(f e₁ … eₙ)") arrow.b.double_f #raw("(fprime eprime₁ … eprimeₙ)"))\
frac(rho \, e_i arrow.b.double_f e'_i med upright("对于") med i = 1 \, dots.h \, n #h(2em) o p = #raw("if") quad upright("或") quad o p = c, rho \, #raw("(op e₁ … eₙ)") arrow.b.double_f #raw("(sample (dirac (op eprime₁ … eprimeₙ)))")) $
]

密度的因子图表示并非唯一。对于任意分解，我们都可以将两个因子 $f$ 和 $g$
合并为一个新因子 $h$
$ psi_h \( X_h \) & := psi_f \( X_f \) psi_g \( X_g \) \, & X_h := X_f union X_g . $
将因子 $f$ 和 $g$ 替换为合并后的因子 $h$
所得到的图，仍然是该密度的一种等价表示。这意味着，我们可以选择表示因子图时所采用的粒度层级。上述表示的粒度相对较低。
这里我们将考虑一种更细粒度的表示，类似于 Infer.NET 中所采用的表示
[82]。在这种表示中，每个变量仍然对应一个因子，但我们会扩充节点集合
$X$，使其中包含 FOPPL 程序中每个确定性表达式对应的一个条目
$x$。为此，我们将 定义源代码变换
$rho \, e arrow.b.double_f e'$，把每个确定性子表达式（即 if
表达式和原语过程调用）替换为如下形式的表达式 $ #raw("(sample (dirac eprime))") $ 其中
#raw("(dirac eprime)") 指密度为
$ p_(sans(d i r a c)) \( x thin \; thin c \) = I \[ x = c \] $ 的 Dirac
delta 分布。经过这一源代码变换后，我们便可以使用第~3.1
节中的规则，将变换后的程序编译为有向图模型
$\( V \, A \, cal(P) \, cal(Y) \)$。该模型等价于未变换程序的有向图模型，但为每个服从
Dirac 分布的确定性变量额外包含一个节点。

源代码变换 $rho \, e arrow.b.double_f e'$ 的推导规则比我们在第~3.1
节中写下的规则简单得多。图~3.2 展示了这些规则。前两条规则表明，常量 $c$
和变量 $v$ 不受影响。接下来的规则表明，let、sample 和 observe
形式通过变换各自的每个子表达式而得到变换，并在需要时插入确定性变量。用户定义的过程调用也以类似方式进行变换：变换每个参数
$e_1 \, dots.h \, e_n$，并变换过程体
$e_0$。到目前为止，这些规则除了说明通过变换表达式的每个子表达式来变换该表达式之外，并未做任何其他事情。需要插入服从
Dirac 分布的变量的两种情形，是 if 形式和原语过程应用。对于这些表达式形式
$e$，我们先变换其子表达式以得到变换后的表达式
$e'$，然后返回包装后的表达式 #raw("(sample (dirac e'))")。

如上所述，有向图模型总是可以解释为一个因子图，其中每个随机变量对应一个因子。为了便于下一节的讨论，我们将显式定义一种映射，把变换后程序的有向图
$\( V^(upright("dg")) \, A^(upright("dg")) \, cal(P)^(upright("dg")) \, cal(Y)^(upright("dg")) \)$
映射到因子图 $\( X \, F \, A \, Psi \)$，后者定义的密度具有公式~（3.31）
中的形式。

因子图 $\( X \, F \, A \, Psi \)$ 是一个二分图，其中 $X$
是变量节点集合，$F$ 是因子节点集合，$A$ 是变量与因子之间的无向边集合，而
$Psi$
是稍后将要介绍的因子映射。变量集合与相应有向图中的未观测变量集合（即采样形式集合）相同：
$ X := X^(upright("dg")) = V^(upright("dg")) without upright("dom") \( cal(Y)^(upright("dg")) \) . $
对于每个变量 $v in V^(upright("dg"))$，我们都有一个因子
$f in F$；这里既包括与采样表达式相对应的未观测变量
$x in X^(upright("dg"))$，也包括观测变量
$y in Y^(upright("dg"))$。我们用 $F =^(1 - 1) V^(upright("dg"))$
表示这两个集合之间存在双射关系，并用 $v_f in V$ 指代与因子 $f$
相对应的变量节点。反过来，我们用 $f_v in F$ 指代与变量节点 $v$
相对应的因子。于是，可以将边集合 $A =^(1 - 1) A^(upright("dg"))$ 定义为
$ A := { \( v \, f \) : \( v \, v_f \) in A^(upright("dg")) } . $ 映射
$Psi$ 为每个因子包含一个表达式 $Psi \( f \)$，该表达式计算该因子的势函数
$psi_f \( X_f \)$。我们根据条件密度 $cal(P)^(upright("dg")) \( v_f \)$
的相应表达式来定义 $Psi \( f \)$：
$ Psi \( f \) & := cases(delim: "{", cal(P)^(upright("dg")) \( v_f \) \[ v_f := cal(Y)^(upright("dg")) \( v_f \) \] \, & v_f in upright("dom") \( cal(Y)^(upright("dg")) \) \,, cal(P)^(upright("dg")) \( v_f \) \, & v_f in.not upright("dom") \( cal(Y)^(upright("dg")) \) .) $
这就定义了 $psi_f \( X_f \)$ 与 $Psi \( f \)$
之间通常的对应关系。注意，与每个因子 $f$ 相关联的变量集合 $X_f$ 等于
$Psi \( f \)$ 中的变量集合：
$ psi_f \( X_f \) & equiv Psi \( f \) \, & X_f & = upright(f r e e - v a r s) \( Psi \( f \) \) . $
为了便于阅读，我们在上述讨论中省略了一个技术细节。在第~3.2.2
节中，我们花了相当大的篇幅讨论部分求值技术；事实证明，这些技术对于避免图中出现虚假边是必要的，因为这些边连接了实际上条件独立的变量。在因子图的语境下，我们同样可以消去不必要的因子和变量。可以消去的因子是其表达式
$Psi \( f \)$ 形如 #raw("(pdᵢᵣₐc v c)") 或 #raw("(pdᵢᵣₐc c v)")
的因子。在这种情况下，我们移除因子 $f$ 和节点
$v$，并在所有其他势函数的表达式中替换 $v := c$。类似地，对于因子形式为
#raw("(pdᵢᵣₐc v₁ v₂)") 的所有变量，我们可以通过在所有位置替换 $v_1 := v_2$
来将其消去。

为了了解因子图与有向图有何不同，我们来看一个受 TrueSkill 模型 [43]
启发的简单例子。假设考虑两名选手之间的一场比赛，每名选手各有一个技能变量
$s_1$ 和 $s_2$。我们假设当 $\( s_1 - s_2 \) > epsilon.alt$ 时，选手 1
战胜选手 2；也就是说，选手 1 的技能比选手 2 高出某个差距
$epsilon.alt$。现在假设我们为每名选手的技能定义了先验，并观测到选手 1
战胜了选手 2。我们能否推断技能 $s_1$ 和 $s_2$
的后验？可以将这个问题转换为下面的 FOPPL 程序：

#plaincode[
```clojure
(let [s1 (sample (normal 0 1.0))
      s2 (sample (normal 0 1.0))
      delta (- s1 s2)
      epsilon 0.1
      w (> delta epsilon)
      y true]
  (observe (dirac w) y)
  [s1 s2])
```
]

这个程序与我们目前考虑过的程序不同，因为这里使用狄拉克 delta
对观测施加了一个#emph[硬]约束，这意味着该程序定义了一个未归一化密度
$ gamma \( s_1 \, s_2 \) = #scale(x: 120%, y: 120%)[\(] p_(sans("norm")) \( s_1 \; 0 \, 1 \) med p_(sans("norm")) \( s_2 \; 0 \, 1 \) #scale(x: 120%, y: 120%)[\)]^(I \[ \( s_1 - s_2 \) > epsilon.alt \]) . $
这种硬约束会给许多面向有向图模型的推断算法带来问题。例如，在 HMC
中，这会在密度函数中引入不连续性。不过，正如我们将在下一节看到的，基于消息传递的推断方法更适合处理这种形式的条件化。

将上面的程序编译为因子图后，我们得到变量集合
$X = \( s_1 \, s_2 \, delta \, w \)$ 以及势函数映射
$ Psi = mat(delim: "[", f_(s_1), mapsto #raw("(pₙₒᵣₘ s₁ 0.0 1.0)") \,; f_(s_2), mapsto #raw("(pₙₒᵣₘ s₂ 0.0 1.0)") \,; f_delta, mapsto #raw("(pdᵢᵣₐc δ (- s₁ s₂))") \,; f_w, mapsto #raw("(pdᵢᵣₐc w (> δ 0.1))") \,; f_y, mapsto #raw("(pdᵢᵣₐc true w)")) . $
注意，这里的变量 $s_1$ 和 $s_2$
也会出现在与未变换程序相对应的有向图中。确定性变量 $delta$ 和 $w$
是图~3.2 中变换的结果。由于因子 $f_y$ 将 $w$ 限制为值
#raw("true")，我们可以从因子集合中消去 $f_y$，并从变量集合中消去
$w$。由此得到一个简化图，其中 $X = \( s_1 \, s_2 \, delta \)$，势函数为
$ Psi = mat(delim: "[", f_(s_1), mapsto #raw("(pₙₒᵣₘ 0.0 1.0)") \,; f_(s_2), mapsto #raw("(pₙₒᵣₘ 0.0 1.0)") \,; f_delta, mapsto #raw("(pdᵢᵣₐc δ (- s₁ s₂))") \,; f_w, mapsto #raw("(pdᵢᵣₐc true (> δ 0.1))")) . $

总之，我们现在已经构造了一个无向图模型，其中对于所有原语操作，例如
#raw("(> v₁ v₂)") 或 #raw("(- v₁ v₂)")，都存在一个确定性变量节点
$x in X$。在下一节中，我们将看到这种表示如何帮助我们执行推断。

== 3.6 期望传播
将概率程序表示为因子图的主要优势之一是，我们可以使用消息传递算法执行推断。作为例子，我们将考虑期望传播（EP），它构成了极具影响力的概率编程系统
Infer.NET [82] 的运行时基础。

EP 考虑一个由因子图 $\( X \, F \, A \, Psi \)$ 定义的未归一化密度
$gamma \( X \)$。如上一节所述，因子图将密度定义为索引集合 $F$ 上的乘积：
$ pi \( X \) & := gamma \( X \) \/ Z^pi \, & gamma \( X \) & := product_(f in F) psi_f \( X_f \) . $
我们用分布 $q \( X \)$ 近似 $pi \( X \)$，该分布同样定义为因子上的乘积：
$ q \( X \) := 1 / Z^q product_(f in F) phi.alt_f \( X_f \) . $ EP
的目标是通过最小化 Kullback-Leibler 散度，使 $q \( X \)$ 尽可能接近
$pi \( X \)$：
$ upright(a r g m i n)_q D_(upright(K L)) (pi \( X \) thin parallel thin q \( X \)) & = upright(a r g m i n)_q integral pi \( X \) log frac(pi \( X \), q \( X \)) d X \, $<eq:ep-kl-div>
EP 算法每次更新一个因子 $phi.alt_f$，通过迭代方式最小化 KL 散度：

- 定义倾斜分布
  $ pi_f \( X \) & := gamma_f \( X \) \/ Z_f \, & gamma_f \( X \) := frac(psi_f \( X_f \), phi.alt_f \( X_f \)) q \( X \) . $<eq:ep-tilted>

- 通过最小化 KL 散度来更新因子
  $ phi.alt_f = upright(a r g m i n)_(phi.alt_f) D_(upright(K L)) (pi_f \( X \) thin parallel thin q \( X \)) . $

为了确保 KL 最小化步骤是可处理的，EP
方法依赖于指数族分布的性质。这里我们考虑 Infer.NET 中实现的 EP
变体，它假设 $q \( X \)$ 中的每个因子都具有完全分解的形式
$ phi.alt_f \( X_f \) & := product_(x in X_f) phi.alt_(f arrow.r x) \( x \) . $
我们将势函数 $phi.alt_(f arrow.r x) \( x \)$ 称为从因子 $f$ 到变量 $x$
的消息。我们假设消息具有指数形式
$ phi.alt_(f arrow.r x) \( x \) & = exp \[ lambda_(f arrow.r x)^top t \( x \) \] \, $<eq:ep-message>
其中，$lambda_(f arrow.r x)$ 是自然参数向量，$t \( x \)$
是指数族分布的充分统计量向量。于是，我们可以将边缘分布 $q \( x \)$
表示为指数族分布
$ q \( x \) & = 1 / Z_x^q product_(f : x in V_f) phi.alt_(f arrow.r x) \( x \) \,\
 & = h \( x \) exp (lambda_x t \( x \) - a \( lambda_x \)) \, $
其中，$a \( lambda_x \)$ 是该指数族的对数归一化函数，$lambda_x$
是各条消息对应参数之和
$ lambda_x = sum_(f : x in X_f) lambda_(f arrow.r x) . $<eq:ep:lambda-v>
注意，我们可以将归一化常数 $Z^q$ 表示为各变量归一化常数 $Z_x^q$ 的乘积，
$ Z^q & := product_(x in X) Z_x^q \, & Z_x^q & := integral d x med product_(f : x in X_f) phi.alt_(f arrow.r x) \( x \) \, $
其中，可以利用 $lambda_x$ 通过下式计算 $Z_x^q$
$ Z_x^q = exp (a \( lambda_x \)) = exp (a (sum_(f thin : thin x in X_f) lambda_(f arrow.r x))) . $<eq:ep-Z-q-x>
指数族分布具有许多有用的性质。其中一个性质是，充分统计量 $t \( x \)$
的期望值可以由对数归一化函数的梯度计算得到
$ nabla_(lambda_x) a \( lambda_x \) = bb(E)_(q \( x \)) \[ t \( x \) \] . $<eq:ep-expect-stat>
在 EP 的语境下，这一性质使我们能够将 KL
最小化表示为所谓的矩匹配条件。为说明这一点，我们展开 KL 散度
$ D_(upright(K L)) (pi_f \( X \) thin parallel thin q \( X \)) = log Z^q / Z_f + bb(E)_(pi_f \( X \)) [log frac(psi_f \( X_f \), phi.alt_f \( X_f \))] . $
现在，我们希望关于参数 $lambda_(f arrow.r v)$ 最小化这一 KL
散度。忽略所有不依赖于这些参数的项后，可得
$  & nabla_(lambda_(f arrow.r x)) D_(upright(K L)) (pi_f \( X \) thin parallel thin q \( X \)) =\
 & #h(2em) nabla_(lambda_(f arrow.r x)) (log Z_x^q - bb(E)_(pi_f \( X \)) \[ log phi.alt_(f arrow.r x) \( x \) \]) = 0 . $
将公式~（3.49） 中的消息 $phi.alt_(f arrow.r x) \( x \)$、公式~（3.53）
中的归一化常数 $Z_x^q \( lambda_x \)$
代入，并应用公式~（3.54），即可得到矩匹配条件
$ bb(E)_(q \( x \)) \[ t \( x \) \] & = nabla_(lambda_(f arrow.r x)) bb(E)_(pi_f \( X \)) \[ log phi.alt_(f arrow.r x) \( x \) \] \,\
 & = nabla_(lambda_(f arrow.r x)) bb(E)_(pi_f \( X \)) \[ lambda_(f arrow.r x)^top t \( x \) \] \,\
 & = bb(E)_(pi_f \( X \)) \[ t \( x \) \] . $<eq:ep-moment-match>
如果我们假设参数 $lambda_x^(*)$ 满足上述条件，那么可以利用公式~（3.51）
定义消息 $phi.alt_(f arrow.r x)$ 的更新
$ lambda_(f arrow.r x) arrow.l lambda_x^(*) - sum_(f' eq.not f thin : thin x in X_(f')) lambda_(f' arrow.r x) . $<eq:ep-lambda-proj>

#algblock([3.2], [完全分解的期望传播])[
#block(inset: (left: 0.0em))[#strong[函数] `proj`\($G \, lambda \, f$)]
#block(inset: (left: 1.5em))[$X \, F \, A \, Psi arrow.l G$]
#block(inset: (left: 1.5em))[$gamma_f \( X \) arrow.l psi_f \( X \) q \( X \) \/ phi.alt_f \( X \)$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.46）]]
#block(inset: (left: 1.5em))[$Z_f arrow.l integral d X med gamma_f \( X \)$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.58）]]
#block(inset: (left: 1.5em))[#strong[对] $X_f$ 中的每个 $x$ #strong[执行]]
#block(inset: (left: 3.0em))[$macron(t) arrow.l 1 \/ Z_f integral d X med gamma_f \( X \) t \( x \)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.60）]]
#block(inset: (left: 3.0em))[$lambda_x^(*) arrow.l mono("moment-match") \( macron(t) thin \)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.56）]]
#block(inset: (left: 3.0em))[$lambda_(f arrow.r x) arrow.l lambda_x^(*) - sum_(f' eq.not f thin : thin x in X_(f')) lambda_(f' arrow.r x)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.57）]]
#block(inset: (left: 1.5em))[返回 $lambda \, log Z_f$]
#block(inset: (left: 0.0em))[#strong[函数] `ep`\($G$)]
#block(inset: (left: 1.5em))[$X \, F \, A \, Psi arrow.l G$]
#block(inset: (left: 1.5em))[$lambda arrow.l$ $\( G \)$]
#block(inset: (left: 1.5em))[#strong[对] 中的每个 $f$ #strong[执行]]
#block(inset: (left: 3.0em))[$lambda \, log Z_f arrow.l$ $\( G \, lambda \, f \)$]
#block(inset: (left: 1.5em))[#strong[对] $X$ 中的每个 $x$ #strong[执行]]
#block(inset: (left: 3.0em))[$log Z_x^q arrow.l a \( lambda_x \)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.53）]]
#block(inset: (left: 1.5em))[$log Z^pi arrow.l sum_f log Z_f + sum_x log Z_x^q$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 公式~（3.61）]]
#block(inset: (left: 1.5em))[返回 $lambda \, log Z^pi$]
]

为了实现矩匹配步骤，我们必须求解两个积分。第一个积分用于计算归一化常数
$Z_f$。这个积分名义上是对所有变量 $X$
的积分，但我们可以将其表示为对与因子 $f$ 相关联的变量 $X_f$ 的积分，
$ Z_f = integral d X frac(psi_f \( X_f \), phi.alt_f \( X_f \)) q \( X \) & = integral d X_f med frac(psi_f \( X_f \), phi.alt_f \( X_f \)) product_(x in X_f) 1 / Z_x^q product_(f' thin : thin x in V_(f')) phi.alt_(f' arrow.r x) \( x \) \,\
 & = integral d X_f med psi_f \( X_f \) product_(x in X_f) 1 / Z_x^q phi.alt_(x arrow.r f) \( x \) . $<eq:ep-Z-f>
这里，函数 $phi.alt_(x arrow.r f) \( x \)$ 称为从变量 $v$ 到因子 $f$
的消息，其定义为
$ phi.alt_(x arrow.r f) \( x \) & := product_(x in X_f) product_(f' eq.not f thin : thin x in X_(f')) phi.alt_(f' arrow.r x) \( x \) . $
这些消息还可用于计算充分统计量所需的第二组积分
$ macron(t) = bb(E)_(pi_f \( V \)) \[ t \( v \) \] = 1 / Z_f integral d V_f med t \( x \) psi_f \( X_f \) product_(x in X_f) 1 / Z_x^q phi.alt_(x arrow.r f) \( x \) . $<eq:ep-expect-t>

算法~3.2
总结了这些计算。我们首先为每条消息初始化参数值，然后按照某种调度选择要更新的因子
$f$。对于每次更新，我们先计算 $Z_f$。随后，对于每个 $x in X_f$，计算
$macron(t)$，求出满足矩匹配条件的参数 $lambda_x^(*)$，再用这些参数更新
$lambda_(f arrow.r x)$。最后需要指出，EP 会为完整的未归一化分布
$pi \( X \) = gamma \( X \) \/ Z^pi$ 的归一化常数 $Z^pi$
给出一个近似。该近似可以由倾斜分布的归一化常数 $Z_f$ 和归一化常数
$Z_x^q$ 计算得到，
$ Z^pi tilde.eq product_(f in F) Z_f product_(x in X) Z_x^q . $<eq:ep-Z-approx>

=== 3.6.1 实现方面的考虑
在实践中将 EP 用于概率编程时，有若干重要因素需要考虑。函数
$upright(s c h e d u l e) \( G \)$
所实现的调度类型或许是最重要的设计考量。一般而言，EP
更新并不保证收敛到不动点，而如何选择接近最优的调度仍是一个开放问题。事实上，Infer.NET
[82]
的很大一部分开发工作都集中在确定用于选择这种调度的启发式方法上。

与 HMC 一样，EP 能够处理的程序类型也受到限制。要执行 EP，FOPPL
程序需要满足以下要求

- 我们需要能够为程序中的每个变量 $x$ 关联一个指数族分布。

- 对于每个因子 $f$，我们需要能够计算公式~（3.58） 中 $Z_f$ 的积分。

- 对于每条消息
  $phi.alt_(f arrow.r x) \( x \)$，我们需要能够计算公式~（3.60）
  中的充分统计量 $macron(t)$。

第一个要求相对容易满足。指数族包括高斯、伽马、离散、泊松和狄利克雷分布，涵盖了实值、正定、基数有限的离散以及基数无限的离散情形。

第二和第三个要求对程序施加了更严格的限制。为了更清楚地理解这些要求，让我们回到第~3.5
节中考察过的例子

#plaincode[
```clojure
(let [s1 (sample (normal 0 1.0))
      s2 (sample (normal 0 1.0))
      delta (- s1 s2)
      epsilon 0.1
      w (> delta epsilon)
      y true]
  (observe (dirac w) y)
  [s1 s2])
```
]

消去不必要的因子和变量后，该程序定义了一个具有变量
$X = \( s_1 \, s_2 \, delta \)$ 和如下势函数的模型
$ Psi = mat(delim: "[", f_1, mapsto #raw("(pₙₒᵣₘ 0.0 1.0)") \,; f_2, mapsto #raw("(pₙₒᵣₘ 0.0 1.0)") \,; f_3, mapsto #raw("(pdᵢᵣₐc δ (- s₁ s₂))") \,; f_4, mapsto #raw("(pdᵢᵣₐc true (> δ 0.1))")) . $
在完全分解的 EP 中，我们假设变量 $s_1$、$s_2$ 和 $d_12$
各自都具有指数族形式。这里显而易见的选择是用未归一化的高斯分布来近似每个变量，其充分统计量为
$t \( x \) = \( x^2 \, x \)$。这样，高斯边缘分布
$q \( s_1 \)$、$q \( s_2 \)$ 和 $q \( d_12 \)$
将分别近似目标密度的相应边缘分布 $pi \( s_1 \)$、$pi \( s_2 \)$ 和
$pi \( d_12 \)$。

现在，我们来考虑为了计算式~（3.58） 和式~（3.60）
中的积分，需要实现哪些操作。先从更新因子 $f_3$ 时 $Z_f$ 的积分情形开始，
$ Z_f = frac(1, Z_(s_1)^q Z_(s_2)^q Z_delta^q) integral #h(-1em) & d s_1 thin d s_2 thin d delta med I \[ delta = s_1 - s_2 \]\
 & quad phi.alt_(s_1 arrow.r f_3) \( s_1 \) phi.alt_(s_2 arrow.r f_3) \( s_2 \) phi.alt_(delta arrow.r f_3) \( delta \) . $
我们可以代入 $delta := s_1 - s_2$ 来消去 $delta$，从而得到关于 $s_1$ 和
$s_2$ 的积分
$ Z_f = frac(1, Z_(s_1)^q Z_(s_2)^q Z_delta^q) integral #h(-1em) & d s_1 thin d s_2 med phi.alt_(s_1 arrow.r f_3) \( s_1 \) phi.alt_(s_2 arrow.r f_3) \( s_2 \) phi.alt_(delta arrow.r f_3) \( s_1 - s_2 \) . $
每条消息都是未归一化的高斯分布，因此这是一个关于 3
个高斯分布乘积的积分，我们可以以闭式形式计算它。

现在考虑因子 $f_4$ 的更新情形。对于该因子，$Z_f$ 的积分形式为
$ Z_f & = 1 / Z_delta^q integral_(- oo)^oo #h(-1em) d delta med med I \[ delta > 0.1 \] med phi.alt_(delta arrow.r f_4) \( delta \) \,\
 & = 1 / Z_delta^q integral_0.1^oo #h(-1em) d delta med phi.alt_(delta arrow.r f_4) \( delta \) . $
这只是一个截断高斯分布上的积分，同样可以通过数值方法近似计算。

现在我们也可以看出，为每个原语操作引入一个因子为什么是有利的。在上述情形中，如果将因子
$f_3$ 和 $f_4$ 合并为单个因子，就会得到积分
$ Z_f = frac(1, Z_(s_1)^q Z_(s_2)^q) integral #h(-1em) & d s_1 thin d s_2 I \[ s_1 - s_2 > 0.1 \]\
 & quad phi.alt_(s_1 arrow.r f_(3 + 4)) \( s_1 \) phi.alt_(s_2 arrow.r f_(3 + 4)) \( s_2 \) . $
与涉及原子操作约束的积分相比，涉及多个确定性操作约束的积分更难自动计算。将每个确定性操作表示为单独的因子可以避免这一问题。

为了为 FOPPL 提供 EP
的完整实现，我们需要能够针对每种势类型，求解式~（3.58） 中 $Z_f$
的积分以及式~（3.60）
中充分统计量的积分。这一要求对我们能够编写的程序施加了某些限制。需要考虑的情形包括随机因子（#raw("sample")
和 #raw("observe") 表达式）以及确定性因子（if 表达式和原语过程调用）。

对于 #raw("sample") 和 #raw("observe") 表达式，势的形式分别为
$Psi \( f \) = #raw("(p v₀ v₁ … vₙ)")$ 和
$Psi \( f \) = #raw("(p c₀ v₁ … vₙ)")$。对于这些势，我们必须对密度的乘积进行积分，而一般而言，这只能在有限的情形下完成，例如共轭先验与似然配对的情形。这意味着，为消息选择的指数族需要与
#raw("sample") 和 #raw("observe") 表达式中的密度兼容。

确定性因子的形式为 #raw("(pdᵢᵣₐc v₀ E)")，其中 $E$
是一个表达式，其所有子表达式均为变量引用，

#langblock([3.1], [])[
$E : :=$ (if $v_1$ $v_2$ $v_3$) | ($c$ $v_1 dots.h v_n$)
]

对于 if 表达式 #raw("(if v₁ v₂ v₃)")，采用一种称为门（gates）的构造是有利的
[80]。这种构造将 if
块视为两个分布上的混合，并通过相应地计算关于指示变量的期望值来传播消息。

对于原语过程调用，我们需要提供积分的实现；这些实现不仅依赖于原语
$c$，还依赖于消息 $v_1$ 到 $v_n$ 所使用的指数族类型。例如，考虑表达式
#raw("(- v₁ v₂)")，那么当 $v_1$ 和 $v_2$
均为高斯分布、均为伽马分布，或者其中一个变量为高斯分布而另一个为伽马分布时，积分的实现都会有所不同。
