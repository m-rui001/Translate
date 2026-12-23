#import "../template.typ": *

= 在壳方法用于树级振幅

#counter(math.equation).update(0)

在本章中我们聚焦于树级振幅的极点结构。我们论证振幅在这些极点上因子化为更低点数的振幅。
此外，当两个动量趋于共线时，以及在单个粒子能量很低的极限------即软极限------下，会出现普适的因子化结构。
这些因子化性质构成了一种高效技术的基础，可以递推地计算规范理论与引力中的树级散射振幅------而无需借助费曼规则，甚至无需借助拉格朗日量。
这些递推关系以更低点数的振幅作为输入，因此那种在一定程度上导致传统费曼图计算复杂性的规范冗余，在这种完全基于在壳的形式体系中并不存在。
随后我们展示散射振幅在庞加莱变换下的不变性，并介绍规范理论树级振幅的共形对称性。
最后，我们着重介绍胶子振幅与引力子振幅之间一个令人惊讶的双拷贝关系。

== 树级振幅的因子化性质
把树级散射振幅视为外动量的解析函数，可以获得关于它们的重要洞见与约束。
在本节中我们只限于无质量粒子的情形。 正如我们已在第 1 章结合图~1.2
所论证的， 树级振幅在多粒子通道中具有单极点。
这可以从费曼图展开中看到。取所有含有形如 $tilde.op 1 \/ P_(i j)^2$
之传播子的费曼图，其中 $P_(i j) = p_i + dots.h + p_j$
是若干外动量之和（对于色序的振幅，这些动量必须是相邻的；而在引力中则可以是任意子集）。
我们把 $P_(i j)$ 称为，因为它是与动量区域 ${ p_i \, dots.h \, p_j }$
相联系的总动量。 当 $P_(i j)$ 趋于在壳，即 $P_(i j)^2 arrow.r 0$
时，这些奇异的费曼图将聚集成两个在壳振幅的乘积，分别位于发散传播子的左右两侧，这一机制称为
。该过程在图~2.1 中给出说明。
我们可以通过直接研究趋于在壳之传播子的费曼规则来理解这一过程的细节，这些规则都具有如下的一般形式
$ frac(upright(i) thin N \( P_(i j) \), P_(i j)^2) thin \, $ 其中分子
$N \( P_(i j) \)$ 依赖于粒子的类型。
例如，对于轴规范（$n^mu A_mu = 0$）中胶子的具体情形，我们有
$N \( P \) arrow.r N_g^(mu nu) \( P \, n \) = - eta^(mu nu) + \( P^mu n^nu + P^nu n^mu \) \/ \( P dot.op n \)$。在极限
$P_(i j)^2 arrow.r 0$ 下，分子 $N$ 可以用外极化矢量或
波函数的自旋求和来重写。同样对胶子而言，依照练习~1.7 的结果，我们有
$ N_g^(mu nu) \( P \, n \) arrow.r^(P^2 arrow.r 0) sum_(h = plus.minus) epsilon.alt_h^mu \( P \) epsilon.alt_h^(* nu) \( P \) = sum_(h = plus.minus) epsilon.alt_h^mu \( P \) epsilon.alt_(- h)^nu \( - P \) thin . $
极化矢量与发散传播子两侧费曼图的各组成部分相结合，构成在壳振幅。
对一般粒子类型，其示意形式可以写为
$ A_n^(upright("tree")) \( 1 \, dots.h \, n \) arrow.r^(zws_(P_(i j)^2 arrow.r 0)) sum_(s in s_(upright(P))) A_L^(upright("tree")) #scale(x: 120%, y: 120%)[\(] i \, i + 1 \, dots.h \, j \, - P_(i j)^(macron(s)) #scale(x: 120%, y: 120%)[\)] n_(upright(P)) / P_(i j)^2 A_R^(upright("tree")) #scale(x: 120%, y: 120%)[\(] P_(i j)^s \, j + 1 \, dots.h \, i - 1 #scale(x: 120%, y: 120%)[\)] thin \, $
其中 P 表示带动量 $P_(i j)$ 之传播子的粒子类型， $s_(upright(P))$
是它可能的自旋态，而 $n_(upright(P))$ 是一个依赖于粒子的常数。
从上文的讨论我们看到，对胶子而言 $s_(upright(g l u o n)) = plus.minus$
是两个 螺旋度，且 $n_(upright(g l u o n)) = upright(i)$；对自旋
$- 1 / 2$ 费米子可以证明 $s_(upright(f e r m i o n)) = plus.minus 1 / 2$
且 $n_(upright(f e r m i o n)) = 1$；而自旋 $0$ 有
$s_(upright(s c a l a r)) = 0$ 与
$n_(upright(s c a l a r)) = upright(i)$。其他粒子
类型依照同样的论证很容易确定。因子化
也会在有质量传播子的情形中出现，此时 $P_(i j)^2 arrow.r m_(i j)^2$，
其中 $m_(i j)$ 是所传播粒子的质量。

#fig-box-cetz("2.1", { import "../figures.typ": cetz-factorisation; cetz-factorisation() }, [当 $P_(i j)^2 arrow.r 0$ 时，彩色排序振幅在多粒子极点

$P_(i j) = p_i + p_(i + 1) + dots.h + p_j$ 上的因式分解。这里 $h$

表示穿过该极点的粒子的螺旋度。])

=== 共线极限
因子化的一个特例是双粒子极点，也称为奇点。不失一般性，
我们取这两个共线的粒子为 1 和 2。 于是有 $\( p_1 + p_2 \)^2 = 0$，
这意味着 $p_1 dot.op p_2 = 0$，即 $p_1 parallel p_2$。我们
仍然只讨论无质量情形。 事实上，由于此时因子化涉及的是一个三点振幅，
这样的极点只可能出现在共线的末态动量上。
我们在前一章的讨论中已经知道，三点振幅是微妙的。 在严格的共线极限
$p_1 parallel p_2$ 下，我们可以把共线动量 $p_1$ 和 $p_2$ 参数化为

$ p_1^mu = x thin P^mu thin \, #h(2em) #h(2em) p_2^mu = \( 1 - x \) thin P^mu thin \, $

其中总的共线动量为 $P = p_1 + p_2$，而 $x$ 参数化了 $P$ 在 $p_1$ 与
$p_2$ 之间的分配份额。
树级振幅在共线极限下具有由所支配的普适（奇异）行为，
$ A_n^(upright(t r e e)) #scale(x: 120%, y: 120%)[\(] 1^(h_1) \, 2^(h_2) \, dots.h #scale(x: 120%, y: 120%)[\)] arrow.r^(1 parallel 2) sum_(h = plus.minus) upright(S p l i t)_h^(upright(t r e e)) #scale(x: 120%, y: 120%)[\(] x \, 1^(h_1) \, 2^(h_2) #scale(x: 120%, y: 120%)[\)] thin A_(n - 1)^(upright(t r e e)) #scale(x: 120%, y: 120%)[\(] P^(- h) \, dots.h #scale(x: 120%, y: 120%)[\)] thin \, $
这是 (2.3) 的一个特例。事实上，分裂函数与三点振幅之间的关系为

$ upright(S p l i t)_h^(upright(t r e e)) #scale(x: 120%, y: 120%)[\(] x \, 1^(h_1) \, 2^(h_2) #scale(x: 120%, y: 120%)[\)] = lim_(P^2 arrow.r 0) thin A_3^(upright("tree")) #scale(x: 120%, y: 120%)[\(] 1^(h_1) \, 2^(h_2) \, - P^h #scale(x: 120%, y: 120%)[\)] thin upright(i) / P^2 thin . $
分裂函数依赖于共线胶子的螺旋度，但与不参与共线极限的其他腿
${ 3 \, dots.h \, n }$ 的螺旋度无关。这被称为分裂函数的普适性。

#gray-box[
#strong[胶子分裂函数。] 对于共线胶子，分裂函数由下式给出
$  & upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(+) \, b^(+) \) = 0 thin \, &  & upright(S p l i t)_(-)^(upright(t r e e)) \( x \, a^(+) \, b^(+) \) = frac(g, sqrt(x \( 1 - x \)) chevron.l a b chevron.r) thin \,\ & upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(+) \, b^(-) \) = - frac(\( 1 - x \)^2 thin g, sqrt(x \( 1 - x \)) chevron.l a b chevron.r) thin \, &  & upright(S p l i t)_(-)^(upright(t r e e)) \( x \, a^(+) \, b^(-) \) = - frac(x^2 thin g, sqrt(x \( 1 - x \)) \[ a b \]) thin . $
其余的分裂函数可由宇称变换得到
$ upright(S p l i t)_h^(upright(t r e e)) \( x \, a^(- lambda_a) \, b^(- lambda_b) \) = upright(S p l i t)_(- h)^(upright(t r e e)) \( x \, a^(lambda_a) \, b^(lambda_b) \) #scale(x: 180%, y: 180%)[\|]_(chevron.l a b chevron.r arrow.l.r \[ b a \]) thin . $
]
我们现在根据对三点 MHV
振幅 (1.170) 和 (1.171) 的了解来推导这些表达式。由于共线运动学较为微妙，以系统的方式趋近共线构型是有利的，即在极限
$z arrow.r 0$ 下取

其中 $P^mu = p_1^mu + p_2^mu + cal(O) \( z^2 \)$ 是极限共线动量矢量，而
$r^mu$ 是不平行于 $P^mu$ 的零参考动量。此外，上面的共线参数为
$x = cos^2 phi.alt$。它将共线粒子的四动量参数化为
$p_1 + p_2 = P + z^2 thin r$，正如所断言的那样。于是有

#equnnum[$ chevron.l 12 chevron.r = z chevron.l P r chevron.r thin \, #h(2em) chevron.l 1 P chevron.r = z sin phi.alt thin chevron.l P r chevron.r thin \, #h(2em) chevron.l 2 P chevron.r = - z cos phi.alt thin chevron.l P r chevron.r thin \, $]
$ = z \[ P r \] thin \, #h(2em) \[ 1 P \] = z sin phi.alt thin \[ P r \] thin \, #h(2em) \[ 2 P \] = - z cos phi.alt thin \[ P r \] thin \, $
#equnnum[$ \( p_1 + p_2 \)^2 = z^2 chevron.l P r chevron.r \[ r P \] thin . $]

利用上述恒等式，由 (2.6) 和两个 MHV 三点振幅 (1.170) 和 (1.171)
可立即得到分裂函数~(2.7)。
$upright(S p l i t)_(+)^(upright(t r e e)) \( x \, 1^(+) \, 2^(+) \)$
的消失可由全正螺旋度振幅的消失得出。利用 (1.170) 的 $upright("MHV")_3$
振幅#footnote[回忆我们的约定~(1.113)：$\| - P chevron.r = upright(i) \| P chevron.r$
以及 $\| - P \] = upright(i) \| P \]$.]，我们得到

$ upright(S p l i t)_(-)^(upright(t r e e)) \( x \, 1^(+) \, 2^(-) \) = frac(- upright(i) g chevron.l 2 \( - P \) chevron.r^3, chevron.l 21 chevron.r thin chevron.l 1 \( - P \) chevron.r) thin frac(upright(i), \( p_1 + p_2 \)^2) = - frac(cos phi.alt^3 g, z sin phi.alt \[ P r \]) thin \, $

以及利用 (1.171) 的 $overline(upright("MHV"))_3$ 振幅，

它们证明了关系式 (2.7)。

#example-box([例：五点 MHV 振幅的共线极限])[
让我们利用这一结果来检验第 1 章中我们猜想的五点 MHV 振幅~(1.191)
在共线极限下的一致性。为便利计，我们取 $g = 1$。于是有
$ upright(i) A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) & = frac(chevron.l 12 chevron.r^4, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 45 chevron.r chevron.l 51 chevron.r)\ & arrow.r^(4 parallel 5) frac(1, sqrt(x \( 1 - x \)) chevron.l 45 chevron.r) times frac(chevron.l 12 chevron.r^4, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 3 P chevron.r chevron.l P 1 chevron.r)\ & = upright(S p l i t)_(-)^(upright(t r e e)) \( x \, 4^(+) \, 5^(+) \) times upright(i) A_4^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, P^(+) \) thin \, $
其中我们用 $\| 4 chevron.r = sqrt(x) \| P chevron.r$ 和
$\| 5 chevron.r = sqrt(1 - x) \| P chevron.r$ 来参数化共线极限。
事实上我们发现它与 (2.7) 中的第二个函数一致。 接下来，我们取 $\( - + \)$
道中的共线极限。 我们有
$ upright(i) A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) & arrow.r^(2 parallel 3) x^2 / sqrt(x \( 1 - x \)) frac(1, chevron.l 23 chevron.r) frac(chevron.l 1 P chevron.r^4, chevron.l 1 P chevron.r chevron.l P 4 chevron.r chevron.l 45 chevron.r chevron.l 51 chevron.r)\ & = upright(S p l i t)_(+)^(upright(t r e e)) \( z \, 2^(-) \, 3^(+) \) times upright(i) A_4^(upright(t r e e)) \( 1^(-) \, P^(-) \, 4^(+) \, 5^(+) \) thin \, $
由此我们推得
$ upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(-) \, b^(+) \) = frac(x^2, sqrt(x \( 1 - x \)) thin chevron.l a b chevron.r) thin \, $
这与 (2.7) 中的第三个表达式一致，只是交换了 $a$ 和 $b$（以及
$x arrow.r 1 - x$）。 为了检验第四个函数，我们考虑 $\( + - \)$
道中的共线极限，
$ A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) arrow.r^(5 parallel 1) underbrace(frac(\( 1 - x \)^2, sqrt(x \( 1 - x \)) thin chevron.l 51 chevron.r), upright(S p l i t)_(+)^(upright(t r e e)) \( x \, 5^(+) \, 1^(-) \)) thin A_4^(upright(t r e e)) \( P^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin \, $

从而通过宇称~(2.8) 得到所需的结果。为了检验 (2.7)
中均匀螺旋度分裂函数的消失，我们必须研究螺旋度分布为
$A_6^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \, 6^(+) \)$
的六点 MHV 振幅沿 5 和 6 两条腿的共线因子化。
]
#exer-box("2.1")[
#strong[分裂函数

$upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(+) \, b^(+) \)$

的消失]

