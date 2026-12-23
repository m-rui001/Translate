#import "../style.typ": *


= 第41章　勃兰特矩阵

本章我们重新考察四元数理想的类：按照理想的类来组织给定范数的理想，由此得到模形式。

== 41.1　勃兰特矩阵、邻居与模形式

设 $B$ 是 $bb(Q)$ 上的四元数代数。本书的一个主要主题是研究四元数理想的类，这一研究始于第17章。当 $B$ 不定时，我们看到（定理 17.8.3；第28章对此作了广泛讨论）强逼近定理适用：借助约化范数，通常可以得出类集是平凡的结论。

剩下的情形是 $B$ 定定的。借助数论几何（见第17.5节），我们发现一个序的理想类数有限，并且由约化范数较小的理想生成。（在第25章研究 ζ 函数时，我们得到了质量公式；随后在第30.8节研究二次嵌入时，我们得到了类数公式。）现在我们进一步研究这个问题：按照类来计数给定范数的右理想，可以发现一种精妙的算术与组合结构。

本节先作介绍和概述（在 $bb(Q)$ 上进行）。设 $O subset B$ 是一个序。令 $Cls(O)$ 为 $O$ 的右类集，其中记录了 $B$ 中可逆右 $O$-理想的同构类。令 $h := \#Cls(O)$ 为 $O$ 的（右）类数，并令 $I_1, dots, I_h subset B$ 表示 $Cls(O)$ 中各个不同的类。

令 $n in bb(Z)_(ge 1)$。我们定义一个元素在 $bb(Z)$ 中且条目为非负整数的 $h times h$ 矩阵 $T(n) in M_h(bb(Z))$，称为 $n$-勃兰特矩阵，定义如下：
#eqn("41.1.1")[$T(n)_(i j) := c a r d({J subset I_j : "nrd"(J) = n "nrd"(I_j) " and " [J] = [I_i]}) backslash = c a r d({J subset I_j : [I_j : J] = n^2 " and " [J] = [I_i]}).$]

这里有意让 $T(n)$ 的记号与第40.5节定义的海克算子重名（继续读下去就会明白原因！）。勃兰特矩阵 $T(n)$ 依赖于 $O$，但为简洁起见，我们不把这一依赖写进记号中。在勃兰特矩阵 $T(n)$ 的第 $j$ 列中，我们考察 $I_j$ 中指标为 $n^2$ 的子理想，并在第 $i j$ 个条目中按照它们所属的类 $[I_i]$ 计数。当 $n = p$ 为素数且 $p n o t i n N = "disc"(O)$ 时，这样的理想恰有 $p + 1$ 个，因此 $T(p)$ 每一列的条目之和都等于 $p + 1$。

#ex("41.1.2")[继续例 17.6.3。我们有判别式为 $23$ 的四元数代数 $B = (-1, -23)_(bb(Q))$，以及一个具有三个理想类 $[I_1], [I_2], [I_3]$ 的极大序 $O$。在式 (17.6.5) 中，我们找到了 $I_1 = O$ 中的三个理想：其中两个属于类 $[I_2]$，第三个是主理想，属于类 $[I_1]$。因此，矩阵的第一列为 $(1, 2, 0)^t$。进一步计算可得
$ T(2) = mat(1, 1, 0; 2, 1, 3; 0, 1, 0). $

类似地，我们算得
$ T(3) = mat(0, 1, 3; 2, 3, 0; 2, 0, 1), quad T(101) = mat(30, 28, 24; 56, 54, 60; 16, 20, 18). $]

*41.1.3.* 还有第二种定义勃兰特矩阵的方法，它在计算上更有效，利用的是二次型的表示数。令 $q_i = "nrd"(I_i)$，令 $O_i = O_L(I_i)$，并令 $w_i = \#O_i^times / {±1} < infinity$。那么
$ T(n)_(i j) = frac(1, 2w_i) c a r d({alpha in I_j I_i^(-1) : "nrd"(alpha) q_i / q_j = n}). $

事实上，$alpha I_i = J subset I_j$ 且 $"nrd"(J) = n "nrd"(I_j)$，当且仅当 $alpha in I_j I_i^(-1) = (I_j : I_i)_L$ 且 $"nrd"(alpha) q_i = n q_j$；并且 $alpha$ 在右乘 $mu in O_i^times$ 的意义下确定。现在
#eqn("41.1.4")[$Q_(i j) : I_j I_i^(-1) arrow.r bb(Z) backslash Q_(i j)(alpha) = "nrd"(alpha) frac(q_i, q_j)$]
是一个正定二次型，因此只需枚举格点！

#ex("41.1.5")[回到我们的例子，有
$ T(n)_(i i) = frac(1, 2w_i) c a r d({gamma in O_i : "nrd"(gamma) = n}). $
当 $i = 1$ 时，$w_1 = 2$。令 $gamma = t + x alpha + y beta + z alpha beta$，其中 $t, x, y, z in bb(Z)$。根据式 (17.6.6)，
$ "nrd"(gamma) = t^2 + t y + x^2 + x z + 6y^2 + 6z^2, $
所以 $T(p)_(11)$ 计数的是这个正定四元二次型表示 $n$ 的表示数的一半。]

理解勃兰特矩阵还有第三种方式，这种方式直观且具有组合性。

#defn("41.1.6")[设 $I, J subset O$ 是可逆右 $O$-理想。若 $J subset I$ 且 $n "nrd"(I) = "nrd"(J)$，则称 $J$ 是 $I$ 的一个 $n$-邻居。

$n$-勃兰特图是一个有向图，其顶点为 $Cls(O)$；对于每个 $n$-邻居 $J subset I_i$，都有一条从 $[I_i]$ 指向 $[J]$ 的有向边。]

这里并没有额外的新内容，只是换一种解释：$n$-勃兰特矩阵就是 $n$-勃兰特图的邻接矩阵。

#ex("41.1.7")[再一次回到我们的例子，得到如图 41.1.8 所示的 $2$-勃兰特图。]

#fig("41.1.8")[判别式为 $23$ 的 $2$-勃兰特图]

*41.1.9.* 当 $n = p$ 为素数时，$p$-勃兰特图还有另一种理解方式。考虑这样一个有向图：顶点是约化范数为 $p$ 的幂的可逆右 $O$-理想；若 $J$ 是 $I$ 的一个 $p$-邻居，就从 $I$ 向 $J$ 画一条有向边。若 $p n o t i n N$，则这个图是一棵 $(p + 1)$-正则有向树，也就是说，从每个顶点出发都有 $p + 1$ 条有向边。属于同一理想类的关系在这个图上诱导出一个等价关系，而商图就是 $p$-勃兰特图。

把矩阵 $T(n)$ 看作某个空间上的算子会很有帮助，因此我们定义勃兰特模 $M_2(O)$：它是以 $Cls(O)$ 为基的 $bb(C)$-向量空间，并赋予其右侧的勃兰特矩阵 $T(n)$（其中 $n in bb(Z)_(ge 0)$）作用。

勃兰特矩阵有两个重要性质。首先，它们彼此交换：根据四元数版本的孙子定理（中国剩余定理），若 $gcd(m, n) = 1$，则
#eqn("41.1.10")[$T(m)T(n) = T(n)T(m).$]

