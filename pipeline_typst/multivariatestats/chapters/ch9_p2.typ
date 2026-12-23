#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[9.5　样本主成分]

当 $X ~ N_p (O, Sigma)$，$Sigma > O$ 时，$Sigma$ 的极大似然估计为 $hat(Sigma) = 1/n S$，其中 $n > p$ 为样本量，$S$ 为样本乘积和矩阵，例如见 Mathai 与 Haubold (2017b)。一般地，无论 $Sigma$ 奇异与否、$X$ 是否为 $p$ 元 Gaussian，都可取 $hat(Sigma)$ 作为 $Sigma$ 的估计。样本特征值与特征向量可由 $hat(Sigma) beta = k beta$ 得到，其中 $beta != O$ 是 $p times 1$ 特征向量，对应于 $hat(Sigma) = 1/n S$ 的特征值 $k$。对非零 $beta$，$(hat(Sigma) - k I) beta = O => hat(Sigma) - k I$ 奇异，或 $|hat(Sigma) - k I| = 0$，且 $k$ 是 $|hat(Sigma) - k I| = 0$ 的解：
#eqn("9.5.1", $ |hat(Sigma) - k I| = 0 => (hat(Sigma) - k_j I) B_j = O, quad j = 1, dots, p. $)
只需考虑归一化特征向量 $B_j$，使 $B'_j B_j = 1$，$j = 1, dots, p$。若 $Sigma$ 的特征值互不相同，可以证明 $hat(Sigma)$ 的特征值也几乎必然互不相同，$k_1 > k_2 > dots.c > k_p$。注意尽管 $B'_j B_j = 1$，$B_j$ 并不唯一，因为 $(-B_j)'(-B_j) = 1$ 也成立。因此要求 $B_j$ 的第一个非零元素为正以保证唯一性。由于 $hat(Sigma)$ 为实对称矩阵，其特征值 $k_1, dots, k_p$ 为实数，相应归一化特征向量 $B_1, dots, B_p$ 也为实向量。此外存在完整的一组正交特征向量 $B_1, dots, B_p$，$B'_j B_j = 1$，$B'_j B_i = 0$（$i != j$），$j = 1, dots, p$，使得对 $B = (B_1, dots, B_p)$，
#eqn("9.5.2", $ B' hat(Sigma) B = K = "diag"(k_1, dots, k_p), quad hat(Sigma) B = B K quad "and" quad hat(Sigma) = k_1 B_1 B'_1 + dots.c + k_p B_p B'_p. $)
另外注意到 $k_1/(k_1 + dots.c + k_p)$ 是第一主成分所解释的数据总变异比例。类似地，$(k_1 + dots.c + k_r)/(k_1 + dots.c + k_p)$ 是前 $r$ 个主成分所占总变异的比例，$r <= p$。

#exmp("9.5.1")[设 $X$ 为 $3 times 1$ 实标量随机变量向量，$X' = [x_1, x_2, x_3]$，$EE[X] = mu$，协方差矩阵 $"Cov"(X) = Sigma > O$，其中 $mu$ 与 $Sigma$ 均未知。设以下观测向量是来自该总体的容量为 5 的简单随机样本：
#ceq($ X_1 = mat(1; 1; 0), quad X_2 = mat(-1; 1; 0), quad X_3 = mat(1; -1; -1), quad X_4 = mat(-1; -1; -1), quad X_5 = mat(0; 0; 2). $)
由这些观测值给出 $Sigma$ 的估计，并据此计算 $X$ 的主成分。]

