#import "../style.typ": *


= 第13章　局部域上的四元数代数

本章中，我们使用赋值，以第二种方式研究局部域上四元数代数的分类。

== 13.1　延拓赋值

回顾第 12.1 节，$Q_p$ 上的赋值 $v = v_p$ 衡量被 $p$ 整除的程度。我们有
$
Z_p = {x in Q_p : v(x) ge 0}, quad
p Z_p = {x in Q_p : v(x) g t 0}.
$ 
事实上，可以很有益地将这两个集合作为它们的定义。

对于域的任意有限扩张 $K s u p e r s e t.eq Q_p$，存在唯一的赋值 $w$，满足 $w|_(Q_p) = v$（即 $w$ 延拓了 $v$），其定义为
$
w(x) := frac(v(Nm_(K|Q_p)(x)), [K : Q_p]).
$ 
$Z_p$ 在 $K$ 中的整闭包就是赋值环
$
{x in K : w(x) ge 0} supset.eq Z_p,
$
其唯一极大理想是
$
{x in K : w(x) g t 0},
$
这与式 (13.1.1) 相同。

例如，$Q_p$ 存在唯一的非分歧二次扩张 $K$：我们有 $K = Q_p(sqrt(e))$，其中当 $p = 2$ 时 $e = -3$，而当 $p$ 为奇素数时，$e in Z$ 是模 $p$ 的二次非剩余。通常将这个域记作 $K = Q_(p^2)$，将其赋值环记作 $Z_(p^2)$，因为 $K$ 的剩余域是 $F_(p^2)$。

完全类似地，设 $B$ 是 $Q_p$ 上的一个除四元数代数。此时同样存在唯一的延拓 $v$ 的赋值 $w$，定义为
$
w: B arrow.r R union {infinity},
quad
alpha mapsto frac(1,2) v(op("nrd")(alpha)).
$ 
赋值环
$
O := {alpha in B : w(alpha) ge 0}
$
是 $B$ 中唯一的极大 $R$-序，其中包含 $B$ 中所有整于 $Z_p$ 的元素。集合
$
P := {alpha in B : w(alpha) g t 0}
$
是 $O$ 的唯一极大双边理想。

利用赋值的唯一延拓，我们得到本章的主要结果（定理 13.3.11 的一个特殊情形）。

#thm("13.1.6")[令 $q := p^2$。则下列陈述成立。

(a) 在同构意义下，$Q_p$ 上存在唯一的除四元数代数 $B$，且
$
B tilde.eq (Q_q, p)_(Q_p).
$

(b) $B$ 的赋值环为
$
O tilde.eq Z_q plus Z_q j.
$

(c) 极大理想 $P = O j$ 满足
$
P^2 = p O
$
并且
$
O/P tilde.eq Z_q / p Z_q tilde.eq F_q.
$
]

本章所使用的这种分类证明方法，也可以以大致相同的方式用于分类局部域上的中心除代数。

== 13.2　赋值

首先，我们简要回顾赋值的延拓；进一步阅读材料见第 12.2 节中给出的参考文献。

设 $R$ 是一个完备离散赋值环，其赋值为
$
v: R arrow.r Z_(ge 0) union {infinity},
$
分式域为 $F$，极大理想为由一个一致化子 $pi$ 生成的 $p$（满足 $v(pi) = 1$），剩余域为
$
k := R/p.
$
则 $R$ 是整闭 PID（每个理想都是极大理想 $p$ 的幂），并且
$
R = {x in F : v(x) ge 0}.
$
令 $| |_v$ 为与 $v$ 关联的绝对值，如式 (12.2.11) 所述。

设 $K s u p e r s e t.eq F$ 是一个次数为 $n := [K : F]$ 的有限可分扩张。事实上，$K$ 也是一个非阿基米德局部域；更确切地说，有如下引理。

#lem("13.2.1")[存在唯一的赋值 $w$ 作用于 $K$ 上，满足 $w|_F = v$，并定义为
$
w(x) := frac(v(Nm_(K|F)(x)), [K : F]).
$
$R$ 在 $K$ 中的整闭包是赋值环
$
S := {x in K : w(x) ge 0}.
$

当 $w|_F = v$ 时，我们称 $w$ 延拓了 $v$。]

*证明.* 参见例如 Neukirch [Neu99, Chapter II, Theorem (4.8)]、Cassels [Cas86, Chapter 7, Theorem 1.1] 或 Serre [Ser79, Chapter II, §2, Proposition 3]。$square$

同样利用式 (13.2.2)，存在唯一的绝对值 $| |_w$ 作用于 $K$ 上，并且其限制在 $F$ 上为 $| |_v$；我们将在这两种表述之间自由转换。

*13.2.3.* 若 $F$ 的一个一致化子 $pi$ 同时也是 $K$ 的一致化子，则称 $K s u p e r s e t.eq F$ 是非分歧的。若某个一致化子 $pi_K$ 具有性质 $pi_K^n$ 是 $F$ 的一个一致化子，则称 $K s u p e r s e t.eq F$ 是全分歧的。

一般地，存在唯一的极大非分歧子扩张 $K^u n subset.eq K$，并且扩张 $K s u p e r s e t.eq K^u n$ 是全分歧的。我们称
$
e = [K : K^u n]
$
为分歧次数，称
$
f = [K^u n : F]
$
为惯性次数，并且基本等式
$
n = [K : F] = e f
$
成立。

*13.2.5.* 假设 $F$ 是局部域（等价地，剩余域 $k$ 是有限域）。则对于所有 $f in Z_(ge 1)$，存在唯一一个 $F$ 的 $f$ 次非分歧扩张；这样的域对应于剩余域 $k$ 的唯一 $f$ 次扩张。在次数为 $[K : F] = f$ 的非分歧扩张 $K s u p e r s e t.eq F$ 中，我们有
$
Nm_(K|F)(K^times) = R^times pi^(f Z),
$
因此
$
b in Nm_(K|F)(K^times)
$
当且仅当
$
f mid v(b).
$

