// 第 5 章 Wasserstein 距离
#import "../style.typ": *
#import "../figures.typ": *

= Wasserstein 距离

度量代数几何中的一个基本问题是距离极小化。我们寻找 $RR^n$ 中簇 $X$ 内最接近给定数据点 $u in RR^n$ 的点。因此我们希望

#eqn("5.1")[$ "minimize" quad norm(x - u) quad "subject to" quad x in X. $]

在第 2 章中，我们针对 $RR^n$ 上的欧几里得距离研究了这个问题。这里，我们考察当距离由多面体范数给出时 (5.1) 的情形。注意 (5.1) 中的最小值总能取到，因为 $X$ 非空且闭。因此至少存在一个最优解。若最优解唯一，我们记它为 $x^*$。在 5.2 与 5.3 节中，我们关注来自最优传输理论的一类特殊多面体范数。相应的距离称为 *Wasserstein 距离*。

== 多面体范数

实向量空间 $RR^n$ 上的范数 $norm(dot)$ 是*多面体范数*，如果其单位球是多面体：

#dmath[$ B = {x in RR^n divides norm(x) <= 1}. $]

更确切地说，$B$ 是中心对称凸多胞形。反过来，$RR^n$ 中每个中心对称凸多胞形 $B$ 都在 $RR^n$ 上定义一种多面体范数。利用单位球，我们可以把优化问题 (5.1) 改述为：

#eqn("5.2")[$ "minimize" quad lambda quad "subject to" quad lambda >= 0 quad "且" quad (u + lambda B) inter X != emptyset. $]

#ex("5.1")[
  $infinity$-范数 $norm(x)_infinity = max_(1 <= i <= n) abs(x_i)$ 的单位球 $B subset RR^n$ 是正立方体 $[-1, +1]^n$。对偶范数 $norm(x)_1 := abs(x_1) + ··· + abs(x_n)$ 的单位球是凸多胞形 $op("conv"){plus.minus e_1, plus.minus e_2, ..., plus.minus e_n} subset RR^n$。后一个多胞形称为*交叉多胞形*（crosspolytope），它把 $n = 3$ 时的八面体推广到 $n >= 4$。 ⋄
]

多面体范数在最优传输理论中非常重要，那里在概率分布空间上使用 Wasserstein 范数。对有限状态空间上的分布会出现多胞形。这将是我们本章后文发展的主要应用。

我们从一般多面体范数开始讨论，即允许单位球 $B$ 为 $RR^n$ 中任意 $n$ 维中心对称多胞形。和之前一样，使用欧几里得内积 $⟨dot, dot⟩$。回忆多胞形 $B$ 的子集 $F$ 称为*面*，如果存在向量 $v in RR^n \\ {0}$ 使得

#dmath[$ F = { x in B divides ⟨x, v⟩ >= ⟨y, v⟩ "对所有" y in B }. $]

称面 $F$ 使线性泛函 $ell (x) := ⟨x, v⟩$ 取极大值。向量 $v$ 是 $F$ 的一个法向量。$B$ 的边界由维数从 0 到 $n-1$ 的面组成。维数最大的面称为*面（facet）*。所有面按包含关系排序构成一个偏序集，称为 $B$ 的*面偏序集*。关于多胞形的入门，见 Ziegler 的著作 [182]。一个重要的组合不变量是 $f$-向量。

#defn("5.2")[
  设 $B subset RR^n$ 是多胞形。$B$ 的 *$f$-向量*为 $f(B) = (f_0, f_1, ..., f_(n-1))$，其中 $f_i$ 是 $B$ 的 $i$ 维面的数目（$0 <= i <= n-1$）。
]

单位球 $B$ 的对偶也是中心对称多胞形，即集合

#dmath[$ B^* = { v in RR^n divides ⟨x, v⟩ <= 1 "对所有" x in B }. $]

由对偶多胞形 $B^*$ 定义的范数 $norm(dot)^*$ 与由 $B$ 给出的范数 $norm(dot)$ 对偶。$B^*$ 的 $f$-向量是 $B$ 的 $f$-向量的逆序。更确切地说，有

#dmath[$ f_i (B^*) = f_(n-1-i) (B) quad "对" quad i = 0, 1, ..., n-1. $]

#ex("5.3")[
  固定单位立方体 $B = [-1, 1]^n$。其对偶是交叉多胞形

  #dmath[$ B^* = op("conv"){plus.minus e_1, plus.minus e_2, ..., plus.minus e_n} subset RR^n. $]

  这里 $e_j$ 是第 $j$ 个标准基向量。立方体的 $i$ 维面数为 $f_i (B) = binom(n, i) · 2^(n-i)$。因此，其 $f$-向量为 $f(B) = (2^n, 2^(n-1) n, ..., 2n) in RR^n$。

  三维交叉多胞形是八面体。立方体 $B$ 有 8 个顶点、12 条棱和 6 个面。由对偶性，八面体 $B^*$ 有 6 个顶点、12 条棱和 8 个面。它们的 $f$-向量为 $f(B) = (8, 12, 6)$ 与 $f(B^*) = (6, 12, 8)$。这些数支配着 $RR^3$ 上相关多面体范数 $norm(dot)_infinity$ 与 $norm(dot)_1$ 的组合结构。 ⋄
]

现在转向 (5.1) 或 (5.2) 中的优化问题。为推导临界方程，我们将利用多胞形 $B$ 的面偏序集对问题作组合分层。下一引理把唯一的面 $F$ 与最优点 $x^*$ 关联起来。

记 $L_F$ 为面 $F$ 在 $RR^n$ 中的线性张成。若 $F$ 的维数为 $j < n$，则 $L_F$ 的维数为 $j+1$，因为原点位于 $B$ 的内部。例如，若 $F$ 是顶点，则 $L_F$ 是经过 $F$ 与原点的直线。若 $F$ 是面，则 $L_F = RR^n$。

#lem("5.4")[
  假设 $X$ 处于一般位置。给定 $u in RR^n$，设 $x^*$ 是 (5.2) 中的最优解，$lambda^*$ 是最优值。则 $x^*$ 唯一，且点 $1/(lambda^*) (x^* - u)$ 位于多胞形 $B$ 的唯一一个面 $F$ 的相对内部。设 $ell_F$ 是在 $B$ 上于 $F$ 处取极大值的线性泛函。则 (5.1) 中的最优点 $x^*$ 可恢复为优化问题

  #eqn("5.3")[$ "Minimize" quad ell_F (x) quad "subject to" quad x in (u + L_F) inter X $]

  的唯一解。
]

