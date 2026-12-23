#import "../template.typ": *
#import "../figures.typ": *
#heading(level: 2, outlined: true, bookmarked: true)[1.6　微分楔积与雅可比]

若 $y = f(x)$ 是 $x$ 的显函数，其中 $x, y$ 为实标量变量，则称 $x$ 为自变量、$y$ 为因变量。在此语境中，“自变量”指 $x$ 的值预先给定，相应的 $y$ 由公式 $y = f(x)$ 算出。$x$ 的小增量与相应的 $y$ 增量按标准记号分别记作 $Delta x$ 与 $Delta y$。按约定 $Delta x > 0$，而 $Delta y$ 可正、可负或为零，取决于函数 $f$。若 $Delta x$ 趋于零，则其极限为零。然而，若 $Delta x$ 在比值 $(Delta y)/(Delta x)$ 存在的情况下趋于零，情形就不同了。考虑恒等式
#eqn("1.6.1", $ Delta y equiv (Delta y)/(Delta x) Delta x => d y = A d x, quad A = (d y)/(d x). $)
由于约定 $Delta x > 0$，此恒等式总可写出。考虑 $Delta x -> 0$。若比值 $(Delta y)/(Delta x)$ 在 $Delta x -> 0$ 的某个阶段达到极限 $A = lim_(Delta x -> 0) (Delta y)/(Delta x)$，则该阶段 $Delta x$ 的值是 $x$ 的微分 $d x$，相应的 $Delta y$ 是 $d y$，而 $A$ 是微分之比 $A = (d y)/(d x)$。若 $x_1, dots, x_k$ 是自变量，$y = f(x_1, dots, x_k)$，则按约定 $Delta x_1 > 0, dots, Delta x_k > 0$。于是由 (1.6.1) 得
#eqn("1.6.2", $ d y = (partial f)/(partial x_1) d x_1 + dots.c + (partial f)/(partial x_k) d x_k $)
其中 $(partial f)/(partial x_j)$ 是 $f$ 关于 $x_j$ 的偏导数，即保持其余变量固定时 $f$ 关于 $x_j$ 的导数。

*微分的楔积*　设 $d x$ 与 $d y$ 是实标量变量 $x$ 与 $y$ 的微分，则 $d x$ 与 $d y$ 的楔积或反对称积记作 $d x ∧ d y$，定义为
#eqn("1.6.3", $ d x ∧ d y = -d y ∧ d x => d x ∧ d x = 0 quad "与" quad d y ∧ d y = 0. $)
这一定义表明，涉及同一微分的高阶楔积等于零。令 $y_1 = f_1 (x_1, x_2)$，$y_2 = f_2 (x_1, x_2)$，由基本定义有
#ceq($ d y_1 = (partial f_1)/(partial x_1) d x_1 + (partial f_1)/(partial x_2) d x_2, quad d y_2 = (partial f_2)/(partial x_1) d x_1 + (partial f_2)/(partial x_2) d x_2. $)
取楔积并利用 (1.6.3) 中的性质（$d x_1 ∧ d x_1 = 0$，$d x_2 ∧ d x_2 = 0$，$d x_2 ∧ d x_1 = -d x_1 ∧ d x_2$），得
#ceq($ d y_1 ∧ d y_2 = ((partial f_1)/(partial x_1) (partial f_2)/(partial x_2) - (partial f_1)/(partial x_2) (partial f_2)/(partial x_1)) d x_1 ∧ d x_2 = abs(mat((partial f_1)/(partial x_1), (partial f_1)/(partial x_2); (partial f_2)/(partial x_1), (partial f_2)/(partial x_2))) d x_1 ∧ d x_2. $)
一般情形下，有相应的结果：
#eqn("1.6.4", $ d y_1 ∧ dots.c ∧ d y_k = abs(mat((partial f_1)/(partial x_1), dots.c, (partial f_1)/(partial x_k); dots.v, dots.down, dots.v; (partial f_k)/(partial x_1), dots.c, (partial f_k)/(partial x_k))) d x_1 ∧ dots.c ∧ d x_k $)
#ceq($ d Y = J d X => d X = (d Y)/J quad "若" quad J != 0 $)
其中 $d X = d x_1 ∧ dots.c ∧ d x_k$，$d Y = d y_1 ∧ dots.c ∧ d y_k$，$J = abs(((partial f_i)/(partial x_j))) =$ 偏导数矩阵的行列式，其 $(i, j)$ 元素为 $f_i$ 关于 $x_j$ 的偏导数。在 $d X$ 与 $d Y$ 中，各个实标量变量起初可按任意顺序排列；但每交换一次变量，结果就要乘以 $-1$。

