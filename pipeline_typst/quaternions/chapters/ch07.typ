#import "../style.typ": *


= 第7章　单代数

本章回到四元数代数的刻画问题。我们在第2章最初通过生成元与关系来定义四元数代数；在随后的章节中，我们证明了四元数代数等价地是带有非退化标准对合的非交换代数。在这里，我们采用另一种方法，以不同的方式刻画四元数代数：它们是维数为 $4$ 的中心单代数。

== 7.1　▷动机与概述

现在考虑代数中“最简单”的类型。正如整数中的素数，或有限群中的有限单群一样，自然会寻求那些不能再进一步“分解”的代数。因此，如果环 $A$ 没有非平凡的双边理想，即其唯一的双边理想是 ${0}$ 和 $A$，我们就称环 $A$ 是单的。为了说明这一概念的作用，考虑如下事实：如果 $phi: A arrow.r A' $ 是环同态且 $A$ 是单环，那么 $phi$ 要么是单射，要么是零映射（因为 $ker phi subset.eq A$ 是一个双边理想）。

除环 $A$ 是单环，因为每个非零元素都是单位元，因此每个非零理想（左理想、右理想或双边理想）都包含 $1$，从而等于 $A$。特别地，域是单环，而交换环是单环当且仅当它是域。域 $F$ 上的矩阵环 $M_n(F)$ 也是单环；通过矩阵单位直接相乘即可验证这一点（习题 7.5）。

此外，四元数代数是单的。鉴于我们目前已经得到的结果，证明这一点的最短方法是使用主定理 5.4.4（以及特征为 $2$ 时的定理 6.4.11）：域 $F$ 上的四元数代数 $B$ 要么同构于 $M_2(F)$，要么是除环，而这两种情形下它都是单环。也可以直接证明这一点（习题 7.1）。

尽管素数相当神秘，有限单群的分类也是群论中的一项宏伟成就，但对于代数而言，情形确实相当简单！我们的第一个主结果如下（主定理 7.3.10）。

#thm("7.1.1", title: [韦德伯恩–阿廷])[令 $F$ 为域，$B$ 为有限维 $F$-代数。则 $B$ 是单代数，当且仅当 $B tilde.eq M_n(D)$，其中 $n ge 1$，且 $D$ 是有限维除 $F$-代数。]

作为定理 7.1.1 的推论，我们给出四元数代数的另一种刻画。

#cor("7.1.2")[设 $B$ 是一个 $F$-代数。以下条件等价：

（i）$B$ 是四元数代数；

（ii）$B tensor_F F_"al" tilde.eq M_2(F_"al")$，其中 $F_"al"$ 是 $F$ 的代数闭包；

（iii）$B$ 是维数为 $dim_F B = 4$ 的中心单代数。

此外，维数为 $dim_F B = 4$ 的中心单代数 $B$ 要么是除代数，要么满足 $B tilde.eq M_2(F)$。]

这一推论有一个简洁的结果：域 $F$ 上的除代数 $B$ 是 $F$ 上的四元数代数，当且仅当它是中心代数且维数 $dim_F B = 4$。

对于急于了解结果的读者，我们现在给出这个推论的一个不调用韦德伯恩–阿廷定理的证明；这个证明也预示了该定理所涉及的一些思想。

*证明（推论 7.1.2）。*  蕴含 $(i) arrow.r (i i)$ 已在习题 2.4(d) 中证明。

为证明 $(i i) arrow.r (i i i)$，设 $B$ 是一个满足
$B_"al" := B tensor_F F_"al" tilde.eq M_2(F_"al")$
的代数。由上文可知，$F_"al"$-代数 $B_"al"$ 是中心单代数。因此
$Z(B) = Z(B_"al") sect B = F$。
若 $I$ 是 $B$ 的双边理想，则
$I_"al" := I tensor_F F_"al"$
是 $B_"al"$ 的双边理想，所以 $I_"al" = {0}$ 或 $I_"al" = B_"al"$；于是 $I = I_"al" sect F$ 是平凡的。最后，
$dim_F B = dim_(F_"al") B_"al" = 4$。

最后证明 $(i i i) arrow.r (i)$。设 $B$ 是一个维数为 $4$ 的中心单 $F$-代数。如果 $B$ 是除代数，则结论成立；因此设它不是除代数。于是 $B$ 有一个非平凡左理想（例如，由一个非单位元生成的左理想）。取一个非平凡左理想 ${0} subset I subset B$，使得
$0 < m = dim_F I$
最小。于是存在一个非零同态
$B arrow.r End_F(I) tilde.eq M_m(F)$，
由于 $B$ 是单代数，该同态是单射。由维数关系可知 $m$ 不可能等于 $1$；若 $m = 2$，则 $B tilde.eq M_2(F)$，结论成立。因此设 $m = 3$。

由极小性，$B$ 的每个非平凡左理想的维数都是 $3$。但是对于任意 $alpha in B$，$I alpha$ 是一个左理想，因此左理想 $I sect I alpha$ 要么是 ${0}$，要么是 $I$；无论哪种情形，都有 $I alpha subset.eq I$，所以 $I$ 同时也是右理想。但这与 $B$ 为单代数相矛盾。$square$

韦德伯恩–阿廷定理是一个在整个数学中广泛使用的重要结构性结果，因此本章将自包含地介绍它的证明。更一般地说，研究半单代数会很方便；半单代数即单代数的有限直积。在讨论代数的理想时，如果不更一般地讨论代数上的模，我们就会有所疏漏；而单模与半单模的概念是线性代数和表示论中的自然概念：半单模是简单模的直和（“完全可约”），这类似于半单算子，即每个不变子空间都有一个不变补空间（例如，可对角化矩阵）。

本章的第二个重要结果涉及单代数的单子代数，表述如下（主定理 7.7.1）。

#thm("7.1.3", title: [斯科伦–诺特])[设 $A, B$ 是单 $F$-代数，并设 $B$ 是中心代数。设 $f, g: A arrow.r B$ 是同态。则存在 $beta in B$，使得对所有 $alpha in A$ 都有
$f(alpha) = beta^(-1) g(alpha) beta$。]

#cor("7.1.4")[单 $F$-代数 $B$ 的每个 $F$-代数自同构都是内自同构，即
$Aut(B) tilde.eq B^times / F^times$。]

正如上面一样，对于四元数代数的用途，我们也可以给出一个直接证明。

#cor("7.1.5")[设 $B$ 是域 $F$ 上的四元数代数，且 $K_1, K_2 subset B$ 是二次子域。设
$phi: K_1 arrow.r K_2$
是 $F$-代数同构。则 $phi$ 可提升为 $B$ 的一个内自同构，即存在 $beta in B$，使得对所有 $alpha_1 in K_1$，都有
$alpha_2 = phi(alpha_1) = beta^(-1) alpha_1 beta$。
特别地，
$K_2 = beta^(-1) K_1 beta$。]

*证明。* 写成 $K_1 = F(alpha_1)$，其中 $alpha_1 in B$，并令
$alpha_2 = phi(alpha_1) in K_2 subset B$，
于是 $K_2 = F(alpha_2)$。我们希望找到 $beta in B^times$，使得
$alpha_2 = beta^(-1) alpha_1 beta$。

在特殊情形 $B tilde.eq M_2(F)$ 下，$alpha_1, alpha_2 in M_2(F)$ 具有相同的不可约特征多项式，因此由有理标准形理论，
$alpha_2 = beta^(-1) alpha_1 beta$，
其中 $beta in B^times tilde.eq GL_2(F)$，结论成立。

现在设 $B$ 是除环。则集合
$
W = { beta in B : beta alpha_2 = alpha_1 beta }
$
是 $F$-向量子空间。令 $F_"sep"$ 为 $F$ 的可分闭包。（或者，应用习题 6.5，在一个与 $K_1 tilde.eq K_2$ 线性不交的分裂域 $K$ 上工作。）于是
$B tensor_F F_"sep" tilde.eq M_2(F_"sep")$，
而 $alpha_1, alpha_2$ 的公共特征多项式在 $F_"sep"$ 上要么仍然不可约（若 $K supset.eq F$ 是不可分的），要么分裂为两个具有不同根的一次因子的乘积。在这两种情形下，有理标准形理论再次适用，因此存在
$beta in B tensor_F F_"sep" tilde.eq GL_2(F_"sep")$
满足所需条件；但由线性代数，
$dim_(F_"sep") (W tensor_F F_"sep") = dim_F W > 0$，
所以存在
$beta in B setminus {0} = B^times$
具有所需性质。$square$

如上面的证明所示，推论 7.1.5 可以看作线性代数中有理标准形的一般重述。

== 7.2　简单模

本节的基本参考文献包括 Drozd–Kirichenko [DK94, §1–4]、Curtis–Reiner [CR81, §3]、Lam [Lam2001, §2–3] 以及 Farb–Dennis [FD93, Part I]。Brešar [Bre2010] 给出了韦德伯恩–阿廷定理的一种初等处理。关于结合代数的概述可参见 Pierce [Pie82] 和 Jacobson [Jacn2009]。

在本章中始终设 $B$ 是有限维 $F$-代数。

为了理解代数 $B$，我们考察它的表示。$B$ 的一个表示（在 $F$ 上）是一个 $F$-向量空间 $V$，连同一个 $F$-代数同态
$B arrow.r End_F(V)$。
等价地，一个表示由一个左（或右）$B$-模 $V$ 给出：这几乎就是同义反复。虽然可以定义无限维表示，但它们在这里并不引起我们的兴趣；我们始终假设
$dim_F V < infinity$，
或者等价地，$V$ 是一个有限生成的（左或右）$B$-模。若选取 $V$ 的一组基，就得到同构
$End_F(V) tilde.eq M_n(F)$，
其中 $n = dim_F V$；因此，表示只不过是以一种同态方式，将代数 $B$ 看作矩阵代数。

#ex("7.2.1")[列向量空间 $F^n$ 是一个左 $M_n(F)$-模；行向量空间是一个右 $M_n(F)$-模。]

#ex("7.2.2")[$B$ 本身是一个左 $B$-模，从而给出 $B$ 在 $F$ 上的左正则表示
$B arrow.r End_F(B)$
（参见注 3.3.8）。]

#ex("7.2.3")[设 $G$ 是有限群。则 $F[G]$ 的一个表示（也就是一个 $F[G]$-模）等价于一个同态
$G arrow.r GL(V)$，
其中 $V$ 是一个 $F$-向量空间（习题 3.8）。]

#defn("7.2.4")[设 $V$ 是一个左 $B$-模。如果 $V ne {0}$，且 $V$ 的唯一 $B$-子模是 ${0}$ 和 $V$，则称 $V$ 是简单的（或不可约的）。

如果 $V$ 不能写成
$V = V_1 oplus V_2$，
其中 $V_1, V_2 ne {0}$ 是左 $B$-模，则称 $V$ 是不可分解的。]

简单模是不可分解的，但反之未必成立；这正是理解表示时困难的核心所在。

#ex("7.2.5")[若
$B = { mat(a, b; 0, c) : a, b, c in F } subset.eq M_2(F)$，
则列向量空间 $V = F^2$ 不是简单模，因为由
$mat(1; 0)$
张成的子空间是一个 $B$-子模；然而，$V$ 是不可分解的（习题 7.4）。]

