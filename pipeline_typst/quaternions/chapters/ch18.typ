#import "../style.typ": *


= 第18章　双边理想与皮卡群

本章将极大序视为非交换戴德金整环，并以与交换情形平行的方式考察双边理想（及其类）的结构。

== 18.1　▷非交换戴德金整环

设 $R$ 是一个戴德金整环，其分式域为 $F$：按定义，$R$ 是诺特的、整闭的，并且 $R$ 的所有非零素理想都是极大的。等价地，$R$ 的每个理想都可以表示为素理想的乘积，且除排列顺序外表示唯一。要确立理想唯一分解这一性质，有两个关键要素：首先，每个真理想都包含一个有限个素理想的乘积；其次，$R$ 的每个非零素理想 $p$ 都是可逆的。前者用到 $R$ 是诺特环以及 $R$ 的非零素理想都是极大的；后者则用到 $R$ 是整闭的。

在四元数代数的情形下，这些定理并不更容易证明，因此我们不妨在更一般的情形下讨论。设 $B$ 是一个简单 $F$-代数，且 $O subset B$ 是一个 $R$-序。

为了尽可能贴近戴德金整环的类比，我们假设 $O subset B$ 是极大的；这是整闭性的非交换替代。由于 $O$ 是有限生成的，若 $I subset O$ 是一个双边 $O$-理想，则 $I$ 是一个有限生成的 $R$-子模，因此 $R$ 的诺特条件自动保证 $O$ 的每条理想链都会稳定。若双边理想 $P subset O$ 满足 $P ne O$，且对所有双边理想 $I,J subset O$ 都有

$I J subset P implies I subset P " or " J subset P,$

则称 $P$ 为素理想。

与上面的论述平行，我们有以下初步引理。

#lem("18.1.1")[非零双边 $O$-理想是素理想，当且仅当它是极大理想；并且每个双边 $O$-理想都包含一个素双边 $O$-理想的乘积。]

完成与交换情形的类比后，我们得到以下定理。

#thm("18.1.2")[设 $R$ 是分式域为 $F = F r a c R$ 的戴德金整环，设 $B$ 是一个简单 $F$-代数，且 $O subset B$ 是一个极大 $R$-序。那么有以下结论。

(a) 若 $I subset B$ 是一个 $R$-格，且 $O_L(I) = O$ 或 $O_R(I) = O$，则 $I$ 可逆，并且 $O_L(I)$ 与 $O_R(I)$ 都是极大 $R$-序。

(b) 两个双边 $O$-理想的乘法是交换的，并且每个非零双边 $O$-理想都可以表示为有限个素双边 $O$-理想的乘积，且除排列顺序外表示唯一。]

令 $Idl(O)$ 表示可逆双边分式 $O$-理想构成的群。换言之，定理 18.1.2 表明，若 $O$ 是极大序，则在乘法下，$Idl(O)$ 同构于由所有非零素双边 $O$-理想生成的自由阿贝尔群。

现在我们仿照第 17.1 节来考察双边理想的类。这里有两种自然的候选对象。一方面，在可逆双边分式 $O$-理想群 $Idl(O)$ 中，主双边分式 $O$-理想（即形如 $O alpha O = O alpha = alpha O$ 的理想，其中 $alpha in B^times$）构成一个子群 $PIdl(O)$，我们可以考察相应的商群。另一方面，对交换环 $S$，皮卡群 $Pic(S)$ 定义为秩一投射（等价地，可逆）$S$-模在张量积下的同构类群。当 $S$ 是戴德金整环时，存在典范同构 $Cl S ~= Pic(S)$。

为简单起见，现在设 $R = bb(Z)$。在这个非交换情形中，我们类似地将 $Pic O$ 定义为可逆 $O$-双模（在 $bb(Z)$ 上）的同构类在张量积下构成的群。若 $I,J in Idl(O)$，则 $I,J$ 作为 $O$-双模同构，当且仅当 $J = a I$，其中 $a in bb(Q)^times$。由此得到同构

$Pic O ~= Idl(O)/bb(Q)^times.$

令

$N_(B^times)(O) = { alpha in B^times : alpha O = O alpha }$

表示 $O$ 在 $B$ 中的正规化子。由斯科伦–诺特定理，

$N_(B^times)(O)/bb(Q)^times ~= Aut(O)$

是 $O$ 的 $bb(Z)$-代数（或环）自同构群。

#thm("18.1.3")[设 $B$ 是判别式 $D := disc B$ 的 $bb(Q)$ 上的四元数代数，且 $O subset B$ 是一个极大序。那么

$Pic O ~= product_(p | D) bb(Z)/2bb(Z),$

它由约化范数为 $p$（其中 $p | D$）的（唯一）素双边 $O$-理想生成，并且存在正合列
#eqn("18.1.4")[$0 arrow.r N_(B^times)(O)/(bb(Q)^times O^times) arrow.r Pic O arrow.r Idl(O)/PIdl(O) arrow.r 0, quad alpha(bb(Q)^times O^times) mapsto [O alpha O].$]]

