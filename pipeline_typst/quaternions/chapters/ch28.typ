#import "../style.typ": *


= 第28章　强逼近

== 28.1　▷开端

本书中我们已经在若干处看到，关于整体域上四元数代数的定理，往往先在局部进行研究，然后再借助某种逼近定理得到整体结果。逼近提供了一种方法，可以把解析性质（由同余或界所编码）转化为整体元素。本章将发展强有力的逼近定理，并研究它们在算术上的应用。

我们先回顾有理数域上的弱逼近与强逼近，为接下来使用伊代尔所作的准备稍作铺垫。

*28.1.1.* 起点是孙子定理（中国剩余定理，CRT）：给定一个有限非空素数集合 $S$，对每个 $p in S$，给定指数 $n_p in bb(Z)_(ge 1)$ 和元素 $x_p in bb(Z)/p^(n_p)bb(Z)$，则存在 $x in bb(Z)$，使得对所有 $p in S$，都有 $x equiv x_p (mod p^(n_p))$。这些同余条件也可以在 $p$-进度量中等价地表述：将 $x_p$ 提升为 $x_p in bb(Z)_p$，并要求对 $p in S$ 有 $|x-x_p|_p < p^(-n_p)$；或者等价地说，对任意有限非空素数集合 $S$，映射 $bb(Z) arrow.r product_(p in S) bb(Z)_p$ 的像稠密（赋予目标空间乘积拓扑）。因此，我们可以将 CRT 视为一个逼近定理：它允许我们找到一个整数，同时以任意精度逼近有限多个 $p$-进整数。

回顾第 27.1 节的记号，尤其是 27.1.8，我们可以如下推广 28.1.1。

#thm("28.1.2", title: [弱逼近])[设 $S subset.eq op("Pl") bb(Q)$ 是 $bb(Q)$ 的一个有限非空位集合。那么映射 $bb(Q) arrow.r bb(Q)_S := product_(v in S) bb(Q)_v$ 的像稠密。]

*证明.* 对每个 $v in S$，取 $x_v in bb(Q)_v$，并令 $epsilon > 0$。我们要证明

#eqn("28.1.3")[$"存在" x in bb(Q) "使得" |x-x_v|_v < epsilon "对所有" v in S.$]

我们将逐步考虑越来越一般的情形；这样做是为了说明这些符号所代表的（具体、有效的）含义，并为下面证明强逼近作准备。关于一个简短而统一的证明（它也重新证明 CRT），见习题 28.1。

#thm("28.1.8", title: [强逼近])[设 $S subset.eq op("Pl") bb(Q)$ 是一个非空位集合。那么映射 $bb(Q) arrow.r bb(Q)_(v n o t i n S)'$ 的像稠密。]

*28.1.9.* 用开集的标准基将强逼近写开来，它等价于：给定一个与 $S$ 不交的有限集合 $T subset.eq op("Pl") bb(Q)$、对每个 $v in T$ 给定 $x_v in bb(Q)_v$，以及 $epsilon > 0$，则存在 $x in bb(Q)$，使得对所有 $v in T$ 都有 $|x-x_v|_v < epsilon$，并且对所有满足 $p n o t i n S c u p T$ 且 $p ne infinity$ 的素数 $p$，都有 $x in bb(Z)_p$。

强逼近推出弱逼近，只需忘掉 $S$，并对 $T$ 中的 $x_v$ 作弱逼近即可。这里“弱”与“强”的区别确实有意义。在弱逼近中，我们只满足有限多个条件，而对位 $v n o t i n S$ 处的有理数不作任何控制。相反，在强逼近中，集合 $S$ 的作用被调换了：我们在所有 $v n o t i n S$ 处都指定了条件，这些条件要么是在有限多个位 $T$ 处作逼近，如 28.1.9 所述，要么是在其余位处要求整性。（这导致实位处的结论略有不对称；我们可以通过定义 $bb(Z)_infinity := (-1,1)$ 来恢复对称，但这不会增加实质内容，因为我们只需把这个区间加入 $T$ 即可。）

*定理 28.1.8 的证明.* 我们证明其表述 28.1.9。自然地，我们回到弱逼近的证明。不失一般性（因为这样证明的是更强的结论），可设 $|S|=1$。

若 $S={infinity}$，则我们在集合 $T$ 上应用弱逼近的第二步：所得的 $x=x'/d$ 已满足对所有 $q n o t i n T$ 都有 $x in bb(Z)_q$，因为此时 $q$ 不整除 $d$。

现在设 $S={e l l}$，其中 $e l l$ 是素数。我们回到情形 3。为了定义 $y$，注意到 $bb(Z)[1/e l l] subset bb(R)$ 稠密，因此可取 $y in bb(Z)[1/e l l]$，特别地，对所有 $q n o t i n {e l l}$ 都有 $y in bb(Z)_q$。我们刚刚证明，可以取 $y' in bb(Z)_q$，对所有 $q n o t i n T$ 都成立。对于整数 $m$，我们断言可取 $m=e l l^k$，其中 $k in bb(Z)_(ge 0)$：事实上，我们是在应用情形 1（CRT）；如 28.1.1 所述，这要求对 $p in T$ 有 $m equiv 1 (mod p^(n_p))$（其中 $n_p in bb(Z)_(ge 1)$，且 $e l l ne p$），因此只需令 $k$ 为 $e l l$ 在各群 $(bb(Z)/p^(n_p)bb(Z))^times$ 中阶的公倍数。作了这个加强后，对于所有 $q n o t i n S c u p T$，都有 $x=y'/m+y in bb(Z)_q$。$square$

*28.1.10.* 希望从 $S={infinity}$ 时强逼近的证明中已经看得清楚：除了乘法的连续性，所需的关键结论是映射 $bb(Z) arrow.r bb(Z)/m bb(Z)$ 对所有 $m in bb(Z)$ 都是满射，而这正是 CRT 所保证的。更简洁地说，所需的是映射 $bb(Z) arrow.r bb(Z)$ 的像稠密。

*28.1.11.* 在弱逼近中，我们可以用乘法群 $bb(Q)^times$ 替代加法群 $bb(Q)$：映射 $bb(Q)^times arrow.r product_(v in S) bb(Q)_v^times$ 的像当然稠密。

然而，嵌入 $bb(Q)^times arrow.r bb(Q)_(v n o t i n S)'^times$ 的像并不稠密：也就是说，$bb(Q)^times$ 不满足强逼近。事实上，取 $S={infinity}$，则 $bb(Q)_(v n o t i n S)'^times=bb(Q)^times$；又因为 $bb(Z)^times c a p bb(Q)^times=bb(Z)^times={plus.minus 1}$，开集 $bb(Z)^times setminus {plus.minus 1}$ 与 $bb(Q)^times$ 不相交。结合 28.1.10 来看，问题也体现于如下事实：当 $m ge 7$ 时，$bb(Z)^times={plus.minus 1}$ 到 $(bb(Z)/m bb(Z))^times$ 的映射不是满射。

== 28.2　▷$op("SL")_2(bb(Q))$ 的强逼近

现在我们在非交换的背景下考察逼近。为了引出本节引言的第二部分，我们考虑最简单的情形 $B=op("Mat")_2(bb(Q))$，并取 $S={infinity}$，于是 $bb(Q)_(v n o t i n S)'=bb(Q)_(f)$；类比来看，这相当于考察 CRT 的一个非交换推广。

*28.2.1.* 回顾 $B_v=op("Mat")_2(bb(Q)_v) approx bb(Q)_v^4$ 带有坐标拓扑（见第 13.5 节）；因此，$B=op("Mat")_2(bb(Q))$ 的弱逼近与强逼近都由 $bb(Q)$ 的相应结论推出，而 $op("GL")_2(bb(Q))$ 的弱逼近则由行列式的连续性推出。

*28.2.2.* 我们不应期待嵌入 $op("GL")_2(bb(Q)) arrow.r op("GL")_2(bb(Q)_(f))$ 的像稠密，正如在 28.1.11 中的 $bb(Q)^times=op("GL")_1(bb(Q))$ 一样。事实上，考察行列式就能再次发现同一个问题：映射 $op("GL")_2(bb(Z)) arrow.r op("GL")_2(bb(Z)/m bb(Z))$ 不是满射，因为 $det(op("GL")_2(bb(Z)))={plus.minus 1}$，而 $det(op("GL")_2(bb(Z)/m bb(Z)))=(bb(Z)/m bb(Z))^times$。

一旦限制到行列式为 $1$ 的子群，我们就再次得到一个稠密子群。

#thm("28.2.3")[映射 $op("SL")_2(bb(Q)) arrow.r op("SL")_2(bb(Q)_(f))$ 的像稠密。]

定理 28.2.3 称为群 $op("SL")_2(bb(Q))$ 的强逼近。我们分两步快速证明定理 28.2.3。作准备时，回顾 27.2.6 中的分解

$bb(A)_bb(Q)^times = bb(Q)^times hat(bb(Z))^times$

（“分母可以在整体上处理”），并证明一个类似的分解。

#lem("28.2.4")[
$op("GL")_2(bb(A)_f)=op("GL")_2(bb(Q)) op("GL")_2(hat(bb(Z)))$

$op("SL")_2(bb(A)_f)=op("SL")_2(bb(Q)) op("SL")_2(hat(bb(Z)))$。
]

#eqn("28.2.5")[$op("GL")_2(bb(A)_f)=op("GL")_2(bb(Q)) op("GL")_2(hat(bb(Z))) backslash op("SL")_2(bb(A)_f)=op("SL")_2(bb(Q)) op("SL")_2(hat(bb(Z))).$]

*证明.* 先证明第一条。包含关系 $op("GL")_2(bb(Q)) op("GL")_2(hat(bb(Z))) subset.eq op("GL")_2(bb(A)_f)$ 显然成立；我们证明反向包含。取 $alpha in op("GL")_2(bb(A)_f)$。考虑格族 $(L_p)_p$，其中 $L_p=alpha_p bb(Z)_p^2 subset bb(Q)_p^2$。由于除有限多个 $p$ 以外都有 $alpha_p in op("GL")_2(bb(Z)_p)$，故除有限多个 $p$ 以外都有 $L_p=bb(Z)_p^2$。由格的局部—整体对应（定理 9.4.9），存在唯一的格 $L subset bb(Q)^2$，其完备化为 $L_p$。现在用阿代尔的语言简洁地重述这一点：令 $L=alpha hat(bb(Z))^2 subset bb(A)_f^2$，并取 $L=L c a p bb(Q)^2$。为 $L$ 选取一组基，将基向量作为矩阵 $alpha$ 的列，于是 $L=alpha bb(Z)^2$。那么 $L=alpha hat(bb(Z))^2$，因此存在 $gamma in op("GL")_2(hat(bb(Z)))$，使得 $alpha=alpha gamma$。这就证明了所需的包含关系。

为了得到 $op("SL")_2$ 的分解，我们取行列式。取 $alpha in op("SL")_2(bb(A)_f)$，并写成 $alpha=alpha gamma$，其中 $alpha in op("GL")_2(bb(Q))$ 且 $gamma in op("GL")_2(hat(bb(Z)))$。于是