通过研究 (1.191) 中六胶子 MHV 树级振幅
$A_6^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \, 6^(+) \)$
在共线极限 $5 parallel 6$ 下的因子化性质，证明
$upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(+) \, b^(+) \) = 0$。
解答见第~5 章。
]
#gray-box[
#strong[MHV 振幅中不存在多粒子极点。] 一般的
$n$-胶子散射振幅在区域动量在壳时具有多粒子极点。然而，MHV
树级振幅是特殊的，事实上二粒子极点或共线奇异性。 原因如下。
考虑一般的因子化公式~(2.3)。 在 MHV
振幅的因子化中，只有三条负螺旋度的腿（对应于两条外部负螺旋度，以及一条内部在壳传播子）被分配到两个分振幅上。
然而，我们在前一章中看到
$A_n \( 1^plus.minus \, 2^(+) \, dots.h \, n^(+) \) = 0$（当 $n > 3$
时）。 因此，(2.3) 中的 $A_L$ 或 $A_R$
总有一个为零，除非其中一个分振幅是三粒子振幅。后一种情形对应于二粒子极点或共线奇异性，如上所述。
]
=== 软定理
<软定理>
我们继续探讨散射振幅的因子化，考察仅涉及条腿的运动学极限：软极限。此时散射过程中涉及的一个粒子具有极低的能量------它是软的。具体地说，它指的是该粒子的四动量趋于零的极限。同样地，树级振幅展现出一种普适的因子化性质：光子、胶子和引力子振幅都分解为一个更低点的振幅与一个软函数。为了取该极限，我们把腿
$s$ 的软动量参数化为 $p_s^mu = delta thin q^mu$，并令
$delta thin arrow.r 0$（不要把 $delta thin q^mu$
与变分混淆）。软定理断言

$ A_(n + 1)^(upright("tree")) \( delta thin q \, 1 \, dots.h \, n \) arrow.r^(delta thin arrow.r 0) S \[ delta thin q \, { p_1 \, dots.h \, p_n } \] thin A_n^(upright("tree")) \( 1 \, dots.h \, n \) thin \, $

如图~2.2 所示。

#fig-box("2.2", "/figures/fig_ch2_trees_02.pdf", [通用 $\( n + 1 \)$ 粒子振幅的软因子化。软函数

$cal(S) \[ delta thin q \, { p_i } \]$ 仅依赖于硬腿的动量（而非偏振）。])

因子化出的软函数 $S \[ delta thin q \, { p_1 \, dots.h \, p_n } \]$
依赖于软粒子的动量 $delta thin thin q$ 和螺旋度，以及其余硬腿的动量
${ p_a }$。然而它与其余硬腿的螺旋度、甚至粒子类型无关，这些硬腿既可以无质量也可以有质量。领头阶上软函数以
$1 \/ delta$ 发散，并且也包含普适的次领头项：
$ S \[ delta thin q \, { p_a } \] = 1 / delta cal(S)^(\[ 0 \]) \( q \) + cal(S)^(\[ 1 \]) \( q \) + delta thin cal(S)^(\[ 2 \]) \( q \) + cal(O) #scale(x: 120%, y: 120%)[\(] delta^2 #scale(x: 120%, y: 120%)[\)] thin . $
它对光子~\[1\]、胶子和引力~\[2\]都具有普适形式，值得注意的是，不仅在领头阶如此，对规范理论在次领头阶
$cal(S)^(\[ 1 \]) \( q \)$ 也是如此，对引力甚至在次次领头阶
$cal(S)^(\[ 2 \]) \( q \)$ 也是如此~\[3\]。

#gray-box[
#strong[领头软定理。] 领头软发散具有如下普适形式

$ 1 / delta cal(S)^(\[ 0 \]) \( delta q \) = cases(delim: "{", 1 / delta cal(S)_(upright("EM"))^(\[ 0 \]) = 1 / delta thin sum_(a = 1)^n e_a frac(epsilon.alt dot.op p_a, p_a dot.op q) thin \, & upright("光子，"), 1 / delta cal(S)_(upright("YM"))^(\[ 0 \]) = frac(g, delta sqrt(2)) thin #scale(x: 240%, y: 240%)[\(] frac(epsilon.alt dot.op p_1, p_1 dot.op q) - frac(epsilon.alt dot.op p_n, p_n dot.op q) #scale(x: 240%, y: 240%)[\)] thin \, & upright("色序胶子，"), 1 / delta cal(S)_(upright("GR"))^(\[ 0 \]) = kappa / delta thin sum_(a = 1)^n frac(epsilon.alt_(mu nu) thin p_a^mu thin p_a^nu, p_a dot.op q) thin \, & upright("引力子。 ")) $

这里 $epsilon.alt$ 表示软粒子的极化矢量（张量），$e_a$ 表示硬粒子~$a$ 的
$upright("U") \( 1 \)$（电磁）荷。
]
这些结果可以通过基于费曼图的如下论证变得令人信服。对于树级振幅，软腿
$delta thin q$ 要么通过三点耦合连接到一条出射硬腿 $a$
上，要么连接到其余振幅的”内部”：

$ A_n^(upright("tree")) \( delta thin q \, { p_a } \) = #inlineimg("/figures/inline/ch2_trees_01.pdf") $

我们看到，领头阶软函数的发散仅来源于规范场或引力场与硬腿 $a$
的三点耦合。对于含 $n$
个标量以及一个软光子或软引力子的振幅，这些耦合具有如下形式

$ #inlineimg("/figures/inline/ch2_trees_02.pdf") prop quad cases(delim: "{", e_a thin epsilon.alt dot.op p_a thin \, & upright("光子，"), kappa thin epsilon.alt_(mu nu) thin p_a^mu thin p_a^nu thin \, & upright("引力子， ")) $
这在相差一个总体的因子意义下确定了 (2.17)
中的软函数。对于带有一条软胶子腿的色序纯胶子振幅
$A_n^(upright("tree")) \( 1 \, dots.h \, n \, delta thin q \)$，由于色序的原因，软腿只能耦合到硬胶子腿
$1$ 或 $n$ 上。仔细考察费曼定则 (1.150) 就会发现在 $delta$ 的领头阶上，当
$a = 1 \, n$ 时耦合为
$plus.minus g thin p_a dot.op epsilon.alt$，其相对符号因子恰好重现了~(2.17)
的形式。 研究领头软函数~(2.17)
的规范不变性是有益的。规范不变性要求完整振幅
$A_(n + 1) \( delta thin q \, p_1 \, dots.h \, p_n \)$ 在变换
$epsilon.alt^mu arrow.r q^mu$ 下消失（在引力子情形我们同样取
$epsilon.alt_(mu nu) = epsilon.alt_mu epsilon.alt_nu$）。因此，由一致性可知，(2.17)
中的软函数需要消失：

$ cal(S)^(\[ 0 \]) \( delta thin q \) #scale(x: 180%, y: 180%)[\|]_(epsilon.alt arrow.r q) = cases(delim: "{", quad thin sum_(a = 1)^n e_a = 0 thin \, & upright("光子，"), thin thin thin g / sqrt(2) \( 1 - 1 \) = 0 thin \, & upright("胶子，"), kappa thin q_mu sum_(a = 1)^n p_a^mu = 0 thin \, & upright("引力子。 ")) $

它们确实消失了，这是由于电磁情形下的总电荷守恒，或引力情形下的总动量守恒（前提是引力耦合对所有物质都是普适的）。因此这些软定理与时空--物质的基本对称性有着密切的联系。

=== 软定理的旋量--螺旋度表述
<软定理的旋量螺旋度表述>
将领头软定理转化为色序胶子和引力子情形的旋量--螺旋度语言是有益的。领头阶软因子化表述为
$ A_n^(upright("tree")) \( dots.h \, a \, delta q^plus.minus \, b \, dots.h \) arrow.r^(delta arrow.r 0) cal(S)^(\[ 0 \]) \( a \, q^plus.minus \, b \) thin A_(n - 1)^(upright("tree")) \( dots.h \, a \, b \, dots.h \) thin . $
因子化后的软函数依赖于软胶子的动量和螺旋度，以及色序近邻 $a$ 和 $b$
的动量。然而，它与近邻腿的螺旋度和粒子类型无关。 通过考察 MHV
振幅的软极限，容易确立

$ cal(S)_(upright("YM"))^(\[ 0 \]) \( a \, q^(+) \, b \) = g frac(chevron.l a b chevron.r, chevron.l a q chevron.r chevron.l q b chevron.r) thin . $

通过宇称变换，与 (2.8) 类似，我们得到

$ cal(S)_(upright("YM"))^(\[ 0 \]) \( a \, q^(-) \, b \) = - g frac(\[ a b \], \[ a q \] \[ q b \]) thin . $

这两个结果也可以直接由 (2.17) 得出。在引力子的情形下，我们推得

$ cal(S)_(upright("GR"))^(\[ 0 \]) \( q^(+ +) \, 1 \, dots.h \, n \) = kappa sum_(a = 1)^n frac(chevron.l x a chevron.r chevron.l y a chevron.r \[ q a \], chevron.l x q chevron.r chevron.l y q chevron.r chevron.l a q chevron.r) thin \, $

其中 $x$ 和 $y$ 是与软腿的极化矢量相关联的任意参考旋量。

#exer-box("2.2")[
#strong[旋量--螺旋度形式中的软函数]

从式~(2.17) 出发，在旋量--螺旋度形式中推导色序胶子和引力子的领头软函数。
解答参见 第~5 章。
]
=== 次领头软定理
<次领头软定理>
值得注意的是，普适的软因子化在规范理论中一直保持到次领头阶（$cal(O) #scale(x: 120%, y: 120%)[\(] delta^0 #scale(x: 120%, y: 120%)[\)]$），甚至在引力情形下一直保持到次次领头阶（$cal(O) #scale(x: 120%, y: 120%)[\(] delta #scale(x: 120%, y: 120%)[\)]$），参见~(2.16)。这里我们只给出结果。它们同样可以通过对规范不变性的细致研究以及自洽性论证来推导~\[4,
5\]。新颖之处在于，次领头软函数（必然地）不再是真正的函数，而是外部门动量数据上的。这些算符随后作用于已因子化的硬散射振幅。
具体而言，对于极化为 $epsilon.alt^mu$ 的软光子
$q^mu$，其下次领头软算符为

$ cal(S)_(upright("EM"))^(\[ 1 \]) \( q \) = sum_(a = 1)^n e_a frac(epsilon.alt_mu q_nu thin J_a^(mu nu), p_a dot.op q) thin \, $

其中局域角动量算符为
$ J_a^(mu nu) = 2 thin p_a^(\[ mu) frac(partial, partial p_(a \, thin nu \])) + 2 thin epsilon.alt_a^(\[ mu) frac(partial, partial epsilon.alt_(a \, thin nu \])) thin . $
上式中的 $\[ mu nu \]$ 表示权重为 1 的反对称化，见附录 A。
类似地，对于色序的软胶子我们有

$ cal(S)_(upright("YM"))^(\[ 1 \]) \( n \, q \, 1 \) = - upright(i) g / sqrt(2) (frac(epsilon.alt_mu q_nu thin J_1^(mu nu), p_1 dot.op q) - frac(epsilon.alt_mu q_nu thin J_n^(mu nu), p_n dot.op q)) thin \, $

而对于软引力子，我们则有如下形式的次次领先和次次次领先软算符

#equnnum[$ cal(S)_(upright("GR"))^(\[ 1 \]) \( q \) = - upright(i) kappa sum_(a = 1)^n frac(epsilon.alt dot.op p_a \, epsilon.alt_mu q_nu thin J_a^(mu nu), p_a dot.op q) thin \, quad cal(S)_(upright("GR"))^(\[ 2 \]) \( q \) = - frac(kappa, 2) sum_(a = 1)^n frac([\( epsilon.alt_mu q_nu thin J_a^(mu nu) \)]^2, p_a dot.op q) thin . $]

同样地，可以证明这些次领先软算符与规范不变性是一致的。对于规范理论算符而言，由于
$J^(mu nu)$ 的反对称性，这一点是平凡的；而引力情形下
$cal(S)_(upright("EM"))^(\[ 1 \]) \( q \)$
的规范不变性则引导我们得到总角动量守恒，

$ cal(S)_(upright("GR"))^(\[ 1 \]) \( q \) #scale(x: 180%, y: 180%)[\|]_(epsilon.alt arrow.r q) = - upright(i) kappa thin epsilon.alt_mu q_nu thin sum_(a = 1)^n J_a^(mu nu) = 0 thin \, $

它与领先阶的总动量守恒完美契合。因此，引力软定理与散射振幅的庞加莱不变性直接相关。
用旋量--螺旋度变量表示，次次领先软算符具有形式

#equnnum[$ cal(S)_(upright("YM"))^(\[ 1 \]) \( n \, q^(+) \, 1 \) &= g \( frac(\[ q partial_n \], chevron.l q n chevron.r) - frac(\[ q partial_1 \], chevron.l q 1 chevron.r) \) \ cal(S)_(upright("GR"))^(\[ 1 \]) \( q^(+) \, 1 \, dots.h \, n \) &= frac(kappa, 2) sum_(a = 1)^n frac(\[ a q \], chevron.l a q chevron.r) \( frac(chevron.l a x chevron.r, chevron.l q x chevron.r) + frac(chevron.l a y chevron.r, chevron.l q y chevron.r) \) \[ q partial_a \] thin . $]

其中与前面一样，$x$ 和 $y$ 是任意参考旋量。次次次领先引力算符用旋量--螺旋度变量表示如下

$ cal(S)_(upright("GR"))^(\[ 2 \]) \( q^(+) \, 1 \, dots.h \, n \) = kappa / 2 sum_(a = 1)^n frac(\[ a q \], chevron.l a q chevron.r) \[ q partial_a \]^2 thin \, $

它是在~\[3\] 中被找到的。

次领先软定理的一个重要的微妙之处在于，要平衡带软腿的 $\( n + 1 \)$
点振幅的总动量守恒与因子化后的 $n$ 点硬振幅。软因子化~(2.15)
实际上是一个涉及 δ 函数的分布恒等式：

$ delta^(\( D \)) \( delta thin q + P \) thin cal(A)_(n + 1)^(upright("tree")) \( delta thin q \, { p_a } \) arrow.r^(delta arrow.r 0) & \ S \[ delta thin q \, { p_a } \] thin & delta^(\( D \)) \( P \) thin cal(A)_n^(upright("tree")) \( 1 \, dots.h \, n \) + cal(O) #scale(x: 120%, y: 120%)[\(] delta^j #scale(x: 120%, y: 120%)[\)] thin \, $

其中 $P = p_1 + dots.h + p_n$，而对规范理论或引力分别有 $j = 1$ 或
$2$。这实际上意味着
$ S \[ delta thin q \, { p_a } \] thin delta^(\( D \)) \( P \) = delta^(\( D \)) \( delta thin q + P \) thin S \[ delta thin q \, { p_a } \] thin \, $

由此可以利用 (2.16) 对软函数 $S \[ delta thin q \, { p_a } \]$ 的
$delta$ 展开施加强有力的约束。它要求次领头项必须是微分算符，甚至上述次次领先软算符
的函数形式也由领头软函数的知识所确定~\[4\]。

#exer-box("2.3")[
#strong[由共线极限和软极限得到的 $macron(q) q g g g$ 振幅]

在第~1章中，我们利用色序费曼规则建立了如下涉及无质量夸克与反夸克的色序
$macron(q) q g g$ 振幅：
$ A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(+) \, 4^(+) \) = 0 thin \, $
$ A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \) = - upright(i) g^2 frac(chevron.l 13 chevron.r^3 thin chevron.l 23 chevron.r, chevron.l 12 chevron.r thin chevron.l 23 chevron.r thin chevron.l 34 chevron.r thin chevron.l 41 chevron.r) thin . $
利用这些结果以及上文讨论过的胶子腿的分裂与软因子化性质，猜测五点单夸克线树级振幅
$A_(macron(q) q g g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, 5^(+) \)$
的形式。并用所有已知的因子化性质来检验你的猜测。

