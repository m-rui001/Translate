#import "style.typ": *

// 第 3 章 求解与分解
#counter("env").update(0)
#counter(math.equation).update(0)

= 求解与分解

#align(center)[#text(size: 10pt, style: "italic")[“分而治之。”——罗马箴言]]

求解多项式方程组是非线性代数的一项关键任务。但求解这样的方程组意味着什么？解应当如何表示？这些问题的答案取决于解簇的维数。若簇是 $0$ 维的，则它由 $K^n$ 中有限多个点组成，我们的目标是显式列出每一个点。若 $K = RR$ 或 $K = CC$，在应用中就是显示每个解的 $n$ 个坐标的浮点近似。若解簇具有正维数，则它有无穷多个点，无法全部列出；此时答案由每个不可约分支的描述组成。在代数上，这引导我们进入准素分解这一主题。若给定的理想不是根式理想，则它的成分是准素理想，我们区分极小素理想与嵌入素理想。对某些读者来说，这些对象起初可能显得不自然；然而，当我们把多元多项式解释为常系数线性偏微分方程时，它们就变得相当自然了。

== 0 维理想

设 $K$ 是域，考虑一元变量 $x$ 的多项式环 $K[x]$。$K[x]$ 中的每个理想都是主理想，因此具有形式 $I = chevron.l f chevron.r$。簇 $V(I)$ 由 $f$ 的零点组成，是 $0$ 维的（除非 $f = 0$）。多项式 $f$ 有唯一分解 $f = product_(i = 1)^k g_i^(a_i)$，其中每个 $g_i$ 不可约，$a_i$ 是正整数。解集分解为
$ V(I) = V(g_1) union dots.c union V(g_k). $
在理想层面，我们有以下交分解：
$ I = chevron.l g_1 chevron.r^(a_1) inter dots.c inter chevron.l g_k chevron.r^(a_k). $
这个准素分解记住了每个因子 $g_i$ 的重数 $a_i$，因此比 $V(I)$ 的不可约分解包含更多信息。该分解依赖于域 $K$。若 $K$ 代数闭（如 $K = CC$），则每个因子 $g_i$ 都是线性多项式 $g_i(x) = x - u_i$，其中 $u_1, dots, u_k$ 是 $f$ 的零点；若 $K = RR$，则每个 $g_i$ 不是线性就是二次的；若 $K = QQ$，则 $g_i$ 可以有任意高的次数。在每种情形中，商环 $K[x]\/chevron.l g_i chevron.r$ 都是域，是 $K$ 的代数扩张。

#example[多项式 $f = x^3 - 2 x^2 + x - 2 in RR[x]$ 满足
$ chevron.l f chevron.r = chevron.l x - 2 chevron.r inter chevron.l x^2 + 1 chevron.r. $
交中的第一个理想对应于实零点 $2$，第二个理想对应于复零点对 $i$ 与 $-i$。当给定多项式不太大时，利用计算机代数系统很容易找到这样的因式分解。

如果我们现在把给定的 $f$ 换成 $g = x^3 - 2 x^2 + x - 1$，会怎样？理想 $chevron.l g chevron.r$ 在 $RR[x]$ 中如何分解？在 $CC[x]$ 中又如何分解？]

一元 $m$ 次多项式至多有 $m$ 个零点，而 $m$ 可能很大。通常我们并不关心所有零点，而只关心特定的零点，例如只关心实且正的解。这种限制对许多应用非常重要，例如在统计学中解表示概率的情形。

#example[设 $I = chevron.l x^m - x - 1 chevron.r$，其中 $m >= 2$。簇 $V(I)$ 由 $m$ 个复数组成，但其中只有一个实且为正。因此 $V(I) inter RR_(> 0)$ 是单点集。这由笛卡尔符号法则得出：正实解的个数不超过系数序列中符号变化次数。若 $m$ 为偶数，则还有一个负解。]

在许多应用中会遇到系数依赖于参数的多项式。例如，设 $epsilon$ 是一个表示小正实数的未知量，$QQ(epsilon)$ 是该未知量上的有理函数域，$K = overline(QQ(epsilon))$ 是其代数闭包。$K$ 中的元素可以表示为 $epsilon$ 的有理指数级数，这些级数称为 Puiseux 级数。用 Puiseux 级数表示类似于 $RR$ 中数的浮点展开。

#example[多项式 $f = epsilon^2 x^3 + x^2 + x - epsilon$ 在 $QQ(epsilon)[x]$ 中不可约。它在 $K[x]$ 中分解为三个线性因子 $f = epsilon^2 (x - u_1)(x - u_2)(x - u_3)$，其中
$ u_1 = -epsilon^(-2) + 1 + epsilon^2 + epsilon^3 + 2 epsilon^4 + 3 epsilon^5 + 5 epsilon^6 + 10 epsilon^7 + dots.c, $
$ u_2 = -1 - epsilon - 3 epsilon^3 + 3 epsilon^4 - 16 epsilon^5 + 32 epsilon^6 - 121 epsilon^7 + dots.c, $
$ u_3 = epsilon - epsilon^2 + 2 epsilon^3 - 5 epsilon^4 + 13 epsilon^5 - 37 epsilon^6 + 111 epsilon^7 + dots.c. $
这三个根中的每一个都是 $QQ(epsilon)$ 上的代数数。我们已经把它们写成 Puiseux 级数。若把 $epsilon$ 看作非常小的正量，则 $u_1 ~ -epsilon^(-2)$，$u_2 ~ -epsilon^0$，$u_3 ~ epsilon^1$。指数 $-2, 0, 1$ 告诉我们渐近行为；这些指数称为热带解，参见第 7 章。]

我们已经看到，求解多项式方程 $f = 0$ 相当于分解主理想 $I = chevron.l f chevron.r$，即把它表示成更简单理想的交。对 $n >= 2$ 个变量的多项式方程组，即 $I subset K[x]$（其中 $x = (x_1, dots, x_n)$）的情形，情况类似。现在假设 $K$ 代数闭，并设 $V(I)$ 是 $0$ 维的。这意味着商环 $K[x]\/I$ 是 $K$ 上的有限维向量空间。由定理 1.17，给定单项式序下的标准单项式构成一组基。标准单项式的个数是 $V(I)$ 的基数的一个上界，等号成立当且仅当 $I$ 是根式理想。

