#import "../style.typ": *


= 第2章　开始

本章沿袭哈密顿的做法，通过给出乘法表来定义域上的四元数代数；随后，我们考察理解 $bb(R)^3$ 中旋转这一经典应用。

== 2.1　▷约定

除非另有说明，本文中 $F$ 始终表示一个（交换）域，其代数闭包记为 $F_"al"$。

若 $G$ 是群，且 $H subset.eq G$ 是子集，则当 $H$ 是子群时记作 $H le G$，当 $H$ 是正规子群时记作 $H n o r m a l G$；若 $G$ 是阿贝尔群（以乘法记），则记
$G^2 := {g^2 : g in G} le G$
为平方元素构成的子群。

我们始终假设所有环都是结合的，不一定交换，并且有乘法单位元 $1$；环同态保单位元。特别地，环的子环与该环有相同的单位元。对于环 $A$，以 $A^times$ 表示其单位元构成的乘法群。域 $F$ 上的代数是一个环 $B$，连同一个同态 $F arrow.r B$，使得 $F$ 的像包含在 $B$ 的中心 $Z(B)$ 中，其中中心定义为

#eqn("2.1.1")[$Z(B) := {alpha in B : alpha beta = beta alpha " for all " beta in B};$]

若 $Z(B) = F$，则称 $B$ 是中心的（作为 $F$-代数）。以 $M_n(F)$ 表示元素属于 $F$ 的 $n times n$ 矩阵所构成的 $F$-代数。

可以很有益地将 $F$-代数看作一个同时也是相容环的 $F$-向量空间。若 $F$-代数 $B$ 不是零环，则其结构映射 $F arrow.r B$ 必为单射（因为 $1$ 映到 $1$），于是我们将 $F$ 与其像等同；追踪结构映射只会使记号杂乱。$F$-代数 $B$ 的维数 $dim_F B$ 是它作为 $F$-向量空间的维数。

$F$-代数同态是一个在 $F$ 上限制为恒等映射的环同态。$F$-代数同态必为 $F$-线性的。$F$-代数同态 $B arrow.r B$ 称为自同态。按照约定（也符合函数的通常记法），自同态作用在左边。可逆的 $F$-代数同态 $B arrow.r B'$ 称为同构，而可逆的自同态称为自同构。

自同构构成一个群，记作 $Aut(B)$——这些映射必为 $F$-线性的，但记号中不特别标明这一点。保留记号 $End_F(V)$ 表示 $F$-向量空间 $V$ 的 $F$-线性自同态环，并以 $Aut_F(V)$ 表示 $V$ 的 $F$-线性自同构群；特别地，若 $n = dim_F B$，则 $End_F(B) tilde.eq M_n(F)$。

#rem("2.1.2")[在全文中，每当我们定义对象之间的同态时，都采用（范畴论中的）约定，将这一术语推广为自同态（定义域与陪域相同的同态）、同构（可逆同态）和自同构（可逆自同态）。

除环（也称斜域）是指每个非零元素都有（双边）逆元的环 $D$，也就是说，$D setminus {0}$ 在乘法下构成群。除代数是一个作为除环的代数。]

== 2.2　▷四元数代数

本节通过生成元与关系，直接定义四元数代数。本章余下部分均假设 $char F ne 2$；$char F = 2$ 的情形将在第6章讨论。

#defn("2.2.1")[若存在 $i, j in B$，使得 $1, i, j, i j$ 是 $B$ 的一个 $F$-基，且满足
$i^2 = a, quad j^2 = b, quad j i = -i j$
其中 $a, b in F^times$，则称 $F$ 上的代数 $B$ 为四元数代数。]

四元数代数的整个乘法表由乘法规则 (2.2.2)、线性性和结合律决定。例如，
$(i j)^2 = (i j)(i j) = i(j i)j = i(-i j)j = -(i^2)(j^2) = -a b$
且
$j(i j) = (-i j)j = -b i$。
反过来，给定 $a, b in F^times$，可以在基 $1, i, j, k$ 上写出唯一可能的、与 (2.2.2) 相容的结合乘法表，再独立验证其结合性（习题 2.1）。因此，对于 $a, b in F^times$，定义
$(a,b | F)$
为具有 $F$-基 $1, i, j, i j$ 且满足乘法关系 (2.2.2) 的 $F$ 上四元数代数；为便于排版，也会记作 $(a,b | F)$。根据定义，$dim_F(a,b | F) = 4$。

交换 $i$ 与 $j$ 的映射给出一个同构
$(a,b | F) tilde.eq (b,a | F)$，
因此定义 2.2.1 关于 $a,b$ 是对称的。决定四元数代数同构类的元素 $a,b$ 并非唯一：参见习题 2.4。