#proof[
  我们定义 $lambda^*$ 为 (5.2) 的最优值。由构造，它也是 (5.3) 的最优值。一般位置假设确保仿射空间 $u + L_F$ 与实簇 $X$ 横截相交，且 $x^*$ 是该交的光滑点。一般性假设确保 $(u + lambda^* B) inter X = {x^*}$ 是单点集。因此最优点 $x^*$ 唯一，并且它也是线性泛函 $ell_F$ 在簇 $(u + L_F) inter X$ 上的极小化点。按假设，该线性函数相对于簇是一般的，所以临界点数目有限，且函数值互不相同。 
]

引理 5.4 引出距离极小化问题 (5.1) 的如下策略：对 $B$ 的有限多个面 $F$ 中的每一个，求解 $X$ 上的线性规划 (5.3)，并由这批有限数据确定从 $u$ 到 $X$ 的距离。这分为三个子任务：组合预处理、数值优化，以及（可选的）代数后处理。我们在算法 1–3 中给出这些步骤的高层描述。

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.4pt)
  *算法 1：组合预处理* \
  *输出：* 单位球 $B$ 的所有面 $F$ 的描述。 \
  1　根据 $B$ 的给出方式，应用计算几何中的适当工具计算其所有面。 \
  2　对每个面 $F$，固定一个在 $F$ 上取极大值的线性泛函 $ell_F$，并令 $L_F$ 为 $F$ 的顶点张成的线性空间。 \
  3　返回对 $(ell_F, L_F)$ 的列表，$B$ 的每个面对应一个。
])

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.4pt)
  *算法 2：数值优化* \
  *输入：* 模型 $X$ 与一点 $u in RR^n$；算法 1 的完整输出。 \
  *输出：* (5.1) 的最优解 $x^*$ 及其对应的面 $G$。 \
  1　对单位球 $B$ 的每个面 $F$ 执行： \
  2　　求解优化问题 (5.3)。 \
  3　　存储最优解 $x$ 以及线性子空间 $L_F subset RR^n$ 的一组基。 \
  4　结束循环 \
  5　在所有候选解中，找出到给定数据点 $u$ 的距离最小的解 $x^*$。记录其面 $G$。 \
  6　返回最优解 $x^*$、其关联线性空间 $L_G$ 以及面法向 $ell_G$。
])

#block(width: 100%, above: 9pt, below: 9pt, inset: 8pt, stroke: 0.6pt + luma(160), radius: 2pt, breakable: true, par(first-line-indent: 0pt, leading: 0.8em)[#set text(size: 9.4pt)
  *算法 3：代数后处理* \
  *输入：* 算法 2 给出的 (5.1) 的最优解 $(x^*, G)$。 \
  *输出：* 以 $x^*$ 为零点的多项式环 $QQ[x_1, ..., x_n]$ 中的极大理想。 \
  1　用 Lagrange 乘子给出刻画线性函数 $ell_G$ 在子簇 $(u + L_G) inter X subset RR^n$ 上临界点的多项式方程。 \
  2　从上一步的理想中消去所有表示 Lagrange 乘子的变量。该理想位于 $QQ[x_1, ..., x_n]$ 中。 \
  3　若第 4 步中的理想是极大的，则 \
  4　　称该理想为 $M$。 \
  5　否则 \
  6　　去除多余准素分支，得到 $x^*$ 的极大理想 $M$。 \
  7　结束条件 \
  8　确定 $x^*$ 的次数，即 $QQ[x_1, ..., x_n]\/M$ 在 $QQ$ 上的维数。 \
  9　返回极大理想 $M$ 的生成元及次数。
])

在多面体范数下计算到模型 $X$ 的距离之复杂性有两个组成部分，这在 (5.4) 中清楚可见。一是单位球 $B$ 的组合复杂性，它编码在 $f$-向量 $f(B)$ 中。这种复杂性影响算法 1。诚然，我们没有具体说明计算 $B$ 的面格的细节，读者可参考多面体几何算法的丰富文献。

问题 (5.1) 复杂性的第二个组成部分是求解线性优化问题 (5.3) 的代数复杂性。它支配算法 2。例证见图 5.1 以及例 5.7、5.8 中的讨论。

现在确定当 $F$ 是余维为 $i$ 的面时优化问题 (5.3) 的代数次数。为此，把仿射簇 $X subset RR^n$ 与仿射空间 $L = u + L_F subset RR^n$ 分别替换为它们在复射影空间 $PP^n$ 中的闭包。对相应的射影簇沿用符号 $X$ 与 $L$。下述结果用我们在定义 2.18 与第 4 章中引入的极度表述线性规划 (5.3) 的代数次数。

#thm("5.5")[
  设 $L subset RR^n$ 是余维为 $i-1$ 的一般仿射线性空间，$ell$ 是一般线性型。$ell$ 在 $L inter X$ 上的临界点数目就是极度 $delta_i (X)$。
]

#proof[
  该结果出现在 [44, 定理 5.1] 中。一般线性型在 $RR^n$ 中交 $L inter X$ 上的临界点数目是对偶簇 $(L inter X)^∨$ 的次数。该次数与极度 $delta_i (X)$ 一致。 
]

定理 5.5 用 $X$ 上的优化直接解释了每个极度 $delta_i (X)$。这种解释可用来作为极度的定义。一些读者可能比第 4 章中的定义更喜欢它。

#cor("5.6")[
  若簇 $X$ 处于一般位置，则优化问题 (5.1) 的临界点总数由 $B$ 的 $f$-向量与 $X$ 的极度给出。该数目等于

  #eqn("5.4")[$ delta_n (X) · f_0 (B) + delta_(n-1) (X) · f_1 (B) + ··· + delta_1 (X) · f_(n-1) (B). $]
]

#proof[
  临界点总数为 $alpha_0 · f_0 (B) + ··· + alpha_(n-1) · f_(n-1) (B)$，其中 $alpha_j$ 是对 $j$ 维面，(5.3) 的临界点数目。固定一个 $j$ 维面 $F$。仿射线性空间 $L := u + L_F$ 在 $RR^n$ 中的余维为 $n-j-1$。因为假设 $X$ 处于一般位置，$L$ 相对于 $X$ 是一般的，并且存在一般线性泛函 $ell$ 在 $B$ 上于 $F$ 处取极大值。因此可以应用定理 5.5，我们得到 (5.3) 的临界点数目为 $alpha_j = delta_(n-j) (X)$。 
]