简单模的重要性类似于简单群的重要性。对 $V$ 的维数作归纳，我们得到下面这个类似于约当–赫尔德定理关于合成列的引理。

#lem("7.2.6")[一个（有限维）左 $B$-模 $V$ 具有一个滤过
$V = V_0 sup V_1 sup V_2 sup dots sup V_r = {0}$，
使得对每个 $i$，商模 $V_i / V_(i+1)$ 都是简单的。]

这个滤过并不唯一，但商模
$V_i / V_(i+1)$
在同构与置换意义下是唯一的。

#lem("7.2.7")[如果 $I$ 是 $B$ 的极大左理想，则 $B / I$ 是一个简单 $B$-模。

反之，如果 $V$ 是一个简单 $B$-模，则对某个极大左理想 $I$，有
$V tilde.eq B / I$；
更准确地说，对于任意 $x in V setminus {0}$，我们可以取
$I = ann(x) := { alpha in B : alpha x = 0 }$。]

*证明。* 对于第一个断言，$B / I$ 的子模对应于包含 $I$ 的左理想，因此 $B / I$ 是简单模当且仅当 $I$ 是极大的。反之，取 $x in V setminus {0}$，我们有
${0} subset.eq B x subset.eq V$，
其中 $B x$ 是一个 $B$-子模，所以 $B x = V$；从而
$V tilde.eq B / I$，
其中 $I = ann(x)$，并且 $I$ 再次是一个极大左理想。$square$

定义模块的简单性之后，我们现在考察代数 $B$ 的简单性。

#defn("7.2.8")[若 $F$-代数 $B$ 的双边理想只有 ${0}$ 和 $B$，则称 $B$ 是简单的。]

等价地，$B$ 是简单的，当且仅当任意 $F$-代数（甚至是环）同态 $B arrow.r A$ 不是单射就是零映射。

#ex("7.2.9")[除环 $D$ 是简单的 $F$-代数。事实上，对任意除 $F$-代数 $D$，$M_n(D)$ 都是简单的（习题 7.5）；特别地，$M_n(F)$ 是简单的。]

#ex("7.2.10")[设 $F_"al"$ 是 $F$ 的代数闭包。若 $B tensor_F F_"al"$ 是简单的，则 $B$ 是简单的。映射 $I mapsto I tensor_F F_"al"$ 给出了从 $B$ 的双边理想集合到 $B tensor_F F_"al"$ 的双边理想集合的单射。]

*7.2.11.* 若 $B$ 是 $F$ 上的四元数代数，则 $B$ 是简单的。我们有 $B tensor_F F_"al" tilde.eq M_2(F_"al")$，由例 7.2.9 知它是简单的，故由例 7.2.10，$B$ 是简单的。

例 7.2.9 表明，形如 $M_n(D)$（其中 $D$ 是除 $F$-代数）的代数给出了一大类简单 $F$-代数。事实上，所有这样的代数都具有这一形式；我们现在将证明这一事实。首先给出一些预备结果。

#lem("7.2.12", title: [舒尔])[设 $B$ 是一个 $F$-代数，$V_1,V_2$ 是简单 $B$-模。则任何 $B$-模同态 $phi: V_1 arrow.r V_2$ 不是零映射就是同构。]

*证明.* $ker phi$ 和 $img phi$ 分别是 $V_1$ 和 $V_2$ 的 $B$-子模，因此 $phi=0$，或者 $ker phi={0}$ 且 $img phi=V_2$，于是 $V_1 tilde.eq V_2$。□

#cor("7.2.13")[若 $V$ 是简单 $B$-模，则 $op("End")_B(V)$ 是除环。]

*7.2.14.* 设 $B$ 是一个 $F$-代数，并将 $B$ 看作左 $B$-模。则有映射
$
rho: B^(op) arrow.r op("End")_B(B), quad
alpha mapsto (rho_alpha: beta mapsto beta alpha),
$
其中 $B^(op)$ 是 3.2.2 节中定义的 $B$ 的反代数。映射 $rho$ 是单射，因为 $rho_alpha=0$ 蕴含 $rho_alpha(1)=alpha=0$；它也是满射，因为若 $phi in op("End")_B(B)$，令 $alpha=phi(1)$，则对所有 $beta in B$ 都有 $phi(beta)=beta phi(1)=beta alpha$。最后，$rho$ 是 $F$-代数同态，因为
$
rho_(alpha beta)(mu)=mu(alpha beta)=(mu alpha)beta=(rho_beta compose rho_alpha)(mu),
$
所以 $rho$ 是 $F$-代数同构。

这里得到的一个启示是：左模的自同态自然地从右边作用；但更常见的约定是自同态也从左边作用。为了使这两种作用相容，反代数便会出现。

*7.2.15.* 更一般地，模的分解由幂等自同态决定如下。设 $V$ 是左 $B$-模。则 $V$ 不可分解，当且仅当 $op("End")_B(V)$ 中没有非平凡幂等元；也就是说，若 $e in op("End")_B(V)$ 满足 $e^2=e$，则 $e in {0,1}$。给定一个非平凡幂等元，我们可以写成 $V=e V oplus (1-e)V$；反过来，若 $V=V_1 oplus V_2$，则投影 $V arrow.r V_1 subset.eq V$ 给出一个幂等元。

*7.2.16.* 许多线性代数定理在除环上的成立情形与在域上的情形相同，只要小心处理标量乘法的方向。例如，设 $D$ 是除 $F$-代数，$V$ 是左 $D$-模。则 $V tilde.eq D^n$，是自由模；$V$ 的一组基给出同构 $op("End")_D(V) tilde.eq M_n(D^(op))$。当 $n=1$ 时，这成为 $op("End")_D(D) tilde.eq D^(op)$，与 7.2.14 一致。

#lem("7.2.17")[设 $B$ 是有限维简单 $F$-代数。则存在一个简单左 $B$-模，并且它在同构意义下唯一。]

*证明.* 由于 $B$ 在 $F$ 上有限维，存在一个维数最小的非零左理想 $I$；这样的理想必定是简单的。此外，若 $nu in I$ 非零，则 $B nu=I$，因为 $B nu subset.eq I$ 非零，而 $I$ 是简单的。令 $I=B nu$，其中 $nu in I$。

现在取任意简单 $B$-模 $V$；我们将证明 $I tilde.eq V$ 是 $B$-模同构。由于 $B$ 是简单的，自然映射 $B arrow.r op("End")_F(V)$ 是单射（因为它非零）。因此存在 $x in V$ 使得 $nu x ne 0$，于是 $I x ne {0}$。故映射 $I arrow.r V$，$beta mapsto beta x$ 是一个非零 $B$-模同态，所以由舒尔引理，它是同构。□

#ex("7.2.18")[唯一的简单左 $M_n(F)$-模（在同构意义下）是列向量空间 $F^n$（例 7.2.1）。]

*7.2.19.* 每个代数都可以依照其幂等元作分解，见 7.2.15。设 $B$ 是有限维 $F$-代数。则可将 $B$ 写成不可分解左 $B$-模的直和 $B=I_1 oplus dots.h.c I_r$：这是由归纳法得到的，因为每个因子都是有限维 $F$-向量空间，分解过程必定终止。这意味着我们可以写成
$
1=e_1+dots+e_r
$
其中 $e_i in I_i$。对每个 $alpha in I_i$，有 $alpha=alpha e_i$，而对 $j ne i$，有 $alpha e_j=0$，因此
$
e_i^2=e_i, quad e_i e_j=0 quad (j ne i), quad I_i=B e_i.
$
于是每个 $e_i$ 都是幂等元；我们称 $\{e_1,dots,e_r\}$ 为一组完备的原始正交幂等元：称其正交，是因为 $j ne i$ 时 $e_i e_j=0$；称其原始，是因为每个 $e_i$ 都不能写成两个其他正交幂等元之和（由 7.2.15）。

#rem("7.2.20")[$F$ 与 $M_n(F)$ 之间的紧密联系，体现在这两个环是 Morita 等价的：$F$-向量空间范畴与左 $M_n(F)$-模范畴之间存在范畴等价。关于这一丰富理论的更多内容，见 Lam [Lam99, §18]、Reiner [Rei2003, Chapter 4] 和 Curtis–Reiner [CR81, §35]。]

== 7.3　半单模与韦德伯恩–阿廷定理

我们继续沿用以下假设：$B$ 是有限维 $F$-代数，且 $B$-模 $V$ 是有限维的。

#defn("7.3.1")[若 $B$-模 $V$ 同构于简单 $B$-模的（有限）直和 $V tilde.eq oplus_i V_i$，则称 $V$ 是半单的（或完全可约的）。若 $B$ 作为左 $B$-模是半单的，则称 $B$ 是半单 $F$-代数。]

#rem("7.3.2")[更准确地说，我们定义的是左半单的概念；同样也可以定义右半单。下文将看到，这两个概念是相同的。]

#ex("7.3.3")[$B=F$ 时，简单 $F$-模是一维向量空间；由于 $F$ 是简单的，这就是全部简单 $F$-模。每个 $F$-向量空间都有一组基，因此是若干一维子空间的直和；所以每个 $F$-模都是半单的。]

#ex("7.3.4")[有限维交换 $F$-代数 $B$ 是半单的，当且仅当 $B$ 是若干 $F$ 的域扩张的乘积，即 $B tilde.eq K_1 times dots.h.c K_r$，其中每个 $K_i supset.eq F$ 都是有限域扩张。]

#lem("7.3.5")[以下结论成立。

(a) $B$-模 $V$ 是半单的，当且仅当它是简单 $B$-模之和。

(b) 半单 $B$-模的子模或商模仍是半单的。

(c) 若 $B$ 是半单 $F$-代数，则每个 $B$-模都是半单的。]

*证明.* 对于 (a)，设 $V= sum_i V_i$，其中 $V_i$ 是简单 $B$-模。由于 $V$ 有限维，我们可以将其改写为不可删去的有限和；又因为每个 $V_i$ 都是简单的，任意两个不同直和项的交都是 ${0}$，故该和是直和。

对于 (b)，设 $W subset.eq V$ 是半单 $B$-模 $V$ 的子模。$W$ 中每个非零元素 $x$ 都包含在 $W$ 的一个简单 $B$-子模中，这由极小性可得；因此 $W=sum_i W_i$，其中 $W_i$ 是简单 $B$-模。对子模应用 (a)，即得结论。对于商模，设 $phi:V arrow.r Z$ 是满射 $B$-模同态。将 $V$ 写成简单 $B$-模的直和 $V=oplus_i W_i$，则 $Z=sum_i phi(W_i)$；每个 $phi(W_i)$ 要么为零，要么是简单 $B$-模，所以 $Z$ 是半单的。

对于 (c)，取一个 $B$-模 $V$。由于 $V$ 作为 $B$-模有限生成，存在某个 $r ge 1$ 使得有满射 $B$-模同态 $B^r arrow.r V$。由于 $B^r$ 是半单的，由 (b) 可知 $V$ 也是半单的。□

#rem("7.3.6")[用半单模进行线性代数，与在域上进行线性代数非常相似。我们已经看到，半单模的每个子模和商模仍然半单。此外，任何以半单模 $V$ 为定义域的模同态 $V arrow.r W$ 都分裂，并且半单模的每个子模都是直和项。在其他环上这些性质失效的程度，涉及投射模的结构；我们将在第 20 章讨论这一问题。]

