#import "../style.typ": *


= 第32章　单位群

从代数与算术转向分析，尤其是类数的研究之后，在本部分我们考察四元数代数的几何方面，以及四元数序的单位群在齐性空间上通过等距变换所作的作用。

== 32.1　四元数单位群

作为类比，我们先考察二次序中的情形。与类群类似，单位群的行为取决于相应的二次域 $K$ 是实的还是虚的。

在虚情形下，单位群是有限群，因为范数方程 $op("Nm")_(K\/bb(Q))(gamma) = 1$ 对整数元 $gamma$ 只有有限多个解：这些解是复平面 $bb(C)$ 中一个二维格上的点，并且位于单位圆上。这样的元素是单位根，满足一个 $bb(Q)$ 上的二次方程。因此，只有两个虚二次序含有 $pm 1$ 以外的单位：判别式为 $-4$ 的高斯序 $bb(Z)[i]$，以及判别式为 $-3$ 的艾森斯坦序 $bb(Z)[rho]$，其中 $rho := (-1 + sqrt(-3))/2$；参见图 32.1.1。

#fig("32.1.1")[虚二次序中的单位]

$bb(Q)$ 上定定四元数代数 $B$ 中的序 $cal(O)$，其行为类似于虚二次域中的序。这样的序的单位群是有限群，因为满足 $op("nrd")(alpha) = 1$ 且 $alpha in cal(O)$ 的元素，是 $bb(R)^4$ 中一个四维格上大小有界的点。在第 11.5 节中，我们仔细研究了赫尔维茨单位的情形，

在此之后，

$cal(O)^times/{\{pm 1\}} arrow.r bb(H)^1/{\{pm 1\}} tilde.eq op("SO")(3)$

作为有限旋转群的嵌入，我们分类了所有可能性：$bb(Q)$ 上出现的群 $cal(O)^times$，要么是阶为 $2$、$4$、$6$ 的循环群，要么是阶为 $8$ 的四元数群 $Q_8$、阶为 $12$ 的二元二面体群 $2D_6$，或阶为 $24$ 的二元四面体群 $2T$。本章将在一般的定定四元数序的情形下完成这项工作，并用四元数实现所有有限旋转群。

现在转向实二次域及相应的不定四元数代数。对于 $d > 0$ 的实二次序 $bb(Z)[sqrt(d)]$，单位是佩尔方程
$op("Nm")_(K\/bb(Q))(x - y sqrt(d)) = x^2 - d y^2 = pm 1$
的解，其中 $x, y in bb(Z)$。除去符号之后，所有解都是某个基本解的幂；通过连分数可以显式计算这个基本解。因此
$bb(Z)[sqrt(d)]^times = l a n g l e -1, u r a n g l e tilde.eq bb(Z)/2bb(Z) times bb(Z)$，
其中 $u = x + y sqrt(d)$ 是基本单位。基本单位通常（但并非总是）高度很大（即 $x, y in bb(Z)$ 的绝对值很大）；根据舒尔和西格尔的定理，其大小相对于判别式呈指数增长。对于 $d equiv 1 (mod 4)$ 的 $bb(Q)(sqrt(d))$ 的整数环，可以用类似方法处理，只需考虑范数方程 $x^2 - x y + c y^2 = pm 1$，其中 $c = (1-d)/4$。

对于四元数，我们考虑不定四元数代数中的标准序
$cal(O) := bb(Z) oplus bb(Z)i oplus bb(Z)j oplus bb(Z)i j subset.eq B := (a,b\/bb(Q))$，
其中 $a, b in bb(Z)$，并设 $a > 0$。对 $gamma = t + xi + y j + z i j$，范数条件 $op("nrd")(gamma) = pm 1$ 化为

#eqn("32.1.2")[$t^2 - a x^2 - b y^2 + a b z^2 = pm 1$]

其中 $t, x, y, z in bb(Z)$。有趣的是，令 $y = z = 0$，这个“四元数佩尔方程”就包含了 $bb(Z)[sqrt(a)]$ 的佩尔方程；事实上，考虑二次序的嵌入（第 30 章的主题），我们会看到，这个方程结合了满足某些同余条件的所有佩尔方程。将这些佩尔方程结合起来，我们看到解群是一个无限的非交换群。（不同于标准序的序会给出不同的范数方程，但结论相同。）关于四元数序单位群结构作为四元数佩尔方程的丢番图解释，参见 Jahangiri [Jah2010]。

我们将通过 $cal(O)^times$ 在适当空间上的作用来理解这个群；由此引出对称空间上离散作用群的研究。我们将发现，群 $cal(O)^times$ 是有限生成的，且有有限表示；因此，我们仍可把一组基本解（由生成元给出）视为一组生成元，其乘积生成方程 (32.1.2) 的所有解。例如，可以取 $cal(O) = M_2(bb(Z)) subset.eq M_2(bb(Q))$，此时 $cal(O)^times = op("GL")_2(bb(Z))$，它由初等矩阵
$mat(1, 1; 0, 1)$ 与 $mat(0, 1; 1, 0)$
生成。因此，我们的研究内容详尽而富有成果，涉及富克斯群与克莱因群理论。

本章首先讨论这些群的一般结构。

== 32.2　单位的结构

本章通篇使用以下记号，并回顾第 14.4 节中关于整体域的记号。设 $F$ 为整体域，设 $S subset.eq P l(F)$ 为 $F$ 的一个合适位集合，并令 $R = R_S$ 为与 $S$ 相关的整体环，即 $F$ 的 $S$-整数环。（一如既往，读者可以想到 $F = bb(Q)$、$S = {infinity}$、$R = bb(Z)$ 的情形。）此外，设 $B$ 为 $F$ 上的四元数代数，且 $cal(O) subset.eq B$ 为一个 $R$-序。

我们关注群 $cal(O)^times$ 的结构。由于 $Z(B^times) = F^times$，有 $R^times le Z(cal(O)^times)$，且它是中心子群。根据狄利克雷单位定理，我们了解 $R^times$ 的结构如下。

