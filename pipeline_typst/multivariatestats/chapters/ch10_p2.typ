#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[10.3　典范相关与典范变量的估计]

考虑来自以 $(p + q) times 1$ 实向量 $mat(X; Y)$ 表示的总体、容量为 $n$ 的简单随机样本。令（校正）样本乘积和矩阵记作
#ceq($ S = mat(S_11, S_12; S_21, S_22), quad S_11 "is" p times p, quad S_22 "is" q times q, $)
其中 $S_11$ 是对应于 $X$ 子向量样本的样本乘积和矩阵，其 $(i, j)$ 元素形如 $sum_(k=1)^n (x_(i k) - overline(x)_i)(x_(j k) - overline(x)_j)$，矩阵 $(x_(i k))$ 表示来自 $X$ 的容量为 $n$ 的样本；$S_22$ 是对应于 $Y$ 子向量的样本乘积和矩阵，$1/n S_12$ 是 $X$ 与 $Y$ 之间的样本协方差。因此，用帽子表示估计，$Sigma_11, Sigma_22, Sigma_12$ 的估计分别为 $hat(Sigma)_11 = 1/n S_11$、$hat(Sigma)_22 = 1/n S_22$、$hat(Sigma)_12 = 1/n S_12$。若假设正态性，即若
#eqn("10.3.1", $ Z = mat(X; Y) ~ N_(p + q) (nu, Sigma), quad Sigma > O, quad Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), $)
其中 $Sigma_11 = "Cov"(X) > O$，$Sigma_22 = "Cov"(Y) > O$，$Sigma_12 = "Cov"(X, Y)$，则它们也是极大似然估计。把这些子矩阵的估计代入，方程 (10.1.1) 取如下形式：
#eqn("10.3.2", $ abs(mat(-t hat(Sigma)_11, hat(Sigma)_12; hat(Sigma)_21, -t hat(Sigma)_22)) = 0 => abs(mat(-t S_11, S_12; S_21, -t S_22)) = 0 $)
其中 $t$ 为样本典范相关；读者也可参阅 Mathai 与 Haubold (2017b)。令 $hat(rho) = t$ 为估计的典范相关，则当 $p <= q$ 时，$t^2$ 是样本典范相关矩阵的特征值：
#eqn("10.3.3", $ hat(Sigma)_11^(-1/2) hat(Sigma)_12 hat(Sigma)_22^(-1) hat(Sigma)_21 hat(Sigma)_11^(-1/2) = S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2) = R_11^(-1/2) R_12 R_22^(-1) R_21 R_11^(-1/2). $)
注意我们选择了样本典范相关矩阵的对称格式。注意到样本量 $n$ 在 (10.3.3) 中间表达式中被省略，因为它被消去。中间表达式也在 (10.3.3) 的最后表达式中用样本相关矩阵表示。从样本协方差矩阵到样本相关矩阵的转换此前已解释。令 $S = (s_(i j))$ 表示样本乘积和矩阵，可写作
#ceq($ S = S_1 R S_1, quad S_1 = "diag"(sqrt(s_11), dots, sqrt(s_(p + q, p + q))), quad R = (r_(i j)) = mat(R_11, R_12; R_21, R_22), $)
其中 $r_(i j)$ 为 $(i, j)$ 样本相关系数，例如 $R_11$ 是 $(p + q) times (p + q)$ 矩阵 $R$ 内的 $p times p$ 子矩阵。在用一例说明由 (10.1.1) 所得典范相关 $rho$ 的计算并提出迭代程序之后，我们将考察 (10.3.1) 所给 $(p + q)$ 元实 Gaussian 总体情形下，当总体协方差子矩阵 $Sigma_12 = O$ 以及 $Sigma_12 != O$ 时 $t^2$ 的分布。

#exmp("10.3.1")[设 $X$ 与 $Y$ 为两个实二元向量随机变量，$Z = mat(X; Y)$。考虑来自 $Z$ 的如下容量为 5 的简单随机样本：
#ceq($ Z_1 = mat(1; 2; 1; -1), quad Z_2 = mat(2; 0; -1; 1), quad Z_3 = mat(2; 1; 0; -1), quad Z_4 = mat(0; 1; 1; 0), quad Z_5 = mat(0; 1; -1; 1). $)
构造样本典范变量对。]

#sol[使用标准记号。样本矩阵为 $Z = [Z_1, dots, Z_5]$，样本平均为 $overline(Z) = 1/5 [Z_1 + dots.c + Z_5]$，样本均值矩阵为 $overline(Z)_m = [overline(Z), dots, overline(Z)]$，偏差矩阵为 $Z_d = [Z_1 - overline(Z), dots, Z_5 - overline(Z)]$，样本乘积和矩阵为 $S = Z_d Z'_d$。这些量为
#ceq($ Z = mat(1, 2, 2, 0, 0; 2, 0, 1, 1, 1; 1, -1, 0, 1, -1; -1, 1, -1, 0, 1), quad overline(Z) = mat(1; 1; 0; 0), $)
#ceq($ Z_d = mat(0, 1, 1, -1, -1; 1, -1, 0, 0, 0; 1, -1, 0, 1, -1; -1, 1, -1, 0, 1), quad S = mat(4, -1, -1, -1; -1, 2, 2, -2; -1, 2, 4, -3; -1, -2, -3, 4), $)
其中按我们的记号，
#ceq($ S_11 = mat(4, -1; -1, 2), quad S_12 = mat(-1, -1; 2, -2), quad S_21 = mat(-1, 2; -1, -2), quad S_22 = mat(4, -3; -3, 4). $)
需要计算如下各项：
#ceq($ S_11^(-1) = 1/7 mat(2, 1; 1, 4), quad S_22^(-1) = 1/7 mat(4, 3; 3, 4), $)
#ceq($ S_11^(-1) S_12 = 1/7 mat(2, 1; 1, 4) mat(-1, -1; 2, -2) = 1/7 mat(0, -4; 7, -9), $)
#ceq($ S_22^(-1) S_21 = 1/7 mat(4, 3; 3, 4) mat(-1, 2; -1, -2) = 1/7 mat(-7, 2; -7, -2). $)
于是矩阵 $A$ 与 $B$ 如下（为方便沿用总体值的记号）：
#ceq($ A = S_11^(-1) S_12 S_22^(-1) S_21 = 1/49 mat(0, -4; 7, -9) mat(-7, 2; -7, -2) = 2/49 mat(14, 4; 7, 16), $)
#ceq($ B = S_22^(-1) S_21 S_11^(-1) S_12 = 1/49 mat(-7, 2; -7, -2) mat(0, -4; 7, -9) = 2/49 mat(7, 5; -7, 23). $)
若 $Z$ 的总体协方差矩阵为 $Sigma$，则 $Sigma$ 的估计为 $S/n$，其中 $S$ 为样本乘积和矩阵，$n$ 为样本量；若 $Z$ 为 Gaussian 分布，这也是 $Sigma$ 的极大似然估计。我们将使用 $S$ 而非 $S/n$，因为 $S$ 与 $S/n$ 的归一化特征向量相同，虽然 $S/n$ 的特征值是 $S$ 的特征值的 $1/n$。$A$ 的特征值为 $2/49$ 乘以方程 $(14 - lambda)(16 - lambda) - 28 = 0 => lambda_1 = 15 + sqrt(29)$、$lambda_2 = 15 - sqrt(29)$ 的解，因此 $A$ 的特征值（记作 $lambda_(11), lambda_(12)$）为 $lambda_(11) = 2/49 (15 + sqrt(29))$、$lambda_(12) = 2/49 (15 - sqrt(29))$。$B$ 的特征值为 $2/49$ 乘以 $(7 - nu)(23 - nu) + 35 = 0 => nu_1 = 15 + sqrt(29)$、$nu_2 = 15 - sqrt(29)$ 的解，因此 $B$ 的特征值（记作 $nu_(21), nu_(22)$）为 $nu_(21) = 2/49 (15 + sqrt(29))$、$nu_(22) = 2/49 (15 - sqrt(29))$，正如所料，与 $A$ 的相同。对应于 $lambda_(11)$，由 $A$ 得到特征向量（两边删去 $2/49$）：
#ceq($ mat(14 - (15 + sqrt(29)), 4; 7, 16 - (15 + sqrt(29))) mat(x_1; x_2) = mat(0; 0), $)
因此一个解为
#ceq($ alpha_1 = mat(4/(1 + sqrt(29)); 1). $)
通过约束 $alpha'_1 S_11 alpha_1 = 1$ 归一化。由于
#ceq($ alpha'_1 S_11 alpha_1 = [4/(1 + sqrt(29)), 1] mat(4, -1; -1, 2) mat(4/(1 + sqrt(29)); 1) = 2/49 (116 - 11 sqrt(29)), $)
归一化特征向量（记作 $alpha_((1))$）及相应样本典范变量（记作 $u_1$）为
#ceq($ alpha_((1)) = 7/sqrt(2 (116 - 11 sqrt(29))) mat(4/(1 + sqrt(29)); 1), quad u_1 = 7/sqrt(2 (116 - 11 sqrt(29))) [4/(1 + sqrt(29)) x_1 + x_2]. $)
$B$ 的特征值同样为 $nu_1 = 15 + sqrt(29)$、$nu_2 = 15 - sqrt(29)$。计算由 $B$ 得到的对应于 $nu_1$ 的特征向量。它可由方程
#ceq($ mat(-8 - sqrt(29), 5; -7, 8 - sqrt(29)) mat(y_1; y_2) = mat(0; 0) $)
确定，其一个解为
#ceq($ beta_1 = mat(5/(8 + sqrt(29)); 1). $)
通过约束 $beta'_1 S_22 beta_1 = 1$ 归一化。由于
#ceq($ beta'_1 S_22 beta_1 = [5/(8 + sqrt(29)), 1] mat(4, -3; -3, 4) mat(5/(8 + sqrt(29)); 1) = 2/49 (116 - 11 sqrt(29)), $)
归一化特征向量（记作 $beta_((1))$）及相应典范变量（记作 $v_1$）为
#ceq($ beta_((1)) = 7/sqrt(2 (116 - 11 sqrt(29))) mat(5/(8 + sqrt(29)); 1), quad v_1 = 7/sqrt(2 (116 - 11 sqrt(29))) [5/(8 + sqrt(29)) y_1 + y_2]. $)
因此一对典范变量为 $(u_1, v_1)$，其中 $u_1$ 是 $v_1$ 的最佳预测子，反之亦然。现在考虑 $lambda_2 = 15 - sqrt(29)$ 与 $nu_2 = 15 - sqrt(29)$。如上情形处理可得第二对典范变量 $(u_2, v_2)$。]

