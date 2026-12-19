// 第 8 章 ADMM 类方法
#import "style.typ": *

#counter(math.equation).update(0)
#counter("example").update(0)

= ADMM 类方法

本章介绍交替方向乘子法（ADMM）及其变体，我们宽泛地称之为 ADMM 类方法。首先介绍 FLiP-ADMM——一个一般且高度灵活的变体，并直接建立其收敛性，而不依赖单调算子的机制。然后从 FLiP-ADMM 推导范围广泛的 ADMM 类方法。

== 函数线性化邻近 ADMM

设 $f_1$、$f_2$ 是 $RR^p$ 上的 CCP 函数，$g_1$、$g_2$ 是 $RR^q$ 上的 CCP 函数。设 $f_2$ 与 $g_2$ 可微。为记号方便，写 $f = f_1 + f_2$，$g = g_1 + g_2$。设 $A in RR^(n times p)$、$B in RR^(n times q)$、$c in RR^n$。考虑原问题

$ argmin_(x in RR^p, y in RR^q) f_1 (x) + f_2 (x) + g_1 (y) + g_2 (y) quad "s.t." quad A x + B y = c, $ <eq-flip-primal>

它由 Lagrangian $L(x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩$ 生成。方法“函数线性化邻近交替方向乘子法”（FLiP-ADMM）为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) {f_1 (x) + ⟨nabla f_2 (x^k) + A^top u^k, x⟩ + rho/2 norm(A x + B y^k - c)^2 + 1/2 norm(x - x^k)_P^2}; \
  y^(k+1) in argmin_(y in RR^q) {g_1 (y) + ⟨nabla g_2 (y^k) + B^top u^k, y⟩ + rho/2 norm(A x^(k+1) + B y - c)^2 + 1/2 norm(y - y^k)_Q^2}; \
  u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c),$))

其中 $rho > 0$、$phi > 0$、$P in RR^(p times p)$、$P succ.eq 0$、$Q in RR^(q times q)$、$Q succ.eq 0$。

#theorem[
  考虑 FLiP-ADMM。假设完全对偶成立。假设 $x$- 与 $y$-子问题总有解。假设 $f_2$ 是 $L_f$-光滑的，$g_2$ 是 $L_g$-光滑的，其中 $L_f >= 0$、$L_g >= 0$。假设存在 $epsilon in (0, 2 - phi)$ 使得

  #align(center, math.equation(block: true, numbering: none, $P succ.eq L_f I, quad Q succ.eq 0, quad rho (1 - (1 - phi)^2 / (2 - phi - epsilon)) B^top B + Q succ.eq 3 L_g I.$))

  则

  #align(center, math.equation(block: true, numbering: none, $f(x^k) + g(y^k) -> f(x^?) + g(y^?), quad A x^k + B y^k - c -> 0,$))

  其中 $(x^?, y^?)$ 是原问题的解。
]

需要说明，当 $f_2 = 0$ 或 $g_2 = 0$ 时，分别令 $L_f = 0$ 或 $L_g = 0$。

=== 参数选择

FLiP-ADMM 有若干算法参数：$phi$、$rho$、$P$、$Q$、$f_2$ 与 $g_2$。它们的选择影响达到所需精度所需的迭代次数以及每次迭代的计算代价。对给定问题的最优选择在迭代次数与每次迭代代价之间取得平衡。

条件

$ rho (1 - (1 - phi)^2 / (2 - phi - epsilon)) B^top B + Q succ.eq 3 L_g I $ <eq-flip-cond>

对 $phi$ 与 $rho$ 施加约束。注意

#align(center, math.equation(block: true, numbering: none, $1 - (1 - phi)^2 / (2 - phi) = cases(> 0 &"若" phi in (0, (sqrt(5) + 1)\/2), = 0 &"若" phi = (sqrt(5) + 1)\/2, < 0 &"若" phi in ((sqrt(5) + 1)\/2, 2).)$))

对每个 $phi in (0, (sqrt(5) + 1)\/2)$，存在足够小的 $epsilon > 0$ 使得 $1 - (1 - phi)^2\/(2 - phi - epsilon) > 0$，因此大的 $rho$ 有助于满足 (8.2)。对每个 $phi in [(sqrt(5) + 1)\/2, 2)$ 以及所有 $epsilon in (0, 2 - phi)$，有 $1 - (1 - phi)^2\/(2 - phi - epsilon) < 0$，因此小的 $rho$ 有助于满足 (8.2)。

*对偶外推参数 $phi$。* 虽然 $phi = 1$ 最为常见，但更大的 $phi$ 值可以提供加速。当 $Q = 0$ 且 $L_g = 0$ 时，条件 (8.2) 对 $phi in (0, (sqrt(5) + 1)\/2)$ 成立。这也是经典“黄金比” ADMM 设定中对 $phi$ 的要求——在该设定中 $f_2 = 0$（$L_f = 0$）、$g_2 = 0$（$L_g = 0$）、$P = 0$、$Q = 0$。

在经典 ADMM 设定（$f_2 = 0$、$g_2 = 0$、$P = 0$、$Q = 0$）中，FLiP-ADMM 退化为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) L_rho (x, y^k, u^k); quad y^(k+1) in argmin_(y in RR^q) L_rho (x^(k+1), y, u^k); quad u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c),$))

其中

$ L_rho (x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩ + rho/2 norm(A x + B y - c)^2. $ <eq-flip-aug>

这称为黄金比 ADMM，因为步长要求是 $0 < phi < (1 + sqrt(5))\/2$，而 $(1 + sqrt(5))\/2 approx 1.618$ 是黄金比。

*罚参数 $rho$。* 参数 $rho$ 控制原问题收敛与对偶收敛之间的相对优先级。用于证明 FLiP-ADMM 收敛的 Lyapunov 函数包含项 $rho norm(B(y^k - y^?))^2$（原误差）与 $phi rho^(-1) norm(u^k - u^?)^2$（对偶误差），大的 $rho$ 优先考虑原精度，小的 $rho$ 优先考虑对偶精度。当 $0 < phi < (sqrt(5) + 1)\/2$ 时，可以使用大的 $rho$；当 $(sqrt(5) + 1)\/2 <= phi < 2$ 时，可以使用小的 $rho$。

*通过 $P$ 与 $Q$ 的邻近项。* FLiP-ADMM 中的字母“P”描述邻近项 $1\/2 norm(x - x^k)_P^2$ 与 $1\/2 norm(y - y^k)_Q^2$ 的存在。经验上，较小的 $P$ 与 $Q$ 导致更少的所需迭代。当 $f_2 = 0$ 且 $g_2 = 0$ 时，$P = 0$、$Q = 0$ 在所需迭代次数方面通常最优。然而在 §8.2.1 与 §8.2.3 考虑的情形中，我们可以使用非零的 $P$ 与 $Q$ 来消去（线性化）笨拙的二次项，从而降低每次迭代的代价。

*线性化函数 $f_2$ 与 $g_2$。* 当 $f_2 = 0$ 时，FLiP-ADMM 的 $x$-更新为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) (L_rho (x, y^k, u^k) + 1/2 norm(x - x^k)_P^2),$))

其中 $L_rho$ 是增广 Lagrangian (8.3)。当 $f_2 != 0$ 时，

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) {f_1 (x) + f_2 (x^k) + ⟨nabla f_2 (x^k), x - x^k⟩ + g(y^k) + ⟨u^k, A x + B y^k - c⟩ + rho/2 norm(A x + B y^k - c)^2 + 1/2 norm(x - x^k)_P^2},$))

即在 $L_rho (x, y^k, u^k)$ 中用一阶近似 $f_2 (x^k) + ⟨nabla f_2 (x^k), x - x^k⟩$ 替换 $f_2 (x)$，然后关于 $x$ 极小化。我们称之为函数线性化。对 $y$-更新有同样的讨论。FLiP-ADMM 中的“FLi（Function-Linearized）”描述的正是通过梯度访问 $f_2$ 与 $g_2$ 这一特征。

FLiP-ADMM 给出了是否使用函数线性化的选择。通常，$f_2 = 0$ 与 $g_2 = 0$ 导致更少的所需迭代。然而在某些情形中，非零的 $f_2$ 与 $g_2$ 能降低求解 $x$- 与 $y$-子问题的每次迭代代价。

=== 进一步讨论

*子问题的可解性。* 若 $x$- 与 $y$-子问题有解（不必唯一），则称它们是可解的。即使完全对偶成立且 $f$ 与 $g$ 是 CCP 函数，子问题的可解性也并非自动成立。在 §3 的 ADMM 推导中，可解性是通过假设附加正则性条件 (3.6) 来保证的。本节改为直接假设可解性。进一步的讨论见 §3 的注记与参考文献。

*收敛的概念。* 定理 6 中的收敛概念与我们在第一部分先前见过的不同。该结果建立的是目标值收敛到最优值、约束违反量收敛到 0，而不是证明迭代点收敛到解。

*与乘子法的关系。* FLiP-ADMM 中的“AD（Alternating Direction）”描述交替地求解两个 $x$- 与 $y$-子问题。“MM”描述该方法与只有一个原变量子问题的乘子法的相似性。

当 $q = 0$ 时，$y$-子问题与 $B$-矩阵消失，ADMM 设定退化为乘子法设定，我们得到类似于习题 3.8 中见过的方法。（定理 6 在 $q = 0$ 时适用。）特别地，当 $q = 0$、$f_2 = 0$、$g_2 = 0$、$B = 0$、$P = 0$ 且 $Q = 0$ 时，FLiP-ADMM 退化为经典乘子法

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_x {f(x) + ⟨u^k, A x⟩ + rho/2 norm(A x - c)^2}; quad u^(k+1) = u^k + phi rho(A x^(k+1) - c),$))

它在 $phi in (0, 2)$ 时收敛。

=== 缩放形式

作替换 $v^k = (1\/rho) u^k$（$k = 0, 1, dots$），FLiP-ADMM 变为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) {f_1 (x) + ⟨nabla f_2 (x^k), x⟩ + rho/2 norm(A x + B y^k - c + v^k)^2 + 1/2 norm(x - x^k)_P^2}; \
  y^(k+1) in argmin_(y in RR^q) {g_1 (y) + ⟨nabla g_2 (y^k), y⟩ + rho/2 norm(A x^(k+1) + B y - c + v^k)^2 + 1/2 norm(y - y^k)_Q^2}; \
  v^(k+1) = v^k + phi(A x^(k+1) + B y^(k+1) - c).$))

我们称之为 FLiP-ADMM 的缩放形式。在某些情形下，ADMM 类方法的缩放形式比原始形式更简单，因此更受青睐。本章使用未缩放形式，以便明确 $u^k$-迭代点表示（未缩放的）对偶变量。

=== 定理 6 的证明

