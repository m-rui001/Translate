#import "../style.typ": *


= 第10章　序

本章继续介绍背景知识，研究整环上的格何时在某个乘法运算下封闭：这样的格称为序，是域上代数的整性对应物。

== 10.1　▷带乘法的格

我们先简要介绍整数环上的序理论。设 $B$ 是有限维 $bb(Q)$-代数。序 $O subset.eq B$ 是同时也是子环的格（特别地，$1 in O$）。格具有序的性质是局部性质；也就是说，可以在每个素数 $p$ 处的局部化 $O_(p)$ 中检验它是否对乘法封闭。

若一个序不真包含于任何其他序中，则称其为极大序。例如，从四元数代数 $B := (a,b | bb(Q))$ 开始，其中 $a,b in bb(Z)$ 非零，则格
$O := bb(Z) + bb(Z)i + bb(Z)j + bb(Z)i j subset.eq B$
对乘法封闭，因而定义了一个序——但它从来不是极大序。

构造格的一个重要方法如下：若 $I subset.eq B$ 是一个格，则
$O_L(I) := { alpha in B : alpha I subset.eq I }$
是一个序，称为 $I$ 的左序；右序也类似定义。

若 $O subset.eq B$ 是一个序且 $alpha in O$，则 $alpha$ 是整的（在 $bb(Z)$ 上），满足一个系数属于整数的首一多项式。若 $B$ 是四元数代数，则 $alpha in B$ 满足其二次约化特征多项式，并且 $alpha$ 整当且仅当 $trd(alpha), nrd(alpha) in bb(Z)$（推论 10.3.6）。当 $B = F$ 是数域时，$F$ 中最重要的序是整数环，即所有整元素组成的集合：它是唯一的极大序。

遗憾的是，这种构造在非交换情形下行不通：所有整元素组成的集合并不构成一个序。首先，若 $O subset.eq B$ 是一个

若 $O subset.eq B$ 是极大序且 $alpha in B^times$，则 $alpha O alpha^(-1) subset.eq B$ 也是极大序；而当 $B$ 非交换时，可能有 $alpha O alpha^(-1) ne O$。不过，还有更严重的问题，以下例子对此有所说明。

#ex("10.1.1")[设 $B = op("M")_2(bb(Q))$，且 $alpha = mat(0, 1/2; 0, 0)$、$beta = mat(0, 0; 1/2, 0)$。则 $alpha^2 = beta^2 = 0$，因此 $alpha, beta$ 在 $R = bb(Z)$ 上整；但 $alpha + beta$ 和 $alpha beta$ 并不整，因为 $nrd(alpha + beta) = -1/4$ 且 $trd(alpha beta) = 1/4$。（这种反例并不需要零因子的存在：见习题 10.10。）]

理解四元数代数中的序，是本书第二部分的一项主要任务。在最简单的情形 $B = op("M")_2(bb(Q))$ 中，每个极大序都在 $B$ 中与 $op("M")_2(bb(Z))$ 共轭（因而同构）。读者或许可以先跳到第11章了解赫尔维茨序，然后再回来一般地研究序。

== 10.2　序

以下始终设 $R$ 是一个整环，其分式域为 $F := "Frac"(R)$，且 $B$ 是有限维 $F$-代数。关于序（作为格）的更多参考资料，见 Reiner [Rei2003, 第2章] 和 Curtis–Reiner [CR81, §§23, 26]。

#defn("10.2.1")[$R$-序 $O subset.eq B$ 是同时也是 $B$ 的子环的 $R$-格。]

特别地，若 $O$ 是一个 $R$-序，则由于 $O$ 是子环，$1 in O$；又由于 $O$ 是 $R$-模，$R subset.eq O$。我们主要关注作为 $R$-模是投射的 $R$-序，并称之为投射 $R$-序。