我们在第 2 章学到，簇 $X$ 的极度 $delta_i (X)$ 决定其 ED 度，从而决定 $X$ 的欧几里得距离极小化的代数复杂性。推论 5.6 强调，这不仅适用于欧几里得距离，也适用于多面体范数的类似问题。定理 5.5 的两个极端情形是 $i = 1$ 与 $i = n$。在顶点处接触（$i = n$）只可能在 $X$ 为超曲面时发生，此时 $delta_n (X) = op("degree")(X)$。在面处接触（$i = 1$）可对任意维数的簇发生，只要对偶簇 $X^∨$ 是超曲面。此时 $delta_1 (X) = op("degree")(X^∨)$。

#ex("5.7", title: [在面处接触])[
  假设面 $F$ 是单位球 $B$ 的一个面。则 $L_F = RR^n$，$ell_F$ 是该面的外法向量，除缩放外唯一。此时，优化问题 (5.3) 要求 $ell_F$ 在 $X$ 上的最小值。这种情形对应于图 5.1 中的左图。 ⋄
]

#ex("5.8", title: [在顶点处接触])[
  假设 $F$ 是单位球 $B$ 的一个顶点。当 $X$ 是超曲面时出现这种情形。它对应于图 5.1 中的中图。这里，仿射空间 $u + L_F$ 是连接 $u$ 与 $x^*$ 的直线。该直线与 $X$ 交于一个基数等于 $op("degree")(X)$ 的有限集。最优点 $x^*$ 是该有限集中使线性型 $ell$ 取值最小的实点。 ⋄
]

下面针对 $X$ 是 $RR^3$ 中一般曲面的情形，具体展开引理 5.4 与定理 5.5。

#ex("5.9")[
  考虑 $RR^3$ 中一般 $d$ 次曲面 $X$ 的问题 (5.1) 与 (5.2)。单位球 $B$ 的最优面 $F$ 取决于数据点 $u$ 的位置。若 $dim(F) = 0$，解 $x^*$ 的代数次数为 $delta_3 (X) = d$；若 $dim(F) = 1$，为 $delta_2 (X) = d(d-1)$；若 $dim(F) = 2$，为 $delta_1 (X) = d(d-1)^2$。这里，$x^*$ 是 $(u + lambda^* B) inter X$ 中的唯一一点，其中 $lambda^*$ 是 (5.2) 的最优值。

  图 5.1 对 $d = 2$ 与 $norm(dot)_infinity$ 可视化了这三种情形。簇 $X$ 是绿色球面，它是次数 $d = 2$ 的曲面。$norm(dot)_infinity$ 范数的单位球是立方体 $B = [-1, 1]^3$。图中显示使 $u + lambda^* B$ 与球面 $X$ 相切的最小 $lambda^*$。叉号标出接触点。这是 $X$ 中在 $infinity$-范数下最接近立方体中心白点 $u$ 的点 $x^*$。接触点可以在面上、棱上，或是一个顶点。三种情形下 $x^*$ 的代数次数都是二，即我们可以通过求解二次公式，用数据 $u$ 写出解 $x^*$。若绿色曲面 $X$ 是三次曲面（$d = 3$），则这些极度为 3、6 与 12。 ⋄
]

#fig("5.1", [绿色球面是给定簇 $X$，数据点 $u$ 为白色。我们针对 $norm(dot)_infinity$ 范数求解问题 (5.1)。该范数下的球是立方体。接触点 $x^*$ 用叉号标出。最优面 $F$ 是一个面、顶点或棱。], fig-5-1())

我们的几何讨论可以转化为最优点 $x^*$ 与最优值 $lambda^*$ 的分段代数公式。这依赖算法 3 中的代数后处理。在定理 5.14 中，将针对一个统计场景明确执行这一过程。在该场景中，$X$ 同样是三维空间中的二次曲面，就像图 5.1 中的绿球一样。

== 最优传输与独立性模型

现在来到本章标题，即到簇 $X$ 的 Wasserstein 距离。对我们而言，$X$ 将是概率单纯形中的一个独立性模型，由低秩矩阵或张量给出（见第 12 章）。我们使用该单纯形上的 Wasserstein 度量来度量距离。这是一类在最优传输理论中重要的多面体范数。

现在给出相关定义。有限集 $[n] = {1, 2, ..., n}$ 上的概率分布是 $(n-1)$ 维概率单纯形中的点 $nu$：

#dmath[$ Delta_(n-1) := { (nu_1, ..., nu_n) in RR_(>= 0)^n divides nu_1 + ··· + nu_n = 1 }. $]

我们将借助 Wasserstein 距离把这个单纯形变成度量空间。为定义这一概念，首先把有限状态空间 $[n]$ 变成有限度量空间。$[n]$ 上的度量由固定一个元素非负的对称 $n times n$ 矩阵 $d = (d_(i j))$ 给出。这些元素满足 $d_(i i) = 0$ 以及对一切 $i, j, k$ 有 $d_(i k) <= d_(i j) + d_(j k)$。

#defn("5.10")[
  给定两个概率分布 $mu, nu in Delta_(n-1)$，考虑下述线性规划问题，其中 $z = (z_1, ..., z_n)$ 是决策变量：

  #eqn("5.5")[$ "Maximize" quad sum_(i=1)^n (mu_i - nu_i) z_i quad "subject to" quad abs(z_i - z_j) <= d_(i j) quad "对所有" 1 <= i < j <= n. $]

  (5.5) 的最优值记作 $W_d (mu, nu)$，它是 $mu$ 与 $nu$ 之间的 *Wasserstein 距离*。
]

问题 (5.5) 的最优解 $z^*$ 称为两个概率分布 $mu$ 与 $nu$ 的*最优判别器*。它满足 $W_d (mu, nu) = ⟨mu - nu, z^*⟩$，其中 $⟨dot, dot⟩$ 是 $RR^n$ 上的欧几里得内积。最优判别器 $z^*$ 的坐标 $z_i^*$ 是状态空间 $[n]$ 上的权重，它们最能区分 $mu$ 与 $nu$。线性规划 (5.5) 是最优传输问题的 Kantorovich 对偶。线性规划 (5.5) 的可行区域无界，因为它在平移

