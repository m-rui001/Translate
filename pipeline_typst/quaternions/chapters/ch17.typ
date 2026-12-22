#import "../style.typ": *


= 第17章　四元数理想的类

在第16章考察了格与理想的结构之后，现在转而研究它们的同构类。

== 17.1　▷理想类

为说明动机，设 $K$ 为二次数域，$S subset.eq K$ 为一个序。我们称 $S$ 的两个可逆分式理想 $a,b subset K$ 属于同一类，并记作 $a tilde.eq b$，如果存在 $c in K^times$ 使得 $c a=b$；我们将分式理想 $a$ 的类记作 $[a]$。当且仅当 $a$ 与 $b$ 作为 $S$-模同构时，才有 $a tilde.eq b$。可逆分式理想的集合在乘法下构成一个群 $Cl S$，它度量了 $S$ 不是主理想整环的程度。由闵可夫斯基的数的几何学，类群 $Cl S$ 是有限阿贝尔群：$Cl S$ 中的每个类都可以由一个整理想 $a subset.eq S$ 表示，并且其绝对范数有界（上界依赖于 $S$，但与该类无关），而满足这一界的理想只有有限多个。关于二次域中的序及其类数，以及与二次型的进一步联系，参见 Cox [Cox89, §7]。

四元数理想同构类的首次处理由 Brandt [Bra28] 给出。设 $B$ 是 $bb(Q)$ 上的四元数代数。在考察 $I subset B$ 的格的类时，我们作出选择，将格视为右模——左侧的考察完全类似，因为映射 $I mapsto overline(I)$ 可以在左、右之间转换。我们称格 $I,J subset.eq B$ 属于同一右类，并记作 $I tilde.eq_R J$，如果存在 $alpha in B^times$ 使得 $alpha I=J$；等价地，当且仅当 $I$ 与 $J$ 作为 $O_R(I)=O_R(J)$ 上的右模同构时，才有 $I tilde.eq_R J$。关系 $tilde.eq_R$ 显然是一个等价关系，而格 $I$ 的类记作 $[I]_R$。

设 $O subset B$ 是一个序。定义 $O$ 的右类集合为
$ Cls_R O := { [I]_R : I subset B " 可逆且 " O_R(I)=O } $；
等价地，$Cls_R O$ 是 $B$ 中可逆右 $O$-模的同构类集合。标准对合在 $Cls_R O$ 与类似定义的左类集合 $Cls_L O$ 之间诱导一个双射；下面始终在右侧工作，并经常将 $Cls O := Cls_R O$ 简写为 $Cls O$。

不幸的是，类集合 $Cls O$ 不具有群结构：它只是一个带基点的集合，其指定元素为 $[O]_R$。一个问题是上一章讨论过的乘法相容性。但即使允许在不相容的格之间作乘积，乘积也未必良定义：对于 $alpha in B^times$，格 $I J$ 与 $I alpha J$ 未必属于同一类，这是由于交换律失效所致。（这正是我们写作“$Cls$”而不是“$Cl$”的原因，用以提醒它只是一个类集合。）在第19章中，我们将描述自然出现的结构：格的类之间一个部分定义的乘法，即一个群胚。

无论如何，使用与交换情形相同的证明方法（数的几何学），我们将证明存在一个常数 $C$（依赖于 $O$），使得 $Cls O$ 中的每个类都可以由一个整理想 $I subset.eq O$ 表示，并满足
$N(I)=\#(O slash I) le C$。
由此得到下面的基本定理。

#thm("17.1.1")[设 $B$ 是 $bb(Q)$ 上的四元数代数，且 $O subset B$ 是一个序。则右类集合 $Cls O$ 是有限集。]

相应地，我们称 $\# Cls O in bb(Z)_(ge 1)$ 为 $O$ 的（右）类数。

右类集合在序之间如下转换。设 $O,O' subset B$ 是序。如果 $O tilde.eq O'$ 作为环同构，那么当然该同构诱导一个双射
$Cls O tilde.eq Cls O'$。
事实上，根据斯科伦–诺特定理，$O tilde.eq O'$ 当且仅当存在 $alpha in B^times$ 使得
$O'=alpha^(-1) O alpha$；由于历史原因，我们称 $O,O'$ 具有相同的型。

注意 $I=O alpha=alpha O'$ 的左序与右序分别满足 $O_L(I)=O$ 和 $O_R(I)=O'$（回忆 10.2.5）。更一般地，若存在一个可逆格 $J$，满足 $O_L(J)=O$ 且 $O_R(J)=O'$，则称 $O'$ 与 $O$ 相连，并称 $J$ 为连接理想。由于可逆格局部主，两个序相连，当且仅当它们局部具有相同的型（即局部同构）。若 $O'$ 与 $O$ 相连，则右乘一个 $O,O'$-连接理想 $J$，得到一个双射
#eqn("17.1.2")[$ [I]_R mapsto [I J]_R : Cls O tilde.eq Cls O' $]

我们定义 $O subset B$ 的属 $Gen O$ 为 $B$ 中局部同构于 $O$ 的序的集合，并定义 $O$ 的型集合 $Typ O$ 为 $O$ 的属中各序的 $R$-同构类集合。映射
#eqn("17.1.3")[$ [I]_R mapsto O_L(I) "的类" : Cls O arrow.r Typ O $]
是集合的满射，因此型集合是有限的；换言之，在同构意义下，$O$ 的属中只有有限多个序的型。$B$ 中所有极大序都属于同一属，因此特别地，$B$ 中极大序的共轭类只有有限多个。这样，$O$ 的右类集合也组织了由 $O$ 产生的序的各种型。

关于类数最基本的问题当然是它的大小（作为 $O$ 的函数）。在二次域的情形，类群的行为很大程度上取决于该域是虚的还是实的：对于负判别式 $d<0$，布劳尔–西格尔定理表明 $\# Cl S$ 的大小近似为 $sqrt(abs(d))$；相反，对于正判别式 $d>0$，通常会看到一个较小的类群以及相应较大的基本单位，但要无条件地证明这一说法是出了名的困难。

== 17.2　矩阵环

同样的二分性也出现在四元数代数的情形。为陈述最简洁的结果，我们假设 $O$ 是一个极大序。令 $D := disc B = discrd(O)$ 为 $B$ 的判别式。若 $B$ 是定定的，也就是说 $infinity in Ram B$，那么 $B$ 类似于虚二次域 $K$：范数是正定的。在这种情况下，$\# Cls O$ 的大小近似为 $D$，这是艾希勒质量公式的结果；该公式将在第25章讨论。另一方面，若 $B$ 是不定的，类似于实二次域，那么 $Cls O=1$，这次则是强逼近的结果；强逼近将在第28章讨论。正如交换情形一样，类数大小的估计使用解析方法，因此必须等到我们发展出所需工具之后才能进行。

首先，我们考察矩阵环的理想类；在本章其余部分转向更一般的方法之前，我们可以在这里使用线性代数的方法。

*17.2.1.* 设 $R$ 是一个主理想整环，分式域为 $F$，并令 $B=Mat_n(F)$。由推论 10.5.5，$B=Mat_n(F)$ 的每个极大序都与 $Mat_n(R)$ 共轭。此外，$Mat_n(R)$ 的每个双边理想都是主理想，由某个元素 $a in F^times$ 生成（如习题 7.5(b) 中那样利用矩阵单位乘以候选理想），因此 $Mat_n(R)$ 的分式双边理想群自然地与 $R$ 的分式理想群等同，而后者又同构于由 $R$ 的（主）非零素理想生成的自由阿贝尔群。

