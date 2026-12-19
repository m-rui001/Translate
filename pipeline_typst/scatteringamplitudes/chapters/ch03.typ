#import "../template.typ": *

= 圈级被积函数与振幅

#counter(math.equation).update(0)

在本章中我们研究圈级散射振幅的结构。内圈动量积分的出现，带来了一类新的函数，它们超出了树级上所见到的旋量乘积的有理函数。我们将利用散射振幅的幺正性来说明：当依赖圈动量的传播子变为在壳时，因子化使得圈振幅中的不连续性可以由树级信息确定。随后我们将说明，广义不连续性可以用来把圈振幅进一步分解为小的树级基本构件。接着我们把注意力转向处理维数正规化一圈振幅的一般方法，其中要确定一组函数基，并给出由在壳数据确定其系数的技术。

== 圈级振幅简介
散射振幅的微扰预言使我们能够探究基本相互作用的量子本性。在量子场论中，特别是利用费曼图方法进行的显式计算，会迅速导致解析与代数复杂度的爆炸。

圈级振幅涉及对内------虚------动量的积分，这使我们超出了在树级上遇到的简单有理函数。在第~2章中我们已经看到，对树级振幅极点的分析导致了极点相消时的因子化。等价地，我们也可以说当内动量变为在壳时振幅发生因子化。这种因子化在考察振幅的软极限与共线极限时曾被观察到，并且在解析延拓到复动量之后，也出现在
BCFW
构造的留数中。正如我们将要看到的，对虚动量的积分会产生带有割线的函数，例如对数。这些割线导致不连续性，这是圈级振幅的一个新特征。在被积函数的层面上------它是内动量与外动量的有理函数------我们可以把不连续性依赖于虚（或圈）动量的极点联系起来。分析这些极点相消处的被积函数，同样会导出向更简单对象的因子化。本章的主要目标，是把这些话语转化为一种具体的计算方法，使我们能够复用树级在壳振幅来直接获得关于圈振幅的信息。
然而，圈级振幅还有另一个重要的新特征。对虚动量的积分可能导致发散，必须对其加以正规化。圈动量取大值时的发散称为紫外（UV）发散，而圈动量取小值时的发散称为红外（IR）发散。在这些讲义中，我们将采用维数正规化的程序，它通过把时空维数解析延拓到
$D = 4 - 2 epsilon.alt$（其中 $epsilon.alt$
是一个小参数）来同时正规化红外与紫外区域。关于维数正规化更详细的讨论我们留到第~4
章（见第~4.2.2 节），在那里我们讨论圈积分的计算。对于物理预言，UV 与 IR
发散必须相消。UV
发散通过重正化程序被消除，这在标准的场论教科书中都有讲述（例如 \[1, 2,
3\]）。IR
奇性的相消则更为复杂，一般而言超出了本讲义的范围。我们已经看到，IR
奇性也出现在树级振幅的软极限和共线极限中，正是这些发散必须抵消虚振幅中的
IR
发散。这种相消只在截面层面上发生，此时振幅的平方要在一个包含末态求和的相空间上积分。这一主题本身就值得研究，感兴趣的读者可以参考综述~\[4\]。

我们先就圈级振幅的结构作一些一般性的观察。我们将考虑杨--米尔斯（YM）理论中的圈级振幅，其中色结构已按第~1.11
节的讨论被剥离。一个具有 $n$ 条外腿、$L$ 圈的振幅可以写成一组费曼积分
$F$ 连同有理系数 $c$
的形式。振幅依赖于各外腿的动量、螺旋度以及质量（我们可以考虑 YM
与物质耦合）。我们将用一串整数来表示振幅的自变量，以刻画这些性质。外动量记为
$p_i$，$i = 1 \, dots.h \, n$。与前面各章一样，我们取它们全部为出射，因而它们满足如下形式的动量守恒
$sum_(i = 1)^n p_i = 0$。在对维数进行解析延拓时，我们必须重新标度耦合常数，以确保我们仍在对一个无量纲量展开。这个标度是任意的，我们用符号
$mu_(upright(R))$
表示。为了写出振幅的一般表达式，我们必须引入若干约定。我们先写出表达式，然后再解释其中的归一化与符号：
$ A_n^(\( L \) \, \[ D \]) \( 1 \, dots.h \, n \) = med & (g_(upright(Y M)) thin mu_(upright(R))^(\( 4 - D \) \/ 2))^(n - 2) (frac(upright(i) thin alpha_(upright(Y M)) thin mu_(upright(R))^(\( 4 - D \)), \( 4 pi \)^(\( D - 2 \) \/ 2)))^L\ & sum_T c_T^(\[ D \]) \( 1 \, dots.h.c \, n \) thin F_T^(\( L \) \, \[ D \]) \( p_1 \, dots.h.c \, p_(n - 1) \) thin . $
这里是对耦合常数
$alpha_(upright(Y M)) = g_(upright(Y M))^2 \/ \( 4 pi \)$
展开。该线性组合对一组圈级#emph[拓扑] $T$
求和，拓扑由传播子集合以及依赖圈动量的分子所定义。它们还可能包含具有更高幂次的传播子。系数
$c_T^(\[ D \])$
依赖于外腿的动量、螺旋度和质量，以及内部粒子的质量。另一方面，积分
$F_T^(\( L \) \, \[ D \])$ 只依赖于 $n - 1$
个独立的外动量以及内部和外部粒子的质量（为简洁起见，上表中省略了这一依赖）。$upright(i)$
和 $pi$ 的因子来自于积分的归一化，其定义见下文。图~3.1
给出了可能的圈拓扑的示例图。除了耦合常数之外，振幅的结构并非 YM
理论所特有。为了把系数与积分有用地区分开来，我们需要确定一个（线性）独立的积分基，它定义了拓扑
$T$
的求和。在单圈情形下对该基的精确定义是本章的主要目标之一。此外，我们还将展示如何利用在壳技术直接提取基积分的系数。耦合常数以及对
$mu_(upright(R))$
的依赖可以在计算结束时通过量纲分析方便地恢复，因此在本章的其余部分我们取
$g_(upright(Y M)) = 1$ 和 $mu_(upright(R)) = 1$。此外，因子
$alpha_(upright(Y M)) mu_(upright(R))^(\( 4 - D \)) \/ \( 4 pi \)^(\( D - 2 \) \/ 2)$
也将被省略，因为它们同样可以在计算结束时恢复。

#fig-box("3.1", "/figures/ch3_loopamps_01.pdf", [示例环形拓扑图。])

在单圈层次上，所有拓扑都具有 $n$ 边形的形式，并带有一个可能的分子函数
$N$，
$ F_n^(\( 1 \) \, \[ D \]) \[ N \] = integral_k frac(N, product_(a = 1)^n #scale(x: 120%, y: 120%)[\[] - \( k - q_a \)^2 + m_a^2 - upright(i) 0 #scale(x: 120%, y: 120%)[\]]) thin \, $
其中 $q_a = sum_(b = 1)^(a - 1) p_b$（取
$q_1 = 0$）是流过每个传播子的动量，这些传播子还具有质量
$m_a$。我们还引入了积分测度的简写：
$ integral_k := integral frac(upright(d)^D k, upright(i) pi^(D \/ 2)) thin . $
请注意，这里的圈积分测度与费曼规则中的 $upright(d)^D k \/ \( 2 pi \)^D$
不同。正是这一差别导致了 (3.1) 中 $upright(i)$ 和 $pi$
因子的出现，其动机将在第~4.2 节中给出。(3.2)
中动量与传播子的构型在图~3.2 中以图形方式给出。分子为一的情形
$F_n^(\( 1 \) \, \[ D \]) \[ 1 \]$ 被称为。当用整数 $n$
来表示拓扑时，我们已经表明它是一个单圈积分，因此在本章余下的部分将省略圈阶数的上标。若未指明分子，则应视之为标量积分，于是
$F_n^(\[ D \]) equiv F_n^(\[ D \]) \[ 1 \] equiv F_n^(\( 1 \) \, \[ D \]) \[ 1 \]$。小的虚部
$upright(i) 0$ 来源于费曼规则中为传播子引入的费曼约定。这个
$upright(i) 0$
约定主要只在计算积分时才起作用，因此在不必使用它的情形下，我们将从传播子的表达式中把它略去。我们将遵循标准的约定，按表示传播子数目的多边形来称呼简单的单圈拓扑，例如两个传播子的气泡图、三个传播子的三角形图、四个传播子的矩形图，等等（再次参见图~3.1）。只有一个传播子的积分被称为
tadpole 积分（蝌蚪积分）。

#fig-box("3.2", "/figures/ch3_loopamps_02.pdf", [通用的单圈积分。])

式 (3.1) 中各积分的系数可以在物理时空维数 $D = 4$ 附近展开，即
$ c_T^(\[ D \]) = c_T^(\( 0 \)) + epsilon.alt thin c_T^(\( 1 \)) + epsilon.alt^2 thin c_T^(\( 2 \)) + dots.h $
为了在 $epsilon.alt arrow.r 0$
时得到正确的振幅结果，系数需要展开到哪个阶次，将取决于圈积分中所含的整体发散。

我们也可以考虑振幅 $A_n^(\( L \) \, \[ D \]) \( 1 \, dots.h \, n \)$
的，记作
$I_n^(\( L \) \, \[ D \]) \( 1 \, dots.h \, n \)$，它是一个有理函数，满足
$ A_n^(\( L \) \, \[ D \]) \( 1 \, dots.h \, n \) = integral product_(l = 1)^L frac(upright(d)^D k_l, upright(i) pi^(D \/ 2)) thin I_n^(\( L \) \, \[ D \]) \( k \, 1 \, dots.h \, n \) thin . $
振幅被积函数并非唯一确定，因为它们可以相差积分后为零的项，从而给出相同的振幅。最简单的选择是用费曼图展开来定义被积函数。
如果我们假定色序的单圈振幅在具有 $n$
个传播子的拓扑下只有唯一一种外部腿的排列（这是杨--米尔斯理论中领头色近似的情形），那么我们可以写得更明确：
$ I_n^(\( 1 \) \, \[ D \]) \( k \, 1 \, dots.h \, n \) = frac(N \( k \, 1 \, dots.h \, n \), product_(a = 1)^n #scale(x: 120%, y: 120%)[\[] - \( k - q_a \)^2 + m_a^2 - upright(i) 0 #scale(x: 120%, y: 120%)[\]]) thin . $
正如我们可以为振幅寻找一组费曼积分基一样，我们也可以问：是否存在一组依赖于圈动量的分子函数
${ f_x }$，使得 (3.6) 中的被积函数分子可以写成
$ N \( k \, 1 \, dots.h \, n \) = sum_x c_x \( 1 \, dots.h \, n \) thin f_x \( k \, p_1 \, dots.h \, p_(n - 1) \) thin \, $
其中系数 $c_x$ 是外部运动学的有理函数，而 $f_x$
是依赖于圈动量的、相互独立的标量积。 同样，这里对 $x$
的求和以及”独立”的定义尚未给出，但我们可以通过一个简单的例子来说明这一构造的动机。若考虑单圈被积函数
$I_n^(\( 1 \) \, \[ D \]) \( k \, 1 \, 2 \, 3 \)$，其中
$N \( k \, 1 \, 2 \, 3 \) = k dot.op q_2$，则我们可以用两个传播子之差来表示该分子，从而把所有内容都用标量积分函数来改写：
$ N \( k \, 1 \, 2 \, 3 \) & = 1 / 2 [#scale(x: 120%, y: 120%)[\(] - \( k - q_2 \)^2 + m_2^2 #scale(x: 120%, y: 120%)[\)] - #scale(x: 120%, y: 120%)[\(] - k^2 + m_1^2 #scale(x: 120%, y: 120%)[\)] + q_2^2 - m_2^2 + m_1^2]\ & = 1 / 2 {1 \, - 1 \, q_2^2 - m_2^2 + m_1^2} dot.op {- \( k - q_2 \)^2 + m_2^2 \, - k^2 + m_1^2 \, 1}^top thin . $
因此在这个例子中，函数 $f_x$ 就是传播子的倒数和 $1$。
在本章中，我们将以四胶子散射为例，说明圈级被积函数与振幅的一般方法。该过程的若干示例图
shown
于图~3.3。在这种情况下，最复杂的拓扑是箱形图，按照三胶子顶点的结构，其分子函数中圈动量的最高幂次为四。含有顶点修正的图或含有气泡插入的图将分别包含三角形和气泡张量积分。正如我们将要看到的那样，把分子中圈动量的依赖关系用每个图中的传播子来表示，将使我们能够找到一组标量费曼积分的基，于是与四胶子散射相关的
(3.1) 的具体形式变为
$ A_4^(\( 1 \) \, \[ D \]) & \( 1 \, 2 \, 3 \, 4 \) = upright(i) thin c_(upright(b o x))^(\[ D \]) thin F_4^(\[ D \]) \[ 1 \] \( p_1 \, p_2 \, p_3 \)\ & + upright(i) thin c_(upright(t r i) \, 1)^(\[ D \]) thin F_3^(\[ D \]) \[ 1 \] \( p_1 \, p_2 \) + upright(i) thin c_(upright(t r i) \, 2)^(\[ D \]) thin F_3^(\[ D \]) \[ 1 \] \( p_1 \, p_23 \)\ & + upright(i) thin c_(upright(t r i) \, 3)^(\[ D \]) thin F_3^(\[ D \]) \[ 1 \] \( p_12 \, p_3 \) + upright(i) thin c_(upright(t r i) \, 4)^(\[ D \]) thin F_3^(\[ D \]) \[ 1 \] \( p_2 \, p_3 \)\ & + upright(i) thin c_(upright(b u b) \, 1)^(\[ D \]) thin F_2^(\[ D \]) \[ 1 \] \( p_12 \) + upright(i) thin c_(upright(b u b) \, 2)^(\[ D \]) thin F_2^(\[ D \]) \[ 1 \] \( p_23 \) thin . $
其中我们使用了如下记号，
$ p_(i_1 dots.h.c i_n) = p_(i_1) + p_(i_2) + dots.h.c + p_(i_n) \, $
它也将用于不变量， $ s_(i_1 dots.h.c i_n) = p_(i_1 dots.h.c i_n)^2 . $
当然，只出现标量积分这一点仍有待证明。我们还将着手完成两项任务：提取这些标量积分的系数，以及推广到
$n$ 点情形。

#fig-box("3.3", "/figures/ch3_loopamps_03.pdf", [四胶子散射振幅一圈阶的示例图。])

本章的组织结构如下。我们在第~3.2 节中首先证明，$S$ 矩阵的幺正性
能带来对圈级振幅结构的深刻洞察。这将引导我们考虑圈级振幅的不连续性，并表明
它们可由树级振幅的乘积计算得到。以四胶子散射为例，我们将证明这会导出一种极为
高效的技巧，用以辨认振幅中简单的积分结构。随后我们在第~3.3 节中
探讨圈级振幅的广义不连续性，并利用”卡特科斯基因则”（Cutkosky rules）
建立与被积函数极点结构的直接联系。在这些极点上的因子化导出广义幺正性方法，
它允许计算标量箱积分的系数。第~3.4 节为任意圈级振幅的一般处理
奠定基础，我们利用张量约化以及对横向空间的被积函数层面分析，来辨识费曼积分
之间的关系。第~3.5 节致力于推导一般单圈振幅向标量积分基的完全
分解，以及如何通过广义幺正性从树级振幅的乘积中提取它们的系数。在第~3.6
节中，我们运用上述全部技术，完成维数正规化下单圈四胶子散射振幅的计算。
最后，我们给出一些展望以及此处所介绍思想的推广，并在第~3.7 节中
考虑利用外部运动学的有理参数化进行高效计算，在第~3.8 节中
讨论向双圈被积函数的推广。
关于本章所介绍主题的更多资料，可以在若干篇综述中找到，例如参见~\[5, 6,
7\]。

#gray-box[
#strong[紫外幂次计数。]
在开始讨论本章的主题之前，回顾一下如何量化紫外发散是有用的。
圈动量取大值时的发散可以在被积函数层面通过考察其标度行为来估计。例如，利用广义极坐标，单圈标量积分变为
$ F_n^(\[ D \]) \[ 1 \] arrow.r^(\| k \| arrow.r oo) integral frac(\( - 1 \)^n \| k \|^(D - 1) upright(d) \| k \| thin upright(d) Omega, upright(i) pi^(D \/ 2)) 1 / k^(2 n) thin \, $
由此我们看到当 $n lt.eq D \/ 2$ 时出现发散。若在 $D = 4 - 2 epsilon.alt$
中取 $n = 2$，则有
$ F_2^(\[ 4 - 2 epsilon.alt \]) \[ 1 \] arrow.r^(\| k \| arrow.r oo) integral frac(upright(d) \| k \| thin upright(d) Omega, upright(i) pi^(2 - epsilon.alt)) frac(1, \| k \|) thin \, $
我们看到的是一个对数发散。红外发散，例如第~2章中讨论的软发散和共线构型，更难分类，但同样可以通过维数的解析延拓来正规化。我们将在第~4章中进一步讨论这一点，该章聚焦于对圈动量的积分。
]
== 幺正性与切割构造
<幺正性与切割构造>
$S$ 矩阵的幺正性为在壳振幅的解析形式给出了一些最基本的约束。 最初的步骤
follows 对光学定理以及费曼积分不连续性的 Cutkosky
分析的讨论~\[8\]，许多读者对此或许并不陌生。 与 $S$ 矩阵
$S = upright(bold(1)) + upright(i) T$ 相联系的散射振幅由跃迁矩阵 $T$
决定。跃迁矩阵元 $chevron.l F \| T \| I chevron.r$ 度量的是初态 $I$
演化到末态 $F$ 的概率。$S$ 矩阵的幺正性条件
$ S^dagger S = upright(bold(1)) $ 意味着跃迁矩阵满足一个非线性约束：
$ - upright(i) #scale(x: 120%, y: 120%)[\(] T - T^dagger #scale(x: 120%, y: 120%)[\)] = T^dagger T thin . $
渐近态满足完备性关系
$ sum_n integral product_(j = 1)^n frac(upright(d)^3 arrow(k)_j, \( 2 pi \)^3 thin 2 E_j) med \| { k }_n chevron.r chevron.l { k }_n \| = upright(bold(1)) thin \, $
其中 $\| { k }_n chevron.r$ 表示多粒子态
$\| { k }_j chevron.r := \| k_1 \, k_2 \, dots.h \, k_n chevron.r$，$k_i^mu = \( E_i \, arrow(k)_i \)$，且
$E_i^2 = \| arrow(k)_i \|^2 + m_i^2$，$m_i$ 为第 $i$
个粒子的质量。因此，当我们用初态和末态去缩并 (3.15)，并在乘积
$T T^dagger$ 中插入一组完备态时，便得到
$ - upright(i) chevron.l F \| #scale(x: 120%, y: 120%)[\(] T - T^dagger #scale(x: 120%, y: 120%)[\)] \| I chevron.r = sum_n integral product_(j = 1)^n frac(upright(d)^3 arrow(k)_j, \( 2 pi \)^3 thin 2 E_j) thin chevron.l F \| T^dagger \| { k }_n chevron.r thin chevron.l { k }_n \| T \| I chevron.r thin . $

散射振幅 $A \( I arrow.r F \)$ 由去掉整体动量守恒 δ
函数后的跃迁矩阵元给出。若我们用一幅图来表示 该振幅，
$ A \( I arrow.r F \) = #inlineimg("/figures/inline/ing_ch3_loopamps_01.pdf") thin \, $
则关系式 (3.17) 可以形象地表示为
$ - 2 upright(i) (#inlineimg("/figures/inline/ing_ch3_loopamps_02.pdf") - #inlineimg("/figures/inline/ing_ch3_loopamps_03.pdf")) & = sum_(n = 2)^oo integral upright(d) Phi_n \( P \, { k }_n \) #inlineimg("/figures/inline/ing_ch3_loopamps_04.pdf") thin \, $
其中积分测度现在包含了在壳 δ 函数，它保证了末态相空间积分是在壳的，
$ upright(d) Phi_n \( P \, { k }_n \) = \( 2 pi \)^4 delta^(\( 4 \)) (P - sum_n k_n) product_(i = 1)^n frac(upright(d)^3 arrow(k)_i, \( 2 pi \)^3 thin E_i) . $
上式中的动量 $P$ 表示总的入射动量 $P = sum_i p_i$。 (3.19)
左端可以证明正比于振幅在实 $P^2$ 轴上的不连续性。虽然直到第~4
章我们才会看到具体的例子，但费曼积分一般会包含分支割。这类函数中最简单的是对数
$log \( x \)$，#footnote[我们在 (3.13) 中单圈气泡函数
$F_2^(\[ 4 - 2 epsilon.alt \]) \[ 1 \]$
的紫外极限里看到了对数的出现。]它在（负）实 $x$
轴上有分支割。对于一般的函数 $f \( x \)$，实 $x$ 轴上的不连续性定义为
$upright(D i s c)_x f \( x \) := f \( x + upright(i) 0 \) - f \( x - upright(i) 0 \)$。对对数函数而言，这给出
$upright(D i s c)_x log \( x \) = 2 pi upright(i) thin Theta \( - x \)$，其中
$Theta \( - x \)$ 是 海维赛德阶跃函数（更多细节见习题~4.7）。
有理函数，比如我们到目前为止遇到的树级振幅，不包含分支割。我们可以反过来利用幺正性约束
来推断散射振幅确实包含分支割。沿着这一论证，可以证明
$ - 2 upright(i) (#inlineimg("/figures/inline/ing_ch3_loopamps_05.pdf") - #inlineimg("/figures/inline/ing_ch3_loopamps_06.pdf")) & = upright(D i s c)_(P^2) (#inlineimg("/figures/inline/ing_ch3_loopamps_07.pdf"))\ $ 其中不连续性是沿不变量 $P^2$
的分支割取的，$upright(D i s c)_(P^2) thin A \( dots.h.c \, P^2 \, dots.h.c \) = A \( dots.h \, P^2 + upright(i) 0 \, dots.h \) - A \( dots.h \, P^2 - upright(i) 0 \, dots.h \)$。这被称为
$P^2$ 道中的不连续性。 我们现在可以将关系式~(3.19) 按耦合常数 $g$
作微扰展开，从而得到一组对在壳振幅极为有用的方程。振幅的微扰展开可以用图像方式表示为
$ #inlineimg("/figures/inline/ing_ch3_loopamps_08.pdf") = g^(upright(L O)) (#inlineimg("/figures/inline/ing_ch3_loopamps_09.pdf") + g^2 #inlineimg("/figures/inline/ing_ch3_loopamps_10.pdf") + g^4 #inlineimg("/figures/inline/ing_ch3_loopamps_11.pdf") + dots.h) thin \, $
其中 $g^(upright(L O))$ 是领头阶耦合（例如，对于杨--米尔斯理论中的
$n$-胶子振幅有
$g^(upright(L O)) = g^(n - 2)$）。把这一展开代入幺正性关系式~(3.19)，我们便按耦合
$g$ 的阶次逐阶得到方程。显式地，直到三阶我们有
$ upright(D i s c)_(P^2) (#inlineimg("/figures/inline/ing_ch3_loopamps_12.pdf")) = 0 thin \, $
$ upright(D i s c)_(P^2) (#inlineimg("/figures/inline/ing_ch3_loopamps_13.pdf")) = integral upright(d) Phi_2 thin #inlineimg("/figures/inline/ing_ch3_loopamps_14.pdf") thin \, $
#equnnum[$ upright(D i s c)_(P^2) (#inlineimg("/figures/inline/ing_ch3_loopamps_15.pdf")) = integral upright(d) Phi_2 thin (#inlineimg("/figures/inline/ing_ch3_loopamps_16.pdf") + #inlineimg("/figures/inline/ing_ch3_loopamps_17.pdf")) $]
$ #hide[$= $] + integral upright(d) Phi_3 thin #inlineimg("/figures/inline/ing_ch3_loopamps_18.pdf") thin . $
其中第一个方程证实了有理的树级振幅不包含分支割。在一圈阶，我们发现两个#emph[在壳]树级振幅的乘积直接正比于该一圈振幅在通道
$P^2$ 上的不连续性。 复用我们在第~1 章和第~2
章中得到的在壳树级振幅，把它们嵌入因子化后的圈图被积函数中，是计算圈振幅不连续项的一种极为高效的方法。它避免了将圈振幅展开为费曼图时会出现的某些繁琐的中间代数步骤。把内部传播子置于在壳上------正如我们通过插入一组完备态所做到的------被称为圈振幅的。

然而，我们仍然需要找到一种办法，把振幅的不连续项提升为完整的振幅。一种做法是进行色散积分。具体地说，设该振幅依赖于
$r$ 个不变量 $s_1 = P_1^2 \, dots.h \, s_r = P_r^2$。于是我们有
$ A^(\( 1 \)) \( s_1 \, dots.h.c \, s_r \) = sum_(i = 1)^r integral frac(upright(d) s'_i, s'_i - s_i) thin upright(D i s c)_(s_i) thin A^(\( 1 \)) . $
这一想法早已为人所知，可以追溯到 Cutkosky 的工作~\[8\] 以及解析 $S$
矩阵的年代~\[9\]。现代幺正性方法（Bern、Dixon、Dunbar、Kosower~\[10\]）借助对圈积分#emph[基]的认识所给出的切割约束，以及用于紧凑表示在壳树级振幅的旋量--螺旋度方法，把这一途径转变为一种强大的计算工具。人们并不去直接计算色散关系，而是利用幺正性切割约束，从诸如
(3.1)
所示那样的振幅表示中投影出有理积分系数的信息。我们把这一过程称为散射振幅的#emph[切割构造]。
在壳相空间 $upright(d) Phi_n$ 包含狄拉克 $delta$
函数，它们确保中间粒子处于在壳状态。事实上，我们回顾一下，(3.20)
可以改写为明显洛伦兹不变的形式：
$ upright(d) Phi_n \( P \, { k }_n \) = \( 2 pi \)^4 delta^(\( 4 \)) (P - sum_n k_n) product_(i = 1)^n frac(upright(d)^4 k_i, \( 2 pi \)^4) \( 2 pi \) delta^(\( + \)) #scale(x: 120%, y: 120%)[\(] k_i^2 - m_i^2 #scale(x: 120%, y: 120%)[\)] thin \, $
其中
$ delta^(\( + \)) #scale(x: 120%, y: 120%)[\(] k_i^2 - m_i^2 #scale(x: 120%, y: 120%)[\)] := delta #scale(x: 120%, y: 120%)[\(] k_i^2 - m_i^2 #scale(x: 120%, y: 120%)[\)] thin Theta #scale(x: 120%, y: 120%)[\(] k_i^0 #scale(x: 120%, y: 120%)[\)] thin \, $
海维赛德阶跃函数 $Theta$ 确保能量的正值。

由于这将成为我们振幅分析的一个基本组成部分，引入一些记号来描述将这些在壳约束施加于圈图内部粒子的操作是有用的。计算跨越双粒子因子化或的不连续性的操作将表示为
$cal(C)_(L \| R)$，其中指标 $L$ 和 $R$
分别是进入切割左侧和右侧的外部粒子列表，
#equnnum[$ cal(C)_(i_1 dots.h i_m \| i_(m + 1) dots.h i_n) (A_n^(\( 1 \) \, \[ D \])) := upright(D i s c)_(s_(i_1 dots.h i_m)) (A_n^(\( 1 \) \, \[ D \])) $]
$ = integral upright(d) Phi_2 sum_(h_i = plus.minus) upright(i) A_(m + 1)^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_1^(- h_1) \, i_1 \, dots.h \, i_m \, l_2^(h_2) #scale(x: 120%, y: 120%)[\)] thin upright(i) A_(n - m + 2)^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_2^(- h_2) \, i_(m + 1) \, dots.h \, i_n \, l_1^(h_1) #scale(x: 120%, y: 120%)[\)] thin \, $
其中
$ upright(d) Phi_2 & = frac(upright(d)^4 l_1, \( 2 pi \)^4) frac(upright(d)^4 l_2, \( 2 pi \)^4) \( 2 pi \)^4 delta^(\( 4 \)) \( l_1 - l_2 - p_(i_1 dots.h i_m) \)\ & #hide[$= $] times \( 2 pi \) delta^(\( + \)) \( l_1^2 - m_1^2 \) thin \( 2 pi \) delta^(\( + \)) \( l_2^2 - m_2^2 \) thin . $
$delta$ 函数确保动量守恒，以及内部动量 $l_1$ 和 $l_2$ 处于它们的在壳值
$m_1$ 和 $m_2$。 注意在因子化为树级振幅时出现了两个 $upright(i)$
因子。这出现的原因与在 BCFW
递推中完全相同，其中每个因子化的在壳胶子传播子贡献一个 $upright(i)$
因子（见下文 (2.3)）。对于费米子传播子，这个因子将如第~2.1 节和练习~3.1
中所讨论的那样发生变化。 我们还将使用运算 $cal(C)_(L \| R)$
作用于振幅的被积函数， 因此它只表示树级振幅的乘积，
$  & cal(C)_(i_1 dots.h i_m \| i_(m + 1) dots.h i_n) (I_n^(\( 1 \) \, \[ D \])) =\ & sum_(h_i = plus.minus) upright(i) A_(m + 2)^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_1^(- h_1) \, i_1 \, dots.h \, i_m \, l_2^(h_2) #scale(x: 120%, y: 120%)[\)] thin upright(i) A_(n - m + 2)^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_2^(- h_2) \, i_(m + 1) \, dots.h \, i_n \, l_1^(h_1) #scale(x: 120%, y: 120%)[\)] thin \, $
其中对 $l_1$、$l_2$ 的在壳条件被理解为已予施加。

#example-box([示例：$g g arrow.r g g$ MHV 散射振幅的 $s_12$-通道切割])[
让我们考虑纯杨--米尔斯理论中领头色#footnote[这是 (1.141)
中给出的色序单圈振幅里单迹项的系数，在该处记为 $A_(n \; 1)^(\( 1 \)) .$]
的四胶子 MHV 振幅
$A^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$。我们首先从熟悉的
Parke--Taylor 公式~(1.191) 出发写出树级振幅（这次把耦合常数取为 1），
$ A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = frac(upright(i) chevron.l 1 2 chevron.r^3, chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin . $
注意，通过在切割内部使用四维树级振幅，我们只分辨出了 (3.4)
中给出的积分系数展开式的第一项。 $s_12$-通道与不变量
$s_12 = \( p_1 + p_2 \)^2$ 相联系，其不连续性
由对所有可能的螺旋度状态求和的两个树级振幅的如下乘积给出，
$ cal(C)_(12 \| 34) (I_4^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = sum_(h_i = plus.minus) upright(i) A^(\( 0 \)) \( - l_1^(- h_1) \, 1^(-) \, 2^(-) \, l_2^(h_2) \) thin upright(i) A^(\( 0 \)) \( - l_2^(- h_2) \, 3^(+) \, 4^(+) \, l_1^(h_1) \) thin \, $
其中，正如洛伦兹不变的相空间测度 $upright(d) Phi_2$ 所要求的，
$l_2 = l_1 - p_12$ 且 $l_i^2 = 0$。由于所有螺旋度全同的树级振幅，
以及只有一个正（或负）螺旋度的树级振幅都为零，因此只有
单独一项对切割有贡献。为了使记号尽可能 紧凑，在本节余下的部分我们将用
$cal(C)_(12 \| 34)$ 来指代
$cal(C)_(12 \| 34) #scale(x: 120%, y: 120%)[\(] I_4^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)]$。
把树级振幅替换为它们的旋量括号形式，可得
#equnnum[$ cal(C)_(12 \| 34) = upright(i) thin A^(\( 0 \)) \( - l_1^(+) \, 1^(-) \, 2^(-) \, l_2^(+) \) thin upright(i) thin A^(\( 0 \)) \( - l_2^(-) \, 3^(+) \, 4^(+) \, l_1^(-) \) $]
#equnnum[$ = frac(chevron.l 1 2 chevron.r^3, chevron.l 2 l_2 chevron.r chevron.l l_2 \( - l_1 \) chevron.r chevron.l \( - l_1 \) 1 chevron.r) frac(chevron.l l_1 \( - l_2 \) chevron.r^3, chevron.l \( - l_2 \) 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 l_1 chevron.r) $]
$ = frac(chevron.l 1 2 chevron.r^3, chevron.l 2 l_2 chevron.r chevron.l l_2 l_1 chevron.r chevron.l l_1 1 chevron.r) frac(chevron.l l_1 l_2 chevron.r^3, chevron.l l_2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 l_1 chevron.r) thin . $#label("eq:C12|34YM")
上式中我们对圈动量的旋量使用了相位约定~(1.113)，即
$\| \( - l_i \) chevron.r = upright(i) \| l_i chevron.r$。
现在我们可以应用一些旋量恒等式，把被积函数改写为
能够与单圈积分拓扑相对应的形式。例如，
$ chevron.l l_1 1 chevron.r = frac(2 thin l_1 dot.op p_1, \[ 1 l_1 \]) = - frac(\( l_1 - p_1 \)^2, \[ 1 l_1 \]) thin . $
于是我们得到
#equnnum[$ cal(C)_(12 \| 34) = frac(chevron.l 1 2 chevron.r^3, chevron.l 3 4 chevron.r) frac(chevron.l l_1 l_2 chevron.r^2 \[ 2 l_2 \] \[ l_1 1 \] \[ l_2 3 \] \[ 4 l_1 \], \( l_2 + p_2 \)^2 \( l_1 - p_1 \)^2 \( l_2 - p_3 \)^2 \( l_1 + p_4 \)^2) $]
$ = frac(chevron.l 1 2 chevron.r^3, chevron.l 3 4 chevron.r) frac(\[ 1 \| l_1 l_2 \| 2 \] \[ 3 \| l_2 l_1 \| 4 \], \( l_2 + p_2 \)^2 \( l_1 - p_1 \)^2 \( l_2 - p_3 \)^2 \( l_1 + p_4 \)^2) thin . $
分子也可以利用在壳运动学进一步约化，
$ \[ 1 \| l_1 l_2 \| 2 \] = \[ 1 \| l_1 \( l_1 - p_12 \) \| 2 \] = - chevron.l 1 \| l_1 \| 1 \] \[ 1 2 \] = \( l_1 - p_1 \)^2 \[ 1 2 \] thin . $
这引导我们得到简洁的结果
#equnnum[$ cal(C)_(12 \| 34) = frac(chevron.l 1 2 chevron.r^3, chevron.l 3 4 chevron.r) frac(\[ 1 2 \] \[ 3 4 \], \( l_1 - p_1 \)^2 \( l_1 + p_4 \)^2) $]
$ = - frac(chevron.l 1 2 chevron.r^3, chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) frac(s_12 s_23, \( l_1 - p_1 \)^2 \( l_1 + p_4 \)^2) thin . $
我们现在可以辨认出单圈标量箱积分双重切割的被积函数，
$ F_4^(\[ D \]) \( p_1 \, p_2 \, p_3 \) equiv F_4^(\[ D \]) \( s_12 \, s_23 \) = integral_k frac(1, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2 \( k + p_4 \)^2) thin . $
该函数在 $s_12$ 通道的不连续性由下式给出
$ upright(D i s c)_(s_12) F_4^(\[ D \]) \( s_12 \, s_23 \) = integral upright(d) Phi_2 thin frac(1, \( l_1 - p_1 \)^2 \( l_1 + p_4 \)^2) thin \, $
其中切割传播子已被在壳 δ 函数所替代。我们
将在下一节论证这一步骤。于是我们关于单圈振幅不连续性的最终 结果为
$ upright(D i s c)_(s_12) A^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = - s_12 s_23 A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin upright(D i s c)_(s_12) F_4^(\[ D \]) \( s_12 \, s_23 \) thin . $
]
这个结果值得作几点说明。在壳方法揭示了一些惊人的简化，最终的切割只包含一个标量积分函数。正如我们将要看到的，这并不是我们可能遇到的最一般的结构，我们还需要做更多的工作来寻找一个完备的函数基。同时也应注意到，由于树级振幅是在四维中计算的，我们只确定了积分系数在
$epsilon.alt$ 展开~(3.4)
中的领头项。这些对圈级振幅的贡献通常被称为#emph[可切割构造的]（cut-constructible）。

#gray-box[
#strong[我们计算了哪些费曼图？]
我们可以尝试把这件事放到费曼图展开的背景下来看。在无鬼场的轴规范中，可以验证共有
39 个费曼图对完整的色四胶子单圈振幅有贡献，其中 17
个在领头色下有贡献。在 $s_12$-通道切割中，这 17 个色序图里只有 9
个有贡献。由此我们应当认识到，这里的直接费曼图计算绝非高不可攀，因为有贡献的图数目并不算多。然而，这些图中的一个正是无质量四粒子运动学下我们所能遇到的最复杂的张量积分，其分子中将包含圈动量的四次幂。三顶点和四顶点的数目也意味着每个费曼图都会展开成大量的项。紧凑的在壳树级振幅的使用使我们得以避开其中大量的复杂性。正如我们所强调的，一些贡献被丢弃了，但我们仍然获得了关于该振幅的大量信息。
]
现在我们可以尝试通过考察另一个独立不变量的切割，来补全四胶子散射振幅中可切割构造的部分。

#example-box([示例：$g g arrow.r g g$ MHV 散射振幅的 $s_23$-通道切割])[
与我们例子 $A^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$
相关联的、由不变量 $s_23 = \( p_2 + p_3 \)^2$ 给出的
$s_23$-通道切割稍微复杂一些，因为对内禀螺旋度的求和包含了更多非零项。切割被积函数可以写成
#equnnum[$ cal(C)_(23 \| 41) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = $]
#equnnum[$ sum_(h_i = plus.minus) upright(i) thin A^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_1^(- h_1) \, 2^(-) \, 3^(+) \, l_2^(h_2) #scale(x: 120%, y: 120%)[\)] thin upright(i) thin A^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] - l_2^(- h_2) \, 4^(+) \, 1^(-) \, l_1^(h_1) #scale(x: 120%, y: 120%)[\)] $]
#equnnum[$ = med upright(i) thin A^(\( 0 \)) \( - l_1^(+) \, 2^(-) \, 3^(+) \, l_2^(-) \) thin upright(i) thin A^(\( 0 \)) \( - l_2^(+) \, 4^(+) \, 1^(-) \, l_1^(-) \) $]
#equnnum[$ + upright(i) thin A^(\( 0 \)) \( - l_1^(-) \, 2^(-) \, 3^(+) \, l_2^(+) \) thin upright(i) thin A^(\( 0 \)) \( - l_2^(-) \, 4^(+) \, 1^(-) \, l_1^(+) \) $]
#equnnum[$ = med frac(chevron.l 2 l_2 chevron.r^4, chevron.l l_1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 l_2 chevron.r chevron.l l_2 l_1 chevron.r) frac(chevron.l 1 l_1 chevron.r^3, chevron.l l_2 2 chevron.r chevron.l 4 1 chevron.r chevron.l l_1 l_2 chevron.r) $]
$ + frac(chevron.l l_1 2 chevron.r^3, chevron.l 2 3 chevron.r chevron.l 3 l_2 chevron.r chevron.l l_2 l_1 chevron.r) frac(chevron.l l_2 1 chevron.r^4, chevron.l l_2 2 chevron.r chevron.l 4 1 chevron.r chevron.l 1 l_1 chevron.r chevron.l l_1 l_2 chevron.r) thin . $
虽然这并不是最复杂的表达式，但要像
$s_12$-通道那样把它表示成一组切割标量积分函数的基，却并不那么容易。目标是降低对含圈动量表达式的依赖的复杂度，并辨认出我们预期会找到的积分拓扑结构。这意味着要辨认出形如
$\( l + p \)^2$
的依赖圈动量的传播子。如果没有一个明确的目标，旋量代数运算将会十分困难，因此我们也可以回顾一下
$s_12$-通道切割的结果，它辨认出了一个简单的标量箱积分，如第~3.1
节所定义。$s_23$-通道切割也应当对同一个函数敏感，所以我们可以尝试把这一项显现出来。让我们再看一遍这个表达式，把所有项通分到同一个分母上（如前所述，本节中我们用简写
$cal(C)_(23 \| 41)$ 来指代
$cal(C)_(23 \| 41) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \))$），
$ cal(C)_(23 \| 41) = frac(chevron.l l_1 1 chevron.r^4 chevron.l l_2 2 chevron.r^4 + chevron.l l_1 2 chevron.r^4 chevron.l l_2 1 chevron.r^4, chevron.l l_1 l_2 chevron.r^2 chevron.l l_1 1 chevron.r chevron.l l_1 2 chevron.r chevron.l l_2 3 chevron.r chevron.l l_2 4 chevron.r chevron.l 2 3 chevron.r chevron.l 1 4 chevron.r) thin . $
$s_12$-通道切割在分子中含有旋量括号
$chevron.l l_1 l_2 chevron.r$，因此，本着显现类似箱结构这一动机，我们可以应用一个舒滕（Schouten）恒等式，
$ chevron.l l_1 1 chevron.r chevron.l l_2 2 chevron.r - chevron.l l_1 l_2 chevron.r chevron.l 1 2 chevron.r - chevron.l l_1 2 chevron.r chevron.l l_2 1 chevron.r = 0 thin \, $
它将产生一个与 $s_12$-通道被积函数非常相似的项。于是我们可以写出
$ cal(C)_(23 \| 41) = med cal(C)_(23 \| 41)^(upright(b o x)) + cal(C)'_(23 \| 41) thin \, $
其中
#equnnum[$ cal(C)_(23 \| 41)^(upright(b o x)) = frac(chevron.l l_1 l_2 chevron.r^2 chevron.l 1 2 chevron.r^4, chevron.l l_1 1 chevron.r chevron.l l_1 2 chevron.r chevron.l l_2 3 chevron.r chevron.l l_2 4 chevron.r chevron.l 2 3 chevron.r chevron.l 1 4 chevron.r) $]
$ = - #scale(x: 120%, y: 120%)[\(] - upright(i) A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] s_12 s_23 frac(1, \( l_1 - p_2 \)^2 \( l_1 + p_1 \)^2) thin \, $
而经过一定数量的旋量运算之后，可以求得
#equnnum[$ cal(C)'_(23 \| 41) = - upright(i) A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) frac(- 2, s_12^2 s_23^2) (upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \)^2 + s_12 s_23 upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \) + 2 s_12^2 s_23^2) $]
$ times (1 + frac(upright(t r)_(-) \( cancel(1) cancel(l)_1 cancel(4) cancel(2) \), \( l_1 + p_1 \)^2 s_12) - frac(upright(t r)_(-) \( cancel(2) cancel(l)_1 cancel(3) cancel(1) \), \( l_1 - p_2 \)^2 s_12)) thin \, $
这里我们用了记号
$upright(t r)_(-) \( cancel(a) cancel(b) cancel(c) cancel(d) \) = upright(t r) (\( 1 - gamma_5 \) cancel(a) cancel(b) cancel(c) cancel(d)) \/ 2 = chevron.l a \| b c d \| a \]$。第二部分
$cal(C)'_(23 \| 41)$
包含三种不同的传播子因子。展开之后，我们可以把它们辨认为切割气泡和三角形构型，其分子中仍残留着对圈动量的依赖。此处的分子最高达到圈动量的三，其中秩指的是分子中出现的圈动量的幂次。化简将需要进一步的约化技术，我们将在第~3.4
节中介绍，并将用它们来辨认一组积分函数的基。
]
#exer-box("3.1")[
#strong[$cal(N) = 4$ 超对称杨--米尔斯理论中的四胶子振幅]