*32.2.1.* 根据狄利克雷单位定理（及其关于 $S$-单位与函数域情形的推广），单位群 $R^times$ 是秩为 $\#S - 1$ 的有限生成阿贝尔群，因此

#eqn("32.2.2")[$R^times tilde.eq bb(Z)/w b b(Z) oplus bb(Z)^(\#S - 1)$]

其中 $w$ 是 $F$ 中单位根的个数。（在 32.3.1 中将简要回顾证明。）

群 $cal(O)^times$（一般而言）是非交换的，因此我们不应期待类似 32.2.1 的描述。不过，为了着手研究，我们考虑商群 $cal(O)^times/R^times$，以及将其映回 $R^times$ 的约化范数映射。

*32.2.3.* 我们回顾范数定理（见第 14.7 节）：与前面一样，令

#eqn("32.2.4")[$Omega := {v in Ram B : v "为实位"} subset.eq P l(F)$]

为 $B$ 中实分歧位的集合（回顾一下，复位不能分歧），并令

#eqn("32.2.5")[$F_(>Omega)^times := {x in F^times : v(x) > 0 "对所有" v in Omega}$]

为在 $Omega$ 中各位处取正值的元素集合。若 $F$ 是函数域，则 $Omega = emptyset$，且 $R_(>Omega)^times = R^times$。哈塞–舒利林范数定理（主定理 14.7.4）指出 $op("nrd")(B^times) = F_(>Omega)^times$。令

#eqn("32.2.6")[$R_(>Omega)^times := R^times sect F_(>Omega)^times$]

便得到 $op("nrd")(cal(O)^times) subset.eq R_(>Omega)^times$。（严格来说，我们只需要 $op("nrd")(B^times) subset.eq F_(>Omega)^times$，而这可直接由局部考虑得到；不过我们将在下文探讨更精细的问题。）

*32.2.7.* 由 32.2.3 可知，约化范数给出正合列

#eqn("32.2.8")[$1 arrow.r cal(O)^1 arrow.r cal(O)^times arrow.r^(op("nrd")) R_(>Omega)^times$]

其中

#eqn("32.2.9")[$cal(O)^1 := {gamma in cal(O)^times : op("nrd")(gamma) = 1}$]

是约化范数为 $1$ 的单位子群。

由于 $op("nrd")(R^times) = R^(times 2)$，其中映射是平方映射，故 $cal(O)^1 sect R^times = {pm 1}$。因此 (32.2.8) 给出

#eqn("32.2.10")[$1 arrow.r cal(O)^1/{\{pm 1\}} arrow.r cal(O)^times/R^times arrow.r^(op("nrd")) R_(>Omega)^times/R^(times 2)$]

由于群 $R^times$ 是有限生成的，群 $R_(>Omega)^times/R^(times 2)$ 是有限的初等阿贝尔 $2$-群。（一般而言，(32.2.10) 中的约化范数映射——即最后一个映射——不一定是满射。）

*32.2.11.* 一般而言，正合列 (32.2.10) 不分裂，因此群 $cal(O)^times/R^times$ 是 $cal(O)^1/{\{pm 1\}}$ 由一个初等阿贝尔 $2$-群作扩张得到的非平凡扩张。

#ex("32.2.12")[若 $B = M_2(F)$ 且 $cal(O) = M_2(R)$，则 $cal(O)^times = op("GL")_2(R)$，且 $cal(O)^times/R^times = op("GL")_2(R)/R^times =: op("PGL")_2(R)$。约化范数就是行列式，它是满射，因此正合列 (32.2.10) 可以扩充为

$1 arrow.r op("PSL")_2(R) arrow.r op("PGL")_2(R) arrow.r^(det) R^times/R^(times 2) arrow.r 1$。]

*32.2.13.* 受例 32.2.12 启发，自然地记 $P c a l(O)^times := cal(O)^times/R^times$ 及 $P c a l(O)^1 := cal(O)^1/{\{pm 1\}}$。

#rem("32.2.14")[有些作者记 $GL_1(cal(O)) = cal(O)^times$、$SL_1(cal(O)) = cal(O)^1$，这种记法也暗示了推广。在这类情形下，自然地记 $PGL_1(cal(O)) = cal(O)^times/R^times$ 及 $PSL_1(cal(O)) = cal(O)^1/{\{pm 1\}}$。]

*32.2.15.* 假设 $F$ 是数域。则群 $R_(>Omega)^times/R^(times 2)$ 与类群的一个商典范同构，具体如下。令 $Z_F$ 为 $F$ 的整数环，并令 $Cl_Omega Z_F$ 表示 $F$ 的类群，即分式理想群对如下子群取商所得的群：该子群由那些存在生成元、且生成元在 $Omega$ 中所有位处均为正的主理想组成。则 $R_(>Omega)^times/R^(times 2)$ 与 $Cl_Omega Z_F$ 对 $Cl Z_F$ 以及由 $S$ 中有限素位生成的群取商所得的群同构。

== 32.3　定定四元数序中的单位

本节证明，对于定定四元数序 $cal(O)$，标量单位群 $R^times$ 在 $cal(O)^times$ 中的指数有限；也就是说，群 $P c a l(O)^times = cal(O)^times/R^times$ 是有限群。

*32.3.1.* 为建立直观认识，设 $F$ 为有 $r$ 个实位和 $c$ 个复位的数域。回顾狄利克雷单位定理的证明：我们定义映射

#eqn("32.3.2")[$R^times arrow.r bb(R)^S, quad x arrow.r (m_v log abs(x)_v)_(v in S)$]