*10.2.2.* 一个 $R$-代数是一个带有嵌入 $R arrow.r O$ 的环，且该嵌入的像包含于 $O$ 的中心。$R$-序 $O$ 具有 $R$-代数结构；反过来，若一个 $R$-代数作为 $R$-模有限生成，则它是 $F$-代数 $B = O tensor_R F$ 的一个 $R$-序。

#ex("10.2.3")[$op("M")_n(F)$ 有 $R$-序 $op("M")_n(R)$。子环 $R[G] = sum_(g in G) R g$ 是群环 $F[G]$ 中的一个 $R$-序。]

#ex("10.2.4")[设 $a,b in R setminus {0}$，并考虑四元数代数 $B = (a,b | F)$。则 $O = R oplus R i oplus R j oplus R k$ 是一个 $R$-序，因为它对乘法封闭（例如，$i k = i(i j) = a j in O$）。]

设 $I subset.eq B$ 是 $F$-代数 $B$ 中的一个 $R$-格。

*10.2.5.* 构造序的一个重要方法如下。令
#eqn("10.2.6")[$O_L(I) := { alpha in B : alpha I subset.eq I }.$]

#lem("10.2.7")[$O_L(I) subset.eq B$ 是一个 $R$-序。]

*证明.* $O_L(I)$ 是 $B$ 的一个 $R$-子模，也是一个环。我们证明它还是一个 $R$-格。对所有 $alpha in B$，由引理 9.3.5(b)，存在非零 $r in R$ 使得 $r(alpha I) subset.eq I$，因此 $O_L(I)_F = B$。同样由该引理，存在非零 $s in R$ 使得 $s = s dot 1 in I$；于是 $O_L(I)s subset.eq I$，从而 $O_L(I) subset.eq s^(-1)I$。由于 $R$ 是诺特环且 $s^(-1)I$ 是一个有限生成的 $R$-格，我们得到 $O_L(I)$ 是有限生成的，因而也是一个 $R$-格。□

#defn("10.2.8")[(10.2.6) 中的序 $O_L(I) = { alpha in B : alpha I subset.eq I }$ 称为 $I$ 的左序。类似地，$I$ 的右序定义为
$O_R(I) := { alpha in B : I alpha subset.eq I }$.]

#ex("10.2.9")[由引理 10.2.7 可知 $B$ 有一个 $R$-序：$B$ 的一个 $F$-基的 $R$-张成给出一个 $R$-格，因此 $O_L(I)$ 是一个 $R$-序。（这是从乘法表中“清除分母”以得到序的一种好方法。）]

我们可以从格的局部化中读出其他性质，例如以下引理。

#lem("10.2.10")[设 $B$ 是有限维 $F$-代数，且 $I subset.eq B$ 是一个 $R$-格。则以下条件等价：

(i) $I$ 是一个 $R$-序；

(ii) 对 $R$ 的所有素理想 $p$，$I_(p)$ 都是一个 $R_(p)$-序；以及

(iii) 对 $R$ 的所有极大理想 $m$，$I_(m)$ 都是一个 $R_(m)$-序。]

*证明.* 对于 (i) ⇒ (ii) ⇒ (iii)，若 $I$ 是一个 $R$-序，则对所有素理想 $p$，$I_(p)$ 都是一个 $R_(p)$-序，因此对所有极大理想 $m$ 也成立。

为完成证明，我们证明 (iii) ⇒ (i)，并假设对所有极大理想 $m$，$I_(m)$ 都是一个 $R_(m)$-序。由引理 9.4.6，$b i g c a p_m I_(m) = I$。因此 $1 in b i g c a p_m I_(m) = I$，且对所有 $alpha, beta in I$，都有 $alpha beta in b i g c a p_m I_(m) = I$，所以 $I$ 是 $B$ 的子环，因而是一个序。□

