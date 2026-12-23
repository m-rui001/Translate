#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[10.1　引言]

本章继续沿用相同记号。更具体地说，小写字母 $x, y, dots$ 表示实标量变量（数学变量或随机变量）。大写字母 $X, Y, dots$ 表示实矩阵变量（无论方阵还是矩形矩阵）的数学变量或随机变量。在 $tilde(x), tilde(y), tilde(X), tilde(Y)$ 等字母上方加波浪号表示复域变量。常矩阵如 $A, B, C$ 不加波浪号，除非要强调矩阵位于复域。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；复域中 $A$ 的行列式的绝对值或模记作 $|det(A)|$。除另作说明外，方阵的阶取为 $p times p$。当 $A$ 为复域中满秩矩阵时，$A A^*$ 为 Hermitian 正定矩阵，星号表示矩阵的复共轭转置。此外，$d X$ 表示矩阵 $X$ 中全部不同微分的楔积。设 $p times q$ 矩阵 $X = (x_(i j))$，其中 $x_(i j)$ 为不同实标量变量，则 $d X = ∧.c_(i=1)^p ∧.c_(j=1)^q d x_(i j)$。对于复矩阵 $tilde(X) = X_1 + i X_2$，$i = sqrt(-1)$，其中 $X_1, X_2$ 为实矩阵，有 $d tilde(X) = d X_1 ∧ d X_2$。

典型相关分析所需的理论已在第 1 章引入，包括在两个二次型约束下优化实双线性型的问题。此主题与预测问题有关。在回归分析中，目标是根据一组预先给定的实标量变量 $x_1, dots, x_k$ 寻求实标量变量 $y$ 的最佳预测函数。此前已确定，$y$ 关于 $x_1, dots, x_k$ 的回归，或在给定 $x_1, dots, x_k$ 值处 $y$ 的最佳预测子，是 $y$ 在指定 $x_1, dots, x_k$ 值处的条件期望，即 $EE[y | x_1, dots, x_k]$，其中 $EE$ 表示期望。此情形“最佳”理解为“最小均方”意义下。

现在考虑此问题的如下推广。设我们希望根据一组实标量变量 $x_1, dots, x_p$ 确定一组实标量变量 $y_1, dots, y_q$ 的最佳预测函数，其中 $p$ 不必等于 $q$。由于单个变量可由这些变量的线性函数得到，我们将把问题转化为由 $x_1, dots, x_p$ 的任意线性函数预测 $y_1, dots, y_q$ 的线性函数，反之亦然（若我们关心两组变量之间的关联）。令线性函数为 $u = alpha_1 x_1 + dots.c + alpha_p x_p = alpha' X$（$alpha' = (alpha_1, dots, alpha_p)$，$X' = (x_1, dots, x_p)$）与 $v = beta_1 y_1 + dots.c + beta_q y_q = beta' Y$（$beta' = (beta_1, dots, beta_q)$，$Y' = (y_1, dots, y_q)$），其中系数向量 $alpha$ 与 $beta$ 任意。下面给出两个线性函数情形“最佳预测子”的解释。作为准则，可利用最大联合散布，即用 $u$ 与 $v$ 之间协方差度量的联合变异，或等价地最大无尺度协方差，即 $u$ 与 $v$ 之间的相关系数，并优化此联合变异。给定实标量变量线性函数的性质，可得线性函数的方差与线性函数之间的协方差如下：
#ceq($ "Var"(u) = alpha' Sigma_11 alpha, quad "Var"(v) = beta' Sigma_22 beta, quad "Cov"(u, v) = alpha' Sigma_12 beta = beta' Sigma_21 alpha, quad Sigma'_12 = Sigma_21, $)
其中 $Sigma_11 > O$ 与 $Sigma_22 > O$ 分别为 $X$ 与 $Y$ 的方差协方差矩阵，$Sigma_12 = Sigma'_21$ 表示 $X$ 与 $Y$ 之间的协方差。令增广向量 $Z = mat(X; Y)$，其相关协方差矩阵为 $Sigma$，有
#ceq($ Sigma = "Cov" mat(X; Y) = mat("Cov"(X), "Cov"(X, Y); "Cov"(Y, X), "Cov"(Y)) equiv mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22). $)
我们的目标是最大化 $alpha' Sigma_12 beta = beta' Sigma_21 alpha$。当系数向量 $alpha$ 与 $beta$ 不受限制时，$alpha' Sigma_12 beta$ 的优化没有意义，因为该量可从 $-infinity$ 变化到 $infinity$。因此对系数向量施加约束 $alpha' Sigma_11 alpha = 1$ 与 $beta' Sigma_22 beta = 1$。相应地，数学问题是在 $alpha' Sigma_11 alpha = 1$ 与 $beta' Sigma_22 beta = 1$ 下优化 $alpha' Sigma_12 beta$。

