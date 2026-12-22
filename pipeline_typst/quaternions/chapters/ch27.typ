#import "../style.typ": *


= 第27章　阿代尔框架

我们已经看到，局部–整体字典是理解四元数代数算术的有力工具。在本章中，我们通过考察阿代尔与伊代尔，将这种联系形式化。

基本思想是：我们希望同时考虑整体域的所有完备化。这种方法至少有两个好处：

- 我们将获得记号上的便利，从而得到简短且性质良好的证明；若用经典语言，这些证明将难以甚至不可能清晰地表述。
- 每个完备化都是局部紧域，因此适合进行调和分析；进一步地，对于阿代尔环及其单位群，我们可以在整体对象上进行调和分析。

阿代尔框架及其在类域论中的应用是一个庞大的主题，其完整发展值得专门写成一本书。本章将尽力发展这一记号体系，并陈述四元数代数情形所需的内容。关于进一步的背景阅读，见 Childress [Chi2009] 以及第 27.4 节开头所列的参考文献。

== 27.1　▷有理阿代尔环

在本节中，我们完全在 $bb(Q)$ 上工作，以便为下面将要给出的抽象定义提供具体直观。

*27.1.1.* 回忆第 12.1 节，对于素数 $p$，我们定义
$bb(Z)_p = lim bb(Z)/p^r bb(Z)$
为逆极限，并且每个 $bb(Z)_p$ 都是紧的。我们可以将它们组合起来，得到直积环

#eqn("27.1.2")[$bb(Z)_hat := product_p bb(Z)_p$]

赋予乘积拓扑后，它作为一个有限群是豪斯多夫、紧且完全不连通的。

我们可以如下将 $bb(Z)_hat$ 看作逆极限。由孙子定理（中国剩余定理），有拓扑环同构

$bb(Z)_hat = lim_(p) bb(Z)/p^r bb(Z) tilde.eq lim_n bb(Z)/n bb(Z)$

其中逆极限按正整数关于整除关系所定义的偏序进行指标化；因此在此同构下，我们可以辨认

#eqn("27.1.3")[$bb(Z)_hat
  = lim_n bb(Z)/n bb(Z)
  = { (a_n)_(n=1)^infinity in product_(n=1)^infinity bb(Z)/n bb(Z) :
      a_m equiv a_n mod n " for all " n | m }$]

自然的环同态 $bb(Z) arrow.r bb(Z)_hat$ 将每个元素映射为其模 $n$ 的剩余类；由中国剩余定理，$bb(Z)$ 在 $bb(Z)_hat$ 中的像是离散且稠密的。需要注意的是：$bb(Z)_hat$ 不是整环。

*27.1.4.* 现在我们将环 $bb(Z)_hat$ 扩大一些，使其包含 $bb(Q)$ 作为子环。如果取环
$product_p bb(Q)_p$，则遗憾的是，我们不再得到局部紧的对象（见习题 27.1）：乘积
$product_p bb(Q)_p$
过大，因为它允许每个分量都有分母，而 $bb(Q)$ 的像只会在有限多个位置出现分母。同时，我们还应当保留阿基米德信息。

基于这些考虑，对每个素数的有限集合 $S$，定义环

#eqn("27.1.5")[$U_S := bb(R) times product_(p in S) bb(Q)_p times product_(p n o t i n S) bb(Z)_p$]

赋予乘积拓扑，从而 $U_S$ 是局部紧的。例如，

#eqn("27.1.6")[$U_emptyset = bb(R) times bb(Z)_hat$]

为了将这些环组合起来，允许出现更多分母以及任意大的集合 $S$，我们取自然有向系统
$U_S arrow.r U_(S')$（当 $S subset.eq S'$ 时）下的归纳极限。所得对象是相对于 $bb(Z)_p$ 的 $bb(Q)_p$ 的受限直积，称为 $bb(Q)$ 的阿代尔环：

#eqn("27.1.7")[$bb(A)_bb(Q)
  := bb(R) times product'_p bb(Q)_p
  = product'_(v in P l_bb(Q)) bb(Q)_v
  := bb(R) times {
    x = (x_p)_p in product_p bb(Q)_p :
    x_p in bb(Z)_p " for all but finitely many " p
  }
  = {
    x = (x_v)_v in product_v bb(Q)_v :
    abs(x_v)_v le 1 " for all but finitely many " v
  }$]

我们声明 $U_S subset.eq bb(A)_bb(Q)$ 以乘积拓扑为开集；以这些集合为 $0$ 的开邻域基（它们在某个 $U_S$ 中是开集），便赋予了 $bb(A)_bb(Q)$ 拓扑环结构。集合 $U_S subset.eq bb(A)_bb(Q)$ 同时也是闭集。注意，$bb(A)_bb(Q) subset product_v bb(Q)_v$ 上的拓扑并非子空间拓扑。

*27.1.8.* 对于有限集合 $S$，记

#eqn("27.1.9")[$bb(A)_bb(Q)^hat S := product_(v n o t i n S) bb(Q)_v$]

表示 $bb(A)_bb(Q)$ 在远离 $S$ 的各因子上的投影。我们还记

#eqn("27.1.10")[$bb(A)_bb(Q)^S := product_(v in S) bb(Q)_v$]

我们将其中每一个通过补零嵌入 $bb(A)_bb(Q)$，并将其与像相辨认，于是有
$bb(A)_bb(Q) = bb(A)_bb(Q)^hat S times bb(A)_bb(Q)^S$。

*注 27.1.11.* 我们用 $bb(A)_bb(Q)$ 表示阿代尔环的记号回到了 Weil [Weil82] 的记号，但这并不标准；更常见的是用 $bb(A)$ 表示阿代尔环（我们认为这会造成相当明显的问题）。

*注 27.1.12.* 虽然 $bb(A)_bb(Q)^hat S$ 和 $bb(A)_bb(Q)^S$ 都是环，并且通过投影自然地成为 $bb(A)_bb(Q)$ 的商环，但它们不是子环，因为它们不包含 $1$。在下文中，这一细微之处不应造成混淆（特别是因为我们将关注乘法情形并使用群；在那里，以乘法单位元 $1$ 补零不存在问题）。

对于所有 $v in P l_bb(Q)$，我们有自然的连续嵌入
$bb(Q) arrow.r bb(Q)_v$，它们扩张为对角嵌入
$bb(Q) arrow.r bb(A)_bb(Q)$。

#lem("27.1.13")[
  对角嵌入 $bb(Q) arrow.r bb(A)_bb(Q)$ 是连续的单射环同态，并且其像作为 $bb(A)_bb(Q)$ 的子环是闭且离散的。
]

*证明.* 嵌入是连续的，因为它在每个分量上都是连续的。由于 $bb(A)_bb(Q)$ 在加法下是拓扑群，要证明其余结论，只需找到一个邻域 $0 in U subset.eq bb(A)_bb(Q)$，使得 $U sect bb(Q) = {0}$。取

$U := (-1,1) times bb(Z)_hat
= { (x_v)_v : abs(x_infinity)_infinity < 1 " 且 " abs(x_p)_p le 1 " 对所有素数 " p }$。

按定义，$U$ 在 $bb(A)_bb(Q)$ 中是开集，因为它在 $U_emptyset$ 中是开集（回顾 (27.1.6)）。若 $a in U sect bb(Q)$，则对所有 $p$ 都有 $a in bb(Z)_p$，所以 $a in bb(Z)$；又有 $abs(a)_infinity < 1$，因此 $a = 0$。□

#lem("27.1.14")[
  嵌入 $bb(Q) arrow.r bb(A)_bb(Q)$ 的像是余紧的，即
  $bb(A)_bb(Q) / bb(Q)$ 是紧的。
]