若 $K supset.eq F$ 是 $F$ 的域扩张，则存在一个自然同构
$(a,b | F) otimes_F K tilde.eq (a,b | K)$，
它扩张了标量（基不变，但现在张成一个 $K$-向量空间），所以定义 2.2.1 与域的包含关系相容。

#ex("2.2.3")[$bb(R)$-代数 $H := (-1,-1 | bb(R))$ 是实数上的四元数环，由哈密顿发现；我们称 $H$ 为（实）哈密顿数环（亦称哈密顿四元数）。]

#ex("2.2.4")[$F$ 上系数为 $F$ 的 $2 times 2$ 矩阵环 $M_2(F)$ 是一个四元数代数：存在一个 $F$-代数同构 $(1,1 | F) arrow.r M_2(F)$，由下列映射诱导：
$i mapsto mat(1, 0; 0, -1), quad j mapsto mat(0, 1; 1, 0)$。

若 $F = F_"al"$ 是代数闭域，且 $B$ 是 $F$ 上的四元数代数，则必有 $B tilde.eq M_2(F)$（习题 2.4）。因此，每个 $F$ 上的四元数代数 $B$ 都满足
$B otimes_F F_"al" tilde.eq M_2(F_"al")$。]

按定义 (2.2.2)，四元数代数 $B$ 由元素 $i,j$ 生成。不过，用生成元与关系（而非乘法表）来表示代数可能有些微妙，因为这种代数的维数事先并不明确。但表示成生成元与关系仍然很有用；至少对于四元数代数，我们可以按如下方式理解。

#lem("2.2.5")[$F$-代数 $B$ 是四元数代数，当且仅当存在非零元素 $i,j in B$，它们作为 $F$-代数生成 $B$，并满足
$i^2 = a, quad j^2 = b, quad i j = -j i$
其中 $a,b in F^times$。

换言之，一旦生成元 $i,j$ 满足关系 (2.2.6)，则 $B$ 自动具有维数 $4$，并且其 $F$-基为 $1,i,j,i j$。]

*证明.* 只需证明元素 $1,i,j,i j$ 线性无关。设
$alpha = t + xi + y j + z i j = 0$
其中 $t,x,y,z in F$。利用给定的关系，计算得
$0 = i(alpha i + i alpha) = 2a(t + xi)$。
由于 $char F ne 2$ 且 $a ne 0$，可得 $t + xi = 0$。对 $j$ 和 $i j$ 重复这一计算，同样得到 $t + y j = t + z i j = 0$。于是
$alpha - (t + xi) - (t + y j) - (t + z i j) = -2t = 0$。
由于 $i,j$ 非零，$B$ 不是零环，故 $1 ne 0$；因此 $t = 0$，从而 $xi = y j = z i j = 0$。最后，若 $x ne 0$，则 $i = 0$，于是 $i^2 = 0 = a$，矛盾；故 $x = 0$。同理，$y = z = 0$。□

因此，我们称四元数代数 $B$ 中满足 (2.2.6) 的元素 $i,j$ 为标准生成元。

#rem("2.2.7")[引理 2.2.5 中 $a$ 与 $b$ 都可逆这一条件不可或缺：交换代数 $B = F[i,j]/(i,j)^2$ 由满足 $i^2 = j^2 = i j = -j i = 0$ 的元素 $i,j$ 生成，但 $B$ 不是四元数代数。]

#rem("2.2.8")[根据引理 2.2.5，我们常常省略符号 $k = i j$，并将 $k$ 留作他用。（特别是，在后面的章节中，我们会希望用 $k$ 表示其他四元数元素。）若要使用这个简写，我们将规定 $k := i j$。]

== 2.3　▷矩阵表示

每个四元数代数都可以看成至多二次扩张上的 $2 times 2$ 矩阵子代数；有时这甚至被直接当作定义！

#prop("2.3.1")[$B := (a,b | F)$ 是 $F$ 上的四元数代数。设 $F(sqrt(a))$ 是多项式 $x^2-a$ 在 $F$ 上的一个分裂域，其根 $sqrt(a) in F(sqrt(a))$。则映射
$lambda: B arrow.r M_2(F(sqrt(a)))$
由下式给出：
$i mapsto mat(sqrt(a), 0; 0, -sqrt(a)), quad
j mapsto mat(0, b; 1, 0),$
并且
#eqn("2.3.2")[$t + xi + y j + z i j mapsto mat(t + x sqrt(a), b(y + z sqrt(a)); y - z sqrt(a), t - x sqrt(a))$]
是一个单射 $F$-代数同态，且给出到其像上的同构。]

*证明.* 通过检查矩阵元素可知 $ker lambda = {0}$，故单射性成立；同态性质可直接验证，只需检查乘法表（习题 2.10）。□

