#import "@preview/cetz:0.5.3": canvas, draw
#import "../template.typ": *

// ---------- 本章局部辅助 ----------
#let trim(a, b, rr) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  (a.at(0) + dx / d * rr, a.at(1) + dy / d * rr)
}
#let gnd(p, l, r: 0.17) = {
  draw.circle(p, radius: r * 1cm, fill: white, stroke: 0.75pt + luma(25))
  draw.content(p, text(font: "Times New Roman", size: 8.2pt, l))
}
#let arr(a, b, r: 0.18) = {
  draw.line(trim(a, b, r), trim(b, a, r), stroke: 0.7pt + luma(25), mark: (end: "stealth", scale: 0.55))
}
#let red = rgb("#c0392b")
#let matpat(cx, ytop, n, m, row_labels, col_labels, stars, fills: (), s: 0.27) = {
  let x0 = cx - m * s / 2
  for c in range(m) {
    draw.content((x0 + (c + 0.5) * s, ytop + 0.34), text(size: 6.5pt)[#col_labels.at(c)])
  }
  for r in range(n) {
    let y = ytop - (r + 0.55) * s
    draw.content((x0 - 0.6, y), text(size: 6.5pt)[#row_labels.at(r)])
    draw.content((x0 - 0.14, y), text(size: 8.4pt)[$(]$])
    draw.content((x0 + m * s + 0.14, y), text(size: 8.4pt)[$)$])
    for c in stars.at(r) {
      draw.content((x0 + (c - 0.5) * s, y), text(font: "Times New Roman", size: 8.4pt)[$*$])
    }
    for c in fills.at(r, default: ()) {
      draw.content((x0 + (c - 0.5) * s, y), text(font: "Times New Roman", size: 8.4pt, fill: red)[$f$])
    }
  }
}
#let bvec(cx, ytop, n, vals, s: 0.27) = {
  let x0 = cx - s / 2
  for r in range(n) {
    let y = ytop - (r + 0.55) * s
    draw.content((x0 - 0.5, y), text(size: 6.5pt)[#(r + 1)])
    draw.content((x0 - 0.1, y), text(size: 8.4pt)[$(]$])
    draw.content((x0 + s + 0.1, y), text(size: 8.4pt)[$)$])
    if r + 1 in vals {
      draw.content((x0 + s / 2, y), text(font: "Times New Roman", size: 8.4pt)[$*$])
    }
  }
}

#heading(level: 1, outlined: true, bookmarked: true)[第 5 章　稀疏 Cholesky 求解器：分解阶段]

#quote-box[Cholesky 方法之所以被广泛采用，在相当大的程度上要归功于第二次世界大战结束后不久英国数学家和计算机先驱们对它的宣传，其中包括 Alan Turing、Leslie Fox、Jim Wilkinson，尤其是 John Todd。#h(0.4em)—— Benzi (2017)]

#quote-box[一般而言，为稀疏直接求解器（尤其是稀疏 Cholesky 因子分解）实现高性能是一个研究得非常透彻的课题。#h(0.4em)—— Rennich 等 (2016)]

上一章讨论了稀疏 Cholesky 求解器的符号阶段，本章聚焦于随后的数值因子分解阶段。若 $A$ 是对称正定（SPD）矩阵，则它是可因子分解的（强正则的），并且在精确算术下其 Cholesky 因子分解 $A = L L^T$ 存在。一般对称不定矩阵的 $L D L^T$ 因子分解将在第 7 章讨论。

== 5.1　稠密 Cholesky 因子分解

由于稀疏 Cholesky 因子分解的高效实现在很大程度上依赖于利用稠密块，我们首先考察可应用于这些块的稠密矩阵 Cholesky 因子分解算法。算法 5.1 是一个基本的左看（left-looking）算法。它是一个原地（in-place）算法，因为 $L$ 可以覆盖 $A$ 的下三角部分（从而在不再需要 $A$ 时降低内存需求）。把 $A$ 写成块形式 (1.2)，计算可以重新组织为算法 5.2。这样便能对计算密集的部分（稠密矩阵-矩阵乘法和稠密三角求解）利用 Level 3 BLAS。这里 $A$ 有 $n_b$ 个块列，称为面板（panels）。第 6 步可以用算法 5.1 完成。

#algo("5.1", "原地稠密左看 Cholesky 因子分解",
  input: [稠密 SPD 矩阵 $A$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"for" j = 1 : n "do"$]),
    AL(1, [$L_(j:n, j) = A_(j:n, j)$], com: [只需要 $A$ 的下三角部分]),
    AL(1, [$"for" k = 1 : j - 1 "do"$]),
    AL(2, [$L_(j:n, j) = L_(j:n, j) - L_(j:n, k) l_(j k)$], com: [用前面的列更新第 $j$ 列]),
    AL(1, [$"end for"$]),
    AL(1, [$l_(j j) = (l_(j j))^(1/2)$], com: [用其平方根覆盖对角元]),
    AL(1, [$L_(j+1:n, j) = L_(j+1:n, j) \/ l_(j j)$], com: [缩放第 $j$ 列的非对角元]),
    AL(0, [$"end for"$]),
  ))

