#import "../style.typ": *


= 第21章　遗传序与极值序

本章考察遗传序，即具有最简单模理论的序；我们将以几种方式刻画这些序，其中包括证明它们相对于其雅各布森根具有一种极值性质。

== 21.1　遗传序与极值序

设 $R$ 是一个戴德金整环。则 $R$ 是遗传的：投射模的每个子模仍然是投射模。（因此得名：投射性被子模继承。）诺特整环 $R$ 是遗传的，当且仅当 $R$ 的每个理想都是投射的，或者等价地，$R$-自由模的每个子模都是 $R$ 的理想的直和。这一性质用于理想唯一分解的证明，并使得戴德金整环上模的结构理论十分优美。（不过要注意，数域中每个非极大的序都不是遗传的。）

重要的是识别那些投射模大量存在的序。设 $B$ 是一个有限维单代数，且设 $O subset.eq B$ 是一个 $R$-序。

*定义 21.1.1.* 称 $O$ 是左遗传的，如果每个左 $O$-理想 $I subset.eq O$ 都是左 $O$-投射模。

我们也可以定义右遗传性，但对于一个 $R$-序 $O$，左遗传与右遗传是等价的，因此我们简单地称其为遗传。$O$ 是遗传的，当且仅当有限生成投射 $O$-模的每个 $O$-子模都是投射的——也就是说，投射性被子模继承。此外，遗传性是一个局部性质。

极大序是遗传的（定理 18.1.2），而研究遗传序的一个动机是，第18章中关于双边理想结构的许多结果都可以从极大序推广到遗传序（定理 21.4.9）。

#prop("21.1.2")[设 $O$ 是遗传序。则 $B$ 中双边可逆分式 $O$-理想的集合在乘法下构成一个阿贝尔群，并且由素 $O$-理想生成。]

遗传序是一类极其丰富的对象，并且可以用许多等价方式刻画（定理 21.5.1）。我们限制在完备局部情形，并从现在起设 $R$ 是一个完备离散赋值环，其唯一极大理想为 $p$，剩余域为 $k = R/p$。

正如极大序是通过包含关系定义的，我们称 $O$ 是极值的，如果当 $O' supset.eq O$ 且 $rad O' supset.eq rad O$ 时，必有 $O' = O$。如果 $O$ 不是极值的，那么
#eqn("21.1.3")[$O' := O_L(rad O) supset O$ \ $ O' := O_L(rad O) supset O $]
是一个超序。于是我们有如下主定理（定理 21.5.1）。

#thm("21.1.4", title: [主定理])[设 $R$ 是一个完备离散赋值环，且 $O subset.eq B$ 是有限维单 $F$-代数 $B$ 中的一个 $R$-序。令 $J := rad O$。以下条件等价：

( i ) $O$ 是遗传的；

( ii ) $J$ 作为左 $O$-模是投射的；

( ii' ) $J$ 作为右 $O$-模是投射的；

( iii ) $O_L(J) = O$；

( iii' ) $O_R(J) = O$；

( iv ) $J$ 作为一个可逆的（饱和的）双边 $O$-理想；

( v ) $O$ 是极值的。]

遗传序与极值序相同这一事实相当令人惊讶，并且使我们能够严格控制遗传序的结构：极值序也可以等价地刻画为某种意义下旗标的自同态代数，因此对于四元数代数，我们得到如下重要推论。

#cor("21.1.5")[进一步设 $B$ 是一个四元数代数。则 $B$ 中的一个 $R$-序 $O$ 是遗传的，当且仅当 $O$ 是极大序，或者
$ O ≃ mat(R, R; p, R) subset.eq M_2(F) ≃ B $]

我们再次遇到例 20.1.2 中的序，并不令人意外！愿意接受推论 21.1.5 的读者，可以有益地跳过本章继续阅读，因为上三角矩阵环已经足够明确，在许多情形下都很容易使用。尽管如此，我们在这里遇到的方法将有助于构建对遗传序之外的序进行研究的框架。

== 21.2　极值序

