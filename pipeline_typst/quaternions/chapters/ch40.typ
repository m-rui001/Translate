#import "../style.typ": *


= 第40章　经典模形式

本章介绍经典模群上的模形式。本章既为本书最后一部分中的推广提供动机，也给出其中重要的例子。

== 40.1　格上的函数

本节将商空间 $Gamma backslash H^2$（其中 $Gamma = "PSL"_2(bb(Z))$）解释为格的模空间，并研究商空间上的函数。关于经典模形式有大量参考文献，包括 Apostol [Apo90, Chapters 1–2]、Diamond–Shurman [DS2005]、Miyake [Miy2006, Chapter 4]、Lang [Lang95, §1] 以及 Serre [Ser73, Chapter VII]。关于本节，复椭圆曲线的复解析理论以及它与艾森斯坦级数之间的关系，可参见 Silverman [Sil2009, Chapter VI]。

回忆第 35.3.3 节，$Y = Gamma backslash H^2$ 参数化按相似变换计的复格，即存在双射
$ Y = Gamma backslash H^2 arrow.r { {Lambda subset.eq bb(C) : Lambda "为格"} } / tilde.eq, quad Gamma tau mapsto [bb(Z) + bb(Z) tau]. $ (40.1.1)

特别地，相似变换类的集合自然带有黎曼曲面的结构；现在我们希望将其具体化。我们将证明，在格的集合上存在自然的全纯函数，使我们能够超越双射 (40.1.1)，显式实现 $Y$ 上的复结构。

设 $Lambda subset bb(C)$ 是一个格。为了写下复模，我们按如下方式对 $Lambda$ 求平均，并使之收敛。

#defn("40.1.2")[对于 $k in bb(Z)_(>2)$，格 $Lambda$ 的 $k$ 重艾森斯坦级数定义为
$ G_k(Lambda) = sum_(lambda in Lambda, lambda ne 0) 1/(lambda^k). $
]

如果 $k$ 为奇数，则 $G_k(Lambda) = 0$，因此以下设 $k in 2bb(Z)_(ge 2)$。

#lem("40.1.3")[级数 $G_k(Lambda)$ 绝对收敛。]

*证明.* 除以相似变换外（这不影响收敛性），不妨设 $Lambda = bb(Z) + bb(Z) tau$，其中 $tau in H^2$。于是我们考虑相应的绝对值之和
$ sum_(lambda in bb(Z) + bb(Z) tau, lambda ne 0) 1/abs(lambda)^k
= sum_((m,n) in bb(Z)^2, (m,n) ne (0,0)) 1/abs(m + n tau)^k. $ (40.1.4)

满足 $r le abs(m tau + n) < r + 1$ 的点对 $(m,n)$ 的数目，等于面积为 $pi (r+1)^2 - pi r^2 = O(r)$ 的环带中的格点数目，因此这样的点有 $O(r)$ 个；于是级数 (40.1.4) 被（某个常数倍的）级数
$ sum_(r=1)^infinity r^(1-k) $
控制，而后者在 $k > 2$ 时收敛。$quad □$

*40.1.5.* 对于 $z in H^2$ 以及 $k in 2bb(Z)_(ge 2)$，定义
$ G_k(z) = G_k(bb(Z) + bb(Z)z) = sum_((m,n) in bb(Z)^2, (m,n) ne (0,0)) 1/(m+n z)^k. $ (40.1.6)

#lem("40.1.7")[$G_k(z)$ 在 $z in H^2$ 上全纯，并且对于所有
$ gamma = mat(a,b;c,d) in "PSL"_2(bb(Z)) ，$
$ G_k(gamma z) = (c z + d)^k G_k(z). $
]

*证明.* 对于 $z in cal(F)$，结论成立，因为
$ abs(m+n z)^2 = m^2 + 2m n "Re"(z) + n^2 abs(z)^2 ge m^2 - m n + n^2 = abs(m+n omega)^2 $
从而 $abs(G_k(z)) le abs(G_k(omega))$；因此由魏尔斯特拉斯 $M$ 判别法，$G_k(z)$ 在 $z in cal(F)$ 上全纯：由莫雷拉定理，一致收敛蕴含全纯性。

现在，对于所有 $gamma = mat(a,b;c,d) in Gamma$，我们断言
$ G_k(gamma z) = (c z + d)^k G_k(z). $ (40.1.8)

（注意这不依赖于符号的选择）：事实上，
$ 1/(m+n(gamma z)) = (c z+d)/((b n+d m)+(a n+c m)z). $ (40.1.9)

而映射
$ (n,m) mapsto (n,m) mat(a,b;c,d) = (a n+c m, b n+d m) $
是 $bb(Z)^2 - {(0,0)}$ 的一个置换，因此由绝对收敛性可以重排求和，从而得到
$ G_k(gamma z)
= sum_((m,n) in bb(Z)^2, (m,n) ne (0,0)) 1/((b n+d m)+(a n+c m)z)^k (c z+d)^k $ (40.1.10)
$ quad = (c z+d)^k sum_((m,n) in bb(Z)^2, (m,n) ne (0,0)) 1/(m+n z)^k
= (c z+d)^k G_k(z). $

通过传递性，由于 $Gamma cal(F) = H^2$，我们看到 $G_k(z)$ 在整个 $H^2$ 上全纯。$quad □$

*40.1.11.* 在这一（略长的）段落中，我们把上面的艾森斯坦级数理论与椭圆曲线理论联系起来。