$1=det(alpha)=det(alpha)det(gamma) in bb(Q)^times hat(bb(Z))^times=bb(A)_bb(Q)^times$

而 $bb(Q)^times c a p hat(bb(Z))^times={plus.minus 1}$；必要时，分别在 $alpha$ 的右侧和 $gamma$ 的左侧乘以

$mat(-1, 0; 0, 1)$

即可令 $det(alpha)=det(gamma)=1$，也就是说，$alpha in op("SL")_2(bb(Q))$ 且 $gamma in op("SL")_2(hat(bb(Z)))$。$square$

现在来看略显神奇的第二步。

#thm("28.2.6")[
对所有 $m in bb(Z)$，映射
$op("SL")_2(bb(Z)) arrow.r op("SL")_2(bb(Z)/m bb(Z))$
都是满射；等价地，映射 $op("SL")_2(bb(Z)) arrow.r op("SL")_2(hat(bb(Z)))$ 的像稠密。
]

这一结论并非显然：模 $m$ 的矩阵当然可以提升为一个整数矩阵，其行列式模 $m$ 同余于 $1$；但困难之处在于确保提升后的矩阵行列式恰好等于 $1$。

*定理 28.2.6 的证明.* 设 $alpha in M_2(bb(Z))$，使得 $alpha$ 映射到 $SL_2(bb(Z)/m bb(Z))$ 中所需的矩阵；特别地，$det(alpha) equiv 1 (mod m)$。由初等因子理论（史密斯标准形），存在矩阵 $mu, nu in SL_2(bb(Z))$，使得 $mu alpha nu$ 为对角矩阵。因此不妨设
$alpha = mat(a, 0; 0, b)$，
其中 $a b equiv 1 (mod m)$。令
#eqn("28.2.7")[$alpha' = mat(a, -(1 - a b); 1 - a b, b(2 - a b)).$ \ $alpha' equiv alpha (mod m)$]
并且
#eqn("28.2.8")[$det(alpha') = a b(2 - a b) + (1 - a b)^2 = 1.$ \ $det(alpha') = a b(2 - a b) + (1 - a b)^2 = 1$]
所以 $alpha' in SL_2(bb(Z))$，结论得证。（比较 Shimura [Shi71, Lemma 1.38]。）□

#rem("28.2.9")[定理 28.2.6 的证明可从两个方面推广。首先，可以将 $bb(Z)$ 替换为一个 PID，同样的证明仍然成立。其次，通过归纳可以证明，对于所有 $n ge 2$ 及 $m in bb(Z)$，映射 $SL_n(bb(Z)) arrow.r SL_n(bb(Z)/m bb(Z))$ 都是满射。]

现在我们准备证明 $SL_2(bb(Q))$ 的强逼近。

*定理 28.2.3 的证明.* 考虑 $SL_2(bb(Q))$ 在幂等拓扑中于 $SL_2(hat(bb(Q)))$ 内的闭包；我们得到一个闭子群。由于 $SL_2(bb(Q)) supset.eq SL_2(bb(Z))$，由定理 28.2.6，该闭包包含 $SL_2(bb(Z))$；但由引理 28.2.4，它于是包含
$SL_2(hat(bb(Q))) = SL_2(bb(Q)) SL_2(hat(bb(Z)))$！
因此 $SL_2(bb(Q)) subset.eq SL_2(hat(bb(Q)))$ 是稠密的。□

在上述背景下，我们现在准备陈述关于 $bb(Q)$ 上非定的四元数代数的强逼近的一个更一般的表述。下面的定理是主定理 28.5.3 的特例。

#thm("28.2.10", title: [强逼近])[$B$ 是 $bb(Q)$ 上的一个非定四元数代数，则 $B^1$ 在 $hat(B)^1$ 中稠密。]

若 $B$ 是定的，则 $O^1$ 是有限群（$1$），因而不可能在无限的幂等群 $hat(B)^1$ 中稠密。这个定理有如下重要应用。

#thm("28.2.11")[$O$ 是 $bb(Q)$ 上一个非定四元数代数中的艾希勒序。则下列陈述成立。

(a) 每个局部主右 $O$-理想实际上都是主理想，即 $\# Cls O = 1$。

(b) 每个局部同构于 $O$ 的序 $O'$ 实际上都同构于 $O$，即 $\# Typ O = 1$。

(c) 对任意整数 $m$，约化映射 $O^1 arrow.r (O/m O)^1$ 都是满射。]

*证明.* 分别将主定理 28.5.3、推论 28.5.6 及推论 28.5.14 特化，并使用 28.5.16。□

== 28.3　初等矩阵

在开始更一般的幂等探究之前，我们暂停一下，利用初等矩阵给出强逼近的第二个证明。

*28.3.1.* 设 $R$ 是一个整环。$SL_n(R)$ 中的一个初等矩阵（或称剪切变换）是指与单位矩阵仅在一个非对角元处不同的矩阵；这样的矩阵在左侧作用时执行初等行变换（将某一行的倍数加到另一行上），在右侧作用时执行初等列变换。对于 $n = 2$，初等矩阵是下列形式的矩阵：
$mat(1, b; 0, 1)$ 或 $mat(1, 0; c, 1)$，
其中 $b, c in R$。

*28.3.2.* 若 $F$ 是一个域，则由阶梯形理论（习题 28.3），$SL_n(F)$ 由初等矩阵生成。

#lem("28.3.3")[设 $R$ 是欧几里得整环，则 $SL_2(R)$ 由初等矩阵生成。]

*证明.* 计算
$mat(1, 1; 0, 1) mat(1, 0; -1, 1) mat(1, 1; 0, 1)
= mat(0, 1; -1, 0) =: eta$
表明 $eta$ 属于初等矩阵所生成的子群。

现在我们沿用初等因子定理的通常证明。设
$alpha = mat(a, b; c, d) in SL_2(R)$。
首先，假设 $b = 0$。则 $det(alpha) = a d = 1$；将 $a$ 倍的第二行加到第一行上，我们可以设 $b = 1$；然后在右侧乘以 $eta$，可以设 $a = 1$；接着进行初等行、列变换，得到 $b = c = 0$，于是 $d = 1$。类似地，若 $a = 0$，乘以 $eta$ 可使 $b = 0$，然后重复上述过程。

因此不妨设 $a, b ne 0$。由范数 $N$ 下的欧几里得算法，存在 $q, r in R$，使得 $a = b q + r$ 且 $N(r) < N(b)$。施加将 $-q$ 倍的第二列加到第一列上的初等矩阵，可以设 $a = 0$ 或 $N(a) < N(b)$。若 $a = 0$，则由上一段可知结论成立；否则，在右侧乘以 $eta$，交换两列，然后重复上述过程。由于 $N$ 取非负整数值，这一过程在有限步之后终止。□

#rem("28.3.4")[引理 28.3.3 对任意 $n ge 2$ 也成立；由归纳法可从上述结果推出：见习题 28.4。]

初等矩阵理论有如下引人注目的推论。

#prop("28.3.5")[设 $R$ 是戴德金整环。则对所有理想 $m subset.eq R$，映射
$SL_2(R) arrow.r SL_2(R/m)$
是满射。]

*证明.* 不妨设 $m$ 非零。由中国剩余定理，$R/m$ 是有限个局部阿廷主理想环的直积。因此 $R/m$ 是欧几里得环，并且由引理 28.3.3 的推广，群 $SL_2(R/m)$ 由初等矩阵生成：见习题 28.6。$SL_2(R/m)$ 中的每个初等矩阵都可提升为 $SL_2(R)$ 中的一个初等矩阵，命题得证。□

#cor("28.3.6")[设 $F$ 是一个整体域，$R subset.eq F$ 是带有适用集合 $S$ 的整体环。则映射
$SL_2(F) arrow.r SL_2(F^S) = product_(v n o t i n S) SL_2(F_v)$
的像是稠密的。]

*证明.* 为简便起见，记 $F = F^S$，$R = product_(v n o t i n S) R_v$。我们先证明 $SL_2(R) arrow.r SL_2(hat(R))$ 是稠密的。若 $U subset.eq SL_2(hat(R))$ 是开集，则 $U$ 包含形如
${ beta in SL_2(hat(R)) : beta equiv alpha_m (mod m) }$
的标准开邻域，其中 $alpha_m in SL_2(R/m)$，且 $m subset.eq R$。于是由命题 28.3.5 的满射性可知 $U sect SL_2(R) ne emptyset$。

对于命题本身，我们再次使用初等矩阵来论证。设 $alpha = (alpha_v)_v in SL_2(F)$；则除有限多个 $v$ 外，均有 $alpha_v in SL_2(R_v)$。对于这有限多个 $v$，由引理 28.3.2，$SL_2(F_v)$ 由初等矩阵生成，因此由 $F$ 中的强逼近（引理 28.7.2），我们可以用属于 $SL_2(F)$ 的元素逼近 $alpha_v$，并且该元素属于 $alpha_v$ 的任意给定开邻域；对于其余位，则应用上一段的结果，最后利用乘法的连续性即可。□

== 28.4　强逼近与理想类集

本节再给出强逼近的一个动机，将其与理想类集联系起来，正如艾希勒定理中预示的那样（见第 17.8 节）。

在本章余下部分，我们采用如下记号。设 $R$ 是带有适用集合 $S$ 的整体环，$F = F r a c R$ 是其整体域。设 $B$ 是 $F$ 上的一个四元数代数，且 $O subset.eq B$ 是一个 $R$-序。

*28.4.1.* 根据 27.7.1，约化范数映射
#eqn("28.4.2")[$nrd: Cls O = B^times backslash B^times / O^times arrow.r F^times_>Omega_0 backslash F^times / nrd(O^times)$]
是满射。于是由类域论 27.7.4，陪域
$F^times_>Omega_0 backslash F^times / nrd(O^times) = C l G(O)_R$
可以描述为一个类群。

我们很快将看到的关键点是：当群 $B^1$ 满足强逼近时，约化范数映射是单射，因而是双射。但在到达那里之前，我们还需要作一些解释。

现在我们研究约化范数映射 (28.4.2) 的单射性。这个映射仅仅是（有基点）集合之间的映射，所以首先我们说明，只需考察一个适当的核即可。

*28.4.3.* 对所有 $beta in B^times$，映射
$alpha O mapsto alpha O beta$
给出双射
$Cls O = B^times backslash B^times / O^times arrow.l.r B^times backslash B^times / O'^times = Cls O'$
其中 $O' := B sect beta^(-1) O beta$ 与 $O$ 同属一个连通类（局部同构）。因此，考虑所有与 $O$ 连通的序 $O'$ 的映射 (28.4.2) 是合理的，即考虑整个属 $Gen O$。我们回忆，型集是有限的（推论 27.6.25；在数域情形中，也可利用数论几何由主定理 17.7.1 得到）。

我们的研究将涉及约化范数映射的核：
#eqn("28.4.4")[$B^1 := { alpha in B^times : nrd(alpha) = 1 } subset.eq B^1 := { alpha in hat(B)^times : nrd(alpha) = 1 }$]

