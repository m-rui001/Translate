#import "../style.typ": *


= 第5章　三元二次型与四元数代数

继续讨论二次型，本章将四元数代数与三元二次型联系起来。

== 5.1　▷约化范数作为二次型

设 $F$ 是特征不等于 $2$ 的域，且 $B = (a, b | F)$ 是 $F$ 上的四元数代数。我们在上一章（4.1.1）中看到，约化范数定义了一个二次型。但对标量总有 $op("nrd")(t) = t^2$（$t in F$），因此将该型限制在纯四元数空间上，仍保留相同的信息：
$
B_0 := {alpha in B : op("trd")(alpha) = 0}
$
其一组基为 $i, j, i j$。限制在 $B_0$ 上的二次型为
$
op("nrd")(xi + y j + z i j) = -a x^2 - b y^2 + a b z^2
$
其判别式为 $(-a)(-b)(a b) = (a b)^2$，故在 $F^times/(F^times)^2$ 中是平凡类。

现在我们可以尝试用这个二次型来分类 $F$ 上的四元数代数，直到同构为止。回顾前几章，对二次型之间的态射，可以考虑等距变换，即保持二次型不变的可逆基变换；也可以考虑相似变换，即允许将二次型乘以 $F$ 中一个非零元素。我们的主要结果如下（推论 5.2.6）。

#thm("5.1.1")[映射 $B mapsto op("nrd")|_(B_0)$ 诱导以下双射：

具有判别式 $1 in F^times/(F^times)^2$ 的三元二次型，按等距分类
$arrow.l.r$
$F$ 上的四元数代数，按同构分类。

等价地，非退化三元二次型按相似分类，与 $F$ 上的四元数代数按同构分类之间也存在双射。]

定理 5.1.1 中映射 $B mapsto op("nrd")|_(B_0)$ 的逆映射由偶克利福德代数定义（见第 5.3 节）。非退化三元二次型的相似类确定一个良定义的 $F$ 上平面二次曲线 $C subset.eq bb(P)^2$，因此 $F$ 上四元数代数的同构类与 $F$ 上二次曲线的同构类之间也存在双射。最后，记录定向后，可以将这个双射完全提升为范畴等价（定理 5.6.8）。

于是，$F$ 上四元数代数的分类问题被改写成了二次型的分类问题，而更细致的描述取决于域 $F$。沿着这一思路，我们可以先问关于四元数代数 $B$ 的最基本问题：它是否同构于矩阵环 $M_2(F)$？如果是，我们就说 $B$ 在 $F$ 上分裂。例如，$C$（或任意代数闭域）上的每个四元数代数都分裂；而四元数代数 $(a, b | R)$ 分裂，当且仅当 $a > 0$ 或 $b > 0$。

最终，我们将列出检验四元数代数 $B$ 是否分裂的六个等价条件（主定理 5.4.4）；结合定理 5.1.1，我们先提出以下命题。

#prop("5.1.2")[$B$ 分裂，当且仅当二次型 $op("nrd")|_(B_0)$ 非平凡地表示 $0$。]

在后面的章节中，我们将重新讨论这个分类问题，并逐步提高域 $F$ 的“算术复杂性”。

== 5.2　四元数代数的同构类

在第 2.4 节中，我们发现哈密顿四元数的单位元通过共轭作用于纯四元数 $H_0 cong R^3$，作用结果是旋转，并保持标准内积。本节中，我们将对一般四元数代数回到这一主题，并用三元二次型的等距类刻画四元数代数的同构类。

本章中，始终设 $F$ 是特征不等于 $2$ 的域，且 $B = (a, b | F)$ 是 $F$ 上的四元数代数。

#defn("5.2.1")[$alpha in B$ 称为标量，若 $alpha in F$；称为纯的，若 $op("trd")(alpha) = 0$。]

*5.2.2.* 回忆 (3.3.5)，$B$ 中纯元素（迹为 $0$）构成的 $F$-向量空间为 $B_0 = {1}^perp$。标准对合限制在 $B_0$ 上满足 $overline(alpha) = -alpha$（$alpha in B_0$），因此，等价地，$B_0$ 是 $overline(" ")$ 的 $-1$-特征子空间。我们有 $B_0 = F i oplus F j oplus F i j$，并且在这组基下
#eqn("5.2.3")[$op("nrd")|_(B_0) cong chevron.l -a, -b, a b chevron.r$]
因此 $disc(op("nrd")|_(B_0)) = (a b)^2 = 1 in F^times/(F^times)^2$（参见例 4.3.8）。

#prop("5.2.4")[设 $B, B'$ 是 $F$ 上的四元数代数。以下条件等价：

(i) $B cong B'$ 作为 $F$-代数同构；

(ii) $B cong (B')^"op"$ 作为 $F$-代数同构；

(iii) $B cong B'$ 作为二次空间等距；

(iv) $B_0 cong (B')_0$ 作为二次空间等距。

若 $f : B_0 arrow.r (B')_0$ 是等距变换，则 $f$ 唯一地延拓为以下二者之一：同构 $f : B arrow.r B'$，或 $F$-代数同构 $f : B arrow.r (B')^"op"$。]

*证明.* 我们沿用 Lam [Lam2005, Theorem III.2.5] 的证明。(i) $arrow.l.r$ (ii) 可由与标准对合 $overline(" ") : B' arrow.r (B')^"op"$ 作后合成得到。

(i) $arrow.r$ (iii) 是因为代数上的标准对合唯一，且约化范数由该标准对合确定；因此 $B$ 上的约化范数与 $B'$ 上的约化范数相对应。

(iii) $arrow.r$ (iv) 由 Witt 消去律（定理 4.2.22）得到；而 (iv) $arrow.r$ (iii) 显然成立，因为 $B = chevron.l 1 chevron.r oplus B_0$ 且 $B' = chevron.l 1 chevron.r oplus (B')_0$，所以将 $1$ 映到 $1$ 即可延拓该等距变换。（或者使用 Witt 延拓定理，即定理 4.2.22(b)。）

最后证明 (iv) $arrow.r$ (i)。设 $f : B_0 arrow.r (B')_0$ 是二次空间之间的等距变换。设 $B cong (a, b | F)$。由于 $f$ 是等距变换，
$
op("nrd")(f(i)) = op("nrd")(i) = -a
$
并且
$
op("nrd")(f(i)) = f(i) overline(f(i)) = -f(i)^2
$
所以 $f(i)^2 = a$。类似地，$f(j)^2 = b$。最后，由于 $i, j$ 正交（如主定理 4.4.1 的证明所示），有 $j i = -i j$；而 $f(i), f(j)$ 也正交，因此
$
f(j)f(i) = -f(i)f(j)
$

同样，由于 $i j$ 与 $i, j$ 正交，$f(i j)$ 也与 $f(i)$ 和 $f(j)$ 都正交，因此对某个 $u in F^times$，有 $f(i j) = u f(i)f(j)$。取约化范数得
$
op("nrd")(i j) = u^2 op("nrd")(i)op("nrd")(j)
$
故 $u^2 = 1$，从而 $u = plus.minus 1$。若 $u = 1$，则 $f(i j) = f(i)f(j)$，并且令 $f(1) = 1$ 后，$f$ 延拓为 $F$-代数同构 $B arrow.r B'$。否则 $u = -1$，且 $f(i j) = -f(i)f(j) = f(j)f(i)$；此时 $f$ 延拓为 $F$-代数反同构，等价地说，是 $F$-代数同构 $B arrow.r (B')^"op"$。再与标准对合作后合成，即得到 $F$-代数同构 $B arrow.r B'$。$quad □$

#thm("5.2.5", title: [主定理])[$F$ 是特征不等于 $2$ 的域。函子 $B mapsto op("nrd")|_(B_0)$ 给出以下范畴之间的等价：

以 $F$-代数同构和反同构为态射的 $F$ 上四元数代数；

以等距变换为态射、判别式为 $1 in F^times/(F^times)^2$ 的 $F$ 上三元二次型。]

*证明.* 由 5.2.2，赋值 $B mapsto op("nrd")|_(B_0)$ 给出从四元数代数到判别式为 $1$ 的非退化三元二次型的函子；由命题 5.2.4，该映射将同构和反同构分别映为等距变换，反之亦然。因此此函子是全忠实的。为了完成证明，我们说明该函子本质满。设 $V$ 是一个判别式为 $1 in F^times/(F^times)^2$ 的非退化三元二次空间。选取 $V$ 的一组标准化基，使得 $Q cong chevron.l -a, -b, c chevron.r$，其中 $a, b, c in F^times$。根据假设，$disc(Q) = a b c in F^(times 2)$，故对第三个基向量作相似变换后，可以设 $c = a b$。于是我们将 $V$ 对应到四元数代数 $(a, b | F)$ 的同构类。结论得证。$quad □$

#cor("5.2.6")[$B mapsto op("nrd")|_(B_0)$ 给出以下双射：

判别式为 $1 in F^times/(F^times)^2$ 的三元二次型的等距类，与 $F$ 上四元数代数的同构类之间存在双射；

非退化三元二次型的相似类，与 $F$ 上四元数代数的同构类之间存在双射。

该双射关于 $F$ 是函子性的。]

