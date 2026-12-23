#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[3.1　引言]

实标量数学变量及随机变量用小写字母（如 $x, y, z$）表示，实域中的向量/矩阵变量（无论数学变量还是随机变量）用大写字母（如 $X, Y, Z$）表示；复变量加波浪号，如 $tilde(x), tilde(y), tilde(X), tilde(Y)$。常矩阵记为 $A, B, C$ 等；仅当强调常矩阵在复域中时才加波浪号。方程按章、节编号，子节内作局部编号。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；复域中 $A$ 的行列式的绝对值记作 $|det(A)|$。注意复域中 $det(A) = a + i b$（$a, b$ 为实标量），且 $|det(A)|^2 = a^2 + b^2$。

“多元”通常指一组标量变量。向量/矩阵变量情形也属多元类型，但还必须考虑变量所处的位置。在涉及矩阵的函数中不能置换其元素，因为每种置换都产生不同矩阵。例如
#ceq($ X = mat(x_11, x_12; x_21, x_22), quad Y = mat(y_11, y_12, y_13; y_21, y_22, y_23), quad tilde(X) = mat(tilde(x)_11, tilde(x)_12; tilde(x)_12, tilde(x)_22) $)
都是多元情形，但元素或各变量必须保持在矩阵中的指定位置。

讨论中需要矩阵的正定性。正定性只对实域中的对称矩阵和复域中的 Hermitian 矩阵定义。设 $A = A'$ 为实 $p times p$ 矩阵，$Y$ 为 $p times 1$ 实向量，$Y'$ 表示转置。考虑对所有非零向量 $Y != O$ 的二次型 $Y' A Y$。若对所有非零 $Y$ 有 $Y' A Y > 0$，则称实二次型 $Y' A Y$ 与实矩阵 $A = A'$ 为正定，记作 $A > O$。设 $A = A'$ 为实 $p times p$ 矩阵，若对所有非零实 $p times 1$ 向量 $Y != O$，
#eqn("3.1.1", $ Y' A Y > 0, A > O ("正定"); quad Y' A Y >= 0, A >= O ("半正定"); quad Y' A Y < 0, A < O ("负定"); \
    quad Y' A Y <= 0, A <= O ("半负定"). $)
不属于以上任何一类的矩阵称为不定矩阵，此时 $A$ 同时有正、负特征值。Hermitian 矩阵的正定性可类似定义。复域中的方阵 $A$ 若满足 $A = A^*$（$A^*$ 为 $A$ 的共轭转置），则称为 Hermitian。若 $tilde(z) = a + i b$，$i = sqrt(-1)$，$a, b$ 为实标量，则 $tilde(z)$ 的共轭（用横线表示）为 $overline(tilde(z)) = a - i b$，即把 $i$ 换成 $-i$。例如
#ceq($ B = mat(2, 1+i; 1-i, 5) => overline(B) = mat(2, 1-i; 1+i, 5) => (overline(B))' = overline(B)' = mat(2, 1+i; 1-i, 5) = B^*, $)
故 $B = B^*$，$B$ 为 Hermitian。一般地，若 $tilde(X)$ 为 $p times p$ 矩阵，可写 $tilde(X) = X_1 + i X_2$，其中 $X_1, X_2$ 为实矩阵；若 $tilde(X) = tilde(X)^*$，则 $X_1$ 对称、$X_2$ 反对称，因此 Hermitian 矩阵的所有对角元素都是实数。Hermitian 矩阵正定性的定义与实情形平行：设 $A = A^*$ 为 Hermitian 矩阵，$Y != O$ 为 $p times 1$ 非零向量，$Y^*$ 为其共轭转置。考虑 Hermitian 型 $Y^* A Y$。若对所有非零 $Y$ 有 $Y^* A Y > 0$，则称 Hermitian 型与矩阵 $A$ 为正定，记作 $A > O$。若 $A = A^*$，对所有非零 $Y$，
#eqn("3.1.2", $ Y^* A Y > 0, A > O ("Hermitian 正定"); quad Y^* A Y >= 0, A >= O ("Hermitian 半正定"); \
    quad Y^* A Y < 0, A < O ("Hermitian 负定"); quad Y^* A Y <= 0, A <= O ("Hermitian 半负定"), $)
且以上情形都不成立时为不定矩阵或不定 Hermitian 型。

还要利用矩阵平方根的性质。若把 $A$ 的平方根定义为满足 $B^2 = A$ 的 $B$，则 $B$ 会有多个候选。例如
#ceq($ A_1 = mat(1, 0; 0, 1), quad A_2 = mat(-1, 0; 0, 1), quad A_3 = mat(1, 0; 0, -1), quad A_4 = mat(-1, 0; 0, -1), quad A_5 = mat(0, 1; 1, 0) $)
的平方都等于 $I_2$。但若限制在实域正定矩阵类与复域 Hermitian 正定矩阵类中，则可定义唯一平方根，记作 $A^(1/2) > O$。本章所用雅可比可参见第 1 章，更多细节见 Mathai (1997)。

#heading(level: 3, outlined: true, bookmarked: true)[3.1a　复域中的多元 Gaussian 密度]

考虑复标量随机变量 $tilde(x)_1, dots, tilde(x)_p$。令 $tilde(x)_j = x_(j 1) + i x_(j 2)$，$x_(j 1), x_(j 2)$ 为实数，$i = sqrt(-1)$。令 $EE[x_(j 1)] = mu_(j 1)$，$EE[x_(j 2)] = mu_(j 2)$，$EE[tilde(x)_j] = mu_(j 1) + i mu_(j 2) equiv tilde(mu)_j$。方差为 $"Var"(x_(j 1)) = sigma_(j 1)^2$，$"Var"(x_(j 2)) = sigma_(j 2)^2$。复变量的方差定义为
#ceq($ "Var"(tilde(x)_j) = EE[(tilde(x)_j - EE(tilde(x)_j))(tilde(x)_j - EE(tilde(x)_j))^*] = "Var"(x_(j 1)) + "Var"(x_(j 2)) = sigma_(j 1)^2 + sigma_(j 2)^2 equiv sigma_j^2. $)
复域中与 $p times 1$ 向量 $tilde(X) = (tilde(x)_1, dots, tilde(x)_p)'$ 相联系的协方差矩阵定义为 $"Cov"(tilde(X)) = EE[(tilde(X) - EE(tilde(X)))(tilde(X) - EE(tilde(X)))^*] equiv Sigma$，其中 $EE(tilde(X)) equiv tilde(mu) = (tilde(mu)_1, dots, tilde(mu)_p)'$。于是 $Sigma = (sigma_(r s))$，对角元素为 $sigma_r^2$。两个不同元素 $tilde(x)_r$ 与 $tilde(x)_s$ 之间的协方差为
#ceq($ "Cov"(tilde(x)_r, tilde(x)_s) &= EE[(tilde(x)_r - EE(tilde(x)_r))(tilde(x)_s - EE(tilde(x)_s))^*] \
    &= "Cov"(x_(r 1), x_(s 1)) + "Cov"(x_(r 2), x_(s 2)) + i["Cov"(x_(r 2), x_(s 1)) - "Cov"(x_(r 1), x_(s 2))] \
    &= sigma_(r s). $)
右端各个协方差不必彼此相等，故 $sigma_(r s)$ 不必等于 $sigma_(s r)$。向量形式下：令 $tilde(X) = X_1 + i X_2$，$X_1, X_2$ 为实向量，则
#ceq($ "Cov"(tilde(X)) &= EE[(X_1 - EE(X_1))(X_1 - EE(X_1))'] + EE[(X_2 - EE(X_2))(X_2 - EE(X_2))'] \
    &quad + i["Cov"(X_2, X_1) - "Cov"(X_1, X_2)] equiv Sigma_11 + Sigma_22 + i[Sigma_21 - Sigma_12], $)