本节将说明如何利用雅各布森根把一个序扩张为超序，并刻画相对于这一过程为极值的序。

本节始终在局部情形下工作；设 $R$ 是一个完备离散赋值环，极大理想为 $p = rad(R)$，剩余域为 $k = R/p$，并令 $F = F r a c R$。设 $B$ 是一个有限维可分 $F$-代数，且 $O subset.eq B$ 是一个 $R$-序。

*21.2.1.* 我们的动机来自如下构造：我们规范地关联一个超序。令 $J := rad O$ 且 $O' := O_L(J)$。则 $O' supset.eq O$。由推论 20.5.5，对于某个 $r > 0$，有 $J^r subset.eq p O subset.eq p O'$，从而 $J subset.eq rad O'$。

*定义 21.2.2.* 若 $R$-序 $O' subset.eq B$ 满足 $O' supset.eq O$ 且 $rad O' supset.eq rad O$，则称 $O'$ *根覆盖* $O$。如果任意根覆盖 $O$ 的 $O'$ 都满足 $O' = O$，则称 $O$ 是极值的。

我们可以把极值序看作类似于极大序的对象，只不过是在某些包含关系下而言。

#prop("21.2.3")[一个 $R$-序 $O$ 是极值的，当且仅当 $O_L(rad O) = O$，当且仅当 $O_R(rad O) = O$。]

*证明.* 论证归于 Jacobinski [Jaci71, Proposition 1]。

我们先证明 $(arrow.r.double)$。设 $O$ 是极值的，并令 $J = rad O$ 且 $O' = O_L(J)$。由推论 20.5.5，$J$ 作为 $O$-理想是拓扑幂零的，因此作为 $O'$-理想也具有同样性质，并且 $J subset.eq rad O'$，所以 $O'$ 根覆盖 $O$。由于 $O$ 是极值的，我们得到 $O' = O$。右侧的论证完全相同。