#heading(level: 3, outlined: true, bookmarked: true)[10.3.1　迭代程序]

不失一般性，令 $p <= q$。为方便，用总体值说明该程序。考虑先前定义的矩阵 $A = Sigma_11^(-1) Sigma_12 Sigma_22^(-1) Sigma_21$，以及典范相关 $rho$，它是 (10.1.1) 的解，其中 $rho^2 = lambda$，$lambda$ 为 $A$ 的特征值。当 $p$ 较小时，可直接解行列式方程 (10.1.1) 并计算作为典范相关的根。现在说明总体值的计算。当 $p$ 较大时，如果不借助计算软件包，直接计算可能很繁琐。此情形可采用如下迭代程序。设 $lambda$ 为 $A$ 的特征值，$alpha$ 为相应特征向量。要求 $lambda = rho^2$ 与 $alpha$，但当 $p$ 较大时不能直接解 (10.1.1)。此情形取初始试探向量 $gamma_0$，通过约束 $gamma'_0 Sigma_11 gamma_0 = 1$ 归一化，使 $alpha'_0 Sigma_11 alpha_0 = 1$，$alpha_0$ 为归一化的 $gamma_0$。于是 $alpha_0 = 1/sqrt(gamma'_0 Sigma_11 gamma_0) gamma_0$。考虑方程
#ceq($ A alpha_0 = gamma_1. $)
若 $alpha_0$ 恰为对应于 $A$ 最大特征值 $lambda_((1))$ 的特征向量 $alpha_((1))$，则 $A alpha_0 = lambda_((1)) alpha_((1))$；由 $A alpha_0 = gamma_1 => gamma'_1 Sigma_11 gamma_1 = lambda_((1))^2 alpha'_((1)) Sigma_11 alpha_((1)) = lambda_((1))^2$（因为 $alpha'_((1)) Sigma_11 alpha_((1)) = 1$）。于是 $rho_((1))^2 = lambda_((1)) = sqrt(gamma'_1 Sigma_11 gamma_1)$。这给出了迭代程序的动机。考虑方程
#ceq($ A alpha_i = gamma_(i + 1), quad alpha_i = 1/sqrt(gamma'_i Sigma_11 gamma_i) gamma_i, quad i = 0, 1, dots.c quad "(i)" $)
继续迭代过程。每一步计算 $delta_i = alpha'_i Sigma_11 alpha_i$，确保 $delta_i$ 递增。当 $gamma_j$ 近似等于 $gamma_(j - 1)$，即 $alpha_j$ 近似等于 $alpha_(j - 1)$ 时停止迭代，这表明 $gamma_j$ 收敛到某向量 $gamma$。此时归一化的 $gamma$ 即 $alpha_((1))$，即对应于 $A$ 最大特征值 $lambda_((1))$ 的特征向量。于是 $A$ 的最大特征值 $lambda_((1))$ 由 $lambda_((1)) = sqrt(gamma' Sigma_11 gamma)$ 给出。因此，由方程 (i) 指定的迭代过程，
#ceq($ lim_(j -> infinity) alpha_j = alpha_((1)) quad "and" quad lim_(j -> infinity) sqrt(gamma'_j Sigma_11 gamma_j) = lambda_((1)). quad "(ii)" $)
这些初始迭代产生最大特征值 $lambda_((1)) = rho_((1))^2$ 与相应特征向量 $alpha_((1))$。由 (10.1.1)，有
#ceq($ Sigma_22^(-1) Sigma_21 alpha = rho beta => 1/rho Sigma_22^(-1) Sigma_21 alpha = beta. quad "(iii)" $)
把算得的 $rho_((1))$ 与 $alpha_((1))$ 代入 (iii)，得 $beta_((1))$，即对应于 $B = Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1) Sigma_12 Sigma_22^(-1/2)$ 最大特征值 $lambda_((1))$ 的特征向量。至此完成迭代过程的第一阶段。现在考虑 $A_2 = A - lambda_((1)) alpha_((1)) alpha'_((1))$。注意 $alpha_((1)) alpha'_((1))$ 为 $p times p$ 矩阵。一般地，对称矩阵可用其特征值与归一化特征向量表示如下：
#ceq($ A = Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2) = lambda_((1)) alpha_((1)) alpha'_((1)) + lambda_((2)) alpha_((2)) alpha'_((2)) + dots.c + lambda_((p)) alpha_((p)) alpha'_((p)), quad "(iv)" $)
如第 1 章或 Mathai 与 Haubold (2017a) 所解释。对 $A_2$ 按 (i) 所指执行迭代过程第二阶段。这将产生 $A$ 的第二大特征值 $lambda_((2))$ 与相应特征向量 $alpha_((2))$。然后通过 (iii) 所给程序计算相应 $beta_((2))$，完成第二阶段。对下一阶段，考虑
#ceq($ A_3 = A_2 - lambda_((2)) alpha_((2)) alpha'_((2)) = A - lambda_((1)) alpha_((1)) alpha'_((1)) - lambda_((2)) alpha_((2)) alpha'_((2)) $)
并执行迭代步骤 (i)—(iv)，这将产生 $lambda_((3))$、$alpha_((3))$ 与 $beta_((3))$。继续迭代，直到得到 $A$ 的全部 $p$ 个特征值 $lambda_((1)), dots, lambda_((p))$，以及 $A$ 与 $B$ 的相应特征向量 $alpha_((j))$ 与 $beta_((j))$，$j = 1, dots, p$。

对样本特征值与特征向量，从样本矩阵
#ceq($ hat(A) = hat(Sigma)_11^(-1/2) hat(Sigma)_12 hat(Sigma)_22^(-1) hat(Sigma)_21 hat(Sigma)_11^(-1/2) = R_11^(-1/2) R_12 R_22^(-1) R_21 R_11^(-1/2), quad hat(B) = hat(Sigma)_22^(-1/2) hat(Sigma)_21 hat(Sigma)_11^(-1) hat(Sigma)_12 hat(Sigma)_22^(-1/2) = R_22^(-1/2) R_21 R_11^(-1) R_12 R_22^(-1/2) $)
开始。对 $hat(A)$ 执行迭代步骤 (i)—(iv)，得到样本特征值（记作 $hat(rho)_((j)) = t_((j))$，$j = 1, dots, p$，当 $p <= q$），其中 $t_((j))$ 为第 $j$ 样本典范相关，以及 $hat(A)$ 的相应特征向量（记作 $a_((j))$）和 $hat(B)$ 的相应特征向量（记作 $b_((j))$）。

