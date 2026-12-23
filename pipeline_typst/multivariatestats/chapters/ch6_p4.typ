#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.5　球形检验：给定 $N_p (mu, Sigma)$ 样本时检验 $H_o : Sigma = sigma^2 I$]

当协方差矩阵 $Sigma = sigma^2 I$，其中 $sigma^2 > 0$ 为实标量时，代表非奇异 $N_p (mu, Sigma)$ 分布特定等密度轮廓的椭球 $(X - mu)' Sigma^(-1) (X - mu) = c > 0$ 变为由方程 $1/sigma^2 (X - mu)'(X - mu) = c$ 或 $1/sigma^2 ((x_1 - mu_1)^2 + dots.c + (x_p - mu_p)^2) = c > 0$ 定义的球面，其中心位于点 $mu$；该检验因此得名球形检验。给定容量 $n$ 的 $N_p (mu, Sigma)$ 样本，似然函数在整个参数空间中的最大值为
#ceq($ sup_Omega L = (n^(n p/2) e^(-n p/2))/((2 pi)^(n p/2) |S|^(n/2)), $)
如前所建立。然而在原假设 $H_o : Sigma = sigma^2 I$ 下，$"tr"(Sigma^(-1) S) = (sigma^2)^(-1) ("tr"(S))$ 且 $|Sigma| = (sigma^2)^p$。因此若令 $theta = sigma^2$ 并将 $hat(mu) = overline(X)$ 代入 $L$，则在 $H_o$ 下对数似然函数为 $ln L_omega = -n p/2 ln(2 pi) - n p/2 ln theta - 1/(2 theta) "tr"(S)$。对该函数关于 $theta$ 求导并令结果为零，得到 $theta$ 的如下估计量：
#eqn("6.5.1", $ hat(theta) = hat(sigma)^2 = ("tr"(S))/(n p). $)
相应地，$H_o$ 下似然函数的最大值为
#ceq($ max_omega L = (n^(n p/2) e^(-n p/2))/((2 pi)^(n p/2) [("tr"(S))/p]^(n p/2)). $)
于是检验
#ceq($ H_o : Sigma = sigma^2 I, quad sigma^2 > 0 "（未知）" $)
的 $lambda$ 准则为
#eqn("6.5.2", $ lambda = frac(sup_omega L, sup_Omega L) = frac(|S|^(n/2), [("tr"(S))/p]^(n p/2)). $)

在复 Gaussian 情形中，$tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma = Sigma^* > O$，其中星号表示共轭转置，$tilde(X)_j = X_(j 1) + i X_(j 2)$，$X_(j 1)$ 与 $X_(j 2)$ 为实 $p times 1$ 向量，$i = sqrt(-1)$。此时与 $tilde(X)_j$ 相联系的协方差矩阵定义为
#ceq($ "Cov"(tilde(X)_j) = EE[(tilde(X)_j - tilde(mu))(tilde(X)_j - tilde(mu))^*] = EE[(X_(j 1) - mu^((1))) + i (X_(j 2) - mu^((2)))][(X_(j 1) - mu^((1))) - i (X_(j 2) - mu^((2)))]' $)
#ceq($ = Sigma_11 + Sigma_22 + i (Sigma_21 - Sigma_12) equiv Sigma, quad "其中" mu = mu^((1)) + i mu^((2)), $)
其中假设 $Sigma$ 为 Hermitian 正定，$Sigma_11 = "Cov"(X_(j 1))$，$Sigma_22 = "Cov"(X_(j 2))$，$Sigma_12 = "Cov"(X_(j 1), X_(j 2))$，$Sigma_21 = "Cov"(X_(j 2), X_(j 1))$。因此复 Gaussian 情形的球形假设为 $Sigma = sigma^2 I$，其中 $sigma$ 为实正数。则在原假设 $tilde(H)_o : Sigma = sigma^2 I$ 下，Hermitian 型 $tilde(Y)^* Sigma tilde(Y) = c > 0$（其中 $c$ 为实正数）变为 $sigma^2 tilde(Y)^* tilde(Y) = c => |tilde(y)_1|^2 + dots.c + |tilde(y)_p|^2 = c/sigma^2 > 0$，它在复空间中定义一个球面，其中 $|tilde(y)_j|$ 表示 $tilde(y)_j$ 的绝对值或模。若 $tilde(y)_j = y_(j 1) + i y_(j 2)$，$i = sqrt(-1)$，$y_(j 1), y_(j 2)$ 为实数，则 $|tilde(y)_j|^2 = y_(j 1)^2 + y_(j 2)^2$。

