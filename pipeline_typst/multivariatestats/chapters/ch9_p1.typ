#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[9.1　引言]

沿用前几章记号。小写字母 $x, y, dots$ 表示实标量变量（数学变量或随机变量）。大写字母 $X, Y, dots$ 表示实矩阵变量（无论方阵还是矩形矩阵）的数学变量或随机变量。在 $tilde(x), tilde(y), tilde(X), tilde(Y)$ 等字母上加波浪号表示复域变量。常矩阵如 $A, B, C$ 不加波浪号，除非要强调矩阵位于复域。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；复域中 $A$ 的行列式的绝对值或模记作 $|det(A)|$。除另作说明外，方阵的阶取为 $p times p$。当 $A$ 为复域中满秩矩阵时，$A A^*$ 为 Hermitian 正定矩阵，星号表示矩阵的复共轭转置。此外，$d X$ 表示矩阵 $X$ 中全部不同微分的楔积。设 $p times q$ 矩阵 $X = (x_(i j))$，其中 $x_(i j)$ 为不同实标量变量，则 $d X = ∧.c_(i=1)^p ∧.c_(j=1)^q d x_(i j)$。对于复矩阵 $tilde(X) = X_1 + i X_2$，$i = sqrt(-1)$，其中 $X_1, X_2$ 为实矩阵，有 $d tilde(X) = d X_1 ∧ d X_2$。

主成分分析所需的理论已在第 1 章引入，即在约束条件下优化实二次型的问题。我们将针对一个实际情境来表述该问题：在一项研究中选出最“相关”的变量。设想一位科学家希望用某些指标构造一个“健康良好”指数。在从关于年龄组、种族背景与环境条件等多种因素同质的一个总体中抽取个体随机样本后，她成功获得了 $p = 15$ 个变量的测量值，例如 $x_1$：体重，$x_2$：收缩压，$x_3$：血糖水平，$x_4$：身高。现在她面临一个困境：变量过多，其中一些可能与她的研究无关。因此需要一种舍弃不重要变量的方法，从而减少变量个数，并可能便于解释结果。那么在任何此类研究中，最相关的变量可能是什么？如果某变量 $x_j$ 的全部观测值都集中在某个值 $mu_j$ 附近，则该变量或多或少是预先确定的。例如，假设研究组中个体的身高都在 1.8 米附近，而另一方面，体重测量值则相对分散。因此，身高与此项研究的关系并不特别重要，而体重则重要。据此可采用如下准则：变量的方差越大，该变量越相关。设 $p times 1$ 向量 $X$（$X' = (x_1, dots, x_p)$）包含所有可测量的变量。设 $X$ 相关的协方差矩阵为 $Sigma$，即 $"Cov"(X) = Sigma$。由于线性函数也包含单个变量，可考虑如下线性函数：$u = a_1 x_1 + dots.c + a_p x_p = A' X = X' A$，撇号表示转置，其中
#eqn("9.1.1", $ X = mat(x_1; x_2; dots.v; x_p), quad A = mat(a_1; a_2; dots.v; a_p) quad "and" quad Sigma = (sigma_(i j)) = mat(sigma_11, sigma_12, dots.c, sigma_(1 p); sigma_21, sigma_22, dots.c, sigma_(2 p); dots.v, dots.v, dots.c, dots.v; sigma_(p 1), sigma_(p 2), dots.c, sigma_(p p)). $)
于是
#eqn("9.1.2", $ "Var"(u) = "Var"(A' X) = "Var"(X' A) = A' Sigma A. $)

#heading(level: 2, outlined: true, bookmarked: true)[9.2　主成分]