非正式地说，当 $m,n$ 互素时，取 $m$-邻居与取 $n$-邻居这两个过程可以交换。其次，对于 $M_2(O)$ 上如下配对，它们是自伴的：
$ chevron.l [I_i], [I_j] chevron.r = cases(frac(1, w_i) & "若 " i = j, 0 & "否则"). $

自伴性的证明包含在等式 $w_i T(n)_(i j) = w_j T(n)_(j i)$ 中；这个等式来自标准对合所诱导的一个双射。

因此，矩阵 $T(n)$ 是半单的（可对角化），且 $M_2(O)$ 有一组同时由这些矩阵的特征向量构成的基，我们称之为特征基。行向量 $e = (1, 1, dots, 1)$ 总是一个特征向量（由列和可知）；当 $p n o t i n N$ 时，其特征值为 $a_p(e) = p + 1$。

#ex("41.1.11")[我们来验证例 17.6.3 中的 $T(2)T(3) = T(3)T(2)$。并且 $w_1, w_2, w_3 = 2, 1, 3$，于是可以验证
$ mat(2, 0, 0; 0, 1, 0; 0, 0, 3) T(2) = mat(2, 2, 0; 2, 1, 3; 0, 3, 0) $
是对称矩阵。$T(2)$ 的特征多项式为 $(x - 3)(x^2 + x - 1)$，而 $T(3)$ 的特征多项式为 $(x - 4)(x^2 - 5)$。我们得到特征基 $e = (1, 1, 1)$ 和 $f_± = (4, ±sqrt(5) - 3, ∓3sqrt(5) + 3)$，并观察到所需的正交性：
$ chevron.l e, f_± chevron.r = frac(1, 2) dot 4 + (±sqrt(5) - 3) + frac(1, 3)(∓3sqrt(5) + 3) = 0. $]

到这里，希望读者已经相信，勃兰特矩阵能够体现序 $O$ 中有趣的算术信息，而且计算起来并不困难。

现在来谈模形式：从理解勃兰特矩阵的第二种方式可知，我们应当考虑由式 (41.1.4) 中定义的二次型 $Q_(i j)$ 的表示数所构成的生成级数。仿照第40.4节，我们定义二次型 $Q_(i j)$ 的 theta 级数
$ Theta_(i j)(q) := sum_(n=0)^infinity T(n)_(i j) q^n = frac(1, 2w_i) sum_(gamma in I_j I_i^(-1)) q^(Q_(i j)(gamma)) in bb(Z)[ [q] ]. $

令 $q := e^(2 pi i z)$，其中 $z in bb(H)$。根据定理 40.4.4（它是泊松求和的推论），函数 $Theta_(i j)(z) : bb(H) arrow.r bb(C)$ 是某个明确的 $op("SL")_2(bb(Z))$ 同余子群上权为 $2$ 的模形式。例如，若 $O$ 是约化判别式为 $N$ 的艾希勒序，则 $theta_(i j)(q) in M_2(Gamma_0(N))$（平凡特征）。

勃兰特矩阵的条目（算术量）竟会成为全纯模形式的傅里叶系数（几何量、解析量），这件事始终令人惊叹。

#ex("41.1.12")[最后一次回到我们的例子。权为 $2$、级为 $Gamma_0(23)$ 的模形式空间 $M_2(Gamma_0(23))$ 有特征基 $e_(23), f_+, f_-$，其中
$ e_(23)(z) = frac(11, 12) + sum_(n=1)^infinity sigma^a s t(n) q^n, quad sigma^a s t(n) = sum_(d | n, 23 n o t i n d) d, $
而
$ f_±(z) := q + frac(-1 ± sqrt(5), 2) q^2 ± sqrt(5) q^3 + dots $
是与例 41.1.11 中的特征基相对应的尖点形式。]

勃兰特矩阵的一个主要应用，是将海克算子的迹用算术数据表示，如下所示。

#thm("41.1.13")[设 $B$ 是判别式为 $D$ 的 $bb(Q)$ 上定定四元数代数，且 $O subset.eq B$ 是一个极大序。对于负的基本判别式 $d$，定义
$ h_D(d) := frac(h(d), w_d) product_(p mid D) (1 - (d/p)) ，$
其中 $h(d)$ 是虚二次域 $bb(Q)(sqrt(d))$ 的类数，$w_d$ 是其中单位根的数目，而 $(d/p)$ 是克罗内克符号。对于满足 $d' = d f^2$ 且 $d$ 为基本判别式的负判别式 $d'$，定义 $h_D(d') = h_D(d)$。则与 $O$ 关联的第 $n$ 个勃兰特矩阵的迹为
$ tr T(n) = sum_(t in bb(Z), t^2 < 4n) h_D(t^2 - 4n) + cases( frac(varphi(D),12) & "若" n "是平方数", 0 & "否则") ，$
其中 $varphi$ 是欧拉函数。]

定理 41.1.13 是主定理 41.5.2 的一个特例，见例 41.5.8。它以一种令人惊讶的方式揭示了海克算子迹与虚二次域的（修正的）类数之间的关系！

== 41.2　勃兰特矩阵

首先，我们在本书所考虑的普遍性下定义至关重要的勃兰特矩阵。

设 $R$ 是一个带有合适集合 $S subset.eq P l_F$ 的整体环，$B$ 是 $F$ 上的一个 $S$-定四元数代数，其判别式为 $disc B = D$，并且 $O subset B$ 是 $B$ 中的一个 $R$-序，其约化判别式为 $discrd O = N$。读者或许会想到如下情形：$F$ 是全实（数）域，$S$ 是 $F$ 的实（阿基米德）位的集合，而 $B$ 是 $F$ 上的定四元数代数；但这些论证同样适用于含有更多分歧位的较大集合 $S$，以及函数域情形。

*41.2.1.* 令 $Cls O$ 为 $O$ 的右类集。由推论 27.6.20，类数
$ h = |Cls O| < infinity $
是有限的。令 $I_1, dots, I_h$ 是 $Cls O$ 中可逆右 $O$-理想的一组代表元。对于 $i = 1, dots, h$，令 $O_i = O_L(I_i)$ 为 $I_i$ 的左序；于是 $O_i$ 依赖于 $I_i$ 的选取，但其同构类（即类型）与 $I_i$ 的选取无关。（由于可能存在双边理想，各序 $O_i$ 的类型之间可能会重复。）