#algo("5.2", "原地稠密左看面板 Cholesky 因子分解",
  input: [以 (1.2) 形式给出、具有 $n_b$ 个面板的稠密 SPD 矩阵 $A$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"for" j_b = 1 : n_b "do"$]),
    AL(1, [$L_(j_b:n_b, j_b) = A_(j_b:n_b, j_b)$]),
    AL(1, [$"for" k_b = 1 : j_b - 1 "do"$]),
    AL(2, [$L_(j_b:n_b, j_b) = L_(j_b:n_b, j_b) - L_(j_b:n_b, k_b) L_(j_b:n_b, k_b)^T$], com: [更新块列 $j_b$]),
    AL(1, [$"end for"$]),
    AL(1, [原地计算 $L_(j_b, j_b)$ 的因子分解], com: [用其 Cholesky 因子覆盖 $L_(j_b, j_b)$]),
    AL(1, [$L_(j_b+1:n_b, j_b) = L_(j_b+1:n_b, j_b) L_(j_b, j_b)^(-T)$], com: [稠密三角求解]),
    AL(0, [$"end for"$]),
  ))

算法 5.1 和 5.2 是左看的。这意味着更新不会立即施加，而是先把来自先前（块）列的全部更新一起施加到当前（块）列，然后再对它作因子分解。在右看（right-looking）方法（算法 5.3）中，外积更新在生成时便立即施加到尚未因子分解的矩阵部分。

大的面板更新可以拆分成只涉及块的运算。算法 5.4 给出了右看方法的情形。

因子分解的面板与块描述使高效并行化成为可能。三个主要的块运算（称为*任务*）是 $"factorize"(j_b)$、$"solve"(i_b, j_b)$ 和 $"update"(i_b, j_b, k_b)$。任务之间存在如下依赖关系：

- $"factorize"(j_b)$ 依赖于所有 $k_b = 1, dots, j_b - 1$ 的 $"update"(j_b, k_b, j_b)$；
- $"solve"(i_b, j_b)$ 依赖于所有 $k_b = 1, dots, j_b - 1$ 的 $"update"(i_b, k_b, j_b)$，以及 $"factorize"(j_b)$；
- $"update"(i_b, j_b, k_b)$ 依赖于 $"solve"(i_b, k_b)$ 和 $"solve"(j_b, k_b)$。

