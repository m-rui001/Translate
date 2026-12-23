#import "../style.typ": *


= 第37章　基本域

我们在第 35.1 节和第 36.6 节中看到，理解离散群 $Gamma$ 作用下一个良好的基本集，不仅有助于通过选取轨道代表元来直观地展示群的作用，对许多其他目的也至关重要，包括理解群本身的结构。本章将为等距变换离散群的作用，构造良好的基本域。

== 37.1　▷富克斯群的狄利克雷域

在本节中，我们先预览本章的结果在富克斯群情形下的特例。设 $Gamma subset.eq op("PSL")_2(bb(R))$ 是一个富克斯群；那么 $Gamma$ 是离散群，它通过等距变换在双曲平面 $bb(H)^2$ 上适当作用，其度量为 $rho(cdot, cdot)$，双曲面积为 $mu$。

一种自然的构造基本集的方法，能够给出 $bb(H)^2$ 的优美镶嵌：在每个轨道中选取离固定点 $z_0 in bb(H)^2$ 最近的点，如下所示。

#defn("37.1.1")[以 $z_0 in bb(H)^2$ 为中心的 $Gamma$ 的狄利克雷域定义为
$◊(Gamma; z_0) = {z in bb(H)^2 : rho(z, z_0) le rho(gamma z, z_0) " for all " gamma in Gamma}$.]

随着群 $Gamma$ 的变化，我们省略对 $Gamma$ 的依赖，常简记为 $◊(z_0) = ◊(Gamma; z_0)$。

*37.1.2.* 集合 $◊(z_0)$ 是如下交集：
#eqn("37.1.3")[$◊(z_0) = b i g c a p_(gamma in Gamma) H(gamma; z_0)$]
其中
#eqn("37.1.4")[$H(gamma; z_0) := {z in bb(H)^2 : rho(z, z_0) le rho(gamma z, z_0) = rho(z, gamma^(-1) z_0)}$].
特别地，由于每个 $H(gamma; z_0)$ 都是闭集，我们由式 (37.1.3) 得出 $◊(z_0)$ 是闭集。

集合 $H(gamma; z_0)$ 还可以作如下描述。若 $z_0 = gamma^(-1) z_0$，则 $H(gamma; z_0) = bb(H)^2$。因此，设 $z_0 ne gamma^(-1) z_0$。由习题 33.8，$H(gamma; z_0)$ 是一个（半个！）半平面，由所有离 $z_0$ 不比离 $gamma^(-1)z_0$ 远的点组成；而且 $H(gamma; z_0)$ 是凸的：若两个点位于该半平面中，则它们之间的测地线段也位于其中。其边界
$b d H(gamma; z_0) = L(gamma; z_0) := {z in bb(H)^2 : rho(z, z_0) = rho(z, gamma^(-1)z_0)}$
是从 $z_0$ 到 $gamma^(-1)z_0$ 的测地线段的垂直平分测地线，如图 37.1.5 所示。

#fig("37.1.5")[半平面 $H(gamma; z_0)$ 及其边界 $L(gamma; z_0)$]

根据 37.1.2 中的描述，狄利克雷域的示意图如图 37.1.6。

#fig("37.1.6")[狄利克雷域示意图]

我们见过的基本集实际上都是狄利克雷域的例子。

#ex("37.1.7")[我们断言，以 $z_0 = 2i$ 为中心的 $Gamma = op("PSL")_2(bb(Z))$ 的狄利克雷域，正是第 35.1 节中引入的 $Gamma$ 的基本集，即
#eqn("37.1.8")[$◊(Gamma; z_0) = ◊(2i) = {z in bb(H)^2 : abs("Re " z) le 1/2, quad abs(z) ge 1}$].]
回忆 $Gamma$ 的生成元 $S,T in Gamma$，满足 $S z = -1/z$ 且 $T z = z + 1$。由式 (33.5.3)，
$cosh rho(z, 2i) = 1 + frac(abs(z - 2i)^2, 4 "Im " z)$。

设 $z in bb(H)^2$。显然，
#eqn("37.1.9")[$rho(z, 2i) le rho(T z, 2i) equiv "Re " z ge -1/2$]
换句话说，
$H(T; 2i) = {z in bb(H)^2 : "Re " z ge -1/2}$。
类似地，$H(T^(-1); 2i) = {z in bb(H)^2 : "Re " z le 1/2}$。等价地，$2i$ 与 $2i plus.minus 1$ 之间的测地线的垂直平分线是直线 $"Re " z = plus.minus 1/2$。

同样地，我们得到
$rho(z, 2i) le rho(S z, 2i) equiv frac(abs(z - 2i)^2, "Im " z) le frac(abs((-1/z) - 2i)^2, "Im "(-1/z)) = frac(4 abs(z)^2 abs(z - i/2)^2, abs(z)^2 "Im " z)$
$equiv abs(z - 2i)^2 le 4 abs(z - i/2)^2$
因此
#eqn("37.1.10")[$rho(z, 2i) le rho(S z, 2i) equiv abs(z) ge 1$]
且 $H(S; 2i) = {z in bb(H)^2 : abs(z) ge 1}$。从几何上看，$2i$ 与 $S(2i) = (1/2)i$ 之间的测地线沿虚轴，其中点为 $i$，因此垂直平分测地线 $L(S; 2i)$ 是单位半圆。

于是，由式 (37.1.9)–(37.1.10) 直接得到式 (37.1.8) 中的包含关系 ($subset.eq$)。反过来，我们证明内部的包含关系 ($supset.eq$)——由于 $◊(2i)$ 是闭集，这就推出完整的包含关系。设 $z in bb(H)^2$ 满足 $abs("Re " z) < 1/2$ 且 $abs(z) > 1$，并假设 $z n o t i n ◊(2i)$；那么存在 $gamma in op("PSL")_2(bb(Z))$，使得 $z' = gamma z$ 且 $rho(z', 2i) < rho(z, 2i)$。不失一般性（将 $z'$ 替换为 $S z'$ 或 $T z'$），我们可以假设 $abs("Re " z') le 1/2$ 且 $abs(z') ge 1$；但由引理 35.1.10 得 $z' = z$，矛盾。

（注意，对所有 $t in bb(R)_(>0)$ 且 $t > 1$，同一论证对 $z_0 = t i$ 也成立。）

有了这个例子，我们看到狄利克雷域具有相当良好的结构。为更精确地表述这一点，我们将基本集的概念（定义 34.1.14）作如下加强。

#defn("37.1.11")[若对每个紧集 $K subset.eq bb(H)^2$，仅有有限多个 $gamma in Gamma$ 满足 $gamma K sect ◊ ne emptyset$，则称 $Gamma$ 的基本集 $◊$ 是局部有限的。

对作用 $Gamma c u r v e a r r o w bb(H)^2$，$Gamma$ 的基本域是满足 $mu(b d ◊) = 0$ 的基本集 $◊ subset.eq bb(H)^2$。]

本节的第一个主要结果如下（定理 37.5.3）。

#thm("37.1.12")[设 $z_0 in bb(H)^2$ 满足 $Stab_Gamma(z_0) = {1}$。那么狄利克雷域 $◊(Gamma; z_0)$ 是 $Gamma$ 的连通、凸、局部有限基本域，且边界由测地线组成。]

所谓边界由测地线组成，是指边界 $b d ◊(z_0)$ 是有限或可数个测地线段的并。再看定理的假设：对于紧集 $K subset.eq bb(H)^2$，仅有有限多个点 $z in K$ 满足 $Stab_Gamma(z) ne {1}$。事实上，仅有有限多个 $gamma in Gamma$ 满足 $gamma K sect K ne emptyset$（因为 $Gamma$ 是离散的），而每个这样的 $gamma ne 1$ 在 $bb(H)^2$ 中至多有一个不动点（引理 33.4.6）。

== 37.2　▷福特域

本节我们在单位圆盘 $D^2$ 中重新诠释狄利克雷域，因为在这个模型中计算距离和将其可视化都更方便。设 $z_0 in bb(H)^2$。我们应用映射 (33.7.3)
$phi: bb(H)^2 arrow.r D^2, quad w = frac(z - z_0, z - overline(z_0))$
将 $z_0$ 映到 $phi(z_0) = w_0 = 0$。于是由式 (33.7.6)，
#eqn("37.2.1")[$rho(w, 0) = log(frac(1 + abs(w), 1 - abs(w))) = 2 tanh^(-1) abs(w)$]
是 $abs(w)$ 的递增函数。

#ex("37.2.2")[例 37.1.7 中的狄利克雷域在 $D^2$ 中如图 37.2.3 所示（其中 $z_0 = 2i$）。]

#fig("37.2.3")[$D^2$ 中的狄利克雷域]

