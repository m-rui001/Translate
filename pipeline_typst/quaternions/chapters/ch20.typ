#import "../style.typ": *


= 第20章　整数表示理论

在本章中，我们考虑前面各章稍微更一般的框架：把格视为投射模，并将其与整数意义下的可逆性和表示理论联系起来。

== 20.1　▷投射性、可逆性与表示理论

设 $R$ 是一个戴德金整环，分式域为 $F = "Frac"(R)$。有限生成投射 $R$-模在全文中一直发挥着重要作用；现在我们希望在序的背景下理解它们。

为此，设 $B$ 是有限维 $F$-代数，且 $O s u b e B$ 是一个 $R$-序。左 $O$-格 $M$ 是一个作为左 $O$-模的 $R$-格；也就是说，$M$ 是有限生成的投射（局部自由）$R$-模，并且带有左 $O$-模结构。右边的定义类似。

若左（或右）$O$-格 $M$ 是某个自由左（或右）$O$-模的直和项，则称其为投射的。$B$ 中格的投射性与可逆性之间的关系如下（定理 20.3.3）。

#thm("20.1.1")[设 $I s u b e B$ 是一个 $R$-格。则 $I$ 可逆，当且仅当 $I$ 作为左 $O_L(I)$-模以及作为右 $O_R(I)$-模都是投射的。]

如果需要，也可以将左可逆性与右可逆性区分开来；不过在四元数的情形中，由于标准对合，它们实际上是等价的（主定理 20.3.9）。

鉴于我们为理解可逆格所作的努力，人们或许会认为定理 20.1.1 已经涵盖了全部内容。然而，仍有两个问题。首先，可能存在并非格的有限生成（投射）$O$-模，而它们对于序 $O$ 具有重要的结构作用。其次，也是较为微妙的一点：可能存在 $I s u b e B$，它作为左 $O$-模是投射的，但 $O_L(I) sup O$；换言之，这样的格在更大的序上可逆，尽管它们作为较小序上的模仍然具有良好的性质。

== 20.1　▷投射性、可逆性与表示理论

#ex("20.1.2")[设
$
O := mat(bb(Z), bb(Z); p bb(Z), bb(Z)) s u b e B := M_2(bb(Q))
$
是由如下整矩阵组成的序：它们模某个素数 $p$ 后为上三角矩阵。我们将展示上述两个问题确实都会出现。首先，把 $O$ 看作左 $O$-模，有分解
$
O = O mat(1, 0; 0, 0) oplus O mat(0, 0; 0, 1)
  = mat(bb(Z), 0; p bb(Z), 0) oplus mat(0, bb(Z); 0, bb(Z))
$
并且
#eqn("20.1.3")[$O tilde.eq binom(bb(Z), p bb(Z)) oplus binom(bb(Z), bb(Z)) =: I_1 oplus I_2.$]

两个左 $O$-模 $I_1,I_2$ 显然都是投射的，而且它们不同构：直观地说，一个同构必须是左乘某个与 $O$ 的乘法交换的 $2 times 2$ 矩阵，而这样的矩阵必定是标量矩阵。更精确地，设 $phi in "Hom"_O(I_1,I_2)$ 是左 $O$-模的同构。扩张标量后，有
$
bb(Q) I_1 = bb(Q) I_2 = bb(Q)^2 =: V,
$
而 $phi$ 的扩张给出 $B$-模 $V$ 的一个自同构，其中 $B = M_2(bb(Q)) = "End"_(bb(Q))(V)$；因此它与 $B$ 的作用交换，从而是中心的。也就是说，$phi$ 是一个标量矩阵，这显然不可能。

格 $I = M_2(bb(Z))$ 作为格是可逆的，因为它本身就是一个序（！）；它是一个双边分式 $O$-理想，但并非饱和的。我们断言 $I$ 也是一个投射 $O$-模：这是因为作为左 $O$-模，
$
M_2(bb(Z)) tilde.eq I_2^(oplus 2),
$
所以 $M_2(bb(Z))$ 同构于 $O^(oplus 2)$ 的一个直和项。]

在本章中，我们将用序的表示理论语言建立模的一些基本术语。在域上的代数情形中，我们定义了雅各布森根，以此衡量代数不是半单代数的程度。类似地，对于每个环 $A$，我们将雅各布森根 $rad A$ 定义为 $A$ 的所有极大左理想的交：它再次衡量左不可分解模不是单模的程度。$rad A$ 具有左右对称性；事实上，$rad A s u b e A$ 是一个双边 $A$-理想。

在局部情形中，雅各布森根发挥着关键作用。设 $R$ 是一个完备离散赋值环，其唯一极大理想为 $frak(p)$。那么 $frak(p) = rad O$，因为它就是极大理想。此外，我们将看到 $frak(p) O s u b e rad O$，因而 $O slash rad O$ 是一个有限维半单 $k$-代数。$O$-模的许多结构都反映在商 $O slash rad O$ 上模的结构中（见引理 20.6.8）。

#rem("20.1.4")[一般而言，在表示理论中，为了研究一个群在某种对象（向量空间、单纯复形等）上的作用，人们会引入某种群环，并研究这个环上的模。主要任务便是对这些模进行分类。例如，设 $R$ 是一个戴德金整环，$F = "Frac"(R)$，且 $O$ 是有限维 $F$-代数 $B$ 中的一个 $R$-序。$O$ 的有限生成整数表示是指一个有限生成 $O$-模，并且它作为 $R$-模是投射的（特别地，它是 $R$-无挠的）。$O$ 的整数表示相当复杂！然而，整数表示理论是数论、交换代数与线性代数的优美结合。在第 20.6 节中，当 $R$ 是离散赋值环时，我们将看到其中的一些基本要素；而在下一章第 21.4 节中，我们将证明遗传序具有整洁的整数表示理论。关于这一主题的更多内容，见 Reiner 的综述 [Rei70, Rei76]，以及 Curtis–Reiner 的鸿篇巨著 [CR81, CR87]。]

== 20.2　投射模

由于我们将在若干不同的环上使用这一概念，先从更一般的情形开始：设 $A$ 是一个环（不一定交换，但含有 $1$）。关于投射模及相关主题的介绍，见 Lam [Lam99, §2]、Curtis–Reiner [CR81, §2] 以及 Berrick–Keating [BK2000, §2]。

#defn("20.2.1")[设 $P$ 是有限生成左 $A$-模。如果 $P$ 是某个自由左 $A$-模的直和项，则称 $P$ 作为左 $A$-模是投射的。]

有限生成自由模是投射的。下述命题说明了投射性的基本地位。

#prop("20.2.2")[设 $P$ 是有限生成左 $A$-模。则下列条件等价：

(1) $P$ 是投射的；

(2) 存在有限生成左 $A$-模 $Q$，使得 $P oplus Q$ 是自由左 $A$-模；

