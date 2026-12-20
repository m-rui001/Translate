#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[11.5　一般情形]

令
#ceq($ delta_j = mat(theta_1 lambda_(1 j); theta_2 lambda_(2 j); dots.v; theta_p lambda_(p j)), quad delta_j' delta_j = Lambda_j' Theta^2 Lambda_j, quad Lambda_j = mat(lambda_(1 j); lambda_(2 j); dots.v; lambda_(p j)), $)
#ceq($ Psi^(-1) = Theta^2 = mat(theta_1^2, 0, dots.c, 0; 0, theta_2^2, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, theta_p^2) quad "and" quad |I + Lambda' Theta^2 Lambda| = product_(j=1)^r (1 + delta_j' delta_j). $)
我们将取 $delta_j$（$j = 1, dots, r$）与 $Theta = "diag"(theta_1, theta_2, dots, theta_p)$ 作为参数。用 $delta_j$ 与 $Theta$ 表示，对数似然函数如下：
#eqn("11.5.1", $ ln L = -(n p)/2 ln(2 pi) + n sum_(j=1)^p ln theta_j - n/2 sum_(j=1)^r ln(1 + delta_j' delta_j) - 1/2 "tr"(Theta^2 S) + 1/2 sum_(j=1)^r (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j). $)
取 $delta_j$（$j = 1, dots, r$）与 $Theta$ 为参数。对特定 $j$，将 $ln L$ 对向量 $delta_j$ 求偏导并令结果等于零向量，得（向量/矩阵导数参见第 1 章）：
#ceq($ - n/2 (2 delta_j)/(1 + delta_j' delta_j) - 1/2 (delta_j' Theta S Theta delta_j) (2 delta_j)/(1 + delta_j' delta_j)^2 + 1/2 (2 Theta S Theta delta_j)/(1 + delta_j' delta_j) = O, quad "(i)" $)
乘以 $1 + delta_j' delta_j > 0$，得
#eqn("11.5.2", $ -n delta_j - ((delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j)) delta_j + (Theta S Theta) delta_j = O. $)
用 $delta_j'$ 左乘 (11.5.2)，再两边乘以 $1 + delta_j' delta_j$ 并化简，得
#ceq($ -n(1 + delta_j' delta_j)(delta_j' delta_j) + (delta_j' Theta S Theta delta_j) = O => (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j) = n delta_j' delta_j. $)
#eqn("11.5.3", $ (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j) = n delta_j' delta_j. $)
现将 (11.5.1) 给出的 $ln L$ 对特定 $j$（例如 $j = 1$）的 $theta_j$ 求偏导。则
#ceq($ n/theta_j - 1/2 (1/(2 theta_j)) s_(j j) + 1/2 sum_(j=1)^r 1/(1 + delta_j' delta_j) (partial)/(partial theta_j) (delta_j' Theta S Theta delta_j), $)
其中
#ceq($ (partial)/(partial theta_j) (delta_j' Theta S Theta delta_j) = delta_j' (partial)/(partial theta_j) Theta S Theta delta_j + delta_j' Theta S (partial)/(partial theta_j) Theta delta_j, $)
#ceq($ (partial)/(partial theta_1) Theta = mat(1, 0, dots.c, 0; 0, 0, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 0) => theta_1 (partial)/(partial theta_1) Theta = mat(theta_1, 0, dots.c, 0; 0, 0, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 0), $)
从而
#ceq($ theta_1 (partial)/(partial theta_1) Theta + dots.c + theta_p (partial)/(partial theta_p) Theta = Theta. quad "(ii)" $)
因此
#ceq($ sum_(j=1)^p theta_j (partial)/(partial theta_j) sum_(j=1)^r (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j) = 2 sum_(j=1)^r (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j), $)
于是
#ceq($ sum_(j=1)^p theta_j (partial)/(partial theta_j) L = 0 => n p - sum_(j=1)^p theta_j^2 s_(j j) + sum_(j=1)^r (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j) = 0. $)
#eqn("11.5.4", $ n p - sum_(j=1)^p theta_j^2 s_(j j) + sum_(j=1)^r (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j) = 0. $)
然而，由 (11.5.3) 有 $n delta_j' delta_j = (delta_j' Theta S Theta delta_j)/(1 + delta_j' delta_j)$，$j = 1, dots, r$，因此 (11.5.4) 可表为
#ceq($ n p - sum_(j=1)^p theta_j^2 s_(j j) + sum_(j=1)^r n delta_j' delta_j = 0. quad "(iii)" $)
令
#eqn("11.5.5", $ c = 1/p sum_(j=1)^r delta_j' delta_j, $)
则方程 (iii) 可写为
#ceq($ sum_(j=1)^p [n(1 + c) - theta_j^2 s_(j j)] = 0, quad c = 0, quad j = r + 1, dots, p, $)
于是 $theta_j$ 的一个解为
#eqn("11.5.6", $ hat(theta)_j^2 = (n(1 + c))/(s_(j j)) quad "or" quad hat(sigma)_j^2 = (s_(j j))/(n(1 + c)), $)
附带条件是对 $j = r + 1, dots, p$ 有 $c = 0$，对 $hat(theta)_j^2$ 与 $hat(sigma)_j^2$ 亦然。于是 $Theta S Theta$ 的估计由下式给出：
#ceq($ hat(Theta) S hat(Theta) = n(1 + c) mat(1/sqrt(s_(11)), 0, dots.c, 0; 0, 1/sqrt(s_(22)), dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 1/sqrt(s_(p p))) S mat(1/sqrt(s_(11)), 0, dots.c, 0; 0, 1/sqrt(s_(22)), dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 1/sqrt(s_(p p))) = n(1 + c) R $)
#eqn("11.5.7", $ hat(Theta) S hat(Theta) = n(1 + c) R, $)
其中 $R$ 是样本相关矩阵。应用恒等式 (11.5.3) 与 (11.5.7)，(11.5.2) 变为
#ceq($ -n delta_j - n(delta_j' delta_j) delta_j + (n(1 + c) R) delta_j = 0 => [R - ((1 + hat(delta)_j' hat(delta)_j)/(1 + c)) I] delta_j = O. $)
#eqn("11.5.8", $ [R - ((1 + hat(delta)_j' hat(delta)_j)/(1 + c)) I] delta_j = O. $)
这表明 $delta_j$ 是 $R$ 的特征向量。若 $nu_j$ 是 $R$ 的特征值，则最大的 $r$ 个特征值具有形式
#eqn("11.5.9", $ nu_j = (1 + hat(delta)_j' hat(delta)_j)/(1 + c), quad j = 1, dots, r, $)
其余为 $nu_(r+1), dots, nu_p$，其中 $c$ 如 (11.5.5) 所指定。因此步骤如下：计算 $R$ 的特征值 $nu_j$（$j = 1, dots, p$）并确定相应特征向量，记作 $delta_j$，$j = 1, dots, p$。其中前 $r$ 个（对应最大的 $r$ 个 $nu_j$）给出 $hat(delta)_j = hat(Theta) hat(Lambda)_j => hat(Lambda)_j = hat(Theta)^(-1) hat(delta)_j$，$j = 1, dots, r$。令
#eqn("11.5.10", $ hat(delta)_j = mat(hat(delta)_(1 j); hat(delta)_(2 j); dots.v; hat(delta)_(p j)), quad hat(Lambda)_j = mat(hat(lambda)_(1 j); hat(lambda)_(2 j); dots.v; hat(lambda)_(p j)) quad "and" quad hat(Theta) = mat(sqrt((n(1 + c))/(s_(11))), 0, dots.c, 0; 0, sqrt((n(1 + c))/(s_(22))), dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, sqrt((n(1 + c))/(s_(p p)))). $)
于是
#eqn("11.5.11", $ hat(lambda)_(i j) = sqrt((s_(j j))/(n(1 + c))) hat(delta)_(i j), quad i = 1, dots, p, quad j = 1, dots, r, $)
且 $hat(Theta)$ 由 (11.5.10) 得到。至此所有模型参数都已估计。

#heading(level: 3, outlined: true, bookmarked: true)[11.5.1　似然函数中的指数]

给定由 (11.5.6)、(11.5.8)、(11.5.10) 与 (11.5.11) 得到的参数极大似然估计，似然函数的最大值是多少？考察其指数：
#ceq($ -1/2 "tr"(hat(Theta)^2 S) + 1/2 sum_(j=1)^r (hat(delta)_j' hat(Theta) S hat(Theta) hat(delta)_j)/(1 + hat(delta)_j' hat(delta)_j) = -1/2 n(1 + c) "tr"(R) + 1/2 n sum_(j=1)^r hat(delta)_j' hat(delta)_j = -n/2 (1 + c) p + 1/2 n p c = -(n p)/2, $)
即与一般 $Sigma$ 下所得的指数值相同。这些估计是在假设 $Sigma = Psi + Lambda Lambda'$、$Lambda' Psi^(-1) Lambda$ 为对角矩阵且对角元为 $delta_j' delta_j$（$j = 1, dots, r$）、$Psi = Theta^(-2)$ 下导出的。

#exmp("11.5.1")[利用例 11.4.1 中提供的数据集，估计因子载荷以及 $"Cov"(cal(E)) = Psi = "diag"(psi_(11), dots, psi_(p p))$ 的对角元。本例中 $p = 3$，$n = 6$，$r = 2$。]

#sol[
采用相同记号，并利用前一解答中已得到的部分计算结果。首先需计算样本相关矩阵 $R$ 的特征值。样本乘积和矩阵 $S$ 给出为
#ceq($ S = mat(6, 0, -2; 0, 6, -2; -2, -2, 6) => R = mat(1, 0, -2/6; 0, 1, -2/6; -2/6, -2/6, 1) = S/6. $)
因此，$R$ 的特征值是 $S$ 的特征值的 $1/6$ 倍，即 $nu_1 = 1/6 (6 + sqrt(8)) = 1 + sqrt(2)/3$，$nu_2 = 1/6 (6) = 1$，$nu_3 = 1 - sqrt(2)/3$。由于确定特征向量时 $1/6$ 会被消去，$S$ 的特征向量与 $R$ 的相同。它们如下（仍记作 $delta_j$，$j = 1, 2, 3$）：
#ceq($ delta_1 = mat(-1/sqrt(2); -1/sqrt(2); 1), quad delta_2 = mat(1; -1; 0), quad delta_3 = mat(1/sqrt(2); 1/sqrt(2); 1). $)
因此 $delta_1' delta_1 = 2$，$delta_2' delta_2 = 2$，$delta_3' delta_3 = 2$，由 (11.5.5) 定义的 $c$ 为 $c = 1/3 (2 + 2) = 4/3 => n(1 + c) = 6(1 + 4/3) = 14$。于是由 (11.5.10)，$psi_(j j)$ 的估计（$j = 1, 2, 3$）为 $hat(psi)_(j j) = hat(theta)_j^(-2) = s_(j j)/(n(1 + c))$，即 $hat(psi)_(11) = 6/14 = 3/7 = hat(psi)_(22) = hat(psi)_(33)$。因此对角矩阵 $hat(Psi) = "diag"(3/7, 3/7, 3/7)$。从而矩阵 $Theta^(-1) = Psi^(1/2)$ 的估计为 $hat(Theta)^(-1) = "diag"(sqrt(3/7), sqrt(3/7), sqrt(3/7))$。由 (11.5.11)，$hat(Lambda)_j = hat(Theta)^(-1) delta_j = "diag"(sqrt(3/7), sqrt(3/7), sqrt(3/7)) delta_j$，即 $delta_j$ 被左乘 $sqrt(3/7)$。因此因子载荷的估计为：
#ceq($ hat(lambda)_(11) = -(sqrt(3/7))(1/sqrt(2)) = hat(lambda)_(21), quad hat(lambda)_(31) = sqrt(3/7), quad hat(lambda)_(12) = sqrt(3/7), quad hat(lambda)_(22) = -sqrt(3/7), quad hat(lambda)_(32) = 0. $)
]
