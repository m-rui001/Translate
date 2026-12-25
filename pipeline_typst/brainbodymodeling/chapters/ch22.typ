#import "../template.typ": *

= 第 22 章　导电液体中外加电场下非导电椭球（长球）所产生电场响应的解析解

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Andrey B. Yakovlev、Valeriya S. Federyaeva]]

== 1　引言

在这项简短的研究中，我们检索并讨论了均匀导电流体中非导电椭球体（长椭球体）在外部初级电场作用下产生的电场响应的解析解。我们假设主场可以相对于椭球长轴具有任何入射角。我们假设椭球体的电导率为零（非导电细胞膜）。

在正文中，我们将利用电介质静电与直流传导之间众所周知的类比 \[1,2,3\]。这种类比意味着当介电常数之比与电导率之比一致时，基本方程和相应的解变得相同。由于当前介电材料问题的解决方案确实存在\[1\]，因此将其转换为导电情况相当简单，但需要额外的步骤来计算界面处的感应电荷密度。

在这里我们还注意到，这样的类比并不是唯一的：人们也可以考虑相关的流体动力学类比。例如，理想不可压缩流体围绕半径为 R \[4\] 的球体的势流解可得出以下形式的流体动力势表达式（流动方向沿 x 轴）：

#eq("1", $ phi_v = - v_(0 x) r cos theta + frac(B cos theta, r^2) $)

从条件 $frac(partial phi_v, partial r) = 0$ 中可以找到未知系数 B，这使得我们可以编写以下势能表达式：

#eq("2", $ phi_v = - v_(0 x) r cos theta - frac(v_(0 x) R^3 cos theta, 2 r^2) $)

同时，球体表面的切向速度由下式给出

#eq("3", $ v_tau = 1 / r "" frac(partial phi_v, partial theta) lr(|zws_(r = R) = v_(0 x) sin theta + "" frac(v_(0 x) R^3 sin theta, 2 r^3)|)_(r = R) = frac(3 v_(0 x) sin theta, 2) $)

该解等效于导电流体中非导电球体的稳定电流解。特别是，球体内的电场由下式给出（参见\[3\]）：

#eq("4", $ arrow(E)_i = 3 / 2 arrow(E)_0 $)

其中 $arrow(E)_0$ 是初级电场。另一方面，对于介电常数为 ε 的电介质中的介电球，其内部场的相应解具有以下形式 \[1, 2, 3\]：

#eq("5", $ arrow(E)_i = frac(3 epsilon^(( e )), 2 epsilon^(( e )) + epsilon^(( i ))) arrow(E)_0 $)

两个解 (4) 和 (5) 确实重合

#eq("6", $ frac(epsilon^((i)), epsilon^((e))) = 0 $)

== 2　材料与方法

在参考文献中。\[1\]，解决了当施加主场或外部场 $arrow(E)_0$ 时，半轴为 a、b、c、介电常数为 ε #super[(i)] 的椭球体在介电常数为 ε #super[(e)] 的电介质中的电场问题。这里将重复这个解决方案；最终结果意味着介电常数应替换为电导率。

我们考虑长椭球体形式的椭球 (a \> b = c)。坐标系（见图 1）的选择如下：z 轴沿 a 方向，使得 z 轴与矢量 $arrow(E)_0$ 之间的角度小于 90 度。x 轴位于由 z 轴和向量 $arrow(E)_0$ 定义的平面内。然后选择 y 轴来构建右手笛卡尔系统。

#figimg("1", [椭球体以及所使用的坐标系], "figures/ch22_fig1.svg", width: 84%)

在此坐标系中，去偏振张量 \[1\] 变为具有以下分量的对角线：

#eq("7", $ n_(z z) = frac(a b c, 2) integral^oo_0 frac(d s, (s + a^2) sqrt((s + a^2) (s + b^2) (s + c^2)))  \, \
 n_(y y) = frac(a b c, 2) integral^oo_0 frac(d s, (s + b^2) sqrt((s + a^2) (s + b^2) (s + c^2)))  \, \
 n_(x x) = frac(a b c, 2) integral^oo_0 frac(d s, (s + c^2) sqrt((s + a^2) (s + b^2) (s + c^2))) $)