#dmath[$ bold(1) = (1, 1, ..., 1) in RR^n $]

下不变。对直线 $RR bold(1)$ 取商后它是紧的。这引出下述定义。

#defn("5.11")[
  有限度量空间 $([n], d)$ 的 *Lipschitz 多胞形*等于

  #eqn("5.6")[$ P_d = { z in RR^n \/ RR bold(1) divides abs(z_i - z_j) <= d_(i j) quad "对所有" 1 <= i < j <= n }. $]
]

注意 $dim(P_d) <= n-1$。Lipschitz 多胞形在热带几何中很突出（见 [133, 第 7 章]），那里称为*多面热带体*（polytropes）。多面热带体是 $RR^n \/ RR bold(1)$ 的子集，它在经典意义与热带意义下都是凸的。对偶多胞形 $P_d^*$ 位于与直线 $RR bold(1)$ 垂直的超平面中。我们称 $P_d^*$ 为*根多胞形*，因为其顶点除缩放外是 Lie 型 $A_(n-1)$ 根系中的元素 $e_i - e_j$。根多胞形等于

#eqn("5.7")[$ P_d^* = { x in RR^n divides max_(z in P_d) ⟨x, z⟩ <= 1 } = op("conv"){ 1/d_(i j) (e_i - e_j) divides 1 <= i, j <= n }. $]

这是中心对称多胞形，因为度量 $d$ 满足 $d_(i j) = d_(j i)$。

#prop("5.12")[
  概率单纯形 $Delta_(n-1)$ 上的 Wasserstein 度量 $W_d$ 等于单位球为根多胞形 $P_d^*$ 的多面体范数。因此 5.1 节的所有结果都适用于 Wasserstein 度量。
]

#proof[
  固定单位球为 $P_d^*$ 的多面体范数。在该范数下 $mu$ 与 $nu$ 之间的距离是使 $mu in nu + lambda P_d^*$ 的最小实数 $lambda$，等价地，$1/lambda (mu - nu) in P_d^*$。由对偶多胞形的定义，这个最小 $lambda$ 是 $⟨mu - nu, z⟩$ 在单位球的对偶 $(P_d^*)^*$ 中所有点 $z$ 上的最大值。但这个对偶正是 Lipschitz 多胞形，因为对多胞形有双对偶 $(P_d^*)^* = P_d$。因此 $mu$ 与 $nu$ 之间的距离等于 $W_d (mu, nu)$，即 (5.5) 的最优值。 
]

#ex("5.13")[
  设 $n = 4$，固定 4-圈上图距离给出的有限度量

  #eqn("5.8")[$ d = mat(0, 1, 1, 2; 1, 0, 2, 1; 1, 2, 0, 1; 2, 1, 1, 0). $]

  四面体 $Delta_3$ 上的诱导度量由 Lipschitz 多胞形

  #dmath[$ P_d = { (x_1, x_2, x_3, x_4) in RR^4 \/ RR bold(1) divides abs(x_1 - x_2) <= 1, abs(x_1 - x_3) <= 1, abs(x_2 - x_4) <= 1, abs(x_3 - x_4) <= 1 } $]
  #dmath[$ = op("conv"){ plus.minus (1, 0, 0, -1), plus.minus (1/2, -1/2, -1/2, 1/2), plus.minus (0, 1, -1, 0) } $]

  给出。注意这个三维多胞形是八面体。因此其对偶是立方体：

  #dmath[$ P_d^* = { (y_1, y_2, y_3, y_4) in (RR bold(1))^perp divides abs(y_1 - y_4) <= 1, abs(y_2 - y_3) <= 1, abs(y_2 + y_3) <= 1 } $]
  #dmath[$ = op("conv"){ plus.minus (1, -1, 0, 0), plus.minus (1, 0, -1, 0), plus.minus (0, 1, 0, -1), plus.minus (0, 0, 1, -1) }. $]

  这是四面体 $Delta_3$ 上由 $d$ 诱导的 Wasserstein 度量的单位球。图 5.1 图示了关于该度量从一点到曲面的距离。 ⋄
]

我们希望计算从给定概率分布 $mu$ 到固定离散统计模型的距离。现在把这个模型记为

#dmath[$ cal(M) subset Delta_(n-1). $]

这是 [43, 44] 中研究的场景。本章余下部分基于这两篇文章的表述。按照代数统计 [167] 的惯例，假设 $cal(M)$ 由未知量 $nu = (nu_1, ..., nu_n)$ 的多项式定义。因此

#dmath[$ cal(M) = X inter Delta_(n-1) $]

其中 $X$ 是 $RR^n$ 中某个代数簇。我们的任务是求解下述优化问题：

#eqn("5.9")[$ W_d (mu, cal(M)) := min_(nu in cal(M)) W_d (mu, nu) = min_(nu in cal(M)) max_(x in P_d) ⟨mu - nu, x⟩. $]

计算这个量意味着求解非凸优化问题。我们的目标是研究该问题，并用几何、代数与组合学方法提出求解策略。我们在算法 1–3 中总结了这些策略。欧几里得度量与 Kullback–Leibler 散度的类似策略见第 2 章与第 11 章。

本节以四面体 $Delta_3$ 的详细案例研究作结，其点是两个二元随机变量的联合概率分布。2 比特独立性模型 $cal(M) subset Delta_3$ 由所有元素和为一的非负秩一 $2 times 2$ 矩阵组成。该模型有参数表示

#eqn("5.10")[$ mat(nu_1, nu_2; nu_3, nu_4) = mat(p q, p(1-q); (1-p)q, (1-p)(1-q)), quad (p, q) in [0, 1]^2. $]

因此，$cal(M)$ 是四面体 $Delta_3$ 中由方程 $nu_1 nu_4 = nu_2 nu_3$ 定义的曲面。下一定理给出该独立性模型的最优值函数与解函数。我们使用例 5.13 中的 Wasserstein 度量 $W_d$。关于定理 5.14 的证明及一个更简单的例子，可参考 Çelik、Jamneshan、Montúfar、Sturmfels 与 Venturello 的文章 [43]。

定理 5.14 涉及八种情形的区分。$Delta_3$ 的这一划分如图 5.2 所示。后四种情形各自又分为两个子情形，因为公式中的分子是 $mu_1 mu_4 - mu_2 mu_3$ 的绝对值。这个 $2 times 2$ 行列式的符号对于分段代数函数的片段很重要。因此，四面体 $Delta_3$ 被分成 12 个区域。在每个区域上，最优值映射 $mu |-> W_d (mu, cal(M))$ 是一个代数函数。