在下一节中，我们将把 $0$ 维理想 $I$ 分解为
$ I = inter.big_(i = 1)^k q_i, $
其中 $op("rad")(q_i)$ 是素理想。$K[x]$ 中每个 $0$ 维素理想都是极大理想，所以每个 $op("rad")(q_i)$ 都是极大理想。由于 $K$ 代数闭，$V(q_i)$ 是 $K^n$ 中的一个点，这些点就是方程组的解。

#example[令 $n = 2$，$I = chevron.l x y, x^2 - x, y^2 - y chevron.r$。这个理想是根式的：
$ I = chevron.l x, y chevron.r inter chevron.l x - 1, y chevron.r inter chevron.l x, y - 1 chevron.r. $
该理想的簇由三个点组成：$V(I) = \{(0, 0), (1, 0), (0, 1)\}$。]

若给定的理想不是根式的，则不能把它表示成极大理想的交。这并不奇怪：即使在一元情形，若某个根有重数，就需要其理想的某个幂。

#example[令 $I = chevron.l x y, y^2 - y, x^2 y - x^2 chevron.r$，有分解
$ I = chevron.l x, y - 1 chevron.r inter chevron.l x^2, y chevron.r. $
这两个理想的簇都是点，分别为 $(0, 1)$ 与 $(0, 0)$。然而，第二个理想记住了额外数据：它不只是 $chevron.l x, y chevron.r$，还表明解 $(0, 0)$ 的重数。现在我们可以度量这个重数了：$I$ 的次数等于 $3$，分解中的第一个理想贡献次数 $1$，第二个贡献次数 $2$。]

现在讨论一个在第 1 章习题 10 中已经见过的例子。

#example[固定域 $K = QQ$ 以及 $K[x, y, z]$ 中的理想 $I = chevron.l x^3 - y z, y^3 - x z, z^3 - x y chevron.r$。这个理想是 $11$ 个不同理想的非冗余交：
$ I = Q inter chevron.l x - 1, y - 1, z - 1 chevron.r inter chevron.l x + 1, y + 1, z - 1 chevron.r inter chevron.l x + y, y^2 + 1, z - 1 chevron.r $
$ inter chevron.l x + 1, y - 1, z + 1 chevron.r inter chevron.l x - 1, y + 1, z + 1 chevron.r inter chevron.l x - y, y^2 + 1, z + 1 chevron.r $
$ inter chevron.l x - 1, y + z, z^2 + 1 chevron.r inter chevron.l x + 1, y - z, z^2 + 1 chevron.r $
$ inter chevron.l y - 1, x + z, z^2 + 1 chevron.r inter chevron.l y + 1, x - z, z^2 + 1 chevron.r. $
第一个交理想是一个准素理想，其根式为 $op("rad")(Q) = chevron.l x, y, z chevron.r$：
$ Q = chevron.l x^2 y, x^2 z, x y^2, x z^2, y^2 z, y z^2, x^3 - y z, y^3 - x z, z^3 - x y chevron.r. $
其余 $10$ 个交理想都是素理想。若把 $K$ 换成复数域 $CC$，则其中六个素理想进一步分解，例如
$ chevron.l x - 1, y + z, z^2 + 1 chevron.r = chevron.l x - 1, y - i, z + i chevron.r inter chevron.l x - 1, y + i, z - i chevron.r. $
由此可知 $V(I)$ 由 $17$ 个复数点组成，其中只有五个是实点。]

把一个数学对象分解为更简单的部分，这一思想十分重要。下一节我们将给出分解理想的理论。我们将把理想表示为更简单理想的交，出发点是下面的命题，它说明代数簇如何分解；该命题适用于任意维数的簇。

#prop[$K^n$ 中的任意簇都可以唯一地表示为有限多个不可约簇之并（这些不可约簇两两不包含）。]

#proof[首先证明这种分解的存在性。任意簇 $W$ 要么不可约，要么可写成 $W_1 union V_1$。在后一情形，对各个部分重复同样的推理，例如把 $W_1$ 写成 $W_2 union V_2$，如此继续，得到理想的升链 $I(W_1) subset.eq I(W_2) subset.eq dots.c$。由希尔伯特基定理该链稳定，因此分解在有限多个不可约簇处终止。

假设同一簇有两个不可约分解：
$ V_1 union dots.c union V_k = W_1 union dots.c union W_s. $
任取指标 $i_0 in \{1, dots, s\}$。上述恒等式蕴涵 $W_(i_0) = union.big_(j = 1)^k (V_j inter W_(i_0))$。由于 $W_(i_0)$ 不可约，存在指标 $j_0$ 使 $W_(i_0) = V_(j_0) inter W_(i_0)$，从而 $W_(i_0) subset.eq V_(j_0)$。同理可找到某个 $i_1 in \{1, dots, k\}$ 使 $V_(j_0) subset.eq W_(i_1)$。我们不可能有 $W_(i_0) subset.neq W_(i_1)$，故 $W_(i_0) = V_(j_0)$。因此右边每个分支 $W_(i_0)$ 都唯一对应于左边一个与之相等的分支 $V_(j_0)$，分解的唯一性得证。]

== 准素分解

本节推广以下两个基本事实：
(1) 每个整数 $n > 1$ 都可以唯一地分解为素数幂的乘积：
$ n = p_1^(a_1) dots.c p_k^(a_k). $
(2) 任意簇都可以唯一地分解为不可约簇之并，这已在命题 3.7 中看到。

理想的代数概念把第一个（数论的）事实与第二个（几何的）事实联系起来。事实上，任意整数 $n$ 都可以与环 $ZZ$ 中的理想 $chevron.l n chevron.r$ 等同起来，$chevron.l n chevron.r$ 的元素是 $n$ 的整数倍；$chevron.l n chevron.r$ 在 $ZZ$ 中是素理想当且仅当 $n$ 是素数。我们可以把事实 (1) 用素理想幂的交改写如下：