设 $Lambda subset bb(C)$ 是一个格。我们定义相对于 $Lambda$ 的魏尔斯特拉斯 $w p$ 函数为
$ w p(z) = w p(z; Lambda) = 1/z^2 + sum_(lambda in Lambda, lambda ne 0) (1/(z-lambda)^2 - 1/lambda^2). $ (40.1.12)

我们有
$ abs(1/(z-lambda)^2 - 1/lambda^2)
le abs(z)(2 abs(lambda)+abs(z))/(abs(lambda)^2 (abs(lambda)-abs(z))^2)
= O(1/abs(lambda)^3). $ (40.1.13)

因此如上所述，我们看到 $w p(z)$ 对所有 $z in bb(C) backslash Lambda$ 绝对收敛，并且在紧子集上一致收敛，从而在 $bb(C) backslash Lambda$ 上定义了一个全纯函数。由于
$ 1/(z-lambda)^2 - 1/lambda^2 = sum_(n=1)^infinity (n+1) z^n/lambda^(n+2), $ (40.1.14)
这是通过对几何级数求导得到的，我们发现
$ w p(z) = 1/z^2 + sum_(k=3)^infinity (k-1) G_k(Lambda) z^(k-2)
= 1/z^2 + 3 G_4(Lambda) z^2 + 5 G_6(Lambda) z^4 + dots. $ (40.1.15)

对 $z$ 求导并平方，我们得到
$ (d w p/d z)^2 = 4/z^6 - 24 G_4(Lambda)/z^2 - 80 G_6(Lambda) + dots. $ (40.1.16)

展开前几项，我们发现
$ f(z) = (d w p/d z)^2 - 4w p(z)^3 + 60 G_4(Lambda) w p(z) + 140 G_6(Lambda) = O(z^2) $
在 $z=0$ 处全纯，并且对于所有 $lambda in Lambda$ 满足 $f(z+lambda)=f(z)$。由周期性，$f(z)$ 在 $Lambda$ 的一个基本平行四边形中取得其最大值；于是根据刘维尔定理，$f$ 在 $bb(C)$ 上有界，因此为常数。由于 $f(0)=0$，我们得出 $f(z)$ 恒等于零。

按照惯例，记
$ g_4 = g_4(Lambda) = 60 G_4(Lambda) quad "and" quad g_6 = g_6(Lambda) = 140 G_6(Lambda). $

并令
$ x(z) = w p(z; Lambda) quad "and" quad y(z) = d w p/d z (z; Lambda). $

映射
$ C/Lambda arrow.r P^2(bb(C)), quad z mapsto (x(z) : y(z) : 1) $ (40.1.17)
的像由仿射方程
$ y^2 = 4x^3 - g_4 x - g_6 $
切出；映射 (40.1.17) 是黎曼曲面之间的一个同构。展望定义 42.1.1，这个映射将 $C/Lambda$ 表示为一个定义在 $bb(C)$ 上的椭圆曲线。

为了产生在商空间 $Gamma backslash H^2$ 上良定义的全纯函数，我们可以取艾森斯坦级数之比；不久我们将构造一个映射
$ j : H^2 arrow.r bb(C) $ (40.1.18)
它由这种方式得到，并定义一个双射的全纯映射 $Gamma backslash H^2 tilde.eq bb(C)$（定理 40.3.8）。

*40.1.19.* 艾森斯坦级数也可以被看作在群 $PSL_2(bb(Z))$ 的（陪集）上作加权平均，如下所示。

令 $Gamma_infinity le Gamma = "PSL"_2(bb(Z))$ 为 $infinity$ 的稳定子群；于是 $Gamma_infinity$ 是由
$ T = mat(1,1;0,1) $
生成的无限循环群。我们考虑陪集 $Gamma_infinity backslash Gamma$：对于 $t in bb(Z)$ 以及 $gamma = mat(a,b;c,d)$，有
$ T^t gamma = mat(a+t c, b+t d;c,d) ，$
其底行相同。因此，函数 $(c z+d)^(-2)$ 在陪集 $Gamma_infinity gamma$ 上良定义。于是可以形成级数
$ E_k(z) = 1/2 sum_(Gamma_infinity gamma in Gamma_infinity backslash Gamma) 1/(c z+d)^k
= 1/2 sum_((c,d) in bb(Z)^2, gcd(c,d)=1) 1/(c z+d)^k, $ (40.1.20)
其中因子 $2$ 来自 $PSL_2(bb(Z))$ 中符号的选择。由于每个非零 $(m,n) in bb(Z)^2$ 都可以写成 $(m,n)=r(c,d)$，其中 $r = gcd(m,n)>0$ 且 $gcd(c,d)=1$，我们得到
$ G_k(z) = zeta(k) E_k(z). $

== 40.2　▷艾森斯坦级数作为模形式

在上一节中，我们看到，自然定义的和（艾森斯坦级数）给出了 $H^2$ 上的函数，这些函数在自然的不变性意义下关于 $op("PSL")_2(bb(Z))$ 变换。本节将更系统地研究这一点。

#defn("40.2.1")[设 $k in 2 bb(Z)$，且 $Gamma l t.eq op("PSL")_2(bb(R))$ 为富克斯群。映射 $f: H^2 arrow.r bb(C) union {infinity}$ 称为关于 $Gamma$ 权 $k$ 不变，如果

#eqn("40.2.2")[$f(gamma z) = (c z+d)^k f(z) quad "对所有 " gamma = mat(a,b;c,d) in Gamma$]]