正如双边情形一样，$Mat_n(R)$ 的右类集合是平凡的。

#prop("17.2.2")[设 $R$ 是一个主理想整环，分式域为 $F$，并令 $B=Mat_n(F)$。设 $I subset.eq B$ 是一个 $R$-格，且 $O_L(I)$ 或 $O_R(I)$ 中至少有一个是极大序。则 $I$ 是主格，并且 $O_L(I)$ 与 $O_R(I)$ 都是极大序。

]

*证明.* 通过用 $r in R$ 重新缩放，我们可以设 $I$ 是整格。必要时，以转置格
$ I^t := { alpha^t : alpha in I } $
替换 $I$，从而交换左右序（习题 10.12），于是可以假设 $O_L(I)$ 是极大序。由推论 10.5.5，有
$O_L(I)=alpha^(-1) Mat_n(R) alpha$，其中 $alpha in B^times$；因此以 $alpha^(-1)I$ 替换 $I$ 后，可以假设
$O_L(I)=Mat_n(R)$。

现在我们遵循 Newman [New72, Theorem II.5]。设 $alpha_1,dots,alpha_m$ 是 $I$ 的 $R$-模生成元。考虑 $n m times n$ 矩阵
$ A=(alpha_1,dots,alpha_m)^t $。
通过在 $R$ 上作行约化（厄米特标准形，这是主理想整环上有限生成模结构定理的一部分），存在 $Q in GL_(n m)(R)$ 使得
$Q A=(beta,0)^t$，其中 $beta in Mat_n(R)$。

我们将证明 $I=Mat_n(R) beta$。令 $nu_(11),dots,nu_(1m) in Mat_n(R)$ 为 $Q$ 的前 $n$ 行中的分块矩阵。那么
$beta=nu_(11) alpha_1 + dots + nu_(1m) alpha_m$，
所以 $beta in I$，从而 $Mat_n(R) beta subset.eq I$。

反过来，令 $mu_(11),dots,mu_(m 1) in Mat_n(R)$ 为
$Q^(-1) in GL_(n m)(R)$ 的前 $n$ 列中的分块矩阵。由于
$Q^(-1)(beta,0)^t=A$，
我们有 $mu_(i 1) beta=alpha_i$，其中 $i=1,dots,m$，所以
$alpha_i in Mat_n(R) beta$。因此 $I subset.eq Mat_n(R) beta$。故
$I=Mat_n(R) beta$，于是 $O_R(I)$ 是极大序（16.2.3）。□

回到四元数代数的情形，我们有下述命题 17.2.2 的推论。

#cor("17.2.3")[设 $R$ 是一个戴德金整环，且 $B$ 是分式域为 $F=F r a c R$ 的四元数代数。设 $I subset.eq B$ 是一个 $R$-格，且 $O_L(I)$ 或 $O_R(I)$ 中至少有一个是极大序。则 $I$ 局部主，并且 $O_L(I)$ 与 $O_R(I)$ 都是极大序。

]

*证明.* 对于 $R$ 的每个素理想 $p$，$R_p$ 是一个离散赋值环，并且有以下两种可能性之一：或者
$B_p tilde.eq Mat_2(F_p)$，此时可以应用引理 17.2.2，得到 $I_p$ 是主格；或者 $B_p$ 是除代数，此时改用 13.3.10，得到 $I_p$ 是主格。□

== 17.3　格的类

在本章其余部分，设 $R$ 是一个戴德金整环，分式域为
$F=F r a c R$，并且 $B$ 是一个简单 $F$-代数。

#defn("17.3.1")[设 $I,J subset.eq B$ 是 $R$-格。我们称 $I,J$ 属于同一右类，并记作 $I tilde.eq_R J$，如果存在 $alpha in B^times$ 使得 $alpha I=J$。]

*17.3.2.* 始终在右侧工作；在左侧可以作出相应的定义。当 $B$ 具有标准对合时，映射 $I mapsto overline(I)$ 交换左与右。

#lem("17.3.3")[设 $I,J subset.eq B$ 是 $R$-格。以下条件等价：

(i) $I tilde.eq_R J$；

(ii) $I$ 与 $J$ 作为 $O_R(I)=O_R(J)$ 上的右模同构；以及

(iii) $(J:I)_L$ 是一个主 $R$-格。

]

*证明.* 对于 (i) $arrow.r$ (ii)，若 $I tilde.eq_R J$，则 $J=alpha I$，其中 $alpha in B^times$，所以 $O_R(J)=O_R(I)$，并且左乘 $alpha$ 的映射给出一个右 $O$-模同构 $I arrow.r J$。

反过来，对于 (ii) $arrow.r$ (i)，设
$phi: I arrow.r J$
是右 $O$-模同构。则
$phi_F: I tensor_R F=B arrow.r J tensor_R F=B$
是 $B$ 的右 $B$-模自同构。由例 7.2.14，同构必由某个 $alpha in B^times$ 的左乘得到，因此限制到 $I$ 上时，$phi$ 也由该映射给出。

接下来证明 (i) $arrow.r$ (iii)。设 $alpha I=J$，其中 $alpha in B^times$。则
$ (J:I)_L = { beta in B : beta I subset.eq J=alpha I } = alpha O_L(I) $
是主格。逆向蕴含同理。□

关系 $tilde.eq_R$ 在 $B$ 中的 $R$-格集合上定义了一个等价关系，而 $R$-格 $I$ 的等价类记作 $[I]_R$。如果 $I$ 是可逆 $R$-格，那么类 $[I]_R$ 中的每个格都是可逆的，我们称该类是可逆的。

根据引理 17.3.3(b)，我们按照右序来组织格的类。设 $O subset B$ 是一个 $R$-序。

*定义 17.3.4.* $O$ 的（右）类集为

$"Cls"_R O := { [I]_R : I "为可逆右分式" $O$-"理想" }$。

鉴于 17.3.2，在不会引起混淆时，我们很快将简写为 $"Cls" O := "Cls"_R O$，并省略类上的下标 $R$。

#rem("17.3.5")[记号 $"Cl" O$ 也用于表示类集，但有时它表示稳定自由类群或其他某种变体。我们使用 $"Cls"$ 是为了强调我们处理的是类集。]

*17.3.6.* 集合 $"Cls"_R O$ 有一个特殊元素 $[O]_R in "Cls"_R O$，因而它具有带基点集的结构（即一个带有特殊元素的集合）。然而，一般而言，它在乘法下并不具有群结构：对于类 $[I]_R,[J]_R$，当 $alpha in B^times$ 时有 $[alpha J]_R = [J]_R$，但我们未必有 $[I alpha J]_R = [I J]_R$，这是因为乘法不具有交换性。

*17.3.7.* 采用与命题 17.2.2 中类似的论证，无论是在局部进行论证，还是使用伪基（9.3.7），都得到如下结果 [CR81, (4.13)]。

设 $R$ 是分式域为 $F = "Frac" R$ 的戴德金整环，并设 $I subset.eq B$ 是一个 $R$-格，满足 $O_L(I) = M_n(R)$。则存在 $beta in "GL"_n(F)$ 以及分式理想 $a_1, dots, a_n$，使得

#eqn("17.3.8")[$I = M_n(R) "diag"(a_1, dots, a_n) beta$]

其中，$"diag"(a_1, dots, a_n)$ 是以给定分式理想中的元素为对角线元素的矩阵所成的 $R$-模。表示式 (17.3.8) 称为 $R$-模 $I$ 的厄米特标准形，因为它推广了主理想整环上的厄米特标准形（允许系数理想）。

