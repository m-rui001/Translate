#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 3, outlined: true, bookmarked: true)[7.2.4　与随机平行多面体体积的联系]

首先注意到 $|A X B X'| = |(A^(1/2) X B^(1/2))(A^(1/2) X B^(1/2))'| equiv |U U'|$，其中 $U = A^(1/2) X B^(1/2)$。其次，$U$ 为 $p times q$、$q >= p$ 的满秩 $p$ 矩阵，$U$ 的 $p$ 个线性无关的行按顺序构成 $q$ 维欧氏空间中的凸包与平行多面体。$U$ 的 $p$ 行既表示欧氏 $q$ 空间中的 $p$ 个线性无关向量，也表示同一空间中的 $p$ 个点。根据 (7.2.14)，这些随机点是 gamma 分布的，即这 $p$ 个向量或 $p$ 个随机点的联合密度是 (7.2.5) 给出的实矩形矩阵变量密度，而由这些 $p$ 个随机点生成的平行多面体的体积为 $|A X B X'|^(1/2)$。因此，(7.2.13) 表示由 $A^(1/2) X B^(1/2)$ 的 $p$ 个线性无关行生成的 $p$ 维平行多面体的随机体积的 $2h$ 阶矩。文献中考虑的几何概率问题通常涉及由独立同分布的等向（isotropic）随机点生成的随机体积；等向意味着其相关密度关于坐标轴的正交变换或旋转不变。例如 (7.2.9) 给出的密度就是等向形式的一个例子。随机几何构形的分布进一步在 Mathai (1999) 第 4 章中讨论。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.5　通向实矩阵变量 gamma 密度与 Maxwell-Boltzmann 密度的路径]

考虑关于 $p times q$、$q >= p$ 满秩 $p$ 矩阵 $X$ 的如下形式模型：
#eqn("7.2.16", $ f_10 (X) = c_10 |A X B X'|^gamma |I - a (1 - alpha) A^(1/2) X B X' A^(1/2)|^(eta/(1 - alpha)), quad alpha < 1, $)
其中 $A > O$，$B > O$，$a > 0$，$eta > 0$，$I - a (1 - alpha) A^(1/2) X B X' A^(1/2) > O$（正定），且在别处 $f_10 (X) = 0$。稍后将确定参数 $gamma$ 满足条件 $gamma + q/2 > (p - 1)/2$。当 $alpha > 1$ 时，令 $1 - alpha = -(alpha - 1)$，$alpha > 1$，于是 (7.2.16) 所指定的模型变为
#eqn("7.2.17", $ f_11 (X) = c_11 |A X B X'|^gamma |I + a (alpha - 1) A^(1/2) X B X' A^(1/2)|^(-eta/(alpha - 1)), quad alpha > 1 $)
其中 $eta > 0$，$a > 0$，$A > O$，$B > O$，且在别处 $f_11 (X) = 0$。注意到当 $X$ 满秩 $p$ 且 $A > O$、$B > O$ 时，$A^(1/2) X B X' A^(1/2)$ 对称正定。对此模型，除 (7.2.16) 中参数 $gamma$ 所需条件外，还需要条件
#ceq($ eta/(alpha - 1) - gamma - q/2 > (p - 1)/2. $)
注意当 $f_10 (X)$ 与 $f_11 (X)$ 取作统计密度时，$c_10$ 与 $c_11$ 是相应的归一化常数。仿照 (7.2.4) 中 $c$ 的计算，得到 $c_10$ 与 $c_11$ 的如下表示：
#eqn("7.2.18", $ c_10 = |A|^(q/2) |B|^(p/2) [a (1 - alpha)]^(p (gamma + q/2)) (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2))/(Gamma_p (gamma + q/2) Gamma_p (eta/(1 - alpha) + (p + 1)/2)) $)
对 $eta > 0$，$alpha < 1$，$a > 0$，$A > O$，$B > O$，$gamma + q/2 > (p - 1)/2$，以及
#eqn("7.2.19", $ c_11 = |A|^(q/2) |B|^(p/2) [a (alpha - 1)]^(p (gamma + q/2)) (Gamma_p (q/2))/pi^(q p/2) (Gamma_p (eta/(alpha - 1)))/(Gamma_p (gamma + q/2) Gamma_p (eta/(alpha - 1) - gamma - q/2)) $)
对 $alpha > 1$，$eta > 0$，$a > 0$，$A > O$，$B > O$，$gamma + q/2 > (p - 1)/2$，$eta/(alpha - 1) - gamma - q/2 > (p - 1)/2$。当 (7.2.18) 中 $alpha -> 1^-$ 且 (7.2.19) 中 $alpha -> 1^+$ 时，模型 (7.2.16) 与 (7.2.17) 收敛到 (7.2.5) 所指定的实矩形矩阵变量 gamma 密度或 Maxwell-Boltzmann 密度。这可应用如下引理证明。

#lem("7.2.1")[
#ceq($ lim_(alpha -> 1^-) |I - a (1 - alpha) A^(1/2) X B X' A^(1/2)|^(eta/(1 - alpha)) = e^(-a eta "tr"(A X B X')) $)
以及
#ceq($ lim_(alpha -> 1^+) |I + a (alpha - 1) A^(1/2) X B X' A^(1/2)|^(-eta/(alpha - 1)) = e^(-a eta "tr"(A X B X')). quad (7.2.20) $)]