(3) 每个满同态 $f : M arrow.r P$（左 $A$-模之间）都有一个分裂 $g : P arrow.r M$，即 $f compose g = id_P$；

(4) 每个左 $A$-模图表
$
P arrow.r^q M
$
$
M arrow.r^f N
$
$
0
$
其中底行正合，都可以按所示方式延拓，并且 $p = f compose q$；

(5) $"Hom"_A(P, -)$ 是一个（右）正合函子。]

*证明.* 见 Lam [Lam99, Chapter 2]。在条件 (5) 中，给定短正合列
$
0 arrow.r Q arrow.r M arrow.r N arrow.r 0,
$
函子 $"Hom"_A(P,-) $ 总是左正合的，因此
#eqn("20.2.3")[$0 arrow.r "Hom"_A(P,Q) arrow.r "Hom"_A(P,M) arrow.r "Hom"_A(P,N)$]
是正合的；$P$ 投射的条件是 $"Hom"_A(P,-) $ 右正合，因此完整的序列
#eqn("20.2.4")[$0 arrow.r "Hom"_A(P,Q) arrow.r "Hom"_A(P,M) arrow.r "Hom"_A(P,N) arrow.r 0$]
是短正合列。$square$

*20.2.5.* 有限直和 $P = oplus_i P_i$（其中 $P_i$ 是有限生成 $A$-模）是投射的，当且仅当每个直和项 $P_i$ 都是投射的：事实上，函子 $"Hom"_R(P,-) $ 自然同构于 $oplus_i "Hom"_R(P_i,-)$，所以应用命题 20.2.2 的条件 (5) 即得结论。

*20.2.6.* 将命题 20.2.2(5) 局部化，并利用一个序列正合当且仅当它在局部正合这一事实（习题 20.1(a)），我们得到：$P$ 作为左 $O$-模是投射的，当且仅当对 $R$ 的所有素理想 $frak(p)$，$P_frak(p)$ 作为左 $O_frak(p)$-模是投射的。

#defn("20.2.7")[左 $O$-格是一个作为左 $O$-模的 $R$-格 $M$。

右边的定义类似。]

*20.2.8.* 若对 $R$ 的所有素理想 $frak(p)$，都有
$
M_frak(p) tilde.eq O_frak(p)^(oplus r)
$
作为左 $O_frak(p)$-模，则称左 $O$-格 $M$ 是秩 $r ge 1$ 的局部自由模。由 20.2.5 和 20.2.6 可知，局部自由的 $O$-格是投射的。

== 20.3　投射模与可逆格

现在设 $R$ 是一个诺特整环，$F := "Frac"(R)$；设 $B$ 是有限维 $F$-代数，且 $O s u b e B$ 是一个 $R$-序。

如下所示，在保持投射性的同时，可以扩张模的基环。

#lem("20.3.1")[设 $O s u b e O'$ 是 $B$ 中的 $R$-序，且 $M$ 是一个左 $O'$-格。如果 $M$ 作为左 $O$-模是投射的，那么 $M$ 作为左 $O'$-模也是投射的。]

*证明.* 假设 $M$ 作为左 $O$-模是投射的；于是对某个 $r ge 0$，有
$
M oplus N tilde.eq O^r.
$
与 $O'$ 作张量积，得到
#eqn("20.3.2")[$(O' otimes_O M) oplus (O' otimes_O N) tilde.eq (O')^r.$]
由于乘法给出左 $O'$-模同构
$
O' otimes_O M arrow.r O'M tilde.eq M,
$
结论随即成立。（更一般的情形见 Harada [Har63a, Lemma 1.3]。）$square$

在交换情形中，$R$-格 $a s u b e F$ 作为 $R$-模可逆，当且仅当 $a$ 作为（左、右）$R$-模是投射的。在这一更一般的背景下，也有类似结论。

#thm("20.3.3")[设 $I s u b e B$ 是一个 $R$-格。

(a) $I^(-1) I = O_R(I)$，当且仅当 $I$ 作为左 $O_L(I)$-模是投射的；而
$ I I^(-1) = O_L(I) ，$当且仅当 $I$ 作为右 $O_R(I)$-模是投射的。]

由此得到以下结论：

(b) 当且仅当 $I$ 可逆（作为 $R$-格）时，$I$ 才既是左 $O_(L(I))$-模投射的，也是右 $O_(R(I))$-模投射的。

定理 20.3.3 中 (a) 与 (b) 的区别，在于两个乘积之间的相容性。

*证明.* 先证明 (a)。为证蕴含方向，设 $I^(-1) I = O_(R(I))$；于是存在 $alpha_i in I$ 和 $alpha_i^* in I^(-1)$，使得 $sum_i alpha_i^* alpha_i = 1$。必要时令某些 $alpha_i^* = 0$，即可扩充 $alpha_i$ 的集合，使其生成 $I$ 作为左 $O_(L(I))$-模。定义满射

#eqn("20.3.4")[$f: M = op("⨁")_i O_(L(I)) e_i arrow.r I, quad e_i mapsto alpha_i.$]

考虑映射

$g: I arrow.r M, quad beta mapsto sum_i beta alpha_i^* e_i.$

此映射有定义，因为对所有 $beta in I$，都有 $beta alpha_i^* in I I^(-1)$；并且一如既往，$I I^(-1) I subset.eq I$，故 $I I^(-1) subset.eq O_(L(I))$。映射 $g$ 是 $f$ 的一个截面，因为

$(f compose g)(beta) = sum_i beta alpha_i^* alpha_i = beta sum_i alpha_i^* alpha_i = beta.$

因此 $I$ 是 $M$ 的直和项，故 $I$ 是左 $O_(L(I))$-模投射的。

接下来证明反向蕴含。存在非零的 $r in I sect R$（习题 9.2），所以为证明 $I$ 左可逆，可以用 $r^(-1)I$ 替换 $I$，从而不妨设 $1 in I$。仿照上面的论证，令 $alpha_i$ 生成 $I$ 作为左 $O_(L(I))$-模，并考虑满射 $f: M = op("⨁")_i O_(L(I))e_i arrow.r I$，其中 $e_i mapsto alpha_i$。由于 $I$ 是左 $O_(L(I))$-模投射的，此映射有一个截面 $g: I arrow.r M$；设 $g(1) = (alpha_i^*)_i$，其中 $alpha_i^* in O_(L(I))$；则

#eqn("20.3.5")[$(f compose g)(1) = 1 = sum_i alpha_i^* alpha_i.$]

对所有 $beta in I$，都有 $g(beta) = (beta alpha_i^*)_i in M$，所以对所有 $i$，$beta alpha_i^* in O_(L(I))$；因此对所有 $alpha, beta in I$，都有 $beta alpha_i^* alpha in O_(L(I))I subset.eq I$，由定义可知 $alpha_i^* in I^(-1)$。于是由式 (20.3.5) 得 $1 in I^(-1)I$，从而

