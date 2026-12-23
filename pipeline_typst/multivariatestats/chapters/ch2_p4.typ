#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[2.5　一般结构]

#heading(level: 3, outlined: true, bookmarked: true)[2.5.1　实标量 gamma 变量的乘积]

设 $x_1, dots, x_k$ 是独立分布的实标量 gamma 随机变量，$x_j$ 的密度为 $f_j (x_j) = c_j x_j^(alpha_j - 1) e^(-x_j/beta_j)$，$0 <= x_j < infinity$，$alpha_j > 0$，$beta_j > 0$，其他处为零。考虑乘积 $u = x_1 x_2 dots.c x_k$。当考虑 gamma 分布的随机点时，这类结构出现在几何概率等许多情形中（Mathai (1999)）。如何确定这种一般结构的密度？变量替换技术在此时不可行。由于 $x_j$ 为正，可求 $x_j$ 的 Mellin 变换（参数 $s$）。当 $f_j$ 为密度时，Mellin 变换一旦写成期望形式，就是 $M_(f_j)(s) = EE[x_j^(s - 1)]$（只要期望存在）：
#ceq($ M_(f_j)(s) = EE[x_j^(s - 1)] = 1/(beta_j^(alpha_j) Gamma(alpha_j)) integral_0^infinity x_j^(s - 1) x_j^(alpha_j - 1) e^(-x_j/beta_j) d x_j = (Gamma(alpha_j + s - 1))/(Gamma(alpha_j)) beta_j^(s - 1), $)
其中 $"Re"(alpha_j + s - 1) > 0$。因此
#ceq($ EE[u^(s - 1)] = product_(j=1)^k EE[x_j^(s - 1)] = product_(j=1)^k (Gamma(alpha_j + s - 1))/(Gamma(alpha_j)) beta_j^(s - 1), quad "Re"(alpha_j + s - 1) > 0, j = 1, dots, k, $)
而 $u$ 的密度由 Mellin 反演得到。若 $g(u)$ 是 $u$ 的密度，则
#eqn("2.5.1", $ g(u) = 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) [product_(j=1)^k (Gamma(alpha_j + s - 1))/(Gamma(alpha_j)) beta_j^(s - 1)] u^(-s) d s, quad i = sqrt(-1). $)
这是围道积分，$c$ 为任意实数，满足 $c > -(alpha_j - 1)$，$j = 1, dots, k$。积分 (2.5.1) 可用已知特殊函数 Meijer $G$ 函数表示。$G$ 函数定义为
#eqn("2.5.2", $ G(z) &= G_(p,q)^(m,n) (z) \
    &= G_(p,q)^(m,n) (z | mat(a_1, dots, a_p; b_1, dots, b_q)) \
    &= 1/(2 pi i) integral_L ([product_(j=1)^m Gamma(b_j + s)] [product_(j=1)^n Gamma(1 - a_j - s)])/([product_(j=m+1)^q Gamma(1 - b_j - s)] [product_(j=n+1)^p Gamma(a_j + s)]) z^(-s) d s, $)
$i = sqrt(-1)$。存在条件、各种可能围道 $L$ 以及性质与应用见 Mathai (1993)、Mathai 与 Saxena (1973, 1978)、Mathai 等 (2010)。借助 (2.5.2)，可将 (2.5.1) 写成 $G$ 函数形式：
#eqn("2.5.3", $ g(u) = [{product_(j=1)^k 1/(beta_j Gamma(alpha_j))}] G_(0,k)^(k,0) ( u/(beta_1 dots.c beta_k) | mat("—"; alpha_j - 1, j = 1, dots, k) ), quad 0 <= u < infinity. $)
一般 $G$ 函数的级数与可计算形式见 Mathai (1993)；它们是符号计算软件 Mathematica 与 MAPLE 的内置函数。

#heading(level: 3, outlined: true, bookmarked: true)[2.5.2　实标量 1 型 beta 变量的乘积]

设 $y_1, dots, y_k$ 是独立分布的实标量 1 型 beta 随机变量，参数为 $(alpha_j, beta_j)$，$alpha_j > 0$，$beta_j > 0$，$j = 1, dots, k$。考虑乘积 $u_1 = y_1 dots.c y_k$。这种结构在多种情形中出现，例如与 1 型 beta 分布随机点有关的几何概率问题；又如检验一个或多个多元正态总体参数的某些假设时，所得的似然比准则（也称 $lambda$ 准则）或其一对一函数，在零假设下具有独立实 1 型 beta 变量乘积的结构。$u_1$ 的密度可仿照上一节得到。由于 $u_1$ 的 $s - 1$ 阶矩为
#eqn("2.5.4", $ EE[u_1^(s - 1)] = product_(j=1)^k EE[y_j^(s - 1)] = product_(j=1)^k (Gamma(alpha_j + s - 1))/(Gamma(alpha_j)) (Gamma(alpha_j + beta_j))/(Gamma(alpha_j + beta_j + s - 1)), $)
其中 $"Re"(alpha_j + s - 1) > 0$，$j = 1, dots, k$。故 $u_1$ 的密度为
#eqn("2.5.5", $ g_1 (u_1) = 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) [EE[u_1^(s - 1)]] u_1^(-s) d s = [product_(j=1)^k (Gamma(alpha_j + beta_j))/(Gamma(alpha_j))] G_(k,k)^(k,0) (u_1 | mat(alpha_j + beta_j - 1, j = 1, dots, k; alpha_j - 1, j = 1, dots, k)), $)
其中 $0 <= u_1 <= 1$，$"Re"(alpha_j + s - 1) > 0$。