#exmp("1.6.1")[考虑变换 $x_1 = r cos^2 theta$，$x_2 = r sin^2 theta$，$0 <= r < infinity$，$0 <= theta <= pi/2$，$x_1 >= 0$，$x_2 >= 0$。确定 $d x_1 ∧ d x_2$ 与 $d r ∧ d theta$ 之间的关系。]

#sol[
  取偏导数：
  #ceq($ (partial x_1)/(partial r) = cos^2 theta, quad (partial x_1)/(partial theta) = -2 r cos theta sin theta, $)
  #ceq($ (partial x_2)/(partial r) = sin^2 theta, quad (partial x_2)/(partial theta) = 2 r cos theta sin theta. $)
  于是偏导数矩阵的行列式为
  #ceq($ abs(mat((partial x_1)/(partial r), (partial x_1)/(partial theta); (partial x_2)/(partial r), (partial x_2)/(partial theta))) = abs(mat(cos^2 theta, -2 r cos theta sin theta; sin^2 theta, 2 r cos theta sin theta)) = 2 r cos theta sin theta $)
  因为 $cos^2 theta + sin^2 theta = 1$。因此
  #ceq($ d x_1 ∧ d x_2 = 2 r cos theta sin theta d r ∧ d theta, quad J = 2 r cos theta sin theta. $)
  也可通过直接计算验证这一结果：
  #ceq($ d x_1 = (partial x_1)/(partial r) d r + (partial x_1)/(partial theta) d theta = cos^2 theta d r - 2 r cos theta sin theta d theta, $)
  #ceq($ d x_2 = (partial x_2)/(partial r) d r + (partial x_2)/(partial theta) d theta = sin^2 theta d r + 2 r cos theta sin theta d theta, $)
  #ceq($ d x_1 ∧ d x_2 = cos^2 theta sin^2 theta d r ∧ d r + cos^2 theta (2 r cos theta sin theta) d r ∧ d theta $)
  #ceq($ - sin^2 theta (2 r cos theta sin theta) d theta ∧ d r - (2 r cos theta sin theta)^2 d theta ∧ d theta $)
  #ceq($ = 2 r cos theta sin theta [cos^2 theta d r ∧ d theta - sin^2 theta d theta ∧ d r], quad [d r ∧ d r = 0, d theta ∧ d theta = 0] $)
  #ceq($ = 2 r cos theta sin theta [cos^2 theta + sin^2 theta] d r ∧ d theta, quad [d theta ∧ d r = -d r ∧ d theta] $)
  #ceq($ = 2 r cos theta sin theta d r ∧ d theta. $)
]

*线性变换*　考虑线性变换 $Y = A X$，其中
#ceq($ Y = mat(y_1; dots.v; y_p), quad X = mat(x_1; dots.v; x_p), quad A = mat(a_11, dots.c, a_(1 p); dots.v, dots.down, dots.v; a_(p 1), dots.c, a_(p p)). $)
则 $(partial y_i)/(partial x_j) = a_(i j) => ((partial y_i)/(partial x_j)) = (a_(i j)) = A$。于是 $d Y = |A| d X$ 或 $J = |A|$。因此有如下结果：

#thm("1.6.1")[设 $X$ 与 $Y$ 是由不同实变量组成的 $p times 1$ 向量，$A = (a_(i j))$ 为常值非奇异矩阵，则变换 $Y = A X$ 是一对一的，且
#eqn("1.6.5", $ Y = A X, quad |A| != 0 => d Y = |A| d X. $)]

