#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[3.5　来自 $p$ 元实 Gaussian 总体的样本]

设 $p times 1$ 实向量 $X_1, dots, X_n$ 是 iid $N_p (mu, Sigma)$，$Sigma > O$。则 $X_1, dots, X_n$ 称为来自该 $N_p (mu, Sigma)$ 的容量为 $n$ 的简单随机样本。其联合密度为
#eqn("3.5.1", $ L = product_(j=1)^n f(X_j) = product_(j=1)^n (e^(-1/2 (X_j - mu)' Sigma^(-1)(X_j - mu))/((2 pi)^(p/2) |Sigma|^(1/2))) = [(2 pi)^(n p/2) |Sigma|^(n/2)]^(-1) e^(-1/2 sum_(j=1)^n (X_j - mu)' Sigma^(-1)(X_j - mu)). $)
$L$ 在观测样本 $X_1, dots, X_n$ 处称为似然函数。把 $p times n$ 样本矩阵记作粗体 $X$（为减少符号，本节用 $X$ 表示 $p times n$ 矩阵；前几节用 $X$ 表示 $p times 1$ 向量）：
#ceq($ X = [X_1, dots, X_n] = mat(x_11, x_12, dots.c, x_(1 n); x_21, x_22, dots.c, x_(2 n); dots.v, dots.v, dots.down, dots.v; x_(p 1), x_(p 2), dots.c, x_(p n)), quad X_k = mat(x_(1 k); x_(2 k); dots.v; x_(p k)), quad k = 1, dots, n. quad "(i)" $)
设样本平均为 $overline(X) = 1/n (X_1 + dots.c + X_n)$，则
#ceq($ overline(X) = mat(overline(x)_1; dots.v; overline(x)_p), quad overline(x)_i = 1/n sum_(k=1)^n x_(i k) = "任意" X_j "第" i "分量的平均". quad "(ii)" $)
定义粗体 $overline(X) = [overline(X), dots, overline(X)]$，则
#ceq($ X - overline(X) = mat(x_11 - overline(x)_1, dots.c, x_(1 n) - overline(x)_1; dots.v, dots.down, dots.v; x_(p 1) - overline(x)_p, dots.c, x_(p n) - overline(x)_p), quad S = (X - overline(X))(X - overline(X))' = (s_(i j)), $)
其中
#ceq($ s_(i j) = sum_(k=1)^n (x_(i k) - overline(x)_i)(x_(j k) - overline(x)_j). $)
$S$ 称为样本乘积和矩阵或修正样本乘积和矩阵（修正在于从观测中减去平均值）。$1/n s_(i i)$ 称为任一分量 $x_i$ 的样本方差，$1/n s_(i j)$（$i != j$）称为分量 $x_i$ 与 $x_j$ 的样本协方差，$1/n S$ 称为样本协方差矩阵。利用以下性质可化简 $L$ 的指数：(1) 当 $u$ 为 $1 times 1$ 矩阵或标量时，$tr(u) = tr(u') = u = u'$；(2) 对矩阵 $A, B$，只要 $A B, B A$ 有定义就有 $tr(A B) = tr(B A)$。注意下式为实标量，故等于其迹：
#ceq($ sum_(j=1)^n (X_j - mu)' Sigma^(-1)(X_j - mu) &= tr[sum_(j=1)^n (X_j - mu)' Sigma^(-1)(X_j - mu)] \
    &= tr[Sigma^(-1) sum_(j=1)^n (X_j - mu)(X_j - mu)'] \
    &= tr[Sigma^(-1) sum_(j=1)^n (X_j - overline(X) + overline(X) - mu)(X_j - overline(X) + overline(X) - mu)'] \
    &= tr[Sigma^(-1)(X - overline(X))(X - overline(X))'] + n tr[Sigma^(-1)(overline(X) - mu)(overline(X) - mu)'] \
    &= tr(Sigma^(-1) S) + n (overline(X) - mu)' Sigma^(-1)(overline(X) - mu). $)
因此
#eqn("3.5.2", $ L = 1/((2 pi)^(n p/2) |Sigma|^(n/2)) e^(-1/2 tr(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1)(overline(X) - mu)). $)
若想由观测估计参数 $mu$ 与 $Sigma$，一种方法是在给定观测下对 $mu, Sigma$ 极大化 $L$。按微积分，对 $mu, Sigma$ 求偏导并令所得表达式分别等于零向量与零矩阵，解方程即得最大似然估计（MLE）。后面将探讨此方面。

#exmp("3.5.1")[设 $3 times 1$ 向量 $X_1 ~ N_3 (mu, Sigma)$，$Sigma > O$，$X_j$（$j = 1, 2, 3, 4$）iid 如 $X_1$。根据以下 $X_j$ 的观测集，计算 $3 times 4$ 样本矩阵 $X$、样本平均 $overline(X)$、样本均值矩阵 $overline(X)$、样本乘积和矩阵 $S$，以及 $mu, Sigma$ 的 MLE：
#ceq($ X_1 = mat(2; 0; -1), quad X_2 = mat(1; -1; 2), quad X_3 = mat(1; 0; 4), quad X_4 = mat(0; 1; 3). $)]

#sol[
  $3 times 4$ 样本矩阵与样本平均为
  #ceq($ X = mat(2, 1, 1, 0; 0, -1, 0, 1; -1, 2, 4, 3), quad overline(X) = 1/4 mat(2+1+1+0; 0-1+0+1; -1+2+4+3) = mat(1; 0; 2). $)
  于是
  #ceq($ overline(X) = mat(1, 1, 1, 1; 0, 0, 0, 0; 2, 2, 2, 2), quad X - overline(X) = mat(1, 0, 0, -1; 0, -1, 0, 1; -3, 0, 2, 1), quad S = (X - overline(X))(X - overline(X))' = mat(2, -1, -4; -1, 2, 1; -4, 1, 14). $)
  则 $mu$ 与 $Sigma$ 的 MLE（带帽）为
  #ceq($ hat(mu) = overline(X) = mat(1; 0; 2), quad hat(Sigma) = 1/n S = 1/4 mat(2, -1, -4; -1, 2, 1; -4, 1, 14). $)
  计算完毕。
]

#heading(level: 2, outlined: true, bookmarked: true)[3.5a　来自 $p$ 元复 Gaussian 总体的简单随机样本]

总体密度为
#ceq($ tilde(f)(tilde(X)_j) = e^(-(tilde(X)_j - tilde(mu))^* Sigma^(-1)(tilde(X)_j - tilde(mu)))/(pi^p |det(Sigma)|), quad tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma), quad Sigma = Sigma^* > O. $)
设 $tilde(X)_1, dots, tilde(X)_n$ 是 iid 如 $tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$ 的复向量随机变量集合，称为来自该复 Gaussian 总体的容量为 $n$ 的简单随机样本。采用与实情形平行的记号：$tilde(X) = [tilde(X)_1, dots, tilde(X)_n]$，$overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$，粗体 $overline(tilde(X)) = [overline(tilde(X)), dots, overline(tilde(X))]$。于是
#ceq($ tilde(S) = (tilde(X) - overline(tilde(X)))(tilde(X) - overline(tilde(X)))^* = (tilde(s)_(i j)), quad tilde(s)_(i j) = sum_(k=1)^n (tilde(x)_(i k) - overline(tilde(x))_i)(tilde(x)_(j k) - overline(tilde(x))_j)^*, $)
$1/n tilde(s)_(i j)$ 为分量 $tilde(x)_i$ 与 $tilde(x)_j$ 的样本协方差（$i != j$），$1/n tilde(s)_(i i)$ 为分量 $tilde(x)_i$ 的样本方差。联合密度为
#eqn("3.5a.1", $ tilde(L) = product_(j=1)^n (e^(-(tilde(X)_j - tilde(mu))^* Sigma^(-1)(tilde(X)_j - tilde(mu)))/(pi^p |det(Sigma)|)) = e^(-sum_(j=1)^n (tilde(X)_j - tilde(mu))^* Sigma^(-1)(tilde(X)_j - tilde(mu)))/(pi^(n p) |det(Sigma)|^n), $)
化简为
#eqn("3.5a.2", $ tilde(L) = e^(-tr(Sigma^(-1) tilde(S)) - n(overline(tilde(X)) - tilde(mu))^* Sigma^(-1)(overline(tilde(X)) - tilde(mu)))/(pi^(n p) |det(Sigma)|^n). $)

#exmp("3.5a.1")[设复域中 $3 times 1$ 向量 $tilde(X)_1 ~ tilde(N)_3 (tilde(mu), tilde(Sigma))$，$tilde(Sigma) > O$，$tilde(X)_j$（$j = 1, 2, 3, 4$）iid 如 $tilde(X)_1$。计算 $3 times 4$ 样本矩阵 $tilde(X)$、样本平均 $overline(tilde(X))$、样本均值矩阵 $overline(tilde(X))$、样本乘积和矩阵 $tilde(S)$ 以及 $tilde(mu), tilde(Sigma)$ 的 MLE，基于以下观测：
#ceq($ tilde(X)_1 = mat(1+i; 2-i; 1-i), quad tilde(X)_2 = mat(-1+2i; 3i; -1+i), quad tilde(X)_3 = mat(-2+2i; 3+i; 4+2i), quad tilde(X)_4 = mat(-2+3i; 3+i; -4+2i). $)]

#sol[
  样本矩阵与样本平均为
  #ceq($ tilde(X) = mat(1+i, -1+2i, -2+2i, -2+3i; 2-i, 3i, 3+i, 3+i; 1-i, -1+i, 4+2i, -4+2i), quad overline(tilde(X)) = mat(-1+2i; 2+i; i). $)
  则 $overline(tilde(X))$ 与 $tilde(X) - overline(tilde(X))$ 为
  #ceq($ overline(tilde(X)) = mat(-1+2i, -1+2i, -1+2i, -1+2i; 2+i, 2+i, 2+i, 2+i; i, i, i, i), quad tilde(X) - overline(tilde(X)) = mat(2-i, 0, -1, -1+i; -2i, -2+2i, 1, 1; 1-2i, -1, 4+i, -4+i). $)
  因此 $tilde(S) = [tilde(X) - overline(tilde(X))][tilde(X) - overline(tilde(X))]^* = mat(8, 5i, 5+i; -5i, 14, 6-6i; 5-i, 6+6i, 40)$。MLE 为
  #ceq($ hat(tilde(mu)) = overline(tilde(X)) = mat(-1+2i; 2+i; i), quad hat(tilde(Sigma)) = 1/4 tilde(S). $)
  计算完毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.5.1　实 Gaussian 情形样本矩阵的某些化简]

