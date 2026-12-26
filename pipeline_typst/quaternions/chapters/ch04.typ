#import "../style.typ": *


= 第4章　二次型

四元数代数作为带有标准对合的代数，与二次型有着内在联系。我们将在接下来的两章中发展这种联系。

== 4.1　▷约化范数作为二次型

设 $F$ 是一个满足 $char F ne 2$ 的域，并设 $B = (a, b | F)$ 是 $F$ 上的一个四元数代数。由 (3.2.9) 可知，$B$ 具有唯一的标准对合，因而具有约化范数映射，其中

$ nrd(t + x i + y j + z i j) = t^2 - a x^2 - b y^2 + a b z^2 $ (4.1.1)

其中 $t, x, y, z in F$。因此，约化范数定义了一个二次型，即 $F[t, x, y, z]$ 中关于元素相对于基 $1, i, j, k$ 的系数的二次齐次多项式。于是，四元数代数 $B$ 的结构与二次型 $nrd$ 的性质有关，也就不足为奇了。

设 $Q: V arrow.r F$ 是一个二次型。通过变量替换可以将 $Q$ 对角化：存在 $V$ 的一个基 $e_1, ..., e_n$，使得

$ Q(x_1 e_1 + dots + x_n e_n) = Q(x_1, ..., x_n) = a_1 x_1^2 + dots + a_n x_n^2 $

其中 $a_i in F$。我们将 $Q$ 的判别式定义为下列良定义的乘积：

$ disc(Q) := (a_1 dots a_n)/(2^n) in F/F^(times 2) 。$

（因子 $2^n$ 是为了与更一般的概念保持一致；虽然有些烦人，但并无实质影响。）如果一个二次型的判别式非零，就称其为非退化的。约化范数二次型 (4.1.1) 在基 $1, i, j, k$ 下已经是对角的，并且由于 $a,b ne 0$，它是非退化的。

从 $Q$ 到另一个二次型 $Q': V' arrow.r F$ 的相似是一个二元组 $(f,u)$，其中 $f: V tilde.eq V'$ 是一个 $F$-线性同构，且 $u in F^times$，满足对所有 $x in V$ 都有 $Q'(f(x)) = u Q(x)$。等距是相似因子 $u=1$ 的相似。$Q$ 的正交群是 $Q$ 的自等距所成的群，即

$ O(Q)(F) := { f in Aut_F(V) : Q(f(x)) = Q(x) " for all " x in V } 。$

一个等距 $f in O(Q)(F)$ 如果满足 $det f = 1$，就称为特殊的；$Q$ 的特殊正交群是特殊等距所成的群。

更一般地，我们已经看到，任何带有标准对合的代数都有一个二次型 $nrd$。当二次型 $nrd$ 非退化时，我们称这个标准对合是非退化的。作为定理 3.1.1 的推广，我们证明如下结果（证明见主定理 4.4.1）。

#thm("4.1.2", title: [主定理])[设 $B$ 是一个 $F$-代数。那么，$B$ 具有非退化的标准对合，当且仅当下列条件之一成立：

(a) $B = F$；

(b) $B = K$，且 $dim_F K = 2$，并且 $K tilde.eq F times F$ 或 $K$ 是一个域；或者

(c) $B$ 是 $F$ 上的一个四元数代数。]

这个定理给出了刻画四元数代数的另一种方式：它们是具有非退化标准对合的非交换代数。

在第 2.4 节中，我们看到，单位哈密顿四元数 $H_1$ 通过旋转作用于纯哈密顿四元数 $H_0$（第 2.4 节）：标准欧几里得二次型（平方和）在共轭作用下保持不变。这以自然的方式推广到任意域，因此我们可以用四元数代数 $B$ 的单位群来理解保持三元（或四元）二次型的线性变换群（命题 4.5.10）：存在正合序列

$ 1 arrow.r F^times arrow.r B^times arrow.r SO(nrd|_(B_0))(F) arrow.r 1 $

其中 $SO(Q)(F)$ 是二次型 $Q$ 的特殊（或定向）等距群。

== 4.2　基本定义

本节总结域上二次型的基本定义与记号。根据 K. Szymiczek 在 MathSciNet 上的评论，二次型实践者的“圣经”是 Lam 的著作 [Lam2005]；尤其是，当 $char F ne 2$ 时，Lam 对二次型与 $F$ 上四元数代数之间的关系给出了非常易读的介绍 [Lam2005, Sections III.1–III.2]，并讨论了二次型代数理论中的许多其他主题。还推荐 Cassels [Cas78]、O’Meara [O’Me73] 和 Scharlau [Scha85] 的著作，以及 Grove 的著作 [Grov2002]；Grove 从几何观点出发，以正交群为工具研究二次型。作为参考并寻求进一步启发，也可参见 Eichler 极具影响力的著作 [Eic53]。

设 $F$ 是一个域。（目前，我们允许 $char F$ 任意。）

#defn("4.2.1")[二次型 $Q$ 是 $F$-向量空间 $V$ 上的映射 $Q: V arrow.r F$，满足：

(a) 对所有 $a in F$ 和 $x in V$，都有 $Q(a x) = a^2 Q(x)$；以及

(b) 映射 $T: V times V arrow.r F$ 定义为

$ T(x,y) = Q(x+y) - Q(x) - Q(y) $

是 $F$-双线性的。]

我们称二元组 $(V,Q)$ 为一个二次空间，并称 $T$ 为相伴的双线性型。

我们常常把二次空间 $(V,Q)$ 简写为 $V$。如果 $Q$ 是一个二次型，那么相伴的双线性型 $T$ 是对称的，即对所有 $x,y in V$ 都有 $T(x,y)=T(y,x)$；特别地，对所有 $x in V$ 都有 $T(x,x)=2Q(x)$，所以当 $char F ne 2$ 时，我们可以从对称双线性型恢复二次型。

在本节余下部分，设 $Q: V arrow.r F$ 是一个二次型，并令 $T$ 为其相伴的双线性型。

*4.2.2.* 假设 $dim_F V = n < infinity$。设 $e_1, ..., e_n$ 是 $V$ 的一个基，从而给出同构 $V tilde.eq F^n$。那么，$Q$ 可以写成