这个映射的核是单位根群（即 $R^times$ 的挠子群）。由乘积公式 (14.4.6)，其像落在迹零超平面 $sum_(v in S) x_v = 0$ 内，并且在该超平面中是离散且余紧的，因此同构于 $bb(Z)^(\#S - 1)$。特别地，$R^times$ 有限当且仅当 $\#S = 1$；由于 $S$ 总是包含大小为 $r + c$ 的阿基米德位集合，我们看到 $R^times$ 有限当且仅当 $(r,c) = (1,0), (0,1)$，也就是 $F = bb(Q)$ 或 $F$ 为虚二次域。

#rem("32.3.3")[非正式地说，只有当 $S$ 中各位上的完备化没有给单位群“变成无限群的空间”时，$R^times$ 才是有限的。这类似于 28.5.4 中关于强逼近的非正式说法：若存在一个位 $v in S$ 使得 $B_v^1$ 非紧，则 $B^1$ 有足够的空间“铺展开来”并变得稠密。]

*32.3.4.* 回忆定义 28.5.1，若 $S subset.eq Ram(B)$，即 $S$ 中的每个位都在 $B$ 中分歧，则称 $B$ 是 $S$-定的。特别地，若 $F$ 是数域，那么由于复位是分裂的，而 $S$ 包含所有阿基米德位，若 $B$ 是 $S$-定的，则 $F$ 是全实数域；在这种情况下，当 $S$ 恰好是阿基米德位的集合时，我们简单地称 $B$ 是定的。

*32.3.5.* 参照狄利克雷单位定理 32.3.1 的情形，我们考虑将 $B$ 嵌入 $S$ 中所有位处的完备化：
$ B arrow.r B_S := product_(v in S) B_v. $

由习题 27.14，$R$ 在 $F_S := product_(v in S) F_v$ 中是离散的，而 $O$ 在 $B_S$ 中是离散的（关键在于数域情形中，$S$ 包含所有阿基米德位）。因此，注入
$ O^times / R^times arrow.r (B_S)^times/(F_S)^times := product_(v in S) B_v^times/F_v^times $ <32.3.6>
以及
$ O^1 arrow.r (B_S)^1 := product_(v in S) B_v^1 $
具有离散像。

根据位 $v$ 是非阿基米德位（分裂或分歧），还是阿基米德位（分裂实位、分歧实位或复位），我们得到不同的目标分支 $B_v^times/F_v^times$ 或 $B_v^1$。第四部分的主要任务就是详细描述这些可能性，并考察与之关联的对称空间。

我们从最简单的情形开始，即所涉及的单位群是有限群的情形。

#prop("32.3.7")[
群 $O^times/R^times$ 是有限的，当且仅当 $O^1$ 是有限的，当且仅当 $B$ 是 $S$-定的。
]

*证明.* 由正合列 (32.2.10)，群 $O^times/R^times$ 有限，当且仅当群 $O^1$ 有限。

首先，设 $B$ 是 $S$-定的。根据定义，对每个 $v in S$，完备化 $B_v$ 是 $F_v$ 上的除环。但由第 13.5 节的拓扑讨论，每个 $B_v^1$ 都是紧的。因此在 (32.3.6) 中，群 $O^1$ 是紧群的闭离散子群，因而是有限群。

现在设 $B$ 不是 $S$-定的。那么存在一个未分歧的位 $v_0 in S$；相应地，我们将找到一个无限阶元素（类似于由原始佩尔方程 (32.1.2) 得到的四元数佩尔方程的解）。我们有 $B_(v_0) tilde.eq M_2(F_(v_0))$，所以存在 $alpha in B$，使得其约化特征多项式在 $F_(v_0)$ 中分裂；不妨设 $K := F[alpha]$ 是一个域。令 $S$ 为 $K$ 中 $R$ 的整闭包（不要与集合 $S$ 混淆）。由狄利克雷 $S$-单位定理 (32.2.1)，$S^times/R^times$ 的秩至少为 $1$：在 $K$ 的位集 $P l(K)$ 中，位 $w$ 位于某个 $v in S$ 之上；每个 $v$ 至少有一个这样的位，而在 $v_0$ 之上有两个这样的位，因为 $v_0$ 在 $K$ 中分裂。因此存在无限阶元素 $gamma in S^times/R^times$。作为 $R$-格，序 $S intersection O$ 在 $S$ 中具有有限的 $R$-指数，从而 $(S intersection O)^times$ 在 $S^times$ 中具有有限指数。因此，$gamma$ 的充分高次幂属于 $(S intersection O)^times subset.eq O^times$，于是 $O^times$ 是无限群。□


#ex("32.3.8")[
令 $B = (-1, -1 \| bb(Q))$，并令 $O$ 为由 $i,j$ 生成的 $bb(Z)$-序，于是 $S = {infinity}$。则 $B$ 是 $S$-定的，并且
$ O^times = l a n g l e i, j r a n g l e tilde.eq Q_8 $
是阶为 $8$ 的四元数群。

现在考虑 $S = {2, infinity}$；此时 $B$ 仍然是 $S$-定的。我们得到
$ O[1/2]^times = l a n g l e 2, i, j, 1+i r a n g l e $ <32.3.9>
以及
$ O[1/2]^times / bb(Z)[1/2]^times =
(l a n g l e 2, i, j, 1+i r a n g l e)/(l a n g l e -1, 2 r a n g l e)
tilde.eq Q_8 ⋊ bb(Z)/2bb(Z) $
（习题 32.2）。

最后，若取 $S = {5, infinity}$，则 $B$ 不再是 $S$-定的；并且 $O[1/5]^times$ 包含元素 $2+i$，其范数为 $5 in bb(Z)[1/5]^times$，且具有无限阶。
]

*32.3.10.* 假设 $B$ 是 $S$-定的。那么由命题 32.3.7，群 $O^times/R^times$ 是有限的。由于我们有嵌入
$ O^times/R^times arrow.r B^times/F^times, $
所以 $O^times/R^times$ 是 $P B^times$ 的一个有限子群。因此，对 $P B^times$ 的有限子群进行分类，就能得到可能的定单位群列表；这正是本章余下部分的任务。


== 32.4　四元数单位群的有限子群

现在我们开始分类 $P B^times = B^times/F^times$ 和 $P B^1 = B^1/{plus.minus 1}$ 的有限子群；这类似于先熟悉数域中的单位根。以下本章余下部分始终假设 $F$ 是数域；我们允许 $B$ 是定的或非定的。