$p times n$ 样本矩阵 $X = [X_1, dots, X_n]$ 的各行是 $p$ 维向量 $X_1$ 各分量的 iid 变量。例如 $(x_11, x_12, dots, x_1n)$ 是分布如 $X_1$ 第一分量的 iid 变量。令 $overline(X) = 1/n X J$，$J' = (1, dots, 1)$（$n times 1$），定义 $overline(X) = (overline(X), dots, overline(X)) = 1/n X J J' = X B$，$B = 1/n J J'$。则
#ceq($ X - overline(X) = X A, quad A = I - B = I - 1/n J J', quad A = A', quad B = B', quad A B = O, quad A^2 = A, quad B^2 = B. $)
$X A$ 与 $X B$ 为 $p times n$。为确定 mgf，取 $p times n$ 参数矩阵 $T_1, T_2$。$X A$ 的 mgf 为 $M_(X A)(T_1) = EE[e^(tr(T_1' X A))]$，$X B$ 的 mgf 为 $M_(X B)(T_2) = EE[e^(tr(T_2' X B))]$，联合 mgf 为 $EE[e^(tr(T_1' X A) + tr(T_2' X B))]$。对 $X_j ~ N_p (O, I)$，联合 mgf 为
#ceq($ integral_X 1/((2 pi)^(n p/2) |Sigma|^(n/2)) e^(tr(T_1' X A) + tr(T_2' X B) - 1/2 tr(X' X)) d X. $)
指数可化简为 $ -1/2 {tr(X' X) - 2 tr[X(A T_1' + B T_2')]}$。展开 $tr[(X - C)(X - C)'] = tr(X' X) - 2 tr(X C') + tr(C C')$，比较得 $C' = A T_1' + B T_2'$，于是 $tr(C C') = tr(T_1 A' A T_1') + tr(T_2 B' B T_2') + tr(T_1 A' B T_2') + tr(T_2 B' A T_1')$。积分吸收规范化常数给出 1，且因 $A' B = O$，联合 mgf 等于 $M_(X A)(T_1) M_(X B)(T_2)$，其中 $M_(X A)(T_1) = e^(1/2 tr(T_1' A A' T_1))$，$M_(X B)(T_2) = e^(1/2 tr(T_2' B B' T_2))$。因此有如下结果。

#thm("3.5.1")[设 $X_1, dots, X_n$ 是 iid 如 $X_j ~ N_p (O, I)$，$p times n$ 矩阵 $X = (X_1, dots, X_n)$，$overline(X) = 1/n X J$，$J' = (1, 1, dots, 1)$。令 $overline(X) = X B$，$X - overline(X) = X A$，使 $A = A'$，$B = B'$，$A^2 = A$，$B^2 = B$，$A B = O$。令 $U_1 = X B$，$U_2 = X A$，则 $U_1$ 与 $U_2$ 独立分布。]

利用一般结果（若 $U, V$ 独立，则只要 $V V'$、$V' V$ 有定义，$U$ 与 $V V'$、$U$ 与 $V' V$ 也独立），得：

#thm("3.5.2")[对 $p times n$ 矩阵 $X$，令 $X A$、$X B$ 如定理 3.5.1。则 $X B$ 与 $X A A' X' = X A X' = S$ 独立分布；因此样本均值 $overline(X)$ 与样本乘积和矩阵 $S$ 独立分布。]

由于前面推导中不含 $mu$，这些结果对 $N_p (mu, I)$ 总体成立。若总体为 $N_p (mu, Sigma)$，$Sigma > O$，只需作变换 $Y_j = Sigma^(-1/2) X_j$（或 $Y = Sigma^(-1/2) X$，$X = Sigma^(1/2) Y$），则 $tr(T_1' X A) = tr(T_1' Sigma^(1/2) Y A) = tr[(T_1' Sigma^(1/2))' Y A]$，即 $Sigma^(1/2)$ 与 $T_1$ 合并，不影响 $Y A$。于是：

#thm("3.5.3")[设总体为 $N_p (mu, Sigma)$，$Sigma > O$，$X, A, B, S, overline(X)$ 如定理 3.5.1 所定义。则 $U_1 = X A$ 与 $U_2 = X B$ 独立分布，从而样本均值 $overline(X)$ 与样本乘积和矩阵 $S$ 独立分布。]

#heading(level: 3, outlined: true, bookmarked: true)[3.5.2　样本向量的线性函数]

设 $X_j$（$j = 1, dots, n$）iid 如 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$。考虑线性函数 $a_1 X_1 + dots.c + a_n X_n$，$a_1, dots, a_n$ 为实标量常数。$X_j$、$a_j X_j$、$U = sum a_j X_j$ 的 mgf 为
#ceq($ M_(X_j)(T) = e^(T' mu + 1/2 T' Sigma T), quad M_(a_j X_j)(T) = e^(T'(a_j mu) + 1/2 a_j^2 T' Sigma T), $)
#ceq($ M_U (T) = product_(j=1)^n M_(a_j X_j)(T) = e^(T' mu (sum_(j=1)^n a_j) + 1/2 (sum_(j=1)^n a_j^2) T' Sigma T), $)
说明 $U = sum_(j=1)^n a_j X_j$ 服从参数为 $(sum a_j) mu$ 与 $(sum a_j^2) Sigma$ 的实正态向量，即 $U ~ N_p ((sum a_j) mu, (sum a_j^2) Sigma)$。于是：

#thm("3.5.4")[设 $X_j$（$j = 1, dots, n$）iid 如 $N_p (mu, Sigma)$，$Sigma > O$，$U = a_1 X_1 + dots.c + a_n X_n$。则 $U ~ N_p ((sum_(j=1)^n a_j) mu, (sum_(j=1)^n a_j^2) Sigma)$，$Sigma > O$。]

若在定理 3.5.4 中取 $a_j = 1/n$，则 $sum a_j = 1$，$sum a_j^2 = 1/n$，$U = overline(X) = 1/n (X_1 + dots.c + X_n)$。于是：

#cor("3.5.1")[设 $X_j$（$j = 1, dots, n$）iid 如 $N_p (mu, Sigma)$，$Sigma > O$。则样本均值 $overline(X) = 1/n (X_1 + dots.c + X_n) ~ N_p (mu, 1/n Sigma)$，$Sigma > O$。]

由 3.5.1 节表示，令 $X$ 为样本矩阵，$overline(X) = 1/n (X_1 + dots.c + X_n)$，$p times n$ 矩阵 $overline(X) = (overline(X), dots, overline(X))$，$X - overline(X) = X(I - 1/n J J') = X A$，$J' = (1, dots, 1)$。$A$ 幂等、秩 $n - 1$，存在标准正交矩阵 $P$ 使 $P' A P = "diag"(1, dots, 1, 0) equiv D$，$A = P D P'$，$X A = X P D P' = Z D P'$。且 $A = A'$，$A^2 = A$，$D^2 = D$，故样本乘积和矩阵有如下表示：
#eqn("3.5.3", $ S = (X - overline(X))(X - overline(X))' = X A A' X' = X A X' = Z D D' Z' = Z_(n-1) Z_(n-1)', $)
其中 $Z_(n-1)$ 是由 $Z = X P$ 的前 $n - 1$ 列组成的 $p times (n - 1)$ 矩阵。写 $D = mat(I_(n-1), O; O, 0)$，$Z = (Z_(n-1), Z_((n)))$，则 $Z D Z' = Z_(n-1) Z_(n-1)'$。对 $X_j$ iid $N_p (mu, Sigma)$ 的 $p$ 元实正态总体，$X_j - overline(X) = (X_j - mu) - (overline(X) - mu)$，故不失一般性可把总体取为 $N_p (O, Sigma)$。于是 $Z_(n-1)$ 的 $n - 1$ 列是 iid 标准正态 $N_p (O, I)$。在下一章讨论实矩阵变量 gamma 分布后，将证明只要 $(n - 1) >= p$，$Z_(n-1) Z_(n-1)'$ 服从实矩阵变量 gamma 分布，等价地服从自由度为 $n - 1$ 的 Wishart 分布。

#heading(level: 3, outlined: true, bookmarked: true)[3.5a.1　复 Gaussian 情形样本矩阵的某些化简]

设复域中 $p times 1$ 向量 $tilde(X)_1$ 具有复 Gaussian 密度 $tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$；$tilde(X)_1, dots, tilde(X)_n$ iid 如 $tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$，即 $tilde(X) = [tilde(X)_1, dots, tilde(X)_n]$ 为来自该总体的容量 $n$ 简单随机样本的样本矩阵。令样本均值 $overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$，粗体 $overline(tilde(X))$ 为 $p times n$ 样本均值矩阵，$tilde(S) = (tilde(X) - overline(tilde(X)))(tilde(X) - overline(tilde(X)))^*$。则 $overline(tilde(X)) = 1/n tilde(X) J J' = tilde(X) B$，$tilde(X) - overline(tilde(X)) = tilde(X)(I - 1/n J J') = tilde(X) A$。于是 $A = A^2$，$A = A' = A^*$，$B = B' = B^*$，$B = B^2$，$A B = O$，$B A = O$。与定理 3.5.1、3.5.2 平行的结果在复域成立，现陈述一般结果。

#thm("3.5a.1")[设总体为复 $p$ 元 Gaussian $tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$。设 $p times n$ 样本矩阵 $tilde(X) = (tilde(X)_1, dots, tilde(X)_n)$，其中 $tilde(X)_1, dots, tilde(X)_n$ iid 如 $tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$。令 $tilde(X), overline(tilde(X)), tilde(S), tilde(X) A, tilde(X) B$ 如上定义。则 $tilde(X) A$ 与 $tilde(X) B$ 独立分布，从而样本均值 $overline(tilde(X))$ 与样本乘积和矩阵 $tilde(S)$ 独立分布。]

#heading(level: 3, outlined: true, bookmarked: true)[3.5a.2　复域中样本向量的线性函数]

设 $tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma = Sigma^* > O$ 为 $p$ 元复 Gaussian 向量随机变量，$tilde(X)_j$（$j = 1, dots, n$）iid 如 $tilde(N)_p (tilde(mu), Sigma)$。令线性函数 $tilde(U) = a_1 tilde(X)_1 + dots.c + a_n tilde(X)_n$，$a_1, dots, a_n$ 为实或复标量常数。与 3.5.2 节平行，得 mgf
#ceq($ M_(tilde(U))(tilde(T)) = e^((tilde(T)^* tilde(mu)(sum_(j=1)^n a_j)) + 1/4 (sum_(j=1)^n a_j a_j^*) tilde(T)^* Sigma tilde(T)). $)
故有如下结果与推论。

#thm("3.5a.2")[设 $p times 1$ 复向量服从 $p$ 元复 Gaussian 分布 $tilde(N)_p (tilde(mu), Sigma)$，$Sigma = Sigma^* > O$。考虑来自该总体的容量 $n$ 简单随机样本，$tilde(X)_j$（$j = 1, dots, n$）iid 如该复 Gaussian。设 $a_1, dots, a_n$ 为实或复标量常数，线性函数 $tilde(U) = a_1 tilde(X)_1 + dots.c + a_n tilde(X)_n$。则 $tilde(U) ~ tilde(N)_p ((sum_(j=1)^n a_j) tilde(mu), (sum_(j=1)^n a_j a_j^*) Sigma)$，即 $tilde(U)$ 服从参数为 $(sum a_j) tilde(mu)$ 与 $(sum a_j a_j^*) Sigma$ 的 $p$ 元复 Gaussian 分布。]

#cor("3.5a.1")[设总体与样本如定理 3.5a.2。则样本均值 $overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$ 服从参数为 $tilde(mu)$ 与 $1/n Sigma$ 的 $p$ 元复 Gaussian 分布。]

与实情形类似，可证明样本乘积和矩阵 $tilde(S)$ 具有表示
#eqn("3.5a.3", $ tilde(S) = tilde(Z)_(n-1) tilde(Z)_(n-1)^*, $)
其中若总体为 $p$ 元复 Gaussian，则 $tilde(Z)_(n-1)$ 的列是复域中 iid 标准正态向量。此时后续将证明 $tilde(S)$ 服从自由度为 $(n - 1) >= p$ 的复 Wishart 分布。

#heading(level: 3, outlined: true, bookmarked: true)[3.5.3　$p$ 元实 Gaussian 分布的极大似然估计]

设 $L$ 为样本值 $X_1, dots, X_n$（$p times 1$ iid Gaussian 向量，构成容量 $n$ 简单随机样本）的联合密度，则
#eqn("3.5.4", $ L = product_(j=1)^n (e^(-1/2 (X_j - mu)' Sigma^(-1)(X_j - mu))/((2 pi)^(p/2) |Sigma|^(1/2))) = e^(-1/2 tr(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1)(overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)), $)
其中 $overline(X), overline(X), S$ 如前定义。参数为 $p times 1$ 向量 $mu$ 与 $p times p$ 实正定矩阵 $Sigma$。若用微积分极大化 $L$，希望直接对 $mu, Sigma$ 求导 $L$ 或一对一函数 $ln L$，而不是对 $mu, Sigma$ 的每个元素求导。为此需要进一步发展第 1 章引入的微分算子。

#defn("3.5.1", title: [对矩阵的导数])[
  设 $Y = (y_(i j))$ 为 $p times q$ 矩阵，$y_(i j)$ 为不同实标量变量。算子 $partial/(partial Y)$ 定义为 $partial/(partial Y) = (partial/(partial y_(i j)))$；它作用于实标量函数 $f$ 时定义为 $partial/(partial Y) f = (partial f/(partial y_(i j)))$。例如若 $f = y_11^2 + y_12^2 + y_13^2 - y_11 y_12 + y_21 + y_22^2 + y_23$，$2 times 3$ 矩阵 $Y = mat(y_11, y_12, y_13; y_21, y_22, y_23)$，则
  #ceq($ partial f/(partial Y) = mat(2 y_11 - y_12, 2 y_12 - y_11, 2 y_13; 1, 2 y_22, 1). $)
]

关于矩阵自变量的实值标量函数有很多例子，行列式与迹是方阵 $A$ 的两个标量函数。对向量的导数已在第 1 章定义。(3.5.4) 的 log 似然函数 $ln L$ 需对 $mu$ 与 $Sigma$ 求导，并分别令结果为非零向量？零向量与零矩阵。解这些方程得临界点（$L$ 与 $ln L$ 可有局部极大、局部极小或鞍点）。因 $ln L$ 含行列式与迹，需发展行列式、迹对矩阵求导的结果。

#thm("3.5.5")[设 $p times p$ 矩阵 $Y = (y_(i j))$ 非奇异，$y_(i j)$ 为不同实标量变量，$f = |Y|$ 为 $Y$ 的行列式。则
#ceq($ partial/(partial Y) |Y| = cases(|Y| (Y^(-1))' & "一般" Y, |Y| [2 Y^(-1) - "diag"(Y^(-1))] & Y = Y',) $)
其中 $"diag"(Y^(-1))$ 是以 $Y^(-1)$ 对角元素为对角元素的对角矩阵。]

#proof[
  行列式可沿任一行（列）展开，和为相应元素与其余子式之积：$|Y| = y_(i 1) C_(i 1) + dots.c + y_(i p) C_(i p)$（$i = 1, dots, p$），其中 $C_(i j)$ 为 $y_(i j)$ 的余子式。该展开对实或复元素均成立。因此 $partial/(partial y_(i j)) |Y| = C_(i j)$（一般 $Y$）；$2 C_(i j)$（$Y = Y'$，$i != j$）；$C_(j j)$（$Y = Y'$，$i = j$）。故一般 $Y$ 时 $partial/(partial Y)|Y| =$ 余子式矩阵 $= |Y| (Y^(-1))'$；当 $Y = Y'$ 时
  #ceq($ partial/(partial Y) |Y| = mat(C_11, 2 C_12, dots.c, 2 C_(1 p); 2 C_21, C_22, dots.c, 2 C_(2 p); dots.v, dots.v, dots.down, dots.v; 2 C_(p 1), 2 C_(p 2), dots.c, C_(p p)) = |Y| [2 Y^(-1) - "diag"(Y^(-1))]. $)
]

#thm("3.5.6")[设 $A$ 与 $Y = (y_(i j))$ 为 $p times p$ 矩阵，$A$ 为常矩阵，$y_(i j)$ 为不同实标量变量。则
#ceq($ partial/(partial Y) ["tr"(A Y)] = cases(A & "一般" Y, A + A' - "diag"(A) & Y = Y'.) $)]

#proof[
  一般 $Y$ 时 $"tr"(A Y) = sum_(i j) a_(j i) y_(i j)$，故 $partial/(partial Y) ["tr"(A Y)] = A$。当 $Y = Y'$ 时，$partial/(partial y_(j j)) ["tr"(A Y)] = a_(j j)$，$partial/(partial y_(i j)) ["tr"(A Y)] = a_(i j) + a_(j i)$（$i != j$），故 $partial/(partial Y) ["tr"(A Y)] = A + A' - "diag"(A)$。证毕。
]