#proof[
  完全对偶假设意味着 $L$ 有鞍点 $(x^?, y^?, u^?)$。定义

  #align(center, math.equation(block: true, numbering: none, $w^? = vec(x^?, y^?, u^?), quad w^k = vec(x^k, y^k, u^k) quad (k = 0, 1, dots).$))

  定义 $eta = 2 - phi - epsilon$。定义对称半正定矩阵

  #align(center, math.equation(block: true, numbering: none, $M_0 = 1/2 mat(P, 0, 0; 0, rho B^top B + Q, 0; 0, 0, 1/(phi rho) I), quad M_1 = 1/2 mat(0, 0, 0; 0, Q + L_g I, 0; 0, 0, eta/(phi^2 rho) I),$))

  #align(center, math.equation(block: true, numbering: none, $M_2 = 1/2 mat(P - L_f I, 0, 0; 0, rho (1 - (1 - phi)^2/(2 - phi - eta)) B^top B + Q - 3 L_g I, 0; 0, 0, (2 - eta - phi)/(phi^2 rho) I).$))

  定义 Lyapunov 函数

  #align(center, math.equation(block: true, numbering: none, $V^k = norm(w^k - w^?)_(M_0)^2 + norm(w^k - w^(k-1))_(M_1)^2.$))

  *证明概要。* 第一步利用 $x^(k+1)$ 与 $y^(k+1)$ 作为极小点的定义，获得分别联系 $x^(k+1)$ 与 $x^?$、$y^(k+1)$ 与 $y^?$ 的若干不等式。第二步利用 $y^k$ 与 $y^(k+1)$ 作为极小点的定义，获得联系 $y^k$ 与 $y^(k+1)$ 的不等式。第三步利用前几步的不等式建立关键不等式

  $ V^(k+1) <= V^k - norm(w^(k+1) - w^k)_(M_2)^2 - (L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?)). $ <eq-flip-key>

  第四步利用可和性论证证明收敛。

  *第一步。* 一般地，若 $z^? in argmin_z {h_1 (z) + h_2 (z)}$，其中 $h_1$ 凸而 $h_2$ 是可微凸函数，则 $z^? in argmin_z {h_1 (z) + ⟨nabla h_2 (z^?), z - z^?⟩}$。这可由最优性条件验证。在定义 $x^(k+1)$ 的 $x$-子问题中，令 $h_1 = f_1$，$h_2$ 为其余项，对任意 $x in RR^p$ 得

  #align(center, math.equation(block: true, numbering: none, $0 <= f_1 (x) - f_1 (x^(k+1)) + ⟨nabla f_2 (x^k) + A^top (u^k + rho(A x^(k+1) + B y^k - c)) + P(x^(k+1) - x^k), x - x^(k+1)⟩.$))

  由 $f_2$ 的凸性与 $L_f$-光滑性，

  #align(center, math.equation(block: true, numbering: none, $⟨nabla f_2 (x^k), x - x^(k+1)⟩ = ⟨nabla f_2 (x^k), x - x^k⟩ + ⟨nabla f_2 (x^k), x^k - x^(k+1)⟩ <= f_2 (x) - f_2 (x^k) + f_2 (x^k) - f_2 (x^(k+1)) + L_f/2 norm(x^(k+1) - x^k)^2 = f_2 (x) - f_2 (x^(k+1)) + L_f/2 norm(x^(k+1) - x^k)^2.$))

  把两个不等式相加，得

  #align(center, math.equation(block: true, numbering: none, $0 <= f(x) - f(x^(k+1)) + L_f/2 norm(x^(k+1) - x^k)^2 + ⟨A^top (u^k + rho(A x^(k+1) + B y^k - c)) + P(x^(k+1) - x^k), x - x^(k+1)⟩.$))

  为简化记号，定义 $hat(u)^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c)$，把不等式改写为

  $ f(x^(k+1)) - f(x) + ⟨hat(u)^(k+1), A(x^(k+1) - x)⟩ <= L_f/2 norm(x^(k+1) - x^k)^2 + rho ⟨B(y^(k+1) - y^k), A(x^(k+1) - x)⟩ - ⟨x^(k+1) - x^k, x^(k+1) - x⟩_P. $ <eq-flip-ineq1>

  对 $y$-更新重复类似步骤，对任意 $y in RR^q$ 得

  $ g(y^(k+1)) - g(y) + ⟨hat(u)^(k+1), B(y^(k+1) - y)⟩ <= L_g/2 norm(y^(k+1) - y^k)^2 - ⟨y^(k+1) - y^k, y^(k+1) - y⟩_Q. $ <eq-flip-ineq2>

  在 (8.5) 中取 $x = x^?$，在 (8.6) 中取 $y = y^?$，把两个不等式相加，再加上恒等式

  #align(center, math.equation(block: true, numbering: none, $⟨u^? - hat(u)^(k+1), A x^(k+1) + B y^(k+1) - c⟩ = 1/(phi rho) ⟨u^? - hat(u)^(k+1), u^(k+1) - u^k⟩,$))

  并代入

  #align(center, math.equation(block: true, numbering: none, $A(x^(k+1) - x^?) = 1/(phi rho)(u^(k+1) - u^k) - B(y^(k+1) - y^?), quad u^? - hat(u)^(k+1) = (1 - 1/phi)(u^(k+1) - u^k) - (u^(k+1) - u^?), quad hat(u)^(k+1) - u^k = 1/phi (u^(k+1) - u^k),$))

  得

  $ L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?) <= L_f/2 norm(x^(k+1) - x^k)^2 + L_g/2 norm(y^(k+1) - y^k)^2 + (1 - 1/phi) 1/(phi rho) norm(u^(k+1) - u^k)^2 - 2 ⟨w^(k+1) - w^k, w^(k+1) - w^?⟩_(M_0) + 1/phi ⟨u^(k+1) - u^k, B(y^(k+1) - y^k)⟩. $ <eq-flip-Ldiff>

  *第二步。* 考虑

  #align(center, math.equation(block: true, numbering: none, $g(y^(k+1)) - g(y^k) + ⟨hat(u)^(k+1), B(y^(k+1) - y^k)⟩ <= L_g/2 norm(y^(k+1) - y^k)^2 - ⟨y^(k+1) - y^k, y^(k+1) - y^k⟩_Q,$))

  它由 (8.6) 取 $y = y^k$ 得到，以及

  #align(center, math.equation(block: true, numbering: none, $g(y^k) - g(y^(k+1)) + ⟨hat(u)^k, B(y^k - y^(k+1))⟩ <= L_g/2 norm(y^k - y^(k-1))^2 - ⟨y^k - y^(k-1), y^k - y^(k+1)⟩_Q,$))

  它由 (8.6) 中把指标 $(k+1, k)$ 减为 $(k, k-1)$ 并取 $y = y^(k+1)$ 得到。把两个不等式相加并整理，得

  #align(center, math.equation(block: true, numbering: none, $1/phi ⟨u^(k+1) - u^k, B(y^(k+1) - y^k)⟩ <= L_g/2 norm(y^(k+1) - y^k)^2 + L_g/2 norm(y^k - y^(k-1))^2 - norm(y^(k+1) - y^k)_Q^2 + ⟨y^(k+1) - y^k, y^k - y^(k-1)⟩_Q - (1 - 1/phi) ⟨u^k - u^(k-1), B(y^(k+1) - y^k)⟩.$))

  对右端的两个内积应用 Young 不等式

  #align(center, math.equation(block: true, numbering: none, $⟨a, b⟩ <= zeta/2 norm(a)^2 + 1/(2 zeta) norm(b)^2, quad forall a, b in RR^n, zeta > 0$))

  并整理，得

  $ 1/phi ⟨u^(k+1) - u^k, B(y^(k+1) - y^k)⟩ <= 1/2 norm(y^(k+1) - y^k)_(L_g I - Q + (1 - phi)^2/eta rho B^top B)^2 + 1/2 norm(y^k - y^(k-1))_(L_g I + Q)^2 + eta/(2 phi^2 rho) norm(u^k - u^(k-1))^2 $ <eq-flip-young>

  对任意 $eta > 0$ 成立。该不等式左端正是 (8.7) 右端的最后一项。

  *第三步。* 对 $V^(k+1)$ 与 $V^k$ 之差使用

  #align(center, math.equation(block: true, numbering: none, $norm(w^(k+1) - w^?)_(M_0)^2 = norm(w^k - w^?)_(M_0)^2 - norm(w^(k+1) - w^k)_(M_0)^2 + 2 ⟨w^(k+1) - w^k, w^(k+1) - w^?⟩_(M_0),$))

  得

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) = V^k - norm(w^k - w^(k-1))_(M_1)^2 + norm(w^(k+1) - w^k)_(M_1)^2 - norm(w^(k+1) - w^k)_(M_0)^2 + 2 ⟨w^(k+1) - w^k, w^(k+1) - w^?⟩_(M_0).$))

  把不等式 (8.8) 与 (8.7) 加到这一恒等式上，得

  #align(center, math.equation(block: true, numbering: none, $V^(k+1) <= V^k - 1/2 norm(x^(k+1) - x^k)_(P - L_f I)^2 - 1/2 norm(y^(k+1) - y^k)_(rho(1 - (1 - phi)^2/(2 - eta - phi)) B^top B + Q - 3 L_g I)^2 - (2 - eta - phi)/(2 phi^2 rho) norm(u^(k+1) - u^k)^2 - (L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?)) = V^k - norm(w^(k+1) - w^k)_(M_2)^2 - (L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?))$))

  对任意 $eta > 0$ 成立，这就是关键不等式 (8.4)。注意由于 $(x^?, y^?, u^?)$ 是 $L$ 的鞍点，有 $L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?) >= 0$。

  *第四步。* 对 (8.4) 应用可和性论证，得 $norm(w^(k+1) - w^k)_(M_2)^2 -> 0$ 以及 $L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?) -> 0$。注意 $norm(w^(k+1) - w^k)_(M_2)^2 -> 0$ 蕴涵 $u^(k+1) - u^k -> 0$，从而 $A x^k + B y^k - c -> 0$。由于

  #align(center, math.equation(block: true, numbering: none, $L(x^(k+1), y^(k+1), u^?) = f(x^(k+1)) + g(y^(k+1)) + underbrace(⟨u^?, A x^(k+1) + B y^(k+1) - c⟩, -> 0) -> L(x^?, y^?, u^?) = f(x^?) + g(y^?),$))

  我们得出 $f(x^k) + g(y^k) -> f(x^?) + g(y^?)$。

  我们在第一步与第二步中展示的不等式有时称为变分不等式，因为它们与变分不等式问题的联系。证明的关键技术难点是 Lyapunov 函数 $V^k$ 的构造，它来自研究 ADMM 各种推广的众多论文中积累的洞见。
]

== 导出的 ADMM 类方法

=== 线性化方法

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (x) + g_1 (y) quad "s.t." quad A x + B y = c,$))

其中 $f_2 = 0$、$g_2 = 0$。我们对 FLiP-ADMM 使用 §3.5 的线性化技巧。取 $P = (1\/alpha)I - rho A^top A$ 与 $Q = (1\/beta)I - rho B^top B$，得线性化 ADMM：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f)(x^k - alpha A^top (u^k + rho(A x^k + B y^k - c))); \
  y^(k+1) = Prox_(beta g)(y^k - beta B^top (u^k + rho(A x^(k+1) + B y^k - c))); \
  u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c),$))