接下来证明 $(le)$。令 $J = rad O$，设 $O = O_L(J)$；令 $O'$ 根覆盖 $O$，并令 $J' = rad O'$。作为格，我们有 $p^s O' subset.eq J$，其中 $s > 0$；由定理 20.5.1，对于某个 $r > 0$，有 $(J')^r subset.eq p O'$。将这些关系合在一起，得到对于某个 $t > 0$，
$ (J')^t subset.eq J $。
假设 $t > 1$。由于 $O'$ 根覆盖 $O$，有 $J subset.eq J'$；因而
$ J(J')^(t-1) subset.eq (J')^t subset.eq J $
并且
$ (J')^(t-1) subset.eq O_R(J) = O $。
但是，由于
$ ((J')^(t-1))^t subset.eq (J')^t subset.eq J $，
根据推论 20.5.5，有 $(J')^(t-1) subset.eq J$。如此继续下去，我们得到 $t = 1$ 且 $J' subset.eq J$。因此 $J = J'$，并且
$ O = O_L(J) = O_L(J') = O' $，
故 $O$ 是极值的。□

#lem("21.2.4")[设 $O$ 是一个 $R$-序，且 $O' subset.eq B$ 是包含 $O$ 的一个 $R$-序。令 $J' := rad O'$。则 $O + J'$ 是一个根覆盖 $O$ 的 $R$-序。如果进一步有 $J' subset.eq O$，则 $J' subset.eq J$。]

*证明.* 见习题 21.6。□

*21.2.5.* 根据引理 21.2.4，极值序可以由其在一个良好 $k$-代数中的同态像确定，具体如下。

设 $O$ 是一个极值 $R$-序，且设 $O' subset.eq B$ 是包含 $O$ 的一个极大 $R$-序。令 $J' := rad O'$。由引理 21.2.4，$O + J'$ 是根覆盖 $O$ 的一个 $R$-序，因此 $O + J' = O$。所以 $J' subset.eq O$。由引理 21.2.4 的第二部分，立即得到 $J' subset.eq J := rad O$。综上，
#eqn("21.2.6")[$J' = rad O' subset.eq J = rad O subset.eq O$ \ $ J' = rad O' subset.eq J = rad O subset.eq O $]

现在考虑约化映射 $rho: O' arrow.r O'/J'$。由于 $J' subset.eq O$，若 $A = rho(O)$，则 $O = rho^(-1)(A)$。但是由于 $p O' subset.eq J'$ 且 $O'$ 是极大 $R$-序，其陪域是一个良好的有限维 $k$-代数，我们将在下一节中对其进行研究。

段落 21.2.5 有如下推论。

#lem("21.2.7")[设 $B$ 是 $F$ 上的除代数，且令 $O subset.eq B$ 为极值序。则 $O$ 是极大序。]

*证明.* 回忆 13.3.7。包含 $O$ 的赋值环 $O' supset.eq O$ 具有唯一的极大双边理想
$ J' = rad O' = O' backslash (O')^times $，
所以 $O'/J'$ 是一个域。由 (21.2.6)，有 $J' subset.eq J$，但于是
$ J/J' = {0} subset.eq O'/J' $，
从而 $J = J'$。因此 $O'$ 根覆盖 $O$，而由于 $O$ 是极值的，故 $O = O'$。□

#rem("21.2.8")[我们暂不在第 21.2 节中给出局部极值序的显式描述：我们只在 21.3.1 中对 $B ≃ M_n(F)$ 给出了一个构造。通过考虑自由左 $D$-模中的格，这些结果可以推广到 $B ≃ M_n(D)$，其中 $D$ 是 $F$ 上的除代数；参见 Reiner [Rei2003, Theorem 39.14]。]

== 21.3　极值序的显式描述

现在我们转向极值序的显式描述。在引理 10.5.4 中，我们看到矩阵代数 $B = End_F(V)$ 中的极大序是格的自同态代数。本节将其推广到由一列格的自同态代数产生的序：这些序是“分块上三角的”，并且可以用许多方式刻画。

*21.3.1.* 设 $V$ 是有限维 $F$-向量空间，且令 $B = End_F(V)$；于是 $V$ 是一个单 $B$-模。设 $M subset.eq V$ 是一个 $R$-格。由引理 10.5.4，$Lambda := End_R(M)$ 是一个极大 $R$-序；我们有 $rad Lambda = p Lambda$。

选取 $M$ 的一组基，我们得到
$ Lambda ≃ M_n(R) subset.eq M_n(F) ≃ B $，
并且 $rad Lambda = M_n(p)$。

现在令 $Z := M tensor_R k = M/p M$。于是 $Z$ 是 $k$ 上的有限维向量空间。令
$ E: {0} = Z_0 subset Z_1 subset dots.c Z_(s-1) subset Z_s = Z $
为一个（部分）旗标，即一个严格递增的 $k$-向量空间序列。定义
$ O_L(E) := { alpha in Lambda : alpha Z_i subset.eq Z_i : i = 0, dots, s } $。

等价地，令 $M_i$ 为投影 $M arrow.r Z$ 下 $Z_i$ 的原像；于是有一列
#eqn("21.3.2")[$p M = M_0 subset M_1 subset dots.c M_(s-1) subset M_s = M$ \ $ p M = M_0 subset M_1 subset dots.c M_(s-1) subset M_s = M $]
并且
$ O_L(E) = { alpha in Lambda : alpha M_i subset.eq M_i : i = 0, dots, s } $。

#lem("21.3.3")[$O_L(E) subset.eq Lambda$ 是一个 $R$-序，并且
$ rad O_L(E) = { alpha in Lambda : alpha Z_i subset.eq Z_(i-1) } = { alpha in Lambda : alpha M_i subset.eq M_(i-1) } $。]

*证明.* $O_L(E)$ 是一个序这一点，与引理 10.2.7 的证明相同。

对于根的陈述，令
$ J = { alpha in Lambda : alpha Z_i subset.eq Z_(i-1) } $。
则 $J subset.eq O_L(E)$ 是一个双边理想。沿着旗标逐步作用，有 $J^s subset.eq p Lambda$，所以由推论 20.5.5，$J subset.eq rad O_L(E)$。反过来，
$ O_L(E)/J ≃ plus_(i=1)^s End_k(Z_i/Z_(i-1)) $，
其中每个因子都是单的，因此其直和是（雅各布森）半单的；所以 $J subset.eq rad O_L(E)$，从而等号成立。□

=== 21.3　极值序的显式描述

#ex("21.3.4")[若取平凡旗 $O_L(E): {0}=Z_0 subset.eq Z_1=Z$，则 $O_L(E)=Lambda$，因而恢复了极大序的构造。]

#ex("21.3.5")[设 $E$ 是长度为 $s=n+1=dim_F V$ 的完全旗，其中每个商空间都满足 $dim_k(Z_(i+1)/Z_i)=1$。于是存在 $Z$ 的一组基 $z_1, dots, z_n$，使得 $Z_i$ 的一组基为 $z_1, dots, z_(n-i)$。由 Nakayama 引理，将此基提升为 $M$ 的一组基 $x_1, dots, x_n$；在这组基下，有
$
O_L(E)=mat(
R, R, R, dots, R;
frak(p), R, R, dots, R;
frak(p), frak(p), R, dots, R;
dots, dots, dots, dots, dots;
frak(p), frak(p), frak(p), dots, R
),
$
它由模 $frak(p)$ 后为上三角的矩阵组成，并且
#eqn("21.3.6")[$rad O_L(E)
= mat(
frak(p), R, R, dots, R;
frak(p), frak(p), R, dots, R;
frak(p), frak(p), frak(p), dots, R;
dots, dots, dots, dots, dots;
frak(p), frak(p), frak(p), dots, frak(p)
)
= O_L(E)
mat(
0, 1, dots, 0;
0, 0, dots, 0;
dots, dots, dots, dots;
0, 0, dots, 1;
pi, 0, dots, 0
).$]
其中，后一个矩阵被视为分块矩阵：左下角的元素为 $pi$，右上角的元素为 $(n-1) times (n-1)$ 单位矩阵。

其他旗的选择给出介于 $O_L(E)$ 与 $Lambda$ 之间的序：我们可以将它们看作分块上三角序。]

现在给出本节的关键结论。

#prop("21.3.7")[设 $O subset.eq B$ 是一个 $R$-序。则 $O$ 是极值序，当且仅当存在一个旗 $E$ 使得 $O=O_L(E)$。

]

*证明.* 设 $O=O_L(E)$。令 $J=rad O$；我们希望应用命题 21.2.3，因此只需证明 $O=O_L(J)$。由引理 21.3.3，有 $J M_i=M_(i-1)$，所以当 $i=1,dots,s$ 时，
$O_L(J)M_(i-1)=O_L(J)J M_i=J M_i=M_(i-1)$。
由于 $M_0=frak(p)M tilde.eq M$，根据定义可得
$O_L(J)=O_L(E)=O$。

反之，设 $O$ 是极值序，且 $J=rad O$。令 $s$ 为满足 $J^s=frak(p)O$ 的最小正整数。我们可以将 $O$ 嵌入某个 $Lambda$ 中，并取旗
$
E: {0}=J^s Z s u b s e t n e q J^(s-1)Z s u b s e t n e q dots s u b s e t n e q J Z s u b s e t n e q Z.
$
于是 $O subset.eq O(E)$，并且由构造有 $rad O(E) supset.eq J$；因此由于 $O$ 是极值序，得到 $O=O(E)$。$ □$


== 21.4　遗传序

现在我们把前两节中的序与另一类重要的序联系起来。极值序与遗传序的理论由 Brumer [Brum63a, Brum63b]、Drozd–Kirichenko [DK68]、Harada [Har63a, Har63b, Har63c]、Jacobinski [Jaci71] 以及 Hijikata–Nishida [HN94] 发展起来。关于遗传序的局部与整体理论，可参见 Reiner [Rei2003, §§2f, 39–40] 的综述；Drozd–Kirichenko–Roiter [DKR67] 与 Hijikata–Nishida [HN94] 将其中一些结果从遗传序推广到了 Bass 序。

设 $R$ 是一个诺特整环，$F=F r a c R$，$B$ 是一个可分的 $F$-代数，且 $O subset.eq B$ 是一个 $R$-序。

#defn("21.4.1")[若每个左 $O$-理想 $I subset.eq O$ 作为左 $O$-模都是投射模，则称 $O$ 是左遗传的。]

*21.4.2.* 我们也可以类似地定义右遗传性；但由于序 $O$ 是左、右诺特的，由习题 21.8 可知，$O$ 是左遗传的当且仅当它是右遗传的。当 $B$ 是四元数代数时，标准对合交换左与右，因而这两个概念立即等价。因此，以下称“遗传”时，左右任一侧的概念均可。

#ex("21.4.3")[在一般情形 $F=R$ 且 $O=B$ 下，注意到域 $F$ 上的每个半单代数 $B$ 都是遗传的：由引理 7.3.5，每个 $B$-模都是半单的，因而等价于由简单 $B$-模（即由引理 7.2.7 所述的极大左理想）直和分解。]

*21.4.4.* 根据 20.2.6，遗传性是一个局部性质。

下面的引理说明了“遗传”这一名称的由来：投射性会被子模继承。（注意，由于 $R$ 是诺特的，有限生成的 $O$-模是诺特模，所以每个子模也都是有限生成的。）

#lem("21.4.5")[设 $O$ 是遗传的，且 $P$ 是有限生成的投射左 $O$-模。则每个子模 $M subset.eq P$，作为左 $O$-模，都同构于有限个有限生成左 $O$-理想的直和；特别地，$M$ 是投射模。

]