(1') 每个非零理想 $I subset ZZ$ 都有唯一分解 $I = (I_1)^(a_1) inter dots.c inter (I_k)^(a_k)$，其中 $I_j$ 是素理想。

在代数闭域上，簇与根式理想等同（见第 6 章），由此得到 (2) 的如下改写：

(2') 每个根式理想 $I subset CC[x]$ 都可以唯一地分解为两两互不包含的素理想之交：$I = frak(p)_1 inter dots.c inter frak(p)_k$。

这些例子表明，我们的目标应当是分解环 $R$ 中的理想 $I$。这里，$I$ 的分解是指把它表示成其他理想的交。此时需要回答以下问题：
(1) 交中允许出现什么类型的理想？
(2) 应当对环 $R$ 施加什么限制？
(3) 我们能期望分解唯一吗？

从第一个问题开始。数论的例子暗示所有理想都是素理想幂的交，但这并不成立。

#example[理想 $I = chevron.l x^2, y chevron.r$ 在 $CC[x, y]$ 中不是素理想幂的交。事实上，假设 $I = inter_i frak(p)_i^(a_i)$。对所有 $i$ 都有 $frak(p)_i supset I$，因此 $frak(p)_i = chevron.l x, y chevron.r$，因为这是唯一包含 $I$ 的素理想；于是 $inter_i chevron.l x, y chevron.r^(a_i)$ 会是 $chevron.l x, y chevron.r$ 的某个幂，而 $I$ 不是这样的幂。正确的成分是准素理想。回忆一下，对任意 $a, b in R$，$I$ 是准素理想当且仅当 $a b in I$ 且 $a in.not I$ 蕴涵对某个 $n$ 有 $b^n in I$。]

接着考虑问题 (2)：取什么环 $R$？显然 $ZZ$ 与 $K[x]$ 都具有许多良好性质，但存在更大一类适用的环。

#defn[若每个理想升链 $I_1 subset.eq I_2 subset.eq I_3 subset.eq dots.c$ 都稳定（即存在 $k$ 使 $I_k = I_(k+1) = I_(k+2) = dots.c$），则称环 $R$ 为*诺特的*。]

诺特环以德国代数学家 Emmy Noether 命名。它们有多重要，习题 4 给出了提示。注意 $ZZ$ 与 $K[x]$ 都是诺特环，因为它们的理想都是有限生成的。在陈述主要存在定理之前，先引入一个技术性定义。

#defn[环 $R$ 中的理想 $I$ 称为*不可约的*，当且仅当每当 $I = J_1 inter J_2$（其中 $J_1, J_2$ 是 $R$ 中的理想）时，必有 $I = J_1$ 或 $I = J_2$。]

#thm[设 $I$ 是诺特环 $R$ 中的理想，则存在 $R$ 中的准素理想 $q_1, q_2, dots, q_k$，使得 $I = q_1 inter q_2 inter dots.c inter q_k$。]

#proof[首先证明 $R$ 中每个理想都是有限多个不可约理想的交。假设不然，设 $I_1$ 是不能这样表示的理想。特别地，它不是不可约的，因此 $I_1 = J_1 inter J_2$，且每个 $J_i$ 严格包含 $I_1$。若 $J_1$ 与 $J_2$ 都是不可约理想的有限交，则 $I_1$ 也是，矛盾。因此可设 $J_1$ 不能表示为这样的有限交。令 $I_2 := J_1$，有 $I_1 subset.neq I_2$。从 $I_2$ 出发重复构造，得到理想 $I_3$ 使 $I_1 subset.neq I_2 subset.neq I_3$，且 $I_3$ 不是不可约理想的有限交。继续下去得到严格升理想链，这在诺特环中是不可能的。

接着证明每个不可约理想 $q$ 都是准素的。用 $R\/q$ 替换 $R$，可不妨设 $q = \{0\}$。设 $a b = 0$ 且 $a != 0$，需要证明 $b$ 是幂零的。考虑升链
$ op("Ann")(b) := \{x in R : b x = 0\} subset.eq op("Ann")(b^2) subset.eq op("Ann")(b^3) subset.eq dots.c. $
由于 $R$ 是诺特环，升链最终稳定，故对某个 $n$ 有 $op("Ann")(b^n) = op("Ann")(b^(n + 1))$。我们断言 $chevron.l a chevron.r inter chevron.l b^n chevron.r = \{0\}$。事实上，假设 $lambda a = mu b^n in chevron.l a chevron.r inter chevron.l b^n chevron.r$。显然 $0 = lambda a b = mu b^(n + 1)$，因此 $mu in op("Ann")(b^(n + 1)) = op("Ann")(b^n)$，从而 $mu b^n = 0$。由于 $\{0\}$ 被假设为不可约且 $chevron.l a chevron.r supset.neq \{0\}$，必有 $b^n = 0$。证毕。]

现在转向第三个问题，即唯一性。只要所讨论的理想 $I$ 是有限多个准素理想的交 $I = inter.big_(i = 1)^k q_i$，就不必假设 $R$ 是诺特环。这里假定每个 $q_i$ 都是必要的，即对所有 $1 <= i_0 <= k$ 有 $inter.big_(j != i_0) q_j subset.not q_(i_0)$。接下来的两个引理提示我们按根式对准素理想 $q_i$ 分组。

#lem[准素理想 $q$ 的根式是包含它的唯一最小素理想。]

证明留作习题 5。若准素理想 $q$ 的根式等于给定素理想 $frak(p)$，则称 $q$ 是 $frak(p)$-准素的。在许多情形下，素理想 $frak(p)$ 的幂是准素的；对一元多项式环这是正确的（见习题 2）。然而一般而言，即使是在多项式环 $CC[x]$ 中，素理想的幂也未必是准素理想。

#example[设 $P$ 是由含未知量的 $3 times 3$ 矩阵 $X = (x_(i j))$ 的九个 $2 times 2$ 子式生成的理想。这个理想是素理想，且不包含任何 $x_(i j)$。我们断言理想 $P^2$ 不是准素的。为看出这一点，利用 Gröbner 基验证对所有 $1 <= i, j <= 3$ 都有 $x_(i j) dot det(X) in P^2$；然而 $P^2$ 由四次多项式生成，不包含三次多项式，因此 $det(X)$ 以及 $x_(i j)$ 的任何幂都不在 $P^2$ 中。故 $P^2$ 不是准素的。]

下面固定素理想 $frak(p)$，关注 $frak(p)$-准素理想。

#lem[若 $q_1, dots, q_k$ 都是 $frak(p)$-准素理想，则 $q_1 inter dots.c inter q_k$ 也是。]

#proof[以下说明 $I := inter.big_(i = 1)^k q_i$ 的根式等于 $frak(p)$：
$ a in op("rad")(I) <==> exists n : a^n in I <==> exists n forall i : a^n in q_i <==> forall i : a in op("rad")(q_i) = frak(p) <==> a in frak(p). $
为看出 $I$ 是准素的，设 $a b in I$ 且 $a in.not I$，则对某个 $i_0$ 有 $a in.not q_(i_0)$。由于 $a b in q_(i_0)$ 且 $q_(i_0)$ 是准素的，$b in op("rad")(q_(i_0)) = frak(p) = op("rad")(I)$，故对某个 $n$ 有 $b^n in I$。]