其中 $f = f_1$、$g = g_1$。步长要求在 $1 >= alpha rho lambda_max(A^top A)$、$1 >= beta rho lambda_max(B^top B)$ 且 $0 < phi < (1 + sqrt(5))\/2$ 时满足。我们在 §3.5 中见过的线性化 ADMM 对应于 $phi = 1$ 的情形。

“线性化”在 ADMM 类方法的语境中是一个有歧义的术语，指代不止一种技术。虽然它最常指消去不便二次项的技术，但正如我们将在 §8.2.2 与 §8.2.6 中看到的，还存在其他“线性化”。

*PDHG。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (x) + g_1 (y) quad "s.t." quad -I x + B y = 0.$))

如 §3.5 所讨论，PDHG 是 FLiP-ADMM 的实例。取 $phi = 1$、$P = 0$、$Q = (1\/beta)I - rho B^top B$，我们恢复 PDHG：

#align(center, math.equation(block: true, numbering: none, $mu^(k+1) = Prox_(rho f_1^*)(mu^k + rho B(2 y^k - y^(k-1))); quad y^(k+1) = Prox_(beta g_1)(y^k - beta B^top mu^(k+1)).$))

步长要求为 $1 >= beta rho lambda_max(B^top B)$。

=== 函数线性化方法

FLiP-ADMM 线性化函数 $f_2$ 与 $g_2$，即它通过梯度求值而非通过极小化子问题来访问 $f_2$ 与 $g_2$。这一特征提供了极大的灵活性。

*Condat–Vũ。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (x) + g_1 (y) + g_2 (y) quad "s.t." quad -I x + B y = 0.$))

取 $phi = 1$、$P = 0$、$Q = (1\/beta)I - rho B^top B$ 的 FLiP-ADMM 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_((1\/rho) f_1)((1\/rho) u^k + B y^k); quad y^(k+1) = Prox_(beta g_1)(y^k - beta nabla g_2 (y^k) - beta B^top (u^k - rho(x^(k+1) - B y^k))); quad u^(k+1) = u^k - rho(x^(k+1) - B y^(k+1)).$))

利用 Moreau 恒等式 (2.12) 得

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = (1\/rho) u^k + B y^k - (1\/rho) underbrace(Prox_(rho f_1^*)(u^k + rho B y^k), = mu^(k+1)); quad y^(k+1) = Prox_(beta g_1)(y^k - beta nabla g_2 (x^k) - beta B^top mu^(k+1)); quad u^(k+1) = mu^(k+1) + rho B(y^(k+1) - y^k),$))

从而恢复 Condat–Vũ：

#align(center, math.equation(block: true, numbering: none, $mu^(k+1) = Prox_(rho f_1^*)(mu^k + rho B(2 y^k - y^(k-1))); quad y^(k+1) = Prox_(beta g_1)(y^k - beta nabla g_2 (y^k) - beta B^top mu^(k+1)).$))

因此 Condat–Vũ 是 FLiP-ADMM 的特例。FLiP-ADMM 的步长要求转化为 $1 >= beta rho lambda_max(B^top B) + 3 beta L_g$，这比 §3.3 中见过的更差。

*双线性化 ADMM。* 考虑一般问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (x) + f_2 (x) + g_1 (y) + g_2 (y) quad "s.t." quad A x + B y = c.$))

取 $P = (1\/alpha)I - rho A^top A$ 与 $Q = (1\/beta)I - rho B^top B$ 的 FLiP-ADMM 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = Prox_(alpha f_1)(x^k - alpha(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c))); \
  y^(k+1) = Prox_(beta g_1)(y^k - beta(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c))); \
  u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c).$))

我们称该方法为双线性化 ADMM，因为它同时线性化二次项与函数 $f_2$、$g_2$。步长要求在 $1 >= alpha rho lambda_max(A^top A) + alpha L_f$、$1 >= beta rho lambda_max(B^top B) + 3 beta L_g$ 且 $0 < phi < (1 + sqrt(5))\/2$ 时满足。该方法推广 PDHG 与 Condat–Vũ。

*部分线性化。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_2 (x) + g_1 (y) + g_2 (y) quad "s.t." quad A x + B y = c.$))

假设 $gamma I + rho A^top A$ 不易求逆，但存在 $C approx rho A^top A$ 使得 $gamma I + C$ 容易求逆（$gamma > 0$）。选取 $P = gamma I + C - rho A^top A$，其中 $gamma > lambda_max(rho A^top A - C)$。由于 $C approx rho A^top A$ 是紧密近似，$gamma$ 可以很小。

在此情形下，FLiP-ADMM 的 $x$-更新为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - (gamma I + C)^(-1)(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)).$))

该 $x$-更新易于计算，我们说它已被部分线性化。相比之下，双线性化 ADMM 的 $x$-更新为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = x^k - 1/delta (nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c))$))

其中 $delta > lambda_max(rho A^top A)$。当 $C approx rho A^top A$ 时，相比（完全）线性化，部分线性化减少了所需迭代次数。当 $A^top A$ 在常规基或离散 Fourier 基下对角占优时，会出现这种设定。

#example[
  带全变差正则化的 CT 成像。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) ell(A x - b) + lambda norm(D x)_1,$))

  其中 $x$ 表示展平为向量的未知二维或三维图像，$A$ 是离散 Radon 变换算子，$b$ 表示测量值，$D$ 是有限差分算子，$ell$ 是 CCP 函数。为简单起见，假设 $A^top A$ 可逆。该问题等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_(x, y, z) ell(y)/2 + lambda norm(z)_1 quad "s.t." quad mat(A; D) x - vec(y, z) = vec(b, 0).$))

  应用于等价问题的 PDHG：

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(rho ell^*)(u^k + rho A(2 x^k - x^(k-1)) - rho b); quad v^(k+1) = Pi_([-lambda, lambda])(v^(k+1) + rho D(2 x^k - x^(k-1))); quad x^(k+1) = x^k - 1/gamma (A^top u^(k+1) + D^top v^(k+1))$))

  每次迭代代价较小，但有时需要太多迭代才能收敛。取 $phi = 1$ 的经典 ADMM 应用于等价问题：

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(rho ell^*)(u^k + rho A(2 x^k - x^(k-1)) - rho b); quad v^(k+1) = Pi_([-lambda, lambda])(v^(k+1) + rho D(2 x^k - x^(k-1))); quad x^(k+1) = x^k - (rho A^top A + rho D^top D)^(-1)(A^top u^(k+1) + D^top v^(k+1))$))

  无法实现，因为 $(rho A^top A + rho D^top D)^(-1)$ 计算过于昂贵。FLiP-ADMM 若 (i) 先更新 $y$ 与 $z$ 变量、再更新 $x$ 变量、最后更新对偶变量，且 (ii) 对 $x$-更新使用邻近项 $P = gamma I + C - rho A^top A - rho D^top D$ 并对对偶更新取 $phi = 1$，则简化为

  #align(center, math.equation(block: true, numbering: none, $u^(k+1) = Prox_(rho ell^*)(u^k + rho A(2 x^k - x^(k-1)) - rho b); quad v^(k+1) = Pi_([-lambda, lambda])(v^(k+1) + rho D(2 x^k - x^(k-1))); quad x^(k+1) = x^k - (gamma I + C)^(-1)(A^top u^(k+1) + D^top v^(k+1)).$))

  推导见习题 8.2。

  这一部分线性化方法相比 PDHG 可以提供显著加速。我们可以用快速 Fourier 变换高效计算 $(gamma I + C)^(-1)$；由于 $A^top A$ 与 $D^top D$ 是平移不变连续算子的离散化，它们可以被循环矩阵紧密近似，而循环矩阵可被离散 Fourier 基对角化。取小的 $gamma > lambda_max(rho A^top A + rho D^top D - C)$ 使 $P$ 变小，从而最小化邻近项造成的减速。
]

=== 块分裂

把 $x in RR^p$ 划分为 $m$ 个互不重叠的块，大小为 $p_1, dots, p_m$。写 $x = (x_1, dots, x_m)$，其中 $x_i in RR^(p_i)$（$i = 1, dots, m$）。考虑问题

$ argmin_((x_1, dots, x_m) in RR^p) sum_(i=1)^m f_i (x_i) quad "s.t." quad A x = c, $ <eq-multiblock>

其中 $A = mat(A_(:,1), A_(:,2), dots.c, A_(:,m))$，$A x = A_(:,1) x_1 + A_(:,2) x_2 + dots.c + A_(:,m) x_m$。该问题称为多块 ADMM 问题或扩展单调规划。

目标函数在各块 $x_1, dots, x_m$ 之间可分离。然而，FLiP-ADMM 的 $x$-更新一般会耦合这 $m$ 个块；无函数线性化且无 $y$-块的 FLiP-ADMM 为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^p) {sum_(i=1)^m f_i (x_i) + ⟨A^top u^k, x⟩ + rho/2 norm(A x - c)^2 + 1/2 norm(x - x^k)_P^2}; quad u^(k+1) = u^k + rho(A x - c),$))

各块 $x_1^(k+1), dots, x_m^(k+1)$ 不能独立计算。本节给出若干技巧，以获得 $x$-更新可分裂并行计算的 ADMM 类方法。

*正交块。* 考虑问题 (8.9)。当 $A$ 的列块两两正交，即对所有 $i != j$ 有 $A^top_(:,i) A_(:,j) = 0$ 时，取 $P = 0$ 的 FLiP-ADMM 的 $x$-更新可以分裂：

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) in argmin_(x_i in RR^(p_i)) {f_i (x_i) + ⟨u^k - rho c, A_(:,i) x_i⟩ + rho/2 norm(A_(:,i) x_i)^2} quad (i = 1, dots, m); quad u^(k+1) = u^k + phi rho(A x - c).$))

*Jacobi ADMM。* 考虑问题 (8.9)。考虑矩阵

#align(center, math.equation(block: true, numbering: none, $P = mat(gamma I, -rho A^top_(:,1) A_(:,2), dots.c, dots.c, -rho A^top_(:,1) A_(:,m); -rho A^top_(:,2) A_(:,1), gamma I, dots.c, dots.c, -rho A^top_(:,2) A_(:,m); dots.v, , dots.down, , ; dots.v, , , dots.down, ; -rho A^top_(:,m) A_(:,1), -rho A^top_(:,m) A_(:,2), dots.c, -rho A^top_(:,m) A_(:,(m-1)), gamma I),$))

它在 $gamma >= rho lambda_max(A^top A)$ 时半正定。令

#align(center, math.equation(block: true, numbering: none, $L_rho (x, u) = sum_(i=1)^m f_i (x_i) + ⟨u, A x - c⟩ + rho/2 norm(A x - c)^2.$))

令 $x_((-i))^k$ 表示 $x^k$ 中除 $x_i^k$ 外的所有分量。则 FLiP-ADMM 为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x_i in RR^(p_i)) {L_rho (x_i, x_((-i))^k, u^k) + gamma/2 norm(x_i - x_i^k)^2} quad (i = 1, dots, m); quad u^(k+1) = u^k + phi rho(A x^(k+1) - c).$))