#lem("7.3.7")[若 $B$ 是简单 $F$-代数，则 $B$ 是半单 $F$-代数。]

*证明.* 设 $I subset.eq B$ 是一个极小非零左理想；由引理 7.2.17，它在同构意义下是唯一的简单左 $B$-模。对所有 $alpha in B$，左理想 $I alpha$ 都是 $I$ 的同态像，所以由舒尔引理，$I alpha={0}$ 或 $I alpha$ 是简单的。令 $A:=sum_(alpha in B) I alpha$。则 $A$ 是 $B$ 的非零双边理想；由于 $B$ 是简单的，我们得到 $A=B$。因此 $B$ 是简单 $B$-模之和，结论由引理 7.3.5(a) 得出。□

#cor("7.3.8")[$F$-代数的有限个简单代数的直积是半单 $F$-代数。]

*证明.* 若 $B tilde.eq B_1 times dots.h.c B_r$，且每个 $B_i$ 都是简单的，则由引理 7.3.7，每个 $B_i$ 都是半单的，因此 $B_i=oplus_j I_(i j)$，其中 $I_(i j)$ 是简单 $B_i$-模。每个 $I_(i j)$ 都有自然的 $B$-模结构（将作用扩张为零）；在这一结构下它仍然是简单模，并且 $B=oplus_(i,j) I_(i j)$ 是半单的。□

推论 7.3.8 的逆命题也成立；它将在推论 7.3.14 中证明，而后者是韦德伯恩–阿廷定理的推论。

与 7.2.16 类似，我们有如下推论。

#cor("7.3.9")[设 $B$ 是简单 $F$-代数，$V$ 是左 $B$-模。则对某个 $n ge 1$，有 $V tilde.eq I^(oplus n)$，其中 $I$ 是简单左 $B$-模。特别地，两个左 $B$-模 $V_1,V_2$ 同构，当且仅当 $dim_F V_1=dim_F V_2$。]

*证明.* 由于 $B$ 是简单的，由引理 7.3.7，$B$ 是半单的；由引理 7.3.5，$V$ 也是半单的。但由引理 7.2.17，简单左 $B$-模 $I$ 在同构意义下唯一，结论随即得出。□

换句话说，这个推论说明，若 $B$ 是简单的，则每个左 $B$-模 $V$ 都是 $B$ 上的自由模，因而有一组左基；若将左 $B$-模 $V$ 的秩定义为这组基的势（即推论 7.3.9 中满足 $V tilde.eq I^(oplus n)$ 的整数 $n$），那么两个这样的模同构，当且仅当它们有相同的秩。

现在我们来到了本章的主要结果之一。

#thm("7.3.10", title: [韦德伯恩–阿廷])[设 $B$ 是有限维 $F$-代数。则 $B$ 是半单的，当且仅当存在整数 $n_1,dots,n_r$ 和除代数 $D_1,dots,D_r$，使得
$
B tilde.eq M_(n_1)(D_1) times dots.h.c M_(n_r)(D_r).
$
这样的分解在对整数 $n_1,dots,n_r$ 作置换，并对除环 $D_1,dots,D_r$ 作同构的意义下是唯一的。]

*证明.* 若 $B tilde.eq p r o d_i M_(n_i)(D_i)$，则由例 7.2.9，每个因子 $M_(n_i)(D_i)$ 都是简单 $F$-代数；因此由推论 7.3.8，$B$ 是半单的。

现在设 $B$ 是半单的。则作为左 $B$-模，可以将 $B$ 写成简单 $B$-模的直和，并按同构类型分组：
$
B tilde.eq I_1^(oplus n_1) oplus dots.h.c I_r^(oplus n_r).
$
由 7.2.14，$op("End")_B(B) tilde.eq B^(op)$。由舒尔引理，
$
op("End")_B(B) tilde.eq p r o d_i op("End")_B(I_i^(oplus n_i));
$

由式 (7.2.16)，
$op("End")_B(B) ≃ M_(n_1)(D_1) times dots.h.c times M_(n_r)(D_r)$，
其中 $D_i = op("End")_B(I_i)$ 是除环。因此
$B ≃ op("End")_B(B)^"op" ≃ M_(n_1)(D_1^"op") times dots.h.c times M_(n_r)(D_r^"op")$。
唯一性断言于是显然。$square$

#rem("7.3.11")[定理 7.3.10 的上述表述最初由 Wedderburn [Wed08] 证明，因此有时称为 Wedderburn 定理。不过，这一术语也可能指 Wedderburn 关于有限除环必为域的定理；而 Artin 将定理 7.3.10 推广到了左理想满足升链条件与降链条件的环 [Art26]。我们遵循通常的约定，将定理 7.3.10 称为 Wedderburn–Artin 定理。]

#cor("7.3.12")[设 $B$ 是一个单的 $F$-代数。那么存在唯一的 $n in bb(Z)_(ge 1)$，以及在同构意义下唯一的除代数 $D$，使得
$B ≃ M_n(D)$。]

#ex("7.3.13")[设 $B$ 是一个除 $F$-代数。则 $V = B$ 是一个单的 $B$-模，并且在推论 7.3.12 中有 $D = op("End")_B(B) = B^"op"$；Wedderburn–Artin 同构正是
$B ≃ M_1((B^"op")^"op")$。]

#cor("7.3.14")[$F$-代数 $B$ 是半单的，当且仅当 $B$ 是单的 $F$-代数的直积。]

*证明.* 由 Wedderburn–Artin 定理立即得到，因为每个因子 $M_(n_i)(D_i)$ 都是单的。$square$

== 7.4　雅各布森根

现在我们考虑一个用于判定 $F$-代数半单性的重要准则。设 $B$ 是一个有限维 $F$-代数。

#defn("7.4.1")[$B$ 的雅各布森根 $op("rad") B$ 定义为 $B$ 的所有极大左理想的交。]

我们将在推论 7.4.6 中看到，这一定义具有左右对称性。在此之前，我们先在下面的引理中立即看出雅各布森根的重要性。

#lem("7.4.2")[$B$ 是半单的，当且仅当 $op("rad") B = {0}$。]

*证明.* 首先，设 $B$ 是半单的。则作为左 $B$-模，$B$ 同构于 $B$ 的单左理想的直和。假设 $op("rad") B ≠ {0}$；那么 $op("rad") B$ 包含一个极小的、因而是单的非零左理想 $I subset.eq B$。于是对于某个 $B$-子模 $I'$，有 $B = I plus I'$，并且 $B/I' ≃ I$，所以 $I'$ 是一个极大左理想。因此 $op("rad") B subset.eq I'$，但这意味着 $op("rad") B sect I = {0}$，矛盾。

反过来，设 $op("rad") B = {0}$。假设 $B$ 不是半单的。令 $I_1$ 是 $B$ 的一个极小左理想。由于 $I_1 ≠ {0} = op("rad") B$，存在一个不包含 $I_1$ 的极大左理想 $J_1$，所以 $I_1 sect J_1 = {0}$ 且 $B = I_1 plus J_1$。由于 $B$ 不是半单的，$J_1 ≠ {0}$，于是存在一个极小左理想 $I_2$，满足 $I_2 p r o p e r.subset J_1 subset.eq B$。如此继续，我们得到一个严格下降链
$J_1 supset J_2 supset ...$，
这产生矛盾。$square$

#cor("7.4.3")[$B/op("rad") B$ 是半单的。]

*证明.* 令 $J = op("rad") B$。在自然映射 $B arrow.r B/J$ 下，$B/op("rad") B$ 的所有极大左理想的交对应于包含 $J$ 的 $B$ 的所有极大左理想的交；但 $op("rad") B$ 正是这些理想的交，因此
$op("rad")(B/J) = {0}$，由引理 7.4.2，$B/J$ 是半单的。$square$

现在我们从几个方面刻画雅各布森根。

*7.4.4.* 对于一个左 $B$-模 $V$，定义它的湮灭子为
$ann_V := {alpha in B : alpha V = 0}$。

每个湮灭子 $ann(V)$ 都是 $B$ 的双边理想：如果 $alpha in ann(V)$ 且 $beta in B$，那么
$alpha beta V subset.eq alpha V = {0}$，
所以 $alpha beta in ann(V)$。

#lem("7.4.5")[雅各布森根等于所有单左 $B$-模的湮灭子的交；也就是说，
$op("rad") B = sect_V ann_V$，
其中交遍历所有单左 $B$-模。此外，如果 $alpha in op("rad") B$，那么 $1 - alpha in B^times$。]

*证明.* 我们先证明包含关系 $supset.eq$。令 $alpha in sect_V ann_V$，并令 $I$ 是一个极大左理想。则 $V = B/I$ 是一个单左 $B$-模，所以 $alpha in ann(B/I)$，从而 $alpha B subset.eq I$，且 $alpha in I$。

包含关系 $subset.eq$ 的证明需要多做一些工作。令 $alpha in op("rad") B$，并令 $V$ 是一个单左 $B$-模。为导出矛盾，假设存在 $x in V$ 使得 $alpha x ≠ 0$。如引理 7.2.7 中那样，$V = B(alpha x)$，所以对于某个 $beta in B$ 有 $x = beta alpha x$，并且
$(1 - beta alpha)x = 0$。
令 $I$ 是一个包含 $1 - beta alpha$ 的极大左理想。由于 $alpha in op("rad") B$，我们有 $alpha in I$，于是
$1 = (1 - beta alpha) + beta alpha in I$，
矛盾。因此 $alpha V = {0}$，且 $alpha in ann_V$。

最后一个断言的证明与上一段类似（习题 7.10）。$square$

#cor("7.4.6")[$B$ 的雅各布森根 $op("rad") B$ 是 $B$ 的双边理想。]

*证明.* 将 7.4.4 与引理 7.4.5 结合即可得到该断言：$op("rad") B$ 是双边理想的交，因而自身也是双边理想。$square$

#ex("7.4.7")[如果 $B$ 是交换的（仍为有限维 $F$-代数），那么
$op("rad") B = sqrt((0))$
是 $B$ 的幂零根基，即 $B$ 的所有幂零元素组成的集合。]

$J subset.eq B$ 是幂零的，当且仅当对于某个 $n ge 1$ 有 $J^n = {0}$，也就是说，$J$ 中任意 $n$ 个元素的乘积都为零。幂零理想中的每个元素自身都是幂零的。

#lem("7.4.8")[$J = op("rad") B$ 包含每个幂零双边理想，并且 $J$ 自身是幂零的。]

*证明.* 如果 $I subset.eq B$ 是幂零双边理想，那么 $I + J$ 是 $B/J$ 的幂零双边理想；但由推论 7.4.3，$op("rad")(B/J) = {0}$，所以 $B/J$ 是单代数的直积（推论 7.3.14），因而没有非零幂零双边理想。因此
$I subset.eq I + J subset.eq J$。