#thm("5.14")[
  从分布 $mu in Delta_3$ 到模型 $cal(M)$ 的 Wasserstein 距离等于

  #block(width: 100%, above: 0.4em, below: 0.4em, {
    set par(first-line-indent: 0pt, leading: 0.78em)
    set text(size: 8.8pt)
    [
    $ W_d (mu, cal(M)) = cases(
      2 sqrt(mu_1)(1 - sqrt(mu_1)) - mu_2 - mu_3 & "若" (mu_1 >= mu_4, sqrt(mu_1) >= mu_1 + mu_2, sqrt(mu_1) >= mu_1 + mu_3),
      2 sqrt(mu_2)(1 - sqrt(mu_2)) - mu_1 - mu_4 & "若" (mu_2 >= mu_3, sqrt(mu_2) >= mu_1 + mu_2, sqrt(mu_2) >= mu_2 + mu_4),
      2 sqrt(mu_3)(1 - sqrt(mu_3)) - mu_1 - mu_4 & "若" (mu_3 >= mu_2, sqrt(mu_3) >= mu_1 + mu_3, sqrt(mu_3) >= mu_3 + mu_4),
      2 sqrt(mu_4)(1 - sqrt(mu_4)) - mu_2 - mu_3 & "若" (mu_4 >= mu_1, sqrt(mu_4) >= mu_2 + mu_4, sqrt(mu_4) >= mu_3 + mu_4),
      abs(mu_1 mu_4 - mu_2 mu_3)\/(mu_1 + mu_2) & "若" (mu_1 >= mu_4, mu_2 >= mu_3, mu_1 + mu_2 >= sqrt(mu_1), mu_1 + mu_2 >= sqrt(mu_2)),
      abs(mu_1 mu_4 - mu_2 mu_3)\/(mu_1 + mu_3) & "若" (mu_1 >= mu_4, mu_3 >= mu_2, mu_1 + mu_3 >= sqrt(mu_1), mu_1 + mu_3 >= sqrt(mu_3)),
      abs(mu_1 mu_4 - mu_2 mu_3)\/(mu_2 + mu_4) & "若" (mu_4 >= mu_1, mu_2 >= mu_3, mu_2 + mu_4 >= sqrt(mu_4), mu_2 + mu_4 >= sqrt(mu_2)),
      abs(mu_1 mu_4 - mu_2 mu_3)\/(mu_3 + mu_4) & "若" (mu_4 >= mu_1, mu_3 >= mu_2, mu_3 + mu_4 >= sqrt(mu_4), mu_3 + mu_4 >= sqrt(mu_3)),
    ). $

  解函数 $Delta_3 -> cal(M)$、$mu |-> nu^* (mu)$ 由下述公式给出（采用相同的情形区分）：

  #text(size: 8.6pt)[
  $ nu^* (mu) = cases(
    (mu_1, sqrt(mu_1) - mu_1, sqrt(mu_1) - mu_1, -2 sqrt(mu_1) + mu_1 + 1),
    (sqrt(mu_2) - mu_2, mu_2, -2 sqrt(mu_2) + mu_2 + 1, sqrt(mu_2) - mu_2),
    (sqrt(mu_3) - mu_3, -2 sqrt(mu_3) + mu_3 + 1, mu_3, sqrt(mu_3) - mu_3),
    (-2 sqrt(mu_4) + mu_4 + 1, sqrt(mu_4) - mu_4, sqrt(mu_4) - mu_4, mu_4),
    (mu_1, mu_2, mu_1 (mu_3 + mu_4)\/(mu_1 + mu_2), mu_2 (mu_3 + mu_4)\/(mu_1 + mu_2)),
    (mu_1, mu_1 (mu_2 + mu_4)\/(mu_1 + mu_3), mu_3, mu_3 (mu_2 + mu_4)\/(mu_1 + mu_3)),
    (mu_2 (mu_1 + mu_3)\/(mu_2 + mu_4), mu_2, mu_4 (mu_1 + mu_3)\/(mu_2 + mu_4), mu_4),
    (mu_3 (mu_1 + mu_2)\/(mu_3 + mu_4), mu_4 (mu_1 + mu_2)\/(mu_3 + mu_4), mu_3, mu_4),
  ). $]
  ]})

  分隔各种情形的边界由曲面

  #dmath[$ {mu in Delta_3 divides mu_1 - mu_4 = 0, mu_1 + mu_2 >= sqrt(mu_1), mu_1 + mu_3 >= sqrt(mu_1)} $]

  以及

  #dmath[$ {mu in Delta_3 divides mu_2 - mu_3 = 0, mu_1 + mu_2 >= sqrt(mu_2), mu_2 + mu_4 >= sqrt(mu_2)} $]

  给出。
]

== Wasserstein 与 Segre–Veronese 簇的交汇

上一节末尾，我们研究了从三维概率单纯形中的概率分布 $mu$ 到秩一 $2 times 2$ 矩阵簇的 Wasserstein 距离。现在转向一般情形。设 $cal(M)$ 是 $Delta_(n-1) subset RR^n$ 中任意光滑簇。暂时不指定统计模型 $cal(M)$；本节后文它将是一个独立性模型。此外，设 $d = (d_(i j)) in RR^(n times n)$ 在有限状态空间 $[n]$ 上诱导一个度量。以下是度量 $([n], d)$ 的三个例子：

#bullist((
  [任意有限集 $[n]$ 上的离散度量，其中对不同的 $i, j$ 有 $d_(i j) = 1$。],
  [ $[m_1] times ··· times [m_k]$ 上的 $L_0$-度量，其中 $d_(i j) = abs({l divides i_l != j_l})$。这里 $i = (i_1, ..., i_k)$ 与 $j = (j_1, ..., j_k)$ 是该笛卡尔积中的元素。],
  [ $[m_1] times ··· times [m_k]$ 上的 $L_1$-度量，其中 $d_(i j) = sum_(l=1)^k abs(i_l - j_l)$。],
))