#algo("5.3", "原地稠密右看面板 Cholesky 因子分解",
  input: [以 (1.2) 形式给出、具有 $n_b$ 个面板的稠密 SPD 矩阵 $A$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"for" j_b = 1 : n_b "do"$]),
    AL(1, [$L_(j_b:n_b, j_b) = A_(j_b:n_b, j_b)$]),
    AL(0, [$"end for"$]),
    AL(0, [$"for" j_b = 1 : n_b "do"$]),
    AL(1, [原地计算 $L_(j_b, j_b)$ 的因子分解], com: [用其 Cholesky 因子覆盖 $L_(j_b, j_b)$]),
    AL(1, [$L_(j_b+1:n_b, j_b) = L_(j_b+1:n_b, j_b) L_(j_b, j_b)^(-T)$], com: [稠密三角求解]),
    AL(1, [$"for" k_b = j_b + 1 : n_b "do"$]),
    AL(2, [$L_(k_b:n_b, k_b) = L_(k_b:n_b, k_b) - L_(k_b:n_b, j_b) L_(k_b:n_b, j_b)^T$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

#algo("5.4", "原地稠密右看块 Cholesky 因子分解",
  input: [以 (1.2) 形式给出、具有 $n_b times n_b$ 个块的稠密 SPD 矩阵 $A$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"for" j_b = 1 : n_b "do"$]),
    AL(1, [$L_(j_b:n_b, j_b) = A_(j_b:n_b, j_b)$]),
    AL(0, [$"end for"$]),
    AL(0, [$"for" j_b = 1 : n_b "do"$]),
    AL(1, [原地计算 $L_(j_b, j_b)$ 的因子分解], com: [任务 $"factorize"(j_b)$]),
    AL(1, [$"for" i_b = j_b + 1 : n_b "do"$]),
    AL(2, [$L_(i_b, j_b) = L_(i_b, j_b) L_(j_b, j_b)^(-T)$], com: [任务 $"solve"(i_b, j_b)$]),
    AL(2, [$"for" k_b = j_b + 1 : i_b "do"$]),
    AL(3, [$L_(i_b, k_b) = L_(i_b, k_b) - L_(i_b, j_b) L_(k_b, j_b)^T$], com: [任务 $"update"(i_b, j_b, k_b)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

可以用依赖图来调度任务。其顶点对应任务，任务之间的依赖表示为有向边，结果是一个有向无环图（DAG）。一个任务准备好可以执行，当且仅当所有有入边指向它的任务都已完成。DAG 驱动的线性代数利用基于这些图的静态或动态调度，在并行环境中实现这些任务。实践中不必显式地计算任务 DAG：可以在考虑依赖关系的同时即时构造它。任务 DAG 为任务的执行次序提供了很大灵活性：左看和右看方法对应于任务的特定受限排序。

== 5.2　稀疏 Cholesky 因子分解概述

实现稀疏 Cholesky 因子分解的算法有若干类，它们的主要区别在于如何调度计算。这影响到稠密核的使用、因子分解期间所需的内存量以及并行实现的潜力。与稠密情形一样，因子分解被拆分为涉及稠密子矩阵内部及其之间计算的任务，这些任务之间的先后关系可以用任务图来刻画。

我们首先用直接的方式把稠密 Cholesky 因子分解推广到稀疏情形。实践中，为达到高效，利用 $A$ 的 supervariable（超变量）和 $L$ 的超节点是至关重要的。因此，虽然为了描述与记号简便，我们提到的是 $A$ 和 $L$ 的行与列，但它们通常表示块行和块列；并且正如上面稠密分块因子分解算法的讨论，$A$ 和 $L$ 的元素此时是子矩阵。

$L$ 的元素满足关系
$ L_(j+1:n, j) = (A_(j+1:n, j) - sum_(k=1)^(j-1) L_(j+1:n, k) l_(j k)) \/ l_(j j) $
其中
$ l_(j j) = (a_(j j) - sum_(k=1)^(j-1) l_(j k)^2)^(1/2), $
由此可得如下结果。

#thm("定理", "5.1（Liu 1990）", [在 $j > k$ 时，$L$ 的第 $j$ 列中元素的数值依赖于 $L$ 第 $k$ 列的数值，当且仅当 $l_(j k) != 0$。])

上一章基于消去树 $cal(T)$ 的理论背景使得可以高效地搜索定理 5.1 中的依赖关系。特别地，$cal(T)$ 允许计算 $L$ 的行（或列）计数，这些计数可用来为 $L$ 分配存储。它还可以用来寻找超节点，由此得到的（块）消去树便可用于确定 $L$ 的（块）列结构。实践中，将大的超节点拆分成较小的面板以更好地适应计算机缓存可能是有益的。

算法 5.5 和 5.6 是简化的稀疏左看和右看 Cholesky 因子分解算法，它们分别是算法 5.1 和 5.4（后者取 $n_b = n$，即不考虑块）的直接稀疏变体。这里假定 $L$ 的稀疏模式已在符号阶段确定，并且使用基于压缩列和/或压缩行等的静态存储格式。

#algo("5.5", "简化稀疏左看 Cholesky 因子分解",
  input: [SPD 矩阵 $A$ 及稀疏模式 $cal(S){L}$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$l_(i j) = a_(i j) " for all " (i, j) in cal(S){L}$], com: [$L$ 中的填充元素初始化为零]),
    AL(0, [$"for" j = 1 : n "do"$]),
    AL(1, [$"for" k in {k < j | l_(j k) != 0} "do"$]),
    AL(2, [$"for" i in {i >= j | l_(i k) != 0} "do"$]),
    AL(3, [$l_(i j) = l_(i j) - l_(i k) l_(j k)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(1, [$l_(j j) = (l_(j j))^(1/2)$]),
    AL(1, [$"for" i in {i > j | l_(i j) != 0} "do"$]),
    AL(2, [$l_(i j) = l_(i j) \/ l_(j j)$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

#algo("5.6", "简化稀疏右看 Cholesky 因子分解",
  input: [SPD 矩阵 $A$ 及稀疏模式 $cal(S){L}$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$l_(i j) = a_(i j) " for all " (i, j) in cal(S){L}$], com: [$L$ 中的填充元素初始化为零]),
    AL(0, [$"for" j = 1 : n "do"$]),
    AL(1, [$l_(j j) = (l_(j j))^(1/2)$]),
    AL(1, [$"for" i in {i > j | l_(i j) != 0} "do"$]),
    AL(2, [$l_(i j) = l_(i j) \/ l_(j j)$]),
    AL(1, [$"end for"$]),
    AL(1, [$"for" k in {k > j | l_(k j) != 0} "do"$]),
    AL(2, [$"for" i in {i >= k | l_(i j) != 0} "do"$]),
    AL(3, [$l_(i k) = l_(i k) - l_(i j) l_(k j)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

对于按行存储的稀疏矩阵，另一种做法是逐行计算 $L$。这有时称为上看的（up-looking）因子分解，因为要用第 $1$ 到 $i - 1$ 行来计算第 $i$ 行（$i > 1$）。该方法的计算量渐近最优，并且对于高度稀疏的矩阵可能非常高效，因为 $A$ 的元素按其存储的自然顺序被使用。然而，它难以利用高层 BLAS。

对 $L$ 的第 $i$ 行，有如下关系
$ L_(i, 1:i-1)^T = L_(1:i-1, 1:i-1)^(-1) A_(1:i-1, i) $
其中
$ l_(i i)^2 = a_(i i) - L_(i, 1:i-1) L_(i, 1:i-1)^T. $
$L_(1:i-1, 1:i-1)^(-1)$ 的作用可以通过求解三角系统
$ L_(1:i-1, 1:i-1) y = A_(1:i-1, i) $
并令 $L_(i, 1:i-1)^T = y$ 来实现。下面的结果可用于确定 $y$ 的稀疏模式。

#thm("定理", "5.2（Gilbert 1994）", [考虑稀疏下三角矩阵 $L$ 以及 DAG $cal(G)(L^T)$，其顶点集为 ${1, 2, dots, n}$，边集为 ${(j arrow.r i) | l_(i j) != 0}$。系统 $L y = b$ 的解 $y$ 的稀疏模式 $cal(S){y}$ 是 $cal(G)(L^T)$ 中从 $cal(S){b}$ 可达的全部顶点之集。])

#proof[
  由算法 3.4 并假定非抵消，我们看到：(a) 若 $b_i != 0$，则 $y_i != 0$；(b) 若对某个 $j < i$ 有 $y_j != 0$ 且 $l_(i j) != 0$，则 $y_i != 0$。这两个条件可以表述为 $cal(G)(L^T)$ 中的图遍历问题。(a) 把 $cal(S){b}$ 中的所有顶点加入已访问顶点集合；(b) 说明若顶点 $j$ 已被访问，则它在 $cal(G)(L^T)$ 中的所有邻居都被加入已访问集合。因此 $cal(S){y} = "Reach"(cal(S){b}) union cal(S){b}$。
]

图 5.1 展示了下三角矩阵 $L$、向量 $b$ 以及 $cal(G)(L^T)$ 的稀疏模式。从 $cal(S){b} = {2, 4}$ 可达的顶点是 5 和 6，因此 $cal(S){y} = {2, 4, 5, 6}$。

#fig("5.1", [用于说明 $L$、$b$ 与 $cal(G)(L^T)$ 的一个例子。], {
  canvas({
    draw.content((1.25, 1.45), text(font: "Times New Roman", size: 8.5pt)[$L =$])
    matpat(2.0, 2.55, 6, 6, (1, 2, 3, 4, 5, 6), (1, 2, 3, 4, 5, 6), ((1,), (1, 2), (3,), (1, 3, 4), (4, 5), (2, 3, 5, 6)))
    draw.content((4.35, 1.45), text(font: "Times New Roman", size: 8.5pt)[$b =$])
    bvec(4.85, 2.55, 6, (2, 4))
    // 图 G(L^T)
    let n1 = (6.5, 2.5); let n2 = (5.85, 1.85); let n3 = (8.05, 2.5)
    let n4 = (7.2, 1.95); let n5 = (7.2, 1.25); let n6 = (6.85, 0.45)
    arr(n1, n2); arr(n1, n4); arr(n2, n6); arr(n3, n4); arr(n3, n6); arr(n4, n5); arr(n5, n6)
    gnd(n1, [1]); gnd(n2, [2]); gnd(n3, [3]); gnd(n4, [4]); gnd(n5, [5]); gnd(n6, [6])
  })
}, width: 90%)

算法 5.7 概述了一种基于反复求解三角线性系统的稀疏行 Cholesky 因子分解。定理 5.2 可用于确定第 3 步中第 $i$ 行的稀疏模式，即找出 $cal(G)(L_(1:j-1, 1:j-1)^T)$ 中从集合 ${i | a_(i j) != 0, i < j}$ 可达的所有顶点。对 $cal(G)(L_(1:j-1, 1:j-1)^T)$ 的深度优先搜索按拓扑序确定行稀疏模式中的顶点，并且按该顺序执行数值求解能正确保持数值依赖。另一种做法是：由于 $L_(i, 1:i-1)$ 的非零元对应于第 $i$ 行子树 $cal(T)_r (i)$ 中不等于 $i$ 的顶点，也可以利用 $cal(T)(A)$ 来寻找行子树。

#algo("5.7", "稀疏上看 Cholesky 因子分解",
  input: [SPD 矩阵 $A$。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$l_(11) = (a_(11))^(1/2)$]),
    AL(0, [$"for" i = 2 : n "do"$]),
    AL(1, [确定 $cal(S){L_(i, 1:i-1)}$], com: [第 $i$ 行的稀疏模式]),
    AL(1, [$L_(i, 1:i-1)^T = L_(1:i-1, 1:i-1)^(-1) A_(1:i-1, i)$], com: [稀疏三角求解]),
    AL(1, [$l_(i i) = a_(i i) - L_(i, 1:i-1) L_(i, 1:i-1)^T$]),
    AL(1, [$l_(i i) = (l_(i i))^(1/2)$]),
    AL(0, [$"end for"$]),
  ))

== 5.3　超节点稀疏 Cholesky 因子分解

这些简化方案构成了精巧的超节点算法的基础，后者是为在并行计算环境中高效运行而设计的。考虑右看变体，并回忆超节点由 $L$ 中一个或多个具有相同稀疏模式的连续列组成。这些非零元存储为稠密梯形矩阵（只需存储对角块的下三角部分，超节点各列中的零行不保存）。这称为*节点矩阵*（nodal matrix，见图 5.2）。

#fig("5.2", [超节点（左）、相应的节点矩阵（中）以及带有两个面板的节点矩阵（右）的示意。对角块中带阴影的下三角部分以及带阴影的块行按稠密方式处理。], {
  canvas({
    let w = 0.46; let h = 0.4
    let cell(x, y, fill: none, sw: 0.45pt + luma(90)) = draw.rect((x, y), (w, h), fill: fill, stroke: sw)
    let star(x, y) = draw.content((x + w/2, y + h/2), text(size: 10pt)[$*$])
    // 左：超节点的稀疏结构（相同列模式）
    let ox = 0.15; let oy = 3.1
    for r in range(6) {
      for c in range(3) {
        let x = ox + c * w; let y = oy - (r + 1) * h
        cell(x, y)
        if r >= c and r <= 4 { star(x, y) }
      }
    }
    draw.content((ox + 3 * w / 2, oy + 0.28), text(size: 7.4pt, fill: luma(60))[超节点])
    // 中：节点矩阵（左下三角与下方块行稠密存储）
    let ox = 2.2
    for r in range(6) {
      for c in range(3) {
        let x = ox + c * w; let y = oy - (r + 1) * h
        let shaded = (r < 3 and c <= r) or (r >= 3 and r <= 5)
        cell(x, y, fill: if shaded { rgb("#c6d8e2") } else { none })
      }
    }
    // 右：两个面板
    let ox = 4.25
    for r in range(6) {
      for c in range(3) {
        let x = ox + c * w; let y = oy - (r + 1) * h
        let shaded = (r < 3 and c <= r) or (r >= 3 and r <= 5)
        cell(x, y, fill: if shaded { rgb("#c6d8e2") } else { none })
      }
    }
    // 面板分隔线
    draw.line((ox + w, oy), (ox + w, oy - 6 * h), stroke: 1.1pt + luma(30))
    draw.line((ox + 2 * w, oy), (ox + 2 * w, oy - 6 * h), stroke: 0.4pt + luma(140), dash: "dashed")
    draw.content((0.85, 0.1), text(size: 8pt, fill: luma(70))[超节点模式])
    draw.content((2.9, 0.1), text(size: 8pt, fill: luma(70))[节点矩阵])
    draw.content((4.95, 0.1), text(size: 8pt, fill: luma(70))[两个面板])
  })
}, width: 96%)