所谓关于 $F$ 函子性，是指这个双射与域扩张相容。具体而言，若 $F arrow.r K$ 是域包含，且 $B$ 是四元数代数，其对应的三元二次型为 $Q : B_0 arrow.r F$，那么四元数代数 $B_K = B otimes_F K$ 对应的三元二次型为 $Q_K : (B_K)_0 = B_0 otimes_F K arrow.r K$。

*证明.* 函子性归结为以下事实：对域包含 $F arrow.r K$，
$
(B_K)_0 = (B otimes_F K)_0 = B_0 otimes_F K
$
第一个双射直接由主定理 5.2.5 得出。限制到同构类后，我们不需要反同构，因为若存在反同构 $B arrow.r (B')^"op"$，与标准对合作后合成即可得到直接同构。

接下来，我们考察从等距类到相似类的自然映射，并证明它是满射。每个非退化三元二次型（或任意奇数维二次型）都相似于一个判别式平凡的唯一等距类：若 $Q = chevron.l a, b, c chevron.r$，其中 $a, b, c in F^times$，则 $disc(chevron.l a, b, c chevron.r) = a b c$，并且
$
a b c Q = chevron.l a^2b c, a b^2c, a b c^2 chevron.r cong chevron.l b c, a c, a b chevron.r
$
而 $disc(chevron.l b c, a c, a b chevron.r) = (a b c)^2 = 1 in F^times/(F^times)^2$。因此该映射是满射。

最后证明该映射是单射。设 $Q, Q'$ 是判别式为 $1$ 的二次型，因此 $det T, det T' in F^(times 2)$。设 $Q tilde Q'$，即对某个 $f : V arrow.r V'$ 和 $u in F^times$，有 $Q'(f(x)) = u Q(x)$；我们证明实际上 $Q cong Q'$，即二者等距。由习题 4.10，$det T' = u^3 det T$，并且 $u = c^2 in F^(times 2)$。因此
$
Q'(c^(-1)f(x)) = c^(-2)Q'(f(x)) = u^(-1)Q'(f(x)) = Q(x)
$
于是 $c^(-1)f : V arrow.r V'$ 就是所求的等距变换。$quad □$

#rem("5.2.7")[我们将在第 5.6 节通过将等距变换限制为保定向的等距变换，来细化主定理 5.2.5。]

== 5.3　克利福德代数

本节定义主定理 5.2.5 中映射 $B mapsto nrd|_(B_0) = Q$ 的一个函子性逆映射：这就是 $Q$ 的偶克利福德代数。克利福德代数在许多情境中都有用，因此我们在更一般的情形下定义它。粗略地说，二次型 $Q$ 的克利福德代数是由 $V$ 生成、并满足对所有 $x in V$ 都有 $x^2 = Q(x)$ 的代数；因此，克利福德代数上的乘法由二次型诱导。

设 $Q: V arrow.r F$ 是一个二次型，且 $dim_F V = n < infinity$；本节暂时不再假设 $F$ 的特征满足任何限制。

#prop("5.3.1")[存在一个 $F$-代数 $Cl_f Q$，满足以下性质：

(i) 存在一个 $F$-线性映射 $iota: V arrow.r Cl_f Q$，使得对所有 $x in V$，都有 $iota(x)^2 = Q(x)$；

(ii) $Cl_f Q$ 具有如下泛性质：若 $A$ 是一个 $F$-代数，且 $iota_A: V arrow.r A$ 是一个满足对所有 $x in V$ 都有 $iota_A(x)^2 = Q(x)$ 的映射，则存在唯一的 $F$-代数同态 $phi: Cl_f Q arrow.r A$，使下图交换：

$V arrow.r^(iota) Cl_f Q$
$V arrow.r_(iota_A) A quad Cl_f Q arrow.r_(phi) A$

有序对 $(Cl_f Q, iota)$ 在唯一同构意义下唯一。]

命题 5.3.1 中的代数 $Cl_f Q$ 称为 $Q$ 的克利福德代数。

*证明.* 令

#eqn("5.3.2")[$Tens(V) := sum_(d=0)^infinity V^(otimes d)$]

其中

$V^(otimes d) := V otimes cdots otimes V quad and quad V^(otimes 0) := F,$

所以

$Tens(V) = F plus V plus (V otimes V) plus dots.$

于是 $Tens(V)$ 上有由张量积给出的乘法：对于 $x in V^(otimes d)$ 和 $y in V^(otimes e)$，定义

$x cdot y = x otimes y in V^(otimes (d+e))$

（即连接张量，并在可能时作分配）。这样，$Tens(V)$ 具有 $F$-代数结构，称为 $V$ 的张量代数。令

#eqn("5.3.3")[$I(Q) = chevron.l x otimes x - Q(x) : x in V chevron.r subset.eq Tens(V)$]

这是由所有 $x in V$ 的元素 $x otimes x - Q(x)$ 生成的双边理想。令

#eqn("5.3.4")[$Cl_f Q = Tens(V)/I(Q).$]

由构造可知，代数 $Cl_f Q$ 满足性质 (i)。若 $iota_A: V arrow.r A$ 如性质 (ii) 所述，则映射 $iota(x) mapsto iota_A(x)$（$x in V$）唯一地延拓为一个 $F$-代数映射 $Tens(V) arrow.r A$；又因为对所有 $x in V$ 都有 $iota_A(x)^2 = Q(x)$，这个代数映射可经由 $phi: Cl_f Q arrow.r A$ 分解。由抽象论证（取 $A = Cl_f Q$），可知任何具有与 $Cl_f(Q)$ 相同性质的其他代数都与它唯一同构；也就是说，$Cl_f Q$ 在唯一同构意义下唯一。□

#ex("5.3.5")[若 $Q: F arrow.r F$ 是二次型 $Q(x) = a x^2$，其中 $a in F$，则 $Cl_f(F) tilde.eq F[x]/(x^2 - a)$（习题 5.6）。]

#ex("5.3.6")[在极端情形 $Q = 0$ 恒成立时，$Cl_f Q tilde.eq sum_(d=0)^infinity wedge^d V$，并可典范地识别为 $V$ 上的外代数。]

*5.3.7.* 设 $x, y in V$。则在 $Cl_f Q$ 中有

#eqn("5.3.8")[$(x + y) otimes (x + y) - x otimes x - y otimes y = Q(x + y) - Q(x) - Q(y)$]$ x otimes y + y otimes x = T(x,y).$

特别地，$x, y$ 正交当且仅当 $x otimes y = -y otimes x$。

*5.3.9.* 设 $e_1, dots, e_n$ 是 $V$ 的一个 $F$-基。由这些元素构成的有限张量是 $Tens(V)$ 的一个 $F$-基。在 $Cl_f Q$ 中，由 5.3.7 可知 $e_i otimes e_i = Q(e_i)$ 且 $e_j otimes e_i = T(e_i,e_j) - e_i otimes e_j$，所以 $Cl_f Q$ 的一个 $F$-生成集由 $e_(i_1) otimes cdots otimes e_(i_d)$ 给出，其中 $1 le i_1 < i_2 < cdots < i_d le n$（还包括由空张量积得到的 $1$）。因此

