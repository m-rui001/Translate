#import "../template.typ": *
#import "../figures/cetzfigs.typ": *

#sec("1.13", "半定规划（SDP）")

#lead("回顾")[上一节中，我们研究了 SOCP，并弄清该问题在数据和/或参数存在不确定性的非常实际的情境中极为有用。]

#lead("内容提要")[本节将研究另一个把所有此前问题都作为特例包含在内的实例：半定规划（SDP）。首先研究什么是 SDP，并证明问题中的可行集是凸的，从而证明问题的凸性；然后证明它确实包含 LP、LS、QP 和 SOCP。这里我们将特别强调一个在把此前问题转化为 SDP 时起关键作用的关键引理：舒尔补引理（Zhang, 2006），并相应地给出该引理的证明。]

#lead2([半定规划])[SDP 的标准形式为：]

#eqn("1.195", $ min_(x in RR^d) w^T x : quad G + x_1 F_1 + dots.c + x_d F_d ⪰ 0, quad C x = e $)

其中 $w in RR^d$，$C in RR^(p times d)$，$e in RR^p$，$G, F_i in RR^(m times m)$ 是对称矩阵。这里的不等式涉及一组矩阵，它们以线性方式与 $x := (x_1, x_2, ..., x_d)$ 的分量相关联。因此，它称为*线性矩阵不等式*（LMI）。

#lead2([凸性的证明])[为了证明 SDP 的凸性，需要证明如下由不等式约束诱导的集合是凸集：]

#eq([$ cal(S) := \{x : G + x_1 F_1 + dots.c + x_d F_d ⪰ 0\}. $])

证明很直接。假设 $x, y in cal(S)$，固定 $lambda in [0, 1]$。我们来检验凸组合 $lambda x + (1 - lambda) y$ 是否在集合 $cal(S)$ 中。考虑：

#eq([
  $ G + (lambda x_1 + (1 - lambda) y_1) F_1 + dots.c + (lambda x_d + (1 - lambda) y_d) F_d $
  $ = lambda underbrace(G + x_1 F_1 + dots.c + x_d F_d, (a)) + (1 - lambda) underbrace(G + y_1 F_1 + dots.c + y_d F_d, (b)) ⪰ 0. $
])

这里 (a) 和 (b) 来自假设 $x, y in cal(S)$；(c) 来自两个半正定矩阵的凸组合也是半正定这一事实。为什么？证明见下文。这意味着该凸组合也在集合中：$lambda x + (1 - lambda) y in cal(S)$。因此证明了 $cal(S)$ 的凸性，从而证明问题 (1.195) 的凸性。

#lead2([步骤 (c) 的证明])[为记号简便，将两个感兴趣的矩阵记为 $A, B in RR^(m times m) ⪰ 0$。令 $v in RR^m$。将其及转置从左右乘到感兴趣的线性组合上，得到：]

#eqn("1.196", $ v^T (lambda A + (1 - lambda) B) v = lambda v^T A v + (1 - lambda) v^T B v >= 0 $)

其中不等式来自假设 $A, B ⪰ 0$ 以及 $lambda in [0, 1]$。证毕。

#lead2([包含 LP、LS 和 QP])[包含 LP 的证明很简单。在问题 (1.195) 中把 $G$ 和 $F_i$ 取为对角矩阵，可以将问题约化为 LP：]

#eqn("1.197", $ [G]_(i i) + [F_1]_(i i) x_1 + dots.c + [F_d]_(i i) x_d >= 0 quad i in \{1, 2, ..., m\} $)

其中 $[G]_(i i)$（或 $[F_k]_(i i)$）表示 $G$（或 $F_k$）的 $(i, i)$ 元素，$k in \{1, 2, ..., d\}$。这里利用了对角半正定矩阵的对角元素非负这一事实。

至于 LS 和 QP，证明包含性与证明 SOCP 的包含性差不多困难。由于已经证明 SOCP 包含 LS 和 QP，我们重点证明 SOCP 的包含性。

#lead2([包含 SOCP])[我们将证明 SOCP 可以转化为 SDP 的形式。先从 SOCP 的标准形式开始：]

#eqn("1.198", $ min_(x in RR^d) w^T x : quad norm(A_i x - b_i) <= c_i^T x + e_i, i in \{1, ..., m\}, quad F x = g $)

其中 $w in RR^d$，$A_i in RR^(k_i times d)$，$b_i in RR^(k_i)$，$c_i in RR^d$，$e_i in RR$，$F in RR^(p times d)$，$g in RR^p$。对 (1.198) 中的 SOC 约束进行变形，得到：

#eqn("1.199", $ (c_i^T x + e_i)^2 >= norm(A_i x - b_i)^2. $)

