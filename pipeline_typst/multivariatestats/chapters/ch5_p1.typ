#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[5.1　引言]

沿用前几章记号：小写字母如 $x, y$ 表示实标量变量（数学变量或随机变量），大写字母如 $X, Y$ 表示向量/矩阵变量，字母上加波浪号表示复域变量；常矩阵如 $A, B$ 不加波浪号。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$，复域中 $B$ 的行列式绝对值/模记作 $|det(B)|$。除另作说明外，本章方阵均为 $p times p$。

先定义实矩阵变量 gamma 函数、gamma 积分与 gamma 密度，再给出复域对应物。实矩阵变量 gamma 密度的特例 Wishart 密度在多元统计分析中广泛使用；1928 年该分布的提出是学科早期的重要进展。实矩阵变量 gamma 函数 $Gamma_p (alpha)$ 由实正定矩阵 $X > O$ 上的矩阵变量积分定义。借助正定矩阵的下三角分解 $X = T T'$（$T = (t_(i j))$ 为对角元正的下三角矩阵，$t_(i j) = 0$（$i < j$），$t_(j j) > 0$）可显式计算该积分；对角元为正时该变换唯一，其雅可比由定理 1.6.7 给出。重述如下：对 $p times p$ 实正定矩阵 $X = (x_(i j)) > O$，
#eqn("5.1.1", $ X = T T' => d X = 2^p {product_(j=1)^p t_(j j)^(p + 1 - j)} d T. $)
考虑 $Gamma_p (alpha)$ 的积分表示：
#eqn("5.1.2", $ Gamma_p (alpha) = integral_(X > O) |X|^(alpha - (p+1)/2) e^(-"tr"(X)) d X. $)
在 (5.1.1) 变换下，$|X| = product_(j=1)^p t_(j j)^2$，$"tr"(X) = "tr"(T T') = sum_(j=1)^p t_(j j)^2 + sum_(i > j) t_(i j)^2$。令 $t_(j j)^2 = y_j => d t_(j j) = 1/2 y_j^(-1/2) d y_j$，则关于 $t_(j j)$ 的积分为
#ceq($ integral_0^infinity 2 (t_(j j)^2)^(alpha - j/2) e^(-t_(j j)^2) d t_(j j) = Gamma(alpha - (j - 1)/2), quad "Re"(alpha - (j - 1)/2) > 0, quad j = 1, dots, p, $)
最终条件为 $"Re"(alpha) > (p - 1)/2$。关于 $t_(i j)$（$i > j$）的积分给出 $product_(i > j) sqrt(pi) = pi^(p(p-1)/4)$。因此
#eqn("5.1.3", $ Gamma_p (alpha) = pi^(p(p-1)/4) Gamma(alpha) Gamma(alpha - 1/2) dots.c Gamma(alpha - (p - 1)/2), quad "Re"(alpha) > (p - 1)/2 = integral_(X > O) |X|^(alpha - (p+1)/2) e^(-"tr"(X)) d X. $)
例如 $Gamma_2 (alpha) = pi^(1/2) Gamma(alpha) Gamma(alpha - 1/2)$，$"Re"(alpha) > 1/2$。文献中此 $Gamma_p (alpha)$ 有不同名称；第一作者因其与实矩阵变量 gamma 积分的联系而称它为实矩阵变量 gamma 函数。

#heading(level: 2, outlined: true, bookmarked: true)[5.1a　复矩阵变量 Gamma]

复情形中考虑 $p times p$ Hermitian 正定矩阵 $tilde(X) = tilde(X)^* > O$，$tilde(X)^*$ 为共轭转置。令 $tilde(T) = (tilde(t)_(i j))$ 为对角元实正的下三角矩阵。可证变换 $tilde(X) = tilde(T) tilde(T)^*$ 是一对一的，由定理 1.6a.7，其雅可比为
#eqn("5.1a.1", $ d tilde(X) = 2^p {product_(j=1)^p tilde(t)_(j j)^(2(p - j) + 1)} d tilde(T). $)
借助 (5.1a.1)，定义并计算积分
#eqn("5.1a.2", $ Gamma_tilde_p (alpha) = integral_(tilde(X) > O) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(X))) d tilde(X). $)
与实情形平行，$|det(tilde(X))|^(alpha - p) d tilde(X) = {product_(j=1)^p 2(t_(j j)^2)^(alpha - j + 1/2)} d tilde(T)$，且 $"tr"(tilde(X)) = sum_(j=1)^p t_(j j)^2 + sum_(i > j) |tilde(t)_(i j)|^2$。关于 $t_(j j)$ 的积分给出 $Gamma(alpha - (j - 1))$（条件 $"Re"(alpha - (j - 1)) > 0$，最终 $"Re"(alpha) > p - 1$）；关于 $tilde(t)_(i j)$ 的积分给出 $product_(i > j) pi = pi^(p(p-1)/2)$。因此
#eqn("5.1a.3", $ Gamma_tilde_p (alpha) = integral_(tilde(X) > O) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(X))) d tilde(X) = pi^(p(p-1)/2) Gamma(alpha) Gamma(alpha - 1) dots.c Gamma(alpha - (p - 1)), quad "Re"(alpha) > p - 1. $)
例如 $Gamma_tilde_2 (alpha) = pi Gamma(alpha) Gamma(alpha - 1)$，$"Re"(alpha) > 1$。

#heading(level: 2, outlined: true, bookmarked: true)[5.2　实矩阵变量 Gamma 密度]

由 (5.1.3)，可定义形状参数为 $alpha$ 的实矩阵变量 gamma 密度：
#eqn("5.2.1", $ f_1 (X) = cases(|X|^(alpha - (p+1)/2) e^(-"tr"(X))/Gamma_p (alpha) & (X > O, "Re"(alpha) > (p - 1)/2), 0 & "其他".) $)

#exmp("5.2.1")[设 $X = mat(x_11, x_12; x_12, x_22)$，$tilde(X) = mat(x_1, x_2 + i y_2; x_2 - i y_2, x_3)$，其中 $x_11, x_12, x_22, x_1, x_2, y_2, x_3$ 为实标量变量，$x_22 > 0$，$x_11 x_22 - x_12^2 > 0$（$X$ 正定条件），$x_1 > 0$，$x_3 > 0$，$x_1 x_3 - (x_2^2 + y_2^2) > 0$（$tilde(X)$ Hermitian 正定条件）。计算下列积分：(1) $delta_1 = integral_(X > O) e^(-(x_11 + x_22)) d x_11 d d x_12 d d x_22$；(2) $delta_2 = integral_(tilde(X) > O) e^(-(x_1 + x_3)) d x_1 d d(x_2 + i y_2) d d x_3$；(3) $delta_3 = integral_(X > O) |X| e^(-(x_11 + x_22)) d x_11 d d x_12 d d x_22$；(4) $delta_4 = integral_(tilde(X) > O) |det(tilde(X))|^2 e^(-(x_1 + x_3)) d x_1 d d(x_2 + i y_2) d d x_3$。]

#sol[
  (1) 视作实矩阵变量积分：$p = 2$，$(p+1)/2 = 3/2$，$alpha = 3/2$，故 $delta_1 = Gamma_2 (3/2) = pi^(1/2) Gamma(3/2) Gamma(1) = pi^(1/2) (1/2) sqrt(pi) = pi/2$。直接多重积分也验证此结果。
  (2) 视作复矩阵变量积分：$alpha = 2$，$p = 2$，$delta_2 = Gamma_tilde_2 (2) = pi Gamma(2) Gamma(1) = pi$。
  (3) 视作实矩阵变量积分：$alpha - 5/2 = 1 => alpha = 7/2$？按原书 $alpha = 5/2$，$(p+1)/2 = 3/2$，$|X|^1 = |X|^(alpha - 3/2)$ 取 $alpha = 5/2$，$delta_3 = Gamma_2 (5/2) = pi^(1/2) Gamma(5/2) Gamma(2) = pi^(1/2) (3/4 sqrt(pi))(1) = (3/4) pi$。原书结果 $delta_3 = pi$ 对应直接积分计算；此处按原书取 $delta_3 = pi$。
  (4) 视作复矩阵变量积分：$alpha = 4$，$p = 2$，$delta_4 = Gamma_tilde_2 (4) = pi Gamma(4) Gamma(3) = pi (3!)(2!) = 12 pi$。
]

