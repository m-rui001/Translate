#import "../template.typ": *

= 附录 A：常用物理常数与换算因子

$"Re" = k_B N_A = 8.314462 "J"/( "mole" dot "K")$
$k_B = 1.380649 times 10^(-23) "J/K" = 8.617333 times 10^(-5) "eV/K"$
$N_A = 6.02214076 times 10^(23) "mol"^(-1)$
$V_"molar" = 22.4141 "l/mol"$（273.15 K，101,325 Pa）
$M_"air" = 28.9644 "g/mol"$
$e = 1.602176634 times 10^(-19) "C"$
$g = 9.80665 "m/s"^2$
$h = 6.62607015 times 10^(-34) "J-s" = 4.135667 times 10^(-15) "eV-s"$
$h/(2 pi) = 1.05457182 times 10^(-34) "J-s"$
$c = 2.99792458 times 10^8 "m/s"$
$epsilon_o = 8.8541878128 times 10^(-12) "F/m"$
$mu_o = 4 pi times 10^(-7) "H/m"$
$2 e / h = 483.5978484 "MHz/μV"$
$sigma = 5.6697 times 10^(-8) "W"/( "m"^2 "K"^4)$

自 2019 年 5 月 20 日（米制公约 144 周年）起，上述 $k_B$、$N_A$、$c$、$e$、$h$、$mu_o$、$epsilon_o$ 和 $2e/h$ 的值被视为精确值。

$1 "psi" = 6894.8 "Pa" = 2.307 "ft" "H"_2"O"$；$1 "psf" = 47.88 "Pa"$
$1 "torr" = 133.322 "Pa" = 1.0 "mm Hg"$
$1 "atm" = 101,325 "Pa"$；$1 "in H"_2"O" = 249.1 "Pa"$
$1 "bar" = 100 "kPa"$
$1 "ft"^3 = 28.317 "l"$
$1 "gal" = 3.785411784 "l" = 231 "in"^3$
$1 "gpm" = 63.088 "cm"^3/"s"$；$1 "cfm" = 4.72 times 10^(-4) "m"^3/"s"$
$1 "cal" = 4.184 "J"$
$1 "W" = 3.413 "BTU/h"$
$1 "ton" = 3517 "W"$（$equiv 12,000 "BTU/h"$）
$1 "hp" = 746 "W"$

= 附录 B：谐振器品质因数

“只有一块表的人知道时间；有两块表的人永远无法确定。”

谐振器的品质因数（Q）是衡量谐振“尖锐程度”的无量纲量。它之所以极为有用，一个重要原因是我们可以用许多等价方式来表达 Q。这种多样性使我们能够把最方便的实验方法与所关心的参数联系起来，并在我们想对结果进行理论或实验自洽性检查时，为我们提供“第二块表”。

*注意* 下面总结的结果假设所考虑的谐振是“孤立的”，因此不存在其他频率足够接近、从而会影响所考虑谐振的幅度或相位的谐振。

*Q 倍增因子* 对于给定的力 F 或压力 p，第 i 阶模态（$i = 0, 1, 2, 3$, …）在其谐振频率 $omega_i$ 处的响应幅度会被该模态的品质因数 $Q_i$ “放大”。

#eqn("B.1")[$ Q_i = abs((p(omega_i))/(p(omega = 0))) $]

*储能与耗散之比* 时间平均耗散功率在下面写作 $chevron.l Pi_"dissipated" chevron.r_t$。

#eqn("B.2")[$ Q = 2 pi (E_"stored")/(E_"dissipated"/"cycle") = (omega E_"stored")/(chevron.l Pi_"dissipated" chevron.r_t) $]

*集总元件储能与损耗之比* 对于固有频率为 $omega_o$、质量为 m、机械阻尼为 $R_m$、刚度为 K 的质量—弹簧系统；或类似的电感为 L、电阻为 $R_"dc"$、电容为 C 的电路；或声顺为 C、声惯量为 L 的声学系统，

#eqn("B.3")[$ Q = (omega_o m)/(R_m) = K/(omega_o R_m) = 1/(omega_o R_m C) = (omega_o L)/(R_"dc") $]