#exmp("10.3.2")[考虑实向量 $X' = (x_1, x_2)$，$Y' = (y_1, y_2, y_3)$，令 $Z' = (X', Y')$，其中 $x_1, x_2, y_1, y_2, y_3$ 为实标量随机变量。设 $Z$ 的协方差矩阵为 $Sigma > O$，
#ceq($ "Cov"(Z) = "Cov" mat(X; Y) = Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), quad Sigma_12 = Sigma'_21, $)
#ceq($ "Cov"(X) = Sigma_11, quad "Cov"(Y) = Sigma_22, quad "Cov"(X, Y) = Sigma_12, $)
#ceq($ Sigma_11 = mat(2, 1; 1, 2), quad Sigma_12 = mat(1, 1, 1; 1, -1, 1), quad Sigma_22 = mat(1, 1, 0; 1, 2, 0; 0, 0, 1). $)
考虑由 $Y$ 预测 $X$ 以及反之的问题。通过构造典范变量对求最佳预测子。]

#sol[先计算逆矩阵 $Sigma_11^(-1)$、$Sigma_22^(-1)$ 以及 $Sigma_11^(-1) Sigma_12$、$Sigma_22^(-1) Sigma_21$。我们采用 $A$ 的非对称形式，因为对称形式需要更多计算；两种方式特征值相同。直接应用公式 $C^(-1) = 1/|C| times ["余子式矩阵"]'$，有
#ceq($ Sigma_11^(-1) = 1/3 mat(2, -1; -1, 2), quad Sigma_22^(-1) = mat(2, -1, 0; -1, 1, 0; 0, 0, 1), $)
#ceq($ Sigma_11^(-1) Sigma_12 = 1/3 mat(2, -1; -1, 2) mat(1, 1, 1; 1, -1, 1) = 1/3 mat(1, 3, 1; 1, -3, 1), $)
#ceq($ Sigma_22^(-1) Sigma_21 = mat(2, -1, 0; -1, 1, 0; 0, 0, 1) mat(1, 1; 1, -1; 1, 1) = mat(1, 3; 0, -2; 1, 1). $)
因此 $A$ 与 $B$ 的非对称形式为
#ceq($ A = Sigma_11^(-1) Sigma_12 Sigma_22^(-1) Sigma_21 = 1/3 mat(1, 3, 1; 1, -3, 1) mat(1, 3; 0, -2; 1, 1) = 1/3 mat(2, -2; 2, 10), $)
#ceq($ B = Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12 = 1/3 mat(1, 3; 0, -2; 1, 1) mat(1, 3, 1; 1, -3, 1) = 1/3 mat(4, -6, 4; -2, 6, -2; 2, 0, 2). $)
计算 $3 A$ 的特征值。考虑
#ceq($ abs(mat(2 - lambda, -2; 2, 10 - lambda)) = 0 => (2 - lambda)(10 - lambda) + 4 = 0, $)
解得 $lambda = (12 plus.minus sqrt(12^2 - 4(24)))/2 = 6 + 2 sqrt(3)$、$6 - 2 sqrt(3)$，故 $A$ 的特征值为 $lambda_((1)) = 2 + 2/3 sqrt(3)$、$lambda_((2)) = 2 - 2/3 sqrt(3)$。这些是 (10.1.1) 所得典范相关系数 $rho$ 的平方。下面确定对应于 $lambda_((1))$ 与 $lambda_((2))$ 的特征向量。关于 $X$ 与 $Y$ 的线性函数记号为 $u = alpha' X$ 与 $v = beta' Y$；此情形 $alpha' = (alpha_1, alpha_2)$，$beta' = (beta_1, beta_2, beta_3)$。对应于 $lambda_((1))$ 的特征向量 $alpha$ 由方程
#ceq($ mat(2/3 - (2 + 2/3 sqrt(3)), -2/3; 2/3, 10/3 - (2 + 2/3 sqrt(3))) mat(alpha_1; alpha_2) &= mat(0; 0) \
    &=> -(2 + sqrt(3)) alpha_1 - alpha_2 \
    &= 0 \
    &=> alpha_1 \
    &= 1, quad alpha_2 \
    &= -(2 + sqrt(3)). quad "(i)" $)
确定。注意到由于 (i) 为奇异线性方程组，只需考虑一个方程，并可预指定 $alpha_1$ 或 $alpha_2$ 的值。取 $alpha_1 = 1$，通过约束 $alpha' Sigma_11 alpha = 1$ 归一化所得向量。由于
#ceq($ alpha' Sigma_11 alpha = [1, -(2 + sqrt(3))] mat(2, 1; 1, 2) mat(1; -(2 + sqrt(3))) = 12 + 6 sqrt(3) equiv gamma_1, $)
归一化后的 $alpha$（记作 $alpha_((1))$）为
#ceq($ alpha_((1)) = 1/sqrt(gamma_1) mat(1; -(2 + sqrt(3))) => u_1 = 1/sqrt(gamma_1) [x_1 - (2 + sqrt(3)) x_2]. quad "(ii)" $)
现在，对应于第二个特征值 $lambda_((2))$ 的特征向量满足
#ceq($ mat(2/3 - (2 - 2/3 sqrt(3)), -2/3; 2/3, 10/3 - (2 - 2/3 sqrt(3))) mat(alpha_1; alpha_2) = mat(0; 0) => (-2 + sqrt(3)) alpha_1 - alpha_2 = 0 => alpha_1 = 1, quad alpha_2 = -2 + sqrt(3). $)
由于
#ceq($ alpha' Sigma_11 alpha = [1, -2 + sqrt(3)] mat(2, 1; 1, 2) mat(1; -2 + sqrt(3)) = 12 - 6 sqrt(3) equiv gamma_2, $)
使 $alpha' Sigma_11 alpha = 1$ 的归一化 $alpha$ 为
#ceq($ alpha_((2)) = 1/sqrt(gamma_2) mat(1; -2 + sqrt(3)) => u_2 = 1/sqrt(gamma_2) [x_1 + (-2 + sqrt(3)) x_2]. quad "(iii)" $)
注意由方程 $|B - lambda_((j)) I| = 0$ 计算 $B$ 的特征值将很困难。不过已知它们就是上述 $lambda_((1))$ 与 $lambda_((2))$，第三个等于零。因此先验证 $3 lambda_((1))$ 是 $3 B$ 的特征值。考虑
#ceq($ |3 B - (6 + 2 sqrt(3)) I| &= abs(mat(4 - (6 + 2 sqrt(3)), -6, 4; -2, 6 - (6 + 2 sqrt(3)), -2; 2, 0, 2 - (6 + 2 sqrt(3)))) \
    &= 2 times 2 times 2 abs(mat(1, -sqrt(3), 1; -(1 + sqrt(3)), -3, 2; 1, 0, -(2 + sqrt(3)))) $)
