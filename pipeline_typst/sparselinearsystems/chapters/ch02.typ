#import "@preview/cetz:0.5.3": canvas, draw
#import "../template.typ": *

// ---------- 本章局部辅助：CeTZ 图绘制 ----------
#let trim(a, b, rr) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  (a.at(0) + dx / d * rr, a.at(1) + dy / d * rr)
}

#let gnd(p, l, r: 0.16) = {
  draw.circle(p, radius: r * 1cm, fill: white, stroke: 0.75pt + luma(25))
  draw.content(p, text(font: "Times New Roman", size: 8.2pt, l))
}

#let gu(a, b, r: 0.16) = draw.line(trim(a, b, r), trim(b, a, r), stroke: 0.7pt + luma(25))

#let gd(a, b, off: 0, r: 0.16) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let px = -dy / d * off
  let py = dx / d * off
  let a2 = (a.at(0) + px, a.at(1) + py)
  let b2 = (b.at(0) + px, b.at(1) + py)
  draw.line(trim(a2, b2, r + 0.02), trim(b2, a2, r + 0.02), stroke: 0.7pt + luma(25), mark: (end: "stealth", scale: 0.45))
}

#heading(level: 1, outlined: true, bookmarked: true)[第 2 章　稀疏矩阵及其图]

#quote-box[数据结构的选择是算法设计与实现中最重要的步骤之一。稀疏矩阵算法也不例外。稀疏矩阵的表示不仅决定算法的效率，还影响算法的设计过程。#h(0.4em)—— Buluc 等 (2011)]

#quote-box[每个稀疏矩阵问题都是一个图问题，每个图问题都是一个稀疏矩阵问题。#h(0.4em)—— Gilbert 等 (2006)]

许多稀疏矩阵算法都利用矩阵与图之间的紧密联系。我们不假定读者事先具备图论知识。本章的目的是总结以后将要用到的图论基本概念，并确立全书使用的记号与术语。

== 2.1　图论引论

图 $cal(G) = (cal(V), cal(E))$ 由一个有限的顶点（或节点）集合 $cal(V)$ 和一个由不同顶点对组成的边集 $cal(E)$ 构成。当顶点对 $(u, v)$ 与 $(v, u)$ 不加区分时，边用无序对表示，图是*无向图*。反之，如果顶点对是有序的，则图是*有向图*（digraph）。简单图的例子见图 2.1 与图 2.2。

含 $n$ 个顶点的图 $cal(G) = (cal(V), cal(E))$ 的一个标号（或排序）是从 ${1, 2, dots, n}$ 到 $cal(V)$ 的双射。赋给 $cal(V)$ 中某个顶点的整数 $i$（$1 <= i <= n$）称为该顶点的标号（或简称编号）。我们通常取顶点集 $cal(V) = {1, dots, n}$，从而顶点直接由其标号识别。

$cal(G)_s = (cal(V)_s, cal(E)_s)$ 是 $cal(G) = (cal(V), cal(E))$ 的子图，当且仅当 $cal(V)_s subset.eq cal(V)$、$cal(E)_s subset.eq cal(E)$，且 $(u_s, v_s) in cal(E)_s$ 蕴含 $u_s, v_s in cal(V)_s$。若 $cal(E)_s$ 包含 $cal(E)$ 中两端 u 和 v 均在 $cal(V)_s$ 内的所有边，则该子图是*导出子图*。两个图 $cal(G) = (cal(V), cal(E))$ 与 $cal(G)_s = (cal(V)_s, cal(E)_s)$ 同构，如果存在保持邻接关系的双射 $g: cal(V) -> cal(V)_s$，即 $(u, v) in cal(E)$ 当且仅当 $(g(u), g(v)) in cal(E)_s$。

在无向图中，若 $e = (u, v) in cal(E)$，则称 $cal(V)$ 中两个顶点 u 和 v 相邻（或为邻居）；边 e 与顶点 u 和顶点 v 关联。我们也用记号 $(u <-> v)$ 表示边（或用 $(u <->^cal(G) v)$ 强调该边属于图 $cal(G)$）。$u in cal(V)$ 的*度* $"deg"_cal(G) (u)$ 是与 u 相邻的 $cal(V)$ 中顶点的个数，*邻接集* $"adj"_cal(G) {u}$ 是这些相邻顶点的集合（因此 $"adj"_cal(G) {u} = "deg"_cal(G) (u)$）。若 $cal(V)_s$ 是顶点子集，则 $"adj"_cal(G) {cal(V)_s}$ 是 $cal(V) without cal(V)_s$ 中与 $cal(V)_s$ 内至少一个顶点相邻的顶点集合。若子图中每一对顶点都相邻，则称该子图为*团*（clique）。在图 2.1 的例子中，$"deg"_cal(G) (2) = 4$，$"adj"_cal(G) {2} = {1, 3, 4, 6}$。顶点集 $cal(V)_s = {2, 4, 6}$ 的导出子图是一个团。

