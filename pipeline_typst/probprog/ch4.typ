#import "template.typ": *

= 第 4 章 基于求值器的推断

在上一章中，我们的推断算法作用于概率模型的图表示，而该表示是通过编译一阶概率编程语言中的程序得到的。与任何编译步骤一样，这张图的构造是在运行推断之前预先完成的。我们将能够在编译时构造的图称为具有静态支撑集。

在许多模型中，条件依赖图是动态的，也就是说，无法在执行推断之前构造它。产生这类图的一种情形是，随机变量的数量本身在编译时未知。例如，在执行目标跟踪的模型中，我们可能不知道会出现多少个目标，也不知道它们会在视野中停留多久。我们将这类模型称为具有动态支撑集。

对于具有动态支撑集的模型，我们可以采用两种基本表示策略。一种策略是为随机变量的数量引入一个上界。例如，我们可以指定任一时刻可跟踪目标的最大数量。采用这种建模策略时，还需要额外指明任一时刻需要哪些变量。例如，如果随机变量对应于每个可能目标的位置，那么就必须引入辅助变量来表示哪些目标处于视野中。这种将随机变量"打开"和"关闭"的过程，使我们能够用静态问题来近似本质上动态的问题。

第二种策略是实现能够动态实例化随机变量的推断方法。例如，在每个时间步，推断算法可以判断视野中是否出现了新目标，然后根据需要为这些目标的位置创建随机变量。动态实例化变量的一种具体策略是，直接运行程序来生成变量的值。我们将这类策略称为基于求值的推断方法。

基于求值的方法与基于编译的方法不同，前者不要求在执行之前已知依赖图的表示。相反，这张图要么在运行时动态构建，要么根本不会被显式构造。这意味着，许多基于求值的策略可以应用于原则上能够实例化无界数量随机变量的模型。

在基于求值的方法中，我们主要改变的一点是如何处理 if
表达式。在上一章中，我们认识到 if
表达式在概率程序中需要特别考虑。我们提出的问题是，对于包含 sample 和/或
observe 表达式的 if 表达式，应当采用惰性求值还是及早求值。我们证明了
observe
表达式必须采用惰性求值，因为这些表达式会影响程序输出的后验分布。然而，对于
sample
表达式，我们可以在两种求值策略之间作出选择，因为始终可以将未使用分支中的变量视为辅助变量。由于惰性求值会使支撑集难以刻画，我们采用了及早求值策略：每个
if 表达式的两个分支都会求值，但由一个符号化的控制流谓词决定何时需要将
observe 表达式纳入似然。

在实践中，这种针对 if 表达式的及早求值策略存在局限性。我们在第 2
章中介绍的语言经过了精心设计，以确保程序始终只对有界的一组 sample 和
observe 表达式求值。因此，用 FOPPL
编写的程序可以安全地进行及早求值。要构造一种不再满足这一性质的语言非常容易。例如，如果我们只是允许函数定义递归，那么现在就可以编写如下程序

#plaincode[
```clojure
(defn sample-geometric [alpha]
  (if (= (sample (bernoulli alpha)) 1)
    1
    (+ 1 (sample-geometric p))))

(let [alpha (sample (uniform 0 1))
      k (sample-geometric alpha)]
  (observe (poisson  k) 15)
  alpha)
```
]

在这个程序中，递归函数 #raw("sample-geometric") 定义了函数式编程中与 while
循环等价的结构。在每次迭代中，该函数从伯努利分布中采样；当采样值为 1
时返回 1，当采样值为 0 时递归调用自身。对 if
表达式进行及早求值会使该程序陷入无限递归，因此我们在上一章中提出的编译策略显然无法在这里使用。这是合理的，因为表达式
#raw("(sample (bernoulli p))")
原则上可以被求值无界多次，这意味着图中的随机变量数量同样是无界的。

尽管我们无法再将上面的程序编译为静态图，但事实证明，我们仍然可以执行推断，以刻画程序输出上的后验。为此，我们依赖这样一个事实：始终可以直接运行程序（对
if
表达式使用惰性求值），从先验中生成一个样本。换言之，即使我们可能无法刻画概率程序的支撑集，仍然可以生成一个按构造必然属于该支撑集的样本。如果我们还跟踪程序中每个被求值的
observe
表达式所对应的概率，那么就可以实现使用基于求值的机制生成提议分布的采样算法。

尽管许多基于求值的方法原则上适用于具有无界数量变量的模型，但在实践中，推断这类方法时会出现一些微妙之处。因此，在本章中，我们将假定程序使用第
2 章的一阶语言形式定义，但对 if
表达式采用惰性求值策略。对于这些程序，基于求值的方法仍然更容易分析，因为我们知道存在某个有限的
sample 和 observe
表达式集合可能被求值。在下一章中，我们将讨论当概率程序可以具有无界数量的变量时出现的实现问题。

== 4.1 似然加权
最简单的基于求值的推断方法之一是似然加权，它是一种以先验作为提议分布的重要性采样。为了了解如何使用基于求值的策略实现重要性采样方法，我们首先讨论重要性采样需要执行哪些操作。随后，我们简要讨论如何为已经编译为图模型的程序实现似然加权。最后，我们将讨论如何通过反复运行程序来实现重要性采样。

=== 4.1.1 背景：重要性采样
与任何蒙特卡洛技术一样，重要性采样使用一组（加权）样本来近似后验分布
$p \( X \| Y \)$。重要性采样方法所依赖的技巧是，可以将关于
$p \( X \| Y \)$ 的期望替换为关于提议分布 $q \( X \)$
的期望；前者通常难以采样，而后者被选为易于采样的分布
$ bb(E)_(p \( X \| Y \)) \[ r \( X \) \] & = integral d X med p \( X \| Y \) r \( X \) \,\
 & = integral d X med q \( X \) frac(p \( X \| Y \), q \( X \)) r \( X \) = bb(E)_(q \( X \)) [frac(p \( X \| Y \), q \( X \)) r \( X \)] . $
只要 $p \( X \| Y \)$ 关于 $q \( X \)$
绝对连续，上述等式就成立。非正式地说，这意味着如果按照
$p \( X \| Y \)$，随机变量 $X$ 落在某个集合 $A$ 中的概率非零，那么
$q \( X \)$ 也会为 $X$ 落在同一集合中赋予非零概率。 如果我们抽取样本
$X^l tilde.op q \( X \)$，并定义重要性权重
$w^l := p \( X^l \| Y \) \/ q \( X^l \)$，那么就可以将蒙特卡洛估计表示为加权样本
${ \( w^l \, X^l \) }_(l = 1)^L$ 上的平均值，
$ bb(E)_(q \( X \)) [frac(p \( X \| Y \), q \( X \)) r \( X \)] & tilde.eq 1 / L sum_(l = 1)^L w^l r \( X^l \) . $
遗憾的是，我们无法计算重要性比值
$p \( X \| Y \) \/ q \( X \)$。这需要计算后验
$p \( X \| Y \)$，而这正是我们最初不知道如何计算的量。不过，我们能够计算联合分布
$p \( Y \, X \)$，从而可以定义一个未归一化权重，
$ W^l := frac(p \( Y \, X^l \), q \( X^l \)) = p \( Y \) med w^l . $
如果代入
$p \( X \| Y \) = p \( Y \, X \) \/ p \( Y \)$，那么就可以用未归一化权重重新表示关于
$q \( X \)$ 的期望，
$ bb(E)_(q \( X \)) [frac(p \( X \| Y \), q \( X \)) r \( X \)] & = frac(1, p \( Y \)) bb(E)_(q \( X \)) [frac(p \( Y \, X \), q \( X \)) r \( X \)] \,\
 & tilde.eq frac(1, p \( Y \)) 1 / L sum_(l = 1)^L W^l r \( X^l \) \, $<eq:is-unnormalized>
这解决了一个问题，因为未归一化权重 $W^l$
是可以直接计算的量，而归一化权重 $w^l$
则不是。然而，现在又出现了一个新问题：我们也不知道如何计算归一化常数
$p \( Y \)$。所幸，通过考虑特殊情形
$r \( X \) = 1$，我们可以使用相同的未归一化权重 $W^l$ 推导出一个对
$p \( Y \)$ 的近似，
$ p \( Y \) & = bb(E)_(q \( X \)) [frac(p \( Y \, X \), q \( X \)) 1] tilde.eq 1 / L sum_(l = 1)^L W^l . $
换言之，如果将 $hat(Z) := 1 / L sum_(l = 1)^L W^l$
定义为未归一化权重的平均值，那么 $hat(Z)$ 就是边缘似然
$p \( Y \) = bb(E) \[ hat(Z) \]$
的无偏估计。现在可以使用这一估计来近似式~（4.3） 中的归一化项，
$ bb(E)_(q \( X \)) [frac(p \( X \| Y \), q \( X \)) r \( X \)] & tilde.eq frac(1, p \( Y \)) 1 / L sum_(l = 1)^L W^l r \( X^l \) \,\
 & tilde.eq 1 / hat(Z) 1 / L sum_(l = 1)^L W^l r \( X^l \) = sum_(l = 1)^L frac(W^l, sum_k W^k) r \( X^l \) . $

总而言之，只要我们能够针对样本 $X^l tilde.op q \( X \)$ 计算联合分布
$p \( Y \, X^l \)$，就可以使用未归一化权重 $W^l$ 执行重要性采样。

额外的好处是，这项计算还会顺带得到边缘似然的估计
$hat(Z) tilde.eq p \( Y \)$。事实证明，这个数值出于许多原因都具有实际重要性，尤其是因为它能够用于贝叶斯模型比较
[107]。

似然加权是重要性采样的一种特殊情形，其中我们使用先验作为提议分布，即
$q \( X \) = p \( X \)$。这一策略之所以称为似然加权，是因为当
$X^l tilde.op p \( X \)$ 时，未归一化权重恰好等于似然：
$ W^l = frac(p \( Y \, X^l \), q \( X^l \)) = frac(p \( Y \| X^l \) p \( X^l \), p \( X^l \)) = p \( Y \| X^l \) . $