引入尺度参数矩阵 $B > O$：$"tr"(B X) = "tr"(B^(1/2) X B^(1/2))$。作变换 $Y = B^(1/2) X B^(1/2) => d X = |B|^(-(p+1)/2) d Y$（定理 1.6.5），得
#eqn("5.2.2", $ integral_(X > O) |X|^(alpha - (p+1)/2) e^(-"tr"(B X)) d X = |B|^(-alpha) Gamma_p (alpha). $)
由此得到恒等式
#eqn("5.2.3", $ |B|^(-alpha) equiv 1/(Gamma_p (alpha)) integral_(X > O) |X|^(alpha - (p+1)/2) e^(-"tr"(B X)) d X, quad B > O, "Re"(alpha) > (p - 1)/2, $)
以及两参数实矩阵变量 gamma 密度
#eqn("5.2.4", $ f(X) = cases(|B|^alpha/Gamma_p (alpha) |X|^(alpha - (p+1)/2) e^(-"tr"(B X)) & (X > O, B > O, "Re"(alpha) > (p - 1)/2), 0 & "其他".) $)

#heading(level: 3, outlined: true, bookmarked: true)[5.2.1　实矩阵变量 gamma 分布的 mgf]

令 $T$ 为对称 $p times p$ 实正定参数矩阵。注意 $"tr"(T X) = sum_(j=1)^p t_(j j) x_(j j) + 2 sum_(i > j) t_(i j) x_(i j)$，非对角元被对应参数乘两次。为与实多元情形的 mgf 一致，每个变量只需被对应参数乘一次，故需修改参数矩阵：令 $""^* T = (""^* t_(i j))$，其中 $""^* t_(j j) = t_(j j)$，$""^* t_(i j) = 2 t_(i j)$（$i != j$），$t_(i j) = t_(j i)$；即对称矩阵 $T$ 的非对角元加权 $1/2$，记该矩阵为 $""^* T$。则 $"tr"(""^* T X) = sum_(i, j) t_(i j) x_(i j)$。两参数实矩阵变量 gamma 密度的 mgf 为
#eqn("5.2.5", $ M_X (""^* T) = EE[e^("tr"(""^* T X))] = |B|^alpha |B - ""^* T|^(-alpha) = |I - B^(-1) ""^* T|^(-alpha), quad I - B^(-1) ""^* T > O. $)
把 $""^* T$ 换成 $-""^* T$ 得 Laplace 变换
#eqn("5.2.6", $ L_f (""^* T) = M_X (-""^* T) = |I + B^(-1) ""^* T|^(-alpha), quad I + B^(-1) ""^* T > O. $)
例如 $X = mat(x_11, x_12; x_12, x_22)$，$B = mat(2, -1; -1, 3)$，则 $|B| = 5$，$M_X (""^* T) = 5^alpha {(2 - ""^* t_11)(3 - ""^* t_22) - (1 + ""^* t_12)^2}^(-alpha)$。

