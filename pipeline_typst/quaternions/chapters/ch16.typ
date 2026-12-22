#import "../style.typ": *


= 第16章　四元数理想与可逆性

正如可以通过研究空间上的函数来理解空间一样，理解一个环 $A$ 的首要任务通常是理解 $A$ 的理想以及 $A$ 上的模（换言之，就是在 $A$ 上进行“线性代数”）。环中最容易处理的理想是主理想——但并非所有理想都是主理想，而各种代数结构正是为了理解这两者之间的差异而建立的。本章在 $A$ 为四元数序的情形下考察这些问题。

== 16.1　▷四元数理想

为了热身于非交换情形，我们先考察二次环的理想。整数 $d in bb(Z)$ 若满足 $d equiv 0, 1 (mod 4)$，则称其为判别式。设 $S$ 是具有非平方判别式 $d in bb(Z)$ 的二次序，即
$ S = S(d) := bb(Z) + bb(Z) (d + sqrt(d))/2 subset.eq K = bb(Q)(sqrt(d)). $
$S$ 的理想集合带有自然的乘法结构，单位元为 $S$（从而构成一个交换幺半群），但我们没有逆元；而我们无疑会更希望得到一个群结构。因此，我们考察非零的 $S$-格 $a subset.eq K$，并称其为 $S$ 的分式理想；等价地，它们是形如 $d^(-1) a subset.eq K$ 的 $S$-子模，其中 $a subset.eq S$ 是非零理想且 $d in bb(Z)_(>0)$，分式理想之名即由此而来（参见 9.2.4）。为了得到群结构，我们必须将注意力限制在可逆分式理想 $a subset.eq K$ 上，即存在分式理想 $b$ 使得 $a b = S$。最简单的一类可逆分式理想是主理想 $a = alpha S$，其中 $alpha in K^times$，其逆为 $a^(-1) = alpha^(-1) S$。如果分式理想 $a$ 有逆元，那么该逆元唯一，且由下式给出：
$ a^(-1) = { x in K : x a subset.eq S }; $
对于分式理想 $a$，我们总有 $a a^(-1) subset.eq S$（但等号未必成立）。如果 $S = Z_K$ 是 $K$ 的整数环（极大序），那么 $S$ 的所有非零分式理想都是可逆的——事实上，这一性质刻画了戴德金整环：一个诺特交换环是戴德金整环，当且仅当每个非零（素）理想都是可逆的。（另见第 9.2 节的总结。）

一个 $S$ 的分式理想 $a$ 可逆，当且仅当 $a$ 局部为主，即对于每个素数 $p$，
$ a tensor_Z Z_(p) = a_(p) = a_(p) Z_(p) $
是局部化 $S_(p)$ 中的主分式理想。每个局部为主理想都是可逆的，而逆命题成立的程度，是代数几何中以更一般方式出现的重要问题。在交换代数的语言中，一个局部为主的 $S$-模等价于秩为 $1$ 的投射 $S$-模。

假设 $S$ 不是极大序；那么
$ S(d) = bb(Z) + f Z_K $
其中唯一的整数 $f in bb(Z)_(>1)$ 称为 $S$ 的导子；相应地，
$ d = d_K f^2, $
其中 $d_K in bb(Z)$ 是 $Z_K$ 的判别式（一个基本判别式）。在这种情况下，总存在一个不可逆的 $S$ 理想。具体地，考虑理想
#eqn("16.1.1")[$frak(f) = f bb(Z) + sqrt(d) bb(Z) subset.eq S.$ \ $  $]
那么 $frak(f)$ 是秩为 $2$ 的自由 $bb(Z)$-模，并且
$ frak(f)^2 = (f bb(Z) + bb(Z) sqrt(d))^2 = f^2 bb(Z) + f sqrt(d) bb(Z) = f frak(f). $
因此，如果 $frak(f)$ 可逆，则约去 $frak(f)$ 后会得到 $frak(f) = f S$，矛盾。这个例子的来源在于
$ frak(f) = f S(d_K) $
因为 $S(d_K) = bb(Z) + sqrt(d_K) bb(Z)$；所以严格说来，这个分式理想属于极大序 $S(d_K)$，而不是 $S$。关于二次序的可逆性概念，更多内容见 Cox [Cox89, §7]，其中还讨论了与二次型及类数的进一步联系。

现在转向四元数的推广，其中非交换性带来了一些复杂性。设 $B$ 是 $bb(Q)$ 上的四元数代数，且 $O subset.eq B$ 是一个序。为了研究 $O$ 的理想，我们必须区分左理想与右理想；两个（例如）右 $O$-理想的乘积未必仍是右 $O$-理想！为处理这一点，对于格 $I, J subset.eq B$，如果 $I$ 的右序等于 $J$ 的左序，我们就称 $I$ 与 $J$ 相容；这样，在乘积 $I dot J$ 中，位于 $I$ 与 $J$ 之间的部分就“衔接起来”了。

若存在格 $I' subset.eq B$，使得在相容乘积下
$ I I' = O_L(I), $
则称格 $I subset.eq B$ 具有右逆，并称 $I'$ 为一个右逆。左侧的概念类似定义；如果存在一个双侧逆 $I' subset.eq B$，满足
$ I I' = O_L(I) = O_R(I') quad "and" quad I' I = O_L(I') = O_R(I), $
且这两个乘积都相容，则称 $I subset.eq B$ 可逆。如果格 $I$ 有双侧逆，那么这个逆唯一，并由下式给出：
$ I^(-1) := { alpha in B : I alpha I subset.eq I } $
（如此定义是为了同时处理左侧与右侧）：我们总有 $I I^(-1) subset.eq O_L(I)$，但右可逆性要求等号成立；左侧亦然。

设 $O subset.eq B$ 是一个序。左分式 $O$-理想是满足 $O subset.eq O_L(I)$ 的格 $I subset.eq B$；右分式理想类似定义。对于极大序，所有格都是可逆的（命题 16.6.15(b)）。

#prop("16.1.2")[设 $O subset.eq B$ 是一个极大序。那么，左分式或右分式 $O$-理想都是可逆的。]

最简单的一类可逆格是主格
$ I = O_L(I) alpha = alpha O_R(I) $
其中 $alpha in B^times$；其逆为
$ I^(-1) = alpha^(-1) O_L(I) = O_R(I) alpha^(-1). $

本章的主要任务，就是在四元数背景下联系这些概念。令
$ nrd(I) := gcd({ nrd(alpha) : alpha in I }), $
即 $nrd(I)$ 是由 $alpha in I$ 的 $nrd(alpha)$ 在 $bb(Q)$ 中生成的（有限生成）子群的正生成元。关于 $bb(Q)$ 的主要结果是下述定理（主定理 16.7.7）。

#thm("16.1.3", title: [主定理 16.1.3])[
设 $B$ 是 $bb(Q)$ 上的四元数代数，且 $I subset.eq B$ 是一个整格。则下列条件等价：

(i) $I$ 局部为主，即对于所有素数 $p$，$I_(p) = I tensor_Z Z_(p)$ 是主格；

(ii) $I$ 可逆；

(iii) $I$ 右可逆；