该方法称为 Jacobi 邻近 ADMM，类比于数值线性代数中的 Jacobi 方法；对 $i = 1, dots, m$，$x_i^(k+1)$ 的更新保持其他块为较旧的副本 $x_j^k$（$j != i$）。步长要求在 $gamma >= rho lambda_max(A^top A)$ 且 $phi in (0, 2)$ 时满足。

$P$ 的非对角块移除了 $x$-各块之间的相互作用，从而允许 $x$-更新分裂。虽然我们对 $P$ 的对角块使用了 $gamma I$，其他选择也是可能的；粗略地说，它们只需足够正以确保 $P$ 半正定。在习题 8.3 中，我们使用不同的对角块来执行带 Jacobi ADMM 的线性化。

*哑变量。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_((x_1, dots, x_m) in RR^p, y in RR^n) sum_(i=1)^m f_i (x_i) + g(y) quad "s.t." quad A x + y = c.$))

引入哑变量 $z_1, dots, z_m$ 并消去 $y$，得到等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_((x_1, dots, x_m) in RR^p, z_1, dots, z_m in RR^n) sum_(i=1)^m f_i (x_i) + g(c - sum_(i=1)^m z_i) quad "s.t." quad A_(:,i) x_i - z_i = 0 quad (i = 1, dots, m).$))

我们应用 FLiP-ADMM，取 $P = 0$、$Q = 0$、无函数线性化，且初始 $u$-变量满足 $u_1^0 = dots.c = u_m^0$。则可证明 $u_1^k = dots.c = u_m^k$（$k = 1, dots, m$），且迭代简化为

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) in argmin_(x_i in RR^(p_i)) {f_i (x_i) + ⟨u^k/m + rho/m (A x^k - z_"sum"^k), A_(:,i) x_i⟩ + rho/2 norm(A_(:,i)(x_i - x_i^k))^2} quad (i = 1, dots, m); \
  z_"sum"^(k+1) = c - Prox_((m\/rho) g)(c - A x^(k+1) - u^k/rho); quad u^(k+1) = u^k + phi rho/m (A x^(k+1) - z_"sum"^(k+1)).$))

步长要求为 $phi in (0, (1 + sqrt(5))\/2)$。

=== 共识技巧

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) sum_(i=1)^n f_i (x).$))

利用共识技巧得到等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_n, z in RR^p) sum_(i=1)^n f_i (x_i) quad "s.t." quad x_i = z quad (i = 1, dots, n).$))

这里 $x_i in RR^p$ 是 $x in RR^p$ 的一个副本。应用 FLiP-ADMM，取 $P = 0$、$Q = 0$、无函数线性化，且初始 $u$-变量满足 $u_1^0 + dots.c + u_n^0 = 0$，得

#align(center, math.equation(block: true, numbering: none, $x_i^(k+1) = argmin_(x in RR^p) {f_i (x) + ⟨u_i^k, x⟩ + rho/2 norm(x - z^k)^2} quad (i = 1, dots, n); quad z^(k+1) = 1/n sum_(i=1)^n x_i^(k+1); quad u_i^(k+1) = u_i^k + phi rho(x_i^(k+1) - z^(k+1)) quad (i = 1, dots, n).$))

步长要求为 $phi in (0, (1 + sqrt(5))\/2)$。需要说明，每个 $x_i$ 表示整个 $x$ 的一个副本，因此具有相同维数。这与 §8.2.3 的块分裂形成对比，那里每个 $x_i$ 只表示 $x$ 的一个块。

在这一版本的共识技巧中，我们约束 $x_1, dots, x_n$ 等于单个 $z$。一般地，可以有多个通过图结构相互关联的 $z$-变量。我们将在 §11 的去中心化优化语境中进一步探讨这一技巧。

=== 2-1-2 ADMM

考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f(x) + g(y) quad "s.t." quad A x + B y = c.$))

假设 $g$ 是带仿射约束的强凸二次函数，即

#align(center, math.equation(block: true, numbering: none, $g(y) = y^top M y + mu^top y + delta_({y in RR^q | N y = nu})(y)$))

对某个正定矩阵 $M in RR^(q times q)$、$N in RR^(s times q)$ 与 $nu in R(N)$。若没有仿射约束，令 $s = 0$。定义 $L_rho (x, y, u) = f(x) + g(y) + ⟨u, A x + B y - c⟩ + rho/2 norm(A x + B y - c)^2$。

我们称方法

#align(center, math.equation(block: true, numbering: none, $y^(k+1\/2) = argmin_(y in RR^q) L_rho (x^k, y, u^k); quad x^(k+1) in argmin_(x in RR^p) L_rho (x, y^(k+1\/2), u^k); quad y^(k+1) = argmin_(y in RR^q) L_rho (x^(k+1), y, u^k); quad u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c)$))

为 2-1-2 ADMM。我们很快会证明，2-1-2 ADMM 是 FLiP-ADMM 的实例，其步长要求为 $phi in (0, 2)$。

*推导。* 如我们在习题 8.10 中证明的，$y$-更新可以表示为

#align(center, math.equation(block: true, numbering: none, $y(x) = argmin_y L_rho (x, y, u^k) = -T B^top A x + t(u^k),$))

其中 $T in RR^(q times q)$ 对称半正定，$t$ 是某个函数。考虑 FLiP-ADMM

$ (x^(k+1), y^(k+1)) in argmin_(x in RR^p, y in RR^q) {L_rho (x, y, u^k) + rho/2 norm(x - x^k)_P^2}; quad u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c), $ <eq-212-flip>

取 $P = A^top B T B^top A$。（在这一 FLiP-ADMM 实例中没有第二个原变量块，因此没有交替更新。）步长要求为 $phi in (0, 2)$。最优性条件为

#align(center, math.equation(block: true, numbering: none, $0 in partial f(x^(k+1)) + A^top u^k + rho(A x^(k+1) + B y^(k+1) - c) + rho A^top B T B^top A(x^(k+1) - x^k); quad y^(k+1) = -T B^top A x^(k+1) + t(u^k).$))

另一方面，2-1-2 ADMM 的最优性条件为

#align(center, math.equation(block: true, numbering: none, $y^(k+1\/2) = -T B^top A x^k + t(u^k); quad 0 in partial f(x^(k+1)) + A^top u^k + rho(A x^(k+1) + B y^(k+1\/2) - c); quad y^(k+1) = -T B^top A x^(k+1) + t(u^k).$))

消去 $y^(k+1\/2)$ 得到与 (8.10) 相同的最优性条件。因此，2-1-2 ADMM 与 FLiP-ADMM (8.10) 在共享同一迭代点集合 $(x^k, y^k)$ 的意义下等价。

=== Trip-ADMM

考虑更一般的问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (C x) + f_2 (x) + g_1 (D y) + g_2 (y) quad "s.t." quad A x + B y = c,$))

其中 $C in RR^(r times p)$、$D in RR^(s times q)$。我们可以用如下方法求解该问题：

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = x^k - sigma(C^top v^k + nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)); quad v^(k+1) = Prox_(tau f_1^*)(v^k + tau C x^(k+1\/2)); quad x^(k+1) = x^(k+1\/2) - sigma C^top (v^(k+1) - v^k); \
  y^(k+1\/2) = y^k - sigma(D^top w^k + nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)); quad w^(k+1) = Prox_(tau g_1^*)(w^k + tau D y^(k+1\/2)); quad y^(k+1) = y^(k+1\/2) - sigma D^top (w^(k+1) - w^k); \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c),$))

我们称之为三重线性化 ADMM（Trip-ADMM）。步长要求在 $rho > 0$、$sigma > 0$、$tau > 0$ 且

#align(center, math.equation(block: true, numbering: none, $1 >= sigma rho lambda_max(A^top A) + sigma L_f, quad 1 >= sigma rho lambda_max(B^top B) + 3 sigma L_g, quad 1 >= sigma tau lambda_max(C C^top), quad 1 >= sigma tau lambda_max(D D^top)$))

时满足；在完全对偶下，有

#align(center, math.equation(block: true, numbering: none, $f_1 (C x^k - sigma tilde(C)^top tilde(C)(v^(k+1) - v^k)) + f_2 (x^k) + g_1 (D y^k - sigma tilde(D)^top tilde(D)(w^(k+1) - w^k)) + g_2 (y^k) -> f_1 (C x^?) + f_2 (x^?) + g_1 (D y^?) + g_2 (y^?); quad tilde(C)^top tilde(C)(v^(k+1) - v^k) -> 0, tilde(D)^top tilde(D)(w^(k+1) - w^k) -> 0, A x^k + B y^k - c -> 0.$))

*推导。* 首先证明：对任意 $RR^n$ 上的 CCP 函数 $h$ 与 $A in RR^(m times n)$，只要 $mu^+$ 的 argmin 存在，就有

$ cases(mu^+ in argmin_(mu in RR^m) {h^*(mu) - ⟨z_0, A^top mu⟩ + alpha/2 norm(A^top mu)_2^2}, x^+ = z_0 - alpha A^top mu^+) => x^+ = argmin_(x in RR^n) {h(A x) + 1/(2 alpha) norm(x - z_0)^2}. $ <eq-trip-prox>

这来自

#align(center, math.equation(block: true, numbering: none, $x^+ = z_0 - alpha A^top mu^+, mu^+ "是 argmin" <==> x^+ = z_0 - alpha A^top mu^+, partial h^*(mu^+) - A z_0 + alpha A A^top mu^+ ∋ 0 <==> x^+ = z_0 - alpha A^top mu^+, partial h^*(mu^+) ∋ A x^+ <==> A^top mu^+ + 1/alpha (x^+ - z_0) = 0, mu^+ in partial h(A x^+) <==> A^top partial h(A x^+) + 1/alpha (x^+ - z_0) ∋ 0 => x^+ "是 argmin."$))

现在开始推导。考虑等价问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, tilde(x) in RR^r, y in RR^q, tilde(y) in RR^s) f_1 (C x + tilde(C) tilde(x)) + f_2 (x) + g_1 (D y + tilde(D) tilde(y)) + g_2 (y) quad "s.t." quad A x + B y = c, quad 1/√(rho sigma) tilde(x) = 0, quad 1/√(rho sigma) tilde(y) = 0,$))

其中 $tilde(C) in RR^(r times r)$、$tilde(D) in RR^(s times s)$。应用于该问题的 FLiP-ADMM 为