#proof[令 $lambda_1, dots, lambda_p$ 为对称矩阵 $A^(1/2) X B X' A^(1/2)$ 的特征值，有
#ceq($ |I - a (1 - alpha) A^(1/2) X B X' A^(1/2)|^(eta/(1 - alpha)) = product_(j=1)^p [1 - a (1 - alpha) lambda_j]^(eta/(1 - alpha)). $)
然而，由于
#ceq($ lim_(alpha -> 1^-) [1 - a (1 - alpha) lambda_j]^(eta/(1 - alpha)) = e^(-a eta lambda_j), $)
乘积的指数部分给出特征值之和，即 $"tr"(A^(1/2) X B X' A^(1/2))$，故得结论。$alpha > 1$ 情形可类似得到。还可以证明归一化常数 $c_10$ 与 $c_11$ 化为 (7.2.4) 中的归一化常数。这可利用 gamma 函数的渐近展开，即
#eqn("7.2.21", $ Gamma (z + delta) approx sqrt(2 pi) z^(z + delta - 1/2) e^(-z) quad "for" |z| -> infinity, quad delta "bounded". $)
这一首项近似也称为 Stirling 公式。]

#lem("7.2.2")[
#ceq($ lim_(alpha -> 1^-) [a (1 - alpha)]^(p (gamma + q/2)) (Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2))/(Gamma_p (eta/(1 - alpha) + (p + 1)/2)) = (a eta)^(p (gamma + q/2)) $)
以及
#ceq($ lim_(alpha -> 1^+) [a (alpha - 1)]^(p (gamma + q/2)) (Gamma_p (eta/(alpha - 1)))/(Gamma_p (eta/(alpha - 1) - gamma - q/2)) = (a eta)^(p (gamma + q/2)). quad (7.2.22) $)]

#proof[按定义展开 $Gamma_p (dot.c)$，对 $alpha > 1$，有
#ceq($ [a (alpha - 1)]^(p (gamma + q/2)) (Gamma_p (eta/(alpha - 1)))/(Gamma_p (eta/(alpha - 1) - gamma - q/2)) = [a (alpha - 1)]^(p (gamma + q/2)) product_(j=1)^p (Gamma (eta/(alpha - 1) - (j - 1)/2))/(Gamma (eta/(alpha - 1) - gamma - q/2 - (j - 1)/2)). $)
现在把 (7.2.21) 给出的 Stirling 公式应用于每个 gamma 函数，取 $z = eta/(alpha - 1) -> infinity$（当 $alpha -> 1^+$），可见上式右端化为 $(a eta)^(p (gamma + q/2))$。$alpha < 1$ 情形的结果可类似建立。这表明 (7.2.18) 与 (7.2.19) 中的 $c_10$ 与 $c_11$ 收敛到 (7.2.4) 中的归一化常数。这意味着 (7.2.16)、(7.2.17) 与 (7.2.5) 所指定的模型都可通过路径参数 $alpha$ 从 (7.2.16) 或 (7.2.17) 得到。因此，合并后的模型（(7.2.16) 或 (7.2.17)）称为路径广义实矩形矩阵变量 gamma 密度。Maxwell-Boltzmann 情形对应 $gamma = 1$，Rayleigh 情形对应 $gamma = 1/2$。若 Maxwell-Boltzmann 密度或 Rayleigh 密度是某物理系统中的理想或稳定密度，则由 (7.2.16) 或 (7.2.17) 给出这些稳定密度，以及由路径参数 $alpha < 1$ 和 $alpha > 1$ 描述的不稳定邻域与过渡阶段。路径模型最初由 Mathai (2005) 引入。]

为处理物理情形中出现的其他问题，可能需要对密度 (7.2.16)、(7.2.17) 或 (7.2.5) 积分 $X$ 的函数。因此，我们计算模型 (7.2.16) 与 (7.2.17) 中 $|A X B X'|$ 的任意 $h$ 阶矩。例如，关于 (7.2.16) 所指定模型确定 $|A X B X'|$ 的 $h$ 阶矩：
#ceq($ EE[|A X B X'|^h] = c_10 integral_X |A X B X'|^(gamma + h) |I - a (1 - alpha) A^(1/2) X B X' A^(1/2)|^(eta/(1 - alpha)) d X. $)
注意到与 (7.2.16) 相比，被积函数中的唯一变化是把 $gamma$ 替换为 $gamma + h$。因此结果可由归一化常数 $c_10$ 得到，答案为
#eqn("7.2.23", $ EE[|A X B X'|^h] = [a (1 - alpha)]^(-p h) (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) (Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2))/(Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2 + h)) $)
对 $Re (gamma + q/2 + h) > (p - 1)/2$，$a > 0$，$alpha < 1$。因此
#eqn("7.2.24", $ EE[|a (1 - alpha) A X B X'|^h] &= (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) (Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2))/(Gamma_p (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2 + h)) \
    &= product_(j=1)^p (Gamma (gamma + q/2 - (j - 1)/2 + h))/(Gamma (gamma + q/2 - (j - 1)/2)) (Gamma (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2 - (j - 1)/2))/(Gamma (gamma + q/2 + eta/(1 - alpha) + (p + 1)/2 - (j - 1)/2 + h)) \
    &= product_(j=1)^p EE[y_j^h] $)