为了提高可读性，我们在这里的记号使用得 somewhat
随意。在全书中，我们始终强调 FOPPL
程序表示后验分布的边缘投影，但在上文中，我们暂时假定 FOPPL 程序表示 $X$
上的完整后验分布。将上式中的 $r \( X \)$ 理解为 $X$
的返回值投影后再重新阅读，也是完全正确且合理的。直到目前为止，我们在整部作品中略过的最重要事实是，这个后验边缘分布几乎总会被用于外层宿主程序中，以计算某个期望，例如将检验函数
$f$ 应用于返回值 $r \( X \)$
的后验分布所得到的期望。请注意，无论检验函数是什么，都有
$bb(E)_(p \( X \| Y \)) \[ f \( r \( X \) \) \] approx sum_(l = 1)^L w_k f \( r \( X^l \) \)$，这意味着
${ \( w^l \, r \( X^l \) \) }_(l = 1)^L$
是一种基于加权样本的后验边缘分布表示，可用于近似任何期望。

=== 4.1.2 基于图的实现
假设我们已按照第~3.1
节所述将程序编译为图模型。那么，可以按以下步骤实现似然加权：

- 对每个 $x in X$：从先验中采样
  $x^l tilde.op p \( x thin \| thin upright(p a) \( x \) \)$。

- 对每个 $y in Y$：计算权重
  $W_y^l = p \( y thin \| thin upright(p a) \( y \) \)$。

- 返回返回值的加权集合 $r \( X^l \)$
  $ sum_(l = 1)^L frac(W^l, sum_(k = 1)^L W^k) delta_(r \( X^l \)) \, & W^l := product_(y in Y) W_y^l . $

其中 $delta_x$ 表示以 $x$ 为中心的原子质量。

对每个 $x in X$ 从先验中采样大体上是平凡的。唯一需要确保的是，在采样 $x$
之前先采样其所有父节点
$upright(p a) \( x \)$；也就是说，我们需要按照节点的拓扑顺序遍历
$x in X$。如第~3.2 节所述，只需计算目标语言表达式
$cal(P) \( y \) \[ y := cal(Y) \( y \) \]$，并将每个
$x in upright(p a) \( y \)$ 替换为相应的采样值 $x^l$，即可得到各项
$W_y^l$。

=== 4.1.3 基于求值的实现
#algblock([4.1], [FOPPL 程序求值的基本情形。])[
#block(inset: (left: 0.0em))[#strong[全局] $rho$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 过程定义]]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[#strong[匹配] $e$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(sample d)")]
#block(inset: (left: 4.5em))[$dots.h$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 取决于具体算法]]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(observe d y)")]
#block(inset: (left: 4.5em))[$dots.h$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 取决于具体算法]]
#block(inset: (left: 3.0em))[#strong[情形] $c$]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] $v$]
#block(inset: (left: 4.5em))[返回 $ell \( v \)$, $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(let [v₁ e₁] e₀)")]
#block(inset: (left: 4.5em))[$c_1 \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[返回 `eval`\($e_0$, $sigma$, $ell \[ v_1 mapsto c_1 \]$)]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(if e₁ e₂ e₃)")]
#block(inset: (left: 4.5em))[$e'_1 \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[若] $e'_1$]
#block(inset: (left: 6.0em))[返回 `eval`\($e_2$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[否则]]
#block(inset: (left: 6.0em))[返回 `eval`\($e_3$, $sigma$, $ell$)]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(e₀ e₁ … eₙ)")]
#block(inset: (left: 4.5em))[#strong[对] $i$ ∈ $1 \, dots.h \, n$ #strong[执行]]
#block(inset: (left: 6.0em))[$c_i \, sigma arrow.l$ `eval`\($e_i$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[匹配] $e_0$]
#block(inset: (left: 6.0em))[#strong[情形] $f$]
#block(inset: (left: 7.5em))[$\( v_1 \, dots.h \, v_n \) \, e'_0 arrow.l rho \( f \)$]
#block(inset: (left: 7.5em))[返回 `eval`\($e'_0$, $sigma$, $ell \[ v_1 mapsto c_1 \, dots.h \, v_n mapsto c_n \]$)]
#block(inset: (left: 6.0em))[#strong[情形] $c$]
#block(inset: (left: 7.5em))[返回 $c \( c_1 \, dots.h \, c_n \)$, $sigma$]
#v(0.25em)
常量 $c$ 原样返回。符号 $v$ 返回局部环境 $ell$ 中的一个常量。在计算
#raw("let") 形式或过程 $f$ 的主体 $e_0$ 时，自由变量绑定在 $ell$ 中。
#raw("if") 表达式采用惰性求值。#raw("sample") 和 #raw("observe") 情形取决于
具体算法。
]

那么，如何使用基于求值的策略实现同一个算法呢？这种实现的基本思想是，只需运行程序即可生成样本。更准确地说，每当遇到表达式
#raw("(sample d)") 时，我们就采样一个值
$x tilde.op d$。根据定义，这将生成来自先验的样本。随后，我们可以将似然的计算作为运行程序的副作用来完成。为此，我们初始化一个状态变量
$sigma$，其中仅包含一项
$log W = 0$，用于记录未归一化重要性权重的对数。每当遇到表达式
#raw("(observe d y)") 时，我们就计算对数似然 $log p_d \( y \)$，并将权重对数更新为
$log W arrow.l log W + log p_d \( y \)$，从而确保执行结束时
$log W = log p \( Y \| X \)$。

为了更形式化地定义这一方法，我们先明确"运行"程序的含义。在第 2
章中，我们将 FOPPL 中的程序 $q$ 定义为

#plaincode[
```clojure
  q ::= e | (defn f [x₁ … xₙ] e) q
```
]

在这个定义中，程序是一个单独的表达式 $e$，其求值结果为返回值
$r$；在该表达式之前，可以选择性地包含一个或多个过程定义，供程序使用。我们的语言包含八种表达式类型：

#plaincode[
```clojure
  e ::= c | v | (let [v e₁] e₂) |  (if e₁ e₂ e₃)
     | (f e₁ … eₙ) | (c e₁ … eₙ)
     | (sample e) | (observe e₁ e₂)
```
]

这里，我们用 $c$ 表示语言中的常量或原语运算，用 $v$ 表示程序变量，用 $f$
表示用户定义的过程。

为了"运行"一个 FOPPL 程序，我们将定义一个函数，把表达式 $e$ 求值为值
$c$。可以递归地定义这个函数；如果要计算表达式
#raw("(+ (* 2 3) (* 4 5))")，那么首先要递归计算子表达式 #raw("(* 2 3)") 和
#raw("(* 4 5)")。随后得到值 #raw("6") 和 #raw("20")，再用它们执行函数调用
#raw("(+ 6 20)")。只要我们的求值函数知道如何递归计算上述八种表达式形式，就可以用它计算用
FOPPL 编写的任何程序。

算法~4.1 给出了函数 $upright(e v a l) \( e \, sigma \, ell \)$
的伪代码，该函数实现了 FOPPL 中每一种非概率表达式形式的求值（也就是除
sample 和 observe 之外的所有形式）。

该函数的参数包括表达式 $e$、推断状态变量的映射 $sigma$
以及局部变量的映射 $ell$，我们将后者称为局部环境。映射 $sigma$
可用于存储推断所需的变量，这些变量是计算过程中产生的副作用。映射 $ell$
保存 let 形式和过程调用中绑定的局部变量。与第~3.1
节一样，我们还假设存在一个映射 $rho$，并将其称为全局环境。对于每个过程
$f$，全局环境保存一个二元组
$rho \( f \) = \( \[ v_1 \, dots.h \, v_n \] \, e_0 \)$，其中包含该过程的参数变量及其主体。

在函数 $upright(e v a l) \( e \, sigma \, ell \)$ 中，我们使用
#strong[match] 语句将表达式 $e$ 与 6 种非概率表达式形式逐一进行模式匹配
[136]。这些形式的求值方式如下：

- 常量值 $c$ 原样返回。

- 对于程序变量 $v$，求值器返回存储在局部环境中的值 $ell \( v \)$。

- 对于 let 形式 #raw("(let [v₁ e₁] e₀)")，我们首先计算 $e_1$ 得到值
  $c_1$。然后在扩展后的环境 $ell \[ v_1 mapsto c_1 \]$ 中计算主体
  $e_0$。这保证了 $e_0$ 中对 $v_1$ 的每次引用都会求得 $c_1$。

- 对于 if 形式 #raw("(if e₁ e₂ e₃)")，我们首先将谓词 $e_1$ 求值为值 $c_1$。如果
  $c_1$ 在逻辑上为真，就计算结果分支的表达式 $e_2$；否则计算备选分支
  $e_3$。由于我们只计算两个分支中的一个，因此这实现了 if
  表达式的#emph[惰性求值策略]。

- 对于过程调用 #raw("(f e₁ … eₙ)")，我们首先将每个参数求值为
  $c_1 \, dots.h \, c_n$。然后从全局环境 $rho$ 中取得参数列表
  $\[ v_1 \, dots.h \, v_n \]$ 和过程主体 $e_0$。与 let
  形式一样，随后在扩展后的环境
  $ell \[ v_1 mapsto c_1 \, dots.h \, v_n mapsto c_n \]$ 中计算主体
  $e_0$。

- 对于原语调用 #raw("(c₀ e₁ … eₙ)")，我们同样先将每个参数求值为
  $c_1 \, dots.h \, c_n$。我们假设原语 $c_0$ 是一个可以在实现
  $upright(e v a l)$ 的语言中调用的函数。因此，该表达式的值就是函数调用
  $c_0 \( c_1 \, dots.h \, c_n \)$ 的值。

考虑到这个函数能够计算我们的一阶语言中的任何非概率程序，算法~4.1
中的伪代码可谓极其简洁。当然，我们隐藏了一些复杂性。每个情形都要与特定的表达式模板进行匹配。实现这些匹配操作可能需要一些额外代码。尽管如此，包括解析器在内，你也可以用大约
100 行 Python 编写自己的 LISP 解释器 [93]。