*证明.* 令 $W := [0,1] times bb(Z)_hat$。则 $W$ 是紧的。由强逼近定理——想快速回顾的话，可翻到定理 28.1.9 及其推论——有
$bb(A)_bb(Q) = bb(Q) + W$。
因此，连续商映射
$bb(A)_bb(Q) arrow.r bb(A)_bb(Q) / bb(Q)$
限制在 $W$ 上是满射，所以
$bb(A)_bb(Q) / bb(Q)$
等于紧集 $W$ 的像，因而是紧的。（$W$ 是 $bb(Q)$ 在 $bb(A)_bb(Q)$ 上作用的一个基本集：见习题 27.2。）□

*27.1.15.* 引理 27.1.14 的证明表明，自然映射
$bb(R) times bb(Z)_hat arrow.r bb(A)_bb(Q) / bb(Q)$
是满射；其核是对角嵌入的 $bb(Z)$，因此我们有拓扑群同构

$bb(A)_bb(Q) / bb(Q) tilde.eq (bb(R) times bb(Z)_hat) / bb(Z)$。

所得拓扑群
$S o l := (bb(R) times bb(Z)_hat) / bb(Z)$
称为螺旋群：它是紧的、豪斯多夫的、连通的，但不是道路连通的（习题 27.5），如图 27.1.16 所示。

#fig("27.1.16")[螺旋群]

我们经常希望将阿代尔环 $bb(A)_bb(Q)$ 的非阿基米德部分与阿基米德部分拆开，并记

#eqn("27.1.17")[$bb(A)_bb(Q)^hat := bb(A)_bb(Q)^( {infinity} )
  = product_p bb(Q)_p
  tilde.eq bb(Z)_hat tensor_(bb(Z)) bb(Q)$]

于是通过补零有
$bb(A)_bb(Q) = bb(A)_bb(Q)^hat times bb(R)$。

== 27.2　▷有理伊代尔群

处理完阿代尔中的加法版本后，现在讨论乘法版本，即伊代尔。

*27.2.1.* 我们将有理伊代尔群定义为

#eqn("27.2.2")[$bb(I)_bb(Q)
  := bb(R)^times times product'_p bb(Q)_p^times
  = bb(R)^times times bb(Q)^hat{}^times
  = {
    x = (x_v)_v in product_v bb(Q)_v^times :
    abs(x_v)_v = 1 " for all but finitely many " v
  }$]

也就是说，$bb(I)_bb(Q)$ 是相对于 $bb(Z)_p^times$ 的各空间 $bb(Q)_p^times$ 的受限直积。其拓扑规定如下：对于素数有限集合 $S$，集合

$V_S := bb(R)^times times product_(p in S) bb(Q)_p^times times product_(p n o t i n S) bb(Z)_p^times$

作为 $bb(I)_bb(Q)$ 的子群是开且闭的。

*注 27.2.3.* Chevalley 首先将 $bb(I)_bb(Q)$ 中的元素命名为 élément idéal，但应 Hasse 的建议，他将其缩写为 idèle；随后，adèle 这一名称又成为“加法伊代尔”（additive idele）的简称。英语化之后，我们去掉了这些词上的重音符号。

*27.2.4.* $bb(Q)^times$ 上的拓扑不是它作为 $bb(A)_bb(Q)$ 子集所继承的子空间拓扑，因为取逆运算未必连续。相反，我们通过映射 $x mapsto (x, x^(-1))$ 将 $bb(Q)^times$ 视为 $bb(A)_bb(Q) times bb(A)_bb(Q)$ 的子集，于是 $bb(Q)^times$ 继承了拓扑群结构。

#lem("27.2.5")[对角映射 $bb(Q)^times arrow.r bb(A)_bb(Q)^times$ 是单射连续群同态，且 $bb(Q)^times$ 的像是闭且离散的。]

*证明.* 由于 $bb(Q)$ 在 $bb(A)_bb(Q)$ 中是闭且离散的，而 $bb(Q)^times subset.eq bb(A)_bb(Q) times bb(A)_bb(Q)$ 带有子空间拓扑，故 $bb(Q)^times$ 也是闭且离散的。□

*27.2.6.* 现在我们显式描述商群 $bb(A)_bb(Q)^times / bb(Q)^times$：我们将看到它不是紧的。

按 $p$-进赋值，有一个典范的拓扑群同构
$
bb(Q)_p^times tilde.eq l a n g l e p r a n g l e times bb(Z)_p^times.
$

由于 $l a n g l e p r a n g l e = p^bb(Z) tilde.eq bb(Z)$，我们有拓扑群同构
#eqn("27.2.7")[$bb(A)_bb(Q)^times = bb(R)^times times product'_p bb(Q)_p^times tilde.eq { -1, 1 } times bb(R)_(>0) times product_p bb(Z)_p^times times b i g o p l u s_p bb(Z).$]

出现直和，是因为受限直积中的元素对除有限多个 $p$ 以外的所有 $p$ 都是 $p$-进单位。将 $bb(A)_bb(Q)^times$ 投影到第一个因子和最后一个因子的乘积上，得到连续满射
#eqn("27.2.8")[$bb(A)_bb(Q)^times arrow.r { -1, 1 } times b i g o p l u s_p bb(Z).$]

考察 $r in bb(Q)^times subset.eq bb(A)_bb(Q)^times$。若写成 $r = epsilon product_p p^(n(p))$，其中 $epsilon in { -1, 1}$ 且 $n(p) = ord_p(r)$，则在该投影下，$r mapsto (epsilon, (n(p))_p)$。因此，$bb(Q)^times$ 在 $bb(A)_bb(Q)^times$ 中典范地对应于 ${-1,1} times b i g o p l u s_p bb(Z)$。所以投影映射 (27.2.8) 限制在对角嵌入的 $bb(Q)^times$ 上是同构。因此
#eqn("27.2.9")[$bb(A)_bb(Q)^times tilde.eq bb(Q)^times times bb(R)_(>0) times product_p bb(Z)_p^times.$]

由对数映射，有同构 $bb(R)_(>0) tilde.eq bb(R)$，于是
#eqn("27.2.10")[$bb(A)_bb(Q)^times tilde.eq bb(Q)^times times bb(R) times bb(Z)^times$]
并且我们有拓扑群同构
#eqn("27.2.11")[$bb(A)_bb(Q)^times / bb(Q)^times tilde.eq bb(R) times bb(Z)^times.$]
（这不是一个螺线群！）

类似地，我们看到 $bb(A)_bb(Q)^times / bb(Q)_(>0)^times tilde.eq bb(Z)^times$，其中 $bb(Q)_(>0)^times = {x in bb(Q) : x > 0}$，因此 $bb(A)_bb(Q)^times / bb(Q)_(>0)^times$ 是紧的。

#rem("27.2.12")[在 27.2.6 中，我们用到了 $bb(Z)$ 是唯一分解整环且 $bb(Z)^times = { -1, 1}$；对于一般数域，我们会遇到与该域的单位和类群相关的问题，而相应的正合列并不分裂！]

== 27.3　有理四元数阿代尔与伊代尔

本章余下部分，我们将上述构造推广到整体域的阿代尔环与伊代尔群，再推广到整体域上的四元数代数。对于快速浏览本书的读者，本节简要讨论 $bb(Q)$ 上四元数代数的相关构造。

设 $B$ 是 $bb(Q)$ 上的四元数代数，且 $cal(O) subset.eq B$ 是一个序。