由 9.3.10，斯泰因茨类 $[a_1 dots a_n] in "Cl" R$ 被唯一确定。转到右侧后，这给出双射

#eqn("17.3.9")[$"Cl" R tilde.eq "Cls"_R(M_n(R)), quad
[a] mapsto [mat(a, 1, dots, 1) M_n(R)]_R$]

== 17.4　序的类型

接下来，我们考察序的同构类。设 $O,O' subset.eq B$ 是 $R$-序。

#defn("17.4.1")[若存在 $alpha in B^times$ 使得 $O' = alpha^(-1) O alpha$，则称 $O,O'$ 具有相同的类型。]

#lem("17.4.2")[$R$-序 $O,O'$ 具有相同的类型，当且仅当它们作为 $R$-代数同构。]

*证明.* 若 $O,O'$ 具有相同的类型，则它们同构（同构由共轭给出）。

反之，若 $varphi: O tilde.eq O'$ 是 $R$-代数同构，则将标量扩张到 $F$，得到 $F$-代数自同构
$varphi_F: O_F = B tilde.eq B = O'_F$。根据斯科伦–诺特定理（推论 7.7.4），这样的自同构由某个 $alpha in B^times$ 的共轭给出，因此 $O,O'$ 具有相同的类型。$quad square$

*17.4.3.* 若 $O,O'$ 具有相同的类型，则同构 $O tilde.eq O'$ 诱导出带基点集的双射
$"Cls" O tilde.eq "Cls" O'$。根据引理 17.4.2，这样的同构由某个 $alpha in B^times$ 所给出的共轭 $O' = alpha^(-1) O alpha$ 提供。主格 $I = O alpha = alpha O'$ 满足 $O_L(I) = O$ 且 $O_R(I) = O'$。

推广 17.4.3，如果两个序在如下意义下相连，则它们的类集之间也存在双射。

#defn("17.4.4")[$O$ 与 $O'$ 相连，是指存在一个局部主的分式 $O,O'$-理想 $J subset.eq B$。这样的 $J$ 称为连接理想。]

相连关系是 $R$-序集合上的等价关系。若两个 $R$-序 $O,O'$ 具有相同的类型，则它们由一个主连接理想相连（17.4.3）。

#defn("17.4.5")[若对于 $R$ 的每个素理想 $p$，$O_p$ 与 $O'_p$ 具有相同的类型（即 $O_p tilde.eq O'_p$），则称 $O,O'$ 局部具有相同的类型，或称它们局部同构。]

#lem("17.4.6")[$R$-序 $O,O'$ 相连，当且仅当 $O,O'$ 局部同构。]

*证明.* 设 $J$ 是连接理想，即一个局部主的分式 $O,O'$-理想。则对于 $R$ 的所有素理想 $p$，都有 $J_p = O_p alpha_p$，其中 $alpha_p in B_p$，从而
$O'_p = O_R(I_p) = alpha_p^(-1) O_p alpha_p$。因此 $O$ 与 $O'$ 局部同构。

反之，若 $O,O'$ 局部同构，则对于 $R$ 的所有素理想 $p$，都有
$O'_p = alpha_p^(-1) O_p alpha_p$，其中 $alpha_p in B_p$。由于 $R$ 是戴德金整环，对于除有限多个素理想 $p$ 之外的所有 $p$，都有 $O'_p = O_p$，因此对于除有限多个素理想 $p$ 之外的所有 $p$，我们可以取 $alpha_p in O_p = O'_p$。于是，根据格的局部—整体原理，存在一个 $R$-格 $I$，满足 $I_p = O_p alpha_p$，而 $I$ 是一个局部主的分式 $O,O'$-理想。$quad square$

#lem("17.4.7")[若 $O,O' subset.eq B$ 是极大 $R$-序，则 $O O'$ 是一个 $O,O'$-连接理想。]

引理 17.4.7 中的乘积不一定相容。

*证明.* 由于 $O,O'$ 是 $R$-格，它们的乘积 $I := O O'$ 是一个 $R$-格。显然有 $O subset.eq O_L(I)$，右侧也同样成立；但 $O,O'$ 是极大的，因而等号成立，且 $I$ 是一个分式 $O,O'$-理想。最后，由命题 16.6.15(b)，$I$ 是可逆的，因此根据主定理 16.6.1，它是局部主的。$quad square$

类比于类集，我们作如下定义。

#defn("17.4.8")[设 $O subset B$ 是一个 $R$-序。$O$ 的属 $"Gen" O$ 是 $B$ 中与 $O$ 局部同构的 $R$-序的集合。$O$ 的型集 $"Typ" O$ 是 $O$ 的属中各序的同构类集合。]

*17.4.9.* 同一属中的序具有共同的约化判别式，因为根据推论 15.2.9，判别式可以在局部定义，并且在（局部）同构类上是良定义的。

*17.4.10.* 回顾第 15.5 节，在四元数代数 $B$ 中，极大 $R$-序只有一个属——也就是说，任意两个极大序都局部同构——并且该属具有良定义的约化判别式，等于 $"disc"_R B$。

连接序的重要性由以下结果体现。

#lem("17.4.11")[设 $O,O'$ 是相连的 $R$-序，且 $J$ 是一个连接 $O,O'$ 的理想。则映射
$[
"Cls"_R O tilde.eq "Cls"_R O', quad [I]_R mapsto [I J]_R,
quad [I' J^(-1)]_R arrow [I']_R
]$
"互为逆双射。特别地，若" $O' in "Gen" O$"，则"
$\# "Cls"_R O = \# "Cls"_R O'$"。"]

*"证明".* "按定义，"$J$ "是可逆的，且" $O_L(J) = O$"、"$O_R(J) = O'$"。因此，映射" $I mapsto I J$ "在可逆右" $O$-"理想集合与可逆右" $O'$-"理想集合之间诱导出一个双射"（"引理" 16.5.11）"，其逆映射为" $I' mapsto I' J^(-1)$"，并且这些乘积中的每一个都相容。由于它与" $B$ "中的左乘相容，即对于所有" $alpha in B^times$ "都有" $(alpha I)J = alpha(I J)$"，故该映射诱导出双射"
$"Cls" O tilde.eq "Cls" O'$"。"$quad square$

#rem("17.4.12")["引理" 17.4.11 "中的等价是莫里塔等价的一种形式：见注" 7.2.20"。"]

"引理" 17.4.11 "表明，右类集的基数在属" $"Gen" O$ "上是良定义的；当然，型集的基数在该属上也是良定义的"（"因为它就是同构类的数目"）"。"

#lem("17.4.13")[
"映射"
$[
"Cls"_R O arrow.r "Typ" O, quad [I]_R mapsto O_L(I) "的类"
]$
是集合之间的满射。
]

*证明.* 若 $O'$ 与 $O$ 相连，则存在一个连接 $O',O$ 的理想 $I$，并且 $[I]_R in "Cls"_R O$，其左序 $O_L(I)$ 同构于 $O'$。$quad square$

#rem("17.4.15")[映射 (17.4.14) 的纤维由双边理想的类给出：见命题 18.5.10。]

*17.4.16.* 设 $B = M_2(F)$ 且 $O = M_2(R)$。根据双射 (17.3.9)，对于 $[a] in "Cl" R$，$"Cls"_R(M_2(R))$ 中的类由

$ I_a = mat(R, a; R, R) $

表示。因此

$ O_L(I_a) = mat(R, a; a^(-1), R)"。" $

我们将在稍后（28.5.11）看到存在双射