#eqn("5.3.10")[$dim_F Cl_f(Q) le sum_(d=0)^n binom(n,d) = 2^n.$]

通常将 $e_(i_1) otimes cdots otimes e_(i_d)$ 简写为 $e_(i_1) cdots e_(i_d)$。

#ex("5.3.11")[若 $Q tilde.eq chevron.l a_1, dots, a_n chevron.r$ 在基 $e_i$ 下为对角形式，则
$(e_(i_1) cdots e_(i_d))^2 = (-1)^(d(d-1)/2) a_(i_1) cdots a_(i_d)$.]

#ex("5.3.12")[设 $char F ne 2$，并令 $Q: F^2 arrow.r F$ 为二次型 $Q(x) = chevron.l a,b chevron.r$。根据 5.3.9 直接计算可得
#eqn("5.3.13")[$Cl_f Q = F plus F e_1 plus F e_2 plus F e_1e_2$]
其中乘法满足 $e_1^2 = a$、$e_2^2 = b$ 以及 $e_2e_1 = -e_1e_2$。也就是说，令 $i := e_1$、$j := e_2$，当 $a,b ne 0$ 时，我们识别出 $Cl_f Q tilde.eq frac((a,b),F)$。]

例 5.3.12 可推广如下。

#lem("5.3.14")[映射 $iota: V arrow.r Cl_f Q$ 是单射，且 $dim_F Cl_f(Q) = 2^n$。]

*证明.* 由引理 4.3.1，可为 $V$ 选取一个基 $e_1, dots, e_n$，使得 $Q tilde.eq chevron.l a_1, dots, a_n chevron.r$ 为对角形式。令 $A$ 为以符号 $z_(i_1) cdots z_(i_d)$（其中 $1 le i_1 < i_2 < cdots < i_d le n$）为基的 $F$-向量空间。仿照关系 (2.2.2) 的讨论，可直接验证 $A$ 上存在唯一的结合乘法，使得 $z_i^2 = a_i$ 且 $z_j z_i = -z_i z_j$。（或者，这也可以视为一个分次张量积；见习题 5.21。）定义映射 $iota_A: V arrow.r A$，令 $e_i mapsto z_i$。则

$iota_A(x)^2 = iota_A(sum_i x_i e_i)^2 = a_1 x_1^2 + dots + a_n x_n^2 = Q(x),$

所以根据 $Cl_f(Q)$ 的泛性质，存在唯一的 $F$-代数同态 $phi: Cl_f(Q) arrow.r A$，使得 $phi iota = iota_A$。由于元素 $z_(i_1) cdots z_(i_d)$ 在 $A$ 中 $F$-线性无关，它们在 $Cl_f Q$ 中的原像 $e_(i_1) cdots e_(i_d)$ 也线性无关。因此，5.3.9 给出的生成集实际上是一个基，且 $phi$ 是同构。□

不致引起混淆时，我们可以将 $V$ 与其在 $Cl_f Q$ 中的像 $iota(V)$ 等同。

*5.3.15.* 反转映射

#eqn("5.3.16")[$r e v: Cl_f Q arrow.r Cl_f Q$]
$ x_1 otimes cdots otimes x_r mapsto x_r otimes cdots otimes x_1$

在纯张量上如上定义，并延拓为 $F$-线性映射。它是良定义的，因为它将理想 $I(Q)$ 映到自身；因此它定义了 $Cl_f Q$ 上的一个对合，称为反转对合。

#lem("5.3.17")[对应关系 $Q mapsto Cl_f Q$ 诱导出一个忠实函子，其定义域为

$F$ 上的二次型范畴（态射为等距变换），

陪域为

带对合的有限维 $F$-代数范畴（态射为同构）。]

*证明.* 设 $Q': V' arrow.r F$ 是另一个二次型，且 $f: V arrow.r V'$ 是一个等距变换。则 $f$ 诱导出一个 $F$-代数映射 $Tens(V) arrow.r Tens(V')$，并且

$f(x otimes x - Q(x)) = f(x) otimes f(x) - Q(x) = f(x) otimes f(x) - Q'(f(x)),$

所以 $f$ 也诱导出一个 $F$-代数映射 $Cl_f Q arrow.r Cl_f(Q')$。对逆映射重复上述论证，并应用泛性质，可知这两个映射互为逆映射，因而定义了同构。这个函子是忠实的，因为 $V subset Cl_f Q$；所以若 $f: V arrow.r V'$ 在 $Cl_f Q$ 上诱导的映射是恒等映射，则它在 $V$ 上也为恒等映射，因此 $f$ 本身就是恒等映射。（这也可以用泛性质来表述：见习题 5.13。）□

*5.3.18.* 张量代数 $Tens(V)$ 按次数具有自然的 $Z_(ge 0)$-分次；根据构造 (5.3.4)，商代数 $Cl_f Q = Tens(V)/I(Q)$ 保留了一个 $Z/2Z$-分次：

$Cl_f Q = Cl_f^0 Q plus Cl_f^1 Q$

其中 $Cl_f^0 Q subset Cl_f Q$ 是由偶次数项构成的 $F$-子代数，而 $Cl_f^1 Q$ 是由奇次数项构成的 $Cl_f^0 Q$-双模。反转对合 5.3.15 保持 $Cl_f^0 Q$ 不变，因此它在 $Cl_f^0 Q$ 上诱导一个对合。

我们称 $Cl_f^0 Q$ 为 $Q$ 的偶克利福德代数，称 $Cl_f^1 Q$ 为 $Q$ 的奇克利福德双模。前者还可以直接构造如下：令

$Tens^0(V) := sum_(d=0)^infinity V^(otimes 2d)$

并令 $I^0(Q) := I(Q) sect Tens^0(V)$；那么 $Cl_f^0 Q tilde.eq Tens^0(V)/I^0(Q)$。

*5.3.19.* 参见 5.3.9，元素 $e_1e_2, dots, e_(n-1)e_n$ 生成 $Cl_f^0 Q$ 作为 $F$-代数；$Cl_f^0 Q$ 的一组基由 $e_(i_1) cdots e_(i_d)$（其中 $d$ 为偶数）构成，并包括空乘积 $1$。因此 $dim_F Cl_f^0(Q) = 2^(n-1)$。

#ex("5.3.20")[接着例 5.3.12，我们看到反转对合固定 $i,j$，并在 $Cl_f^0 Q$ 上作用为标准对合。因此，代数 $Cl_f Q$ 不仅仅是一个四元数代数，它还保留了一个 $Z/2Z$-分次。]

#lem("5.3.21")[对应关系 $Q mapsto Cl_f^0 Q$ 定义了一个函子，其定义域为

$F$ 上的二次型范畴（态射为相似变换），

陪域为

带对合的有限维 $F$-代数范畴（态射为同构）。]

*证明.* 设 $Q': V' arrow.r F$ 是另一个二次型，且 $(f,u)$ 是一个相似变换，其中 $f: V arrow.r V'$、$u in F^times$，并且对所有 $x in V$ 都有 $u Q(x) = Q'(f(x))$。我们修改引理 5.3.17 的证明：定义映射