$O_(R(I)) subset.eq I^(-1) I O_(R(I)) = I^(-1)I subset.eq O_(R(I))$

故等号成立。

对于 (b)，反向蕴含由 (a) 得出；而相容性方向的正向蕴含由命题 16.5.8 得出。□

#rem("20.3.6")[定理 20.3.3 的证明遵循了投射模的一个引理，有时称为对偶基引理：参见 Lam [Lam99, (2.9)]、Curtis–Reiner [CR81, (3.46)] 或 Faddeev [Fad65, Proposition 18.2]。]

*20.3.7.* 设 $O, O' subset.eq B$ 是 $R$-序。$R$ 上的一个 $O, O'$-双模，是一个阿贝尔群 $M$，它具有左 $O$-模结构和右 $O'$-模结构，并且左右两侧的 $R$ 作用相同（即 $R$ 作用于中心，所以对所有 $r in R$ 和 $m in M$，都有 $r m = m r$）。$R$-格 $I subset.eq B$ 是一个 $R$ 上的 $O_(L(I)), O_(R(I))$-双模。

当定理 20.3.3(b) 中的等价条件成立时，我们称 $I$ 是 $R$ 上的 $O_(L(I)), O_(R(I))$-双模投射的。

#rem("20.3.8")[在定理 20.3.3 中，我们只考察了作为其左右序上的模的 $R$-格 $I$（也就是说，只考察了饱和的分式 $O, O'$-理想），原因已在 16.5.18 中解释。

虽然可逆性的讨论需要采用这种方式，但 $R$-格 $I$ 也可能是左 $O$-模投射的，却仍有 $O s u b s e t n e q O_(L(I))$：例如，若 $O$ 是一个遗传序（见第 21 章），且真包含于一个极大序 $O s u b s e t n e q O'$ 中，则 $O'$ 是左 $O$-模投射的。

这或许显得有些复杂；令人欣慰的是，对于四元数代数，所有单侧的概念都彼此等价。我们回顾主定理 16.7.7 中的等价关系，并在此基础上继续讨论。]

#thm("20.3.9", title: [主定理])[$R$ 是戴德金整环，$B$ 是 $F = F r a c R$ 上的四元数代数，且 $I subset B$ 是一个 $R$-格。则下列条件等价：

(ii) $I$ 可逆；
(iii) $I$ 左可逆；
(iii′) $I$ 右可逆；
(v) $I$ 是左 $O_(L(I))$-模投射的；以及
(v′) $I$ 是右 $O_(R(I))$-模投射的。]

*证明.* 等价关系 (ii) $le>$ (ii′) $le>$ (iii) 来自主定理 16.7.7（已在引理 16.7.5 中证明）。定理 20.3.3(a) 给出 (v) $arrow.r.double $ (iii) 以及 (v′) $arrow.r.double$ (iii′)，而定理 20.3.3(b) 给出 (ii) $arrow.r.double$ (v), (v′)。□

#ex("20.3.10")[再考虑例 16.5.12。格 $I$ 满足 $O_(L(I)) = O_(R(I)) = O$（因此具有饱和的 $O, O$-双模结构），但 $I$ 不可逆；由主定理 20.3.9 可知，$I$ 既不是左 $O$-模投射的，也不是右 $O$-模投射的。]

== 20.4　雅各布森根

在继续分析序之前，我们先暂停一下，将第 7.2 节和第 7.4 节中关于代数的一些概念推广到环。我们遵循 Reiner [Rei2003, §6a]；另见 Curtis–Reiner [CR81, §5]。

以下始终设 $A$ 是一个环（不必交换，但有单位元）。

#defn("20.4.1")[设 $M$ 是左 $A$-模。若 $M ne {0}$，且 $M$ 不含除 ${0}$ 和 $M$ 以外的任何 $A$-子模，则称 $M$ 不可约或简单。若在 $M = M_1 oplus M_2$ 且 $M_1, M_2$ 为左 $A$-模时，必有 $M_1 = {0}$ 或 $M_2 = {0}$，则称 $M$ 不可分解。]

*20.4.2.* 我们推广引理 7.2.7。若 $I$ 是 $A$ 的极大左理想，则 $A/I$ 是一个简单 $A$-模。反之，若 $M$ 是一个简单 $A$-模，则对任意非零的 $x in M$，都有 $A x = M$；因此 $M tilde.eq A/I$，其中

$I = ann(x) := {alpha in A : alpha x = 0}.$

#defn("20.4.3")[雅各布森根 $rad A$ 是所有极大左理想的交。若 $rad A = {0}$，则称环 $A$ 为雅各布森半单的。]

#lem("20.4.4")[雅各布森根 $rad A$ 是所有简单左 $A$-模的湮灭子之交；$rad A subset.eq A$ 是一个双边 $A$-理想。]

*证明.* 引理 7.4.5 和推论 7.4.6 的证明经适当修改后，同样适用。□

#ex("20.4.5")[若 $A$ 是交换局部环，则 $rad A$ 是 $A$ 的唯一极大理想。]

#ex("20.4.6")[设 $R$ 是完备离散赋值环，其极大理想为 $p = rad R$。令 $F = F r a c R$，并设 $D$ 是 $F$ 上的除代数。令 $O subset.eq D$ 为赋值环，即唯一的极大 $R$-序（命题 13.3.4）。由 13.3.10，$O$ 有唯一的双边理想 $P$，所以 $rad O = P$。]

#lem("20.4.7")[$A / rad A$ 是雅各布森半单的。]

*证明.* 令 $J = rad A$。由于对每个简单左 $A$-模 $M$ 都有 $J M = {0}$，我们可以将每个这样的 $M$ 看成简单左 $A/J$-模。现在设 $alpha in A$ 满足 $alpha + J in rad(A/J)$；则 $(alpha + J)M = {0}$，因此 $alpha M = {0}$，从而 $alpha in J$。所以 $rad(A/J) = {0}$，且 $A/J$ 是雅各布森半单的。□

#lem("20.4.8")[$rad A = {beta in A : 1 - alpha_1 beta alpha_2 in A^times text(" 对所有 ") alpha_1, alpha_2 in A text(" 均成立")}.$]

*证明.* 见习题 20.6。□

#cor("20.4.9")[$rad A$ 是所有极大右理想的交。]

*证明.* 引理 20.4.8 给出了 $rad A$ 的一个左右对称刻画。□

#cor("20.4.10")[若 $phi: A arrow.r A'$ 是满环同态，则 $phi(rad A) subset.eq rad A'$，并且诱导出一个满同态 $A/rad A arrow.r A'/rad A'$。]

