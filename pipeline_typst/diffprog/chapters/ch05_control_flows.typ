#import "../template.typ": *

= 控制流
<chap:cf>

控制流，例如条件语句或循环， 是计算机程序设计的重要组成部分， 因为它们使我们能够表达复杂的程序。 因此，一个自然的问题是：这些结构能否被纳入可微程序之中？ 这正是本章所要研究的内容。

== 比较算子
<比较算子>
控制流依赖于#strong[比较算子]， 又称#strong[关系算子]。 形式上，我们可以把比较算子 $pi = upright(o p) \( u_1 \, u_2 \)$ 定义为从 $u_1 in bb(R)$ 和 $u_2 in bb(R)$ 到 $pi in { 0 \, 1 }$ 的函数。 二值（布尔）输出 $pi$ 随后可在条件语句（见 #link(<cf:sec:if_else>)[第 5.6 节]、#link(<cf:sec:else_if>)[第 5.7 节]）中使用， 用于决定执行哪一个分支。 我们定义以下算子，如图 #link(<cf:fig:hard_compa_ops>)[图 5.1] 所示：

- #strong[大于：] $ upright(g t) \( u_1 \, u_2 \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") u_1 gt.eq u_2, 0 & upright(" 否则 "))\
   & = upright(s t e p) \( u_1 - u_2 \) $

- #strong[小于：] $ upright(l t) \( u_1 \, u_2 \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") u_1 lt.eq u_2, 0 & upright(" 否则 "))\
   & = upright(s t e p) \( u_2 - u_1 \) $

- #strong[等于：] $ upright(e q) \( u_1 \, u_2 \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") \| u_1 - u_2 \| = 0, 0 & upright(" 否则 "))\
   & = upright(g t) \( u_2 \, u_1 \) dot.op upright(g t) \( u_1 \, u_2 \)\
   & = upright(s t e p) \( u_2 - u_1 \) dot.op upright(s t e p) \( u_1 - u_2 \)\
   $

- #strong[不等于：] $ upright(n e q) \( u_1 \, u_2 \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") \| u_1 - u_2 \| > 0, 0 & upright(" 否则 "))\
   & = 1 - upright(e q) \( u_1 \, u_2 \)\
   & = 1 - upright(s t e p) \( u_2 - u_1 \) dot.op upright(s t e p) \( u_1 - u_2 \) \, $

其中 $upright(s t e p) : bb(R) arrow.r { 0 \, 1 }$ 是 #strong[Heaviside 阶跃函数] $ upright(s t e p) \( u \) colon.eq cases(delim: "{", 1 & upright(" 若 ") u gt.eq 0, 0 & upright(" 否则")) . $ Heaviside 阶跃函数是分段常数的。 在 $u = 0$ 处，该函数不连续。 在 $u eq.not 0$ 处，它是连续的，且具有#strong[零导数]。 由于我们介绍的比较算子都用 $upright(s t e p)$ 函数表达， 因此它们几乎处处连续、可微，且导数为零。所以，尽管它们的导数几乎处处有定义， 这些导数却是#strong[无信息]的，会阻碍梯度的反向传播。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/control_flows/fig/greater_equal_ops_hard.pdf", width: 100%)], [#image("/images/control_flows/fig/greater_equal_ops_soft_logistic.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.1* #h(0.4em) 大于与等于算子是不连续函数， 导致非黑即白的图像。它们可以通过对 Heaviside 阶跃函数的适当近似来平滑。]]
] <cf:fig:hard_compa_ops>

== 软不等式算子
<cf:sec:soft_cmp>
=== 启发式定义
<启发式定义>
为了得到不等式算子的#strong[连续松弛]， 我们可以启发式地把"大于"和"小于"表达式中的阶跃函数 替换为 sigmoid 函数 $upright(s i g m o i d)_sigma$，其中 $sigma > 0$ 是一个缩放参数。 这样的 sigmoid 函数应满足以下性质：

- $upright(s i g m o i d)_sigma \( - u \) = 1 - upright(s i g m o i d)_sigma \( u \)$，

- $lim_(u arrow.r oo) upright(s i g m o i d)_sigma \( u \) = 1$，

- $lim_(u arrow.r - oo) upright(s i g m o i d)_sigma \( u \) = 0$，

- $upright(s i g m o i d)_sigma \( 0 \) = 1 / 2$。

满足上述性质的两个 sigmoid 例子是 logistic 函数（标准 logistic 分布的 CDF） $ upright(s i g m o i d)_sigma \( u \) colon.eq upright(l o g i s t i c)_sigma \( u \) colon.eq frac(1, 1 + e^(- u \/ sigma)) in \( 0 \, 1 \) $ 以及标准高斯分布的 CDF，其定义见 #link(<proba_learn:eq:normal_cdf>)[式 (3.1)]， $ upright(s i g m o i d)_sigma \( u \) colon.eq Phi \( u \/ sigma \) . $ 于是我们可以定义软"大于" $ upright(g t) \( mu_1 \, mu_2 \) & = upright(s t e p) \( mu_1 - mu_2 \)\
 & approx upright(s i g m o i d)_sigma \( mu_1 - mu_2 \)\
 & eq.colon upright(g t)_sigma \( mu_1 \, mu_2 \) $ 以及软"小于" $ upright(l t) \( mu_1 \, mu_2 \) & = upright(s t e p) \( mu_2 - mu_1 \)\
 & approx upright(s i g m o i d)_sigma \( mu_2 - mu_1 \)\
 & eq.colon upright(l t)_sigma \( mu_1 \, mu_2 \)\
 & = 1 - upright(s i g m o i d)_sigma \( mu_1 - mu_2 \)\
 & = 1 - upright(g t)_sigma \( mu_1 \, mu_2 \) . $ 在极限情形下，当 $mu_1 - mu_2 arrow.r oo$ 时，我们有 $upright(s i g m o i d)_sigma \( mu_1 - mu_2 \) arrow.r 1$。 也就是说，在极限下，若 $mu_1$ 与 $mu_2$ 相距无穷远，则 $upright(s i g m o i d)_sigma$ 输出值 $1$。 除了 logistic 函数和标准高斯分布的 CDF 之外，还可以使用其他 sigmoid 函数， 如 #link(<inf_conv:sec:sigmoid>)[第 14.6 节] 所讨论的。 特别地，对于稀疏 sigmoid，存在一个有限值 $tau$，使得 $mu_1 - mu_2 gt.eq tau arrow.r.double upright(s i g m o i d)_sigma \( mu_1 - mu_2 \) = 1$。

=== 随机过程的视角
<随机过程的视角>
当用于替换阶跃函数的 sigmoid 是 logistic 函数或标准高斯分布的 CDF 时， 我们可以从更形式化的视角重新审视 $upright(g t)_sigma \( mu_1 \, mu_2 \)$ 与 $upright(l t)_sigma \( mu_1 \, mu_2 \)$ 的上述启发式定义。 事实上，对于实值 $mu_1 in bb(R)$ 和 $mu_2 in bb(R)$， 我们可以关联随机变量 $ U_1 tilde.op p_(mu_1 \, sigma_1) quad upright("且") quad U_2 tilde.op p_(mu_2 \, sigma_2) \, $ 从而构成一个#strong[随机过程]（我们假设 $sigma_1$ 与 $sigma_2$ 是固定的）。 或者，我们也可以写成 $ \( U_1 \, U_2 \) tilde.op p_(mu_1 \, sigma_1) times.o p_(mu_2 \, sigma_2) \, $ 其中对于两个分布 $p_1$ 和 $p_2$，我们用 $p_1 times.o p_2$ 表示它们的外积 $\( p_1 times.o p_2 \) \( u_1 \, u_2 \) colon.eq p_1 \( u_1 \) p_2 \( u_2 \)$。 于是我们可以定义 $ upright(g t)_sigma \( mu_1 \, mu_2 \) & = bb(E) [upright(g t) \( U_1 \, U_2 \)]\
 & = bb(E) [upright(s t e p) \( U_1 - U_2 \)]\
 & = bb(P) \( U_1 - U_2 gt.eq 0 \)\
 & = bb(P) \( U_2 - U_1 lt.eq 0 \)\
 & = F_(U_2 - U_1) \( 0 \) \, $ 其中 $F_X$ 是随机变量 $X$ 的#strong[累积分布函数]（CDF）， 而 $sigma$ 是 $sigma_1$ 和 $sigma_2$ 的函数。 类似地，我们得到 $ upright(l t)_sigma \( mu_1 \, mu_2 \) & = bb(E) [upright(l t) \( U_1 \, U_2 \)]\
 & = bb(E) [upright(s t e p) \( U_2 - U_1 \)]\
 & = bb(P) \( U_1 - U_2 lt.eq 0 \)\
 & = F_(U_1 - U_2) \( 0 \) . $ 可以看到，软不等式算子基于 $U_1$ 与 $U_2$ 之#strong[差]的 CDF。

对于位置-尺度族分布 （#link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节]）， 从扰动视角出发，我们也可以定义噪声变量 $Z_1 tilde.op p_(0 \, 1)$ 和 $Z_2 tilde.op p_(0 \, 1)$，使得 $U_1 = mu_1 + sigma_1 Z_1$ 且 $U_2 = mu_2 + sigma_2 Z_2$（#link(<grad_est:sec:location_scale_transform>)[第 12.4.1 小节]）。 于是我们有 $ upright(g t)_sigma \( mu_1 \, mu_2 \) & = bb(E) [upright(g t) \( mu_1 + sigma_1 Z_1 \, mu_2 + sigma_2 Z_2 \)]\
upright(l t)_sigma \( mu_1 \, mu_2 \) & = bb(E) [upright(l t) \( mu_1 + sigma_1 Z_1 \, mu_2 + sigma_2 Z_2 \)] . $

#heading(level: 4, numbering: none)[高斯情形]
<高斯情形>
当 $U_1 tilde.op upright(N o r m a l) \( mu_1 \, sigma_1^2 \)$ 且 $U_2 tilde.op upright(N o r m a l) \( mu_2 \, sigma_2^2 \)$ 时，我们有

#eqblock("(5.1)", $ U_1 - U_2 tilde.op upright(N o r m a l) \( mu_1 - mu_2 \, sigma_1^2 + sigma_2^2 \) . $) <cf:eq:diff_normal>

记 $Phi$ 为标准高斯分布的累积分布函数（CDF），我们便得到 $ upright(g t)_sigma \( mu_1 \, mu_2 \) & = F_(U_2 - U_1) \( 0 \)\
 & = Phi (frac(0 - \( mu_2 - mu_1 \), sigma))\
 & = Phi (frac(mu_1 - mu_2, sigma))\
upright(l t)_sigma \( mu_1 \, mu_2 \) & = F_(U_1 - U_2) \( 0 \)\
 & = Phi (frac(0 - \( mu_1 - mu_2 \), sigma))\
 & = Phi (frac(mu_2 - mu_1, sigma)) \, $ 其中 $sigma colon.eq sqrt(sigma_1^2 + sigma_2^2)$。 $Z_1$ 和 $Z_2$ 对应的分布是#strong[高斯噪声]。