你能把猜测推广到 $n$ 粒子分振幅
$A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(+) \, dots.h \, n^(+) \)$
和
$A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, dots.h \, n^(+) \)$
吗？ 解答见第~5章。
]
== 胶子振幅的 BCFW 递推
布里托--卡卡佐--冯--维滕（Britto-Cachazo-Feng-Witten，BCFW）递推关系~\[6,
7\]
是由低点数振幅计算高点数树级振幅的一种高效方法。它并不利用费曼规则，而是巧妙地利用散射振幅的因子化性质~(2.3)，在区域动量趋于在壳时建立在幺正性的基础之上。正如我们将要看到的，我们对式~(1.170)
和~(1.171)
中胶子（以及引力子）三点振幅的了解，使得以递推方式构造#emph[所有]高点数树级振幅成为可能。首先，让我们专注于色序的情形，而将引力子的讨论留待稍后。

递推的核心思想是：对一个色序振幅中两个相邻的动量，在#emph[单个]复变量
$z$ 上进行形变，从而把该振幅的奇点映射为 $z in bb(C)$ 中的极点。对于树级
$n$ 胶子振幅
$A_n \( p_1 \, dots.h p_n \)$，我们引入如下两个任意相邻粒子（不失一般性取为
$1$ 和 $n$）的螺旋度旋量的复位移：
$  & lambda_1 arrow.r hat(lambda)_1 \( z \) = lambda_1 - z lambda_n thin \, #h(2em) tilde(lambda)_1 arrow.r tilde(lambda)_1 thin \,\ & lambda_n arrow.r lambda_n thin \, #h(2em) #h(2em) #h(2em) #h(2em) tilde(lambda)_n arrow.r hat(tilde(lambda))_n \( z \) = tilde(lambda)_n + z tilde(lambda)_1 thin . $
我们用帽号表示经过位移的、依赖于 $z$ 的量。这一位移通常被称为
$\[ n thin 1 chevron.r$ 位移。它导致动量的形变，
$ p_1^(dot(alpha) alpha) arrow.r hat(p)_1^(dot(alpha) alpha) \( z \) = tilde(lambda)_1^(dot(alpha)) thin \( lambda_1 - z lambda_n \)^alpha thin \, #h(2em) p_n^(dot(alpha) alpha) arrow.r hat(p)_n^(dot(alpha) alpha) \( z \) = \( tilde(lambda)_n + z tilde(lambda)_1 \)^(dot(alpha)) thin lambda_n^alpha thin . $
重要的是，该位移同时保持了整体动量守恒和在壳条件：
$ hat(p)_1 \( z \) + hat(p)_n \( z \) = p_1 + p_n thin \, #h(2em) hat(p)_1^2 \( z \) = 0 thin \, #h(2em) hat(p)_n^2 \( z \) = 0 thin . $
$\[ n thin 1 chevron.r$ 位移生成了一个单参数振幅族，
$ A_n \( z \) := A_n #scale(x: 120%, y: 120%)[\(] hat(p)_1 \( z \) \, p_2 \, dots.h \, p_(n - 1) \, hat(p)_n \( z \) #scale(x: 120%, y: 120%)[\)] thin . $
注意，(2.35) 中的 $hat(p)_1$ 和 $hat(p)_n$
现在是复的，因为其所依赖的螺旋度旋量 $lambda_(1 \, n)$ 和
 $tilde(lambda)_(1 \, n)$ 已不再是彼此的复共轭。这使得式 (1.170) 和 (1.171)
 中涉及这些态的三点振幅不再为零。它们将成为递推关系的种子。 变形振幅
$A_n \( z \)$ 具有怎样的解析性质？因子化意味着变形振幅 $A_n \( z \)$ 在
$z$ 中恰好有 $n - 3$ 个极点。利用区域动量
$P_i := sum_(j = 1)^(i - 1) p_j$，这 $n - 3$ 个极点具有形式
$ frac(upright(i), hat(P)_i^2 \( z \)) & := frac(upright(i), P_i^2 - z thin chevron.l n \| P_i \| 1 \]) = - frac(1, chevron.l n \| P_i \| 1 \]) frac(upright(i), z - z_(P_i)) thin \, $
其中
$hat(P)_i \( z \) = hat(p)_1 \( z \) + p_2 + dots.h.c p_(i - 1)$，以及

$ z_(P_i) = frac(P_i^2, chevron.l n \| P_i \| 1 \]) thin \, #h(2em) quad forall i in { 3 \, dots.h \, n - 1 } thin . $

#fig-box("2.3", "/figures/fig_ch2_trees_03.pdf", [$z$ 形变振幅 $A_n \( z \)$ 的分解。])

注意，任何包含 $hat(p)_1 \( z \)$ 和 $hat(p)_n \( z \)$ 的区域动量，由
(2.36) 可知与 $z$ 无关，因此不可能贡献 $z$-极点。这就是我们只找到
$n - 3$ 个极点的原因。由此可知，当 $z arrow.r z_(P_i)$ 时，振幅
$A_n \( z \)$ 按如下方式因子化
$ A_n(z) arrow.r.long^(z -> z_(P_i)) frac(upright(i), hat(P)_i^2 (z)) sum_h A_L \[ hat(1)(z_(P_i)), 2, dots.h.c, i - 1, -hat(P)^(-h)(z_(P_i)) \] \
  quad thin A_R \[ hat(P)^h (z_(P_i)), i, dots.h.c, n - 1, hat(n)(z_(P_i)) \] thin , $
如图~2.3 所示。对 $h$ 的求和遍及在 $A_L$ 与 $A_R$
之间传播的所有可能的螺旋度态
$h$，其具体形式依赖于所考虑理论的场内容。对于胶子，它是
$h = { + 1 \, - 1 }$ 上的求和。 最后我们只关心未变形的振幅，即
$A_n \( z = 0 \)$，而我们可以利用复分析，从 $A_n \( z \)$
的留白的知识来构造它：
$ A_n \( z = 0 \) & = frac(1, 2 pi upright(i)) integral.cont_(C_0) #h(-1em) frac(upright(d) z, z) thin A_n \( z \)\ & = sum_(i = 2)^(n - 1) sum_(h = plus.minus) A_L^(- h) \( z_(P_i) \) upright(i) / P_i^2 A_R^h \( z_(P_i) \) + upright(R e s) \( z = oo \) thin . $

#fig-box("2.4", "/figures/fig_ch2_trees_04.pdf", [利用 Cauchy 定理得到 式~(2.41) 后，我们可以将初始圆 $C_0$

推向无穷远，从而按顺时针方向环绕其余各极点。])

这里 $C_0$ 是围绕 $z = 0$ 的一个小圆，它只包含原点附近的极点。为了得到
(2.41)，我们把它变形为无穷远处的一个大圆， 现在它以相反的
方向环绕复平面中所有的极点 $z_(P_i)$。参见图 2.4。 若当 $z arrow.r oo$
时 $A_n \( z \) arrow.r 0$，我们就可以丢掉边界项
$upright(R e s) \( z = oo \)$。
正如我们稍后要论证的，对规范理论而言，在某些条件下正是如此。

#gray-box[
#strong[胶子振幅的 BCFW 递推关系。] 在这一假设下，我们得到 BCFW
递推关系~\[7\]：

$ A_n \( 1 \, dots.h \, n \) = & sum_(i = 3)^(n - 1) sum_(h = plus.minus) A_i #scale(x: 180%, y: 180%)[\(] hat(1) \( z_(P_i) \) \, 2 \, dots.h \, - hat(P)_i^(- h) \( z_(P_i) \) #scale(x: 180%, y: 180%)[\)]\ & quad upright(i) / P_i^2 thin A_(n + 2 - i) #scale(x: 180%, y: 180%)[\(] hat(P)_i^h \( z_(P_i) \) \, i \, dots.h \, n - 1 \, hat(n) \( z_(P_i) \) #scale(x: 180%, y: 180%)[\)] thin \, $

其中 $z_(P_i)$ 由 (2.39) 定义，且
$P_i = p_1 + p_2 + dots.h + p_(i - 1)$。
这个关系是构造性的：出现在右边的振幅的粒子数比初始的 $A_n$
更少。因此，以种子三点胶子振幅 (1.170) 和
(1.171)，我们就可以用这个关系自助地构造出 $n$-胶子
树级振幅，而完全不需要使用费曼图！
更进一步，我们的基石------三点振幅------仅由螺旋度
标度论证就得到了，正如第~1.11.3 节所讨论的。
在这一推导中我们选择移动两条相邻的外线 $hat(1)$ 和
$hat(n)$。事实上，也可以移动不相邻的外线，甚至移动多于两条外线，
从而得到其他的递推关系，例如参见~\[8, 9\]。
]
一个悬而未决的问题是 (2.41) 中边界项的消失。为此我们需要有
$ frac(1, 2 pi upright(i)) integral.cont_oo frac(d z, z) thin A_n \( z \) = 0 thin \, $
而这进而要求振幅在大 $z$ 处按 $A_n \( z \) tilde.op z^(- 1)$ 衰减。
事实上，大 $z$ 行为取决于被移位腿的螺旋度，并且可以证明
$ A #scale(x: 120%, y: 120%)[\(] hat(1)^(+) \, hat(n)^(-) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) 1 / z thin \, #h(2em) A #scale(x: 120%, y: 120%)[\(] hat(1)^(+) \, hat(n)^(+) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) 1 / z thin \, #h(2em) A #scale(x: 120%, y: 120%)[\(] hat(1)^(-) \, hat(n)^(-) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) 1 / z thin \, #h(2em) $
然而
$A #scale(x: 120%, y: 120%)[\(] hat(1)^(-) \, hat(n)^(+) #scale(x: 120%, y: 120%)[\)] #h(-1em) tilde.op^(z arrow.r oo) #h(-1em) z^3$，因此这是一种被禁止的
$\[ n 1 chevron.r$ 移位。
下面我们证明第一个关系式；其余的标度行为推导起来更具技术性， 可在~\[10\]
中找到。

=== 大 $z$ 衰减
<大-z-衰减>
为了估计一般树级振幅的大 $z$ 行为，我们 进行基于费曼图的分析。
在一般色序的振幅中，$z$ 依赖性有三个来源：传播子、相互作用顶点
以及极化矢量。 考虑对树级 $n$ 胶子振幅有贡献的一个一般图形（假定
$hat(1)$ 与 $hat(n)$ 为相邻腿）。 $z$ 依赖性仅出现在从 $hat(1)$ 到
$hat(n)$ 的路径上，见图~2.5。
沿这条路径，每个三胶子顶点由于对动量是线性的，至多贡献一个因子
$z$，而四胶子顶点不作贡献，路径上所有传播子各贡献一个因子 $1 \/ z$。

#fig-box("2.5", "/figures/fig_ch2_trees_05.pdf", [一般图的时间分量缩放：在从 $hat(1)$ 到 $hat(n)$ 的路径上，传播子缩放为

$1 \/ z$，三点顶点缩放为 $z$，而四点顶点不缩放。此示例图缩放为

$1$。然而，如果将四点顶点替换为三点顶点，则其将缩放为

$z$。在此基础上，我们还需要考虑极化矢量的时间分量缩放。])