#sol[$Sigma$ 的估计为 $hat(Sigma) = 1/n S$，其中 $n$ 为样本量，$S$ 为样本乘积和矩阵。此情形 $n = 5$。先计算 $S$。为此求样本均值向量、样本矩阵、偏差矩阵，最后求 $S$。样本均值为 $overline(X) = 1/n [X_1 + X_2 + X_3 + X_4 + X_5]$，样本矩阵为 $X = [X_1, X_2, X_3, X_4, X_5]$。样本均值矩阵为 $overline(X)_m = [overline(X), overline(X), overline(X), overline(X), overline(X)]$。偏差矩阵为 $X_d = X - overline(X)_m$，样本乘积和矩阵 $S = X_d X'_d = [X - overline(X)_m][X - overline(X)_m]'$。根据给定随机样本，这些量为
#ceq($ overline(X) = 1/5 { mat(1; 1; 0) + mat(-1; 1; 0) + mat(1; -1; -1) + mat(-1; -1; -1) + mat(0; 0; 2) } = mat(0; 0; 0), $)
#ceq($ X = [X_1, X_2, X_3, X_4, X_5] = mat(1, -1, 1, -1, 0; 1, 1, -1, -1, 0; 0, 0, -1, -1, 2), $)
#ceq($ X_d = [X_1 - overline(X), X_2 - overline(X), X_3 - overline(X), X_4 - overline(X), X_5 - overline(X)] = mat(1, -1, 1, -1, 0; 1, 1, -1, -1, 0; 0, 0, -1, -1, 2), $)
#ceq($ S = mat(1, -1, 1, -1, 0; 1, 1, -1, -1, 0; 0, 0, -1, -1, 2) mat(1, -1, 1, -1, 0; 1, 1, -1, -1, 0; 0, 0, -1, -1, 2)' = mat(4, 0, 0; 0, 4, 2; 0, 2, 6). $)
$Sigma$ 的估计为 $hat(Sigma) = 1/n S = 1/5 S$。不过由于 $hat(Sigma)$ 的特征值为 $S$ 的特征值乘以 $1/5$，$hat(Sigma)$ 与 $S$ 的归一化特征向量相同，因此使用 $S$ 计算。$S$ 的特征值由方程 $|S - lambda I| = 0$ 得到，即 $(4 - lambda)[(4 - lambda)(6 - lambda) - 4] = 0 => (4 - lambda)[lambda^2 - 10 lambda + 20] = 0 => lambda_1 = 5 + sqrt(5)$，$lambda_2 = 4$，$lambda_3 = 5 - sqrt(5)$。对应于 $lambda_1 = 5 + sqrt(5)$ 的特征向量可由方程组 $(S - lambda_1 I) X = O$ 确定，其中第一个方程给出 $x_1 = 0$，第三个方程给出 $2 x_2 + (1 - sqrt(5)) x_3 = 0$。取 $x_3 = 2$，$x_2 = -(1 - sqrt(5))$，容易验证这些值也满足第二个方程。因此一个特征向量（记作 $Y_1$）为
#ceq($ Y_1 = mat(0; sqrt(5) - 1; 2), quad "normalized form" A_1 = 1/sqrt(10 - 2 sqrt(5)) mat(0; sqrt(5) - 1; 2), $)
故第一主成分为 $u_1 = 1/sqrt(10 - 2 sqrt(5)) [(sqrt(5) - 1) x_2 + 2 x_3]$。验证 $u_1$ 的方差等于 $lambda_1$：
#ceq($ "Var"(u_1) &= 1/(10 - 2 sqrt(5)) [(sqrt(5) - 1)^2 "Var"(x_2) + 4 "Var"(x_3) + 2(sqrt(5) - 1) "Cov"(x_2, x_3)] \
    &= 1/(10 - 2 sqrt(5)) [(6 - 2 sqrt(5))(4) + 4(6) + 2(sqrt(5) - 1)(4)] \
    &= 40/(10 - 2 sqrt(5)) \
    &= 5 + sqrt(5) \
    &= lambda_1. $)
