#import "../style.typ": *


= 第31章　选择性

上一章中，我们看到，二次序嵌入四元数代数的（共轭类）自然地分布在四元数序的属中；在应用中，我们希望比较一个属中各个序上的嵌入数目。这样的比较可以看作二次域嵌入局部—整体原理（命题 14.6.7）的一种强积分细化，而该原理属于阿尔伯特–布劳尔–哈塞–诺特定理这一更一般的框架。

本章相当技术性，初读时可以略过。为奖励坚持读下去的读者，我们将在本章末尾仿照 Vignéras 构造等谱但不同构的双曲黎曼流形。

== 31.1　选择性序

为了先一窥选择性究竟所指为何，我们开门见山地举例说明：一个二次序未必能等量地嵌入某个序的属中。

#ex("31.1.1")[令 $F := bb(Q)(sqrt(-5))$ 且 $R := bb(Z)_F = bb(Z)[sqrt(-5)]$。则 $op("Cl") R tilde.eq bb(Z)/2 bb(Z)$，非平凡类由理想 $frak(p) = chevron.l 2, 1 + sqrt(-5) chevron.r subset.eq bb(Z)_F$ 表示，且 $frak(p)^2 = 2 bb(Z)_F$。由类域论，希尔伯特类域 $K supset.eq F$ 是一个二次扩张，而由高斯的属理论，$K = F(sqrt(-1)) = F(sqrt(5))$。$K$ 的极大序为 $bb(Z)_K = bb(Z)_F[w]$，其中
$ w = sqrt(-1) = frac(1 + sqrt(5), 2) = frac(-1 + sqrt(-5), 2) $
满足 $w^2 - sqrt(-5) w - 1 = 0$，这是一个判别式为 $-5 + 4 = -1$ 的多项式。

取 $B = op("M")_2(F)$，并令极大序 $O = op("M")_2(bb(Z)_F)$。由 17.3.7，存在一个双射 $op("Cl") R arrow.r op("Cls")_R O$，其中非平凡右理想类由
$ I = mat(frak(p), 0; 0, R) op("M")_2(R) = mat(frak(p), frak(p); R, R) $
表示；其左序为
$ O' = O_L(I) = mat(R, frak(p); frak(p)^(-1), R). $]

这两个序不同构，并且在同构意义下，它们代表 $op("M")_2(F)$ 中的两个极大 $R$-序型。

我们断言存在嵌入 $bb(Z)_K arrow.r O$，但不存在嵌入 $bb(Z)_K arrow.r O'$。断言的第一部分很容易：取有理标准形，考虑嵌入
#eqn("31.1.2")[$w arrow.r alpha = mat(0, 1; 1, sqrt(-5)).$]

证明 $bb(Z)_K in.not O'$ 较为困难。（嵌入 (31.1.2) 无法扩张到 $O'$，因为非对角系数不合；而且我们也无法显然地将这个嵌入共轭过去，因为理想 $frak(p)$ 不是主理想。）这样的嵌入由矩阵
$ alpha' = mat(a, b; c, -a + sqrt(-5)) in mat(R, frak(p); frak(p)^(-1), R) $
确定，并满足
#eqn("31.1.3")[$-det(alpha') = a^2 - sqrt(-5) a + b c = 1.$]

因此，第二个断言的实质是二次方程 (31.1.3) 无解。

事实上，假设存在一个解。令 $f(x) = x^2 - sqrt(-5) x - 1 in bb(Z)_F[x]$，则 $f(a) + b c = 0$。我们可以写成 $b bb(Z)_F = frak(p) frak(b)$，其中 $frak(b) subset.eq bb(Z)_F$，且 $[frak(b)] in op("Cl") bb(Z)_F$ 非平凡；由奇偶性，存在素理想 $frak(q) | frak(b)$，使得 $[frak(q)]$ 非平凡。将 $c bb(Z)_F = frak(p)^(-1) frak(c)$ 写成此形式，其中 $frak(c) subset.eq bb(Z)_F$，于是 $b c bb(Z)_F = frak(b) frak(c) subset.eq frak(q)$，从而 $f(a) = -b c equiv 0 (mod frak(q))$。但 $f(x)$ 的判别式非零，因此模素理想 $frak(q)$ 时，它要么分裂为两个不同的一次因子，要么保持不可约。由阿廷映射，$f(x)$ 模 $frak(q)$ 分裂，当且仅当 $frak(q)$ 在 $K$ 中分裂，当且仅当类 $[frak(q)] in op("Cl") bb(Z)_F$ 平凡。综合这两点，我们得到 $f(a) equiv 0 (mod frak(q))$，而 $f(x)$ 模 $frak(q)$ 不可约，矛盾。因此方程无解。

有了这个警示性但颇具启发性的例子，我们来陈述主定理。我们回到第 30.4 节的伊代尔记号，并将在强逼近的背景下考察嵌入（见第 28 章）。

本章中将一直使用以下记号。

*31.1.4.* 令 $R = R(T)$ 为一个带有合格集合 $T$ 的整体环，并令 $F = op("Frac")(R)$ 为其分式域。设 $B$ 是 $F$ 上的四元数代数，且假设 $B$ 是 $T$-不定的。令 $O subset.eq B$ 为一个 $R$-序。

令 $K supset.eq F$ 为可分二次 $F$-代数，且令 $S subset.eq K$ 为一个 $R$-序。假设 $op("Emb")(S; O) neq emptyset$，也就是说，对所有素理想 $frak(p) subset.eq R$，$R_frak(p)$-代数 $S_frak(p)$ 都最优地嵌入 $O_frak(p)$。

我们要解决的问题，是弄清局部最优嵌入何时能够粘合起来，得到整体最优嵌入。首先，由推论 30.4.18，我们知道在 $O$ 的属中存在某个序 $O' in Gen O$（即与 $O$ 局部同构），使得 $op("Emb")(S, O') neq emptyset$。

== 31.1　选择性序

#defn("31.1.5")[若对所有 $O' in Gen O$ 都有 $op("Emb")(S, O') neq emptyset$，则称 $Gen O$ 对 $S$ 是全有的。若 $Gen O$ 不是全有的，即存在 $O' in Gen O$ 使得
$ op("Emb")(S, O') = emptyset, $
则称 $Gen O$ 对 $S$ 是最优选择性的。

按定义，$Gen O$ 对 $S$ 全有，当且仅当 $S$ 最优地嵌入每个与 $O$ 局部同构的序 $O'$。]

*31.1.6.* 我们定义以下条件，称为最优选择性条件：
$ (O S) quad K "是" F "的类域" H_(G N(O)) "的子域，该类域由" Cl_(G N(O)) R "得到""。" $
特别地，若 $K$ 不是域，则条件 (OS) 不成立。现在陈述主定理，沿用 31.1.4 中的记号。

#thm("31.1.7", title: [最优选择性])[假设 $O$ 是艾希勒序，则有以下结论。

(a) $Gen O$ 对 $S$ 最优选择，当且仅当最优选择性条件 (OS) 成立。

(b) 若 $Gen O$ 对 $S$ 最优选择，则恰有一半的型 $[O'] in Typ O$ 满足 $op("Emb")(S, O') neq emptyset$。

(c) 在所有情况下，只要两边都非零，对所有 $O' in Gen O$，都有
$ m(S, O'; O'^times) = m(S, O; O^times). $

由于最优选择性条件 (OS) 只取决于 $K$，若 $Gen O$ 对 $S$ 最优选择，则它对 $K$ 中所有 $R$-序都最优选择。]