#eqn("17.4.17")[$"Cl" R / ("Cl" R)^2 tilde.eq "Typ" M_2(R), quad
[a] "的平方类" mapsto mat(R, a; a^(-1), R) "的类"$]

== 17.5　▷类集的有限性：整数上的情形

在接下来的两节中，我们将利用数的几何证明可逆右（分式）$O$-理想的集合 $"Cls" O$ 是有限的。本节处理最简单的情形，即 $B$ 在 $QQ$ 上是定的；下一节考虑一般情形。关于数的几何这一丰富理论的进一步阅读材料，参见 Cassels [Cas97]、Gruber–Lekkerkerker [GrLe87] 以及 Siegel [Sie89]。

我们的策略如下：若 $J$ 是一个可逆右 $O$-理想，我们将证明存在 $alpha in J^(-1)$，使得 $alpha J = I subset.eq O$，并且绝对范数
$N(I) = \#(O / I) le C$，
其中 $C in RR_(>0)$ 与 $J$ 无关。然后，由于绝对范数有界的右 $O$-理想只有有限多个，结论便随之成立。

我们从一些定义开始（略微推广定义 9.3.1）。

#defn("17.5.1")[欧几里得格是一个 $ZZ$-子模 $Lambda subset.eq RR^n$，满足 $Lambda tilde.eq ZZ^n$ 且 $RR Lambda = RR^n$。欧几里得格 $Lambda$ 的余体积为
$"covol"(Lambda) = "vol"(RR^n / Lambda)$。]

*17.5.2.* 等价地，欧几里得格 $Lambda subset RR^n$ 是 $RR^n$ 的一组基的 $ZZ$-张成；若
$Lambda = sum_i ZZ a_i$，
则
$"covol"(Lambda) = abs(det((a_(i j))_(i,j)))$。

#lem("17.5.3")[$RR^n$ 的子群 $Lambda subset RR^n$ 是欧几里得格，当且仅当 $Lambda$ 是离散的且商空间 $RR^n / Lambda$ 是紧的。]

*证明.* 习题 17.6。$quad square$

#defn("17.5.4")[设 $X subset.eq RR^n$ 是一个子集。

(a) 若对于所有 $x,y in X$ 以及 $t in [0,1]$，都有 $t x + (1 - t)y in X$，则称 $X$ 是凸的。

(b) 若对于所有 $x in X$ 都有 $-x in X$，则称 $X$ 是对称的。]

闵可夫斯基数的几何的主要结果是以下凸体定理。

#thm("17.5.5", title: [闵可夫斯基])[设 $X subset.eq RR^n$ 是 $RR^n$ 的闭、凸、对称子集，且 $Lambda subset RR^n$ 是一个欧几里得格。若
$"vol"(X) ge 2^n "covol"(Lambda)$，
则存在 $0 ne alpha in Lambda sect X$。]

下面的命题可以看作是对赫尔维茨序中所作工作的推广（11.3.1）。

#prop("17.5.6")[设 $B$ 是 $bb(Q)$ 上的定定四元数代数，且 $cal(O) subset.eq B$ 是一个序。则 $cal(O)^times = cal(O)^1$ 是有限群，并且 $Cls cal(O)$ 中的每个右理想类都可由一个整右 $cal(O)$-理想表示，满足
$ N(I) le frac(8 discrd(cal(O)), pi^2) $
且右类集 $Cls cal(O)$ 有限。]

*证明.* 设 $B = (a,b)/(bb(Q))$，其中 $a,b in bb(Z)_(<0)$。由于 $B$ 是定的，存在嵌入 $B arrow.r B_infinity = B tensor_(bb(Q)) bb(R) tilde.eq bb(H)$。在 $B_infinity tilde.eq bb(R)^4$ 中，范数为约化范数的欧几里得空间里，序 $cal(O)$ 是一个欧几里得格。因此，$cal(O)^1$ 是紧集 $B_infinity^1 tilde.eq bb(H)^1$ 的离散子集，故为有限集。

具体而言，我们作如下识别：
#eqn("17.5.7")[$B_infinity tilde.eq bb(R)^4, quad t + x i + y j + z i j mapsto (sqrt(2)t, x sqrt(abs(a)), y sqrt(abs(b)), z sqrt(abs(a b)))$]
在此识别下，对于 $alpha in B$，有 $2 op("nrd")(alpha) = norm(alpha)^2$，并且 $c o v o l(cal(O)) = discrd(cal(O))$（习题 17.7）。

设 $J subset.eq B$ 是一个可逆右分式 $cal(O)$-理想。为找到满足 $[I] = [J]$ 且为整理想的 $I$，我们寻找一个较小的 $alpha in J^(-1)$，使得 $I = alpha J subset.eq cal(O)$。作为体积的量度，通过计算陪集并应用定义 (16.4.9)，得到
#eqn("17.5.8")[$c o v o l(J^(-1)) = [cal(O) : J^(-1)]_(bb(Z)) c o v o l(cal(O)) = N(J^(-1)) discrd(cal(O)).$]
取 $c > 0$ 满足 $c^4 = (32/pi^2)c o v o l(J^(-1))$，并令
$ X = {x in bb(R)^4 : norm(x) le c}. $
则 $X$ 是闭、凸且对称的，并且 $vol(X) = pi^2 c^4/2 = 16 c o v o l(J^(-1))$。由闵可夫斯基定理（定理 17.5.5），存在 $0 ne alpha in J^(-1) sect X$，且
#eqn("17.5.9")[$N(alpha J) = Nm_(B|bb(Q))(alpha)N(J) = op("nrd")(alpha)^2N(J) = frac(1,4)norm(alpha)^4N(J) le frac(1,4)c^4N(J) = frac(8 discrd(cal(O)), pi^2).$]
由于 $alpha$ 非零且 $B$ 是除代数，故 $alpha in B^times$。又因 $alpha in J^(-1)$，整右分式 $cal(O)$-理想 $I = alpha J subset.eq cal(O)$ 正是所求。

若 $I subset.eq cal(O)$ 且 $N(I) = \#(cal(O)/I) le C$，其中 $C in bb(Z)_(>0)$，则 $C cal(O) subset.eq I subset.eq cal(O)$，因此 $I$ 只有有限种可能，第二个结论随之成立。□

== 17.6　例子

我们暂停一下，来看一个较为详细的例子。下面的引理是从后文借来的。

#lem("17.6.1")[设 $e in bb(Z)_(ge 0)$。则每个满足 $op("nrd")(I) = p^e$ 的主右 $Mat_2(bb(Z)_p)$-理想 $I$，都可写成 $I = alpha Mat_2(bb(Z)_p)$，其中
$ alpha = mat(p^u, 0; c, p^v), quad u,v in bb(Z)_(ge 0), quad u+v=e, quad c in bb(Z)/p^v bb(Z). $]

*证明.* 该引理由不变因子理论得出；更一般的论述见引理 26.4.1。□

#ex("17.6.3")[设 $B = (-1,-23)/(bb(Q))$，并令
$ cal(O) = bb(Z) + bb(Z)i + bb(Z) frac(1+j,2) + bb(Z) frac(i(1+j),2). $
我们有 $discrd(cal(O)) = disc B = 23$，故 $cal(O)$ 是极大序；且 $beta = (1+j)/2$ 满足 $beta^2 - beta + 6 = 0$。为方便起见，令 $alpha = i$，于是 $cal(O) = bb(Z) l a n g l e alpha,beta r a n g l e$。因此
#eqn("17.6.4")[$alpha beta + beta alpha = alpha.$]