实 Gaussian 情形中样本值的联合密度如下：
#ceq($ L = product_(j=1)^n e^(-1/2 (X_j - mu)' Sigma^(-1) (X_j - mu))/((2 pi)^(p/2) |Sigma|^(1/2)) = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1) (overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)), $)
其中 $overline(X) = 1/n (X_1 + dots.c + X_n)$，$X_j$，$j = 1, dots, n$ 是 iid $N_p (mu, Sigma)$，$Sigma > O$。我们已经导出 $L$ 在整个参数空间中的最大值，在实情形中为
#eqn("6.5.3", $ sup_Omega L = (e^(-n p/2) n^(n p/2))/((2 pi)^(n p/2) |S|^(n/2)), $)
其中 $S$ 为样本乘积和矩阵。在 $H_o$ 下，$|Sigma|^(n/2) = (sigma^2)^(n p/2)$ 且 $"tr"(Sigma^(-1) S) = 1/sigma^2 (s_11 + dots.c + s_(p p)) = 1/sigma^2 "tr"(S)$。因此 $sigma^2$ 的极大似然估计为 $1/(n p) "tr"(S)$。相应地，在实情形中 $lambda$ 准则为
#eqn("6.5.4", $ lambda = |S|^(n/2) / (("tr"(S))/p)^(n p/2) => u_1 = lambda^(2/n) = (p^p |S|)/(["tr"(S)]^p), $)
有趣的是，$(u_1)^(1/p)$ 是 $S$ 的特征值的几何平均与其算术平均之比。复域中结构保持不变，只是 $det(S)$ 换为绝对值 $|det(tilde(S))|$，从而
#eqn("6.5a.1", $ tilde(u)_1 = (p^p |det(tilde(S))|)/(["tr"(tilde(S))]^p). $)

对任意 $h$，实情形中 $u_1$ 的 $h$ 阶矩可通过对 $S$ 的密度积分得到；如 5.5 与 5.5a 节所解释，$S$ 的密度是自由度为 $n - 1 = m$、参数矩阵为 $Sigma > O$ 的 Wishart 密度。然而当原假设 $H_o$ 成立时，$Sigma = sigma^2 I_p$，因此实情形中的 $h$ 阶矩为
#ceq($ EE[u_1^h | H_o] = (p^(p h))/(2^(m p/2) Gamma_p (m/2) (sigma^2)^(m p/2)) integral_(S > O) |S|^(m/2 + h - (p + 1)/2) e^(-1/(2 sigma^2) "tr"(S)) ("tr"(S))^(-p h) d S. quad "(i)" $)
为计算该积分，我们将 $["tr"(S)]^(-p h)$ 替换为等价的积分：
#ceq($ ["tr"(S)]^(-p h) = 1/Gamma(p h) integral_0^infinity x^(p h - 1) e^(-x ("tr"(S))) d x, quad "Re"(h) > 0. quad "(ii)" $)
然后将 (ii) 代入 (i)，指数变为 $-1/(2 sigma^2)(1 + 2 sigma^2 x) ("tr"(S))$。现令 $S_1 = 1/(2 sigma^2)(1 + 2 sigma^2 x) S => d S = (2 sigma^2)^(p(p + 1)/2) (1 + 2 sigma^2 x)^(-p(p + 1)/2) d S_1$，我们得到
#ceq($ EE[u_1^h | H_o] = (2 sigma^2)^(p h)/(Gamma_p (m/2)) (p^(p h))/(Gamma(p h)) integral_0^infinity x^(p h - 1) (1 + 2 sigma^2 x)^(-(m/2 + h) p) d x times integral_(S_1 > O) |S_1|^(m/2 + h - (p + 1)/2) e^(-"tr"(S_1)) d S_1 $)
#ceq($ = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) (p^(p h))/(Gamma(p h)) integral_0^infinity y^(p h - 1) (1 + y)^(-(m/2 + h) p) d y, quad y = 2 sigma^2 x $)
#eqn("6.5.5", $ = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) p^(p h) (Gamma((m p)/2))/(Gamma((m p)/2 + p h)), quad "Re"(h) > 0, m = n - 1. $)
复情形中相应的 $h$ 阶矩为
#eqn("6.5a.2", $ EE[tilde(u)_1^h | H_o] = (Gamma_tilde_p (m + h))/(Gamma_tilde_p (m)) p^(p h) (Gamma_tilde((m p)))/(Gamma_tilde((m p) + p h)), quad "Re"(h) > 0, m = n - 1. $)