#heading(level: 3, outlined: true, bookmarked: true)[2.5.3　实标量 2 型 beta 变量的乘积]

设 $u_2 = z_1 z_2 dots.c z_k$，其中 $z_j$ 是独立分布的实标量 2 型 beta 随机变量，参数为 $(alpha_j, beta_j)$，$alpha_j > 0$，$beta_j > 0$，$j = 1, dots, k$。这类乘积出现在多种情形中，包括几何概率中的某些问题（Mathai (1999)）。此时
#ceq($ EE[z_j^(s - 1)] = (Gamma(alpha_j + s - 1))/(Gamma(alpha_j)) (Gamma(beta_j - s + 1))/(Gamma(beta_j)), quad -(alpha_j - 1) < "Re"(s) < "Re"(beta_j + 1), $)
#eqn("2.5.6", $ EE[u_2^(s - 1)] = product_(j=1)^k EE[z_j^(s - 1)] = [product_(j=1)^k (Gamma(alpha_j) Gamma(beta_j))^(-1)] [product_(j=1)^k Gamma(alpha_j + s - 1) Gamma(beta_j - s + 1)]. $)
因此 $u_2$ 的密度为
#eqn("2.5.7", $ g_2 (u_2) = [product_(j=1)^k (Gamma(alpha_j) Gamma(beta_j))^(-1)] G_(k,k)^(k,k) (u_2 | mat(-beta_j, j = 1, dots, k; alpha_j - 1, j = 1, dots, k)), quad u_2 >= 0. $)

#heading(level: 3, outlined: true, bookmarked: true)[2.5.4　一般的乘积与比值]

考虑形如
#ceq($ u_3 = (t_1 dots.c t_r)/(t_(r+1) dots.c t_k) $)
的结构，其中 $t_j$ 是独立分布的实正变量，例如实 1 型 beta、实 2 型 beta、实 gamma 变量。期望 $EE[t_j^(s - 1)]$（$j = 1, dots, k$）会产生各种类型的 gamma 乘积，有些在分子或分母中含 $+s$，另一些含 $-s$。相应地得到形如 (2.5.2) 的一般结构，$u_3$ 的密度 $g_3 (u_3)$ 将与一般 $G$ 函数成比例。

#heading(level: 3, outlined: true, bookmarked: true)[2.5.5　$H$ 函数]

设 $u = v_1 v_2 dots.c v_k$，其中 $v_j$ 是独立分布的广义实 gamma 变量，密度为
#ceq($ h_j (v_j) = (a_j^(gamma_j/delta_j))/(Gamma(gamma_j/delta_j)) v_j^(gamma_j - 1) e^(-a_j v_j^(delta_j)), quad v_j >= 0, $)
其中 $a_j > 0$，$delta_j > 0$，$gamma_j > 0$，其他处为零，$j = 1, dots, k$。则
#ceq($ EE[v_j^(s - 1)] = (Gamma((gamma_j + s - 1)/delta_j))/(Gamma(gamma_j/delta_j)) a_j^(-(gamma_j + s - 1)/delta_j) delta_j^(-1), quad (gamma_j + s - 1) > 0, $)
且
#eqn("2.5.8", $ EE[u^(s - 1)] = [product_(j=1)^k (a_j^(gamma_j/delta_j))/(Gamma(gamma_j/delta_j))] [product_(j=1)^k Gamma((gamma_j - 1)/delta_j + s/delta_j) a_j^(-s/delta_j)]. $)
于是 $u$ 的密度为
#eqn("2.5.9", $ g_3 (u) = [product_(j=1)^k (a_j^(gamma_j/delta_j))/(Gamma(gamma_j/delta_j) delta_j)] H_(0,k)^(k,0) (u | mat("—"; (gamma_j - 1)/delta_j, 1/delta_j), j = 1, dots, k), quad u >= 0, $)
其中 $L$ 为适当围道。一般 $H$ 函数定义为
#eqn("2.5.10", $ H(z) = H_(p,q)^(m,n) (z) = H_(p,q)^(m,n) (z | mat((a_1, alpha_1), dots, (a_p, alpha_p); (b_1, beta_1), dots, (b_q, beta_q))) $)
#ceq($ = 1/(2 pi i) integral_L ([product_(j=1)^m Gamma(b_j + beta_j s)] [product_(j=1)^n Gamma(1 - a_j - alpha_j s)])/([product_(j=m+1)^q Gamma(1 - b_j - beta_j s)] [product_(j=n+1)^p Gamma(a_j + alpha_j s)]) z^(-s) d s, $)
其中 $alpha_j > 0$（$j = 1, dots, p$），$beta_j > 0$（$j = 1, dots, q$）为实正数，$b_j, a_j$ 为复数；围道 $L$ 把 $Gamma(b_j + beta_j s)$（$j = 1, dots, m$）的极点与 $Gamma(1 - a_j - alpha_j s)$（$j = 1, dots, n$）的极点分隔在两侧。存在条件与各种可能围道见 Mathai 与 Saxena (1978)、Mathai 等 (2010)。注意可以对 $u, u_1, u_2, u_3$ 中变量的任意幂加以考虑；此时密度将用 $H$ 函数而非 $G$ 函数表示。在 (2.5.2) 的 $G$ 函数格式中，复变量 $s$ 的系数为 $plus.minus 1$；而在 $H$ 函数中，$s$ 的系数 $plus.minus alpha_j, plus.minus beta_j$（$alpha_j, beta_j > 0$）不限于 1。