令
#ceq($ w = alpha' Sigma_12 beta - rho_1/2 (alpha' Sigma_11 alpha - 1) - rho_2/2 (beta' Sigma_22 beta - 1) quad "(i)" $)
其中 $rho_1, rho_2$ 为 Lagrange 乘子。对 $alpha$ 与 $beta$ 求 $w$ 的导数并令结果为零向量。对 $beta$ 求导时，可利用等价形式 $beta' Sigma_21 alpha = alpha' Sigma_12 beta$。于是得到如下方程：
#ceq($ (partial)/(partial alpha) w = O => Sigma_12 beta - rho_1 Sigma_11 alpha = O quad "(ii)" $)
#ceq($ (partial)/(partial beta) w = O => Sigma_21 alpha - rho_2 Sigma_22 beta = O. quad "(iii)" $)
用 $alpha'$ 左乘 (ii)，用 $beta'$ 左乘 (iii)，并利用 $alpha' Sigma_11 alpha = 1$ 与 $beta' Sigma_22 beta = 1$，得 $rho_1 = rho_2 equiv rho$ 且 $alpha' Sigma_12 beta = rho$。因此
#eqn("10.1.1", $ mat(-rho Sigma_11, Sigma_12; Sigma_21, -rho Sigma_22) mat(alpha; beta) = mat(O; O) $)
以及
#eqn("10.1.2", $ "Cov"(alpha' X, beta' Y) = alpha' Sigma_12 beta = beta' Sigma_21 alpha = rho. $)
因此 $"Cov"(alpha' X, beta' Y)$ 的最大值给出最大的 $rho$。由 (ii) 得 $alpha = 1/rho Sigma_11^(-1) Sigma_12 beta$，代入 (iii) 得
#ceq($ [Sigma_21 Sigma_11^(-1) Sigma_12 - rho^2 Sigma_22] beta = O => [Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12 - rho^2 I] beta = O. $)
这意味着 $rho^2 = lambda$ 是 $B = Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12$ 或其对称化形式 $Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1) Sigma_12 Sigma_22^(-1/2)$ 的特征值，$beta$ 为相应特征向量。类似地，由 (iii) 得到 $beta$ 的表示，代入 (ii) 并按如上步骤处理，可见 $rho^2 = lambda$ 是 $A = Sigma_11^(-1) Sigma_12 Sigma_22^(-1) Sigma_21$ 或其对称化形式 $Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2)$ 的特征值，$alpha$ 为相应特征向量。因此显然 $A$ 的全部非零特征值与 $B$ 的相同。若 $p <= q$ 且 $Sigma_12$ 满秩 $p$，则 $A > O$（实正定），$B >= O$（实半正定）；而若 $q <= p$ 且 $Sigma_21$ 满秩 $q$，则 $A >= O$（实半正定），$B > O$（实正定）。若 $p = q$ 且 $Sigma_12$ 满秩 $p$，则 $A$ 与 $B$ 都正定。若 $p <= q$ 且 $Sigma_12$ 满秩 $p$，应从 $A$ 出发并计算 $A$ 的全部 $p$ 个非零特征值，因为 $A$ 的阶较小；另一方面，若 $q <= p$ 且 $Sigma_21$ 满秩 $q$，则应从 $B$ 出发确定 $B$ 的全部非零特征值。这样，利用其中一组步骤即可求得 $A$ 与 $B$ 或其对称化形式的公共非零特征值。把这些公共特征值 $lambda = rho^2$ 的最大值记作 $lambda_((1))$，相应于 $A$ 与 $B$ 的特征向量记作 $alpha_((1))$ 与 $beta_((1))$，其中特征向量通过约束 $alpha'_((1)) Sigma_11 alpha_((1)) = 1$ 与 $beta'_((1)) Sigma_22 beta_((1)) = 1$ 归一化。则 $(u_1, v_1) equiv (alpha'_((1)) X, beta'_((1)) Y)$ 是第一对典范变量，意义是 $u_1$ 是 $v_1$ 的最佳预测子，$v_1$ 是 $u_1$ 的最佳预测子。类似地，令 $rho_((i))^2 = lambda_((i))$ 为 $A$ 与 $B$ 的第 $i$ 大公共特征值，相应特征向量满足 $alpha'_((i)) Sigma_11 alpha_((i)) = 1$ 与 $beta'_((i)) Sigma_22 beta_((i)) = 1$，记作 $alpha_((i))$ 与 $beta_((i))$，则 $u = alpha' X$ 与 $v = beta' Y$ 之间的第 $i$ 大相关等于 $alpha'_((i)) Sigma_12 beta_((i)) = rho_((i)) = sqrt(lambda_((i)))$，$i = 1, dots, p$（$p$ 表示 $A$ 与 $B$ 公共非零特征值的个数），并在 $u = u_i = alpha'_((i)) X$ 与 $v = v_i = beta'_((i)) Y$ 时取得，$u_i, v_i$ 为第 $i$ 对典范变量。显然 $"Var"(u_i)$ 与 $"Var"(v_i)$（$i = 1, dots, p$）都等于 1。同样，“最佳”取“最小均方”意义。因此有如下结果：