利用定理 3.5.5、3.5.6 可优化 $L$ 或 $ln L$（$L$ 如 (3.5.4)）。为方便取
#eqn("3.5.5", $ ln L = -(n p)/2 ln(2 pi) - n/2 ln |Sigma| - 1/2 tr(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1)(overline(X) - mu). $)
于是
#ceq($ partial/(partial mu) ln L = O => 0 - n/2 partial/(partial mu) (overline(X) - mu)' Sigma^(-1)(overline(X) - mu) = O => n Sigma^(-1)(overline(X) - mu) = O => overline(X) - mu = O => mu = overline(X), $)
极值（带帽）为 $hat(mu) = overline(X)$。对 $Sigma$ 求导时，为方便可取 $B = Sigma^(-1)$ 并对 $B$ 求导；且因 $Sigma$ 的临界点必须对应 $hat(mu) = overline(X)$，可把 $mu$ 换成 $overline(X)$。于是 $ln L(hat(mu), B) = -(n p)/2 ln(2 pi) + n/2 ln |B| - 1/2 tr(B S)$。注意 $B = B'$，
#ceq($ partial/(partial B) ln L(hat(mu), B) &= O \
    &=> n/2 [2 B^(-1) - "diag"(B^(-1))] - 1/2 [2 S - "diag"(S)] \
    &= O \
    &=> n [2 Sigma - "diag"(Sigma)] \
    &= 2 S - "diag"(S) \
    &=> hat(sigma)_(j j) \
    &= 1/n s_(j j), quad hat(sigma)_(i j) \
    &= 1/n s_(i j) (i != j) \
    &=> (hat(mu) = overline(X), hat(Sigma) = 1/n S). $)
因此唯一临界点为 $(hat(mu), hat(Sigma)) = (overline(X), 1/n S)$。该临界点是局部极大、局部极小还是其他？对 $hat(mu) = overline(X)$，令 $lambda_1, dots, lambda_p$ 为 $B$ 的特征值（$lambda_j > 0$），则行列式为特征值之积、迹为特征值之和。考察 $ln L$ 在固定 $lambda_2, dots, lambda_p$ 时随 $lambda_1$ 从 0 到 $infinity$ 的行为：从 $-infinity$ 经有限值回到 $-infinity$。对每个 $lambda_j$ 行为相同，故唯一临界点对应局部极大。因此 $hat(mu) = overline(X)$、$hat(Sigma) = 1/n S$ 分别是 $mu$ 与 $Sigma$ 的 MLE。观测值的估计也用缩写 MLE。注意为得到 $Sigma$ 的估计必须 $n >= p$。对 $B = Sigma^(-1)$ 求导或对 $Sigma$ 求导，或对一对一可微函数 $phi(theta)$ 求导，均给出同一估计；且若 $hat(theta)$ 是 $theta$ 的 MLE，则 $g(hat(theta))$ 也是 $g(theta)$ 的 MLE（$g$ 一对一）。

#heading(level: 3, outlined: true, bookmarked: true)[3.5a.3　复 $p$ 元 Gaussian 情形的 MLE]

设复域中 $p times 1$ 向量 $tilde(X)_1, dots, tilde(X)_n$ iid 如 $tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$；联合密度 $tilde(L)$ 为
#ceq($ tilde(L) = e^(-tr(Sigma^(-1) tilde(S)) - n(overline(tilde(X)) - tilde(mu))^* Sigma^(-1)(overline(tilde(X)) - tilde(mu)))/(pi^(n p) |det(Sigma)|^n), quad tilde(S) = (tilde(X) - overline(tilde(X)))(tilde(X) - overline(tilde(X)))^* = (tilde(s)_(i j)), quad tilde(s)_(i j) = sum_(k=1)^n (tilde(x)_(i k) - overline(tilde(x))_i)(tilde(x)_(j k) - overline(tilde(x))_j)^*, $)
于是
#eqn("3.5a.4", $ ln tilde(L) = -n p ln pi - n ln |det(Sigma)| - tr(Sigma^(-1) tilde(S)) - n(overline(tilde(X)) - tilde(mu))^* Sigma^(-1)(overline(tilde(X)) - tilde(mu)). $)

#heading(level: 3, outlined: true, bookmarked: true)[3.5a.4　复域中的矩阵导数]

考虑 $tr(tilde(B) tilde(S)^*)$，$tilde(B) = tilde(B)^* > O$，$tilde(S) = tilde(S)^* > O$。令 $tilde(B) = B_1 + i B_2$，$tilde(S) = S_1 + i S_2$，$i = sqrt(-1)$，则 $B_1, S_1$ 实对称，$B_2, S_2$ 实反对称（因 $tilde(B), tilde(S)$ Hermitian）。$tilde(B) tilde(S)^* = (B_1 + i B_2)(S_1 - i S_2) = B_1 S_1 + B_2 S_2 + i(B_2 S_1 - B_1 S_2)$，故 $tr(tilde(B) tilde(S)^*) = tr(B_1 S_1 + B_2 S_2) + i[tr(B_2 S_1) - tr(B_1 S_2)]$。当 $B_2, S_2$ 实反对称、$B_1, S_1$ 实对称时，$tr(B_2 S_1) = 0$，$tr(B_1 S_2) = 0$。陈述为引理：