*40.2.3.* 若 $f$ 是权 $k$ 不变的，且 $f^p r i m e$ 是权 $k^p r i m e$ 不变的，则 $f f^p r i m e$ 是权 $k+k^p r i m e$ 不变的；若进一步 $k^p r i m e=k$，则 $f+f^p r i m e$ 是权 $k$ 不变的。因此，权 $k$ 不变函数的集合具有 $bb(C)$-向量空间结构。

*40.2.4.* 关于 $Gamma$ 的权 $k$ 不变性可以在 $Gamma$ 的一组提升到 $op("SL")_2(bb(Z))$ 的生成元上检验，具体如下。对 $gamma = mat(a,b;c,d) in op("SL")_2(bb(R))$，定义 $j(gamma; z) = c z+d$。则式 (40.2.2) 可改写为 $f(gamma z) = j(gamma; z)^k f(z)$。

对 $gamma^p r i m e in Gamma$，我们计算得 $j$ 满足余循环关系

#eqn("40.2.5")[$j(gamma gamma^p r i m e; z) = j(gamma; gamma^p r i m e z)j(gamma^p r i m e; z)$]

因为若 $gamma^p r i m e = mat(a^p r i m e,b^p r i m e;c^p r i m e,d^p r i m e)$，则

#eqn("40.2.6")[$j(gamma; gamma^p r i m e z) = c frac(a^p r i m e z+b^p r i m e, c^p r i m e z+d^p r i m e) + d = frac((c a^p r i m e+d c^p r i m e)z+(c b^p r i m e+d d^p r i m e), c^p r i m e z+d^p r i m e)$]

因此，若映射 $f$ 满足 $f(gamma z) = j(gamma; z)^k f(z)$ 和 $f(gamma^p r i m e z) = j(gamma^p r i m e; z)^k f(z)$，则

#eqn("40.2.7")[$f(gamma(gamma^p r i m e z)) = j(gamma; gamma^p r i m e z)^k f(gamma^p r i m e z)
= j(gamma; gamma^p r i m e z)^k j(gamma^p r i m e; z)^k f(z) \
= j(gamma gamma^p r i m e; z)^k f(z).$]

由于 $op("PSL")_2(bb(Z))$ 由 $S,T$ 生成，由式 (40.2.7) 可知，映射 $f$ 关于 $op("PSL")_2(bb(Z))$ 权 $k$ 不变，当且仅当对所有 $z in H^2$，以下两个等式成立：

#eqn("40.2.8")[$f(z+1) = f(z) \
f(-1/z) = z^k f(z)$]

*40.2.9.* 由于

#eqn("40.2.10")[$frac(d(gamma z), d z) = frac(1, (c z+d)^2)$]

映射 $f$ 的权 $k$ 不变性 (40.2.2) 可改写为

#eqn("40.2.11")[$f(gamma z) d(gamma z)^(tensor k/2) = f(z) d z^(tensor k/2)$]

因此，等价地说，微分 $f(z) d z^(tensor k/2)$ 在 $Gamma$ 下（直接）不变。

*40.2.12.* 设 $f: H^2 arrow.r bb(C)$ 是关于富克斯群 $Gamma$ 的权 $k$ 亚纯映射，且 $Gamma$ 包含 $mat(1,1;0,1)$。那么 $f(z+1)=f(z)$。若 $f$ 可在 $q = exp(2 pi i z)$ 中展开为傅里叶级数

#eqn("40.2.13")[$f(z) = sum_(n=-infinity)^infinity a_n q^n in bb(C)((q))$]

其中 $a_n in bb(C)$，且对除有限多个 $n<0$ 之外的所有 $n$ 都有 $a_n=0$，则称 $f$ 在 $infinity$ 处亚纯；若进一步对所有 $n<0$ 都有 $a_n=0$，则称 $f$ 在 $infinity$ 处全纯。

更一般地，设 $Gamma l t.eq op("PSL")_2(bb(Z))$ 为有限指数子群。对 $gamma in op("PSL")_2(bb(Z))$，定义

#eqn("40.2.14")[$f[gamma]_k(z) := j(gamma; z)^(-k) f(gamma z)$]

则 $f[gamma]_k(z)$ 关于群 $gamma^(-1) Gamma gamma$ 权 $k$ 不变。若对每个 $gamma in op("PSL")_2(bb(Z))$，函数 $f[gamma]_k$ 都在上述意义下于 $infinity$ 处亚纯，则称 $f$ 在尖点处亚纯。由于 $f$ 关于权 $k$ 不变，要检验 $f$ 是否在尖点处亚纯，只需取有限个陪集 $Gamma backslash op("PSL")_2(bb(Z))$ 的代表元。（“尖点”这一名称源于由抛物稳定子群得到的 $infinity$ 处的几何描述，参见定义 33.4.5。）

最后，若对所有 $gamma in op("PSL")_2(bb(Z))$，$f[gamma]_k(z)$ 都在 $infinity$ 处全纯，则称 $f$ 在尖点处全纯；若对所有 $gamma$ 都有 $f[gamma]_k(infinity)=0$，则称 $f$ 在尖点处消失。

#defn("40.2.15")[设 $k in 2 bb(Z)$，且 $Gamma l t.eq op("PSL")_2(bb(Z))$ 为有限指数子群。权 $k$ 亚纯模形式是一个亚纯映射 $f: H^2 arrow.r bb(C)$，它关于 $Gamma$ 权 $k$ 不变且在尖点处亚纯。权 $0$ 的亚纯模形式称为亚纯模函数。

