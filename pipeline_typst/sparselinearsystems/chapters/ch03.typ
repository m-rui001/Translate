#import "@preview/cetz:0.5.3": canvas, draw
#import "../template.typ": *

// ---------- 本章局部辅助 ----------
#let trim(a, b, rr) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  (a.at(0) + dx / d * rr, a.at(1) + dy / d * rr)
}
#let gnd(p, l, r: 0.16, fill: white) = {
  draw.circle(p, radius: r * 1cm, fill: fill, stroke: 0.75pt + luma(25))
  draw.content(p, text(font: "Times New Roman", size: 8.2pt, l))
}
#let gu(a, b, r: 0.16, stroke: 0.7pt + luma(25)) = draw.line(trim(a, b, r), trim(b, a, r), stroke: stroke)
#let gd(a, b, off: 0, r: 0.16, sw: 0.7pt, col: luma(25)) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let px = -dy / d * off
  let py = dx / d * off
  let a2 = (a.at(0) + px, a.at(1) + py)
  let b2 = (b.at(0) + px, b.at(1) + py)
  draw.line(trim(a2, b2, r + 0.02), trim(b2, a2, r + 0.02), stroke: (paint: col, thickness: sw), mark: (end: "stealth", scale: 0.45))
}
// 曲线弧（三次贝塞尔近似）
#let garc(a, b, ctrl, r: 0.16, stroke: 0.7pt + luma(25), col: luma(25)) = {
  let p1 = trim(a, ctrl, r)
  let p2 = trim(b, ctrl, r)
  draw.bezier((a.at(0), a.at(1)), (a.at(0) + (ctrl.at(0) - a.at(0)) * 1.25, a.at(1) + (ctrl.at(1) - a.at(1)) * 1.25), (b.at(0) + (ctrl.at(0) - b.at(0)) * 1.25, b.at(1) + (ctrl.at(1) - b.at(1)) * 1.25), (b.at(0), b.at(1)), stroke: (paint: col, thickness: 0.7pt), mark: (end: "stealth", scale: 0.45))
}
// 星号矩阵模式：cols 为每行星号所在的列（1 起）；fills 为每行填充元列；col_labels 为顶部列标号；row_labels 为左侧行标号
#let matpat(cx, ytop, n, row_labels, col_labels, stars, fills: (), s: 0.27, parenthesis: true) = {
  let x0 = cx - n * s / 2
  for c in range(n) {
    draw.content((x0 + (c + 0.5) * s, ytop + 0.34), text(size: 6.5pt)[#col_labels.at(c)])
  }
  for r in range(n) {
    let y = ytop - (r + 0.55) * s
    draw.content((x0 - 0.62, y), text(size: 6.5pt)[#row_labels.at(r)])
    if parenthesis {
      draw.content((x0 - 0.14, y), text(size: 8.4pt)[$(]$])
      draw.content((x0 + n * s + 0.14, y), text(size: 8.4pt)[$)$])
    }
    for c in stars.at(r) {
      draw.content((x0 + (c - 0.5) * s, y), text(font: "Times New Roman", size: 8.4pt)[$*$])
    }
    for c in fills.at(r, default: ()) {
      draw.content((x0 + (c - 0.5) * s, y), text(font: "Times New Roman", size: 8.4pt)[$f$])
    }
  }
}

#let red = rgb("#c0392b")

#heading(level: 1, outlined: true, bookmarked: true)[第 3 章　矩阵因子分解引论]

#quote-box[如果说数值分析学家还理解点什么，那必定是高斯消去法。这是最古老、最真实的数值算法……这个算法如此成功，以至于对我们许多人而言，高斯消去法与 $A x = b$ 差不多就是同义词。#h(0.4em)—— Trefethen (1985)]

#quote-box[高斯消去法是求解线性方程组的标准方法。因此，它是最普遍的数值算法之一，在科学计算中起着基础性的作用。#h(0.4em)—— Higham (2011)]

本章介绍高斯消去的基本概念，以及把它表述为矩阵因子分解的方式；这种因子分解可以用多种数学上等价但在算法上不同的方式来表达。

在用无权图刻画高斯消去过程中矩阵的稀疏结构时，可以作一个简化假设：两个非零元相加、相减或相乘的结果仍是非零元。由此可知，若 $A = L U$，且 $cal(E)_L$ 表示有向图 $cal(G)(L)$ 的（有向）边集，则对 $i > j$，
$ a_(i j) != 0 quad "蕴含" quad (i -> j) in cal(E)_L. $
这就是*非抵消假设*。它引出如下观察。#footnote[原版章节经过修订，本章的更正见 https://doi.org/10.1007/978-3-031-25820-6_12]

#remark("观察 3.1", [$A$ 的 LU 因子的稀疏结构满足
$ cal(S){A} subset.eq cal(S){L + U}. $
也就是说，因子中可能含有位于 $A$ 的稀疏结构之外的元素。这样的元素称为*填充元*（filled entry），所有填充元合称*填充*（fill-in）。在 $cal(G)(A)$ 中加入填充后得到的图称为*填充图*。])

LU 因子分解中很少发生数值抵消，而且一般难以预测，在浮点算术中尤其如此。因此，实现中通常不利用这种偶然出现的零，我们也忽略它们出现的可能性。

== 3.1　高斯消去概述

描述高斯消去的传统方式，是系统地逐列消去 $A$ 下三角部分中的元素。假定 $A$ 可分解，这一过程可以形式化地写成依次用列消去矩阵相乘，得到部分消去矩阵的消去序列
#eqn("3.1")[$ A = A^((1)), A^((2)), dots, A^((n)) $]
如下：
$ A^((1)) -> A^((2)) = C_1 A^((1)) -> A^((3)) = C_2 C_1 A^((1)) -> dots -> A^((n)) = C_(n-1) dots C_2 C_1 A^((1)). $
单位下三角矩阵 $C_i$（$1 <= i <= n-1$）称为*列消去矩阵*。按元素写出，假定 $a_(1 1) = a_(1 1)^((1)) != 0$，第一步 $C_1 A^((1)) = A^((2))$ 为
$ mat(
  1, , , , ;
  -a_(2 1)^((1)) \/ a_(1 1)^((1)), 1, , , ;
  -a_(3 1)^((1)) \/ a_(1 1)^((1)), , 1, , ;
  dots.v, , , dots.down, ;
  -a_(n 1)^((1)) \/ a_(1 1)^((1)), , , , 1
) mat(
  a_(1 1)^((1)), a_(1 2)^((1)), dots.h.c, a_(1 n)^((1));
  a_(2 1)^((1)), a_(2 2)^((1)), dots.h.c, a_(2 n)^((1));
  a_(3 1)^((1)), a_(3 2)^((1)), dots.h.c, a_(3 n)^((1));
  dots.v, dots.v, , dots.v;
  a_(n 1)^((1)), a_(n 2)^((1)), dots.h.c, a_(n n)^((1))
) = mat(
  a_(1 1)^((1)), a_(1 2)^((1)), dots.h.c, a_(1 n)^((1));
  0, a_(2 2)^((2)), dots.h.c, a_(2 n)^((2));
  0, a_(3 2)^((2)), dots.h.c, a_(3 n)^((2));
  dots.v, dots.v, , dots.v;
  0, a_(n 2)^((2)), dots.h.c, a_(n n)^((2))
), $
且只要 $a_(2 2)^((2)) != 0$，第二步 $C_2 A^((2)) = A^((3))$ 为
$ mat(
  1, , , , ;
  , 1, , , ;
  , -a_(3 2)^((2)) \/ a_(2 2)^((2)), 1, , ;
  , dots.v, , dots.down, ;
  , -a_(n 2)^((2)) \/ a_(2 2)^((2)), , , 1
) mat(
  a_(1 1)^((1)), a_(1 2)^((1)), dots.h.c, a_(1 n)^((1));
  0, a_(2 2)^((2)), dots.h.c, a_(2 n)^((2));
  0, a_(3 2)^((2)), dots.h.c, a_(3 n)^((2));
  dots.v, dots.v, , dots.v;
  0, a_(n 2)^((2)), dots.h.c, a_(n n)^((2))
) = mat(
  a_(1 1)^((1)), a_(1 2)^((1)), dots.h.c, a_(1 n)^((1));
  0, a_(2 2)^((2)), dots.h.c, a_(2 n)^((2));
  0, 0, a_(3 3)^((3)), dots.h.c, a_(3 n)^((3));
  dots.v, dots.v, dots.v, , dots.v;
  0, 0, a_(n 3)^((3)), dots.h.c, a_(n n)^((3))
). $
第 $k$ 个部分消去矩阵是 $A^((k))$。$A^((k))$ 中的*活动元素*记为 $a_(i j)^((k))$（$1 <= k <= i, j <= n$；在稀疏情形下，其中许多元素为零），包含活动元素的 $(n-k+1) times (n-k+1)$ 子矩阵称为其*活动子矩阵*。与活动子矩阵关联的图称为第 $k$ 个*消去图*，记为 $cal(G)_k$。若 $cal(S){A}$ 非对称，则 $cal(G)_k$ 是有向图。