*27.3.1.* $B$ 的阿代尔环为
#eqn("27.3.2")[$B_bb(A) := product'_v B_v
= { alpha = (alpha_v)_v in product_v B_v : alpha_v in cal(O)_v text(" 对几乎所有 ") v } ,$]
其中受限直积是相对于 $bb(Q)$ 的各个位 $v$ 处的拓扑环 $B_v$ 及其子环 $cal(O)_v$ 取的。该定义与序 $cal(O)$ 的选择无关，因为根据格的局部—整体对应（定理 9.4.9），任意两个序在除有限多个位以外的所有位处都相同。我们将 $B$ 对角嵌入 $B_bb(A)$：其像是离散、闭且余紧的，因为 $bb(Q)$ 在 $bb(A)_bb(Q)$ 中也具有这些性质（引理 27.1.13–27.1.14）。记
#eqn("27.3.3")[$B_bb(A)_f := product'_p B_p,$]
于是通过补零，我们可以将 $B_bb(A)$ 识别为 $B_bb(A)_f times B_infinity$。我们还定义
#eqn("27.3.4")[$cal(O)_bb(A) := product_p cal(O)_p subset.eq B_bb(A).$]

$B$ 的伊代尔群为 $B_bb(A)^times := product'_v B_v^times$，这是相对于 $cal(O)_v^times$ 取的拓扑群受限直积；类似地定义
#eqn("27.3.5")[$cal(O)_bb(A)^times := product_p cal(O)_p^times subset.eq B_bb(A)^times := product'_p B_p^times.$]

使用阿代尔记号在书写上相当方便，下面的引理便说明了这一点（当 $F = bb(Q)$ 时即为引理 27.6.8）。

#lem("27.3.6")[$cal(O)$ 的可逆右分式理想集合与 $B_bb(A)^times / cal(O)_bb(A)^times$ 一一对应，对应映射为 $I mapsto alpha cal(O)_bb(A)^times$，其中 $I_p = alpha_p cal(O)_p$ 且 $alpha = (alpha_p)_p$；该映射诱导双射
$
Cls_R cal(O) arrow.r B^times backslash B_bb(A)^times / cal(O)_bb(A)^times
$
$
[I]_R mapsto B^times alpha cal(O)_bb(A)^times.
$]

本章最基本的结果如下（参见主定理 27.6.14，取 $F = bb(Q)$）。

#thm("27.3.7")[$B$ 是 $bb(Q)$ 上的除环四元数代数。则 $B^times subset.eq B_bb(A)^times$ 是余紧的，并且集合 $B^times backslash B_bb(A)^times / cal(O)_bb(A)^times$ 是有限的。]

特别地，结合引理 27.3.6 与定理 27.3.7，我们得出 $cal(O)$ 的类集是有限的；对于定值四元数代数，这一点我们此前已在第 17.5 节用数几何证明过。

== 27.4　阿代尔与伊代尔

为追求更一般的结果，我们现在将阿代尔与伊代尔的构造推广到整体域上。进一步参考资料可见 Cassels [Cas2010]、Goldstein [Gol71]、Knapp [Kna2016, 第 VI 章]、Lang [Lang94, 第 VII 章]、Neukirch [Neu99, 第 VI 章] 或 Ramakrishnan–Valenza [RM99, 第 5 章]。

本章余下部分中，$F$ 均表示一个整体域。

*27.4.1.* 为方便起见，我们回顾第 14.4 节的记号。$F$ 的位集记为 $op("Pl") F$。对于 $F$ 的一个位 $v$，记 $F_v$ 为 $F$ 在该位处的完备化，并取优选的（标准化）绝对值 $| | _v$，使得 $F$ 中的乘积公式成立；参见 14.4.12。若 $v$ 是非阿基米德位，令
#eqn("27.4.2")[$R_v := {x in F_v : |x|_v le 1} = {x in F_v : v(x) ge 0}$]
为 $F_v$ 的赋值环，其中我们也用 $v$ 表示与该位对应的离散赋值。若 $F$ 是数域，我们有时用 $v mid infinity$ 表示一个阿基米德位；对于阿基米德位，直接取 $R_v = F_v$。位集 $S subset.eq op("Pl") F$ 若是有限、非空且包含所有阿基米德位，则称为适格集。

*27.4.3.* $F$ 的阿代尔环是相对于 $R_v$ 取的 $F_v$ 的受限直积：
#eqn("27.4.4")[$bb(A)_F := product'_v F_v
:= { (x_v)_v in product_v F_v : x_v in R_v text(" 对几乎所有 ") v }
= { (x_v)_v in product_v F_v : |x_v|_v le 1 text(" 对几乎所有 ") v }.$]
它带有受限直积拓扑。作为拓扑环，其拓扑由条件 $R := product_v R_v$（带积拓扑）是开集这一条件唯一确定。因此，子集 $U subset.eq bb(A)_F$ 是开集，当且仅当对于所有 $a in bb(A)_F$，集合 $(a + U) sect product_v R_v$ 在积拓扑下是开集。

将 $F$ 赋予离散拓扑后，有拓扑环同构
$
bb(A)_bb(Q) tensor_bb(Q) F arrow.r bb(A)_F
$
（见习题 27.14）。

*27.4.5.* 通过嵌入 $F arrow.r F_v$ 的乘积，将 $F$ 嵌入 $bb(A)_F$，即 $x mapsto (x)_v$；由于对于 $F$ 的几乎所有位 $v$，都有 $|x|_v le 1$，此映射是良定义的。$F$ 在 $bb(A)_F$ 中的像是离散的，且在 $bb(A)_F$ 中是闭的；商群 $bb(A)_F / F$ 是紧的（即 $F$ 在 $bb(A)_F$ 中余紧）：给定 $x in bb(A)_F$，由孙子定理（中国剩余定理，CRT），可找到 $a in F$，使得对所有 $v$ 都有 $x_v - a_v in R_v$。

*27.4.6.* 设 $S subset.eq op("Pl") F$ 是适格集。记
#eqn("27.4.7")[$bb(A)_(F,not S) := product'_p F_p, quad bb(A)_(F,S) := product_(v in S) F_v$]
并通过补零将这些集合识别为它们在 $bb(A)_F$ 中的像，于是 $bb(A)_F = bb(A)_(F,not S) times bb(A)_(F,S)$；我们称 $bb(A)_(F,not S)$ 为 $F$ 的 $S$-有限阿代尔环。

现在转向乘法情形。

*27.4.8.* $F$ 的伊代尔群是相对于 $R_v^times$ 取的 $F_v^times$ 的受限直积：
#eqn("27.4.9")[$bb(A)_F^times := product'_v F_v^times
:= { (x_v)_v in product_v F_v^times : |x_v|_v = 1 text(" 对几乎所有 ") v }.$]

*27.4.10.* 作为拓扑环，$bb(A)_F^times$ 的拓扑由条件 $product_v R_v^times$（带积拓扑）是开集这一条件唯一确定。因此，$U subset.eq bb(A)_F^times$ 是开集，当且仅当对于所有 $a in bb(A)_F^times$，集合 $a U sect product_v R_v^times$ 在积拓扑下是开集。

注意，$bb(A)_F^times$ 并不带有它作为 $bb(A)_F$ 子空间所继承的拓扑，因为取逆运算不是连续的。一般而言，若 $A$ 是一个拓扑环，则当 $A^times$ 赋予由下列映射诱导的相对拓扑时，$A^times$ 成为一个拓扑群：
$
A^times arrow.r A times A
$
$
x mapsto (x, x^(-1)).
$
（见习题 27.13。）

正如 $F$ 在 $bb(A)_F$ 中是离散的，$F^times$ 在 $bb(A)_F^times$ 中也是离散的。

#defn("27.4.11")[$C_F := bb(A)_F^times / F^times$ 称为 $F$ 的伊代尔类群。]

