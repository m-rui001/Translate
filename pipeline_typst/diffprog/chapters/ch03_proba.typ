#import "../template.typ": *

= 概率学习
<chap:proba_learn>

在本章中， 我们回顾如何进行概率学习。 我们还将介绍指数族分布， 因为它们在本书中起着关键作用。

== 概率分布
<proba_learn:sec:dist>
=== 离散概率分布
<离散概率分布>
集合 $cal(Y)$ 上的离散概率分布 由其#strong[概率质量函数]（PMF）$p : cal(Y) arrow.r \[ 0 \, 1 \]$ 刻画。 $bold(y) in cal(Y)$ 的概率定义为 $ bb(P) \( Y = bold(y) \) colon.eq p \( bold(y) \) \, $ 其中 $Y$ 表示一个随机变量。 当 $Y$ 服从分布 $p$ 时，我们记作 $Y tilde.op p$ （稍作记号滥用，我们用同一个字母 $p$ 同时表示 分布和概率质量函数）。 $phi.alt \( Y \)$ 的#strong[期望]，其中 $Y tilde.op p$ 且 $phi.alt : cal(Y) arrow.r bb(R)^M$，为 $ bb(E) \[ phi.alt \( Y \) \] = sum_(bold(y) in cal(Y)) p \( bold(y) \) phi.alt \( bold(y) \) \, $ 其#strong[方差]（针对一维变量）为 $ bb(V) \[ phi.alt \( Y \) \] = bb(E) \[ \( phi.alt \( Y \) - bb(E) \[ phi.alt \( Y \) \] \)^2 \] = sum_(bold(y) in cal(Y)) p \( bold(y) \) \( phi.alt \( bold(y) \) - bb(E) \[ phi.alt \( Y \) \] \)^2 $ 其#strong[众数]为 $ "arg max"_(bold(y) in cal(Y)) p \( bold(y) \) . $ $cal(Y)$ 上两个离散分布之间的 #strong[Kullback-Leibler]（KL）散度 （也称为相对熵）， 其对应的概率质量函数分别为 $p$ 和 $q$，是如下定义的统计"距离"： $ upright(K L) \( p \, q \) colon.eq sum_(bold(y) in cal(Y)) p \( bold(y) \) log (frac(p \( bold(y) \), q \( bold(y) \))) = bb(E)_(Y tilde.op p) log (frac(p \( Y \), q \( Y \))) . $

=== 连续概率分布
<连续概率分布>
$cal(Y)$ 上的连续概率分布由其 #strong[概率密度函数]（PDF）$p : cal(Y) arrow.r bb(R)_(+)$ 刻画。 $cal(A) subset.eq cal(Y)$ 的概率为 $ bb(P) \( Y in cal(A) \) = integral_(cal(A)) p \( y \) d y . $ 期望、方差和 KL 散度的定义 与离散情形类似，只需将 $sum_(bold(y) in cal(Y))$ 替换为 $integral_(cal(Y))$。具体而言，$phi.alt \( Y \)$ 的期望为 $ bb(E) \[ phi.alt \( Y \) \] = integral_(cal(Y)) p \( y \) phi.alt \( y \) d y \, $ 方差为 $ bb(V) \[ phi.alt \( Y \) \] = bb(E) \[ \( phi.alt \( Y \) - bb(E) \[ phi.alt \( Y \) \] \)^2 \] = integral_(cal(Y)) p \( y \) \( phi.alt \( y \) - bb(E) \[ phi.alt \( Y \) \] \)^2 d y $ KL 散度为 $ upright(K L) \( p \, q \) colon.eq integral_(cal(Y)) p \( y \) log (frac(p \( y \), q \( y \))) d y = bb(E)_(Y tilde.op p) log (frac(p \( Y \), q \( Y \))) . $ 众数定义为概率密度函数的 argmax。

当 $cal(Y) = bb(R)$ 时，我们还可以定义#strong[累积分布函数]（CDF） $ bb(P) \( Y lt.eq b \) = integral_(- oo)^b p \( y \) d y . $ $Y$ 落在半开区间 $\( a \, b \]$ 内的概率为 $ bb(P) \( a < Y lt.eq b \) = bb(P) \( Y lt.eq b \) - bb(P) \( Y lt.eq a \) . $

== 最大似然估计
<proba_learn:sec:mle>
=== 负对数似然
<负对数似然>
我们看到，$cal(Y)$ 上的概率分布由 $p \( bold(y) \)$ 刻画，对于离散变量它被称为概率质量函数（PMF）， 对于连续变量则被称为概率密度函数（PDF）。在实践中，生成数据的真实分布 $p$ 是未知的， 我们希望用带参数 $bold(lambda) in Lambda$ 的分布 $p_(bold(lambda))$ 来近似它。 给定一组有限的 i.i.d.~观测 $bold(y)_1 \, dots.h \, bold(y)_N$， 我们如何将 $bold(lambda) in Lambda$ 拟合到数据上？ 这可以通过最大化数据的#strong[似然]来实现，即 我们求解 $ hat(bold(lambda))_N colon.eq "arg max"_(bold(lambda) in Lambda) product_(i = 1)^N p_(bold(lambda)) \( bold(y)_i \) . $ 这就是所谓的#strong[最大似然估计]（MLE）。 由于 $log$ 函数是单调递增的， 这等价于最小化#strong[负对数似然]， 即 $ hat(bold(lambda))_N = "arg min"_(bold(lambda) in Lambda) - sum_(i = 1)^N log p_(bold(lambda)) \( bold(y)_i \) . $

