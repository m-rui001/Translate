#import "../template.typ": *

== 第 23 章　量子对手方法

=== 23.1　量子对手方法

现在讨论证明量子查询下界的第二种方法，即量子对手方法 [10]。事实上，我们稍后将看到，这里所考虑的对手段的推广版本（允许负权重 [63]）在常数因子意义下也是量子查询复杂度的一个上界 [93, 78]。

==== 23.1.1　量子对手

量子对手方法的动机来自以下构造。假设预言机由一个对手方操控，该对手方持有一个决定预言机字符串的量子态；这个态是所有可能预言机上的叠加态 $sum_(x in S) a_x |x⟩$。为了实现每次查询，对手执行“超级预言机”

#eqn("23.1")[$ O := sum_(x in S) |x⟩⟨x| ⊗ O_x. $]

算法无法直接访问预言机字符串，因此只能执行在对手的叠加态上作用为恒等算子的酉操作。经过 $t$ 步后，算法将整体态映射为

#eqn("23.2")[$ |ψ^t⟩ := (I ⊗ U_t) O dots.c (I ⊗ U_2) O (I ⊗ U_1) O (sum_(x in S) a_x |x⟩ ⊗ |ψ⟩) $]

#eqn("23.3")[$ = sum_(x in S) a_x |x⟩ ⊗ |ψ_x^t⟩. $]

该方法的主要思想是：算法若要获知 $x$，这个态就必须变得高度纠缠。为了度量纯态 $|ψ^t⟩$ 的纠缠程度，我们可以考虑预言机的约化密度矩阵

#eqn("23.4")[$ rho_t := sum_(x,y in S) a_x^* a_y ⟨ψ_x^t|ψ_y^t⟩ |x⟩⟨y|. $]

初始时，态 $rho_0$ 是纯态。我们的目标是量化在能够以至多 $epsilon$ 的误差计算 $f$ 之前，它必须混合到何种程度（也即整体态必须纠缠到何种程度）。例如，我们可以考虑 $rho_t$ 的熵。然而事实证明，其他度量更容易处理。

特别地，关于量子态的可区分性，我们有以下基本事实（证明参见例如 [68，第 A.9 节]）：

#thm("事实", "23.1")[若给定的态是两个纯态 $|ψ⟩$、$|phi⟩$ 中的一个，则可以构造一个测量 $p$ 来确定给定的是哪一个态]

当且仅当 $|⟨psi|phi⟩| <= 2 sqrt(epsilon(1-epsilon))$ 时，错误概率至多为 $epsilon$，其中 $epsilon in [0,1/2]$。

因此，考虑关于内积 $⟨psi_x^t|psi_y^t⟩$ 线性的度量会很方便。

=== 23.2　对手方法

为了得到对手下界，我们选择一个矩阵 $Gamma in RR^(|S| times |S|)$，其行和列均由可能的黑盒输入索引。矩阵元 $Gamma_(x,y)$ 用于刻画区分 $x$ 和 $y$ 的难度。若 $Gamma$ 满足以下条件，则称其为对手矩阵：

+ $Gamma_(x,y) = Gamma_(y,x)$；

+ 若 $f(x) = f(y)$，则 $Gamma_(x,y) = 0$。

第二个条件反映出：如果 $f(x)=f(y)$，我们就无须区分 $x$ 和 $y$。

最初的对手段方法还额外假设 $Gamma_(x,y) >= 0$，但事实证明这一条件实际上并非必要 [63]。我们有时将其称为负权对手方法或广义对手方法，以区别于最初的正权方法。尽管给刻画两个输入可区分性的矩阵元赋予负权重究竟意味着什么在直觉上并不明显，但事实证明，这种灵活性可以为某些函数带来显著更强的下界。

给定一个对手矩阵 $Gamma$，可以定义权重函数

#eqn("23.5")[$ W_j := sum_(x,y in S) Gamma_(x,y) a_x^* a_y ⟨psi_x^j|psi_y^j⟩ $]

注意，这是 $rho_j$ 的矩阵元的一个简单函数。该下界论证的思路是证明：$W_j$ 起初很大，而为了计算 $f$，它最终必须变小；同时，每进行一次查询，它都不会改变太多。

权重函数的初始值为

#eqn("23.6")[$ W_0 = sum_(x,y in S) Gamma_(x,y) a_x^* a_y ⟨psi_x^0|psi_y^0⟩ $]

#eqn("23.7")[$ = sum_(x,y in S) a_x^* Gamma_(x,y) a_y $]