$Tens^0(V) arrow.r Tens^0(V')$
$ x_1 otimes cdots otimes x_d mapsto (u^(-1))^(d/2) f(x_1) otimes cdots otimes f(x_d).$

在这个映射下，

$x otimes x - Q(x) mapsto u^(-1)(f(x) otimes f(x)) - Q(x) = u^(-1)(f(x) otimes f(x) - Q'(f(x)))$

所以 $I^0(Q)$ 映到 $I^0(Q')$，由此诱导的映射 $Cl_f^0 Q arrow.r Cl_f^0(Q')$ 是一个 $F$-代数同构。□

*5.3.22.* 注意，与克利福德函子不同，偶克利福德函子不一定忠实：例如，映射 $-1: F^2 arrow.r F^2$ 将 $e_1e_2 mapsto (-e_1)(-e_2) = e_1e_2$，因此它在 $Cl_f^0 Q$ 上作用为恒等映射。

现在我们来讨论一个重要的直接应用。

*5.3.23.* 设 $char F ne 2$，令 $Q(x) = chevron.l a, b, c chevron.r$ 为非退化三元二次型。则偶克利福德代数 $Cl_0 Q$ 由下式给出：

$Cl_0 Q = F plus F i plus F j plus F i j$

其中 $i = e_1 e_2$，$j = e_2 e_3$，并满足乘法关系

$i^2 = -a b, quad j^2 = -b c, quad i j + j i = 0$。

因此

$Cl_0 Q tilde.eq ((-a, -b c) | F)$

令 $k = e_3 e_1$，对另外两对生成元 $j,k$ 或 $k,i$ 作对称处理，得到

$Cl_0 Q tilde.eq ((-b c, -a c) | F) tilde.eq ((-a c, -a b) | F)$

反演对合是 $Cl_0 Q$ 上的标准对合。令 $B = Cl_0 Q$，则

$nrd|_(B_0) = chevron.l a b, b c, a c chevron.r tilde.eq chevron.l a b c^2, a^2 b c, a b^2 c chevron.r = a b c chevron.l a, b, c chevron.r$。

因此，如果 $disc Q(x) = a b c in F^(times 2)$，那么 $nrd|_(B_0)$ 与 $Q$ 等距。类似地，如果

$B = ((a, b) | F)$，

那么在主定理 5.2.5 中，我们关联到二次型

$Q = nrd|_(B_0) = chevron.l -a, -b, a b chevron.r$，

并且

$Cl_0 Q tilde.eq ((-a b, a b^2) | F) tilde.eq ((a, b) | F)$. #eqn("5.3.24")[$Cl_0 Q tilde.eq ((-a b, a b^2) | F) tilde.eq ((a, b) | F)$]

这给出了推论 5.2.6 中双射的另一种简洁证明。

#rem("5.3.25")[偶克利福德映射并不构成范畴等价，原因与 5.3.22 中相同；处理这一问题的一种方法是将等距限制为保持定向的等距：我们将在第 5.6 节中完成这一点。]

== 5.4　分裂

主定理 5.2.5 的要旨是：四元数代数分类问题取决于该域上三元二次型的理论（反之亦然）。现在我们追究这一要旨的第一个推论，并刻画四元数代数中的矩阵环。设 $char F ne 2$，但仍令 $Q: V arrow.r F$ 为满足 $dim_F V l t infinity$ 的二次型。

#defn("5.4.1")[双曲平面是指二次型 $H: F^2 arrow.r F$，其中
$H(x, y) = x y$。如果一个二次型与 $H$ 等距，则称其为双曲平面。]

双曲平面 $H$ 是普适的；其关联的双线性型在标准基下的 Gram 矩阵为

$mat(0, 1; 1, 0)$，

并且 $H$ 具有标准化形式 $H tilde.eq chevron.l 1, -1 chevron.r$。

#lem("5.4.2")[设 $Q$ 非退化。则 $Q$ 是迷向的，当且仅当存在等距分解
$Q tilde.eq H d i s j o op("int").sum Q'$
其中 $Q'$ 非退化，而 $H$ 是一个双曲平面。]

*证明.* 对于蕴含关系 $(arrow.l.r)$，两个基向量中的任意一个都是迷向向量。对于蕴含关系 $(arrow.r)$，取 $x in V$ 为迷向向量，即 $x ne 0$ 且满足 $Q(x) = 0$。由于 $Q$ 非退化，存在 $y in V$ 使得 $T(x, y) ne 0$；重新缩放 $y$，可设 $T(x, y) = 1$。若 $T(y, y) = 2 Q(y, y) ne 0$，则作替换
$y arrow.l y - (2 x)/(T(y, y))$，
便得到 $T(y, y) = 0$。因此，$Q$ 限制在 $F x + F y$ 上的二次型与 $H$ 等距，特别地，它是非退化的。于是令
$V' := (F x + F y)^(perp)$
且 $Q' := Q|_(V')$，便有
$V tilde.eq (F x + F y) d i s j o op("int").sum V'$
以及
$Q tilde.eq H d i s j o op("int").sum Q'$。 $square$

#lem("5.4.3")[设 $Q$ 非退化且 $a in F^times$。则下列条件等价：

(1) $Q$ 表示 $a$；

(2) 对某个非退化二次型 $Q'$，有
$Q tilde.eq chevron.l a chevron.r d i s j o op("int").sum Q'$；

(3) $chevron.l -a chevron.r d i s j o op("int").sum Q$ 是迷向的。]

*证明.* 对于 $(1) arrow.r (2)$，取 $Q' = Q|_W$，其中
$W = {v}^(perp) subset V$ 且 $Q(v) = a$。对于 $(2) arrow.r (3)$，注意到
$chevron.l -a chevron.r d i s j o op("int").sum Q tilde.eq chevron.l a, -a chevron.r d i s j o op("int").sum Q'$
是迷向的。对于 $(3) arrow.r (1)$，设
$(chevron.l -a chevron.r d i s j o op("int").sum Q)(v) = 0$，
于是对某个 $x in F$ 有 $Q(v) = a x^2$。若 $x = 0$，则 $Q$ 是迷向的，由引理 5.4.2，$Q$ 表示 $a$；若 $x ne 0$，则由齐次性
$Q(v / x) = a$，
故 $Q$ 再次表示 $a$。 $square$

现在我们来到一个主要结果。

#thm("5.4.4", title: [主定理])[设 $B = ((a, b) | F)$ 是 $F$ 上的四元数代数（其中 $char F ne 2$）。则下列条件等价：

(1) $B tilde.eq ((1, 1) | F) tilde.eq M_2(F)$；

(2) $B$ 不是除环；

(3) 二次型
$nrd tilde.eq chevron.l 1, -a, -b, a b chevron.r$
是迷向的；

(4) 二次型
$nrd|_(B_0) tilde.eq chevron.l -a, -b, a b chevron.r$
是迷向的；

(5) 二元型 $chevron.l a, b chevron.r$ 表示 $1$；

(6) $b in Nm_(K|F)(K^times)$，其中 $K = F[i]$；以及