#thmbox("例", "3.1")[
#strong[正态分布的最大似然估计]#h(0.5em) 假设我们将 $p_(bold(lambda))$ 设为带参数 $bold(lambda) = \( mu \, sigma \)$ 的正态分布，即 $ p_(bold(lambda)) \( y \) colon.eq frac(1, sigma sqrt(2 pi)) exp (- 1 / 2 (frac(y - mu, sigma))^2) . $ 那么，给定观测 $y_1 \, dots.h \, y_N$， $mu$ 和 $sigma^2$ 的最大似然估计分别是样本均值和样本 方差。
]
=== 关于 Kullback-Leibler 散度的相合性
<关于-kullback-leibler-散度的相合性>
众所周知，最大似然估计是#strong[相合的]， 其意义是关于 Kullback-Leibler 散度相合。 也就是说，记真实分布为 $p$，并记 $ bold(lambda)_oo colon.eq "arg min"_(bold(lambda) in Lambda) upright(K L) \( p \, p_(bold(lambda)) \) $ 其中 $ upright(K L) \( p \, p_(bold(lambda)) \) = bb(E)_(Y tilde.op p) log (frac(p \( Y \), p_(bold(lambda)) \( Y \))) \, $ 那么当 $N arrow.r oo$ 时，$hat(bold(lambda))_N$ 在对观测取期望的意义下收敛到 $bold(lambda)_oo$。这可以通过使用 $ upright(K L) \( p \, p_(bold(lambda)) \) approx 1 / N sum_(i = 1)^N log (frac(p \( bold(y)_i \), p_(bold(lambda)) \( bold(y)_i \))) = 1 / N sum_(i = 1)^N (log p \( bold(y)_i \) - log p_(bold(lambda)) \( bold(y)_i \)) $ 以及大数定律看出。

== 概率监督学习
<proba_learn:sec:cpd>
=== 条件概率分布
<proba_learn:sec:conditional_proba>
在机器学习中，很多时候我们希望的不是某个 $bold(y) in cal(Y)$ 的概率 $bb(P) \( Y = bold(y) \)$， 而是对某个输入 $bold(x) in cal(X)$ 定义条件概率 $bb(P) \( Y = bold(y) \| X = bold(x) \)$。 这可以通过归约到一个无条件概率分布来实现， $ bb(P) \( Y = bold(y) \| X = bold(x) \) colon.eq p_(bold(lambda)) \( bold(y) \) $ 其中 $ bold(lambda) colon.eq f \( bold(x) \, bold(w) \) $ 且 $f$ 是一个带#strong[模型参数] $bold(w) in cal(W)$ 的#strong[模型函数]。 也就是说，$f$ 不是从 $cal(X)$ 到 $cal(Y)$ 的确定性函数， 而是从 $cal(X)$ 到 $Lambda$ 的函数，其中 $Lambda$ 是与该输入相关联的输出分布所允许的#strong[分布参数]集合。

我们强调，$bold(lambda)$ 可以是单个参数，也可以是一组参数。 例如，在伯努利分布中，$lambda = pi$， 而在一元正态分布中，$bold(lambda) = \( mu \, sigma \)$。

在 #link(<proba_learn:sec:exp_family>)[第 3.4 节] 以及整本书中， 当 $bold(theta)$ 是指数族分布的典范参数时， 我们也会使用记号 $p_(bold(theta))$ 来代替 $p_(bold(lambda))$。

=== 推断
<推断>
这种概率方法的主要优势在于，我们的预测模型比仅仅学习一个从 $cal(X)$ 到 $cal(Y)$ 的函数要丰富得多。 现在我们可以获得 $cal(Y)$ 中各种可能结果的完整分布，并可以计算各种统计量：

- 概率：$bb(P) \( Y = bold(y) \| X = bold(x) \)$ 或 $bb(P) \( Y in cal(A) \| X = bold(x) \)$，

- 期望：$bb(E) \[ phi.alt \( Y \) \| X = bold(x) \]$，其中 $phi.alt$ 为某个函数，

- 方差：$bb(V) \[ phi.alt \( Y \) \| X = bold(x) \]$，

- 众数：$"arg max"_(bold(y) in cal(Y)) p_(bold(lambda)) \( bold(y) \)$。

下面我们回顾对二分类、 多分类、 回归、 多元回归 以及整数回归有用的概率分布。 在下文中， 为了使记号更简洁， 我们省略对 $bold(x)$ 的依赖。

=== 二分类
<二分类>
对于 #strong[二元结果]，即 $cal(Y) = { 0 \, 1 }$， 我们可以使用参数为 $ lambda colon.eq pi in \[ 0 \, 1 \] . $ 的 #strong[伯努利分布]。 当随机变量 $Y$ 服从参数为 $pi$ 的伯努利分布时，我们记作 $ Y tilde.op upright(B e r n o u l l i) \( pi \) . $ 该分布的 PMF 为 $ p_pi \( y \) colon.eq cases(delim: "{", pi & upright("若 ") y = 1, 1 - pi & upright("若 ") y = 0) . $ 伯努利分布是单次试验的 #strong[二项分布]。 由于 $y in { 0 \, 1 }$，PMF 可以改写为 $ p_pi \( y \) = pi^y \( 1 - pi \)^(1 - y) . $ 均值为 $ bb(E) \[ Y \] = pi = bb(P) \( Y = 1 \) $ 方差为 $ bb(V) \[ Y \] = pi \( 1 - pi \) = bb(P) \( Y = 1 \) bb(P) \( Y = 0 \) . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/bernoulli.pdf", width: 137.6pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.1* #h(0.4em) #strong[伯努利分布]， 此处以参数 $pi = 0.8$ 展示其 PMF 与 CDF。 其均值函数为 $pi = A' \( theta \) = upright(l o g i s t i c) \( theta \) = frac(1, 1 + exp \( - theta \))$， 其中 $theta$ 例如是神经网络的输出。 负对数似然导出 #strong[logistic 损失]， $L \( theta \, y \) = upright(s o f t p l u s) \( theta \) - theta y = log \( 1 + exp \( theta \) \) - theta y$。 图中展示了 $y in { 0 \, 1 }$ 时的损失曲线。]]
] <proba_learn:fig:bernoulli>

#heading(level: 4, numbering: none)[使用 sigmoid 函数的参数化]
<使用-sigmoid-函数的参数化>
由于伯努利分布的参数 $pi$ 必须属于 $\[ 0 \, 1 \]$，我们通常使用一个 #strong[sigmoid 函数] （#link(<neural_nets:sec:sigmoids>)[第 4.4.3 小节]），例如 #strong[logistic 函数]作为输出层： $ pi colon.eq f \( bold(x) \, bold(w) \) colon.eq upright(l o g i s t i c) \( g \( bold(x) \, bold(w) \) \) \, $ 其中 $g : cal(X) times cal(W) arrow.r bb(R)$ 例如是一个神经网络， 而 $ upright(l o g i s t i c) \( a \) colon.eq frac(1, 1 + exp \( - a \)) in \( 0 \, 1 \) . $ 当 $g$ 关于 $bold(w)$ 为线性时， 这就是所谓的 #strong[二元 logistic 回归]。