其中 $Sigma_12$ 不必等于 $Sigma_21$。因此一般地 $"Cov"(X_1, X_2) != "Cov"(X_2, X_1)$。记 $"Cov"(tilde(X)) = Sigma$，并假定它 Hermitian 正定。复域中 $p$ 元 Gaussian 密度定义为如下实值函数：
#eqn("3.1a.1", $ f(tilde(X)) = 1/(pi^p |det(Sigma)|) e^(-(tilde(X) - tilde(mu))^* Sigma^(-1) (tilde(X) - tilde(mu))), $)
其中 $|det(Sigma)|$ 表示 $Sigma$ 行列式的绝对值。验证规范化常数确为 $1/(pi^p |det(Sigma)|)$：考虑变换 $tilde(Y) = Sigma^(-1/2)(tilde(X) - tilde(mu))$，由 (1.6a.1) 得 $d tilde(X) = [det(Sigma Sigma^*)]^(1/2) d tilde(Y) = |det(Sigma)| d tilde(Y)$。于是 $|det(Sigma)|$ 被约去，指数变为 $-tilde(Y)^* tilde(Y) = -[|tilde(y)_1|^2 + dots.c + |tilde(y)_p|^2]$。而
#ceq($ integral_(tilde(y)_j) e^(-|tilde(y)_j|^2) d tilde(y)_j = integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(y_(j 1)^2 + y_(j 2)^2)) d y_(j 1) ∧ d y_(j 2) = pi, quad tilde(y)_j = y_(j 1) + i y_(j 2), quad "(i)" $)
即得规范化常数。再考察复情形中 $tilde(X)$ 的均值与协方差矩阵。同样利用变换 $Sigma^(-1/2)(tilde(X) - tilde(mu))$，有
#ceq($ EE[tilde(X)] = tilde(mu) + EE[tilde(X) - tilde(mu)] = tilde(mu) + Sigma^(1/2) EE[tilde(Y)]. $)
但 $EE[tilde(Y)] = 1/pi^p integral_(tilde(Y)) tilde(Y) e^(-tilde(Y)^* tilde(Y)) d tilde(Y)$，被积函数中 $tilde(Y)$ 的每个元素产生奇函数且积分收敛，故该积分为零。因此 $EE[tilde(X)] = tilde(mu)$，这是密度 (3.1a.1) 指数中出现的第一个参数。现在
#ceq($ "Cov"(tilde(X)) = EE[(tilde(X) - EE(tilde(X)))(tilde(X) - EE(tilde(X)))^*] = Sigma^(1/2) EE[tilde(Y) tilde(Y)^*] Sigma^(1/2). $)
考察 $EE[tilde(Y) tilde(Y)^*]$ 的被积函数：$tilde(Y) tilde(Y)^*$ 为 $p times p$ 矩阵，非对角元素是奇函数，积分收敛故积分为零。第一个对角元素为 $|tilde(y)_1|^2$，其积分为 $pi^p$（用极坐标 $y_11 = r cos theta$，$y_12 = r sin theta$ 计算得 $pi$ 再乘其余 $p - 1$ 个积分的 $pi$）。类似地每个对角元素积分得 $pi^p$，与规范化常数中的 $pi^p$ 抵消。故 $tilde(Y) tilde(Y)^*$ 的积分为单位矩阵，$tilde(X)$ 的协方差矩阵为 $Sigma$，即密度中的另一参数。因此这两个参数就是 $tilde(X)$ 的均值向量与协方差矩阵。

#exmp("3.1a.1")[考虑矩阵 $Sigma$ 与向量 $tilde(X)$，其期望为 $EE[tilde(X)] = tilde(mu)$：
#ceq($ Sigma = mat(2, 1+i; 1-i, 3), quad tilde(X) = mat(tilde(x)_1; tilde(x)_2), quad EE[tilde(X)] = mat(1+2i; 2-i) = tilde(mu). $)
证明 $Sigma$ 是 Hermitian 正定矩阵，因而可以作为 $tilde(X)$ 的协方差矩阵（即 $"Cov"(tilde(X)) = Sigma$）。若 $tilde(X)$ 在复域中服从二元 Gaussian 分布 $tilde(X) ~ tilde(N)_2 (tilde(mu), Sigma)$，$Sigma > O$，则写出 (1) 密度的指数显式；(2) 密度显式。]

#sol[
  $Sigma$ 的转置与共轭转置为 $Sigma' = mat(2, 1-i; 1+i, 3)$，$Sigma^* = overline(Sigma)' = mat(2, 1+i; 1-i, 3) = Sigma$，故 $Sigma$ 为 Hermitian。特征值由方程 $(2 - lambda)(3 - lambda) - (1 - i)(1 + i) = 0 => lambda^2 - 5 lambda + 4 = 0 => (lambda - 4)(lambda - 1) = 0$ 得 $lambda_1 = 4$，$lambda_2 = 1 > 0$。由 Hermitian 矩阵特征值为正且 $Sigma$ Hermitian 可知 $Sigma$ 正定；也可由顺序主子式 $det((2)) = 2 > 0$、$det(Sigma) = (2)(3) - (1-i)(1+i) = 4 > 0$ 得出。利用 $Sigma^(-1) = 1/(det(Sigma)) ("Cof"(Sigma))'$（对实或复元素均成立），得
  #ceq($ Sigma^(-1) = 1/4 mat(3, -(1+i); -(1-i), 2), quad Sigma^(-1) Sigma = I. quad "(ii)" $)
  指数为 $-(tilde(X) - tilde(mu))^* Sigma^(-1) (tilde(X) - tilde(mu))$，即
  #ceq($ &-(tilde(X) - tilde(mu))^* Sigma^(-1) (tilde(X) - tilde(mu)) \
    &= -{3 [tilde(x)_1 - (1+2i)]^* [tilde(x)_1 - (1+2i)] \
    &quad - (1+i)[tilde(x)_1 - (1+2i)]^* [tilde(x)_2 - (2-i)] \
    &quad - (1-i)[tilde(x)_2 - (2-i)]^* [tilde(x)_1 - (1+2i)] \
    &quad + 2 [tilde(x)_2 - (2-i)]^* [tilde(x)_2 - (2-i)]}. quad "(iii)" $)
  因此分量可取任意复值的 $tilde(N)_2 (tilde(mu), Sigma)$ 向量的密度为
  #eqn("3.1a.2", $ f(tilde(X)) = (e^(-(tilde(X) - tilde(mu))^* Sigma^(-1) (tilde(X) - tilde(mu))))/(4 pi^2), $)
  其中 $Sigma^(-1)$ 由 "(ii)" 给出，指数由 "(iii)" 给出。
]

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.1]

#numlist((
  [构造一个 $2 times 2$ Hermitian 正定矩阵 $A$，并写出以 $A$ 为矩阵的 Hermitian 型。],
  [构造一个 $2 times 2$ Hermitian 矩阵 $B$，使其行列式为 4、迹为 5、第一行为 $2, 1 + i$。然后显式写出 Hermitian 型 $X^* B X$。],
  [习题 3.1.2 中的 $B$ 是否正定？Hermitian 型 $X^* B X$ 是否正定？证明结论。],
  [若可能，构造两个 $2 times 2$ Hermitian 矩阵 $A, B$ 使 $A B = O$。],
  [确定习题 3.1.2 中矩阵 $B$ 的特征值，求酉矩阵 $Q$（$Q Q^* = I$，$Q^* Q = I$）使 $Q^* B Q$ 为对角矩阵，并写出 Hermitian 型 $X^* B X = lambda_1 |y_1|^2 + lambda_2 |y_2|^2$ 的标准形。],
))

#heading(level: 2, outlined: true, bookmarked: true)[3.2　多元正态或 Gaussian 分布：实情形]