(iii') $I$ 左可逆；

(iv) $nrd(I)^2 = [O_R(I) : I]$；以及

(iv') $nrd(I)^2 = [O_L(I) : I]$。
]

因此，对于整格 $I$，我们可以定义 $I$ 的右绝对范数为
$ N(I) := \#(O_R(I)/I) = [O_R(I) : I] in bb(Z)_(ge 1) $
左侧类似；由主定理 16.1.3，$(i v) equiv (i v')$，当 $I$ 局部为主时，左、右绝对范数相等（此时简称绝对范数），并且它们与约化范数的关系为
$ N(I) = nrd(I)^2. $

== 16.2　局部为主的相容格

最容易理解的格是主格；但正如我们在第 9.4 节中所见，戴德金整环上的格本质上具有局部性质。于是，我们考察更一般的局部为主格。我们先处理格，稍后再追踪它们的左序与右序。

在本章中，始终设 $R$ 是一个戴德金整环，分式域为 $F$，$B$ 是一个有限维 $F$-代数，且 $I subset.eq B$ 是一个 $R$-格。

#defn("16.2.1")[$I$ 是主格，如果存在 $alpha in B$ 使得
$ I = O_L(I) alpha = alpha O_R(I); $
我们称 $I$ 由 $alpha$ 生成。]

*16.2.2.* 如果 $I$ 由 $alpha in B$ 生成，那么由于 $I$ 是一个格（定义 9.3.1），我们有 $I F = B alpha = B$，所以 $alpha in B^times$。

*16.2.3.* 如果 $I = O_L(I) alpha$，那么由习题 16.2，
$ O_R(I) = alpha^(-1) O_L(I) alpha, $
因此
$ I = alpha (alpha^(-1) O_L(I) alpha) = alpha O_R(I). $

所以，只需检验单侧生成元即可（如果我们定义显然的左主或右主概念，它们也都等价于主的概念）。

主性的概念自然地延伸到局部。

#defn("16.2.4")[如果对于 $R$ 的每个素理想 $p$，$R$-格 $I$ 的局部化
$ I_(p) = I tensor_R R_(p) $
是一个主 $R_(p)$-格，则称 $I$ 为局部为主。]

现在设 $I, J$ 是 $B$ 中的 $R$-格。我们定义乘积 $I J$ 为由集合
$ { alpha beta : alpha in I, beta in J } $
生成的 $B$ 的 $R$-子模。乘积 $I J$ 是一个 $R$-格：因为 $I$ 与 $J$ 各自都是有限生成的，所以它也是有限生成的；并且存在非零的 $r in I$（习题 9.2），使得 $r J subset.eq I J$，从而
$ B = F J = F(r J) subset.eq F I J, $
所以等号成立。

当两个格的乘法使它们各自的左、右序相互衔接时，我们为此赋予一个名称。

#defn("16.2.5")[如果 $O_R(I) = O_L(J)$，则称 $I$ 与 $J$ 相容。]

有时我们也只说乘积 $I J$ 相容，意即 $I$ 与 $J$ 相容。“与……相容”这一关系一般既不是对称的，也不是传递的。

*16.2.6.* $I$ 具有右 $O_R(I)$-模结构，而 $J$ 具有左 $O_L(J)$-模结构。当
$ O_R(I) = O_L(J) = O, $
即当 $I$ 与 $J$ 相容时，将张量积 $I tensor_O J$ 视为一个 $R$-模是有意义的。由
$ B tensor B B arrow.r B, quad alpha tensor beta |arrow.r alpha beta $
定义的乘法映射限制为一个 $R$-格的同构
$ I tensor_O J arrow.r tilde.eq I J. $
这样，相容格的乘法可以看作模的张量积的一个特殊情形。

我们以格的另外几个基本性质结束本节。

#defn("16.2.7")[$R$-格 $I$ 是整格，如果 $I^2 subset.eq I$。]

在定义 16.2.7 中，乘积未必相容。

#lem("16.2.8")[设 $I$ 是一个 $R$-格。则下列条件等价：

(i) $I$ 是整格；]

（ii）对所有 $alpha, beta in I$，都有 $alpha beta in I$；

（iii）$I subset.eq O_L(I)$，因此按通常意义，$I$ 是 $O_L(I)$ 的左理想；

（iii′）$I subset.eq O_R(I)$；以及

（iv）$I subset.eq O_L(I) sect O_R(I)$。

如果 $I$ 是整的，那么 $I$ 的每个元素都在 $R$ 上整。

*证明.* 等价性（i）$arrow.l.r$（ii）立即可得。对于（i）$arrow.l.r$（iii），由 $O_L(I)$ 的定义，$I I subset.eq I$ 当且仅当 $I subset.eq O_L(I)$；同样的论证给出（i）$arrow.l.r$（iii′），进而得到（i）$arrow.l.r$（iv）。最后一个断言由引理 10.3.2 得出。□

鉴于引理 16.2.8，我们不必定义左整或右整的概念。

对于一个 $R$-格，存在非零的 $d in R$ 使得 $d I$ 是整的，因此每个 $R$-格 $I = (d I)/d$ 都是分式的，即它由一个带分母的整格得到。

*定义 16.2.9.* 设 $O subset.eq B$ 是一个 $R$-序。左分式 $O$-理想是满足 $O subset.eq O_L(I)$ 的格 $I subset.eq B$；右侧的定义类似。

如果 $O, O' subset.eq B$ 是 $R$-序，那么一个分式 $O,O'$-理想是同时为左分式 $O$-理想和右分式 $O'$-理想的格 $I$。

*注 16.2.10.* 按通常意义，$I subset.eq O$ 是左理想；按照定义 16.2.9，它是整的左 $O$-理想，当且仅当 $I_F = B$，即 $I$ 是一个（满的）$R$-格。（右理想与双边理想也同样如此。）如果 $I$ 非零且 $B$ 是除代数，那么 $I$ 自动是满的，此时这两个概念重合。

事实上，设 $I subset.eq O$ 是 $O$ 的左理想（按通常意义）。那么 $O subset.eq O_L(I)$，特别地，$I$ 具有 $R$-模结构；又因为 $O$ 作为 $R$-模是有限生成的，而 $R$ 是诺特环，所以 $I$ 是有限生成的。因此，$I subset.eq O$ 是左分式 $O$-理想，当且仅当 $I_F = B$。

*定义 16.2.11.* 设 $I$ 是左分式 $O$-理想。如果 $O = O_L(I)$，则称 $I$（作为左分式 $O$-理想）是饱和的。右理想和双边理想也作类似定义。

*例 16.2.12.* 由引理 15.6.16，$op("codiff")(O)$ 是一个双边饱和 $O$-理想。

*注 16.2.13.* 我们所说的“饱和”有时也称为“适当”：我们不使用后一个已经被过度使用的术语，因为它会与“适当子集”的概念冲突。

== 16.3　约化范数

下面我们把约化范数扩展到格；另见 Reiner [Rei2003, §24]。为此，在本节中我们假设 $B$ 是半单的。

*定义 16.3.1.* $I$ 的约化范数 $nrd(I)$ 是由集合 ${nrd(alpha) : alpha in I}$ 生成的 $F$ 的 $R$-子模。

*引理 16.3.2.* 约化范数 $nrd(I)$ 是 $F$ 的一个分式理想；也就是说，它作为 $R$-模是有限生成的。

*证明.* 我们先给出 $B$ 具有标准对合且 $nrd$ 是一个二次型时的证明。由于 $I$ 是一个 $R$-格，有 $I_F = B$；由于 $nrd(B) ne {0}$，所以 $nrd(I) ne {0}$。又因为 $I$ 作为 $R$-模由有限多个 $alpha_i$ 生成，所以 $R$-模 $nrd(I)$ 由
$ a_(i i) = nrd(alpha_i)$
以及
$ a_(i j) = nrd(alpha_i + alpha_j) - nrd(alpha_i) - nrd(alpha_j)$
生成，因为对所有 $c_i in R$，有
$
nrd(sum_i c_i alpha_i) = sum_(i,j) a_(i j)c_i c_j in sum_(i,j) R a_(i j).
$

现在考虑一般情形。用非零的 $r in R$ 将 $I$ 替换为 $r I$，于是可以假设 $I$ 是整的，从而 $nrd(I) subset.eq R$。由于 $I$ 是格，存在 $r in I sect R$ 且 $r ne 0$。对于满足 $ord_p(r) = 0$ 的所有 $p$，有 $1 in I^((p))$，因此 $nrd(I^((p))) = R^((p))$。对于剩下的有限多个素理想 $p$，我们选取 $alpha in I$，使得 $ord_p(nrd(alpha))$ 最小；于是 $nrd(alpha)$ 生成 $nrd(I^((p)))$。由局部—整体字典，这有限多个元素生成 $nrd(I)$。□