#heading(level: 4, numbering: none)[logistic 情形]
<logistic-情形>
当 $U_1 tilde.op upright(G u m b e l) \( mu_1 \, sigma \)$ 且 $U_2 tilde.op upright(G u m b e l) \( mu_2 \, sigma \)$ 时，我们有

#eqblock("(5.2)", $ U_1 - U_2 tilde.op upright(L o g i s t i c) \( mu_1 - mu_2 \, sigma \) . $) <cf:eq:diff_logistic>

于是我们得到（另见~#link(<perturb:prop:gumbel_binary>)[命题 15.3]） $ upright(g t)_sigma \( mu_1 \, mu_2 \) & = upright(l o g i s t i c) (frac(mu_1 - mu_2, sigma))\
upright(l t)_sigma \( mu_1 \, mu_2 \) & = upright(l o g i s t i c) (frac(mu_2 - mu_1, sigma)) . $ $Z_1$ 和 $Z_2$ 对应的分布是#strong[Gumbel 噪声]。

#heading(level: 4, numbering: none)[恢复硬不等式算子]
<恢复硬不等式算子>
我们可以很容易地恢复"硬"不等式算子： $ upright(g t) \( mu_1 \, mu_2 \) = bb(E) [upright(g t) \( U_1 \, U_2 \)] \, $ 其中 $U_i tilde.op delta_(mu_i)$， 而 $delta_(mu_i)$ 是给 $mu_i$ 赋予概率 $1$ 的#strong[delta 分布]。

== 软等式算子
<软等式算子>
=== 启发式定义
<启发式定义-1>
等式算子 $upright(e q) \( mu_1 \, mu_2 \)$ 可以看作数与数之间一种极端的 #strong[相似性函数]，它只能输出 $0$ 或 $1$。 因此，定义软等式算子的一个自然想法是用更一般的相似性函数来替代等式算子。相似性函数 应当在 $mu_1 = mu_2$ 处取得最大值，并且随着 $mu_1$ 与 $mu_2$ 彼此远离而 递减。一类常见的相似性函数是#strong[核函数]。 简言之，核函数 $k \( mu_1 \, mu_2 \)$ 可以看作 $ k \( mu_1 \, mu_2 \) colon.eq chevron.l phi.alt \( mu_1 \) \, phi.alt \( mu_2 \) chevron.r $ 这一内积，即 $mu_1$ 和 $mu_2$ 在某个（可能无穷维的）空间 $cal(H)$ 中的嵌入 $phi.alt \( mu_1 \)$ 与 $phi.alt \( mu_2 \)$ 之间的内积； 准确地说，该空间是一个再生核希尔伯特空间；关于核函数的深入综述可参见 #cite(<scholkopf2002learning>, form: "prose")@shawe2004kernel。 为了得到一个取值介于 $0$ 和 $1$ 之间、逼近等式算子的相似性度量，我们可以进行归一化，得到 $ upright(e q) \( mu_1 \, mu_2 \) & approx frac(k \( mu_1 \, mu_2 \), sqrt(k \( mu_1 \, mu_1 \) k \( mu_2 \, mu_2 \)))\
 & = frac(chevron.l phi.alt \( mu_1 \) \, phi.alt \( mu_2 \) chevron.r, parallel phi.alt \( mu_1 \) parallel parallel phi.alt \( mu_2 \) parallel) \, $ 其中 $parallel phi.alt \( mu \) parallel colon.eq sqrt(chevron.l phi.alt \( mu \) \, phi.alt \( mu \) chevron.r) = sqrt(kappa \( mu \, mu \))$。 这就是 $phi.alt \( mu_1 \)$ 与 $phi.alt \( mu_2 \)$ 之间的#strong[余弦相似度]。

一类特别的核是形如 $ k \( mu_1 \, mu_2 \) colon.eq kappa \( mu_1 - mu_2 \) $ 的#strong[各向同性]核， 它只依赖于输入之间的差。 当核具有尺度参数 $sigma > 0$ 时， 我们使用记号 $kappa_sigma$。 于是我们可以将软等式算子定义为 $ upright(e q) \( mu_1 \, mu_2 \) approx upright(e q)_sigma \( mu_1 \, mu_2 \) colon.eq frac(kappa_sigma \( mu_1 - mu_2 \), kappa_sigma \( 0 \)) . $ 可以选择多种各向同性核，例如#strong[高斯核] $ kappa_sigma \( t \) colon.eq exp (- frac(t^2, 2 sigma^2)) $ 或#strong[logistic 核] $ kappa_sigma \( t \) colon.eq upright(s e c h)^2 (frac(t, 2 sigma)) \, $ 其中我们定义了双曲正割 $ upright(s e c h) \( u \) colon.eq 2 \/ \( exp \( u \) + exp \( - u \) \) . $ 正如其名称所暗示的，这些核自然地产生于概率视角，我们将在下文介绍。

由这些核得到的软等式算子如 #link(<cf:fig:soft_cmp>)[图 5.2] 所示。 直观上，我们把位于 $mu_1 = mu_2$ 处的一条竖线替换成了一个 隆起函数。 由 logistic 核得到的 软等式算子与 #cite(<petersen_2021>, form: "prose") 以不同方式 得到的表达式（见其式 9）一致。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/soft_cmp.pdf", width: 150.5pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.2* #h(0.4em) 软等式算子与软大于算子可以分别定义为归一化核（PDF）与 CDF 函数。]]
] <cf:fig:soft_cmp>

=== 随机过程视角
<随机过程视角>
我们再次采用随机过程视角， 将随机变量 $ U_1 tilde.op p_(mu_1 \, sigma) quad upright("和") quad U_2 tilde.op p_(mu_2 \, sigma) $ 与实值 $mu_1 in bb(R)$ 和 $mu_2 in bb(R)$ 相关联。 然而，为了处理等式算子， 我们不能简单地使用 $upright(e q) \( U_1 \, U_2 \)$ 的期望，因为 $ bb(E) \[ upright(e q) \( U_1 \, U_2 \) \] = bb(P) \( U_1 = U_2 \) = 0 \, $ 这是由于 $U_1$ 和 $U_2$ 是独立的连续变量。 虽然我们不能使用 $U_1 = U_2$（等价地 $U_1 - U_2 = 0$）的概率， 但我们可以考虑使用 $U_1 - U_2$ 在 $0$ 处取值的概率密度函数（PDF） $f_(U_1 - U_2)$。 为了保证最大值在 $0$ 处取得且取值为 $1$， 我们可以对 PDF 进行归一化，定义 $ upright(e q)_sigma \( mu_1 \, mu_2 \) = frac(f_(U_1 - U_2) \( 0 \), f_(U_0) \( 0 \)) \, $ 其中 $U_0 tilde.op p_(0 \, sigma)$（我们假设 $f_(U_0)$ 在 $0$ 处取得其 最大值）。 众所周知，两个随机变量之和的 PDF 是它们各自 PDF 的 #strong[卷积]。因此我们有 $ f_(U_1 - U_2) \( t \) & = \( f_(U_1) * f_(- U_2) \) \( t \)\
 & = integral_(- oo)^oo f_(U_1) \( tau \) f_(- U_2) \( t - tau \) d tau . $ 特别地，取 $t = 0$，若 $f_X$ 是位置-尺度族分布随机变量的 PDF，我们便得到 $ f_(U_1 - U_2) \( 0 \) & = \( f_(U_1) * f_(- U_2) \) \( 0 \)\
 & = integral_(- oo)^oo f_(U_1) \( tau \) f_(- U_2) \( - tau \) d tau\
 & = integral_(- oo)^oo f_(U_1) \( tau \) f_(U_2) \( tau \) d tau\
 & colon.eq chevron.l f_(U_1) \, f_(U_2) chevron.r\
 & colon.eq kappa \( mu_1 \, mu_2 \) . $ 我们确实恢复了一个内积，从而得到一个核。

#heading(level: 4, numbering: none)[绝对差的 CDF 与 PDF]
<绝对差的-cdf-与-pdf>
虽然 $bb(P) \( U_1 = U_2 \) = 0$，我们也可以考虑使用 $bb(P) \( \| U_1 - U_2 \| lt.eq epsilon \) = F_(\| U_1 - U_2 \|) \( epsilon \)$ 作为软相等的一种替代概念。 对任意随机变量 $X$，我们有 $ F_(\| X \|) \( x \) & = bb(P) \( \| X \| lt.eq x \)\
 & = bb(P) \( - x lt.eq X lt.eq x \)\
 & = bb(P) \( X lt.eq x \) - bb(P) \( X lt.eq - x \)\
 & = F_X \( x \) - F_X \( - x \) . $ 因此， $ bb(P) \( \| U_1 - U_2 \| lt.eq epsilon \) = F_(U_1 - U_2) \( epsilon \) - F_(U_1 - U_2) \( - epsilon \) . $ 我们还可以推导出 $\| X \|$ 的 PDF 为 $ f_(\| X \|) \( x \) & = F'_X \( x \) - F'_X \( - x \)\
 & = f_X \( x \) + f_X \( - x \) $ 特别地， $ f_(\| X \|) \( 0 \) = 2 f_X \( 0 \) . $ 因此 $ f_(\| U_1 - U_2 \|) \( 0 \) = 2 f_(U_1 - U_2) \( 0 \) \, $ 这进一步证明了在 $0$ 处求 $U_1 - U_2$ 的 PDF 值是合理的。 当 $X$ 服从正态分布时， $\| X \|$ 服从所谓的折叠正态分布。

#heading(level: 4, numbering: none)[高斯情形]
<高斯情形-1>
当 $U_1 tilde.op upright(N o r m a l) \( mu_1 \, sigma_1^2 \)$ 且 $U_2 tilde.op upright(N o r m a l) \( mu_2 \, sigma_2^2 \)$ 时，由 #link(<cf:eq:diff_normal>)[式 (5.1)] 可得 $ f_(U_1 - U_2) \( t \) = 1 / sqrt(2 pi) exp (- frac(\( t - \( mu_1 - mu_2 \) \)^2, 2 \( sigma_1^2 + sigma_2^2 \))) $ 于是 $ upright(e q)_sigma \( mu_1 \, mu_2 \) = exp (- frac(\( mu_1 - mu_2 \)^2, 2 \( sigma_1^2 + sigma_2^2 \))) in \[ 0 \, 1 \] . $ 我们确实恢复了 $kappa_sigma \( mu_1 - mu_2 \) \/ kappa_sigma \( 0 \)$，其中 $kappa_sigma$ 是 $sigma = sqrt(sigma_1^2 + sigma_2^2)$ 的高斯核。 对于绝对差的 CDF，我们得到 $ bb(P) \( \| U_1 - U_2 \| lt.eq epsilon \) = Phi (frac(epsilon - \( mu_1 - mu_2 \), sigma)) - Phi (frac(- epsilon - \( mu_1 - mu_2 \), sigma)) . $