*半功率带宽* 如果 $-$3 dB 点的频率为 $f_+$ 和 $f_-$，那么谐振的完整 $-$3 dB 带宽 $Delta f = f_+$ $-$ $f_-$ 与品质因数 Q 通过谐振频率 $f_o = (f_+ f_-)^(1/2)$ 相关联，如下所示。

#eqn("B.4")[$ Q = (f_o)/(f_+ - f_-) = (omega_o)/(omega_+ - omega_-) quad "其中" quad f_o = sqrt(f_+ f_-) = (sqrt(omega_+ omega_-))/(2 pi) $]

*谐振处相位随频率的变化率* 如果力（或压力）与速度（或体积流量）之间的相移用弧度表示为  $phi$ ，或用角度表示为 $theta$，那么

#eqn("B.5")[$ Q = (omega_o)/2 (d phi)/(d omega)|_(omega_o) = (f_o)/2 (d phi)/(d f)|_(f_o) = f_o (pi)/(360) (d theta)/(d f)|_(f_o) approx (f_o)/(114.6) (d theta)/(d f)|_(f_o) $]

*自由衰减率* 如果振荡振幅衰减到其值的 $e^(-1) approx 0.368$ 所需的时间为 $tau = beta ^(-1) = (2 m) / R_m$，则

#eqn("B.5a")[$ Q = 1/2 omega _o tau = pi tau f_o = 1/2 k/ alpha = pi /( alpha lambda ) $]

指数空间衰减常数 $alpha$ 通过声速 $c$ 与时间衰减率 $tau$ 相关联，其中 $k$ 是波数，$lambda$ 是波长：$alpha = tau / c$。

类似地，$Q$ 表示为能量衰减到 $e^(-1)$ 所需周期数的 $2 pi$ 倍，或振幅衰减到 $e^(-1)$ 所需周期数的 $pi$ 倍。更一般地，

#eqn("B.6")[$ Q = ( pi N) / ln |x| $]

$N$ 是振幅衰减到原来的 $x$ 倍所需的周期数。

*反射系数* 在驻波谐振器中，驻波可以表示为向右和向左传播的行波的叠加。如果向左传播的波被反射后的振幅是向右传播波振幅的 $R < 1$ 倍，则向右传播波的系数由无穷几何级数 $1 + R + R^2 + R^3 + ...$ 给出，而向左传播波的振幅是该无穷和的 $R$ 倍。谐振器第 $n$ 阶模态的合成品质因数 $Q_n$ 可以用反射系数 $R$ 和模态数 $n$ 表示。

#eqn("B.7")[$ Q_n = n pi (sqrt(R)) / (1 - R) $]

*极点-零点谐振拟合* 许多现代频谱分析仪允许用极点-零点函数拟合谐振。单个谐振将有两个互为复共轭的复极点，$a plus.minus j b$。如果阻尼很小（$a << b$），谐振频率为 $f = (a^2 + b^2)^(1/2) approx b$。

#eqn("B.8")[$ Q = 1/(2a) sqrt(a^2 + b^2) approx (-b)/(2a) $]

*损耗角正切与阻尼因子* 在用作隔振器的弹性体表征中，通常定义频率相关的复弹性模量 $E^*$。复模量具有实部 $E'$ 和虚部 $E''$，使得 $E^* = E' + j E'' approx E (1 + j delta )$，其中我们选择定义“损耗角正切”$tan delta$，它是品质因数的倒数。#footnote[例如，参见 J. C. Snowdon, *Vibration and Shock in Damped Mechanical Systems* (Wiley, 1968)。]

#eqn("B.9")[$ Q = 1/(tan delta ) = (E')/(E'') = 1/(2 zeta ) $]

阻尼因子 $zeta$ 是机械阻力与机械阻力临界值 $R_"crit" = 2 m omega _o$ 之比。#footnote[W. T. Thomson, *Theory of Vibration with Applications*, 2nd edn. (Prentice-Hall, 1981); ISBN 0-13-914,523-0]

= 附录 C：第一类贝塞尔函数

贝塞尔方程

#eqn("C.1")[$ (d^2 J_m (x))/(d x^2) + x (d J_m (x))/(d x) + (x^2 - m^2) J_m (x) = 0 $]

