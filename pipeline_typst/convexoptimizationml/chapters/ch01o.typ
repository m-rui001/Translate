#import "../template.typ": *
#import "../figures/cetzfigs.typ": *

#pset(4)

#prob("4.1", "KKT 矩阵的可逆性")[考虑等式约束最小二乘问题：]
#eqn("1.229", $ min norm(A x - b)^2 : quad C x - e = 0 $)
#pit([], [其中 $A in RR^(m times d)$，$C in RR^(p times d)$。假设 $m >= d$ 且 $p <= d$。在 1.11 节中我们证明了：若])
#eqs("1.230", $ "rank"(C) = p quad "且" quad "rank" mat(delim: "[", A; C) = d, $)
#pit([], [则 KKT 矩阵 $mat(delim: "[", 2 A^T A, C^T; C, 0)$ 可逆。事实证明反过来也成立：若 KKT 矩阵可逆，则 (1.230) 成立。证明这一逆命题。])

#prob("4.2", "KKT 方程")[本题引导你直接推导我们在 1.11 节省略的公式 (1.166)。为便于说明，重述该公式：]
#eqn("1.231", $ x^* = "d-Components"( mat(delim: "[", 2 A^T A, C^T; C, 0)^(-1) mat(delim: "[", 2 A^T b; e) ) $)
#pit([], [其中 $"d-Components"(dot)$ 是取 $(dot)$ 前 $d$ 个分量的算子，$(A, C, b, e)$ 是与题 4.1 中约束最小二乘问题 (1.229) 相关联的矩阵和向量。])
#pit([], [直接推导基于我们尚未推导、但可在第 II 部分理解的最优性条件。本题中我们直接采用如下最优性条件：])
#eqs("1.232", $ nabla f(x^*)^T (x - x^*) >= 0, quad forall x : C x = e. $)
#pit([(a)], [令 $v = x - x^*$。证明条件 (1.232) 等价于：])
#eqs("1.233", $ nabla f(x^*)^T v >= 0, quad forall v : C v = 0. $)
#pit([(b)], [为记号简便，用 $w$ 代替 $nabla f(x^*)$。则条件 (1.233) 变为：])
#eqs("1.234", $ w^T v >= 0 quad forall v : C v = 0. $)
#pit([], [假设 $d = 2$，$p = 1$，$C = [1, -1]$。证明下面的事实 1：])
#nicebox("事实 1")[由 (1.234) 可推出]
#eqs("1.235", $ w^T v = 0 quad forall v : C v = 0. $)
#pit([], [提示：可以使用反证法：若 $w^T v != 0$，则存在 $v$ 使得 $w^T v < 0$ 且 $C v = 0$。])
#pit([(c)], [假设 $d = 4$，$p = 1$，$C = [1, -1, 0, 0]$。证明下面的事实 2：])
#nicebox("事实 2")[由 (1.235) 可推出]
#eqs("1.236", $ w in "range"(C^T). $)
#pit([(d)], [对任意 $(d, p, C)$ 证明事实 1。])
#pit([(e)], [对任意 $(d, p, C)$ 证明事实 2。])
#pit([(f)], [利用上述证明，证明存在 $z in RR^p$ 使得])
#eqs("1.237", $ 2 (A^T A) x^* - 2 A^T b + C^T z = 0. $)

#prob("4.3", "高斯分布")[设 $X$ 和 $Y$ 是相互独立的连续随机变量，其概率密度函数分别为 $f_X(dot)$ 和 $f_Y(dot)$。令 $Z = X + Y$。]
#pit([(a)], [用 $f_X(dot)$ 和 $f_Y(dot)$ 表示概率密度函数（pdf）$f_Z(dot)$。])
#pit([(b)], [计算 $f_Z(dot)$ 的双边 Laplace 变换，定义为 $F_Z(s) = integral_(-oo)^(+oo) e^(-s a) f_Z(a) dif a$。])
#pit([(c)], [设 $X ~ cal(N)(0, sigma_X^2)$，$Y ~ cal(N)(0, sigma_Y^2)$。计算 $f_X(dot)$ 和 $f_Z(dot)$ 的 Laplace 变换：$F_X(s)$ 和 $F_Z(s)$。])
#pit([(d)], [利用 Laplace 变换的唯一性定理（即变换是一一映射），论证 $e^((sigma^2 s^2)\/2)$ 的逆 Laplace 变换是均值为 0、方差为 $sigma^2$ 的高斯密度。])
#pit([(e)], [考虑 (c) 中的 $X$ 和 $Y$。令 $W = a X + b Y$，其中 $a, b != 0$。证明 $W$ 是高斯的。])