因为 $|psi_x^0⟩$ 不可能依赖于 $x$。为了使该值尽可能大，我们取 $a$ 为 $Gamma$ 的主特征向量，即特征值为 $plus.minus ||Gamma||$ 的特征向量。于是 $|W_0| = ||Gamma||$。

如果假设对手矩阵非负，那么权重函数的终值更容易界定。终值受到如下事实的约束：每当 $f(x) != f(y)$ 时，我们都必须以至多 $epsilon$ 的错误概率区分 $x$ 和 $y$。要在 $t$ 次查询后满足这一点，对于所有满足 $f(x) != f(y)$ 的 $x,y in S$，必须有

$ |⟨psi_x^t|psi_y^t⟩| <= 2 sqrt(epsilon(1-epsilon)) $

其中 $f(x) != f(y)$（由上面的事实可知）。因此，如果 $Gamma$ 的元素均非负，则有

$ |W^t| <= sum_(x,y in S) Gamma_(x,y) a_x^* a_y 2 sqrt(epsilon(1-epsilon)) $

#eqn("23.8")[$ |W^t| <= sum_(x,y in S) Gamma_(x,y) a_x^* a_y 2 sqrt(epsilon(1-epsilon)) $]

#eqn("23.9")[$ = 2 sqrt(epsilon(1-epsilon)) ||Gamma||. $]

这里可以把满足 $f(x)=f(y)$ 的项也包括在求和中，因为对这样的 $x,y$，有 $Gamma_(x,y)=0$。我们还使用了这样一个事实：非负矩阵的主特征向量可以取为元素均非负的向量（由 Perron–Frobenius 定理可知）。

如果 $Gamma$ 含有负元素，也可以得到类似的界，但需要采用不同的论证。一般而言，只能证明

$ |W^t| <= (2 sqrt(epsilon(1-epsilon)) + 2 epsilon)||Gamma||. $

但如果假设 $f:S -> {0,1}$ 的输出是布尔的，那么就能证明与非负情形相同的界，而且证明比一般输出空间的情形更简单。我们使用下面这个简单结果，它以 Frobenius 范数

$ ||X||_F := sqrt(sum_(a,b) |X_(a,b)|^2) $

来表述：

#thm("命题", "23.2")[对任意 $X in CC^(m times n)$、$Y in CC^(n times n)$、$Z in CC^(n times m)$，都有

$ |tr(X Y Z)| <= ||X||_F ||Y|| ||Z||_F. $]

#proof[我们有

#eqn("23.10")[$ tr(X Y Z) = sum_(a,b,c) X_(a,b) Y_(b,c) Z_(c,a) $]

#eqn("23.11")[$ = sum_a (x_a)^dagger Y z^a, $]

其中 $(x_a)_b=X_(a,b)$，$(z^a)_c=Z_(c,a)$。因此，

#eqn("23.12")[$ |tr(X Y Z)| <= sum_a ||x_a|| ||Y z^a|| $]

#eqn("23.13")[$ <= ||Y|| sum_a ||x_a|| ||z^a|| $]

#eqn("23.14")[$ <= ||Y|| sqrt(sum_a ||x_a||^2) sqrt(sum_a ||z^a||^2) = ||Y|| ||X||_F ||Z||_F. $]]

#eqn("23.14")[$ <= ||Y|| sqrt(sum_a ||x_a||^2) sqrt(sum_(a') ||z_(a')||^2) $]

#eqn("23.15")[$ = ||Y|| ||X||_F ||Z||_F $]

如所要证明的那样，其中第一步和第三步使用了柯西–施瓦茨不等式。

为了对布尔输出的负对手方法中的 $|W^t|$ 作上界估计，令 $W^t = Tr(ΓV)$，其中
$V_(x,y) := a_x^ast a_y ⟨ψ_x^t|ψ_y^t⟩ delta[f(x) != f(y)]$。定义

#eqn("23.16")[$ C := sum_(x in S) a_x Π_(f(x)) |ψ_x^t⟩⟨x| $]

#eqn("23.17")[$ overline(C) := sum_(x in S) a_x Π_(1-f(x)) |ψ_x^t⟩⟨x| $]

其中，$Π_0$、$Π_1$ 分别表示投影到指示 $f(x)=0$ 和 $f(x)=1$ 的子空间上的投影算子。于是

#eqn("23.18")[$ (C^dagger overline(C))_(x,y) = a_x^ast a_y ⟨ψ_x^t|Π_(f(x)) Π_(1-f(y))|ψ_y^t⟩, $]

因此

#eqn("23.19")[$ (C^dagger overline(C) + overline(C)^dagger C)_(x,y) = a_x^ast a_y ⟨ψ_x^t|(Π_(f(x)) Π_(1-f(y)) + Π_(1-f(x)) Π_(f(y)))|ψ_y^t⟩ $]