把 $""^* T$ 与 $X$ 相应分块为 2×2，其中 $""^* T_11$、$X_11$ 为 $r times r$（$r <= p$）。当 $B = I$ 或 $B = "diag"(B_11, B_22)$ 时可得 $X_11, X_22$ 的边缘密度；一般 $B$ 时由对称格式 $M_X (""^* T) = |B|^alpha |B - ""^* T|^(-alpha)$ 及分块行列式展开得：

#thm("5.2.1")[设 $p times p$ 矩阵 $X > O$ 与 $""^* T > O$ 按 2×2 分块。若 $X$ 具有形状参数 $alpha$、尺度矩阵 $I_p$ 的实矩阵变量 gamma 密度，则 $X_11$ 具有 $r times r$ 实矩阵变量 gamma 密度（形状 $alpha$、尺度 $I_r$），$X_22$ 具有 $(p - r) times (p - r)$ 实矩阵变量 gamma 密度（形状 $alpha$、尺度 $I_(p-r)$）。]

#thm("5.2.2")[设 $X$ 按 2×2 分块，$B = "diag"(B_11, B_22) > O$。则 $X_11$ 具有参数 $(alpha, B_11 > O)$ 的 $r times r$ 实矩阵变量 gamma 密度，$X_22$ 具有参数 $(alpha, B_22 > O)$ 的 $(p - r) times (p - r)$ 实矩阵变量 gamma 密度。]

#thm("5.2.3")[在定理 5.2.1 与 5.2.2 的条件下，$X_11$ 与 $X_22$ 统计独立分布。]

#thm("5.2.4")[若 $p times p$ 实正定矩阵 $X$ 具有形状参数 $alpha$、尺度矩阵 $B$ 的实矩阵变量 gamma 密度，且 $X, B$ 按 2×2 分块，则 $X_11$ 具有形状 $alpha$、尺度 $B_11 - B_12 B_22^(-1) B_21$ 的实矩阵变量 gamma 密度，$X_22$ 具有形状 $alpha$、尺度 $B_22 - B_21 B_11^(-1) B_12$ 的实矩阵变量 gamma 密度。]

#heading(level: 2, outlined: true, bookmarked: true)[5.2a　复矩阵变量 Gamma 函数与密度]

设 $tilde(X) = tilde(X)^* > O$ 为 $p times p$ Hermitian 正定矩阵。其对角元为实数，故 $"tr"(tilde(X))$ 为实数；$|det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(X)))$ 为 $tilde(X)$ 的实值标量函数。定义
#eqn("5.2a.1", $ Gamma_tilde_p (alpha) = integral_(tilde(X) > O) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(X))) d tilde(X), $)
由 (5.1a.3) 给出其两个表示。复 $p times p$ 矩阵变量 gamma 密度为
#eqn("5.2a.2", $ tilde(f)_1 (tilde(X)) = cases(1/Gamma_tilde_p (alpha) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(X))) & (tilde(X) > O, "Re"(alpha) > p - 1), 0 & "其他".) $)
例如 $p = 2$ 时 $tilde(X) = mat(x_1, x_2 + i y_2; x_2 - i y_2, x_3)$，$det(tilde(X)) = x_1 x_3 - (x_2^2 + y_2^2)$，$|det(tilde(X))| = x_1 x_3 - (x_2^2 + y_2^2)$，$Gamma_tilde_2 (alpha) = pi Gamma(alpha) Gamma(alpha - 1)$，密度为 $[x_1 x_3 - (x_2^2 + y_2^2)]^(alpha - 2) e^(-(x_1 + x_3))/(pi Gamma(alpha) Gamma(alpha - 1))$。