现在证明 $J$ 是幂零的。考虑下降链
$B supset.eq J supset.eq J^2 supset.eq ...$。
存在 $n in bb(Z)_(ge 1)$ 使得 $J^n = J^(2n)$。我们断言 $J^n = {0}$。为导出矛盾，假设 $I subset.eq J^n$ 是一个极小左理想，并且 $J^n I ≠ {0}$。令 $alpha in I$ 使得 $J^n alpha ≠ {0}$；由极小性，$J^n alpha = I$，所以对于某个 $eta in J^n$ 有 $alpha = eta alpha$，从而
$(1 - eta)alpha = 0$。
但 $eta in J^n subset.eq J = op("rad") B$。由引理 7.4.5，$1 - eta in B^times$ 是一个单位，因此 $alpha = 0$，矛盾。$square$

#ex("7.4.9")[假设 $B$ 具有标准对合。那么由引理 7.4.8 以及 $B$ 的次数为 $2$ 这一事实，我们得到
$op("rad") B subset.eq {epsilon in B : epsilon^2 = 0}$。
如果 $op("char") F ≠ 2$，并且我们如 4.3.9 中对二次型 $op("nrd")$ 所定义的那样定义 $op("rad")(op("nrd"))$，那么
$op("rad")(op("nrd")) = op("rad") B$
（习题 7.21）。]

#cor("7.4.10")[$B$ 的雅各布森根 $op("rad") B$ 等于 $B$ 的所有极大右理想的交。]

*证明.* 引理 7.4.8 给出了雅各布森根的一个左右对称刻画，因此
$op("rad") B = op("rad") B^"op"$。
单左 $B$-模与单右 $B^"op"$-模之间存在一个双射，结论随之得到。$square$

== 7.5　中心单代数

关于中心单代数（尤其是除代数）的更多内容，参见例如 Saltman [Sal99] 或 Draxl [Dra83]。

回忆式 (2.1.1)，$B$ 的中心定义为
$Z(B) := {alpha in B : alpha beta = beta alpha " 对所有 " alpha in B}$。

#rem("7.5.1")[$F$-代数 $B$ 是一个中心 $Z(B)$-代数，只要 $Z(B)$ 是一个域。（在更一般的代数定义下，每个代数都是其中心上的代数。）]

#ex("7.5.2")[单 $F$-代数 $B$ 的中心 $Z(B)$ 是一个域，因为它是单交换 $F$-代数。利用推论 7.3.12 以及
$Z(M_n(D)) = Z(D)$
（习题 7.5）也可得到同样的结论。]

中心单代数的范畴在张量积下封闭，具体如下。

#prop("7.5.3")[设 $A,B$ 是 $F$-代数，并假设 $B$ 是中心的。

(a) $A otimes_F B$ 的中心是映射 $Z(A) arrow.r A otimes_F B$ 在 $z mapsto z otimes 1$ 下的像。

(b) 假设 $A,B$ 都是单的。那么 $A otimes_F B$ 是单的。]

*证明.* 首先证明 (a) 中的中心性。设
$gamma = sum_i alpha_i otimes beta_i in Z(A otimes B)$
（有限和）。通过重写张量，不妨设 $alpha_i$ 在 $F$ 上线性无关。根据张量积的性质，表示
$gamma = sum_i alpha_i otimes beta_i$
中的元素 $beta_i in B$ 是唯一的。但对于所有 $beta in B$，有
$ (1 otimes beta) sum_i alpha_i otimes beta_i
 = sum_i alpha_i otimes beta beta_i
 = sum_i alpha_i otimes beta_i beta
 = sum_i alpha_i otimes beta_i (1 otimes beta)$，
所以对每个 $i$ 都有 $beta beta_i = beta_i beta$；于是
$beta_i = b_i in Z(B) = F$。因此
$gamma = sum_i alpha_i otimes b_i
= sum_i alpha_i b_i otimes 1$。
由于对于所有 $alpha in A$，$alpha otimes 1$ 也与 $gamma$ 交换，所以
$sum_i alpha_i b_i in Z(A)$。因此 $gamma in Z(A) otimes_F 1 = Z(A)$。

接下来证明 (b) 中的单性。令 $I$ 是 $A otimes B$ 的一个非平凡双边理想，并令
$gamma = sum_(i=1)^m alpha_i otimes beta_i in I setminus {0}$。
不妨设 $beta_1 ≠ 0$。由于 $B$ 是单的，$B beta_1 B = B$；用 $B subset.eq A otimes B$ 中的元素从左、右乘以 $gamma$，不妨进一步设 $beta_1 = 1$。令 $gamma in I setminus {0}$ 是关于 $m$ 极小的这样的元素；于是特别地，$beta_i$ 在 $F$ 上线性无关。现在对每个 $beta in B$，
$ (1 otimes beta)gamma - gamma(1 otimes beta)
 = sum_(i=2)^m alpha_i otimes (beta beta_i - beta_i beta) in I$。
但由 $m$ 的极小性，右端为零，所以对所有 $i$ 都有 $beta beta_i = beta_i beta$。因此对于所有 $i$，
$beta_i in Z(B) = F$，
如上所述，$gamma = alpha otimes 1$，其中 $0 ≠ alpha in A$。但是
$I supset.eq (A otimes 1)(alpha otimes 1)(A otimes 1)
 = (A alpha A) otimes 1
 = A otimes 1$，
因为 $A$ 是单的。因此
$I supset.eq (A otimes 1)(1 otimes B) = A otimes B$，
从而 $I = A otimes B$，且 $A otimes B$ 是单的。$square$

#lem("7.5.4")[如果 $B$ 是 $F$ 上的有限维代数，那么 $B$ 是中心单 $F$-代数，当且仅当映射
$phi: B otimes_F B^"op" arrow.r op("End")_F(B)$
$sum_i alpha_i otimes beta_i mapsto (mu mapsto sum_i alpha_i mu beta_i)$
是一个同构。]

*证明.* 先证明蕴含关系 $arrow.r$。如同 7.2.14 中那样，$phi$ 是一个非零 $F$-代数同态。由命题 7.5.3，$B otimes_F B^"op"$ 是单的，所以 $phi$ 是单射。由于
$dim_F(B otimes_F B^"op") = dim_F op("End")_F(B) = (dim_F B)^2$，
$phi$ 是同构。

现在证明反向蕴含 $arrow.l$；假设 $phi$ 是同构。如果 $I$ 是 $B$ 的一个理想，那么
$phi(I otimes B^"op") subset.eq op("End")_F(B)$
是一个理想；但 $op("End")_F(B)$ 是 $F$ 上的单代数，因此 $I$ 是平凡的。又若 $alpha in Z(B)$，则
$phi(alpha otimes 1) in Z(op("End")_F(B)) = F$，
所以 $alpha in F$。$square$

*7.5.5.* 在域上的中心单代数中，四元数代数有一种格外优美的表示，因为其二次范数形式可以写成标准形式（事实上，在特征不为 $2$ 时可以对角化）。更一般地，我们可以考察具有类似优美表示的代数，如下所述。

设 $F$ 为域，$K supset F$ 为 $F$ 的一个循环扩张，次数为 $n = [K : F]$；设 $sigma in op("Gal")(K | F)$ 为生成元，并取 $b in F^times$。例如，若 $F$ 含有一个本原 $n$ 次单位根 $zeta in F^times$，且 $a in F^times setminus F^(times n)$，则可取 $K = F(sqrt(n)(a))$，并令 $sigma(sqrt(n)(a)) = zeta sqrt(n)(a)$。我们将循环代数 $(K, sigma, b | F)$ 定义为左 $K$-向量空间
$K oplus K j oplus dots oplus K j^(n-1)$，
其基为 $1, j, dots, j^(n-1)$，乘法满足 $j^n = b$，且对 $alpha in K$ 有 $j alpha = sigma(alpha)j$。循环代数的定义推广了 6.1.5 中的定义；在那里，生成元 $sigma$ 只有一种选择。循环代数是 $F$ 上维数为 $n^2$ 的中心单代数，而且 $(K, sigma, b | K) tilde.eq M_n(K)$。（见习题 7.12。）更一般地，我们可以放宽 $G$ 为循环群的条件：对任意有限伽罗瓦扩张，都有类似的构造，由此得到一种称为交叉积代数的中心单代数（并给出第二上同调群的一种解释）；见 Reiner [Rei2003, §29–30]。循环代数与交叉积代数和一般中心单代数之间存在若干重要的开放问题 [ABGV2006]。

类域论主定理的一个推论是：若 $F$ 为整体域，则 $F$ 上每个（有限维）中心单代数都同构于一个循环代数。

#rem("7.5.6")[中心单代数与布劳尔群的理论可以推广到交换环（甚至概形）上；这便成为阿祖玛代数理论：见 Saltman [Sal99, §2]。]

== 7.6　四元数代数

铺垫既已完成，现在我们准备证明四元数代数的以下最终刻画。

#prop("7.6.1")[设 $B$ 为一个 $F$-代数。以下条件等价：

(i) $B$ 是四元数代数；

(ii) $B$ 是中心单 $F$-代数，且 $dim_F B = 4$；

(iii) $B$ 是中心半单 $F$-代数，且 $dim_F B = 4$；以及

(iv) $B otimes_F F_(a l) tilde.eq M_2(F_(a l))$，其中 $F_(a l)$ 是 $F$ 的一个代数闭包。]

*证明.* 首先证明 (i) $arrow.r$ (ii)：若 $B$ 是四元数代数，则 $B$ 是中心单代数（7.2.11）。

等价性 (ii) $arrow$ (iii) 由韦德伯恩–阿廷定理得出：
$1 = dim Z(B) = sum_(i=1)^r dim_F Z(D_i) ge r$，
因此 $r = 1$。

接下来证明 (ii) $arrow.r$ (iv)。若 $B$ 是中心单代数，则由命题 7.5.3，$B otimes_F F_(a l)$ 是中心单 $F_(a l)$-代数。但根据习题 2.9，唯一的除 $F_(a l)$-代数就是 $F_(a l)$；于是由韦德伯恩–阿廷定理，$B otimes_F F_(a l) tilde.eq M_n(F_(a l))$；由维数可知 $n = 2$。

最后证明 (iv) $arrow.r$ (i)。设 $B otimes_F F_(a l) tilde.eq M_2(F_(a l))$。由例 7.2.10，$B$ 是单代数，且 $dim_F B = 4$。由韦德伯恩–阿廷定理（推论 7.3.12），$B tilde.eq M_n(D)$，其中 $n in bb(Z)_(ge 1)$，而 $D$ 是除环。由于 $4 = dim_F B = n^2 dim_F D$，故 $n = 2$ 且 $B tilde.eq M_2(F)$，或 $n = 1$ 且 $B$ 是除环。

在后一种情形中，只要证明 $B$ 的次数为 $2$，结论便由定理 3.5.1（若 $char F = 2$，则还需定理 6.2.8）得出。但对任意 $alpha in B$，在 $B otimes_F F_(a l) tilde.eq M_2(F_(a l))$ 中，$alpha$ 满足一个二次特征多项式，因此 $1, alpha, alpha^2$ 在 $F_(a l)$ 上线性相关，故由线性代数也在 $F$ 上线性相关。　□

受该结果证明的启发，我们重新考察并证明四元数代数的分裂判别准则。

#prop("7.6.2")[设 $B$ 为 $F$ 上的四元数代数。以下条件等价：

(i) $B tilde.eq M_2(F)$；

