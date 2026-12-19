#import "../template.typ": *

= 习题解答

#counter(math.equation).update(0)

#heading(level: 2, numbering: none)[习题 1.1：旋量指标的操作]
西格玛矩阵四矢量定义为
$\( macron(sigma)^mu \)^(dot(alpha) alpha) := \( upright(bold(1)) \, - arrow(sigma) \)^top$，其中
$arrow(sigma) = \( hat(sigma)_1 \, hat(sigma)_2 \, hat(sigma)_3 \)$
是泡利矩阵 $hat(sigma)_i$ 的列表。#footnote[为清晰起见，这里我们用
$hat(sigma)_i$（$i = 1 \, 2 \, 3$）表示第 $i$ 个泡利矩阵。这样一来，符号
$sigma$ 就明确地指西格玛矩阵四矢量及其分量。这一区分是必要的，因为 (5.2)
意味着 $sigma_i = - hat(sigma)_i$。] 我们把
$\( sigma^mu \)_(alpha dot(alpha)) = - epsilon.alt_(dot(alpha) dot(beta)) \( macron(sigma)^mu \)^(dot(beta) beta) epsilon.alt_(beta alpha)$
改写为矩阵记号，即
$ sigma^mu = - mat(delim: "(", 0, 1; - 1, 0; #none) dot.op macron(sigma)^mu dot.op mat(delim: "(", 0, 1; - 1, 0; #none) thin . $
代入 $macron(sigma)^mu$ 的显式表达式即得 $sigma^0 = upright(bold(1))$ 和
$sigma^i = hat(sigma)_i$，于是
$sigma^mu = \( upright(bold(1)) \, arrow(sigma) \)^top$。将后者乘以度规张量即可证明第二个恒等式，
$ sigma_mu = eta_(mu nu) sigma^nu = mat(delim: "(", 1, 0, 0, 0; 0, - 1, 0, 0; 0, 0, - 1, 0; 0, 0, 0, - 1; #none) dot.op vec(upright(bold(1)), hat(sigma)_1, hat(sigma)_2, hat(sigma)_3, ) = \( upright(bold(1)) \, - arrow(sigma) \)^top thin . $

为证明第三个恒等式
$upright(T r) (sigma^mu macron(sigma)^nu) = 2 eta^(mu nu)$，我们对 $mu$
和 $nu$ 取固定值来考察它。 泡利矩阵的迹为零并满足反对易关系
${ hat(sigma)_i \, hat(sigma)_j } = 2 delta_(i j)$，这意味着
$ upright(T r) (sigma^0 macron(sigma)^0) = upright(T r) (upright(bold(1))) = 2 thin \, & quad upright(T r) (sigma^0 macron(sigma)^i) = - upright(T r) (hat(sigma)_i) = 0 thin \,\ upright(T r) (sigma^i macron(sigma)^0) = upright(T r) (hat(sigma)_i) = 0 thin \, & quad upright(T r) (sigma^i macron(sigma)^j) = - upright(T r) (hat(sigma)_i hat(sigma)_j) = - 2 delta_(i j) thin \,\ $ 其中 $i \, j = 1 \, 2 \, 3$。把这些结果合起来便得到第三个恒等式。
 泡利矩阵和单位矩阵构成了所有 $2 times 2$
矩阵的一组基。因此，任意 $2 times 2$ 矩阵 $M_(alpha dot(alpha))$
都可以表示为
$ M_(alpha dot(alpha)) = m_mu \( sigma^mu \)_(alpha dot(alpha)) thin . $
用 $\( macron(sigma)^nu \)^(dot(alpha) beta)$
从两边缩并指标，并利用第三个恒等式计算迹，就可以把展开系数用 $M$ 表示为
$m^mu = upright(T r) (M macron(sigma)^mu) \/ 2$。 把它代入
$M_(alpha dot(alpha))$ 的展开式，得到
$ 2 thin M_(alpha dot(alpha)) = M_(beta dot(beta)) \( macron(sigma)_mu \)^(dot(beta) beta) \( sigma^mu \)_(alpha dot(alpha)) thin . $
由于这对任意矩阵 $M$ 都成立，因此有
$ \( sigma^mu \)_(alpha dot(alpha)) \( macron(sigma)_mu \)^(dot(beta) beta) = 2 thin delta_(thin alpha)^beta delta_(thin beta)^(dot(beta)) thin . $
用合适的列维--奇维塔张量从两边缩并即得第四个恒等式。

#heading(level: 2, numbering: none)[习题
1.2：无质量狄拉克方程与外尔旋量]
#block[
#set enum(numbering: "a)", start: 1)
+ 任意狄拉克旋量 $xi$ 都可以分解为 $xi = xi_(+) + xi_(-)$，其中
  $xi_plus.minus$ 满足螺旋度关系
  $ P^plus.minus xi_plus.minus = xi_plus.minus thin \, #h(2em) quad P_plus.minus xi_minus.plus = 0 thin \, $
  其中 $P_plus.minus = \( upright(bold(1)) plus.minus gamma^5 \) \/ 2$。
  利用 (1.24) 中 $gamma$ 矩阵的狄拉克表示，我们有
  $ P_plus.minus = mat(delim: "(", upright(bold(1))_2, plus.minus upright(bold(1))_2; plus.minus upright(bold(1))_2, upright(bold(1))_2) thin . $
  于是螺旋度关系把 $xi_plus.minus$ 的形式限制为只有两个独立分量：
  $ xi_(+) = (xi^0 \, xi^1 \, xi^0 \, xi^1)^top thin \, #h(2em) xi_(-) = (xi^0 \, xi^1 \, - xi^0 \, - xi^1)^top thin . $
  事实上，$u_(+)$ 和 $v_(-)$（以及 $u_(-)$ 和 $u_(+)$）就具有
  $xi^(+)$（$xi^(-)$）的形式。现在我们专注于 $xi_(+)$。我们把变量从
  $k^mu$ 换成 $k^plus.minus$ 和
  $upright(e)^(upright(i) phi.alt)$，这样做的好处是可以自动实现
  $k^2 = 0$。于是我们有
  $ gamma^mu k_mu = mat(delim: "(", frac(k^(+) + k^(-), 2), 0, frac(k^(-) - k^(+), 2), - upright(e)^(- upright(i) phi.alt) sqrt(k^(+) k^(-)); 0, frac(k^(+) + k^(-), 2), - upright(e)^(upright(i) phi.alt) sqrt(k^(+) k^(-)), frac(k^(+) - k^(-), 2); frac(k^(+) - k^(-), 2), upright(e)^(- upright(i) phi.alt) sqrt(k^(+) k^(-)), - frac(k^(+) + k^(-), 2), 0; upright(e)^(upright(i) phi.alt) sqrt(k^(+) k^(-)), frac(k^(-) - k^(+), 2), 0, - frac(k^(+) + k^(-), 2); #none) thin . $
  把 $xi_(+)$ 的一般形式代入狄拉克方程 $gamma^mu k_mu xi^(+) = 0$
  得到一个方程，它用 $xi^0$ 定出了 $xi^1$，
  $ xi^1 = upright(e)^(upright(i) phi.alt) sqrt(k^(-) / k^(+)) thin xi^0 thin . $
  由于该方程是齐次的，整体归一化是任意的。取
  $xi^0 = sqrt(k^(+)) \/ sqrt(2)$ 就给出上面给出的
  $xi_(+) = u_(+) = v_(-)$ 的表达式。


+ 对任意狄拉克旋量 $xi$，我们有
  $ macron(xi) P_plus.minus = xi^dagger gamma^0 P_plus.minus = xi^dagger P_minus.plus gamma^0 = (gamma^0 P_plus.minus xi)^dagger thin \, $
  其中我们用了 $\( gamma^5 \)^dagger = gamma^5$ 以及
  ${ gamma^5 \, gamma^0 } = 0$。由此可得
  $ macron(u)_plus.minus P_plus.minus = 0 thin \, #h(2em) macron(u)_plus.minus P_minus.plus = macron(u)_plus.minus thin \, #h(2em) macron(v)_plus.minus P_plus.minus = macron(v)_plus.minus thin \, #h(2em) macron(v)_plus.minus P_minus.plus = 0 thin . $

+ 通过矩阵乘法，我们得到 $U$ 的显式表达式
  $ U = 1 / sqrt(2) mat(delim: "(", upright(bold(1))_2, - upright(bold(1))_2; upright(bold(1))_2, upright(bold(1))_2; #none) thin \, $
  它确实是一个幺正矩阵。于是手征表示中的狄拉克矩阵为
  $ gamma_(upright("ch"))^0 = U gamma^0 U^dagger = mat(delim: "(", 0, upright(bold(1))_(2 times 2); upright(bold(1))_(2 times 2), 0) thin \, #h(2em) gamma_(upright("ch"))^i = U gamma^i U^dagger = mat(delim: "(", 0, arrow(sigma)^i; - arrow(sigma)^i, 0) thin \, $
  其中 $i = 1 \, 2 \, 3$。把它们合在一起便得到
  $ gamma_(upright("ch"))^mu = mat(delim: "(", 0, sigma^mu; overline(sigma)^mu, 0; #none) thin . $
  类似地，我们得到 $gamma^5$ 的表达式，在该表象下它是对角的，
  $ gamma_(upright("ch"))^5 = U gamma^5 U^dagger = mat(delim: "(", - upright(bold(1))_2, 0; 0, upright(bold(1))_2) thin . $
  最后，手征表示中狄拉克方程的解为
  $ U u_(+) = (0 \, 0 \, sqrt(k^(+)) \, upright(e)^(upright(i) phi.alt) sqrt(k^(-)))^top thin \, #h(2em) U u_(-) = (sqrt(k^(-)) upright(e)^(- upright(i) phi.alt) \, - sqrt(k^(+)) \, 0 \, 0)^top thin \, $
  对 $v_plus.minus$ similarly 成立。

+ 在手征表示~(5.16) 中，四个狄拉克矩阵的乘积为
  $ gamma^mu gamma^nu gamma^rho gamma^tau = mat(delim: "(", sigma^mu macron(sigma)^nu sigma^rho macron(sigma)^tau, 0; 0, macron(sigma)^mu sigma^nu macron(sigma)^rho sigma^tau; #none) thin . $
  右乘
  $ 1 / 2 (upright(bold(1)) - gamma_5) = mat(delim: "(", upright(bold(1)), 0; 0, 0; #none) $
  即选取左上角的元素，
  $ 1 / 2 gamma^mu gamma^nu gamma^rho gamma^tau (upright(bold(1)) - gamma_5) = mat(delim: "(", sigma^mu macron(sigma)^nu sigma^rho macron(sigma)^tau, 0; 0, 0; #none) thin . $
  对该式两边取迹，最终即得式~(1.29)。注意这一结果并不依赖于狄拉克矩阵的具体表示，因为联系不同表示的幺正矩阵在取迹时会相互抵消。若改用
  $upright(bold(1)) + gamma_5$，则可得到关于
  $upright(T r) (macron(sigma)^mu sigma^nu macron(sigma)^rho sigma^tau)$
  的关系式。
]

#heading(level: 2, numbering: none)[练习 1.3：SU($N_c$) 恒等式]
#block[
#set enum(numbering: "a)", start: 1)
+ 生成子的雅可比恒等式~(1.49)
  可以通过直接展开所有对易子来证明。我们回忆一下，对易子是双线性的。
  左边第一项给出
  $ [T^a \, \[ T^b \, T^c \]] = T^a T^b T^c - T^a T^c T^b - T^b T^c T^a + T^c T^b T^a thin . $
  将该式两边对指标作循环求和（${ a \, b \, c }$、${ b \, c \, a }$、${ c \, a \, b }$），即得
  (1.49)。

+ 我们将对易关系~(1.46) 代入生成元的雅可比恒等式~(1.49)。第一项给出
  $ [T^a \, \[ T^b \, T^c \]] = - 2 f^(b c e) f^(a e g) T^g thin . $
  对指标取循环求和并去掉整体常数因子，我们得到
  $ (f^(a b e) f^(c e g) + f^(b c e) f^(a e g) + f^(c a e) f^(b e g)) T^g = 0 thin . $
  我们回忆一下，重复出现的指标要对其求和。由于生成元 $T^g$
  是线性无关的，它们在 (5.24)
  中的系数必须分别为零。这就给出了雅可比恒等式~(1.50)。

+ 任意 $N_c times N_c$ 复矩阵 $M$ 都可以分解为单位矩阵
  $upright(bold(1))_(N_c)$ 与 $s u \( N_c \)$ 生成元 $T^a$（其中
  $a = 1 \, dots.h \, N_c^2 - 1$）之和，
  $ M = m_0 thin upright(bold(1))_(N_c) + m_a thin T^a thin . $ 如同
  usual，重复的指标要对其求和。展开式的系数可以通过两边分别乘以
  $upright(bold(1))_N$ 和 $T^a$ 并取迹来得到。利用 $T^a$ 的无迹性以及
  $upright(T r) T^a T^b = delta^(a b)$，我们得到
  $m_0 = upright(T r) \( M \) \/ N_c$ 以及
  $m_a = upright(T r) \( M T^a \)$。于是我们把展开式改写为
  $ [(T^a)_(i_1)^(med j_1) (T^a)_(i_2)^(med j_2) - delta_(i_1)^(med j_2) delta_(i_2)^(med j_1) + 1 / N_c delta_(i_1)^(med j_1) delta_(i_2)^(med j_2)] M_(j_2)^(med i_2) = 0 thin . $
  由于该方程对任意复矩阵 $M$ 都成立，因此 $M_(j_2)^(med i_2)$
  的系数必然为零。这就得到了所要的关系式。
]

#heading(level: 2, numbering: none)[练习 1.4：卡西米尔算符]
#block[
#set enum(numbering: "a)", start: 1)
+ $T^a T^a$ 与生成元 $T^b$ 的对易子为
  $ [T^a T^a \, T^b] & = T^a [T^a \, T^b] + [T^a \, T^b] T^a\ & = upright(i) sqrt(2) f^(a b c) (T^a T^c + T^c T^a) thin \, $ 它由于
  $f^(a b c)$ 的反对称性而为零。在第一行中我们用了
  $\[ A B \, C \] = A \[ B \, C \] + \[ A \, C \] B$，这可以通过展开所有对易子来证明；在第二行中我们应用了对易关系~(1.46)。

+ 基本表示的卡西米尔不变量可直接由完备性关系~(1.51) 得到，
  $ (T_F^a)_i^(med k) (T_F^a)_k^(med j) & = delta_i^(med j) delta_k^(med k) - 1 / N_c delta_i^(med k) delta_k^(med j)\ & = frac(N_c^2 - 1, N_c) (upright(bold(1))_(N_c))_(i j) thin \, $
  由此我们读出 $C_F = \( N_c^2 - 1 \) \/ N_c$。对于伴随表示，我们利用
  (1.56) 用结构常数表示生成元，
  $ (T_A^a T_A^a)^(b c) = 2 f^(b a k) f^(c a k) thin . $ 我们通过 (1.48)
  用生成元表示其中一个结构常数，
  $ (T_A^a T_A^a)^(b c) = - upright(i) 2 sqrt(2) upright(T r) (T_F^b T_F^a T_F^k) f^(c a k) thin \, $
  这里我们还用了 $f^(c a k)$
  的反对称性，从而把对易子从迹中去掉。接下来，我们把 $f^(c a k)$
  移到迹中，并用对易子重写 $f^(c a k) T_F^k$，
  $ (T_A^a T_A^a)^(b c) = 2 upright(T r) (T_F^b T_F^a \[ T_F^a \, T_F^c \]) thin . $
  最后应用完备性关系~(1.51) 得到
  $ (T_A^a T_A^a)^(b c) = 2 thin N_c (upright(bold(1)))^(b c) thin \, $
  由此我们看到 $C_A = 2 thin N_c$。 \
  注意，在许多 QCD 的语境中，通常将生成元归一化为
  $upright(T r) \( T^a T^b \) = delta^(a b) \/ 2$，这与我们在此处采用的
  $upright(T r) \( T^a T^b \) = delta^(a b)$
  不同。这种不同的归一化会导致 $C_A = N_c$ 以及
  $C_F = \( N_c^2 - 1 \) \/ \( 2 N_c \)$。
]

#heading(level: 2, numbering: none)[练习 1.5：旋量恒等式]
恒等式 a) 和 b) 可以直接由 bra-ket 记号的定义以及用泡利矩阵表示的
$gamma^mu$ 的表达式得到，
$ \[ i \| gamma^mu \| j chevron.r = mat(delim: "(", 0, tilde(lambda)_i; #none) dot.op mat(delim: "(", 0, sigma^mu; macron(sigma)^mu, 0; #none) dot.op vec(lambda_j, 0, ) = \( tilde(lambda)_i \)_(dot(alpha)) \( macron(sigma)^mu \)^(dot(alpha) alpha) \( lambda_j \)_alpha thin \, $
$ chevron.l i \| gamma^mu \| j \] = mat(delim: "(", lambda_i, 0; #none) dot.op mat(delim: "(", 0, sigma^mu; macron(sigma)^mu, 0; #none) dot.op vec(0, tilde(lambda)_j, ) = lambda_i^alpha \( sigma^mu \)_(alpha dot(alpha)) tilde(lambda)_j^(dot(alpha)) thin . $
在上述恒等式中取 $j = i$，并利用
$\( sigma^mu \)_(beta dot(beta)) = epsilon.alt_(beta alpha) epsilon.alt_(dot(beta) dot(alpha)) \( macron(sigma)^mu \)^(dot(alpha) alpha)$，即得关系
c)，
$ \[ i \| gamma^mu \| i chevron.r = epsilon.alt_(dot(alpha) dot(beta)) tilde(lambda)_i^(dot(beta)) \( macron(sigma)^mu \)^(dot(alpha) alpha) epsilon.alt_(alpha beta) lambda_i^beta = lambda_i^beta \( sigma^mu \)_(beta dot(beta)) tilde(lambda)_i^(dot(beta)) = chevron.l i \| gamma^mu \| i \] thin . $
将恒等式
$tilde(lambda)_i^(dot(alpha)) lambda_i^alpha = p_i^mu \( macron(sigma)_mu \)^(dot(alpha) alpha)$
与 $upright("tr") (sigma^mu macron(sigma)^nu) = 2 eta^(mu nu)$ 代入取
$j = i$ 的 b) 中，即得关系 d)，
$ chevron.l i \| gamma^mu \| i \] = \( sigma^mu \)_(alpha dot(alpha)) \( p_i \)_nu \( macron(sigma)^nu \)^(dot(alpha) alpha) = 2 p_i^mu thin . $
为了证明舒滕（Schouten）恒等式，我们回忆一下旋量 $lambda_i$
是一个二维对象。因此我们可以用 $lambda_1$ 和 $lambda_2$ 构造的基来展开
$lambda_3$，
$ lambda_3^alpha = c_1 lambda_1^alpha + c_2 lambda_2^alpha thin . $
分别用 $lambda_1$ 和 $lambda_2$ 与该方程两边缩并，便得到关于系数 $c_1$
和 $c_2$ 的线性方程组，
$ {chevron.l 3 1 chevron.r = c_2 chevron.l 2 1 chevron.r\ chevron.l 3 2 chevron.r = c_1 chevron.l 1 2 chevron.r\ thin . $ 将该方程组的解代入式~(5.37) 并整理各项，即得舒滕恒等式。
最后，由恒等式 a) 以及
$\( macron(sigma)^mu \)^(dot(alpha) beta) \( macron(sigma)_mu \)^(dot(beta) alpha) = 2 epsilon.alt^(dot(alpha) dot(beta)) epsilon.alt^(beta alpha)$
可得费米（Fierz）重排，
$ \[ i \| gamma^mu \| j chevron.r \[ k \| gamma_mu \| l chevron.r & = \( tilde(lambda)_i \)_(dot(alpha)) \( macron(sigma)^mu \)^(dot(alpha) beta) \( lambda_j \)_beta \( tilde(lambda)_k \)_(dot(beta)) \( macron(sigma)_mu \)^(dot(beta) alpha) \( lambda_l \)_alpha\ & = 2 \( tilde(lambda)_i \)_(dot(alpha)) epsilon.alt^(dot(alpha) dot(beta)) \( tilde(lambda)_k \)_(dot(beta)) \( lambda_j \)_beta epsilon.alt^(beta alpha) \( lambda_l \)_alpha\ & = 2 \[ i k \] chevron.l l j chevron.r thin . $

#heading(level: 2, numbering: none)[练习
1.6：旋量--螺旋度形式中的洛伦兹生成子]
#block[
#set enum(numbering: "a)", start: 1)
+ 标量表示中的洛伦兹生成子可由将 (1.10) 中与 $x$ 无关的表示矩阵
  $S^(mu nu)$ 置零得到：
  $ M^(mu nu) = upright(i) thin (x^mu thin frac(partial, partial x_nu) - x^nu thin frac(partial, partial x_mu)) thin . $
  我们用 $M^(mu nu)$ 作用在一个一般函数 $f \( x \)$
  上，并用其傅里叶变换表示为
  $f \( x \) = integral upright(d)^4 p thin upright(e)^(upright(i) p dot.op x) tilde(f) \( p \)$。通过分部积分并利用
  $x^mu = - upright(i) frac(partial, partial p_mu) upright(e)^(upright(i) p dot.op x)$，我们得到
  $ M^(mu nu) f \( x \) = integral upright(d)^4 p thin upright(e)^(upright(i) p dot.op x) tilde(M)^(mu nu) tilde(f) \( p \) thin \, $
  其中
  $ tilde(M)^(mu nu) = upright(i) (p^mu frac(partial, partial p_nu) - p^nu frac(partial, partial p_mu)) $
  是洛伦兹生成子在动量空间中的实现。事实上，可以验证生成子的这种形式满足式~(1.8)
  和~(1.9) 中庞加莱代数的对易关系。

+ 我们先从 $m_(alpha beta)$ 开始。把 $S_(upright(L))^(mu nu)$
  的指标写出来是有益的，
  $ (S_(upright(L))^(mu nu))_(alpha beta) = upright(i) / 4 epsilon.alt_(beta gamma) [(sigma^mu)_(alpha dot(alpha)) (macron(sigma)^nu)^(dot(alpha) gamma) - (sigma^nu)_(alpha dot(alpha)) (macron(sigma)^mu)^(dot(alpha) gamma)] thin . $
  将其与 $tilde(M)_(mu nu)$ 缩并并作一点旋量代数运算，得到
  $ m_(alpha beta) = 1 / 2 lambda_beta (sigma^mu)_(alpha dot(alpha)) tilde(lambda)^(dot(alpha)) frac(partial, partial p^mu) + 1 / 2 lambda_alpha tilde(lambda)_(dot(alpha)) (macron(sigma)^mu)^(dot(alpha) gamma) epsilon.alt_(gamma beta) frac(partial, partial p^mu) thin . $
  现在需要把对 $p^mu$ 的导数用对 $lambda^alpha$ 和
  $tilde(lambda)^(dot(alpha))$ 的导数来表示。为此，我们使用恒等式
  $p^mu = tilde(lambda)^(dot(alpha)) lambda^alpha (sigma^mu)_(alpha dot(alpha)) \/ 2$（见练习~1.5），它使我们能够使用链式法则，
  $ frac(partial, partial lambda^alpha) = frac(partial p^mu, partial lambda^alpha) frac(partial, partial p^mu) = 1 / 2 (sigma^mu)_(alpha dot(alpha)) tilde(lambda)^(dot(alpha)) frac(partial, partial p^mu) thin . $
  这就处理了 (5.44)
  右端的第一项。对于第二项，我们做同样的事情，但使用等价的恒等式
  $p^mu = lambda_alpha tilde(lambda)_(dot(alpha)) (macron(sigma)^mu)^(dot(alpha) alpha) \/ 2$。利用
  $frac(partial lambda_beta, partial lambda^alpha) = epsilon.alt_(beta alpha)$，我们得到
  $ frac(partial, partial lambda^alpha) = 1 / 2 tilde(lambda)_(dot(beta)) (macron(sigma)^mu)^(dot(beta) beta) epsilon.alt_(beta alpha) frac(partial, partial p^mu) thin . $
  将式~(5.45) 和~(5.46) 代入 (5.44)，最终就得到 $m_(alpha beta)$
  所需的表达式。$overline(m)_(dot(alpha) dot(beta))$ 的计算是类似的。

+ $n$ 粒子生成元由下式给出
  $  & m_(alpha beta) = sum_(k = 1)^n (lambda_(k alpha) frac(partial, partial lambda_k^beta) + lambda_(k beta) frac(partial, partial lambda_k^alpha)) thin \, quad overline(m)_(dot(alpha) dot(beta)) = sum_(k = 1)^n (tilde(lambda)_(k dot(alpha)) frac(partial, partial tilde(lambda)_k^(dot(beta))) + tilde(lambda)_(k dot(beta)) frac(partial, partial tilde(lambda)_k^(dot(alpha)))) thin \,\ & tilde(M)^(mu nu) = upright(i) sum_(k = 1)^n (p_k^mu frac(partial, partial p_(k nu)) - p_k^nu frac(partial, partial p_(k mu))) thin . $
  我们用 $m_(alpha beta)$ 和 $overline(m)_(dot(alpha) dot(beta))$ 作用在
  $chevron.l i j chevron.r = lambda_i^gamma lambda_(j thin gamma)$ 和
  $\[ i j \] = tilde(lambda)_(i thin dot(gamma)) lambda_j^(dot(gamma))$
  上。$chevron.l i j chevron.r$（$\[ i j \]$）只依赖于
  $lambda_i$（$tilde(lambda)_i$）旋量，因而显然被
  $overline(m)_(dot(alpha) dot(beta))$（$m_(alpha beta)$）湮灭。再多做一点旋量代数，我们可以证明
  $chevron.l i j chevron.r$ 同样被 $m_(alpha beta)$ 湮灭，
  $ m_(alpha beta) chevron.l i j chevron.r & = sum_(k = 1)^n [delta_(i k) delta_(thin beta)^gamma lambda_(k thin alpha) lambda_(j thin gamma) + delta_(j k) epsilon.alt_(gamma beta) lambda_(k thin alpha) lambda_i^gamma + (alpha arrow.l.r beta)] =\ & = lambda_(i thin alpha) lambda_(j thin beta) - lambda_(i thin beta) lambda_(j thin alpha) + (alpha arrow.l.r beta) = 0 thin . $
  类似地，我们可以证明
  $overline(m)_(dot(alpha) dot(beta)) \[ i j \] = 0$。洛伦兹生成元是一阶微分算符。因此，任何洛伦兹不变量的函数也是洛伦兹不变的。于是我们可以立即断定
  $s_(i j) = chevron.l i j chevron.r \[ j i \]$ 被 $m_(alpha beta)$ 和
  $overline(m)_(dot(alpha) dot(beta))$ 湮灭。或者，我们也可以证明
  $ tilde(M)_(mu nu) s_(i j) = 2 upright(i) [p_(i mu) p_(j nu) + p_(i nu) p_(j mu) - (mu arrow.l.r nu)] = 0 thin . $
]