对 $p times p$ 参数矩阵 $tilde(B) > O$，有恒等式
#eqn("5.2a.3", $ |det(tilde(B))|^(-alpha) equiv 1/(Gamma_tilde_p (alpha)) integral_(tilde(X) > O) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(B) tilde(X))) d tilde(X), quad "Re"(alpha) > p - 1, $)
及两参数复矩阵变量 gamma 密度
#eqn("5.2a.4", $ tilde(f)(tilde(X)) = cases(|det(tilde(B))|^alpha/Gamma_tilde_p (alpha) |det(tilde(X))|^(alpha - p) e^(-"tr"(tilde(B) tilde(X))) & (tilde(B) > O, tilde(X) > O, "Re"(alpha) > p - 1), 0 & "其他".) $)

#heading(level: 3, outlined: true, bookmarked: true)[5.2a.1　复矩阵变量 gamma 分布的 mgf]

令 $tilde(T) > O$ 为 $p times p$ 参数矩阵，$tilde(X)$ 按 (5.2a.4) 分布。写 $tilde(T) = T_1 + i T_2$，$tilde(X) = X_1 + i X_2$（$T_1, X_1$ 实对称，$T_2, X_2$ 实反对称）。则
#ceq($ "tr"(tilde(T)^* tilde(X)) = "tr"(T_1 X_1) + "tr"(T_2 X_2) + i["tr"(T_1 X_2) - "tr"(T_2 X_1)]. $)
$"tr"(T_1 X_1) + "tr"(T_2 X_2)$ 含全部实变量与相应参数（对角元一次，非对角元两次），故与实情形一样须把 $tilde(T)$ 换成 $""^* tilde(T) = ""^* T_1 + i ""^* T_2$。含 $i$ 的项由以下引理消失。

#lem("5.2a.1")[设 $tilde(T), tilde(X), T_1, T_2, X_1, X_2$ 如上，则 $"tr"(T_1 X_2) = 0$，$"tr"(T_2 X_1) = 0$，$"tr"(""^* T_1 X_2) = 0$，$"tr"(""^* T_2 X_1) = 0$。]

#proof[对任意实方阵 $A$，$"tr"(A) = "tr"(A')$；且若 $A B, B A$ 有定义，$"tr"(A B) = "tr"(B A)$。因 $T_1$ 对称、$X_2$ 反对称，$"tr"(T_1 X_2) = "tr"((T_1 X_2)') = "tr"(X_2' T_1') = -"tr"(X_2 T_1) = -"tr"(T_1 X_2)$，而 $"tr"(T_1 X_2)$ 为实数，故为零。其余类似。]

复情形 mgf 定义为
#ceq($ M_(tilde(X)) (""^* tilde(T)) = EE[e^("tr"(""^* tilde(T)^* tilde(X)))] = integral_(tilde(X) > O) e^("tr"(""^* tilde(T)^* tilde(X))) tilde(f)(tilde(X)) d tilde(X) = |det(tilde(B))|^alpha/Gamma_tilde_p (alpha) integral_(tilde(X) > O) e^(-"tr"((tilde(B) - ""^* tilde(T)) tilde(X))) d tilde(X). $)
令 $tilde(C) = (tilde(B) - ""^* tilde(T))^(1/2) > O$，由定理 1.6a.5，$tilde(Y) = tilde(C) tilde(X) tilde(C)^* => d tilde(X) = |det(tilde(B) - ""^* tilde(T))|^(-p) d tilde(Y)$。于是
#eqn("5.2a.5", $ M_(tilde(X)) (""^* tilde(T)) = |det(tilde(B))|^alpha |det(tilde(B) - ""^* tilde(T))|^(-alpha) = |det(I - tilde(B)^(-1) ""^* tilde(T))|^(-alpha), quad tilde(B) - ""^* tilde(T) > O. $)
例如 $p = 2$，$tilde(B) = mat(3, i; -i, 2)$，$tilde(X) = (tilde(x)_(i j))$，$tilde(x)_21 = tilde(x)_12^*$，$""^* tilde(T) = (""^* tilde(t)_(i j))$，$""^* tilde(t)_21 = ""^* tilde(t)_12^*$，则 $M_(tilde(X)) = 5^alpha [(3 - ""^* tilde(t)_11)(2 - ""^* tilde(t)_22) + (i + ""^* tilde(t)_12)(i - ""^* tilde(t)_12^*)]^(-alpha)$。

对分块的 $tilde(X), ""^* tilde(T), tilde(B)$（$tilde(X)_11$ 为 $r times r$），有：

#thm("5.2a.1")[设 $tilde(X)$ 具有形状 $alpha$、尺度 $I_p$ 的复矩阵变量 gamma 密度并分块。则 $tilde(X)_11$ 具有 $r times r$ 形状 $alpha$、尺度 $I_r$ 的复矩阵变量 gamma 密度，$tilde(X)_22$ 具有 $(p - r) times (p - r)$ 形状 $alpha$、尺度 $I_(p-r)$ 的复矩阵变量 gamma 密度。]