下面将进一步说明，推导主成分的核心目标是最大化 $A' Sigma A$。若不对 $A$ 施加某种约束，这一做法确实没有意义，因为对任意向量 $A$，$A' Sigma A$ 的最小值在零处取得，最大值为 $+infinity$，其中 $Sigma = EE[X - EE(X)][X - EE(X)]'$ 为正定或半正定矩阵。由于 $Sigma$ 对称半正定，其特征值（记作 $lambda_1 >= lambda_2 >= dots.c >= lambda_p >= 0$）为实数。此外，由于 $Sigma$ 对称，存在正交矩阵 $P$（$P P' = I$，$P' P = I$）使
#eqn("9.2.1", $ P' Sigma P = "diag"(lambda_1, dots, lambda_p) equiv Lambda = mat(lambda_1, 0, dots.c, 0; 0, lambda_2, dots.c, 0; dots.v, dots.v, dots.c, dots.v; 0, 0, dots.c, lambda_p) $)
以及
#eqn("9.2.2", $ Sigma = P Lambda P' = lambda_1 P_1 P'_1 + dots.c + lambda_p P_p P'_p, $)
其中 $P_1, dots, P_p$ 构成 $P$ 的列，$P_i$ 表示对应于 $lambda_i$ 的归一化特征向量，$i = 1, dots, p$；例如参见 Mathai 与 Haubold (2017a)。注意所有实对称矩阵（包括有重特征值的矩阵）都可对角化。由于 $A$ 任意时优化问题无意义，最优化的搜索将限制在满足 $A' A = 1$ 的向量 $A$ 上，即位于 $Re^p$ 单位球面上的向量。不失一般性，可选择线性函数的系数使其系数向量的欧氏范数为 1，此时最小值与最大值都存在。因此问题可重述如下：
#ceq($ "Maximize" quad A' Sigma A quad "subject to" quad A' A = 1. quad "(i)" $)
我们借助 Lagrange 乘子法在约束 $A' A = 1$ 下优化 $A' Sigma A$。令
#ceq($ phi_1 = A' Sigma A - lambda (A' A - 1) quad "(ii)" $)
其中 $lambda$ 为 Lagrange 乘子。对 $A$ 求导并令结果为零向量（向量/矩阵导数在第 1 章及 Mathai 1997 中讨论），有
#ceq($ (partial phi_1)/(partial A) = O => 2 Sigma A - 2 lambda A = O => Sigma A = lambda A. quad "(iii)" $)
用 $A'$ 左乘 (iii)，得
#eqn("9.2.3", $ A' Sigma A = lambda A' A = lambda. $)
为使 (iii) 中 $A$ 有非零解，系数矩阵 $Sigma - lambda I$ 必须奇异，或等价地其行列式必须为零，即 $|Sigma - lambda I| = 0$，这意味着 $lambda$ 是 $Sigma$ 的特征值，$A$ 为相应特征向量。因此由 (9.2.3)，在 $A' A = 1$ 下二次型 $A' Sigma A$ 的最大值为 $Sigma$ 的最大特征值：
#ceq($ max_(A' A = 1) [A' Sigma A] = lambda_1 = Sigma "的最大特征值". $)
类似地，
#eqn("9.2.4", $ min_(A' A = 1) [A' Sigma A] = lambda_p = Sigma "的最小特征值". $)
由于 $"Var"(A' X) = A' Sigma A = lambda$，在向量 $A$ 归一化时，与线性组合 $A' X$ 相关的最大方差等于 $Sigma$ 的最大特征值 $lambda_1$；令 $A_1$ 为对应于 $lambda_1$ 的归一化（$A'_1 A_1 = 1$）特征向量，则 $u_1 = A'_1 X$ 是 $X$ 中方差最大的线性组合。因此 $u_1$ 称为第一主成分，它是 $X$ 中方差最大的线性函数。虽然已归一化，向量 $A_1$ 并不唯一，因为 $(-A_1)'(-A_1)$ 也等于 1。为确保唯一性，要求 $A_1$ 的第一个非零元素为正，其他 $p - 1$ 个归一化特征向量也如此。回忆 $Sigma$ 为实对称矩阵，故 $lambda_j$ 为实数，相应特征向量也为实向量。考虑次大特征值 $lambda_2$，确定相应归一化特征向量 $A_2$，则 $u_2 = A'_2 X$ 将是第二主成分。由于把 $Sigma$ 对角化为其特征值对角矩阵的矩阵 $P$ 是正交矩阵，归一化特征向量 $A_1, A_2, dots, A_p$ 必然相互正交，这意味着相应主成分 $u_1 = A'_1 X, u_2 = A'_2 X, dots, u_p = A'_p X$ 将不相关。看看是否可用上述程序得到不相关的归一化特征向量。构造 $A_2$ 时，可附加条件：$A' X$ 应与 $A'_1 X$ 不相关，且 $A'_1 Sigma A_1 = lambda_1$ 为 $Sigma$ 的最大特征值。$A' X$ 与 $A'_1 X$ 之间的协方差为
#eqn("9.2.5", $ "Cov"(A' X, A'_1 X) = A' "Cov"(X) A_1 = A' Sigma A_1 = A'_1 Sigma A. $)
因此可要求 $A' Sigma A_1 = A'_1 Sigma A = 0$。然而，
#ceq($ 0 = A' Sigma A_1 = A' (Sigma A_1) = A' lambda_1 A_1 = lambda_1 A' A_1 => A' A_1 = 0. quad "(iv)" $)
注意 $lambda_1 > 0$，因为若最大特征值等于零，则 $Sigma$ 为零矩阵，此时已无最优化问题可解。考虑
#ceq($ phi_2 = A' Sigma A - 2 mu_1 (A' Sigma A_1 - 0) - mu_2 (A' A - 1) quad "(v)" $)
其中 $mu_1$ 与 $mu_2$ 为 Lagrange 乘子。现在对 $A$ 求导并令结果为零向量，有
#ceq($ (partial phi_2)/(partial A) = O => 2 Sigma A - 2 mu_1 (Sigma A_1) - 2 mu_2 A = O. quad "(vi)" $)
用 $A'_1$ 左乘 (vi)，得
#ceq($ A'_1 Sigma A - mu_1 A'_1 Sigma A_1 - mu_2 A'_1 A = 0 => 0 - mu_1 lambda_1 - 0 => mu_1 = 0, quad "(vii)" $)
这表明附加的与 $u_1 = A'_1 X$ 不相关的条件实属多余。确定 $A_j$ 时，可要求 $A' X$ 与主成分 $u_1 = A'_1 X, dots, u_(j-1) = A'_(j-1) X$ 不相关；然而结果表明，在 $A' A = 1$ 下优化 $A' Sigma A$ 时这些条件都成为冗余。因此，确定 $Sigma$ 的第 $j$ 大特征值对应的归一化特征向量 $A_j$（其第一个非零元素为正）后，构造第 $j$ 主成分 $u_j = A'_j X$，它必然与前面的主成分不相关。此时产生的问题是：是否需要全部 $u_1, dots, u_p$，还是其子集就够了？例如，当主成分 $u_j = A'_j X$ 的方差（即 $lambda_j$）低于预定阈值时，可中止计算；此时可把其余主成分 $u_(j+1), dots, u_p$ 视为不重要，省略相关计算。这样，原变量个数 $p$ 缩减为 $j < p$ 个主成分，实现了变量个数的减少。不过变量个数的这种减少可视为一种折衷，因为新变量是所有原变量的线性函数，因而在实际情境中可能不那么易于解释。其他缺点将在下一节考虑。注意到由于 $"Var"(u_j) = lambda_j$（$j = 1, dots, p$），比例为
#eqn("9.2.6", $ nu_1 = lambda_1/(sum_(j=1)^p lambda_j) = "the proportion of the total variation accounted for by" u_1, $)
以及令 $r < p$，
#eqn("9.2.7", $ nu_r = (sum_(j=1)^r lambda_j)/(sum_(j=1)^p lambda_j) = "the proportion of total variation accounted for by" u_1, dots, u_r. $)
若 $nu_1 = 0.7$，则 $nu_1$ 占原变量总变异的 70%，或总变异的 70% 来自第一主成分。若 $r = 3$ 且 $nu_3 = 0.99$，则前三个主成分之和占总变异的 99%。也可用此总变异百分比作为确定主成分的停止规则。例如，当 (9.2.7) 的 $nu_r$ 大于或等于 95% 时，可中止对 $u_r$ 之后主成分的确定。

#exmp("9.2.1")[尽管减少变量个数是主成分分析的主要目标，为便于说明，我们考虑涉及三个变量（即 $p = 3$）的情形。计算与如下协方差矩阵相关的主成分：
#ceq($ V = mat(3, -1, 0; -1, 3, 1; 0, 1, 3). $)]

#sol[验证 $V$ 正定。$V = V'$ 的顺序主子式为
#ceq($ |(3)| &= 3 > 0, quad abs(mat(3, -1; -1, 3)) \
    &= 3^2 - (-1)^2 \
    &= 8 > 0, quad abs(mat(3, -1, 0; -1, 3, 1; 0, 1, 3)) \
    &= 3[3^2 - (-1)^2] - (-1)[(-1)(3) - 0] \
    &= 21 > 0, $)