#thm("10.1.1")[令 $Sigma, A, B, rho, alpha_((i)), beta_((i)), u_i, v_i$ 如前所定义，则
#eqn("10.1.3", $ max_(alpha' Sigma_11 alpha = 1, beta' Sigma_22 beta = 1) [alpha' Sigma_12 beta] = alpha'_((1)) Sigma_12 beta_((1)) = rho_((1)) $)
其中 $rho_((1))$ 是最大的 $rho$ 或最大典范相关，即第一对典范变量 $u = alpha' X$ 与 $v = beta' Y$ 之间的最大相关，它等于 $u_1$ 与 $v_1$ 之间的相关，$rho_((1))^2 = lambda_((1))$ 为 $A$ 与 $B$ 的公共最大特征值。类似地，
#eqn("10.1.4", $ min_(alpha' Sigma_11 alpha = 1, beta' Sigma_22 beta = 1) [alpha' Sigma_12 beta] = alpha'_((p)) Sigma_12 beta_((p)) = rho_((p)) $)
其中 $rho_((p))$ 是 $rho$ 的最小非零值（$rho_((p))^2 = lambda_((p))$ 为 $A$ 与 $B$ 的公共最小非零特征值），表示 $u$ 与 $v$ 之间的最小典范相关或 $u_p$ 与 $v_p$ 之间的相关。]

线性函数 $alpha' X$ 与 $beta' Y$ 之间的最大相关，或最佳预测子 $u_1$ 与 $v_1$ 之间的相关，或 $rho$ 的最大值，称为集合 $X$ 与 $Y$ 之间的第一典范相关，意义是 $u_1$ 与 $v_1$ 之间的相关达到最大值。当 $p = 1$ 或 $q = 1$ 时，典范相关成为复相关；当 $p = 1$ 且 $q = 1$ 时，就是两个实标量随机变量之间的相关。$A$ 与 $B$ 的非零特征值矩阵记作 $Lambda$，当 $p <= q$ 且 $Sigma_12$ 满秩 $p$ 时 $Lambda = "diag"(lambda_((1)), dots, lambda_((p)))$；否则把 $Lambda$ 中的 $p$ 替换为 $q$。