$ Q(x_1 e_1 + dots + x_n e_n) = sum_(i=1)^n Q(e_i) x_i^2 + sum_(i<j) T(e_i,e_j) x_i x_j in F[x_1, ..., x_n] $

即一个二次齐次多项式。

$Q$ 在基 $e_i$ 下的 Gram 矩阵是下列（对称）矩阵：

$ [T] := (T(e_i,e_j))_(i,j) in M_n(F) 。$

于是，对 $x,y in V tilde.eq F^n$（视为列向量），有

$ T(x,y) = x^t [T] y 。$

在基变换 $A in GL_n(F)$ 下，若 $e'_i = A e_i$，则基 $e'_i$ 下的 Gram 矩阵 $[T]'$ 满足

#eqn("4.2.3")[$[T]' = A^t [T] A$]

#defn("4.2.4")[从二次型 $Q: V arrow.r F$ 到二次型 $Q': V' arrow.r F$ 的相似是一个二元组 $(f,u)$，其中 $f: V tilde.eq V'$ 是一个 $F$-线性同构，且 $u in F^times$，满足对所有 $x in V$ 都有 $Q'(f(x)) = u Q(x)$，即满足交换图表

$ Q' dot f = u dot Q 。$

在相似 $(f,u)$ 中，标量 $u$ 称为该相似的相似因子。二次型的等距（或二次空间的同构）是相似因子 $u=1$ 的相似；在此情形下我们写作 $Q tilde.eq Q'$。]

#defn("4.2.6")[二次型 $Q$ 的一般正交群（或相似群）是 $Q$ 的自相似在复合运算下所成的群：

$ G O(Q)(F) := { (f,u) in Aut_F(V) times F^times : Q(f(x)) = u Q(x) " for all " x in V } ；$

$Q$ 的正交群是 $Q$ 的自等距所成的群，即

$ O(Q)(F) := { f in Aut_F(V) : Q(f(x)) = Q(x) " for all " x in V } 。$]

#rem("4.2.7")[相似允许目标 $F$ 作为一维 $F$-向量空间发生同构。当我们在 $RR$ 上的向量空间中使用通常的欧几里得范数型来度量长度时，等距的概念便由此而来：相似允许这些长度按同一比例缩放（例如相似三角形）。]

存在一个典范正合序列

#eqn("4.2.8")[$1 arrow.r O(Q)(F) arrow.r G O(Q)(F) arrow.r F^times$]

其中最后一个映射将 $(f,u)$ 送到 $u$；该序列表明，$O(Q)(F) subset.eq G O(Q)(F)$ 是由相似因子 $u=1$ 的自相似所组成的子群。

*4.2.9.* 回到 4.2.2，设 $dim_F V = n < infinity$ 且 $char F ne 2$。于是可以用如下矩阵语言相当具体地理解 $Q$ 的正交群。选取 $V$ 的一个基 $e_1, ..., e_n$，并令 $[T]$ 为 $Q$ 关于此基的 Gram 矩阵，从而对所有 $x in V tilde.eq F^n$ 有 $2Q(x) = x^t [T] x$。于是 $Aut_F(V) tilde.eq GL_n(F)$，且 $A in GL_n(F)$ 属于 $O(Q)$ 当且仅当

$ (A x)^t [T] (A x) = x^t (A^t [T] A) x = x^t [T] x $

对所有 $x in V$ 都成立，因此

#eqn("4.2.10")[$O(Q)(F) = { A in GL_n(F) : A^t [T] A = [T] }$]

并且

#eqn("4.2.11")[$G O(Q)(F) = { (A,u) in GL_n(F) times F^times : A^t [T] A = u[T] }$]

从现在开始，设 $Q: V arrow.r F$ 是一个二次型，并令 $T: V times V arrow.r F$ 为与 $Q$ 相伴的对称双线性型。

#defn("4.2.12")[设 $x,y in V$。如果 $T(x,y)=0$，就称 $x$（关于 $Q$）正交于 $y$。]

由于 $T$ 是对称的，对 $x,y in V$，$x$ 正交于 $y$ 当且仅当 $y$ 正交于 $x$，因此我们简单地说 $x,y$ 正交。若 $S subset.eq V$ 是一个子集，我们记

$ S^perp := { x in V : T(v,x)=0 " for all " v in S } $

表示 $V$ 中与 $S$（更确切地说，与 $S$ 的张成空间）正交的子空间。

*4.2.13.* 设 $B$ 是一个带有标准对合的 $F$-代数。那么，$nrd: B arrow.r F$ 是 $B$ 上的一个二次型。事实上，对所有 $a in F$ 和 $alpha in B$，都有 $nrd(a alpha) = a^2 nrd(alpha)$；而对 $alpha,beta in B$，映射 $T$ 定义为

$ T(alpha,beta) = (alpha+beta)(overline(alpha)+overline(beta)) - alpha overline(alpha) - beta overline(beta) = alpha overline(beta) + beta overline(alpha) = alpha overline(beta) + overline(alpha overline(beta)) = trd(alpha overline(beta)) $ (4.2.14)

是双线性的，并且

$ T(alpha,beta) = trd(alpha overline(beta)) = trd(alpha (trd(beta)-beta)) = trd(alpha) trd(beta) - trd(alpha beta) 。$ (4.2.15)

所以，$alpha, beta in B$ 关于 $op("nrd")$ 正交，当且仅当

$ op("trd")(alpha beta) = alpha beta + beta alpha = 0 $

当且仅当

$ op("trd")(alpha beta) = op("trd")(alpha) op("trd")(beta). $

因此，$1$ 与 $alpha in B$ 正交，当且仅当 $op("trd")(alpha) = 0$，也当且仅当 $alpha^2 = -op("nrd")(alpha)$。此外，将式 (4.2.14) 重新整理可得：

#eqn("4.2.16")[$alpha beta + beta alpha = op("trd")(beta) alpha + op("trd")(alpha) beta - T(alpha, beta).$]

特别地，若 $1, alpha, beta in B$ 在 $F$ 上线性无关，则根据式 (4.2.16)，它们两两正交当且仅当 $beta alpha = -alpha beta$。

由此可见，$B$ 中的乘法律在根本上由约化范数二次型所支配。