*证明.* 设 $beta in rad A$，且 $alpha'_1, alpha'_2 in A'$；由于 $phi$ 是满射，存在原像 $alpha_1, alpha_2 in A$。由引理 20.4.8，$1 - alpha_1 beta alpha_2 in A^times$，且

$phi(1 - alpha_1 beta alpha_2) = 1 - alpha'_1 phi(beta) alpha'_2 in A'^times,$

故由同一引理可知 $phi(beta) in rad A'$。□

*20.4.11.* 设 $I subset.eq A$ 是一个双边 $A$-理想。

(a) 若 $A/I$ 是雅各布森半单的，则 $rad A subset.eq I$。

(b) 若 $I subset.eq rad A$，则 $(rad A)/I = rad(A/I)$。

*证明.* 有一个满射 $phi: A arrow.r A/I$。对于 (a)，由推论 20.4.10 得 $phi(rad A) subset.eq rad(A/I) = {0}$，所以 $rad A subset.eq I$。对于 (b)，由满射可得 $rad(A)/I subset.eq rad(A/I)$；再将 (a) 应用于 $(A/I)/(rad(A)/I)$，便得到 $rad(A/I) subset.eq rad(A)/I$。□

#lem("20.4.12", title: [中山引理])[设 $M$ 是一个有限生成左 $A$-模，且 $(rad A)M = M$。则 $M = {0}$。]

*证明.* 若 $M ne {0}$，取 $x_1, dots, x_n$ 为 $M$ 作为左 $A$-模的一组极小生成元。由于 $x_1 in M = (rad A)M$，可写为

$x_1 = beta_1 x_1 + dots + beta_n x_n$

其中 $beta_i in rad A$。但 $1 - beta_1 in A^times$，所以生成元 $x_1$ 是冗余的，矛盾。□

#cor("20.4.13")[设 $M$ 是有限生成左 $A$-模，且 $N subset.eq M$ 是一个子模，满足 $N + (rad A)M = M$。则 $N = M$。]

*证明.* 由假设，$M/N$ 是有限生成的，并且 $(rad A)(M/N) = M/N$；因此由中山引理，$M/N = {0}$，故 $M = N$。□

#lem("20.4.14")[设 $I$ 是 $A$ 的一个极大双边理想，则 $I$ 包含 $rad A$。]

*证明.* 若 $I$ 不包含 $rad A$，则 $I + rad A$ 是一个包含 $rad A$ 且真包含 $I$ 的双边理想。由于 $I$ 极大，必有 $I + rad A = A$。由中山引理的推论，得到 $I = A$，矛盾。□

== 20.5　局部雅各布森根

现在设 $R$ 是完备离散赋值环，其分式域为 $F = F r a c R$，极大理想为 $p = rad R$，剩余域为 $k = R/p$。设 $B$ 是有限维 $F$-代数，且 $O subset.eq B$ 是一个 $R$-序。

在此情形下，我们可以通过拉回如下刻画雅各布森根。

#thm("20.5.1")[令 $phi: O arrow.r O/p O$ 为模 $p$ 约化映射。则

$rad O = phi^(-1)(rad(O/p O)) supset.eq p O,$

且对某个 $r > 0$，有 $(rad O)^r subset.eq p O$。]

*证明.* 见 Reiner [Rei2003, Theorem 6.15]。□

#cor("20.5.2")[$O/rad O$ 是一个（有限维）半单 $k$-代数。]

*证明.* 由于 $rad O supset.eq p O$，我们得出 $O/p O$ 是一个 $k$-代数；由 20.4.7，它是雅各布森半单的，因此由引理 7.4.2 可知它是半单的。□

#defn("20.5.3")[若双边理想 $J subset.eq cal(O)$ 满足对某个 $r > 0$ 有 $J^r subset.eq p cal(O)$，则称 $J$ 是拓扑幂零的。]

#rem("20.5.4")[序 $cal(O)$ 作为自由 $R$-模，具有由 $R$ 上的 $p$-进拓扑诱导的自然拓扑；$J$ 是拓扑幂零的，当且仅当在此拓扑中 $J^r arrow.r {0}$。]

#cor("20.5.5")[设 $I subset.eq cal(O)$ 是双边理想。则下列条件等价：
(a) $I subset.eq rad cal(O)$；
(b) 对某个 $r > 0$，有 $I^r subset.eq rad cal(O)$；以及
(c) $I$ 是拓扑幂零的。]

*证明.* 参见 Reiner [Rei2003, Exercise 39.1, Exercise 6.3]。□


== 20.6　整表示理论

我们继续使用记号：$R$ 是完备离散赋值环。现在转向整表示理论中的一些概念。在这一局部情形中，$cal(O)$ 的表示理论（以 $cal(O)$-模的观点来看）与商 $cal(O)/p cal(O)$ 的表示理论之间存在紧密联系；后者是一个有限维的 $k$-代数，因为 $cal(O)$ 是有限生成的 $R$-模。

*20.6.1.* 回忆一下，$B$ 在 $F$ 上的一个表示等同于一个左 $B$-模。若 $M$ 是有限生成的左 $cal(O)$-模，则 $V := M tensor_R F$ 是一个左 $B$-模，而 $M subset.eq V$ 是一个 $R$-格。$M$ 的一个 $cal(O)$-超模是满足 $V supset.eq M' supset.eq M$ 的左 $cal(O)$-模 $V$。

下述结果是基础性的。

#thm("20.6.2", title: [克鲁尔–施密特])[每个有限生成的左 $cal(O)$-模 $M$ 都可以表示为不可分解模的有限直和；这些不可分解模由 $M$ 唯一确定，除去 $cal(O)$-模同构与重新排序外没有其他不确定性。]

*证明.* 由于 $M$ 在 $R$ 上有限生成，所以它本身是诺特模，因而将 $M$ 分解为直和项的过程必然终止。关于第二部分（唯一性）的证明思路，参见 Curtis–Reiner [CR81, (6.12)] 或 Reiner [Rei2003, §6, Exercise 6]。□


#cor("20.6.3")[设
$M = M_1 plus ... plus M_r$
是有限生成不可分解左 $cal(O)$-模的一个分解，并设 $N subset.eq M$ 是一个直和项。则对于某个子集 ${i_1, ..., i_s} subset.eq {1, ..., r}$，有
$N tilde.eq M_(i_1) plus ... plus M_(i_s)$。]

*证明.* 由假设，我们可以写成
$M = N plus N'$，
其中 $N'$ 是有限生成的左 $cal(O)$-模。根据克鲁尔–施密特定理（定理 20.6.2），若将 $N,N'$ 写成不可分解模的直和，结论即得。□