#thmbox("注", "3.1")[
#strong[与 logistic 分布的联系]#h(0.5em) 具有均值与尺度参数 $mu$ 和 $sigma$ 的 logistic 分布 是一个 #strong[连续]概率分布，其 PDF 为 $ p_(mu \, sigma) \( u \) colon.eq 1 / sigma p_(0 \, 1) (frac(u - mu, sigma)) $ 其中 $ p_(0 \, 1) \( z \) colon.eq frac(exp \( - z \), \( 1 + exp \( - z \) \)^2) . $ 若随机变量 $U$ 服从参数为 $mu$ 和 $sigma$ 的 logistic 分布，我们记作 $U tilde.op upright(L o g i s t i c) \( mu \, sigma \)$。 $U tilde.op upright(L o g i s t i c) \( mu \, sigma \)$ 的 CDF 为 $ bb(P) \( U lt.eq u \) = integral_(- oo)^u p_(mu \, sigma) \( t \) d t = upright(l o g i s t i c) (frac(u - mu, sigma)) . $ 因此，若 $ U tilde.op upright(L o g i s t i c) \( mu \, sigma \) $ 且 $ Y tilde.op upright(B e r n o u l l i) (upright(l o g i s t i c) (frac(u - mu, sigma))) \, $ 则 $ bb(P) \( Y = 1 \) = bb(P) \( U lt.eq u \) . $ 这里，$U$ 可以被解释为一个连续潜变量， 而 $u$ 是一个阈值。
] <proba_learn:rem:logistic>
#box(width: 0pt)[] <proba_learn:rem:link_with_logistic_dist>
=== 多分类
<多分类>
对于有 $M$ 种可能选择的 #strong[分类结果]， 即 $cal(Y) = \[ M \]$， 我们可以使用参数为 $ bold(lambda) colon.eq bold(pi) in triangle.stroked.t^M \, $ 的 #strong[分类分布]，其中我们定义概率单纯形 $ triangle.stroked.t^M colon.eq { bold(pi) in bb(R)_(+)^M : chevron.l bold(pi) \, "𝟏" chevron.r = 1 } \, $ 即有效离散概率分布的集合。 当 $Y$ 服从参数为 $bold(pi)$ 的分类分布时， 我们记作 $ Y tilde.op upright(C a t e g o r i c a l) \( bold(pi) \) . $ 分类分布的 PMF 为 $ p_(bold(pi)) \( y \) colon.eq chevron.l bold(pi) \, phi.alt \( y \) chevron.r = pi_y \, $ 其中 $ phi.alt \( y \) colon.eq bold(e)_y $ 是坐标 $y in \[ M \]$ 对应的标准基向量。

由于 $Y$ 是分类变量，计算 $Y$ 的期望没有意义， 但我们可以计算 $phi.alt \( Y \) = bold(e)_Y$ 的期望， $ bb(E)_(Y tilde.op p_(bold(pi))) \[ phi.alt \( Y \) \] = bold(pi) . $ 因此， 与伯努利分布的情形一样， 此时均值与概率分布（由向量 $bold(pi)$ 表示）是相同的。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/categorical.pdf", width: 137.6pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.2* #h(0.4em) #strong[分类分布]， 此处以参数 $bold(pi) = \( 0.3 \, 0.6 \, 0.1 \)$ 展示其 PMF 与 CDF。 其均值函数为 $bold(pi) = nabla A \( bold(theta) \) = upright(s o f t a r g m a x) \( bold(theta) \)$， 其中 $bold(theta) in bb(R)^M$ 例如是神经网络的输出。 这里，为了便于说明，我们取 $bold(theta) = \( s \, 1 \, 0 \)$ 并只改变 $s$。由于均值函数 $nabla A \( bold(theta) \)$ 属于 $bb(R)^3$， 我们选择展示 $chevron.l nabla A \( bold(theta) \) \, bold(e)_i chevron.r = nabla A \( bold(theta) \)_i$， 其中 $i in { 1 \, 2 \, 3 }$。 负对数似然导出 #strong[logistic 损失]， $L \( bold(theta) \, bold(y) \) = upright(l o g s u m e x p) \( bold(theta) \) - chevron.l bold(theta) \, bold(y) chevron.r$。 图中展示了 $bold(y) in { bold(e)_1 \, bold(e)_2 \, bold(e)_3 }$ 时的损失曲线，同样取 $bold(theta) = \( s \, 1 \, 0 \)$ 并改变 $s$。]]
] <proba_learn:fig:categorical>

#heading(level: 4, numbering: none)[使用 softargmax 的参数化]
<使用-softargmax-的参数化>
由于分类分布的参数向量 $bold(pi)$ 必须属于 $triangle.stroked.t^M$，我们通常使用 softargmax 作为输出层： $ bold(pi) colon.eq f \( bold(x) \, bold(w) \) colon.eq upright(s o f t a r g m a x) \( g \( bold(x) \, bold(w) \) \) \, $ 其中 $g : cal(X) times cal(W) arrow.r bb(R)^M$ 例如是一个神经网络， 而 $ upright(s o f t a r g m a x) \( bold(u) \) colon.eq frac(exp \( bold(u) \), sum_j exp \( u_j \)) in upright(r e l i n t) \( triangle.stroked.t^M \) . $ softargmax 的输出位于 $triangle.stroked.t^M$ 的相对内部， $upright(r e l i n t) \( triangle.stroked.t^M \) = triangle.stroked.t^M inter bb(R)_(> 0)^M$。也就是说， 产生的概率总是严格为正。分类分布是单次试验的 #strong[多项分布]。 当 $g$ 关于 $bold(w)$ 为线性时， 因此这被称为 #strong[多分类]或 #strong[多项 logistic 回归]， 尽管严格来说多项分布可以使用多于一次的试验。