对于长椭球体，简化为以下形式\[1\]：

#eq("8", $ n_(z z) = frac(1 - e^2, e^3) (upright("Arth") e - e)  \, \
 n_(y y) = n_(x x) = 1 / 2 (1 - n_(z z)) $)

其中 $e = sqrt(1 - frac(b^2, a^2))$ 是椭球偏心率。

== 3　电势与电场结果

因此，空间中各处的电势和椭球体内部的电场具有以下形式\[1\]（下面给出的方程中的介电常数之比必须设置为零才能获得导电流体中非导电椭球体的结果）：

#eq("9", $ phi^(( i )) = - {frac(E_(0 x) x, 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(x x)) + frac(E_(0 y) y, 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(y y)) + frac(E_(0 z) z, 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(z z))}\
 phi^(( e )) = frac(- E_(0 x) x (1 + frac(a b c, 2) (epsilon^(( i )) / epsilon^(( e )) - 1) integral^xi_0 frac(d s, (s + c^2) sqrt((s + a^2) (s + b^2) (s + c^2)))), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(x x)) +\
 + frac(- E_(0 y) y (1 + frac(a b c, 2) (epsilon^(( i )) / epsilon^(( e )) - 1) integral^xi_0 frac(d s, (s + b^2) sqrt((s + a^2) (s + b^2) (s + c^2)))), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(y y)) +\
 + frac(- E_(0 z) z (1 + frac(a b c, 2) (epsilon^(( i )) / epsilon^(( e )) - 1) integral^xi_0 frac(d s, (s + a^2) sqrt((s + a^2) (s + b^2) (s + c^2)))), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(z z))\
 E_x = frac(E_(0 x), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(x x))  \,  E_y = frac(E_(0 y), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(y y))  \,  E_z = frac(E_(0 z), 1 + (epsilon^(( i )) / epsilon^(( e )) - 1) n_(z z)) $)

这里，是椭球坐标，对于所有与给定椭球共焦的椭球而言，它是一个常数。对于长椭球体，有 $xi = frac(a, sqrt(a^2 - b^2))$。

现在，我们用以下形式表示电场（ϑ是仰角）：

#eq("10", $ E_(0 z) = E_0 cos theta.alt  \, \
 E_(0 x) = E_0 sin theta.alt  \, \
 E_(0 y) = 0 $)

代入方程式后(10) 代入等式。(9) 并使用等式。(6)，我们得到

#eq("11", $ phi^(( i )) = - {frac(E_0 x sin theta.alt, 1 - n_(x x)) + frac(E_0 z cos theta.alt, 1 - n_(z z))}\
 phi^(( e )) = frac(- E_0 x sin theta.alt (1 - frac(a b c, 2) integral^xi_0 frac(d s, (s + c^2) sqrt((s + a^2) (s + b^2) (s + c^2)))), 1 - n_(x x)) +\
 + frac(- E_0 z cos theta.alt (1 - frac(a b c, 2) integral^xi_0 frac(d s, (s + a^2) sqrt((s + a^2) (s + b^2) (s + c^2)))), 1 - n_(z z))\
 E_z = frac(E_0 cos theta.alt, 1 - n_(x x))  \,  E_x = frac(E_0 sin theta.alt, 1 - n_(y y))  \,  E_y = 0 $)

它由等式得出。由式（8）和（11）可知，椭球体内的电场与外部初级电场不平行。

== 4　表面电荷密度结果

对于长椭球体，椭球坐标被简化为长椭球坐标 ψ、η 和 ψ。使用以下表达式将它们转换为笛卡尔坐标\[5\]：

#eq("12", $ x = d / 2 sqrt((xi^2 - 1) (1 - eta^2)) cos psi\
 y = d / 2 sqrt((xi^2 - 1) (1 - eta^2)) sin psi\
 z = d / 2 xi eta $)

其中 d 是椭球体两个焦点之间的间距，等于 $2 sqrt(a^2 - b^2)$。

