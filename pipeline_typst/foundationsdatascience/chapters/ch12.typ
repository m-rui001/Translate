#import "../template.typ": *

// 第 12 章　附录

#heading(level: 1)[第 12 章　附录]


#heading(level: 2)[12.1　定义与记号]


#heading(level: 3)[12.1.1　整数]

#eqn($ dots.c , -3 , -2 , -1 , 0 , 1 , 2 , 3 , dots.c $)


#heading(level: 3)[12.1.2　子结构]

字符串的子串是原字符串中一段连续的符号串。序列的子序列是原序列中按顺序排列的元素序列A，但不一定连续。对于子图有两种可能的定义。我们将图的子图定义为图的顶点子集以及由这些顶点诱导的图的边子集。诱导子图是顶点的子集以及由该顶点子集诱导的图的全部边。


#heading(level: 3)[12.1.3　渐近记号]

#eqn($ "渐近记号" $)

我们在此引入大$O$记号。一个启发性的例子是分析算法的运行时间。运行时间可能是输入长度$n$的一个复杂函数，例如$5 n^3 + 25 n^2 op("ln") n - 6 n + 22 .$渐近分析关注的是当$n ->infinity$时的行为，此时高阶项$5 n^3$占主导地位。此外，$5 n^3$的系数5并不重要，因为其值随机器模型的不同而变化。因此我们说该函数是$O ( n^3 ).$大$O$记号适用于定义在正整数上、取值为正实数的函数。

定义12.1 对于从自然数到正实数的函数 $f$ 和 $g$，若存在常数 $c > 0$ 使得对所有 $n, f(n) <= "cg"(n).$，$f(n)$ 是 $O(g(n))$

因此，$f(n) = 5n^3 + 25n^2 op("ln") n - 6n + 22$ 是 $O(n^3).$。上界不必是紧的。例如，在这种情况下 $f(n)$ 也是 $O(n^4).$。注意，在我们的定义中，我们要求对所有 $n.$，$g(n)$ 严格大于0

要说明函数$f(n)$)的增长至少与$g(n)$)一样快，需使用记号Omega。对于取正实值的$f$与$g, f(n)$)，若存在常数$c >$0使得渐近上界$f(n)$为$O(g(n))$（即对所有$n, f(n) <= "cg"(n)$，存在某常数$c > 0.$），则称其为Ω($g(n)$))。

#eqn($ <= $)

渐近下界 $f(n)$ 为 Ω($g(n)$，若对一切 $n, f(n) >= c g(n)$，存在常数 $c > 0.$

#eqn($ >= $)

渐近相等 $f(n)$ 为 Θ($g(n)$，若它同时是 $O(g(n))$ 和 Ω($g(n).$

#eqn($ = $)

$f(n)$ 是 $o(g(n))$，若 $lim_(n -> infinity) frac(f(n), g(n))$ 的极限为 0。

#eqn($ < $)

$f(n) tilde.op g(n)$，若 $lim_(n -> infinity) frac(f(n), g(n))$ 的极限为 1。

#eqn($ = $)

$f(n)$ 是 $omega(g(n))$，若 $lim_(n -> infinity) frac(f(n), g(n)) = infinity .$ 的极限

#eqn($ > $)

对一切 $n, f(n) >= c g(n).$，若 $f(n)$) 同时为 $O(g(n))$)) 和 Ω($g(n)$))，则 $f(n)$) 为 Θ($g(n).$。当两个函数具有相同的渐近增长率时使用 Theta。

很多时候我们希望对低阶项进行界估计。为此，使用一种称为小 $o$ 的记号。我们说 $f(n)$ 是 $o(g(n))$，如果 $n -> infinity frac(f(n), g(n))$ lim =$0.$ 注意，$f(n)$ 是 $O(g(n))$ 意味着渐近地 $f(n)$ 的增长不快于 $g(n)、$，而 $f(n)$ 是 $o(g(n))$ 意味着渐近地 $f(n) / g(n)$ 趋于零。如果 $f(n) = 2n + sqrt(n)$，那么 $f(n)$ 是 $O(n)$，但在给低阶项作界时，我们写作 $f(n)$ =$2n + o(n).$ 最后，如果 $n -> infinity frac(f(n), g(n))$ lim = 1，我们写作 $f(n) tilde.op g(n)$)，并称 $f(n)$) 是 $omega(g(n))$))，如果 $n -> infinity frac(f(n), g(n)) = infinity.$ lim $f(n)$ 是 Θ($g(n)$ 与 $f(n) tilde.op g(n)$ 之间的区别在于，在第一种情形中 $f(n)$ 和 $g(n)$ 可能相差一个乘法常数因子。我们在此也指出，形式上，$O(g(n))$ 是一个函数集合，即由满足 $f(n)$ 是 $O(g(n))$ 的函数 $f$ 所组成的集合，也就是说，“$f(n)$ 是 $O(g(n))$))”形式上意味着 $f(n) in O(g(n)).$


#heading(level: 2)[12.2　常用关系式]

求和

#eqrows((
  $ sum_(i =0)^n a^i = 1 + a + a^2 + dots.c = frac(1 - a^(n +1), 1 - a) , a != 1 $,
  $ sum_(i =0)^infinity a^i = 1 + a + a^2 + dots.c = frac(1, 1 - a) , |a| < 1 $,
  $ sum_(i =0)^infinity i a^i = a + 2 a^2 + 3 a^3 dots.c = frac(a, (1 - a)^2) , |a| < 1 $,
  $ sum_(i =1)^n i = frac(n(n + 1), 2), sum_(i =1)^n i^2 = frac(n(n + 1)(2n + 1), 6), sum_(i =1)^infinity frac(1, i^2) = frac(pi^2, 6) $
))

我们证明一个等式：

#eqn($ sum_(i =0)^infinity i a^i = a + 2 a^2 + 3 a^3 dots.c = frac(a, (1 - a)^2) , "其中" |a| < 1 . $)

证明：记 $S$ = $sum_(i =0)^infinity i a^i .$。因此，

#eqn($ a S = sum_(i =0)^infinity i a^(i +1) = sum_(i =1)^infinity (i - 1) a^i . $)

因此，

#eqn($ S - a S = sum_(i=1)^infinity i a^i - sum_(i=1)^infinity (i - 1) a^i = sum_(i=1)^infinity a^i = frac(a, 1 - a) , $)

由此可得该等式。和 $sum_i^2 i a^i$ 也可以通过扩展此方法求得（留给读者）。利用生成函数，我们将通过导数看到这两个等式的另一种证明。

#eqn($ infinity $)

$sum_(i=1)^(frac(1, i)) =1$ = 1 +$frac(1, 2)$ +$frac(1, 3)$ +$frac(1, 4)$ +$frac(1, 5)$ +$frac(1, 6)$ +$frac(1, 7)$ +$frac(1, 8)  + dots.c >=$ 1 +$frac(1, 2)$ +$frac(1, 2) + dots.c$，因此发散。求和 $sum_(i=1)^n frac(1, i)$ 随 ln $n$ 增长，因为 $sum_(i=1)^n frac(1, i) approx integral_(x=1)^n frac(1, x) d x .$ 事实上，$lim_(n -> infinity) ( sum_(i=1)^n frac(1, i) - op("ln")(n) )$ lim = $gamma$，其中 $gamma tilde.op = 0.5772$ 是欧拉常数。因此，当 n 较大时，$sum_(i=1)^n frac(1, i) tilde.op$= ln($n  + gamma$。

截断泰勒级数

如果函数 $f(x)$ 的所有导数都存在，那么我们可以写出

#eqn($ f(x) = f(0) + f^prime(0) x + f^(prime prime)(0) frac(x^2, 2) + dots.c . $)

该级数可以截断。事实上，存在某个介于0和$x$之间的$y$，使得

#eqn($ f(x) = f(0) + f^prime(y) x. $)

同样，存在某个介于0和$x$之间的$z$，使得

#eqn($ f(x) = f(0) + f^prime(0) x + f^(prime prime)(z) frac(x^2, 2) $)

更高阶导数依此类推。这可用来推导不等式。例如，若$f ( x)$) = ln(1 +$x ,$，则其导数为

#eqn($ f^prime(x) = frac(1, 1 + x)   f prime prime(x) = -frac(1, (1 + x)^2)   f prime prime prime(x) = frac(2, (1 + x)^3) . $)

对任意$x , f^(prime prime) ( x ) <$ 0，因而$f ( x ) <= f (0) + f^prime (0) x,$，故ln(1 +$x  <= x,$，这也由不等式$1 + x <= e^x .$得出。此外利用

#eqn($ f(x) = f(0) + f^prime(0) x + f^(prime prime)(0) frac(x^2, 2) + f prime prime prime(z) frac(x^3, 3!) $)

对$x > - 1, f^(prime prime prime) ( x ) > 0 ,$成立，因此对$x > - 1 ,$成立

#eqn($ ln(1 + x) > x - frac(x^2, 2) . $)

指数与对数

#eqrows((
  $ a^(op("log") b) = b^(op("log") a) $,
  $ e^x = 1 + x + frac(x^2, 2!) + frac(x^3, 3!) + dots.c e approx 2.718 frac(1, e) approx 0.3679. $
))

在方程$e^x = 1 + x + frac(x^2, 2!)$ +$frac(x^3, 3!) + dots.c$中令$x = 1$，得到$e = sum_(i =0)^infinity frac(1, i !) .$

#eqrows((
  $ op("lim")_n (1 + frac(a, n))^n = e^a $,
  $ ln(1 + x) = x - frac(1, 2) x^2 + frac(1, 3) x^3 - frac(1, 4) x^4 dots.c |x| < 1 $
))

上述表达式以$- x$代换$x$，可得到近似式

#eqn($ ln(1 - x) < -x $)

也可由 $1 - x <= e^(- x),$ 推出，因为 ln(1 $- x$ 对 $x in (0, 1).$ 是单调函数

对 $0 < x < 0.69,$，ln(1 $- x  > - x - x^2.$

三角恒等式

#eqrows((
  $ e^(i x) = op("cos") ( x ) + i op("sin") ( x ) $,
  $ op("cos") ( x ) = frac(e^(i x) + e^(-i x), 2) $,
  $ op("sin") ( x ) = frac(e^(i x) - e^(-i x), 2 i) $,
  $ op("sin") ( x plus.minus y ) = op("sin") ( x ) op("cos") ( y ) plus.minus op("cos") ( x ) op("sin") ( y ) $,
  $ op("cos") ( x plus.minus y ) = op("cos") ( x ) op("cos") ( y ) minus.plus op("sin") ( x ) op("sin") ( y ) $,
  $ op("cos") (2 theta) = op("cos")^2 theta - op("sin")^2 theta = 1 - 2 op("sin")^2 theta $,
  $ op("sin") (2 theta) = 2 op("sin") theta op("cos") theta $,
  $ op("sin")^2 frac(theta, 2) = frac(1, 2) (1 - op("cos") theta) $,
  $ op("cos")^2 frac(theta, 2) = frac(1, 2) (1 + op("cos") theta) $
))

高斯积分及相关积分

#eqrows((
  $ integral x e^(a x^2) d x = frac(1, 2 a) e^(a x^2) $,
  $ integral frac(1, a^2 + x^2) d x = frac(1, a) op("tan")^(-1) frac(x, a) "因此" integral_(-infinity)^infinity frac(1, a^2 + x^2) d x = frac(pi, a) $,
  $ integral_(-infinity)^infinity e^(-frac(a^2 x^2, 2)) d x = sqrt(frac(2 pi, a)) "因此" frac(a a, sqrt(2 2 pi pi)) integral_(-infinity)^infinity e^(-frac(a^2 x^2, 2)) d x = 1 $,
  $ integral_0^infinity x e^(-a x^2) d x = frac(1, 4 a) sqrt(frac(pi, a)) $,
  $ integral_(-infinity)^infinity x^(2 n) e^(-x^2) d x = sqrt(pi) frac((2 n - 1)!!, 2^n) $,
  $ integral_0^infinity x^(2 n) e^(frac(x^2, a^2)) d x = pi frac(1 dot 3 dot 5 dots.c (2 n - 1), 2^(n + 1)) a = pi frac((2 n)!, n!) (frac(a, 2))^n $,
  $ integral_0^infinity x^(2 n + 1) e^(-frac(x^2, a^2)) d x = frac(n!, 2) a^(2 n + 2) $,
  $ integral_(-infinity)^infinity e^(-x^2) d x = sqrt(pi) $
))

为验证 $integral_(-infinity)^infinity e^(-x^2) d x$ =$sqrt(pi) ,$，考虑 $(integral_(-infinity)^infinity e^(-x^2) d x)^2$ =$integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(x^2 + y^2)) d x d y .$

#eqn($ x = $)

$x = r op("cos") theta,$ 和 $y = r op("sin") theta.$ 该变量变换的雅可比行列式为

#eqrows((
  $ frac(d x, frac(d y^(d r), d r))_(frac(d x, frac(d y^(d theta), d theta))) op("cos") theta - r op("sin") theta $,
  $ J(r, theta) = r $,
  $ frac(d x, frac(d y^(d r), d r))^(frac(d x, frac(d y^(d theta), d theta))) = op("sin") theta r op("cos") theta = $
))

因此，

#eqrows((
  $ [ integral_(-infinity)^infinity e^(-x^2) d x ]^2 = integral_(-infinity)^infinity integral_(-infinity)^infinity e^(-(x^2 + y^2)) d x d y = integral_0^infinity integral_0^(2 pi) e^(-r^2) J(r, theta) d r d theta $,
  $ = integral_0^infinity e^(-r^2) r d r integral_0^(2 pi) d theta $,
  $ = -2 pi [ frac(e^(-r^2), 2) ]_0^infinity = pi $
))

因此，$integral_(-infinity)^infinity e^(- x^2) d x = sqrt(pi).$ 积分 $integral_1^infinity x^r d x$ 当 $r <= - 1 - epsilon.alt$ 时收敛，当 $r >= - 1 + epsilon.alt$ 时发散

#eqrows((
  $ integral^infinity infinity - frac(1, epsilon.alt_1)_(frac(1, x^x_epsilon.alt^epsilon.alt) 1)^infinity = frac(1, epsilon.alt) r = 1 - epsilon.alt $,
  $ x^r d x = frac(1, r + 1) x^(r +1) = infinity $,
  $ 1 1 - 1^(frac(epsilon.alt_1, epsilon.alt)) = -infinity r = 1 + epsilon.alt $
))

因此 $integral_1^infinity x^(frac(1, i^(1+epsilon.alt))) d x$ 收敛，因为 $sum_(i=2)^infinity frac(1, i) < integral_1^infinity integral_1^infinity x d x$；而 $sum_(i=1)^infinity frac(1, i^(1-epsilon.alt))$ 发散，因为 $sum_(i=1)^infinity frac(1, i) >$

其他积分

#eqrows((
  $ integral_(alpha - 1 beta - 1)^1 Gamma( alpha )Gamma( beta ) $,
  $ x (1 - x ) d x = $
))

关于 Gamma $x =0$ 函数的定义，Γ($x  ,$ 见第Γ($alpha + 12.3. beta$节

二项式系数

二项式系数 $binom(n, k)=frac(n!, (n-k)! k!)$ =$frac(n!, (n-k)! k!)$ 是从 $n.$ 个物品中选取 $k$ 个物品的方法数。当从一集合的 $n+1$ 个物品中选取 $d+1$ 个物品用于 $d<n$ 时，可以选取第一个物品，然后从剩余的 $n$ 个物品中选取 $d$ 个；或者不选取第一个物品，然后从剩余的 $n.$ 个物品中选取 $d+1$ 个。因此，对于 $d<n,$

#eqrows((
  $ ( n ) ( n ) ( n + 1 ) $,
  $ + = . $,
  $ d d + 1 d + 1 $
))

从 $k$ 个物品中选取 $2 n$ 个物品的选法数，等于从第一个 $n$ 个物品中选取 $i$ 个并同时从第二个 $n$ 个物品中选取 $k - i$ 个物品的选法数在所有 $i , 0 <= i <= k$ 上求和，这一观察得出恒等式

#eqrows((
  $ k ( n ) ( n ) ( 2 n ) $,
  $ sum = . $,
  $ i =0 i k - i k $
))

在上述公式中令 $k = n$ 并注意到 $( n_i )$ =$( n - n i )$，可得

#eqrows((
  $ n ( n )^2 ( 2 n ) $,
  $ sum = . $,
  $ i =0 i n $
))

更一般地，由类似的推导可得 $sum_(i =0)^k ( n_i ) ( (k - m i) )$ =$( n + k m )$。


#heading(level: 2)[12.3　常用不等式]

对所有实数 $x .$，$1 + x <= e^x$。

人们通常通过证明其差……来建立诸如 $1 + x <= e^x$ 的不等式

两侧之差，即 $e^x - (1 + x),$ 始终为正。这可以通过

求导来完成。一阶和二阶导数分别为 $e^x -$ 和 $e^x .$。由于 $e^x$

始终为正，$e^x -$ 是单调的，且 $e^x - (1 + x )$ 是凸的。由于 $e^x -$

单调的，它只能为零一次，并且在$x = 0.$处为零。因此，$e^x - (1 + x)$取

其最小值在$x = 0$处，且在该处为零，从而确立了该不等式。

对$0 <= x <=$ 1，$(1 - x)^n >= 1 - "nx"$

令$g(x)$ = $(1 - x)^n - (1 - "nx")$，我们通过求导来证明：对$[0, 1]$中的$x$，有$g(x) >=$ 0。

导数。

#eqn($ g^prime ( x ) = - n (1 - x )^(n - 1) + n = n ( 1 - (1 - x )^(n - 1) ) >= 0 $)

对$0 <= x <= 1.$。因此，$g$在$[0, 1]$中的$x$处取得最小值，该处为$x = 0$，且$g(0) = 0$

证明了该不等式。对所有实数$x$，$1 + x <= e^x$

对$0 <= x <=$ 1，$(1 - x)^n >= 1 - "nx"$

#eqn($ (x + y)^2 <= 2 x^2 + 2 y^2 $)

三角不等式 $|x + y| <= |x| + |y|.$

柯西-施瓦茨不等式 $|x||y| >= x^T y$

杨氏不等式 对于正实数$p$和$q$，其中$frac(1, p)$+$frac(1, q)$=1，以及正实数$x$和$y ,$

#eqn($ "xy" <= frac(1, p) x^p + frac(1, q) y^q . $)

赫尔德不等式 对于正实数$p$和$q$，满足$frac(1, p)$+$frac(1, q)$=1，

#eqn($ sum_(i=1)^n |x_i y_i| <= (sum_(i=1)^n |x_i|^p)^(1/p) (sum_(i=1)^n |y_i|^q)^(1/q) $)