*41.2.2.* 令 $n subset.eq R$ 为非零理想。对于每个 $j$，我们考虑满足
$ nrd(J) = n nrd(I_j) $
的包含于 $I_j$ 中的右可逆 $O$-理想 $J$，并按照它们在 $Cls O$ 中的类来计数：
#eqn("41.2.3")[$T(n)_(i j) := |{J subset.eq I_j : nrd(J) = n nrd(I_j) "且" [J] = [I_i]}| in bb(Z)_(ge 0).$]
右 $O$-理想的包含关系 $J subset.eq I_j$ 给出相容的乘积
$ J' = J I_j^(-1) ，$
从而得到一个可逆右 $O_j$-理想，其约化范数为
$ nrd(J') = nrd(J I_j^(-1)) = n ，$
反之亦然。因此，等价地，
$ T(n)_(i j) = |{J' subset.eq O_j : nrd(J') = n "且" [J' I_j] = [I_i]}|. $

（我们也可以用 $O_j$ 的右理想类来改写 $[J' I_j] = [I_i]$。）

#defn("41.2.4")[对 $O$ 而言，$n$-勃兰特矩阵是矩阵 $T(n) in M_h(bb(Z))$，其第 $(i,j)$ 个元素等于 $T(n)_(i,j)$。]

*41.2.5.* 为使定义更加规范，我们定义
$ M_2(O) := M a p(Cls O, bb(Z)) $
为从集合 $Cls O$ 到 $bb(Z)$ 的映射所成的集合。于是，$M_2(O)$ 在映射的逐点相加下构成一个阿贝尔群，并且以 $Cls O$ 上的特征函数为基的自由 $bb(Z)$-模。定义 $n$-海克算子为
$ T(n): M_2(O) arrow.r M_2(O) $
以及
#eqn("41.2.6")[$(T(n) f)([I]) = sum_(J subset.eq I, nrd(J) = n nrd(I)) f([J]).$]
这里的求和仍遍历所有包含于 $I$ 中、并满足约化范数条件的可逆右 $O$-理想 $J$。显然，这一定义不依赖于右理想类中代表元 $I$ 的选取。在以 $I_i$ 的特征函数为基时，$T(n)$ 的矩阵正是 $n$-勃兰特矩阵。

勃兰特矩阵也可以用元素而非理想来给出。令
$ w_i = [O_i^times : R^times] 。$
由命题 32.3.7，由于 $B$ 是 $S$-定的，单位指标 $w_i < infinity$ 是有限的。

#lem("41.2.7")[令
$ n_(i j) = n nrd(I_j) / nrd(I_i) $
其中 $i,j = 1, dots, h$。则下列陈述成立。

(a) 有
#eqn("41.2.8")[$T(n)_(i j) = |{alpha in I_j I_i^(-1) : nrd(alpha) R = n_(i j)} / O_i^times|$ \ $ = frac(1,w_i) |{alpha in I_j I_i^(-1) : nrd(alpha) R = n_(i j)} / R^times|. $]
其中分别按 $O_i^times$ 和 $R^times$ 的右乘作用的轨道计数。

(b) 如果 $n_(i j)$ 在 $Cl^+ R$ 中的类非平凡，则 $T(n)_(i j) = 0$。

(c) 假设 $n_(i j) = n_(i j) R$，其中 $n_(i j) in F^times_(>0)$ 是全正的。则
#eqn("41.2.9")[$T(n)_(i j) = frac(1,2 w_i) sum_(u R^(times 2) in R^times_(>0)/R^(times 2)) |{alpha in I_j I_i^(-1) : nrd(alpha) = u n_(i j)}|.$]
这里的求和遍历 $R$ 的全正单位模平方所成商群的一组代表元。]

*证明.* 我们断言存在一个双射
$ {J subset.eq I_j : nrd(J) = n nrd(I_j) "且" [J] = [I_i]} $
#eqn("41.2.10")[$arrow.l.r$ \ $ {alpha in I_j I_i^(-1) : nrd(alpha) = n_(i j)} / O_i^times, $]
其中右侧按 $O_i^times = O_R(I_i^(-1))^times$ 的右乘作用取轨道。事实上，包含关系 $J subset.eq I_j$ 以及可逆右 $O$-理想的条件 $[I_i] = [J]$，对应于满足 $alpha I_i = J$ 的 $alpha in B^times$；因此实际上
$ alpha in (J : I_i)_L = J I_i^(-1) ，$
而
$ nrd(J) = n nrd(I_j) $
转化为
$ nrd(alpha) nrd(I_i) = nrd(J) = n nrd(I_j) ，$
即 $nrd(alpha) R = n_(i j)$。写成
$ J I_i^(-1) = alpha O_i ，$
我们看到 $alpha$ 在右乘 $O_i^times$ 的意义下唯一。为完成 (a) 的证明，注意 $O_i^times$ 的右作用是自由的；而 (b) 由 (a) 立即得到，因为 $B$ 是 $S$-定的，所以 $nrd(B^times) subset.eq F^times_(>0)$。

对于 (c)，我们只需整理生成元。由狄利克雷 $S$-单位定理，式 (41.2.9) 中的和是有限的。如果
$ nrd(alpha) R = n_(i j) ，$
则对某个 $u in R^times_(>0)$ 有
$ nrd(alpha) = u n_(i j) 。$乘以一个 $R^times_(>0)$ 中的元素后，不妨设
$ nrd(alpha) / n_(i j) = u $
属于 $R^times_(>0)/R^(times 2)$ 的一组代表元。对于 $v in R^times$，有
$ nrd(v alpha) = v^2 nrd(alpha) = nrd(alpha) $
当且仅当 $v = plus.minus 1$，这就给出了额外的因子 $2$。$square$

*41.2.11.* 式 (41.2.9) 的优点在于，它可以简单地用二次型来表示。假设 $F$ 是数域且 $R = Z_F$，此时这一观察尤其简洁。由于 $B$ 是全定的，正如 17.7.10 中所述，空间
$ B arrow.r B tensor_(bb(Q)) bb(R) approx bb(H)^n approx bb(R)^(4n) $
带有正定二次型
$ Q = Tr_(F/bb(Q)) nrd: B arrow.r bb(R) ，$
并且如果 $J$ 是一个 $R$-格，那么 $J$ 作为欧氏格嵌入
$ J arrow.r bb(R)^(4n) ，$
其中使用的正是这个二次型。因此，
$ {alpha in I_j I_i^(-1) : nrd(alpha) = u n_(i j)} subset.eq {alpha in I_j I_i^(-1) : Q(alpha) = Tr_(F/bb(Q))(u n_(i j))} $
其中后一个集合是有限的且可以有效计算。

最后，勃兰特矩阵是邻接矩阵。

#defn("41.2.12")[令 $I,J subset.eq O$ 为可逆右 $O$-理想。如果 $J subset.eq I$ 且
$ nrd(J) = n nrd(I) ，$
则称 $J$ 是 $I$ 的一个 $n$-邻居。

$n$-勃兰特图是如下有向图：其顶点为 $Cls O$，并且对于每个满足 $J subset.eq I$ 的 $n$-邻居 $J$，从 $[I_i]$ 到 $[J]$ 有一条有向边。

按照定义，$n$-勃兰特图的邻接矩阵就是 $n$-勃兰特矩阵 $T(n)$。]

*41.2.13.* 令 $p$ 是满足 $p nmid N$ 的素理想，并假设 $p$ 的类生成 $Cl_G(O)_R$。由命题 28.5.18，我们可以取约化范数为 $p$ 的幂的理想 $I_i$。考虑如下有向图：其顶点是约化范数为 $p$ 的幂的右 $O$-理想；对于每一个 $p$-邻接关系，设置一条有向边。（由下述命题 41.3.1，该图是一棵正则有向树；每个顶点的出度等于 $N(p) + 1$。）属于同一个右理想类的等价关系（即通过 $B^times$ 中的元素左等价）保持边关系，而对此等价关系取商所得的图就是 $p$-勃兰特图。

#rem("41.2.14")[勃兰特图具有有趣的图论性质：它们是拉马努金图（也称扩张图），具有很高的连通性，并且在通信网络中可能很有用。在最简单的情形 $F = bb(Q)$ 且 $B$ 是判别式为 $p$ 的四元数代数时，它们首先由伊哈拉研究，随后由 Lubotzky–Phillips–Sarnak [LPS88] 和 Margulis [Marg88] 进行了具体而详细的研究；进一步阅读可参见 Lubotzky [Lub2010] 和 Sarnak [Sar90] 的著作。在全实域上，参见 Livné [Liv2001] 以及 Charles–Goren–Lauter [CGL2009] 的工作。勃兰特图是拉马努金图的证明依赖于拉马努金–彼得松猜想；这是一个深刻的命题，由 Deligne [Del74] 证明，它给出了模形式系数的界。]

#rem("41.2.15")[$Cls O$ 上的函数空间本身可以理解为模形式空间，这是 Gross [Gro99] 所创立的代数模形式理论的一个特例。这一一般性表述通过规范双射
$ Cls O arrow.l.r B^times backslash B^times / O^times $
与第 38.7 节给出的双陪集描述相协调，但不涉及几何！]