第 27.5 节将说明称其为伊代尔类群的理由。

*27.4.12.* 如上，若 $S subset.eq op("Pl") F$ 是适格集，我们定义 $S$-有限伊代尔
$
bb(A)_(F,not S)^times := product'_p F_p^times,
$
它缺少 $S$ 中各个位处的乘积（这是一个有限乘积），即
$
bb(A)_(F,S)^times := product_(v in S) F_v^times;
$
通过补以 $1$，我们将这些集合识别为它们在 $bb(A)_F^times$ 中的像，于是
$
bb(A)_F^times = bb(A)_(F,not S)^times times bb(A)_(F,S)^times.
$

*27.4.13.* 对于标准化绝对值（14.4.12），我们有一个自然映射
#eqn("27.4.14")[$bb(A)_F^times arrow.r bb(R)_(>0)$]$
(x_v)_v mapsto product_v norm(x_v)_v.
$
当 $F$ 是数域时，映射 (27.4.14) 是满射；当 $F$ 是常数域为 $bb(F)_q$ 的函数域时，其像为 $q^bb(Z)$，即由 $q$ 生成的 $bb(R)_(>0)$ 的循环子群。令
#eqn("27.4.15")[$bb(A)_F^(1) := {x = (x_v)_v : product_v norm(x_v)_v = 1}$]
于是 $bb(A)_F^(1)$ 是映射 (27.4.14) 的核。由乘积公式 (14.4.6)，有 $F^times subset.eq bb(A)_F^(1)$。

定理 27.4.16 是基本的。

#thm("27.4.16")[商群 $F_A^(1)/F^times$ 是紧的，即 $F^times$ 在 $F_A^(1)$ 中是余紧的。]

*证明.* 我们将在下文主定理 27.6.14 的更一般背景下给出证明。也可参见 Cassels [Cas2010, §16, p. 69]，其中给出了直接证明。□

定理 27.4.16 等价于数域情形下的狄利克雷单位定理和类群有限性；在函数域情形下，它等价于曲线坐标环的单位群有限生成，以及次数为零的有理除子群有限 [Cas2010, §§17–18]。

通过投影映射 $F_A^(1) arrow.r F_"fin"^times$，我们也得到 $F^times$ 在 $F_"fin"^times$ 中余紧。

== 27.5　类域论

令 $F_"sep"$ 为 $F$ 的可分闭包。本章概述类域论的伊代尔方法；遗憾的是，我们必须省略大部分证明，因为完整论述需要相当长的铺垫——不过，愿意接受这些陈述的读者应当能够理解下文，并希望会因此受到鼓励而进一步钻研！进一步阅读可参见 Tate [Tate2010]、Lang [Lang94, Chapters XI–XII]、Neukirch [Neu99, Chapters IV–VI] 或 Janusz [Jan96, Chapter V]。

*27.5.1.* 设 $R = R(S)$ 为整体环（$S$-整数环），其中 $S subset.eq P l F$ 是允许的集合。那么 $R$ 是以 $F$ 为分式域的戴德金整环。$R$ 的类群有如下伊代尔描述，它体现了前面的定义。

为简化记号，以下我们始终把 $F_A$ 简写为 $F$，因为我们固定集合 $S$。对于 $R$ 的一个可逆分式理想 $a subset.eq F$，除有限多个素理想 $p$ 外都有 $a_p = R_p$，因此可以考虑它在完备化乘积中的伊代尔像 $(a_p)_p subset.eq F_A$。由于 $a$ 局部主，每个 $a_p$ 都可写成 $a_p = alpha_p R_p$，其中 $alpha_p in F_p^times$，且在相差一个 $R_p^times$ 元素的意义下唯一；将这些元素合在一起，便得到一个元素

$alpha = (alpha_p)_p in F_A^times$

以及

$a = alpha R = alpha w i d e h a t(R) subset.eq F_A$。

由引理 9.4.6 和 9.5.3 可恢复 $a = alpha w i d e h a t(R) sect F$。因此，$R$ 的可逆分式理想群与下列商群典范同构：

#eqn("27.5.2")[$Idl R tilde.eq F_A^times / w i d e h a t(R)^times$]

主（可逆）分式理想对应于 $F^times$ 在 $F_A^times$ 中的像。因此有典范同构

#eqn("27.5.3")[$Cl R tilde.eq F_A^times / w i d e h a t(R)^times F^times$]

$[a] arrow.r alpha w i d e h a t(R)^times F^times$

*27.5.4.* 设 $F$ 是数域。若 $S$ 由阿基米德位组成，则 $R = Z_F$ 是整数环，且 $Cl R$ 是通常的类群。对于更大的 $S$，我们有自然商映射 $Cl Z_F arrow.r Cl R$，它是通过模掉对应于 $S$ 中非阿基米德位的素理想类得到的。

更一般地，可以将式 (27.5.3) 限制到由全正生成元生成的主分式理想子群；如此便得到窄（或严格）$S$-类群：

#eqn("27.5.5")[$Cl^+ R tilde.eq F_A^times / w i d e h a t(R)^times F_"fin,>0"^times F^times$]

在伊代尔类域论中，常常需要在有限伊代尔的商群与全伊代尔群的商群之间转换，以下引理对此很方便。

#lem("27.5.6")[令 $F_infinity := product_(v | infinity) F_v$，并令

$F_(infinity,>0)^times := { (a_v)_v in F_infinity : a_v > 0 " 对所有实位 " v }.$

则映射

#eqn("27.5.7")[$F_"fin"^times arrow.r F_A^times tilde.eq F_"fin"^times times F_infinity^times$ \ $a arrow.r (a,1)$]

诱导出拓扑群同构

#eqn("27.5.8")[$F_"fin"^times / F^times tilde.eq F_A^times / F^times F_(infinity,>0)^times$ \ $F_"fin"^times / F_(>0)^times tilde.eq F_A^times / F^times F_infinity^times$]

]

*证明.* 与到 $F_A^times / F^times F_(infinity,>0)^times$ 的投影复合后，可以看到核为 $F_(>0)^times$，且诱导映射是满射；对模掉 $F^times F_infinity^times$ 的商也同理。细节留作习题 27.9。□

利用引理 27.5.6，我们有

$Cl R tilde.eq F_A^times / (w i d e h a t(R)^times F_(infinity,>0)^times F^times)$

$Cl^+ R tilde.eq F_A^times / (w i d e h a t(R)^times F_infinity^times F^times)$

*27.5.9.* 类域论将类群与阿贝尔扩张联系起来。例如，令

$H = w i d e h a t(R)^times times F_S^times = product_(v n o t i n S) R_v^times times product_(v in S) F_v^times subset.eq C_F := F^times backslash F_A^times.$

那么 $H subset.eq C_F$ 是有限指数开子群，且投影映射

$C_F/H tilde.eq F_A^times / (w i d e h a t(R)^times F^times)$

是一个同构；结合式 (27.5.3)，便得到与 $Cl R$ 的同构。因此，我们转而研究 $C_F$ 的有限指数开子群。

有限扩张的伊代尔类域论主定理如下。

#thm("27.5.10")[存在双射

#eqn("27.5.11")[${ K subset.eq F_"sep" : K supset.eq F " 且为有限阿贝尔扩张" } arrow.l.r { H subset.eq C_F : H " 为有限指数开子群" }$ \ $K arrow.r F^times Nm_(K/F) C_K$]

以及函子性同构 $C_F/H tilde.eq Gal(K/F)$。

映射 $C_F/H tilde.eq Gal(K/F)$ 称为 $H$、$K$ 的阿廷同构。]

*证明.* 参见例如 Tate [Tate2010, §5]。□