#defn("4.2.17")[设 $Q: V arrow.r F$ 是一个二次型。若存在 $x in V$ 使得 $Q(x) = a$，则称 $Q$ 表示元素 $a in F$。若一个二次型表示 $F$ 中的每个元素，则称它是万能的。]

#defn("4.2.18")[若二次型 $Q$（或二次空间 $V$）非平凡地表示 $0$（即存在 $x in V$ 且 $x ne 0$，使得 $Q(x) = 0$），则称它是迷向的；否则称 $Q$ 是非迷向的。]

#rem("4.2.19")[“迷向”这一术语至少早在 Eichler [Eic53, p. 3] 时就已出现，也可能可以追溯到 Witt。这个词可以表示“各个方向都具有相同性质”，因此这一用语的动机或许来自物理学：参数曲面 $z = f(x, y)$ 在 $bb(R)^3$ 中所对应的第二基本形式是一个二次型，并且（粗略地说）这个二次型定义了某一点处的曲率。从这个意义上说，若二次型为零，则曲率为零，各个方向看起来也就相同。]

*4.2.20.* 设 $Q': V' arrow.r F$ 是另一个二次型。定义正交直和

$ Q plus.square Q': V oplus V' arrow.r F backslash \
(Q plus.square Q')(x + x') = Q(x) + Q'(x') $

其中 $x in V$ 且 $x' in V'$；相应的双线性型 $T plus.square T'$ 满足

$ (T plus.square T')(x + x', y + y') = T(x, y) + T'(x', y') $

对所有 $x, y in V$ 及 $x', y' in V'$ 均成立。根据定义，在 $V, V' subset.eq V oplus V'$ 的自然嵌入下，我们有 $V' subset.eq V^perp$（以及 $V subset.eq (V')^perp$）。

*4.2.21.* 对于 $a in F$，记 $chevron.l a chevron.r$ 为 $F$ 上的二次型 $a x^2$。更一般地，对于 $a_1, dots, a_n in F$，记

$ chevron.l a_1 chevron.r plus.square dots plus.square chevron.l a_n chevron.r := chevron.l a_1, dots, a_n chevron.r $

表示 $F^n$ 上由 $Q(x_1, dots, x_n) = a_1 x_1^2 + dots + a_n x_n^2$ 定义的二次型。

为结束本节导论，我们陈述一个重要结果，它最初由 Witt 提出，描述了二次空间在等距意义下分解为正交直和的情形。

#thm("4.2.22")[设 $V tilde.eq V'$ 是等距的二次空间，并具有正交分解 $V tilde.eq W_1 plus.square W_2$ 和 $V' tilde.eq W'_1 plus.square W'_2$。
(a) 若 $W_1 tilde.eq W'_1$，则 $W_2 tilde.eq W'_2$。
(b) 若 $g: W_1 arrow.r W'_1$ 是等距映射，则存在等距映射 $f: V arrow.r V'$，使得 $f|_(W_1) = g$ 且 $f(W_2) = W'_2$。]

*证明.* 证明见习题 4.16。关于证明以及 Witt 消去（部分 (a)）与 Witt 延拓（部分 (b)）之间的等价性，参见 Lam [Lam2005, Proof of Theorem I.4.2, p. 14]、Scharlau [Scha85, Theorem 1.5.3] 或 O’Meara [O’Me73, Theorem 42:17]。 □

定理 4.2.22(a) 称为 Witt 消去，定理 4.2.22(b) 称为 Witt 延拓。

== 4.3　判别式与非退化性

本章余下部分中，我们假设 $char F ne 2$。（$char F = 2$ 的情形将在第 6.3 节讨论。）以下始终设 $Q: V arrow.r F$ 是一个二次型，且 $dim_F V = n < infinity$，其相应的对称双线性型为 $T$。

下面的结果（可用归纳法证明）是 Gram–Schmidt 正交化的标准应用（见习题 4.1）；若将二次型视为多项式，这一过程可以理解为反复配方。

#lem("4.3.1")[存在 $V$ 的一组基，使得 $Q tilde.eq chevron.l a_1, dots, a_n chevron.r$，其中 $a_i in F$。]

若二次型按引理 4.3.1 所述的一组基表示，则称其为规范化的（或对角的）。对于对角二次型 $Q$，相应的 Gram 矩阵 $[T]$ 是对角矩阵，其对角项为 $2a_1, dots, 2a_n$。

*4.3.2.* 二次型 $Q$ 的 Gram 矩阵行列式 $det([T])$ 依赖于 $V$ 的基的选择，但根据式 (4.2.3)，基变换矩阵 $A in op("GL")_n(F)$ 对 $[T]$ 的作用为 $A^t[T]A$，且
$det(A^t[T]A) = det(A)^2 det([T])$。
因此，我们得到一个与基的选择无关的良定义元素 $det(T) in F/F^(times 2)$。

#defn("4.3.3")[$Q$ 的判别式定义为
$ disc(Q) := 2^(-n) det(T) in F/F^(times 2). $
$Q$ 的带符号判别式定义为
$ s g n d i s c(Q) := (-1)^(n(n-1)/2) disc(Q) in F/F^(times 2). $]

当不致引起混淆时，我们会用 $F$ 中的一个代表元，简记判别式在 $F/F^(times 2)$ 中的等价类。

#rem("4.3.4")[额外因子 $2^(-n)$ 无害，因为 $char F ne 2$；它使我们能够自然地约去某些因子 $2$，无论维数为奇数还是偶数都如此——而在讨论 $char F = 2$ 的情形时，这一点将至关重要（见 6.3.1）。二次空间维数的奇偶之分并非随意：这一差别无处不在，甚至影响半单李代数的分类。]

#ex("4.3.5")[$a_i in F$ 时，我们有 $disc(chevron.l a_1, dots, a_n chevron.r) = a_1 cdot dots cdot a_n$。]

#defn("4.3.6")[若对所有 $x in V$ 且 $x ne 0$，由 $T_x(y) = T(x, y)$ 定义的线性泛函 $T_x: V arrow.r F$ 都非零，即存在 $y in V$ 使得 $T(x, y) ne 0$，则称双线性型 $T: V times V arrow.r F$ 是非退化的。若相应的双线性型 $T$ 非退化，则称 $Q$（或 $V$）是非退化的。]

*4.3.7.* 双线性型 $T$ 诱导出映射

$ V arrow.r op("Hom")(V, F) \
x mapsto (y mapsto T(x, y)) $

并且 $T$ 非退化，当且仅当此映射是单射（因而是同构），也当且仅当 $det(T) ne 0$。换言之，$Q$ 非退化，当且仅当 $disc(Q) ne 0$；因此，对角二次型 $chevron.l a_1, dots, a_n chevron.r$ 非退化，当且仅当所有 $a_i ne 0$。

#ex("4.3.8")[设 $B = (a, b | F)$ 是一个四元数代数。根据 3.2.9，关于基 $1, i, j, i j$，二次型 $op("nrd")$ 是规范化的。事实上，

$ op("nrd") tilde.eq chevron.l 1, -a, -b, a b chevron.r. $

我们有 $disc(op("nrd")) = (a b)^2 ne 0$，所以 $op("nrd")$ 是非退化的。]