我们可以通过考虑具有最高 $z$ 幂次的图形来导出 $z$ 标度的上界。
这发生在从 $hat(1)$ 到 $hat(n)$ 的路径包含三价顶点的情形。
此时容易看出该图形按 $z$ 标度：
$ #inlineimg("/figures/inline/ch2_trees_03.pdf") tilde.op z thin . $ 最后，还存在来自腿 $1$
和 $n$ 处极化矢量的额外 $z$ 依赖性：
$ epsilon.alt_1^(+ alpha dot(alpha)) = - sqrt(2) thin frac(tilde(lambda)_1^(dot(alpha)) mu_1^alpha, chevron.l hat(lambda)_1 \( z \) mu_1 chevron.r) tilde.op 1 / z thin \, #h(2em) epsilon.alt_1^(- alpha dot(alpha)) = sqrt(2) thin frac(hat(lambda)_1^alpha \( z \) tilde(mu)_1^(dot(alpha)), \[ lambda_1 mu_1 \]) tilde.op z thin \, $
$ epsilon.alt_n^(+ alpha dot(alpha)) = - sqrt(2) thin frac(hat(tilde(lambda))_n^(dot(alpha)) \( z \) mu_n^alpha, chevron.l lambda_n mu_n chevron.r) tilde.op z thin \, #h(2em) epsilon.alt_n^(- alpha dot(alpha)) = sqrt(2) thin frac(lambda_n^alpha tilde(mu)_n^(dot(alpha)), \[ hat(lambda)_n \( z \) mu_n \]) tilde.op 1 / z thin . $
因此，在计入所有 $z$
依赖来源后，我们得出结论：单个图在最坏情况下具有如下标度
$  & A #scale(x: 120%, y: 120%)[\(] hat(1)^(+) \, hat(n)^(-) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) 1 / z thin \, #h(2em) #h(2em) &  & A #scale(x: 120%, y: 120%)[\(] hat(1)^(+) \, hat(n)^(+) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) z thin \,\ & A #scale(x: 120%, y: 120%)[\(] hat(1)^(-) \, hat(n)^(-) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) z thin \, #h(2em) #h(2em) &  & A #scale(x: 120%, y: 120%)[\(] hat(1)^(-) \, hat(n)^(+) #scale(x: 120%, y: 120%)[\)] tilde.op^(z arrow.r oo) z^3 thin .\ $
这表明，$\[ - + chevron.r$-移位具有所需的衰减性质，使我们能够在 BCFW
公式~(2.42) 中略去无穷远处的边界项。根据循环对称性，总能找到一对
${ hat(1)^(+) \, hat(n)^(-) }$。 事实上，上述界过于保守。文献~\[10\]
表明，一旦对所有费曼图求和，$\[ + + chevron.r$ 和
$\[ - - chevron.r$-移位也会给出总的 $1 \/ z$ 标度，因为按 $z$ 或 $1$
标度的项会相互抵消。 一般而言，只有 $\[ + - chevron.r$-移位会给出非零的
$upright("Res") \( z = oo \)$，因此不能将其用作 BCFW 递推的基础。

== 引力及其他理论中的 BCFW 递推
<引力及其他理论中的-bcfw-递推>
我们能否将 BCFW 递推推广到其他量子场论？如果我们分析第~2.2
节中的推导，就会发现建立它只需要两个要素：

+ 当外部动量任一子集之和的平方为零时，树级振幅会在简单极点处因子化。尽管对于色序振幅，我们只需考虑相邻通道，但这一点对
  BCFW
  递推的推导并非必不可少：因子化是一个完全普遍的性质，而这正是所需的全部条件。

+ 形变振幅 $A_n \( z \)$ 在无穷远处按 $1 \/ z$
  衰减。这取决于具体理论，并与其紫外行为有关。

因此，为了不借助色序，而是根据其因子化性质递归地构造树级振幅，我们需要考虑所有可能出现的多粒子通道。我们因此将区域动量推广为包含动量
${ p_1 \, dots.h \, p_n }$ 的任意子集 $I$，
$ P_I^mu := sum_(i in I) p_i^mu thin . $ 只要
$P_I^2 = 0$，就存在一个极点；而且，若使用两粒子 BCFW 移位，集合 $I$
必须只包含被移位动量中的一个，使得 $P_I^2$ 依赖于 $z$。
具体而言，在引力理论中，对外线 $1$ 和 $n$ 按 (2.34)
所示方式进行移位时，BCFW 递推具有如下形式~\[11, 12\]
$ M_n = sum_Q sum_(h = plus.minus plus.minus) M_L #scale(x: 180%, y: 180%)[\(] hat(1) \( z_(P_Q) \) \, Q \, - hat(P)_Q^(- h) \( z_(P_Q) \) #scale(x: 180%, y: 180%)[\)] upright(i) / P_Q^2 thin M_R #scale(x: 180%, y: 180%)[\(] hat(P)_Q^h \( z_(P_Q) \) \, macron(Q) \, hat(n) \( z_(P_Q) \) #scale(x: 180%, y: 180%)[\)] thin \, $

其中第一个求和遍历 ${ p_2 \, dots.h \, p_(n - 1) }$ 中动量的子集
$Q$，$macron(Q)$ 是 $Q$ 的补集，且 $P_Q = p_1 + sum_(i in Q) P_i$。
同样，该递推仅对以下 $\[ n 1 chevron.r$ 移位有效

$ \| hat(1) chevron.r = \| 1 chevron.r - z \| n chevron.r thin \, #h(2em) \| hat(n) \] = \| n \] + z \| 1 \] thin \, $

它们属于 $\[ - + chevron.r$、$\[ + + chevron.r$ 和 $\[ - - chevron.r$
类型。其推导见~\[10\]。

最后，我们指出，BCFW 递推可以推广到有质量理论~\[13,
14\]（将在第~2.5~节讨论），也可以推广到 QCD
和引力中单圈振幅的有理部分~\[15, 16, 17, 18, 19\]以及形状因子~\[20,
21\]。在超对称杨--米尔斯理论中，可以给出 BCFW 递推的一个超对称版本~\[22,
23\]。事实上，该递推可以解析求解~\[24\]。

== 由 BCFW 递推关系得到 MHV 振幅
#label("sect:MHVfrom BCFW")
=== Parke--Taylor 公式的证明
<parketaylor-公式的证明>
作为色序的 BCFW 递推~(2.42) 的一个应用，我们现在推导 MHV 振幅的
Parke--Taylor 公式~(1.191)。
我们从第~1.11~节已经知道，通过显式计算，该公式对 $n = 3$ 和 $n = 4$
成立。 因此，我们将用归纳法证明该公式正确。 这里我们专注于粒子 $n$ 和
$1$ 具有负螺旋度的情形，并执行~(2.34) 中的 $\[ n 1 chevron.r$
移位。正如第~2.1.1~节所讨论的，MHV
振幅不存在多粒子因子化。因此，只有图~2.6~中的两个 BCFW 图对~(2.42) 的
BCFW 递推有贡献。

#fig-box("2.6", "/figures/fig_ch2_trees_06.pdf", [贡献于 $upright("MHV")_n$ 振幅的两个 BCFW 图。实际上，图

$\( upright("II") \)$ 不贡献。])

我们回顾一下 $\[ n 1 chevron.r$ 平移，

而 $\| hat(1) \] = \| 1 \]$ 和 $\| hat(n) chevron.r = \| n chevron.r$
保持不变。

事实上，图 $\( upright("II") \)$ 没有贡献。这里，右图属于
$overline(upright("MHV"))_3$ 类型。 其分子为
$\[ hat(P) \| n - 1 \]^3$，参见~(1.171)，并且为零：

$ \[ n - 1 \| hat(P) \] = frac(\[ n - 1 \| hat(P) \| n chevron.r, chevron.l hat(P) thin n chevron.r) = frac(\[ n - 1 \| \( P - z thin \| 1 \] thin chevron.l n \| \) \| n chevron.r, chevron.l hat(P) thin n chevron.r) = frac(\[ n - 1 \| P \| n chevron.r, chevron.l hat(P) thin n chevron.r) =^(P = - p_(n - 1) - p_n) 0 thin . $

事实上，这一为零现象与以下观察一致：$overline(upright("MHV"))_3$
的左手旋量共线运动学假设，即
$chevron.l \( n - 1 \) \| hat(n) chevron.r = chevron.l \( n - 1 \) \| n chevron.r = 0$，会迫使两个动量
$p_(n - 1)$ 和 $p_n$ 共线，$p_(n - 1) parallel p_n$。 对于 $n$
粒子运动学而言，这是一个不一致的假设。对于图 $\( upright("I") \)$
而言，这并不构成问题；其中相应的条件为
$chevron.l 2 \| hat(1) chevron.r = 0$，由于
$\| hat(1) chevron.r eq.not \| 1 chevron.r$，它并不意味着 $p_1$ 和 $p_2$
共线。

因此，只有 BCFW 图 $\( upright("I") \)$ 有贡献，其中 $A_L$ 是一个三点
$overline(upright("MHV"))$ 振幅，$A_R$ 是一个 $\( n - 1 \)$ 点 MHV
振幅。 由 (2.39) 可知，极点的位置为
$ z_P = frac(\( p_1 + p_2 \)^2, chevron.l n \| P \| 1 \]) = frac(chevron.l 12 chevron.r \[ 2 1 \], chevron.l n 2 chevron.r \[ 2 1 \]) = frac(chevron.l 12 chevron.r, chevron.l n 2 chevron.r) thin . $
随后，振幅 $A_L$ 和 $A_R$ 由下式给出
$  & A_L = A_3^(overline(upright("MHV"))) #scale(x: 120%, y: 120%)[\(] hat(1)^(-) \, 2^(+) \, - hat(P)^(+) #scale(x: 120%, y: 120%)[\)] = upright(i) g frac(\[ 2 \( - hat(P) \) \]^3, \[ hat(1) 2 \] \[ \( - hat(P) \) hat(1) \]) thin \,\ & A_R = A_(n - 1)^(upright("MHV")) #scale(x: 120%, y: 120%)[\(] hat(P)^(-) \, 3^(+) \, 4^(+) \, dots.h \( n - 1 \)^(+) \, hat(n)^(-) #scale(x: 120%, y: 120%)[\)] = - upright(i) g^(n - 3) frac(chevron.l hat(n) hat(P) chevron.r^3, chevron.l hat(P) 3 chevron.r chevron.l 34 chevron.r dots.h.c chevron.l \( n - 1 \) hat(n) chevron.r) thin . $
利用 (1.113)、在我们的 $\[ n 1 chevron.r$ 平移（2.51）中 $lambda_n$ 和
$tilde(lambda)_1$ 未被平移这一事实，以及
$ chevron.l hat(n) hat(P) chevron.r \[ hat(P) 2 \] = chevron.l n hat(1) chevron.r thin \[ 12 \] = chevron.l n 1 chevron.r thin \[ 12 \] thin \, #h(2em) chevron.l 3 hat(P) chevron.r thin \[ hat(P) 1 \] = chevron.l 32 chevron.r thin \[ 2 hat(1) \] = chevron.l 32 chevron.r thin \[ 21 \] thin \, $

我们得到
$ A_L frac(upright(i), \( p_1 + p_2 \)^2) A_R & = upright(i) g^(n - 2) frac(chevron.l n 1 chevron.r^3 thin \[ 12 \]^3, \[ 12 \] \[ 21 \] chevron.l 32 chevron.r \[ 21 \] thin chevron.l 12 chevron.r chevron.l 34 chevron.r dots.h.c chevron.l \( n - 1 \) thin n chevron.r)\ & = - upright(i) g^(n - 2) frac(chevron.l n 1 chevron.r^4, chevron.l 12 chevron.r dots.h.c chevron.l n 1 chevron.r) med \, $
这与所选螺旋度下的猜想~(1.191)相符。这就证明了 相邻负螺旋度态的
Parke--Taylor 公式。

=== 四引力子 MHV 振幅
<四引力子-mhv-振幅>
作为第二个例子，我们利用非色序振幅的 BCFW 递推~(2.50)计算四引力子振幅
$M_4 \( 1^(- -) \, 2^(- -) \, 3^(+ +) \, 4^(+ +) \)$。为此我们执行
$\[ 2^(- -) 1^(- -) chevron.r$ 移位，

由于当 $n > 3$ 时 $M_n \( - - \, + + \, dots.h \, + + \) = 0$，我们在
BCFW 递推中同样只找到两个信道，如图~2.6 所示，其中带帽的腿 $hat(n)$
现在被 $hat(2)$ 所取代，而正螺旋度的腿则对其求和。尽管如此，关于
$\( upright("II") \)$
型图消失的同一论证仍然适用。因此，对于四点引力子振幅这一特殊情形，我们有
$ M_4 \( 1^(- -) \, 2^(- -) \, 3^(+ +) \, 4^(+ +) \) = #inlineimg("/figures/inline/ch2_trees_04.pdf") + \( 3 arrow.l.r 4 \) thin \, $

其中 $P = - p_1 - p_3$。代入三引力子振幅~(1.178)，并令 $kappa = 1$，则

现在利用 $hat(P) = p_2 + p_4 + z \| 2 chevron.r \[ 1 \|$ 可得
$chevron.l 2 \| hat(P) \| 3 \] = chevron.l 24 chevron.r \[ 43 \]$ 和
$chevron.l 4 \| hat(P) \| 1 \] = chevron.l 42 chevron.r \[ 21 \]$。因此，$z$
的依赖性消去！代入这两个关系，得到

$ M_4 \( 1^(- -) \, 2^(- -) \, 3^(+ +) \, 4^(+ +) \) = upright(i) frac(\[ 34 \]^6, \[ 12 \]^2) (frac(chevron.l 24 chevron.r^2, chevron.l 13 chevron.r \[ 31 \]^3) + frac(chevron.l 23 chevron.r^2, chevron.l 14 chevron.r \[ 41 \]^3)) thin \, $
其中 $s_(i j) = \( p_i + p_j \)^2$。
虽然这就是最终结果，但也可以用曼德尔施塔姆变量来写

$ s = \( p_1 + p_2 \)^2 thin \, quad t = \( p_2 + p_3 \)^2 thin \, quad u = \( p_1 + p_3 \)^2 thin . $
这样做最终得到紧凑结果（重新引入耦合常数）

$ M_4 \( 1^(- -) \, 2^(- -) \, 3^(+ +) \, 4^(+ +) \) = upright(i) kappa^2 thin frac(chevron.l 12 chevron.r^4 \[ 34 \]^4, s t u) thin \, $
具有特殊的极点结构。正确的螺旋度标度行为可以容易地加以验证。与胶子的类似，MHV
$n$-引力子树图级振幅的闭合表达式也可以被推测出来，并通过 BCFW
递推关系加以证明。然而，其推导更为复杂，可参见~\[25\]。

#exer-box("2.4")[
#strong[六胶子分螺旋度 NMHV 振幅]

利用 BCFW 递推关系以及我们对 MHV
振幅的了解，求出第一个非平凡的次大螺旋度破缺（next-to-maximally-helicity-violating，NMHV）振幅
#equnnum[$ A_6^(upright(t r e e)) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) $]
对两个螺旋度态 $1^(+)$ 和 $6^(-)$ 进行形变，并证明
$ A_6^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, & 5^(-) \, 6^(-) \) = upright(i) g^4 #scale(x: 240%, y: 240%)[\(] frac(chevron.l 6 \| P_12 \| 3 \]^3, chevron.l 61 chevron.r chevron.l 12 chevron.r \[ 34 \] \[ 45 \] \[ 5 \| P_16 \| 2 chevron.r) frac(1, \( p_6 + p_1 + p_2 \)^2)\ & #hide[$=$] + frac(chevron.l 4 \| P_56 \| 1 \]^3, chevron.l 23 chevron.r chevron.l 34 chevron.r \[ 16 \] \[ 65 \] \[ 5 \| P_16 \| 2 chevron.r) frac(1, \( p_5 + p_6 + p_1 \)^2) #scale(x: 240%, y: 240%)[\)] thin \, $

其中 $P_(i j) = p_i + p_j$。解答见第~5 章。
]
#exer-box("2.5")[
#strong[六胶子分螺旋度振幅的软极限]

检验式 (2.61) 所给的六胶子分螺旋度振幅在外部腿 $5$
的软极限下的一致性。解答见第~5 章。
]
== 含大质量粒子的 BCFW 递推
到目前为止，我们只把注意力限制在涉及无质量粒子的振幅上，即胶子、引力子以及无质量费米子和标量。
然而，涉及有质量粒子的散射振幅在物理中具有十分重要的意义，因此人们也为这种情形设计了在壳递推。
这里我们聚焦于同时涉及有质量带色物质场的色序规范理论振幅（对于色序振幅而言，物质场所属的表示无关紧要）。具体地，我们考虑包含至少两个无质量胶子的振幅，为便于讨论，取这两个胶子相邻，比如位于位置
$1$ 和 $n$，再加上 $n - 2$ 个有质量态：

$ A_n \( p_1 \, p_2 \, dots.h \, p_n \) thin \, #h(2em) p_1^2 = 0 = p_n^2 thin \, #h(2em) p_i^2 = m_i^2 thin . $

现在我们来看，第 2.2 节中导出的 BCFW
在壳递推如何推广到含质量粒子的规范理论振幅。我们的阐述将紧密遵循文献~\[13\]。

与前面式 (2.34) 中一样，我们考虑对位置 $1$ 和 $n$
处的类光胶子动量作参数为 $z in bb(C)$ 的复平移，

$ hat(p)_1 \( z \) = p_1 - z \| n chevron.r \[ 1 \| thin \, #h(2em) hat(p)_n \( z \) = p_n + z \| n chevron.r \[ 1 \| thin . $

这意味着区域动量 $P_i := p_1 + dots.h p_(i - 1)$ 发生 $z$ 平移，
$ hat(P)_i \( z \) = P_i - z \| n chevron.r \[ 1 \| thin \, #h(2em) i in { 3 \, dots.h \, n - 1 } thin \, $
它同样出现在式 (2.38) 的 BCFW 递推关系中。 重要的是，在平移下形变外腿
$hat(1)$ 和 $hat(n)$ 的在壳性以及总动量守恒均得以保持。 由于导出 BCFW
递推关系的论证纯粹基于因子化，因此这些论证同样适用于涉及有质量粒子的一般量子场论。
BCFW 递推是通过把形变后的振幅 $A_n \( z \)$ 视为 $z$
的解析函数而得到的。每当与 $z$ 平移后的区域动量 $hat(P)_i \( z \)$
相对应的内部传播子在壳时，振幅就会出现极点。
这一推理在有质量情形下并不改变，即每当某个 $z$
平移后的区域动量在壳时就会出现极点，即 $hat(P)_i^2 \( z \) = m^2$，其中
$i in { 3 \, dots.h \, n - 1 }$。 于是，作为式 (2.38) 的推广，该极点为
#equnnum[$ frac(1, hat(P)_i \( z \)^2 - m_(P_i)^2) = frac(1, \( hat(p)_1 \( z \) + p_2 + dots.h p_(i - 1) \)^2 - m_(P_i)^2) $]
$ = frac(1, P_i^2 - m_(P_i)^2 - z chevron.l n \| P_i \| 1 \]) thin \, $

其中 $m_(P_i)$ 是相应的在壳中间粒子的质量。 将 (2.39)
推广后，极点的位置移动为

$ z_(P_i) = frac(P_i^2 - m_(P_i)^2, chevron.l n \| P_i \| 1 \]) thin \, #h(2em) forall i in { 3 \, dots.h \, n - 1 } thin . $

#gray-box[
#strong[有质量粒子情形下的 BCFW 递推关系。] 再次利用图 2.4
中的复分析论证，立即得到包含有质量粒子的振幅的在壳递推关系：

$ A_n \( 1 \, dots.h \, n \) = sum_(i = 3)^(n - 1) sum_(s in s_(upright(P))) & thin A_L #scale(x: 120%, y: 120%)[\(] hat(1) \( z_(P_i) \) \, 2 \, dots.h \, i - 1 \, - hat(P)^(macron(s)) \( z_(P_i) \) #scale(x: 120%, y: 120%)[\)] frac(upright(i) thin n_(upright(P)), P_i^2 - m_(P_i)^2)\ & times A_R #scale(x: 120%, y: 120%)[\(] hat(P)^s \( z_(P_i) \) \, i \, dots.h \, n - 1 \, hat(n) \( z_(P_i) \) #scale(x: 120%, y: 120%)[\)] + upright(R e s) \( z = oo \) thin \, $

其中，求和现在遍历中间粒子 $upright(P)$ 的自旋 $s_(upright(P))$，而
$n_(upright(P))$ 是因子化中出现的、依赖于粒子的常数，如 2.3
之后所述。我们记得，$1$ 和 $n$ 两条外线被假定为无质量的。
]
同样，只有当无穷远点的留数 $upright(R e s) \( z = oo \)$
消失时，该公式才有用。结果表明，只要移位腿的胶子螺旋度不属于
$\[ n^(+) 1^(-) chevron.r$ 类型，情况就是如此，与 (2.48)
中的情形相同。因此，结论为

$ upright(R e s) \( z = oo \) = 0 quad upright("iff") quad \( h_1 \, h_n \) = \( + \, - \) thin \, thin \( + \, + \) thin \, thin \( - \, - \) thin . $

推导见~\[13\]。这使得带质量的 BCFW 递推关系~(2.67) 非常有用。

=== 含胶子和有质量标量的四点振幅
<含胶子和有质量标量的四点振幅>
我们构造一个显式的例子。考虑一个有质量复标量场与规范理论耦合的理论。具体而言，我们想计算涉及两个相邻的正螺旋度胶子和两个标量的四点振幅，

$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \) thin . $

标量的质量为 $m^2$。在无质量极限 $m = 0$ 下，该振幅消失；正如 (1.164)
所示，当把标量替换为无质量费米子时，上述振幅也会以类似方式消失。事实上，上述类型的振幅即使在一圈级的无质量理论中也具有研究价值。在这种情况下，正规化发散的需要促使人们考虑在
$D = 4 - 2 epsilon.alt$
维中传播的内部粒子，而这些粒子可以用质量来建模；我们将在下一章详细讨论这一点。
回到我们的具体例子，我们采用 (2.67)
中的有质量在壳递推。只有标量通道有贡献，

$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \) = A_3 #scale(x: 120%, y: 120%)[\(] hat(1)^(+) \, 2_phi.alt \, - hat(P)_(macron(phi.alt)) #scale(x: 120%, y: 120%)[\)] thin frac(upright(i), P^2 - m^2) thin A_3 #scale(x: 120%, y: 120%)[\(] hat(P)_phi.alt \, 3_(macron(phi.alt)) \, hat(4)^(+) #scale(x: 120%, y: 120%)[\)] thin \, $

因为只含一个标量的振幅为零，$A_3 \( hat(1)^(+) \, 2_phi.alt \, 3^plus.minus \) = 0$。
所需要的只是 $\( phi.alt g macron(phi.alt) \)$ 振幅。 它们来自 (1.151)
中两个带电标量与一个胶子的色序费曼顶点，

$ V_3 \( l_1 \, p^mu \, l_2 \) = #inlineimg("/figures/inline/ch2_trees_05.pdf") = upright(i) g / sqrt(2) thin \( l_2^mu - l_1^mu \) thin \, $

其中 $1$（$2$）分别表示 $macron(phi.alt)$（$phi.alt$）腿。 将其与
(1.124) 中正螺旋度胶子的极化收缩，即可得到在壳三点振幅（取 $g = 1$）

$ A_3 \( l_(1 thin macron(phi.alt)) \, p^(+) \, l_(2 thin phi.alt) \) = - upright(i) frac(chevron.l r \| l_1 \| p \], chevron.l r p chevron.r) = A_3 \( l_(1 thin phi.alt) \, p^(+) \, l_(2 thin macron(phi.alt)) \) thin \, $

其中最后一个等式由反射得到。 注意，这里 $r$
是胶子腿的任意零参考动量，与该理论的局域规范不变性有关。
通过类似的论证，可以确定涉及负螺旋度胶子的三点振幅：
$ A_3 \( l_(1 thin macron(phi.alt)) \, p^(-) \, l_(2 thin phi.alt) \) = - upright(i) frac(chevron.l p \| l_1 \| r \], \[ p r \]) = A_3 \( l_(1 thin phi.alt) \, p^(-) \, l_(2 thin macron(phi.alt)) \) thin . $

在继续递推之前，让我们先处理一个看似严重的问题：式 (2.72) 和 (2.73)
的振幅表面上依赖于参考动量
$r$------这怎么可能呢？结果表明，尽管有其表现形式，式 (2.72) 和 (2.73)
中的振幅实际上与 $r$ 的选取。把初始参考旋量 $\| r chevron.r$ 和
$\| p chevron.r$ 取为外尔旋量空间的一组基，我们就可以把任何一个不同于
$\| r chevron.r$ 的任意参考旋量参数化为
$\| r' chevron.r = alpha \| r chevron.r + beta \| p chevron.r$。显然，(2.72)
在参考旋量的重定标 $\| r chevron.r arrow.r Lambda thin \| r chevron.r$
下是不变的，因此不失一般性，我们可以把
$\| r' chevron.r = \| r chevron.r + gamma \| p chevron.r$
参数化，或者在无穷小意义下写成
$delta_r \| r chevron.r prop \| p chevron.r$。这意味着振幅 (2.72)
在参考旋量 $\| r chevron.r$ 发生变动下的变化为

$ delta_r A_3 \( l_1^(+) \, p^(+) \, l_2^(-) \) prop frac(chevron.l p \| l_1 \| p \], chevron.l r p chevron.r) = 0 thin \, $