每个 $C_k$ 的逆是通过改变所有非对角元素的符号得到的单位下三角矩阵；又因为单位下三角矩阵之积仍是单位下三角矩阵，显然只要 $a_(k k)^((k)) != 0$（$1 <= k < n$），就有
$ A = A^((1)) = C_1^(-1) C_2^(-1) dots.c C_(n-1)^(-1) A^((n)) = L U, $
其中单位下三角矩阵 $L$ 是乘积 $C_1^(-1) C_2^(-1) dots.c C_(n-1)^(-1)$，$U = A^((n))$ 是上三角矩阵。$L$ 的次对角元是矩阵 $C_1 + C_2 + dots.c + C_(n-1)$ 的次对角元之相反数。若 $A$ 是对称正定（SPD）矩阵，则令 $U = D L^T$，LU 因子分解可以写成
$ A = L D L^T, $
这就是免平方根的 Cholesky 分解。它也可以等价地写成 Cholesky 分解
$ A = (L D^(1\/2))(L D^(1\/2))^T, $
其中下三角矩阵 $L D^(1\/2)$ 的对角元为正。

执行 LU 因子分解的过程可以改写为算法 3.1 给出的通用形式。这里每个 $l_(i k)$ 称为*乘数*（multiplier），$a_(k k)^((k))$ 称为*主元*（pivot）。$A$ 可分解的假定意味着对一切 $k$ 都有 $a_(k k)^((k)) != 0$。

算法 3.1 包含三个嵌套循环。把下标分配给循环有六种方式，各循环的范围也不同。不同变体的性能可能随计算机体系结构的不同而显著不同。关键区别在于从矩阵已分解部分访问数据以及把数据作用于尚未分解部分的方式。不过，在精确算术下它们得到相同的 $L$ 和 $U$，因此其中任何一种都可以用来证明 LU 因子分解的理论性质。为区分这些变体，可以用下标分配给循环的次序来命名。$"kij"$ 和 $"kji"$ 变体称为*子矩阵 LU 因子分解*。$"jik"$ 和 $"jki"$ 格式按列计算因子，称为*列因子分解*。最后两种按行推进，是*行因子分解*。行因子分解可以看作对 $A^T$ 施加的列 LU 因子分解。

#algo("3.1", "通用 LU 因子分解",
  input: [可分解矩阵 $A$。],
  output: [LU 因子分解 $A = L U$。],
  lines: (
    AL(0, [$"for" quad "—————" quad "do"$]),
    AL(1, [$"for" quad "—————" quad "do"$]),
    AL(2, [$"for" quad "—————" quad "do"$]),
    AL(3, [$l_(i k) = a_(i k)^((k)) \/ a_(k k)^((k))$]),
    AL(3, [$a_(i j)^((k+1)) = a_(i j)^((k)) - l_(i k) a_(k j)^((k))$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

=== 3.1.1　子矩阵 LU 因子分解

子矩阵 LU 变体的每个最外层步骤计算 $U$ 的一行和 $L$ 的一列。第一步（$k = 1$）为
$ C_1 A = mat(1, 0; -A_(2:n, 1) \/ a_(1 1), I) mat(a_(1 1), A_(1, 2:n); A_(2:n, 1), A_(2:n, 2:n)) = mat(a_(1 1), A_(1, 2:n); 0, S), $
其中 $(n-1) times (n-1)$ 活动子矩阵
$ S = A_(2:n, 2:n) - A_(2:n, 1) A_(1, 2:n) \/ a_(1 1) = A_(2:n, 2:n) - L_(2:n, 1) U_(1, 2:n) $
是 $A$ 关于 $a_(1 1)$ 的 Schur 补。若 $A$ 可分解，则 $S$ 也可分解，过程可以重复。

更一般地，每一步 $k$ 所进行的操作对应于一连串秩一更新。所得的 Schur 补可以用消去序列中矩阵的元素以及所计算因子的元素来表示。经过 $k-1$ 步（$1 < k <= n$）后，$A$ 关于其 $(k-1) times (k-1)$ 顺序主子矩阵的 $(n-k+1) times (n-k+1)$ Schur 补就是部分消去矩阵 $A^((k))$ 的活动子矩阵：
#eqn("3.2")[$ S^((k)) = mat(a_(k k), dots.h.c, a_(k n); dots.v, , dots.v; a_(n k), dots.h.c, a_(n n)) - sum_(j=1)^(k-1) mat(l_(k j); dots.v; l_(n j)) mat(u_(j k), dots.h.c, u_(j n)) = A_(k:n, k:n) - sum_(j=1)^(k-1) L_(k:n, j) U_(j, k:n) = mat(a_(k k)^((k)), dots.h.c, a_(k n)^((k)); dots.v, , dots.v; a_(n k)^((k)), dots.h.c, a_(n n)^((k))) = A_(k:n, k:n)^((k)). $]

若 $A$ 是 SPD 矩阵，则作为子矩阵方法特例的 Cholesky 与 $L D L^T$ 因子分解称为*右看*（fan-out）因子分解。

=== 3.1.2　列 LU 因子分解

在列 LU 因子分解中，算法 3.1 的最外层下标是 $j$。当 $j = 1$ 时，$l_(1 1) = 1$，$L$ 第 1 列的非对角元由 $A$ 第 1 列的相应元素除以 $u_(1 1) = a_(1 1)$ 得到。假定 $L$ 和 $U$ 的前 $j-1$ 列（$1 < j <= n$）已经算好，部分列因子分解可以表示为
$ mat(L_(1:j-1, 1:j-1); L_(j:n, 1:j-1)) U_(1:j-1, 1:j-1) = mat(A_(1:j-1, 1:j-1); A_(j:n, 1:j-1)). $
$U$ 的第 $j$ 列以及随后 $L$ 的第 $j$ 列利用下述恒等式计算：
$ U_(1:j-1, j) = L_(1:j-1, 1:j-1)^(-1) A_(1:j-1, j), quad u_(j j) = a_(j j) - L_(j, 1:j-1) U_(1:j-1, j), $
以及
$ l_(j j) = 1, quad L_(j+1:n, j) = (A_(j+1:n, j) - L_(j+1:n, 1:j-1) U_(1:j-1, j)) \/ u_(j j). $
因此，$U$ 第 $j$ 列的严格上三角部分通过求解三角系统
$ L_(1:j-1, 1:j-1) U_(1:j-1, j) = A_(1:j-1, j) $
确定，而 $L$ 第 $j$ 列的严格下三角部分则作为 $A$ 的第 $j$ 列 $A_(j+1:n, j)$ 与 $L$ 的已有列的线性组合来计算。

若 $A$ 对称且主元可以不加修改地按顺序 $1, 2, dots.c$ 使用，则其列 LU 与 $L D L^T$ 因子分解之间有如下联系。

#remark("观察 3.2", [对称矩阵 $A$ 的 $L D L^T$ 因子分解的第 $j$ 个对角元 $d_(j j)$（$1 <= j <= n$）为
$ d_(j j) = u_(j j) = a_(j j) - sum_(k=1)^(j-1) d_(k k) l_(j k)^2. $
$L$ 因子与列 LU 因子分解所算出的相同；其计算可以写成
$ d_(j j) L_(j+1:n, j) = A_(j+1:n, j) - sum_(k=1)^(j-1) L_(j+1:n, k) d_(k k) l_(j k). $
$U$ 因子等于 $D L^T$。用这种方式计算 $L$ 和 $D$ 称为*左看*（fan-in）因子分解。])

到目前为止，我们一直假定 $A$ 可分解。若 $A$ 非奇异，则存在行置换矩阵 $P$ 使 $P A$ 可分解（定理 1.1）；若对角线上有零，总可以通过置换行使对角线非零。考虑简单的 $2 times 2$ 矩阵 $A$ 及其 LU 因子分解
$ A = mat(delta, 1; 1, 1) = mat(1, 0; delta^(-1), 1) mat(delta, 1; 0, 1 - delta^(-1)). $
若 $delta = 0$，这个因子分解不存在；若 $delta$ 很小，则因子中涉及 $delta^(-1)$ 的元素会很大。但交换 $A$ 的两行后得到
$ P A = mat(1, 1; delta, 1) = mat(1, 0; delta, 1) mat(1, 1; 0, 1 - delta), $
它对一切 $delta != 1$ 都成立。算法 3.2 针对非奇异 $A$ 给出一种基本的列 LU 因子分解方案。每一步消去时交换行，选取所在列中绝对值最大的元素作为下一个主元，叫做*部分选主元*（partial pivoting）。它避免小的主元，并得到行置换矩阵 $P A$ 的 LU 因子分解，其中 $L$ 的每个元素的绝对值至多为 1。实际中，部分选主元（或其他选主元策略）都被纳入所有 LU 因子分解变体。选主元策略将在第 7 章讨论。

#algo("3.2", "带部分选主元的基本列 LU 因子分解",
  input: [非奇异非对称矩阵 $A$。],
  output: [LU 因子分解 $P A = L U$，其中 $P$ 是行置换矩阵。],
  lines: (
    AL(0, [$"交换" A "的行，使" |a_(1 1)| = max{|a_(i 1)| | 1 <= i <= n}$]),
    AL(0, [$l_(1 1) = 1, quad u_(1 1) = a_(1 1), quad L_(2:n, 1) = A_(2:n, 1) \/ a_(1 1)$]),
    AL(0, [$"for" j = 2 : n " do"$]),
    AL(1, [$"求解" L_(1:j-1, 1:j-1) U_(1:j-1, j) = A_(1:j-1, j)$]),
    AL(1, [$z_(1:n-j+1) = A_(j:n, j) - L_(j:n, 1:j-1) U_(1:j-1, j)$]),
    AL(1, [$"对" z, A, L "施加行交换，使" |z_1| = max{|z_i| | 1 <= i <= n - j + 1}.$]),
    AL(1, [$l_(j j) = 1, quad u_(j j) = z_1, quad L_(j+1:n, j) = z_(2:n-j+1) \/ z_1$]),
    AL(0, [$"end for"$]),
  ))