若 $B$ 是具有标准对合的 $F$-代数，则约化范数在 $B$ 上定义了一个二次型；若 $op("nrd")$ 非退化，则称该标准对合是非退化的。

*4.3.9.* 通常可以通过分离出根基，将二次型 $Q$ 归结到非退化情形，如下所述。定义 $Q$ 的根基为

$ rad(Q) := V^perp = {x in V : T(x, y) = 0 " for all " y in V}. $

根基 $rad(Q) subset.eq V$ 是一个子空间；将 $rad(Q)$ 的一组基补充为 $V$ 的一组基后，我们就可以（非典范地）写成 $V = rad(Q) plus.square W$，这是正交直和，因为根基的定义即保证了这一点。在此分解下，$Q|_(rad(Q))$ 恒等于零，而 $Q|_W$ 是非退化的。

== 4.4　非退化标准对合

本节沿着定理 3.5.1，给出四元数代数（不仅限于除代数）的一个刻画。

#thm("4.4.1", title: [主定理])[设 $char F ne 2$，并设 $B$ 是一个 $F$-代数。那么，$B$ 具有非退化标准对合，当且仅当以下条件之一成立：

(i) $B = F$；
(ii) $B = K$ 是一个二次 $F$-代数，且 $K tilde.eq F times F$ 或 $K$ 是一个域；或者
(iii) $B$ 是一个 $F$ 上的四元数代数。]

主定理 4.4.1 的情形 (ii) 等价于要求 $K$ 是一个约化的二次 $F$-代数（即没有非零幂零元）。

#rem("4.4.2")[根据习题 3.15，存在具有标准对合且维数任意的 $F$-代数；因此，要求标准对合额外满足非退化性竟能得到如此简洁的结论，实在令人惊讶。]

*主定理 4.4.1 的证明.* 若 $B = F$，则标准对合是恒等映射，且 $op("nrd")$ 非退化。若 $dim_F K = 2$，则配方后可写为 $K tilde.eq F[x]/(x^2 - a)$；在基 $1, x$ 下，我们得到 $op("nrd") tilde.eq chevron.l 1, a chevron.r$。根据例 4.3.5，$op("nrd")$ 非退化，当且仅当 $a in F^times$，也即当且仅当 $K$ 是 $F$ 的二次域扩张，或 $K tilde.eq F times F$。

假设 $dim_F B > 2$。取 $1, i, j$ 作为 $B$ 关于二次型 $op("nrd")$ 的一组规范化基的一部分。于是 $T(1, i) = op("trd")(i) = 0$，因此 $i^2 = a in F^times$，因为 $op("nrd")$ 非退化。特别要注意，$i = -overline(i)$。同理，$j^2 = b in F^times$；由式 (4.2.16)，有 $op("trd")(i j) = i j + j i = 0$。又有 $T(1, i j) = op("trd")(i j) = 0$，且
$T(i j, i) = op("trd")(i(i j)) = -a op("trd")(j) = 0$，
同理 $T(i j, j) = 0$，故 $i j in {1, i, j}^perp$。若 $i j = 0$，则 $i(i j) = a j = 0$，从而 $j = 0$，矛盾。由于 $op("nrd")$ 非退化，集合 $1, i, j, i j$ 因此线性无关。

因此，由 $i, j$ 生成的 $B$ 的子代数 $A$ 满足 $A tilde.eq (a, b | F)$；若 $dim_F B = 4$，结论即得。于是设 $k in A^perp$；那么 $op("trd")(k) = 0$ 且 $k^2 = c in F^times$。因此 $k in B^times$，且 $k^(-1) = c^(-1)k$。由 4.2.13，因 $k = -overline(k)$，对任意 $alpha in A$ 都有 $k alpha = alpha k$。但于是

#eqn("4.4.3")[$k(i j) = (i j)k = j i k = j k i = k(j i).$]

然而 $k in B^times$，所以 $i j = j i = -i j$，这就产生矛盾。 □

主定理 4.4.1 有以下推论。

#cor("4.4.4")[设 $B$ 是一个特征不为 $2$ 的 $F$-代数。那么，$B$ 是四元数代数，当且仅当 $B$ 非交换且具有非退化标准对合。]

*证明.* 显然。 □

#cor("4.4.5")[设 $B$ 具有非退化标准对合，并假设 $K subset.eq B$ 是一个交换的 $F$-子代数，且标准对合在 $K$ 上的限制是非退化的。那么 $dim_F K le 2$。此外，若 $K ne F$，则 $B^times$ 中 $K^times$ 的中心化子是 $K^times$。]

*证明.* 第一个结论是显然的；第二个结论由考察中心化子生成的代数可得。□

#rem("4.4.6")[带对合的代数源于二次型，而本章的结果只是一个更一般理论的特例。更准确地说，有限维简单 $F$-代数（配备 $F$-线性对合）的同构类集合，与有限维 $F$-向量空间上非退化二次型的相似类集合之间存在自然双射。更一般地，对于在基域上作用非平凡的对合，则要考察厄米形式。因此，根据相应的二次型或厄米形式，中心单代数上的对合大致分为三类：正交型、辛型和酉型。相应地，可以通过相关形式的不变量对带对合的代数分类。这种联系是 Knus–Merkurjev–Rost–Tignol 的巨著 [KMRT98] 的主题。由此，二次型理论属于带对合的代数理论，而后者又是线性代数群理论的一部分；Weil [Weil60] 对此作了阐述。概览及更多参考文献见 Tignol 的综述 [Tig98]。]