#rem("10.2.11")[引理 10.2.7 中用到了 $R$ 是诺特环这一假设，但实际上并不需要；$O_L(I)$ 是一个序这一事实可由一个通常称为诺特化约的过程推出。$B$ 的一个基给出一个乘法表，其中含有有限多个 $F$ 中的元素；此外，我们知道 $I$ 作为 $R$-模有限生成。将这些生成元用一个基表示，就可以用有限多个 $F$ 中的元素把这些生成元写成基的线性组合。令 $R_0$ 为由这些有限多个元素生成的 $R$ 的子环，$F_0$ 为其分式域，并令 $B_0$ 为具有与 $B$ 相同乘法表的 $F_0$-代数；令 $I_0$ 为由 $I$ 的生成元在 $R_0$ 上表示后所生成的 $R_0$-子模。于是 $B = B_0 tensor_(F_0) F$ 且 $I = I_0 tensor_(R_0) R$。但此时 $R_0$ 是其素环（即由 $1$ 生成的子环）上的有限生成交换代数，因此由希尔伯特基定理，$R_0$ 是诺特环。前面的论证表明 $I_0$ 作为 $R_0$-模有限生成，从而 $I$ 作为 $R$-模有限生成。

诺特化约适用于本书中的许多结果，但非诺特环并非我们主要关注的对象；为使论证简单，我们保留诺特假设，并鼓励有兴趣的读者寻求推广（在可能的情况下）。]

== 10.3　整性

序由整元素构成，定义如下。若 $alpha in B$，记 $R[alpha] = sum_(d ge 0) R alpha^d$，表示由 $alpha$ 生成的（交换）$R$-子代数。

#defn("10.3.1")[若 $alpha in B$ 满足一个系数属于 $R$ 的首一多项式，则称 $alpha$ 在 $R$ 上整。]

#lem("10.3.2")[对 $alpha in B$，以下条件等价：

(i) $alpha$ 在 $R$ 上整；

(ii) $R[alpha]$ 作为 $R$-模有限生成；

(iii) $alpha$ 包含于一个作为 $R$-模有限生成的子环 $A$ 中。]

*证明.* 该引理是标准结果；这里唯一需要补充的是，在 (iii) 中，我们不必假设子环 $A$ 是交换的：(ii) ⇒ (iii) 取 $A = R[alpha]$ 即可。反过来，若 $A subset.eq B$ 是一个作为 $R$-模有限生成的子环，则 $R[alpha] subset.eq A$；又由于 $R$ 是诺特环且 $A$ 作为 $R$-模有限生成，$R[alpha]$ 也作为 $R$-模有限生成。□

#cor("10.3.3")[若 $O$ 是一个 $R$-序，则每个 $alpha in O$ 都在 $R$ 上整。]

*10.3.4.* 若每当 $alpha in F$ 在 $R$ 上整时都有 $alpha in R$，则称 $R$（在 $F$ 中）整闭。在域 $F$ 中，$R$ 上的整元素（即 $R$ 在 $F$ 中的整闭包）组成一个环：若 $alpha, beta$ 在 $R$ 上整，则 $alpha + beta$ 和 $alpha beta$ 也整，因为它们属于 $R[alpha, beta]$，而后者是 $F$ 中有限生成的子模。$R$ 的整闭包本身也是整闭的。

#lem("10.3.5")[假设 $R$ 是整闭的。那么 $alpha in B$ 在 $R$ 上整，当且仅当 $alpha$ 在 $F$ 上的极小多项式的系数属于 $R$。]

*证明.* 设 $f(x) in R[x]$ 是 $alpha$ 满足的首一多项式，且 $g(x) in F[x]$ 是 $alpha$ 的极小多项式。令 $K$ 为 $g(x)$ 的一个分裂域，并令 $alpha_1, ..., alpha_n$ 为 $g(x)$ 在 $K$ 中的根。由于 $g(x) mid f(x)$，每个 $alpha_i$ 都在 $R$ 上整；而 $K$ 中在 $R$ 上整的元素组成一个环，所以 $g$ 的每个系数都在 $R$ 上整且属于 $F$。但由于 $R$ 是整闭的，这些系数必属于 $R$，因此 $g(x) in R[x]$。□