其中 $y_j$ 是参数为 $(gamma + q/2 - (j - 1)/2, eta/(1 - alpha) + (p + 1)/2)$ 的实标量 1 型 beta 随机变量，$j = 1, dots, p$，且各 $y_j$ 相互独立。因此有结构关系
#eqn("7.2.25", $ |a (1 - alpha) A X B X'| = y_1 dots.c y_p. $)
对模型 (7.2.17) 同样处理，有
#eqn("7.2.26", $ EE[|A X B X'|^h] = [a (alpha - 1)]^(-p h) (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) (Gamma_p (eta/(alpha - 1) - gamma - q/2 - h))/(Gamma_p (eta/(alpha - 1) - gamma - q/2)) $)
对 $Re (gamma + q/2 + h) > (p - 1)/2$，$Re (eta/(alpha - 1) - gamma - q/2 - h) > (p - 1)/2$，或 $-(gamma + q/2) + (p - 1)/2 < Re (h) < eta/(alpha - 1) - gamma - q/2 - (p - 1)/2$。因此
#eqn("7.2.27", $ EE[|a (alpha - 1) A X B X'|^h] = product_(j=1)^p (Gamma (gamma + q/2 - (j - 1)/2 + h))/(Gamma (gamma + q/2 - (j - 1)/2)) (Gamma (eta/(alpha - 1) - gamma - q/2 - (j - 1)/2 - h))/(Gamma (eta/(alpha - 1) - gamma - q/2 - (j - 1)/2)) = product_(j=1)^p EE[z_j^h] $)
其中 $z_j$ 是参数为 $(gamma + q/2 - (j - 1)/2, eta/(alpha - 1) - gamma - q/2 - (j - 1)/2)$ 的实标量 2 型 beta 随机变量，$j = 1, dots, p$，且各 $z_j$ 相互独立。因此对 $alpha > 1$，有结构表示
#eqn("7.2.28", $ |a (alpha - 1) A X B X'| = z_1 dots.c z_p. $)
如前所述，可把 $A^(1/2) X B^(1/2)$ 的 $p$ 个线性无关行看作欧氏 $q$ 空间中的 $p$ 个向量。则这 $p$ 个向量联合服从矩形矩阵变量 2 型 beta 分布，且 $EE[|A X B X'|^h] = EE[|A X B X'|^(1/2)]^(2 h)$ 是由这 $p$ 个 $q$ 维向量生成的随机平行多面体体积的 $2h$ 阶矩（$q > p$）。此时这些随机点称为 2 型 beta 分布随机点。实 Maxwell-Boltzmann 情形对应 $gamma = 1$，Rayleigh 情形对应 $gamma = 1/2$，上述全部推广与性质对这两种分布均适用。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.6　多元 gamma 密度与 Maxwell-Boltzmann 密度：路径模型]

考虑 (7.2.16) 中 $p = 1$ 时的密度。此时 $p times p$ 常矩阵 $A$ 为 $1 times 1$，令 $A = b > 0$ 为正实标量。于是对 $alpha < 1$，(7.2.16) 化为下式，其中 $X$ 为 $1 times q$，$X = (x_1, dots, x_q)$，$-infinity < x_j < infinity$，$j = 1, dots, q$：
#eqn("7.2.29", $ f_12 (X) = b^(q/2) |B|^(1/2) [a (1 - alpha)]^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (gamma + q/2 + eta/(1 - alpha) + 1))/(Gamma (gamma + q/2) Gamma (eta/(1 - alpha) + 1)) times [b X B X']^gamma [1 - a (1 - alpha) b X B X']^(eta/(1 - alpha)) $)
对 $b > 0$，$B = B' > O$，$a > 0$，$eta > 0$，$gamma + q/2 > 0$，$-infinity < x_j < infinity$，$j = 1, dots, q$，$1 - a (1 - alpha) b X B X' > 0$，$alpha < 1$，且在别处 $f_12 = 0$。注意
#ceq($ X B X' = (x_1, dots, x_q) B mat(x_1; dots.v; x_q) $)
是实二次型，其相关矩阵 $B$ 正定。令 $1 times q$ 向量 $Y = X B^(1/2)$，当 $alpha < 1$ 时 $Y$ 的密度为
#eqn("7.2.30", $ &f_13 (Y) d Y \
    &= b^(gamma + q/2) [a (1 - alpha)]^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (gamma + q/2 + eta/(1 - alpha) + 1))/(Gamma (gamma + q/2) Gamma (eta/(1 - alpha) + 1)) \
    &quad times [(y_1^2 + dots.c + y_q^2)]^gamma [1 - a (1 - alpha) b (y_1^2 + dots.c + y_q^2)]^(eta/(1 - alpha)) d Y $)
对 $b > 0$，$gamma + q/2 > 0$，$eta > 0$，$-infinity < y_j < infinity$，$j = 1, dots, q$，$1 - a (1 - alpha) b (y_1^2 + dots.c + y_q^2) > 0$，且在别处 $f_13 = 0$；我们称其为路径广义形式下实多元 gamma 密度的标准形式，当 $gamma = 1$ 时，它就是标准多元情形下 Maxwell-Boltzmann 密度的实路径广义形式。当 $alpha > 1$ 时，实多元 gamma 密度与 Maxwell-Boltzmann 密度的相应标准形式为
#eqn("7.2.31", $ &f_14 (Y) d Y \
    &= b^(gamma + q/2) [a (alpha - 1)]^(gamma + q/2) (Gamma (q/2))/pi^(q/2) (Gamma (eta/(alpha - 1)))/(Gamma (gamma + q/2) Gamma (eta/(alpha - 1) - gamma - q/2)) \
    &quad times [(y_1^2 + dots.c + y_q^2)]^gamma [1 + a (alpha - 1) b (y_1^2 + dots.c + y_q^2)]^(-eta/(alpha - 1)) d Y $)