#rem("2.3.3")[命题 2.3.1 可以反过来用来断言四元数代数的存在性：可以验证下列集合
${mat(t + x sqrt(a), b(y + z sqrt(a)); y - z sqrt(a), t - x sqrt(a)) : t,x,y,z in F} subset.eq M_2(F(sqrt(a)))$
是一个维数为 $4$ 的 $F$-向量子空间，并且在乘法下封闭；矩阵 $lambda(i),lambda(j)$ 满足定义关系 (2.2.2)。]

*2.3.4.* 若 $a n o t i n F^(times 2)$，则 $K = F(sqrt(a)) supset.eq F$ 是 $F$ 的二次扩张。令 $Gal(K | F) = Aut_F(K) tilde.eq ZZ/2ZZ$ 为 $K$ 关于 $F$ 的伽罗瓦群，并令 $sigma in Gal(K | F)$ 为非平凡元素。于是我们可以将 (2.3.2) 中的像 $lambda(B)$ 改写为

#eqn("2.3.5")[$lambda(B) = {mat(u, b v; sigma(v), sigma(u)) : u,v in K} subset.eq M_2(K).$]

#cor("2.3.6")[我们有一个同构
#eqn("2.3.7")[$B = (1,b)_F tilde.eq M_2(F), quad
i mapsto mat(1, 0; 0, -1), quad
j mapsto mat(0, b; 1, 0).$]

]

*证明.* 将命题 2.3.1 特化可知，该映射是一个单射的 $F$-代数同态；由于 $dim_F B = dim_F M_2(F) = 4$，该映射也是满射。□

映射 (2.3.2) 的来源本身很重要，因此我们现在给出命题 2.3.1 的另一个（更自然的）证明。

*2.3.8.* 令
$
K := F[i] = F plus F i tilde.eq F[x] slash (x^2 - a)
$
为由 $i$ 生成的（交换）$F$-代数。先假设 $K$ 是一个域（即 $a n o t i n F^(times 2)$）：于是 $K tilde.eq F(sqrt(a))$ 是 $F$ 的一个二次域扩张。代数 $B$ 具有右 $K$-向量空间的结构，维数为 $2$，基为 $1,j$；明确地，对于所有 $alpha in B$，
$
alpha = t + x i + y j + z i j
  = (t + x i) + j(y - z i) in K plus j K,
$
因而 $B = K plus j K$。于是我们定义 $B$ 在 $K$ 上的左正则表示
$
lambda: B arrow.r End_K(B)
$
#eqn("2.3.9")[$alpha mapsto (lambda_alpha: beta mapsto alpha beta).$]

由于 $B$ 中的结合律，每个映射 $lambda_alpha$ 确实是 $B$ 中的一个 $K$-线性自同态（把 $B$ 看作右 $K$-向量空间）：对于所有 $alpha, beta in B$ 以及 $w in K$，
$
lambda_alpha(beta w) = alpha(beta w) = (alpha beta)w = lambda_alpha(beta)w.
$

同样，$lambda$ 是一个 $F$-代数同态：对于所有 $alpha, beta, nu in B$，
$
lambda_(alpha beta)(nu) = (alpha beta)nu
  = alpha(beta nu) = (lambda_alpha lambda_beta)(nu),
$
其中函数按通常方式从右向左复合。映射 $lambda$ 是单射的（$lambda$ 是忠实表示），因为 $lambda_alpha = 0$ 蕴含 $lambda_alpha(1) = alpha = 0$。

在基 $1,j$ 下，我们有 $End_K(B) tilde.eq M_2(K)$，并且 $lambda$ 给出
#eqn("2.3.10")[$i mapsto lambda_i = mat(i, 0; 0, -i),
quad
j mapsto lambda_j = mat(0, b; 1, 0).$]

这些矩阵从左边作用于列向量。于是我们认出，映射 $lambda$ 正是 (2.3.2) 中给出的映射。

如果 $K$ 不是域，那么 $K tilde.eq F times F$；我们重复上述论证，但此时把 $B$ 看作 $K$ 上秩为 $2$ 的自由模；然后投影到其中一个因子上（选择 $sqrt(a) in F$），就得到映射 $lambda$。该映射仍然是单射，因而诱导出一个 $F$-代数同构 $B tilde.eq M_2(F)$。

#rem("2.3.11")[在命题 2.3.1 中，$B$ 从左边作用于列向量；如果希望 $B$ 从右边作用于行向量，则应赋予 $B$ 左 $K$-向量空间的结构，并相应地定义右正则表示（同时注意乘法的次序）。]

*2.3.12.* 在某些情况下，考虑单射 (2.3.2) 的变体在记号上会很方便；例如
$
B arrow.r M_2(F(sqrt(a)))
$
#eqn("2.3.13")[$t + x i + y j + z i j
mapsto
mat(
t + x sqrt(a), y + z sqrt(a);
b(y - z sqrt(a)), t - x sqrt(a)
).$]