设 $Gamma subset.eq op("PSL")_2(bb(R))$ 是一个富克斯群，并回忆 33.7.8；为简化记号，我们将 $Gamma$ 与 $Gamma_phi$ 等同。类似地，我们定义以 $w_0 in D^2$ 为中心的富克斯群 $Gamma$ 的狄利克雷域 $◊(w_0)$；若 $phi(z_0) = w_0$，则
$phi(◊(z_0)) = ◊(w_0) subset.eq D^2$。
特别地，定理 37.1.12 对 $◊(w_0) subset.eq D^2$ 同样成立。

为简单起见（且不失一般性），我们只考虑 $w_0 = 0$ 的情形。于是由式 (37.2.1)，
#eqn("37.2.4")[$◊(Gamma; 0) = {w in D^2 : abs(w) le abs(gamma w) " for all " gamma in Gamma}$].

设
$g = mat(d, c; overline(c), overline(d)) in PSU(1, 1) c u r v e a r r o w D^2$
其中 $c, d in bb(C)$ 且满足 $abs(d)^2 - abs(c)^2 = 1$。

*37.2.5.* 现在我们继续对集合 (37.2.4) 给出一个简洁的描述。由 (37.2.1)，有 $rho(w,0) le rho(g w,0)$ 当且仅当
#eqn("37.2.6")[$abs(w) le abs((d w + c)/(c w + d))$]
展开 (37.2.6)，并稍作耐心计算（习题 37.5），可见这等价于
$ abs(c w + d) ge 1 。$

不过，我们也可以如下更概念性地推导这一点。$D^2$ 上的双曲度量（定义 33.7.1）是不变的，因此
$ d s = abs(d w)/(1 - abs(w)^2) = abs(d(g w))/(1 - abs(g w)^2) = d s' ，$
所以由链式法则，
$ abs(d g/d w(w)) = ((1 - abs(g w)^2)/(1 - abs(w)^2)) 。$
于是
#eqn("37.2.7")[$abs(w) le abs(g w) arrow.r abs(d g/d w(w)) = 1/abs(c w + d)^2 le 1 arrow.r abs(c w + d) ge 1$]

等价关系 (37.2.7) 还给出 $rho(w,0) = rho(g w,0)$ 当且仅当 $d g/d w(w) = 1$，也就是说，$g$ 在点 $w$ 处作为欧氏等距变换作用（在欧氏度量下保持切向量的长度）。因此，我们得到如下定义。

#defn("37.2.8")[
等距圆 $I(g)$ 定义为
$ I(g) = { w in bb(C) : d g/d w(w) = 1 } = { w in bb(C) : abs(c w + d) = 1 } 。$
]

当且仅当 $g(0)=0$ 时 $c=0$，而这又当且仅当 $g in op("Stab")_(op("PSU")(1,1))(0)$。在此情形下，$g w = (d/bar(d)) w$，其中 $abs(d/bar(d))=1$，即为绕原点的旋转。否则，$c ne 0$，此时 $I(g)$ 是半径为 $1/abs(c)$、中心为 $-d/c in bb(C)$ 的圆。

*37.2.9.* 总结而言，对于所有 $g in "PSU"(1,1)$，都有
$ rho(w,0) < rho(g w,0) $ 当且仅当 $w in e x t(I(g))$；
$ rho(w,0) = rho(g w,0) $ 当且仅当 $w in I(g)$；
$ rho(w,0) > rho(g w,0) $ 当且仅当 $w in i n t(I(g))$。

特别地，
$ ◊(Gamma;0) = c l( union_(gamma in Gamma setminus "Stab"_Gamma(0)) e x t(I(gamma)) ) 。$

这一刻画归功于 Ford [For72, Theorem 7, §20]。

将狄利克雷域描述为等距圆外部的交集是 Ford 的工作，因此我们把以 $0$ 为中心的 $D^2$ 中的狄利克雷域称为 Ford 域，如图 37.2.10 所示。

#fig("37.2.10")[一个典型的 Ford 域]

*注 37.2.11.* 在对应 $H^2 arrow.r D^2$ 的映射下，等距圆的原像对应于相应的垂直平分线；这正是使用 $D^2$ 所带来的简化（映射 $varphi$ 是双曲等距变换，而等距圆则由欧氏条件定义）。

== 37.3　生成元与关系

继续讨论以富克斯群为重点的第三个、也是最后一个概览小节，我们考察富克斯群 $Gamma$ 的结构。更多内容参见 Beardon [Bea95, §9.3] 与 Katok [Kat92, §3.5]。

令 $◊ = ◊(Gamma;z_0)$ 为以 $z_0 in H^2$ 为中心的狄利克雷域。狄利克雷域的局部有限性带来如下定理（定理 37.4.2）。

#thm("37.3.1")[
$Gamma$ 由集合
$ { gamma in Gamma : ◊ i n t e r s e c t gamma ◊ ne emptyset } $
生成。
]

因此，由定理 37.3.1，为了找出生成元，我们必须在由 $◊$ 给出的镶嵌中寻找“重叠”。若 $z in ◊ i n t e r s e c t gamma ◊$，其中 $gamma in Gamma setminus {1}$，则存在 $z,z' in ◊$ 使得 $z=gamma z'$，从而
#eqn("37.3.2")[$rho(z,z_0) le rho(gamma^(-1) z,z_0) = rho(z',z_0) le rho(gamma z',z_0) = rho(z,z_0)$]
（两次应用 $◊$ 的定义性质），所以等号成立，并且（见 (37.1.2)）$z in b d(◊)$。由于 $◊$ 的边界是测地的，为了理解生成元，我们应当整理沿 $◊$ 的测地边界所给出的匹配。

在方便时，我们将继续在 $H^2$ 与 $D^2$ 之间来回转换。

*37.3.3.* 一条边是形如 $◊ i n t e r s e c t gamma ◊$ 的正长度测地线段，其中 $gamma in Gamma setminus {1}$。如果两条边在 $D^2$ 中相交，则交点称为 $◊$ 的一个顶点；等价地，顶点是形如
$ ◊ i n t e r s e c t gamma ◊ i n t e r s e c t gamma' ◊ $
的单点，其中 $gamma,gamma' in Gamma$。

不过，我们作如下约定（以简化下面的论证）：如果 $L = ◊ i n t e r s e c t gamma ◊$ 是 $◊$ 的一个极大测地子集，且 $gamma^2 = 1$，或者等价地，$gamma L=L$，那么 $gamma$ 固定 $L$ 的中点；我们把 $L$ 看作两条边的并，这两条边在等于该中点的顶点处相交。当 $gamma^2 ne 1$ 时，将一条边表示为 $◊ i n t e r s e c t gamma ◊$ 的方式是唯一的。

由于 $◊$ 是局部有限的，所以在一个紧邻域内只有有限多个顶点（习题 37.7）。

理想顶点是 $◊$ 在 $D^(2 *)$ 中的闭包中的一点，它是 $D^(2 *)$ 中两条边的闭包的交点，如图 37.3.4 所示。

#fig("37.3.4")[一个顶点与一个理想顶点]

*37.3.5.* 令 $S$ 表示 $◊$ 的边集。我们在 $S$ 上定义带标记的等价关系
#eqn("37.3.6")[$P = { (gamma,L,L^*) : L^* = gamma(L) } subset.eq Gamma times (S times S)$]。

我们称 $P$ 为一个边配对，如果 $P$ 将 $S$ 划分成成对的集合，并以 $G(P)$ 表示 $P$ 在 $Gamma$ 上的投影。由于 $(gamma,L,L^*) in P$ 蕴含 $(gamma^(-1),L^*,L) in P$，所以 $G(P)$ 在取逆下封闭。

#lem("37.3.7")[
狄利克雷域 $◊$ 具有一个边配对 $P$。
]

*证明.* 设 $L$ 是一条边，且 $L subset.eq ◊ i n t e r s e c t gamma ◊$，其中 $gamma$ 是唯一的元素。回忆 37.3.3 中的约定：若 $gamma^2 ne 1$，则等号成立，并且
$ gamma^(-1) L = ◊ i n t e r s e c t gamma^(-1) ◊ = L^* ne L ，$
所以由唯一性，$L$ 的等价类只包含 $L,L^*$。若 $gamma^2=1$，则 $L$ 在 $gamma$ 的不动点处与 $gamma L=L^*$ 相交；同样，$L$ 的等价类只包含 $L,L^*$。在两种情形下，我们都得到 $P$ (37.3.6) 是一个边配对。□

*37.3.8.* 现在我们给出点 $w in b d(◊)$ 邻域中 $◊$ 的一个标准图景。