(6') $b in Nm_(K|F)(K^times)$，其中 $K = F(sqrt(a))$。

条件 (6) 成立，当且仅当存在 $x, y in F$ 使得 $x^2 - a y^2 = b$；如果 $K$ 不是域，则 $K tilde.eq F times F$，且
$Nm_(K|F)(K^times) = F^times$。在条件 (6') 中，取 $F(sqrt(a))$ 为 $x^2 - a$ 在 $F$ 上的一个分裂域，因此当 $a in F^(times 2)$ 时它等于 $F$。（根据具体情形，其中一种表述可能比另一种更自然。）]

*证明.* 我们遵循 Lam [Lam2005, Theorem 2.7]。例 2.2.4 给出了 (1) 中的同构
$((1, 1) | F) tilde.eq M_2(F)$。(1) 蕴含 (2) 是显然的。(2) 与 (3) 的等价性来自以下事实：$alpha in B^times$ 当且仅当 $nrd(alpha) in F^times$（习题 3.5）。

现在证明 (3) 蕴含 (4)。取 $0 ne alpha in B$ 使得 $nrd(alpha) = 0$。若 $trd(alpha) = 0$，则结论已经成立。否则，$trd(alpha) ne 0$。令 $beta$ 与 $1, alpha$ 正交，从而 $trd(alpha beta) = 0$。不可能同时有 $alpha beta = 0$ 和
$alpha beta = (trd(alpha) - alpha) beta = 0$，
所以不妨设 $alpha beta ne 0$。但此时
$nrd(alpha beta) = nrd(alpha) nrd(beta) = 0$，
所需结论成立。

为了完成前四个条件之间的等价性，我们证明 (4) 蕴含 (1)。取 $beta in B_0$ 满足 $nrd(beta) = 0$。由于 $nrd|_(B_0)$ 非退化，存在 $0 ne alpha in B_0$ 使得
$trd(alpha beta) ne 0$。
因此，$nrd$ 在 $F alpha d i r e c t.sum F beta$ 上的限制是非退化且迷向的。由引理 5.4.2，$B_0$ 存在一组基，使得

$nrd|_(B_0) tilde.eq chevron.l 1, -1 chevron.r d i s j o op("int").sum chevron.l c chevron.r = chevron.l 1, -1, c chevron.r$；

但由 5.2.2，

$disc(nrd|_(B_0)) = -c in F^(times 2)$；

重新缩放后，不妨设 $c = -1$。于是由命题 5.2.4，有
$B tilde.eq ((1, 1) | F)$。

现在证明 (4) 蕴含 (5)。对于 $alpha in B_0$，

$nrd(alpha) = nrd(x i + y j + z i j) = -a x^2 - b y^2 + a b z^2$

如 5.2.2 所示。设 $nrd(alpha) = 0$。若 $z = 0$，则二元型 $chevron.l a, b chevron.r$ 是迷向的，因此由引理 5.4.2 它是一个双曲平面，从而表示 $1$。若 $z ne 0$，则

$a (y / (a z))^2 + b (x / (b z))^2 = 1$。

接下来证明 (5) 蕴含 (6)。若 $a in F^(times 2)$，则 $K tilde.eq F times F$，并且
$Nm_(K|F)(K^times) = F^times$，故 $b in Nm_(K|F)(K^times)$。
若 $a in.not F^(times 2)$，给定
$a x^2 + b y^2 = 1$，
必有 $y ne 0$，于是

$-a ((1 - x sqrt(a))/y) = Nm_(K|F)((1 - x sqrt(a))/y) = b$。

在 (6) 与 (6') 的等价性中，当 $a in.not F^(times 2)$ 时，两个陈述相同；当 $a in F^(times 2)$ 时，二者都自动成立。

最后证明 (6) 蕴含 (3)。若
$b = x^2 - a y^2 in Nm_(K|F)(K^times)$，
则
$alpha = x + y i + j ne 0$
满足
$nrd(alpha) = x^2 - a y^2 - b = 0$。 $square$

我们给出主定理 5.4.4 中等价条件的名称。

#defn("5.4.5")[若 $B tilde.eq M_2(F)$，则称 $F$ 上的四元数代数 $B$ 是分裂的。包含 $F$ 的域 $K$ 称为 $B$ 的分裂域，如果
$B tensor_F K$
是分裂的。]

#ex("5.4.6")[四元数代数分裂域的基本例子是：$CC$ 将实哈密顿四元数 $HH$ 分裂，即如式 (2.4.1) 所示，
$HH tensor_R CC tilde.eq M_2(CC)$。]

#lem("5.4.7")[设 $K supset F$ 是域的二次扩张。则 $K$ 是 $B$ 的分裂域，当且仅当存在一个单射的 $F$-代数同态
$K arrow.r B$。]

*证明.* 首先，设 $iota: K arrow.r B$。不妨设
$K = F(sqrt(d))$，其中 $d in F^times$。令
$mu = iota(sqrt(d))$，
于是 $mu^2 = d$。则
$1 tensor sqrt(d) - mu tensor 1$
是 $B tensor_F K$ 中的零因子，因为

$(1 tensor sqrt(d) - mu tensor 1)(1 tensor sqrt(d) + mu tensor 1) = 1 tensor d - d tensor 1 = 0$。

由主定理 5.4.4，我们得到
$B tensor_F K tilde.eq M_2(K)$。

接下来证明逆命题。如果 $B tilde.eq M_2(F)$，那么任意二次域 $K$ 都嵌入 $B$ 中（取一个有理标准形的矩阵即可），并且对任意 $K$ 都有
$B tensor_F K tilde.eq M_2(K)$。
因此由主定理 5.4.4，我们可以设 $B$ 是一个除环。令
$K = F(sqrt(d))$。我们有
$B tensor_F K tilde.eq M_2(K)$
当且仅当
$chevron.l -a, -b, a b chevron.r$
在 $K$ 上迷向，也就是说，存在
$x, y, z, u, v, w in F$
使得

$-a (x + u sqrt(d))^2 - b (y + v sqrt(d))^2 + a b (z + w sqrt(d))^2 = 0$. #eqn("5.4.8")[$-a (x + u sqrt(d))^2 - b (y + v sqrt(d))^2 + a b (z + w sqrt(d))^2 = 0$]

令
$alpha = x i + y j + z i j$
以及
$beta = u i + v j + w i j$。
则 $trd(alpha) = trd(beta) = 0$。展开式 (5.4.8)（习题 5.14）表明 $alpha$ 与 $beta$ 正交，故
$trd(alpha beta) = 0$，
并且
$nrd(alpha) + d nrd(beta) = 0$。
由于 $B$ 是除环，若 $nrd(beta) = c = 0$，则 $beta = 0$，从而 $nrd(alpha) = 0$，且 $alpha = 0$，矛盾。因此
$nrd(beta) ne 0$，并且元素
$gamma = alpha beta^(-1) = c^(-1) alpha beta in B$
满足
$nrd(gamma) = -d$
以及
$trd(gamma) = c^(-1) trd(alpha beta) = 0$，
所以 $gamma^2 = d$，如所需。 $square$

#ex("5.4.9")[若
$B = ((a, b) | F)$，
则或者 $a in F^(times 2)$ 且
$B tilde.eq ((1, b) | F) tilde.eq M_2(F)$
是分裂的，或者 $a in.not F^(times 2)$ 且
$K = F(sqrt(a))$ 分裂 $B$。]

#ex("5.4.10")[设 $p$ 为奇素数，且 $a$ 是模 $p$ 的二次非剩余。我们断言
$((a, p) | QQ)$
是 $QQ$ 上的除四元数代数。由主定理 5.4.4，只需证明二次型
$chevron.l 1, -a, -p, a p chevron.r$
是非迷向的。设
$t^2 - a x^2 = p(y^2 - a z^2)$，
其中 $t, x, y, z in QQ$ 不全为零。该方程是齐次的，因此可乘以一个公分母，并设
$t, x, y, z in ZZ$ 且
$gcd(t, x, y, z) = 1$。
模 $p$ 化简得到
$t^2 equiv a x^2 (mod p)$；由于 $a$ 是二次非剩余，必有
$t equiv x equiv 0 (mod p)$。
代回原方程并约去一个 $p$ 因子，得到
$y^2 equiv a z^2 equiv 0 (mod p)$，
再次得到
$y equiv z equiv 0 (mod p)$，矛盾。]

== 5.5　二次曲线与嵌入

根据主定理 5.2.5，我们需要考察二次型 $nrd|_(B_0)$ 的零点轨迹，且只考虑倍数关系；这为观察前述结果提供了一种几何方法。

#defn("5.5.1")[域 $F$ 上的二次曲线 $C subset P^2$ 是一条次数为 $2$ 的非奇异射影平面曲线。域 $F$ 上二次曲线 $C,C'$ 之间的同构，是指一个元素
$f in PGL_3(F) = Aut(P^2)(F)$，
它诱导出曲线的同构
$f: C arrow.r C'$。]

如果我们将

$P(B_0) := (B_0 setminus {0}) / F^times tilde.eq P^2(F)$

认作 $F$ 上射影平面的（点的）集合，那么二次型
$Q = nrd|_(B_0)$
的零点轨迹 $C = V(Q)$ 就定义了一个定义在 $F$ 上的二次曲线：若取 $i,j,i j$ 为 $B_0$ 的基，则二次曲线 $C$ 由下列方程的零点定义：

$Q(x, y, z) = nrd(x i + y j + z i j) = -a x^2 - b y^2 + a b z^2 = 0$。

这里，二次型的非退化性等价于关联平面曲线的非奇异性（习题 4.13）。

下面的推论于是只是对主定理 5.2.5 的重新表述。

#cor("5.5.2")[映射 $B mapsto C = V(op("nrd")|_(B_0))$ 给出以下双射：
$ "F 上的四元数代数"/"同构" quad arrow.l.r quad "F 上的二次曲线"/"同构" $
并且该双射关于 $F$ 是函子的。]

主定理 5.4.4 也推广到这一情形。

#thm("5.5.3")[以下命题等价：

(i) $B tilde.eq "M"_2(F)$；

(vii) 与 $B$ 关联的二次曲线 $C$ 具有一个 $F$-有理点。]

由引理 5.4.7，二次扩张域 $K$ 嵌入 $B$ 当且仅当三元二次型 $op("nrd")|_(B_0)$ 在 $K$ 上表示 $0$。我们也可以用 $op("nrd")|_(B_0)$ 所表示的值来重新表述这一点。