#rem("31.1.8")[Chevalley [Chev36] 最早在矩阵代数这一更一般的情形中指出，一个交换序可能嵌入某些极大序，却不嵌入其他极大序。Vignéras [Vig80a, Théorème III.5.15] 勾勒了一种研究选择性的方法，但其中有些疏漏 [CF99, Remark 3.4]。Maclachlan [Macl2008, Theorem 1.4] 给出了主定理 31.1.7(a)–(b) 对遗传序（平方自由层的艾希勒序）的证明。更详细的文献综述及进一步评论，见 31.7.7。]

*31.1.9.* 当 $Gen O$ 对 $S$ 最优选择时，我们可以细化主定理 31.1.7(b)，辨别出哪些一半的序型存在 $S$ 的最优嵌入。

由假设 $op("Emb")(S, O) neq emptyset$，我们知道 $S$ 嵌入到 $O$ 的属中的某个序里；不妨直接取这个序为 $O$，因此假设 $op("Emb")(S, O) neq emptyset$。令 $O' in Gen O$。那么 $O'$ 与 $O$ 相连，故对某个可逆右 $O$-理想 $I subset.eq O$，有 $O' = O_L(I)$。令
$ a = [O : O sect O'] = [O' : O sect O'].$
则 $op("Emb")(S, O') neq emptyset$ 当且仅当 $Frob_a$ 在 $Gal(K | F)$ 中平凡。

例如，若 $a = frak(p)$ 为素理想，则 $Frob_frak(p)$ 在 $Gal(K | F)$ 中平凡，当且仅当 $frak(p)$ 在 $K$ 中不是惰性的。对于极大序，我们也可以用布鲁哈–蒂茨树上的距离等价地表述这个指数（见第 23.5 节及习题 23.9）。

核心的最优选择性定理有以下推论。

#cor("31.1.10")[假设 $Gen O$ 对 $S$ 全有，则
$ m(S, O; O^times) = frac(h(S), \# Cls O m(S, O; O^times)). $]

*证明.* 将主定理 31.1.7 与定理 30.4.7 合并即可。□

我们以另一个应用结束本节引言：它是推论 28.6.4 的推广。令 $Omega$ 为 $B$ 的实分歧位集合，并令 $R^times_(>Omega_0) := R^times sect F^times_(>Omega_0)$ 表示 $R^times$ 中在所有 $v in Omega$ 处都为正的元素所成的子群。

#cor("31.1.11")[令 $O subset.eq B$ 为艾希勒 $R$-序，则
$ nrd(O^times) = R^times_(>Omega_0). $]

*证明.* 取 $u in R^times_(>Omega_0)$。重复推论 28.6.4 的论证，可找到 $gamma' in O'$，使得 $nrd(gamma') = u$，其中 $O' in Gen O$。进一步，我们可以假设 $Gen O$ 对 $R[gamma']$ 不具有选择性：缩小开集以确保 $K = op("Frac")(R[gamma']) subset.eq.not H_(G N(O))$ 即可。令 $S = K sect O'$。则 $S subset.eq O'$ 是最优嵌入；由主定理 31.1.7(c)，存在一个最优嵌入 $phi : S arrow.r O$，于是 $phi(gamma') = gamma in O$ 且 $nrd(gamma) = u$，如所求。□

== 31.2　选择性条件

本节很简短，我们将把略显晦涩的最优选择性条件 (OS) 对艾希勒序作明确表述。

#prop("31.2.1")[令 $O$ 为层为 $M$ 的艾希勒序。则条件 (OS) 成立，当且仅当以下四个条件全部成立：

(a) 扩张 $K supset.eq F$ 与四元数代数 $B$ 在 $F$ 的同一组（可能为空的）阿基米德位处分歧；

(b) $K$ 与 $B$ 在所有非阿基米德位 $v in P l F$ 处都不分歧；

(c) $T$ 中每个非阿基米德位 $v$ 都在 $K$ 中分裂；以及

(d) 若 $frak(p) subset R$ 是非零素理想且 $ord_frak(p)(M)$ 为奇数，则 $frak(p)$ 在 $K$ 中分裂。]

*证明.* 我们确定由群 $G N(O) = F^times_(>Omega_0) nrd(N_(B^times)(O))$ 得到的类域 $H_(G N(O))$。

回忆 $G(O) = F^times_(>Omega_0) nrd(O^times) = F^times_(>Omega_0) R^times$，因为 $O$ 是艾希勒序，因而局部范数极大。因此 $H_(G(O))$ 是 $F$ 的最大阿贝尔扩张，它在 $Ram(B)$ 中的实位之外处处不分歧，并且 $T$ 中其余各位 $v$ 完全分裂。

正规化子 $nrd(N_(B^times)(O))$ 是局部正规化子的受限直积；这些正规化子在 $frak(p) | D$ 时由 (23.2.8) 计算，在 $frak(p) nmid D$ 时由推论 23.3.14 计算。对于后一种情形，
$ nrd(N_(B_frak(p)^times)(O_frak(p))) =
cases(
  F_frak(p)^(times 2) R_frak(p)^times & "若" ord_frak(p)(M) "为偶数",
  F_frak(p)^times & "若" ord_frak(p)(M) "为奇数"
). $

因此，商映射
$op("Cl")_G(O)_R arrow.r op("Cl")_(G N(O))_R$
可先通过模平方的商
$op("Cl")_G(O)_R/(op("Cl")_G(O)_R)^2$，
再进一步模掉满足 $p | D = op("disc")(B)$ 且 $p | M$、$op("ord")_p(M)$ 为奇数的素数。

现在我们完成证明。若 $K$ 不是域，则所有所需结论都成立；因此设 $K$ 是域。由于 $K arrow.r.hook.r B$，若 $v in op("Pl")(F)$ 在 $B$ 中分歧，则 $v$ 在 $B$ 中也分歧。$K subset.eq H_(G N(O))$ 在阿基米德位处成立，当且仅当扩张 $K supset.eq F$ 中的阿基米德分歧不超过这一分歧。类似地，上一段中的条件给出了 (c)–(d)，并且 $K$ 在所有非阿基米德位 $v$ 处均不分歧。为得出 (b)，若 $p | D$，则 $p$ 在 $H_(G N(O))$ 中分裂，因而也在 $K$ 中分裂；但我们假设 $K arrow.r.hook.r B$，故 $K_p arrow.r.hook.r B_p$，这与 $B_p$ 是除代数矛盾，因此不存在这样的 $p$。□

== 31.3　选择性问题的准备

现在我们开始证明选择性定理（主定理 31.1.7）；本章余下部分都将围绕这一目标展开。本节开始梳理问题：这里出现的一个群至多为 $Z/2Z$，通常是平凡群；我们将借助强逼近、约化范数和类域论来确定它。我们的主要参考文献是 Vignéras [Vig80a, Théorème III.5.15] 及其相关论述。

我们的记号沿用 31.1.4。

*31.3.1.* 在 $K ~= F times F$ 的情形下建立主定理很直接。此情形留作习题（习题 31.1）。

本章余下部分始终假设 $K$ 是域。

设 $O^1 le Gamma le N_(B^times)(O)$（见 30.3.10）。回顾双射（30.3.13）：
$op("Emb")(S, O; Gamma) arrow.l.r K^times backslash E/Gamma$

其中
$E = { beta in B^times : K_beta sect O = S_beta}$
并为简洁起见，将共轭记作 $K_beta = beta^(-1) K beta$。必要时作共轭后，我们可假设 $1 in E$，也就是说，我们从一个序及一个最优嵌入 $K sect O = S$ 开始。

我们采用第 30.4 节中的伊代尔记号。包含映射 $B^times arrow.r hat(B)^times$ 给出包含
#eqn("31.3.2")[$E/Gamma arrow.r E/hat(Gamma)$]

其中
$E = { beta in hat(B)^times : K_beta sect hat(O) = S_beta}$。

强逼近假设使我们能够通过约化范数精确确定映射 (31.3.2) 的像，具体如下。

*31.3.3.* 如同定理 28.5.5（强逼近的一个启发性应用）中那样，约化范数诱导出双射
#eqn("31.3.4")[$B^times backslash hat(B)^times/hat(Gamma) arrow.r F^times backslash hat(F)^times/op("nrd")(hat(Gamma)) = op("Cl")_G(Gamma)_R$]

其中 $G(Gamma) := F^times_(>Omega_0) op("nrd")(hat(Gamma))$。

== 31.3　选择性问题的准备（续）

#lem("31.3.5")[
我们有
$E/Gamma = { beta Gamma in E/hat(Gamma) : op("nrd")(beta) in G(Gamma)} subset.eq E/hat(Gamma)$。

也就是说，若 $beta in E$，则存在 $beta in E$ 使得 $beta Gamma = beta Gamma$，当且仅当 $op("nrd")(beta) in G(Gamma)$。
]

*证明.* 根据双射 (31.3.4)，我们可以立即找到一个 $beta in B^times$，但不要求 $beta in E$。然而，$beta = beta gamma in beta Gamma$，且 $Gamma le N_(B^times)(O)$，因此
$K_beta sect O_gamma = K_beta sect O = S_beta$，
与 $B$ 相交后便得到 $beta in E$。□

引理 31.3.5 为更一般的情形指明了方向，至少可以用来判断一个序中是否存在嵌入。首先，我们需要给出型集的代表元。

*31.3.6.* 回顾 28.5.7，有双射
$Typ(O) arrow.l.r B^times backslash hat(B)^times/N_(hat(B)^times)(hat(O))$；

具体而言，$Typ(O)$ 中每个序的同构类都具有如下形式：
$O' = nu O nu^(-1) sect B = O_(nu^(-1)) sect B$
（没错，这里有意选用了逆元），且 $nu in hat(B)^times$ 在
$B^times backslash hat(B)^times/N_(hat(B)^times)(hat(O))$
中的类由此唯一确定。

在强逼近成立的情况下（推论 28.5.10），我们还有一个双射
$Typ(O) arrow.l.r op("Cl")_(G N(O))_R$

其中
$G_(N(O)) = G(N_(B^times)(O)) = F^times_(>Omega_0) op("nrd")(N_(hat(B)^times)(hat(O)))$。

现在回到嵌入与约化范数。

*31.3.7.* 令
#eqn("31.3.8")[$op("nrd")(E) = {op("nrd")(beta) : beta in E} subset.eq F^times$]

集合 $E$ 显然不具有群结构，因此 $op("nrd")(E) = {op("nrd")(beta) : beta in E}$ 是一个子集。但 $E$ 在 $K^times$ 作用下稳定，所以 $op("nrd")(E)$ 是 $op("nrd")(K^times)$ 的陪集之并。

集合 $op("nrd")(E)$ 相当大，因为它包含来自 $K^times subset.eq E$ 和 $N_(B^times)(O) subset.eq E$ 的约化范数。

*31.3.9.* 根据类域论基本定理（定理 27.5.10），Artin 映射给出双射
#eqn("31.3.10")[$F^times/(F^times op("Nm")_(K|F)(K^times)) arrow.r op("Gal")(K/F) tilde.eq Z/2Z$]

令 $S subset.eq T$ 为 $F$ 的阿基米德位集。回顾同构 (27.5.8)：
$F^times/(F^times F^times_(infinity,>0)) arrow.l.r F^times_S/F^times_(>0)$。

我们有
$F^times_(infinity,>0) le op("Nm")_(K|F)(K^times_infinity) le op("Nm")_(K|F)(K^times)$

（后一项通过将其嵌入无穷位、并令其他分量为 $1$ 而得到）。与引理 27.5.6 中相同的论证表明，$F^times op("Nm")_(K|F)(K^times)$ 在同构 (27.5.8) 下的像为
$F^times_(>Sigma_0) op("Nm")_(K|F)(K^times_S)$，
其中 $Sigma subset.eq op("Pl")(F)$ 是在 $K$ 中分歧的位集（即扩张 $F subset.eq K$ 中实位变为复位的位），并且
$F^times_(>Sigma_0) := {a in F^times : v(a) > 0 " 对所有实位 " v in Sigma}$。

因此我们得到同构
#eqn("31.3.11")[$F^times/(F^times op("Nm")_(K|F)(K^times)) arrow.r F^times_S/(F^times_(>Sigma_0) op("Nm")_(K|F)(K^times_S))$]

随后我们将 (31.3.11) 的目标进一步投影到 $F^times = F^times_T$，得到映射
#eqn("31.3.12")[$F^times/(F^times op("Nm")_(K|F)(K^times)) arrow.r F^times/(F^times_(>Sigma_0) op("Nm")_(K|F)(hat(K)^times))$]

#lem("31.3.13")[
我们有
$F^times_(>Sigma_0) op("Nm")_(K|F)(hat(K)^times) le F^times$，
且其指数至多为 $2$；其指数为 $2$ 当且仅当 $T$ 中每个非阿基米德位 $v$ 都在 $K$ 中分裂。
]