#ex("28.4.5")[若 $B = (a, b | F)$，则 $B^1$ 有如下丢番图描述：
$B^1 tilde.eq { (x, y, z, w) in F^4 : x^2 - a y^2 - b z^2 + a b w^2 = 1 }$，
而群 $B^1$ 由所有位处的局部解组成；对于几乎所有 $v in P l F$，这些解属于 $R_v^4$。]

#lem("28.4.6")[设 $O subset.eq B$ 是一个 $R$-序。则对于所有 $O' in Gen O$，约化范数映射 (28.4.2) 都是单射，当且仅当对于所有 $O' in Gen O$，有
$B^1 subset.eq B^times O'^times$。]

*证明.* 若 (28.4.2) 是单射的，则给定 $alpha in B^1$，有
$nrd(alpha O^times) = nrd(O^times)$，
所以对某个 $z in B^times$，有
$alpha O^times = z O^times$，从而
$alpha in z O^times subset.eq B^times O^times$。

反过来，由于
$nrd: B^times arrow.r F^times_>Omega_0$
以及
$nrd: O^times arrow.r nrd(O^times)$
都是满射，为证明对 $O$ 而言 $nrd$ 是单射，我们可以证明：若 $nrd(alpha) = nrd(beta) in F^times$，则对某个 $z in B^times$，有
$alpha O^times = z beta O^times$。我们考察
$(alpha beta^(-1))(beta O beta^(-1)) = (alpha beta^(-1)) O'$，
其中如上所述，
$O' = B sect beta O beta^(-1) in Gen O$。
由于 $alpha beta^(-1) in B^1$，由假设
$alpha beta^(-1) = z mu' = z(beta mu beta^(-1))$，
其中 $z in B^times$ 且 $mu in O^times$。因此
$alpha O = z beta mu O = z beta O$，从而该映射是单射。□

*28.4.7.* 我们有
$B^times O^times sect B^1 = B^1 O^1$
当且仅当
$nrd(O^times) = F^times_>Omega_0 sect nrd(O^times)$
（习题 28.10）。

*28.4.8.* 假设 $B^1$ 在 $B^1$ 中稠密。我们断言，对于所有序 $O$，有
$B^1 subset.eq B^1 O^1 subset.eq B^times O^times$。
事实上，若 $alpha = (alpha_p)_p in B^1$，则
$alpha O^1 subset.eq B^1$
是开集，因此存在 $alpha in B^1$，使得
$alpha = alpha gamma$，其中 $gamma in O^1$，于是
$alpha = alpha gamma^(-1) in B^1 O^1$。

我们不应期待 28.4.8 的假设对所有四元数代数都成立：见习题 28.7。

== 28.5　陈述与首次应用

本节建立并陈述强逼近定理，然后推导出若干应用。在全文中，我们简写 $B^S = B$。

#defn("28.5.1")[称 $B$ 是 $S$-不定的（或称 $B$ 满足 $S$-艾希勒条件），如果 $S$ 中含有一个在 $B$ 中不分歧的位。]

*28.5.2.* 如果 $F$ 是数域，则此定义与定义 17.8.1 一致；由于复位必然分裂，而 $S$ 包含阿基米德位，所以如果四元数代数 $B$ 在数域 $F$ 上是 $S$-定的，那么 $F$ 是全实数域。

#thm("28.5.3", title: [强逼近])[设 $B$ 是整体域上的四元数代数，并假设 $B$ 是 $S$-不定的。那么 $B^1$ 在 $hat(B)^1$ 中稠密。]

*28.5.4.* 可以从如下非正式的角度来理解强逼近：如果 $B_v^1$ 不是紧的，那么 $B^1$ 便有足够的空间在 $B_v^1$ 中“散开”，从而相应地，$B^1$ 在 $S$-有限部分 $hat(B)^1$ 中稠密。

假设 $hat(B)_S^1 = product_(v in S) B_v^1$ 非紧，对于 $B^1$ 在 $hat(B)^1$ 中稠密这一结论显然是必要的。事实上，如果 $hat(B)_S^1 = product_(v in S) B_v^1$ 是紧的，那么由于 $B^1$ 在 $hat(B)^1$ 中离散，子群 $B^1 hat(B)_S^1 subset.eq hat(B)^1$ 在 $hat(B)^1$ 中是闭的，并且 $B^1 hat(B)_S^1 ne hat(B)^1$。另一方面，如果 $B^1$ 在 $hat(B)^1$ 中稠密，那么加上 $v in S$ 对应的分量后，$B^1 hat(B)_S^1 subset.eq hat(B)^1$ 也应当是稠密的。这产生矛盾。

我们将在接下来的两节中给出强逼近的两个证明。现在先考虑一些应用。

我们研究强逼近的主要动机是下面的命题。回忆与 $O$ 相关的类群 27.7.4。

#thm("28.5.5")[如果 $B$ 是 $S$-不定的，那么对于任意包含于 $B$ 中的 $R$-序 $O$，约化范数映射
$ nrd: Cls(O) = B^times backslash hat(B)^times / hat(O)^times arrow.r Cl_(G(O), R) = F^times_(>Omega_0) backslash F^times / nrd(hat(O)^times) $
是双射；特别地，如果 $I$ 是局部主的右 $O$-理想，那么 $I$ 是主理想，当且仅当 $nrd(I)$ 在类群 $Cl_(G(O),R)$ 中是主理想。]

*证明.* 合并引理 28.4.6 和 28.4.8 即得。$square$

#cor("28.5.6")[如果 $B$ 是 $S$-不定的，且 $Cl_(G(O),R)$ 是平凡的，那么 $Typ(O)$ 是平凡的，即每个局部同构于 $O$ 的序 $O'$ 实际上都同构于 $O$。]

*证明.* 由引理 17.4.13，类集 $Cls(O)$ 满射到 $Typ(O)$；而后者由定理 28.5.5 可知是平凡的。$square$

*28.5.7.* 更一般地，我们可以用另一个（广义的）类群来处理 $O$ 的型集。回忆 (27.6.24)：
$ Typ(O) arrow.l.r B^times backslash hat(B)^times / N_(hat(B)^times)(hat(O)). $

令
#eqn("28.5.8")[$G_N(O) := F^times_(>Omega_0) nrd(N_(hat(B)^times)(hat(O))) subset.eq F^times.$]

由于 $hat(O)^times subset.eq N_(hat(B)^times)(hat(O))$，所以 $G_N(O) supset.eq G(O)$。相应地，定义类群
#eqn("28.5.9")[$Cl_(G_N(O),R) := F^times / G_N(O).$]

于是存在阿贝尔群的满射
$ Cl_(G(O),R) arrow.r Cl_(G_N(O),R). $

#cor("28.5.10")[如果 $B$ 是 $S$-不定的，那么约化范数诱导双射
$ nrd: Typ(O) tilde.eq Cl_(G_N(O),R). $]

*证明.* 在定理 28.5.5 的双射中进一步对正规化子取商即可。$square$

*28.5.11.* 回到 17.4.16，当 $B = M_2(F)$ 且 $O = M_2(R)$ 时，我们计算得到
$ nrd(N_(B^times)(O)) = F^(times 2) R^times ，$
所以
$ Cl_(G_N(O),R) = Cl(R) / (Cl(R))^2 。$
因此由推论 28.5.10，$O$ 中极大序的型由下式给出：
$ [a] ，$其中 $[a]$ 取遍 $(Cl(R))/(Cl(R))^2$ 的一组代表元。

强逼近的另外两个直接应用——它们也是我们研究强逼近的动机——现在显现出来。

#cor("28.5.12")[设 $B$ 是 $S$-不定的。那么
$ hat(B)^1 = B^1 hat(O)^1 quad "and" quad B^1 = B^1 O^1. $]
#eqn("28.5.13")[$hat(B)^1 = B^1 hat(O)^1 quad "and" quad B^1 = B^1 O^1.$]

*证明.* 包含关系 $B^1 hat(O)^1 subset.eq hat(B)^1$ 显然成立；当 $B^1$ 在 $hat(B)^1$ 中稠密时，由 28.4.8 得到反向包含。对于第二个等式，由
$ hat(B) = B times hat(B)_S $ 和 $hat(O) = O times hat(B)_S$，
取范数为 $1$ 的单位，并将等式 (28.5.13) 两边乘以
$hat(B)_S^1 = product_(v in S) B_v^1$，即可得到结论。$square$

#cor("28.5.14")[设 $B$ 是 $S$-不定的。令 $m subset.eq R$ 是一个理想。那么约化映射
$ O^1 arrow.r (O/m O)^1 $
是满射。此外，$O^1$ 在 $hat(O)^1$ 中稠密。]

*证明.* 对于任意 $alpha_m in (O/m O)^1$，由强逼近，开集
$ { beta in O^1 : beta equiv alpha_m (mod m O) } subset.eq hat(O)^1 $
包含某个
$ alpha in B^1 c a p hat(O)^1 = O^1 ，$
且该元素在约化映射下映到 $alpha_m$。第二个结论直接由拓扑的定义以及上述论证得到。$square$

现在我们为一大类序命名；对于这些序，控制主性的群 $G(O)$ 可以被显式给出。

#defn("28.5.15")[称包含于 $B$ 中的 $R$-序 $O$ 是局部范数极大的，如果
$ nrd(O^times) = R^times. $]

等价地，$O$ 是局部范数极大的，当且仅当对于 $R$ 的每个非零素理想 $p$，约化范数映射
$ nrd: O_p^times arrow.r R_p^times $
都是满射。

#ex("28.5.16")[如果 $O$ 是极大序，那么 $O$ 是局部范数极大的（引理 13.4.9）；更一般地，如果 $O$ 是艾希勒序，那么 $O$ 是局部范数极大的（习题 23.3）。]

某些定理 28.5.5 的特殊情形在应用中十分重要。回忆 $Omega subset.eq Ram(B)$ 是实分歧位的集合，而 17.8.2 中定义的 $Cl_(Omega,R)$ 是与 $Omega$ 相关的类群，它是窄类群的一个商。

#cor("28.5.17")[设 $F$ 是数域，令 $S$ 为 $F$ 的阿基米德位集合。假设 $B$ 是 $S$-不定的，且 $O subset.eq B$ 是局部范数极大的 $R$-序。那么
$ nrd: Cls(O) arrow.r Cl_(Omega,R) $
是双射。]

*证明.* 注意到由例 27.7.7 有 $Cl_(G(O),R) = Cl_(Omega,R)$，所以这只是定理 28.5.5 的重新表述。$square$

#prop("28.5.18")[令 $T supset.eq S$ 是一组生成 $Cl_(G(O),R)$ 的素理想，并假设 $B$ 是 $T$-不定的。那么 $Cls(O)$ 中的每个类都包含一个整数的（可逆的右）$O$-理想，其约化范数支撑在集合 $T$ 中。]