超对称性是不同自旋粒子之间的一种附加对称性。
它可以将费米子与标量粒子、或费米子与规范玻色子联系起来，而超对称性的具体类型则要求我们指明这些自由度（d.o.f.）之间是如何关联的。最大超对称杨--米尔斯理论，即
$cal(N) = 4$
超对称杨--米尔斯（sYM）理论，在胶子、胶微子（伴随表示的费米子）与标量粒子（同样处于伴随表示中）之间具有最大数目的关联。要连接所有自由度，需要
2 个胶子 自由度，即正、负螺旋度，4
种味的胶微子（同样具有正、负螺旋度），以及 3 个复标量自由度（或等价地 6
个实标量）。这种附加对称性所带来的结果是显著的相消以及隐藏结构的显现，而这些至今仍是活跃的研究领域。就本练习而言，关于该理论我们所需知道的只是其粒子内容，以及双重切割中所需要的树级振幅。

#block[
#figure(
  align(center)[#table(
    columns: 6,
    align: (center,center,center,center,center,center,),
    table.header([粒子], [$g^(+)$], [$Lambda^(+)$], [$phi.alt$], [$Lambda^(-)$], [$g^(-)$],),
    table.hline(),
    [], [], [], [], [], [],
    [自由度], [1], [4], [6], [4], [1],
  )]
  , caption: [$cal(N) = 4$ sYM 理论的粒子内容及其自由度（d.o.f.）。其中
  $g^plus.minus$ 表示正、负螺旋度胶子，$Lambda^plus.minus$
  表示正、负螺旋度胶微子，而 $phi.alt$ 表示实标量。]
  , kind: table
  )

]
$cal(N) = 4$ sYM 理论的粒子内容总结于图~3.1 中。 除了针对胶子的
Parke--Taylor MHV 公式~(1.191) 之外，我们还有
$ A^(\( 0 \)) \( 1_Lambda^(-) \, 2^(-) \, 3^(+) \, 4_Lambda^(+) \) & = frac(- upright(i) thin chevron.l 1 2 chevron.r^3 chevron.l 2 4 chevron.r, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \,\ A^(\( 0 \)) \( 1_Lambda^(-) \, 2^(+) \, 3^(-) \, 4_Lambda^(+) \) & = frac(- upright(i) thin chevron.l 1 3 chevron.r^3 chevron.l 3 4 chevron.r, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \,\ A^(\( 0 \)) \( 1_Lambda^(+) \, 2^(-) \, 3^(+) \, 4_Lambda^(-) \) & = frac(- upright(i) thin chevron.l 1 2 chevron.r chevron.l 2 4 chevron.r^3, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \,\ A^(\( 0 \)) \( 1_Lambda^(+) \, 2^(+) \, 3^(-) \, 4_Lambda^(-) \) & = frac(- upright(i) thin chevron.l 1 3 chevron.r chevron.l 3 4 chevron.r^3, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \,\ A^(\( 0 \)) \( 1_phi.alt \, 2^(-) \, 3^(+) \, 4_phi.alt \) & = frac(upright(i) thin chevron.l 1 2 chevron.r^2 chevron.l 2 4 chevron.r^2, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \,\ A^(\( 0 \)) \( 1_phi.alt \, 2^(+) \, 3^(-) \, 4_phi.alt \) & = frac(upright(i) thin chevron.l 1 3 chevron.r^2 chevron.l 3 4 chevron.r^2, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin \, $
其中我们对胶子省略了粒子下标。
所有其他具有两个同螺旋度胶子的振幅均为零。 利用这些树级振幅，可以证明
$cal(N) = 4$ 超对称杨--米尔斯（sYM）理论中的四胶子单圈切割被积函数
$I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)$
由下式给出：
$ cal(C)_(12 \| 34) (I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = cal(C)_(12 \| 34) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) thin \, $
$ cal(C)_(23 \| 41) (I_(cal(N) = 4)^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = cal(C)_(23 \| 41)^(upright(b o x)) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) thin \, $
其中右侧是上面计算得到的杨--米尔斯（YM）理论中的切割被积函数。 与 YM
理论不同，在 $cal(N) = 4$ sYM 理论中，两种切割均与单圈标量盒积分~\[10\]
相符。换句话说，在 sYM 理论的 $s_23$ 通道切割中，(3.45)
中含有不同传播子因子的项 $cal(C)'_(23 \| 41)$
不出现。因此，在对两个独立切割求和后，我们得到
$ A^(\( 1 \) \, cal(N) = 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = med & - A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin s_12 s_23 thin F_4^(\[ D \]) \( s_12 \, s_23 \)\ & + upright("4D 切割遗漏的项") thin . $
注意，为了对发散进行正规化，我们已将积分提升到 $D$ 维。
提示：根据闭合费米子圈的费曼规则，胶微子对切割的贡献带有负号。 解答见
第~5 章。
]
我们以几点评述结束本节。

- 幺正性切割使我们能够从在壳树级振幅的乘积中，提取有关单圈积分有理
  系数的信息。

- 在诸如 $s_12$ 通道的 MHV 四胶子切割或最大超对称理论等简单情形中，
  旋量运算足以确定积分基；但一般而言，要确定积分基还需要做更多工作。
  我们将在第~3.4 节回到这一点。

- 双切割可同时提取出关于多个系数和积分结构的信息。如果存在一种每次
  只提取一个积分系数的操作，就能避免困难的运动学运算。这对于具有更多
  外线的振幅尤其重要，因为其中的代数运算可能很快变得难以控制。我们将在
  下一节探讨这一思路。

== 广义幺正性
<广义幺正性>
"广义幺正性"这一名称指的是将圈振幅中多于两个的传播子置于在壳的操作。事实上，这个名称有些名不副实，因为它与
$S$
矩阵幺正性的联系如今已不复存在。更恰当的术语或许是#emph[广义不连续性]（generalised
discontinuities），这与 Cutkosky 的工作~\[8\] 有关。

我们来考虑实轴上的一维积分，
$ f #scale(x: 120%, y: 120%)[\(] p^2 #scale(x: 120%, y: 120%)[\)] = integral upright(d) k frac(1, k^2 - p^2) thin \, $
其中 $p$ 为实数。#footnote[注意，该积分在整个范围 $\( - oo \, oo \)$
上是发散的；若引入大 $k$
截断调节子，上述论证仍然成立。]该函数具有如下不连续性
#equnnum[$ upright(D i s c)_(p^2) (f #scale(x: 120%, y: 120%)[\(] p^2 #scale(x: 120%, y: 120%)[\)]) = f #scale(x: 120%, y: 120%)[\(] p^2 + upright(i) 0 #scale(x: 120%, y: 120%)[\)] - f #scale(x: 120%, y: 120%)[\(] p^2 - upright(i) 0 #scale(x: 120%, y: 120%)[\)] $]
$ = integral upright(d) k (frac(1, k^2 - p^2 - upright(i) 0) - frac(1, k^2 - p^2 + upright(i) 0)) thin . $
此关系式右边的两项可以展开为主值和 $delta$ 函数，
$ frac(1, k^2 - p^2 plus.minus upright(i) 0) = minus.plus upright(i) pi thin delta #scale(x: 120%, y: 120%)[\(] k^2 - p^2 #scale(x: 120%, y: 120%)[\)] + cal(P) (frac(1, k^2 - p^2)) thin \, $
其中只有 $delta$ 函数的贡献保留下来，
$ upright(D i s c)_(p^2) (f \( p^2 \)) = integral upright(d) k thin 2 pi upright(i) thin delta \( k^2 - p^2 \) thin . $
按照这一论证可以证明，振幅的多重不连续性（或多重切割）可以通过将
$ frac(1, k^2 - m^2 + upright(i) 0) arrow.r - 2 pi upright(i) thin delta^(\( + \)) (k^2 - m^2) thin \, $
这一替换施加于圈图被积函数中的一部分传播子而得到。如 (3.56)
那样将一个传播子替换为 $delta$
函数的操作，称为该传播子。此时，被积函数将#emph[因子化]为在壳的树级振幅。

#important-box([散射振幅的多重切割])[
利用上述
(3.56)，系统地使圈传播子处于在壳状态，我们就可以将圈振幅分解为若干可处理的部分，每一部分都分离出一类特定的费曼积分拓扑。散射振幅的
#emph[极大切割]
是指使尽可能多的传播子处于在壳状态的贡献。我们的单圈四胶子例子中，盒形构型最多有四个传播子，因此极大切割是一种
#emph[四重切割]。于是，我们可以利用树级振幅的因子化乘积来获取盒形积分系数的信息。随后，我们可以放松切割约束，并使用
#emph[三重切割]，它能够同时识别三角形和盒形拓扑。由于我们此前已经识别出盒形构型，现在可以唯一确定三角形积分的系数。接着，我们可以使用与单圈振幅的不连续性相关的
#emph[二重切割]，如此继续，直到确定完整函数。这种自顶向下的方法也可以用于更高的圈阶。切割可以在四维中进行（在因子化中使用四维树级振幅），也可以在
$D = 4 - 2 epsilon.alt$ 维中进行。
]
#example-box([例：$g g arrow.r g g$ MHV 散射振幅的四重切割])[
有序四胶子振幅的极大切割通过使四个传播子处于在壳状态，分离出单个费曼图。

如果我们能找到使全部四个传播子处于在壳状态的方程组的一个解，那么圈积分的四维部分就会被完全确定。与二重切割的情况一样，我们暂时仍停留在四维，稍后再回到维数正规化的问题。我们将这一四重切割操作记为
$cal(C)_(1 \| 2 \| 3 \| 4)$，并用下图示表示它对四胶子振幅的作用：
$ cal(C)_(1 | 2 | 3 | 4) (#inlineimg("/figures/inline/ing_ch3_loopamps_19.pdf")) #hide[$x x$] = #inlineimg("/figures/inline/ing_ch3_loopamps_20.pdf") $
每次切割都会得到树振幅的因子化乘积，其中隐含了对极化态的求和。四个传播子中的动量
$l_i$ 已通过求解条件 $l_i^2 = 0$
而置于在壳状态。为了求出显式解，我们可以使用由外部动量的旋量构造的基，例如
$ l_1^mu = alpha_1 thin p_1^mu + alpha_2 thin p_2^mu + alpha_3 thin 1 / 2 chevron.l 1 \| gamma^mu \| 2 \] + alpha_4 thin 1 / 2 chevron.l 2 \| gamma^mu \| 1 \] thin . $
利用动量守恒，我们将四个在壳约束改写为
$ l_1^2 &= 0 thin , \
  l_2^2 &= (l_1 - p_2)^2 = 0 attach(=, t: l_1^2 = 0) 2 dot.op l_1 dot.op p_2 = 0 thin , \
  l_3^2 &= (l_1 - p_2 - p_3)^2 = 0 attach(=, t: [l_1^2 = 0, quad l_2 dot.op p_2 = 0]) 2 dot.op l_1 dot.op p_3 = s_23 thin , \
  l_4^2 &= (l_1 + p_1)^2 = 0 attach(=, t: l_1^2 = 0) 2 dot.op l_1 dot.op p_1 = 0 thin , $
这些约束随后可以很容易地转化为关于系数 $alpha_i$
的条件，#footnote[用于进行旋量--螺旋度代数的恒等式见第~1.8 节，特别是
(1.118) 中的 Fierz
恒等式。读者也可参阅习题~1.5，其中给出了该恒等式的证明。]
$  & alpha_1 alpha_2 - alpha_3 alpha_4 = 0 thin \,\ & alpha_1 s_12 = 0 thin \,\ & alpha_1 s_13 + alpha_2 s_23 + alpha_3 chevron.l 1 \| 3 \| 2 \] + alpha_4 chevron.l 2 \| 3 \| 1 \] = s_23 thin \,\ & alpha_2 s_12 = 0 thin . $
这些条件必须对一般外部运动学成立，即 $s_12 eq.not 0$ 和
$s_23 eq.not 0$（由于动量守恒，$s_13 = - s_12 - s_23$）。 方程组~(3.60)
中的第二式和第四式使我们能够简化第一个约束，得到
$alpha_3 alpha_4 = 0$，因此我们可以看到四重切割的在壳条件恰好有两个解：
$ arrow(alpha)^(\( 1 \)) = #scale(x: 180%, y: 180%)[{] 0 \, 0 \, frac(chevron.l 2 3 chevron.r, chevron.l 1 3 chevron.r) \, 0 #scale(x: 180%, y: 180%)[}] thin \, $
$ arrow(alpha)^(\( 2 \)) = #scale(x: 180%, y: 180%)[{] 0 \, 0 \, 0 \, frac(\[ 2 3 \], \[ 1 3 \]) #scale(x: 180%, y: 180%)[}] thin \, $
其中我们引入了简写记号
$arrow(alpha) = { alpha_1 \, alpha_2 \, alpha_3 \, alpha_4 }$。
这两个解有几点值得注意。我们看到这两个解是复数，事实上互为复共轭。为了提取四重切割的值，我们将对两个解求和并取平均，同时还要对树振幅因子化乘积中的螺旋度求和。目前我们只需指出，这是获得标量积分系数的正确方法；稍后将在第~3.5.2
节回到这里并给出证明。圈动量是复数，这意味着我们还必须将因子化树级振幅解析延拓到复动量。#footnote[切割积分中的在壳德尔塔函数也应重新解释为留数计算。]
这一步我们相当熟悉，因为我们已经在 BCFW
递推的背景下遇到过树振幅的解析延拓。然而，我们不应低估拥有定义良好的解析延拓的重要性。事实上，这一特性曾是
20 世纪 60 年代解析 $S$ 矩阵纲领的主要障碍之一。
回到我们的例子，剩下要做的就是将在壳解代入树振幅表达式。由于这些树级振幅将具有
Parke--Taylor MHV 振幅的形式，方便的做法是首先写出圈动量 $l_i$
的显式旋量解。由于小群对称性，具体做法有一定灵活性，但一个简单的选择是使用
$z = chevron.l 2 3 chevron.r \/ chevron.l 1 3 chevron.r$，得到
$ \| l_1^(\( 1 \)) chevron.r & = \| 1 chevron.r thin \, & \| l_1^(\( 1 \)) \] & = z thin \| 2 \] thin \,\ \| l_2^(\( 1 \)) chevron.r & = z thin \| 1 chevron.r - \| 2 chevron.r thin \, #h(2em) quad & \| l_2^(\( 1 \)) \] & = \| 2 \] thin \,\ \| l_3^(\( 1 \)) chevron.r & = z thin \| 1 chevron.r - \| 2 chevron.r thin \, & \| l_3^(\( 1 \)) \] & = frac(s_23, z thin s_12) #scale(x: 120%, y: 120%)[\(] \| 1 \] + z thin \| 2 \] #scale(x: 120%, y: 120%)[\)] thin \,\ \| l_4^(\( 1 \)) chevron.r & = \| 1 chevron.r thin \, & \| l_4^(\( 1 \)) \] & = \| 1 \] + z \| 2 \] thin \, $
这是第一种解，而第二种解由复共轭得到（即将
$\| chevron.r arrow.l.r \| \]$ 互换，这也意味着
$z arrow.l.r z^dagger$）。旋量归一化的其他选择不会影响最终答案。