== 4.5　特殊正交群

本节将在更一般的背景下重新考察 Hamilton 最初的动机（第 2.4 节），将四元数与二次型的正交群联系起来。我们继续采用以下基本假设：$char(F) ne 2$，且 $Q: V arrow.r F$ 是非退化二次型，满足 $dim_F V = n < infinity$。

#defn("4.5.1")[等距变换 $f in O(Q)(F)$ 称为特殊的（或正的），如果 $det(f) = 1$。$Q$ 的特殊正交群是由 $Q$ 的特殊等距变换组成的群：
$SO(Q)(F) := {f in O(Q)(F) : det(f) = 1}.$]

条件 $det(f) = 1$ 定义良好，不依赖于 $V$ 的 $F$-基的选择；选取 $V$ 的一组基，使得 $O(Q)(F) le GL_n(F)$ 后，有 $SO(Q)(F) = O(Q)(F) sect SL_n(F)$。

*4.5.2.* 设 $V = F^n$，且 $f in O(Q)$ 是 $Q$ 的一个自等距变换，在标准基下由 $A in GL_n(F)$ 表示。对式 (4.2.10) 两边取行列式，得到 $det(A)^2 = 1$，因此 $det(A) = plus.minus 1$。行列式映射是满射（见习题 4.15），故有正合列
$1 arrow.r SO(Q)(F) arrow.r^("det") O(Q)(F) arrow.r {plus.minus 1} arrow.r 1.$

若 $n$ 为奇数，则 $f$ 与 $-f$ 中必有一个是特殊的，因此该正合列分裂，并且
#eqn("4.5.3")[$O(Q)(F) tilde.eq {plus.minus 1} times SO(Q)(F).$]

*4.5.4.* 类似地，若 $(f,u) in G O(Q)(F)$，则由式 (4.2.11) 得到 $u^(-n) det(f)^2 = 1$。若 $n = 2m$ 为偶数，则 $u^(-m) det(f) = plus.minus 1$。我们定义 $Q$ 的一般特殊正交群（或特殊相似变换群）为
$G S O(Q)(F) := {(f,u) in G O(Q)(F) : u^(-m) det(f) = 1}.$

由此得到正合列
$1 arrow.r G S O(Q)(F) arrow.r G O(Q)(F) arrow.r {plus.minus 1} arrow.r 1.$

若 $n$ 为奇数，则我们别无选择，只能定义 $G S O(Q)(F) := G O(Q)(F)$。

#ex("4.5.5")[若 $V = RR^n$，且 $Q$ 是 $V$ 上通常的欧几里得范数，则
$O(Q)(RR) = O(n) = {A in GL_n(RR) : A A^t = 1}$
是保持长度（但不一定保持定向）的线性映射群，而 $SO(Q)(RR)$ 则是通常的 $V$ 的旋转群（保持定向）。类似地，$G S O(Q)(RR)$ 由保持定向的相似变换组成，它们保持定向，但允许作常数倍缩放。

特别地，若 $n = 2$，则 $O(2) := O(Q)(RR)$ 包含
$SO(2) := SO(Q)(RR) = {mat(cos(theta), sin(theta); -sin(theta), cos(theta)) : theta in RR} tilde.eq RR/(2 pi ZZ) tilde.eq S^1$
（圆群），且其指数为 $2$；任意一条过原点直线上的反射都代表 $SO(2) le O(2)$ 的一个非平凡陪集。]

*4.5.6.* 更一般地，我们可以如下定义 $O(Q)(F)$ 中的反射。对 $x in V$，若 $x$ 非迷向（即 $Q(x) ne 0$），则定义关于 $x$ 的反射为
$tau_x: V arrow.r V, quad tau_x(v) = v - frac(T(v,x), Q(x)) x.$

我们有 $tau_x(x) = x - 2x = -x$，并且
$Q(tau_x(v)) = Q(v) + Q(frac(-T(v,x), Q(x))x) + T(v, frac(-T(v,x), Q(x))x)$
$= Q(v) + frac(T(v,x)^2, Q(x)) - frac(T(v,x)^2, Q(x)) = Q(v),$
因此 $tau_x in O(Q)(F) setminus SO(Q)(F)$。

根据 Cartan 和 Dieudonné 的经典定理，正交群由反射生成。

#thm("4.5.7", title: [Cartan–Dieudonné 定理])[设 $(V,Q)$ 是一个维数为 $n$ 的非退化二次空间。则每个等距变换 $f in O(Q)(F)$ 都是至多 $n$ 个反射的乘积。]

*证明.* 见 Lam [Lam2005, §I.7]、O’Meara [O’Me73, §43B] 或 Scharlau [Scha85, 定理 1.5.4]。证明对 $n$ 归纳进行，并仔细记录关于非迷向向量的反射所产生的影响。□

由于反射的行列式为 $-1$，等距变换 $f$ 是特殊的（即 $f in SO(Q)(F)$），当且仅当它是偶数个反射的乘积。

*4.5.8.* 现在设 $B$ 是 $F$ 上的四元数代数，并回忆式 (3.3.5) 中的定义：
$B_0 := {v in B : op("trd")(v) = 0}.$

于是有左作用
#eqn("4.5.9")[$B^times times B_0 arrow.r B_0$ \ $alpha cdot v = alpha v alpha^(-1).$]

因为 $op("trd")(alpha v alpha^(-1)) = op("trd")(v) = 0$。此外，$B^times$ 通过关于二次型 $Q = op("nrd")|_(B_0): V arrow.r F$ 的等距变换作用于 $V$，因为对所有 $alpha in B$ 和 $v in V$，都有 $op("nrd")(alpha v alpha^(-1)) = op("nrd")(v)$。

#prop("4.5.10")[设 $B$ 是 $F$ 上的四元数代数。则作用 (4.5.9) 诱导出正合列
#eqn("4.5.11")[$1 arrow.r F^times arrow.r B^times arrow.r SO(op("nrd")|_(B_0))(F) arrow.r 1.$]