注意对于可行的 $x$，$c_i^T x + e_i$ 非负。这来自 (1.198) 中的不等式约束；否则 $x$ 不可行。此外，不失一般性，可以假设 $c_i^T x + e_i > 0$；否则约束变为 $norm(A_i x - b_i) = 0$，这成为一个等式约束，可以并入 $F x = g$。因此，可以在两边除以 $c_i^T x + e_i$，得到：

#eqn("1.200", $ c_i^T x + e_i >= (norm(A_i x - b_i)^2)/(c_i^T x + e_i). $)

(1.200) 的另一种富有洞见的表达式为：

#eqn("1.201", $ (c_i^T x + e_i) - (A_i x - b_i)^T \{(c_i^T x + e_i) I_(k_i times k_i)\}^(-1) (A_i x - b_i) >= 0 $)

其中 $I_(k_i times k_i)$ 表示 $k_i times k_i$ 单位矩阵。这里的一个关键观察是：(1.201) 的左端正是矩阵 $(c_i^T x + e_i) I_(k_i times k_i)$ 的著名舒尔补。舒尔补的定义见下文。

#nicebox("定义：舒尔补")[假设 $p$ 和 $q$ 是非负整数，$A in RR^(p times p)$，$B in RR^(p times q)$，$C in RR^(q times q)$。令]

#eqs("1.202", $ X := mat(delim: "[", A, B; B^T, C) in RR^((p+q) times (p+q)). $)
#pit([], [若 $A$ 可逆，则矩阵 $X$ 中分块 $A$ 的舒尔补 $cal(S)$ 定义为：])
#eqs("1.203", $ cal(S) := C - B^T A^(-1) B. $)

我们看到如下映射：$A = (c_i^T x + e_i) I_(k_i times k_i)$，$B = A_i x - b_i$，$C = c_i^T x + e_i$。

事实上，关于舒尔补有一个非常著名的引理，它在把 (1.201) 转化为 SDP 中出现的标准不等式约束形式时起关键作用，即舒尔补引理，正式陈述如下。

#nicebox("舒尔补引理")[假设 $A in RR^(p times p)$ 是正定的，即对一切 $v in RR^p$ 有 $v^T A v > 0$，简记为 $A succ 0$。又假设 $C$ 是对称的。则]

#eqs("1.204", $ X := mat(delim: "[", A, B; B^T, C) ⪰ 0 <==> cal(S) := C - B^T A^(-1) B ⪰ 0. $)
#pit([], [证明将在本节末尾给出。■])

由映射 $A = (c_i^T x + e_i) I_(k_i times k_i)$、$B = A_i x - b_i$、$C = c_i^T x + e_i$，可以将 SOC 约束 (1.201) 写成所需形式的 LMI：

#eqn("1.205", $ F_i(x) := mat(delim: "[", (c_i^T x + e_i) I_(k_i times k_i), A_i x - b_i; (A_i x - b_i)^T, c_i^T x + e_i) ⪰ 0. $)

注意矩阵 $F_i(x) in RR^((k_i+1) times (k_i+1))$ 是对称的，且其元素关于 $x$ 是仿射的。那么关心的问题是：$F_i(x) ⪰ 0$ 是 LMI 吗？事实证明答案是肯定的。事实上，只需证明 (1.205) 中与 $x_i$ 相关的所有矩阵都是对称的即可。证明见下文。

#lead2([证明：$F(x) := mat(delim: "[", (c^T x + e) I_(k times k), A x - b; (A x - b)^T, c^T x + e) ⪰ 0$ 是 LMI])[为记号简便，在每处都省略下标 $i$。同时用不同的记号（比如 $k$）表示矩阵 $A$ 的行维数。首先将感兴趣的矩阵 $F(x)$ 写成两个分离矩阵之和：]

#eqn("1.206", $ mat(delim: "[", (c^T x + e) I_(k times k), A x - b; (A x - b)^T, c^T x + e) = mat(delim: "[", e I_(k times k), -b; -b^T, e) + mat(delim: "[", c^T x I_(k times k), A x; x^T A^T, c^T x). $)

这里右端第一个矩阵是对称的。令 $A = [a_1 a_2 dots.c a_d] in RR^(k times d)$，$c = [c_1, c_2, ..., c_d]^T in RR^d$，其中 $a_i in RR^k$，$c_i in RR$。利用这些记号，可以将右端第二个矩阵表示为：

#eq([$ mat(delim: "[", c^T x I_(k times k), A x; x^T A^T, c^T x) = mat(delim: "[", sum_(i=1)^d c_i x_i I_(k times k), sum_(i=1)^d a_i x_i; sum_(i=1)^d a_i^T x_i, sum_(i=1)^d c_i x_i) = sum_(i=1)^d x_i mat(delim: "[", c_i I_(k times k), a_i; a_i^T, c_i). $])