*证明.* 不妨设 $P tilde.eq O^r$。我们对 $r$ 作归纳；$r=1$ 时结论由定义成立。将
$O^r=E d i r e c t.sum O$ 分解，其中 $E tilde.eq O^(r-1)$。由正合列
$
0 arrow.r ker phi arrow.r M arrow.r M sect E arrow.r 0
$
以及投射性可得
$M tilde.eq (M sect E) d i r e c t.sum ker phi$，其中 $ker phi subset.eq O$ 是 $O$ 的一个左理想。由归纳假设，$M sect E$ 是投射模，因此 $M$ 也具有同样性质。$ □$

#cor("21.4.6")[$O$ 是遗传的，当且仅当投射 $O$-模的每个子模都是投射模。]

*证明.* 蕴含 $(arrow.r.double)$ 是引理 21.4.5；对于蕴含 $(le)$，$O$ 作为左 $O$-模是投射的（自由的！），而每个左理想都是左 $O$-模 $O$ 的子模 $I subset.eq O$，所以根据假设，$I$ 是投射模。$ □$

#rem("21.4.7")[$O$ 是遗传的，当且仅当每个满足 $O subset.eq O_L(I)$ 的 $R$-格 $I subset.eq B$，在适当缩放之后，作为左 $O$-模都是投射模。