可用如下刻画来定义实 $p$ 元 Gaussian 密度：设 $x_1, dots, x_p$ 为实标量变量，$X$ 为以 $x_1, dots, x_p$ 为元素的 $p times 1$ 向量，即 $X' = (x_1, dots, x_p)$。设 $L = (a_1, dots, a_p)$，$a_1, dots, a_p$ 为任意实标量常数。考虑线性函数 $u = L' X = X' L = a_1 x_1 + dots.c + a_p x_p$。若对所有可能的 $L$，$u = L' X$ 都服从实单变量 Gaussian 分布，则称向量 $X$ 服从多元 Gaussian 分布。对任意 $u = L' X$，$EE[u] = L' EE[X] = L' mu$，$mu = (mu_1, dots, mu_p)'$，$mu_j = EE[x_j]$；$"Var"(u) = L' Sigma L$，$Sigma = "Cov"(X) = EE[(X - EE(X))(X - EE(X))']$。若 $u$ 为单变量正态，则其以 $t$ 为参数的 mgf 为
#ceq($ M_u (t) = EE[e^(t u)] = e^(t EE(u) + t^2/2 "Var"(u)) = e^(t L' mu + t^2/2 L' Sigma L). $)
注意 $t L' mu + t^2/2 L' Sigma L = (t L)' mu + 1/2 (t L)' Sigma (t L)$，其中当 $a_j$ 任意时有 $p$ 个参数 $a_1, dots, a_p$；又 $t L'$ 只含 $p$ 个参数，因为例如 $t a_j$ 在 $t$ 与 $a_j$ 都任意时是单个参数。于是
#eqn("3.2.1", $ M_u (t) = M_X (t L) = e^((t L)' mu + 1/2 (t L)' Sigma (t L)) = e^(T' mu + 1/2 T' Sigma T) = M_X (T), quad T = t L. $)
因此当 $L$ 任意时，$u$ 的 mgf 可作为 $p$ 维向量 $X$ 的 mgf。与 (3.2.1) 对应的密度（$Sigma > O$）为 $f(X) = c e^(-1/2 (X - mu)' Sigma^(-1) (X - mu))$，$-infinity < x_j < infinity$，$-infinity < mu_j < infinity$。可由 $f(X)$ 为密度（总积分为 1）确定规范化常数 $c$：
#ceq($ 1 = integral_X f(X) d X = integral_X c e^(-1/2 (X - mu)' Sigma^(-1) (X - mu)) d X. $)
令 $Sigma^(-1/2)(X - mu) = Y$，则 $d Y = |Sigma|^(-1/2) d(X - mu) = |Sigma|^(-1/2) d X$（$mu$ 为常数），雅可比可由定理 1.6.1 得到。于是
#ceq($ 1 = c |Sigma|^(1/2) integral_Y e^(-1/2 Y' Y) d Y. $)
而 $Y' Y = y_1^2 + dots.c + y_p^2$，$integral_(-infinity)^infinity e^(-1/2 y_j^2) d y_j = sqrt(2 pi)$，故 $integral_Y e^(-1/2 Y' Y) d Y = (sqrt(2 pi))^p$。因此 $c = [|Sigma|^(1/2) (2 pi)^(p/2)]^(-1)$，实 $p$ 元 Gaussian 或正态密度为
#eqn("3.2.2", $ f(X) = 1/(|Sigma|^(1/2) (2 pi)^(p/2)) e^(-1/2 (X - mu)' Sigma^(-1) (X - mu)), quad Sigma > O, -infinity < x_j < infinity, -infinity < mu_j < infinity. $)
(3.2.2) 称为实情形中的非奇异正态密度（$Sigma$ 非奇异；非奇异情形中 $Sigma$ 实正定）。当 $Sigma$ 奇异时，得到奇异正态分布，它没有密度函数；但奇异情形的所有性质都可借助 mgf (3.2.1) 研究，因为无论 $Sigma$ 奇异与否 mgf 都存在。用标准记号 $X ~ N_p (mu, Sigma)$ 表示均值为 $mu$、协方差矩阵为 $Sigma$ 的 $p$ 元实正态或 Gaussian 分布。非奇异时写 $Sigma > O$；奇异时 $|Sigma| = 0$；若兼顾两者，写 $Sigma >= O$。

实 $p$ 元 Gaussian 向量 $X$ 的均值向量与协方差矩阵是什么？令 $Y = Sigma^(-1/2)(X - mu)$，则
#ceq($ EE[X] &= mu + integral_X (X - mu) f(X) d X \
    &= mu + 1/(|Sigma|^(1/2) (2 pi)^(p/2)) integral_X (X - mu) e^(-1/2 (X - mu)' Sigma^(-1) (X - mu)) d X \
    &= mu + Sigma^(1/2)/(2 pi)^(p/2) integral_Y Y e^(-1/2 Y' Y) d Y. $)
$Y' = (y_1, dots, y_p)$ 的分量 $y_j$ 的期望为 $EE[y_j] = (1/sqrt(2 pi)) integral_(-infinity)^infinity y_j e^(-1/2 y_j^2) d y_j product_(i != j) (1/sqrt(2 pi)) integral_(-infinity)^infinity e^(-1/2 y_i^2) d y_i$；乘积为 1，第一个被积函数是 $y_j$ 的奇函数，积分收敛，故为零。因此 $EE[Y] = O$，$EE[X] = mu$。协方差矩阵为
#ceq($ "Cov"(X) = EE[(X - mu)(X - mu)'] = (1/((2 pi)^(p/2))) Sigma^(1/2) integral_Y Y Y' e^(-1/2 Y' Y) d Y Sigma^(1/2). $)
$Y Y'$ 的非对角元素 $y_i y_j$（$i != j$）对每个变量线性且为奇函数，积分为零；对角元素 $y_1^2$ 的积分给出 1（用 $u = y_1^2$ 化为 $Gamma(3/2) 2^(3/2) = sqrt(2 pi)$，与常数相消）。故积分给出单位矩阵，$"Cov"(X) = Sigma^(1/2) Sigma^(1/2) = Sigma$。因此两个参数为
#ceq($ mu = EE[X] quad "与" quad Sigma = "Cov"(X). quad (3.2.3) $)