#prob("4.4", "基础")[]
#pit([(a)], [考虑函数 $f : RR^d -> RR$：$f(x) = norm(x)$。证明 $f$ 是凸函数。])
#pit([(b)], [证明 $F_1, F_2 ⪰ 0$ 当且仅当 $mat(delim: "[", F_1, 0; 0, F_2) ⪰ 0$。])
#pit([(c)], [设 $F_1, F_2 ⪰ 0$。证明对任意 $lambda in [0, 1]$，$lambda F_1 + (1 - lambda) F_2 ⪰ 0$。])

#prob("4.5", "线性矩阵不等式")[]
#pit([(a)], [陈述线性矩阵不等式（LMI）的定义。])
#pit([(b)], [设 $X in RR^(2 times 2)$ 对称。证明 $X ⪰ 0$ 是 LMI。])
#pit([(c)], [设 $x, c in RR^d$。证明 $mat(delim: "[", (c^T x) I, 0; 0, c^T x) ⪰ 0$ 是 LMI。])
#pit([(d)], [设 $A in RR^(2 times 2)$，$x in RR^2$。证明 $mat(delim: "[", 0, A x; x^T A^T, 0) ⪰ 0$ 是 LMI。])
#pit([(e)], [设 $A in RR^(m times d)$，$x, c in RR^d$，$b in RR^m$，$e in RR$。证明 $mat(delim: "[", (c^T x + e) I, A x - b; (A x - b)^T, c^T x + e) ⪰ 0$ 是 LMI。])
#pit([(f)], [将不等式 $norm(A x - b) <= gamma$（其中 $gamma > 0$，$x$ 为变量）表示为 LMI。])

#prob("4.6", "鲁棒 LS")[考虑 $A$ 存在一定不确定性的 LS 问题：]
#eqn("1.238", $ A = A_0 + A_1 delta $)
#pit([], [其中 $A_0, A_1 in RR^(m times d)$（$m >= d$），$delta$ 是均值为零、方差为 $sigma^2$ 的随机变量。目标函数现在是随机变量，因为它依赖于 $delta$。我们旨在最小化这种随机函数的期望，可表述为：])
#eqs("1.239", $ min_x bb(E)[norm(A x - b)^2] $)
#pit([], [其中 $b in RR^m$，期望关于 $delta$ 取。])
#pit([(a)], [证明该问题是凸的。])
#pit([(b)], [它属于哪一类问题？并将其转化为该类。])

#prob("4.7", "舒尔补引理")[]
#pit([(a)], [考虑集合：])
#eqs("1.240", $ cal(S) = \{x in RR^6 : x_6 >= 0, quad x_4 >= x_5^2/x_6, quad x_2 >= x_3^2/(x_4 - x_5^2/x_6)\}. $)
#pit([], [集合 $cal(S)$ 是凸的吗？若是，证明之；否则否定之。])
#pit([(b)], [考虑函数 $f : RR^6 -> RR$：])
#eqs("1.241", $ f(x) = x_1^2/(x_2 - x_3^2/(x_4 - x_5^2/x_6)) $)
#pit([], [其中 $x$ 定义在 (a) 中的集合 $cal(S)$ 上。$f(x)$ 关于 $x$ 是凸的吗？若是，证明之；否则否定之。])

#prob("4.8", "广义舒尔补引理")[设 $A in RR^(n times n)$，$C in RR^(m times m)$。假设 $A ⪰ 0$ 且 $C$ 对称。假设 $A$ 的特征值分解为：]
#eqn("1.242", $ A = U Sigma U^T $)
#pit([], [其中 $U in RR^(n times n)$ 是酉矩阵，即 $U^T U = I$，$Sigma := "diag"(lambda_1, ..., lambda_n)$。定义 $A$ 的伪逆为：$A^† := U Sigma^(-1) U^T$，其中 $Sigma^(-1)$ 是对角矩阵，其元素满足：])
#eqs("1.243", $ [Sigma^(-1)]_(i i) := cases(lambda_i^(-1) & "若" lambda_i != 0, 0 & "若" lambda_i = 0). $)
#pit([], [证明：])
#eqs("1.244", $ X := mat(delim: "[", A, B; B^T, C) ⪰ 0 <==> cal(S) := C - B^T A^† B ⪰ 0, quad "且" quad B v in "range"(A) quad forall v in RR^m. $)