#heading(level: 2, numbering: none)[习题 1.7：胶子极化]
#block[
#set enum(numbering: "a)", start: 1)
+ 为了构造极化矢量的显式表达式，我们写出一个一般的拟设，并施加约束来固定所有自由系数。极化矢量
  $epsilon.alt_i^(dot(alpha) alpha)$
  是一个四维对象，它满足涉及相应外动量
  $p_i^(dot(alpha) alpha) = tilde(lambda)_i^(dot(alpha)) lambda_i^alpha$
  和参考矢量
  $r_i^(dot(alpha) alpha) = tilde(mu)_i^(dot(alpha)) mu^alpha$
  的约束。对于一般的运动学构型，即当 $p_i dot.op r_i eq.not 0$（因而
  $chevron.l lambda_i mu_i chevron.r eq.not 0$ 且
  $\[ tilde(lambda)_i tilde(mu)_i \] eq.not 0$）时，可以证明
  $tilde(lambda)_i^(dot(alpha)) lambda_i^alpha$、$tilde(mu)_i^(dot(alpha)) mu_i^alpha$、
  $tilde(lambda)_i^(dot(alpha)) mu_i^alpha$ 和
  $tilde(mu)_i^(dot(alpha)) lambda_i^alpha$
  是线性无关的，因此构成了一组基，我们可以在这组基上展开
  $epsilon.alt_i^(dot(alpha) alpha)$。于是我们对
  $epsilon.alt_i^(dot(alpha) alpha)$ 的拟设为
  $ epsilon.alt_i^(dot(alpha) alpha) = c_1 thin tilde(lambda)_i^(dot(alpha)) lambda_i^alpha + c_2 thin tilde(mu)_i^(dot(alpha)) mu_i^alpha + c_3 thin tilde(lambda)_i^(dot(alpha)) mu_i^alpha + c_4 thin tilde(mu)_i^(dot(alpha)) lambda_i^alpha thin . $
  横截性条件和规范选择
  $  & epsilon.alt_i^(dot(alpha) alpha) (p_i)_(alpha dot(alpha)) = c_2 chevron.l mu_i lambda_i chevron.r \[ tilde(lambda)_i tilde(mu)_i \] = 0 thin \,\ & epsilon.alt_i^(dot(alpha) alpha) (r_i)_(alpha dot(alpha)) = c_1 chevron.l lambda_i mu_i chevron.r \[ tilde(mu)_i tilde(lambda)_i \] = 0 thin \, $
  意味着 $c_1 = c_2 = 0$。类光条件
  $ epsilon.alt_i^(dot(alpha) alpha) (epsilon.alt_i)_(alpha dot(alpha)) = 2 c_3 c_4 chevron.l lambda_i mu_i chevron.r \[ tilde(lambda)_i tilde(mu)_i \] = 0 thin \, $
  有两个解：$c_3 = 0$ 和 $c_4 = 0$。我们将这两个解参数化为
  $ epsilon.alt_(A \, i)^(dot(alpha) alpha) = n_A tilde(lambda)_i^(dot(alpha)) mu_i^alpha thin \, #h(2em) quad epsilon.alt_(B \, i)^(dot(alpha) alpha) = n_B tilde(mu)_i^(dot(alpha)) lambda_i^alpha thin . $
  接下来，我们归一化这两个解，使得
  $epsilon.alt_(A \, i) dot.op epsilon.alt_(B \, i) = - 1$ 且
  $epsilon.alt_(A \, i)^(*) = epsilon.alt_(B \, i)$。这意味着
  $ n_A n_B = frac(- sqrt(2), chevron.l lambda_i mu_i chevron.r) frac(sqrt(2), \[ tilde(lambda)_i tilde(mu)_i \]) thin \, #h(2em) #h(2em) n_A^(*) = n_B thin . $
  现在在固定 $n_A$ 和 $n_B$
  时仍有一定的自由度，我们必须利用这一自由度来确保这两个解具有正确的螺旋度标度行为。我们可以参数化
  $n_A = n thin upright(e)^(upright(i) phi)$ 和
  $n_B = n thin upright(e)^(- upright(i) phi)$，其中 $n$ 和 $phi$
  为实数，并通过要求这两个解是螺旋度算符的本征矢量来固定相位
  $phi$。不过，采用一种启发式的方法更为简单。回想
  $chevron.l lambda_i mu_i chevron.r^(*) = - \[ tilde(lambda)_i tilde(mu)_i \]$，我们注意到约束~(5.54)
  的一个特别简单的解为
  $n_A = - sqrt(2) \/ chevron.l lambda_i mu_i chevron.r$ 和
  $n_B = sqrt(2) \/ \[ tilde(lambda)_i tilde(mu)_i \]$。按此猜测，我们得到了两个完全确定的矢量，它们满足极化矢量的所有约束：
  $ epsilon.alt_(A \, i)^(dot(alpha) alpha) = - sqrt(2) thin frac(tilde(lambda)_i^(dot(alpha)) mu_i^alpha, chevron.l lambda_i mu_i chevron.r) thin \, #h(2em) quad epsilon.alt_(B \, i)^(dot(alpha) alpha) = sqrt(2) thin frac(tilde(mu)_i^(dot(alpha)) lambda_i^alpha, \[ tilde(lambda)_i tilde(mu)_i \]) thin . $
  最后，我们需要检验 $epsilon.alt_(A \, i)^(dot(alpha) alpha)$ 和
  $epsilon.alt_(B \, i)^(dot(alpha) alpha)$ 确实是螺旋度生成元 $h$（见
  (1.122)）的本征矢量，在此情形下它取如下形式
  $ h = 1 / 2 [- lambda_i^alpha frac(partial, partial lambda_i^alpha) - mu_i^alpha frac(partial, partial mu_i^alpha) + tilde(lambda)_i^(dot(alpha)) frac(partial, partial tilde(lambda)_i^(dot(alpha))) + tilde(mu)_i^(dot(alpha)) frac(partial, partial tilde(mu)_i^(dot(alpha)))] thin . $
  显式计算给出
  $ h epsilon.alt_(A \, i)^(dot(alpha) alpha) = + epsilon.alt_(A \, i)^(dot(alpha) alpha) thin \, #h(2em) quad h epsilon.alt_(B \, i)^(dot(alpha) alpha) = - epsilon.alt_(B \, i)^(dot(alpha) alpha) thin . $
  因此我们可以认定
  $epsilon.alt_(A \, i)^(dot(alpha) alpha) = epsilon.alt_(+ \, i)^(dot(alpha) alpha)$
  和
  $epsilon.alt_(B \, i)^(dot(alpha) alpha) = epsilon.alt_(- \, i)^(dot(alpha) alpha)$，推导至此完成。

+ 我们利用习题~1.5中的恒等式，把极化矢量的旋量表达式改写为洛伦兹矢量，
  $ epsilon.alt_(+ \, i)^mu = - 1 / sqrt(2) frac(mu_i^alpha \( sigma^mu \)_(alpha dot(alpha)) tilde(lambda)_i^(dot(alpha)), chevron.l lambda_i mu_i chevron.r) thin \, #h(2em) quad epsilon.alt_(- \, i)^mu = 1 / sqrt(2) frac(lambda_i^alpha \( sigma^mu \)_(alpha dot(alpha)) tilde(mu)_i^(dot(alpha)), \[ tilde(lambda)_i tilde(mu)_i \]) thin . $
  把这些表达式代入极化求和，得到
  $ sum_(h = plus.minus) epsilon.alt_(h \, i)^mu epsilon.alt_(h \, i)^(* nu) = - 1 / 2 frac(\( sigma^mu \)_(alpha dot(alpha)) tilde(lambda)_i^(dot(alpha)) lambda_i^beta \( sigma^nu \)_(beta dot(beta)) tilde(mu)_i^(dot(beta)) mu_i^alpha + (mu arrow.l.r nu), chevron.l lambda_i mu chevron.r \[ tilde(lambda)_i tilde(mu)_i \]) thin . $
  接着，我们把分子改写为迹的形式
  $ sum_(h = plus.minus) epsilon.alt_(h \, i)^mu epsilon.alt_(h \, i)^(* nu) = - 1 / 2 frac(upright("Tr") [sigma^mu p_i sigma^nu r_i] + (mu arrow.l.r nu), chevron.l lambda_i mu chevron.r \[ tilde(lambda)_i tilde(mu)_i \]) thin . $
  然后利用恒等式~(1.29)，把泡利矩阵的迹用狄拉克矩阵表示。最后，利用
  $  & upright(T r) (gamma^mu gamma^nu gamma^rho gamma^tau) = 4 (eta^(mu nu) eta^(rho tau) - eta^(mu rho) eta^(nu tau) + eta^(mu tau) eta^(nu rho)) thin \,\ & upright(T r) (gamma^mu gamma^nu gamma^rho gamma^tau gamma_5) = - 4 thin upright(i) thin epsilon.alt^(mu nu rho tau) thin \, $
  我们得到
  $ sum_(h = plus.minus) epsilon.alt_(h \, i)^mu epsilon.alt_(h \, i)^(* nu) = - eta^(mu nu) + frac(p_i^mu r_i^nu + p_i^nu r_i^mu, p_i dot.op r_i) thin . $
]

#heading(level: 2, numbering: none)[习题 1.8：色序费曼规则]
我们从完整的费曼规则四点顶点~(1.66)出发，并将其与哑极化矢量
$epsilon.alt_i$ 缩并，

$ V_4 = - upright(i) g^2 thin f^(a b e) thin f^(c d e) thin [\( epsilon.alt_1 dot.op epsilon.alt_3 \) \( epsilon.alt_2 dot.op epsilon.alt_4 \) - \( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op epsilon.alt_4 \)] + upright("cyclic") thin \, $

然后利用
$f^(a b e) thin f^(c d e) = - upright(T r) \( \[ T^a \, T^b \] thin \[ T^c \, T^d \] \) \/ 2$，它由式~(1.48)和~(1.51)得到。注意其中
$U \( 1 \)$ 部分在这里相消了。
将迹中的对易子展开，并把具有相同色序的项归并在一起，得到

#equnnum[$ V_4 = frac(upright(i) g^2, 2) upright(T r) (T^a T^b T^c T^d) thin #scale(x: 120%, y: 120%)[\[] 2 \( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op epsilon.alt_4 \) - \( epsilon.alt_1 dot.op epsilon.alt_3 \) \( epsilon.alt_2 dot.op epsilon.alt_4 \) $]
$ #h(2em) - \( epsilon.alt_1 dot.op epsilon.alt_4 \) \( epsilon.alt_2 dot.op epsilon.alt_3 \) #scale(x: 120%, y: 120%)[\]] + upright("cyclic") thin \, $
这就是式~(附录 A)中所引用的结果。

#heading(level: 2, numbering: none)[习题 1.9：独立的胶子分振幅]
a) 考虑宇称和循环性，我们有如下独立的四胶子树级振幅：
#equnnum[$ A_4^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(+) \) thin \, #h(2em) A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(+) \, 4^(+) \) thin \, $]
#equnnum[$ A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin \, #h(2em) A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) thin . $]
最后两个通过 $U \( 1 \)$ 解耦定理相联系，即

$ A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) & = - A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 4^(+) \, 3^(-) \) - A_4^(upright("tree")) \( 1^(-) \, 4^(+) \, 2^(+) \, 3^(-) \)\ & = - A_4^(upright("tree")) \( 3^(-) \, 1^(-) \, 2^(+) \, 4^(+) \) - A_4^(upright("tree")) \( 3^(-) \, 1^(-) \, 4^(+) \, 2^(+) \) thin . $

因此只有三个振幅
$A_4^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(+) \)$、
$A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(+) \, 4^(+) \)$ 和
$A_4^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$
是独立的。事实上，这个列表中的前两个为零，所以在树级上只有一个独立的
四胶子振幅需要计算。

b) 转向五胶子情形，我们有四个 循环独立且宇称独立的振幅

#equnnum[$ A_5^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(+) \, 5^(+) \) thin \, #h(2em) A_5^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(+) \, 4^(+) \, 5^(+) \) thin \, $]
#equnnum[$ A_5^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) thin \, #h(2em) A_4^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(+) \) thin . $]

考察下面的 $U \( 1 \)$ 解耦关系，我们可以再次把
上表中最后一个振幅与第三个联系起来
$  & A_5^(upright("tree")) \( 2^(+) \, 3^(-) \, 4^(+) \, 5^(+) \, 1^(-) \) =\ & = - A_5^(upright("tree")) \( 3^(-) \, 2^(+) \, 4^(+) \, 5^(+) \, 1^(-) \) - A_5^(upright("tree")) \( 3^(-) \, 4^(+) \, 2^(+) \, 5^(-) \, 1^(-) \) - A_5^(upright("tree")) \( 3^(-) \, 4^(+) \, 5^(+) \, 2^(+) \, 1^(-) \)\ & = - A_5^(upright("tree")) \( 1^(-) \, 3^(-) \, 2^(+) \, 4^(+) \, 5^(+) \) - A_5^(upright("tree")) \( 1^(-) \, 3^(-) \, 4^(+) \, 2^(+) \, 5^(+) \) - A_5^(upright("tree")) \( 1^(-) \, 3^(-) \, 4^(+) \, 5^(+) \, 2^(+) \) thin . $

因此对五胶子情形同样只有三个独立振幅：
$A_5^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(+) \, 5^(+) \)$、
$A_5^(upright("tree")) \( 1^(-) \, 2^(+) \, 3^(+) \, 4^(+) \, 5^(+) \)$、$A_5^(upright("tree")) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)$。这个列表中的前两个为零，于是只剩下一个独立的、
非平凡的树级五胶子振幅，它属于 MHV 型。

#heading(level: 2, numbering: none)[习题
1.10：$overline(upright("MHV"))_3$ 振幅]
利用式~(附录 A) 中的三点顶点，我们得到

$ A_3^(upright("tree")) (1^(+) \, 2^(+) \, 3^(-)) = & frac(upright(i) g, sqrt(2)) #scale(x: 120%, y: 120%)[{] \( epsilon.alt_(+ \, 1) dot.op epsilon.alt_(+ \, 2) \) thin \( p_1 - p_2 \) dot.op epsilon.alt_(- \, 3)\ & + \( epsilon.alt_(+ \, 2) dot.op epsilon.alt_(- \, 3) \) thin \( p_2 - p_3 \) dot.op epsilon.alt_(+ \, 1) + \( epsilon.alt_(- \, 3) dot.op epsilon.alt_(+ \, 1) \) thin \( p_3 - p_1 \) dot.op epsilon.alt_(+ \, 2) #scale(x: 120%, y: 120%)[}] thin . $

为所有极化选取相同的参考动量
$r^(dot(alpha) alpha) = tilde(mu)^(dot(alpha)) mu^alpha$，我们有
$ epsilon.alt_(+ \, 1) dot.op epsilon.alt_(+ \, 2) = 0 thin \, quad epsilon.alt_(+ \, i) dot.op epsilon.alt_(- \, j) = - frac(chevron.l mu j chevron.r \[ mu i \], chevron.l i mu chevron.r \[ j mu \]) thin \, quad \( p_i - p_j \) dot.op epsilon.alt_(+ \, k) = sqrt(2) thin frac(\[ k i \] chevron.l mu i chevron.r, chevron.l k mu chevron.r) thin \, $
其中用到了 $p_i + p_j + p_k = 0$。

将这些代入 (5.67)，可得
$ A_3^(upright("tree")) (1^(+) \, 2^(+) \, 3^(-)) & = upright(i) g frac(chevron.l mu 3 chevron.r, \[ 3 mu \] chevron.l 1 mu chevron.r chevron.l 2 mu chevron.r) #scale(x: 180%, y: 180%)[\(] \[ 12 \] \[ mu 2 \] chevron.l 2 mu chevron.r - \[ 1 mu \] overbrace(chevron.l mu 3 chevron.r \[ 32 \], - chevron.l mu 1 chevron.r \[ 12 \]) #scale(x: 180%, y: 180%)[\)]\ & = upright(i) g frac(chevron.l mu 3 chevron.r \[ 12 \], \[ 3 mu \] chevron.l 1 mu chevron.r chevron.l 2 mu chevron.r) #scale(x: 180%, y: 180%)[\(] overbrace(\[ mu 2 \] chevron.l 2 mu chevron.r + chevron.l mu 1 chevron.r \[ 1 mu \], - \[ mu 3 \] chevron.l 3 mu chevron.r) #scale(x: 180%, y: 180%)[\)]\ & = - upright(i) g frac(chevron.l mu 3 chevron.r^2 \[ 12 \], chevron.l 1 mu chevron.r chevron.l 2 mu chevron.r) thin . $
由于左手旋量是共线的，我们可以设 $lambda_2 = a lambda_1$ 和
$lambda_3 = b lambda_1$。 动量守恒
$lambda_1 \( tilde(lambda)_1 + a tilde(lambda)_2 + b tilde(lambda)_3 \) = 0$
于是意味着 $a = \[ 31 \] \/ \[ 23 \]$ 和 $b = \[ 12 \] \/ \[ 23 \]$。
将这些代入式~(5.69)，最终得到
$ A_3^(upright("tree")) (1^(+) \, 2^(+) \, 3^(-)) = - upright(i) g frac(\[ 12 \]^3, \[ 23 \] \[ 31 \]) thin . $

#heading(level: 2, numbering: none)[练习 1.11：四点夸克--胶子散射]
对
$A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \)$
有两个色序图有贡献：
$ A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \) = zws_(upright(\( I \))) + zws_(upright(\( I I \))) thin . $
第一个图 (I) 正比于
$\[ 2 \| cancel(epsilon.alt)_(3 \, -) \( cancel(p)_1 + cancel(p)_2 \) cancel(epsilon.alt)_(4 \, +) \| 1 chevron.r thin \,$
当参考矢量取为 $mu_4 thin tilde(mu)_4 = p_1$ 时它变为零。这是因为
$ cancel(epsilon.alt)_(4 \, +) = - frac(sqrt(2), chevron.l 4 mu_4 chevron.r) #scale(x: 120%, y: 120%)[\(] \| 4 \] chevron.l mu_4 \| + \| mu_4 chevron.r \[ 4 \| #scale(x: 120%, y: 120%)[\)] quad arrow.r.double quad cancel(epsilon.alt)_(4 \, +) \| 1 chevron.r = - frac(sqrt(2), chevron.l 4 mu_4 chevron.r) \| 4 \] chevron.l mu_4 1 chevron.r =^(mu_4 = lambda_1) 0 thin . $

利用色序费曼规则计算第二个图 (II)，我们得到

$ upright("(II)") = frac(upright(i) g^2, 2 q^2) \[ 2 \| gamma_mu \| 1 chevron.r #scale(x: 180%, y: 180%)[\[] underbrace(\( epsilon.alt_(3 \, -) dot.op epsilon.alt_(4 \, +) \) thin p_34^mu, \( 1 \)) + underbrace(epsilon.alt_(4 \, +)^mu thin \( p_(4 q) dot.op epsilon.alt_(3 \, -) \), \( 2 \)) + underbrace(epsilon.alt_(3 \, -)^mu thin \( p_(q 3) dot.op epsilon.alt_(4 \, +) \), \( 3 \)) #scale(x: 180%, y: 180%)[\]] thin \, $

其中 $q = p_1 + p_2$，$p_(i j) = p_i - p_j$。 在我们所取的
$mu_4 thin tilde(mu)_4 = p_1$ 之下，项 $\( 2 \)$ 变为零，
$ \( 2 \) prop \[ 2 \| cancel(epsilon.alt)_(4 \, +) \| 1 chevron.r =^(mu_4 tilde(mu)_4 = p_1) 0 thin . $
对于项 $\( 3 \)$，我们注意到
$cancel(epsilon.alt)_(3 \, -) = sqrt(2) thin \( thin \| 3 chevron.r thin \[ mu_3 \| + \| mu_3 \] thin chevron.l 3 \| thin \) \/ \[ 3 mu_3 \]$，从而得到
$ \( 3 \) prop \[ 2 \| cancel(epsilon.alt)_3^(-) thin \| 1 chevron.r = frac(sqrt(2), \[ 3 mu_3 \]) thin \[ 2 mu_3 \] thin chevron.l 31 chevron.r thin \, $
而它被 $mu_3 tilde(mu)_3 = p_2$ 这一选择消去。
因此，在这种参考矢量的取法下，(5.73) 中只有项 $\( 1 \)$ 有贡献。 我们有
$ epsilon.alt_(3 \, -) dot.op epsilon.alt_(+ \, 4) = - frac(chevron.l mu_4 3 chevron.r thin \[ mu_3 thin 4 \], chevron.l 4 mu_4 chevron.r thin \[ 3 mu_3 \]) =^(mu_3 = lambda_2 \, mu_4 = lambda_1) - frac(chevron.l 13 chevron.r thin \[ 24 \], chevron.l 41 chevron.r thin \[ 32 \]) thin \, $
并利用动量守恒，
$ \[ 2 \| \( cancel(p)_3 thin - cancel(p)_4 \) \| 1 chevron.r = 2 thin \[ 2 3 \] chevron.l 3 1 chevron.r thin . $
把这些结果代入 (5.73) 的项 $\( 1 \)$ 并利用
$q^2 = chevron.l 12 chevron.r \[ 21 \]$，得到
$ A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \) = - upright(i) g^2 frac(chevron.l 13 chevron.r^2, chevron.l 12 chevron.r chevron.l 41 chevron.r) thin overbrace(frac(\[ 24 \] chevron.l 43 chevron.r, \[ 21 \] chevron.l 43 chevron.r), - \[ 21 \] chevron.l 13 chevron.r) = - upright(i) g^2 frac(chevron.l 13 chevron.r^3 chevron.l 23 chevron.r, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 41 chevron.r) thin \, $
这正是所要证明的。 我们结果的螺旋度计数简单直接且正确：
#equnnum[$ h_1 \[ A_(macron(q) q g g)^(upright("tree")) \] = - 1 / 2 \( 3 - 1 - 1 \) = - 1 / 2 thin \, #h(2em) h_2 \[ A_(macron(q) q g g)^(upright("tree")) \] = - 1 / 2 \( 1 - 1 - 1 \) = + 1 / 2 thin \, $]
#equnnum[$ h_3 \[ A_(macron(q) q g g)^(upright("tree")) \] = - 1 / 2 \( 4 - 1 - 1 \) = - 1 thin \, #h(2em) h_4 \[ A_(macron(q) q g g)^(upright("tree")) \] = - 1 / 2 \( 0 - 1 - 1 \) = + 1 thin . $]

#heading(level: 2, numbering: none)[习题 2.1：为零的劈裂函数
$upright(S p l i t)_(+)^(upright(t r e e)) \( x \, a^(+) \, b^(+) \)$]
我们将共线极限 $5^(+) parallel 6^(+)$ 参数化为
$ lambda_5 = sqrt(x) thin lambda_P thin \, #h(2em) tilde(lambda)_5 = sqrt(x) thin tilde(lambda)_P thin \, #h(2em) lambda_6 = sqrt(1 - x) thin lambda_P thin \, #h(2em) tilde(lambda)_5 = sqrt(1 - x) thin tilde(lambda)_P thin \, $
其中 $P = lambda_P tilde(lambda)_P = p_5 + p_6$。将其代入
$A_6^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \, 6^(+) \)$
的 Parke--Taylor 公式~(1.191)，得到
$ A_6^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \, 6^(+) \) arrow.r^(5 parallel 6) frac(g, sqrt(x \( 1 - x \)) thin chevron.l 56 chevron.r) thin frac(upright(i) g^3 chevron.l 12 chevron.r^4, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 4 P chevron.r chevron.l P 1 chevron.r) thin . $
将其与由 (2.5) 给出的预期共线行为
$ A_6^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \, 6^(+) \) arrow.r^(5 parallel 6) thin & upright(S p l i t)_(-)^(upright(t r e e)) \( x \, 5^(+) \, 6^(+) \) thin A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, P^(+) \)\ & + upright(S p l i t)_(+)^(upright(t r e e)) \( x \, 5^(+) \, 6^(+) \) thin A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, P^(-) \) thin \, $
相比较，并将 (1.191) 用于 $5$ 胶子振幅，我们看到含
$upright(S p l i t)_(+)^(upright(t r e e)) \( x \, 5^(+) \, 6^(+) \)$
的项不存在。由于
$A_5^(upright(t r e e)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, P^(-) \) eq.not 0$，我们推得
$ upright(S p l i t)_(+)^(upright(t r e e)) \( x \, 5^(+) \, 6^(+) \) = 0 thin \, $
正如所断言的那样。

#heading(level: 2, numbering: none)[习题
2.2：旋量--螺旋度形式中的软函数]
具有色序相邻粒子 $a$ 和 $b$ 的正螺旋度胶子的领头阶软函数由式~(2.17)
给出，取 $n = a$ 和 $1 = b$，
$ cal(S)_(upright("YM"))^(\[ 0 \]) (a \, q^(+) \, b) = g / sqrt(2) (frac(epsilon.alt_(+) dot.op p_b, p_b dot.op q) - frac(epsilon.alt_(+) dot.op p_a, p_a dot.op q)) thin . $
对极化矢量使用 (1.124)，并取 $mu$ 作为参考旋量，我们有
$ frac(epsilon.alt_(+) dot.op p_i, p_i dot.op q) = sqrt(2) frac(chevron.l mu i chevron.r, chevron.l q i chevron.r chevron.l mu q chevron.r) thin . $
将上式取 $i = a \, b$ 代入式~(5.83)，并利用 Schouten 恒等式，便得到
$ cal(S)_(upright("YM"))^(\[ 0 \]) (a \, q^(+) \, b) = g thin frac(chevron.l a b chevron.r, chevron.l a q chevron.r chevron.l q b chevron.r) thin \, $
与所断言的一致。负螺旋度软函数可以通过对正螺旋度软函数作用时空宇称得到。宇称交换
$lambda^alpha$ 与 $tilde(lambda)^(dot(alpha))$，这相当于将
$chevron.l i j chevron.r$ 与 $\[ j i \]$ 互换。

现在我们转向正螺旋度引力子。出发点仍是式~(2.17)，
$ cal(S)_(upright("GR"))^(\[ 0 \]) (q^(+ +) \, 1 \, dots.h \, n) = kappa sum_(a = 1)^n frac(epsilon.alt_(mu nu)^(+ +) thin p_a^mu p_a^nu, p_a dot.op q) thin . $
我们将引力子的极化矢量参数化为规范场极化矢量的两份拷贝，
$ epsilon.alt_(+ +)^(mu nu) \( q \) = epsilon.alt_(+)^mu \( q \, x \) thin epsilon.alt_(+)^nu \( q \, y \) thin \, $
其中我们显式写出了任意参考矢量 $x$ 和 $y$。将其代入
(5.86)，并对极化矢量使用 (1.124)，便得到所求结果：
$ cal(S)_(upright("GR"))^(\[ 0 \]) (q^(+ +) \, 1 \, dots.h \, n) = kappa sum_(a = 1)^n frac(chevron.l x a chevron.r chevron.l y a chevron.r \[ a q \], chevron.l x q chevron.r chevron.l y q chevron.r chevron.l a q chevron.r) thin . $
如上所述，负螺旋度的结果可以通过宇称共轭得到。

#heading(level: 2, numbering: none)[习题 2.3：由共线极限和软极限得到的
$macron(q) q g g g$ 振幅]
我们考虑夸克--胶子振幅的共线极限 $3^(-) parallel 4^(+)$
$A_(macron(q) q g g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, 5^(+) \)$。我们用以下方式参数化该极限：
#equnnum[$ lambda_3 arrow.r sqrt(x) thin lambda_P thin \, quad lambda_4 arrow.r sqrt(1 - x) thin lambda_P thin \, $]
其中 $P = p_3 + p_4$。共线因子化定理给出
$ A_(macron(q) q g g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, 5^(+) \) arrow.r^(3 parallel 4) thin & upright("Split")_(+)^(upright("tree")) \( x \, 3^(-) \, 4^(+) \) thin A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, P^(-) \, 5^(+) \)\ & + upright("Split")_(-)^(upright("tree")) \( x \, 3^(-) \, 4^(+) \) thin A_(macron(q) q g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, P^(+) \, 5^(+) \)\ = thin & frac(g thin x^2, sqrt(x \( 1 - x \)) thin chevron.l 34 chevron.r) thin frac(- upright(i) g^2 chevron.l 1 P chevron.r^3 chevron.l 2 P chevron.r, chevron.l 12 chevron.r chevron.l 2 P chevron.r chevron.l P 5 chevron.r chevron.l 51 chevron.r) thin \, $
其中，我们对劈裂函数代入了 (2.7)，对振幅代入了式~(2.32) 和~(2.33)。
(5.89) 的极限形式表明，取极限前的振幅具有如下形式
$ A_(macron(q) q g g g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, 5^(+) \) = - upright(i) g^3 frac(chevron.l 13 chevron.r^3 chevron.l 23 chevron.r, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 45 chevron.r chevron.l 51 chevron.r) thin . $
上述形式促使我们推测以下的 $n$ 粒子推广：
$ A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, dots.h \, n^(+) \) = - upright(i) g^(n - 2) frac(chevron.l 13 chevron.r^3 chevron.l 23 chevron.r, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r dots.h chevron.l n 1 chevron.r) thin . $
与式~(5.89) 类比，我们可以看到，所推测的 $n$ 粒子振幅~(5.91)
的形式与共线极限 $3^(-) parallel 4^(+)$ 和
$i^(+) parallel \( i + 1 \)^(+)$ 相符，其中 $i = 4 \, dots.h \, n - 1$。
我们也研究两个软极限。 首先取 $lambda_3 arrow.r 0$。随后我们立即看到
$ A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, dots.h \, n^(+) \) arrow.r^(3^(-) arrow.r 0) 0 thin . $
由于该极限下的预期行为是
$ A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, dots.h \, n^(+) \) arrow.r^(3^(-) arrow.r 0) cal(S)^(\[ 0 \]) \( 2 \, 3^(-) \, 4 \) thin A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 4^(+) \, dots.h \, n^(+) \) thin \, $
并且相关软函数不为零，这意味着
$ A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(+) \, dots.h \, n^(+) \) = 0 thin \, $
因此，上式即为我们所推测的 (2.32) 的 $n$ 粒子推广。 另一方面，取软极限
$4^(+) arrow.r 0$（或任意其他正螺旋度胶子腿）再次使我们能够检验 (5.91)
的自洽性，
$ A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 4^(+) \, dots.h \, n^(+) \) arrow.r^(4^(+) arrow.r 0) underbrace(g frac(chevron.l 35 chevron.r, chevron.l 34 chevron.r chevron.l 45 chevron.r), cal(S)^(\[ 0 \]) \( 3 \, 4^(+) \, 5 \)) thin A_(macron(q) q g dots.h g)^(upright("tree")) \( 1_(macron(q))^(-) \, 2_q^(+) \, 3^(-) \, 5^(+) \, dots.h \, n^(+) \) thin . $