*16.3.3.* 对于 $R$ 的素理想 $p$，有
$nrd(I)^((p)) = nrd(I^((p)))$，
因此由格的局部—整体性质（引理 9.4.6），
#eqn("16.3.4")[$nrd(I) = sum_p nrd(I)^((p)) = sum_p nrd(I^((p))).$]*16.3.5.* 如果 $I$ 是由 $alpha in I$ 生成的主 $R$-格，那么 $nrd(I) = nrd(alpha)R$；更一般地，如果 $I$ 是一个 $R$-格且 $alpha in B^times$，那么
$nrd(alpha I) = nrd(alpha)nrd(I)$（习题 16.4）。

现在设 $I,J$ 是格。那么
$nrd(I J) supset.eq nrd(I)nrd(J)$。
然而，等号未必成立，下面的例子说明了这一点。

*例 16.3.6.* $nrd(I J) = nrd(I)nrd(J)$ 并不总是成立。例如，若 $a in R$ 既非零也不是单位，则
$
I = mat(a R, R; a R, R)
$
和
$
J = mat(a R, a R; R, R)
$
是 $M_2(F)$ 中的 $R$-格，并且 $nrd(I) = nrd(J) = a R$；但是 $I J = M_2(R)$，所以 $nrd(I J) = R$。

我们有
$O_R(J) = M_2(R) = O_L(I)$，
因此 $J$ 与 $I$ 相容，并且
$nrd(J I) = a^2 R = nrd(J)nrd(I)$；
但是
$
O_R(I) = mat(R, a^(-1)R; a R, R)
$
而
$
O_L(J) = mat(R, a R; a^(-1)R, R),
$
所以 $I$ 与 $J$ 不相容。

例 16.3.6 中出现的问题在于：对于非交换环，乘积不像对于交换环那样性质良好；我们需要使 $I$ 与 $J$ 之间的元素彼此匹配。

*引理 16.3.7.* 假设 $I$ 与 $J$ 相容，并且 $I$ 或 $J$ 至少有一个是局部主的。那么
$nrd(I J) = nrd(I)nrd(J)$。

*证明.* 由范数的局部—整体性质（16.3.4），以及局部化与乘法交换，即对于所有（有限生成的）$R$-模 $a,b subset.eq F$，有
$(a b)^((p)) = a^((p))b^((p))$，
我们可以进行局部化，并假设 $I$ 或 $J$ 是主的。

假设 $I$ 是（右）主的。令 $I = alpha O$，其中
$alpha in B$，且
$O = O_R(I) = O_L(J)$。
那么
$
I J = (alpha O)J = alpha(O J) = alpha J,
$
因此由 16.3.5，
$nrd(I J) = nrd(alpha)nrd(J) = nrd(I)nrd(J)$。
$J$ 为主的情形同理。□

主格可由约化范数如下刻画。

*引理 16.3.8.* 设 $I$ 是局部主的，且 $alpha in I$。那么 $alpha$ 生成 $I$，当且仅当
$nrd(alpha)R = nrd(I)$。

*证明.* 如果 $I = alpha O$，则由引理 16.3.7，
$nrd(I) = nrd(alpha)R$。

反过来，令 $O = O_R(I)$。我们要证明 $I = alpha O$，并且已知 $I supset.eq alpha O$。要证明两者相等，只需逐局部证明，因此可以假设 $I = beta O$。于是 $alpha = beta mu$，其中 $mu in O$，并且
$nrd(alpha) = nrd(beta mu) = nrd(beta)nrd(mu)$。
根据假设，$nrd(mu) in R^times$，因而 $mu in O^times$，所以 $beta O = alpha O$。□

== 16.4　代数范数与绝对范数

理想的约化范数与其代数范数相关如下。我们继续假设 $B$ 是半单的，因此左范数与右范数的定义相同。

*定义 16.4.1.* $I$ 的（代数）范数 $Nm_(B|F)(I)$ 是由集合
${Nm_(B|F)(alpha) : alpha in I}$
生成的 $F$ 的 $R$-子模。

*注 16.4.2.* 代数范数的定义必然依赖于 $R$ 的选择；事实上，$I$ 是一个 $R$-格。

*命题 16.4.3.* 以下各条件等价：

（i）$I$ 是局部主的；

（ii）$Nm_(B|F)(I) = [O_L(I) : I]R$；以及

（iii）$Nm_(B|F)(I) = [O_R(I) : I]R$。

如果 $B$ 是单代数且 $dim_F B = n^2$，那么它们还等价于

（iv）$nrd(I)^n = [O_L(I) : I]R$；

（v）$nrd(I)^n = [O_R(I) : I]R$。

*证明.* 令 $O = O_L(I)$。对 $alpha in I$，右乘 $alpha$ 给出一个 $R$-模同构
$O arrow.r O a l p h a$（这是两个自由 $R$-模之间的换基），因此由引理 9.6.4，
$[O : O a l p h a]R = det(alpha)R = Nm_(B|F)(alpha)R$，
其中把 $alpha in End_F(B)$ 来看。

现在证明（i）$arrow.l.r$（ii）。可以假设 $R$ 是局部环，从而 $R$ 是离散赋值环。对所有 $alpha in I$，都有以下等式：
#eqn("16.4.4")[$[O : I]R [I : O a l p h a]R = [O : O a l p h a]R = Nm_(B|F)(alpha)R.$]
为证明（i）$arrow.r$（ii），若 $I = O a l p h a$，则
$Nm_(B|F)(I) = Nm_(B|F)(alpha)R$，
所以在式 (16.4.4) 中约去 $[I : O a l p h a]R = R$，便得到（ii）。

为证明（ii）$arrow.r$（i），假设
$Nm_(B|F)(I) = [O : I]R$。
取 $alpha in I$，使得 $Nm_(B|F)(alpha)$ 的赋值最小；则 $Nm_(B|F)(alpha)$ 生成 $Nm_(B|F)(I)$。由式 (16.4.4)，在等式两边约去 $[I : O a l p h a]R = R$，又因为 $O a l p h a subset.eq I$，所以得到 $I = O a l p h a$。右侧的论证类似，证明了（i）$arrow.l.r$（iii）。最后，由
$Nm_(B|F)(alpha) = nrd(alpha)^n$，
得到（iii）$arrow.l.r$（iv）；右侧同理。□

*16.4.5.* 回顾命题 16.4.3 的证明和 $R$-指标的定义，我们总有包含关系
$
Nm_(B|F)(I) supset.eq [O_L(I) : I]R
$
右侧也同样如此；由命题 16.4.3，等号成立当且仅当 $I$ 是局部主的。

为结束本节，在剩余部分我们假设 $F$ 是带赋值环 $R$ 的局部域，或是一个整体数域。于是约化范数还与绝对范数相关，后者是大小的一种绝对度量，具体如下。

*16.4.6.* 对于 $R$ 的分式理想 $a$，我们定义绝对范数 $N(a)$ 为
#eqn("16.4.7")[$N(a) := [R : a]_Z < infinity$]
其中指标取为阿贝尔群的指标，参见例 9.6.6。于是
$
N(a) = abs(Nm_(F|Q)(a)),
$
并且如果 $a subset.eq R$，则
$
N(a) = \#(R/a),
$
所以这种范数也称为计数范数。

我们把这个定义扩展到元素 $a in F^times$，规定 $N(a) := N(a R)$。