*27.5.12.* 将主定理（定理 27.5.10）稍作改写，我们看到：若 $H subset.eq F_"fin"^times$ 是包含 $F_(>0)^times$ 的有限指数开子群，则存在有限阿贝尔扩张 $K supset.eq F$，使得有阿廷同构

$F_"fin"^times / H tilde.eq Gal(K/F)$。

*27.5.13.* 合并满射 $C_F arrow.r Gal(K/F)$，我们得到连续同态

#eqn("27.5.13")[$theta : C_F arrow.r lim_(K) Gal(K/F) = Gal(F_"ab"/F)$]

称为整体阿廷同态，其中 $F_"ab" subset.eq F_"sep"$ 是 $F$ 在 $F_"sep"$ 中的最大阿贝尔扩张。

若 $F$ 是数域，则 $theta$ 是满射；令 $D_F$ 为 $C_F$ 中 $1$ 的连通分支。那么 $D_F$ 是闭子群，且

#eqn("27.5.14")[$D_F tilde.eq RR times (RR/ZZ)^c times S o l_(r+c-1)$]

（见习题 27.10）。因此有同构 $C_F/D_F tilde.eq Gal(F_"ab"/F)$。

若 $F$ 是常数域有限的函数域 $k$，则 $theta$ 是单射，而 $theta(C_F)$ 是自同构群 $Gal(F_"ab"/F)$ 的稠密子群，由所有满足下述条件的自同构 $sigma$ 构成：其在 $Gal(k_"al"/k) tilde.eq ZZ$ 上的限制属于 $ZZ$，也就是说，它作用为某个整数次的弗罗贝尼乌斯。参见 Tate [Tate2010, §5.4–5.7]。

我们以四元数代数分类的一个漂亮应用作为本节结尾。

#prop("27.5.15")[设 $Sigma subset.eq P l F$ 是由偶数个非复位组成的有限子集。那么存在 $F$ 上的四元数代数 $B$，使得 $Ram B = Sigma$。]

*证明.* 由练习 14.21，存在一个可分二次扩张 $K supset.eq F$，使得每个 $v in Sigma$ 都在 $K$ 中惰性（即为非分歧域扩张）。根据类域论主定理，有 $[C_F : F^times Nm_(K/F) C_K] = [K : F] = 2$，其中 $C_F = F^times backslash F_A^times$，$C_K$ 同样是伊代尔类群。因此

#eqn("27.5.16")[$[C_F : F^times Nm_(K/F) C_K] = [F_A^times : F^times Nm_(K/F)(K_A^times)] = 2$]

对每个 $v in Sigma$，令 $pi_v$ 为 $R_v$ 的一个素元；若 $v$ 是实位，则令 $pi_v = -1$。由于 $K_v supset.eq F_v$ 是非分歧域扩张，有 $pi_v n o t i n Nm_(K_v/F_v)(K_v^times)$。对 $v in Sigma$，令 $pi_v = (1, dots, 1, pi_v, dots) in F_A^times$。于是 $pi_v n o t i n Nm_(K/F)(K_A^times)$。

我们断言 $pi_v n o t i n F^times Nm_(K/F)(K_A^times)$。否则，便存在 $a in F^times$，使得 $a pi_v in Nm_(K/F)(K_A^times)$，因此对所有满足 $v' ne v$ 且 $w' | v'$ 的 $w'$，都有 $a in Nm_(K_(w')/F_(v'))(K_(w')^times)$；但 $a n o t i n Nm_(K_v/F_v)(K_v^times)$。然而，此时 $a$ 除一个实位外在所有地方都是局部范数，因此由哈塞范数定理（定理 26.8.23），$a in Nm_(K/F)(K^times)$ 是整体范数，这与 $a$ 在 $v$ 处不是局部范数矛盾。

现在令 $p = product_(v in Sigma) pi_v$。由于 $|Sigma|$ 为偶数，由前一段及式 (27.5.16) 可得

$p = b u in F^times Nm_(K/F)(K_A^times)$。

考虑四元数代数 $(K,b/F)$。对所有 $v in Sigma$，$K_v$ 是域，且 $b = pi_v u_v^(-1) n o t i n Nm_(K_v/F_v)(K_v^times)$，所以 $v in Ram B$。对每个其他位 $v' n o t i n Sigma$，要么 $K_(v')$ 不是域，要么 $b = u_(v')^(-1) in Nm_(K_(v')/F_(v'))(K_(v')^times)$；两种情形下均有 $v' n o t i n Ram B$。□

== 27.6　非交换阿代尔

我们沿用上一节的记号，特别是简写 $R = R(S)$ 和 $F_A = F$。设 $B$ 是整体域 $F$ 上的有限维单代数。本节将伊代尔概念推广到 $B$；我们主要关注的情形是 $B$ 为 $F$ 上的四元数代数。我们回顾第 13.5 节讨论过的位 $v$ 处 $B_v$ 上的拓扑。设 $O subset.eq B$ 是一个 $R$-序。

*27.6.1.* $B$ 的阿代尔环是拓扑环 $B_v$ 关于 $O_v$ 的受限直积：

$B_A := product_(v in P l(F))' B_v = { (alpha_v)_v in product_(v) B_v : alpha_v in O_v " 对除有限多个 " v n o t i n S " 外的所有 " v }$

作为拓扑环，$B_A$ 上的拓扑由如下性质唯一确定：子环 $product_(v n o t i n S) O_v$ 是开集，且赋予积拓扑。

由格的局部—整体对应（定理 9.4.9），$B_A$ 的定义与序 $O$、允许的集合 $S$ 以及基环 $R = R(S)$ 的选择无关。

*27.6.2.* 与 27.4.5 中一样，我们将 $B$ 对角嵌入 $B_A$。$B$ 作为 $F$-向量空间的一组基表明，$B$ 是有限秩自由 $F$-模。由于 $F$ 在 $F_A$ 中的像离散、闭且余紧，逐坐标论证（相对于所选基）可得，$B$ 在 $B_A$ 中的像也离散、闭且余紧。（细节留作习题 27.11。）

现在我们转向乘法结构，这是我们关心的主要对象。

*27.6.3.* $B$ 的伊代尔群是拓扑群 $B_v^times$ 关于 $O_v^times$ 的受限直积：

$B_A^times := product_(v)' B_v^times = { (alpha_v)_v in product_v B_v^times : alpha_v in O_v^times " 对除有限多个 " v n o t i n S " 外的所有 " v }$；

等价地，$B_A^times$ 是带有 27.4.10 所述拓扑的 $B_A$ 的单位群。作为拓扑群，$B_A^times$ 上的拓扑由如下条件确定：子群 $product_(v n o t i n S) O_v^times$ 是开集。

其拓扑为积拓扑下的开集。再次说明，$hat B^times$ 与可选的 $O$ 以及合适集合 $S$ 的选择无关，因为任意两个这样的构造至多在有限个位处不同。

*27.6.4.* $S$-有限阿代尔环为
#eqn("27.6.5")[$hat(B)^S := 'p r o d'_"v notin S" B_v;$]
延拓为零后，我们可以将 $hat B^S$ 与其在 $hat B$ 中的像等同起来。$S$-有限阿代尔环具有紧开子环
#eqn("27.6.6")[$hat(O)^S := 'p r o d'_"v notin S" O_v subset.eq hat(B)^S.$]

类似地，我们定义 $S$-有限伊代尔群及其紧开子群
#eqn("27.6.7")[$hat(B)^(S,times) := 'p r o d'_"v notin S" B_v^times supset 'p r o d'_"v notin S" O_v^times =: hat(O)^(S,times).$]
当不会引起混淆时（$S$ 从上下文中清楚可知），我们将省略上标并改用帽号，简单地写成 $hat B = hat B^S$、$hat O^times = hat O^(S,times)$，等等。