一旦某个超节点准备好被因子分解，就对节点矩阵对角块执行稠密 Cholesky 因子分解（可使用 5.1 节的方法之一）。然后使用算得的因子对节点矩阵的矩形部分做三角求解。下一步是遍历装配树中超节点的祖先。对每个父节点，识别当前超节点中与父节点列对应的行，然后由这些行与该超节点中位于这些列下方的部分做外积（更新运算）。所得矩阵可以放在临时缓冲区中。该缓冲区的行和列与祖先的索引相匹配，并通过稀疏分散运算加到它们上面。为高效起见，更新可以使用面板，以使临时缓冲区保留在缓存中。

=== 5.3.1　基于 DAG 的方法

基于 DAG 的方法同样可以推广到稀疏情形。每个节点矩阵被细分为块，因子分解被分解为修改单个块的任务。与稠密情形相比的关键区别在于，需要区分两类更新运算：$"update"_"internal"$ 在同一节点矩阵内的块之间执行更新，而 $"update"_"between"$ 在块属于不同节点矩阵时执行更新。因此，稀疏 Cholesky 因子分解被拆分成如下任务；前两个任务如图 5.3 所示。在该例中，节点矩阵有两个块列，它们包含的列数不相同。

- $"factorize_block"(L_"diag")$：计算对角块的稠密 Cholesky 因子 $L_"diag"$（最左图）。若该块为梯形，则因子分解之后对其矩形部分做三角求解 $L_"rect" = L_"rect" L_"diag"^(-T)$（中图）。
- $"solve_block"(L_"dest")$：对非对角块 $L_"dest"$ 执行形如 $L_"dest" = L_"dest" L_"diag"^(-T)$ 的三角求解（最右图）。
- $"update_internal"(L_"dest", L_r, L_c)$：执行更新 $L_"dest" = L_"dest" - L_r L_c^T$，其中 $L_"dest"$、$L_r$ 和 $L_c$ 属于同一节点矩阵。
- $"update_between"(L_"dest", L_r, L_c)$：执行更新 $L_"dest" = L_"dest" - L_r L_c^T$，其中 $L_r$ 和 $L_c$ 属于同一节点矩阵，而 $L_"dest"$ 属于不同的节点矩阵。