对应于 $lambda_2 = 4$ 的特征向量由 $(S - lambda_2 I) X = O$ 得到。第一个方程表明各变量任意；第二、第三个方程给出 $x_3 = 0$ 与 $x_2 = 0$。取 $x_1 = 1$，对应于 $lambda_2 = 4$ 的特征向量（记作 $Y_2$）为
#ceq($ Y_2 = mat(1; 0; 0), quad "already normalized, so" quad A_2 = mat(1; 0; 0). $)
因此第二主成分为 $u_2 = x_1$，其方差为 $"Var"(x_1) = 4$。对应于 $lambda_3 = 5 - sqrt(5)$ 的特征向量可由线性方程组 $(S - lambda_3 I) X = O$ 确定，其第一个方程给出 $x_1 = 0$，第三个方程给出 $2 x_2 + (1 + sqrt(5)) x_3 = 0$。取 $x_3 = 2$，$x_2 = -(1 + sqrt(5))$，容易验证这些值也满足第二个方程。于是特征向量（记作 $Y_3$）为
#ceq($ Y_3 = mat(0; -(sqrt(5) + 1); 2), quad "its normalized form" A_3 = 1/sqrt(10 + 2 sqrt(5)) mat(0; -(sqrt(5) + 1); 2). $)
为使矩阵 $[A_1, A_2, A_3]$ 唯一，可将 $A_3$ 乘以 $-1$，使第一个非零元素为正。因此第三主成分为 $u_3 = 1/sqrt(10 + 2 sqrt(5)) [(1 + sqrt(5)) x_2 - 2 x_3]$，如下计算所证实，其方差确等于 $lambda_3$：
#ceq($ "Var"(u_3) &= 1/(10 + 2 sqrt(5)) [(1 + sqrt(5))^2 "Var"(x_2) + 4 "Var"(x_3) - 4(1 + sqrt(5)) "Cov"(x_2, x_3)] \
    &= 1/(2(5 + sqrt(5))) [4(6 + 2 sqrt(5)) + 4(6) - 4(1 + sqrt(5))(2)] \
    &= 5 - sqrt(5) \
    &= lambda_3. $)
此外，
#ceq($ lambda_1/(lambda_1 + lambda_2 + lambda_3) = (5 + sqrt(5))/13 approx 0.52, $)
即总方差的约 52% 来自 $u_1$，或数据总变异的近 52% 由第一主成分解释。还注意到 $S [A_1, A_2, A_3] = [A_1, A_2, A_3] D$，$D = "diag"(5 + sqrt(5), 4, 5 - sqrt(5))$，或
#ceq($ S = [A_1, A_2, A_3] D mat(A'_1; A'_2; A'_3). $)
即
#ceq($ S = mat(4, 0, 0; 0, 4, 2; 0, 2, 6) = mat(0, 1, 0; (sqrt(5) - 1)/sqrt(10 - 2 sqrt(5)), 0, -(1 + sqrt(5))/sqrt(10 + 2 sqrt(5)); 2/sqrt(10 - 2 sqrt(5)), 0, 2/sqrt(10 + 2 sqrt(5))) mat(5 + sqrt(5), 0, 0; 0, 4, 0; 0, 0, 5 - sqrt(5)) mat(0, (sqrt(5) - 1)/sqrt(10 - 2 sqrt(5)), 2/sqrt(10 - 2 sqrt(5)); 1, 0, 0; 0, -(1 + sqrt(5))/sqrt(10 + 2 sqrt(5)), 2/sqrt(10 + 2 sqrt(5))), $)
至此计算完毕。]

#heading(level: 3, outlined: true, bookmarked: true)[9.5.1　主成分的估计与计算]