=== 回归
<回归>
对于#strong[实值结果]，即 $cal(Y) = bb(R)$，在众多选择中，我们可以使用参数为 $ bold(lambda) colon.eq \( mu \, sigma \) \, $ 的#strong[正态分布]，其中 $mu in bb(R)$ 是均值参数，$sigma in bb(R)_(+)$ 是标准差参数。 当 $Y$ 服从参数为 $\( mu \, sigma \)$ 的正态分布时，我们记作 $ Y tilde.op upright(N o r m a l) \( mu \, sigma \) . $ 其概率密度函数（PDF）为 $ p_(mu \, sigma) \( y \) colon.eq frac(1, sigma sqrt(2 pi)) exp (- 1 / 2 frac(\( y - mu \)^2, sigma^2)) . $ 期望为 $ bb(E)_(Y tilde.op p_(mu \, sigma)) \[ Y \] = mu . $ 概率视角的一个优点是，我们并不局限于预测均值。我们还可以计算累积分布函数（CDF） $ bb(P) \( Y lt.eq y \) = 1 / 2 [1 + upright(e r f) (frac(y - mu, sigma sqrt(2)))] \, $ 其中我们用到了#strong[误差函数] $ "erf" \( z \) colon.eq 2 / sqrt(pi) integral_0^z e^(- t^2) thin upright(d) t . $ 该函数在大多数科学计算库中都有提供，例如 SciPy @scipy2020。 我们还可以写成 $ bb(P) \( Y lt.eq y \) = Phi (frac(y - mu, sigma)) $ 其中

#eqblock("(3.1)", $ Phi \( z \) colon.eq 1 / 2 [1 + upright(e r f) (z / sqrt(2))] $) <proba_learn:eq:normal_cdf>

是标准高斯分布（均值为零、方差为一）的累积分布函数。 由累积分布函数，我们还容易得到 $ bb(P) \( a < Y lt.eq b \) = 1 / 2 [upright(e r f) (frac(b - mu, sigma sqrt(2))) - upright(e r f) (frac(a - mu, sigma sqrt(2)))] . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/gaussian.pdf", width: 137.6pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.3* #h(0.4em) 均值为 $mu$、方差为 $sigma^2 = 1$ 的#strong[高斯分布]。 其均值函数为 $mu = A' \( theta \) = theta$， 其中 $theta$ 例如是神经网络的输出。 负对数似然导出#strong[平方损失]， $L \( theta \, y \) = \( y - theta \)^2$。 图中展示了 $y in { - 2 \, 0 \, 2 }$ 时的损失曲线。]]
] <proba_learn:fig:gaussian>

#heading(level: 4, numbering: none)[参数化]
<参数化>
通常在回归中，均值由模型输出，而标准差 $sigma$ 保持固定（通常设为 $1$）。 由于 $mu$ 不受约束，我们可以简单地设 $ mu colon.eq f \( bold(x) \, bold(w) \) in bb(R) \, $ 其中 $f : cal(X) times cal(W) arrow.r bb(R)$ 例如是一个神经网络。 也就是说，$f$ 的输出就是该分布的均值， $ bb(E)_(Y tilde.op p_(mu \, 1)) \[ Y \] = mu = f \( bold(x) \, bold(w) \) . $ 如上所示，我们还可以利用 $mu$ 来预测 $bb(P) \( Y lt.eq y \)$ 或 $bb(P) \( a < Y lt.eq b \)$。

=== 多元回归
<多元回归>
更一般地，对于#strong[多元结果]，即 $cal(Y) = bb(R)^M$，我们可以使用参数为 $ bold(lambda) colon.eq \( bold(mu) \, bold(Sigma) \) \, $ 的#strong[多元正态分布]，其中 $bold(mu) in bb(R)^M$ 是均值， $bold(Sigma) in bb(R)^(M times M)$ 是协方差矩阵。 当 $Y$ 服从参数为 $\( bold(mu) \, bold(Sigma) \)$ 的多元正态分布时，我们记作 $ Y tilde.op upright(N o r m a l) \( bold(mu) \, bold(Sigma) \) . $ 其概率密度函数为 $ p_(bold(mu) \, bold(Sigma)) \( bold(y) \) colon.eq 1 / sqrt(\( 2 pi \)^M \| bold(Sigma) \|) exp (- 1 / 2 chevron.l bold(y) - bold(mu) \, bold(Sigma)^(- 1) \( bold(y) - bold(mu) \) chevron.r) . $ 使用对角协方差矩阵等价于对每个 $Y_j$（$j in \[ M \]$）使用 $M$ 个独立的正态分布。 期望为 $ bb(E)_(Y tilde.op p_(bold(mu) \, bold(Sigma))) \[ Y \] = bold(mu) . $

#heading(level: 4, numbering: none)[参数化]
<参数化-1>
通常在多元回归中，均值由模型输出，而协方差矩阵保持固定 （通常设为单位矩阵）。 由于 $bold(mu)$ 同样不受约束，我们可以简单地设 $ bold(mu) colon.eq f \( bold(x) \, bold(w) \) in bb(R)^M . $ 更一般地，我们可以对函数 $f$ 进行参数化，使其同时输出均值 $bold(mu)$ 和协方差矩阵 $bold(Sigma)$，即 $ \( bold(mu) \, bold(Sigma) \) colon.eq f \( bold(x) \, bold(w) \) in bb(R)^M times bb(R)^(M times M) . $ 函数 $f$ 的设计必须保证 $bold(Sigma)$ 是对称半正定的。这一点很容易实现，例如通过将 $bold(Sigma)$ 参数化为 $bold(Sigma) = bold(S) bold(S)^top$，其中 $bold(S)$ 为某个矩阵。

=== 整数回归
<整数回归>
对于#strong[整数结果]，即 $cal(Y) = bb(N)$，在众多选择中，我们可以使用均值为 $lambda > 0$ 的#strong[泊松分布]。 当 $Y$ 服从参数为 $lambda$ 的泊松分布时，我们记作 $ Y tilde.op upright(P o i s s o n) \( lambda \) . $ 其概率质量函数（PMF）为 $ bb(P) \( Y = y \) = p_lambda \( y \) colon.eq frac(lambda^y exp \( - lambda \), y !) . $ 它表示在一个时间区间内发生 $y$ 个事件的概率。泊松分布常用于可能事件数量很大、但每个事件都很罕见的情形。

其累积分布函数为 $ bb(P) \( Y lt.eq y \) = sum_(i = 0)^y bb(P) \( Y = i \) . $ 泊松分布意味着#strong[离散指数]（方差与均值之比）为 $1$，因为 $ bb(E) \[ Y \] = bb(V) \[ Y \] = lambda . $ 当这一假设不合适时，可以使用广义泊松分布 @satterthwaite1942generalized。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/poisson.pdf", width: 137.6pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.4* #h(0.4em) 均值为 $lambda$ 的#strong[泊松分布]。 对于概率质量函数和累积分布函数，标记之间的连线仅用于辅助视觉观察：泊松分布不会给非整数值分配概率质量。 其均值函数为 $lambda = A' \( theta \) = exp \( theta \)$， 其中 $theta$ 例如是神经网络的输出。 负对数似然导出#strong[泊松损失]， $L \( theta \, y \) = - log p_lambda \( y \) = - y theta + exp \( theta \) + log \( y ! \)$， 它是 $theta$ 的凸函数。 图中展示了 $y in { 1 \, 4 \, 10 }$ 时的损失曲线。]]
] <proba_learn:fig:poisson>