现在考虑复情形。设 $tilde(X) = X_1 + i X_2$，其中波浪号表示矩阵在复域中；若 $tilde(X)$ 为 $p times 1$，则 $X_1, X_2$ 为实 $p times 1$ 向量，$i = sqrt(-1)$。则楔积 $d tilde(X)$ 定义为 $d tilde(X) = d X_1 ∧ d X_2$。这是复情形中的一般定义，无论矩阵阶数如何。若 $tilde(Z)$ 为 $m times n$，且 $tilde(Z) = Z_1 + i Z_2$（$Z_1, Z_2$ 为 $m times n$ 实矩阵），则 $d tilde(Z) = d Z_1 ∧ d Z_2$。设常矩阵 $A = A_1 + i A_2$（$A_1, A_2$ 为实 $p times p$ 矩阵），$tilde(Y) = Y_1 + i Y_2$ 为 $p times 1$（$Y_1, Y_2$ 为实 $p times 1$），则
#ceq($ tilde(Y) = A tilde(X) => Y_1 + i Y_2 = [A_1 + i A_2][X_1 + i X_2] = [A_1 X_1 - A_2 X_2] + i [A_1 X_2 + A_2 X_1] => $)
#ceq($ Y_1 = A_1 X_1 - A_2 X_2, quad Y_2 = A_1 X_2 + A_2 X_1 => mat(Y_1; Y_2) = mat(A_1, -A_2; A_2, A_1) mat(X_1; X_2). quad "(i)" $)
把定理 1.6.1 应用于 (i)，得
#ceq($ d Y_1 ∧ d Y_2 = det(mat(A_1, -A_2; A_2, A_1)) d X_1 ∧ d X_2. quad "(ii)" $)
即
#ceq($ d tilde(Y) = det(mat(A_1, -A_2; A_2, A_1)) d tilde(X) => d tilde(Y) = J d tilde(X) quad "(iii)" $)
其中可以证明雅可比等于 $A$ 的行列式的绝对值。若 $A$ 的行列式记作 $det(A)$，其绝对值记作 $|det(A)|$，且 $det(A) = a + i b$（$a, b$ 为实数，$i = sqrt(-1)$），则 $det(A)$ 的绝对值为 $+sqrt((a + i b)(a - i b)) = +sqrt(a^2 + b^2) = +sqrt([det(A)][det(A^*)] ) = +sqrt([det(A A^*)])$。容易看出上述雅可比为
#ceq($ J = det(mat(A_1, -A_2; A_2, A_1)) = det(mat(A_1, -i A_2; -i A_2, A_1)) $)
#ceq($ quad ("第二行块乘以" -i, "第二列块乘以" i) $)
#ceq($ = det(mat(A_1 - i A_2, A_1 - i A_2; -i A_2, A_1)) quad ("第二行块加到第一行块") $)
#ceq($ = det(A_1 - i A_2) det(mat(I, I; -i A_2, A_1)) = det(A_1 - i A_2) det(A_1 + i A_2) $)
#ceq($ quad ("把" (-1) "倍的前" p "列加到后" p "列") $)
#ceq($ = [det(A)] [det(A^*)] = [det(A A^*)] = |det(A)|^2. $)
于是得到定理 1.6.1 的伴随结果。

#thm("1.6a.1")[设 $tilde(X)$ 与 $tilde(Y)$ 是复域中的 $p times 1$ 向量，$A$ 是 $p times p$ 非奇异常矩阵（可以在复域中，也可以在实域中）。若 $C$ 是常值 $p times 1$ 向量，则
#eqn("1.6a.1", $ tilde(Y) = A tilde(X) + C, quad det(A) != 0 => d tilde(Y) = |det(A)|^2 d tilde(X) = |det(A A^*)| d tilde(X). $)]

对以下结果，复情形可按类似方式处理，因此只陈述最终结论。细节可参阅 Mathai (1997)。更一般的结果是：

#thm("1.6.2")[设 $X$ 与 $Y$ 是以不同实变量为元素的实 $m times n$ 矩阵，$A$ 为 $m times m$ 非奇异常矩阵，$C$ 为 $m times n$ 常矩阵。则
#eqn("1.6.6", $ Y = A X + C, quad det(A) != 0 => d Y = |A|^n d X. $)]

下一一定理陈述其伴随结果。