若 $X ~ N_p (O, Sigma)$，$Sigma > O$，则 $Sigma$ 的极大似然估计（记作 $hat(Sigma) = 1/n S$）中，$n$ 为样本量，$S$ 为样本乘积和矩阵。为构造主成分，如何计算特征值与特征向量？一种方法是解多项式方程 $|Sigma - lambda I| = 0$ 求总体特征值 $lambda_1, dots, lambda_p$，或解 $|hat(Sigma) - k I| = 0$ 求样本特征值 $k_1 >= k_2 >= dots.c >= k_p$。当 $p$ 较小时，直接解行列式方程求 $k$ 并不困难；但当 $p$ 较大时，必须借助数学软件或某种迭代过程。下面用总体值 $lambda_1 > lambda_2 > dots.c > lambda_p$ 与相应归一化特征向量 $A_1, dots, A_p$（沿用我们的记号）说明这种迭代过程。假定特征值互不相同。考虑如下用于确定特征值与特征向量的方程：
#eqn("9.5.3", $ Sigma A_j = lambda_j A_j, quad j = 1, dots, k. $)
取任意初始 $p$ 维向量 $W_0$，它不与对应于最大特征值 $lambda_1$ 的特征向量 $A_1$ 正交。若 $W_0$ 与 $A_1$ 正交，则在迭代过程中 $W_j$ 将不会收敛到 $A_1$。令 $Y_0 = 1/sqrt(W'_0 W_0) W_0$ 为归一化的 $W_0$。考虑方程 $Sigma Y_(j-1) = W_j$，即
#eqn("9.5.4", $ Sigma Y_0 = W_1, quad Sigma Y_1 = W_2, quad dots, quad Y_j = 1/sqrt(W'_j W_j) W_j, quad j = 1, dots.c. $)
当 $W_j$ 近似一致于 $W_(j-1)$ 时停止迭代，即 $W_j$ 收敛到某个 $W$（此时为 $lambda_1 A_1$），或 $Y_j$ 收敛到 $Y_1$。每一步计算二次型 $delta_j = Y'_j Sigma Y_j$，并确保 $delta_j$ 递增。假设对某些 $j$ 值或当 $j -> infinity$ 时 $W_j$ 收敛到某个 $W$。此时方程为 $Sigma Y = W$，其中 $Y = 1/sqrt(W' W) W$ 为归一化的 $W$。于是方程为 $Sigma Y = sqrt(W' W) Y$。换言之，$sqrt(W' W) = lambda_1$，$Y = A_1$，即 $Sigma$ 的最大特征值与相应特征向量 $A_1$。因此
#ceq($ lim_(j -> infinity) sqrt(W'_j W_j) = lambda_1, quad lim_(j -> infinity) 1/sqrt(W'_j W_j) W_j = lim_(j -> infinity) Y_j = A_1. $)
(9.5.4) 的收敛速率取决于比值 $lambda_2/lambda_1$。若 $lambda_2$ 接近 $lambda_1$，收敛将很慢；因此 $lambda_1$ 与 $lambda_2$ 之差越大，收敛越快。故可将 $Sigma$ 提升到适当的幂 $m$，在此 $Sigma^m$ 上开始迭代，使所得 $lambda_1$ 与 $lambda_2$ 之差相应放大；$lambda_j^m$（$j = 1, dots, p$）为 $Sigma^m$ 的特征值。若某特征值等于 1，则须先把 $Sigma$ 乘以常数，使 $Sigma$ 的全部特征值分离良好，这不影响特征向量。此外注意到 $Sigma$ 与 $Sigma^m$（$m = 1, 2, dots$）即使特征值分别为 $lambda_j$ 与 $lambda_j^m$（$j = 1, dots, p$），也共享相同特征向量；换言之，归一化特征向量不变。得到最大特征值 $lambda_1$ 与相应归一化特征向量 $A_1$ 后，考虑
#ceq($ Sigma_2 = Sigma - lambda_1 A_1 A'_1, quad Sigma = lambda_1 A_1 A'_1 + lambda_2 A_2 A'_2 + dots.c + lambda_p A_p A'_p, $)
其中 $A_j$ 为对应于 $lambda_j$ 的列特征向量，故 $A_j A'_j$ 为 $p times p$ 矩阵（$j = 1, 2, dots, p$）。现在对 $Sigma_2$ 进行先前对 $Sigma$ 所作的迭代。这将产生 $lambda_2$ 与相应归一化特征向量 $A_2$。注意 $lambda_2$ 是 $Sigma_2$ 的最大特征值。接着考虑
#ceq($ Sigma_3 = Sigma_2 - lambda_2 A_2 A'_2 $)
并继续此过程，直到得到全部所需特征向量。类似地，对较小的 $p$，可通过解方程 $|hat(Sigma) - k I| = 0$ 得到样本特征值 $k_1 >= k_2 >= dots.c >= k_p$；否则可用上述迭代过程计算样本特征值与特征向量，只需把 $Sigma$ 替换为 $hat(Sigma)$、$lambda_j$ 换为 $k_j$、$A_j$ 换为 $B_j$，$j = 1, dots, p$。

#exmp("9.5.2")[当涉及的变量个数较多时尤其需要主成分分析。为便于说明，取 $p = 2$。考虑如下 $2 times 2$ 协方差矩阵
#ceq($ Sigma = mat(2, -1; -1, 1) = "Cov"(X), quad X = mat(x_1; x_2). $)
在特征值 $lambda_1$ 与 $lambda_2$ 的符号表示（而非实际数值）下构造与此矩阵相关的主成分。]