其中该式为零源于
$chevron.l p \| l_1 \| p \] = 2 p dot.op l_1 = 0$，这是三点运动学的推论：

$ \( l_1 + p \)^2 = l_2^2 quad arrow.r quad l_1 dot.op p = 0 quad upright("由于") quad l_1^2 = l_2^2 = m^2 thin \, thin p^2 = 0 thin . $

类似的论证同样适用于 (2.73)。我们再次看到三点振幅中的微妙之处：式 (2.72)
和 (2.73) 中的表达式实际上与 $r$ 无关。

#fig-box("2.7", "/figures/fig_ch2_trees_07.pdf", [有质量 $A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \)$

振幅的在壳递推关系。所有外部动量均为出射，$P$ 从右向左传播。])

回到振幅 $A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \)$
的递归构造，我们有 （参见图~2.7）

$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \) & = A_3 #scale(x: 120%, y: 120%)[\(] - hat(P)_(macron(phi.alt)) \, hat(1)^(+) \, 2_phi.alt #scale(x: 120%, y: 120%)[\)] thin frac(upright(i), P^2 - m^2) thin A_3 #scale(x: 120%, y: 120%)[\(] 3_(macron(phi.alt)) \, hat(4)^(+) \, hat(P)_phi.alt #scale(x: 120%, y: 120%)[\)] thin\ & = (upright(i) thin frac(chevron.l r_1 \| hat(P) \| hat(1) \], chevron.l r_1 hat(1) chevron.r)) frac(upright(i), P^2 - m^2) (- upright(i) thin frac(chevron.l r_4 \| p_3 \| hat(4) \], chevron.l r_4 hat(4) chevron.r)) thin \, $

其中 $P = p_1 + p_2$。 这里 $r_(1 \/ 4)$ 表示胶子腿 1 和 4
的参考动量。在规范选择

$ r_1 = hat(p)_4 thin \, #h(2em) r_4 = hat(p)_1 thin . $

下，情况大为简化。

注意到 $\| hat(1) \] = \| 1 \]$ 且
$\| hat(4) chevron.r = \| 4 chevron.r$，于是有

$  & chevron.l r_1 \| hat(P) \| hat(1) \] = chevron.l 4 \| hat(P) \| 1 \] = chevron.l 4 \| P \| 1 \] = - chevron.l 4 \| p_3 \| 1 \] thin \, quad quad &  & chevron.l r_1 hat(1) chevron.r = chevron.l 4 hat(1) chevron.r = chevron.l 41 chevron.r thin \,\ & chevron.l r_4 \| p_3 \| hat(4) \] = chevron.l hat(1) \| p_3 \| hat(4) \] thin \, &  & chevron.l r_4 hat(4) chevron.r = chevron.l hat(1) 4 chevron.r = chevron.l 14 chevron.r thin .\ $

将这些代入上式，得到

$ A_4 = upright(i) frac(chevron.l 4 \| p_3 \| 1 \] thin chevron.l hat(1) \| p_3 \| hat(4) \], chevron.l 14 chevron.r^2 thin \[ \( p_1 + p_2 \)^2 - m^2 \]) thin . $
分子可以利用一个迹恒等式（见 (1.29)) 化简为

$ chevron.l 4 \| p_3 \| 1 \] thin chevron.l hat(1) \| p_3 \| hat(4) \] = 1 / 2 thin upright(T r) #scale(x: 120%, y: 120%)[\(] hat(cancel(p))_4 thin cancel(p)_3 thin hat(cancel(p))_1 thin cancel(p)_3 thin #scale(x: 120%, y: 120%)[\)] = 2 thin #scale(x: 120%, y: 120%)[\(] thin 2 \( p_3 dot.op hat(p)_4 \) thin \( p_3 dot.op hat(p)_1 \) - p_3^2 thin \( hat(p)_1 dot.op hat(p)_4 \) thin #scale(x: 120%, y: 120%)[\)] thin . $

事实上 $p_3 dot.op hat(p)_4 = 0$，这可由动量守恒得出：

$ hat(P)^2 = \( p_3 + hat(p)_4 \)^2 quad arrow.r.double quad m^2 = 2 p_3 dot.op hat(p)_4 + p_3^2 quad arrow.r.double quad p_3 dot.op hat(p)_4 = 0 thin . $

此外，我们得到
$2 hat(p)_1 dot.op hat(p)_4 = chevron.l hat(1) 4 chevron.r \[ hat(4) 1 \] = chevron.l 14 chevron.r \[ 41 \]$。
把以上结果合在一起，便得到四点振幅的紧凑表达式

$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(+) \) = upright(i) thin frac(\[ 14 \] thin m^2, chevron.l 14 chevron.r thin \[ \( p_1 + p_2 \)^2 - m^2 \]) thin \, $

正如所断言的，它在无质量极限下确实趋于零。

#exer-box("2.6")[
#strong[混合螺旋度的四点标量--胶子振幅]

利用上文的递推技巧，计算带一个正螺旋度和一个负螺旋度胶子的四点大质量标量--胶子振幅
$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(-) \) = upright(i) thin frac(chevron.l 4 \| p_3 \| 1 \]^2, \( p_1 + p_4 \)^2 thin \[ \( p_1 + p_2 \)^2 - m^2 \]) thin \, $
解答见 第~5 章。
]
== 散射振幅的对称性
我们现在转向一个更具概念性但又非常重要的问题：第~1.1
节所讨论的庞加莱群（及其延伸）的时空对称性，如何在散射振幅的层面上体现出来。事实证明，这是一个内容非常丰富的课题，尤其是在树级。散射振幅的时空对称性可以分为显然的对称性和不那么显然的对称性。

显然的对称性是第~1.1
节中的庞加莱变换，散射振幅在这些变换下应当保持不变。
限于无质量振幅，在动量空间采用旋量--螺旋度形式非常有利。这里，
动量生成子 $p^(alpha dot(alpha))$ 由乘法算符表示，

$ p^(alpha dot(alpha)) = sum_(i = 1)^n lambda_i^alpha thin tilde(lambda)_i^(dot(alpha)) thin \, quad $

而任意振幅 $cal(A)_n$ 必须满足

$ p^(alpha dot(alpha)) thin cal(A)_n \( { lambda_i \, tilde(lambda)_i } \) = 0 thin . $

事实上，由于每个振幅中都含有总动量守恒的 δ
函数（我们经常将其略去），这一关系在 $p thin delta \( p \) = 0$
的分布意义下成立：
$ cal(A)_n \( lambda_i \, tilde(lambda)_i \) = delta^(\( 4 \)) #scale(x: 240%, y: 240%)[\(] sum_i p_i #scale(x: 240%, y: 240%)[\)] thin A_n (lambda_i \, tilde(lambda)_i) thin . $
在我们的记号中，我们区分完整振幅 $cal(A)_n$ 与剥离了 δ
函数的振幅~$A_n$。
在螺旋度旋量基下，洛伦兹生成子分为两个对称的秩二张量对 $m_(alpha beta)$
和 $overline(m)_(dot(alpha) dot(beta))$，源自投影
$M^(mu nu) thin \( sigma_(mu nu) \)_(alpha beta) = m_(alpha beta)$ 和
$M^(mu nu) thin \( macron(sigma)_(mu nu) \)_(dot(alpha) dot(beta)) = overline(m)_(dot(alpha) dot(beta))$。
它们是螺旋度旋量空间中的一阶微分算符，

$ m_(alpha beta) = sum_(i = 1)^n lambda_(i thin \( alpha) thin partial_(i thin beta \)) thin \, quad overline(m)_(dot(alpha) dot(beta)) = sum_(i = 1)^n tilde(lambda)_(i thin \( dot(alpha)) thin partial_(i thin dot(beta) \)) thin \, $