现在我们已经形式化了非概率表达式的求值方式，接下来还需要定义 sample 和
observe
形式的求值。如前文从高层角度所述，这些求值规则取决于具体算法。对于似然加权，我们希望在计算
sample 表达式时从先验中采样，并在计算 observe
表达式时更新重要性权重。算法~4.2
给出了这些操作的一种实现伪代码。我们假设存在变量
$log W$，用于保存重要性权重的对数。

采样和观测现在实现如下：

- 对于采样形式 #raw("(sample e)")，我们首先对分布参数 $e$ 求值，得到分布值
  $d$。然后调用
  $upright(s a m p l e) \( d \)$，从该分布中生成一个样本。这里的
  是语言中实现求值器的一个函数，它需要能够为 FOPPL
  中的每种分布类型生成样本（换言之，可以把
  看作每种分布对象都必须具备的方法）。

- 对于观测形式 #raw("(observe e₁ e₂)")，我们首先将参数 $e_1$ 求值为分布
  $d_1$，并将参数 $e_2$ 求值为值 $c_2$。然后，通过加上
  $upright(l o g - p r o b) \( d_1 \, c_2 \)$
  来更新存储在推断状态中的变量 $sigma \( log W \)$，其中
  $upright(l o g - p r o b) \( d_1 \, c_2 \)$ 是 $c_2$ 在分布 $d_1$
  下的对数似然。最后， 我们返回 $c_2$。类似地，函数
  $upright(l o g - p r o b)$ 需要能够计算 FOPPL
  中每种分布类型的对数概率密度。

给定一个带有过程定义 $rho$ 和主体 $e$ 的程序，似然加权算法从初始状态
$sigma arrow.l \[ log W arrow.r 0 \]$
出发，反复对程序求值。对于每次执行，它都会返回值 $r^l$ 和最终的对数权重
$sigma \( log W^l \)$。

总而言之，我们现在已经定义了一种基于求值的推断算法，它普遍适用于用 FOPPL
编写的概率程序。该算法只需反复运行程序，便能生成一系列加权样本。与上一章定义的算法不同，该算法不需要显式表示变量之间条件依赖关系的图。事实上，这种似然加权的实现甚至不会跟踪程序计算了多少条采样语句和观测语句。相反，它会按需从先验中采样，并在计算观测表达式时累加对数概率。

#algblock([4.2], [基于求值的似然加权])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 程序的过程定义与主体]]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[#strong[匹配] $e$]
#block(inset: (left: 3.0em))[#strong[情形] $#raw("(sample") med e #raw(")")$]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[返回 `sample`\($d$), $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] $#raw("(observe") med e_1 med e_2#raw(")")$]
#block(inset: (left: 4.5em))[$d_1 \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$c_2 \, sigma arrow.l$ `eval`\($e_2$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$sigma \( log W \) arrow.l sigma \( log W \) +$ `log-prob`\($d_1$, $c_2$)]
#block(inset: (left: 4.5em))[返回 $c_2$, $sigma$]
#block(inset: (left: 3.0em))[$dots.h$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 基础情形（与算法 4.1 相同）]]
#block(inset: (left: 0.0em))[#strong[函数] `likelihood-weighting`\($L$)]
#block(inset: (left: 1.5em))[$sigma arrow.l \[ log W mapsto 0 \]$]
#block(inset: (left: 1.5em))[#strong[对] $l$ in $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 初始化状态]]
#block(inset: (left: 3.0em))[$r^l \, sigma^l arrow.l$ `eval`\($e$, $sigma$, \[ \])]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 运行程序]]
#block(inset: (left: 3.0em))[$log W^l arrow.l sigma \( log W \)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 存储对数权重]]
#block(inset: (left: 1.5em))[返回 $\( \( r^1 \, log W^1 \) \, dots.h \, \( r^L \, log W^L \) \)$]
]

==== 4.1.3.1 旁注 1：求值规则与推断规则之间的关系
为了对表达式 $e$
求值，我们首先计算其子表达式的值，然后根据这些子表达式的值计算该表达式本身的值。在第~3.1
节中，为翻译定义推断规则时，我们隐式地遵循了同样的模式。例如，翻译原语调用的规则是
$ frac(rho \, thin phi.alt \, thin e_i arrow.b.double G_i \, thin E_i upright(" for all ") 1 lt.eq i lt.eq n, rho \, thin phi.alt \, thin #raw("(f e₁… eₙ)") arrow.b.double G_1 xor dots.h xor G_n \, thin #raw("(c E₁… Eₙ)")) $
该规则表明，如果我们要实现函数 $upright(t r a n s l a t e)$，那么当 $e$
的形式为 #raw("(f e₁ … eₙ)")
时，$upright(t r a n s l a t e) \( rho \, phi.alt \, e \)$
应当执行以下步骤：

- 对每个子表达式 $e_1 \, dots.h \, e_n$ 递归调用
  $upright(t r a n s l a t e) \( rho \, phi.alt \, e_i \)$，得到一对
  $G_i \, E_i$。

- 合并图 $G arrow.l G_1 xor dots.h xor G_n$

- 构造表达式 $E arrow.l #raw("(c E₁… Eₙ)")$

- 返回这一对 $G \, E$

换言之，推断规则不仅形式化地规定了翻译应当如何进行，也为我们如何针对每种表达式类型实现递归的
操作提供了具体方案。

这种相似性并非巧合。事实上，推断规则通常用于规定编程语言的大步语义，即根据子表达式的值来定义每个表达式的值。类似地，我们也可以使用推断规则来定义基于求值的似然加权方法。这些推断规则如图~4.1
所示。

#figblock([4.1], [似然加权的大步语义。这些规则定义了一个求值操作
$rho \, ell \, e arrow.b.double c \, l$，其中 $rho$ 和 $ell$
分别指全局环境和局部环境，$ell$ 指局部环境，$e$ 是表达式，$c$
是该表达式的值，$l$ 是其对数似然。])[
$ rho \, ell \, c arrow.b.double c \, 0 quad frac(ell \( v \) = c, rho \, ell \, v arrow.b.double c) quad frac(rho \, ell \, e_1 arrow.b.double c_1 \, l_1 quad rho \, ell xor \[ v_1 mapsto c_1 \] \, e_0 arrow.b.double c_0 \, l_0, rho \, ell \, #raw("(let [v₁ e₁] e₀)") arrow.b.double c_0 \, l_0 + l_1) $
]

==== 4.1.3.2 旁注 2：副作用与引用透明性
算法 4.2 中的实现突出了采样形式和观测形式相对于 FOPPL
中非概率表达式类型的一个根本区别。如果不在语法中包含采样和观测，那么我们的一阶语言不仅是确定性的，而且在函数式意义上也是纯粹的。在纯函数式语言中不存在副作用。这意味着每个表达式
$e$
始终都会计算出相同的值。其推论是，程序中的任何表达式都可以替换为相应的值，而不会影响程序其余部分的行为。我们将具有这一性质的表达式称为引用透明的，将不具有这一性质的表达式称为引用不透明的。

一旦将采样和观测纳入语言，我们的语言在函数式意义上就不再纯粹，因为并非所有表达式都是引用透明的。在算法
4.2
的实现中，采样表达式并不总是计算出相同的值，因此它是引用不透明的。进一步来说，任何包含采样形式作为子表达式的表达式也都是不透明的。只要
$e_2$ 是引用透明的，观测表达式 #raw("(observe e₁ e₂)") 始终会计算出与 $e_2$
相同的值。然而，观测表达式具有副作用：它们会递增存储在推断状态
$sigma \( log W \)$ 中的对数权重。如果将观测形式 #raw("(observe e₁ e₂)")
替换为其观测值对应的表达式
$e_2$，那么从先验中采样时，程序仍然会在返回值上产生相同的分布，但每次执行后的对数权重
$sigma \( log W \)$ 都会是 0。

引用透明表达式与引用不透明表达式之间的区别，也隐式地出现在第 3.1
节的编译过程中。在那里，我们将一个不透明程序翻译为一组用于表示条件概率的目标语言表达式，而这些表达式是引用透明的。在这些目标语言表达式中，每个对应于采样或观测的子表达式都被替换为一个自由变量
$v$。如果一个翻译后的表达式不含自由变量，那么原来的未翻译表达式就是引用透明的。在第~3.2.2
节中，我们隐式地利用了这一性质，将所有不含自由变量的目标语言表达式替换为它们的值。在第~3.1
节中，我们也依赖这一性质来确保观测形式 #raw("(observe e₁ e₂)") 的观测值 $e_2$
始终是一个引用透明的表达式。

== 4.2 Metropolis-Hastings 算法
在上一节中，我们利用求值从程序先验中生成样本，同时将这些样本对应的似然作为计算的副作用加以累积。我们可以用同样的策略来定义马尔可夫链蒙特卡洛（MCMC）算法。我们已经在第
3.4
节讨论过一种这样的算法，即吉布斯采样。该算法隐式地依赖于这样一个事实：我们能够将概率程序表示为静态图模型。它显式利用条件依赖图来确定计算接受率所需的最少变量集合。

Metropolis-Hastings（MH）方法（我们在第~3.4
节中也提到过）通过按照以下伪算法接受或拒绝新提出的样本，生成程序返回值
$r \( X \)^1 \, dots.h \, r \( X \)^S$ 的马尔可夫链。

- 初始化当前样本 $X$。返回 $X^1 arrow.l X$。

- 对于之后的每个样本 $s = 2 \, dots.h \, S$

  - 生成提议 $X' tilde.op q \( X' thin \| thin X \)$

  - 计算接受率
    $ alpha = frac(p \( Y' \, X' \) q \( X thin \| thin X' \), p \( Y \, X \) q \( X' thin \| thin X \)) $<eq:mh-accept>

  - 以概率 $upright("max") \( 1 \, alpha \)$ 将当前样本更新为
    $X arrow.l X'$，否则保持 $X arrow.l X$。返回
    $X^(upright("s")) arrow.l X$。

MH
采样器的基于求值的实现需要完成两件事。它必须能够运行程序，以先前求值的采样表达式的值
$cal(X)$ 为条件生成提议。其次，我们必须能够以副作用的形式计算接受率
$alpha$。