(ii) $B$ 不是除环；

(iii) 存在 $0 ne epsilon in B$ 使得 $epsilon^2 = 0$；

(iv) $B$ 有一个非平凡左理想 $I subset.eq B$。]

*证明.* 等价性 (i) $arrow$ (ii) 由韦德伯恩–阿廷定理得出（亦见主定理 5.4.4 和定理 6.4.11）。蕴含关系 (i) $arrow.r$ (iii) $arrow.r$ (ii) 及 (i) $arrow.r$ (iv) $arrow.r$ (ii) 均显然。　□

*7.6.3.* 我们在引理 7.2.17 中证明过，单代数 $B$ 有唯一的简单左 $B$-模 $I$（在同构意义下），它由一个极小非零左理想得到。若 $B$ 是四元数代数，则利用上面的命题，可以直接确定这个简单模 $I$。若 $B$ 是除环，则必有 $I = B$。否则，$B tilde.eq M_2(F)$，于是 $I tilde.eq F^2$，并且由左矩阵乘法给出的映射 $B arrow.r op("End")_F(I)$ 是同构。

== 7.7　斯科伦–诺特定理

本章最后介绍一个基本结果，它刻画了单代数的自同构，并且还有更多用途。

#thm("7.7.1", title: [斯科伦–诺特定理])[设 $A, B$ 为单 $F$-代数，并假设 $B$ 是中心代数。设 $f, g: A arrow.r B$ 为同态。则存在 $beta in B^times$，使得对所有 $alpha in A$，
$f(alpha) = beta^(-1) g(alpha) beta$。]

*证明.* 由推论 7.3.12，$B tilde.eq op("End")_D(V) tilde.eq M_n(D^(op))$，其中 $V$ 是简单 $B$-模，且 $D = op("End")_B(V)$ 是中心 $F$-代数。映射 $f, g$ 分别赋予 $V$ 两种 $A$-模结构。由于 $B tilde.eq op("End")_D(V)$，$A$-模结构与 $D$-模结构相交换。因此，通过 $f$ 和 $g$，$V$ 有两种 $A otimes_F D$-模结构。

由于 $D$ 在 $F$ 上是中心代数，由命题 7.5.3，$A otimes_F D$ 是单 $F$-代数。由推论 7.3.9 及维数计算，$V$ 上这两种 $A otimes_F D$-模结构同构。因此，存在一个 $A otimes_F D$-模同构 $beta: V arrow.r V$；也就是说，对所有 $alpha in A$ 和 $x in V$，
$beta(f(alpha)x) = g(alpha)beta(x)$，
并且对所有 $delta in D$，
$beta(delta x) = delta beta(x)$。
于是 $beta in op("End")_D(V) tilde.eq B$，从而对所有 $alpha in A$，有 $beta f(alpha) beta^(-1) = g(alpha)$，如所求。　□

以下推论是斯科伦–诺特定理的直接推论（特殊情形）。

#cor("7.7.2")[设 $A_1, A_2$ 是中心单 $F$-代数 $B$ 的单 $F$-子代数，且 $phi: A_1 arrow.r A_2$ 是 $F$-代数同构，则 $phi$ 由 $B$ 的一个内自同构诱导。]

*证明.* 令 $iota_i: A_i arrow.r B$ 为自然包含映射，并对 $f := iota_1$ 和 $g := iota_2 compose phi$ 应用主定理 7.7.1。于是存在 $beta in B^times$，使得对所有 $alpha in A_1$，
$iota_1(alpha) = alpha = beta^(-1)iota_2(phi(alpha))beta$，
或等价地，$phi(alpha) = beta alpha beta^(-1)$，如所求。　□

#cor("7.7.3")[设 $B$ 是中心单 $F$-代数，且 $alpha_1, alpha_2 in B^times$。则 $alpha_1, alpha_2$ 在 $F$ 上有相同的不可约最小多项式，当且仅当存在 $beta in B^times$ 使得 $alpha_2 = beta^(-1)alpha_1 beta$。]

*证明.* 蕴含关系 (箭头.l) 显然。反过来，设 (箭头.r) 成立，令 $A_i := F[alpha_i] tilde.eq F[x]/(f_i(x))$，其中 $f_i(x) in F[x]$ 是最小多项式。由于这些多项式不可约，$A_i$ 是域，因而是单代数，所以由推论 7.7.2 得出结论。　□

#cor("7.7.4")[中心单代数 $B$ 的 $F$-代数自同构群为
$op("Aut")(B) tilde.eq B^times/F^times$。]

*证明.* 在主定理 7.7.1 中取 $A = B$，可知 $B$ 的每个 $F$-代数自同构都是内自同构；而内自同构是平凡的，当且仅当它由中心 $F^times$ 中的元素共轭得到。　□

#ex("7.7.5")[由推论 7.7.4，存在群的典范同构
$op("Aut")(M_n(F)) tilde.eq op("GL")_n(F)/F^times = op("PGL")_n(F)$。]

作为最后一个应用，我们将主定理 5.4.4 中的分裂判别准则 (i) $arrow$ (vi) 推广，用来判别四元数代数的同构类。

#cor("7.7.6")[设 $K supset.eq F$ 是可分二次 $F$-代数，且 $b, b' in F^times$。则
$(K, b | F) tilde.eq (K, b' | F) quad arrow quad b/b' in Nm_(K|F)(K^times)$。]

取 $b' = 1$，便得到前面的分裂判别准则。

*证明.* 对于蕴含关系 (箭头.l)，若 $b/b' = Nm_(K|F)(alpha)$，其中 $alpha in K^times$，则将 $j mapsto alpha j'$ 定义在左 $K$-向量空间上的映射，给出一个同构。

对于蕴含关系 (箭头.r)，设 $phi: (K, b | F) arrow.r B' := (K, b' | F)$ 是一个 $F$-代数同构。若 $K tilde.eq F times F$ 不是域，则 $Nm_(K|F)(K^times) = F^times$，结论成立。因此设 $K$ 是域。此时 $phi(K) subset.eq B'$，且它作为 $F$-代数与 $K$ 同构，但未必是 $B'$ 中指定的那个 $K$；然而，根据斯科伦–诺特定理，我们可以将 $phi$ 与一个自同构复合，使其将 $phi(K)$ 映到指定的 $K$。因此可以假设 $phi$ 是 $K$-线性映射（将这些代数视为左 $K$-向量空间）。令 $phi(j) = alpha + beta j'$，其中 $alpha, beta in K$。则
${0} = op("trd")(K j) = op("trd")(phi(K j)) = op("trd")(K phi(j)) = op("trd")(K alpha)$，
所以由于 $K$ 可分，$alpha = 0$。因此，
$-b = op("nrd")(j) = op("nrd")(phi(j)) = -Nm_(K|F)(beta)b'$，
故 $b/b' = Nm_(K|F)(beta)$，如所求。　□

本节余下部分将证明斯科伦–诺特定理的一个重要推论，它将子代数的中心化子与维数联系起来。

#defn("7.7.7")[设 $A$ 是 $B$ 的一个 $F$-子代数。令
$C_B(A) := {beta in B : alpha beta = beta alpha " 对所有 " alpha in A}$
为 $A$ 在 $B$ 中的中心化子。]

中心化子 $C_B(A)$ 是 $B$ 的一个 $F$-子代数。

#prop("7.7.8")[设 $B$ 是中心单 $F$-代数，且 $A subset.eq B$ 是单 $F$-子代数。则有以下结论：

(a) $C_B(A)$ 是单 $F$-代数。

(b) $dim_F B = dim_F A dot dim_F C_B(A)$。

(c) $C_B(C_B(A)) = A$。

这个命题的 (c) 部分称为双中心化子性质。]

*证明.* 首先证明 (a)。我们将中心化子解释为某类自同态所构成的对象。$B$ 是左 $A otimes B^(op)$-模，其作用为：对 $alpha otimes beta in A otimes B^(op)$ 和 $mu in B$，
$(alpha otimes beta) dot mu = alpha mu beta$。
我们断言
#eqn("7.7.9")[$C_B(A) = op("End")_(A otimes B^(op))(B)$]

任意 $phi in op("End")_(A otimes B^(op))(B)$ 都是由 $B$ 中某个元素的左乘给出的：若 $gamma = phi(1)$，则由 $1 otimes B^(op)$-线性可得 $phi(mu) = phi(1)mu = gamma mu$。现在，
$gamma alpha = phi(alpha) = alpha phi(1) = alpha gamma$。

这表明，乘以 $gamma$ 的运算是 $A tensor 1$-线性的，当且仅当 $gamma in C_B(A)$，从而证明了式 (7.7.9)。

由命题 7.5.3，代数 $A tensor B^op$ 是单的。由韦德伯恩–阿廷定理，$A tensor B^op tilde.eq M_n(D)$，其中 $n ge 1$，且 $D$ 是除 $F$-代数。由于 $M_n(D)$ 是单的，它唯一的单左 $D$-模是 $V = D^n$，并且
$ End_(M_n(D))(V) tilde.eq D^op 。$
特别地，作为 $A tensor B^op$-模，有 $B tilde.eq V^r$，其中 $r ge 1$。因此
$
C_B(A) = End_(A tensor B^op)(B)
tilde.eq End_(M_n(D))(V^r)
tilde.eq M_r(End_(M_n(D))(V))
tilde.eq M_r(D^op).
$
所以 $C_B(A)$ 是单的。

对于 (b)，
$
dim_F C_B(A) = dim_F M_r(D^op) = r^2 dim_F D,
$
并且
$
dim_F(A tensor B^op) = dim_F A dot dim_F B = n^2 dim_F D,
$
最后
$
dim_F B = dim_F V^r = r dim_F D^n = r n dim_F D.
$
将这些等式放在一起，得到
$
dim_F A dot dim_F C_B(A) = r n dim_F D = dim_F B.
$

最后，(c) 由 (a) 和 (b) 得出：
$
dim_F B
= dim_F C_B(A) dot dim_F C_B(C_B(A))
= dim_F A dot dim_F C_B(A),
$
所以 $dim_F A = dim_F C_B(C_B(A))$。又有 $A subset.eq C_B(C_B(A))$，因此二者相等。□

#ex("7.7.10")[我们总有两个极端情形 $A = F$ 和 $A = B$；相应地，$C_B(F) = B$，而 $C_B(B) = F$。]

我们注意到命题 7.7.8 的下述推论在结构上至关重要。

#cor("7.7.11")[设 $B$ 是中心单 $F$-代数，且 $K$ 是一个极大子域。则
$ [B : F] = [K : F]^2 。$]

*证明.* 若 $K$ 是极大的，则 $C_B(K) = K$，因而
$ [B : F] = [K : F]^2 。$□

推论 7.7.11 推广了四元数代数中相对容易得出的结论：四元数代数的极大子域都是二次的。现在回到四元数代数，我们以关于二次域嵌入四元数代数的上述结果的一个漂亮的推论集合结束本节。

*7.7.12.* 设 $B$ 是 $F$ 上的四元数代数，且 $K subset.eq B$ 是一个二次可分 $F$-子代数。则 $K$ 到 $B$ 的所有嵌入的集合自然地与 $K^times backslash B^times$ 识别如下。