#fig("5.3", [具有两个块列的块化节点矩阵示意。第一个对角块为三角形，第二个为梯形。左侧与中间展示任务 $"factorize_block"$；右侧展示任务 $"solve_block"$。], {
  canvas({
    let w = 0.46; let h = 0.4
    let cell(x, y, fill: none, sw: 0.45pt + luma(100)) = draw.rect((x, y), (w, h), fill: fill, stroke: sw)
    let panel(ox, type) = {
      let oy = 2.85
      for r in range(5) {
        for c in range(4) {
          let x = ox + c * w; let y = oy - (r + 1) * h
          let f = none
          if c < 2 and r < 2 and r >= c { f = rgb("#b9d0dd") }        // 第一对角块（下三角）
          if c >= 2 and r < 3 and r <= c - 1 { f = rgb("#d5e3ea") }   // 第二对角块（梯形）
          if type == "rect" and c < 2 and r >= 2 { f = rgb("#e6eef3") }
          if type == "dest" and c >= 2 and r >= 2 { f = rgb("#e6eef3") }
          cell(x, y, fill: f)
        }
      }
      // 块边界
      draw.line((ox + 2 * w, oy), (ox + 2 * w, oy - 5 * h), stroke: 0.9pt + luma(40))
      draw.line((ox, oy - 2 * h), (ox + 4 * w, oy - 2 * h), stroke: 0.6pt + luma(70), dash: "dashed")
    }
    panel(0.1, "tri")
    panel(2.35, "rect")
    panel(4.6, "dest")
    draw.content((0.75, 3.08), text(size: 8pt)[$L_"diag"$])
    draw.content((3.0, 3.08), text(size: 8pt)[$L_"diag" quad L_"rect"$])
    draw.content((5.25, 3.08), text(size: 8pt)[$L_"diag" quad L_"dest"$])
    draw.content((1.02, 0.10), text(size: 7.2pt, fill: luma(70))[$"factorize_block"$])
    draw.content((3.27, 0.26), text(size: 7.2pt, fill: luma(70))[$"factorize_block"$])
    draw.content((3.27, -0.06), text(size: 7.2pt, fill: luma(70))[（续）])
    draw.content((5.52, 0.10), text(size: 7.2pt, fill: luma(70))[$"solve_block"$])
  })
}, width: 95%)

同样，这些任务是部分有序的，并使用任务 DAG 来刻画依赖关系。例如，用与超节点的某个后代相关联的 $L$ 的某个块列来更新节点矩阵的一个块，必须等到该块列的所有相关行都可用之后才能进行。在因子分解的每个阶段，一些任务会（并行地）执行，而另一些任务则被保持（在任务栈或任务池中）准备好等待执行。

== 5.4　多波前法

多波前（multifrontal）法是计算稀疏 Cholesky 因子分解的另一种方式。为讨论这一流行方法，我们使用如下结果，它利用消去树的术语确定哪些行和列会影响特定的 Schur 补。

#thm("定理", "5.3（Liu 1990）", [$A$ 是 SPD 矩阵，$cal(T)$ 是其消去树。则 $A$ 的 Cholesky 因子 $L$ 第 $k$ 列中元素的数值只影响 $L$ 第 $i$ 列中元素的数值，其中 $i in "anc"_cal(T){k}$（$1 <= k < i <= n - 1$）。])