#lem("3.5a.1")[设 $A, B$ 为 $p times p$ 实矩阵，$A = A'$（对称），$B = -B'$（反对称），则 $"tr"(A B) = 0$。]

#proof[$"tr"(A B) = "tr"((A B)') = "tr"(B' A') = -"tr"(B A) = -"tr"(A B)$，故 $"tr"(A B) = 0$。]

于是 $tr(tilde(B) tilde(S)^*) = tr(B_1 S_1 + B_2 S_2)$。在 $tr(B_1 S_1)$ 中，$S_1$ 的对角元素被 $B_1$ 对角元素乘一次，非对角元素被 $B_1$ 对应元素乘两次；$B_2, S_2$ 的对角元素为零。故
#ceq($ partial/(partial B_1) tr(B_1 S_1) = 2 S_1 - "diag"(S_1), quad partial/(partial B_2) tr(B_2 S_2) = 2 S_2. $)
于是 $(partial/(partial B_1) + i partial/(partial B_2)) tr(B_1 S_1 + B_2 S_2) = 2(S_1 + i S_2) - "diag"(S_1) = 2 tilde(S) - "diag"(tilde(S))$。因此：

#thm("3.5a.3")[设 $tilde(S) = tilde(S)^* > O$，$tilde(B) = tilde(B)^* > O$ 为 $p times p$ Hermitian 矩阵，$tilde(B) = B_1 + i B_2$，$tilde(S) = S_1 + i S_2$（$B_1, S_1$ 对称，$B_2, S_2$ 反对称实矩阵）。令 $partial/(partial tilde(B)) = partial/(partial B_1) + i partial/(partial B_2)$，则
#ceq($ partial/(partial tilde(B)) tr(tilde(B) tilde(S)^*) = 2 tilde(S) - "diag"(tilde(S)). $)]

#thm("3.5a.4")[设 $Sigma = (sigma_(i j)) = Sigma^* > O$ 为 Hermitian 正定 $p times p$ 矩阵，$det(Sigma)$ 为行列式、$|det(Sigma)|$ 为行列式绝对值。令 $partial/(partial Sigma) = partial/(partial Sigma_1) + i partial/(partial Sigma_2)$，其中 $Sigma = Sigma_1 + i Sigma_2$，$Sigma_1$ 实对称、$Sigma_2$ 实反对称。则
#ceq($ partial/(partial Sigma) ln |det(Sigma)| = 2 Sigma^(-1) - "diag"(Sigma^(-1)). $)]

#proof[
  对两个标量复量 $tilde(x) = x_1 + i x_2$、$tilde(y) = y_1 + i y_2$ 及算子 $partial/(partial tilde(x)) = partial/(partial x_1) + i partial/(partial x_2)$，有引理：
]

*引理 3.5a.2*　给定 $tilde(x), tilde(y)$ 与上述算子，
#ceq($ partial/(partial tilde(x)) (tilde(x)^* tilde(y)) = 2 tilde(y), quad partial/(partial tilde(x)) (tilde(x)^* tilde(y)^*) = 2 tilde(y)^*, quad partial/(partial tilde(x)) (tilde(x) tilde(x)^*) = partial/(partial tilde(x)) (tilde(x)^* tilde(x)) = 2 tilde(x), quad partial/(partial tilde(x)^*) (tilde(x)^* tilde(x)) = partial/(partial tilde(x)^*) (tilde(x) tilde(x)^*) = 2 tilde(x)^*, $)
其中例如 $tilde(x)^*$ 在标量情形只是共轭。注意对 $p times p$ Hermitian 正定矩阵 $tilde(X)$，$|det(tilde(X))| = det(tilde(X)) det(tilde(X)^*) = det(tilde(X))^2$（因 $tilde(X) = tilde(X)^*$）。考虑 $det(tilde(X))$ 的余子式展开（对实或复元素均有效）：设 $C_(i j)$ 为 $tilde(X) = (x_(i j))$ 中 $x_(i j)$ 的余子式，则 $det(tilde(X)) = x_11 C_11 + dots.c + x_(1 p) C_(1 p) = x_21 C_21 + dots.c + x_(2 p) C_(2 p) = dots.c = x_(p 1) C_(p 1) + dots.c + x_(p p) C_(p p)$。当 $tilde(X) = tilde(X)^*$ 时，$x_(j j)$ 均为实数。由引理与第一式，$partial/(partial x_11)(x_11 C_11) = C_11$，$partial/(partial x_(1 j))(x_(1 j) C_(1 j)) = 0$（$j = 2, dots, p$）。由第二式，$x_21 = x_12^*$，$C_21 = C_12^*$（因 $tilde(X) = tilde(X)^*$），故 $partial/(partial x_12^*)(x_12^* C_12^*) = C_12^*$，$partial/(partial x_22^*)(x_22^* C_22^*) = C_22^*$，$partial/(partial x_(2 j)^*)(x_(2 j)^* C_(2 j)^*) = 0$（$j = 3, dots, p$），注意 $x_22^* = x_22$，$C_22^* = C_22$。继续第 3,…,p 式，得
#ceq($ partial/(partial x_(i j)) [det(tilde(X))] = cases(C_(j j)^* & (j = 1, dots, p, i = j), 2 C_(i j)^* & i != j.) $)
对 $Sigma^(-1) = tilde(B) = tilde(B)^*$，$partial/(partial tilde(B)) [ln(det(tilde(B)))] = 1/(det(tilde(B))) mat(B_11^*, 2 B_12^*, dots.c, 2 B_(1 p)^*; 2 B_21^*, B_22^*, dots.c, 2 B_(2 p)^*; dots.v, dots.v, dots.down, dots.v; 2 B_(p 1)^*, 2 B_(p 2)^*, dots.c, B_(p p)^*) = 2 tilde(B)^(-1) - "diag"(tilde(B)^(-1)) = 2 Sigma - "diag"(Sigma)$（$Sigma = tilde(B)^(-1)$）。故在 $hat(mu) = overline(tilde(X))$ 处，由定理 3.5a.5 与 3.5a.6（下文）有
#ceq($ partial/(partial tilde(B)) [ln tilde(L)] = O => n [Sigma - "diag"(Sigma)] - [tilde(S) - "diag"(tilde(S))] = O => Sigma = 1/n tilde(S) => hat(Sigma) = 1/n tilde(S) quad (n >= p). $)
又由引理 3.5a.2，
#ceq($ partial/(partial tilde(mu)) [(overline(tilde(X)) - tilde(mu))^* Sigma^(-1)(overline(tilde(X)) - tilde(mu))] = O => O + 2 Sigma^(-1) tilde(mu) - O - 2 Sigma^(-1) overline(tilde(X)) = O => hat(tilde(mu)) = overline(tilde(X)). $)
因此 $tilde(mu)$ 与 $Sigma$ 的 MLE 分别为 $hat(tilde(mu)) = overline(tilde(X))$ 与 $hat(Sigma) = 1/n tilde(S)$（$n >= p$），且唯一临界点对应局部极大。于是 $overline(tilde(X))$ 与 $1/n tilde(S)$ 分别是 $tilde(mu)$ 与 $Sigma$ 的 MLE。

#thm("3.5.7, 3.5a.5")[对参数为 $mu, Sigma > O$ 的 $p$ 元实 Gaussian 与参数为 $tilde(mu), Sigma > O$ 的 $p$ 元复 Gaussian，最大似然估计为 $hat(mu) = overline(X)$、$hat(Sigma) = 1/n S$、$hat(tilde(mu)) = overline(tilde(X))$、$hat(Sigma) = 1/n tilde(S)$，其中 $n$ 为样本容量，$overline(X), S$ 为实情形样本均值与样本乘积和矩阵，$overline(tilde(X)), tilde(S)$ 为复情形相应量。]

可证明实与复 $p$ 元 Gaussian 情形的 MLE 满足 $EE[overline(X)] = mu$，$EE[overline(tilde(X))] = tilde(mu)$，$EE[S] = (n - 1) Sigma$，$EE[tilde(S)] = (n - 1) Sigma$。对总体不必假定 Gaussian；只要协方差矩阵存在，这些性质就成立。陈述为：

#thm("3.5.8, 3.5a.6")[设 $X_1, dots, X_n$ 是来自任一 $p$ 元总体的简单随机样本，实情形均值向量 $mu$、协方差矩阵 $Sigma = Sigma' > O$，复情形均值向量 $tilde(mu)$、协方差矩阵 $Sigma = Sigma^* > O$。令 $overline(X) = 1/n (X_1 + dots.c + X_n)$，$overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$，$S$ 与 $tilde(S)$ 为实、复样本乘积和矩阵。则
#ceq($ EE[overline(X)] = mu, quad EE[overline(tilde(X))] = tilde(mu), quad EE[hat(Sigma)] = EE[1/n S] = (n - 1)/n Sigma -> Sigma quad (n -> infinity), quad EE[hat(Sigma)] = EE[1/n tilde(S)] = (n - 1)/n Sigma -> Sigma. $)]

#proof[
  $EE[overline(X)] = 1/n {EE[X_1] + dots.c + EE[X_n]} = mu$；类似地 $EE[overline(tilde(X))] = tilde(mu)$。令 $M = (mu, mu, dots, mu)$ 为各列均为 $mu$ 的 $p times n$ 矩阵，$overline(X) = (overline(X), dots, overline(X))$。则 $EE[(X - M)(X - M)'] = sum_(j=1)^n EE[(X_j - mu)(X_j - mu)'] = n Sigma$。又
  #ceq($ (X - M)(X - M)' &= (X - overline(X) + overline(X) - M)(X - overline(X) + overline(X) - M)' \
    &= S + (X - overline(X))(overline(X) - M)' + (overline(X) - M)(X - overline(X))' + (overline(X) - M)(overline(X) - M)' \
    &= S + O + O + n(overline(X) - mu)(overline(X) - mu)', $)
  故 $n Sigma = EE[S] + n "Cov"(overline(X)) = EE[S] + n (Sigma/n) = EE[S] + Sigma => EE[S] = (n - 1) Sigma$，$EE[hat(Sigma)] = (n - 1)/n Sigma -> Sigma$。这里用了 $sum_(j=1)^n (X_j - overline(X)) = O$ 两次。复情形类似。证毕。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.5.4　最大似然估计的性质]

#defn("3.5.2", title: [无偏性])[
  设 $g(theta)$ 是参数 $theta$ 的函数（$theta$ 代表与总体分布相关的全部参数）。设独立分布随机变量 $x_1, dots, x_n$ 构成来自单变量总体的容量 $n$ 简单随机样本。设 $T(x_1, dots, x_n)$ 是样本值的可观测函数（此定义对 iid 标量、向量或矩阵变量，实或复域均成立）。若对所有参数空间的 $theta$ 有 $EE[T] = g(theta)$，则称 $T$ 为 $g(theta)$ 的无偏估计量或无偏估计。
]