#ceq($ = 8 abs(mat(1, -sqrt(3), 1; 0, sqrt(3), 3 + sqrt(3); 0, -sqrt(3), -(3 + sqrt(3)))) = 0. $)
所作运算如下：从每行提出 2；交换第二行与第一行；把第一行的 $(1 + sqrt(3))$ 倍加到第二行，把第一行的 $-1$ 倍加到第三行。类似可验证 $lambda_((2))$ 也是 $B$ 的特征值。此外，由于 $B$ 的第三行等于其前两行之和，$B$ 奇异，这意味着剩余特征值必为零。在例 10.2.1 中，我们利用 10.1 节 (ii) 所得公式确定第二组典范变量；此情形将直接从 $B$ 计算，以说明另一种方法。现在确定对应于 $lambda_((1))$ 与 $lambda_((2))$ 的关于 $B$ 的特征向量：
#ceq($ B = Sigma_22^(-1) Sigma_21 Sigma_11^(-1) Sigma_12 = 1/3 mat(4, -6, 4; -2, 6, -2; 2, 0, 2); $)
#ceq($ (B - lambda_((1)) I) beta = O => mat(4/3 - (6/3 + 2/3 sqrt(3)), -6/3, 4/3; -2/3, 6/3 - (6/3 + 2/3 sqrt(3)), -2/3; 2/3, 0, 2/3 - (6/3 + 2/3 sqrt(3))) mat(beta_1; beta_2; beta_3) = mat(0; 0; 0) $)
#ceq($ => mat(-(1 + sqrt(3)), -3, 2; -1, -sqrt(3), -1; 1, 0, -(2 + sqrt(3))) mat(beta_1; beta_2; beta_3) = mat(0; 0; 0). $)
这给出方程
#ceq($ -(1 + sqrt(3)) beta_1 - 3 beta_2 + 2 beta_3 = 0 quad "(iv)" $)
#ceq($ -beta_1 - sqrt(3) beta_2 - beta_3 = 0 quad "(v)" $)
#ceq($ beta_1 - (2 + sqrt(3)) beta_3 = 0, quad "(vi)" $)
其以任意 $beta_3$ 表示的解为 $beta_2 = -(1 + sqrt(3)) beta_3$，$beta_1 = (2 + sqrt(3)) beta_3$。取 $beta_3 = 1$，得解 $beta_3 = 1$、$beta_2 = -(1 + sqrt(3))$、$beta_1 = (2 + sqrt(3))$。通过约束 $beta' Sigma_22 beta = 1$ 归一化所得向量：
#ceq($ beta' Sigma_22 beta = [2 + sqrt(3), -(1 + sqrt(3)), 1] mat(1, 1, 0; 1, 2, 0; 0, 0, 1) mat(2 + sqrt(3); -(1 + sqrt(3)); 1) = 6 + 2 sqrt(3) = delta_1. $)
因此归一化 $beta$（记作 $beta_((1))$）为
#ceq($ beta_((1)) = 1/sqrt(delta_1) mat(2 + sqrt(3); -(1 + sqrt(3)); 1) => v_1 = 1/sqrt(delta_1) [(2 + sqrt(3)) y_1 - (1 + sqrt(3)) y_2 + y_3]. quad "(vii)" $)
注意也可利用 10.3.1 节 (iii) 由 $alpha_((1))$ 与 $alpha_((2))$ 计算 $beta_((1))$ 与 $beta_((2))$。考虑第二特征值 $lambda_((2)) = 6/3 - 2/3 sqrt(3)$ 与方程 $(B - lambda_((2)) I) beta = O$，即
#ceq($ mat(4/3 - (6/3 - 2/3 sqrt(3)), -6/3, 4/3; -2/3, 6/3 - (6/3 - 2/3 sqrt(3)), -2/3; 2/3, 0, 2/3 - (6/3 - 2/3 sqrt(3))) mat(beta_1; beta_2; beta_3) &= mat(0; 0; 0) \
    &=> mat(-1 + sqrt(3), -3, 2; -1, sqrt(3), -1; 1, 0, -2 + sqrt(3)) mat(beta_1; beta_2; beta_3) \
    &= mat(0; 0; 0), $)
它导致方程
#ceq($ (-1 + sqrt(3)) beta_1 - 3 beta_2 + 2 beta_3 = 0 quad "(viii)" $)
#ceq($ -beta_1 + sqrt(3) beta_2 - beta_3 = 0 quad "(ix)" $)
#ceq($ beta_1 + (-2 + sqrt(3)) beta_3 = 0. quad "(x)" $)
于是当 $beta_3 = 1$ 时，$beta_1 = 2 - sqrt(3)$，$beta_2 = sqrt(3) - 1$。在约束 $beta' Sigma_22 beta = 1$ 下，有
#ceq($ beta' Sigma_22 beta = [2 - sqrt(3), sqrt(3) - 1, 1] mat(1, 1, 0; 1, 2, 0; 0, 0, 1) mat(2 - sqrt(3); sqrt(3) - 1; 1) = 6 - 2 sqrt(3) = delta_2. $)
因此归一化 $beta$ 为
#ceq($ beta_((2)) = 1/sqrt(delta_2) mat(2 - sqrt(3); sqrt(3) - 1; 1) => v_2 = 1/sqrt(delta_2) [(2 - sqrt(3)) y_1 + (sqrt(3) - 1) y_2 + y_3]. quad "(xi)" $)
读者也可验证此 $beta_((2))$ 的解与 10.3.1 节 (iii) 所得相同。因此典范变量对如下：由 (ii) 与 (vii) 得第一典范变量对 $(u_1, v_1)$，由 (iii) 与 (xi) 得第二对 $(u_2, v_2)$。这意味着 $u_1$ 是 $v_1$ 的最佳预测子，反之亦然；$u_2$ 是 $v_2$ 的次佳预测子，反之亦然。

下面确认没有计算错误。考虑
#ceq($ alpha'_((1)) Sigma_12 beta_((1)) = 1/sqrt(gamma_1 delta_1) [1, -(2 + sqrt(3))] mat(1, 1, 1; 1, -1, 1) mat(2 + sqrt(3); -(1 + sqrt(3)); 1) = 1/sqrt(gamma_1 delta_1) 4 (3 + 2 sqrt(3)), $)
其中
#ceq($ gamma_1 delta_1 = 6(2 + sqrt(3)) 2(3 + sqrt(3)) = 12(9 + 5 sqrt(3)), $)
故
#ceq($ ([alpha'_((1)) Sigma_12 beta_((1))]^2)/(gamma_1 delta_1) &= (16(3 + 2 sqrt(3))^2)/(12(9 + 5 sqrt(3))) \
    &= (16(21 + 12 sqrt(3)))/(12(9 + 5 sqrt(3))) \
    &= (4(7 + 4 sqrt(3)))/(3(9 + 5 sqrt(3))) \
    &= (4(7 + 4 sqrt(3))(9 - 5 sqrt(3)))/6 \
    &= 2/3 (3 + sqrt(3)) \
    &= 2 + 2/3 sqrt(3) \
    &= lambda_((1)), $)
即 $A$ 的最大特征值，这印证了 $alpha_((1))$、$beta_((1))$ 与 $lambda_((1))$ 的结果。类似可验证 $alpha_((2))$、$beta_((2))$ 与 $lambda_((2))$ 的计算正确。]

#heading(level: 2, outlined: true, bookmarked: true)[10.4　典范相关矩阵的抽样分布]

考虑来自 $Z = mat(X; Y)$、容量为 $n$ 的简单随机样本。令 $(p + q) times (p + q)$ 样本乘积和矩阵记作 $S$，并设 $Z$ 具有实 $(p + q)$ 元标准 Gaussian 密度。则 $S$ 具有以单位矩阵为参数矩阵、自由度为 $m = n - 1$ 的实 $(p + q)$ 元 Wishart 分布，其中 $n$ 为样本量。记 $S$ 的密度为 $f (S)$，
#eqn("10.4.1", $ f (S) = |S|^(m/2 - (p + q - 1)/2)/(2^(m (p + q)/2) Gamma_(p + q) (m/2)) e^(-1/2 "tr"(S)), quad S > O, quad m >= p + q. $)
如下分块 $S$：
#ceq($ S = mat(S_11, S_12; S_21, S_22), quad S_11 "is" p times p, quad S_22 "is" q times q, $)
并令 $d S = d S_11 ∧ d S_22 ∧ d S_12$。注意 $"tr"(S) = "tr"(S_11) + "tr"(S_22)$，且
#ceq($ |S| = |S_22| |S_11 - S_12 S_22^(-1) S_21| = |S_22| |S_11| |I - S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2)|. $)
令 $U = S_11^(-1/2) S_12 S_22^(-1/2)$，对固定的 $S_11$ 与 $S_22$，$d U = |S_11|^(-q/2) |S_22|^(-p/2) d S_12$，于是 $S_11, S_22, S_12$ 的联合密度为
#eqn("10.4.2", $ &f_1 (S) d S_11 ∧ d S_22 ∧ d S_12 \
    &= (|S_11|^(m/2 - (p + 1)/2) e^(-1/2 "tr"(S_11)))/(2^(m p/2) Gamma_p (m/2)) d S_11 times (|S_22|^(m/2 - (q + 1)/2) e^(-1/2 "tr"(S_22)))/(2^(m q/2) Gamma_q (m/2)) d S_22 times (Gamma_p (m/2) Gamma_q (m/2))/(Gamma_(p + q) (m/2)) |I \
    &quad - U U'|^(m/2 - (p + q - 1)/2) d U. $)
由 (10.4.2) 可见 $S_11$、$S_22$ 与 $U$ 相互独立分布，$S_11$、$S_22$ 与 $W = U U'$ 也如此。此外 $S_11 ~ W_p (m, I)$，$S_22 ~ W_q (m, I)$。注意 $W = U U' = S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2)$ 为样本典范相关矩阵。由第 4 章定理 4.2.3，对 $p <= q$ 且 $U$ 满秩 $p$，
#eqn("10.4.3", $ d U = pi^(p q/2)/(Gamma_p (q/2)) |W|^(q/2 - (p + 1)/2) d W. $)
从 (10.4.2) 对 $S_11$ 与 $S_22$ 积分并代入 $d S_12$，得到 $W$ 的密度的如下表示：
#ceq($ f_2 (W) = (pi^(p q/2))/(Gamma_p (q/2)) (Gamma_p (m/2) Gamma_q (m/2))/(Gamma_(p + q) (m/2)) |W|^(q/2 - (p + 1)/2) |I - W|^((m - q)/2 - (p + 1)/2), $)
其中
#ceq($ (Gamma_q (m/2))/(Gamma_(p + q) (m/2)) = (pi^(q(q - 1)/4))/(pi^((p + q)(p + q - 1)/4)) (Gamma (m/2) dots.c Gamma (m/2 - (q - 1)/2))/(Gamma (m/2) dots.c Gamma (m/2 - (p + q - 1)/2)) = 1/(pi^(p q/2) Gamma_p ((m - q)/2)). $)
因此 $W$ 的密度为
#eqn("10.4.4", $ f_2 (W) = (Gamma_p (m/2))/(Gamma_p (q/2) Gamma_p ((m - q)/2)) |W|^(q/2 - (p + 1)/2) |I - W|^((m - q)/2 - (p + 1)/2). $)
于是有如下结果：