#thm("1.6a.2")[设 $tilde(X)$ 与 $tilde(Y)$ 是复域中的 $m times n$ 矩阵，$A$ 为 $m times m$ 非奇异常矩阵（可在复域或实域中），$C$ 为 $m times n$ 常矩阵。则
#eqn("1.6a.2", $ tilde(Y) = A tilde(X) + C, quad det(A) != 0 => d tilde(Y) = |det(A A^*)|^n d tilde(X). $)]

证明定理 1.6.2 与 1.6a.2 时，考察 $Y$ 与 $X$ 的各列，再应用定理 1.6.1 与 1.6a.1 即可。若 $X, tilde(X), Y, tilde(Y)$ 如定理 1.6.2 与 1.6a.2 所定义，且 $B$ 为 $n times n$ 非奇异常矩阵，则有如下结果：

#thm("1.6.3")[设 $X, tilde(X), Y, tilde(Y)$ 与 $C$ 是如前定义的 $m times n$ 矩阵（元素彼此不同），$C$ 为常矩阵，$B$ 为 $n times n$ 非奇异常矩阵。则
#eqn("1.6.7", $ Y = X B + C, quad det(B) != 0 => d Y = |B|^m d X $) 以及
#eqn("1.6a.3", $ tilde(Y) = tilde(X) B + C, quad det(B) != 0 => d tilde(Y) = |det(B B^*)|^m d tilde(X). $)]

证明时考察 $Y, tilde(Y), X, tilde(X)$ 的各行，再应用定理 1.6.1、1.6a.1 即可。结合定理 1.6.2 与 1.6.3 以及定理 1.6a.2 与 1.6a.3，得：

#thm("1.6.4")[设 $X, tilde(X), Y, tilde(Y)$ 是如前定义的 $m times n$ 矩阵，$A$ 为 $m times m$、$B$ 为 $n times n$ 非奇异常矩阵。则
#eqn("1.6.8", $ Y = A X B, quad det(A) != 0, det(B) != 0 => d Y = |A|^n |B|^m d X $) 以及
#eqn("1.6a.4", $ tilde(Y) = A tilde(X) B, quad det(A) != 0, det(B) != 0 => d tilde(Y) = |det(A A^*)|^n |det(B B^*)|^m d tilde(X). $)]

现在考虑涉及对称矩阵与 Hermitian 矩阵的线性变换。

#thm("1.6.5")[设 $X = X'$、$Y = Y'$ 是实对称 $p times p$ 矩阵，$tilde(X) = tilde(X)^*$、$tilde(Y) = tilde(Y)^*$ 是 $p times p$ Hermitian 矩阵。若 $A$ 为 $p times p$ 非奇异常矩阵，则
#eqn("1.6.9", $ Y = A X A', quad Y = Y', X = X', det(A) != 0 => d Y = |A|^(p+1) d X $) 以及
#eqn("1.6a.5", $ tilde(Y) = A tilde(X) A^*, quad det(A) != 0 => d tilde(Y) = |det(A A^*)|^p d tilde(X) $)
对 $tilde(X) = tilde(X)^*$ 或 $tilde(X) = -tilde(X)^*$ 成立。]

证明用到初等矩阵与初等变换的一些性质。初等矩阵已在 1.2.1 节引入。基本初等矩阵有 $E$ 型与 $F$ 型两类：$E$ 型由把单位矩阵任意一行（列）乘以非零标量得到，$F$ 型由把单位矩阵任一行加到另一行得到。$E$ 型与 $F$ 型矩阵的组合产生 $G$ 型矩阵，即把单位矩阵某行的常数倍加到另一行；$G$ 型不是基本初等矩阵。通过依次用 $E, F, G$ 型矩阵左乘，可以把非奇异矩阵化为 $E$ 型与 $F$ 型基本初等矩阵之积（注意 $E$ 型与 $F$ 型初等矩阵非奇异）。这一结果用于证明定理 1.6.5 与 1.6a.5。设 $A = E_1 E_2 F_1 dots.c E_r F_s$，则
#ceq($ A X A' = E_1 E_2 F_1 dots.c E_r F_s X F_s' E_r' dots.c E_2' E_1'. $)
令 $Y_1 = F_s X F_s'$，此时 $d X$ 与 $d Y_1$ 的关系可由 $F_s$ 确定；再令 $Y_2 = E_r Y_1 E_r'$，同样可由 $E_r$ 确定 $d Y_2$ 与 $d Y_1$ 的关系。如此继续，最终得到 $d Y$ 与 $d X$ 的关系，在实情形给出雅可比 $|A|^(p+1)$。复情形程序平行。