#cor("10.3.6")[若 $B$ 是带有标准对合的 $F$-代数，且 $R$ 是整闭的，则 $alpha in B$ 在 $R$ 上整，当且仅当 $trd(alpha), nrd(alpha) in R$。]

我们可以如下刻画可分代数中的序。

#lem("10.3.7")[设 $O subset.eq B$ 是可分 $F$-代数 $B$ 的一个子环，且 $O_F = B$。则 $O$ 是一个 $R$-序，当且仅当 $O$ 中每个 $alpha$ 都是整的。]

*证明.* 设 $O subset.eq B$ 是一个 $F$-代数的子环，且 $O_F = B$。回忆定理 7.9.4：可分 $F$-代数是满足对称双线性配对 $(alpha, beta) mapsto trd(alpha beta)$ 非退化的半单 $F$-代数。

我们需要证明 $O$ 是有限生成的。设 $alpha_1, dots, alpha_n$ 是包含于 $O$ 中的 $F$-基。若 $beta in O$，则
$ beta = sum_(i=1)^n a_i alpha_i $
其中 $a_i in F$。由于 $O$ 是环，所以 $beta alpha_i in O$，从而
$ op("trd")(beta alpha_i) = sum_(j=1)^n a_j op("trd")(alpha_j alpha_i) $
且 $op("trd")(alpha_j alpha_i) in R$。现在由于 $B$ 是可分的，矩阵
$ (op("trd")(alpha_i alpha_j))_(i,j=1,dots,n) $
是可逆的。设
$ r = det(op("trd")(alpha_i alpha_j)) $，
于是我们可以利用克拉默法则由这些方程解出 $a_j$，并得到 $a_j in r^(-1) R$。因此
$ O subset.eq r^(-1)(R alpha_1 plus.dot R alpha_n) $
是有限生成模的子模，所以（因为 $R$ 是诺特环）$O$ 是有限生成的。□

== 10.4　极大序

$R$ 在 $F$ 中的整闭包是包含所有整元的最大环。相应地，我们作如下更一般的定义。

#defn("10.4.1")[称 $R$-序 $O subset.eq B$ 是*极大的*，如果它不真包含于另一个 $R$-序中。]

如果 $B$ 是交换的 $F$-代数，且 $R$ 在 $F$ 中整闭，那么 $R$ 在 $K$ 中的整闭包 $S$ 是整闭的，因此 $S$ 是 $K$ 中的极大 $R$-序。然而，如果 $B$ 非交换，那么 $B$ 中在 $R$ 上整的元素组成的集合不再必然是一个环，因而极大序的理论更加复杂。（这起初可能显得有些反直觉，但非交换情形的某些方面确实截然不同！）非交换情形中的问题在于，虽然对于 $alpha, beta in B$，$R[alpha]$ 和 $R[beta]$ 可能分别作为 $R$-模有限生成，但由 $alpha$ 和 $beta$ 生成的 $R$-代数却未必如此。

*10.4.2.* 由引理 10.3.7，分离的 $F$-代数 $B$ 具有极大 $R$-序，具体如下。由引理 10.2.7，$B$ 具有一个 $R$-序 $O$（因为它具有一个格，取一个 $F$-基的 $R$-张成即可），所以包含 $O$ 的 $R$-序所成的集合非空。给定一个包含 $O$ 的 $R$-序链，由引理 10.3.7，这些序的并仍然是一个 $R$-序。由于 $R$ 是诺特环，每条链中都存在极大元。

在本节剩余部分，我们将注意力限制在 $R$ 为戴德金整环的情形。我们首先证明，成为极大序是一个局部性质。

#lem("10.4.3")[设 $R$-序 $O subset.eq B$。则 $O$ 是极大的，当且仅当对于 $R$ 的每个素理想 $p$，$O_(p)$ 是极大的 $R_(p)$-序。]