#align(center, math.equation(block: true, numbering: none, $(x^(k+1), tilde(x)^(k+1)) in argmin_(x in RR^p, tilde(x) in RR^r) {f_1 (C x + tilde(C) tilde(x)) + ⟨nabla f_2 (x^k) + A^top u^k, x⟩ + 1/√(rho sigma) ⟨tilde(u)_x^k, tilde(x)⟩ + rho/2 norm(A x + B y^k - c)^2 + 1/(2 sigma) norm(tilde(x))^2 + 1/2 norm(x - x^k)_P^2 + 1/2 norm(x - x^k)_(tilde(P))^2}; \
  (y^(k+1), tilde(y)^(k+1)) in argmin_(y in RR^q, tilde(y) in RR^s) {g_1 (D y + tilde(D) tilde(y)) + ⟨nabla g_2 (y^k) + B^top u^k, y⟩ + 1/√(rho sigma) ⟨tilde(u)_y^k, tilde(y)⟩ + rho/2 norm(A x^(k+1) + B y - c)^2 + 1/(2 sigma) norm(tilde(y))^2 + 1/2 norm(y - y^k)_Q^2 + 1/2 norm(tilde(y) - tilde(y)^k)_(tilde(Q))^2}; \
  u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c); quad tilde(u)_x^(k+1) = tilde(u)_x^k + phi sqrt(rho\/sigma) tilde(x)^(k+1); quad tilde(u)_y^(k+1) = tilde(u)_y^k + phi sqrt(rho\/sigma) tilde(y)^(k+1).$))

令 $phi = 1$、$P = 1\/sigma I - rho A^top A$、$tilde(P) = 0$、$Q = 1\/sigma I - rho B^top B$、$tilde(Q) = 0$。则得

#align(center, math.equation(block: true, numbering: none, $(x^(k+1), tilde(x)^(k+1)) in argmin_(x, tilde(x)) {f_1 (C x + tilde(C) tilde(x)) + 1/(2 sigma) norm(tilde(x) + sqrt(sigma\/rho) tilde(u)_x^k)^2 + 1/(2 sigma) norm(x - x^k + sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)))^2}; \
  (y^(k+1), tilde(y)^(k+1)) in argmin_(y, tilde(y)) {g_1 (D y + tilde(D) tilde(y)) + 1/(2 sigma) norm(tilde(y) + sqrt(sigma\/rho) tilde(u)_y^k)^2 + 1/(2 sigma) norm(y - y^k + sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)))^2}; \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c); quad tilde(u)_x^(k+1) = tilde(u)_x^k + sqrt(rho\/sigma) tilde(x)^(k+1); quad tilde(u)_y^(k+1) = tilde(u)_y^k + sqrt(rho\/sigma) tilde(y)^(k+1).$))

利用 (8.11)，得

#align(center, math.equation(block: true, numbering: none, $v^(k+1) = argmin_(v in RR^r) {f_1^*(v) + ⟨sqrt(sigma\/rho) tilde(u)_x^k, tilde(C)^top v⟩ + sigma/2 norm(C^top v)^2 + sigma/2 norm(tilde(C)^top v)^2 - ⟨x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)), C^top v⟩}; \
  x^(k+1) = x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)) - sigma C^top v^(k+1); quad tilde(x)^(k+1) = -sqrt(sigma\/rho) tilde(u)_x^k - sigma tilde(C)^top v^(k+1); \
  w^(k+1) = argmin_(w in RR^s) {g_1^*(w) + ⟨sqrt(sigma\/rho) tilde(u)_y^k, tilde(D)^top w⟩ + sigma/2 norm(D^top w)^2 + sigma/2 norm(tilde(D)^top w)^2 - ⟨y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)), D^top w⟩}; \
  y^(k+1) = y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)) - sigma D^top w^(k+1); quad tilde(y)^(k+1) = -sqrt(sigma\/rho) tilde(u)_y^k - sigma tilde(D)^top w^(k+1); \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c); quad tilde(u)_x^(k+1) = tilde(u)_x^k + sqrt(rho\/sigma) tilde(x)^(k+1) = -sqrt(rho sigma) tilde(C)^top v^(k+1); quad tilde(u)_y^(k+1) = tilde(u)_y^k + sqrt(rho\/sigma) tilde(y)^(k+1) = -sqrt(rho sigma) tilde(D)^top w^(k+1).$))

消去部分变量，得

#align(center, math.equation(block: true, numbering: none, $v^(k+1) = argmin_(v in RR^r) {f_1^*(v) - sigma ⟨v^k, tilde(C) tilde(C)^top v⟩ + sigma/2 norm(C^top v)^2 + sigma/2 norm(tilde(C)^top v)^2 - ⟨x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)), C^top v⟩}; \
  x^(k+1) = x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)) + C^top v^(k+1); \
  w^(k+1) = argmin_(w in RR^s) {g_1^*(w) - sigma ⟨w^k, tilde(D) tilde(D)^top w⟩ + sigma/2 norm(D^top w)^2 + sigma/2 norm(tilde(D)^top w)^2 - ⟨y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)), D^top w⟩}; \
  y^(k+1) = y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)) + D^top w^(k+1); \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c).$))

接下来令 $tilde(C) tilde(C)^top = 1\/(tau sigma) I - C C^top$、$tilde(D) tilde(D)^top = 1\/(tau sigma) I - D D^top$，得

#align(center, math.equation(block: true, numbering: none, $v^(k+1) = Prox_(tau f_1^*)(v^k + tau C(x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)) + C^top v^k)); \
  x^(k+1) = x^k - sigma(nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)) + C^top v^(k+1); \
  w^(k+1) = Prox_(tau g_1^*)(w^k + tau D(y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)) + D^top w^k)); \
  y^(k+1) = y^k - sigma(nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)) + D^top w^(k+1); \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c).$))

极小化子问题可解，因为它们是 CCP 函数 $f_1$ 与 $g_1$ 的邻近算子求值。进一步化简得

#align(center, math.equation(block: true, numbering: none, $x^(k+1\/2) = x^k - sigma(C^top v^k + nabla f_2 (x^k) + A^top u^k + rho A^top (A x^k + B y^k - c)); quad v^(k+1) = Prox_(tau f_1^*)(v^k + tau C x^(k+1\/2)); quad x^(k+1) = x^(k+1\/2) - sigma C^top (v^(k+1) - v^k); \
  y^(k+1\/2) = y^k - sigma(D^top w^k + nabla g_2 (y^k) + B^top u^k + rho B^top (A x^(k+1) + B y^k - c)); quad w^(k+1) = Prox_(tau g_1^*)(w^k + tau D y^(k+1\/2)); quad y^(k+1) = y^(k+1\/2) - sigma D^top (w^(k+1) - w^k); \
  u^(k+1) = u^k + rho(A x^(k+1) + B y^(k+1) - c).$))

== Bregman 方法

一类称为 Bregman 方法的方法在图像处理社区中得到发展与推广。后来人们发现 Bregman 方法与乘子法及 ADMM 有关。本节简要描述这一关系。

*Bregman 距离。* 设 $f$ 是 CCP 函数。当 $f$ 可微时，定义 $f$-诱导的 Bregman 距离或 Bregman 散度

#align(center, math.equation(block: true, numbering: none, $D_f (x, y) = f(x) - f(y) - ⟨nabla f(y), x - y⟩.$))

当 $f$ 不可微时，使用

#align(center, math.equation(block: true, numbering: none, $D_f^v (x, y) = f(x) - f(y) - ⟨v, x - y⟩,$))

其中 $v in partial f(y)$。

$D_f$ 推广平方欧几里得距离，因为当 $f(x) = norm(x)^2$ 时 $D_f (x, y) = norm(x - y)^2$。由 $f$ 的凸性有 $D_f (x, y) >= 0$。然而尽管名为“距离”，Bregman“距离”并不是数学距离（度量）。特别地，$D_f (x, y)$ 可能不等于 $D_f (y, x)$，并且对 $x != y$ 可能有 $D_f (x, y) = 0$。

*Bregman 方法与乘子法。* 考虑问题

$ argmin_(x in RR^n) f(x) quad "s.t." quad A x = b, $ <eq-bregman-primal>

其中 $f$ 是 CCP 函数，$A in RR^(m times n)$，$b in RR^m$。令 $h(x) = hat(h)(A x - b)$，其中 $hat(h)$ 是某个可微 CCP 函数，满足 $hat(h)(0) = 0$ 且对 $u != 0$ 有 $hat(h)(u) > 0$。当 $f$ 可微时，Bregman 方法为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_(x in RR^n) {D_f (x, x^k) + rho h(x)},$))

其中 $rho$ 是标量。当 $f$ 不可微时，Bregman 方法为

#align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_(x in RR^n) {D_f^(v^k)(x, x^k) + rho h(x)}; quad v^(k+1) = v^k - rho nabla h(x^(k+1)),$))

其中 $v^0 in partial f(x^0)$。第一步的最优性条件保证 $v^(k+1) = v^k - rho nabla h(x^(k+1)) in partial f(x^(k+1))$。由于 argmin 仅通过 $v^k in partial f(x^k)$ 依赖于 $x^k$，我们可以在不显式指定 $x^0$ 的情况下任取 $v^0 in ran(partial f)$。该方法在某些温和条件下收敛。

当 $h(x) = 1\/2 norm(A x - b)^2$ 时，带变量替换 $v^k = -A^top u^k$ 的 Bregman 方法与乘子法一致：

#align(center, math.equation(block: true, numbering: none, $x^(k+1) in argmin_(x in RR^n) {f(x) + ⟨u^k, A x⟩ + rho/2 norm(A x - b)^2}; quad u^(k+1) = u^k + rho(A x^(k+1) - b).$))

*分裂 Bregman 方法与 ADMM。* 考虑问题

#align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f(x) + g(y) quad "s.t." quad A x + y = c,$))

其中 $f$ 与 $g$ 是 CCP 函数，$A in RR^(q times p)$，$c in RR^q$。令 $h(x) = 1\/2 norm(A x + y - c)^2$，把 Bregman 方法应用于 $f(x) + g(y)$，得

#align(center, math.equation(block: true, numbering: none, $(x^(k+1), y^(k+1)) in argmin_(x in RR^p, y in RR^q) {D_f^(v^k)(x, x^k) + D_g^(u^k)(y, y^k) + rho/2 norm(A x + y - b)^2}; quad v^(k+1) = v^k - rho A^top (A x^(k+1) + y^(k+1) - c); quad u^(k+1) = u^k - rho(A x^(k+1) + y^(k+1) - c).$))

利用 $v^k = A^top u^k$ 消去 $v^k$，得

#align(center, math.equation(block: true, numbering: none, $(x^(k+1), y^(k+1)) in argmin_(x in RR^p, y in RR^q) {f(x) + g(y) - ⟨u^k, A x + y⟩ + rho/2 norm(A x + y - c)^2}; quad u^(k+1) = u^k - rho(A x^(k+1) + y^(k+1) - c).$))

分裂 Bregman 方法通过交替更新近似计算 $x^(k+1)$ 与 $y^(k+1)$。当只执行一次先 $x$ 后 $y$ 的顺序极小化时，分裂 Bregman 方法与 ADMM 一致。

*结论。* 本节建立了 FLiP-ADMM 的收敛性，并给出了把该方法应用于范围广泛问题的技巧。习题进一步说明，这些模块化技巧可以组合起来求解具有复杂结构的问题。

FLiP-ADMM 的分析与第一部分不同；在第一部分中，我们把包括 ADMM 类方法在内的各种方法推导为单调算子方法的实例。分析经典 ADMM 有两种不同的进路。第一种是从 DRS 推导 ADMM，如我们在 §3 中所做。这一进路会导出一个可能的中间对偶变量更新，如我们在习题 8.1 中所讨论。第二种是构造 Lyapunov 函数并直接分析收敛性。这一进路会导出一个可能的对偶外推参数 $phi$。据我们所知，完全一般的 FLiP-ADMM 无法归约为单调算子分裂方法，因此必须用 Lyapunov 函数直接分析。