#algblock([4.3], [基于求值的 Metropolis-Hastings，其独立提议来自先验。])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 与算法 4.2 相同]]
#block(inset: (left: 0.0em))[#strong[函数] `independent-mh`\($S$)]
#block(inset: (left: 1.5em))[$sigma arrow.l \[ log W mapsto 0 \]$]
#block(inset: (left: 1.5em))[$r arrow.l$ `eval`\($e$, $sigma$, $\[ thin \]$)]
#block(inset: (left: 1.5em))[$log W arrow.l log W$]
#block(inset: (left: 1.5em))[#strong[对] $s$ ∈ $1 \, dots.h \, S$ #strong[执行]]
#block(inset: (left: 3.0em))[$r' \, sigma' arrow.l$ `eval`\($e$, $sigma$, $\[ thin \]$)]
#block(inset: (left: 3.0em))[$log W' arrow.l sigma' \( log W \)$]
#block(inset: (left: 3.0em))[$alpha arrow.l W' \/ W$]
#block(inset: (left: 3.0em))[$u tilde.op mono("uniform-continuous") \( 0 \, 1 \)$]
#block(inset: (left: 3.0em))[#strong[若] $u < alpha$]
#block(inset: (left: 4.5em))[$r \, log W arrow.l r' \, log W'$]
#block(inset: (left: 3.0em))[$r^s arrow.l r$]
#block(inset: (left: 1.5em))[返回 $\( r^1 \, dots.h \, r^S \)$]
]

我们先考虑该算法的一个简化版本。假设我们定义
$q \( X' \| X \) = p \( X' \)$。换言之，在每一步中，我们都从程序先验生成样本
$X' tilde.op p \( X \)$，该样本独立于先前的样本
$X$。我们已经知道，只需运行程序即可生成这些样本。此时接受率简化为：
$ alpha = frac(p \( Y' \, X' \) q \( X thin \| thin X' \), p \( Y \, X \) q \( X' thin \| thin X \)) = frac(p \( Y' thin \| thin X' \) p \( X' \) p \( X \), p \( Y thin \| thin X \) p \( X \) p \( X' \)) = frac(p \( Y' thin \| thin X' \), p \( Y thin \| thin X \)) $
换言之，当我们从先验提出样本时，接受率就是似然之比。由于我们的似然加权算法会以副作用的形式计算
$sigma \( log W \) = log p \( Y divides X \)$，因此可以复用算法~4.2
中的求值器，只需将接受率计算为 $W' \/ W$，其中 $W' = p \( Y' \| X' \)$
是提议的似然，而 $W = p \( Y \| X \)$
是与先前样本相关联的似然。该实现的伪代码如算法~4.3 所示。

=== 4.2.1 单点提议
算法~4.3 如此简单，是因为我们避开了更一般的 MH
算法中的困难操作：为了生成提议，我们必须以与先前样本相关联的值为条件运行程序，从而生成样本
$X' tilde.op q \( X' \| X \)$。为了计算接受率，我们必须计算反向提议
$q \( X \| X' \)$ 的概率。这两项操作都因以下事实而变得复杂：$X$ 和 $X'$
可能对应于程序中不同的采样表达式子集。为了说明这一点，让我们再看一遍例~程序
3.5，该例是我们在第~3.1 节中介绍的。

#plaincode[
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

在第~3.1 节中，我们会将该模型编译为一个贝叶斯网络，其中包含三个隐变量
$X = { mu_0 \, mu_1 \, z }$ 和一个观测变量
$Y = { y }$。在本节中，我们惰性地求值 if 表达式，这意味着我们只会采样
$mu_1$（当 $z = 1$ 时）或 $mu_0$（当 $z = 0$
时），而不会同时采样二者。这引入了一个复杂问题：当我们在提议中将 $z = 0$
更新为 $z = 1$ 时会发生什么？此时意味着 $X$ 包含变量
$mu_0$，但该变量对于 $X'$ 并没有定义。反过来，$X'$ 需要为变量 $mu_1$
实例化一个值，而该变量在 $X$ 中并未定义。

为了定义一种基于求值的提议构造算法， 我们将构造一个映射
$sigma \( cal(X) \)$，使得 $cal(X) \( x \)$ 表示变量 $x$
的值。为了计算接受率，我们同样会构造一个映射
$sigma \( log cal(P) \)$。第~3.1 节包含一个目标语言表达式
$log cal(P) \( v \)$，其求值结果为每个变量 $v in X union Y$
的密度。在基于求值的算法中，我们将为每个采样表达式 #raw("(sample d)")
存储对数密度
$ sigma \( log cal(P) \( x \) \) = upright(l o g - p r o b) \( d \, cal(X) \( x \) \) . $
并为每个观测表达式 #raw("(observe d c)") 存储对数密度
$ sigma \( log cal(P) \( y \) \) = upright(l o g - p r o b) \( d \, c \) $
。

有了这一记号，我们就可以定义概率编程系统中最常用的基于求值的提议：单点
Metropolis-Hastings 更新。在该算法中，我们改变一个变量 $x_0$
的值，并尽可能保持其他变量的值不变。为此，我们从程序先验中采样
$x_0$，同时也采样所有变量
$x in.not upright(d o m) \( cal(X) \)$。对于所有其他变量，我们复用值
$cal(X) \( x \)$。这一策略可以概括为以下伪算法：

- 从当前样本中随机选取一个变量 $x_0 in upright(d o m) \( cal(X) \)$。

- 通过重新运行程序构造提议 $cal(X)' \, cal(P)'$：

  - 对于变量为 $x$ 的表达式 #raw("(sample d)")：

    - 如果 $x = x_0$，或 $x in.not upright(d o m) \( cal(X) \)$，则采样
      $cal(X)' \( x \) tilde.op d$。 \
      否则，复用值 $cal(X)' \( x \) arrow.l cal(X) \( x \)$。

    - 计算概率
      $cal(P)' \( x \) arrow.l upright(p r o b) \( d \, cal(X)' \( x \) \)$。

  - 对于变量为 $y$ 的表达式 #raw("(observe d c)")：

    - 计算概率 $cal(P)' \( y \) arrow.l upright(p r o b) \( d \, c \)$

#algblock([4.4], [单点提议的接受率])[
#block(inset: (left: 0.0em))[#strong[函数] `accept`\($x_0 \, cal(X)' \, cal(X) \, log cal(P)' \, log cal(P)$)]
#block(inset: (left: 1.5em))[$X' ""^(upright("sampled")) arrow.l { x_0 } union \( upright(d o m) \( cal(X)' \) without upright(d o m) \( cal(X) \) \)$]
#block(inset: (left: 1.5em))[$X^(upright("sampled")) arrow.l { x_0 } union \( upright(d o m) \( cal(X) \) without upright(d o m) \( cal(X)' \) \)$]
#block(inset: (left: 1.5em))[$log alpha arrow.l log \| upright(d o m) \( cal(X) \) \| - log \| upright(d o m) \( cal(X)' \) \|$]
#block(inset: (left: 1.5em))[#strong[对] $v med in med upright(d o m) \( log cal(P)' \) without X' ""^(upright("sampled"))$ #strong[执行]]
#block(inset: (left: 3.0em))[$log alpha arrow.l log alpha + log cal(P)' \( v \)$]
#block(inset: (left: 1.5em))[#strong[对] $v med in med upright(d o m) \( log cal(P) \) without X^(upright("sampled"))$ #strong[执行]]
#block(inset: (left: 3.0em))[$log alpha arrow.l log alpha - log cal(P) \( v \)$]
#block(inset: (left: 1.5em))[返回 $alpha$]
]

这种提议策略的便利之处在于，计算接受率 $alpha$
变得相对容易。为了计算该比率，我们将式~（4.8） 中的各项重新排列为 $X'$
的概率之比与 $X$ 的概率之比：
$ alpha & = frac(p \( Y' \, X' \) q \( X \| X' \), p \( Y \, X \) q \( X' \| X \))\
 & = frac(p \( Y' \, X' \), q \( X' \| X \, x_0 \)) frac(q \( X \| X' \, x_0 \), p \( Y \, X \)) frac(q \( x_0 \| X' \), q \( x_0 \| X \)) . $
这里，比率 $q \( x_0 \| X' \) \/ q \( x_0 \| X \)$
考虑了选择初始位置的相对概率。由于 $x_0$ 是随机选择的，因此该比率为
$ frac(q \( x_0 \| X' \), q \( x_0 \| X \)) = frac(\| X \|, \| X' \|) . $
现在，我们可以用概率 $cal(P)'$ 表示比率
$p \( Y' \, X' \) \/ q \( X' \| X \, x_0 \)$。联合概率就是如下乘积
$ p \( Y' \, X' \) = p \( Y' \| X' \) p \( X' \) = product_(y in Y') cal(P)' \( y \) product_(x in X') cal(P)' \( x \) \, $
其中 $X' = upright(d o m) \( cal(X)' \)$ 且
$Y' = upright(d o m) \( cal(P)' \) without X'$。

为了计算概率 $q \( X' \| X \, x_0 \)$，我们将变量集合
$X' = X' ""^(upright("sampled")) union X' ""^(upright("reused"))$
分解为采样变量集合 $X' ""^(upright("sampled"))$ 和复用变量集合
$X' ""^(upright("reused"))$。根据上述规则，采样变量集合为
$ X' ""^(upright("sampled")) = { x_0 } union \( upright(d o m) \( cal(X)' \) without upright(d o m) \( cal(X) \) \) . $
由于 $X' ""^(upright("sampled"))$
中的所有变量都是从程序先验中采样的，因此提议概率为
$ q \( X' \| X \, x_0 \) = product_(x in X' ""^(upright("sampled"))) cal(P)' \( x \) . $
由于先验与提议中的某些项相互抵消，比率
$p \( Y' \, X' \) \/ q \( X' \| X \, x_0 \)$ 简化为
$ frac(p \( Y' \, X' \), q \( X' \| X \, x_0 \)) & = product_(y in Y') cal(P)' \( y \) product_(x in X' ""^(upright("reused"))) cal(P)' \( x \) $
对于反向转移，我们可以通过以下事实定义比率
$p \( Y \, X \) \/ q \( X \| X' \, x_0 \)$：该转移需要从先验中采样一组变量
$X^(upright("sampled"))$，同时复用另一组变量 $X^(upright("reused"))$
$ frac(p \( Y \, X \), q \( X \| X \, x_0 \)) & = product_(y in cal(Y)) cal(P) \( y \) product_(x in X^(upright("reused"))) cal(P) \( x \) . $
这里，根据定义，反向转移的复用变量集合 $X^(upright("reused"))$
与正向转移的复用变量集合 $X' ""^(upright("reused"))$ 相同，
$ X' ""^(upright("reused")) = \( upright(d o m) \( cal(X)' \) without upright(d o m) \( cal(X) \) \) without { x_0 } = X^(upright("reused")) . $
将所有项合并起来，接受率为：
$ alpha = frac(\| upright(d o m) \( cal(X) \) \|, \| upright(d o m) \( cal(X)' \) \|) frac(product_(y in cal(Y)) cal(P)' \( y \) product_(x in X' ""^(upright("reused"))) cal(P)' \( x \), product_(y in cal(Y)) cal(P) \( y \) product_(x in X^(upright("reused"))) cal(P) \( x \)) . $<eq:lmh-accept>

如果考察上面的各项，就会发现，单点提议的接受率是独立提议接受率的一种推广。使用独立提议时，我们可以用似然权重
$W' = p \( Y' \, X' \) \/ q \( X' \) = p \( Y' thin \| thin X' \)$
来表示接受率 $alpha = W' \/ W$。在单点提议中，我们将保留的变量
$X' ""^(upright("reused")) = X^(upright("reused"))$
视为观测变量。换言之，可以定义
$ W' = frac(p \( Y' \, X' \), q \( X' \| X \, x_0 \)) . $