詹森不等式 对于凸函数$f ,$，其中$alpha_1 + dots.c + alpha_n = 1 , alpha_i >=$ 0，

#eqrows((
  $ f(sum_(i=1)^n alpha_i x_i) <= sum_(i=1)^n alpha_i f(x_i), $,
  $ (x + y)^2 <= 2 x^2 + 2 y^2 $
))

该不等式由$( x + y )^2 + ( x - y )^2 = 2 x^2 + 2 y^2 .$推出

$sum_(i =1)^n a_i^rho .$ 引理12.1 对于任意非负实数$a_1 , a_2 , . . . , a_n$和任意$rho in [0 , 1] , ( sum_(i =1)^n a_i )^rho <=$

证明：我们将看到，可以把该引理的证明归约到只有一个 $a_i$ 非零而其余均为零的情形。为此，假设 $a_1$ 与 $a_2$ 均为正，且不失一般性，假设 $a_1 >= a_2 .$ 给 $a_1$ 加上一个无穷小正量 $epsilon.alt$，并从 $a_2 .$ 减去相同的量。这不会改变左边。我们断言这不会增大右边。为此，注意到

#eqn($ (a_1 + epsilon.alt)^rho + (a_2 - epsilon.alt)^rho - a_1^rho - a_2^rho = rho (a_1^(rho - 1) - a_2^(rho - 1)) epsilon.alt + O(epsilon.alt^2), $)

并且由于 $rho - 1 <=$ 0，我们有 $a_1^(rho - 1) - a_2^(rho - 1) <=$ 0，从而证明了该断言。现在，通过重复这一过程，我们可以使 $a_2$ = 0（此时 $a_1$ 将等于原来的 $a_1$ 与 $a_2 .$ 之和）。再对所有 $a_i ,$ 对重复此操作，我们可以使除一个外的其余全都为零，且在此过程中，左边保持不变，右边没有增大。因此只需证明最后的那个不等式，而它显然成立。这种证明方法称为变分法。

三角不等式

对于任意两个向量$x$和$y , | x + y | <= | x | + | y | .$，这一点可通过把$x$和$y$看作三角形的两条边看出；等号成立当且仅当$x$与$y$之间的夹角$alpha$为180度。形式上，由余弦定理可得$| x + y |^2 = | x |^2 + | y |^2 - 2 | x | | y | op("cos") ( alpha ) <=$ $| x |^2 + | y |^2 + 2 | x | | y | = ( | x | + | y | )^2 .$该不等式可通过开平方得到。

斯特林近似

#eqrows((
  $ n ! tilde.op = (frac(n, e))^n sqrt(2 pi n) (2 n) tilde.op = _(frac(1, sqrt(pi n))) 2^(2 n) $,
  $ n $,
  $ sqrt(2 pi n) e  $,
  $ frac(n^n, e^n) < n ! < sqrt(2 pi n) frac(n^n, e^n) (1 + frac(1, 12 n - 1)) $
))

我们证明这些不等式，但不计常数因子。也就是说，我们证明

#eqrows((
  $ n sqrt(n!) $,
  $ 1.4 (frac(n, e))^n <= n! <= e (frac(n, e))^n. $
))

写出 $op("ln") ( n)$!)= ln 1 + ln 2 +$dots.c$ +$op("ln") n .$ 此和近似为 $integral_(x =1)^n op("ln") x d x .$ 不定积分 $integral op("ln") x d x$ =$( x op("ln") x - x )$ 给出一个近似，但缺少 $sqrt(n)$ 项。为得到 $sqrt(frac(n, x))$，求导两次并注意 $op("ln") x$ 是凹函数。这意味着对任意正数 $x_0 ,$

#eqn($ frac(op("ln") x_0 + ln(x_0 + 1), 2) <= integral_(x = x_0)^(x_0 + 1) op("ln") x d x, $)

因为对 $x in [ x_0 , x_0 + 1],$，曲线 $op("ln") x$ 始终位于连接 $( x_0 , op("ln") x_0 )$ 与 $( x 0 + 1 , op("ln") ( x 0 + 1)).$ 的样条曲线上方。因此，

#eqrows((
  $ op("ln")(n!) = integral frac(ln 1, 2)_n + (frac(ln 1 + ln 2, 2 op("ln"))) + frac(ln 2 + ln 3, 2) + dots.c + (frac(op("ln")(n - 1) + ln n, n 2)) + frac(op("ln") n, 2) $,
  $ <= (x =1) op("ln") x d x + (frac(op("ln") n, 2 op("ln"))) = [x op("ln") x - x]_1^n + frac(op("ln") n, 2) $,
  $ = n op("ln") n - n + 1 + frac(op("ln") n, 2) . $
))

因此，$n$!$<= n^n e^(- n) sqrt("ne") .$ 为得到 $n$! 的下界，从以下事实出发：对任意 $x_0 >= 1 / 2$ 和任意实数 $rho$

#eqn($ op("ln") x_0 >= frac(1, 2) (op("ln") (x_0 + rho) + op("ln") (x_0 - rho)) => op("ln") x_0 >= integral_(x_0 - 0.5)^(x_0 + 0.5) op("ln") x d x $)

因此，

#eqn($ op("ln") (n!) = op("ln") 2 + op("ln") 3 + dots.c + op("ln") n >= integral^(n + 0.5) op("ln") x d x, $)

由此通过计算可以推出一个下界。$x =1 . 5$

二项式系数的斯特林近似

#eqrows((
  $ binom(n, k) <= (frac(e n, k))^k . $
))

对 $k$! 使用斯特林近似，

#eqrows((
  $ binom(n, k) = frac(n!, (n - k)! k!) <= frac(n^k, k!) tilde.op = (frac(e n, k))^k . $
))

伽马函数

对于 $a > 0$

#eqrows((
  $ Gamma(a) = integral_0^infinity x^(a - 1) e^(-x) d x $,
  $ Gamma(frac(1, 2)) = sqrt(pi), Gamma(1) = Gamma(2) = 1, "且" "对" n >= 2, Gamma(a) = (a - 1) Gamma(a - 1) . $
))

为证明 Γ($a  = ( a -)$ 1)Γ($a -$ 1)，使用分部积分。

#eqn($ integral f(x) g^prime(x) d x = f(x) g(x) - integral f^prime(x) g(x) d x $)

写出 Γ($a  = integral_(x =0)^infinity f ( x ) g^prime ( x ) d x,$，其中 $f ( x ) = x^(a - 1)$ 且 $g^prime ( x ) = e^(- x) .$ 于是，

#eqrows((
  $ Gamma(a) = integral_0^infinity x^(a - 1) e^(-x) d x = [f(x) g(x)]_0^infinity + integral_(x=0)^infinity (a - 1) x^(a - 2) e^(-x) d x $,
  $ = op("lim")_(x -> infinity) x^(a - 1) e^(-x) + (a - 1) Gamma(a - 1) = (a - 1) Gamma(a - 1), $
))

如所断言。

柯西—施瓦茨不等式

#eqn($ (sum_(i=1)^n x_i^2)(sum_(i=1)^n y_i^2) >= (sum_(i=1)^n x_i y_i)^2 $)

在向量形式下，$| x || y | >= x^T y$，该不等式表明两个向量的点积至多等于它们长度的乘积。柯西—施瓦茨不等式是赫尔德不等式在 $p = q$ = 2 时的特例。

杨氏不等式

对于正实数 $p$ 和 $q$，其中 $frac(1, p)$ +$frac(1, q)$ = 1，以及正实数 $x$ 和 $y ,$

#eqn($ frac(1, p) x^p + frac(1, q) y^q >= x y. $)

杨氏不等式的左边 $frac(1, p) x^p + frac(1, q) y^q ,$ 是 $x^p$ 与 $y^q$ 的凸组合，因为 $frac(1, p)$ 与 $frac(1, q)$ 之和为1。$op("ln") ( x )$ 在 $x > 0$ 上是一个凹函数，因此这两个元素的凸组合的对数大于或等于这两个元素的对数的凸组合。

#eqn($ op("ln")(frac(1, p) x^p + frac(1, q) y^q) >= frac(1, p) op("ln")(x^p) + frac(1, q) op("ln")(y^q) = ln(x y). $)

因为对于 $x >=$ 0，$op("ln") x$ 是单调递增函数，$frac(1, p) x^p + frac(1, q) y^q >= x y .$

赫尔德不等式

对于正实数 $p$ 和 $q$ 且 $frac(1, p)$ +$frac(1, q)$ = 1，

#eqn($ sum_(i=1)^n |x_i y_i| <= (sum_(i=1)^n |x_i|^p)^(1 / p) (sum_(i=1)^n |y_i|^q)^(1 / q). $)

令 $x_i^prime$ =$x_i / ( sum_(i =1)^n | x_i |^p )^(1 /p)$ 且 $y_i^prime$ =$y_i / ( sum_(i =1)^n | y_i |^q )^(1 /q) .$。用 $x_i^prime$ 替换 $x_i$、用 $y_i^prime$ 替换 $y_i$ 不改变该不等式。现在 $sum_(i =1)^n | x_i^prime |^p = sum_(i =1)^n | y_i^prime |^q$ = 1，因此只需证明

$i =1 | x_i^prime y_i^prime | <=$ 1。应用杨氏不等式得 $| x_i^prime y_i^prime | <= (| x_i^prime |^p)/p$ +$(| y_i^prime |^q)/q .$。对 $i ,$ 求和，右侧之和为 $frac(1, p)$ +$frac(1, q)$ = 1，完成证明。

对 $a_1 , a_2 , . . . , a_n$ 实数和 $k$ 正整数，

#eqn($ (a_1 + a_2 + dots.c + a_n)^k <= n^(k - 1)(|a_1|^k + |a_2|^k + dots.c + |a_n|^k). $)

使用赫尔德不等式，其中 $p = k$ 且 $q = k/ ( k - 1)$ 1），

#eqrows((
  $ |a_1 + a_2 + dots.c + a_n| <= |a_1 dot 1| + |a_(2^(1/k)) dot 1| + dots.c + |a_n dot 1| $,
  $ <= (sum_(i=1)^n |a_i|^k)^(1/k) (1 + 1 + dots.c + 1)^((k-1)/k), $
))

由此可得当前的不等式。算术平均与几何平均

一组非负实数的算术平均不小于它们的几何平均。对于$a_1 , a_2 , . . . , a_n > 0 ,$

#eqrows((
  $ 1^n  $,
  $ sum a_i >= op("根")(n, a_1 a_2 dots.c a_n). $
))

假设$a_1 >= a_2 >= dots.c >= a_n . n$。我们利用变分方法将证明归约到所有$i =1 a_i$相等的情形。在该情形下，不等式以等号成立。假设$a_1 > a_2 .$。令$epsilon$为正无穷小量。将$epsilon$加到$a_2$上，并从$a_1$中减去$epsilon$，以更接近它们相等的情形。左端$frac(1, n) sum_(i =1)^n a_i$不变。

#eqrows((
  $ (a_1 - epsilon)(a_2 + epsilon) a_3 a_4 dots.c a_n = a_1 a_2 dots.c a_n + epsilon (a_1 - a_2) a_3 a_4 dots.c a_n + O(epsilon^2) $,
  $ > a_1 a_2 dots.c a_n $
))

对足够小的$epsilon > 0.$。因此，这一变化增大了$sqrt(a_1 a_2 dots.c a_n)^n .$。所以，如果变化之后不等式成立，那么变化之前它必定成立。通过继续这一过程，可以使所有$a_i$相等。

用积分近似求和

对于单调递减的$f ( x ),$

#eqn($ integral_(x=m)^(n+1) f(x) d x <= sum_(i=m)^n f(i) <= integral_(x=m-1)^n f(x) d x. $)

见图12.1。因此，

#figimg("12.1", [用积分近似求和], "/figures/ch12_fig12_1.png", width: 86%)

#eqn($ integral_(x=2)^(n+1) frac(1, x^2) d x <= sum_(i=2)^n frac(1, i^2) = frac(1, 4) + frac(1, 9) + dots.c + frac(1, n^2) <= integral_(x=1)^n frac(1, x^2) d x $)

因此$frac(3, 2) - frac(1, n + 1) <= sum_(i = 1)^n frac(1, i^2) <= 2 - frac(1, n) .$

Jensen 不等式

对于凸函数$f ,$

#eqn($ f(frac(1, 2)(x_1 + x_2)) <= frac(1, 2)(f(x_1) + f(x_2)). $)

更一般地，对于任意凸函数$f ,$

#eqn($ f(sum_(i=1)^n alpha_i x_i) <= sum_(i=1)^n alpha_i f(x_i), $)

其中$0 <= alpha_i <=$ 1且$sum_(i = 1)^n alpha_i$ = 1。由此可知，对于任意凸函数$f$和随机变量$x ,$

#eqn($ E(f(x)) >= f(E(x)). $)

我们针对取值$a_1 , a_2 , . . .$且$op("Prob") ( x =)$的离散随机变量$x$证明这一点

#eqn($ f(frac(x_1 + x_2, 2)) <= frac(1, 2)(f(x_1) + f(x_2)). $)

例：令$f ( x )$ =$x^k$，其中$k$为偶数正整数。那么，$f^(prime prime) ( x )$ =$k ( k - 1) x^(k - 2)$，由于$k -$ 2为偶数，对所有$x$该值均为非负，这意味着$f$是凸函数。因此，

#eqn($ E(x) <= E(x^k)^(1/k), $)

由于$t^(frac(1, k))$是$t , t > 0.$的单调函数，因此容易看出，当$k$为奇数时该不等式不一定成立；事实上，对于奇数$k , x^k$并不是凸函数。高斯的尾部

在估计高斯密度的尾部时，下述不等式很有用。其证明使用了一种在多种场合都适用的技巧。对于$t > 0 ,$

#eqn($ integral_t^infinity e^(-x^2) d x <= frac(e^(-t^2), 2 t). $)

证明时，首先写出：$integral_(x = t)^(infinity) e^(- x^2) d x <= integral_(x = t)^infinity frac(x, t) e^(- x^2) d x,$，这利用了$x >= t$位于积分范围内这一事实。后一个表达式可以闭式积分，因为$d ( e^(- x^2) ) = ( - 2 x ) e^(- x^2) d x$，由此得到所需的界。

类似的技术给出下述量的上界

#eqn($ integral_beta^1 (1 - x^2)^alpha d x, $)

其中$beta in [0 , 1]$且$alpha > 0.$只需在积分范围内使用$(1 - x^2 )^alpha <= frac(x, beta) (1 - x^2 )^alpha$，并对最后一个表达式积分即可。

#eqrows((
  $ integral_beta^1 (1 - x^2)^alpha d x <= integral_beta^1 frac(x, beta_2)(1 - x^2)^alpha d x = frac(-1, 2 beta (alpha + 1))(1 - x^2)^(alpha + 1)|_(x = beta)^1 $,
  $ = frac((1 - beta^2)^(alpha + 1), 2 beta (alpha + 1)) $
))


#heading(level: 2)[12.4　概率]

考虑一个实验，例如抛硬币，其结果由随机决定。为了讨论某个特定实验的结果，我们引入随机变量的概念，其取值即为该实验的结果。所有可能结果的集合称为样本空间。如果样本空间是有限的，我们可以为每个结果赋予一个发生概率。在某些样本空间无限的情形下，我们也可以赋予发生概率。对于大于或等于1的整数 $i$，概率 $p ( i )$ =$frac(6, pi^2) frac(1, i^2)$ 就是这样一个例子。赋予概率的函数称为概率分布函数。

在许多情形下，概率分布函数并不存在。例如，在区间\[0,1\]上的均匀概率中，任何特定值的概率都为零。我们所能做的是定义一个概率密度函数 $p ( x )$，使得

#eqn($ op("Prob")(a < x < b) = integral_a^b p(x) d x $)

如果 $x$ 是一个存在密度函数的连续随机变量，则累积分布函数 $f ( a )$ 定义为

#eqn($ f(a) = integral_(-infinity)^a p(x) d x $)

它给出了 $x <= a .$ 的概率


#heading(level: 3)[12.4.1　样本空间、事件与独立性]

#eqn($ "样本空间、事件与独立性" $)

在一种情形中可能有多个相关随机变量。例如，若抛掷 $n$ 枚硬币，则有 $n$ 个随机变量，$x_1 , x_2 , . . . , x_n ,$ 取值 0 和 1，正面为 1，反面为 0。所有可能结果的集合即样本空间为 ${ 0 , 1 }^n .$。事件是样本空间的子集。正面出现奇数次这一事件由 ${ 0 , 1 }^n$ 中所有含奇数个 1 的元素组成。

设 $A$ 和 $B$ 为两个事件。两个事件的联合发生记为 $( A "且" B ) .$。在事件 $B$ 已发生的条件下，事件 $A$ 的条件概率记为 $op("Prob") ( A | B)$)，其由下式给出

#eqn($ op("Prob")(A | B) = frac(op("Prob")(A "且" B), op("Prob")(B)). $)