== 41.3　勃兰特矩阵的交换性

本节考察勃兰特矩阵的基本性质，包括它们彼此交换这一性质。

#prop("41.3.1")[下列陈述成立。

(a) 在 $T(n)$ 的每一列中，所有元素之和
$ sum_i T(n)_(i j) $
都是常数；如果 $n$ 与 $N$ 互素，则该常数等于
$ sum_(d mid n) N(d) ，$
其中
$ N(a) = |R/a| $
是绝对范数。

(b) 如果 $m,n$ 互素，则
#eqn("41.3.2")[$ T(m n) = T(m) T(n) = T(n) T(m). $]]

*证明.* 首先证明 (a)。各序 $O_j$ 在局部上同构，因此由格的局部—整体字典（定理 9.4.9），具有给定约化范数的可逆右 $O_j$-理想的数目与 $j$ 无关，这给出了第一个陈述。对于第二个陈述，在 $n$ 与 $N$ 互素的假设下，对所有 $p mid n$，我们有
$ O_p tilde.eq M_2(R_p) ，$
而我们在研究 ζ 函数时已经计数过右理想：由命题 26.3.9，这些计数是可乘的；并且由引理 26.4.1(b)，约化范数为 $p^e$ 的理想数目是
$ 1 + q + dots + q^e ，$
其中 $q = N(p)$。

陈述 (b) 遵循类似的逻辑，但使用右理想的“唯一分解”。如上所述，由引理 26.3.6，约化范数为 $m n$ 的可逆右 $O_j$-理想可以唯一分解为约化范数分别为 $m$ 和 $n$ 的可逆格的相容乘积：
#eqn("41.3.3")[$T(m n)_(i j) = sum_(k=1)^h T(m)_(i k) T(n)_(k j).$]
按类整理，这恰好说明
$ T(m n) = T(m) T(n) 。$
交换 $m$ 与 $n$ 的角色后重复这一论证，即得结论。$square$

对与 $N$ 互素的素数幂，我们有一个关于 $m a t h f r a k p$-Brandt 矩阵的递推公式，不过它稍显复杂：当乘积是双边理想时，唯一分解会失效，因此必须计入这一额外项。为此，我们需要追踪 $R$ 的右理想在理想类集合上的乘法作用。

*41.3.4.* 对理想 $m a t h f r a k a subset.eq R$，令 $P(m a t h f r a k a) in M_h(ZZ)$ 为置换矩阵，其作用为 $I_i mapsto m a t h f r a k a I_i$。换言之，若 $[m a t h f r a k a I_j] = [I_i]$，则在第 $(i,j)$ 个位置放置 $1$（其余位置为 $0$）。矩阵 $P(m a t h f r a k a)$ 只依赖于类 $[m a t h f r a k a] in Cl R$；特别地，若 $m a t h f r a k a$ 是主理想，则 $P(m a t h f r a k a)$ 是单位矩阵。因此我们有同态
$P: Cl R arrow.r GL_h(ZZ), quad [m a t h f r a k a] mapsto P(m a t h f r a k a).$

我们有
$P(m a t h f r a k a m a t h f r a k b) = P(m a t h f r a k a)P(m a t h f r a k b) = P(m a t h f r a k b)P(m a t h f r a k a),$
特别地，$P(m a t h f r a k a)P(m a t h f r a k a^(-1)) = 1$，且像 $P(Cl R) subset.eq GL_h(ZZ)$ 是一个阿贝尔子群；然而，这个映射不一定是单射。此外，对所有 $m a t h f r a k a,m a t h f r a k n$，由乘以 $m a t h f r a k a$ 的交换性可得
#eqn("41.3.5")[$P(m a t h f r a k a)T(m a t h f r a k n) = T(m a t h f r a k n)P(m a t h f r a k a).$]

如 26.4.3 中所述，若一个整右 $O$-理想 $I$ 不能写成 $I = m a t h f r a k a I'$，其中 $I'$ 为整理想且 $m a t h f r a k a subset R$，则称 $I$ 是本原的。

#prop("41.3.6")[设 $m a t h f r a k p nmid N$ 为素理想。则对 $r,s in ZZ_(ge 0)$，
#eqn("41.3.7")[$T(m a t h f r a k p^r)T(m a t h f r a k p^s) = sum_(i=0)^(min(r,s)) N(m a t h f r a k p)^i T(m a t h f r a k p^(r+s-2i))P(m a t h f r a k p)^i.$]
特别地，对所有 $r ge 0$，
#eqn("41.3.8")[$T(m a t h f r a k p^(r+2)) = T(m a t h f r a k p^(r+1))T(m a t h f r a k p) - N(m a t h f r a k p)T(m a t h f r a k p^r)P(m a t h f r a k p).$]]

*证明.* 当 $s=0$ 时，矩阵 $T(1)$ 是单位矩阵，结论成立。接下来考虑 $s=1$ 的情形，然后再用归纳法。考察乘积 $T(m a t h f r a k p^r)T(m a t h f r a k p)$，其第 $i j$ 个元素
$(T(m a t h f r a k p^r)T(m a t h f r a k p))_(i j) = sum_(k=1)^h T(m a t h f r a k p^r)_(i k)T(m a t h f r a k p)_(k j)$
计数的是相容的右理想乘积 $J'_r J'$ 的数目，其中 $J'_r$ 是一个可逆的 $O_i,O_k$-理想，且 $nrd(J'_r)=m a t h f r a k p^r$；$J'$ 是一个可逆的 $O_k,O_j$-理想，且 $nrd(J')=m a t h f r a k p$。问题在于，当乘积是非本原的时，这些乘积未必彼此不同。若 $J'_r J'$ 是非本原的，则可将其改写为相容的乘积
$J'_r J' = (J'_r (J')^(-1))J'J' = m a t h f r a k p(J'_r (J')^(-1)),$
此时 $J'_(r-1) = m a t h f r a k p^(-1)J'_r J'$ 的约化范数为 $m a t h f r a k p^(r-1)$。反过来，这一过程也成立。