*证明.* 在投影 (31.3.12) 中，起始群的阶为 $2$；若要保持这一阶数，从 $T$ 中非阿基米德位处投影出去必须是同构，而这当且仅当对所有非阿基米德位 $v in T$，$v$ 都在 $K$ 中分裂。□

我们用一个概览来结束本节准备工作。

*31.3.14.* 选择性来自对下列选择性夹层各层的考察：
#eqn("31.3.15")[$F^times_(>Sigma_0) op("nrd")(K^times) arrow.r ("OS") F^times_(>Omega_0) op("nrd")(K^times) arrow.r m F^times_(>Omega_0) op("nrd")(N_(B^times)(O)) arrow.r s F^times_(>Omega_0) op("nrd")(E)$]

就夹层两端而言，最左侧群 $F^times_(>Sigma_0) op("nrd")(K^times)$ 的指数至多为 $2$，这是引理 31.3.13 的结论。集合 $F^times_(>Omega_0) op("nrd")(E)$ 在乘以 $F^times_(>Sigma_0) op("nrd")(K^times)$ 时保持不变，因此是 $F^times$ 中若干陪集之并；所以它实际上是一个子群。

为了一个（可能存在的）二阶群，竟费了这么多周折！

再由引理 31.3.13，若存在一个在 $K supset.eq F$ 中惰性、且属于 $T$ 的非阿基米德位 $v$，则夹层塌缩。因此只有当每个 $v in T$ 都分裂时，才有必要继续研究。