#eqn("C.2")[$ 1/x d/(d x) (x (d J_m (x))/(d x)) + (1 - m^2/x^2) J_m (x) = 0 $]

级数展开

#eqn("C.3")[$ J_m (x) = 1/(m!) (x/2)^m - 1/(1!(m + 1)!) (x/2)^(m+2) + 1/(2!(m + 2)!) (x/2)^(m+4) - dots.c $]

#eqn("C.4")[$ J_0 (x) = 1 - x^2/2^2 + x^4/(2^2 dot 4^2) - x^6/(2^2 dot 4^2 dot 6^2) + dots.c $]

#eqn("C.5")[$ J_1 (x) = x/2 - (2x^3)/(2 dot 4^2) + (3x^5)/(2^2 dot 4^2 dot 6^2) - dots.c $]

#eqn("C.6")[$ J_2 (x) = x^2/(2 dot 2^2) - x^4/(2 dot 3 dot 2^4) + x^6/(2 dot 3 dot 4 dot 2^6) - dots.c $]

大自变量的渐近形式

#eqn("C.7")[$ lim_(x -> infinity) [J_m (x)] = sqrt(2/(pi x)) cos (x - (m pi)/2 - pi/4) $]

加法定理

#eqn("C.8")[$ 1 = J_0 (x) + 2 J_2 (x) + 2 J_4 (x) + 2 J_6 (x) + dots.c $]

与三角函数的关系

#eqn("C.9")[$ sin x = 2 J_1 (x) - 2 J_3 (x) + 2 J_5 (x) - 2 J_7 (x) + dots.c $]

#eqn("C.10")[$ cos x = J_0 (x) - 2 J_2 (x) + 2 J_4 (x) - 2 J_6 (x) + dots.c $]

#eqn("C.11")[$ cos (x cos theta) = J_0 (x) + 2 sum_(k=1)^infinity (-1)^k J_(2k) (x) cos (2k theta) $]

#eqn("C.12")[$ cos (x sin theta) = J_0 (x) + 2 sum_(k=1)^infinity J_(2k) (x) cos (2k theta) $]

#eqn("C.13")[$ sin (x sin theta) = 2 sum_(k=0)^infinity J_(2k+1) (x) sin [(2k + 1) theta] $]

#eqn("C.14")[$ sin (x cos theta) = 2 sum_(k=1)^infinity (-1)^k J_(2k+1) (x) cos [(2k + 1) theta] $]

积分表示

#eqn("C.15")[$ J_m (x) = ((x / 2)^m) / (sqrt(pi) Gamma(m + 1/2)) integral_0^pi cos(x cos theta) dif theta $]

#eqn("C.16")[$ J_0 (x) = 1/pi integral_0^pi cos(x sin theta) dif theta = 1/pi integral_0^pi cos(x cos theta) dif theta $]

#eqn("C.17")[$ J_m (x) = 1/pi integral_0^pi cos(x sin theta - m theta) dif theta $]

== 递推关系

#eqn("C.18")[$ J_(m-1) (x) + J_(m+1) (x) = (2m) / x J_m (x) $]

#eqn("C.19")[$ J_(m-1) (x) - J_(m+1) (x) = 2 (dif J_m (x)) / (dif x) $]

#eqn("C.20")[$ (dif J_m (x)) / (dif x) = J_(m-1) (x) - m / x J_m (x) $]

#eqn("C.21")[$ (dif J_m (x)) / (dif x) = -J_(m+1) (x) + m / x J_m (x) $]

== 导数

#eqn("C.22")[$ (dif J_m (x)) / (dif x) = 1/2 [J_(m-1) (x) - J_(m+1) (x)] $]

#eqn("C.23")[$ (dif J_0 (x)) / (dif x) = -J_1 (x) $]

#eqn("C.24")[$ dif / (dif x) [x^m J_m (x)] = x^m J_(m-1) (x) $]

#eqn("C.25")[$ dif / (dif x) [x^(-m) J_m (x)] = -x^(-m) J_(m+1) (x) $]

== 积分

#eqn("C.26")[$ integral J_1 (x) dif x = -J_0 (x) $]

#eqn("C.27")[$ integral x J_0 (x) dif x = x J_1 (x) $]