#eqn("23.20")[$ = a_x^ast a_y ⟨ψ_x^t|ψ_y^t⟩ delta[f(x) != f(y)], $]

即 $V = C^dagger overline(C) + overline(C)^dagger C$。因此有

#eqn("23.21")[$ W^t = Tr(Γ(C^dagger overline(C) + overline(C)^dagger C)) $]

#eqn("23.22")[$ = Tr(overline(C) Γ C^dagger) + Tr(C Γ overline(C)^dagger). $]

由该命题可得，$|W^t| <= 2||Γ|| ||C||_F ||overline(C)||_F$。最后，我们对 $||C||_F$ 和 $||overline(C)||_F$ 作上界估计。我们有

#eqn("23.23")[$ ||C||_F^2 + ||overline(C)||_F^2 = sum_(x,y in S) abs(a_x)^2 (abs(⟨y|Π_(f(x))|ψ_x^t⟩)^2 + abs(⟨y|Π_(1-f(x))|ψ_x^t⟩)^2) = 1 $]

#eqn("23.24")[$ ||overline(C)||_F^2 = sum_(x in S) abs(a_x)^2 ||Π_(1-f(x))|ψ_x^t⟩||^2 <= epsilon. $]

因此

$ ||C||_F ||overline(C)||_F <= max_(x in [0,epsilon]) sqrt(x(1-x)) = sqrt(epsilon(1-epsilon)) $

其中假设 $epsilon in [0,1/2]$。于是得到

$ |W^t| <= 2 sqrt(epsilon(1-epsilon)) ||Γ||, $

如所要证明的那样。

接下来还需确定权重函数在算法每一步中能减小多少。我们有

#eqn("23.25")[$ W^(j+1) - W^j = sum_(x,y in S) Γ_(x,y) a_x^ast a_y (⟨ψ_x^(j+1)|ψ_y^(j+1)⟩ - ⟨ψ_x^j|ψ_y^j⟩). $]

$x,y in S$

考察进行一次查询时态如何变化。我们有
$ |psi_x^(j+1)⟩ = U_(j+1) O_x |psi_x^j⟩. $
因此，态集合 ${|psi_x^(j+1)⟩ : x in S}$ 的 Gram 矩阵的元素为

#eqn("23.26")[$ ⟨psi_x^(j+1)|psi_y^(j+1)⟩ = ⟨psi_x^j|O_x^dagger (U_(j+1))^dagger U_(j+1) O_y|psi_y^j⟩ $]

#eqn("23.27")[$ = ⟨psi_x^j|O_x O_y|psi_y^j⟩ $]

因为 $U_(j+1)$ 是酉算子，且 $O_x^dagger=O_x$。因此，

#eqn("23.28")[$ W^(j+1)-W^j = sum_(x,y in S) Gamma_(x,y) a_x^* a_y ⟨psi_x^j|(O_x O_y-I)|psi_y^j⟩. $]

注意，
$ O_x O_y|i,b⟩ = (-1)^(b(x_i ⊕ y_i))|i,b⟩. $
令 $P_0=I⊗|0⟩⟨0|$ 表示到 $b=0$ 的态上的投影，并令 $P_i$ 表示投影 $|i,1⟩⟨i,1|$。（与 $O_x$ 一样，这些投影 $P_i$ 在任何辅助寄存器上都隐式地作用为恒等算子，因此 $sum_(i=0)^n P_i=I$。）于是
$ O_x O_y=P_0+sum_(i=1)^n (-1)^(x_i ⊕ y_i)P_i, $
所以
$ O_x O_y-I=-2sum_(i:x_i != y_i)P_i. $
因此，

#eqn("23.29")[$ W^(j+1)-W^j = -2 sum_(x,y in S) sum_(i:x_i != y_i) Gamma_(x,y) a_x^* a_y ⟨psi_x^j|P_i|psi_y^j⟩. $]

现在，对每个 $i in {1,dots,n}$，令 $Gamma_i$ 为满足下式的矩阵：

#eqn("23.30")[$ (Gamma_i)_(x,y) := cases(
  Gamma_(x,y) & "若 " x_i != y_i,
  0 & "若 " x_i = y_i
) $]

于是有

#eqn("23.31")[$ W^(j+1)-W^j = -2 sum_(x,y in S) sum_(i=1)^n (Gamma_i)_(x,y) a_x^* a_y ⟨psi_x^j|P_i|psi_y^j⟩ = -2 sum_(i=1)^n tr(Q_i Gamma_i Q_i^dagger). $]