#thm("10.4.1")[令 $Z, S, S_11, S_22, S_12, U, W$ 如前所定义。则对 $p <= q$ 且 $U$ 满秩 $p$，$p times p$ 典范相关矩阵 $W = U U'$ 具有参数为 $(q/2, (m - q)/2)$ 的实矩阵变量 1 型 beta 密度，即 (10.4.4) 所指定者，其中 $m >= p + q$，$m = n - 1$。]

当 $q <= p$ 且 $S_21$ 满秩 $q$ 时，典范相关矩阵 $W_1 = U' U = S_22^(-1/2) S_21 S_11^(-1) S_12 S_22^(-1/2)$ 将具有 (10.4.4) 所给密度，其中 $p$ 与 $q$ 互换。

设 $p <= q$，并考虑 $W_1 = U' U$ 的密度。此情形由于 $U$ 的秩为 $p <= q$，$U' U$ 为实半正定。然而，把如下行列式用两种不同方式展开：
#ceq($ abs(mat(I_p, U; U', I_q)) = |I_p - U U'| = |I_q - U' U|, $)
由 (10.4.2) 可得 $q times q$ 矩阵 $U' U$ 的分布等价于 (10.4.4) 所给的 $p times p$ 矩阵 $U U'$ 的分布。Mathai (1981) 在 $Sigma_12 != O$ 的假设下，对 Gaussian 总体导出了样本典范相关矩阵的分布。

#heading(level: 3, outlined: true, bookmarked: true)[10.4.1　特征值与特征向量的联合密度]

不失一般性，令 $p <= q$ 且 $U$ 满秩 $p$。设 $W$ 表示样本典范相关矩阵，其密度由 (10.4.4) 给出（总体典范矩阵为零矩阵的情形）。设 $W$ 的特征值互不相同，$1 > nu_1 > nu_2 > dots.c > nu_p > 0$。注意 $nu_j = r_((j))^2$，其中 $r_((j))$（$j = 1, dots, p$）为样本典范相关。对唯一 $p times p$ 正交矩阵 $Q$（$Q Q' = I$，$Q' Q = I$），有 $Q' W Q = "diag"(nu_1, dots, nu_p) equiv D$。考虑从 $W$ 到 $D$ 与 $W$ 的归一化特征向量（构成 $Q$ 的列）的变换。则如定理 8.2.1 或 Mathai (1997) 定理 4.4 所解释，
#eqn("10.4.5", $ d W = { product_(i < j) (nu_i - nu_j) } d D ∧ h (Q) $)
其中 $h (Q) = ∧ [(d Q) Q']$ 是与 $Q$ 相关的微分元素，且有如下结果：

#thm("10.4.2")[密度由 (10.4.4) 指定的 $W = U U'$（假定 $U$ 满秩 $p$）的不同特征值 $1 > nu_1 > nu_2 > dots.c > nu_p > 0$（$p <= q$）与对应于 $nu_1, dots, nu_p$ 的归一化特征向量的联合密度（记作 $f_3 (D, Q)$）如下：
#eqn("10.4.6", $ &f_3 (D, Q) d D ∧ h (Q) \
    &= (Gamma_p (m/2))/(Gamma_p (q/2) Gamma_p ((m - q)/2)) { product_(j=1)^p nu_j^(q/2 - (p + 1)/2) } { product_(j=1)^p (1 - nu_j)^((m - q)/2 - (p + 1)/2) } times { product_(i < j) (nu_i - nu_j) } d D ∧ h (Q) $)
其中 $h (Q)$ 如 (10.4.5) 所定义。为得到样本典范相关平方 $r_((j))^2$ 与相应典范向量的联合密度，只需把 $nu_j$ 替换为 $r_((j))^2$，$1 > r_((1))^2 > dots.c > r_((p))^2 > 0$，$-1 < r_((j)) < 1$，$j = 1, dots, p$。]

此实情形中，从 (10.4.6) 对 $h (Q)$ 积分即可确定特征值的联合密度。由定理 4.2.2，
#eqn("10.4.7", $ integral_(O_p) h (Q) = pi^(p^2/2)/(Gamma_p (p/2)), $)
此结果也在 Mathai (1997) 中陈述。复情形中，(10.4.7) 右端为 $pi^(p(p - 1)) / tilde(Gamma)_p (p)$。因此，特征值的联合密度，或等价地 $D$ 的密度与 $Q$ 的密度如下：

#thm("10.4.3")[当 $p <= q$ 且 $U$ 满秩 $p$ 时，(10.4.4) 中典范相关矩阵 $W$ 的不同特征值 $1 > nu_1 > dots.c > nu_p > 0$ 的联合密度（可由 (10.4.6) 得到，记作 $f_4 (D)$）为
#eqn("10.4.8", $ f_4 (D) = (Gamma_p (m/2))/(Gamma_p (q/2) Gamma_p ((m - q)/2)) pi^(p^2/2)/(Gamma_p (p/2)) { product_(j=1)^p nu_j^(q/2 - (p + 1)/2) } times { product_(j=1}^p (1 - nu_j)^((m - q)/2 - (p + 1)/2) } { product_(i < j) (nu_i - nu_j) }, $)
而与 $W$ 相关联的归一化特征向量的联合密度（记作 $f_5 (Q)$）为
#eqn("10.4.9", $ f_5 (Q) = (Gamma_p (p/2))/pi^(p^2/2) h (Q) $)
其中 $h (Q)$ 如 (10.4.5) 所定义。为得到样本典范相关平方 $r_((j))^2$ 的联合密度，应在 (10.4.8) 中把 $nu_j$ 替换为 $r_((j))^2$，$j = 1, 2, dots, p$。]

#exmp("10.4.1")[验证 (10.4.8) 对 $p = 2$、$m - q = p + 1$（$q$ 为自由参数）是密度。]

#sol[对 $m - q = p + 1$、$p = 2$，(10.4.8) 的右端变为
#ceq($ (Gamma_p ((q + p + 1)/2))/(Gamma_p (q/2) Gamma_p ((p + 1)/2)) pi^(p^2/2)/(Gamma_p (p/2)) (nu_1 nu_2)^((q - (p + 1))/2) (nu_1 - nu_2) = (Gamma_2 ((q + 3)/2))/(Gamma_2 (q/2) Gamma_2 ((p + 1)/2)) pi^2/(Gamma_2 (1)) (nu_1 nu_2)^((m - 3)/2) (nu_1 - nu_2). quad "(i)" $)
常数部分化简如下：
#ceq($ (Gamma_2 ((q + 3)/2))/(Gamma_2 (q/2) Gamma_2 ((p + 1)/2)) pi^2/(Gamma_2 (1)) = (Gamma ((q + 3)/2) Gamma ((q + 2)/2))/(sqrt(pi) [Gamma (q/2) Gamma ((q - 1)/2)] [Gamma (3/2) Gamma (1)]) pi^2/(sqrt(pi) Gamma (1) Gamma (1/2)); quad "(ii)" $)
现在注意到
#ceq($ Gamma ((q + 3)/2) = (q + 1)/2 (q - 1)/2 Gamma ((q - 1)/2) quad "and" quad Gamma ((q + 2)/2) = q/2 Gamma (q/2), $)
把这些值代入 (ii)，常数部分变为
#ceq($ ((q + 1)/2)((q - 1)/2)(q/2) sqrt(pi) (1/2) sqrt(pi))/(pi^2) pi^2/(sqrt(pi) sqrt(pi)) = (q - 1) q (q + 1)/4. quad "(iii)" $)
下面证明总积分等于 1。积分部分如下：
#ceq($ integral_(nu_1 = 0)^1 integral_(nu_2 = 0)^(nu_1) (nu_1 nu_2)^((q - 3)/2) (nu_1 - nu_2) d nu_1 ∧ d nu_2 = integral_0^1 nu_1^((q - 1)/2) (integral_0^(nu_1) nu_2^((q - 3)/2) d nu_2) d nu_1 - integral_0^1 nu_1^((q - 3)/2) (integral_0^(nu_1) nu_2^((q - 1)/2) d nu_2) d nu_1 $)
#ceq($ = integral_0^1 (nu_1^(q - 1))/((q - 1)/2) d nu_1 - integral_0^1 (nu_1^(q - 1))/((q + 1)/2) d nu_1 = 1/(q (q - 1)/2) - 1/(q (q + 1)/2) = 4/((q - 1) q (q + 1)). quad "(iv)" $)
(iii) 与 (iv) 之积等于 1，这验证了 $m - q = p + 1$、$p = 2$ 时 (10.4.8) 是密度。至此计算完毕。]