在有向图中，用记号 $(u -> v)$ 或 $(u ->^cal(G) v)$ 表示有向边。可以有边 $(u -> v)$ 而没有边 $(v -> u)$。u 的邻接集可以分成两部分
$ "adj"_cal(G)^+ {u} = {v | (u -> v) in cal(E)} quad "和" quad "adj"_cal(G)^- {u} = {v | (v -> u) in cal(E)}. $
在图 2.2 的例子中，$"adj"_cal(G)^+ {2} = {3, 4}$，$"adj"_cal(G)^- {2} = {1}$。

#fig("2.1", [无向图的例子。],
  block(width: 78%, canvas({
    draw.scale(1.25)
    let p1 = (2.0, 1.75); let p2 = (3.6, 1.75); let p3 = (4.8, 2.7)
    let p4 = (4.75, 0.85); let p5 = (5.6, 1.75); let p6 = (2.55, 0.82); let p7 = (0.95, 0.82)
    gu(p1, p2); gu(p1, p7); gu(p2, p3); gu(p2, p4); gu(p2, p6); gu(p3, p5); gu(p4, p5); gu(p4, p6)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6]); gnd(p7, [7])
  })))

#fig("2.2", [有向图（digraph）的例子。箭头表示边的方向。其中既有边 $(4 -> 5)$，也有边 $(5 -> 4)$。],
  block(width: 78%, canvas({
    draw.scale(1.25)
    let p1 = (1.6, 1.45); let p2 = (3.0, 1.45); let p3 = (4.2, 2.45); let p4 = (4.15, 0.78)
    let p5 = (5.0, 1.35); let p6 = (5.0, 3.0); let p7 = (6.6, 3.02)
    gd(p1, p2); gd(p2, p3); gd(p2, p4); gd(p3, p5); gd(p3, p6); gd(p6, p7)
    gd(p4, p5, off: 0.055); gd(p5, p4, off: 0.055)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6]); gnd(p7, [7])
  })))

== 2.2　游走、路径、回路与 DAG

无向图 $cal(G)$ 中由 $k$ 条边组成的序列
$ u_0 <-> u_1 <-> dots.h.c <-> u_(k-1) <-> u_k $
称为长度为 $k$ 的*游走*（walk）。若 $cal(G)$ 是有向图，则序列
$ u_0 -> u_1 -> dots.h.c -> u_(k-1) -> u_k $
称为*有向游走*。顶点 $u_0$ 与 $u_k$ 被该游走连通；对 $k > 0$，称 $u_k$ 从 $u_0$ *可达*，从 $u_0$ 可达的顶点集合记为 $"Reach"(u_0)$。若 $u_0 = u_k$，则游走是*闭*的；闭游走称为*回路*（cycle）。不含回路的图是*无环*的。（有向）*迹*（trail）是所有边互不相同的（有向）游走；若所有顶点（因而所有边）也互不相同，则（有向）迹称为（有向）*路径*。两个顶点之间的距离是连接它们的最短路径中的边数（也叫路径长度）。在图 2.2 中，从顶点 1 到顶点 7 有一条长度为 4 的路径，但从顶点 7 到顶点 1 没有路径。

在无向图 $cal(G) = (cal(V), cal(E))$ 中，标号为 i 与 j 的一对顶点之间的路径记为
$ i <==>^cal(G) j $ 或（若路径所在的图很清楚）$ i <==> j. $
若路径上所有中间顶点都小于 $min {i, j}$，则称该路径为*填充路径*（fill-path），记为
$ i <==>_min^cal(G) j quad "或" quad i <==>_min j. $
若路径上所有中间顶点都属于子集 $cal(V)_s$，则路径记为
$ i <==>_(cal(V)_s)^cal(G) j quad "或" quad i <==>_(cal(V)_s) j. $
若 $cal(G)$ 是有向图，则把双向箭头换成沿边方向单向的 $=>$。例如
$ i =>^cal(G) j, quad i => j, quad i =>_min j quad "和" quad i =>_(cal(V)_s) j. $