利用 gamma 函数的乘法公式，可将实 gamma 函数 $Gamma(m z)$ 展开如下：
#eqn("6.5.6", $ Gamma(m z) = (2 pi)^((1 - m)/2) m^(m z - 1/2) Gamma(z) Gamma(z + 1/m) dots.c Gamma(z + (m - 1)/m), quad m = 1, 2, dots.c, $)
而对 $m = 2$，有倍元公式
#eqn("6.5.7", $ Gamma(2 z) = pi^(-1/2) 2^(2 z - 1) Gamma(z) Gamma(z + 1/2). $)
于是应用 (6.5.6)，
#ceq($ (p^(p h) Gamma((m p)/2))/(Gamma((m p)/2 + p h)) = (Gamma(m/2))/(Gamma(m/2 + h)) product_(j=1)^(p - 1) (Gamma(m/2 + j/p))/(Gamma(m/2 + h + j/p)). quad "(iii)" $)
此外，由实矩阵变量 gamma 函数的定义可得
#ceq($ (Gamma_p (m/2 + h))/(Gamma_p (m/2)) = product_(j=1)^p (Gamma(m/2 - (j - 1)/2 + h))/(Gamma(m/2 - (j - 1)/2)). quad "(iv)" $)
将 (iii) 乘以 (iv) 时消去 $Gamma(m/2 + h) / Gamma(m/2)$，剩下
#eqn("6.5.8", $ EE[u_1^h | H_o] = {product_(j=1)^(p - 1) (Gamma(m/2 + j/p))/(Gamma(m/2 - j/2))} {product_(j=1)^(p - 1) (Gamma(m/2 - j/2 + h))/(Gamma(m/2 + j/p + h))}, quad m = n - 1. $)
复情形中相应的 $h$ 阶矩为
#eqn("6.5a.3", $ EE[tilde(u)_1^h | H_o] = {product_(j=1)^(p - 1) (Gamma_tilde(m + j/p))/(Gamma_tilde(m - j))} {product_(j=1)^(p - 1) (Gamma_tilde(m - j + h))/(Gamma_tilde(m + j/p + h))}, quad m = n - 1. $)
当 $h = s - 1$ 时，可把 $EE[u_1^(s - 1) | H_o]$ 视为实情形中 $u_1$ 密度的 Mellin 变换。将此密度记为 $f_(u_1) (u_1)$，它可以用 $G$ 函数表示如下：
#eqn("6.5.9", $ f_(u_1) (u_1 | H_o) = c_1 G_(p - 1, p - 1)^(p - 1, 0) (u_1 | mat(m/2 + j/p - 1, j = 1, dots, p - 1; m/2 - j/2 - 1, j = 1, dots, p - 1)), quad 0 <= u_1 <= 1, $)
且在其余处 $f_(u_1) (u_1 | H_o) = 0$，其中
#ceq($ c_1 = product_(j=1)^(p - 1) (Gamma(m/2 + j/p))/(Gamma(m/2 - j/2)), $)
复情形中相应的密度如下：
#eqn("6.5a.4", $ tilde(f)_(tilde(u)_1 | H_o) (tilde(u)_1) = tilde(c)_1 tilde(G)_(p - 1, p - 1)^(p - 1, 0) (tilde(u)_1 | mat(m + j/p - 1, j = 1, dots, p - 1; m - j - 1, j = 1, dots, p - 1)), quad 0 <= |tilde(u)_2| <= 1, $)
且在其余处 $tilde(f)_(tilde(u)_1) (tilde(u)_1) = 0$，其中 $tilde(G)$ 是参数与 (6.5.9) 中不同的实 $G$ 函数，且
#ceq($ tilde(c)_1 = product_(j=1)^(p - 1) (Gamma_tilde(m + j/p))/(Gamma_tilde(m - j)). $)
关于一般参数 $G$ 函数的可计算级数表示，读者可参考 Mathai (1970a, 1993)。注意到实情形中的 $u_1$ 在结构上是 $p - 1$ 个相互独立分布的实标量 1 型 beta 随机变量的乘积，参数为 $(alpha_j = m/2 - j/2, beta_j = j/2 + j/p)$，$j = 1, dots, p - 1$。复情形中，$tilde(u)_1$ 在结构上是 $p - 1$ 个相互独立分布的实标量 1 型 beta 随机变量的乘积，参数为 $(alpha_j = m - j, beta_j = j + j/p)$，$j = 1, dots, p - 1$。这一观察表述为如下结果。

#thm("6.5.1")[考虑检验假设 $H_o : Sigma = sigma^2 I$ 的球形检验统计量，其中 $sigma^2 > 0$ 为未知实标量。设 $u_1$ 与相应的复量 $tilde(u)_1$ 分别如 (6.5.4) 与 (6.5a.1) 所定义。则在实情形中，$u_1$ 在结构上是 $p - 1$ 个独立分布的实标量 1 型 beta 随机变量的乘积，参数为 $(alpha_j = m/2 - j/2, beta_j = j/2 + j/p)$，$j = 1, dots, p - 1$；在复情形中，$tilde(u)_1$ 在结构上是 $p - 1$ 个独立分布的实标量 1 型 beta 随机变量的乘积，参数为 $(alpha_j = m - j, beta_j = j + j/p)$，$j = 1, dots, p - 1$，其中 $m = n - 1$，$n$ 为样本容量。]

对某些特殊情形，可将 (6.5.9) 与 (6.5a.4) 用已知初等函数表示。现考虑其中一些情形。

#heading(level: 4, outlined: true, bookmarked: true)[实情形：$p = 2$]
在实情形中，对 $p = 2$，
#ceq($ EE[u_1^h | H_o] = (Gamma(m/2 + 1/2))/(Gamma(m/2 - 1/2)) (Gamma(m/2 - 1/2 + h))/(Gamma(m/2 + 1/2 + h)) = (m/2 - 1/2)/(m/2 - 1/2 + h). $)
这意味着 $u_1$ 是参数为 $(alpha = m/2 - 1/2, beta = 1)$ 的实 1 型 beta 变量。复情形中相应的结果为：$tilde(u)_1$ 是参数为 $(alpha = m - 1, beta = 1)$ 的实 1 型 beta 变量。