#heading(level: 4, numbering: none)[使用指数函数的参数化]
<使用指数函数的参数化>
由于泊松分布的参数 $lambda$ 必须严格为正，我们通常使用指数函数作为输出层： $ lambda colon.eq f \( bold(x) \, bold(w) \) colon.eq exp \( g \( bold(x) \, bold(w) \) \) > 0 \, $ 其中 $g : cal(X) times cal(W) arrow.r bb(R)$。

=== 损失函数
<损失函数>
我们现在讨论如何从输入-输出对 $\( bold(x)_1 \, bold(y)_1 \) \, dots.h \, \( bold(x)_N \, bold(y)_N \)$ 中学习模型参数 $bold(w) in cal(W)$。

#heading(level: 4, numbering: none)[确定性方法与概率方法]
<确定性方法与概率方法>
在确定性方法中，如果我们使用映射 $f : cal(X) times cal(W) arrow.r cal(Y)$，可以构造如下形式的目标函数 $ L \( bold(w) \) colon.eq 1 / N sum_(i = 1)^N ell \( f \( bold(x)_i \, bold(w) \) \, bold(y)_i \) \, $ 其中 $ell : cal(Y) times cal(Y) arrow.r bb(R)$ 是一个损失函数。遗憾的是，若 $cal(Y)$ 是离散输出空间（分类问题正是如此），$L \( bold(w) \)$ 通常是#strong[不连续]的，这使得优化变得困难。

相比之下，在概率方法中，我们使用映射 $f : cal(X) times cal(W) arrow.r Lambda$ 得到分布参数，并且可以构造如下形式的目标 $ L \( bold(w) \) colon.eq 1 / N sum_(i = 1)^N ell \( f \( bold(x)_i \, bold(w) \) \, bold(y)_i \) \, $ 其中 $ell : Lambda times cal(Y) arrow.r bb(R)$。这通常是一个#strong[连续]的目标，因为 $Lambda$ 通常是连续集合，且即使 $p_(bold(lambda))$ 是离散集合 $cal(Y)$ 上的分布，$p_(bold(lambda))$ 关于 $bold(lambda)$ 也是连续变化的。换言之，概率方法不仅因其允许我们进行的推断（概率、期望、方差、众数）而强大，还因为它允许我们构造一个连续且通常可微的目标函数！

这在#link(<proba_learn:fig:deter_vs_proba>)[图 3.5]中进行了总结。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/deterministic_vs_probabilistic.pdf", width: 430.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.5* #h(0.4em) 确定性方法与概率方法的总结。]]
] <proba_learn:fig:deter_vs_proba>

#heading(level: 4, numbering: none)[负对数似然]
<负对数似然-1>
在#link(<proba_learn:sec:conditional_proba>)[第 3.3.1 小节]中简要回顾的条件设定下，我们可以使用最大似然估计（MLE）来估计 $f$ 的模型参数 $bold(w) in cal(W)$。给定一组输入-输出对 $\( bold(x)_1 \, bold(y)_1 \) \, dots.h \, \( bold(x)_N \, bold(y)_N \)$，我们选择使数据的#strong[似然]最大化的模型参数， $ hat(bold(w))_N colon.eq "arg max"_(bold(w) in cal(W)) product_(i = 1)^N p_(bold(lambda)_i) \( bold(y)_i \) \, $ 其中 $ bold(lambda)_i colon.eq f \( bold(x)_i \, bold(w) \) . $ 同样，这等价于最小化#strong[负对数似然]， $ hat(bold(w))_N = "arg min"_(bold(w) in cal(W)) - sum_(i = 1)^N log p_(bold(lambda)_i) \( bold(y)_i \) . $ 在上面的记号下，这对应于定义损失函数 $ ell \( bold(lambda)_i \, bold(y)_i \) colon.eq - log p_(bold(lambda)_i) \( bold(y)_i \) . $

#heading(level: 4, numbering: none)[重新导出著名的损失函数]
<重新导出著名的损失函数>
有趣的是，MLE 使我们能够重新导出若干常用的损失函数。

- 对于参数为 $lambda_i = pi_i = upright(l o g i s t i c) \( theta_i \)$ 的伯努利分布，其中 $theta_i colon.eq g \( bold(x)_i \, bold(w) \)$，我们有 $ - log p_(lambda_i) \( y_i \) & = - [y_i log pi_i + \( 1 - y_i \) log \( 1 - pi_i \)]\
   & = log \( 1 + exp \( theta_i \) \) - y_i theta_i\
   & = upright(s o f t p l u s) \( theta_i \) - y_i theta_i \, $ 这就是#strong[二元 logistic 损失]函数。

- 对于参数为 $bold(lambda)_i = bold(pi)_i = upright(s o f t a r g m a x) \( bold(theta)_i \)$ 的分类分布，其中 $bold(theta)_i colon.eq g \( bold(x)_i \, bold(w) \)$，我们有 $ - log p_(bold(lambda)_i) \( y_i \) & = - log pi_(i \, y_i)\
   & = log sum_(j = 1)^M exp \( theta_(i \, j) \) - theta_(i \, y_i)\
   & = upright(l o g s u m e x p) \( bold(theta)_i \) - chevron.l bold(theta)_i \, bold(e)_(y_i) chevron.r \, $ 这就是#strong[多类 logistic 损失]函数，也称为#strong[交叉熵损失]。

- 对于均值为 $lambda_i = mu_i = f \( bold(x)_i \, bold(w) \)$、方差固定为 $sigma_i^2$ 的正态分布，我们有 $ - log p_(lambda_i) \( y_i \) = frac(1, 2 sigma_i^2) \( y_i - mu_i \)^2 + 1 / 2 log sigma_i^2 + 1 / 2 log \( 2 pi \) \, $ 在单位方差并忽略常数的情况下，这就是#strong[平方损失]函数。