若进一步有 $op("nrd")(B^times) = F^(times 2)$，则
$1 arrow.r {plus.minus 1} arrow.r B^1 arrow.r SO(op("nrd")|_(B_0))(F) arrow.r 1,$
其中 $B^1 := {alpha in B : op("nrd")(alpha) = 1}$。]

*证明.* 令 $Q = op("nrd")|_(B_0)$。我们在 4.5.8 中看到，$B^times$ 的作用由等距变换给出，故其像落在 $O(Q)(F)$ 中。根据 Cartan–Dieudonné 定理（定理 4.5.7，习题 4.17 的较弱版本已足够），每个等距变换都是反射的乘积；由行列式可知，等距变换是特殊的，当且仅当它是偶数个反射的乘积。对 $x in V = B_0$ 且 $Q(x) = op("nrd")(x) ne 0$，关于 $x$ 的反射为
#eqn("4.5.12")[$tau_x(v) = v - frac(T(v,x), Q(x))x = v - frac(op("trd")(v x), op("nrd")(x))x$ \ $= v - (v x + x v)x^(-1) = -x v x^(-1) = x v x^(-1),$]
最后一个等号由 $x = -overline(x)$（因为 $x in B_0$）得到。因此，两个这样的反射的乘积具有 $v mapsto alpha v alpha^(-1)$ 的形式，其中 $alpha in B^times$。于是 $B^times$ 通过特殊等距变换作用，而且每个特殊等距变换都由此得到：映射 $B^times arrow.r O(Q)(F)$ 满射到 $SO(Q)(F)$。作用的核由所有满足对每个 $v in B_0$ 都有 $alpha v alpha^(-1) = v$ 的 $alpha in B^times$ 组成，即 $alpha in Z(B^times) = F^times$。

第二个结论由 $B^times = B^1 F^times$ 直接得到。□

#ex("4.5.13")[若 $B tilde.eq M_2(F)$，则 $op("nrd") = det$，因而 $det_0 tilde.eq chevron.l 1, -1, -1 chevron.r$，式 (4.5.11) 给出同构
$PGL_2(F) tilde.eq SO(chevron.l 1, -1, -1 chevron.r)(F).$]

#ex("4.5.14")[若 $F = RR$ 且 $B = HH$，则 $det(HH) = RR_(>0) = RR^(times 2)$，而第二个正合列就是 Hamilton 的结果（第 2.4 节）。]

最后，我们从三个变量转向四个变量。

*4.5.15.* 在习题 2.17 中，我们证明了存在正合列
$1 arrow.r {plus.minus 1} arrow.r HH^1 times HH^1 arrow.r SO(4) arrow.r 1,$
其中 $HH^1 times HH^1$ 在 $HH tilde.eq RR^4$ 上的作用为 $v mapsto alpha v beta^(-1) = alpha v overline(beta)$，其中 $alpha, beta in HH^1$。

更一般地，设 $B$ 是 $F$ 上的四元数代数。则 $B^times times B^times$ 在 $B$ 上有左作用：
#eqn("4.5.16")[$B^times times B^times times B arrow.r B$ \ $(alpha, beta) cdot v = alpha v beta^(-1).$]

这个作用由相似变换给出：若 $a = op("nrd")(alpha)$ 且 $b = op("nrd")(beta)$，则对所有 $v in V$，
$op("nrd")(alpha v beta^(-1)) = op("nrd")(alpha) op("nrd")(v) op("nrd")(beta^(-1)) = frac(a,b) op("nrd")(v),$
相似变换因子为 $u = a/b$。特别地，若 $op("nrd")(alpha) = op("nrd")(beta)$，则该作用由等距变换给出。

#prop("4.5.17")[沿用 4.5.15 的记号，左作用 (4.5.16) 诱导出正合列
#eqn("4.5.18")[$1 arrow.r F^times arrow.r B^times times B^times arrow.r G S O(op("nrd"))(F) arrow.r 1$ \ $a mapsto (a,a)$]

以及
$1 arrow.r F^times arrow.r {(alpha,beta) in B^times times B^times : op("nrd")(alpha) = op("nrd")(beta)} arrow.r SO(op("nrd"))(F) arrow.r 1.$

若进一步有 $op("nrd")(B^times) = F^(times 2)$，则正合列
$1 arrow.r {plus.minus 1} arrow.r B^1 times B^1 arrow.r SO(op("nrd"))(F) arrow.r 1$
成立。]

*证明.* 对第一个结论，我们先证明该作用的核是对角嵌入的 $F^times$。设对所有 $v in B$ 都有 $alpha v beta^(-1) = v$；取 $v = 1$ 得到 $beta = alpha$，继而得到对所有 $v in B$ 都有 $alpha v = v alpha$，因此 $alpha in Z(B) = F$。

接下来，映射 $B^times times B^times arrow.r G S O(op("nrd"))(F)$ 是满射。若 $f in G S O(op("nrd"))(F)$，则对所有 $x in B$ 都有 $op("nrd")(f(x)) = u op("nrd")(x)$，特别地 $u in op("nrd")(B^times)$。每个这样的相似变换因子都能取到，因为 $(alpha,1)$ 的相似变换因子为 $op("nrd")(alpha)$。因此，只需证明映射
${(alpha,beta) in B^times times B^times : op("nrd")(alpha) = op("nrd")(beta)} arrow.r SO(op("nrd"))(F)$
是满射。我们再次使用 Cartan–Dieudonné 定理；由与式 (4.5.12) 相同的计算可得，关于 $x in B^times$ 的反射为
$tau_x(v) = -x overline(v) x^(-1).$

两个关于 $x,y in B^times$ 的反射的乘积因而具有如下形式：
$v mapsto -y(-overline(x)^(-1) v x)y^(-1) = (y overline(x)^(-1))v(y x)^(-1) = alpha v beta^(-1).$

*其中* $alpha = y x^(-1)$ *且* $beta = overline(alpha)$，特别地，该作用是由特殊相似变换给出的。由此我们得到，式 (4.5.18) 和第二个正合列都是正合的。