由斯科伦–诺特定理（推论 7.1.5；当 $K tilde.eq F times F$ 时见习题 7.11），若 $phi: K arrow.r B$ 是另一个嵌入，则存在 $beta in B^times$，使得对所有 $alpha in K$，
$
phi(alpha) = beta^(-1) alpha beta,
$
反之亦然。这样的共轭嵌入是恒等嵌入，当且仅当 $beta$ 与 $K$ 对易。由推论 4.4.5，以及特征为 2 时的推论 6.4.2，$K^times$ 在 $B^times$ 中的中心化子是 $K^times$。因此，$K$ 到 $B$ 的嵌入集合自然地与 $K^times backslash B^times$ 识别，其中 $K^times$ 通过左作用于其上。

== 7.8　约化迹与约化范数、普适性

在最后一节中，我们在半单代数的背景下考察约化迹与约化范数的概念。

*7.8.1.* 设 $B$ 是 $F$ 上的一个（有限维）中心单代数，并令 $F_s e p$ 表示 $F$ 的可分闭包。由习题 7.24，存在一个 $F$-代数同态
$
phi: B tensor_F F_"sep" tilde.eq M_n(F_"sep")
$
其中 $n ge 1$。由斯科伦–诺特定理（主定理 7.7.1），对于任意另一个同构
$
phi': B tensor_F F_"sep" tilde.eq M_n(F_"sep"),
$
存在 $M in GL_n(F_"sep")$，使得
$
phi'(alpha) = M phi(alpha) M^(-1)"。"
$
所以，$B tensor_F F_"sep"$ 中元素的特征多项式与同构 $phi$ 的选择无关。特别地，由典范嵌入
$
iota: B arrow.r B tensor_F F_"sep", quad alpha mapsto alpha tensor 1,
$
我们把 $alpha in B$ 的约化特征多项式定义为 $(phi iota)(alpha)$ 作为 $F_"sep"[T]$ 中元素的特征多项式；类似地，把 $alpha$ 的约化迹与约化范数分别定义为 $(phi iota)(alpha)$ 的迹与行列式，它们都是 $F_"sep"$ 中的元素。

事实上，约化特征多项式下降到 $F$，如下所述。绝对伽罗瓦群
$
Gal_F := Gal(F_"sep" | F)
$
通过
$
sigma(alpha tensor a) = alpha tensor sigma(a)
$
作用于 $B tensor_F F_"sep" tilde.eq M_n(F_"sep")$，其中 $sigma in Gal_F$、$alpha in B$ 且 $a in F_"sep"$。取 $sigma in Gal_F$。由于
$
sigma(alpha tensor 1) = alpha tensor sigma(1) = alpha tensor 1,
$
所以 $iota(alpha)$ 与 $sigma(iota(alpha))$ 的约化特征多项式相同。通过比较（例如见 Reiner [Rei2003, Theorem 9.3]），若
$
f(alpha; T) = det(T - iota(alpha))
= T^n + a_(n-1) T^(n-1) + dots + a_0
$
是 $iota(alpha)$ 的约化特征多项式，则 $(sigma iota)(alpha)$ 的约化特征多项式为
$
sigma(f)(alpha; T)
= det(T - sigma(iota(alpha)))
= T^n + sigma(a_(n-1)) T^(n-1) + dots + sigma(a_0).
$
由于对所有 $sigma in Gal_F$ 都有
$ f(alpha; T) = sigma(f)(alpha; T) ，$
由伽罗瓦理论基本定理，$f(alpha; T) in F[T]$。因此，约化范数与约化迹也属于 $F$。

另一种论证如下。$B$ 上左乘 $alpha$ 的特征多项式，与 $M_n(F_"sep")$ 上左乘 $(phi iota)(alpha)$ 的特征多项式相同（通过基的扩张）。由习题 3.13，后者是约化特征多项式的 $n$ 次幂。最后，若 $f(T) in F_"sep"[T]$ 且 $f(T)^n in F[T]$，那么实际上 $f(T) in F[T]$：见习题 7.25。

这些定义可以推广到 $F$ 上的一般半单代数；不过，为此给出一种避免进入可分闭包的替代方法是方便的，而且这种方法通过使用普适元素可以在更一般的情形下工作；更多内容见 Garibaldi [Gar2004]。

设 $B$ 是一个（有限维）$F$-代数，令 $n := dim_F B$，并为 $B$ 选取一组基
$
e_1, dots, e_n"。"
$
令 $F(x_1, dots, x_n)$ 是一个超越次数为 $n$ 的纯超越域扩张，并令
$
xi := x_1 e_1 + dots + x_n e_n
in B tensor_F F(x_1, dots, x_n)"。"
$
我们称 $xi$ 为相对于所给基的 $B$ 的普适元素。

#defn("7.8.2")[$B$ 的普适最小多项式（相对于基 $e_1, dots, e_n$）是 $xi$ 在 $F(x_1, dots, x_n)$ 上的最小多项式 $m_B(xi; T)$。

对于
$
alpha = a_1 e_1 + dots + a_n e_n in B
$
（其中 $a_i in F$），将 $m_B(xi; T)$ 中的 $x_i$ 代换为 $a_i$ 所得到的多项式，称为 $m_B(xi; T)$ 在 $alpha$ 处的特化。]

下面的例子应当能够说明这一概念所起的作用。

#ex("7.8.3")[设 $char F ne 2$，且
$ B = (a,b)_F 。$
在基 $1, i, j, i j$ 下，有
$
xi = t + x i + y j + z i j
$
（以 $t, x, y, z$ 分别代替 $x_1, dots, x_4$）。我们断言，普适最小多项式是
$
m_B(xi; T) = T^2 - 2t T + (t^2 - a x^2 - b y^2 + a b z^2)"。"
$

事实上，我们通过考察
$
xi in B tensor_F F(t, x, y, z) = (a,b)_(F(t,x,y,z))
$
来验证 $xi$ 满足 $m_B(xi; xi) = 0$，并计算得到
$
op("trd")(xi) = 2t
$
以及
$
op("nrd")(xi) = t^2 - a x^2 - b y^2 + a b z^2"。"
$
这个多项式是最小的，因为 $xi in (F(t,x,y,z))$ 不满足 $F(t,x,y,z)$ 上次数为 1 的多项式。]

*7.8.4.* 若
$
B tilde.eq B_1 times dots times B_r,
$
则在由各因子 $B_i$ 的基的并集得到的 $B$ 的一组基下，若相应的普适元素为 $xi_i$，则
$
m_B(xi; T)
= m_(B_1)(xi_1; T) dots m_(B_r)(xi_r; T)"。"
$

在下面的证明中，我们采用多重指标记号以简化表达，例如写作
$
F[x] := F[x_1, dots, x_n]"。"
$

#lem("7.8.5")[有
$
m_B(xi; T) in F[x_1, dots, x_n][T]"，"
$
即普适最小多项式的系数属于 $F[x_1, dots, x_n]$。]

*证明.* 对于 (a)，我们考察 $xi$ 在 $B tensor_F F(x)$ 上的左乘映射。在基
$
e_1, dots, e_n
$
下，几乎根据构造即可发现，这个映射的矩阵系数属于 $F[x]$（它是由左乘 $e_i$ 得到的线性形式矩阵）。因此，$xi$ 满足这个矩阵的特征多项式，而该特征多项式是一个系数属于 $F[x]$ 的首一多项式。由于根据最小性，$m_B(xi; T)$ 在 $F(x)$ 上整除此多项式，由高斯引理可得
$
m_B(xi; T) in F[x][T]"。"
$
□

#prop("7.8.6")[对于每个 $alpha in B$，$m_B(xi; T)$ 在 $alpha$ 处的特化与基 $e_1, dots, e_n$ 的选择无关，并且元素 $alpha$ 满足该特化多项式。此外，若 $phi in Aut(B)$ 且 $alpha in B$，则 $alpha$ 与 $phi(alpha)$ 具有相同的特化多项式。]

鉴于命题 7.8.6，我们将 $m_B(xi; T)$ 在 $alpha in B$ 处的特化记为 $m_B(alpha; T)$；由此得到
$
m_B(alpha; alpha) = 0"。"
$

*证明.* 由于 $m_B(xi; xi) = 0$，特化后得到 $m_B(alpha; alpha) = 0$。为证明与基的选择无关，令
$
e'_1, dots, e'_n
$
是另一组 $F$-基，并令 $xi'$ 为相应的普适元素。将 $e_i$ 用基 $e'_i$ 表示，可写成
$
xi = sum_(i=1)^n e l l_i(x) e'_i"，"
$
其中 $e l l_i(x) in F[x]$ 是线性形式；此外，写成
$
alpha = sum_i a'_i e'_i
$
时，有 $e l l_i(a) = a'_i$。

映射 $x_i mapsto e l l_i(x)$ 延拓为 $F[x]$ 的一个 $F$-代数自同构 $phi$（用逆变换重复此构造并复合即可），并且对所有 $c(x) in F[x]$，有
$
phi(c)(a) = c(a')"。"
$
我们令 $phi$ 作用于 $F[x]$ 上的多项式，即作用于其系数。由最小多项式的唯一性，
$
phi(m_B(xi; T)) = m_B(xi'; T)"。"
$
因此逐项考察系数可知，$phi(m_B(xi; T))$ 在 $a$ 处的特化，与 $m_B(xi'; T)$ 在 $a'$ 处的特化相同，命题得证。

第二个断言由同样的论证得到：由 $phi in Aut(B)$，我们有一组新基
$
e'_i := phi(e_i)"，"
$
所以两种特化再次相同。（在 $B$ 是中心单代数的特殊情形下，这个论证取代了斯科伦–诺特定理的使用。）□

#lem("7.8.7")[对于任意域扩张 $K supset.eq F$，有
$
m_(B tensor_F K)(xi; T) = m_K(xi; T)"。"
$]

*证明.* 首先，因为 $B$ 的一组 $F$-基也是 $B tensor_F K$ 的一组 $K$-基，所以 $xi$（作为 $B$ 的普适元素）也同时是 $B tensor_F K$ 的普适元素。由于
$
K(x_1, dots, x_n) subset.eq F(x_1, dots, x_n)"，"
$
由最小性可得
$
m_(B tensor_F K)(xi; T) mid m_B(xi; T)"。"
$

反过来，令
$
F(x)[xi] subset.eq B tensor_F F(x)
$
为由 $xi$ 在 $F(x)$ 上生成的子代数；则
$
F(x)[xi] tilde.eq F(x)[T] / (m_B(xi; T))"。"
$
与 $K$ 作张量积，得到
$
K(x)[xi] tilde.eq K(x)[T] / (m_B(xi; T))"，"
$
其中它是
$
(B tensor_F K) tensor_K K(x)
$
中由 $xi$ 生成的子代数。因此
$
m_B(xi; T) mid m_(B tensor_F K)(xi; T)"，"
$
从而二者相等。□

我们以将这一构造与更熟悉的多项式联系起来作为结束。

#lem("7.8.8")[设 $alpha in B$。则下列陈述成立。

(a) 若 $B = K supset.eq F$ 是一个可分域扩张，则 $m_K(alpha; T)$ 是 $K$ 上左乘 $alpha$ 的特征多项式。

(b) 若 $B$ 是中心单 $F$-代数，则 $m_B(alpha; T)$ 是 $alpha$ 的约化特征多项式。]

*证明.* 对于 (a)，我们回忆（如引理 7.8.5 的证明中所述），$xi$ 满足 $K$ 上左乘的特征多项式，这是一个次数为
$
n = [K : F]
$
的多项式；另一方面，取一个本原元素 $alpha$，我们看到特化后的 $m_K(alpha; T)$ 被 $alpha$ 满足，所以其次数至少为 $n$。因此二者相等，$m_K(alpha; T)$ 就是特征多项式。于是，普适最小多项式就是特征多项式，从而在每次特化下也都如此。

对于 (b)，只需在 $F = F_"al"$ 为代数闭域时证明即可；此时
$
B tilde.eq M_n(F)"。"
$
由命题 7.8.6，我们可以假设 $B = M_n(F)$。由 7.8.1，我们要证明对 $alpha in M_n(F)$，$m_B(alpha; T)$ 是通常的特征多项式。但是，普适元素（在矩阵单位组成的基或任意一组基下）满足其次数为 $n$ 的特征多项式，而一个幂零矩阵（对角线上方紧邻的位置为 $1$）具有最小多项式 $T^n$。因此，如同前一段所述，我们得到所需结论。□

鉴于上述结果，我们可以作出如下定义。

#defn("7.8.9")[设 $B$ 为半单 $F$-代数。对 $alpha in B$，约化特征多项式
$ f(alpha; T) = T^n - c_1 T^(n-1) + dots + (-1)^n c_n in F[T] $
是普遍最小多项式 $m_B(xi; T)$ 的特化；约化迹和约化范数分别是其系数 $c_1$ 和 $c_n$。]