#eqn("23.32")[$= -2 sum_(i=1)^n tr(Q_i Gamma_i Q_i^dagger)$]

其中，$Q_i := sum_x a_x P_i |psi_x^j⟩⟨x|$。

利用三角不等式和上述命题，可得

#eqn("23.33")[$|W_(j+1) - W_j| <= 2 sum_(i=1)^n |tr(Q_i Gamma_i Q_i^dagger)|$]

#eqn("23.34")[$<= 2 sum_(i=1)^n ||Gamma_i|| ||Q_i||_F^2$]

由于

#eqn("23.35")[$sum_(i=1)^n ||Q_i||_F^2 = sum_(i=1)^n sum_(x in S) |a_x|^2 ||P_i |psi_x^j⟩||^2$]

#eqn("23.36")[$<= sum_(x in S) |a_x|^2$]

#eqn("23.37")[$= 1$]

因此

#eqn("23.38")[$|W_(j+1) - W_j| <= 2 max_(i in {1,dots,n}) ||Gamma_i||$]

将这三个事实结合起来，即可得到对手方法的下界。由于 $|W_0| = ||Gamma||$，我们有

#eqn("23.39")[$|W_t| >= ||Gamma|| - 2t max_(i in {1,dots,n}) ||Gamma_i||$]

因此，要使 $|W_t| <= 2 sqrt(epsilon(1-epsilon)) ||Gamma||$，必须有

#eqn("23.40")[$t >= frac(1 - 2 sqrt(epsilon(1-epsilon)), 2) Adv(f)$]

其中

$||Gamma||$

#eqn("23.41")[
$ Adv(f) := max_(Gamma) frac(||Gamma||, max_(i in {1,dots,n}) ||Gamma_i||) $
]

其中，最大值取遍函数 $f$ 的所有对手矩阵 $Gamma$。（有时记号 $Adv(f)$ 专用于在非负对手矩阵上取最大值，而记号 $Adv^±(f)$ 用于允许负权重的广义对手方法。）

=== 23.3　示例：非结构化搜索

作为该方法的一个简单应用，我们证明 Grover 算法的最优性。只需考虑如何区分没有标记项与恰有一个标记项（位置未知）这两种情况。因此，考虑如下部分函数：$S$ 由汉明重量为 0 或 1 的字符串组成，而 $f$ 是输入比特的逻辑或。（等价地，我们考虑总函数“或”，但只考虑在汉明重量大于 1 的字符串上权重为零的对手矩阵。）

对于这个问题，对手矩阵具有如下形式：

#eqn("23.42")[
$ Gamma = mat(
  0, gamma_1, dots, gamma_n;
  gamma_1, 0, dots, 0;
  dots.v, dots.v, dots.down, dots.v;
  gamma_n, 0, dots, 0
) $
]

其中 $gamma_1,dots,gamma_n$ 是非负系数。对称性表明，我们应当取 $gamma_1 = dots = gamma_n$。这一点可以形式化，但就目前而言，我们可以将其作为一个拟设。

令 $gamma_1 = dots = gamma_n = 1$（因为整体缩放因子不会影响该界），则有

#eqn("23.43")[
$ Gamma^2 = mat(
  n, 0, dots, 0;
  0, 1, dots, 1;
  dots.v, dots.v, dots.down, dots.v;
  0, 1, dots, 1
) $
]

其范数为 $||Gamma^2|| = n$，因此 $||Gamma|| = sqrt(n)$。此外，

#eqn("23.44")[
$ Gamma_i = mat(
  0, 0, dots, 1, dots, 0;
  0, 0, dots, 0, dots, 0;
  dots.v, dots.v, dots.v, dots.v, dots.v, dots.v;
  1, 0, dots, 0, dots, 0;
  dots.v, dots.v, dots.v, dots.v, dots.v, dots.v;
  0, 0, dots, 0, dots, 0
) $
]

#eqn("23.44")[$ Gamma_1 = mat(
0, 1, 0, dots, 0;
1, 0, 0, dots, 0;
0, 0, 0, dots, 0;
dots.v, dots.v, dots.v, dots, dots.v;
0, 0, 0, dots, 0
) $]

其余各个 $Gamma_i$ 也类似，因此 $||Gamma_i|| = 1$。于是我们得到 $Adv(or) >= n$，进而有

$ Q_epsilon(or) >= (1 - 2 sqrt(epsilon(1-epsilon)))/2 sqrt(n). $

这表明，Grover 算法在常数因子意义下是最优的（回顾一下，Grover 算法以 $1-o(1)$ 的概率找到唯一的标记项，所需查询次数为 $pi/4 sqrt(n) + o(1)$）。