由于 $◊$ 是局部有限的，$w$ 存在一个开邻域，并且存在有限多个互不相同的 $delta_0,delta_1, ...,delta_n in Gamma$，其中 $delta_0=1$，使得
$ U subset.eq union_(i=0)^n delta_i ◊ $
且对所有 $i$ 都有 $w in delta_i ◊$。如有必要缩小 $U$，我们可以假设 $U$ 不含除 $w$ 外的任何顶点，并且不与 $delta_i ◊$ 的任何边相交，除非该边包含 $w$。因此，我们得到如图 37.3.9 所示的图景。

当 $n=1$ 时，$w$ 既可能是顶点（$delta_1$ 的不动点），也可能不是顶点。

#fig("37.3.9")[标准图景]

*37.3.10.* 令 $v=v_1$ 为 $◊$ 的一个顶点。$v$ 邻域中的标准图景可重新解释为图 37.3.11。

#fig("37.3.11")[$v$ 邻域中的标准图景]

设 $L_1$ 为从内部沿顺时针方向经过 $v_1$ 的边。根据边配对（引理 37.3.7），存在与之配对的边 $L_1^*$，使得 $L_1^* = gamma_1 L_1$，其中 $gamma_1 in Gamma(P)$。（事实上，此时 $L_1 = ◊ sect gamma_1^(-1) ◊$，且 $L_1^* = ◊ sect gamma_1 ◊$。）令 $v_2 = gamma_1 v_1$。那么 $v_2$ 是 $◊$ 的一个顶点，因此也属于另一条边 $L_2$。如此继续，令 $v_(i+1) = gamma_i v_i$；由局部有限性，经过有限步后，我们会到达最后一条边 $L_m^*$，其下一个顶点为 $v_m = v_1$。

从标准图示（图 37.3.9）可见，$delta_1 = gamma_1^(-1)$；归纳地，$delta_i = (gamma_i cdot dots cdot gamma_1)^(-1)$，因为 $(gamma_i cdot dots cdot gamma_1)(v_1) = v_(i+1)$。因此，对于 $i = 0, dots, m - 1$，有 $gamma_(i+1) = delta_(i+1)^(-1) delta_i$。令 $delta = delta_m$。那么 $delta(v) = v$，且 $delta$ 以 $v$ 为不动点作逆时针双曲旋转，而 $m$ 是具有此性质的最小非零指标。由此可知，对于所有 $0 le j le n$，写成 $j = q m + i$，其中 $q ge 0$ 且 $0 le i < m$，则 $delta^j = delta^(q m) delta^i$；特别地，$m | (n + 1)$。类似地，$◊ sect Gamma_(v_1) = {v_1, dots, v_(m-1)}$。

令 $e = (n + 1)/m$。那么 $delta^e = 1$；我们称此关系为顶点 $v$ 的顶点循环关系。若 $v' = gamma v$，则 $v'$ 的顶点循环关系是共轭关系 $(gamma^(-1) delta gamma)^e = gamma^(-1) delta^e gamma = 1$。令 $R(P)$ 为由 $◊$ 中顶点的 $Gamma$-轨道所产生的循环关系（共轭类）集合。

*例 37.3.12.* 我们计算 $Gamma = op("PSL")_2(bb(Z))$ 的循环关系集合 $R(P)$。$◊$ 的两个 $Gamma$-顶点轨道分别由 $i$ 和 $rho$ 代表。顶点 $i$ 是 $delta_1 = S$ 的不动点，于是得到顶点循环关系 $S^2 = 1$，并且 $S = S^(-1)$。

#fig("37.3.13")[顶点 $rho$ 处的循环关系]

在顶点 $rho$ 处，我们有如图 37.3.13 所示的图示。我们得到 $delta_1 = T^(-1)$，且 $delta = delta_2 = T^(-1) S$，而 $e = 6/2 = 3$，所以 $delta^3 = (T^(-1) S)^3 = 1$。取逆（于是 $delta^(-1)$ 对应顺时针方向），得到关系 $(S T)^3 = 1$。

#prop("37.3.14")[集合 $G(P)$ 生成 $Gamma$，且 $R(P)$ 是一组定义关系。换言之，以 $G(P)$ 为生成元的自由群模去由关系 $R(P)$ 生成的正规子群后，经自然求值映射同构于 $Gamma$。]

*证明.* 令 $Gamma^* le Gamma$ 为由 $G(P)$ 生成的子群。由定理 37.3.1，我们只需证明：若 $◊ sect gamma ◊ ne emptyset$，则 $gamma in Gamma^*$。取 $w in ◊ sect gamma ◊$，其中 $gamma in Gamma - {1}$。参见标准图示（见图 37.3.8）；我们有 $gamma = delta^j$。对于所有 $i = 0, 1, dots, n$，交集 $delta^i ◊ sect delta^(i+1) ◊$ 是 $delta^(i+1) ◊$ 的一条边，因此 $◊ sect delta_(i+1)^(-1) delta_i ◊$ 是 $◊$ 的一条边，从而 $delta_(i+1)^(-1) delta_i in G(P)$ 是一个边配对元素。由于 $delta_0 = 1$，归纳可得对所有 $i$ 都有 $delta_i in Gamma^*$，所以 $gamma = delta_j in Gamma^*$，如所求。

现在转向关系，并给出一种算法方法，将一个关系改写为顶点循环关系。设 $gamma_1 gamma_2 cdots gamma_k = 1$ 是一个关系，其中每个 $gamma_i in G(P)$，并令 $z_i = (gamma_1 cdots gamma_i) z_0$，$i = 1, dots, k$。正因为 $gamma_1 in G(P)$，$◊$ 与 $gamma_1 ◊$ 有一条公共边；又因为 $◊$ 连通，我们可以沿相应的边画出路径 $z_0 arrow.r z_1$。如此继续，最终得到一条路径 $z_0 arrow.r z_k = z_0$，即一个闭环，如图 37.3.15 所示。

#fig("37.3.15")[一个闭环]

令 $V$ 为 $◊$ 的顶点的 $Gamma$-轨道与该闭环内部的交集；由局部有限性，这个交集是有限集。我们对其基数作归纳。证明归结为这样一个事实：由于 $H^2$ 单连通，这个闭环可以收缩到由顶点循环关系得到的顶点周围的闭环上。

若路径 $z_0 arrow.r z_1$ 与路径 $z_(k-1) arrow.r z_k = z_0$ 穿过同一条边，则 $z_1 = z_(k-1)$，从而 $gamma_k^(-1) = gamma_1$，因为 $Stab_Gamma(z_0) = {1}$（见图 37.3.16）。

#fig("37.3.16")[化简关系：设置]

将该关系以 $gamma_1$ 作共轭，并在必要时重复此操作，我们可以假设 $gamma_k^(-1) ne gamma_1$，因而 $z_(k-1) ne z_1$；集合 $V$ 经共轭后大小不变。特别地，若 $V$ 为空，这就说明原关系共轭于平凡关系。

否则，路径 $z_0 arrow.r z_1$ 穿过一条边，且这条边上有唯一一个顶点 $v$ 位于闭环内部（沿逆时针方向考察）；见图 37.3.17。

#fig("37.3.17")[化简关系：使用顶点循环关系]

顶点 $v$ 处的循环关系 $delta^e = 1$ 描出一个围绕 $v$ 的闭环；不失一般性，可设 $delta^e = alpha gamma_1$，其中 $alpha$ 是由 $G(P)$ 中元素组成的一个字。因此，将此关系代入起始关系，得到关系 $gamma_2 cdots gamma_k alpha^(-1) delta^e$，其内部顶点少了一个；由归纳法即得结论。□

在第 37.5 节中，我们将考察命题 37.3.14 的一个部分逆命题，该命题由庞加莱提出：给定一个满足某些条件、带有边配对的凸双曲多边形，则存在一个富克斯群 $Gamma$，使该多边形成为一个基本域。

== 37.4　狄利克雷域

现在我们在一般情形下考察狄利克雷基本域的构造。设 $(X, rho)$ 是一个完备、局部紧的测地空间。特别地，$X$ 连通；由霍普夫–里诺定理（见定理 33.2.9），$X$ 中的闭球是紧的。

设 $Gamma$ 是一个离散群，它在 $X$ 上适当作用。从一开始，我们就证明第一个重要结果：基于一个具有基本有限性性质的基本集，为群给出一组生成元。

*定义 37.4.1.* 设 $A subset.eq X$。若对每个紧集 $K subset X$，只有有限多个 $gamma in Gamma$ 满足 $gamma K sect A ne emptyset$，则称 $A$ 对 $Gamma$ 局部有限。

局部有限基本集的价值由下述定理说明。

#thm("37.4.2")[设 $◊$ 是 $Gamma$ 的一个局部有限基本集。那么 $Gamma$ 由集合生成：
#eqn("37.4.3")[${gamma in Gamma : ◊ sect gamma ◊ ne emptyset}$]]

*证明.* 令 $Gamma^* le Gamma$ 为由式 (37.4.3) 中元素生成的 $Gamma$ 的子群。我们要证明 $Gamma^* = Gamma$。