引理 3.14 表明，给定任意准素分解 $I = inter.big_(i = 1)^k q_i$，把具有相同根式的 $q_i$ 归并起来并用它们的交替换，所得结果仍是 $I$ 的准素分解。这促使我们给出以下定义：*极小准素分解*是一个表示
#eqn("3.1", $ I = q_1 inter q_2 inter dots.c inter q_k, $)
其中 $q_i$ 是根式两两不同的准素理想，并且交是非冗余的，即对所有 $1 <= i_0 <= k$ 有 $inter.big_(j != i_0) q_j subset.not q_(i_0)$。

总结起来，对诺特环 $R$ 我们已经证明：(1) 每个理想都有（有限）准素分解；(2) 理想的每个（有限）准素分解都可以化为极小的（应用引理 3.14 并删除不必要的理想）。接下来要说明极小准素分解仍可能不唯一。

#example[以下两个都是极小准素分解：
#eqn("3.2", $ chevron.l x^2, x y chevron.r = chevron.l x chevron.r inter chevron.l x, y chevron.r^2 = chevron.l x chevron.r inter chevron.l x^2, y chevron.r quad "于" CC[x, y]. $)
可以看到，虽然分解 (3.1) 中的准素理想 $q_i$ 未必唯一，但它们的根式是唯一的。回想理想 $I$ 对环元素 $a$ 的商是理想 $(I : a) = \{b in R : a b in I\}$。]

#thm[对环 $R$ 中具有极小准素分解 (3.1) 的任意理想 $I$，$k$ 个素理想 $op("rad")(q_i)$ 不依赖于该分解的选择。它们恰好是形如 $op("rad")(I : a)$（$a in R$）的素理想。若 $R$ 是诺特环，则不需要最后一个根式：它们恰好是形如 $(I : a)$（$a in R$）的素理想。]

#remark[理想 $(I : a)$ 通常不是素理想，只对某些非常特殊的元素 $a in R$ 才是素理想，而我们感兴趣的正是这些特殊的 $a$。]

#proof[固定极小准素分解 $I = inter.big_(i = 1)^k q_i$。交与理想商可交换，故 $(I : a) = inter.big_(i = 1)^k (q_i : a) = inter.big_(a in.not q_j) (q_j : a)$；它与根式也可交换：$op("rad")(I : a) = inter.big_(a in.not q_j) op("rad")(q_j : a)$。下面论证 $a in.not q_i$ 蕴涵 $op("rad")(q_i : a) = op("rad")(q_i)$。设 $b in op("rad")(q_i : a)$，即 $b^n a in q_i$。由于 $q_i$ 是准素的且 $a in.not q_i$，有 $(b^n)^m in q_i$，即 $b in op("rad")(q_i)$。因此 $op("rad")(q_i : a) subset.eq op("rad")(q_i)$，另一个包含显然。于是 $op("rad")(I : a)$ 等于满足 $a in.not q_j$ 的素理想 $op("rad")(q_j)$ 之交。由习题 7，若 $op("rad")(I : a)$ 是素理想，则它等于某个 $op("rad")(q_j)$。

接着考虑任意 $op("rad")(q_(i_0))$。由于准素分解是极小的，存在 $a in inter.big_(j != i_0) q_j without q_(i_0)$；由上述结论，$op("rad")(I : a) = op("rad")(q_(i_0))$。

最后证明最后一个断言。若 $(I : a)$ 是素理想，则它等于其根式，故需考虑形如 $op("rad")(I : a)$ 的素理想，并证明它等于某个 $(I : a')$。我们已经知道 $op("rad")(I : a) = op("rad")(q_(i_0))$ 对某个 $i_0$ 成立。由习题 8，对某个正整数 $n$ 有 $op("rad")(q_(i_0))^n subset q_(i_0)$，因此存在 $n$ 使 $(inter.big_(j != i_0) q_j) dot (op("rad")(q_(i_0)))^n subset.eq I$。固定具有该性质的最小 $n$，选取元素
$ a' in (inter.big_(j != i_0) q_j) dot (op("rad")(q_(i_0)))^(n - 1) without I. $
（这里当 $n = 1$ 时 $op("rad")(q_(i_0))^(n - 1)$ 就是环 $R$。）按定义 $a' dot op("rad")(q_(i_0)) subset.eq I$，故 $op("rad")(q_(i_0)) subset.eq (I : a')$。然而 $a' in (inter.big_(j != i_0) q_j) without I$，所以 $a' in.not q_(i_0)$。于是得到包含关系 $op("rad")(q_(i_0)) subset.eq (I : a') subset.eq op("rad")(I : a') = op("rad")(q_(i_0))$，这些包含事实上都是等式；最后一个等式由上一段得出。]

#defn[理想 $I$ 的*伴随素理想*是出现在极小准素分解中的准素理想的根式。等价地，它们是形如 $op("rad")(I : a)$（$a$ 为环中某个元素）的素理想。若环是诺特环，则它们是形如 $(I : a)$ 的素理想。]

在继续之前，讨论伴随素理想的几何意义。若 $I = inter.big_(i = 1)^k q_i$，则 $op("rad")(I) = inter.big_(i = 1)^k op("rad")(q_i)$。因此，簇 $V(I)$ 的不可约分解中的每个分支都对应于 $I$ 的一个伴随素理想；但反之不成立。

#example[令 $I = chevron.l x^2, x y chevron.r$，如例 3.15。我们有 $op("rad")(I) = chevron.l x chevron.r$，簇 $V(I)$ 是不可约的，它是平面中的一条直线。然而极小准素分解 (3.2) 表明 $I$ 有两个伴随素理想：预期的素理想 $chevron.l x chevron.r$ 以及意外的素理想 $chevron.l x, y chevron.r$（直线上的一个点）。因此伴随素理想记住的不仅是簇的信息：在由 $chevron.l x chevron.r$ 定义的直线上有一个对应于理想 $chevron.l x, y chevron.r$ 的点，这个点隐藏在（或嵌入在）直线内部。]

用任意理想形式地替换簇（对应于根式理想），使 20 世纪代数几何取得了巨大进步：人们现在可以使用基本且易于理解的代数来处理非零但平方为零的函数。这一进步可与 18、19 世纪复数的发展相比：人们不再回答“$-1$ 是否有平方根？”这一问题，而是引入虚数并展示如何有效地使用它们。不过，我们不应忘记出发时的经典几何：例 3.19 中的直线与点性质不同，两者应当区分开来。