如果 $char(k) ne 2$，那么根据亨泽尔引理，二次非分歧扩张由添加一个元素的平方根得到，该元素属于 $R$，并且其在 $k$ 中的像是 $k^times / k^(times 2)$ 中唯一的非平凡类；如果 $char(k) = 2$，那么二次非分歧扩张由添加多项式
$
x^2 + x + t
$
的一个根得到，其中 $t in R$，且 $t$ 在 $k$ 中的像在阿廷–施莱尔群
$
k / cal(P)(k)
$
中是非平凡的（回顾 12.3.11）。

在继续之前，我们先通过定义多项式来描述局部域——稍后研究范数与强逼近时将需要这一点。

#lem("13.2.6", title: [克拉斯纳引理])[设 $K s u p e r s e t.eq F$ 是一个有限伽罗瓦扩张，带有绝对值 $| |_w$。令 $alpha, beta in K$，并假设对于所有满足 $sigma(alpha) ne alpha$ 的
$
sigma in Gal(K | F),
$
都有
$
|alpha - beta|_w < |alpha - sigma(alpha)|_w.
$
则
$
F(alpha) subset.eq F(beta).
$]

直观地说，克拉斯纳引理告诉我们：当 $beta$ 比 $alpha$ 的任何共轭元都更接近 $alpha$ 时，$F(beta)$ 就包含 $alpha$。正因如此，我们用绝对值而不是赋值来陈述该引理。

*证明.* 设
$
sigma in Gal(K | F(beta))
$
且 $sigma(alpha) ne alpha$。由超度量不等式，
$
|sigma(alpha) - alpha|_w
= |sigma(alpha) - beta + beta - alpha|_w
le max(|sigma(alpha) - beta|_w, |beta - alpha|_w)
$
$
= max(|sigma(alpha - beta)|_w, |beta - alpha|_w)
= |alpha - beta|_w,
$
最后一个等号由式 (13.2.2) 以及伽罗瓦共轭具有相同范数这一事实得到。这与 $sigma$ 的存在矛盾，因此对于所有
$
sigma in Gal(K | F(beta)),
$
都有 $sigma(alpha) = alpha$。由伽罗瓦理论，我们得到
$
F(alpha) subset.eq F(beta).
$
$ square$

#cor("13.2.9")[设
$
f(x) = x^n + a_(n-1) x^(n-1) + dots + a_0 in F[x]
$
是一个可分首一多项式。则存在 $delta > 0$，使得当
$
g(x) = x^n + b_(n-1) x^(n-1) + dots + b_0 in F[x]
$
满足
$
|a_i - b_i|_v < delta
$
时，有
$
F[x]/(f(x)) tilde.eq F[x]/(g(x)).
$

特别地，如果 $f(x)$ 不可约，则 $g(x)$ 也不可约。]

*证明.* 由于 $f(x)$ 可分，其判别式
$
op("disc")(f)
$
非零。判别式是系数的多项式函数，因此由连续性（多元泰勒展开），存在 $delta_1 > 0$，使得当
$
g(x) = x^n + dots + b_0 in F[x]
$
满足对所有 $i$ 都有
$
|a_i - b_i|_v < delta_1
$
时，
$
|op("disc")(g) - op("disc")(f)|_v < |op("disc")(f)|_v.
$
由超度量不等式，对于这样的 $g(x)$，我们得到
$
|op("disc")(g)|_v = |op("disc")(f)|_v,
$
因而特别有
$
op("disc")(g) ne 0.
$

令 $g(x)$ 如上一段所述；于是 $g(x)$ 是可分的。我们先考虑 $f(x)$ 不可约的情形。令 $K s u p e r s e t.eq F$ 为多项式的一个分裂域，并写成
$
f(x) = product_(i=1)^n (x - alpha_i) in K[x],
quad
g(x) = product_(i=1)^n (x - beta_i).
$
令 $| |_w$ 为 $| |_v$ 在 $K$ 上的延拓。令
$
epsilon := min_(i ne j) |alpha_i - alpha_j|_w.
$

最后，令
$
rho(g) = rho(b_0, dots, b_(n-1))
:= product_(i=1)^n g(alpha_i)
= product_((i,j)=1)^n (alpha_i - beta_j).
$
映射 $g mapsto rho(g)$ 同样是系数
$
b_0, dots, b_(n-1)
$
的多项式（事实上，它是一个多项式结式）。因此存在 $delta > 0$，且 $delta < delta_1$，使得当
$
|a_i - b_i|_v < delta
$
时，有
$
|rho(g)|_w < epsilon^(n^2).
$
因此在式 (13.2.11) 中，存在 $i,j$ 使得
$
|alpha_i - beta_j|_w < epsilon.
$
结合式 (13.2.10)，我们得到对于所有 $k ne i$，
$
|alpha_i - beta_j|_w < epsilon le |alpha_i - alpha_k|_w.
$
由克拉斯纳引理（引理 13.2.6），我们得到
$
F(alpha_i) subset.eq F(beta_j).
$
由于
$
f(alpha_i) = g(beta_j) = 0
$
且 $f$ 不可约，因此
$
[F(alpha_i) : F] = n le [F(beta_j) : F] le n,
$
所以实际上
$
[F(beta_j) : F] = n
$
且
$
F(alpha_i) = F(beta_j).
$
最后，
$
F[x]/(f(x))
tilde.eq F(alpha_i)
= F(beta_j)
tilde.eq F[x]/(g(x)),
$
这正是所需结论。

当
$
f(x) = f_1(x) cdot dots cdot f_r(x)
$
可约时，对每个因子重复上述论证，然后利用系数之间乘法的连续性完成证明：具体细节留作习题 13.16。$ square$

== 13.3　通过赋值扩张分类