#heading(level: 2, numbering: none)[习题 2.4：六胶子分裂螺旋度 NMHV
振幅]
我们希望确定六胶子的 NMHV 散射振幅
$A_6^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \)$。$\[ 6^(-) 1^(+) chevron.r$
移位给出 BCFW 递推关系

$  & A_6^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) =\ & quad sum_(i = 3)^5 sum_(h = plus.minus) A_i^(upright("tree")) (hat(1)^(+) \, 2^(+) \, dots.h \, i - 1 \, - hat(P)_i^(- h) \( z_(P_i) \)) thin upright(i) / P_i^2 thin A_(8 - i)^(upright("tree")) (hat(P)_i^h \( z_(P_i) \) \, i \, dots.h \, 5^(-) \, hat(6)^(-)) thin . $
由于全正/全负以及单正/单负的树级振幅均为零，只有两项贡献非零。从图上看，它们分别由下图给出
#equnnum[$ zws_(upright(\( I \))) quad zws_(upright(\( I I \))) $]
这里我们使用了简写记号 $P_(i j) = p_i + p_j$。第一个图由下式给出
$ upright("(I)") = frac(- upright(i) g thin \[ hat(1) 2 \]^3, \[ 2 \( - hat(P)_12 \) \] thin \[ \( - hat(P)_12 \) hat(1) \]) times frac(upright(i), chevron.l 12 chevron.r \[ 21 \]) times frac(- upright(i) g^3 \[ hat(P)_12 3 \]^3, \[ 3 4 \] thin \[ 4 5 \] thin \[ 5 hat(6) \] thin \[ hat(6) hat(P)_12 \]) thin . $
相应的 $z$ 极点位于
$z_(upright("I")) = P_12^2 \/ chevron.l 6 \| P_12 \| 1 \] = chevron.l 1 2 chevron.r \/ chevron.l 6 2 chevron.r$。因此有
$ \| hat(1) chevron.r = frac(chevron.l 1 6 chevron.r, chevron.l 6 2 chevron.r) \| 2 chevron.r thin \, quad \| hat(1) \] = \| 1 \] thin \, quad \| hat(6) chevron.r = \| 6 chevron.r thin \, quad \| hat(6) \] = \| 6 \] + frac(chevron.l 1 2 chevron.r, chevron.l 6 2 chevron.r) \| 1 \] thin \, $
其中，我们利用 Schouten 恒等式简化了 $\| hat(1) chevron.r$；对于
$hat(P)_12 = hat(p)_1 + p_2$，有
$ \| hat(P)_12 chevron.r = \| 2 chevron.r thin \, #h(2em) \| hat(P)_12 \] = \| 2 \] + frac(chevron.l 6 1 chevron.r, chevron.l 6 2 chevron.r) \| 1 \] thin . $
合并上述结果可得
$ \[ 2 hat(P)_12 \] & = frac(chevron.l 61 chevron.r, chevron.l 62 chevron.r) thin \[ 21 \] thin \, quad \[ hat(P)_12 hat(1) \] = \[ 21 \] thin \, quad \[ 5 hat(6) \] = frac(\[ 5 \| P_16 \| 2 chevron.r, chevron.l 6 2 chevron.r) thin \,\ & = frac(chevron.l 6 \| P_12 \| 3 \], chevron.l 62 chevron.r) thin \, quad \[ hat(6) hat(P)_12 \] = - frac(P_26^2 + P_12^2 + P_16^2, chevron.l 62 chevron.r) thin . $
通过注意到 $P_26^2 + P_12^2 + P_16^2 = \( p_6 + p_1 + p_2 \)^2$，可以将
$\[ hat(6) thin hat(P)_12 \]$
的表达式进一步简化。将这些结果全部代入~(5.97)，并按照~(1.113)
的符号约定，得到图 (I) 的最终表达式：
$ upright("(I)") = upright(i) g^4 frac(chevron.l 6 \| P_12 \| 3 \]^3, chevron.l 6 1 chevron.r chevron.l 1 2 chevron.r \[ 3 4 \] \[ 4 5 \] \[ 5 \| P_16 \| 2 chevron.r) frac(1, \( p_6 + p_1 + p_2 \)^2) thin . $
对于第二个图，我们从下式开始：
$ upright("(II)") = frac(upright(i) g^3 thin chevron.l 4 hat(P)_56 chevron.r^3, chevron.l hat(P)_56 hat(1) chevron.r chevron.l hat(1) 2 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r) times frac(upright(i), chevron.l 56 chevron.r \[ 65 \]) times frac(upright(i) g thin chevron.l 5 hat(6) chevron.r^3, chevron.l 6 \( - hat(P)_56 \) chevron.r chevron.l \( - hat(P)_56 \) 5 chevron.r) thin . $
此时移位参数取值为
$z_(upright("II")) = \[ 6 5 \] \/ \[ 5 1 \]$，由此得到
$ \| hat(1) chevron.r = \| 1 chevron.r + frac(\[ 5 6 \], \[ 5 1 \]) \| 6 chevron.r thin \, quad \| hat(6) chevron.r = \| 6 chevron.r thin \, quad \| hat(P)_56 chevron.r = \| 5 chevron.r + frac(\[ 1 6 \], \[ 1 5 \]) \| 6 chevron.r thin \, $
因此有
$ chevron.l 4 hat(P)_56 chevron.r &= frac(chevron.l 4 | P_56 | 1 \], \[51\]) thin , quad chevron.l hat(P)_56 hat(1) chevron.r = frac((p_1 + p_5 + p_6)^2, \[15\]) thin , quad \
  chevron.l 5 hat(6) chevron.r &= chevron.l 56 chevron.r thin , \
  chevron.l 6 hat(P)_56 chevron.r &= chevron.l 65 chevron.r thin , quad chevron.l hat(P)_56 5 chevron.r = frac(\[16\], \[15\]) chevron.l 65 chevron.r thin , quad chevron.l hat(1) 2 chevron.r = frac(\[5 | P_16 | 2 chevron.r\], \[51\]) thin . $
将这些代入 (5.102) 得到
$ upright("(II)") = upright(i) g^4 frac(chevron.l 4 | P_56 | 1 \]^3, chevron.l 23 chevron.r chevron.l 34 chevron.r \[16\] \[65\] \[ 5 | P_16 | 2 chevron.r) frac(1, (p_1 + p_5 + p_6)^2) thin . $
最后，合并两个图可得
$ A_6^(upright("tree")) \( 1^(+) \, 2^(+) \, 3^(+) \,  & 4^(-) \, 5^(-) \, 6^(-) \) = upright(i) g^4 #scale(x: 240%, y: 240%)[\(] frac(chevron.l 6 \| P_12 \| 3 \]^3, chevron.l 6 1 chevron.r chevron.l 1 2 chevron.r \[ 3 4 \] \[ 4 5 \] \[ 5 \| P_16 \| 2 chevron.r) frac(1, \( p_6 + p_1 + p_2 \)^2)\ & + frac(chevron.l 4 \| P_56 \| 1 \]^3, chevron.l 23 chevron.r chevron.l 34 chevron.r \[ 16 \] \[ 65 \] \[ 5 \| P_16 \| 2 chevron.r) frac(1, \( p_1 + p_5 + p_6 \)^2) #scale(x: 240%, y: 240%)[\)] thin . $

#heading(level: 2, numbering: none)[习题
2.5：六胶子分螺旋度振幅的软极限]
在软极限 $p_5 arrow.r 0$ 下，我们有约化的动量守恒条件
$p_1 + p_2 + p_3 + p_4 + p_6 = 0$，它蕴含
$\( p_6 + p_1 + p_2 \)^2 = chevron.l 3 4 chevron.r \[ 4 3 \]$ 和
$\( p_1 + p_5 + p_6 \)^2 = chevron.l 1 6 chevron.r \[ 6 1 \]$。将这些代入
(2.61) 并提出极点项 $\( \[ 45 \] \[ 56 \] \)^(- 1)$ 得到

$ A_6^(upright("tree")) & \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) arrow.r^(5^(-) arrow.r 0)\ & quad frac(upright(i) g^4, \[ 5 \| P_16 \| 2 chevron.r thin \[ 45 \] \[ 56 \]) #scale(x: 240%, y: 240%)[\(] frac(chevron.l 6 \| P_12 \| 3 \]^3 \[ 56 \], chevron.l 61 chevron.r chevron.l 12 chevron.r \[ 34 \]^2 chevron.l 43 chevron.r) + frac(chevron.l 4 \| P_56 \| 1 \]^3 \[ 54 \], chevron.l 23 chevron.r chevron.l 34 chevron.r \[ 16 \]^2 chevron.l 61 chevron.r) thin #scale(x: 240%, y: 240%)[\)] thin . $

我们利用约化的动量守恒和狄拉克方程来化简
#equnnum[$ chevron.l 6 \| P_12 \| 3 \] = - chevron.l 6 \| \( p_3 + p_4 + p_6 \) \| 3 \] $]
$ = - chevron.l 6 4 chevron.r \[ 4 3 \] thin \, $ 以及软极限
$chevron.l 4 \| P_56 \| 1 \] = chevron.l 4 6 chevron.r \[ 6 1 \]$，得到

$ A_6^(upright("tree")) & \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) arrow.r^(5^(-) arrow.r 0)\ & quad frac(upright(i) g^4, \[ 5 \| P_16 \| 2 chevron.r thin \[ 45 \] \[ 56 \]) thin frac(chevron.l 46 chevron.r^3, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 61 chevron.r) #scale(x: 120%, y: 120%)[\(] \[ 34 \] \[ 56 \] chevron.l 23 chevron.r + \[ 16 \] \[ 45 \] chevron.l 12 chevron.r #scale(x: 120%, y: 120%)[\)] thin . $

括号中的两项可用 Schouten 恒等式化简为
#equnnum[$ overbrace(\[ 34 \] \[ 56 \], - \[ 45 \] \[ 36 \] - \[ 53 \] \[ 46 \]) #h(-2em) chevron.l 23 chevron.r + \[ 16 \] \[ 45 \] chevron.l 12 chevron.r = \[ 54 \] \[ 6 \| overbrace(P_13, - p_4) \| 2 chevron.r + \[ 35 \] \[ 46 \] chevron.l 23 chevron.r $]
#equnnum[$ = \[ 46 \] \[ 5 \| P_34 \| 2 chevron.r $]
$ = - \[ 46 \] \[ 5 \| P_16 \| 2 chevron.r thin . $

将其代入上式，我们得到

$ A_6^(upright("树级")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) arrow.r^(5^(-) arrow.r 0) - g frac(\[ 46 \], \[ 45 \] \[ 56 \]) times frac(upright(i) g^3 thin chevron.l 46 chevron.r^3, chevron.l 12 chevron.r chevron.l 23 chevron.r chevron.l 34 chevron.r chevron.l 61 chevron.r) thin \, $

这确实与预期的因子化一致，
$ A_6^(upright("树级")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 5^(-) \, 6^(-) \) arrow.r^(5^(-) arrow.r 0) cal(S)_(upright("YM"))^(\[ 0 \]) \( 4 \, 5^(-) \, 6 \) times A_5^(upright("树级")) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(-) \, 6^(-) \) thin \, $
其中软函数由 (2.23) 给出。

#heading(level: 2, numbering: none)[习题
2.6：混合螺旋度四点标量--胶子振幅]
该 $\[ 4^(-) 1^(+) chevron.r$ 位移导致 BCFW 递推
$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(-) \) & = \ & = A_3 (\( - hat(P) \)_(macron(phi.alt)) \, hat(1)^(+) \, 2_phi.alt) thin frac(upright(i), P^2 - m^2) thin A_3 (3_(macron(phi.alt)) \, hat(4)^(-) \, hat(P)_phi.alt)\ & = (- upright(i) thin frac(chevron.l r_1 \| \( - hat(P) \) \| hat(1) \], chevron.l r_1 hat(1) chevron.r)) frac(upright(i), P^2 - m^2) (- upright(i) thin frac(chevron.l hat(4) \| p_3 \| r_4 \], \[ hat(4) r_4 \])) thin \, $
其中我们用了 (2.72) 和 (2.73) 给出的三点标量--胶子振幅（取
$g = 1$），$P = p_1 + p_2$，且 $r_1$（$r_4$）表示胶子腿
$1$（$4$）的参考动量。 取规范选择 $r_1 = hat(p)_4$ 和
$r_4 = hat(p)_1$，并利用对于 $\[ 4^(-) 1^(+) chevron.r$ 移位成立的恒等式
$\| hat(4) chevron.r = \| 4 chevron.r$ 和 $\| hat(1) \] = \| 1 \]$，可得

$ chevron.l r_1 hat(1) chevron.r = chevron.l 41 chevron.r thin \, quad \[ hat(4) thin r_4 \] = \[ 4 1 \] thin \, quad chevron.l r_1 \| hat(P) \| hat(1) \] = - chevron.l 4 \| p_3 \| 1 \] thin \, quad chevron.l hat(4) \| p_3 \| r_4 \] = chevron.l 4 \| p_3 \| 1 \] thin . $

将这些代入上式，得到最终的紧凑结果
$ A_4 \( 1^(+) \, 2_phi.alt \, 3_(macron(phi.alt)) \, 4^(-) \) = upright(i) thin frac(chevron.l 4 \| p_3 \| 1 \]^2, \( p_1 + p_4 \)^2 thin \[ \( p_1 + p_2 \)^2 - m^2 \]) thin . $

#heading(level: 2, numbering: none)[习题 2.7：共形代数]
与伸缩算符 $d$ 的对易关系
$ [d \, p^(alpha dot(alpha))] = p^(alpha dot(alpha)) thin \, quad [d \, k_(alpha dot(alpha))] = - k_(alpha dot(alpha)) thin \, quad [d \, m_(alpha beta)] = 0 = [d \, overline(m)_(dot(alpha) dot(beta))] thin \, $
由量纲分析即可直接看出。事实上，我们记得 $d$ 度量质量量纲，即
$\[ d \, f \] = \[ f \] f$，其中 $\[ f \]$ 表示 $f$
在以质量为单位下的量纲；并且螺旋度旋量 $lambda_i$ 和 $tilde(lambda)_i$
的质量量纲为 $1 \/ 2$。

我们还需计算对易子
$\[ k_(alpha dot(alpha)) \, p^(beta dot(beta)) \]$，其表达式为

$ [k_(alpha dot(alpha)) \, p^(beta dot(beta))] = [partial_alpha \, lambda^beta tilde(lambda)^(dot(beta))] thin partial_(dot(alpha)) + med partial_alpha [partial_(dot(alpha)) \, lambda^beta tilde(lambda)^(dot(beta))] = delta_(med alpha)^beta thin tilde(lambda)^(dot(beta)) thin partial_(dot(alpha)) + delta_(med dot(alpha))^(dot(beta)) thin lambda^beta partial_alpha + delta_(med alpha)^beta thin delta_(dot(alpha))^(dot(beta)) thin . $
利用 (2.96) 处理具有上升指标的单个粒子时，
$ lambda^beta thin partial_alpha = epsilon.alt^(beta rho) thin lambda_(\( rho) partial_(alpha \)) + 1 / 2 underbrace(epsilon.alt^(beta rho) thin epsilon.alt_(rho alpha), = thin delta_(med alpha)^beta) thin lambda^gamma partial_gamma thin \, $

以及带点指标的类似方程，我们得到

$ [k_(alpha dot(alpha)) \, p^(beta dot(beta))] = delta_(med alpha)^beta thin epsilon.alt^(dot(beta) dot(rho)) underbrace(tilde(lambda)_(\( dot(rho)) partial_(dot(alpha) \)), = thin overline(m)_(dot(rho) dot(alpha))) + thin delta_(med dot(alpha))^(dot(beta)) thin epsilon.alt^(beta rho) underbrace(lambda_(\( rho) partial_(alpha \)), = thin m_(rho alpha)) + thin delta_(med alpha)^beta delta_(med dot(alpha))^(dot(beta)) #scale(x: 180%, y: 180%)[\(] underbrace(1 / 2 lambda^gamma partial_gamma + 1 / 2 tilde(lambda)^(dot(gamma)) partial_(dot(gamma)) + 1, = thin d) #scale(x: 180%, y: 180%)[\)] thin \, $

这就完成了 (2.101) 的证明。

#heading(level: 2, numbering: none)[习题 2.8：反演与特殊共形变换]
a) 利用反演变换 $I thin x^mu = x^mu \/ x^2$ 和平移变换
$P^mu thin x = x^mu - a^mu$，我们有

$ I thin P^mu thin I thin x^mu = I thin P^mu thin x^mu / x^2 = I thin frac(x^mu - a^mu, \( x - a \)^2) = frac(x^mu / x^2 - a^mu, (x / x^2 - a)^2) = frac(x^mu - a^mu x^2, 1 - 2 thin a dot.op x + a^2 thin x^2) thin \, $
这等于 (2.105) 中的有限特殊共形变换。

b) 我们首先计算雅可比因子 $\| partial x' \/ partial x \|$，即矩阵
$partial x' ""^mu \/ partial x^nu$（$mu \, nu = 0 \, 1 \, 2 \, 3$）的行列式的绝对值。方便的做法是将特殊共形变换
$x arrow.r x'$ 按第 a) 点中的方式分解为：
$ x^mu quad arrow.r^I quad y^mu := x^mu / x^2 quad arrow.r^(P^mu) quad z^mu := y^mu - a^mu quad arrow.r^I quad x' ""^mu := z^mu / z^2 thin . $
于是，$x arrow.r x'$ 的雅可比因子分解为三个独立变换的雅可比因子之积：
$ lr(|frac(partial x', partial x)|) = lr(|frac(partial x', partial z)|) thin lr(|frac(partial z, partial y)|) thin lr(|frac(partial y, partial x)|) thin . $
对于第一次反演 $x^mu arrow.r y^mu$，我们有
$ frac(partial y^mu, partial x^nu) = 1 / x^2 (eta^mu zws_nu - 2 thin frac(x^mu x_nu, x^2)) thin \, $
因此雅可比因子具有如下形式：
$ lr(|frac(partial y, partial x)|) = #scale(x: 120%, y: 120%)[\(] x^2 #scale(x: 120%, y: 120%)[\)]^(- 4) lr(|upright(d e t) (eta^mu zws_nu - 2 thin frac(x^mu x_nu, x^2))|) thin . $
我们使用以列维--奇维塔符号表示的行列式表达式：
$ lr(|frac(partial y, partial x)|) = frac(#scale(x: 120%, y: 120%)[\(] x^2 #scale(x: 120%, y: 120%)[\)]^(- 4), 4 !) lr(|epsilon.alt_(mu_1 mu_2 mu_3 mu_4) epsilon.alt^(nu_1 nu_2 nu_3 nu_4) (eta^(mu_1) zws_(nu_1) - 2 thin frac(x^(mu_1) x_(nu_1), x^2)) dots.h (eta^(mu_4) zws_(nu_4) - 2 thin frac(x^(mu_4) x_(nu_4), x^2))|) thin . $
涉及两个、一个或零个 $eta^(mu_i) zws_(nu_i)$
因子的收缩，由于列维--奇维塔符号的反对称性而为零。 含有三个
$eta^(mu_i) zws_(nu_i)$ 因子的收缩彼此相等。由此得到
$ lr(|frac(partial y, partial x)|) = frac(#scale(x: 120%, y: 120%)[\(] x^2 #scale(x: 120%, y: 120%)[\)]^(- 4), 4 !) lr(|epsilon.alt_(mu nu rho sigma) epsilon.alt^(mu nu rho sigma) + 4 thin epsilon.alt_(mu nu rho sigma_1) epsilon.alt^(mu nu rho sigma_2) (- 2 thin frac(x^(sigma_1) x_(sigma_2), x^2))|) thin . $
利用恒等式
$epsilon.alt_(mu nu rho sigma) epsilon.alt^(mu nu rho sigma) = - 4 !$ 和
$epsilon.alt_(mu nu rho sigma_1) epsilon.alt^(mu nu rho sigma_2) = - 3 ! thin eta^(sigma_2) zws_(sigma_1)$#footnote[我们可以通过张量分解导出这一恒等式（见第~3.4.1
节）。我们写出
$epsilon.alt_(mu nu rho sigma_1) epsilon.alt^(mu nu rho sigma_2) = c thin eta^(sigma_2) zws_(sigma_1)$，并通过将两边用
$eta^(sigma_1) zws_(sigma_2)$ 收缩并求解 $c$，确定 $c = - 3 !$。]，可得
$ lr(|frac(partial y, partial x)|) = #scale(x: 120%, y: 120%)[\(] x^2 #scale(x: 120%, y: 120%)[\)]^(- 4) thin . $
类似地，对于第二次反演 $z arrow.r x'$，我们有
$ lr(|frac(partial x', partial z)|) & = #scale(x: 120%, y: 120%)[\(] z^2 #scale(x: 120%, y: 120%)[\)]^(- 4)\ & = (frac(1 - 2 thin a dot.op x + a^2 x^2, x^2))^(- 4) thin . $ 平移
$y^mu arrow.r z^mu = y^mu - a^mu$ 的雅可比因子就是 $1$，因为平移参数
$a^mu$ 不依赖于 $y^mu$。综合以上结果，得到
$ lr(|frac(partial x', partial x)|) = (1 - 2 thin a dot.op x + a^2 x^2)^(- 4) thin . $
我们现在考虑 (2.106) 中标量场 $Phi$ 的变换规律，
$ Phi' \( x' \) = (1 - 2 thin a dot.op x + a^2 x^2)^Delta Phi \( x \) thin \, $
并在 $a^mu = 0$ 附近将两端展开为泰勒级数。对于左端，我们得到
$ Phi' (x') & = Phi' \( x \) + a^mu (frac(partial x^(' thin nu), partial a^mu)) #scale(x: 240%, y: 240%)[\|]_(a = 0) partial_nu Phi' \( x \) + cal(O) #scale(x: 120%, y: 120%)[\(] a^2 #scale(x: 120%, y: 120%)[\)]\ & = Phi' \( x \) + a^mu (- eta_mu zws^nu x^2 + 2 thin x_mu thin x^nu) partial_nu Phi' \( x \) + cal(O) #scale(x: 120%, y: 120%)[\(] a^2 #scale(x: 120%, y: 120%)[\)] thin . $
由于 $Phi' \( x \) - Phi \( x \) = cal(O) \( a \)$，我们可以在上式中用
$partial_nu Phi \( x \)$ 替代 $partial_nu Phi' \( x \)$。将其代入
(5.131)，并同时展开右端，得到
$ Phi' \( x \) + a^mu (- eta_mu zws^nu x^2 + 2 thin x_mu thin x^nu) partial_nu Phi' \( x \) = Phi \( x \) - 2 thin Delta thin \( a dot.op x \) thin Phi \( x \) + cal(O) #scale(x: 120%, y: 120%)[\(] a^2 #scale(x: 120%, y: 120%)[\)] thin . $
将此式与生成子的定义方程~(2.107) 比较，
$ Phi' (x) = [1 - upright(i) thin a^mu thin K_mu + cal(O) #scale(x: 120%, y: 120%)[\(] a^2 #scale(x: 120%, y: 120%)[\)]] thin Phi \( x \) thin \, $
我们便可读出生成子的显式形式，
$ K_mu = upright(i) [x^2 thin partial_mu - 2 thin x_mu (x^nu partial_nu + Delta)] thin \, $
与前述结论一致。

#heading(level: 2, numbering: none)[习题 2.9：运动学雅可比恒等式]
我们从式~(2.112) 给出的 $n_s$ 表达式出发。 我们为极化矢量
$epsilon.alt_i$ 选择参考动量 $r_i$，以消去尽可能多的项。我们回顾
$epsilon.alt_i dot.op r_i = 0$。取
$r_1 = p_2$，$r_2 = p_1$，$r_3 = p_4$，以及 $r_4 = p_3$，得到
$ n_s = #hide[] & \( p_1 dot.op p_2 \) [\( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op epsilon.alt_4 \) - \( epsilon.alt_1 dot.op epsilon.alt_3 \) \( epsilon.alt_2 dot.op epsilon.alt_4 \) + \( epsilon.alt_2 dot.op epsilon.alt_3 \) \( epsilon.alt_1 dot.op epsilon.alt_4 \)]\ & + 2 thin \( p_2 dot.op p_3 \) \( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op epsilon.alt_4 \) thin . $
其余因子通过将 $n_s$ 中粒子的标签作如下替换得到：
$ n_t = n_s #scale(x: 120%, y: 120%)[\|]_(1 arrow.r 2 \, 2 arrow.r 3 \, 3 arrow.r 1) thin \, #h(2em) #h(2em) n_u = n_s #scale(x: 120%, y: 120%)[\|]_(1 arrow.r 3 \, 2 arrow.r 1 \, 3 arrow.r 2) thin . $
将三个因子相加，得到
$ n_s + n_t + n_u = #hide[] & #scale(x: 120%, y: 120%)[\[] \( epsilon.alt_1 dot.op epsilon.alt_4 \) \( epsilon.alt_2 dot.op epsilon.alt_3 \) + \( epsilon.alt_1 dot.op epsilon.alt_3 \) \( epsilon.alt_2 dot.op epsilon.alt_4 \) + \( epsilon.alt_1 dot.op epsilon.alt_2 \) \( epsilon.alt_3 dot.op epsilon.alt_4 \) #scale(x: 120%, y: 120%)[\]]\ & times \( p_1 dot.op p_2 + p_2 dot.op p_3 + p_3 dot.op p_1 \) thin \, $
由于动量守恒，该式为零。

#heading(level: 2, numbering: none)[习题 2.10：五点 KLT 关系]
五点情形下的平方关系~(2.130) 可写为
$ M_5^(upright("tree")) \( 1 \, 2 \, 3 \, 4 \, 5 \) = sum_(sigma \, rho in S_2) A_5^(upright("tree")) \( 1 \, sigma \, 4 \, 5 \) thin S \[ sigma \| rho \] thin A_5^(upright("tree")) \( 1 \, rho \, 5 \, 4 \) thin \, $
其中 $S_2$ 是 ${ 2 \, 3 }$ 的置换集合，即
$S_2 = #scale(x: 120%, y: 120%)[{] { 2 \, 3 } \, thin { 3 \, 2 } #scale(x: 120%, y: 120%)[}]$。
我们回顾一下，KLT 核 $S \[ sigma \| rho \]$ 由 (2.131) 在 $n = 5$
时给出，
$ S \[ sigma \| rho \] = product_(i = 2)^3 #scale(x: 240%, y: 240%)[\[] 2 thin p_1 dot.op p_(sigma_i) + sum_(j = 2)^i 2 thin p_(sigma_i) dot.op p_(sigma_j) thin theta \( sigma_j \, sigma_i \)_rho #scale(x: 240%, y: 240%)[\]] thin \, $
其中，若 $sigma_j$ 在置换 $rho$ 中位于 $sigma_i$ 之前，则
$theta \( sigma_j \, sigma_i \)_rho = 1$，否则为零。于是有
$ S\[(2,3)|(2,3)\] &= 2 thin p_1 dot.op p_2 thin \[ 2 thin p_1 dot.op p_3 + 2 thin p_3 dot.op p_2 thin overbrace(theta(2,3)_((2,3)), "= 1") \] \
  &= s_12 (s_13 + s_23) thin , $
其中 $s_(i j) = 2 thin p_i dot.op p_j$，类似地
$ S\[(3,2)|(2,3)\] &= s_12 thin s_13 = S\[(2,3)|(3,2)\] thin , \
  S\[(3,2)|(3,2)\] &= s_13 (s_12 + s_23) thin . $
将上述结果代入平方关系~(5.138)，得到
$ M_5^(upright("tree")) (1, 2, 3, 4, 5) &= \
  & quad s_12 A_5^(upright("tree")) (1, 2, 3, 4, 5) \[ s_13 A_5^(upright("tree")) (1, 3, 2, 5, 4) + (s_13 + s_23) A_5^(upright("tree")) (1, 2, 3, 5, 4) \] \
  & quad + s_13 A_5^(upright("tree")) (1, 3, 2, 4, 5) \[ s_12 A_5^(upright("tree")) (1, 2, 3, 5, 4) + (s_12 + s_23) A_5^(upright("tree")) (1, 3, 2, 5, 4) \] thin . $
方括号中的各项可利用 BCJ 关系~(2.124) 化简。例如，对于第一项，我们使用
$ p_3 dot.op p_1 thin A_5^(upright("tree")) (1, 3, 2, 5, 4) + p_3 dot.op (p_1 + p_2) thin A_5^(upright("tree")) (1, 2, 3, 5, 4) \
  quad + p_3 dot.op (p_1 + p_2 + p_5) thin A_5^(upright("tree")) (1, 2, 5, 3, 4) = 0 thin , $
该式由在 (2.124) 中取 $n = 5$，并作替换 $1 arrow.r 3$、$2 arrow.r 1$、$3 arrow.r 2$、$4 arrow.r 5$ 和 $5 arrow.r 4$ 得到。将
$ s_13 thin A_5^(upright("tree")) (1, 3, 2, 5, 4) + (s_13 + s_23) thin A_5^(upright("tree")) (1, 2, 3, 5, 4) = s_34 thin A_5^(upright("tree")) (1, 2, 5, 3, 4) thin , \
  s_12 thin A_5^(upright("tree")) (1, 2, 3, 5, 4) + (s_12 + s_23) thin A_5^(upright("tree")) (1, 3, 2, 5, 4) = s_24 thin A_5^(upright("tree")) (1, 3, 5, 2, 4) thin , $
代入 (5.142)，最终得到
$ M_5^(upright("tree")) (1, 2, 3, 4, 5) &= s_12 thin s_34 thin A_5^(upright("tree")) (1, 2, 3, 4, 5) thin A_5^(upright("tree")) (1, 2, 5, 3, 4) \
  & quad #hide[$=$] + s_13 thin s_24 thin A_5^(upright("tree")) (1, 3, 2, 4, 5) thin A_5^(upright("tree")) (1, 3, 5, 2, 4) thin , $
与所给结果一致。
#heading(level: 2, numbering: none)[练习 3.1：$cal(N) = 4$ 超对称杨--米尔斯理论中的四胶子振幅]