本节首先分类这些群在同构意义下的可能形式；这至少可以追溯到 Klein [Kle56, Chapter II]：原书出版于 1884 年，无疑是 19 世纪数学中最有影响力的著作之一。关于正多面体、有限旋转群以及 $SL_2(bb(C))$ 的有限子群，还可参见 Coxeter [Coxtr40] 和 Lamotke [Lamo86, Chapters I–II] 的论述。

#prop("32.4.1")[
设 $Gamma < P B^times$ 是有限群。那么 $Gamma$ 是循环群、二面体群，或例外群 $A_4$、$S_4$、$A_5$。
]

我们在命题 11.5.2 中已经遇到过这些群，而这里的证明是该结果的推广。

*证明.* 令 $v$ 为 $F$ 的一个阿基米德位。那么自然映射
$ B^times arrow.r B_v^times/F_v^times $
的核为 $F_v^times intersection B^times = F^times$，所以群同态
$ B^times/F^times arrow.r B_v^times/F_v^times $
是单射。

首先假设 $v$ 是分歧的（实）位，于是 $B_v tilde.eq bb(H)$，并且
$ B_v^times/F_v^times tilde.eq bb(H)^times/bb(R)^times
tilde.eq bb(H)^1/{plus.minus 1}. $

由推论 2.4.21，$bb(H)^1/{plus.minus 1} tilde.eq SO(3)$，所以 $Gamma$ 是有限旋转群；这些群已在命题 11.5.2 中分类。

一般而言，我们希望对群 $Gamma$ 作共轭，从而归结到上述情形。我们可以在对 $F$ 作基扩张之后证明该引理，因此不妨设 $v$ 是复位，且 $B_v tilde.eq M_2(bb(C))$。于是
$ B_v^times/F_v^times tilde.eq PGL_2(bb(C)) ，$
通过注入
$ B^times/F^times arrow.r PGL_2(bb(C)) $
我们得到 $PGL_2(bb(C))$ 的有限子群 $Gamma$。

自然映射
$ SL_2(bb(C)) arrow.r PGL_2(bb(C)) $
是满射，因为我们可以用行列式的平方根重新缩放每个可逆矩阵，使其行列式为 $1$；其核为 ${plus.minus 1}$，从而得到同构
$ PSL_2(bb(C)) tilde.eq PGL_2(bb(C)) 。$
于是我们将 $Gamma$ 沿投影
$ SL_2(bb(C)) arrow.r PSL_2(bb(C)) $
提升为一个有限群（包含 $-1$）。我们有
$ bb(H)^1 tilde.eq SU(2) =
{ A in SL_2(bb(C)) : A^* A = 1 } arrow.r SL_2(bb(C)) $ <32.4.2>
如 2.4.2 中所述。

若 $chevron.l -, - chevron.r$ 表示 $bb(C)^2$ 上由
$ chevron.l z, w chevron.r = z^* w $
（将 $z,w$ 视为列向量）定义的标准（厄米）内积，则 $SU(2)$ 正是保持 $chevron.l -, - chevron.r$ 且行列式为 $1$ 的矩阵群，即
$ SU(2) = { A in SL_2(bb(C)) :
chevron.l A z, A w chevron.r = chevron.l z, w chevron.r
"for all" z, w in bb(C)^2 } $
因为
$ chevron.l A z, A w chevron.r = z^*(A^* A)w = z^*w $
当且仅当 $A^*A = 1$。

现在通过取平均，在 $bb(C)^2$ 上定义一个 $Gamma$-不变的厄米内积：对 $z,w in bb(C)^2$，定义
$ chevron.l z, w chevron.r_Gamma :=
1/\#Gamma sum_(gamma in Gamma) chevron.l gamma z, gamma w chevron.r. $

选取关于 $chevron.l -, - chevron.r_Gamma$ 的一组标准正交基，并令 $T in SL_2(bb(C))$ 为相对于标准基的换基矩阵。于是
$ chevron.l z,w chevron.r_Gamma = chevron.l T z,T w chevron.r ，$
因此
$ T Gamma T^(-1) subset.eq SU(2) 。$
现在由 (32.4.2) 及前一种情形即可得到结论。□


== 32.5　循环子群

在接下来的几节中，我们将依次讨论命题 32.4.1 中的各种可能性，遵循 Chinburg–Friedman [CF2000] 的处理。我们从循环子群开始。

$P B^times$ 中总是有许多阶为 $2$ 的子群：每个迹为零的非标量元素 $alpha in B^times$ 都满足 $alpha^2 in F^times$。

#prop("32.5.1")[
设 $m > 2$，并令 $zeta_m in F^a l$ 为一个 $m$ 阶本原单位根。那么 $P B^times$ 包含一个阶为 $m$ 的循环子群，当且仅当 $zeta_m + zeta_m^(-1) in F$ 且 $F(zeta_m)$ 分裂 $B$。这样的循环子群在 $P B^times$ 中共轭意义下唯一。
]

*证明.* 首先证明逆向蕴含。假设 $zeta_m + zeta_m^(-1) in F$ 且 $F(zeta_m)$ 分裂 $B$。若事实上 $zeta_m in F$，则 $F$ 分裂 $B$，即 $B tilde.eq M_2(F)$；于是
$ gamma := mat(1, 0; 0, zeta_m) $
在 $P B^times tilde.eq PGL_2(F)$ 中具有阶 $m$。

否则，由 $zeta_m + zeta_m^(-1) in F$，有 $[F(zeta_m):F] = 2$，其中 $zeta_m$ 是多项式
$ T^2 - (zeta_m + zeta_m^(-1))T + 1 $
的根。由引理 5.4.7，这意味着存在一个嵌入
$ F(zeta_m) arrow.r B ；$
令 $zeta$ 为 $zeta_m$ 在此嵌入下的像。若 $zeta$ 在 $P B^times$ 中的阶为 $d$，则
$ Q(zeta_m + zeta_m^(-1), zeta_m)^d subset.eq F ；$
由于 $zeta_m n o t i n F$，当 $m$ 为奇数时必有 $d=m$，当 $m$ 为偶数时必有 $d=m/2$。令
$ gamma = 1+zeta 。$
则
$ gamma^2 zeta^(-1) = 2 + zeta + zeta^(-1) in F^times ，$
所以 $gamma$ 在 $P B^times$ 中具有阶 $m$。