== 31.4　外侧选择性不等式

本节考察选择性夹层 31.3.14 的两端。

最左侧的不等式可以用类域论语言解释如下。

#lem("31.4.1")[
我们有
$F^times_(>Sigma_0) op("nrd")(K^times) le F^times_(>Omega_0) op("nrd")(K^times) nrd(N_(B^times)(O))$，

其指数至多为 $2$；等号成立当且仅当最优选择性条件 (OS) 成立，或者存在一个在 $K$ 中惰性或分歧的非阿基米德位 $v in T$。
]

*证明.* 回顾
$G_(N(O)) = F^times_(>Omega_0) op("nrd")(N_(B^times)(O))$。
在侧边夹层
$F^times_(>Sigma_0) op("nrd")(K^times) le F^times_(>Omega_0) op("nrd")(K^times) op("nrd")(N_(B^times)(O)) le F^times$
中，总指数仍至多为 $2$。根据类域论以及相应类群塔的伽罗瓦对应，
$F^times_(>Sigma_0) op("nrd")(K^times) = F^times_(>Omega_0) op("nrd")(K^times) op("nrd")(N_(B^times)(O)) < F^times$
（即 (31.4.3) 中先取等号，再取严格不等号）当且仅当 $K subset.eq H_(G N(O))$，又当且仅当 (OS) 成立。结论由引理 31.3.13 得出。□

接下来我们考察最右侧的不等式，并证明其中包含选择性障碍。