我们从 $s_12$ 道开始。切割的被积函数由以下树级振幅的乘积给出：
$ cal(C)_(12 | 34)^(cal(N) = 4) & := cal(C)_(12 | 34) (I_(cal(N) = 4)^(\( 1 \)) (1^-, 2^-, 3^+, 4^+)) \
  & = sum_(h_1, h_2) upright(i) thin A^(\( 0 \)) ((-l_1)^(-h_1), 1^-, 2^-, (l_2)^(h_2)) thin upright(i) thin A^(\( 0 \)) ((-l_2)^(-h_2), 3^+, 4^+, (l_1)^(h_1)) \
  & quad - 4 thin sum_(h_1, h_2) A^(\( 0 \)) ((-l_1)_Lambda^(-h_1), 1^-, 2^-, (l_2)_Lambda^(h_2)) thin A^(\( 0 \)) ((-l_2)_Lambda^(-h_2), 3^+, 4^+, (l_1)_Lambda^(h_1)) \
  & quad + 6 thin upright(i) thin A^(\( 0 \)) ((-l_1)_(phi.alt), 1^-, 2^-, (l_2)_(phi.alt)) thin upright(i) thin A^(\( 0 \)) ((-l_2)_(phi.alt), 3^+, 4^+, (l_1)_(phi.alt)) thin . $
乘在振幅上的常数因子值得作几点说明。首先，我们有一个因子，用于计入
$cal(N) = 4$ 超多重态中每种场的重数：$1$ 个胶子（$g$）、$4$
个胶微子（$Lambda$）和 $6$ 个标量（$phi.alt$）。其次，虚数单位
”$upright(i)$”
的因子来自树级振幅的因子化性质，如下文（2.3）所讨论。特别地，注意费米子线的因子化不需要任何
”$upright(i)$”
因子，这与胶子和标量的情形不同。最后，胶微子的贡献还带有一个额外的 $- 1$
因子，它来自闭合费米子圈的费曼规则。唯一非零的贡献来自纯胶子振幅的乘积，其中
$h_1 = -$ 且 $h_2 = +$，
$ cal(C)_(12 \| 34)^(cal(N) = 4) = upright(i) thin A^(\( 0 \)) (\( - l_1 \)^(+) \, 1^(-) \, 2^(-) \, \( l_2 \)^(+)) thin upright(i) thin A^(\( 0 \)) (\( - l_2 \)^(-) \, 3^(+) \, 4^(+) \, \( l_1 \)^(-)) thin . $
这与第~3.2 节计算的非超对称杨--米尔斯理论中的结果相同（见
(3.34)），因此我们可以立即看出
$ cal(C)_(12 \| 34) (I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = cal(C)_(12 \| 34) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) thin \, $
与前面的断言一致。 与 $s_12$ 道不同，所有场都对 $s_23$ 道的切割有贡献：
$ cal(C)_(23 \| 41)^(cal(N) = 4) & := cal(C)_(23 \| 41) (I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \))\ & #hide[$:$] = upright(i) thin A^(\( 0 \)) (\( - l_1 \)^(+) \, 2^(-) \, 3^(+) \, \( l_2 \)^(-)) thin upright(i) thin A^(\( 0 \)) (\( - l_2 \)^(+) \, 4^(+) \, 1^(-) \, \( l_1 \)^(-))\ & #hide[$ :=$] + upright(i) thin A^(\( 0 \)) (\( - l_1 \)^(-) \, 2^(-) \, 3^(+) \, \( l_2 \)^(+)) thin upright(i) thin A^(\( 0 \)) (\( - l_2 \)^(-) \, 4^(+) \, 1^(-) \, \( l_1 \)^(+))\ & #hide[$ :=$] - 4 thin A^(\( 0 \)) (\( - l_1 \)_Lambda^(-) \, 2^(-) \, 3^(+) \, \( l_2 \)_Lambda^(+)) thin A^(\( 0 \)) (\( - l_2 \)_Lambda^(-) \, 4^(+) \, 1^(-) \, \( l_1 \)_Lambda^(+))\ & #hide[$ :=$] - 4 thin A^(\( 0 \)) (\( - l_1 \)_Lambda^(+) \, 2^(-) \, 3^(+) \, \( l_2 \)_Lambda^(-)) thin A^(\( 0 \)) (\( - l_2 \)_Lambda^(+) \, 4^(+) \, 1^(-) \, \( l_1 \)_Lambda^(-))\ & #hide[$ :=$] + 6 thin upright(i) thin A^(\( 0 \)) (\( - l_1 \)_phi.alt \, 2^(-) \, 3^(+) \, \( l_2 \)_phi.alt) thin upright(i) thin A^(\( 0 \)) (\( - l_2 \)_phi.alt \, 4^(+) \, 1^(-) \, \( l_1 \)_phi.alt) thin . $
第二项和第四项可分别通过在第一项和第三项中交换 $1 arrow.l.r 2$ 和
$3 arrow.l.r 4$ 得到。我们将所有项通分：
$ upright(D) = chevron.l 1 l_1 chevron.r chevron.l l_1 l_2 chevron.r chevron.l l_2 4 chevron.r chevron.l 4 1 chevron.r chevron.l l_1 2 chevron.r chevron.l 23 chevron.r chevron.l 3 l_2 chevron.r chevron.l l_2 l_1 chevron.r thin . $
将其提出后，得到
$ upright(D) thin cal(C)_(23 \| 41)^(cal(N) = 4) = med & chevron.l 1 l_1 chevron.r^4 chevron.l 2 l_2 chevron.r^4 + chevron.l 2 l_1 chevron.r^4 chevron.l 1 l_2 chevron.r^4 - 4 thin chevron.l l_1 1 chevron.r chevron.l l_1 2 chevron.r^3 chevron.l l_2 2 chevron.r chevron.l l_2 1 chevron.r^3\ & - 4 thin chevron.l l_1 2 chevron.r chevron.l l_1 1 chevron.r^3 chevron.l l_2 1 chevron.r chevron.l l_2 2 chevron.r^3 + 6 thin chevron.l l_1 1 chevron.r^2 chevron.l l_2 1 chevron.r^2 chevron.l l_1 2 chevron.r^2 chevron.l l_2 2 chevron.r^2 thin . $
这里，$cal(N) = 4$
超杨--米尔斯理论的"魔力"开始发挥作用：上述五项共同组合成一个二项式的四次方，
$ cal(C)_(23 \| 41)^(cal(N) = 4) = frac(#scale(x: 120%, y: 120%)[\(] chevron.l 1 l_2 chevron.r chevron.l 2 l_1 chevron.r - chevron.l 1 l_1 chevron.r chevron.l 2 l_2 chevron.r #scale(x: 120%, y: 120%)[\)]^4, upright(D)) thin \, $
利用 Schouten 恒等式还可进一步化简，得到
#equnnum[$ cal(C)_(23 \| 41)^(cal(N) = 4) = frac(chevron.l l_1 l_2 chevron.r^4 chevron.l 1 2 chevron.r^4, upright(D)) $]
$ = frac(chevron.l l_1 l_2 chevron.r^2 chevron.l 1 2 chevron.r^4, chevron.l l_1 1 chevron.r chevron.l l_1 2 chevron.r chevron.l l_2 3 chevron.r chevron.l l_2 4 chevron.r chevron.l 2 3 chevron.r chevron.l 1 4 chevron.r) thin . $
这与 $cal(C)_(23 \| 41)^(upright("box"))$ 一致（见
(3.46)），因此可以得出
$ cal(C)_(23 \| 41) (I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = cal(C)_(23 \| 41)^(upright("box")) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) thin . $

#heading(level: 2, numbering: none)[习题 3.2: 五胶子 MHV
散射振幅的四重切割]
#block[
#set enum(numbering: "a)", start: 1)
+ 我们如 (3.58) 所示，利用外动量的旋量对环动量 $l_1$
  进行参数化。随后将四重切割方程 $ {l_1^2 = 0 thin \,\ l_2^2 = \( l_1 - p_2 \)^2 = 0 thin \,\ l_3^2 = \( l_1 - p_2 - p_3 \)^2 = 0 thin \,\ l_4^2 = \( l_1 + p_1 \)^2 = 0 thin \, $ 用参数 $alpha_i$ 表示，得到
  $ {alpha_1 s_12 = 0 thin \,\ alpha_2 s_12 = 0 thin \,\ \( alpha_1 alpha_2 - alpha_3 alpha_4 \) s_12 = 0 thin \,\ alpha_1 s_13 + alpha_2 s_23 + alpha_3 chevron.l 1 3 chevron.r \[ 3 2 \] + alpha_4 chevron.l 2 3 chevron.r \[ 3 1 \] = s_23 thin . $
  对于一般运动学，该方程组有两个解：
  $ (l_1^(\( 1 \)))^mu = frac(chevron.l 2 3 chevron.r, chevron.l 1 3 chevron.r) 1 / 2 chevron.l 1 \| gamma^mu \| 2 \] thin \, #h(2em) (l_1^(\( 2 \)))^mu = frac(\[ 2 3 \], \[ 1 3 \]) 1 / 2 chevron.l 2 \| gamma^mu \| 1 \] thin . $
  在第一个解上，在壳环动量的旋量可以取为
  $  & \| l_1^(\( 1 \)) chevron.r = frac(chevron.l 2 3 chevron.r, chevron.l 1 3 chevron.r) \| 1 chevron.r thin \, #h(2em) quad &  & \| l_1^(\( 1 \)) \] = \| 2 \] thin \,\ & \| l_2^(\( 1 \)) chevron.r = frac(chevron.l 2 1 chevron.r, chevron.l 1 3 chevron.r) \| 3 chevron.r thin \, &  & \| l_2^(\( 1 \)) \] = \| 2 \] thin \,\ & \| l_3^(\( 1 \)) chevron.r = \| 3 chevron.r thin \, &  & \| l_3^(\( 1 \)) \] = frac(chevron.l 2 1 chevron.r, chevron.l 1 3 chevron.r) \| 2 \] - \| 3 \] thin \,\ & \| l_4^(\( 1 \)) chevron.r = \| 1 chevron.r thin \, &  & \| l_4^(\( 1 \)) \] = \| 1 \] + frac(chevron.l 2 3 chevron.r, chevron.l 1 3 chevron.r) \| 2 \] thin . $
  第二个解 $l_1^(\( 2 \))$ 的旋量，可通过在第一个解中将
  $chevron.l chevron.r arrow.l.r \[ \]$ 互换得到。  对每个解
  $l_1^(\( s \))$，四重切割通过对所有内部螺旋度构型
  $arrow(h) = \( h_1 \, h_2 \, h_3 \, h_4 \)$（其中
  $h_i = plus.minus$）求四个树级振幅之乘积得到，
  $ cal(C)_(1 \| 2 \| 3 \| 45) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)) #scale(x: 180%, y: 180%)[\|]_(l_1^(\( s \))) = sum_(arrow(h)) #inlineimg("/figures/inline/ing_chextra_solutions_01.pdf") #scale(x: 300%, y: 300%)[\|]_(l_1^(\( s \))) thin . $

  考虑 $A_4$。含两个正螺旋度胶子的四胶子树级振幅中唯一非零的是 MHV
  振幅，即 $h_4 = - h_3 = -$。于是 $A_3$ 是
  $overline(upright("MHV"))$，且 $h_2 = +$。由于
  MHV/$overline(upright("MHV"))$ 三点顶点不能相邻，$A_2$ 必为 MHV，而
  $A_1$ 为 $overline(upright("MHV"))$。这固定了剩下的螺旋度
  $h_1 = +$。因此四重切割只来自单一的螺旋度构型，我们用黑/白记号将其表示为
  $ cal(C)_(1 \| 2 \| 3 \| 45) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)) = #inlineimg("/figures/inline/ing_chextra_solutions_02.pdf") thin . $
  回忆三价顶点对动量施加了约束。与 $p_1$ 相连的
  $overline(upright("MHV"))$ 顶点以及与 $p_2$ 相连的 MHV 顶点意味着
  $\| l_1 chevron.r prop \| 1 chevron.r$ 且
  $\| l_1 \] prop \| 2 \]$，等价地有
  $l_1^mu prop chevron.l 1 \| gamma^mu \| 2 \]$。 只有解 $l_1^(\( 1 \))$
  与该约束相容。事实上，我们可以显式地证明来自第二个解的贡献为零，例如
  $  #scale(x: 300%, y: 300%)[\|]_(l_1^(\( 2 \))) = frac(\[ l_1 \( - l_4 \) \]^3, \[ l_1 \( - l_4 \) \] \[ \( - l_4 \) 1 \]) #scale(x: 240%, y: 240%)[\|]_(l_1^(\( 2 \))) = 0 thin \, $
  其中我们用了
  $\| l_1^(\( 2 \)) \] = #scale(x: 120%, y: 120%)[\(] \[ 23 \] \/ \[ 13 \] #scale(x: 120%, y: 120%)[\)] \| 1 \]$
  和 $\| l_4^(\( 2 \)) \] = \| 1 \]$。我们按约定~(1.113) 给 $- p$
  指派旋量，即 $\| - p chevron.r = upright(i) \| p chevron.r$ 和
  $\| - p \] = upright(i) \| p \]$。于是我们有
  $ cal(C)_(1 \| 2 \| 3 \| 45) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)) #scale(x: 240%, y: 240%)[\|]_(l_1^(\( 2 \))) = 0 thin . $

   在第一个解上，四重切割由下式给出
  $ cal(C)_(1 \| 2 \| 3 \| 45) #scale(x: 120%, y: 120%)[\|]_(l_1^(\( 1 \))) = frac(\[ l_1 l_4 \]^3, \[ 1 l_1 \] \[ l_4 1 \]) frac(chevron.l l_1 2 chevron.r^3, chevron.l 2 l_2 chevron.r chevron.l l_2 l_1 chevron.r) frac(\[ 3 l_3 \]^3, \[ l_3 l_2 \] \[ l_2 3 \]) frac(chevron.l l_4 l_3 chevron.r^3, chevron.l l_3 4 chevron.r chevron.l 4 5 chevron.r chevron.l 5 l_4 chevron.r) #scale(x: 300%, y: 300%)[\|]_(l_1^(\( 1 \))) thin \, $
  为简洁起见，我们省略了 $cal(C)$ 的宗量。将 (5.169)
  中的旋量代入并化简，得到
  $ cal(C)_(1 \| 2 \| 3 \| 45) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)) #scale(x: 240%, y: 240%)[\|]_(l_1^(\( 1 \))) = upright(i) thin s_12 s_34 (frac(upright(i) thin chevron.l 1 2 chevron.r^3, chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 5 chevron.r chevron.l 5 1 chevron.r)) thin \, $
  其中，括号内即为树级振幅。对两个切割解取平均（如四胶子情形中的 (3.73)
  所示），可得标量盒积分的四维系数，
  #equnnum[$ c_(0 \; 1 \| 2 \| 3 \| 45) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) = 1 / 2 sum_(s = 1)^2 cal(C)_(1 \| 2 \| 3 \| 45) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \)) #scale(x: 240%, y: 240%)[\|]_(l_1^(\( s \))) $]
  $ = upright(i) / 2 s_12 s_34 A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) thin \, $
  与前述结论一致。

+ 该四重切割的解可按本练习的 a)
  部分求得。另一种方法是利用三价顶点的黑/白形式体系，走一条更直接的路径。
  在两个解 $l_1^(\( s \))$ 中的每一个上，四重切割由下式给出
  $ cal(C)_(1 \| 23 \| 4 \| 5) (I^(\( 1 \)) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \)) #scale(x: 180%, y: 180%)[\|]_(l_1^(\( s \))) = sum_(arrow(h))  #scale(x: 300%, y: 300%)[\|]_(l_1^(\( s \))) thin . $
  唯一非零的树级四点振幅是最大螺旋度破坏（MHV）（或等价地
  $overline(upright("MHV"))$）振幅，因此要么 $h_1 = h_2 = -$，要么
  $h_1 = h_2 = +$。指定 $h_1$ 和 $h_2$
  并排除相邻的黑/白顶点后，所有其他螺旋度都被确定，因此四重切割得到来自两个螺旋度构型的贡献：
  $ cal(C)_(1 \| 23 \| 4 \| 5)^(\( a \)) = #h(-1em)  #h(-1em) thin \, med med cal(C)_(1 \| 23 \| 4 \| 5)^(\( b \)) = #h(-1em)  #h(-1em) thin . $

  在两种情形下，三价顶点都约束 $\| l_4 chevron.r prop \| 1 chevron.r$ 和
  $\| l_4 \] prop \| 5 \]$。因此，这两种构型仅在四重切割的一个解上非零，将该解记为
  $l_1^(\( 1 \))$，并从 $l_4$ 出发对其进行如下参数化：
  $ (l_4^(\( 1 \)))^mu = a thin 1 / 2 chevron.l 1 \| gamma^mu \| 5 \] thin . $
  通过要求 $l_2^(\( 1 \)) = l_4^(\( 1 \)) + p_4 + p_5$ 在壳（即
  $#scale(x: 120%, y: 120%)[\(] l_2^(\( 1 \)) #scale(x: 120%, y: 120%)[\)]^2 = 0$）来确定
  $a$ 的值，可得
  $a = chevron.l 4 5 chevron.r \/ chevron.l 1 4 chevron.r$。

  随后，可以为该解上的内部动量选取如下旋量：
  $  & \| l_1^(\( 1 \)) chevron.r = \| 1 chevron.r thin \, &  & \| l_1^(\( 1 \)) \] = frac(chevron.l 4 5 chevron.r, chevron.l 1 4 chevron.r) \| 5 \] - \| 1 \] thin \,\ & \| l_2^(\( 1 \)) chevron.r = \| 4 chevron.r thin \, &  & \| l_2^(\( 1 \)) \] = \| 4 \] + frac(chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r) \| 5 \] thin \,\ & \| l_3^(\( 1 \)) chevron.r = \| 4 chevron.r thin \, &  & \| l_3^(\( 1 \)) \] = frac(chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r) \| 5 \] thin \,\ & \| l_4^(\( 1 \)) chevron.r = \| 1 chevron.r thin \, #h(2em) quad &  & \| l_4^(\( 1 \)) \] = frac(chevron.l 4 5 chevron.r, chevron.l 1 4 chevron.r) \| 5 \] thin . $
  四重切割的第一项贡献为
  $ cal(C)_(1 \| 23 \| 4 \| 5)^(\( a \)) #scale(x: 180%, y: 180%)[\|]_(l_1^(\( 1 \))) & = frac(\[ l_4 1 \]^3, \[ 1 l_1 \] \[ l_1 l_4 \]) frac(chevron.l 3 l_2 chevron.r^3, chevron.l l_2 l_1 chevron.r chevron.l l_1 2 chevron.r chevron.l 2 3 chevron.r) frac(\[ l_2 4 \]^3, \[ 4 l_3 \] \[ l_3 l_2 \]) frac(chevron.l 5 l_4 chevron.r^3, chevron.l l_4 l_3 chevron.r chevron.l l_3 5 chevron.r) #scale(x: 240%, y: 240%)[\|]_(l_1^(\( 1 \)))\ & = upright(i) thin s_45 s_15 (frac(chevron.l 3 4 chevron.r chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4 (frac(upright(i) thin chevron.l 3 5 chevron.r^4, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 5 chevron.r chevron.l 5 1 chevron.r)) thin \, $
  其中，在第二行最右侧的括号中，我们认出了树级振幅
  $A^(\( 0 \)) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \)$。第二项的计算与此类似。将两项贡献相加，最终得到
  $ cal(C)_(1 \| 23 \| 4 \| 5) #scale(x: 180%, y: 180%)[\|]_(l_1^(\( 1 \))) = upright(i) thin s_45 s_15 thin A^(\( 0 \)) thin [(frac(chevron.l 3 4 chevron.r chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4 + (frac(chevron.l 1 3 chevron.r chevron.l 4 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4] thin \, $
  为简洁起见，此处省略了 $cal(C)_(1 \| 23 \| 4 \| 5)$ 和 $A^(\( 0 \))$
  的宗量。 第二个解 $l_1^(\( 2 \))$
  是第一个解的复共轭。根据上述论证，四重切割在该解上为零：
  $ cal(C)_(1 \| 23 \| 4 \| 5) (I^(\( 1 \)) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \)) #scale(x: 180%, y: 180%)[\|]_(l_1^(\( 2 \))) = 0 thin . $
  最后，对两个解取平均，即可得到 $epsilon.alt^0$ 阶标量盒函数的系数：
  $ c_(0 \; 1 \| 23 \| 4 \| 5) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \) = upright(i) / 2 s_45 s_15 thin A^(\( 0 \)) thin [(frac(chevron.l 3 4 chevron.r chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4 + (frac(chevron.l 1 3 chevron.r chevron.l 4 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4] thin . $
]

#heading(level: 2, numbering: none)[习题 3.3：气泡积分的张量分解]
#block[
#set enum(numbering: "a)", start: 1)
+ 我们将 (3.81) 中形状因子分解的两边分别与基张量 $eta^(mu_1 mu_2)$ 和
  $p_1^(mu_1) p_1^(mu_2)$ 收缩，得到
  $ {F_2^(\[ D \]) [k^2] = a_(2 \, 00) thin D + a_(2 \, 11) thin p_1^2 thin \,\ F_2^(\[ D \]) [\( k dot.op p_1 \)^2] = a_(2 \, 00) thin p_1^2 + a_(2 \, 11) thin \( p_1^2 \)^2 thin .\ $ 为简单起见，我们省略气泡积分对 $p_1$
  的依赖，并引入逆传播子的简写记号 $D_1 = k^2$ 和
  $D_2 = \( k - p_1 \)^2$。求解形状因子的线性方程组~(5.174)，得到
  $ a_(2 \, 00) & = frac(1, D - 1) #scale(x: 180%, y: 180%)[\(] F_2^(\[ D \]) [k^2] - 1 / p_1^2 F_2^(\[ D \]) [\( k dot.op p_1 \)^2] #scale(x: 180%, y: 180%)[\)] thin \,\ a_(2 \, 11) & = frac(1, p_1^2 \( D - 1 \)) #scale(x: 180%, y: 180%)[\(] D / p_1^2 F_2^(\[ D \]) [\( k dot.op p_1 \)^2] - F_2^(\[ D \]) [k^2] #scale(x: 180%, y: 180%)[\)] thin . $
  秩为 2 的气泡与 $eta^(mu_1 mu_2)$
  的收缩给出一个无标度积分，因此在维数正规化中为零，
  $ F_2^(\[ D \]) [k^2] = integral_k frac(1, \( k - p_1 \)^2) = 0 thin . $
  而与 $p_1^(mu_1) p_1^(mu_2)$ 的收缩则给出
  $ F_2^(\[ D \]) [\( k dot.op p_1 \)^2] = 1 / 4 integral_k (frac(\( p_1^2 \)^2, D_1 D_2) + D_1 / D_2 + D_2 / D_1 - 2 + 2 p_1^2 / D_2 - 2 p_1^2 / D_1) thin \, $
  其中我们使用了
  $2 thin k dot.op p_1 = D_1 - D_2 + p_1^2$。除第一项外，所有项在维数正规化中都为零。为了清楚地看到这一点，例如考虑第二项。通过将圈动量平移
  $p_1$，我们可以将它改写为若干显然无标度积分的组合，
  $ integral_k frac(k^2, \( k - p_1 \)^2) = integral_k 1 + p_1^2 integral_k 1 / k^2 + 2 p_1^mu integral_k k_mu / k^2 thin \, $
  这些积分在维数正规化中都为零（见第~4章中的第~4.2.1节）。因此，式~(5.177)
  化为
  $ F_2^(\[ D \]) [\( k dot.op p_1 \)^2] = frac(\( p_1^2 \)^2, 4) F_2^(\[ D \]) \[ 1 \] thin . $
  最后，将式~(5.176) 和式~(5.179) 代入 (5.175)，得到
  $ a_(2 \, 00) & = - frac(p_1^2, 4 \( D - 1 \)) thin F_2^(\[ D \]) [1] thin \,\ a_(2 \, 11) & = frac(D, 4 \( D - 1 \)) thin F_2^(\[ D \]) [1] thin . $

+ 我们按 a) 部分中的做法继续。为简洁起见，我们定义
  $  & T_1^(mu_1 mu_2 mu_3) = eta^(mu_1 mu_2) p_1^(mu_3) + eta^(mu_2 mu_3) p_1^(mu_1) + eta^(mu_3 mu_1) p_1^(mu_2) thin \,\ & T_2^(mu_1 mu_2 mu_3) = p_1^(mu_1) p_1^(mu_2) p_1^(mu_3) thin . $
  注意，$F_2^(\[ D \]) [k^(mu_1) k^(mu_2) k^(mu_3)]$
  在洛伦兹指标的置换下是对称的。虽然 $T_2$ 具有这种对称性，但 $T_1$
  的三个独立项并不具有。因此，它们一起出现在 $T_1$
  中，而不是与不同的形状因子相对应。事实上，这一对称性会迫使后者彼此相等。然后，我们将张量分解~(3.82)
  的两侧与基张量收缩，并求解由此得到的 $2 times 2$
  线性方程组，以确定形状因子， 利用以下收缩关系，
  $  & F_2^(\[ D \]) [k^(mu_1) k^(mu_2) k^(mu_3)] (T_1)_(mu_1 mu_2 mu_3) = 0 thin \,\ & F_2^(\[ D \]) [k^(mu_1) k^(mu_2) k^(mu_3)] (T_2)_(mu_1 mu_2 mu_3) = frac(\( p_1^2 \)^3, 8) F_2^(\[ D \]) [1] thin \,\ & T_1^(mu_1 mu_2 mu_3) (T_1)_(mu_1 mu_2 mu_3) = 3 p_1^2 \( D + 2 \) thin \,\ & T_1^(mu_1 mu_2 mu_3) (T_2)_(mu_1 mu_2 mu_3) = 3 \( p_1^2 \)^2 thin \,\ & T_2^(mu_1 mu_2 mu_3) (T_2)_(mu_1 mu_2 mu_3) = \( p_1^2 \)^3 thin \, $
  我们得到
  $ a_(2 \, 001) & = - frac(p_1^2, 8 \( D - 1 \)) thin F_2^(\[ D \]) [1] thin \,\ a_(2 \, 111) & = frac(D + 2, 8 \( D - 1 \)) thin F_2^(\[ D \]) [1] thin . $
]

#heading(level: 2, numbering: none)[练习 3.4：盒形积分的虚假圈动量空间]
#block[
#set enum(numbering: "a)", start: 1)
+ 物理空间是三维的，且可由 ${ p_1 \, p_2 \, p_3 }$
  张成。虚假空间是一维的。为了构造一个张成虚假空间的向量
  $omega$，我们从由与 $p_1$ 和 $p_2$ 相关联的旋量构成的一般拟设出发，
  $ omega^mu = alpha_1 p_1^mu + alpha_2 p_2^mu + alpha_3 1 / 2 chevron.l 1 \| gamma^mu \| 2 \] + alpha_4 1 / 2 chevron.l 2 \| gamma^mu \| 1 \] thin \, $
  并通过施加与外动量正交的条件以及归一化条件（$omega^2 = 1$）来约束它。
  由 $omega dot.op p_1 = 0$ 和 $omega dot.op p_2 = 0$ 可确定
  $alpha_1 = alpha_2 = 0$，而与 $p_3$ 正交及归一化条件则给出
  $ alpha_3 chevron.l 1 3 chevron.r \[ 3 2 \] + alpha_4 chevron.l 2 3 chevron.r \[ 3 1 \] = 0 thin \, #h(2em) quad alpha_3 alpha_4 thin s_12 = - 1 thin \, $
  其中 $s_(i j) = \( p_i + p_j \)^2$。其解为
  $ omega^mu = frac(1, 2 sqrt(s_12 s_23 s_13)) #scale(x: 120%, y: 120%)[\[] chevron.l 1 \| gamma^mu \| 2 \] chevron.l 2 3 chevron.r \[ 3 1 \] - chevron.l 2 \| gamma^mu \| 1 \] chevron.l 1 3 chevron.r \[ 3 2 \] #scale(x: 120%, y: 120%)[\]] thin . $

+ 我们将 (5.186) 中的旋量链用泡利矩阵的迹重写，
  $ omega^mu = frac(1, 2 sqrt(s_12 s_23 s_13)) #scale(x: 120%, y: 120%)[\[] upright("Tr") (sigma^mu macron(sigma)^rho sigma^tau macron(sigma)^nu) - upright("Tr") (sigma^mu macron(sigma)^nu sigma^tau macron(sigma)^rho) #scale(x: 120%, y: 120%)[\]] p_(1 nu) p_(2 rho) p_(3 tau) thin . $
  我们通过式~(1.29) 将泡利矩阵替换为狄拉克矩阵。不含 $gamma_5$
  的项由于迹的循环性以及恒等式
  $upright("Tr") (gamma^mu gamma^nu gamma^rho gamma^tau) = upright("Tr") (gamma^tau gamma^rho gamma^nu gamma^mu)$
  而相消。利用
  $upright("Tr") (gamma^mu gamma^nu gamma^rho gamma^tau gamma_5) = - 4 upright(i) epsilon.alt^(mu nu rho tau)$，我们将含
  $gamma_5$ 的迹用列维--奇维塔符号重写，得到
  $ omega^mu = frac(2 upright(i), sqrt(s_12 s_23 s_13)) epsilon.alt^(mu nu rho tau) p_(1 nu) p_(2 rho) p_(3 tau) thin . $
]