对 $b > 0$，$gamma + q/2 > 0$，$a > 0$，$eta > 0$，$eta/(alpha - 1) - gamma - q/2 > 0$，$-infinity < y_j < infinity$，$j = 1, dots, q$，且在别处 $f_14 = 0$。我们称其为 $alpha > 1$ 时的路径广义实多元 gamma 密度；当 $gamma = 1$ 时，它是 $alpha > 1$ 时实路径扩展 Maxwell-Boltzmann 密度的标准形式。注意当 (7.2.30) 中 $alpha -> 1^-$ 且 (7.2.31) 中 $alpha -> 1^+$ 时，有
#eqn("7.2.32", $ f_15 (Y) d Y = b^(gamma + q/2) (a eta)^(gamma + q/2) (Gamma (q/2))/(pi^(q/2) Gamma (gamma + q/2)) times [(y_1^2 + dots.c + y_q^2)]^gamma e^(-a eta b (y_1^2 + dots.c + y_q^2)) d Y $)
对 $b > 0$，$a > 0$，$eta > 0$，$gamma + q/2 > 0$，且在别处 $f_15 = 0$；当 $gamma = 1$ 时，它就是标准形式下的实多元 Maxwell-Boltzmann 密度。由 (7.2.30)、(7.2.31) 以及由此得到的 (7.2.32)，可通过一般极坐标变换或变量变换方法（即从 $d Y$ 过渡到 $d S$，$S = Y Y'$，$Y$ 为 $1 times p$）得到 $u = y_1^2 + dots.c + y_q^2$ 的密度。于是 $alpha < 1$ 情形 $u$ 的密度为
#eqn("7.2.33", $ f_16 (u) = b^(gamma + q/2) [a (1 - alpha)]^(gamma + q/2) (Gamma (gamma + q/2 + eta/(1 - alpha) + 1))/(Gamma (gamma + q/2) Gamma (eta/(1 - alpha) + 1)) u^(gamma + q/2 - 1) [1 - a (1 - alpha) b u]^(eta/(1 - alpha)), quad alpha < 1, $)
对 $b > 0$，$a > 0$，$eta > 0$，$alpha < 1$，$gamma + q/2 > 0$，$1 - a (1 - alpha) b u > 0$，且在别处 $f_16 = 0$；$alpha > 1$ 情形 $u$ 的密度为
#eqn("7.2.34", $ f_17 (u) = b^(gamma + q/2) [a (alpha - 1)]^(gamma + q/2) (Gamma (eta/(alpha - 1)))/(Gamma (gamma + q/2) Gamma (eta/(alpha - 1) - gamma - q/2)) u^(gamma + q/2 - 1) [1 + a (alpha - 1) b u]^(-eta/(alpha - 1)), quad alpha > 1, $)
对 $b > 0$，$a > 0$，$eta > 0$，$gamma + q/2 > 0$，$eta/(alpha - 1) - gamma - q/2 > 0$，$u >= 0$，且在别处 $f_17 = 0$。

注意到当 $alpha -> 1$ 时，(7.2.33) 与 (7.2.34) 都收敛到形式
#eqn("7.2.35", $ f_18 (u) = (a eta b)^(gamma + q/2)/(Gamma (gamma + q/2)) u^(gamma + q/2 - 1) e^(-a b eta u) $)
对 $a > 0$，$b > 0$，$eta > 0$，$u >= 0$，且在别处 $f_18 = 0$。当 $gamma = 1/2$ 时，就是相应的 Rayleigh 情形。

在 (7.2.32) 中令 $gamma = 1$、$q = 1$，有
#eqn("7.2.36", $ f_19 (y_1) &= (b^(3/2))/(Gamma (gamma + 1/2)) (y_1^2)^gamma e^(-b y_1^2) \
    &= (2 b^(3/2))/sqrt(pi) y_1^2 e^(-b y_1^2), quad  - infinity < y_1 < infinity, quad b > 0; quad \
    &= (4 b^(3/2))/sqrt(pi) y_1^2 e^(-b y_1^2), quad 0 <= y_1 < infinity, quad b > 0, $)
且在别处 $f_19 = 0$。这就是实 Maxwell-Boltzmann 情形。对 Rayleigh 情形，在 (7.2.32) 中令 $gamma = 1/2$、$p = 1$、$q = 1$，得到如下密度：
#eqn("7.2.37", $ f_20 (y_1) = b (y_1^2)^(1/2) e^(-b y_1^2), quad -infinity < y_1 < infinity, quad b > 0; quad = 2 b |y_1| e^(-b y_1^2), quad 0 <= y_1 < infinity, quad b > 0, $)
且在别处 $f_20 = 0$。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.7　结束语]

有些自然现象被怀疑涉及一种并非 Maxwell-Boltzmann 分布、但可能偏离它的潜在分布。在这种情形，最好用前述针对 $p = 1, q = 1$（实标量情形）、$p = 1$（实多元情形）以及一般矩阵变量情形的路径扩展模型对采集的数据建模。路径参数 $alpha$ 将涵盖 Maxwell-Boltzmann 情形、由路径模型对 $alpha < 1$ 与 $alpha > 1$ 描述的邻近模型，以及从一个函数族过渡到另一个函数族、从而过渡到全部三个不同函数族时的过渡阶段。顺便指出，当 $gamma = 0$ 时，有 (7.2.5) 给出的矩形矩阵变量 Gaussian 密度及其在 (7.2.16)、(7.2.17) 中的路径扩展，或 (7.2.30)、(7.2.31)、(7.2.32) 中取 $gamma = 0$ 的标准形式的一般扩展。(7.2.24)、(7.2.27)、(7.2.28) 中的结构表明，相应密度也可用 G 函数与 H 函数表示。G 函数与 H 函数的理论及应用分别见 Mathai (1993) 与 Mathai 等 (2010)。包括矩阵变量 Gaussian 在内的某些矩阵变量分布的复域类似物由 Mathai 与 Provost (2006) 引入。Balakrishnan 与 Lai (2009) 讨论了某些二元分布，Marshall 与 Olkin (1967) 给出了一些生成实多元分布的一般方法。