#prob("4.9", "迹的基础")[考虑平方矩阵 $A in RR^(n times n)$。将平方矩阵的迹记为：]
#eqn("1.245", $ "trace"(A) := sum_(i=1)^n A_(i i) $)
#pit([], [其中 $A_(i i)$ 表示 $A$ 的第 $i$ 个对角元素。])
#pit([(a)], [设 $A ⪰ 0$。证明 $A$ 可以表示为])
#eqs("1.246", $ A = X X^T $)
#pit([], [其中 $X in RR^(n times n)$。])
#pit([(b)], [证明 $A A^T ⪰ 0$。])
#pit([(c)], [考虑 $A, B in RR^(n times n)$。证明对 $A ⪰ 0$ 和 $B ⪰ 0$，])
#eqs("1.247", $ "trace"(A B) >= 0. $)
#pit([(d)], [证明对 $A in RR^(n times m)$ 和 $B in RR^(m times n)$，])
#eqs("1.248", $ "trace"(A B) = "trace"(B A). $)
#pit([(e)], [证明对 $A in RR^(n times n)$，])
#eqs("1.249", $ "trace"(A) = sum_(i=1)^n lambda_i(A) $)
#pit([], [其中 $"trace"(A) := sum_(i=1)^n A_(i i)$，$lambda_i(A)$ 表示 $A$ 的第 $i$ 个特征值。])
#pit([(f)], [设 $X, Z in RR^(n times n)$ 是对称矩阵。证明])
#eqs("1.250", $ sum_(i=1)^n sum_(j=1)^n Z_(i j) X_(i j) = "trace"(Z X). $)

#prob("4.10", "一个引理")[设 $X in RR^(m times n)$，$t in RR$。证明]
#eqs("1.251", $ norm(X)_* <= t <==> exists Y in RR^(m times m), Z in RR^(n times n) : quad mat(delim: "[", Y, X; X^T, Z) ⪰ 0, quad "trace"(Y) + "trace"(Z) <= 2 t. $)
#pit([], [这里 $norm(X)_*$ 表示核范数：])
#eqs("1.252", $ norm(X)_* := sum_(i=1)^(min\{m, n\}) sigma_i(X) $)
#pit([], [其中 $sigma_i(X)$ 表示 $X$ 的第 $i$ 个奇异值。])

#prob("4.11", "矩阵补全")[设 $M in RR^(m times n)$，其中 $m >= n$。令 $Omega$ 为使 $M$ 的 $(i, j)$ 元素被揭示（观测到）的 $(i, j)$ 的集合。假设被揭示的元素为 $b_(i j)$：]
#eqn("1.253", $ M_(i j) = b_(i j), quad (i, j) in Omega. $)
#pit([], [矩阵补全问题是从已揭示的元素重建 $M$ 中未揭示的缺失元素。])
#pit([(a)], [设 $m = n = 3$，已揭示的元素为：])
#eqs("1.254", $ M = mat(delim: "[", 1, ∗, 2; ∗, 9, ∗; 2, ∗, ∗) $)
#pit([], [其中 $(∗)$ 表示缺失值。设 $"rank"(M) = 1$，即 $M$ 具有形式 $M = a x x^T$，其中 $a in RR$，$x in RR^3$。矩阵补全是否可能？若可能，执行矩阵补全以求出 $M$ 的缺失元素；若不可能，解释原因。如果 $"rank"(M) = 2$ 呢？])
#pit([(b)], [文献中已经表明，只要已揭示元素的数量足够大，就可以通过求解最小化感兴趣矩阵 $M$ 的秩的优化问题来执行矩阵补全。作为秩的替代，通常可以使用核范数：])
#eqs("1.255", $ norm(M)_* := sum_(i=1)^n sigma_i(M) $)
#pit([], [其中 $sigma_i(M)$ 表示 $M$ 的第 $i$ 个奇异值。因此基于核范数的优化问题为：])
#eqs("1.256", $ min_M norm(M)_* : quad M_(i j) = b_(i j) quad (i, j) in Omega. $)
#pit([], [设 $M ⪰ 0$。将 (1.256) 转化为 SDP。提示：可以使用你在题 4.9(e) 中证明的迹技巧。])
#pit([(c)], [再次考虑优化问题 (1.256)。现在设 $M$ 是一般矩阵，既不对称也不是半正定的。证明即使在这种情况下，(1.256) 也可以转化为 SDP。提示：可以使用题 4.10 中证明的引理。])