ADMM 类方法是“分裂方法”，因为它们把优化问题分解为更小、更简单的片段并分别操作。它们与单调算子方法紧密相关，尽管严格来说它们本身并不是单调算子方法。

#unnumhead[文献注记]

*FLiP-ADMM。* 作为 ADMM 类方法的各个组成部分，对偶外推参数、函数线性化与邻近项都是已知技术；FLiP-ADMM 只是把它们组合起来。在已发表的 ADMM 类方法中，Gao、Xu 与 Zhang 的随机原–对偶块坐标更新方法（RPDBU）[184] 与 FLiP-ADMM 最为相似。RPDBU 允许 $x$- 与 $y$-更新以随机坐标更新的方式部分更新，但不包含对偶外推参数。

*早期发展。* ADMM 可以追溯到 20 世纪 70 年代。当 Glowinski 与 Marroco 研究形如

$ argmin_(v in cal(V)) f(A v) + g(v) $ <eq-gm-orig>

的非线性 Dirichlet 问题时，他们把它重新表述为

$ argmin_(u in A cal(V), v in cal(V)) f(u) + g(v) quad "s.t." quad u - A v = 0 $ <eq-gm-reform>

并应用 Hestenes 与 Powell 的增广 Lagrangian 法（ALM）[186, 325]。在 [174] 中，Glowinski 与 Marroco 提出通过交替更新 $u$ 与 $v$ 并固定 Lagrange 乘子直到满足停止准则来求解 ALM 子问题。他们的方法暗示了 ADMM。针对 (8.14) 的 ADMM 最早由 Gabay 与 Mercier 给出并附有收敛性证明 [175, 算法 3.4]。他们把算法的无证明数值实验归功于 [173]。Gabay 与 Mercier 的证明假设 $g$ 是线性的，并建立了对 $phi in (0, 2)$ 的对偶迭代点子列收敛性。当目标函数可微时，他们得到了对偶迭代点的收敛性。随后 Glowinski 与 Fortin [155] 向前迈出一大步，研究了普遍凸的 $f$ 与 $g$。他们对 $phi in (0, (sqrt(5) + 1)\/2)$ 证明了对偶迭代点的子列收敛性。后来利用 [304]，Glowinski 与 Le Tallec 得到了对偶迭代点的收敛性（在无穷维 Hilbert 空间中是弱收敛）[172]。Bertsekas 与 Tsitsiklis 也在 [72, §3.4] 中给出了证明。

*与 DRS 的关系。* 在 [365] 中，Rockafellar 证明了线性约束凸问题的 ALM 是对其对偶问题应用的邻近点法，即“ALM = 对偶上的 PPM”。Gabay [163] 把这一结果推广为“ADMM = 对偶上的 DRS”以及“PRS-ADMM = 对偶上的 PRS”。（我们在习题 8.1 中讨论 PRS-ADMM。）沿用 Gabay 在 [163] 中的命名，许多数值分析学者分别把 ALM、ADMM 与 PRS-ADMM 称为 ALG1、ALG2 与 ALG3。利用这一刻画，Eckstein 把 ADMM 推广到允许不精确求解子问题 [143, 命题 4.7]。

尽管 ADMM 等价于应用于对偶的 DRS，人们仍然可以直接把 ADMM 应用于对偶。Eckstein [143, 第 3.5 章] 证明了当 $A = I$ 时 ADMM 等价于应用于原问题的 DRS；Eckstein 与 Fukushima [147] 对某些特殊问题证明了同样的结论；Yan 与 Yin [481] 把他们的结果推广到一般 ADMM。

*更新次序。* 交换 ADMM 两个子问题的更新次序一般会导出不同的迭代点；Bauschke 与 Moursi 研究了迭代点对这一次序的依赖 [53]。Yan 与 Yin [481] 证明，若其中一个函数是二次函数，则两种次序生成的迭代点事实上等价。虽然两种次序中的任一种都导致收敛，但反复切换次序会导致发散，[481] 中的例子说明了这一点。Sun、Luo 与 Ye [397] 证明，对于求解线性方程组，随机排列次序下的 ADMM 在期望意义下收敛。

*参数选择。* 如何最优选择标量参数 $phi$ 与 $rho$ 这一一般问题仍是开放的。Ghadimi、Teixeira、Shames 与 Johansson 针对 $ell_2$ 正则化且带约束的二次规划这一特定问题刻画了最优参数 [181]。已有大量工作提出在各种设定下自适应调节 $rho$ 的方法 [208, 453, 459, 460, 461]。

*对偶外推参数。* $phi in (0, (1 + sqrt(5))\/2)$（即对偶外推参数的黄金比范围）的首次出现归功于 Fortin 与 Glowinski [155, 170]。Xu 证明同一黄金比范围可用于邻近 ADMM [462]。Tao 与 Yuan 证明，当 $f$ 与 $g$ 都是二次函数时，参数范围可扩展到 $phi in (0, 2)$ [437]。

*技巧。* Rockafellar 提出了乘子邻近法 [364]。Chen 与 Teboulle 提出了预测–校正乘子邻近法 [113]。Shefi 与 Teboulle [407] 后来指出 Chen–Teboulle 方法是我们所称线性化乘子法的实例。Eckstein 提出了邻近 ADMM，并证明它是应用于鞍次微分的 Douglas–Rachford 分裂 [144]。He、Liao、Han 与 Yang 进一步推广了邻近 ADMM [193]。然而，我们所称的“线性化技巧”——精心选择邻近项以消去并线性化二次项——在这些论文发表时很可能尚不为人知。线性化技巧的首次明确描述归功于 Deng 与 Yin [138] 以及 Shefi 与 Teboulle [407] 的同期工作。

ADMM 中的部分线性化最早由 Deng 与 Yin 提出 [138]，并由 Ryu、Ko 与 Won 应用于 CT 与 PET 成像 [349]。特别地，例 8.1 中呈现的方法是 [349] 的近似循环分裂。ADMM 中的函数线性化最早由 Yang 与 Zhang 提出 [484]；他们把函数线性化应用于一个二次子问题。Lin、Ma 与 Zhang [245] 把函数线性化应用于 ADMM 类方法中的一般光滑凸函数。Banert、Boţ 与 Csetnek [17] 对带 $B = I$ 的邻近 ADMM 中的一个函数应用了函数线性化。Gao、Xu 与 Zhang 对 $x$- 与 $y$-两个子问题都应用了函数线性化 [184]。

Jacobi-ADMM 最早在 [128, 168, 187, 421, 201, 48] 中提出。类似但不同的方法在 [436, 455, 448] 中被提出和分析。2-1-2 技巧最早由 Sun、Toh、Yang 与 Li 在 [413, 253] 中提出。他们还证明这一技巧可以应用两次，并且可以与线性化结合，正如我们在习题 8.11 与 8.12 中所做。2-1-2 技巧也被用作 Li、Sun 与 Toh 的对称 Gauss–Seidel ADMM 的基础 [254]。

*三块与多块 ADMM。* 自 2010 年代初以来，人们一直试图把 ADMM 推广到三个或更多原变量块。Chen、He、Ye 与 Yuan [91] 证明，采用顺序更新的 ADMM 直接推广到三块并不收敛。另一方面，多块推广在附加假设或修改下确实收敛 [198, 202, 111, 243, 252, 397, 244, 192, 109, 140, 199, 254, 465]。

利用 §8.2.3 的重表述，多块 ADMM 设定可以用已有的 ADMM 类方法求解，但寻找对多块 ADMM 设定收敛快的方法仍是一个开放问题。P. Xiao、Z. Xiao 与 Sun 2019 年的工作 [465] 就这一主题给出了极好的讨论，并实验比较了三种有竞争力的方法：He、Tao 与 Yuan 的高斯回代 ADMM [198, 199]，Li、Sun、Toh 与 Chen 的对称 Gauss–Seidel ADMM [109, 254]，以及 Sun、Luo 与 Ye 的 RP-ADMM [397]。

*应用。* 在图像处理中，Wang、Yang、Yin 与 Zhang [457] 用 (8.14) 表述了带全变差的去模糊问题，使两个子问题都有闭式解；然而他们的方法是不精确 ALM 而非 ADMM。在压缩感知中，Yang 与 Zhang [484] 把 ADMM 应用于 $ell_1$-优化。Wen、Goldfarb 与 Yin [447] 用 ADMM 求解半定规划与锥规划问题，O'Donoghue、Chu、Parikh 与 Boyd [302] 把 ADMM 应用于锥规划的自对偶齐次嵌入重表述。Lin、Ma、Ye 与 Zhang [241] 把 ADMM 用于线性规划的障碍形式。Yuan 与 Yang [480, 479] 用 ADMM 恢复矩阵的稀疏与低秩分量。Yuan [478] 用 ADMM 进行协方差矩阵选择。Ma、Xue 与 Zou [284] 用 ADMM 进行图模型选择。Liu 等人 [240] 用 ADMM 进行度量学习。由于其流行，ADMM 还有众多其他应用。

*与 Bregman 方法的关系。* Bregman 方法相继极小化一系列 Bregman 距离，而不是更新 Lagrange 乘子。Osher 等人 [300] 在图像处理语境中提出了 Bregman 方法，用于寻找 ${x | norm(A x - b) <= epsilon}$ 中某个小 $epsilon > 0$ 下的元素，作为原图像的良好重建。这一动机解释了为什么 Bregman 方法看起来像是在极小化 $h$ 而非极小化 $f$。Osher 等人在 [300] 中证明 $h(x^k) -> argmin h$ 单调成立。Yin、Osher、Goldfarb 与 Darbon 证明了 Bregman 方法收敛到优化问题的解 [474, 第 5.1、5.2 节]，并论证在变量替换下该方法等价于乘子法（更一般地，等价于增广 Lagrangian 法）[474, 第 3.4 节]。在 [474, 第 5.3 节] 中，他们引入了线性化 Bregman 迭代。线性化 Bregman 与线性化乘子法都具有更简单的子问题，但它们并不等价。Goldstein 与 Osher [176] 引入了分裂 Bregman 方法（在变量替换下等价于乘子法），并报告了“单趟”下极佳的经验性能，其中单趟对 (8.14) 等价于 ADMM。Zhang、Burger 与 Osher [488] 线性化了一个分裂 Bregman 子问题，得到对 (8.14) 等价于线性化 ADMM 的方法。这些工作帮助推广了图像处理中的 ADMM 类方法。关于 Bregman 方法的其他收敛结果，一般设定见 [300]，$ell_1$-范数与分段线性函数见 [474, 473]，另见 [213]。