#fig-box("3.4", "/figures/ch3_loopamps_04.pdf", [一个贡献四胶子 MHV 振幅四重切割的螺旋度构型示例。右图给出该构型：MHV

型顶点以白色阴影表示， 型顶点以黑色阴影表示。])

现在我们可以开始把在壳解代入树振幅的表达式。先从图~3.4
所示的内部螺旋度构型开始。每个三点振幅要么是 MHV，要么是
$overline(upright("MHV"))$。在第一种在壳解上计算的切割左上角的第一个振幅为
$ A_1 = upright(i) thin frac(chevron.l 1 l_1 chevron.r^3, chevron.l l_1 \( - l_4 \) chevron.r chevron.l \( - l_4 \) l_1 chevron.r) thin \, $
由此很容易看出 $A_1 \|_(l_i^(\( 1 \))) = 0$，因为式 (3.63)
中的旋量解表明，$l_1$ 的尖括号旋量与 $p_1$
的尖括号旋量成正比。有人可能会担心分母中剩余的旋量积，因为也可以证明它们在解
$l_1^(\( 1 \))$ 上为零，但三点振幅的整体量纲保证了
$A_1 \|_(l_i^(\( 1 \)))$ 确实为零。对于解 $l_1^(\( 2 \))$
也有类似情况：由于
$\| l_1^(\( 2 \)) chevron.r prop \| 2 chevron.r$，可知
$A_2 \|_(l_1^(\( 2 \))) = 0$。因此，我们发现这种螺旋度构型没有贡献。这是无质量理论四重切割的一般特征，并且我们可以利用三点振幅只包含尖括号或方括号这一事实得出结论：

#block[
幺正切割的三点顶点定则。 单圈振幅的幺正切割中不能出现相邻的 MHV（或
）三点顶点。

]
一种常用且方便的图形记号是对三点顶点着色，以表明它们是 MHV（白色）还是
~（黑色），如图~3.4
右图所示；该图表明这一内部螺旋度构型为零，因为我们已突出显示相邻的 MHV
振幅。将这条定则应用于完整的螺旋度求和，我们发现只有两个非零贡献，分别对应两种解：
$ cal(C)_(1 \| 2 \| 3 \| 4) (#inlineimg("/figures/inline/ing_ch3_loopamps_21.pdf")) #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 1 \))) #hide[$x x$] = #inlineimg("/figures/inline/ing_ch3_loopamps_22.pdf") #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 1 \))) thin \, $
$ cal(C)_(1 \| 2 \| 3 \| 4) (#inlineimg("/figures/inline/ing_ch3_loopamps_23.pdf")) #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 2 \))) #hide[$x x$] = #inlineimg("/figures/inline/ing_ch3_loopamps_24.pdf") #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 2 \))) thin . $
现在我们可以完成四重切割的计算：
$ #inlineimg("/figures/inline/ing_ch3_loopamps_25.pdf") #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 1 \))) = frac(\[ l_1 l_4 \]^3, \[ l_4 1 \] \[ 1 l_1 \]) frac(chevron.l l_1 2 chevron.r^3, chevron.l 2 l_2 chevron.r chevron.l l_2 l_1 chevron.r) frac(\[ 3 l_3 \]^3, \[ l_3 l_2 \] \[ l_2 3 \]) frac(chevron.l l_3 l_4 chevron.r^3, chevron.l l_4 4 chevron.r chevron.l 4 l_3 chevron.r) #scale(x: 240%, y: 240%)[\|]_(l_i^(\( 1 \))) thin . $
将 (3.63) 中 $l_1 \, l_2$ 和 $l_4$ 代入，得到
$ #inlineimg("/figures/inline/ing_ch3_loopamps_26.pdf") #scale(x: 240%, y: 240%)[\|]_(l_i^(\( 1 \))) #h(-1em) = frac(\( z \[ 2 1 \] \)^3, \( z \[ 2 1 \] \) \( z \[ 1 2 \] \)) frac(chevron.l 1 2 chevron.r^3, \( z chevron.l 2 1 chevron.r \) \( - chevron.l 2 1 chevron.r \)) frac(\[ 3 l_3 \]^3, \[ l_3 2 \] \[ 2 3 \]) frac(chevron.l l_3 1 chevron.r^3, chevron.l 1 4 chevron.r chevron.l 4 l_3 chevron.r) #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 1 \))) thin . $
乍一看，$l_3$ 的代入似乎需要一些旋量运算，但旋量乘积可以合并在一起，形成
$l_3$ 动量的"三明治"，之后我们可以利用动量守恒求值：
$ frac(\[ 3 l_3 \]^3, \[ l_3 2 \]) frac(chevron.l l_3 1 chevron.r^3, chevron.l 4 l_3 chevron.r) #scale(x: 240%, y: 240%)[\|]_(l_i^(\( 1 \))) = frac(chevron.l 1 \| l_3 \| 3 \]^3, chevron.l 4 \| l_3 \| 2 \]) #scale(x: 240%, y: 240%)[\|]_(l_i^(\( 1 \))) = frac(chevron.l 1 2 chevron.r^3 \[ 2 3 \]^3, chevron.l 4 3 chevron.r \[ 3 2 \]) = frac(chevron.l 1 2 chevron.r^3 \[ 2 3 \]^2, chevron.l 3 4 chevron.r) thin . $
将所有部分放在一起，我们发现最终结果只是#footnote[正如旋量代数中总是如此，有许多路径可以得到相同的最终结果。这里我们尽量明确地写出，但读者可能更偏好其他推导。例如，通过在
$p_1$ 和 $p_2$
的旋量基中展开，我们破坏了原始构型中的一些对称性。可以再做一些代数运算来证明
$\| l_3^(\( 1 \)) chevron.r = \| 3 chevron.r \, \| l_3^(\( 1 \)) \] = frac(chevron.l 1 4 chevron.r, chevron.l 1 3 chevron.r) \| 4 \]$，例如，在这种情况下我们会得到一个简单结果，而无需先合并成旋量三明治。]
$ #inlineimg("/figures/inline/ing_ch3_loopamps_27.pdf") #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 2 \))) = - s_12 s_23 #scale(x: 120%, y: 120%)[\(] - upright(i) A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] thin . $
对其他非零切割构型进行类似计算，得到
$ #inlineimg("/figures/inline/ing_ch3_loopamps_28.pdf") #scale(x: 300%, y: 300%)[\|]_(l_i^(\( 2 \))) = - s_12 s_23 #scale(x: 120%, y: 120%)[\(] - upright(i) A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] thin . $
标量盒积分的系数是两个解的平均，因此我们恢复了从双切割中观察到的结果，即
$ A^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = upright(i) thin c_(0 \; 1 \| 2 \| 3 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin F_4^(\[ D \]) \( s_12 \, s_23 \) + upright("子拓扑") thin \, $
其中
#equnnum[$ c_(0 \; 1 \| 2 \| 3 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 1 / 2 sum_(s = 1)^2 cal(C)_(1 \| 2 \| 3 \| 4) (I^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) #scale(x: 180%, y: 180%)[\|]_(l_i^(\( s \))) $]
$ = - s_12 s_23 #scale(x: 120%, y: 120%)[\(] - upright(i) thin A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] thin . $
]
#exer-box("3.2")[
#strong[五胶子 MHV 散射振幅的四重切割]

#block[
#set enum(numbering: "a)", start: 1)
+ 按照单圈五胶子振幅的四重切割方法，证明
  $ c_(0 \; 1 \| 2 \| 3 \| 45) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) = upright(i) / 2 s_12 s_23 A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \, 5^(+) \) thin . $

+ 需要一个更复杂的例子来说明，盒形积分系数并不总与树级振幅成正比。利用同样的方法，证明
  $ c_(0 \; 1 \| 23 \| 4 \| 5) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \) = & thin upright(i) / 2 s_45 s_15 thin A^(\( 0 \)) \( 1^(+) \, 2^(+) \, 3^(-) \, 4^(+) \, 5^(-) \)\ & times [(frac(chevron.l 3 4 chevron.r chevron.l 1 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4 + (frac(chevron.l 1 3 chevron.r chevron.l 4 5 chevron.r, chevron.l 1 4 chevron.r chevron.l 3 5 chevron.r))^4] thin . $
]

解答见 第~5 章。
]
== 约化方法
<约化方法>
借助幺正性和广义幺正性切割的概念，我们已能更深入地理解公式 (3.1)
的含义。在进行两粒子切割时，我们发现，四胶子 MHV
振幅中可由切割构造的部分，可以用一个标量盒形积分以及若干子拓扑来写出；这些子拓扑则由带有某个非平凡分子函数的三角形积分和气泡积分构成。本节将说明如何将这些依赖圈图的张量分子约化为基积分函数。随后，我们将看到如何推广这些思想，从而找到被积函数层面的一组基结构。

=== 张量约化
Passarino 和 Veltman
提出的这种单圈振幅计算方法，彻底革新了高能实验精密理论预测领域。该方法简洁而优雅，令人赞叹。与前面一样，我们仅考虑无质量传播子，尽管该方法同样适用于一般情形。考虑如下张量积分：
$ F_n^(\[ D \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ k^mu \] = integral_k frac(k^mu, product_(a = 1)^n \[ - \( k - q_a \)^2 \]) thin \, $
其中
$q_a = sum_(b = 1)^(a - 1) p_b$，与前面相同。就本节的目的而言，费曼的
$upright(i) 0$
规定无关紧要，因此我们将其省略。积分后，该积分只能依赖于独立的外动量，因此该矢量可以表示为
$n - 1$ 个外动量的线性组合，即
$ F_n^(\[ D \]) \[ k^mu \] = sum_(i = 1)^(n - 1) a_(n \, i) thin p_i^mu thin \, $
其中，为使记号更简洁，我们省略了左侧的动量自变量。系数 $a_(n \, i)$
称为，可以通过将式~(3.76) 和~(3.77) 与基矢量 $p_i$
进行缩并，构造一个线性方程组来确定。为了便于说明，考虑一个具体例子，取
$n = 2$ 且 $p_1^2 eq.not 0$。于是我们得到一个方程：
$ integral_k frac(k dot.op p_1, k^2 \( k - p_1 \)^2) = a_(2 \, 1) thin p_1^2 thin . $
利用
$2 thin k dot.op p_1 = k^2 - \( k - p_1 \)^2 + p_1^2$，将分子中的标量积用逆传播子表示，我们便可将左侧展开为三个标量积分：
$ 1 / 2 integral_k frac(1, \( k - p_1 \)^2) - 1 / 2 integral_k 1 / k^2 + p_1^2 / 2 integral_k frac(1, k^2 \( k - p_1 \)^2) = a_(2 \, 1) thin p_1^2 thin . $
左侧的前两个标量积分具有蝌蚪图的拓扑。由于它们不依赖于任何外部尺度，在维数正规化中为零，#footnote[我们将在第~4
章回到这一非平凡方面。]于是我们得到众所周知的结果：
$ a_(2 \, 1) = 1 / 2 F_2^(\[ D \]) \( p_1 \) \[ 1 \] thin . $
对于一般张量，我们可以用外动量和度规张量作为基来分解，例如：
$ F_2^(\[ D \]) \[ k^(mu_1) k^(mu_2) \] = integral_k frac(k^(mu_1) k^(mu_2), k^2 \( k - p_1 \)^2) = a_(2 \, 00) thin eta^(mu_1 mu_2) + a_(2 \, 11) thin p_1^(mu_1) p_1^(mu_2) thin \, $
#equnnum[$ F_2^(\[ D \]) \[ k^(mu_1) k^(mu_2) k^(mu_3) \] = integral_k frac(k^(mu_1) k^(mu_2) k^(mu_3), k^2 \( k - p_1 \)^2) $]
#equnnum[$ = a_(2 \, 001) (eta^(mu_1 mu_2) p_1^(mu_3) + eta^(mu_2 mu_3) p_1^(mu_1) + eta^(mu_3 mu_1) p_1^(mu_2)) $]
$ #hide[$= $] + a_(2 \, 111) thin p_1^(mu_2) p_1^(mu_2) p_1^(mu_3) thin . $
请注意，最后一个例子是一个三阶两点函数，它不会出现在传统的可重整化规范理论中；对于
$n$ 点单圈函数，该理论允许的张量最高阶数为
$n$。这一结论源于对描述相互作用的算符之质量维数的限制，从而得到每个三阶顶点贡献一个动量幂次的一般计数规则。引力理论（见第~1.6
节）或有效场论则并非如此。
利用自动计算机代数系统，很容易找到形状因子的显式解，尽管对于更高点的积分，线性方程组的行列式可能迅速产生庞大的表达式和复杂的分母。这些行列式被称为
，因为它们与由独立外动量计算得到的格拉姆矩阵有关，即元素为
$\[ G_n \]_(i j) = p_i dot.op p_j$ 的矩阵，其中
$i \, j = 1 \, dots.h \, n - 1$。

有许多文献给出了条理清晰的解析解，概述参见~\[7\] 及其中的参考文献。
其中许多解已在高能物理应用中得到广泛使用。气泡积分系统的完整求解留作练习。

#exer-box("3.3")[
#strong[气泡积分的张量分解]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明 (3.81) 中秩二气泡积分的分解所含形状因子由下式给出：
  $ a_(2 \, 00) & = - frac(p_1^2, 4 \( D - 1 \)) thin F_2^(\[ D \]) \( p_1 \) \[ 1 \] thin \,\ a_(2 \, 11) & = frac(D, 4 \( D - 1 \)) thin F_2^(\[ D \]) \( p_1 \) \[ 1 \] thin . $

+ 证明 (3.82) 中秩三气泡积分的分解所含形状因子由下式给出：
  $ a_(2 \, 001) & = - frac(p_1^2, 8 \( D - 1 \)) thin F_2^(\[ D \]) \( p_1 \) \[ 1 \] thin \,\ a_(2 \, 111) & = frac(D + 2, 8 \( D - 1 \)) thin F_2^(\[ D \]) \( p_1 \) \[ 1 \] thin . $
]