故 $V > O$。计算 $V$ 的特征值。考虑方程 $|V - lambda I| = 0 => (3 - lambda)[(3 - lambda)^2 - 1] - (3 - lambda) = 0 => (3 - lambda)[(3 - lambda)^2 - 2] = 0 => (3 - lambda)(3 - lambda plus.minus sqrt(2)) = 0$。因此特征值为 $lambda_1 = 3 + sqrt(2)$，$lambda_2 = 3$，$lambda_3 = 3 - sqrt(2)$。计算对应于 $lambda_1 = 3 + sqrt(2)$ 的特征向量。考虑 $(V - lambda_1 I) X = O$，即
#ceq($ mat(3 - lambda_1, -1, 0; -1, 3 - lambda_1, 1; 0, 1, 3 - lambda_1) mat(x_1; x_2; x_3) = mat(0; 0; 0). quad "(i)" $)
(i) 中有三个关于 $x_j$ 的线性方程。由于矩阵 $V - lambda I$ 奇异，只需考虑这三个线性方程中的任意两个来求解。令第一个方程为 $-sqrt(2) x_1 - x_2 = 0 => x_2 = -sqrt(2) x_1$，第二个方程为 $-x_1 - sqrt(2) x_2 + x_3 = 0 => -x_1 + 2 x_1 + x_3 = 0 => x_3 = -x_1$。一个解为 $X_1 = mat(1; -sqrt(2); -1)$，归一化后为 $A_1 = 1/2 mat(1; -sqrt(2); -1)$。注意到 $X_1$ 也满足 (i) 中的第三个方程，且
#ceq($ A'_1 V A_1 &= 1/4 mat(1, -sqrt(2), -1) mat(3, -1, 0; -1, 3, 1; 0, 1, 3) mat(1; -sqrt(2); -1) \
    &= 1/4 [3(1)^2 + 3(-sqrt(2))^2 + 3(-1)^2 - 2(1)(-sqrt(2)) + 2(-sqrt(2))(-1)] \
    &= 3 + sqrt(2) \
    &= lambda_1. $)