应注意，例如典范变量 $beta' Y$（其中 $beta$ 满足约束 $beta' Sigma_22 beta = 1$）等同于 $b' Sigma_Y^(-1/2) Y$（其中 $b' b = 1$），因为 $beta' Sigma_22 beta = b' Sigma^(-1/2) Sigma_22 Sigma^(-1/2) b = b' b$。相应地，令各 $lambda_((i))$ 以及 $A, B$ 如前所定义，我们对典范变量的定义 $u_i = alpha'_((i)) X$ 与 $v_i = beta'_((i)) Y$，与通常定义 $u_i^* = a'_i Sigma_X^(-1/2) X$（其中 $a_i$ 为关于 $B$ 的特征向量，对应于 $lambda_((i))$，并要求 $a'_i a_i = 1$ 归一化）以及 $v_i^* = b'_i Sigma_Y^(-1/2) Y$（其中 $b_i$ 为关于 $B$ 对应于 $lambda_((i))$ 的特征向量，且 $b'_i b_i = 1$）一致。容易证明典范变量 $u_1^*, dots, u_p^*$（或等价地各 $u_i$）互不相关，因为对 $i != j$，$"Cov"(u_i^*, u_j^*) = a'_i Sigma_11^(-1/2) Sigma_11 Sigma_11^(-1/2) a_j = 0$，这是由于归一化特征向量 $a_i$ 相互正交。类似可证各 $v_i^*$（或等价地各 $v_i$）互不相关。显然 $"Cov"(u_i^*, u_j^*) = "Cov"(u_i, u_j) = 1$，$"Cov"(v_i^*, v_j^*) = "Cov"(v_i, v_j) = 1$。现在证明对 $i != k$，典范变量 $u_i$ 与 $v_k$ 不相关。首先考虑方程 $A a = lambda a$，即
#ceq($ Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2) a = lambda a. $)
两边左乘 $Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1/2)$，得 $B b = lambda b$，其中 $b = Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1/2) a$。因此，若 $lambda$ 与 $a$ 构成 $A$ 的特征值—特征向量对，则 $lambda$ 与 $b$ 也必构成 $B$ 的特征值—特征向量对；反之，若 $B b = lambda b$，则 $a = Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1/2) b$ 构成 $A$ 的特征值—特征向量对。由定义，$"Cov"(u_i^*, v_k^*) = a'_i Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1/2) b_k$，其中向量 $b_k = theta Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1/2) a_k$，$theta$ 为使 $b_k$ 的欧氏范数为 1 的正数。注意由于 $b'_k b_k = theta^2 a'_k A a_k' = theta^2 a'_k lambda_((k)) a_k = 1$，$theta$ 必须等于 $1/sqrt(lambda_((k)))$。因此 $b_k = Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1/2) a_k \/ sqrt(lambda_((k)))$，其中 $Sigma_11^(-1/2) a_k = alpha_((k))$，$b_k = Sigma_22^(1/2) beta_((k))$，这等价于 (iii) 中取 $alpha = alpha_((k))$、$beta = beta_((k))$、$rho = rho_((k))$，即 $beta_((k)) = Sigma_22^(-1) Sigma_21 alpha_((k)) \/ rho_((k))$。于是 $"Cov"(u_i^*, v_k^*) = a'_i Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2) a_k \/ sqrt(lambda_((k)))$ 等于 $"diag"(lambda_((1)), dots, lambda_((p))) \/ sqrt(lambda_((k)))$ 的 $(i, k)$ 元素，当 $i != k$ 时等于 0。正如所料，$"Cov"(u_k^*, v_k^*) = sqrt(lambda_((k))) = rho_((k))$，且对 $i, k = 1, dots, p$，
#ceq($ "Cov"(u_i, v_k) = alpha'_((i)) Sigma_12 beta_((k)) = alpha'_((i)) Sigma_12 Sigma_22^(-1) Sigma_21 alpha_((k)) \/ rho_((k)) = a'_i Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2) a_k \/ sqrt(lambda_((k))) = "Cov"(u_i^*, v_k^*), $)
这里假设 $p <= q$ 且 $Sigma_12$ 满秩；若 $p >= q$ 且 $Sigma_12$ 满秩，则 $A$ 与 $B$ 共享 $q$ 个非零特征值。