*证明（续）.* 现在证明正向蕴含。设 $gamma in B^times$ 在 $P B^times$ 中的像具有阶 $m>2$，于是
$ gamma^m = a in F^times 。$
我们在交换的 $F$-代数 $K := F[gamma]$ 中进行计算。令
$ sigma := overline(gamma)gamma^(-1) in K^times 。$
那么
$ sigma^m = overline(gamma)^m gamma^(-m)
= overline(a)a^(-1) = 1 $ <32.5.2>
所以 $sigma^m=1$。若 $sigma^d=1$ 且 $d mid m$，则
$ gamma^d = sigma^d gamma^d = gamma^d in F^times ，$
从而 $d=m$；因此 $sigma$ 在 $B^times$ 中具有阶 $m$。

再次应用标准对合，得到
$ overline(gamma) = gamma sigma = sigma gamma
= overline(sigma)sigma gamma $ <32.5.3>
因此 $sigma = sigma^(-1)$，从而
$ sigma + sigma^(-1) in F 。$
取适当的幂以使单位根相匹配，我们得到
$ zeta_m + zeta_m^(-1) in F 。$

最后，要么 $K$ 是 $B$ 中的一个二次域，此时由引理 5.4.7，$K$ 分裂 $B$；要么 $K$ 不是域，此时 $B tilde.eq M_2(F)$，于是 $F$ 已经分裂 $B$。

最后证明唯一性。沿用前一段的记号，我们已经证明
$ overline(gamma) = (1+sigma)gamma in F^times ，$
所以 $gamma$ 与 $1+sigma$ 在 $P B^times$ 中生成同一个循环子群，其中 $sigma^m=1$。

若 $K=F(sigma)$ 是一个域，则由斯科伦–诺特定理（推论 7.1.5），所有嵌入
$F(zeta_m) arrow.r B$
都通过 $B^times$ 中的共轭彼此共轭，因此任意两个阶为 $m$ 的循环子群都彼此共轭。

否则，$sigma$ 的约化特征多项式分解，于是 $B tilde.eq M_2(F)$，并且 $sigma$ 的根（即 $sigma$ 的特征值）属于 $F$。若根重复，则在 $GL_2(F)$ 中经过共轭，$sigma$ 是
$mat(1, b; 0, 1)$
的标量倍数，其中 $b in F$，因而具有无限阶，这是不可能的。

因此根互异，$sigma$ 共轭于
$mat(1, 0; 0, lambda)$
的一个倍数；于是 $lambda$ 是一个 $m$ 阶本原单位根，而该循环子群在共轭意义下是唯一的。□

*32.5.4.* 命题 32.5.1 中的分裂条件也可以用局部到整体的术语表述（命题 14.6.7）：$K=F(zeta_m)$ 分裂 $B$，当且仅当每个位 $v in Ram(B)$ 在 $K$ 中都不分裂。由于域 $F(zeta_m)$ 是全复的，每个阿基米德位都分裂；因此当 $K ne F$ 时，有
$ K arrow.r B $
当且仅当没有素数 $p in Ram(B)$ 在 $K$ 中分裂。

*32.5.5.* 命题 32.5.1 的证明给出了循环子群的显式描述，且在共轭意义下唯一（仍设 $m>2$）：

(1) 若 $zeta_m in F$，则 $B tilde.eq M_2(F)$，而 $PGL_2(F)$ 中每个阶为 $m$ 的循环子群都共轭于由
$ gamma_m = mat(1, 0; 0, zeta_m) $
生成的子群；

(2) 否则，$K=F(zeta_m)$ 是 $F$ 的一个二次扩张，且 $K arrow.r B$；$P B^times$ 中每个阶为 $m$ 的子群都共轭于由 $gamma_m=1+zeta_m$ 的像生成的子群。

$F$-代数 $K_m=F[gamma_m]$ 是可分的，并且在同构意义下唯一确定。

与命题 32.5.1 相反，$P B^times$ 中阶为 $m=2$ 的循环子群有许多，其描述如下。

*32.5.6.* 若 $gamma in P B^times$ 的阶为 $m=2$，则 $gamma^2=a in F^times$ 且 $gamma n o t i n F^times$。因此，要么 $a n o t i n F^(times 2)$；等价地，$K=F[gamma] tilde.eq F(sqrt(a))$ 是一个域，并且根据斯科伦–诺特定理，嵌入 $K arrow.r B$ 在 $B^times$ 中共轭意义下唯一；要么 $a in F^(times 2)$，此时经过缩放可令 $gamma^2=1$，于是 $B tilde.eq M_2(F)$，且 $gamma$ 共轭于
$ mat(1, 0; 0, -1) 。$

下面的推论表明，我们通常可以归约到偶数阶子群的情形。

#cor("32.5.7")[$m ge 1$ 为奇数。则 $P B^times$ 含有一个 $m$ 阶循环子群，当且仅当 $P B^times$ 含有一个 $2m$ 阶循环子群。]

*证明.* 若 $m=1$，则由 32.5.6 立即得到结论。若 $m ge 3$，则命题 32.5.1 适用；由于 $zeta_(2m) = -zeta_m$，对于 $m$ 与 $2m$，其中的假设成立当且仅当它们同时成立。 □

#cor("32.5.8")[$P B^times$ 含有一个 $2m$ 阶循环子群，当且仅当 $P B^1$ 含有一个 $m$ 阶循环子群。]