=== 3.1.3　镶边因子分解

通用 LU 因子分解方案并未涵盖所有可能的方法。另一种方法是*镶边*（bordering）因子分解。令 $L$ 的所有对角元为 1，并假定 $L$ 的前 $k-1$ 行和 $U$ 的前 $k-1$ 列（$1 < k <= n$）已经算好（即 $L_(1:k-1, 1:k-1)$ 和 $U_(1:k-1, 1:k-1)$）。在第 $k$ 步，因子必须满足
$ A_(1:k, 1:k) = mat(A_(1:k-1, 1:k-1), A_(1:k-1, k); A_(k, 1:k-1), a_(k k)) = mat(L_(1:k-1, 1:k-1), 0; L_(k, 1:k-1), 1) mat(U_(1:k-1, 1:k-1), U_(1:k-1, k); 0, u_(k k)). $
比较各项，$L$ 第 $k$ 行的下三角部分与 $U$ 第 $k$ 列的上三角部分通过求解
$ L_(k, 1:k-1) U_(1:k-1, 1:k-1) = A_(k, 1:k-1), quad L_(1:k-1, 1:k-1) U_(1:k-1, k) = A_(1:k-1, k) $
得到。然后对角元 $u_(k k)$ 由
$ u_(k k) = a_(k k) - L_(k, 1:k-1) U_(1:k-1, k) $
给出（其中 $u_(1 1) = a_(1 1)$）。

== 3.2　稀疏高斯消去中的填充

这里给出一些描述矩阵因子中填充的简单结果；限制填充的策略将在第 8 章介绍。我们首先来看确定因子中元素位置的规则。假定 $cal(S){A}$ 对称，考虑第 $k$ 步的消去图 $cal(G)_k$。它的顶点是 $n-k+1$ 个尚未消去的顶点。其边集包含 $cal(G)(A)$ 中连接这些顶点的边，以及对应前 $k-1$ 步消去过程中产生的填充元的附加边。图序列 $cal(G)_1 equiv cal(G)(A), cal(G)_2, dots$ 利用 *Parter 规则*递归生成：

> 为从 $cal(G)_k$ 得到消去图 $cal(G)_(k+1)$，删除顶点 $k$，并在 $cal(G)_k$ 中与顶点 $k$ 相邻的顶点之间添加所有可能的边。

记 $cal(G)_k = (cal(V)_k, cal(E)_k)$、$cal(G)_(k+1) = (cal(V)_(k+1), cal(E)_(k+1))$，这可写成
$ cal(V)_(k+1) = cal(V)_k without {k}, quad cal(E)_(k+1) = cal(E)_k union {(i, j) | i, j in "adj"_(cal(G)_k) {k}} without {(i, k) | i in "adj"_(cal(G)_k) {k}}. $
若 $cal(S){A}$ 非对称，则消去图是有向图，Parter 规则推广如下：

> 为从 $cal(G)_k$ 得到消去图 $cal(G)_(k+1)$，删除顶点 $k$，并添加所有满足 $(i ->^cal(G)_k k)$ 且 $(k ->^cal(G)_k j)$ 的边 $(i ->^cal(G)_(k+1) j)$。

#fig("3.1", [Parter 规则的示意。左图为原无向图 $cal(G) = cal(G)_1$，右图为消去顶点 1 后得到的消去图 $cal(G)_2$。红色虚线表示填充边。顶点 ${2, 3, 4}$ 成为一个团。],
  block(width: 88%, canvas({
    draw.scale(1.55)
    // 左图
    let p1 = (2.2, 3.1); let p2 = (2.95, 1.95); let p3 = (1.35, 1.95); let p4 = (3.9, 2.2)
    let p5 = (4.9, 1.95); let p6 = (2.15, 0.55)
    gu(p1, p2); gu(p1, p3); gu(p1, p4); gu(p2, p4); gu(p2, p6); gu(p3, p6); gu(p4, p5)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6])
    // 右图
    let q2 = (6.9, 1.95); let q3 = (5.65, 1.95); let q4 = (7.7, 2.2); let q5 = (8.65, 1.95); let q6 = (6.1, 0.55)
    gu(q2, q4); gu(q2, q6); gu(q3, q6); gu(q4, q5)
    gu(q3, q2, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gu(q3, q4, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gnd(q2, [2]); gnd(q3, [3]); gnd(q4, [4]); gnd(q5, [5]); gnd(q6, [6])
  })))

#fig("3.2", [非对称 $cal(S){A}$ 情形的 Parter 规则示意。左图为原有向图 $cal(G) = cal(G)_1$，右图为消去顶点 1 后得到的有向消去图 $cal(G)_2$。红色虚线表示填充边。],
  block(width: 88%, canvas({
    draw.scale(1.55)
    // 左图
    let p1 = (2.2, 3.1); let p2 = (2.95, 1.95); let p3 = (1.35, 1.95); let p4 = (3.9, 2.2)
    let p5 = (4.9, 1.95); let p6 = (2.15, 0.55)
    gd(p1, p2, off: 0.055); gd(p2, p1, off: 0.055)
    gd(p1, p3, off: 0.055); gd(p3, p1, off: 0.055)
    gd(p1, p4); gd(p2, p4); gd(p2, p6, off: 0.055); gd(p6, p2, off: 0.055)
    gd(p3, p6); gd(p4, p5, off: 0.055); gd(p5, p4, off: 0.055)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6])
    // 右图
    let q2 = (6.9, 1.95); let q3 = (5.65, 1.95); let q4 = (7.7, 2.2); let q5 = (8.65, 1.95); let q6 = (6.1, 0.55)
    gd(q2, q4); gd(q2, q6, off: 0.055); gd(q6, q2, off: 0.055); gd(q3, q6)
    gd(q4, q5, off: 0.055); gd(q5, q4, off: 0.055)
    gd(q2, q3, sw: 0.8pt, col: red); gd(q3, q4, sw: 0.8pt, col: red)
    gnd(q2, [2]); gnd(q3, [3]); gnd(q4, [4]); gnd(q5, [5]); gnd(q6, [6])
  })))