特别地，$Pic O$ 是有限阿贝尔 $2$-群。作为定理 18.1.3 的一个应用，我们重新考察映射 (17.1.3)：

$Cls O arrow.r Typ O, quad [I]_R mapsto O_L(I) " 的类"$

我们回顾一下，这个映射是满射。由定理 18.1.3 给出的纤维（见命题 18.5.10）如下：在 $O'$ 的同构类上方的纤维，与集合 $PIdl(O') backslash Idl(O')$ 一一对应。

#rem("18.1.5")[当 $O$ 不一定是极大序时，$Pic O$ 的结构会更加复杂：一般而言，群 $Pic O$ 是有限的，但可能非阿贝尔（见习题 18.6）；更糟的是，一般而言，子群 $PIdl(O)$ 未必是 $Idl(O)$ 的正规子群。]

== 18.2　素理想

在本章中，始终设 $R$ 是分式域为 $F = F r a c R$ 的戴德金整环，$B$ 是一个有限维简单 $F$-代数，且 $O subset B$ 是一个 $R$-序。

*18.2.1.* 设 $I subset O$ 是一个非零双边理想。由注 16.2.10 可知，$I$ 自动是一个 $R$-格：$I F subset B$ 是 $B$ 的双边理想，因此由于 $B$ 是简单的且 $I ne {0}$，必有 $I F = B$。

#defn("18.2.2")[若双边理想 $P subset O$ 满足 $P ne O$，且对所有双边理想 $I,J subset O$ 都有
$I J subset P implies I subset P " or " J subset P,$
则称 $P$ 为素理想。

若双边 $O$-理想 $M subset O$ 满足 $M ne O$，且 $M$ 不真包含于任何其他双边理想，则称 $M$ 为极大理想。]

#ex("18.2.3")[$0$ 理想 $P = {0}$ 是素理想：见习题 18.2。]

*18.2.4.* 设 $P subset O$ 是一个双边理想。双边 $O/P$-理想与包含 $P$ 的双边 $O$-理想一一对应。若 $P ne O$，则 $P$ 是素理想，当且仅当对所有双边 $O/P$-理想 $I/P,J/P$，都有
#eqn("18.2.5")[$(I/P)(J/P) = {0} implies I/P = {0} " 或 " J/P = {0}.$]

#lem("18.2.6")[若 $M$ 是极大双边 $O$-理想，则 $M$ 是素理想。]

*证明.* 假设 $I J subset M$。于是 $(I + M)(J + M) subset M$。但 $I + M supset.eq M$，故由极大性可知，要么 $I + M = M$，要么 $I + M = O$；对 $J$ 也同样成立。由于 $M ne O$，必有 $I + M = M$ 或 $J + M = M$，也就是说 $I subset M$ 或 $J subset M$。□

#prop("18.2.7")[

(a) 非零双边 $O$-理想是素理想，当且仅当它是极大理想。

(b) 若 $P subset O$ 是一个非零素双边 $O$-理想，则 $p = P c a p R$ 是 $R$ 的非零素理想，并且 $O/P$ 是域 $R/p$ 上的有限维简单代数。]

*证明.* 我们遵循 Reiner [Rei2003, 定理 22.3]。(a) 中的蕴含方向 $(R i g h t a r r o w)$ 由引理 18.2.6 得出。反过来，设 $P$ 是一个非零素双边 $O$-理想，并令 $p = P c a p R$。我们证明 $p$ 是非零素理想。由 18.2.1，$P$ 是一个 $R$-格，所以 $p ne {0}$；由于 $1 n o t i n P$，有 $p ne R$，故 $p$ 是非平凡理想。若 $a,b in R$，且 $a b in p$，则 $(a O)(b O) subset P$；由于 $P$ 是素理想，$a O subset P$ 或 $b O subset P$，因此 $a in p$ 或 $b in p$。

现在令 $J/P = rad(O/P)$，即 $O/P$ 的雅各布森根（见第 7.4 节）。由引理 7.4.8，理想 $J/P$ 是幂零的；由 (18.2.5)，可得 $J/P = {0}$。因此由引理 7.4.2，$O/P$ 是半单的，进而由韦德伯恩–阿廷定理（主定理 7.3.10），它是若干简单 $R/p$-代数的乘积。但 $O/P$ 的简单分量是彼此相消的双边理想；再次由 (18.2.5)，只能有一个分量，因此 $O/P$ 是简单的。于是 $O/P$ 没有非平凡理想，且 $P$ 是极大理想。□

#lem("18.2.8")[$O$ 的每个非零双边理想都包含有限个非零素理想的乘积。]

