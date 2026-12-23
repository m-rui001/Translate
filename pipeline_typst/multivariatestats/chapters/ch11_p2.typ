#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 3, outlined: true, bookmarked: true)[11.4.1　识别条件下的极大似然估计]

以下几节的推导与 Mathai (2021) 中的推导平行。模型识别的条件之一是 $Phi = I$ 且 $Lambda' Psi^(-1) Lambda$ 为对角元为正的对角矩阵。我们在该识别条件下考察极大似然估计量（MLE）/极大似然估计（MLE）。此时由 (11.4.7) 可得
#eqn("11.4.8", $ ln L = -(n p)/2 ln(2 pi) - n/2 ln |Lambda Lambda' + Psi| - 1/2 "tr"[(Lambda Lambda' + Psi)^(-1) S]. $)
用两种不同方式展开下列行列式并利用第 1.3 节中所述分块行列式的性质，可得如下恒等式：
#eqn("11.4.9", $ |mat(Psi, -Lambda; Lambda', I_r)| = |Psi| |I + Lambda' Psi^(-1) Lambda| = |Psi + Lambda Lambda'|. $)
因此，令
#ceq($ Delta = Lambda' Psi^(-1) Lambda = "diag"(delta_1' delta_1, delta_2' delta_2, dots, delta_r' delta_r), $)
其中 $delta_j = Psi^(-1/2) Lambda_j$，$Lambda_j$ 为 $Lambda$ 的第 $j$ 列，$psi_(j j)$（$j = 1, dots, p$）为对角矩阵 $Psi$ 的第 $j$ 个对角元，识别条件为 $Phi = I$ 且 $Lambda' Psi^(-1) Lambda = Delta = "diag"(delta_1' delta_1, dots, delta_r' delta_r)$，于是
#eqn("11.4.10", $ ln |Lambda Lambda' + Psi| = ln |Psi| + ln |I + Lambda' Psi^(-1) Lambda| = sum_(j=1)^p ln psi_(j j) + sum_(j=1)^r ln(1 + delta_j' delta_j). $)
因此，若能将对角矩阵 $Psi$ 的元素 $psi_(j j)$（$j = 1, dots, p$）及 $delta_j' delta_j$（$j = 1, dots, r$）表示 $"tr"(Sigma^(-1) S) = "tr"[(Lambda Lambda' + Psi)^(-1) S]$，则似然方程可由 (11.4.8) 与 (11.4.10) 直接求解，并可确定估计量。下述结果对此将有所帮助。

#thm("11.4.1")[只要 $Lambda Lambda' + Psi$ 非奇异（在目前情形即实正定），其逆为
#ceq($ (Lambda Lambda' + Psi)^(-1) = Psi^(-1) - Psi^(-1) Lambda (Delta + I)^(-1) Lambda' Psi^(-1) $)
其中 $Delta$ 在 (11.4.10) 中定义。]

#proof[容易验证，用 $Lambda Lambda' + Psi$ 左乘和右乘 $Psi^(-1) - Psi^(-1) Lambda (Delta + I)^(-1) Lambda' Psi^(-1)$ 都得到单位矩阵 $I_p$。]

#heading(level: 3, outlined: true, bookmarked: true)[11.4.2　$|Sigma|$ 与 $"tr"(Sigma^(-1) S)$ 的简化]