因此第一主成分（记作 $u_1$）为
#ceq($ u_1 = A'_1 X = 1/2 [x_1 - sqrt(2) x_2 - x_3]. quad "(ii)" $)
现在考虑对应于 $lambda_2 = 3$ 的特征向量。$(V - lambda_2 I) X = O$ 给出第一个方程 $-x_2 = 0 => x_2 = 0$，第三个方程给出 $-x_1 + x_3 = 0 => x_1 = x_3$。因此 $X$ 的一个解为 $X_2 = mat(1; 0; 1)$，其归一化形式为 $A_2 = 1/sqrt(2) mat(1; 0; 1)$，故第二主成分为
#ceq($ u_2 = 1/sqrt(2) [x_1 + x_3]. quad "(iii)" $)
容易验证 $A'_2 V A_2 = 3 = lambda_2$。现在求对应于特征值 $lambda_3 = 3 - sqrt(2)$ 的特征向量。考虑线性方程组 $(V - lambda_3 I) X = O$。第一个方程为 $sqrt(2) x_1 - x_2 = 0 => x_2 = sqrt(2) x_1$，第三个方程为 $x_2 + sqrt(2) x_3 = 0 => x_2 = -sqrt(2) x_3$。一个解为 $X_3 = mat(1; sqrt(2); -1)$，其归一化形式为 $A_3 = 1/2 mat(1; sqrt(2); -1)$。于是第三主成分为
#ceq($ u_3 = 1/2 [x_1 + sqrt(2) x_2 - x_3]. quad "(iv)" $)
容易验证 $A'_3 V A_3 = lambda_3 = 3 - sqrt(2)$。同样，
#ceq($ "Var"(u_1) = 1/4 ["Var"(x_1) + 2 "Var"(x_2) + "Var"(x_3) - 2 sqrt(2) "Cov"(x_1, x_2) - 2 "Cov"(x_1, x_3) + 2 sqrt(2) "Cov"(x_2, x_3)] $)
#ceq($ = 1/4 [3 + 2 times 3 + 3 + 2 sqrt(2)(-1) - 2(0) + 2 sqrt(2)] = 1/4 [3 times 4 + 4 sqrt(2)] = 3 + sqrt(2) = lambda_1. $)
类似计算可确认 $"Var"(u_2) = 3 = lambda_2$，$"Var"(u_3) = 2 - sqrt(2) = lambda_3$。现在考虑 $u_1$ 与 $u_2$ 之间的协方差：
#ceq($ "Cov"(u_1, u_2) = 1/sqrt(2) ["Var"(x_1) + "Cov"(x_1, x_3) - sqrt(2) "Cov"(x_1, x_2) - sqrt(2) "Cov"(x_2, x_3) - "Cov"(x_3, x_1) - "Var"(x_3)] $)
#ceq($ = 1/4 [3 + 0 + sqrt(2) - sqrt(2) - 0 - 0 - 3] = 0. $)
同样可验证 $"Cov"(u_1, u_3) = 0$ 与 $"Cov"(u_2, u_3) = 0$。注意 $u_1, u_2, u_3$ 分别占总变异的 49.1%、33.3% 与 17.6%。由于这些比例都不算很小，三个主成分都有意义，此情形不宜减少原变量个数。尽管变量个数仍相同，但 $u_j$（$j = 1, 2, 3$）互不相关，而原变量并非如此。]

#heading(level: 2, outlined: true, bookmarked: true)[9.3　构造主成分时应注意的问题]

由于方差与协方差以测量单位表示，主成分也依赖于各变量的测量尺度。若改变测量单位，主成分将不同。设 $x_j$ 乘以实标量常数 $d_j$（$j = 1, dots, p$），其中一些 $d_j$ 不等于 1。这等价于改变某些变量的测量单位。令
#eqn("9.3.1", $ X = mat(x_1; dots.v; x_p), quad Y = mat(d_1 x_1; dots.v; d_p x_p) = D X, quad D = mat(d_1, 0, dots.c, 0; 0, d_2, dots.c, 0; dots.v, dots.v, dots.c, dots.v; 0, 0, dots.c, d_p), $)
并考虑线性函数 $A' X$ 与 $A' Y$。则
#eqn("9.3.2", $ "Var"(A' X) = A' Sigma A, quad "Var"(A' Y) = A' "Var"(D X) A = A' D Sigma D A. $)
由于 $Sigma$ 与 $D Sigma D$ 的特征值不同，相应主成分也不同；若原变量以各种测量单位测量，最好尝试将其标准化。令 $R$ 表示尺度不变的相关矩阵，注意协方差矩阵 $Sigma = Sigma_1 R Sigma_1$，其中 $Sigma_1 = "diag"(sigma_1, dots, sigma_p)$，$sigma_j^2$ 为 $x_j$ 的方差，$j = 1, dots, p$。因此，若用各变量标准差之逆对原变量缩放，即 $x_j/sigma_j$，或等价地通过变换 $Sigma_1^(-1) X$，所得协方差矩阵为 $"Cov"(Sigma_1^(-1) X) = R$，即相关矩阵。相应地，使用 $R$ 而非 $Sigma$ 构造主成分将缓解测量尺度带来的问题。