*证明.* 令 $R(T)$ 表示在 $T$ 中的素理想处对 $R$ 作（进一步的）局部化。我们将定理 28.5.5 应用于序
$ O(T) := O tensor_R R(T) ；$
于是得到双射
$ Cls(O(T)) arrow.r Cl_(G(O(T)),R(T)). $
但是 $Cl_(G(O(T)),R(T))$ 是 $Cl_(G(O),R)$ 对 $T$ 中素理想取商所得的群，因而根据假设是平凡的。因此，如果 $I$ 是右 $O$-理想，那么
$ I(T) := I tensor_R R(T) $
满足 $I(T) = alpha O(T)$，其中 $alpha in B^times$。令 $J = alpha^(-1) I$。则 $[J]_R = [I]_R$，并且对于所有不属于 $T$ 的素理想 $p$，有 $J_p = O_p$，所以 $J$ 的约化范数支撑在 $T$ 中。将 $J$ 替换为 $a J$，其中 $a in R$ 非零且支撑在 $T$ 中，可以进一步设 $J subset.eq O$ 是整数理想，于是结论成立。$square$

#ex("28.5.19")[设 $B$ 是全实（数）域 $F$ 上的定四元数代数，令 $S$ 为阿基米德位集合，于是 $R = Z_F$。令 $O$ 为 $B$ 中的局部范数极大 $R$-序。假设 $Cl_(Omega,R) = {1}$，并令 $p subset.eq R$ 是一个在 $B$ 中不分歧的素理想。那么由命题 28.5.18，$Cls(O)$ 中的每个理想类都包含一个整数 $O$-理想，其约化范数是 $p$ 的幂。

作为特殊情形，可以取 $F = Q$：此时 $Cl_(Omega,Z) = Cl^+(Z) = {1}$。因此，如果 $B$ 是判别式为 $D$ 的 $Q$ 上的定四元数代数，且 $O subset.eq B$ 是局部范数极大的序（例如艾希勒序），那么对于满足 $p not| D$ 的素数 $p$，每个可逆右 $O$-理想类都可以由一个整数理想表示，该理想的约化范数是 $p$ 的幂。]

== 28.6　进一步的应用

我们继续讨论强逼近的其他应用。

强逼近的下一个推论，是对关于范数的哈塞–施密特定理（主定理 14.7.4）的如下改进。

#thm("28.6.1", title: [艾希勒的范数定理])[假设 $B$ 是 $S$-不定的，并令 $n in R c a p F^times_(>Omega_0)$。那么存在一个在 $R$ 上整的 $alpha in B^times$，使得 $nrd(alpha) = n$。]

*证明.* 由主定理 14.7.4，存在 $alpha in B^times$ 使得 $nrd(alpha) = n$。对于每个素理想 $p$，集合
$ U_p := { beta_p in B_p^1 : trd(beta_p alpha) in R_p } $ #footnote[这里的 $trd$ 表示约化迹。]
#eqn("28.6.2")[$U_p := { beta_p in B_p^1 : trd(beta_p alpha) in R_p }$]
是开且闭的，因为 $trd$ 连续；此外 $U_p$ 非空：如果 $p in Ram(B)$，那么 $alpha_p$ 已经在 $R_p$ 上整，因而 $1 in U_p$；否则 $B_p tilde.eq M_2(F_p)$，且 $alpha_p$ 处于有理标准形。于是我们可以设
$ alpha_p = mat(0, -n; 1, t) ，$
其中 $t = trd(alpha_p) in R_p$。计算得到
$ trd(mat(0, 1; -1, 0) mat(0, -n; 1, t)) = trd(mat(1, t; 0, n)) = n + 1 in R_p, $
即
#eqn("28.6.3")[$trd(mat(0, 1; -1, 0) mat(0, -n; 1, t)) = trd(mat(1, t; 0, n)) = n + 1 in R_p.$]
从而
$ beta_p = mat(0, 1; -1, 0) in U_p 。$

令
$ U := (product_p U_p) c a p B^1 ；$
于是 $U$ 是开且非空的。由强逼近，存在 $beta in U c a p B^1$。因此
$ trd(beta alpha) in product_p R_p = R $
且
$ nrd(beta alpha) = nrd(alpha) = n 。$
所以 $beta alpha$ 即为所求。$square$

令
$ R^times_(>Omega_0) := R^times c a p F^times_(>Omega_0) $
为在 $v in Omega$ 处为正的单位所成的子群，其中 $Omega$ 是 $B$ 中实分歧位的集合。

#cor("28.6.4")[假设 $B$ 是 $S$-不定的，且 $Cl_(Omega,R)$ 是平凡的。令 $O subset.eq B$ 是艾希勒 $R$-序。那么
$ nrd(O^times) = R^times_(>Omega_0). $]

*证明.* 令 $u in R^times_(>Omega_0)$。我们对定理 28.6.1 的论证稍作修改后重复使用。令 $M$ 为 $O$ 的层。

令 $p mid M$ 为整除层 $M$ 的素理想。我们选取同构
$ B_p tilde.eq M_2(F_p) ，$
使得 $alpha_p$ 处于有理标准形，并令 $O'_p$ 为 $M_2(F_p)$ 中与 $O$ 具有相同层的标准艾希勒序。定义
$ U_p := { beta_p in B_p^1 : beta_p alpha in O'_p }. $

由于乘法连续，这仍然是一个开条件；并且计算
$ mat(t, u^(-1); -1, 0) mat(1, 0; 0, u) = mat(t, 1; -1, 0) $
表明 $U_p ne emptyset$。

对于所有其他满足 $p not| M$ 的素理想 $p$，我们按照 (28.6.2) 定义 $U_p$。如定理 28.6.1 的证明中一样，我们找到 $beta in B^1$，使得 $nrd(beta alpha) = u$，并且令 $gamma' = beta alpha$，满足对所有 $p mid M$ 都有 $gamma'_p in O'_p$。

由于 $gamma'$ 是整的，它属于某个 $R$-序 $O'$，该序在所有 $p mid M$ 处等于 $O'_p$，而在所有 $p not| M$ 处是极大序。因此 $O'$ 是层为 $M$ 的艾希勒序。

最后，由于 $Cl_(G(O),R) = Cl_(Omega,R)$ 是平凡的，型集 $Typ(O)$ 也由推论 28.5.6 可知是平凡的。因此
$ O = nu O' nu^(-1) $
对于某个 $nu in B^times$ 成立，并且
$ gamma = nu gamma' nu^(-1) in O $
满足 $nrd(gamma) = u$，这就是所需结论。$square$

#ex("28.6.5")[设 $O$ 是 $F = Q$ 上一个不定四元数代数中的艾希勒序。那么由推论 28.6.4，
$ nrd(O^times) = { plus.minus 1 } 。$
特别地，存在 $gamma in O^times$ 使得 $nrd(gamma) = -1$。]

*注 28.6.6.* 我们将在发展选择性的理论之后证明推论 28.6.4 的一个更强版本：见推论 31.1.11。

为结束本节，我们考虑右分式理想主化的一种变体：进一步要求生成元的约化范数是全正的。

*28.6.7.* 设 $F$ 是数域。令
$
B^times_(>0) = { alpha in B^times : v(op("nrd")(alpha)) > 0 " 对所有实位 " v }.
$
约化范数给出映射
$
B^times / B^times_(>0) arrow.r F^times_(>Omega_0) / F^times_(>0),
$
且该商是有限阿贝尔 $2$-群，因此特别地，$B^times_(>0) subset.eq B^times$ 具有有限指数。

设 $I,J subset.eq B$ 是 $R$-格。若存在 $alpha in B^times_(>0)$ 使得 $alpha I = J$，则称 $I,J$ 属于同一个窄右类；相应地，记 $O$ 的窄（右）类集合为
$
Cls^+_R O.
$
如引理 27.6.8 中一样，选择一个局部生成元后，有双射
$
Cls^+_R O arrow.l.r B^times_(>0) backslash B^times / O^times.
$
投影映射
$
Cls^+_R O arrow.r Cls_R O
$
具有有限纤维，因为 $B^times_(>0) subset.eq B^times$ 具有有限指数。因此，由于 $Cls_R O$ 是有限集合，$Cls^+_R O$ 也同样是有限集合。

#cor("28.6.8")[设 $F$ 是数域，并设 $B$ 是 $S$-定定的。则由约化范数诱导的映射
$
op("nrd"): Cls^+_R O arrow.l.r B^times_(>0) backslash B^times / O^times arrow.r F^times_(>0) backslash F^times / op("nrd")(O^times) =: Cl^+_G(O)_R
$
是双射。]

*证明.* 重复引理 28.4.6 证明中的论证，我们看到，对于所有序 $O' in Gen O$，映射 (28.6.9) 是单射，当且仅当
$
B^1 subset.eq B^times_(>0) O'^times
$
对所有 $O' in Gen O$ 都成立。而后一个条件由强逼近（推论 28.5.12）得到：
$
B^1 subset.eq B^1 O'^1 subset.eq B^times_(>0) O'^times
$
对所有 $R$-序 $O'$ 都成立。$square$

#prop("28.6.10")[设 $F$ 是数域。假设 $B$ 是 $S$-不定的，并且
$
Cl^+_G(O)_R = Cl_G(O)_R.
$
对每个不属于 $Omega$ 的实位 $v$，令 $epsilon_v in { plus.minus 1 }$。则存在 $gamma in O^times$，使得对所有不属于 $Omega$ 的实位 $v$，都有
$
"sgn"(v(op("nrd")(gamma))) = epsilon_v.
$

特别地，若 $F = bb(Q)$，且 $O$ 是不定四元数代数 $B$ 中的一个局部范数极大的 $bb(Z)$-序，则存在 $gamma in O^times$ 使得
$
op("nrd")(gamma) = -1.
$]

*证明.* 取 $a in F^times$，使得对所有不属于 $Omega$ 的实位 $v$ 有 $v(a) = epsilon_v$，并且 $a R$ 在 $Cl_G(O)_R$ 中的类是平凡的：这些条件共同对实锥中的元素施加了同余条件。由哈塞–席勒范数定理，存在 $alpha in B^times$ 使得
$
op("nrd")(alpha) = a.
$
因此，$op("nrd")(alpha O)$ 在
$
Cl^+_G(O)_R = Cl_G(O)_R
$
中的类是平凡的。

但由 (28.6.9)（强逼近的一个推论），存在 $beta in B^times_(>0)$ 使得
$
beta O = alpha O,
$
从而 $beta = alpha gamma$，其中 $gamma in O^times$。由于 $beta$ 是全正的，对于所有实位 $v n o t i n Omega$，有
$
"sgn"(v(op("nrd")(gamma))) = "sgn"(v(op("nrd")(alpha))) = epsilon_v,
$
证明完毕。

对于第二个断言，只需注意
$
Cl^+_bb(Z) = Cl_bb(Z) = {1}
$
并回忆 $op("nrd")(O^times) subset.eq { plus.minus 1 }$。$square$

*注 28.6.11.* 更一般地，设 $B$ 是整体域 $F$ 上的中心单代数。若存在一个位 $v in S$ 使得 $B_v$ 不是除代数，则称 $B$ 满足 $S$-艾希勒条件。（在本文中，对于四元数代数，我们更喜欢使用“$S$-不定”这一术语，因为它很容易传达这一概念，但这两个术语都很常见。）

若 $F$ 是数域且 $S$ 是 $F$ 的阿基米德位集合，则 $B$ 满足 $S$-艾希勒条件，当且仅当 $B$ 不是全定四元数代数（习题 28.5）。因此这是一个温和的条件，而四元数代数的情形需要特殊的努力。