*20.6.4.* 我们在 7.2.19 中看到，幂等元控制着 $F$-代数 $B$ 分解为不可分解左 $B$-模。相同的论证表明，序的分解
#eqn("20.6.5")[$cal(O) = P_1 plus ... plus P_r$ \ $  $]
为不可分解左 $cal(O)$-模的直和，对应于幂等元分解
$1 = e_1 plus ... plus e_r$，
其中 $e_i$ 是一组完备的本原正交幂等元。此外，每个 $P_i = cal(O)e_i$ 都是投射不可分解左 $cal(O)$-模。

反过来，若 $P$ 是有限生成的投射不可分解左 $cal(O)$-模，则对某个 $i$ 有 $P tilde.eq P_i$：取一组生成元，我们得到一个满射的 $cal(O)$-模同态
$cal(O)^r arrow.r P$，
而由于 $P$ 是投射模，我们有 $P subset.eq cal(O)^r$ 是一个直和项，因此推论 20.6.3 适用。

因此，若 $P$ 是一个投射左 $cal(O)$-格，则
$P tilde.eq P_1^(n_1) plus ... plus P_r^(n_r)$，
其中对 $i = 1, ..., r$ 有 $n_i ge 0$。

*20.6.6.* 将一个序分解为投射不可分解模，是记录其他序的一种简便方法，如下所示。我们稍微扩展记号：对于每个左 $cal(O)$-子模 $M subset.eq B$，定义
$cal(O)_L(M) := { alpha in B : alpha M subset.eq M }$。

取 (20.6.5) 中的 $cal(O)$ 的一个分解；由于每个 $P_i$ 都是左 $cal(O)$-模，扩张标量后它是左 $B$-模，所以
$cal(O)_L(P_i) = cal(O)$。 #eqn("20.6.7")[]

现在设 $I subset.eq B$ 是一个 $R$-格，满足 $cal(O) subset.eq cal(O)_L(I)$，并且作为 $cal(O)$-模是投射的。根据 20.6.4，将 $I$ 看作左 $cal(O)$-模，我们有左 $cal(O)$-模同构
$varphi: I arrow.r P_1^(n_1) plus ... plus P_r^(n_r)$
其中 $n_i ge 0$。我们断言
$cal(O)_L(I) = union_(n_i > 0) cal(O)_L(P_i)$。

事实上，$alpha I subset.eq I$ 当且仅当
$varphi(alpha I) = alpha varphi(I) subset.eq varphi(I)$，
因为 $varphi$ 是一个 $cal(O)$-模同态，所以它延拓为一个 $B$-代数同态；最后，根据 (20.6.7)，
$alpha varphi(I) subset.eq varphi(I)$
当且仅当对所有满足 $n_i > 0$ 的 $i$ 有 $alpha P_i subset.eq P_i$。

现在我们将 $cal(O)$ 的分解与 $cal(O)/p cal(O)$ 的分解联系起来。

#lem("20.6.8")[设 $J = rad cal(O)$。映射
$I mapsto I/J I$
在有限生成投射不可分解左 $cal(O)$-模的同构类与有限维单左 $cal(O)/J$-模的同构类之间给出一个双射。]

*证明.* 证明需要对幂等元作一些细致处理，但除此之外是直接的——因此这是一个很好的习题（习题 20.7）。□


#cor("20.6.9")[若 $I$ 是投射不可分解模，则 $J I subset.eq I$ 是 $I$ 的唯一极大 $cal(O)$-子模。]

*证明.* 根据引理 20.6.8，由于 $I$ 是不可分解的，$I/J I$ 是单模，所以 $J I$ 是唯一的极大子模。若 $I' subset.eq I$ 是另一个极大 $cal(O)$-子模，则
$J I + I' = I$，
由中山引理可得 $I' = I$，矛盾。□


我们以序上的模的合成列结束在完备离散赋值环 $R$ 上的局部研究。

#defn("20.6.10")[设 $M$ 是一个 $cal(O)$-格。$M$ 的一个合成列是严格递减的序列
$M = M_0 supset.eq M_1 supset.eq M_2 supset.eq ...$
满足
$intersection_(i=1)^infinity M_i = {0}$，
并且每个合成因子 $M_i/M_(i+1)$ 都是单 $cal(O)$-模。

合成列的长度是满足 $M_r = {0}$ 的最大整数 $r$（若其存在；此时称该合成列是有限的）；否则长度为 $infinity$。]

*20.6.11.* 若 $M$ 有有限合成列，则其长度 $e l l(M)$ 是良定义的，与所取合成列无关。例如，取 $R = F$ 且 $cal(O) = B$，有限生成的 $B$-模是有限维 $F$-向量空间，所以每个合成列都是有限的，并且每个 $B$-模 $V$ 都有良定义的长度 $e l l(V)$。

*20.6.12.* 设 $N subset.eq M$ 是一个极大 $cal(O)$-子模。我们断言 $J M subset.eq N$。否则，由极大性有
$N + J M = M$，
于是由中山引理（推论 20.4.13）得到 $N = M$，矛盾。

== 20.7　稳定类群与消去

为了结束本章，我们应用上述结果，并考虑构造理想类群的另一种方式；关于本节主题的进一步参考，见 Curtis–Reiner [CR87, §§49–51] 或 Reiner [Rei2003, §38]。

设 $R$ 是一个戴德金整环，分式域为 $F$。

*20.7.1.* 回忆一下，群 $Cl R$ 记录分式理想的类，或者在此处更相关地说，记录秩为 $1$ 的投射模的同构类。下面是另一种观察 $Cl R$ 上群运算的方式：给定两个这样的分式理想 $a,b$（按同构计），存在一个 $R$-模同构
$a plus b tilde.eq_R R plus a b$，
并且由 9.3.10，该同构唯一确定 $a b$ 的类。

现在我们在非交换情形中考虑与 20.7.1 类似的构造。设 $B$ 是一个单 $F$-代数，且 $cal(O) subset.eq B$ 是一个 $R$-序。我们从一个技术性引理开始。

#lem("20.7.2", title: [弱逼近])[设 $I$ 是局部主左分式 $cal(O)$-理想，且 $a subset.eq R$ 是一个理想。则存在 $beta in B^times$，使得 $I beta subset.eq cal(O)$，并且对所有满足 $p | a$ 的 $p$，有
$(I beta)_p = cal(O)_p$。 #eqn("20.7.3")[]]

*证明.* 对每个素理想 $p$，我们有
$I_p = cal(O)_p alpha_p$，
其中 $alpha_p in B_p^times$。由于 $F$ 在 $F_p$ 中稠密，存在
$beta in (cal(O) : I)_R$，
使得对所有满足 $p | a$ 的 $p$，有
$alpha_p beta_p equiv 1 mod (p cal(O)_p)$。
由范数可知 $beta in B^times$。令
$mu_p := alpha_p beta_p$，
则
$mu_p - 1 in p cal(O)_p supset.eq rad cal(O)_p$
（由定理 20.5.1），所以由引理 20.4.8 有
$mu_p in cal(O)_p^times$。因此对所有满足 $p | a$ 的 $p$，有
$(I beta)_p = cal(O)_p$。□