为了找到表面电荷分布，需要找到表面电势的法向导数。由于势的外法导数等于 0，因此只需要内导数。

使用坐标 ψ、η 和 ψ 可以方便地计算内导数。然后，

#eq("13", $ frac(d phi, d n)\|_(s u r f) = - 1 / H_xi frac(partial phi^(( i )), partial xi)\|_(s u r f) $)

其中 H #sub[xi] 是相应的拉梅系数。我们发现该系数的形式如下：

#eq("14", $ H_xi = sqrt((frac(partial x, partial xi))^2 + (frac(partial y, partial xi))^2 + (frac(partial z, partial xi))^2) =\
 = d / 2 sqrt(frac(1 - eta^2, xi^2 - 1) xi^2 + eta^2) =\
 = d / 2 sqrt(frac(xi^2 - eta^2, xi^2 - 1)) $)

式中，ψ #sub[0] 为椭球面上 ψ 的值。根据长椭球体的定义，可得到$xi = frac(a, sqrt(a^2 - b^2))$ 和$eta = frac(z, a)$。然后，

#eq("15", $ frac(- 1, H_xi) "" frac(partial phi^(( i )), partial xi) lr(|zws_(xi = xi_0) = "" (frac(E_(0 x), 1 - n_(x x)) 1 / H_xi frac(partial x, partial xi) + frac(E_(0 z), 1 - n_(z z)) 1 / H_xi frac(partial z, partial xi))|)_(xi = xi_0) =\
 = "" (frac(E_(0 x), 1 - n_(x x)) frac(xi sqrt(1 - eta^2), sqrt(xi^2 - eta^2)) + frac(E_(0 z), 1 - n_(z z)) frac(eta sqrt(xi^2 - 1), sqrt(xi^2 - eta^2)))\|_(xi = xi_0) =\
 = frac(E_0 sin theta.alt, 1 - n_(x x)) frac(a sqrt(a^2 - z^2), sqrt(a^4 + z^2 b^2 - z^2 a^2)) +\
 + frac(E_0 cos theta.alt, 1 - n_(z z)) frac(b z sqrt(a^2 - b^2), a sqrt(a^4 + z^2 b^2 - z^2 a^2)) $)

由此可见，表面电荷密度是 z 和 ϑ（仰角）的函数，其形式如下：

#eq("16", $ sigma = epsilon_0 (frac(E_0 sin theta.alt, 1 - n_(x x)) frac(a sqrt(a^2 - z^2), sqrt(a^4 + z^2 b^2 - z^2 a^2)) + frac(E_0 cos theta.alt, 1 - n_(z z)) frac(b z sqrt(a^2 - b^2), a sqrt(a^4 + z^2 b^2 - z^2 a^2))) $)

这样就完成了解决方案。这是导电流体中非导电椭球表面上的表面电荷密度。

考虑只有一个平行于 z 轴的分量的主要外部场，并考虑等式 1 中趋于零的 b。（16）。那么，表面电荷密度仅在椭球体的尖端处不为零，即在 z → a 或 z → - a 处。这是一个具有物理意义的结果，是针对同轴外场中的薄圆柱体观察到的。在这里，相反的电荷仅集中在圆柱体尖端附近。

== 参考文献

#reflist((
  [Stratton, J. A. (1941). Electromagnetic theory. New York/London: McGraw-Hill Book Company.],
  [Landau, L. D., Lifshitz, E. M., Pitaevskii, L.P. (1984). Electrodynamics of continuous media (Vol. 8, 2nd ed). Butterworth-Heinemann.],
  [Makarov, S. N., Noetscher, G. M., & Nazarian, A. (2015). Low-frequency electromagnetic modeling for electrical and biological systems using MATLAB (648 p). New York: Wiley. ISBN-10: 1119052564.],
  [Landau, L. D., Lifshitz, E. M. (1987). Fluid mechanics (Vol. 6, 2nd ed). Butterworth-Heinemann.],
  [Chonina S. N. In Russian: Приближение сфероидальных волновых функций конечными рядами. www.computeroptics.smr.ru]))