#lem("5.5.4")[设 $K$ 是 $F$ 的判别式为 $d$ 的二次扩张。那么 $K$ 嵌入 $B$ 当且仅当 $op("nrd")|_(B_0)$ 在 $F$ 上表示 $-d$。]

*证明.* 写作 $K = F(sqrt(d))$。则 $K$ 嵌入 $B$ 当且仅当存在 $alpha in B$ 使得 $alpha^2 = d$；这又当且仅当存在 $alpha in B$，满足 $op("trd")(alpha) = 0$ 且 $op("nrd")(alpha) = -d$，结论得证。$square$

#rem("5.5.5")[两个 $F$ 上的二次曲线作为平面曲线同构，当且仅当它们的函数域同构（习题 5.23）。]

== 5.6　定向

最后，我们说明，特殊等距（如例 4.5.5 中的特殊等距）定义所依据的定向概念，可以通过记录一位额外信息，更一般地推广到两个不同二次空间之间的等距，从而细化主定理 5.2.5。我们遵循 Knus–Murkurjev–Rost–Tignol [KMRT98, Theorem 15.2]。仍假设 $op("char")(F) ne 2$。

设 $Q: V arrow.r F$ 是一个二次空间，且 $dim_F V = n$ 为奇数。

#lem("5.6.1")[设 $Q$ 的带符号判别式为 $s g n d i s c Q = d in F^times "/" F^(times 2)$。令 $A := Clf Q$ 为 $Q$ 的克利福德代数，并令 $K = Z(A)$ 为 $A$ 的中心。则
$K tilde.eq F[x]/(x^2 - d)$。]

带符号判别式使表述更加简单；同样也可以使用通常的判别式，并记录符号。

*证明.* 我们只处理 $n = 3$ 的情形。不妨设 $V tilde.eq F^3$，其标准基为 $e_1,e_2,e_3$，并且 $Q tilde.eq chevron.l a, b, c chevron.r$ 为对角型，其中 $s g n d i s c(Q) = -a b c = d$。当 $i ne j$ 时，我们有关系 $e_i e_j = -e_j e_i$；对于 $i = 1,2,3$，由 $e_i$ 共轭在 $e_j$ 和 $e_i e_j$ 上分别作用为 $-1$（其中 $j ne i$）。这蕴含
$Z(A) subset.eq F + F e_1 e_2 e_3$。

令 $delta := e_1 e_2 e_3 = e_2 e_3 e_1 = e_3 e_1 e_2$；于是对 $i = 1,2,3$ 有 $delta e_i = e_i delta$，因此 $Z(A) = F[delta]$。我们计算
#eqn("5.6.2")[$delta^2 = (e_1 e_2 e_3)(e_1 e_2 e_3) = e_1^2(e_2 e_3)(e_2 e_3) = -a b c = s g n d i s c(Q) = d$]
因此 $K tilde.eq F[x]/(x^2-d)$。

一般情形见习题 5.19：给定 $V$ 的一组基 $e_1, dots, e_n$，中心由 $delta = e_1 dots e_n$ 在 $F$ 上生成。$square$

从现在起，假设 $s g n d i s c(Q) = d = 1$。

#defn("5.6.3")[$Q$ 的一个定向，是指选择 $zeta in Z(Clf Q)setminus F$，使得 $zeta^2 = 1$。]

*5.6.4.* 由引理 5.6.1，$Q$ 恰好有两个定向 $zeta$，它们相差一个符号：在同构 $Z(Clf Q) tilde.eq F times F$ 下，两个定向分别为 $(-1,1)$ 和 $(1,-1)$。更内蕴地，给定一个定向 $zeta$，我们有一个投影 $K arrow.r K/(zeta - 1) tilde.eq F$；反过来，给定一个投影 $pi: K arrow.r F$，存在唯一的定向 $zeta$ 使得 $pi(zeta) = 1$（另一个定向由 $F$-线性映射到 $-1$）。

#defn("5.6.5")[设 $zeta,zeta'$ 分别是 $Q,Q'$ 上的定向。等距 $f: V arrow.r V'$ 称为关于 $zeta,zeta'$ 定向的，如果诱导映射
$overline(f): Z(Clf Q) arrow.r Z(Clf Q')$
满足 $overline(f)(zeta) = zeta'$。]

*5.6.6.* 当 $V tilde.eq F^n$（仍令 $n$ 为奇数）时，定向等距与特殊等距（定义 4.5.1）相同，理由如下。令 $A = Clf Q$。设 $e_1, dots, e_n$ 是如引理 5.6.1 证明中所取的适配基，并令 $delta = e_1 dots e_n$。于是 $Z(A)$ 由 $delta$ 生成，且 $delta^2 = 1$。若 $f in O(Q)(F)$，则
$overline(f)(delta) = (det f)delta$，
所以当且仅当 $det(f) = 1$ 时，$zeta = plus.minus delta$ 被保持，而这与所选定向无关。

因此，我们通过选择一个定向并令
$SO(Q)(F) := { f in O(Q)(F) : f " 是定向的" }$
来定义二次空间的定向正交群，即特殊正交群；所得群与定向的选择无关，并且恢复了定义 4.5.1 中的同一群。

*5.6.7.* 设 $B = (a,b | F)$ 是 $F$ 上的一个四元数代数。在前几节中，我们取
$op("nrd")|_(B_0): B_0 arrow.r F$
作为判别式为 $1$ 的非退化三元二次空间。由于我们现在使用带符号判别式，改取
$-op("nrd")|_(B_0): B_0 arrow.r F$，
其带符号判别式为 $1$；由于对于 $alpha in B_0$ 有
$alpha^2 = -op("nrd")(alpha)$，
这个映射可以漂亮地描述为平方映射。

我们断言 $B_0$ 具有一个典范定向。我们有包含映射 $iota: B_0 arrow.r B$，对所有 $x in B_0$ 都有 $iota(x)^2 = -op("nrd")(x)$。由克利福德代数的泛性质，得到一个 $F$-代数同态
$phi: Clf(B_0) arrow.r B$。
容易看出 $phi$ 是满射，因此它诱导一个 $F$-代数映射
$pi: Z(Clf(B_0)) arrow.r Z(B) = F$
（习题 2.8）。由 5.6.4，这定义了唯一的定向 $zeta_B = zeta$，使得 $zeta - 1 in ker(pi)$。

具体地，令 $i,j,k$ 为 $B$ 的标准基，其中 $k = i j$。则 $op("nrd")(k) = a b$，且 $i,j,k$ 是 $B_0$ 的一组基。令
$zeta = i j k^(-1) = -i j k/(a b) in Z(Clf(B_0))$。于是
$delta^2 = -a b(-a b)/(a b)^2 = 1$，
如式 (5.6.2) 所示。将其在 $B$ 中展开，得到 $phi(zeta) = 1 in B$，所以 $zeta$ 就是上一段中的同一定向。

下面的定理细化了主定理 5.2.5。

#thm("5.6.8")[设 $F$ 是一个满足 $op("char")(F) ne 2$ 的域。则函子
$ (Q,zeta) mapsto Clf_0 Q $
和
$ (-op("nrd")|_(B_0),zeta_B) arrow B $
在以下两个范畴之间给出一个等价：

带符号判别式为 $1 in F^times "/" F^(times 2)$ 的 $F$ 上定向三元二次型，其态射为定向等距；

以及态射为 $F$-代数同构的 $F$ 上四元数代数。]

*证明.* 设 $B$ 是一个四元数代数。如 5.6.7 中所述，包含映射 $iota: B_0 arrow.r B$ 给出一个 $F$-代数同态
$Clf(-op("nrd")|_(B_0)) arrow.r B$，
它限制为一个典范的 $F$-代数同态
$Clf_0(-op("nrd")|_(B_0)) arrow.r B$。
事实上，在坐标中，这个映射就是式 (5.3.24) 中的同构：选取 $B = (a,b | F)$ 的标准基 $i,j,k$，并令 $e_1 = i,e_2 = j,e_3 = k$，则有
$Clf_0(-op("nrd")|_(B_0)) = Clf_0(chevron.l a,b,-a b chevron.r) = (-a b,a b^2 | F)$，
其标准生成元为 $i' := e_1 e_2 = i j$ 和 $j' := e_2 e_3 = j k$。