对于所有 $x in X$，由定理 37.4.18，存在 $gamma in Gamma$ 使得 $gamma x in ◊$。若另有 $gamma' in Gamma$ 满足 $gamma' x in ◊$，则
$ gamma' x in ◊ sect gamma' gamma^(-1) ◊ $
因此 $gamma' gamma^(-1) in Gamma^*$，特别地，$Gamma^* gamma = Gamma^* gamma'$。这样，对于任意满足 $gamma x in ◊$ 的 $gamma in Gamma$，我们定义映射
#eqn("37.4.4")[$f : X arrow.r Gamma^* backslash Gamma \
x mapsto Gamma^* gamma$]
其中 $gamma in Gamma$ 且 $gamma x in ◊$。

现在证明 $f$ 局部常值。取 $x in X$。由于 $◊$ 局部有限，对于每个包含 $x$ 的紧邻域 $K$，我们可以将其写成一个有限并 $K subset.eq union_i gamma_i ◊$；并且通过缩小 $K$，可假设对所有 $i$ 都有 $x in gamma_i ◊$。特别地，对于任意 $i$，$f(x) = Gamma^* gamma_i^(-1)$。但若 $y in K$，则对某个 $i$ 有 $y in gamma_i ◊$，因此 $f(y) = Gamma^* gamma_i^(-1) = f(x)$。于是 $f$ 局部常值。

但 $X$ 连通，所以每个局部常值函数实际上都是常值的；因此 $f$ 只取值 $Gamma^*$。取 $gamma in Gamma$，并令 $x in ◊$。那么
$ Gamma^* = f(x) = f(gamma^(-1) x) = Gamma^* gamma $
所以 $gamma in Gamma^*$，证明完成。□

我们现在要寻找具有其他良好性质的局部有限基本集：在每个 $Gamma$-轨道中，我们选取离固定点 $x_0 in X$ 最近的点。因此首先要理解这些半空间交集的基本局部性质（如式 (37.1.2)）。

*37.4.5.* 对于 $x_1, x_2 in X$，定义闭莱布尼茨半空间
#eqn("37.4.6")[$H(x_1, x_2) = {x in X : rho(x, x_1) le rho(x, x_2)}.$]
若 $x_1 = x_2$，则 $H(x_1, x_2) = X$。若 $x_1 ne x_2$，则 $H(x_1, x_2)$ 由那些到 $x_1$ 的距离不大于到 $x_2$ 的距离的点组成，因此
#eqn("37.4.7")[$"int" H(x_1, x_2) = {x in X : rho(x, x_1) < rho(x, x_2)}.$]
并且
$ "bd" H(x_1, x_2) = L(x_1, x_2) = {x in X : rho(x, x_1) = rho(x, x_2)} $
称为 $x_1$ 与 $x_2$ 之间的双曲超平面平分线（或等距超平面、分隔面）。

*注 37.4.8.* 遗憾的是，在这种一般性下，双曲超平面平分线不一定是测地线（习题 37.10）。

*定义 37.4.9.* 若对每个 $x in A$，连接 $x$ 与 $x_0$ 的测地线都包含于 $A$，则称集合 $A subset.eq X$ 关于 $x_0 in A$ 星形。

星形集 $A$ 是路径连通的，因此也是连通的。

#lem("37.4.10")[莱布尼茨半平面 $H(x_1, x_2)$ 关于 $x_1$ 星形。]

*证明.* 取 $x in H(x_1, x_2)$，并令 $y$ 为从 $x$ 到 $x_1$ 的唯一测地线上的一点。那么
$ rho(x_1, y) + rho(y, x) = rho(x_1, x). $
若 $y n o t i n H(x_1, x_2)$，则 $rho(x_2, y) < rho(x_1, y)$，于是
$ rho(x_2, x) le rho(x_2, y) + rho(y, x) < rho(x_1, y) + rho(y, x) = rho(x_1, x) $
这与 $x in H(x_1, x_2)$ 矛盾。因此 $y in H(x_1, x_2)$，如所求。□

现在令 $x_0 in X$。

*定义 37.4.11.* 以 $x_0 in X$ 为中心的 $Gamma$ 的狄利克雷域定义为
$ ◊(Gamma; x_0) = {z in X : rho(x, x_0) le rho(gamma x, x_0) " for all " gamma in Gamma}. $
我们常简写为 $◊(x_0) = ◊(Gamma; x_0)$。

*37.4.12.* 由于 $rho(gamma x, x_0) = rho(x, gamma^(-1) x_0)$，
$ ◊(x_0) = sect_(gamma in Gamma) H(x_0, gamma^(-1) x_0); $
每个半空间都是闭的，且关于 $x_0$ 星形，所以 $◊(x_0)$ 也具有这些性质。特别地，$◊(x_0)$ 连通。

== 37.4　狄利克雷域

狄利克雷域满足如下基本有限性性质。

#lem("37.4.13")[
若 $A subset.eq X$ 是有界集，则对于除有限多个 $gamma in Gamma$ 之外的所有 $gamma$，都有 $A subset.eq H(gamma; x_0)$。

特别地，对于所有 $x in X$，除有限多个 $gamma in Gamma$ 之外，都有 $x in H(gamma; x_0)$。

]

*证明.* 由于 $A$ 有界，
$ sup({rho(x, x_0) : x in A}) = r < infinity 。$

由定理 34.5.1，轨道 $Gamma x_0$ 是离散的，且 $abs(Stab_Gamma(x_0)) < infinity$；又因为闭球按假设是紧的，所以满足
$ rho(gamma x_0, x_0) = rho(x_0, gamma^(-1) x_0) le 2r $
的 $gamma in Gamma$ 只有有限多个。对于其余的 $gamma in Gamma$ 以及所有 $x in A$，有
$ rho(x, gamma^(-1) x_0) ge rho(x_0, gamma^(-1) x_0) - rho(x, x_0) > 2r - r = r ge rho(x, x_0) ，$
因此 $x in H(gamma; x_0)$，如图 37.4.14 所示。□


#fig("37.4.14")[有界集 $A$ 与 $x_0$ 的轨道]

*37.4.15.* 以类似于引理 37.4.13 的方式可以证明（习题 37.8）：如果 $K$ 是紧集，那么只有有限多个 $gamma in Gamma$ 使得 $K intersection L(gamma; x_0)$ 非空。

#lem("37.4.16")[
我们有
$ i n t(◊(x_0)) = {x in ◊ : rho(x, x_0) < rho(gamma x, x_0) " for all " gamma in Gamma - Stab_Gamma(x_0)} 。$

由引理 37.4.16 可知，当且仅当存在 $gamma in Gamma - Stab_Gamma(x_0)$ 使得
$ rho(x, x_0) = rho(gamma x, x_0) ，$
才有 $x in b d ◊(x_0)$。
]

*证明.* 设 $x in ◊$，并令 $U$ 是 $x$ 的一个有界开邻域。由引理 37.4.13，对于除有限多个 $gamma in Gamma$ 之外的所有 $gamma$，都有 $U subset.eq H(gamma; x_0)$，因而
$ U intersection ◊ = U intersection_i H(x_0, gamma_i^(-1) x_0) ，$
其中交集取遍有限多个满足 $gamma_i n o t i n Stab_Gamma(x_0)$ 的 $gamma_i in Gamma$，如图 37.4.17 所示。

#fig("37.4.17")[$U$ 的邻域]

于是
$ U intersection i n t(◊) = U intersection_i i n t H(x_0, gamma_i^(-1) x_0) 。$

引理由式 (37.4.7) 得证。□

本章的第一个主要结果如下。

#thm("37.4.18")[
设 $x_0 in X$，并假设 $Stab_Gamma(x_0) = {1}$。则 $◊(Gamma; x_0)$ 是 $Gamma$ 的一个局部有限基本集，它关于 $x_0$ 呈星形，且其边界由超平面平分面组成。

具体地，对于一个有界集 $A$，由引理 37.4.13，
$ A intersection b d ◊(Gamma; x_0) subset.eq union_i L(x_0, gamma_i x_0) ，$
其中 $gamma_i in Gamma - {1}$ 只有有限多个。
]

*证明.* 记 $◊ = ◊(x_0)$。我们在 37.4.12 中看到，$◊$ 关于 $x_0$ 是（闭的）星形集。

现在证明 $X = union_(gamma in Gamma) gamma ◊$。设 $x in X$。轨道 $Gamma x$ 是离散的，因此距离
#eqn("37.4.19")[$rho(Gamma x, x_0) = inf({rho(gamma x, x_0) : gamma in Gamma})$]
在某个点 $gamma x in ◊$ 处取得最小值，其中 $gamma in Gamma$。因此 $◊(x_0)$ 至少包含每个 $Gamma$-轨道中的一个点，进而 $◊$ 是一个基本集。