有向图的一个非常重要的特殊情形是不含回路的情况。有向无环图称为 *DAG*。在 DAG 中，若存在长度非零的路径 $u => v$，则称 u 是 v 的*祖先*（ancestor），v 是 u 的*后代*（descendant）。图 2.3 展示了一个具有两种不同排序的 DAG。对于左图顶点的标号，顶点 2、3、5、6 是顶点 1 的后代，但只有顶点 5、6 是顶点 4 的后代。注意，如果把 DAG 中每条边的方向都反过来，所得图仍是 DAG。

可达集的概念对研究高斯消去很有用。给定图及其顶点子集 $cal(V)_s$，若 u 和 v 是两个不属于 $cal(V)_s$ 的不同顶点，而且 u 与 v 由一条长度为 1 的路径、或者完全由属于 $cal(V)_s$ 的顶点（端点 u 和 v 除外）组成的路径相连，则称 v 可从 u 经由 $cal(V)_s$ 到达。给定 $cal(V)_s$ 和 $u in.not cal(V)_s$，可达集 $"Reach"(u, cal(V)_s)$ 是从 u 经由 $cal(V)_s$ 可达的所有顶点的集合。注意，若 $cal(V)_s$ 为空，或 u 不属于 $"adj"_cal(G) (cal(V)_s)$，则 $"Reach"(u, cal(V)_s) = "adj"_cal(G) (u)$。图 2.4 给出了一个简单的例子。

#fig("2.3", [DAG 的例子，它有两种不同的拓扑排序（见第 4.4 节）。],
  block(width: 88%, canvas({
    draw.scale(1.25)
    // 左图
    let a1 = (0.9, 1.35); let a2 = (2.3, 1.35); let a3 = (3.4, 2.35)
    let a4 = (3.45, 0.72); let a5 = (4.7, 1.35); let a6 = (4.75, 2.35)
    gd(a1, a2); gd(a2, a3); gd(a2, a5); gd(a3, a6); gd(a5, a6); gd(a4, a5)
    gnd(a1, [1]); gnd(a2, [2]); gnd(a3, [3]); gnd(a4, [4]); gnd(a5, [5]); gnd(a6, [6])
    // 右图
    let b1 = (7.3, 1.35); let b2 = (6.75, 0.72); let b3 = (8.0, 1.35)
    let b4 = (9.0, 1.35); let b5 = (9.25, 2.35); let b6 = (8.6, 3.1)
    gd(b1, b2); gd(b2, b3); gd(b2, b4); gd(b3, b5); gd(b4, b5); gd(b5, b6)
    gnd(b1, [2]); gnd(b2, [1]); gnd(b3, [3]); gnd(b4, [4]); gnd(b5, [5]); gnd(b6, [6])
  })))

#fig("2.4", [用于说明可达性的无向图例子。若 $cal(V)_s = {4, 5}$，则 $"Reach"(2, cal(V)_s) = {1, 3, 6}$，$"Reach"(6, cal(V)_s) = {2, 3, 7}$。],
  block(width: 78%, canvas({
    draw.scale(1.25)
    let p1 = (3.4, 2.95); let p2 = (4.4, 2.0); let p3 = (2.4, 2.0); let p4 = (3.4, 0.9)
    let p5 = (1.35, 0.9); let p6 = (0.35, 0.9); let p7 = (-0.6, 0.9)
    gu(p1, p2); gu(p1, p3); gu(p2, p3); gu(p2, p4); gu(p3, p4); gu(p3, p5); gu(p4, p5); gu(p5, p6); gu(p6, p7)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6]); gnd(p7, [7])
  })))

== 2.3　树、连通分支与连通性

若无向图中每一对顶点之间都有路径相连，则称该图*连通*。连通的无环图称为*树*，即树是任意两个顶点之间恰好由一条路径连接的无向图。每棵树至少有两个度为 1 的顶点，这样的顶点称为*叶顶点*。若图由若干棵互不相交的树组成，则称为*森林*。图 2.5 说明了这一点。

若 $cal(G)$ 连通，则 $cal(G)$ 的*生成树*是 $cal(G)$ 的一个子图，它是一棵包含 $cal(G)$ 所有顶点的树。一般地，一个图可以有多棵生成树，但不连通的图不含生成树。

连通性的概念可以推广到一般情形。有向图 $cal(G) = (cal(V), cal(E))$ 是*强连通*的，如果对每一对顶点 $u, v in cal(V)$，都存在从 u 到 v 的路径和从 v 到 u 的路径。