这个映射是通过取基 $1,b^(-1)j$ 得到的；等价地说，是后复合以
$
mat(1, 0; 0, b).
$
另见习题 2.12。

#rem("2.3.14")[左正则表示 2.3.8 并不是将 $B$ 嵌入 $2 times 2$ 矩阵代数子代数的唯一方式。事实上，以这种方式“分裂”四元数代数，特别是 $B tilde.eq M_2(F)$ 是否成立的问题，将贯穿本书反复出现。预览请见主定理 5.4.4。]

*2.3.15.* 将 2.3.8 中的四元数代数看作右 $K$-向量空间，也提示了四元数代数的一种同样有用的记号：想先睹为快，请见 6.1.5。

== 2.4　旋转

为结束本章，我们回到哈密顿最初的构想：四元数为三维空间中的旋转建模。这一发展不仅具有重要的历史意义，也预示了域上四元数代数一般理论的许多方面。在本节中，我们遵循哈密顿，令 $k := i j$。

命题 2.3.1 给出了一个 $R$-代数嵌入
$
lambda: H arrow.r End_C(H) tilde.eq M_2(C)
$
#eqn("2.4.1")[$t + x i + y j + z k
= u + j v
mapsto
mat(t + x i, -y - z i; y - z i, t - x i)
= mat(u, -v; overline(v), overline(u)),$]
其中 $u := t + x i$，$v := y + z i$，而横线表示复共轭。（将 $i in H$ 与 $i in C$ 同时使用的记号滥用无妨：我们可以认为 $C subset H$。）我们有
$
det mat(u, -v; overline(v), overline(u))
= abs(u)^2 + abs(v)^2
= t^2 + x^2 + y^2 + z^2,
$
因此 $H^times = H setminus \{0\}$。如果愿意，也可参见 (2.3.13)，以得到形如
$
mat(u, v; -overline(v), overline(u))
$
的矩阵。

*2.4.2.* 我们定义单位哈密顿四元数子群为
$
H^1 := \{t + x i + y j + z k in H : t^2 + x^2 + y^2 + z^2 = 1\}.
$

（在某些语境中，也写作 $GL_1(H) = H^times$ 和 $SL_1(H) = H^1$。）

作为集合，单位哈密顿四元数自然地与 $R^4$ 中的三维球面相对应。作为群，我们有同构 $H^1 tilde.eq SU(2)$，其中 $SU(2)$ 是秩为 $2$ 的特殊酉群，定义为
#eqn("2.4.3")[$SU(n) := \{A in SL_n(C) : A^* = A^(-1)\}
= \{A in SL_n(C) : J overline(A) = A J\}.$]
这里 $A^* = overline(A)^T$ 是 $A$ 的（复）共轭转置，而
$
J := mat(0, -1; 1, 0)
$
是 $j in H^1$ 的像。

#defn("2.4.4")[设 $alpha in H$。如果 $alpha in R$，我们称 $alpha$ 为实的；如果 $alpha in R i + R j + R k$，我们称 $alpha$ 为纯的（或虚的）。]

*2.4.5.* 与复数一样，$H$ 的每个元素都可以写成其实部与纯（虚）部之和。类似于复共轭，我们定义一个（四元数）共轭映射
$
H arrow.r H
$
#eqn("2.4.6")[$alpha = t + (x i + y j + z k)
mapsto
overline(alpha) = t - (x i + y j + z k).$]

我们计算得到
#eqn("2.4.7")[$alpha + overline(alpha) = tr(lambda(alpha)) = 2t$]
以及
$
norm(alpha)^2 := det(lambda(alpha))
= alpha overline(alpha)
= overline(alpha) alpha
= t^2 + x^2 + y^2 + z^2.
$

记号 $norm(.)^2$ 用来表示它与 $H tilde.eq R^4$ 上通常的平方范数一致。

$M_2(C)$ 上的共轭转置映射限制在 (2.4.1) 中 $H$ 的像上时，正是四元数共轭，也称为伴随：
$
alpha = mat(u, -v; overline(v), overline(u))
mapsto
lambda(overline(alpha))
= mat(overline(u), v; -overline(v), u).
$

满足 $lambda(overline(alpha)) = lambda(alpha)^*$ 的元素 $alpha in H$（即满足 $A^* = A$ 的元素；我们称 $A$ 为厄米的）恰好是标量（实）矩阵；而满足 $A^* = -A$ 的斜厄米矩阵恰好是纯四元数。共轭映射对四元数代数起着关键作用；下一章（第 3 章）将讨论它。为避免与其他共轭概念混淆，我们在那里称之为标准对合。