#heading(level: 2, numbering: none)[练习 3.5：四维中五边形的可约性]
#block[
#set enum(numbering: "a)", start: 1)
+ 我们将三角形积分重写为
  $ F_3^(\[ D \]) \( p_1 \, p_2 \) = integral_k frac(1, \( - D_1 \) thin \( - D_2 \) thin \( - D_3 \)) thin \, $
  其逆传播子为
  $ D_1 = k^2 thin \, quad D_2 = \( k - p_1 \)^2 thin \, quad D_3 = \( k - p_1 - p_2 \)^2 thin . $
  这里的 $upright(i) 0$ 无关紧要，因此我们将其省略。 我们通过将环动量
  $k^mu$ 在由两个独立外动量（例如 $p_1^mu$ 和
  $p_2^mu$）构成的基中展开，引入环动量的二维参数化，即
  $ k^mu = a_1 thin p_1^mu + a_2 thin p_2^mu thin . $
  由于只有两个由 $a_1$ 和 $a_2$
  参数化的自由度，三角形积分的三个逆传播子在代数上不可能相互独立（在 $s$
  的有理函数域上）。为了找出它们之间的关系，我们用 $a_1$ 和 $a_2$
  将它们表示出来， $  & D_1 = s thin a_1 \( a_1 - a_2 \) thin \,\ & D_2 = s thin \( 1 - a_1 \) \( 1 + a_2 - a_1 \) thin \,\ & D_3 = s thin \( 1 - a_1 \) \( a_2 - a_1 \) thin \, $ 其中
  $s = p_1^2$。 然后我们求解其中两个方程，用逆传播子表示 $a_1$ 和
  $a_2$。选取 $D_1$ 和 $D_3$，得到
  $ a_1 = frac(D_1, D_1 - D_3) thin \, quad a_2 = frac(\( D_1 - D_3 \)^2 - s thin D_1, s thin \( D_3 - D_1 \)) thin . $
  将它们代入 (5.192) 中 $D_2$ 的表达式，便得到三个逆传播子之间的关系，
  $ 1 = 1 / s (D_1 + D_2 - D_3 - frac(D_1 D_2, D_3)) thin . $
  将此关系代入三角形积分的分子，展开，并去掉积分为零的无标度积分，最终得到
  $ F_3^(\[ 2 - 2 epsilon.alt \]) \( p_1 \, p_2 \) & = 1 / s integral_k frac(1, k^2 \( k - p_1 \)^2) + upright("在 2D 中遗漏的项")\ & = 1 / s thin F_2^(\[ 2 - 2 epsilon.alt \]) \( p_1 \) + upright("在 2D 中遗漏的项") thin . $
  除二维分析所遗漏的项外，$D = 2 - 2 epsilon.alt$
  维的三角形积分可以用气泡积分表示，因而是可约的。


+ 在 $D = 2$ 维中，任意三个动量都线性相关。因此，格拉姆矩阵
  $G \( k \, p_1 \, p_2 \)$ 的行列式为零，
  $ - 1 / 4 s^2 k^2 - s thin \( k dot.op p_1 \) \( k dot.op p_2 \) - s thin \( k dot.op p_2 \)^2 = 0 thin \, $
  这可以利用诸如 (5.191) 所示的 $k^mu$
  的二维参数化来验证。为了将其转化为逆传播子之间的关系，我们用逆传播子来表示环动量的标量积，
  $ k^2 = D_1 thin \, #h(2em) k dot.op p_1 = frac(D_1 - D_2 + s, 2) thin \, #h(2em) k dot.op p_2 = frac(D_2 - D_3 - s, 2) thin . $
  将 $G \( k \, p_1 \, p_2 \)$
  的行列式用逆传播子表示，即得到关系~(5.194)。

+ 步骤与上一点相同，但代数运算较为繁琐。我们在 `Mathematica` 笔记本
  #link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/")[`Ex3.5_Reducibility.wl`]~\[3\]
  中实现这些运算。 在 $D = 4$ 维中，下列格拉姆行列式为零：
  $ upright("det") thin G (k \, p_1 \, p_2 \, p_3 \, p_4) = 0 thin . $
  我们的目标是利用五边形图的逆传播子将此式改写为：
  $ D_1 = k^2 thin \, & D_4 = \( k - p_1 - p_2 - p_3 \)^2 thin \,\ D_2 = \( k - p_1 \)^2 thin \, #h(2em) quad & D_5 = \( k - p_1 - p_2 - p_3 - p_4 \)^2 thin .\ D_3 = \( k - p_1 - p_2 \)^2 thin \, #h(2em) #h(2em) & \ $

  第一步是用独立不变量 $s_(i j) = \( p_i + p_j \)^2$
  对运动学进行参数化。对于一般的粒子数
  $n$，统计这些不变量的数目是很有启发性的。 共有 $n \( n + 1 \) \/ 2$
  个不同的标量积 $p_i dot.op p_j$，其中
  $i \, j = 1 \, dots.h \, n$。动量守恒给出 $n$ 个约束，因为对于任意
  $j = 1 \, dots.h \, n$，我们都可以用 $p_j^mu$ 收缩
  $sum_(i = 1)^n p_i^mu = 0$。此外，我们还有 $n$ 个在壳约束：对于
  $i = 1 \, dots.h \, n$，有 $p_i^2 = 0$。因此，我们剩下
  $frac(n \( n + 1 \), 2) - 2 n = n \( n - 3 \) \/ 2$ 个独立不变量。对于
  $n = 4$，这给出 $2$ 个独立不变量------即熟悉的曼德尔施塔姆不变量 $s$
  和 $t$------而对于 $n = 5$，我们有 $5$ 个。方便地，可将它们取为
  $arrow(s) := { s_12 \, s_23 \, s_34 \, s_45 \, s_51 }$。现在我们需要用
  $arrow(s)$ 表示所有标量积
  $p_i dot.op p_j$。我们可以通过求解上述由动量守恒得到的线性方程组来做到这一点：
  $ sum_(i = 1)^5 p_i dot.op p_j = 0 thin \, forall thin j = 1 \, dots.h \, 5 thin . $
  我们将后一个方程组用 $s_(i j)$ 改写并求解。我们在 `Mathematica`
  笔记本中完成这一步，例如得到
  $p_1 dot.op p_4 = \( s_23 - s_45 - s_51 \) \/ 2$。
  我们现在将注意力转向涉及循环动量的标量积：$k^2$，以及
  $k dot.op p_i$（$i = 1 \, dots.h \, 4$）（由动量守恒，$k dot.op p_5$
  与其他标量积相关联）。在已用独立不变量 $arrow(s)$
  对运动学进行参数化之后，我们可以求解方程组~(5.199)，从而用逆传播子和
  $arrow(s)$ 将它们表示出来。 例如，我们得到
  $k dot.op p_3 = \( D_3 - D_4 + s_45 - s_12 \) \/ 2$。
  利用这一结果，我们可以将格拉姆行列式条件~(5.198) 改写为
  $ 1 = sum_(i = 1)^5 A_i D_i + sum_(i lt.eq j = 1)^5 B_(i j) D_i D_j thin \, $
  其中 $A_i$ 和 $B_(i j)$ 是不变量 $arrow(s)$
  的有理函数。将此代入五边形积分的分子并最终展开，便得到向具有更少传播子的积分的约化，相差在
  $D = 4$ 中被忽略的项。
]

#heading(level: 2, numbering: none)[练习 3.6：气泡被积函数的参数化]
a) 我们按 (3.159) 中的方式对循环动量进行参数化。我们记得
$p_1 dot.op omega_i = 0$，并且
$omega_i dot.op omega_j = delta_(i j) thin omega_i^2$。通过注意到
$alpha_1 = k dot.op p_1 \/ p_1^2$，并利用逆传播子~(3.158) 改写
$k dot.op p_1$，可以将系数 $alpha_1$
用传播子和外部不变量表示出来。由此得到
$ alpha_1 = frac(D_1 - D_2 + p_1^2 + m_1^2 - m_2^2, 2 thin p_1^2) thin . $
因此，我们看到，在气泡切割 $D_1 = D_2 = 0$ 上，$alpha_1$
不依赖于循环动量。因此，气泡分子 $Delta_(1 \| 2)$
的循环动量参数化只依赖于三个
ISP：$k dot.op omega_i$（$i = 1 \, 2 \, 3$）。可重整化规范理论的最大张量秩为二，因此一般的参数化~为
$ Delta_(1 \| 2) & \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \) = c_000\ & + c_100 \( k dot.op omega_1 \) + c_010 \( k dot.op omega_2 \) + c_001 \( k dot.op omega_3 \)\ & + c_110 \( k dot.op omega_1 \) \( k dot.op omega_2 \) + c_101 \( k dot.op omega_1 \) \( k dot.op omega_3 \) + c_011 \( k dot.op omega_2 \) \( k dot.op omega_3 \)\ & + c_200 \( k dot.op omega_1 \)^2 + c_020 \( k dot.op omega_2 \)^2 + c_002 \( k dot.op omega_3 \)^2 thin . $

切割条件 $D_1 = 0$ 对圈动量的依赖关系给出了又一个约束：
$ cal(C)_(1 \| 2) (k_parallel^2) + sum_(i = 1)^3 \( k dot.op omega_i \)^2 omega_i^2 - m_1^2 = 0 thin . $
由于
$cal(C)_(1 \| 2) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)] = \( m_1^2 - m_2^2 + p_1^2 \)^2 \/ \( 4 thin p_1^2 \)$
在切割上不依赖于圈动量，我们可以利用 (5.204) 从分子~(5.203)
中消去，比如说
$\( k dot.op omega_3 \)^2$。不过，更方便的做法是实施约束~(5.204)，使得积分后为零的项数目最大化。
(5.203) 右端第二行和第三行中的项含有 $k dot.op omega_i$
的奇次幂，因此在积分后消失。 利用横向积分可以证明
$ integral_k frac(\( k dot.op omega_i \)^2, D_1 D_2) = omega_i^2 / omega_j^2 integral_k frac(\( k dot.op omega_j \)^2, D_1 D_2) thin . $
于是我们可以利用约束~(5.204) 把
$\( k dot.op omega_1 \)^2$、$\( k dot.op omega_2 \)^2$ 和
$\( k dot.op omega_3 \)^2$
归并为两项，它们在积分后消失。例如可以通过如下方式实现
$ Delta_(1 \| 2) & \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \) = c_(0 \; 1 \| 2)\ & + c_(1 \; 1 \| 2) \( k dot.op omega_1 \) + c_(2 \; 1 \| 2) \( k dot.op omega_2 \) + c_(3 \; 1 \| 2) \( k dot.op omega_3 \)\ & + c_(4 \; 1 \| 2) \( k dot.op omega_1 \) \( k dot.op omega_2 \) + c_(5 \; 1 \| 2) \( k dot.op omega_1 \) \( k dot.op omega_3 \) + c_(6 \; 1 \| 2) \( k dot.op omega_2 \) \( k dot.op omega_3 \)\ & + c_(7 \; 1 \| 2) [\( k dot.op omega_1 \)^2 - omega_1^2 / omega_3^2 \( k dot.op omega_3 \)^2] + c_(8 \; 1 \| 2) [\( k dot.op omega_2 \)^2 - omega_2^2 / omega_3^2 \( k dot.op omega_3 \)^2] thin \, $
这样在积分后只有系数为 $c_(0 \; 1 \| 2)$
的项存活下来，正如我们所断言的。 b) 单圈振幅
$A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])$ 的气泡切割按定义由下式给出
$ cal(C)_(1 \| 2) (A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])) = integral_k [I^(\( 1 \)) \( k \) product_(i = 1)^2 (D_i thin \( - 2 pi upright(i) \) thin delta^(\( + \)) (D_i))] thin \, $
其中 $I^(\( 1 \)) \( k \)$ 表示
$A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])$
的被积函数。我们用箱图、三角形图和气泡图来参数化后者。 在气泡切割
$1 \| 2$ 上幸存的项为
#equnnum[$ cal(C)_(1 \| 2) (A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])) = integral_k #scale(x: 240%, y: 240%)[\[] frac(Delta_(1 \| 2) (k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3), \( - D_1 \) \( - D_2 \)) + sum_X frac(Delta_(1 \| 2 \| X) (k dot.op omega_1^X \, k dot.op omega_2^X), \( - D_1 \) \( - D_2 \) \( - D_X \)) $]
#equnnum[$ #h(2em) + sum_(Y \, Z) frac(Delta_(1 \| 2 \| Y \| Z) (k dot.op omega^(Y Z)), \( - D_1 \) \( - D_2 \) \( - D_Y \) \( - D_Z \)) + dots.h #scale(x: 240%, y: 240%)[\]] product_(i = 1)^2 (D_i thin \( - 2 pi upright(i) \) delta^(\( + \)) \( D_i \)) $]
#equnnum[$ #hide[$cal(C)_(1 \| 2) (A^(\( 1 \)))$] = integral_k #scale(x: 240%, y: 240%)[\[] Delta_(1 \| 2) (k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3) + sum_X frac(Delta_(1 \| 2 \| X) (k dot.op omega_1^X \, k dot.op omega_2^X), - D_X) $]
$ #hide[$cal(C)_(1 \| 2) (A^(\( 1 \))) = integral_k #scale(x: 240%, y: 240%)[\[]$] + sum_(Y \, Z) frac(Delta_(1 \| 2 \| Y \| Z) (k dot.op omega^(Y Z)), D_Y D_Z) #scale(x: 240%, y: 240%)[\]] product_(i = 1)^2 (\( - 2 pi upright(i) \) delta^(\( + \)) \( D_i \)) thin . $
这里，省略号表示在切割上消失的项。对 $X$ 的求和遍历所有共享传播子
$1 \/ \( - D_1 \)$ 和 $1 \/ \( - D_2 \)$ 的三角形构型，$omega_1^X$ 和
$omega_2^X$ 是张成相应虚假圈动量空间的矢量，而 $1 \/ \( - D_X \)$
是补全该三角形的传播子。类似地，对 $Y \, Z$ 的求和遍历所有共享传播子
$1 \/ \( - D_1 \)$ 和 $1 \/ \( - D_2 \)$ 的箱图构型，$omega^(Y Z)$
张成它们的虚假圈动量空间，$1 \/ \( - D_Y \)$ 和 $1 \/ \( - D_Z \)$
是补全该箱图的逆传播子。令式~(5.207) 与式~(5.208) 相等并解出
$Delta_(1 \| 2)$，即得
$ Delta_(1 \| 2) & (k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = #scale(x: 240%, y: 240%)[\(] I^(\( 1 \)) \( k \) product_(i = 1)^2 D_i\ & + sum_X frac(Delta_(1 \| 2 \| X) (k dot.op omega_1^X \, k dot.op omega_2^X), D_X) - sum_(Y \, Z) frac(Delta_(1 \| 2 \| Y \| Z) (k dot.op omega^(Y Z)), D_Y D_Z) #scale(x: 240%, y: 240%)[\)] #scale(x: 240%, y: 240%)[\|]_(D_i = 0) thin \, $
这正是所要证明的。

#heading(level: 2, numbering: none)[习题 3.7：一圈维数移动关系]
我们将环动量分解为四维部分和 $\( - 2 epsilon.alt \)$ 维部分，即
$ k_1^mu = k_1^(\[ 4 \] \, thin mu) + k_1^(\[ - 2 epsilon.alt \] \, thin mu) thin \, $
其中
$k_1^(\[ - 2 epsilon.alt \]) dot.op k_1^(\[ 4 \]) = 0 = k_1^(\[ - 2 epsilon.alt \]) dot.op p_i$，且
$k_1^(\[ - 2 epsilon.alt \]) dot.op k_1^(\[ - 2 epsilon.alt \]) = - mu_11$。注意
$mu_11 > 0$。 环积分测度因子化为
$upright(d)^D k_1 = upright(d)^4 k_1^(\[ 4 \]) thin upright(d)^(- 2 epsilon.alt) k_1^(\[ - 2 epsilon.alt \])$。
我们将 (3.184) 左端的积分改写为
$ F_n^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ mu_11^r \] = integral frac(upright(d)^D k_1, upright(i) pi^(D \/ 2)) thin mu_11^r thin cal(F)_n (k_1^(\[ 4 \]) \, mu_11) thin . $
被积函数 $cal(F)_n$ 仅通过环动量的四维分量 $k_1^(\[ 4 \] \, thin mu)$ 和
$mu_11$ 依赖于环动量。换言之，被积函数不依赖于 $\( - 2 epsilon.alt \)$
维子空间的角坐标。 于是引入角坐标和径向坐标，
$ upright(d)^(- 2 epsilon.alt) k_1^(\[ - 2 epsilon.alt \]) = 1 / 2 thin upright(d) Omega_(- 2 epsilon.alt) thin mu_11^(- 1 - epsilon.alt) upright(d) mu_11 thin \, $
并在 (5.211) 中进行 $\( - 2 epsilon.alt \)$ 维角积分。回忆单位半径球面在
$m$ 维中的表面积为
$ Omega_m := integral upright(d) Omega_m = frac(2 thin pi^(m \/ 2), Gamma (m / 2)) thin . $
我们得到
$ F_n^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ mu_11^r \] = Omega_(- 2 epsilon.alt) / 2 integral frac(upright(d)^4 k_1^(\[ 4 \]), upright(i) pi^(2 - epsilon.alt)) integral_0^oo upright(d) mu_11 thin mu_11^(r - 1 - epsilon.alt) thin cal(F)_n (k_1^(\[ 4 \]) \, mu_11) thin . $
我们将剩余的 $mu_11$ 积分视为 $\( 2 r - 2 epsilon.alt \)$
维子空间中的径向积分。后者的环积分测度实际上为
$ upright(d)^(2 r - 2 epsilon.alt) k_1^(\[ 2 r - 2 epsilon.alt \]) = 1 / 2 thin upright(d) Omega_(2 r - 2 epsilon.alt) thin mu_11^(r - 1 - epsilon.alt) upright(d) mu_11 thin . $
再次利用被积函数对角坐标的无关性，我们将 (5.214) 改写为
$ F_n^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ mu_11^r \] = frac(pi^r Omega_(- 2 epsilon.alt), Omega_(2 r - 2 epsilon.alt)) integral frac(upright(d)^4 k_1^(\[ 4 \]) thin upright(d)^(2 r - 2 epsilon.alt) k_1^(\[ 2 r - 2 epsilon.alt \]), upright(i) pi^(2 + r - epsilon.alt)) thin cal(F)_n (k_1^(\[ 4 \]) \, mu_11) thin . $
对前置因子使用 (5.213) 给出
$ frac(pi^r Omega_(- 2 epsilon.alt), Omega_(2 r - 2 epsilon.alt)) = frac(Gamma \( r - epsilon.alt \), Gamma \( - epsilon.alt \)) thin \, $
并用 (3.185) 将其化简。(5.216) 右端的环积分对应于标量一圈积分（即分子为
$1$），其环动量取在 $D = 4 + 2 r - 2 epsilon.alt$ 维、外动量为四维，即
$ F_n^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ mu_11^r \] = (product_(s = 0)^(r - 1) \( s - epsilon.alt \)) thin F_n^(\[ 4 + 2 r - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ 1 \] thin \, $
如所声称。

#heading(level: 2, numbering: none)[习题 3.8：投影掉三角形系数]
解法来自离散傅里叶变换理论。设 $N$ 为正整数。 函数
$ {upright("e")^(frac(2 pi upright(i), N) k l) thin \, med l = 0 \, dots.h \, N - 1} thin \, $
其中 $k in bb(Z)$，构成在 $N^(upright("次"))$ 单位根集合
${ upright("e")^(2 pi upright(i) l \/ N) \, thin l = 0 \, dots.h \, N - 1 }$
上的复值函数空间的正交基。换言之，它们满足正交性条件
$ sum_(l = 0)^(N - 1) upright("e")^(frac(2 pi upright(i), N) \( n - k \) l) = delta_(n \, k) thin N thin . $
当 $n = k$ 时，这很直接。当 $n eq.not k$ 时，(5.220) 由恒等式
$ sum_(l = 0)^(N - 1) z^l = frac(1 - z^N, 1 - z) $ 其中
$z = upright("e")^(2 pi upright(i) \( n - k \) \/ N)$，从而 $z^N = 1$
得到。

于是可用正交性条件投影掉三角形系数 $d_(k \; 1 \| 2 \| 3)$。利用式
(3.192) 与 (3.193)，我们有
$ sum_(l = - 3)^3 upright("e")^(- upright(i) k theta_l) Delta_(1 \| 2 \| 3) \( theta_l \) = sum_(n = - 3)^3 d_(n \; 1 \| 2 \| 3) thin upright("e")^(- 3 \( n - k \) frac(2 pi upright(i), 7)) sum_(l = 0)^6 upright("e")^(frac(2 pi upright(i), 7) \( n - k \) l) thin . $
将 (5.220) 中 $N = 7$ 代入并解出 $d_(k \; 1 \| 2 \| 3)$，得到
$ d_(k \; 1 \| 2 \| 3) = 1 / 7 sum_(l = - 3)^3 upright("e")^(- upright(i) k theta_l) Delta_(1 \| 2 \| 3) \( theta_l \) thin \, $
如所声称。

现在考虑一个秩为 $4$ 的四维三角形分子
$Delta_(1 \| 2 \| 3)^(\( 4 \)) \( k dot.op omega_1 \, k dot.op omega_2 \)$。
我们按 (3.190) 用角 $theta$ 参数化三重切割的解族。
将正弦与余弦展开为指数函数，得到
$ Delta_(1 \| 2 \| 3)^(\( 4 \)) \( theta \) = sum_(k = - 4)^4 d_(k \; 1 \| 2 \| 3)^(\( 4 \)) thin upright("e")^(upright(i) k theta) thin . $
系数 $d_(k \; 1 \| 2 \| 3)^(\( 4 \))$ 随后可用 $9^(upright("次"))$
单位根 $upright("e")^(upright(i) theta'_l)$ 投影掉，其中
$theta'_l = 2 pi thin l \/ 9$，$l = - 4 \, dots.h \, 4$。利用正交性条件~(5.220)
并取 $N = 9$，我们得到
$ d_(k \; 1 \| 2 \| 3)^(\( 4 \)) = 1 / 9 sum_(l = - 4)^4 upright("e")^(- upright(i) k theta'_l) Delta_(1 \| 2 \| 3)^(\( 4 \)) (theta'_l) thin . $

#heading(level: 2, numbering: none)[练习
3.9：直接提取法的秩一三角形约化]
a) 积分之后，张量积分 $F_3^(\[ D \]) \( P \, Q \) \[ k^mu \]$ 只能是
$P^mu$ 和 $Q^mu$ 的函数。因此我们将其展开为
$ F_3^(\[ D \]) \( P \, Q \) \[ k^mu \] = c_1 thin P^mu + c_2 thin Q^mu thin . $
将两边分别与 $P^mu$ 和 $Q^mu$ 收缩，并求解系数，得到
$  & c_1 = frac(1, \( P dot.op Q \)^2 - S thin T) [\( P dot.op Q \) thin F_3^(\[ D \]) \( P \, Q \) \[ k dot.op Q \] - T thin F_3^(\[ D \]) \( P \, Q \) \[ k dot.op P \]] thin \,\ & c_2 = frac(1, \( P dot.op Q \)^2 - S thin T) [\( P dot.op Q \) thin F_3^(\[ D \]) \( P \, Q \) \[ k dot.op P \] - S thin F_3^(\[ D \]) \( P \, Q \) \[ k dot.op Q \]] thin . $
接下来，我们需要将上述积分改写为标量积分的形式。为此，我们将标量积
$k dot.op P$ 和 $k dot.op Q$ 用逆传播子 $D_i$ 表示，即
$ k dot.op P = 1 / 2 #scale(x: 120%, y: 120%)[\(] D_1 - D_2 + hat(S) #scale(x: 120%, y: 120%)[\)] thin \, #h(2em) quad k dot.op Q = 1 / 2 #scale(x: 120%, y: 120%)[\(] D_2 - D_3 + hat(T) #scale(x: 120%, y: 120%)[\)] thin \, $
其中
$ D_1 = k^2 - m_1^2 thin \, quad D_2 = \( k - P \)^2 - m_2^2 thin \, quad D_3 = \( k - P - Q \)^2 - m_3^2 thin \, $
并且
$ hat(S) := S + m_1^2 - m_2^2 thin \, #h(2em) hat(T) := T + m_2^2 - m_3^2 + 2 thin \( Q dot.op P \) thin . $
因此我们有
#equnnum[$ F_3^(\[ D \]) \( P \, Q \) \[ k dot.op Q \] = 1 / 2 [integral_k frac(1, D_1 thin D_2) - integral_k frac(1, D_1 thin D_3) - integral_k frac(hat(T), D_1 thin D_2 thin D_3)] $]
$ = 1 / 2 [F_2^(\[ D \]) \( P \) - F_2^(\[ D \]) \( P + Q \) + hat(T) thin F_3^(\[ D \]) \( P \, Q \)] thin \, $
而 $F_3^(\[ D \]) \( P \, Q \) \[ k dot.op P \]$ 不含 $P$
道气泡。我们回忆
$F_n^(\[ D \]) \( dots.h.c \) equiv F_n^(\[ D \]) \( dots.h.c \) \[ 1 \]$。将上述结果合并得到
#equnnum[$ F_3^(\[ D \]) \( P \, Q \) \[ k dot.op Z \] = c_1 thin \( P dot.op Z \) + c_2 thin \( Q dot.op Z \) $]
$ = 1 / 2 frac(\( P dot.op Q \) \( P dot.op Z \) - \( Q dot.op Z \) thin S, \( P dot.op Q \)^2 - S thin T) thin F_2^(\[ D \]) \( P \) + dots.h thin \, $
其中省略号表示不涉及 $P$ 道气泡的项。 最后，我们可以读出 $P$
道标量气泡积分的系数为
$ c_(0 \; P \| Q R) = frac(\( P dot.op Q \) \( P dot.op Z \) - \( Q dot.op Z \) thin S, 2 #scale(x: 120%, y: 120%)[\(] \( P dot.op Q \)^2 - S thin T #scale(x: 120%, y: 120%)[\)]) thin \, $
如所声称。 b) 我们在此概述求解的主要步骤，而具体计算在 `Mathematica`
工作簿
#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/")[`Ex3.9_DirectExtraction.wl`]~\[3\]
中完成。由于我们考虑的是三角形积分，所有四重切割均为零，因此箱分子的各项系数皆为零。我们按
(3.151) 中的方式参数化三角形分子 $Delta_(P \| Q \| R)$，
$  & Delta_(P \| Q \| R) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \) = c_(0 \; P \| Q \| R) + c_(1 \; P \| Q \| R) thin \( k dot.op omega_(1 \, upright(t r i)) \) + c_(2 \; P \| Q \| R) thin \( k dot.op omega_(2 \, upright(t r i)) \)\ & #h(1em) + c_(3 \; P \| Q \| R) (\( k dot.op omega_(1 \, upright(t r i)) \)^2 - omega_(1 \, upright(t r i))^2 / omega_(2 \, upright(t r i))^2 \( k dot.op omega_(2 \, upright(t r i)) \)^2) + c_(4 \; P \| Q \| R) thin \( k dot.op omega_(1 \, upright(t r i)) \) \( k dot.op omega_(2 \, upright(t r i)) \)\ & #h(1em) + c_(5 \; P \| Q \| R) thin \( k dot.op omega_(1 \, upright(t r i)) \)^3 + c_(6 \; P \| Q \| R) thin \( k dot.op omega_(1 \, upright(t r i)) \)^2 \( k dot.op omega_(2 \, upright(t r i)) \) thin \, $
其中伪矢量取 (3.220) 中的形式，
$ omega_(1 \, upright(t r i))^mu = 1 / 2 chevron.l caron(P) \| gamma^mu \| caron(Q) \] thin Phi_(upright(t r i)) + 1 / 2 chevron.l caron(Q) \| gamma^mu \| caron(P) \] thin Phi_(upright(t r i))^(- 1) thin \, $
$ omega_(2 \, upright(t r i))^mu = 1 / 2 chevron.l caron(P) \| gamma^mu \| caron(Q) \] thin Phi_(upright(t r i)) - 1 / 2 chevron.l caron(Q) \| gamma^mu \| caron(P) \] thin Phi_(upright(t r i))^(- 1) thin . $
这里 $Phi_(upright(t r i))$
是一个任意因子，它使各项之和不含相位。例如我们可以取
$Phi_(upright(t r i)) = chevron.l caron(Q) \| Z \| caron(P) \]$，但其具体表达式无关紧要，因为它会在结果中相消。
此外，我们还有类光投影
$ caron(P)^mu = frac(gamma thin (gamma P^mu - S thin Q^mu), gamma^2 - S thin T) thin \, #h(2em) quad caron(Q)^mu = frac(gamma thin (gamma Q^mu - T thin P^mu), gamma^2 - S thin T) thin \, $
其中有两个投影
$gamma_plus.minus = \( P dot.op Q \) plus.minus sqrt(\( P dot.op Q \)^2 - S thin T)$。我们如第~3.5
节所讨论的那样，用 $t$ 参数化三重切割
$P \| Q \| R$（$D_1 = D_2 = D_3 = 0$）上的圈动量：
$ cal(C)_(P \| Q \| R) (k^mu) = beta_1 thin P^mu + beta_2 thin Q^mu + 1 / 2 (t + gamma_(upright(t r i)) / t) thin omega_(1 \, upright(t r i))^mu + 1 / 2 (t - gamma_(upright(t r i)) / t) thin omega_(2 \, upright(t r i))^mu thin \, $
其中
$ beta_1 = frac(hat(S) thin T - hat(T) thin \( P dot.op Q \), 2 thin #scale(x: 120%, y: 120%)[\(] S thin T - \( P dot.op Q \)^2 #scale(x: 120%, y: 120%)[\)]) thin \, #h(2em) quad beta_2 = frac(S thin hat(T) - hat(S) thin \( P dot.op Q \), 2 thin #scale(x: 120%, y: 120%)[\(] S thin T - \( P dot.op Q \)^2 #scale(x: 120%, y: 120%)[\)]) thin . $
我们在 (5.238) 中使用 $gamma_(upright(t r i))$，以区别于 (5.237)
中使用的 $gamma$。它的值由约束条件 $D_1 = 0$ 确定，为简洁起见此处略去。
我们现在通过求解下式来确定三角形系数 $c_(i \; P \| Q \| R)$
$ cal(C)_(P \| Q \| R) (Delta_(P \| Q \| R) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \)) = cal(C)_(P \| Q \| R) (k dot.op Z) thin . $
我们回忆一下，在这种情况下箱的扣除项为零。在第~3.5
节中我们已经看到如何用运算 ”$upright(I n f)$” 直接提取
$c_(0 \; P \| Q \| R)$（见
(3.208)）。但这里我们需要所有的三角形系数。在圈动量参数化~(5.238)
下，(5.240) 的两边都是 $t$ 的洛朗多项式。由于该方程对任意 $t$
值都成立，我们可以按 $t$
的幂次逐阶求解。这提供了足够的约束来固定所有三角形系数。我们得到
$ c_(1 \; P \| Q \| R) = - frac(Z dot.op omega_(1 \, upright(t r i)), 2 thin caron(P) dot.op caron(Q)) thin \, #h(2em) quad c_(2 \; P \| Q \| R) = frac(Z dot.op omega_(2 \, upright(t r i)), 2 thin caron(P) dot.op caron(Q)) thin . $
标量三角形积分的系数 $c_(0 \; P \| Q \| R)$
对气泡系数没有贡献，因此我们在此将其略去。更高秩的系数
$c_(i \; P \| Q \| R)$（$i = 3 \, dots.h \, 6$）全部为零，其实一开始我们就可以猜到，因为我们所研究的这个例子积分具有一秩分子。