#proof[
  由 (4.1)，令 $S^((1)) = A$，对 $k >= 2$，$(n - k + 1) times (n - k + 1)$ Schur 补 $S^((k))$ 可表示为
  #eqn("5.1")[$ S^((k)) = S^((k-1))_(k:n, k:n) - mat(l_(k, k-1); dots.v; l_(n, k-1)) mat(l_(k, k-1), dots.h.c, l_(n, k-1)) = S^((k-1))_(k:n, k:n) - L_(k:n, k-1) L_(k:n, k-1)^T. $]
  定理 4.2 表明，在更新 (5.1) 中显式用到的 $L$ 第 $k$ 列的所有非零非对角元 $l_(i k)$ 都满足 $i in "anc"_cal(T){k}$。把 Cholesky 因子分解视为一系列 Schur 补更新，只有 $i in "anc"_cal(T){k}$ 的列才会在因子分解第 $k$ 步的 Schur 补更新中受到数值影响，于是结论成立。
]

像 (5.1) 那样通过相加单个更新来计算随后的 Schur 补是直接了当的；多波前法在这一基本概念上做了进一步的修改与增强。首先，由于 $cal(T)$ 的顶点是拓扑排序的，更新的施加顺序沿着树从叶顶点向根顶点推进。这使得 $S^((k))$ 的计算可以改写为
$ S^((k)) = A_(k:n, k:n) - sum_(j in cal(T)(k) without {k}) L_(k:n, j) L_(k:n, j)^T, $
从而突出了 $cal(T)$ 的作用。多波前法用与 $cal(T)$ 的子树相联系的波前矩阵（frontal matrix）代替 Schur 补。假设 $k, k_1, dots, k_r$ 是 $L$ 第 $k$ 列中非零元的行下标。$cal(T)$ 第 $k$ 棵子树 $cal(T)(k)$ 的波前矩阵 $F_k$ 是由下式定义的稠密 $(r + 1) times (r + 1)$ 矩阵
#eqn("5.2")[$ F_k = mat(a_(k k), a_(k k_1), dots, a_(k k_r); a_(k_1 k), 0, dots, 0; dots.v, dots.v, , dots.v; a_(k_r k), 0, dots, 0) - sum_(j in cal(T)(k) without {k}) mat(l_(k j); l_(k_1 j); dots.v; l_(k_r j)) mat(l_(k j), l_(k_1 j), dots.h.c, l_(k_r j)). $]
$F_k$ 的 Cholesky 因子分解的一步可以写为
#eqn("5.3")[$ F_k = mat(l_(k k), 0, dots, 0; l_(k_1 k), , , ; dots.v, , I, ; l_(k_r k), , , ) mat(1, ; , V_k) mat(l_(k k), l_(k_1 k), dots, l_(k_r k); 0, , , ; dots.v, , I, ; 0, , , ). $]
#eqn("5.4")[$ F_k = mat(l_(k k); l_(k_1 k); dots.v; l_(k_r k)) mat(l_(k k), l_(k_1 k), dots.h.c, l_(k_r k)) + mat(0; V_k). $]
其中 $V_k$ 称为*生成元*（generated element，有时也称为更新矩阵或贡献块）。称为“生成元”是因为多波前法起源于更简单的波前法，后者只使用单个波前矩阵。波前法最初是为有限元问题提出的，以避免显式构造系统矩阵 $A$；后来被推广到非单元问题。它只用一个波前矩阵，与多波前法相比并行化的余地较小，现已不再广泛使用。

令 (5.2) 与 (5.4) 中后 $r$ 行和列相等，得到
#eqn("5.5")[$ V_k = - sum_(j in cal(T)(k)) mat(l_(k_1 j); dots.v; l_(k_r j)) mat(l_(k_1 j), dots.h.c, l_(k_r j)). $]
假设 $c_j$（$j = 1, dots, s$）是 $k$ 在 $cal(T)$ 中的子顶点。集合 $cal(T)(k) without {k}$ 是子树 $cal(T)(c_j)$ 中互不相交的顶点集合之并。每棵这样的子树在整体更新中由生成元 (5.5) 表示。因此，利用 $k$ 的各子顶点的生成元，$F_k$ 可以写成如下递归形式：
#eqn("5.6")[$ F_k = mat(a_(k k), a_(k k_1), dots, a_(k k_r); a_(k_1 k), 0, dots, 0; dots.v, dots.v, , dots.v; a_(k_r k), 0, dots, 0) ⊕ V_(c_1) ⊕ dots ⊕ V_(c_s). $]
这里运算 $⊕$ 表示对行、列下标属于同一指标集的子集的矩阵做加法（本例中即 $k, k_1, dots, k_r$）：具有相同行、列下标的元素相加。这称为*扩展-相加*（extend-add）运算符。

把 $A$ 的一行一列和生成元加入一个波前矩阵称为*装配*（assembly）。若一个变量不再参与任何尚待装配的 $A$ 的行列、也不出现在生成元中，则称它是*完全求和*的。变量一旦完全求和，就可以被消去。多波前法的一个关键特点是，波前矩阵和生成元被压缩并存储为不含零行零列的小型稠密矩阵。用整数数组维护波前矩阵局部连续下标到 $A$ 及其因子的全局下标的映射。对称性使得只需保存这些矩阵的下三角部分。算法 5.8 概述了基本的多波前法。