#ex("7.8.10")[对于半单代数 $B tilde.eq B_1 times dots times B_r$，其中每个 $B_i$ 都是中心单代数，我们发现约化特征多项式就是各简单直因子 $B_i$ 上约化特征多项式的乘积；根据韦德伯恩–阿廷定理（主定理 7.3.10）的唯一性结论，这一定义是良定的。]

#prop("7.8.11")[设 $B$ 为半单代数。那么约化迹 $op("trd"): B arrow.r F$ 是 $F$-线性的，并且对所有 $alpha, beta in B$，都有 $op("trd")(alpha beta) = op("trd")(beta alpha)$；约化范数 $op("nrd"): B arrow.r F$ 是乘法的，即 $op("nrd")(alpha beta) = op("nrd")(alpha) op("nrd")(beta)$。]

*证明.* 再次考虑 $V := F(x)[xi] subset.eq B tensor_F F(x)$，即由 $xi$ 生成的子代数；那么 $xi$ 在 $V tilde.eq F(x)[T]/(m_B(xi; T))$ 上通过左乘作用，其特征多项式为 $m_B(xi; T)$。由此可知，在这个表示中，约化迹和约化范数就是通常的迹和行列式，因此特化后即得所述性质。 □

#rem("7.8.12")[也可以将 $B$ 写成简单代数的乘积 $B tilde.eq B_1 times dots times B_r$，从而在半单代数 $B$ 上定义约化特征多项式；详情见 Reiner [Rei2003, §9]。]

== 7.9　可分代数

对于有限维 $F$-代数，简单和半单的概念会随基域 $F$ 改变，因为这些性质在扩张基域后未必仍成立。事实上，设 $K supset.eq F$ 是有限域扩张，则 $K$ 是简单 $F$-代数。此时，$K tensor_F F_"al"$ 只有在 $K = F$ 时才是简单的；而它是半单的，当且仅当 $K tensor_F F_"al" tilde.eq F_"al" times dots times F_"al"$，也就是说，当且仅当 $K$ 可分于 $F$。

因此，我们需要一个在基域扩张下保持不变的概念。更多参考资料见 Drozd–Kirichenko [DK94, §6]、Curtis–Reiner [CR81, §7]、Reiner [Rei2003, §7c] 或 Pierce [Pie82, 第10章]。

#defn("7.9.1")[设 $B$ 为有限维 $F$-代数。若 $B$ 是半单的，且 $Z(B)$ 是可分 $F$-代数，则称 $B$ 为可分 $F$-代数。]

特别地，若 $char F = 0$，则 $F$ 上的可分代数就是半单代数。

*7.9.2.* 对于半单代数 $B tilde.eq M_(n_1)(D_1) times dots times M_(n_r)(D_r)$，由例 7.5.2 可知 $Z(B) tilde.eq Z(D_1) times dots times Z(D_r)$，并且 $B$ 可分，当且仅当对每个 $i = 1, dots, r$，$Z(D_i)$ 都可分。

#lem("7.9.3")[有限维简单 $F$-代数是其中心 $K$ 上的可分代数。]

*证明.* $B$ 的中心是域 $K = Z(B)$，而作为 $K$-代数，中心 $Z(B) = K$ 显然可分于 $K$。（或者使用命题 7.5.3 和下述定理 7.9.4(iii)。） □

这里的可分性概念具有很强的稳健性。

#thm("7.9.4")[设 $B$ 为有限维 $F$-代数。以下条件等价：

(i) $B$ 可分；

(ii) 存在有限可分域扩张 $K$，使得对某些整数 $n_1, dots, n_r ge 1$，有
$ B tensor_F K tilde.eq M_(n_1)(K) times dots times M_(n_r)(K) ；$

(iii) 对任意域扩张 $K supset.eq F$，$K$-代数 $B tensor_F K$ 都是半单的；

(iv) $B$ 是半单的，且双线性形式
$ B times B arrow.r F, quad (alpha, beta) mapsto op("trd")(alpha beta) $
非退化。

此外，若 $char F = 0$，以上条件还等价于：

(v) 双线性形式 $(alpha, beta) mapsto Tr_(B|F)(alpha beta)$ 非退化。]

鉴于定理 7.9.4(iii)，可分 $F$-代数有时也称为绝对半单代数。

*证明.* 首先证明 (i) 推出 (ii)。设 $B_i$ 是 $B$ 的一个简单分量；那么 $Z(B_i)$ 可分于 $F$。取一个包含 $Z(B_i)$ 且能分裂 $B_i$ 的可分域扩张 $K_i supset.eq F$，使得
$ B_i tensor_(Z(B_i)) K_i tilde.eq M_(n_i)(K_i) 。$
令 $K$ 为各域 $K_i$ 的合成域。那么 $K$ 可分，并且
$ B_i tensor_F K tilde.eq M_(n_i)(Z(B_i) tensor_F K) tilde.eq M_(n_i)(K) times dots times M_(n_i)(K) ，$
其中 $M_(n_i)(K)$ 的副本数为 $[Z(B_i) : F]$。

接着证明 (ii) 推出 (iii)。设 $B tensor_F K tilde.eq sum_i M_(n_i)(K)$，并令 $L supset.eq F$ 为域扩张。令 $M = K L$。一方面，
$ B tensor_F M tilde.eq (B tensor_F K) tensor_K M tilde.eq sum_i M_(n_i)(M) ，$
所以 $rad(B tensor_F M) = {0}$；另一方面，
$ B tensor_F M tilde.eq (B tensor_F L) tensor_L M ，$
并且
$ rad(B tensor_F L) subset.eq rad(B tensor_F L) tensor_L M = {0} ，$
故 $B tensor_F L$ 是半单的。

对于 (iii) 推出 (i)，假设 $B$ 不可分，并证明存在 $K supset.eq F$ 使得 $B tensor_F K$ 不是半单的。如果 $B$ 在 $F$ 上不是半单的，取 $F = K$ 即可。否则，$Z(B)$ 作为 $F$-代数不可分，因此 $Z(B)$ 有一个分量是不可分域扩张 $K$。于是 $B tensor_F K$ 的中心中含有一个非零幂零元，该元素生成一个非零幂零理想，所以 $rad(B tensor_F K) ne {0}$，从而 $B tensor_F K$ 不是半单的。

(iii) 推出 (iv) 的理由如下。我们有
$ B tensor_F F_"al" tilde.eq M_(n_1)(F_"al") times dots times M_(n_r)(F_"al") ，$
并且每个矩阵环因子上的约化迹配对都非退化，因此整个配对也非退化。由线性代数可知，$B$ 上的双线性形式非退化。

(iv) 推出 (i) 对任意 $char F$ 都成立：若 $epsilon in rad B$，则 $alpha epsilon in rad B$ 是幂零的，并且对所有 $alpha in B$，都有 $op("trd")(alpha epsilon) = 0$。由非退化性可得 $epsilon = 0$。

最后，当 $char F = 0$ 时，(iv) 与 (v) 等价，因为每个简单因子上的代数迹配对都是约化迹配对的一个标量倍数。 □

== 习题

以下习题中，$F$ 均为一个域。

▷ #exer("7.1")[设 $char F ne 2$。直接计算证明四元数代数 $B = (a, b)_F$ 是简单的，具体如下。

(a) 设 $I$ 是非平凡双边理想，并令 $epsilon = t + x i + y j + z i j in I$。通过考察 $i epsilon - epsilon i$，证明 $t + x i in I$。

(b) 对称地推理并取线性组合，证明 $t in I$，并由此得出 $t = 0$，进而 $x = y = z = 0$。

修改这一论证，证明当 $char F = 2$ 时，代数 $B = (a, b)_F$ 也是简单的。[我们在 7.2.11 中没有区分情况就证明了这些结论。]]

#exer("7.2")[设 $B$ 是 $F$ 上的四元数代数，且 $K subset.eq B$ 是一个交换的 $F$-子代数。证明 $dim_F K le 2$。]

#exer("7.3")[设 $B$ 是一个四元数代数。给出一个显式同构
$ B tensor_F B tilde.eq M_4(F) 。$
[提示：见习题 2.11。]]

▷ #exer("7.4")[设
$ B = {mat(a, b; 0, c) : a, b, c in F} subset.eq M_2(F) ，$
且 $V = F^2$ 是由列向量组成的左 $B$-模。证明 $V$ 作为左 $B$-模是不可分解的，但不是简单模（参见例 7.2.5）。]

▷ #exer("7.5")[本题利用矩阵单位证明矩阵代数中关于双边理想的基本而重要的事实。

(a) 设 $D$ 是除 $F$-代数。证明对所有 $n ge 1$，$M_n(D)$ 是中心为 $Z(D)$ 的简单 $F$-代数。[提示：令 $E_(i j)$ 为在第 $i j$ 个位置上是 $1$、其余位置全为零的矩阵。证明若 $M$ 的第 $i j$ 个元素为 $m_(i j)$，则 $E_(k i) M E_(j l) = m_(i j) E_(k l)$。]

(b) 更一般地，设 $R$ 是一个环（结合且有幺元，但不一定交换）。证明 $Z(M_n(R)) = Z(R)$，并且 $M_n(R)$ 的任意双边理想都具有形式 $M_n(I) subset.eq M_n(R)$，其中 $I$ 是 $R$ 的双边理想。]

#exer("7.6")[设 $F$ 为一个域，$B$ 为简单代数，$I$ 为左 $B$-模，且 $dim_F I = dim_F B$。证明 $I$ 与左 $B$-模 $B$ 同构；也就是说，存在 $alpha in I$ 使得 $I = B alpha$。]

本题中，我们考虑斯科伦–诺特定理的推广。