现在我们可以继续讨论气泡系数。我们按照 (3.161) 中的方式参数化气泡分子，
$  & Delta_(P \| Q R) \( k dot.op omega_(1 \, upright(b u b)) \, k dot.op omega_(2 \, upright(b u b)) \, k dot.op omega_(3 \, upright(b u b)) \) = c_(0 \; P \| Q R)\ & #h(0em) + c_(1 \; P \| Q R) \( k dot.op omega_(1 \, upright(b u b)) \) + c_(2 \; P \| Q R) \( k dot.op omega_(2 \, upright(b u b)) \) + c_(3 \; P \| Q R) \( k dot.op omega_(3 \, upright(b u b)) \)\ & #h(0em) + c_(4 \; P \| Q R) \( k dot.op omega_(1 \, upright(b u b)) \) \( k dot.op omega_(2 \, upright(b u b)) \) + c_(5 \; P \| Q R) \( k dot.op omega_(1 \, upright(b u b)) \) \( k dot.op omega_(3 \, upright(b u b)) \)\ & #h(0em) + c_(6 \; P \| Q R) \( k dot.op omega_(2 \, upright(b u b)) \) \( k dot.op omega_(3 \, upright(b u b)) \) + c_(7 \; P \| Q R) (\( k dot.op omega_(1 \, upright(b u b)) \)^2 - omega_(1 \, upright(b u b))^2 / omega_(3 \, upright(b u b))^2 \( k dot.op omega_(3 \, upright(b u b)) \)^2)\ & #h(0em) + c_(8 \; P \| Q R) (\( k dot.op omega_(2 \, upright(b u b)) \)^2 - omega_(2 \, upright(b u b))^2 / omega_(3 \, upright(b u b))^2 \( k dot.op omega_(3 \, upright(b u b)) \)^2) thin \, $
其中伪向量取为 (3.212) 中的形式，
$ omega_(1 \, upright(b u b))^mu = 1 / 2 chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) + 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin \, $
$ omega_(2 \, upright(b u b))^mu = 1 / 2 chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) - 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin \, $
$ omega_(3 \, upright(b u b))^mu = P^(flat \, mu) - frac(S, 2 thin P dot.op n) thin n^mu thin \, $
这里 $n^mu$ 是任意的类光动量，且
$ P^(flat \, thin mu) = P^mu - frac(S, 2 thin P dot.op n) thin n^mu thin . $
我们可以选取相因子，例如
$Phi_(upright(b u b)) = chevron.l n \| Z \| P^flat \]$，但------正如
$Phi_(upright(t r i))$ 一样------它不会出现在最终结果中。我们按照
(3.210) 中的方式，用 $t$ 和 $y$ 参数化双切割
$P \| Q R$（$D_1 = D_2 = 0$）上的圈动量：
$ cal(C)_(P \| Q R) (k^mu) = alpha_1 thin P^(flat \, thin mu) + alpha_2 thin n^mu + alpha_3 thin 1 / 2 thin chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) + alpha_4 thin 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin \, $
其中
$ alpha_1 = y thin \, #h(2em) alpha_2 = frac(hat(S) - S thin y, 2 thin n dot.op P) thin \, #h(2em) alpha_3 = t thin \, #h(2em) alpha_4 = frac(y thin \( hat(S) - S thin y \) - m_1^2, 2 thin t thin \( n dot.op P \)) thin . $
气泡系数 $c_(i \; P \| Q R)$ 通过 (3.163) 确定，其中箱子的扣除项取为零：
$ cal(C)_(P \| Q R) #scale(x: 120%, y: 120%)[\(] Delta_(P \| Q R) \( { k dot.op omega_(i \, upright(b u b)) } \) #scale(x: 120%, y: 120%)[\)] = cal(C)_(P \| Q R) (- frac(k dot.op Z, D_3) + frac(Delta_(P \| Q \| R) \( { k dot.op omega_(i \, upright(t r i)) } \), D_3)) thin . $
我们可以直接利用 (3.226) 提取系数 $c_(0 \; P \| Q)$，即
$ c_(0 \; P \| Q R) = cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q R) (- frac(k dot.op Z, D_3)) - 1 / 2 sum_(gamma = gamma_plus.minus) cal(C)_(P \| Q R) (frac(Delta_(P \| Q \| R) \( { k dot.op omega_(i \, upright(t r i)) } \), - D_3))] thin \, $
其中算符 $cal(P)$ 定义于 (3.223)，
$ cal(P) #scale(x: 120%, y: 120%)[\(] f \( y \, t \) #scale(x: 120%, y: 120%)[\)] = f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^0) + frac(hat(S), 2 thin S) f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^1) + 1 / 3 (hat(S)^2 / S^2 - m_1^2 / S) f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^2) thin \, $
而 $upright(I n f)_x$ 表示将有理函数在 $x = oo$
附近展开，并只保留在该极限下不消失的项（见 (3.205)）。我们得到
$ cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q R) (- frac(k dot.op Z, D_3))] = 1 / 2 thin frac(chevron.l P^flat \| Z \| n \], chevron.l P^flat \| Q \| n \]) thin \, $
以及
$ cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q R) (frac(Delta_(P \| Q \| R) \( { k dot.op omega_(i \, upright(t r i)) } \), - D_3))] = - frac(chevron.l P^flat \| caron(P) Z caron(Q) \| n \] + chevron.l P^flat \| caron(Q) Z caron(P) \| n \], 4 thin \( caron(P) dot.op caron(Q) \) thin chevron.l P^flat \| Q \| n \]) thin . $
我们可以通过改写来化简 (5.253) 的右端，
#equnnum[$ chevron.l P^flat \| caron(P) Z caron(Q) \| n \] = chevron.l caron(Q) \| Z \| caron(P) \] thin chevron.l caron(P) P^flat chevron.r \[ n caron(Q) \] $]
$ = upright(T r) (sigma^mu macron(sigma)^nu sigma^rho macron(sigma)^tau) thin Z_mu caron(P)_nu V_rho caron(Q)_tau thin \, $
这里我们引入了简写
$V^mu = chevron.l P^flat \| gamma^mu \| n \] \/ 2$。利用恒等式~(1.29)，我们可以把
$sigma$-矩阵的迹换成 $gamma$-矩阵的迹，从而得到
$ chevron.l P^flat \| caron(P) Z caron(Q) \| n \] = 1 / 2 upright("Tr") (cancel(Z) caron(cancel(P)) cancel(V) caron(cancel(Q)) \( 1 - gamma_5 \)) thin . $
含 $gamma_5$ 的迹在四个动量上是完全反对称的，因此在
$chevron.l P^flat \| caron(P) Z caron(Q) \| n \]$ 与
$chevron.l P^flat \| caron(Q) Z caron(P) \| n \]$
之间相互抵消。剩下的迹可以利用狄拉克矩阵的熟知规则用标量积表示（见
(5.61)）。于是我们得到
$  & cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q R) (frac(Delta_(P \| Q \| R) \( { k dot.op omega_(i \, upright(t r i)) } \), - D_3))]\ & #h(3em) = 1 / 2 frac(\( S thin T + gamma^2 \) \( P dot.op Z \) - 2 thin gamma thin S thin \( Q dot.op Z \), 2 thin gamma thin S thin T - \( S thin T + gamma^2 \) \( P dot.op Q \)) + 1 / 2 frac(chevron.l P^flat \| Z \| n \], chevron.l P^flat \| Q \| n \]) thin . $
对两个投影 $gamma_plus.minus$ 取平均即给出
$  & 1 / 2 sum_(gamma = gamma_plus.minus) cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q R) (frac(Delta_(P \| Q \| R) \( { k dot.op omega_(i \, upright(t r i)) } \), - D_3))]\ & #h(3em) = - frac(\( P dot.op Q \) \( P dot.op Z \) - S thin \( Q dot.op Z \), 2 thin #scale(x: 120%, y: 120%)[\(] \( P dot.op Q \)^2 - S thin T #scale(x: 120%, y: 120%)[\)]) + 1 / 2 frac(chevron.l P^flat \| Z \| n \], chevron.l P^flat \| Q \| n \]) thin . $
将这一结果与 (5.252) 代入 (5.250)，最终得到
$ c_(0 \; P \| Q R) = frac(\( P dot.op Q \) \( P dot.op Z \) - S thin \( Q dot.op Z \), 2 thin #scale(x: 120%, y: 120%)[\(] \( P dot.op Q \)^2 - S thin T #scale(x: 120%, y: 120%)[\)]) thin \, $
这与 (5.233)
中给出的帕萨里诺--费尔特曼（Passarino-Veltman）约化的结果一致。

#heading(level: 2, numbering: none)[习题 3.10：动量--扭量参数化]
式 (3.258) 中的矩阵 $Z$ 具有形式
$ Z = (Z_1 thin Z_2 thin Z_3 thin Z_4) thin \, quad upright("其中") quad Z_i = vec(lambda_(i alpha), mu_i^(dot(alpha))) thin . $
于是我们可以读出 $lambda_(i alpha)$，并通过
$chevron.l i j chevron.r = - lambda_(i alpha) epsilon.alt^(alpha beta) lambda_(j beta)$
计算所有的 $chevron.l i j chevron.r$。我们对 $epsilon.alt^(alpha beta)$
的约定见习题~附录 A。例如，我们有
$ chevron.l 1 2 chevron.r = - \( 1 med 0 \) dot.op mat(delim: "(", 0, - 1; 1, 0; #none) dot.op vec(0, 1, ) = 1 thin . $
对所有的 $chevron.l i j chevron.r$ 重复这一过程，我们得到
$ chevron.l 1 2 chevron.r = chevron.l 1 3 chevron.r = chevron.l 1 4 chevron.r = 1 thin \, quad chevron.l 2 3 chevron.r = - 1 / y thin \, quad chevron.l 2 4 chevron.r = y thin \, quad chevron.l 3 4 chevron.r = frac(1 + y^2, y) thin . $

由此我们可以显见螺旋度信息被掩盖了，因为某些 $chevron.l i j chevron.r$
被取为常数。 接下来，我们通过 (3.257) 计算 $tilde(lambda)_i$。例如我们有
$ tilde(lambda)_1^(dot(alpha)) = frac(chevron.l 1 2 chevron.r thin mu_4^(dot(alpha)) + chevron.l 2 4 chevron.r thin mu_1^(dot(alpha)) + chevron.l 4 1 chevron.r thin mu_2^(dot(alpha)), chevron.l 4 1 chevron.r chevron.l 1 2 chevron.r) thin . $
由 (3.258) 可读出
$mu_1^(dot(alpha)) = mu_2^(dot(alpha)) = \( 0 \, 0 \)^top$ 以及
$mu_4^(dot(alpha)) = \( 0 \, x \)^top$。将其与 (5.261) 代入 (5.262) 即得
$tilde(lambda)_1^(dot(alpha)) = - mu_4^(dot(alpha))$。其余的
$tilde(lambda)_i$ 可用类似方法得到：
$ tilde(lambda)_1^(dot(alpha)) = vec(0, - x) thin \, quad tilde(lambda)_2^(dot(alpha)) = vec(x, 0) thin \, quad tilde(lambda)_3^(dot(alpha)) = frac(x thin y, 1 + y^2) vec(- y, 1) thin \, quad tilde(lambda)_4^(dot(alpha)) = frac(- x, 1 + y^2) vec(1, y) thin . $
这些结果使我们能够通过
$\[ i j \] = - tilde(lambda)_i^(dot(alpha)) epsilon.alt_(dot(alpha) dot(beta)) tilde(lambda)_j^(dot(alpha))$
确定所有的 $\[ i j \]$，
$ \[ 1 2 \] & = - x^2 thin \, & \[ 1 3 \] & = frac(x^2 y^2, 1 + y^2) thin \, & \[ 1 4 \] & = frac(x^2, 1 + y^2) thin \,\ & = - frac(x^2 y, 1 + y^2) thin \, & \[ 2 4 \] & = frac(x^2 y, 1 + y^2) thin \, & \[ 3 4 \] & = - frac(x^2 y, 1 + y^2) thin . $
我们通过 $s_(i j) = chevron.l i j chevron.r \[ j i \]$ 由
$chevron.l i j chevron.r$ 和 $\[ i j \]$ 计算
$s_(i j)$。由于动量守恒，其中只有两个是独立的。我们选取
$ s_12 = x^2 thin \, #h(2em) s_23 = - frac(x^2, 1 + y^2) thin . $
其余的由它们确定：$s_13 = s_24 = - s_12 - s_23$，$s_14 = s_23$，以及
$s_34 = s_12$。 我们通过
$p_i^mu = - lambda_(i alpha) epsilon.alt^(alpha beta) \( sigma^mu \)_(beta dot(beta)) tilde(lambda)_i^(dot(beta))$
由 $lambda_(i alpha)$ 和 $tilde(lambda)_i^(dot(alpha))$ 得到动量
$p_i^mu$。关于 $sigma^mu$ 的约定见习题~附录 A。我们得到
$ p_1^mu = x / 2 vec(- 1, 0, 0, - 1) thin \, #h(2em) p_2^mu = x / 2 vec(- 1, 0, 0, 1) thin \, #h(2em) p_3^mu = x / 2 vec(1, frac(2 y, 1 + y^2), 0, frac(1 - y^2, 1 + y^2)) thin \, $
以及 $p_4 = - p_1 - p_2 - p_3$。该参数化描述了两个入射粒子，其动量分别为
$- p_1$ 和 $- p_2$，在质心系中沿 $z$ 轴运动，能量为
$E = x \/ 2$。出射粒子的动量为 $p_3$ 和 $p_4$，位于 $x z$
平面内。三维动量 $arrow(p)_3$ 与 $z$ 轴之间的夹角 $theta$ 通过
$y = tan \( theta \/ 2 \)$ 与 $y$ 相联系。

让我们考虑树级四胶子振幅
$A_4^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \)$。利用
Parke--Taylor 公式~(1.191) 和~(1.192)（取
$g = 1$），它可以写成如下两种形式：
$ A_(4 \, upright(M H V))^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) = upright(i) thin frac(chevron.l 13 chevron.r^4, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \, $
或者
$ A_(4 \, overline(upright(M H V)))^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) = upright(i) thin frac(\[ 24 \]^4, \[ 12 \] \[ 23 \] \[ 34 \] \[ 41 \]) thin . $
利用式~(5.261) 和~(5.264)
中的动量扭量参数化，可以很容易地看出这两个表达式的值都等于
$ A_4^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \) = upright(i) thin frac(y^2, 1 + y^2) thin . $
若仅用旋量--螺旋度形式来证明这一点，则需要在动量守恒上做一些技巧性的运算。例如，我们可以如下进行
#equnnum[$ frac(A_(4 \, overline(upright(M H V)))^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \), A_(4 \, upright(M H V))^(\( 0 \)) \( 1^(-) \, 2^(+) \, 3^(-) \, 4^(+) \)) = frac(\[ 24 \]^4 chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r, chevron.l 13 chevron.r^4 \[ 12 \] \[ 23 \] \[ 34 \] \[ 41 \]) $]
#equnnum[$ = frac(overbrace(chevron.l 1 2 chevron.r \[ 24 \], - chevron.l 1 3 chevron.r \[ 34 \]) thin overbrace(chevron.l 3 2 chevron.r \[ 24 \], - chevron.l 3 1 chevron.r \[ 14 \]) thin overbrace(chevron.l 3 4 chevron.r \[ 42 \], - chevron.l 3 1 chevron.r \[ 12 \]) thin overbrace(\[ 24 \] chevron.l 4 1 chevron.r, - \[ 23 \] chevron.l 3 1 chevron.r), chevron.l 13 chevron.r^4 \[ 12 \] \[ 23 \] \[ 34 \] \[ 41 \]) $]
$ = 1 thin . $ 对于相邻 MHV 构型
$A_4^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$，其证明是类似的。

#heading(level: 2, numbering: none)[练习 4.1：无质量气泡积分]
a) 将费曼技巧~(4.12) 应用于泡泡积分~(4.15)，得到
$ F_2 = frac(Gamma \( a_1 + a_2 \), Gamma \( a_1 \) Gamma \( a_2 \)) integral frac(upright(d) alpha_1 upright(d) alpha_2, upright("GL") \( 1 \)) integral frac(upright(d)^D k, upright(i) pi^(D / 2)) frac(alpha_1^(a_1 - 1) alpha_2^(a_2 - 1) \( alpha_1 + alpha_2 \)^(- a_1 - a_2), [- M^2 - upright(i) 0]^(a_1 + a_2)) thin \, $
其中
$ M^2 = k^2 - frac(2 thin alpha_2, alpha_1 + alpha_2) thin p dot.op k + frac(alpha_2, alpha_1 + alpha_2) p^2 thin . $
我们对 $M^2$ 进行配方，
$ M^2 = #scale(x: 240%, y: 240%)[\(] k - frac(alpha_2, alpha_1 + alpha_2) p #scale(x: 240%, y: 240%)[\)]^2 + p^2 frac(alpha_1 alpha_2, \( alpha_1 + alpha_2 \)^2) thin \, $
并将圈动量平移为
$k arrow.r k - alpha_2 \/ \( alpha_1 + alpha_2 \) p$。这给出
$ F_2 = frac(Gamma \( a_1 + a_2 \), Gamma \( a_1 \) Gamma \( a_2 \)) integral frac(upright(d) alpha_1 upright(d) alpha_2, upright("GL") \( 1 \)) integral frac(upright(d)^D k, upright(i) pi^(D / 2)) frac(alpha_1^(a_1 - 1) alpha_2^(a_2 - 1) \( alpha_1 + alpha_2 \)^(- a_1 - a_2), [- k^2 - frac(alpha_1 alpha_2, \( alpha_1 + alpha_2 \)^2) p^2 - upright(i) 0]^(a_1 + a_2)) thin . $
现在我们可以利用公式~(4.6) 完成 $k$ 的积分，得到
$ F_2 = frac(Gamma (a_1 + a_2 - D / 2), Gamma \( a_1 \) Gamma \( a_2 \)) integral frac(upright(d) alpha_1 upright(d) alpha_2, upright("GL") \( 1 \)) alpha_1^(a_1 - 1) alpha_2^(a_2 - 1) frac(\( alpha_1 + alpha_2 \)^(a_1 + a_2 - D), (- alpha_1 alpha_2 p^2 - upright(i) 0)^(a_1 + a_2 - D / 2)) thin . $
此公式即无质量泡泡积分的费曼参数化表示。它与单圈主公式~(4.14) 相符，其中
$U = alpha_1 + alpha_2$，$V = - alpha_1 alpha_2 p^2$。 b) 我们利用
$upright("GL") \( 1 \)$ 不变性来固定 $alpha_1 + alpha_2 = 1$，即在
(5.275) 的积分号下插入 $delta \( alpha_1 + alpha_2 - 1 \)$，并将
$upright(i) 0$ 规定吸收到 $p^2$
的一个小的正虚部中。我们可以用伽马函数完成剩下的积分，得到
#equnnum[$ F_2 = #scale(x: 120%, y: 120%)[\(] - p^2 - upright(i) 0 #scale(x: 120%, y: 120%)[\)]^(D / 2 - a_1 - a_2) frac(Gamma (a_1 + a_2 - D / 2), Gamma \( a_1 \) Gamma \( a_2 \)) integral_0^1 upright(d) alpha_1 thin alpha_1^(D / 2 - a_2 - 1) \( 1 - alpha_1 \)^(D / 2 - a_1 - 1) $]
$ = #scale(x: 120%, y: 120%)[\(] - p^2 - upright(i) 0 #scale(x: 120%, y: 120%)[\)]^(D / 2 - a_1 - a_2) frac(Gamma (a_1 + a_2 - D / 2) Gamma (D / 2 - a_1) Gamma (D / 2 - a_2), Gamma \( a_1 \) Gamma \( a_2 \) Gamma \( D - a_1 - a_2 \)) thin \, $
与所断言的一致。

#heading(level: 2, numbering: none)[习题 4.2：费曼参数化]
我们在图~5.1 中画出了三角形费曼积分 $F_3$~(4.18)
的图形，并同时给出动量空间和对偶空间两种标记。我们将对偶坐标 $x_0$
指派给圈内部的区域，并根据 (4.10) 将其余的对偶坐标与外动量联系起来：
$ p_1 = x_2 - x_1 thin \, quad quad p_2 = x_3 - x_2 thin \, quad quad p_3 = x_1 - x_3 thin . $
注意，动量守恒（$p_1 + p_2 + p_3 = 0$）在对偶坐标下自动满足。

#fig-box("5.1", "/figures/chextra_solutions_01.pdf", [三角形费曼积分 $F_3$ 的图示，$F_3$ 由 eq.~(4.18)

定义。我们在每个内部边旁写上对应的动量。箭头表示动量的方向。图的边将空间划分为四个区域，并用对偶坐标

$x_i$ 标记。])

于是圈动量为
$ k = x_0 - x_2 thin \, quad quad k + p_1 = x_0 - x_1 thin \, quad quad k - p_2 = x_0 - x_3 thin \, $
因此积分具有 (4.11) 的形式，
$ F_3 = integral frac(upright(d)^D x_0, upright(i) pi^(D \/ 2)) product_(j = 1)^3 frac(1, - x_(0 j)^2 - upright(i) 0) thin . $
(5.278) 中圈动量 $k$ 与对偶变量之间的关系不同于 (4.10) 中给出的
$k = x_1 - x_0$。我们强调，这只是一种约定，因为我们可以自由地重新定义圈积分变量。另一方面，对偶区域则是不变的。
这意味着，一旦我们给对偶区域指派了坐标
$x_i$，无论我们从何种圈动量标记出发，积分都具有 (5.279)
的形式（与一般公式~(4.11) 一致）。 运动学约束 $p_1^2 = p_2^2 = 0$ 和
$p_3^2 = s$ 意味着
$ x_12^2 = p_1^2 = 0 thin \, #h(2em) x_23^2 = p_2^2 = 0 thin \, #h(2em) x_13^2 = p_3^2 = s thin \, $
正如所述。

Symanzik 多项式由下式给出：
$ U = alpha_1 + alpha_2 + alpha_3 thin \, #h(2em) V = - s thin alpha_1 alpha_3 thin . $
将上式代入 (5.279) 并取 $D = 4 - 2 epsilon.alt$， 得到如下费曼参数化：
$ F_3 = Gamma \( 1 + epsilon.alt \) integral_0^oo frac(upright(d) alpha_1 upright(d) alpha_2 upright(d) alpha_3, upright("GL") \( 1 \)) frac(1, \( alpha_1 + alpha_2 + alpha_3 \)^(1 - 2 epsilon.alt) \( - s thin alpha_1 alpha_3 - upright(i) 0 \)^(1 + epsilon.alt)) thin . $

#heading(level: 2, numbering: none)[习题 4.3：Log-Gamma 函数的泰勒级数]
#block[
#set enum(numbering: "a)", start: 1)
+ digamma 函数的递推关系可由 $Gamma$ 函数的递推关系~(4.23) 得到。
  对后式求导，并在两边同除以 $x Gamma \( x \)$，得到
  $ frac(Gamma' \( x + 1 \), Gamma \( x + 1 \)) = 1 / x + frac(Gamma' \( x \), Gamma \( x \)) thin \, $
  其中我们用到了 $x Gamma \( x \) = Gamma \( x + 1 \)$。 与 (4.29) 中
  digamma 函数的定义比较，可将上式改写为
  $ psi \( x + 1 \) = 1 / x + psi \( x \) thin . $
  我们从 $psi \( x + n \)$（$n in bb(N)$）出发递归地应用 (5.284)，
  $ psi \( x + n \) & = frac(1, x + n - 1) + psi \( x + n - 1 \)\ & = frac(1, x + n - 1) + frac(1, x + n - 2) + psi \( x + n - 2 \)\ & = sum_(s = 1)^n frac(1, x + n - s) + psi \( x \) thin . $
  将最后一行中的求和指标改为 $k = n - s$，即得 (4.30)。

+ 考虑差 $psi \( x + n \) - psi \( 1 + n \)$。利用
  (4.30)，我们可以将其改写为
  $ psi \( x + n \) - psi \( 1 + n \) = sum_(k = 0)^(n - 1) (frac(1, x + k) - frac(1, 1 + k)) + psi \( x \) + gamma_(upright("E")) thin \, $
  其中我们回忆 $psi \( 1 \) = - gamma_(upright("E"))$。为了研究极限
  $n arrow.r oo$，我们使用斯特林公式~(4.32)，它给出 $psi \( x \)$
  的如下近似，
  $ psi \( 1 + x \) = frac(1, 2 x) + log \( x \) + cal(O) (1 / x^2) thin . $
  由此可得
  $ lim_(n arrow.r oo) [psi \( x + n \) - psi \( 1 + n \)] = 0 thin . $
  对 (5.286) 两边取极限 $n arrow.r oo$ 得到 (4.31)。

+ 双伽马函数的级数表示~(4.31) 允许我们计算泰勒展开~(4.28) 中的高阶导数，
  $ frac(upright(d)^n, upright(d) x^n) log Gamma \( 1 + x \) #scale(x: 240%, y: 240%)[\|]_(x = 0) & = frac(upright(d)^(n - 1), upright(d) x^(n - 1)) psi \( 1 + x \) #scale(x: 240%, y: 240%)[\|]_(x = 0)\ & = \( - 1 \)^n thin \( n - 1 \) ! thin sum_(k = 0)^oo frac(1, \( 1 + k \)^n) thin \, $
  其中 $n gt.eq 2$。 通过将求和指标改为
  $k' = k + 1$，我们在最后一行识别出 (4.26) 中给出的黎曼 zeta 常数
  $zeta_n$ 的定义。将 (5.289) 代入 (4.28) 并最终化简，得到 (4.24)。
]

#heading(level: 2, numbering: none)[习题 4.4：二维有限气泡积分]
我们从 (4.34) 中的费曼参数化出发。我们取 $D = 2$，固定
$upright("GL") \( 1 \)$ 自由度使得 $alpha_1 + alpha_2 = 1$，并将
$upright(i) 0$ 处方吸收到 $s$ 的一个小正虚部中。我们得到
$ F_2 #scale(x: 120%, y: 120%)[\(] s \, m^2 \; D = 2 #scale(x: 120%, y: 120%)[\)] = integral_0^1 frac(upright(d) alpha_1, - s thin alpha_1 \( 1 - alpha_1 \) + m^2) thin . $
为了完成积分，我们对分母进行因式分解，并将被积函数按 $alpha_1$
分解为部分分式：
$ F_2 #scale(x: 120%, y: 120%)[\(] s \, m^2 \; D = 2 #scale(x: 120%, y: 120%)[\)] = frac(1, s thin \( alpha_1^(+) - alpha_1^(-) \)) integral_0^1 upright(d) alpha_1 (frac(1, alpha_1 - alpha_1^(+)) - frac(1, alpha_1 - alpha_1^(-))) thin \, $
其中
$ alpha_1^plus.minus = 1 / 2 (1 plus.minus sqrt(Delta)) thin \, #h(2em) Delta = 1 - 4 thin m^2 / s thin . $
当 $s < 0$ 且 $m^2 > 0$ 时，有 $alpha_1^(+) > 1$ 且
$alpha_1^(-) < 0$。此时积分给出
$ F_2 #scale(x: 120%, y: 120%)[\(] s \, m^2 \; D = 2 #scale(x: 120%, y: 120%)[\)] = frac(1, s thin sqrt(Delta)) log [frac(alpha_1^(-) \( alpha_1^(+) - 1 \), alpha_1^(+) \( alpha_1^(-) - 1 \))] thin . $
我们可以通过变量替换到 $s$ 和 $x$ 来化简该表达式，即
$ m^2 = - s frac(x, \( 1 - x \)^2) thin \, $ 其中
$0 < x < 1$。事实上，判别式 $Delta$ 成为一个完全平方，而 $sqrt(Delta)$
成为一个有理函数。平方根的分支选择是任意的。我们选择
$ sqrt(Delta) = frac(1 + x, 1 - x) thin \, $ 它在
$0 < x < 1$ 时为正。于是方程~(5.293) 化简为
$ F_2 #scale(x: 120%, y: 120%)[\(] s \, m^2 \; D = 2 #scale(x: 120%, y: 120%)[\)] = 2 / s frac(1 - x, 1 + x) log \( x \) thin . $