若 $lambda_1, dots, lambda_p$ 是 $Sigma$ 的特征值，则 $lambda_1^k, dots, lambda_p^k$ 是 $Sigma^k$ 的特征值。此外，$lambda$ 与 $lambda^k$ 共享相同特征向量。注意当 $lambda_i$ 互不相同且大于 1 时，集合 $(lambda_1^k, dots, lambda_p^k)$ 与集合 $(lambda_1, dots, lambda_p)$ 相比分离得更好。因此，在某些情形下，对适当的 $k$ 值使用 $Sigma^k$ 而非 $Sigma$ 构造主成分可能更好。注意到在某些情形下，难以对作为原 $x_1, dots, x_p$ 线性函数的主成分给出物理解释。不过它们有时仍有启发意义，例如指出某些变量的平均值（如前个数值例中的 $u_2$），或引出两组变量之间的对比（如前个数值例中的 $u_3$，它把 $x_3$ 与 $x_1, x_2$ 对立）。为说明如何确定相关矩阵的特征值，重新考察例 9.2.1，其中各 $x_j$ 的方差（或协方差矩阵的对角元）都等于 3。因此此情形相关矩阵为 $R = 1/3 V$，$R$ 的特征值为 $V$ 的特征值的 $1/3$。不过归一化特征向量与 $V$ 的相同，因此主成分不变。下面考虑协方差矩阵对角元不同的例子。

#exmp("9.3.1")[设 $X' = (x_1, x_2, x_3)$，其中 $x_j$ 为实标量随机变量。计算由 $X$ 的相关矩阵 $R$ 得出的主成分，其中
#ceq($ R = mat(1, 0, 1/sqrt(6); 0, 1, -1/sqrt(6); 1/sqrt(6), -1/sqrt(6), 1). $)]