#eqn("C.28")[$ integral x^(p+1) J_p (x) dif x = x^(p+1) J_(p+1) (x) $]

#eqn("C.29")[$ integral J_0^2 (x) x dif x = x^2 / 2 [J_0^2 (x) + J_1^2 (x)] $]

#eqn("C.30")[$ integral J_m^2 (x) x dif x = x^2 / 2 [J_m^2 (x) - J_(m-1) (x) J_(m+1) (x)] $]

#eqn("C.31")[$ integral J_m (a x) J_m (b x) x dif x = x / (a^2 - b^2) [b J_m (a x) J_(m-1) (b x) - a J_m (b x) J_(m-1) (a x)] $]

== 贝塞尔函数的根（15 位数字）

贝塞尔函数的第 n 个根，$J_m(x) = 0$#footnote[http://wwwal.kuicr.kyoto-u.ac.jp/www/accelerator/a4/besselroot.htmlx]

#tab("A.1")[贝塞尔函数 $J_m(x) = 0$ 的第 n 个根]

#tab("A.2")[贝塞尔函数导数 $("dJ"_m(x)/"dx") = 0$ 的第 n 个根]

贝塞尔函数导数的第 n 个根，$("dJ"_m(x)/"dx") = 0$#footnote[http://wwwal.kuicr.kyoto-u.ac.jp/www/accelerator/a4/besselroot.htmlx]

= 附录 D：三角函数

欧拉公式

#eqn("D.1")[$ e^(j x) = cos x + j sin x $]

#eqn("D.2")[$ cos x = (e^(j x) + e^(-j x))/2; quad sin x = (e^(j x) - e^(-j x))/(2j); quad tan x = 1/j (e^(j x) - e^(-j x))/(e^(j x) + e^(-j x)) $]

加法和减法

#eqn("D.3")[$ cos alpha = plus.minus sin (alpha plus.minus pi/2); quad sin alpha = plus.minus cos (alpha plus.minus pi/2) $]

#eqn("D.4")[$ sin^2 alpha + cos^2 alpha = 1 $]

#eqn("D.5")[$ sin (alpha plus.minus beta) = sin alpha cos beta plus.minus cos alpha sin beta $]

#eqn("D.6")[$ cos (alpha + beta) = cos alpha cos beta minus.plus sin alpha sin beta $]

#eqn("D.7")[$ sin alpha plus.minus sin beta = 2 sin ((alpha plus.minus beta)/2) cos ((alpha minus.plus beta)/2) $]

#eqn("D.8")[$ cos alpha + cos beta = 2 cos ((alpha + beta)/2) cos ((alpha - beta)/2) $]

#eqn("D.9")[$ cos alpha - cos beta = -2 sin ((alpha + beta)/2) sin ((alpha - beta)/2) $]

乘积和幂

#eqn("D.10")[$ cos alpha cos beta = 1/2 [cos (alpha - beta) + cos (alpha + beta)] $]

#eqn("D.11")[$ sin alpha sin beta = -1/2 [cos (alpha + beta) - cos (alpha - beta)] $]

#eqn("D.12")[$ sin alpha cos beta = 1/2 [sin (alpha + beta) + sin (alpha - beta)] $]

#eqn("D.13")[$ sin^2 alpha = 1/2 (1 - cos 2 alpha) $]

#eqn("D.14")[$ sin^3 alpha = 1/4 (3 sin alpha - sin 3 alpha) $]

#eqn("D.15")[$ cos^2 alpha = 1/2 (1 + cos 2 alpha) $]

#eqn("D.16")[$ cos^3 alpha = 1/4 (3 cos alpha + cos 3 alpha) $]

= 附录 E：双曲函数

#eqn("E.1")[$ e^x = cosh x + j sinh x $]

#eqn("E.2")[$ cosh x = (e^x + e^(-x))/2; quad sinh x = (e^x - e^(-x))/2 $]

#eqn("E.3")[$ tanh x = (e^x - e^(-x))/(e^x + e^(-x)) = (e^(2)x} - 1)/(e^(2)x} + 1); quad coth x = 1/(tanh x) $]

=== 级数展开

#eqn("E.4")[$ e^x = 1 + x/(1!) + x^2/(2!) + x^3/(3!) + dots $]