其中 $partial_(i alpha) := frac(partial, partial lambda_i^alpha)$，
$partial_(i dot(alpha)) := frac(partial, partial tilde(lambda)_i^(dot(alpha)))$，并且
$r_(\( alpha beta \)) := \( r_(alpha beta) + r_(beta alpha) \) \/ 2$
表示以单位权重的对称化，参见练习 1.6。
$A_n \( lambda_i \, tilde(lambda)_i \)$ 在洛伦兹变换下的不变性，

$ m_(alpha beta) thin A_n \( lambda_i \, tilde(lambda)_i \) = 0 = overline(m)_(dot(alpha) dot(beta)) thin A_n \( lambda_i \, tilde(lambda)_i \) thin \, $

是显然的，因为它是 $A_n$ 内所有外尔指标适当收缩的直接后果，即旋量括号
$chevron.l i j chevron.r$ 和 $\[ i j \]$ 在 $m_(alpha beta)$ 和
$overline(m)_(dot(alpha) dot(beta))$ 下不变这一事实。参见练习 1.6
的解答，其中有显式计算。

现在让我们讨论纯色序胶子振幅情形下
$cal(A)_n \( lambda_i \, tilde(lambda)_i \)$
的一组不太明显的对称性。实际上，经典
杨--米尔斯理论在比庞加莱群更大的对称群下不变：
由于理论中没有有量纲参数（耦合 $g$ 无量纲），纯
杨--米尔斯理论（以及无质量 QCD 或标量 QCD）在标度变换下不变，
$ x^mu arrow.r Lambda^(- 1) thin x^mu thin \, quad upright("分别地") quad p^mu arrow.r Lambda thin p^mu thin . $

动量的标度变换由伸缩算符 $d$
生成，其在旋量--螺旋度变量中作用于振幅的表示为

$ d = sum_(i = 1)^n thin (1 / 2 lambda_i^alpha thin partial_(i thin alpha) + 1 / 2 tilde(lambda)_i^(dot(alpha)) thin partial_(i thin dot(alpha)) + d_0) thin \, #h(2em) d_0 in bb(R) thin \, $

这反映了 $lambda_i$ 和 $tilde(lambda)_i$ 螺旋度旋量的质量量纲为
$1 / 2$， 即 $\[ d \, lambda_i \] = lambda_i \/ 2$ 和
$\[ d \, tilde(lambda)_i \] = tilde(lambda)_i \/ 2$。 此时常数 $d_0$
尚未确定。可以通过要求 MHV 胶子振幅不变来确定它，

$ cal(A)_n^(upright("MHV")) = delta^(\( 4 \)) \( p \) thin frac(chevron.l s t chevron.r^4, chevron.l 12 chevron.r dots.h chevron.l n 1 chevron.r) thin \, $

其中 $p = sum_(i = 1)^n p_i$。 式 (2.90) 中的伸缩算符 $d$
只是以质量为单位度量其所作用振幅的权重，并加上一个 $n thin d_0$
的因子，即

$ d thin cal(A)_n = #scale(x: 120%, y: 120%)[\(] \[ cal(A)_n \] + n thin d_0 #scale(x: 120%, y: 120%)[\)] thin cal(A)_n thin \, $

其中 $\[ cal(O) \]$ 表示 $cal(O)$ 以质量量纲计的权重。 我们注意到
$\[ delta^(\( 4 \)) \( p \) \] = - 4$、$\[ chevron.l s t chevron.r^4 \] = 4$
以及
$\[ chevron.l 12 chevron.r dots.h chevron.l n 1 chevron.r \] = n$，因此
$ d thin cal(A)_n^(upright("MHV")) = \( - 4 + 4 - n + n thin d_0 \) thin cal(A)_n^(upright("MHV")) thin \, $

当取 $d_0 = 1$ 时它变为零。人们也容易验证 (1.193) 中的 $q macron(q) g g$
振幅以及 $overline(upright("MHV")) zws_n$ 振幅在伸缩变换下的不变性。

这一标度对称性还伴随着一个更不明显的、具有矢量性质的对称性，即特殊共形变换。其生成元记为
$k_(alpha dot(alpha))$，它由旋量变量中的二阶微分算符实现，

$ k_(alpha dot(alpha)) = sum_(i = 1)^n partial_(i thin alpha) thin partial_(i thin dot(alpha)) thin . $

与庞加莱生成元和伸缩生成元一起，集合
${ p_(alpha dot(alpha)) \, k_(alpha dot(alpha)) \, m_(alpha beta) \, overline(m)_(dot(alpha) dot(beta)) \, d }$
生成四维的 $upright("SO") \( 2 \, 4 \)$。

现在我们来证明 MHV 胶子振幅在特殊共形变换下的不变性。由于
$cal(A)_n^(upright("MHV"))$ 对共轭旋量 $tilde(lambda)_i$
的唯一依赖存在于动量守恒的 δ 函数中，我们有

#equnnum[$ k_(alpha dot(alpha)) thin cal(A)_n^(upright("MHV")) = sum_(i = 1)^n frac(partial, partial lambda_i^alpha) thin frac(partial, partial tilde(lambda)_i^(dot(alpha))) thin (delta^(\( 4 \)) \( p \) thin A_n^(upright("MHV"))) $]
#equnnum[$ = sum_(i = 1)^n frac(partial, partial lambda_i^alpha) thin [frac(partial p^(beta dot(beta)), partial tilde(lambda)_i^(dot(alpha))) thin (frac(partial, partial p^(beta dot(beta))) thin delta^(\( 4 \)) \( p \) thin) thin A_n^(upright("MHV"))] $]
#equnnum[$ = #scale(x: 240%, y: 240%)[\[] #scale(x: 240%, y: 240%)[\(] n thin frac(partial, partial p^(alpha dot(alpha))) + p^(beta dot(beta)) thin frac(partial, partial p^(beta dot(alpha))) thin frac(partial, partial p^(alpha dot(beta))) #scale(x: 240%, y: 240%)[\)] thin delta^(\( 4 \)) \( p \) thin #scale(x: 240%, y: 240%)[\]] thin A_n^(upright("MHV")) $]
$ #h(2em) + #scale(x: 240%, y: 240%)[\(] frac(partial thin delta^(\( 4 \)) \( p \), partial p^(beta dot(alpha))) #scale(x: 240%, y: 240%)[\)] thin sum_(i = 1)^n thin lambda_i^beta thin frac(partial, partial lambda_i^alpha) thin A_n^(upright("MHV")) thin . $
最后一项可以改写如下。首先，我们注意到如下关系

$ sum_(i = 1)^n lambda_(i thin alpha) thin partial_(i thin beta) = sum_(i = 1)^n lambda_(i thin \( alpha) thin partial_(i thin beta \)) + 1 / 2 thin epsilon.alt_(alpha beta) thin sum_i lambda_i^gamma thin partial_(i thin gamma) thin \, $

它可由把左端分解为对称部分与反对称部分得到。右端的第一项就是洛伦兹生成子
$m_(alpha beta)$，我们已经知道它把 $A_n^(upright("MHV"))$
湮灭掉。剩下的项给出

$ sum_(i = 1)^n lambda_i^beta thin frac(partial, partial lambda_i^alpha) thin A_n^(upright("MHV")) = 1 / 2 thin delta_alpha^beta thin sum_i lambda_i^delta thin partial_(i thin delta) thin A_n^(upright("MHV")) = \( 4 - n \) thin A_n^(upright("MHV")) thin . $

于是 (2.95) 变为

$ k_(alpha dot(alpha)) thin cal(A)_n^(upright("MHV")) = #scale(x: 240%, y: 240%)[\[] #scale(x: 240%, y: 240%)[\(] 4 thin frac(partial, partial p^(alpha dot(alpha))) + p^(beta dot(beta)) thin frac(partial, partial p^(beta dot(alpha))) thin frac(partial, partial p^(alpha dot(beta))) #scale(x: 240%, y: 240%)[\)] thin delta^(\( 4 \)) \( p \) thin #scale(x: 240%, y: 240%)[\]] thin A_n^(upright("MHV")) thin . $

事实上，在分布的意义上我们有

$ p^(beta dot(beta)) thin frac(partial, partial p^(beta dot(alpha))) thin frac(partial, partial p^(alpha dot(beta))) thin delta^(\( 4 \)) \( p \) = - 4 thin frac(partial, partial p^(alpha dot(alpha))) thin delta^(\( 4 \)) \( p \) thin \, $
可以通过将二阶导数表达式对一个检验函数 $F \( p \)$ 积分来看到这一点：
$ integral upright(d)^4 p & thin F \( p \) thin p^(beta dot(beta)) thin frac(partial, partial p^(beta dot(alpha))) thin frac(partial, partial p^(alpha dot(beta))) thin delta^(\( 4 \)) \( p \) =\ & = integral upright(d)^4 p [(frac(partial, partial p^(beta dot(alpha))) thin F \( p \)) thin 2 thin delta_alpha^beta + (frac(partial, partial p^(alpha dot(beta))) thin F \( p \)) 2 thin delta_(dot(alpha))^(dot(beta))]\ & = 4 thin integral upright(d)^4 p thin (frac(partial, partial p^(alpha dot(alpha))) thin F \( p \)) thin delta^(\( 4 \)) \( p \) thin . $
这证明了 $k_(alpha dot(alpha)) thin cal(A)_n^(upright("MHV"))$
为零，如所断言。

总结而言，我们在 $n$
粒子螺旋度旋量空间中构造了共形群的一个表示，其生成子由一次微分算符（$m_(alpha beta)$、$overline(m)_(dot(alpha) dot(beta))$、$d$）、二次微分算符（$k_(alpha dot(alpha))$）以及一个乘法算符（$p_(alpha dot(alpha))$）来表示。这一表示是自然的，因为振幅正是该空间中的函数。所有这些生成子都将散射振幅湮灭。我们已经对
MHV 振幅显式地验证了这一点。该表示满足共形代数 $frak(s o) \( 2 \, 4 \)$
的对易关系，

$ \[ d \, p^(alpha dot(alpha)) \] = p^(alpha dot(alpha)) thin \, quad med \[ d \, k_(alpha dot(alpha)) \] = - k_(alpha dot(alpha)) thin \, quad med \[ d \, m_(alpha beta) \] = 0 = \[ d \, overline(m)_(dot(alpha) dot(beta)) \] thin \,\ = delta_alpha zws^beta thin delta_(dot(alpha)) zws^(dot(beta)) thin d + m_alpha zws^beta thin delta_(dot(alpha)) zws^(dot(beta)) + overline(m)_(dot(alpha)) zws^(dot(beta)) thin delta_alpha zws^beta thin \, $
加上第~1.1 节中讨论的庞加莱对易子。

这一螺旋度旋量空间表示的起源，可以通过考察坐标空间 $x^mu$
中更为熟悉的共形群表示而变得清晰。对于标量场，该表示为

$ M_(mu nu) & = upright(i) thin #scale(x: 120%, y: 120%)[\(] x_mu thin partial_nu - x_nu thin partial_mu #scale(x: 120%, y: 120%)[\)] thin \, #h(2em) #h(2em) &  & P_mu = - upright(i) thin partial_mu thin \,\ cal(D) & = - upright(i) thin \( x^mu thin partial_mu + Delta \) thin \, &  & K_mu = upright(i) [x^2 thin partial_mu - 2 thin x_mu thin \( x^nu partial_nu + Delta \)] thin \, $

其中 $Delta$
是标度维数，$partial_mu := partial \/ partial x^mu$。在量子场论中，由哈格--洛普尚斯基--索尔尼乌斯定理~\[26\]
可知，共形对称性是 $S$
矩阵时空对称性的最大玻色扩展------它是对庞加莱代数的推广。

一个傅里叶变换
$integral upright(d)^4 x thin upright(e)^(upright(i) p dot.op x) cal(O) \( x \, partial_x \)$
将此表示带入动量空间。从这一观点出发，就很容易理解为什么如上文所见，$p^(alpha dot(alpha))$
在动量空间中变为乘法算符，而 $k_(alpha dot(alpha))$
变为二阶导数算符。适用于散射振幅的共形对称性的动量空间表示具有如下形式

$ m^(mu nu) & = p^mu thin partial_p^nu - p^nu thin partial_p^mu thin \, #h(2em) #h(2em) &  & p^mu = p^mu thin \,\ d & = p_mu thin partial_p^mu + macron(Delta) thin \, &  & k^mu = p^mu partial_p^2 - 2 #scale(x: 120%, y: 120%)[\(] p_nu partial_p^nu + macron(Delta) #scale(x: 120%, y: 120%)[\)] partial_p^mu thin \, $
其中 $macron(Delta) = 4 - Delta$。
这一表示可以映射到上面讨论的螺旋度--旋量表示。

#important-box([旋量螺旋度空间中的共形生成元。])[
这里我们给出共形代数生成元在单粒子作用下的形式（取
$macron(Delta) = 1$，这与规范玻色子和标量场相关）：
$ p^(alpha dot(alpha)) & = lambda^alpha tilde(lambda)^(dot(alpha)) thin \, #h(2em) #h(2em) #h(2em) quad k_(alpha dot(alpha)) &  & = partial_alpha partial_(dot(alpha)) thin \,\ m_(alpha beta) & = lambda_(\( alpha) partial_(beta \)) thin \, #h(2em) #h(2em) #h(2em) quad overline(m)_(dot(alpha) dot(beta)) &  & = tilde(lambda)_(\( dot(alpha)) partial_(dot(beta) \)) thin \,\ d & = 1 / 2 lambda^alpha partial_alpha + 1 / 2 tilde(lambda)^(dot(alpha)) partial_(dot(alpha)) + 1 thin \, &  & \ $ 其中
$r_(\( alpha beta \)) := \( r_(alpha beta) + r_(beta alpha) \) \/ 2$
表示指标的对称化。 螺旋度生成元由
$h = - 1 / 2 lambda^alpha partial_alpha + 1 / 2 tilde(lambda)^(dot(alpha)) partial_(dot(alpha))$
给出。它与共形代数的所有生成元都对易。
]
无标度的量子场论------例如纯杨--米尔斯理论或无质量
QCD------在树级具有共形对称性。然而，这种对称性在圈级通常被破坏，因为正规化发散量的需要给量子理论引入了一个标度。它表现为耦合常数
$g$ 的 $beta$
函数不恒为零。事实上，理解共形对称性破缺对圈级振幅的影响仍是一个正在进行研究的领域。在杨--米尔斯理论的最大超对称推广，即
$cal(N) = 4$
超杨--米尔斯理论中，这一性质则显著地不存在。它是一个量子共形场论，并带有深远的后果，其中包括一种称为
Yangian
对称性的隐藏无穷维对称性。事实上，树级振幅在此超共形群的这一推广下是不变的
\[27\]，而该理论在领头色极限下的隐藏可积性使得精确的非微扰结果成为可能，关于综述可参见~\[28\]。

#exer-box("2.7")[
#strong[共形代数]