#fig("5.2", [定理 5.14 的最优值函数对四面体的细分（左）。红色曲面由四片组成，它们与蓝色曲面一起分隔定理 5.14 中的八种情形。红色曲面与其相交的棱之间围成四个凸区域。这些区域代表定理 5.14 的前四种情形。其余四个区域各由两片红色曲面与两片蓝色曲面界定，对应后四种情形。这四个区域中的每一个又被模型分成两半。我们的可视化没有画出这一点。两侧由行列式 $mu_1 mu_4 - mu_2 mu_3$ 的符号决定。两个蓝色曲面（右）标出具有多个最优解的点 $mu in Delta_3$。], image("../figures/fig-5-2.svg", width: 80%))

对后两种度量，相关独立性模型的状态数分别为 $n = m_1 ··· m_k$。上述三个度量都是*图度量*。这意味着存在顶点集为 $[n]$ 的无向简单图 $G$，使得 $d_(i j)$ 是 $G$ 中从 $i$ 到 $j$ 的最短路长度。相应的 Wasserstein 球称为*对称棱多胞形*。这些多胞形的组合学在 [44, 第 4 节] 中研究。

对任意 $mu in Delta_(n-1)$，现在求到模型 $cal(M)$ 的 Wasserstein 距离 $W_d (mu, cal(M))$。回忆命题 5.12：Wasserstein 度量的单位球是根多胞形 $P_d^* = op("conv"){1/d_(i j) (e_i - e_j) divides 1 <= i, j <= n}$。和之前一样，为计算 $W_d (mu, cal(M))$，我们遍历单位球 $B = P_d^*$ 的面，并求解引理 5.4 中的优化问题。也就是说，对多胞形 $B$ 的一个固定面 $F$，求解：

#eqn("5.11")[$ "Minimize" quad ell_F = ell_F (nu) quad "subject to" quad nu in (mu + L_F) inter cal(M), $]

其中 $ell_F$ 是 $RR^n$ 上在 $B$ 上于 $F$ 处取极大值的任意线性泛函。

设 $cal(F)$ 是满足如下条件的对 $(i, j)$ 的集合：点 $1/d_(i j) (e_i - e_j)$ 是 $B$ 的顶点且位于 $F$ 中。面 $F$ 张成的线性空间为

#dmath[$ L_F = { sum_((i, j) in cal(F)) lambda_(i j) (e_i - e_j) divides lambda_(i j) in RR }. $]

用此记号，(5.11) 的决策变量是 $(i, j) in cal(F)$ 对应的乘子 $lambda_(i j)$。该问题的代数复杂性由极度给出（定理 5.5）。组合复杂性由 Wasserstein 球 $B = P_d^*$ 的面结构支配。二者在推论 5.6 中结合。

现在对 $cal(M) subset Delta_(n-1)$ 是离散随机变量的独立性模型（由秩一张量给出）的情形展开计算。用 $(m)_r$ 表示具有 $m$ 个可能结果、$r$ 次试验的多项分布，它可以解释为 $[m] = {1, 2, ..., m}$ 上 $r$ 个独立同分布随机变量的无序集。若 $r = 1$，省略下标 $r$。对整数 $m_1, ..., m_k$ 与 $r_1, ..., r_k$，考虑由 $k$ 个独立多项分布 $(m_1)_(r_1), ..., (m_k)_(r_k)$ 给出的模型 $cal(M)$。把这个独立性模型记为

#dmath[$ cal(M) = ((m_1)_(r_1), ..., (m_k)_(r_k)). $]

模型 $cal(M)$ 的状态数等于

#dmath[$ n = product_(i=1)^k binom(m_i + r_i - 1, r_i). $]

#ex("5.15")[
  簇 $cal(M) = (2^2, 2)$ 是三个二元随机变量的独立性模型，其中前两个同分布。该模型有 $n = 6$ 个状态。注意 $cal(M)$ 是由正方形 $[0, 1]^2$ 到单纯形 $Delta_5$ 的映射

  #dmath[$ (p, q) |-> (p^2 q, 2p(1-p)q, (1-p)^2 q, p^2 (1-q), 2p(1-p)(1-q), (1-p)^2 (1-q)) $]

  的像。我们的参数化按顺序 $00, 10, 20, 01, 11, 21$ 列出 $n = 6$ 个状态。它们是关联图 $G$ 的顶点，$G$ 是一条 3-链与一条 2-链的乘积。 ⋄
]

#ex("5.16")[
  下述四个模型用于 [44, 第 6 节] 的案例研究：带有 $[2]^3$ 上 $L_0$-度量的 3 比特模型 $(2, 2, 2)$；带有 $[3]^2$ 上 $L_1$-度量的两个三值变量模型 $(3, 3)$；带有 $[7]$ 上离散度量的六个同分布二元变量模型 $(2^6)$；以及带有 $[3] times [2]$ 上 $L_1$-度量的例 5.15 中的模型 $(2^2, 2)$。在表 5.1 中，我们报告每个模型 Wasserstein 球的 $f$-向量，从而提示组合复杂性。 ⋄
]

#tab("5.1", [例 5.16 中四个模型的 Wasserstein 球的 $f$-向量。], table(
  columns: 5,
  align: (left, center, center, left, left),
  stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 4 { (bottom: 0.8pt) } else { none },
  inset: 4pt,
  text(size: 8.6pt)[$cal(M)$], text(size: 8.6pt)[$n$], text(size: 8.6pt)[$dim(cal(M))$], text(size: 8.6pt)[度量 $d$], text(size: 8.6pt)[$(n-1)$-多胞形 $P_d^*$ 的 $f$-向量],
  text(size: 8.6pt)[$(2, 2, 2)$], text(size: 8.6pt)[$8$], text(size: 8.6pt)[$3$], text(size: 8.6pt)[$L_0 = L_1$], text(size: 8.6pt)[$(24, 192, 652, 1062, 848, 306, 38)$],
  text(size: 8.6pt)[$(3, 3)$], text(size: 8.6pt)[$9$], text(size: 8.6pt)[$4$], text(size: 8.6pt)[$L_1$], text(size: 8.6pt)[$(24, 216, 960, 2298, 3048, 2172, 736, 82)$],
  text(size: 8.6pt)[$(2^6)$], text(size: 8.6pt)[$7$], text(size: 8.6pt)[$1$], text(size: 8.6pt)[离散], text(size: 8.6pt)[$(42, 210, 490, 630, 434, 126)$],
  text(size: 8.6pt)[$(2^2, 2)$], text(size: 8.6pt)[$6$], text(size: 8.6pt)[$2$], text(size: 8.6pt)[$L_1$], text(size: 8.6pt)[$(14, 60, 102, 72, 18)$],
))