现在考虑两个基本非线性变换。第一种情形中，$X$ 是 $p times p$ 非奇异矩阵，变换为其逆，即 $Y = X^(-1)$。

#thm("1.6.6")[设 $X$ 与 $tilde(X)$ 分别是 $p times p$ 实与复非奇异矩阵，其正则逆分别记作 $Y = X^(-1)$ 与 $tilde(Y) = tilde(X)^(-1)$。则忽略符号，有
#eqn("1.6.10", $ Y = X^(-1) => d Y = cases(abs(X)^(-2p) d X & "一般" X, abs(X)^(-(p+1)) d X & X = X', abs(X)^(-(p-1)) d X & X = -X') $) 以及
#eqn("1.6a.6", $ tilde(Y) = tilde(X)^(-1) => d tilde(Y) = cases(|det(tilde(X) tilde(X)^*)|^(-2p) & "一般" tilde(X), |det(tilde(X) tilde(X)^*)|^(-p) & tilde(X) = tilde(X)^* "或" tilde(X) = -tilde(X)^*.) $)]

证明基于以下观察：实情形中 $X X^(-1) = I_p => (d X) X^(-1) + X (d X^(-1)) = O$，其中 $(d X)$ 表示 $X$ 的微分矩阵。这意味着
#ceq($ (d X^(-1)) = -X^(-1) (d X) X^(-1). $)
微分只出现在微分矩阵中，因此这种情形等价于定理 1.6.4 与 1.6.5 中所考虑的一般线性变换，其中 $X$ 与 $X^(-1)$ 充当常数。取微分楔积即得结果；复情形平行。

下一结果涉及可表示为三角矩阵之积的实正定矩阵或 Hermitian 正定矩阵，以及相应的微分楔积关系。设 $X$ 与 $tilde(X)$ 分别是 $p times p$ 实正定与 Hermitian 正定矩阵。设 $T = (t_(i j))$ 为实下三角矩阵，$t_(i j) = 0$（$i < j$），$t_(j j) > 0$（$j = 1, dots, p$），而 $t_(i j)$（$i >= j$）为彼此不同的实变量。设 $tilde(T) = (tilde(t)_(i j))$ 为下三角矩阵，$tilde(t)_(i j) = 0$（$i < j$），$tilde(t)_(i j)$（$i > j$）为不同复变量，$tilde(t)_(j j) > 0$（$j = 1, dots, p$）为正实变量。则可以证明实情形的变换 $X = T T'$ 与复情形的变换 $tilde(X) = tilde(T) tilde(T)^*$ 是一对一的，从而可以唯一地用 $d T$ 表示 $d X$（反之亦然），并唯一地用 $d tilde(T)$ 表示 $d tilde(X)$。先考虑实情形。当 $p = 2$ 时，
#ceq($ X = mat(x_11, x_12; x_12, x_22), quad x_11 > 0, x_22 > 0, x_21 = x_12, quad x_11 x_22 - x_12^2 > 0 $)
（由 $X$ 正定），且
#ceq($ X = T T' = mat(t_11, 0; t_21, t_22) mat(t_11, t_21; 0, t_22) = mat(t_11^2, t_21 t_11; t_21 t_11, t_21^2 + t_22^2) => $)
#ceq($ (partial x_11)/(partial t_11) = 2 t_11, quad (partial x_11)/(partial t_21) = 0, quad (partial x_11)/(partial t_22) = 0; $)
#ceq($ (partial x_22)/(partial t_11) = 0, quad (partial x_22)/(partial t_21) = 2 t_21, quad (partial x_22)/(partial t_22) = 2 t_22; $)
#ceq($ (partial x_12)/(partial t_11) = t_21, quad (partial x_12)/(partial t_21) = t_11, quad (partial x_12)/(partial t_22) = 0. $)
按 $x_11, x_12, x_22$ 的顺序取 $x_(i j)$，按 $t_11, t_21, t_22$ 的顺序取 $t_(i j)$，组成偏导数矩阵：
#ceq($ mat(, t_11, t_21, t_22; x_11, 2 t_11, 0, 0; x_12, *, t_11, 0; x_22, *, *, 2 t_22) $)
其中星号表示该位置可能存在元素，但其值无关紧要，因为矩阵是三角的，其行列式就是对角元素之积。由这一模式可见，对一般 $p$，每当 $x_(j j)$ 对 $t_(j j)$ 求导时，对角元素都会带因子 2。于是 $t_11$ 出现 $p$ 次，$t_22$ 出现 $p - 1$ 次，…，$t_(p p)$ 沿对角线出现一次。因此对角元素之积为 $2^p t_11^p t_22^(p-1) dots.c t_(p p)^1 = 2^p {product_(j=1)^p t_(j j)^(p+1-j)}$。类似程序可给出复情形的雅可比。因此有：