*16.4.8.* 类似地，如果 $I subset.eq B$ 是一个局部主的 $R$-格，我们定义 $I$ 的绝对范数为
#eqn("16.4.9")[$N(I) := [O_L(I) : I]_Z = [O_R(I) : I]_Z,$]
后一个等式是将 $R = Z$ 代入命题 16.4.3 得到的。如果 $I$ 是整的，那么
$
N(I) = \#(O_L(I)/I) = \#(O_R(I)/I).
$

$I$ 的绝对范数通过下式与 $R$ 上的绝对范数相容：
$
N(I) = [O_R(I) : I]_Z = [R : Nm_(B|F)(I)]_Z = N(Nm_(B|F)(I)).
$

如果 $B$ 是单代数且 $dim_F B = n^2$，则
#eqn("16.4.10")[$N(I) = N(Nm_(B|F)(I)) = N(op("nrd")(I))^n$]。


*注 16.4.11.* 绝对范数也可以对整体函数域定义，但不存在如上所述的规范“整数环”。

== 16.5　可逆格

现在我们可以研究可逆格的类。设 $I subset.eq B$ 是一个 $R$-格。

#defn("16.5.1")[
  称 $I$ 是可逆的，如果存在一个 $R$-格 $I' subset.eq B$，使得 $I'$ 是 $I$ 的一个（双边）逆元，即
  #eqn("16.5.2")[$I I' = O_L(I) = O_R(I') quad "and" quad I' I = O_L(I') = O_R(I)$]。
  ]


特别地，式 (16.5.2) 中的两个乘积都是相容的。

*16.5.3.* 如果 $I,J$ 是可逆格且 $I$ 与 $J$ 相容，则 $I J$ 是可逆的（习题 16.10）。

*16.5.4.* 如果 $I$ 是主格，则 $I$ 是可逆的：若 $I = O alpha$，其中 $alpha in B^times$，并且 $O = O_L(I)$，则 $I' = alpha^(-1) O$ 满足
$ I I' = (O alpha)(alpha^(-1) O) = O(alpha alpha^(-1))O = O O = O $，
因此 $I'$ 是一个右逆元；而
$ I' I = (alpha^(-1) O)(O alpha) = alpha^(-1) O alpha = O_R(I) $，
所以 $I'$ 也是一个左逆元。

逆元的一个候选者自然地出现了。如果 $I I' = O_L(I)$ 且 $I' I = O_R(I)$，那么 $I I' I = I$。

#defn("16.5.5")[
  我们将 $I$ 的拟逆定义为
  #eqn("16.5.6")[$I^(-1) := { alpha in B : I alpha I subset.eq I }$]。
  ]


#lem("16.5.7")[
  以下陈述成立。

  (a) 拟逆 $I^(-1)$ 是一个 $R$-格，并且
  $I I^(-1) I subset.eq I$。

  (b) 如果 $O$ 是一个 $R$-序，则 $O^(-1) = O$。
]

*证明.* (a) 的证明与引理 10.2.7 的证明相同，而包含关系由 $I^(-1)$ 的定义得到。对于 (b)，如果 $alpha in O$，则由于 $O$ 是一个序，有 $O alpha O subset.eq O$；反过来，如果 $O alpha O subset.eq O$，则在左边和右边分别取 $1 in O$，即可推出 $alpha in O$。$square$

现在我们把拟逆视为逆元。

#prop("16.5.8")[
  以下陈述等价：

  (i) $I^(-1)$ 是 $I$ 的一个（双边）逆元；

  (ii) $I^(-1) I = O_R(I)$ 且 $I I^(-1) = O_L(I)$；

  (iii) $I$ 是可逆的；

  (iv) 存在一个相容的乘积 $I I^(-1) I = I$，并且 $1 in I I^(-1)$ 以及 $1 in I^(-1) I$。
]

*证明.* 蕴含 (i) $arrow.r$ (ii) 是显然的。对于 (ii) $arrow.r$ (i)，我们需要检查乘积的相容性：由于 $I^(-1) I = O_R(I)$，有 $O_L(I^(-1)) subset.eq O_R(I)$；从另一方向可以得到另一个包含关系，因此二者相等。

蕴含 (i) $arrow.r$ (iii) 是显然的。对于 (iii) $arrow.r$ (i)，设 $I'$ 是 $I$ 的一个逆元。于是 $I = I I' I$，由定义可知 $I' subset.eq I^(-1)$。因此
$ I subset.eq I I^(-1) I subset.eq I $，
全都取等号。在左边和右边分别乘以 $I'$，得到
$ I^(-1) = (I' I) I^(-1) (I I') = I' I I' = I' $。

同样，蕴含 (i) $arrow.r$ (iv) 是立即的。为证明 (iv) $arrow.r$ (ii)，我们需要证明 $I I^(-1) = O_L(I)$ 以及 $I^(-1) I = O_R(I)$；这里只证明前者。由相容性，
$O_R(I^(-1)) = O_L(I) = O$。
若 $I I^(-1) = J$，则
$J = I I^(-1) = O(I I^(-1))O = O J O$，
所以 $J subset.eq O$ 是一个包含 $1$ 的 $O$ 的双边理想，从而 $J = O$。$square$

可逆性是一个局部性质，这正如我们所预期的那样。

#lem("16.5.9")[
  $I$ 可逆，当且仅当对所有素理想 $p$，$I_(p)$ 可逆。
]

*证明.* 我们使用命题 16.5.8(iv)：当且仅当对所有素理想 $p$，
$ (I I^(-1) I)_(p) = I_(p) (I^(-1))_(p) I_(p) = I_(p)$，
才有 $I I^(-1) I = I$；例如，当且仅当
$1 in I I^(-1)$，才有 $1 in I_(p) (I^(-1))_(p)$。$square$

#cor("16.5.10")[
  如果 $I$ 是局部主的，则 $I$ 是可逆的。
]

*证明.* 结合 16.5.4 与引理 16.5.9。$square$

当一个可逆格与另一个格作相容乘积时，左序（以及右序）的取法保持不变，具体如下。

#lem("16.5.11")[
  如果 $I$ 与 $J$ 相容且 $J$ 可逆，则
  $O_L(I J) = O_L(I)$。
]

*证明.* 总有 $O_L(I) subset.eq O_L(I J)$（即使 $J$ 不可逆也成立）。为证明另一个包含关系，设 $alpha in O_L(I J)$，于是 $alpha I J subset.eq I J$。乘以 $J^(-1)$，得到 $alpha I subset.eq I$，所以 $alpha in O_L(I)$。$square$

最后，并非每个格都是可逆的；手边有一些反例是有帮助的（另见习题 16.12）。

#ex("16.5.12")[
  设 $p in bb(Z)$ 是素数。令
  $B := (p,p)_(bb(Q))$，
  并令
  $O := bb(Z) plus p bb(Z)i plus p bb(Z)j plus bb(Z)i j$，
  $I := p^2 bb(Z) plus bb(Z)i plus bb(Z)j plus bb(Z)i j$。

  则 $O subset B$ 是一个序，并且 $O_L(I) = O_R(I) = O$。我们计算得到
  #eqn("16.5.13")[$I^(-1) = p bb(Z) plus bb(Z)i plus bb(Z)j plus bb(Z)i j$]
  以及
  #eqn("16.5.14")[$O_L(I^(-1)) = O_R(I^(-1))
    = bb(Z) + frac(1,p) bb(Z)i + frac(1,p) bb(Z)j + p bb(Z)i j
    = bb(Z) + p^(-1) O$]。
  ]

  因而在乘积
  #eqn("16.5.15")[$I I^(-1) = I^(-1) I
    = p bb(Z) plus p bb(Z)i plus p bb(Z)j plus bb(Z)i j
    s u b s e t n e q O$]
  中，我们看到 $I$ 不可逆，并且该乘积不相容。

  从另一种角度看，我们有 $bar(I) = I$；而在相容乘积
  #eqn("16.5.16")[$I^2 = I bar(I) = I I
    = p bb(Z) plus p bb(Z)i plus p bb(Z)j plus bb(Z)i j$]
  中，有 $i,j in O_L(I^2) = O_R(I^2)$，但 $i,j n o t i n O$；因此根据引理 16.5.11，$I$ 不可逆。事实上，
  $O_L(I^2) = O_R(I^2) = p^(-1) I^2 = bb(Z) + p^(-1) O$。