定义在集合元素对上的*等价关系*是满足三个简单性质的关系：自反性、对称性与传递性。集合上等价关系的一个关键性质是它诱导该集合的一个划分。强连通性是 $cal(V)$ 上的等价关系。它诱导划分 $cal(V) = cal(V)_1 union dots.h.c union cal(V)_s$，使得每个 $cal(V)_i$（$1 <= i <= s$）都强连通，并且就这一性质而言是极大的：不能把 $cal(G)$ 中额外的顶点并入 $cal(V)_i$ 而不破坏其强连通性。$cal(V)_i$ 称为 $cal(G)$ 的*强连通分支*（有时简称强分支）。

任何无向树 $cal(T) = (cal(V), cal(E))$ 都可以通过指定根顶点 r 转化为有向根树 $cal(T)' = (cal(V), cal(E)')$。注意 r 可以任意选择：任何选择都给出有向根树。若存在从 u 到 r 的路径，且该路径的第一条边是从 u 到 v，则边 $(u, v) in cal(E)$ 变成有向边 $(u -> v) in cal(E)'$。给定 r 后，这条有向路径是唯一的。图 2.6 说明了这种变换。若 $(u -> v) in cal(E)'$，则称 v 是 u 的*父顶点*；称 u 是 v 的*子顶点*（两个或更多子顶点称为 children）。根树中具有相同父顶点的两个顶点称为*兄弟*。叶顶点没有子顶点。根树是 DAG 的一个特殊情形。

#fig("2.5", [含 12 个顶点的无向图，它是一个森林（由两棵互不相交的树组成）。顶点 1、2、3、6、7、8 和 11 是叶顶点。],
  block(width: 86%, canvas({
    draw.scale(1.25)
    let a4 = (2.7, 2.1); let a1 = (2.2, 3.0); let a2 = (3.6, 2.65)
    let a3 = (4.4, 2.1); let a5 = (3.6, 1.05); let a6 = (1.8, 0.4)
    gu(a4, a1); gu(a4, a2); gu(a4, a3); gu(a4, a5); gu(a5, a6)
    gnd(a4, [4]); gnd(a1, [1]); gnd(a2, [2]); gnd(a3, [3]); gnd(a5, [5]); gnd(a6, [6])
    let b9 = (6.7, 1.05); let b10 = (7.85, 2.1); let b12 = (9.2, 3.0)
    let b11 = (10.1, 2.1); let b7 = (5.5, 0.4); let b8 = (8.1, 0.4)
    gu(b9, b10); gu(b10, b12); gu(b10, b11); gu(b9, b7); gu(b9, b8)
    gnd(b9, [9]); gnd(b10, [10]); gnd(b12, [12]); gnd(b11, [11]); gnd(b7, [7]); gnd(b8, [8])
  })))

#fig("2.6", [无向树 $cal(T)$（左）及选定根 $r = 4$ 后由 $cal(T)$ 得到的有向根树 $cal(T)'$（右）。箭头表示边的方向。],
  block(width: 86%, canvas({
    draw.scale(1.25)
    let p7 = (2.6, 3.15); let p6 = (2.0, 2.55); let p5 = (3.2, 2.55); let p4 = (1.45, 1.95)
    let p3 = (3.2, 1.45); let p1 = (0.95, 1.1); let p2 = (2.15, 1.15)
    gu(p7, p6); gu(p7, p5); gu(p6, p4); gu(p4, p1); gu(p4, p2); gu(p5, p3)
    gnd(p7, [7]); gnd(p6, [6]); gnd(p5, [5]); gnd(p4, [4]); gnd(p3, [3]); gnd(p1, [1]); gnd(p2, [2])
    // 右图：根为 4，箭头指向父顶点
    let q4 = (6.6, 3.15); let q1 = (6.0, 2.55); let q2 = (7.35, 2.55); let q6 = (6.6, 2.15)
    let q7 = (6.6, 1.55); let q5 = (6.6, 0.95); let q3 = (6.6, 0.35)
    gd(q1, q4); gd(q2, q4); gd(q6, q4); gd(q7, q6); gd(q5, q7); gd(q3, q5)
    gnd(q4, [4]); gnd(q1, [1]); gnd(q2, [2]); gnd(q6, [6]); gnd(q7, [7]); gnd(q5, [5]); gnd(q3, [3])
  })))

== 2.4　邻接图