现在引用引理 37.4.16。由于 $X$ 完备，该引理推出 $c l(i n t(◊)) = ◊$。并且对于所有 $gamma in Gamma - {1}$，都有 $i n t(◊) intersection i n t(gamma ◊) = emptyset$，因为若 $x, gamma x in i n t(◊)$ 且 $gamma ne 1$，则
#eqn("37.4.20")[$rho(x, x_0) < rho(gamma x, x_0) < rho(gamma^(-1)(gamma x), x_0) = rho(x, x_0)$]，

矛盾。

最后证明 $X$ 是局部有限的。只需对以 $x_0$ 为中心、半径为 $r in bb(R)_(ge 0)$ 的闭圆盘 $K subset.eq X$ 检验即可。假设 $gamma K$ 与 $◊$ 相交，其中 $gamma in Gamma$；则按定义，存在 $x in ◊$ 使得 $rho(x_0, gamma^(-1)x) le r$。于是
$ rho(x_0, gamma^(-1)x_0) le rho(x_0, gamma^(-1)x) + rho(gamma^(-1)x, gamma^(-1)x_0) le r + rho(x, x_0) 。$
由于 $x in ◊$，我们有 $rho(x, x_0) le rho(gamma^(-1)x, x_0) le r$，所以
$ rho(x_0, gamma^(-1)x_0) le r + r = 2r 。$

如图 37.4.21 所示。

#fig("37.4.21")[$◊$ 是局部有限的并且呈星形]

出于与引理 37.4.13 中相同的理由，这种情况对于 $gamma in Gamma$ 只能有有限多个。□

#rem("37.4.22")[狄利克雷域有时也称为 Voronoi 域。]

== 37.5　双曲狄利克雷域

现在专门考虑 $X = H$ 的情形，其中 $H = H^2$ 或 $H = H^3$，并带有体积 $mu$；相应地，$Gamma$ 是富克斯群或克莱因群。

#defn("37.5.1")[
对于 $Gamma$ 在 $X$ 上的作用，一个基本域是满足 $mu(b d ◊) = 0$ 的连通基本集 $◊ subset.eq X$。

（在拓扑学中，域有时被定义为开连通集；也有人使用闭域，而我们的基本域正是这一类。）
]

现在转向这一背景下的狄利克雷域。

*37.5.2.* 在定理 37.4.18 中，假设 $Stab_Gamma(z_0) = {1}$ 是一个非常温和的假设。如果 $K$ 是紧集，那么由于 $◊$ 是局部有限的，当 $H = H^2$ 时，$K$ 中满足 $Stab_Gamma(z) ne {1}$ 的点构成一个有限点集；当 $H = H^3$ 时，这些点构成一个有限点集以及有限条测地轴。

尽管有 37.5.2，我们仍证明定理 37.4.18 的一个稍强且更有用的版本如下。若 $Gamma_0 = Stab_Gamma(z_0)$ 非平凡，我们就将狄利克雷域与 $Gamma_0$ 的一个基本集相交来加以修改；最简单的做法是选取另一个不被 $Gamma_0$ 中任何元素固定的点，然后取交集。

#thm("37.5.3")[
设 $z_0 in H$，令 $Gamma_0 = Stab_Gamma(z_0)$，并令 $u_0 in H$ 满足 $Stab_(Gamma_0)(u_0) = {1}$。则
$ ◊(Gamma; z_0) intersection ◊(Gamma_0; u_0) $
是 $Gamma$ 的一个连通、凸、局部有限的基本域，并且在 $H$ 中具有测地边界。
]

*证明.* 记
$ ◊ = ◊(Gamma; z_0) intersection ◊(Gamma_0; u_0) 。$

首先证明 $z_0 in ◊$：我们有 $z_0 in ◊(Gamma; z_0)$，并且由定理 37.4.18，$◊(Gamma_0; u_0)$ 是 $Gamma_0$ 的基本集，因此存在 $gamma_0 in Gamma_0$ 使得
$ gamma_0 u_0 = u_0 in ◊(Gamma_0; u_0) 。$

现在证明 $◊$ 是 $Gamma$ 的基本集。首先证明 $H = union_(gamma in Gamma) gamma ◊$。设 $z in H$，并取 $gamma in Gamma$，使得 $rho(gamma z, z_0)$ 如式 (37.4.19) 一样取得最小值。取 $gamma_0 in Gamma_0$，使得
$ gamma_0(gamma z) in ◊(Gamma_0; u_0) 。$于是
$ rho(gamma_0(gamma z), z_0) = rho(gamma z, z_0) ，$
所以 $gamma_0 gamma z in ◊$。

对于所有 $gamma in Gamma - {1}$，都有 $i n t(◊) intersection i n t(gamma ◊) = emptyset$，因为若 $z, gamma z in i n t(◊)$ 且 $gamma ne 1$，那么或者 $gamma n o t i n Gamma_0$，此时得到与式 (37.4.20) 中相同的矛盾；或者 $gamma in Gamma_0 - {1}$，此时则由 $◊(Gamma_0; u_0)$ 是基本集这一事实得到矛盾。

最后证明 $◊$ 的其余拓扑性质。我们知道 $◊$ 是局部有限的，因为它是两个局部有限集的交。我们在 37.1.2 中看到，$H^2$ 中的莱布尼茨半空间是凸的，并具有测地边界；由习题 36.9，$H^3$ 中也有同样的性质。因此 $◊$ 作为凸集的交也是凸的。于是
$ b d ◊ subset.eq union_(gamma in Gamma - {1}) L(z_0, gamma^(-1) z_0) $
具有测地边界且测度为零，因为由 37.4.15，每个 $L(z_0, gamma^(-1)z_0)$ 只对有限多个 $gamma$ 与一个紧集相交。□

== 37.6　庞加莱多面体定理

沿用上一节的记号，现在转向定理 37.5.3 关于 $H$ 的一个部分逆命题；我们需要一个附加条件。设 $◊$ 是一个配备了边配对的凸的（有限边）双曲多面体。

*37.6.1.* 首先假设 $◊ subset.eq H^2$。对于 $◊$ 的一个顶点 $v$，令 $vartheta(◊, v)$ 表示 $◊$ 在 $v$ 处的内角。我们称 $◊$ 满足循环条件，如果对于 $◊$ 的每个顶点 $v$，都存在 $e in bb(Z)_(>0)$ 使得
$ sum_(v_i in Gamma v intersection ◊) vartheta(◊, v_i) = frac(2 pi, e) 。$

换句话说，当标准图形中的一个顶点的 $Gamma$-轨道所对应的内角之和是 $2 pi$ 的整数分之一时，$cal(D)$ 满足循环条件。

现在设 $cal(D) subset.eq H^3$。接下来处理棱：对于 $cal(D)$ 的一条棱 $e l l$，令 $vartheta(cal(D), e l l)$ 表示 $cal(D)$ 在 $e l l$ 处的内角。若对于 $cal(D)$ 的每一条棱 $e l l$，都存在 $e in bb(Z)_(>0)$，使得
$
sum_(e l l_i in Gamma e l l sect cal(D)) vartheta(cal(D), e l l_i) = frac(2 pi, e),
$
则称 $cal(D)$ 满足循环条件。

#lem("37.6.2")[设 $cal(D)$ 是一个狄利克雷基本域。则 $cal(D)$ 满足循环条件。

]

*证明.* 我们解释 $cal(D) subset.eq H^2$ 的情形；$H^3$ 的情形类似。设 $v$ 是 $cal(D)$ 的一个顶点。参见标准图 37.3.8，有
$
2 pi = sum_(j=0)^n vartheta(delta_j cal(D), v)
= sum_(j=0)^n vartheta(cal(D), delta_j^(-1) v).
$

在 37.3.10 中，我们证明了 $delta^m$ 以 $v$ 为中心作双曲旋转，其阶为 $e = (n+1)/m$，并且
$
sum_(j=0)^n vartheta(cal(D), delta_j^(-1) v)
= e sum_(i=0)^(m-1) vartheta(cal(D), delta_i^(-1) v)
= e sum_(i=0)^(m-1) vartheta(cal(D), v_i),
$
其中 $cal(D) sect Gamma_v = {v_1, dots, v_(m-1)}$。结合这两个等式，即得循环条件成立。□

*37.6.3.* 基本域还必须满足另一个关于无穷远处某些点的条件。若点 $z in b d H$ 位于两个面的交点处，并且与这两个面都相切，则称 $z$ 为一个无穷顶点。我们定义一个类似于循环变换的切顶点序列，从而得到一个无穷顶点序列以及一个无穷顶点变换。若切顶点变换是抛物的，则称边/面配对是完备的。