正如 27.5.1 中一样，伊代尔为编码分式理想提供了方便的方法，具体如下。

引理 27.6.8. 局部主右分式 $O$-理想的集合与 $hat B^times/hat O^times$ 一一对应，对应关系为 $I mapsto alpha hat O^times$，其中 $I_p = alpha_p O_p$ 且 $alpha = (alpha_p)_p$；此映射诱导出双射
#eqn("27.6.9")[$Cls_R(O) arrow.l.r hat(B)^times backslash hat(B)^times slash hat(O)^times,$]
其中
$[I]_R mapsto hat B^times alpha hat O^times$。

*证明.* 设 $I$ 是局部主右分式 $O$-理想，于是对 $R$ 的每个素位 $p$ 都有 $I_p = alpha_p O_p$。这里的 $alpha_p$ 只在右乘 $O_p^times$ 中元素的意义下确定，因此我们把 $I$ 对应到
$(alpha_p O_p^times)_p = alpha hat O^times in hat B^times slash hat O^times$。
反过来，给定 $alpha in hat B^times slash hat O^times$，由引理 9.4.6 和 9.5.3 可恢复
$I = alpha hat O sect B$。

定义（右）类集的等价关系由 $hat B^times$ 的左乘给出，故第二个断言随即成立。$square$

*注 27.6.10.* 由主定理 16.6.1，我们回顾：对于四元数代数 $B$，$B$ 中的一个 $R$-格 $I subset B$ 是局部主的，当且仅当它是可逆的。

*27.6.11.* 类似于 27.4.13，我们有一个自然的乘法映射
#eqn("27.6.12")[$norm: hat(B)^times arrow.r bb(R)_(>0), quad
  alpha = (alpha_v)_v mapsto 'p r o d'_v abs(op("nrd")(alpha_v))_v$]
并定义
#eqn("27.6.13")[$hat(B)^(1) = ker(norm) = { alpha = (alpha_v)_v : 'p r o d'_v abs(op("nrd")(alpha_v))_v = 1 }.$]

由乘积公式 (14.4.6)，有 $B^times subset.eq hat B^(1)$。

作为比较，我们还有以下群：
$B^1 = { alpha in B : op("nrd")(alpha) = 1 }$，
以及
$hat B^1 = { alpha in hat B : op("nrd")(alpha) = 1 }$，
它们满足
$B^1 subset.eq hat B^1 subset.eq hat B^(1)$。

下面的定理是基本定理（见 Fujisaki [Fuj58, Theorem 8.3]、Weil [Weil82, Lemma 3.1.1]）。

#thm("27.6.14", title: [Fujisaki 引理])[
设 $B$ 是整体域 $F$ 上的有限维除代数。则以下断言成立。

(a) $B^times subset.eq hat B^(1)$ 是余紧的。

(b) 对任意合适集合 $S$，子群 $B^times subset.eq hat B^(S,times) = hat B^times$ 是余紧的，并且集合
$B^times backslash hat B^times slash hat O^times$
是有限的。
]

*证明.* 证明这一结果的自然时机本应是在完成一些更深入的分析之后——但这个结果太重要，不能等到那时。所需的少量输入可以看作闵可夫斯基凸体定理（定理 17.5.5）的一个（非有效的）伊代尔版本，具体如下：存在紧子集 $E$，使得对所有 $beta in hat B^(1)$，映射
$B arrow.r B backslash hat B$
限制在 $beta E$ 上时都不是单射：
#eqn("27.6.15")[$"映射 " B arrow.r B backslash hat(B) " 限制在 " beta E " 上时不是单射。"$]
关于 (27.6.15) 的证明，见习题 29.11：简言之，在 $hat B$ 上存在一个测度 $mu$，满足 $mu(B backslash hat B) < infinity$，并存在紧集 $E$ 使得 $mu(E)$ 满足 27.6.15，因为 $mu(beta E) = mu(E)$。

我们先假设 (a)，迅速证明 (b)。由于 $hat O^times$ 在 $hat B^times$ 中是开集，开覆盖
$\{B^times alpha hat O^times\}_(alpha in hat B^times)$
可以化为有限覆盖，从而双陪集空间是有限的。

现在转而证明 (a)，我们分步进行。

*步骤 1：设置。* 由上述得到的集合 $E$，定义
#eqn("27.6.16")[$X := E - E = { eta - eta' : eta, eta' in E }.$]
由于 $E$ 是紧的，我们得出 $X subset hat B$ 是紧的（减法是连续的）。我们还将使用乘积集 $X X$，它在 $hat B$ 中同样是紧的。

*步骤 2：测量差。* 我们断言，对所有 $beta in hat B^(1)$，都有
$beta X sect B^times ne emptyset$。

事实上，设 $beta in hat B^(1)$。由 (27.6.15)，存在互不相同的 $eta, eta' in E$（取决于 $beta$），使得
#eqn("27.6.17")[$beta(eta - eta') in B.$]
由于 $eta ne eta'$ 且 $B$ 是除代数（这里正是使用这一假设之处），有
$beta(eta - eta') in B^times$，断言得证。

在右侧也有类似的断言，只需乘以 $beta^(-1)$。

*步骤 3：余紧性。* 我们断言，存在紧集 $K subset hat B^times times hat B^times$，使得对每个 $beta in hat B^(1)$，都存在 $gamma in B^times$ 与 $nu in hat B^(1)$，满足
$beta = gamma nu$ 且 $(nu, nu^(-1)) in K$。

为证明这一断言，首先定义
$T := B^times sect X X$。由于 $T$ 是离散集与紧集的交，我们得出 $T$ 是有限集。令
$T^(-1) := { gamma^(-1) : gamma in T }$，
并令
#eqn("27.6.18")[$K := T^(-1) X times X.$]

为检验该断言，设 $beta in hat B^(1)$。由步骤 2，$beta X sect B^times ne emptyset$，并且（类似地）$X beta^(-1) sect B^times ne emptyset$。因此存在 $nu, nu' in X$ 以及 $gamma, gamma' in B^times$，使得
#eqn("27.6.19")[$beta nu = gamma quad "且" quad nu' beta^(-1) = gamma'.$]

于是
$gamma' gamma = (nu' beta^(-1))(beta nu) = nu' nu in B^times sect X X$。

因此 $nu^(-1) in T^(-1) X$，而 $T^(-1) X$ 是紧的。我们已经证明
$beta = gamma nu^(-1)$，其中 $gamma in B^times$ 且
$(nu^(-1), nu) in K = T^(-1) X times X$，
这就证明了该断言。

*步骤 4：结论。* 根据 $hat B^times$ 上拓扑的定义，集合
${ nu in hat B^(1) : (nu, nu^(-1)) in K }$
是紧的；然后由步骤 3 中的断言，该集合映到 $B^times backslash hat B^(1)$ 上。我们得出 $B^times backslash hat B^(1)$ 是紧的，(a) 得证。$square$

#cor("27.6.20")[
若 $B$ 是除代数或 $B tilde.eq M_n(F)$，且 $O subset.eq B$ 是一个 $R$-序，则类集 $Cls_R(O)$ 是有限的。
]

*证明.* 若 $B$ 是除代数，则结合引理 27.6.8 与主定理 27.6.14 即得结论。否则，$B tilde.eq M_n(F)$。若 $O$ 是极大序，则 $O tilde.eq M_n(R)$，结论由 17.3.7 得出；于是一般序 $O$ 的情形由习题 17.3(b) 得出。$square$

*注 27.6.21.* 推论 27.6.20 涵盖了所有四元数代数 $B$。这一有限性陈述推广为 Jordan–Zassenhaus 定理：见注 17.7.27。