下面给出一个需要计算 Mellin 反演的简单示例。设 $f (x) = e^(-x)$，$x > 0$。则 Mellin 变换为 $M_f (s) = integral_0^infinity x^(s - 1) e^(-x) d x = Gamma(s)$，$"Re"(s) > 0$。由反演公式，
#eqn("2.5.11", $ f (x) = 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) Gamma(s) x^(-s) d s, quad "Re"(s) > 0, quad i = sqrt(-1). $)
若 $f (x)$ 未知而只知某函数的 Mellin 变换为 $Gamma(s)$，能否由反演公式恢复 $f (x) = e^(-x)$？$Gamma(s)$ 的极点位于 $s = 0, -1, -2, dots$。若围道中取 $c > 0$，则围道包围 $Gamma(s)$ 的所有极点。应用 Cauchy 留数定理。定义 $s = -nu$ 处的留数为 $R_nu = lim_(s -> -nu) (s + nu) Gamma(s) x^(-s)$。此极限不能直接代入 $s = -nu$。但利用递推关系 $alpha Gamma(alpha) = Gamma(alpha + 1)$，
#ceq($ (s + nu) Gamma(s) x^(-s) = ((s + nu)(s + nu - 1) dots.c s Gamma(s) x^(-s))/((s + nu - 1) dots.c s) = (Gamma(s + nu + 1) x^(-s))/((s + nu - 1) dots.c s), $)
可求得极限：
#eqn("2.5.12", $ lim_(s -> -nu) (s + nu) Gamma(s) x^(-s) = (Gamma(1) x^nu)/((-1)(-2) dots.c (-nu)) = ((-1)^nu x^nu)/(nu!). $)
因此留数之和为 $sum_(nu=0)^infinity R_nu = sum_(nu=0)^infinity ((-1)^nu x^nu)/(nu!) = e^(-x)$，函数被恢复。

#note("2.5.1")[复域中随机变量的乘积与比值分布也可以推出；但由于未必有实际应用，此处不讨论。某些复域变量（如复域中的卡方，化为实变量）的乘积与比值分布已在前文讨论。]

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.5]

#numlist((
  [利用 Mellin 变换与 Mellin 反演技术，计算 $u = x_1 x_2$ 的密度，其中 $x_j$ 是参数为 $(alpha_j, beta_j)$ 的独立实 1 型 beta 随机变量，$alpha_j > 0, beta_j > 0$，$j = 1, 2$。在 $alpha_1 - alpha_2 = plus.minus nu$（$nu = 0, 1, dots$）使极点简单的条件下计算密度。],
  [若 $x_j$ 为 (1) 参数 $(alpha_j, beta_j)$（$alpha_j > 0, beta_j > 0$）的实 2 型 beta 随机变量，(2) 参数 $(alpha_j, beta_j)$ 的实 gamma 随机变量，$j = 1, 2$，重做习题 2.5.1。],
  [设 $u = u_1/u_2$，其中 $u_1, u_2$ 为实正随机变量。则对任意 $h$，一般地 $EE[(u_1/u_2)^h] = (EE[u_1^h])/(EE[u_2^h])$。给出两个使 $EE[(u_1/u_2)^h] = (EE[u_1^h])/(EE[u_2^h])$ 成立的例子。],
  [一般地 $EE[(u_1/u_2)^h] = EE[u_1^h u_2^(-h)] != EE[u_1^h]/EE[u_2^h]$。给出两个使 $EE[(u_1/u_2)^h] = (EE[u_1^h])/(EE[u_2^h])$ 成立的例子。],
  [设 $u = x_1 x_3/(x_2 x_4)$，其中 $x_j$ 独立分布，$x_1, x_3$ 为 1 型 beta 随机变量，$x_2$ 为 2 型 beta 随机变量，$x_4$ 为参数 $(alpha_j, beta_j)$ 的 gamma 随机变量，$alpha_j > 0, beta_j > 0$，$j = 1, 2, 3, 4$。确定 $u$ 的密度。],
))

#heading(level: 2, outlined: true, bookmarked: true)[2.6　随机变量集合]

设 $x_1, dots, x_n$ 是 iid 实标量随机变量，共同密度为 $f (x)$，即样本来自由 $f (x)$ 指定的总体。设公共均值为 $mu$、公共方差为 $sigma^2 < infinity$，即 $EE(x_j) = mu$，$"Var"(x_j) = sigma^2$，$j = 1, dots, n$。记样本平均为 $overline(x) = 1/n (x_1 + dots.c + x_n)$。当 $n -> infinity$ 时 $overline(x)$ 会怎样？本节研究此类问题。

#heading(level: 3, outlined: true, bookmarked: true)[2.6.1　Chebyshev 不等式]