*2.4.8.* 令
$
H_0 := \{v = x i + y j + z k in H : x,y,z in R\} tilde.eq R^3
$
为纯哈密顿四元数的集合，即一个三维实空间；我们很快将看到，（单位）哈密顿四元数通过旋转作用于该空间。（读者不应将 $v in H_0$ 与上面局部实例中一个 $2 times 2$ 矩阵的元素 $v$ 混淆。）对于 $v in H_0 tilde.eq R^3$，
#eqn("2.4.9")[$norm(v)^2 = x^2 + y^2 + z^2 = det(lambda(v)).$]

由 (2.4.1) 可得
$
H_0 = \{v in H : tr(lambda(v)) = v + overline(v) = 0\}.
$

我们再次看到，对于 $v in H_0$，有 $overline(v) = -v$。

集合 $H_0$ 对乘法并不封闭：如果 $v,w in H_0$，则
#eqn("2.4.10")[$v w = - v dot w + v times w$]
其中 $v dot w$ 是 $R^3$ 上的点积，$v times w in H_0$ 是叉积，定义为行列式
#eqn("2.4.11")[$v times w
= det mat(i, j, k; v_1, v_2, v_3; w_1, w_2, w_3).$]

这里 $v = v_1 i + v_2 j + v_3 k$，$w = w_1 i + w_2 j + w_3 k$，因此
$
v dot w = v_1 w_1 + v_2 w_2 + v_3 w_3
$
并且
$
v times w
= (v_2 w_3 - v_3 w_2)i
+ (v_3 w_1 - v_1 w_3)j
+ (v_1 w_2 - v_2 w_1)k.
$

公式 (2.4.10) 十分引人注目：它包含三种不同的“乘法”！

#lem("2.4.12")[对于所有 $v,w in H_0$，下列陈述成立。

(a) $v w in H_0$ 当且仅当 $v,w$ 正交。

(b) $v^2 = -norm(v)^2 in R$。

(c) $w v = -v w$ 当且仅当 $v,w$ 正交。]

*证明.* 应用 (2.4.10) 即得。□

*2.4.13.* 群 $H^1$ 通过共轭作用于我们的三维空间 $H_0$（从左边作用）：
$
H^1 arrow.cw H_0 arrow.r H_0
$
#eqn("2.4.14")[$v mapsto alpha v alpha^(-1).$]

事实上，根据迹的性质，
$
tr(lambda(alpha v alpha^(-1))) = tr(lambda(v)) = 0,
$
所以 $alpha v alpha^(-1) in H_0$。或者，
$
H_0 = \{v in H : v^2 in R_(le 0)\},
$
而后一个集合显然在共轭作用下保持不变。表示 (2.4.14) 称为伴随表示。

*2.4.15.* 设 $alpha in H_1 setminus {plus.minus 1}$。则存在唯一的 $theta in (0, pi)$，使得
#eqn("2.4.16")[$alpha = t + x i + y j + z k = cos theta + (sin theta) I(alpha)$]
其中 $I(alpha)$ 是纯四元数且 $norm(I(alpha)) = 1$。更确切地说，取满足 $cos theta = t$ 的 $theta$，并定义
$ I(alpha) := frac(x i + y j + z k, abs(sin theta)). $
我们称 $I(alpha)$ 为 $alpha$ 的轴，并注意到 $I(alpha)^2 = -1$。

#rem("2.4.17")[类比欧拉公式，我们可以将式 (2.4.16) 写为 $alpha = exp(I(alpha) theta)$。]

现在我们准备好将四元数的这一作用与旋转对应起来。照例，令
$ O(n) := {A in M_n(bb(R)) : A^t = A^(-1)} $
为 $bb(R)^n$ 的正交群（保持标准内积），并令
$ SO(n) := {A in O(n) : det(A) = 1} $
为 $bb(R)^n$ 的特殊正交群，即旋转群。它是指数为 $2$ 的正规子群，并且属于如下正合列：
$ 1 arrow.r SO(n) arrow.r O(n) o v e r s e t(det)(arrow.r) {plus.minus 1} arrow.r 1. $

#prop("2.4.18")[$H_1$ 通过共轭作用 (2.4.14) 在 $H_0 cong bb(R)^3$ 上作旋转：具体而言，$alpha$ 绕轴 $I(alpha)$ 旋转角度 $2 theta$。]

*证明.* 设 $alpha in H_1 setminus {plus.minus 1}$。由式 (2.4.9)，对所有 $v in H_0$，
$ norm(alpha v alpha^(-1))^2 = norm(v)^2, $
故 $alpha$ 的作用由 $O(3)$ 中的矩阵给出。