证明在上文（2.104）中构造的表示确实满足（2.101）给出的共形代数对易关系。
解答见 第~5~章。
]
#exer-box("2.8")[
#strong[反演与特殊共形变换]

（2.102）中的生成子 $K_mu$ 生成无穷小特殊共形变换。
有限特殊共形变换由下式给出：

$ quad x^mu arrow.r x^(' thin mu) = frac(x^mu - a^mu thin x^2, 1 - 2 thin a dot.op x + a^2 thin x^2) thin \, $
其中 $a^mu$ 是变换参数。
#block[
#set enum(numbering: "a)", start: 1)
+ 可以通过注意到 $K^mu$ 的作用也可以写成 $K^mu = I thin P^mu thin I$
  来直观理解这些变换的性质，即由一次反演
  $I thin x^mu = x^mu \/ x^2$、随后一次平移
  $P^mu x = x^mu - a^mu$、再一次反演复合而成。证明
  $K^mu = I thin P^mu thin I$ 与 （2.105）等价。

+ 标量场 $Phi \( x \)$ 在特殊共形变换 $x arrow.r x'$ 下的变换为
  $ Phi \( x \) arrow.r Phi' \( x' \) = lr(|frac(partial x', partial x)|)^(- Delta \/ 4) Phi \( x \) thin \, $
  其中 $\| partial x' \/ partial x \|$ 是该变换的雅可比行列式，$Delta$
  是标度维数。 证明（2.102）中的生成子 $K_mu$
  对标量场确实生成（2.105）的变换。 换言之，证明
  $ Phi' (x) = [1 - upright(i) thin a^mu thin K_mu + cal(O) #scale(x: 120%, y: 120%)[\(] a^2 #scale(x: 120%, y: 120%)[\)]] thin Phi \( x \) thin . $
  提示：为了计算雅可比因子，将有限特殊共形变换视为反演、平移和反演的复合。
]

解答见 第~5~章。
]
== 胶子振幅与引力子振幅的双拷贝关系
迄今为止，我们基本上是分别讨论了规范理论和引力。尽管它们的拉格朗日量和费曼规则看起来非常不同，
但胶子振幅与引力子振幅之间存在着引人入胜的联系，这些联系暗示这两种理论之间可能存在更深层次的关系------至少在它们的微扰领域内如此。简而言之，它们将引力表示为杨--米尔斯理论的平方；我们已经在极化层面和三点振幅层面上看到了这一性质。

=== 低点数示例
<低点数示例>
引力振幅与胶子振幅之间的平方关系 在三点振幅的层面上是显然的：

为简便起见，这里将所有耦合常数设为 1，并将因子 $upright(i)$ 吸收进振幅。
因此，对于任意极化选择，我们都有

$ M_3^(upright("tree")) \( 1 \, 2 \, 3 \) = A_3^(upright("tree")) \( 1 \, 2 \, 3 \)^2 thin . $
转向四点情形，我们需要比较 MHV$zws_4$ 胶子振幅与 (2.60) 中的 MHV$zws_4$
四引力子振幅。 我们首先将 MHV 色序胶子振幅中的 $s$、$t$、$u$
极点显式地揭示出来。对于
$A_4 \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$，我们有

#equnnum[$ frac(chevron.l 12 chevron.r^3, chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 41 chevron.r) = - 1 / s_12 frac(chevron.l 12 chevron.r^3 \[ 34 \], chevron.l 23 chevron.r chevron.l 41 chevron.r) = - frac(1, s_12 s_23) frac(chevron.l 12 chevron.r^2 overbrace(chevron.l 12 chevron.r \[ 32 \], chevron.l 14 chevron.r \[ 43 \]) \[ 34 \], chevron.l 41 chevron.r) = - frac(chevron.l 12 chevron.r^2 \[ 34 \]^2, s_12 s_23) thin . $]
这与四引力子振幅~(2.60) 已经相当接近，但并非一个简单的平方。再看
$A_4 \( 1^(-) \, 2^(-) \, 4^(+) \, 3^(+) \)$------它由上式交换
$3 arrow.l.r 4$ 得到------我们得到

$ M_4^(upright("tree")) \( 1^(- -) \, 2^(- -) \, 3^(+ +) \, 4^(+ +) \) = s_12 thin A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 4^(+) \, 3^(+) \) thin . $
这同样给出了两者之间的平方关系。事实上，这类平方关系对所有多重数情形都普遍成立。

=== 色--运动学对偶：一个四点例子
<色运动学对偶一个四点例子>
关系式 (2.108) 和 (2.109) 提示存在形如 $M_n tilde.op A_n^2$
的一般平方关系。这可以在色--运动学对偶的框架下得到精确表述，我们现在通过一个四点例子来讨论它。

为此，让我们考察 $D$ 维中的树级四胶子振幅，用极化矢量 $epsilon.alt_i^mu$
和动量矢量 $p_i^mu$（其中 $i = 1 \, dots.h \, 4$）来描述运动学。
它可以写为

$ upright(bold(A))_4^(upright("tree")) = - upright(i) g^2 (frac(n_s c_s, s) + frac(n_t c_t, t) + frac(n_u c_u, u)) thin \, $
分解为 $s$、$t$ 和 $u$ 通道，即

$ c_s = - 2 f^(a_1 a_2 e) thin f^(e a_3 a_4) thin \, $
$ n_s = - 1 / 2 #scale(x: 180%, y: 180%)[{] & #scale(x: 120%, y: 120%)[\[] \( epsilon.alt_1 dot.op epsilon.alt_2 \) thin p_1^mu + 2 \( epsilon.alt_1 dot.op p_2 \) thin epsilon.alt_2^mu - \( 1 arrow.l.r 2 \) #scale(x: 120%, y: 120%)[\]]\ & times #scale(x: 120%, y: 120%)[\[] \( epsilon.alt_3 dot.op epsilon.alt_4 \) thin p_(3 \, thin mu) + 2 \( epsilon.alt_3 dot.op p_4 \) thin epsilon.alt_(4 \, thin mu) - \( 3 arrow.l.r 4 \) #scale(x: 120%, y: 120%)[\]]\ & + s thin #scale(x: 120%, y: 120%)[\[] \( epsilon.alt_1 dot.op epsilon.alt_3 \) \( epsilon.alt_2 dot.op epsilon.alt_4 \) - \( epsilon.alt_1 dot.op epsilon.alt_4 \) \( epsilon.alt_2 dot.op epsilon.alt_3 \) #scale(x: 120%, y: 120%)[\]] #scale(x: 180%, y: 180%)[}] thin \, $

且
$ c_t thin n_t = c_s thin n_s #scale(x: 180%, y: 180%)[\|]_(1 arrow.r 2 arrow.r 3 arrow.r 1) thin \, #h(2em) c_u thin n_u = c_s thin n_s #scale(x: 180%, y: 180%)[\|]_(1 arrow.r 3 arrow.r 2 arrow.r 1) thin . $

在按这种方式书写振幅时，我们将来自四胶子顶点~(1.66) 的接触项分解为
$s$、$t$ 和 $u$ 通道，方法是将相应的色因子 $n_s$ 乘以
$s / s$，依此类推。这些正是 (2.112) 最后一行中与 $s$ 成正比的项。研究第
$4$ 条腿的规范不变性是很有启发性的。将 $epsilon.alt_4 arrow.r p_4$
代入可得

$ n_s #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = s / 2 thin #scale(x: 180%, y: 180%)[\[] thin \( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op p_12 \) + upright("cyclic") \( 1 \, 2 \, 3 \) thin #scale(x: 180%, y: 180%)[\]] := s thin alpha \( { epsilon.alt_i \, p_i } \) thin \, $

其中 $p_12 = p_1 - p_2$。关键在于，函数 $alpha$
是循环不变的。因此，其他运动学分子的规范变换为
$ n_t #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = t thin alpha \( { epsilon.alt_i \, p_i } \) thin \, #h(2em) n_u #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = u thin alpha \( { epsilon.alt_i \, p_i } \) thin . $

因此，这些分子各自并不具有规范不变性。这是意料之中的，因为只有完整的振幅才具有规范不变性，而单个图（或其一部分）并不具有。那么
$upright(bold(A))_4^(upright("tree"))$ 又是如何变得规范不变的呢？我们有

$ upright(bold(A))_4^(upright("tree")) #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = \( c_s + c_t + c_u \) thin alpha \( { epsilon.alt_i \, p_i } \) thin \, $

借助雅可比恒等式~(1.135)，上式为零，

$ c_s + c_t + c_u = - 2 thin #scale(x: 120%, y: 120%)[\(] f^(a_1 a_2 e) thin f^(e a_3 a_4) + f^(a_2 a_3 e) thin f^(e a_1 a_4) + f^(a_3 a_1 e) thin f^(e a_2 a_4) #scale(x: 120%, y: 120%)[\)] = 0 thin . $

值得注意的是，还可以看出运动学分子 $n_i$ 满足一个类雅可比恒等式，

$ n_s + n_t + n_u = 0 thin \, $

只要利用在壳恒等式即可成立。这被称为。
这一性质使我们能够构造出一个规范不变的对象，它具备作为四引力子振幅所需的全部性质：只需在
(2.110) 中将色分子 $c_i$ 替换为运动学分子 $n_i$，便得到

$ M_4^(upright("tree")) = upright(bold(A))_4^(upright("tree")) #scale(x: 240%, y: 240%)[\|]  & c_i arrow.r n_i\ & g arrow.r kappa \/ 2 = - upright(i) (kappa / 2)^2 thin (n_s^2 / s + n_t^2 / t + n_u^2 / u) thin . $
显然，它关于极化矢量 $epsilon.alt_i^mu$
是双线性的，并具有一致的极点结构，这两点都是它成为引力子振幅的必要条件。此外，利用式~(2.114)
和~(2.115) 可以直接检验规范不变性，

$ M_4^(upright("tree")) #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = 2 thin \( n_s + n_t + n_u \) thin alpha \( { epsilon.alt_i \, p_i } \) thin \, $

根据运动学雅可比恒等式~(2.118)，它现在为零。稍后我们将证明，结果~(2.119)
与 (2.109)
等价。为此，我们将用最小颜色和运动学基底来表示胶子振幅~(2.110)。转到第~1.10~节的
DDM 基底，相当于通过 $c_t = - c_s - c_u$~消去 $c_t$，得到

#equnnum[$ c_s = f^(a_1 a_2 e) f^(e a_3 a_4) thin \, quad - c_u = f^(a_1 a_3 e) f^(e a_2 a_4) thin . $]

此时振幅取如下形式

#equnnum[$ frac(upright(i), g^2) upright(bold(A))_4^"tree" &= c_s \( frac(n_s, s) - frac(n_t, t) \) - c_u \( frac(n_t, t) - frac(n_u, u) \) \ &= c_s A_4^"tree" \( 1 \, 2 \, 3 \, 4 \) - c_u A_4^"tree" \( 1 \, 3 \, 2 \, 4 \) thin . $]

因此，两个色序振幅应分别认定为

$ A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) = n_s / s - n_t / t thin \, #h(2em) A_4^(upright("tree")) \( 1 \, 3 \, 2 \, 4 \) = n_t / t - n_u / u thin . $
它们的规范不变性由式~(2.114) 和~(2.115)
得到，例如~#equnnum[$ A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) #scale(x: 180%, y: 180%)[\|]_(epsilon.alt_4 arrow.r p_4) = (s / s - t / t) thin alpha = 0 thin . $]
这一点必然成立，正如我们此前就色序振幅的规范不变性所论证的那样。
由于运动学雅可比恒等式，上述振幅表示尚非最小表示。现在，类似于消去 $c_t$
的做法，我们也通过 $n_t = - n_s - n_u$ 在上述色序振幅表达式中消去
$n_t$，从而得到如下关系

$ vec(A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \), A_4^(upright("tree")) \( 1 \, 3 \, 2 \, 4 \)) = mat(delim: "(", s^(- 1) + t^(- 1), t^(- 1); - t^(- 1), - u^(- 1) - t^(- 1)) thin vec(n_s, n_u) thin . $

由这一表达式可知，这两个色序振幅
$A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \)$ 和
$A_4^(upright("tree")) \( 1 \, 3 \, 2 \, 4 \)$
彼此独立：尽管它们具有规范不变性，运动学分子 $n_s$ 和 $n_u$
却不具有规范不变性，因此将它们联系起来的 $2 times 2$ 矩阵不可逆。
线性依赖关系为

$ s thin A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) = u thin A_4^(upright("tree")) \( 1 \, 3 \, 2 \, 4 \) thin . $

这是四点振幅的
Bern--Carrasco--Johansson（BCJ）关系。一般关系可写成，参见~(1.158)，
$ sum_(i = 2)^(n - 1) p_1 dot.op \( p_2 + dots.h + p_i \) thin A_n^(upright("tree")) \( 2 \, dots.h \, i \, 1 \, i + 1 \, dots.h \, n \) = 0 thin \, $

对于 $n = 4$，它化为 (2.123)。 事实上，利用这个运动学 $2 times 2$
矩阵，有色振幅可写成

$ upright(bold(A))_4^(upright("tree")) = - upright(i) g^2 mat(delim: "(", c_s, - c_u) mat(delim: "(", s^(- 1) + t^(- 1), t^(- 1); - t^(- 1), - u^(- 1) - t^(- 1)) thin vec(n_s, n_u) thin . $

回到四引力子振幅的猜想形式~(2.119)，我们可以在其中使用关系
$n_t = - n_u - n_s$ 和
$n_u = t A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) + n_s u \/ s$。
可得

$ M_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) = - upright(i) frac(s t, u) #scale(x: 180%, y: 180%)[\[] A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \) #scale(x: 180%, y: 180%)[\]]^2 thin . $

这个非常紧凑的结果，在使用 BCJ 关系~(2.123) 后，可被变换为我们在 (2.109)
中推导出的那个结果。在 (2.123) 中循环置换
$1 arrow.r 2 arrow.r 3 arrow.r 4 arrow.r 1$（在此置换下
$s arrow.l.r t$，而 $u$ 保持不变），以达到
$ t thin A_4^(upright("tree")) \( 2 \, 3 \, 4 \, 1 \) = u thin A_4^(upright("tree")) \( 2 \, 4 \, 3 \, 1 \) thin . $

利用色序振幅的循环性，有
$A_4^(upright("tree")) \( 1 \, 2 \, 4 \, 3 \) = t / u A_4^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \)$，将其代入
(2.109) 即得 (2.126)。

#exer-box("2.9")[
#strong[运动学雅可比恒等式]

请证明式~(2.110) 中给出的 $D$
维带色树级四胶子振幅的运动学雅可比恒等式~(2.118)。 解答见 第~5 章。
]
=== 双拷贝关系
<双拷贝关系>
色与运动学之间对偶性的一般表述如下。一般的带色 $n$ 胶子振幅可以写成

$ upright(bold(A))_n^(upright("tree")) = - upright(i) g^(n - 2) sum_i frac(c_i thin n_i, product_(alpha_i) D_(alpha_i)) thin \, $