#thm("37.6.4", title: [庞加莱多边形定理])[
设 $cal(D)$ 是一个具有有限条边的凸双曲多边形/多面体，并带有一个边/面配对 $P$。假设 $cal(D)$ 满足循环条件，并且 $P$ 是完备的。

那么，由边/面配对元素生成的群
$
Gamma := l a n g l e G(P) r a n g l e
$
是一个富克斯群/克莱因群，$cal(D)$ 是 $Gamma$ 的基本域，并且 $R(P)$ 构成 $G(P)$ 的一组完备关系。
]

*证明.* 不幸的是，给出定理 37.6.4 的完整证明超出了本书的范围。参见 Epstein–Petronio [EP94, 定理 4.14] 或 Ratcliffe [Rat2006, §11.2, §13.5]；我们的表述是 Maskit [Mas71] 所述定理的特殊情形，但参见注 37.6.5。□

#rem("37.6.5")[庞加莱定理 [Poi1882, Poi1883] 的证明有一段颇为声名狼藉的历史。引用 Epstein–Petronio [EP94, §9, p. 164] 的话，从一开始便是如此：

“很明显，庞加莱非常清楚其中发生了什么。然而，这些论文并不容易阅读。特别是，三维情形的读者被要求参阅二维情形的处理以寻找证明；对于一篇开创性的论文来说，这完全可以接受，但从长远来看却并不令人满意。

“关于二维情形的庞加莱定理，已有若干合理的出版版本。其中，我们特别推荐 de Rham [dR71] 的版本：它尤其谨慎，而且易于阅读。适用于所有维数的大多数已出版版本，都因这样或那样的原因而不尽如人意。”

Maskit [Mas71] 也表达了类似的看法。他给出了关于多边形的证明，并将其推广到多面体；开头这样写道：

“已经有若干关于［庞加莱经典］定理的已发表证明，但这些证明的有效性存在疑问；Siegel [Sie65, p. 115] 对此作过评论，并在相当严格的条件下给出了一个表面上有效的证明。所有已发表的证明都没有达到它们本可以达到的一般性，而且都带有一个实际上从未使用过的凸性条件。

“本文试图澄清这一情况。下面提出的问题及其解答，源于几次非正式谈话。在其中一次或多次谈话中出席的有 L. V. Ahlfors、L. Bers、W. Magnus、J. E. McMillan 和 B. Maskit。”

随后，Epstein 和 Petronio [EP94, §9, p. 165] 写道：

“Maskit 的论文很好地讨论了完备性，不过同样不是一种构造性的方法。他将讨论限于二维和三维双曲空间。我们不能确信论文中的论证是完整的。例如，其中似乎假定：若一个度量空间中某点的逆像是有限的，则该空间的商仍然是度量空间。这是错误的；在 $[−1, 1]$ 中把 $x$ 与 $−x$ 视为同一点即可得到反例，其中 $0 le x < 1$。

Maskit 出版了一本书 [Mas88]，其中包含了多面体证明的扩展版本。Epstein 和 Petronio [EP94, §9, p. 164] 对此作了如下评论：

“[Mas88] 中的处理很难理解。例如，在第 75 页 H.9 中，声称以某种方式定义了一个度量，并说这一事实‘很容易看出’，但在我们看来这是一个关键且非平凡的论点，并不容易看出，尤其是在由面配对生成的群不是离散群时。……本书第 79 页 IV.1.6 中的命题是不正确的——反例见例 9.1——因为按照本书中的定义，不存在无穷循环或无穷棱。”]

== 37.7　富克斯群的签名

作为定理 37.5.3 的一个应用，我们将富克斯群所得到的良好轨形的面积与签名联系起来。

*37.7.1.* 我们首先回顾 34.8.13：一个良好的紧致定向二维轨形 $X$，在同胚意义下由其签名 $(g; e_1, dots, e_k)$ 分类，其中 $g$ 是底层拓扑曲面的亏格，而 $e_1, dots, e_k$ 是（必为循环的）非平凡稳定子群的阶。对于删去有限多个点的良好轨形 $Y$，这一定义可以扩展为签名 $(g; e_1, dots, e_k; delta)$，其中 $delta ge 0$ 是穿孔的数量。

现在设 $Gamma subset.eq PSL_2(bb(R))$ 是一个富克斯群，并且商空间
$
Y(Gamma) = Gamma backslash H^2
$
具有有限的双曲面积 $mu(Y(Gamma))$。

#thm("37.7.2", title: [（Siegel）])[假设 $mu(Gamma backslash H^2)$ 具有有限的双曲面积。那么每个狄利克雷基本域 $cal(D)$ 都只有有限条边。]

*证明.* 证明估计无穷顶点对体积的贡献：对于富克斯群，参见 Siegel [Sie45, p. 716–718]，或 Gel'fand–Graev–Pyatetskii-Shapiro [GG90, Chapter 1, §1.5] 与 Katok [Kat92, 定理 4.1.1] 对这一论证的阐述。□

*37.7.3.* 由定理 37.5.3 和 Siegel 定理（定理 37.7.2），$Gamma$ 的狄利克雷基本域 $cal(D)$ 是连通的凸双曲多边形。特别地，它有 $m in bb(Z)_(ge 0)$ 个顶点循环；根据 37.3.10，这些循环对应于阶为 $e_1, dots, e_m in bb(Z)_(ge 1)$ 的循环稳定子群，并且排列为 $e_1, dots, e_k ge 2$；此外还有有限多个 $delta in bb(Z)_(ge 0)$ 个无穷顶点循环，它们对应于 $delta$ 个无限循环稳定子群。

#prop("37.7.4")[
我们有
#eqn("37.7.4")[$mu(Gamma backslash H^2)
= 2 pi (2g - 2 + sum_(i=1)^k (1 - frac(1, e_i)) + delta).$]
]

*证明.* 设 $cal(D)$ 是 $Gamma$ 的一个狄利克雷基本域，具有 $2n$ 条边以及 $n$ 个有限或无穷顶点。由高斯–博内公式 33.6.9，并利用循环条件（引理 37.6.2）对顶点循环求和，得到
$
mu(cal(D)) = (2n - 2) pi - sum_(i=1)^k frac(2 pi, e_i).
$

商空间 $Gamma backslash H^2$ 是一个亏格为 $g$ 的（带穿孔）定向拓扑曲面，具有 $k + delta$ 个顶点、$n$ 条边和一个面。由欧拉公式，
$
2 - 2g = (k + delta) - n + 1,
$
因此
$
n - 1 = 2g - 2 + (k + delta).
$

所以
$
mu(Gamma backslash H^2)
= mu(cal(D))
= 2 pi (2g - 2) + 2 pi (k + delta) - sum_(i=1)^k frac(2 pi, e_i)
= 2 pi (2g - 2 + sum_(i=1)^k (1 - frac(1, e_i)) + delta),
$
如所断言。□

== 37.8　$(6, 4, 2)$-三角群

我们暂且重温四元数这一主线，并考察一个特别优美的例子，展示四元数代数是如何自然地出现在富克斯群的背景中的。

考虑一个角度分别为 $pi/2$、$pi/6$、$pi/6$ 的双曲三角形 $T$，其顶点位置如图 37.8.1 所示。

#fig("37.8.1")[角度为 $pi/2$、$pi/6$、$pi/6$ 的双曲三角形 $T$]

由对称性，我们可以定义如图 37.8.1 所示的边配对 $P$。这个多边形满足循环条件，因此根据庞加莱多边形定理（定理 37.6.4），存在一个富克斯群
$
Delta subset PSL_2(bb(R))
$
由 $P$ 中的两个边配对元素生成，并以 $T$ 为基本域。在本节中，我们将显式构造这个群，并观察一些有趣的算术结论。

*37.8.2.* 我们要寻找双曲平面中与 $w in D^2$ 相对应的顶点 $z in H^2$ 的位置。放大观察，我们得到如图 37.8.3 所示的图形。

#fig("37.8.3")[确定 $z$ 的位置]

由于用户未提供可读取的 PDF 页面图像，以下仅依据所给文本层还原；其中个别公式可能存在识别误差。

曲线包含 $w$ 及其复共轭，并由等距圆 $|c w+d|=1$ 定义，其中 $d^2-c^2=1$；由对称性，$c,d in bb(R)_(>0)$。根据标记的角度，得到 $w=(-d+e^(pi i/12))/c$。由于 $a r g(w)=3pi/4$，计算得

#eqn("37.8.4")[$1+c^2-cos(pi/12)=sin(pi/12)$]

于是 $c^2=2 cos(pi/12) sin(pi/12)=sin(pi/6)=1/2$，故 $c=1/sqrt(2)$ 且 $d=sqrt(3)/2$。因此，该等距圆由 $|w+sqrt(3)|^2=2$ 定义，并且 $w=(-1+i)/(1+sqrt(3))$。巧合的是，我们也发现 $z=z_2=(-1+i)/(1+sqrt(3))=w$。此圆与虚轴的交点是 $z_3=(sqrt(3)-1)i/sqrt(2)$。