#prop("31.4.4")[
设 $[O'] in Typ(O)$，并由 $B^times nu N_(B^times)(O)$ 中的类表示。则
$op("Emb")(S,O') ne emptyset$
当且仅当
$op("nrd")(nu) in F^times_(>Omega_0) op("nrd")(E)$。
]

*证明.* 定义
$E' = {beta' in B^times : K_(beta') sect O' = S_(beta')}$，
于是
$op("Emb")_R(S,O') arrow.l.r K^times backslash E'$，对 $hat(E')$ 也有类似的对应。

设 $op("Emb")(S,O') ne emptyset$，并由 $beta' in E'$ 表示。那么
$K_(beta') sect O' = K_(beta') sect O_(nu^(-1)) = S_(beta')$。

所以 $beta' nu=beta i n E$。因此
$
op("nrd")(nu)=op("nrd")(beta'^(-1))op("nrd")(beta)
  in F^times_(>0) op("nrd")(E).
$

反过来，设 $op("nrd")(nu) in F^times_(>0) op("nrd")(E)$；则存在 $a in F^times_(>0)$ 以及 $beta in E$，使得
$
op("nrd")(nu)=a op("nrd")(beta).
$
由于 $beta in E$，我们有
$
K beta sect O=S beta.
$
于是，若令 $beta'=beta nu^(-1)$，则
$
K beta' sect O nu^(-1)=K beta' sect O'=S beta' . t a g(31.4.5)
$
且 $beta' in E'$。我们有
$
op("nrd")(beta')=op("nrd")(beta nu^(-1))=a^(-1) in F^times_(>0).
$
因此由引理 31.3.5，存在映到 $beta'$ 的 $beta' in E'$，从而 $op("Emb")(S,O') ne emptyset$，如所述。□

下面的推论说明了上述命题的重要性。

#cor("31.4.6")[
若 $F^times_(>0) op("nrd")(E)=F^times$，则对于属 $Gen(O)$ 中的所有序 $O'$，都有 $op("Emb")(S,O') ne emptyset$。否则，$F^times_(>0) op("nrd")(E) < F^times$ 且其指数为 $2$；在 $Typ(O)$ 中，恰有一半的序的类型满足 $op("Emb")(S,O') ne emptyset$：当且仅当
$
op("nrd")(nu) in F^times_(>0) op("nrd")(K^times),
$
有
$
O'=nu O nu^(-1) sect B
$
且 $op("Emb")(S,O') ne emptyset$。

特别地，在后一种情形下，$\# Typ(O)$ 为偶数。
]

*证明.* 应用命题 31.4.4，并采用 31.3.6 中对类型集的编号。□

== 31.5　中间选择性等式

本节研究选择性夹逼 31.3.14 中的中间不等式。

首先，我们证明，只要嵌入数非零，中间等式成立便蕴含嵌入数相等。

#prop("31.5.1")[
我们有
$
F^times_(>0) op("nrd")(K^times) op("nrd")(N_B^times(O))
  le F^times_(>0) op("nrd")(E), t a g(31.5.2)
$
其指数至多为 $2$。若式 (31.5.2) 中取等号，则对于任意 $O' in Gen(O)$，只要 $op("Emb")(S,O')$ 非空，就有
$
m(S,O;O^times)=m(S,O';O'^times).
$
]

*证明.* 关于指数的断言由夹逼 31.3.15 的分层得到。

对于第二个断言，设 $op("Emb")(S,O')$ 非空；则由命题 31.4.4，有 $O'=O nu^(-1) sect B$，其中 $op("nrd")(nu) in F^times_(>0) op("nrd")(E)$。若式 (31.5.2) 中取等号，则存在 $a in F^times_(>0)$、$alpha in K^times$ 以及 $eta in N_B^times(O)$，使得
$
op("nrd")(nu)=a op("nrd")(alpha) op("nrd")(eta). t a g(31.5.3)
$

恢复命题 31.4.4 中的记号，并修改其中的逆向论证。定义映射
$
E arrow.r E',
quad beta mapsto beta'=alpha beta eta nu^(-1). t a g(31.5.4)
$

我们仿照 (31.4.5) 进行论证。由 $beta in E$，有 $K beta sect O=S beta$。由于 $alpha in K^times$，所以 $K alpha=K$。又由于 $eta in N_B^times(O)$，所以 $O eta=O$。因此
$
K beta' sect O nu^(-1)=K beta' sect O'=S beta', t a g(31.5.5}
)$
并且确实有 $beta' in E'$。最后，由 (31.5.3)，
$
op("nrd")(beta')
 =op("nrd")(alpha beta eta nu^(-1))
 =a^(-1) op("nrd")(beta)
 in F^times_(>0).
$

由引理 31.3.5，存在 $beta' in E'$，使得 $beta' O'^times=beta' O'^times$；它在 $O^times$ 的作用下良定义。因此，(31.5.4) 下降为映射 $E arrow.r E'/O'^times$，并进一步下降为映射
$
E/O^times arrow.r E'/O'^times
$
$
beta O^times mapsto beta' O'^times. t a g(31.5.6)
$
因为
$
alpha beta mu eta nu^(-1) O'
 =alpha beta mu eta O nu^(-1)
 =alpha beta mu O eta nu^(-1)
 =alpha beta O eta nu^(-1)
 =alpha beta eta nu^(-1) O'.
$

交换 $O$ 与 $O'$ 的角色后，该映射同样成立；经过简单的追逐，我们验证映射 (31.5.6) 是双射。最后对左侧的 $K^times$ 取轨道，即得结论。□

事实上，对于艾希勒序，中间等式总是成立。

#prop("31.5.7")[
若 $O$ 是艾希勒序，则不等式 (31.5.2) 是等式。
]

*证明.* 我们将证明
$
op("nrd")(K^times) op("nrd")(N_B^times(O))
 =op("nrd")(E). t a g(31.5.8)
$
包含关系 $le$ 是直接的，因此只需证明 $ge$。所需等式现在是伊代尔意义下的，所以我们归结为在素点 $p$ 的完备化处检验。

若 $B_p$ 是除代数，则 $O_p$ 是极大序，并且由命题 30.5.3(b)，
$
m(S_p,O_p;N_(B_p^times)(O_p))=1.
$
实际上我们有更强的等式
$
E_p=N_(B_p^times)(O_p)=B_p^times.
$

否则，$B_p tilde.eq M_2(F_p)$ 是分裂的。不妨设 $O_p$ 是标准艾希勒序。进一步地，由引理 30.6.3，在必要时用正规化元共轭，我们可以设参考最优嵌入 $S_p arrow.r O_p$ 是标准化的。但此嵌入延拓为最优嵌入 $S_p arrow.r M_2(R_p)$：其右上角元素为 $1$。

现在任取 $beta_p in E_p$，并令相应的嵌入为 $varphi_(beta_p):S_p arrow.r O_p$。重复上一段中的论证：由引理 30.6.3，如有必要，将 $beta_p$ 替换为 $beta_p nu_p$，其中 $nu_p in N_(B_p^times)(O_p)$，我们可以设 $varphi_(beta_p)$ 是标准化的，因而延拓为到 $M_2(R_p)$ 中的最优嵌入。但由命题 30.5.3(a)，
$
m(S_p,M_2(R_p);GL_2(R_p))=1"；"
$
所有到 $M_2(R_p)$ 中的最优嵌入都在 $GL_2(R_p)$ 下共轭。因此存在 $mu_p in GL_2(R_p)$，使得
$
varphi_(beta_p)=varphi_(mu_p).
$
于是 $beta_p in mu_p K_p^times$，从而
$
op("nrd")(beta_p)
 in op("nrd")(K_p^times)R_p^times
 le op("nrd")(K_p^times)op("nrd")(O_p^times)
 le op("nrd")(K_p^times)op("nrd")(N_(B_p^times)(O_p)). t a g(31.5.9)
$
如所述。□

== 31.6　最优选择性结论

现在我们正式完成艾希勒序选择性定理的证明。

*主定理 31.1.7 的证明.* 由 31.3.1，我们可以假设 $K$ 是一个域。我们使用选择性夹逼 (31.3.15)，并应用命题 31.5.7 化简其中的中间等式：
$
F^times_(>0) op("nrd")(K^times)
  le F^times_(>0) op("nrd")(K^times)op("nrd")(N_B^times(O))
  le F^times_(>0) op("nrd")(E),
$
其中总指数至多为 $2$。

由命题 31.4.4，$Gen(O)$ 对 $S$ 是最优选择的，当且仅当最右侧的不等式（标记为 $s$）是严格的。这样的不等式严格，当且仅当总指数为 $2$ 且最左侧的不等式是等式。由引理 31.4.1，这又当且仅当条件 (OS) 成立。这证明了 (a)。

断言 (b) 是推论 31.4.6 的重新表述，而断言 (c) 则由命题 31.5.1 的第二个断言推出。□

这是一条漫长而且相当技术性的道路；作为调剂，我们来完整考察一个例子（参见 Maclachlan [Macl2008, §4, Example 1]）。

#ex("31.6.1")[
设 $F$ 是全实三次域 $Q(b)$，其中 $b^3-4b-1=0$；则 $F$ 的判别式为 $229$，整数环为 $R=Z_F=Z[b]$。通常的类群 $Cl(R)$ 是平凡的，但窄类群为
$
Cl^+(R) tilde.eq Z slash 2Z,
$
其由理想
$
frak(p)=(b+1)Z_F
$
表示，该理想的范数为 $2$——理想 $frak(p)$ 是主理想，但不存在全正生成元。窄类域 $K=H^+ supset.eq F$ 是二次扩张，其中
$
H^+=F(sqrt(b)).
$

令
$
B=(-1,b)_F.
$
于是 $b$ 恰好在一个实位上为正，而在另外两个实位上为负，并且 $b in Z_F^times$。计算偶素点处的希尔伯特符号，我们得到 $Ram(B)$ 等于两个实位。特别地，$B$ 是不定的。模为这两个实位的序 $O$ 的类群 $Cl_G(O)(R)$ 等于 $Cl^+(R)$，这从 $b$ 的实符号即可看出。

接下来，我们计算 $B$ 的极大序的类型集代表。由强逼近定理（推论 28.5.10），$Typ(O)$ 与 $Cl_(G_N(O))(R)$ 双射，因此我们需要计算伊代尔正规化子：但 $B$ 在所有非阿基米德位处均不分歧，并且
$
N_(B^times)(O)=N_(GL_2(F))(M_2(R))=F^times O^times.
$
因此
$
op("nrd")(N_(B^times)(O))=F^(times 2) R^times,
$
并且
$
G_N(O)=F^times_(>0)F^(times 2)R^times
 =F^times_(>0)R^times
 =G(O).
$
换言之，商映射
$
Cl_(G(O))(R) arrow.r Cl_(G_N(O))(R)
$
是一个同构；它仍然是一个二阶群。我们得到
$
\# Typ(O)=2.
$

我们计算一个极大序
$
O=O_1
 =Z_F
  oplus Z_F i
  oplus Z_F (b^2 i+j)/2
  oplus Z_F (b^2+i j)/2.
$
将此序用约化范数为 $frak(p)$ 的理想共轭，得到第二个代表：
$
O_2
 =Z_F
  oplus Z_F i
  oplus Z_F ((b^2+b+1)+(b+1)i+j)/2
  oplus Z_F ((b+1)+(b^2+b+1)i+i j)/2.
$

因此，这些序代表极大序的两种类型，并且
$
Typ(O)={[O_1],[O_2]}.
$

有了这些元素，我们可以观察选择性现象（主定理 31.1.7）。我们已经看到，$K$ 与 $B$ 在非阿基米德位处均不分歧，并且恰好在同一组实位处分歧。特别地，由局部—整体原理，域嵌入 $K arrow.r B$ 存在。令
$
S=Z_K=Z_F[w]
$
为 $K$ 中的极大序。于是
$
w^2-b w+1=0.
$
因此 $op("Emb")(S,O) ne emptyset$（命题 30.5.3(a)）。

由于我们特意取了 $K=H^+$，最优选择性条件 (OS) 成立。因此，$S$ 恰好嵌入 $O_1$ 或 $O_2$ 中的一个。我们发现
$
alpha=(b^2+i j)/2 in O_1
$
满足
$
alpha^2-b alpha+1=0,
$
正如所需；所以 $S$ 嵌入 $O_1$（而不嵌入 $O_2$）。
]

#rem("31.6.2")[
若没有强逼近假设，就很难将属中不同序的贡献区分开来：事实上，定义序表示数的生成级数给出模形式的系数；这一点将在第 41 章讨论。
]

== 31.7　不带最优性的选择性

为结束本章，我们将上述结果与一个弱于最优选择性的条件进行比较，并以此联系相关文献。我们继续使用 31.1.4 中的记号与假设。

#defn("31.7.1")[若存在 $O' in Gen O$，使得不存在 $R$-代数嵌入 $S arrow.r O'$，则称 $Gen O$ 对 $S$ 具有选择性。]

定义 31.1.5 与定义 31.7.1 的区别在于，后者不要求嵌入是最优的。可能出现 $Gen O$ 对 $S$ 具有选择性、但不具有最优选择性的情形：这恰好发生在存在 $O' in Gen O$，使得 $S$ 嵌入 $O'$，却不能最优地嵌入 $O'$ 时。

#ex("31.7.2")[我们回到例 31.1.1。我们已看到，$Gen O$ 对极大序 $Z_K$ 具有最优选择性。由主定理 31.1.7，$Gen O$ 对 $S = Z_F[sqrt(-1)] subset.eq Z_K$ 也具有最优选择性。

我们断言，$Gen O$ 对 $S$ 不具有选择性。对于 $O = M_2(Z_K)$，取标准化嵌入
$w mapsto alpha = mat(0, 1; -1, 0).$

令人意外的是，我们也能找到一个嵌入 $S arrow.r O' = mat(R, frak(p); frak(p)^(-1), R)$，只不过它不是最优嵌入：取
$w mapsto alpha' = mat(-sqrt(-5), 2; 2, sqrt(-5)).$ (31.7.3)

（例 31.1.1 中给出的论证此处不再适用，因为多项式 $x^2 - 1$ 的判别式非平凡，恰好给素理想 $frak(p)$ 留出了可乘虚而入的空间。）

为确认这与最优选择性主定理并不矛盾，我们验证嵌入 (31.7.3) 并非到 $O'$ 中的最优嵌入。由于 $2 Z_F = frak(p)^2$，有
$alpha' + 1 = frac(1, 2) mat(1 - sqrt(-5), 2; 2, 1 + sqrt(-5)) in frak(p) O',$
因此包含 $R + frak(p)^(-1)(alpha' + 1) supset.eq R + R alpha' cong S$ 的序嵌入 $O'$。]

*31.7.4.* 若 $Gen O$ 对 $S$ 具有最优选择性，却不具有选择性，则 $S subset.eq O$ 是最优嵌入，但存在一个序 $O'$，使得 $varphi': S arrow.r O'$ 是嵌入而非最优嵌入。令 $S' = varphi'(K) sect O' supset S$。于是存在素理想 $frak(p) | [S' : S]_R$，特别地，$S$ 在 $frak(p)$ 处不是极大的。因此，若 $S$ 积分闭，则 $Gen O$ 对 $S$ 具有选择性，当且仅当 $Gen O$ 对 $S$ 具有最优选择性。

#thm("31.7.5", title: [Chinburg–Friedman、Chan–Xu、Guo–Qin 定理])[$O$ 为等级 $M$ 的艾希勒序，且假设 $Gen O$ 对 $S$ 具有最优选择性。那么 $Gen O$ 对 $S$ 具有选择性，当且仅当满足以下条件：

*(S)* 若 $frak(p) | disc_R(S)$ 且 $ord_frak(p)(M) ne ord_frak(p)(disc_R(S))$，则 $frak(p)$ 在 $K supset.eq F$ 中分裂。]

*证明.* 我们的整个设置（第 31.3 节）就是为计数最优嵌入而设计的。为避免本章过长，极大序的情形请参见 Chinburg–Friedman [CF99, Theorem 3.3]；艾希勒序的情形请参见 Chan–Xu [CX2004, Theorem 4.7] 以及 Guo–Qin [GQ2004, Theorem 2.5]（两者独立得到）。□

#rem("31.7.6")[命题 31.2.1(d) 中的条件（艾希勒序的 (OS) 条件之一）虽未出现在艾希勒序的选择性定理中，却由该定理推出：由 (b)，扩张 $K supset.eq F$ 是非分歧的，因此 $frak(p)$ 在 $K$ 中非分歧，故 $ord_frak(p)(disc_R(S))$ 为偶数；若 $ord_frak(p)(M)$ 为奇数，两者必不相等。]

*31.7.7.* Chinburg–Friedman [CF99, Theorem 3.3] 对极大序证明了定理 31.7.5，并将该定理应用于极大算术群中的嵌入 [CF99, Theorem 4.4]。他们用极大序的 Bruhat–Tits 树的语言证明了这些结果。随后 Chan–Xu [CX2004, Theorem 4.7] 和 Guo–Qin [GQ2004, Theorem 2.5]（两者独立得到）将此选择性定理推广到艾希勒序。有趣的是，Guo–Qin 的证明沿用了 Chinburg–Friedman 的方法，而 Chan–Xu 则使用了关于例外自旋属的结果；他们的结果以不定积分二次型的语言表述并证明。（这些结果针对数域给出，但证明可推广到此处所讨论的整体域。）

除了针对艾希勒序的结果之外，人们还知道一些选择性定理。Arenas-Carmona [A-C2013, Theorem 1.2] 考虑了更一般的极大序交。Linowitz [Lin2012, Theorems 1.3–1.4] 在一些额外的技术性互素假设下，给出了适用于任意序中（最优）嵌入的选择性定理。更一般地，选择性定理也在中心单代数的背景下得到研究；例如参见 Linowitz–Shemanske [LS2012] 和 Arenas-Carmona [A-C2012]。

不过，这些选择性结果都不能原样证明主定理 31.1.7：它们要么讨论的是选择性而非最优选择性，要么没有证明更强的结论，即嵌入数实际上相等。关于后一问题，Linowitz–Voight [LV2015, §2] 的工作给出了一般的建立嵌入数相等的框架。

== 31.8　等谱但不同构的流形

我们以一个几何应用作结。这里需要借用后文的内容，读者不妨轻松阅读本节，将其视为当前及后续内容的动机；待仔细读过第 38 章后，再回到本节。

1966 年，Kac [Kac66] 著名地提出了问题：“能否听出鼓的形状？”换句话说，若知道鼓振动的频率，能否确定它的形状？这个美妙的问题催生了数不胜数的论文；综述可参见 Giraud–Thas [GT2010]。

用数学语言重述这个问题：令 $M$ 为连通紧致黎曼流形。与 $M$ 相关联的是拉普拉斯算子，对 $f in L^2(M)$（即 $M$ 上的平方可积函数），定义
$Delta(f) := -d i v(g r a d(f)).$
$Delta$ 在空间 $L^2(M)$ 上的特征值构成一个无限且离散的非负实数序列

$0 = lambda_0 < lambda_1 le lambda_2 le dots,$

称为 $M$ 的谱。通过对波动方程的研究，$M$ 的谱基本上可视为“形状为 $M$ 的”鼓所发出的频率。若两个黎曼流形具有相同的谱，则称它们是拉普拉斯等谱的。由此我们要问：两个拉普拉斯等谱的黎曼流形是否必定等距？

构造拉普拉斯等谱流形的一般代数方法由 Sunada [Sun85] 提出（综述见 Gordon [Gor2000, Gor2009]）。该方法源自有限等距群作用于流形时的几乎共轭子群，并由 Gordon–Webb–Wolpert [GWW92] 给出了对 Kac 问题的否定回答。但在 Sunada 之前，Vignéras 已于 1980 年构造了这样的例子 [Vig80b]——事实上，她关于四元数代数的著作 [Vig80a] 中的一个应用便是解释这一构造！

#thm("31.8.1", title: [Vignéras 定理])[对于每个 $m ge 2$，都存在维数为 $m$ 的拉普拉斯等谱但不同构的流形。]

本节将概述该定理的证明，并特别关注选择性的细节。1994 年，Maclachlan–Rosenberger [MacRos94] 声称构造出了一对亏格为 0、拉普拉斯等谱但不同构的双曲二维轨形；然而 Buser–Flach–Semmler [BFS2008] 后来指出，这些例子好得令人难以置信！他们发现的微妙问题正是选择性现象。

当然，我们的构造与四元数有关。我们考虑第 38.2–38.3 节中的情形，具体而言是 38.2.1 和 38.3.1 中的设置。令 $F$ 为有 $r$ 个实位和 $c$ 个复位的数域，故 $[F : Q] = r + 2c = n$。令 $B$ 为 $F$ 上的四元数代数，并假设 $B$ 在 $t$ 个实位处分裂。我们有嵌入 (38.2.2)
$ iota: B arrow.r M_2(R)^t times M_2(C)^c.$
令 $H := (H^2)^t times (H^3)^c$，如 (38.2.9) 所示，并令
$P B^(times>0) := B^(times>0) / F^times,$
则可见 $iota(P B^(times>0)) subset.eq op("Isom")^+(H)$，它通过分式线性变换作用于 $H$，且作用保持定向。

令 $R = Z_F$ 为 $F$ 的整数环，令 $O subset.eq B$ 为一个 $R$-序。那么群
$Gamma_1(O) := iota(O^1 / { -1, 1 }) subset.eq P B^(times>0)$
是离散子群，并以等距变换在 $H$ 上适当地作用。现在假设 $B$ 是除代数，且 $O^1$ 中有限阶元素只有 $-1$ 和 $1$。（我们很快就会看到这一假设可以满足；从某种意义上说，这是相当典型的情形。）令 $X_1(O) := Gamma_1(O) backslash H$ 为商流形，它是维数为 $m := 2t + 3c$ 的黎曼流形。

拉普拉斯等谱条件可由以下关于嵌入共轭类的算术条件推出。

#thm("31.8.2")[$O' in Gen O$。假设对每个二次域 $K supset.eq F$ 以及每个二次 $R$-序 $S subset.eq K$，嵌入数满足等式
#eqn("31.8.3")[$m(S, O; O^1) = m(S, O'; O'^1).$]
那么 $X_1(O)$ 和 $X_1(O')$ 拉普拉斯等谱。]

*证明.* 参见 Vignéras [Vig80b, Théorème 6]。该处的表述涉及所有嵌入，而不仅是最优嵌入；不过，二次序的嵌入共轭类总数，是其所有更大序对应的最优嵌入共轭类数之和（如 31.7 节所示），所以只需存在一个友好序即可。

证明中的关键要素是 Selberg 迹公式，它使我们能够利用更强的表示等价条件证明拉普拉斯算子的谱相同。关于这一推论的更一般观点，参见 Deturck–Gordon [DG89]。□

关键在于等式 (31.8.3)。将等价类限制到约化范数为 $1$ 的单位上并无妨碍：由引理 30.3.14，
$m(S, O; O^1) = m(S, O; O^times)[nrd(O^times) : nrd(S^times)],$
而由强逼近，
$[nrd(O^times) : nrd(S^times)] = [nrd(hat(O)^times) : nrd(hat(S)^times)].$
因此，若 $O' in Typ O$，则 (31.8.3) 成立，当且仅当
$m(S, O; O^times) = m(S, O'; O'^times)$。

最后，选择性登场了！假设 $O$ 是艾希勒序。由主定理 31.1.7(c)，当 $Gen O$ 是友好的（即不具有最优选择性）时，所需等式成立；而由该定理的 (b)，对某些 $S$，这个等式可能不成立。

#cor("31.8.4")[$Gen O$ 是友好的，且 $O' in Gen O$ 满足 $O' ne O$。再假设对所有 $sigma in Aut(F)$，都有 $sigma(Ram(B)) ne Ram(B)$。那么 $X_1(O)$ 和 $X_1(O')$ 是维数为 $m$、拉普拉斯等谱但不同构的黎曼流形。]

*证明.* 由定理 31.8.2 和主定理 31.1.7，得到等谱性。为证明 $X$ 与 $X'$ 不等距，由于 $O' ne O$，我们知道 $P O'$ 与 $P O$ 在 $B^times$ 中不共轭；但我们需要对 $op("Isom")^+(H)$ 中的群 $Gamma_1(O')$ 与 $Gamma_1(O)$ 证明这一点，而后者稍大一些（见注 38.2.11）。细节留作习题 31.3（或参见 Linowitz–Voight [LV2015, Proposition 2.24]）。□

定理 31.8.1 证明的其余部分涉及寻找合适的数据 $F, B, O$。我们按照 Linowitz–Voight [LV2015, Example 5.2] 给出 $m = 2$ 时的一对例子：一对紧致双曲二维流形，亏格均为 $6$，它们等谱但不同构。

#ex("31.8.5")[令 $F = Q(w)$，其中 $w$ 是多项式 $x^4 - 5x^2 - 2x + 1 = 0$ 的一个根。那么 $F$ 是全实四次域，判别式 $d_F = 5744 = 2^4 cdot 359$，伽罗瓦群为 $S_4$，类数 $\# Cl R = 1$，窄类数 $\# Cl^+ R = 2$。令 $B$ 为 $F$ 上的四元数代数，它在范数为 $13$、由 $b := w^3 - w^2 - 4w$ 生成的素理想 $frak(p)_(13)$ 处，以及四个实位中的三个处发生分歧；其分裂位对应于
$w mapsto -0.751024 dots.$
于是 $B = (a, b)_F$，其中 $a = w^3 - w^2 - 3w - 1$ 是多项式 $x^4 + 8x^3 + 12x^2 - 1$ 的一个根。

一个极大序 $O subset.eq B$ 可取为
$O = R oplus R i oplus R frac((w^3 + 1) + w^2 i + j, 2) oplus R frac((w^3 + 1) + (w^3 + 1)i + i j, 2);$
$O$ 的型数为 $2$，因此存在两个极大序同构类 $O_1 = O$ 和 $O_2$。]

我们断言，$O_1$ 和 $O_2$ 除了 $plus.minus 1$ 以外没有有限阶元素。事实上，若存在一个阶为 $q$ 的此类元素，则 $F(zeta_(2q))$ 是 $F$ 的一个圆分二次扩张，从而
$Q(zeta_(2q))^+ subset.eq F$；
但 $F$ 是本原的，因此 $F$ 的唯一圆分二次扩张是
$K = F(sqrt(-1))$ 和 $K = F(sqrt(-3))$。
然而，$p_(13)$ 在 $F(sqrt(-1))$ 和 $F(sqrt(-3))$ 中都完全分裂，所以这两个域都不能嵌入 $B$。于是我们得到群 $Gamma_i$ 是无挠的。

由于 $B$ 在一个有限位处分歧，由命题 31.2.1，$O$ 的属是 genial 的；又由于 $Aut(F)$ 是平凡的，推论 31.8.4 的假设得到满足：$X_(11)$ 与 $X_(12)$ 拉普拉斯等谱，但不同构。

最后，由定理 39.1.13，
$op("area")(X_i) = 20 pi$，
因此当 $i = 1, 2$ 时，均有 $g(X_i) = 6$。它们的基本域见图 31.8.6。

#fig("31.8.6")[亏格为 $6$ 的流形 $X(Gamma_(11))$、$X(Gamma_(12))$ 的基本域。]

通过选取分裂实位 $w mapsto -1.9202 ...$，我们得到第二个例子；由于 $F$ 不是伽罗瓦扩张，正如二维轨形对 2 和 3 的情形，这些流形两两不同构。

当 $m = 3$ 时的一个例子见习题 31.4。

== 习题

#exer("31.1")[▷ 证明主定理 31.1.7 在 $K tilde.eq F times F$ 的情形。更准确地说，证明 $R$-序 $S subset.eq F times F$ 等嵌入所有艾希勒 $R$-序中。[提示：必有 $B tilde.eq Mat_2(F)$，因此将问题化归为 $S$ 嵌入对角序的情形，然后进行共轭。]]

#exer("31.2")[下述习题说明定理 31.7.5（选择性）证明中的一些思想。设 $R$ 是局部的，且 $O$ 是层为 $frak(p)^e$ 的艾希勒序。设 $phi: S arrow.r O$ 是一个正规化的、与 $x in R$ 相关的最优嵌入，因此由下式表示：
$
alpha = mat(x, 1; -f_gamma(x), t - x).
$

(a) 对矩阵
$
nu = mat(a, b; c, d)
$
计算 $nu^(-1) alpha nu$。

(b) 证明非对角线元素分别等于
$
(a d - b c)^(-1) Nm_(K|F)(b gamma - (b x + d)),
$
和
$
(a d - b c)^(-1) Nm_(K|F)(a gamma - (a x + c)),
$
因此它们属于 $(det(nu))^(-1) Nm_(K|F)(K^times)$。

(c) 假设 $alpha' = nu^(-1) alpha nu$ 给出一个正规化的最优嵌入。证明如果 $frak(p)$ 在 $K supset.eq F$ 中是惰性的，那么 $det(nu)$ 的赋值为偶数。]

#exer("31.3")[▷ 采用第 31.8 节的记号，设
$Gamma, Gamma' le B^times/F^times$，
且
$iota: B^times_(>0)/F^times arrow.r op("Isom")^+(H)$。
则 $X(Gamma)$ 与 $X(Gamma')$ 等距，当且仅当存在 $G := op("Isom")^+(H)$ 的因子置换 $sigma$ 和 $nu in iota(B^times)$，使得
$sigma(Gamma) = nu Gamma' nu^(-1)$，
并且存在一个 $Q$-代数自同构
$tau: B arrow.r B$，
使下图交换，其中 $nu$ 在 $G$ 上通过共轭作用：

$
sigma(iota(b)) = nu iota(tau(b)) nu^(-1)
$ 
对所有 $b in B^times_(>0)$ 成立。[提示：使用斯科伦–诺特定理。]]

#exer("31.4")[本习题仿照 Linowitz–Voight [LV2015, Example 6.3] 展示拉普拉斯等谱但不同构的双曲三维流形。设
$F = Q(w)$
是判别式为 $-43535$、定义多项式为
$
x^5 - x^4 + 3 x^3 - 3 x + 1
$
的五次域。设
$
B := ((3 w^3 - 2, -13) / F).
$

(a) 证明 $B$ 在 $F$ 的三个实位以及范数为 $13$ 的素理想
$
frak(p) = (w^4 - w^3 + 3 w^2 - w - 2)
$
处分歧。

(b) 设 $O$ 是 $B$ 中的一个极大序。证明 $O$ 的型数等于 $2$。

(c) 设 $O = O_1$ 和 $O_2$ 是 $Typ(O)$ 的代表元。证明 $O_1^times$ 中的有限阶元素只有 $plus.minus 1$。

(d) 证明 $Gen(O)$ 是 genial 的。

(e) 设
$X_(1i) := Gamma_1(O_i) backslash H^3$，
并采用第 31.8 节的记号。证明 $X_(11)$ 与 $X_(12)$ 是拉普拉斯等谱但不同构的三维流形。

(f) 证明
$vol(X_(11)) = vol(X_(12)) = 51.024566 ...$。]