现在我们希望将这一框架推广到非交换情形；沿用上一节的记号。设 $D$ 是 $F$ 上的中心（单）除代数，且 $dim_F D = [D:F] = n^2$。我们将赋值 $v$ 扩张为映射

#eqn("13.3.1")[$w: D arrow.r bb(R) union {infinity}, quad alpha mapsto v(Nm_(D|F)(alpha)) = frac(v(nrd(alpha)), n),$]

其中等号来自 $Nm_(D|F)(alpha) = nrd(alpha)^n$（见第 7.8 节）。

#lem("13.3.2")[映射 $w$ 是 $D$ 上唯一延拓 $v$ 的赋值，即满足以下性质：

(i) $w(alpha) = infinity$ 当且仅当 $alpha = 0$。

(ii) 对所有 $alpha, beta in D$，$w(alpha beta) = w(alpha) + w(beta) = w(beta alpha)$。

(iii) 对所有 $alpha, beta in D$，$w(alpha + beta) ge min(w(alpha), w(beta))$。

(iv) $w(D^times)$ 在 $bb(R)$ 中是离散的。]

*证明.* 由于 $D$ 是除环，性质 (i) 显然。性质 (ii) 来自 $nrd$ 和 $v$ 的乘法性。证明 (iii) 时，不妨设 $beta ne 0$，因此 $beta in D^times$。我们有

$ w(alpha + beta) = w((alpha beta^(-1) + 1) beta) = w(alpha beta^(-1) + 1) + w(beta). $

然而，$w$ 在 $F(alpha beta^(-1))$ 上的限制是离散赋值，因此
$w(alpha beta^(-1) + 1) ge min(w(alpha beta^(-1)), w(1))$；由 (ii) 得
$w(alpha + beta) ge min(w(alpha), w(beta))$，如所求。最后，(iv) 成立，因为
$w(D^times) subset.eq v(F^times)/n$，而后者是离散的。赋值的唯一性来自它在任意子域上的限制都是唯一的。□

*13.3.3.* 由引理 13.3.2，因 $w$ 满足与域上赋值相同的公理，我们称 $w$ 是 $D$ 上的离散赋值。由引理 13.3.2 可知，集合

$ O := { alpha in D : w(alpha) ge 0 } $

是一个环，称为 $D$ 的赋值环。

#prop("13.3.4")[环 $O$ 是 $D$ 中唯一的极大 $R$-序，由所有在 $R$ 上整的 $D$ 中元素组成。]

*证明.* 首先证明

#eqn("13.3.5")[$O = { alpha in D : alpha "在 " R " 上整" }.$]

先证明 (13.3.5) 中的包含关系 $(supset.eq)$，设 $alpha in D$ 在 $R$ 上整。由于 $R$ 整闭，由引理 10.3.5，$alpha$ 在 $F[x]$ 中的极小多项式 $f(x)$ 的系数属于 $R$。由于 $D$ 是除环，$f(x)$ 不可约，因此约化特征多项式 $g(x)$ 是 $f(x)$ 的幂，故其系数也属于 $R$。$g(x)$ 的常数项在相差一个符号后等于 $nrd(alpha)$，所以 $w(alpha) = v(nrd(alpha)) ge 0$，从而 $alpha in O$。

接着证明 (13.3.5) 中的包含关系 $(subset.eq)$。设 $alpha in O$，于是 $w(alpha) ge 0$，令 $K = F(alpha)$。设 $f(x) in F[x]$ 是 $alpha$ 的极小多项式。我们希望由 $w(alpha) ge 0$ 推出 $f(x) in R[x]$。但 $w$ 在 $K$ 上的限制是 $v$ 在 $K$ 上的唯一扩张，而这是关于域扩张 $K supset F$ 的结论，因此由交换情形的引理 13.2.1 即得。

现在可以证明 $O$ 是一个 $R$-序。将 $D^times$ 中的元素乘以适当的 $pi$ 的幂，可使其赋值为正，因此 $O F = D$。为完成证明，必须说明 $O$ 作为 $R$-模是有限生成的。回忆 $D$ 是 $F$ 上的中心除代数，因而是可分 $F$-代数，所以可以应用引理 10.3.7：每个 $alpha in O$ 都在 $R$ 上整，且 $O$ 是一个环；该引理于是推出 $O$ 是一个 $R$-序。

最后，由推论 10.3.3，$R$-序中的每个元素都在 $R$ 上整，而 $O$ 包含所有这样的元素，所以 $O$ 立即是极大 $R$-序。□

#rem("13.3.6")[对于四元数除代数 $D$，在命题 13.3.4 的证明中可以利用约化范数作更直接的论证：见习题 13.4。]

*13.3.7.* 由命题 13.3.4 可知，$O$ 是 $D$ 的有限生成 $R$-子模。但 $R$ 是 PID，因此 $O$ 实际上是秩为 $[D:F]$ 的自由 $R$-模。我们有

#eqn("13.3.8")[$O^times = { alpha in D : w(alpha) = 0 }$]

因为 $w(alpha^(-1)) = -w(alpha)$；特别地，$alpha in O^times$ 当且仅当 $nrd(alpha) in R^times$。因此，

#eqn("13.3.9")[$P := { alpha in D : w(alpha) > 0 } = O "∖" O^times$]

是 $O$ 的唯一极大双边理想，也是其唯一左理想或右理想。因此 $O$ 是一个非交换局部环，即具有唯一极大左理想（等价地，唯一极大右理想）的非交换环。

*13.3.10.* 设 $beta in P$ 的赋值 $w(beta) > 0$ 最小。则对所有 $0 ne alpha in P$，都有 $w(alpha beta^(-1)) = w(alpha) - w(beta) ge 0$，所以 $alpha beta^(-1) in O$，从而 $alpha in O beta$。从另一侧同样论证可得 $alpha in beta O$。因此 $P = O beta = beta O = O beta O$。