#exmp("7.2.4")[设 $X = (x_(i j))$ 为实 $p times q$、$q >= p$ 的秩 $p$ 矩阵，其中 $x_(i j)$ 为不同实标量变量。设常矩阵 $A = b > 0$ 为 $1 times 1$，$B > O$ 为 $q times q$。考虑如下广义多元 Maxwell-Boltzmann 密度
#ceq($ f (X) = c |A X B X'|^gamma e^(-["tr"(A X B X')]^delta) $)
其中 $delta > 0$，$A = b > 0$，$X = [x_1, dots, x_q]$。若 $f (X)$ 是密度，求 $c$。]

#sol[由于 $X$ 为 $1 times q$，$|A X B X'| = b [X B X']$，其中 $X B X'$ 是实二次型。要使 $f (X)$ 为密度，必须
#ceq($ 1 = integral_X f (X) d X = c b^gamma integral_X [X B X']^gamma e^(-[(b X B X')]^delta) d X. quad "(i)" $)
作变换 $Y = X B^(1/2)$ 与 $s = Y Y'$，则 (i) 化为
#ceq($ 1 = c b^gamma (pi^(q/2))/(Gamma (q/2)) |B|^(-1/2) integral_0^infinity s^(gamma + q/2 - 1) e^(-(b s)^delta) d s. quad "(ii)" $)
令 $t = b^delta s^delta$，$b > 0$，$s > 0 => d s = 1/delta t^(1/delta - 1)/b d t$，(ii) 变为
#ceq($ 1 = c (pi^(q/2))/(delta b^(q/2) Gamma (q/2) |B|^(1/2)) integral_0^infinity t^(gamma/delta + q/(2 delta) - 1) e^(-t) d t = c (pi^(q/2) Gamma (gamma/delta + q/(2 delta)))/(delta b^(q/2) Gamma (q/2) |B|^(1/2)). $)
因此
#ceq($ c = (delta b^(q/2) Gamma (q/2) |B|^(1/2))/(pi^(q/2) Gamma (gamma/delta + q/(2 delta))). $)
除 $gamma > 0$，$delta > 0$，$q > 0$，$B > O$ 外无需其他条件。至此解毕。]

#heading(level: 2, outlined: true, bookmarked: true)[7.2a　复矩阵变量 Gamma 密度与 Maxwell-Boltzmann 密度]

实正定矩阵情形的矩阵变量 gamma 密度在 5.2 节方程 (5.2.4) 中定义。复域中相应的矩阵变量 gamma 密度在方程 (5.2a.4) 中给出。本节将这些分布推广到矩形矩阵变量情形。复域中矩形矩阵变量 gamma 的一个特例将称为复矩阵变量情形下的 Maxwell-Boltzmann 密度。设 $tilde(X) = (tilde(x)_(i j))$ 为复域中 $p times q$、$q >= p$ 的秩 $p$ 矩形矩阵，其元素 $tilde(x)_(i j)$ 为不同复标量变量。设 $|det(dot.c)|$ 表示 $(dot.c)$ 的行列式的绝对值。设 $p times p$ 阶矩阵 $A$ 与 $q times q$ 阶矩阵 $B$ 为实正定或 Hermitian 正定常矩阵。$tilde(X)$ 的共轭转置记作 $tilde(X)^*$。考虑函数
#eqn("7.2a.1", $ tilde(f) (tilde(X)) d tilde(X) = tilde(c) |det(A tilde(X) B tilde(X)^*)|^gamma e^(-"tr"(A tilde(X) B tilde(X)^*)) d tilde(X) $)
对 $A > O$，$B > O$，$Re (gamma + q) > p - 1$，其中 $tilde(c)$ 为归一化常数，使 $tilde(f) (tilde(X))$ 成为统计密度。可像实情形那样计算 $tilde(c)$。令 $tilde(Y) = A^(1/2) tilde(X) B^(1/2) => d tilde(Y) = |det(A)|^q |det(B)|^p d tilde(X)$，此矩阵变换的雅可比在第 1 章或 Mathai (1997) 中给出。于是 $tilde(f) (tilde(X))$ 变为
#eqn("7.2a.2", $ tilde(f)_1 (tilde(Y)) d tilde(Y) = tilde(c) |det(A)|^(-q) |det(B)|^(-p) |det(tilde(Y) tilde(Y)^*)|^gamma e^(-"tr"(tilde(Y) tilde(Y)^*)) d tilde(Y). $)
现在令
#ceq($ tilde(S) = tilde(Y) tilde(Y)^* => d tilde(Y) = pi^(q p)/(tilde(Gamma)_p (q)) |det(tilde(S))|^(q - p) d tilde(S) $)
这是应用结果 4.2a.3 所得，其中 $tilde(Gamma)_p (q)$ 为复矩阵变量 gamma 函数。于是 $tilde(f)_1$ 变为
#eqn("7.2a.3", $ tilde(f)_2 (tilde(S)) d tilde(S) = tilde(c) |det(A)|^(-q) |det(B)|^(-p) (pi^(q p))/(tilde(Gamma)_p (q)) times |det(tilde(S))|^(gamma + q - p) e^(-"tr"(tilde(S))) d tilde(S). $)
最后，利用复矩阵变量 gamma 积分对 $tilde(S)$ 积分，对 $Re (gamma + q) > p - 1$ 得 $tilde(Gamma)_p (gamma + q)$。因此归一化常数 $tilde(c)$ 为
#eqn("7.2a.4", $ tilde(c) = (|det(A)|^q |det(B)|^p)/(pi^(q p)) (tilde(Gamma)_p (q))/(tilde(Gamma)_p (gamma + q)), quad Re (gamma + q) > p - 1, quad A > O, quad B > O. $)

#exmp("7.2a.1")[若 $gamma = 2$，$q = 3$，$p = 2$，$A = mat(3, 1 + i; 1 - i, 2)$，$B = mat(3, 0, i; 0, 2, 1 + i; -i, 1 - i, 2)$，计算 (7.2a.1) 中密度的归一化常数。]