#heading(level: 3, outlined: true, bookmarked: true)[10.4.2　检验总体典范相关是否等于零]

在对称形式中，只要 $Sigma_12 = O$，总体典范相关矩阵就是零矩阵，即 $Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2) = O$。因此当 $Sigma_12 = O$ 时典范相关等于零，反之亦然。如 6.8.2 节所解释，对 Gaussian 分布总体情形检验此假设的似然比准则 $u_4$ 有单调函数。已建立
#eqn("10.4.10", $ u_4 = |S|/(|S_11| |S_22|) = |I - S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2)| = |I - U U'| = |I - W| = product_(j=1)^p (1 - r_((j))^2) $)
其中 $r_((j))$（$j = 1, dots, p$）为样本典范相关。由 (10.4.2) 还可看出，当 $U$ 满秩 $p$ 时，$U$ 具有矩形矩阵变量 1 型 beta 分布，$W = U U'$ 具有实矩阵变量 1 型 beta 分布。由于 6.8.2 节已确定，在 $H_o$ 下 $u_4$ 的任意 $h$ 阶矩为
#eqn("10.4.11", $ EE[u_4^h | H_o] = c (product_(j=p+1)^(p+q) Gamma (m/2 - (j - 1)/2 + h))/(product_(j=1)^q Gamma (m/2 - (j - 1)/2 + h)), quad m = n - 1, $)
其中 $n$ 为样本量，$c$ 使 $EE[u_4^0 | H_o] = 1$，则 $u_4$ 的密度可用 G 函数表示。同节还证明了 $-n ln u_4$ 渐近服从自由度为 $((p + q)(p + q - 1))/2 - (p(p - 1))/2 - (q(q - 1))/2 = p q$ 的实卡方随机变量，这对应于假设 $Sigma_12 = O$ 所限制的参数个数，因为 $Sigma_12$ 有 $p q$ 个自由参数。于是有如下结果：

#thm("10.4.4")[考虑假设 $H_o: rho_((1)) = dots.c = rho_((p)) = 0$，即总体典范相关 $rho_((j))$（$j = 1, dots, p$）全等于零，这等价于假设 $H_o: Sigma_12 = O$。令 $u_4$ 表示检验此假设的似然比准则的 $2/n$ 次根。则当样本量 $n -> infinity$ 时，在 $H_o$ 下，
#eqn("10.4.12", $ -n ln u_4 = -2 ln "(the likelihood ratio criterion)" -> chi_(p q)^2, $)
$chi_nu^2$ 表示自由度为 $nu$ 的实卡方随机变量。]

第 6 章已给出一个说明性数值例子。

#note("10.1")[最初假定 $Sigma > O$、$Sigma_11 > O$、$Sigma_22 > O$。然而 $Sigma_12 = Sigma'_21$ 可以满秩或不满秩，某些元素也可能等于零。注意 $Sigma_12 Sigma_22^(-1) Sigma_21$ 或正定或半正定。当 $p <= q$ 且 $Sigma_12$ 的秩为 $p$ 时，$Sigma_12 Sigma_22^(-1) Sigma_21 > O$，此情形全部 $p$ 个典范相关为正。若 $Sigma_12$ 不满秩，则先前定义的 $W$ 的某些特征值以及相应典范相关将等于零；当 $q <= p$ 时，关于 $Sigma_21$、$W'$ 及所得典范相关的类似结论也成立。此方面不再从推断角度进一步研究。]

#note("10.2")[考虑 $X$ 关于 $Y$ 的回归，即 $EE[X | Y]$，其中 $Z = mat(X; Y)$ 具有如下实 $(p + q)$ 元正态分布：
#ceq($ Z ~ N_(p + q) (mu, Sigma), quad Sigma > O, quad Sigma = mat(Sigma_11, Sigma_12; Sigma_21, Sigma_22), $)
$Sigma_11 = "Cov"(X) > O$ 为 $p times p$，$Sigma_22 = "Cov"(Y) > O$ 为 $q times q$。则由方程 (3.3.5)，有
#ceq($ EE[X | Y] = mu_((1)) + Sigma_12 Sigma_22^(-1) (Y - mu_((2))), quad "where" mu' = (mu'_((1)), mu'_((2))), quad "Cov"(X | Y) = Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21. $)
回归分析在条件空间上进行，其中 $Y$ 由非随机实标量变量组成或取给定实标量随机变量的值；而典范相关分析在 $Z$ 的整个空间上进行。显然这些技术涉及不同方法。当 $Y$ 取给定随机变量值时，$Sigma_12$ 与 $Sigma_22$ 有意义。此情形假设 $H_o: Sigma_12 = O$（此时回归系数矩阵为零矩阵，或等价地，$Y$ 对预测 $X$ 无贡献）意味着典范相关矩阵 $Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2)$ 也为零矩阵。相应地，此情形“无回归”假设 $Sigma_12 = O$（$Y$ 对预测 $X$ 无贡献）等价于典范相关全等于零的假设，反之亦然。]

#heading(level: 2, outlined: true, bookmarked: true)[10.5　典范相关矩阵的一般抽样分布]

设 $(p + q) times 1$ 实向量随机变量 $Z = mat(X; Y) ~ N_(p + q) (mu, Sigma)$，$Sigma > O$。考虑来自此 Gaussian 总体的容量为 $n$ 的简单随机样本，并如上一节分块样本乘积和矩阵 $S$。令样本典范相关矩阵记作 $R$，相应总体典范相关矩阵记作 $P$，即
#ceq($ R = S_11^(-1/2) S_12 S_22^(-1) S_21 S_11^(-1/2) quad "and" quad P = Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2). $)
现在考察 $R$ 的分布，假设 $P != O$。令 $I - R$ 的行列式记作 $u$，有
#ceq($ u = |I - R| = |S_11 - S_12 S_22^(-1) S_21| |S_11|^(-1) = |S|/(|S_11| |S_22|). $)
于是 $u$ 的 $h$ 阶矩为
#ceq($ EE[u^h] = EE[(|S|/(|S_11| |S_22|))^h] = EE[|S|^h |S_11|^(-h) |S_22|^(-h)]. $)
由于 $S, S_11, S_22$ 是 $S$ 的函数，可对 $S$ 的密度（即自由度为 $m = n - 1$、参数矩阵为 $Sigma > O$ 的 Wishart 密度）积分。于是对 $m >= p + q$，
#eqn("10.5.1", $ EE[u^h] = 1/(|2 Sigma|^(m/2) Gamma_(p + q) (m/2)) integral_(S > O) (|S|/(|S_11| |S_22|))^h |S|^(m/2 - (p + q + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S)) d S. $)
把 $S$ 替换为 $1/2 S$ 使含 2 的因子中的 2 消去，并把 $|S_11|^(-h)$ 与 $|S_22|^(-h)$ 替换为等价积分：
#ceq($ |S_11|^(-h) = 1/(Gamma_p (h)) integral_(Y_1 > O) |Y_1|^(h - (p + 1)/2) e^(-"tr"(Y_1 S_11)) d Y_1, quad Re (h) > (p - 1)/2; $)
#ceq($ |S_22|^(-h) = 1/(Gamma_q (h)) integral_(Y_2 > O) |Y_2|^(h - (q + 1)/2) e^(-"tr"(Y_2 S_22)) d Y_2, quad Re (h) > (q - 1)/2. $)
于是
#eqn("10.5.2", $ &EE[u^h] \
    &= 1/(|Sigma|^(m/2) Gamma_(p + q) (m/2)) 1/(Gamma_p (h) Gamma_q (h)) integral_(Y_1 > O) integral_(Y_2 > O) |Y_1|^(h - (p + 1)/2) |Y_2|^(h - (q + 1)/2) \
    &quad integral_(S > O) |S|^(m/2 + h - (p + q + 1)/2) times e^(-"tr"((Sigma^(-1) + Y) S)) d S ∧ d Y_1 ∧ d Y_2 $)