事件$A$与$B$相互独立，是指一个事件的发生不影响另一个事件的概率。即，$op("Prob") ( A | B )$=$op("Prob") ( A )$，或者等价地，$op("Prob") ( A ∩ B )$=$op("Prob") ( A)$)Prob($B  .$ 两个随机变量$x$与$y$相互独立，是指对于$x$值的每一个可能集合$A$以及$y ,$值的每一个可能集合$B$，事件“$A$属于$x$”和“$B$属于$y$”相互独立。

若一组$n$个随机变量$x_1 , x_2 , . . . , x_n$对于$x_1 , x_2 , . . . , x_n ,$值的所有可能集合$A_1 , A_2 , . . . , A_n$都满足条件，则称它们相互独立

#eqn($ op("Prob")(x_1 in A_1, x_2 in A_2, dots.c, x_n in A_n) = op("Prob")(x_1 in A_1) op("Prob")(x_2 in A_2) dots.c op("Prob")(x_n in A_n). $)

若随机变量是离散的，只需说明对于任意值$a_1 , a_2 , . . . , a_n$

#eqn($ op("Prob")(x_1 = a_1, x_2 = a_2, dots.c, x_n = a_n) = op("Prob")(x_1 = a_1) op("Prob")(x_2 = a_2) dots.c op("Prob")(x_n = a_n). $)

随机变量 $x_1 , x_2 , dots.c , x_n$ 称为两两独立的，如果对任意 $a_i$ 和 $a_j , i != j,$ $op("Prob") ( x_i)$ =$a_i , x_j$ =$a_j$ =$op("Prob") ( x_i)$ =$a_i$)Prob($x_j$ =$a_j  .$ 两两独立但并非相互独立的随机变量 $x_1 , x_2 , x_3$ 的一个例子是：若 $x_1$ 和 $x_2$ 是独立公平硬币抛掷的结果，而 $x_3$ 是一个 ${ 0 , 1 }$ 值随机变量，当 $x_1 = x_2 .$ 时它等于 1

若$( x, y )$是随机向量，并将其归一化为单位向量$(frac(x, sqrt(x^2 + y^2)) , frac(y, sqrt(x^2 + y^2)))$，则各坐标不再独立，因为知道一个坐标$x^2 + y^2$的值就唯一确定了另一个坐标的绝对值。


#heading(level: 3)[12.4.2　期望的线性性]

#eqn($ "期望的线性性" $)

一个重要概念是随机变量的期望。随机变量 $x$ 的期望值 $E ( x ),$ 在离散情形下为 $E ( x )$ =$sum_x "xp" ( x )$，在连续情形下为 $E ( x )$ = $integral^infinity "xp" ( x ) d x$。随机变量之和的期望等于 $-infinity$ 其各自期望之和。期望的线性性直接由定义得出，且不要求独立性。


#heading(level: 3)[12.4.3　并集界]

#eqn($ "并集界" $)

设 $A_1 , A_2 , . . . , A_n$ 为事件。事件并集的概率由布尔公式给出。

#eqn($ op("Prob")(A_1  ∪  A_2  ∪  dots.c  ∪  A_n) = sum_(i=1)^n op("Prob")(A_i) - sum_(i<j) op("Prob")(A_i "且" A_j) + sum_(i<j<k) op("Prob")(A_i "且" A_j "且" A_k) - dots.c $)

通常我们只需要事件并集概率的一个上界，并使用

#eqn($ op("Prob") ( A_1  ∪  A_2  ∪  dots.c A_n ) <= sum_(i =1)^n op("Prob") ( A_i ) $)

这个上界称为并集界。


#heading(level: 3)[12.4.4　指示变量]

#eqn($ "指示变量" $)

一个有用的工具是指示变量，它取值为0或1，用以表示某一量是否存在。指示变量在确定子集的期望大小方面很有用。给定整数${ 1 , 2 , dots.c , n } ,$的一个随机子集，该子集的期望大小即为$x_1 + x_2 + dots.c + x_n$的期望值，其中$x_i$是指示变量，当$i$属于该子集时取值为1。

例：考虑$n$个整数的一个随机排列。定义指示函数$x_i$ = 1，若排列中第$i^"th"$个整数为$i .$。不动点的期望数目由下式给出

#eqn($ E ( sum^n x_i ) = sum^n E ( x_i ) = n frac(1, n) = 1 . $)

注意，$x_i$并不相互独立。$i =1$但$i =1$期望的线性性仍然适用。

例：考虑随机图 $G ( n, p ).$ 中度数为 $d$ 的顶点数的期望。度数为 $d$ 的顶点数是 $n$ 个指示随机变量之和，每个顶点对应一个，若该顶点的度数为 $d .$ 则取值为一。期望等于这 $n$ 个指示随机变量的期望之和，而这只是其中之一的期望的 $n$ 倍。因此，度数为 $d$ 的顶点数的期望为 $n binom(n, d) p^d (1 - p )^(n - d) .$。


#heading(level: 3)[12.4.5　方差]

除了随机变量的期望值之外，另一个重要参数是方差。随机变量 $x ,$ 的方差记为 var($x$，或常记为 $sigma^2 ( x )$，即 $E ( x - E ( x ))^2$，它度量随机变量可能接近其期望值的程度。标准差 $sigma$ 是方差的平方根。$sigma$ 的单位与 $x .$ 的单位相同。

由期望的线性性

#eqn($ sigma^2 = E ( x - E ( x ))^2 = E ( x^2 ) - 2 E ( x ) E ( x ) + E^2 ( x ) = E ( x^2 ) - E^2 ( x ) . $)

对于概率分布 $op("Prob") ( x)$ = $i$ = $frac(6, pi^2) frac(1, i^2) E ( x )$ = $infinity .$，概率分布 $op("Prob") ( x)$ = $i$ = $c frac(1, i^3)$ 与 $op("Prob") ( x_i)$ = $2^i$ = $frac(1, 4^i)$ 具有有限期望但无限方差。


#heading(level: 3)[12.4.6　独立随机变量之和的方差]

#eqn($ "独立随机变量之和的方差" $)

一般而言，和的方差并不等于方差之和。然而，如果 $x$ 与 $y$ 独立，那么 $E("xy") = E(x) E(y)$ 与

#eqn($ "var" ( x + y ) = "var" ( x ) + "var" ( y ) . $)

为了说明这一点

#eqrows((
  $ "var" ( x + y ) = E ( ( x + y )^2 ) - E^2 ( x + y ) $,
  $ = E ( x^2 ) + 2 E ( "xy" ) + E ( y^2 ) - E^2 ( x ) - 2 E ( x ) E ( y ) - E^2 ( y ) . $
))

由独立性可知，$2 E("xy") - 2 E(x) E(y) = 0$ 与

#eqrows((
  $ "var" ( x + y ) = E ( x^2 ) - E^2 ( x ) + E ( y^2 ) - E^2 ( y ) $,
  $ = "var" ( x ) + "var" ( y ) . $
))

更一般地，如果 $x_1, x_2, dots.c, x_n$ 是两两独立的随机变量，那么

#eqn($ "var"(x_1 + x_2 + dots.c + x_n) = "var"(x_1) + "var"(x_2) + dots.c + "var"(x_n). $)

要使和的方差等于方差之和，只需两两独立，而不需要完全独立。


#heading(level: 3)[12.4.7　中位数]

人们常常计算随机变量的平均值，以感受该变量的量级。当该变量的概率分布为高斯分布或其方差较小时，这是合理的。然而，如果存在离群值，平均值可能会被离群值扭曲。计算期望值的另一种选择是计算中位数，即概率一半在其上、一半在其下的值。


#heading(level: 3)[12.4.8　中心极限定理]

#eqn($ "中心极限定理" $)

设 $s = x_1 + x_2 + dots.c + x_n$ 为 $n$ 个独立随机变量之和，其中每个 $x_i$ 的概率分布为

#eqrows((
  $ 0 "其中概率为" 0.5 $,
  $ x_i = . $,
  $ 1 "其中概率为" 0.5 $
))

每个 $x_i$ 的期望值为 $2^1$，方差为

#eqn($ sigma_i^2 = (frac(1, 2) - 0)^2 frac(1, 2) + (frac(1, 2) - 1)^2 frac(1, 2) = frac(1, 4). $)

$s$ 的期望值是 $n/2$，由于各变量相互独立，和的方差等于各变量方差之和，因此为 $n/4._sqrt(n)$。$s$ 围绕其均值的集中程度取决于 $s$ 的标准差，即 $2$。当 $n$ 等于 100 时，$s$ 的期望值为 50，标准差为 5，是均值的 10%。对于 $n = 10,000$，$s$ 的期望值为 5,000，标准差为 50，是均值的 1%。注意，随着 $n$ 增大，标准差增大，但标准差与均值之比趋于零。更一般地，如果 $x_i$ 独立同分布，且每个的标准差为 $sigma$，那么 $x_1 + x_2 + dots.c + x_n$ 的标准差为 $sqrt(n sigma)$。因此，$(x_1 + x_2 + dots.c + x_n)/sqrt(n)$ 的标准差为 $sigma$。中心极限定理给出了更强的断言：事实上，$(x_1 + x_2 + dots.c + x_n)/sqrt(n)$ 服从标准差为 $sigma$ 的高斯分布。

定理12.2 假设 $x_1, x_2, dots.c, x_n$ 是一列独立同分布的随机变量，每个变量的均值为 $µ$，方差为 $sigma^2 .$。随机变量

#eqn($ frac(1, sqrt(n)) (x_1 + x_2 + dots.c + x_n - n µ) $)

的分布收敛于均值为0、方差为 $sigma^2 .$ 的高斯分布的分布


#heading(level: 3)[12.4.9　概率分布]

#eqn($ "概率分布" $)

高斯分布或正态分布

正态分布为

#eqn($ frac(1, sqrt(2 pi sigma)) e^(-frac(1, 2) frac((x - m)^2, sigma^2)) $)

其中 $m$ 是均值，$sigma^2$ 是方差。系数 $frac(1, sqrt(2 pi sigma))$ 使该分布的积分为一。如果我们以距均值的标准差 $sigma$ 为单位来度量距离，那么均值为零、方差为一的标准正态分布 $phi ( x )$ 为

#eqn($ phi(x) = frac(1, sqrt(2 pi)) e^(-frac(1, 2) x^2). $)

标准表给出了该积分的值

#eqn($ integral_0^t phi(x) d x $)

由这些值，可以计算均值为 $m$、方差为 $sigma^2 .$ 的正态分布的概率积分

一般高斯分布

到目前为止，我们已经在$R^d .$中见过球面高斯密度。球面一词表示密度的等值面是球面。如果$R^d$中的随机向量$y$具有零均值的球面高斯密度，那么$y_i$与$y_j , i != j,$相互独立。然而，在许多情形下，变量之间是相关的。为了对这类高斯分布建模，所用的等值面是椭球面而不是球面。

对于随机向量$x ,$，$x_i$与$x_j$的协方差为$E ( ( x_i - µ_i )( x_j - µ_j ) ) .$。我们将这些协方差列在一个称为协方差矩阵的矩阵中，记作$Sigma .^47$。由于$x$和$µ$是列向量，$( x - µ )( x - µ )^T$是一个$d times d$矩阵。矩阵或向量的期望是指按分量取期望。

#eqn($ Sigma = E((x - µ)(x - µ)^T). $)

均值为$µ$、协方差矩阵为正定矩阵Σ的通用高斯密度为

#eqn($ f(x) = frac(1, sqrt(2 pi)^d op("det")(Sigma)) op("exp")(-frac(1, 2) (x - µ)^T Sigma^(-1) (x - µ)) . $)

为计算高斯分布的协方差矩阵，代入 $y$ = Σ $- 1 / 2 ( x - µ ) .$，并注意正定对称矩阵存在平方根：

#eqrows((
  $ E((x - µ)(x - µ)^T) = E(Sigma^(1/2) "yy"^T Sigma^(1/2)) $,
  $ = Sigma^(1/2) (E("yy"^T)) Sigma^(1/2) = Sigma . $
))

$y$ 的密度是单位方差、零均值的高斯分布，因此 $E ( "yy"^T ) = I.$

伯努利试验与二项分布

伯努利试验有两个可能的结果，称为成功或失败，其概率分别为 $p$ 和 $1 - p ,$。若有 $n$ 次独立伯努利试验，则恰好成功 $k$ 次的概率由二项分布给出

#eqrows((
  $ mat(delim: "(", n  k n - k)) $,
  $ B(n, p) = p (1 - p) $,
  $ k $
))

二项分布 $B ( n, p)$) 的均值和方差分别为 np 和 np $(1 - p ) ,$。由期望的线性性，二项分布的均值为 $"np" ,$。其方差为 $"np" (1 - p )$，因为独立随机变量之和的方差等于它们方差之和。

设 $x_1$ 为 $n_1$ 次试验中的成功次数，并设 $x_2$ 为 $n_2$ 次试验中的成功次数。成功次数之和 $x_1 + x_2 ,$ 的概率分布与 $B ( n_1 + n_2 , p ).$ 在 $n_1 + n_2$ 次试验中获得 $x_1 + x_2$ 次成功的分布相同。因此，$B ( n_1 , p ) + B ( n_2 , p )$ =

当 $p$ 为常数时，$G ( n, p)$) 中顶点的期望度随 $n .$ 增大。例如，在 $G ( n, frac(1, 2) ) ,$ 中，一个顶点的期望度为 $( n - 1) / 2.$。在许多应用中，我们关注 $G ( n, p )$ 的情形，其中 $p$ =$d/n ,$ 且 $d$ 为常数；即图的期望度为与 $n .$ 无关的常数 $d$。当 $n$ 趋于无穷时保持 $d$ =$"np"$ 为常数，二项分布

#eqrows((
  $ mat(delim: "(", n  k n - k)) $,
  $ op("Prob")(k) = p (1 - p) $,
  $ k $
))

趋近于泊松分布

#eqn($ op("Prob")(k) = frac((n p)^k, k !) e^(-n p) = frac(d^k, k !) e^(-d) . $)

$(1 - frac(1, n))^(n - k) tilde.op = e^(-1)$ 用 $n - k tilde.op = n , binom(n, k) tilde.op = frac(n^k, k !) ,$ 近似二项分布；为看清这一点，假设 $k$ =$o(n)$ 并使用近似

#eqrows((
  $ mat(delim: "(", n  k n - k) mat(delim: "(",   n - d)^k)) $,
  $ op("lim")_((n -> infinity)) mat(delim: "(", n  k) p^k (1 - p)^(n - k) = frac(n^k, k !) frac(d, n)^k (1 - frac(d, n))^(n - k) = frac(d^k, k !) e^(-d) .) $,
  $ n -> infinity $
))

注意，当 $p$ =$frac(d, n) ,$，其中 $d$ 是独立于 $n ,$ 的常数时，二项分布的概率在 $k > d,$ 时迅速下降，并且除 $k .$ 的某些有限个取值外，本质上为零。这为 $k$ =$o(n)$ 假设提供了依据。因此，泊松分布是一个很好的近似。

泊松分布

泊松分布描述在单位时间内平均发生率为$lambda .$时，单位时间内发生$k$个事件的概率。把单位时间分成$n$段。当$n$足够大时，每一段都足够小，使得同一段内发生两个事件的概率可以忽略。泊松分布给出单位时间内发生$k$个事件的概率，并且可以通过取极限$n -> infinity .$由二项分布推导得到。

令$p = frac(lambda, n) .$。那么

#eqrows((
  $ op("Prob")("单位时间内有"k"次成功") = op("lim")_(n -> infinity) (k n) (frac(lambda, n))^k (1 - frac(lambda, n))^(n - k) $,
  $ = op("lim")_(n -> infinity) frac(n (n - 1) dots.c (n - k + 1), k k!) (frac(lambda, n))^k (1 - frac(lambda, n))^n (1 - frac(lambda, n))^(- k) $,
  $ = op("lim")_(n -> infinity) frac(lambda^k, k!) e^(- lambda) $
))

当 $n$ 趋于无穷大时，二项分布 $p ( k ) = binom(n, k) p^k (1 - p )^(n - k)$ 变为泊松分布 $p ( k ) = e^(- lambda) lambda^k / (k !) .$。泊松分布的均值和方差的值均为 $lambda .$。如果 $x$ 和 $y$ 分别是均值为 $lambda_1$ 和 $lambda_2$ 的分布中的泊松随机变量，那么 $x + y$ 是均值为 $m_1 + m_2 .$ 的泊松变量。对于较大的 $n$ 和较小的 $p$，二项分布可以用泊松分布近似。

均值为 $"np"$、方差为 $"np" (1 - p )$ 的二项分布可以用均值为 $"np"$、方差为 $"np" (1 - p ).$ 的正态分布近似。中心极限定理告诉我们，在极限情况下存在这样的近似。如果 $"np"$ 和 $n (1 - p )$ 都大于 10 且 $k$ 不极端，则该近似效果良好。因此，

#eqrows((
  $ (n) (frac(1, 2))^k (frac(1, 2))^(n - k) tilde.op_(frac(1, sqrt(pi n / 2))) = e^(- frac((n / 2 - k)^2, 1 / (2^n 2))) . $,
  $ k^(frac(1, pi n / 2)) $
))

只要 $k$ 是 Θ($n .$，该近似就极为出色。泊松近似

#eqrows((
  $ (n) p^k (1 - p)^k tilde.op = e^(- "np") frac(("np")^k, k!) $,
  $ k $
))

对于中心值和尾部值，即使 $p = 1 / 2.$，该近似也会偏离。该近似

#eqn($ (k n) p^k (1 - p)^(n - k) tilde.op = frac(1, sqrt(pi p n e))^(- frac((p n - k)^2, p n)) $)

在 $p = 1 / 2$ 时表现良好，但对于 $p .$ 的其他值则会偏离。

根据给定概率分布 $a$ 生成随机数

假设要生成一个概率密度为 $p ( x)$) 的随机变量，其中 $p ( x )$ 是连续的。设 $P ( x )$ 为 $x$ 的累积分布函数，并设 $u$ 为在区间 \[0,1\] 上具有均匀概率密度的随机变量。那么随机变量 $x = P^(- 1) ( u )$ 的概率密度为 $p ( x ).$

例：对于柯西密度函数，其累积分布函数为

#eqn($ P(x) = integral_(t = -infinity)^x frac(1, pi) frac(1, 1 + t^2) "dt" = frac(1, 2) + frac(1, pi) op("tan")^(-1)(x) . $)

令 $u$ = $P(x)$ 并解出 $x$，得 $x$ = $op("tan")(pi(u - frac(1, 2))) .$。因此，要利用柯西分布生成一个随机数 $x >=$ 0，可均匀生成 $u, 0 <= u <=$ 1，并计算 $x$ = tan $(pi(u - frac(1, 2))) .$。$x$ 的值从 $-infinity$ 到 $infinity$ 变化，且 $P(0) = 1 / 2.$


#heading(level: 3)[12.4.10　贝叶斯法则与估计量]

#eqn($ "贝叶斯法则与估计量" $)

贝叶斯法则

贝叶斯法则将给定 $B$ 时 $A$ 的条件概率与给定 $A .$ 时 $B$ 的条件概率联系起来。

#eqn($ op("Prob")(A | B) = frac(op("Prob")(B | A) op("Prob")(A), op("Prob")(B)) $)

假设已知 $A$ 的概率，并想知道在已知 $B$ 已发生的情况下该概率如何变化。$op("Prob")(A)$ 称为先验概率。条件概率 $op("Prob")(A | B)$ 称为后验概率，因为我们知道 $B$ 已发生后 $A$ 的概率。

下面的例子说明，如果某种情况很罕见，即使测试非常准确，也常常会给出错误的答案。

例：设 $A$ 表示某产品有缺陷的事件，设 $B$ 表示检测结果表明某产品有缺陷的事件。设 $op("Prob")(B | A)$ 为假定该产品有缺陷时检测结果表明其有缺陷的概率，并设 $op("Prob")(B | A)$¯ 为产品实际上没有缺陷时检测结果表明其有缺陷的概率。

若检测结果表明产品有缺陷，那么该产品有缺陷的概率 $op("Prob")(A | B)$ 是多少？假设 $op("Prob")(A) = 0.001, op("Prob")(B | A) = 0.99,$ 且 $op("Prob")(B | A) = 0.02.$¯ 那么

#eqrows((
  $ op("Prob")(B) = op("Prob")(B | A) op("Prob")(A) + op("Prob")(B | bar(A)) op("Prob")(bar(A)) $,
  $ = 0.99 times 0.001 + 0.02 times 0.999 $,
  $ = 0.02087 $
))

以及