#sol[注意到 $A$ 与 $B$ 都是 Hermitian 矩阵，因为 $A = A^*$ 且 $B = B^*$。$A$ 的顺序主子式为 $|(3)| = 3 > 0$，
#ceq($ abs(mat(3, 1 + i; 1 - i, 2)) = (3)(2) - (1 + i)(1 - i) = 4 > 0, $)
故 $A > O$（正定）。$B$ 的顺序主子式为 $|(3)| = 3 > 0$，
#ceq($ abs(mat(3, 0; 0, 2)) = 6 > 0, quad |B| = 3 abs(mat(2, 1 + i; 1 - i, 2)) + 0 + i abs(mat(0, 2; -i, 1 - i)) = 3 (4 - 2) + i (2 i) = 4 > 0. $)
故 $B > O$ 且 $|B| = 4$。归一化常数为
#ceq($ tilde(c) = (|det(A)|^q |det(B)|^p)/(pi^(p q)) (tilde(Gamma)_p (q))/(tilde(Gamma)_p (gamma + q)) = (4^3 (4)^2)/pi^6 (tilde(Gamma)_2 (3))/(tilde(Gamma)_2 (5)) = 4^5/pi^6 (pi Gamma (3) Gamma (2))/(pi Gamma (5) Gamma (4)) = 4^5/pi^6 dot (2 dot 1)/(24 dot 6) = 1024/(72 pi^6) = 128/(9 pi^6). $)
至此计算完毕。]

#heading(level: 3, outlined: true, bookmarked: true)[7.2a.1　矩阵变量 gamma 密度在复域中的推广]

设 $tilde(X)$ 的密度由 (7.2a.1) 给出，$tilde(c)$ 由 (7.2a.4) 给出。则 $tilde(Y) = A^(1/2) tilde(X) B^(1/2)$ 的密度为
#eqn("7.2a.5", $ tilde(f)_1 (tilde(Y)) = (tilde(Gamma)_p (q))/(pi^(q p) tilde(Gamma)_p (gamma + q)) |det(tilde(Y) tilde(Y)^*)|^gamma e^(-"tr"(tilde(Y) tilde(Y)^*)) $)
对 $Re (gamma + q) > p - 1$，且在别处 $tilde(f)_1 = 0$；$tilde(S) = tilde(Y) tilde(Y)^*$ 的密度为
#eqn("7.2a.6", $ tilde(f)_2 (tilde(S)) = 1/(tilde(Gamma)_p (gamma + q)) |det(tilde(S))|^(gamma + q - p) e^(-"tr"(tilde(S))), quad Re (gamma + q) > p - 1, $)
且在别处 $tilde(f)_2 = 0$。于是 (7.2a.1) 给出的密度（即 $tilde(f) (tilde(X))$）在 $gamma = 1$ 时称为复矩形矩阵变量情形的 Maxwell-Boltzmann 密度，因为在 $p = 1$、$q = 1$ 的实标量情形，该密度对应 $gamma = 1$；而 $gamma = 1/2$ 时的 (7.2a.1) 称为复矩形矩阵变量 Rayleigh 密度。

#heading(level: 3, outlined: true, bookmarked: true)[7.2a.2　复矩阵变量情形下的多元 gamma 密度]

考虑 $p = 1$ 且 $A = b > 0$ 的情形，其中 $b$ 为实正标量，因为 $p times p$ 矩阵 $A$ 假定为 Hermitian 正定。于是 $tilde(X)$ 为 $1 times q$，且
#ceq($ A tilde(X) B tilde(X)^* = b tilde(X) B tilde(X)^* = b (tilde(x)_1, dots, tilde(x)_q) B mat(tilde(x)_1^*; dots.v; tilde(x)_q^*) $)
是正定 Hermitian 型，星号在元素为标量时只表示共轭。因此当 $p = 1$ 且 $A = b > 0$ 时，密度 $tilde(f) (tilde(X))$ 化为
#eqn("7.2a.7", $ tilde(f)_3 (tilde(X)) = b^(gamma + q) |det(B)| (tilde(Gamma) (q))/(pi^q tilde(Gamma) (gamma + q)) |det(tilde(X) B tilde(X)^*)|^gamma e^(-b (tilde(X) B tilde(X)^*)) $)
对 $tilde(X) = (tilde(x)_1, dots, tilde(x)_q)$，$B = B^* > O$，$b > 0$，$Re (gamma + q) > 0$，且在别处 $tilde(f)_3 = 0$。令 $tilde(Y)^* = B^(1/2) tilde(X)^*$，则 $tilde(Y)$ 的密度为
#eqn("7.2a.8", $ tilde(f)_4 (tilde(Y)) = (b^(gamma + q) tilde(Gamma) (q))/(pi^q tilde(Gamma) (gamma + q)) (|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2)^gamma e^(-b (|tilde(y)_1|^2 + dots.c + |tilde(y)_q|^2)) $)
对 $b > 0$，$Re (gamma + q) > 0$，且在别处 $tilde(f)_4 = 0$，其中 $|tilde(y)_j|$ 是复量 $tilde(y)_j$ 的绝对值或模。我们称 (7.2a.8) 为复多元 gamma 密度；当 $gamma = 1$ 时，称为复多元 Maxwell-Boltzmann 密度；当 $gamma = 1/2$ 时，称为复多元 Rayleigh 密度。这些密度据信是新的。