==== 4.2.1.1 地址化变换
#figblock([4.2], [FOPPL 程序的地址化变换。])[
$ rho \, c arrow.b.double_alpha c #h(2em) rho \, v arrow.b.double_alpha v #h(2em) frac(rho \, e_1 arrow.b.double_alpha e'_1 quad rho \, e_0 arrow.b.double_alpha e'_0, rho \, #raw("(let [v₁ e₁] e₀)") arrow.b.double_alpha #raw("(let [v₁ eprime₁] eprime₀)")) $
]

在定义式~（4.21）中的接受率时，我们 tacitly 假定可以为每个 sample 或
observe 表达式关联一个变量 $x$ 或
$y$。这个假设本身并不奇怪，因为我们在第~3.1节中正是这样做的：在编译图模型时，我们为每个
sample 和 observe 表达式分配了一个唯一变量
$v$。在基于求值的方法中，这种用于标识 sample 或 observe
表达式的唯一标识符通常称为地址。

如有需要，可以在运行时动态构造唯一地址。我们将在第~6章第~6.2节中回到这个问题。对于
FOPPL
中的程序，可以使用一种源代码变换来创建地址，这种变换与我们在第~3.1节中定义的变换类似，但要简单得多。在该变换中，我们将所有形如
#raw("(sample e)") 的表达式替换为形如 #raw("(sample v e)") 的表达式，其中 $v$
是新创建的变量。类似地，我们将 #raw("(observe e₁ e₂)") 替换为
#raw("(observe v e₁ e₂)")。图~4.2定义了这一翻译
$rho \, e arrow.b.double_alpha e'$。与第~3.1节中一样，该翻译接受函数定义映射
$rho \, e$，并返回变换后的表达式 $e'$，其中所有 sample 和 observe
表达式都已插入地址。

==== 4.2.1.2 求值提议
#algblock([4.5], [单点提议的求值器])[
#block(inset: (left: 0.0em))[#strong[全局] $rho$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[#strong[匹配] $e$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(sample v e)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[若] $v in upright(d o m) \( sigma \( cal(C) \) \) without { sigma \( x_0 \) }$]
#block(inset: (left: 6.0em))[$c \, arrow.l sigma \( cal(C) \( v \) \)$]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 保留先前的值]]
#block(inset: (left: 4.5em))[#strong[否则]]
#block(inset: (left: 6.0em))[$c arrow.l$ `sample`\($d$)]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 采样新值]]
#block(inset: (left: 4.5em))[$sigma \( cal(X) \( v \) \) arrow.l c$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 存储值]]
#block(inset: (left: 4.5em))[$sigma \( log cal(P) \( v \) \) arrow.l mono("log-prob") \( d \, c \)$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 存储对数密度]]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(observe v e₁ e₂)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$c \, sigma arrow.l$ `eval`\($e_2$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$sigma \( log cal(P) \( v \) \) arrow.l mono("log-prob") \( d \, c \)$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 存储对数密度]]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[$dots.h$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 基本情形（如算法 4.1 所示）]]
]

#algblock([4.6], [单点 Metropolis Hastings 算法])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 如算法~4.5所示]]
#block(inset: (left: 0.0em))[#strong[函数] `accept`\($x_0 \, cal(X)' \, cal(X) \, log cal(P)' \, log cal(P)$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 如算法~4.4所示]]
#block(inset: (left: 0.0em))[#strong[函数] `single-site-mh`\($S$)]
#block(inset: (left: 1.5em))[$sigma_0 arrow.l \[ x_0 arrow.l #raw("nil") \, cal(C) mapsto \, \[ thin \] \, cal(X) mapsto \[ thin \] \, log cal(P) mapsto \[ thin \] \]$]
#block(inset: (left: 1.5em))[$r \, sigma arrow.l$ `eval`\($e$, $sigma_0$, $\[ thin \]$)]
#block(inset: (left: 1.5em))[#strong[对] $s$ ∈ $1 \, dots.h \, S$ #strong[执行]]
#block(inset: (left: 3.0em))[$v tilde.op mono("uniform") \( upright(d o m) \( sigma \( cal(X) \) \) \)$]
#block(inset: (left: 3.0em))[$sigma' arrow.l sigma_0 \[ x_0 mapsto v \, cal(C) mapsto sigma \( cal(X) \) \]$]
#block(inset: (left: 3.0em))[$r' \, sigma' arrow.l$ `eval`\($e$, $sigma'$, $\[ thin \]$)]
#block(inset: (left: 3.0em))[$u tilde.op mono("uniform-continuous") \( 0 \, 1 \)$]
#block(inset: (left: 3.0em))[$alpha arrow.l mono("accept") \( x_0 \, sigma' \( cal(X) \) \, sigma \( cal(X) \) \, sigma' \( log cal(P) \) \, sigma \( log cal(P) \) \)$]
#block(inset: (left: 3.0em))[#strong[若] $u < alpha$]
#block(inset: (left: 4.5em))[$r \, sigma arrow.l r' \, sigma'$]
#block(inset: (left: 3.0em))[$r^s arrow.l r$]
#block(inset: (left: 1.5em))[返回 $\( r^1 \, dots.h \, r^S \)$]
]

既然我们已经加入了用于唯一标识每个 sample 和 observe
表达式的地址，现在就可以正式定义第~4.2.1节中概述的单点 Metropolis
Hastings 伪算法。

在算法~4.5中，我们定义了 sample 和 observe
表达式的求值规则。假定推断状态 $sigma$ 保存了一个值
$sigma \( x_0 \)$，即提议的地址；一个映射 $sigma \( cal(X) \)$、一个映射
$sigma \( log cal(P) \)$，后者保存每个变量的对数密度；最后还有一个值"缓存"
$sigma \( cal(C) \)$，其中包含我们希望对执行进行条件化的值。

对于地址为 $v$ 的 sample 表达式，只要不是在求值提议地址
$v = x_0$，我们就会在可能时复用值
$cal(X) \( v \) arrow.l cal(C) \( v \)$。在所有其他情况下，我们从先验中采样
$cal(X) \( v \)$。对于 sample 和 observe 表达式，我们都会计算对数概率
$log cal(P) \( v \)$。

Metropolis Hastings
算法的实现如算法~4.6所示。该算法通过求值程序来初始化状态 $sigma$
样本，并为当前样本存储值 $sigma \( cal(X) \)$ 和对数概率
$sigma \( log cal(P) \)$。对于之后的每个样本，该算法从当前样本
$sigma \( cal(X) \)$ 的定义域中随机选择初始地址
$x_0$。随后据此重新运行程序以构造提议，并根据算法~4.4中定义的比率接受或拒绝该提议。

== 4.3 序贯蒙特卡洛
我们在第~4.1节介绍的似然加权算法有一个局限：它本质上是一种"猜测并检验"的算法；我们通过从程序先验中采样提议
$X^l$ 来进行#emph[猜测]，然后根据程序中 observe 表达式的概率计算权重
$W^l = p \( Y \| X^l \)$，以#emph[检验]这是否确实是一个好的提议。该算法的优点在于既简单又通用。遗憾的是，它未必#emph[高效]。为了得到高权重样本，我们必须为所有随机变量
$X$ 生成合理的值。这意味着，在 sample
表达式数量较少的程序中，似然加权会表现良好，因为我们可以预期所有 sample
表达式都能以合理的频率"走运"。然而，生成优质提议的频率会随着程序中
sample 表达式数量的增加而呈指数下降。

序贯蒙特卡洛（SMC）方法通过将高维分布的采样问题转化为一系列低维分布的采样问题来解决这一问题。在最一般的形式下，SMC
方法考虑一系列未归一化密度
$gamma_1 \( X_1 \) \, dots.h \, gamma_N \( X_N \)$，其中每个
$gamma_n \( X_n \)$
都具有我们在第~3.2.1节中讨论过的形式。这里，$gamma_1 \( X_1 \)$
通常是一个低维分布，很容易对其进行重要性采样；而 $gamma_N \( X_N \)$
是一个高维分布，我们希望从中生成样本。介于两者之间的每个
$gamma_n \( X_n \)$ 都会增加维度，以在这两个分布之间进行插值。对于一个
FOPPL 程序，可以将 $gamma_N \( X_N \) = gamma \( X \) = p \( Y \, X \)$
定义为与该程序关联的联合密度。