权 $k$（全纯）模形式是一个全纯映射 $f: H^2 arrow.r bb(C)$，它关于 $Gamma$ 权 $k$ 不变且在尖点处全纯。权 $k$ 的尖点形式是一个在尖点处消失的权 $k$ 全纯模形式。]

记 $M_k(Gamma)$ 为 $Gamma$ 的权 $k$ 模形式的 $bb(C)$-向量空间，记 $S_k(Gamma) subset.eq M_k(Gamma)$ 为尖点形式子空间。

#lem("40.2.16")[艾森斯坦级数 $G_k(z)$ 是 $op("PSL")_2(bb(Z))$ 的权 $k in 2 bb(Z)_(ge 2)$ 全纯模形式，其傅里叶展开为

#eqn("40.2.17")[$G_k(z) = 2 zeta(k) + frac(2(2 pi i)^k, (k-1)!) sum_(n=1)^infinity sigma_(k-1)(n) q^n$]

其中

$zeta(k) = sum_(n=1)^infinity frac(1, n^k)$

且

$sigma_(k-1)(n) = sum_(d|n, d>0) d^(k-1)$.]

*证明.* 我们从公式

#eqn("40.2.18")[$pi cot(pi z) = sum_(m=-infinity)^infinity frac(1, z+m) = lim_(M arrow.r infinity) sum_(m=-M)^M frac(1, z+m)$]

开始（习题 40.2）。令 $q = exp(2 pi i z)$，则

$cot(pi z) = frac(cos(pi z), sin(pi z)) = i frac(q+1, q-1) = i (1 + frac(2, q-1))$

于是得到傅里叶展开

#eqn("40.2.19")[$pi cot(pi z) = pi i - 2 pi i sum_(n=1)^infinity q^n$]

令式 (40.2.18)–(40.2.19) 两边相等，并对两边求 $k-1$ 次导数，得到

#eqn("40.2.20")[$sum_(m=-infinity)^infinity frac(1, (m+z)^k) = frac((2 pi i)^k, (k-1)! ) sum_(n=1)^infinity n^(k-1) q^n$]

（因为 $k$ 为偶数）。因此

$
G_k(z) = sum_((m,n) ne (0,0)) frac(1, (m+n z)^k)
= 2 zeta(k) + 2 sum_(n=1)^infinity sum_(m=-infinity)^infinity frac(1, (m+n z)^k).
$

将 $n$ 换作 $a$，再在式 (40.2.20) 中代入 $z mapsto n z$，并对 $n$ 求和，得到

#eqn("40.2.21")[$G_k(z) = 2 zeta(k) + frac(2(2 pi i)^k, (k-1)! ) sum_(n=1)^infinity sum_(a=1)^infinity a^(k-1) q^(a n) \
= 2 zeta(k) + frac(2(2 pi i)^k, (k-1)! ) sum_(n=1)^infinity sum_(d|n) d^(k-1) q^n,$]

第二步将各项合并。由定义，$G_k$ 在 $infinity$ 处全纯。□

*40.2.22.* 因此，我们定义归一化艾森斯坦级数

$E_k(z) = frac(1, 2 zeta(k)) G_k(z)$

（另见 40.1.19）。有

#eqn("40.2.23")[$E_k(z) = 1 - frac(2k, B_k) sum_(n=1)^infinity sigma_(k-1)(n) q^n$]

其中 $B_k in bb(Q)^times$ 是下列生成函数的泰勒系数：

$
frac(x, e^x-1) = sum_(k=0)^infinity B_k frac(x^k, k!)
= 1 - frac(1,2) x + frac(1,6) frac(x^2, 2!) - frac(1,30) frac(x^4, 4!) + frac(1,42) frac(x^6, 6!) + dots
$

（习题 40.3）：有理数 $B_k$（其中 $k in 2 bb(Z)_(ge 0)$ 时 $B_k ne 0$）称为伯努利数。展开可得

$
E_4(z) = 1 + 240q + 2160q^2 + 6720q^3 + 17520q^4 + dots \
E_6(z) = 1 - 504q - 16632q^2 - 122976q^3 - 532728q^4 - dots.
$

#rem("40.2.24")[艾森斯坦级数的概念可以自然地推广到比安基群 $op("PSL")_2(bb(Z)_F)$，其中 $F$ 是虚二次域：见 Elstrodt–Grunewald–Mennicke [EGM98, 第 3 章]。]

== 40.3　▷经典模形式

本节研究 $op("PSL")_2(bb(Z))$ 的模形式；为简化记号，记 $Gamma := op("PSL")_2(bb(Z))$。

*40.3.1.* 设 $f$ 是 $Gamma = op("PSL")_2(bb(Z))$ 的权 $k$ 亚纯模形式。若 $k=0$，即 $f$ 是模函数，则 $f$ 下降为 $Y := Gamma backslash H^2$ 上的亚纯函数。对非零权的形式而言，这一点虽不成立，但由权 $k$ 不变性 (40.2.2)，零点或极点的阶 $ord_z(f)$ 在轨道 $Gamma z$ 上定义良好。对于傅里叶展开式 (40.2.13)，定义

$
ord_infinity(f) := ord_q (sum_n a_n q^n) = min({n : a_n ne 0}).
$

形式 $f$ 在 $Y$ 中只有有限多个零点或极点，即只有有限多个零点或极点的 $Gamma$-轨道：由于 $f$ 在 $infinity$ 处亚纯，存在 $epsilon>0$，使得当 $0 < |q| < epsilon$ 时，$f$ 没有零点或极点；因此当