当 $B$ 满足 $S$-艾希勒条件时，$B^1 arrow.r B^1$ 是稠密的；对于 $O subset.eq B$ 为极大 $R$-序，一个局部主右分式 $O$-理想 $I subset.eq B$ 是主理想，当且仅当其约化范数
$
op("nrd")(I) subset.eq R
$
在 $Cl^Omega_R$ 中是平凡的，其中
$
Omega = { v in P l F : v " 是实位且 " B_v tilde.eq Mat_n(H) }.
$
这推广了四元数代数的情形。

艾希勒证明了定理 28.5.5 以及上一段中更一般的陈述 [Eic37, Satz 2]，并给出了若干种重述及应用 [Eic38a, Eic38c]。完整的论述见 Reiner [Rei2003, §34]。

== 28.7　第一种证明

现在我们开始证明定理 28.5.3 中的强逼近；我们大致遵循艾希勒范数定理证明中的相同思路，但这里我们所关注的是迹。换言之，我们把元素的强逼近替换成迹的强逼近，然后只需追踪共轭类即可。

我们先给出整体域 $F$ 的弱逼近与强逼近的陈述。

#lem("28.7.1", title: [$F$ 的弱逼近])[设 $S subset.eq P l F$ 是一个有限非空位集合。则映射
$
F arrow.r F_S := product_(v in S) F_v
$
以及
$
F^times arrow.r F^times_S := product_(v in S) F_v^times
$
的像都是稠密的。]

*证明.* 参见例如 Neukirch [Neu99, Theorem II.3.4] 或 O’Meara [O’Me73, §11E]。$square$

#lem("28.7.2", title: [$F$ 的强逼近])[设 $S subset.eq P l F$ 是一个有限非空位集合。则映射
$
F arrow.r F_(not S) := product_(v n o t i n S) F_v
$
的像是稠密的。]

*证明.* 参见例如 Neukirch [Neu99, Exercise III.1.1] 或 O’Meara [O’Me73, §33G]。$square$

我们回忆 $B$ 是 $F$ 上的四元数代数，并记
$
B_S = product_(v in S) B_v.
$

#prop("28.7.3", title: [$B$ 的弱逼近])[设 $S subset.eq P l F$ 是一个有限非空位集合。则映射
$
B arrow.r B_S, quad B^times arrow.r B^times_S, quad B^1 arrow.r B^1_S
$
的像都是稠密的。]

*证明.* 由 $F$ 的弱逼近（引理 28.7.1），$F$ 在
$
product_(v in S) F_v
$
中稠密。选择 $B$ 的一个 $F$-基，我们有作为拓扑 $F$-向量空间的同构
$
B tilde.eq F^4,
$
因此逐坐标进行逼近，就得到 $B$ 在
$
product_(v in S) B_v
$
中稠密。乘法情形更是如此，只需限制开邻域即可。

最后处理 $B^1$。由习题 7.31，我们知道
$
B^1 = [B^times, B^times]
$
是换位子群。设
$
(gamma_v)_v in product_(v in S) B^1_v.
$
则对每个 $v in S$，都可以写成
$
gamma_v = alpha_v beta_v alpha_v^(-1) beta_v^(-1),
quad alpha_v,beta_v in B^times.
$
然后由 $B^times$ 的弱逼近，可以找到序列 $alpha_n in B^times$，使得
$
alpha_n arrow.r (alpha_v)_v in B^times_S,
$
同样可以找到
$
beta_n arrow.r (beta_v)_v.
$
由于乘法是连续的，得到
$
gamma_n = alpha_n beta_n alpha_n^(-1) beta_n^(-1)
arrow.r (gamma_v)_v in B^1.
$
$square$

接下来，我们需要逼近多项式；这种引理最初在第 14.7 节中用于证明哈塞–席勒范数定理，而这里我们需要另一个变体。

#lem("28.7.4")[设 $S subset.eq P l F$ 是一个有限非空位集合，且 $Sigma subset.eq P l F$ 是一个有限的非复位集合，并且 $S c a p Sigma = emptyset$。设 $t in B$，使得对 $v in Sigma$，多项式
$
x^2 - t_v x + 1 in F_v[x]
$
不可约。

设 $epsilon > 0$。则存在 $t in F$，使得：

+ $f(x) = x^2 - t x + 1$ 在 $F$ 上不可约且可分；
+ 对所有 $v in Sigma$，有 $abs(t - t_v)_v < epsilon$；
+ 对所有 $v in Sigma$，$f(x)$ 在 $F_v$ 上不可约；以及
+ 对所有 $v n o t i n S union Sigma$，有 $abs(t - t_v)_v le 1$。]

*证明.* 我们如同引理 14.7.6（以及推论 14.7.8）中一样论证，但现在使用强逼近（引理 28.7.2）而不是弱逼近。我们的工作稍微容易一些，因为我们只要求不可约性，而不要求可分性。

由于 $S$ 非空，由 $F$ 的强逼近可以找到任意接近 $t$ 的 $t$，从而保证所需的不等式成立，并保证对 $v in Sigma$，$f(x)$ 在 $F_v$ 上不可约；为了保证 $f(x)$ 可分，只需避开轨迹
$
t^2 = 4,
$
同样地，我们可以确保 $f(x)$ 不可约。$square$

现在我们开始强逼近的证明。

*证明（主定理 28.5.3）.* 我们遵循 Vignéras [Vig80a, Théorème III.4.3]；对于 $F = bb(Q)$ 的情形，也参见 Miyake [Miy2006, Theorems 5.2.9–5.2.10]。我们证明 $B^1$ 的闭包等于 $B^1$。设
$
gamma = (gamma_v)_v in B^1;
$
我们将找到一个收敛到 $gamma$ 的 $B^1$ 中元素序列。

*步骤 1：设置。* 我们声称，由康托尔式对角化论证，只需考虑对除有限多个 $v$ 外均有 $gamma_v = 1$ 的情形。事实上，对于一个与 $S$ 不相交的有限集合 $T subset.eq P l F$，令 $gamma[T]$ 为如下伊代尔：将 $gamma$ 中满足 $v n o t i n T$ 的分量 $gamma_v$ 替换为 $1$。于是，对于一列最终包含每个位 $v$ 的集合 $T$，有
$
gamma[T] arrow.r gamma.
$
因此，如果我们能够找到分别收敛到每个 $gamma[T]$ 的 $B^1$ 中序列，那么由于 $P l F$ 是可数的，就可以对角化得到一个收敛到 $gamma$ 的序列。

所以不妨设除有限多个 $v$ 外均有 $gamma_v = 1$。为了找到一个收敛到 $gamma$ 的 $B^1$ 中序列，我们在证明中的策略如下：在 $gamma$ 的不断缩小的开邻域中，首先找到一个元素，使其约化特征多项式接近该开邻域中的某个元素，然后通过 $B^times$ 共轭，使极限本身相匹配。

为此，令 $O subset B$ 是一个参考 $R$-序，令 $T subset.eq P l F$ 是一个与 $S$ 不相交的有限位集合，其中包含满足 $gamma_v ne 1$ 的素位 $v$ 以及 $S$ 外 $B$ 的分歧位。我们考虑如下形式的开邻域：
$
U = product_(v in T) gamma_v U_v times product_(v n o t i n S union T) O^1_v,
$
其中 $U_v subset.eq B^1_v$ 是 $1$ 的一个开邻域。

*步骤 2：多项式逼近。* 现在进入多项式逼近步骤：我们将证明存在 $alpha in B^times$，使得
$
B^1 c a p alpha^(-1) U alpha ne emptyset.
$
（在这一阶段，这几乎是我们所能期待的最好结果：如果通过逼近多项式来论证，我们至多只能期望得到共轭意义下的结果。）

我们按如下方式定义伊代尔 $t$ 的各个分量。

+ 若 $v n o t i n S union T$，取
  $
  t_v = op("trd")(gamma_v) = 2.
  $
+ 若 $v in T$ 且 $B$ 在 $v$ 处不分歧，取
  $
  t_v = op("trd")(gamma_v).
  $
+ 若 $v in T$ 且 $B$ 在 $v$ 处分歧，选择
  $
  mu_v in gamma_v U_v
  $
  使得 $mu_v in B_v$ 在 $F_v$ 上可分，并取
  $
  t_v = op("trd")(mu_v).
  $
  由于 $B_v$ 是除代数，$F_v[mu_v]$ 是一个域，因此其约化特征多项式不可约。
+ 若 $v in S$ 且 $B$ 在 $v$ 处分歧，取 $t_v in F_v$，使得
  $
  x^2 - t_v x + 1
  $
  不可约；由引理 14.7.5，此类元素 $t_v$ 存在。

剩下的位是满足 $v in S$ 且 $B$ 在 $v$ 处不分歧的那些位。由 $B$ 是 $S$-不定这一假设，我们知道至少有一个这样的分裂位
$
v_"spl" in S
$
尚未处理（特别地，
$
v_"spl" n o t i n Ram B union T
$
）。