#sol[计算 $R$ 的特征值。考虑方程
#ceq($ |R - lambda I| = 0 => (1 - lambda)[(1 - lambda)^2 - 1/6] - 1/sqrt(6)[-1/sqrt(6)(1 - lambda)] = 0 => (1 - lambda)[(1 - lambda)^2 - 1/3] = 0. $)
因此特征值为 $lambda_1 = 1 + 1/sqrt(3)$，$lambda_2 = 1$，$lambda_3 = 1 - 1/sqrt(3)$。计算对应于 $lambda_1 = 1 + 1/sqrt(3)$ 的特征向量。考虑方程组 $(R - lambda_1 I) X = O$。第一个方程为 $-1/sqrt(3) x_1 + 1/sqrt(6) x_3 = 0 => x_1 = 1/sqrt(2) x_3$，第二个方程为 $-1/sqrt(3) x_2 - 1/sqrt(6) x_3 = 0 => x_2 = -1/sqrt(2) x_3$。取 $x_3 = sqrt(2)$，则对应于 $lambda_1$ 的特征向量为 $X_1 = mat(1; -1; sqrt(2))$，其归一化形式为 $A_1 = 1/2 mat(1; -1; sqrt(2))$。验证第三个方程也被 $X_1$ 或 $A_1$ 满足：由于 $1/sqrt(6) + 1/sqrt(6) - sqrt(2)/sqrt(3) = 0$，确实如此；第一主成分确为 $u_1 = 1/2 [x_1 - x_2 + sqrt(2) x_3]$。同样，$u_1$ 的方差等于 $lambda_1$：
#ceq($ "Var"(u_1) = 1/4 ["Var"(x_1) + "Var"(x_2) + 2 "Var"(x_3) - 2 "Cov"(x_1, x_2) + 2 sqrt(2) "Cov"(x_1, x_3) - 2 sqrt(2) "Cov"(x_2, x_3)] $)
#ceq($ = 1/4 [1 + 1 + 2 + 2/sqrt(6) + 2/sqrt(6)] = 1 + 1/sqrt(3) = lambda_1. $)
计算对应于特征值 $lambda_2 = 1$ 的特征向量。考虑线性方程组 $(R - lambda_2 I) X = O$。第一个方程 $(1/sqrt(6)) x_3 = 0$ 给出 $x_3 = 0$，第二个方程也给出 $x_3 = 0$；至于第三个方程，$x_1/sqrt(6) - x_2/sqrt(6) = 0 => x_1 = x_2$。令 $x_1 = 1$，一个特征向量为 $X_2 = mat(1; 1; 0)$，其归一化形式为 $A_2 = 1/sqrt(2) mat(1; 1; 0)$。因此第二主成分为 $u_2 = 1/sqrt(2) [x_1 + x_2]$。对 $lambda_3$，考虑方程组 $(R - lambda_3 I) X = O$，其第一个方程为 $1/sqrt(3) x_1 + 1/sqrt(6) x_3 = 0 => x_1 = -1/sqrt(2) x_3$，第二个方程为 $x_2/sqrt(3) + x_3/sqrt(6) = 0 => x_2 = 1/sqrt(2) x_3$。令 $x_3 = sqrt(2)$，对应于 $lambda_3$ 的特征向量为 $X_3 = mat(-1; 1; sqrt(2))$，其归一化形式为 $A_3 = 1/2 mat(-1; 1; sqrt(2))$。为使矩阵 $[A_1, A_2, A_3]$ 唯一确定，可将 $A_3$ 乘以 $-1$，使第一个非零元素为正。因此第三主成分为 $u_3 = 1/2 [x_1 - x_2 - sqrt(2) x_3]$。如 $u_1$ 情形所示，也可验证 $"Var"(u_2) = 1 = lambda_2$，$"Var"(u_3) = lambda_3 = 1 - 1/sqrt(3)$，$"Cov"(u_1, u_2) = 0$，$"Cov"(u_1, u_3) = 0$，$"Cov"(u_2, u_3) = 0$。注意到
#ceq($ lambda_1/(lambda_1 + lambda_2 + lambda_3) = (1 + 1/sqrt(3))/3 approx 0.525, quad (lambda_1 + lambda_2)/(lambda_1 + lambda_2 + lambda_3) = (2 + 1/sqrt(3))/3 approx 0.859. $)
因此几乎 53% 的总变异由第一主成分解释，近 86% 的总变异来自前两个主成分。]

#heading(level: 2, outlined: true, bookmarked: true)[9.4　主成分向量]

注意到矩阵的行列式是其特征值之积，迹是其特征值之和，即 $|Sigma| = lambda_1 dots.c lambda_p$，$"tr"(Sigma) = lambda_1 + dots.c + lambda_p$。如前所述，协方差矩阵的行列式对应于 Wilks 的广义方差概念。让我们考虑主成分向量。主成分为 $u_j = A'_j X$，$"Var"(u_j) = A'_j Sigma A_j = lambda_j$，$j = 1, dots, p$，且对所有 $i != j$ 有 $"Cov"(u_i, u_j) = 0$。因此
#eqn("9.4.1", $ U = mat(u_1; dots.v; u_p) = mat(A'_1 X; dots.v; A'_p X) => "Cov"(U) = Lambda = mat(lambda_1, 0, dots.c, 0; 0, lambda_2, dots.c, 0; dots.v, dots.v, dots.c, dots.v; 0, 0, dots.c, lambda_p). $)
协方差矩阵的行列式是乘积 $lambda_1 dots.c lambda_p$，其迹是和 $lambda_1 + dots.c + lambda_p$。于是有如下结果：

#thm("9.4.1")[设 $X$ 为 $p times 1$ 实向量，其相关协方差矩阵为 $Sigma$。记 $X$ 的主成分为 $u_j = A'_j X$，$"Var"(u_j) = A'_j Sigma A_j = lambda_j = Sigma$ 的第 $j$ 大特征值，$U' = (u_1, dots, u_p)$，$"Cov"(U) equiv Sigma_u$。则 $|Sigma_u| = |Sigma| = "特征值之积" lambda_1 dots.c lambda_p$，且 $"tr"(Sigma_u) = "tr"(Sigma) = "特征值之和" lambda_1 + dots.c + lambda_p$。注意到行列式、特征值与迹关于坐标轴的正交变换或旋转不变。]