#heading(level: 4, outlined: true, bookmarked: true)[实情形：$p = 3$]
在实情形中
#ceq($ EE[u_1^h | H_o] = (Gamma(m/2 + 1/3) Gamma(m/2 + 2/3))/(Gamma(m/2 - 1/2) Gamma(m/2 - 1)) (Gamma(m/2 - 1/2 + h) Gamma(m/2 - 1 + h))/(Gamma(m/2 + 1/3 + h) Gamma(m/2 + 2/3 + h)), $)
因此 $u_1$ 等价于两个独立分布的实 1 型 beta 随机变量的乘积，参数为 $(alpha_j, beta_j) = (m/2 - j/2, j/2 + j/3)$，$j = 1, 2$。该密度可通过将 $h = s - 1$ 时的 $EE[u_1^h | H_o]$ 视为 $u_1$ 密度的 Mellin 变换来获得。然后取 Mellin 逆变换即可得到密度。因此，再次将其记为 $f_(u_1) (u_1)$，我们有
#ceq($ f_(u_1) (u_1 | H_o) = c_3 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) phi_3 (s) d s, quad c > 1/2 $)
#ceq($ = c_3 (sum_(nu = 0)^infinity R_nu + sum_(nu = 0)^infinity R'_nu), $)
#ceq($ c_3 = (Gamma(m/2 + 1/3) Gamma(m/2 + 2/3))/(Gamma(m/2 - 1/2) Gamma(m/2 - 1)), $)
#ceq($ phi_3 (s) = (Gamma(m/2 - 1/2 - 1 + s) Gamma(m/2 - 1 - 1 + s))/(Gamma(m/2 + 1/3 - 1 + s) Gamma(m/2 + 2/3 - 1 + s)) u_1^(-s), $)
其中 $R_nu$ 是 integrand $phi_3 (s)$ 在 $Gamma(m/2 - 3/2 + s)$ 的极点处的留数，$R'_nu$ 是 $phi_3 (s)$ 在 $Gamma(m/2 - 2 + s)$ 的极点处的留数。令 $s_1 = m/2 - 3/2 + s$，
#ceq($ R_nu = lim_(s -> -nu + 3/2 - m/2) phi_3 (s) = lim_(s_1 -> -nu) [(s_1 + nu) u_1^(m/2 - 3/2) (Gamma(s_1) Gamma(-1/2 + s_1) u_1^(-s_1))/(Gamma(1/3 + 1/2 + s_1) Gamma(2/3 + 1/2 + s_1))] $)
#ceq($ = u_1^(m/2 - 3/2) ((-1)^nu)/(nu!) (Gamma(-1/2 - nu))/(Gamma(1/3 + 1/2 - nu) Gamma(2/3 + 1/2 - nu)) u_1^nu. $)
我们可以利用如下公式将 gamma 函数自变量中的负 $nu$ 替换为正 $nu$：
#eqn("6.5.10", $ Gamma(a - nu) = ((-1)^nu Gamma(a))/((-a + 1)_nu), quad a != 1, 2, dots.c, nu = 0, 1, dots.c, $)
其中例如 $(b)_nu$ 是 Pochhammer 符号
#eqn("6.5.11", $ (b)_nu = b(b + 1) dots.c (b + nu - 1), quad b != 0, (b)_0 = 1, $)
于是
#ceq($ Gamma(-1/2 - nu) = ((-1)^nu Gamma(-1/2))/((3/2)_nu), quad Gamma(1/3 + 1/2 - nu) = ((-1)^nu Gamma(1/3 + 1/2))/((-1/3 + 1/2)_nu), $)
#ceq($ Gamma(2/3 + 1/2 - nu) = ((-1)^nu Gamma(2/3 + 1/2))/((-2/3 + 1/2)_nu). $)
留数之和于是成为
#ceq($ sum_(nu = 0)^infinity R_nu = (Gamma(-1/2))/(Gamma(1/3 + 1/2) Gamma(2/3 + 1/2)) u_1^(m/2 - 3/2) {}_2 F_1 (-1/3 + 1/2, -2/3 + 1/2; 3/2; u_1), quad 0 <= u_1 <= 1. $)
类似地可以证明
#ceq($ sum_(nu = 0)^infinity R'_nu = (Gamma(1/2))/(Gamma(1/3 + 1) Gamma(2/3 + 1)) u_1^(m/2 - 2) {}_2 F_1 (-1/3, -2/3; 1/2; u_1), quad 0 <= u_1 <= 1. $)
相应地，$p = 3$ 时 $u_1$ 的密度如下：
#eqn("6.5.12", $ &f_1 (u_1 | H_o) \
    &= c_3 { (Gamma(-1/2))/(Gamma(5/6) Gamma(7/6)) u_1^(m/2 - 3/2) {}_2 F_1 (1/6, -1/6; 3/2; u_1) + (Gamma(1/2))/(Gamma(4/3) Gamma(5/3)) u_1^(m/2 - 2) {}_2 F_1 (-1/3, -2/3; 1/2; u_1) }, \
    &quad 0 <= u_1 <= 1, $)
且在其他处 $f_(u_1) (u_1 | H_o) = 0$。