方程~(5.296)
非常简单，但隐藏了一个对称性性质。我们前面说过，$sqrt(Delta)$
的分支选择是任意的。换言之，$F_2$ 必须在
$sqrt(Delta) arrow.r - sqrt(Delta)$ 下不变。让我们计算 $x$
在该变换下的变化。解 (5.294) 关于 $x$ 得到两个解。我们选择满足 $s < 0$
且 $m^2 > 0$ 时 $0 < x < 1$ 的那个解，它与 (5.295) 相容：
$ x = 1 - 1 / 2 s / m^2 (1 - sqrt(Delta)) thin . $ 然后可以验证
$1 \/ x = x #scale(x: 120%, y: 120%)[\|]_(sqrt(Delta) arrow.r - sqrt(Delta))$。
因此，当改变 $sqrt(Delta)$ 的符号时，(5.296)
中的对数及其系数都获得一个因子 $- 1$，从而 $F_2$
确实不变。这一性质在涉及平方根的费曼积分中非常常见。使其显现的一个特别方便的方法，是将对数的宗量改写为如下形式
$ log (frac(sqrt(Delta) - a, sqrt(Delta) + a)) thin \, $ 其中 $a$
是某个有理函数。在三角形情形下，量纲分析告诉我们 $a$
必须是常数。事实上，取 $a = 1$ 时可以验证我们恢复 $log \( x \)$。
因此，二维气泡积分的最终表达式为
$ F_2 #scale(x: 120%, y: 120%)[\(] s \, m^2 \; D = 2 #scale(x: 120%, y: 120%)[\)] = frac(2, s thin sqrt(Delta)) log (frac(sqrt(Delta) - 1, sqrt(Delta) + 1)) thin . $

#heading(level: 2, numbering: none)[习题 4.5：伽玛函数的洛朗展开]
#block[
#set enum(numbering: "a)", start: 1)
+ 由于 $Gamma \( z \)$ 在 $z = 0$
  处有一个单极点，$Gamma \( z + 1 \) = z Gamma \( z \)$ 在 $z = 0$
  附近存在泰勒展开，
  $ Gamma \( z + 1 \) = 1 - z thin gamma_(upright(E)) + z^2 / 2 Gamma'' \( 1 \) + cal(O) #scale(x: 120%, y: 120%)[\(] z^3 #scale(x: 120%, y: 120%)[\)] thin . $
  为了求出 $Gamma \( z \)$ 的二阶导数，我们通过 (4.29)
  将其与双伽玛函数联系起来。于是有
  $ Gamma'' \( 1 \) = psi' \( 1 \) + gamma_(upright(E))^2 thin . $
  最后，利用双伽玛函数的级数表示~(4.31) 可以求出 $psi' \( 1 \)$，得到
  $ psi' \( 1 \) = sum_(k = 0)^oo frac(1, \( k + 1 \)^2) = zeta_2 thin . $
  将式~(5.302) 和~(5.301) 代入 (5.300)，并将等式两边同除以
  $z$，即得到所需的洛朗展开~(4.40)。

+ 为了利用上一部分中算得的 $z = 0$
  附近的洛朗展开，我们迭代地应用递推关系~(4.23)，直到得到
  $ Gamma \( z \) = frac(Gamma \( z + n \), z \( z + 1 \) dots.h \( z + n - 1 \)) thin . $
  于是，$Gamma \( z + n \)$ 在 $z = - n$ 附近的洛朗展开可由 (4.40) 将
  $z$ 替换为 $z + n$ 得到。 其余因子在 $z = - n$
  处是正则的，它们的泰勒展开用调和数~(4.42) 表示为
  $ product_(k = 0)^(n - 1) frac(1, z + k) = frac(\( - 1 \)^n, n !) [1 + \( z + n \) thin H_n + frac(\( z + n \)^2, 2) (H_(n \, 2) + H_n^2) + cal(O) (\( z + n \)^3)] thin . $
  将 (4.40) 中作替换 $z arrow.r z + n$ 后的结果以及 (5.304) 代入
  (5.303)，并展开到 $\( z + n \)$ 的相应阶次，即得 (4.41)。
]

#heading(level: 2, numbering: none)[习题
4.6：用梅林--巴恩斯参数化表示的无质量单圈盒积分]
我们首先把 (4.50) 中的函数 $B$ 改写为
$ B = - frac(2 thin epsilon.alt, t^2) thin B^(\( 1 \)) + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^2 #scale(x: 120%, y: 120%)[\)] thin \, $
其中
$ B^(\( 1 \)) = integral_(upright(R e) \( z \) = c') frac(upright(d) z, 2 pi upright(i)) thin x^(- z) thin Gamma \( - z \)^3 thin frac(Gamma \( 1 + z \)^3, 1 + z) thin . $
相对于 (4.50)，我们对递推关系~(4.23) 使用了两次------分别取
$n = - 1 - z$ 与 $n = 1 + z$------从而简化了表达式。$B^(\( 1 \))$
的极点结构绘于图~5.2 中。由该图可见 $- 1 < c' < 0$。例如，我们可以取
$c' = - 1 \/ 2$。

#fig-box("5.2", "/figures/chextra_solutions_02.pdf", [方程 (5.307) 中 $Gamma$ 函数的极点结构，以及积分路径（虚线）。])

为了执行积分，我们在无穷远处闭合围道。假设
$x > 1$，我们把围道向右闭合，如图~5.2
所示。无穷远处半圆的贡献消失，于是积分由下式给出
$ B^(\( 1 \)) = - sum_(n = 0)^oo upright("Res") [x^(- z) thin Gamma \( - z \)^3 thin frac(Gamma \( 1 + z \)^3, 1 + z) \, thin z = n] thin . $
负号来自回路的顺时针方向。为了计算留数，我们利用习题~4.5
中算得的洛朗展开。因子 $Gamma \( - z \)^3$ 导致在
$z = n$（$n = 0 \, 1 \, dots.h$）处出现三阶极点，因此我们需要把所有涉及的函数在
$z = n$ 附近展开到三阶。通过在 (4.41) 中作替换 $z arrow.r - z$，我们得到
$Gamma \( - z \)$ 在 $z = n$ 附近的洛朗展开，
$ Gamma \( - z \) = frac(\( - 1 \)^n, n !) {frac(- 1, z - n) + H_n - gamma_(upright(E)) - frac(z - n, 2) [(H_n - gamma_(upright(E)))^2 + zeta_2 + H_(n \, 2)]} + dots.h thin . $
为了计算 $Gamma \( 1 + z \)$ 的泰勒展开，我们借助在习题~4.3
中关于双伽玛函数所得到的结果。其一阶导数为
$ frac(upright(d), upright(d) z) Gamma \( 1 + z \) #scale(x: 240%, y: 240%)[\|]_(z = n) = Gamma \( 1 + n \) thin psi \( 1 + n \) = n ! thin \( H_n - gamma_(upright("E")) \) thin \, $
这里我们使用了递推关系~(4.30)。我们回顾 (4.42)
中调和数的定义。对于二阶导数，我们再次利用 (4.30) 写出
$psi' \( 1 + n \) = psi' \( 1 \) - H_(n \, 2)$，并利用 (4.31) 求出
$psi' \( 1 \) = zeta_2$。于是我们得到
#equnnum[$ frac(upright(d)^2, upright(d) z^2) Gamma \( 1 + z \) #scale(x: 240%, y: 240%)[\|]_(z = n) = n ! thin #scale(x: 120%, y: 120%)[\[] psi \( 1 + n \)^2 + psi' \( 1 + n \) #scale(x: 120%, y: 120%)[\]] $]
$ = n ! thin #scale(x: 120%, y: 120%)[\[] \( H_n - gamma_(upright("E")) \)^2 + zeta_2 - H_(n \, 2) #scale(x: 120%, y: 120%)[\]] thin . $
把以上各式合起来便给出 $Gamma \( 1 + z \)$ 在 $z = n$ 附近的泰勒展开：
$ Gamma \( 1 + z \) = n ! {1 + \( z - n \) #scale(x: 120%, y: 120%)[\(] H_n - gamma_(upright("E")) #scale(x: 120%, y: 120%)[\)] + frac(\( z - n \)^2, 2) #scale(x: 120%, y: 120%)[\[] \( H_n - gamma_(upright("E")) \)^2 + zeta_2 - H_(n \, 2) #scale(x: 120%, y: 120%)[\]] + dots.h} thin . $
细心的读者或许会注意到，$Gamma \( 1 + z \) Gamma \( - z \)$
的展开要简单得多：
$ Gamma \( - z \) thin Gamma \( 1 + z \) = - \( - 1 \)^n thin #scale(x: 240%, y: 240%)[\[] frac(1, z - n) + zeta_2 thin \( z - n \) #scale(x: 240%, y: 240%)[\]] + cal(O) #scale(x: 120%, y: 120%)[\(] \( z - n \)^2 #scale(x: 120%, y: 120%)[\)] thin . $
我们本可以通过欧拉反射公式直接得到这一结果，
$ Gamma \( - z \) thin Gamma \( 1 + z \) = - frac(pi, sin \( pi z \)) thin . $
(5.306) 中其余函数的泰勒展开是直接的。把它们代入 (5.307) 并取留数，得到
$ B^(\( 1 \)) = sum_(n = 0)^oo frac(\( - x \)^(- n), \( 1 + n \)^3) + log \( x \) sum_(n = 0)^oo frac(\( - x \)^(- n), \( 1 + n \)^2) + 1 / 2 #scale(x: 120%, y: 120%)[\(] pi^2 + log^2 \( x \) #scale(x: 120%, y: 120%)[\)] sum_(n = 0)^oo frac(\( - x \)^(- n), 1 + n) thin . $
这些级数可以借助多重对数的定义~(4.56) 求和：
$ sum_(n = 0)^oo frac(\( - x \)^(- n), \( 1 + n \)^k) = - x thin upright(L i)_k (- 1 / x) thin \, $
其中 $k = 1 \, 2 \, dots.h$ 且 $x > 1$。把它代入 (5.314)，再把后者代入
(5.305)，便给出 $B$ 的最终表达式：
$ B = frac(2 thin epsilon.alt, s thin t) thin #scale(x: 240%, y: 240%)[\[] upright(L i)_3 (- 1 / x) + log \( x \) thin upright(L i)_2 (- 1 / x) - 1 / 2 #scale(x: 120%, y: 120%)[\(] pi^2 + log^2 \( x \) #scale(x: 120%, y: 120%)[\)] log (1 + 1 / x) #scale(x: 240%, y: 240%)[\]] + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^2 #scale(x: 120%, y: 120%)[\)] thin . $
(4.55) 中无质量单圈盒积分 $F_4$ 的表达式，是通过从 (5.316) 中的 $B$
里减去 (4.49) 中留数 $A$ 的洛朗展开而得到的。

#heading(level: 2, numbering: none)[习题 4.7：不连续性]
#block[
#set enum(numbering: "a)", start: 1)
+ 复变量
  $z = \| z \| upright("e")^(upright(i) thin upright("arg") \( z \))$
  的对数定义为
  $ log \( z \) = log \| z \| + upright(i) thin upright("arg") \( z \) thin \, $
  其中 $\| z \|$ 是 $z$ 的绝对值，而 $z$
  的辐角（$upright("arg") \( z \)$）是从正实轴逆时针到连接 $z$
  与原点的直线的角度。$log \| z \|$ 是 $z$ 的连续函数，因此
  $log \( z \)$ 的不连续性来自 $upright("arg") \( z \)$。当 $z$
  从上方（下方）接近负实轴时，$upright("arg") \( z \)$ 趋于
  $pi$（$- pi$）。换言之，我们有
  $ lim_(eta arrow.r 0^(+)) upright("arg") \( x plus.minus upright(i) eta \) = plus.minus pi thin Theta \( - x \) thin \, $
  对 $x in bb(R)$。 因此，对数在实轴上的不连续性由下式给出
  $ upright("Disc")_x [log \( x \)] & = lim_(eta arrow.r 0^(+)) upright(i) [upright("arg") \( x + upright(i) eta \) - upright("arg") \( x - upright(i) eta \)]\ & = 2 upright(i) pi thin Theta \( - x \) thin . $

+ 为方便起见，我们在此重写恒等式~(4.67)：
  $ upright(L i)_2 \( x \) = - upright(L i)_2 \( 1 - x \) - log \( 1 - x \) log \( x \) + zeta_2 thin . $
  该方程在 $0 < x < 1$ 时有定义。 然而，若聚焦于右端，我们看到除
  $log \( 1 - x \)$ 外，所有函数在 $x > 0$ 时都有定义。
  因此，我们可以利用 (5.320)，将 $upright(L i)_2 \( x \)$ 到 $x > 1$
  的解析延拓约化为 $log \( 1 - x \)$ 的解析延拓。对 $x > 1$，我们有
  $ upright(L i)_2 \( x + upright(i) eta \) - upright(L i)_2 \( x - upright(i) eta \) = log \( x \) [log \( 1 - x + upright(i) eta \) - log \( 1 - x - upright(i) eta \)] + cal(O) \( eta \) thin . $
  因此，二重对数的不连续性由对数的不连续性给出，即
  #equnnum[$ upright("Disc")_x [upright(L i)_2 \( x \)] = log \( x \) thin upright("Disc")_x [log \( 1 - x \)] $]
  $ = 2 pi upright(i) thin log \( x \) thin Theta \( x - 1 \) thin . $

]

#heading(level: 2, numbering: none)[习题 4.8：超越函数的符号]
我们利用符号的递归定义~(4.98)。 $log \( x \) log \( 1 - x \)$ 的微分为
$ upright(d) [log \( x \) log \( 1 - x \)] = log \( 1 - x \) thin upright(d) log \( x \) + log \( x \) thin upright(d) log \( 1 - x \) thin . $
由 (4.98) 可得
$ cal(S) #scale(x: 120%, y: 120%)[\(] log \( x \) log \( 1 - x \) #scale(x: 120%, y: 120%)[\)] = \[ S \( log \( 1 - x \) \) \, x \] + \[ S \( log \( x \) \) \, 1 - x \] thin . $
由于我们已经知道 $S \( log a \) = \[ a \]$（(4.99)），最终结果为
$ cal(S) #scale(x: 120%, y: 120%)[\(] log \( x \) log \( 1 - x \) #scale(x: 120%, y: 120%)[\)] = \[ x \, 1 - x \] + \[ 1 - x \, x \] thin . $

另一方面，也可以将乘积中的每个函数替换为其符号，
$ cal(S) #scale(x: 120%, y: 120%)[\(] log \( x \) log \( 1 - x \) #scale(x: 120%, y: 120%)[\)] = \[ x \] times \[ 1 - x \] thin . $
比较 (5.325) 与 (5.326)，可见
$ \[ x \] times \[ 1 - x \] = \[ x \, 1 - x \] + \[ 1 - x \, x \] thin . $
这是符号的一个非常重要的性质，称为 。它使我们能够将权为 $n_1$ 和 $n_2$
的两个符号的乘积表示为权为 $n_1 + n_2$
的符号的线性组合。例如，在权为三时，有
$ \[ a \] times \[ b \, c \] = \[ a \, b \, c \] + \[ b \, a \, c \] + \[ b \, c \, a \] thin . $
感兴趣的读者可参见文献~\[1\]。

#heading(level: 2, numbering: none)[习题 4.9：符号基与权二恒等式]
a)
符号方法将寻找特殊函数之间关系的问题转化为一个线性代数问题。第一步是把
(4.106) 中的符号与 (4.107) 中的函数放入两个向量中：
$ arrow(b) = #scale(x: 120%, y: 120%)[\(] \[ x \, x \] \, \[ x \, 1 - x \] \, \[ 1 - x \, x \] \, \[ 1 - x \, 1 - x \] #scale(x: 120%, y: 120%)[\)]^top thin \, $
$ arrow(g) = #scale(x: 120%, y: 120%)[\(] log^2 \( x \) \, log^2 \( 1 - x \) \, log \( x \) log \( 1 - x \) \, upright(L i)_2 \( 1 - x \) #scale(x: 120%, y: 120%)[\)]^top thin . $
$arrow(b)$ 的元素构成了字母表 ${ x \, 1 - x }$
中所有权二符号的一组基。于是我们可以用基 $arrow(b)$ 来表示 $arrow(g)$
的符号，即
$ cal(S) \( arrow(g) \) = vec(2 thin \[ x \, x \], 2 thin \[ 1 - x \, 1 - x \], + \[ 1 - x \, x \], - \[ x \, 1 - x \], ) = M dot.op arrow(b) thin \, #h(2em) upright("其中") quad M = mat(delim: "(", 2, 0, 0, 0; 0, 0, 0, 2; 0, 1, 1, 0; 0, - 1, 0, 0; #none) thin . $
由于矩阵 $M$ 的行列式非零，我们可以对其求逆，从而用 $arrow(g)$
中各函数的符号来表示权二符号基 $arrow(b)$，
$ arrow(b) = M^(- 1) dot.op cal(S) \( arrow(g) \) thin \, #h(2em) upright("其中") quad M^(- 1) = mat(delim: "(", 1 / 2, 0, 0, 0; 0, 0, 0, - 1; 0, 0, 1, 1; 0, 1 / 2, 0, 0; #none) thin . $
因此，$arrow(g)$ 也是字母表 ${ x \, 1 - x }$ 中权二符号的一组基。
 b) 让我们从 $upright(L i)_2 (x \/ \( x - 1 \))$ 出发。利用
(4.96)，其符号由
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x, x - 1)) #scale(x: 240%, y: 240%)[\]] = - [1 - frac(x, x - 1) \, frac(x, x - 1)] thin . $
给出。性质~(4.100) 允许我们将后式用字母 ${ x \, 1 - x }$ 表示：
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x, x - 1)) #scale(x: 240%, y: 240%)[\]] = \[ 1 - x \, x \] - \[ 1 - x \, 1 - x \] thin . $
然后，我们可以将 $upright(L i)_2 \( x \/ \( x - 1 \) \)$ 的符号用基
$arrow(b)$ 表示：
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x, x - 1)) #scale(x: 240%, y: 240%)[\]] = \( 0 \, 0 \, 1 \, - 1 \) dot.op arrow(b) thin . $
从这个意义上说，$upright(L i)_2 \( x \/ \( x - 1 \) \)$ "存在于"由
(4.106) 张成的空间中。 我们对 (4.108) 中的其他双对数做同样处理：
$ cal(S) #scale(x: 120%, y: 120%)[\[] upright(L i)_2 \( x \) #scale(x: 120%, y: 120%)[\]] = - \[ 1 - x \, x \] = \( 0 \, 0 \, - 1 \, 0 \) dot.op arrow(b) thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (1 / x) #scale(x: 240%, y: 240%)[\]] = \[ 1 - x \, x \] - \[ x \, x \] = \( - 1 \, 0 \, 1 \, 0 \) dot.op arrow(b) thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(1, 1 - x)) #scale(x: 240%, y: 240%)[\]] = - \[ 1 - x \, 1 - x \] + \[ x \, 1 - x \] = \( 0 \, 1 \, 0 \, - 1 \) dot.op arrow(b) thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x - 1, x)) #scale(x: 240%, y: 240%)[\]] = \[ x \, 1 - x \] - \[ x \, x \] = \( - 1 \, 1 \, 0 \, 0 \) dot.op arrow(b) thin . $

c) 将 (4.108) 中双对数的符号用基 $arrow(b)$ 展开后，我们可以像 (5.332)
那样，将基从 $arrow(b)$ 变为 $cal(S) \( arrow(g) \)$。例如，我们有
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x, x - 1)) #scale(x: 240%, y: 240%)[\]] & = \( 0 \, 0 \, 1 \, - 1 \) dot.op M^(- 1) dot.op S \( arrow(g) \)\ & = cal(S) #scale(x: 240%, y: 240%)[\[] - 1 / 2 log^2 \( 1 - x \) + log \( x \) log \( 1 - x \) + upright(L i)_2 \( 1 - x \) #scale(x: 240%, y: 240%)[\]] thin . $
对 (4.108) 中的其他双对数做同样处理后，得到如下恒等式：
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 \( x \) + upright(L i)_2 \( 1 - x \) + log \( x \) log \( 1 - x \) #scale(x: 240%, y: 240%)[\]] = 0 thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (1 / x) - upright(L i)_2 \( 1 - x \) - log \( x \) log \( 1 - x \) + 1 / 2 log^2 \( x \) #scale(x: 240%, y: 240%)[\]] = 0 thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(1, 1 - x)) + upright(L i)_2 \( 1 - x \) + 1 / 2 log^2 \( 1 - x \) #scale(x: 240%, y: 240%)[\]] = 0 thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(x - 1, x)) + upright(L i)_2 \( 1 - x \) + 1 / 2 log^2 \( x \) #scale(x: 240%, y: 240%)[\]] = 0 thin . $
那些由符号遗漏的项，可以按照 (4.92) 中的做法进行修正。


#heading(level: 2, numbering: none)[练习 4.10：利用符号简化函数]
我们计算(4.109)中 $f_1 \( u \, v \)$ 的符号。一般策略如下：
我们利用(4.96)中关于二重对数的法则；接着，把所有字母放入公共分母并进行因式分解；最后，利用符号性质~(4.100)展开符号，直到所有字母都是不可约因子。
这给出
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(1 - v, u)) #scale(x: 240%, y: 240%)[\]] = \[ u + v - 1 \, u \] - \[ u + v - 1 \, 1 - v \] + \[ u \, 1 - v \] - \[ u \, u \] thin \, $
$ cal(S) #scale(x: 240%, y: 240%)[\[] upright(L i)_2 (frac(\( 1 - u \) \( 1 - v \), u v)) #scale(x: 240%, y: 240%)[\]] = med & #scale(x: 120%, y: 120%)[\(] \[ u + v - 1 \, u \] - \[ u + v - 1 \, 1 - u \] + \[ u \, 1 - u \]\ & + \[ u \, 1 - v \] - \[ u \, u \] - \[ u \, v \] #scale(x: 120%, y: 120%)[\)] + #scale(x: 120%, y: 120%)[\(] u arrow.l.r v #scale(x: 120%, y: 120%)[\)] thin . $
将 $u arrow.l.r v$
交换后得到$upright(L i)_2 \( \( 1 - u \) \/ v \)$，其符号也随之得到。$pi^2 \/ 6$
的符号为零。 将上述结果合并可得
$ cal(S) #scale(x: 120%, y: 120%)[\[] f_1 \( u \, v \) #scale(x: 120%, y: 120%)[\]] = \[ u \, 1 - u \] + \[ v \, 1 - v \] - \[ u \, v \] - \[ v \, u \] thin \, $
如所述。注意，在 $f_1 \( u \, v \)$
的表达式（见(4.109)）的各项求和式中，字母 $u + v - 1$
被消去。换句话说，$u + v = 1$ 是 (4.109) 中 $f_1 \( u \, v \)$
表达式各项的支点，但不是 $f_1 \( u \, v \)$ 的支点。

在(5.347)的右侧，我们在 $\[ u \, 1 - u \]$（$\[ v \, 1 - v \]$）中认出
$- upright(L i)_2 \( u \)$（$- upright(L i)_2 \( v \)$）的符号，在
$\[ u \, v \] + \[ v \, u \]$ 中认出 $log u log v$
的符号（参见练习~4.8）。 因此，$f_1 \( u \, v \)$
的一个替代且更简洁的表达式可表示为
$ cal(S) #scale(x: 120%, y: 120%)[\[] f_1 \( u \, v \) #scale(x: 120%, y: 120%)[\]] = cal(S) #scale(x: 120%, y: 120%)[\[] - upright(L i)_2 \( u \) - upright(L i)_2 \( v \) - log u log v #scale(x: 120%, y: 120%)[\]] thin \, $
该表达式在符号层面上与(4.112)中 $f_2 \( u \, v \)$ 的表达式一致。

#heading(level: 2, numbering: none)[Exercise 4.11: 无质量的二圈 kite
积分]
我们定义该积分族为
$ G_(a_1 \, a_2 \, a_3 \, a_4 \, a_5)^(upright("kite")) := integral frac(upright(d)^D k_1, upright(i) pi^(D \/ 2)) frac(upright(d)^D k_2, upright(i) pi^(D \/ 2)) frac(1, D_1^(a_1) D_2^(a_2) D_3^(a_3) D_4^(a_4) D_5^(a_5)) thin \, $
其中逆传播子 $D_i$ 由以下公式给出#footnote[在~4 章中，我们将逆传播子写作
$D_a = - \( k - q_a \)^2 + m_a^2 - upright(i) 0$，这对于圈积分来说是很自然的（见~4.2.1），与
$D_a = + \( k - q_a \)^2 - m_a^2 + upright(i) 0$ 相反。我们在~3
章中使用了后者，因为它对幺正性方法更为方便。]
$ D_1 = - k_1^2 thin \, & D_2 = - \( k_1 - p \)^2 thin \, quad quad & D_3 = - k_2^2 thin \,\ D_4 = - \( k_2 + p \)^2 thin \, quad quad & D_5 = - \( k_1 + k_2 \)^2 thin . & \ $ 此处省略了费曼的 $upright(i) 0$
规定，因为它在此处不起作用。所求积分是
$ F_(upright("kite")) #scale(x: 120%, y: 120%)[\(] s \; D #scale(x: 120%, y: 120%)[\)] = G_(1 \, 1 \, 1 \, 1 \, 1)^(upright("kite")) thin . $
带有循环动量 $k_2$ 的三点子积分的 IBP 关系由以下公式给出
$ integral frac(upright(d)^D k_1, upright(i) pi^(D \/ 2)) frac(upright(d)^D k_2, upright(i) pi^(D \/ 2)) frac(partial, partial k_2^mu) frac(q^mu, D_1 D_2 D_3 D_4 D_5) = 0 thin \, $
对于任意动量 $q$
均成立。对上式求导后，我们将标量积用逆传播子------即该积分族（5.342）的积分------来表达，这可以通过（5.343）的方程组求逆来实现（例如
$k_1 dot.op p = \( D_2 - D_1 + s \) \/ 2$）。 $q$
有三个独立的选取方式：分别为 $k_1$、$k_2$ 和
$p$。我们需要寻找这些量的线性组合，使得得到的 IBP 关系仅包含
$F_(upright("kite"))$ 和泡泡型积分。取 $q = k_1 + k_2$ 可得
$ \( D - 4 \) thin G_(1 \, 1 \, 1 \, 1 \, 1)^(upright("kite")) - G_(1 \, 1 \, 1 \, 2 \, 0)^(upright("kite")) - G_(1 \, 1 \, 2 \, 1 \, 0)^(upright("kite")) + G_(0 \, 1 \, 2 \, 1 \, 1)^(upright("kite")) + G_(1 \, 0 \, 1 \, 2 \, 1)^(upright("kite")) = 0 thin . $
图的对称性表明，
$ G_(1 \, 1 \, 1 \, 2 \, 0)^(upright("kite")) = G_(1 \, 1 \, 2 \, 1 \, 0)^(upright("kite")) thin \, #h(2em) quad G_(1 \, 0 \, 1 \, 2 \, 1)^(upright("kite")) = G_(0 \, 1 \, 2 \, 1 \, 1)^(upright("kite")) thin . $
$G_(1 \, 1 \, 2 \, 1 \, 0)^(upright("kite"))$
是若干泡泡积分之积。利用（4.16）处理后者，可得
$ G_(1 \, 1 \, 2 \, 1 \, 0)^(upright("kite")) = B \( 1 \, 1 \) thin B \( 1 \, 2 \) thin \( - s \)^(D - 5) thin . $
而 $G_(0 \, 1 \, 2 \, 1 \, 1)^(upright("kite"))$
包含一个泡泡子积分。通过迭代使用（4.16），我们得到
$ G_(0 \, 1 \, 2 \, 1 \, 1)^(upright("kite")) & = med \ & = B \( 1 \, 1 \) times \ & = B \( 1 \, 1 \) thin B (3 - D / 2 \, 2) thin \( - s \)^(D - 5) thin \, $
其中图形中传播子旁边的数字代表其指数。 将上述结果合并起来，可得
$ G_(1 \, 1 \, 1 \, 1 \, 1)^(upright("kite")) = frac(2, D - 4) thin B \( 1 \, 1 \) [B \( 1 \, 2 \) - B (3 - D / 2 \, 2)] \( - s \)^(D - 5) thin \, $
该结果可通过（4.17）用伽马函数表示。令
$D = 4 - 2 epsilon.alt$，并在（4.24）的基础上将 $Gamma$ 函数在
$epsilon.alt = 0$ 附近展开，最终得到（4.130）。

 