暂且容忍一下这套略显烦琐的记号，定义 $T_(p r i m)(m a t h f r a k p^(r+1))$ 和 $T_(i m p r i m)(m a t h f r a k p^(r+1))$，分别为计数本原类和非本原类的 $m a t h f r a k p$-Brandt 矩阵。于是
#eqn("41.3.9")[$T(m a t h f r a k p^(r+1)) = T_(p r i m)(m a t h f r a k p^(r+1)) + T_(i m p r i m)(m a t h f r a k p^(r+1)).$]
乘以 $m a t h f r a k p$ 后，有
#eqn("41.3.10")[$T_(i m p r i m)(m a t h f r a k p^(r+1)) = T(m a t h f r a k p^(r-1))P(m a t h f r a k p).$]
约化范数为 $m a t h f r a k p$ 的右 $O$-理想有 $N(m a t h f r a k p)+1$ 个，由上一段可得
#eqn("41.3.11")[$T(m a t h f r a k p^r)T(m a t h f r a k p)
&= T_(p r i m)(m a t h f r a k p^(r+1)) + (N(m a t h f r a k p)+1)T_(i m p r i m)(m a t h f r a k p^(r+1)) \
&= T(m a t h f r a k p^(r+1)) + N(m a t h f r a k p)T_(i m p r i m)(m a t h f r a k p^(r+1)) \
&= T(m a t h f r a k p^(r+1)) + N(m a t h f r a k p)T(m a t h f r a k p^(r-1))P(m a t h f r a k p).$]
这证明了 $s=1$ 时的结论；整理并平移指标，即得 (41.3.8)。

现在对 $s$ 作归纳（过程虽然不太优美，但无碍）。由 (41.3.8) 及归纳假设，
#eqn("41.3.12")[$T(m a t h f r a k p^r)T(m a t h f r a k p^(s+1))
&= T(m a t h f r a k p^r)T(m a t h f r a k p^s)T(m a t h f r a k p)
 - N(m a t h f r a k p)T(m a t h f r a k p^r)T(m a t h f r a k p^(s-1))P(m a t h f r a k p) \
&= sum_(i=0)^s N(m a t h f r a k p)^i T(m a t h f r a k p^(r+s-2i))P(m a t h f r a k p)^i T(m a t h f r a k p) \
&quad - sum_(i=0)^(s-1) N(m a t h f r a k p)^(i+1)T(m a t h f r a k p^(r+s-1-2i))P(m a t h f r a k p)^(i+1).$]
对第一项中的每个 $T(m a t h f r a k p^m)T(m a t h f r a k p)$ 应用 (41.3.11)，并利用 $P(m a t h f r a k p)$ 与所有 $T(m a t h f r a k n)$ 交换，抵消相邻项后得到
#eqn("41.3.13")[$T(m a t h f r a k p^r)T(m a t h f r a k p^(s+1)) = sum_(i=0)^(min(r,s+1)) N(m a t h f r a k p)^i T(m a t h f r a k p^(r+s+1-2i))P(m a t h f r a k p)^i,$]
结论得证。□

#defn("41.3.14")[海克代数 $T(O)$ 是由与 $N$ 互素的矩阵 $T(m a t h f r a k n)$ 在 $M_h(ZZ)$ 中生成的子环。]

#cor("41.3.15")[$T(O)$ 是一个交换的 $ZZ$-代数。]

*证明.* 根据命题 41.3.1(b)，只需证明对所有 $r,s ge 0$ 都有 $T(m a t h f r a k p^r)T(m a t h f r a k p^s)=T(m a t h f r a k p^s)T(m a t h f r a k p^r)$；由命题 41.3.6，这成立，因为 (41.3.7) 右端在交换 $r,s$ 后不变。□

#ex("41.3.16")[令 $F = QQ(sqrt(10))$，且 $R = ZZ_F = ZZ[sqrt(10)]$ 为其整数环。此时类群 $Cl R tilde.eq ZZ slash 2ZZ$ 非平凡，由理想类 $m a t h f r a k p_2 = (2,sqrt(10))$ 表示；窄类群 $Cl^+ R tilde.eq Cl R$ 也没有更大，因为基本单位 $3+sqrt(10)$ 的范数为 $-1$。

令 $B = (-1,-1 | F)$。由于 $2$ 在 $F$ 中不分裂，分歧位集合 $Ram B$ 就是 $F$ 的实位。一个极大序为
$O = R oplus m a t h f r a k p_2^(-1)(1+i) oplus m a t h f r a k p_2^(-1)(1+j) oplus R(1+i+j+i j)/2.$
我们得到 $\#{Cls O} = 4$，并且
$T(m a t h f r a k p_2) = mat(0, 0, 0, 1; 0, 0, 3, 2; 0, 2, 0, 0; 3, 1, 0, 0).$
在此情形下，矩阵 $P(m a t h f r a k p_2)$ 是单位矩阵；例如，$m a t h f r a k p_2 O = (1+i)O$。因此
$T(m a t h f r a k p_2^2) = T(2R) = T(m a t h f r a k p_2)^2 - 2 = mat(1, 1, 0, 0; 6, 6, 0, 0; 0, 0, 4, 4; 0, 0, 3, 3).$]

== 41.4　半单性

现在我们给空间 $M_2(O) = M a p(Cls O, ZZ)$ 配备一个自然的内积，并证明海克算子关于此内积是正规算子。

*41.4.1.* 对 $[I] in Cls O$，定义 $w_[I] := [O_(L(I))^times : R^times]$；这是良定义的，因为换用另一个代表元会得到一个同构（共轭）的序。

令 $1_[I]$ 为 $[I] in Cls O$ 的特征函数；则当 $[I] in Cls O$ 变化时，$1_[I]$ 构成 $M_2(O)$ 的一组基。定义双线性形式
#eqn("41.4.2")[$l a n g l e , r a n g l e : M_2(O) times M_2(O) arrow.r ZZ \
l a n g l e 1_[I],1_[J] r a n g l e := w_[I] delta_[I],[J],$]
其中 $delta_[I],[J]$ 在 $[I]=[J]$ 时为 $1$，否则为 $0$，并将其线性延拓。在特征函数基下，这个配对的矩阵是对角矩阵 $d i a g(w_i)_i$，其中 $w_i=[O_i^times:R^times]$。该配对是对称且非退化的。

内积 (41.4.2) 定义了一个伴随映射 $T mapsto T^*$。

#prop("41.4.3")[
#eqn("41.4.4")[$P(m a t h f r a k n)^* = P(m a t h f r a k n^(-1)),$]
#eqn("41.4.5")[$T(m a t h f r a k n)^* = P(m a t h f r a k n^(-1))T(m a t h f r a k n).$]
海克算子 $T(m a t h f r a k n)$ 关于内积 (41.4.2) 是正规算子；当 $m a t h f r a k n$ 在 $Cl^+ R$ 中为平凡类时，$T(m a t h f r a k n)$ 是自伴的。]

*证明.* 我们对 Brandt 矩阵证明此命题。令 $W=d i a g(w_i)_i$ 定义 $ZZ^h$ 上的内积，其中 Brandt 矩阵从右作用于行向量。于是内积为 $l a n g l e x,y r a n g l e=x W y^t$，相应地，伴随满足 $l a n g l e x T,y r a n g l e=l a n g l e x,T^*y r a n g l e$，从而
#eqn("41.4.6")[$T^* = W^(-1)T^t W.$]