考虑参数 $theta$ 的 MLE 的性质。设样本来自密度/概率函数 $f(x, theta)$ 所指定的总体，联合密度为 $L$。单变量情形 $L = L(x_1, dots, x_n, theta) = product_(j=1)^n f(x_j, theta)$，$ln L = sum_(j=1)^n ln f(x_j, theta)$。因总概率为 1，对连续变量与标量参数 $theta$ 有 $integral_X L d X = 1 => integral_X (partial/(partial theta)) L d X = 0$。假定 $x$ 的支集不含 $theta$ 且可在积分号内求导，则
#ceq($ 0 = integral_X (partial L)/(partial theta) d X = integral_X (1/L (partial L)/(partial theta)) L d X = integral_X (partial/(partial theta) ln L) L d X, $)
注意 $integral_X (dot.c) L d X = EE[(dot.c)]$，故
#eqn("3.5.6", $ EE[partial/(partial theta) ln L] = 0 => EE[sum_(j=1)^n partial/(partial theta) ln f(x_j, theta)] = 0. $)
设 $hat(theta)$ 为 $theta$ 的 MLE，则 $partial/(partial theta) L|_(theta = hat(theta)) = 0 => partial/(partial theta) ln L|_(theta = hat(theta)) = 0 => EE[sum_(j=1)^n partial/(partial theta) ln f(x_j, theta)|_(theta = hat(theta))] = 0$。若 $theta$ 为标量，以上是单个方程；否则为方程组（导数为向量或矩阵导数）。(3.5.6) 即产生 MLE 的似然方程。由弱大数定律（见 2.6 节），
#eqn("3.5.8", $ 1/n (partial/(partial theta)) ln L|_(theta = hat(theta)) = 1/n sum_(j=1)^n partial/(partial theta) ln f(x_j, theta)|_(theta = hat(theta)) -> EE[partial/(partial theta) ln f(x_j, theta)]|_(theta = theta_o) quad (n -> infinity), $)
其中 $theta_o$ 是 $theta$ 的真值。因 $integral f(x) d x = 1$ 而 $EE[partial/(partial theta) ln f(x_j, theta_o)] = 0$，故 $hat(theta)$ 渐近无偏且一致：$EE[hat(theta)] -> theta_o$，且 $hat(theta) -> theta_o$ 几乎必然（除零测集外）。因此：

#thm("3.5.9")[在参数或参数集记为 $theta$ 的给定总体分布中，$theta$ 的 MLE $hat(theta)$ 对真值 $theta_o$ 渐近无偏且一致。]

#defn("3.5.3", title: [估计量的一致性])[
  若当 $n -> infinity$ 时 $P r{hat(theta) -> theta_o} -> 1$，则称 $hat(theta)$（$theta$ 的估计量）对 $theta_o$ 一致。
]

#exmp("3.5.2")[考虑实 $p$ 元 Gaussian 总体 $N_p (mu, Sigma)$，$Sigma > O$。证明 $mu$ 的 MLE 对 $mu$ 无偏且一致，$Sigma$ 的 MLE 对 $Sigma$ 渐近无偏。]

#sol[
  $hat(mu) = overline(X)$，$hat(Sigma) = 1/n S$。由定理 3.5.4，$EE[overline(X)] = mu$，$"Cov"(overline(X)) = 1/n Sigma -> O$（$n -> infinity$），故 $hat(mu)$ 无偏且一致。由定理 3.5.8，$EE[hat(Sigma)] = (n - 1)/n Sigma -> Sigma$，故渐近无偏。
]

点估计的另一优良性质是充分性。若 $T$ 是估计标量、向量或矩阵参数 $theta$ 的统计量，且给定 $T$ 时样本值的条件分布不含 $theta$，则一旦知道 $T$ 就无法从样本获得关于 $theta$ 的更多信息；因此样本中可获得的全部信息都包含在 $T$ 中，$T$ 是 $theta$ 的充分估计量。

#defn("3.5.4", title: [估计量的充分性])[
  设 $theta$ 是与给定总体分布相关的标量、向量或矩阵参数，$T = T(X_1, dots, X_n)$ 是 $theta$ 的估计量，$X_1, dots, X_n$ iid 如该总体。若给定 $T$ 时样本值 $X_1, dots, X_n$ 的条件分布不含 $theta$，则称 $T$ 为 $theta$ 的充分估计量。若 $theta_1, dots, theta_k$ 是相关参数，$T_1, dots, T_r$ 是 $r$ 个统计量（$r$ 可大于、小于或等于 $k$），若给定 $T_1, dots, T_r$ 时 $X_1, dots, X_n$ 的条件分布不含 $theta_1, dots, theta_k$，则称 $T_1, dots, T_r$ 联合充分。若有几组统计量每组都充分，则使数据最大程度化简的那组称为最小充分统计量组。
]

#exmp("3.5.3")[证明 $N_p (mu, Sigma)$（$Sigma > O$）中 $mu$ 的 MLE 对 $mu$ 充分。]

#sol[
  设 $X_1, dots, X_n$ 是简单随机样本，联合密度如 (3.5.2)。因 $overline(X)$ 是 $X_1, dots, X_n$ 的函数，$(X_1, dots, X_n)$ 与 $overline(X)$ 的联合密度就是 $L$ 本身，故给定 $overline(X)$ 时条件密度为 $L/f_1 (overline(X))$，其中 $f_1 (overline(X))$ 是 $overline(X)$ 的边缘密度。由推论 3.5.1，$f_1 (overline(X))$ 为 $N_p (mu, 1/n Sigma)$。于是
  #ceq($ L/(f_1 (overline(X))) = 1/((2 pi)^(n(p-1)/2) n^(p/2) |Sigma|^((n-1)/2)) e^(-1/2 tr(Sigma^(-1) S)), $)
  不含 $mu$，故 $hat(mu)$ 对 $mu$ 充分。
]

#note("3.5.1")[也可证明 $hat(mu) = overline(X)$ 与 $hat(Sigma) = 1/n S$ 对 $N_p (mu, Sigma)$（$Sigma > O$）中的 $mu, Sigma$ 联合充分；此结果需要 $S$ 的密度，将在第 5 章讨论。]

点估计的另一性质是相对效率。若 $g(theta)$ 是 $theta$ 的函数，$T = T(x_1, dots, x_n)$ 是 $g(theta)$ 的估计量，则 $EE|T - g(theta)|^2$ 是 $T$ 与 $g(theta)$ 之间的数学距离平方。距离越小估计越有效。若 $EE[T] = g(theta)$，则 $T$ 无偏，此时 $EE|T - g(theta)|^2 = "Var"(T)$。在无偏估计类中寻找方差最小者。

#defn("3.5.5", title: [估计量的相对效率])[
  若 $T_1, T_2$ 是同一函数 $g(theta)$ 的两个估计量，且 $EE[|T_1 - g(theta)|^2] < EE[|T_2 - g(theta)|^2]$，则称 $T_1$ 对估计 $g(theta)$ 相对更有效。若 $T_1, T_2$ 对 $g(theta)$ 无偏，则准则变为 $"Var"(T_1) < "Var"(T_2)$。
]

设 $u$ 是 $g(theta)$ 的无偏估计量，$T$ 是 $theta$ 的充分统计量。记给定 $T$ 时 $u$ 的条件期望为 $h(T) = EE[u | T]$。对任意两个有联合密度/概率函数的实标量随机变量 $x, y$，
#eqn("3.5.9", $ EE[y] = EE[EE(y | x)], quad (3.5.10) quad "Var"(y) = "Var"(EE[y | x]) + EE["Var"(y | x)] $)
（只要期望存在）。由 (3.5.9)，$g(theta) = EE[u] = EE[EE(u | T)] = EE[h(T)] => EE[h(T)] = g(theta)$。于是
#eqn("3.5.12", $ "Var"(u) &= EE[u - g(theta)]^2 \
    &= "Var"(EE[u | T]) + EE["Var"(u | T)] \
    &= "Var"(h(T)) + delta, quad delta >= 0 \
    &=> "Var"(u) >= "Var"(h(T)), $)
即若 $T$ 是 $theta$ 的充分统计量，则 $h(T) = EE[u | T]$（$u$ 为 $g(theta)$ 的任一候选无偏估计）的方差小于或等于 $g(theta)$ 的任一此类估计的方差。因此寻找最小方差估计时应限于 $h(T)$ 类。此不等式即 Rao–Blackwell 定理。

由 (3.5.6)，$EE[partial/(partial theta) ln L] = integral_X (partial/(partial theta) ln L) L d X = 0$。再对 $theta$ 求导一次，得
#ceq($ 0 = integral_X (partial^2)/(partial theta^2) ln L L d X + integral_X (partial/(partial theta) ln L)^2 L d X => integral_X (partial^2)/(partial theta^2) ln L L d X = -integral_X (partial/(partial theta) ln L)^2 L d X, $)
故
#eqn("3.5.13", $ EE[(partial/(partial theta) ln L)^2] &= "Var"(partial/(partial theta) ln L) \
    &= -EE[(partial^2)/(partial theta^2) ln L] \
    &= n EE[(partial/(partial theta) ln f(x_j, theta))^2] \
    &= -n EE[(partial^2)/(partial theta^2) ln f(x_j, theta)]. $)