我们还可以得到更精确的结论。设 $j' in H_0$ 是与 $i' = I(alpha)$ 正交的单位向量。由引理 2.4.12(b)，有 $(i')^2 = (j')^2 = -1$；由引理 2.4.12(c)，有 $j'i' = -i'j'$。因此不失一般性，可设 $I(alpha) = i$ 且 $j' = j$。于是 $alpha = t + xi = cos theta + (sin theta)i$，其中 $t^2 + x^2 = cos^2 theta + sin^2 theta = 1$，且 $alpha^(-1) = t - xi$。

我们有 $alpha i alpha^(-1) = i$，并且
#eqn("2.4.19")[$alpha j alpha^(-1) = (t + xi)j(t - xi) = (t + xi)(t + xi)j \
= ((t^2 - x^2) + 2t x i)j = (cos 2theta)j + (sin 2theta)k$]
其中最后一步使用了倍角公式。因此，
$ alpha k alpha^(-1) = i(alpha j alpha^(-1)) = (-sin 2theta)j + (cos 2theta)k, $
所以 $alpha$ 在基 $i, j, k$ 下的矩阵为
#eqn("2.4.20")[$A = mat(1, 0, 0; 0, cos 2theta, -sin 2theta; 0, sin 2theta, cos 2theta),$]
这是绕 $i$ 轴旋转角度 $2 theta$ 的（逆时针）旋转矩阵，其行列式为 $1$。□

#cor("2.4.21")[式 (2.4.13) 的作用定义了群同态 $H_1 arrow.r SO(3)$，并属于正合列
$ 1 arrow.r {plus.minus 1} arrow.r H_1 arrow.r SO(3) arrow.r 1. $]

*证明.* 映射 $H_1 arrow.r SO(3)$ 是满射，因为 $SO(3)$ 的每个元素都是绕某个轴的旋转（习题 2.15）。若 $alpha$ 属于核，则 $alpha = cos theta + (sin theta)I(alpha)$ 必须满足 $sin theta = 0$，故 $alpha = plus.minus 1$。□

*2.4.22.* 第 2.4 节中的 $H$ 的矩阵表示可扩张为 $H otimes_bb(R) bb(C)$ 的矩阵表示；这一表示及其与酉矩阵的联系，至今仍广泛应用于量子力学。在如下嵌入中，
$ i mapsto mat(i, 0; 0, -i), quad -j mapsto mat(0, 1; -1, 0), quad -k mapsto mat(0, i; i, 0), $
其像都是酉矩阵。将它们乘以 $-i$，得到厄米矩阵
$ sigma_z := mat(1, 0; 0, -1), quad sigma_y := mat(0, -i; i, 0), quad sigma_x := mat(0, 1; 1, 0), $
其中 $sigma_x, sigma_y, sigma_z$ 是著名的泡利自旋矩阵。由于它在粒子物理中应用于电子的自旋（一种角动量），群 $H_1$ 也称为 $Spin(3)$，即 $H_1 cong Spin(3)$。

自旋所携带的额外信息也可以从“腰带戏法”中看出 [Hans2006, 第 2 章]。

*2.4.23.* 最后，我们回到公式 (2.4.10)，作一个观察。在 $H$ 中还有另一种结合点积与叉积 (2.4.11) 的方式：我们定义数量三重积
#eqn("2.4.24")[$H times H times H arrow.r bb(R) \
(u, v, w) mapsto u dot (v times w).$]
有趣的是，这提供了一种“相乘”三元组的三元组的方法！映射 (2.4.24) 定义了一个交错三线性形式（习题 2.19）。若 $u, v, w in H_0$，则数量三重积是一个行列式：
$ u dot (v times w) = det(mat(u_1, u_2, u_3; v_1, v_2, v_3; w_1, w_2, w_3)), $
而 $abs(u dot (v times w))$ 是 $bb(R)^3$ 中一个平行六面体的体积，其边由 $u, v, w$ 给出。

== 习题

设 $F$ 是一个满足 $char F ne 2$ 的域。

#exer("2.1")[▷证明：一个（不一定满足结合律的）$F$-代数是结合的，当且仅当结合律在一组基上成立；然后验证由式 (2.2.2) 所隐含的乘法表满足结合律。]

#exer("2.2")[证明：若 $F$-代数 $B$ 由 $i, j in B$ 生成，且 $1, i, j$ 线性相关，则 $B$ 是交换的。]

#exer("2.3")[直接验证例 2.2.4 中的映射 $frac(1, 1)_F arrow.r M_2(F)$ 是 $F$-代数同构。]

#exer("2.4")[$(a)$ 设 $a, b in F^times$。证明
$ (a, b | F) tilde.eq (a, -a b | F) tilde.eq (b, -a b | F). $