其中
#ceq($ "tr"(Y S) = "tr"({ mat(Y_1, O; O, Y_2) mat(S_11, S_12; S_21, S_22) }) = "tr"(Y_1 S_11) + "tr"(Y_2 S_22), quad Y = mat(Y_1, O; O, Y_2). $)
对 (10.5.2) 中的 $S$ 积分得
#ceq($ EE[u^h] = (Gamma_(p + q) (m/2 + h))/(Gamma_(p + q) (m/2)) 1/(|Sigma|^(m/2) Gamma_p (h) Gamma_q (h)) integral_(Y_1 > O) integral_(Y_2 > O) |Y_1|^(h - (p + 1)/2) |Y_2|^(h - (q + 1)/2) times |Sigma^(-1) + Y|^(-(m/2 + h)) d Y_1 ∧ d Y_2. $)
令
#ceq($ Sigma^(-1) = mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22)) => [Sigma^(-1) + Y] = mat(Sigma^(11) + Y_1, Sigma^(12); Sigma^(21), Sigma^(22) + Y_2). $)
则行列式可展开如下：
#ceq($ |Sigma^(-1) + Y| = |Sigma^(22) + Y_2| |Sigma^(11) + Y_1 - Sigma^(12) (Sigma^(22) + Y_2)^(-1) Sigma^(21)| = |Sigma^(22) + Y_2| |Y_1 + B|, $)
其中 $B = Sigma^(11) - Sigma^(12) (Sigma^(22) + Y_2)^(-1) Sigma^(21)$，故
#ceq($ |Sigma^(-1) + Y|^(-(m/2 + h)) = |Sigma^(22) + Y_2|^(-(m/2 + h)) |I + B^(-1) Y_1|^(-(m/2 + h)) |B|^(-(m/2 + h)). $)
收集含 $Y_1$ 的因子并积分，有
#ceq($ 1/(Gamma_p (h)) integral_(Y_1 > O) |Y_1|^(h - (p + 1)/2) |I + B^(-1) Y_1|^(-(m/2 + h)) d Y_1 = (Gamma_p (m/2))/(Gamma_p (m/2 + h)) |B|^h, quad Re (h) > (p - 1)/2, $)
且 $|B|^(-(m/2 + h)) |B|^h = |B|^(-m/2)$。注意到
#ceq($ abs(mat(Sigma^(11), Sigma^(12); Sigma^(21), Sigma^(22) + Y_2)) = cases(|Sigma^(11)| |Sigma^(22) + Y_2 - Sigma^(21) (Sigma^(11))^(-1) Sigma^(12)|, |Sigma^(22) + Y_2| |Sigma^(11) - Sigma^(12) (Sigma^(22) + Y_2)^(-1) Sigma^(21)| = |Sigma^(22) + Y_2| |B|, ) $)
故 $|B|$ 可表示为如下形式：
#ceq($ |B| = (|Sigma^(11)| |Y_2 + C|)/(|Sigma^(22) + Y_2|), quad C = Sigma^(22) - Sigma^(21) (Sigma^(11))^(-1) Sigma^(12) = Sigma_22^(-1), quad "(i)" $)
因此
#ceq($ |B|^(-m/2) &= |Sigma^(11)|^(-m/2) |Y_2 + Sigma_22^(-1)|^(-m/2) |Y_2 + Sigma^(22)|^(m/2) \
    &=> |B|^(-m/2) |Y_2 + Sigma^(22)|^(-(m/2 + h)) \
    &= |Sigma^(11)|^(-m/2) |Y_2 + Sigma_22^(-1)|^(-m/2) |Y_2 + Sigma^(22)|^(-h). quad "(ii)" $)
收集全部含 $Y_2$ 的因子并积分，得：
#ceq($ 1/(Gamma_q (h)) integral_(Y_2 > O) |Y_2|^(h - (q + 1)/2) |Y_2 + Sigma_22^(-1)|^(-m/2) |Y_2 + Sigma^(22)|^(-h) d Y_2 &= |Sigma^(22)|^(m/2 + h)/Gamma_q (h) integral_(Y_2 > O) |Y_2|^(h - (q + 1)/2) |I \
    &quad + Sigma_22^(1/2) Y_2 Sigma_22^(1/2)|^(-m/2) times |Sigma_22^(1/2) Y_2 Sigma_22^(1/2) + Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)|^(-h) d Y_2 $)
#ceq($ = |Sigma^(22)|^(m/2)/Gamma_q (h) integral_(W > O) |W|^(h - (q + 1)/2) |I + W|^(-m/2) |W + Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)|^(-h) d W, quad W = Sigma_22^(1/2) Y_2 Sigma_22^(1/2), quad "(iii)" $)
因为 $W = Sigma_22^(1/2) Y_2 Sigma_22^(1/2) => d Y_2 = |Sigma_22|^(-(q + 1)/2) d W$。现在令 $W = U^(-1) - I$，故 $d W = |U|^(-(q + 1)) d U$，$O < U < I$，则 (iii) 中的表达式（记作 $delta$）变为
#ceq($ delta = |Sigma^(22)|^(m/2)/Gamma_q (h) integral_(O < U < I) |U|^(m/2 - (q + 1)/2) |I - U|^(h - (q + 1)/2) |I - A U|^(-h) d U $)
其中 $A = I - Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)$。注意由于 $|Sigma|^(m/2) = |Sigma^(22)|^(m/2) |Sigma^(11) - Sigma^(12) (Sigma^(22))^(-1) Sigma^(21)|^(m/2) = |Sigma^(22)|^(m/2) |Sigma^(11)|^(-m/2) times?$ 更准确地，常数部分分母中的 $|Sigma|^(m/2)$ 相消（结合 $|Sigma^(22)|^(m/2) |Sigma^(11)|^(-m/2)$ 关系），剩余常数表达式为
#ceq($ (Gamma_(p + q) (m/2 + h))/(Gamma_(p + q) (m/2)) (Gamma_p (m/2))/(Gamma_p (m/2 + h)). quad "(iv)" $)
$delta$ 的积分部分可利用矩阵变量 Gauss 超几何函数的 Euler 表示计算，如 Mathai (1997) 公式 (5.2.15) 所给：
#ceq($ (Gamma_q (a) Gamma_q (c - a))/(Gamma_q (c)) {}_2 F_1 (a, b; c; X) = integral_(O < Z < I) |Z|^(a - (q + 1)/2) |I - Z|^(c - a - (q + 1)/2) |I - X Z|^(-b) d Z $)
其中 $O < Z < I$ 与 $O < X < I$ 为 $q times q$ 实矩阵。于是 $delta$ 可表示为
#ceq($ delta = (Gamma_q (m/2) Gamma_q (h))/(Gamma_q (m/2 + h) Gamma_q (h)) {}_2 F_1 (m/2, h; m/2 + h; I - Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)), $)
故
#eqn("10.5.3", $ EE[u^h] = (Gamma_(p + q) (m/2 + h) Gamma_p (m/2))/(Gamma_(p + q) (m/2) Gamma_p (m/2 + h)) (Gamma_q (m/2))/(Gamma_q (m/2 + h)) {}_2 F_1 (m/2, h; m/2 + h; I - Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)). $)
对 $p <= q$，由矩阵变量 gamma 函数的定义，$Gamma_(p + q) (alpha) = pi^(-p q/2) Gamma_q (alpha) Gamma_p (alpha - q/2)$。因此 (10.5.3) 中的常数部分化简为
#ceq($ (Gamma_p ((m - q)/2 + h))/(Gamma_p ((m - q)/2)) (Gamma_p (m/2))/(Gamma_p (m/2 + h)). $)
于是
#eqn("10.5.4", $ EE[u^h] = (Gamma_p ((m - q)/2 + h))/(Gamma_p ((m - q)/2)) (Gamma_p (m/2))/(Gamma_p (m/2 + h)) {}_2 F_1 (m/2, h; m/2 + h; I - Sigma_22^(1/2) Sigma^(22) Sigma_22^(1/2)) $)
对 $m >= p + q$，$Re (h) > -m/2 + (p - 1)/2 + q/2$，$p <= q$。若先对 $Y_2$ 而非 $Y_1$ 积分，将得到以 $I - Sigma_11^(1/2) Sigma^(11) Sigma_11^(1/2)$ 为宗量的超几何函数，即
#eqn("10.5.5", $ EE[u^h] = (Gamma_p ((m - q)/2 + h))/(Gamma_p ((m - q)/2)) (Gamma_p (m/2))/(Gamma_p (m/2 + h)) {}_2 F_1 (m/2, h; m/2 + h; I - Sigma_11^(1/2) Sigma^(11) Sigma_11^(1/2)). $)