#heading(level: 4, numbering: none)[Logistic 情形]
<logistic-情形-1>
当 $U_1 tilde.op upright(G u m b e l) \( mu_1 \, sigma \)$ 且 $U_2 tilde.op upright(G u m b e l) \( mu_2 \, sigma \)$ 时，回顾 $ upright(s e c h) \( u \) colon.eq 2 \/ \( exp \( u \) + exp \( - u \) \) \, $ 由 #link(<cf:eq:diff_logistic>)[式 (5.2)] 可得 $ f_(U_1 - U_2) \( t \) = frac(1, 4 sigma) upright(s e c h)^2 (frac(t - \( mu_1 - mu_2 \), 2 sigma)) $ 于是 $ upright(e q)_sigma \( mu_1 \, mu_2 \) = upright(s e c h)^2 (frac(mu_1 - mu_2, 2 sigma)) in \[ 0 \, 1 \] . $ 我们确实恢复了 $kappa_sigma \( mu_1 - mu_2 \) \/ kappa_sigma \( 0 \)$，其中 $kappa_sigma$ 是 $sigma = sigma_1 = sigma_2$ 的 logistic 核。

=== 高斯过程的视角
<高斯过程的视角>
前一种方法依赖于把 $mu_1$ 和 $mu_2$ 映射到两个#strong[独立的]随机变量 $U_1 tilde.op p_(mu_1 \, sigma_1)$ 与 $U_2 tilde.op p_(mu_2 \, sigma_2)$（我们假设 $sigma_1$ 和 $sigma_2$ 是固定的）。 相反，我们可以考虑把 $mu_1$ 和 $mu_2$ 映射到两个#strong[相依的]随机变量 $U_1$ 和 $U_2$， 其协方差取决于 $mu_1$ 与 $mu_2$ 之间的相似度。 我们可以通过使用#strong[高斯过程]~@hida1993gaussian 来做到这一点。

$bb(R)$ 上的高斯过程是由 $mu in bb(R)$ 索引的随机过程 ${ U_mu : mu in bb(R) }$，使得与 $\( mu_1 \, dots.h \, mu_K \) in bb(R)^K$ 相关联的任意 $K$ 个随机变量组成的子集 $\( U_(mu_1) \, dots.h \, U_(mu_K) \)$ 都是一个多元高斯随机变量。 该高斯 过程由均值函数 $mu mapsto bb(E) \[ U_mu \]$ 及其协方差函数 $\( mu_i \, mu_j \) mapsto "Cov" \( U_(mu_i) \, U_(mu_j) \)$ 刻画。 对于均值函数，我们可以简单地取 $bb(E) \[ U_mu \] = mu$。 对于协方差 函数，我们需要保证高斯过程中随机变量的任意组合的 方差是非负的。这一性质由核函数满足。 因此我们可以定义 $ "Cov" \( U_(mu_i) \, U_(mu_j) \) colon.eq k \( mu_i \, mu_j \) \, $ 其中 $k$ 为某个核。 有了这样一个从实数到随机变量的映射之后，我们还需要一种随机变量之间相似度的度量。一个自然的选择是它们的#strong[相关系数] $ upright(c o r r) \( U_(mu_i) \, U_(mu_j) \) colon.eq frac("Cov" \( U_(mu_i) \, U_(mu_j) \), sqrt("Var" \( U_(mu_i) \) "Var" \( U_(mu_j) \))) in \[ - 1 \, 1 \] . $ 于是我们得到 $ upright(c o r r) \( U_(mu_i) \, U_(mu_j) \) & = frac(k \( mu_i \, mu_j \), sqrt(k \( mu_i \, mu_i \) k \( mu_j \, mu_j \)))\
 & = frac(chevron.l phi.alt \( mu_i \) \, phi.alt \( mu_j \) chevron.r, parallel phi.alt \( mu_i \) parallel parallel phi.alt \( mu_j \) parallel) \, $ 这与我们之前见过的#strong[余弦相似度]度量一致。 在 $K = 2$ 且 $k_sigma \( mu_1 \, mu_2 \) = kappa \( mu_1 - mu_2 \)$ 的特殊情形下，我们便恢复了之前启发式定义的软相等算子 $ upright(e q)_sigma \( mu_1 \, mu_2 \) = upright(c o r r) \( U_(mu_1) \, U_(mu_2) \) = frac(kappa \( mu_1 - mu_2 \), kappa \( 0 \)) . $

== 逻辑算子
<逻辑算子>
逻辑算子可用于执行布尔代数运算。 形式上，我们可以把它们定义为从 ${ 0 \, 1 } times { 0 \, 1 }$ 到 ${ 0 \, 1 }$ 的函数。 例如， #strong[与]（逻辑合取，又称逻辑乘）、 #strong[或]（逻辑析取，又称逻辑加） 和#strong[非]（逻辑否定，又称逻辑补） 算子定义如下： $ upright(a n d) \( pi \, pi' \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") pi = pi' = 1, 0 & upright(" 否则 "))\
upright(o r) \( pi \, pi' \) & colon.eq cases(delim: "{", 1 & upright(" 若 ") 1 in { pi \, pi' }, 0 & upright(" 否则 "))\
upright(n o t) \( pi \) & colon.eq cases(delim: "{", 0 & upright(" 若 ") pi = 1, 1 & upright(" 若 ") pi = 0) . $ 这些算子的经典性质包括：

- 交换律： $ upright(a n d) \( pi \, pi' \) = upright(a n d) \( pi' \, pi \)\
  upright(o r) \( pi \, pi' \) = upright(o r) \( pi' \, pi \) $

- 结合律： $ upright(a n d) \( pi \, upright(a n d) \( pi' \, pi'' \) \) & = upright(a n d) \( upright(a n d) \( pi \, pi' \) \, pi'' \)\
  upright(o r) \( pi \, upright(o r) \( pi' \, pi'' \) \) & = upright(o r) \( upright(o r) \( pi \, pi' \) \, pi'' \) $

- #strong[与]对#strong[或]的分配律： $ upright(a n d) \( pi \, upright(o r) \( pi' \, pi'' \) \) = upright(o r) \( upright(a n d) \( pi \, pi' \) \, upright(a n d) \( pi \, pi'' \) \) $

- 单位元： $ upright(a n d) \( pi \, 1 \) & = pi\
  upright(o r) \( pi \, 0 \) & = pi $

- 德摩根定律： $ upright(n o t) \( upright(o r) \( pi \, pi' \) \) & = upright(a n d) \( upright(n o t) \( pi \) \, upright(n o t) \( pi' \) \)\
  upright(n o t) \( upright(a n d) \( pi \, pi' \) \) & = upright(o r) \( upright(n o t) \( pi \) \, upright(n o t) \( pi' \) \) . $

更一般地，对于二值向量 $bold(pi) = \( pi_1 \, dots.h \, pi_K \) in { 0 \, 1 }^K$，我们可以定义 $bold("all")$（全称量词，$forall$）与 $bold("any")$（存在量词，$exists$）算子，它们是从 ${ 0 \, 1 }^K$ 到 ${ 0 \, 1 }$ 的函数： $ upright(a l l) \( bold(pi) \) colon.eq cases(delim: "{", 1 & upright(" 若 ") pi_1 = dots.h = pi_K = 1, 0 & upright(" 否则 ")) $ 以及 $ upright(a n y) \( bold(pi) \) colon.eq cases(delim: "{", 1 & upright(" 若 ") 1 in { pi_1 \, dots.h \, pi_K }, 0 & upright(" 否则 ")) . $

== 逻辑算子的连续扩展
<逻辑算子的连续扩展>
=== 概率型连续扩展
<概率型连续扩展>
我们可以把 #strong[and]、#strong[or] 与 #strong[not] 算子等价地写为 $ upright(a n d) \( pi \, pi' \) & = pi dot.op pi'\
upright(o r) \( pi \, pi' \) & = pi + pi' - pi dot.op pi'\
upright(n o t) \( pi \) & = 1 - pi . $ 这些是前述定义的#strong[扩展]：我们可以把它们用作从 $\[ 0 \, 1 \] times \[ 0 \, 1 \] arrow.r \[ 0 \, 1 \]$ 的函数，如 #link(<cf:fig:and_or>)[图 5.3] 所示。这意味着我们可以使用 #link(<cf:sec:soft_cmp>)[第 5.2 节] 中定义的软比较算子来得到 $pi \, pi' in \[ 0 \, 1 \]$。类似地，我们可以定义 #strong[all] 与 #strong[any] 的连续扩展，它们是从 $\[ 0 \, 1 \]^K$ 到 $\[ 0 \, 1 \]$ 的函数： $ upright(a l l) \( bold(pi) \) & = product_(i = 1)^K pi_i\
upright(a n y) \( bold(pi) \) & = 1 - product_(i = 1)^K \( 1 - pi_i \) . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/and_or_ops_probabilistic.pdf", width: 80%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.3* #h(0.4em) 布尔 #strong[and] 与 #strong[or] 算子是从 ${ 0 \, 1 } times { 0 \, 1 }$ 到 ${ 0 \, 1 }$ 的函数（图中的角点），但它们的连续扩展 $upright(a n d) \( pi \, pi' \) colon.eq pi dot.op pi'$ 以及 $upright(o r) \( pi \, pi' \) colon.eq pi + pi' - pi dot.op pi'$ 定义了从 $\[ 0 \, 1 \] times \[ 0 \, 1 \]$ 到 $\[ 0 \, 1 \]$ 的函数。]]
] <cf:fig:and_or>

从概率的视角来看，若设 $Y$ 与 $Y'$ 为两个独立的随机变量，分别服从参数为 $pi$ 与 $pi'$ 的#strong[伯努利分布]，则 $ upright(a n d) \( pi \, pi' \) & = bb(P) \( Y = 1 inter Y' = 1 \) = bb(P) \( Y = 1 \) dot.op bb(P) \( Y' = 1 \)\
upright(o r) \( pi \, pi' \) & = bb(P) \( Y = 1 union Y' = 1 \)\
 & = bb(P) \( Y = 1 \) + bb(P) \( Y' = 1 \) - bb(P) \( Y = 1 inter Y' = 1 \)\
 & = bb(P) \( Y = 1 \) + bb(P) \( Y' = 1 \) - bb(P) \( Y = 1 \) bb(P) \( Y' = 1 \)\
upright(n o t) \( pi \) & = bb(P) \( Y eq.not 1 \) = 1 - bb(P) \( Y = 1 \) . $ 在概率论中，它们分别对应于两个独立变量的乘法法则、加法法则与补集法则。

类似地，若设 $Y = \( Y_1 \, dots.h \, Y_K \) in { 0 \, 1 }^K$ 为服从参数为 $bold(pi) = \( pi_1 \, dots.h \, pi_K \)$ 的#strong[多元伯努利分布]的随机变量，则 $ upright("all") \( bold(pi) \) & = bb(P) \( Y_1 = 1 inter dots.h inter Y_K = 1 \)\
 & = product_(i = 1)^K bb(P) \( Y_i = 1 \)\
upright("any") \( bold(pi) \) & = bb(P) \( Y_1 = 1 union dots.h union Y_K = 1 \)\
 & = 1 - bb(P) \( not \( Y_1 = 1 union dots.h union Y_K = 1 \) \)\
 & = 1 - bb(P) \( Y_1 eq.not 1 inter dots.h inter Y_K eq.not 1 \)\
 & = 1 - product_(i = 1)^K \( 1 - bb(P) \( Y_i = 1 \) \) . $ 这些分别是 $K$ 个独立变量的概率链式法则与概率加法法则。