*证明.* 若结论不成立，则不包含此类乘积的理想集合非空；由于 $O$ 是诺特的，该集合中存在一个极大元 $M$。$M$ 不可能是素理想，因此存在严格包含 $M$ 的理想 $I,J$，使得 $I J subset M$。但 $I,J$ 都包含素理想的乘积，于是 $M$ 也包含素理想的乘积，矛盾。□

现在转向可逆性的概念。

*18.2.9.* 设 $I$ 是一个可逆双边分式 $O$-理想（参见定义 16.2.9 和 16.5.17）。特别地，$O_L(I) = O_R(I) = O$。若 $J$ 是另一个可逆双边分式 $O$-理想，则由引理 16.5.11，$I J$ 也是可逆的：我们有 $O_L(I J) = O_L(I) = O$，以及 $O_R(I J) = O_R(J) = O$。令 $Idl(O)$ 表示可逆双边分式 $O$-理想构成的集合。则 $Idl(O)$ 在乘法下构成一个群，其单位元为 $O$。

本章将讨论 $Idl(O)$ 的结构，以及由自然等价关系得到的商群。

== 18.3　可逆性

我们先在序的一般情形下考察可逆性，然后再讨论极大序。Auslander–Goldman [AG60] 建立了简单代数上戴德金整环的极大序的一般理论。该理论的一项重要成果是这类序的分类：它们是除代数中的极大序上某个有限生成投射模的自同态环。关于极大序的相当一般的处理，参见 Reiner 的著作 [Rei2003]；特别是这里介绍的理想理论也见 Reiner [Rei2003, §§22–23]。

#lem("18.3.1")[设 $J$ 是一个双边 $O$-理想，不要求它可逆。若 $J s u b s e t n e q O$，则 $J^(-1) s u p s e t n e q O$。]

*证明.* $R$-格 $J^(-1)$ 满足 $J^(-1) s u p e r s e t.eq O$ 且 $O_L(J^(-1)) subset.eq O_R(J)=O$；交换左右后同样成立。

我们遵循 Reiner [Rei2003, Lemma 23.4] 的论证（他称该证明“令人费解”）。为导出矛盾，假设 $J^(-1)=O$。由于 $J subset O$，存在包含 $J$ 的极大双边 $O$-理想 $M$。于是 $M^(-1) subset.eq J^(-1)=O$。由引理 18.2.6，$M$ 是素理想。取非零的 $a in R sect J^(-1)$。由引理 18.2.8，$a O$ 包含若干素双边 $O$-理想的乘积，因此
$ M s u p e r s e t.eq a O s u p e r s e t.eq P_1 P_2 dots P_r, $
其中每个 $P_i$ 都是素理想。不妨设 $r in ZZ_(>0)$ 在具有此性质的情形中是最小的。由于 $P_1 dots P_r subset.eq M$ 且 $M$ 是素理想，必有 $P_i subset.eq M$，由命题 18.2.7 得 $P_i=M$。于是
$ M s u p e r s e t.eq a O s u p e r s e t.eq J_1 M J_2, $
其中 $J_1,J_2$ 是双边 $O$-理想。由 $a^(-1)J_1 M J_2 subset.eq O$，得到 $J_1(a^(-1)M J_2)J_1 subset.eq J_1$，所以根据定义，
$ a^(-1)M J_2 J_1 subset.eq O_L(J_1)=O. $
因此 $M(a^(-1)J_2J_1)M subset.eq M$，且 $a^(-1)J_2J_1 subset.eq M^(-1) subset.eq O$，从而 $J_2J_1 subset.eq a O$。这说明 $a O$ 包含 $r-1$ 个素双边 $O$-理想的乘积 $J_2J_1$，与 $r$ 的最小性矛盾。□

利用此引理，我们得到关于极大序的如下命题。

#prop("18.3.2")[设 $I subset.eq B$ 是一个 $R$-格，且 $O_L(I)$ 是极大 $R$-序。则 $I$ 是右可逆的，即 $I I^(-1)=O_L(I)$。]

当然，也可以在命题 18.3.2 的表述中交换左与右。利用标准对合，在 $B$ 为四元数代数时，我们已经证明了命题 18.3.2（命题 16.6.15(b)）。

*命题 18.3.2 的证明.* 我们遵循 Reiner [Rei2003, Theorem 23.5]。令 $O=O_L(I)$，并令 $J=I I^(-1) subset.eq O$。于是
$ J I=I I^(-1)I subset.eq I, $
所以 $J subset.eq O_L(I)=O$，且 $J$ 是双边 $O$-理想。我们有
$ J J^(-1)=I I^(-1)J^(-1) subset.eq O, $
从而 $I^(-1)J^(-1) subset.eq I^(-1)$，因此 $J^(-1) subset.eq O_R(I^(-1))$。此外，
#eqn("18.3.3")[$O_R(I^(-1)) s u p e r s e t.eq O_L(I)=O;$]
但 $O$ 是极大序，所以式 (18.3.3) 中的等号成立，从而 $J^(-1) subset.eq O$。另一方面 $O subset.eq J^(-1)$，故 $J^(-1)=O$。若 $J subset O$，则由引理 18.3.1 得到矛盾；所以 $J=O$，证明完成。□