#eqn($ op("Prob")(A | B) = frac(op("Prob")(B | A) op("Prob")(A), op("Prob")(B)) approx frac(0.99 times 0.001, 0.0210) = 0.0471 $)

尽管当产品有缺陷时该检测未能检出缺陷产品的概率仅为1%，而当产品没有缺陷时该检测声称其有缺陷的概率也仅为2%，但当检测表明某产品有缺陷时，该检测正确的概率却只有4.7%。这是由于缺陷产品的出现频率很低所致。

先验、后验和似然这几个词都来自贝叶斯定理。

#eqrows((
  $ "后验" = frac("似然度" times "先验", "归一化常数") $,
  $ op("Prob")(A | B) = frac(op("Prob")(B | A) op("Prob")(A), op("Prob")(B)) $
))

后验概率是在给定 $B .$ 条件下 $A$ 的条件概率。似然是条件概率 $op("Prob") ( B | A ) .$

无偏估计量

考虑来自均值为 $µ$、方差为 $sigma^2 .$ 的高斯分布的 $n$ 个样本 $x_1 , x_2 , dots.c , x_n$。对于该分布，$m$ =$1/n ( x_1 + x_2 + dots.c + x_n )$ 是 $µ,$ 的无偏估计量，这意味着 $E ( m )$ =$µ$，并且 $1/n sum_(i =1)^n ( x_i - µ )^2$ 是 $sigma^2 .$ 的无偏估计量。然而，如果 $µ$ 未知并用 $m ,$ 近似，那么 $1/(n - 1) sum_(i =1)^n ( x_i - m )^2$ 是 $sigma^2 .$ 的无偏估计量

最大似然估计 MLE

假设随机变量 $x$ 的概率分布依赖于参数 $r$。由于 $r$ 是参数而非随机变量，我们稍微滥用记号，将 $x$ 的概率分布记为 $p(x|r)$。这是当 $r$ 实际上就是参数值时观测到 $x$ 的似然。最大似然估计量 MLE 的职责是在观测到随机变量 $x$ 的取值后找出最佳的 $r$。在已知我们观测到 $x$ 的条件下，$r$ 作为参数值的似然记为 $L(r|x)$。这同样不是概率，因为 $r$ 是参数而非随机变量。然而，如果我们把它当作条件概率来应用贝叶斯规则，就得到

#eqn($ L(r | x) = frac(op("Prob")(x | r) op("Prob")(r), op("Prob")(x)) . $)

现在，假设 $op("Prob") ( r )$ 对所有 $r .$ 都相同。分母 $op("Prob") ( x )$ 是观测到 $x$ 的绝对概率，并且与 $r .$ 无关。因此，要使 $cal(L) ( r | x ),$ 最大化，我们只需最大化 $op("Prob") ( x | r ).$。在某些情况下，人们对分布 $op("Prob") ( r ).$ 已有先验猜测。这被称为“先验”，在这种情况下，我们称 $op("Prob") ( x | r )$ 为后验，并试图使其最大化。

例：考虑将一枚硬币抛掷100次。假设出现62次正面和38次反面。硬币被抛掷时出现正面的概率的最大似然值是多少？在这种情况下，它是 $r = 0 . 62.$。如果一次试验中出现正面的未知概率为 $r$，那么我们得到62次正面的概率是

#eqrows((
  $ (100)_(62 38) $,
  $ op("Prob")(62 "次正面" | r) = r (1 - r) . $,
  $ 62 $
))

该量在$r$=$0.62.$时达到最大。要看出这一点，对$r^62 (1 - r)^38$关于$r$求导。该导数在$r = 0.$ 62处为零，且二阶导数为负，表明此处是最大值。因此，$r$=$0.62$是单次试验中出现正面的概率的最大似然估计量。


#heading(level: 2)[12.5　尾概率界]


#heading(level: 3)[12.5.1　Chernoff 界]

#eqn($ "Ch" "er" "否" "ff" "Bo" "un" "ds" $)

马尔可夫不等式给出了非负随机变量超过某值$a.$的概率上界。

#eqn($ p(x >= a) <= frac(E(x), a) . $)

或

#eqn($ p(x >= a E(x)) <= frac(1, a) $)

如果还知道方差$sigma^2,$，那么利用切比雪夫不等式可以给出随机变量偏离其期望值超过$a$个标准差的概率上界。令$m = E(x).$，则切比雪夫不等式表明：

#eqn($ p(|x - m| >= a sigma) <= frac(1, a^2) $)

如果随机变量$s$是$n$个具有有限方差的独立随机变量$x_1, x_2, dots.c, x_n$之和，那么可以得到更好的界。这里我们关注的是这$n$个独立变量为二项分布变量的情形。下一节我们考虑更一般的情形，即独立随机变量来自任何具有有限方差的分布。

设 $x_1 , x_2 , dots.c , x_n$ 为相互独立的随机变量，其中

#eqrows((
  $ 0 op("Prob") 1 - p $,
  $ x_i = . $,
  $ 1 op("Prob") p $
))

考虑和 $s$ =$sum^n x_i .$。这里每个 $x_i$ 的期望值为 $p$，并且由期望的线性性，和的 $i =1$ 期望值为 $m =$ np。Chernoff界给出了和 $s$ 超过 $(1 + delta ) m$ 或小于 $(1 - delta ) m .$ 的概率的上界。我们在下面将这些界表述为定理12.3和定理12.4，并给出证明。

定理12.3 对任意 $delta > 0 , op("Prob") ( s > (1 + delta ) m ) < ( frac(e^delta, (1+ delta )^(1+ delta )) )^m$

定理12.4 设 $0 < gamma <=$ 1，则 $op("Prob") ( s < (1 - gamma ) m ) < ( frac(e^(- gamma), (1+ gamma )^(1+ gamma )) )^m < e^(- frac(gamma^2 m, 2)) .$

证明（定理12.3）：对任意 $lambda > 0,$，函数 $e^(lambda x)$ 是单调的。因此，

#eqn($ op("Prob")(s > (1 + delta) m) = op("Prob")(e^(lambda s) > e^(lambda (1 + delta) m)) . $)

对所有 $x ,$，$e^(lambda x)$ 非负，因此我们可以应用马尔可夫不等式得到

#eqn($ op("Prob")(e^(lambda s) > e^(lambda (1 + delta) m)) <= e^(-lambda (1 + delta) m) E(e^(lambda s)) . $)

由于 $x_i$ 相互独立，

#eqrows((
  $ E(e^(lambda s)) = E( e^(lambda sum_(i=1)^n x_i) ) = E( product_(i=1)^n e^(lambda x_i) ) = product_(i=1)^n E(e^(lambda x_i)) $,
  $ = product_(i=1)^n ( e^lambda p + 1 - p ) = product_(i=1)^n ( p ( e^lambda - 1 ) + 1 ) . $
))

利用 $1 + x < e^x$ 且 $x = p ( e^lambda -)$ 1) 这一不等式，可得

#eqn($ E(e^(lambda s)) < product_(i=1)^n e^(p ( e^lambda - 1 )) . $)

因此，对所有 $lambda > 0$

#eqrows((
  $ op("Prob")( s > (1 + delta) m ) <= op("Prob")( e^(lambda s) > e^(lambda (1 + delta) m) ) $,
  $ <= e^(-lambda (1 + delta) m) E_n(e^(lambda s)) $,
  $ <= e^(-lambda (1 + delta) m) product_(i=1) e^(p ( e^lambda - 1 )) . $
))

令 $lambda$ = ln(1 +$delta$

#eqrows((
  $ op("Prob")(s > (1 + delta)m) <= (e^(-ln(1 + delta)))^((1 + delta)m) product_(i=1)^n e^(p(e^(ln(1 + delta)) - 1)) $,
  $ <= (frac(1, 1 + delta))^((1 + delta)m) product_(i=1)^n e^(p delta) $,
  $ <= (frac(1, (1 + delta_delta)))^((1 + delta)m) e^(n p delta) $,
  $ <= (frac(e^delta, (1 + delta)^(1 + delta)))^m . $
))

为简化定理12.3中的界，注意到

#eqn($ (1 + delta) ln(1 + delta) = delta + frac(delta^2, 2) - frac(delta^3, 6) + frac(delta^4, 12) - dots.c . $)

因此

#eqn($ (1 + delta)^(1 + delta) = e^(delta + frac(delta^2, 2) - frac(delta^3, 6) + frac(delta^4, 12) - dots.c) $)

从而

#eqn($ frac(e^delta, (1 + delta)^(1 + delta)) = e^(-frac(delta^2, 2) + frac(delta^3, 6) - dots.c) . $)

于是，该界简化为

#eqn($ op("Prob")(s < (1 + delta)m) <= e^(-frac(delta^2, 2)m + (frac(3, delta_6)) m - dots.c). $)

当 $delta$ 较小时，概率随 $delta^2 .$ 呈指数下降

当 $delta$ 较大时，还可以作另一种简化。首先

#eqn($ op("Prob")(s > (1 + delta)m) <= (frac(e^delta, (1 + delta)^(1 + delta)))^m <= (frac(e, 1 + delta))^((1 + delta)m) $)

若 $delta > 2 e -$ 1，则用 $2 e -$ 1 替换分母中的 $delta$，可得

#eqn($ op("Prob")(s > (1 + delta)m) <= 2^(-(1 + delta)m). $)

定理12.3给出了和在显著大于其均值时的概率界。现在我们来证明定理12.4，给出和显著小于其均值时的概率界。

证明（定理12.4）：对任意 $lambda > 0$

#eqn($ op("Prob")(s < (1 - gamma)m) = op("Prob")(-s > -(1 - gamma)m) = op("Prob")(e^(-lambda s) > e^(-lambda(1 - gamma)m)). $)

应用马尔可夫不等式

#eqn($ op("Prob")(s < (1 - gamma)m) < frac(E(e^(-lambda x)), e^(-lambda(1 - gamma)m)) < (frac(product^(n) E(e^(-lambda X_i)), e^(-lambda(1 - gamma)m)))^(i=1) $)

现在

#eqn($ E(e^(-lambda x_i)) = p e^(-lambda) + 1 - p = 1 + p(e^(-lambda) - 1) + 1. $)

因此，

#eqn($ op("Prob")(s < (1 - gamma) m) < (frac(i=1 [1 + p(e^(-lambda) - 1)], e^(-lambda (1 - gamma) m))) product^n . $)

由于 $1 + x < e^x$

#eqn($ op("Prob")(s < (1 - gamma) m) < frac(e^("np"(e^(-lambda) - 1)), e^(-lambda (1 - gamma) m)) . $)

令 $lambda$ = ln $frac(1, 1 - gamma)$

#eqrows((
  $ op("Prob")(s < (1 - gamma) m) < frac(e^("np"(1 - gamma - 1)), (1 - gamma)_(-gamma)^((1 - gamma) m)) $,
  $ < (frac(e^(-gamma), (1 - gamma)^(1 - gamma)))^m . $
))

但对于 $0 < gamma <=$ 1，$(1 - gamma)^(1 - gamma) > e^(-gamma + frac(2, gamma_2)) .$ 要看出这一点，注意

#eqrows((
  $ (1 - gamma) ln(1 - gamma) = (1 - gamma)(-gamma - frac(gamma^2, 2) - frac(gamma^3, 3) - dots.c) $,
  $ = -gamma - frac(gamma^2, 2) - (frac(gamma^3, 3) - gamma frac(gamma^3, 3)) - dots.c + gamma^2 + (frac(gamma^3, 2) - gamma frac(gamma^3, 2)) + frac(gamma^4, 3) + dots.c $,
  $ = -gamma + gamma^2 - frac(3 gamma^2, 2) + (frac(gamma^3, 2) - frac(gamma^3, 3)) + dots.c $,
  $ = -gamma + (frac(gamma^2, 2) - gamma frac(gamma^2, 2)) + frac(gamma^3, 6) + dots.c $,
  $ >= -gamma + frac(gamma^2, 2) . $
))

由此可得

#eqn($ op("Prob")(s < (1 - gamma) m) < (frac(e^(-gamma), (1 - gamma)^(1 - gamma)))^m < e^(-frac(m gamma^2, 2)) . $)


#heading(level: 3)[12.5.2　更一般的尾界]

#eqn($ "更一般的尾部界" $)

本节的主要目的是更详细地陈述第2章的 Master Tail 界定理，给出其证明，并推导该章表格中提到的其他尾部不等式。回想一下，Markov 不等式仅根据期望值来界定非负随机变量 $x$ 的尾部概率。对于 $a > 0,$

#eqn($ op("Pr")(x > a) <= frac(E(x), a) . $)

随着 $a$ 增大，该界以 $1 /a .$ 的速率下降。已知 $x ,$ 的二阶矩时，回想一下，Chebyshev 不等式不假定 $x$ 是非负随机变量，它给出的尾部界以 $1 /a^2$ 的速率下降。

#eqn($ op("Pr")(|x - E(x)| >= a) <= frac(E((x - E(x))^2), a^2). $)

更高阶矩可以通过应用这两个定理中的任一个来得到界。例如，如果 $r$ 是非负偶整数，那么即使 $x$ 取负值，$x^r$ 也是非负随机变量。将 Markov 不等式应用于 $x^r ,$

#eqn($ op("Pr")(|x| >= a) = op("Pr")(x^r >= a^r) <= frac(E(x^r), a^r), $)

一个随$1 /a^r .$而下降的界。$r ,$越大，下降速率越快，但应用该技术需要对$E ( x^r )$的界。

对于随机变量$x$，它是大量独立随机变量$x_1 , x_2 , dots.c , x_n$之和，可以导出高偶数$r .$时$E(x^r)$)的界。大量独立随机变量之和出现在许多情形中。例如，$x_i$可以是第$i^"th"$个消费者购买的商品数量、通过网络发送的第$i^"th"$条消息的长度，或大型数据库中第$i^"th"$条记录是否具有某种性质的指示随机变量。每个$x_i$由一个简单的概率分布建模。高斯分布、指数概率密度（在任意$t > 0$处为$e^(-t) ,$）或二项分布通常分别用于这里的三个例子。如果$x_i$具有0-1分布，则可以使用第12.5.1节中描述的Chernoff界来界定$x = x_1 + x_2 + dots.c + x_n .$的尾部。但指数随机变量和高斯随机变量是无界的，因此第12.5.1节中使用的证明技术不适用。然而，这两种分布的矩的良好界是已知的。事实上，对任意整数 $s > 0,$，单位方差高斯分布和指数分布的 $s^"th"$ 阶矩都至多为 $s$！

给定各个 $x_i$ 的矩的界，下面的定理给出了它们之和的矩界。我们利用该定理不仅为 0-1 随机变量之和，也为高斯、指数、泊松等随机变量之和推导尾部界。

尾部界的黄金标准是独立同分布随机变量 $x_1 , x_2 , dots.c , x_n$ 的中心极限定理，这些随机变量均值为零、方差为 $op("Var") ( x_i ) = sigma^2$，该定理指出当 $n ->infinity$ 时，$x$ = $( x_1 + x_2 + dots.c + x_n ) / sqrt(n)$ 的分布趋近于均值为零、方差为 $sigma^2 .$ 的高斯密度。粗略地说，这意味着在极限情形下，$x$ = $( x_1 + x_2 + dots.c + x_n ) / sqrt(n)$ 的尾部由方差为 $sigma^2 .$ 的高斯分布的尾部所界定。但该定理只在极限下成立，而我们证明的是一个对任意 $n .$ 都成立的界。

在下面的定理中，$x$ 是 $n$ 个相互独立、未必同分布的随机变量 $x_1 , x_2 , . . . , x_n ,$ 之和，每个随机变量均值为零、方差至多为 $sigma^2 .$。由中心极限定理，$x$ 的概率密度在极限下趋于方差至多为 $n sigma^2 .$ 的高斯分布的概率密度。在极限意义下，这意味着对某个常数 $c.$，尾部概率 $op("Pr") ( | x | > a )$ 的上界为 $"ce"^(- a^2 / (2 n sigma^2 ))$。下面的定理假设更高阶矩有界，并断言尾部概率的定量上界为 $3 e^(- a^2 / (12 n sigma^2 ))$，这不仅在极限下成立，而且对每个 $n .$ 都成立。我们将应用该定理来获得高斯分布、二项分布和幂律分布随机变量之和的尾部界。

定理12.5 设$x = x_1 + x_2 + dots.c + x_n ,$，其中$x_1 , x_2 , . . . , x_n$是相互$sqrt(2) n sigma^2 ]$独立的零均值随机变量，方差至多为$sigma^2 .$。假设$a in [0 ,$，$s <= n sigma^2 / 2$为正偶数，且对于$r = 3 , 4 , . . . , s .$有$| E ( x_i^r ) | <= sigma^2 r$!$,$。那么，

#eqn($ op("Pr")(|x_1 + x_2 + dots.c x_n| >= a) <= (frac(2 s n sigma^2, a^2))^(s/2). $)

若进一步有$s >= a^2 / (4 n sigma^2 ) ,$，则我们亦有：

#eqn($ op("Pr")(|x_1 + x_2 + dots.c x_n| >= a) <= 3 e^(-a^2 / (12 n sigma^2)). $)

证明：我们先证明对任意正偶数$r$，$E ( x^r )$的一个上界，然后如前所述使用马尔可夫不等式。展开$( x_1 + x_2 + dots.c + x_n )^r .$

#eqrows((
  $ (x_1 + x_2 + dots.c + x_n)^r = sum (r) x_1^(r_1) x_2^(r_2) dots.c x_n^(r_n) $,
  $ r, r, dots.c, r_n $,
  $ = sum frac(1 r^2 !, r_1 ! r_2 ! dots.c r_n !) x_1^(r_1) x_2^(r_2) dots.c x_n^(r_n) $
))

其中$r_i$遍历所有和为$r.$的非负整数。由独立性

#eqn($ E(x^r) = sum frac(r !, r_1 ! r_2 ! dots.c r_n !) E(x_1^(r_1)) E(x_2^(r_2)) dots.c E(x_n^(r_n)). $)

若某项中任意 $r_i$ = 1，则该乘积为零，因为 $E ( x_i )$ = 0。此后假定 $( r_1 , r_2 , . . . , r_n )$ 遍历由非零 $r_i$ 组成且总和为 $r$ 的集合，其中每个非零 $r_i$ 至少为二。每个集合中非零 $r_i$ 至多有 $r/ 2$ 个。由于 $| E ( x_i^r_i ) | <= sigma^2 r_i$!

#eqn($ E(x^r) <= r! sum_(r_1, r_2, dots.c, r_n) sigma^(2("非零" r_i "的个数")) . $)