置换矩阵的转置是其逆矩阵，且 $O_L(m a t h f r a k n I_i)=O_L(I_i)$，所以相应的单位群相同，故
#eqn("41.4.7")[$P(m a t h f r a k n)^* = P(m a t h f r a k n)^(-1) = P(m a t h f r a k n^(-1)),$]
这就给出了 (41.4.4)。

对于 Brandt 矩阵，参见引理 41.2.7(a)，可得
$T(m a t h f r a k n)_(i j) = 1/w_i backslash \#\{alpha in I_j I_i^(-1) : nrd(alpha)R = m a t h f r a k n_(i j)\}/R^times,$
其中 $m a t h f r a k n_(i j) = m a t h f r a k n\,nrd(I_j)/nrd(I_i)$。令
$Theta(m a t h f r a k n)_(i j) = \{alpha in I_j I_i^(-1) : nrd(alpha)R = m a t h f r a k n_(i j)\}/R^times.$
由 (41.4.6)，
$W T(m a t h f r a k n) = (Theta(m a t h f r a k n)_(i j))_(i,j) =: Theta(m a t h f r a k n).$

我们将 $Theta(m a t h f r a k n)$ 的定义扩展到所有分式理想 $m a t h f r a k n$。对每个 $i$，取 $i'$ 使得 $[m a t h f r a k n^(-1)I_i]=[I_(i')]$，于是 $m a t h f r a k n^(-1)I_i = beta_i I_(i')$；相应的作用由置换映射 $P(m a t h f r a k n^(-1))$ 给出。映射
#eqn("41.4.8")[$Theta(m a t h f r a k n)_(i j) arrow.r Theta(m a t h f r a k n)_(j i'), quad alpha mapsto (alpha beta_i)^(-1) = beta_i^(-1)alpha^(-1)$]
是良定义的双射。

事实上，若 $alpha in I_j I_i^(-1)$，则
#eqn("41.4.9")[$alpha in I_j I_i^(-1) = I_i^(-1)I_j = (nrd(I_j)/nrd(I_i))I_i I_j^(-1),$]
因为对可逆的 $R$-格 $I$，有 $I bar(I)=nrd(I)$，所以
$alpha^(-1) in m a t h f r a k n^(-1)I_i I_j^(-1) = beta_i I_(i')I_j^(-1)"。"$

因此，$beta_i^(-1) alpha^(-1) in I_(i') I_j^(-1)$，如所声称的那样。又因 $op("nrd")(alpha)=n_(i j)$，有 $op("nrd")(alpha^(-1))=n_(j i)^(-1)$，故 $op("nrd")(beta_i^(-1) alpha^(-1))=n_(j i')$。反向运行这一论证可得到逆映射，从而得出该映射是双射。

映射 (41.4.8) 与置换作用以及 $W_t=W$ 给出

$W_T(n)=Theta(n)=P(n^(-1))Theta(n)^t=P(n^(-1))W_T(n)^* $

从而 $T(n)^*=P(n)^*T(n)$；代入 (41.4.7) 即得 (41.4.5)。

对于最后一个结论，由 (41.3.5)，$T(n)$ 与 $P(n)$ 对易，因此 $T(n)$ 与 $T(n)^*$ 对易；而当 $n$ 窄主时，$P(n^(-1))$ 是单位矩阵，所以 $T(n)^*=T(n)$。 □

由线性代数中的谱定理，我们得到以下推论。

#cor("41.4.10")[$T(O)$ 是一个半单交换环，并且存在一组共同特征向量（特征函数）作为一组基。每个窄主的 $T(n)$ 都有实特征值。]

== 41.5　艾希勒迹公式

本节中，我们用嵌入数计算勃兰特矩阵的迹。沿用上一节的记号。

先回顾主要的组成部分。设 $K supset F$ 是一个可分二次域扩张，且 $S subset.eq K$ 是一个二次 $R$-序。令 $h(S)=\# Pic S$。令 $m(S,O,O^times)$ 表示最优嵌入 $S arrow.r O$ 的 $O^times$-共轭类数。由定理 30.4.7，

#eqn("41.5.1")[$sum_([I] in Cls O) m(S,O_L(I);O_L(I)^times)=h(S)m(S,O;O^times)$]

我们还回顾

$m a s s(Cls O):=sum_(i=1)^h 1/w_i$

并且，艾希勒质量公式（主定理 26.1.5）给出了该质量关于相关算术不变量的显式公式。

#thm("41.5.2", title: [迹公式])[$n$ 不是窄主时，$tr T(n)=0$。若 $n=n R$ 是窄主的，其中 $n in F^times_(>0)$，则
$tr T(n)=1/2 sum_((u,t,S)) (h(S)/w_S)m(S,O;O^times)+cases(m a s s(Cls O) & n=c^2R, c in F^times, 0 & "否则")$
其中 $w_S:=[S^times:R^times]$，求和遍及有限多个三元组 $(u,t,S)$，满足：
- $u$ 属于 $R^times_(>0)/R^(times 2)$ 的一组代表元；
- $t in R$ 且 $t^2-4u n in F^times$ 的全负部分；
- $S supset.eq R[x]/(x^2-t x+u n)$。]

*证明.* 有 $tr T(n)=sum_(i=1)^h T(n)_(i,i)$。由引理 41.2.7，因 $n_(i i)=n$，若 $n$ 不是窄主，则 $tr T(n)=0$。因此设 $n=n R$ 是窄主的，其中 $n in F^times_(>0)$。由 (41.2.9)，

#eqn("41.5.3")[$1/2 w_i T(n)_(i,i)=sum_(u in R^times_(>0)/R^(times 2)) |{alpha in O_i : nrd(alpha)=u n}|$]

我们可以按约化迹来归类，得到

#eqn("41.5.4")[$1/2 w_i T(n)_(i,i)=sum_(u) sum_(t in R) |{alpha in O_i : trd(alpha)=t, nrd(alpha)=u n}|$]

由于 $B$ 是定定代数，$disc(alpha)=t^2-4u n$ 不是零就是全负，因此内层求和只遍及有限多个满足 $t^2=4u n$ 或 $t^2-4u n in F^times$ 的 $t in R$。

若 $t^2=4u n$（等价于 $alpha=t/2 in F$），则 $n=n R=c^2R$，其中 $c=plus.minus t/2$；反过来，若对某个 $c in F^times$ 有 $n=n R=c^2R$，则存在唯一的代表元 $u in R^times_(>0)/R^(times 2)$ 使得 $u n=c^2$。因此，当且仅当 $n=c^2R$ 是主理想的平方时，这一项对和的贡献为 $(1/2)(2)=1$。

对于其余项，我们有 $alpha n o t i n F$，且 $R[alpha] cong R[x]/(x^2-t x+u n)$ 是一个整环。嵌入 $R[alpha] arrow.r O_i$ 不一定是最优的，但它仍对应于一个唯一的上序 $S supset.eq R[alpha]$ 到 $O_i$ 的最优嵌入，反之亦然。我们按单位来计数：$mu in O_i^times$ 的共轭作用当且仅当 $mu in S^times$ 时中心化该嵌入。因此，令 $w_S:=[S^times:R^times]$，有
$|{alpha in O_i : trd(alpha)=t, nrd(alpha)=u n}|=sum_(S supset.eq R[x]/(x^2-t x+u n)) (w_i/w_S)m(S,O_i;O_i^times)$。

将这些代入 (41.5.4)，得到

#eqn("41.5.5")[$1/2 w_i T(n)_(i,i)=sum_(u,t,S supset.eq R[x]/(x^2-t x+u n)) (w_i/w_S)m(S,O_i;O_i^times)+cases(1 & n=(c R)^2, 0 & "否则")$]

两边除以 $w_i$ 并对 $i$ 求和，得到

#eqn("41.5.6")[$tr T(n)=1/2 sum_(i=1)^h sum_((u,t,S)) (1/w_S)m(S,O_i;O_i^times)+delta sum_(i=1)^h 1/w_i$]

其中，若 $n$ 是主理想的平方则 $delta=1$，否则 $delta=0$。现在代入 (41.5.1) 以及质量的定义，定理即得证。 □

#cor("41.5.7")[$\# Cls O=m a s s(Cls O)+1/2 sum_((u,t,S)) (h(S)/w_S)m(S,O;O^times)$]
其中求和遍及满足 $n=1$ 的 $(u,t,S)$。

*证明.* 对 $n=R$，$T(1)$ 是单位矩阵，所以 $tr T(1)=\# Cls O$。 □

推论 41.5.7 给出了另一种证明并诠释艾希勒类数公式（主定理 30.8.6）的方式；精确比较见习题 41.2。

#ex("41.5.8")[设 $F=Q$ 且 $R=Z$。对于非平方的判别式 $d in Z$，记 $S_d:=Z[(d+sqrt(d))/2]$ 为判别式为 $d$ 的唯一二次环，因此除 $d=-3,-4$ 外，$w_(S_d)=[S_d^times:Z^times]=1$。在迹公式（主定理 41.5.2）中，出现的四元数代数是定定的，因此能嵌入其中的二次序只能是虚二次序，判别式 $d<0$。这样化简后，对于非平方的 $n$，迹公式成为
#eqn("41.5.9")[$tr T(n)=1/2 sum_(t in Z, d=t^2-4n<0) h(S_d)/w_(S_d) m(S_d,O;O^times)$]（若 $n$ 是平方，则再加上质量项）。
为了进一步简化记号，我们定义修正的赫尔维茨类数
$h_O(S):=h(S)/w_S m(S,O;O^times)$
其中因子 $m(S,O;O^times)$ 由纯粹的局部数据定义；关于极大序和艾希勒序，分别见第 30.5 节和第 30.6 节。记判别式为 $d$ 的序对应的 $h_O(d)=h_O(S_d)$，便得到一个漂亮的公式：
#eqn("41.5.10")[$tr T(n)=1/2 sum_(t in Z, d=t^2-4n<0) h_O(d)$]
仍然假设 $n$ 不是平方。
取 $n=1$，如推论 41.5.7 所示（并加回质量项），得到
#eqn("41.5.11")[$\# Cls O=m a s s(Cls O)+1/2 sum_(t in Z, t^2<4) h_O(t^2-4)$]
$=m a s s(Cls O)+1/2 h_O(-4)+2h_O(-3)$。
对艾希勒序 $O$，代入后便恢复艾希勒类数公式（定理 30.1.5）。]