邻接图提供了稀疏矩阵与图之间的联系。若 A 是 n 阶稀疏矩阵，则可以给它关联一个含 n 个顶点 $cal(V)(A) = {1, dots, n}$ 的*邻接图* $cal(G)(A) = (cal(V)(A), cal(E)(A))$（常简写为 $cal(G)$）。若 A 结构对称，则边集为
$ cal(E)(A) = {(i, j) | a_(i j) != 0, i != j}. $
对非对称的 A，可以关联一个有向图，令
$ cal(E)(A) = {(i -> j) | a_(i j) != 0, i != j}. $
每个对角非零元 $a_(i i)$ 对应一个自环或自边。它们一般从 $cal(G)$ 中省略，许多使用 $cal(G)$ 的算法都隐含假定 A 的对角元存在。图 2.7 展示了两个简单稀疏矩阵的稀疏模式及其图。为了不仅刻画 A 的稀疏模式，还刻画元素的值，可以用映射 $cal(E)(A) -> RR$ 和/或 $cal(V)(A) -> RR$ 把 $cal(G)$ 转化为*加权图*。

一个特殊情形是与三角矩阵关联的有向图。若 L 是下三角矩阵，U 是上三角矩阵，则有向图 $cal(G)(L)$ 和 $cal(G)(U)$ 的边集为
#eqn("2.1")[$ cal(E)(L) = {(i -> j) | l_(i j) != 0, i > j} quad "和" quad cal(E)(U) = {(i -> j) | u_(i j) != 0, i < j}. $]
有时使用 $cal(G)(L^T)$ 更方便，其中边的方向反转
#eqn("2.2")[$ cal(E)(L^T) = {(j -> i) | l_(i j) != 0, i > j}. $]
容易看出 $cal(G)(L)$、$cal(G)(L^T)$ 和 $cal(G)(U)$ 都是 DAG；它们有时称为*消去 DAG*。