由命题 17.5.6，只需计算满足 $op("nrd")(I)^2 = N(I) le 8(23)/pi^2 le 18.7$ 的可逆右 $cal(O)$-理想 $I subset.eq cal(O)$，所以 $op("nrd")(I) le 4$。当 $op("nrd")(I)=1$ 时，只可能有 $I=cal(O)$，其类 $[I_1]=[cal(O)]$。令 $cal(O)_1=cal(O)$。

接着考虑 $op("nrd")(I)=2$，并参照引理 17.6.1。由于 $B$ 在 2 处分裂，存在嵌入
$ cal(O) arrow.r Mat_2(bb(Z)_2), quad alpha,beta mapsto mat(0,-1;1,0), mat(0,-1;6,b_0), $
其中 $b_0 = 2+8+16+32+cdots in bb(Z)_2$ 满足 $b_0^2-b_0+6=0$，且 $b_0 equiv 0 (mod 2)$。我们有
$ beta, beta+1, (alpha+1)beta equiv mat(1,0;0,0), mat(0,0;0,1), mat(1,0;1,0) quad (mod 2), $
于是得到三个右理想
#eqn("17.6.5")[$I_(1:0) = 2cal(O) + beta cal(O), quad I_(0:1) = 2cal(O) + (beta-1)cal(O), quad I_(1:1) = 2cal(O) + (alpha+1)beta cal(O),$]
它们分别以对应的非零列向量标记。若这三个理想中有一个是主理想，则它由一个约化范数为 2 的元素生成。我们有
#eqn("17.6.6")[$op("nrd")(t+x alpha+y beta+z alpha beta) = t^2+t y+x^2+x z+6y^2+6z^2 backslash &= (t+frac(y,2))^2+(x+frac(z,2))^2+frac(23,4)y^2+frac(23,4)z^2.$]]

因此，若 $gamma in cal(O)$ 且 $op("nrd")(gamma)=2$，则 $t,x,y,z in bb(Z)$，于是 $y=z=0$ 且 $t=x=1$。也就是说，$I_(1:1)=(alpha+1)cal(O)$ 是主理想，而 $I_(1:0)$、$I_(0:1)$ 不是主理想。但是 $[I_(1:0)] = [I_(0:1)]$，因为 $alpha I_(1:0)=I_(0:1)$，其中 $alpha in cal(O)^times$，并且由 (17.6.4) 有
$ alpha(2cal(O)+(beta-1)cal(O)) = 2alpha cal(O)+alpha(beta-1)cal(O) = 2cal(O)-beta alpha cal(O) = I_(0:1). $
（确切地说，$alpha I_(1:0)=I_(0:1)$，因为 $alpha in cal(O)_L(I)$。）这样，我们恰好找到一个新的右理想类 $[I_2]=[I_(1:0)]$。计算其左序得到
$ cal(O)_2 := cal(O)_L(I_2) = bb(Z)+beta bb(Z)+frac(i(1+3j),4)bb(Z)+(2i j)bb(Z) subset.eq B, $
而且还有一个新型 $[cal(O)_2] ne [cal(O)_1] in Typ cal(O)$。