其中求和遍及所有具有三价顶点结构的 $n$ 点图。 这里 $c_i$
表示色因子（由结构常数以及可能的生成子构成）， $n_i$
表示分子（由动量和极化矢量构成），而
$D_(alpha_i) = p_(alpha_i)^2 - m_(alpha_i)^2$ 是逆传播子。
我们注意到，任何图都可以通过插入恒等式 $1 = D_(alpha_i) \/ D_(alpha_i)$
而变为三价的， 从而按照色结构的要求把四胶子顶点展开为三个 $s$-$t$-$u$
通道图之和。由于雅可比恒等式，色因子满足形如 $c_i - c_j = c_k$
的代数关系。色--运动学对偶性现在断言：总是可以 找到振幅~(2.128)
的一种表示，其中运动学分子也满足 类似的恒等式
$n_i - n_j = n_k$。这可以通过向振幅添加整体 零来实现。
于是，将色因子替换为运动学量 $c_i arrow.r n_i$，便可得到 $n$
胶子散射振幅

$ M_n^(upright("tree")) = - upright(i) (k / 2)^(n - 2) sum_i frac(n_i^2, product_(alpha_i) D_(alpha_i)) thin . $

一般来说，寻找满足色--运动学对偶的分子并非易事。一条可行的途径是先从一个拟设出发，再通过施加条件使其与振幅相符并满足对偶性。在树级，该对偶性已被证明~\[29,
30, 31\]，而在拉格朗日量层面，完整的理解仍然欠缺~\[30, 32,
33\]。关于双拷贝关系的一篇全面综述见~\[34\]。

平方关系~(2.126)的 $n$
点推广被称为酒井--刘易斯--泰（Kawai-Lewellen-Tye，KLT）关系，其形式为~\[35\]

$ M_n^(upright("tree")) = sum_(sigma \, rho in S_(n - 3)) A_n^(upright("tree")) \( 1 \, sigma \, n - 1 \, n \) thin S \[ sigma \| rho \] thin A_n^(upright("tree")) \( 1 \, rho \, n \, n - 1 \) thin . $

这里 $sigma$ 和 $rho$ 取遍元素 ${ 2 \, dots.h \, n - 2 }$ 的
$\( n - 3 \) !$ 个排列。KLT 核 $S \[ sigma \| rho \]$ 是一个
$\( n - 3 \) ! times \( n - 3 \) !$
的运动学多项式矩阵的元素。其闭合形式的表达式为~\[29, 36\]

$ S \[ sigma \| rho \] = product_(i = 2)^(n - 2) #scale(x: 240%, y: 240%)[\[] 2 thin p_1 dot.op p_(sigma_i) + sum_(j = 2)^i 2 thin p_(sigma_i) dot.op p_(sigma_j) thin theta \( sigma_j \, sigma_i \)_rho #scale(x: 240%, y: 240%)[\]] thin \, $
其中当 $sigma_j$ 在排列 $rho$ 中位于 $sigma_i$
之前时，$theta \( sigma_j \, sigma_i \)_rho = 1$，否则为零。当 $n = 4$
时，该矩阵退化为一个标量，并重现了 (2.109)。

#exer-box("2.10")[
#strong[五点 KLT 关系]

证明五点 KLT 关系
$ M_5^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \, 5 \) = s_12 thin s_34 thin A_5^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \, 5 \) thin A_5^(upright("tree")) \( 1 \, 2 \, 5 \, 3 \, 4 \) + \( 2 arrow.l.r 3 \) thin . $
解答参见第~5 章。
]

#heading(level: 2, numbering: none)[参考文献]

#ref-item(1)[
F.~E.~Low, "Bremsstrahlung of very low-energy quanta in elementary

particle collisions," Phys. Rev. #strong[110] (1958), 974-977

doi:10.1103/PhysRev.110.974.
]

#ref-item(2)[
S.~Weinberg, "Photons and Gravitons in $S$-Matrix Theory: Derivation of

Charge Conservation and Equality of Gravitational and Inertial Mass,"

Phys. Rev. #strong[135] (1964), B1049-B1056

doi:10.1103/PhysRev.135.B1049.
]

#ref-item(3)[
F.~Cachazo and A.~Strominger, "Evidence for a New Soft Graviton

Theorem," \[arXiv:1404.4091 \[hep-th\]\].
]

#ref-item(4)[
J.~Broedel, M.~de Leeuw, J.~Plefka and M.~Rosso, "Constraining

subleading soft gluon and graviton theorems," Phys. Rev. D #strong[90]

(2014) no.6, 065024 doi:10.1103/PhysRevD.90.065024 \[arXiv:1406.6574

\[hep-th\]\].
]

#ref-item(5)[
Z.~Bern, S.~Davies, P.~Di Vecchia and J.~Nohle, "Low-Energy Behavior of

Gluons and Gravitons from Gauge Invariance," Phys. Rev. D #strong[90]

(2014) no.8, 084035 doi:10.1103/PhysRevD.90.084035 \[arXiv:1406.6987

\[hep-th\]\].
]

#ref-item(6)[
R.~Britto, F.~Cachazo and B.~Feng, "New recursion relations for tree

amplitudes of gluons," Nucl. Phys. B #strong[715] (2005), 499-522

doi:10.1016/j.nuclphysb.2005.02.030 \[arXiv:hep-th/0412308 \[hep-th\]\].
]

#ref-item(7)[
R.~Britto, F.~Cachazo, B.~Feng and E.~Witten, "Direct proof of

tree-level recursion relation in Yang-Mills theory," Phys. Rev. Lett.

#strong[94] (2005), 181602 doi:10.1103/PhysRevLett.94.181602

\[arXiv:hep-th/0501052 \[hep-th\]\].
]

#ref-item(8)[
K.~Risager, "A Direct proof of the CSW rules," JHEP #strong[12] (2005),

003 doi:10.1088/1126-6708/2005/12/003 \[arXiv:hep-th/0508206

\[hep-th\]\].
]

#ref-item(9)[
H.~Elvang, D.~Z.~Freedman and M.~Kiermaier, "Proof of the MHV vertex

expansion for all tree amplitudes in N=4 SYM theory," JHEP #strong[06]

(2009), 068 doi:10.1088/1126-6708/2009/06/068 \[arXiv:0811.3624

\[hep-th\]\].
]

#ref-item(10)[
N.~Arkani-Hamed and J.~Kaplan, "On Tree Amplitudes in Gauge Theory and

Gravity," JHEP #strong[04] (2008), 076 doi:10.1088/1126-6708/2008/04/076

\[arXiv:0801.2385 \[hep-th\]\].
]

#ref-item(11)[
J.~Bedford, A.~Brandhuber, B.~J.~Spence and G.~Travaglini, "A Recursion

relation for gravity amplitudes," Nucl. Phys. B #strong[721] (2005),

98-110 doi:10.1016/j.nuclphysb.2005.016 \[arXiv:hep-th/0502146

\[hep-th\]\].
]

#ref-item(12)[
F.~Cachazo and P.~Svrcek, "Tree level recursion relations in general

relativity," \[arXiv:hep-th/0502160 \[hep-th\]\].
]

#ref-item(13)[
S.~D.~Badger, E.~W.~N.~Glover, V.~V.~Khoze and P.~Svrcek, "Recursion

relations for gauge theory amplitudes with massive particles," JHEP

#strong[07] (2005), 025 doi:10.1088/1126-6708/2005/07/025

\[arXiv:hep-th/0504159 \[hep-th\]\].
]

#ref-item(14)[
S.~D.~Badger, E.~W.~N.~Glover and V.~V.~Khoze, "Recursion relations for

gauge theory amplitudes with massive vector bosons and fermions," JHEP

#strong[01] (2006), 066 doi:10.1088/1126-6708/2006/01/066

\[arXiv:hep-th/0507161 \[hep-th\]\].
]

#ref-item(15)[
Z.~Bern, L.~J.~Dixon and D.~A.~Kosower, "On-shell recurrence relations

for one-loop QCD amplitudes," Phys. Rev. D #strong[71] (2005), 105013

doi:10.1103/PhysRevD.71.105013 \[arXiv:hep-th/0501240 \[hep-th\]\].
]

#ref-item(16)[
Z.~Bern, L.~J.~Dixon and D.~A.~Kosower, "The last of the finite loop

amplitudes in QCD," Phys. Rev. D #strong[72] (2005), 125003

doi:10.1103/PhysRevD.72.125003 \[arXiv:hep-ph/0505055 \[hep-ph\]\].
]

#ref-item(17)[
A.~Brandhuber, S.~McNamara, B.~Spence and G.~Travaglini, "Recursion

relations for one-loop gravity amplitudes," JHEP #strong[03] (2007), 029

doi:10.1088/1126-6708/2007/03/029 \[arXiv:hep-th/0701187 \[hep-th\]\].
]

#ref-item(18)[
D.~C.~Dunbar, J.~H.~Ettle and W.~B.~Perkins, "Augmented Recursion For

One-loop Gravity Amplitudes," JHEP #strong[06] (2010), 027

doi:10.1007/JHEP06(2010)027 \[arXiv:1003.3398 \[hep-th\]\].
]

#ref-item(19)[
S.~D.~Alston, D.~C.~Dunbar and W.~B.~Perkins, "$n$-point amplitudes with

a single negative-helicity graviton," Phys. Rev. D #strong[92] (2015)

no.6, 065024 doi:10.1103/PhysRevD.92.065024 \[arXiv:1507.08882

\[hep-th\]\].
]

#ref-item(20)[
A.~Brandhuber, B.~Spence, G.~Travaglini and G.~Yang, "Form Factors in

N=4 Super Yang-Mills and Periodic Wilson Loops," JHEP #strong[01]

(2011), 134 doi:10.1007/JHEP01(2011)134 \[arXiv:1011.1899 \[hep-th\]\].
]

#ref-item(21)[
A.~Brandhuber, O.~Gurdogan, R.~Mooney, G.~Travaglini and G.~Yang,

"Harmony of Super Form Factors," JHEP #strong[10] (2011), 046

doi:10.1007/JHEP10(2011)046 \[arXiv:1107.5067 \[hep-th\]\].
]

#ref-item(22)[
A.~Brandhuber, P.~Heslop and G.~Travaglini, "A Note on dual

superconformal symmetry of the N=4 super Yang-Mills S-matrix," Phys.

Rev. D #strong[78] (2008), 125005 doi:10.1103/PhysRevD.78.125005

\[arXiv:0807.4097 \[hep-th\]\].
]

#ref-item(23)[
N.~Arkani-Hamed, F.~Cachazo and J.~Kaplan, "What is the Simplest Quantum

Field Theory?," JHEP #strong[09] (2010), 016 doi:10.1007/JHEP09(2010)016

\[arXiv:0808.1446 \[hep-th\]\].
]

#ref-item(24)[
J.~M.~Drummond and J.~M.~Henn, "All tree-level amplitudes in N=4 SYM,"

JHEP #strong[04] (2009), 018 doi:10.1088/1126-6708/2009/04/018

\[arXiv:0808.2475 \[hep-th\]\].
]

#ref-item(25)[
F.~A.~Berends, W.~T.~Giele and H.~Kuijf, "On relations between multi -

gluon and multigraviton scattering," Phys. Lett. B #strong[211] (1988),

91-94 doi:10.1016/0370-2693(88)90813-1.
]

#ref-item(26)[
R.~Haag, J.~T.~Lopuszanski and M.~Sohnius, "All Possible Generators of

Supersymmetries of the s Matrix," Nucl. Phys. B #strong[88] (1975), 257

doi:10.1016/0550-3213(75)90279-5.
]

#ref-item(27)[
J.~M.~Drummond, J.~M.~Henn and J.~Plefka, "Yangian symmetry of

scattering amplitudes in N=4 super Yang-Mills theory," JHEP #strong[05]

(2009), 046 doi:10.1088/1126-6708/2009/05/046 \[arXiv:0902.2987

\[hep-th\]\].
]

#ref-item(28)[
N.~Beisert, C.~Ahn, L.~F.~Alday, Z.~Bajnok, J.~M.~Drummond, L.~Freyhult,

N.~Gromov, R.~A.~Janik, V.~Kazakov and T.~Klose, #emph[et al.] "Review

of AdS/CFT Integrability: An Overview," Lett. Math. Phys. #strong[99]

(2012), 3-32 doi:10.1007/s11005-011-0529-2 \[arXiv:1012.3982

\[hep-th\]\].
]

#ref-item(29)[
N.~E.~J.~Bjerrum-Bohr, P.~H.~Damgaard, T.~Sondergaard and P.~Vanhove,

"The Momentum Kernel of Gauge and Gravity Theories," JHEP #strong[01]

(2011), 001 doi:10.1007/JHEP01(2011)001 \[arXiv:1010.3933 \[hep-th\]\].
]

#ref-item(30)[
Z.~Bern, T.~Dennen, Y.~t.~Huang and M.~Kiermaier, "Gravity as the Square

of Gauge Theory," Phys. Rev. D #strong[82] (2010), 065003

doi:10.1103/PhysRevD.82.065003 \[arXiv:1004.0693 \[hep-th\]\].
]

#ref-item(31)[
N.~E.~J.~Bjerrum-Bohr, J.~L.~Bourjaily, P.~H.~Damgaard and B.~Feng,

"Manifesting Color-Kinematics Duality in the Scattering Equation

Formalism," JHEP #strong[09] (2016), 094 doi:10.1007/JHEP09(2016)094

\[arXiv:1608.00006 \[hep-th\]\].
]

#ref-item(32)[
M.~Tolotti and S.~Weinzierl, "Construction of an effective Yang-Mills

Lagrangian with manifest BCJ duality," JHEP #strong[07] (2013), 111

doi:10.1007/JHEP07(2013)111 \[arXiv:1306.2975 \[hep-th\]\].
]

#ref-item(33)[
R.~Bonezzi, C.~Chiaffrino, F.~Diaz-Jaramillo and O.~Hohm, "Gauge

invariant double copy of Yang-Mills theory: the quartic theory,"

\[arXiv:2212.04513 \[hep-th\]\].
]

#ref-item(34)[
Z.~Bern, J.~J.~Carrasco, M.~Chiodaroli, H.~Johansson and R.~Roiban, "The

Duality Between Color and Kinematics and its Applications,"

\[arXiv:1909.01358 \[hep-th\]\].
]

#ref-item(35)[
H.~Kawai, D.~C.~Lewellen and S.~H.~H.~Tye, "A Relation Between Tree

Amplitudes of Closed and Open Strings," Nucl. Phys. B #strong[269]

(1986), 1-23 doi:10.1016/0550-3213(86)90362-7.
]

#ref-item(36)[
N.~E.~J.~Bjerrum-Bohr, P.~H.~Damgaard, B.~Feng and T.~Sondergaard,

"Proof of Gravity and Yang-Mills Amplitude Relations," JHEP #strong[09]

(2010), 067 doi:10.1007/JHEP09(2010)067 \[arXiv:1007.3111 \[hep-th\]\].
]