现在应用我们的多项式逼近引理 28.7.4，得到存在 $t in F$，使得
$
f(x) = x^2 - t x + 1
$
在 $F$ 上可分且不可约，并且对所有 $v in Ram B$，$f(x)$ 在 $F_v$ 上不可约，同时 $t$ 可以任意接近 $t$。令
$
K = F[x] slash (f(x)).
$
于是，要么 $Ram B = emptyset$，此时 $K arrow.r B$ 自动成立；要么 $Ram B ne emptyset$，此时 $f(x)$ 不可约，并且由嵌入的局部–整体原理（命题 14.6.7），有
$
K arrow.r B.
$
令 $beta in B^1$ 具有最小多项式 $f(x)$。由于
$
t in op("trd")(U)
$
且约化迹是一个开（线性）映射，通过更接近的逼近，我们可以设
$
op("trd")(beta) in op("trd")(U).
$
因此存在
$
gamma' in U
$
使得
$
op("trd")(beta) = op("trd")(gamma'),
$
从而 $beta,gamma'$ 具有相同的不可约最小多项式。由斯科伦–诺特定理（推论 7.7.3），存在 $alpha in B^times$ 使得
#eqn("28.7.5")[$beta = alpha^(-1) gamma' alpha.$]

*步骤 3：找到一个序列。* 然后，我们对包含 $gamma$ 的一列开邻域 $U_n$ 重复上述论证，使得
$
intersection_(n) U_n = { gamma };
$
于是得到序列
#eqn("28.7.6")[$B^1 n i beta_n = alpha_n^(-1) gamma'_n alpha_n in alpha_n^(-1) U_n alpha_n.$]

由于 $gamma'_n in U_n$，有
$
gamma'_n arrow.r gamma,
$
特别地，对于
$
v in P l F backslash (S union T),
$
有
$
gamma'_(n,v) arrow.r gamma_v = 1.
$

*步骤 4：协调序列。* 通过“协调”共轭元 $alpha_n$，我们将分两步（子步骤）构造一个趋于 $gamma$ 的 $B^1$ 中的序列。首先，由主定理 27.6.14，$w i d e h a t{B}^times / B^times$ 是紧的。因此取一个子序列后，可设 $alpha_n = delta_n mu_n$，其中 $mu_n in B^times$ 且 $delta_n arrow.r delta = (delta_v)_v in w i d e h a t{B}^times$。其次，由 $B$ 的弱逼近（命题 28.7.3），$B^times$ 在 $p r o d_(v in T) B_v^times$ 中稠密，因此存在一个来自 $B^times$ 的序列 $nu_n$，使得 $nu_n arrow.r (delta_v)_(v in T)$。

*步骤 5：结论。* 为了得出结论，我们考察序列
#eqn("28.7.7")[$(nu_n mu_n) beta_n (nu_n mu_n)^(-1) = (nu_n delta_n^(-1)) gamma'_n (delta_n nu_n^(-1)).$]

我们断言该序列趋于 $gamma$。对于 $v in T$，有 $nu_(n,v) delta_(n,v)^(-1) arrow.r delta_v delta_v^(-1) = 1$，因此
#eqn("28.7.8")[$(nu_(n,v) delta_(n,v)^(-1)) gamma'_(n,v) (delta_(n,v) nu_(n,v)^(-1)) arrow.r gamma_v.$]

另一方面，对于 $v in P l(F) setminus (S union T)$，有 $gamma'_(n,v) arrow.r 1$，于是
#eqn("28.7.9")[$(nu_(n,v) delta_(n,v)^(-1)) gamma'_(n,v) (delta_(n,v) nu_(n,v)^(-1)) arrow.r 1 = gamma_v.$]

综合这些情形可知，$(nu_n mu_n) beta_n (nu_n mu_n)^(-1) arrow.r gamma$，因此 $gamma$ 属于 $B^1$ 的闭包。□

#rem("28.7.10")[强逼近还有如下更一般的表述。设 $G$ 是整体域 $F$ 上的半单、单连通代数群。设 $S$ 是一个适格集合，其中包含一个使 $G(F_v)$ 非紧的位 $v$。那么 $G(F)$ 在 $G(F_(not S))$ 中稠密；此时称 $G$ 满足（相对于 $S$ 的）强逼近。对于数域，Kneser [Kne66a, Kne66b] 和 Platonov [Pla69, Pla69-70] 证明了强逼近；对于函数域，则由 Margulis 和 Prasad [Pra77] 证明。另见 Platonov–Rapinchuk [PR94, Theorem 7.12]。关于综述、讨论和参考文献，参见 Rapinchuk [Rap2014]，以及 Scharlau 对 Kneser 工作的介绍 [Scha2009, §2.1]。]

== 28.8　第二种证明

由于强逼近十分重要，我们现在给出它的第二种证明；其基本要素相同，但借助一些群论事实简化了前一证明的最后几个步骤。我们遵循 Swan [Swa80, §14]，其中引用了 Kneser [Kne66a, Kne66b]、Platonov [Pla69-70] 和 Prasad [Pra77]；另见 Kleinert 的阐述 [Klt2000, §4.2]。

令 $Z := c l(B^1) le B^1$ 为 $B^1$ 在 $B^1$ 中的闭包。对于 $v n o t i n S$，我们通过在第 $v$ 个分量取 $(..., 1, alpha_v, 1, ...)$，将 $B_v^1$ 嵌入 $B^1$。

#lem("28.8.1")[若对几乎所有 $v n o t i n S$ 都有 $B_v^1 subset.eq Z$，则 $Z = B^1$。]

*证明.* 设存在有限集合 $T$，使得对所有 $v n o t i n T$ 都有 $B_v^1 subset.eq Z$。取 $gamma in B^1$。若对所有 $v in T$ 都有 $gamma_v = 1$，则 $gamma$ 是 $Z$ 中元素的极限（在有限层面上作逼近），故 $gamma in Z$。否则，由 $B$ 的弱逼近（命题 28.7.3），存在 $gamma' in B^1$，使得对所有 $v in T$，$gamma'$ 都接近 $gamma_v$。令 $beta_v = 1$（$v in T$），并令 $beta_v = (gamma')^(-1) gamma_v$（$v n o t i n T$）；则 $beta in Z$，而 $gamma$ 是 $gamma' beta$ 的极限。□

现在考虑
#eqn("28.8.2")[$Z_1 := { gamma in Z : gamma_v = 1 "对除有限多个外的所有" v }.$]

#lem("28.8.3")[$Z_1 t r i c h e v r o n. B^1$ 是一个正规子群。]

*证明.* 取 $gamma in B^1$，并取 $alpha in Z_1$，使得对有限集合 $T$ 外的所有 $v$ 都有 $alpha_v = 1$。由 $B$ 的弱逼近（命题 28.7.3），存在 $gamma' in B^1$，使得对所有 $v in T$，$gamma'$ 都接近 $gamma_v$。因此，当 $v in T$ 时，$(gamma')^(-1) alpha gamma'$ 接近 $gamma_v^(-1) alpha gamma_v$；而当 $v n o t i n T$ 时，
$(gamma')^(-1) alpha_v gamma' = (gamma')_v^(-1) alpha_v (gamma')_v = 1$，
所以它是 $Z$ 中这类元素的极限。因此 $(gamma')^(-1) alpha gamma' in Z_1$，从而 $(gamma')^(-1) Z_1 gamma' subset.eq Z_1$，故 $Z_1 t r i c h e v r o n. B^1$。□

#lem("28.8.4")[设 $F$ 是无限域，则 $PSL_2(F)$ 是单群。]

*证明.* 例如参见 Grove [Grov2002, Theorem 1.13]。简言之，可利用 Iwasawa 判据证明此结果，因为 $SL_2(F)$ 在 $F^2$ 的一维线性子空间上双重传递地作用：该作用的核是中心 $\{ -1, 1 \}$，而标准基向量的稳定子群是上三角矩阵群，其共轭生成 $SL_2(F)$。□

*主定理 28.5.3（强逼近）的证明.* 我们证明 $Z = B^1$。由引理 28.8.1，只需证明对几乎所有 $v$ 都有 $B_v^1 subset.eq Z$。由引理 28.8.3，每个 $Z_1 sect B_v^1 t r i c h e v r o n. B_v^1$ 都是正规子群；由引理 28.8.4，这个正规子群要么是标量子群，要么 $Z_1 sect B_v^1 = B_v^1 subset.eq Z_1 subset.eq Z$，此时结论成立。因此，只需证明对几乎所有 $v$，$Z_1 sect B_v^1$ 都不是标量子群，也就是说，$Z_1 sect B_v^1 subset.eq.not \{ -1, 1 \}$。

取一个非分歧位 $w in P l(F)$。我们像第一种证明的步骤 2 那样进行多项式逼近。对于 $v in Ram(B)$，取可分不可约多项式 $x^2 - t_v x + 1$（由引理 14.7.5 可知存在），其中 $t_v in R_v$；对 $w$ 也作同样选择。令 $t$ 为相应的伊代尔，其余位处 $t_v = 1$。由引理 28.7.4，存在 $t in F$，使得 $f(x) = x^2 - t x + 1$ 满足：

- 在 $F$ 上不可约且可分；
- 对所有 $v in Ram(B)$，在 $F_v$ 上不可约；
- $t$ 可以任意好地逼近伊代尔 $t$，因此我们可以设 $t in R$。

由嵌入的局部整体原理（命题 14.6.7），存在 $beta in B^1$ 使得 $f(beta) = 0$；而且 $beta$ 是整的，因此属于某个极大序。这样，我们构造出一个序列 $beta_n$，使得 $trd(beta_n) arrow.r t$。对满足 $t_v arrow.r 1$（$v in Ram(B)$）的情形重复这一过程并作对角化后，我们可以设对所有 $v n o t i n \{w\}$ 都有 $t_v = 1$。

由推论 27.6.25，极大 $R$-序 $cal(O)$ 的型集 $Typ(cal(O))$ 是有限的；取其代表元 $cal(O)_i$。将元素 $beta_n$ 共轭后，不妨设每个 $beta_n$ 都属于某个序 $cal(O)_i$。由抽屉原理，存在一个序包含无穷多个 $beta_n$，因此取子序列后可设对所有 $n$ 都有 $beta_n in cal(O)_1$。

但关键就在于此：$cal(O)_1$ 是紧的，所以可以取一个收敛子序列 $beta_n arrow.r beta in cal(O)_1$。按构造，每个 $beta_n$ 的约化特征多项式都可分，且对所有 $v n o t i n \{w\}$，$trd(beta_(n,v)) arrow.r 1$，故对所有 $v n o t i n \{w\}$，$beta_(n,v) arrow.r beta_v = 1$。另一方面，$trd(beta_(n,w)) arrow.r t_w$，而 $x^2 - t_w x + 1$ 不可约，因此 $beta_w n o t i n F_w^times$，如所求。□

== 28.9　⋆正规化子群

本节将强逼近应用于一个序的正规化子，并比较局部同构的序的正规化子。我们回顾第 18.5 节的记号。令 $Idl(cal(O))$ 为可逆双边分式 $cal(O)$-理想群，令 $PIdl(cal(O)) subset.eq Idl(cal(O))$ 为主分式 $cal(O)$-理想子群，并令 $PIdl(R) subset.eq PIdl(cal(O))$ 为主分式 $R$-理想群的像。

本节中我们始终假设 $PIdl(cal(O)) t r i c h e v r o n. Idl(cal(O))$ 是正规子群。只要 $Idl(cal(O))$ 是阿贝尔群，这一条件就成立；当 $cal(O)$ 是艾希勒序时，该群是阿贝尔群（对于 $frak(p)$ 为极大序的位，使用引理 23.3.13；其余位则使用命题 23.4.14）。

*28.9.1.* 回顾一下，有自然的正合序列
#eqn("18.5.5")[$1 arrow.r N_(B^times)(cal(O))/(F^times cal(O)^times) arrow.r Pic_R(cal(O)) arrow.r Idl(cal(O))/PIdl(cal(O)) arrow.r 1$]

它是通过将一个双模的类视为模去主理想后的双边理想类而得到的。伊代尔词典（27.6.26）给出正合性的另一种证明：存在典范双射
$Idl(cal(O)) arrow.r N_(w i d e h a t(B)^times)(cal(O))/w i d e h a t(cal(O)^times)$，
其中 $N_(w i d e h a t(B)^times)(cal(O))$ 表示 $w i d e h a t{B}^times$ 中 $w i d e h a t{cal(O)}$ 的正规化子。要得到 $Idl(cal(O))/PIdl(cal(O))$，我们对 $N(cal(O))$ 取商；要得到 $Idl(cal(O))/PIdl(R)$，则对 $F^times$ 取商。因此，正合序列 (18.5.5) 可以改写为
#eqn("28.9.2")[$1 arrow.r F^times backslash N_(B^times)(cal(O))/cal(O)^times arrow.r F^times backslash N_(w i d e h a t(B)^times)(cal(O))/w i d e h a t(cal(O)^times) arrow.r N_(B^times)(cal(O)) backslash N_(w i d e h a t(B)^times)(cal(O))/w i d e h a t(cal(O)^times) arrow.r 1$]
其正合性此时一目了然。

*28.9.3.* 我们有一个有基点集合之间的映射
$Idl(cal(O)) arrow.r Cls(cal(O)), quad I mapsto [I]$
而 $PIdl(cal(O))$ 是此映射的核，即 $op("Cls")(cal(O))$ 中平凡类的原像。将此映射与约化范数复合，得到群同态：
#eqn("28.9.3")[$c: Idl(cal(O)) arrow.r Cl_(G(cal(O)))(R) = F_(>Omega_0)^times backslash w i d e h a t(F)^times / nrd(w i d e h a t(cal(O)^times)), quad I mapsto [nrd(I)]$]

#lem("28.9.4")[假设 $B$ 是 $S$-非定的。那么 $PIdl(cal(O)) = ker(c)$，也就是说，
$PIdl(cal(O)) = \{ I in Idl(cal(O)) : [nrd(I)] " 在 " Cl_(G(cal(O)))(R) " 中是平凡的" \}$。]

*证明.* 由强逼近（定理 28.5.5），约化范数给出双射
$nrd: Cls(cal(O)) arrow.r Cl_(G(cal(O)))(R)$；
因此，$I in Idl(cal(O))$ 是主理想、即属于 $PIdl(cal(O))$，当且仅当 $[nrd(I)]$ 在 $Cl_(G(cal(O)))(R)$ 中是平凡的。□

现在设 $cal(O), cal(O)'$ 是局部同构的序（属于同一属），并令 $J$ 为连接它们的 $cal(O), cal(O)'$-理想。

*28.9.5.* 由 18.4.7，有群同构
#eqn("28.9.6")[$Idl(cal(O)) arrow.r^(tilde.eq) Idl(cal(O)'), quad I mapsto J^(-1) I J.$]

它诱导出同构 $Pic_R(cal(O)) equiv Pic_R(cal(O)')$。

现在我们来到本节的第一个主要结果。

#prop("28.9.7")[假设 $B$ 是 $S$-非定的。那么映射 (28.9.6) 诱导出如下交换图，各竖直映射均为同构：

#align(center)[$ 1 arrow.r N_(B^times)(cal(O))/(F^times cal(O)^times) arrow.r Pic_R(cal(O)) arrow.r Idl(cal(O))/PIdl(cal(O)) arrow.r 1 $]
#align(center)[$ quad tilde.eq quad tilde.eq quad tilde.eq $]
#align(center)[$ 1 arrow.r N_(B^times)(cal(O)')/(F^times cal(O)'^times) arrow.r Pic_R(cal(O)') arrow.r Idl(cal(O)')/PIdl(cal(O)') arrow.r 1 $]]

*证明.* 我们验证 $J^(-1) PIdl(cal(O)) J = PIdl(cal(O)')$，由此可推出上述两个结论。该验证来自引理 28.9.4，因为
$[nrd(J^(-1) I J)] = [nrd(I)] in Cl_(G(cal(O)))(R) = Cl_(G(cal(O)'))(R)$
（回忆 27.7.4），所以 $I in PIdl(cal(O))$ 当且仅当 $J^(-1) I J in PIdl(cal(O)')$。□

命题 28.9.7 表明，当 $B$ 是 $S$-非定时，同一属中所有序的正规化子群、皮卡群以及模去主理想后的理想群具有相同的结构。当 $B$ 是 $S$-定时，情况并非总是如此；中间的皮卡群始终同构，但对于局部同构的序，皮卡群在正规化子群与理想群之间的分配可能不同。

通过追踪几个图，我们可以通过寻找本原理想，更具体地描述 $Idl(cal(O))$ 的结构。

#defn("28.9.8")[$cal(O)$ 的 Atkin–Lehner 群定义为
#eqn("28.9.9")[$A L(cal(O)) := \{ J in Idl(cal(O)) : [nrd(J)] in (Cl_(G(cal(O)))(R))^2 \} / Idl(R).$]]

定义 (28.9.9) 是有意义的，因为 $Idl(R)$ 确实是一个子群：若 $a in Idl(R)$，则 $[nrd(a cal(O))] = [a]^2 in (Cl_(G(cal(O)))(R))^2$。

#ex("28.9.10")[假设 $cal(O)$ 是一个判别式为 $N$ 的艾希勒序。那么 (23.4.21) 给出同构
$Idl(cal(O))/Idl(R) equiv p r o d_(frak(p) | N) bb(Z)/2bb(Z)$。

因此，$A L(cal(O))$ 是一个阿贝尔 $2$-群；当 $(Cl_(G(cal(O)))(R))^2$ 平凡时，它同构于 $p r o d_(frak(p) | N) bb(Z)/2bb(Z)$。例如，对于 $cal(O) = M_2(R) subset.eq B = M_2(F)$，群 $A L(cal(O))$ 是平凡群。]

*28.9.11.* 存在群同态
$ Idl(R) arrow.r Idl(O), quad a mapsto a O; $  
式 (28.9.12)

该映射是单射，因为 $a O = O$ 蕴含 $a = R$。于是得到正合列
$ 1 arrow.r Cl R arrow.r Pic_R(O) arrow.r Idl(O) / Idl(R) arrow.r 1 $  
式 (28.9.13)

（参见式 (18.5.5)）。由引理 28.9.4 以及 $P Idl(R) subset.eq ker(c)$ 这一事实，得到正合列
$ 1 arrow.r N_B^times(O) / (F^times O^times) arrow.r Pic_R(O) arrow.r^c Cl_(G(O))(R). $  
式 (28.9.14)

由式 (28.9.14)，我们看到
$ c(Idl(R) / P Idl(R)) = (Cl_(G(O))(R))^2 ；$
进一步，
$ c(Cl R) = (Cl_(G(O))(R))^2 ，$
并且
$ ker(c|_(Cl R)) = (Cl R)[2]^u p h a r p o o n O := img(Cl_(G(O))(R)[2] arrow.r Cl(R)) subset.eq (Cl R)[2]. $  
式 (28.9.15)

我们写作 $(Cl R)[2]^u p h a r p o o n O$，因为这是能够提升到群 $Cl_(G(O))(R)[2]$（其元素的阶整除 2）的理想类子群。因此，下面的图交换，且行与列均正合：
$ mat(
  1, , 1, , 1;
  1, (Cl R)[2]^u p h a r p o o n O, N_B^times(O)/(F^times O^times), A L(O);
  1, Cl R, Pic_R(O), Idl(O)/Idl(R), 1;
  1, (Cl_(G(O))(R))^2, Cl_(G(O))(R), Cl_(G(O))(R)/(Cl_(G(O))(R))^2, 1;
  , 1, , 1
) $  
式 (28.9.16)

本节的第二个主要结果如下。

#prop("28.9.17")[假设 $B$ 是 $S$-非定号的。则存在一个（非典范地）分裂的正合列
$ 1 arrow.r (Cl R)[2]^u p h a r p o o n O arrow.r N_B^times(O)/(F^times O^times) arrow.r A L(O) arrow.r 1. $  
式 (28.9.18）]

*证明.* 蛇形引理蕴含式 (28.9.16) 的上行正合；通过为 $A L(O)$ 中每个类选取一个代表理想的生成元，即可使该序分裂。

下面给出第二个自包含的证明，它概括了上述讨论。称一个双边（整）$O$-理想 $I$ 是 $R$-本原的，如果 $I$ 不被任何形如 $a O$（其中 $a p r o p e r subset R$）的整理想整除。（如果 $I$ 是整的但不是 $R$-本原的，取 $I subset.eq a O$，其中 $a$ 尽可能小，则 $a^(-1) I subset.eq O$ 是整理想，并且现在是 $R$-本原的。）

令 $alpha in N_B^times(O)$。则
$ O alpha O = I in Idl(O) ，$
因而可以唯一地分解为
$ I = c J ，$
其中 $c$ 是 $R$ 的分式理想，而 $J$ 是一个 $R$-本原理想。我们有
$ a R = nrd(alpha) R = nrd(I) = c^2 nrd(J) = c^2 a $  
式 (28.9.19)

因此
$ 1 = [(a)] = [c]^2 [a] in Cl_(G(O))(R) ，$
特别地，
$ [nrd(J)] in (Cl_(G(O))(R))^2 。$
于是得到映射
$ N_B^times(O) arrow.r A L(O). $  
式 (28.9.20)

由强逼近性（见引理 28.9.4），该映射是满射：若 $J in Idl(O)$ 满足 $nrd(J) = a$ 且
$ [a] = [c^(-1)]^2 in (Cl_(G(O))(R))^2 ，$
则
$ [nrd(c J)] = 1 in Cl_(G(O))(R) ，$
所以根据定理 28.5.5，存在 $alpha in B^times$ 使得
$ O alpha O = c J ；$
由于 $c J in Idl(O)$，我们有
$ alpha in N_B^times(O)$。

按照这一构造，并在 $Idl R$ 意义下选取 $J$，该映射分裂。式 (28.9.20) 中映射的核由满足
$ O alpha O = c O $（其中 $c in Idl(R)$）的 $alpha in N_B^times(O)$ 组成；由上一段可知
$ [c^2] = 1 in Cl_(G(O))(R)$，
所以
$ [c] in Cl_(G(O))(R)[2] ；$
然而，该核还包含 $F^times O^times$，因此 $c$ 的类只有在 $Cl(R)$ 中才是良定义的。故该核典范地同构于 $(Cl R)[2]^u p h a r p o o n O$。$square$

#cor("28.9.21")[假设 $O$ 是一个判别式满足 $discrd(O) = N$ 的艾希勒序，且 $B$ 是 $S$-非定号的。则
$ N_B^times(O)/(F^times O^times) tilde.eq A L(O) times (Cl R)[2]^u p h a r p o o n O $
是一个阿贝尔 2-群，其秩至多为 $omega(N) + h_2(R)$，其中 $omega(N)$ 是 $N$ 的不同素因子个数，并且
$ h_2(R) = dim_(F_2)(Cl R)[2] 。$]

*证明.* 合并命题 28.9.17 与例 28.9.10 即得。$square$

#cor("28.9.22")[
$ N_(GL_2(F))(M_2(R))/(F^times GL_2(R)) tilde.eq (Cl R)[2]. $
]

*证明.* 应用推论 28.9.21，并取 $Cl_(G(O))(R) = Cl(R)$，于是
$(Cl R)[2]^u p h a r p o o n O = (Cl R)[2]$；
再由例 28.9.10，$A L(O)$ 是平凡群。$square$

#rem("28.9.23")[推论 28.9.21 修正了 Vignéras [Vig80a, Exercise III.5.4]，以计入类群因子可能带来的影响。]

== 28.10　稳定类群

我们以关于稳定类群的最后一个结果结束这一宏大的章节，并恢复一些一般性；我们曾在定理 20.7.16 中宣布过该定理的一个特殊情形。

#thm("28.10.1", title: [Fröhlich–Swan 定理])[
设 $R$ 是一个整体环，$F = F r a c R$，设 $B$ 是一个中心单 $F$-代数，并且 $O subset.eq B$ 是一个 $R$-序。令 $Omega subset.eq P l F$ 为满足
$ B_v tilde.eq M_m(H) $
（某个 $m ge 1$）的 $F$ 的实位 $v$ 的集合。则约化范数诱导出有限阿贝尔群的同构
$ nrd: S t C l O arrow.r F^times_(>Omega 0) backslash F^times / nrd(O^times) $  
式 (28.10.2)

特别地，如果 $B$ 是四元数代数且 $O$ 是局部范数极大序，则
$ S t C l O tilde.eq Cl_Omega R ，$
其中 $Omega subset.eq Ram B$ 是 $B$ 中分歧的实位集合。
]

*证明.* 我们只给出证明略图。进一步的细节参见定理 20.7.16 的证明中所列出的参考文献。

我们首先证明映射 (28.10.2) 是良定义的。假设
$ I oplus O^r tilde.eq I' oplus O^r $
且 $r ge 0$。若 $r = 0$，则结论显然；因此设 $r ge 1$。扩张标量后，我们得到左 $B$-模的同构
$ phi: B^(r+1) tilde.eq B^(r+1) ，$
它由 $gamma in GL_(r+1)(B)$ 表示，并在左侧作用。类似地，与 $I oplus O^r$ 相关联，我们通过在每个完备化中选取与 $O_p^(r+1)$ 的同构，得到类
$ GL_(r+1)(B) alpha GL_(r+1)(O)
in GL_(r+1)(B) backslash GL_(r+1)(B bar) / GL_(r+1)(O) $，
其中该同构由一个矩阵表示；它在右侧的基变换下（以及在左侧的整体同构下）只确定到相应等价为止。

现在，由注 28.7.10 中所宣布的强逼近性的高级版本，在检验陪域确实是约化范数的像之后，约化范数诱导出双射
$ nrd: GL_(r+1)(B) backslash GL_(r+1)(B bar) / GL_(r+1)(O)
arrow.r F^times_(>Omega 0) backslash F^times / nrd(O^times). $

于是
$ nrd(alpha') = nrd(gamma alpha)
= nrd(gamma) nrd(alpha)
= nrd(alpha)
in F^times_(>Omega 0) backslash F^times / nrd(O^times) $，
所以该映射是良定义的。

类似地，映射 (28.10.2) 是群同态：一个同构
$ I oplus I' tilde.eq J oplus O $
给出
$ nrd(gamma beta) = nrd(beta) = nrd(alpha alpha') 。$
该映射是满射。若 $[I]_"St"$ 属于核且 $nrd(I)$ 是平凡的，那么对应于 $I oplus O$ 的 $alpha_1$ 的约化范数也同样是平凡的；由强逼近性，这意味着存在
$ beta in GL_2(B) $ 与 $mu in GL_2(O)$
使得
$ alpha_1 = beta mu ，$
因此通过 $beta$ 有
$ I oplus O tilde.eq O^(oplus 2) ，$
这意味着 $[I]_"St" = [O]$。$square$

== 习题

除非另有说明，设 $R$ 是带有可容许集合 $S$ 的整体环，$F = F r a c R$，设 $B$ 是 $F$ 上的四元数代数，并且 $O subset.eq B$ 是一个 $R$-序。

#exer("28.1")[给出 $m a t h b b Q$ 的弱逼近性的另一种证明如下。

(a) 设 $S subset.eq P l(m a t h b b Q)$ 是一个有限非空的位集合。证明：对于每个 $v in S$，存在 $y_v in m a t h b b Q^times$，使得
$ |y_v|_v l t 1 $
且对所有 $v' in S setminus {v}$ 都有
$ |y_v|_(v') g t 1 。$

【提示：令
$ y_infinity := product_(p in S) 1/p $
；为了得到 $y_p$，将 $y_infinity$ 乘以 $p$ 的某个幂。】

(b) 对于 (a) 中构造的元素 $y_v$，证明对所有 $v in S$，有
$ 1/(1 + y_v^n) arrow.r 1 in m a t h b b Q_v $
且当 $v' ne v$ 时
$ 1/(1 + y_v^n) arrow.r 0 in m a t h b b Q_(v') 。$
【这与中国剩余定理的证明有何关系？】]

#exer("28.2")[证明：对所有 $N ge 1$，群 $SL_2(m a t h b b Z/N m a t h b b Z)$ 由两个阶为 $N$ 的元素生成。]

#exer("28.3")[设 $F$ 是一个域，且 $n in m a t h b b Z_(ge 2)$。证明：初等矩阵（即只在一个非对角位置上不同于单位矩阵的矩阵）作为一个群生成 $SL_n(F)$。

【提示：用归纳法论证，并通过初等行、列变换将一个矩阵化为单位矩阵。】]

#exer("28.4")[设 $n ge 2$。

(a) 设 $R$ 是欧几里得整环。证明初等矩阵生成 $SL_n(R)$。
【提示：根据引理 28.3.3 使用归纳法。】

(b) 利用 (a)，证明命题 28.3.5 与推论 28.3.6 对 $SL_n$ 成立。]

#exer("28.5")[设 $B$ 是整体域 $F$ 上的中心单代数。称 $B$ 满足 $S$-艾希勒条件，如果存在某个位 $v in S$，使得 $B_v$ 不是除环。证明：如果 $F$ 是数域且 $S$ 是 $F$ 的阿基米德位集合，那么 $B$ 满足 $S$-艾希勒条件，当且仅当 $B$ 不是全定号四元数代数。]

#exer("28.6")[在本题中，我们为命题 28.3.5 的证明补充细节，考虑不一定是整环的环上的初等矩阵。

设 $A$ 是一个交换环（带单位元 $1$），不必是整环。称 $A$ 是欧几里得的，如果存在函数
$ N: A arrow.r m a t h b b Z_(ge 0) $
使得对所有满足 $b ne 0$ 的 $a,b in A$，都存在 $q,r in A$，使
$ a = q b + r $
且
$ N(r) l t N(b)$。

在前几部分中，我们假设 $A$ 关于 $N$ 是欧几里得的，并证明其情形与整环情形十分相似。

(a) 证明对所有 $b in A$，有 $N(b) ge N(0)$，且等号成立当且仅当 $b = 0$。

(b) 令
$ m = min{N(b) : b ne 0} 。$
证明：若 $N(b) = m$，则 $b in A^times$。

(c) 证明 $A$ 的每个理想都是主理想。【我们称 $A$ 为主理想环。】

现在考虑一些例子。

(d) 设 $A$ 是阿廷局部主理想环，且唯一极大理想为
$ m = pi A 。$
（例如，可以取 $A = R / p^e$，其中 $R$ 是戴德金整环，$p$ 是非零素理想，且 $e in m a t h b b Z_(ge 0)$。）证明：对于所有满足 $x ne 0$ 的 $x in A$，存在 $u in A^times$ 以及唯一的 $n in m a t h b b Z_(ge 0)$，使得
$ x = u pi^n 。$
证明 $A$ 关于 $N(x) = n$ 是欧几里得的。

(e) 若
$ A tilde.eq product_(i=1)^r A_i ，$
其中每个 $A_i$ 都是阿廷局部主理想环，证明 $A$ 关于
$ N(x) = sum_(i=1)^r N_i(pi_i(x)) $
是欧几里得的；其中 $N_i$ 是 (a) 中针对 $A_i$ 给出的函数，而
$pi_i: A arrow.r A_i$ 是投影。]

我们以这一应用结束。

#exer("28.6")[(f) 设 $A$ 是欧几里得环。证明，$op("SL")_2(A)$ 由初等矩阵生成。[提示：证明引理 28.3.3 的论证可以照搬。]]

#exer("28.7")[考虑四元数代数 $B := (-11,-17 | bb(Q))$，并令 $cal(O) = bb(Z) oplus bb(Z)i oplus bb(Z)j oplus bb(Z)i j$。那么 $B$ 是定定的，因此强逼近不适用。事实上，证明 $B^1 subset.not B^times hat(cal(O))^times$，如下所示。

(a) 求 $a,b,c,d,m in bb(Z)$，其中 $3 n o t d i v i d e s m$，使得
$ a^2 + 11b^2 = c^2 + 17d^2 = 3m. $

(b) 现在令 $alpha = (alpha_p)_p in hat(B)^times$，满足
$ alpha_3 = (a+b i)(c+d j)^(-1) = (a+b i)(c-d j)/(3m) $
且当 $p ne 3$ 时 $alpha_p=1$。证明 $alpha in B^1$ 且 $alpha n o t i n B^times hat(cal(O))^times$。[提示：注意，$nrd|_(cal(O))$ 仅以 $plus.minus 3$ 表示 $9$。]

(c) 证明右 $cal(O)$-理想 $I_1 := 3cal(O)+(a+b i)cal(O)$ 和 $I_2 := 3cal(O)+(c+d i)cal(O)$ 都不是主理想。这与 (b) 有何关系？]

#exer("28.8")[设 $F$ 是数域，其整数环为 $R$。证明存在有限个（有理）素数构成的集合 $S$，使得 $R$ 中每个全正元素都能写成 $F$ 中四个元素的平方和，且这些元素的分母只含 $S$ 中的素数。（我们未必能将每个这样的元素写成 $R$ 中四个元素的平方和，但只需分母的素因子属于 $S$。）]

#exer("28.9")[设 $B$ 是 $S$-不定的，且 $cal(O)$ 是局部范数极大的。利用强逼近直接证明：若 $cal(O) subset B$ 是一个 $R$-序，且 $I$ 是可逆右分式 $cal(O)$-理想，则 $I$ 是主理想，当且仅当 $[nrd(I)]$ 在 $Cl_Omega R$ 中平凡。[提示：若 $alpha in B^times$ 满足 $nrd(alpha)R=nrd(I)$，考虑 $alpha^(-1)I$。]]

#exer("28.10")[▷ 证明 $B^times hat(cal(O))^times c a p hat(B)^1 = B^1 hat(cal(O))^1$，当且仅当
$ nrd(cal(O)^times) = F^times c a p nrd(hat(cal(O))^times) $
（见 28.4.7）。]

#exer("28.11")[设 $B$ 是 $S$-不定的。证明 $\# Typ(cal(O))$ 是 $2$ 的幂。]

#exer("28.12")[设 $disc B=D$，且 $cal(O)$ 是一个层数为 $M$、约化判别式为 $N=D M$ 的艾希勒序。证明 $Cl_(Gamma_N(cal(O))) R$ 是 $Cl R/(Cl R)^2$ 对如下子群取商所得的群：该子群由满足 $p | D$ 的理想类，以及满足 $q | N$ 且 $ord_q(N)$ 为奇数的理想类生成。

推论：当 $B=M_2(F)$ 且
$ cal(O)=mat(R,R;N R,R) $
时，类型集 $Typ(cal(O))$ 可由下列序的同构类表示：
$ mat(R,b;N b^(-1),R) $
其中 $[b] in Cl_(Gamma_N(cal(O))) R$。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/）。该协议允许任何非商业性使用、共享、改编、传播，以及以任何媒介或格式进行复制，条件是适当注明原作者和来源、提供知识共享许可协议的链接，并说明是否作过修改。

本章中的图像及其他第三方材料均包含在本章的知识共享许可协议中，除非相关材料的署名说明另有标注。若某项材料不包含在本章的知识共享许可协议中，且你的预期用途不受法律法规允许，或超出许可范围，则需要直接向版权所有者取得许可。