不过，需要提出一点警告。若 $I subset.eq B$ 是一个作为左 $O$-模的投射 $R$-格，则我们已经证明 $I$ 作为左 $O_L(I)$-模是投射的（引理 20.3.1），从而作为格是左可逆的（定理 20.3.3）。但反过来未必成立；因此，在遗传性的定义中，重要的是我们不要求每个左 $O$-分式理想 $I$ 都作为左分式 $O$-理想可逆（定义 16.5.17）：后者还附加了 $I$ 是饱和的这一假设。另见注 20.3.8。]

#lem("21.4.8")[设 $O subset.eq B$ 是遗传的 $R$-序，且 $O' supset.eq O$ 是一个 $R$-超序。则 $O'$ 是遗传的。

]

*证明.* 设 $I' subset.eq O'$ 是一个左 $O'$-理想。经缩放，不妨设 $I' subset.eq O$，于是它也是一个左 $O$-理想。由于 $O$ 是遗传的，$I'$ 作为左 $O$-模是投射的；由引理 20.3.1，$I'$ 作为左 $O'$-模也是投射的。$ □$

遗传序的一个理想性质是，第 18 章关于双边理想结构的许多结果，都可以从极大序推广到遗传序。事实上，第 18.2 节没有使用极大性假设（我们尽可能地延后使用了它！）。