以同样方式论证可知，$O$ 的每个单边理想实际上都是双边理想；而每个双边理想都由其中赋值最小的任意元素主生成，因此具有 $P^r$ 的形式，其中 $r in bb(Z)_(ge 0)$。

现在我们准备给出本章主要结果（主定理 12.3.2）的第二个证明。这里再加上假设 $F$ 是局部域，因此 $k$ 是有限域。

#thm("13.3.11")[设 $F$ 是非阿基米德局部域。则以下结论成立。

(a) 存在唯一的 $F$-代数同构意义下的除四元数代数 $B$，其形式为

$ B tilde.eq (K, pi | F), $

其中 $K$ 是唯一的二次非分歧（可分）扩张。

(b) 设 $B$ 如 (a) 所述。则 $B$ 的赋值环为 $O tilde.eq S oplus S j$，其中 $S$ 是 $R$ 在 $K$ 中的整闭包。此外，理想 $P = O j$ 是唯一的极大理想；我们有 $P^2 = pi O$，且 $O/P supset.eq R/p$ 是有限域的二次扩张。]

*证明.* 我们先证明 (a) 中的存在性：证明 $B = (K, pi | F)$ 是除代数。根据主定理 5.4.4 和定理 6.4.11，$B$ 是除环当且仅当 $pi n o t i n Nm_(K|F)(K^times)$。由于 $K supset F$ 是非分歧扩张，由 13.2.5 有 $Nm_(K|F)(K^times) = R^times pi^(2 bb(Z))$。结合以上结论即得。

继续证明 (a)，现在证明唯一性。设 $B$ 是 $F$ 上的除四元数代数。参照 13.3.10，令 $P = O beta$。那么 $w(beta) in 1/2 bb(Z)_(>0)$，所以

#eqn("13.3.12")[$w(beta) le w(pi) = v(pi) = 1 le 2w(beta) = w(beta^2);$]

因此我们得到 $beta O = P supset.eq pi O supset.eq P^2 = beta^2 O$。映射 $alpha mapsto alpha beta$ 给出 $k$-向量空间的同构 $O/P arrow.r P/P^2$，于是

#eqn("13.3.13")[$4 = dim_k(O/pi O) le dim_k(O/P^2) = dim_k(O/P) + dim_k(P/P^2) = 2 dim_k(O/P)$]

从而 $dim_k(O/P) ge 2$，且等号成立当且仅当 $pi O = P^2$。

如 (13.3.9) 所示，$O "∖" P = O^times$，所以环 $O/P$ 是 $k$ 上的除代数，因而是有限除环。由韦德伯恩小定理（习题 7.30），可得 $O/P$ 是有限域！因此存在 $i in O$，使其约化生成 $O/P$ 作为 $k$ 的有限扩张。但 $i$ 满足其约化特征多项式，这是一个系数在 $R$ 中、次数为 2 的首一多项式，所以它的约化满足一个系数在 $k$ 中、次数为 2 的多项式。由于 $i$ 是生成元，我们得到 $[O/P:k] le 2$。结合上一段的结论，得到 $[O/P:k] = dim_k(O/P) = 2$；换言之，$O/P$ 是 $k$ 的一个（可分）二次域扩张。由 13.2.5 可知，$K := F(i)$ 是 $F$ 的唯一非分歧（可分）二次扩张。因此 (13.3.13) 中等号成立，且 $P^2 = pi O$。由于 $beta^2 O = P^2 = pi O$，有 $w(beta) = 1/2$。

由习题 6.2 或 7.27，存在 $b in F^times$ 使得 $B tilde.eq (K, b | F)$。回忆上面证明的第一段，由于 $B$ 是除代数，我们有 $b n o t i n Nm_(K|F)(K^times) = R^times pi^(2 bb(Z))$。应用习题 6.4，可以将 $b$ 乘以一个来自 $K^times$ 的范数，因此不妨设 $b = pi$，从而 $B tilde.eq (K, pi | F)$。这就完成了 (a) 的证明。

现在证明 (b)，其中 $B = (K, pi | F) = K + K j$，且 $j^2 = pi$。设 $alpha = u + v j in B$，其中 $u, v in K$。则
$nrd(alpha) = Nm_(K|F)(u) - pi Nm_(K|F)(v) = x - pi y$，其中 $x, y in F$，且作为来自 $K$ 的范数，$v(x)$ 为偶数而 $v(pi y)$ 为奇数。由超度量不等式，$w(alpha) = v(nrd(alpha)) ge 0$ 当且仅当 $v(x), v(y) ge 0$，也即 $u, v in S$（因为 $S$ 是 $K$ 的赋值环）。因此 $O = S + S j$。由于 $j^2 = pi$，有 $w(j) = 1/2$，故 $j O = P$。其余结论已在证明 (a) 的过程中证明。□

#cor("13.3.14")[设 $F$ 是一个局部域。令 $K$ 为 $F$ 的非分歧二次扩张，且 $l a n g l e sigma r a n g l e = Gal(K|F)$。那么 $F$-子代数

$ B = { mat(u, pi v; sigma(v), sigma(u)) : u, v in K } subset.eq M_2(K) $

是唯一的除四元数代数（在同构意义下）。]

*证明.* 由定理 13.3.11(a)，如 2.3.4 所述，我们在 $K$ 上分裂 $B$。（也可以像 2.3.12 那样将 $pi$ 放在对角线下方。）□

== 13.4　推论

现在我们来考察定理 13.3.11 的若干推论。

#cor("13.4.1")[设 $F$ 是赋值为 $v$ 的非阿基米德局部域，设 $K$ 是可分、非分歧的二次 $F$-代数，且 $B = (K, b | F)$，其中 $b in F^times$。若 $v(b) = 0$，则 $B tilde.eq M_2(F)$。]