#heading(level: 4, outlined: true, bookmarked: true)[实情形：$p = 4$]
此情形下，
#ceq($ EE[u_1^h | H_o] = c_4 (Gamma(m/2 - 3/2 + s) Gamma(m/2 - 2 + s) Gamma(m/2 - 5/2 + s))/(Gamma(m/2 - 3/4 + s) Gamma(m/2 - 2/4 + s) Gamma(m/2 - 1/4 + s)), $)
其中 $c_4$ 为规范常数。然而注意到
#ceq($ (Gamma(m/2 - 3/2 + s))/(Gamma(m/2 - 1/2 + s)) = 1/(m/2 - 3/2 + s), $)
在 $s = -m/2 + 3/2$ 处有一个极点。$Gamma(m/2 - 5/2 + s)$ 的极点在 $s = -m/2 + 5/2 - nu$，$nu = 0, 1, dots.c$ 处，因此在 $nu = 1$ 时该极点与前述极点重合，在 $s = -m/2 + 3/2$ 处有一个二阶极点。被积函数的其他极点均为单极点，即一阶极点。二阶极点会引入对数函数。由于 $p >= 4$ 的所有情形都会引入高阶极点，此处不讨论。$G_(m, m)^(m, 0) (dot)$ 型 $G$ 函数的一般展开见 Mathai (1970a, 1993)。在复情形中，从 $p >= 3$ 起就会出现高阶极点，因此密度只能用对数、psi 与 zeta 函数表示；故不再考虑。注意到即使在 $p >= 3$ 时密度只能用对数、psi 与 zeta 函数表示，$tilde(u)_1$ 仍对应于独立分布的实 1 型 beta 随机变量的乘积。一般情形中 $lambda$ 准则的零与非零密度由第一作者导出，零分布下的一些结果还可见于 Mathai 与 Saxena (1973)。若干研究者对球形检验与多样本球形检验的各个方面作出了贡献；关于第一作者的一些贡献，读者可参考 Mathai 与 Rathie (1970) 以及 Mathai (1977, 1984, 1986)。

(6.5.8) 与 (6.5a.3) 中出现的这类 gamma 乘积在考虑实或复 Gaussian 或某些其他类型分布的参数的各种检验时经常出现。以独立分布的实标量 1 型 beta 随机变量的乘积形式出现的结构表示在许多情形中都会出现。因此下面导出一个关于此类 1 型 beta 随机变量乘积的 $h$ 阶矩的一般渐近结果，并表述为如下结果。

#thm("6.5.2")[设 $u$ 为实标量随机变量，其 $h$ 阶矩具有形式
#eqn("6.5.13", $ EE[u^h] = (Gamma_p (alpha + alpha h + gamma))/(Gamma_p (alpha + gamma)) (Gamma_p (alpha + gamma + delta))/(Gamma_p (alpha + alpha h + gamma + delta)), $)
其中 $Gamma_p (dot)$ 是 $p times p$ 实正定矩阵上的实矩阵变量 gamma 函数，$alpha$ 为实数，$gamma$ 有界，$delta$ 为实数，$0 < delta < infinity$，$h$ 任意。则当 $alpha -> infinity$ 时，$-2 ln u -> chi_(2 p delta)^2$，即自由度为 $2 p delta$ 的实卡方随机变量，也就是参数为 $(alpha = p delta, beta = 2)$ 的实 gamma 随机变量。]

#sol[*证明：* 展开实矩阵变量 gamma 函数，我们有
#ceq($ (Gamma_p (alpha + gamma + delta))/(Gamma_p (alpha + gamma)) = product_(j = 1)^p (Gamma(alpha + gamma + delta - (j - 1)/2))/(Gamma(alpha + gamma - (j - 1)/2)). quad "(i)" $)
#ceq($ (Gamma_p (alpha (1 + h) + gamma))/(Gamma_p (alpha (1 + h) + gamma + delta)) = product_(j = 1)^p (Gamma(alpha (1 + h) + gamma - (j - 1)/2))/(Gamma(alpha (1 + h) + gamma + delta - (j - 1)/2)). quad "(ii)" $)
考虑 gamma 函数的如下形式的 Stirling 渐近近似公式：
#eqn("6.5.14", $ Gamma(z + eta) approx sqrt(2 pi) z^(z + eta - 1/2) e^(-z) quad (|z| -> infinity, eta "有界"). $)
将上述渐近公式应用于 (i) 与 (ii) 中出现的 gamma 函数，当 $alpha -> infinity$ 时，有
#ceq($ product_(j = 1)^p (Gamma(alpha + gamma + delta - (j - 1)/2))/(Gamma(alpha + gamma - (j - 1)/2)) -> alpha^(p delta) $)
以及
#ceq($ product_(j = 1)^p (Gamma(alpha (1 + h) + gamma - (j - 1)/2))/(Gamma(alpha (1 + h) + gamma + delta - (j - 1)/2)) -> [alpha (1 + h)]^(-p delta), quad "(iii)" $)
于是
#ceq($ EE[u^h] -> (1 + h)^(-p delta). quad "(iv)" $)
注意到 $EE[u^h] = EE[e^(h ln u)] -> (1 + h)^(-p delta)$，可见当 $1 + h > 0$ 时 $ln u$ 具有 mgf $(1 + h)^(-p delta)$，或者当 $1 - 2 h > 0$ 时 $-2 ln u$ 具有 mgf $(1 - 2 h)^(-p delta)$；若 $2 p delta$ 为正整数，这恰好是自由度为 $2 p delta$ 的实标量卡方变量的 mgf，或为参数 $(alpha = p delta, beta = 2)$ 的实 gamma 变量的 mgf。因此得如下结果。]

#cor("6.5.1")[考虑比定理 6.5.2 稍一般的情形。设 $u$ 的 $h$ 阶矩具有形式
#eqn("6.5.15", $ EE[u^h] = {product_(j = 1)^p (Gamma(alpha (1 + h) + gamma_j))/(Gamma(alpha + gamma_j))} {product_(j = 1)^p (Gamma(alpha + gamma_j + delta_j))/(Gamma(alpha (1 + h) + gamma_j + delta_j))}. $)
则当 $alpha -> infinity$ 时，$EE[u^h] -> (1 + h)^(-(delta_1 + dots.c + delta_p))$，这意味着只要 $2 (delta_1 + dots.c + delta_p)$ 为正整数，就有 $-2 ln u -> chi_(2(delta_1 + dots.c + delta_p))^2$；等价地，$-2 ln u$ 趋于参数为 $(alpha = delta_1 + dots.c + delta_p, beta = 2)$ 的实 gamma 变量。]