给定一组未归一化密度 $gamma_n \( X_n \)$，SMC
按照以下规则，对每个归一化密度
$pi_n \( X_n \) = gamma_n \( X_n \) \/ Z_n$
执行重要性采样，从而序贯生成加权样本
${ \( X_n^l \, W_n^l \) }_(l = 1)^L$

- 使用重要性采样初始化加权集合 ${ \( X_1^l \, W_1^l \) }_(l = 1)^L$
  $ X_1^l & tilde.op q_1 \( X_1 \) \, & W_1^l & := frac(gamma_1 \( X_1^l \), q_1 \( X_1^l \)) . $

- 对于后续每一代 $n = 2 \, dots.h \, N$：

  - 按照与 $W_(n - 1)^k$ 成正比的概率采样祖先索引
    $a_(n - 1)^l = k$，从前一代集合中选择一个值 $X_(n - 1)^k$
    $ a_(n - 1)^l & tilde.op upright("Discrete") (frac(W_(n - 1)^1, sum_l W_(n - 1)^l) \, dots.h \, frac(W_(n - 1)^L, sum_l W_(n - 1)^l) \,) \, $<eq:smc-resampling>

  - 以所选粒子为条件生成一个提议
    $ X_n^l & tilde.op q_n \( X_n thin \| thin X_(n - 1)^(a_(n - 1)^l) \) \, $<eq:smc-propose>
    并定义重要性权重
    $ W_n^l & := W_(n without n - 1)^l hat(Z)_(n - 1) $<eq:smc-weight>
    其中，$W_(n without n - 1)^l$ 是增量权重
    $ W_(n without n - 1)^l & := frac(gamma_n \( X_n^l \), gamma_(n - 1) \( X_(n - 1)^(a_(n - 1)^l) \) q_n \( X_n^l thin \| thin X_(n - 1)^(a_(n - 1)^l) \)) \, $<eq:smc-weight-incremental>
    而 $hat(Z)_(n - 1)$ 定义为平均权重
    $ hat(Z)_(n - 1) = 1 / L sum_(l = 1)^L W_(n - 1)^l . $

该算法中的决定性操作是式~（4.24），它被称为重采样步骤。可以将这一操作理解为在样本集上执行"自然选择"：权重
$W_(n - 1)^k$ 较高的样本 $X_(n - 1)^k$ 会更频繁地用于构造式~（4.25）
中的提议，而权重较低的样本则很可能完全不会被使用。换言之，SMC 将样本在第
$n - 1$ 代的权重用作其在第 $n$
代权重的启发式估计；只要相邻密度中的权重具有强相关性，这就是一种良好的策略。

=== 4.3.1 使用断点定义中间密度
正如我们在第~3.2.1 节中讨论的，FOPPL 程序定义了一个未归一化分布
$gamma \( X \) = p \( Y \, X \)$。使用 SMC
执行推断时，我们将最终密度定义为
$gamma_N \( X_N \) = gamma \( X \)$。为了定义中间密度
$gamma_n \( X_n \) = p \( Y_n \, X_n \)$，我们考虑一系列#emph[截断]程序，它们依次对越来越大的采样表达式和观测表达式子集求值：
$  & X_1 subset.eq X_2 subset.eq dots.h subset.eq X_N = X \,\
 & Y_1 subset.eq Y_2 subset.eq dots.h subset.eq Y_N = Y . $
这里采用的#emph[截断]程序是指在断点处停止的程序。断点可以由用户显式指定，也可以通过程序分析构造，甚至可以在运行时动态定义。断点序列需要依次满足以下两个性质。

- 第 $n$ 代的断点必须始终位于第 $n - 1$ 代的断点之后。

- 每个断点都必须位于程序每次执行时都会求值的表达式处。特别地，这意味着断点不应与
  if 表达式分支内部的表达式相关联。

在本节中，我们假设首先对 FOPPL 程序应用第~4.2.1.1
节中的地址化变换。然后，我们假设用户为观测表达式确定一系列符号
$y_1 \, dots.h \, y_(N - 1)$，并使其满足上述两个性质。另一种在实践中经常采用的设计是，直接在每个
observe 处设置断点，并在运行时断言每次采样都在同一点停止。

=== 4.3.2 计算重要性权重
既然我们已经为 FOPPL 程序定义了中间密度 $gamma_n \( X_n \)$
的概念，接下来就需要指定一种机制，从分布 $q_n \( X_n \| X_(n - 1) \)$
生成提议。似然加权在 SMC 中的对应做法是直接从程序先验
$p \( X_n \| X_(n - 1) \)$
采样，这有时称为自举提议分布。对于该提议分布，我们可以将
$gamma_n \( X_n \)$ 用 $gamma_(n - 1) \( X_(n - 1) \)$ 表示为
$ gamma_n \( X_n \) & = p \( Y_n \, X_n \)\
 & = p \( Y_n \| Y_(n - 1) \, X_n \) p \( X_n \| X_(n - 1) \) p \( Y_(n - 1) \, X_(n - 1) \)\
 & = p \( Y_n \| Y_(n - 1) \, X_n \) p \( X_n \| X_(n - 1) \) gamma_(n - 1) \( X_(n - 1) \) . $
如果将这一表达式代回式~（4.27），那么增量权重 $W_(n without n - 1)^l$
可化简为

$ W_(n without n - 1)^l & = frac(p \( Y_n^l thin \| thin X_n^l \), p \( Y_(n - 1)^(a_(n - 1)^l) thin \| thin X_(n - 1)^(a_(n - 1)^l) \)) = product_(y in Y_(n without n - 1)^l) p \( y thin \| thin X_n^l \) \, $<eq:smc-weight-incremental-simplified>
其中，$Y_(n without n - 1)^l$ 是第 $n$ 代观测变量与第 $n - 1$
代观测变量之间的集合差。
$ Y_(n without n - 1)^l = upright("dom") \( cal(Y)_n^l \) without upright("dom") \( cal(Y)_(n - 1)^(a_(n - 1)^l) \) . $
换言之，对于自举提议分布，每一代的重要性权重由在断点 $n$
处已经求值、但在断点 $n - 1$ 处尚未求值的观测的联合概率定义。

=== 4.3.3 对提议求值
#algblock([4.7], [自举序贯蒙特卡洛的求值器])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[#strong[匹配] $e$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(sample v e)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[若] $v in.not upright(d o m) \( sigma \( cal(X) \) \)$]
#block(inset: (left: 6.0em))[$sigma \( cal(X) \( v \) \) arrow.l$ `sample`\($d$)]
#block(inset: (left: 4.5em))[返回 $sigma \( cal(X) \( v \) \)$, $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(observe v e₁ e₂)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$c \, sigma arrow.l$ `eval`\($e_2$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$sigma \( log Lambda \) arrow.l sigma \( log Lambda \) + mono("log-prob") \( d \, c \)$]
#block(inset: (left: 4.5em))[#strong[若] $v = sigma \( y_r \)$]
#block(inset: (left: 6.0em))[#strong[error] `resample-breakpoint`\( )]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[$dots.h$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 基本情形（如算法 4.1 所示）]]
#block(inset: (left: 0.0em))[#strong[函数] `propose`\($cal(X)$, $y$)]
#block(inset: (left: 1.5em))[$sigma arrow.l \[ y_r mapsto y \, cal(X) mapsto cal(X) \, log Lambda mapsto 0 \]$]
#block(inset: (left: 1.5em))[$r \, sigma arrow.l mono("eval") \( e \, sigma \, \[ thin \] \)$]
#block(inset: (left: 1.5em))[返回 $r \, sigma \( log Lambda \)$]
#block(inset: (left: 1.5em))[返回 $sigma \( cal(X) \) \, sigma \( log Lambda \)$]
]

#algblock([4.8], [使用自举提议分布的序贯蒙特卡洛])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e \, sigma \, ell$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 同算法~4.7]]
#block(inset: (left: 0.0em))[#strong[函数] `propose`\($cal(X)$, $y$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 同算法~4.7]]
#block(inset: (left: 0.0em))[#strong[函数] `smc`\($L \, y_1 \, dots.h \, y_(N - 1)$)]
#block(inset: (left: 1.5em))[$log hat(Z)_0 arrow.l 0$]
#block(inset: (left: 1.5em))[#strong[对] $l$ ∈ $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 3.0em))[$cal(X)_1^l \, log Lambda_1^l arrow.l mono("propose") \( \[ \] \, y_1 \)$]
#block(inset: (left: 3.0em))[$log W_1^l arrow.l log Lambda_1^l$]
#block(inset: (left: 1.5em))[#strong[对] $n$ ∈ $2 \, dots.h \, N$ #strong[执行]]
#block(inset: (left: 3.0em))[$log hat(Z)_(n - 1) arrow.l mono("log-mean-exp") \( log W_(n - 1)^(1 : L) \)$]
#block(inset: (left: 3.0em))[#strong[对] $l$ ∈ $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 4.5em))[$a_(n - 1)^l tilde.op mono("discrete") \( W_(n - 1)^(1 : L) \/ sum_l W_(n - 1)^l \)$]
#block(inset: (left: 4.5em))[#strong[若] $n < N$]
#block(inset: (left: 6.0em))[$\( cal(X)_n^l \, log Lambda_n^l \) arrow.l mono("propose") \( cal(X)_(n - 1)^(a_(n - 1)^l) \, y_n \)$]
#block(inset: (left: 4.5em))[#strong[否则]]
#block(inset: (left: 6.0em))[$\( r^l \, log Lambda_N^l \) arrow.l mono("propose") \( cal(X)_(N - 1)^(a_(N - 1)^l) \, mono("nil") \)$]
#block(inset: (left: 4.5em))[$log W_n^l arrow.l log Lambda_n^l - log Lambda_(n - 1)^(a_(n - 1)^l) + log hat(Z)_(n - 1)$]
#block(inset: (left: 1.5em))[返回 $\( \( r^1 \, log W_N^1 \) \, dots.h \, \( r^L \, log W_N^L \) \)$]
]