对 $k > 0$，考察 $|x - mu|$（$mu = EE (x)$，方差 $sigma^2 < infinity$）的概率内容。考虑随机变量 $x$ 落在区间 $mu - k sigma < x < mu + k sigma$ 之外，即离均值 $mu$ 达 $k$ 倍标准差 $sigma$ 的概率。由实标量随机变量方差定义，
#ceq($ sigma^2 = integral_(-infinity)^infinity (x - mu)^2 f (x) d x = integral_(-infinity)^(mu - k sigma) (x - mu)^2 f (x) d x + integral_(mu - k sigma)^(mu + k sigma) (x - mu)^2 f (x) d x + integral_(mu + k sigma)^infinity (x - mu)^2 f (x) d x $)
#ceq($ >= integral_(-infinity)^(mu - k sigma) (x - mu)^2 f (x) d x + integral_(mu + k sigma)^infinity (x - mu)^2 f (x) d x, $)
因为略去了区间 $mu - k sigma < x < mu + k sigma$ 上的概率（该区间上概率非负）。区间 $(-infinity, mu - k sigma]$ 与 $[mu + k sigma, infinity)$ 正是 $|x - mu| >= k sigma$ 的区间；其上 $|x - mu|$ 的最小值为 $k sigma$，故 $|x - mu|^2$ 的最小值为 $k^2 sigma^2$。于是可进一步强化：
#ceq($ sigma^2 >= integral_(|x - mu| >= k sigma) (x - mu)^2 f (x) d x >= integral_(|x - mu| >= k sigma) k^2 sigma^2 f (x) d x => 1/k^2 >= integral_(|x - mu| >= k sigma) f (x) d x = P r{|x - mu| >= k sigma}. $)
即
#eqn("2.6.1", $ P r{|x - mu| >= k sigma} <= 1/k^2 quad "或" quad P r{|x - mu| < k sigma} >= 1 - 1/k^2. $)
若令 $k sigma = k_1$，$k = k_1/sigma$，则
#eqn("2.6.2", $ P r{|x - mu| >= k_1} <= sigma^2/k_1^2 quad "或" quad P r{|x - mu| < k_1} >= 1 - sigma^2/k_1^2. $)
(2.6.1) 与 (2.6.2) 称为 Chebyshev 不等式（也称 Chebycheff 不等式）。例如 $k = 2$ 时，Chebyshev 不等式给出 $P r{|x - mu| < 2 sigma} >= 1 - 1/4 = 0.75$，并非很精确。若 $x ~ N_1 (mu, sigma^2)$，则 $P r{|x - mu| < 1.96 sigma} approx 0.95$，$P r{|x - mu| < 3 sigma} approx 0.99$。注意对 Gaussian 变量 $x$，Chebyshev 界 0.75 严重低估了实际概率；但令人惊异的是，该概率界对任何分布（连续、离散或混合）都成立。当然，若已知 $x$ 的精确分布，可对区间 $[mu - k sigma, mu + k sigma]$ 的概率内容得到更精确的界。

这些不等式可用广义矩表示。令 $mu_r = {EE|x - mu|^r}^(1/r)$，$r = 1, 2, dots$，它度量 $x$ 偏离均值 $mu$ 的散布。由于 $mu_r^r = integral_(-infinity)^infinity |x - mu|^r f (x) d x$，考察由 $|x - mu| >= k mu_r$（$k > 0$）所指定区间的概率内容。仿照 (2.6.1)、(2.6.2) 的推导，
#eqn("2.6.3", $ P r{|x - mu| >= k mu_r} <= 1/k^r quad "或" quad P r{|x - mu| < k mu_r} >= 1 - 1/k^r, $)
也可写成
#eqn("2.6.4", $ P r{|x - mu| >= k} <= (mu_r/k)^r quad "或" quad P r{|x - mu| < k} >= 1 - (mu_r/k)^r, quad r = 1, 2, dots. $)
当 $r = 2$ 时 $mu_r^2 = sigma^2$，由 (2.6.3)、(2.6.4) 分别得 (2.6.1)、(2.6.2)。若 $x$ 是实标量正随机变量（$x <= 0$ 时 $f (x) = 0$），则可由一阶矩 $mu$ 得到类似不等式。对 $k > 0$，
#ceq($ mu &= EE (x) \
    &= integral_0^infinity x f (x) d x \
    &= integral_0^k x f (x) d x + integral_k^infinity x f (x) d x >= integral_k^infinity x f (x) d x >= integral_k^infinity k f (x) d x \
    &=> mu/k >= integral_k^infinity f (x) d x \
    &= P r{x >= k}. $)
因此对任何实正随机变量 $x$，
#eqn("2.6.5", $ P r{x >= k} <= mu/k quad ("对" x > 0, k > 0). $)

设变量为 $overline(x) = 1/n (x_1 + dots.c + x_n)$，其中 $x_1, dots, x_n$ 是公共均值 $mu$、公共方差 $sigma^2 < infinity$ 的 iid 变量。由于 $"Var"(overline(x)) = sigma^2/n$，$EE(overline(x)) = mu$，Chebyshev 不等式给出
#eqn("2.6.6", $ P r{|overline(x) - mu| < k} >= 1 - sigma^2/(n k^2) -> 1 quad ("当" n -> infinity), $)
即当 $n -> infinity$ 时 $P r{|overline(x) - mu| >= k} -> 0$。由于概率不大于 1，$P r{|overline(x) - mu| < k} -> 1$。换言之，当 $n -> infinity$ 时 $overline(x)$ 以概率 1 趋于 $mu$。这就是弱大数定律。

*弱大数定律*　设 $x_1, dots, x_n$ 是公共均值 $mu$、公共方差 $sigma^2 < infinity$ 的 iid 变量，则当 $n -> infinity$ 时
#eqn("2.6.7", $ P r{overline(x) -> mu} -> 1. $)