#fig("2.7", [结构对称稀疏矩阵及其无向图（左），以及非对称稀疏矩阵及其有向图（右）。箭头表示有向图中边的方向。],
  block(width: 96%, canvas({
    draw.scale(1.25)
    // 绘制 5×5 星号模式（空白表示零）
    let mtx(cx, cols) = {
      let s = 0.27
      let x0 = cx - 1.5 * s
      let ytop = 5.5
      for c in range(1, 6) {
        draw.content((x0 + c * s, ytop + 0.34), text(size: 6.6pt)[#c])
      }
      for r in range(1, 6) {
        let y = ytop - r * s
        draw.content((x0 - 0.8 * s, y), text(size: 6.6pt)[#r])
        draw.content((x0 - 0.25 * s, y), text(size: 7.4pt)[$(]$])
        draw.content((x0 + 5.2 * s, y), text(size: 7.4pt)[$)$])
        for c in cols.at(r - 1) {
          draw.content((x0 + c * s, y), text(font: "Times New Roman", size: 8.6pt)[$*$])
        }
      }
    }
    mtx(1.25, ((1, 4), (2, 4), (3, 5), (1, 2, 4, 5), (3, 4, 5)))
    mtx(5.65, ((1, 4), (2, 4), (3, 4), (1, 4, 5), (3, 5)))
    // 左图：无向图
    let a1 = (1.15, 3.55); let a2 = (0.65, 2.2); let a4 = (2.15, 2.6); let a5 = (2.15, 1.4); let a3 = (0.8, 0.7)
    gu(a1, a4); gu(a2, a4); gu(a4, a5); gu(a3, a5)
    gnd(a1, [1]); gnd(a2, [2]); gnd(a3, [3]); gnd(a4, [4]); gnd(a5, [5])
    // 右图：有向图 1→4, 2→4, 3→4, 4→1, 4→5, 5→3
    let b1 = (5.35, 3.55); let b2 = (4.85, 2.2); let b4 = (6.2, 2.6); let b5 = (6.2, 1.4); let b3 = (5.0, 0.7)
    gd(b1, b4, off: 0.07); gd(b4, b1, off: 0.07)
    gd(b2, b4); gd(b3, b4); gd(b4, b5); gd(b5, b3)
    gnd(b1, [1]); gnd(b2, [2]); gnd(b3, [3]); gnd(b4, [4]); gnd(b5, [5])
  })))

== 2.5　矩阵置换与排序

在稀疏矩阵算法中，置换是重要的变换。*置换矩阵* P 是每行每列恰有一个元素等于 1、其余元素全为零的方阵（即单位矩阵的一个置换）。用 P 左乘一个矩阵会重排其行，用 P 右乘会重排其列。P 可以用一个整数值的*置换向量* p 表示，其中 $p_i$ 是 P 第 i 行中 1 所在的列下标。例如，
$ P = mat(0, 1, 0; 0, 0, 1; 1, 0, 0) quad "和" quad p = mat(2; 3; 1). $

如果进行对称置换 $A' = P A P^T$，矩阵 A 的图保持不变，改变的只是顶点的标号（即排序），因此重标号 $cal(G)(A)$ 可以用来置换 A。这一不变性在稀疏矩阵算法中至关重要。作为一个例子，考虑图 2.8 中的箭头（arrowhead）矩阵 A 及其图 $cal(G)(A)$。图中还给出了对称置换后的矩阵 $A'$ 与 $cal(G)(A')$，其中 P 的选取使 A 的第一行和第一列成为 $A'$ 的最后一行和最后一列。

一般矩阵 A 的有向图 $cal(G)$ 在非对称置换 $P A Q$（$Q != P^T$）下不是不变的。$cal(G)$ 的一个*拓扑排序*是其顶点的一种标号，使得对每条边 $(i -> j)$，顶点 i 排在顶点 j 之前（即 $i < j$）。可以证明，拓扑排序存在当且仅当 $cal(G)$ 没有有向回路，即它是 DAG。任何 DAG 至少有一种拓扑排序。DAG 拓扑排序的非唯一性见图 2.3。

#fig("2.8", [箭头矩阵及其无向图的例子（左），以及对称置换后的箭头矩阵及其无向图（右）。],
  block(width: 96%, canvas({
    draw.scale(1.25)
    let mtx(cx, cols) = {
      let s = 0.27
      let x0 = cx - 1.5 * s
      let ytop = 5.5
      for c in range(1, 6) {
        draw.content((x0 + c * s, ytop + 0.34), text(size: 6.6pt)[#c])
      }
      for r in range(1, 6) {
        let y = ytop - r * s
        draw.content((x0 - 0.8 * s, y), text(size: 6.6pt)[#r])
        draw.content((x0 - 0.25 * s, y), text(size: 7.4pt)[$(]$])
        draw.content((x0 + 5.2 * s, y), text(size: 7.4pt)[$)$])
        for c in cols.at(r - 1) {
          draw.content((x0 + c * s, y), text(font: "Times New Roman", size: 8.6pt)[$*$])
        }
      }
    }
    mtx(1.25, ((1, 2, 3, 4, 5), (1, 2), (1, 3), (1, 4), (1, 5)))
    mtx(5.65, ((1, 5), (2, 5), (3, 5), (4, 5), (1, 2, 3, 4, 5)))
    // 左图：中心 1，叶 2..5
    let a1 = (1.25, 2.75); let a2 = (2.25, 3.55); let a3 = (2.7, 2.95); let a4 = (2.7, 2.3); let a5 = (2.25, 1.65)
    gu(a1, a2); gu(a1, a3); gu(a1, a4); gu(a1, a5)
    gnd(a1, [1]); gnd(a2, [2]); gnd(a3, [3]); gnd(a4, [4]); gnd(a5, [5])
    // 右图：中心 5，叶 1..4
    let b5 = (5.65, 2.75); let b1 = (6.65, 3.55); let b2 = (7.1, 2.95); let b3 = (7.1, 2.3); let b4 = (6.65, 1.65)
    gu(b5, b1); gu(b5, b2); gu(b5, b3); gu(b5, b4)
    gnd(b5, [5]); gnd(b1, [1]); gnd(b2, [2]); gnd(b3, [3]); gnd(b4, [4])
  })))

== 2.6　表、栈与队列

稀疏矩阵算法经常需要存储和操作表。*表*（list）是任意元素的有序序列
#eqn("2.3")[$ (u_0, u_1, dots.h.c, u_(k-1), u_k), $]
$u_0$ 是表的*头*，$u_k$ 是其*尾*。空表记为 $()$。

*栈*是只能在头部添加或删除元素的表。用一个指针指示栈顶。设 $S = (u_0, u_1, dots.h.c, u_(k-1), u_k)$ 是一个栈。$"push"(S, v)$ 表示把 v 压入栈中：指针加一，得到 $(v, u_0, dots.h.c, u_k)$。$"pop"(S, u_0)$ 表示指针减一（从头部删除 $u_0$）后得到的栈 $(u_1, dots.h.c, u_k)$。*队列*是可以在尾部添加（追加）元素、或从头部删除（弹出）元素的表。考虑队列 $Q = (u_0, u_1, dots.h.c, u_(k-1), u_k)$。追加操作 $"append"(Q, u_(k+1))$ 得到队列 $(u_0, dots.h.c, u_k, u_(k+1))$，而弹出操作 $"pop"(Q, u_0)$ 得到队列 $(u_1, dots.h.c, u_k)$。

== 2.7　图搜索

许多稀疏矩阵重排序算法都要搜索邻接图 $cal(G)(A)$。顶点被访问的次序可以用于例如重排图，进而置换矩阵。给定一个起始顶点，图搜索（也称图遍历）逐步探查 $cal(G)(A)$ 的顶点与边，生成已访问顶点集和已探查边集。设 $cal(V)_v$ 是已访问顶点的集合，$cal(V)_n$ 是尚未访问的顶点集合。搜索步按照某种选定的规则，选择一条尚未探查、且其中一个顶点属于 $cal(V)_v$ 的边。若另一个顶点属于 $cal(V)_n$，则把它移入 $cal(V)_v$，并把该边标记为已探查。被探查的边可以是有向边或无向边；在无向图中，边 $(u, v)$ 形式上对应边对 $(u -> v)$ 与 $(v -> u)$。

=== 2.7.1　广度优先搜索

从选定的起始顶点 s 出发，*广度优先搜索*（BFS）先探查与 s 相邻的所有顶点，然后探查与 s 距离为 2 的所有顶点，再探查距离为 3 的顶点，依此类推（即兄弟顶点先于子顶点被访问）；其实现使用队列。当从 s 可达、且满足 $u in cal(V)_v$、$v in cal(V)_n$ 的未探查边 $(u, v)$ 不存在时，搜索终止。图 2.9 给出了 $s = 1$ 的简单例子。与 s 距离相同的所有顶点称为属于图的同一*层*。在每一层内，顶点的访问顺序并不固定。

=== 2.7.2　深度优先搜索

图的*深度优先搜索*（DFS）先访问子顶点再访问兄弟顶点，即先沿路径的深度遍历，再探查其广度。从选定的顶点 s 出发，被访问的顶点集合是那些在 $cal(G)$ 中存在从 s 到 u 的有向路径的顶点 u。结果会随 s 的不同以及平局处理方式的不同而异。在图 2.10 的例子中，搜索从左到右进行。与 BFS 一样，$"Reach"(s)$ 中的所有顶点都会被访问。被遍历的边构成一棵 DFS 生成树。一般地，访问图的所有边会得到一片 DFS 森林，它恰好为原图的每个连通分支包含一棵 DFS 生成树。因此 DFS 可用于计算连通分支（见算法 3.6）。

构造 DFS 输出顶点顺序的方法有多种。在*前序*表中，顶点按照加入 $cal(V)_v$ 的次序返回；而在*后序*表中，顶点按照它们在 DFS 算法中最后一次被访问的次序排列（注意后序的逆序与前序并不相同）。对于图 2.10 的例子，顶点加入 $cal(V)_v$ 的次序为 1, 2, 3, 4, 5, 6, 7，这就是前序表。DFS 访问顶点的序列为 1, 2, 3, 2, 4, 2, 1, 5, 6, 5, 1, 7, 1。在这个序列中，顶点 3 是第一个最后一次出现的顶点，所以后序以顶点 3 开始。下一个最后一次出现的顶点是顶点 4，随后是顶点 2，依此类推，得到后序表 3, 4, 2, 6, 5, 7, 1。

算法 2.1 给出一个 DFS，并同时输出前序表与后序表。对每个顶点 v，过程 $"dfs_step"$ 恰好被调用一次。注意，若在搜索树中存在从顶点 v 到顶点 w 的路径，则在前序表中 v 排在 w 之前，而在后序表中 w 排在 v 之前。

#fig("2.9", [连通无向图的 BFS 示意，标号表示顶点的访问次序。顶点 2、3、4、5 与 s 的距离均为 1，因而属于第一层；顶点 6、7、8 属于第二层。],
  block(width: 74%, canvas({
    draw.scale(1.25)
    let p1 = (3.5, 2.7); let p2 = (2.35, 1.85); let p3 = (3.85, 1.85); let p4 = (4.85, 1.75)
    let p5 = (5.95, 1.75); let p6 = (1.45, 1.0); let p7 = (2.4, 0.95); let p8 = (3.95, 0.95)
    gu(p1, p2); gu(p1, p3); gu(p1, p4); gu(p1, p5); gu(p2, p6); gu(p2, p7); gu(p6, p7); gu(p3, p8)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6]); gnd(p7, [7]); gnd(p8, [8])
  })))

#fig("2.10", [连通有向图的 DFS 示意。标号表示顶点的访问次序。DFS 生成树的边以粗体显示。],
  block(width: 74%, canvas({
    draw.scale(1.25)
    let p1 = (3.4, 3.0); let p2 = (2.25, 2.05); let p5 = (3.75, 2.05); let p7 = (5.15, 2.05)
    let p3 = (1.3, 1.2); let p4 = (2.85, 1.05); let p6 = (4.15, 0.95)
    // 树边（粗）
    draw.line(((p1.at(0) + 0.04), (p1.at(1) - 0.14)), (p2.at(0) + 0.13, p2.at(1) + 0.08), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    draw.line(((p1.at(0) + 0.03), (p1.at(1) - 0.14)), (p5.at(0) - 0.03, p5.at(1) + 0.14), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    draw.line(((p1.at(0) + 0.13), (p1.at(1) - 0.1)), (p7.at(0) - 0.03, p7.at(1) + 0.13), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    draw.line(((p2.at(0) - 0.07), (p2.at(1) - 0.13)), ((p3.at(0) + 0.12), (p3.at(1) + 0.07)), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    draw.line(((p2.at(0) + 0.1), (p2.at(1) - 0.11)), ((p4.at(0) - 0.12), (p4.at(1) + 0.08)), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    draw.line((p5.at(0), p5.at(1) - 0.16), (p6.at(0), p6.at(1) + 0.2), stroke: 1.25pt + luma(20), mark: (end: "stealth", scale: 0.5))
    // 非树边（细）
    gd(p4, p5); gd(p4, p3); gd(p7, p6)
    gnd(p1, [1]); gnd(p2, [2]); gnd(p3, [3]); gnd(p4, [4]); gnd(p5, [5]); gnd(p6, [6]); gnd(p7, [7])
  })))

#algo("2.1", "用 DFS 求前序表与后序表",
  input: [有向图 $cal(G) = (cal(V), cal(E))$。],
  output: [前序表 $"preorder"$ 与后序表 $"postorder"$。],
  lines: (
    AL(0, [$cal(V)_v = emptyset, quad "preorder" = (), quad "postorder" = ()$]),
    AL(0, [$"for all " v in cal(V) " do"$]),
    AL(1, [$"if " v in.not cal(V)_v " then"$]),
    AL(2, [$"push"("preorder", v)$], com: [把 v 压入前序栈]),
    AL(2, [$cal(V)_v = cal(V)_v union {v}$], com: [把 v 加入已访问顶点集]),
    AL(2, [$"dfs_step"(v)$]),
    AL(1, [$"end if"$]),
    AL(0, [$"end for"$]),
    AL(0, [$"recursive function" ("dfs_step"(v))$]),
    AL(1, [$"for all " (v -> w) in cal(E) " do"$]),
    AL(2, [$"if " w in.not cal(V)_v " then"$]),
    AL(3, [$"push"("preorder", w)$], com: [把 w 压入前序栈]),
    AL(3, [$cal(V)_v = cal(V)_v union {w}$], com: [把 w 加入已访问顶点集]),
    AL(3, [$"dfs_step"(w)$], com: [递归搜索]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(1, [$"push"("postorder", v)$], com: [把 v 压入后序栈]),
    AL(0, [$"end recursive function"$]),
  ))

== 2.8　注释与参考文献

图论已成为众多学科中重要的数学工具，同时也是一门独立的数学学科。入门教材很多。例如，Wilson (1996) 的前四章提供了基础课程，包括图的定义与例子；研究生层次的教材 Bondy & Murty (2008) 则给出了图论的连贯导论。Cormen 等 (2009) 和 Skiena (2020) 等计算机科学专著中的图论导引同样很适合我们的需要。

许多介绍稀疏矩阵算法的论文都采用图的概念。重要贡献包括 Parter (1961)、Rose (1973)、Rose 等 (1976) 以及 Rose & Tarjan (1978)。一些重要思想最早出现在若干早期稀疏矩阵计算会议的论文集中，包括 Reid (1971)、Rose & Willoughby (1972)、Duff (1981) 和 Evans (1985)。20 世纪 60、70 年代的许多基础工作可见于 Tewarson (1973) 的著作，后来由 Pissanetzky (1984) 作了总结。George & Liu (1981)、Davis (2006) 和 Duff 等 (2017) 关于稀疏因子分解的通用教材提供了更多参考文献与例子；另见 Kepner & Gilbert (2011)。

数据结构与图搜索的讨论可见于 Aho 等 (1983) 和 Tarjan (1983)。深度优先搜索算法的系统分析见 Tarjan (1972)，但该搜索所基于的回溯技术更早已用于人工智能与组合优化。

#block(width: 100%, above: 1.2em, stroke: (top: 0.5pt + luma(170)), inset: (top: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 8.8pt, fill: luma(60))
  *开放获取*　本章依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）条款授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供许可证链接，并说明是否作了修改。本章中的图片或其他第三方材料均包含在本章的知识共享许可之内，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可之内，而您的预期用途又为法规所不允许或超出许可范围，则需另行取得版权持有人的许可。
]