注意矩阵 $mat(delim: "[", c_i I_(k times k), a_i; a_i^T, c_i)$ 对所有 $i$ 都是对称的。这与 (1.206) 右端第一个矩阵对称这一事实一起，说明 $F(x) ⪰ 0$ 是 LMI，从而完成证明。

#lead2([SOCP $arrow.r$ SDP])[我们已经弄清 $F_i(x) ⪰ 0$ 对所有 $i$ 都是 LMI。于是有多个 LMI，而 SDP 的标准形式需要单个 LMI。好消息是，这样的多个 LMI 可以合并为单个 LMI。技巧如下：]

#eqn("1.207", $ F_1(x), ..., F_m(x) ⪰ 0 <==> F(x) := mat(delim: "[", F_1(x), 0, dots.c, 0; 0, F_2(x), dots.c, dots.v; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, F_m(x)) ⪰ 0. $)

(1.207) 的证明很直接，只需用到半正定的定义——请自行验证。利用这一点，可以将问题 (1.198) 改写为：

#eqn("1.208", $ min_(x in RR^d) w^T x : quad F(x) ⪰ 0, quad F x = g. $)

因此，我们证明了 SOCP 可以转化为 SDP，从而证明包含 SOCP。

#lead2([回顾“舒尔补引理”])[假设 $A succ 0$，$C$ 对称，则]

#eqs("1.209", $ X := mat(delim: "[", A, B; B^T, C) ⪰ 0 <==> cal(S) := C - B^T A^(-1) B ⪰ 0. $)

证明需要两个方向的蕴含关系，下面逐一完成。

#lead2([前向方向的证明])[注意出发点是 $X ⪰ 0$。结合半正定的定义，这促使我们考虑如下函数：]

#eqn("1.210", $ f(x, y) = [x^T y^T] mat(delim: "[", A, B; B^T, C) mat(delim: "[", x; y) $)

其中 $x in RR^p$，$y in RR^q$。关于函数 $f(x, y)$ 的一个关键观察使我们能看到它与我们关心的补 $cal(S)$ 之间的关系，从而证明前向方向。为了弄清其含义，先把 (1.210) 改写为：

#eqn("1.211", $ f(x, y) = x^T A x + 2 x^T B y + y^T C y. $)

这里的关键观察是：$f(x, y)$ 关于 $x$ 是严格凸的。为什么？因为 $A succ 0$（由给定假设）以及凸性的二阶条件。因此，$f(x, y)$ 有最小值，并在满足 $nabla_x f(x^*, y) = 0$ 的点处取得。直接计算得到：$x^* = - A^(-1) B y$。

为了把这个关键观察与我们关心的补 $cal(S)$ 联系起来，定义最小值：

#eq([$ g(y) := min_x f(x, y). $])

将 $x^* = - A^(-1) B y$ 代入上式，得到：

#eqn("1.212", $ g(y) = f(x^*, y) = (A^(-1) B y)^T A (A^(-1) B y) - 2 (A^(-1) B y)^T B y + y^T C y = y^T (C - B^T A^(-1) B) y = y^T cal(S) y $)

其中倒数第二步来自 $(A^(-1))^T = A^(-1)$（$A$ 是对称且可逆的）。

结合 (1.210)，这使我们能容易地证明前向方向。假设感兴趣的矩阵 $X$ 是半正定的。那么公式 (1.210) 意味着对一切 $x, y$ 有 $f(x, y) >= 0$。因此也可以说，对于某个特定的 $x$（比如 $x^*$），函数非负：$f(x^*, y) >= 0$ 对所有 $y$ 成立。结合 $g(y) = f(x^*, y) = y^T cal(S) y$（见 (1.212)），得到：对一切 $y$ 有 $y^T cal(S) y >= 0$。这意味着 $cal(S) ⪰ 0$，从而完成证明。

#lead2([反向（逆）方向的证明])[给定上述公式 (1.210) 和 (1.212)，反向证明同样直接。假设 $cal(S) ⪰ 0$。那么由半正定的定义，对一切 $y$ 有 $0 <= g(y)$（见 (1.212)）。结合定义 $g(y) := min_x f(x, y)$，得到：]

#eqn("1.213", $ 0 <= g(y) <= f(x, y) quad forall x, y. $)

这意味着 $X ⪰ 0$（见 (1.210)），从而完成证明。

#lead("展望")[一个自然的问题是：为什么我们关心 SDP？一个明显的原因是 SDP 有许多应用。特别地，SDP 在通过一种称为 SDP 松弛的著名技术来近似困难的非凸优化问题方面发挥着关键作用。下一节中，我们将深入探讨 SDP 松弛。]