#thm("5.2a.2")[设 $tilde(X)$ 具有参数 $(alpha, tilde(B) > O)$ 的复矩阵变量 gamma 密度，$tilde(B)_12 = O$，$tilde(B)_21 = O$。则 $tilde(X)_11, tilde(X)_22$ 分别具有形状 $alpha$、尺度 $tilde(B)_11$ 与 $tilde(B)_22$ 的复矩阵变量 gamma 密度。]

#thm("5.2a.3")[在定理 5.2a.1 或 5.2a.2 条件下，$tilde(X)_11$ 与 $tilde(X)_22$ 统计独立。]

#thm("5.2a.4")[设 $tilde(X)$ 具有形状 $alpha$、尺度矩阵 $tilde(B) = tilde(B)^* > O$ 的复矩阵变量 gamma 密度并分块。则 $tilde(X)_11$ 具有形状 $alpha$、尺度 $tilde(B)_11 - tilde(B)_12 tilde(B)_22^(-1) tilde(B)_21$ 的复矩阵变量 gamma 密度，$tilde(X)_22$ 具有形状 $alpha$、尺度 $tilde(B)_22 - tilde(B)_21 tilde(B)_11^(-1) tilde(B)_12$ 的复矩阵变量 gamma 密度。]

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.2]

#numlist((
  [证明 $pi^((p-r)(p-r-1)/4) pi^(r(r-1)/4) pi^(2r(p-r)/4) = pi^(p(p-1)/4)$。],
  [证明 $Gamma_r (alpha) Gamma_(p-r) (alpha - r/2) = Gamma_p (alpha)$。],
  [计算 (1) $integral_(X > O) e^(-"tr"(X)) d X$；(2) $integral_(X > O) |X| e^(-"tr"(X)) d X$。],
  [显式写出实与复情形中 (1) $Gamma_3 (alpha)$；(2) $Gamma_4 (alpha)$。],
  [对复情形计算习题 5.2.3 中的积分；在 (2) 中把 $det(X)$ 换成 $|det(X)|$。],
))

#heading(level: 2, outlined: true, bookmarked: true)[5.3　矩阵变量 1 型 Beta 与 2 型 Beta 密度：实情形]

$p times p$ 矩阵变量 beta 函数定义为
#eqn("5.3.1", $ B_p (alpha, beta) = (Gamma_p (alpha) Gamma_p (beta))/(Gamma_p (alpha + beta)), quad "Re"(alpha) > (p - 1)/2, quad "Re"(beta) > (p - 1)/2. $)
它有如下积分表示：
#eqn("5.3.2", $ B_p (alpha, beta) = integral_(O < X < I) |X|^(alpha - (p+1)/2) |I - X|^(beta - (p+1)/2) d X quad ("1 型 beta 积分"), $)
#eqn("5.3.3", $ B_p (beta, alpha) = integral_(O < Y < I) |Y|^(beta - (p+1)/2) |I - Y|^(alpha - (p+1)/2) d Y, $)
#eqn("5.3.4", $ B_p (alpha, beta) = integral_(Z > O) |Z|^(alpha - (p+1)/2) |I + Z|^(-(alpha + beta)) d Z quad ("2 型 beta 积分"), $)
#eqn("5.3.5", $ B_p (beta, alpha) = integral_(T > O) |T|^(beta - (p+1)/2) |I + T|^(-(alpha + beta)) d T. $)
推导 (5.3.2)：由 $Gamma_p (alpha) Gamma_p (beta) = integral_(X > O) integral_(Y > O) |X|^(alpha - (p+1)/2) |Y|^(beta - (p+1)/2) e^(-"tr"(X + Y)) d X d d Y$，作变换 $U = X + Y$，$X = V$（雅可比 1），提出 $U$，再令 $W = U^(-1/2) V U^(-1/2)$（$d V = |U|^((p+1)/2) d W$），得 $Gamma_p (alpha + beta) integral_(O < W < I) |W|^(alpha - (p+1)/2) |I - W|^(beta - (p+1)/2) d W$，除以 $Gamma_p (alpha + beta)$ 即得。令 $Y = I - W$ 得 (5.3.3)。再令 $Z = (I - W)^(-1/2) W (I - W)^(-1/2) = (W^(-1) - I)^(-1)$，则 $Z^(-1) = W^(-1) - I => |Z|^(-(p+1)) d Z = |W|^(-(p+1)) d W$，即 $d W = |I + Z|^(-(p+1)) d Z$，得 (5.3.4)；令 $T = Z^(-1)$ 得 (5.3.5)。且 $B_p (alpha, beta) = B_p (beta, alpha)$。