另一个极限性质称为中心极限定理。设 $x_1, dots, x_n$ 是公共均值 $mu$、公共方差 $sigma^2 < infinity$ 的 iid 实标量随机变量。令 $overline(x) = 1/n (x_1 + dots.c + x_n)$，标准化样本均值为
#ceq($ u = (overline(x) - EE(overline(x)))/sqrt("Var"(overline(x))) = sqrt(n)/sigma (overline(x) - mu) = 1/(sigma sqrt(n))[(x_1 - mu) + dots.c + (x_n - mu)]. quad "(i)" $)
考虑 $x - mu$ 的特征函数：
#ceq($ phi_(x - mu)(t) &= EE[e^(i t (x - mu))] \
    &= 1 + (i t)/(1!) EE(x - mu) + ((i t)^2)/(2!) EE(x - mu)^2 + dots.c \
    &= 1 + 0 - t^2/2 EE(x - mu)^2 + dots.c \
    &= 1 + (t phi'(0))/(1!) + (t^2 phi''(0))/(2!) + dots.c, quad "(ii)" $)
其中 $phi^((r))(0)$ 是 $phi(t)$ 对 $t$ 的 $r$ 阶导数在 $t = 0$ 处的值。由 "(i)" 中 $u$ 的最后表示，
#ceq($ phi_u (t) = [phi_(x_j - mu)(t/(sigma sqrt(n)))]^n, quad ln phi_u (t) = n ln phi_(x_j - mu)(t/(sigma sqrt(n))). $)
由 (ii) 得
#ceq($ phi_(x_j - mu)(t/(sigma sqrt(n))) = 1 + 0 - (t^2 sigma^2)/(2! n sigma^2) - i (t^3 EE(x_j - mu)^3)/(3! (sigma sqrt(n))^3) + dots.c = 1 - t^2/(2 n) + O(1/n^(3/2)). quad "(iii)" $)
注意当 $|y| < 1$ 时 $ln(1 - y) = -[y + y^2/2 + y^3/3 + dots.c]$，故
#ceq($ ln phi_(x_j - mu)(t/(sigma sqrt(n))) = -t^2/(2 n) + O(1/n^(3/2)) => n ln phi_(x_j - mu)(t/(sigma sqrt(n))) = -t^2/2 + O(1/n^(1/2)) -> -t^2/2 quad ("当" n -> infinity). $)
于是当 $n -> infinity$ 时 $phi_u (t) = e^(-t^2/2)$，即 $u -> N_1 (0, 1)$。这就是中心极限定理。

*中心极限定理*　设 $x_1, dots, x_n$ 是公共均值 $mu$、公共方差 $sigma^2 < infinity$ 的 iid 实标量随机变量。令样本均值 $overline(x) = 1/n (x_1 + dots.c + x_n)$，$u$ 为标准化样本均值，则
#eqn("2.6.8", $ u = (overline(x) - EE(overline(x)))/sqrt("Var"(overline(x))) = sqrt(n)/sigma (overline(x) - mu) -> N_1 (0, 1) quad ("当" n -> infinity). $)
该定理的推广、扩展与更严格陈述见文献。这里着重于结果实质，假定有简单随机样本且总体方差有限。

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.6]

#numlist((
  [对二项随机变量，其概率函数 $f (x) = binom(n, x) p^x (1 - p)^(n - x)$，$0 < p < 1$，$x = 0, 1, dots, n$，$n = 1, 2, dots$，其他处为零，证明标准化二项变量 $(x - n p)/sqrt(n p(1 - p))$ 本身在 $n -> infinity$ 时趋于标准正态。],
  [对以下实标量总体，在假定有简单随机样本的条件下，计算均值与方差并陈述中心极限定理：(1) 参数为 $lambda$ 的 Poisson 随机变量；(2) 参数为 $p$ 的几何随机变量；(3) 参数为 $(p, k)$ 的负二项随机变量；(4) 参数为 $(a, b, n)$ 的离散超几何概率律；(5) $[a, b]$ 上的均匀密度；(6) 参数为 $theta$ 的指数密度；(7) 参数为 $(alpha, beta)$ 的 gamma 密度；(8) 参数为 $(alpha, beta)$ 的 1 型 beta 随机变量；(9) 参数为 $(alpha, beta)$ 的 2 型 beta 随机变量。],
  [对以下概率/密度函数陈述中心极限定理：(1) $f (x) = cases(0.5 & x = 2, 0.5 & x = 5)$，其他处为零；(2) $f (x) = 2 e^(-2 x)$，$0 <= x < infinity$，其他处为零；(3) $f (x) = 1$，$0 <= x <= 1$，其他处为零。假定从每个总体都有简单随机样本。],
  [考虑参数为 $(alpha, beta)$ 的实标量 gamma 随机变量 $x$，证明 $EE (x) = alpha beta$，方差为 $alpha beta^2$。假定有来自该总体的简单随机样本 $x_1, dots, x_n$，推导 (1) $x_1 + dots.c + x_n$；(2) $overline(x)$；(3) $overline(x) - alpha beta$；(4) 标准化样本均值 $overline(x)$ 的密度。证明所有这些情形的密度对所有有限 $n$ 仍为 gamma 密度（可平移）。],
  [考虑密度 $f(x) = c x^(-c)$，$1 <= x < infinity$，其他处为零，其中 $c$ 为规范化常数。求 $c$ 并说明相关条件；对该总体陈述中心极限定理并说明相关条件。],
))

#heading(level: 2, outlined: true, bookmarked: true)[2.7　参数估计：点估计]

对给定密度/概率函数的参数，存在多种基于容量为 $n$ 的简单随机样本（来自该总体的 iid 变量）的估计方法。最流行的点估计方法极大似然法与矩法。

#heading(level: 3, outlined: true, bookmarked: true)[2.7.1　矩法与极大似然法]

似然函数 $L(theta)$ 是样本值在观测样本点 $x_1, dots, x_n$ 处的联合密度/概率函数。把 $L(theta)$ 或其一对一函数看作 $theta$ 的函数并极大化，以确定给定样本的函数意义下最可能的 $theta$ 值，此估计过程称为极大似然法。