类似地，我们找到 4 个约化范数为 3 的右理想，并恰好得到一个新的右理想类，其代表元为右理想 $I_3=3cal(O)+(alpha+1)beta cal(O)$。例如，利用 (17.6.6) 可知 $I'=3cal(O)+beta cal(O)$ 不是主理想：令
$ (I':I_2)_L = I'I_2^(-1) = frac(1,2)I'I_2, $
并可找到一个最短向量
$ (1-beta)/2 in (I':I_2)_L, $
故 $[I']=[I_2]$。

对约化范数为 4 的理想重复此过程（习题 17.8），我们得到
$ Cls cal(O) = {[I_1],[I_2],[I_3]} $
并令 $cal(O)_3 := cal(O)_L(I_3)$。验证它与前两个序都不同构后，得到
$ Typ cal(O) = {[cal(O)_1],[cal(O)_2],[cal(O)_3]}. $

== 17.7　数环上的类集有限性

现在我们转向一般情形。

#thm("17.7.1", title: [主定理])[$F$ 是一个数域，$S subset.eq P l F$ 是适格集，且 $R=R(S)$ 是 $F$ 中的 $S$-整数环。设 $B$ 是 $F$ 上的四元数代数，且 $cal(O) subset.eq B$ 是 $B$ 中的一个 $R$-序。则类集 $Cls cal(O)$ 和型集 $Typ cal(O)$ 都是有限的。]

我们称 $\# Cls cal(O)$ 为 $cal(O)$ 的（右）类数。（根据 17.3.2，适当定义的左类数等于右类数。）本书第三部分将从解析角度大幅改进这一结果；本节使用数论几何的证明有易于直观理解的优点，适用范围相当广，并且是算法方面内容的出发点。

*17.7.2.* 在开始之前，先作两个简单的约化。由引理 17.4.13，型集有限性可由右类集有限性推出。若 $R=Z_F$ 是 $F$ 的整数环，则一般情形可由以下映射满射这一事实推出：对于适格集 $S$，
#eqn("17.7.3")[$Cls cal(O) arrow.r Cl(cal(O) tensor_R R(S)), quad [I] mapsto [I tensor_R R(S)].$]

设 $F$ 是一个次数为 $n=[F:bb(Q)]$ 的数域，令 $R=Z_F$ 为 $F$ 的整数环，并设 $B$ 是 $F$ 上的四元数代数。

*17.7.4.* 假设 $F$ 有 $r$ 个实位和 $c$ 个复位，因此 $n=r+2c$。那么
#eqn("17.7.5")[$F arrow.r F_infinity = F tensor_(bb(Q)) bb(R) tilde.eq b i g o p_(v|infinity) F_v tilde.eq bb(R)^r times bb(C)^c.$]
取 $bb(C)$ 的基 $1,i$，得到 $F_infinity tilde.eq bb(R)^n$。于是，在嵌入 (17.7.5) 下，整数环 $R tilde.eq bb(Z)^n$ 作为欧几里得格离散地嵌入 $F_infinity tilde.eq bb(R)^n$ 中。

*17.7.6.* 假设 $B=(a,b)/F$，并令 $1,i,j,k$ 为 $B$ 的标准基，其中 $k=i j$，于是 $B=F oplus F i oplus F j oplus F k tilde.eq F^4$（作为 $F$-向量空间）。那么
#eqn("17.7.7")[$B arrow.r B_infinity = B tensor_(bb(Q)) bb(R) tilde.eq B tensor_F F_infinity tilde.eq F_infinity^4.$]
在这四个分量中分别应用 (17.7.5)，嵌入 (17.7.7) 便给出识别 $B_infinity tilde.eq (bb(R)^n)^4 tilde.eq bb(R)^(4n)$。

$R l a n g l e i,j,k r a n g l e=R+R i+R j+R k$ 在 $B_infinity$ 中离散，正是因为 $R$ 在 $F$ 中离散。于是，$R$-序 $cal(O)$ 也在 $B_infinity$ 中离散，因为 $[cal(O):R l a n g l e i,j,k r a n g l e]_(bb(Z)) < infinity$。因此，$cal(O)$ 在 $bb(R)^(4n)$ 中具有欧几里得格的结构。

上一节中，实向量空间 $B_infinity$ 在约化范数下是欧几里得空间。一般而言，情况不必如此。相反，我们寻找一个正定二次型 $Q:B_infinity arrow.r bb(R)$，使其按如下意义控制约化范数：要求对于所有 $alpha in B subset.eq B_infinity$，
#eqn("17.7.8")[$|Nm_(F/bb(Q))(op("nrd")(alpha))| le Q(alpha)^n.$]

#rem("17.7.9")[关于可能的控制函数 (17.7.8)：一般而言，这样的选择有不可数多个，而控制函数的参数化作为约化理论的一部分出现在几何背景中。正如后文将会看到的，由强逼近（见定理 17.8.3），这里唯一值得考虑的“有趣”情形是 17.7.10。]

*17.7.10.* 设 $B$ 是数域 $F$（其中 $F$ 为全实数域）上的全定四元数代数（定义 14.5.7）。则二次型
#eqn("17.7.11")[$Q:B_infinity arrow.r bb(R), quad alpha mapsto Tr_(F/bb(Q))(op("nrd")(alpha)) = sum_(v|infinity) v(op("nrd")(alpha)).$]

正定：$B_v tilde.eq cal(H)$，因此 $v(op("nrd")(alpha)) ge 0$，且等号成立当且仅当 $alpha = 0$。我们称这个二次型为绝对约化范数。在此情形下，由算术—几何平均不等式，

#eqn("17.7.12")[$abs(Nm_(F slash Q)(op("nrd")(alpha)))^(1/n) le 1/n sum_(v) v(op("nrd")(alpha)) = 1/n sum_(v) Q(alpha) = Q(alpha).$]

其中等号成立当且仅当对于所有 $v$，$v(op("nrd")(alpha))$ 都相同。

我们暂停一下，指出 17.7.10 的以下重要推论。

#lem("17.7.13")[设 $B$ 是全实域 $F$ 上的全定四元数代数，且 $O subset.eq B$ 是一个 $Z_F$-序。则约化范数为 $1$ 的单位群
$O^1 = { gamma in O : op("nrd")(gamma) = 1 }$
是有限群。]

在引理 17.7.13 中，若 $F = QQ$，则 $O^times = O^1$，所以我们已经刻画了整个单位群。

*证明.* 如同在 17.7.10 中，我们赋予
$B_R := B tensor_Q RR tilde.eq cal(H)^n tilde.eq RR^(4n)$
以绝对约化范数，从而使 $O$ 成为一个欧几里得格（17.7.7）。由算术—几何平均不等式（17.7.12），有

#eqn("17.7.14")[$O^1 = { gamma in O : Q(gamma) = n }.$]

但是，集合
${ x in B_R : Q(x) = n }$
是 $RR^(4n)$ 中的一个椭球，因而是紧的；而 $O$ 是一个格，因而是离散的。因此它们的交集 $O^1$ 是有限的。$square$

*17.7.15.* 现在我们将 17.7.10 推广到一般情形。对于 $F$ 的一个无穷位 $v$，定义

$Q_v : B_v arrow.r RR,$

$ t + x i + y j + z i j |arrow.r abs(v(t))^2 + abs(v(a)) abs(v(x))^2 + abs(v(b)) abs(v(y))^2 + abs(v(a b)) abs(v(z))^2; $

于是 $Q_v$ 是 $B_v$ 上的正定二次型，并且

$abs(v(op("nrd")(alpha))) = abs(v(t^2 - a x^2 - b y^2 + a b z^2))$
#eqn("17.7.16")[$le abs(v(t))^2 + abs(v(a)) abs(v(x))^2 + abs(v(b)) abs(v(y))^2 + abs(v(a b)) abs(v(z))^2$ \ $ = Q_v(alpha).$]

令 $m_v = 1, 2$，分别取决于 $v$ 是实位还是复位，并定义

#eqn("17.7.17")[$Q : B_infinity tilde.eq product_(v | infinity) B_v arrow.r RR,$ \ $ (alpha_v)_v |arrow.r sum_(v | infinity) m_v Q_v(alpha_v). $]

于是 $Q$ 是 $B_infinity$ 上的正定二次型，同样称为绝对约化范数（相对于 $a,b$）。它取决于表示
$B = (a,b slash F)$
的选择。然而，由（17.7.16）及算术—几何平均不等式得到

#eqn("17.7.18")[$abs(Nm_(F slash Q)(op("nrd")(alpha)))^(1/n) le 1/n sum_(v | infinity) m_v abs(v(op("nrd")(alpha)))$ \ $ le 1/n sum_(v | infinity) m_v Q_v(alpha) = Q(alpha).$]

我们现在可以证明本节的主要结果。

#prop("17.7.19")[存在一个显式常数 $C in RR_(>0)$，使得对于所有 $R$-序 $O$，$Cls O$ 中的每个右理想类都可由某个整右 $O$-理想 $I$ 表示，并且
$N(I) le C N(op("discrd")(O))$。]

*证明.* 若 $B tilde.eq Mat_2(F)$，则我们调用 17.3.7，其中此类界由 $Cl R$ 的有限性推出。因此我们可以假设 $B$ 是除环。

令
#eqn("17.7.20")[$X = { (x_i)_i in RR^(4n) : Q(alpha) le 1 }.$]
则 $X$ 是闭的、凸的且对称的。

设 $O$ 是 $B$ 中的一个 $R$-序，且 $J$ 是一个可逆右分式 $O$-理想。如同在（17.5.8）中，计数陪集得到

#eqn("17.7.21")[$c o v o l(J^(-1)) = N(J)^(-1) c o v o l(O).$]

令

#eqn("17.7.22")[$c := (2^(4n) c o v o l(J^(-1)) / vol(X))^(1/(4n)).$]

则
$vol(c X) = c^(4n) vol(X) = 2^(4n) c o v o l(J^(-1))$。
由闵可夫斯基定理，存在
$0 ne alpha in J^(-1) sect c X$，
因而 $Q(alpha) le c^2$。由（17.7.18），

$abs(Nm_(F slash Q)(op("nrd")(alpha))) le 1/n Q(alpha)^n le c^(2n).$

因此

$N(alpha J) = abs(Nm_(F slash Q)(op("nrd")(alpha)))^(2) N(J)$
$ le c^(4n) N(J)$
$ = (2^(4n) N(J)^(-1) c o v o l(O) / vol(X)) N(J)$
#eqn("17.7.23")[$= 2^(4n) c o v o l(O) / vol(X)$ \ $ = C N(op("discrd")(O)).$]

其中

#eqn("17.7.24")[$C := 2^(4n) / (n^(2n) vol(X)) * c o v o l(O) / N(op("discrd")(O)).$]

比值
$c o v o l(O) / N(op("discrd")(O))$
是与 $O$ 无关的常数：若 $O'$ 是另一个 $R$-序，则

$N(op("discrd")(O')) / c o v o l(O')$
$ = [O : O']_Z N(op("discrd")(O)) / ([O : O']_Z c o v o l(O))$
$ = N(op("discrd")(O)) / c o v o l(O).$

由于 $alpha$ 非零且 $B$ 是除代数，我们得到 $alpha in B^times$；又因为 $alpha in J^(-1)$，所以理想 $I = alpha J$ 即为所需。$square$

#rem("17.7.25")[关于全定情形中闵可夫斯基界的一个显式版本，以及对紧区域的精心选择，参见 Kirschmer [Kir2005, Theorem 3.3.11]。]

#lem("17.7.26")[对于所有 $C > 0$，满足 $N(I) le C$ 的整右 $O$-理想 $I$ 只有有限多个。]

*证明.* 我们可以假设 $C in ZZ$。若 $I subset.eq O$，则
$N(I) = [O : I]_Z le C$，
因此
$C O subset.eq I subset.eq O$。
但是群 $O / C O$ 是有限阿贝尔群，而 $I$ 只有有限多个可能性。$square$

现在我们已经具备了主要定理所需的各项要素。

*主定理 17.7.1 的证明.* 合并命题 17.7.19、17.7.2 中的约化以及引理 17.7.26。$square$

#rem("17.7.27")[有限性陈述（主定理 17.7.1）可以推广为 Jordan–Zassenhaus 的以下定理。设 $R$ 是 Dedekind 整环，$F = F r a c(R)$ 是一个整体域，$O subset.eq B$ 是有限维半单代数 $B$ 中的一个 $R$-序，且 $V$ 是一个左 $B$-模。满足 $O subset.eq O_L(I)$ 的 $I subset.eq B$ 的同构类只有有限多个。令 $V = B$ 为一个四元数代数时，就得到主定理 17.7.1。证明见 Reiner [Rei2003, Theorem 26.4]；另见 Curtis–Reiner [CR81, §24] 的讨论。]

== 17.8　艾希勒定理

本节陈述艾希勒定理在数域上的一个特殊但在概念上重要的情形：粗略地说，一个非定四元数序的类集与基环的某个类群双射。

设 $F$ 是一个数域，其整数环为 $R = Z_F$，并设 $B$ 是 $F$ 上的一个四元数代数。

#defn("17.8.1")[我们称 $B$ 满足艾希勒条件，如果 $B$ 是非定的。]

定义 17.8.1 为我们已经有相应术语的对象引入了一个更长（而且相当晦涩）的说法，但这一用法在文献中十分普遍。存在两种情形：要么 $B$ 是全定的（$F$ 是全实域，且 $F$ 的所有阿基米德位都在 $B$ 中分歧），要么 $B$ 是非定的并满足艾希勒条件。

*17.8.2.* 回忆 14.7.2，我们定义 $Omega subset.eq Ram B$ 为 $B$ 的实分歧位集合，并令 $F^times_(>Omega 0)$ 表示对于 $v in Omega$ 为正的元素。现在定义群 $Cl_Omega R$ 为：

在乘法下的 $F$ 的分式理想群，模去由 $F^times_(>Omega 0)$ 中元素生成的非零主分式理想子群。

若 $Omega$ 是 $F$ 的所有实位的集合，则
$Cl_Omega R = Cl^+ R$
是窄类群（或严格类群）。另一方面，若 $Omega = emptyset$，则
$Cl_Omega R = Cl R$。
一般地，有满射群同态
$Cl^+ R arrow.r Cl_Omega R$
和
$Cl_Omega R arrow.r Cl R$。
用类域论的语言，$Cl_Omega R$ 是对应于由 $Omega$ 中各个位的乘积所给出的模的类群。

#thm("17.8.3", title: [艾希勒；强逼近])[设 $F$ 是一个数域，$B$ 是 $F$ 上满足艾希勒条件的四元数代数，且 $O subset.eq B$ 是一个极大 $Z_F$-序。则约化范数诱导出一个双射

#eqn("17.8.4")[$Cls O tilde.eq Cl_Omega R,$]

$[I] |arrow.r [op("nrd")(I)].$

其中 $Omega subset.eq Ram B$ 是 $B$ 中的实分歧位集合。]