#ex("41.5.12")[作为例 41.5.8 的示例，我们计算赫尔维茨序的 $tr T(3)$。计算得到以下表格：

#table(
  columns: 6,
  table.header([$t$], [$d$], [$h(S_d)$], [$w_(S_d)$], [$m(S_d,O;O^times)$], [$h_O(d)$]),
  [0], [$-12$], [1], [1], [0], [0],
  [0], [$-3$], [1], [3], [2], [$2/3$],
  [$plus.minus 1$], [$-11$], [1], [1], [$1-(-11 | 2)=2$], [2],
  [$plus.minus 2$], [$-8$], [1], [1], [$1-(-8 | 2)=1$], [1],
  [$plus.minus 3$], [$-3$], [1], [3], [$1-(-3 | 2)=2$], [$2/3$],
)]

将这些数值相加，得到

$tr T(3)=(1/2)(0+2/3)+(2+1+2/3)=4$。

事实上，更一般地，由于赫尔维茨序满足 $\# Cls O=1$，当 $n$ 为奇数时，矩阵 $T(n)$ 是一个 $1 times 1$ 矩阵，且 $T(n)=[sigma(n)]$。这一观察给出了虚二次序类数之间一个非平凡且原本令人意外的关系！

#rem("41.5.13")[勃兰特在同一篇论文中定义了勃兰特矩阵和他的群胚；他称这些矩阵为海克矩阵，因为他声称这是遵循海克所定义的某些算子的类比。事实上，海克 [Hec40, §9, Satz 53] 猜想，素数 $p$ 的 $Gamma_0(p)$ 上权为 $2$ 的尖点形式空间由某些线性组合的 theta 级数张成；正是这一观察促使了勃兰特。（艾希勒 [Eic56a, footnote 16] 指出，勃兰特不该以海克之名命名这些矩阵，因为实际上是勃兰特用纯算术解释了海克的函数论结果。）

艾希勒 [Eic56a] 证明了由勃兰特矩阵生成的环是交换且半单的，并证明了勃兰特矩阵的迹公式 [Eic56a, §6]。在这项早期工作中，他已经预见到勃兰特矩阵在其他基域上的应用：作为一个应用，他用勃兰特矩阵给出了虚二次域之间的类数关系；而在函数域情形中，这些关系就成为超椭圆曲线除子类群之间的关系。艾希勒 [Eic77, Chapter II] 给出了推广到全实域的论述，处理海克算子、勃兰特矩阵和 theta 级数，并证明勃兰特矩阵在某些希尔伯特模形式空间中实现了海克算子。

随后，艾希勒又给出了一个关于 $Q$ 上勃兰特矩阵理论的自成一体的论述 [Eic73, Chapter II]，其预期应用是解决海克猜想（经过适当修正），如今称为 $Gamma_0(p)$ 的基问题：用来自四元数代数的二次型 theta 级数，给出模形式空间中线性无关形式的基。此后，Hijikata [Hij74] 和 Hijikata–Saito [HS73] 将这一研究路线推广到一般艾希勒序；Pizer [Piz76b, Piz76c] 将其推广到剩余域分裂的序；最终，Hijikata–Pizer–Shemanske [HPS89a] 解决了有理数上的基问题。

解决基问题的证明方法是使用迹公式，其中一个关键要素是最优嵌入理论：见注 30.6.18。]

事实上，计算作用于经典模形式空间，或更一般地作用于希尔伯特模形式空间上的海克算子的迹，在解析上要复杂得多。尽管这些迹公式相当复杂，人们会注意到它们与上述迹公式具有相似的形式；事实上，在某些假设下并限制到适当的新子空间后，两者的迹相等。但由于这两个环都是半单的，这就意味着海克算子出现相同的特征值系！这种对应最初由艾希勒给出，如上所述；Shimizu [Shz72] 用 theta 级数将其推广到全实域；而最一般的表述由 Jacquet–Langlands [JL70] 给出。人们猜想，这种对应可推广为朗兰兹函子传递原理；关于这一广阔领域的导论，见 Gelbart [Gel84]。")