最后，在理想的语境中讨论可逆性时，给左序和右序作如下标记将很方便。

#defn("16.5.17")[
  设 $O,O' subset.eq B$ 是 $R$-序，且 $I$ 是一个分式 $O,O'$-理想。称 $I$ 是可逆的，如果 $I$ 作为格是可逆的，并且 $I$ 是饱和的（即 $O = O_L(I)$ 且 $O' = O_R(I)$）。
]

*16.5.18.* 定义 16.5.17 中要求 $I$ 饱和是很重要的：我们必须在左序和右序上工作，而不能在某个更小的序上工作。事实上，如果 $I$ 作为一个 $R$-格是可逆的，那么它作为一个分式 $O_L(I),O_R(I)$-理想是可逆的，但对于任何严格更小的序都不是如此。若 $I'$ 是一个 $R$-格，且对于某个 $O subset.eq O_L(I)$ 有 $I I' = O$，则在左边用 $O_L(I)$ 乘以等式两边，得到
$O = I I' = O_L(I) I I' = O_L(I) O = O_L(I)$，
右边的情形相同。换言之，如果我们要通过标记左右作用来称一个分式理想为可逆理想，那么就要求这些标记确实是使逆元成立的实际序。

*注 16.5.19.* 式 (16.1.1) 揭示了二次序的不可逆模所面临的“真正问题”：作为一个阿贝尔群，
$ f = f bb(Z) + f sqrt(d) bb(Z) = f dot S(d)$，
所以 $f$ 是主理想，从而作为 $S(d)$ 的理想当然是可逆的——但作为较小序 $S(d)$ 的理想则不是。更一般地，如果 $a subset K = bb(Q)(sqrt(d))$ 是 $K$ 中的一个格（秩为 $2$ 的自由 $bb(Z)$-模），我们将其乘子环定义为
$S(a) := {x in K : x a subset.eq a}$；
环 $S(a)$ 是 $K$ 的一个序，因此也称为 $a$ 的序。在上述例子中，
$S(f) = S(f (bb(Z) + sqrt(d) bb(Z))) = S(d) s u p e r s e t S(d)$。
事实证明，$K$ 中的每个格都是其乘子环的理想，并且作为该环的理想是可逆的 [Cox89, Proposition 7.4]；这一陈述在复乘法理论中发挥着重要作用。（有时，如果理想 $a subset.eq S$ 满足 $S = S(a)$，则称 $a$ 是 proper 或 regular；这两个术语在数学中都有多种含义，所以我们通常不采用这一概念。）

遗憾的是，不同于二次情形，并非每个格 $I subset B$ 都是其左序上的左模投射的：这是必要条件，但并不充分。第 24 章将对具有如下性质的序 $O$ 进行分类：每个满足 $O_L(I) = O$ 的格 $I$ 都是一个 $O$-模投射模；这些序就是戈伦斯坦序。

*注 16.5.20.* 可逆格在其对应的左序和右序之间导出一个莫里田等价：见注 7.2.20。

== 16.6　带标准对合的可逆性

在第 16.6 节中，我们遵循 Kaplansky [Kap69]，考察存在标准对合时的可逆性。本章的主要结果如下。

#thm("16.6.1", title: [主定理])[
  设 $R$ 是一个戴德金整环，其分式域为 $F$；设 $B$ 是一个带标准对合的有限维 $F$-代数。则一个 $R$-格 $I$ 可逆，当且仅当 $I$ 是局部主的。
]

*注 16.6.2.* 我们可以放宽 $R$ 是戴德金整环这一假设，转而在普吕弗整环上工作；普吕弗整环是戴德金整环在非诺特情形下的推广。

我们已经看到（推论 16.5.10），主定理 16.6.1 中的蕴含关系 $(arrow.r)$ 在没有标准对合这一假设时也成立；逆向蕴含是本节的主题。一般而言，如果去掉这一假设，该蕴含不再成立（但当 $B$ 交换时又重新成立）；见习题 16.18(a)。

*注 16.6.3.* $R$ 是戴德金整环这一假设的来源如下：如果 $a subset.eq R$ 作为 $R$-模不可逆，且 $O subset.eq B$ 是一个 $R$-序，那么 $a O$ 作为 $R$-格不可逆。为了使这里的论证尽可能简单，我们希望所有（非零）理想 $a subset.eq R$ 都可逆，而这等价于要求 $R$ 是戴德金整环（见第 9.2 节）。

在本节中，始终设 $R$ 是分式域为 $F$ 的戴德金整环，设 $B$ 是有限维 $F$-代数，并设 $I subset B$ 是一个 $R$-格。本节中下面的概念将会很有用。

#defn("16.6.4")[
  如果 $1 in I$ 且 $op("nrd")(I) subset.eq R$，则称 $I$ 是一个半序。]

（对于半序 $I$，由于 $1 in I$，必有 $nrd(I)=R$。）

#lem("16.6.5")[一个 $R$-格 $I$ 是半序，当且仅当 $1 in I$ 且 $I$ 中每个元素都在 $R$ 上整。]

*证明.* 对于 $alpha in I$，$alpha$ 在 $R$ 上整，当且仅当 $op("trd")(alpha) in R$ 且 $op("nrd")(alpha) in R$（由推论 10.3.6，因为 $R$ 整闭），当且仅当 $op("nrd")(alpha) in R$ 且
$op("nrd")(alpha + 1) = op("nrd")(alpha) + op("trd")(alpha) + 1 in R$。□

特别地，由引理 16.6.5 可知，序是半序（由推论 10.3.3）；我们将看到，半序的性质与序足够相似，因此可以从其结构推出局部主性。

*16.6.6.* 令 $overline(I) := {overline(alpha) : alpha in I}$。则 $overline(I)$ 是 $B$ 中的一个 $R$-格。若 $I,J$ 是 $R$-格，则 $overline(I J)=overline(J)overline(I)$（即使此乘积不相容）。

若 $I$ 是半序，则 $overline(I)=I$（习题 16.15）。特别地，若 $O$ 是 $R$-序，则 $overline(O)=O$。

#lem("16.6.7")[我们有 $O_L(I)=O_R(overline(I))$ 且 $O_R(I)=O_L(overline(I))$。]

*证明.* 有 $alpha in O_L(I)$，当且仅当 $alpha I subset.eq I$，当且仅当 $I overline(alpha)=overline(alpha)I subset.eq I$，当且仅当 $overline(alpha) in O_R(I)$，当且仅当 $alpha in overline(O_R(I))=O_R(overline(I))$。□

#cor("16.6.8")[若 $I$ 是半序，则 $O_L(I)=O_R(I)$。]

*证明.* 在引理 16.6.7 中取 $I=overline(I)$ 即可。□

由引理 16.6.7，标准对合给出了满足 $O_L(I)=O$ 的格 $I$ 与满足 $O_R(I)=O$ 的格之间的一个双射。

*16.6.9.* 假设 $R$ 是一个离散赋值环（例如，将 $R$ 在素理想 $p$ 处局部化所得的环）。我们将说明如何把主定理 16.6.1 的证明归结为半序的情形。

由于 $R$ 是离散赋值环，分式 $R$-理想 $op("nrd")(I) subset.eq R$ 是主理想，由一个赋值最小的元素生成：取 $alpha in I$，使其约化范数达到这个最小值。于是，$R$-格 $J=alpha^(-1)I$ 满足 $1 in J$ 且 $op("nrd")(J)=R$。因此 $J$ 是半序，并且 $J$ 局部主，当且仅当 $I$ 局部主。