我们定义同构
$(-a b,a b^2 | F) arrow.r (a,b | F)$，
其中 $i',j'$ 分别映到 $i j,j k$。因此，典范同构
$Clf_0(-op("nrd")|_(B_0)) tilde.eq B$
在这两个复合函子与恒等函子之间给出一个自然同构，从而得到范畴等价。

反过来，设 $(Q,zeta)$ 是一个定向三元二次空间，令 $B = Clf_0 Q$，并考虑 $(-op("nrd")|_(B_0),zeta_B)$。我们定义这两个空间之间的一个自然定向等距。我们有自然包含 $V arrow.r Clf Q$，并定义线性映射
$ m_zeta: V arrow.r B, quad v mapsto v zeta; $
由于 $v,zeta in Clf_1 Q$，故 $v zeta in Clf_0 Q = B$。

现在证明 $m_zeta$ 诱导出一个定向等距
$overline(m)_zeta: V arrow.r B_0$。为此，取 $V tilde.eq F^3$，并选择一组正交基 $e_1,e_2,e_3$，使得 $Q tilde.eq chevron.l a,b,c chevron.r$ 且 $-a b c = 1$。如 5.3.23 中所述，我们识别
$B tilde.eq (-a b,-b c | F)$，其中 $i = e_1e_2$，$j = e_2e_3$；令 $k = i j = -b e_3e_1$，于是
$k^2 = b^2(-a c) = b$。

则 $zeta = epsilon e_1e_2e_3$，其中 $epsilon = plus.minus 1$，并且
#eqn("5.6.9")[$epsilon m_zeta(e_1) = e_1(e_1e_2e_3) = a e_2e_3 = a j \
epsilon m_zeta(e_2) = e_2(e_1e_2e_3) = -b e_1e_3 = -k \
epsilon m_zeta(e_3) = e_3(e_1e_2e_3) = c i$]
因此特别有 $m_zeta(V) subset.eq B_0$。这个映射是一个等距，因为
#eqn("5.6.10")[$-op("nrd")(m_zeta(v)) = -op("nrd")(v zeta) = (v zeta)^2 = v^2 = -op("nrd")(v)$]
这里使用了 $zeta^2 = 1$ 且 $zeta$ 在中心中。

最后，该映射是定向的：
$ m_zeta(zeta) = m_zeta(epsilon e_1e_2e_3)
 = epsilon(e_1zeta)(e_2zeta)(e_3zeta)
 = epsilon(epsilon a j)(-epsilon k)(epsilon c i)
 = (-a c)(i j k)
 = (-a b c)i j k^(-1)
 = i j k^(-1)
 = zeta_B. $

这个自然定向等距在这些复合函子与恒等函子之间给出一个自然变换，命题得证。$square$

#rem("5.6.11")[定理 5.6.8 可以看作 Dynkin 图 $A_1 tilde.eq B_1$（由单个节点 $b u l l e t$ 构成）同构的一种体现，它对应于李代数 $s l_2 tilde.eq s o_3$ 的同构。这只是（有限多个）例外同构中的一个——其他同构同样美妙，并且具有深刻的含义；我们鼓励读者阅读 Knus–Merkurjev–Rost–Tignol 所著的“圣经”[KMRT98, §15]。]

我们记录如下重要推论。

#cor("5.6.12")[$Aut(B) tilde.eq B^times "/" F^times$。]

*证明.* 我们取定理 5.6.8 两侧范畴等价下对象的稳定子；若 $B$ 对应于 $Q$，则得到
$Aut(B) tilde.eq SO(Q)(F)$。
但由命题 4.5.10，有同构
$B^times "/" F^times tilde.eq SO(Q)(F)$，
结论得证。$square$

#rem("5.6.13")[我们将在第 7.7 节的斯科伦–诺特定理中回到推论 5.6.12，将其推广到嵌入单代数的情形。]

最后，我们把定向等距的概念推广到相似。

*5.6.14.* 设 $zeta,zeta'$ 分别是二次空间 $V,V'$ 上的定向，并设
$dim V = dim V' = n = 2m$ 为偶数。则从 $V$ 到 $V'$ 的相似 $(f,u)$ 诱导一个 $F$-线性映射
$u^(-m) wedge^n f: wedge^n(V) arrow.r wedge^n(V')$，
如果映射 $u^(-m) wedge^n f$ 保持定向，我们就称 $(f,u)$ 是定向的。定义
$G S O(Q)(F) := { (f,u) in G O(Q)(F) : (f,u) " 是定向的" }$，
便恢复了 4.5.4 中的同一群。如果 $n$ 为奇数，我们约定每个相似都是定向的，并令
$G S O(Q)(F) := G O(Q)(F)$。

== 习题

以下各题中，设 $F$ 为特征不等于 $2$ 的域。

#exer("5.1")[设 $B$、$B'$ 是 $F$ 上的四元数代数。证明：若二次型 $op("nrd")_B$ 与 $op("nrd")_(B')$ 相似，则它们等距。]

#exer("5.2")[考虑 Macfarlane 的双曲四元数 $H_"Mac"$（见式 (1.2.1)）。
(a) 证明 $H_"Mac"$ 是 $bb(R)$ 上二次型 $chevron.l 1,1,1 chevron.r$ 的克利福德代数。
(b) 证明 $H_"Mac"$ 作为 $bb(C)=bb(R)(sqrt(-1))$ 上的代数，同构于三元二次型 $-sqrt(-1) chevron.l 1,1,1 chevron.r$ 的偶克利福德代数。]

#exer("5.3")[直接证明主定理 5.4.4 的蕴含 (vi) $arrow.r$ (v)。]

#exer("5.4")[利用主定理 5.4.4(vi)，再给出一个证明：当 $q$ 为奇数时，有限域 $F=bb(F)_q$ 上不存在除四元数代数 $B$。]

#exer("5.5")[
(a) 证明对所有奇素数 $p$，二次型 $Q(x,y,z)=x^2+y^2+z^2$ 在 $bb(F)_p$ 上是迷向的。由此推出 $(-1,-1 divides bb(F)_p) tilde.eq op("Mat")_2(bb(F)_p)$。[提示：计数平方数与非平方数。]

(b) 更一般地，证明奇数阶有限域 $bb(F)_q$ 上的每个三元二次型都是迷向的。[提示：归结为寻找方程 $y^2=f(x)$ 的解，其中 $f$ 是二次多项式。]利用主定理 5.4.4(iv)，再给出一个证明：$bb(F)_q$ 上不存在除四元数代数 $B$。

(c) 证明在奇数阶有限域 $bb(F)_q$ 上，存在唯一一个各向异性的二元二次型等距类。]

#exer("5.6")[设 $Q: F arrow.r F$ 是二次型 $Q(x)=a x^2$，其中 $a in F$。证明
$Cl^f(F) tilde.eq F[x]/(x^2-a)$.]

#exer("5.7")[证明 $(-1,26 divides bb(Q))=1$，即 $(-1,26 divides bb(Q)) tilde.eq op("Mat")_2(bb(Q))$。]

#exer("5.8")[设 $p$ 为素数。证明 $(-1,p divides bb(Q)) tilde.eq op("Mat")_2(bb(Q))$ 当且仅当 $p=2$ 或 $p equiv 1 (mod 4)$。]

#exer("5.9")[证明
$(-2,-3 divides bb(Q)) tilde.eq (-1,-1 divides bb(Q))$，
但
$(-2,-5 divides bb(Q)) n e u i v (-1,-1 divides bb(Q))$。]

#exer("5.10")[
设 $B=(a,b divides F)$ 是 $F$ 上的四元数代数。如下给出主定理 5.4.4 中蕴含 (iv) $arrow.r$ (i) 的一个构造性（算法）证明。设 $epsilon=xi+y j+z i j in B$ 满足
$nrd(epsilon)=-a x^2-b y^2+a b z^2=-epsilon^2=0$。

(a) 证明存在 $k in {i,j,i j}$ 使得 $trd(epsilon k)=s ne 0$。