*二元情形*　$p = 2$ 时，由 (3.2.2) 得二元实正态密度 $f(x_1, x_2)$。此时 $(X - mu)' Sigma^(-1)(X - mu)$ 中
#ceq($ Sigma = mat(sigma_11, sigma_12; sigma_21, sigma_22) = mat(sigma_1^2, sigma_1 sigma_2 rho; sigma_1 sigma_2 rho, sigma_2^2), $)
其中 $sigma_11 = "Var"(x_1)$，$sigma_22 = "Var"(x_2)$，$sigma_12 = "Cov"(x_1, x_2) = sigma_1 sigma_2 rho$，相关系数
#ceq($ rho = ("Cov"(x_1, x_2))/sqrt("Var"(x_1) "Var"(x_2)) = sigma_12/(sigma_1 sigma_2), quad sigma_1 != 0, sigma_2 != 0. $)
$rho$ 只对非退化随机变量定义。$rho$ 是无尺度的协方差（协方差衡量 $(x_1, x_2)$ 的联合变差，对应实标量随机变量 $x$ 中散布的平方 $"Var"(x)$），其一般依赖 $x_1, x_2$ 的测量单位，而 $rho$ 是无尺度的。$rho$ 在 $-1 < rho < 1$ 时不度量 $x_1, x_2$ 间的关系；但 $rho = plus.minus 1$ 时能度量线性关系。$|Sigma| = sigma_1^2 sigma_2^2 (1 - rho^2)$，$|Sigma| > 0$，$-1 < rho < 1$，$sigma_1, sigma_2 > 0$。逆矩阵为
#eqn("3.2.4", $ Sigma^(-1) = 1/(sigma_1^2 sigma_2^2 (1 - rho^2)) mat(sigma_2^2, -rho sigma_1 sigma_2; -rho sigma_1 sigma_2, sigma_1^2) = 1/(1 - rho^2) mat(1/sigma_1^2, -rho/(sigma_1 sigma_2); -rho/(sigma_1 sigma_2), 1/sigma_2^2). $)
于是
#eqn("3.2.5", $ (X - mu)' Sigma^(-1) (X - mu) = ((x_1 - mu_1)/sigma_1)^2 + ((x_2 - mu_2)/sigma_2)^2 - 2 rho ((x_1 - mu_1)/sigma_1)((x_2 - mu_2)/sigma_2) equiv Q. $)
二元实正态密度为
#eqn("3.2.6", $ f(x_1, x_2) = 1/(2 pi sigma_1 sigma_2 sqrt(1 - rho^2)) e^(-1/(2(1 - rho^2)) Q), $)
其中 $Q$ 由 (3.2.5) 给出，是正定二次型，对一切 $X, mu$ 有 $Q > 0$。对标准化变量 $y_j = (x_j - mu_j)/sigma_j$，$j = 1, 2$，令 $u = y_1 - y_2$，则
#eqn("3.2.7", $ "Var"(u) = "Var"(y_1) + "Var"(y_2) - 2 "Cov"(y_1, y_2) = 1 + 1 - 2 rho = 2(1 - rho). $)
$|rho|$ 越小，$u$ 的方差越大，反之亦然。二元正态中 $rho = 0$ 当且仅当 $x_1$ 与 $x_2$ 独立分布（联合密度分解为边缘密度之积）。又指数具有以下特征：
#eqn("3.2.8", $ Q = ((x_1 - mu_1)/sigma_1)^2 + ((x_2 - mu_2)/sigma_2)^2 - 2 rho ((x_1 - mu_1)/sigma_1)((x_2 - mu_2)/sigma_2) = c $)
其中 $c > 0$ 描述二维欧氏空间中的椭圆；对一般 $p$，
#eqn("3.2.9", $ (X - mu)' Sigma^(-1) (X - mu) = c > 0, quad Sigma > O, $)
描述 $p$ 维欧氏空间中的椭球面（注意 $Sigma > O$ 时 $Sigma^(-1) > O$）。

#exmp("3.2.1")[设
#ceq($ X = mat(x_1; x_2; x_3), quad mu = mat(1; -1; -2), quad Sigma = mat(3, 0, -1; 0, 3, 1; -1, 1, 2). $)
证明 $Sigma > O$，且 $Sigma$ 可作为 $X$ 的协方差矩阵。取 $EE[X] = mu$、$"Cov"(X) = Sigma$，构造三元实 Gaussian 密度的指数显式并写出密度。]

#sol[
  验证 $Sigma$ 的正定性。$Sigma = Sigma'$（对称）。顺序主子式 $|(3)| = 3 > 0$，$abs(mat(3, 0; 0, 3)) = 9 > 0$，$|Sigma| = 12 > 0$，故 $Sigma > O$。余子式矩阵与逆矩阵为
  #ceq($ "Cof"(Sigma) = mat(5, -1, 3; -1, 5, -3; 3, -3, 9), quad Sigma^(-1) = 1/12 mat(5, -1, 3; -1, 5, -3; 3, -3, 9). quad "(i)" $)
  三元实 Gaussian 密度的指数为 $-1/2 Q$，其中
  #ceq($ Q = 1/12 [x_1 - 1, x_2 + 1, x_3 + 2] mat(5, -1, 3; -1, 5, -3; 3, -3, 9) mat(x_1 - 1; x_2 + 1; x_3 + 2) $)
  #ceq($ = 1/12 {5(x_1 - 1)^2 + 5(x_2 + 1)^2 + 9(x_3 + 2)^2 \
    quad - 2(x_1 - 1)(x_2 + 1) + 6(x_1 - 1)(x_3 + 2) - 6(x_2 + 1)(x_3 + 2)}. quad "(ii)" $)
  规范化常数为 $(2 pi)^(3/2) |Sigma|^(1/2) = (2 pi)^(3/2) [12]^(1/2) = 2^(5/2) 3^(1/2) pi^(3/2)$，故三元 Gaussian 密度为
  #ceq($ f(X) = [2^(5/2) 3^(1/2) pi^(3/2)]^(-1) e^(-1/2 Q), quad -infinity < x_j < infinity, j = 1, 2, 3, $)
  其中 $Q$ 由 "(ii)" 给出。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.2.1　实情形中的矩母函数]

我们通过上述刻画定义了多元 Gaussian 分布（其证明依赖 mgf）：若随机向量分量的所有可能线性组合都是实单变量正态，则该向量必服从实多元 Gaussian 分布。现从密度出发推导 mgf。对参数向量 $T$，$T' = (t_1, dots, t_p)$，
#ceq($ M_X (T) = EE[e^(T' X)] = integral_X e^(T' X) f(X) d X = e^(T' mu) EE[e^(T'(X - mu))] = (e^(T' mu))/(|Sigma|^(1/2) (2 pi)^(p/2)) integral_X e^(T'(X - mu) - 1/2 (X - mu)' Sigma^(-1) (X - mu)) d X. $)
令 $Y = Sigma^(-1/2)(X - mu) => d Y = |Sigma|^(-1/2) d X$。指数化简为
#ceq($ T'(X - mu) - 1/2 (X - mu)' Sigma^(-1) (X - mu) = -1/2 {-2 T' Sigma^(1/2) Y + Y' Y} = -1/2 {(Y - Sigma^(1/2) T)'(Y - Sigma^(1/2) T) - T' Sigma T}. $)
因此
#ceq($ M_X (T) = e^(T' mu + 1/2 T' Sigma T)/(2 pi)^(p/2) integral_Y e^(-1/2 (Y - Sigma^(1/2) T)'(Y - Sigma^(1/2) T)) d Y. $)
积分等于 1（它是均值为 $Sigma^(1/2) T$、协方差为单位矩阵的多元正态密度的总积分）。于是实多元 Gaussian 向量的 mgf 为
#eqn("3.2.10", $ M_X (T) = e^(T' mu + 1/2 T' Sigma T). $)
奇异正态情形中仍可把 (3.2.10) 作为 $Sigma >= O$（半正定）的 mgf，它兼顾奇异与非奇异情形；可借助 (3.2.10) 研究正态分布性质。

现把第 1 章定义的微分算子 $partial/(partial T)$ 作用于 $p times 1$ 实正态随机向量 $X$ 的 mgf，并在 $T = O$ 处求值，得均值向量 $mu = EE[X]$；把算子 $partial/(partial T) partial/(partial T')$ 作用于 mgf 可得 $EE[X X']$，等等。由 (3.2.10)，
#ceq($ partial/(partial T) M_X (T)|_(T = O) = partial/(partial T) e^(T' mu + 1/2 T' Sigma T)|_(T = O) = e^(T' mu + 1/2 T' Sigma T)[mu + Sigma T]|_(T = O) => mu = EE[X]. quad "(i)" $)
又
#ceq($ partial/(partial T') M_X (T) = e^(T' mu + 1/2 T' Sigma T)[mu + T' Sigma]. quad "(ii)" $)
注意标量 $M_X (T)$ 写在左侧作为矩阵数乘。于是
#ceq($ partial/(partial T) partial/(partial T') M_X (T) &= M_X (T)[mu + Sigma T][mu + T' Sigma] + M_X (T)[Sigma] \
    &=> EE[X X'] \
    &= partial/(partial T) partial/(partial T') M_X (T)|_(T = O) \
    &= Sigma + mu mu'. quad "(iii)" $)