*证明.* 由 32.5.5 得到该推论：由 $gamma_(2m)$ 生成的 $P B^times$ 中的 $2m$ 阶子群，给出由 $zeta_(2m)$ 生成的 $P B^1$ 中的 $m$ 阶子群，反之亦然。 □

== 32.6　⋆二面体子群

现在转向二面体情形。我们将证明，每个循环子群都可以扩张为一个二面体子群（一般而言，有许多种扩张方式）；这里继续沿用 Chinburg–Friedman [CF2000, Lemma 2.3] 的方法。

#lem("32.6.1")[$m ge 2$。则下列陈述成立。

(a) $P B^times$ 中每个 $m$ 阶循环子群都包含于一个 $2m$ 阶二面体子群中；特别地，$P B^times$ 含有一个 $2m$ 阶二面体子群，当且仅当它含有一个 $m$ 阶循环子群。

(b) 设 $gamma in B^times$ 在 $P B^times$ 中的阶为 $m$，并令 $K=F[gamma]$。对于 $j in B^times$，有
$ chevron.l gamma, j chevron.r subset.eq P B^times$ 是二面体群，当且仅当 $j^2=b in F$ 且
$B = K + K j tilde.eq (K,b | F)$。]

*"证明".* "先证" (a)。"蕴含关系" $(=>)$ "是显然的"，"故我们证明" $(<=)$。"设" $m ge 2$，"并假设" $P B^times$ "含有一个" $m$ "阶循环子群"，"它由" $gamma in B^times$ "的像生成"；"令" $K=F[gamma]$。"取关于约化范数与" $K$ "正交的" $j in B$。"则" $j^2=b in F^times$，"并且"
$j gamma = gamma^(-1) j in P B^times$，
"所以由" $gamma,j$ "生成的子群在" $P B^times$ "中是一个" $2m$ "阶二面体群"，"并且如习题" 6.2 "所示"，
$B tilde.eq (K,b | F)$。

"现在证明" (b)。"上一部分已经证明了" $(=>)$，"因此只需证明" $(<=)$。"设" $Gamma subset.eq P B^times$ "是一个" $2m$ "阶二面体子群"，"其中" $Gamma = chevron.l gamma,j chevron.r$，$gamma in B^times$ "在" $P B^times$ "中生成一个" $m$ "阶循环子群"，"并且" $j in B^times$ "满足"
$j^(-1) gamma j = gamma^(-1) in B^times slash F^times$。

"令" $K=F[gamma]$。"我们断言"
$B = K + K j tilde.eq (K,b | F)$。

"首先证明" $j^(-1) gamma j = overline(gamma)$。"这可以通过直接使用约化范数和约化迹来证明"（"见习题" 32.4），"但我们还有如下论证"。"由于" $K=F[gamma]$ "是半单的"（"见" 32.5.5），"并且由" $j$ "诱导的共轭作用是" $K=F[gamma]$ "的一个" $F$-"代数自同构"，"所以它要么是恒等映射"，"要么是标准对合"。"因此"
$j^(-1) gamma j = gamma$ "或" $overline(gamma)$。
"但不可能有" $j^(-1) gamma j = gamma$，"因为此时" $K[j] subset.eq B$ "将是一个维数至少为" $3$ "的交换子代数"，"矛盾"。

"现在由" (4.2.16)，"展开约化迹可得"
$ trd(j gamma) = j gamma + gamma j = j gamma + gamma (trd(j) - j) $
$ = j gamma - gamma j + trd(j) gamma = trd(j) gamma. $ (32.6.2)

"由于" $1,gamma$ "线性无关"，"我们得到"
$trd(j)=trd(j gamma)=0$，"即" $j$ "关于约化范数与" $K$ "正交"，"因此" $j^2=b in F^times$，"且"
$B tilde.eq (K,b | F)$。 □

"对于" $m>2$，"阶为" $2m$ "的二面体子群分类如下"。

#lem("32.6.3")[$m>2$。"则" $P B^times$ "中阶为" $2m$ "的二面体子群在共轭意义下的集合"，"与群"
$ frac(N_(K_m slash F)(K_m^(times m)), chevron.l delta chevron.r F^(times 2)) $
"一一对应"，"其中" $K_m$ "如" 32.5.5 "中所定义"，"且"
$delta = 2 + zeta_m + zeta_m^(-1)$。]

*"证明".* "设" $Gamma=chevron.l gamma,j chevron.r$ "与" $Gamma'=chevron.l gamma,j' chevron.r$ "是如引理" 32.6.1(b) "中的两个二面体子群"，"并设" $j^2=b$、$(j')^2=b'$。"则"
$j' in K^perp = K j$，"所以" $j'=beta j$，"其中" $beta in K^times$；"于是"
$nrd(j')=b'=nrd(beta)b$，
"从而" $b b' in N_(K slash F)(K^times)$（"如习题" 6.4）。"我们断言"，$Gamma$ "与" $Gamma'$ "在" $P B^times$ "中共轭"，"当且仅当"
$b b' in F^(times 2) chevron.l delta chevron.r$。

"若" $Gamma'=alpha^(-1) Gamma alpha$，"其中" $alpha in B^times$，"则由" $alpha$ "诱导的共轭作用使两边的唯一循环子群保持不变"。"因此对于某个" $r$，"有"
$gamma^r j' = alpha^(-1) j alpha$，
"从而"
$-delta^r b' = nrd(gamma^r j') = nrd(j) = -b$，
"这正是所需结论"。

"反之"，"若" $b b' in F^(times 2) chevron.l delta chevron.r$，"则对于"
$nrd(beta)=b' b^(-1)$
"也有同样结论"。"将" $beta$ "乘以" $F^times$ "中的元素"，"并在必要时将" $beta$ "替换为" $gamma beta$，"我们可以设"
$nrd(beta)=N_(K slash F)(beta)=1$
（"而不改变" $Gamma'$）。"由希尔伯特定理" 90，"存在" $alpha in K^times$ "使得"
$beta=alpha alpha^(-1)$；
"于是由" $alpha$ "诱导的共轭作用再次保持该循环子群不变"，"并且满足"
$alpha^(-1) j alpha = alpha alpha^(-1) j = beta j$，
"这正是所需结论"。 □

#rem("32.6.5")["引理" 32.6.3 "还可以用一个整体等价关系来重新表述"，"并且进一步涵盖" $m=2$ "的情形"；"见" C h i n b u r g–F r i e d m a n [C F 2000, L e m m a 2.4]。]

#cor("32.6.6")[$P B^1$ "含有一个阶为" $2m>4$ "的二面体群"，"当且仅当"
$B tilde.eq (K_(2m),-1 | F)$。]