下面通过积分验证 (7.2a.8) 确为密度。首先考虑变换 $tilde(s) = tilde(Y) tilde(Y)^*$。由定理 4.2a.3，对 Stiefel 流形的积分给出 $d tilde(Y) = pi^q/(tilde(Gamma) (q)) tilde(s)^(q - 1) d tilde(s)$，故 $pi^q/(tilde(Gamma) (q))$ 相消。然后对 $tilde(s)$ 的积分给出 $b^(-(gamma + q)) tilde(Gamma) (gamma + q)$（$Re (gamma + q) > 0$），因此验证了 (7.2a.8) 是统计密度。

#heading(level: 3, outlined: true, bookmarked: true)[7.2a.3　任意矩：复情形]

我们来确定 $u = |det(A tilde(X) B tilde(X)^*)|$ 的任意 $h$ 阶矩，即矩阵 $A tilde(X) B tilde(X)^*$ 或其对称形式 $A^(1/2) tilde(X) B tilde(X)^* A^(1/2)$ 的行列式绝对值的 $h$ 阶矩：
#eqn("7.2a.9", $ EE[|det(A tilde(X) B tilde(X)^*)|^h] = tilde(c) integral_(tilde(X)) |det(A tilde(X) B tilde(X)^*)|^(h + gamma) e^(-"tr"(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))) d tilde(X). $)
注意到与总积分相比唯一的变化是把 $gamma$ 替换为 $gamma + h$，因此 $h$ 阶矩可由归一化常数 $tilde(c)$ 得到。相应地，
#eqn("7.2a.10", $ EE[u^h] = (tilde(Gamma)_p (gamma + q + h))/(tilde(Gamma)_p (gamma + q)), quad Re (gamma + q + h) > p - 1, $)
#eqn("7.2a.11", $ = product_(j=1)^p (Gamma (gamma + q + h - (j - 1)))/(Gamma (gamma + q - (j - 1))) = EE(u_1^h) EE(u_2^h) dots.c EE(u_p^h) $)
其中 $u_j$ 是参数为 $(gamma + q - (j - 1), 1)$ 的相互独立实标量 gamma 随机变量，$j = 1, dots, p$。因此在结构上 $u = |det(A tilde(X) B tilde(X)^*)|$ 是参数为 $(gamma + q - (j - 1), 1)$（$j = 1, dots, p$）的相互独立实标量 gamma 随机变量之积。实情形的相应结果是：$|A X B X'|$ 在结构上是参数为 $(gamma + q/2 - (j - 1)/2, 1)$（$j = 1, dots, p$）的相互独立实 gamma 随机变量之积，这可由 (7.2.15) 看出。

#heading(level: 3, outlined: true, bookmarked: true)[7.2a.4　复情形中的路径推广]

复情形也可作路径推广，其结果与性质与实情形平行。因此这里只给出路径扩展密度。考虑如下密度：
#eqn("7.2a.12", $ tilde(f)_5 (tilde(X)) = tilde(c)_1 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma |det(I - a (1 - alpha) A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^(eta/(1 - alpha)) $)
对 $a > 0$，$alpha < 1$，$I - a (1 - alpha) A^(1/2) tilde(X) B tilde(X)^* A^(1/2) > O$（正定），$A > O$，$B > O$，$eta > 0$，$Re (gamma + q) > p - 1$，且在别处 $tilde(f)_5 = 0$。注意到当 $alpha < 1$ 时，(7.2a.12) 仍属于广义 1 型 beta 函数族（复矩形矩阵变量情形下的 1 型与 2 型 beta 密度将在下节考虑）。若 $alpha > 1$，则写 $1 - alpha = -(alpha - 1)$（$alpha > 1$），(7.2a.12) 中的模型变为
#eqn("7.2a.13", $ tilde(f)_6 (tilde(X)) = tilde(c)_2 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma |det(I + a (alpha - 1) A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^(-eta/(alpha - 1)) $)
对 $a > 0$，$alpha > 1$，$A > O$，$B > O$，$A^(1/2) tilde(X) B tilde(X)^* A^(1/2) > O$，$eta > 0$，$Re (eta/(alpha - 1) - gamma - q) > p - 1$，$Re (gamma + q) > p - 1$，且在别处 $tilde(f)_6 = 0$，其中 $tilde(c)_2$ 是不同于 $tilde(c)_1$ 的归一化常数。当 $alpha -> 1$ 时，两个模型 (7.2a.12) 与 (7.2a.13) 都收敛到模型 $tilde(f)_7$：
#eqn("7.2a.14", $ tilde(f)_7 (tilde(X)) = tilde(c)_3 |det(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))|^gamma e^(-a eta "tr"(A^(1/2) tilde(X) B tilde(X)^* A^(1/2))) $)
对 $a > 0$，$eta > 0$，$A > O$，$B > O$，$Re (gamma + q) > p - 1$，$A^(1/2) tilde(X) B tilde(X)^* A^(1/2) > O$，且在别处 $tilde(f)_7 = 0$。归一化常数可按与实情形平行的步骤计算，分别为
#eqn("7.2a.15", $ tilde(c)_1 = |det(A)|^q |det(B)|^p [a (1 - alpha)]^(p (gamma + q)) (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (gamma + q + eta/(1 - alpha) + p))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (eta/(1 - alpha) + p)) $)
对 $eta > 0$，$a > 0$，$alpha < 1$，$A > O$，$B > O$，$Re (gamma + q) > p - 1$；
#eqn("7.2a.16", $ tilde(c)_2 = |det(A)|^q |det(B)|^p [a (alpha - 1)]^(p (gamma + q)) (tilde(Gamma)_p (q))/pi^(q p) (tilde(Gamma)_p (eta/(alpha - 1)))/(tilde(Gamma)_p (gamma + q) tilde(Gamma)_p (eta/(alpha - 1) - gamma - q)) $)
对 $a > 0$，$alpha > 1$，$eta > 0$，$A > O$，$B > O$，$Re (gamma + q) > p - 1$，$Re (eta/(alpha - 1) - gamma - q) > p - 1$；
#eqn("7.2a.17", $ tilde(c)_3 = (a eta)^(p (gamma + q)) |det(A)|^q |det(B)|^p (tilde(Gamma)_p (q))/(pi^(q p) tilde(Gamma)_p (gamma + q)) $)
对 $a > 0$，$eta > 0$，$A > O$，$B > O$，$Re (gamma + q) > p - 1$。