=== 三角范数与三角余范数
<cf:sec:t_norms>
更一般地，在#strong[模糊逻辑]文献 @klir_1995@jayaram_2008 中，人们引入了三角范数与三角余范数的概念，分别用来为 #strong[and] 与 #strong[or] 算子提供连续松弛。

#thmbox("定义", "5.1")[
#strong[三角范数与三角余范数]#h(0.5em) 三角范数（又称 t-范数）是从 $\[ 0 \, 1 \] times \[ 0 \, 1 \]$ 到 $\[ 0 \, 1 \]$ 的函数，它满足交换律、结合律、关于 $1$ 的单位性，以及单调性，即对任意 $pi lt.eq tau$ 与 $pi' lt.eq tau'$ 有 $t \( pi \, pi' \) lt.eq t \( tau \, tau' \)$。三角余范数（又称 t-余范数）的定义类似，但其单位元是 $0$。
]
前面定义的 $bold("and")$ 与 #strong[or] 的概率型扩展就是三角范数与三角余范数的例子。更多例子见 #link(<cf:tab:t_norms>)[表 5.1]。得益于这些算子的结合律性质，我们可以把它们推广到向量 $bold(pi) in \[ 0 \, 1 \]^K$，从而定义 #strong[all] 与 #strong[any] 算子的连续扩展，如 #link(<cf:tab:aggreg>)[表 5.2] 所示。更多例子与分析可参见例如 #cite(<van_krieken_thesis>, form: "prose", supplement: [第 2 章与第 3 章])。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 0.6em, [#image("/images/control_flows/fig/and_or_ops_extremum.pdf", width: 100%)], [#image("/images/control_flows/fig/and_or_ops_lukasiewicz.pdf", width: 100%)])
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.4* #h(0.4em) 使用三角范数（t-范数）对布尔 #strong[and] 与 #strong[or] 算子的其他松弛方式。]]
] <cf:fig:and_or_t_norm>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 5.1* #h(0.4em) 三角范数与三角余范数的例子，它们分别是 #strong[and] 与 #strong[or] 算子的连续松弛。通过平滑 min 与 max 算子还可以得到更多实例。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([~], [t-范数（松弛的 and）], [t-余范数（松弛的 or）],),
    table.hline(),
    [概率型], [$pi dot.op pi'$], [$pi + pi' - pi dot.op pi'$],
    [极值型], [$min \( pi \, pi' \)$], [$max \( pi \, pi' \)$],
    [Łukasiewicz 型], [$max \( pi + pi' - 1 \, 0 \)$], [$min \( pi + pi' \, 1 \)$],
  )]]
] <cf:tab:t_norms>

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#text(size: 9.5pt)[*表 5.2* #h(0.4em) #strong[all] 与 #strong[any] 算子的连续扩展。]]
#v(0.4em)
#align(center)[#align(center)[#table(
    columns: 3,
    align: (left,center,center,),
    table.header([~], [All（$forall$）], [Any（$exists$）],),
    table.hline(),
    [概率型], [$product_(i = 1)^K pi_i$], [$1 - product_(i = 1)^K \( 1 - pi_i \)$],
    [极值型], [$min \( pi_1 \, dots.h \, pi_K \)$], [$max \( pi_1 \, dots.h \, pi_K \)$],
    [Łukasiewicz 型], [$max \( sum_(i = 1)^K pi_i - \( K - 1 \) \, 0 \)$], [$min \( sum_(i = 1)^K pi_i \, 1 \)$],
  )]]
] <cf:tab:aggreg>

== If-else 语句
<cf:sec:if_else>
if-else 语句根据条件执行不同的代码。形式上，我们可以定义函数 $upright(i f e l s e) : { 0 \, 1 } times cal(V) times cal(V) arrow.r cal(V)$：

#eqblock("(5.3)", $ upright(i f e l s e) \( pi \, bold(v)_1 \, bold(v)_0 \) & colon.eq cases(delim: "{", bold(v)_1 & upright(" 若 ") pi = 1, bold(v)_0 & upright(" 若 ") pi = 0)\
 & = pi dot.op bold(v)_1 + \( 1 - pi \) dot.op bold(v)_0 . $) <cf:eq:ifelse>

变量 $pi$ 称为#strong[谓词]。它是一个#strong[二值]（布尔）变量，因此当 $pi in.not { 0 \, 1 }$ 时函数 $upright(i f e l s e)$ 无定义。所以该函数关于 $pi in { 0 \, 1 }$ 是不连续且不可微的。另一方面，对应于假分支与真#strong[分支]的 $bold(v)_0 in cal(V)$ 与 $bold(v)_1 in cal(V)$ 可以是#strong[连续]变量。当 $pi = 1$ 时，该函数关于 $bold(v)_1$ 是线性的，关于 $bold(v)_0$ 是常数。反之，当 $pi = 0$ 时，该函数关于 $bold(v)_0$ 是线性的，关于 $bold(v)_1$ 是常数。下面我们讨论如何对 $upright(i f e l s e)$ 求微分。