#defn[对理想 $I$，令 $op("Ass")(I)$ 为伴随素理想的集合。$op("Ass")(I)$ 中关于包含关系极小的元素称为 $I$ 的*极小素理想*；不是极小的伴随素理想称为*嵌入的*。]

在接下来的内容中，我们始终假设 $R$ 是诺特环。理想 $I$ 的嵌入素理想 $frak(p)$ 必定包含一个极小素理想 $frak(p)'$。这意味着 $V(I)$ 的不可约分支 $V(frak(p)')$ 严格包含不可约簇 $V(frak(p))$，我们说 $V(frak(p))$ 嵌入在 $V(frak(p)')$ 中。极小素理想恰好对应于 $V(I)$ 的不可约分支，它们是 $op("rad")(I) = inter.big_(i = 1)^k op("rad")(q_i)$ 中的非冗余交理想。下一个引理为“极小素理想”这一名称提供了另一种解释。

#lem[素理想是 $I$ 的极小素理想，当且仅当它是包含 $I$ 的素理想中关于包含关系极小的元素。]

#proof[只需证明每个包含 $I$ 的素理想 $frak(p)$ 也包含 $op("Ass")(I)$ 中的一个素理想，于是 $frak(p)$ 也包含某个极小素理想；若 $frak(p)$ 关于包含关系极小，则两者相等。设 $frak(p)$ 包含 $I = inter.big_(i = 1)^k q_i$，由习题 7，$frak(p) supset.eq q_(i_0)$ 对某个 $i_0$ 成立，因此 $frak(p) = op("rad")(frak(p)) supset op("rad")(q_(i_0))$。]

区分嵌入素理想与极小素理想所体现的几何，提示了如何在准素分解中获得额外的唯一性。事实上，在例 3.15 中，发生变化的是对应于嵌入分支的理想，而极小素理想保持不变。

#thm[设 $I = inter.big_(i = 1)^k q_i$ 是极小准素分解，则对应于极小素理想的准素理想 $q_i$ 由 $I$ 唯一确定。]

#proof[设 $op("rad")(q_(i_0))$ 是极小素理想。我们断言
#eqn("3.3", $ q_(i_0) = \{a : a b in I "对某个" b in.not op("rad")(q_(i_0))\}. $)
前面已经看到右端与 $I$ 的分解选择无关，因此该等式蕴涵定理。下面证明两个包含关系。设 $a in q_(i_0)$。对每个 $i != i_0$，有 $q_i subset.not op("rad")(q_(i_0))$，否则 $op("rad")(q_i) subset op("rad")(q_(i_0))$，与 $op("rad")(q_(i_0))$ 极小矛盾。因此存在 $b_i in q_i without op("rad")(q_(i_0))$。令 $b := product_(j != i_0) b_j$。由于 $op("rad")(q_(i_0))$ 是素理想，$b in.not op("rad")(q_(i_0))$。而对 $j != i_0$，因为 $b in q_j$ 有 $a b in q_j$；又因为 $a in q_(i_0)$ 有 $a b in q_(i_0)$。故 $a b in I = inter.big_(i = 1)^k q_i$，这意味着 $a$ 属于 (3.3) 的右端。

反之，取 $a$ 与 $b in.not op("rad")(q_(i_0))$ 使 $a b in I$。特别地 $a b in q_(i_0)$；若 $a in.not q_(i_0)$，则与 $q_(i_0)$ 为准素理想矛盾。这表明右端包含于左端。]

设 $I$ 与 $J$ 是诺特环 $R$ 中的理想。利用命题 1.3 中的定义，考虑 $R$ 中的理想商链
$ (I : J) subset.eq (I : J^2) subset.eq (I : J^3) subset.eq dots.c. $
该链稳定，对充分大的 $m in NN$ 令 $(I : J^infinity) = (I : J^m)$。理想 $(I : J^infinity)$ 称为 $I$ 关于 $J$ 的*饱和*。若 $J = chevron.l f chevron.r$ 是主理想，也使用记号 $(I : f^infinity)$。

#cor[设 $I$ 是定理 3.22 中的理想。对应于 $I$ 的极小素理想 $frak(p)_i = op("rad")(q_i)$ 的准素理想 $q_i$ 可以计算为
$ q_i = (I : (a_1 dots.c a_(i - 1) a_(i + 1) dots.c a_k)^infinity), $
其中对 $j in \{1, dots, k\} without \{i\}$，$a_j$ 是 $frak(p)_j without frak(p)_i$ 中的一个元素。]

#proof[当 $i = i_0$ 时，由于 $frak(p)_i = op("rad")(q_i)$，这与 (3.3) 等价。按定义，右端的饱和由所有满足以下条件的环元素 $b$ 组成：对某个正整数 $m$ 有 $b (a_1 dots.c a_(i - 1) a_(i + 1) dots.c a_k)^m in I$。]

单项式理想的准素分解比一般多项式理想更容易。伴随素理想由变量的子集生成，可以用组合方式刻画。这里仅用一个例子说明；更多信息参见教材 [41]。

#example[令 $n = 3$，$I = chevron.l x y^2 z^3, x^2 y z^3, x y^3 z^2, x^3 y z^2, x^2 y^3 z, x^3 y^2 z chevron.r$。它有七个伴随素理想，极小准素分解为
$ I = chevron.l x chevron.r inter chevron.l y chevron.r inter chevron.l z chevron.r inter chevron.l x^2, y^2 chevron.r inter chevron.l x^2, z^2 chevron.r inter chevron.l y^2, z^2 chevron.r inter chevron.l x^3, y^3, z^3 chevron.r. $
这个例子可推广到 $n >= 4$：理想 $I$ 由 $n!$ 个单项式 $product_(i = 1)^n x_i^(pi_i)$（由排列 $pi in S_n$ 编号）生成，$op("Ass")(I)$ 由 $\{x_1, dots, x_n\}$ 的所有非空子集生成的 $2^n - 1$ 个理想组成。]

计算准素分解有许多算法和实现。输入是多项式环 $K[x]$ 中的理想 $I$，输出是集合 $op("Ass")(I)$ 以及满足 (3.1) 的准素理想 $q_1, dots, q_k$。传统上这些是基于 Gröbner 基的符号方法；近年来，分解理想与簇的数值工具受到广泛关注。求解多项式方程组就意味着运行这样的软件。

== 常系数线性偏微分方程

本节给出求解多项式方程组问题的另一种视角，突出嵌入素理想与准素理想在实际应用中的重要作用。