#algo("5.8", "基本多波前 Cholesky 因子分解",
  input: [SPD 矩阵 $A$ 及其消去树。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"for" k = 1 : n "do"$]),
    AL(1, [利用 (5.6) 装配波前矩阵 $F_k$], com: [只需要下三角部分]),
    AL(1, [利用 (5.3) 对 $F_k$ 作部分 Cholesky 因子分解，得到 $L$ 的第 $k$ 列与生成元 $V_k$]),
    AL(0, [$"end for"$]),
  ))

#algo("5.9", "利用装配树的多波前 Cholesky 因子分解",
  input: [SPD 矩阵 $A$ 及其装配树。],
  output: [满足 $A = L L^T$ 的因子 $L$。],
  lines: (
    AL(0, [$"nelim" = 0$], com: [$"nelim"$ 为已执行的消去次数]),
    AL(0, [$"for" k_b = 1 : n_"sup" "do"$], com: [$n_"sup"$ 是超节点数]),
    AL(1, [装配波前矩阵 $F_(k_b)$；设 $l$ 为 $F_(k_b)$ 中完全求和的变量数]),
    AL(1, [对 $F_(k_b)$ 作块部分 Cholesky 因子分解，得到 $L$ 的第 $"nelim" + 1$ 到 $"nelim" + l$ 列以及生成元 $V_(k_b)$]),
    AL(1, [$"nelim" = "nelim" + l$]),
    AL(0, [$"end for"$]),
  ))

我们有如下观察。

#remark("观察 5.1", [每个生成元 $V_k$ 只被使用一次，用来贡献给波前矩阵 $F_("parent"(k))$。此外，波前矩阵 $F_k$ 的指标表就是 Cholesky 因子 $L$ 第 $k$ 列中非零元的行下标集合。])

在实际实现中，利用装配树（第 4.6 节）可以提高效率，因为它允许一次执行多次消去。算法 5.9 概述了这一点。这里用 $k_b$ 来索引第 $k_b$ 步的波前矩阵（$1 <= k_b <= n_"sup"$）。

作为一个例子，考虑图 4.10 给出的矩阵及其装配树。$n_"sup" = 5$ 个超节点是 ${1, 2}$、$3$、$4$、$5$、${6, 7, 8, 9}$，因此变量 1 和 2 可以在第一步一起消去。装配原矩阵的第 1、2 行/列后，波前矩阵 $F_1$ 和生成元 $V_1$ 具有如下结构：
$ F_1 = mat(1, 2, 8, 9; 1, *, *, ; 2, *, *, *, *; 8, , , *, *; 9, , , , *, *) , quad V_1 = mat(8, 9; 8, f, f; 9, f, f), $
其中 $f$ 表示填充元素（实践中只保存下三角元素）。类似地，
$ F_2 = mat(3, 4, 8; 3, *, *, *; 4, *, *, *; 8, , *, *) , quad V_2 = mat(4, 8; 4, *, *; 8, *, *). $
波前矩阵 $F_3$ 和生成元 $V_3$ 为
$ F_3 = mat(4, 7, 8; 4, *, *, *; 7, , *, *; 8, , , *, *) ⊕ V_2 , quad V_3 = mat(7, 8; 7, *, f; 8, f, *). $
然后
$ F_4 = mat(5, 7, 8; 5, *, *, *; 7, , *, *; 8, , , *, *), quad V_4 = mat(7, 8; 7, *, f; 8, f, *), $
最后，当 $k_b = 5$ 时，
$ F_5 = mat(6, 7, 8, 9; 6, *, *, ; 7, , *, *, ; 8, , , *, ; 9, , , , *, *) ⊕ V_4 ⊕ V_3 ⊕ V_1. $

一个重要的实现细节是如何以及在哪里存储生成元。一旦装配树中以 $k_b$ 为根顶点的子树中所有顶点处的部分因子分解都已完成，就可以在超节点 $k_b$ 处对 $F_(k_b)$ 执行部分因子分解。若装配树的顶点用深度优先搜索排序，则每个阶段所需的生成元就是尚未装配的生成元中最近计算出来的那些。这使得使用栈很方便。这会影响变量被消去的顺序，但在精确算术下结果完全相同。

然而，多波前法的内存需求可能非常大。它不仅依赖于 $A$ 的初始排序，而且装配树中一个顶点的子顶点的排序也会显著影响所需的栈大小。一些实现以限制栈存储需求为目标。多波前法的一个吸引人的特点是，生成元可以用辅助存储（磁盘文件）保存，以限制内存需求，从而使得能求解的问题规模比原本可能的大。

== 5.5　稀疏 Cholesky 因子分解中的并行性

稀疏 Cholesky 因子分解利用超节点和任务图（多波前法中的装配树）来控制计算。超节点中的行数和列数通常随着离开叶顶点、向任务图根靠近而增大，因为超节点会积累来自任务图中祖先的填充。因此，相对靠近根的任务往往有更多工作。另一方面，任务图的宽度在靠近根时缩小。换句话说，稀疏矩阵因子分解的典型任务图在靠近叶顶点处往往有大量小的独立任务，而在靠近根处则有少量大任务。与问题特征相匹配的理想并行策略如下。最初，把叶顶点处或附近相对丰富的独立任务分配给并行线程或进程。这称为*任务级*或*树级并行*；它受 $A$ 的排序影响。随着任务完成，其他任务变得可用并被类似地调度。只要还有足够的独立任务使所有线程或进程保持忙碌，这一过程就持续进行。当可用并行任务数变得太小时，保持它们忙碌的唯一办法是给一个任务分配不止一个线程或进程。这称为*节点级并行*。随着并行任务数减少，从事单个任务的线程或进程数应当增加。最终，所有线程或进程都可用于处理根任务。根任务对应的计算等价于对一个规模等于根超节点大小的稠密矩阵作因子分解。