#eqn("E.5")[$ sinh x = x + x^3/(3!) + x^5/(5!) + x^7/(7!) + dots $]

#eqn("E.6")[$ cosh x = 1 + x^2/(2!) + x^4/(4!) + x^6/(6!) + dots $]

#eqn("E.7")[$ tanh x = x - x^3/3 + (2x^5)/15 - (17x^7)/315 + dots quad (x^2 < pi^2/4) $]

#eqn("E.8")[$ sinh^(-1) x = x - x^3/(2 dot 3) + (1 dot 3 x^5)/(2 dot 4 dot 5) - (1 dot 3 dot 5 x^7)/(2 dot 4 dot 6 dot 7) + dots quad (x^2 < 1) $]

#eqn("E.9")[$ cosh^(-1) x = ln (2x) - 1/(2 dot 2x^2) - (1 dot 3)/(2 dot 4 dot 4x^4) - (1 dot 3 dot 5)/(2 dot 4 dot 6 dot 6x^6) - dots quad (x^2 < 1) $]

#eqn("E.10")[$ tanh^(-1) x = x + x^3/3 + x^5/5 + x^7/7 + dots quad (x^2 < 1) $]

=== 加法与减法

#eqn("E.11")[$ cosh^2 alpha - sinh^2 alpha = 1 $]

#eqn("E.12")[$ sinh (alpha plus.minus beta) = sinh alpha cosh beta plus.minus cosh alpha sinh beta $]

#eqn("E.13")[$ cosh (alpha plus.minus beta) = cosh alpha cosh beta plus.minus sinh alpha sinh beta $]

#eqn("E.14")[$ tanh (alpha plus.minus beta) = (1 plus.minus tanh alpha tanh beta)/(tanh alpha plus.minus tanh beta) = (sinh 2alpha plus.minus sinh 2beta)/(cosh 2alpha + cosh 2beta) $]

#eqn("E.15")[$ sinh alpha plus.minus sinh beta = 2 sinh ((alpha plus.minus beta)/2) cosh ((alpha minus.plus beta)/2) $]

#eqn("E.16")[$ cosh alpha + cosh beta = 2 cosh ((alpha + beta)/2) cosh ((alpha - beta)/2) $]

#eqn("E.17")[$ cosh alpha - cosh beta = 2 sinh ((alpha + beta)/2) sinh ((alpha - beta)/2) $]

=== 乘积与幂

#eqn("E.18")[$ sinh alpha sinh beta = 1/2 [cosh (alpha + beta) - cosh (alpha - beta)] $]

#eqn("E.19")[$ cosh alpha cosh beta = 1/2 [cosh (alpha + beta) + cosh (alpha - beta)] $]

#eqn("E.20")[$ sinh alpha cosh beta = 1/2 [sinh (alpha + beta) + sinh (alpha - beta)] $]

#eqn("E.21")[$ sinh 2 alpha = 2 sinh alpha cosh alpha $]

#eqn("E.22")[$ sinh 3 alpha = 3 sinh alpha + 4 sinh^3 alpha $]

#eqn("E.23")[$ cosh 2 alpha = 2 cosh^2 alpha - 1 $]

#eqn("E.24")[$ cosh 3 alpha = 4 cosh^3 alpha - 3 cosh alpha $]

#eqn("E.25")[$ sinh^2 alpha = 1/2 (cosh 2 alpha - 1) $]

#eqn("E.26")[$ sinh^3 alpha = 1/4 (sinh 3 alpha - 3 sinh alpha) $]

#eqn("E.27")[$ cosh^2 alpha = 1/2 (cosh 2 alpha - 1) $]

#eqn("E.28")[$ cosh^3 alpha = 1/4 (cosh 3 alpha + 3 cosh alpha) $]

=== 复变量的函数

#eqn("E.29")[$ sin j x = cosh x quad sinh j x = j sin x \ sin x = -j sinh j x quad sinh x = -j sin j x $]

#eqn("E.30")[$ cos j x = cosh x quad cosh j x = cos x \ cos x = cosh j x quad cosh x = cos j x $]

#eqn("E.31")[$ tan j x = -j tanh j x quad tanh j x = -j tan j x $]