每个实系数或复系数多项式都可以解释为常系数线性微分算子：把 $x_i$ 替换为微分算子 $partial/(partial x_i)$。于是 $RR[x_1, x_2, dots, x_n]$ 中的每个理想 $I$ 都可以解释为常系数线性偏微分方程组。假设我们关注这些偏微分方程在某类良好函数（例如多项式函数、实解析函数 $RR^n -> RR$ 或全纯函数 $CC^n -> CC$）中的解，则解集是 $RR$ 或 $CC$ 上的线性空间。我们想要计算该解空间的一组基，这一计算依赖于理想 $I$ 的准素分解：极小素理想与嵌入素理想都会起作用，所有准素分支都会对解空间的基作出贡献。

不过首先，我们把 $V(I)$ 的通常点用偏微分方程的语言来解释。

#lem[设 $I$ 是 $CC[x]$ 中的理想。点 $(a_1, dots, a_n) in CC^n$ 属于簇 $V(I)$ 当且仅当指数函数 $exp(a_1 x_1 + dots.c + a_n x_n)$ 是由 $I$ 给出的偏微分方程组的解。]

#proof[令 $f(x) = exp(a_1 x_1 + dots.c + a_n x_n)$，则对所有 $i$ 有 $(partial f)/(partial x_i) = a_i dot f$。设 $g$ 是 $n$ 元多项式，$g(partial \/ partial x)$ 是相应的微分算子。对 $g$ 的次数作归纳（一次情形为基例），可得把算子 $g(partial \/ partial x)$ 作用于 $f(x)$ 得到 $g(a_1, dots, a_n)$ 乘以 $f(x)$。这对所有 $g in I$ 为零当且仅当 $(a_1, dots, a_n) in V(I)$。]

引理 3.25 把多项式方程组的经典解嵌入到相联线性偏微分方程的解空间中。但若理想不是根式的，则它有更多解，这些解由准素分解支配。我们用一个已经出现过两次的理想来说明这一点。

#example[回顾例 3.6 与第 1 章习题 10。令 $n = 3$，$I = chevron.l x^3 - y z, y^3 - x z, z^3 - x y chevron.r$。相应的线性偏微分方程组要求所有函数 $f = f(x, y, z)$ 满足
#eqn("3.4", $ (partial^3 f)/(partial x^3) = (partial^2 f)/(partial y partial z), quad (partial^3 f)/(partial y^3) = (partial^2 f)/(partial x partial z), quad (partial^3 f)/(partial z^3) = (partial^2 f)/(partial x partial y). $)
为使问题精确，必须指明允许的函数 $f$ 的类。例如可以取所有全纯函数 $f : CC^3 -> CC$，或者求实解析解 $f : RR^3 -> RR$，或者在这些解中求所有多项式解。这里暂且不指定。

理想 $I$ 的次数为 $27 = 3 times 3 times 3$，它来自 $I$ 的三个生成元的次数。数 $27$ 也是 (3.4) 的全纯解空间 $f$ 的维数。该解空间的一组基由下式给出：
#eqn("3.5", $ 1, x, y, z, x^2, y^2, z^2, x^3 + 6 y z, y^3 + 6 x z, z^3 + 6 x y, x^4 + y^4 + z^4 + 24 x y z, $)
$ exp(x - y - z), exp(x + y + z), exp(-x - y + z), exp(-x + y - z), $
$ exp(x - i y + i z), exp(x + i y - i z), exp(-x - i y - i z), exp(-x + i y + i z), $
$ exp(i x - y + i z), exp(i x + y - i z), exp(i x - i y + z), exp(i x + i y - z), $
$ exp(-i x - y - i z), exp(-i x + y + i z), exp(-i x - i y - z), exp(-i x + i y + z). $
多项式解构成的子空间维数为 $11$，由 (3.5) 的第一行张成；实解析解构成的更大子空间维数为 $15$，由前两行张成。其余所有基函数都是系数中含有 $i = sqrt(-1)$ 的线性形式的指数函数。(3.5) 后四行中的 $16$ 个基解，连同解 $1 = exp(0 x + 0 y + 0 z)$，由引理 3.25 解释：它们是对应于 $V(I) subset CC^3$ 中 $17$ 个不同点的指数函数。

(3.5) 中的基来自如下极小准素分解：
#eqn("3.6", $ I = Q inter inter.big_(a + b + c equiv 0 mod 4) chevron.l x - i a, y - i b, z - i c chevron.r quad "于" CC[x, y, z]. $)
该分解由例 3.6 中所示的有理数域上的准素分解细化得到。(3.6) 右端交中的 $16$ 个理想是极大理想，从而是素理想，它们对应于 (3.5) 中的 $16$ 个指数解。理想 $Q$ 是关于极大理想 $op("rad")(Q) = chevron.l x, y, z chevron.r$ 的准素理想。由于所有伴随素理想都是极小的，由定理 3.22 这个准素理想由 $I$ 唯一确定：
$ Q = chevron.l x^2 y, x^2 z, x y^2, x z^2, y^2 z, y z^2, x^3 - y z, y^3 - x z, z^3 - x y chevron.r. $
这个 $0$ 维准素理想的次数为 $11$，它贡献了 (3.4) 中三个偏微分方程的 $11$ 个多项式解。]

下面的定理推广了例 3.26 中的观察。

#thm[设 $I$ 是 $CC[x_1, dots, x_n]$ 中的 $0$ 维理想，这里解释为线性偏微分方程组。全纯解空间的维数等于 $I$ 的次数。存在非零多项式解当且仅当极大理想 $M = chevron.l x_1, dots, x_n chevron.r$ 是 $I$ 的伴随素理想；此时，多项式解恰好是由 $M$-准素分支 $(I : (I : M^infinity))$ 给出的偏微分方程组的解。]

#proof[固定一个次数相容单项式序，令 $op("in")(I)$ 为 $I$ 关于该序的初始理想。标准单项式集合 $S$ 是有限的。对每个 $x^u in S$，我们将显式构造由 $I$ 给出的偏微分方程的一个幂级数解，并证明这些解构成全纯解空间的一组基。这些是由幂级数表示的解。