#thm("21.4.9")[设 $R$ 是 Dedekind 整环，且 $O$ 是单 $F$-代数 $B$ 中的遗传 $R$-序。则 $B$ 中所有双边可逆分式 $O$-理想的集合，在乘法下构成一个阿贝尔群，并且由可逆素 $O$-理想生成。

]

*证明.* 证明方式与定理 18.3.4 相同；习题 21.4 要求给出一个自包含的证明。$ □$

#rem("21.4.10")[定理 21.4.9 由 Vignéras [Vig80a, Théorème I.4.5] 证明，但其证明中存在一个漏洞。设 $R$ 是 Dedekind 整环，$B$ 是 $F=F r a c R$ 上的四元数代数，且 $O subset.eq B$ 是一个 $R$-序。Vignéras 声称 $O$ 的双边理想构成一个由素理想自由生成的群，而其证明使用了如下事实：若 $I$ 是一个双边理想，则 $I$ 是可逆的。对一般的序 $O$，这不成立（见例 16.5.12）。

若限制到可逆双边理想的群，证明的逻辑仍然有缺陷。该证明没有使用四元数代数的任何性质，并且对如下情形逐字适用：$R=bb(Z) subset.eq F=bb(Q)$，将 $B$ 换成 $K=bb(Q)(sqrt(d_K))$，并将 $O$ 换成判别式为 $d=d_K f^2$ 的一个非极大序，其中导子 $f in bb(Z)_(>1)$，如第 16.1 节所述。此时理想
$frak(f)=f bb(Z)+sqrt(d)bb(Z)$
不是可逆的，但
$frak(f) s u p s e t n e q (sqrt(d))$，
而 $(sqrt(d))$ 是可逆的但不是极大的，所以可逆理想群并非由素理想生成。

然而，若假设每个双边理想都作为格是可逆的，则该论证可以继续进行：这正是遗传序的情形，见定理 21.4.9。]

#rem("21.4.11")[关于遗传诺特素环的模理论（它推广了遗传序），已由 Levy–Robson [LR2011] 建立。]

== 21.5　局部遗传序的分类

现在我们来到本章的主定理，它在局部情形下联系了极值序、遗传序、它们的模以及合成列。

#thm("21.5.1")[设 $R$ 是完备离散赋值环，且 $F:=F r a c R$。设 $B$ 是有限维 $F$-代数，$O subset.eq B$ 是一个 $R$-序。令 $J:=rad O$。以下条件彼此等价；此外，将其中的“左”全部替换为“右”后所得条件也都等价：

(i) $O$ 是极值序；

(ii) 每个投射不可分解左 $O$-子模 $P subset.eq B$ 都是 $J P$ 的最小 $O$-超模；

(iii) 每个投射不可分解左 $O$-模 $P$ 都有唯一的合成列；

(iv) 每个投射不可分解左 $O$-模 $P$ 都有唯一的、由投射模组成的合成列；

(v) $O$ 是遗传的；

(vi) $J$ 作为左 $O$-模是投射的；

(vii) 若 $P$ 是投射不可分解左 $O$-模，则 $J P$ 也是投射不可分解的；

(viii) $J$ 作为双边 $O$-理想是可逆的（且是饱和的）。]

*证明.* 见 Hijikata–Nishida [HN94, §1]。$ □$

#cor("21.5.2")[极大序是遗传的。]

*证明.* 我们已在定理 18.1.2 中证明了这一点；这里给出另一个利用定理 21.5.1 的证明：极大性是局部性质，而极大序是极值序。$ □$

最后，我们对局部遗传序的格进行分类。