为了实现 SMC，我们将引入函数
$upright(p r o p o s e) \( cal(X)_(n - 1) \, y_n \)$。该函数以先前采样的值
$cal(X)_(n - 1)$ 为条件，对在地址为 $y_n$
的观测表达式处截断的程序求值，并返回二元组
$\( cal(X)_n \, log Lambda_n \)$，其中包含与每个采样表达式相关联的值所构成的映射
$cal(X)_n$，以及对数似然
$log Lambda_n = log p \( Y_n \| X_n \)$。为了构造最后一代的提议，我们将调用
$upright(p r o p o s e) \( cal(X)_(N - 1) \, #raw("nil") \, y_(N - 1) \)$，它返回二元组
$\( r \, log Lambda \)$，其中返回值 $r$ 替代各个值 $cal(X)$。

我们在算法~4.7
中定义该函数及其求值器。在对采样表达式求值时，我们会复用先前已采样变量
$v$ 对应的已采样值 $cal(X) \( v \)$，并从先验中为新变量 $v$
采样。在对观测表达式求值时，我们像处理似然加权时那样，将对数概率累加到状态变量
$log Lambda$ 中。当到达具有指定符号 $y_r$
的观测表达式时，我们通过抛出一个专用的 错误来终止程序。在函数
中，我们初始化 $cal(X) arrow.l cal(X)_(n - 1)$ 和
$y arrow.l y_n$。随后，求值器将复用所有先前采样的值
$cal(X)_(n - 1)$，并运行程序直至地址为 $y_n$
的观测表达式，从而从程序先验中采样
$cal(X)_n \| cal(X)_(n - 1)$。然后，我们捕获 错误，对于在 $y_n$
处截断的程序返回
$\( cal(X)_n \, log Lambda_n \)$；如果未发生此类错误，则返回
$\( r \, log Lambda \)$。

=== 4.3.4 算法实现
在算法~4.8 中，我们使用这一提议机制，按照式~（4.31）
计算每一代的重要性权重：
$ log W_n = log Lambda_n - log Lambda_(n - 1) + hat(Z)_(n - 1) $
在每次迭代中，我们通过计算以下函数来求得 $log hat(Z)_(n - 1)$：
$ upright(l o g - m e a n - e x p) \( log W_(n - 1)^(1 : L) \) = log (1 / L sum_(l = 1)^L W_(n - 1)^l) . $

=== 4.3.5 计算复杂度
算法~4.7 中的提议生成机制与算法~4.5 中单点 Metropolis Hastings
提议的机制有很多共同之处。在这两个求值器中，我们都会在以前采样的值
$cal(X)$
上进行条件化，然后重新运行程序。这类提议策略的优点在于相对容易定义和理解；如果一个程序中的所有采样表达式都计算为它们先前采样的值，那么该程序就是完全确定性的，因此，以这种方式在随机变量的值上进行条件化是很直观的。

遗憾的是，这种实现的效率并不高。SMC
最常用于这样一类场景：每一代只计算一个额外的 observe
表达式，这意味着决定式~（4.31） 中增量权重的变量集合 $Y_(n without n - 1)^l$
的基数 $\| Y_(n without n - 1)^l \|$ 为 1 或
$cal(O) \( 1 \)$。一般而言，这意味着我们也可以在常数时间内生成提议并计算增量权重，因此，使用
$L$ 个样本和 $N$ 代完成一次完整的 SMC 扫描需要 $cal(O) \( L N \)$
的计算量。对于这里讨论的特定提议策略，每个提议步骤都需要
$cal(O) \( n \)$ 时间，因为我们必须重新运行程序的前 $n$
步，所以一次完整的 SMC 扫描需要 $cal(O) \( L N^2 \)$ 的计算量。

因此，本节中的 SMC
实现更像是一个概念验证实现，而不是实际中会采用的实现。在引入基于续体的执行模型之后，我们将在第~6.7
节定义一个更切合实际的 SMC 实现，该模型无需在算法的每个阶段重新运行前
$n - 1$ 步。

== 4.4 黑盒变分推断
在上一节构建的序贯蒙特卡洛方法中，我们在观测处进行重采样，以获得高质量的重要性采样提议。重要性采样的另一种策略是学习一个参数化的提议分布
$q \( X \; lambda \)$，以最大化某种样本质量度量。本节将通过执行变分推断来学习提议分布，该方法优化证据下界（ELBO）
$ cal(L) \( lambda \) & := bb(E)_(q \( X \; lambda \)) [log frac(p \( Y \, X \), q \( X \; lambda \))] \,\
 & #hide[:] = log p \( Y \) - D_(upright(K L)) (q \( X \; lambda \) thin parallel thin p \( X \| Y \)) lt.eq log p \( Y \) . $<eq:bbvi-elbo>
在这个定义中，$D_(upright(K L)) (q \( X \; lambda \) thin parallel thin p \( X \| Y \))$
是分布 $q \( X \; lambda \)$ 与后验 $p \( X \| Y \)$ 之间的 KL 散度，
$ D_(upright(K L)) (q \( X \; lambda \) thin parallel thin p \( X \| Y \)) := bb(E)_(q \( X \; lambda \)) [log frac(q \( X \; lambda \), p \( X \| Y \))] . $
KL 散度是衡量两个分布之间差异的正定度量；当 $q \( X \; lambda \)$ 与
$p \( X \| Y \)$ 相同时，它为 0，否则大于 0，这意味着
$cal(L) \( lambda \) lt.eq log p \( Y \)$。因此，我们可以关于 $lambda$
最大化 $cal(L) \( lambda \)$，以最小化 KL 项，从而得到一个近似
$p \( X \| Y \)$ 的分布 $q \( X \; lambda \)$。

本节将使用变分推断来学习分布
$q \( X \; lambda \)$，随后将其用作重要性采样的提议分布。我们将假设近似分布
$q \( X \; lambda \)$ 中的所有变量 $x$
相互独立；在变分推断的语境中，这称为平均场假设
$ q \( X \; lambda \) = product_(x in X) q \( x \; lambda_x \) . $<eq:bbvi-mean-field>

=== 4.4.1 似然比梯度估计量
黑盒变分推断（BBVI）[138, 106]
使用梯度 $hat(nabla) cal(L) \( lambda \)$
的噪声估计来执行梯度更新，从而优化 $cal(L) \( lambda \)$
$ lambda_t & = lambda_(t - 1) + eta_t hat(nabla)_lambda cal(L) \( lambda \) #scale(x: 120%, y: 120%)[\|]_(lambda = lambda_(t - 1)) \, & sum_(t = 1)^oo eta_t & = oo \, & sum_(t = 1)^oo eta_t^2 < oo . $<eq:bbvi-sgd>
BBVI 使用一种特定类型的梯度估计量，它也称为似然比估计量或 REINFORCE
风格估计量。一般而言，似然比估计量会对如下形式的期望计算蒙特卡洛近似
$ nabla_lambda bb(E)_(q \( X \; lambda \)) \[ r \( X \; lambda \) \] & = integral #h(-1em) #h(-1em) d X med nabla_lambda q \( X \; lambda \) r \( X \; lambda \) + q \( X \; lambda \) nabla_lambda r \( X \; lambda \)\
 & = integral #h(-1em) #h(-1em) d X med nabla_lambda q \( X \; lambda \) r \( X \; lambda \) + bb(E)_(q \( X \; lambda \)) \[ nabla r \( X \; lambda \) \] . $<eq:grad-expect>
显然，当代入
$r \( X \; lambda \) := log #scale(x: 120%, y: 120%)[\(] p \( Y \, X \) \/ q \( X \; lambda \) #scale(x: 120%, y: 120%)[\)]$
时，该表达式等于式~（4.34） 中的 ELBO。对于这个特定的
$r \( X \; lambda \)$ 选择，上式中的第二项为 0，
$ bb(E)_(q \( X \; lambda \)) [nabla_lambda log frac(p \( Y \, X \), q \( X \; lambda \))] & = - bb(E)_(q \( X \; lambda \)) [nabla_lambda log q \( X \; lambda \)]\
 & = - integral #h(-1em) #h(-1em) d X med q \( X \; lambda \) nabla_lambda log q \( X \; lambda \)\
 & = - integral #h(-1em) #h(-1em) d X med nabla_lambda q \( X \; lambda \) = - nabla_lambda 1 = 0 \, $
其中，最后几个等式利用了如下事实：根据定义，由于概率分布是归一化的，因此
$integral d X med q \( X \; lambda \) = 1$。

如果进一步在式~（4.38） 中代入
$nabla_lambda q \( X \; lambda \) := q \( X \; lambda \) nabla_lambda log q \( X \; lambda \)$，那么可以将
ELBO 的梯度表示为

$ nabla_lambda cal(L) \( lambda \) & = bb(E)_(q \( X \; lambda \)) [nabla_lambda log q \( X \; lambda \) (log frac(p \( Y \, X \), q \( X \; lambda \)) - b)] \, $
其中 $b$ 是任意常向量，它不会改变期望值，因为
$bb(E)_(q \( X \; lambda \)) \[ nabla_lambda log q \( X \; lambda \) \] = 0$。

ELBO 梯度的似然比估计量使用一组样本 $X^l tilde.op q \( X \; lambda \)$
来近似该期望。如果将标准重要性权重定义为
$W^l = p \( Y^l \, X^l \) \/ q \( X^l \; lambda \)$，那么似然比估计量定义为
$ hat(nabla)_lambda cal(L) \( lambda \) & := 1 / L sum_(l = 1)^L nabla_lambda log q \( X^l \; lambda \) (log W^l - hat(b)) . $<eq:bbvi-elbo-reinforce>
这里，我们将 $hat(b)$ 设置为使估计量方差最小的值。如果用
$\( lambda_(v \, 1) \, dots.h \, lambda_(v \, D_v) \)$ 表示参数向量
$lambda_v$ 的各个分量，那么分量 $lambda_(v \, d)$ 的方差缩减常数
$hat(b)_(v \, d)$ 定义为
$ hat(b)_(v \, d) & := frac(upright("covar") \( F_(v \, d)^(1 : L) \, G_(v \, d)^(1 : L) \), upright("var") \( G_(v \, d)^(1 : L) \)) \,\
F_(v \, d)^l & := nabla_(lambda_(v \, d)) log q \( X_v^l \; lambda_v \) log W^l \,\
G_(v \, d)^l & := nabla_(lambda_(v \, d)) log q \( X_v^l \; lambda_v \) . $<eq:bbvi-bhat>

#algblock([4.9], [黑盒变分推断的求值器])[
#block(inset: (left: 0.0em))[#strong[全局] $rho$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 1.5em))[#strong[匹配] $e$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(sample v e)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[#strong[若] $v in.not upright("dom") \( sigma \( cal(Q) \) \)$]
#block(inset: (left: 6.0em))[$sigma \( cal(Q) \( v \) \) arrow.l p$]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 使用先验初始化提议分布]]
#block(inset: (left: 4.5em))[$c tilde.op mono("sample") \( sigma \( cal(Q) \( v \) \) \)$]
#block(inset: (left: 4.5em))[$sigma \( G \( v \) \) arrow.l mono("grad-log-prob") \( sigma \( cal(Q) \( v \) \) \, c \)$]
#block(inset: (left: 4.5em))[$log W_v arrow.l mono("log-prob") \( d \, c \) - mono("log-prob") \( sigma \( cal(Q) \( v \) \) \, c \)$]
#block(inset: (left: 4.5em))[$sigma \( log W \) arrow.l sigma \( log W \) + log W_v$]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[#strong[情形] #raw("(observe v e₁ e₂)")]
#block(inset: (left: 4.5em))[$d \, sigma arrow.l$ `eval`\($e_1$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$c \, sigma arrow.l$ `eval`\($e_2$, $sigma$, $ell$)]
#block(inset: (left: 4.5em))[$sigma \( log W \) arrow.l sigma \( log W \) + mono("log-prob") \( d \, c \)$]
#block(inset: (left: 4.5em))[返回 $c$, $sigma$]
#block(inset: (left: 3.0em))[$dots.h$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 基本情形（与算法 4.1 相同）]]
]