解答参见 第~5 章。
]
#example-box([例：将 $g g arrow.r g g$ 的 $s_23$ 通道切割约化为标量积分])[
在第~ 节末尾（式~(3.45)--(3.47)），
我们得到了用切割费曼积分表示的四胶子 MHV 振幅的 $s_23$
道双切割表达式。盒图贡献已经处于约化形式，而三角形和气泡子拓扑在分子上具有非平凡依赖。由于我们将使用多种不同的广义切割，因此采用第~3.3
节的记号来表示四重切割 $cal(C)_(1 \| 2 \| 3 \| 4)$，该记号也用于双切割
$cal(C)_(I \| J)$、三重切割 $cal(C)_(I \| J \| K)$
等。因此，四粒子过程的 $s_12$ 道切割表示为 $cal(C)_(12 \| 34)$，而
$cal(C)_(23 \| 41)$ 表示 $s_23$ 道切割。 用积分函数 $F_n^(\[ D \])$
显式写出时，结果为
$ cal(C)_(23 \| 41) (A^(\( 1 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)) = cal(C)_(23 \| 41)^(upright(b o x)) + cal(C)'_(23 \| 41) thin \, $
其中#footnote[注意，在本节中，我们将双切割改为作用于振幅而不是被积函数，这会影响
$upright(i)$ 的因子。]
$ cal(C)_(23 \| 41)^(upright(b o x)) = - A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin s_12 s_23 thin cal(C)_(23 \| 41) (F_4^(\[ D \]) \( p_2 \, p_3 \, p_4 \)) thin \, $
#equnnum[$ cal(C)'_(23 \| 41) = - 2 A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin frac(1, s_12^2 s_23^2) times $]
$ quad cal(C)_(23 \| 41) (F_2^(\[ D \]) \( p_23 \) \[ cal(N)_2 \] + 1 / s_12 F_3^(\[ D \]) \( p_23 \, p_4 \) \[ cal(N)_(3 \, a) \] + 1 / s_12 F_3^(\[ D \]) \( p_2 \, p_3 \) \[ cal(N)_(3 \, b) \]) thin . $
这里，非平凡分子由以下各式给出
$ cal(N)_2 = upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \)^2 + s_12 s_23 thin upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \) + 2 s_12^2 s_23^2 thin \, $
$ cal(N)_(3 \, a) = upright(t r)_(-) \( cancel(1) cancel(l)_1 cancel(4) cancel(2) \) (upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \)^2 + s_12 s_23 thin upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \) + 2 s_12^2 s_23^2) thin \, $
$ cal(N)_(3 \, b) = upright(t r)_(-) \( cancel(2) cancel(l)_1 cancel(3) cancel(1) \) (upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \)^2 + s_12 s_23 thin upright(t r)_(-) \( cancel(1) cancel(l)_2 cancel(3) cancel(2) \) + 2 s_12^2 s_23^2) thin \, $
其中
$l_1 = k$，$l_2 = k - p_23$。我们也可以用图形方式表示这一方程，这有助于追踪积分拓扑。我们将盒积分的
$s_23$ 道切割画为
$ cal(C)_(23 \| 41) (#inlineimg("/figures/inline/ing_ch3_loopamps_29.pdf")) med = med #inlineimg("/figures/inline/ing_ch3_loopamps_30.pdf") thin \, $
因此，$s_23$ 道切割可表示为
$ cal(C)_(23 | 41) (#inlineimg("/figures/inline/ing_ch3_loopamps_31.pdf")) &= - #inlineimg("/figures/inline/ing_ch3_loopamps_32.pdf") \[ s_12 s_23 #inlineimg("/figures/inline/ing_ch3_loopamps_33.pdf") \
  & quad + frac(2, s_12^2 s_23^2) ( #inlineimg("/figures/inline/ing_ch3_loopamps_34.pdf") [cal(N)_2] + #inlineimg("/figures/inline/ing_ch3_loopamps_35.pdf") [cal(N)_(3,a)] + #inlineimg("/figures/inline/ing_ch3_loopamps_36.pdf") [cal(N)_(3,b)] ) \] thin . $
正如我们所见，要化简这个表达式还需做一些工作。让我们从气泡构型开始，它具有一阶和二阶张量分子，
$ F_2^(\[ D \]) & \( p_23 \) \[ cal(N)_2 \] =\ & upright(t r)_(-) \( cancel(1) gamma_(mu_1) cancel(3) cancel(2) \) thin upright(t r)_(-) \( cancel(1) gamma_(mu_2) cancel(3) cancel(2) \) thin F_2^(\[ D \]) \( p_23 \) #scale(x: 120%, y: 120%)[\[] \( k - p_23 \)^(mu_1) \( k - p_23 \)^(mu_2) #scale(x: 120%, y: 120%)[\]]\ & + s_12 s_23 thin upright(t r)_(-) \( cancel(1) gamma_(mu_1) cancel(3) cancel(2) \) thin F_2^(\[ D \]) \( p_23 \) #scale(x: 120%, y: 120%)[\[] \( k - p_23 \)^(mu_1) #scale(x: 120%, y: 120%)[\]] + 2 thin s_12^2 s_23^2 thin F_2^(\[ D \]) \( p_23 \) \[ 1 \] thin . $
我们已经约化了一阶积分，因此可以代入形状因子分解~(3.80)，
$ s_12 s_23 thin upright(t r)_(-) \( cancel(1) gamma^mu cancel(3) cancel(2) \) F_2^(\[ D \]) \( p_23 \) #scale(x: 120%, y: 120%)[\[] \( k - p_23 \)^mu #scale(x: 120%, y: 120%)[\]] & = s_12 s_23 (- 1 / 2 upright(t r)_(-) \( cancel(1) cancel(p)_23 cancel(3) cancel(2) \)) F_2^(\[ D \]) \( p_23 \) \[ 1 \]\ & = - 1 / 2 s_12^2 s_23^2 thin F_2^(\[ D \]) \( p_23 \) \[ 1 \] thin . $
二阶积分将涉及若干步代数运算，但遵循完全相同的策略。利用 (3.81)
以及~(3.83) 中的形状因子，我们可以代入上面的二阶积分，得到
#equnnum[$ upright(t r)_(-) \( cancel(1) gamma_(mu_1) cancel(3) cancel(2) \) thin upright(t r)_(-) \( cancel(1) gamma_(mu_2) cancel(3) cancel(2) \) thin F_2^(\[ D \]) \( p_23 \) #scale(x: 120%, y: 120%)[\[] \( k - p_23 \)^(mu_1) \( k - p_23 \)^(mu_2) #scale(x: 120%, y: 120%)[\]] $]
#equnnum[$ #h(2em) #h(2em) = a_(2 \, 00) thin upright(t r)_(-) \( cancel(1) gamma_(mu_1) cancel(3) cancel(2) \) thin upright(t r)_(-) \( cancel(1) gamma^(mu_1) cancel(3) cancel(2) \) + a_(2 \, 11) thin upright(t r)_(-) \( cancel(1) cancel(p)_23 cancel(3) cancel(2) \) zws^2 $]
#equnnum[$ #h(2em) #h(2em) = a_(2 \, 11) thin s_12^2 s_23^2 $]
$ #h(2em) #h(2em) = frac(D, 4 \( D - 1 \)) F_2^(\[ D \]) \( p_23 \) \[ 1 \] thin . $
三角形张量积分乍一看令人头疼，因为我们必须使用约化来处理最高至三阶的积分，
$ F_3^(\[ D \]) \( p_1 \, p_2 \) \[ k^(mu_1) \] = a_(3 \, 1) thin p_1^(mu_1) + a_(3 \, 2) thin p_2^(mu_1) thin \, $
#equnnum[$ F_3^(\[ D \]) \( p_1 \, p_2 \) \[ k^(mu_1) k^(mu_2) \] = $]
$ a_(3 \, 00) thin eta^(mu_1 mu_2) + a_(2 \, 11) thin p_1^(mu_1) p_1^(mu_2) + a_(3 \, 12) (p_1^(mu_1) p_2^(mu_2) + p_1^(mu_1) p_2^(mu_2)) + a_(3 \, 22) thin p_2^(mu_1) p_2^(mu_2) thin \, $
#equnnum[$ F_3^(\[ D \]) \( p_1 \, p_2 \) \[ k^(mu_1) k^(mu_2) k^(mu_3) \] = $]
#equnnum[$ a_(3 \, 001) (eta^(mu_1 mu_2) p_1^(mu_3) + eta^(mu_2 mu_3) p_1^(mu_1) + eta^(mu_3 mu_1) p_1^(mu_2)) $]
#equnnum[$ + a_(3 \, 002) (eta^(mu_1 mu_2) p_2^(mu_3) + eta^(mu_2 mu_3) p_2^(mu_1) + eta^(mu_3 mu_1) p_2^(mu_2)) $]
#equnnum[$ + a_(3 \, 111) thin p_1^(mu_1) p_1^(mu_2) p_1^(mu_3) + a_(3 \, 222) thin p_2^(mu_1) p_2^(mu_2) p_2^(mu_3) $]
#equnnum[$ + a_(3 \, 112) (p_1^(mu_1) p_1^(mu_2) p_2^(mu_3) + p_1^(mu_2) p_1^(mu_3) p_2^(mu_1) + p_1^(mu_3) p_1^(mu_1) p_2^(mu_2)) $]
$ + a_(3 \, 122) (p_1^(mu_1) p_2^(mu_2) p_2^(mu_3) + p_1^(mu_2) p_2^(mu_3) p_2^(mu_1) + p_1^(mu_3) p_1^(mu_2) p_2^(mu_2)) thin . $
让我们从积分 $F_3^(\[ D \]) \( p_23 \, p_234 \)$
中最容易的一阶部分开始，
#equnnum[$ F_3^(\[ D \]) \( p_23 \, p_234 \) #scale(x: 120%, y: 120%)[\[] 2 thin upright(t r)_(-) \( cancel(1) cancel(l)_1 cancel(4) cancel(2) \) thin s_12^2 s_23^2 #scale(x: 120%, y: 120%)[\]] $]
#equnnum[$ = 2 thin s_12^2 s_23^2 (a_(3 \, 1) thin upright(t r)_(-) \( cancel(1) cancel(p)_23 cancel(4) cancel(2) \) + a_(3 \, 2) thin upright(t r)_(-) \( cancel(1) cancel(p)_234 cancel(4) cancel(2) \)) $]
$ = 0 thin . $
事实上，如果我们完成所有形状因子的代入，就会发现所有张量三角形都约化为零。因此，通过在张量约化方面做一点额外工作，我们得到了一个简洁的最终答案：
#equnnum[$ C'_(23 \| 41) = med - 2 thin A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) frac(1, s_12^2 s_23^2) $]
#equnnum[$ quad times cal(C)_(23 | 41) (F_2^(\[ D \]) (p_23) \[ upright("tr")_-(cancel(bold(1)) cancel(l)_2 cancel(3) cancel(2))^2 + s_12 s_23 thin upright("tr")_-(cancel(1) cancel(l)_2 cancel(3) cancel(2)) + 2 s_12^2 s_23^2 \]) $]
#equnnum[$ = med - 2 thin A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) (frac(D, 4 \( D - 1 \)) - 1 / 2 + 2) cal(C)_(23 \| 41) (F_2^(\[ D \]) \( p_23 \) \[ 1 \]) $]
$ = med - A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) frac(7 D - 6, 2 \( D - 1 \)) thin cal(C)_(23 \| 41) (F_2^(\[ D \]) \( p_23 \) \[ 1 \]) thin . $
]
=== 横向空间与横向积分
<横向空间与横向积分>
被积函数约化技术的发展，催生了多种处理张量积分的高效方法。在这里，我们希望强调将圈动量分解为横向分量所带来的优势。这一特性已在多种情形中得到利用，包括------但不限于------Van
Neerven-Vermaseren~\[12\] 的圈动量基、Baikov
积分表示~\[13\]，以及自适应被积函数约化方法~\[14\]。

我们首先考虑一个 $n$ 点、$L$ 圈的费曼积分，它位于
$D = 4 - 2 epsilon.alt$ 维，并依赖于 $n - 1$ 个独立动量，
$ F_n^(\( L \, \[ 4 - 2 epsilon.alt \] \)) \( p_1 \, dots.h.c \, p_(n - 1) \) = integral_(k_1) dots.h.c integral_(k_L) thin f \( { k } \, { p } \) thin . $
我们继续假设外动量 ${ p }$
处于四维空间。这意味着，独立外动量张成一个空间，其维数在 $n lt.eq 4$
时为 $m = n - 1$，在 $n > 4$ 时为
$m = 4$。对于单圈箱型积分，$m = 3$；对于五边形积分，$m = 4$；六边形积分同样有
$m = 4$。因此，我们可以将圈动量分解到 $m$ 维空间与
$4 - m - 2 epsilon.alt$ 维空间中，
$ k_i^mu = k_i^(mu \, \[ m \]) + k_i^(mu \, \[ 4 - 2 epsilon.alt - m \]) thin \, $
这两个空间正交，
$ k_i^(mu \, \[ m \]) dot.op k_j^(mu \, \[ 4 - m - 2 epsilon.alt \]) = 0 thin . $
若 $m < 4$（即 $n lt.eq 4$），我们甚至可以考虑三个横向空间，其维数分别为
$m$、$4 - m$ 和 $- 2 epsilon.alt$，
$ k_i^mu = k_i^(mu \, \[ m \]) + k_i^(mu \, \[ 4 - m \]) + k_i^(mu \, \[ - 2 epsilon.alt \]) thin \, $
这三个空间彼此正交。 由于此时各种指标变得繁琐，引入一些记号会很方便：
#equnnum[$ k_i^(mu \, \[ m \]) = k_(i \, parallel)^mu upright("张成圈积分的物理空间") \, $]
#equnnum[$ k_i^(mu \, \[ 4 - m \]) = k_(i \, perp)^mu upright("张成圈积分的虚假空间") \, $]
#equnnum[$ k_i^(mu \, \[ - 2 epsilon.alt \]) upright("张成圈积分的额外维空间") \, $]
#equnnum[$ k_i^(mu \, \[ 4 - m - 2 epsilon.alt \]) upright("张成圈积分的虚假空间和额外维空间") . $]
我们用术语#emph[物理]来指明积分后的空间，即在第~3.4
节的张量约化中使用的、由独立外动量张成的空间。术语#emph[虚假]空间用于指明这样的项：它们在被积函数层面非零，但在积分后消失。对于每个这样的空间，都可以找到一组能够张成该空间的动量。这种基的构造通常称为
Van Neerven-Vermaseren 基~\[12\]。对于物理空间
$k_(i \, parallel)^mu$，可以使用独立外动量。对于虚假空间
$k_(i \, perp)^mu$，我们可以找到一组四维向量的正交基。传统上，它们记为
$omega_i^mu$，并依赖于张成物理空间的向量 $p_i^mu$。在 Van
Neerven-Vermaseren 构造中，它们是标准正交的，即
$omega_i dot.op omega_j = N_i delta_(i j)$，且
$N_i = 1$。在具体实现中，令 $N_i eq.not 1$
可能是有益的，以避免运动学不变量中出现平方根。
让我们给出一个显式例子，以使事情更加清楚。考虑一个具有无质量外动量
$p_1 \, p_2$ 和 $p_3$ 的单圈三角形构型。
这意味着虚假空间的维数为二，而物理空间可以由 ${ p_1 \, p_2 }$
张成。一般的四维矢量可以写为
$ omega_i^mu \( p_1 \, p_2 \) = alpha_(1 i) thin p_1^mu + alpha_(2 i) thin p_2^mu + alpha_(3 i) thin 1 / 2 chevron.l 1 \| gamma^mu 2 X \| 1 \] + alpha_(4 i) thin 1 / 2 chevron.l 2 \| gamma^mu 1 X \| 2 \] thin \, $
其中 $i = 1 \, 2$，并且我们引入了一个任意参考动量 $X$，以确保系数
$alpha$ 不含任何旋量相位。

如果
$ alpha_(1 i) = alpha_(2 i) = 0 thin \, #h(2em) alpha_31 alpha_42 + alpha_41 alpha_32 = 0 thin \, #h(2em) - 1 / 2 s_12 upright(t r) \( cancel(1) cancel(X) cancel(2) cancel(X) \) alpha_(3 i) alpha_(4 i) = 1 thin \, $
对于 $i = 1 \, 2$ 成立，那么虚假矢量满足条件 $omega_i dot.op p_j = 0$ 和
$omega_i dot.op omega_j = delta_(i j)$，于是我们得到显式表示
$ omega_1^mu \( p_1 \, p_2 \) & = sqrt(2) / sqrt(s_12 upright(t r)_(\() cancel(1) cancel(X) cancel(2) cancel(X) \)) #scale(x: 120%, y: 120%)[\(] chevron.l 1 \| gamma^mu 2 X \| 1 \] - chevron.l 2 \| gamma^mu 1 X \| 2 \] #scale(x: 120%, y: 120%)[\)] thin \,\ omega_2^mu \( p_1 \, p_2 \) & = frac(upright(i) sqrt(2), sqrt(s_12 upright(t r) \( cancel(1) cancel(X) cancel(2) cancel(X) \))) #scale(x: 120%, y: 120%)[\(] chevron.l 1 \| gamma^mu 2 X \| 1 \] + chevron.l 2 \| gamma^mu 1 X \| 2 \] #scale(x: 120%, y: 120%)[\)] thin . $
在完整振幅计算的语境下，动量 $X$
可以是其他独立外动量之一。从这个表达式还可以清楚地看出，复杂的前置因子源于要求这些矢量应当正交归一；通过放宽这一条件，可以避免该前置因子，而不会影响任何最终振幅层面的结果。横向空间中振幅的分子（它们是洛伦兹标量）现在可以用标量积
$k_1 dot.op omega_i$ 来表示，
$ k_(1 \, perp)^mu = \( k_1 dot.op omega_1 \) thin omega_1^mu + \( k_1 dot.op omega_2 \) thin omega_2^mu thin . $
我们可以尝试用显式矢量张成额外维空间，但这样做将不得不引入一个大于四的固定嵌入维数。结果，我们将失去迄今为止一直运作良好的、便捷的四维旋量--螺旋度方法。相反，我们只需识别出现的独立标量积，它们只依赖于圈数。在一圈时，只会有一个额外维标量积，
$ k_1^(\[ - 2 epsilon.alt \]) dot.op k_1^(\[ - 2 epsilon.alt \]) := - mu_11 thin . $
额外维标量积 $mu_11$
的定义中包含一个符号，因此它在传播子中表现为一个有效质量项，
$ k_1^2 = k_(1 \, parallel)^2 + k_(1 \, perp)^2 - mu_11 thin . $
在更高圈数下，将引入更多额外维尺度，它们可以标记为
$mu_(i j) := - k_i^(\[ - 2 epsilon.alt \]) dot.op k_j^(\[ - 2 epsilon.alt \])$。在两圈时会有三个这样的尺度，而在一般的
$L$ 圈情形下则有 $L \( L + 1 \) \/ 2$ 个。

我们通过展示分解为横向空间的一个有用应用来结束本节：。如果某个给定张量积分的分子位于一个横向空间中，我们可以仅使用该横向空间中的度规张量给出一般的张量分解。例如，回到一圈三角形，考虑：
#equnnum[$ integral_k frac(k dot.op omega_i, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) = omega_(i \, mu) integral_k frac(k^mu, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) $]
#equnnum[$ = omega_(i \, mu) (a_(3 \, 1) thin p_1^mu + a_(3 \, 2) thin p_2^mu) $]
$ = 0 thin \, $ 这里我们使用了上一节的 Passarino--Veltman
约化。遵循同样的逻辑，显然，对于分子 $\( k dot.op omega_i \)^r$
的任意奇数次幂 $r$，该积分都将为零。偶数次幂并不消失，但我们可以使用
$m = 2$ 的度规张量 $eta^(mu nu \, \[ m \])$ 来展开该张量积分，它满足
$ eta_(med med mu)^(mu \, \[ m \]) = m thin . $
张量分解可以用一个形状因子 $tilde(a)_(3 \, 00)^(\[ 2 \])$
来写出，该形状因子乘以二维伪空间的度规张量。例如，当 $r = 2$ 时，有
#equnnum[$ integral_k frac(\( k dot.op omega_i \)^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) = omega_(i \, mu_1) thin omega_(i \, mu_2) integral_k frac(k_perp^(mu_1) k_perp^(mu_2), k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) $]
#equnnum[$ = omega_(i \, mu_1) thin omega_(i \, mu_2) thin tilde(a)_(3 \, 00)^(\[ 2 \]) thin eta^(mu_1 mu_2 \, \[ 2 \]) $]
$ = omega_i^2 thin tilde(a)_(3 \, 00)^(\[ 2 \]) thin . $
使用张量 $eta_(mu_1 mu_2)^(\[ 2 \])$ 进行投影可得
$ tilde(a)_(3 \, 00)^(\[ 2 \]) thin eta^(mu_1 mu_2 \, \[ 2 \]) thin eta_(mu_1 mu_2)^(\[ 2 \]) = 2 thin tilde(a)_(3 \, 00)^(\[ 2 \]) $
$ = integral_k frac(k_perp^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) $
$ = integral_k frac(k^2 - k_parallel^2 + mu_11, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) thin . $
项 $k_parallel^2$ 可以通过将 $k_parallel^mu$ 分解为
$ k_parallel^mu = frac(k_parallel dot.op p_2, p_1 dot.op p_2) thin p_1^mu + frac(k_parallel dot.op p_1, p_1 dot.op p_2) thin p_2^mu thin . $
而用传播子表示。这实际上意味着
$ k_parallel^2 = frac(2 thin \( k_parallel dot.op p_1 \) \( k_parallel dot.op p_2 \), p_1 dot.op p_2) thin \, $
后者可以利用
$ 2 thin k_parallel dot.op p_1 = k^2 - \( k - p_1 \)^2 thin \, $
$ 2 thin k_parallel dot.op p_2 = \( k - p_1 \)^2 - \( k - p_12 \)^2 + s_12 thin . $
用传播子表示。这样，我们将原来的二阶张量积分写成了通常的费曼积分，但其中包含一个分子带有
$mu_11$
的三角形积分。后面我们会看到，有方法可以直接计算该积分。我们还可以注意到同一积分的一种非常相似但不同的推导：
$ integral_k frac(\( k dot.op omega_i \)^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) = omega_(i \, mu_1) omega_(i \, mu_2) integral_k frac(k_perp^(mu_1) k_perp^(mu_2), k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) $
$ = omega_(i \, mu_1) omega_(i \, mu_2) integral_k frac(k^(mu_1 \, \[ 2 - 2 epsilon.alt \]) k^(mu_2 \, \[ 2 - 2 epsilon.alt \]), k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) $
$ = omega_(i \, mu_1) omega_(i \, mu_2) thin tilde(a)_(3 \, 00)^(\[ 2 - 2 epsilon.alt \]) thin eta^(mu_1 mu_2 \, \[ 2 - 2 epsilon.alt \]) thin . $
这一次，形状因子 $tilde(a)_(3 \, 00)^(\[ 2 - 2 epsilon.alt \])$ 乘以的是
$\( 2 - 2 epsilon.alt \)$
维伪空间与额外维空间的度规张量。将上式与同一度规张量缩并，得到
$ tilde(a)_(3 \, 00)^(\[ 2 - 2 epsilon.alt \]) thin eta^(mu_1 mu_2 \, \[ 2 - 2 epsilon.alt \]) thin eta_(mu_1 mu_2)^(\[ 2 - 2 epsilon.alt \]) & = 2 \( 1 - epsilon.alt \) thin tilde(a)_(3 \, 00)^(\[ 2 - 2 epsilon.alt \])\ & = integral_k frac(k^2 - k_parallel^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) thin \, $
它不包含 $mu_11$ 积分。我们记得，如上所述，$k_parallel^2$
可以用传播子表示。将一切综合起来，我们得到
$ integral_k frac(\( k dot.op omega_i \)^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) & = omega_i^2 thin 1 / 2 integral_k frac(k^2 - k_parallel^2 + mu_11, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2)\ & = omega_i^2 thin frac(1, 2 \( 1 - epsilon.alt \)) integral_k frac(k^2 - k_parallel^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) thin . $
比较两种结果，我们发现
$ integral_k frac(mu_11, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) = - frac(epsilon.alt, 1 - epsilon.alt) integral_k frac(k^2 - k_parallel^2, k^2 \( k - p_1 \)^2 \( k - p_12 \)^2) thin . $
这个练习展示了在圈积分与被积函数的空间中灵活处理的多种方法，并为我们提供了足够的技术来描述计算一圈振幅的完整流程。

#exer-box("3.4")[
#strong[箱式积分的虚假圈动量空间]

考虑一个单圈箱式构型，其外部动量 $p_1$、$p_2$、$p_3$、$p_4$
均为无质量（$p_i^2 = 0$，$p_1 + p_2 + p_3 + p_4 = 0$）。
#block[
#set enum(numbering: "a)", start: 1)
+ 确定物理空间与虚假空间的维数。利用与外部动量相联系的旋量构造后者的一组基。

+ 证明张成虚假空间的矢量正比于
  $ omega^mu \( p_1 \, p_2 \, p_3 \) = epsilon.alt^(mu nu rho sigma) p_(1 mu) p_(2 rho) p_(3 sigma) thin . $
]

注意，(3.127) 中的 $omega^mu$
即使对于有质量或离壳的外部动量（$p_i^2 eq.not 0$）也张成单圈箱式的虚假空间。换言之，对任意
$i = 1 \, dots.h \, 4$ 都有
$omega \( p_1 \, p_2 \, p_3 \) dot.op p_i = 0$。 解答见第~5 章。
]
== 单圈振幅的一般积分基与被积函数基
<单圈振幅的一般积分基与被积函数基>
=== 单圈积分基
<单圈积分基>
在本章开头我们已经引入了这样的思想：任何圈级振幅都可以分解为一个解析部分（费曼积分）和一个代数（或有理）系数。使用我们对单圈振幅的记号（同时继续略去耦合常数、$mu_(upright(R))$
和 $4 pi$ 因子），这可以写为
$ A_n^(\( 1 \) \, \[ D \]) \( 1 \, dots.h \, n \) = sum_(m \, N) upright(i) thin c_(m \, N)^(\[ D \]) \( 1 \, dots.h.c \, n \) thin F_m^(\[ D \]) \( p_1 \, dots.h.c \, p_(n - 1) \) \[ N \] thin \, $
其中我们必须最终确定构成积分基的传播子重数 $m$ 与分子 $N$
的求和范围。在张量积分约化的例子中，我们已经看到，振幅中出现的大量张量积分可以被约化为少数几个积分，从而带来极大的简化。若我们把第~3.2
节和第~3.4 节的结果汇集起来，就可以把我们在 $D = 4 - 2 epsilon.alt$
维中关于四胶子 MHV 振幅所获得的信息总结为
#equnnum[$ A^(\( 1 \) \, \[ 4 - 2 epsilon.alt \]) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) $]
#equnnum[$ times #scale(x: 240%, y: 240%)[\(] - s_12 s_23 F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ 1 \] - 11 / 3 F_2^(\[ 4 - 2 epsilon.alt \]) \( p_23 \) \[ 1 \] #scale(x: 240%, y: 240%)[\)] $]
$ + upright("在 4D 中遗漏的项") thin . $
这里我们使用了第~3.4
节的记号，其中积分由流在传播子中的外部动量以及分子依赖来标记，而在这两种情形下它们都只是简单的标量积分。
在单圈水平，张量约化方法足以对具有任意数目外动量和任意运动学的所有单圈积分的基进行完全分类。为了在推导这个基时明确目标，我们首先引用最终结果。

#important-box([单圈振幅的一般公式])[
在维数正规化中，具有四维外态的单圈振幅可以写为
#equnnum[$ A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \]) \( 1 \, dots.h \, n \) = $]
#equnnum[$ sum_(1 lt.eq i_1 < i_2 < i_3 < i_4 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2 \| i_3 \| i_4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \, p_(i_2 \, i_3 - 1) \, p_(i_3 \, i_4 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 < i_2 < i_3 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2 \| i_3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \, p_(i_2 \, i_3 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 < i_2 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 lt.eq n) upright(i) thin c_(0 \; i_1) F_1^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1) \) \[ 1 \] $]
$ + R \( 1 \, dots.h \, n \) + cal(O) \( epsilon.alt \) thin \, $
其中 $R$
是外运动学的有理函数。这里包含相当多的内容，让我们逐项展开说明。首先，我们看到结果是在
$4 - 2 epsilon.alt$ 维中给出的，并且仅保留至
$cal(O) \( epsilon.alt^0 \)$
项。不需要具有超过四个传播子的积分函数，而且只出现标量分子。有理系数 $c$
不依赖于
$epsilon.alt$，并且可以通过四维幺正切割得到。四维切割唯一遗漏的项是有理项。在能够论证剩余贡献只是一个有理函数之前，我们还需要付出更多努力；目前先将其作为未经证明的陈述。还要澄清，#emph[外运动学的有理函数]
这一术语用于表示旋量乘积的有理函数，因此是一种类树函数。我们注意到，对于无质量理论，在维数正规化中，外腿上的气泡图和蝌蚪图均消失，因此基得以简化。
]
在 $D = 4 - 2 epsilon.alt$
维中，不需要任何具有超过四个传播子的标量积分，这一点可以通过考虑内部动量和外部动量的线性相关性看出。该论证依赖于我们的假设：外部动量存在于四维中。因此，在
$D = 4$
维的圈动量空间中，最多只能有四个独立传播子，因而五边形积分可以完全用盒积分表示。通过下面的练习可以看出，动量的线性相关性与相应格拉姆矩阵为零有关。如果内部动量处于
$D = 4 - 2 epsilon.alt$
维，则会多出一个自由度，这意味着五边形积分也保持独立，但所有具有更多传播子的积分都将完全可约化。利用
(3.130) 中的基的选择，五边形型积分的贡献已被移到
$cal(O) \( epsilon.alt \)$
项中，以使五边形积分在四维中消失这一性质显而易见。我们将在后文具体说明如何实现这一点。这一事实也在练习~3.2
中被隐含地展示，其中五胶子振幅的四维四重切割仅确定了盒积分的系数，并未探测到任何五边形积分函数。