*21.5.3.* 假设 $R$ 是完备离散赋值环且 $B tilde.eq M_n(F)$。设 $O subset.eq B$ 是遗传 $R$-序；由定理 21.5.1，$O=O_L(E)$ 是极值序，它来自链 21.3.2，而由引理 21.3.3，该链具有如下形式：
$
frak(p)M=M_0=J^s M s u b s e t n e q J^(s-1)M s u b s e t n e q dots s u b s e t n e q M_(s-1)=J M s u b s e t n e q M_s=M,
$
并且每个商 $M_i/M_(i+1) tilde.eq M/J M$ 都是简单模。

我们断言，$M, J M, dots, J^(s-1)M$ 构成不可分解左 $O$-模的同构类的完全集合。事实上，这些模两两不同构，因为任意左 $O$-模同构
$phi:J^i M arrow.r J^j M$
都延拓为
$phi in End_B(B) tilde.eq F$，
所以它由以 $pi$ 的某个幂作（右）乘法给出；除非 $i equiv j (mod s)$，否则这是不可能的。若 $N$ 是一个不可分解左 $O$-模，则
$F N tilde.eq F^n$ 是“唯一的”简单 $B$-模，因此 $N$ 同构于 $V$ 中的一个格。由于 $J$ 是可逆的，我们可以取某个 $r in bb(Z)$，用 $J^r N$ 替换 $N$，从而不妨设
$M supset.eq N s u p s e t n e q J M$。
但 $M/J M tilde.eq O/J$ 是一个简单左 $O$-模，所以 $N=M$。（另见 Reiner [Rei2003, Theorem 39.23]。）

== 习题

#exer("21.1")[证明戴德金整环是遗传的（参见习题 9.5）。]

#exer("21.2")[令 $R = bb(Z)$，令 $B = K = bb(Q)(sqrt(d))$，其中 $d$ 是 $K$ 的判别式，并令 $S subset.eq bb(Z)_K$ 为一个序。证明 $S$ 是遗传的，当且仅当 $S$ 是极大序。]

#exer("21.3")[令 $R$ 为离散赋值环，其极大理想为 $frak(p) = pi R$，且令 $F = op("Frac")(R)$，满足 $char(F) ne 2$。令 $B = (1, pi)_F$，并令 $O = R chevron.l i, j chevron.r$ 为标准序。直接证明 $rad(O) = O j = j O$，并由此得出 $O$ 是遗传的（但不是极大序）。]

▷ #exer("21.4")[仿照定理 18.3.4，给出定理 21.4.9 的一个自足证明。（可逆性的问题出在哪里？）]

#exer("21.5")[令 $R$ 为完备离散赋值环，令 $O$ 为一个遗传的 $R$-序。证明 $O$ 是遗传的，当且仅当 $rad(O)$ 是一个可逆的（饱和的）双边 $O$-理想。]

▷ #exer("21.6")[在本题中，我们仿照 Reiner [Rei2003, Exercise 39.2] 证明引理 21.2.4。采用该节的记号；特别地，令 $R$ 为完备离散赋值环，其极大理想为 $frak(p) = rad(R)$。令 $O$ 为一个 $R$-序，令 $O^p r i m e subset.eq B$ 为一个包含 $O$ 的 $R$-序。令 $J^p r i m e = rad(O^p r i m e)$)。

(a) 证明 $O + J^p r i m e$ 是一个 $R$-序。

(b) 证明 $O + J^p r i m e$ 对 $O$ 作根覆盖。[提示：令 $J = rad(O)$，并断言 $J + J^p r i m e subset.eq rad(O + J^p r i m e)$。取充分大的 $r$，证明 $J^r subset.eq frak(p)O$，从而 $(J + J^p r i m e)^r subset.eq frak(p)O^p r i m e + J^p r i m e$，且 $(J^p r i m e)^r subset.eq frak(p)O^p r i m e$；再取更大的 $r$，证明 $(J + J^p r i m e)^(r^3) subset.eq frak(p)(O + J^p r i m e)$。由推论 20.5.5 得出结论。]

(c) 若进一步有 $J^p r i m e subset.eq O$，证明 $J^p r i m e subset.eq J$。]