#prop("20.7.4")[若 $I,I' subset.eq B$ 是局部主左分式 $cal(O)$-理想，则存在一个局部主左分式 $cal(O)$-理想 $J$ 以及左 $cal(O)$-模同构
$I plus I' tilde.eq J plus cal(O)$。 #eqn("20.7.5")[]]

*证明.* 不失一般性，我们可以假设 $I,I' subset.eq cal(O)$。于是有左 $cal(O)$-模的正合序列
$0 arrow.r I o v e r s e t(varphi)arrow.r cal(O) arrow.r cal(O)/I arrow.r 0$
以及
$0 arrow.r I' o v e r s e t(varphi')arrow.r cal(O) arrow.r cal(O)/I' arrow.r 0$。

模 $cal(O)/I$ 是一个 $R$-挠模，被（非零）$R$-理想
$a = [cal(O) : I]_R$
湮灭；类似地，模 $cal(O)/I'$ 被
$a' = [cal(O) : I']_R$
湮灭。由弱逼近（引理 20.7.2），用 $I' beta$ 替换 $I'$ 后，我们可以假设对所有满足 $p | a$ 的 $p$ 有
$I'_p = cal(O)_p$，
从而 $a,a'$ 互素。于是对 $R$ 的每个素理想 $p$，或者
$(cal(O)/I)_p = {0}$，
因此 $varphi_p$ 是满射；或者相应地 $varphi'_p$ 是满射。