最后一个结论仍由写出 $B^times = B^1 F^times$ 得到，并注意到其核为 $F^times sect B^1 = {plus.minus 1}$。□

*例 4.5.19.* 当 $B = M_2(F)$ 时，$nrd(B^times) = det(GL_2(F)) = F^times$，从而得到正合列
$1 arrow.r GL_1(F) arrow.r GL_2(F) times GL_2(F) arrow.r G S O(det)(F) arrow.r 1.$

== 习题

设 $F$ 是一个特征不为 $2$ 的域。

#exer("4.1")[▷ 给出一个算法性证明，证明每个有限维二次空间都有一个标准化基（引理 4.3.1）。]

#exer("4.2")[令 $F = bb(R)$，并令
$V = { (a_n)_n : a_n in bb(R) "对所有" n ge 0, "且" sum_(n=0)^infinity a_n^2 "收敛" }.$
证明 $V$ 是一个 $bb(R)$-向量空间，并且映射 $Q: V arrow.r bb(R)$，定义为 $Q((a_n)_n) = sum_(n=0)^infinity a_n^2$，是一个二次型，因此 $V$ 是一个无限维二次空间的例子。[这个例子可推广到希尔伯特空间的情形。]]

#exer("4.3")[设 $B$ 是 $F$ 上的四元数代数。定义 $N: B arrow.r F$ 和 $Delta: B arrow.r F$ 如下：
$N(alpha) = trd(alpha^2)$，且 $Delta(alpha) = trd(alpha)^2 - 4 nrd(alpha)$。
证明 $N$ 和 $Delta$ 是 $B$ 上的二次型，描述它们对应的双线性形式，并分别计算它们的标准化形式（及基）。]

#exer("4.4")[将习题 2.15 推广如下。设 $Q: V arrow.r F$ 是一个二次型，$dim_F V = n$，且 $gamma in O(Q)$。

(a) 若 $n$ 为奇数且 $det gamma = 1$，则 $gamma$ 有一个非零不动向量（因此在 $V$ 的某个一维子空间上限制为恒等变换）。

(b) 若 $n$ 为偶数且 $det gamma = -1$，则 $gamma$ 有特征值 $-1$ 和 $1$。]

#exer("4.5")[将习题 4.3 的一部分推广如下。设 $B$ 是一个带有标准对合的 $F$-代数。证明判别式形式
$Delta: B arrow.r F, quad Delta(alpha) = trd(alpha)^2 - 4 nrd(alpha)$
是一个二次型。]

#exer("4.6")[设 $Q: V arrow.r F$ 是一个二次型，$dim_F V < infinity$，对应的双线性形式为 $T$。映射
$V arrow.r Hom_F(V, F), quad x mapsto (y mapsto T(x, y))$
是 $F$-线性的。证明 $Q$ 非退化当且仅当这个映射是同构。]

#exer("4.7")[将作用 (4.5.9) 明确写出如下。设 $B = (a, b | F)$，且 $alpha = t + x i + y j + z i j$。

(a) 证明，在 $B_0$ 的 $F$-基 $beta = {i, j, k}$ 下，作用 $v mapsto alpha v alpha^(-1)$ 的矩阵为 $[alpha]$，其中 $nrd(alpha)[alpha]$ 等于
$mat(
t^2 - a x^2 + b y^2 - a b z^2, -2 a(t z + x y), -2(t y + a x z);
2 b(t z - x y), t^2 + a x^2 - b y^2 - a b z^2, 2(t x - b y z);
2 b(a x z - t y), 2 a(t x + b y z), t^2 + a x^2 + b y^2 + a b z^2
)$
且 $nrd(alpha) = t^2 - a x^2 - b y^2 + a b z^2$。

(b) 令 $Q = nrd|_(B_0)$，令 $T$ 为对应的双线性形式。证明基 $beta$ 下的格拉姆矩阵 $[T]$ 是对角矩阵，对角元为 $-2a, -2b, 2a b$。然后通过直接计算验证
$[alpha] in SO(Q)(F) = {A in SL_3(F) : A[T]A^t = [T]}$。]

#exer("4.8")[在本题中，我们证明链引理。设 $B := (a, b | F)$ 是一个四元数代数。

(a) 证明，若 $i'$ 与 $1, j$ 正交，则 $(i')^2 = a' in F^times$，且 $i', j$ 是 $B$ 的标准生成元，因此 $B tilde.eq (a', b | F)$。

(b) 设 $B' := (a', b' | F)$，并假设 $B$ 与 $B'$ 同构。证明存在 $c in F^times$，使得
$(a, b | F) tilde.eq (c, b | F) tilde.eq (c, b' | F) tilde.eq (a', b' | F)$。
[提示：令 $phi: B' arrow.r B$ 为这个同构，并取一个与 $1, j, phi(j')$ 正交的元素。]]

#exer("4.9")[在本题中，我们在二次型的背景下发展注 3.3.8 中提到的一些概念。设 $B$ 是一个有限维 $F$-代数（不一定是四元数代数），令 $Tr: B arrow.r F$ 为左代数迹（即由左乘给出的端同态的迹）。

(a) 证明映射 $B arrow.r F$，定义为 $x mapsto Tr(x^2)$，是 $B$ 上的一个二次型；这个形式称为（左）迹形式。

(b) 用 $A$ 和 $B$ 的迹形式计算 $A times B$ 和 $A tensor_F B$ 的迹形式。

(c) 证明，若 $K supset.eq F$ 是一个有限次数的不可分域扩张，则 $K$（作为 $F$-代数）的迹形式恒为零。另一方面，证明若 $K/F$ 是有限可分域扩张（且 $char F ne 2$），则迹形式非退化。

(d) 计算 $bb(Q)(sqrt(5))$ 和 $bb(Q)(alpha)$ 上的迹形式，其中 $alpha = 2 cos(2 pi/7)$，故 $alpha^3 + alpha^2 - 2 alpha - 1 = 0$。]

#exer("4.10")[▷ 设 $Q: V arrow.r F$ 和 $Q': V' arrow.r F$ 是 $F$ 上的二次型，且 $dim_F V = dim_F V' = n < infinity$，对应的双线性形式分别为 $T, T'$。假设存在一个相似变换 $Q tilde Q'$，相似因子为 $u in F^times$。证明
$det T' = u^n det T in F/F^(times 2)$。]