将求和式中满足 $t$ =$1 , 2 , . . . , r/ 2.$ 时 $r_i$ 非零的 $t$ 项归并。基数为 $t .$ 的 ${ 1 , 2 , . . . , n }$ 的子集有 $( n_t )$ 个。一旦某个子集被固定为 $t$ 个其中 $r_i ,$ 非零的 $i$ 值的集合，则每个 $r_i >= 2 .$ 都……也就是说，先给每个 $r_i$ 分配两个，然后 $( r - 2 t_(t - 1) + t - 1 )$ 将剩余的 $( (t - 1)^(r - t - 1) ) .$ 任意分配给 $op("tr")_i$。因此，$r - 2 t$ 到 $op("tr")_i$ 的分配。这种分配的数量正是

#eqrows((
  $ r^(r/2) (n)^((r-t-1)/2t) $,
  $ E(x) <= r! sum f(t), "其中" f(t) = sigma . $,
  $ t=1 t t-1 $
))

因此 $f ( t ) <= h ( t ) ,$，其中 $h ( t ) = (frac(( n sigma^2 )^t, t !)) 2^(r - t - 1) .$。由于 $t <= r/ 2 <= n sigma^2 / 4,$，我们有

#eqn($ frac(h(t), h(t-1)) = frac(n sigma^2, 2t) >= 2 . $)

因此，我们得到

#eqn($ E(x^r) = r! sum_(t=1)^(r/2) f(t) <= r! h(r/2)(1 + frac(1,2) + frac(1,4) + dots.c) <= frac(r!, (r/2)!) 2^(r/2) (n sigma^2)^(r/2) . $)

应用马尔可夫不等式，

#eqn($ op("Pr")(|x| > a) = Pr(|x|^r > a^r) <= frac(r!(n sigma^2)^(r/2) 2^(r/2), (r/2)! a^r) = g(r) <= (frac(2"rn" sigma^2, a^2))^(r/2) . $)

这对所有 $r <= s , r$ 为偶数的情况均成立，并且取 $r$ =$s ,$ 应用它，便得到定理的第一个不等式。

我们现在证明第二个不等式。对于偶数 $r, g(r)/g(r -)$ 2)=$frac(4(r - 1)n sigma^2, a^2)$，因此只要 $r -$ 1 $<= a^2/(4n sigma^2).$，$g(r)$ 就递减。取 $r$ 为小于或等于 $a^2/(6n sigma^2),$ 的最大偶整数，尾部概率至多为 $e^(-r/2),$，而它又至多为 $e dot e^(-a^2/(12n sigma^2)) <= 3 dot e^(-a^2/(12n sigma^2)),$，从而定理得证。


#heading(level: 2)[12.6　尾界的应用]

切尔诺夫界

切尔诺夫界处理伯努利随机变量之和。这里我们应用定理12.5来推导这些界。

定理12.6 假设 $y_1, y_2, dots.c, y_n$ 是独立的0-1随机变量，对所有 $i.$ 都有 $E(y_i) =$ $p$。令 $y = y_1 + y_2 + dots.c + y_n.$。那么对于任意 $c in [0, 1],$

#eqn($ op("Prob")(|y - E(y)| >= "cnp") <= 3 e^(-"npc"^2/8) . $)

证明：令$x_i = y_i - p .$。则$E ( x_i ) = 0$且$E ( x_i^2 ) = E ( y_i - p )^2 = p .$。对于$s >=$ 3，

#eqrows((
  $ |E(x_i^s)| = |E(y_i - p)^s| $,
  $ = |p(1 - p)^s + (1 - p)(0 - p)^s| $,
  $ = p(1 - p)((1 - p)^(s - 1) + (-p)^(s - 1))| $,
  $ <= p. $
))

应用定理12.5，取$a = c n p .$。注意到$a < sqrt(2 n p) ,$，证明完毕。

第12.5.1节包含另一种证明，该方法基于矩母函数的标准方法，并在指数中给出了更好的常数。

幂律分布

$k$阶幂律分布（其中$k$为正整数）为

#eqn($ f(x) = frac(k - 1, x^k) "对" x >= 1 . $)

若随机变量$x$服从该分布，且$k >=$ 4，则

#eqn($ µ = E(x) = frac(k - 1, k - 2) "且" op("Var")(x) = frac(k - 1, (k - 2)^2 (k - 3)) . $)

定理12.7 假设$x_1 , x_2 , dots.c , x_n$独立同分布，各自服从4阶幂律$epsilon in (1 / (2  k)) >=$（其中$n > 10 k^2 .$）。则对于$x$ =$x_1$ +$x_2$ +$dots.c$ +$x_n ,$以及任意

#eqrows((
  $ "nk", 1/k^2, "有" $,
  $ op("Pr")(|x - E(x)| >= epsilon E(x)) <= (frac(4, epsilon^2 (k - 1) n))^((k - 3) / 2) . $
))

证明：对于整数$s$，$x_i - E(x_i)$的$s^"th"$阶矩，即$E((x_i - µ)^s)$，存在当且仅当$s <= k -$ 2。对于$s <= k -$ 2，

#eqn($ E((x_i - µ)^s) = (k - 1) integral_1^infinity frac((y - µ)^s, y^k) "dy" $)

使用变量代换$z = µ/y$

#eqn($ frac((y - µ)^s, y^k) = y^(s - k) (1 - z)^s = frac(z^(k - s), µ^(k - s)) (1 - z)^s $)

随着$y$从1变化到$infinity , z$，$infinity , z$从$µ$变化到0，而$"dz" = - (frac(µ, y^2)) "dy".$因此

#eqrows((
  $ E((x_i - µ)^s) = (k - 1) integral^infinity frac((y - µ)^s, (1 y)^k) "dy" $,
  $ = frac((k - 1)^1, µ^(k - s - 1)) integral_0 (1 - z)^s z^(k - s - 2) "dz" + frac(k - 1, µ^(k - s - 1)) integral_1^µ (1 - z)^s z^(k - s - 2) "dz". $
))

第一个积分就是beta函数的标准积分，其值为$frac(s!(k - 2 - s)!, (k - 1)!)$。为估计第二个积分，注意到对于$z in [1, µ], |z - 1| <= s/(k - 2)$，且

#eqn($ z^(k - s - 2) <= (1 + (1 / (k - 2)))^(k - s - 2) <= frac(e^(k - s - 2), k - 2) <= e. $)

因此，$| E (( x_i - µ )^s ) | <= frac(( k - 1) s k -, ( k -))$！( 1)！$2 - s$)！$+ frac(e ( k - 1), ( k - 2)^(s +1)) <= s$！Var($y  ( frac(1, k -))$ 4 + 3！$e  <= s$！Var($x  .$ 现在，应用定理12.5的第一个不等式，将该定理的 $ s$ 设为 $k -$ 2 或 $k -$ 3 中为偶数的那个。注意 $a$ =$epsilon E ( x ) <= 2 n sigma^2$（因为 $epsilon <= 1 /k^2 .$ 本定理可由计算得出。


#heading(level: 2)[12.7　特征值与特征向量]

设 $A$ 为一个 $n times n$ 实矩阵。若存在非零向量 $x$ 满足方程 $A x = lambda x .$，则标量 $lambda$ 称为 $A$ 的特征值。向量 $x$ 称为 $A$ 的与 $lambda .$ 对应的特征向量。与给定特征值对应的所有特征向量构成一个子空间，这可由如下事实看出：若 $A x$ =$lambda x$ 且 $A y$ =$lambda y ,$，则对任意标量 $c$ 和 $d , A ( c x + d y ) = lambda ( c x + d y ).$，均有……。方程 $A x = lambda x$ 有非平凡解，当且仅当 det($A - lambda I  = 0.$。方程 det($A - lambda I  = 0$ 称为特征方程，它有 $n$ 个不一定互异的根。

若存在可逆矩阵 $P$ 使得 $A = P^(- 1) "BP" .$，则称矩阵 $A$ 与 $B$ 相似。

定理12.8 如果 $A$ 与 $B$ 相似，那么它们具有相同的特征值。

证明：设 $A$ 与 $B$ 是相似矩阵。那么存在可逆矩阵 $P$ 使得 $A$ =$P^(- 1) "BP" .$ 对于 $A$ 的特征向量 $x$，其特征值为 $lambda , A x$ =$lambda x ,$，这意味着 $P^(- 1) "BP" x = lambda x$ 或 $B ( P x ) = lambda ( P x ).$ 因此，$P x$ 是 $B$ 的特征向量，且具有相同的特征值 $lambda .$ 由于反过来也成立，故定理得证。

尽管两个相似矩阵 $A$ 和 $B ,$ 具有相同的特征值，但它们的特征向量通常不同。

如果矩阵 $A$ 相似于一个对角矩阵，则 $A$ 是可对角化的。

定理12.9 $A$ 可对角化当且仅当 $A$ 具有 $n$ 个线性无关的特征向量。

证明：

（仅当）假设 $A$ 可对角化。则存在可逆矩阵 $P$ 和对角矩阵 $D$，使得 $D$ =$P^(- 1) "AP" .$。因此，$"PD"$ =$"AP" .$。设 $D$ 的对角元素为 $lambda_1 , lambda_2 , . . . , lambda_n$，并设 $p$ 1、$, p$ 2、…、$, . . . , p$ n 为 $P .$ 的列。则 $"AP"$ =$[ A p$ 1、$, A p$ 2、…、$, . . . , A p$ n\] 且 $"PD"$ =$[ lambda_1 p$ 1、$, lambda_2 p$ 2、…、$, . . . , lambda_n p$ n $] .$。因此，$A p$ i =$lambda_i p$ i。也就是说，$lambda_i$ 是 $A$ 的特征值，而 $p$ i 是对应的特征向量。由于 $P$ 可逆，$p$ i 线性无关。

(若)假设$A$有$n$个线性无关的特征向量$p$ 1 $, p$ 2 $, . . . , p$ n，其对应的特征值为$lambda_1 , lambda_2 , . . . , lambda_n .$，则$A p$ i = $= lambda_i p$ i，并逆转上述步骤

#eqn($ "AP" = [A p_1, A p_2, dots.c, A p_n] = [lambda_1 p_1, lambda_2 p_2, dots.c, lambda_n p_n] = "PD". $)

因此，$"AP"$ = $"PD" .$。由于$p$ i 线性无关，$P$可逆，因而$A$ = $"PDP"^(- 1) .$。因此，$A$可对角化。

由定理的证明可知，如果$A$可对角化，且特征值$lambda$的重数为$k$，则存在$k$个与$lambda .$相伴的线性无关特征向量

矩阵 $P$ 是正交的，如果它可逆且 $P^(- 1) = P^T .$ 矩阵 $A$ 是可正交对角化的，如果存在一个正交矩阵 $P$ 使得 $P^(- 1) "AP" = D$ 为对角矩阵。如果 $A$ 可正交对角化，那么 $A = "PDP"^T$ 且 $"AP" = "PD" .$ 因此，$P$ 的列是 $A$ 的特征向量，而 $D$ 的对角元素是对应的特征值。

若$P$是正交矩阵，则$P^T A P$和$A$是同一线性变换在不同基下的两种表示。要说明这一点，注意若$e$ 1 $, e$ 2 $, dots.c , e$ n是标准基，则$a_(i j)$是$A e$ j沿$e$ i方向的分量，即$a_(i j) = e$ i $T A e$ j。因此，$A$通过指定每个基向量在该变换下的像，定义了一个线性变换。用$p$ j表示$P .$的第$j^"th"$列。容易看出，$(P^T A P)_(i j)$是$A p$ j沿$p$ i方向的分量，即$(P^T A P)_(i j)$ = $p$ i $T A p$ j。由于$P$是正交的，各$p$ j构成该空间的一组基，因此$P^T A P$表示与$A,$相同的线性变换，只是在基$p_1 , p_2 , dots.c , p_n .$下表示。

还有一点值得说明。请验证

#eqn($ A = "PDP"^T = sum_(i = 1)^n d_(i i) p_i p_i^T. $)

将其与奇异值分解相比较，其中

#eqn($ A = sum_(i = 1)^n sigma_i u_i v_i^T, $)

唯一的区别在于$u$ i与$v$ i可以不同，而且事实上如果$A$不是方阵，它们必定不同。


#heading(level: 3)[12.7.1　对称矩阵]

#eqn($ "对称矩阵" $)

对于任意矩阵，某些特征值可能是复数。然而，对于元素为实数的对称矩阵，所有特征值都是实数。对称矩阵的特征值个数（计重数）等于矩阵的维数。与给定特征值相关联的特征向量集合构成一个向量空间。对于非对称矩阵，该空间的维数可能小于特征值的重数。因此，非对称矩阵可能不可对角化。然而，对于对称矩阵，与给定特征值相关联的特征向量构成一个维数等于该特征值重数的向量空间。因此，所有对称矩阵都是可对角化的。关于对称矩阵的上述事实总结在以下定理中。

定理12.10（实谱定理）设A为实对称矩阵。则

#glistx((
  [特征值$lambda_1 , lambda_2 , dots.c , lambda_n ,$为实数，相应特征向量的分量也是实数，$lambda_1 , lambda_2 , dots.c , lambda_n ,$1 $v$2 $, v$ n。特征向量，$v$1 $, v$2 $, dots.c , v$ n。],
  [（谱分解）A 可正交对角化，并且实际上],
))

#eqn($ A = "VDV"^T = sum_(i = 1)^n lambda_i v_i v_i^T, $)

其中 $V$ 是以 $v$ 1、$, v$ 2、$, . . . , v$ n 为列、$, | v$ i $|$ = 1 的矩阵，而 $D$ 是对角

矩阵，其对角元为 $lambda_1 , lambda_2 , . . . , lambda_n .$

证明：$A v$ i $= lambda_i v$ i，且 $v$ i $c A v$ i $= lambda_i v$ i $c v$ i。这里 $c$ 上标表示共轭转置。于是

#eqn($ lambda_i = v_i^c A v_i = (v_i^c A v_i)^"cc" = (v_i^c A^c v_i)^c = (v_i^c A v_i)^c = lambda_i^c $)

因此 $lambda_i$ 是实数。

由于 $lambda_i$ 是实数，$( A - lambda_i I ) x = 0$ 的非平凡解具有实分量。

设 $P$ 是实对称矩阵，使得 $P v$ 1、$= e$ 1，其中 $e$ 1、$= (1 , 0 , 0 , . . . , 0)^T$，且 $P^(- 1) = P^T .$。我们将在稍后构造这样的 $P$。由于 $A v$ 1、$= lambda_1 v$ 1，

#eqn($ P A P^T e_1 = P A v_1 = lambda P v_1 = lambda_1 e_1 . $)

条件 $"PAP"^T e$ 1 $= lambda_1 e$ 1 加上对称性意味着 $"PAP"^T$ = $( lambda_1)$

#eqn($ 0 $)

$A^prime$ 是 $n -$ 1 乘 $n -$ 1 且对称的。由归纳法，$A^prime$ 可正交对角化。0 $A^prime$，其中令 $Q$ 为正交矩阵，且 $"QA"^prime Q^T = D^prime ,$ 为对角矩阵。$Q$ 是 $( n - 1) times ( n - 1).$。将 $Q$ 扩充为 $n times n$ 矩阵：在第一行和第一列的 $(1 , 1)$ 位置放 1，其余位置放 0。称所得矩阵为 $R. R$，它也是正交的。

#eqrows((
  $ ( lambda_1 0 )_T ( lambda_1 0 )_(T T) ( lambda_1 0 ) $,
  $ R_prime R = prime = => R P A P R = prime . $,
  $ 0 A 0 D 0 D $
))

由于两个正交矩阵的乘积是正交的，这就完成了(2)的证明，只剩下构造$P .$。为此，取包含$v$ 1 的空间的一个标准正交基。设该基为${ v$ 1 $, w$ 2 $, w$ 3 $, . . . }$，并令$V$ 是以这些基向量为列向量的矩阵。那么$P = V^T$ 即可。

定理12.11（对称矩阵基本定理）实矩阵$A$ 可正交对角化当且仅当$A$ 是对称的。

证明：（充分性）假设$A$ 可正交对角化。则存在$P$ 使得$D = P^(- 1) "AP" .$。由于$P^(- 1) = P^T ,$，我们得到

#eqn($ A = P D P^(- 1) = P D P^T $)

这意味着

#eqn($ A^T = ( P D P^T )^T = P D P^T = A $)

因此$A$ 是对称的。（必要性）已证。

注意，非对称矩阵未必可对角化，它可能具有非实特征值，并且对应于某个特征值的线性无关特征向量的个数可能小于其重数。例如，矩阵

#eqrows((
  $ mat(1, 1, 0 ) $,
  $ mat(0, 1, 1 ) $,
  $ mat(1, 0, 1) $
))