令 $m_r = sum_(j=1)^n x_j^r/n$ 表示样本的 $r$ 阶整数矩，其中 $x_1, dots, x_n$ 是观测样本点，相应总体 $r$ 阶矩为 $EE[x^r]$。按矩法，参数估计通过解方程 $m_r = EE[x^r]$，$r = 1, 2, dots$ 获得。

例如考虑 $N_1 (mu, sigma^2)$ 总体，密度为
#eqn("2.7.1", $ f (x) = 1/(sqrt(2 pi) sigma) e^(-(x - mu)^2/(2 sigma^2)), quad -infinity < x < infinity, -infinity < mu < infinity, sigma > 0, $)
其中 $mu$ 与 $sigma^2$ 为参数。设 $x_1, dots, x_n$ 是来自该总体的简单随机样本，则联合密度 $L = L(x_1, dots, x_n; mu, sigma^2)$ 为
#ceq($ L = 1/(sqrt(2 pi) sigma)^n e^(-1/(2 sigma^2) sum_(j=1)^n (x_j - mu)^2) = 1/(sqrt(2 pi) sigma)^n e^(-1/(2 sigma^2)[sum_(j=1)^n (x_j - overline(x))^2 + n(overline(x) - mu)^2]) => $)
#eqn("2.7.2", $ ln L = -n ln(sqrt(2 pi) sigma) - 1/(2 sigma^2)[sum_(j=1)^n (x_j - overline(x))^2 + n(overline(x) - mu)^2], quad overline(x) = 1/n (x_1 + dots.c + x_n). $)
对 $mu$ 与 $theta = sigma^2$ 极大化 $L$ 或 $ln L$（二者一对一），解出 $mu$ 与 $sigma^2$ 即得极大似然估计（MLE）。估计量的观测值即相应估计。由微积分基本结果，$L$ 的极值可通过解以下方程确定：
#ceq($ partial/(partial mu) ln L = 0 quad "(i)"; quad partial/(partial theta) ln L = 0, quad theta = sigma^2. quad "(ii)" $)
方程 "(i)" 给出 $mu = overline(x)$，故 $overline(x)$ 是 $mu$ 的 MLE。注意 $overline(x)$ 是随机变量，在样本点或观测值处取值即得相应估计。估计量与估计均记作 $hat(mu)$，极大似然估计及其估计均简称 MLE。解 "(ii)" 并代入 $hat(mu)$ 得 $hat(theta) = hat(sigma)^2 = 1/n sum_(j=1)^n (x_j - overline(x))^2 = s^2$，即样本方差作为 $theta = sigma^2$ 的估计。点 $(overline(x), s^2)$ 是局部极大、局部极小还是鞍点？由于在 $(overline(x), s^2)$ 处的二阶偏导数矩阵负定，临界点对应极大值。因此本例中 $mu$ 与 $sigma^2$ 的 MLE/估计分别为 $hat(mu) = overline(x)$、$hat(sigma)^2 = s^2$。若对 $sigma$ 而非对 $theta = sigma^2$ 求导，也得到相同估计，因为 $d theta = 0 => d phi(theta) = 0$。

为得到矩估计，令样本整数矩等于相应总体矩，即 $m_r = EE[x^r]$，$r = 1, 2$（估计 $mu, sigma^2$ 需两个方程）。注意 $m_1 = overline(x)$，$m_2 = 1/n sum_(j=1)^n x_j^2$。考虑方程
#ceq($ overline(x) = EE[x] = mu quad "与" quad 1/n sum_(j=1)^n x_j^2 = EE[x^2] => s^2 = sigma^2. $)
于是 $mu$ 与 $sigma^2$ 的矩估计 $hat(mu) = overline(x)$、$hat(sigma)^2 = s^2$ 恰好与 MLE 相同。

考虑参数为 $(alpha, beta)$ 的 1 型 beta 总体，密度为
#eqn("2.7.3", $ f_1  (x) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) x^(alpha - 1)(1 - x)^(beta - 1), quad 0 <= x <= 1, alpha > 0, beta > 0, $)
其他处为零。此时似然函数含 gamma 函数，gamma 函数的导数涉及 psi 与 zeta 函数，故极大似然法不太方便。但矩估计可由 (2.7.3) 容易地得到。前两个总体整数矩直接由 $h$ 阶矩表示：
#ceq($ EE[x^h] = (Gamma(alpha + h))/(Gamma(alpha)) (Gamma(alpha + beta))/(Gamma(alpha + beta + h)), quad "Re"(alpha + h) > 0 => $)
#eqn("2.7.4", $ EE[x] = (Gamma(alpha + 1) Gamma(alpha + beta))/(Gamma(alpha) Gamma(alpha + beta + 1)) = alpha/(alpha + beta), $)
#eqn("2.7.5", $ EE[x^2] = (alpha(alpha + 1))/((alpha + beta)(alpha + beta + 1)) = EE[x] (alpha + 1)/(alpha + beta + 1). $)
令样本矩等于总体矩 $m_1 = EE[x]$、$m_2 = EE[x^2]$。由 (2.7.4) 得
#ceq($ overline(x) = alpha/(alpha + beta) => beta/alpha = (1 - overline(x))/overline(x). quad "(iii)" $)
由 (2.7.5) 得
#ceq($ (1/n sum_(j=1)^n x_j^2)/overline(x) = (alpha + 1)/(alpha + beta + 1) = 1/(1 + beta/(alpha + 1)). quad "(iv)" $)
令 $m_2 = 1/n sum x_j^2$，由 "(iii)"、"(iv)" 消去 $beta$ 得 $alpha$ 的估计，再由 "(iii)" 得 $hat(beta)$；矩方程为 $m_r = EE[x^r]$，$r = 1, 2$，虽为非线性方程仍可求解。