$I m z > M = frac(log(1/epsilon), 2 pi)$

时，$f$ 没有零点或极点。而标准基本域中满足 $I m z le M$ 的部分是紧的；又由于 $f$ 在 $H^2$ 上亚纯，它在这部分中也只有有限多个零点或极点。

*40.3.2.* 类似地，稳定子群的阶 $e_z := \# "Stab"_Gamma(z)$ 在轨道 $Gamma z$ 上定义良好，因为同一轨道中的点具有共轭的稳定子群。由 35.1.14，

#eqn("40.3.3")[$e_z = cases(3 & "若 " Gamma z = Gamma omega, 2 & "若 " Gamma z = Gamma i, 1 & "其他情况。")$]

#prop("40.3.4")[设 $f: H^2 arrow.r bb(C)$ 是 $Gamma = op("PSL")_2(bb(Z))$ 的非零亚纯模形式。则

#eqn("40.3.5")[$ord_infinity(f) + sum_(Gamma z in Gamma backslash H^2) frac(1, e_z) ord_z(f) = frac(k, 12)$]

其中 $e_z := \# "Stab"_Gamma(z)$。]

式 (40.3.5) 中只有有限项，这是由 40.3.1 得出的；稳定子由 40.3.2 给出。

*证明.* 参见 Serre [Ser73, §3, 定理 3]：证明是在 ◊ 的边界上计算轮廓积分 $frac(1, 2 pi i) integral (d f)/f$。另一种看法是，这一结论体现了黎曼–罗赫定理：参见 Diamond–Shurman [DS2005, §3.5]。□

*40.3.6.* 我们有 $E_4(S T z) = (z + 1)^4 E_4(z)$；由于 $(S T)(omega) = omega$，因此
$E_4(omega) = (omega + 1)^4 E_4(omega) = omega^2 E_4(omega)$，
从而 $E_4(omega) = 0$。由于 $E_4$ 在 $bb(H)$ 上全纯，对所有 $z in bb(H)$ 都有 $op("ord")_z(E_4) in bb(Z)_(ge 0)$，所以由命题 40.3.4 可知，$E_4(z)$ 在 ◊ 中没有其他零点。类似地，
$E_6(i) = E_6(S i) = i^6 E_6(i) = -E_6(i)$，
所以 $E_6(i) = 0$，且 $E_6(z)$ 没有其他零点。

同理，函数
#eqn("40.3.7")[$Delta(z) = frac(E_4(z)^3 - E_6(z)^2, 1728) = q - 24q^2 + 252q^3 - 1472q^4 + dots$]
是一个权为 12 的模形式，在 $bb(H)$ 上没有零点，并且 $op("ord")_infinity(Delta) = 1$。

我们给出命题 40.3.4 的两个应用。首先，得到式 (40.1.18) 中所承诺的识别。

#thm("40.3.8")[函数
#eqn("40.3.9")[$j(z) = frac(E_4(z)^3, Delta(z)) = frac(1, q) + 744 + 196884q + 21493760q^2 + dots$]
是 $PSL_2(bb(Z))$ 的亚纯模函数，在 $bb(H)$ 上全纯，并定义一个双射
$Y = Gamma backslash bb(H) arrow.r bb(C)$。]

*证明.* 函数 $j$ 是权为 0 的函数，因为它是两个权为 12 的不变模形式之比，因此在 $Gamma$ 作用下不变。由于 $E_4$ 在 $bb(H)$ 上全纯，且 $Delta$ 在 $bb(H)$ 上全纯并且没有零点，所以它们的比在 $bb(H)$ 上全纯；$j(z)$ 在 $z = infinity$ 处有一个简单极点，对应于 $Delta$ 在 $z = infinity$ 处的一个简单零点。由 40.3.6 得 $j(i) = 1728$，且 $j(z) - 1728$ 在 $z = i$ 处有一个二重零点，而 $j(z)$ 在 $z = omega$ 处有一个三重零点。

为证明 $j$ 是双射，我们说明对每个 $c$，$j(z) - c$ 在 $Y$ 中恰有一个零点 $Gamma z$。若 $c ne 0, 1728$，这由命题 40.3.4 立即得出；若 $c = 0, 1728$，则由零点的重数同样得出结论。□

#rem("40.3.10")[如今，$j(z)$ 的定义已成为标准，但它涉及一些选择。在某些情况下（包括推广到阿贝尔曲面的情形，见 43.5.7），记住艾森斯坦级数本身的取值会更方便，具体如下。对 $z in bb(H)$，我们关联一对 $(E_4(z), E_6(z)) in bb(C)^2$；若 $gamma in Gamma$ 且 $z' = gamma z$，则
$(E_4(z'), E_6(z')) = (delta^4 E_4(z), delta^6 E_6(z))$，
其中 $delta = j(gamma; z) in bb(C)^times$。因此，我们定义带权射影 $(4, 6)$-空间为
$P(4, 6)(bb(C)) := (bb(C)^2 setminus {(0, 0)}) / s i m$，
其中
$(E_4, E_6) s i m (delta^4 E_4, delta^6 E_6)$
对 $delta in bb(C)^times$ 成立。我们将等价类记作 $(E_4 : E_6) in P(4, 6)(bb(C))$。映射
$j : P(4, 6)(bb(C)) arrow.r P^1(bb(C))$
由
$j(E_4 : E_6) = frac(1728 E_4^3, E_4^3 - E_6^2)$
给出，它是良定义的双射——参见 Silverman [Sil2009, 命题 III.1.4(b)]。]