#sol[先按通常方式计算 $Sigma$ 的特征值。考虑
#ceq($ |Sigma - lambda I| = 0 => (2 - lambda)(1 - lambda) - 1 = 0 => lambda^2 - 3 lambda + 1 = 0 quad "(i)" => lambda_1 = 1/2 [3 + sqrt(5)], quad lambda_2 = 1/2 [3 - sqrt(5)]. $)
计算对应于最大特征值 $lambda_1$ 的特征向量。于是
#ceq($ mat(2, -1; -1, 1) mat(x_1; x_2) = lambda_1 mat(x_1; x_2) => cases((2 - lambda_1) x_1 - x_2 = 0, -x_1 + (1 - lambda_1) x_2 = 0). quad "(ii)" $)
由于方程组奇异，只需解其中一个方程。在 (ii) 中令 $x_2 = 1$，得 $x_1 = (1 - lambda_1)$。为便于说明，用一般参数 $lambda_1, lambda_2$ 而非其数值完成余下步骤。因此一个特征向量为
#ceq($ C = mat(1 - lambda_1; 1), quad norm(C) = sqrt(1 + (1 - lambda_1)^2) => A_1 = 1/norm(C) C = 1/sqrt(1 + (1 - lambda_1)^2) mat(1 - lambda_1; 1). $)
于是主成分如下：
#ceq($ u_1 = 1/norm(C) C' X = 1/sqrt(1 + (1 - lambda_1)^2) {(1 - lambda_1) x_1 + x_2}; quad u_2 = 1/sqrt(1 + (1 - lambda_2)^2) {(1 - lambda_2) x_1 + x_2}. $)
验证 $"Var"(u_1) = lambda_1$，$"Var"(u_2) = lambda_2$。注意到由特征方程 (i)，
#ceq($ norm(C)^2 = 1 + (1 - lambda_1)^2 = lambda_1^2 - 2 lambda_1 + 2 = (lambda_1^2 - 3 lambda_1 + 1) + lambda_1 + 1 = lambda_1 + 1. quad "(iii)" $)
然而由特征（起始）方程 (i)，
#ceq($ "Var"(C' X) &= "Var"((1 - lambda_1) x_1 + x_2) \
    &= (1 - lambda_1)^2 "Var"(x_1) + "Var"(x_2) + 2(1 - lambda_1) "Cov"(x_1, x_2) \
    &= 2(1 - lambda_1)^2 + 1 - 2(1 - lambda_1) \
    &= 2 lambda_1^2 - 2 lambda_1 + 1 \
    &= 2(lambda_1^2 - 3 lambda_1 + 1) + 4 lambda_1 - 1 \
    &= 4 lambda_1 - 1. quad "(iv)" $)
现在由 (iv) 有 $"Var"(C' X) = "Var"((1 - lambda_1) x_1 + x_2) = 4 lambda_1 - 1$，由 (iii) 有 $norm(C)^2 = lambda_1 + 1$。因此必须有 $"Var"(C' X) = norm(C)^2 lambda_1 = [1 + (1 - lambda_1)^2] lambda_1 = (lambda_1 + 1) lambda_1$（由 (iii)）。由于
#ceq($ lambda_1 (lambda_1 + 1) = lambda_1^2 + lambda_1 = (lambda_1^2 - 3 lambda_1 + 1) + 4 lambda_1 - 1 = 4 lambda_1 - 1 $)
与 (iv) 一致，故对 $u_1$ 验证了结果。此外，把 $lambda_1$ 替换为 $lambda_2$，有 $"Var"(u_2) = lambda_2$。]

#heading(level: 3, outlined: true, bookmarked: true)[9.5.2　$L_1$ 范数与 $L_2$ 范数主成分]