根据定理 6.5.2 考察球形检验统计量的渐近分布。由 (6.5.4) 可见，$lambda^h = u_1^(n h/2)$。因此在 (6.5.8) 中以 $2 h$ 替换 $h$（$m = n - 1$），我们有
#eqn("6.5.16", $ EE[lambda^h | H_o] = {product_(j = 1)^(p - 1) (Gamma((n - 1)/2 + j/p))/(Gamma((n - 1)/2 - j/2))} {product_(j = 1)^(p - 1) (Gamma(n/2 (1 + h) - 1/2 - j/2))/(Gamma(n/2 (1 + h) - 1/2 + j/p))}. $)
于是由推论 6.5.1，$-2 ln lambda -> chi_(2 sum_(j = 1)^(p - 1) (j/2 + j/p))^2$，即自由度为 $2 sum_(j = 1)^(p - 1) (j/2 + j/p) = p(p - 1)/2 + (p - 1) = ((p - 1)(p + 2))/2$ 的卡方随机变量。因此得如下结果。

#thm("6.5.3")[考虑检验球形假设的 $lambda$ 准则。则在原假设下，当样本容量 $n -> infinity$ 时，$-2 ln lambda -> chi_(((p - 1)(p + 2))/2)^2$。在复情形中，当 $n -> infinity$ 时，$-2 ln lambda -> chi_((p - 1)(p + 1))^2$，即自由度为 $2[p(p - 1)/2 + (p - 1)/2] = p(p - 1) + (p - 1) = (p - 1)(p + 1)$ 的实标量卡方变量。]

#note("6.5.1")[我们注意到实标量情形中实卡方变量的自由度为 $((p - 1)(p + 2))/2$，它也等于原假设所约束的参数个数。确实，当 $Sigma = sigma^2 I$ 时，$sigma_(i j) = 0$，$i != j$，产生 $p(p - 1)/2$ 个约束；又由于 $sigma^2$ 未知，要求对角元满足 $sigma_11 = dots.c = sigma_(p p)$ 产生额外 $p - 1$ 个约束，总共施加 $((p - 1)(p + 2))/2$ 个约束。因此渐近卡方变量的自由度对应于 $H_o$ 施加的约束个数，这实际上是一个一般结果。]

#heading(level: 2, outlined: true, bookmarked: true)[6.6　检验协方差矩阵为对角矩阵]