有理项 $R$ 的来源，是积分系数中较高阶的 $epsilon.alt$
项与积分中可能出现的发散相乘，从而在展开中产生诸如
$epsilon.alt / epsilon.alt$
的项。通过使用横向分解的被积函数层次分析，可以找到这些项的显式表示，我们将在后文展示这一点。

#exer-box("3.5")[
#strong[四维中五边形积分的可约化性]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明由 (3.2) 定义的、取 $n = 3$、$m_a = 0$、$N = 1$
  的无质量标量三角形积分 $F_3^(\[ D \])$ 在 $D = 2$
  维中是可约化的。为简单起见，设
  $p_2^2 = 0 = p_3^2$。提示：引入回路动量的二维参数化，并由此导出各逆传播子之间的关系。

+ 一组动量 $q_1 \, dots.h \, q_n$ 的 $G$ 是元素为
  $ [G (q_1 \, q_2 \, dots.h \, q_n)]_(i j) = q_i dot.op q_j thin \, $
  的矩阵，其中
  $i \, j = 1 \, dots.h \, n$。若这些动量线性相关，则其格拉姆矩阵的行列式为零。证明上一步得到的逆传播子之间的关系等价于某个格拉姆行列式为零。

+ 利用格拉姆行列式条件证明：由 (3.2) 定义的、取
  $n = 5$、$m_a = 0$、$N = 1$ 的无质量五边形积分 $F_5^(\[ D \])$ 在
  $D = 4$ 维中是可约化的。假设对所有 $i = 1 \, dots.h \, 5$ 有
  $p_i^2 = 0$，用独立的不变量对运动学进行参数化。
]

解答见 第~5 章以及 `Mathematica` 笔记本文档
#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/")[`Ex3.5_Reducibility.wl`]~\[40\]。
]
=== 四维中的一圈被积函数基
<四维中的一圈被积函数基>
被积函数约化方法通常被简单地称为
，取自引入该方法的三位作者的首字母：Ossola、Papadopoulos 和
Pittau~\[15\]。我们已经在第~3.4.2
节中完成了遵循该方法所需的前几步，其中我们讨论了如何在被积函数层面利用横向空间给出回路动量的一般参数化。最容易入手的是具有最多传播子数目的项，通常称为最大切割。在一圈情形下，这就是箱图构型。
在关于单圈被积函数的一般性讨论中，我们并不特指某一外部腿的重数。因此，对于一般的箱图构型，我们将使用记号
$1 \| 2 \| 3 \| 4$，其中四个顶点处的动量 $p_1 \, p_2 \, p_3 \, p_4$
被视为外部腿的组合。类似的记号也适用于三角形和气泡图构型。

==== 四维中的箱图被积函数
<四维中的箱图被积函数>
箱图构型有三个独立的外部动量，因此圈动量有一个一维的虚假空间。让我们考虑一个一般的构型
$1 \| 2 \| 3 \| 4$，它有四个质量，并且有任意动量进入每个顶点。逆传播子标记为
$D_i = \( k - q_i \)^2 - m_i^2$。用外部动量 $p_i$ 表示，它们为

$  & D_1 = k^2 - m_1^2 thin \, &  & D_3 = \( k - p_12 \)^2 - m_3^2 thin \,\ & D_2 = \( k - p_1 \)^2 - m_2^2 thin \, #h(2em) #h(2em) &  & D_4 = \( k + p_4 \)^2 - m_4^2 thin . $
该构型在图~3.5
中给出了图示。略去圈动量中的额外维项，并将物理空间的张成向量记为
$arrow(v)^mu = { p_1^mu \, p_2^mu \, p_3^mu }$，我们可以写出
$ k^mu = k_parallel^mu + \( k dot.op omega \) thin omega^mu \, $
$ k_parallel^mu = arrow(alpha) dot.op arrow(v)^mu \, $
其中 $arrow(alpha) = { alpha_1 \, alpha_2 \, alpha_3 }$ 且
$omega dot.op p_i = 0$。#footnote[我们对所有空间都使用内积记号
$dot.op$，因此 $p dot.op q = p^mu q_mu$ 以及
$arrow(alpha) dot.op arrow(v)^mu = alpha_i v_i^mu$，其中重复指标的求和是隐含的。]
正如我们在第~3.4.2 节的三角形例子中所展示的，系数 $arrow(alpha)$
可以用外部不变量 $q_i dot.op q_j$ 和洛伦兹标量积 $k dot.op q_i$
来表示，其中如前所述
$q_i = sum_(l = 1)^(i - 1) p_l$。后者可以写成两个逆传播子之差，例如
$k dot.op p_1 = \( D_1 - D_2 + p_1^2 + m_1^2 - m_2^2 \) \/ 2$。这表明
$arrow(alpha)$ 对圈动量的依赖关系可以完全用这四个逆传播子来表示。

#fig-box("3.5", "/figures/ch3_loopamps_05.pdf", [按第~3.5.2.1节约定标记的一般方框构型。箭头表示动量的方向。])

我们的目标是定义一个不可约分子
$Delta_(1 \| 2 \| 3 \| 4)$，它参数化了箱形拓扑分子中所有可能的圈动量依赖关系。换言之，我们感兴趣的是对分子函数取四重切割。在被积函数层面工作，我们沿用第~3.3
节中振幅所用的记号
$cal(C)_(1 \| 2 \| 3 \| 4)$，表示逆传播子被置为零：$cal(C)_(1 \| 2 \| 3 \| 4) \( f \) := f \|_(D_i arrow.r 0)$，对所有
$i = 1 \, dots.h \, 4$。既然我们已经确认 $arrow(alpha)$
的圈动量依赖完全由逆传播子表示，那么 (3.133)
中圈动量参数化的相关部分就只依赖于一个含圈动量的标量积
$k dot.op omega$，我们称之为（irreducible scalar
product，ISP）。$arrow(alpha)$
中所有正比于逆传播子的项都归属于将在后文处理的子拓扑。对于一个可重整规范理论#footnote[对于其他理论、有效理论或引力理论，唯一的改变就是增大求和的上限。]而言，分子的依赖关系就必须具有如下形式
$ Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \) = sum_(i = 0)^4 c_(i \; 1 \| 2 \| 3 \| 4) thin \( k dot.op omega \)^i thin . $
然而，分子的圈动量依赖还受到来自条件 $D_1 = 0$ 的另一个约束：
$ cal(C)_(1 \| 2 \| 3 \| 4) (k^2 - m_1^2) = cal(C)_(1 \| 2 \| 3 \| 4) (k_parallel^2) + \( k dot.op omega \)^2 thin omega^2 - m_1^2 = 0 thin . $
由于
$cal(C)_(1 \| 2 \| 3 \| 4) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)]$
只是外部不变量的函数------逆传播子已被置为零------因此就圈动量依赖而言它是一个常数。于是条件~(3.136)
表明，含有 $k dot.op omega$
高于一次幂的单项式是#emph[可约化的]。因此我们可以将该箱形构型的分子写为
$ Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \) = c_(0 \; 1 \| 2 \| 3 \| 4) + c_(1 \; 1 \| 2 \| 3 \| 4) thin \( k dot.op omega \) thin \, $
其中有理系数 $c_0$ 和 $c_1$
可以针对任意过程由费曼图的切割确定，或者如本章前面所描述的，由树级振幅的乘积确定。更具体地说，我们可以利用
(3.136) 的显式圈动量解
$ k^(plus.minus \, mu) = cal(C)_(1 \| 2 \| 3 \| 4) (k_parallel^mu) plus.minus sqrt(frac(m_1^2 - cal(C)_(1 \| 2 \| 3 \| 4) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)], omega^2)) thin omega^mu thin \, $
写出任意单圈振幅四重切割的表达式：
#equnnum[$ cal(C)_(1 \| 2 \| 3 \| 4) (A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])) = integral_k Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \) thin (product_(i = 1)^4 \( - 2 pi upright(i) \) thin delta^(\( + \)) \( D_i \)) $]
$ = integral_k #scale(x: 240%, y: 240%)[\(] I^(\( 1 \)) product_(i = 1)^4 D_i #scale(x: 240%, y: 240%)[\)] thin (product_(i = 1)^4 \( - 2 pi upright(i) \) thin delta^(\( + \)) \( D_i \)) thin \, $
其中 $I^(\( 1 \))$ 表示前面所引入的单圈振幅的被积函数。将受 delta
函数约束的被积函数加以对比， leads 我们得到如下代数关系
$ Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = #scale(x: 240%, y: 240%)[\(] I^(\( 1 \)) product_(i = 1)^4 D_i #scale(x: 240%, y: 240%)[\)] #scale(x: 240%, y: 240%)[\|]_(D_i = 0) . $
如果我们在 (3.139) 中显式地对 delta
函数执行积分，我们还会得到一个雅可比因子，但它会在该关系的两边相互抵消。被积函数
$I^(\( 1 \))$
可以通过简单地取具有相同四个传播子的费曼图子集，并代入圈动量
$k^plus.minus$ 的在壳值来获得。在物理规范中，#footnote[在习题~1.7
中我们在光锥轴向规范下证明过，传播子的分子可以写成在壳极限下极化矢量的乘积再乘以一个因子
$upright(i)$。顺便提一句，这正是切割因子化中伴随树级振幅出现的
$upright(i)$ 因子的来源，例如参见
(3.141)。]容易看出，这个图子集也可以写成树级振幅的乘积，并对内部螺旋度构型求和：
#equnnum[$ #scale(x: 300%, y: 300%)[\(] I^(\( 1 \)) product_(i = 1)^4 D_i #scale(x: 300%, y: 300%)[\)] #scale(x: 300%, y: 300%)[\|]_(k^plus.minus) = $]
#equnnum[$ L A T E X > > > #h(-6em) sum_(h_i = plus.minus) #scale(x: 300%, y: 300%)[\[] upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k^plus.minus \)^(- h_1) \, p_1 \, \( k^plus.minus - p_1 \)^(h_2) #scale(x: 180%, y: 180%)[\)] thin upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k^plus.minus + p_1 \)^(- h_2) \, p_2 \, \( k^plus.minus - p_12 \)^(h_3) #scale(x: 180%, y: 180%)[\)] thin $]
#equnnum[$ #h(-6em) #hide[$sum_(h_i = plus.minus) #scale(x: 300%, y: 300%)[\[]$] thin upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k^plus.minus + p_12 \)^(- h_3) \, p_3 \, \( k^plus.minus + p_4 \)^(h_4) #scale(x: 180%, y: 180%)[\)] thin upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k^plus.minus - p_4 \)^(- h_4) \, p_4 \, \( k^plus.minus \)^(h_1) #scale(x: 180%, y: 180%)[\)] #scale(x: 300%, y: 300%)[\]] $]
$ = Delta_(1 \| 2 \| 3 \| 4) \( k^plus.minus dot.op omega \) thin . $

利用独立运动学参数（ISP）的在壳取值
$ k^plus.minus dot.op omega = plus.minus sqrt(frac(m_1^2 - cal(C)_(1 \| 2 \| 3 \| 4) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)], omega^2)) thin \, $
我们可以反解 (3.141)，从而求得 (3.137) 中 $Delta_(1 \| 2 \| 3 \| 4)$
参数化的有理系数 $c_(i \; 1 \| 2 \| 3 \| 4)$ 的解。我们得到
$ c_(0 \; 1 \| 2 \| 3 \| 4) = 1 / 2 (overline(I)^(\( 1 \)) \( k^(+) \) + overline(I)^(\( 1 \)) \( k^(-) \)) \, $
$ c_(1 \; 1 \| 2 \| 3 \| 4) = 1 / 2 sqrt(frac(omega^2, m_1^2 - cal(C)_(1 \| 2 \| 3 \| 4) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)])) (overline(I)^(\( 1 \)) \( k^(+) \) - overline(I)^(\( 1 \)) \( k^(-) \)) thin \, $
其中我们引入了简写记号
$ overline(I)^(\( 1 \)) \( k^plus.minus \) := #scale(x: 300%, y: 300%)[\(] I^(\( 1 \)) product_(i = 1)^4 D_i #scale(x: 300%, y: 300%)[\)] #scale(x: 300%, y: 300%)[\|]_(k^plus.minus) thin . $
这证明了我们在第~3.3 节进行广义幺正性切割计算时就已经采用的平均化规则。
在由在壳切割确定了两个系数之后，我们看到对振幅的贡献 simply 为
$ integral_k frac(Delta_(1 \| 2 \| 3 \| 4) \( k \), \( - D_1 \) \( - D_2 \) \( - D_3 \) \( - D_4 \)) = c_(0 \; 1 \| 2 \| 3 \| 4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ 1 \] thin \, $
因为第二个、虚假的元素按照第~3.4.2
节中关于横向积分所给出的论证，其积分为零。注意，我们在逆传播子上加上负号是为了与
(3.2) 中费曼积分的约定保持一致。
我们现在已经论证了两个重要的事实：任意单圈振幅的（四维）箱形部分的一般基就是标量箱积分，而其系数可以通过利用广义幺正性切割的纯代数程序提取出来。

==== 四维中的三角形被积函数
<四维中的三角形被积函数>
确定振幅其余部分并建立完整积分基的程序，是将切割传播子的数目依次约化到三角形（然后是气泡、然后是
tadpole）贡献。

我们采用与箱形构型完全相同的方式，按照下式定义逆传播子
$ D_1 = k^2 - m_1^2 thin \, #h(2em) D_2 = \( k - p_1 \)^2 - m_2^2 thin \, #h(2em) D_3 = \( k - p_12 \)^2 - m_3^2 thin \, $
并用两个正交的虚假矢量 $omega_i$ 参数化圈动量，
$ k^mu & = k_parallel^mu + \( k dot.op omega_1 \) thin omega_1^mu + \( k dot.op omega_2 \) thin omega_2^mu thin \,\ k_parallel^mu & = arrow(alpha) dot.op arrow(v)^mu thin \, $
其中 $arrow(v)^mu = { p_1^mu \, p_2^mu }$，且对 $i \, j = 1 \, 2$ 有
$omega_i^mu p_(j thin mu) = 0$，而
$arrow(alpha) = { alpha_1 \, alpha_2 }$。我们已在第~3.4.2~节中看到了物理空间与虚假空间的显式构造，因此很清楚
$arrow(alpha)$
只依赖于逆传播子，从而在三重切割下不依赖于圈动量。于是我们有两个独立标量积（ISP）来
参数化三角形被积函数：$k dot.op omega_1$ 和 $k dot.op omega_2$。对于一个
可重整的规范理论，最大张量秩为三，因此一般的 参数化形式为
$ Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \) = sum_(i \, j) c_(i j) thin \( k dot.op omega_1 \)^i thin \( k dot.op omega_2 \)^j thin \, $
其中 $i + j lt.eq 3$。这一参数化受到如下约束
$ cal(C)_(1 \| 2 \| 3) (k^2 - m_1^2) = cal(C)_(1 \| 2 \| 3) (k_parallel^2) - m_1^2 + \( k dot.op omega_1 \)^2 omega_1^2 + \( k dot.op omega_2 \)^2 omega_2^2 = 0 thin . $
由于现在我们面对的是多元多项式，应用该约束来寻找一般
参数化会稍微困难一些。人们可以试图运用处理此类问题的数学技术，引入
多项式序并相对于 Gröbner
基执行多项式除法，#footnote[如今许多计算机代数系统都配备了
多项式除法算法的良好实现，因此这可以是一种实用的方法。]但更简便的是手工分析这一情形，
我们将找到一个极为方便的选择。首先我们显式展开 (3.149)，
#equnnum[$ Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \) = c_00 + c_10 \( k dot.op omega_1 \) + c_01 \( k dot.op omega_2 \) $]
#equnnum[$ + c_20 \( k dot.op omega_1 \)^2 + c_11 \( k dot.op omega_1 \) \( k dot.op omega_2 \) + c_02 \( k dot.op omega_2 \)^2 $]
$ + c_30 \( k dot.op omega_1 \)^3 + c_21 \( k dot.op omega_1 \)^2 \( k dot.op omega_2 \) + c_12 \( k dot.op omega_1 \) \( k dot.op omega_2 \)^2 + c_03 \( k dot.op omega_2 \)^3 thin . $
去掉所有含 $k dot.op omega_2$ 偶次幂的单项式是一个可行的选择，
并会消除对其中三个单项式的隐式依赖。所得到的
被积函数参数化仍将包含一个关于 $k dot.op omega_1$
的二次整次项，而我们已知该项在积分后并不消失。在 (3.113)
的横向积分例子中我们看到， $\( k dot.op omega_1 \)^2$ 的积分与
$\( k dot.op omega_2 \)^2$ 的积分在相差一个归一化因子的意义下相同。
因此，为了在（横向）积分后得到简单的结果，我们选择
$ Delta_(1 \| 2 \| 3) & \( k dot.op omega_1 \, k dot.op omega_2 \) = c_(0 \; 1 \| 2 \| 3) + c_(1 \; 1 \| 2 \| 3) \( k dot.op omega_1 \) + c_(2 \; 1 \| 2 \| 3) \( k dot.op omega_2 \)\ & + c_(3 \; 1 \| 2 \| 3) (\( k dot.op omega_1 \)^2 - omega_1^2 / omega_2^2 \( k dot.op omega_2 \)^2) + c_(4 \; 1 \| 2 \| 3) \( k dot.op omega_1 \) \( k dot.op omega_2 \)\ & + c_(5 \; 1 \| 2 \| 3) \( k dot.op omega_1 \)^3 + c_(6 \; 1 \| 2 \| 3) \( k dot.op omega_1 \)^2 \( k dot.op omega_2 \) thin \, $
其中我们由 $\( k dot.op omega_1 \)^2$ 与 $\( k dot.op omega_2 \)^2$
的线性组合构造了一个虚假积分。
其结果是，积分之后除标量积分系数外的所有项都消失：
$ integral_k frac(Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \), \( - D_1 \) \( - D_2 \) \( - D_3 \)) = c_(0 \; 1 \| 2 \| 3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \) \[ 1 \] thin . $
有理系数的提取可以通过代数方式完成，
即以用四重切割计算得到的信息作为输入。以箱形例子作为参照，我们写出
#equnnum[$ cal(C)_(1 \| 2 \| 3) (A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \])) $]
#equnnum[$ = integral_k (- Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \) + sum_X frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X)) (product_(i = 1)^3 \( - 2 pi upright(i) \) thin delta^(\( + \)) \( D_i \)) $]
$ = integral_k I^(\( 1 \)) \( k \) (product_(i = 1)^3 D_i thin \( - 2 pi upright(i) \) thin delta^(\( + \)) \( D_i \)) thin \, $
这意味着
$ - Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = (I^(\( 1 \)) \( k \) product_(i = 1)^3 D_i - sum_X frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X)) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) thin . $
对箱形分子中 $X$ 的求和表明，我们必须包含所有共享这三个传播子
${ D_1 \, D_2 \, D_3 }$ 的 箱形图，其中 $D_X$
是补全该箱形的第四个传播子。将 减法中的箱形构型记作 $1 \| 2 \| 3 \| X$
是对记号的一种轻微滥用，下面我们给出一个 显式例子加以说明。
与之前一样，被积函数因子化为树级振幅，
$ (I^(\( 1 \)) \( k \) product_(i = 1)^3 D_i) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = sum_(h_i = plus.minus) #scale(x: 240%, y: 240%)[\[] & upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k \)^(- h_1) \, p_1 \, \( k - p_1 \)^(h_2) #scale(x: 180%, y: 180%)[\)]\ & upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_1 \)^(- h_2) \, p_2 \, \( k - p_12 \)^(h_3) #scale(x: 180%, y: 180%)[\)]\ & upright(i) thin A^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_12 \)^(- h_3) \, p_3 \, \( k \)^(h_1) #scale(x: 180%, y: 180%)[\)] #scale(x: 240%, y: 240%)[\]] #scale(x: 240%, y: 240%)[\|]_(D_i = 0) thin \, $
但这一次，求解在壳约束将得到由单个变量参数化的一族圈动量。这一参数化方案的选择并非眼前的关键问题，因为更重要的是认识到，(3.155)
中的三重切割条件必须对自由变量的任意取值成立；这足以确定固定有理系数
$c_(i \; 1 \| 2 \| 3)$ 所需的条件。

#example-box([例：六点振幅的减除项])[
由于对 $X$ 的求和以及 (3.155) 中的切割记号 $1 \| 2 \| 3 \| X$
都是示意性的，因此看一个显式例子会很有帮助。考虑将其应用于具有六条外腿的振幅，此时我们计算三重切割
$12 \| 34 \| 56$。对于盒图减除项，对 $X$ 的求和将表示如下集合：
$ #scale(x: 120%, y: 120%)[{] 1 \| 2 \| 34 \| 56 thin \, 12 \| 3 \| 4 \| 56 thin \, 12 \| 34 \| 5 \| 6 #scale(x: 120%, y: 120%)[}] thin . $
]
==== 四维气泡被积函数
<四维气泡被积函数>
至此，Ossola、Papadopoulos 和 Pittau
的被积函数约化策略应当已经清楚：继续约化传播子上的在壳约束，直到确定所有积分基系数。

对于气泡构型
$Delta_(1 \| 2)$，不可约分子的方程由三个不可约标量积构造：$k dot.op omega_1$、$k dot.op omega_2$
和 $k dot.op omega_3$。注意，$omega_1$ 和 $omega_2$
并非三角形构型中使用的同一组伪向量。我们将考虑具有逆传播子的构型
$ D_1 = k^2 - m_1^2 thin \, #h(2em) #h(2em) D_2 = \( k - p_1 \)^2 - m_2^2 thin \, $
并利用三个正交伪向量 $omega_i$ 对圈动量进行参数化：
$ k^mu = k_parallel^mu + \( k dot.op omega_1 \) thin omega_1^mu + \( k dot.op omega_2 \) thin omega_2^mu + \( k dot.op omega_3 \) thin omega_3^mu thin \, $
$ k_parallel^mu = arrow(alpha) dot.op arrow(v)^mu thin \, $ 其中
$arrow(v)^mu = { p_1^mu }$ 且
$arrow(alpha) = { alpha_1 }$。推导的剩余部分我们留作练习，尽管通过与三重切割情形类比，结果可能已经显而易见。

#exer-box("3.6")[
#strong[参数化泡泡被积函数]

#block[
#set enum(numbering: "a)", start: 1)
+ 证明一般泡泡构型的不可约分子可以写为
  $ Delta_(1 \| 2) & \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \) = c_(0 \; 1 \| 2)\ & + c_(1 \; 1 \| 2) \( k dot.op omega_1 \) + c_(2 \; 1 \| 2) \( k dot.op omega_2 \) + c_(3 \; 1 \| 2) \( k dot.op omega_3 \)\ & + c_(4 \; 1 \| 2) \( k dot.op omega_1 \) \( k dot.op omega_2 \) + c_(5 \; 1 \| 2) \( k dot.op omega_1 \) \( k dot.op omega_3 \) + c_(6 \; 1 \| 2) \( k dot.op omega_2 \) \( k dot.op omega_3 \)\ & + c_(7 \; 1 \| 2) (\( k dot.op omega_1 \)^2 - omega_1^2 / omega_3^2 \( k dot.op omega_3 \)^2) + c_(8 \; 1 \| 2) (\( k dot.op omega_2 \)^2 - omega_2^2 / omega_3^2 \( k dot.op omega_3 \)^2) thin \, $
  由此得到
  $ integral_k frac(Delta_(1 \| 2) \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \), \( - D_1 \) \( - D_2 \)) = c_(0 \; 1 \| 2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_1 \) \[ 1 \] thin . $

+ 证明该不可约分子可以在双切割上由下式确定：
  $ Delta_(1 \| 2) & \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = #scale(x: 240%, y: 240%)[\(] I^(\( 1 \)) \( k \) product_(i = 1)^2 D_i\ & + sum_X frac(Delta_(1 \| 2 \| X) \( k dot.op omega_1^X \, k dot.op omega_2^X \), D_X) - sum_(Y \, Z) frac(Delta_(1 \| 2 \| Y \| Z) \( k dot.op omega^(Y Z) \), D_Y D_Z) #scale(x: 240%, y: 240%)[\)] #scale(x: 240%, y: 240%)[\|]_(D_i = 0) thin \, $
  其中对 $X$ 的求和遍及所有三角构型，而对 $Y \, Z$
  的求和遍及所有箱形构型。同样，三角构型不可约分子 $Delta_(1 \| 2 \| X)$
  的符号与我们对费曼积分的符号约定相一致。
]