*证明.* 如果对于每个素理想 $p$，$O_(p)$ 都是极大的，那么由推论 9.4.7 可知 $O$ 是极大的。反之，设 $O$ 是极大的，并且对于某个非零素理想 $p$，有真包含
$ O_(p) subset O'_(p) $，
其中两者都是序。于是由引理 10.2.10 和定理 9.4.9，集合
$ O' = intersection_(q ne p) O_q sect O'_(p) $
是一个严格包含 $O$ 的 $R$-序。□

#lem("10.4.4")[设 $O subset B$ 是一个 $R$-序。那么除有限多个 $R$ 的素理想 $p$ 外，都有
$ O_(p) = O tensor_R R_(p) $
是极大的。]

*证明.* 由 10.4.2，存在一个包含 $O$ 的极大序 $O' s u p e r s e t.eq O$。由格的局部—整体原理（定理 9.4.9），对于除有限多个素理想 $p$ 外，都有
$ O'_p = O_p $。□

数学上具有重要意义的整环上的四元数代数中的（极大）序的结构，是本书第二部分的主题。

== 10.5　矩阵环中的序

本节研究矩阵环中的序；我们恢复一般性，设 $R$ 是一个诺特整环，且 $F = op("Frac")(R)$。

$F$ 上的矩阵环就是有限维 $F$-向量空间的自同态环；我们希望得到类似的描述，即把序描述为格的自同态环（参见 10.2.5）。

设 $V$ 是一个 $F$-向量空间，$dim_F V = n$，并令 $B = op("End")_F(V)$。选取 $V$ 的一组基给出同构
$ B = op("End")_F(V) tilde.eq M_n(F) $。
给定一个 $R$-格 $M subset.eq V$，定义
#eqn("10.5.1")[$op("End")_R(M) := { f in op("End")_F(V) : f(M) subset.eq M } subset.eq B$]
左序（10.2.5）是 (10.5.1) 的特殊情形，其中 $M = I subset.eq V = B$。

#ex("10.5.2")[
若 $V = F x_1 plus.dot F x_n$ 且 $M = R x_1 plus.dot R x_n$，则
$ op("End")_R(M) tilde.eq M_n(R) $。

更一般地，若 $M$ 完全可分解，即
$ M = a_1 x_1 plus.dot a_n x_n $，
其中每个 $a_i subset.eq F$ 都是可逆分式理想，那么
$op("End")_R(M) subset.eq M_n(F)$ 是这样的矩阵所成的子环：其 $i j$-项属于 $R$-模
$ a_j a_i^(-1) tilde.eq op("Hom")_R(a_i,a_j) subset.eq op("Hom")_F(F,F) tilde.eq F $，
其中同构由乘法给出。例如，当 $n=2$ 时，
$ op("End")_R(M) tilde.eq mat(R, a_2 a_1^(-1); a_1 a_2^(-1), R) subset.eq M_2(F) $。

（注意，在乘法中交叉项的排列是正确的！）例如，若
$ M = R x_1 plus a x_2 $，
则
$ op("End")_R(M) tilde.eq mat(R, a^(-1); a, R) $。
]

#lem("10.5.3")[设 $M$ 是 $V$ 的一个 $R$-格。那么 $op("End")_R(M)$ 是 $B = op("End")_F(V)$ 中的一个 $R$-序。]

*证明.* 如引理 10.2.7 的证明所述，我们得到
$ op("End")_R(M) F = B $。
设 $alpha_1, alpha_2, dots, alpha_n$ 是 $V$ 的一组 $F$-基，并令
$ N = R alpha_1 plus.dot R alpha_n $。
于是 $op("End")_R(N) tilde.eq M_n(R)$，作为 $R$-模是有限生成的。

由引理 9.3.5，存在非零 $r in R$，使得
$ r N subset.eq M subset.eq r^(-1) N $。
因此，若 $phi in op("End")_R(M)$，即 $phi(M) subset.eq M$，则
$ (r^2 phi)(N) = r phi(r N) subset.eq r phi(M) subset.eq r M subset.eq N $，
从而
$ op("End")_R(M) subset.eq r^(-2) op("End")_R(N) $。
由于 $R$ 是诺特环，这意味着 $op("End")_R(M)$ 作为 $R$-模是有限生成的，且 $op("End")_R(M)$ 是 $B$ 中的一个 $R$-序。□