最后，我们给出（全纯）模形式环的完整描述。由 40.2.3，$bb(C)$-向量空间
$M(Gamma) = b i g o p_(k in 2bb(Z)) M_k(Gamma)$
在乘法下具有一个（分次）$bb(C)$-代数的结构；我们称 $M(Gamma)$ 为 $Gamma$ 的模形式环。

#thm("40.3.11")[我们有 $M(Gamma) = bb(C)[E_4, E_6]$，即 $PSL_2(bb(Z))$ 的每个模形式都可以写成 $E_4, E_6$ 的多项式。

特别地，当 $k < 0$ 时，$M_k(Gamma) = {0}$。]

*证明.* 我们有 $M(Gamma) supset.eq bb(C)[E_4, E_6]$，因此只需证明反向包含。参照命题 40.3.4，考虑求解
$a_1 + frac(a_2, 2) + frac(a_3, 3) = frac(k, 12)$，
其中 $a_1, a_2, a_3 in bb(Z)_(ge 0)$。当 $k < 0$ 时没有这样的解；当 $k = 0, 2, 4, 6, 8, 10$ 时，解唯一；相应地，$M_k(Gamma)$ 分别由 $1, 0, E_4, E_6, E_4^2, E_4 E_6$ 张成。

对所有偶数 $k ge 4$，都存在 $a, b in bb(Z)_(ge 0)$ 使得 $4a + 6b = k$（若 $k ge 10$ 且 $k equiv 2 (mod 4)$，则 $k - 6 ge 4$ 且 $4 | (k - 6)$），因此 $E_4^a E_6^b in M_k(Gamma)$（由 40.2.22），且 $E_4^a E_6^b(infinity) = 1$。令 $S_k(Gamma) subset.eq M_k(Gamma)$ 为在 $infinity$ 处消失的模形式子空间。于是由线性代数以及上一段可知，对 $k le 10$，
$M_k(Gamma) = bb(C) E_4^a E_6^b oplus S_k(Gamma)$，且 $S_k(Gamma) = {0}$。

我们断言，对所有 $k$，乘以 $Delta$ 给出 $bb(C)$-向量空间之间的同构
$M_k(Gamma) tilde.eq S_(k+12)(Gamma)$：除以 $Delta$ 定义其逆映射，因为由 40.3.6，$Delta$ 在 $infinity$ 处有一个简单零点，且在 $bb(H)$ 上没有零点。结论现由对 $k ge 0$ 的归纳法得出。□

== 40.4　θ 级数

一类重要的经典模形式由 θ 级数构造而来，它们计数正定二次型表示整数的方式。这里我们只介绍一般理论的一小部分。

设 $Q : bb(Z)^m arrow.r bb(Z)$ 是一个 $m$ 个变量的正定整二次型，并假设 $m = 2k$ 是正偶数。我们定义 $Q$ 的 θ 级数为
#eqn("40.4.1")[$Theta_Q : bb(H) arrow.r bb(C) \
Theta_Q(z) = sum_(x in bb(Z)^m) e^(2 pi i Q(x) z) = sum_(n=0)^infinity r_Q(n) q^n$]
其中 $q = e^(2 pi i z)$，并且
$r_Q(n) = \#{x in bb(Z)^m : Q(x) = n} < infinity$
计数半径为 $sqrt(n)$ 的球面上的格点数。

#lem("40.4.2")[$Theta_Q(z)$ 是全纯函数。]

*证明.* 由于 $Q$ 是正定的，存在 $c in bb(R)_(>0)$ 使得
$Q(x) ge c(x_1^2 + dots + x_m^2)$。
因此 $r_Q(n) = O(n^k)$，而级数 $Theta_Q(z)$ 被（某个常数倍的）$sum_(n=1)^infinity n^k q^n$ 控制，故收敛为全纯函数。□

令 $[T]$ 为与 $Q$ 关联的对称双线性型的格拉姆矩阵；则 $[T] in M_m(bb(Z))$ 是一个对称整矩阵，且对角线元素均为偶数。令 $d = det Q = det[T] in bb(Z)$。那么 $d A^(-1) in M_m(bb(Z))$ 是伴随矩阵，且它仍为对称矩阵。

#defn("40.4.3")[使得 $N A^(-1)$ 为整数矩阵且对角线元素均为偶数的最小正整数 $N in bb(Z)_(>0)$，称为 $Q$ 的级。]

我们回顾同余子群的定义，见 35.4.5。

#thm("40.4.4")[$Q$ 的 θ 级数 $Theta_Q(z)$ 是 $Gamma_1(N)$ 上权为 $k$ 的模形式。]

*证明.* 遗憾的是，在这一一般性下，证明将使我们离题太远。基本上，$Theta_Q$ 的变换公式由泊松求和及细致计算得出：参见 Eichler [Eic73, §I.3, 命题 2]、Miyake [Miy2006, 推论 4.9.5] 或 Ogg [Ogg69, 第 VI 章]。□

*40.4.5.* 我们可以更具体地描述 $Theta_Q(z)$ 的变换群。为 $Q$ 关联特征标 $chi$，定义为
$chi(n) = ((-1)^k det Q / n)$。
于是，对所有 $gamma = mat(a, b; c, d) in Gamma_0(N)$，都有
$Theta_Q(gamma z) = chi(d)(c z + d)^k Theta_Q(z)$；
相应地，我们称 $Theta_Q$ 为一个级为 $N$、特征标为 $chi$ 的模形式。