=== 对分支变量求微分
<对分支变量求微分>
当 $pi in { 0 \, 1 }$ 固定时， $upright(i f e l s e) \( pi \, bold(v)_1 \, bold(v)_0 \)$ 是关于 $bold(v)_1 in cal(V)$ 和 $bold(v)_0 in cal(V)$ 的合法函数，因此可以用作计算图中的一个节点（#link(<auto_diff:sec:graphs>)[第 8.3 节]）。 由于它关于 $bold(v)_1$ 和 $bold(v)_0$ 是线性的，我们得到其关于 $bold(v)_1$ 和 $bold(v)_0$ 的雅可比矩阵为 $ partial_(bold(v)_0) upright(i f e l s e) \( pi \, bold(v)_1 \, bold(v)_0 \) & colon.eq cases(delim: "{", 0 & upright(" 若 ") pi = 1, I & upright(" 若 ") pi = 0)\
 & = \( 1 - pi \) dot.op I $ 以及 $ partial_(bold(v)_1) upright(i f e l s e) \( pi \, bold(v)_1 \, bold(v)_0 \) & colon.eq cases(delim: "{", I & upright(" 若 ") pi = 1, 0 & upright(" 若 ") pi = 0)\
 & = pi dot.op I \, $ 其中 $I$ 是适当大小的单位矩阵。 大多数情况下，if-else 语句会与其他函数复合。 设 $g_1 : cal(U)_1 arrow.r cal(V)$ 和 $g_0 : cal(U)_0 arrow.r cal(V)$ 为可微函数。 我们定义 $bold(v)_1 colon.eq g_1 \( bold(u)_1 \)$ 以及 $bold(v)_0 colon.eq g_0 \( bold(u)_0 \)$， 其中 $bold(u)_1 in cal(U)_1$， $bold(u)_0 in cal(U)_0$。 $upright(i f e l s e)$、$g_1$ 与 $g_0$ 的复合即为函数 $f : { 0 \, 1 } times cal(U)_1 times cal(U)_0 arrow.r cal(V)$，其定义为 $ f \( pi \, bold(u)_1 \, bold(u)_0 \) & colon.eq upright(i f e l s e) \( pi \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = pi dot.op g_1 \( bold(u)_1 \) + \( 1 - pi \) dot.op g_0 \( bold(u)_0 \) . $ 我们得到其雅可比矩阵为 $ partial_(bold(u)_1) f \( pi \, bold(u)_1 \, bold(u)_0 \) = pi dot.op partial g_1 \( bold(u)_1 \) $ 以及 $ partial_(bold(u)_0) f \( pi \, bold(u)_1 \, bold(u)_0 \) = \( 1 - pi \) dot.op partial g_0 \( bold(u)_0 \) . $ 因此，只要 $g_1$ 和 $g_0$ 是可微函数，我们就可以毫无问题地对分支变量 $bold(u)_1$ 和 $bold(u)_0$ 求微分。 更有问题的是谓词变量 $pi$，下面我们对此进行讨论。

=== 对谓词变量求微分
<对谓词变量求微分>
谓词变量 $pi$ 是二值的，因此无法直接对其求微分。 不过，$pi$ 可以是比较运算符的输出。 例如，假设我们想表达函数 $f_h : bb(R) times cal(U)_1 times cal(U)_0 arrow.r cal(V)$，其定义为 $ f_h \( p \, bold(u)_1 \, bold(u)_0 \) colon.eq cases(delim: "{", g_1 \( bold(u)_1 \) & upright(" 若 ") p gt.eq 0, g_0 \( bold(u)_0 \) & upright(" 否则 ")) . $ 利用我们的记号，这可以改写为 $ f_h \( p \, bold(u)_1 \, bold(u)_0 \) & colon.eq upright(i f e l s e) \( upright(g t) \( p \, 0 \) \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = upright(i f e l s e) \( upright(s t e p) \( p \) \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = upright(s t e p) \( p \) g_1 \( bold(u)_1 \) + \( 1 - upright(s t e p) \( p \) \) g_0 \( bold(u)_0 \) . $ Heaviside 阶跃函数在 $p = 0$ 处有一个#strong[不连续点]， 但对所有 $p eq.not 0$，它是连续且可微的，导数为 $upright(s t e p)' \( p \) = 0$。 因此，$f_h$ 关于 $p eq.not 0$ 具有#strong[零导数]， $ partial_p f_h \( p \, bold(u)_1 \, bold(u)_0 \) & = partial_1 f_h \( p \, bold(u)_1 \, bold(u)_0 \)\
 & = upright(s t e p)' \( p \) \( g_1 \( bold(u)_1 \) - g_0 \( bold(u)_0 \) \)\
 & = upright(bold(0)) . $ 换言之，虽然 $f_h$ 关于 $p eq.not 0$ 具有#strong[良定义的]导数， 但这些导数是#strong[无信息的]。 作为另一个例子，现在考虑函数 $ g_h \( bold(u)_1 \, bold(u)_0 \) colon.eq f_h \( t \( bold(u)_1 \) \, bold(u)_1 \, bold(u)_0 \) \, $ 其中 $t$ 是某个可微函数。 此时，$bold(u)_1$ 同时影响谓词和真分支。 于是，利用 #link(<diff:prop:multiple_inputs>)[命题 2.8]，我们得到 $ partial_(bold(u)_1) g_h \( bold(u)_1 \, bold(u)_0 \) & = partial t \( bold(u)_1 \) partial_1 f_h \( t \( bold(u)_1 \) \, bold(u)_1 \, bold(u)_0 \) + partial_2 f_h \( t \( bold(u)_1 \) \, bold(u)_1 \, bold(u)_0 \)\
 & = partial_2 f_h \( t \( bold(u)_1 \) \, bold(u)_1 \, bold(u)_0 \) . $ 换言之，谓词 $t \( bold(u)_1 \)$ 的导数并不影响 $g_h$ 的导数。

=== 连续松弛
<连续松弛>
幸运的是，我们回顾一下 $ upright(i f e l s e) \( pi \, bold(v)_1 \, bold(v)_0 \) = pi dot.op bold(v)_1 + \( 1 - pi \) dot.op bold(v)_0 . $ 即使 $pi in \[ 0 \, 1 \]$ 而非 $pi in { 0 \, 1 }$，这个函数也是完全良定义的。 也就是说，这个定义是 #link(<cf:eq:ifelse>)[式 (5.3)] 从离散集合 ${ 0 \, 1 }$ 到 连续单位线段 $\[ 0 \, 1 \]$ 的一个#strong[延拓]。 我们已经看到 $ upright(g t) \( a \, b \) approx upright(g t)_sigma \( a \, b \) colon.eq upright(s i g m o i d)_sigma \( a - b \) in \[ 0 \, 1 \] \, $ 其中我们用 $upright(s i g m o i d)_sigma$ 表示一个把 $bb(R)$ 映射到 $\[ 0 \, 1 \]$ 的可微 S 形函数。 例如，我们可以使用 logistic 函数或标准高斯分布的累积分布函数。 如果我们现在定义

#eqblock("(5.4)", $ f_s \( p \, bold(u)_1 \, bold(u)_0 \) & colon.eq upright(i f e l s e) \( upright(g t)_sigma \( p \, 0 \) \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = upright(i f e l s e) \( upright(s i g m o i d)_sigma \( p \) \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = upright(s i g m o i d)_sigma \( p \) g_1 \( bold(u)_1 \) + \( 1 - upright(s i g m o i d)_sigma \( p \) \) g_0 \( bold(u)_0 \) \, $) <cf:eq:soft_ifelse>

则雅可比矩阵变为 $ partial_p f_s \( p \, bold(u)_1 \, bold(u)_0 \) = upright(s i g m o i d)'_sigma \( p \) \( g_1 \( bold(u)_1 \) - g_0 \( bold(u)_0 \) \) . $ 若 $upright(s i g m o i d)_sigma = upright(l o g i s t i c) \( dot.op \/ sigma \)$ 或 $upright(s i g m o i d)_sigma = Phi \( dot.op \/ sigma \)$， 则该雅可比矩阵#strong[处处非零]，使得梯度能够在计算图中反向传播。 这是 #link(<part:smoothing>)[第四部分] 中所研究的平滑的一个例子。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/if_else.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.5* #h(0.4em) 使用硬比较运算符或软比较运算符的 if-else 语句程序的计算图。 若使用硬比较运算符（阶跃函数，左图），谓词 $pi$ 是离散变量 （用虚线表示）。根据谓词 $pi$ 的取值（$0$ 或 $1$），只有一个分支 （红色或蓝色）对输出有贡献。沿连续变量路径（实线）的导数可以计算。 然而，诸如谓词之类的离散变量会阻止有意义的导数的传播。 若使用软比较运算符（sigmoid，右图），谓词是连续变量， 从而可以对输入 $p$ 求导。此时两个分支（对应于 $g_0$ 和 $g_1$） 都对输出有贡献，因此都需要被求值。]]
] <cf:fig:if_else_flows>

#heading(level: 4, numbering: none)[概率视角]
<概率视角>
从概率的视角来看， 我们可以把 #link(<cf:eq:soft_ifelse>)[式 (5.4)] 视为 $g_i \( bold(u)_i \)$ 的期望，其中 $i in { 0 \, 1 }$ 是一个二值随机变量，服从参数为 $pi = upright(s i g m o i d)_sigma \( p \)$ 的#strong[伯努利分布]： $ f_s \( p \, bold(u)_1 \, bold(u)_0 \) = bb(E)_(i tilde.op upright(B e r n o u l l i) \( upright(s i g m o i d)_sigma \( p \) \)) [g_i \( bold(u)_i \)] . $ 对两个可能的分支取期望，使得该函数关于 $p$ 可微，因为 $upright(s i g m o i d)_sigma \( p \)$ 是可微的。 当然，这需要同时对两个分支求值，而不是只对一个分支求值。 概率视角还表明，如有需要，我们也可以计算方差： $  & bb(V)_(i tilde.op upright(B e r n o u l l i) \( upright(s i g m o i d)_sigma \( p \) \)) [g_i \( bold(u)_i \)]\
== & bb(E)_(i tilde.op upright(B e r n o u l l i) \( upright(s i g m o i d)_sigma \( p \) \)) [\( f_s \( p \, bold(u)_1 \, bold(u)_0 \) - g_i \( bold(u)_i \) \)^2] . $ 概率视角还提示我们，可以在不同的尺度上定义平滑，如 #link(<cf:fig:global_vs_local_smoothing>)[图 5.6] 所示。

另一种视角 @petersen_2021 基于#strong[logistic 分布]。 事实上，若 $P$ 是服从均值为 $p$、尺度为 $1$ 的 logistic 分布的随机变量， 我们在 #link(<proba_learn:rem:logistic>)[注 3.1] 中看到其累积分布函数（CDF）为 $bb(P) \( P lt.eq 0 \) = upright(l o g i s t i c) \( - p \) = 1 - upright(l o g i s t i c) \( p \)$， 因此 $ f_s \( p \, bold(u)_1 \, bold(u)_0 \) & = upright(i f e l s e) \( upright(l o g i s t i c) \( p \) \, g_1 \( bold(u)_1 \) \, g_0 \( bold(u)_0 \) \)\
 & = upright(l o g i s t i c) \( p \) g_1 \( bold(u)_1 \) + \( 1 - upright(l o g i s t i c) \( p \) \) g_0 \( bold(u)_0 \)\
 & = bb(P) \( P > 0 \) dot.op g_1 \( bold(u)_1 \) + bb(P) \( P lt.eq 0 \) dot.op g_0 \( bold(u)_0 \) . $

#thmbox("注", "5.1")[
#strong[全局平滑与局部平滑]#h(0.5em) 考虑函数 $ f \( x \, y \, z \) colon.eq cases(delim: "{", y & upright("若") med a lt.eq x lt.eq b, z & upright("否则")) . $ 该函数对 $y$ 和 $z$ 的导数是良定义的。 而对 $x$ 的导数则不是良定义的，因为它涉及比较运算符和 逻辑运算符 $upright(a n d)$。使用我们的记号，可以将该函数改写为 $ f \( x \, y \, z \) & = upright(i f e l s e) \( upright(a n d) \( upright(g t) \( x \, a \) \, upright(l t) \( x \, b \) \) \, y \, z \) . $ 局部平滑方法是指在程序中局部地将 $upright(g t)$ 和 $upright(l t)$ 替换为 $upright(g t)_sigma$ 和 $upright(l t)_sigma$： $ f_sigma^(upright(l o c)) \( x \, y \, z \) & colon.eq upright(i f e l s e) \( upright(a n d) \( upright(g t)_sigma \( x \, a \) \, upright(l t)_sigma \( x \, b \) \) \, y \, z \)\
 & = pi_a pi_b y + \( 1 - pi_a pi_b \) z $ 其中 $ pi_a & colon.eq upright(s i g m o i d)_sigma \( x - a \)\
pi_b & colon.eq upright(s i g m o i d)_sigma \( b - x \) \, $ $upright(s i g m o i d)_sigma$ 为任一 sigmoid 函数。 全局平滑方法则使用整个程序的期望 $ f_sigma^(upright(g l o b)) \( x \, y \, z \) & colon.eq bb(E)_Z \[ upright(i f e l s e) \( upright(a n d) \( upright(g t) \( x + sigma Z \, a \) \, upright(l t) \( x + sigma Z \, b \) \) \, y \, z \) \]\
 & = upright(i f e l s e) \( pi \, y \, z \) $ 其中 $ pi & colon.eq bb(E)_Z \[ upright(a n d) \( upright(g t) \( x + sigma Z \, a \) \, upright(l t) \( x + sigma Z \, b \) \) \]\
 & = bb(P) \( a lt.eq x + sigma Z lt.eq b \)\
 & = upright(s i g m o i d)_sigma \( b - x \) - upright(s i g m o i d)_sigma \( a - x \)\
 & = pi_b - pi_a \, $ 其中 $upright(s i g m o i d)_sigma$ 是 $sigma Z$ 的累积分布函数。 于是我们得到 $ f_sigma^(upright(g l o b)) \( x \, y \, z \) = \( pi_b - pi_a \) y + \( 1 - \( pi_b - pi_a \) \) z . $ 两者的差异源于如下事实：局部方法独立地平滑 $a lt.eq x$ 和 $x lt.eq b$ （将 $"𝟏"_(X gt.eq a)$ 和 $"𝟏"_(X lt.eq b)$ 视为独立的随机变量）， 而全局方法则同时平滑 $a lt.eq x lt.eq b$。 在实践中，当 $sigma arrow.r 0$ 时两种方法都能很好地逼近原函数，并且当 $sigma$ 足够小时两者重合，如 #link(<cf:fig:global_vs_local_smoothing>)[图 5.6] 所示。
] <cf:rem:global_vs_local>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/global_vs_local_smoothing.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.6* #h(0.4em) 门函数 $f \( x \) colon.eq 1$（当 $x in \[ - 1 \, 1 \]$ 时），否则 $f \( x \) colon.eq 0$ 上的全局平滑与局部平滑方法。 用我们的记号可以写成 $f \( x \) = upright(i f e l s e) \( upright(a n d) \( upright(g t) \( x \, - 1 \) \, upright(l t) \( x \, 1 \) \) \, 1 \, 0 \)$。 局部方法分别平滑 $upright(g t)$ 和 $upright(l t)$。 全局方法使用整个程序的期望， 见~#link(<cf:rem:global_vs_local>)[注 5.1]。 我们观察到，尽管两种方法在 $sigma$ 较大时有所不同，但当 $sigma$ 较小时它们很快重合。]]
] <cf:fig:global_vs_local_smoothing>

== Else-if 语句
<cf:sec:else_if>
在上一节中，我们关注的是 if-else 语句： 即只有两个分支的条件语句。现在我们将研究推广到包含 else-if 语句、具有 $K$ 个分支的条件语句。

=== $K$ 个分支的编码
<k-个分支的编码>
对于只有 $2$ 个分支的条件语句， 我们用二元变量 $pi in { 0 \, 1 }$ 来编码条件语句需要走的分支。 对于有 $K$ 个分支的条件语句， 我们需要一种方式来编码条件语句需要走 $K$ 个分支中的哪一个。 为此，我们可以使用向量 $bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }$， 其中 $bold(e)_i$ 表示标准基向量（a.k.a.~独热向量） $ bold(e)_i colon.eq \( 0 \, dots.h \, underbrace(1, i) \, dots.h \, 0 \) \, $ 即在第 $i$ 个坐标处为 $1$、其余 $K - 1$ 个坐标为 $0$ 的向量。 向量 $bold(e)_i$ 是#strong[分类变量] $i in \[ K \]$ 的编码。

#heading(level: 4, numbering: none)[组合布尔值]
<组合布尔值>
为了构造这样的向量 $bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }$， 我们可以组合前面定义的 比较运算符和逻辑运算符来定义 $bold(pi) = \( pi_1 \, dots.h \, pi_K \)$。 然而，我们需要确保只有一个 $pi_i$ 非零。 我们在 #link(<cf:exm:st>)[例 5.1] 中给出一个例子。