解答参见第~5~章。
]
对于杨--米尔斯理论这类无质量理论，我们现已完成一种代数方法，用以确定单圈被积函数的四维部分，即可由切割构造的部分。在有质量理论中，仍存在仅依赖于质量的积分贡献：外部有质量腿上的蝌蚪图和气泡图。可以继续将被积函数约化方法应用于这些情形；例如，完整的分析可参见文献~\[7\]。不过，该方法有一个微妙之处：对外线施加气泡切割时，未重整化振幅会发散，因此若不引入附加正规化因子，我们就无法将其因子化为树级振幅的乘积。该问题与波函数重整化有关，感兴趣的读者可在文献~\[16,
17, 18\] 中找到更多信息。

=== $D$-dimensional integrands and rational terms
第~3.5.2 节的结果使我们对式 (3.130)
中提出的一般单圈公式更有信心。在去掉虚假项后，我们只得到标量积分，这一事实与第~3.4
节介绍的张量积分约化方法一致，因此我们可以将这一结果视为对后一种方法的确认。在被积函数层面将切割图与不可约分子相匹配，使我们能够代数地确定积分系数，而将基积分的剩余求积留作一个独立问题。当然，这个问题不容低估，它正是下一章的主题。

本节余下部分的目标是将我们的分析推广到 $D = 4 - 2 epsilon.alt$
维的被积函数和振幅。这意味着我们不能再回避五边形的贡献；它现在成为
Ossola、Papdopoulos 和 Pittau 所提出的自顶向下被积函数约化方法的起点。

==== 五边形被积函数
<五边形被积函数>
由于在五边形构型中存在四个独立的外动量，因此不存在伪空间。在练习~3.5
中，我们证明了五边形构型在四维中可以完全约化。在 $D = 4 - 2 epsilon.alt$
中，我们需要澄清这一点，并扩展我们对被积函数的四维分析。横向空间的分解为我们提供了出发点。为具体起见，我们可以指定传播子，
$  & D_1 = k^2 - m_1^2 thin \, &  & D_2 = \( k - p_1 \)^2 - m_2^2 thin \, #h(2em) &  & D_3 = \( k - p_12 \)^2 - m_3^2 thin \,\ & D_4 = \( k - p_123 \)^2 - m_4^2 thin \, #h(2em) &  & D_5 = \( k + p_5 \)^2 - m_5^2 thin \, &  & \ $ 外动量的张成集（它们是四维的），
$ arrow(v)^mu = { p_1^mu \, p_2^mu \, p_3^mu \, p_4^mu } thin \, $
以及环动量的参数化，
$ k^mu = arrow(alpha) dot.op arrow(v)^mu + k^(mu \, \[ - 2 epsilon.alt \]) thin . $
注意，在这种情况下不存在伪空间，因为外动量 $arrow(v)^mu$
足以张成整个四维空间。 和之前一样，物理空间的张成向量的系数
$arrow(alpha)$ 是传播子和外部不变量的函数。在壳条件 $D_1 = 0$
给出了确定被积函数基的关键约束，
$ k^2 - m_1^2 = arrow(alpha) dot.op G dot.op arrow(alpha)^top - mu_11 - m_1^2 = 0 thin \, $
其中我们显式使用了格拉姆矩阵
$G_(i j) = arrow(v)_i^mu arrow(v)_(j thin mu)$。施加四个在壳条件
${ D_2 \, D_3 \, D_4 \, D_5 } = 0$ 后，本方程中唯一的 ISP 是
$mu_11$，并且我们看到，在五重切割上，该 ISP
将是一个用外部不变量表示的常表达式。因此，我们可以将不可约分子参数化为
$ Delta_(1 \| 2 \| 3 \| 4 \| 5) \( mu_11 \) = sum_(i = 0)^2 c_(i \; 1 \| 2 \| 3 \| 4 \| 5) thin mu_11^i thin \, $
且满足 (3.167)
中的约束。对此，一个最小解似乎只需将标量五边形取为基被积函数；然而，这与五边形在四维中的完全约化不一致。次最小的选择是取
$mu_11$ 的一次幂，
$ Delta_(1 \| 2 \| 3 \| 4 \| 5) \( mu_11 \) = c_(1 \; 1 \| 2 \| 3 \| 4 \| 5) thin mu_11 thin \, $
正如我们之前所论证的，它在 $D arrow.r 4$
极限下显式为零。我们不会显式进行积分，而只是指出，可以证明该积分为
$cal(O) \( epsilon.alt \)$：
$ integral_k frac(Delta_(1 \| 2 \| 3 \| 4 \| 5) \( mu_11 \), D_1 D_2 D_3 D_4 D_5) = cal(O) \( epsilon.alt \) thin . $

==== 将盒图、三角形图和气泡图的被积函数基推广到 $D = 4 - 2 epsilon.alt$ 维
<将盒图三角形图和气泡图的被积函数基推广到-d4-2epsilon-维>
被积函数约化步骤现在很容易推广到 $D$ 维，因为我们只需追踪对额外维
ISP~$mu_11$ 的额外依赖。于是盒图的不可约分子成为两个 ISP 的多项式，
$ Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \, mu_11 \) = sum_(i \, j) c_i thin \( k dot.op omega \)^i mu_11^j thin \, $
其中 $i + 2 j < 4$，并且
$ cal(C)_(1 \| 2 \| 3 \| 4) (k^2 - m_1^2) = cal(C)_(1 \| 2 \| 3 \| 4) (k_parallel^2) - m_1^2 + \( k dot.op omega \)^2 omega^2 - mu_11 = 0 thin . $
最简单的做法是从参数化中完全消去 $mu_11$，只留下关于 ISP
$k dot.op omega$
的五个单项式。然而，其中两个单项式在积分后不会消失；而且，再次像五边形图的情形一样，$D arrow.r 4$
极限将无法与我们四维的分析相符。取而代之，我们选取四维参数化中的两项，再加上三个正比于
$mu_11$ 的单项式，
#equnnum[$ Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \, mu_11 \) = c_(0 \; 1 \| 2 \| 3 \| 4) + c_(1 \; 1 \| 2 \| 3 \| 4) thin \( k dot.op omega \) + c_(2 \; 1 \| 2 \| 3 \| 4) thin mu_11 $]
$ #hide[$= $] + c_(3 \; 1 \| 2 \| 3 \| 4) thin \( k dot.op omega \) thin mu_11 + c_(4 \; 1 \| 2 \| 3 \| 4) thin mu_11^2 thin . $
对这一表达式进行积分所得的结果虽然极其简单，但正如之前处理五边形图时一样，仍需要一些额外的积分技术。在
$4 - 2 epsilon.alt$ 维中，分母中含有 $mu_11$ 的积分在
$cal(O) \( epsilon.alt \)$ 精度内为零，而 $mu_11^2$
积分则产生一个有限且有理的贡献，
#equnnum[$ integral_k frac(Delta_(1 \| 2 \| 3 \| 4) \( k dot.op omega \, mu_11 \), \( - D_1 \) \( - D_2 \) \( - D_3 \) \( - D_4 \)) $]
#equnnum[$ = c_(0 \; 1 \| 2 \| 3 \| 4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ 1 \] + c_(2 \; 1 \| 2 \| 3 \| 4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ mu_11 \] $]
#equnnum[$ #hide[$= $] + c_(4 \; 1 \| 2 \| 3 \| 4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ mu_11^2 \] $]
$ = c_(0 \; 1 \| 2 \| 3 \| 4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ 1 \] - 1 / 6 c_(4 \; 1 \| 2 \| 3 \| 4) + cal(O) \( epsilon.alt \) thin . $
最后的步骤是对三角形图和气泡图重复上述分析，于是我们可以给出三角形图不可约分子的结果，
#equnnum[$ Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \, mu_11 \) = c_(0 \; 1 \| 2 \| 3) + c_(1 \; 1 \| 2 \| 3) thin \( k dot.op omega_1 \) + c_(2 \; 1 \| 2 \| 3) thin \( k dot.op omega_2 \) $]
#equnnum[$ + c_(3 \; 1 \| 2 \| 3) thin (\( k dot.op omega_1 \)^2 - omega_1^2 / omega_2^2 \( k dot.op omega_2 \)^2) + c_(4 \; 1 \| 2 \| 3) thin \( k dot.op omega_1 \) \( k dot.op omega_2 \) $]
#equnnum[$ + c_(5 \; 1 \| 2 \| 3) thin \( k dot.op omega_1 \)^3 + c_(6 \; 1 \| 2 \| 3) thin \( k dot.op omega_1 \)^2 \( k dot.op omega_2 \) $]
$ + c_(7 \; 1 \| 2 \| 3) thin mu_11 + c_(8 \; 1 \| 2 \| 3) thin \( k dot.op omega_1 \) thin mu_11 + c_(9 \; 1 \| 2 \| 3) thin \( k dot.op omega_2 \) thin mu_11 thin \, $
以及其积分后的形式，
#equnnum[$ integral_k frac(Delta_(1 \| 2 \| 3) \( k dot.op omega_1 \, k dot.op omega_2 \, mu_11 \), \( - D_1 \) \( - D_2 \) \( - D_3 \)) $]
#equnnum[$ = c_(0 \; 1 \| 2 \| 3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \) \[ 1 \] + c_(7 \; 1 \| 2 \| 3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \) \[ mu_11 \] $]
$ = c_(0 \; 1 \| 2 \| 3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \) \[ 1 \] - 1 / 2 c_(7 \; 1 \| 2 \| 3) + cal(O) \( epsilon.alt \) thin \, $
同时还有气泡图的不可约分子
#equnnum[$ Delta_(1 \| 2) \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \, mu_11 \) = c_(0 \; 1 \| 2) + c_(1 \; 1 \| 2) thin \( k dot.op omega_1 \) + c_(2 \; 1 \| 2) thin \( k dot.op omega_2 \) $]
#equnnum[$ + c_(3 \; 1 \| 2) thin \( k dot.op omega_3 \) + c_(4 \; 1 \| 2) thin (\( k dot.op omega_1 \)^2 - omega_1^2 / omega_3^2 \( k dot.op omega_3 \)^2) + c_(5 \; 1 \| 2) thin (\( k dot.op omega_2 \)^2 - omega_2^2 / omega_3^2 \( k dot.op omega_3 \)^2) $]
$ + c_(6 \; 1 \| 2) thin \( k dot.op omega_1 \) \( k dot.op omega_2 \) + c_(7 \; 1 \| 2) thin \( k dot.op omega_1 \) \( k dot.op omega_3 \) + c_(8 \; 1 \| 2) thin \( k dot.op omega_2 \) \( k dot.op omega_3 \) + c_(9 \; 1 \| 2) thin mu_11 thin \, $
及其积分后的形式，
#equnnum[$ integral_k frac(Delta_(1 \| 2) \( k dot.op omega_1 \, k dot.op omega_2 \, k dot.op omega_3 \, mu_11 \), \( - D_1 \) \( - D_2 \)) $]
#equnnum[$ quad = c_(0 \; 1 \| 2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_1 \) \[ 1 \] + c_(9 \; 1 \| 2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_1 \) \[ mu_11 \] $]
$ quad = c_(0 \; 1 \| 2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_1 \) \[ 1 \] - frac(p_1^2 - m_1^2 - m_2^2, 6) thin c_(9 \; 1 \| 2) + cal(O) \( epsilon.alt \) thin . $
在对不可约分子进行积分时，我们使用了以下 $D = 4 - 2 epsilon.alt$
维积分结果：
$ F_5^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \, p_4 \) \[ mu_11 \] = cal(O) \( epsilon.alt \) thin \, $
$ F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ mu_11 \] = cal(O) \( epsilon.alt \) thin \, $
$ F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ mu_11^2 \] = - 1 / 6 + cal(O) \( epsilon.alt \) thin \, $
$ F_3^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \) \[ mu_11 \] = - 1 / 2 + cal(O) \( epsilon.alt \) thin \, $
$ F_2^(\[ 4 - 2 epsilon.alt \]) \( p_1 \) \[ mu_11 \] = - frac(p_1^2 - m_1^2 - m_2^2, 6) + cal(O) \( epsilon.alt \) thin . $
要明确证明这些结果，需要用到我们尚未介绍的圈积分技术。一个有趣的观察~\[19\]
是，含 $mu_11$ 的分子会产生维数移位积分：
$ F_n^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ mu_11^r \] = (product_(s = 0)^(r - 1) \( s - epsilon.alt \)) thin F_n^(\[ 4 + 2 r - 2 epsilon.alt \]) \( p_1 \, dots.h \, p_(n - 1) \) \[ 1 \] thin . $
由于该关系正比于
$epsilon.alt$，我们只对维数移位积分的极点感兴趣。提高维数会改善红外行为，因此维数移位积分中所有可能的极点均源于紫外。于是，含
$mu_11$
分子的五边形图和盒图积分之所以为零，就可以理解了，因为被积函数层面的幂计数论证表明，$\( 6 - 2 epsilon.alt \)$
维标量积分是紫外有限的。

#exer-box("3.7")[
#strong[一圈维数移动关系]

证明维数移动关系~(3.184)~\[19\]。假设外动量 $p_i$
是四维的，并将圈动量分解为四维部分和额外维度部分（见
section~3.4.2）。证明的关键在于，(3.184)
左端积分的被积函数仅通过其四维部分和 $mu_11$ 依赖于圈动量。
换用额外维度子空间中的径向和角坐标，进行角向积分，并将分子中 $mu_11^r$
的因子吸收进 $\( 2 r - 2 epsilon.alt \)$
维圈积分测度的径向部分。用下面的 Gamma 函数恒等式化简角积分的比值，
$ frac(Gamma \( r - epsilon.alt \), Gamma \( - epsilon.alt \)) = product_(s = 0)^(r - 1) \( s - epsilon.alt \) thin . $
我们将在 exercise~4.5 的解答中证明上式。 最后，将
$\( 2 r - 2 epsilon.alt \)$ 维和四维圈积分测度合并，得到 (3.184)
的右端。 解答见 第~5~章。
]
=== $D$ 维一圈振幅的最终表达式
<d-维一圈振幅的最终表达式>
我们现在已完成一圈分析。我们使用了一般被积函数参数化来证明 (3.130)
中所用的基，但现在已确定有理项与 $4 D$
切割遗漏的额外维度项之间的联系。因此我们可以给出有理项 $R$ 的显式公式：
#equnnum[$ A_n^(\( 1 \) \, \[ 4 - 2 epsilon.alt \]) \( 1 \, dots.h \, n \) = $]
#equnnum[$ sum_(1 lt.eq i_1 < i_2 < i_3 < i_4 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2 \| i_3 \| i_4) thin F_4^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \, p_(i_2 \, i_3 - 1) \, p_(i_3 \, i_4 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 < i_2 < i_3 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2 \| i_3) thin F_3^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \, p_(i_3 \, i_3 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 < i_2 lt.eq n) upright(i) thin c_(0 \; i_1 \| i_2) thin F_2^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1 \, i_2 - 1) \) \[ 1 \] $]
#equnnum[$ + sum_(1 lt.eq i_1 lt.eq n) upright(i) thin c_(0 \; i_1) thin F_1^(\[ 4 - 2 epsilon.alt \]) \( p_(i_1) \) \[ 1 \] $]
$ + R \( 1 \, dots.h \, n \) + cal(O) \( epsilon.alt \) thin \, $
#equnnum[$ R \( 1 \, dots.h \, n \) = - 1 / 6 sum_(1 lt.eq i_1 < i_2 < i_3 < i_4 lt.eq n) upright(i) thin c_(4 \; i_1 \| i_2 \| i_3 \| i_4) $]
#equnnum[$ - 1 / 2 sum_(1 lt.eq i_1 < i_2 < i_3 lt.eq n) upright(i) thin c_(7 \; i_1 \| i_2 \| i_3) $]
$ - 1 / 6 sum_(1 lt.eq i_1 < i_2 lt.eq n) (p_(i_1 \, i_2 - 1)^2 - m_(i_1)^2 - m_(i_2)^2) thin upright(i) thin c_(9 \; i_1 \| i_2) thin . $
我们还证明了积分基的系数可以通过广义幺正性切割，从树级振幅的乘积中提取，方法完全代数化。

#important-box([一圈振幅计算的自动化方法])[
上文给出的积分基的系数现在可以通过求解式~(3.140)、(3.155) 和 (3.163)
中的四重、三重和泡泡切割条件及其 $D$ 维等价式来提取。
标量圈积分的系数完全由四维在壳树振幅的因子化乘积决定。
这些系数可以通过求逆切割条件来数值确定，这一技术使得可以绕开大型中间表达式。
该方法对高多重度过程相对容易自动化，并已被用于高能对撞机上约五个末态粒子的精确唯象学研究~\[20,
21, 22, 23, 24, 25, 26, 27\]。
]
然而，仍有几个未了之事。除了我们没有证明导致有理项的积分结果这一事实外，我们也没有明确展示
$D$
维基系数如何由树级振幅提取。无论采用哪种方法，都必须使用四维以外的树振幅信息。数值上，这些信息可以通过对固定整数值的"自旋维度"
$d_(upright(s)) = eta_(#hide[$mu$] mu)^mu$
对分子代数使用递推关系来高效提取~\[28\]。另一方面，也可以使用高维中的显式旋量--螺旋度构造~\[29\]。
两种方法都完全一般，但四维振幅的惊人简洁性------由旋量--螺旋度形式揭示------将丧失。在一圈层面，还有一种可用的替代方法，其中我们可以利用圈被积函数的额外维度依赖等价于传播粒子质量移动这一事实。在第~3.6~节中，我们将描述直接计算四胶子振幅有理项所需的步骤，方法是使用四维中的树振幅，但内部标量粒子具有质量。

=== 直接提取方法
<直接提取方法>
让我们回到我们用来确定三角形被积函数系数的三重切割方程，(3.155)。我们没有给出该方程组的显式解，而是指出它可以被数值采样并求逆，以找到系数
$c_(i \; 1 \| 2 \| 3)$。在本节中，我们考虑一个解析解，它能够只提取积分后剩余的信息。该方法应用于四维可切割构造项，由
Forde~\[30\] 提出，并随后被扩展以包含有理项~\[31\]。

求解在壳条件 $D_i^2 = 0$ 需要给出 (3.150) 中 ISP
约束的解。这里的目标是找到在壳解的一个特定参数化，使我们能够提取不可约分子
$Delta_(1 \| 2 \| 3)$
中的未知系数。让我们从为物理环动量平方的在壳值引入一个简写开始，
$ cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)] = arrow(alpha) dot.op G dot.op arrow(alpha)^top #scale(x: 120%, y: 120%)[\|]_(D_i = 0) thin . $
条件 $cal(C)_(1 \| 2 \| 3) \( D_1 \) = 0$ 导致一族解：
$ 0 = cal(C)_(1 \| 2 \| 3) \( D_1 \) = cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] k_parallel^2 + \( k dot.op omega_1 \)^2 omega_1^2 + \( k dot.op omega_2 \)^2 omega_2^2 - m_1^2 #scale(x: 120%, y: 120%)[\)] thin . $
这族解可以用单个变量，$theta$，参数化为
$ cal(C)_(1 \| 2 \| 3) \( k dot.op omega_1 \) = sqrt(gamma) cos theta thin \, #h(2em) #h(2em) cal(C)_(1 \| 2 \| 3) \( k dot.op omega_2 \) = upright(i) sqrt(gamma) sin theta thin . $
引入一个类光复向量 $chi^mu$，用以写成 $omega_1 = chi + chi^dagger$ 和
$omega_2 = chi - chi^dagger$（$dagger$ 表示复共轭），我们得到
$ gamma = frac(m_1^2 - cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] k_parallel^2 #scale(x: 120%, y: 120%)[\)], 2 thin chi dot.op chi^dagger) thin . $
通过使用在圆上等分布的 $theta$ 值，可以高效地得到 $Delta_(1 \| 2 \| 3)$
系数的数值解，这与离散傅里叶投影方法~\[20, 32\] 有关。

#exer-box("3.8")[
#strong[投影出三角形系数]

将 (3.190) 中的正弦和余弦展开为指数形式，可以写成
$ Delta_(1 \| 2 \| 3) \( theta \) = sum_(k = - 3)^3 d_(k \; 1 \| 2 \| 3) thin upright(e)^(upright(i) k theta) thin \, $
其中 $d_(0 \; 1 \| 2 \| 3) = c_(0 \; 1 \| 2 \| 3)$。取 $theta$
的七个离散值
$ theta_k = frac(2 pi k, 7) thin \, #h(2em) k = - 3 \, dots.h \, 3 thin \, $
证明
$ d_(k \; 1 \| 2 \| 3) = 1 / 7 sum_(l = - 3)^3 upright(e)^(- upright(i) k theta_l) thin Delta_(1 \| 2 \| 3) \( theta_l \) thin . $
这种离散傅里叶投影很容易推广到更高秩的分子，请尝试将张量秩推广到四。解答见
第~5 章。
]
$c_(0 \; 1 \| 2 \| 3)$ 的解析解因 (3.155)
右端出现箱图项而变得复杂。如果从树图乘积中提取标量三角形系数时所用的
$theta$
值能使箱图扣除项尽可能简单，那将会很有用。有鉴于此，我们选择再次用一个单一的复参数
$t$ 来重新参数化我们的解，
$ t = sqrt(gamma) thin upright(e)^(upright(i) theta) thin . $
利用这一参数化，我们可以把 (3.155)
中指出的箱图扣除项改写为带有一个额外传播子的形式，
$ D_X = \( k - p_X \)^2 - m_X^2 thin \, $ 其中我们用符号
$p_X$ 表示流入该传播子的动量。这个箱图的虚假方向也可以用矢量 $chi$
简洁地写出，
$ omega = chi thin \( chi^dagger dot.op p_X \) - chi^dagger thin \( chi dot.op p_X \) thin . $
于是箱图扣除项可以写成
$ frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) = frac(cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \) #scale(x: 120%, y: 120%)[\)], cal(C)_(1 \| 2 \| 3) \( D_X \)) thin \, $
其中
$  & cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \) #scale(x: 120%, y: 120%)[\)] = c_(0 \; 1 \| 2 \| 3 \| X)\ & #h(2em) quad + c_(1 \; 1 \| 2 \| 3 \| X) #scale(x: 120%, y: 120%)[\[] cal(C)_(1 \| 2 \| 3) \( k dot.op omega_1 \) \( omega_1 dot.op omega \) + cal(C)_(1 \| 2 \| 3) \( k dot.op omega_2 \) \( omega_2 dot.op omega \) #scale(x: 120%, y: 120%)[\]] thin \,\ & cal(C)_(1 \| 2 \| 3) \( D_X \) = P_X^2 + m_1^2 - m_X^2 - 2 thin cal(C)_(1 \| 2 \| 3) \( k_parallel dot.op p_X \)\ & #h(2em) quad + cal(C)_(1 \| 2 \| 3) \( k dot.op omega_1 \) \( omega_1 dot.op p_X \) + cal(C)_(1 \| 2 \| 3) \( k dot.op omega_2 \) \( omega_2 dot.op p_X \) thin \, $
这里我们使用了 (3.148) 中关于圈动量的三角形参数化。 回忆
$omega_1 = chi + chi^dagger$ 和
$omega_2 = chi - chi^dagger$，我们可以写出
$omega_1 dot.op omega = - \( chi dot.op chi^dagger \) \( omega_2 dot.op p_X \)$
和
$omega_2 dot.op omega = - \( chi dot.op chi^dagger \) \( omega_1 dot.op p_X \)$，因此
$  & cal(C)_(1 \| 2 \| 3) #scale(x: 120%, y: 120%)[\(] Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \) #scale(x: 120%, y: 120%)[\)] = c_(0 \; 1 \| 2 \| 3 \| X)\ & - \( chi dot.op chi^dagger \) thin c_(1 \; 1 \| 2 \| 3 \| X) #scale(x: 120%, y: 120%)[\[] cal(C)_(1 \| 2 \| 3) \( k dot.op omega_1 \) \( omega_2 dot.op p_X \) + cal(C)_(1 \| 2 \| 3) \( k dot.op omega_2 \) \( omega_1 dot.op p_X \) #scale(x: 120%, y: 120%)[\]] thin . $
现在我们使用 $t$ 中的参数化代入 $k dot.op omega_i$，
$ cal(C)_(1 \| 2 \| 3) \( k dot.op omega_1 \) = 1 / 2 (t + gamma / t) thin \, quad #h(2em) cal(C)_(1 \| 2 \| 3) \( k dot.op omega_2 \) = 1 / 2 (t - gamma / t) thin \, $
并观察到
$  & frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) arrow.r^(t arrow.r oo) - \( chi dot.op chi^dagger \) thin c_(1 \; 1 \| 2 \| 3 \| X) thin \,\ & frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X) #scale(x: 240%, y: 240%)[\|]_(D_i = 0) arrow.r^(t arrow.r 0) + \( chi dot.op chi^dagger \) thin c_(1 \; 1 \| 2 \| 3 \| X) thin . $
因此，在圈动量的两个极端值之间，盒子减除项之和相互抵消。在相同极限下，三角形的不可约分子变为
$t$ 的简单多项式：
$ Delta_(1 \| 2 \| 3) arrow.r^(t arrow.r oo) c_(0 \; 1 \| 2 \| 3) + t thin c_(1 \; 1 \| 2 \| 3) + dots.h.c thin \, $
$ Delta_(1 \| 2 \| 3) arrow.r^(t arrow.r 0) c_(0 \; 1 \| 2 \| 3) + 1 / t c_(2 \; 1 \| 2 \| 3) + dots.h.c thin . $
为与文献保持一致，我们定义一个运算来提取无穷远处洛朗多项式的各分量，记为
$upright(I n f)$。$upright(I n f)$ 运算保留有理函数 $f \( x \)$ 中在
$x arrow.r oo$ 极限下不消失的所有项，
$ upright(I n f)_x \[ f \( x \) \] = sum_(i = 0)^m c_i thin x^i thin \, $
其中 $c_i$ 是某些数值。由于我们考虑的是散射振幅的被积函数，最大指数 $m$
总是有限的。级数中第 $i^(upright(t h))$ 项的系数记为
$upright(I n f)_x \[ f \( x \) \]_(x^i)$。因此我们可以写出
$ upright(I n f)_t [Delta_(1 \| 2 \| 3)]_(t^0) = upright(I n f)_(1 \/ t) [Delta_(1 \| 2 \| 3)]_(t^0) = c_(0 \; 1 \| 2 \| 3) thin . $
由 (3.202) 可知，盒子减除项在求和中相互抵消，
$ upright(I n f)_t [frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X) #scale(x: 240%, y: 240%)[\|]_(D_i = 0)]_(t^0) + upright(I n f)_(1 \/ t) [frac(Delta_(1 \| 2 \| 3 \| X) \( k dot.op omega \), D_X) #scale(x: 240%, y: 240%)[\|]_(D_i = 0)]_(t^0) = 0 thin . $
因此，标量三角形的系数可以直接从在壳树的乘积中提取，即
$ c_(0 \; 1 \| 2 \| 3) = - 1 / 2 {upright(I n f)_t [(I^(\( 1 \)) product_(i = 1)^3 D_i) #scale(x: 240%, y: 240%)[\|]_(D_i = 0)]_(t^0) + upright(I n f)_(1 \/ t) [(I^(\( 1 \)) product_(i = 1)^3 D_i) #scale(x: 240%, y: 240%)[\|]_(D_i = 0)]_(t^0)} thin . $
显然有从此时出发的路径，因为我们可以应用同样的方法对双重切割提取气泡系数。然而，这一分析并不那么顺畅，因为正如上文所述，尽管盒子减项会抵消，但一些三角形减项仍然存在。

完成该分析需要几个步骤：1) 我们必须为在壳循环动量找到一个合适的基，2)
我们必须为虚假矢量找到一个合适的基，3)
我们必须将场在壳、在壳循环动量代入双重切割方程两侧（3.163）并展开。