现在考虑左 $cal(O)$-模同态
$varphi + varphi': I plus I' arrow.r cal(O)$，#eqn("20.7.6")[]
它由两个自然包含映射相加得到。我们刚刚证明了对每个素理想 $p$，$(varphi + varphi')_p$ 都是满射，因此 $varphi + varphi'$ 是满射：其余核
$M := "coker"(varphi + varphi')$
满足对所有 $p$ 有 $M_p = {0}$，从而 $M = {0}$。此外，由于 $cal(O)$ 作为左 $cal(O)$-模是投射的，映射 $varphi + varphi'$ 分裂（或者注意到该映射在每个素理想 $p$ 处局部分裂，因而整体分裂，见习题 20.1(b)）。若令
$J := "ker"(varphi + varphi')$，
则得到同构
$I plus I' tilde.eq J plus cal(O)$。 #eqn("20.7.7")[]

最后，我们证明 $J$ 是局部主的。为此，在素理想 $p$ 处局部化，并注意到 $I,I'$ 都是局部主的，所以
$I_p plus I'_p tilde.eq cal(O)_p^(2) tilde.eq J_p plus cal(O)_p$。 #eqn("20.7.8")[]

但是根据克鲁尔–施密特定理（定理 20.6.2）以及习题 20.8，我们可以从两边消去一个 $cal(O)_p$ 的副本！于是得到
$J_p tilde.eq cal(O)_p$
作为左 $cal(O)$-模，因此由引理 17.3.3，$J_p$ 是（右）主理想。□


引理 20.7.9. 设 $I, I' subset.eq O$ 是局部主整左 $O$-理想，并假设对于 $R$ 的每个素理想 $p$，或者 $I_p = O_p$，或者 $I'_p = O_p$。则
$
I oplus I' tilde.eq_O O oplus J, quad "其中" J = I sect I'.
$
此外，写作 $I_p = O_p alpha_p$ 和 $I'_p = O_p alpha'_p$，则
$
J_p = O_p alpha_p alpha'_p = O_p alpha'_p alpha_p.
$

由弱逼近（引理 20.7.2），对于 $I,I'$，总可以在左 $O$-理想的同构意义下安排引理 20.7.9 的假设成立。

*证明.* 由假设，若 $phi, phi'$ 是包含映射 $I,I' arrow.r O$，则如式 (20.7.6) 中的映射 $phi + phi': I oplus I' arrow.r O$ 是满射。我们有
$
ker(phi + phi') = {(alpha, alpha') in I oplus I' : alpha + alpha' = 0} tilde.eq I sect I'
$
其中同构由投影到任一坐标给出，因为 $alpha = -alpha' in I sect I'$。这给出正合列
$
0 arrow.r I sect I' arrow.r I oplus I' arrow.r O arrow.r 0
$
于是如上所述，$I oplus I' tilde.eq J oplus O$，其中 $J = I sect I'$。最后一个断言由如下假设推出：对于每个 $p$，或者 $I_p = O_p$，或者 $I'_p = O_p$；因此 $alpha_p in O_p^times$ 或 $alpha'_p in O_p^times$。□

为了得到定义良好的二元运算，我们需要一个等价关系：当 $J oplus O tilde.eq J' oplus O$ 时，需要将 $J,J'$ 视为相同。但公理所需的 $O$ 的副本开始不断累积，因此我们作如下更一般的定义。

#defn("20.7.10")[设 $J,J' subset.eq B$ 是局部主左 $O$-理想。如果对于某个 $r ge 0$，存在左 $O$-模同构
$
J oplus O^r tilde.eq J' oplus O^r
$
则称 $J$ 与 $J'$ 稳定同构。

记左 $O$-理想 $J$ 的稳定同构类为 $[J]_"St"$，并记 $S t C l O$ 为 $B$ 中左 $O$-理想的稳定同构类所成的集合。]

#prop("20.7.11")[$S t C l O$ 在二元运算 (20.7.5) 下构成一个阿贝尔群，记作
$
[I]_"St" + [I']_"St" = [J]_"St",
$
其单位元为 $[O]_"St"$。]

相应地，我们称 $S t C l O$ 为 $O$ 的稳定类群；它也称为局部自由类群。

*证明.* 该运算是定义良好的：若 $[I_1]_"St" = [I_2]_"St"$，即
$
I_1 oplus O^r tilde.eq I_2 oplus O^r
$
并且 $[I'_1]_"St" = [I'_2]_"St"$ 也成立；若我们对下标为 $1$ 的理想实施二元运算
$
I_1 oplus I'_1 tilde.eq J_1 oplus O
$
并对下标为 $2$ 的理想作同样的运算，则
#eqn("20.7.12")[$J_1 oplus O^(r+r'+1) tilde.eq (I_1 oplus O^r) oplus (I'_1 oplus O^(r'))$]
$
tilde.eq (I_2 oplus O^r) oplus (I'_2 oplus O^(r'))
tilde.eq J_2 oplus O^(r+r'+1),
$
因此 $[J_1]_"St" = [J_2]_"St"$。类似地，可以直接验证该运算满足结合律和交换律，并且 $[O]_"St"$ 是单位元。

最后，我们证明 $S t C l O$ 中存在逆元。设 $I subset.eq O$ 是局部主 $O$-理想。对于 $R$ 的每个素理想 $p$，有
$
I_p = O_p alpha_p
$
其中 $alpha_p in B_p^times$，并且除有限多个 $p$ 外均有 $alpha_p = 1$。令 $I'$ 为满足
$
I'_p = O_p alpha_p^(-1)
$
对所有 $p$ 成立的 $R$-格。则 $I'$ 是一个左分式 $O$-理想，因为这在局部上成立。由弱逼近（引理 20.7.2），存在 $beta in B^times$，使得对于所有满足 $I_p ne O_p$，即满足 $alpha_p ne 1$ 的 $p$，都有
$
(I' beta)_p = O_p.
$
但现在可以按照引理 20.7.9 进行群运算：有 $[I]_"St" + [I']_"St" = [J]_"St"$，其中 $J = I sect I'beta$；并且对于所有 $p$，
$
J_p = O_p alpha_p alpha_p^(-1) beta_p = O_p beta_p.
$
于是 $J = O beta$ 且 $J tilde.eq O$，所以
$
[I]_"St" + [I']_"St" = [O]_"St",
$
故 $I'$ 是逆元。□

#rem("20.7.13")[存在一个与 $S t C l O$ 相关的群，定义如下。设 $A$ 是一个环，令 $P(A)$ 为有限生成投射左 $A$-模在同构下构成的范畴。定义群 $K_0(A)$ 为由对象 $P in P(A)$ 的同构类 $[P]$ 生成的自由阿贝尔群，再模去以下关系所生成的子群：
$
[P oplus P'] = [P] + [P'], quad "其中" P,P' in P(A);
$
等价地，对于每个正合列
$
0 arrow.r P arrow.r Q arrow.r P' arrow.r 0,
$
关系为 $[P] + [P'] = [Q]$，因为这样的正合列分裂。群 $K_0(A)$ 有时称为 $A$ 的投射类群。（群 $K_0(A)$ 是范畴 $P(A)$ 的格洛腾迪克群。）

于是对于 $P,Q in P(O)$，有
$
[P] = [Q] in K_0(O)
$
当且仅当 $P,Q$ 稳定同构 [CR87, Proposition 38.22]。此外，有一个自然映射
$
K_0(O) arrow.r K_0(B)
$
$
[P] mapsto [F tensor_R P],
$
令 $S K_0(O)$ 为其核，称为 $O$ 的约化投射类群。阿贝尔群 $S K_0(O)$ 由形如 $[P]-[Q]$ 的元素生成，其中 $P,Q in P(O)$ 且
$
F tensor_R P tilde.eq F tensor_R Q.
$
最后，有同构 [CR87, Theorem 49.32]
#eqn("20.7.14")[$S t C l O arrow.l.r^(tilde.eq) S K_0(O)$]
$
[I]_"St" mapsto [I] - [O].
$

换言之，在完成了上述所有工作之后——至少对于极大序而言——约化投射类群与稳定类群是一致的。（对于更一般的序，则通过自然的扩张映射 $S t C l O arrow.r S t C l O'$ 与某个极大上序进行比较。）

稳定类群最早由 Swan [Swa60, Swa62] 在这一背景下引入并研究，所考虑的特殊情形是 $O = bb(Z)[G]$，其中 $G$ 是有限群。

#defn("20.7.15")[如果稳定同构蕴含同构，即对于任意局部主左 $O$-理想 $I,I'$，只要对某个 $r ge 0$ 有
$
I oplus O^r tilde.eq I' oplus O^r,
$
就必有 $I tilde.eq I'$，则称 $O$ 具有稳定消去性质（或化简性质）。]

如果我们对局部自由 $O$-模定义稳定同构和消去性质，将得到相同的群和条件，因此稳定消去也称为局部自由消去。

从现在开始，设 $R$ 是一个整体环，$F = "Frac"(R)$，且 $O subset B$ 是四元数代数 $B$ 上的极大 $R$-序。我们回顾第 17.8 节以及类群 $Cl_Omega R$，其中 $Omega subset.eq "Ram" B$ 是分歧的实位所成的集合。

#thm("20.7.16", title: [（弗勒利希–斯旺）])[设 $R = R_S$ 是整体环，$B$ 是 $F$ 上的四元数代数，且 $O subset B$ 是极大 $R$-序。则约化范数诱导出有限阿贝尔群的同构
#eqn("20.7.17")[$"nrd": S t C l O arrow.l.r^(tilde.eq) Cl_Omega R.$]]

]

*证明.* 参见 Fröhlich [Frö75, Theorem 2, § X]、Swan [Swa80, Theorem 9.4] 或 Curtis–Reiner [CR87, Theorem 49.32]；我们将在第 28.10 节中拥有伊代尔方法之后，概述此定理一个更一般版本的证明。□

*20.7.18.* 由于 $B$ 是四元数代数，可逆与局部主这两个概念一致。因此存在集合的满射
#eqn("20.7.19")[$Cls_L O arrow.r S t C l O$]
$
[I]_L mapsto [I]_"St".
$
进一步，设 $F = "Frac"(R)$ 是数域且 $R$ 是整体环。由主定理 17.7.1，$Cls_L O$ 是有限集合；因而稳定类群 $S t C l O$ 是有限阿贝尔群。然而，式 (20.7.19) 的集合映射不一定是单射。

序 $O$ 具有稳定消去性质，当且仅当映射 (20.7.19) 是单射（等价地，是双射）。

*20.7.20.* 假设 $B$ 满足艾希勒条件。于是由艾希勒定理（定理 17.8.3），约化范数也给出一个双射
$
Cls O arrow.l.r^(tilde.eq) Cl_Omega R
$
并且该双射与满射 $Cls_L O arrow.r S t C l O$（式 (20.7.19)）相容，因此后者也必为双射。

剩下的情形是 $B$ 为定定四元数代数的情形。我们将注意力限制在底域 $F$ 为数域、因而为全实域的情形，并考察 $R$-序 $O subset.eq B$，其中 $R = bb(Z)_F$ 是 $F$ 的整数环。Vignéras [Vig76b] 开创了对具有稳定消去性质的定定四元数序的分类，并证明这样的序只有有限多个。Hallouin–Maire [HM2006] 和 Smertnig [Sme2015] 将这一分类扩展到某些序类，而完整分类由 Smertnig–Voight [SV2019] 得到。

#thm("20.7.21", title: [（Vignéras、Hallouin–Maire、Smertnig、Smertnig–Voight）])[在同构意义下，恰有 $316$ 个具有稳定消去性质的定定四元数 $R$-序。]

定理 20.7.21 中的同构是作为 $R$-序的同构；若按环同构计数（将伽罗瓦共轭视为相同），则恰有 $247$ 个。

#ex("20.7.22")[若 $O$ 是一个定定极大四元数 $bb(Z)$-序，则由定理 20.7.16 有
$
S t C l O = Cl^+ (bb(Z)) = 1,
$
所以 $O$ 具有稳定消去性质当且仅当
$
abs(Cls O) = 1.
$
这些序将在第 25.4 节中分类：它们是判别式
$
D = 2,3,5,7,13
$
的序。（更一般地，若 $R = bb(Z)_F$ 满足 $abs(Cl^+(bb(Z)_F)) = 1$，则一个定定极大四元数 $R$-序具有稳定消去性质，当且仅当 $abs(Cls O) = 1$。）]

#rem("20.7.23")[Jacobinski [Jaci68] 首先在其关于格的属的研究背景下考察了一般序的稳定类群；他的消去定理更一般地断言：如果 $B$ 是 $F$ 上的中心单代数，且 $B$ 不是全定四元数代数，那么每个 $R$-序 $O subset.eq B$ 都具有稳定消去性质。Fröhlich [Frö75] 用伊代尔对这一结果作了重新表述，随后 Fröhlich–Reiner–Ullom [FRU74] 进一步发展了这一理论。Swan [Swa80] 在 $K$-群背景下将消去性质与强逼近联系起来。

Brzezinski [Brz83b] 还定义了一个序的自旋类群，它是该序的局部自由类群的一个商；这个群度量了用二次型表述的某些不变量。]

#rem("20.7.24")[更一般地，按照一些作者的术语，如果一个环 $A$ 中每个稳定自由的右 $A$-模都是自由模，则称 $A$ 为一个（右）Hermite 环；关于术语的进一步参考和比较，见 Lam [Lam2006, Section I.4]。如果 $O$ 具有局部自由消去性质，则 $O$ 是 Hermite 环；然而反过来一般不成立——Smertnig [Sme2015] 详细描述了一个反例。Smertnig–Voight [SV2019] 证明，在同构意义下，恰有 $375$ 个具有 Hermite 性质的定定四元数 $R$-序。]

== 习题

在以下习题中，设 $R$ 是一个诺特整环，$F = "Frac"(R)$；设 $B$ 是有限维 $F$-代数，$O subset.eq B$ 是一个 $R$-序，并令 $J = "rad" O$。

#exer("20.1")[设 $M,N$ 是左 $O$-格。

(a) 证明左 $O$-格的序列
$
0 arrow.r M arrow.r N arrow.r M' arrow.r 0
$
是正合的，当且仅当对于 $R$ 的所有素理想 $p$，序列
$
0 arrow.r M_p arrow.r N_p arrow.r M'_p arrow.r 0
$
都是正合的。[提示：考虑度量正合性失效的模，并证明它们在局部上为零，因而为零。]]

== 习题

(b) 设 $phi: M arrow.r N$ 是满射 $O$-模同态。证明：$phi$ 可分裂（即存在 $psi: N arrow.r M$ 使得 $phi psi = id_N$）当且仅当对于所有素理想 $p subset.eq R$，$phi_p: M_p arrow.r N_p$ 都可分裂。

#exer("20.2")[设 $R$ 是一个离散赋值环，$B$ 是一个四元数代数。令 $J = rad O$。证明
$ overline(J) = J quad "且" quad O_L(rad O) = O_R(rad O). $]