#heading(level: 4, numbering: none)[Argmax 与 argmin 运算符]
<argmax-与-argmin-运算符>
构造 $bold(pi)$ 的另一种方式是使用 #strong[argmax] 和 #strong[argmin] 运算符 $ upright(a r g m a x) \( bold(p) \) & colon.eq "arg max"_(bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }) chevron.l bold(pi) \, bold(p) chevron.r\
upright(a r g m i n) \( bold(p) \) & colon.eq "arg min"_(bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }) chevron.l bold(pi) \, bold(p) chevron.r = upright(a r g m a x) \( - bold(p) \) . $ 它们可以看作大于和小于运算符的自然推广。 在出现并列时，我们任意打破平局。

=== 条件语句
<条件语句>
现在我们可以将条件语句表示为函数 \
$upright(c o n d) : { bold(e)_1 \, dots.h \, bold(e)_K } times cal(V)^K arrow.r cal(V)$，其定义为

#eqblock("(5.5)", $ upright(c o n d) \( bold(pi) \, bold(v)_1 \, dots.h \, bold(v)_K \) & colon.eq cases(delim: "{", bold(v)_1 & upright(" 若 ") bold(pi) = bold(e)_1, dots.v & , bold(v)_K & upright(" 若 ") bold(pi) = bold(e)_K)\
 & = sum_(i = 1)^K pi_i bold(v)_i . $) <cf:eq:cond>

与 $upright(i f e l s e)$ 函数类似， $upright(c o n d)$ 函数对 $bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }$ 是不连续且不可微的。 然而，给定 $bold(pi) = bold(e)_i$ 固定为某个 $i$， 该函数对 $bold(v)_i$ 是线性的，对 $bold(v)_j$（$j eq.not i$）是常数。 我们用一个简单的例子来说明如何用这一形式化框架来表达。

#thmbox("例", "5.1")[
#strong[软阈值算子]#h(0.5em) 软阈值算子（另见 #link(<optim:sec:prox_grad>)[第 17.4 节]） 是促进稀疏性的常用算子。其定义为 $ upright(S o f t T h r e s h o l d) \( u \, lambda \) colon.eq cases(delim: "{", 0 & upright(" 若 ") \| u \| lt.eq lambda, u - lambda & upright(" 若 ") u gt.eq lambda, u + lambda & upright(" 若 ") u lt.eq - lambda) . $ 为了在我们的形式化框架中表达它， 我们可以用比较运算符定义 $bold(pi) in { bold(e)_1 \, bold(e)_2 \, bold(e)_3 }$ 为 $ bold(pi) & colon.eq \( upright(l t) \( \| u \| \, lambda \) \, upright(g t) \( u \, lambda \) \, upright(l t) \( u \, - lambda \) \)\
 & = \( upright(s t e p) \( lambda - \| u \| \) \, upright(s t e p) \( u - lambda \) \, upright(s t e p) \( - u - lambda \) \) . $ 等价地，我们也可以用 argmax 运算符定义 $bold(pi)$ 为 $ bold(pi) colon.eq upright(a r g m a x) \( \( lambda - \| u \| \, u - lambda \, - u - lambda \) \) . $ 在出现并列时（即 $\| u \| = lambda$ 时）， 我们在 $bold(pi)$ 中只保留一个非零坐标。 于是我们可以将该算子改写为 $ upright(S o f t T h r e s h o l d) \( u \, lambda \) = upright(c o n d) \( bold(pi) \, 0 \, u - lambda \, u + lambda \) . $ 正如我们将看到的，将 $upright(a r g m a x)$ 替换为 $upright(s o f t a r g m a x)$ 会在三个可能的分支上诱导一个分类分布。其均值可以看作该算子的平滑版本，我们还可以计算标准差，如 #link(<cf:fig:st>)[图 5.7] 所示。
] <cf:exm:st>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/st.pdf", width: 172.0pt)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.7* #h(0.4em) 一个具有三个分支的条件结构： 软阈值算子 （见 #link(<cf:exm:st>)[例 5.1]）。 它是一个分段线性函数（黑色虚线）。 利用 softargmax，我们可以在这三个分支上诱导出一个分类概率分布。 期望值（蓝色实线）可以看作该算子的平滑版本。 诱导出的分布还使我们能够计算标准差。]]
] <cf:fig:st>

=== 对分支变量求微分
<对分支变量求微分-1>
当 $bold(pi)$ 固定时， $upright(c o n d) \( bold(pi) \, bold(v)_1 \, dots.h \, bold(v)_K \)$ 是关于 $bold(v)_i$ 的合法函数，因此可以再次 用作计算图中的一个节点。 由于它关于 $bold(v)_i$ 是线性的，我们得到 关于 $bold(v)_i$ 的雅可比矩阵为 $ partial_(bold(v)_i) upright(c o n d) \( bold(pi) \, bold(v)_1 \, dots.h \, bold(v)_K \) & colon.eq cases(delim: "{", I & upright("若 ") bold(pi) = bold(e)_i, upright(bold(0)) & upright("若 ") bold(pi) eq.not bold(e)_i) . $ 设 $g_i : cal(U)_i arrow.r cal(V)$ 为一个可微函数， $bold(u)_i in cal(U)_i$。 如果我们定义复合 $ f \( bold(pi) \, bold(u)_1 \, dots.h \, bold(u)_K \) colon.eq upright(c o n d) \( bold(pi) \, g_1 \( bold(u)_1 \) \, dots.h \, g_K \( bold(u)_K \) \) \, $ 那么我们得到关于 $bold(u)_i$ 的雅可比矩阵为 $ partial_(bold(u)_i) f \( bold(pi) \, bold(u)_1 \, dots.h \, bold(u)_K \) & colon.eq cases(delim: "{", partial g_i \( bold(u)_i \) & upright("若 ") bold(pi) = bold(e)_i, upright(bold(0)) & upright("若 ") bold(pi) eq.not bold(e)_i) . $ 因此，只要 $g_i$ 函数是可微的， 当 $bold(pi)$ 固定时，我们就可以对分支变量 $bold(u)_i$ 求微分。

=== 对谓词变量求微分
<对谓词变量求微分-1>
如前所述， $bold(pi)$ 可以通过组合比较算子和逻辑算子得到，也可以 通过 argmax 和 argmin 算子得到。 我们在这里说明为什么这些算子是有问题的。 例如， 假设我们想表达函数 $ f_a \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) colon.eq cases(delim: "{", bold(v)_1 & upright("若 ") bold(p) = bold(e)_1, dots.v & , bold(v)_K & upright("若 ") bold(p) = bold(e)_K) . $ 按照我们的记号，这可以表示为 $ f_a \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) colon.eq upright(c o n d) \( upright(a r g m a x) \( bold(p) \) \, g_1 \( bold(u)_1 \) \, dots.h \, g_K \( bold(u)_K \) \) \, $ 与 ifelse 的情形一样，关于 $bold(p)$ 的雅可比矩阵几乎处处为零， $ partial_(bold(p)) f_a \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) = upright(bold(0)) . $

=== 连续松弛
<连续松弛-1>
与 Heaviside 阶跃函数类似，argmax 和 argmin 函数是 分段常数的，在出现并列时存在不连续点。它们的雅可比矩阵 几乎处处为零，在出现并列时无定义。因此，虽然它们的 雅可比矩阵几乎处处有定义，却不携带任何信息，并阻碍梯度的反向传播。 我们可以用 #strong[softargmax] 替换 argmax： $ upright(s o f t a r g m a x) \( bold(p) \) colon.eq frac(exp \( bold(p) \), sum_(i = 1)^K exp \( p_i \)) in triangle.stroked.t^K $ 类似地， $ upright(s o f t a r g m i n) \( bold(p) \) colon.eq upright(s o f t a r g m a x) \( - bold(p) \) in triangle.stroked.t^K . $ argmax 的其他松弛方式也是可能的， 参见 #link(<inf_conv:sec:relaxed_argmax>)[第 14.7 节] 中的讨论。 另见 #link(<perturb:sec:argmax>)[第 15.5.3 小节] 中的扰动视角。

幸运的是，定义 $ upright(c o n d) \( bold(pi) \, bold(v)_1 \, dots.h \, bold(v)_K \) = sum_(i = 1)^K pi_i bold(v)_i $ 在我们使用 $bold(pi) in triangle.stroked.t^K$ 而非 $bold(pi) in { bold(e)_1 \, dots.h \, bold(e)_K }$ 时是完全合法的， 因此可以看作 #link(<cf:eq:cond>)[式 (5.5)] 的一个#strong[扩展]。 如果我们现在定义

#eqblock("(5.6)", $ f_s \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) & colon.eq upright(c o n d) \( upright(s o f t a r g m a x) \( bold(p) \) \, g_1 \( bold(u)_1 \) \, dots.h \, g_K \( bold(u)_K \) \)\
 & = sum_(i = 1)^K \[ upright(s o f t a r g m a x) \( bold(p) \) \]_i dot.op g_i \( bold(u)_i \) \, $) <cf:eq:soft_cond>

则雅可比矩阵变为 $ partial_(bold(p)) f_s \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) = partial upright(s o f t a r g m a x) \( bold(p) \) \( g_1 \( bold(u)_1 \) \, dots.h \, g_K \( bold(u)_K \) \) \, $ 它#strong[处处非零]，使得梯度能够 在计算图中反向传播。

#heading(level: 4, numbering: none)[概率视角]
<概率视角-1>
从概率的视角来看， 我们可以把 #link(<cf:eq:soft_cond>)[式 (5.6)] 看作 $g_i \( bold(u)_i \)$ 的期望，其中 $i in \[ K \]$ 是一个分类随机变量， 服从参数为 $bold(pi) = upright(s o f t a r g m a x) \( bold(p) \)$ 的#strong[分类分布]： $ f_s \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) = bb(E)_(i tilde.op upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(p) \) \)) [g_i \( bold(u)_i \)] . $ 对 $K$ 个可能的分支取期望使得该函数 关于 $bold(p)$ 可微，代价是 需要计算所有分支，而不是单个分支。 与 if-else 的情形类似，如有需要我们可以如下计算方差： $  & bb(V)_(i tilde.op upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(p) \) \)) [g_i \( bold(u)_i \)]\
== & bb(E)_(i tilde.op upright(C a t e g o r i c a l) \( upright(s o f t a r g m a x) \( bold(p) \) \)) [\( f_s \( bold(p) \, bold(u)_1 \, dots.h \, bold(u)_K \) - g_i \( bold(u)_i \) \)^2] . $ 这在 #link(<cf:fig:st>)[图 5.7] 中进行了说明。

== for 循环
<cf:sec:for_loops>
for 循环是一种控制流，用于按顺序调用固定数目 $K$ 个 函数，并复用上一次迭代的输出。 在最一般的情形下，for 循环可以写成如下形式。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 5.1* #h(0.8em) $bold(r) = upright(f o r l o o p) \( bold(s)_0 \)$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [2], [#pad(left: 1.25em)[$bold(s)_k colon.eq f_k \( bold(s)_(k - 1) \)$]],
    [3], [#pad(left: 0.0em)[$bold(r) colon.eq bold(s)_K$]],
)
] 