#heading(level: 2, numbering: none)[Exercise 4.13:
”$upright(d) log$”形式的质量气泡被积函数，其中 $D = 2$]
我们从（4.170）第一行中的被积函数 $omega_(1 \, 1)$ 出发。我们使用参数化
$k = beta_1 p_1 + beta_2 p_2$，其中
$p = p_1 + p_2$，$p_1^2 = p_2^2 = 0$，且 $2 thin p_1 dot.op p_2 = s$。
我们将积分变量由 $k$ 改为 $beta_1$ 和 $beta_2$。 传播子由如下给定
$  & - k^2 + m^2 = - s thin #scale(x: 120%, y: 120%)[\(] beta_1 beta_2 - x #scale(x: 120%, y: 120%)[\)] thin \,\ & - \( k + p \)^2 + m^2 = - s thin #scale(x: 120%, y: 120%)[\[] \( 1 + beta_1 \) \( 1 + beta_2 \) - x #scale(x: 120%, y: 120%)[\]] thin \, $
其中我们引入了记号 $x = m^2 \/ s$。 雅可比因子是 $s$
的函数，由量纲分析可知
$J prop s$。这里的常数前置因子不重要。#footnote[关于如何计算雅可比因子，可参见练习~4.14的解。]
此时被积函数变为
$ omega_(1 \, 1) prop 1 / s thin frac(upright(d) beta_1 upright(d) beta_2, \( beta_1 beta_2 - x \) #scale(x: 120%, y: 120%)[\[] \( 1 + beta_1 \) \( 1 + beta_2 \) - x #scale(x: 120%, y: 120%)[\]]) thin . $
我们的目标是把 $omega_(1 \, 1)$ 改写为
”$upright(d) log$”形式。首先，我们关于 $beta_2$ 对 $omega_(1 \, 1)$
进行部分分式分解：
$ s thin omega_(1 \, 1) prop frac(upright(d) beta_1, beta_1^2 + beta_1 + x) thin frac(upright(d) beta_2, beta_2 - x \/ beta_1) - frac(upright(d) beta_1, beta_1^2 + beta_1 + x) thin frac(upright(d) beta_2, beta_2 + 1 - x \/ \( 1 + beta_1 \)) thin . $
然后，我们将所有依赖于 $beta_2$ 的因子移到 $upright(d) log$ 因子中，得到
$ s thin omega_(1 \, 1) & prop frac(upright(d) beta_1, beta_1^2 + beta_1 + x) thin upright(d) log (beta_2 - x / beta_1) - frac(upright(d) beta_1, beta_1^2 + beta_1 + x) thin upright(d) log (1 + beta_2 - frac(x, 1 + beta_1))\ & prop frac(upright(d) beta_1, beta_1^2 + beta_1 + x) thin upright(d) log (frac(beta_1 beta_2 - x, \( 1 + beta_1 \) \( 1 + beta_2 \) - x)) thin . $
为了同样地处理 $beta_1$，我们需要对分母中的多项式进行因式分解：
$ beta_1^2 + beta_1 + x = #scale(x: 120%, y: 120%)[\(] beta_1 - beta_1^(+) #scale(x: 120%, y: 120%)[\)] #scale(x: 120%, y: 120%)[\(] beta_1 - beta_1^(-) #scale(x: 120%, y: 120%)[\)] thin \, #h(2em) beta_1^plus.minus = 1 / 2 #scale(x: 180%, y: 180%)[\(] - 1 plus.minus sqrt(1 - 4 x) #scale(x: 180%, y: 180%)[\)] thin . $
关于 $beta_1$ 进行部分分式分解，并将所有依赖于 $beta_1$ 的因子改写为
$upright(d) log$ 形式，得到
$ omega_(1 \, 1) prop frac(1, s thin sqrt(1 - 4 x)) thin upright(d) log (frac(beta_1 - beta_1^(+), beta_1 - beta_1^(-))) thin upright(d) log (frac(beta_1 beta_2 - x, \( 1 + beta_1 \) \( 1 + beta_2 \) - x)) thin . $
注意，$upright(d) log$ 形式的表达具有很大的灵活性。例如，我们可能从关于
$beta_1$
的部分分式分解出发，从而得到一个不同------但等价的------表达式。尽管
$upright(d) log$ 形式的表达可能有所变化，但所有奇异性始终明确地为
$upright(d) x \/ x$
类型，且主导奇异性保持不变（至多相差一个无关的符号）。

 

我们现在考虑 (4.170) 中的动量空间 $upright(d) log$ 形式，即
$ omega_(1 \, 1) prop frac(1, s thin sqrt(1 - 4 x)) thin upright(d) log \( tau_1 \) thin upright(d) log \( tau_2 \) thin \, $
其中
$ tau_1 = frac(- k^2 + m^2, \( k - k_plus.minus \)^2) thin \, #h(2em) #h(2em) tau_2 = frac(- \( k + p \)^2 + m^2, \( k - k_plus.minus \)^2) thin . $
我们将后一式改写为 $beta_1$ 和 $beta_2$ 的形式，并验证其与 (5.359)
一致。 我们回顾
$upright(d) = upright(d) beta_1 thin partial_(beta_1) + upright(d) beta_2 thin partial_(beta_2)$，且
$upright(d) beta_2 thin upright(d) beta_1 = - upright(d) beta_1 thin upright(d) beta_2$，由此可推出
$ upright(d) log \( tau_1 \) thin upright(d) log \( tau_2 \) = (frac(partial tau_1, partial beta_1) frac(partial tau_2, partial beta_2) - frac(partial tau_1, partial beta_2) frac(partial tau_2, partial beta_1)) frac(upright(d) beta_1 thin upright(d) beta_2, tau_1 thin tau_2) thin . $
在 (5.365) 中，$k_plus.minus$ 表示切割方程的两个解之一。 我们取
$k_(+) = beta_1^(+) thin p_1 + beta_2^(+) thin p_2$，其中 $beta_1^(+)$
由 (5.362) 给出，且 $beta_2^(+) = x \/ beta_1^(+)$。此时我们有
$ \( k - k_(+) \)^2 = s / 2 thin #scale(x: 180%, y: 180%)[\[] 2 x + beta_1 + beta_2 + 2 beta_1 beta_2 + \( beta_1 - beta_2 \) sqrt(1 - 4 x) #scale(x: 180%, y: 180%)[\]] thin . $
将 eqs.~(5.367) 和~(5.358) 代入 (5.365)，再将后者代入
(5.366)。对结果进行化简（可能借助计算机代数系统）后得到
$ frac(1, s thin sqrt(1 - 4 x)) thin upright(d) log \( tau_1 \) thin upright(d) log \( tau_2 \) = 1 / s thin frac(upright(d) beta_1 thin upright(d) beta_2, \( beta_1 beta_2 - x \) #scale(x: 120%, y: 120%)[\[] \( 1 + beta_1 \) \( 1 + beta_2 \) - x #scale(x: 120%, y: 120%)[\]]) thin \, $
这与 (5.359) 中 $omega_(1 \, 1)$ 的表达式一致，正如所断言的那样。

 

#heading(level: 2, numbering: none)[Exercise 4.14:
具有双极点被积函数：$D = 4$ 中的两圈"风筝图"]
我们用由它们的旋量构造的两个动量补充 $p_1$ 和 $p_2$，
$ p_3^mu = 1 / 2 chevron.l 1 \| gamma^mu \| 2 \] thin \, quad p_4^mu = 1 / 2 chevron.l 2 \| gamma^mu \| 1 \] thin \, $
以构造一个四维基。我们有 $p_1 dot.op p_2 = - p_3 dot.op p_4 = s \/ 2$，
而所有其他标量乘积 $p_i dot.op p_j$ 均为零。我们将回路动量展开为
$ k_1^mu = sum_(i = 1)^4 a_i thin p_i^mu thin \, #h(2em) k_2^mu = sum_(i = 1)^4 b_i thin p_i^mu thin \, $
并将积分变量由 $k_1^mu$ 和 $k_2^mu$ 换成 $a_i$ 和 $b_i$。 在 (5.350)
中定义的逆传播子由下式给出
$  & D_1 = (a_3 a_4 - a_1 a_2) s thin \, #h(2em) #h(2em) & D_2 = (a_3 a_4 - a_1 a_2 + a_1 + a_2 - 1) s thin \,\ D_3 = (b_3 b_4 - b_1 b_2) s thin \, #h(2em) #h(2em) & D_4 = (b_3 b_4 - b_1 b_2 - b_1 - b_2 - 1) s thin \,\ \ & thin D_5 = (a_3 a_4 - a_1 a_2 + b_3 b_4 - b_1 b_2 + a_3 b_4 + a_4 b_3 - a_1 b_2 - a_2 b_1) s thin . $
变量变换 ${ k_1^mu } arrow.r { a_i }$ 的雅可比行列式 $\| J_1 \|$
是带有如下元素的 $4 times 4$ 矩阵的行列式
$ (J_1)_i^mu = frac(partial k_1^mu, partial a_i) thin \, quad mu = 0 \, dots.h \, 3 thin \, quad i = 1 \, dots.h \, 4 thin . $
量纲分析告诉我们 $\| J_1 \| prop s^2$。同样明确计算它也很有启发意义。
为此，首先考虑
$ (J_1)_i^mu eta_(mu nu) (J_1)_j^nu = p_i dot.op p_j thin . $
在两边取行列式得到 $ \| J_1 \|^2 = - s^4 / 16 thin \, $
其中负号来自度规张量的行列式。对于 ${ k_2^mu } arrow.r { b_i }$
的雅可比行列式类似。 最大切割由下式给出
$ F_(upright("kite"))^(upright("max cut")) prop s^4 integral upright(d) a_1 upright(d) a_2 upright(d) a_3 upright(d) a_4 upright(d) b_1 upright(d) b_2 upright(d) b_3 upright(d) b_4 product_(i = 1)^5 delta (D_i) thin \, $
其中逆传播子通过 (5.371) 用 $a_i$ 和 $b_i$
表示，并略去了整体常数。我们利用 $D_1$ 和 $D_3$ 的狄拉克函数来确定
$a_1 = a_3 a_4 \/ a_2$ 和 $b_1 = b_3 b_4 \/ b_2$，
$  & F_(upright("kite"))^(upright("max cut")) prop 1 / s integral frac(upright(d) a_2 upright(d) a_3 upright(d) a_4 upright(d) b_2 upright(d) b_3 upright(d) b_4, a_2 b_2)\ & #hide[$I_(upright("kite"))$] delta (1 - a_2 - frac(a_3 a_4, a_2)) delta (1 + b_2 + frac(b_3 b_4, b_2)) delta (frac(\( a_2 b_3 - b_2 a_3 \) \( a_2 b_4 - b_2 a_4 \), a_2 b_2)) thin . $
然后我们利用前两个狄拉克函数确定 $a_3 = a_2 \( 1 - a_2 \) \/ a_4$ 和
$b_3 = - b_2 \( 1 + b_2 \) \/ b_4$，利用最后一个来确定
$b_2 = a_2 b_4 \/ a_4$。我们得到
$ F_(upright("kite"))^(upright("max cut")) prop 1 / s integral frac(upright(d) a_2 upright(d) a_4 upright(d) b_4, a_4 \( a_4 + b_4 \)) thin . $
出现新的简单极点，且被积函数在 $a_2 arrow.r oo$
处有双极点。我们可以通过变量变换 $a_2 arrow.r 1 \/ tilde(a)_2$
使其显现，该变换将隐藏在 $a_2 arrow.r oo$ 处的双极点映射为在
$tilde(a)_2 = 0$ 处的显式双极点，
$ F_(upright("kite"))^(upright("max cut")) prop 1 / s integral frac(upright(d) tilde(a)_2 upright(d) a_4 upright(d) b_4, tilde(a)_2^2 a_4 \( a_4 + b_4 \)) thin . $

 

#heading(level: 2, numbering: none)[Exercise 4.16:
用微分方程法求解盒子积分]
<exercise-4.16-用微分方程法求解盒子积分>

a) 我们利用#smallcaps[LiteRed]~\[2\]定义并分析该盒子积分族。共有 $3$
个主积分。#smallcaps[LiteRed] 的算法选取它们为 $t$-道与
$s$-道气泡以及盒子（见图~5.3）。 我们将其记为 $arrow(g)$，
$ arrow(g) \( s \, t \; epsilon.alt \) = vec(I_(0 \, 1 \, 0 \, 1)^(upright("box")), I_(1 \, 0 \, 1 \, 0)^(upright("box")), I_(1 \, 1 \, 1 \, 1)^(upright("box"))) thin . $

#fig-box("5.3", "/figures/chextra_solutions_03.pdf", [框积分族中 eq.~(5.379) 的主积分。])

b) 我们对 $arrow(g)$ 关于 $s$ 与 $t$ 求导，并对结果进行 IBP
约化。我们得到
$ {partial_s arrow(g) \( s \, t \; epsilon.alt \) = A_s \( s \, t \; epsilon.alt \) dot.op arrow(g) \( s \, t \; epsilon.alt \) thin \,\ partial_t arrow(g) \( s \, t \; epsilon.alt \) = A_t \( s \, t \; epsilon.alt \) dot.op arrow(g) \( s \, t \; epsilon.alt \) thin \,\ $ 其中
$ A_s = mat(delim: "(", 0, 0, 0; 0, - epsilon.alt / s, 0; frac(2 \( 2 epsilon.alt - 1 \), s t \( s + t \)), frac(2 \( 1 - 2 epsilon.alt \), s^2 \( s + t \)), - frac(s + t + epsilon.alt t, s \( s + t \)); #none) thin \, #h(2em) A_t = mat(delim: "(", - epsilon.alt / t, 0, 0; 0, 0, 0; frac(2 \( 1 - 2 epsilon.alt \), t^2 \( s + t \)), frac(2 \( 2 epsilon.alt - 1 \), s t \( s + t \)), - frac(s + t + epsilon.alt s, t \( s + t \)); #none) thin . $
我们验证可积性条件，
$ A_s dot.op A_t - A_t dot.op A_s + partial_t A_s - partial_s A_t = 0 thin \, $
以及标度关系，
$ s thin A_s + t thin A_t = upright("diag") \( - epsilon.alt \, - epsilon.alt \, - 2 - epsilon.alt \) thin . $
标度关系中右侧的对角元与 $arrow(g)$ 中积分关于 $s$ 的单位标度幂次一致。

 c) 我们通过对 (4.176) 中的积分进行 IBP 约化，将 $arrow(f)$
用 $arrow(g)$ 表示为
$arrow(f) = T^(- 1) dot.op arrow(g)$。#footnote[我们使用 $T$
的逆矩阵，以与第~4.4.3 节中规范变换的约定保持一致。] 我们得到
$ T^(- 1) = c \( epsilon.alt \) thin mat(delim: "(", 0, 0, s t; 0, frac(2 epsilon.alt - 1, epsilon.alt), 0; frac(2 epsilon.alt - 1, epsilon.alt), 0, 0; #none) thin . $
新基 $arrow(f)$ 满足典范形式的微分方程组，
$ {partial_s arrow(f) \( s \, t \; epsilon.alt \) = epsilon.alt thin B_s \( s \, t \) dot.op arrow(f) \( s \, t \; epsilon.alt \) thin \,\ partial_t arrow(f) \( s \, t \; epsilon.alt \) = epsilon.alt thin B_t \( s \, t \) dot.op arrow(f) \( s \, t \; epsilon.alt \) thin \,\ $ 其中
$ B_s = mat(delim: "(", frac(1, s + t) - 1 / s, frac(2, s + t) - 2 / s, frac(2, s + t); 0, - 1 / s, 0; 0, 0, 0; #none) thin \, #h(2em) B_t = mat(delim: "(", frac(1, s + t) - 1 / t, frac(2, s + t), frac(2, s + t) - 2 / t; 0, 0, 0; 0, 0, - 1 / t; #none) thin . $
我们按照 b 点中的方法计算 $B_s$ 和 $B_t$，或者通过规范变换
$ epsilon.alt thin B_s = T^(- 1) dot.op A_s dot.op T - T^(- 1) dot.op partial_s T thin \, $
对 $t$ 也有类似的关系。由 (5.386) 可见，该积分族的符号字母表为
${ s \, t \, s + t }$。 得益于典范微分方程~(5.385) 右端 $epsilon.alt$
的因子化，可积性条件分解为
$ B_s dot.op B_t - B_t dot.op B_s = 0 thin \, #h(2em) #h(2em) partial_s B_t - partial_t B_s = 0 thin . $
标度关系由下式给出：
$ s thin B_s + t thin B_t = - upright(bold(1))_3 thin . $ d) 将
$arrow(f)$ 视为 $s$ 和 $x = t \/ s$ 的函数时，它满足典范微分方程
$ {partial_s arrow(f) \( s \, x \; epsilon.alt \) = epsilon.alt thin C_s \( s \, x \) dot.op arrow(f) \( s \, x \; epsilon.alt \) thin \,\ partial_x arrow(f) \( s \, x \; epsilon.alt \) = epsilon.alt thin C_x \( s \, x \) dot.op arrow(f) \( s \, x \; epsilon.alt \) thin \,\ $ 其中 $C_s$ 和 $C_x$ 通过链式法则与 (5.386) 中的 $B_s$ 和 $B_t$ 相关，
$ C_x = s thin B_t #scale(x: 180%, y: 180%)[\|]_(t = x s) thin \, #h(2em) #h(2em) C_s = B_s + t / s thin B_t #scale(x: 180%, y: 180%)[\|]_(t = x s) thin . $
我们注意到 $C_x$ 仅是 $x$ 的函数，而 $C_s$ 仅是 $s$
的函数。由于这种变量分离，我们可以直接将典范微分方程改写为微分形式，
$ upright(d) thin arrow(f) \( s \, x \; epsilon.alt \) = epsilon.alt thin #scale(x: 120%, y: 120%)[\[] upright(d) thin tilde(C) \( s \, x \) #scale(x: 120%, y: 120%)[\]] dot.op arrow(f) \( s \, x \; epsilon.alt \) thin . $
连接矩阵 $tilde(C)$ 由字母表字母 $alpha_1 = s$、$alpha_2 = x$ 和
$alpha_3 = 1 + x$ 的对数的线性组合给出，
$ tilde(C) \( s \, x \) = sum_(k = 1)^3 C_k thin log alpha_k \( s \, x \) thin \, $
其中矩阵系数为常数，
$ C_1 = - upright(bold(1))_3 thin \, #h(2em) C_2 = mat(delim: "(", - 1, 0, - 2; 0, 0, 0; 0, 0, - 1; #none) thin \, #h(2em) C_3 = mat(delim: "(", 1, 2, 2; 0, 0, 0; 0, 0, 0; #none) thin . $
e) 我们将纯积分 $arrow(f)$ 在 $epsilon.alt = 0$
附近展开为泰勒级数，#footnote[纯积分~(4.176) 定义中的因子
$c \( epsilon.alt \)$ 的选取使得它们在 $epsilon.alt = 0$ 处有限。]
$ arrow(f) \( s \, x \; epsilon.alt \) = sum_(w gt.eq 0) epsilon.alt^w thin arrow(f)^(\( w \)) \( s \, x \) thin \, $
并把权为 $w$ 的边界值定义为
$arrow(b)^(\( w \)) = arrow(f)^(\( w \)) \( - 1 \, 1 \)$，即 $s = - 1$
与 $x = 1$ 处的值。利用 (4.16) 处理气泡型积分，我们得到
$  & f_2 \( s \, x \; epsilon.alt \) = - 1 + epsilon.alt thin log \( - s \) - epsilon.alt^2 / 12 (6 log^2 \( - s \) - pi^2)\ & #hide[$f_2 \( s \, x \; epsilon.alt \) = thin$] + epsilon.alt^3 / 12 (2 thin log^3 \( - s \) - pi^2 log \( - s \) + 28 thin zeta_3) + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^4 #scale(x: 120%, y: 120%)[\)] thin .\ $ $f_3 \( s \, x \; epsilon.alt \)$ 的表达式可通过在
$f_2 \( s \, x \; epsilon.alt \)$ 中把 $s$ 换成 $t = s x$ 得到。我们把
$b_1^(\( w \))$ 留作自由参数。于是权 $0$ 的边界值为
$arrow(b)^(\( 0 \)) = \( b_1^(\( 0 \)) \, - 1 \, - 1 \)^top$。现在我们可以用符号来求解典范微分方程。为此，我们注意到典范微分方程~(5.392)
蕴含了 $epsilon.alt$ 展开各系数所满足的如下微分方程，
$ upright(d) thin f_i^(\( w \)) \( s \, x \) = sum_(k = 1)^3 [sum_(j = 1)^3 \( C_k \)_(i j) thin f_j^(\( w - 1 \)) \( s \, x \)] thin upright(d) log alpha_k \( s \, x \) thin . $
该迭代从 $arrow(f)^(\( 0 \)) = arrow(b)^(\( 0 \))$ 开始。我们在 (5.397)
中把所有指标都写了出来，以便于与式~(4.97) 和~(4.98)
给出的符号的递推定义进行比较。由此，我们得到典范微分方程解的符号的如下递推公式：
$ cal(S) #scale(x: 180%, y: 180%)[\(] f_i^(\( w \)) #scale(x: 180%, y: 180%)[\)] = sum_(k = 1)^3 sum_(j = 1)^3 \( C_k \)_(i j) thin #scale(x: 240%, y: 240%)[\[] cal(S) #scale(x: 180%, y: 180%)[\(] f_j^(\( w - 1 \)) #scale(x: 180%, y: 180%)[\)] \, thin alpha_k #scale(x: 240%, y: 240%)[\]] thin \, $
它从权 $w = 0$ 出发，其中
$cal(S) #scale(x: 120%, y: 120%)[\(] f_i^(\( 0 \)) #scale(x: 120%, y: 120%)[\)] = b_i^(\( 0 \)) \[ \]$（我们回忆
$\[ \]$ 表示空符号）。稍加滥用记号，我们可以把它改写为更紧凑的形式
$ cal(S) #scale(x: 120%, y: 120%)[\(] arrow(f)^(\( w \)) #scale(x: 120%, y: 120%)[\)] = sum_(k = 1)^3 C_k dot.op [cal(S) #scale(x: 120%, y: 120%)[\(] arrow(f)^(\( w - 1 \)) #scale(x: 120%, y: 120%)[\)] \, thin alpha_k] thin . $
于是在超越权 1 处我们有
$ cal(S) #scale(x: 120%, y: 120%)[\(] arrow(f)^(\( 1 \)) #scale(x: 120%, y: 120%)[\)] = C_1 dot.op arrow(b)^(\( 0 \)) thin \[ s \] + C_2 dot.op arrow(b)^(\( 0 \)) thin \[ x \] + C_3 dot.op arrow(b)^(\( 0 \)) thin \[ 1 + x \] thin . $
由于 $\[ 1 + x \]$ 是 $log \( 1 + x \)$ 的符号，除非 $\[ 1 + x \]$
的系数为零，否则 $arrow(f)^(\( 1 \)) \( x \)$ 将在 $x = - 1$
处发散。因此，在 $x = - 1$ 处的有限性蕴含
$ C_3 dot.op arrow(b)^(\( 0 \)) = 0 thin \, $ 这就定出了
$b_1^(\( 0 \)) = 4$。现在我们已经具备了写出任意 $epsilon.alt$
阶次下解的符号所需的一切。例如，对于 $f_1$，我们得到
$  & cal(S) (f_1) = 4 thin \[ \] - 2 thin epsilon.alt #scale(x: 120%, y: 120%)[\(] 2 thin \[ s \] + \[ x \] #scale(x: 120%, y: 120%)[\)] + 2 thin epsilon.alt^2 #scale(x: 120%, y: 120%)[\(] 2 thin \[ s \, s \] + \[ s \, x \] + \[ x \, s \] #scale(x: 120%, y: 120%)[\)]\ & thin - 2 epsilon.alt^3 #scale(x: 180%, y: 180%)[\(] 2 thin \[ s \, s \, s \] + \[ s \, s \, x \] + \[ s \, x \, s \] + \[ x \, s \, s \] - \[ x \, x \, x \] + \[ x \, x \, 1 + x \] #scale(x: 180%, y: 180%)[\)] + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^4 #scale(x: 120%, y: 120%)[\)] thin . $
f) 对 $s$ 的依赖由整体因子 $\( - s \)^(- epsilon.alt)$
给出，#footnote[$s$ 前面的负号保证了欧氏区域（其中 $s < 0$）的正性。]
该因子由量纲分析固定。因此我们定义
$ arrow(f) \( s \, x \; epsilon.alt \) = \( - s \)^(- epsilon.alt) thin arrow(h) \( x \; epsilon.alt \) thin \, $
其中 $arrow(h) \( x \; epsilon.alt \)$ 不依赖于 $s$。我们按 (5.395)
中的方式将 $arrow(h) \( x \; epsilon.alt \)$ 在 $epsilon.alt = 0$
附近展开。展开式 $arrow(h)^(\( w \)) \( x \)$ 的系数满足递推微分方程
$ partial_x thin arrow(h)^(\( w \)) \( x \) = [C_2 / x + frac(C_3, 1 + x)] dot.op arrow(h)^(\( w - 1 \)) \( x \) thin . $
方程~(5.396) 表明
$  & h_2 \( x \; epsilon.alt \) = - 1 + epsilon.alt^2 pi^2 / 12 + epsilon.alt^3 7 / 3 zeta_3 + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^4 #scale(x: 120%, y: 120%)[\)] thin \,\ & h_3 \( x \; epsilon.alt \) = - 1 + epsilon.alt thin log \( x \) + epsilon.alt^2 / 12 [pi^2 - 6 thin log^2 \( x \)]\ & #hide[$h_3 \( x \; epsilon.alt \) = thin$] + epsilon.alt^3 / 12 [2 thin log^3 \( x \) - pi^2 log \( x \) + 28 thin zeta_3] + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^4 #scale(x: 120%, y: 120%)[\)] thin \, $
它们给出第二个和第三个积分的边界值
$arrow(e)^(\( w \)) = arrow(h)^(\( w \)) \( 1 \)$。我们在上文已确定
$e_1^(\( 0 \)) = 4$，并将其余的 $e_1^(\( w \))$ 作为自由参数保留。 对
(5.404) 两边积分得到
$ arrow(h)^(\( w \)) \( x \) = integral_1^x frac(upright(d) x', x') thin C_2 dot.op arrow(h)^(\( w - 1 \)) \( x' \) + integral_1^x frac(upright(d) x', 1 + x') thin C_3 dot.op arrow(h)^(\( w - 1 \)) \( x' \) + arrow(e)^(\( w \)) thin \, $
从 $arrow(h)^(\( 0 \)) = arrow(e)^(\( 0 \))$ 开始。 对于未定的
$e_1^(\( w \))$ 的任意取值，(5.406) 右端的第二个积分在 $x = - 1$
处发散。因此我们可通过要求
$ lim_(x arrow.r - 1) C_3 dot.op arrow(h)^(\( w \)) \( x \) = 0 thin \, $
逐阶（在 $epsilon.alt$ 中）来固定其余边界值。 例如，在权重为一时，我们有
$ C_3 dot.op arrow(h)^(\( 1 \)) \( x \) = (e_1^(\( 1 \)) \, thin 0 \, thin 0)^top thin . $
因此 $x = - 1$ 处的有限性固定了 $e_1^(\( 1 \)) = 0$。将此迭代至权重 3
得到
$  & h_1 \( x \; epsilon.alt \) = 4 + epsilon.alt #scale(x: 120%, y: 120%)[\[] - 2 thin log \( x \) #scale(x: 120%, y: 120%)[\]] + epsilon.alt^2 #scale(x: 240%, y: 240%)[\[] - frac(4 pi^2, 3) #scale(x: 240%, y: 240%)[\]] + epsilon.alt^3 #scale(x: 240%, y: 240%)[\[] 2 thin upright("Li")_3 \( - x \) - 2 thin log \( x \) thin upright("Li")_2 \( - x \)\ & med + 1 / 3 log^3 \( x \) - log \( x \)^2 log \( 1 + x \) + frac(7 pi^2, 6) log \( x \) - pi^2 log \( 1 + x \) - 34 / 3 zeta_3 #scale(x: 240%, y: 240%)[\]] + cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^4 #scale(x: 120%, y: 120%)[\)] thin . $
g) 式~(4.55) 通过
$h_1 = epsilon.alt^2 s t upright(e)^(epsilon.alt gamma_(upright("E"))) \( - s \)^epsilon.alt F_4$
与 (5.409)
相联系。在超越权二以内，二者的相等是显然的。在权三处，我们在应用如下恒等式后发现二者一致
$  & upright(L i)_2 (- 1 / x) = - upright(L i)_2 \( - x \) - 1 / 2 log^2 \( x \) - zeta_2 thin \,\ & upright(L i)_3 (- 1 / x) = upright(L i)_3 \( - x \) + frac(1, 3 !) log^3 \( x \) + zeta_2 log \( x \) thin \, $
其中 $x > 0$，我们可以用符号方法加以证明，详见第~4.4.4 章的讨论。


#heading(level: 2, numbering: none)[参考文献]

#ref-item(1)[
C.~Duhr and F.~Dulat, "PolyLogTools Polylogs for the masses," JHEP

#strong[08] (2019), 135 doi:10.1007/JHEP08(2019)135

\[#link("https://arxiv.org/abs/1904.07279")[arXiv:1904.07279 \[hep-th\]]\].
]

#ref-item(2)[
R.~N.~Lee, "Presenting LiteRed: a tool for the Loop InTEgrals

REDuction," \[arXiv:1212.2685 \[hep-ph\]\].
]

#ref-item(3)[
#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/").
]