*"证明".* "先证明" $(=>)$。"若" $P B^1$ "含有一个二面体群"
$Gamma=chevron.l gamma,j chevron.r$，"其阶为" $2m$，"则它含有一个" $m$ "阶循环子群"。"因此由推论" 32.5.8，"群" $P B^times$ "含有一个" $2m$ "阶循环子群"；"按照" 32.5.5，"我们可以取其生成元为" $gamma_(2m)$，"其中"
$K_(2m)=F[gamma_(2m)]=F[gamma]$。"由假设"，
$j^2=-nrd(j)=-1$，
"所以根据引理" 32.6.1 "中的分类"，
$B tilde.eq (K_(2m),-1 | F)$。

"再证明逆向蕴含" $(<=)$。"参见" 32.5.5。"在情形" (i) $zeta_(2m) in F$ "中"，"有"
$nrd(zeta_(2m)^(-1) gamma^m)=zeta_(2m)^2 zeta_m=1$，
"所以可取"
$Gamma=chevron.l zeta_(2m)^(-1) gamma^m,j chevron.r$；
"在情形" (i i) $zeta_(2m) n o t i n F$ "中"，"取"
$Gamma=chevron.l zeta_(2m),j chevron.r$。 □

= 32.7　⋆"例外子群"

"最后我们处理例外群"（"参见" G e h r i n g–M a c l a c h l a n–M a r t i n–R e i d [G M M R 97, p. 3635]）。"当"
$B tilde.eq (-1,-1 | F)$
"时"，"我们在第" 11.5 "节找到了这些例外群的四元数实现"（"对于" $A_5$，"还要求" $sqrt(5) in F$）。

#prop("32.7.1")["下列陈述成立"。

(a) $P B^times$ "含有一个同构于" $A_4$ "的子群"，"当且仅当" $P B^1$ "含有一个同构于" $A_4$ "的子群"，"当且仅当"
$B tilde.eq (-1,-1 | F)$。

(b) $P B^times$ "含有一个同构于" $S_4$ "的子群"，"当且仅当它含有一个同构于" $A_4$ "的子群"；"并且" $P B^1$ "含有一个同构于" $S_4$ "的子群"，"当且仅当"
$B tilde.eq (-1,-1 | F)$ "且" $sqrt(2) in F$。

(c) $P B^times$ "含有一个同构于" $A_5$ "的子群"，"当且仅当" $P B^1$ "含有一个同构于" $A_5$ "的子群"，"当且仅当"
$B tilde.eq (-1,-1 | F)$ "且" $sqrt(5) in F$。

$P B^times$（"或" $P B^1$）"中的任意两个这样的例外子群"，"在" $B^times$ "中共轭"，"当且仅当它们作为群同构"。]

*"证明".* "先证明" (a)。"设" $Gamma subset.eq P B^times$ "是一个满足" $Gamma tilde.eq A_4$ "的子群"。"约化范数给出同态"
$Gamma arrow.r^(nrd) nrd(Gamma) subset.eq F^times slash F^(times 2)$，
"但" $A_4$ "没有指数为" $2$ "的非平凡同态像"，"所以"
$nrd(Gamma) subset.eq F^(times 2)$。
"因此"，$Gamma$ "在" $B^1/{plus.minus 1}$ "中有唯一提升"，"并且映射"
$B^1/{plus.minus 1} arrow.r B^times slash F^times$
"将该提升同构映射到" $Gamma$。"这就证明了第一个蕴含关系"；"其逆向蕴含由嵌入"
$P B^1 arrow.r P B^times$
"得到"。

"对于第二个蕴含关系"，"设" $i,j in B^1$ "生成" $P B^1$ "中" $A_4$ "的" $V_4$-"子群"（"即指数为" $3$、"同构于克莱因四元群的正规子群"）。"则"
$i,j n o t i n F^times$，"并且"
$i^2=-nrd(i)=-1=j^2$；
"同样地"，$(i j)^2=-1$ "蕴含"
$j i=-i j$。"由引理" 2.2.5，"我们得到"
$B tilde.eq (-1,-1 | F)$。
"逆向结论由赫尔维茨单位群" 11.2.4 "得到"。

"对于" (b)，"蕴含关系" $(=>)$ "是立即的"；"逆向蕴含关系" $(<=)$ "可通过取赫尔维茨单位并添加元素" $1+i$ "得到"，"正如" 11.5.4 "中所做"，"但此处要对标量取模"。"对于第二个陈述"，$B^1/{plus.minus 1}$ "中的一个" $4$ "阶元素提升为" $B^1$ "中的一个" $8$ "阶元素"，"因此其约化迹为"
$plus.minus sqrt(2) in F$；
"逆向结论再次由" 11.5.4 "中的显式构造得到"。

"对于" (c)，"论证类似"。"由于" $A_5$ "由其同构于" $A_4$ "的子群生成"，"我们可以应用" (a) "得到一个提升"；"再由约化迹得到"
$sqrt(5) in F$。

"唯一性陈述是习题" 32.5 "所要求证明的内容"。 □

== "习题"

"除非另有说明"，"设" $F$ "是一个数域"，"其整数环为" $R$；"设" $B$ "是" $F$ "上的一个四元数代数"，"且" $O subset.eq B$ "是一个" $R$-"序"。