#lem("10.5.4")[设 $O subset.eq B = op("End")_F(V)$ 是一个 $R$-序。则存在某个 $R$-格 $M subset.eq V$，使得
$ O subset.eq op("End")_R(M) $。
特别地，若 $O subset.eq B$ 是极大的 $R$-序，则对于某个 $R$-格 $M$，有
$ O = op("End")_R(M) $。]

*证明.* 一般地，若 $N$ 是 $V$ 中任意一个 $R$-格，则
$ M = { x in N : O x subset.eq N } $
是 $N$ 的一个 $R$-子模，并且 $F M = V$（如引理 10.2.7 中所述）；因此 $M$ 是 $V$ 中的一个 $R$-格，且
$ O subset.eq op("End")_R(M) $。
如果进一步假设 $O$ 是极大的，则由极大性得到另一个包含关系，故两者相等。□

#cor("10.5.5")[若 $R$ 是主理想整环，则每个极大 $R$-序 $O subset.eq B tilde.eq M_n(F)$ 都在 $B$ 中与 $M_n(R)$ 共轭。]

*证明.* 同构 $B tilde.eq M_n(F)$ 来源于对 $V$ 的一组基 $x_1, dots, x_n$ 的选择。令
$ N = sum_(i=1)^n R x_i $，
则 $op("End")_R(N) tilde.eq M_n(R)$。由习题 10.6，$R$ 整闭时，$R$-序 $M_n(R)$ 是极大的。

由引理 10.5.4，存在某个 $R$-格 $M subset.eq V$，使得
$ O subset.eq op("End")_R(M) $；
因此当 $O$ 极大时，
$ O = op("End")_R(M) $。
若 $R$ 是主理想整环，则 $M$ 作为 $R$-模是自由的，于是可以写成
$ M = R y_1 plus.dot R y_n $；
从 $x_i$ 到 $y_i$ 的换基矩阵就把 $op("End")_R(M)$ 表示为 $op("End")_R(N) tilde.eq M_n(R)$ 的一个共轭。□

== 习题

设 $R$ 是一个诺特整环，分式域为 $F$。

#exer("10.1")[设 $c subset.eq R$ 是一个理想。证明
$ mat(R, c^(-1); c, R) = { mat(a,b;c,d) in M_2(R) : c in c } subset.eq M_2(R) $
是 $M_2(F)$ 中的一个 $R$-序。进一步证明，若 $c$ 作为 $R$-模是投射的（等价地，是局部自由的），则该 $R$-序作为 $R$-模也是投射的。]

#exer("10.2")[设 $B$ 是一个带标准对合的有限维 $F$-代数，且 $O subset.eq B$ 是一个 $R$-序。验证
$op("nrd"): O arrow.r R$
是 $R$ 上的一个二次型。]

#exer("10.3")[设 $O,O' subset.eq B$ 是 $F$-代数 $B$ 中的 $R$-序。

(a) 证明 $O sect O'$ 是一个 $R$-序。

(b) 若 $O subset.eq O'$，证明 $O'^times sect O = O^times$。]

#exer("10.4")[设 $O subset B$ 是 $F$-代数 $B$ 中的一个 $R$-序，并设 $R$ 是整闭的。证明
$ F sect O = R $。]

#exer("10.5")[设 $A_1, dots, A_r$ 是 $F$-代数，令
$ B = A_1 times dots times A_r $。
证明 $O subset.eq B$ 是一个 $R$-序，当且仅当 $O$ 是 $B$ 中的一个 $R$-格，且对于每个 $i$，$O sect A_i$ 是一个 $R$-序。]

#exer("10.6")[设 $R$ 是整闭的。证明 $M_n(R)$ 是 $M_n(F)$ 中的极大 $R$-序。]