多波前法常常是高度并行稀疏矩阵因子分解实现的首选表述。这是因为它具有自然的数据局部性（因子分解的大部分工作都在稠密波前矩阵中进行）以及便于同步。一般而言，每个超节点被多个其他超节点更新，并且在因子分解过程中可能更新许多其他超节点。如果朴素实现，所有这些更新在共享内存环境中可能需要过多的锁与同步，或在分布式环境中产生过多的消息流量。在多波前法中，更新被累积并沿装配树从叶顶点到根顶点的路径传递。这为任务之间可能杂乱无章的交互提供了可管理的结构。

第 1.2.4 节讨论了位兼容性。虽然装配树中一个顶点的子顶点的不同排序不影响多波前法所执行的浮点运算总数，但在有限精度算术下改变装配进波前矩阵的顺序可能导致略有不同的结果。鉴于子顶点数通常较小，且大矩阵可以被划分使得求和能够安全地并行执行，多波前法中强制约定求和次序的开销相对较小。相比之下，在超节点方法中，对每个数据块，求和的矩阵数等于块依赖数。鉴于许多节点的该数相对较大（数千个），强制约定次序可能损害效率。

== 5.6　注释与参考文献

在左看和右看 Cholesky 因子分解算法中利用面板与块都非常重要。Ng & Peyton (1993a, b) 讨论了 20 世纪 90 年代单处理器和多处理器上稀疏超节点因子分解的发展；Rothberg & Gupta (1993) 给出了各种类型块 Cholesky 因子分解的早期比较。Hénon 等 (2002) 的 PaStiX 是一个并行左看超节点求解器，主要为正定系统设计。Rotkin & Toledo (2004) 引入了一种混合左看/右看算法，Rozin & Toledo (2005) 表明没有一种稀疏数值因子分解一致地优于其他方法。上看的（up-looking）方法对于非常稀疏的矩阵在实践中很快，它被用于 Chen 等 (2008) 广泛使用的 CHOLMOD 求解器。HSL_MA87 软件包为共享内存体系结构实现了基于稀疏 DAG 的 Cholesky 因子分解；该方法的更多细节见 Hogg 等 (2010)。

多波前算法起源于 Irons (1970) 更简单的波前法，后者由土木工程界从 20 世纪 60 年代起发展起来，用于求解有限元方法中出现的线性系统。在即使最强大的计算机主存也极其有限的年代，波前法深受最小化线性求解器内存需求的影响。它最初是为 SPD 带状线性系统设计的，后来由 Hood (1976) 推广到非对称问题，由 Reid (1981) 推广到对称不定情形；Duff (1984) 把该方法推广到非单元问题。波前法交替进行把有限元装配到单个稠密波前矩阵中以及变量的消去与更新。变量一旦被消去，在因子分解期间就不再需要，因此从波前矩阵中移出并保存在别处（例如不在主存中而是在外部磁盘上），直到求解阶段需要时再取回。这释放出空间来容纳下一个要装配的单元。由于波前法不使用装配树，其波前矩阵可能比多波前法中的大得多，导致运算量更高，但也允许使用更大块尺寸的 BLAS。直到 20 世纪 90 年代末一直有高效实现被开发。例如 Duff & Scott (1996, 1999) 提供了以单元形式处理 SPD 问题的软件包 MA62，它使用长度为 $n$ 的单个数组，利用 Level 3 BLAS，并把算得的因子保存在磁盘上；也有粗粒度并行版本，见 Duff & Scott (1994) 和 Scott (2001)。

波前法以及 Speelpenning (1978) 关于所谓广义单元方法的工作，促使 Duff & Reid (1983) 发展了求解一般对称系统（包括单元形式的系统）的多波前法。Liu (1992) 给出了详细的基于矩阵的解释。该方法在若干最重要的稀疏直接求解器中得到实现。MUMPS (2022) 软件包经过多年积极开发，提供了最先进的分布式内存通用多波前求解器，在每个 MPI 进程内使用共享内存并行。其他重要的并行多波前求解器有 HSL_MA97（Hogg & Scott, 2013b）和 WSMP (2020)，而 Duff (2004) 的串行软件包 MA57（它取代了最早的、也许是最著名的多波前求解器——Duff & Reid (1983) 的 MA27）仍然非常流行。HSL_MA97 的一个吸引人的特点是它计算位兼容的解。Reid & Scott (2009) 的 HSL_MA77 旨在通过允许高效地把因子和多波前栈保存在主存之外来最小化内存需求（MUMPS 也提供这一选项）。与早期波前求解器一样，HSL_MA77 允许用户以单元形式输入系统矩阵（即对来自有限元应用的问题，$A$ 不显式装配，而是逐个单元输入）。

GPU 的使用非常适合多波前或超节点因子分解，因为这些方法依赖于稠密子矩阵内部规则的块计算。Hogg 等 (2016) 讨论了在 GPU 体系结构上实现多波前法（包括对称不定矩阵的情形），而 Lacoste 等 (2012) 与 Rennich 等 (2016) 给出了 GPU 加速的超节点因子分解。Davis 等 (2016) 的全面综述中也包含了直接求解器中使用 GPU 的讨论。

#block(width: 100%, above: 1.2em, stroke: (top: 0.5pt + luma(170)), inset: (top: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 8.8pt, fill: luma(60))
  *开放获取*　本章依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）条款授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供许可证链接，并说明是否作了修改。本章中的图片或其他第三方材料均包含在本章的知识共享许可之内，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可之内，而您的预期用途又为法规所不允许或超出许可范围，则需另行取得版权持有人的许可。
]