#rem("41.5.14")[Pizer [Piz80a] 首先给出了使用勃兰特矩阵计算经典模形式的算法（定义在 $Gamma_0(N)$ 上，其中 $N$ 不是完全平方数）；另见 Kohel [Koh2001] 在 $bb(Z)$ 上的工作。Socrates–Whitehouse [SW2005] 将此算法推广到窄类数为 $1$ 的全实域上的希尔伯特模形式计算，Dembélé [Dem2007] 又对算法作了改进。Dembélé–Donnelly [DD2008] 去掉了对类数的假设。Dembélé–Voight [DV2013, §4, §8] 对这些方法作了综述。]

== 习题

除非另有说明，在以下习题中，令 $R$ 为整体环，其可取位集合为 $S subset.eq op("Pl")(F)$；令 $B$ 为 $F$ 上的 $S$-定定四元数代数，且令 $O subset B$ 为 $B$ 中的一个 $R$-序。

#exer("41.1")[按照式 (41.2.8)，将勃兰特矩阵的定义扩展到零理想 $n = (0)$ 的情形：对 $i,j = 1, dots, h$，定义
$T((0))_(i,j) = 1/w_i$。
由此推出 $tr(T((0))) = m a s s(Cls(O))$。]

#exer("41.2")[证明推论 41.5.7 与主定理 30.8.6 一致。[提示：按 $q := [S^times : R^times]$ 分组；注意在 $S supset R[x]/(x^2 - t x + u)$ 中必有 $[S^times : R^times] ge 2$，且每个这样的 $S$ 都包含 $q - 1$ 个形如 $R[x]/(x^2 - t x + u)$ 的序。]]

#exer("41.3")[在一个特殊情形下改进引理 41.2.7(c)，如下。假设 $Cl^+ R$ 平凡。证明
$T(n)_(i,j) = frac(1,w_(i,1)) \# {alpha in I_j I_i^(-1) : nrd(alpha) = n n_(i,j)}$
其中 $w_(i,1) := \# O_(i,1)$。]

#exer("41.4")[假设 $R = bb(Z)$、$F = bb(Q)$、$disc(B) = p$ 为素数，且 $O$ 是极大序。证明
$tr(T(p)) = cases(1 & "if " p = 2, 3, h_O(-4p) & "if " p > 3.)$
其中
$h_O(-4p) = cases(frac(h(-4p), 2) & "if " p equiv 1 (mod 4), h(-p) & "if " p equiv 7 (mod 8), 2 h(-p) & "if " p equiv 3 (mod 8) " and " p > 3.)$
这说明了 $B$ 中有多少个极大序在同构意义下满足每个双边理想都是主理想？]

#exer("41.5")[使用格的局部—整体对应，给出命题 41.3.1(b) 的另一种证明。]

#exer("41.6")[用归纳法证明式 (41.3.12)，再展开验证式 (41.3.13)。]

#exer("41.7")[令 $B = (-1, -11)_(bb(Q))$，其约化判别式为 $11$，并令 $O = bb(Z) chevron.l i, frac(1,2)(j + 1) chevron.r$。

(a) 证明 $O$ 是极大序，且 $\# O^times = 4$。

(b) 证明与 $O$ 相关联的三元二次型相似于 $x^2 - x z + y^2 + 3 z^2$。

(c) 证明 $Cls(O) = {[O], [I_2]}$，其中 $I_2 = 2 O + frac(1,2)(1 + 2i + j) O$。[提示：参见例 17.6.3。]在此过程中，证明
$T(2) = mat(1, 3; 2, 0)$。

(d) 暂停一下，证明 $O_2 := O_L(I_2)$ 满足 $\# O_2^times = 6$，且其相关联的三元二次型为 $x^2 - x y - x z + y^2 + y z + 4 z^2$。

(e) $M_2(O)$ 对海克算子代数有两个特征子空间：一个由模形式 $e$ 张成，且对所有 $p n o t d i v i d e s 11$ 都有 $T(p)(e) = (p + 1)e$；另一个由模形式 $f$ 张成，且 $T(2)(f) = -2 f$。

(f) 通过计算类数，验证当 $tr(T(2)) = 1$ 时的迹公式 (41.5.9)。

[在 $S_2(Gamma_0(11))$ 中存在唯一的归一化权为 $2$、级为 $11$ 的尖点形式 $f$，满足
$f(q) = q p r o d_(n=1)^infinity (1 - q^n)^2 (1 - q^(11n))^2 = q - 2q^2 - q^3 + dots = sum_(n=1)^infinity a_n q^n$；
它与这里的 $f$ 相匹配，即对所有 $11 n o t d i v i d e s n$，均有 $T(n) f = a_n f$。]]

#exer("41.8")[令 $O(3,5)$ 为约化判别式为 $15$、级为 $5$ 的艾希勒序（位于约化判别式为 $5$ 的四元数代数 $B$ 中）；类似地，令 $O(5,3)$ 为级为 $3$、约化判别式为 $15$ 的艾希勒序。

(a) 证明 $\# Cls(O(3,5)) = \# Cls(O(5,3)) = 2$。

(b) 证明对于这两个序，勃兰特矩阵 $T(2)$ 都有唯一一个特征值为 $-1$ 的特征向量。尽可能地证明该特征向量对两个序的所有 $T(n)$ 都具有相同的特征值。]

#exer("41.9")[我们来看一个不局限于极大序的勃兰特矩阵例子。令 $B = (-1, -1)_(bb(Q))$，并令
$O = bb(Z) chevron.l 2i, 2j chevron.r = bb(Z) plus bb(Z)(2i) plus bb(Z)(2j) plus bb(Z)(4i j)$。

(a) 证明 $O$ 是一个序，且 $discrd(O) = N = 64$。

(b) 计算得 $\# Cls(O) = 4$。

(c) 在勃兰特矩阵 $T(n)$ 的作用下，证明有 $3$ 个不可约因子，其维数分别为 $1, 1, 2$。在特征函数基底下，将两个一维因子识别为：
$(1, 1, 1, 1) arrow.l.r e(q) := frac(1,24) + sum_(n=1)^infinity sigma^*(n) q^n$
以及
$(1, -1, -1, 1) arrow.l.r e_chi(q) := frac(1,24) + sum_(n=1)^infinity sigma^*(n) chi(n) q^n$，

其中现在
$sigma^*(n) := sum_(d | n, d " 为奇数") d$
且 $chi(n) = (frac(-1,n))$。

[二维空间以 $(1, 0, 0, -1)$、$(0, 1, -1, 0)$ 为基，对应于 $f_1, f_2$；对所有素数 $p$，都有 $a_p(f_1) = a_p(f_2)$，且
$f_i = q + 2q^5 - 3q^9 - 6q^13 + 2q^17 + dots$，

它们对应于椭圆曲线 $E : y^2 = x^3 + x$ 的同源类，该曲线的导数为 $64$。]]