具有特征值 2、$frac(1, 2) + i_(sqrt(frac(3, 2)))$ 和 $frac(1, 2) - i_(sqrt(frac(3, 2))) .$ 矩阵 $()$ 1 2 $$ 的特征方程为 (1 $- lambda ^2$ = 0，因此具有特征值 1，重数为0 1 2，但只有一个与特征值 1 相关的线性无关特征向量，即 $x$ =$c ()$ 10 $$。

#eqn($ c != 0. $)

这两种情况对对称矩阵来说都不可能发生。


#heading(level: 3)[12.7.2　SVD 与特征分解的关系]

#eqn($ "SVD 与特征分解的关系" $)

奇异值分解对任意 $n times d$ 矩阵都存在，而特征值分解只对某些方阵存在。对于对称矩阵，这些分解本质上是相同的。

矩阵的奇异值总是正的，因为每个奇异值都是各行到相应奇异向量的投影向量的长度。对于对称矩阵，特征值可以是正的或负的。如果 $A$ 是一个对称矩阵，其特征值分解为 $A$ =$V_E D_E V_E^T$，奇异值分解为 $A = U_S D_S V_S^T ,$，那么 $D_E$ 与 $D_S ,$ 之间、$V_E$ 与 $V_S ,$ 之间、以及 $U_S$ 与 $V_E$ 之间分别是什么关系？注意到，如果 $A$ 可以表示为 $"QDQ"^T$，其中 $Q$ 是正交规范的，$D$ 是对角的，那么 $"AQ" = "QD".$。也就是说，$Q$ 的每一列都是一个特征向量，而 $D$ 的元素就是特征值。因此，如果 $A$ 的特征值彼此不同，那么 $Q$ 在列的排列意义下是唯一的。如果一个特征值的重数为 $k$，那么由这 $k$ 列张成的空间是唯一的。下文我们将使用“本质唯一”这一术语来描述这种情况。现在 $A A^T$ =$U_S D_S^2 U T_S$ 且 $A^T A$ =$V_S D_S^2 V_S^T .$。通过与上述论证类似的论证，$U_S$ 与 $V_S$ 本质上是唯一的，并且是 $A$ 与 $A^T .$ 的特征向量或其相反向量。$A A^T$ 或 $A^T A$ 的特征值是 $A.$ 的特征值的平方。如果 $A$ 不是半正定的且具有负特征值，那么在奇异值分解 $A$ =$U_S D_S V_S ,$ 中，某些左奇异向量是特征向量的相反向量。令 $S$ 为对角矩阵，其对角线上为 $plus.minus 1^prime s$，具体取决于对应的特征值是正还是负。于是 $A = ( U_S S )( S D_S ) V_S$，其中 $U_S S = V_E$，且 $S D_S = D_E .$。


#heading(level: 3)[12.7.3　特征值的极值性质]

#eqn($ "特征值的极值性质" $)

在本节中，我们推导特征值的一个极小极大刻画，它蕴含对称矩阵 $A$ 的最大特征值等于 $x^T A x$ 在所有单位长度向量 $x$ 上的最大值。也就是说，$A$ 的最大特征值等于 $A.$ 的 2-范数。如果 $A$ 是实对称矩阵，那么存在一个正交矩阵 $P$ 可将 $A .$ 对角化。因此

#eqn($ P^T A P = D $)

其中 $D$ 是一个对角矩阵，其对角线上是 $A , lambda_1 >= lambda_2 >=dots.c >= lambda_n ,$ 的特征值。比起直接处理 $A,$，处理对角矩阵 $D .$ 更容易。这将是一种重要的技巧，能简化许多证明。

考虑在以下条件下最大化 $x^T A x$

#eqn($ 1. sum_(i = 1)^n x_i^2 = 1 $)

2.$r_i^T x = 0 ,$

#eqn($ 1 <= i <= s $)

其中 $r_i$ 是任意一组非零向量。我们问：在所有由 $s$ 个向量构成的集合 ${ r_i | 1 <= i <= s }$ 中，这个最大值所能取到的最小值是多少。

定理12.12（极小极大定理）对于对称矩阵 $A ,$，$op("min")_(1,dots.c, s) op("max")_i^perp ( x^t A x ) =$，$lambda_(s +1)$，其中最小值取遍所有由 s 个非零向量组成的集合 ${ r_1 , r_2 , . . . , r_s }$，最大值取遍所有与这 s 个非零向量正交的单位向量 x。

证明：$A$ 可正交对角化。设 $P$ 满足 $P^T P$ =$I$，且 $P^T "AP"$ =$D , D$ 为对角矩阵。令 $y = P^T x .$，则 $x = P y$ 且

#eqn($ x^T A x = y^T P^T A P y = y^T D y = sum_(i = 1)^n lambda_i y_i^2 $)

由于单位向量 $x$ 与 $y ,$ 之间存在一一对应，在约束条件 $sum x_i^2$ = 1 下最大化 $x^T A x$ 等价于在约束条件 $sum y_i^2$ = 1 下最大化 $sum_(i =1)^n lambda_i y_i^2$。由于 $lambda_1 >= lambda_i , 2 <= i <= n , y = (1 , 0 , . . . ,)$ 0) 在 $lambda_1 .$ 处使 $sum^n lambda_i y_i^2$ 最大。于是 $x = P y$ 是 $P$ 的第一列，也是 $A .$ 的第一个特征向量。类似地，$i =1 lambda_n$ 是在相同约束条件下 $x^T A x$ 的最小值。

现在考虑在以下约束条件下最大化 $x^T A x$

#eqn($ 1. sum x_i^2 = 1 $)

2.$r_i^T x = 0$，其中 $r_i$ 为任意一组非零向量。我们问：在 $s$ 个向量的所有可能选择中，这个最大值所能取到的最小值是多少。

#eqn($ op("min") r_1, dots.c, r_(s_(r_i^T x = 0))^x op("max") x^T A x $)

如上所述，我们可以改用 $y .$ 来处理。约束条件为

#eqn($ 1. sum y_i^2 = 1 $)

2.$q_i^T y = 0$，其中，$q_i^T = r_i^T P$

考虑向量$r_1 , r_2 , dots.c r_s .$的任意取值。这给出相应的一组$q_i .$。因此$y_i$满足$s$个线性齐次方程。若加入$y_(s +2)$=$y_(s +3)$=$dots.c y_n$=0，我们便有$n -$+1个齐次方程，含$n$个未知量$y_1 , dots.c , y_n .$。至少存在一个解可以归一化使$sum y_i^2$=1。采用这种$y$的选取

#eqn($ y^T D y = sum lambda_i y_i^2 >= lambda_(s + 1) $)

因为大于或等于$s + 1$的系数均为零。因此，对于$r$的任意选取，都将存在一个$y$使得

#eqn($ op("max")_(r_i y^T y = 0) (y^T P^T A P y) >= lambda_(s + 1) $)

从而

#eqn($ op("min") r_1, r_2, dots.c, r_(s_(r_i^T y = 0))^y op("max") (y^T P^T A P y) >= lambda_(s + 1) . $)

然而，存在一组s个约束，其最小值小于或等于$lambda_(s +1) .$。令关系为$y_i$=$0 ,$1 $<= i <= s .$。共有$s$个方程，含$n$个未知量，且对于满足这些关系的任意$y$

#eqn($ y^T D y = sum_(s + 1)^n lambda_i y_i^2 <= lambda_(s + 1) . $)

结合两个不等式，最小最大$y^T D y = lambda_(s +1) .$

上述定理告诉我们，在约束 $|x|^2$ = 1 下，$x^T A x$ 的最大值为 $lambda_1.$ 现在考虑在附加限制 $x$ 与第一个特征向量正交的条件下最大化 $x^T A x$ 的问题。这等价于在 $y$ 与 (1,0,. . . ,0) 正交的条件下最大化 $y^t P^t A P y$，即 $y$ 的第一个分量为 0。该最大值显然是 $lambda_2$，且在 $y = (0, 1, 0, dots.c, 0).$ 处取得。相应的 $x$ 是 $P$ 的第二列，或是 $A.$ 的第二个特征向量。

类似地，在 $p$ 1 $T x$ =$p$ 2 $T x$ =$dots.c p$ s $T x$ = 0 的条件下，$x^T A x$ 的最大值为 $lambda_(s +1)$，并在 $x = p$ s $+$ 1 时取得。


#heading(level: 3)[12.7.4　两个对称矩阵之和的特征值]

#eqn($ "两个对称矩阵之和的特征值" $)

极小极大定理有助于证明许多其他结果。下面的定理表明，向矩阵 $A$ 加上矩阵 $B$ 会如何改变 $A .$ 的特征值。该定理有助于确定微小扰动对 $A.$ 特征值的影响。

定理12.13 设 $A$ 和 $B$ 为 $n times n$ 对称矩阵。令 C=A+B。设 $alpha_i , beta_i ,$ 和 $gamma_i$ 分别表示 $A , B ,$ 和 $C$ 的特征值，其中 $alpha_1 >= alpha_2 >= . . . alpha_n$，对 $beta_i , gamma_i .$ 类似。则 $alpha_s + beta_1 >= gamma_s >= alpha_s + beta_n .$

证明：根据极小极大定理，我们有

#eqn($ alpha_s = op("min")_(r_1, dots.c, r_(s - 1)) op("max")_(r_i perp^x x) (x^T A x) . $)

假设 $r$ 1 $, r$ 2 $, . . . , r$ s $-$ 1 在该表达式中取得最小值。然后对 $C ,$ 应用极小极大定理

#eqrows((
  $ gamma_s <= op("max")_(x perp r_1, r_2, dots.c r_(s - 1)) (x^T (A + B) x) $,
  $ <= op("max")_(x perp r_1, r_2, dots.c r_(s - 1)) (x^T A x) + op("max")_(x perp r_1, r_2, dots.c r_(s - 1)) (x^T B x) $,
  $ <= alpha_s + max_x (x^T B x) <= alpha_s + beta_1 . $
))

因此，$gamma_s <= alpha_s + beta_1 .$

将结果应用于 $A$ =$C + ( - B ),$ 可得 $alpha_s <= gamma_s - beta_n .$。因此 $- B$ 的特征值是 $B$ 的特征值的相反数，从而 $- beta_n$ 是最大特征值。$gamma_s >= alpha_s + beta_n$ 且结合不等式可得 $alpha_s + beta_1 >= gamma_s >= alpha_s + beta_n .$。

引理12.14 设 $A$ 和 $B$ 是 $n times n$ 对称矩阵。令 C=A+B。令 $alpha_i , beta_i ,$ 和 $gamma_i$ 分别表示 $A , B ,$ 和 $C$ 的特征值，其中 $alpha_1 >= alpha_2 >= . . . alpha_n$，对 $beta_i , gamma_i .$ 同理。则 $gamma_(r + s - 1) <= alpha_r + beta_s .$。

证明：存在一组 $r -$ 1 个关系，使得在所有满足 $r -$ 1 个关系的 $x$ 上

#eqn($ op("max") (x^T A x) = alpha_r . $)

以及一组满足 s - x 关系的 $s -$ 1，使得在所有满足 $s -$ 1 关系的 $x$ 上

#eqn($ op("max") (x^T B x) = beta_s . $)

考虑满足所有这些 $x$ 2 个关系式的 $r + s -$。对于任意这样的 $x$

#eqn($ x^T C x = x^T A x + x^T B x <= alpha_r + beta_s $)

从而在所有 $x$ 上

#eqn($ op("max") (x^T C x) <= alpha_s + beta_r $)

对所有 $r + s -$ 2 个关系式的集合取最小值

#eqn($ gamma_(r + s - 1) = min max (x^T C x) <= alpha_r + beta_s $)


#heading(level: 3)[12.7.5　范数]

一组向量 ${ x$ 1 $, . . . , x$ n $}$ 是正交的，如果对 $i != j$ 有 $x$ i $T x$ j = 0，并且如果此外对所有 $i .$ 都有 $| x$ i $|$ = 1，则它是标准正交的。矩阵 $A$ 是标准正交的，如果 $A^T A$ =$I .$。如果 $A$ 是方阵标准正交矩阵，那么行和列都是正交的。换言之，如果 $A$ 是方阵标准正交的，那么 $A^T$ 也是。对于复数域上的矩阵，标准正交矩阵的概念被酉矩阵的概念所取代。如果 $a_(i j)^(*)$ =$a_(j i)$¯，其中 $a_(i j)^(*)$ 是 $A^(*)$ 的 $"ij"^"th"$ 元素，而 $a_(i j)^(*)$¯ 是 $A .$ 的 $"ij"^"th"$ 元素的复共轭，那么 $A^(*)$ 是 $A$ 的共轭转置。复数域上的矩阵 $A$ 是酉矩阵，如果 $"AA"^(*) = I .$

范数

$R^n$ 上的范数是满足以下三条公理的函数 $f : R^n -> R$：

1.$f ( x ) >=$ 0，

2.$f ( x + y ) <= f ( x ) + f ( y ),$ 且

3.$f ( alpha x ) = | alpha | f ( x ) .$

向量空间上的范数提供了一种距离函数，其中

#eqn($ op("distance")(x, y) = norm(x - y) . $)

向量的一类重要范数是 $p$-范数，它对于 $p > 0$ 定义为

#eqn($ |x|_p = (|x_1|^p + dots.c + |x_n|^p)^(frac(1, p)) . $)

重要的特例是

#eqrows((
  $ |x|_0 = "否"n "个非零元素的数量"（"不太准确"："否""rm"："不符合第"3"条"） $,
  $ |x|_1 = |x $,
  $ |x|_2 = sqrt(|x_1|^2 + dots.c + |x_n|^2) $,
  $ |x|_infinity = "ma" x |x_i| . $
))

引理12.15 对任意 $1 <= p < q , | x |_q <=| x |_p .$

证明：

#eqn($ |x|_q^q = sum_i |x_i|^q . $)

令 $a_i$ =$| x_i |^q$ 且 $rho$ =$p/q .$。利用 Jensen 不等式（见第12.3节），对任意非负实数 $a_1 , a_2 , . . . , a_n$ 和任意 $rho in (0 , 1),$，我们有 $( sum_(i =1)^n a_i )^rho <= sum_(i =1)^n a_i^rho ,$，引理得证。

有两种重要的矩阵范数：矩阵 $p$-范数

#eqn($ ||A||_p = "ma" x_(|x| = 1) parallel A x parallel_p $)

以及 Frobenius 范数

#eqn($ ||A||_F = sqrt(sum_(i j) a_(i j)^2) . $)

设 $a$ i 为 $i^"th"$ 的第 $A .$ 列。则 $parallel A parallel_F^2$ =$sum_i a$ i $T a$ i =$op("tr") ( A^T A ) .$ 对行的类似论证得到 $parallel A parallel_F^2 = op("tr") ( "AA"^T ) .$ 因此，$parallel A parallel_F^2 = op("tr") ( A^T A ) = op("tr") ( "AA"^T ) .$ 若 $A$ 对称且秩 $k ()$

#eqn($ ||A||_2^2 <= ||A||_F^2 <= k ||A||_2^2 . $)


#heading(level: 3)[12.7.6　重要范数及其性质]

#eqn($ "重要范数及其性质" $)

引理12.16 $|| "AB" ||_2 <=|| A ||_2 || B ||_2$

证明：$|| "AB" ||_2$ =$op("max")_(| | =1) | "AB" x | .$ x 设 $y$ 为使 $x$ 达到最大值的值，并设 $z = B y .$ 则

#eqn($ ||"AB"||_2 = |"AB" y| = |A z| = A frac(z, |z|) |z| $)

但 $A_|$ zz $| <= op("max")_(| | =1) | A x | = || A ||_2$ x 且 $| z | <= op("max")_(| | =1) | B x | = || B ||_2 .$ x 因此 $|| "AB" ||_2 <=|| A ||_2 || B ||_2 .$

设 $Q$ 是一个正交矩阵。

引理12.17 对所有 $x , | Q x | = | x | .$

证明：$| Q x |_2^2 = x^T Q^T Q x = x^T x = | x |_2^2 .$

引理12.18 $|| "QA" ||_2 = || A ||_2$

证明：对所有 $x , | Q x | = | x | .$ 将 $x$ 替换为 $A x , | "QA" x | = | A x |$，从而 $op("max")_(| | =1) | "QA" x | =$ x $op("max")_(| | =1) | A x |$ x

引理12.19 $|| "AB" ||_F^2 <=|| A ||_F^2 || B ||_F^2$

证明：设 $a$ i 为 $A$ 的第 $i^"th"$ 列，设 $b$ j 为 $B .$ 的第 $j^"th"$ 列。由柯西-施瓦茨不等式，$a$ i $T b$ j $<=parallel a$ i $parallel parallel b$ j $parallel .$ 因此 $|| "AB" ||_F^2$ =$sum_i sum_j a$ i $T b$ j $2 <=$ $sum_i sum_j parallel a$ i $parallel^2 parallel b$ j $parallel^2$ =$sum_i parallel a$ i $parallel sum_j^2 parallel b$ j $parallel^2 = || A ||_F^2 || B ||_F^2$

引理12.20 $|| "QA" ||_F = || A ||_F$

证明：$|| "QA" ||_F^2$ = Tr($A^T Q^T "QA"$) = Tr($A^T A  = || A ||_F^2 .$

引理$op("max") (lambda_1^2, lambda_n^2)$ 12.21 且 对于$parallel A parallel_F^2 = lambda_1^2 + lambda_2^2 + dots.c + lambda_n^2 A$实对称矩阵，其特征值为$lambda_1 >= lambda_2 >= dots.c, parallel A parallel_2^2$ =

证明：设$A$的谱分解为$"PDP"^T ,$，其中$P$是正交矩阵，$D$是对角矩阵。我们已看到$|| P^T A ||_2$ =$|| A ||_2 .$。再次应用这一点，$|| P^T "AP" ||_2$ =$|| A ||_2 .$。但是，$P^T "AP"$ =$D$，并且显然对于一个对角矩阵，$D , || D ||_2$是其对角元素中绝对值最大者，由此第一个等式成立。第二个等式的证明类似。

若$A$是实对称矩阵且秩为$k$，则$|| A ||_2^2 <=|| A ||_F^2 <= k || A ||_2^2$

定理12.22 $|| A ||_2^2 <=|| A ||_F^2 <= k || A ||_2^2$

证明：对于对角矩阵，显然有 $|| D ||_2^2 <= || D ||_F^2 <= k || D ||_2^2 .$ $Q^t "AQ"$，其中 $Q$ 是正交的。由于对正交的 $Q$，令 $D$ = $|| "QA" ||_2 = || A ||_2$ 且 $|| "QA" ||_F = || A ||_F .$，结果立即得证。

实数和对称条件对其中一些定理是必要的。这一条件在表达 Σ =$Q^T "AQ" .$ 时是必需的。例如，在定理12.22中，假设 $A$ 是 $n times n$ 矩阵。

#eqrows((
  $ [ 1 1 ] $,
  $ 1 1 $,
  $ A = dots.c dots.c 0 . $,
  $ [ 1 1 ] $
))

$|| A ||_2$ = 2 且 $|| A ||_F$ =$sqrt(2 n.)$。但 $A$ 的秩为2，且对 $n > 8 .$ 有 $|| A ||_F > 2 || A ||_2$。

引理12.23 设 $A$ 是对称矩阵。则 $parallel A parallel_2$ = max $|$ x $| =1 x^T A x$。

证明：根据定义，$A$ 的2-范数为 $parallel A parallel_2$ = max $|$ x $| =1 | A x | .$。因此，

#eqn($ parallel A parallel_2 = "ma" x_(| x | =1) | A x | = "ma" x_(| x | =1) x^T A^T A x = sqrt(lambda_1^2) = lambda_1 = "ma" x_(| x | =1) x^T A x $)

矩阵 $A$ 的二范数大于或等于其任一列的二范数。设 $a$ u 是 $A .$ 的一列

引理12.24 $| a$ u $| <=parallel A parallel_2$

$lambda$ 证明：= max $| x | =1$ 设 $| "Ax" e |$.u 为在第 $u$ 个位置为1、其余分量均为0的单位向量。注意到

#eqn($ "令" x = e_u "其中" a_u "是第" u "行。则" | a_u | = | A e_u | <= op("max")_(| x | =1) | A x | = lambda $)


#heading(level: 3)[12.7.7　补充线性代数]

#eqn($ "补充线性代数" $)