考虑原假设：$p$ 元实正态分布的非奇异协方差矩阵 $Sigma$ 为对角矩阵，即
#ceq($ H_o : Sigma = "diag"(sigma_11, dots, sigma_(p p)). $)
由于假设总体服从正态分布，这意味着 $p$ 元 Gaussian 向量的各分量是相互独立的一元正态随机变量，其方差分别为 $sigma_(j j)$，$j = 1, dots, p$。考虑来自非奇异 $N_p (mu, Sigma)$ 总体、容量为 $n$ 的简单随机样本，或等价地，设 $X_1, dots, X_n$ 独立分布为 $N_p (mu, Sigma)$ 向量，$Sigma > 0$。在 $H_o$ 下，$sigma_(j j)$ 由其 MLE 估计，即 $hat(sigma)_(j j) = 1/n s_(j j)$，其中 $s_(j j)$ 是样本乘积和矩阵 $S = (s_(i j))$ 的第 $j$ 个对角元。则原假设下似然函数的最大值为
#ceq($ max_(H_o) L = product_(j = 1)^p max_(H_o) L_j = (n^(n p/2) e^(-n p/2))/((2 pi)^(n p/2) product_(j = 1)^p [s_(j j)]^(n/2)), $)
其中似然函数是联合密度在样本观测值处的取值。注意整体最大值或整个参数空间中的最大值与 (6.1.1) 中所给相同。因此 $lambda$ 准则由
#eqn("6.6.1", $ lambda = frac(sup_omega L, sup_Omega L) = frac(|S|^(n/2), product_(j = 1)^p s_(j j)^(n/2)) => u_2 = lambda^(2/n) = |S|/(product_(j = 1)^p s_(j j)) $)
给出，其中 $S ~ W_p (m, Sigma)$，$Sigma > O$，$m = n - 1$，$n$ 为样本容量。在 $H_o$ 下，$Sigma = "diag"(sigma_11, dots, sigma_(p p))$。于是对任意 $h$，$u_2$ 的 $h$ 阶矩可由对 $S$ 的密度取 $lambda^(2/n)$ 的期望得到，即
#eqn("6.6.2", $ EE[u_2^h | H_o] = integral_(S > O) |S|^(m/2 + h - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S)) (product_(j = 1)^p s_(j j))^(-h)/(2^(m p/2) |Sigma|^(m/2) Gamma_p (m/2)) d S, $)
其中在 $H_o$ 下 $|Sigma| = sigma_11 dots.c sigma_(p p)$。如 6.1.1 节所做的那样，我们可以将 $s_(j j)^(-h)$ 替换为等价积分：
#ceq($ s_(j j)^(-h) = 1/Gamma(h) integral_0^infinity x_j^(h - 1) e^(-x_j s_(j j)) d x_j, quad "Re"(h) > 0. $)
因此
#ceq($ product_(j = 1)^p s_(j j)^(-h) = 1/([Gamma(h)]^p) integral_0^infinity dots.c integral_0^infinity x_1^(h - 1) dots.c x_p^(h - 1) e^(-"tr"(Y S)) d x_1 and dots.c and d x_p, quad "(i)" $)
其中 $Y = "diag"(x_1, dots, x_p)$，从而 $"tr"(Y S) = x_1 s_11 + dots.c + x_p s_(p p)$。于是 (6.6.2) 可重新表达为
#ceq($ EE[u_2^h | H_o] = (integral_0^infinity dots.c integral_0^infinity x_1^(h - 1) dots.c x_p^(h - 1))/(2^(m p/2) Gamma_p (m/2) (product_(j = 1)^p sigma_(j j))^(m p/2)) integral_(S > O) |S|^(m/2 + h - (p + 1)/2) e^(-1/2 "tr"((Sigma^(-1) + 2 Y) S)) d S $)
#ceq($ = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) integral_0^infinity dots.c integral_0^infinity (x_1^(h - 1) dots.c x_p^(h - 1))/(2^(m p/2) (product_(j = 1)^p sigma_(j j))^(m p/2)) ((Sigma^(-1) + 2 Y)/2)^(-(m/2 + h)) d x_1 and dots.c and d x_p, $)
并注意到在 $H_o$ 下，
#ceq($ ((Sigma^(-1) + 2 Y)/2) = (Sigma^(-1)/2) |I + 2 Sigma Y|, quad "其中" |I + 2 Sigma Y| = (1 + 2 sigma_11 y_1) dots.c (1 + 2 sigma_(p p) y_p), $)
#ceq($ EE[u_2^h | H_o] = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) product_(j = 1)^p 1/Gamma(h) integral_0^infinity y_j^(h - 1) (1 + y_j)^(-(m/2 + h)) d y_j, quad y_j = 2 x_j sigma_(j j) $)
#eqn("6.6.3", $ = (Gamma_p (m/2 + h))/(Gamma_p (m/2)) (Gamma(m/2)/(Gamma(m/2 + h)))^p, quad "Re"(m/2 + h) > (p - 1)/2. $)
因此，
#ceq($ EE[u_2^h | H_o] = (Gamma(m/2)/(Gamma(m/2 + h)))^p product_(j = 1)^p (Gamma(m/2 - (j - 1)/2 + h))/(Gamma(m/2 - (j - 1)/2)) $)
#ceq($ = ([Gamma(m/2)]^(p - 1))/({product_(j = 1)^(p - 1) Gamma(m/2 - j/2)}) ({product_(j = 1)^(p - 1) Gamma(m/2 - j/2 + h)})/([Gamma(m/2 + h)]^(p - 1)). $)
将 $u_2$ 的密度记为 $f_(u_2) (u_2 | H_o)$，取 $h = s - 1$ 即可将其表达为 Mellin 逆变换。于是
#eqn("6.6.4", $ f_(u_2) (u_2 | H_o) = c_(2, p - 1) G_(p - 1, p - 1)^(p - 1, 0) (u_2 | mat(m/2 - 1, dots, m/2 - 1; m/2 - j/2 - 1, j = 1, dots, p - 1)), quad 0 <= u_2 <= 1, $)
且在其余处为零，其中
#ceq($ c_(2, p - 1) = ([Gamma(m/2)]^(p - 1))/({product_(j = 1)^(p - 1) Gamma(m/2 - j/2)}). $)
该密度的一些特殊情形阐述如下。

#heading(level: 4, outlined: true, bookmarked: true)[实与复情形：$p = 2$]
当 $p = 2$ 时，实情形中 $u_2$ 具有参数为 $(alpha = m/2 - 1/2, beta = 1/2)$ 的实 1 型 beta 密度。复情形中，它具有参数为 $(alpha = m - 1, beta = 1)$ 的实 1 型 beta 密度。