== 40.5　海克算子

值得注意的是，权为 $k$ 的模形式的 $bb(C)$-向量空间 $M_k(Gamma_0(N))$ 带有一族彼此交换的半单算子作用，称为海克算子。这些算子可以解释为对固定指标的子格上的模形式取平均；为简洁起见，我们采用更显式的定义。更多参考资料见 Diamond–Shurman [DS2005, 第 5 章] 或 Miyake [Miy2006, §2.7, §4.5]。

下文始终令 $N in bb(Z)_(ge 1)$。令
$O = O_0(N) := {mat(a, b; c, d) in M_2(bb(Z)) : N | c} subset.eq M_2(bb(Z))$
为 $M_2(bb(Q))$ 中级为 $N$ 的标准艾希勒序，并令 $Gamma = Gamma_0(N) = O^1 / {plus.minus 1}$。

设 $n in bb(Z)$、$n ge 1$ 且 $gcd(n,N)=1$。考虑集合
#eqn("40.5.1")[$O_n = {alpha in O : det(alpha) = n}$].

显然，$O^1$ 通过乘法在 $O_n$ 上有左作用（也有右作用）。

#lem("40.5.2")[$O^1 backslash O_n$ 的一组代表元由下列形式的矩阵给出：
$mat(a,b; 0,d)$，其中 $a d=n$、$a>0$ 且 $0 le b < d$。]

*证明.* 该引理可仿照引理 26.4.1(b)，利用初等因子理论证明，不过这里使用的是行变换（即左乘作用）。□

#ex("40.5.3")[当 $p$ 是不整除 $N$ 的素数时，$O^1 backslash O_p$ 可由以下 $p+1$ 个矩阵表示：
$mat(p,0;0,1), mat(1,0;0,p), mat(1,1;0,p), dots, mat(1,p-1;0,p)$.]

#defn("40.5.4")[$n in bb(Z)$、$n ge 1$ 且 $gcd(n,N)=1$ 时，定义海克算子
$T(n) : M_k(Gamma) arrow.r M_k(Gamma)$，
#eqn("40.5.5")[$(T(n) f)(z) = n^(k/2-1) sum_(O^1 alpha in O^1 backslash O_n) j(alpha;z)^(-k) f(alpha z)$].]

由自守条件 $f(gamma z) = j(gamma;z)^k f(z)$ 及余循环关系 (40.2.5)，海克算子定义良好，并保持权 $k$ 不变性。

*40.5.6.* 由引理 40.5.2，可更明确地写成
#eqn("40.5.7")[$(T(n)f)(z) = n^(k-1) sum_(a d=n, a>0) d^(-k) sum_(b=0)^(d-1) f((a z+b)/d)$].

相应地，若 $f(z) = sum_(n=0)^infinity a_n q^n$，则 $(T(n)f)(z) = sum_(m=0)^infinity b_m q^m$，其中
#eqn("40.5.8")[$b_m = sum_(d|gcd(m,n), d>0) d^(k-1) a_(m n/d^2)$]
因此，特别地，当 $n=p$ 为素数时，
#eqn("40.5.9")[$b_m = cases(a_(pm) + p^(k-1) a_(m/p) & "若 " p|m, a_(pm) & "若 " p n o t i n m)$]

应用 (40.5.9) 可知，若 $f in M_k(Gamma)$ 且 $f(infinity)=0$（等价地，$a_0=0$），则 $T(n)f$ 也满足这一条件。对函数 $f[gamma]_k$（其中 $gamma in PSL_2(bb(Z))$）重复此论证（如 (40.2.14)），便得出算子 $T(n)$ 作用于尖点形式空间 $S_k(Gamma) subset.eq M_k(Gamma)$。

#prop("40.5.10")[对 $m,n in bb(Z)$ 且 $m,n ge 1$，有
#eqn("40.5.11")[$T(m)T(n) = sum_(d|gcd(m,n)) d^(k-1) T(m n/d^2)$].]

特别地，若 $gcd(m,n)=1$，则
$T(m)T(n)=T(n)T(m)=T(m n)$；
若 $p$ 是素数且 $r ge 1$，则
$T(p)T(p^r)=T(p^(r+1))+p^(k-1)T(p^(r-1))$.

*证明.* 这些结论由展开式 (40.5.8) 直接推出。□

#thm("40.5.12")[在 $M_k(Gamma_0(N))$ 上，满足 $gcd(n,N)=1$ 的海克算子 $T(n)$ 生成一个交换的半单 $bb(Z)$-代数。]

*证明.* 参见例如 Diamond–Shurman [DS2005, Theorem 5.5.4]。简言之，我们将艾森斯坦级数单独处理，并在尖点形式空间 $S_k(Gamma_0(N))$ 上进行论证。要证明这些算子是半单的，我们需要证明彼得森内积
$chevron.l f,g chevron.r = integral_(Gamma backslash cal(H)^2) f(z) overline(g(z)) y^k d mu(z)$
定义良好、正且非退化，然后验证这些算子关于此内积是正规算子。□

由定理 40.5.12 和线性代数可知，存在 $M_k(Gamma_0(N))$ 的一个 $bb(C)$-基 $f_i(z)$，其元素是所有 $T(n)$ 的共同特征函数。

== 习题