设 $T$ 是标量参数 $theta$ 的任一估计量。若 $T$ 无偏，$EE[T] = theta$；否则记 $EE[T] = theta + b(theta)$，$b(theta)$ 称为偏差。对 $integral_X T L d X = theta + b(theta)$ 两边关于 $theta$ 求导：$1 + b'(theta) = integral_X T (partial L)/(partial theta) d X = EE[T (partial/(partial theta) ln L)] = "Cov"(T, partial/(partial theta) ln L)$（因 $EE[partial/(partial theta) ln L] = 0$）。于是由 Cauchy–Schwarz 不等式
#eqn("3.5.14", $ ["Cov"(T, partial/(partial theta) ln L)]^2 &= [1 + b'(theta)]^2 <= "Var"(T) "Var"(partial/(partial theta) ln L) \
    &=> "Var"(T) >= ([1 + b'(theta)]^2)/("Var"(partial/(partial theta) ln L)) \
    &= ([1 + b'(theta)]^2)/(n "Var"(partial/(partial theta) ln f(x_j, theta))) \
    &= ([1 + b'(theta)]^2)/(n EE[(partial/(partial theta) ln f(x_j, theta))^2]), $)
这是任一估计量方差的下界，即 Cramér–Rao 不等式。当 $T$ 无偏时 $b'(theta) = 0$，于是
#eqn("3.5.15", $ "Var"(T) >= 1/(I_n (theta)) = 1/(n I_1 (theta)), $)
其中
#eqn("3.5.16", $ I_n (theta) &= "Var"(partial/(partial theta) ln L) \
    &= EE[(partial/(partial theta) ln L)^2] \
    &= n EE[(partial/(partial theta) ln f(x_j, theta))^2] \
    &= -EE[(partial^2)/(partial theta^2) ln L] \
    &= -n EE[(partial^2)/(partial theta^2) ln f(x_j, theta)] \
    &= n I_1 (theta) $)
称为关于 $theta$ 的 Fisher 信息（来自容量 $n$ 的样本），$I_1 (theta)$ 为单次观测（容量 1 样本）的 Fisher 信息。注意 Fisher 信息不同于信息论中的信息（信息论的若干方面见 Mathai 与 Rathie (1975)）。

*MLE 的渐近效率与渐近正态性*　似然方程给出 $0 = partial/(partial theta) ln L(X, theta)|_(theta = hat(theta))$。在真参数值 $theta_o$ 邻域展开：
#ceq($ 0 = partial/(partial theta) ln L(X, theta)|_(theta = theta_o) + (hat(theta) - theta_o) (partial^2)/(partial theta^2) ln L(X, theta)|_(theta = theta_o) + ((hat(theta) - theta_o)^2)/2 (partial^3)/(partial theta^3) ln L(X, theta)|_(theta = theta_1), quad "(ii)" $)
其中 $|hat(theta) - theta_1| < |hat(theta) - theta_o|$。乘以 $sqrt(n)$ 并整理得
#ceq($ sqrt(n)(hat(theta) - theta_o) = (-1/sqrt(n) partial/(partial theta) ln L(X, theta)|_(theta = theta_o))/(1/n (partial^2)/(partial theta^2) ln L(X, theta)|_(theta = theta_o) + 1/(2 n) (hat(theta) - theta_o) (partial^3)/(partial theta^3) ln L(X, theta)|_(theta = theta_1)). quad "(iii)" $)
当 $n -> infinity$ 时 $hat(theta) -> theta_o$，"(iii)" 分母第二项趋于零（三阶导数有界），而第一项为
#ceq($ 1/n (partial^2)/(partial theta^2) ln L(X, theta)|_(theta = theta_o) &= 1/n sum_(j=1)^n (partial^2)/(partial theta^2) ln f(x_j, theta)|_(theta = theta_o) - > EE[(partial^2)/(partial theta^2) ln f(x_j, theta)] \
    &= -I_1 (theta)|_(theta_o) \
    &= -"Var"(partial/(partial theta) ln f(x_j, theta))|_(theta = theta_o), $)
其中 $I_1 (theta)|_(theta = theta_o) = "Var"(partial/(partial theta) ln f(x_j, theta))|_(theta = theta_o)$ 是信息界。于是 $1/n (partial^2)/(partial theta^2) ln L(X, theta)|_(theta = theta_o) -> -I_1 (theta_o)$，且
#ceq($ sqrt(I_1 (theta_o)) sqrt(n)(hat(theta) - theta_o) approx 1/sqrt(I_1 (theta_o)) 1/sqrt(n) sum_(j=1)^n partial/(partial theta) ln f(x_j, theta)|_(theta = theta_o), quad "(v)" $)
其中 $partial/(partial theta) ln f(x_j, theta)$ 期望为 0、方差为 $I_1 (theta_o)$，且 $f(x_j, theta)$（$j = 1, dots, n$）iid。由 2.6 节中心极限定理，
#eqn("3.5.17", $ 1/(sqrt(I_1 (theta_o)) sqrt(n)) sum_(j=1}^n partial/(partial theta) ln f(x_j, theta)|_(theta = theta_o) -> N_1 (0, 1) quad (n -> infinity), $)
其中 $N_1 (0, 1)$ 为单变量标准正态。因 $I_1 (theta_o)$ 不含 $n$，可写为
#eqn("3.5.18", $ sqrt(I_1 (theta_o)) sqrt(n)(hat(theta) - theta_o) -> N_1 (0, 1) quad (n -> infinity), $) 或
#eqn("3.5.19", $ sqrt(n)(hat(theta) - theta_o) -> N_1 (0, 1/I_1 (theta_o)). $)
因此 MLE $hat(theta)$ 渐近无偏、一致且渐近正态。

#exmp("3.5.4")[证明实标量指数总体中参数 $theta$ 的 MLE 无偏、一致、有效且渐近正态如 (3.5.18)。]

#sol[
  $f(x_j, theta) = 1/theta e^(-x_j/theta)$，$0 <= x_j < infinity$，$theta > 0$，$L = 1/theta^n e^(-1/theta sum_(j=1)^n x_j)$。指数总体中 $EE[x_j] = theta$，$"Var"(x_j) = theta^2$，MLE 为 $hat(theta) = overline(x)$，$"Var"(hat(theta)) = theta^2/n -> 0$（$n -> infinity$），故 $hat(theta)$ 无偏且一致。又 $ln f(x_j, theta) = -ln theta - x_j/theta$，则 $-EE[(partial^2)/(partial theta^2) ln f(x_j, theta)] = -EE[-1/theta^2 + 2 x_j/theta^3] = 1/theta^2 = 1/"Var"(x_j)$。因此信息界达到，$hat(theta)$ 是最小方差无偏（最有效）。令真值为 $theta_o$，由中心极限定理 $(overline(x) - theta_o)/sqrt("Var"(overline(x))) = sqrt(n)(hat(theta) - theta_o)/theta_o -> N_1 (0, 1)$，渐近正态性也成立。$hat(theta)$ 是否对 $theta$ 充分？考虑样本和 $u = x_1 + dots.c + x_n$，若 $u$ 充分则 $hat(theta) = overline(x)$ 也充分。$M_u (t) = product_(j=1)^n (1 - theta t)^(-1) = (1 - theta t)^(-n)$，$1 - theta t > 0$，故 $u ~ "gamma"(alpha = n, beta = theta)$，密度 $f_1 (u) = (theta^(-n))/(Gamma(n)) u^(n-1) e^(-u/theta)$。而联合密度 $L = theta^(-n) e^(-(x_1 + dots.c + x_n)/theta)$。于是给定 $hat(theta) = overline(x)$ 时条件密度 $L/f_1 (u) = Gamma(n)/u^(n-1)$，不含 $theta$，故 $hat(theta)$ 充分。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.5.5　$p$ 元情形的若干极限性质]

现考虑中心极限定理的 $p$ 元推广。设 $p times 1$ 实向量 $X_1, dots, X_n$ iid，公共均值向量 $mu$、公共协方差矩阵 $Sigma > O$，即 $EE(X_j) = mu$，$"Cov"(X_j) = Sigma > O$。令 $Y_j = Sigma^(-1/2) X_j$，则 $EE[Y_j] = Sigma^(-1/2) mu$，$"Cov"(Y_j) = I$。设 $overline(X) = 1/n (X_1 + dots.c + X_n)$，$overline(Y) = Sigma^(-1/2) overline(X)$。令
#eqn("3.5.20", $ U = sqrt(n) Sigma^(-1/2)(overline(X) - mu), $)
则：

#thm("3.5.10")[设 $p times 1$ 向量 $U$ 如 (3.5.20) 定义，则当 $n -> infinity$ 时 $U -> N_p (O, I)$。]

#proof[
  设 $L = (a_1, dots, a_p)'$ 为任意常向量，$L' L = 1$。则 $L' X_j$（$j = 1, dots, n$）iid，公共均值 $L' mu$、公共方差 $"Var"(L' X_j) = L' Sigma L$。令 $Y_j = Sigma^(-1/2) X_j$，$u_j = L' Y_j = L' Sigma^(-1/2) X_j$，则 $u_j$ 的公共均值为 $L' Sigma^(-1/2) mu$，公共方差为 $"Var"(u_j) = L' Sigma^(-1/2) Sigma Sigma^(-1/2) L = L' L = 1$。注意 $overline(u) = L' overline(Y) = L' Sigma^(-1/2) overline(X)$，$"Var"(overline(u)) = 1/n L' L = 1/n$。由单变量中心极限定理，$sqrt(n) L' Sigma^(-1/2)(overline(X) - mu) -> N_1 (0, 1)$。若对某个 $p$ 元向量 $W$，任意 $L$ 的 $L' W$ 都是单变量正态，则由多元正态分布的一个刻画，$W$ 是 $p$ 元正态向量。故 $U = sqrt(n) Sigma^(-1/2)(overline(X) - mu) -> N_p (O, I)$（$n -> infinity$）。证毕。
]

复域中有平行结果：设 $tilde(X)_j$（$j = 1, dots, n$）iid 来自某复总体，均值 $tilde(mu)$、Hermitian 正定协方差矩阵 $Sigma = Sigma^* > O$，$overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$，则
#eqn("3.5a.5", $ sqrt(n) Sigma^(-1/2)(overline(tilde(X)) - tilde(mu)) -> tilde(N)_p (O, I) quad (n -> infinity). $)

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.5]