极大似然法或矩法同样可用于其他分布总体的参数估计。

#heading(level: 3, outlined: true, bookmarked: true)[2.7.2　Bayes 估计]

当给定统计密度/概率函数中的参数本身具有分布时，此方法更适用。例如，设实标量变量 $x$ 在给定参数 $p$ 下服从二项概率律 $f(x | p) = binom(n, x) p^x (1 - p)^(n - x)$，$0 < p < 1$，$x = 0, 1, dots, n$，$n = 1, 2, dots$，其他处为零。设 $p$ 具有已知参数 $alpha, beta$ 的先验 1 型 beta 密度
#ceq($ g(p) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) p^(alpha - 1)(1 - p)^(beta - 1), quad 0 < p < 1, alpha > 0, beta > 0, $)
其他处为零。则联合概率函数 $f(x, p) = f(x | p) g(p)$，而 $x$ 的无条件概率函数
#ceq($ f_1  (x) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) binom(n, x) integral_0^1 p^(alpha + x - 1)(1 - p)^(beta + n - x - 1) d p = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) binom(n, x) (Gamma(alpha + x) Gamma(beta + n - x))/(Gamma(alpha + beta + n)). $)
因此给定 $x$ 后 $p$ 的后验密度为
#ceq($ g_1 (p | x) = (f(x, p))/(f_1  (x)) = (Gamma(alpha + beta + n))/(Gamma(alpha + x) Gamma(beta + n - x)) p^(alpha + x - 1)(1 - p)^(beta + n - x - 1). $)
于是此条件分布中 $p$ 的期望（即后验密度下 $p$ 的期望）称为 $p$ 的 Bayes 估计：
#ceq($ EE[p | x] &= (Gamma(alpha + beta + n))/(Gamma(alpha + x) Gamma(beta + n - x)) integral_0^1 p p^(alpha + x - 1)(1 - p)^(beta + n - x - 1) d p \
    &= (Gamma(alpha + x + 1))/(Gamma(alpha + x)) (Gamma(alpha + beta + n))/(Gamma(alpha + beta + n + 1)) \
    &= (alpha + x)/(alpha + beta + n). $)
由二项分布所得的 $p$ 的先验估计/估计量为 $x/n$，后验估计或 Bayes 估计为 $(alpha + x)/(alpha + beta + n)$，即将 $x/n$ 修正为 $(alpha + x)/(alpha + beta + n)$。一般地，若给定 $theta$ 时 $x$ 的条件密度/概率函数为 $f(x | theta)$，$theta$ 的先验密度/概率函数为 $g(theta)$，则 $theta$ 的后验密度为 $g_1 (theta | x)$，$EE[theta | x]$（$theta$ 在给定 $x$ 的条件分布下的期望）就是 $theta$ 的 Bayes 估计。

#heading(level: 3, outlined: true, bookmarked: true)[2.7.3　区间估计]

在结束本节前，简述置信区间或参数区间估计的概念。例如设 $x_1, dots, x_n$ 是 iid $N_1 (mu, sigma^2)$，$overline(x) = 1/n (x_1 + dots.c + x_n)$。则 $overline(x) ~ N_1 (mu, sigma^2/n)$，$z = sqrt(n)(overline(x) - mu)/sigma ~ N_1 (0, 1)$。由于标准正态密度不含参数，可从标准正态表选取两个百分位数 $a, b$，对任意给定 $alpha$ 作概率陈述 $P r{a < z < b} = 1 - alpha$；例如 $alpha = 0.05$ 时 $P r{-1.96 <= z <= 1.96} approx 0.95$。令 $P r{-z_(alpha/2) <= z <= z_(alpha/2)} = 1 - alpha$，其中 $z_(alpha/2)$ 满足 $P r(z > z_(alpha/2)) = alpha/2$。以下不等式数学等价，故相应区间的概率相等：
#ceq($ -z_(alpha/2) <= z <= z_(alpha/2) &<=> -z_(alpha/2) <= sqrt(n)/sigma (overline(x) - mu) <= z_(alpha/2) \
    &<=> mu - z_(alpha/2) sigma/sqrt(n) <= overline(x) <= mu + z_(alpha/2) sigma/sqrt(n) \
    &<=> overline(x) - z_(alpha/2) sigma/sqrt(n) <= mu <= overline(x) + z_(alpha/2) sigma/sqrt(n). quad "(i)" $)
因此
#ceq($ P r{mu - z_(alpha/2) sigma/sqrt(n) <= overline(x) <= mu + z_(alpha/2) sigma/sqrt(n)} = 1 - alpha quad "(ii)" $)
#ceq($ <=> P r{overline(x) - z_(alpha/2) sigma/sqrt(n) <= mu <= overline(x) + z_(alpha/2) sigma/sqrt(n)} = 1 - alpha. quad "(iii)" $)
注意 "(ii)" 是关于随机变量的概率陈述，而 "(iii)" 不是通常的概率陈述：在 "(iii)" 中区间 $[overline(x) - z_(alpha/2) sigma/sqrt(n), overline(x) + z_(alpha/2) sigma/sqrt(n)]$ 是随机的，$mu$ 是常数。可解释为随机区间以概率 $1 - alpha$ 覆盖参数 $mu$，即我们有 $100(1 - alpha)%$ 信心该随机区间覆盖未知参数 $mu$；该随机区间是区间估计量，其观测值是 $mu$ 的区间估计。能构造这样的区间，是因为 $z$ 的分布不含参数，从而可对 $mu$ 作概率陈述。