令 $A = [A_1, A_2, dots, A_p]$。则
#eqn("9.4.2", $ Sigma A = A Lambda, quad A' A = I, quad A' Sigma A = Lambda. $)
注意 $U' = (u_1, dots, u_p)$，其中 $u_1, dots, u_p$ 线性无关。到目前为止尚未对 $p times 1$ 向量 $X$ 假设任何分布。若 $p times 1$ 向量 $X$ 具有 $p$ 元非奇异 Gaussian 分布，即 $X ~ N_p (O, Sigma)$，$Sigma > O$，则
#eqn("9.4.3", $ u_j ~ N_1 (0, lambda_j), quad U ~ N_p (O, Lambda). $)
由于主成分涉及方差或协方差，它们不含任何位置参数，故不失一般性可取均值向量为零向量。于是按假设 $EE[u_j] = 0$，$"Var"(u_j) = A'_j Sigma A_j = lambda_j$，$j = 1, dots, p$，且 $"Cov"(U) = Lambda = "diag"(lambda_1, dots, lambda_p)$。相应地，$lambda_1/(lambda_1 + dots.c + lambda_p)$ 是最大特征值 $lambda_1$ 所解释的总方差比例，其中 $lambda_1$ 等于第一主成分的方差。类似地，$(lambda_1 + dots.c + lambda_r)/(lambda_1 + dots.c + lambda_p)$ 是前 $r$ 个主成分所占总方差的比例，$r <= p$。

#exmp("9.4.1")[设 $X ~ N_3 (mu, Sigma)$，$Sigma > O$，其中
#ceq($ X = mat(x_1; x_2; x_3), quad mu = mat(1; 0; -1), quad Sigma = mat(2, 0, 1; 0, 2, -1; 1, -1, 3). $)
求 $X$ 的主成分的密度。]

#sol[先确定 $Sigma$ 的特征值。考虑方程
#ceq($ |Sigma - lambda I| &= 0 \
    &=> abs(mat(2 - lambda, 0, 1; 0, 2 - lambda, -1; 1, -1, 3 - lambda)) \
    &= 0 \
    &=> (2 - lambda)[(2 - lambda)(3 - lambda) - 1] - (2 - lambda) \
    &= 0 \
    &=> (2 - lambda)[lambda^2 - 5 lambda + 4] \
    &= 0 \
    &=> lambda_1 \
    &= 4, quad lambda_2 \
    &= 2, quad lambda_3 \
    &= 1. $)
计算对应于 $lambda_1 = 4$ 的特征向量。考虑线性方程组 $(Sigma - lambda_1 I) X = O$，其第一个方程给出 $-2 x_1 + x_3 = 0$ 或 $x_1 = 1/2 x_3$，第二个方程 $-2 x_2 - x_3 = 0$ 给出 $x_2 = -1/2 x_3$。取 $x_3 = 2$，一个解为 $X_1 = mat(1; -1; 2)$，其归一化形式为 $A_1 = 1/sqrt(6) mat(1; -1; 2)$。因此第一主成分为 $u_1 = A'_1 X = 1/sqrt(6) [x_1 - x_2 + 2 x_3]$，其中 $EE[u_1] = 1/sqrt(6) [1 - 0 - 2] = -1/sqrt(6)$，且
#ceq($ "Var"(u_1) &= 1/6 ["Var"(x_1) + "Var"(x_2) + 4 "Var"(x_3) - 2 "Cov"(x_1, x_2) + 4 "Cov"(x_1, x_3) - 4 "Cov"(x_2, x_3)] \
    &= 1/6 [2 + 2 + 4 times 3 - 2(0) + 4(1) - 4(-1)] \
    &= 4 \
    &= lambda_1. $)
由于 $u_1$ 是正态变量的线性函数，$u_1$ 具有如下 Gaussian 分布：
#ceq($ u_1 ~ N_1 (-1/sqrt(6), 4). $)
计算对应于 $lambda_2 = 2$ 的特征向量。考虑方程组 $(Sigma - lambda_2 I) X = O$，其第一、第二个方程给出 $x_3 = 0$，第三个方程 $x_1 - x_2 + x_3 = 0$ 给出 $x_1 = x_2$。因此一个解为 $X_2 = mat(1; 1; 0)$，其归一化形式为 $A_2 = 1/sqrt(2) mat(1; 1; 0)$；第二主成分为 $u_2 = A'_2 X = 1/sqrt(2) [x_1 + x_2]$，其中 $EE[u_2] = 1/sqrt(2) [1 + 0] = 1/sqrt(2)$。验证 $u_2$ 的方差为 $lambda_2 = 2$：
#ceq($ "Var"(u_2) = 1/2 ["Var"(x_1) + "Var"(x_2) + 2 "Cov"(x_1, x_2)] = 1/2 [2 + 2 + 2(0)] = 2 = lambda_2. $)
因此 $u_2$ 具有如下实一元正态分布：
#ceq($ u_2 ~ N_1 (1/sqrt(2), 2). $)
最后构造与 $lambda_3 = 1$ 相关的特征向量。考虑线性方程组 $(Sigma - lambda_3 I) X = O$。此情形第一个方程为 $x_1 + x_3 = 0 => x_1 = -x_3$，第二个方程为 $x_2 - x_3 = 0$ 或 $x_2 = x_3$。令 $x_3 = 1$。一个特征向量为 $X_3 = mat(-1; 1; 1)$，其归一化形式为 $A_3 = 1/sqrt(3) mat(-1; 1; 1)$。为确保矩阵 $[A_1, A_2, A_3]$ 的唯一性，可将 $A_3$ 乘以 $-1$，使第一个非零元素为正。于是第三主成分为 $u_3 = 1/sqrt(3) [x_1 - x_2 - x_3]$，其中 $EE[u_3] = 1/sqrt(3) [1 - 0 + 1] = 2/sqrt(3)$。$u_3$ 的方差确实等于 $lambda_3$，因为
#ceq($ "Var"(u_3) &= 1/3 ["Var"(x_1) + "Var"(x_2) + "Var"(x_3) - 2 "Cov"(x_1, x_2) - 2 "Cov"(x_1, x_3) + 2 "Cov"(x_2, x_3)] \
    &= 1/3 [2 + 2 + 3 - 2(0) - 2(1) + 2(-1)] \
    &= 1. $)