#numlist((
  [利用 mgf 或其他方法证明：实 $p$ 元 Gaussian 情形 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$ 的样本均值 $overline(X) = 1/n (X_1 + dots.c + X_n)$ 仍为 Gaussian 分布，参数为 $mu$ 与 $1/n Sigma$。],
  [设 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$ 且 iid，$X = (X_1, dots, X_n)$ 为 $p times n$ 样本矩阵。推导 (1) $tr(Sigma^(-1)(X - M)(X - M)')$（$M = (mu, dots, mu)$ 的所有列均为 $mu$）；(2) $tr(X' X)$ 的密度。两种情形都给出包括非中心参数在内的密度。],
  [设 $p times 1$ 实向量 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$ 且 iid，$X = (X_1, dots, X_n)$ 为 $p times n$ 样本矩阵。推导 $tr[(X - overline(X))(X - overline(X))']$ 的密度，其中 $overline(X) = (overline(X), dots, overline(X))$ 为每列均为 $overline(X)$ 的 $p times n$ 矩阵。],
  [对 $p$ 元复 Gaussian 情形重做习题 3.5.1。],
  [对复 Gaussian 情形重做习题 3.5.2，并显式写出密度。],
  [考虑实二元正态密度，参数为 $mu_1, mu_2, sigma_1^2, sigma_2^2, rho$。显式写出密度。考虑来自该总体的容量 $n$ 简单随机样本 $X_1, dots, X_n$（$X_j$ 为 $2 times 1$），用 (1) 直接计算；(2) 一般公式，求这五个参数的 MLE。],
  [在习题 3.5.6 中，若以下为来自该二元正态总体的观测样本，求五个参数的最大似然估计：$(0, -1), (1, 1), (-1, 2), (1, 5), (0, 7), (4, 2)$。],
  [若总体为复域二元正态，重做习题 3.5.6。],
  [若以下为来自习题 3.5.8 中复二元正态总体的观测样本，重做习题 3.5.7：$(1+2i, i), (1, 1), (3i, 1-i), (2-i, i), (2, 1)$。],
  [设 $p times 1$ 实向量 $X_1 ~ N_p (O, I)$。考虑二次型 $u_1 = X_1' A_1 X_1$，$u_2 = X_1' A_2 X_1$。设 $A_j = A_j^2$（$j = 1, 2$）且 $A_1 + A_2 = I$。$u_1, u_2$ 的卡方性与独立性如何？证明你的断言。],
  [设 $X_1 ~ N_p (O, I)$。令 $u_j = X_1' A_j X_1$，$A_j = A_j^2$，$j = 1, dots, k$，$A_1 + dots.c + A_k = I$。$u_j$ 的卡方性与独立性如何？证明你的断言。],
  [对复情形重做习题 3.5.11。],
  [设 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$ 且 iid，$overline(X) = 1/n (X_1 + dots.c + X_n)$。证明 $overline(X)$ 密度指数中除去 $-1/2$ 的部分，即 $n(overline(X) - mu)' Sigma^(-1)(overline(X) - mu) ~ chi_p^2$。推导 $tr(overline(X)' Sigma^(-1) overline(X))$ 的密度。],
  [设 $Q = n(overline(X) - mu)' Sigma^(-1)(overline(X) - mu)$ 如习题 3.5.13。对给定 $alpha$，考虑概率陈述 $P r{Q >= b} = alpha$，证明 $b = chi_(p, alpha)^2$，其中 $P r{chi_p^2 >= chi_(p, alpha)^2} = alpha$。],
  [设 $Q_1 = n(overline(X) - mu_o)' Sigma^(-1)(overline(X) - mu_o)$，其中 $overline(X), Sigma, mu$ 如习题 3.5.14。若 $mu_o != mu$，证明 $Q_1 ~ chi_p^2 (lambda)$，非中心参数 $lambda = 1/2 (mu - mu_o)' Sigma^(-1)(mu - mu_o)$。],
))

#heading(level: 2, outlined: true, bookmarked: true)[3.6　椭球等高分布：实情形]

设 $X$ 是由不同实标量变量 $x_1, dots, x_p$ 组成的实 $p times 1$ 向量。对某个 $p times 1$ 参数向量 $B$ 与 $p times p$ 正定常矩阵 $A > O$，考虑正定二次型 $(X - B)' A(X - B)$。这一二次型出现在实 $p$ 元 Gaussian 密度的指数中，此时 $B = mu$ 为均值向量，$A = Sigma^(-1)$（$Sigma$ 为正定协方差矩阵）。设 $g(dot) >= 0$ 为非负函数，使 $|A|^(1/2) g((X - B)' A(X - B)) >= 0$ 且
#eqn("3.6.1", $ integral_X |A|^(1/2) g((X - B)' A(X - B)) d X = 1, $)
故 $|A|^(1/2) g((X - B)' A(X - B))$ 是统计密度，称为椭球等高密度。

#heading(level: 3, outlined: true, bookmarked: true)[3.6.1　椭球等高分布的若干性质]

令 $Y = A^(1/2)(X - B)$。由定理 1.6.1，$d X = |A|^(-1/2) d Y$；由 (3.6.1)，
#eqn("3.6.2", $ integral_Y g(Y' Y) d Y = 1, $)
其中 $Y' Y = y_1^2 + y_2^2 + dots.c + y_p^2$，$Y' = (y_1, dots, y_p)$。可通过一般极坐标变换进一步化简 (3.6.2)：
#eqn("3.6.3", $ y_1 &= r sin theta_1, quad y_2 \
    &= r cos theta_1 sin theta_2, quad y_3 \
    &= r cos theta_1 cos theta_2 sin theta_3, quad dots.c, quad y_(p-2) \
    &= r cos theta_1 dots.c cos theta_(p-3) sin theta_(p-2), quad y_(p-1) \
    &= r cos theta_1 dots.c cos theta_(p-2) sin theta_(p-1), quad y_p \
    &= r cos theta_1 dots.c cos theta_(p-1), $)
其中 $-pi/2 < theta_j <= pi/2$（$j = 1, dots, p - 2$），$-pi < theta_(p-1) <= pi$，$0 <= r < infinity$。于是
#eqn("3.6.4", $ d y_1 ∧ dots.c ∧ d y_p = r^(p-1) (cos theta_1)^(p-1) dots.c (cos theta_(p-1)) d r ∧ d theta_1 ∧ dots.c ∧ d theta_(p-1). $)
且 $y_1^2 + dots.c + y_p^2 = r^2$。由 (3.6.3)、(3.6.4) 可见 $r, theta_1, dots, theta_(p-1)$ 相互独立分布。把含 $theta_i$ 的因子从 (3.6.4) 中分离并规范化，得
#ceq($ integral_(-pi/2)^(pi/2) (cos theta_i)^(p-i-1) d theta_i = 1 => 2 integral_0^(pi/2) (cos theta_i)^(p-i-1) d theta_i = 1. quad "(i)" $)
令 $u = sin theta_i$，则 $d u = cos theta_i d theta_i$，得 $2 integral_0^1 (1 - u^2)^((p-i)/2 - 1) d u = 1$；再令 $v = u^2$，得
#ceq($ integral_0^1 v^(1/2 - 1)(1 - v)^((p-i)/2 - 1) d v = (Gamma(1/2) Gamma((p-i)/2))/(Gamma((p-i+1)/2)). quad "(ii)" $)
故 $theta_j$ 的密度为
#eqn("3.6.5", $ f_j (theta_j) = (Gamma((p-j+1)/2))/(Gamma(1/2) Gamma((p-j)/2)) (cos theta_j)^(p-j-1), quad -pi/2 < theta_j <= pi/2, $)
其他地方为零，$j = 1, dots, p - 2$，且
#ceq($ f_(p-1)(theta_(p-1)) = 1/(2 pi), quad -pi < theta_(p-1) <= pi, quad "(iii)" $)
其他处为零。将 "(ii)" 与 "(iii)" 的 $p - 2$ 项相乘，关于 $theta_j$ 的总积分为
#eqn("3.6.6", $ product_(j=1)^(p-2) integral_(-pi/2)^(pi/2) (cos theta_j)^(p-j-1) d theta_j integral_(-pi)^pi d theta_(p-1) = (2 pi^(p/2))/(Gamma(p/2)). $)
(3.6.6) 中除 $2$ 外的表达式也可通过变换 $s = Y' Y$ 并用定理 4.2.3 把 $d s$ 用 $d Y$ 表示而得到。

#heading(level: 3, outlined: true, bookmarked: true)[3.6.2　$u = r^2$ 的密度]

由 (3.6.2)、(3.6.3)，
#eqn("3.6.7", $ (2 pi^(p/2))/(Gamma(p/2)) integral_0^infinity r^(p-1) g(r^2) d r = 1, $)
即 $2 integral_0^infinity r^(p-1) g(r^2) d r = Gamma(p/2)/pi^(p/2)$。令 $u = r^2$，则 $integral_0^infinity u^(p/2 - 1) g(u) d u = Gamma(p/2)/pi^(p/2)$。于是 $r$ 的密度为
#eqn("3.6.8", $ f_r (r) = (2 pi^(p/2))/(Gamma(p/2)) r^(p-1) g(r^2), quad 0 <= r < infinity, $)
其他处为零；$u = r^2$ 的密度为
#eqn("3.6.9", $ f_u (u) = pi^(p/2)/(Gamma(p/2)) u^(p/2 - 1) g(u), quad 0 <= u < infinity, $)
其他处为零。由 (3.6.2) 可见 $y_1, dots, y_p$ 同分布。

#thm("3.6.1")[若在 (3.6.3) 的变换中 $y_j = r u_j$，$j = 1, dots, p$，则 $EE[u_j^2] = 1/p$，$j = 1, dots, p$，且 $u_1, dots, u_p$ 均匀分布。]

#proof[由 (3.6.3)，$y_j = r u_j$。注意 $u_1^2 + dots.c + u_p^2 = 1$，且 $u_1, dots, u_p$ 同分布，故 $EE[u_1^2] + dots.c + EE[u_p^2] = 1 => EE[u_j^2] = 1/p$。]

#thm("3.6.2")[考虑 (3.6.2) 中的 $y_j$。若 $g(u)$ 与 $p$ 无关且 $EE[u] < infinity$，则 $EE[y_j^2] = 1/(2 pi)$；否则 $EE[y_j^2] = 1/p EE[u]$（只要 $EE[u]$ 存在）。]

#proof[
  因 $r$ 与 $u_j$ 独立，由定理 3.6.1 $EE[u_j^2] = 1/p$，故 $EE[y_j^2] = EE[r^2] EE[u_j^2] = 1/p EE[r^2] = 1/p EE[u]$。由 (3.6.9)，$EE[u] = pi^(p/2)/(Gamma(p/2)) integral_0^infinity u^(p/2) g(u) d u$。若 $g(u)$ 与 $p$ 无关，可把 $p/2$ 看作参数，并设上述积分收敛，则 $EE[y_j^2] = 1/p EE[u] = 1/p (pi^(p/2) Gamma(p/2 + 1))/(Gamma(p/2) pi^(p/2)) = 1/(2 pi)$；否则 $EE[y_j^2] = 1/p EE[u]$（只要 $EE[u] < infinity$）。
]

#heading(level: 3, outlined: true, bookmarked: true)[3.6.3　均值向量与协方差矩阵]