*证明.* 或者 $K tilde.eq F times F$，或者 $K supset F$ 是唯一的非分歧二次域扩张。在第一种情形中，$K$ 含有零因子，因此 $B tilde.eq M_2(F)$。在第二种情形中，由于 $b in R^times subset.eq Nm_(K|F)(K^times)$，如定理 13.3.11 证明的第一段那样即可得出结论。□

*13.4.2.* 设 $B$ 是 $F$ 上的除四元数代数。类比域扩张的情形（13.2.4），我们定义 $B$ 在 $F$ 上的分歧指数为 $e(B|F) = 2$，因为 $P^2 = pi O$；定义 $B$ 在 $F$ 上的惯性次数为 $f(B|F) = 2$，因为 $B$ 含有 $F$ 的非分歧二次扩张 $K$。注意有如下等式：

$ e(B|F) f(B|F) = 4 = [B:F], $

这与交换情形相同。（从这个角度看，$B$ 是先由一个非分歧扩张，再由一个“非交换的”分歧扩张得到的。）

#rem("13.4.3")[定理 13.3.11 是描述局部域上除四元数代数的基本结果，它是以下更一般结果的特例。设 $R$ 是完备离散赋值环，其极大理想为 $p = pi R$，且 $F := F r a c(R)$。

设 $D$ 是 $F$ 上的（有限维）除代数，$O subset.eq D$ 是赋值环，$P subset O$ 是极大理想。那么对某个 $e ge 1$，有 $P^e = p O$，称 $e$ 为分歧指数；商环 $O/P$ 是域 $k = R/p$ 上的除代数，并定义惯性次数为 $f = dim_k(O/P)$。那么 $e f = dim_F D = n^2$；此外，若 $k$ 是有限域（即 $F$ 是局部域），则 $e = f = n$。证明见习题 13.10；或参见 Reiner [Rei2003, Theorems 12.8, 13.3, 14.3]。然而，$D$ 在 $F$-代数同构意义下的唯一性不再成立。若 $F$ 是局部域，那么 $D$ 的同构类由局部不变量 $inv D in ((1/n)bb(Z))/bb(Z) tilde.eq bb(Z)/n bb(Z)$ 分类。

这些局部不变量拼合起来得到一个整体结果：见注 14.6.10。

这一分类还可以进一步推广到任意中心单代数 $B tilde.eq M_n(D)$ 上：见 Reiner [Rei2003, §17–18]。]

局部除四元数代数在扩张域上的分裂由以下简单判据给出。

#prop("13.4.4")[设 $B$ 是局部域 $F$ 上的除四元数代数，且 $L$ 是 $F$ 的有限次数可分域扩张。那么 $L$ 是 $B$ 的分裂域，当且仅当 $[L:F]$ 为偶数。]

*证明.* 若 $F$ 是阿基米德域，则要么 $F = bb(C)$，此时不存在这样的 $L$；要么 $F = bb(R)$、$B = bb(H)$ 且 $L = bb(C)$，结论成立。因此设 $F$ 是非阿基米德域。我们有 $B tilde.eq (K, pi | F)$，其中 $K$ 是 $F$ 的非分歧二次扩张。令 $e,f$ 分别为 $L$ 的分歧指数和惯性次数。则 $[L:F] = n = e f$，且 $n$ 为偶数当且仅当 $e$ 或 $f$ 为偶数。而 $f$ 为偶数当且仅当 $L$ 含有一个非分歧二次子扩张；该子扩张必与 $K$ 同构。但此时 $K$ 分裂 $B$，故 $L$ 分裂 $B$。

已证明 $f$ 为偶数时的结论后，设 $f$ 为奇数。此时 $L$ 与 $K$ 线性无交，且 $K tensor_F L = K L$ 是 $L$ 的非分歧二次扩张。因此 $B tensor_F L tilde.eq (K L, pi | L)$。令 $R_L$ 为 $L$ 的赋值环，令 $pi_L$ 为 $L$ 的一个一致化元。则 $Nm_(K L|L)(K L^times) = R_L^times pi_L^(2 Z_L)$。我们有 $pi = u pi_L^e$，其中 $u in R_L^times$。合并以上结果可知，$B tensor_F L$ 分裂当且仅当 $pi$ 是 $K L$ 的范数，当且仅当 $e$ 为偶数。□

由此可知，$B$ 包含 $F$ 的每一个可分二次扩张。

#cor("13.4.5")[若 $B$ 是局部域 $F$ 上的除四元数代数，且 $K supset.eq F$ 是可分二次域扩张，则 $K h o o k a r r o w.r B$。]

*证明.* 结合命题 13.4.4 与引理 5.4.7 和 6.4.12。□

现在我们重述引理 12.4.6，并给出一个不受特征限制的证明。

#cor("13.4.6")[若 $char F ne 2$，则希尔伯特符号在 $F^times/F^(times 2)$ 上定义一个对称、非退化双线性型。]

*证明.* 令 $K := F[x]/(x^2-a)$。希尔伯特符号给出一个良定义的集合映射
$F^times / F^(times 2) arrow.r {plus.minus 1}$
$b mapsto (a,b)_F$
若能证明该映射是非平凡群同态，就可以像引理 12.4.6 那样得出结论。

首先证明它是非平凡的。由推论 13.4.5，域 $K$ 嵌入除四元数代数 $B$，故由习题 2.5，存在 $b$ 使得 $B tilde.eq (a,b | F)$，从而 $(a,b)_F = -1$。

接下来证明它是同态。我们使用主定理 5.4.4。我们有 $(a,b)_F = 1$ 当且仅当 $b in Nm_(K|F)(K^times)$。因此只需证明：若 $b,b' in F^times$ 且 $(a,b)_F = (a,b')_F = -1$，则 $(a,bb')_F = 1$。但由推论 7.7.6，由于除四元数代数唯一，我们可得 $b/b' in Nm_(K|F)(K^times)$；于是 $bb' = (b')^2(b/b') in Nm_(K|F)(K^times)$，并且 $(a,bb' | F) tilde.eq M_2(F)$，故 $(a,bb')_F = 1$，如所需。□

#rem("13.4.7")[推论 13.4.6 的证明（与任意 $F^times/F^(times 2)$ 配对）表明
#eqn("13.4.8")[$F^times / Nm_(K|F)(K^times) tilde.eq Z/2Z$]
]