将经过 $i$ 的两条边互相映射的唯一元素，可由单位圆盘模型中的旋转 $-pi/4$ 拉回得到，其矩阵为

#eqn("37.8.5")[$delta_4=1/sqrt(2) mat(1, -i; 1, i) mat(e^(-pi i/4), 0; 0, e^(pi i/4)) mat(1, -i; 1, i)^(-1)=1/sqrt(2) mat(1, -1; 1, 1)$]

其中，对 $z in H^2$，
$delta_4(z)=(z-1)/(z+1)$，
且 $delta_4^4=1 in op("PSL")_2(bb(R))$。类似计算可得，绕 $z_3$ 作双曲旋转的另一侧配对元素为

#eqn("37.8.6")[$delta_2=1/sqrt(2) mat(0, -1+sqrt(3); -1-sqrt(3), 0)$]

并且 $delta_2^2=1 in op("PSL")_2(bb(R))$。我们有 $(delta_2 delta_4)(z_4)=delta_2(z_2)=z_4$，所以元素

#eqn("37.8.7")[$delta_6=(delta_2 delta_4)^(-1)=1/2 mat(1+sqrt(3), 1-sqrt(3); 1+sqrt(3), -1+sqrt(3))$]

固定顶点 $z_4$，且 $delta_6(z_1)=(1+sqrt(-3))/2$，以及 $delta_6^6=1 in op("PSL")_2(bb(R))$。图 37.8.8 汇总了这些作用。

#fig("37.8.8")[$(6,4,2)$-三角群的侧配对元素]

记录这些循环关系，得到
$Delta=chevron.l delta_2, delta_4 backslash | backslash delta_2^2=delta_4^4=(delta_2 delta_4)^6=1 chevron.r$
$=chevron.l delta_2, delta_4, delta_6 backslash | backslash delta_2^2=delta_4^4=delta_6^6=delta_2 delta_4 delta_6=1 chevron.r$。

*37.8.9.* 从这一构造出发，我们可以由 $Delta$ 的生成元（适当缩放后）确定一个四元数代数。其特征多项式为
$delta_2^2+1=delta_4^4-sqrt(2)delta_4+1=delta_6^2-sqrt(3)delta_6+1=0$。

为了得到有理迹，并进一步简化表示，我们考察由以下元素生成的 $bb(Z)$-子代数 $B subset.eq M_2(bb(R))$：
$i:=sqrt(2)delta_4$，$j:=sqrt(3)delta_6$，$k:=-sqrt(6)delta_2$。

我们有

#eqn("37.8.10")[$mat(i^2, j k; j^2, k i; k^2, i j) = mat(2i-2, -3i; 3j-3, -2j; -6, -k)$]

因此，如式 (22.1.2) 中取 $(a,b,c,u,v,w)=(-3,-2,-1,2,3,0)$，得到约化判别式为 $-24+12+18=6$ 的序
$O=bb(Z)+bb(Z)i+bb(Z)j+bb(Z)k$，
其对应的三元二次型为
$-3x^2-2y^2-z^2+2y z+3x z$。

*37.8.11.* 现在我们尽可能简化式 (37.8.10) 的表示。这种做法与其说是数学，不如说是审美；但对于这个例子，代数和序有一种更合适的写法（遗憾的是，基并不好）。令
$i'=i-1$ 且 $j'=i(j-3/2i)=-3i+k+3$，
于是 $(i')^2=-1$、$(j')^2=3$ 且 $j'i'=-i'j'$。用这些生成元表示，该序的其余一个基元素可取为
$k'=(1+i'+j'+i'j')/2=3-i-j+k$。

*37.8.12.* 在上一段的生成元上去掉撇号，得到判别式 $disc(B)=6$ 的代数

$B=frac(-1,3)(bb(Q))$

以及序

#eqn("37.8.13")[$O=bb(Z) plus bb(Z)i plus bb(Z)j plus bb(Z)k, quad k=(1+i+j+i j)/2$]

其中 $k^2-k-1=0$。（由 23.1.1，因 $discrd(O)=disc(B)=6$，可得 $O$ 是 $B$ 的极大序。）

这个代数带有如下嵌入：
$ι_infinity:B arrow.r M_2(bb(R))$，
$i,j mapsto mat(0,-1;1,0), mat(sqrt(3),0;0,-sqrt(3))$，
$t+xi+y j+z i j mapsto mat(t+y sqrt(3), -x+z sqrt(3); x+z sqrt(3), t-y sqrt(3))=g$。

沿着上述变换反向追溯，将三角群缩放后恢复为 $B^times/F^times$ 的子群：

#eqn("37.8.14")[$delta_2:=3i+i j=-1+2i-j+2k, quad delta_4:=1+i, quad delta_6:=3+3i+j+i j=2+2i+2k$]

并可验证
$delta_2^2=-6$，$delta_4^4=-4$，$delta_6^6=-1728$，$delta_2delta_4delta_6=-12$，
因此这些元素在 $B^times/F^times$ 中的像生成群 $Delta$。

事实上，元素 $delta_2,delta_4,delta_6 in N B^times(O)$ 正规化序 $O$：

$delta_2^(-1)i delta_2=-1+i-j+2k$，$delta_2^(-1)j delta_2=-j$，$delta_2^(-1)k delta_2=1-k$；

$delta_4^(-1)i delta_4=i$，$delta_4^(-1)j delta_4=-i j$，$delta_4^(-1)k delta_4=1+i+j-k$；

$delta_6^(-1)i delta_6=-1+i-j+2k$，$delta_6^(-1)j delta_6=2-i+2j-4k$，$delta_6^(-1)k delta_6=1+j-k$。

== 37.9　判别式 6 的单位群

本节继续上一节的例子，具体而言，考虑 37.8.12 中的序 $O$。令

$Gamma:=ι_infinity(O^1/{±1}) subset.eq op("PSL")_2(bb(R))$。

通过有组织的枚举，我们将看到 $Gamma$ 是一个富克斯群，并计算 $Gamma$ 作用的基本域。我们将在第 38.1 节回到这个例子，把它作为由四元数代数产生的算术群的一般理论的基本例子。

*37.9.1.* 通过映射 $z mapsto phi(z)=w=(z-i)/(z+i)$ 移至单位圆盘，可得

$g_phi=1/sqrt(3) mat(t-i x, 3(y-i z); 3(y+i z), t+i x)$。

为避免繁琐的记号，我们将 $g$ 与 $g_phi$ 等同。

当 $y^2+z^2 ne 0$ 时，这种元素 $g$ 的等距圆半径为 $1/(sqrt(3)(y^2+z^2))$，圆心为 $-(t+i x)/(sqrt(3)(y+i z))$；当 $y^2+z^2=0$ 时，圆心 $w=0 in D^2$ 被固定，其稳定子为

$Stab_Gamma(0)=chevron.l S chevron.r$，其中 $S=mat(i,0;0,-i)$，其作用是旋转 $pi$。

我们有

$◊(Gamma;0)=sect_(gamma in Gamma-setminus chevron.l S chevron.r) c l e x t I(gamma)$。

为构造一个基本域，我们需要将 $◊(0)$ 与 $chevron.l S chevron.r$ 的基本域相交，并取左半平面。于是

$◊=◊(Gamma;0) sect {w in D^2 : R e(w) le 0}$

是 $Gamma$ 的一个基本域。

*37.9.2.* 我们列出满足
$g=t+xi+(y+z i)j$，
$det(g)=t^2+x^2-3(y^2+z^2)=1$
的元素，其中 $t,x,y,z in 1/2 bb(Z)$，且它们的二倍数具有相同的奇偶性。我们按逆半径的平方 $y^2+z^2$（忽略因子 $3$）递增的次序枚举。$y^2+z^2=0$ 的情形给出稳定子。由奇偶性可知，$y^2+z^2$ 不可能等于 $1/4$。若 $y^2+z^2=1/2$，则有 $y,z=±1/2$ 且 $t^2+x^2=5/2$。筛选所有可能性后，得到

$g=±3/2±1/2i±1/2j±1/2i j quad "或" quad g=±1/2±3/2i±1/2j±1/2i j$。

所有这些元素的 $I(g)$ 半径均为 $sqrt(2/3)=0.82dots$，圆心为 $±1.15±0.57sqrt(-1)$ 和 $±0.57±1.15sqrt(-1)$。相应的外部区域见图 37.9.3。

#fig("37.9.3")[一个起始外部区域]

*37.9.4.* 若继续按半径递减的次序列出元素，我们会发现，其余所有元素的半径都太小，无法从外部区域中再切去任何部分。相应的外部区域如图 37.9.5 所示。