如 #link(<cf:fig:for_loop>)[图 5.8] 所示， 这定义了一条计算链。假设函数 $f_k$ 都是 可微的，这就定义了一个合法的计算图，因此我们可以使用 自动微分来对 $upright(f o r l o o p)$ 关于其输入 $bold(s)_0$ 求微分。前馈网络（见 #link(<neural_nets:sec:ff>)[第 4.2 节] 的回顾）可以看作 #strong[参数化的 for 循环]，即 $ f_k \( bold(s)_(k - 1) \) colon.eq g_k \( bold(s)_(k - 1) \, bold(w)_k \) \, $ 其中 $g_k$ 是某个可微函数。

#thmbox("例", "5.2")[
#strong[展开的梯度下降]#h(0.5em) 假设我们想关于 $bold(w)$ 最小化函数 $ L \( bold(w) \, lambda \) colon.eq 1 / N sum_(i = 1)^N ell \( h \( bold(x)_i \, bold(w) \) \, bold(y)_i \) + lambda / 2 parallel bold(w) parallel_2^2 . $ 给定初始化 $bold(w)_0$， 梯度下降（#link(<optim:sec:gd>)[第 17.1 节]）执行如下形式的迭代： $ bold(w)_k = f \( bold(w)_(k - 1) \, gamma_k \, lambda \) colon.eq bold(w)_(k - 1) - gamma_k nabla_1 L \( bold(w)_(k - 1) \, lambda \) . $ 因此，梯度下降可以表示为一个 for 循环，其中 $ f_k \( bold(w)_(k - 1) \) colon.eq f \( bold(w)_(k - 1) \, gamma_k \, lambda \) . $ 这意味着，只要 $f$ 可微（即 $L$ 二阶可微）， 我们就可以对梯度下降的迭代过程求微分。 例如，这对于对超参数 $gamma_k$ 或 $lambda$ 进行基于梯度的优化 是有用的。 这是双层优化的一个特例；另见 #link(<chap:imp_diff>)[第 11 章]。
]
#thmbox("例", "5.3")[
#strong[冒泡排序]#h(0.5em) 冒泡排序是一种简单的排序算法，其工作方式是在必要时反复交换元素。从数学上讲，交换两个元素 $i$ 和 $j$ 可以写成一个从 $bb(R)^N times \[ N \] times \[ N \]$ 到 $bb(R)^N$ 的函数，其定义为 $ upright(s w a p) \( bold(v) \, i \, j \) colon.eq bold(v) + \( v_j - v_i \) bold(e)_i + \( v_i - v_j \) bold(e)_j . $ 于是我们可以把冒泡排序写成 $  & bold("for") med i colon.eq 1 \, dots.h \, N med bold("do")\
 & quad bold("for") med j colon.eq 1 \, dots.h \, N - i - 1 med bold("do")\
 & quad quad bold(v)' colon.eq upright(s w a p) \( bold(v) \, j \, j + 1 \)\
 & quad quad pi colon.eq upright(s t e p) \( v_j - v_(j + 1) \)\
 & quad quad bold(v) arrow.l upright(i f e l s e) \( pi \, bold(v)' \, bold(v) \) $ 将 Heaviside 阶跃函数替换为 logistic 函数，即可得到该算法的平滑版本。
]
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#grid(columns: 2, align: center, column-gutter: 1.2em, [#align(center)[#image("/images/control_flows/fig/for_loop.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 5.8* #h(0.4em) #strong[for 循环]构成一条计算链。 前馈网络可以看作一个参数化的 for 循环， 其中每个函数 $f_k$ 依赖于某些参数 $bold(w)_k$。]] <cf:fig:for_loop>], [#align(center)[#image("/images/control_flows/fig/scan_loop.pdf", width: 100%)]
#v(0.3em)
#align(center)[#text(size: 9.5pt)[*图 5.9* #h(0.4em) #strong[扫描函数]的计算图。 序列到序列的循环神经网络（RNN）可以看作一个参数化的扫描函数。]] <cf:fig:scan>])
]

== 扫描函数
<扫描函数>
扫描（scan）是一个高阶函数 （即以函数为自变量的函数）， 源自函数式编程。 它适合在单个元素 $bold(u)_k$ 上执行操作 $f$， 同时把该操作的结果 $bold(s)_k$ 传递到下一次迭代。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 5.2* #h(0.8em) $bold(r) = upright(s c a n) \( bold(s)_0 \, bold(u)_1 \, dots.h \, bold(u)_K \)$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [2], [#pad(left: 1.25em)[$bold(s)_k \, bold(v)_k colon.eq f \( bold(s)_(k - 1) \, bold(u)_k \)$]],
    [3], [#pad(left: 0.0em)[$bold(r) colon.eq \( bold(s)_K \, bold(v)_1 \, dots.h \, bold(v)_K \)$]],
)
] 

如#link(<cf:fig:scan>)[图 5.9]所示， 这同样定义了一个合法的计算图， 并且只要函数 $f$ 可微， 就可以用自动微分对其求微分。 #link(<seq_net:sec:rnn>)[第 4.7 节]中回顾的 序列到序列循环神经网络（RNN） 可以看作一个#strong[参数化扫描]。 这种抽象的一个优点是， 并行扫描算法在计算机科学中已被广泛研究 @blelloch_1989@sengupta_2010。

#thmbox("例", "5.4")[
#strong[前缀和]#h(0.5em) 扫描可以看作#strong[前缀和] （又称#strong[累积和]）从加法推广到任意二元运算的结果。 事实上，前缀和就是执行 $ bold(v)_1 & colon.eq bold(u)_1\
bold(v)_2 & colon.eq bold(u)_1 + bold(u)_2\
bold(v)_3 & colon.eq bold(u)_1 + bold(u)_2 + bold(u)_3\
 & dots.v $ 通过定义 $ bold(v)_k & colon.eq bold(s)_(k - 1) + bold(u)_k\