#exer("21.7")[令 $R$ 为戴德金整环，令 $F = op("Frac")(R)$，令 $B$ 为有限维 $F$-代数，并令 $O subset.eq B$ 为遗传序。令 $P$ 为一个有限生成的投射 $O$-模。证明 $P$ 不可分解，当且仅当 $V := P tensor_R F$ 作为 $B$-模是单的。]

▷ #exer("21.8")[令 $R$ 为戴德金整环，令 $O subset.eq B$ 为有限维 $F$-代数中的一个 $R$-序。证明 $O$ 左遗传（每个左 $O$-理想都是投射的），当且仅当它右遗传（每个右 $O$-理想都是投射的）。[参见 Reiner [Rei2003, Theorem 40.1]。]]

#exer("21.9")[考虑环
$
A := { mat(a, 0; b, c) : a in bb(Z), b, c in bb(Q) }.
$
证明投射左 $A$-模的每个子模都是投射的，但右边的对应结论不成立。]

#exer("21.10")[令 $R$ 为戴德金整环。令 $B$ 为可分 $F$-代数，并令 $B cong B_1 times dots.h.c times times B_r$ 为其单分量分解，其中 $B_i = B e_i$，$e_i$ 为中心幂等元。令 $K_i$ 为 $B_i$ 的中心，并令 $S_i$ 为 $R$ 在 $K_i$ 中的整闭包。

(a) 令 $O subset.eq B$ 为遗传 $R$-序。证明 $O cong O_1 times dots.h.c times times O_r$，其中 $O_i = O e_i$，且每个 $O_i$ 都是 $B_i$ 中的遗传 $R$-序。

(b) 反过来，若 $O_i subset.eq B_i$ 是遗传 $R$-序，则 $O_1 times dots.h.c times times O_r$ 是 $B$ 中的遗传 $R$-序。

[提示：利用遗传序是极值序这一事实。]]

#exer("21.11")[在下面的习题中，我们考虑整群环。令 $G$ 为阶数 $n = \#G$ 的有限群，令 $R$ 为戴德金整环，且令 $F = op("Frac")(R)$。假设 $char(F) n o t i n n$。根据习题 7.16，$B := F[G]$ 是可分 $F$-代数。令 $O = R[G]$。

(a) 令 $O^p r i m e supset.eq O$ 为 $B$ 中包含 $O$ 的一个 $R$-超序。证明
$
O subset.eq O^p r i m e subset.eq n^(-1) O.
$
[提示：对 $O^p r i m e$ 中的 $alpha = sum_(g in G) a_g g$（其中 $a_g in F$），证明 $Tr_(B|F)(alpha g) = n a_g in R$。由此得出 $O^p r i m e subset.eq n^(-1)O$。]

(b) 证明 $O$ 是极大序，当且仅当 $O$ 是遗传序，当且仅当 $n in R^times$。[提示：若 $O$ 是遗传的，则根据习题 21.10，$O$ 包含中心幂等元 $n^(-1) sum_(g in G) g$。]

(c) 我们将 $O^p r i m e$ 到 $O$ 的左导子定义为冒号理想
$
(O^p r i m e : O)_L = { alpha in B : alpha O^p r i m e subset.eq O }.
$
（右导子类似定义。）证明
$
(O^p r i m e : O)_L = sum_(i=1)^t op("codiff")(O_i^p r i m e).
$]

#exer("21.12")[当 $dim_F V = 3, 4$ 时，像例 21.3.5 那样明确描述 $O_L(E)$。]

#exer("21.13")[令 $R$ 为戴德金整环，令 $O subset.eq B$ 为有限维单 $F$-代数中的一个 $R$-序。证明 $O$ 是极大序，当且仅当 $O$ 是遗传的，且 $rad(O) subset.eq O$ 是一个极大双边理想。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/）。该协议允许在给予原作者和来源适当署名、提供知识共享许可协议链接并注明是否作出修改的前提下，以任何媒介或格式进行任何非商业性使用、分享、改编、传播和复制。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非相关材料的署名说明另有标注。如果某项材料不包含在本章的知识共享许可协议中，且您的预期使用未获法律法规许可或超出许可范围，则必须直接向版权持有人取得许可。