#heading(level: 3, outlined: true, bookmarked: true)[10.1.1　一个不变性]

现在指出典范相关的一个有趣性质。考虑 $X$ 与 $Y$ 的如下非奇异变换：令 $X_1 = A_1 X$，$Y_1 = B_1 Y$，其中 $A_1$ 为 $p times p$ 非奇异常矩阵，$B_1$ 为 $q times q$ 常非奇异矩阵，故 $|A_1| != 0$，$|B_1| != 0$。考虑线性函数 $alpha' X_1 = alpha' A_1 X$ 与 $beta' Y_1 = beta' B_1 Y$，其方差与协方差如下：
#ceq($ "Var"(alpha' X_1) &= "Var"(alpha' A_1 X) \
    &= alpha' A_1 Sigma_11 A'_1 alpha, quad "Var"(beta' Y_1) \
    &= "Var"(beta' B_1 Y) \
    &= beta' B_1 Sigma_22 B'_1 beta, quad "Cov"(alpha' X_1, beta' Y_1) \
    &= alpha' A_1 Sigma_12 B'_1 beta \
    &= beta' B_1 Sigma_21 A'_1 alpha. $)
施加条件 $"Var"(alpha' X_1) = 1$ 与 $"Var"(beta' Y_1) = 1$，并用前述程序最大化 $"Cov"(alpha' X_1, beta' Y_1)$，得到方程
#ceq($ A_1 Sigma_12 B'_1 beta - rho_1 A_1 Sigma_11 A'_1 alpha = 0 quad "(iv)" $)
#ceq($ -rho_2 B_1 Sigma_22 B'_1 beta + B_1 Sigma_21 A'_1 alpha = 0. quad "(v)" $)
用 $alpha'$ 左乘 (iv)，用 $beta'$ 左乘 (v)，有 $rho_1 = rho_2 equiv rho$。于是 (iv) 与 (v) 可重新表示为
#ceq($ mat(-rho A_1 Sigma_11 A'_1, A_1 Sigma_12 B'_1; B_1 Sigma_21 A'_1, -rho B_1 Sigma_22 B'_1) mat(alpha; beta) = mat(O; O) => mat(A_1, O; O, B_1) mat(-rho Sigma_11, Sigma_12; Sigma_21, -rho Sigma_22) mat(A'_1, O; O, B'_1) mat(alpha; beta) = mat(O; O). $)
取系数矩阵的行列式并令其为零以确定根，有
#eqn("10.1.5", $ abs(mat(A_1, O; O, B_1) mat(-rho Sigma_11, Sigma_12; Sigma_21, -rho Sigma_22) mat(A'_1, O; O, B'_1)) = 0 => $)
#eqn("10.1.6", $ abs(mat(-rho Sigma_11, Sigma_12; Sigma_21, -rho Sigma_22)) = 0. $)
由 (10.1.6) 可见，(10.1.1) 与 (10.1.5) 具有相同的根 $rho$，这意味着典范相关 $rho$ 在非奇异线性变换下不变。注意当 $Sigma_12$ 满秩 $p$ 且 $p <= q$ 时，对应于 (10.1.1) 或 (10.1.6) 非零根的 $rho_((1)), dots, rho_((p))$ 涵盖全部典范相关，因此此情形有一个典范相关矩阵。于是有如下结果：

#thm("10.1.2")[设 $X$（实标量随机变量 $x_1, dots, x_p$ 的 $p times 1$ 向量）与 $Y$（实标量随机变量 $y_1, dots, y_q$ 的 $q times 1$ 向量）具有联合分布。则 $X$ 与 $Y$ 之间的典范相关在非奇异线性变换下不变，即 $X$ 与 $Y$ 之间的典范相关与 $A_1 X$ 和 $B_1 Y$ 之间的典范相关相同，其中 $|A_1| != 0$ 且 $|B_1| != 0$。]