*证明.* Reiner [Rei2003, §34] 讨论了艾希勒定理，其中关键结果 [Rei2003, Theorem 34.9] 的整体证明分布在数页之中。我们将转而在强逼近的框架下证明这个定理的一个更一般版本；在那里，伊代尔方法允许使用更有效的论证：见推论 28.5.17。$square$

艾希勒定理说明，当 $B$ 不是全定时，一个理想在极大序中成为主理想的唯一障碍，就是它的约化范数在基环中不是（严格）主理想。特别地，我们有以下推论。

#cor("17.8.5")[若 $|Cl^+ R| = 1$，则 $|Cls O| = 1$；也就是说，非定四元数代数中的极大序的每个右 $O$-理想都是主理想。]

*证明.* 由艾希勒定理以及由 17.8.2 可知 $Cl^+ R$ 满射到 $Cl_Omega R$，结论立即得到。$square$

#cor("17.8.6")[存在一个双射
$Cls Mat_2(Z_F) tilde.eq Cl Z_F$。]

*证明.* 由艾希勒定理立即得到；我们利用厄米特标准形，在矩阵环的更一般情形（17.3.9）中已经证明了这一点。$square$

*17.8.7.* 从范数的角度看，类群 $Cl_Omega R$ 的出现是自然的。令 $v in Omega$；则
$B_v tilde.eq cal(H)$，
并且若 $alpha in B^times$，则
$v(op("nrd")(alpha)) > 0$，
因为约化范数为正。

全定序的类集并未被艾希勒定理涵盖，这有充分理由：它们可以任意大，这是艾希勒质量公式（第 25 章）的一个结果。

== 习题

除非另有说明，在以下习题中，设 $R$ 是 Dedekind 环，分式域为 $F$；设 $B$ 是 $F$ 上的四元数代数；设 $O subset.eq B$ 是一个 $R$-序。

#exer("17.1")[
直接在如下特殊情形中论证命题 17.2.2。设 $I subset.eq M_2(F)$ 是一个格，且 $O_R(I)=M_2(R)$。

(a) 通过考察 $I tensor_R F$，证明
$ I subset.eq mat(F, F; 0, 0) M_2(R) plus mat(0, 0; F, F) M_2(R). $

(b) 假设 $R$ 是主理想整环。证明 $I$ 是主理想。
]

#exer("17.2")[
设 $O,O' subset.eq B$ 是 $R$-序。证明引理 17.4.11 中的映射是 pointed sets 之间的双射，当且仅当 $O$ 同构于 $O'$。
]

#exer("17.3")[
▷ 设 $O,O' subset.eq B$ 是满足 $O subset.eq O'$ 的 $R$-序。

(a) 若 $I$ 是可逆的右 $O$-理想，证明 $I O'$ 是可逆的右 $O'$-理想。（乘积 $I O'$ 不一定是相容的。）

(b) 证明映射
$ Cls(O) arrow.r Cls(O'), quad [I] mapsto [I O'] $
是良定义的、满射，并且纤维有限。［提示：取非零的 $r in R$，使得 $O' subset.eq r^(-1)O$。若 $I O'=I'$，则
$ I'=I O' subset.eq r^(-1)I subset.eq r^(-1)I' $，
因此
$ r I' subset.eq I subset.eq I' $，
由此证明 $I$ 只有有限种可能。］
]

#exer("17.4")[
设 $O,O' subset.eq B$ 是极大 $R$-序。在本题中，我们证明如下命题：

存在唯一的连接 $O,O'$ 的最小约化范数的整理想 $I$；此外，
$ nrd(I) = [O : O sect O'] $。

(a) 证明该命题是局部的，即该命题在 $R$ 上成立，当且仅当它对 $R_p$ 的每个素理想 $p$ 都成立。

(b) 假设 $R$ 是离散赋值环。证明当 $B$ 是除代数时该命题成立。

(c) 假设 $R$ 是带极大理想 $frak(p)$ 的离散赋值环，并且 $B tilde.eq M_2(F)$。证明存在唯一的
$ alpha in O setminus frak(p)O $
使得
$ O' = alpha^(-1) O alpha $，
其中唯一性取模于左乘 $O^times$；并证明
$ I=O a l p h a $
是连接 $O,O'$ 的具有最小约化范数的唯一整理想。［提示：
$ N_(GL_2(F))(M_2(R)) = F^times GL_2(R) $。］

(d) 延续 (c)，证明
$ nrd(alpha) = [O : O sect O'] $。
［提示：该命题在将 $alpha$ 左乘或右乘 $O^times tilde.eq GL_2(R)$ 后保持不变，因此考察不变因子即可。］［从另一个角度看，参见第 23.5 节。］
]

#exer("17.5")[
▷ 设 $O subset.eq B$ 是一个 $R$-序，且 $I$ 是可逆的分式右 $O$-理想。设 $a subset.eq R$ 是非零理想。证明存在 $J in [I]_R$（即与 $I$ 属于同一个右理想类的代表），使得 $J subset.eq O$ 且 $nrd(J)$ 与 $a$ 互素。［提示：寻找
$alpha in (O : I)_R$，
然后在局部考察。］
]