#exer("7.7")[(a) 设 $B$ 是 $F$ 上的四元数代数，且 $K_1, K_2 subset.eq B$ 是 $F$-子代数（不一定是子域）。设 $phi: K_1 tilde.eq K_2$ 是 $F$-代数同构。证明 $phi$ 可提升为 $B$ 的一个内自同构。[提示：重复推论 7.1.5 的证明。]

(b) 举例说明，若不要求最小多项式不可约，则推论 7.7.3 不成立。特别地，给出 $B$ 中同构的代数 $K_1, K_2$，使得它们不能由 $B$ 的内自同构相互映到。]

#exer("7.8")[设 $B$ 是 $F$ 上的四元数代数，且 $K subset.eq B$ 是可分二次 $F$-子代数。证明存在 $b in F^times$ 使得 $B tilde.eq (K | b)$。[提示：利用斯科伦–诺特定理，将 $K$ 上的标准对合提升。]]

▷ #exer("7.9")[设 $B$ 为有限维 $F$-代数。证明若 $alpha in rad B$，则对所有 $beta in B$，都有 $1 - beta alpha in B^times$。[提示：若 $1 - beta alpha$ 不可左逆，则它属于某个极大左理想；可左逆即可推出可逆。]]

▷ #exer("7.10")[将推论 7.1.5 推广到 $K = F times F$ 的情形如下：证明若 $K_1, K_2 subset.eq B$ 是 $F$-子代数，且 $K_1 tilde.eq F times F$，并且 $phi: K_1 tilde.eq K_2$ 是 $F$-代数同构，那么 $phi$ 可提升为 $B$ 的一个内自同构。]

#exer("7.11")[设 $n in bb(Z)_(ge 2)$，$F$ 是满足 $char F nmid n$ 的域。设 $zeta in F$ 是 $n$ 次本原单位根。令 $a, b in F^times$，并令 $A = (a, b)_(F,zeta)$ 为由元素 $i, j$ 生成的 $F$-代数，满足关系
$ i^n = a, quad j^n = b, quad j i = zeta i j 。$

(a) 证明 $dim_F A = n^2$。

(b) 证明 $A$ 是 $F$ 上的中心单代数。

(c) 令 $K = F[i] tilde.eq F[x]/(x^n - a)$。证明若 $b in Nm_(K|F)(K^times)$，则 $A tilde.eq M_n(F)$。[这类代数称为循环代数，有时也称为幂范数剩余代数。]]

#exer("7.12")[将命题 7.5.3(a) 推广如下。设 $A, B$ 为 $F$-代数，且 $A' subset.eq A$、$B' subset.eq B$ 为 $F$-子代数。证明
$ C_(A tensor B)(A' tensor B') = C_A(A') tensor C_B(B') 。$]

#exer("7.13")[设 $B$ 为有限维 $F$-代数。证明以下条件等价：

(i) $B$ 可分；

(ii) $B$ 是半单的，且中心 $K = Z(B)$ 可分；

(iii) $B tensor_F B^op$ 是半单的。]

#exer("7.14")[设 $G ne {1}$ 是有限群。证明增广理想——即由所有 $g - 1$（$g in G$）生成的双边理想——是非平凡理想，从而 $F[G]$ 不是简单 $F$-代数。]

== 习题

#exer("7.15")[设 $G$ 是有限群，阶 $n = |G|$。证明 $F[G]$ 是可分 $F$-代数，当且仅当 $op("char") F$ 不整除 $n$。[本题称为马施克定理。]

(a) 先考虑 $op("char") F = 0$ 这一特殊但简便的情形。计算迹配对，并由此得出 $F[G]$ 可分。

(b) 若 $op("char") F$ 整除 $n$，证明 $N = sum_(g in G) g$ 是 $F[G]$ 中的幂零中心元，从而 $F[G]$ 不是半单的。

(c) 设 $op("char") F$ 不整除 $n$。令 $B = F[G]$。定义左 $B$-模同态
$
phi: B arrow.r B otimes_F B^op =: B^e,
quad
phi(1) = frac(1,n) sum_(g in G) g otimes g^(-1)
$
并令对所有 $alpha in B$ 有 $phi(alpha) = alpha phi(1)$。令 $B$ 具有如下 $B^e$-代数结构：$(alpha, alpha^op) dot beta mapsto alpha beta alpha^op$。证明 $phi$ 是 $B^e$-模同态，并且结构映射 $psi: B^e arrow.r B$ 满足 $psi compose phi = id_B$。由此得出 $B$ 可分。]

#exer("7.16")[设 $B$ 是 $F$-代数，且 $F^a l$ 是 $F$ 的代数闭包。证明 $B$ 是单代数，当且仅当 $B otimes_F F^a l$ 是单代数。]

#exer("7.17")[设 $D$ 是 $F^a l$ 上的有限维除代数。证明 $D = F^a l$。由此得出，若 $B$ 是 $F^a l$ 上的单代数，则对某个 $n ge 1$ 有 $B tilde.eq M_n(F^a l)$，因而 $B$ 是中心的。]

#exer("7.18")[▷设 $B$ 是有限维 $F$-代数，且 $K supset.eq F$ 是有限可分域扩张。证明
$
rad(B otimes_F K) = rad(B) otimes_F K.
$]

#exer("7.19")[▷证明若 $B$ 是半单 $F$-代数，则对任意 $n in bb(Z)_(ge 1)$，$M_n(B)$ 也是半单的。]

#exer("7.20")[▷设 $B$ 是带标准对合的有限维 $F$-代数，并假设 $op("char") F ne 2$。

(a) 证明 $rad B = rad nrd$。由此得出，$B$ 是半单的，当且仅当 $rad nrd = {0}$。

(b) 假设 $B ne F$ 且 $B$ 是中心的。得出 $B$ 是四元数代数，当且仅当 $rad nrd = {0}$。]

#exer("7.21")[设 $B$ 是以 $1, i, j, i j$ 为基的 $F$-代数，满足
$
i^2 = a, quad j^2 = 0, quad i j = -j i
$
其中 $a in F$。求雅各布森根 $rad B$ 以及 $B / rad B$。特别地，得出这样的代数不是半单的，因此 $B$ 不是四元数代数。[提示：先限于 $op("char") F ne 2$ 的情形。]]

#exer("7.22")[举出域 $F$ 上有限维单代数 $A, B$ 的例子，使得 $A otimes_F B$ 不是单代数。再找出 $A, B$，使得 $A otimes_F B$ 不是半单代数。]

#exer("7.23")[▷在习题 7.18 中，我们看到，若 $D$ 是 $F$ 上的有限维除代数，则对某个 $n ge 1$ 有 $D otimes_F F^a l tilde.eq M_n(F^a l)$。本题证明，若考虑可分闭包，结论也成立。（对于四元数代数 $D$，我们已在习题 6.3 中证明了这一点。）

设 $F$ 是可分闭域，也就是说，每个系数在 $F$ 中的非常数可分多项式都有一个根在 $F$ 中。设 $D$ 是 $F$ 上的有限维中心除代数，且 $op("char") F = p$。反设 $D ne F$。

(a) 证明 $dim_F D$ 能被 $p$ 整除。

(b) 证明每个非零 $d in D$ 的最小多项式都具有形式 $x^(p^e) - a$，其中 $a in F$ 且 $e ge 0$。

(c) 取一个 $F^a l$-代数同构
$
phi: D otimes_F F^a l tilde.eq M_n(F^a l).
$
证明对所有 $x in D$，都有 $tr phi(x otimes 1) = 0$。

(d) 证明 $D$ 不存在。]

#exer("7.24")[设 $K supset.eq F$ 是可分扩张（可以是无限扩张），且 $f(T) in K[T]$。假设对某个 $n in bb(Z)_(ge 1)$，有 $f(T)^n in F[T]$。证明 $f(T) in F[T]$。[提示：当 $p = op("char") F$ 整除 $n$ 时，使用如下事实：若 $a^p in F$，则 $a in F$。]]

#exer("7.25")[设 $B$ 是有限维 $F$-代数，$alpha in B$，且分别令 $f_L(alpha; T)$ 和 $f_R(alpha; T)$ 表示 $alpha$ 在 $B$ 上左乘与右乘的特征多项式。

(a) 若 $B$ 是半单的，证明 $f_L(alpha; T) = f_R(alpha; T)$。

(b) 举出一个 $f_L(alpha; T) ne f_R(alpha; T)$ 的例子。]

#exer("7.26")[▷利用斯科伦–诺特定理，给出习题 6.2 的另一种解法：若 $K subset.eq B$ 是可分二次 $F$-代数，则对某个 $b in F^times$，有 $B tilde.eq (K, b | F)$。]

#exer("7.27")[直接证明推论 7.7.4。[提示：使用 $B$ 有唯一的单左 $B$-模这一事实。]]

#exer("7.28")[设 $B = (K, b | F)$ 是四元数代数。证明 $op("Aut")(B)$ 中将 $K subset.eq B$ 映到自身的子群，同构于群
$
(K^times / F^times) c u p j(K^times / F^times).
$
证明 $op("Aut")(B)$ 中限制在 $K$ 上为恒等映射（逐元素固定 $K$）的子群，同构于 $K^times / F^times$。]

#exer("7.29")[▷利用斯科伦–诺特定理，以及有限群不能写成真子群所有共轭的并这一事实，证明韦德伯恩小定理：有限除环是域。]

#exer("7.30")[▷设 $B$ 是 $F$ 上的四元数代数。本题证明交换子子群
$
[B^times, B^times] = l a n g l e alpha beta alpha^(-1) beta^(-1) : alpha, beta in B^times r a n g l e
$
恰好是
$
[B^times, B^times] = B^1 = {gamma in B^times : nrd(gamma) = 1} = SL_1(B).
$

(a) 证明 $[B^times, B^times] subset.eq B^1$。

(b) 若 $|F| > 3$，证明 $[GL_2(F), GL_2(F)] = SL_2(F)$。[提示：取 $z in F$，使得 $z ne 0$ 且 $z^2 - 1 in F^times$。令
$
gamma = mat(z, 0; 0, z^(-1)),
$
并证明对所有 $x in F$，都有
$
mat(1, x; 0, 1)
=
gamma mat(1, frac(x, z^2 - 1); 0, 1) gamma^(-1)
mat(1, -frac(x, z^2 - 1); 0, 1),
$
转置情形也类似。关于初等矩阵的回顾见第 28.3 节。]

(c) 假设 $B$ 是除代数。设 $gamma in B^1$。证明存在 $alpha in K$，其中 $K = F(gamma)$，使得
$
alpha overline(alpha)^(-1) = gamma.
$
[提示：这是希尔伯特定理 90 的一个特例。若 $gamma ne -1$，令 $alpha = gamma + 1$；若 $gamma = -1$，令 $alpha in B^0 setminus {0}$，并在 $op("char") F = 2$ 时作适当修改。] 由此及斯科伦–诺特定理得出，存在 $beta in B^times$ 使得 $beta alpha beta^(-1) = overline(alpha)$，因此 $gamma in [B^times, B^times]$。]

#exer("7.31")[证明 $bb(H)$ 的每个环自同构都是内自同构。（将此与 $bb(C)$ 的环自同构作比较！）]