#heading(level: 2, outlined: true, bookmarked: true)[10.2　典范变量对]

如前所解释，$lambda_((1))$ 表示矩阵 $A = Sigma_11^(-1) Sigma_12 Sigma_22^(-1) Sigma_21$ 或其对称化形式 $Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2)$ 的最大特征值，也等于 $B = Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12$ 或 $Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1) Sigma_12 Sigma_22^(-1/2)$ 的最大特征值，还等于方程 (10.1.1) 最大根的平方 $rho_((1))^2$。求得 $lambda_((1))$ 后，计算相应特征向量 $alpha_((1))$ 与 $beta_((1))$，并通过约束 $alpha'_((1)) Sigma_11 alpha_((1)) = 1$ 与 $beta'_((1)) Sigma_22 beta_((1)) = 1$ 归一化，即得第一对典范变量：$(u_1, v_1) = (alpha'_((1)) X, beta'_((1)) Y)$。然后取 $A$ 或 $B$ 的第二个最大非零特征值，记作 $lambda_((2))$，计算相应特征向量 $alpha_((2))$ 与 $beta_((2))$ 并归一化使 $alpha'_((2)) Sigma_11 alpha_((2)) = 1$、$beta'_((2)) Sigma_22 beta_((2)) = 1$，得到第二对典范变量 $(u_2, v_2) = (alpha'_((2)) X, beta'_((2)) Y)$。若 $p <= q$ 且 $Sigma_12$ 满秩 $p$，对全部 $p$ 个非零特征值继续此过程；若 $q <= p$ 且 $Sigma_21$ 满秩 $q$，对全部 $q$ 个非零特征值继续此过程，将产生完整的一组典范变量对：$(u_i, v_i) = (alpha'_((i)) X, beta'_((i)) Y)$，$i = 1, dots, p$ 或 $q$。

由于 $A$ 与 $B$ 的对称化形式对称半正定，它们的全部特征值为非负，全部非零特征值为正。如第 1 章及 Mathai 与 Haubold (2017a) 所解释，实对称矩阵的特征值全为实数，且此类矩阵存在完整的正交特征向量组，无论某些根是否重复。因此 $alpha'_((j)) X$ 与所有线性函数 $alpha'_((r)) X$（$r = 1, 2, dots, j - 1$）不相关，$beta'_((j)) Y$ 与 $beta'_((r)) Y$（$r = 1, 2, dots, j - 1$）不相关。构造第二对典范变量时，可附加条件：第二个线性函数 $alpha' X$ 与 $beta' Y$ 必须分别与第一对 $alpha'_((1)) X$、$beta'_((1)) Y$ 不相关；取两个更多 Lagrange 乘子，把条件 $"Cov"(alpha' X, alpha'_((1)) X) = alpha' Sigma_11 alpha_((1)) = 0$ 与 $beta' Sigma_22 beta_((1)) = 0$ 加入优化函数 $w$ 并进行优化。我们将发现这些附加条件是冗余的，原优化方程会被恢复，正如主成分情形所观察到的。类似地，构造 $alpha_((j))$ 时可纳入条件 $alpha' Sigma_11 alpha_((r)) = 0$（$r = 1, dots, j - 1$），构造 $beta_((j))$ 时纳入类似条件；然而这些不相关条件在最优化程序中会变成冗余。注意 $lambda_((1)) = rho_((1))^2$ 是第一典范相关的平方，故第一典范相关记作 $rho_((1))$。类似地，$lambda_((r)) = rho_((r))^2$ 是第 $r$ 典范相关的平方，$r = 1, dots, p$（当 $p <= q$ 且 $Sigma_12$ 满秩 $p$）。即，(10.1.1) 在 $p <= q$ 且 $Sigma_12$ 满秩 $p$ 时的 $p$ 个非零根 $rho_((1)), dots, rho_((p))$ 是典范相关，$rho_((r))$ 称为第 $r$ 典范相关，即行列式方程 (10.1.1) 的第 $r$ 大根。若 $p <= q$ 但 $Sigma_12$ 不满秩 $p$，则非零典范相关的个数将更少。