把这些结果结合起来，我们得到以下定理。

#thm("18.3.4")[设 $R$ 是 Dedekind 整环，$F=F r a c R$，$B$ 是一个单 $F$-代数，且 $O subset.eq B$ 是极大 $R$-序。则：

(a) 双边理想的乘法是交换的：若 $I,J$ 是双边 $O$-理想，则 $I J=J I$。

(b) 每个非零双边 $O$-理想都是可逆的，并且可以唯一地表示为 $O$ 中素双边理想的乘积。]

*证明.* 对于 (b)，可逆性由命题 18.3.2 得出。为证明 (b) 中的唯一性，反设存在一个不能表示为素理想乘积的 $O$-双边理想；于是存在一个极大的反例 $J$。由于 $J$ 不是素理想，存在素理想 $Q$ 使得 $J subset Q subset O$，从而
$ J subset J Q^(-1) subset O. $
若 $J=J Q^(-1)$，则约去 $J$ 得 $Q=O$，矛盾。因此 $J Q^(-1)=P_1 dots P_r$ 是素理想的乘积，这是由极大性得到的；于是 $J=P_1 dots P_r Q$ 是素理想的乘积，矛盾。

现在证明 (a)。若 $P,Q subset.eq O$ 是不同的非零素双边理想，令 $Q'=P^(-1)Q P$。则 $Q' subset.eq P^(-1)O P=O$ 是素理想，且 $P Q'=Q P subset.eq Q$，所以 $P subset.eq Q$ 或 $Q' subset.eq Q$；但由极大性，在这两种情形中相应的包含关系都必须是等号。由于 $P ne Q$，必有 $Q'=Q$，从而乘法交换。

最后，(b) 中分解的唯一性与交换情形中的证明相同。若
$ P_1 dots P_r=Q_1 dots Q_s, $
则对某个 $i$ 有 $P_1=Q_i$；乘以 $P_1^(-1)$ 并重复此论证，得到
$ {P_1,dots,P_r}={Q_1,dots,Q_s}, $
结论成立。□

#cor("18.3.5")[在定理 18.3.4 的假设下，群 $Idl(O)$ 同构于由非零素理想集合生成的自由阿贝尔群。]

有了这些论证，我们得到关于四元数序的如下基础性结果。

#thm("18.3.6")[设 $R$ 是 Dedekind 整环。令 $B$ 是 $F$ 上的四元数代数，且 $O subset.eq B$ 是极大 $R$-序。则映射
$
{"素双边" O-"理想"} arrow.r.long {R "的素理想"}, \
P mapsto P sect R
$
是双射。]

#eqn("18.3.7")[${P r i m e "双边" O-"理想"} arrow {R "的素理想"}, quad P mapsto P sect R$]

此外，若 $R$ 是整体环，则存在正合列
#eqn("18.3.8")[$0 arrow.r Idl(R) arrow.r Idl(O) arrow.r.long b i g o p l u s_(p mid D) ZZ slash 2ZZ arrow.r 0, \
a mapsto O a O,$]
其中 $D=disc_R(B)$。

*证明.* 根据命题 18.2.7，映射 (18.3.7) 是有定义的；它是满射，因为 $p O subset.eq P$ 被包含在某个极大、因而为素的理想中。

下面证明该映射是单射。令 $P$ 是一个素理想，并在素理想 $p$ 处取完备化。于是
$P_p=P tensor_R R_p subset.eq O_p$
是 $O_p$ 的极大理想。若 $B_p tilde.eq M_2(F_p)$，则 $O_p tilde.eq M_2(R_p)$，此时唯一的极大双边理想是 $p O_p$；若 $B_p$ 是除代数，则由定理 13.3.11，存在唯一的极大双边理想 $P_p$，且
$P_p^2=p O_p$。利用命题 18.2.7 的证明，我们还可以统一描述这一点：在所有情形下，都有
$P_p=rad(O_p)$。

存在自然的群同态
$ Idl(R) arrow.r Idl(O), quad a mapsto O a O=a O. $

该映射是单射，因为若 $a O=O$，则
$ a^2=nrd(a O)=nrd(O)=R, $
所以 $a=R$。该映射的余核由上一段确定。□

#rem("18.3.9")[本节（以及本章）中陈述的许多定理，对于遗传序也成立：第 21 章将继续讨论这一概念。若想了解在更一般的背景下这看起来是什么样子，请参见 Curtis–Reiner [CR81, §26B]。能够进行类似第 18.3 节论证的一个非常一般的背景由 Asano 公理化；有关论述及若干参考文献，见 McConnell–Robson [McCR87, Chapter 5]。]