引理12.25 设 A 为 $n times n$ 对称矩阵。则 det($A  = lambda_1 lambda_2 dots.c lambda_n .$

证明：det($A - lambda I$) 是关于 $lambda$ 的 $n .$ 次多项式。$lambda^n$ 的系数为 $plus.minus 1$，取决于 $n$ 为奇数还是偶数。设该多项式的根为 $lambda_1 , lambda_2 , . . . , lambda_n .$，则 det($A - lambda I  = ( - 1)^n product_(i =1)^n ( lambda - lambda_i ).$ 因此

#eqn($ op("det")(A) = op("det")(A - lambda I) |_(lambda =0) = (-1)^n product_(i=1)^n (lambda - lambda_i) |_(lambda =0) = lambda_1 lambda_2 dots.c lambda_n $)

矩阵的迹定义为其对角元素之和。即，tr($A = a_11 + a_22 + dots.c + a_(n n) .$

引理12.26 tr $(A) = lambda_1 + lambda_2 + dots.c + lambda_n .$

证明：考察det($A - lambda I = (-1)^n product_(i=1)^n (lambda - lambda_i).$ 中 $lambda^(n - 1)$ 的系数。记

#eqrows((
  $ mat(a_11 - lambda, a_12, dots.c) $,
  $ a^21 a^22 - lambda dots.c . $,
  $ [ dots.c dots.c dots.c ] $
))

沿第一行展开计算det($A - lambda I$。展开中的每一项都涉及一个大小为 $n -$ - 1 的行列式，它是关于 $lambda$ 的次数为 $n -$ - 2 的多项式，只有主余子式次数为 $n -$ - 1。因此次数为 $n -$ - 1 的项来自

#eqn($ (a_11 - lambda)(a_22 - lambda) dots.c (a_(n n) - lambda) $)

其系数为 $(-1)^(n - 1) (a_11 + a_22 + dots.c + a_(n n)) .$。现在

#eqrows((
  $ (-1) product_(i=1)^n (lambda - lambda_i) = (-1)^n (lambda - lambda_1)(lambda - lambda_2) dots.c (lambda - lambda_n) $,
  $ = (-1)^n (lambda^n - (lambda_1 + lambda_2 + dots.c + lambda_n) lambda^(n-1) + dots.c) $
))

因此令 $lambda_1 + lambda_2 + dots.c + lambda_n = a_11 + a_22 + dots.c + a_(n n) = op("tr") (A)$ 的系数相等

注意（$op("tr")(A)^2 != op("tr")(A^2).$ 例如 $A = ()$ 1 0 $$ 的迹为 3，$A^2$ =$()$ 1

#eqn($ 0 $)

的迹为 $5 !=$ =9。然而 $op("tr")(A^2)$ =$lambda_1^2 + lambda_2^2 + dots.c + lambda_n 0^2 .$ 2要看出这一点，注意 0 $A 4^2$ = $(V^T D V)^2$ =$V^T D^2 V .$ 因此，$A^2$ 的特征值是

#eqn($ A. $)

的相应特征值的平方。另一种证明 $op("tr")(A) = lambda_1 + lambda_2 + dots.c + lambda_n$ 的方法：假设 $A$ 的谱分解为 $A = P D P^T .$ 我们有

#eqn($ op("tr")(A) = op("tr")(P D P^T) = op("tr")(D P^T P) = op("tr")(D) = lambda_1 + lambda_2 + dots.c + lambda_n. $)

引理12.27 若 A 是 $n times m$ 矩阵且 B 是 $m times n$ 矩阵，则 tr(AB)=tr(BA)。

证明：

#eqn($ op("tr")(A B) = sum_(i=1)^n sum_(j=1)^m a_(i j) b_(j i) = sum_(j=1)^m sum_(i=1)^n b_(j i) a_(i j) = op("tr")(B A) $)

伪逆

设$A$为$n times m$秩$r$矩阵，设$A = U Sigma V^T$为$A.$的奇异值分解。令$Sigma^prime = op("diag") (frac(1, sigma_1), dots.c, frac(1, sigma_r), 0, dots.c, 0)$，其中$sigma_1, dots.c, sigma_r$为$A.$的非零奇异值。则$A^prime$ =$V Sigma^prime U^T$是$A.$的伪逆。它是使$||A X - I||_F.$最小化的唯一$X$。

第二特征向量

设矩阵的特征值为$lambda_1 >= lambda_2 >= dots.c.$。第二特征值$|lambda_n| > |lambda_2|.$对表示图的矩阵起重要作用。可能的情形是

为什么第二个特征值如此重要？考虑将规则度数为 $d$ 的图 $G$ =$( V, E )$ 的顶点划分为两个大小相等的块，以使两块之间的边数最少。给一个块中的顶点赋值 +1，给另一个块中的顶点赋值 -1。令 $x$ 为分量为分配给各顶点的 $plus.minus 1$ 值的向量。如果两个顶点 $i$ 和 $j$ 位于同一块中，那么 $x_i$ 和 $x_j$ 同为 +1 或同为 –1，且 ($x_i - x_j ^2$ = 0。如果顶点 $i$ 和 $j$ 位于不同的块中，那么 $( x_i - x_j )^2$ = 4。因此，将顶点划分为两个块以使不同块中顶点之间的边数最少，等价于寻找一个坐标为 $plus.minus 1$ 的向量 $x$，其坐标中一半为 +1、一半为 –1，并使

#eqn($ E_(c u t) = frac(1, 4) sum_((i,j) in E) (x_i - x_j)^2 $)

令 $A$ 为 $G .$ 的邻接矩阵，则

#eqrows((
  $ x^T A x = sum_(i j) a_(i j) x_i x_j = 2 sum_(e d g e s) x_i x_j $,
  $ ("分量内边数") ("分量间边数") $,
  $ = 2 times - 2 times $,
  $ ("总边数") ("分量间边数") $,
  $ = 2 times - 4 times $,
  $ "分量之间的边数" $
))

在所有坐标为 $plus.minus 1$ 且一半坐标为 +1 的 $x$ 上最大化 $x^T A x$，等价于最小化各分量之间的边数。

由于找出这样的 $x$ 在计算上很困难，我们能尝试做的一件事是把对 $x$ 分量的整数条件，以及 $n sum$ 中一半分量为 $n sum$ 正、一半分量为负的条件，替换为以下条件

$x_i^2$ = 1 且 $x_i$ = 0。于是找出最优的 $x$ 就给出了第二特征值，因为 $i =1$ 很容易看出 $i =1$ 第一特征向量沿着 1

#eqn($ lambda_2 = max_(x perp v_1) sum^(frac(x^T A x, x_i^2)) $)

实际上我们应该使用 $sum^n x_i^2$ = $n$，而不是 $sum^n x_i^2$ = 1。因此，$n lambda_2$ 必须大于 $2 times ()$ 总数 $i =1 ()$ $i =1$ 边数

#eqrows((
  $ - 4 times $,
  $ "分量之间的边数" $
))

一个更大的 $x .$ 集合。$lambda_2$ 能给出交叉边数最小值的界，这一事实正是它如此重要的原因。


#heading(level: 3)[12.7.8　子空间之间的距离]

#eqn($ "子空间之间的距离" $)

假设$S_1$和$S_2$是两个子空间。选取$S_1$的一组基并将基向量排成矩阵$X_1$的各列，类似地选取$S_2$的一组基并将基向量排成矩阵$X_2 .$的各列。注意$S_1$和$S_2$的维数可以不同。定义两个子空间之间距离的平方为

#eqn($ "dist"^2(S_1, S_2) = "dist"^2(X_1, X_2) = ||X_1 - X_2 X_2^T X_1||_F^2 $)

由于$X_1 - X_2 X_2^T X_1$与$X_2 X_2^T X_1$正交

#eqn($ ||X_1||_F^2 = ||X_1 - X_2 X_2^T X_1||_F^2 + ||X_2 X_2^T X_1||_F^2 $)

因此

#eqn($ "dist"^2 (X_1, X_2) = parallel X_1 parallel_F^2 - X_2 X_2^T X_(1 F)^2 . $)

直观上，$X_1$与$X_2$之间的距离是$X_1$不在由$X_2 .$各列张成的空间中的分量的Frobenius范数

若$X_1$和$X_2$是1维单位长度向量，则$"dist"^2 ( X_1 , X_2 )$是两空间之间夹角的正弦平方。

示例：考虑四维空间中的两个子空间

#eqrows((
  $ X_1 = mat(delim: "[", 1/sqrt(2), 0; 0, 1/sqrt(3); 1/sqrt(2), 1/sqrt(3); 0, 1/sqrt(3)) , quad X_2 = mat(delim: "[", 1, 0; 0, 1; 0, 0; 0, 0) $,
))

这里

#eqrows((
  $ X_2 X_2^T X_1 = mat(delim: "[", 1/sqrt(2), 0; 0, 1/sqrt(3); 0, 0; 0, 0) , quad "dist"^2 (X_1, X_2) = || X_1 ||_F^2 - || X_2 X_2^T X_1 ||_F^2 = 2 - (1/2 + 1/3) = 7/6 . $,
))

本质上，我们将 $X_1$ 的每一列向量投影到 $X_2$ 上，并计算 $X_1$ 减去该投影的 Frobenius 范数。每一列的 Frobenius 范数是 $X_2 .$ 原始列（来自 $X_1$）与由……的列张成的空间之间夹角的正弦平方，其中


#heading(level: 3)[12.7.9　半正定矩阵]

#eqn($ "半正定矩阵" $)

若对所有 $x , x$ T $A x >= 0 .$ 都有，则方对称矩阵是半正定的。事实上，半正定有三个等价的定义。

#glistx((
  [对所有 $x , x$ T $A x >=$ 0],
))

#glistx((
  [所有特征值非负],
))

#eqn($ 3. A = B^T B $)

我们将证明 (1) 蕴含 (2)，(2) 蕴含 (3)，(3) 蕴含 (1)。

#glistx((
  [(1) 蕴含 (2) 若 $lambda_i$ 为负，选择 $x = v$ i $.$ 则 $v_i^T ( "Av"_i ) = v_i^T ( lambda_i v_i ) = lambda_i < 0 .$],
  [(2) 蕴含 (3)$A = "VDV"^T = "VD"^(frac(1, 2)) D^(frac(1, 2)) V^T = B^T B$],
))

#glistx((
  [(3) 蕴含 (1)$x$ T $A x = ( x B )^T B x >=$ 0],
))


#heading(level: 2)[12.8　生成函数]

一个序列$a_0, a_1, dots.c$可以用生成函数$g(x) = sum_(i=0)^infinity a_i x^i$表示。生成函数的优点在于它能以封闭形式捕获整个序列$i = 0$，并可将其作为一个整体进行操作。例如，若$g(x)$是序列$a_0, a_1, dots.c,$的生成函数，则$x frac(d, d x) g(x)$是序列$0, 0, a_1, a_1, 4, 2, a_2, a_2^2, 9, 3, a_3^3, dots.c, dots.c$的生成函数，而$x^2 g^(prime prime)(x) + x g^prime(x)$是……序列的生成函数。

例：序列$1, 1, dots.c$的生成函数为$sum_(i=0)^infinity x^i$=$frac(1, 1 - x) .$。序列$0, 1, 2, 3, dots.c$的生成函数为

#eqn($ sum_(i =0)^infinity i x^i = sum_(i =0)^infinity x frac(d, d x) x^i = x frac(d, d x) sum_(i =0)^infinity x^i = x frac(d, d x) frac(1, 1 - x) = frac(x, (1 - x)^2) . $)

例：若 A 可以被选取 0 次或 1 次，B 可以被选取 0、1 或 2 次，C 可以被选取 0、1、2 或 3 次，那么选取五个对象有多少种方式？考虑一个生成函数，其 $i$ 系数就是选取 $i$ 个对象的方式数。只选取 A 的对象选取方式数的生成函数为 $1 + x ,$，只选取 B 的为 $1 + x + x^2 ,$，只选取 C 的为 $1 + x + x^2 + x^3 .$。选取 A、B、C 的生成函数是它们的乘积。

#eqn($ (1 + x)(1 + x + x^2)(1 + x + x^2 + x^3) = 1 + 3 x + 5 x^2 + 6 x^3 + 5 x^4 + 3 x^5 + x^6 $)

$x^5$ 的系数是 3，因此我们可以用三种方式选取五个对象：ABBCC、ABCCC 或 BBCCC。

随机变量之和的生成函数

设 $f ( x )$ =$sum_(i =0)^infinity p_i x^i$ 是一个整数值随机变量的生成函数，其中 $p_i$ 是该随机变量取值为 $i .$ 的概率。设 $g ( x ) = sum^infinity q_i x^i$ 是一个独立的整数值随机变量的生成函数，其中 $i =0 q_i$ 是该随机变量取值为 $i .$ 的概率。这两个随机变量之和的生成函数为 $f ( x ) g ( x ) .$。这是因为乘积 $f ( x ) g ( x )$ 中 $x^i$ 的系数为 $sum_(k =0)^i p_k q_(k - i)$，而这也正是这两个随机变量之和为 $i .$ 的概率。重复这一过程，独立非负整数值随机变量之和的生成函数等于它们各自生成函数的乘积。


#heading(level: 3)[12.8.1　]

#eqn($ "由递推关系定义的序列的生成函数" $)

考虑斐波那契数列

#eqn($ 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, dots.c $)

由递推关系定义

#eqn($ f_0 = 0 f_1 = 1 f_i = f_(i - 1) + f_(i - 2) i >= 2 $)

将递推式的两边都乘以 $x^i$，并对 $i$ 从二到无穷求和。

#eqrows((
  $ sum_(i = 2)^infinity f_i x^i = sum_(i = 2)^infinity f_(i - 1) x^i + sum_(i = 2)^infinity f_(i - 2) x^i $,
  $ f_2 x^2 + f_3 x^3 + dots.c = f_1 x^2 + f_2 x^3 + dots.c + f_0 x^2 + f_1 x^3 + dots.c $,
  $ = x (f_1 x + f_2 x^2 + dots.c) + x^2 (f_0 + f_1 x + dots.c) $
), n: "(12.1)")

设

#eq("(12.2)", $ f(x) = sum_(i = 0)^infinity f_i x^i . $)

将(12.2)代入(12.1)可得

#eqrows((
  $ f(x) - f_0 - f_1 x = x (f(x) - f_0) + x^2 f(x) $,
  $ f(x) - x = x f(x) + x^2 f(x) $,
  $ f(x)(1 - x - x^2) = x $
))

因此，$f(x) = frac(x, 1 - x - x^2)$ 是斐波那契数列的生成函数。

注意，生成函数是形式运算，不一定能在某个收敛区域之外收敛。考虑斐波那契数列的生成函数 $f(x) = sum_(i=0)^infinity f_i x^i = frac(x, 1 - x - x^2)$。利用该级数，

#eqn($ f(1) = f_0 + f_1 + f_2 + dots.c = infinity $)

并利用 $f(x) = frac(x, 1 - x - x^2)$

#eqn($ f(1) = frac(1, 1 - 1 - 1) = -1 . $)

#heading(level: 3)[渐近行为]

为确定斐波那契数列的渐近行为，写出

#eqn($ f(x) = frac(x, 1 - x - x^2) = frac(sqrt(5)/5, 1 - phi_1 x) + frac(-sqrt(5)/5, 1 - phi_2 x) $)

其中 $phi_1 = frac(1 + sqrt(5), 2)$ 和 $phi_2 = frac(1 - sqrt(5), 2)$ 是二次方程 $1 - x - x^2 = 0$ 的两个根的倒数。

于是

#eqn($ f(x) = frac(sqrt(5), 5) (1 + phi_1 x + (phi_1 x)^2 + dots.c - (1 + phi_2 x + (phi_2 x)^2 + dots.c)) . $)

因此，

#eqn($ f_n = frac(sqrt(5), 5) (phi_1^n - phi_2^n) . $)

由于 $phi_2 < 1$ 且 $phi_1 > 1$，对于较大的 $n$，$f_n tilde.op frac(sqrt(5), 5) phi_1^n$。事实上，由于 $f_n = frac(sqrt(5), 5) (phi_1^n - phi_2^n)$ 是整数且 $|phi_2| < 1$，$f_n$ 就是最接近 $frac(sqrt(5), 5) phi_1^n$ 的整数。

#heading(level: 3)[序列的均值与标准差]

生成函数可用于计算序列的均值和标准差。设 $z$ 为取整数值的随机变量，其中 $p_i$ 是 $z$ 等于 $i$ 的概率。$z$ 的期望值由 $m = sum_(i=0)^infinity i p_i$ 给出。设 $p(x) = sum_(i=0)^infinity p_i x^i$ 为序列 $p_1, p_2, dots.c$ 的生成函数。序列 $p_1, 2 p_2, 3 p_3, dots.c$ 的生成函数是

#eqn($ x frac(d, d x) p(x) = sum_(i=0)^infinity i p_i x^i . $)

因此，随机变量 $z$ 的期望值为 $m = x p'(x)|_(x=1) = p'(1)$。若 $p$ 不是概率函数，则其平均值将为 $frac(p'(1), p(1))$，因为需要将 $p$ 下的面积归一化为 1。

$z$ 的方差为 $E(z^2) - E^2(z)$，可按如下方式求得。

#eqrows((
  $ x^2 frac(d^2, d x^2) p(x)|_(x=1) = sum_(i=0)^infinity i(i - 1) x^i p_i|_(x=1) $,
  $ = sum_(i=0)^(infinity) i^2 x^i p_i|_(x=1) - sum_(i=0)^infinity i x^i p_i|_(x=1) $,
  $ = E(z^2) - E(z) . $
))

因此，$sigma^2 = E ( z^2 ) - E^2 ( z ) = E ( z^2 ) - E ( z ) + E ( z ) - E^2 ( z ) = p^(prime prime) (1) + p^prime (1) - ( p^prime (1) )^2 .$


#heading(level: 3)[12.8.2　指数生成函数与矩母函数]

除普通生成函数外，还有多种其他类型的生成函数。其中之一是指数生成函数。给定序列 $a_0, a_1, dots.c$，相关的指数生成函数为 $g(x) = sum_(i=0)^infinity a_i frac(x^i, i!)$。

#heading(level: 4)[矩生成函数]
随机变量 $x$ 关于点 $b$ 的 $k^"th"$ 阶矩由 $E (( x - b )^k ).$ 给出。通常“矩”一词用于表示关于值0或关于均值的矩。在下文中，我们用“矩”表示关于原点的矩。

随机变量 $x$ 的矩生成函数定义为

#eqn($ Psi(t) = E(e^(t x)) = integral_(-infinity)^infinity e^(t x) p(x) d x $)

将 $e^"tx"$ 替换为其幂级数展开式 $1 + "tx" + frac(( "tx" )^2, 2!) dots.c$，得到

#eqn($ Psi(t) = integral_(-infinity)^infinity (1 + "tx" + frac(("tx")^2, 2!) + dots.c) p(x) d x $)

因此，$x$ 关于原点的 $k^"th"$ 阶矩等于矩生成函数幂级数展开中 $t^k$ 系数的 $k$ 倍。由此可知，矩生成函数是关于原点的矩序列的指数生成函数。