但
#ceq($ "Cov"(X) = EE[X X'] - EE[X] EE[X'] = (Sigma + mu mu') - mu mu' = Sigma. quad "(iv)" $)
因此多元实 Gaussian 情形只有两个参数 $mu, Sigma$。一般地，高阶矩为
#ceq($ EE[dot.c X' X X' dot.c] = dots.c partial/(partial T') partial/(partial T) partial/(partial T') M_X (T)|_(T = O). quad "(v)" $)
若用特征函数 $phi_X (T)$（由 mgf 把 $T$ 换成 $i T$，$i = sqrt(-1)$ 得到），则因 $phi_X (T) = M_X (i T)$，需把 "(v)" 中每个作用于 $phi_X (T)$ 的算子左乘 $i = sqrt(-1)$。相应的微分算子也可在复情形中建立。

给定实 $p$ 维向量 $X ~ N_p (mu, Sigma)$，$Sigma > O$，$X$ 的线性函数的分布是什么？设 $u = L' X$，$X ~ N_p (mu, Sigma)$，$Sigma > O$，$L = (a_1, dots, a_p)$，$a_1, dots, a_p$ 为实标量常数。考察以实标量 $t$ 为参数的 mgf：$M_u (t) = EE[e^(t u)] = EE[e^(t L' X)] = EE[e^((t L)' X)]$。它与 (3.2.10) 同形，把 $T'$ 换成 $(t L)'$ 即得
#eqn("3.2.11", $ M_u (t) = e^(t (L' mu) + t^2/2 L' Sigma L) => u ~ N_1 (L' mu, L' Sigma L). $)
即 $u$ 是单变量正态，均值 $L' mu = EE[u]$，方差 $L' Sigma L = "Var"(u)$。现考虑 $X$ 的一组线性无关线性函数。设 $A$ 为实 $q times p$（$q <= p$）满秩 $q$ 常矩阵，令 $U = A X$（$q times 1$）。则 $EE[U] = A EE[X] = A mu$，协方差矩阵为 $"Cov"(U) = EE[(U - EE(U))(U - EE(U))'] = A EE[(X - mu)(X - mu)'] A' = A Sigma A'$。注意因 $Sigma > O$，可写 $Sigma = Sigma^(1/2) Sigma^(1/2)$，故 $A Sigma A' = (A Sigma^(1/2))(A Sigma^(1/2))'$，且 $A Sigma^(1/2)$ 满秩，从而 $A Sigma A' > O$。令 $T$ 为 $q times 1$ 参数向量，则
#ceq($ M_U (T) = EE[e^(T' U)] = EE[e^(T' A X)] = EE[e^((A' T)' X)], $)
由 (3.2.10) 得 $M_U (T) = e^(T' A mu + 1/2 T' A Sigma A' T) => U ~ N_q (A mu, A Sigma A')$。因此 $U$ 是参数为 $A mu$ 与 $A Sigma A'$ 的 $q$ 元多元正态。于是有如下结果。

#thm("3.2.1")[设向量随机变量 $X$ 服从实 $p$ 元非奇异 $N_p (mu, Sigma)$ 分布，$A$ 为 $q times p$（$q <= p$）满秩常矩阵。则
#eqn("3.2.12", $ U = A X ~ N_q (A mu, A Sigma A'), quad A Sigma A' > O. $)]

#cor("3.2.1")[设向量随机变量 $X$ 服从实 $p$ 元非奇异 $N_p (mu, Sigma)$ 分布，$B$ 为 $1 times p$ 常向量。则 $U_1 = B X$ 服从单变量正态，参数为 $B mu$ 与 $B Sigma B'$。]

#exmp("3.2.2")[设 $X, mu = EE[X], Sigma = "Cov"(X), Y, A$ 如下：
#ceq($ X = mat(x_1; x_2; x_3), quad mu = mat(2; 0; -1), quad Sigma = mat(4, -2, 0; -2, 3, 1; 0, 1, 2), quad Y = mat(y_1; y_2). $)
令 $y_1 = x_1 + x_2 + x_3$，$y_2 = x_1 - x_2 + x_3$，写 $Y = A X$。若 $Sigma > O$ 且 $X ~ N_3 (mu, Sigma)$，求 (1) $Y$ 的密度；(2) 直接以及由 (1) 求 $y_1$ 的密度。]

#sol[
  $Sigma$ 的顺序主子式 $|(4)| = 4 > 0$，$abs(mat(4, -2; -2, 3)) = 8 > 0$，$|Sigma| = 12 > 0$，且 $Sigma = Sigma'$，故 $Sigma$ 是正定协方差矩阵。$Y = A X$，其中 $A = mat(1, 1, 1; 1, -1, 1)$。于是
  #ceq($ EE[Y] = A mu = mat(1, 1, 1; 1, -1, 1) mat(2; 0; -1) = mat(1; 1). quad "(i)" $)
  #ceq($ "Cov"(Y) = A "Cov"(X) A' = mat(1, 1, 1; 1, -1, 1) mat(4, -2, 0; -2, 3, 1; 0, 1, 2) mat(1, 1; 1, -1; 1, 1) = mat(7, 3; 3, 11). quad "(ii)" $)
  $A$ 满秩（秩 2），$y_1, y_2$ 为实 Gaussian 向量 $X$ 的线性函数，故 $Y$ 是参数为 $EE(Y)$、$"Cov"(Y)$ 的二元非奇异实 Gaussian。由于 $mat(7, 3; 3, 11)^(-1) = 1/68 mat(11, -3; -3, 7)$，$Y$ 的密度指数为 $-1/2 Q$，其中
  #ceq($ Q = 1/68 [y_1 - 1, y_2 - 1] mat(11, -3; -3, 7) mat(y_1 - 1; y_2 - 1) = 1/68 {11(y_1 - 1)^2 + 7(y_2 - 1)^2 - 6(y_1 - 1)(y_2 - 1)}. quad "(iii)" $)
  规范化常数为 $(2 pi)^(2/2) |"Cov"(Y)|^(1/2) = 2 pi sqrt(68) = 4 sqrt(17) pi$，故 $Y$ 的密度为
  #ceq($ f(Y) = (e^(-1/2 Q))/(4 sqrt(17) pi), quad "(iv)" $)
  其中 $Q$ 由 "(iii)" 给出。这证明了 (1)。对 (2)，令 $y_1 = A_1 X => A_1 = [1, 1, 1]$，$EE[y_1] = A_1 mu = 1$，
  #ceq($ "Var"(y_1) = A_1 "Cov"(X) A_1' = [1, 1, 1] mat(4, -2, 0; -2, 3, 1; 0, 1, 2) mat(1; 1; 1) = 7. $)
  故 $y_1 ~ N_1 (1, 7)$；也可由 "(i)"、"(ii)" 的联合参数直接得边缘密度。这证明了 (2)。
]

边缘分布也可由 mgf 确定。把 $T, mu, Sigma$ 分块：
#ceq($ T = mat(T_1; T_2), quad mu = mat(mu^((1)); mu^((2))), quad Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), quad X = mat(X_1; X_2), quad "(v)" $)
其中 $T_1, mu^((1)), X_1$ 为 $r times 1$，$Sigma_11$ 为 $r times r$。令 $T_2 = O$，则
#ceq($ T' mu + 1/2 T' Sigma T = [T_1', O'] mat(mu^((1)); mu^((2))) + 1/2 [T_1', O'] mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22) mat(T_1; O) = T_1' mu^((1)) + 1/2 T_1' Sigma_11 T_1, $)
这是均值为 $EE[X_1] = mu^((1))$、协方差矩阵为 $"Cov"(X_1) = Sigma_11$ 的实 Gaussian 分布的 mgf 结构。因此 $X_1$ 是 $r$ 元实 Gaussian 向量；类似地 $X_2$ 是 $(p - r)$ 元实 Gaussian 向量。标准记号 $X ~ N_p (mu, Sigma)$，$Sigma >= O$ 兼顾非奇异与奇异情形：非奇异时 $Sigma > O$，奇异时 $|Sigma| = 0$。若 $Sigma_12 = O$（从而 $Sigma_21 = Sigma_12' = O$），则 mgf 成为 $M_X (T) = M_(X_1)(T_1) M_(X_2)(T_2)$，意味着 $X_1$ 与 $X_2$ 独立分布。于是有如下结果。