= 第18章　皮卡群

== 18.4　皮卡群

现在我们开始考察双边理想的类。我们从一个自然但抽象的定义出发，即用双模来定义。（回忆 20.3.7，若左右两侧的 $R$-作用相同，则称双模是在 $R$ 上的。）

#defn("18.4.1")[$O$ 在 $R$ 上的皮卡群，是指在张量积下所有可逆 $O$-双模（在 $R$ 上）的同构类所组成的群 $Pic_R(O)$。]

#rem("18.4.2")[有些作者在考虑 $O$ 的中心上的皮卡群这一最重要的情形时，也写作
$Pic_e n t(O)=Pic_Z(O)(O)$。为避免额外的复杂性，本节假设 $B$ 在 $F$ 上是中心的，因此
$Pic_R(O)=Pic_e n t(O)$。]

*18.4.3.* 若 $I subset.eq B$ 是一个作为分式双边 $O$-理想的 $R$-格，则 $I$ 是在 $R$ 上的 $O$-双模。反之，若 $I$ 是在 $R$ 上的 $O$-双模，则
$I tensor_R F tilde.eq B$
作为 $B$-双模同构；选取这样的一个同构，就给出了一个嵌入
$I arrow.r B$
，使 $I$ 成为一个 $R$-格。

#lem("18.4.4")[设 $I,J subset.eq B$ 是作为分式双边 $O$-理想的 $R$-格。则 $I$ 与 $J$ 作为在 $R$ 上的 $O$-双模同构，当且仅当存在 $a in F^times$ 使得 $J=a I$。]

*证明.* 见习题 18.9。□

*18.4.5.* 由 18.4.3，存在自然的满射
$ Idl(O) arrow.r Pic_R(O); $
我们断言，该映射的核是 $PIdl(R) n o r m a l Idl(O)$。由引理 19.5.1，每个可逆 $O$-双模同构类都由一个可逆 $R$-格 $I subset.eq B$ 表示，并且在 $F^times$ 的倍数意义下唯一；若 $a in F^times$，则 $a O=O$ 当且仅当
$ a in R sect O^times=R^times, $
所以理想 $a R in PIdl(R)$ 是定义良好的。因此，我们得到自然同构
#eqn("18.4.6")[$Idl(O) slash PIdl(R) arrow.r Pic_R(O).$]

等价地，序列
$ 1 arrow.r R^times arrow.r F^times arrow.r Idl(O) arrow.r Pic_R(O) arrow.r 1 $
是正合的。将式 (18.4.6) 作为 $Pic_R(O)$ 的定义或许更为有益。