f \( bold(s)_(k - 1) \, bold(u)_k \) & colon.eq \( bold(v)_k \, bold(v)_k \) $ 并从 $bold(s)_0 = upright(bold(0))$ 开始 （此时 $bold(s)_K$ 与 $bold(v)_K$ 是冗余的）， 即可将其表示为一个扫描。
]
== while 循环
<cf:sec:while_loops>
=== 作为循环图的 while 循环
<作为循环图的-while-循环>
while 循环是一种用于反复执行某个操作的控制流， 它复用上一次迭代的输出， 直到满足某个条件为止。 设 $f : cal(S) arrow.r { 0 \, 1 }$ 是用于判断停止（$pi = 1$）还是继续（$pi = 0$）的函数， $g : cal(S) arrow.r cal(S)$ 是执行操作的函数。 那么，不失一般性，while 循环可以写成如下形式。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 5.3* #h(0.8em) $bold(r) = upright(w h i l e l o o p) \( bold(s) \)$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [1], [#pad(left: 0.0em)[$pi arrow.l f \( bold(s) \)$]],
    [2], [#pad(left: 0.0em)[*当* $pi = 0$ *时：*]],
    [3], [#pad(left: 1.25em)[$bold(s) arrow.l g \( bold(s) \)$]],
    [4], [#pad(left: 1.25em)[$pi arrow.l f \( bold(s) \)$]],
    [5], [#pad(left: 0.0em)[$bold(r) colon.eq bold(s)$]],
)
] 

这个定义在某种程度上是循环的，因为我们使用了 #strong[while] 关键字。 不过，我们可以等价地把该算法递归地重写。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 5.4* #h(0.8em) $bold(r) = upright(w h i l e l o o p) \( bold(s) \)$],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [1], [#pad(left: 0.0em)[$pi colon.eq f \( bold(s) \)$]],
    [2], [#pad(left: 0.0em)[*如果* $pi = 0$ *则：*]],
    [3], [#pad(left: 1.25em)[$bold(r) colon.eq bold(s)$]],
    [], [#pad(left: 0.0em)[*否则：*]],
    [4], [#pad(left: 1.25em)[$bold(r) colon.eq upright(w h i l e l o o p) \( g \( bold(s) \) \)$]],
)
] <cf:algo:while>

与 for 循环和扫描不同，while 循环的迭代次数事先未知， 甚至可能是无限的。就此而言，while 循环可以看作一个 #strong[循环图]，如~#link(<cf:fig:rolled_while_loop>)[图 5.10]所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/rolled_while_loop.pdf", width: 50%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.10* #h(0.4em) while 循环可以表示为一个循环图。 当 $pi = 1$ 时 while 循环停止；当 $pi = 0$ 时，它执行另一次迭代 $bold(s) arrow.l g \( bold(s) \)$，$pi arrow.l f \( bold(s) \)$。]]
] <cf:fig:rolled_while_loop>

#heading(level: 4, numbering: none)[惰性求值的重要性]
<惰性求值的重要性>
我们还可以用#link(<cf:sec:if_else>)[第 5.6 节]中定义的 $upright(i f e l s e)$ 函数来实现#link(<cf:algo:while>)[算法 5.4]： $ bold(r) & colon.eq upright(i f e l s e) \( f \( bold(s) \) \, upright(w h i l e l o o p) \( g \( bold(s) \) \) \, bold(s) \)\
 & = f \( bold(s) \) dot.op upright(w h i l e l o o p) \( g \( bold(s) \) \) + \( 1 - f \( bold(s) \) \) dot.op bold(s) . $ 然而，为了避免无限递归， 关键在于 $upright(i f e l s e)$ 必须支持#strong[惰性求值]。 也就是说，上式定义中的 $upright(w h i l e l o o p) \( g \( bold(s) \) \)$ 当且仅当 $pi = f \( bold(s) \) = 1$ 时才应被求值。 换言之，$f \( bold(s) \) in { 0 \, 1 }$ 这一事实 对于确保递归是良定义的至关重要。

=== 展开的 while 循环
<展开的-while-循环>
为了避免无界 while 循环带来的问题， 我们可以强制 while 循环在 $T$ 次迭代后停止， 即对 while 循环进行截断。 将#link(<cf:algo:while>)[算法 5.4]展开可得（此处取 $T = 3$） $  & pi_0 colon.eq f \( bold(s)_0 \)\
 & bold("if") med pi_0 = 1 med bold("then")\
 & quad bold(r) colon.eq bold(s)_0\
 & bold("else")\
 & quad bold(s)_1 colon.eq g \( bold(s)_0 \) \, pi_1 colon.eq f \( bold(s)_1 \)\
 & quad bold("if") med pi_1 = 1 med bold("then")\
 & quad quad bold(r) colon.eq bold(s)_1\
 & quad bold("else")\
 & quad quad bold(s)_2 colon.eq g \( bold(s)_1 \) \, pi_2 colon.eq f \( bold(s)_2 \)\
 & quad quad bold("if") med pi_2 = 1 med bold("then")\
 & quad quad quad bold(r) colon.eq bold(s)_2\
 & quad quad bold("else")\
 & quad quad quad bold(r) colon.eq bold(s)_3 colon.eq g \( bold(s)_2 \)\
 $ 利用 $upright(i f e l s e)$ 函数，我们可以把它重写为 $ bold(r) = upright(i f e l s e) \( & pi_0 \,\
 & bold(s)_0 \,\
 & upright(i f e l s e) \( pi_1 \,\
 & quad bold(s)_1 \,\
 & quad upright(i f e l s e) \( pi_2 \,\
 & quad bold(s)_2 \,\
 & quad bold(s)_3 \) \) \) $ 而这本身又等价于 $ bold(r) & = pi_0 bold(s)_0 + \( 1 - pi_0 \) [pi_1 bold(s)_1 + \( 1 - pi_1 \) [pi_2 bold(s)_2 + \( 1 - pi_2 \) bold(s)_3]]\
 & = pi_0 bold(s)_0 + \( 1 - pi_0 \) pi_1 bold(s)_1 + \( 1 - pi_0 \) \( 1 - pi_1 \) pi_2 bold(s)_2 + \( 1 - pi_0 \) \( 1 - pi_1 \) \( 1 - pi_2 \) bold(s)_3 . $ 更一般地，对于 $T in bb(N)$，公式为 $ bold(r) & = sum_(i = 0)^T (\( 1 - pi_0 \) dots.h \( 1 - pi_(i - 1) \)) pi_i bold(s)_i\
 & = sum_(i = 0)^T (product_(j = 0)^(i - 1) \( 1 - pi_j \)) pi_i bold(s)_i \, $ 其中我们定义了 $ bold(s)_i & colon.eq g \( bold(s)_(i - 1) \) colon.eq g^i \( bold(s)_0 \) colon.eq underbrace(g compose dots.h compose g, i upright(" 次")) \( bold(s)_0 \) in cal(S)\
pi_i & colon.eq f \( bold(s)_i \) in { 0 \, 1 } . $ 另见 @petersen_2021。 如果我们进一步引入简记 $ tilde(pi)_0 & colon.eq pi_0\
tilde(pi)_i & colon.eq (product_(j = 0)^(i - 1) \( 1 - pi_j \)) pi_i quad i in { 1 \, dots.h \, T } \, $ 使得 $tilde(bold(pi)) colon.eq \( tilde(pi)_0 \, tilde(pi)_1 \, dots.h \, tilde(pi)_T \) in triangle.stroked.t^(T + 1)$ 是一个包含在 $T$ 次迭代中每一次停止的概率的离散概率分布， 那么我们就可以用一个条件式来重写截断 while 循环的输出： $ bold(r) = upright(c o n d) \( tilde(bold(pi)) \, bold(s)_0 \, bold(s)_1 \, dots.h \, bold(s)_T \) = sum_(t = 0)^T tilde(pi)_t bold(s)_t . $ 这在#link(<cf:fig:unrolled_while_loop>)[图 5.11]中作了说明。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/control_flows/fig/unrolled_while_loop.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 5.11* #h(0.4em) 展开的截断 while 循环的计算图。 如#link(<cf:fig:if_else_flows>)[图 5.5]所示，我们用实线表示连续变量，用虚线表示离散变量。 至多迭代 $T$ 次的 while 循环的输出可以写成一个具有 $T + 1$ 个分支的条件表达式， $upright(c o n d) \( tilde(bold(pi)) \, bold(s)_0 \, dots.h \, bold(s)_T \) = sum_(t = 0)^T tilde(pi)_t bold(s)_t$。]]
] <cf:fig:unrolled_while_loop>

#thmbox("例", "5.5")[
#strong[用牛顿法计算平方根]#h(0.5em) 计算实数 $x > 0$ 的平方根 $sqrt(x)$ 可以转化为一个求根问题， 我们可以用牛顿法求解。 从初始化 $s_0$ 出发，迭代为 $ s_(i + 1) colon.eq g \( bold(s)_i \) colon.eq 1 / 2 (s_i + x / s_i) . $ 为了度量第 $i$ 次迭代的误差，我们可以定义 $ epsilon \( s_i \) colon.eq 1 / 2 \( s_i^2 - x \)^2 . $ 作为停止准则，我们可以使用 $ pi_i & colon.eq cases(delim: "{", 1 & upright(" 若 ") epsilon \( s_i \) lt.eq tau, 0 & upright(" 否则 "))\
 & = upright(s t e p) \( tau - epsilon \( s_i \) \) \, $ 其中 $0 < tau lt.double 1$ 是误差容限， $upright(s t e p)$ 是 Heaviside 阶跃函数。
] <cf:exm:square_root>
=== 马尔可夫链视角
<马尔可夫链视角>
给定函数 $g : cal(S) arrow.r cal(S)$ 和初始化 $bold(s)_0 in cal(S)$， while 循环只能经过由 $bold(s)_i = g \( bold(s)_(i - 1) \)$ 定义的 离散取值集合 $bold(s)_0 \, bold(s)_1 \, bold(s)_2 \, dots.h$。 若 while 循环无界，该集合可能是可数无限的； 若 while 循环保证会停止，则该集合是有限的。 循环是从状态 $bold(s)_i$ 转移到状态 $bold(s)_(i + 1)$， 还是停留在 $bold(s)_i$， 由停止准则 $pi_i in { 0 \, 1 }$ 决定。为了对 while 循环的状态建模， 我们可以考虑一个状态空间为离散集合 ${ bold(s)_0 \, bold(s)_1 \, bold(s)_2 \, dots.h }$（总可将其等同于 ${ 0 \, 1 \, 2 \, dots.h }$）的#strong[马尔可夫链]，其转移概率为 $ bb(P) \( S_(t + 1) = bold(s)_i \| S_t = bold(s)_j \) = p_(i \, j) colon.eq cases(delim: "{", pi_i & upright(" 若 ") i = j, \( 1 - pi_i \) & upright(" 若 ") i = j + 1, 0 & upright(" 否则 ")) \, $ 初始状态为 $S_0 = bold(s)_0$。这里，$S_t$ 是循环第 $t$ 次迭代时的取值。 注意，由于 $pi_i in { 0 \, 1 }$，$p_(i \, j)$ 的取值 是"退化"的概率。不过，这一框架使我们能够自然地推广到 while 循环的平滑版本。 为了说明该框架，若 while 循环在 $T = 3$ 时停止，转移概率可以写成一个矩阵 $ upright(bold(P)) colon.eq \( p_(i \, j) \)_(i \, j = 0)^T colon.eq mat(delim: "(", c c c c c, bold(s)_0, bold(s)_1, bold(s)_2, bold(s)_3; c \( c c c c \) bold(s)_0, 0, 1, 0, 0; bold(s)_1, 0, 0, 1, 0; bold(s)_2, 0, 0, 0, 1; bold(s)_3, 0, 0, 0, 1; #none) . $ while 循环的输出 $bold(r)$ 由状态停留在同一取值的时刻决定： $ I = min { i in { 1 \, 2 \, dots.h } med upright("s.t.") med S_i = S_(i - 1) } . $ 注意，$I$ 本身是一个随机变量， 因为它由 $S_i$ 这些变量定义。 它被称为#strong[停时]。 于是该链的输出为 $ bold(r) & = bb(E) \[ S_I \]\
 & = sum_(i = 1)^(+ oo) bb(P) \( I = i \) bb(E) \[ S_i \| I = i \]\
 & = sum_(i = 1)^(+ oo) bb(P) \( I = i \) bold(s)_(i - 1)\
 & = sum_(i = 1)^(+ oo) product_(j = 0)^(i - 2) \( 1 - pi_j \) pi_(i - 1) bold(s)_(i - 1)\
 & = sum_(i = 0)^(+ oo) product_(j = 0)^(i - 1) \( 1 - pi_j \) pi_i bold(s)_i . $ 由于停时事先未知， 对 $i$ 的求和从 $0$ 到 $oo$。 然而，如果我们在停止准则中强制 while 循环至多运行 $T$ 次迭代，即令 $ pi_i colon.eq upright("or") \( f \( bold(s)_i \) \, upright(e q) \( i \, T \) \) in { 0 \, 1 } \, $ 那么我们便自然地恢复了前面通过展开 while 循环得到的表达式： $ bold(r) & = bb(E) \[ S_I \] = sum_(i = 0)^T product_(j = 0)^(i - 1) \( 1 - pi_j \) pi_i bold(s)_i . $ 例如，当 $T = 3$ 时，转移概率矩阵为 $ upright(bold(P)) = mat(delim: "(", c c c c c, bold(s)_0, bold(s)_1, bold(s)_2, bold(s)_3; c \( c c c c \) bold(s)_0, pi_0, 1 - pi_0, 0, 0; bold(s)_1, 0, pi_1, 1 - pi_1, 0; bold(s)_2, 0, 0, pi_2, 1 - pi_2; bold(s)_3, 0, 0, 0, 1; #none) . $

#heading(level: 4, numbering: none)[平滑的 while 循环]
<平滑的-while-循环>
借助这一框架，只要对谓词进行平滑处理，我们甚至可以对 while 循环的停止准则进行反向传播。 例如，我们看到#link(<cf:exm:square_root>)[例 5.5]中的停止准则为 $f \( bold(s)_i \) = upright(s t e p) \( tau - epsilon \( bold(s)_i \) \)$， 因此 $ pi_i colon.eq upright("or") \( f \( bold(s)_i \) \, upright(e q) \( i \, T \) \) in { 0 \, 1 } . $ 由于 $upright(s t e p)$ 函数的存在，while 循环关于 $tau$ 的导数将恒为 $0$， 这与 if-else 语句的情形一样。 如果我们将停止准则改为 $f \( bold(s)_i \) = upright(s i g m o i d) \( tau - epsilon \( bold(s)_i \) \)$， 那么我们便有 （回忆一下，$upright(o r)$ 在 $\[ 0 \, 1 \] times \[ 0 \, 1 \]$ 上有良好定义） $ pi_i colon.eq upright(o r) \( f \( bold(s)_i \) \, upright(e q) \( i \, T \) \) in \[ 0 \, 1 \] . $ 使用 $upright(s i g m o i d)$，我们可以得到更有信息量的导数。特别地，当 $upright(s i g m o i d) = upright(l o g i s t i c)$ 时，关于 $tau$ 的导数恒不为零。 平滑后的输出与之前一样表示为期望 $ bold(r) = bb(E) \[ S_I \] = sum_(i = 0)^T product_(j = 0)^(i - 1) \( 1 - pi_j \) pi_i bold(s)_i $ 其中 $ pi_i colon.eq upright(s i g m o i d) \( tau - epsilon \( bold(s)_i \) \) . $ 除了强制迭代次数为 $T$ 之外，也可以在停止概率变得足够高时停止 @petersen_2021， 前提是停止概率收敛于 $1$。

== 小结
<小结>
- 对于条件语句，我们看到在谓词固定的情况下，对分支变量求微分并不成问题。

- 然而，对于谓词变量，我们看到需要可微的松弛才能避免导数为零。

- 我们以有原则的方式引入了软比较算子，采用了随机过程的视角，以及逻辑算子的连续扩展。

- for 循环和扫描函数定义了有效的计算图， 因为它们的迭代次数事先是固定的。 前馈网络和循环神经网络（RNN）可以分别看作参数化的 for 循环和扫描函数。

- 与 for 循环和扫描函数不同，while 循环的迭代次数 事先未知，甚至可能是无限的。 不过，展开的 while 循环定义了有效的有向无环图。 借助马尔可夫链视角，我们定义了一种有原则的方法来对 while 循环的停止准则求微分。