#heading(level: 4, outlined: true, bookmarked: true)[实与复情形：$p = 3$]
此情形下，$f_(u_2) (u_2 | H_o)$ 由
#ceq($ f_(u_2) (u_2 | H_o) = c_(2, 2) 1/(2 pi i) integral_(c - i infinity)^(c + i infinity) (Gamma(m/2 - 3/2 + s) Gamma(m/2 - 2 + s))/([Gamma(m/2 - 1 + s)]^2) u_2^(-s) d s $)
给出。被积函数的极点均为单极点。来自 $Gamma(m/2 - 3/2 + s)$ 的极点在 $s = -m/2 + 3/2 - nu$，$nu = 0, 1, dots.c$ 处。留数 $R_nu$ 如下：
#ceq($ R_nu = u_2^(m/2 - 3/2 + nu) ((-1)^nu)/(nu!) (Gamma(-1/2 - nu))/([Gamma(1/2 - nu)]^2) = (Gamma(-1/2))/([Gamma(1/2)]^2) ((1/2)_nu (1/2)_nu (-1)^nu)/((3/2)_nu) (u_2^(m/2 - 3/2 + nu))/(nu!). $)
对留数求和，我们有
#ceq($ sum_(nu = 0)^infinity R_nu = (Gamma(-1/2))/([Gamma(1/2)]^2) u_2^(m/2 - 3/2) {}_2 F_1 (1/2, 1/2; 3/2; u_2), quad 0 <= u_2 <= 1. $)
现在考虑 $Gamma(m/2 - 2 + s)$ 的极点处的留数之和。注意到 $Gamma(m/2 - 2 + s)$ 消去分母中的一个 gamma 函数，即 $Gamma(m/2 - 1 + s) = (m/2 - 2 - s) Gamma(m/2 - 2 + s)$，被积函数变为
#ceq($ (Gamma(m/2 - 3/2 + s) u_2^(-s))/((m/2 - 2 + s) Gamma(m/2 - 1 + s)), $)
在极点 $s = -m/2 + 2$ 处的留数为 $(Gamma(1/2) u_2^(m/2 - 2))/(Gamma(1))$。然后注意到 $Gamma(-1/2) = -2 Gamma(1/2) = -2 sqrt(pi)$，密度如下：
#eqn("6.6.5", $ f_(u_2) (u_2 | H_o) = c_(2, 2) {sqrt(pi) u_2^(m/2 - 2) - 2/sqrt(pi) u_2^(m/2 - 3/2) {}_2 F_1 (1/2, 1/2; 3/2; u_2)}, quad 0 <= u_2 <= 1, $)
且在其余处为零。

在复情形中，被积函数为
#ceq($ (Gamma(m - 2 + s) Gamma(m - 3 + s))/([Gamma(m - 1 + s)]^2) u_2^(-s) = 1/((m - 2 + s)^2 (m - 3 + s)) u_2^(-s), $)
因此在 $s = -m + 3$ 处有一个一阶极点，在 $s = -m + 2$ 处有一个二阶极点。$s = -m + 3$ 处的留数为 $u_2^(m - 3)/(1)^2 = u_2^(m - 3)$，而 $s = -m + 2$ 处的留数由
#ceq($ lim_(s -> -m + 2) partial/(partial s) [(m - 2 + s)^2 1/((m - 2 + s)^2 (m - 3 + s)) u_2^(-s)] = lim_(s -> -m + 2) partial/(partial s) [u_2^(-s)/(m - 3 + s)] $)
给出，所得留数为 $u_2^(m - 2) ln u_2 - u_2^(m - 2)$。因此留数之和为 $u_2^(m - 3) + u_2^(m - 2) ln u_2 - u_2^(m - 2)$，常数部分为
#ceq($ ([Gamma(m)]^2)/(Gamma(m - 1) Gamma(m - 2)) = (m - 1)^2 (m - 2), quad m > 2, $)
从而密度为
#ceq($ f_(u_2) (u_2) = (m - 1)^2 (m - 2) [u_2^(m - 3) + u_2^(m - 2) ln u_2 - u_2^(m - 2)], quad 0 < u_2 <= 1, m >= 3, $)
且在其余处为零。注意当 $u_2 -> 0$ 时，$u_2^(m - 1)/(m - 1) ln u_2$ 的极限为零。通过在 $0 < u_2 <= 1$ 上（$m >= 3$）积分，可以验证 $f_(u_2) (dot)$ 确为密度函数。

#heading(level: 4, outlined: true, bookmarked: true)[实与复情形：$p >= 4$]
当 $p >= 4$ 时，实情形与复情形中都出现高阶极点，因此此处不显式给出这些情形下检验统计量的精确密度函数。实际上，所得密度会涉及 $G$ 函数，其一般展开例如见 Mathai (1993)。$u = lambda^(2/n)$ 的精确零与非零密度已由第一作者导出。零假设情形下精确到小数点后 11 位的百分位点可见于 Mathai 与 Katiyar (1979a, 1980)；此外，Mathai 与 Rathie (1971) 以及 Mathai (1973, 1984, 1985) 讨论了检验统计量分布的各种方面。

现在考虑原假设
#ceq($ H_o : Sigma = "diag"(sigma_11, dots, sigma_(p p)) $)
下 $lambda$ 准则的渐近分布。给定 (6.6.3) 中给出的 $u_2$ 的 $h$ 阶矩表示，并参考推论 6.5.1，可见 $delta_j$ 之和为 $sum_(j = 1)^(p - 1) delta_j = sum_(j = 1)^(p - 1) j/2 = p(p - 1)/4$，因此渐近卡方分布的自由度为 $2[p(p - 1)/4] = p(p - 1)/2$；正如应当的那样，这正是 $H_o$ 施加的约束个数：当 $Sigma$ 为对角矩阵时，$sigma_(i j) = 0$，$i != j$，产生 $p(p - 1)/2$ 个约束。因此得如下结果。

#thm("6.6.1")[设 $lambda$ 是检验非奇异 $N_p (mu, Sigma)$ 分布的协方差矩阵 $Sigma$ 为对角矩阵的似然比准则。则当 $n -> infinity$ 时，实情形中 $-2 ln lambda -> chi_(p(p - 1)/2)^2$。在相应的复情形中，当 $n -> infinity$ 时，$-2 ln lambda -> chi_(p(p - 1))^2$，即自由度为 $p(p - 1)$ 的实标量卡方变量。]