由 (3.6.1)，$EE[X] = |A|^(1/2) integral_X X g((X - B)' A(X - B)) d X$。注意 $EE[X] = B + EE[X - B] = B + |A|^(1/2) integral_X (X - B) g((X - B)' A(X - B)) d X$。令 $Y = A^(1/2)(X - B)$，则 $EE[X] = B + integral_Y Y g(Y' Y) d Y$，$-infinity < y_j < infinity$。但 $Y' Y$ 为偶而 $Y$ 各元素为奇线性，故积分存在时为零，于是 $EE[X] = B equiv mu$。令 $V = "Cov"(X)$，则
#eqn("3.6.11", $ V = EE[(X - mu)(X - mu)'] = A^(-1/2) [integral_Y (Y Y') g(Y' Y) d Y] A^(-1/2). $)
由于非对角元素 $y_i y_j$（$i != j$）为奇函数而 $g(Y' Y)$ 为偶，二阶矩存在时非对角积分为零，故 $V = EE[Y Y']$。已由 (3.6.10) 得 $EE[y_j^2] = 1/(2 pi)$（$g(u)$ 与 $p$ 无关且 $EE[u]$ 存在时）；若 $g(u)$ 依赖 $p$，则每个对角元素积分给出 $1/p EE[r^2]$。因此
#eqn("3.6.12", $ "Cov"(X) = V = 1/(2 pi) A^(-1) quad "或" quad V = 1/p EE[r^2] A^(-1). $)

#thm("3.6.3")[当 $X$ 具有 (3.6.1) 定义的 $p$ 元椭球等高分布时，$EE[X] = B$，且协方差矩阵 $Sigma$ 满足 $Sigma = 1/p EE[r^2] A^(-1)$，其中 $A$ 是 (3.6.1) 的参数矩阵，$u = r^2$，$r$ 由变换 (3.6.3) 定义。]

#heading(level: 3, outlined: true, bookmarked: true)[3.6.4　边缘分布与条件分布]

考虑密度
#eqn("3.6.13", $ f(X) = |A|^(1/2) g((X - mu)' A(X - mu)), quad A > O, quad -infinity < x_j < infinity, -infinity < mu_j < infinity, $)
其中 $X' = (x_1, dots, x_p)$，$mu' = (mu_1, dots, mu_p)$，$A = (a_(i j)) > O$。分块 $X = mat(X_1; X_2)$，$mu = mat(mu^((1)); mu^((2)))$，$A = mat(A_11, A_12; A_21, A_22)$，其中 $X_1, mu^((1))$ 为 $p_1 times 1$，$X_2, mu^((2))$ 为 $p_2 times 1$，$A_11$ 为 $p_1 times p_1$，$A_22$ 为 $p_2 times p_2$，$p_1 + p_2 = p$。则
#ceq($ (X - mu)' A(X - mu) &= (X_1 - mu^((1)))' A_11 (X_1 - mu^((1))) + 2(X_2 - mu^((2)))' A_21 (X_1 - mu^((1))) \
    &quad + (X_2 - mu^((2)))' A_22 (X_2 - mu^((2))) \
    &= (X_1 - mu^((1)))' [A_11 - A_12 A_22^(-1) A_21](X_1 - mu^((1))) + (X_2 - mu^((2)) + C)' A_22 (X_2 - mu^((2)) + C), $)
$C = A_22^(-1) A_21 (X_1 - mu^((1)))$。为得 $X_1$ 的边缘密度，从 $f(X)$ 中对 $X_2$ 积分。令 $A_22^(1/2)(X_2 - mu^((2)) + C) = Y_2$，则 $d Y_2 = |A_22|^(1/2) d X_2$，得
#ceq($ g_1 (X_1) = |A|^(1/2) |A_22|^(-1/2) integral_(Y_2) g((X_1 - mu^((1)))'[A_11 - A_12 A_22^(-1) A_21](X_1 - mu^((1))) + Y_2' Y_2) d Y_2. $)
由分块矩阵结果 $|A| = |A_22| |A_11 - A_12 A_22^(-1) A_21|$，故 $|A|^(1/2)|A_22|^(-1/2) = |A_11 - A_12 A_22^(-1) A_21|^(1/2)$。已知协方差矩阵 $Sigma$ 是 $A$ 的常数倍，且 $(Sigma^((11)))^(-1) = Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21$ 是 $A_11 - A_12 A_22^(-1) A_21$ 的常数倍。若 $Y_2' Y_2 = s_2$，则由定理 4.2.3，
#eqn("3.6.14", $ d Y_2 = pi^(p_2/2)/(Gamma(p_2/2)) s_2^(p_2/2 - 1) g(s_2 + u_1) d s_2, $)
其中 $u_1 = (X_1 - mu^((1)))'[A_11 - A_12 A_22^(-1) A_21](X_1 - mu^((1)))$。注意 (3.6.14) 是椭球等高的，即 $X_1$ 具有椭球等高分布。类似地 $X_2$ 具有椭球等高分布。令 $Y_11 = (A_11 - A_12 A_22^(-1) A_21)^(1/2)(X_1 - mu^((1)))$，则 $Y_11$ 球对称，密度为
#eqn("3.6.15", $ g_1 (Y_11) = pi^(p_2/2)/(Gamma(p_2/2)) integral_(s_2 > 0) s_2^(p_2/2 - 1) g(s_2 + Y_11' Y_11) d s_2. $)
类似论证得 $X_2$ 的边缘密度与 $Y_22$ 的密度：
#eqn("3.6.16", $ &g_2 (X_2) \
    &= |A_22 \
    &quad - A_21 A_11^(-1) A_12|^(1/2) pi^(p_1/2)/(Gamma(p_1/2)) integral_(s_1 > 0) s_1^(p_1/2 - 1) g(s_1 + (X_2 - mu^((2)))'[A_22 - A_21 A_11^(-1) A_12](X_2 - mu^((2)))) d s_1, \
    &quad g_22 (Y_22) \
    &= pi^(p_1/2)/(Gamma(p_1/2)) integral_(s_1 > 0) s_1^(p_1/2 - 1) g(s_1 + Y_22' Y_22) d s_1. $)
（上式中指数应为 $(p_1)/2 - 1$。）

#heading(level: 3, outlined: true, bookmarked: true)[3.6.5　椭球等高分布的特征函数]

设 $T$ 为 $p times 1$ 参数向量，$T' = (t_1, dots, t_p)$，$T' X = t_1 x_1 + dots.c + t_p x_p$。则 $X$ 的特征函数为
#eqn("3.6.17", $ phi_X (T) = EE[e^(i T' X)] = integral_X e^(i T' X) |A|^(1/2) g((X - mu)' A(X - mu)) d X, quad i = sqrt(-1). $)
写 $X = X - mu + mu$ 并作变换 $Y = A^(1/2)(X - mu)$，则
#eqn("3.6.18", $ phi_X (T) = e^(i T' mu) integral_Y e^(i T' A^(-1/2) Y) g(Y' Y) d Y. $)
由于 $g(Y' Y)$ 在标准正交变换 $Z = P Y$（$P P' = I$，$P' P = I$）下不变（$Z' Z = Y' Y$），故 $g(Y' Y) = g(Z' Z)$，于是对一切 $P$，
#eqn("3.6.19", $ phi_X (T) = e^(i T' mu) integral_Z e^(i T' A^(-1/2) P Z) g(Z' Z) d Z. $)
这意味着 (3.6.19) 中积分是 $(T' A^(-1/2))(T' A^(-1/2))' = T' A^(-1) T$ 的函数，记为 $psi(T' A^(-1) T)$，从而
#eqn("3.6.20", $ phi_X (T) = e^(i T' mu) psi(T' A^(-1) T), $)
其中 $A^(-1)$ 与 $X$ 的协方差矩阵 $Sigma$ 成比例，且 $partial/(partial T) phi_X (T)|_(T = O) = i mu => EE(X) = mu$。考虑 $phi_(X - mu)(T)$，有 $partial/(partial T) psi(T' A^(-1) T) = psi'(T' A^(-1) T) 2 A^(-1) T$，$partial/(partial T') psi(T' A^(-1) T) = psi'(T' A^(-1) T) 2 T' A^(-1)$，于是
#ceq($ partial/(partial T) partial/(partial T') psi(T' A^(-1) T)|_(T = O) = 2 A^(-1) $)
（假定 $psi'(T' A^(-1) T)|_(T = O) = 1$ 及相应条件，$psi'(u) = d/(d u) psi(u)$，$psi''(u)$ 为二阶导数）。同样程序可通过反复把 $partial/(partial T) partial/(partial T')$ 型向量导数作用于 $phi_X (T)$ 并在 $T = O$ 处求值，得到高阶矩 $EE[dot.c X X' X X' dot.c]$；高阶中心矩通过把算子作用于 $psi(T' A^(-1) T)$ 得到。个别变量的高阶矩如 $EE[x_j^k]$ 则对 $t_j$ 求 $k$ 次偏导得到。因此对椭球等高分布可得到与 $p$ 元 Gaussian 分布平行的结果；后续各章不再深入讨论椭球等高分布。

#heading(level: 3, outlined: true, bookmarked: true)[习题 3.6]

#numlist((
  [设 $x_1, dots, x_k$ 是独立分布的实标量随机变量，密度为 $f_j (x_j)$，$j = 1, dots, k$。若联合密度形如 $f_1 (x_1) dots.c f_k (x_k) = g(x_1^2 + dots.c + x_k^2)$（$g$ 为某可微函数），证明 $x_1, dots, x_k$ 同分布且为 Gaussian 随机变量。],
  [设实标量随机变量 $x_1, dots, x_k$ 的联合密度使 $f(x_1, dots, x_k) = c$（当 $x_1^2 + dots.c + x_k^2 <= r^2$，$r > 0$ 时），证明 (1) $(x_1, dots, x_k)$ 在 $k$ 维球体体积上均匀分布；(2) $EE[x_j] = 0$，$"Cov"(x_i, x_j) = 0$（$i != j$）；(3) $x_1, dots, x_k$ 不独立分布。],
  [设 (3.6.1) 中 $u = (X - B)' A(X - B)$，$A > O$ 为 $p times p$ 矩阵。令 $g(u) = c_1 (1 - a u)^rho$，$a > 0$，$1 - a u > 0$，$c_1$ 为适当常数。若 $|A|^(1/2) g(u)$ 为密度，证明 (1) 该密度是椭球等高的；(2) 计算其规范化常数并说明参数条件。],
  [对 $g(u) = c_2 (1 + a u)^(-rho)$（$c_2$ 适当）解习题 3.6.3。],
  [对 $g(u) = c_3 u^(gamma - 1)(1 - a u)^(beta - 1)$（$a > 0$，$1 - a u > 0$，$c_3$ 适当）解习题 3.6.3。],
  [对 $g(u) = c_4 u^(gamma - 1) e^(-a u)$（$a > 0$，$c_4$ 适当）解习题 3.6.3。],
  [对 $g(u) = c_5 u^(gamma - 1)(1 + a u)^(-(rho + gamma))$（$a > 0$，$c_5$ 适当）解习题 3.6.3。],
  [利用一般极坐标变换解习题 3.6.3—3.6.7。],
  [设 $s = y_1^2 + dots.c + y_p^2$（$y_j$ 为实标量随机变量），$d Y = d y_1 ∧ dots.c ∧ d y_p$，$d s$ 为 $s$ 的微分。可证明 $d Y = (pi^(p/2))/(Gamma(p/2)) s^(p/2 - 1) d s$。利用此事实解习题 3.6.3—3.6.7。],
  [若 $A = mat(3, 2; 2, 4)$，取任意 $b = EE[X] = mu$，在 (3.6.1) 中显式写出椭球等高密度，若 (1) $g(u) = (a - c u)^alpha$，$a > 0, c > 0, a - c u > 0$；(2) $g(u) = (a + c u)^(-beta)$，$a > 0, c > 0$，并说明 $alpha, beta$ 的条件。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(2)[A. M. Mathai and Hans J. Haubold (2017): *Probability and Statistics: A Course for Physicists and Engineers*, De Gruyter, Germany.]
  #refitem(3)[A. M. Mathai and P. N. Rathie (1975): *Basic Concepts and Information Theory and Statistics: Axiomatic Foundations and Applications*, Wiley Halsted, New York.]
  #refitem(4)[A. M. Mathai and Serge B. Provost (1992): *Quadratic Forms in Random Variables: Theory and Applications*, Marcel Dekker, New York.]
]