对任意 $p times 1$ 向量 $Y$，$Y' = (y_1, dots, y_p)$，其中 $y_1, dots, y_p$ 为实数，其 $L_2$ 范数与 $L_1$ 范数分别定义如下：
#eqn("9.5.5", $ norm(Y)_2 = (y_1^2 + dots.c + y_p^2)^(1/2) = [Y' Y]^(1/2) => norm(Y)_2^2 = Y' Y $)
#eqn("9.5.6", $ norm(Y)_1 = |y_1| + |y_2| + dots.c + |y_p| = sum_(j=1)^p |y_j|. $)
在 9.5 节中，我们基于样本乘积和矩阵建立主成分分析，假设 $p$ 元实总体（不一定为 Gaussian）的均值向量为 $mu$，协方差矩阵为 $Sigma > O$。然后考虑 $X_j$（$j = 1, dots, n$）为独立同分布向量随机变量，即来自该总体的容量为 $n$ 的简单随机样本，使 $EE[X_j] = mu$，$"Cov"(X_j) = Sigma > O$，$j = 1, dots, n$。记样本矩阵为 $X = [X_1, dots, X_n]$，样本平均为 $overline(X) = 1/n [X_1 + dots.c + X_n]$，样本均值矩阵为 $overline(X)_m = [overline(X), dots, overline(X)]$，样本乘积和矩阵为 $S = [X - overline(X)_m][X - overline(X)_m]'$。若总体均值向量为零向量，即 $mu = O$，则可取 $S = X X'$。为方便，考虑此情形。为确定样本主成分，我们于是在 $A' A = 1$ 下最大化
#ceq($ A' X X' A $)
其中 $A$ 为任意常向量，它将成为主成分的系数向量。也可表述为在 $A' A = 1$ 下最大化 $L_2$ 范数的平方，即
#eqn("9.5.7", $ max_(A' A = 1) norm(A' X)_2^2. $)
在进行统计分析时，结果表明 $L_2$ 范数对离群值比 $L_1$ 范数更敏感。若使用 $L_1$ 范数，对应于 (9.5.7) 的问题为
#eqn("9.5.8", $ max_(A' A = 1) norm(A' X)_1. $)
注意到当 $mu = O$ 时，乘积和矩阵可表为
#ceq($ S = X X' = sum_(j=1)^n X_j X'_j, quad X = [X_1, dots, X_n], $)
其中 $X_j$ 为 $X$ 的第 $j$ 列或第 $j$ 个样本向量。于是初始优化问题可重述如下：
#eqn("9.5.9", $ max_(A' A = 1) norm(A' X)_2^2 = max_(A' A = 1) sum_(j=1)^n A' X_j X'_j A = max_(A' A = 1) sum_(j=1)^n norm(A' X_j)_2^2, $)
相应的 $L_1$ 范数优化问题可表述为
#eqn("9.5.10", $ max_(A' A = 1) norm(A' X)_1 = max_(A' A = 1) sum_(j=1)^n norm(A' X_j)_1. $)
对 (9.5.9) 中的系数向量 $A$ 已得到精确解析解；然而在 $A' A = 1$ 约束下优化 (9.5.10) 时却无法得到解析解。好在此时有迭代方法可用。

考虑基本主成分分析的一种推广。设 $W$ 为 $p times m$（$m < p$）满秩 $m$ 矩阵。则 $L_2$ 范数优化的一般问题为
#eqn("9.5.11", $ max_(W' W = I) "tr"(W' S W) = max_(W' W = I) sum_(j=1)^n norm(W' X_j)_2^2 $)
其中 $I$ 为 $m times m$ 单位矩阵；相应的 $L_1$ 范数优化问题为
#eqn("9.5.12", $ max_(W' W = I) sum_(j=1)^n norm(W X_j)_1. $)
在 9.4.1 节中，我们考虑了构造主成分的对偶最小化问题。对应于 (9.5.11) 与 (9.5.12) 的对偶最小化问题可表述如下：
#eqn("9.5.13", $ min_(W' W = I) sum_(j=1)^n norm(X_j - W W' X_j)_2^2 $)
（关于 $L_2$ 范数），以及
#eqn("9.5.14", $ min_(W' W = I) sum_(j=1)^n norm(X_j - W W' X_j)_1 $)
（关于 $L_1$ 范数）。(9.5.13) 中出现的形式表明，利用 $L_2$ 范数构造主成分也与一般模型构建、因子分析及相关主题有关。(9.5.13) 中基本结构所对应的一般数学问题称为低秩矩阵分解。对此类统计或数学问题感兴趣的读者可参阅综述文章 Shi 等 (2017)。$L_1$ 范数优化问题例如在 Kwak (2008) 与 Nie 和 Huang (2016) 中讨论。