把 $I$ 看作 $CC$-向量空间，它有一组由形如 $x^v + sum_(x^u in S) lambda_u x^u$（其中 $x^v in.not S$）的元素组成的基。考虑作为 $S$ 中单项式的 $CC$-线性组合的多项式 $tilde(p)$。我们断言 $tilde(p)$ 可以唯一地延拓为一个幂级数 $p$，它是相联偏微分方程组的解。事实上，上述基算子唯一确定所有其他单项式的系数，因此 $p$ 唯一。此外，$p$ 具有以下性质：当用 $I$ 中任意算子求导时，结果中的常数项为零，因此 $I$ 中所有算子都湮灭 $p$。于是解空间的维数等于 $abs(S) = "degree"(I)$，该空间的一组基为
#eqn("3.7", $ p_u(x_1, dots, x_n) = x^u + "更高阶项", quad "其中" x^u "遍历" S. $)
级数 (3.7) 是多项式当且仅当它被 $(partial \/ partial x_i)^d$（对某个 $d$ 与 $i = 1, 2, dots, n$）湮灭。当 $I$ 是 $M$-准素时总是如此。现在假设 $I$ 在 $CC[x]$ 中是准素的。由于 $I$ 是 $0$ 维的，其根式是极大理想 $chevron.l x_1 - a_1, dots, x_n - a_n chevron.r$，其中 $V(I) = \{(a_1, dots, a_n)\}$（在 $CC^n$ 中）。把 $(a_1, dots, a_n)$ 平移到原点 $(0, dots, 0)$，就可以应用上一段的分析。由此并结合引理 3.25，得到 $"degree"(I)$ 个多项式 $p_u$（$x^u in S$，如 (3.7)），使得
#eqn("3.8", $ p_u(x_1, dots, x_n) dot exp(a_1 x_1 + dots.c + a_n x_n) $)
满足由 $I$ 给出的偏微分方程。这些函数构成 $I$ 的全纯解的一组基；除非 $(a_1, dots, a_n) = (0, dots, 0)$，它们都不是多项式。

接着设 $I$ 是任意 $0$ 维理想。由定理 3.22，其极小准素分解 (3.1) 唯一。把 $I$ 看作线性偏微分方程组时，其解空间包含各准素分支 $q_1, q_2, dots, q_k$ 的解空间。对每个准素理想构造全纯解的一组基 (3.8)，这些基的并就是 $I$ 的解空间的一组基，其基数等于 $"degree"(I)$。

最后论证若 $M in op("Ass")(I)$，则 $I$ 的 $M$-准素分支是双重商 $(I : (I : M^infinity))$。事实上这是推论 3.23 的特殊情形，因为每个极大理想都是素理想。在准素分解 (3.1) 中设 $q_1$ 是 $M$-准素的，则 $(I : M^infinity) = q_2 inter dots.c inter q_k$；取 $I$ 对 $q_2 inter dots.c inter q_k$ 的理想商就恢复理想 $q_1$。故 $q_1 = (I : (I : M^infinity))$，证毕。]

在前面的讨论中，我们以常系数线性偏微分方程的形式研究了 $0$ 维多项式方程组的解。我们看到，这样的理想 $I$ 的解空间是维数等于 $I$ 的次数的向量空间，这与求解多项式方程的情形不同：$CC^n$ 中经典解的簇 $V(I)$ 的基数取决于 $I$ 是否为根式理想，而偏微分方程的解空间无论 $I$ 是否为根式理想，总具有预期的维数 $"degree"(I)$。偏微分方程的解空间随参数变化而优雅地变化，这突出了准素分解在解方程背景下的作用。我们用一个简单例子说明这一视角。

#example[（$n = 2$）考虑理想 $I = chevron.l x^2 - delta^2, y^2 - epsilon^2 chevron.r subset RR[x, y]$，其中 $delta$ 与 $epsilon$ 是小的实参数。把 $I$ 看作偏微分方程组：
$ (partial^2 f)/(partial x^2) = delta^2 f quad "与" quad (partial^2 f)/(partial y^2) = epsilon^2 f. $
当 $delta, epsilon != 0$ 时，解空间由四个指数函数
$ f_(i j) := exp((-1)^i delta x + (-1)^j epsilon y) quad (i, j in \{0, 1\}) $
张成。然而，当 $delta epsilon = 0$ 时这四个函数线性相关。因此我们如下改变四维解空间的基：
$ g_(00) = 1/4 (f_(00) + f_(01) + f_(10) + f_(11)) = 1 + delta^2/2 x^2 + epsilon^2/2 y^2 + dots.c, $
$ g_(01) = 1/(4 epsilon) (f_(00) - f_(01) + f_(10) - f_(11)) = y + delta^2/2 x^2 y + epsilon^2/6 y^3 + dots.c, $
$ g_(10) = 1/(4 delta) (f_(00) + f_(01) - f_(10) - f_(11)) = x + delta^2/6 x^3 + epsilon^2/2 x y^2 + dots.c, $
$ g_(11) = 1/(4 epsilon delta) (f_(00) - f_(01) - f_(10) + f_(11)) = x y + delta^2/6 x^3 y + epsilon^2/6 x y^3 + dots.c. $
这个函数族对所有 $delta$ 与 $epsilon$ 的取值都保持线性无关。特别地，当 $delta = epsilon = 0$ 时，我们得到模理想 $op("in")(I) = chevron.l x^2, y^2 chevron.r$ 的标准基 $S = \{1, x, y, x y\}$，它是 $(partial^2 f)/(partial x^2) = (partial^2 f)/(partial y^2) = 0$ 的解空间的一组基。]

接下来简要讨论由非 $0$ 维多项式理想 $I$ 产生的偏微分方程。此时 $I$ 的准素分解仍揭示这些偏微分方程的解空间，确切陈述是分析中的一个重要结果，称为 Ehrenpreis 基本原理或 Palamodov–Ehrenpreis 定理，其细节超出本书范围。陈述见 [53, §10.5] 及其中的参考文献。这里用一个例子说明准素分解的作用，关键观察是嵌入素理想揭示了多余的解空间。

#example[令 $n = 4$，考虑理想 $J = chevron.l x w, x z + y w, y z chevron.r$。有些令人惊讶的是它不是根式理想，其根式为单项式理想
$ sqrt(J) = chevron.l x, y chevron.r inter chevron.l z, w chevron.r = chevron.l x w, x z, y w, y z chevron.r. $
理想 $J$ 有三个伴随素理想：素理想 $chevron.l x, y chevron.r$ 与 $chevron.l z, w chevron.r$ 是极小素理想，而极大理想 $chevron.l x, y, z, w chevron.r$ 是嵌入素理想。$J$ 的一个极小准素分解为
$ J = chevron.l x, y chevron.r inter chevron.l z, w chevron.r inter (J + chevron.l x, y, z, w chevron.r^3). $
第三个准素理想并不唯一：若把极大理想的三次幂换成任何更高次幂，交保持不变。