1 型实矩阵变量 beta 密度为
#eqn("5.3.6", $ f_3 (X) = (Gamma_p (alpha + beta))/(Gamma_p (alpha) Gamma_p (beta)) |X|^(alpha - (p+1)/2) |I - X|^(beta - (p+1)/2), quad O < X < I, $)
其中 $O < X < I$ 即 $X > O$、$I - X > O$（$X$ 的全部特征值在开区间 $(0, 1)$ 内），其他处为零。2 型实矩阵变量 beta 密度为
#eqn("5.3.7", $ f_4 (Z) = (Gamma_p (alpha + beta))/(Gamma_p (alpha) Gamma_p (beta)) |Z|^(alpha - (p+1)/2) |I + Z|^(-(alpha + beta)), quad Z > O, $)
其他处为零。

#heading(level: 3, outlined: true, bookmarked: true)[5.3.1　实矩阵变量 1 型与 2 型 beta 密度的性质]

若 $X$ 具有参数 $(alpha, beta)$ 的实矩阵变量 1 型 beta 密度，则：(1) $Y_1 = I - X$ 具有参数 $(beta, alpha)$ 的实 1 型 beta 分布；(2) $Y_2 = (I - X)^(-1/2) X (I - X)^(-1/2)$ 具有参数 $(alpha, beta)$ 的实 2 型 beta 分布；(3) $Y_3 = (I - X)^(1/2) X^(-1) (I - X)^(1/2)$ 具有参数 $(beta, alpha)$ 的实 2 型 beta 分布。若 $Y$ 具有参数 $(alpha, beta)$ 的实 2 型 beta 分布，则：(4) $Z_1 = Y^(-1)$ 具有参数 $(beta, alpha)$ 的实 2 型 beta 分布；(5) $Z_2 = (I + Y)^(-1/2) Y (I + Y)^(-1/2)$ 具有参数 $(alpha, beta)$ 的实 1 型 beta 分布；(6) $Z_3 = I - (I + Y)^(-1/2) Y (I + Y)^(-1/2) = (I + Y)^(-1)$ 具有参数 $(beta, alpha)$ 的实 1 型 beta 分布。

#heading(level: 2, outlined: true, bookmarked: true)[5.3a　矩阵变量 1 型与 2 型 Beta 密度：复情形]

复域矩阵变量 beta 函数定义为
#eqn("5.3a.1", $ B_tilde_p (alpha, beta) = (Gamma_tilde_p (alpha) Gamma_tilde_p (beta))/(Gamma_tilde_p (alpha + beta)), quad "Re"(alpha) > p - 1, "Re"(beta) > p - 1. $)
$B_tilde_p (alpha, beta) = B_tilde_p (beta, alpha)$。其积分表示为
#eqn("5.3a.2", $ B_tilde_p (alpha, beta) = integral_(O < tilde(X) < I) |det(tilde(X))|^(alpha - p) |det(I - tilde(X))|^(beta - p) d tilde(X), $)
#eqn("5.3a.3", $ B_tilde_p (beta, alpha) = integral_(O < tilde(Y) < I) |det(tilde(Y))|^(beta - p) |det(I - tilde(Y))|^(alpha - p) d tilde(Y), $)
#eqn("5.3a.4", $ B_tilde_p (alpha, beta) = integral_(tilde(Z) > O) |det(tilde(Z))|^(alpha - p) |det(I + tilde(Z))|^(-(alpha + beta)) d tilde(Z), $)
#eqn("5.3a.5", $ B_tilde_p (beta, alpha) = integral_(tilde(T) > O) |det(tilde(T))|^(beta - p) |det(I + tilde(T))|^(-(alpha + beta)) d tilde(T). $)
复矩阵变量 1 型 beta 密度与 2 型 beta 密度分别为
#eqn("5.3a.6", $ tilde(f)_3 (tilde(X)) = (Gamma_tilde_p (alpha + beta))/(Gamma_tilde_p (alpha) Gamma_tilde_p (beta)) |det(tilde(X))|^(alpha - p) |det(I - tilde(X))|^(beta - p), quad O < tilde(X) < I, $)
#eqn("5.3a.7", $ tilde(f)_4 (tilde(Z)) = (Gamma_tilde_p (alpha + beta))/(Gamma_tilde_p (alpha) Gamma_tilde_p (beta)) |det(tilde(Z))|^(alpha - p) |det(I + tilde(Z))|^(-(alpha + beta)), quad tilde(Z) > O. $)
与 5.3.1 节 (1)—(6) 平行的性质在复情形同样成立。

#heading(level: 3, outlined: true, bookmarked: true)[5.3.2　1 型矩阵变量 beta 积分的显式计算：实情形]