*18.4.7.* 若 $O'$ 与 $O$ 局部同构（因而属于同一个属），则存在一个 $O,O'$-连接理想 $J$，并且映射
$ Idl(O) arrow.r Idl(O'), quad I mapsto J^(-1)I J $
是群同构，并且在 $Cl_R$ 上限制为恒等映射。因此，由式 (18.4.6) 得到同构
$ Pic_R(O) tilde.eq Pic_R(O'), $
这类似于引理 17.4.11。

本节剩下的任务是考察 $Pic_R(O)$ 的结构；为此，我们假设 $B$ 是 $F$ 上的四元数代数。

*18.4.8.* 假设 $O$ 是极大 $R$-序，且 $F=F r a c R$ 是整体域。对式 (18.3.8) 的前两项除以 $PIdl(R)$，得到正合列
#eqn("18.4.9")[$0 arrow.r Cl_R arrow.r Pic_R(O) arrow.r.long b i g o p l u s_(p mid D) ZZ slash 2ZZ arrow.r 0.$]

尽管该序列未必分裂，但它确实表明，极大序 $O$ 的皮卡群与类群 $Cl_R$ 相差不远；其差异恰好由在 $B$ 中分歧的素理想所度量。

一般而言，对于四元数 $R$-序 $O$，我们有如下结果。

#prop("18.4.10")[$Pic_R(O)$ 是有限群。]

*证明.* 若 $O$ 是极大序，则将式 (18.4.9) 与 $Cl_R$ 的有限性，以及只有有限多个素理想 $p$ 整除判别式 $D$ 这一事实结合起来即可。

现在设 $O$ 是一个 $R$-序。取一个包含 $O$ 的极大 $R$-序 $O' s u p e r s e t.eq O$。我们按照习题 17.3 的方法定义集合映射：
$ Pic_R(O) arrow.r Pic_R(O'), quad [I] mapsto [O'I O']. $

按 $F^times$ 的倍数取类是定义良好的，并且
$I'=O'I O' s u p e r s e t.eq I$
是一个 $R$-格，其左右序都包含 $O'$；但由于 $O'$ 是极大序，这两个序都等于 $O'$，而 $I'$ 是可逆的。

由第一段以及 $op("Pic")_R(O')$ 的有限性可知，经过缩放后，我们可以假设 $I'$ 只有有限多个可能性。但存在非零的 $r i n R$ 使得 $r O'subset.eq O$，于是
$
I'=O'I O'subset.eq (r^(-1)O)I(r^(-1)O)=r^(-2)I s u b s e t.eq r^(-2)I',
$
从而 $r^2I'subset.eq I s u b s e t.eq I'$；由于 $I'/r^2I'$ 是有限群，这就说明 $I$ 只有有限多个可能性。$square$

#rem("18.4.11")[皮卡群的研究具有相当一般性。Fröhlich [Frö73] 对此作了详细研究；另见 Curtis–Reiner [CR87, §55]。]

== 18.5　双边理想的类

在本节中，我们将皮卡群与“模去主理想的理想”这一群进行比较。

令 $op("PIdl")(O)l e q o p("Idl")(O)$ 为主双边分式 $O$-理想所成的子群（由 16.5.4，它们都是可逆的）。令
$
N_(B^times)(O)=\{a l p h a i n B^times:alpha^(-1)O a l p h a=O\}
$
为 $B^times$ 中 $O$ 的正规化子。

#lem("18.5.1")[存在群的正合序列
$
1 arrow.r O^times arrow.r N_(B^times)(O) arrow.r op("PIdl")(O) arrow.r 1,
$
其中映射为
$
alpha mapsto O a l p h a O.
$
]

*证明.* 当且仅当 $alpha O=O a l p h a$ 时，$a l p h a i n N_(B^times)(O)$；而这又当且仅当 $O a l p h a O$ 是主双边分式 $O$-理想，见习题 16.17。因此，这给出了一个满射群同态
$N_(B^times)(O) arrow.r op("PIdl")(O)$。其核是满足 $alpha O=O$ 的 $a l p h a i n B^times$ 所成的集合，而这个正规子群恰好是 $O^times$。$square$

#prop("18.5.3")[存在群同构
$
N_(B^times)(O)/(F^times O^times) arrow.r op("PIdl")(O)/op("PIdl")(R),
$
其中
$
alpha F^times O^times mapsto "class of " O a l p h a O.
$

若 $op("PIdl")(O) t r i n o r m a l op("Idl")(O)$ 为正规子群，则同构 (18.5.4) 诱导出自然正合序列
$
0 arrow.r N_(B^times)(O)/(F^times O^times) arrow.r op("Pic")_R(O)
arrow.r op("Idl")(O)/op("PIdl")(O) arrow.r 0,
$
其中
$
alpha F^times O^times mapsto "class of " O a l p h a O.
$
]

*证明.* 由 (18.5.2)，有同构
$
N_(B^times)(O)/O^times tilde.eq op("PIdl")(O).
$
在此映射下，$F^t i m e s l e q N_(B^times)(O)$ 的像由形如 $O a O$（其中 $a i n F^times$）的双边理想组成；我们有
$
O a O=O
$
当且仅当 $a i n O^times$，当且仅当 $a i n R^times$。因此，该像通过映射
$
a R mapsto O a O
$
同构于主分式 $R$-理想群 $op("PIdl")(R)$。第一个同构随即成立。正合序列 (18.5.5) 只是将自然序列
$
0 arrow.r op("PIdl")(O)/op("PIdl")(R)
arrow.r op("Idl")(O)/op("PIdl")(R)
arrow.r op("Idl")(O)/op("PIdl")(O)
arrow.r 0
$
重新写出的结果。$square$

#rem("18.5.6")[命题 18.5.3 的要旨是：与交换情形中两个概念相互重合不同，对于四元数序， “可逆双模的同构类”和“模去主理想的理想”这两个概念通常是不同的。它们重合，当且仅当
$
N_(B^times)(O)/F^times tilde.eq O^times/R^times,
$
或者等价地（由斯科伦–诺特定理），$O$ 的每个 $R$-代数自同构都是内自同构；也就是说
$
op("Aut")_R(O)=op("Inn")_R(O)=O^times/R^times.
$
]

*18.5.7.* 不幸的是，子群 $op("PIdl")(O)l e q o p("Idl")(O)$ 一般不一定正规（习题 17.11），所以类似命题 18.5.3 的陈述取决于序 $O$ 是否具有良好的结构性质。若 $O$ 是极大序，则 $op("Idl")(O)$ 是阿贝尔群，因此此时结论成立。

一般而言，从证明出发但使用陪集，仍可得到等式
$
\#(op("Idl")(O)/op("PIdl")(O)) dot \#(N_(B^times)(O)/(F^times O^times))
= \#op("Pic")_R(O).
$

#rem("18.5.9")[若 $O,O'$ 是相连的，则由 18.4.7 有
$
op("Pic")_R(O) tilde.eq op("Pic")_R(O'),
$
但这个同构不一定保持正合序列 (18.5.5)。每个序 $O$ 都会在正规化子
$
N_(B^times)(O)/(F^times O^times)
$
与商群
$
op("Idl")(O)/op("PIdl")(O)
$
之间“平衡”这个群的贡献——而对于 $O'$，这两个群的大小可能不同。我们将在第 28.9 节中更仔细地考察这一结构；届时强逼近将使我们能够更精确地衡量这种差异。]

我们以右类集的结构为一个应用来结束本节。由引理 17.4.13，我们考察满射映射 (17.4.14) 的纤维
$
op("Cls")(O) arrow.r op("Typ")(O),
quad quad
[I] mapsto "class of " O_L(I).
$

重新使用我们的记号，设 $B$ 是中心单 $F$-代数，且 $O s u b s e t B$ 是一个 $R$-序。

#prop("18.5.10")[映射 $I m a p s t o[I]$ 诱导出双射
$
op("PIdl")(O)b a c k s l a s h o p("Idl")(O)
arrow.r
\{[I]i n o p("Cls")(O):O_L(I) tilde.eq O\}.
$
]

*证明.* 设 $O'$ 是与 $O$ 同型的一个序。由于 (17.4.14) 是满射，存在 $[I]i n o p("Cls")(O)$ 使得 $O_L(I) tilde.eq O'$。我们可以自由地用一个同构的序替换 $O'$，所以不妨设 $O_L(I)=O'$。对于所有满足 $O_L(I') tilde.eq O'$ 的 $[I']i n o p("Cls")(O)$（即遍历该纤维），由于当 $a l p h a i n B^times$ 时
$
O_L(alpha I')=alpha O'alpha^(-1),
$
所以不失一般性，可以假设代表元 $I'$ 满足 $O_L(I')=O'$。

于是我们定义映射
$
op("PIdl")(O')b a c k s l a s h o p("Idl")(O')
arrow.r
\{[I']i n o p("Cls")(O):O_L(I')=O'\},
quad quad
J' mapsto [J'I].
$

该映射是满射的，因为若 $J'=I'I^(-1)$，则
$
O_L(J')=O_R(J')=O,
$
所以 $J'$ 是一个双边可逆 $O'$-理想。该映射是单射的，因为若对 $J',K'i n o p("Idl")(O')$ 有
$
[J'I]=[K'I],
$
则 $K'=alpha'J'$，其中 $alpha'in B^times$；但还需要
$
O_L(K')=alpha'O'alpha'^(-1)=O',
$
所以实际上
$
[J'I]=[K'I]
$
当且仅当 $alpha'in N_(B^times)(O')$，结论于是由引理 18.5.1 得出。$square$

我们有如下推论。

#cor("18.5.12")[我们有
$
\#op("Cls")(O)
=
sum_([O']i n o p("Typ")(O))
[op("Idl")(O'):op("PIdl")(O')]
=
\#op("Pic")_R(O)
sum_([O']i n o p("Typ")(O)) 1/z_(O'),
$
其中
$
z_(O')=[N_(B^times)(O'):F^times O'^times].
$
]

*证明.* 第一个等式由引理 17.4.13 和命题 18.5.10，计算各纤维的大小而得。第二个等式代入 (18.5.8)，并使用 18.4.7。$square$

#cor("18.5.13")[设 $O_i$ 是 $op("Typ")(O)$ 的代表元。对于每个 $i$，取一个连接 $O_i,O$-理想 $I_i$，并令 $J_(i,j)$ 为 $op("PIdl")(O_i)b a c k s l a s h o p("Idl")(O_i)$ 的代表元。则集合
$
\{J_(i,j)I_i\}_(i,j)
$
是 $op("Cls")(O)$ 的一组完备代表元。]

*证明.* 我们选取代表元，并取映射 (17.4.14) 的各个纤维。$square$

#rem("18.5.14")[当 $op("PIdl")(O) t r i n o r m a l op("Idl")(O)$ 时，在命题 18.5.10 中，我们将类集 $op("Cls")(O)$ 写成阿贝尔群的不交并。这个双射不是规范的，这是因为我们选择了一个连接理想；因此，不作任何选择时，我们只能得到在群
$
op("PIdl")(O')b a c k s l a s h o p("Idl")(O')
$
作用下的主齐空间（即挠子）的不交并。]

== 习题

除非另有说明，设 $R$ 是分式域为 $F=op("Frac")(R)$ 的戴德金整环，设 $B$ 是有限维单 $F$-代数，且 $O s u b s e t.eq B$ 是一个 $R$-序。

#exer("18.1")[证明下列命题等价：

(a) $O$ 是极大 $R$-序；

(b) 对所有分式双边 $O$-理想 $I$，都有
$
O_L(I)=O_R(I)=O;
$

(c) 对所有满足 $I s u b s e t.eq O$ 的双边 $O$-理想 $I$，都有
$
O_L(I)=O_R(I)=O$。]

#exer("18.2")[证明零理想是 $O$ 的素理想。]

#exer("18.3")[设 $J s u b s e t.eq O$ 是环论意义下的非零双边 $O$-理想，即 $J$ 是一个在 $O$ 的左、右乘法下均封闭的加法子群。证明 $J$ 是一个 $R$-格。]

#exer("18.4")[设 $R$ 是一个 DVR，极大理想为 $frak(p)$，并设
$
O=mat(R, R; frak(p), R) subset.eq B=M_2(F).
$
证明双边理想
$
frak(p)M_2(R)subset.eq O
$
不是素理想。]

#exer("18.5")[令
$
R:=bb(Z)[sqrt(-6)],quad quad F:=bb(Q)[sqrt(-6)],quad quad B:= (2,sqrt(-6) | F).
$

(a) 证明 $2R=frak(p)_2^2$ 且 $3R=frak(p)_3^2$，其中 $frak(p)_2,frak(p)_3subset.eq R$ 是素理想。

(b) 证明
$
op("Ram")(B)=\{frak(p)_2,frak(p)_3\}.
$

(c) 设 $O$ 是 $B$ 中的一个极大序。证明存在唯一的双边理想 $P_2$ 使得
$
P_2^2=frak(p)_2O$。]

#exer("18.6")[

(d) 证明 $[P_2]i n o p("Pic")_R(O)$ 的阶为 $4$，并据此推出序列 (18.4.9) 不分裂。

(e) 证明我们可以取
$
O=R+frak(p)_2^(-1)(sqrt(-6)+i)
 +R j+frak(p)_2^(-1)(sqrt(-6)+i)j
$
作为极大序；并证明此时 $I$ 由 $i$ 和 $sqrt(-6)i j/2$ 生成，最后有
$
I^2=(sqrt(-6)+i)/2.
$
]