*证明主定理 16.6.1.* 证明归功于 Kaplansky [Kap69, Theorem 2]。该命题是局部的；局部化后，我们可以假设 $R$ 是一个离散赋值环。由 16.6.9，可归结为 $I$ 是半序的情形。特别地，$1 in I$。设 $alpha_1, dots, alpha_n$ 是 $I$ 的一个 $R$-基。

我们断言
#eqn("16.6.10")[$I^(n+1)=I^n$]

由于 $1 in I$，有 $I^n subset.eq I^(n+1)$。因此，只需证明 $I$ 的 $n+1$ 个基元素的乘积属于 $I^n$。由抽屉原理，这些元素中必有一个重复项 $alpha_i$。回忆公式（4.2.16）：
#eqn("16.6.11")[$alpha beta + beta alpha = op("trd")(beta) alpha + op("trd")(alpha) beta - op("trd")(alpha beta)$]

===== PDF PAGE 282 =====

对所有 $alpha,beta in B$ 均成立。我们可以利用此关系将重复元素的第二个出现项“推移”到与其对应项相邻；代价是产生一些属于 $I^n$ 的项。更确切地说，在 $R$-模 $I^2/I$ 中，由（16.6.11）可得
$alpha_i alpha_j equiv -alpha_j alpha_i (mod I)$
对所有 $i,j$ 均成立；因此，在 $I^(n+1)/I^n$ 中，
$mu(alpha_i alpha_j)nu equiv -mu(alpha_j alpha_i)nu (mod I^n)$
对所有适当的基元素乘积 $mu,nu$ 均成立。因此，不妨设重复项 $alpha_i$ 相邻；但此时 $alpha_i$ 满足一个二次方程，且
$alpha_i^2=op("trd")(alpha_i)alpha_i-op("nrd")(alpha_i) in I$，
故该乘积实际上属于 $I^n$，断言得证。

现在假设 $I$ 可逆；我们要证明 $I$ 是主的。由等式 $I^(n+1)=I^n$，在等式两边乘以 $(I^(-1))^n$，得到 $I=O=O_L(I)=O_R(I)$。特别地，$I$ 是由 $1$ 生成的主格。□

上述证明立即推出以下推论。

#cor("16.6.12")[一个 $R$-格 $I$ 是 $R$-序，当且仅当 $1 in I$、$I$ 的每个元素均为整元素，且 $I$ 可逆。特别地，可逆半序是序。]

最后给出两个推论。

*16.6.13.* 设 $I,J$ 是可逆的 $R$-格，且 $I$ 与 $J$ 相容。则
$op("nrd")(I J)=op("nrd")(I)op("nrd")(J)$，
因为只需局部验证；而局部地，$I$ 和 $J$ 均为主格，此时该结论已由引理 16.3.7 证明。

*16.6.14.* 在存在标准对合时，我们可以用另一种方式表示逆：若 $I$ 可逆，则
$ I overline(I)=op("nrd")(I)O_R(I) quad "and" quad overline(I)I=op("nrd")(I)O_L(I) $
局部验证即可（此时通过计算一个局部生成元的范数，结论立即成立）。由于 $op("nrd")(I)$ 是分式 $R$-理想，因而可逆（$R$ 是戴德金整环），故若 $I$ 可逆，则
$I^(-1)=overline(I)op("nrd")(I)^(-1)$。

鉴于 16.6.14，下面这个重要命题自然成立。

#prop("16.6.15")[设 $B$ 是 $F$ 上的四元数代数，且 $I subset B$ 是一个 $R$-格。则下列结论成立。

(a) 有 $I overline(I)=op("nrd")(I)O$，其中 $O subset B$ 是一个满足 $O_L(I) subset.eq O$ 的 $R$-序；类似地，$overline(I)I=op("nrd")(I)O'$，其中 $O_R(I) subset.eq O'$。

(b) 若 $O_L(I)$ 或 $O_R(I)$ 中任一个是极大序，则 $I$ 可逆，且 $O_L(I)$ 和 $O_R(I)$ 均为极大序。]

*证明.* 我们沿用 Kaplansky 的证明 [Kap69, Theorems 6–7]。同样可以假设 $R$ 是一个离散赋值环，且 $I$ 是半序，因此 $1 in I$、$op("nrd")(I)=R$，并且 $overline(I)=I$。

先证明 (a)。我们需要证明 $I^2$ 是一个序。我们已在（16.6.10）中证明，无须额外假设便有 $I^3=I^4$；当 $B$ 是四元数代数时，我们将把它加强为 $I^2=I^3$，于是 $(I^2)^2=I^4=I^2$，从而 $I^2$ 对乘法封闭，因此是一个 $R$-序。

令 $J=I^3$；则 $J^2=(I^3)^2=I^6=I^3=J$，故 $J$ 是一个 $R$-序。

令 $p$ 为 $R$ 的极大理想，并考虑 $k=R/p$ 上的四维代数 $J/p J$。$I/p I subset.eq J/p J$ 是一个包含 $1$ 的 $k$-子空间。若 $(I/p I)^2=I/p I$，则由维数可知，这与 $(I/p I)^3=J/p J$ 矛盾；因此 $(I/p I)^2 sup I/p I$。若 $dim_k(I/p I) le 2$，则 $I/p I$ 是一个真 $k$-子代数，这是不可能的。因此 $dim_k(I/p I) ge 3$，且 $dim_k((I/p I)^2) ge 4$，故 $(I/p I)^2=J/p J$。由中山引理可得 $I^2=J=I^3$。包含关系直接成立，例如 $O_L(I) subset.eq O_L(I I)=O_L(O)=O$。

对于 (b)，由 (a) 可知，利用极大性有 $O=O_L(I)$，右侧同理。又由于 $I$ 是半序，由推论 16.6.8 得
$ I overline(I)=O_L(I)=O_R(I)=overline(I)I $，
故由定义，$I$ 的逆为 $overline(I)$。□

== 16.7　单边可逆性

本节暂停讨论单边可逆性的概念。我们先重述记号：$R$ 是一个戴德金整环，$F=op("Frac")(R)$，$B$ 是一个有限维 $F$-代数，且 $I subset B$ 是一个 $R$-格。

#defn("16.7.1")[$I$ 称为右可逆的，如果存在一个 $R$-格 $I' subset B$（称为右逆），使得乘积 $I I'$ 相容且 $I I'=O_L(I)$。

右分式 $O$-理想 $I$ 称为右可逆的，如果 $I$ 右可逆且饱和（参见 16.5.18）。]

类似地定义左可逆和左逆。应用引理 16.5.9 中的相同论证可知，单边可逆性是一个局部性质。

#rem("16.7.2")[对于环，元素的（左或）右逆未必唯一，尽管双侧逆必定唯一。类似地，对于一般格，左可逆并不蕴含右可逆，因此单边概念可能有些棘手：参见习题 16.18(b)。]

#rem("16.7.3")[在可逆性的定义中，相容性条件很重要，否则会出现平凡情形。考虑例 16.3.6：我们有 $I J=M_2(R)=O_L(I)$；若对任意非零 $b in R$，令
$J=mat(b R,b R; R,R)$，
则等式 $I J=M_2(R)$ 仍然成立。并非每位作者都要求在（单边）可逆性的定义中加入相容性条件。

右逆的一个自然候选者随之出现：若 $I I'=O_L(I)$，则 $I'$ 将 $I$ 映到 $O_L(I)$ 中。回忆冒号格的定义（定义 15.6.11）。令 $I':=(O_L(I):I)_R$。按定义，$I I' subset.eq O_L(I)$；然而一般而言等号不一定成立，且该乘积也未必相容。类似地，由于 $I I^(-1)I subset.eq I$，有 $I I^(-1) subset.eq O_L(I)$，但等号仍不一定成立。