从图论角度看，若 $cal(S){A}$ 对称，Parter 规则说明当 $k$ 被消去时，顶点 $k$ 的邻接集变成一个团。因此，高斯消去系统地生成团。随着消去过程的推进，团会增大，或者多个团结合形成更大的团，这一过程称为*团合并*（clique amalgamation）。含 $m$ 个顶点的团有 $m(m-1) \/ 2$ 条边，但只需存储其顶点表就可以表示它，而无需引用任何边。这使得直接求解器的符号阶段能够在存储和数据移动两方面都获得可观的节省。

Parter 规则的反复应用确定了 $cal(G)(L + L^T)$ 中的所有边：$(i, j)$ 是 $cal(G)(L + L^T)$ 的边，当且仅当 $(i, j)$ 是 $cal(G)(A)$ 的边，或者对某个 $k < i, j$，$(i, k)$ 与 $(k, j)$ 是 $cal(G)(L + L^T)$ 的边。这可以推广到非对称矩阵 $A$ 及其 LU 因子分解：$(i -> j)$ 是有向图 $cal(G)(L + U)$ 的边，当且仅当 $(i -> j)$ 是有向图 $cal(G)(A)$ 的边，或者对某个 $k < i, j$，$(i -> k)$ 与 $(k -> j)$ 是 $cal(G)(L + U)$ 的边。

#fig("3.3", [对称矩阵因子分解过程中填充的示例，消去按自然顺序进行。左图为 $cal(S){A}$，右图为 $cal(S){L + L^T}$，并给出相应的无向图 $cal(G)(A)$ 与 $cal(G)(L + L^T)$。$L + L^T$ 中的填充元记为 $f$。填充图 $cal(G)(L + L^T)$ 中的红色虚线对应填充元。],
  block(width: 98%, canvas({
    draw.scale(1.55)
    let rowl = ([1], [2], [3], [4], [5], [6], [7], [8])
    let coll = ([1], [2], [3], [4], [5], [6], [7], [8])
    matpat(1.55, 5.45, 8, rowl, coll, ((1, 5, 6), (2, 4, 5, 8), (3, 4, 8), (2, 3, 4), (1, 2, 5), (1, 6), (7, 8), (2, 3, 7, 8)))
    matpat(6.05, 5.45, 8, rowl, coll, ((1, 5, 6), (2, 4, 5, 8), (3, 4, 8), (2, 3, 4), (1, 2, 5), (1, 6), (7, 8), (2, 3, 7, 8)),
      fills: ((), (), (), (5, 8), (4, 6, 8), (5, 8), (), (4, 5, 6)), s: 0.25)
    // 左图 G(A)
    let a5 = (1.2, 2.75); let a2 = (2.15, 2.95); let a4 = (3.05, 2.7); let a3 = (3.7, 2.3)
    let a1 = (1.7, 3.1); let a6 = (1.25, 1.75); let a8 = (3.0, 1.65); let a7 = (3.7, 1.65)
    gu(a5, a1); gu(a5, a2); gu(a5, a6); gu(a1, a6); gu(a2, a4); gu(a2, a8); gu(a4, a3); gu(a3, a8); gu(a8, a7)
    gnd(a1, [1]); gnd(a2, [2]); gnd(a3, [3]); gnd(a4, [4]); gnd(a5, [5]); gnd(a6, [6]); gnd(a7, [7]); gnd(a8, [8])
    // 右图 G(L+L^T)
    let b5 = (5.7, 2.75); let b2 = (6.65, 2.95); let b4 = (7.55, 2.7); let b3 = (8.2, 2.3)
    let b1 = (6.2, 3.1); let b6 = (5.75, 1.75); let b8 = (7.5, 1.65); let b7 = (8.2, 1.65)
    gu(b5, b1); gu(b5, b2); gu(b5, b6); gu(b1, b6); gu(b2, b4); gu(b2, b8); gu(b4, b3); gu(b3, b8); gu(b8, b7)
    gu(b5, b4, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gu(b4, b8, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gu(b5, b8, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gu(b5, b6, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gu(b6, b8, stroke: (paint: red, thickness: 0.8pt, dash: "dashed"))
    gnd(b1, [1]); gnd(b2, [2]); gnd(b3, [3]); gnd(b4, [4]); gnd(b5, [5]); gnd(b6, [6]); gnd(b7, [7]); gnd(b8, [8])
  })))

Parter 规则是一种局部规则，利用的是前面因子分解步骤中所得到的对非零元的依赖关系。下述结果利用第 2.2 节的路径记号，仅用 $cal(G)(A)$ 中的路径就完整刻画了因子中的非零元。

#thm("定理", "3.1", [(a) 设 $cal(S){A}$ 对称，且 $A = L L^T$。则 $(L + L^T)_(i j) != 0$ 当且仅当存在填充路径 $i <==>_min^(cal(G)(A)) j$。\
(b) 设 $cal(S){A}$ 非对称，且 $A = L U$。则 $(L + U)_(i j) != 0$ 当且仅当存在填充路径 $i =>_min^(cal(G)(A)) j$。], note: "Rose 等 1976；Rose & Tarjan 1978")

填充路径可能不唯一。

图 3.3 对对称的 $cal(S){A}$ 说明了定理 3.1。$L$ 的位置 $(8, 6)$ 处有一个填充元，因为存在由（无向）边 $8 <-> 2 <-> 5 <-> 1 <-> 6$ 给出的填充路径 $8 <==>_min^(cal(G)(A)) 6$。推论 3.2 用原图 $cal(G)(A)$ 中的可达集刻画了 $cal(G)_k$ 的边。

#prop("推论", "3.2", [
  假定 $cal(S){A}$ 对称。设 $cal(V)_k$ 是 $cal(G)(A)$ 中已经被消去的 $k-1$ 个顶点构成的集合，$v$ 是消去图 $cal(G)_k$ 中的一个顶点。则 $cal(G)_k$ 中与 $v$ 相邻的顶点集合就是 $cal(G)(A)$ 中从 $v$ 经由 $cal(V)_k$ 可达的顶点集合 $"Reach"(v, cal(V)_k)$。], note: "Rose 等，1976；George & Liu，1980b")

#proof[
  对 $k$ 作归纳。$k = 1$ 时结果显然成立，因为 $"Reach"(v, cal(V)_1) = "adj"_(cal(G)(A)) {v}$。假定结果对 $cal(G)_1, dots, cal(G)_k$（$k >= 1$）成立，设 $v$ 是从 $cal(G)_k$ 消去 $v_k$ 后所得图 $cal(G)_(k+1)$ 中的顶点。若 $v$ 在 $cal(G)_k$ 中不与 $v_k$ 相邻，则 $"Reach"(v, cal(V)_(k+1)) = "Reach"(v, cal(V)_k)$。否则，若 $v$ 在 $cal(G)_k$ 中与 $v_k$ 相邻，则 $"adj"_(cal(G)_(k+1)) {v} = "Reach"(v, cal(V)_k) union "Reach"(v_k, cal(V)_k)$。在两种情形下，Parter 规则都表明新的邻接集恰好等于从 $v$ 经由 $cal(V)_(k+1)$ 可达的顶点，即 $"Reach"(v, cal(V)_(k+1))$。
]

图 3.4 给出一个图 $cal(G)(A)$。消去顶点 $cal(V)_4 = {1, 2, 3}$ 后，$cal(G)_4$ 中各顶点的邻接集为 $"adj"_(cal(G)_4) {4} = "Reach"(4, cal(V)_4) = {5}$，$"adj"_(cal(G)_4) {5} = "Reach"(5, cal(V)_4) = {4, 6, 7}$，$"adj"_(cal(G)_4) {6} = "Reach"(6, cal(V)_4) = {5, 7}$，$"adj"_(cal(G)_4) {7} = "Reach"(7, cal(V)_4) = {5, 6, 8}$，以及 $"adj"_(cal(G)_4) {8} = "Reach"(8, cal(V)_4) = {7}$。