(b) 令 $t:=trd(k)$、$n:=nrd(k)$，并令 $epsilon':=s^(-1)epsilon$。设
$i':=epsilon'k-(k+t)epsilon'$
以及
$j':=k+(-t k+n+1)epsilon'$。
证明 $i'$、$j'$ 生成 $B$ 作为 $F$-代数，且 $(i')^2=(j')^2=1$、$j'i'=-i'j'$。由此推出 $B tilde.eq op("Mat")_2(F)$。

(c) 证明 $I:=F epsilon'+F k epsilon'$ 是 $B$ 的左理想，且 $dim_F I=2$；并说明 (b) 可由左乘映射 $B arrow.r op("End")_F(I) tilde.eq op("Mat")_2(F)$ 得出。]

#exer("5.11")[
设 $B$ 是 $F$ 上的四元数代数。令 $Q$ 为 $B$ 上的约化范数，并为明确起见，取 $e_0=1$、$e_1=i$、$e_2=j$、$e_3=k$ 作为 $Q$ 的定义域的一组基。

(a) 令 $C_0=Cl_0^f(Q)$ 为约化范数 $Q$ 的偶克利福德代数。证明 $Z(C_0) tilde.eq F times F$。[提示：$Z(C_0)$ 由 $e_0e_1e_2e_3$ 生成。]

(b) 证明 $C_0 tilde.eq B times B^op (tilde.eq B times B)$，这里的同构是 $F$-代数同构。

(c) 证明：若 $B'$ 是一个四元数代数，则 $B$ 与 $B'$ 作为 $F$-代数同构，当且仅当约化范数 $Q$ 与 $Q'$ 作为二次空间相似。]

#exer("5.12")[设 $Q: V arrow.r F$ 是非退化二次型。证明克利福德代数上的反转映射 $Cl_0^f(Q) arrow.r Cl_0^f(Q)$ 对所有纯张量 $x=e_1e_2 dots e_d$ 都满足 $x overline(x) in F$；但它在 $Cl^f(Q)$ 上定义标准对合，当且仅当 $V={0}$；在 $Cl_0^f(Q)$ 上定义标准对合，当且仅当 $dim_F V le 3$。]

#exer("5.13")[利用克利福德代数的泛性质，给出引理 5.3.17 的另一证明。]

#exer("5.14")[▷ 展开式 (5.4.8)，并由此证明：若 $alpha=xi+y j+z i j$ 且 $beta=u i+v j+w i j$，则 $trd(alpha beta)=0$（所以 $alpha$ 与 $beta$ 正交），并且 $nrd(alpha)+d nrd(beta)=0$。]

#exer("5.15")[证明希尔伯特符号是伽罗瓦等变的，具体而言，对所有域自同构 $sigma in Aut(F)$ 及所有 $a,b in F^times$，都有
$(sigma(a),sigma(b))_F=(a,b)_F$。]

#exer("5.16")[设 $a,b,b' in F^times$。证明存在一个 $F$-线性同构
$phi:(a,b divides F) arrow.r (a,b' divides F)$，且 $phi(i)=i'$，当且仅当 $b/b' in Nm_(K|F)(K^times)$，其中 $K=F(sqrt(a))$。[更一般的情形见推论 7.7.6。]]

#exer("5.17")[设 $a in bb(Q)^times setminus bb(Q)^(times 2)$。证明对于 $b in bb(Q)^times$，圆锥曲线 $x^2-a y^2=b z^2$ 有无穷多个不同的同构类。]

#exer("5.18")[设 $K=F(a,b)$，其中 $a,b$ 是代数独立的超越元素。证明泛四元数代数 $(a,b divides K)$ 是除代数。[提示：证明相应的三元二次型是各向异性的。]]

#exer("5.19")[▷ 对一般奇数 $n$，如下证明引理 5.6.1。

(a) 对子集 $I={i_1, dots, i_r} subset.eq {1, dots, n}$，令 $e_I=e_(i_1) dots e_(i_r)$，其中 $i_1<dots<i_r$。证明对任意子集 $I,J subset.eq {1, dots, n}$，都有
$e_I e_J=e_J e_I (-1)^(|I| dot |J|-|I c a p J|)$。

(b) 证明
$Z(Cl^f(Q))=F[delta] tilde.eq F[x]/(x^2-d)$，
其中 $delta=e_1e_2 dots e_n$，且 $d=sgn disc(Q)$。[提示：考察基，并取满足 $|J|=2$、$|I c a p J|=1$ 的情形。]]

#exer("5.20")[
设 $Q:V arrow.r F$ 是二次型。证明偶克利福德代数 $Cl_0^f(Q)$ 连同映射 $iota:V otimes V arrow.r Cl_0^f(Q)$ 满足以下泛性质：若 $A$ 是一个 $F$-代数，且 $iota_A:V otimes V arrow.r A$ 是一个 $F$-线性映射，满足

(i) 对所有 $x in V$，$iota_A(x otimes x)=Q(x)$；

(ii) 对所有 $x,y,z in V$，$iota_A(x otimes y)iota_A(y otimes z)=Q(y)iota_A(x otimes z)$；

则存在唯一的 $F$-代数同态 $phi:Cl_0^f(Q) arrow.r A$，使下图交换：
$V otimes V arrow.r^iota Cl_0^f(Q)$，且 $V otimes V arrow.r^(iota_A) A$、$Cl_0^f(Q) arrow.r^phi A$。

由此推出，$(Cl_0^f(Q),iota)$ 在唯一同构意义下唯一。]

#exer("5.21")[
本题讨论分次张量积，并以此给出引理 5.3.14 的另一种验证。

设 $A=A_0 d i r e c t.sum A_1$、$B=B_0 d i r e c t.sum B_1$ 是有限维 $F$-代数，且都赋有 $bb(Z)/2bb(Z)$-分次。定义分次张量积 $A otimes B$ 为通常的 $F$-向量空间张量积，但在简单张量上按下式定义乘法：
$(a otimes b) dot (a' otimes b')=(-1)^(deg(a') deg(b))(a a' otimes bb')$。

(a) 证明 $A otimes B$ 是一个 $F$-代数，且维数为 $(dim_F A)(dim_F B)$。

(b) 设 $Q_1:V_1 arrow.r F$、$Q_2:V_2 arrow.r F$，并令 $Q:=Q_1 b o x p l u s Q_2$ 为二次空间 $V:=V_1 b o x p l u s V_2$ 上的正交直和。证明存在一个典范的克利福德代数同构
$Cl^f(Q) tilde.eq Cl^f(Q_1) otimes Cl^f(Q_2)$。

(c) 注意 (b) 给出了引理 5.3.14 的另一种证明。]

#exer("5.22")[
设 $i=1,2$，并令 $Q_i:V_i arrow.r F$ 是二次型。

(a) 证明存在一个典范的 $F$-代数同构
$Cl_0^f(Q_1 b o x p l u s Q_2) arrow.r (Cl_0^f(Q_1) otimes_"gr" Cl_0^f(Q_2)) oplus (Cl_1^f(Q_1) otimes Cl_1^f(Q_2))$，
其中 $Cl_1^f(Q_1) otimes Cl_1^f(Q_2)$ 的乘法由完整克利福德代数 $Cl^f(Q_1)$ 与 $Cl^f(Q_2)$ 中的乘法诱导。

(b) 证明存在一个 $Cl_0^f(Q_1 b o x p l u s Q_2)$-双模同构
$Cl_1^f(Q_1 b o x p l u s Q_2) arrow.r (Cl_0^f(Q_1) otimes_"gr" Cl_1^f(Q_2)) oplus (Cl_1^f(Q_1) otimes Cl_0^f(Q_2))$，
其双模结构由完整克利福德代数中的乘法诱导。]

#exer("5.23")[本题假设读者熟悉代数曲线。证明两个 $F$ 上的圆锥曲线同构（作为射影平面曲线），当且仅当它们的函数域同构。[提示：圆锥曲线是反典范嵌入的——$cal(O)_(bb(P)^2)(-1)$ 在圆锥曲线上的限制是典范层——因此，函数域之间的同构会诱导圆锥曲线之间的线性同构。]]