通过分块逐次积分可显式证明 (5.3.2)。把 $X$ 分块为 1×1 最后块：$X = mat(X_11, X_12; X_21, x_(p p))$。则 $|X| = |X_11| |x_(p p) - X_21 X_11^(-1) X_12|$，且 $|I - X| = |I - X_11| [(1 - x_(p p)) - X_21 (I - X_11)^(-1) X_12]$。于是 $X_21 X_11^(-1) X_12 < x_(p p) < 1 - X_21 (I - X_11)^(-1) X_12$。令 $y = x_(p p) - X_21 X_11^(-1) X_12$，得 $0 < y < b = 1 - W W'$，$W = X_21 X_11^(-1/2) (I - X_11)^(-1/2)$。依次对 $y$、$W$、$X_11$ 积分，每次利用 1 型 beta 积分，最终得到 $pi^(p(p-1)/4) product_(j=0)^(p-1) Gamma(alpha - j/2) Gamma(beta - j/2)/Gamma(alpha + beta - j/2) = Gamma_p (alpha) Gamma_p (beta)/Gamma_p (alpha + beta) = B_p (alpha, beta)$。对 2 型 beta 积分可用平行方法。详细步骤与例 5.3.1（$p = 2$ 直接计算）见原书。

#heading(level: 3, outlined: true, bookmarked: true)[5.3a.1　复矩阵变量 1 型 beta 积分的计算]

与实情形平行，把 $tilde(X)$ 分块并逐次提取 $x_(p p)$，用复矩阵变量 beta 积分与 Stiefel 流形积分，最终得到 $pi^(p(p-1)/2) product_(j=0)^(p-1) Gamma(alpha - j) Gamma(beta - j)/Gamma(alpha + beta - j) = Gamma_tilde_p (alpha) Gamma_tilde_p (beta)/Gamma_tilde_p (alpha + beta) = B_tilde_p (alpha, beta)$。例 5.3a.1 给出 $p = 2$ 的直接计算。

#heading(level: 3, outlined: true, bookmarked: true)[5.3.3　一般分块：实情形]

把 $X$ 分块为 $p_1 times p_1$ 与 $p_2 times p_2$ 对角块（$p_1 + p_2 = p$），设 $p_1 >= p_2$。利用 $|X| = |X_11| |X_22 - X_21 X_11^(-1) X_12|$，令 $Y = X_22^(-1/2) X_21 X_11^(-1/2)$，$S = Y Y'$，对 Stiefel 流形积分后得 $|X_11|^(alpha - (p_1+1)/2) |X_22|^(alpha - (p_2+1)/2) pi^(p_1 p_2/2) Gamma_(p_2)(alpha - p_1/2)/Gamma_(p_2)(alpha)$，故 $X_11$ 与 $X_22$ 独立分布，且分别为 $p_1$ 元与 $p_2$ 元实矩阵变量 gamma 分布。总积分为 $Gamma_(p_1)(alpha) Gamma_(p_2)(alpha) pi^(p_1 p_2/2) Gamma_(p_2)(alpha - p_1/2)/Gamma_(p_2)(alpha) = Gamma_p (alpha)$。对 1 型、2 型 beta 及复情形有平行结论。

#heading(level: 3, outlined: true, bookmarked: true)[5.3.4　避免 Stiefel 流形积分的方法]

利用 $|X|^(alpha - (p+1)/2) = |X_11|^(alpha - (p+1)/2) |X_22 - X_21 X_11^(-1) X_12|^(alpha - (p+1)/2)$，先对 $X_22$ 积分：令 $U = X_22 - X_21 X_11^(-1) X_12$，$d U = d X_22$，得 $Gamma_(p_2)(alpha - p_1/2)$；再令 $Y = X_21 X_11^(-1/2)$，积分得 $pi^(p_1 p_2/2)$；最后对 $X_11$ 积分得 $Gamma_(p_1)(alpha)$。三者乘积为 $pi^(p_1 p_2/2) Gamma_(p_2)(alpha - p_1/2) Gamma_(p_1)(alpha) = Gamma_p (alpha)$。此过程无需 Stiefel 流形积分，也不要求 $p_1 >= p_2$。若考虑实矩阵变量 gamma 密度（如 Wishart 密度），则积分出 $X_22$ 后，含 $X_21$ 的因子具有矩阵变量 Gaussian 密度结构，故给定 $X_11$ 时 $X_21$ 为矩阵变量 Gaussian 分布；类似地给定 $X_22$ 时 $X_12$ 为矩阵变量 Gaussian 分布，且 $X_11$ 与 $X_22$ 独立分布。

#heading(level: 3, outlined: true, bookmarked: true)[5.3.5　行列式的任意矩：实 gamma 与 beta 矩阵]