*27.6.22.* 伊代尔观点（引理 27.6.8）也清楚地说明了为什么同一属中的类数与序无关（引理 17.4.11）：伊代尔描述只依赖于局部序在同构意义下的局部结构。

我们还有另外两个能够用漂亮的伊代尔描述的对象。

*27.6.23.* 序的属及其型集（见第 17.4 节）也可以类似地描述。设 $O$ 是一个 $R$-序，且 $O' in Gen(O)$ 是 $O$ 所在属中的一个序。则 $O'$ 与 $O$ 局部同构，因此存在 $nu in B^times$，使得
$nu O nu^(-1) = O'$；
它在右乘归一化子 $N_(B^times)(O)$ 中元素的意义下确定。我们恢复出
$O' = (nu O nu^(-1)) sect B$，从而得到双射
$Gen(O) arrow.l.r B^times slash N_(B^times)(O)$。

两个这样的序同构，当且仅当存在 $beta in B^times$ 使得
$beta O beta^(-1) = O'$，
因此有双射
#eqn("27.6.24")[$Typ(O) arrow.l.r B^times backslash B^times slash N_(B^times)(O).$]

#cor("27.6.25")[
型集 $Typ(O)$ 是有限的。
]

*证明.* 由 (27.6.24)，双陪集
$B^times backslash B^times slash N_(B^times)(O)$
是集合
$B^times backslash B^times slash O^times$
的进一步商集，而后者由主定理 27.6.14 是有限的。$square$

*27.6.26.* 参见第 18.5 节的局部情形，我们看到局部主双边 $O$-理想群 $Idl(O)$ 与下列对象一一对应：
#eqn("27.6.27")[$O^times backslash N_(B^times)(O) slash O^times
  = N_(B^times)(O) slash O^times
  = O^times backslash N_(B^times)(O),$]
其中
$N_(B^times)(O) = { alpha in B^times : alpha O = O alpha }$
是 $B^times$ 中 $O$ 的归一化子。此外，局部主双边 $O$-理想的同构类群因此与下列对象一一对应：
$N_(B^times)(O) backslash N_(B^times)(O) slash O^times
= N_(B^times)(O) slash N_(B^times)(O) O^times
= N_(B^times)(O) O^times backslash N_(B^times)(O)$。

= 27.7　约化范数

最后，我们考察约化范数，并专门假设 $B$ 是一个四元数代数。

*27.7.1.* 由于 $S$ 包含所有阿基米德位，根据局部范数计算（引理 13.4.9），有
$op("nrd")(hat B^times) = F^times$。由关于范数的哈塞–席勒定理（主定理 14.7.4），有
$op("nrd")(B^times) = F^times_(>Omega,0)$，
其中 $Omega subset.eq Ram(B)$ 是实分歧位的集合，而
$F^times_(>Omega,0)$ 是在所有 $v in Omega$ 处均为正的元素集合（回顾 14.7.2）。

因此，约化范数（在每个分量中）给出满射
#eqn("27.7.2")[$op("nrd"): B^times backslash hat(B)^times slash hat(O)^times
  arrow.r F^times_(>Omega,0) backslash F^times slash op("nrd")(hat(O)^times).$]

现在我们将看到，(27.7.2) 中的群
$F^times_(>Omega,0) backslash F^times slash op("nrd")(hat(O)^times)$
是 $R$ 的某个类群。

#lem("27.7.3")[
子群
$op("nrd")(hat(O)^times) F^times_(>Omega,0) subset.eq F^times$
是有限指数开子群，并且包含 $F^times_(>0)$，即 $F^times$ 的全正元素群。若进一步 $O$ 是极大序，则
$op("nrd")(hat(O)^times) = hat(R)^times$。
]

*证明.* 在引理 13.4.9 中，我们看到，若 $O_p$ 是极大序，则
$op("nrd")(O_p^times) = R_p^times$；
对于 $p subset.eq R$ 中有限多个其余的 $p$，$R_p$-序 $O_p$ 在某个极大上序中的指数有限，因此
$op("nrd")(O_p^times)$ 是 $R_p^times$ 的有限指数开子群。将这些结论合在一起，我们得出
$op("nrd")(hat(O)^times)$ 是 $hat(R)^times$ 的有限指数开子群。

但 $F^times / R^times F^times_(>Omega_0) ≃ Cl_(Omega)^R$ 是有限群，因此
$[F^times : nrd(cal(O)^times) F^times_(>Omega_0)] =
 [F^times : R^times F^times_(>Omega_0)]
 [R^times F^times_(>Omega_0) : nrd(cal(O)^times) F^times_(>Omega_0)] < infinity$。
最后，我们有 $F^times_(>Omega_0) supset.eq F^times_(>0)$，因为后者可能要求在更多位上为正。□

*27.7.4.* 令
#eqn("27.7.5")[$G(cal(O)) := F^times_(>Omega_0) nrd(cal(O)^times) ≤ F^times .$]
由引理 27.7.3，$G(cal(O))$ 是包含 $F^times_(>0)$ 的有限指标开子群。由类域论 27.5.12，存在对应于 $G(cal(O))$ 的类域 $K$，即存在有限阿贝尔扩张 $K s u p e r s e t.eq F$ 以及阿廷同构
#eqn("27.7.6")[$Cl_(G(cal(O)))^R = F^times / G(cal(O)) arrow.r^(~) Gal(K|F) .$]
群 $Cl_(G(cal(O)))^R$ 只依赖于 $cal(O)$ 的属：若 $cal(O)' in Gen(cal(O))$，则 $cal(O)'$ 与 $cal(O)$ 局部同构，因此存在 $nu in B^times$ 使得 $cal(O)' = nu^(-1) cal(O) nu$，从而
$nrd(cal(O)'^times) = nrd(cal(O)^times)$。

#ex("27.7.7")[设 $F$ 是数域，$S$ 是 $F$ 的阿基米德位集合，因此 $R = Z_F$ 是 $F$ 的整数环。进一步设 $cal(O)$ 是极大序。则
$G(cal(O)) = F^times_(>Omega_0) R^times$。回顾 17.8.2，令 $Omega$ 为 $B$ 分歧的阿基米德位集合（它们必然都是实位），并令
$Cl_(Omega)^(Z_F) := F^times_(>Omega_0) backslash F^times / R^times$；等价地，$Cl_(Omega)^(Z_F)$ 是 $Z_F$ 的分式理想群模去由 $F^times_(>Omega_0)$ 中元素生成的主分式理想子群。于是，按定义有
$Cl_(G(cal(O)))^(Z_F) = Cl_(Omega)^(Z_F)$，从而得到满射
$ nrd: Cl_s(cal(O)) arrow.r Cl_(G(cal(O)))^(Z_F) = Cl_(Omega)^(Z_F)$。

考虑两个极端情形：若 $B$ 在所有实位都不分歧，则 $Omega = emptyset$，且
$Cl_(Omega)^(Z_F) = Cl^(Z_F)$ 是类群；若 $B$ 在所有实位都分歧，则
$Cl_(Omega)^(Z_F) = Cl_+^(Z_F)$ 是窄类群。]

#rem("27.7.8")[艾希勒的一个基本结果（定理 17.8.3）表明，只要存在 $v in S$ 使得 $B$ 在 $v$ 处不分歧，则约化范数映射 (27.7.2) 是单射，因而是双射，从而给出 $cal(O)$ 的类集与 $R$ 的某个类群之间的双射。下一章的主要结果就是这一主题。]

== 习题

除非另有说明，设 $F$ 是整体域，$B$ 是 $F$ 上的四元数代数。