我们指出，无论用 Parter 规则局部刻画填充元，还是定理 3.1，都不能直接回答某条边是否属于 $cal(G)(L + L^T)$（或 $cal(G)(L + U)$）；不进行消去，它们就无法告诉我们 $A$ 的某个因子的给定元素是否非零。这类问题由后续章节给出的更深入的理论与算法结果来处理。

#fig("3.4", [说明 $cal(G)(A)$ 中可达集的示例。灰色顶点 1、2、3 在前三步消去中被消去（$cal(V)_4 = {1, 2, 3}$）。],
  block(width: 74%, canvas({
    draw.scale(1.35)
    let grey = luma(200)
    let p4 = (0.6, 2.1); let p1 = (1.7, 2.1); let p5 = (2.9, 2.1); let p2 = (4.0, 2.1)
    let p6 = (2.9, 1.25); let p7 = (4.0, 1.25); let p3 = (5.1, 1.25); let p8 = (4.0, 0.35)
    gu(p4, p1); gu(p1, p5); gu(p5, p2); gu(p5, p6); gu(p5, p7); gu(p2, p7); gu(p6, p7); gu(p7, p3); gu(p7, p8)
    gnd(p4, [4]); gnd(p1, [1], fill: grey); gnd(p5, [5]); gnd(p2, [2], fill: grey)
    gnd(p6, [6]); gnd(p7, [7]); gnd(p3, [3], fill: grey); gnd(p8, [8])
  })))

== 3.3　三角求解

一旦算得 LU 因子分解，线性系统 $A x = b$ 的解 $x$ 就通过求解下三角系统
#eqn("3.3")[$ L y = b $]
再求解上三角系统
#eqn("3.4")[$ U x = y $]
得到。求解系数矩阵为三角矩阵、右端向量稠密的系统是直接的。方程 (3.3) 的解可以用*前代*（forward substitution）计算：由第一个方程确定分量 $y_1$，代入第二个方程得到 $y_2$，依此类推。一旦得到 $y$，方程 (3.4) 的解可以用*回代*（back substitution）得到：用最后一个方程求出 $x_n$，再代入第 $n-1$ 个方程求出 $x_(n-1)$，依此类推。算法 3.3 是右端 $b$ 稠密时的简单下三角求解。若 $L$ 为单位下三角矩阵，则不需要第 3 步。