反过来，若已知式 (13.4.8)，则希尔伯特符号的性质立刻成立。虽然在 $char k ne 2$ 时证明式 (13.4.8) 并不困难，但要在 $char k = 2$ 时确立它，就会引出对高阶分歧群的研究（例如 Serre [Ser79, 第 XV 章]），并最终导向局部类域论。

范数群在上述证明中发挥了重要作用，因此我们最后记录约化范数 $nrd(B_v^times) subset.eq F_v^times$ 的像。

#lem("13.4.9")[
我们有
$nrd(B^times) = cases(R_(>0)^times & "若" B tilde.eq bb(H), F^times & "否则").$

此外，若 $F$ 是非阿基米德域，且 $O subset.eq B$ 是一个极大 $R$-序，则 $nrd(O^times) = R^times$。
]

*证明.* 若 $B tilde.eq M_2(F)$ 分裂，则 $nrd(B^times) = det(GL_2(F)) = F^times$。因此设 $B$ 是除代数。若 $B tilde.eq bb(H)$，则 $nrd(B^times) = R_(>0)^times$，所以我们可设 $F$ 是非阿基米德域。此时 $B tilde.eq (K, pi | F)$，其中如上所述，$K$ 是非分歧二次扩张，且 $pi$ 是一致化元。但 $F^times = R^times times l a n g l e pi r a n g l e$，且 $nrd(K^times) = Nm_(K|F)(K^times) = R^times pi^(2Z)$、$nrd(j) = pi$。由范数的乘法性即得结论。

第二个断言同理可证：若 $B tilde.eq M_2(F)$，则 $O tilde.eq M_2(R)$，且 $nrd(O^times) = det(GL_2(R)) = R^times$；否则 $O tilde.eq (S, pi | R)$，其中 $S$ 是 $K$ 的整数环，且 $nrd(S^times) = Nm_(K|F)(S^times) supset.eq R^times$，并且同样有 $nrd(j) = pi$。□

== 13.5　一些拓扑

本节将介绍与我们所见对象相关、并将在后文继续发挥重要作用的一些基本拓扑性质。以下始终设 $F$ 为局部域。

*13.5.1.* $F$ 是局部紧拓扑域（按定义），但 $F$ 本身并不紧。子群 $F^times = F setminus {0}$ 取自嵌入
$F^times arrow.r F times F$
$x mapsto (x, x^(-1))$
所诱导的拓扑；事实上，这与子空间拓扑 $F^times subset.eq F$ 一致（见习题 13.14(a)）。显然，$F^times$ 在 $F$ 中是开集，故 $F^times$ 局部紧。

若 $F$ 是非阿基米德域，赋值环为 $R$、赋值为 $v$，则 $F^times$ 完全不连通，此外
$R^times = {x in R : v(x) = 0} subset.eq R$
是闭集，故它是一个紧的（且完全不连通的）拓扑阿贝尔群。

现在设 $B$ 是一个有限维 $F$-代数。

*13.5.2.* 作为 $F$-向量空间，$B$ 有唯一一个与 $F$ 上的拓扑相容的拓扑，因为所有延拓 $F$ 上范数的拓扑向量 $F$-空间范数都等价（上确界范数与平方和范数等价，等等）：见习题 13.12。特别地，$B$ 中两个元素在拓扑意义下接近，当且仅当它们相对于某个（固定的）基的系数接近。例如，$M_n(F)$ 中两个矩阵接近，当且仅当它们所有坐标项都接近。（当然，“接近”的精确定义取决于范数的选择。）因此，$B$ 是一个完备的局部紧拓扑环；在每个坐标上取紧邻域即可。

*13.5.3.* 群 $B^times$ 是一个拓扑群，其拓扑由嵌入
$B^times n i alpha mapsto (alpha, alpha^(-1)) in B times B$
给出。这个拓扑与子空间拓扑一致（见习题 13.14(b)）。由此可见，$B^times$ 局部紧：范数映射 $Nm_(B|F) : B^times arrow.r F^times$ 连续，因此 $B^times = Nm_(B|F)^(-1)(F^times)$ 是 $B$ 中的开集；豪斯多夫局部紧空间的开子集在子空间拓扑下局部紧（习题 13.14(c)）。

例 13.5.4. 若 $B = M_n(F)$，则 $B^times = GL_n(F)$ 局部紧：一个避开行列式为零的矩阵集合的闭有界邻域是紧邻域。当 $F$ 是阿基米德域时，这一点相当直观：一个行列式非零的矩阵与行列式为零的矩阵集合相距有限！但要注意，$GL_n(F)$ 本身并不紧：甚至 $F^times = GL_1(F)$ 都不紧。

现在设 $F$ 是非阿基米德域，赋值为 $v$，赋值环为 $R$。

*13.5.5.* 我们断言，$R$ 是 $F$ 的极大紧子环。事实上，$x in F$ 属于某个紧子环，当且仅当 $v(x) ge 0$，当且仅当 $x$ 在 $R$ 上整。这里唯一需要补充说明的蕴含是：若 $v(x) < 0$，则 $x$ 不属于任何紧子环。这是因为数列 $x^n$ 没有收敛子列，因为 $abs(x^n) arrow.r infinity$。

接下来，令 $O$ 是 $B$ 中的一个 $R$-序。