#fig("37.9.5")[外部域]

由此可知，◊ 由图 37.9.6 所示的左半部分及边配对界定。

#fig("37.9.6")[◊ $subset.eq$ D_2]

拉回到上半平面后，我们得到图 37.9.7 中的域。

#fig("37.9.7")[◊ $subset.eq$ H^2]

上半平面中相应的镶嵌如图 37.9.8 所示。

#fig("37.9.8")[Γ 对 H^2 的镶嵌]

除了这一边配对之外，我们还检验四个顶点轨道上的循环关系：不动点 v_1、v_3、v_5，以及轨道 v_2、v_4、v_6。综上，

#eqn("37.9.9")[$Gamma = l a n g l e gamma_1, gamma_2, gamma_3 backslash | backslash gamma_1^2 = gamma_2^3 = gamma_3^3 = (gamma_3 gamma_2 gamma_1)^2 = 1 r a n g l e$]

令 $gamma_4 = gamma_3 gamma_2 gamma_1 = -2 i + j$，则可以将其更对称地改写为

$ Gamma = l a n g l e gamma_1, gamma_2, gamma_3, gamma_4 backslash | backslash gamma_1^2 = gamma_2^3 = gamma_3^3 = gamma_4^2 = gamma_4 gamma_3 gamma_2 gamma_1 = 1 r a n g l e. $

稳定子群的阶告诉我们每个顶点处的角度，因此由高斯–博内公式（定理 33.6.8）可得面积为

$ mu(◊) = 3 pi - (2/3 + 2/3 + 1) pi = 2 pi/3. $

*37.9.10.* 最后，商空间 $X(Gamma) = Gamma backslash H^2$ 具有良好复一维轨道的结构（见 34.8.14）：它是一个黎曼曲面，但带有有限多个轨道点。由于基本域 ◊ 是紧的，通过连续满射投影映射 $◊ arrow.r X(Gamma)$ 可知 $X(Gamma)$ 是紧的，并且

$ mu(X(Gamma)) = mu(◊) = 2 pi/3. $

这个轨道空间“折叠”为一个拓扑亏格为 0 的曲面，因此 $X(Gamma)$ 的签名（见 34.8.13）为 $(0; 2, 2, 3, 3)$：见图 37.9.11。

#fig("37.9.11")[作为轨道空间和黎曼曲面的 $X(Gamma)$]

我们已经看到，范数为 1 的群包含三角群 $Delta$（其类型为 $(2, 4, 6)$），因而有一个映射 $X(Gamma) arrow.r X(Delta) = Delta backslash H^2$；由高斯–博内公式，

$ mu(X(Delta)) = 2 (pi - (1/2 - 1/4 - 1/6) pi) = pi/6, $

于是

$ [Delta : Gamma] = mu(X(Gamma)) / mu(X(Delta)) = (2 pi/3)/(pi/6) = 4, $

这一点从图 37.9.12 中 $Gamma subset.eq Delta$ 的四重覆盖关系可以看出。

#fig("37.9.12")[◊ 的三角剖分]

#rem("37.9.13")[判别式为 6 的四元数代数一直是研究中的热门对象，上面所描述的基本域也见于例如 Alsina–Bayer [AB2004, §5.5.2] 以及 Kohel–Verrill [KV2003, §5.1]。在关于带四元数乘法的阿贝尔曲面的第 43.2 节中，我们将回到这个例子。]

== 习题

#exer("37.1")[令 $Gamma = PSL_2(ZZ)$。对于任意满足 $I m z > 1$ 的 $z in H^2$，描述狄利克雷域 $◊(z)$。]

#exer("37.2")[令 $Gamma = PSL_2(ZZ[i])$（参见第 36.6 节）。证明
$ ◊(Gamma; 2j) = { z = x + y j in H^3 : |R e x|, |I m x| le 1/2 "and" norm(z) ge 1 } $
并且
$ Stab_Gamma(2j) = mat(i, 0; 0, -i) tilde.eq ZZ\/2ZZ, $
所以 $◊(Gamma; 2j)$ 是 Γ 的一个基本集的两个副本之并。]

#exer("37.3")[令 Γ 为由等距变换 $z arrow.r 4z$ 生成的循环富克斯群，该变换由
$ mat(2, 0; 0, 1/2) in PSL_2(R) $
表示。给出狄利克雷域 $◊(Gamma; i) subset H^2$ 的显式描述，并给出在 $i arrow.r 0$ 下其在 $D_2$ 中的像 $◊(Gamma; 0)$。]

#exer("37.4")[令
$ g = mat(a, b; c, d) in PSL_2(R) $
满足 $g i ne i$。令 H 为 i 与 $g i$ 之间的垂直平分线。

(a) 证明 $norm(g)^2 > 2$。

(b) 在将 $H^2$ 映到 $D_2$ 且把 i 映到 0 的映射下，证明 i 与 $g i$ 之间的垂直平分线是 $D_2$ 内的等距圆 $I(g^(-1))$。

(c) 证明 H 是一个半圆，其平方半径为
$ (norm(g)^2 - 2) / (c^2 + d^2 - 1)^2 $
其圆心为
$ (a c + b d)/(c^2 + d^2 - 1) in RR, $
其中 $norm(g)^2 = a^2 + b^2 + c^2 + d^2$。[提示：作为沿途的检验，H 由方程
$ |(d - i c) z + i(a + i b)| = |z + i| $
描述。]]

#exer("37.5")[令
$ g = mat(d, c; overline(c), overline(d)) in PSU(1,1) arrow.r D_2 $
其中 $c, d in CC$ 满足 $|d|^2 - |c|^2 = 1$。通过直接展开并化简，证明对于 $w in D_2$，
$ |g w| = |w| $
当且仅当
$ |c w + d| = 1. $]

#exer("37.6")[证明对所有 $g in PSU(1,1)$，都有 $g I(g) = I(g^(-1))$，其中 $I(g)$ 是 g 的等距圆。（等价地，证明若 $g in PSL_2(R)$，则对于所有 $z_0 in H^2$，有 $g L(g; z_0) = L(g^(-1); z_0)$。）]

#exer("37.7")[▷ 令 ◊ 为富克斯群 Γ 的一个狄利克雷域。证明在每个紧集内，◊ 只有有限条边和有限个顶点。]

== 习题

#exer("37.8")[设 $Gamma$ 是一个等距变换离散群，它在局部紧完备度量空间 $X$ 上适当地作用，并设 $x_0 in X$。回忆对 $gamma in Gamma$ 的 $H(gamma; x_0)$ 的定义（式 (37.4.6)），以及 $L(gamma; x_0) = b d H(gamma; x_0)$ 的定义。证明：若 $K$ 是紧集，则仅有有限多个 $gamma in Gamma$ 满足 $K sect L(gamma; x_0) ne emptyset$。]

#exer("37.9")[如下扩展定理 37.4.18。设 $(X, rho)$ 是完备的局部紧测地空间，设 $Gamma$ 是一个在 $X$ 上适当地作用的等距变换离散群。令 $x_0 in X$，令 $Gamma_0 = "Stab"_Gamma(x_0)$，并设 $u_0 in X$ 满足 $"Stab"_(Gamma_0)(u_0) = {1}$。证明：$Gamma_0$ 是一个在 $X$ 上适当地作用的等距变换离散群，并且
$cal(D)(Gamma; x_0) sect cal(D)(Gamma_0; u_0)$
是 $Gamma$ 的一个局部有限基本集；它关于 $x_0$ 呈星形，且其边界由超平面平分面组成。]

#exer("37.10")[考虑旋转蛋：它是由具有正曲率的凸曲线按图 37.9.14 旋转而得到的旋转曲面。

#fig("37.9.14")[旋转蛋]

旋转蛋是一个测地空间，其度量由 $bb(R)^3$ 的诱导度量给出。证明：顶部与底部之间的分隔集——一条旋转圆——不是测地线。[事实上，克莱罗关系表明，连接同一条旋转圆上、位于 $x$ 轴上方脊部两点的测地线从不位于该旋转圆内。]]

#exer("37.11")[本题中，我们考虑由一个正则四边形构造的富克斯群。

(a) 证明：对每个 $e ge 2$，存在一个正则（等边且等角）四边形 $cal(Q) subset D^2$，其内角为 $pi/(2e)$；这样的四边形在等距意义下唯一。

由庞加莱定理推出：存在一个富克斯群，在 $PSL_2(bb(R))$ 中按共轭计唯一，其基本域为 $cal(Q)$，边配对如图 37.9.15 所示。

#fig("37.9.15")[一个特殊的四边形富克斯群]

(b) 对所有 $e ge 2$，给出该群的一个表示；并在 $e = 2$ 的特殊情形下求出显式的矩阵生成元。]