#heading(level: 2, outlined: true, bookmarked: true)[9.6　特征值与特征向量的分布方面]

让我们考察样本主成分的方差以及样本主成分中系数向量的分布。设 $A$ 为 $p times p$ 正交矩阵，其列记作 $A_1, dots, A_p$，使 $A'_j A_j = 1$，$A'_i A_j = 0$（$i != j$），或 $A A' = I$，$A' A = I$。设 $u_j = A'_j X$ 为样本主成分，$j = 1, dots, p$。设 $p times 1$ 向量 $X$ 具有以零向量为均值向量的非奇异正态密度，即 $X ~ N_p (O, Sigma)$，$Sigma > O$。不失一般性可假设 Gaussian 分布的均值向量为零向量，因为我们处理的是不含位置参数的方差与协方差。考虑来自此正态总体的容量为 $n$ 的简单随机样本。令 $S$ 表示样本乘积和矩阵，$Sigma$ 的极大似然估计为 $hat(Sigma) = 1/n S$。由于 $S$ 具有自由度为 $n - 1$ 的 Wishart 分布，$hat(Sigma)$ 的密度（记作 $f (hat(Sigma))$）为
#ceq($ f (hat(Sigma)) = n^(m p/2)/(|2 Sigma|^(m/2) Gamma_p (m/2)) |hat(Sigma)|^(m/2 - (p + 1)/2) e^(-n/2 "tr"(Sigma^(-1) hat(Sigma))), $)
其中 $Sigma$ 为总体协方差矩阵，$m = n - 1$，$n$ 为样本量。设 $k_1, dots, k_p$ 为 $hat(Sigma)$ 的特征值；已证明 $k_1 >= k_2 >= dots.c >= k_p > 0$ 实际上就是样本主成分的方差。令 $B_j$（$j = 1, dots, p$）表示样本主成分的系数向量，$B = (B_1, dots, B_p)$，已建立 $B' hat(Sigma) B = "diag"(k_1, dots, k_p) equiv D$。要求 $B_j$ 的第一个非零分量为正（$j = 1, dots, p$），使 $B$ 唯一确定。然后用 $B$ 与 $D$ 表示 $hat(Sigma)$，可得 $B$ 与 $D$ 的联合密度。记 $B$ 与 $D$ 的联合密度及 $D$、$B$ 的边缘密度分别为 $g (D, B)$、$g_1 (D)$ 与 $g_2 (B)$。根据第 8 章或 Mathai (1997) 中的程序与结果，有如下联合密度：
#eqn("9.6.1", $ g (D, B) d D ∧ d B = n^(m p/2)/(|2 Sigma|^(m/2) Gamma_p (m/2)) { product_(j=1)^p k_j }^(m/2 - (p + 1)/2) { product_(i < j) (k_i - k_j) } times e^(-n/2 "tr"((B' Sigma^(-1) B) D)) h (B) d D $)
其中 $h (B)$ 是与 $B$ 相关的微分元素，由第 8 章与 Mathai (1997) 给出。对一般 $Sigma$，$D$ 与 $B$ 的边缘密度没有便捷的显式形式；此时只能用矩阵变量的超几何函数与区域多项式表示。例如参见 Mathai 等 (1995) 关于区域多项式的讨论。不过当 $Sigma = I$ 时，联合密度与边缘密度有闭式：
#eqn("9.6.2", $ g (D, B) d D ∧ d B = n^(m p/2)/(2^(m p/2) Gamma_p (m/2)) { product_(j=1)^p k_j }^(m/2 - (p + 1)/2) { product_(i < j) (k_i - k_j) } e^(-n/2 (k_1 + dots.c + k_p)) h (B) d D, $)
#eqn("9.6.3", $ g_1 (D) = n^(m p/2)/(2^(m p/2) Gamma_p (m/2)) pi^(p^2/2)/(Gamma_p (p/2)) { product_(j=1)^p k_j }^(m/2 - (p + 1)/2) e^(-n/2 (k_1 + dots.c + k_p)) { product_(i < j) (k_i - k_j) }, $)
#eqn("9.6.4", $ g_2 (B) d B = (Gamma_p (p/2))/pi^(p^2/2) h (B), quad B B' = I = B' B, quad k_1 > k_2 > dots.c > k_p > 0. $)
给定 (9.6.2) 中联合密度 $g (D, B)$ 的表示，容易看出 $D$ 与 $B$ 独立分布。对 $Sigma = sigma^2 I$（$sigma^2 > 0$ 为实标量，$I$ 为单位矩阵）也可得类似结果。