*13.5.6.* 取一个 $R$-基，我们有同构 $O tilde.eq R^n$，且这个同构也是一个同胚。因此 $O$ 是紧的，因为它是紧集的笛卡尔积。于是群 $O^times$ 也紧，因为它是闭集：对 $gamma in O$，有 $gamma in O^times$ 当且仅当 $Nm_(B|F)(gamma) in R^times$；范数映射连续，且 $R^times = {x in R : v(x) = 0} subset.eq R$ 是闭集。

例 13.5.7. 对于 $R = Z_p subset.eq F = Q_p$ 且 $B = M_n(Q_p)$，序 $O = M_n(Z_p)$ 是紧的（矩阵的邻域可取为各坐标上的邻域），而子群 $O^times = GL_n(Z_p)$ 也是紧的：无论是通过单个坐标，还是通过行列式，都不可能“跑到无穷远”。

*13.5.8.* 假设 $B = D$ 是除代数。则赋值环 $O$ 是 $B$ 的极大紧子环，理由与交换情形相同（见 13.5.5；详见习题 13.17(a)）。存在一个滤过
$O supset P supset P^2 supset dots$

由此得到滤过
#eqn("13.5.9")[$O^times supset 1 + P supset 1 + P^2 supset dots$]

如同主定理 12.3.2 的第二个证明，商 $O/P$ 是有限剩余域 $k$ 的有限扩张，因此 $(O/P)^times$ 是有限循环群。极大双边理想 $P$ 是主理想，由一个赋值最小的元素 $j$ 生成；对所有 $n ge 1$，乘以 $j^n$ 给出 $O/P arrow.r P^n/P^(n+1)$ 的 $k$-向量空间（或阿贝尔群）同构。

此外，对每个 $n ge 1$，存在群同构
#eqn("13.5.10")[$O/P tilde.eq P^n/P^(n+1) arrow.r (1 + P^n)/(1 + P^(n+1))$]
对应映射为
$alpha mapsto 1 + alpha$

因此，$O^times = lim_(n arrow.r infinity) (O/P^n)^times$ 是由可解群构成的射影极限，也称为前可解群。

例 13.5.11. 若 $B$ 是 $bb(Q)_p$ 上的除四元数代数，赋值环为 $O$、极大理想为 $P$，则滤过 (13.5.9) 的商群同构于 $O/P tilde.eq bb(F)_(p^2)$。

*13.5.12.* 我们还将考虑范数为 $1$ 的群；为此，假设 $B$ 是半单代数。令
$B^1 := {alpha in B : nrd(alpha) = 1};$
有些作者也将其记作 $SL_1(B)$。由于约化范数连续，$B^1$ 是 $B^times$ 的闭子群。

若 $B$ 是除环且 $F$ 是阿基米德域，则 $B tilde.eq bb(H)$，且 $B^1 tilde.eq bb(H)^1 tilde.eq SU(2)$ 是紧的（它可与 $bb(R)^4$ 中的三维球面对应）。类似地，若 $B$ 是除环且 $F$ 是非阿基米德域，则 $B^1$ 紧：因为 $B$ 有赋值 $v$ 和赋值环 $O$，若 $alpha in B$ 满足 $nrd(alpha) = 1$，则 $v(alpha) = 0$ 且 $alpha in O$；于是 $B^1 subset.eq O^times$ 是紧集中的闭子集，故紧。

若 $B$ 不是除环，则 $B$ 要么是两个代数的乘积，要么是除环上的矩阵环；无论哪种情形，$B^1$ 都不紧。

注 13.5.13. 非阿基米德域上的局部紧除代数必然完全不连通。另一方面，Pontryagin 的一个定理 [War89, 定理 27.2] 表明，若 $A$ 是一个连通的局部紧除环，则作为拓扑环，$A$ 同构于 $bb(R)$、$bb(C)$ 或 $bb(H)$。

== 习题

#exer("13.1")[$B := (-1, -1 | bb(Q)_2)$。

(a) 证明 $B$ 是一个除环，并且关于由下式定义的离散赋值 $w$ 是完备的：
$w(t + x i + y j + z i j) = v(t^2 + x^2 + y^2 + z^2),$
其中 $t,x,y,z in bb(Q)_2$。]

== 习题

#exer("13.1")[
(a) 证明
$ O := bb(Z)_2 plus bb(Z)_2 i plus bb(Z)_2 j plus bb(Z)_2 (1 + i + j + i j)/2 subset B $
是 $B$ 的赋值环。

(b) 证明
$ O := bb(Z)_2 plus bb(Z)_2 i plus bb(Z)_2 j plus bb(Z)_2 (1 + i + j + i j)/2 subset B $
是 $B$ 的赋值环。
]

#exer("13.2")[
设 $B$ 是非阿基米德局部域 $F$ 上的一个除四元数代数。给出另一个证明，说明 $F$ 的非分歧二次扩张 $K$ 嵌入 $B$ 中。

假设它不嵌入；于是对于所有 $alpha in O$，扩张 $F(alpha) supset.eq F$ 都是分歧的，因此存在 $a in R$ 使得 $alpha - a in P intersection K(alpha)$。令 $P = j O$，并写成
$ alpha = alpha_0 = a + j alpha_1 $，
再迭代这一过程，得到
$ alpha = sum_(n=0)^infinity a_n j^n $
其中 $a_n in R$。但 $F(j)$ 是完备的，所以 $O subset.eq F(j)$，矛盾。
]

#exer("13.3")[
设 $F$ 是一个满足 $F ne CC$ 的局部域，令 $K$ 为 $F$ 的非分歧（可分）二次扩张（若 $F tilde.eq RR$，则取 $K = CC$），并令 $chevron.l sigma chevron.r = Gal(K slash F)$，因此 $sigma$ 是 $K$ 上的标准对合。设 $B$ 是 $F$ 上的除四元数代数。

证明
$ B tilde.eq { mat(a, b; pi sigma(b), sigma(a)) : a, b in K } subset M_2(K). $

提示：计算正规表示（式 2.3.8）。在此对应下，确定极大序 $O$ 及其极大理想 $J$。
]