#exer("32.1")["设" $F$ "是一个全实域"，"设" $K supset.eq F$ "是" $F$ "的一个全虚二次扩张"，"因此"
$K=F(sqrt(d))$，"其中" $d$ "是全负的"。"设" $S$ "是" $K$ "的整数环"。"考虑群同态"
$phi: S^times arrow.r S^times,quad u mapsto u/overline(u)$，
"其中" $overline(" ")$ "是" $K$ "的非平凡" $F$-"对合"。

(a) "证明若" $u in mu(S) R^times$，"则" $u in ker(phi)$。

(b) "证明对于所有" $u in S^times$，$phi(u)$ "都是一个单位根"。["提示"："它在所有复嵌入下都是绝对值为" $1$ "的代数整数"。]

(c) "令" $mu(S)$ "为" $S^times$ "的单位根子群"，"并令"
$psi:S^times arrow.r mu(S)/mu(S)^2$
"为由" $phi$ "诱导的映射"。"证明若" $u in ker(psi)$，"从而"
$phi(u)=zeta^2$，"其中" $zeta in mu(S)$，"则"
$zeta^(-1)u in R^times$。"证明"
$ker(psi)=mu(S)R^times$。

(d) "证明"
$[S^times:mu(S)R^times] le [S^times:S^1R^times] le 2$。

["指数" $[S^times:mu(S)R^times]$ "称为哈塞单位指数"。] ]

#exer("32.2")["设"
$B=(-1,-1 | bb(Q))$，
"并设" $O$ "是由" $i,j$ "生成的" $bb(Z)$-"序"。"证明"
$O[1/2]^times tilde.eq chevron.l 2,i,j,1+i chevron.r$，
"并将"
$O[1/2]^times/bb(Z)[1/2]^times$
"描述为" $Q_8$ "被" $bb(Z)/2bb(Z)$ "扩张的群"。]

#exer("32.3")["证明"
$frac([R^times _Omega:R^(times 2)], [R^times _Omega:nrd(O^times)])
=
[O^times:O^1R^times]
=
[nrd(O^times):R^(times 2)]$，
"其中" $R^times _Omega$ "是在" $B$ "分歧的无穷位处取正值的单位所成的子群"，"定义见" (32.2.6)。]

#exer("32.4")["设" $B$ "是域" $F$ "上的一个四元数代数"，"其中" $char(F) ne 2$；"设" $gamma,j in B^times$ "满足"
$j^(-1) gamma j=gamma^(-1)$。"通过考察约化范数与约化迹"，"证明"
$j^(-1) gamma j=overline(gamma)$（"参见引理" 32.6.1）。]

#exer("32.5")[▷ "证明命题" 32.7.1 "中的唯一性断言：证明" $P B^times$ "中任意两个同构的例外子群都由" $B^times$ "中的某个元素共轭；对" $B^1$ "也证明同样的结论。"]

#exer("32.6")["设" $Gamma le O_1$ "是极大有限子群。综合第" 11.2 "节、第" 11.5 "节和本章的结果，证明下列结论。"

(a) $Gamma$ "同构于下列群之一："
- "阶为" $2m$ "的循环群，其中" $m ge 1$"；"
- "阶为" $4m$ "的二元二面体群"（"双循环群"）$2D_(2m)$"，其中" $m ge 1$"；"
- "阶为" $24$ "的二元四面体群" $2T$"；"
- "阶为" $48$ "的二元八面体群" $2O$"；或"
- "阶为" $120$ "的二元二十面体群" $2I$"。"

"在后三种情形下，称" $Gamma$ "为例外群。"

(b) "若" $Gamma tilde.eq 2O$"，则" $F supset.eq bb(Q)(sqrt(2))$"；若" $Gamma tilde.eq 2I$"，则" $F supset.eq bb(Q)(sqrt(5))$"。"

(c) "若" $Gamma$ "是例外群，则" $B tilde.eq (-1, -1)_F$"。"]

#exer("32.7")["继续上一题，设" $B$ "是全定定的，因此" $F$ "是全实域。证明下列结论。"

(a) "若" $O_1$ "不含阶为" $4$ "的元素，则" $O_1$ "是循环群。"

(b) "若" $O_1$ "是四元群" $Q_8 tilde.eq 2D_4$ "或是例外群，则" $R[sqrt(-1)] h o o k a r r o w.r O$"，且" $discrd(O)$ "仅被整除" $2$ "的素数所整除。"

(c) "若" $O_1 tilde.eq 2D_(2m)$"，其中" $m ge 3$"，则" $R[sqrt(-1)]$ "和" $R[zeta_(2m)]$ "均嵌入" $O$"，且" $discrd(O)$ "仅被整除" $lambda_(2m)^2 - 4$ "的素数所整除，其中" $lambda_(2m) := zeta_(2m) + zeta_(2m)^(-1)$"。"]

#exer("32.8")["继续上一题，比较" $O^times$ "与" $O_1$"。"

(a) "证明" $[O^times : O_1] = 1, 2, 4$"。"["提示：使用习题" 32.1"。"]

(b) "证明若" $O_1 tilde.eq 2O$ "或" $2I$"，则" $O^times = O_1$"。"

(c) "证明若" $O_1 tilde.eq 2T$"，则" $[O^times : O_1] le 2$"；且等号成立当且仅当存在" $gamma in (1 + i)F^times sect O^times$"，使得" $nrd(gamma) n o t i n F^(times 2)$"。"

["关于涵盖所有情形的完整论述，见" V i g nér a s-G uéh o [V G74]"。"]]

"本章依据知识共享署名"—"非商业性使用" 4.0 "国际许可协议授权"（#link("http://creativecommons.org/licenses/by-nc/4.0/")）"。该协议允许任何非商业性使用、共享、改编、传播和复制，无论采用何种媒介或格式；但须恰当注明原作者和来源，提供指向知识共享许可协议的链接，并说明是否进行了修改。"

"本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非相关材料的署名说明另有注明。若某项材料不包含在本章的知识共享许可协议中，且你的预期用途不受法定法规允许，或超出了许可用途，则须直接向版权所有者取得许可。"