#exmp("10.2.1")[设 $Z = mat(X; Y)$ 为 $5 times 1$ 实向量随机变量，其中 $X$ 为 $3 times 1$，$Y$ 为 $2 times 1$。设 $Z$ 的协方差矩阵为 $Sigma$（见下），构造典范变量对：
#ceq($ Sigma = mat(3, 1, 0, 1, 0; 1, 2, 0, 0, 1; 0, 0, 3, 1, 1; 1, 0, 1, 2, 1; 0, 1, 1, 1, 2) = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), $)
#ceq($ Sigma_11 = mat(3, 1, 0; 1, 2, 0; 0, 0, 3), quad Sigma_22 = mat(2, 1; 1, 2), quad Sigma_21 = mat(1, 0, 1; 0, 1, 1), quad Sigma_12 = mat(1, 0; 0, 1; 1, 1). $)]

#sol[需要如下各量：
#ceq($ Sigma_22^(-1) = 1/3 mat(2, -1; -1, 2), quad Sigma_11^(-1) = 1/15 mat(6, -3, 0; -3, 9, 0; 0, 0, 5), $)
#ceq($ Sigma_22^(-1) Sigma_21 = 1/3 mat(2, -1; -1, 2) mat(1, 0, 1; 0, 1, 1) = 1/3 mat(2, -1, 1; -1, 2, 1), $)
#ceq($ Sigma_11^(-1) Sigma_12 = 1/15 mat(6, -3, 0; -3, 9, 0; 0, 0, 5) mat(1, 0; 0, 1; 1, 1) = 1/15 mat(6, -3; -3, 9; 5, 5); $)
#ceq($ A = Sigma_11^(-1) Sigma_12 Sigma_22^(-1) Sigma_21, quad B = Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12 = 1/45 mat(2, -1, 1; -1, 2, 1) mat(6, -3; -3, 9; 5, 5) = 1/45 mat(20, -10; -7, 26). $)
由于 $B$ 为 $2 times 2$ 而 $A$ 为 $3 times 3$，计算 $B$ 的特征值。$45 B$ 的特征方程为 $(20 - lambda)(26 - lambda) - 70 = 0 => lambda^2 - 46 lambda + 450 = 0$。其根为 $lambda_1 = 23 + sqrt(79)$，$lambda_2 = 23 - sqrt(79)$。因此 $B$ 的特征值为 $rho_j = lambda_j/45$，即 $rho_1 = (23 + sqrt(79))/45$，$rho_2 = (23 - sqrt(79))/45$。第二组实标量随机变量记作 $Y$，$Y' = [y_1, y_2]$。对应于 $rho_1$ 的特征向量可由 $(B - rho_1 I) Y = O$ 得到。由于右端为零，可省略分母。第一个方程为 $(-3 - sqrt(79)) y_1 - 10 y_2 = 0$。取 $y_1 = 1$，得 $y_2 = -1/10 (3 + sqrt(79))$。容易验证这些值也满足 $(B - rho_1 I) Y = O$ 中的第二个方程。一个特征向量（记作 $beta_1$）为
#ceq($ beta_1 = mat(1; -1/10 (3 + sqrt(79))). $)
通过 $beta'_1 Sigma_22 beta_1 = 1$ 归一化 $beta_1$。为此考虑
#ceq($ beta'_1 Sigma_22 beta_1 = [1, -1/10 (3 + sqrt(79))] mat(2, 1; 1, 2) mat(1; -1/10 (3 + sqrt(79))) = (79 - 2 sqrt(79))/(25). $)
因此归一化后的 $beta_1$（记作 $beta_((1))$）及相应典范变量 $v_1$ 为
#ceq($ beta_((1)) = 5/sqrt(79 - 2 sqrt(79)) mat(1; -1/10 (3 + sqrt(79))), quad v_1 = 5/sqrt(79 - 2 sqrt(79)) [y_1 - 1/10 (3 + sqrt(79)) y_2]. $)
$B$ 的第二个特征值为 $rho_2 = 1/45 (23 - sqrt(79))$。对应于 $rho_2$ 的特征向量由 $(B - rho_2 I) Y = O$ 得到。第二个方程为 $-7 y_1 + (3 + sqrt(79)) y_2 = 0$。取 $y_2 = 1$，得 $y_1 = 1/7 (3 + sqrt(79))$。因此对应于 $rho_2$ 的特征向量（记作 $beta_2$）为
#ceq($ beta_2 = mat(1/7 (3 + sqrt(79)); 1). $)
通过约束 $beta'_2 Sigma_22 beta_2 = 1$ 归一化此向量。考虑
#ceq($ beta'_2 Sigma_22 beta_2 = [1/7 (3 + sqrt(79)), 1] mat(2, 1; 1, 2) mat(1/7 (3 + sqrt(79)); 1) = (316 + 26 sqrt(79))/49. $)
因此归一化特征向量（记作 $beta_((2))$）及相应典范变量 $v_2$ 为
#ceq($ beta_((2)) = 7/sqrt(316 + 26 sqrt(79)) mat(1/7 (3 + sqrt(79)); 1), quad v_2 = 7/sqrt(316 + 26 sqrt(79)) [1/7 (3 + sqrt(79)) y_1 + y_2]. $)
我们将由特征向量 $beta_1$ 得到 $(A - rho_1 I) X = O$ 的特征向量，而不直接解关于 $A$ 的方程，因为 $3 + sqrt(79)$ 项会使计算繁琐。由 10.1 节方程 (ii)，有 $alpha_1 = 1/rho_1 Sigma_11^(-1) Sigma_12 beta_1$，代入得
#ceq($ alpha_1 = 1/10 mat(9; -(4 + sqrt(79)); 8 - sqrt(79)). $)
要求 $alpha'_1 Sigma_11 alpha_1 = 1$ 归一化，得 $alpha'_1 Sigma_11 alpha_1 = (79 - 5 sqrt(79))/10 = gamma_1^2$。因此归一化后的 $alpha_1$（记作 $alpha_((1))$）为
#ceq($ alpha_((1)) = 1/sqrt(10 (79 - 5 sqrt(79))) mat(9; -(4 + sqrt(79)); 8 - sqrt(79)), $)
相应典范变量为
#ceq($ u_1 = 1/sqrt(10 (79 - 5 sqrt(79))) [9 x_1 - (4 + sqrt(79)) x_2 + (8 - sqrt(79)) x_3]. $)
现在由公式 $alpha_2 = 1/rho_2 Sigma_11^(-1) Sigma_12 beta_2$，有
#ceq($ alpha_2 = 1/70 mat(27 + 9 sqrt(79); 67 - sqrt(79); 103 + 11 sqrt(79)). $)
通过约束 $alpha'_2 Sigma_11 alpha_2 = 1$ 归一化，得 $alpha'_2 Sigma_11 alpha_2 = (4661 + 457 sqrt(79))/245 = gamma_2^2$。因此归一化向量 $alpha_2$（记作 $alpha_((2))$）为
#ceq($ alpha_((2)) = 1/sqrt(245 (4661 + 457 sqrt(79))) mat(27 + 9 sqrt(79); 67 - sqrt(79); 103 + 11 sqrt(79)), $)
故第二典范变量为
#ceq($ u_2 = 1/sqrt(245 (4661 + 457 sqrt(79))) [(27 + 9 sqrt(79)) x_1 + (67 - sqrt(79)) x_2 + (103 + 11 sqrt(79)) x_3]. $)
因此典范变量对为 $(u_1, v_1)$、$(u_2, v_2)$，其中 $u_j$ 是 $v_j$ 的最佳预测子，反之亦然（$j = 1, 2$）。典范变量对 $(u_2, v_2)$ 具有第二大典范相关。容易验证 $"Cov"(u_1, u_2) = 0$ 与 $"Cov"(v_1, v_2) = 0$。]