#exer("27.1")[若在阿代尔环的定义中取直积而不是受限直积，则会失去局部紧性。更精确地，设 $\{X_i\}_(i in I)$ 是一族非空拓扑空间。证明
$X = product_(i in I) X_i$
是局部紧的，当且仅当每个 $X_i$ 都是局部紧的，并且除有限多个 $X_i$ 外其余全都是紧的。]

#exer("27.2")[复习群作用与基本集的语言（第 34.1 节）。

(a) 在 $Q$ 上赋予离散拓扑。我们有一个群作用 $Q c u r v e a r r o w Q$（通过加法）。证明
$Z times [0,1] subset.eq Q times R$
是此作用的基本集。
[提示：复习引理 27.1.13–27.1.14 中的论证。]

(b) 类似地，证明
$Q^times c u r v e a r r o w Q^times$
以及
$Z^times times R_(>0) subset.eq Q^times times R$
是此作用的基本集。]

#exer("27.3")[对素数 $p$，令
$p = (p,1,dots,1,p,1,dots) in A_Q$
为如下阿代尔：在第 $p$ 个分量和无穷分量中等于 $p$，在其他地方等于 $1$。

(a) 证明当 $p$ 遍历素数时，序列 $p$ 在 $A_Q^times$ 中不收敛；由此推出 $A_Q^times$ 不紧。

(b) 但是，证明序列 $p$ 有一个子序列在商群 $A_Q^times / Q^times$ 中收敛到单位元。]

#exer("27.4")[回顾
$hat(Z) = lim_(arrow.l) Z/n Z ≃ product_p Z_p$。

(a) 证明每个 $alpha in hat(Z)$ 都有唯一表示
$alpha = sum_(n=1)^infinity c_n n!$，
其中 $c_n in Z$ 且 $0 ≤ c_n ≤ n$。

(b) 证明作为有限群，$hat(Z)^times ≃ hat(Z) times product_(n=1)^infinity Z/n Z$。
[提示：考虑 $p$-进对数映射的乘积，并使用如下事实：对于每个素数幂 $p^e$，存在无穷多个素数 $q$ 使得 $p^e | (q - 1)$ 且 $p^(e+1) not| (q-1)$。]

(c) 对每个 $n in Z_(>0)$，证明自然映射
$Z/n Z arrow.r hat(Z)/n hat(Z)$
是同构。

(d) 证明从 $Z_(≥0)$ 到 $hat(Z)$ 的开子群集合存在一个双射，该双射将 $n$ 映为 $n hat(Z)$。]

#exer("27.5")[回顾 27.1.15，设圆柱群
$S o l = (R times hat(Z))/Z$
（其中 $Z$ 对角嵌入，并赋予商拓扑）。

(a) 证明 $S o l$ 是紧的、豪斯多夫的连通拓扑群。

(b) 证明作为拓扑群，$S o l ≃ A_Q / Q$。

(c) 证明
$S o l ≃ lim_(arrow.l) R / n Z$
其中关于整除关系的有向系统由 $n in Z_(≥1)$ 给出。

(d) 证明 $S o l$ 的道路连通分支群同构于 $hat(Z)/Z$，并由此推出 $S o l$ 不是道路连通的。
[提示：中性道路连通分支是 $Q times R$ 中 ${0} times R$ 的像。]]

#exer("27.6")[回顾按定义，集合 $U subset.eq A_F$ 是开集，当且仅当对于每个合适的 $S subset.eq P l_F$，$U intersection A_F^S$ 在 $A_F^S$ 中是开集。证明，$U subset.eq A_F$ 是开集，当且仅当对于每个 $a in A_F$，集合
$(a + U) intersection product_v R_v$
在 $product_v R_v$ 中是开集。]

#exer("27.7")[证明 $A_F^times$ 上的拓扑与由映射
$A_F^times arrow.r A_F times A_F,quad x mapsto (x,x^(-1))$
在 $A_F^times$ 上诱导的子空间拓扑一致。]

#exer("27.8")[证明若 $S$ 是合适的且 $O subset.eq B$ 是一个 $R(S)$-序，则
$A_B = \{(x_v)_v in product_v B_v : x_v in O_v " 对除有限多个 "v " 外的所有 "v\}$，

以及
$A_B^times = \{(x_v)_v in product_v B_v^times : x_v in O_v^times " 对除有限多个 "v " 外的所有 "v\}$。

因此，这一定义与 $O$（以及 $S$）的选择无关。]

#exer("27.9")[▷ 证明引理 27.5.6。]

#exer("27.10")[回到 27.5.13。令 $D_F$ 为 $F$ 的伊代尔类群中单位元 $1$ 的连通分支。证明 $D_F$ 是闭子群，并且
$D_F ≃ R times (R/Z)^c times S o l^(r+c-1)$，
其中 $r$ 是 $F$ 的实位数，$c$ 是复位数。对于 $F$ 为二次域的情形，分别在 $F$ 为实二次域和虚二次域时，明确解释这个同构：是什么“解释了”其中出现的各个因子？]

#exer("27.11")[▷ 设 $B$ 是有限维 $F$-代数。

(a) 证明 $B$ 在 $A_B$ 中是离散且闭的。
[提示：由乘积公式，$F$ 在 $A_F$ 中是离散的。]

(b) 证明 $B$ 在 $A_B$ 中是余紧的（在对角嵌入下），即
$A_B / B$ 是紧的。]

#exer("27.12")[给出 $A_B$ 中 $0$ 的邻域基本系，以及 $A_B^times$ 中 $1$ 的邻域基本系。]

#exer("27.13")[▷ 设 $A$ 是拓扑环。

(a) 假设 $A^times subset.eq A$ 具有诱导拓扑。举例说明映射
$x mapsto x^(-1)$
在 $A^times$ 上不一定连续。

(b) 现在嵌入
$A^times arrow.r A times A,quad x mapsto (x,x^(-1))$
并赋予 $A^times$ 子空间拓扑。证明在此拓扑下 $A^times$ 是拓扑群。]

#exer("27.14")[设 $S subset P l_F$ 是一个合适的集合。

(a) 证明 $R(S)$ 在
$F_S = product_(v in S) F_v$
中是离散的。
[提示：只需对 $0$ 的一个邻域证明，然后使用范数必须是整数这一事实。]

(b) 证明若 $O$ 是 $B$ 中的一个 $R(S)$-序，则 $O$ 在
$B_S = product_(v in S) B_v$
中是离散的。]

#exer("27.15")[设 $F$ 是整体域，$K$ 是 $F$ 的有限可分扩张。

(a) 证明
$A_K ≃ A_F tensor_F K$。
[提示：使用如下事实：
$F_v tensor_F K ≃ product_(w | v) K_w$，
其中 $w$ 遍历位于 $v$ 之上的位。]

(b) 证明
$A_K = \{(x_w)_w in product_w K_w : |Nm_(K_w/F_v)(x_w)|_v ≤ 1 " 对几乎所有 "v\}$，

但包含关系
$A_B = B tensor_F A_F subset.eq \{(x_v)_v in product_v B_v : |nrd(x_v)|_v ≤ 1 " 对几乎所有 "v\}$
是严格的，因此对 $B$ 而言相应命题不成立。]

#exer("27.16")[令 $R = R(S)$ 是整体环，$O$ 是 $B$ 中的一个 $R$-序。证明与 $O$ 相连的 $R$-序集合与
$B^times / N_(B^times)(O)$
之间存在双射，其中 $N_(B^times)(O)$ 是 $O$ 在 $B^times$ 中的正规化子。]

#exer("27.17")[将引理 27.7.3 推广如下：若 $O$ 是艾希勒序，则
$nrd(O^times) = R^times$。]