- 对于均值为 $lambda_i = exp \( theta_i \)$ 的泊松分布，其中 $theta_i colon.eq g \( bold(x)_i \, bold(w) \)$，我们有 $ - log p_(lambda_i) \( y_i \) & = - y_i log \( lambda_i \) + lambda_i + log \( y_i ! \)\
   & = - y_i theta_i + exp \( theta_i \) + log \( y_i ! \) $ 这就是#strong[泊松损失]函数。当 $y_i gt.eq 0$ 时，该损失函数关于 $lambda_i$ 和 $theta_i$ 都是凸的。

== 指数族分布
<proba_learn:sec:exp_family>
=== 定义
<定义>
指数族是一类概率分布，其 PMF 或 PDF 可以写成如下形式 $ p_(bold(theta)) \( bold(y) \) & = frac(h \( bold(y) \) exp [chevron.l bold(theta) \, phi.alt \( bold(y) \) chevron.r], exp \( A \( bold(theta) \) \))\
 & = h \( bold(y) \) exp [chevron.l bold(theta) \, phi.alt \( bold(y) \) chevron.r - A \( bold(theta) \)] \, $ 其中 $bold(theta)$ 是分布的#strong[自然参数]或#strong[典范参数]。函数 $h$ 称为底测度。函数 $phi.alt$ 是#strong[充分统计量]：它包含了关于 $bold(y)$ 的全部信息，并用于将 $bold(y)$ 嵌入到一个向量空间中。函数 $A$ 是#strong[对数配分函数]或#strong[对数归一化因子]（详见下文）。我们在#link(<proba_learn:sec:cpd>)[第 3.3 节]中回顾的所有分布都属于指数族。稍作记号上的滥用，我们用 $p_(bold(lambda))$ 表示#strong[原始形式]的分布，用 $p_(bold(theta))$ 表示#strong[指数族形式]的分布。正如我们将看到的，我们可以在 $bold(theta)$ 与 $bold(lambda)$ 之间相互转换。下面我们举例说明如何将一个分布改写为指数族形式。

#thmbox("例", "3.2")[
#strong[伯努利分布]#h(0.5em) 参数为 $lambda = pi$ 的伯努利分布的 PMF 等于 $ p_lambda \( y \) & colon.eq pi^y \( 1 - pi \)^(1 - y)\
 & = exp \( log \( pi^y \( 1 - pi \)^(1 - y) \) \)\
 & = exp \( y log \( pi \) + \( 1 - y \) log \( 1 - pi \) \)\
 & = exp \( log \( pi \/ \( 1 - pi \) \) y + log \( 1 - pi \) \)\
 & = exp \( theta y - log \( 1 + exp \( theta \) \) \)\
 & = exp \( theta y - upright(s o f t p l u s) \( theta \) \)\
 & eq.colon p_theta \( y \) . $ 因此，伯努利分布属于指数族，其自然参数为 $theta = upright(l o g i t) \( pi \) colon.eq log \( pi \/ \( 1 + pi \) \)$。反之，我们有 $pi = upright(l o g i s t i c) \( theta \) = frac(1, 1 + exp \( - theta \))$。
]
我们在#link(<proba_learn:tab:exponential_family>)[表 3.1]中将前面描述的分布改写为指数族形式。这个列表并不详尽：指数族中还有更多的分布！@barndorff2014information

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 3.1* #h(0.4em) 指数族中分布的示例。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([], [Bernoulli], [Categorical],),
    table.hline(),
    [$cal(Y)$], [${ 0 \, 1 }$], [$\[ M \]$],
    [$bold(lambda)$], [$pi = upright(l o g i s t i c) \( theta \)$], [$bold(pi) = upright(s o f t a r g m a x) \( bold(theta) \)$],
    [$bold(theta)$], [$upright(l o g i t) \( pi \)$], [$log bold(pi) + A \( bold(theta) \)$],
    [$phi.alt \( y \)$], [$y$], [$bold(e)_y$],
    [$A \( bold(theta) \)$], [$upright(s o f t p l u s) \( theta \)$], [$upright(l o g s u m e x p) \( bold(theta) \)$],
    [$h \( y \)$], [1], [1],
    [], [正态分布（仅位置）], [正态分布（位置-尺度）],
    [$cal(Y)$], [$bb(R)$], [$bb(R)$],
    [$bold(lambda)$], [$mu = theta sigma$], [$\( mu \, sigma^2 \) = \( frac(- theta_1, 2 theta_2) \, frac(- 1, 2 theta_2) \)$],
    [$bold(theta)$], [$mu / sigma$], [$\( mu / sigma^2 \, frac(- 1, 2 sigma^2) \)$],
    [$phi.alt \( y \)$], [$y / sigma$], [$\( y \, y^2 \)$],
    [$A \( bold(theta) \)$], [$theta^2 / 2 = frac(mu^2, 2 sigma^2)$], [$frac(- theta_1^2, 4 theta_2) - 1 / 2 log \( - 2 theta_2 \) = frac(mu^2, 2 sigma^2) + log sigma$],
    [$h \( y \)$], [$frac(exp \( frac(- y^2, 2 sigma^2) \), sqrt(2 pi) sigma)$], [$1 / sqrt(2 pi)$],
    [], [多元正态分布], [Poisson 分布],
    [$cal(Y)$], [$bb(R)^M$], [$bb(N)$],
    [$bold(lambda)$], [$\( bold(mu) \, bold(Sigma) \) = \( - 1 / 2 bold(theta)_2^(- 1) bold(theta)_1 \, - 1 / 2 bold(theta)_2^(- 1) \)$], [$lambda = exp \( theta \)$],
    [$bold(theta)$], [$\( bold(Sigma)^(- 1) bold(mu) \, - 1 / 2 bold(Sigma)^(- 1) \)$], [$log lambda$],
    [$phi.alt \( bold(y) \)$], [$\( bold(y) \, bold(y) bold(y)^top \)$], [$y$],
    [$A \( bold(theta) \)$], [$- 1 / 4 bold(theta)_1^top bold(theta)_2^(- 1) bold(theta)_1 - 1 / 2 log \| - 2 bold(theta)_2 \|$], [$exp \( theta \)$],
    [], [$= 1 / 2 bold(mu)^top bold(Sigma)^(- 1) bold(mu) + 1 / 2 log \| bold(Sigma) \|$], [],
    [$h \( bold(y) \)$], [$\( 2 pi \)^(- M \/ 2)$], [$1 \/ y !$],
  )]]
] <proba_learn:tab:exponential_family>