一般地，若 $u = u(x_1, dots, x_n, theta)$ 是样本值与参数 $theta$（可为参数向量）的函数，且 $u$ 的分布不含任何参数，则称该量为枢轴量。由于枢轴量分布不含参数，可对任意给定 $alpha$ 找到 $a, b$ 使 $P r{a <= u <= b} = 1 - alpha$。若能把 $a <= u <= b$ 化为数学等价形式 $u_1 <= theta <= u_2$，使 $P r{u_1 <= theta <= u_2} = 1 - alpha$，则 $[u_1, u_2]$ 称为 $theta$ 的 $100(1 - alpha)%$ 置信区间或区间估计，$u_1, u_2$ 分别称为置信下限与置信上限，$1 - alpha$ 称为置信系数。更多区间估计与置信区间构造见 Mathai 与 Haubold (2017b)。

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.7]

#numlist((
  [求实 2 型 beta 总体参数 $(alpha, beta)$ 的矩估计量。假定有容量为 $n$ 的简单随机样本。],
  [对实 (1) 参数为 $theta$ 的指数总体；(2) 参数为 $lambda$ 的 Poisson 总体，用矩法与极大似然法求参数的估计/估计量。假定有容量为 $n$ 的简单随机样本。],
  [设 $x_1, dots, x_n$ 是来自点 Bernoulli 总体 $f_2  (x) = p^x (1 - p)^(1 - x)$，$x = 0, 1$，$0 < p < 1$，其他处为零的容量为 $n$ 的简单随机样本。求 $p$ 的 MLE 与矩估计。〔注：对基于 Bernoulli 试验的所有总体（如二项总体、几何总体、负二项总体），$p$ 的这些估计相同。〕],
  [若可能，求实广义 gamma 总体 $f_3  (x) = c x^(alpha - 1) e^(-b x^delta)$，$alpha > 0$，$b > 0$，$delta > 0$，$x >= 0$，其他处为零（$c$ 为规范化常数）参数的矩估计。],
  [若可能，求实均匀总体 $f_4  (x) = 1/(b - a)$，$b > a$，$a <= x < b$，其他处为零中参数 $a, b$ 的 MLE。若 $a < x < b$，MLE 是什么？这两种情形矩估计是什么？],
  [若 $lambda$ 的先验密度为已知参数 $(alpha, beta)$ 的 gamma 密度，构造 Poisson 概率律中参数 $lambda$ 的 Bayes 估计/估计量。],
  [选取适当枢轴量，构造 (1) Poisson 参数 $lambda$；(2) 指数参数 $theta$；(3) 正态参数 $sigma^2$；(4) 均匀密度 $f (x) = 1/theta$，$0 <= x <= theta$（其他处为零）中 $theta$ 的 95% 置信区间。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1993): *A Handbook of Generalized Special Functions for Statistical and Physical Sciences*, Oxford University Press, Oxford.]
  #refitem(2)[A. M. Mathai (1999): *Introduction to Geometrical Probability: Distributional Aspects and Applications*, Gordon and Breach, Amsterdam.]
  #refitem(3)[A. M. Mathai (2005): A pathway to matrix-variate gamma and normal densities, *Linear Algebra and its Applications*, 410, 198–216.]
  #refitem(4)[A. M. Mathai (2013): Fractional integral operators in the complex matrix-variate case, *Linear Algebra and its Applications*, 439, 2901–2913.]
  #refitem(5)[A. M. Mathai (2014): Fractional integral operators involving many matrix variables, *Linear Algebra and its Applications*, 446, 196–215.]
  #refitem(6)[A. M. Mathai (2015): Fractional partialerential operators in the complex matrix-variate case, *Linear Algebra and its Applications*, 478, 200–217.]
  #refitem(7)[A. M. Mathai and Hans J. Haubold (1988): *Modern Problems in Nuclear and Neutrino Astrophysics*, Akademie-Verlag, Berlin.]
  #refitem(8)[A. M. Mathai and Hans J. Haubold (2017a): *Linear Algebra: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(9)[A. M. Mathai and Hans J. Haubold (2017b): *Probability and Statistics: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(10)[A. M. Mathai and Hans J. Haubold (2018): *Erdélyi–Kober Fractional Calculus from a Statistical Perspective, Inspired by Solar Neutrino Physics*, Springer Briefs in Mathematical Physics 31, Springer Nature, Singapore.]
  #refitem(11)[A. M. Mathai and Hans J. Haubold (2020): Mathematical aspects of Krätsel integral and Krätsel transform, *Mathematics*, 8(526); doi:10.3390/math8040526.]
  #refitem(12)[A. M. Mathai and Serge B. Provost (1992): *Quadratic Forms in Random Variables: Theory and Applications*, Marcel Dekker, New York.]
  #refitem(13)[A. M. Mathai and Serge B. Provost (2006): On $q$-logistic and related distributions, *IEEE Transactions on Reliability*, 55(2), 237–244.]
  #refitem(14)[A. M. Mathai and R. K. Saxena (1973): *Generalized Hypergeometric Functions*, Springer Lecture Notes No. 348, Heidelberg.]
  #refitem(15)[A. M. Mathai and R. K. Saxena (1978): *The $H$-function with Applications in Statistics and Other Disciplines*, Wiley Halsted, New York.]
  #refitem(16)[A. M. Mathai, R. K. Saxena and Hans J. Haubold (2010): *The $H$-function: Theory and Applications*, Springer, New York.]
]