#exer("40.1")[▷ 设 $f: U arrow.r bb(C)$ 是一个函数，它在开集 $U supset.eq bb(C)$ 的邻域内亚纯，其中 $z in U$。设 $C$ 是一条圆弧上的曲线，该圆弧所在圆的半径为 $epsilon>0$、圆心为 $z$，且包含在 $U$ 内，总圆心角为 $theta$。证明
$lim_(epsilon arrow.r 0) integral_C (d f)/f = theta i ord_z(f)$.]

#exer("40.2")[▷ 证明公式
$pi cot(pi z) = sum_(m=-infinity)^infinity 1/(z+m)$
对 $z in bb(C)$ 成立。[提示：令 $h(z)$ 为左边与右边之差。它在远离 $bb(Z)$ 的地方有界，在变换 $z arrow.r T(z)=z+1$ 下不变；并且在 $0$ 的邻域内全纯（两边的主部都是 $1/z$），因而有界。所以 $h(z)$ 在 $bb(C)$ 上有界，从而为常数。]]

#exer("40.3")[▷ 本题给出欧拉利用伯努利数计算 $zeta(k)$ 的方法。与习题 36.12 一样，定义级数
#eqn("40.5.13")[$x/(e^x-1) = sum_(k=0)^infinity B_k x^k/k! = 1 - x/2 + x^2/12 - x^4/720 + dots in bb(Q)[ [x] ].$]

(a) 在 (40.5.13) 中代入 $x=2i z$，得到
$z cot z = 1 + sum_(k=2)^infinity B_k (2i z)^k/k!$。

(b) 对
$sin z = z product_(n=1)^infinity (1-z^2/(n^2 pi^2))$
取对数导数，证明
$z cot z = 1 - 2 sum_(k ge 2, k e v e n) sum_(n=1)^infinity (z/(n pi))^k$。

(c) 推出当 $k in 2bb(Z)_(ge 1)$ 时，
$zeta(k) = sum_(n=1)^infinity 1/n^k = -1/2 (2pi i)^k B_k/k!$.]

#exer("40.4")[我们定义了 $k ge 4$ 时的艾森斯坦级数 $G_k(z)$，并证明 $G_k(z) in M_k(SL_2(bb(Z)))$，即它是 $SL_2(bb(Z))$ 上权为 $k$ 的模形式。$k=2$ 的情形也很重要，不过分析时必须更加仔细。令
$G_2(z) := sum_((c,d) in bb(Z)^2, (c,d) ne (0,0)) 1/(c z+d)^2$。

(a) 证明 $G_2(z)$ 收敛（条件收敛），且满足
$G_2(z) = 2zeta(2) - 8pi^2 sum_(n=1)^infinity sigma(n)q^n$，
其中 $q=e^(2pi i z)$。

(b) 证明 $G_2(z+1)=G_2(z)$，且
$G_2(-1/z)=z^2G_2(z)-2pi i z$。
[提示：使用望远镜级数并重新排列各项。]

(c) 推出对所有 $gamma=mat(a,b;c,d)$，都有
$G_2(gamma z)=(c z+d)^2G_2(z)-2pi i c(c z+d)$。
[提示：使用余循环关系。]

(d) 定义
$G_2^*(z)=G_2(z)-pi/I m z$。
证明 $G_2^*(z)$ 在 $SL_2(bb(Z))$ 下具有权 2 不变性。]

#exer("40.5")[本题给出一个利用模形式证明雅可比关于将整数表示为四个平方数之和的方法。考虑函数
$vartheta(z) := sum_(n=-infinity)^infinity q^(n^2)$，
其中 $q:=e^(2pi i z)$ 且 $z in cal(H)^2$。[函数 $vartheta(z)$ 是单变量二次型 $x mapsto x^2$ 的 theta 级数。] 令 $r_4(n)$ 表示将 $n ge 0$ 表示为四个平方数之和的方法数。

(a) 证明
$Theta_Q(z) := vartheta(z)^4 = 1 + sum_(n=1)^infinity r_4(n)q^n = 1+8q+12q^2+dots$。

(b) 证明 $Theta_Q(z) in M_2(Gamma_0(4))$，即它是 $Gamma_0(4)$ 上的权 2 模形式。

(c) 证明 $dim_(bb(C)) M_2(Gamma_0(4))=2$ 且 $dim_(bb(C)) S_2(Gamma_0(4))=0$。

(d) 令
$G_(2,2)(z)=G_2(z)-2G_2(2z)$，
$G_(2,4)(z)=G_2(z)-4G_2(4z)$。
证明 $G_(2,2)$、$G_(2,4)$ 是 $M_2(Gamma_0(4))$ 的一组基。[提示：使用习题 40.4(c)。]

(e) 证明
$E_(2,2)(z):=-3/pi^2 G_(2,2)(z)=1+24 sum_(n=1)^infinity sigma^(2)(n)q^n$，
$E_(2,4)(z):=-1/pi^2 G_(2,4)(z)=1+8 sum_(n=1)^infinity sigma^(4)(n)q^n$，
其中
$sigma^(m)(n)=sum_(d|n, m n o t i n d) d$。

(f) 比较前几个系数，证明
$Theta_Q(z)=E_(2,4)(z)$。
由此推出对所有 $n>0$，都有 $r_4(n)=8sigma^(4)(n)$。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权。该协议允许任何非商业性的使用、分享、改编、分发以及以任何媒介或格式进行复制，但前提是：适当地注明原作者及来源，提供指向知识共享许可协议的链接，并说明是否作出修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非材料的署名行另有说明。如果某项材料不包含在本章的知识共享许可协议中，且您的预期使用不受法定规定许可或超出了许可范围，则您需要直接向版权持有人取得许可。