#thm("3.2.2")[设实 $p times 1$ 向量 $X ~ N_p (mu, Sigma)$，$Sigma > O$，把 $X$ 分成子向量 $X_1, X_2$，并把 $mu, Sigma$ 相应分块：
#ceq($ X = mat(X_1; X_2), quad mu = mat(mu^((1)); mu^((2))), quad Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22). $)
则 $X_1$ 与 $X_2$ 独立分布，当且仅当 $Sigma_12 = Sigma_21' = O$。]

注意协方差矩阵为零未必意味着子向量独立；但在联合正态分布情形，零协方差矩阵足以断定子向量独立。

#heading(level: 3, outlined: true, bookmarked: true)[3.2a　复情形中的矩母函数]

复情形中 mgf 的确定略有不同。取 $p$ 元复 Gaussian $tilde(X) ~ tilde(N)_p (tilde(mu), tilde(Sigma))$，$tilde(Sigma) = tilde(Sigma)^* > O$。设 $tilde(T)' = (tilde(t)_1, dots, tilde(t)_p)$ 为参数向量，$tilde(T) = T_1 + i T_2$，$T_1, T_2$ 为 $p times 1$ 实向量，$i = sqrt(-1)$。令 $tilde(X) = X_1 + i X_2$，$X_1, X_2$ 为实。考虑 $tilde(T)^* tilde(X) = (T_1 - i T_2)'(X_1 + i X_2) = T_1' X_1 + T_2' X_2 + i(T_1' X_2 - T_2' X_1)$。$T_1' X_1 + T_2' X_2$ 已含必要数目的参数与相应实变量，为与实情形 mgf 定义一致，应只取 $tilde(T)^* tilde(X)$ 的实部。因此复情形 mgf 定义为 $M_(tilde(X))(tilde(T)) = EE[e^((tilde(T)^* tilde(X)))]$。为方便，写 $tilde(X) = tilde(X) - tilde(mu) + tilde(mu)$，则 $EE[e^((tilde(T)^* tilde(X)))] = e^((tilde(T)^* tilde(mu))) EE[e^((tilde(T)^*(tilde(X) - tilde(mu))))]$。作变换 $tilde(Y) = Sigma^(-1/2)(tilde(X) - tilde(mu))$，$tilde(X)$ 密度分母中的 $|det(Sigma)|$ 因雅可比抵消，且 $tilde(X) - tilde(mu) = Sigma^(1/2) tilde(Y)$，于是
#ceq($ EE[e^((tilde(T)^* Sigma^(1/2) tilde(Y)))] = 1/pi^p integral_(tilde(Y)) e^((tilde(T)^* Sigma^(1/2) tilde(Y)) - tilde(Y)^* tilde(Y)) d tilde(Y). quad "(i)" $)
为计算 (i)，用如下引理。

#lem("3.2a.1")[设 $tilde(U), tilde(V)$ 是复域中两个 $p times 1$ 向量，则 $2 (tilde(U)^* tilde(V)) = U^* V + V^* U = 2 (tilde(V)^* tilde(U))$。]

#proof[
  令 $tilde(U) = U_1 + i U_2$，$tilde(V) = V_1 + i V_2$，$U_1, U_2, V_1, V_2$ 为实向量，$i = sqrt(-1)$。则 $tilde(U)^* tilde(V) = [U_1 - i U_2]'[V_1 + i V_2] = U_1' V_1 + U_2' V_2 + i[U_1' V_2 - U_2' V_1]$；类似地 $tilde(V)^* tilde(U) = V_1' U_1 + V_2' U_2 + i[V_1' U_2 - V_2' U_1]$。由于 $U_i, V_j$ 为实向量，$U_i' V_j = V_j' U_i$，故 $tilde(U)^* tilde(V) + tilde(V)^* tilde(U) = 2[U_1' V_1 + U_2' V_2] = 2 (tilde(V)^* tilde(U))$。证毕。
]

于是 "(i)" 中指数可写为 $ (tilde(T)^* Sigma^(1/2) tilde(Y)) = 1/2 [tilde(T)^* Sigma^(1/2) tilde(Y) + tilde(Y)^* Sigma^(1/2) tilde(T)]$（由引理，注意 $Sigma = Sigma^*$）。把 $(tilde(Y) - C)^*(tilde(Y) - C) = tilde(Y)^* tilde(Y) - tilde(Y)^* C - C^* tilde(Y) + C^* C$ 与 "(i)" 中指数比较，取 $C^* = 1/2 tilde(T)^* Sigma^(1/2)$，则 $C^* C = 1/4 tilde(T)^* Sigma tilde(T)$。因此在复 Gaussian 情形，mgf 为
#eqn("3.2a.1", $ M_(tilde(X)) (tilde(T)) = e^((tilde(T)^* tilde(mu)) + 1/4 tilde(T)^* Sigma tilde(T)). $)

#exmp("3.2a.1")[设 $tilde(X) ~ tilde(N)_2 (tilde(mu), Sigma)$，$Sigma > O$，$EE[tilde(X)] = tilde(mu)$，$"Cov"(tilde(X)) = Sigma$，其中
#ceq($ tilde(X) = mat(tilde(x)_1; tilde(x)_2), quad tilde(mu) = mat(1 - i; 2 - 3i), quad Sigma = mat(3, 1+i; 1-i, 2). $)
显式计算 $tilde(X)$ 的 mgf。]

#sol[
  令 $tilde(T) = mat(tilde(t)_1; tilde(t)_2)$，其中 $tilde(t)_1 = t_11 + i t_12$，$tilde(t)_2 = t_21 + i t_22$，$t_11, t_12, t_21, t_22$ 为实标量参数。mgf 为 $M_(tilde(X))(tilde(T)) = e^((tilde(T)^* tilde(mu)) + 1/4 tilde(T)^* Sigma tilde(T))$。指数第一项为
  #ceq($ (tilde(T)^* tilde(mu)) = [t_11 - i t_12, t_21 - i t_22] mat(1 - i; 2 - 3i) = t_11 - t_12 + 2 t_21 - 3 t_22. $)
  第二项为
  #ceq($ 1/4 tilde(T)^* Sigma tilde(T) = 1/4 {3 tilde(t)_1^* tilde(t)_1 + 2 tilde(t)_2^* tilde(t)_2 + (1+i) tilde(t)_1^* tilde(t)_2 + (1-i) tilde(t)_2^* tilde(t)_1}. $)
  注意标量参数情形共轭转置就是共轭 $tilde(t)_j^* = overline(tilde(t))_j$，$j = 1, 2$。非对角项 $(1+i)tilde(t)_1^* tilde(t)_2 + (1-i)tilde(t)_2^* tilde(t)_1$ 给出 $2(t_11 t_21 + t_12 t_22 + t_12 t_21 - t_11 t_22)$。又 $tilde(t)_1^* tilde(t)_1 = t_11^2 + t_12^2$，$tilde(t)_2^* tilde(t)_2 = t_21^2 + t_22^2$。若以 $phi$ 记 $M_(tilde(X))(tilde(T))$ 的指数，则
  #ceq($ phi = [t_11 - t_12 + 2 t_21 - 3 t_22] + 1/4 {3(t_11^2 + t_12^2) + 2(t_21^2 + t_22^2) + 2(t_11 t_21 + t_12 t_22 + t_12 t_21 - t_11 t_22)}. quad "(i)" $)
  故 $M_(tilde(X))(tilde(T)) = e^phi$，$phi$ 由 "(i)" 给出。
]

#heading(level: 4, outlined: true, bookmarked: true)[3.2a.1　由矩母函数求矩]