与之前一样，把 $J$ 的生成元解释为线性偏微分方程组：
$ (partial^2 f)/(partial x partial w) = (partial^2 f)/(partial x partial z) + (partial^2 f)/(partial y partial w) = (partial^2 f)/(partial y partial z) = 0. $
解的线性空间 $f(x, y, z, w)$ 是无限维的，由所有形如 $g(w, z)$ 与 $h(x, y)$ 的函数，再加上特殊函数 $x z - y w$ 张成。前者对应于两个极小素理想，后者这一多余解来自嵌入准素分支。

每当遇到具有特殊结构的多项式方程组并想了解其解簇时，探究准素分解并思考相联偏微分方程的解都是值得的。在代数几何课程中对概形感到困难的学生，或许会发现我们的偏微分方程解释有助于理解其结构。

给定多项式方程组，准素分解常常揭示有趣的结构，最重要的是它告诉我们如何把解分解为有意义的片段。作为说明，我们考察线性代数中的以下问题：设 $A, B, C$ 是 $2 times 2$ 矩阵，三重乘积 $A B C$ 为零矩阵有哪些可能方式？我们如下处理：令 $n = 12$，固定多项式环 $RR[a_(i j), b_(i j), c_(i j)]$，其变量是矩阵 $A, B, C$ 的 $12$ 个元素。令 $I$ 是由矩阵乘积 $A B C$ 的四个元素生成的理想。例如，$I$ 的四个生成元之一是 $A B C$ 的左上角元素，它是三线性形式
#eqn("3.9", $ a_11 b_11 c_11 + a_12 b_21 c_11 + a_11 b_12 c_21 + a_12 b_22 c_21. $)
在内心深处，我们把它看作偏微分方程
#eqn("3.10", $ (partial^3 f)/(partial a_11 partial b_11 partial c_11) + (partial^3 f)/(partial a_12 partial b_21 partial c_11) + (partial^3 f)/(partial a_11 partial b_12 partial c_21) + (partial^3 f)/(partial a_12 partial b_22 partial c_21) = 0. $)
我们线性代数问题的概形论版本是：矩阵三元组上的哪些函数满足这四个偏微分方程？

用计算机代数系统计算可知，理想 $I$ 是根式的，它是六个素理想的交。其中三个分别是矩阵 $A, B, C$ 的元素生成的理想。接下来的两个伴随素理想由矩阵
$ mat(a_11, a_21, -b_21, -b_22; a_12, a_22, b_11, b_12) quad "与" quad mat(b_11, b_21, -c_21, -c_22; b_12, b_22, c_11, c_12) $
的 $2 times 2$ 子式生成。最后，$I$ 的最后一个伴随素理想是 $I + chevron.l det(A), det(C) chevron.r$。因此 $op("Ass")(I)$ 由六个素理想组成，且都是极小的。用计算机代数可以验证 $I$ 确实等于这六个素理想之交。

几何上，我们研究仿射空间 $CC^12$ 中的簇 $V(I)$，它是四个三次方程的解集。我们发现 $V(I)$ 是六个不可约分支之并：其中三个是维数为 $8$ 的线性空间；另外三个不可约分支维数为 $9$，不是线性空间，次数分别为 $4, 4, 8$。回到原来的线性代数问题，$V(I)$ 的六个不可约分支对应于 $2 times 2$ 矩阵三元组的以下六种情形：
$ op("rank")(A) = 0 quad "或" quad op("rank")(B) = 0 quad "或" quad op("rank")(C) = 0 quad "或" $
$ op("rank")(A) = op("rank")(B) = 1 quad "或" quad op("rank")(B) = op("rank")(C) = 1 quad "或" quad op("rank")(A) = op("rank")(C) = 1. $
六个不可约分支 $V(I)$ 中的每一个都允许多项式参数化，特别地它是有理簇。利用引理 3.25，我们就可以写出由 $I$ 给出的四个偏微分方程（如 (3.10)）的所有指数解，这些解分为六族。第一个不可约分支 $\{op("rank")(A) = 0\}$ 贡献的解是不依赖于矩阵 $A$ 的函数 $f(B, C)$。最后一个不可约分支贡献的解具有形式
$ f(A, B, C) = exp(r_1 s_1 a_11 + r_1 s_2 a_12 + r_2 s_1 a_21 + r_2 s_2 a_22 + (t_11 u_2 - s_2 t_12) b_11 \ + (s_2 t_21 - t_11 u_1) b_12 + (s_1 t_12 - t_22 u_2) b_21 + (t_22 u_1 - s_1 t_21) b_22 \ + u_1 v_1 c_11 + u_1 v_2 c_12 + u_2 v_1 c_21 + u_2 v_2 c_22), $
其中 $r_i, s_j, t_(i j), u_i, v_j$ 是任意复数。上述函数 $f$ 满足偏微分方程，因为 $a_11, a_12, dots, c_22$ 的系数给出了不可约簇 $\{A B C = 0, op("rank")(A) = op("rank")(C) = 1\}$ 的一个参数化。

这个例子的结论对整个本书都成立：以全新的眼光看待线性代数，就得到了进入非线性代数的入口。]

#heading(level: 2, numbering: none)[习题]

#exercises(
  [设 $R = CC[x, y]\/chevron.l x^2, x y, y^2 chevron.r$。$\{0\}$ 是不可约理想吗？它是准素理想吗？],
  [设 $n = 1$。证明一元多项式环 $QQ[x]$ 中的理想 $I$ 是某个素理想的幂，当且仅当 $I$ 是准素理想。],
  [证明环是诺特环当且仅当每个理想都是有限生成的。],
  [(a) 证明若 $R$ 是诺特环，则对任意理想 $I$，$R\/I$ 也是诺特环。(b) 证明希尔伯特基定理：若 $R$ 是诺特环，则 $R[x]$ 也是诺特环。],
  [证明引理 3.12。],
  [验证例 3.15 给出了两个不同的极小准素分解。这个理想的所有准素分解是什么？],
  [(a) 证明素理想 $frak(p)$ 不可能等于有限多个（多于一个、互不包含的）理想的交。(b) 更一般地，证明若素理想包含有限多个理想的交，则它包含其中至少一个。],
  [证明在诺特环中每个理想都包含其根式的某个幂；并在非诺特环的情形给出一个反例。],
  [求三个未知量中的三个次数恰好为 $5$ 的多项式，使其在 $CC^3$ 中的簇恰好由 $37$ 个复解组成。],
)