=== 对数配分函数
<对数配分函数>
为简单起见，我们在本节中重点讨论离散变量。 然而，本节所述的结果对连续变量同样成立 @wainwright_2008。 对数配分函数 $A$ 是分布的归一化因子的对数， $ A \( bold(theta) \) colon.eq log sum_(bold(y) in cal(Y)) h \( bold(y) \) exp [chevron.l bold(theta) \, phi.alt \( bold(y) \) chevron.r] . $ 我们将有效参数的集合记为 $ Theta colon.eq { bold(theta) in bb(R)^M : A \( bold(theta) \) < + oo } subset.eq bb(R)^M . $ 我们可以方便地将 $A \( bold(theta) \)$ 改写为 $ A \( bold(theta) \) = upright(l o g s u m e x p) \( B \( bold(theta) \) \) colon.eq log sum_(bold(y) in cal(Y)) exp \( \[ B \( bold(theta) \) \]_(bold(y)) \) \, $ 其中我们定义了#strong[仿射映射] $ B \( bold(theta) \) colon.eq \( chevron.l bold(theta) \, phi.alt \( bold(y) \) chevron.r + log h \( bold(y) \) \)_(bold(y) in cal(Y)) . $ 由于 $A \( bold(theta) \)$ 是 $upright(l o g s u m e x p)$（一个凸函数）与 $B$（一个仿射映射）的复合， 我们立即得到以下命题。

#thmbox("命题", "3.1")[
#strong[对数配分函数的凸性]#h(0.5em) $A \( bold(theta) \)$ 是凸函数。
] <proba_learn:prop:convexity_A>
对数配分函数的一个重要性质是，其梯度等于 $phi.alt \( Y \)$ 在 $p_(bold(theta))$ 下的期望。

#thmbox("命题", "3.2")[
#strong[对数配分函数的梯度]#h(0.5em) $ bold(mu) \( bold(theta) \) colon.eq nabla A \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ phi.alt \( Y \) \] in cal(M) . $
] <proba_learn:prop:grad_A>
#block[
#strong[证明.] 该结果直接由下式得出： $ nabla A \( bold(theta) \) = partial B \( bold(theta) \)^(*) nabla upright(l o g s u m e x p) \( B \( bold(theta) \) \) = \( phi.alt \( bold(y) \) \)_(bold(y) in cal(Y)) med upright(s o f t m a x) \( B \( bold(theta) \) \) . $~◻

]
因此，梯度 $nabla A \( bold(theta) \)$ 常被称为#strong[均值函数]。 可实现的均值 $bold(mu) \( bold(theta) \)$ 的集合定义为 $ cal(M) colon.eq upright(c o n v) \( phi.alt \( cal(Y) \) \) colon.eq { bb(E)_p \[ phi.alt \( Y \) \] : p in cal(P) \( cal(Y) \) } \, $ 其中 $upright(c o n v) \( cal(S) \)$ 是 $cal(S)$ 的凸包， $cal(P) \( cal(Y) \)$ 是 $cal(Y)$ 上有效概率分布的集合。

类似地，海森矩阵 $nabla^2 A \( bold(theta) \)$ 等于 $phi.alt \( Y \)$ 在 $p_(bold(theta))$ 下的协方差矩阵 @wainwright_2008[Chapter 3]。

当指数族是#strong[极小的]（minimal），即参数 $bold(theta)$ 唯一地确定分布时，已知 $nabla A$ 是从 $Theta$ 到 $cal(M)$ 的一一映射。也就是说， $bold(mu) \( bold(theta) \) = nabla A \( bold(theta) \)$ 且 $bold(theta) = \( nabla A \)^(- 1) \( bold(mu) \( bold(theta) \) \)$。

=== 最大熵原理
<最大熵原理>
假设我们观测到某些观测值 $bold(y)_1 \, dots.h \, bold(y)_N$ 的经验均值 $hat(bold(mu)) = 1 / N sum_(i = 1)^N phi.alt \( bold(y)_i \) in cal(M)$。 我们如何找到一个达到该均值的概率分布？显然，这样的分布可能不唯一。 在所有可能的分布中进行选择的一种方法是使用#strong[最大熵原理]。 我们将香农熵定义为 $ H \( p \) colon.eq - sum_(bold(y) in cal(Y)) p \( bold(y) \) log p \( bold(y) \) $ （对离散变量），以及 $ H \( p \) colon.eq - integral_(cal(Y)) p \( y \) log p \( y \) d y $ （对连续变量）。它刻画了 $p$ 的"不确定性"程度，即当分布为均匀分布时熵最大。 于是，满足一阶矩条件（即其期望与经验均值相匹配）的#strong[最大熵分布]为 $ p^star.op colon.eq "arg max"_(p in cal(P) \( cal(Y) \)) H \( p \) quad upright("s.t.") quad bb(E)_(Y tilde.op p) \[ phi.alt \( Y \) \] = hat(bold(mu)) . $ 可以证明，最大熵分布必然属于以 $phi.alt$ 为充分统计量的指数族，且其典范参数 $bold(theta)$ 与上述约束的#strong[拉格朗日乘子]相一致 @wainwright_2008[Section 3.1]。

=== 最大似然估计
<最大似然估计>
如 #link(<proba_learn:sec:mle>)[第 3.2 节] 所述， 为了将指数族分布的参数 $bold(theta) in Theta$ 拟合到某些 i.i.d.~观测值 $bold(y)_1 \, dots.h \, bold(y)_N$，我们可以使用最大似然估计（MLE）原理，即 $ hat(bold(theta))_N = "arg max"_(bold(theta) in Theta) product_(i = 1)^N p_(bold(theta)) \( bold(y)_i \) = "arg min"_(bold(theta) in Theta) - sum_(i = 1)^N log p_(bold(theta)) \( bold(y)_i \) . $ 幸运的是，对于指数族分布，对数概率/密度具有特别简单的形式。