#exmp("9.6.1")[证明 (9.6.3) 给出的函数 $g_1 (D)$ 对 $p = 2$，$n = 6$，$m = 5$ 是密度，并导出此特殊情形下 $k_1$ 的密度。]

#sol[有 $(p + 1)/2 = 3/2$，$m/2 - 3/2 = 1$。由于 $g_1 (D)$ 显然非负，只需证明总积分等于 1。当 $p = 2$、$n = 6$ 时，(9.6.3) 的常数部分为
#ceq($ n^(m p/2)/(2^(m p/2) Gamma_p (m/2)) pi^(p^2/2)/(Gamma_p (p/2)) = 2^5/(Gamma_p (5/2)) pi^2/(Gamma_2 (1)) = 2^5/((sqrt(pi) Gamma (5/2) Gamma (2/2))/(pi^2)) pi^2/(sqrt(pi) Gamma (1) sqrt(pi)) = 2^5/(sqrt(pi) (3/2)(1/2) sqrt(pi)) pi^2/(pi) = 4 dot 3^4. quad "(i)" $)
注：此处 $2^5$ 来自 $n^(m p/2)/2^(m p/2) = (6/2)^5 = 3^5$，经整理常数部分为 $4 dot 3^4$。关于积分部分，有
#ceq($ integral_(k_1 = 0)^infinity integral_(k_2 = 0)^(k_1) k_1 k_2 (k_1 - k_2) e^(-3(k_1 + k_2)) d k_1 ∧ d k_2 &= integral_0^infinity k_1^2 e^(-3 k_1) (integral_0^(k_1) k_2 e^(-3 k_2) d k_2) d k_1 \
    &quad - integral_0^infinity k_1 e^(-3 k_1) (integral_0^(k_1) k_2^2 e^(-3 k_2) d k_2) d k_1 $)
#ceq($ = integral_0^infinity [k_1^2 e^(-3 k_1) (-k_1/3 e^(-3 k_1) + 1/3^2 (1 - e^(-3 k_1))) \
  quad - k_1 e^(-3 k_1) (-k_1^2/3 e^(-3 k_1) - 2 k_1/3^2 e^(-3 k_1) + 2/3^3 (1 - e^(-3 k_1)))] d k_1 quad "(ii)" $)
#ceq($ = -1/3 [Gamma (4) 6^(-4)] + 1/9 [Gamma (3) 3^(-3)] - 1/3^2 [Gamma (3) 6^(-3)] + 1/3 [Gamma (4) 6^(-4)] + 2/3^2 [Gamma (3) 6^(-3)] - 2/3^3 [Gamma (2) 3^(-2)] + 2/3^2 [Gamma (2) 6^(-2)] $)
#ceq($ = 1/3^2 [Gamma (3) 6^(-3)] + 2/3^3 [Gamma (2) 6^(-2)] + 1/3^2 [Gamma (3) 3^(-3)] - 2/3^3 [Gamma (2) 3^(-2)] = (4 + 2 + 2 - 2)/3^5 = 1/(4 dot 3^4). quad "(iii)" $)
(i) 与 (iii) 之积等于 1，这证明了 $p = 2$、$n = 6$ 时 $g_1 (D)$ 确为密度函数。对 $k_2$ 积分后，(ii) 中出现的被积函数给出 $k_1$ 的边缘密度。记 $k_1$ 的边缘密度为 $g_(11) (k_1)$，经若干化简，有
#ceq($ g_(11) (k_1) = 4 dot 3^4 { (k_1^2/3^2 + 2 k_1) e^(-6 k_1) + (k_1^2/3^2 - 2 k_1) e^(-3 k_1) }, quad 0 < k_1 < infinity, $)
且在别处为零。类似地，给定 $g_1 (D)$，从 $k_2$ 到 $infinity$ 对 $k_1$ 积分可得 $k_2$ 的边缘密度。至此计算完毕。]