命题 16.5.8 的单边版本同样成立。]

===== PDF PAGE 284 =====

#prop("16.7.4")[下列条件等价：

(i) $I^(-1)$ 是 $I$ 的右逆；

(ii) $I$ 右可逆；

(iii) 存在相容的乘积 $I I^(-1)I=I$，且 $1 in I I^(-1)$。

左侧也有类似的等价条件。]

*证明.* 这只是命题 16.5.8 证明的单边限制。例如，为证明 (ii) $arrow.r$ (i)，总有 $I I^(-1)I subset.eq I$，故 $I I^(-1) subset.eq O_L(I)$；若 $I'$ 是 $I$ 的右逆，则 $I I'I=O_L(I)I=I$，且 $I' subset.eq I^(-1)$，因此 $I I^(-1) supset.eq I I'=O_L(I)$。于是 $I I^(-1)=O_L(I)$，且 $I^(-1)$ 是 $I$ 的右逆。□

然而，回到上一节的情形，我们可以证明单边可逆性与双侧可逆性等价。

#lem("16.7.5")[假设 $B$ 有标准对合。则 $R$-格 $I$ 左可逆，当且仅当 $I$ 右可逆，当且仅当 $I$ 可逆。]

*证明.* 我们证明若 $I$ 右可逆，则 $I$ 左可逆；其他蕴含关系类似。局部化后，可归结为 $R$ 是一个离散赋值环的情形。由 16.6.9 的结果，可假设 $I$ 是半序，从而 $O_L(I)=O_R(I)=O$ 且 $overline(I)=I$。设 $I I'=O$。则 $overline(I')I=O=overline(O)$，并且 $overline(I')$ 与 $I$ 相容，因为
$O=O_R(I)=O_L(overline(I'))=O_R(overline(I'))$，
所需结论得证。□

#cor("16.7.6")[假设 $R$ 是戴德金整环，且 $B$ 有标准对合。则 $R$-格 $I$ 存在右逆 $I'$ 满足 $I I'=O_L(I)$，当且仅当 $I'=(O_L(I):I)_R=I^(-1)$。

左逆也有类似结论；特别地，这说明右逆必定唯一。]

*证明.* 蕴含关系 $(R i g h t a r r o w)$ 显然，故证明 $(L e f t a r r o w)$。令 $O=O_L(I)$。则
$O=I I' subset.eq I(O:I)_R subset.eq O$，
故必为等号，并且 $I I'=I(O:I)_R$。由 16.7.5，$I$ 可逆；在等式两边乘以 $I^(-1)$，得到 $I'=(O:I)_R$。□

我们将本节的结果汇总为以下定理。

#thm("16.7.7", title: [主定理])[$R$ 是一个戴德金整环，$F=op("Frac")(R)$，$B$ 是 $F$ 上的四元数代数，且 $I subset B$ 是一个 $R$-格。则下列条件等价：

(i) $I$ 局部主；

(ii) $I$ 可逆；

(iii) $I$ 左可逆；

(iii') $I$ 右可逆；]

(iv) $op("nrd")(I)^2 = [O_L(I) : I]_R$；且  
(iv′) $op("nrd")(I)^2 = [O_R(I) : I]_R$。

*证明.* 主定理 16.6.1 证明了 (i) 与 (ii) 等价。对于 (ii)、(iii) 与 (iii′) 的等价性，应用引理 16.7.5。最后，命题 16.4.3 给出了 (i)、(iv) 与 (iv′) 的等价性。□

== 16.8　可逆性与余不同

本章最后，我们继续讨论尚未完成的一个主题：不同与余不同。

#defn("16.8.1")[我们定义 $O$ 的不同为余不同的拟逆：
$
op("diff")(O) := op("codiff")(O)^(-1) = {alpha in B : O^s h a r p alpha O^s h a r p subset O^s h a r p}.
$]

#lem("16.8.2")[$op("diff")(O)$ 是一个整的双边 $O$-理想。]

*证明.* 由引理 15.6.16，$O O^s h a r p O = O^s h a r p$，因此若 $alpha in op("diff")(O)$，则
$
O^s h a r p (O alpha O) O^s h a r p = O^s h a r p alpha O^s h a r p = O^s h a r p,
$
故 $op("diff")(O)$ 是一个双边 $O$-理想。为证明 $op("diff")(O) subset O$，参照引理 15.6.2，从 $O^s h a r p alpha O^s h a r p subset O^s h a r p$ 出发，取 $1 in O^s h a r p$，得到 $alpha O^s h a r p subset O^s h a r p$，于是
$
(alpha O^s h a r p)^s h a r p = (O^s h a r p)^s h a r p alpha^(-1) supset (O^s h a r p)^s h a r p.
$
由引理 15.6.5，$(O^s h a r p)^s h a r p = O$，故 $O alpha^(-1) supset O$，从而 $O alpha subset O$；再取 $1$，便得 $alpha in O$。□

*16.8.3.* 若 $op("codiff")(O)$ 局部主（见第 16.2 节），则 $op("diff")(O)$ 也局部主；由命题 16.4.3，
$
op("Nm")_(B|F)(op("diff")(O)) = [O : op("diff")(O)]_R = [op("codiff")(O) : O]_R = op("disc")(O);
$
因此，若进一步假设 $B$ 是四元数代数，则

#eqn("16.8.4")[$op("nrd")(op("diff")(O)) = op("disc")_"rd"(O).$]

根据余不同可以判定理想的可逆性 [Fad65, 命题 24.1]。

#prop("16.8.5")[若 $op("codiff")(O)$ 是右可逆的，则所有给定的左分式 $O$-理想都是右可逆的。类似地，若 $op("codiff")(O)$ 是左可逆的，则所有给定的右分式 $O$-理想都是左可逆的。]

*证明.* 首先回顾几项事实：由推论 15.6.13，
$
(I I^s h a r p)^s h a r p = O_L(I) = O.
$
根据命题 15.6.6，乘积 $I I^s h a r p$ 是相容的。由引理 15.6.5，$I I^s h a r p = O^s h a r p = op("codiff")(O)$。

现在，根据可逆性假设，$O^s h a r p (O^s h a r p)^(-1) = O_L(O^s h a r p) = O$ 是相容乘积。因此乘积 $I^s h a r p (O^s h a r p)^(-1)$ 相容，并且

#eqn("16.8.6")[$I (I^s h a r p (O^s h a r p)^(-1)) = (I I^s h a r p)(O^s h a r p)^(-1) = O^s h a r p (O^s h a r p)^(-1) = O.$]

右侧的情形可用类似论证证明。□

由命题 16.8.5 可得到以下推论，它用不同来表述。

#cor("16.8.7")[设 $B$ 带有标准对合。则以下条件等价：

(i) $op("codiff")(O)$ 可逆；

(ii) $op("diff")(O)$ 可逆；

(iii) 所有给定的左分式 $O$-理想 $I$ 都可逆，且其逆为 $I^(-1) = I^s h a r p op("diff")(O)$；以及

(iii′) 所有给定的右分式 $O$-理想 $I$ 都可逆，且其逆为 $I^(-1) = op("diff")(O) I^s h a r p$。]

*证明.* 结合命题 16.8.5、式 (16.8.6)、引理 16.7.5 与推论 16.7.6 即得。□

最后给出一个判定可逆性的准则；本书后文不会用到它。

#prop("16.8.8", title: [勃兰特可逆性判据])[设 $I subset B$ 是一个 $R$-格。那么 $I$ 可逆，当且仅当
$
op("nrd")(I^s h a r p) op("disc")_"rd"(I) subset op("nrd")(I).
$]

*证明.* 参见 Kaplansky [Kap69, 定理 10] 或 Brzezinski [Brz82, 定理 3.4]。□

== 习题