也可用第 1 章的微分算子作用于 (3.2a.1) 的 mgf 求矩。复情形需修改实情形的算子 $partial/(partial X_1)$。令 $tilde(X) = X_1 + i X_2$ 为复域中 $p times 1$ 向量，$X_1, X_2$ 实，$i = sqrt(-1)$，则复域中微分算子为
#ceq($ partial/(partial tilde(X)) = partial/(partial X_1) + i partial/(partial X_2). quad "(ii)" $)
令 $tilde(T) = T_1 + i T_2$，$tilde(mu) = mu^((1)) + i mu^((2))$，$Sigma = Sigma_1 + i Sigma_2$，其中 $T_1, T_2, mu^((1)), mu^((2)), Sigma_1, Sigma_2$ 均为实，$i = sqrt(-1)$，$Sigma_1 = Sigma_1'$，$Sigma_2 = -Sigma_2'$（因 $Sigma$ Hermitian）。注意 $tilde(T)^* Sigma tilde(T) = (T_1 - i T_2)' Sigma (T_1 + i T_2) = T_1' Sigma T_1 + T_2' Sigma T_2 + i(T_1' Sigma T_2 - T_2' Sigma T_1)$，且
#ceq($ T_j' Sigma T_j = T_j' (Sigma_1 + i Sigma_2) T_j = T_j' Sigma_1 T_j + 0, quad j = 1, 2 quad "(iii)" $)
因 $Sigma_2$ 反对称。记 $u$ 为 (3.2a.1) 的指数，注意 $[tilde(T)^* Sigma tilde(T)]^* = tilde(T)^* Sigma tilde(T)$ 为实数，则
#ceq($ u = (tilde(T)^* tilde(mu)) + 1/4 tilde(T)^* Sigma tilde(T) = T_1' mu^((1)) + T_2' mu^((2)) + 1/4 [T_1' Sigma T_1 + T_2' Sigma T_2] + u_1, $)
其中 $u_1 = 1/4 i(T_1' Sigma T_2 - T_2' Sigma T_1)$；用 "(iii)" 可写成 $u = T_1' mu^((1)) + T_2' mu^((2)) + 1/4 [T_1' Sigma_1 T_1 + T_2' Sigma_1 T_2] + u_1$。以下引理可化简 $u_1$。

#lem("3.2a.2")[设 $T_1, T_2$ 为实 $p times 1$ 向量，$p times p$ 矩阵 $Sigma$ 为 Hermitian，$Sigma = Sigma^* = Sigma_1 + i Sigma_2$，$Sigma_1 = Sigma_1'$，$Sigma_2 = -Sigma_2'$。则
#ceq($ u_1 = i(T_1' Sigma T_2 - T_2' Sigma T_1) = -2 T_1' Sigma_2 T_2 = 2 T_2' Sigma_2 T_1 => partial/(partial T_1) u_1 = -2 Sigma_2 T_2, quad partial/(partial T_2) u_1 = 2 Sigma_2 T_1. quad "(v)" $)]

#proof[
  对 $1 times 1$ 矩阵，转置是其自身，而共轭转置为共轭。故 $u_1 = i[T_1'(Sigma_1 + i Sigma_2) T_2 - T_2'(Sigma_1 + i Sigma_2) T_1] = i T_1' Sigma_1 T_2 - T_1' Sigma_2 T_2 - i T_2' Sigma_1 T_1 + T_2' Sigma_2 T_1 = -T_1' Sigma_2 T_2 + T_2' Sigma_2 T_1 = -2 T_1' Sigma_2 T_2 = 2 T_2' Sigma_2 T_1$。这里用了：因 $Sigma_1$ 对称且量为 $1 times 1$ 实数，$T_i' Sigma_1 T_j = T_j' Sigma_1 T_i$；因量为 $1 times 1$ 且 $Sigma_2' = -Sigma_2$，$T_i' Sigma_2 T_j = -T_j' Sigma_2 T_i$。证毕。
]

现把算子 $(partial/(partial T_1) + i partial/(partial T_2))$ 作用于 (3.2a.1) 的 mgf。由第 1 章结果，
#ceq($ partial/(partial T_1)(T_1' Sigma_1 T_1) = 2 Sigma_1 T_1, quad partial/(partial T_1)(-2 T_1' Sigma_2 T_2) = -2 Sigma_2 T_2, quad partial/(partial T_1)(tilde(T)^* tilde(mu)) = mu^((1)), $)
#ceq($ partial/(partial T_2)(T_2' Sigma_1 T_2) = 2 Sigma_1 T_2, quad partial/(partial T_2)(2 T_2' Sigma_2 T_1) = 2 Sigma_2 T_1, quad partial/(partial T_2)(tilde(T)^* tilde(mu)) = mu^((2)). $)
于是作用于 mgf 指数得
#ceq($ (partial/(partial T_1) + i partial/(partial T_2)) u &= mu^((1)) + i mu^((2)) + 1/4 [2 Sigma_1 T_1 - 2 Sigma_2 T_2 + 2 Sigma_1 i T_2 + 2 Sigma_2 i T_1] \
    &= tilde(mu) + 1/4 [2(Sigma_1 + i Sigma_2) T_1 + 2(Sigma_1 + i Sigma_2) i T_2] \
    &= tilde(mu) + 1/2 Sigma tilde(T), $)
故
#ceq($ partial/(partial tilde(T)) M_(tilde(X)) (tilde(T))|_(tilde(T) = O) = (partial/(partial T_1) + i partial/(partial T_2)) M_(tilde(X)) (tilde(T))|_(tilde(T) = O) = M_(tilde(X))(tilde(T))[tilde(mu) + Sigma tilde(T)]|_(T_1 = O, T_2 = O) = tilde(mu), quad "(vii)" $)
注意 $tilde(T) = O$ 意味着 $T_1 = O, T_2 = O$。为方便记算子 $partial/(partial tilde(T)) = partial/(partial T_1) + i partial/(partial T_2)$。由 "(vii)" 得 $partial/(partial tilde(T)) M_(tilde(X))(tilde(T)) = M_(tilde(X))(tilde(T))[tilde(mu) + 1/2 Sigma tilde(T)]$，$partial/(partial tilde(T)^*) M_(tilde(X)) = [tilde(mu)^* + 1/2 tilde(T)^* Sigma] M_(tilde(X))$。注意 $tilde(T)^* Sigma = (T_1 - i T_2)' Sigma = T_1' Sigma - i T_2' Sigma$，故 $(partial/(partial T_1) + i partial/(partial T_2))(tilde(T)^* Sigma) = Sigma - i"(i)" Sigma = 2 Sigma$，于是
#ceq($ partial/(partial tilde(T) partial tilde(T)^*) M_(tilde(X))(tilde(T))|_(tilde(T) = O) = tilde(mu) tilde(mu)^* + Sigma, quad partial/(partial tilde(T)) M_(tilde(X))|_(tilde(T) = O) = tilde(mu), quad (partial/(partial tilde(T)) partial/(partial tilde(T)^*)) M_(tilde(X))|_(tilde(T) = O) = tilde(mu) tilde(mu)^* + Sigma, $)
从而 $"Cov"(tilde(X)) = Sigma$。一般地，高阶矩为 $EE[dot.c tilde(X)^* tilde(X) tilde(X)^*] = dots.c partial/(partial tilde(T)^*) partial/(partial tilde(T)) partial/(partial tilde(T)^*) M_(tilde(X))(tilde(T))|_(tilde(T) = O)$。

#heading(level: 4, outlined: true, bookmarked: true)[3.2a.2　线性函数]