#thm("1.6.7")[设 $X, tilde(X), T, tilde(T)$ 是 $p times p$ 矩阵，其中 $X$ 实正定，$tilde(X)$ Hermitian 正定，$T$ 与 $tilde(T)$ 为上述对角元素为正实数的下三角矩阵。则变换 $X = T T'$ 与 $tilde(X) = tilde(T) tilde(T)^*$ 是一对一的，且
#eqn("1.6.11", $ d X = 2^p {product_(j=1)^p t_(j j)^(p+1-j)} d T $) 以及
#eqn("1.6a.7", $ d tilde(X) = 2^p {product_(j=1)^p tilde(t)_(j j)^(2(p-j)+1)} d tilde(T). $)]

有了这些引导材料，我们将从特殊函数的角度探讨多元统计分析。本章材料尽可能自足。处理涉及矩形矩阵或特征值问题的变换时还需要一些更多雅可比，这将在后面各章讨论。

#exmp("1.6.2")[计算下列积分：(1) $integral_X e^(-X' A X) d X$，其中 $A > O$（实正定）为 $3 times 3$ 矩阵，$X$ 是由不同实标量变量组成的 $3 times 1$ 向量；(2) $integral_X e^(-"tr"(A X B X')) d X$，其中 $X$ 是元素为不同实标量变量的 $2 times 3$ 矩阵，$A > O$ 为 $2 times 2$、$B > O$ 为 $3 times 3$（$A, B$ 为常矩阵）；(3) $integral_(X > O) e^(-"tr"(X)) d X$，其中 $X = X' > O$ 是元素为不同实标量变量的 $2 times 2$ 实正定矩阵。]