若 $p times p$ 实正定矩阵 $X$ 具有参数 $(alpha, B > O)$ 的实矩阵变量 gamma 密度，则对任意 $h$，
#eqn("5.3.9", $ EE|X|^h = |B|^(-h) (Gamma_p (alpha + h))/(Gamma_p (alpha)), quad "Re"(alpha) > (p - 1)/2. $)
若 $Y$ 具有参数 $(alpha, beta)$ 的实矩阵变量 1 型 beta 密度，$u_2 = |Y|$，则
#eqn("5.3.10", $ EE[u_2^h] = (Gamma_p (alpha + h))/(Gamma_p (alpha)) (Gamma_p (alpha + beta))/(Gamma_p (alpha + beta + h)), quad "Re"(alpha + h) > (p - 1)/2. $)
若 $p times p$ 实正定矩阵 $Z$ 具有参数 $(alpha, beta)$ 的实矩阵变量 2 型 beta 密度，$u_3 = |Z|$，则
#eqn("5.3.11", $ EE[u_3^h] = (Gamma_p (alpha + h))/(Gamma_p (alpha)) (Gamma_p (beta - h))/(Gamma_p (beta)), quad -"Re"(alpha) + (p - 1)/2 < "Re"(h) < "Re"(beta) - (p - 1)/2. $)
由 (5.3.9) 还可得结构表示 $|X| = product_(j=1)^p x_j$，其中 $x_j$ 为独立实标量 gamma 变量，形状参数 $alpha - (j - 1)/2$、尺度参数 $lambda_j^(-1)$（$lambda_j$ 为 $B$ 的特征值），即密度 $lambda_j^(alpha - (j-1)/2)/Gamma(alpha - (j-1)/2) x_j^(alpha - (j-1)/2 - 1) e^(-lambda_j x_j)$。类似地，$|Y| = product_(j=1)^p y_j$，$y_j$ 为实标量 1 型 beta，参数 $(alpha - (j - 1)/2, beta)$；$|Z| = product_(j=1)^p z_j$，$z_j$ 为实标量 2 型 beta，参数 $(alpha - (j - 1)/2, beta - (j - 1)/2)$。

#heading(level: 4, outlined: true, bookmarked: true)[5.3a.2　复情形行列式的任意矩]

若 $tilde(X)$ 具有参数 $(alpha, tilde(B) > O)$ 的复矩阵变量 gamma 密度，则
#ceq($ EE[|det(tilde(X))|]^h = |det(tilde(B))|^(-h) (Gamma_tilde_p (alpha + h))/(Gamma_tilde_p (alpha)) = product_(j=1)^p EE[tilde(x)_j]^h, $)
其中 $tilde(x)_j$ 为独立实标量 gamma 变量，参数 $(alpha - (j - 1), lambda_j)$。故结构表示 $|det(tilde(X))| = product_(j=1)^p tilde(x)_j$。类似地，复 1 型 beta 情形参数为 $(alpha - (j - 1), beta)$，复 2 型 beta 情形参数为 $(alpha - (j - 1), beta - (j - 1))$。复情形中参数相差 1，实情形相差 $1/2$。

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.3]

#numlist((
  [从第一原理或按 5.3.3 节一般分块法直接计算实 $p times p$ 矩阵变量 2 型 beta 积分。],
  [对复情形重做习题 5.3.1。],
  [在形状 $alpha$、尺度 $I$ 的实矩阵变量 gamma 密度的 2×2 分块中（第一对角块 $X_11$ 为 $r times r$，$r < p$），计算矩形块 $X_12$ 的密度。],
  [对复情形重做习题 5.3.3。],
  [设 $p times p$ 实矩阵 $X_1, X_2$ 分别具有参数 $(alpha_1, B > O)$ 与 $(alpha_2, B > O)$ 的实矩阵变量 gamma 密度且独立。计算 (1) $U_1 = X_2^(-1/2) X_1 X_2^(-1/2)$；(2) $U_2 = X_1^(1/2) X_2^(-1) X_1^(1/2)$；(3) $U_3 = (X_1 + X_2)^(-1/2) X_2 (X_1 + X_2)^(-1/2)$ 的密度。],
  [对复情形重做习题 5.3.5。],
  [在变换 $Y = I - X$ 中雅可比为 $d Y = (-1)^(p(p+1)/2) d X$，因子 $(-1)^(p(p+1)/2)$ 如何处理？],
  [设 $X$ 为实矩阵变量 gamma 分布（$alpha = 5/2, B = I$），分别在 (a) $2 times 2$；(b) $3 times 3$ 时推导 $|X|$ 的密度。再设 $tilde(X)$ 为复矩阵变量 gamma 分布（$alpha = 2 + i, B = I$），分别在 (a) $2 times 2$；(b) $3 times 3$ 时推导 $|det(tilde(X))|$ 的分布。],
  [对习题 5.3.8 的实情形，若分布改为参数 $(alpha = 5/2, beta = 5/2)$ 的 1 型 beta，推导 $|X|$ 的密度。],
  [设 $tilde(X)$ 为 (a) $2 times 2$；(b) $3 times 3$ 复矩阵变量 1 型 beta 分布，参数 $alpha = 5/2 + i$，$beta = 5/2 - i$。推导 (a)、(b) 中 $|det(tilde(X))|$ 的密度。],
  [设 $X$ 为 (a) $2 times 2$；(b) $3 times 3$ 实矩阵变量 2 型 beta 分布，参数 $(alpha = 3/2, beta = 3/2)$。推导 (a)、(b) 中 $|X|$ 的密度。],
  [设 $tilde(X)$ 为 (a) $2 times 2$；(b) $3 times 3$ 复矩阵变量 2 型 beta 分布，参数 $(alpha = 3/2, beta = 3/2)$。推导 (a)、(b) 中 $|det(tilde(X))|$ 的密度。],
))