按照代数统计的惯例，我们把上面引入的独立性模型（单纯形中的半代数集）替换为它在射影空间中的复 Zariski 闭包。这使我们能计算优化问题的代数次数。独立性模型在代数几何中对应于 *Segre–Veronese 簇*。Segre–Veronese 簇 $cal(M) = ((m_1)_(r_1), ..., (m_k)_(r_k))$ 是 $PP^(m_1-1) times ··· times PP^(m_k-1)$ 到部分对称张量射影空间 $PP(S^(r_1) (RR^(m_1)) times ··· times S^(r_k) (RR^(m_k)))$ 的嵌入。

该射影空间等于 $PP^(n-1)$，其中 $n = product_(i=1)^k binom(m_i + r_i - 1, r_i)$。按定义，Segre–Veronese 簇 $cal(M)$ 是该射影空间中所有秩一张量的集合。$cal(M)$ 的维数为 $bold(m) := m_1 + ··· + m_k - k$。秩一张量将在第 12 章更详细地讨论。其体积见 12.3 节。

#ex("5.17")[
  设 $k = 2$。Segre–Veronese 簇 $cal(M) = (2^2, 2)$ 是 $PP^1 times PP^1$ 到 $PP^5$ 的嵌入。这是一个次数为四的环面曲面。其点是格式为 $2 times 2 times 2$、且对前两个指标对称的秩一张量。该模型出现在表 5.3 的最后一行。 ⋄
]

Segre–Veronese 簇 $cal(M)$ 的 Chern 类计算最初出现在 Luca Sodomaco 的博士论文 [160, 第 5 章] 中。我们利用定理 4.20 中联系 Chern 类与极度的公式得到极度。这里陈述该计算的结果，它发表在 [113, 命题 6.11] 中。

#thm("5.18")[
  沿用上述记号，Segre–Veronese 簇的极度由下式给出：

  #eqn("5.12")[$ delta_(j+1) (cal(M)) = sum_(i=0)^(bold(m)-j) (-1)^i binom(bold(m) + 1 - i, j + 1) (bold(m) - i)! sum_(alpha in cal(A)) product_(l=1)^k (binom(m_l, alpha_l) r_l^(m_l - 1 - alpha_l))/((m_l - 1 - alpha_l)!) , $]

  其中 $cal(A) = {alpha in NN^k divides alpha_1 + ··· + alpha_k = i "且" alpha_i <= m_i - 1 "对" i = 1, ..., k}$。
]

下面从二元情形开始，对若干特殊情形考察该公式。

#cor("5.19")[
  设 $cal(M)$ 是 $k$ 比特独立性模型（即 $r_1 = ··· = r_k = 1$ 且 $m_1 = ··· = m_k = 2$ 的情形）。公式 (5.12) 特化为

  #eqn("5.13")[$ delta_(j+1) (cal(M)) = sum_(i=0)^(k-j) (-1)^i binom(k + 1 - i, j + 1) (k - i)! binom(k, i) 2^i. $]
]

用代数几何语言说，模型 $cal(M)$ 是 $(PP^1)^k$ 到 $PP^(2^k - 1)$ 的 Segre 嵌入。这是与 $k$ 维单位立方体关联的环面簇。其次数等于该立方体的归一化体积，即 $k!$。对偶簇 $cal(M)^∨$ 是次数为 $delta_1$ 的超曲面，称为格式 $2^k$ 的*超行列式*。例如，对 $k = 3$，这个 $PP^7$ 中的超曲面是 $2 times 2 times 2$ 超行列式。该超行列式是八个未知量的四次齐次多项式。我们在例 3.16 中计算过它。公式 (5.13) 中 $k$ 比特独立性模型的极度对 $k <= 7$ 显示在表 5.2 中。

现在简要讨论两个随机变量的独立性模型 $(m_1, m_2)$。这些是秩一 $m_1 times m_2$ 矩阵的经典行列式簇。这里 $n = m_1 m_2$，$bold(m) = m_1 + m_2 - 2$。

#cor("5.20")[
  $PP^(n-1)$ 中的 Segre 簇 $cal(M) = PP^(m_1-1) times PP^(m_2-1)$ 的极度为

  #dmath[$ delta_(j+1) (cal(M)) = sum_(i=0)^(m_1 + m_2 - 2 - j) (-1)^i binom(m_1 + m_2 - 1 - i, j + 1) (m_1 + m_2 - 2 - i)! sigma(i), $]

  其中 $sigma(i) = sum_s (binom(m_1, s))/((m_1 - 1 - s)!) · (binom(m_2, i - s))/((m_2 - 1 - i + s)!)$，求和遍历使 $m_1 - 1 - s$ 与 $m_2 - 1 - i + s$ 都非负的整数 $s$ 集合。
]

#tab("5.2", [$k <= 7$ 时 $k$ 比特独立性模型的极度 $delta_(j+1) (cal(M))$。满足 $delta_(j+1) (cal(M)) != 0$ 的指标 $j$ 从 0 到 $k$。标为 0 的底行包含超行列式 $cal(M)^∨$ 的次数。在反对角线（$j = k$）上，我们得到 $op("degree")(cal(M)) = k!$。第一列（$k = 2$）的条目对应图 5.1 中的三种场景，其中每个代数次数都等于 2。], table(
  columns: 7,
  align: center,
  stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 8 { (bottom: 0.8pt) } else { none },
  inset: 3.8pt,
  text(size: 8.4pt)[$j$], text(size: 8.4pt)[$k=2$], text(size: 8.4pt)[$k=3$], text(size: 8.4pt)[$k=4$], text(size: 8.4pt)[$k=5$], text(size: 8.4pt)[$k=6$], text(size: 8.4pt)[$k=7$],
  text(size: 8.4pt)[$7$], [], [], [], [], [], text(size: 8.4pt)[$5040$],
  text(size: 8.4pt)[$6$], [], [], [], [], text(size: 8.4pt)[$720$], text(size: 8.4pt)[$30240$],
  text(size: 8.4pt)[$5$], [], [], [], text(size: 8.4pt)[$120$], text(size: 8.4pt)[$3600$], text(size: 8.4pt)[$80640$],
  text(size: 8.4pt)[$4$], [], [], text(size: 8.4pt)[$24$], text(size: 8.4pt)[$480$], text(size: 8.4pt)[$7920$], text(size: 8.4pt)[$124320$],
  text(size: 8.4pt)[$3$], [], text(size: 8.4pt)[$6$], text(size: 8.4pt)[$72$], text(size: 8.4pt)[$840$], text(size: 8.4pt)[$9840$], text(size: 8.4pt)[$120960$],
  text(size: 8.4pt)[$2$], text(size: 8.4pt)[$2$], text(size: 8.4pt)[$12$], text(size: 8.4pt)[$96$], text(size: 8.4pt)[$800$], text(size: 8.4pt)[$7440$], text(size: 8.4pt)[$75936$],
  text(size: 8.4pt)[$1$], text(size: 8.4pt)[$2$], text(size: 8.4pt)[$12$], text(size: 8.4pt)[$64$], text(size: 8.4pt)[$440$], text(size: 8.4pt)[$3408$], text(size: 8.4pt)[$30016$],
  text(size: 8.4pt)[$0$], text(size: 8.4pt)[$2$], text(size: 8.4pt)[$4$], text(size: 8.4pt)[$24$], text(size: 8.4pt)[$128$], text(size: 8.4pt)[$880$], text(size: 8.4pt)[$6816$],
))