#exer("10.7")[设
$ B = (K, b | F) $
是一个 $b in R$ 的四元数代数，且 $S$ 是 $K$ 中的一个 $R$-序。令
$ O = S + S j $。
证明 $O$ 是 $B$ 中的一个 $R$-序。]

#exer("10.8")[设 $R$ 是主理想整环，且 $O subset.eq B$ 是四元数代数 $B$ 中的一个 $R$-序。设 $alpha in O$，使得
$ S = R[alpha] $
是一个（交换的）整环，并且是其分式域中的极大 $R$-序。

(a) 证明 $1, alpha$ 可以扩充为 $O$ 的一组 $R$-基。

(b) 若进一步假设 $S$ 是主理想整环，证明存在 $beta in O$，使得
$1, alpha, beta, alpha beta$
是 $O$ 的一组 $R$-基。]

#exer("10.9")[设 $B$ 是一个带标准对合的 $F$-代数，且 $alpha in B$。证明，若 $alpha$ 在 $R$ 上整，则对于所有 $n in bb(Z)_(ge 0)$，都有
$op("trd")(alpha^n) in R$。
反之是否成立？]

#exer("10.10")[推广例 10.1.1：构造一个定义在 $bb(Q)$ 上的除四元数代数 $B$，以及其中的元素 $alpha,beta in B$，使得 $alpha,beta$ 都在 $bb(Z)$ 上整，但 $alpha + beta$ 和 $alpha beta$ 都不是整元。]

#exer("10.11")[设 $alpha in M_n(F)$ 的特征多项式的系数都属于 $R$。证明存在 $beta in "GL"_n(F)$，使得 $alpha$ 经 $beta$ 共轭后属于 $M_n(R)$。具体而言，如何找到这样的矩阵 $beta$？]

#exer("10.12")[设 $B = M_n(F)$，且 $I subset.eq B$ 是一个 $R$-格。令
$ I^t = { alpha^t : alpha in I } $
为转置格。证明
$ O_L(I^t) = O_R(I) $。]

#exer("10.13")[设 $I,J subset.eq B$ 是 $R$-格。令 $I J$ 为由所有乘积 $alpha beta$（其中 $alpha in I$、$beta in J$）生成的 $B$ 的 $R$-子模；即
$ I J := { sum_(i=1)^n alpha_i beta_i : alpha_i in I, beta_i in J } $。

(a) 证明 $I J$ 是一个 $R$-格。

(b) 设 $p$ 是 $R$ 的一个素理想。证明乘法与局部化相容，即
$ (I J) tensor_R R_(p) = (I tensor_R R_(p))(J tensor_R R_(p)) subset.eq B_(p) = B $。]

#exer("10.14")[设 $O subset.eq B$ 是 $F$-代数 $B$ 中的一个 $R$-序。

(a) 证明
$ O_L(O) = O_R(O) = O $。

(b) 设 $alpha in B^times$，并令
$ alpha O = { alpha beta : beta in O } $。
证明 $alpha O$ 是一个 $R$-格，并且
$ O_L(alpha O) = alpha O alpha^(-1) $。]

#exer("10.15")[设 $O subset.eq B$ 是 $F$-代数 $B$ 中的一个 $R$-序。令 $gamma in O$，并设
$ N : B^times arrow.r F^times $
是一个乘法映射。证明
$ gamma in O^times $
当且仅当
$ N(gamma) in R^times $；
特别地，如果 $B$ 带有标准对合，则
$ gamma in O^times $
当且仅当
$op("nrd")(gamma) in R^times $。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权。该许可协议允许任何非商业性使用、共享、改编、分发以及以任何媒介或格式复制本章内容，但前提是适当注明原作者及来源，提供指向知识共享许可协议的链接，并说明是否作出修改。

除非素材的署名行另有说明，本章中的图像或其他第三方素材均包含在本章的知识共享许可协议中。如果某项素材不包含在本章的知识共享许可协议中，而您的预期使用方式又不受法定规定允许，或超出了许可范围，则您需要直接向版权所有者取得许可。