#heading(level: 3, outlined: true, bookmarked: true)[7.2a.5　复域中的 Maxwell-Boltzmann 情形与 Rayleigh 情形]

Maxwell-Boltzmann 情形与 Rayleigh 情形的复域对应物在文献中可能尚未出现。它们的密度可由 (7.2a.8) 推出。在 (7.2a.8) 中令 $p = 1$、$q = 1$，有
#eqn("7.2a.18", $ tilde(f)_8 (tilde(y)_1) &= (b^(gamma + 1))/(pi tilde(Gamma) (gamma + 1)) [|tilde(y)_1|^2]^gamma e^(-b |tilde(y)_1|^2), quad tilde(y)_1 \
    &= y_11 + i y_12, quad i \
    &= sqrt(-1), quad \
    &= (b^(gamma + 1))/(pi tilde(Gamma) (gamma + 1)) [y_11^2 + y_12^2]^gamma e^(-b (y_11^2 + y_12^2)) $)
对 $b > 0$，$Re (gamma + 1) > 0$，$-infinity < y_(1 j) < infinity$，$j = 1, 2$，且在别处 $tilde(f)_8 = 0$。可取 $gamma = 1$ 为 Maxwell-Boltzmann 情形、$gamma = 1/2$ 为 Rayleigh 情形。于是当 $gamma = 1$ 时，有
#ceq($ tilde(f)_9 (tilde(y)_1) = (b^2)/pi |tilde(y)_1|^2 e^(-b |tilde(y)_1|^2), quad tilde(y)_1 = y_11 + i y_12, $)
对 $b > 0$，$-infinity < y_(1 j) < infinity$，$j = 1, 2$，且在别处 $tilde(f)_9 = 0$。注意实情形中 $y_12 = 0$，因此 $tilde(f)_6$ 的函数部分变为 $y_11^2 e^(-b y_11^2)$（$-infinity < y_11 < infinity$）。然而实情形与复情形的归一化常数是在不同区域上计算的。注意到与 (7.2a.18) 对应，实情形的归一化常数为 $b^(gamma + 1/2)/[pi^(1/2) Gamma (gamma + 1/2)]$。因此归一化常数需分别计算。考虑积分
#ceq($ integral_(-infinity)^infinity y_11^2 e^(-b y_11^2) d y_11 = 2 integral_0^infinity y_11^2 e^(-b y_11^2) d y_11 = integral_0^infinity u^(3/2 - 1) e^(-b u) d u = sqrt(pi)/(2 b^(3/2)). $)
因此
#eqn("7.2a.19", $ f_10 (y_11) = (2 b^(3/2))/sqrt(pi) y_11^2 e^(-b y_11^2), quad -infinity < y_11 < infinity, quad b > 0; quad = (4 b^(3/2))/sqrt(pi) y_11^2 e^(-b y_11^2), quad 0 <= y_11 < infinity, quad b > 0, $)
且在别处 $f_10 = 0$。这就是实 Maxwell-Boltzmann 情形。对 Rayleigh 情形，在 (7.2a.18) 中令 $gamma = 1/2$，得
#eqn("7.2a.20", $ tilde(f)_11 (tilde(y)_1) &= (b^(3/2))/(pi Gamma (3/2)) [|tilde(y)_1|^2]^(1/2) e^(-b |tilde(y)_1|^2), quad b > 0, quad \
    &= (2 b^(3/2))/pi^(3/2) [y_11^2 + y_12^2]^(1/2) e^(-b (y_11^2 + y_12^2)), quad  - infinity < y_(1 j) < infinity, quad j \
    &= 1, 2, quad b > 0, $)
且在别处 $tilde(f)_11 = 0$。于是对 $y_12 = 0$，$tilde(f)_11$ 的函数部分为 $|y_11| e^(-b y_11^2)$，$-infinity < y_11 < infinity$。对 $y_11$ 的积分给出
#ceq($ integral_(-infinity)^infinity |y_11| e^(-b y_11^2) d y_11 = 2 integral_0^infinity y_11 e^(-b y_11^2) d y_11 = b^(-1). $)
因此在 Rayleigh 情形，
#eqn("7.2a.21", $ f_12 (y_11) = b |y_11| e^(-b y_11^2), quad -infinity < y_11 < infinity, quad b > 0; quad = 2 b y_11 e^(-b y_11^2), quad 0 <= y_11 < infinity, quad b > 0, $)
且在别处 $f_12 = 0$。(7.2a.18) 中的归一化常数可利用极坐标变换验证：$y_11 = r cos theta$，$y_12 = r sin theta$，故 $d y_11 ∧ d y_12 = r d r ∧ d theta$，$0 < theta <= 2 pi$，$0 <= r < infinity$。于是
#ceq($ integral_(-infinity)^infinity integral_(-infinity)^infinity [y_11^2 + y_12^2]^gamma e^(-b (y_11^2 + y_12^2)) d y_11 ∧ d y_12 = 2 pi integral_0^infinity (r^2)^gamma e^(-b r^2) r d r = pi b^(-(gamma + 1)) Gamma (gamma + 1) $)
对 $b > 0$，$Re (gamma + 1) > 0$。