因此 $u_3 ~ N_1 (2/sqrt(3), 1)$。容易验证 $"Cov"(u_1, u_2) = 0$，$"Cov"(u_1, u_3) = 0$，$"Cov"(u_2, u_3) = 0$。相应地，令
#ceq($ U = mat(u_1; u_2; u_3) = mat(A'_1 X; A'_2 X; A'_3 X), quad "Cov"(U) = mat(A'_1 Sigma A_1, A'_1 Sigma A_2, A'_1 Sigma A_3; A'_2 Sigma A_1, A'_2 Sigma A_2, A'_2 Sigma A_3; A'_3 Sigma A_1, A'_3 Sigma A_2, A'_3 Sigma A_3) = mat(lambda_1, 0, 0; 0, lambda_2, 0; 0, 0, lambda_3). $)
同样，$Sigma A_j = lambda_j A_j$，$j = 1, 2, 3$，即
#ceq($ mat(2, 0, 1; 0, 2, -1; 1, -1, 3) mat(1/sqrt(6), 1/sqrt(2), 1/sqrt(3); -1/sqrt(6), 1/sqrt(2), -1/sqrt(3); 2/sqrt(6), 0, -1/sqrt(3)) = mat(1/sqrt(6), 1/sqrt(2), 1/sqrt(3); -1/sqrt(6), 1/sqrt(2), -1/sqrt(3); 2/sqrt(6), 0, -1/sqrt(3)) mat(4, 0, 0; 0, 2, 0; 0, 0, 1). $)
至此计算完毕。]

#heading(level: 3, outlined: true, bookmarked: true)[9.4.1　从不同视角看主成分]

设 $X$ 为 $p times 1$ 实向量，协方差矩阵 $"Cov"(X) = Sigma > O$。设 $EE(X) = O$。则 $X' Sigma^(-1) X = c > 0$ 通常称为集中椭球，中心位于坐标系原点，$X' X$ 为原点与该椭球面上一点 $X$ 之间距离的平方。当此距离平方有驻点时，定义此椭球的主轴。驻点通过在以 $X' Sigma^(-1) X = c > 0$ 为约束优化 $X' X$ 来确定。考虑
#ceq($ w = X' X - lambda (X' Sigma^(-1) X - c), quad (partial w)/(partial X) = O => 2 X - 2 lambda Sigma^(-1) X = O => Sigma^(-1) X = 1/lambda X => Sigma X = lambda X, quad "(i)" $)
其中 $lambda$ 为 Lagrange 乘子。由 (i) 可见 $lambda$ 是 $Sigma$ 的特征值，$X$ 是相应特征向量。令 $lambda_1 >= lambda_2 >= dots.c >= lambda_p > 0$ 为特征值，$A_1, dots, A_p$ 为相应特征向量，则 $A_1, dots, A_p$ 给出此集中椭球的主轴。由 (i) 得
#ceq($ c = A'_j Sigma^(-1) A_j = 1/lambda_j A'_j A_j => A'_j A_j = lambda_j c. $)
因此第 $j$ 条主轴的长度为 $2 sqrt(A'_j A_j) = 2 sqrt(lambda_j c)$。

作为另一种方法，考虑过原点的平面。此平面方程为 $beta' X = 0$，其中 $beta$ 为 $p times 1$ 常向量，$X$ 为坐标系的 $p times 1$ 向量。不失一般性，令 $beta' beta = 1$。设 $p times 1$ 向量 $Y$ 为欧氏空间中的一点。该点到平面的距离为 $beta' Y$。令 $Y$ 为随机点，$EE(Y) = O$，$"Cov"(Y) = Sigma > O$，则该点到平面的期望距离平方为 $EE[beta' Y]^2 = EE[beta' Y Y' beta] = beta' EE(Y Y') beta = beta' Sigma beta$。相应地，最接近点 $Y$ 的二维平面流形是系数向量 $beta$ 使 $beta' Sigma beta$ 在 $beta' beta = 1$ 下最小的平面。这再次导致主成分分析中遇到的特征值问题。