上述极度作为任何具体 Wasserstein 距离问题的上界。对固定模型 $cal(M)$，定理 5.5 中的等式只在数据 $(ell, L)$ 一般时成立。然而，对 (5.11) 中的优化问题，线性空间 $L = L_F$ 与线性泛函 $ell = ell_F$ 非常特殊。它们依赖于 Lipschitz 多胞形 $P_d$ 以及面 $F$ 相对于模型 $cal(M)$ 的位置。

#prop("5.21")[
  考虑独立性模型 $cal(M) = ((m_1)_(r_1), ..., (m_k)_(r_k))$ 的优化问题 (5.11)，其中给定 Wasserstein 球 $B = P_d^*$ 的面 $F$。假设 $F$ 的余维为 $i$。则 (5.11) 的临界点数目以上界极度 $delta_i (cal(M))$ 为界。
]

#proof[
  (5.11) 的临界点由一个依赖参数 $(mu, ell, L)$ 的多项式方程组的解给出。由定理 5.5，一般参数的临界点数目是极度 $delta_i (cal(M))$。参数延拓定理（定理 3.18）蕴涵：从一般参数过渡到特殊参数时，解的数目只能下降。 
]

#ex("5.22")[
  我们对例 5.16 中的四个独立性模型实验性研究代数次数的下降。用代数几何语言说，这些模型是 $PP^7$ 中的 Segre 三维簇 $PP^1 times PP^1 times PP^1$；$PP^8$ 中秩一 $3 times 3$ 矩阵簇 $PP^2 times PP^2$；$PP^6 = PP(S^6 (RR^2))$ 中的有理正规曲线 $PP^1$（原书此处语境为 $PP^6$ 中的有理正规曲线）；以及 $PP^5 = PP(S^2 (RR^2) times RR^2)$ 中的 Segre–Veronese 曲面 $PP^1 times PP^1$。有限度量 $d$ 在表 5.1 的第四列中指定。表 5.1 的第五列记录了优化问题的组合复杂性。代数复杂性记录在表 5.3 中。

  表 5.3 的第二列给出极度向量 $(delta_0, delta_1, ..., delta_(n-2))$。第三与第四列是计算实验的结果。对每个模型，我们从 $Delta_(n-1)$ 中取 1000 个具有有理坐标的均匀样本 $mu$，求解优化问题 (5.9)。输出是最优解 $nu^*$ 的精确表示，包括指定 $nu^*$ 的最优面 $F$ 及其在 $QQ$ 上的极大理想。最优解 $nu^*$ 的代数次数计算为该极大理想的复零点数目。这个数以上界极度为界（参见命题 5.21）。表 5.3 的第四列显示我们找到的代数次数的平均值。例如，对 3 比特模型 $(2, 2, 2)$，有 $delta_3 = 6$，对应 $P_d^*$ 在 3-维面 $F$ 处与 $cal(M)$ 接触。然而，我们计算中看到的最大次数是 4，平均次数是 2.138。对 4-维面 $F$，有 $delta_4 = 12$。该次数在某些运行中达到。4-维面的次数平均值为 6.382。 ⋄
]

#tab("5.3", [例 5.16 中四个模型的问题 (5.9) 的代数次数。], table(
  columns: 4,
  align: (left, center, center, center),
  stroke: (x, y) => if y == 0 { (top: 0.8pt, bottom: 0.5pt) } else if y == 4 { (bottom: 0.8pt) } else { none },
  inset: 4pt,
  text(size: 8.5pt)[$cal(M)$], text(size: 8.5pt)[极度], text(size: 8.5pt)[最大次数], text(size: 8.5pt)[平均次数],
  text(size: 8.5pt)[$(2, 2, 2)$], text(size: 8.5pt)[$(0, 0, 0, 6, 12, 12, 4)$], text(size: 8.5pt)[$(0, 0, 0, 4, 12, 6, 0)$], text(size: 8.5pt)[$(0, 0, 0, 2.138, 6.382, 3.8, 0)$],
  text(size: 8.5pt)[$(3, 3)$], text(size: 8.5pt)[$(0, 0, 0, 6, 12, 12, 6, 3)$], text(size: 8.5pt)[$(0, 0, 0, 2, 8, 6, 6, 0)$], text(size: 8.5pt)[$(0, 0, 0, 1.093, 3.100, 4.471, 6.0, 0)$],
  text(size: 8.5pt)[$(2^6)$], text(size: 8.5pt)[$(0, 0, 0, 0, 6, 10)$], text(size: 8.5pt)[$(0, 0, 0, 0, 6, 5)$], text(size: 8.5pt)[$(0, 0, 0, 0, 6, 5)$],
  text(size: 8.5pt)[$(2^2, 2)$], text(size: 8.5pt)[$(0, 0, 4, 6, 4)$], text(size: 8.5pt)[$(0, 0, 3, 5, 2)$], text(size: 8.5pt)[$(0, 0, 2.293, 3.822, 2.0)$],
))

本章用多面体范数度量到实代数簇的距离。我们关注范数为 Wasserstein 范数、簇为独立性模型的重要情形。我们强调由单位球的 $f$-向量给出的组合复杂性与由模型极度给出的代数复杂性之间的区别。定理 5.14 使这一区别完全明确。