*其他 ADMM 类方法。* Wang 与 Banerjee [446] 把 ADMM 推广到在线设定。Suzuki [414] 以及 Ouyang、He、Tran 与 Gray [303] 同时把 ADMM 推广到随机抽样。Suzuki [415]、Zhong 与 Kwok [492] 以及 Zheng 与 Kwok [493] 提出了使用方差缩减技术的加速随机 ADMM。Yi 与 Pavel [475] 把 ADMM 应用于计算广义 Nash 均衡。Chen、Chan、Ma 与 Yang [80] 以及 Boţ、Csetnek 与 Hendrich [25] 提出了带惯性加速的 ADMM 与 DRS。

*收敛速率。* 研究者使用了不同的量来度量 ADMM 的收敛速率。He 与 Yuan [203] 建立了 $O(1\/k)$ 速率，应用于 ADMM 的变分不等式最优性条件的违反量。Monterio 与 Svaiter [282] 给出了另一个 $O(1\/k)$ 速率，应用于某些近似次梯度及其近似水平的大小。Shefi 与 Teboulle [407] 分析了邻近与线性化 ADMM 的收敛速率。He 与 Yuan [204] 证明不动点残差以 $O(1\/k)$ 速率衰减。Davis 与 Yin [137, 139] 给出了对应于不同光滑性与强凸性假设的函数值与约束违反量的全面速率清单。他们还把某些设定的 $O(1\/k)$ 速率改进为 $o(1\/k)$，并通过扩展 [18] 的例子建立了 $o(1\/k)$ 速率的紧性。Lin、Ma 与 Zhang [243] 给出了该速率对多块 ADMM 成立的条件。Deng、Lai、Peng 与 Yin 为 Jacobi-ADMM 建立了 $o(1\/k)$ 速率 [128]。

在附加假设下，可以修改 ADMM 以达到加速的次线性速率。假设 $f$ 与 $g$ 强凸，Goldstein、O'Donoghue、Setzer 与 Baraniuk [178] 使用修改的 ADMM 达到 $O(1\/k^2)$ 速率。Ouyang、Chen、Lan 与 Pasiliao [301] 引入了加速线性化 ADMM，它也线性化一个目标函数 $f$。假设 $f$ 是 $L_f$-Lipschitz 可微的，他们建立了形如 $O(L_g\/k^2 + C\/k)$ 的速率，其中 $C$ 包含不依赖于 $L_g$ 的量。Xu [464] 提出了修改的线性化 ADMM，在 $f$ 或 $g_1 + g_2$ 强凸时达到 $O(1\/k^2)$ 速率。他的方法线性化 Lipschitz 可微函数 $g_2$。

在不同假设组合下，ADMM 线性收敛。Deng 与 Yin [138] 证明了四种组合下 ADMM 的线性收敛，Davis 与 Yin [139, §6] 发现了更多组合。Giselsson [164]、Giselsson 与 Boyd [165]、Moursi 与 Vandenberghe [283]，以及 Ryu、Taylor、Bergeling 与 Giselsson [374] 对某些组合得到了紧的线性速率。Hong 与 Luo [192] 在“误差界”条件下建立了多块 ADMM 的线性收敛。Lin、Ma 与 Zhang [242] 在某些强凸性、光滑性与秩条件下建立了多块 ADMM 的线性收敛。

ADMM 的线性收敛也针对特定问题类被研究过。Eckstein 与 Bertsekas [141] 对线性规划证明了它。Bauschke 等人 [18] 证明，对于求两个子空间的交点，ADMM 的线性速率是两个子空间之间 Friedrichs 角的余弦。Boley [56] 分析了应用于某些二次问题时 ADMM 在不同阶段的线性收敛。Raghunathan 与 Di Cairano [342] 把应用于带线性等式与界约束的二次规划的 ADMM 的线性速率与 Hessian 的谱及 Friedrichs 角联系起来。Aspelmeier、Charitha 与 Luke [3] 基于度量次正则性建立了最终线性收敛。Liang、Fadili 与 Peyré [231] 研究了局部线性收敛与流形识别。

*杂项。* Eckstein 证明了当完全对偶失败时，ADMM 在生成无界迭代点的意义下发散 [143, 命题 4.8]。已有大量工作刻画迭代点发散的方式，并利用发散迭代点识别病态问题 [342, 381, 42, 250, 351]。

给定 Douglas–Rachford 分裂算子 $T_"DRS"$，一般不存在函数 $f$ 使 $T_"DRS" = Prox_f$ [137]，但当它存在时称为 Douglas–Rachford 包络。Patrinos、Stella、Bemporad 与 Themelis 证明了在光滑性条件下 Douglas–Rachford 包络存在，并用它加速 DRS 与 ADMM [329, 428]。Liu 与 Yin [265] 给出了 Davis–Yin 包络存在的条件。

最后，Boyd 等人 [64]、Eckstein [145] 与 Glowinski [171] 的综述论文是极好的 ADMM 教程。

#unnumhead[习题]

#exer("8.1")[Peaceman–Rachford ADMM。在 §3 中，我们把 ADMM 推导为 DRS 的实例。也许会问：若我们使用 FPI $(1 - theta) bb(I) + theta bb(R)_(alpha partial tilde(f)) bb(R)_(alpha partial tilde(g))$，其中 $tilde(f)$ 与 $tilde(g)$ 如 §3.1 或 3.2 定义，$theta in (0, 1)$，会得到什么？我们会恢复黄金比 ADMM 吗？答案是否定的。证明我们反而得到

  #align(center, math.equation(block: true, numbering: none, $x^(k+1) = argmin_x L_alpha (x, y^k, u^k); quad u^(k+1\/2) = u^k + alpha(2 theta - 1)(A x^(k+1) + B y^k - c); quad y^(k+1) = argmin_y L_alpha (x^(k+1), y, u^(k+1\/2)); quad u^(k+1) = u^(k+1\/2) + alpha(A x^(k+1) + B y^(k+1) - c).$))

  当 $theta = 1$ 时，该方法称为 Peaceman–Rachford ADMM。尽管 Peaceman–Rachford ADMM 一般不收敛，但在附加假设下它可能比常规 ADMM 更快 [163, 194]。]

#exer("8.2")[给出例 8.1 的推导。
  *提示。* 首先证明 FLiP-ADMM 可以写成

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = Prox_((1\/rho) ell)(A x^k - b + xi^k/rho); quad z^(k+1) = Prox_((lambda\/rho) norm(dot)_1)(D y^k + zeta^k/rho); quad x^(k+1) = x^k - (gamma I + C)^(-1)(A^top (xi^k + rho(A x^k - b) - rho y^(k+1)) + D^top (zeta^k + rho D x^k - rho z^(k+1))); quad xi^(k+1) = xi^k + rho(A x^(k+1) - b - y^(k+1)); quad zeta^(k+1) = zeta^k + rho(D x^(k+1) - z^(k+1)),$))

  其中 $xi^(k+1)$ 与 $zeta^(k+1)$ 是对偶变量。然后应用 Moreau 恒等式 (2.12)。]

#exer("8.3")[Jacobi 双线性化 ADMM。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) sum_(i=1)^m (f_i (x_i) + h_i (x_i)) quad "s.t." quad A x = c,$))

  其中 $(x_1, dots, x_m) = x$，$f_1, dots, f_m$ 是可邻近化 CCP 函数，$h_1, dots, h_m$ 是可微 CCP 函数。找出一个类似于 Jacobi ADMM 的方法，利用 $f_1, dots, f_m$ 的邻近算子实现分裂的 $x$-更新。步长要求是什么？]

#exer("8.4")[Jacobi+1。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) sum_(i=1)^m f_i (x_i) + g(y) quad "s.t." quad A x + B y = c.$))

  找出一个类似于 Jacobi ADMM 的方法，先执行分裂的 $x$-更新，再执行 $y$-更新。步长要求是什么？]

#exer("8.5")[更多哑变量。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) sum_(i=1)^m f_i (x_i) + sum_(j=1)^ell g_j (y_j) quad "s.t." quad A x + B y = c,$))

  其中 $x = (x_1, dots, x_m)$，$x_i in RR^(p_i)$（$i = 1, dots, m$），$y = (y_1, dots, y_ell)$，$y_j in RR^(q_j)$（$j = 1, dots, ell$）。引入哑变量 $xi_1, dots, xi_m$ 与 $zeta_1, dots, zeta_ell$ 得到等价问题

  #align(center, math.equation(block: true, numbering: none, $argmin_((x_1, dots, x_m) in RR^p, (y_1, dots, y_ell) in RR^q, xi_1, dots, xi_m, zeta_1, dots, zeta_ell in RR^n) sum_(i=1)^m f_i (x_i) + sum_(j=1)^ell g_j (y_j) quad "s.t." quad A_(:,i) x_i = xi_i (i = 1, dots, m), quad B_(:,j) y_j = zeta_j (j = 1, dots, ell), quad sum_(i=1)^m xi_i + sum_(j=1)^ell zeta_j = c.$))

  找出一个具有分裂 $x$- 与 $y$-更新的 ADMM 类方法。特别地，对 $x$- 与 $zeta$-变量先更新、$y$- 与 $xi$-变量第二更新、对偶变量最后更新的 FLiP-ADMM 加以应用。步长要求是什么？]

#exer("8.6")[交换问题。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_m in RR^n) sum_(i=1)^m f_i (x_i) quad "s.t." quad x_1 + dots.c + x_m = b, quad x_1, dots, x_m >= 0.$))

  假设 $f_i$ 是 $L_f$-光滑且 CCP 函数，求值 $nabla f_i$ 高效（$i = 1, dots, m$）。给出一个高效求解该问题的 ADMM 类方法。步长要求是什么？
  *注记。* 该问题的经济学解释如下：有 $n$ 种商品，总量分别为 $b_1, dots, b_n$。有 $m$ 个主体在保持总量的前提下交换这些商品。主体的商品量不能为负。目标是寻找使所有主体总成本最小的最优交换。]

#exer("8.7")[规范共享问题。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_m in RR^n) f(sum_(i=1)^m x_i) + sum_(i=1)^m g_i (x_i).$))

  假设 $f, g_1, dots, g_m$ 是可邻近化 CCP 函数。给出一个高效求解该问题的 ADMM 类方法。步长要求是什么？
  *注记。* 该问题的经济学解释如下：有 $m$ 个主体共享 $n$ 种公共资源。公共共享成本由 $f$ 表示，个体成本由 $g_i$ 表示。例如，$f$ 可以表示污染的共享成本，而 $g_i$ 表示执行产生污染物行为所带来的个体成本（或负收益）。目标是极小化全局成本与所有个体成本之和。]