#exer("17.6")[
▷ 证明引理 17.5.3：子群 $Lambda subset R^n$ 是欧几里得格，当且仅当 $Lambda$ 是离散的（$Lambda$ 的每一点都是孤立点，即对每个 $x in Lambda$，存在包含 $x$ 的开邻域 $U$，使得 $Lambda sect U = {x}$），并且商空间 $R^n / Lambda$ 是紧的。
]

#exer("17.7")[
▷ 设 $B$ 是 $m a t h b b(Q)$ 上的定四元数代数，且 $O subset B$ 是一个序。

(a) 设 $B_infinity = B tensor_(m a t h b b(Q)) m a t h b b(R)$。证明 $nrd$ 是 $B_infinity$ 上的欧几里得范数，并且 $O$ 在 $B_infinity$ 中离散，且
$ c o v o l(O) = 4 sqrt(discrd(O)) $。
［因此最好改用 $sqrt(2) nrd$，这样便可严格得到
$ c o v o l(O) = discrd(O) $。］

(b) 设 $K_1,K_2 subset.eq B$ 是包含于 $B$ 中的二次域，且
$ K_1 sect K_2 = m a t h b b(Q) $。
令
$ S_i = K_i sect O $，
$ d_i = disc(S_i) $。
证明
$ (abs(d_1) - 1)(abs(d_2) - 1) ge 4 discrd(O) $。
［提示：写成 $S_i = m a t h b b(Z)[alpha_i]$，并考察序
$ m a t h b b(Z) chevron.l alpha_1, alpha_2 chevron.r $。］

(c) 证明：若 $alpha_1,alpha_2 in O$ 满足
$ nrd(alpha_1), nrd(alpha_2) < discrd(O)/2 $，
则
$ alpha_1 alpha_2 = alpha_2 alpha_1 $。
]

#exer("17.8")[
完成例 17.6.3，明确证明所有约化范数为 $4$ 的右 $O$-理想都与 $I_1,I_2,I_3$ 中的某一个属于同一个右理想类。
]

#exer("17.9")[
设 $R$ 是满足 $\#{Cl}(R)=1$ 的整体环，即每个分式 $R$-理想都是主理想
$ a = a R $。
进一步假设 $\#{Cls}(O)=1$。设 $alpha in O$ 满足 $nrd(alpha) ne 0$，并且分解
$ nrd(alpha) = pi_1 pi_2 dots pi_r in R $，
其中 $pi_i in R$ 是两两不相伴的非零素元（等价地，$pi_i R$ 是两两不同的非零素理想）。

(a) 证明存在 $v a r p i_1,v a r p i_2,dots,v a r p i_r in O$，使得
$ alpha = v a r p i_1 v a r p i_2 dots v a r p i_r $
且对所有 $i=1,dots,r$，有
$ nrd(v a r p i_i)R = pi_i R $。

(b) 证明任何其他这样的分解都具有如下形式：
$ alpha = (v a r p i_1 gamma_1)(gamma_1^(-1) v a r p i_2 gamma_2) dots (gamma_(r-1)^(-1) v a r p i_r) $，
其中 $gamma_1,dots,gamma_r in O^times$。

(c) 假设 $nrd(O^times)=R^times$。细化 (a)，证明可以得到更强的结论：存在 $v a r p i_i$，使得对所有 $i$，
$ nrd(v a r p i_i) = pi_i $。

［这推广了定理 11.4.8。］
]

#exer("17.10")[
我们已经看到，判别式为 $2$（赫尔维茨序）和判别式为 $3$（习题 11.11）的（定）四元数代数中的极大序关于范数是欧几里得的，特别地，它们具有平凡的右类集。

(a) 证明判别式为 $5,7,13$ 的四元数代数中的极大序 $O$ 满足
$ \#{Cls}(O)=1 $。

(b) 推出以下四元二次型是乘法的且是普适的，即表示所有正整数：
$ t^2 + t x + t y + t z + x^2 + x y + x z + 2y^2 - y z + 2z^2, $
$ t^2 + t z + x^2 + x y + 2y^2 + 2z^2, $
$ t^2 + t y + t z + 2x^2 + x y + 2x z + 2y^2 + y z + 4z^2 $。

(c) 证明对于判别式 $7,13$，极大序关于范数不是欧几里得的。

［我们将在定理 25.4.1 中讨论类数为 $1$ 的极大序。事实上，判别式为 $5$ 的极大序关于范数是欧几里得的：见 Fitzgerald [Fit2011]。］
]

#exer("17.11")[
在本题中，我们证明主双边理想群 $PIdl(O)$ 不一定是序的可逆分式 $O$-理想群 $Idl(O)$ 的正规子群。

设
$ B = (-1,-1 v e r t m a t h b b(Q)) $，
且设 $O subset.eq B$ 是赫尔维茨序。令
$ O' = m a t h b b(Z) + 5O = O(5) $
（参见习题 18.6）。证明
$ I' = 10O' + (1 - 2i + j)O' $
是一个双边可逆 $O'$-理想，并且
$ I' j (I')^(-1) = 5O' + (i + 3j + k)O' $
不是主理想。
]

#exer("17.12")[
类群的有限性（见 Reiner [Rei2003, Lemma 26.3]）可以不用数的几何，而仅用鸽巢原理如下证明。设 $B$ 是数域 $F$ 上的除代数，整数环为 $R$，且设 $O subset.eq B$ 是一个 $R$-序。

(a) 为了证明 $Cls(O)$ 的有限性，证明不失一般性地可以取 $F=m a t h b b(Q)$。

(b) 证明
$ Nm_(B|m a t h b b(Q))(x_1 alpha_1 + dots + x_n alpha_n) in m a t h b b(Q)[x_1,dots,x_n] $
是 $n$ 次齐次多项式。

(c) 证明存在 $C in m a t h b b(Z)_(>0)$，使得对所有 $t>0$ 及所有满足 $abs(x_i) le t$ 的 $x in m a t h b b(Z)^n$，都有
$ abs(Nm_(B|F)(x_1 alpha_1 + dots + x_n alpha_n)) le C t^n $。

(d) 设 $I subset.eq O$ 是一个格。取 $s in m a t h b b(Z)$，使得
$ s^n le N(I) = \#(O/I) le (s+1)^n $。

运用鸽巢原理，证明存在
$ alpha = sum_i x_i alpha_i in I $，
其中 $x_i in m a t h b b(Z)$ 且对所有 $i$ 都有
$ abs(x_i) le 2(s+1) $。

(e) 证明
$ N(alpha O) le 2^n(s+1)^n C $，
并推出
$ \#(I/alpha O) le 4^n C $。

(f) 令
$ M = (4^n C)! $，
证明
$ M I subset.eq alpha O $，
从而
$ M O subset.eq I' subset.eq O $，
其中
$ I' = (M alpha^(-1))I $。
证明 $I'$ 的可能性只有有限多个，进而证明包含于 $O$ 的格的右类只有有限多个，并因此
$ \#{Cls}(O) < infinity $。
]