#exer("18.7")[设 $B=M_n(F)$，其中 $n g e q 2$；设 $O=M_n(R)$；设 $frak(p)subset.eq R$ 是素理想，令 $k=R/frak(p)$，并令
$
O(frak(p))=R+frak(p)O.
$

(a) 证明 $O(frak(p))$ 是约化判别式为 $frak(p)^3$ 的一个序。

(b) 证明
$
O^times tilde.eq op("GL")_n(R)
$
正规化 $O(frak(p))subset.eq O$，从而
$
O(frak(p))^times t r i n o r m a l O^times tilde.eq op("GL")_n(R),
$
并且映射
$
O^times arrow.r op("Idl")(O),
quad quad
gamma mapsto O gamma=gamma O
$
诱导出一个单射群同态
$
op("PGL")_n(k) arrow.r op("Idl")(O).
$
推出 $op("Idl")(O)$ 不是阿贝尔群。]

#exer("18.8")[证明定理 18.3.4 对 $B$ 为半单 $F$-代数的情形仍成立（但仍假设 $O s u b s e t.eq B$ 为极大序）。【提示：将 $B$ 分解为单 $F$-代数的乘积。】]

#exer("18.9")[设 $O$ 为极大序，且
$
P_1,dots,P_r s u b s e t.eq O
$
是互异的素双边理想。令
$
I:=p r o d_(i=1)^r P_i^(e_i),
quad quad
J:=p r o d_(i=1)^r P_i^(f_i),
$
其中 $e_i,f_i i n bb(Z)$。