#exer("20.3")[设 $R$ 是一个完备离散赋值环，且 $p = rad R$。证明 $O$ 上的 $p$-进拓扑与 $J$-进拓扑相同。]

#exer("20.4")[设 $R$ 是一个离散赋值环，其极大理想为 $p$，并令
$ O = mat(R, R; p, R) subset.eq B = M_2(F). $
设 $I subset.eq B$ 是一个左分式 $O$-理想。证明：$I$ 要么作为 $O$-理想是可逆的，要么可被 $B^times$ 中的某个元素共轭为 $M_2(R)$。]

#exer("20.5")[设 $O$ 是一个极大 $R$-序，$M$ 是一个投射左 $O$-格。证明：$M$ 不可分解，当且仅当 $F M$ 是一个单左 $B$-模。

提示：设 $W subset.eq F M$ 是 $F M$ 的一个左 $B$-子模，并令 $N := M sect W$。证明 $M/N$ 是一个投射 $O$-格，从而短正合列
$ 0 arrow.r N arrow.r M arrow.r M/N arrow.r 0 $
分裂。]

#exer("20.6")[设 $A$ 是一个环（不必交换，但含有单位元 $1$）。在本题中，我们证明引理 20.4.8，即
$ rad A = \{ beta in A : 1 - alpha_1 beta alpha_2 in A^times "对所有" alpha_1, alpha_2 in A \}. $

我们首先证明包含关系 $subset.eq$。

(a) 由于 $rad A$ 是一个双边理想，只需证明 $1 - beta in A^times$。证明
$ A (1 - beta) = A. $

(b) 设 $alpha in A$ 满足 $alpha (1 - beta) = 1$。重复上述论证，证明
$ A (1 - (1 - alpha)) = A alpha = A. $

(c) 证明 $alpha$ 也是 $1 - beta$ 的右逆元，从而 $1 - beta in A^times$。

接下来证明包含关系 $supset.eq$。

(d) 设 $beta in A$ 满足对于所有 $alpha, gamma in A$ 都有 $1 - alpha beta gamma in A^times$。设 $M$ 是一个单左 $A$-模。证明 $alpha M = \{0\}$。由此推出 $alpha in rad A$。]

#exer("20.7")[设 $R$ 是一个完备离散赋值环。证明引理 20.6.8：映射
$ I mapsto I/J I $
在有限生成投射左 $O$-模的不可分解对象的同构类与单有限维左 $O/J$-模的同构类之间给出一个双射。]

#exer("20.8")[设 $R$ 是一个完备离散赋值环，且 $I$、$I'$、$J$ 是有限生成左 $O$-模，满足作为左 $O$-模
$ I d i r e c t s u m J tilde.eq I' d i r e c t s u m J. $
证明作为左 $O$-模有 $I tilde.eq I'$。]

#exer("20.9")[设 $Lambda = M_n(O)$，其中 $n ge 1$。证明
$ S t C l Lambda tilde.eq S t C l O. $]

#exer("20.10")[证明利普希茨序具有稳定消去性。]

#exer("20.11")[设
$ B = (-1, -3 \| bb(Q)) $
且
$ O = bb(Z) + bb(Z)(3 i) + bb(Z)(-1 + j)/2 + bb(Z)(3 i + i j)/2. $

(a) 证明 $O$ 是一个序，且
$ op("discrd") O = 9. $

(b) 证明 $O$ 具有稳定消去性。]