#thmbox("命题", "3.3")[
#strong[负对数似然]#h(0.5em) 指数族分布的负对数似然为 $ - log p_(bold(theta)) \( bold(y) \) = A \( bold(theta) \) - chevron.l bold(theta) \, phi.alt \( bold(y) \) chevron.r - log h \( bold(y) \) . $ 其梯度为 $ - nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) = nabla A \( bold(theta) \) - phi.alt \( bold(y) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ phi.alt \( Y \) \] - phi.alt \( bold(y) \) $ 其海森矩阵为 $ - nabla_(bold(theta))^2 log p_(bold(theta)) \( bold(y) \) = nabla^2 A \( bold(theta) \) \, $ 它与 $bold(y)$ #strong[无关]。
] <proba_learn:prop:negative_ll_exp_family>
由 #link(<proba_learn:prop:convexity_A>)[命题 3.1] 可知， $bold(theta) mapsto - log p_(bold(theta)) \( bold(y) \)$ 是#strong[凸的]。 有趣的是，我们看到该梯度是模型下 $phi.alt \( Y \)$ 的期望与观测到的 $phi.alt \( bold(y) \)$ 之间的#strong[残差]。 因此，指数族分布的负对数似然可以看作是在进行一阶矩匹配。

=== 指数族的概率学习
<指数族的概率学习>
在监督概率学习设定中， 我们希望估计形如 $p_(bold(w)) \( bold(y) divides bold(x) \)$ 的条件分布。 给定一个模型函数 $f$，例如神经网络， 定义这种条件分布的一种常见方法 是将其归约为无条件设定， $ p_(bold(w)) \( bold(y) divides bold(x) \) colon.eq p_(bold(theta)) \( bold(y) \) quad upright("其中") quad bold(theta) colon.eq f \( bold(x) \, bold(w) \) . $ 换言之，$f$ 的作用是在给定某个输入 $bold(x)$ 的情况下产生 $p_(bold(theta))$ 的参数。 它是一个从 $cal(X) times cal(W)$ 到 $Theta$ 的函数。 注意，$f$ 必须被设计成使其输出落在 $ Theta colon.eq { bold(theta) in bb(R)^M : A \( bold(theta) \) < + oo } . $ 之中。很多时候，$Theta$ 就是整个 $bb(R)^M$，但并非总是如此。 例如，正如我们之前讨论过的，对于多元正态分布， 其中 $bold(theta) = \( bold(mu) \, bold(Sigma) \) = f \( bold(x) \, bold(w) \)$，我们需要 确保 $bold(Sigma)$ 是一个半正定矩阵。

#heading(level: 4, numbering: none)[训练]
<训练>
给定输入-输出对 ${ \( bold(x)_i \, bold(y)_i \) }_(i = 1)^N$， 我们随后希望通过最小化负对数似然 来寻找 $f \( bold(x) \, bold(w) \)$ 的参数 $bold(w)$： $ "arg min"_(bold(w) in cal(W)) - sum_(i = 1)^N log p_(bold(theta)_i) \( bold(y)_i \) = "arg min"_(bold(w) in cal(W)) sum_(i = 1)^N A \( bold(theta)_i \) - chevron.l bold(theta)_i \, phi.alt \( bold(y)_i \) chevron.r $ 其中 $bold(theta)_i colon.eq f \( bold(x)_i \, bold(w) \)$。 虽然对于指数族分布，$- log p_(bold(theta)) \( bold(y) \)$ 是 $bold(theta)$ 的凸函数， 但我们强调，当 $f$ 是#strong[非线性]函数（例如神经网络）时， $- log p_(f \( bold(x) \, bold(w) \)) \( bold(y) \)$ 通常是 $bold(w)$ 的非凸函数。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/proba_learning/fig/exp_family.pdf", width: 430.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 3.6* #h(0.4em) 广义线性模型。]]
] <proba_learn:fig:glm>

#heading(level: 4, numbering: none)[推断]
<推断-1>
在通过最小化上述目标函数找到 $bold(w)$ 之后， 对于新输入 $bold(x)$，有若干种可行的推断策略。

- #strong[期望。] 当目标是计算 $phi.alt \( Y \)$ 的期望时，我们可以使用 $nabla A \( f \( bold(x) \, bold(w) \) \)$。也就是说，我们先通过 $bold(theta) = f \( bold(x) \, bold(w) \)$ 计算与 $bold(x)$ 相关联的分布参数，然后再通过 $bold(mu) = nabla A \( bold(theta) \)$ 计算均值。 当 $f$ 关于 $bold(w)$ 是线性的时候，复合函数 $nabla A compose f$ 被称为 #strong[广义线性模型]。 这在 #link(<proba_learn:fig:glm>)[图 3.6] 中进行了说明。

- #strong[概率。] 当目标是计算某个 $bold(y)$ 的概率时， 我们可以通过 $bold(theta) = f \( bold(x) \, bold(w) \)$ 计算与 $bold(x)$ 相关联的分布参数，然后计算 $bb(P) \( Y = bold(y) \| X = bold(x) \) = p_(bold(theta)) \( bold(y) \)$。 在分类分布（伯努利分布是其特例）的特殊情形下，我们再次指出， 均值与概率向量是重合的： $ bold(mu) = bold(pi) = nabla A \( bold(theta) \) = upright(s o f t a r g m a x) \( bold(theta) \) in triangle.stroked.t^M . $

- #strong[其他统计量。]当目标是计算其他量， 例如方差或累积分布函数（CDF）时，我们可以把自然参数 $bold(theta)$ 转换为原始分布参数 $bold(lambda)$（示例见 #link(<proba_learn:tab:exponential_family>)[表 3.1]）。 然后，我们可以使用原始形式分布的既有公式 来计算所需的量。

== 本章小结
<本章小结>
- 我们回顾了#strong[离散]与 #strong[连续]概率分布。

- 我们了解了如何利用#strong[最大似然估计]（MLE）原理 将分布参数拟合到数据，并看到了它与 #strong[KL 散度]的联系。

- 我们看到，与其设计一个从输入空间 $cal(X)$ 到输出空间 $cal(Y)$ 的模型函数，不如通过设计一个从 $cal(X)$ 到 #strong[分布参数] $Lambda$ 的模型函数来进行#strong[概率监督学习]。

- 利用由此得到的参数化#strong[条件分布]， 我们不仅能够计算输出概率，还能计算各种统计量， 例如输出的均值和方差。

- 我们回顾了#strong[指数族]， 它是众多分布的一种有原则的推广， 并且我们看到它与#strong[最大熵原理]紧密相关。

- 重要的是，本章所述的方法都能产生完全有效的 #strong[计算图]，这意味着我们可以将它们与神经网络结合， 并使用自动微分来计算它们的导数。