根据 (11.4.9) 与 (11.4.10)，有
#ceq($ |Sigma| = |Lambda Lambda' + Psi| = |Psi| |Lambda' Psi^(-1) Lambda + I| = |Psi| |I + Delta| = product_(j=1)^p psi_(j j) product_(j=1)^r (1 + delta_j' delta_j). $)
现注意：在 $Lambda (Delta + I)^(-1) = Lambda "diag"(1/(1 + delta_1' delta_1), dots, 1/(1 + delta_r' delta_r))$ 中，$Lambda$ 的第 $j$ 列被乘以 $1/(1 + delta_j' delta_j)$，$j = 1, dots, r$，且
#ceq($ Lambda (Delta + I)^(-1) Lambda' = sum_(j=1)^r (Lambda_j Lambda_j')/(1 + delta_j' delta_j), $)
其中 $Lambda_j$ 是 $Lambda$ 的第 $j$ 列，$delta_j$ 在 (11.4.10) 中指定。因此
#eqn("11.4.12", $ ln |Sigma| = sum_(j=1)^p ln psi_(j j) + sum_(j=1)^r ln(1 + delta_j' delta_j), $)
且应用定理 11.4.1，
#eqn("11.4.13", $ "tr"(Sigma^(-1) S) &= "tr"[(Lambda Lambda' + Psi)^(-1) S] \
    &= "tr"[(Psi^(-1) S)] - "tr"[Psi^(-1) Lambda (Delta + I)^(-1) Lambda' Psi^(-1) S] \
    &= "tr"(Psi^(-1) S) - sum_(j=1)^r 1/(1 + delta_j' delta_j) "tr"(Lambda_j Lambda_j' (Psi^(-1) S Psi^(-1))) \
    &= "tr"(Psi^(-1) S) - sum_(j=1)^r 1/(1 + delta_j' delta_j) "tr"(Lambda_j' (Psi^(-1) S Psi^(-1)) Lambda_j) \
    &= "tr"(Psi^(-1) S) - sum_(j=1)^r (Lambda_j' (Psi^(-1) S Psi^(-1)) Lambda_j)/(1 + delta_j' delta_j), $)
其中 $Lambda_j$ 为 $Lambda$ 的第 $j$ 列；此式由利用性质 $"tr"(A B) = "tr"(B A)$ 并注意 $Lambda_j' (Psi^(-1) S Psi^(-1)) Lambda_j$ 是二次型而得。

#heading(level: 3, outlined: true, bookmarked: true)[11.4.3　特殊情形 $Psi = sigma^2 I_p$]

令 $Psi = sigma^2 I$，其中 $sigma^2$ 为实标量，则 $Psi^(-1) = sigma^(-2) I_p = theta I_p$，其中 $theta = sigma^(-2)$，对数似然函数可简化为
#ceq($ ln L = -(n p)/2 ln(2 pi) + (n p)/2 ln theta - n/2 sum_(j=1)^r ln(1 + delta_j' delta_j) - theta/2 "tr"(S) + theta^2/2 sum_(j=1)^r (Lambda_j' S Lambda_j)/(1 + delta_j' delta_j), $)
其中 $1 + delta_j' delta_j = 1 + theta Lambda_j' Lambda_j$，$Lambda_j$ 为 $Lambda$ 的第 $j$ 列。考虑方程
#eqn("11.4.14", $ (partial)/(partial theta) ln L &= 0 \
    &=> (n p)/theta - n sum_(j=1)^r (Lambda_j' Lambda_j)/(1 + theta Lambda_j' Lambda_j) - "tr"(S) + 2 theta sum_(j=1)^r (Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) - theta^2 sum_(j=1)^r (Lambda_j' Lambda_j)(Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j)^2 \
    &= 0. $)
对特定 $j$，有
#eqn("11.4.15", $ (partial)/(partial Lambda_j) ln L = O => - n/2 (2 theta Lambda_j)/(1 + theta Lambda_j' Lambda_j) + (theta^2)/2 (2 S Lambda_j)/(1 + theta Lambda_j' Lambda_j) - (theta^2)/2 (Lambda_j' S Lambda_j)/([1 + theta Lambda_j' Lambda_j]^2) (2 theta) Lambda_j = O. $)
用 $Lambda_j'$ 左乘 (11.4.15) 得
#eqn("11.4.16", $ - (n theta Lambda_j' Lambda_j)/(1 + theta Lambda_j' Lambda_j) + (theta^2 Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) - (theta^3 (Lambda_j' S Lambda_j)(Lambda_j' Lambda_j))/(1 + theta Lambda_j' Lambda_j)^2 = 0. $)
现将 (11.4.14) 乘以 $theta$ 后与 (11.4.16) 比较，有
#eqn("11.4.17", $ n p - theta "tr"(S) + theta^2 sum_(j=1)^r (Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) = 0. $)
将 (11.4.15) 左端乘以 $[1 + theta Lambda_j' Lambda_j]^2 / theta$，得
#eqn("11.4.18", $ -n(1 + theta Lambda_j' Lambda_j) Lambda_j + theta(1 + theta Lambda_j' Lambda_j) S Lambda_j - theta^2 (Lambda_j' S Lambda_j) Lambda_j = O. $)
于是用 $Lambda_j'$ 左乘 (11.4.18)，得
#ceq($ -n(1 + theta Lambda_j' Lambda_j) Lambda_j' Lambda_j + theta(1 + theta Lambda_j' Lambda_j) Lambda_j' S Lambda_j - theta^2 (Lambda_j' S Lambda_j)(Lambda_j' Lambda_j) &= 0 \
    &=> theta (Lambda_j' S Lambda_j) \
    &= n(1 + theta Lambda_j' Lambda_j)(Lambda_j' Lambda_j), $)
这给出 $theta$ 的如下表示：
#ceq($ theta = (n Lambda_j' Lambda_j)/(Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2) quad "for" Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2 > 0 quad "(i)" $)
因为 $theta$ 必须为正。再将 (11.4.19) 中 $theta Lambda_j' S Lambda_j = n(1 + theta Lambda_j' Lambda_j)(Lambda_j' Lambda_j)$ 代入 (11.4.18)，得
#ceq($ -n Lambda_j + theta [S - n (Lambda_j' Lambda_j) I] Lambda_j = O, quad "(ii)" $)
把 $theta$ 替换为 (i) 的右端，即得
#ceq($ -(Lambda_j' S Lambda_j) Lambda_j + (Lambda_j' Lambda_j) S Lambda_j = O $)
或等价地
#eqn("11.4.20", $ [S - (Lambda_j' S Lambda_j)/(Lambda_j' Lambda_j) I] Lambda_j = O => $)
#eqn("11.4.21", $ [S - lambda_j I] Lambda_j = O, $)
其中 $lambda_j = (Lambda_j' S Lambda_j)/(Lambda_j' Lambda_j)$。注意 (11.4.20) 中的 $Lambda_j$ 是 $S$ 的特征向量，$j = 1, dots, p$。把 (11.4.19) 中 $Lambda_j' S Lambda_j$ 的值代入 (11.4.17)，得到 $theta$ 的如下估计：
#eqn("11.4.22", $ hat(theta) = (n p)/("tr"(S) - n sum_(j=1)^p hat(Lambda)_j' hat(Lambda)_j), $)
只要分母为正，因为按定义 $theta$ 为正。又根据 (11.4.18) 与 (11.4.19)，对每个 $j$ 还可得到如下结果：
#eqn("11.4.23", $ hat(theta) = (n hat(Lambda)_j' hat(Lambda)_j)/(hat(Lambda)_j' S hat(Lambda)_j - n (hat(Lambda)_j' hat(Lambda)_j)^2), quad j = 1, dots, p, $)
同样要求分母为正。此时 $hat(Lambda)_j$ 是 $S$ 的特征向量，$j = 1, dots, p$。我们可适当规范化 $hat(Lambda)_j$，使 (11.4.22) 与 (11.4.23) 中的分母保持为正。

因此，对每个 $j = 1, dots, p$，$hat(Lambda)_j$ 是 $S$ 的对应于特征值 $lambda_j$ 的特征向量。其中前 $r$ 个（对应最大的 $r$ 个特征值）也将作为因子载荷 $Lambda_j$（$j = 1, dots, r$）的估计。注意可将 $hat(Lambda)_j$ 乘以任意常数 $c_1$ 而不影响方程 (11.4.20) 或 (11.4.21)。这个常数 $c_1$ 可能是保持 (11.4.22) 与 (11.4.23) 中分母为正所需要的。于是有如下结果：

#thm("11.4.2")[由方程 (11.4.20) 得到的 $S$ 的全部特征值之和（包括 $r$ 个因子载荷估计 $hat(Lambda)_1, dots, hat(Lambda)_p$ 的贡献）为
#ceq($ sum_(j=1)^p (hat(Lambda)_j' S hat(Lambda)_j)/(hat(Lambda)_j' hat(Lambda)_j) = "tr"(S). $)]

可证明 (11.4.22) 与 (11.4.23) 给出的 $hat(theta)$ 表示是同一个。产生 (11.4.23) 的方程为
#ceq($ theta [Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2] = n Lambda_j' Lambda_j quad "对每个" j. quad "(iii)" $)
将 (iii) 两边除以 $Lambda_j' Lambda_j$。注意 $Lambda_j' S Lambda_j / (Lambda_j' Lambda_j) = lambda_j$ 是 $S$ 的特征值（$j = 1, dots, p$），这里把 $Lambda_j$ 视为 $S$ 的特征向量。现在对 (iii) 除以 $Lambda_j' Lambda_j$ 后的两边关于 $j = 1, dots, p$ 求和，有
#ceq($ theta [sum_(j=1)^p lambda_j - n sum_(j=1)^p (Lambda_j' Lambda_j)] = n p => theta ["tr"(S) - n sum_(j=1)^p Lambda_j' Lambda_j] = n p, quad "(iv)" $)
这正是方程 (11.4.22)。这就证明了论断。

因此，步骤如下：计算样本乘积和矩阵 $S$ 的特征值及相应特征向量。因子载荷的估计（记作 $hat(Lambda)_j$）由 $S$ 的特征向量 $hat(Lambda)_j$ 经适当规范化以保持 (11.4.22) 与 (11.4.23) 中分母为正而得到。取 $S$ 的前 $r$ 个最大特征值，再计算相应特征向量，即得所有因子载荷的估计。该方法显然与主成分分析中所用方法有关，主成分方差的估计为 $hat(Lambda)_j' S hat(Lambda)_j / (hat(Lambda)_j' hat(Lambda)_j)$，$j = 1, dots, r$。

#heading(level: 4, outlined: true, bookmarked: true)[验证]

(11.4.22) 与 (11.4.23) 中给出的 $theta$ 表示是否满足似然方程 (11.4.14)？由于 $theta$ 对每个 $j = 1, dots, p$ 通过 $Lambda_j$ 估计，我们可将 (11.4.14) 中的 $theta$ 替换为 $theta_j$ 并插入求和号。于是方程 (11.4.14) 成为
#eqn("11.4.25", $ n sum_j 1/theta_j - n sum_j (Lambda_j' Lambda_j)/(1 + theta_j Lambda_j' Lambda_j) - "tr"(S) + 2 sum_j theta_j (Lambda_j' S Lambda_j)/(1 + theta_j Lambda_j' Lambda_j) - sum_j theta_j^2 (Lambda_j' Lambda_j)(Lambda_j' S Lambda_j)/(1 + theta_j Lambda_j' Lambda_j)^2 = 0. $)
现将 (11.4.23) 指定的 $theta_j$ 值代入 (11.4.14)，(11.4.14) 的左端化为
#ceq($ &n sum_j ([Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2])/(n Lambda_j' Lambda_j) - n sum_j (Lambda_j' Lambda_j)/(Lambda_j' S Lambda_j) [Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2] - "tr"(S) \
    &quad + 2 sum_j [n Lambda_j' Lambda_j - (Lambda_j' Lambda_j)/(Lambda_j' S Lambda_j) (n Lambda_j' Lambda_j)^2] \
    &= sum_j (Lambda_j' S Lambda_j)/(Lambda_j' Lambda_j) - "tr"(S) \
    &= 0, $)
最后一个等式由定理 11.4.2 得出。因此对 (11.4.23) 给出的 $theta$ 值及 (11.4.20) 指定的 $Lambda_j$ 值，(11.4.14) 成立。

由于 $hat(theta)$ 的基本估计方程由 (11.4.23) 给出为
#ceq($ theta [Lambda_j' S Lambda_j - n (Lambda_j' Lambda_j)^2] = n Lambda_j' Lambda_j, quad "(v)" $)
可获得 $theta$ 的组合估计。将 (v) 两边除以 $Lambda_j' Lambda_j$ 并对 $j = 1, dots, p$ 求和，可见所得的 $theta$ 估计与 (11.4.22) 中给出的一致。

#heading(level: 3, outlined: true, bookmarked: true)[11.4.4　指数的最大值]

对每个 $j$，我们在 $Lambda_j$ 的估计值 $hat(Lambda)_j$ 处有 (11.4.23) 给出的 $theta$ 的估计 $hat(theta)$，其中 $hat(Lambda)_j$ 是由 (11.4.20) 得到的 $S$ 的特征向量。似然函数的指数为 $-1/2 "tr"(Sigma^(-1) S)$，在当前背景下 $Sigma = Lambda Phi Lambda' + Psi$，识别条件为 $Phi = I_p$ 且 $Lambda' Psi^(-1) Lambda$ 为对角元为正的对角矩阵。在这些条件下，并对特殊情形 $Psi = sigma^2 I_p$（$sigma^(-2) = theta$），我们已证明对数似然函数中的指数化为 $-1/2 theta "tr"(S) + 1/2 theta^2 sum_(j=1)^r (Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j)$。现考虑 $theta "tr"(S) - sum_(j=1)^r theta^2 (Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) equiv delta$，则
#ceq($ delta &= theta "tr"(S) - sum_(j=1)^r theta (theta Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) \
    &= theta "tr"(S) - sum_(j=1)^p theta (Lambda_j' S Lambda_j)/(1 + theta Lambda_j' Lambda_j) \
    &= theta "tr"(S) - sum_(j=1)^p n Lambda_j' Lambda_j quad "由" (11.4.19) \
    &= n p quad "由" (11.4.22). $)
由此得结果。

#exmp("11.4.1")[对 $x_1$：言语—语言技能，$x_2$：空间想象能力，$x_3$：数学能力进行测验，已获得 $x_1, x_2, x_3$ 的测验分数。已知这些能力受两个智力官能支配，将其识别为 $f_1$ 与 $f_2$，且 $f_1, f_2$ 的线性函数对 $x_1, x_2, x_3$ 有贡献。这些线性函数中的系数（称为因子载荷）未知。令 $Lambda = (lambda_(i j))$ 为因子载荷矩阵，则有模型
#ceq($ x_1 = lambda_(11) f_1 + lambda_(12) f_2 + mu_1 + e_1, quad x_2 = lambda_(21) f_1 + lambda_(22) f_2 + mu_2 + e_2, quad x_3 = lambda_(31) f_1 + lambda_(32) f_2 + mu_3 + e_3. $)
令 $X = mat(x_1; x_2; x_3)$，$M = mat(mu_1; mu_2; mu_3)$，$cal(E) = mat(e_1; e_2; e_3)$，$F = mat(f_1; f_2)$，其中 $M$ 是某一般效应，$cal(E)$ 是误差向量或未知因子贡献的总和，$F$ 表示贡献因子向量，$Lambda$ 表示贡献水平。令 $"Cov"(X) = Sigma$，$"Cov"(F) = Phi$，$"Cov"(cal(E)) = Psi$。在假设 $Phi = I$、$Psi = sigma^2 I$（$sigma^2$ 为实标量，$I$ 为单位矩阵）且 $Lambda' Psi^(-1) Lambda$ 为对角矩阵下，估计因子载荷 $lambda_(i j)$ 与 $Psi$ 中的 $sigma^2$。对 6 个人的随机样本施行一组测验，数据如下，其中记号 $X$ 为样本值矩阵，$overline(X)$ 为样本平均，$overline(bold(X))$ 为样本平均矩阵，$S$ 为样本乘积和矩阵。令
#ceq($ X = [X_1, X_2, dots, X_6] = mat(4, 2, 4, 2, 4, 2; 4, 2, 1, 2, 1, 2; 2, 5, 3, 3, 3, 2), $)
估计因子载荷 $lambda_(i j)$ 与方差 $sigma^2$。]

#sol[
先计算求解所需的各量。注意因子载荷矩阵 $Lambda$ 为 $3 times 2$，且已有 6 个观测向量的随机样本，故按我们的记号 $n = 6$，$p = 3$，$r = 2$。在此情形下
#ceq($ overline(X) = mat(3; 2; 3), quad overline(bold(X)) = [overline(X), overline(X), dots, overline(X)], $)
#ceq($ X - overline(bold(X)) = mat(1, -1, 1, -1, 1, -1; 2, 0, -1, 0, -1, 0; -1, 2, 0, 0, 0, -1), $)
#ceq($ [X - overline(bold(X))][X - overline(bold(X))]' = S = mat(6, 0, -2; 0, 6, -2; -2, -2, 6). $)
$Sigma$ 的估计量/估计为 $hat(Sigma) = S/n$，而 $Sigma$ 的无偏估计量/估计为 $S/(n - 1)$。$S$ 的特征值的 $1/n$ 倍（或 $1/(n-1)$ 倍）就是相应矩阵的特征值。又特征向量的常数倍仍是对应同一特征值的特征向量。因此我们直接处理 $S$，而非 $hat(Sigma)$ 或 $Sigma$ 的无偏估计。由于
#ceq($ |mat(6 - lambda, 0, -2; 0, 6 - lambda, -2; -2, -2, 6 - lambda)| = 0 => (6 - lambda)(lambda^2 - 12 lambda + 28) = 0, $)
特征值为 $lambda_1 = 6 + sqrt(8)$，$lambda_2 = 6$，$lambda_3 = 6 - sqrt(8)$，最大的两个是 $lambda_1 = 6 + sqrt(8)$ 与 $lambda_2 = 6$。现计算与这三个特征值对应的特征向量 $U_1, U_2, U_3$。对应于 $lambda_1 = 6 + sqrt(8)$ 的特征向量 $U_1$ 是方程
#ceq($ mat(-sqrt(8), 0, -2; 0, -sqrt(8), -2; -2, -2, -sqrt(8)) mat(x_1; x_2; x_3) = mat(0; 0; 0) => U_1 = mat(-1/sqrt(2); -1/sqrt(2); 1). $)
的解。对 $lambda_2 = 6$，要求解的方程为
#ceq($ mat(0, 0, -2; 0, 0, -2; -2, -2, 0) mat(x_1; x_2; x_3) = mat(0; 0; 0) => U_2 = mat(1; -1; 0). $)
至于特征值 $lambda_3 = 6 - sqrt(8)$，由 $U_1$ 的推导可见 $U_3 = [1/sqrt(2), 1/sqrt(2), 1]'$。现考察 (11.4.22) 中 $hat(theta)$ 的分母。注意 $U_1' U_1 = 2$，$U_2' U_2 = 2$，$U_3' U_3 = 2$，且 $n sum_(j=1)^p U_j' U_j = 6(2 + 2 + 2) = 36$。然而 $"tr"(S) = (6 + sqrt(8)) + 6 + (6 - sqrt(8)) = 18$。因此将每个向量乘以 $1 / sqrt(3)$，使 $n sum_(j=1)^p U_j' U_j = 6(2/3 + 2/3 + 2/3) = 12$，且 $"tr"(S) - n sum_(j=1)^p U_j' U_j = 18 - 12 > 0$。于是 $theta$ 的估计为
#ceq($ hat(theta) = (n p)/("tr"(S) - n sum_(j=1)^p U_j' U_j) = ((6)(3))/(18 - 12) = 3 => hat(sigma)^2 = 1/3. $)
根据 (11.4.20)，因子载荷由 $U_1, U_2$ 乘以 $1 / sqrt(3)$ 来估计。因此因子载荷的估计（带上标帽）如下：
#ceq($ hat(lambda)_(11) = (1/sqrt(3))(-1/sqrt(2)) = -1/sqrt(6), quad hat(lambda)_(21) = (1/sqrt(3))(-1/sqrt(2)) = -1/sqrt(6), quad hat(lambda)_(31) = (1/sqrt(3))(1) = 1/sqrt(3), $)
#ceq($ hat(lambda)_(12) = (1/sqrt(3))(1) = 1/sqrt(3), quad hat(lambda)_(22) = (1/sqrt(3))(-1) = -1/sqrt(3), quad hat(lambda)_(32) = 0. $)
]