设 $tilde(w) = L^* tilde(X)$，$L^* = (a_1, dots, a_p)$，$a_1, dots, a_p$ 为实或复标量常数。则 $tilde(w)$ 的 mgf 可由对 $p$ 元复 Gaussian 密度积分得到：
#eqn("3.2a.2", $ M_(tilde(w))(tilde(t)) = EE[e^((tilde(t) tilde(w)))] = EE[e^((tilde(t) L' tilde(X)))]. $)
注意该期望可由 (3.2a.1) 把 $tilde(T)^*$ 换成 $tilde(t) L^*$ 得到，故
#eqn("3.2a.3", $ M_(tilde(w))(tilde(t)) = e^((tilde(t)(L^* tilde(mu))) + 1/4 |tilde(t)|^2 (L^* Sigma L)}. $)
由 (2.1a.1)，$tilde(w) = L^* tilde(X)$ 是参数为 $L^* tilde(mu)$ 与 $L^* Sigma L$ 的单变量复 Gaussian。现考虑若干这样的线性函数：令 $tilde(Y) = A tilde(X)$，$A$ 为 $q times p$（$q <= p$）满秩 $q$ 矩阵。$tilde(Y)$ 的分布可如下确定：因 $tilde(Y)$ 是 $tilde(X)$ 的函数，可通过积分求其 mgf。$tilde(Y)$ 为 $q times 1$，取 $q times 1$ 参数向量 $tilde(U)$，则
#eqn("3.2a.4", $ M_(tilde(Y))(tilde(U)) = EE[e^((tilde(U)^* tilde(Y)))] = EE[e^((tilde(U)^* A tilde(X)))] = EE[e^(((A^* tilde(U))^* tilde(X)))]. $)
与 (3.2a.1) 比较可得
#eqn("3.2a.5", $ M_(tilde(Y))(tilde(U)) = e^((tilde(U)^* A tilde(mu)) + 1/4 (tilde(U)^* A) Sigma (A^* tilde(U))) = e^((tilde(U)^*(A tilde(mu))) + 1/4 tilde(U)^* (A Sigma A^*) tilde(U)), $)
即 $tilde(Y)$ 服从参数为 $A tilde(mu)$ 与 $A Sigma A^*$ 的 $q$ 元复 Gaussian 分布。于是有如下结果。

#thm("3.2a.1")[设 $tilde(X) ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$ 为 $p$ 元非奇异复正态向量。设 $A$ 为 $q times p$（$q <= p$）满秩 $q$ 常实或复矩阵，$tilde(Y) = A tilde(X)$。则
#eqn("3.2a.6", $ tilde(Y) ~ tilde(N)_q (A tilde(mu), A Sigma A^*), quad A Sigma A^* > O. $)]

考虑如下分块：$tilde(T)$ 为 $p times 1$，$tilde(T)_1$ 为 $r times 1$（$r <= p$），$tilde(X)_1$ 为 $r times 1$，$Sigma_11$ 为 $r times r$，$tilde(mu)^((1))$ 为 $r times 1$：
#ceq($ tilde(T) = mat(tilde(T)_1; tilde(T)_2), quad tilde(T)_1 = mat(tilde(t)_1; dots.v; tilde(t)_r), quad tilde(X) = mat(tilde(X)_1; tilde(X)_2), quad Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), quad tilde(mu) = mat(tilde(mu)^((1)); tilde(mu)^((2))). $)
令 $tilde(T)_2 = O$，则 $tilde(T)^* Sigma tilde(T) = tilde(T)_1^* Sigma_11 tilde(T)_1$，故 $tilde(X)_1$ 的 mgf 为
#eqn("3.2a.7", $ M_(tilde(X)_1)(tilde(T)_1) = e^((tilde(T)_1^* tilde(mu)^((1))) + 1/4 tilde(T)_1^* Sigma_11 tilde(T)_1). $)
这是 $r times 1$ 子向量 $tilde(X)_1$ 的 mgf，故 $tilde(X)_1$ 具有均值为 $tilde(mu)^((1))$、协方差矩阵为 $Sigma_11$ 的 $r$ 元复 Gaussian 密度。实或复 Gaussian 向量中个别变量可彼此置换，只要对均值向量和协方差矩阵作相应置换。因此 $tilde(X)$ 的所有分量子集都是复 Gaussian 分布：当 $tilde(X)$ 为 $p$ 元复 Gaussian 时，任取 $r$ 个分量（$r = 1, dots, p$）仍为复 Gaussian。

若 (3.2a.1) 的 mgf 中 $Sigma_12 = O$（$Sigma_21 = Sigma_12^* = O$），则 $Sigma = "diag"(Sigma_11, Sigma_22)$ 分块对角，且 $ (tilde(T)^* tilde(mu)) = (tilde(T)_1^* tilde(mu)^((1))) + (tilde(T)_2^* tilde(mu)^((2)))$，$tilde(T)^* Sigma tilde(T) = tilde(T)_1^* Sigma_11 tilde(T)_1 + tilde(T)_2^* Sigma_22 tilde(T)_2$。于是 $M_(tilde(X))(tilde(T))$ 成为 $tilde(X)_1$ 与 $tilde(X)_2$ 的 mgf 之积，即 $Sigma_12 = O$ 时 $tilde(X)_1$ 与 $tilde(X)_2$ 独立分布。

#thm("3.2a.2")[设 $tilde(X) ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$ 为非奇异复 Gaussian 向量。按上述方式分块 $tilde(X), tilde(mu), tilde(T), Sigma$。则子向量 $tilde(X)_1$ 与 $tilde(X)_2$ 作为复 Gaussian 向量独立分布，当且仅当 $Sigma_12 = O$ 或等价地 $Sigma_21 = O$。]

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.2]

#numlist((
  [构造一个 $2 times 2$ 实正定矩阵 $A$，写出以 $A$ 为协方差矩阵的二元实 Gaussian 密度。],
  [构造一个 $2 times 2$ Hermitian 正定矩阵 $B$，再构造一个复二元 Gaussian 密度，显式写出指数与规范化常数。],
  [构造一个 $3 times 3$ 实正定矩阵 $A$，以 $A$ 为协方差矩阵创建一个实三元 Gaussian 密度，显式写出指数与规范化常数。],
  [对复 Gaussian 情形重做习题 3.2.3。],
  [设 $p times 1$ 实向量随机变量服从 $p$ 元实非奇异 Gaussian 密度 $X ~ N_p (mu, Sigma)$，$Sigma > O$。设 $L$ 为 $p times 1$ 常向量，$u = L' X = X' L$ 为 $X$ 的线性函数。证明 $EE[u] = L' mu$，$"Var"(u) = L' Sigma L$，且 $u$ 是参数为 $L' mu$、$L' Sigma L$ 的单变量 Gaussian。],
  [证明习题 3.2.5 中 $u$ 的 mgf 为 $M_u (t) = e^(t(L' mu) + t^2/2 L' Sigma L)$。],
  [习题 3.2.5 与 3.2.6 在非奇异复 Gaussian 情形中的相应结果是什么？],
  [设 $X ~ N_p (O, Sigma)$，$Sigma > O$ 为实 $p$ 元非奇异 Gaussian 向量。令 $u_1 = X' Sigma^(-1) X$，$u_2 = X' X$，推导 $u_1$ 与 $u_2$ 的密度。],
  [利用变量替换证明定理 3.2.1。〔提示：用矩阵 $B$ 增广矩阵 $A$，使 $C = mat(A; B)$ 为 $p times p$ 非奇异矩阵。推导 $Y = C X$ 的密度，再由此得 $A X$ 的边缘密度。〕],
  [通过构造反例或其他方式，证明：设实标量随机变量 $x_1, x_2$ 满足 $x_1 ~ N_1 (mu_1, sigma_1^2)$（$sigma_1 > 0$）、$x_2 ~ N_1 (mu_2, sigma_2^2)$（$sigma_2 > 0$）且 $"Cov"(x_1, x_2) = 0$，则其联合密度不必是二元正态。],
  [把习题 3.2.10 推广到 $p$ 维向量 $X_1, X_2$。],
  [把习题 3.2.10 与 3.2.11 推广到复域。],
))