$(b)$ 证明：若 $c, d in F^times$，则
$ (a, b | F) tilde.eq (a c^2, b d^2 | F). $
由此推出，若 $F^times/F^(times 2)$ 有限，则 $F$ 上只有有限多个四元数代数的同构类。特别地，若 $F^(times 2) = F^times$，则只有一个同构类，即 $(1, 1 | F) tilde.eq M_2(F)$。[反向结论不成立，见习题 3.16。]

$(c)$ 设 $B = (a, b | bb(R))$ 是一个 $bb(R)$ 上的四元数代数。证明 $B tilde.eq M_2(bb(R))$ 或 $B tilde.eq H$；后一种情形当且仅当 $a < 0$ 且 $b < 0$ 时发生。由此推出，若 $B$ 是 $bb(R)$ 上的除四元数代数，则 $B tilde.eq H$。

$(d)$ 设 $B$ 是 $F$ 上的四元数代数。证明 $B otimes_F F_a l tilde.eq M_2(F_a l)$，其中 $F_a l$ 是 $F$ 的代数闭包。

$(e)$ 将 (d) 加强如下：包含 $F$ 的域 $K$ 称为 $B$ 的分裂域，若 $B otimes_F K tilde.eq M_2(K)$。证明 $B$ 有一个分裂域 $K$，使得 $[K : F] le 2$。]

#exer("2.5")[设 $B = (a, b | F)$。令 $i' in B setminus F$ 满足 $(i')^2 = a' in F^times$。证明存在 $b' in F^times$，以及一个同构 $B tilde.eq (a', b' | F)$，在此同构下 $i'$ 映到第一个标准生成元。]

#exer("2.6")[利用四元数代数 $B = (-1, -1 | F)$、行列式的乘法性以及左正则表示 (2.3.2)，证明：若 $F$ 中两个元素都可写成四个平方数之和，则它们的乘积也可写成四个平方数之和（这是欧拉于 1748 年发现的）。[在第 3 章中，该结论将直接由 $B$ 上约化范数的乘法性推出；此处则由行列式的乘法性容易导出该公式。]]

#exer("2.7")[▷设 $B$ 是一个 $F$-代数。证明：若 $B$ 是 $F$ 上的四元数代数，则 $B$ 是中心代数。]

#exer("2.8")[▷设 $A, B$ 是 $F$-代数，且 $varphi: A arrow.r B$ 是满射的 $F$-代数同态。证明 $varphi$ 将 $Z(A)$ 限制为一个 $F$-代数同态 $Z(A) arrow.r Z(B)$。]

#exer("2.9")[证明习题 2.4(b) 的如下部分推广。设 $B$ 是一个有限维 $F$-代数。

$(a)$ 证明每个元素 $alpha in B$ 都满足一个系数属于 $F$ 的唯一最低次数首一多项式。

$(b)$ 设 $B = D$ 是一个除代数。证明 $alpha in D$ 的最小多项式在 $F$ 上不可约。由此推出，若 $F = F_a l$ 是代数闭域，则 $D = F$。]

#exer("2.10")[▷证明命题 2.3.1：直接证明映射
$ lambda: B arrow.r M_2(F(sqrt(a))) $
由
$ i mapsto mat(sqrt(a), 0; 0, -sqrt(a)), quad j mapsto mat(0, b; 1, 0) $
给出，并且唯一地扩张为单射 $F$-代数同态。[提示：验证这些关系成立。]]

#exer("2.11")[$(a)$ 明确证明每个四元数代数 $B = (a, b | F)$ 都同构于 $M_4(F)$ 的一个 $F$-子代数，所用映射为 $F$ 上的左（或右）正则表示：写出表示 $i$ 和 $j$ 的 $4 times 4$ 矩阵，并验证这些矩阵满足关系 $i^2 = a, j^2 = b, j i = -i j$。注意这些矩阵的 $2 times 2$ 分块结构。

$(b)$ 对于 (a) 中 $B = H$ 的某个合适嵌入，验证四元数共轭映射 $alpha mapsto overline(alpha)$ 就是矩阵转置，而矩阵行列式等于范数 $norm(alpha)^2 = alpha overline(alpha)$。]

#exer("2.12")[有时人们可能不想在左正则表示（命题 2.3.1）中“偏袒一方”，而希望让 $i$ 和 $j$ 以更平等的方式参与其中。为此，证明映射
#eqn("2.4.25")[$B = (a, b | F) arrow.r M_2(F(sqrt(a), sqrt(b))) \
i, j mapsto mat(sqrt(a), 0; 0, -sqrt(a)), mat(0, sqrt(b); sqrt(b), 0)$]
是一个单射 $F$-代数同态。它与左正则表示有何关系？]

#exer("2.13")[设 $B = (a, b | F)$ 是一个 $F$ 上的四元数代数。对非零元素 $alpha = t + xi + y j + z k in B$，证明下列条件等价：