#exer("13.4")[
设 $B$ 是 $F$ 上的除四元数代数。证明，对于 $alpha in B$，以下条件等价：
$alpha$ 在 $R$ 上整；
$nrd(alpha), nrd(alpha + 1) in R$；
$w(alpha), w(alpha + 1) ge 0$，
其中 $w$ 是 $B$ 上的赋值。
]

#exer("13.5")[
如下扩展定理 13.3.11。设 $R$ 是一个完备离散赋值环，分式域为 $F$，且设 $B$ 是 $F$ 上的除四元数代数。证明
$ B tilde.eq (K, b slash F) $，
其中 $K supset.eq F$ 是 $F$ 的非分歧可分二次扩张，且
$ b n o t i n Nm_(K|F)(K^times) $。
]

#exer("13.6")[
设 $F$ 是剩余域为 $k$ 的非阿基米德局部域，且 $char(k) ne 2$；设 $K supset.eq F$ 是一个可分二次域扩张。

(a) 设 $b in F^times$。证明：若 $K$ 是非分歧的，则
$ b in Nm_(K|F)(K^times) $
当且仅当 $v(b)$ 为偶数；若 $K = F(sqrt(a))$ 是分歧的，则
$ b in Nm_(K|F)(K^times) $
当且仅当对某个 $c in F^times$，有
$ b = c^2 $ 或 $b = -a c^2$。

(b) 在此情形推出
$ [F^times : Nm_(K|F)(K^times)] = 2 $
以及推论 13.4.6。
]

#exer("13.7")[
令 $R := QQ[ [t] ]$ 为 $m a t h b b Q$ 上的形式幂级数环；于是 $R$ 是完备离散赋值环，其分式域为
$F = QQ((t))$，即 $m a t h b b Q$ 上的 Laurent 级数域。令
$B_0 := (a, b slash QQ)$
为 $m a t h b b Q$ 上的除四元数代数，并令
$B := B_0 tensor_Q F = (a, b slash F)$。
证明 $B$ 是 $F$ 上的除四元数代数，其赋值环为
$ O := R + R i + R j + R i j $。
]

#exer("13.8")[
设 $B$ 是非阿基米德局部域 $F$ 上的除四元数代数，且 $O$ 是赋值环。

(a) 证明，$O$ 的每个单边（左或右）理想都是极大理想 $P$ 的某个幂，因此也是双边理想。

(b) 令
$ [O, O] := chevron.l alpha beta - beta alpha : alpha, beta in O chevron.r $
为 $O$ 的交换子理想，即由 $O$ 中元素的交换子生成的双边理想。证明
$ P = [O, O] $。
]

#exer("13.9")[
设 $F$ 是非阿基米德局部域，令 $B = M_2(F)$ 且 $O = M_2(R)$。证明，$O$ 存在 $q + 1$ 个范数为 $m a t h f r a k p$ 的右 $O$-理想，它们对应于 $P^1(k)$ 的元素，或等价地，对应于 $k^2$ 中的直线。
]

#exer("13.10")[
使用二次型给出引理 13.4.9 的另一个证明。
]

#exer("13.11")[
设 $F$ 是非阿基米德局部域，赋值环为 $R$，极大理想为 $m a t h f r a k p$，剩余域为 $k$。设 $D$ 是 $F$ 上的除代数，且
$ dim_F D = n^2 $，
其赋值环为 $O$，极大双边理想为 $P$。证明 $O/P$ 是 $k$ 的有限扩张，次数为 $n$，并且
$P^n = m a t h f r a k p O$
（参见注 13.4.3）。
]

#exer("13.12")[
证明式 (13.5.10) 是一个（阿贝尔）群的同构。
]

#exer("13.13")[
设 $F$ 是带绝对值 $abs(" ")$ 的域，$V$ 是有限维 $F$-向量空间。

(a) 设 $x_1, dots, x_n$ 是 $V$ 的一组基，并对 $a_i in F$ 定义
$ norm(a_1 x_1 + dots + a_n x_n) := max(abs(a_1), dots, abs(a_n)) $。
证明 $V$ 是一个度量空间，其距离为
$ d(x, y) = norm(x - y) $。

(b) 证明 (a) 中的拓扑与基的选择无关。

(c) 最后证明，若 $F$ 关于 $abs(" ")$ 是完备的，则 $V$ 也是完备的。
]

#exer("13.14")[
设 $F$ 是一个拓扑域。证明，使得 $M_n(F)$ 上的乘法连续的最粗拓扑（即开集最少的拓扑）由坐标拓扑给出。
]

#exer("13.15")[
设 $F$ 是一个局部域。

(a) 通过嵌入
$ x mapsto (x, x^(-1)) in F times F $
（取 $F times F$ 上的子空间拓扑），群 $F^times$ 具有拓扑群结构。证明这个拓扑与子空间
$F^times subset F$
上的子空间拓扑一致。

(b) 更一般地，设 $B$ 是有限维 $F$-代数。证明，由
$ alpha mapsto (alpha, alpha^(-1)) in B times B $
诱导在 $B^times$ 上的拓扑，与子空间
$B^times subset B$
上的子空间拓扑一致。

(c) 证明，豪斯多夫局部紧空间的开子集在子空间拓扑下是局部紧的。
]

#exer("13.16")[
设 $F$ 是 $m a t h b b Q_2$ 的有限扩张。证明
$ (-1, -1)_F = (-1)^[F:QQ_2] $。
]

#exer("13.17")[
完成引理 13.2.9 的证明。
]

#exer("13.18")[
设 $D$ 是非阿基米德局部域 $F$ 上的除代数。我们回顾（见 13.5.2），$D$ 是一个完备、局部紧的拓扑环。

(a) 验证（如在 13.5.5 中），$O$ 是 $B$ 的极大紧子环。

(b) 证明 $B^times slash F^times$ 是一个紧拓扑群。
]