#prob("4.12", "SDP 松弛")[考虑我们在 1.14 节研究过的 MAXCUT 问题。见图 1.35。与边关联的权重 $w_(i j)$ 给定为：]
#eq([$ (w_(1 2), w_(1 4), w_(1 5)) = (1, 2, 6); quad (w_(2 3), w_(2 4)) = (2, 5); quad w_(3 6) = 1; quad w_(4 5) = 1.5. $])
#fig("1.35", [MAXCUT 问题：寻找一个使割最大的集合。本例中集合 $S = \{1, 3, 5\}$，关于 $S$ 的割为 $w_(5 4) + w_(1 4) + w_(3 6) + w_(1 2) + w_(3 2)$。], fig-maxcut())
#pit([], [令 $x_i$ 表示节点 $i$ 是否在集合 $S$ 中：])
#eqs("1.257", $ x_i = cases(+1, & x in S, -1, & "否则".) $)
#pit([(a)], [建立旨在寻找使割最大的集合的优化问题。推导最优值 $p^*$ 和最优解 $x^*$。可以手工或借助计算机完成。])
#pit([(b)], [建立 SDP 松弛问题，使用 CVXPY 求解（推导 $p_"SDP"^*$），并写出 CVXPY 实现脚本。$p_"SDP"^* = p^*$ 吗？])

#prob("4.13", "SOCP 和/或 SDP")[考虑优化问题：]
#eqn("1.258", $ min w^T x : quad a^T x <= b, quad forall a in RR^d : norm(a - overline(a))^2 <= t $)
#pit([], [其中 $overline(a) in RR^d$，$b in RR$，$t >= 0$。在你到目前为止学过的所有实例中，该问题属于哪一类？并将其转化为该类。])

#prob("4.14", "判断正误")[]
#pit([(a)], [考虑机会规划（CP）：])
#eqs("1.259", $ min_(x in RR^d) w^T x : quad PP(a^T x <= b) >= 1 - epsilon $)
#pit([], [其中 $w in RR^d$，$epsilon in (0, 1)$，$a$ 是均值为 $bb(E)[a] = overline(a)$、协方差矩阵为 $K = bb(E)[(a - overline(a))(a - overline(a))^T]$ 的随机向量。考虑随机变量：])
#eqs("1.260", $ Y := (a^T x - overline(a)^T x)/(sqrt(x^T K x)). $)
#pit([], [假设 $Y$ 的累积分布函数（CDF）及其反函数已知，即任意点 $Y = y$ 处的 CDF 数值（以及它们的反函数值）都已知。那么 CP 总是可以转化为 SOCP。])
#pit([(b)], [设 $A in RR^(n times n)$。则 $A$ 的特征值分解为：])
#eqs("1.261", $ A = U Sigma U^T $)
#pit([], [其中 $U in RR^(n times n)$ 是酉矩阵，$Sigma := "diag"(lambda_1, ..., lambda_n)$。])
#pit([(c)], [考虑我们在 1.14 节研究过的 MAXCUT 问题。利用提升技巧，我们将问题表述为：])
#eqs("1.262", $ p^* := max_X sum_((i,j) in E) 1/2 w_(i j)(1 - X_(i j)) : quad X_(i i) = 1, i in \{1, 2, ..., d\}, quad X ⪰ 0, quad "rank"(X) = 1 $)
#pit([], [其中 $w_(i j)$ 表示与 $(i, j) in E$ 关联的权重；$E$ 表示问题中给定图的边集；$d$ 是图中节点数。令 $p_"SDP"^*$ 为由于 SDP 松弛而得到的近似优化的最优值。则存在一个秩为 1 的矩阵 $X$ 能达到 $p_"SDP"^*$。])
#pit([(d)], [设 $F(x) in RR^(m times m)$ 是对称的且关于 $x in RR^d$ 仿射。则 $F(x) ⪰ 0$ 是线性矩阵不等式。])
#pit([(e)], [考虑我们在 1.14 节研究过的 MAXCUT 问题。利用提升技巧，我们将问题表述为：])
#eqs("1.263", $ p^* := max_X sum_((i,j) in E) 1/2 w_(i j)(1 - X_(i j)) : quad X_(i i) = 1, i in \{1, 2, ..., d\}, quad X ⪰ 0, quad "rank"(X) = 1 $)
#pit([], [其中 $w_(i j)$ 表示与 $(i, j) in E$ 关联的权重；$E$ 表示问题中给定图的边集；$d$ 是图中节点数。令 $p_"SDP"^*$ 为由于 SDP 松弛而得到的近似优化的最优值。由于松弛优化中的搜索空间更大，而且优化是最大化问题，所以 $p_"SDP"^* > p^*$。])