除非另有说明，在以下习题中，设 $R$ 是分式域为 $F$ 的 Dedekind 整环，$B$ 是有限维 $F$-代数，且 $I subset B$ 是一个 $R$-格。

#exer("16.1")[设 $d in ZZ$ 是非平方判别式，并令 $S(d) = ZZ[(d + sqrt(d))/2]$ 为判别式为 $d$ 的二次环。

(a) 设 $d = d_K f^2$，其中 $f > 1$。证明 $S(d)$ 的理想 $(f, sqrt(d))$ 不可逆。

(b) 考虑 $d = -12$，并令 $S = S(-12) = ZZ[sqrt(-3)]$。证明 $S$ 的每个可逆理想都是主理想（因此 $S$ 的类数为 $1$），但 $S$ 不是主理想整环。]

#exer("16.2")[▷ 证明，若 $I = O_L(I) alpha$，其中 $alpha in B^times$，则 $O_R(I) = alpha^(-1) O_L(I) alpha$。]

#exer("16.3")[▷ 设 $J$ 是 $B$ 中的一个 $R$-格，且 $mu in B^times$。证明 $mu J = J$ 当且仅当 $mu in O_L(J)^times$。]

#exer("16.4")[▷ 设 $alpha in B$。证明 $op("nrd")(alpha I) = op("nrd")(alpha) op("nrd")(I)$。由此推出，若 $I$ 是由 $alpha in I$ 生成的主 $R$-格，则 $op("nrd")(I) = op("nrd")(alpha)R$。]

#exer("16.5")[设 $alpha_1, dots, alpha_n$ 生成 $I$ 作为 $R$-模。举出一个具体例子，说明 $op("nrd")(I)$ 未必由 $op("nrd")(alpha_i)$ 生成（参见引理 16.3.2）。此外，证明对一个 $R$-格 $I$，存在一组 $R$-模生成元 $alpha_i$，使得 $op("nrd")(I)$ 确实由 $op("nrd")(alpha_i)$ 生成。]

#exer("16.6")[▷ 设 $R$ 是 Dedekind 整环，且 $O subset B$ 是一个 $R$-序。设 $I$ 是一个局部主右分式 $O$-理想。证明 $I$ 可由两个元素作为右 $O$-理想生成；事实上，对任意非零的 $a in op("nrd")(I)$，都可写成 $I = a O + beta O$，其中 $beta in B^times$。]

#exer("16.7")[设 $F$ 是数域，$R subset F$ 是一个 $(ZZ"-")$-序，且 $a subset R$ 是非零理想。证明 $a$ 作为 $R$-模是投射模，当且仅当 $a$ 可逆，当且仅当 $a$ 局部主。[当 $R$ 是 Dedekind 整环时，这些条件都自动成立，见 9.4.5。]]

#exer("16.8")[若 $I, J subset B$ 是满足 $I subset J$ 的 $R$-格，是否必有 $I^(-1) supset J^(-1)$？]

#exer("16.9")[设 $I, J, K subset B$ 是 $R$-格。证明
$
((I : J)_L : K)_R = ((I : K)_R : J)_L.
$]

#exer("16.10")[▷ 设 $I, J subset B$ 是 $R$-格，且 $I$ 与 $J$ 相容。证明若 $I, J$ 都可逆，则 $I J$ 可逆，且 $(I J)^(-1) = J^(-1) I^(-1)$；但逆命题未必成立。]

#exer("16.11")[设 $I, J subset B$ 是 $R$-格，且 $J$ 可逆。证明 $(I : J)_L = I J^(-1)$，以及 $(I : J)_R = J^(-1)I$。]

#exer("16.12")[设 $p$ 是素数，令 $B = (p, p | QQ)$，且 $O := ZZ chevron.l i, j chevron.r = ZZ oplus ZZ i oplus ZZ j oplus ZZ i j$。

(a) 令 $I = {alpha in O : p mid op("nrd")(alpha)}$。证明 $I = p Z Z oplus ZZ i oplus ZZ j oplus ZZ i j$。

(b) 证明 $I = O i + O j$，$I$ 是双边 $O$-理想，且 $[O : I] = p$。

(c) 证明对所有 $alpha in I_(p)$，都有 $I_(p) ne O_(p) alpha$。[提示：证明若 $alpha in I$，则 $p^2 mid [O : O a l p h a]$。]

(d) 计算得 $O_L(I) = ZZ + ZZ i + ZZ j + ZZ(i j/p) s u p s e t n e q O$，并且 $I = O_L(I)i = O_L(I)j$。

(e) 计算 $op("codiff")(O)$ 和 $op("diff")(O)$，并证明它们可逆。

[参见 Lemurell [Lem2011, 注 6.4]。]]

#exer("16.13")[▷ 设 $K$ 是 $F$ 的可分二次域扩张，且 $I subset K$ 是一个 $R$-格。令 $O = O_L(I) = O_R(I)$。

(a) 证明 $I overline(I) = overline(I)I = op("nrd")(I)O$。[提示：仿照命题 16.6.15 进行论证。]

(b) 推出 $I$ 作为 $O$-模可逆。]

#exer("16.14")[证明，若 $I, J subset B$ 是局部主（因而可逆）的 $R$-格，则
$
[I : J]_R = [J^(-1) : I^(-1)]_R.
$]

#exer("16.15")[▷ 设 $B$ 是带有标准对合 $overline{( )}$ 的 $F$-代数。证明若 $I$ 是半序，则 $overline(I) = I$。]

#exer("16.16")[设 $R$ 是分式域为 $F$ 的 Dedekind 整环，$K supset F$ 是可分二次域扩张，且 $S$ 是 $K$ 中的一个 $R$-序。令 $S_K$ 为 $R$ 在 $K$ 中的整闭包。

(a) 证明存在唯一的理想 $f = f(S) subset S_K$（称为导子），使得 $S = R + f S_K$。

(b) 现在令 $b subset K$ 是一个分式 $S$-理想。证明以下条件等价：

(i) $b$ 是局部主 $S$-理想；

(ii) $b$ 作为分式 $S$-理想可逆，即存在分式理想 $b^(-1)$，使得 $bb^(-1) = S$（必有 $b^(-1) = (S : b)$）；]

#exer("16.17")[▷ 设 $O subset B$ 是一个 $R$-序。

(a) 设 $alpha in B^times$。证明 $I = O a l p h a$ 是一个格且 $O_L(I) = O_R(I) = O$，当且仅当 $alpha in B^times$ 且 $O a l p h a = alpha O$。推出满足 $O_L(I) = O_R(I) = O$ 的可逆双边主格 $I$ 构成一个群。

(b) 证明 $O$ 的正规化子
$
N_(B^times)(O) = {alpha in B^times : alpha O alpha^(-1) = O}
$
是由满足 $O a l p h a$ 为双边 $O$-理想的元素 $alpha in B^times$ 所生成的群。]

#exer("16.18")[以下例子出自 Kaplansky [Kap69, 第 220、221 页]。设 $R$ 是分式域为 $F$、极大理想为 $p = pi R$ 的离散赋值环（DVR）。

(a) 考虑 $B = Mat_3(F)$ 中的 $R$-格
$
I = mat(pi R, pi R, R; pi R, pi R, R; R, R, R).
$
证明 $I$ 可逆但不是主理想。

(b) 考虑 $B = Mat_3(F)$ 中的 $R$-格
$
I = mat(pi R, pi R, R; pi^2 R, pi^2 R, R; R, R, R).
$
证明 $I$ 左可逆但右不可逆。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/），该协议允许任何非商业性使用、分享、改编、分发及以任何媒介或格式复制本章，条件是适当注明原作者与来源、提供该知识共享许可协议的链接，并说明是否作过修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非材料的署名行另有说明。如果某项材料未包含在本章的知识共享许可协议中，且您拟进行的使用不受法律法规许可或超出了许可范围，则须直接向版权所有者取得许可。