我们考虑一个动量$P$的气泡构型。为了避免过多下标，我们稍微调整一下记号，专注于一个通用的三角形减项，该减项以动量$P$、$Q$和$R$标记，满足$P = - Q - R$。因此，双重切割的记号表示为$cal(C)_(P \| Q R)$。由于物理空间只有一维，我们在扩展循环动量空间时缺少一个额外的方向。这迫使我们引入一个任意的光锥方向$n^mu$，使得
$ P^(flat \, mu) = P - frac(S, 2 thin P dot.op n) thin n^mu thin \, $
其中$P^2 = S$，构成一个第二级质量为零的方向，我们可以用它来构造循环动量的基，
$ k^mu = alpha_1 thin P^(flat \, mu) + alpha_2 thin n^mu + alpha_3 thin 1 / 2 chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) + alpha_4 thin 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin . $
这里的$Phi_(upright(b u b))$是一个任意因子，用于确保系数$alpha_i$不受旋量相影响。我们可以使用另一个线性独立的动量，比如$X$，给出显式表达式，即$Phi_(upright(b u b)) = chevron.l n \| X \| P^flat \]$，与我们在(3.105)中的做法相同。不过，任意因子$Phi_(upright(b u b))$最终会从结果中抵消，因此我们将其保留为符号形式。
在壳约束$k^2 = m_1^2$和$2 thin k dot.op P = S + m_1^2 - m_2^2 = hat(S)$对应具有两参数族的解。我们用参数$t$和$y$来参数化该族解，即
$ alpha_1 & = y thin \, #h(2em) quad & alpha_2 & = frac(hat(S) - S thin y, 2 thin n dot.op P) thin \,\ alpha_3 & = t thin \, & alpha_4 & = frac(y thin \( hat(S) - S thin y \) - m_1^2, 2 thin t thin \( n dot.op P \)) thin . $
我们可以用相同的基来表示虚假矢量，
$ omega_(1 \, upright(b u b))^mu = 1 / 2 chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) + 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin \, $
$ omega_(2 \, upright(b u b))^mu = 1 / 2 chevron.l P^flat \| gamma^mu \| n \] thin Phi_(upright(b u b)) - 1 / 2 chevron.l n \| gamma^mu \| P^flat \] thin Phi_(upright(b u b))^(- 1) thin \, $
$ omega_(3 \, upright(b u b))^mu = P^(flat \, mu) - frac(S, 2 thin P dot.op n) thin n^mu thin \, $
其中，同样地，相因子$Phi_(upright(b u b))$确保了所有求和项都不含旋量相位。
接下来，我们计算虚假ISP，
$ cal(C)_(P \| Q R) \( k dot.op omega_(1 \, upright(b u b)) \) = - P dot.op n (t + frac(y thin \( hat(S) - S thin y \) - m_1^2, 2 thin t thin \( P dot.op n \))) thin \, $
$ cal(C)_(P \| Q R) \( k dot.op omega_(2 \, upright(b u b)) \) = - P dot.op n (- t + frac(y thin \( hat(S) - S thin y \) - m_1^2, 2 thin t thin \( P dot.op n \))) thin \, $
$ cal(C)_(P \| Q R) \( k dot.op omega_(3 \, upright(b u b)) \) = 1 / 2 (hat(S) - 2 thin S thin y) thin \, $
并将其代入(3.163)的左侧，结果是一个关于$y$和$t$的洛朗多项式。注意，任意相因子$Phi_(upright(b u b))$在ISP中会抵消。随后可以证明，可以直接提取标量气泡系数，方法为
$ c_(0 \; P \| Q R) = Delta_(P \| Q R) #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^0) + frac(hat(S), 2 thin S) thin Delta_(P \| Q R) #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^1) + 1 / 3 (hat(S)^2 / S^2 - m_1^2 / S) Delta_(P \| Q R) #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^2) thin . $
为了完成气泡提取公式，我们还需要在相同的在壳解下计算(3.163)的右侧，因此我们需要找到盒子系数和三角形系数对虚假矢量的表示形式。每个三角形减项会额外依赖一个动量，比如$Q$，而每个盒子有两个动量$Q$和$R$。对于$Q$和$R$均具有质量的情况（$Q^2 = T \, R^2 = U$），我们需要构造更多的光锥投影，以扩展虚假空间。一种方便的方法是考虑$P^mu$和$Q^mu$的线性组合，
$ caron(P)^mu = frac(gamma thin \( gamma thin P^mu - S thin Q^mu \), gamma^2 - S thin T) thin \, #h(2em) quad caron(Q)^mu = frac(gamma thin \( gamma thin Q^mu - T thin P^mu \), gamma^2 - S thin T) thin . $
要求$caron(P)^mu$和$caron(Q)^mu$为光锥，会给出两个可能的投影：$gamma_plus.minus = P dot.op Q plus.minus sqrt(\( P dot.op Q \)^2 - S thin T)$。平方根内的表达式等于（负的）Gram行列式$upright(d e t) thin G \( P \, Q \)$（见(3.131)）。虚假矢量则很容易写出：
$ omega_(1 \, upright(t r i))^mu = 1 / 2 chevron.l caron(P) \| gamma^mu \| caron(Q) \] thin Phi_(upright(t r i)) + 1 / 2 chevron.l caron(Q) \| gamma^mu \| caron(P) \] thin Phi_(upright(t r i))^(- 1) thin \, $
$ omega_(2 \, upright(t r i))^mu = 1 / 2 chevron.l caron(P) \| gamma^mu \| caron(Q) \] thin Phi_(upright(t r i)) - 1 / 2 chevron.l caron(Q) \| gamma^mu \| caron(P) \] thin Phi_(upright(t r i))^(- 1) thin \, $
$ omega_(upright(b o x))^mu = 1 / 2 chevron.l caron(P) \| gamma^mu \| caron(Q) \] chevron.l caron(Q) \| R \| caron(P) \] - 1 / 2 chevron.l caron(Q) \| gamma^mu \| caron(P) \] chevron.l caron(P) \| R \| caron(Q) \] thin . $
与上文类似，$Phi_(upright(t r i))$是一个任意因子，用于使三角形虚假矢量不含旋量相位。例如，可以写出$Phi_(upright(t r i)) = chevron.l caron(Q) \| X \| caron(P) \]$，其中$X$是与$Q$和$P$线性独立的任意动量。而在$omega_(upright(b o x))^mu$中，相因子是显式的，其取值使得$omega_(upright(b o x))^mu$与$R^mu$正交。
正如我们在三角形系数中看到的，其思路是考虑被积函数在循环动量取大值时的情况，此时未被切割的传播子尽可能多地抑制了贡献。为了简洁写出该过程，我们引入一个运算$cal(P)$，其作用于$y$和$t$的函数，结果为
$ cal(P) #scale(x: 120%, y: 120%)[\(] f \( y \, t \) #scale(x: 120%, y: 120%)[\)] = f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^0) + frac(hat(S), 2 thin S) f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^1) + 1 / 3 (hat(S)^2 / S^2 - m_1^2 / S) f #scale(x: 120%, y: 120%)[\|]_(t^0 \, y^2) thin \, $
并将其与$y \, t arrow.r oo$的极限相结合。从(3.218)中可以看出，$cal(P) #scale(x: 120%, y: 120%)[\(] Delta_(1 \| 2) \( y \, t \) #scale(x: 120%, y: 120%)[\)] = c_(0 \; 1 \| 2)$。从(3.163)的右侧第一个部分，可以通过两个树级振幅的乘积提取出来，即
$ cal(P) upright(I n f)_y upright(I n f)_t #scale(x: 240%, y: 240%)[\[] I^(\( 1 \)) #scale(x: 120%, y: 120%)[\(] k \( y \, t \) #scale(x: 120%, y: 120%)[\)] product_(i = 1)^2 D_i thin #scale(x: 180%, y: 180%)[\|]_(D_1 = D_2 = 0) #scale(x: 240%, y: 240%)[\]] thin . $
利用上述在壳循环动量和盒子虚假矢量的定义，可以证明在$y \, t arrow.r oo$的极限下，盒子减项会消失。三角形减项并不会消失，但很容易得到用三角形虚假系数$c_(i \| 1 \| 2 \| Q)$表示的显式解。尽管提取相关贡献的过程较为简单，但结果并不十分紧凑，尤其是在高张量秩系数的情况下。因此，我们在此仅给出到秩一系数为止的结果：
$  & cal(P) upright(I n f)_y upright(I n f)_t #scale(x: 240%, y: 240%)[\[] frac(Delta_(P \| Q \| R) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \), - \( k - P - Q \)^2 + m_3^2) thin #scale(x: 240%, y: 240%)[\|]_(D_1 = D_2 = 0) #scale(x: 240%, y: 240%)[\]]\ & #h(1em) = \( c_(1 \; P \| Q \| R) + c_(2 \; P \| Q \| R) \) frac(chevron.l P^flat caron(P) chevron.r \[ caron(Q) n \] thin Phi_(upright(t r i)), 2 thin chevron.l P^flat \| Q \| n \])\ & #h(1em) #hide[$ = $] + \( c_(1 \; P \| Q \| R) - c_(2 \; P \| Q \| R) \) frac(chevron.l P^flat caron(Q) chevron.r \[ caron(P) n \] thin Phi_(upright(t r i))^(- 1), 2 thin chevron.l P^flat \| Q \| n \]) + dots.h $
双重切割减项与三角形减项的叠加，给出了气泡系数的一般公式，其中我们需要记住对三角形减项的两种投影进行平均：
$ c_(0 \; P \| Q R) & = cal(P) upright(I n f)_y upright(I n f)_t #scale(x: 240%, y: 240%)[\[] I^(\( 1 \)) #scale(x: 120%, y: 120%)[\(] k \( y \, t \) #scale(x: 120%, y: 120%)[\)] product_(i = 1)^2 D_i #scale(x: 240%, y: 240%)[\]]\ & #hide[$= $] - 1 / 2 sum_Q sum_(gamma = gamma_plus.minus) cal(P) upright(I n f)_y upright(I n f)_t #scale(x: 240%, y: 240%)[\[] frac(Delta_(1 \| 2 \| Q) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \), - \( k - P - Q \)^2 + m_3^2) #scale(x: 240%, y: 240%)[\]] thin . $
该公式的实际应用需要一定的练习，因为需要很多旋量恒等式来化简各种投影动量。


#exer-box("3.9")[
#strong[秩一三角形约化的直接提取]

为了验证上述分析，有必要考虑一个简单例子，
$ F_3^(\[ D \]) \( P \, Q \) \[ k dot.op Z \] = integral_k frac(k dot.op Z, #scale(x: 120%, y: 120%)[\[] - k^2 + m_1^2 #scale(x: 120%, y: 120%)[\]] #scale(x: 120%, y: 120%)[\[] - \( k - P \)^2 + m_2^2 #scale(x: 120%, y: 120%)[\]] #scale(x: 120%, y: 120%)[\[] - \( k - P - Q \)^2 + m_3^2 #scale(x: 120%, y: 120%)[\]]) thin \, $
其中 $Z^mu$ 是任意动量，$P^2 = S$ 且 $Q^2 = T$。我们记第三个动量
$R = - P - Q$。
#block[
#set enum(numbering: "a)", start: 1)
+ 用 Passarino-Veltman 方法证明 $P$ 道的气泡系数，即
  $F_2^(\[ D \]) \( P \) \[ 1 \]$ 的系数，由下式给出
  $ c_(0 \; P \| Q R) = frac(\( P dot.op Q \) \( P dot.op Z \) - S thin \( Q dot.op Z \), 2 thin #scale(x: 120%, y: 120%)[\(] \( P dot.op Q \)^2 - S thin T #scale(x: 120%, y: 120%)[\)]) thin . $

+ 要用直接提取方法得到相同结果，建议使用计算机代数系统。我们给出中间步骤，引导你完成该过程。
  首先，计算三重切割系数：
  $ c_(1 \; P \| Q \| R) = - frac(Z dot.op omega_(1 \, upright(t r i)), 2 thin caron(P) dot.op caron(Q)) thin \, #h(2em) quad c_(2 \; P \| Q \| R) = frac(Z dot.op omega_(2 \, upright(t r i)), 2 thin caron(P) dot.op caron(Q)) thin . $
  高秩系数为零，且 $c_(0 \; P \| Q \| R)$ 对我们的目的无关。
  然后计算气泡的双重切割部分，
  $ cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q) (frac(k dot.op Z, - \( k - P - Q \)^2 + m_3^2))] = 1 / 2 frac(chevron.l P^flat \| Z \| n \], chevron.l P^flat \| Q \| n \]) thin \, $
  最后将三角形减除项组合起来，
  $ cal(P) upright(I n f)_y upright(I n f)_t [cal(C)_(P \| Q) (frac(Delta_(P \| Q \| R) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \), - \( k - P - Q \)^2 + m_3^2))] = - frac(chevron.l P^flat \| caron(P) Z caron(Q) \| n \] + \( caron(P) arrow.l.r caron(Q) \), 4 thin \( caron(P) dot.op caron(Q) \) thin chevron.l P^flat \| Q \| n \]) thin \, $
  经过对两个投影求和后给出
  $ 1 / 2 sum_(gamma = gamma_plus.minus) cal(P) upright(I n f)_y upright(I n f)_t & [cal(C)_(P \| Q) (frac(Delta_(P \| Q \| R) \( k dot.op omega_(1 \, upright(t r i)) \, k dot.op omega_(2 \, upright(t r i)) \), - \( k - P - Q \)^2 + m_3^2))]\ & = - frac(\( P dot.op Q \) \( P dot.op Z \) - S thin \( Q dot.op Z \), 2 thin #scale(x: 120%, y: 120%)[\(] \( P dot.op Q \)^2 - S thin T #scale(x: 120%, y: 120%)[\)]) + 1 / 2 frac(chevron.l P^flat \| Z \| n \], chevron.l P^flat \| Q \| n \]) thin . $
  现在很容易验证，将双重切割与三角形减除按 (3.226)
  中的方式组合起来，即可恢复 Passarino-Veltman 结果。
]

求解见 第5章 以及 `Mathematica` 笔记本
#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/")[`Ex3.9_DirectExtraction.wl`]~\[40\].
]
将该方法推广到 $D$
维切割和有理项是直接的，因为我们可以先在传播子中包含质量移动
$m_i^2 arrow.r m_i^2 - mu_11$ 来进行四维分析，然后取 $mu_11 arrow.r oo$
极限以直接探测有理项。对这一技术的显式演示是本章的最后任务。

== 项目：四胶子振幅的有理项
<项目四胶子振幅的有理项>
我们希望完成四胶子相邻螺旋度 MHV
振幅的计算，这在本章中已部分完成。这要求我们确定有理项，而我们将遵循的完整计算需要大量代数来对被积函数中
$D$
维单项式进行直接提取。在这种情况下，其他方法也同样有效，例如通过要求共线极限中的普适因子化来固定不确定性，或仅仅自动化费曼图计算，因为四点无质量运动学相对简单。在本节中，我们将概述必要的步骤，并将代数留作对有兴趣读者的延伸练习或计算机代数项目。

我们首先观察到，内部胶子线的额外维度分量与使用质量为 $mu^2 = mu_11$
的有质量内部标量所得到的相同。切割中所需的树级螺旋度振幅可以用第~2~章中描述的方法轻松推导。一个轻微的微妙之处是，两个标量场（$S$）和一个胶子的三点振幅依赖于任意参考方向，我们在本节中将其称为
$xi$。我们需要的结果给出在式~(2.72) 和~(2.73)
中，为方便起见在此重复（将耦合设为 $1$）：
$ A_3^(\( 0 \)) \( 1_S \, 2_g^(+) \, 3_S \; xi \) = upright(i) frac(chevron.l xi \| 3 \| 2 \], chevron.l xi 2 chevron.r) thin \, $
$ A_3^(\( 0 \)) \( 1_S \, 2_g^(-) \, 3_S \; xi \) = upright(i) frac(chevron.l 2 \| 3 \| xi \], \[ 2 xi \]) thin . $
在切割中使用这些振幅的乘积时，可以对参考矢量做方便的选择以简化旋量代数。两个独立的四点振幅由给出的
BCFW 递推 (2.82) 和练习~2.6 得到：
$ A_4^(\( 0 \)) \( 1_S \, 2_g^(+) \, 3_g^(+) \, 4_S \) = upright(i) frac(mu^2 \[ 2 3 \], chevron.l 2 3 chevron.r chevron.l 2 \| 1 \| 2 \]) thin \, $
$ A_4^(\( 0 \)) \( 1_S \, 2_g^(-) \, 3_g^(+) \, 4_S \) = upright(i) frac(chevron.l 2 \| 1 \| 3 \]^2, s_23 chevron.l 2 \| 1 \| 2 \]) thin . $
在进行 MHV
振幅的完整计算之前，最简单的情形是全加号螺旋度振幅，它在树级为零。由于额外对称性，该螺旋度扇区比其他带单个负号螺旋度的树级为零振幅还要简单。作为热身练习，我们可以进行四重切割
$1 \| 2 \| 3 \| 4$。选择以动量 $p_1$ 和 $p_4$ 为基的旋量基，
$ k^mu = arrow(alpha) dot.op arrow(v)^mu thin \, $
$ arrow(v)^mu = {p_1^mu \, p_4^mu \, 1 / 2 chevron.l 1 \| gamma^mu \| 4 \] \, 1 / 2 chevron.l 4 \| gamma^mu \| 1 \]} thin \, $
其中
$arrow(alpha) = { alpha_1 \, alpha_2 \, alpha_3 \, alpha_4 }$，给出两个在壳解
$k_plus.minus^mu$，其中
$ arrow(alpha)_plus.minus = {0 \, 0 \, frac(\[ 1 2 \], \[ 4 2 \]) X_plus.minus \, frac(chevron.l 1 2 chevron.r, chevron.l 4 2 chevron.r) X_minus.plus} thin \, $
$ X_plus.minus = 1 / 2 (1 plus.minus sqrt(1 - frac(4 thin mu^2 thin s_13, s_12 thin s_23))) thin . $
树级振幅的乘积现在可按如下方式求值：
#equnnum[$ 2 thin upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k \)_S \, 1_g^(+) \, \( k - p_1 \)_S \; p_2 #scale(x: 180%, y: 180%)[\)] thin upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_1 \)_S \, 2_g^(+) \, \( k - p_12 \)_S \; p_1 #scale(x: 180%, y: 180%)[\)] $]
#equnnum[$ #h(2em) times upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_12 \)_S \, 3_g^(+) \, \( k + p_4 \)_S \; p_4 #scale(x: 180%, y: 180%)[\)] thin upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k - p_4 \)_S \, 4_g^(+) \, k_S \; p_3 #scale(x: 180%, y: 180%)[\)] #scale(x: 180%, y: 180%)[\|]_(k = k_plus.minus) $]
#equnnum[$ #h(7em) = 2 thin frac(chevron.l 2 \| k \| 1 \], chevron.l 2 1 chevron.r) frac(chevron.l 1 \| k \| 2 \], chevron.l 1 2 chevron.r) frac(chevron.l 4 \| k \| 3 \], chevron.l 4 3 chevron.r) frac(chevron.l 3 \| k \| 4 \], chevron.l 3 4 chevron.r) #scale(x: 240%, y: 240%)[\|]_(k = k_plus.minus) $]
#equnnum[$ #h(7em) = 2 thin alpha_3^2 alpha_4^2 thin frac(\[ 1 2 \] \[ 3 4 \] s_23^2, chevron.l 1 2 chevron.r chevron.l 3 4 chevron.r) #scale(x: 240%, y: 240%)[\|]_(arrow(alpha) = arrow(alpha)_plus.minus) $]
#equnnum[$ #h(7em) = 2 thin frac(mu^4 s_12 s_34, chevron.l 1 2 chevron.r^2 chevron.l 3 4 chevron.r^2) $]
$ #h(7em) = - 2 thin frac(mu^4 s_12 s_23, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin . $
必须包含整体因子
$2$，以匹配复标量自由度与胶子极化求和的额外维度分量。一般而言，我们应对两个在壳解取平均，但在此情形下，两者给出相同的简单结果，且该结果只包含
$Delta_(1 \| 2 \| 3 \| 4)$
中五个可能的不可约分子单项式之一。由此可直接读出贡献到有理项的 $mu^4$
项的系数，
$ c_(4 \; 1 \| 2 \| 3 \| 4) \( 1^(+) \, 2^(+) \, 3^(+) \, 4^(+) \) = - 2 thin frac(s_12 s_23, chevron.l 1 2 chevron.r chevron.l 2 3 chevron.r chevron.l 3 4 chevron.r chevron.l 4 1 chevron.r) thin . $
对其他螺旋度构型的四重切割，使用相同的在壳圈动量解可以很容易计算。具体地，对于相邻
MHV 构型，可得到，
$ c_(4 \; 1 \| 2 \| 3 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = - 2 #scale(x: 120%, y: 120%)[\(] - upright(i) A_4^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] s_23 / s_12 thin \, $
注意，对于高多重度振幅，会出现额外的未切割传播子，其分母中带有非平凡的
$mu^2$ 依赖。在提取 $mu^4$ 项之前，还需要额外取极限 $mu arrow.r oo$。
全正螺旋度构型的对称性导致了一些显著且出乎意料的抵消，使得四重切割贡献实际上确定了完整振幅。其他振幅则需要更多工作。共有四个独立的三角形贡献：$1 \| 2 \| 34 \, 1 \| 23 \| 4 \, 12 \| 3 \| 4$
和 $2 \| 3 \| 41$。每个对有理项都有一个可能的贡献；以 $1 \| 2 \| 34$
构型为例，其表达式为
$  & c_(7 \; 1 \| 2 \| 3) \( 1 \, 2 \, 3 \, 4 \) = upright(I n f)_(mu^2) upright(I n f)_t #scale(x: 240%, y: 240%)[\[] - 2 thin upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k \)_S \, 1_g \, \( k - p_1 \)_S \; p_2 #scale(x: 180%, y: 180%)[\)]\ & #h(0em) times upright(i) thin A_3^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_1 \)_S \, 2_g \, \( k - p_12 \)_S \; p_1 #scale(x: 180%, y: 180%)[\)] thin upright(i) thin A_4^(\( 0 \)) #scale(x: 180%, y: 180%)[\(] \( - k + p_12 \)_S \, 3_g \, 4_g \, k_S #scale(x: 180%, y: 180%)[\)] #scale(x: 240%, y: 240%)[\]]_(t^0 \, mu^2) thin \, $
其他置换也有类似的公式。相邻 MHV 振幅的最终结果为
$ c_(7 \; 1 \| 2 \| 34) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 0 thin \, $
$ c_(7 \; 1 \| 23 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 0 thin \, $
$ c_(7 \; 12 \| 3 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 0 thin \, $
$ c_(7 \; 2 \| 3 \| 41) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 0 thin . $
最后，我们转向气泡贡献，其有两种构型：$12 \| 34$ 和
$23 \| 41$。有理项的相关系数为
$  & c_(9 \; 12 \| 34) \( 1 \, 2 \, 3 \, 4 \) = cal(P) upright(I n f)_(mu^2) upright(I n f)_y upright(I n f)_t #scale(x: 300%, y: 300%)[\[] - frac(Delta_(1 \| 2 \| 34), - \( k - p_1 \)^2 + mu^2) - frac(Delta_(12 \| 3 \| 4), - \( k + p_4 \)^2 + mu^2)\ & #h(2em) + 2 thin upright(i) thin A_4^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] \( - k \)_S \, 1_g \, 2_g \, \( k - p_12 \)_S #scale(x: 120%, y: 120%)[\)] thin upright(i) thin A_4^(\( 0 \)) #scale(x: 120%, y: 120%)[\(] \( - k + p_12 \)_S \, 3_g \, 4_g \, k_S #scale(x: 120%, y: 120%)[\)] #scale(x: 300%, y: 300%)[\]] thin \, $
$23 \| 41$ 的情况同理。用于构造双切割圈动量基底的参考矢量 $n^mu$
可以选取以简化代数。若对 $12 \| 34$ 切割选择 $p_2^mu$，则标记为
$1^(upright(s t))$ 的三角形减除将给出零。此外，由于三角形贡献
$12 \| 3 \| 4$ 的外腿 $3$ 和 $4$ 无质量，在类光投影中，$gamma$
只有一个可能取值。相邻 MHV 振幅的最终结果简洁而紧凑：
$ c_(9 \; 12 \| 34) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = 0 thin \, $
$ c_(9 \; 23 \| 41) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = - 2 #scale(x: 120%, y: 120%)[\(] - upright(i) thin A_4^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) #scale(x: 120%, y: 120%)[\)] frac(2 thin s_12 - 3 thin s_23, 3 thin s_12 s_23) thin . $
现在，我们终于可以组装完整振幅了。结合计算至
$cal(O) #scale(x: 120%, y: 120%)[\(] epsilon.alt^0 #scale(x: 120%, y: 120%)[\)]$
的积分值，我们有
#equnnum[$ R \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = - 1 / 6 upright(i) thin c_(4 \; 1 \| 2 \| 3 \| 4) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) - s_23 / 6 upright(i) thin c_(9 \; 23 \| 41) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) $]
$ = 2 / 9 thin A_4^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) thin . $
与 (3.129)
中的可由切割构造的项结合后，剩下的唯一任务是计算基底积分，这恰好引出了下一章的主题。恢复正确的前因子后，我们的最终结果为
$  & A_4^(\( 1 \) \, \[ 4 - 2 epsilon.alt \]) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \) = frac(alpha_(upright(Y M)) thin mu_(upright(R))^(2 epsilon.alt), \( 4 pi \)^(2 - epsilon.alt)) thin A^(\( 0 \)) \( 1^(-) \, 2^(-) \, 3^(+) \, 4^(+) \)\ & #h(0em) times #scale(x: 240%, y: 240%)[\[] - s_12 s_23 F_4^(\[ 4 - 2 epsilon.alt \]) \( p_1 \, p_2 \, p_3 \) \[ 1 \] - 11 / 3 F_2^(\[ 4 - 2 epsilon.alt \]) \( p_23 \) \[ 1 \] + 2 / 9 #scale(x: 240%, y: 240%)[\]] + cal(O) \( epsilon.alt \) thin . $
这一结果，连同其他独立的螺旋度构型和部分子通道，均可在以下参考文献中找到~\[33,
34\]。 

== 展望：外运动学的有理表示
<展望外运动学的有理表示>
完成本节中的练习后，可以清楚地看到，在旋量--螺旋度形式下进行解析计算存在局限性，尤其是在笔算的情况下。计算机代数系统一直是这一领域研究不可或缺的工具，我们可以设想设计新的系统，以缓解当前最先进计算中的瓶颈。我们在研究中遇到的最大缺陷是表示的冗余，这源于缺乏显式的动量守恒和
Schouten
恒等式。在大量进行旋量--螺旋度操作时，这一缺陷会迅速成为困扰。最近的一个想法（或许是在考虑显式振幅对称性的其他动机下提出的），即。由
Hodges~\[35\]引入，这类对象与 Penrose
的扭量形式不同，处理的是#emph[对偶共形不变性]，而非通常的共形不变性。我们在此不会尝试对这一形式做全面综述，但会解释那些入门级概念，这些概念能够导向非常实用的振幅计算方法。近期的一项重要发展是将有理运动学参数化与有限（素）域上的模运算相结合。该技术允许通过模一个大素数进行多次数值求值，从而获得积分或积分被积函数基中系数的完全解析表达式。对该方法的完整描述超出了本讲义的范围，但我们鼓励读者阅读一些近期文献并参考相关实现~\[36,
37\]。