#heading(level: 3, outlined: true, bookmarked: true)[10.5.1　复相关系数的抽样分布]

当 $p = 1$、$q > 1$ 时，$r_(1(1 dots.c q))^2$ 等于样本复相关系数 $r_(1(1 dots.c q))$ 的平方。此情形 (10.5.5) 中的宗量为实标量，等于 $1 - sigma_(11) sigma^(11)$，实矩阵变量 $Gamma_p (dot.c)$ 函数简化为 $Gamma (dot.c)$ 函数，且 $u = 1 - r_(1(1 dots.c q))^2$。令 $y = r_(1(1 dots.c q))^2$，对 $p = 1$，$EE[1 - y]^h$ 由 (10.5.5) 得到，$2 F_1$ 超几何函数的宗量为
#eqn("10.5.6", $ 1 - sigma_(11) sigma^(11) = 1 - sigma_(11) (sigma_(11) - Sigma_12 Sigma_22^(-1) Sigma_21)^(-1) = - (Sigma_12 Sigma_22^(-1) Sigma_21)/(sigma_(11) - Sigma_12 Sigma_22^(-1) Sigma_21). $)
对 (10.5.5) 取 $h = s - 1$、$p = 1$ 的逆 Mellin 变换，可将样本复相关平方的密度 $f (y)$ 表示为
#eqn("10.5.7", $ f (y) = (1 - rho^2)^(m/2) (Gamma (m/2))/(Gamma ((m - q)/2) Gamma (q/2)) y^(q/2 - 1) (1 - y)^((m - q)/2 - 1) {}_2 F_1 (m/2, m/2; q/2; rho^2 y) $)
其中 $rho^2$ 为总体复相关平方，即 $rho^2 = [Sigma_12 Sigma_22^(-1) Sigma_21] / sigma_(11)$。可通过计算 (10.5.7) 中 $1 - y$ 的 $h$ 阶矩验证该结果。展开 $2 F_1$ 函数然后积分，可如下确定 $h$ 阶矩：
#ceq($ EE[1 - y]^h = (1 - rho^2)^(m/2) (Gamma (m/2))/(Gamma ((m - q)/2) Gamma (q/2)) sum_(k = 0)^infinity ((m/2)_k (m/2)_k)/((q/2)_k) (rho^2)^k/(k!) times integral_0^1 y^(q/2 + k - 1) (1 - y)^((m - q)/2 + h - 1) d y, $)
积分部分为
#ceq($ (Gamma (q/2 + k) Gamma ((m - q)/2 + h))/(Gamma (m/2 + h + k)) = (Gamma (q/2) Gamma ((m - q)/2 + h))/(Gamma (m/2 + h)) ((q/2)_k)/((m/2 + h)_k), $)
故
#eqn("10.5.8", $ EE[1 - y]^h = (1 - rho^2)^(m/2) (Gamma ((m - q)/2 + h))/(Gamma ((m - q)/2)) (Gamma (m/2))/(Gamma (m/2 + h)) {}_2 F_1 (m/2, m/2; m/2 + h; rho^2). $)
应用关系
#eqn("10.5.9", $ {}_2 F_1 (a, b; c; z) = (1 - z)^(-b) {}_2 F_1 (c - a, b; c; z/(z - 1)), $)
有
#ceq($ {}_2 F_1 (m/2, m/2; m/2 + h; rho^2) = (1 - rho^2)^(-m/2) {}_2 F_1 (h, m/2; m/2 + h; rho^2/(rho^2 - 1)), $)
而
#ceq($ rho^2/(rho^2 - 1) = - (Sigma_12 Sigma_22^(-1) Sigma_21)/(sigma_(11) - Sigma_12 Sigma_22^(-1) Sigma_21), $)
与 (10.5.6) 一致。注意到 $(1 - rho^2)^(m/2)$ 相消，故对 $p = 1$，(10.5.8) 与 (10.5.5) 一致。

还可得到样本典范相关矩阵密度的表示，其 M 变换由 (10.5.5) 给出（$p <= q$）。这可重复本节所考虑特例所用的步骤实现，得到如下密度：
#eqn("10.5.10", $ f (R) = |I - P|^(m/2) (Gamma_p (m/2))/(Gamma_p ((m - q)/2) Gamma_p (q/2)) |R|^(q/2 - (p + 1)/2) |I - R|^((m - q)/2 - (p + 1)/2) times {}_2 F_1 (m/2, m/2; q/2; P^(1/2) R P^(1/2)) $)
其中 $P = Sigma_11^(-1/2) Sigma_12 Sigma_22^(-1) Sigma_21 Sigma_11^(-1/2)$ 为总体典范相关矩阵。注意给出某个 M 变换的函数不必唯一。不过利用实矩阵变量情形的 Laplace 变换及其逆，Mathai (1981) 已证明 (10.5.10) 所指定的函数实际上是 $R$ 的唯一密度。

#heading(level: 2, outlined: true, bookmarked: true)[习题 10]

#numlist((
  [在例 10.3.2 中，验证 $([alpha'_((2)) Sigma_12 beta_((2))]^2)/(gamma_2 delta_2) = lambda_2$，其中 $lambda_2$ 是典范相关矩阵 $A$ 的第二大特征值。],
  [在例 10.3.2 中，使用方程 (10.1.1) 或其后方程 (ii) 取 $rho_1 = rho_2 = rho$，由 $alpha_((1))$ 与 $alpha_((2))$ 计算 $beta_((1))$ 与 $beta_((2))$。先求 $beta$，在约束 $beta' Sigma_22 beta = 1$ 下归一化，然后得到 $beta_((1))$ 与 $beta_((2))$。再验证结果 $([alpha'_((1)) Sigma_12 beta_((1))]^2)/(gamma_1 delta_1) = lambda_1$ 与 $([alpha'_((2)) Sigma_12 beta_((2))]^2)/(gamma_2 delta_2) = lambda_2$，其中 $lambda_1$ 与 $lambda_2$ 是典范相关矩阵 $A$ 的最大与第二大特征值。],
  [设
#ceq($ X &= mat(x_1; x_2; x_3), quad Y \
    &= mat(y_1; y_2), quad "Cov"(X) \
    &= Sigma_11 \
    &= mat(1, 1, 0; 1, 3, 0; 0, 0, 4), quad "Cov"(Y) \
    &= Sigma_22 \
    &= mat(2, -1; -1, 3), quad "Cov"(X, Y) \
    &= mat(1, 0; -1, 1; 1, 0), $)
其中 $x_1, x_2, x_3, y_1, y_2$ 为实标量随机变量。使用本章记号计算：(1) 典范相关 $rho_((1))$ 与 $rho_((2))$；(2) 按例 10.3.2 直接计算第一对典范变量 $(u_1, v_1)$；(3) 验证 $([beta'_((1)) Sigma_21 alpha_((1))]^2)/(gamma_1 delta_1) = lambda_1$：$B = Sigma_22^(-1/2) Sigma_21 Sigma_11^(-1) Sigma_12 Sigma_22^(-1/2)$ 的最大特征值；(4) 先用 (10.1.1) 构造 $alpha_((1))$ 与 $alpha_((2))$（在得到 $beta_((1))$ 与 $beta_((2))$ 之后）计算第二对典范变量 $(u_2, v_2)$；(5) 验证 $([beta'_((2)) Sigma_21 alpha_((2))]^2)/(gamma_2 delta_2) = lambda_2$：$B$ 的第二大特征值。],
  [重复习题 10.3，其中 $X, Y$ 及其相关协方差矩阵定义如下：
#ceq($ X &= mat(x_1; x_2; x_3), quad Y \
    &= mat(y_1; y_2; y_3), quad "Cov"(X) \
    &= Sigma_11 \
    &= mat(2, 0, 0; 0, 2, 2; 0, 2, 3), quad "Cov"(Y) \
    &= Sigma_22 \
    &= mat(2, 2, 0; 2, 3, 0; 0, 0, 2), quad "Cov"(X, Y) \
    &= Sigma_12 \
    &= mat(1, 1, 1; 1, -1, 1; -1, 1, -1), $)
其中 $x_1, x_2, x_3, y_1, y_2, y_3$ 为实标量随机变量。并计算三对典范变量。],
  [证明 (10.5.10) 所指定的密度可得 (10.5.5) 中的 M 变换。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1981): Distribution of the canonical correlation matrix, *Annals of the Institute of Statistical Mathematics*, 33(A), 35–43.]
  #refitem(2)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(3)[A. M. Mathai and H. J. Haubold (2017a): *Linear Algebra for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(4)[A. M. Mathai and H. J. Haubold (2017b): *Probability and Statistics for Physicists and Engineers*, De Gruyter, Germany.]
]