#algo("3.3", [前代：右端 $b$ 稠密的下三角求解 $L y = b$],
  input: [对角元非零的下三角矩阵 $L$ 与稠密右端 $b$。],
  output: [稠密解向量 $y$。],
  lines: (
    AL(0, [$"初始化" y = b$]),
    AL(0, [$"for" j = 1 : n " do"$]),
    AL(1, [$y_j = y_j \/ l_(j j)$]),
    AL(1, [$"for" i = j + 1 : n " do"$]),
    AL(2, [$"if" l_(i j) != 0 " then"$]),
    AL(3, [$y_i = y_i - l_(i j) y_j$]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

当 $b$ 稀疏时，解 $y$ 也是稀疏的。特别地，若在算法 3.3 中 $y_k = 0$，则可以跳过 $j = k$ 的外层循环。此外，若 $b_1 = b_2 = dots.c = b_k = 0$ 且 $b_(k+1) != 0$，则 $y_1 = y_2 = dots.c = y_k = 0$。扫描 $y$ 检查零元会给复杂性增加 $O(n)$。但如果事先已知下标集合 $J = {j | y_j != 0}$，则算法 3.3 可以换成算法 3.4。确定 $J$ 的一种可能方法将在后面讨论（定理 5.2）。

#algo("3.4", [前代：右端 $b$ 稀疏的下三角求解 $L y = b$],
  input: [对角元非零的下三角矩阵 $L$、稀疏向量 $b$，以及满足 $y_j != 0$ 的下标 $j$ 的集合 $J$。],
  output: [稀疏解向量 $y$。],
  lines: (
    AL(0, [$"初始化" y = b$]),
    AL(0, [$"for" j in J " do"$], com: [按下标 $J$ 的递增顺序取用]),
    AL(1, [$y_j = y_j \/ l_(j j)$]),
    AL(1, [$"for" i = j + 1 : n " do"$]),
    AL(2, [$"if" l_(i j) != 0 " then"$]),
    AL(3, [$y_i = y_i - l_(i j) y_j$]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

注意，前代 (3.3) 之后接回代 (3.4)，其综合效果往往使最终解向量 $x$ 是稠密的。当 $y_n != 0$ 且 $U$ 的每一非对角行 $i$（$1 <= i < n$）都有元素时，就是这种情形。

== 3.4　可约性与分块三角形式

在计算稀疏矩阵的因子分解时，如果先把 $A$ 置换成分块形式，或把 $A$ 划分为块，算法的性能往往可以显著提高。置换成分块形式与矩阵的*可约性*密切相关。若存在置换矩阵 $P$ 使
$ P A P^T = mat(A_(p_1, p_1), A_(p_1, p_2); 0, A_(p_2, p_2)), $
其中 $A_(p_1, p_1)$ 与 $A_(p_2, p_2)$ 是非平凡方阵（即阶至少为 1），则称 $A$ *可约*。若 $A$ 不可约，则称它是*不可约*的。若 $A$ 结构对称，则 $A_(p_1, p_2) = 0$，且 $P A P^T$ 是分块对角的。下面的例子说明，单侧置换可以把不可约矩阵 $A$ 变成可约矩阵 $A Q$。
$ A = mat(1, 1, 0; 1, 1, 1; 0, 1, 1), quad Q = mat(0, 0, 1; 1, 0, 0; 0, 1, 0), quad A Q = mat(1, 0, 1; 1, 1, 1; 1, 0, 1). $
若矩阵 $A$ 的任意 $k$ 列都在至少 $k$ 行中含有非零元（$1 <= k <= n$），则称 $A$ 为 *Hall 矩阵*（或具有 Hall 性质）。若 $A$ 的任意 $k$ 列（$1 <= k < n$）都在至少 $k+1$ 行中含有非零元，则称 $A$ 为*强 Hall 矩阵*（或具有强 Hall 性质）。强 Hall 性质显然蕴含 Hall 性质。Hall 性质适用于 $m >= n$ 的 $m times n$ 矩形矩阵。

下面的定理是可约性的一个重要推论。

#thm("定理", "3.3", [给定非奇异非对称矩阵 $A$，存在置换矩阵 $P$ 使], note: "Brualdi & Ryser 1991")

#eqn("3.5")[$ P A P^T = mat(A_(1, 1), A_(1, 2), dots.h.c, A_(1, n_b); 0, A_(2, 2), dots.h.c, A_(2, n_b); dots.v, dots.v, dots.down, dots.v; 0, 0, dots.h.c, A_(n_b, n_b)), $]
其中对角线上的方阵 $A_(i_b, i_b)$ 不可约。集合 ${A_(i_b, i_b) | 1 <= i_b <= n_b}$ 是唯一确定的（但各块在对角线上出现的次序可以不同）。每个 $A_(i_b, i_b)$ 内部行与列的次序可能不唯一。

上分块三角形式 (3.5) 也称为*Frobenius 标准形*。若 $n_b > 1$，则称它是非平凡的；当 $A$ 不具有强 Hall 性质时正是这种情形。图 3.5 给出了一个可对称置换为 $n_b = 2$ 的分块三角形式的矩阵例子。

#fig("3.5", [矩阵 $A$ 的稀疏模式（左）以及具有两个对角块 $A_(i_b, i_b)$（$i = 1, 2$，阶分别为 2 和 4）的上分块三角形式 $P A P^T$（右）。],
  block(width: 96%, canvas({
    draw.scale(1.6)
    matpat(1.45, 5.2, 6, ([1], [2], [3], [4], [5], [6]), ([1], [2], [3], [4], [5], [6]),
      ((1, 2, 4, 5), (2, 5), (2, 3, 5, 6), (2, 4), (1, 5), (2, 3, 6)), s: 0.28)
    matpat(5.55, 5.2, 6, ([6], [3], [5], [4], [1], [2]), ([6], [3], [5], [4], [1], [2]),
      ((1, 2, 6), (1, 2, 3, 6), (3, 5), (4, 6), (3, 4, 5, 6), (3, 6)), s: 0.28)
  })))

在实际中，(3.5) 中的许多块要么是稀疏的，要么是零块。假定对角线上的块 $A_(i_b, i_b)$ 全都非奇异，则可以独立地计算每块的 LU 因子分解，进而用于把置换后的系统 $P A P^T y = c$ 作为 $n_b$ 个较小的子问题依次求解，如算法 3.5 所示。原系统 $A x = b$ 的解通过令 $c = P b$、$x = P^T y$ 得到。由于把 $A$ 化为分块三角形式所用的算法通常基于图（不使用 $A$ 元素的数值），所以需要把选主元纳入对角块的因子分解之中。算法 3.5 为此采用部分选主元。

矩阵 $A$ 的*横截线*（transversal）是其非零对角元素的集合。若 $A$ 的所有对角元都非零，则称 $A$ 具有*满横截线*或*最大横截线*。存在置换矩阵 $P$ 和 $Q$ 使 $P A Q$ 具有满横截线，当且仅当 $A$ 具有 Hall 性质。此外，若 $A$ 非奇异，则可以通过非对称置换使其具有满横截线。但反过来显然不成立（例如，所有元素都等于 1 的矩阵具有满横截线，但它是奇异的）。把 $A$ 置换为具有满横截线将在第 6.3 节讨论。

若 $A$ 具有满横截线，则存在置换矩阵 $P_s$ 使 $P_s A P_s^T$ 具有形式 (3.5)。换言之，一旦 $A$ 具有满横截线，就足以通过对称置换得到形式 (3.5)。求 $P_s$ 等同于求有向图 $cal(G)(A) = (cal(V), cal(E))$ 的强连通分支（SCC）（第 2.3 节）。

#algo("3.5", "求解上分块三角形式的稀疏线性系统",
  input: [上分块三角矩阵 (3.5) 以及按相容方式分块的右端向量 $c$。],
  output: [按相容方式分块的解向量 $y$。],
  lines: (
    AL(0, [$"for" i_b = 1 : n_b " do"$], com: [$A_(i_b, i_b)$ 块的 LU 因子分解可并行进行]),
    AL(1, [$"计算" P_(i_b) A_(i_b, i_b) = L_(i_b) U_(i_b)$], com: [带部分选主元的稀疏 LU 因子分解]),
    AL(0, [$"end for"$]),
    AL(0, [$"求解" L_(n_b) U_(n_b) y_(n_b) = P_(n_b) c_(n_b)$], com: [进行前代与回代]),
    AL(0, [$"for" i_b = n_b - 1 : 1 " do"$]),
    AL(1, [$"for" j_b = i_b + 1 : n_b " do"$]),
    AL(2, [$c_(i_b) = c_(i_b) - A_(i_b, j_b) y_(j_b)$], com: [稀疏矩阵–向量运算（若 $A_(i_b, j_b) = 0$ 则跳过）]),
    AL(1, [$"end for"$]),
    AL(1, [$"求解" L_(i_b) U_(i_b) y_(i_b) = P_(i_b) c_(i_b)$], com: [进行前代与回代]),
    AL(0, [$"end for"$]),
  ))

为求 SCC，把 $cal(V)$ 划分为若干非空子集 $cal(V)_i$，每个顶点恰好属于一个子集。商图中的每个顶点 i 对应一个子集 $cal(V)_i$；若 $cal(E)$ 中至少有一条边的一个端点在 $cal(V)_i$ 内、另一个端点在 $cal(V)_j$ 内，则商图中存在端点为 i 和 j 的边。有向图的*凝聚图*（condensation，或称*分支图* component graph）是这样一个商图：其中 SCC 构成划分的各子集，即每个 SCC 被收缩为单个顶点。这种化简给出了各分支之间连通关系的简化视图。图 3.6 给出一个例子，它有五个 SCC：${p, q, r}$、${s, t, u}$、${v}$、${w}$ 和 ${x}$。

下面的结果给出了 SCC 与 DAG 之间的关系。

#thm("定理", "3.4", [有向图的凝聚图 $cal(G)_C$ 是一个 DAG（有向无环图）。], note: "Sharir 1981；Cormen 等 2009")

由于任何 DAG 都可以拓扑排序，$cal(G)_C = (cal(V)_C, cal(E)_C)$ 可以拓扑排序：若 $cal(V)_i$ 与 $cal(V)_j$ 收缩为 $s_i$ 与 $s_j$，且 $(s_i -> s_j) in cal(E)_C$，则 $s_i < s_j$。由此可知，要把 $A$ 置换为分块三角形式，只需求出 $cal(G)(A)$ 的 SCC。也就是说，对 SCC 所诱导的凝聚图 $cal(G)_C$ 的顶点作拓扑排序，得到的商图就蕴含分块三角形式。求 SCC 的方法有多种，其中之一是 Tarjan 算法（算法 3.6）。其关键思想是：一个 SCC 的顶点在图的 DFS 生成树中构成一棵子树。该算法执行深度优先搜索，为每个顶点 v 记录两个性质：v 首次被遇到的时间（存于 $"invorder"(v)$），以及从 v 可达的编号最小的顶点（称为*低链接值*，存于 $"lowlink"(v)$）。算法在前进时把顶点压入栈，当发现某顶点满足 $"invorder"(v)$ 与 $"lowlink"(v)$ 相等时，就输出一个 SCC。值 $"lowlink"(v)$ 是在从 v 出发的 DFS 过程中计算的，因为该 DFS 恰好能找到从 v 可达的顶点。

#fig("3.6", [有向图的强分支示意。左图用不同颜色标出五个 SCC，右图为由这些 SCC 构成的凝聚 DAG $cal(G)_C$。],
  block(width: 88%, canvas({
    draw.scale(1.45)
    // 左图：顶点与有向边
    let pp = (1.95, 4.75); let q = (1.25, 3.95); let x = (2.65, 3.95); let r = (0.45, 3.05)
    let s = (1.95, 3.05); let t = (1.45, 2.35); let v = (2.45, 2.35); let u = (0.9, 1.65); let w = (1.95, 1.65)
    let colp = rgb("#3b6fb6"); let colq = rgb("#3b6fb6"); let colr = rgb("#3b6fb6")
    let cols = rgb("#c0392b"); let colt = rgb("#c0392b"); let colu = rgb("#c0392b")
    let colx = rgb("#d98c2b"); let colv = rgb("#7a9a3a"); let colw = rgb("#3b9bb6")
    // 边
    gd(r, pp, r: 0.17, sw: 0.7pt, col: colp)
    gd(pp, q, r: 0.17, sw: 0.7pt, col: colp)
    gd(pp, x, r: 0.17, sw: 0.7pt, col: colx)
    gd(q, r, r: 0.17, sw: 0.7pt, col: colp)
    gd(q, s, r: 0.17, sw: 0.7pt, col: colq)
    gd(s, v, r: 0.17, sw: 0.7pt, col: colv)
    gd(s, t, r: 0.17, sw: 0.7pt, col: cols)
    gd(t, u, r: 0.17, sw: 0.7pt, col: colt)
    gd(t, w, r: 0.17, sw: 0.7pt, col: colw)
    draw.bezier((u.at(0) - 0.08, u.at(1) + 0.1), (u.at(0) - 0.55, u.at(1) + 0.5), (s.at(0) - 0.6, s.at(1) - 0.65), (s.at(0) - 0.12, s.at(1) - 0.05), stroke: (paint: colu, thickness: 0.7pt), mark: (end: "stealth", scale: 0.45))
    gnd(pp, [$p$], r: 0.17, fill: rgb("#eef3fa"))
    gnd(q, [$q$], r: 0.17, fill: rgb("#eef3fa"))
    gnd(r, [$r$], r: 0.17, fill: rgb("#eef3fa"))
    gnd(s, [$s$], r: 0.17, fill: rgb("#fbeeee"))
    gnd(t, [$t$], r: 0.17, fill: rgb("#fbeeee"))
    gnd(u, [$u$], r: 0.17, fill: rgb("#fbeeee"))
    gnd(x, [$x$], r: 0.17, fill: rgb("#fdf5e6"))
    gnd(v, [$v$], r: 0.17, fill: rgb("#f1f6e8"))
    gnd(w, [$w$], r: 0.17, fill: rgb("#e9f5f8"))
    // 右图：凝聚 DAG
    let c1 = (4.35, 4.75); let c2 = (5.15, 3.95); let c3 = (4.35, 3.05); let c4 = (5.15, 2.35); let c5 = (4.35, 1.65)
    gd(c1, c2, r: 0.17, col: colx); gd(c1, c3, r: 0.17, col: cols); gd(c3, c4, r: 0.17, col: colv); gd(c3, c5, r: 0.17, col: colw)
    gnd(c1, [$s_1$], r: 0.17, fill: rgb("#eef3fa"))
    gnd(c2, [$s_2$], r: 0.17, fill: rgb("#fdf5e6"))
    gnd(c3, [$s_3$], r: 0.17, fill: rgb("#fbeeee"))
    gnd(c4, [$s_4$], r: 0.17, fill: rgb("#f1f6e8"))
    gnd(c5, [$s_5$], r: 0.17, fill: rgb("#e9f5f8"))
  })))

在算法 3.6 中，变量 $"index"$ 是 DFS 顶点编号计数器，每访问一个未访问顶点就加一。$S$ 是顶点栈。它初始为空，用于保存已访问但尚未归入某个 SCC 的顶点历史。顶点按被访问的次序压入栈。算法的最外层循环访问每一个尚未被访问的顶点，确保从起始顶点不可达的顶点最终也会被访问。递归函数 $"scomp_step"$ 执行一次 DFS，找出顶点 v 的所有后代，并报告该子图的所有 SCC。当一个顶点 v 递归结束时，若 $"lowlink"(v) = "invorder"(v)$，则它是某个 SCC 的根顶点，该 SCC 由栈中位于它上方的所有顶点组成。算法把栈弹出直到并包括 v；这些被弹出的顶点构成一个 SCC。该算法关于边数与顶点数都是线性的，即复杂性为 $O(|cal(V)| + |cal(E)|)$。

#algo("3.6", "求有向图强连通分支（SCC）的 Tarjan 算法",
  input: [有向图 $cal(G) = (cal(V), cal(E))$。],
  output: [$cal(G)$ 的强连通分支，逐个确定。],
  lines: (
    AL(0, [$cal(V)_v = emptyset, quad S = (), quad "index" = 0,$], com: [每个顶点初始均未访问]),
    AL(0, [$"for each" v in cal(V) " do"$]),
    AL(1, [$"if" v in.not cal(V)_v " then"$]),
    AL(2, [$"scomp_step"(v)$]),
    AL(1, [$"end if"$]),
    AL(0, [$"end for"$]),
    AL(0, [$"recursive function" ("scomp_step"(v))$]),
    AL(1, [$cal(V)_v = cal(V)_v union {v}$], com: [把 v 加入已访问顶点集]),
    AL(1, [$"index" = "index" + 1$], com: [为 v 设置尚未使用的最小 index]),
    AL(1, [$"invorder"(v) = "index", quad "lowlink"(v) = "index"$]),
    AL(1, [$"push"(S, v)$], com: [把 v 压入栈]),
    AL(1, [$"令" v = "head"(S)$], com: [v 是当前栈顶]),
    AL(1, [$"for each" (v -> w) in cal(E) " do"$], com: [查看 v 的邻接表]),
    AL(2, [$"if" w in.not cal(V)_v " then"$], com: [w 尚未访问；对其进行递归]),
    AL(3, [$"scomp_step"(w)$]),
    AL(3, [$"lowlink"(v) = min("lowlink"(v), "lowlink"(w))$]),
    AL(2, [$"else if" w in S " then"$], com: [w 在栈中，因而属于当前 SCC]),
    AL(3, [$"lowlink"(v) = min("lowlink"(v), "invorder"(w))$]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(1, [$"if" "lowlink"(v) = "invorder"(v) " then"$]),
    AL(2, [$"从" S "中弹出直到 v 为止的所有顶点，得到一个" "SCC"$]),
    AL(1, [$"end if"$]),
    AL(0, [$"end recursive function"$]),
  ))

== 3.5　分块划分

本节假定 $cal(S){A}$ 对称，且 $cal(G) = (cal(V), cal(E))$ 是 A 的邻接图。

=== 3.5.1　基于超变量的分块结构

A 的若干列常常具有完全相同的稀疏模式。例如，当 A 来自有限元离散化时，属于同一组有限元的变量所对应的列具有相同的模式；这是因为有限元网格的每个节点都关联多个自由度。这种稀疏模式的重复可以用来大幅提升性能。

无向图 $cal(G) = (cal(V), cal(E))$ 中相邻的顶点 u 与 v 称为*不可区分*的，如果它们具有相同的邻居，即 $"adj"_cal(G) {u} union {u} = "adj"_cal(G) {v} union {v}$。两两不可区分的顶点集合称为*不可区分顶点集*。若 $cal(U) subset.eq cal(V)$ 是不可区分顶点集，且对任意 $w in cal(V) without cal(U)$，$cal(U) union {w}$ 都不是不可区分的，则称 $cal(U)$ 是*极大*的。

不可区分性是 $cal(V)$ 上的等价关系，极大不可区分顶点集就是它的等价类。这蕴含把 $cal(V)$ 划分为 $n_"sup" >= 1$ 个非空互不相交的子集
#eqn("3.6")[$ cal(V) = cal(V)_1 union cal(V)_2 union dots.h.c union cal(V)_(n_"sup"). $]
不可区分顶点集可以用单个顶点表示，称为*超变量*（supervariable）。

若每个子集 $cal(V)_1, dots, cal(V)_(n_"sup")$ 内的顶点连续编号，且 $cal(V)_i$ 中的顶点排在 $cal(V)_(i+1)$ 之前（$1 <= i < n_"sup"$），并设 P 是对应于这种排序的置换矩阵，则置换后的矩阵 $P A P^T$ 具有分块结构，其中的块是稠密的（对角元可能为零除外）；块的维数等于相应不可区分集的大小。

识别超变量的一种方法由算法 3.7 给出。初始时，所有顶点放在一个顶点集（即一个超变量）中。取第一个顶点 $j = 1$，把 j 的邻接集中的顶点移入一个新的顶点集（新的超变量），从而将其分裂为两个超变量。依次考虑每个顶点 j，每个包含 $"adj"_cal(G) {j} union j$ 中某个顶点的顶点集 $cal(V)_("sv")$ 都分裂为二：把其后属于 $"adj"_cal(G) {j} union j$ 的顶点移入新的顶点集。注意，由于顶点的分裂与移动，某个顶点集可能变空，此时将其丢弃。一旦确定了超变量，置换后的矩阵 $P A P^T$ 就可以凝聚为阶等于 $n_"sup"$ 的矩阵；相应的图称为*超变量图*。若每个超变量中变量的平均个数为 k，使用超变量图可使符号阶段读取的整数数据量减少约 $k^2$ 倍。

作为示例，考虑如下 $5 times 5$ 矩阵
$ mat(1, 2, 3, 4, 5; *, , *, , *; , *, , , *; , *, *, , *; , , *, *, ; *, , *, , *). $
（省略零元素。）初始时把 1、2、3、4、5 放在单个顶点集 $cal(V)_1$ 中。考虑 $j = 1$。顶点 $i = 1, 2, 5$ 属于 $"adj"_cal(G) {1} union {1}$；把它们从 $cal(V)_1$ 移入新的顶点集。对 $j = 2$，顶点集不再分裂。对 $j = 3$，$"adj"_cal(G) {3} union {3} = {3, 4, 5}$。顶点 $i = 3, 4$ 从 $cal(V)_1$ 移入新的顶点集。$cal(V)_1$ 现在为空，可以丢弃。顶点 $i = 5$ 从存放顶点 1、2 的顶点集移入新的顶点集。对 $j = 4, 5$，不再进行分裂。于是找到三个超变量：${1, 2}$、${3, 4}$ 和 ${5}$。

#algo("3.7", "求无向图的超变量",
  input: [对称结构矩阵的图 $cal(G)$。],
  output: [$cal(V)$ 到不可区分顶点集的划分。],
  lines: (
    AL(0, [$cal(V)_1 = {1, 2, dots, n}$]),
    AL(0, [$"for" j = 1 : n " do"$]),
    AL(1, [$"for" i in "adj"_cal(G) {j} union j " do"$]),
    AL(2, [$"找到使" i in cal(V)_"sv" "的 sv"$]),
    AL(2, [$"if 这是当前下标 j 下 sv 的首次出现 then"$]),
    AL(3, [$"建立新的顶点集" cal(V)_(n_"sv") "，把 i 从" cal(V)_"sv" "移到" cal(V)_(n_"sv")$]),
    AL(2, [$"else"$]),
    AL(3, [$"把 i 从" cal(V)_"sv" "移到" cal(V)_(n_"sv")$]),
    AL(2, [$"end if"$]),
    AL(2, [$"若" cal(V)_"sv" "为空则丢弃"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

=== 3.5.2　利用符号点积分块

寻找分块结构的另一种方法，是利用矩阵各行之间的*符号点积*。这种方法既能找出完全稠密的块，也能用来确定近似分块结构：根据选定的阈值把块分为稠密或稀疏，这在迭代法的预条件中可能很有用。虽然这里假定 $cal(S){A}$ 对称，但稍加修改即可推广到一般非对称矩阵 A。

把 A 改写为行向量
$ A = [a_1^T, dots, a_n^T]^T, quad "其中" a_i^T = A_(i, 1:n), $
并考虑 $cal(G)(A) = (cal(V), cal(E))$。利用 A 不同行之间的行积 $a_i^T a_k$ 构造划分 $cal(V) = cal(V)_1 union dots.h.c union cal(V)_(n_b)$。这些行积表达各行之间的正交程度；若 $a_i^T a_k$ 很小，则把 i 与 k 分到不同顶点集。算法 3.8 把 A 的所有元素都当作 1，符号行积可以看作由余弦表示的行间夹角的推广，因此用 cosine 表示存放这些乘积的向量。顶点集用向量 adjmap 描述。输出时，若 $"adjmap"(i_1) = "adjmap"(i_2)$，则顶点 $i_1$ 与 $i_2$ 属于同一顶点集。$cal(S){A}$ 的对称性简化了符号行积的计算，因为对第 i 行只考虑 $k > i$，即只检查对应于 $A^T A$ 一个三角部分的符号行积。

算法 3.8 所述、图 3.7 所示的过程由一个阈值参数 $tau in (0, 1]$ 控制。若 i 与 j 之间夹角的余弦超过 $tau$，就把 j 加入 i 所属的子集。若 $tau < 1$，分块结构依赖于行的处理次序；而 $tau = 1$ 给出精确的不可区分顶点集，因为此时被比较的行模式必须完全相同，各行才会被分到同一集合。

#algo("3.8", "求无向图中近似不可区分的顶点集",
  input: [对称结构矩阵 A 的图 $cal(G) = (cal(V), cal(E))$，A 第 i 行中元素的个数 $"nz"_i$（$1 <= i <= n$），以及阈值参数 $tau in (0, 1]$。],
  output: [$cal(V)$ 到 $n_b$ 个互不相交的近似不可区分顶点集的划分。],
  lines: (
    AL(0, [$n_b = 0, quad "adjmap"(1:n) = 0, quad "cosine"(1:n) = 0$]),
    AL(0, [$"for" i = 1 : n " do"$]),
    AL(1, [$"if" "adjmap"(i) = 0 " then"$]),
    AL(2, [$n_b = n_b + 1$], com: [开始一个新集合]),
    AL(2, [$"adjmap"(i) = n_b$]),
    AL(2, [$"for" (i, j) in cal(E) " do"$], com: [对应 $A_(i, 1:n)$ 中的一个元素]),
    AL(3, [$"for" (k, j) in cal(E) " with " k > i " do"$], com: [行 i 和 k 在第 j 列都有元素]),
    AL(4, [$"if" "adjmap"(k) = 0 " then"$], com: [k 尚未加入任何划分集]),
    AL(5, [$"cosine"(k) = "cosine"(k) + 1$], com: [增加部分点积]),
    AL(4, [$"end if"$]),
    AL(3, [$"end for"$]),
    AL(2, [$"end for"$]),
    AL(2, [$"for k with" "cosine"(k) != 0 " do"$]),
    AL(3, [$"if" "cosine"(k)^2 >= tau^2 * "nz"_i * "nz"_k " then"$], com: [检验行模式的相似性]),
    AL(4, [$"adjmap"(k) = n_b$]),
    AL(3, [$"end if"$]),
    AL(3, [$"cosine"(k) = 0$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end if"$]),
    AL(0, [$"end for"$]),
  ))

#fig("3.7", [说明算法 3.8 的示例。左图为原矩阵；中图为利用 $tau = 1$ 得到的具有不可区分顶点集 $cal(V) = {1, 3} union {2, 6} union {4} union {5}$ 的置换矩阵；右图为利用 $tau = 0.5$ 得到的具有近似不可区分顶点集 $cal(V) = {1, 3, 5} union {2, 6} union {4}$ 的置换矩阵。阈值 $tau = 0.5$ 使第 5 行与第 1 行被放入同一集合，从而使顶点集只是近似不可区分的。右图的置换矩阵具有近似分块形式。],
  block(width: 98%, canvas({
    draw.scale(1.55)
    matpat(1.4, 4.6, 6, ([1], [2], [3], [4], [5], [6]), ([1], [2], [3], [4], [5], [6]),
      ((1, 3, 5), (2, 5, 6), (1, 3, 5), (4,), (1, 2, 3, 5, 6), (2, 5, 6)), s: 0.27)
    matpat(5.0, 4.6, 6, ([1], [3], [2], [6], [4], [5]), ([1], [3], [2], [6], [4], [5]),
      ((1, 2, 6), (1, 2, 6), (3, 4, 6), (3, 4, 6), (5,), (1, 2, 3, 4, 6)), s: 0.27)
    matpat(8.6, 4.6, 6, ([1], [3], [5], [2], [6], [4]), ([1], [3], [5], [2], [6], [4]),
      ((1, 2, 3), (1, 2, 3), (1, 2, 3, 4, 5), (3, 4, 5), (3, 4, 5), (6,)), s: 0.27)
  })))

== 3.6　注释与参考文献

基于算法 3.1 通用方案的 LU 因子分解的标准描述可见于 Ortega (1988b) 的经典著作；其中包括对称情形，并讨论了早期的并行化问题（Dongarra 等 (1984) 的综述也讨论了这些问题）。更偏向算法的方法见 Golub & Van Loan (1996)。对带部分选主元的列变体，我们推荐 Gilbert & Peierls (1988) 对稀疏情形的详细描述。稀疏 LU 因子分解的许多结果由 Gilbert & Ng (1993) 和 Gilbert (1994) 综述。Pothen & Toledo (2004) 在其稀疏消去图模型的综述中同时考虑了对称与非对称矩阵。Davis 等 (2016) 的综述提供了更多参考文献。

Parter (1961) 提出了 Parter 规则，其非对称版本见 Haskins & Rose (1973)。在 Rose 等 (1976) 论文的基础上，Rose & Tarjan (1978) 首次系统地研究了非对称矩阵高斯消去的符号结构。相关工作还包括 Liu (1986) 关于 Cholesky 因子分解的开创性论文。LU 因子分解中 Schur 补一般情形下的填充规则可见于 Eisenstat & Liu (1993b)。三角求解的经典而详细的处理（也涵盖稀疏问题）见 Brayton 等 (1970)、Gilbert & Peierls (1988) 以及 Gilbert (1994) 的论文。关于与一般矩阵理论密切相关的可约性理论，见 Brualdi & Ryser (1991)，其中包含例如定理 3.4 的证明。

计算有向图强连通分支的算法 3.6 由 Tarjan (1972) 引入；早期实现另见 Sharir (1981) 与 Duff & Reid (1978)。

对于超变量的识别，算法 3.7 沿用 Reid & Scott (1999)，另见 Ashcraft (1995) 和 Hogg & Scott (2013a)（后者给出一种使用栈的高效变体）。第 3.5.2 节的近似分块划分来自 Saad (2003a) 的论文，该文还描述了基本方法的一些修改；具有重叠块的更精巧方案见 Fritzsche 等 (2013)。

#block(width: 100%, above: 1.2em, stroke: (top: 0.5pt + luma(170)), inset: (top: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 8.8pt, fill: luma(60))
  *开放获取*　本章依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）条款授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供许可证链接，并说明是否作了修改。本章中的图片或其他第三方材料均包含在本章的知识共享许可之内，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可之内，而您的预期用途又为法规所不允许或超出许可范围，则需另行取得版权持有人的许可。
]