旋量--螺旋度形式使任意无质量动量的在壳条件变得显式。一种方便的思路是将
$n$ 粒子系统的动量守恒变得显式，方法是引入#emph[对偶动量变量]
$y_i$，使其满足 $ p_i^mu := y_(i + 1)^mu - y_i^mu thin \, $ 其中
$y_(n + 1) = y_1$。容易验证，在这种参数化下，$sum_(i = 1)^n p_i = 0$。随后可以利用对偶动量构造一个正螺旋度旋量
$mu_i$，即 $ \| mu_i \] := cancel(y_i) \| i chevron.r thin . $
由于我们可以用两个独立正螺旋度旋量的基来张成任意正螺旋度旋量
$\| i \]$，例如 $\| mu_i \]$ 和 $\| mu_(i + 1) \]$，因此可以写出
$ \| i \] = alpha_i thin \| mu_i \] + beta_i thin \| mu_(i + 1) \] thin . $
通过投影消去系数，并利用对偶动量的性质，可以证明
$ \| i \] = frac(chevron.l i i + 1 chevron.r thin \| mu_(i - 1) \] + chevron.l i + 1 i - 1 chevron.r thin \| mu_i \] + chevron.l i - 1 i chevron.r thin \| mu_(i + 1) \], chevron.l i - 1 i chevron.r chevron.l i i + 1 chevron.r) thin . $
由此可以体会这一形式法的威力：对于 $\| i chevron.r$ 和 $\| mu_i \]$ 中
$4 times n$
个分量任意的随机参数化，动量守恒和在壳性质都将变得显式。$Z_i = \( \| i chevron.r \, \| mu_i \] \)^top$
被称为动量扭量，由 $n$
个动量扭量组成的系统在庞加莱群作用下对称，这意味着只有 $3 n - 10$
个分量是独立的。有关这一主题的进一步阅读，参见~\[38\]。

 

#exer-box("3.10")[
#strong[动量-扭量参数化]

考虑无质量 $2 arrow.r 2$ 散射过程的运动学。在动量-扭量形式中，它由一个
$4 times 4$ 矩阵
$Z = #scale(x: 120%, y: 120%)[\(] Z_1 thin Z_2 thin Z_3 thin Z_4 #scale(x: 120%, y: 120%)[\)]$
描述，该矩阵由动量扭量 $Z_i = \( \| i chevron.r \, \| mu_i \] \)^top$
构成。得益于庞加莱对称性，$Z$ 只有 $3 times 4 - 10 = 2$ 个独立分量。
为了得到用最少独立变量参数化
$Z$，需要使用完整的庞加莱群。具体来说，利用小群不变性
$\( lambda_i \, tilde(lambda)_i \) equiv \( upright(e)^(upright(i) phi_i) lambda_i \, upright(e)^(- upright(i) phi_i) tilde(lambda)_i \)$，通过选择显式相位
$phi_i$
来固定部分分量。结果，表达式的螺旋度标度被掩盖了。这并非问题，因为我们总是可以将所有量除以任意相位因子，并采用与相位无关的比值所用的动量-扭量参数化。对于四点情形，可以在两个独立变量
$x$ 和 $y$ 下选择一个最小参数化，如下式：
$ Z = mat(delim: "(", 1, 0, 1 / y, - y; 0, 1, 1, 1; 0, 0, - x / y, 0; 0, 0, 0, x; #none) thin . $
利用该参数化，计算
#block[
#set enum(numbering: "a)", start: 1)
+ 正螺旋度旋量 $tilde(lambda)_i$，

+ 四动量 $p_i^mu$ 的分量，

+ 不变量 $s_(i j)$ 以及旋量积 $chevron.l i j chevron.r$、$\[ i j \]$，
]

并以自由参数 $x$ 和 $y$ 表示。在怎样的 $x$ 和 $y$
取值下，我们可以恢复通常的 $2 arrow.r 2$
相空间参数化，用能量和角度表示？ 在四粒子情形下，MHV 和
$overline(upright("MHV"))$ 螺旋度构型重合。
使用旋量--螺旋度形式和上述动量-扭量参数化，证明在 $n = 4$
时，与方程~(1.191)和~(1.192)对应的 MHV 和 $overline(upright("MHV"))$
Parke-Taylor 公式是等价的。 关于解答，参见 第~5 章。
]

== 展望：多圈振幅方法
<展望多圈振幅方法>
本章概述的纯代数方法极其强大，并推动了全自动数值程序的发展~\[20, 21, 22,
23, 24, 25, 26, 27\]。然而，越来越多的可观测量需要更精确的微扰预言。

这里介绍的许多技术都能以直接的方式推广到更高圈的情形。然而，在识别合适的积分函数基时，出现了一个新的特征，带来了实质性的额外挑战。被积函数约化程序已被推广到多圈情形，并在两圈和三圈的振幅（或振幅的部分）上得到了一些显式结果。由于不可约标量积的数量更大，需要额外的技术将振幅约化到圈积分的基上。尽管如此，被积函数原则上仍可通过遵循单圈方法，由树级振幅的乘积构造出来。

#fig-box("3.6", "/figures/ch3_loopamps_06.pdf", [双圈双盒图构型。])

我们可以通过一个简单的例子来感受新特征。考虑如图~3.6所示的双圈双盒图，具有七个无质量传播子和无质量外腿。传播子可用关于圈动量线性的标量积
$k_i dot.op p_j$ 以及关于圈动量二次的三个标量积：$k_1^2$、$k_2^2$ 和
$k_1 dot.op k_2$
来表示。线性标量积可写成两个逆传播子之差。所有可能的标量积
$k_i dot.op arrow(v)_j$ 的列表，其中 $arrow(v)^mu$ 是动量的张成集，例如
$arrow(v)^mu = { p_1^mu \, p_2^mu \, p_4^mu \, omega^mu }$，随后可分为两组：1)
，可写成传播子之差（加上外运动学不变量的函数），以及 2)
四个不可约标量积（ISPs）的集合，例如
$k_1 dot.op p_4$、$k_2 dot.op p_1$、$k_1 dot.op omega$ 和
$k_2 dot.op omega$。更明确地说，我们将圈动量分解到横向空间，
$ k_i^mu = k_(i \, parallel)^mu + \( k_i dot.op omega \) thin omega^mu thin . $
标量积 $k_i dot.op p_j$ 的约束固定了 $k_(i \, parallel)^mu$，它成为两个
ISPs $k_1 dot.op p_4$ 和 $k_2 dot.op p_1$ 的函数。剩余的在壳约束
$k_1^2 = 0$、$k_2^2 = 0$ 和 $k_1 dot.op k_2 = 0$ 现在可重新表述为四个
ISPs 上的条件，
$ f_11 \( k_1 dot.op p_4 \, k_2 dot.op p_1 \) + \( k_1 dot.op omega \)^2 = 0 thin \, $
$ f_22 \( k_1 dot.op p_4 \, k_2 dot.op p_1 \) + \( k_2 dot.op omega \)^2 = 0 thin \, $
$ f_12 \( k_1 dot.op p_4 \, k_2 dot.op p_1 \) + \( k_1 dot.op omega \) \( k_2 dot.op omega \) = 0 thin \, $
其中
$f_(i j) = cal(C)_(upright(d o u b l e - b o x)) \( k_(1 \, parallel) dot.op k_(2 \, parallel) \) \/ omega^2$，其中
$cal(C)_(upright(d o u b l e - b o x))$ 表示七点切割（hepta-cut）。
不可约分子
$Delta_(upright(d o u b l e - b o x)) \( k_1 dot.op p_4 \, k_2 dot.op p_1 \, k_1 dot.op omega \, k_2 dot.op omega \)$
随后可通过构造四个 ISPs
的一般四阶多项式，然后通过多项式除法消去（多元）约束来构造。此操作涉及计算格罗布纳基（Gröbner
basis），这可能计算量很大，但对于构造一般基来说不太可能构成瓶颈。在这种情况下，可找到合适的基为~\[39\]
#equnnum[$ Delta_(upright(d o u b l e - b o x)) \( k_1 dot.op p_4 \, k_2 dot.op p_1 \, k_1 dot.op omega \, k_2 dot.op omega \) = c_0 $]
#equnnum[$ #h(0em) + c_1 \( k_1 dot.op p_4 \) + c_2 \( k_2 dot.op p_1 \) + c_3 \( k_1 dot.op p_4 \)^2 + c_4 \( k_2 dot.op p_1 \)^2 + c_5 \( k_1 dot.op p_4 \) \( k_2 dot.op p_1 \) $]
#equnnum[$ #h(0em) + c_6 \( k_1 dot.op p_4 \)^3 + c_7 \( k_1 dot.op p_4 \) \( k_2 dot.op p_1 \)^2 + c_8 \( k_1 dot.op p_4 \) \( k_2 dot.op p_1 \)^2 + c_9 \( k_2 dot.op p_1 \)^3 $]
#equnnum[$ #h(0em) + c_10 \( k_1 dot.op p_4 \)^4 + c_11 \( k_1 dot.op p_4 \)^3 \( k_2 dot.op p_1 \) + c_12 \( k_1 dot.op p_4 \) \( k_2 dot.op p_1 \)^3 + c_13 \( k_2 dot.op p_1 \)^4 $]
$ #h(0em) + upright("虚假项") thin . $
附加的张量积分可以通过分部积分恒等式约化到更小的积分基，这将是下一章的主要主题。在这种情况下，结果表明这些积分中只有两个实际上可以被视为独立的。虽然确定被积函数基可能有用，但对于当前最先进的问题，分部积分系统构成了相当大的计算瓶颈。


#heading(level: 2, numbering: none)[参考文献]

#ref-item(1)[
G.~F.~Sterman, "An Introduction to quantum field theory," Cambridge

University Press, 1993, ISBN 978-0-521-31132-8.
]

#ref-item(2)[
M.~E.~Peskin and D.~V.~Schroeder, "An Introduction to quantum field

theory," Addison-Wesley, 1995, ISBN 978-0-201-50397-5.
]

#ref-item(3)[
M.~D.~Schwartz, "Quantum Field Theory and the Standard Model," Cambridge

University Press, 2014, ISBN 978-1-107-03473-0, 978-1-107-03473-0.
]

#ref-item(4)[
N.~Agarwal, L.~Magnea, C.~Signorile-Signorile and A.~Tripathi, "The

infrared structure of perturbative gauge theories," Phys. Rept.

#strong[994] (2023), 1-120 doi:10.1016/j.physrep.2022.10.001

\[arXiv:2112.07099 \[hep-ph\]\].
]

#ref-item(5)[
L.~J.~Dixon, "Calculating scattering amplitudes efficiently,"

\[arXiv:hep-ph/9601359 \[hep-ph\]\].
]

#ref-item(6)[
L.~J.~Dixon, "A brief introduction to modern amplitude methods,"

doi:10.5170/CERN-2014-008.31 \[arXiv:1310.5353 \[hep-ph\]\].
]

#ref-item(7)[
R.~K.~Ellis, Z.~Kunszt, K.~Melnikov and G.~Zanderighi, "One-loop

calculations in quantum field theory: from Feynman diagrams to unitarity

cuts," Phys. Rept. #strong[518] (2012), 141-250

doi:10.1016/j.physrep.2012.01.008 \[arXiv:1105.4319 \[hep-ph\]\].
]

#ref-item(8)[
R.~E.~Cutkosky, "Singularities and discontinuities of Feynman

amplitudes," J. Math. Phys. #strong[1] (1960), 429-433

doi:10.1063/1.1703676.
]

#ref-item(9)[
R.~J.~Eden, P.~V.~Landshoff, D.~I.~Olive and J.~C.~Polkinghorne, "The

analytic S-matrix," Cambridge Univ. Press, 1966, ISBN 978-0-521-04869-9.
]

#ref-item(10)[
Z.~Bern, L.~J.~Dixon, D.~C.~Dunbar and D.~A.~Kosower, "One loop n point

gauge theory amplitudes, unitarity and collinear limits," Nucl. Phys. B

#strong[425] (1994), 217-260 doi:10.1016/0550-3213(94)90179-1

\[arXiv:hep-ph/9403226 \[hep-ph\]\].
]

#ref-item(11)[
G.~Passarino and M.~J.~G.~Veltman, "One Loop Corrections for e+ e-

Annihilation Into mu+ mu- in the Weinberg Model," Nucl. Phys. B

#strong[160] (1979), 151-207 doi:10.1016/0550-3213(79)90234-7.
]

#ref-item(12)[
W.~L.~van Neerven and J.~A.~M.~Vermaseren, "Large loop integrals," Phys.

Lett. B #strong[137] (1984), 241-244 doi:10.1016/0370-2693(84)90237-5.
]

#ref-item(13)[
P.~A.~Baikov, "Explicit solutions of the three loop vacuum integral

recurrence relations," Phys. Lett. B #strong[385] (1996), 404-410

doi:10.1016/0370-2693(96)00835-0 \[arXiv:hep-ph/9603267 \[hep-ph\]\].
]

#ref-item(14)[
P.~Mastrolia, T.~Peraro and A.~Primo, "Adaptive Integrand Decomposition

in parallel and orthogonal space," JHEP #strong[08] (2016), 164

doi:10.1007/JHEP08(2016)164 \[arXiv:1605.03157 \[hep-ph\]\].
]

#ref-item(15)[
G.~Ossola, C.~G.~Papadopoulos and R.~Pittau, "Reducing full one-loop

amplitudes to scalar integrals at the integrand level," Nucl. Phys. B

#strong[763] (2007), 147-169 doi:10.1016/j.nuclphysb.2006.11.012

\[arXiv:hep-ph/0609007 \[hep-ph\]\].
]

#ref-item(16)[
R.~K.~Ellis, W.~T.~Giele, Z.~Kunszt and K.~Melnikov, "Masses, fermions

and generalized $D$-dimensional unitarity," Nucl. Phys. B #strong[822]

(2009), 270-282 doi:10.1016/j.nuclphysb.2009.07.023 \[arXiv:0806.3467

\[hep-ph\]\].
]

#ref-item(17)[
R.~Britto and E.~Mirabella, "External leg corrections in the unitarity

method," JHEP #strong[01] (2012), 045 doi:10.1007/JHEP01(2012)045

\[arXiv:1109.5106 \[hep-ph\]\].
]

#ref-item(18)[
S.~Badger, C.~Brønnum-Hansen, F.~Buciuni and D.~O'Connell, "A unitarity

compatible approach to one-loop amplitudes with massive fermions," JHEP

#strong[06] (2017), 141 doi:10.1007/JHEP06(2017)141 \[arXiv:1703.05734

\[hep-ph\]\].
]

#ref-item(19)[
Z.~Bern and A.~G.~Morgan, "Massive loop amplitudes from unitarity,"

Nucl. Phys. B #strong[467] (1996), 479-509

doi:10.1016/0550-3213(96)00078-8 \[arXiv:hep-ph/9511336 \[hep-ph\]\].
]

#ref-item(20)[
C.~F.~Berger, Z.~Bern, L.~J.~Dixon, F.~Febres Cordero, D.~Forde, H.~Ita,

D.~A.~Kosower and D.~Maitre, "An Automated Implementation of On-Shell

Methods for One-Loop Amplitudes," Phys. Rev. D #strong[78] (2008),

036003 doi:10.1103/PhysRevD.78.036003 \[arXiv:0803.4180 \[hep-ph\]\].
]

#ref-item(21)[
W.~T.~Giele and G.~Zanderighi, "On the Numerical Evaluation of One-Loop

Amplitudes: The Gluonic Case," JHEP #strong[06] (2008), 038

doi:10.1088/1126-6708/2008/06/038 \[arXiv:0805.2152 \[hep-ph\]\].
]

#ref-item(22)[
V.~Hirschi, R.~Frederix, S.~Frixione, M.~V.~Garzelli, F.~Maltoni and

R.~Pittau, "Automation of one-loop QCD corrections," JHEP #strong[05]

(2011), 044 doi:10.1007/JHEP05(2011)044 \[arXiv:1103.0621 \[hep-ph\]\].
]

#ref-item(23)[
G.~Bevilacqua, M.~Czakon, M.~V.~Garzelli, A.~van Hameren, A.~Kardos,

C.~G.~Papadopoulos, R.~Pittau and M.~Worek, "HELAC-NLO," Comput. Phys.

Commun. #strong[184] (2013), 986-997 doi:10.1016/j.cpc.2012.10.033

\[arXiv:1110.1499 \[hep-ph\]\].
]

#ref-item(24)[
S.~Badger, B.~Biedermann, P.~Uwer and V.~Yundin, "Numerical evaluation

of virtual corrections to multi-jet production in massless QCD," Comput.

Phys. Commun. #strong[184] (2013), 1981-1998

doi:10.1016/j.cpc.2013.03.018 \[arXiv:1209.0100 \[hep-ph\]\].
]

#ref-item(25)[
G.~Cullen #emph[et al.] \[GoSam\], "G$O$S$A M$-2.0: a tool for automated

one-loop calculations within the Standard Model and beyond," Eur. Phys.

J. C #strong[74] (2014) no.8, 3001 doi:10.1140/epjc/s10052-014-3001-5

\[arXiv:1404.7096 \[hep-ph\]\].
]

#ref-item(26)[
S.~Actis, A.~Denner, L.~Hofer, J.~N.~Lang, A.~Scharf and S.~Uccirati,

"RECOLA: REcursive Computation of One-Loop Amplitudes," Comput. Phys.

Commun. #strong[214] (2017), 140-173 doi:10.1016/j.cpc.2017.01.004

\[arXiv:1605.01090 \[hep-ph\]\].
]

#ref-item(27)[
F.~Buccioni #emph[et al.] \[OpenLoops 2\], "OpenLoops 2," Eur. Phys. J.

C #strong[79] (2019) no.10, 866 doi:10.1140/epjc/s10052-019-7306-2

\[arXiv:1907.13071 \[hep-ph\]\].
]

#ref-item(28)[
W.~T.~Giele, Z.~Kunszt and K.~Melnikov, "Full one-loop amplitudes from

tree amplitudes," JHEP #strong[04] (2008), 049

doi:10.1088/1126-6708/2008/04/049 \[arXiv:0801.2237 \[hep-ph\]\].
]

#ref-item(29)[
Z.~Bern, J.~J.~Carrasco, T.~Dennen, Y.~t.~Huang and H.~Ita, "Generalized

Unitarity and Six-Dimensional Helicity," Phys. Rev. D #strong[83]

(2011), 085022 doi:10.1103/PhysRevD.83.085022 \[arXiv:1010.0494

\[hep-th\]\].
]

#ref-item(30)[
D.~Forde, "Direct extraction of one-loop integral coefficients," Phys.

Rev. D #strong[75] (2007), 125019 doi:10.1103/PhysRevD.75.125019

\[arXiv:0704.1835 \[hep-ph\]\].
]

#ref-item(31)[
S.~D.~Badger, "Direct Extraction Of One Loop Rational Terms," JHEP

#strong[01] (2009), 049 doi:10.1088/1126-6708/2009/01/049

\[arXiv:0806.4600 \[hep-ph\]\].
]

#ref-item(32)[
P.~Mastrolia, G.~Ossola, C.~G.~Papadopoulos and R.~Pittau, "Optimizing

the Reduction of One-Loop Amplitudes," JHEP #strong[06] (2008), 030

doi:10.1088/1126-6708/2008/06/030 \[arXiv:0803.3964 \[hep-ph\]\].
]

#ref-item(33)[
Z.~Bern and D.~A.~Kosower, "Color decomposition of one loop amplitudes

in gauge theories," Nucl. Phys. B #strong[362] (1991), 389-448

doi:10.1016/0550-3213(91)90567-H.
]

#ref-item(34)[
Z.~Bern, L.~J.~Dixon and D.~A.~Kosower, "One loop corrections to two

quark three gluon amplitudes," Nucl. Phys. B #strong[437] (1995),

259-304 doi:10.1016/0550-3213(94)00542-M \[arXiv:hep-ph/9409393

\[hep-ph\]\].
]

#ref-item(35)[
A.~Hodges, "Eliminating spurious poles from gauge-theoretic amplitudes,"

JHEP #strong[05] (2013), 135 doi:10.1007/JHEP05(2013)135

\[arXiv:0905.1473 \[hep-th\]\].
]

#ref-item(36)[
T.~Peraro, "Scattering amplitudes over finite fields and multivariate

functional reconstruction," JHEP #strong[12] (2016), 030

doi:10.1007/JHEP12(2016)030 \[arXiv:1608.01902 \[hep-ph\]\].
]

#ref-item(37)[
T.~Peraro, "FiniteFlow: multivariate functional reconstruction using

finite fields and dataflow graphs," JHEP #strong[07] (2019), 031

doi:10.1007/JHEP07(2019)031 \[arXiv:1905.08019 \[hep-ph\]\].
]

#ref-item(38)[
H.~Elvang and Y.~t.~Huang, "Scattering Amplitudes," \[arXiv:1308.1697

\[hep-th\]\].
]

#ref-item(39)[
S.~Badger, H.~Frellesvig and Y.~Zhang, "Hepta-Cuts of Two-Loop

Scattering Amplitudes," JHEP #strong[04] (2012), 055

doi:10.1007/JHEP04(2012)055 \[arXiv:1202.2019 \[hep-ph\]\].
]

#ref-item(40)[
#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/Exercises/").
]