#sol[
  (1) 令 $X' = (x_1, x_2, x_3)$，$A > O$。由于 $A > O$，可唯一地定义 $A^(1/2) = (A^(1/2))'$。于是写 $X' A X = X' A^(1/2) A^(1/2) X = Y' Y$，$Y = A^(1/2) X$。由定理 1.6.1，$d X = |A|^(-1/2) d Y$；令 $Y' = (y_1, y_2, y_3)$，得
  #ceq($ integral_X e^(-X' A X) d X = |A|^(-1/2) integral_Y e^(-(Y' Y)) d Y = |A|^(-1/2) integral_(-infinity)^infinity integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(y_1^2 + y_2^2 + y_3^2)) d y_1 ∧ d y_2 ∧ d y_3. $)
  由于 $integral_(-infinity)^infinity e^(-y_j^2) d y_j = sqrt(pi)$，$j = 1, 2, 3$，故
  #ceq($ integral_X e^(-X' A X) d X = |A|^(-1/2) (sqrt(pi))^3. $)

  (2) 由于 $A$ 是 $2 times 2$ 正定矩阵，存在对称正定的 $2 times 2$ 矩阵 $A^(1/2)$；类似地存在对称正定的 $3 times 3$ 矩阵 $B^(1/2)$。令 $Y = A^(1/2) X B^(1/2) => d Y = |A|^(3/2) |B|^(2/2) d X$，即由定理 1.6.4 得 $d X = |A|^(-3/2) |B|^(-1) d Y$。此外，对两个矩阵 $A_1, A_2$，只要乘积有定义，即使 $A_1 A_2 != A_2 A_1$ 也有 $"tr"(A_1 A_2) = "tr"(A_2 A_1)$。利用此性质可写
  #ceq($ "tr"(A X B X') = "tr"(A^(1/2) A^(1/2) X B^(1/2) B^(1/2) X') = "tr"(A^(1/2) X B^(1/2) B^(1/2) X' A^(1/2)) $)
  #ceq($ = "tr"([(A^(1/2) X B^(1/2))(A^(1/2) X B^(1/2))']) = "tr"(Y Y') $)
  其中 $Y = A^(1/2) X B^(1/2)$，$d Y$ 如上。然而对任何实矩阵 $Y$（无论方阵还是矩形），$"tr"(Y Y') = "tr"(Y' Y) = Y$ 的全部元素平方之和。因此
  #ceq($ integral_X e^(-"tr"(A X B X')) d X = |A|^(-3/2) |B|^(-1) integral_Y e^(-"tr"(Y Y')) d Y. $)
  注意由于 $"tr"(Y Y')$ 是 6 个实标量变量的平方和，关于 $Y$ 的积分化为 6 个积分的多重积分，每个变量在整个实轴上积分。因此
  #ceq($ integral_Y e^(-"tr"(Y Y')) d Y = product_(j=1)^6 integral_(-infinity)^infinity e^(-y_j^2) d y_j = product_(j=1)^6 (sqrt(pi)) = (sqrt(pi))^6. $)
  为方便，把 6 个 $y_(i j)^2$ 之和记作 $y_1^2 + dots.c + y_6^2$。于是
  #ceq($ integral_X e^(-"tr"(A X B X')) d X = |A|^(-3/2) |B|^(-1) (sqrt(pi))^6. $)

  (3) 此情形中 $X$ 是 $2 times 2$ 实正定矩阵。令 $X = T T'$，其中 $T$ 为对角元素为正的下三角矩阵。则
  #ceq($ T = mat(t_11, 0; t_21, t_22), quad t_11 > 0, quad t_22 > 0, quad T T' = mat(t_11, 0; t_21, t_22) mat(t_11, t_21; 0, t_22) = mat(t_11^2, t_11 t_21; t_11 t_21, t_21^2 + t_22^2), $)
  且 $"tr"(T T') = t_11^2 + (t_21^2 + t_22^2)$，$t_11 > 0$，$t_22 > 0$，$-infinity < t_21 < infinity$。由定理 1.6.7，雅可比为
  #ceq($ d X = 2^2 {product_(j=1)^2 t_(j j)^(2+1-j)} d T = 2^2 (t_11^2 t_22) d t_11 ∧ d t_21 ∧ d t_22. $)
  因此
  #ceq($ integral_(X > O) e^(-"tr"(X)) d X = integral_T e^(-"tr"(T T')) [2^2 (t_11^2 t_22)] d T $)
  #ceq($ = integral_(-infinity)^infinity e^(-t_21^2) d t_21 integral_0^infinity 2 t_11^2 e^(-t_11^2) d t_11 integral_0^infinity 2 t_22 e^(-t_22^2) d t_22 $)
  #ceq($ = [sqrt(pi)] [Gamma(3/2)] [Gamma(1)] = pi/2. $)
]

#exmp("1.6.3")[设 $A = A^* > O$ 为常值 $2 times 2$ Hermitian 正定矩阵，$tilde(X)$ 为复域中的 $2 times 1$ 向量，$tilde(X)_2 > O$ 为 $2 times 2$ Hermitian 正定矩阵。计算下列积分：(1) $integral_(tilde(X)) e^(-(tilde(X)^* A tilde(X))) d tilde(X)$；(2) $integral_(tilde(X)_2 > O) e^(-"tr"(tilde(X)_2)) d tilde(X)_2$。]

#sol[
  (1) 由于 $A = A^* > O$，存在唯一的 Hermitian 正定平方根 $A^(1/2)$。于是
  #ceq($ tilde(X)^* A tilde(X) = tilde(X)^* A^(1/2) A^(1/2) tilde(X) = tilde(Y)^* tilde(Y), quad tilde(Y) = A^(1/2) tilde(X) => d tilde(X) = |det(A)|^(-1) d tilde(Y) $)
  这里用到定理 1.6a.1。注意 $tilde(Y)^* tilde(Y) = |tilde(y)_1|^2 + |tilde(y)_2|^2$，因为 $tilde(Y)^* = (tilde(y)_1^*, tilde(y)_2^*)$。本例中标量 $tilde(y)_j$ 的星号只表示复共轭。然而
  #ceq($ integral_(tilde(y)_j) e^(-|tilde(y)_j|^2) d tilde(y)_j = integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(y_(j 1)^2 + y_(j 2)^2)) d y_(j 1) ∧ d y_(j 2) = (sqrt(pi))^2 = pi $)
  其中 $tilde(y)_j = y_(j 1) + i y_(j 2)$，$i = sqrt(-1)$，$y_(j 1), y_(j 2)$ 为实数。因此
  #ceq($ integral_(tilde(X)) e^(-(tilde(X)^* A tilde(X))) d tilde(X) = |det(A)|^(-1) integral_(tilde(Y)) e^(-(|tilde(y)_1|^2 + |tilde(y)_2|^2)) d tilde(y)_1 ∧ d tilde(y)_2 $)
  #ceq($ = |det(A)|^(-1) product_(j=1)^2 integral_(tilde(Y)_j) e^(-|tilde(y)_j|^2) d tilde(y)_j = |det(A)|^(-1) product_(j=1)^2 pi = |det(A)|^(-1) pi^2. $)

  (2) 作变换 $tilde(X)_2 = tilde(T) tilde(T)^*$，其中 $tilde(T)$ 为对角元素为正实数的下三角矩阵，即
  #ceq($ tilde(T) = mat(tilde(t)_11, 0; tilde(t)_21, tilde(t)_22), quad tilde(T) tilde(T)^* = mat(tilde(t)_11^2, tilde(t)_11 tilde(t)_21^*; tilde(t)_11 tilde(t)_21, |tilde(t)_21|^2 + tilde(t)_22^2) $)
  由定理 1.6a.7，雅可比为 $d tilde(X)_2 = 2^p {product_(j=1)^p tilde(t)_(j j)^(2(p-j)+1)} d tilde(T) = 2^2 tilde(t)_11^3 tilde(t)_22 d tilde(T)$。因此
  #ceq($ integral_(tilde(X)_2 > O) e^(-"tr"(tilde(X)_2)) d tilde(X)_2 = integral_(tilde(T)) 2^2 tilde(t)_11^3 tilde(t)_22 e^(-(tilde(t)_11^2 + tilde(t)_22^2 + |tilde(t)_21|^2)) d tilde(t)_11 ∧ d tilde(t)_22 ∧ d tilde(t)_21. $)
  但
  #ceq($ integral_(t_11 > 0) 2 tilde(t)_11^3 e^(-tilde(t)_11^2) d tilde(t)_11 = integral_0^infinity u e^(-u) d u = 1, $)
  #ceq($ integral_(t_22 > 0) 2 tilde(t)_22 e^(-tilde(t)_22^2) d tilde(t)_22 = integral_0^infinity e^(-v) d v = 1, $)
  #ceq($ integral_(tilde(t)_21) e^(-|tilde(t)_21|^2) d tilde(t)_21 &= integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(t_(21 1)^2 + t_(21 2)^2)) d t_(21 1) ∧ d t_(21 2) \
    &= [integral_(-infinity)^infinity e^(-t_(21 1)^2) d t_(21 1)] [integral_(-infinity)^infinity e^(-t_(21 2)^2) d t_(21 2)] \
    &= sqrt(pi) sqrt(pi) \
    &= pi, $)
  其中 $tilde(t)_21 = t_(21 1) + i t_(21 2)$，$i = sqrt(-1)$，$t_(21 1), t_(21 2)$ 为实数。因此
  #ceq($ integral_(tilde(X)_2 > O) e^(-"tr"(tilde(X)_2)) d tilde(X)_2 = pi. $)
]