(a) 证明 $I s u b s e t.eq O$ 当且仅当对所有 $i=1,dots,r$ 都有 $e_i g e q 0$；在此情形存在环同构
$
O/I tilde.eq p r o d_(i=1)^r O/P_i^(e_i).
$

(b) 证明 $I s u p s e t.eq J$ 当且仅当对所有 $i$ 都有 $e_i l e q f_i$。

(c) 证明
$
I+J=p r o d_(i=1)^r P_i^(min(e_i,f_i))
$
且
$
I c a p J=p r o d_(i=1)^r P_i^(max(e_i,f_i)).
$]

#exer("18.10")[▷ 证明引理 18.4.4：证明分式双边 $O$-理想 $I,J s u b s e t.eq B$ 作为 $R$-上的 $O$-双模同构，当且仅当存在 $a i n F^times$ 使得 $J=a I$。【提示：参见引理 19.5.1。】]

#exer("18.11")[设 $K s u p s e t.eq F$ 是有限可分扩张，且 $S$ 是 $R$ 在 $K$ 中的整闭包。证明映射
$
I mapsto I tensor_R S
$
定义了一个群同态
$
op("Pic")(O) arrow.r op("Pic")(O tensor_R S).
$]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权。该协议允许任何非商业性使用、共享、改编、分发及以任何媒介或格式复制本章内容；但须适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否作过修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议内，除非材料的署名说明另有标注。如果某项材料不包含在本章的知识共享许可协议内，且你的预期使用方式不受法律法规许可，或超出许可范围，则须直接向版权所有者取得许可。