$(i)$ $t = 0$；以及

$(i i)$ $alpha n o t i n F$ 且 $alpha^2 in F$。

[因此，“纯四元数”的概念并不依附于某一特定基。]]

== 习题

#exer("2.14")[验证式 (2.3.7) 是 $F$-代数的一个同构，并将此映射解释为通过映射 $B arrow.r M_2(F times F) arrow.r M_2(F)$ 由左正则表示得到的映射。]

#exer("2.15")[证明每个旋转 $A in op("SO")(3)$ 都固定一条轴。［提示：考虑 $A$ 的特征值。］]

#exer("2.16")[对于 $v in H_0$ 以及 $beta in H_0 setminus {0}$，考虑映射
$ v mapsto - beta^(-1) v beta in H_0 。$
证明此映射是关于平面 ${w in H_0 : beta w = 0}$ 的反射。（例如，取 $beta = i$ 时，该映射为
$xi + y j + z k mapsto -xi + y j + z k$。）]

#exer("2.17")[在推论 2.4.21 中，我们证明了 $SU(2) tilde.eq H_1$ 到 $op("SO")(3)$ 有一个二对一映射，其中 $H_1$ 通过共轭作用于 $H_0 tilde.eq bb(R)^3$：四元数以自旋的方式刻画三维空间中的旋转。四元数也可以如下刻画四维空间中的旋转。

(a) 证明映射
$ (H_1 times H_1) d a s h v H arrow.r H,quad x mapsto alpha x beta^(-1) $
定义了 $H_1 times H_1$ 在 $H tilde.eq bb(R)^4$ 上的一个（左）作用，从而给出群同态
$ phi: H_1 times H_1 arrow.r op("O")(4) 。$

(b) 证明 $phi$ 满射到 $op("SO")(4) subset op("O")(4)$ 上。［提示：如果 $A in op("SO")(4)$ 固定 $1 in H$，那么 $A$ 限制在 $H_0$ 上是一个旋转，因而由共轭给出。更一般地，若 $A 1 = alpha$，考虑 $x mapsto alpha^(-1) A x$。］

(c) 证明 $phi$ 的核是对角嵌入的 ${plus.minus 1}$，从而有正合序列
$ 1 arrow.r {plus.minus 1} arrow.r SU(2) times SU(2) arrow.r SO(4) arrow.r 1 。$

［更一般地，对于 $n ge 3$，$op("SO")(n)$ 的万有覆盖是一个称为自旋群 $Spin(n)$ 的二重覆盖。因此，推论 2.4.21 表明 $Spin(3) tilde.eq SU(2)$，而本习题表明 $Spin(4) tilde.eq SU(2) times SU(2)$。进一步阅读参见 Fulton–Harris [FH91, Lecture 20]。］]

#exer("2.18")[令 $rho_(u,theta): bb(R)^3 arrow.r bb(R)^3$ 表示绕轴 $u in bb(R)^3 tilde.eq H_0$ 逆时针旋转角度 $theta$，其中 $norm(u) = 1$。证明 Rodrigues 旋转公式：对于所有 $v in bb(R)^3$，
$ rho_(u,theta)(v) = (cos theta)v + (sin theta)(u times v) + (1 - cos theta)(u dot v)u ，$
其中 $u times v$ 和 $u dot v$ 分别为叉积和点积。]

#exer("2.19")[验证映射 (2.4.24) 是 $H$ 上的一个三线性交错形式，即证明当三个自变量中的任意两个固定时，该形式关于第三个变量是线性的，并且当两个自变量相等时取值为零。]

#exer("2.20")[令 $B$ 为 $F$ 上的一个四元数代数，并令 $M_2(B)$ 为 $B$ 上的 $2 times 2$ 矩阵环。（在定义矩阵乘法时务必小心：$B$ 是非交换的！）考虑 Cayley 行列式：
$ C d e t: M_2(B) arrow.r B ，$
并且
$ C d e t(mat(alpha, beta; gamma, delta)) = alpha delta - gamma beta 。$

(a) 证明 $C d e t$ 关于矩阵的行和列分别是 $F$-多线性的。

(b) 证明 $C d e t$ 关于矩阵的各行并非左 $B$-多线性的。

(c) 给出一个例子，说明 $C d e t$ 不具备乘法性。

(d) 找到一个矩阵 $A in M_2(H)$，它是可逆的（即具有双侧逆），但满足 $C d e t(A) = 0$。然后再找出这样一个 $A$，并且它的转置具有非零行列式但不可逆。

［要旨：对于非交换环上的矩阵环务必谨慎！关于四元数行列式的更多内容，包括 Dieudonné 行列式，参见 Aslaksen [Asl96]。］]