#exer("8.8")[模型并行与数据并行。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p) f(x) + g(A x - b),$))

  其中 $A in RR^(n times p)$、$b in RR^n$。把 $x in RR^p$ 划分为 $m$ 个互不重叠的块，大小为 $p_1, dots, p_m$，写 $x = (x_1, dots, x_m)$，其中 $x_i in RR^(p_i)$（$i = 1, dots, m$）。把 $z in RR^n$ 划分为 $ell$ 个互不重叠的块，大小为 $n_1, dots, n_ell$，写 $z = (z_1, dots, z_ell)$，其中 $z_j in RR^(n_j)$（$j = 1, dots, ell$）。假设 $f(x) = f_1 (x_1) + dots.c + f_m (x_m)$，其中 $f_1, dots, f_m$ 是 CCP 函数。假设 $g(z) = g_1 (z_1) + dots.c + g_ell (z_ell)$，其中 $g_1, dots, g_ell$ 是 CCP 函数。

  该问题等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_((x_1, dots, x_m) in RR^p, z in RR^n) sum_(i=1)^m f_i (x_i) + g(z - b) quad "s.t." quad sum_(i=1)^m A_(:,i) x_i = z,$))

  其中 $A = mat(A_(:,1), A_(:,2), dots.c, A_(:,m))$，$A x = A_(:,1) x_1 + A_(:,2) x_2 + dots.c + A_(:,m) x_m$。给出一个并行更新各块 $x_1, dots, x_m$ 的 ADMM 类方法。$x_i$ 的更新应访问数据 $A_(:,i)$（$i = 1, dots, m$）。步长要求是什么？

  现在重新定义 $x_1, dots, x_ell$ 与 $y$ 为 $x$ 的副本。该问题也等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_1, dots, x_ell, y in RR^p) sum_(j=1)^ell g_j (A_(j,:) x_j - b_j) + f(y) quad "s.t." quad x_j = y quad (j = 1, dots, ell),$))

  其中 $A = mat(A_(1,:); A_(2,:); dots.v; A_(ell,:))$，$A x = mat(A_(1,:) x; A_(2,:) x; dots.v; A_(ell,:) x)$。给出一个并行更新副本 $x_1, dots, x_ell$ 的 ADMM 类方法。$x_j$ 的更新应访问数据 $A_(j,:)$ 与 $b_j$（$j = 1, dots, ell$）。步长要求是什么？
  *注记。* 在机器学习语境中，我们说第一类方法利用了模型并行，第二类利用了数据并行。我们把 $(x_1, dots, x_m) = x$ 看作由 $x$ 表示的机器学习模型分解为 $m$ 块，把 $(A_(1,:), b_1), dots, (A_(ell,:), b_ell)$ 看作数据分解为 $ell$ 块。在模型并行中，第 $i$ 个并行进程使用所有数据块（但只使用与模型第 $i$ 块相关的数据）更新第 $i$ 块。在数据并行中，第 $j$ 个并行进程使用第 $j$ 块数据点 $(A_(j,:), b_j)$ 更新整个模型。]

#exer("8.9")[用图着色合并块。考虑多块 ADMM 表述

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) sum_(i=1)^m f_i (x_i) quad "s.t." quad sum_(i=1)^m A_(:,i) x_i = c.$))

  如 §8.2.3 所讨论，我们可以用若干利用块分裂的 ADMM 类方法求解该问题。然而这类方法可能较慢；经验上，使用邻近项或引入哑变量会拖慢迭代。另一方面，我们知道若各块正交，即对所有 $i != j$ 有 $A^top_(:,i) A_(:,j) = 0$，则经典 ADMM 具有分裂的 $x$-更新。

  考虑图 $G = (V, E)$，顶点集 $V = {1, dots, m}$ 表示各块。对边集 $E$，${i, j} in E$ 当且仅当 $i != j$ 且 $A^top_(:,i) A_(:,j) != 0$。假设 $G$ 有 2-着色，即可以把 $V$ 划分为 $V_1$ 与 $V_2$ 使得对 $k = 1, 2$，任意 $i, j in V_k$ 有 ${i, j} in.not E$。该问题等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) sum_(i in V_1) f_i (x_i) + sum_(i in V_2) f_i (x_i) quad "s.t." quad sum_(i in V_1) A_(:,i) x_i + sum_(i in V_2) A_(:,i) x_i = c.$))

  给出一个交替更新 $V_1$ 与 $V_2$ 中原变量块的 ADMM 类方法。步长要求是什么？

  接下来，假设 $G$ 有 $chi$-着色，即把 $V$ 划分为 $V_1, dots, V_chi$ 使得对 $k = 1, dots, chi$，任意 $i, j in V_k$ 有 ${i, j} in.not E$。该问题等价于

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) sum_(k=1)^chi sum_(i in V_k) f_i (x_i) quad "s.t." quad sum_(k=1)^chi sum_(i in V_k) A_(:,i) x_i = c.$))

  给出一个类似于 Jacobi ADMM 的 ADMM 类方法，并发更新 $V_1, dots, V_chi$ 中的原变量块。步长要求是什么？]

#exer("8.10")[带仿射约束的二次子问题。假设 $g_1$ 是带仿射约束的强凸二次函数，即

  #align(center, math.equation(block: true, numbering: none, $g_1 (y) = 1/2 y^top C y + ⟨d, y⟩ + delta_({y | E y = f})(y),$))

  其中 $C in RR^(q times q)$、$C succ 0$、$d in RR^q$、$E in RR^(s times q)$ 行线性无关，$f in RR^s$。当 $s = 0$ 时仿射约束消失。证明子问题

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = argmin_(y in RR^q) {g_1 (y) + ⟨nabla g_2 (y^k) + B^top u^k, y⟩ + rho/2 norm(A x^k + B y - c)^2 + 1/2 norm(y - y^k)_Q^2}$))

  的解由

  #align(center, math.equation(block: true, numbering: none, $y^(k+1) = -T (rho/2 B^top (A x^k + nabla g_2 (y^k) + B^top u^k - Q y^k - h))$))

  给出，其中 $T in RR^(q times q)$ 是某个对称半正定矩阵，$h = T(d - rho/2 B^top c) + M^(-1) E^top (E M^(-1) E^top)^(-1) f$，$M = C + Q + rho B^top B$。]

#exer("8.11")[带 2-1-2-4-3-4 更新的四块 ADMM。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x_1 in RR^(p_1), x_2 in RR^(p_2), x_3 in RR^(p_3), x_4 in RR^(p_4)) f_1 (x_1) + f_2 (x_2) + f_3 (x_3) + f_4 (x_4) quad "s.t." quad A_(:,1) x_1 + A_(:,2) x_2 + A_(:,3) x_3 + A_(:,4) x_4 = c,$))

  其中 $f_2$ 与 $f_4$ 是如习题 8.10 中带仿射约束的强凸二次函数。找出一个类似乎 §8.2.5 的 2-1-2 ADMM、按 $x_2 -> x_1 -> x_2 -> x_4 -> x_3 -> x_4$ 次序更新原变量块的 ADMM 类方法。步长要求是什么？]

#exer("8.12")[带 FLiP 的 2-1-2 ADMM。考虑问题

  #align(center, math.equation(block: true, numbering: none, $argmin_(x in RR^p, y in RR^q) f_1 (x) + g_1 (y) quad "s.t." quad A x + B y = c.$))

  假设 $g$ 是如习题 8.10 中带仿射约束的强凸二次函数。考虑带函数线性化与邻近项的 2-1-2 ADMM 方法：

  #align(center, math.equation(block: true, numbering: none, $y^(k+1\/2) = argmin_(y in RR^q) {g_1 (y) + ⟨nabla g_2 (y^k) + B^top u^k, y⟩ + rho/2 norm(A x^k + B y - c)^2 + 1/2 norm(y - y^k)_Q^2}; \
    x^(k+1) in argmin_(x in RR^p) {f_1 (x) + ⟨nabla f_2 (x^k) + A^top u^k, x⟩ + rho/2 norm(A x + B y^(k+1\/2) - c)^2 + 1/2 norm(x - x^k)_P^2}; \
    y^(k+1) = argmin_(y in RR^q) {g_1 (y) + ⟨nabla g_2 (y^k) + B^top u^k, y⟩ + rho/2 norm(A x^(k+1) + B y - c)^2 + 1/2 norm(y - y^k)_Q^2}; \
    u^(k+1) = u^k + phi rho(A x^(k+1) + B y^(k+1) - c).$))

  需要说明，$y$-更新的函数线性化与邻近项都以 $y^k$ 为中心（对 $y^(k+1\/2)$- 与 $y^(k+1)$-更新都是如此）。证明该方法归约为 FLiP-ADMM 的实例，类似乎 §8.2.5 的 2-1-2 ADMM。步长要求是什么？]

#exer("8.13")[定理 6 的另一种证明。在本习题中，我们对定理 6 证明的第二步与第三步执行另一种分析，以获得不同的步长要求。用下式界定 (8.7) 的最后一项：

  #align(center, math.equation(block: true, numbering: none, $1/phi ⟨u^(k+1) - u^k, B(y^(k+1) - y^k)⟩ <= eta/(2 phi^2 rho) norm(u^(k+1) - u^k)^2 + 1/(2 eta) norm(y^(k+1) - y^k)_(rho B^top B)^2$))

  以得到

  #align(center, math.equation(block: true, numbering: none, $norm(w^(k+1) - w^?)_(M_0)^2 <= norm(w^k - w^?)_(M_0)^2 - norm(w^(k+1) - w^k)_(M_3)^2 - (L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?)),$))

  其中

  #align(center, math.equation(block: true, numbering: none, $M_3 = 1/2 mat(P - L_f I, 0, 0; 0, rho(1 - 1/eta) B^top B + Q - L_g I, 0; 0, 0, (2 - phi - eta)/(phi^2 rho) I).$))

  证明若

  #align(center, math.equation(block: true, numbering: none, $P succ.eq L_f I, quad Q succ.eq 0,$))

  且存在 $epsilon in (0, 2 - phi)$ 使得

  #align(center, math.equation(block: true, numbering: none, $rho(1 - 1/(2 - phi - epsilon)) B^top B + Q succ.eq L_g I,$))

  则 FLiP-ADMM 收敛。
  *注记。* 当 $L_g$ 很大时这一新条件有用，因为它没有因子 3。]

#exer("8.14")[定理 6 的改进。统一定理 6 的证明与习题 8.13 的分析。对 $alpha in [0, 1]$，定义

  #align(center, math.equation(block: true, numbering: none, $V_alpha^k = norm(w^k - w^?)_(M_0)^2 + alpha norm(w^k - w^(k-1))_(M_1)^2.$))

  证明关键不等式

  #align(center, math.equation(block: true, numbering: none, $V_alpha^(k+1) <= V_alpha^k - norm(w^(k+1) - w^k)_(alpha M_2 + (1 - alpha) M_3)^2 - (L(x^(k+1), y^(k+1), u^?) - L(x^?, y^?, u^?)),$))

  其中 $M_3$ 如习题 8.13 定义。证明若

  #align(center, math.equation(block: true, numbering: none, $P succ.eq L_f I, quad Q succ.eq 0,$))

  且存在 $alpha in [0, 1]$ 与 $epsilon in (0, 2 - phi)$ 使得

  #align(center, math.equation(block: true, numbering: none, $rho(1 - (alpha(1 - phi)^2 + 1 - alpha)/(2 - phi - epsilon)) B^top B + Q succ.eq (2 alpha + 1) L_g I,$))

  则 FLiP-ADMM 收敛。
  *注记。* 当 $phi = 1$ 时，取 $alpha = epsilon$ 导致（充分）条件 $Q succ.eq L_g I$。]