矩生成函数将概率分布 $p(x)$ 变换为 $t$ 的函数 $Psi(t)$。注意 $Psi(0) = 1$，并且它是 $p(x)$ 的面积或积分。矩生成函数与特征函数密切相关，后者通过在上述积分中将 $e^(t x)$ 替换为 $e^(i t x)$ 得到，其中 $i = sqrt(-1)$；它还与傅里叶变换相关，傅里叶变换通过将 $e^(t x)$ 替换为 $e^(-i t x)$ 得到。

$Psi(t)$ 与傅里叶变换密切相关，其性质本质上是相同的。特别是，$p(x)$ 可以通过逆变换从 $Psi(t)$ 中唯一地恢复。更具体地说，如果所有矩 $m_i$ 都是有限的，并且和 $sum_(i=0)^infinity frac(m_i, i!) t^i$ 在原点附近的一个区域内绝对收敛，那么 $p(x)$ 就是唯一确定的。

均值为零、方差为 1 的高斯概率分布由 $p(x) = frac(1, sqrt(2 pi)) e^(-x^2/2)$ 给出。其矩由下式给出

#eqn($ u_n = frac(1, sqrt(2 pi)) integral_(-infinity)^infinity x^n e^(-x^2/2) d x = cases(
  frac(n!, 2^(n/2) (n/2)!) quad & n "为偶数",
  0 quad & n "为奇数"
) $)

为推导上述结果，使用分部积分得到 $u_n = (n - 1) u_(n - 2)$，并将其与 $u_0 = 1$ 和 $u_1 = 0$ 结合。步骤如下。令 $u = e^(-x^2/2)$ 和 $v = x^(n - 1)$，则 $u' = -x e^(-x^2/2)$ 和 $v' = (n - 1) x^(n - 2)$。现在 $u v = integral u' v + integral u v'$，即

#eqn($ e^(-x^2/2) x^(n - 1) = - integral x^n e^(-x^2/2) d x + integral (n - 1) x^(n - 2) e^(-x^2/2) d x. $)

由此可得

#eqrows((
  $ integral x^n e^(-x^2/2) d x = (n - 1) integral x^(n - 2) e^(-x^2/2) d x - e^(-x^2/2) x^(n - 1) $,
  $ integral_(-infinity)^infinity x^n e^(-x^2/2) d x = (n - 1) integral_(-infinity)^infinity x^(n - 2) e^(-x^2/2) d x $
))

因此，$u_n = (n - 1) u_(n - 2)$。

矩母函数为

#eqn($ g(s) = sum_(n=0)^infinity frac(u_n s^n, n!) = sum_(n "为偶数") frac(n! s^n, 2^(n/2) (n/2)! n!) = sum_(i=0)^infinity frac(s^(2i), 2^i i!) = sum_(i=0)^infinity frac(1, i!) (s^2/2)^i = e^(s^2/2). $)

对于一般高斯分布，矩母函数为

#eqn($ g(s) = e^(s u + (sigma^2/2) s^2) $)

因此，给定两个独立的高斯分布，其均值分别为 $u_1$ 和 $u_2$，方差分别为 $sigma_1^2$ 和 $sigma_2^2$，它们的矩母函数之积为

#eqn($ e^(s(u_1 + u_2) + ((sigma_1^2 + sigma_2^2)/2) s^2), $)

即均值为 $u_1 + u_2$、方差为 $sigma_1^2 + sigma_2^2$ 的高斯分布的矩母函数。因此，两个高斯分布的卷积仍是高斯分布，且两个均为高斯分布的随机变量之和也是高斯随机变量。


#heading(level: 2)[12.9　杂项]


#heading(level: 3)[12.9.1　拉格朗日乘子]

拉格朗日乘子用于将约束优化问题转化为无约束优化问题。假设我们希望最大化函数 $f(x)$，受约束条件 $g(x) = c$。沿着约束条件 $g(x) = c$，$f(x)$ 的值可能先增加一段时间，然后开始减少。在 $f(x)$ 停止增加并开始减少的点处，$f(x)$ 的等值线与约束条件 $g(x) = c$ 的曲线相切。换一种说法，$f(x)$ 的梯度与 $g(x)$ 的梯度平行。

通过引入一个新变量 $lambda$，我们可以用 $nabla_x f = lambda nabla_x g$ 和 $g = c$ 来表达该条件。这两个条件成立当且仅当

#eqn($ nabla_(x, lambda) [f(x) + lambda (g(x) - c)] = 0 $)

关于 $lambda$ 的偏导数确立了 $g(x) = c$。我们将 $x$ 中的约束优化问题转化为以 $x$ 和 $lambda$ 为变量的无约束问题。


#figimg("12.3", [在椭圆内寻找 $f(x, y)$ 的最小值时，该路径先朝向 $f(x, y)$ 的最小值前进，直到碰到椭圆边界，然后沿椭圆边界行进，直到边界的切线与 $f(x, y)$ 的等高线方向相同。], "/figures/ch12_fig12_3.png", width: 62%)

#heading(level: 3)[12.9.2　有限域]

对于素数 $p$ 和整数 $n$，存在唯一的含 $p^n$ 个元素的有限域。在第8.6节中，我们使用了域 $"GF"(2^n)$，它由次数小于 $n$、系数位于域 $"GF"(2)$ 上的多项式组成。在 $"GF"(2^8)$ 中

#eqn($ (x^7 + x^5 + x) + (x^6 + x^5 + x^4) = x^7 + x^6 + x^4 + x $)

乘法是对不可约多项式取模。因此

#eqrows((
  $ (x^7 + x^5 + x)(x^6 + x^5 + x^4) = x^13 + x^12 + x^11 + x^11 + x^10 + x^9 + x^7 + x^6 + x^5 $,
  $ = x^13 + x^12 + x^10 + x^9 + x^7 + x^6 + x^5 $,
  $ = x^6 + x^4 + x^3 + x^2 quad "模" quad x^8 + x^4 + x^3 + x + 1 $
))

$x^13 + x^12 + x^10 + x^9 + x^7 + x^6 + x^5$ 除以 $x^8 + x^4 + x^3 + x + 1$ 的运算如下所示。

#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
  #set text(size: 7.1pt)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #align(center)[
    #table(
      columns: (auto,) + (1fr,) * 11,
      align: (left + horizon,) + (center + horizon,) * 11,
      stroke: none,
      inset: (x: 1.4pt, y: 3pt),
      [],
      $x^13$, $x^12$, $x^10$, $x^9$, $x^8$, $x^7$, $x^6$, $x^5$, $x^4$, $x^3$, $x^2$,
      [],
      $x^13$, $x^12$, $x^10$, $x^9$, [], $x^7$, $x^6$, $x^5$, [], [], [],
      $-x^5(x^8 + x^4 + x^3 + x + 1) =$, $x^13$, [], [], $x^9$, $x^8$, [], $x^6$, $x^5$, [], [], [],
      table.hline(stroke: 0.5pt),
      [], [], $x^12$, $x^10$, [], $x^8$, $x^7$, [], [], [], [], [],
      $-x^4(x^8 + x^4 + x^3 + x + 1) =$, [], $x^12$, [], [], $x^8$, $x^7$, [], $x^5$, $x^4$, [], [],
      table.hline(stroke: 0.5pt),
      [], [], [], $x^10$, [], [], [], [], $x^5$, $x^4$, [], [],
      $-x^2(x^8 + x^4 + x^3 + x + 1) =$, [], [], $x^10$, [], [], [], $x^6$, $x^5$, [], $x^3$, $x^2$,
      table.hline(stroke: 0.5pt),
      [], [], [], [], [], [], [], $x^6$, [], $x^4$, $x^3$, $x^2$,
    )
  ]
]


#heading(level: 3)[12.9.3　中值定理的应用]

中值定理表明，若 $f(x)$ 在区间 $[a, b]$ 上连续且可微，则存在 $c, a <= c <= b$ 使得 $f^prime(c)$ = $frac(f(b) - f(a), b - a)$。也就是说，在 $a$ 与 $b$ 之间的某一点，$f$ 的导数等于从 $f(a)$ 到 $f(b)$ 的直线的斜率。见图12.4。

#figimg("12.4", [中值定理示意图。], "/figures/ch12_fig12_4.png", width: 86%)

中值定理的一个应用是函数的泰勒展开。$f(x)$ 在原点的泰勒展开为

#eq("(12.3)", $ f(x) = f(0) + f^prime (0) x + frac(1, 2!) f prime prime (0) x^2 + frac(1, 3!) f prime prime prime (0) x^3 + dots.c $)

由中值定理，存在 $c,$ 0 $<= c <= x$，使得 $f^prime(c)$ = $frac(f(x) - f(0), x)$ 或 $f(x) - f(0) = x f^prime(c)$。因此

#eqn($ x f^prime(c) = f^prime(0) x + frac(1, 2!) f prime prime(0) x^2 + frac(1, 3!) f prime prime prime(0) x^3 + dots.c $)

并且

#eqn($ f(x) = f(0) + x f^prime(c). $)

可以对 $f^prime(x)$ 应用中值定理

#eqn($ f^prime(x) = f^prime(0) + f^(prime prime)(0) x + frac(1, 2!) f prime prime prime(0) x^2 + dots.c $)

则存在 $d, 0 <= d <= x$ 使得

#eqn($ x f^(prime prime)(d) = f^(prime prime)(0) x + frac(1, 2!) f prime prime prime(0) x^2 + dots.c $)

积分

#eqn($ frac(1, 2) x^2 f prime prime(d) = frac(1, 2!) f prime prime(0) x + frac(1, 3!) f prime prime prime(0) x^3 + dots.c $)

代入式(12.3)

#eqn($ f(x) = f(0) + f^prime(0) x + frac(1, 2) x^2 f prime prime(d). $)

#figimg("12.2", [对于凸函数 $f , f$], "/figures/ch12_fig12_2.png", width: 86%)


#heading(level: 2)[12.10　习题]

练习12.1 说 $f(n)$ 是 $O(n^3)$ 与说 $f(n)$ 是 $o(n^3)$ 有什么区别？

练习12.2 如果 $f(n) tilde.op g(n)$，关于 $f(n) + g(n)$ 和 $f(n) - g(n)$ 我们能说什么？

练习12.3 $tilde.op$ 与 Θ 有什么区别？

练习12.4 如果 $f(n)$ 是 $O(g(n))$，这是否意味着 $g(n)$ 是 Ω($f(n)$？

练习12.5 $k ->infinity ( (frac(k_(- 1), k - 2)) )^(k - 2) .$ lim 是什么

练习12.6 从 $[0 , 1] .$ 中均匀随机选取 $a , b ,$ 和 $c$。$b < a$ 的概率为 $2^1 .$。$c < a$ 的概率为 $2^1 .$。然而，$b$ 和 $c$ 都小于 $a$ 的概率是 $frac(1, 3)$，而不是 $4^1 .$。为什么会这样？注意，六种可能的排列 abc、acb、bac、cab、bca 和 cba 都是等可能的。假设 $a , b ,$ 和 $c$ 是从区间 (0,1\] 中抽取的。已知 $b < a ,$，$c < a$ 的概率是多少？

练习12.7 设 $A_1 , A_2 , . . . , A_n$ 为事件。证明 Prob $( A_1  ∪  A_2  ∪  dots.c A_n ) <= sum_(i =1)^n op("Prob") ( A_i )$

练习12.8 举出三个两两独立但不完全独立的随机变量的例子。

练习12.9 举出非负值随机变量的例子，使其中位数 $>>$ 均值。能否使中位数 $<<$ 均值？

练习12.10 考虑来自均值为$µ$、方差为$sigma$的高斯分布的$n$个样本$x_1, x_2, dots.c, x_n$。对于该分布，$m$=$frac(1, n) frac(x_1 + x_2 + dots.c + x_n, n)$是$µ$的无偏估计量。如果$µ$已知，那么$frac(1, n) sum_(i=1)^n (x_i - µ)^2$是$sigma^2$的无偏估计量。证明：如果我们用$m$近似$µ$，那么$frac(1, n - 1) sum_(i=1)^n (x_i - m)^2$是$sigma^2$的无偏估计量。

练习12.11 给定分布$frac(1, sqrt(2 pi) 3) e^(- frac(1, 2) (x / 3)^2)$，$x >$ 1的概率是多少？

练习12.12 $e^(- frac(x^2, 2))$在$x = 0$处取值为1，并随着$x$增大而非常迅速地下降。假设我们想用一个函数$f(x)$来近似$e^(- frac(x^2, 2))$，其中

#eqrows((
  $ 1 |x| <= a $,
  $ f(x) = . $,
  $ 0 |x| > a $
))

我们应该使用什么值的$a$？$f ( x )$与$e^(- frac(x^2, 2))$之间误差的积分是什么？

练习12.13 给定两套红球和黑球，各套中红球和黑球的数量如下表所示。

#eqn($ frac("红" "黑", frac("集合 1" 40 60, "集合 2" 50 50)) $)

从其中一套中随机抽取一个球。假设抽到的是红球。它来自第1套的概率是多少？

练习$frac(E ( x ), a)$？12.14 为什么不能证明一种类似类型的定理，该定理表述为$p ( x <= a ) <=$

练习12.15 对以下概率分布比较马尔可夫界和切比雪夫界

#eqrows((
  $ cases(1 & x = 1, 0 & "否则") $,
  $ 1. quad p(x) = cases(1/2 & 0 <= x <= 2, 0 & "否则") $,
  $ "否则" $,
  $ 1 / 2 quad 0 <= x <= 2 $,
  $ 2. quad p(x) = $,
  $ 0 quad "否则" $
))

练习12.16 设$s$为$n$个独立随机变量$x_1 , x_2 , . . . , x_n$之和，其中对每个$i$

#eqrows((
  $ x_i = cases(0 & op("Prob") p, 1 & op("Prob") 1 - p) $,
  $ x_i = $,
  $ 1 & op("Prob") 1 - p $
))

#glistx((
  [如果我们希望有$op("Prob") ( s < (1 - delta ) m ) < epsilon$，$delta$必须有多大？],
))

#glistx((
  [如果我们希望有$op("Prob") ( s > (1 + delta ) m ) < epsilon$？],
))

练习12.17 抛一枚硬币直到出现正面，所需抛掷次数的期望是多少？假设p是单次抛掷出现正面的概率。如果p=1/2，这个值是多少？

练习12.18 给定联合概率

#eqn($ frac(P(A,B) A=0 A=1, frac(B=0 1/16 1/8, B=1 1/4 9/16)) $)

#glistx((
  [$A$的边缘概率分布是什么？$B$的呢？],
))

#glistx((
  [给定$A = 1$时，$B$ = 1的条件概率是多少？],
))

习题12.19 考虑相互独立的随机变量$x_1 , x_2 ,$和$x_3 ,$，二者都以概率$frac(1, 2) .$等于零。设$S = x_1 + x_2 + x_3$，并令$F$为事件$S in{ 1 , 2 } .$。以$F ,$为条件，变量$x_1 , x_2 ,$和$x_3$仍各自以概率$frac(1, 2 .)$等于零。它们仍然独立吗？

习题12.20 考虑掷两枚骰子$A$和$B .$。两枚骰子点数之和$S$为九的概率是多少？若$A$的点数为3，点数之和为9的概率是多少？

习题12.21 写出仅使用1美分、5美分和10美分硬币找零的方法数的生成函数。你可以用多少种方法凑出23美分？

练习12.22 一枚骰子有六个面，每个面上的数字是1到6中的一个。掷一次骰子的结果是顶面上的整数。考虑掷两次骰子。一个整数作为两次掷骰结果之和，有多少种方式？

练习12.23 如果a(x)是序列$a_0 , a_1 , a_2 , dots.c ,$的生成函数，那么a(x)(1-x)是哪个序列的生成函数？

练习12.24 抽取$n a^prime s$和$b^prime s$，且$a^prime s .$的个数为偶数，有多少种方式？

练习$a_0$ = 1。12.25 求递推关系$a_i$ =$2 a_(i - 1) + i$的生成函数，其中

练习12.26 求完全平方数无穷序列1, 4, 9, 16, 25, ...的生成函数的封闭形式。

练习12.27 已知$frac(1, 1 - x)$是序列$1 , 1 , dots.c ,$的生成函数，那么$frac(1, 1 - 2 x)$是哪个序列的生成函数？

练习12.28 求完全平方数无穷序列1, 4, 9, 16, 25, ...的指数生成函数的封闭形式。

练习12.29 证明$(a_1, a_2, dots.c, a_n)$的$L_2$范数小于或等于$(a_1, a_2, dots.c, a_n) .$的$L_1$范数

练习12.30 证明存在一个$y, 0 <= y <= x,$，使得$f(x) = f(0) + f^prime(y) x.$

练习12.31 证明矩阵$A$的特征向量不是矩阵变化的连续函数。

练习12.32 下图所示的两个图的特征值是什么？这对使用特征值判断两个图是否同构说明了什么？

练习12.33 设$A$是无向图$G .$的邻接矩阵。证明$A$的特征值$lambda_1$至少是$G .$的平均度数。

练习12.34 证明：若A是对称矩阵，且$lambda_1$与$lambda_2$是不同的特征值，则它们对应的特征向量$x_1$与$x_2$正交。

练习12.35 证明：矩阵的秩为k当且仅当它有k个非零特征值，且特征值0的秩为n-k。

练习12.36 证明：最大化 $frac(x^T A x, x^T x)$ 等价于在 x 具有单位长度的条件下最大化 $x^T A x$。

练习12.37 设 A 是一个对称矩阵，其最小特征值为 $lambda_op("min") .$。请给出 $A^(- 1) .$ 中最大元素的一个上界。

练习12.38 设 $A$ 是一个 $n$ 个顶点的完全图（无自环）的邻接矩阵。因此，$A$ 的每一行除对角元素为零外其余元素全为1。$A .$ 的谱是什么？

练习12.39 设 $A$ 是一个无向图 $G .$ 的邻接矩阵。证明：$A$ 的特征值 $lambda_1$ 至少为 $G.$ 的平均度。

练习12.40 给定两个随机向量 x 和 y 的概率分布，我们希望拉伸空间以最大化它们之间的期望距离。因此，我们将每个坐标乘以某个量 $a_i .$ 我们限制 $sum^d a_i^2 = d .$ 因此，如果我们将某个坐标增加 $a_i >$ 1，其他某个坐标必须 $i =1$ 缩小。给定随机向量 $x$ =$( x_1 , x_2 , . . . , x_d )$ 和 $y$ =$( y_1 , y_2 , . . . , y_d )$，我们应该如何选择 $a_i$ 以最大化 $E ( | x - y |^2 )$？$a_i$ 拉伸不同的坐标。假设

#eqrows((
  $ y_i = cases(0 & frac(1, 2), 1 & frac(1, 2)) $,
  $ y_i = $,
  $ 1^(frac(1, frac(2_1, 2))) $
))

并且 $x_i$ 具有某个任意分布。

练习12.41 在约束 $x^2 + y^2$ = 1 下最大化 x+y。