#exer("4.11")[设 $Q: V arrow.r F$ 是一个非退化二次型，且 $dim_F V = n < infinity$。

(a) 子空间 $W subset.eq V$ 称为全迷向的，如果 $Q|_W = 0$ 恒成立。$Q$ 的维特指标 $nu(Q)$ 是全迷向子空间的最大维数。证明若 $nu(Q) = m$，则 $2m le n$。

(b) 皮斯特形式是一个具有 $2^m$ 个变量的形式，归纳定义如下：$chevron.l chevron.r chevron.l a chevron.r chevron.r = chevron.l 1, -a chevron.r$，且
$chevron.l chevron.r chevron.l a_1, dots, a_(m-1), a_m chevron.r chevron.r
= chevron.l chevron.r chevron.l a_1, dots, a_(m-1) chevron.r chevron.r o p p l u s (-a_m) chevron.l chevron.r chevron.l a_1, dots, a_(m-1) chevron.r chevron.r$。
证明四元数代数 $(a, b | F)$ 上的约化范数 $nrd$ 是皮斯特形式 $chevron.l chevron.r chevron.l a, b chevron.r chevron.r$。

(c) 双曲平面是二次型 $H: F^2 arrow.r F$，其中 $H(x, y) = x y$。若 $Q tilde.eq H$，则称 $Q$ 为双曲平面。若 $Q tilde.eq H o p p l u s dots o p p l u s H$，其中 $H$ 是双曲平面，则称 $Q$ 为全双曲的。证明，若 $Q$ 是迷向的皮斯特形式，则 $Q$ 是全双曲的。

(d) 设 $Q$ 是一个维数 $n ge 4$ 的迷向皮斯特形式。设 $W subset V$ 是一个维数为 $n - 1$ 的子空间。证明 $Q|_W$ 是迷向的。[这给出了主定理 5.4.4 (iii) 蕴含 (iv) 的另一个证明。]]

#exer("4.12")[(a) 设 $B$ 是 $F$ 上的四元数代数。证明约化范数是 $B$ 上唯一的非零乘法二次型 $Q$，即对所有 $alpha, beta in B$，都有 $Q(alpha beta) = Q(alpha)Q(beta)$。

(b) 证明对一般的带标准对合的代数 $B$，(a) 不一定成立。[提示：考虑上三角矩阵。]]

#exer("4.13")[▷ 本题为具有代数几何背景（达到 Hartshorne [Har77, 第 1 章] 水平）的读者探讨一些几何概念。设 $Q$ 是 $V$ 上的非零二次型，且 $dim_F V = n$。$Q(x) = 0$ 的零点集定义了一个射影簇 $X subset.eq P(V) tilde.eq P^n$，其次数为 $2$，称为一个二次超曲面。证明二次型 $Q$ 非退化当且仅当射影簇 $X$ 是光滑的。[因此，非退化二次型也称为非奇异二次型。]]

#exer("4.14")[在本题中，我们从头推导例 4.5.13：把第 2.4 节关于旋转的结果转用于 $B = M_2(bb(R))$，但采用不同的“长度”度量。

令
$M_2(bb(R))_0 = {v in M_2(bb(R)) : tr(v) = 0} = {mat(x, y; z, -x) : x, y, z in bb(R)}$。

对 $v in M_2(bb(R))_0$，有 $det(v) = -x^2 - y z$。证明群
$M_2(bb(R))_1 = SL_2(bb(R)) = {alpha in M_2(bb(R)) : det(alpha) = 1}$
通过共轭（伴随表示）在线性地作用于 $M_2(bb(R))_0$，保持行列式不变，从而得到正合列
$1 arrow.r {plus.minus 1} arrow.r SL_2(bb(R)) arrow.r SO(det) arrow.r 1$。]

#exer("4.15")[▷ 设 $Q: V arrow.r F$ 是一个二次型，$V$ 是 $F$ 上有限维向量空间。证明 $SO(Q) le O(Q)$ 是指数为 $2$ 的（正规）子群。对于 $G S O(Q) le G O(Q)$，你能得出什么结论？]

#exer("4.16")[▷ 在本题中，我们证明定理 4.2.22。设 $Q: V arrow.r F$ 是一个二次型，$dim_F V < infinity$，对应的双线性形式为 $T$。

(a) 设 $v in V$ 是非迷向的。定义沿 $v$ 的反射为
$tau_v: V arrow.r V, quad tau_v(x) = x - frac(T(v, x), Q(v)) v$。
注意 $tau_v$ 是 $F$-线性的，然后证明 $tau_v in O(V)$ 且 $det tau_v = -1$。[提示：将 $v$ 扩充为 $V$ 的正交补的一组基。为什么称 $tau_v$ 为反射？]

(b) 若 $x, y in V$ 都是非迷向的，且 $Q(x) = Q(y)$，证明存在 $f in O(V)$ 使得 $f(x) = y$。[提示：沿 $v = x + y$ 或 $v = x - y$ 反射；这两个向量至少有一个是非迷向的。若 $v = x + y$，再在复合变换之后沿 $x$ 反射。]

(c) 设 $Q': V' arrow.r F$ 是另一个二次型，且 $f: V tilde.eq V'$ 是等距变换。对 $W subset.eq V$，证明 $f(W^perp) = f(W)^perp$。

(d) 证明定理 4.2.22(a)。[提示：归结到 $dim_F W_1 = dim_F W'_1 = 1$ 的情形；应用 (b) 和 (c)。]

(e) 证明定理 4.2.22(b)。[提示：比较等距变换 $V tilde.eq V'$ 与等距变换 $g$。]]

#exer("4.17")[▷ 证明卡当–迪厄多内定理（定理 4.5.7）的以下弱化版本：设 $(V, Q)$ 是一个非退化二次空间，且 $dim_F V = n$。证明每个等距变换 $f in O(Q)(F)$ 都是至多 $2n - 1$ 个反射的乘积。[提示：在习题 4.16(b) 的证明中，注意 $f$ 可以取为至多 $2$ 个反射的乘积，然后用归纳法完成证明。]]