#algblock([4.10], [黑盒变分推断])[
#block(inset: (left: 0.0em))[#strong[全局] $rho \, e$]
#block(inset: (left: 0.0em))[#strong[函数] `eval`\($e \, sigma \, ell$)]
#block(inset: (left: 1.5em))[$dots.h$]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 与算法~4.9 相同]]
#block(inset: (left: 0.0em))[#strong[函数] `optimizer-step`\($cal(Q)$, $hat(g)$)]
#block(inset: (left: 1.5em))[#strong[对] $v$ ∈ $upright("dom") \( hat(g) \)$ #strong[执行]]
#block(inset: (left: 3.0em))[$lambda \( v \) arrow.l mono("get-parameters") \( cal(Q) \( v \) \)$]
#block(inset: (left: 3.0em))[$lambda' \( v \) arrow.l lambda \( v \) + dots.h$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ SGD/Adagrad/Adam 更新]]
#block(inset: (left: 3.0em))[$cal(Q) \( v \) arrow.l mono("set-parameters") \( cal(Q) \( v \) \, lambda' \)$]
#block(inset: (left: 1.5em))[#strong[返回] $cal(Q)$]
#block(inset: (left: 0.0em))[#strong[函数] `elbo-gradients`\($G^(1 : L)$, $log W^(1 : L)$)]
#block(inset: (left: 1.5em))[#strong[对] $v$ ∈ $upright("dom") \( G^1 \) union dots.h union upright("dom") \( G^L \)$ #strong[执行]]
#block(inset: (left: 3.0em))[#strong[对] $l$ ∈ $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 4.5em))[#strong[若] $v in upright("dom") \( G^l \)$]
#block(inset: (left: 6.0em))[$F^l \( v \) arrow.l G^l \( v \) log W^(1 : L)$]
#block(inset: (left: 4.5em))[#strong[否则]]
#block(inset: (left: 6.0em))[$F^l \( v \) \, G^l \( v \) arrow.l 0 \, 0$]
#block(inset: (left: 3.0em))[$hat(b) arrow.l mono("sum") \( mono("covar") \( F^(1 : L) \( v \) \, G^(1 : L) \( v \) \) \) \/ mono("sum") \( mono("var") \( G^(1 : L) \( v \) \) \)$]
#block(inset: (left: 3.0em))[$hat(g) \( v \) arrow.l mono("sum") \( F^(1 : L) \( v \) - hat(b) med G^(1 : L) \( v \) \) \/ L$]
#block(inset: (left: 1.5em))[返回 $hat(g)$]
#block(inset: (left: 0.0em))[#strong[函数] `bbvi`\($T$, $L$)]
#block(inset: (left: 1.5em))[$sigma arrow.l \[ log W mapsto 0 \, cal(Q) mapsto \[ thin \] \, G mapsto \[ thin \] \]$]
#block(inset: (left: 1.5em))[#strong[对] $t$ ∈ $1 \, dots.h \, T$ #strong[执行]]
#block(inset: (left: 3.0em))[#strong[对] $l$ ∈ $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 4.5em))[$r^(t \, l) \, sigma^(t \, l) arrow.l mono("eval") \( e \, sigma \, \[ thin \] \)$]
#block(inset: (left: 4.5em))[$G^(t \, l) \, log W^(t \, l) arrow.l sigma^(t \, l) \( G \) \, sigma^(t \, l) \( log W \)$]
#block(inset: (left: 3.0em))[$hat(g) arrow.l mono("elbo-gradients") \( G^(t \, 1 : L) \, log W^(t \, 1 : L) \)$]
#block(inset: (left: 3.0em))[$sigma \( cal(Q) \) arrow.l mono("optimizer-step") \( sigma \( cal(Q) \) \, hat(g) \)$]
#block(inset: (left: 1.5em))[返回 $\( \( r^(1 \, 1) \, log W^(1 \, 1) \) \, dots.h \, \( r^(1 \, L) \, log W^(1 \, L) \) \, dots.h \, \( r^(T \, L) \, log W^(T \, L) \) \)$]
]

=== 4.4.2 用于梯度估计的求值器
由上述方程可知，为了估计 ELBO
的梯度，我们需要计算两组量。第一组由重要性权重 $log W^l$
组成。第二组由每个变量的对数提议密度梯度组成，即
$G_v^l = nabla_(lambda_v) log q \( X_v^l \| lambda_v \)$。

在算法~4.9 中，我们定义了一个求值器，它在算法~4.2
的似然比求值器基础上作了以下两方面扩展：

- 我们不再从程序先验中采样提议，而是针对每个变量 $v$ 从分布
  $cal(Q) \( v \)$ 中生成提议，并 相应地更新重要性权重 $log W$。

- 在计算采样表达式时，我们还会额外计算对数提议密度的梯度
  $G \( v \) = nabla_(lambda_v) log q \( X_v \| lambda_v \)$。为此，我们假定对于语言支持的每种原语分布类型，都实现了函数
  $upright(g r a d - l o g - p r o b) \( d \, c \)$。

算法~4.10 基于该求值器定义了一个 BBVI 算法。函数
$upright(e l b o - g r a d i e n t s)$ 返回一个映射
$hat(g)$，其中每个条目
$hat(g) \( v \) := hat(nabla)_(lambda_v) cal(L) \( lambda \)$ 都包含变量
$v$ 的梯度分量，其定义见方程~（4.41）-（4.44）。主算法
随后只需在每次迭代中运行求值器 $L$ 次，再将计算得到的梯度估计 $hat(g)$
传递给函数
$upright(o p t i m i z e r - s t e p)$。该函数既可以实现方程~（4.37）
中定义的标准随机梯度更新，也可以实现更常用的随机梯度下降扩展方法的更新，例如
Adam [55] 或 Adagrad [25]。

=== 4.4.3 计算复杂度与统计效率
从实现的角度来看，BBVI 是一种相对简单的算法。其主要原因在于方程~（4.36）
中对 $q \( X \; lambda \)$ 采用了平均场近似。得益于这一近似，梯度
$nabla_lambda log q \( X \; lambda \)$
的计算变得容易，因为我们可以独立计算每个分量的梯度
$nabla_(lambda_v) log q \( X_v \; lambda_v \)$，而这仅要求我们为每种原语分布类型实现对数密度的梯度。

这种 BBVI
实现的主要局限之一是梯度估计量的方差往往相对较高，这意味着为了确保收敛，每个梯度步骤都需要相对较多的样本
$L$。根据模型的复杂程度，$L$ 取 $10^2$ 或 $10^3$
量级并不罕见。相比之下，对于许多模型，计算重参数化目标梯度的方法
[57, 108] 只需使用 $L = 1$
个样本即可求值。除此之外，达到收敛所需的迭代次数 $T$ 很容易达到 $10^3$
至 $10^4$ 量级。这意味着，在 BBVI
开始生成高质量的提议分布之前，我们可能需要 $10^6$ 量级甚至更多的样本。
我们将在第~8.3 章重新讨论该算法，并介绍其他梯度估计量的实现方式。

当我们将程序编译为图 $\( V \, A \, cal(P) \, cal(Y) \)$
时，可以执行一项额外优化来降低方差。具体而言，我们将目标函数中的项
$log W$ 替换为一个向量，其中每个分量 $log W_v$
都包含一个仅限于马尔可夫毯中变量的权重，
$ log W_v = sum_(w in upright(m b) \( v \) }) frac(p \( w \| upright(p a) \( w \) \), q \( w \| lambda_w \)) \, $
其中变量 $v$ 的马尔可夫毯 $upright(m b) \( v \)$ 为
$ upright(m b) \( v \) = upright(p a) \( v \) & union { w : w in upright(p a) \( v \) }\
 & union {w : exists u #scale(x: 180%, y: 180%)[\(] v in upright(p a) \( u \) and w in upright(p a) \( u \) #scale(x: 180%, y: 180%)[\)]} . $
这可以解释为一种 Rao-Blackwell 化 [106]：通过忽略权重中与采样值 $X_v$
不直接相关的分量来降低方差。在基于图的 BBVI
实现中，可以很容易地构造这一马尔可夫毯，而我们在吉布斯采样的实现中也依赖于此~第
3.4 节。
