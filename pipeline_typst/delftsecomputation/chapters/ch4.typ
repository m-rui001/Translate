#import "@preview/cetz:0.5.3": canvas, draw
#import "../template.typ": *

#let venn1 = canvas({
  import draw: *
  circle((0, 0), radius: 1.7, fill: rgb("#eef6fb"), stroke: 0.9pt + black)
  content((-0.8, 1.1), text(size: 9pt)[$"17"$])
  content((0.85, 1.05), text(size: 9pt)[$pi$])
  content((0.0, 0.25), text(size: 8.5pt)[欧洲桅杆])
  content((-0.6, -0.55), text(size: 8.5pt)[纽约市])
  content((0.35, -1.18), text(size: 8pt)[威廉-亚历山大])
  content((0, 1.98), text(size: 11pt, weight: "bold")[$A$])
}, length: 1cm)
#let venn2 = canvas({
  import draw: *
  let r = 1.0
  let d = 1.1
  let c1 = (-d / 2, 0)
  let c2 = (d / 2, 0)
  // 两圆底色
  circle(c1, radius: r, fill: rgb("#eef6fb"), stroke: none)
  circle(c2, radius: r, fill: rgb("#fdf2ea"), stroke: none)
  // 交集透镜区域：左圆右弧 + 右圆左弧
  let theta = calc.acos(d / (2 * r))
  let arc1 = range(0, 33).map(i => {
    let a = -theta + 2 * theta * i / 32
    (c1.at(0) + r * calc.cos(a), c1.at(1) + r * calc.sin(a))
  })
  let arc2 = range(0, 33).map(i => {
    let a = 180deg - theta + 2 * theta * i / 32
    (c2.at(0) + r * calc.cos(a), c2.at(1) + r * calc.sin(a))
  })
  line(..arc1, ..arc2, close: true, fill: rgb("#c2d5e6"), stroke: none)
  // 重描两圆轮廓
  circle(c1, radius: r, fill: none, stroke: 0.9pt + black)
  circle(c2, radius: r, fill: none, stroke: 0.9pt + black)
  content((-1.15, 1.2), text(size: 10pt)[$S$])
  content((1.15, 1.2), text(size: 10pt)[$T$])
  // 从标签引向交集区域
  line((0, -1.12), (0, -0.82), stroke: 0.6pt + black, mark: (end: "stealth", scale: 0.35, fill: black))
  content((0, -1.3), text(size: 7.5pt)[$S inter T$])
}, length: 1cm)
#let funcgraph = canvas({
  import draw: *
  let ox = 0; let oy = 0
  line((0, 0), (4.6, 0), stroke: 0.6pt + black)
  line((0, 0), (0, 2.6), stroke: 0.6pt + black)
  for i in range(1, 5) { line((i, 0), (i, 0.06), stroke: 0.5pt + black) }
  for i in range(1, 3) { line((0, i), (0.06, i), stroke: 0.5pt + black) }
  let pts = ((-2, 4), (-1.6, 2.56), (-1.2, 1.44), (-0.8, 0.64), (-0.4, 0.16), (0, 0), (0.4, 0.16), (0.8, 0.64), (1.2, 1.44), (1.6, 2.56), (2, 4))
  for (x, y) in pts {
    circle((2.2 + x * 0.85, 0.35 + y * 0.42), radius: 0.035, fill: black)
  }
  content((2.2, -0.28), text(size: 7.5pt)[(a) $f(n)=n^2$])
}, length: 1cm)
#let mapgraph = canvas({
  import draw: *
  circle((-1.6, 1.3), radius: 0.2, stroke: 0.8pt + black); content((-1.6, 1.3), text(size: 8pt)[a])
  circle((-1.6, 0.6), radius: 0.2, stroke: 0.8pt + black); content((-1.6, 0.6), text(size: 8pt)[b])
  circle((-1.6, -0.1), radius: 0.2, stroke: 0.8pt + black); content((-1.6, -0.1), text(size: 8pt)[c])
  circle((1.6, 1.3), radius: 0.2, stroke: 0.8pt + black); content((1.6, 1.3), text(size: 8pt)[1])
  circle((1.6, 0.6), radius: 0.2, stroke: 0.8pt + black); content((1.6, 0.6), text(size: 8pt)[2])
  circle((1.6, -0.1), radius: 0.2, stroke: 0.8pt + black); content((1.6, -0.1), text(size: 8pt)[3])
  line((-1.4, 1.3), (1.4, 0.6), stroke: 0.7pt + black)
  line((-1.4, 0.6), (1.4, -0.1), stroke: 0.7pt + black)
  line((-1.4, -0.1), (1.4, 1.3), stroke: 0.7pt + black)
  content((0, -0.85), text(size: 7.5pt)[(b) $g: A -> B$])
}, length: 1cm)
#let graphG1 = canvas({
  import draw: *
  line((0.22, 0), (1.78, 0), stroke: 0.75pt + black)
  line((0.18, 0.13), (0.82, 0.62), stroke: 0.75pt + black)
  line((-0.78, 0.8), (0.78, 0.8), stroke: 0.75pt + black)
  line((0.82, 0.57), (1.82, 0.13), stroke: 0.75pt + black)
  circle((0, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((0, 0), text(size: 8pt)[s])
  circle((-1, 0.7), radius: 0.24, fill: white, stroke: 0.8pt + black); content((-1, 0.7), text(size: 8pt)[a])
  circle((1, 0.7), radius: 0.24, fill: white, stroke: 0.8pt + black); content((1, 0.7), text(size: 8pt)[b])
  circle((2, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((2, 0), text(size: 8pt)[t])
}, length: 1cm)
#let graphG2 = canvas({
  import draw: *
  line((0.22, 0), (1.78, 0), stroke: (paint: black, thickness: 0.75pt), mark: (end: "stealth"))
  line((0.18, 0.13), (0.82, 0.62), stroke: (paint: black, thickness: 0.75pt), mark: (end: "stealth"))
  line((-0.78, 0.8), (0.78, 0.8), stroke: (paint: black, thickness: 0.75pt), mark: (end: "stealth"))
  line((1.18, 0.62), (1.82, 0.13), stroke: (paint: black, thickness: 0.75pt), mark: (end: "stealth"))
  circle((0, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((0, 0), text(size: 8pt)[s])
  circle((-1, 0.7), radius: 0.24, fill: white, stroke: 0.8pt + black); content((-1, 0.7), text(size: 8pt)[a])
  circle((1, 0.7), radius: 0.24, fill: white, stroke: 0.8pt + black); content((1, 0.7), text(size: 8pt)[b])
  circle((2, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((2, 0), text(size: 8pt)[t])
}, length: 1cm)
#let weightedGraph = canvas({
  import draw: *
  line((0.22, 0), (1.78, 0), stroke: 0.75pt + black)
  line((0.18, 0.13), (0.82, 0.62), stroke: 0.75pt + black)
  line((-0.78, 0.8), (0.78, 0.8), stroke: 0.75pt + black)
  line((1.18, 0.62), (1.82, 0.13), stroke: 0.75pt + black)
  circle((0, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((0, 0), text(size: 8pt)[s])
  circle((-1, 0.8), radius: 0.24, fill: white, stroke: 0.8pt + black); content((-1, 0.8), text(size: 8pt)[a])
  circle((1, 0.8), radius: 0.24, fill: white, stroke: 0.8pt + black); content((1, 0.8), text(size: 8pt)[b])
  circle((2, 0), radius: 0.24, fill: white, stroke: 0.8pt + black); content((2, 0), text(size: 8pt)[t])
  content((1.0, 0.25), text(size: 7.5pt)[10])
  content((0.35, 0.6), text(size: 7.5pt)[3])
  content((0, 1.08), text(size: 7.5pt)[7])
  content((1.65, 0.6), text(size: 7.5pt)[5])
}, length: 1cm)

// 第 4 章　集合、函数与关系
#heading(level: 1, outlined: true, bookmarked: true)[第 4 章　集合、函数与关系]

我们通过把事物分类来应对世界的复杂性。类别建立在类别之上，是思想的主体与实质。在数学这个抽象而严格的世界中，类别用集合建模。集合就是元素的汇集。与逻辑一样，集合构成数学的“基础”。本章研究集合及集合之间的关系，并证明关于集合的定理。

#heading(level: 2, outlined: true, bookmarked: true)[4.1　基本概念]

集合是元素的汇集，完全由它所含元素决定。元素可以是任何东西，包括另一个集合。这是对“集合”一词的直观描述：把一堆实体视为一个整体，就得到一个集合。数学上，集合真正由可对其施行的运算定义；这些运算为现实世界中对象集合上的操作建模，是集合论这一数学分支的主题。

#figc("4.1", venn1, [一个示例集合的文氏图。], width: 68%)

最基本的集合运算是由给定具体实体列表形成集合：把实体列表放在花括号内，用逗号分隔。例如 ${17, pi, "New York City", "King Willem-Alexander", "Euromast"}$ 是含这些实体的集合。图 4.1 是该集合的抽象描绘。

我们假设集合完全由所含元素决定，因此集合是良定义的。当然，尚未说明“实体”是什么。像“New York City”这样确定的东西应算，但数学通常使用明显的数学实体，如整数 17 或实数 $pi$；也用字母 $a,b$ 等指代实体。例如“设 $A={a,b,c}$”意为 $a,b,c$ 是特定但未指定的实体。

#aside(kind: "注意", color: accent2, [
  集合由所含元素决定，与列出顺序无关：${a,b,c,d}$ 与 ${b,c,a,d}$ 是同一集合。集合中每个元素只含一份，即使记号中重复列出：${a,b,a,a,b,c,a}={a,b,c}$。记号 ${a,b,c}$ 中的 $a,b,c$ 未必是三个不同实体；若重要，应明确说明“其中 $a,b,c$ 互不相同”。
])

#heading(level: 3, outlined: true, bookmarked: true)[4.1.1　集合的元素]

符号 $in$ 表示“是……的元素”。若 $a$ 是实体、$A$ 是集合，则 $a in A$ 为真当且仅当 $a$ 是 $A$ 的元素。$a$ 不是 $A$ 的元素记作 $a in.not A$，等价于 $not (a in A)$。约定集合用大写字母（如 $A$）、元素用小写字母（如 $a$）。

集合可以为空，即不含任何元素。由于集合由元素完全决定，空集只有一个，记作 $emptyset$，也可写作 ${ }$。对任意 $a$，$a in emptyset$ 为假。

若集合 $A$ 与 $B$ 含完全相同的元素，则 $A=B$。用谓词逻辑记号，可写为 $A=B$ 当且仅当 $forall x (x in A <-> x in B)$。

若 $A$ 的每个元素都是 $B$ 的元素，则称 $A$ 是 $B$ 的子集，记作 $A subset.eq B$；即 $A subset.eq B$ 当且仅当 $forall x (x in A -> x in B)$。注意 $emptyset$ 是任何集合 $B$ 的子集。

若 $A=B$，自动有 $A subset.eq B$ 且 $B subset.eq A$；反之，若 $A subset.eq B$ 且 $B subset.eq A$，则 $A=B$。因为对任意 $x$，$(x in A <-> x in B)$ 逻辑等价于 $(x in A -> x in B) and (x in B -> x in A)$。

#thm("4.1", [设 $A,B$ 是集合，则 $A=B$ 当且仅当 $A subset.eq B$ 且 $B subset.eq A$。])

若要证两集合相等，可分两步：先证 $A$ 的每个元素都在 $B$ 中，再证 $B$ 的每个元素都在 $A$ 中。

若 $A subset.eq B$ 但 $A != B$，称 $A$ 是 $B$ 的真子集，记作 $A subset.neq B$。$A subset.neq B$ 当且仅当 $A subset.eq B and A != B$。有时用 $A supset.eq B$ 等价于 $B subset.eq A$，用 $A supset.neq B$ 等价于 $B subset.neq A$。其他书也用 $subset$ 表示真子集。$A subset.eq.not B$ 表示 $A$ 不是 $B$ 的子集；手写时注意与真子集记号区分。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.2　集合构造记号]

集合可含无穷多个元素，此时无法列出所有元素（外延定义）。有时用省略号“……”表示无穷延续的列表，如自然数集 $NN={0,1,2,3,dots}$。但这种非形式记号不够严格，仅在含义明确时使用；“素数集是 ${2,3,5,7,11,13,dots}$”尚可，而“${17,42,105,dots}$”毫无意义。需要除列举外的另一种方式，这由谓词提供。

若 $P(x)$ 是谓词，可形成含所有满足 $P(a)$ 为真的论域内实体 $a$ 的集合，记作 ${x | P(x)}$，称为内涵定义。变元名 $x$ 任意，也可写作 ${z | P(z)}$ 等。$\{x | P(x)\}$ 读作“满足 $P(x)$ 的 $x$ 的集合”，称为集合构造记号。例如若 $E(x)$ 表示“$x$ 是偶数”，论域为 $NN$，则 ${x | E(x)}={0,2,4,6,8,dots}$。

#aside(kind: "注意", color: accent2, [
  为使 ${x | P(x)}$ 有效，必须假设 $P$ 的论域本身是一个集合。这一点与后文的罗素悖论有关。
])

常在记号中明确论域，例如 ${x in NN | E(x)}$ 读作“$NN$ 中满足 $E(x)$ 的所有 $x$ 的集合”。一般地，若 $X$ 是集合、$P$ 是论域包含 $X$ 所有元素的谓词，则 ${x in X | P(x)}$ 是由 $X$ 中所有满足 $P(a)$ 的实体 $a$ 组成的集合，也可写作 ${x | x in X and P(x)}$。用此可严格定义素数集：
${n in NN | (n>1) and forall x forall y ((x in NN and y in NN and n=x y) -> (x=n or y=n))}$。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.3　集合的运算]

最基本运算为并集与交集。$A$ 与 $B$ 的并集是含 $A$ 所有元素及 $B$ 所有元素的集合，记作 $A union B$：
$A union B = {x | x in A or x in B}$。
交集是含同时属于 $A$ 与 $B$ 的实体的集合，记作 $A inter B$：
$A inter B = {x | x in A and x in B}$。
注意逻辑“或”符号 $or$ 类似并集符号 $union$，逻辑“与”符号 $and$ 类似交集符号 $inter$。

集合差 $A without B$（也写作 $A-B$）是含属于 $A$ 但不属于 $B$ 的实体的集合：
$A without B = {x | x in A and x in.not B}$。并、交满足交换律：$A union B=B union A$，$A inter B=B inter A$；集合差一般不交换。

例如 $A={a,b,c}$、$B={b,d}$、$C={d,e,f}$，则
$A union B={a,b,c,d}$，$A inter B={b}$，$A without B={a,c}$，
$A union C={a,b,c,d,e,f}$，$A inter C=emptyset$，$A without C={a,b,c}$。
若两集合无公共元素，即 $A inter B=emptyset$，则称它们不相交。

集合运算也可用于谓词定义的集合。例如 $L(x)$ 为“$x$ 幸运”，$W(x)$ 为“$x$ 明智”，论域为所有人，$X={x | L(x)}$、$Y={x | W(x)}$，则
$X union Y={x | L(x) or W(x)}$（幸运或明智的人），
$X inter Y={x | L(x) and W(x)}$（既幸运又明智的人），
$X without Y={x | L(x) and not W(x)}$（幸运但不明智的人），
$Y without X={x | W(x) and not L(x)}$（明智但不幸运的人）。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.4　可视化集合]

文氏图显示有限个不同集合之间的所有可能逻辑关系：元素是平面上的点，集合是闭合曲线内的区域。通常用重叠的圆表示集合，圆内点属于该集合，圆外点不属于。图 4.3 用两集合区域的重叠表示交集 $S inter T$。文氏图有助于直观理解，但本身不提供集合论定理的证明。

#figc("4.3", venn2, [两个集合之交的文氏图。], width: 52%)

#heading(level: 3, outlined: true, bookmarked: true)[4.1.5　集合的集合]

集合可以以其他集合为元素。例如 ${a,{b}}$ 含两个元素：实体 $a$ 与集合 ${b}$。因此 ${b} in {a,{b}}$；若 $a != b$，则 ${b} subset.eq {a,{b}}$ 为假，因为 ${b} subset.eq {a,{b}}$ 等价于 $b in {a,{b}}$，而 $b$ 不是其成员。对实体 $a$，有 ${a} subset.eq {a,{b}}$；对集合 ${b}$，有 ${{b}} subset.eq {a,{b}}$。

给定集合 $A$，可构造含 $A$ 所有子集的集合，称为 $A$ 的幂集，记作 $P(A)$：
$P(A) = {X | X subset.eq A}$。
例如 $A={a,b}$ 时，$A$ 的子集为 $emptyset,{a},{b},{a,b}$，故 $P(A)={emptyset,{a},{b},{a,b}}$，有四个元素。由于空集是任何集合的子集，空集是任何集合幂集的元素：$emptyset subset.eq A$ 且 $emptyset in P(A)$。$P(emptyset)={emptyset}$；集合 ${emptyset}$ 不是空集，它含一个元素 $emptyset$。

#aside(kind: "人物", color: rgb("#5b3a8c"), img: "russell.png", img-w: 28mm)[
  伯特兰·罗素（1872–1970）是二十世纪英国思想界的重要人物，哲学家、数学家、历史学家、社会批评家和政治活动家，诺贝尔奖得主。他与怀特海合写《数学原理》，试图为数学建立逻辑基础。他的工作对计算机科学影响深远，包括逻辑、集合论以及类型系统的开端。
]

我们提到 ${x | P(x)}$ 仅在 $P$ 的论域是集合时有效。这与罗素悖论有关：所有集合组成的集合在逻辑上不可能存在。用反证法可证。

#thm("4.2", [不存在所有集合组成的集合。])
#proof[
  假设所有集合组成的集合存在，记作 $V$。定义 $R={X in V | X in.not X}$，即 $R$ 是所有不属于自身的集合组成的集合。必有 $R in R$ 或 $R in.not R$。若 $R in R$，则 $R$ 满足属于 $R$ 的条件，即 $R in.not R$，矛盾。若 $R in.not R$，则 $R$ 不满足属于 $R$ 的条件，即“$R in.not R$”为假，故 $R in R$，矛盾。两种情形都矛盾，故 $R$ 不存在；而 $R$ 的存在由 $V$ 的存在推出，所以 $V$ 也不存在。
]

避免罗素悖论须限制新集合的构造：不能仅凭思考就强制所有集合的集合存在；只有 $P$ 的论域是集合时，才能形成 ${x | P(x)}$。谓词可形成既有集合的子集 ${x in X | Q(x)}$，但不能凭空形成全新集合。

记号 ${x in A | P(x)}$ 等价于把 $P$ 的论域限制到 $A$。类似地对量词有 $(forall x in A)(P(x))$ 与 $(exists x in A)(P(x))$：前者为真当且仅当对 $A$ 中每个 $a$ 有 $P(a)$ 为真；后者为真当且仅当存在 $A$ 中某元素 $a$ 使 $P(a)$ 为真。这些记号仅在 $A$ 包含于 $P$ 的论域时有效。无歧义时可省略括号，如 $forall x in A P(x)$。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.6　有序汇集：元组]

若 $a,b$ 是实体，则 $(a,b)$ 表示含 $a,b$ 的有序对。有序对 $(a,b)$ 不同于集合 ${a,b}$，因为集合无序：${a,b}={b,a}$，但若 $a != b$ 则 $(a,b)!=(b,a)$。两个有序对 $(a,b)$ 与 $(c,d)$ 相等当且仅当 $a=c$ 且 $b=d$。$a,b$ 称为有序对的坐标，$a$ 是第一坐标，$b$ 是第二坐标。

可推广到三个元素的有序三元组 $(a,b,c)$，四个或更多坐标类似。这类有序汇集的一般术语是元组，更具体称有序 $n$ 元组；例如 $(a,b,c,d,e)$ 是五元组。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.7　笛卡尔积]

若 $A,B$ 是集合，可形成 $A times B = {(a,b) | a in A and b in B}$，称为笛卡尔积。它包含第一坐标属于 $A$、第二坐标属于 $B$ 的所有有序对。例如 $X={c,d}$、$Y={1,2,3}$，则 $X times Y={(c,1),(c,2),(c,3),(d,1),(d,2),(d,3)}$。可推广到多个集合，如 $A times B times C$ 含所有 $(a,b,c)$，其中 $a in A,b in B,c in C$。

#heading(level: 3, outlined: true, bookmarked: true)[4.1.8　重访数学归纳法]

现在给出数学归纳法两种形式的证明，需用集合记号。归纳原理之所以成立，是因为它来自定义自然数的基本公理之一：任何非空自然数集都有最小元素。

#thm("4.3", [
  设 $P$ 是一元谓词，其论域包含自然数。若 $P(0) and (forall k in NN (P(k) -> P(k+1)))$，则 $forall n in NN, P(n)$。
])
#proof[
  假设 $P(0)$ 与 $forall k in NN (P(k)->P(k+1))$ 为真，但 $forall n in NN, P(n)$ 为假。令 $X={n in NN | not P(n)}$。由于 $forall n, P(n)$ 为假，$exists n in NN, not P(n)$ 为真，故 $X$ 非空。令 $x$ 为 $X$ 的最小元素，即最小使 $P(x)$ 为假的自然数。因 $P(0)$ 真，$x != 0$。令 $y=x-1$，则 $y$ 是自然数且 $y<x$，由 $x$ 的最小性知 $P(y)$ 真。又 $forall k (P(k)->P(k+1))$ 真，取 $k=y$ 得 $P(y)->P(y+1)$。由 $P(y)$ 与 $P(y)->P(y+1)$ 得 $P(y+1)$，即 $P(x)$ 真，与 $P(x)$ 假矛盾。
]

#thm("4.4", [
  设 $P$ 是一元谓词，其论域包含自然数。若 $P(0)$ 为真，且对每个 $k>=0$，$(P(0) and dots and P(k)) -> P(k+1)$ 为真，则 $forall n in NN, P(n)$。
])
#proof[
  设 $P$ 满足假设且 $forall n in NN, P(n)$ 为假。令 $X={n in NN | not P(n)}$，则 $X$ 非空，有最小元 $x$。因 $P(0)$ 真，$x != 0$，故 $x>0$。由 $x$ 最小性，$P(0),dots,P(x-1)$ 都真。结合 $(P(0) and dots and P(x-1))->P(x)$ 得 $P(x)$ 真，与 $P(x)$ 假矛盾。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.1.9　结构归纳法]

将归纳推广到递归定义的结构（公式、列表、树或递归定义的集合）上，称为结构归纳法。证明时需证命题对所有“最小”结构成立，并证若对结构 $S$ 的直接子结构成立，则对 $S$ 也成立。

例如自然数集 $NN$ 的递归定义：
#bullets((
  [基础：$0 in NN$。],
  [后继：$x in NN -> x+1 in NN$。],
  [排他性：除上述规则外，$NN$ 中没有其他元素。],
))
与数学归纳法比较：基础步证 $P(0)$；归纳步证 $forall k in NN (P(k)->P(k+1))$；结论 $forall n in NN P(n)$。

命题逻辑所有合法公式的集合 $"PROP"$ 可递归定义：
#bullets((
  [原子：对所有 $i in NN$，$p_i in "PROP"$。],
  [否定：$x in "PROP" -> not x in "PROP"$。],
  [二元联结词：$x,y in "PROP" -> (x * y) in "PROP"$，其中 $* in {and,or,->,<->}$。],
  [排他性："PROP" 中没有其他东西。],
))
用结构归纳可证 $"PROP"$ 中每个公式左右括号数相等。

#proof[
  令 $l(phi)$ 与 $r(phi)$ 分别表示公式 $phi$ 中左右括号数，$P(phi)$ 表示 $l(phi)=r(phi)$。基础步（原子）：$l(p_i)=0=r(p_i)$。归纳步：假设 $P(x)$ 与 $P(y)$ 成立。对 $not x$，$l(not x)=l(x)=r(x)=r(not x)$。对 $(x * y)$，
  $l((x*y)) = 1+l(x)+l(y) = 1+r(x)+r(y) = r((x*y))$。
  因此由结构归纳原理，对所有 $phi in "PROP"$，$P(phi)$ 成立。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.1.10　重访树]

第 3.8 节非形式地定义了树。利用元组与递归集合，可形式定义树集合 $"TREE"$：
#bullets((
  [空树：$emptyset in "TREE"$。],
  [叶节点：若 $x in D$，则 $(x,emptyset) in "TREE"$。],
  [内部节点：若 $x in D$ 且对所有 $1<=i<=k$ 有 $T_i in "TREE"$，则 $(x,(T_1,dots,T_k)) in "TREE"$。],
  [排他性："TREE" 中没有其他东西。],
))
其中 $D$ 为允许值域；对第 3.8.2 节的表达式树，可取 $D=RR union {+,-,\/,*}$。例 $(8+3)*(10\/5)$ 形式表示为
$(*, ((+, ((8,emptyset),(3,emptyset))), (\/, ((10,emptyset),(5,emptyset)))))$。
也可把叶节点 8 写成 $(8,(emptyset))$，但这时表示 8 是内部节点，其唯一子节点是无值的空树，视觉上不同。二叉树的常见定义也可改为：
#bullets((
  [叶：$emptyset in "BTREE"$。],
  [内部：（$x,(T_1,T_2)) in "BTREE"$ 若 $x in D and T_1,T_2 in "BTREE"$。],
  [排他性。],
))
此时二叉树叶没有值；这是计算机科学中权衡的一个例子。对二叉树，可证明叶节点数 $n_L <= 2^h$，其中 $h$ 为高度。用结构归纳：
#proof[
  空树：$n_L=0<=2^0=1$。叶节点：高度 0，$n_L=1<=2^0=1$。内部节点：设左右子树分别为 $T_1,T_2$，叶数 $n_(L 1),n_(L 2)$，高度 $h_1,h_2$，归纳假设 $n_(L 1)<=2^(h_1)$、$n_(L 2)<=2^(h_2)$。则 $T$ 的叶数 $n_L=n_(L 1)+n_(L 2)$，高度 $h=max(h_1,h_2)+1$。若 $h_1>h_2$，则 $n_L<2 dot 2^(h_1)=2^(h_1+1)$；若 $h_1=h_2$，则 $n_L<=2 dot 2^(h_1)=2^(h_1+1)$；$h_1<h_2$ 类似。故 $n_L<=2^h$。
]

#exhead()
#exercises[
  #prob("†1.", [若不作 $a,b,c$ 互异的假设，则 ${a,b,c}$ 可能含 1、2 或 3 个元素。集合 ${a,b,{a},{a,c},{a,b,c}}$ 可能含多少个不同元素？说明理由。])
  #prob("†2.", [对下列每对集合计算 $A union B$、$A inter B$、$A without B$：
    #alist((
      [$A={a,b,c}, B=emptyset$],
      [$A={1,2,3,4,5}, B={2,4,6,8,10}$],
      [$A={a,b}, B={a,b,c,d}$],
      [$A={a,b,{a,b}}, B={{a},{a,b}}$],
    ))
  ])
  #prob("†3.", [为上一题计算的每个集合画文氏图。])
  #prob("†4.", [设 $X={n in NN | n>=5}$，$Y={n in NN | n<=10}$，$Z={n in NN | n "是偶数"}$。求：
    #alist((
      [$X inter Y$], [$X union Y$], [$X without Y$], [$NN without Z$],
      [$X inter Z$], [$Y inter Z$], [$Y union Z$], [$Z without NN$],
    ))
  ])
  #prob("†5.", [求 $P({1,2,3})$。（提示：有八个元素。）])
  #prob("†6.", [设 $a != b$，$A={a,{b},{a,b}}$，$B={a,b,{a,{b}}}$。判断：
    #alist((
      [$b in A$], [${a,b} subset.eq A$], [${a,b} subset.eq B$], [${a,b} in B$],
      [${a,{b}} in A$], [${a,{b}} in B$],
    ))
  ])
  #prob("†7.", [求 $P(P(emptyset))$ 与 $P(P({a,b}))$。（提示：后者有十六个元素。）])
  #prob("†8.", [句子“她喜欢又小又可爱又乖巧的狗”中她喜欢的是集合的交还是并？句子“她喜欢小狗、可爱的狗和乖巧的狗”呢？])
  #prob("†9.", [对任意集合 $A$，$A union A$、$A inter A$、$A without A$ 分别是什么？为什么？])
  #prob("†10.", [若 $A subset.eq B$，$A union B$、$A inter B$、$A without B$ 分别是什么？为什么？])
  #prob("†11.", [证明 $C subset.eq A inter B$ 当且仅当 $(C subset.eq A) and (C subset.eq B)$。])
  #prob("†12.", [证明若 $A subset.eq B$ 且 $B subset.eq C$，则 $A subset.eq C$。])
  #prob("†13.", [若 $A subset.eq B$，是否必有 $P(A) subset.eq P(B)$？为什么？])
  #prob("†14.", [设 $M$ 为自然数，$P(M)$ 为真，且对所有 $k>=M$ 有 $P(k)->P(k+1)$。证明对所有 $n>=M$，$P(n)$ 为真。])
  #prob("†15.", [证明对每个公式 $phi in "PROP"$，命题变元个数至多比联结词个数多 1。])
  #prob("16.", [三元树是每个节点至多有三个子节点的树。给出三元树的形式定义，并证明关于三元树节点数的定理。])
]

// ==================== 4.2 集合的布尔代数 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.2　集合的布尔代数]

集合论与逻辑密切相关：交与并可用逻辑“与”“或”定义，${x | P(x)}$ 可用谓词指定集合。因此许多逻辑规则在集合论中有类似物。

例如并、交满足交换律可借逻辑验证：
$x in A union B <-> x in A or x in B <-> x in B or x in A <-> x in B union A$。
类似地由 $and$ 的交换律得交的交换律，并、交也满足结合律。

命题逻辑的分配律引出集合论的两条分配律：
$A union (B inter C)=(A union B) inter (A union C)$，
$A inter (B union C)=(A inter B) union (A inter C)$。
第一条的验证：
$x in A union (B inter C) <-> (x in A) or ((x in B) and (x in C)) <-> ((x in A) or (x in B)) and ((x in A) or (x in C)) <-> (x in A union B) and (x in A union C) <-> x in (A union B) inter (A union C)$。
第二条类似。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.1　集合的补]

与 $not$ 类似的集合运算需要给定全集 $U$：讨论只限于某个固定集合 $U$ 的子集。对 $A subset.eq U$，定义补集
$overline(A) = {x in U | x in.not A}$。
通常简称为 $A$ 的补集，但须记住背后有全集 $U$。其他书也用 $A^c$。

由补集可得与逻辑否定类似的规律。例如 $A inter overline(A) = emptyset$：
$A inter overline(A) = {x in U | (x in A) and (x in overline(A))} = {x in U | (x in A) and (x in.not A)} = {x in U | (x in A) and not (x in A)} = emptyset$。
类似可证 $A union overline(A)=U$、$overline(overline(A))=A$。

最重要的补集律是集合的德摩根律：
$overline(A union B)=overline(A) inter overline(B)$，
$overline(A inter B)=overline(A) union overline(B)$。
例如
$overline(A union B) = {x in U | x in.not (A union B)} = {x in U | not (x in A or x in B)} = {x in U | (not (x in A)) and (not (x in B))} = {x in U | (x in.not A) and (x in.not B)} = overline(A) inter overline(B)$。

#figc("4.4", table(
  columns: (auto, 1fr),
  align: (left + horizon, left + horizon),
  inset: (x: 5pt, y: 2.4pt),
  stroke: none,
  table.hline(stroke: 0.9pt),
  [双重补], [$overline(overline(A))=A$],
  table.hline(stroke: 0.35pt + luma(195)),
  [其他律], [$A union overline(A)=U$，$A inter overline(A)=emptyset$，$emptyset union A=A$，$emptyset inter A=emptyset$],
  table.hline(stroke: 0.35pt + luma(195)),
  [幂等律], [$A inter A=A$，$A union A=A$],
  table.hline(stroke: 0.35pt + luma(195)),
  [交换律], [$A inter B=B inter A$，$A union B=B union A$],
  table.hline(stroke: 0.35pt + luma(195)),
  [结合律], [$A inter (B inter C)=(A inter B) inter C$，$A union (B union C)=(A union B) union C$],
  table.hline(stroke: 0.35pt + luma(195)),
  [分配律], [$A inter (B union C)=(A inter B) union (A inter C)$，$A union (B inter C)=(A union B) inter (A union C)$],
  table.hline(stroke: 0.35pt + luma(195)),
  [德摩根律], [$overline(A inter B)=overline(A) union overline(B)$，$overline(A union B)=overline(A) inter overline(B)$],
  table.hline(stroke: 0.9pt),
), [集合的布尔代数的一些定律。$A,B,C$ 是集合；涉及补集的定律假设它们是某全集 $U$ 的子集。], width: 96%)

德摩根律可推广到任意有限多个集合：
#thm("4.5", [对任意整数 $n>=2$ 与任意集合 $X_1,dots,X_n$，
  $overline(X_1 union X_2 union dots union X_n)=overline(X_1) inter overline(X_2) inter dots inter overline(X_n)$。])
#proof[
  对 $n$ 归纳。基础步 $n=2$ 即两集合的德摩根律。归纳步：设对 $k$ 成立，则
  $overline(X_1 union dots union X_(k+1)) = overline((X_1 union dots union X_k) union X_(k+1)) = overline(X_1 union dots union X_k) inter overline(X_(k+1)) = overline(X_1) inter dots inter overline(X_k) inter overline(X_(k+1))$。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.2.2　逻辑与集合论的联系]

集合代数与逻辑代数都是布尔代数。布尔在 1854 年的书中并未清楚区分谓词与使该谓词为真的对象集合。若只考虑全集 $U$ 的子集，命题逻辑的基本符号和运算与集合论中的符号和运算有直接对应：

#figc("4.5", table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  stroke: (x, y) => (bottom: 0.35pt + luma(190)),
  table.header([逻辑], [集合论]),
  [$T$], [$U$],
  [$F$], [$emptyset$],
  [$p and q$], [$A inter B$],
  [$p or q$], [$A union B$],
  [$not p$], [$overline(A)$],
  [$p -> q$], [$overline(A) union B$],
  [$p <-> q$], [$overline(A inter B) union (A inter overline(B))$],
  [$p xor q$], [$(A without B) union (B without A)$],
), [集合运算与命题运算的对应。], width: 82%)

任何涉及命题变元和 $T,F,and,or,not$ 的有效逻辑公式或计算，都可通过把命题替换为 $U$ 的子集、把逻辑符号替换为 $U,emptyset,inter,union$ 与补集，转化为集合论中的有效公式。集合运算的优先级规则也承自命题逻辑：无括号时交优先于并；同类型运算从左到右计算；补集由于记在操作数上方，不会歧义。

例如对任意集合 $X,Y$：
$(X union Y) inter (Y union X) = (X union Y) inter (overline(overline(X union Y)))$，经交换律、幂等律化简为 $X union Y$。
对补集表达式，通常认为补集只作用于单个集合更简单。例如
$overline(overline(A) inter overline(B)) union A = overline(overline(overline(A) inter overline(B))) inter A = (overline(A) inter overline(B)) inter A = A inter (A inter B)$，再用结合律与幂等律化简为 $overline(A inter B)$。

再看 $A inter (A union B)$ 与 $p and (p or q)$：对任意 $x$，$x in A inter (A union B) <-> (x in A) and ((x in A) or (x in B))$。$p and (p or q) equiv p$ 可由真值表验证，故 $A inter (A union B)=A$。

#exhead()
#exercises[
  #prob("†1.", [用逻辑定律验证并、交的结合律。])
  #prob("†2.", [证明对任意集合 $A,B$，$A subset.eq A union B$ 且 $A inter B subset.eq A$。])
  #prob("†3.", [定义对称差 $A triangle B={x | (x in A) xor (x in B)}$。证明 $A triangle B=(A without B) union (B without A)$。])
  #prob("†4.", [取三个非空集合 $A,B,C$，画 $A triangle B triangle C$ 的文氏图。])
  #prob("†5.", [验证 $overline(overline(A))=A$ 且 $A union overline(A)=U$。])
  #prob("†6.", [验证第二条德摩根律 $overline(A inter B)=overline(A) union overline(B)$，并说明每步理由。])
  #prob("†7.", [证明：
    #alist((
      [三条复合命题 $p->q$、$(p and q)<->p$、$(p or q)<->q$ 逻辑等价；],
      [对任意集合 $A,B$，三条陈述 $A subset.eq B$、$A inter B=A$、$A union B=B$ 等价。],
    ))
  ])
  #prob("†8.", [证明 $overline(A)=U without A$；并把德摩根律写成 $U without (A union B)=(U without A) inter (U without B)$、$U without (A inter B)=(U without A) union (U without B)$。证明对任意 $C$ 也有 $C without (A union B)=(C without A) inter (C without B)$ 与 $C without (A inter B)=(C without A) union (C without B)$。])
  #prob("†9.", [证明 $A union (A inter B)=A$。])
  #prob("†10.", [化简下列表达式，并说明每步所用集合论规则：
    #alist((
      [$X union (Y union X)$], [$(X inter Y) inter X$], [$(X union Y) inter Y$], [$(X union Y) union (X inter Y)$],
    ))
  ])
  #prob("†11.", [化简下列表达式，使补集只作用于单个集合：
    #alist((
      [$overline(A union B union C)$], [$overline(A union (B inter C))$], [$overline(A) union B$],
      [$overline(B inter C)$], [$overline(A inter B inter C)$], [$overline(A) inter overline(A union B)$],
    ))
  ])
  #prob("†12.", [用归纳法证明广义德摩根律 $overline(X_1 inter dots inter X_n)=overline(X_1) union dots union overline(X_n)$。])
  #prob("†13.", [陈述并证明集合论的广义分配律。])
]

// ==================== 4.3 应用：图 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.3　应用：图]

从树这一数据结构推广，可得到图。许多问题可建模为图：从导航系统的最短路径到体育赛程安排。可把图想成树，只是“兄弟”节点之间乃至更多节点之间也可有边。

#heading(level: 3, outlined: true, bookmarked: true)[4.3.1　图的术语]

图是二元组 $G=(V,E)$。第一坐标 $V$ 是顶点（也称节点）集合；第二坐标 $E$ 是边集合，每条边表示两个顶点之间的连接。由边相连的两个顶点称为邻居。图示中常把顶点画成圆、边画成线。例如图 $G_1$：

#figplain(grid(columns: (1fr,), row-gutter: 0.2em, align(center, graphG1)), width: 55%)

更形式地写为
$G_1=({s,a,b,t}, {{s,t},{s,b},{a,b},{b,t}})$。
这是无向图：边没有方向，故边是集合，$E subset.eq {{v_1,v_2} | v_1 != v_2 and v_1,v_2 in V}$。相反，有向图的边有起点和终点。例如图 $G_2$：

#figplain(grid(columns: (1fr,), row-gutter: 0.2em, align(center, graphG2)), width: 55%)

形式为 $G_2=({s,a,b,t},{(s,t),(s,b),(a,b),(b,t)})$，有向图满足 $E subset.eq V times V$。路径是若干边的序列，例如 $pi=((s,b),(b,t))$ 是 $G_2$ 中从 $s$ 到 $t$ 的路径。

#heading(level: 3, outlined: true, bookmarked: true)[4.3.2　图的应用：任务排序]

学习“推理与逻辑”时有许多任务：读章节、做习题、作业、考试。可用图组织任务：把任务作为顶点，把先后约束（如“先读书看视频，再做作业”）作为有序对/边，得到图。若任务可行，图是有向无环图（DAG）：若有环，任务永远无法完成。

要找完成顺序，可求拓扑排序：把顶点编号 $v_1,dots,v_(|V|)$，使对每条边 $(v_x,v_y) in E$ 有 $x<y$。例如 $G_2$ 的 $a,s,b,t$ 是一种拓扑排序。求法：
#nlist((
  [选一个没有入边的顶点；],
  [把它加入拓扑序，并从图中删除它及其出边；],
  [只要还有顶点，回到第 1 步。],
))
习题中将用反证法证明 DAG 总有无入边的顶点。

#exhead()
#exercises[
  #prob("1.", [画一个有 10 个顶点的无向图，使其最长路径有 6 条边。])
  #prob("2.", [画一个有 8 个顶点、13 条边的有向无环图。])
  #prob("3.", [为上一题的 DAG 给出一个拓扑排序。])
  #prob("4.", [证明“每个 DAG 至少有一个无入边的顶点”，可用反证法。])
]

// ==================== 4.4 应用：用集合编程 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.4　应用：用集合编程 \*]

计算机中所有数据最终表示为 0 和 1 的串。若要用计算机表示集合，可对每个可能的元素用一位：元素在集合中则对应位为 1，否则为 0。

#heading(level: 3, outlined: true, bookmarked: true)[4.4.1　表示集合]

给定集合 $A$ 与实体 $x$，基本问题是 $x$ 是否属于 $A$。若 $A$ 是某指定小集合 $U$（充当全集）的子集，只需对 $U$ 的每个成员用一位。若 $U$ 有 $n$ 个成员，则 $U$ 的子集由 $n$ 位 0/1 串表示；反之，每个 $n$ 位串也确定 $U$ 的一个子集。这样的串称为 $n$ 位二进制数。因此 $U$ 的子集与 $n$ 位二进制数一一对应。

例如取 $U={0,1,2,dots,31}$，它有 32 个整数，每个子集可用 32 位二进制数表示。约定从右向左编号位：最右位对应 0，第二位对应 1，……。例如二进制数 $1000000000000000000001001110110_2$ 对应子集 ${1,2,4,5,6,9,31}$。常省略前导零，如 $1101_2$（完整写作 $"00000000000000000000000000001101"$）对应 ${0,2,3}$。

长二进制数难写难读，故用十六进制。十六个数字为 $0,1,dots,9,A,B,C,D,E,F$，每个十六进制位对应 4 位二进制数。例如 $"C7"$ 表示 $11000111_2$。Java 等语言用前缀 $0x$，如 $"0xC7"$。任意 32 位二进制数可用至多 8 个十六进制位表示；因此 ${0,dots,31}$ 的子集对应 8 位十六进制数。例如 ${1,2,4,5,6,9,31}$ 对应 $"0x80000276"$；$"0xFF"$ 对应 ${0,dots,7}$；$"0x1101"$ 对应二进制 $0001000100000001_2$，即集合 ${0,8,12}$。

#figc("4.6", table(
  columns: (1fr, 1fr, 1fr, 1fr),
  align: center + horizon,
  inset: 3pt,
  stroke: (x, y) => (bottom: 0.3pt + luma(190)),
  table.header([十六进制], [二进制], [十六进制], [二进制]),
  [$0$], [$0000_2$], [$8$], [$1000_2$],
  [$1$], [$0001_2$], [$9$], [$1001_2$],
  [$2$], [$0010_2$], [$A$], [$1010_2$],
  [$3$], [$0011_2$], [$B$], [$1011_2$],
  [$4$], [$0100_2$], [$C$], [$1100_2$],
  [$5$], [$0101_2$], [$D$], [$1101_2$],
  [$6$], [$0110_2$], [$E$], [$1110_2$],
  [$7$], [$0111_2$], [$F$], [$1111_2$],
), [十六个十六进制数字及对应二进制数。较长的二进制数可用两个或更多十六进制位表示，如 $101000011111_2 = "0xA1F"$。], width: 82%)

二进制数也可解释为普通整数（基 2 数），如 $1101_2=1 dot 2^3+1 dot 2^2+0 dot 2^1+1 dot 2^0=13$。十六进制是基 16 数，如 $"0x3C7" = 3 dot 16^2+12 dot 16+7=874$。$1101_2$ 既可表示 13 也可表示 ${0,2,3}$；对人而言两种解释都有效，对计算机而言它只是位串。

#heading(level: 3, outlined: true, bookmarked: true)[4.4.2　用集合计算]

Java 等语言中，按位或、与、非运算符分别写作 `|`、`&`、`~`。若 $x,y$ 是表示 ${0,dots,31}$ 的两个子集 $X,Y$ 的 32 位整数，则 `x | y` 表示 $X union Y$，`x & y` 表示 $X inter Y$，`~x` 表示 $overline(X)$。

这些称为按位逻辑运算符，因为它们对数的每一位分别施加逻辑 $or$、$and$、$not$。$k$ 属于某二进制数表示的集合，当且仅当该数第 $k$ 位为 1。故 `x & y` 的第 $k$ 位是 $x$ 与 $y$ 第 $k$ 位的逻辑与，等等。

例如 $1011010_2$ 表示 ${1,3,4,6}$，$10111_2$ 表示 ${0,1,2,4}$，则
$1011010_2 & 10111_2 = 10010_2$，表示交集 ${1,4}$。
类似地，并集对应按位或。补集对应按位非，相对于全集 ${0,dots,31}$ 取 32 位补码。例如 $tilde 1011010_2 = 11111111111111111111111110100101_2$。

可对十六进制或十进制数应用这些运算符，手算时最好转为二进制。例如
`0xAB7 & 0x168E = 0x286`。

处理集合时有时需对单个元素操作：判断 $5 in A$ 等价于判断 ${5} inter A != emptyset$。${5}$ 由 $100000_2$ 或 $"0x20"$ 表示。若 $A$ 由 $x$ 表示，测试 $5 in A$ 等价于测试 `0x20 & x != 0`；把 5 加入 $A$ 得 `x | 0x20`；从 $A$ 中去掉 5 得 `x & ~0x20`。

${0},{1},dots,{31}$ 分别由 $"0x1","0x2","0x4",dots,"0x80000000"$ 表示。若 $a,b,c,d$ 是其中四个数的名字，则 `a | c` 是含 $a,c$ 对应两元素的集合；`x & ~d` 从 $x$ 中去掉 $d$；测试 $b$ 是否在 $x$ 中可用 `x & b != 0`。

macOS 用类似方案表示字体样式属性：`bold`、`italic`、`underline`、`outline`、`shadow`、`condense`、`extend`。样式集合是这些属性的子集，用按位或指定，如 `underline | bold | italic`；普通字体样式集合为空集，用 0 表示。Java 的事件类型也用类似位掩码：组件保存当前启用的事件类型集合，`c.enableEvents(x)` 把集合 $y$ 替换为 `y | x`，`c.disableEvents(x)` 替换为 `y & ~x`。

#exhead()
#exercises[
  #prob("1.", [若 $x,y$ 表示集合 $A,B$，证明 $A without B$ 由 `x & (~y)` 表示。])
  #prob("2.", [把下列二进制数写成十六进制：$10110110_2$、$10_2$、$111100001111_2$、$101001_2$。])
  #prob("3.", [把下列十六进制数写成二进制：$"0x123"$、$"0xFADE"$、$"0x137F"$、$"0xFF11"$。])
  #prob("4.", [给出下列表达式的十六进制值：
    #alist((
      [`0x73 | 0x56A`], [`~0x3FF0A2FF`], [`(0x44 | 0x95) & 0xE7`],
      [`0x5C35A7 & 0xFF00`], [`0x5C35A7 & ~0xFF00`], [`~(0x1234 & 0x4321)`],
    ))
  ])
  #prob("5.", [找一台可处理十六进制数的计算器，写一份简短报告说明用法，特别是如何用它完成上一题。])
  #prob("6.", [设 $x,y$ 为二进制数。在什么情况下 $x+y$ 与 `x | y` 相同？])
  #prob("7.", [Java 和 C（但最新 C++ 不）支持八进制数。查阅并报告 Java 或 C 中的八进制数：是什么、怎么写、怎么用。])
  #prob("8.", [Unix 中每个文件有九位权限二进制数，常写作八进制。研究并报告 Unix 权限系统。八进制 752、622 分别表示什么权限集合？说明 `chmod g+rw filename` 与 `chmod o-w filename` 用集合语言做了什么。])
  #prob("9.", [C/C++ 允许在期待布尔值处使用整数（0 为假，任意非零为真）。对整数 $x,y$，`x & y` 与 `x && y` 是否总表示相同布尔值？`x | y` 与 `x || y` 呢？说明理由。])
  #prob("10.", [编写子程序打开窗口，窗口可有：关闭框、缩放框、调整大小框、最小化框、垂直滚动条、水平滚动条。设计用单个参数以集合形式指定选项的方案；如何打开只有关闭框和两个滚动条的窗口？子程序如何判断指定了哪些选项？])
]

// ==================== 4.5 函数 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.5　函数]

现实世界与数学世界都充满所谓“函数关系”：两个集合之间的关系，把第一个集合的每个元素恰好与第二个集合的一个元素关联。

例如商店中每件商品有价格，关系是“商品→价格”；每个人的（生物学）母亲唯一，关系“母亲”是函数关系；但“孩子”关系不是，因为某人可能无子女或有多个子女。地图上的点与地面上点的对应也是函数关系，因此函数关系有时称为映射。

#heading(level: 3, outlined: true, bookmarked: true)[4.5.1　形式化函数概念]

在数学中，把函数看作表达两个集合之间函数关系的数学对象。记号 $f: A -> B$ 表示 $f$ 是从集合 $A$ 到集合 $B$ 的函数，读作“$f$ 是从 $A$ 到 $B$ 的函数”或“$f$ 把 $A$ 映射到 $B$”。若 $f:A->B$ 且 $a in A$，则 $f$ 把 $A$ 中元素 $a$ 关联到 $B$ 中某个元素，记作 $f(a)$。$f(a)$ 是函数 $f$ 在 $a$ 处的值。

例如 $I$ 是商品集、$M$ 是价格集，函数 $c:I->M$ 使 $c(x)$ 为商品 $x$ 的价格；$P$ 是人群，函数 $m:P->P$ 使 $m(p)$ 为 $p$ 的母亲；$s(n)=n^2$ 给出函数 $s:NN->NN$。多数人首先通过公式认识函数，但公式本身不是函数；函数比公式更一般，适用于各种集合，而不只是数集。

#heading(level: 3, outlined: true, bookmarked: true)[4.5.2　函数的运算]

设 $f:A->B$、$g:B->C$ 是函数。对 $a in A$，有 $f(a) in B$，进而 $g(f(a)) in C$。这就定义了一个从 $A$ 到 $C$ 的新函数，称为 $g$ 与 $f$ 的复合，记作 $g compose f$：
$(g compose f)(a)=g(f(a))$。
例如若 $p$ 把商品映射到价格、$t$ 把价格映射到税额，则 $t compose p$ 把商品映射到该商品的税额。又设 $s(n)=n^2$、$r(n)=3n+1$，则 $(r compose s)(n)=r(n^2)=3n^2+1$，而 $(s compose r)(n)=s(3n+1)=(3n+1)^2=9n^2+6n+1$；复合不交换。若 $m$ 把每个人映射到其母亲，则 $m compose m$ 映射到外祖母。

给定函数 $f:A->B$，集合 ${(a,b) in A times B | a in A and b=f(a)}$ 称为 $f$ 的图。由于 $f$ 是函数，每个 $a in A$ 恰作为第一坐标出现一次。通常把函数与其图视为同一物，并以此作为正式定义。

#figc("4.7", grid(columns: (1fr, 1fr), column-gutter: 1em,
  align(center, funcgraph), align(center, mapgraph)
), [表示函数的两种不同图：(a) 公式 $f(n)=n^2$（$-10<=n<=10$）的图；(b) 函数 $g:A->B$ 的图，$A={a,b,c}$、$B={1,2,3}$，$g={(a,2),(b,3),(c,1)}$。], width: 92%)

#defn("4.2", [
  设 $A,B$ 是集合。从 $A$ 到 $B$ 的函数是 $A times B$ 的子集，满足：对每个 $a in A$，该子集恰含一个第一坐标为 $a$ 的有序对。若该有序对为 $(a,b)$，则称 $b$ 为函数在 $a$ 处的值，记作 $f(a)$；也称 $f$ 把 $a$ 映射到 $b$。记号 $f:A->B$ 表示 $f$ 是从 $A$ 到 $B$ 的函数。
])

例如 $X={a,b}$、$Y={1,2,3}$ 时，${(a,2),(b,1)}$ 是从 $X$ 到 $Y$ 的函数，${(1,a),(2,a),(3,b)}$ 是从 $Y$ 到 $X$ 的函数；但 ${(1,a),(2,b)}$ 不是从 $Y$ 到 $X$ 的函数（未给 3 指定值），${(a,1),(a,2),(b,3)}$ 也不是（$a$ 对应两个值）。

#heading(level: 3, outlined: true, bookmarked: true)[4.5.3　函数的性质]

设 $f:A->B$。称 $A$ 为 $f$ 的定义域，$B$ 为 $f$ 的陪域（range）。定义 $f$ 的像为 ${b in B | exists a in A (b=f(a))}$，也写作 ${f(a) | a in A}$，即所有值的集合。例如 $s(n)=n^2$（$s:NN->NN$）的定义域与陪域都是 $NN$，像为 ${n^2 | n in NN}={0,1,4,9,16,dots}$。像总是陪域的子集，可能为真子集；若像等于陪域，称函数是满射（onto / surjective）。形式上，$f:A->B$ 满射当且仅当
$forall b in B (exists a in A (b=f(a)))$。
例如 $Y={1,2,3}$ 到 $X={a,b}$ 的函数 ${(1,a),(2,a),(3,b)}$ 是满射；而 $X$ 到 $Y$ 的 ${(a,1),(b,3)}$ 不是满射（像 ${1,3}$ 是 $Y$ 的真子集）。函数 $f:ZZ->ZZ$，$f(n)=n-52$ 是满射：对任意 $b in ZZ$，取 $a=b+52$ 即得 $f(a)=b$；但若定义域为 $NN$，则不是满射（例如 $-73$ 不在像中）。

若 $f:A->B$，每个 $a in A$ 只关联 $B$ 中一个元素；但 $B$ 中元素可关联零个、一个或多个 $A$ 中元素。若陪域中每个元素至多关联定义域中一个元素，称 $f$ 是单射（one-to-one / injective），即对定义域中任意不同 $x,y$，$f(x)!=f(y)$。逻辑上：
$forall x in A forall y in A (x != y -> f(x) != f(y))$，
等价于
$forall x in A forall y in A (f(x)=f(y) -> x=y)$。
例如“母亲”函数不是单射（不同人可能有同一母亲）；$s(n)=n^2$（$s:NN->NN$）是单射，但 $r:ZZ->ZZ$，$r(n)=n^2$ 不是单射（$r(-2)=r(2)$）。

既单射又满射的函数称为双射（bijective）。例如“泽兰省地图上的点→该省中的点”大概是双射；${(1,b),(2,a),(3,c)}$ 是从 ${1,2,3}$ 到 ${a,b,c}$ 的双射；$f(n)=n-52$ 也是双射（已证满射；若 $f(x)=f(y)$，则 $x-52=y-52$，故 $x=y$）。

#heading(level: 3, outlined: true, bookmarked: true)[4.5.4　树上的函数]

利用第 4.1.10 节的形式定义，可递归定义树上的函数。树的高度为从叶到根最长路径的节点数（不含叶），可定义为 $h:"TREE"->NN$：
$
h(t) = cases(
  0 & "若" t = emptyset,
  0 & "若" t=(x,emptyset),
  1 + max_(1<=i<=k) h(T_i) & "其他"
)
$
类似可定义替换树中元素的函数 $r:"TREE" times D times D -> "TREE"$，如 $r(t,8,42)$ 把树中所有 8 换成 42；它递归地作用于子树并按定义各规则处理。

#heading(level: 3, outlined: true, bookmarked: true)[4.5.5　图上的函数]

给 4.3 节的图结构加上函数，可建模更有趣的问题。既有作用于图的函数（如计算顶点数的 $n:G->NN$），也可用函数为图元素添加属性。例如把荷兰地图表示为图：城市为顶点，高速公路为边。若有权重函数 $w:E->NN$ 给边赋权（如行驶分钟数），就可问“从哈勒姆到代尔夫特的最短路径是什么”。下面加权图中 $s$ 到 $t$ 的最短路径总权重为 8，为 $((s,b),(b,t))$。

#figplain(grid(columns: (1fr,), align(center, weightedGraph)), width: 55%)

#heading(level: 3, outlined: true, bookmarked: true)[4.5.6　一等对象]

函数本身也是实体，因此可有含函数的集合，也可有定义域或陪域为函数集合的函数；集合、有序对和函数都是“一等对象”。一旦定义，就可像其他实体一样使用。编程语言的一个区别就在于允许哪些东西作为一等对象，例如 Java 8 加入 lambda 语法支持闭包。

设 $A,B,C$ 是集合，则 $A times B$ 是集合，故可有函数 $f:A times B->C$；在 $(a,b)$ 处的值可写 $f((a,b))$，通常省略一对括号写作 $f(a,b)$。例如 $p:NN times NN->NN$，$p(n,m)=n m+1$；或 $q:NN times NN times NN->NN times NN$，$q(n,m,k)=(n m-k,n k-n)$。

从 $A$ 到 $B$ 的所有函数组成的集合记作 $B^A$。于是 $f:A->B$ 等同于 $f in B^A$。还可形成 $P(B^A)$、$B^A times A$、$A^(A times A)$ 等集合，这些集合也可作为函数的定义域或陪域。例如求值函数 $E:B^A times A->B$，$E(f,a)=f(a)$；其定义域是 $B^A times A$，第一坐标是从 $A$ 到 $B$ 的函数，第二坐标是 $A$ 中元素，因此定义有意义。

#exhead()
#exercises[
  #prob("†1.", [设 $A={1,2,3,4}$、$B={a,b,c}$，求 $A times B$ 与 $B times A$。])
  #prob("†2.", [设 $A={a,b,c,d}$，$f={(a,b),(b,b),(c,a),(d,c)}$，$g={(a,b),(b,c),(c,d),(d,d)}$。求复合 $g compose f$ 的有序对集合。])
  #prob("†3.", [设 $A={a,b,c}$、$B={0,1}$，求从 $A$ 到 $B$ 的所有函数，每个写成有序对集合。（提示：每个函数对应 $A$ 的一个子集。）])
  #prob("†4.", [判断下列从 $ZZ$ 到 $ZZ$ 的函数是否满射、是否单射，并证明：
    #alist((
      [$f(n)=2n$],
      [$g(n)=n+1$],
      [$h(n)=n^2+n+1$],
      [$s(n)=cases(n\/2 & "若" n "为偶", (n+1)\/2 & "若" n "为奇")$],
    ))
  ])
  #prob("†5.", [证明函数复合满足结合律：对 $f:A->B$、$g:B->C$、$h:C->D$，$(h compose g) compose f = h compose (g compose f)$。])
  #prob("†6.", [设 $f:A->B$、$g:B->C$，且 $g compose f$ 是单射。
    #alist((
      [证明 $f$ 是单射（提示：反证法）；],
      [给出具体例子说明 $g$ 不必是单射。],
    ))
  ])
  #prob("†7.", [设 $f:A->B$、$g:B->C$，且 $g compose f$ 是满射。
    #alist((
      [证明 $g$ 是满射；],
      [给出具体例子说明 $f$ 不必是满射。],
    ))
  ])
  #prob("8.", [为下列函数描述给出（递归）函数定义：
    #alist((
      [计树中叶节点数的 $n:"TREE"->NN$；],
      [计树中奇数出现次数的 $m:"TREE"->NN$；],
      [当且仅当树中值的个数为奇数时返回 1 的 $b:"TREE"->{0,1}$；],
      [当且仅当两棵输入树相同时返回 1 的 ${=}:"TREE" times "TREE"->{0,1}$。],
    ))
  ])
  #prob("9.", [画一个加权有向图 $G$，使从顶点 $s$ 到顶点 $t$ 有三条总权重相等的路径。])
]

// ==================== 4.6 应用：用函数编程 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.6　应用：用函数编程 \*]

函数是计算机编程的基础，但编程中称为“函数”的东西不一定符合数学定义。例如 Java 中计算整数平方：
#codeblock("int square(int n) {
  return n*n;
}")
从数学观点看，数据类型 `int` 是一个集合，即所有可表示为 32 位二进制数的整数，`int` $subset.eq ZZ$。第一行 `int square(int n)` 是函数原型，说明函数名为 square、陪域和定义域均为 `int`，即 $"square": "int" -> "int"$。参数 $n$ 是 `int` 中任意元素的名字。`return n*n` 说明返回值是 $n*n$。

Java 还有 `boolean`（数学上为 ${"true","false"}$）、`double`（实数子集）、`string`（字符串）等类型。例如判断整数是否为偶数：
#codeblock("boolean even(int k) {
  return k % 2 == 0;
}")
其原型说明 $"even": "int" -> "boolean"$。

函数可有多个参数，如 `int index(string str, string sub)`；若 $s,t$ 是字符串，则 index(s,t) 是函数在 $(s,t)$ 处的值，定义域为 `string × string`，即 $"index": "string" times "string" -> "int"$。

并非每个 Java 函数都是数学函数：函数值可能对某些定义域元素未定义，也可能对同一输入产生多个值。数学中，从 $A$ 到 $B$ 的部分函数定义为从 $A$ 的某个子集到 $B$ 的函数；它在某些 $a in A$ 上可无定义。许多程序函数实际是部分函数。处处有定义的普通函数称为全函数（全函数也是部分函数的一种，因为集合是自身的子集）。

程序函数还常对同一参数返回不同值，如 `int random(int N)` 返回 1 到 $N$ 的随机整数；`random(5)` 可为 1 到 5 任一值。这不是数学函数的行为，但编程中很有用。本节仍沿用“函数”一词。

#heading(level: 3, outlined: true, bookmarked: true)[4.6.1　函数作为一等对象]

多数编程语言中函数不是一等对象；但新版 Java 通过 lambda 表达式朝此方向迈出一步。例如 Java 中可写原型
#codeblock("double sumten(Function<Integer,Double> f)")
其中参数 $f$ 必须是从 `int` 到 `double` 的函数，即 $f in "double"^"int"$，故 $"sumten": "double"^"int" -> "double"$。更一般的函数可对任意整数 $a,b$ 计算 $sum f(a)+dots+f(b)$，原型为
#codeblock("double sum(Function<Integer,Double> f, int a, int b)")
其参数构成三元组，第一坐标为函数，第二、三坐标为整数，故可写为
$"sum": "double"^"int" times "int" times "int" -> "double"$。

支持函数为一等对象的语言有 Python、Scala 等，支持所谓函数式编程。JavaScript 也支持，例如
#codeblock("function square(n) {
  return n*n;
}")
未指定参数和返回值类型，故 square(x) 对任意类型 x 都合法（多数类型上结果未定义，故它是很“部分”的函数）。可把所有可能数据看成一个集合 data，则 $"square": "data" -> "data"$。

JavaScript 中函数确实是对象。例如：
#codeblock("square = function(n) { return n*n; }")
这里创建了匿名函数对象并赋给变量 square。可把函数对象作为参数传递，例如若已定义 `sum(f,a,b)`，则可写
#codeblock("sum(function(n) { return n*n; }, 1, 100)")
计算 $1^2+2^2+dots+100^2$。函数还可返回函数：
#codeblock("function monomial(a, n) {
  return (function(x) { a*Math.pow(x,n); });
}")
`monomial(2,3)` 是计算 $2x^3$ 的函数；`monomial(2,3)(5)` 得到 $2*5^3=250$。monomial 可从零开始创建无限多个新函数。

#exhead()
#exercises[
  #prob("1.", [把下列 Java 风格函数原型翻译为标准数学函数规格（如 `func: float -> int`）：
    #alist((
      [`int strlen(string s)`], [`double pythag(double x, double y)`],
      [`int round(double x)`], [`string sub(string s, int n, int m)`],
      [`string unlikely(Function<String,Integer> f)`],
      [`int h(Function<Integer,Integer> f, Function<Integer,Integer> g)`],
    ))
  ])
  #prob("2.", [为下列集合中的函数写出 Java 风格函数原型：
    #alist((
      [$"string"^"string"$], [$"boolean"^("float" times "float")$], [$"float"^("int" times "int")$],
    ))
  ])
  #prob("3.", [Java 中可用类定义新类型，例如 `class point { double x; double y; }` 定义类型 point，其值含两个 double。什么数学运算对应这种数据类型的构造？为什么？])
  #prob("4.", [设本节定义的 square、sum、monomial 为 JavaScript 函数，求下列值：
    #alist((
      [`sum(square, 2, 4)`], [`sum(monomial(5,2), 1, 3)`], [`monomial(square(2), 7)`],
      [`sum(function(n) { return 2*n; }, 1, 5)`], [`square(sum(monomial(2,3), 1, 2))`],
    ))
  ])
  #prob("5.", [写一个名为 compose 的 JavaScript 函数，计算两个函数的复合：compose(f,g) 为 $f compose g$，其中 $(f compose g)(x)=f(g(x))$。])
]

// ==================== 4.7 数过无穷 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.7　数过无穷]

儿童学会用数回答问题“有多少”：1、2、3、……。但早在抽象数概念发明前，“多少”就通过“一样多”回答：你有多少表亲？和我两只手上的手指数一样多。你有多少只羊？和这根棍子上的刻痕一样多。在集合论中，“一个集合与另一个集合成员一样多”用一一对应表达：两集合 $A,B$ 之间的一一对应把 $A$ 的每个元素与 $B$ 的一个元素配对，使 $B$ 的每个元素恰与 $A$ 的一个元素配对。计数过程就是建立集合与 ${1,dots,n}$ 之间的一一对应。前面所称的“双射函数”正是这一古老概念。

#heading(level: 3, outlined: true, bookmarked: true)[4.7.1　基数]

定义 $NN_0=emptyset$（0 元集），$NN_1={0}$（1 元集），$NN_2={0,1}$（2 元集），……，一般 $NN_n={0,1,dots,n-1}$。若 $n != m$，$NN_n$ 与 $NN_m$ 之间没有一一对应。

#thm("4.6", [对每个 $n in NN$，令 $NN_n={0,1,dots,n-1}$。若 $n != m$，则不存在从 $NN_m$ 到 $NN_n$ 的双射。])

#defn("4.3", [
  若集合 $A$ 与某自然数 $n$ 的 $NN_n$ 之间存在一一对应，则称 $A$ 有限，并称 $n$ 为 $A$ 的基数，记作 $|A|$。不有限的集合称为无限集。
])

不必逐个计数即可求基数：例如 $|A times B|=|A| dot |B|$。可把 $A times B$ 的元素按第一坐标分堆，共 $|A|$ 堆，每堆 $|B|$ 个。类似地 $|A times B times C|=|A||B||C|$。若 $A,B$ 不相交有限，则 $|A union B|=|A|+|B|$；一般有 $|A union B|=|A|+|B|-|A inter B|$。

#thm("4.7", [基数为 $n$ 的有限集合有 $2^n$ 个子集。])
#proof[
  对 $n$ 归纳。$n=0$ 时唯一集合为空集，其子集只有自身，$1=2^0$。设任意基数为 $k$ 的集合有 $2^k$ 个子集。令 $A$ 基数为 $k+1$，取 $x in A$，$B=A without {x}$，则 $|B|=k$，故由归纳假设 $|P(B)|=2^k$。把 $A$ 的子集分为不含 $x$ 的 $Y$ 与含 $x$ 的 $X$。$Y=P(B)$，有 $2^k$ 个；$X$ 与 $P(B)$ 有一一对应 $C |-> C union {x}$，故 $|X|=2^k$。于是 $|P(A)|=2^k+2^k=2^(k+1)$。
]

记 $A^B$ 为从 $B$ 到 $A$ 的所有函数集合。若 $|A|=n,|B|=m$，则 $|A^B|=n^m$。

#thm("4.8", [
  设 $A,B$ 是有限集，则
  #bullets((
    [$|A times B|=|A| dot |B|$；],
    [$|A union B|=|A|+|B|-|A inter B|$；],
    [若 $A,B$ 不相交，则 $|A union B|=|A|+|B|$；],
    [$|A^B|=|A|^(|B|)$；],
    [$|P(A)|=2^(|A|)$。],
  ))
])

例如 $|A|=n,|B|=m$ 时 $|P(A times B)|=2^(n m)$；若 $A,B$ 不相交，$|A^(A union B)|=n^(n+m)$。具体地，$X={a,b,c,d,e}$、$Y={c,d,e,f}$，则 $|X times Y|=20$，$|X union Y|=6$，$|X^Y|=5^4=625$。餐馆选一前菜一主菜的可能套餐数为前菜数乘主菜数。若四种不同奖项授予 $|A|=n$ 人，则方式数为 $n^4$。

#heading(level: 3, outlined: true, bookmarked: true)[4.7.2　数到无穷]

$NN={0,1,2,dots}$ 是无限集；偶数集 $E={0,2,4,dots}$ 也是无限集。$f(n)=2n$ 是 $NN$ 到 $E$ 的双射，故它们基数相同，尽管 $E$ 是 $NN$ 的真子集。

若 $NN$ 与 $A$ 之间有一一对应，称 $A$ 可数无限；有限或可数无限的集合称可数；不是可数无限的无限集称不可数。可数无限集虽不能有限时间数完，但可想象把元素逐个排列成无限列表 $(f(0),f(1),dots)$。不可数集无法排成包含所有元素的无限列表。

$ZZ$ 与 $QQ$ 都是可数无限的。下面说明非负有理数集可数：按 $n+m$ 递增列出非负有理数 $n/m$，去掉重复：
$0/1, 1/1, 1/2, 2/1, 1/3, 3/1, 1/4, 2/3, 3/2, 4/1, 1/5, 5/1, 1/6, 2/5, dots$
每个非负有理数最终都会出现，故它是一个完整无限列表。

#heading(level: 3, outlined: true, bookmarked: true)[4.7.3　不可数集]

$RR$ 是不可数的：甚至 $0$ 到 $1$ 之间的实数也无法列出完整列表。假设有这样一个无限列表：
$0.90398937249879561297927654857945 dots$ \
$0.12349342094059875980239230834549 dots$ \
$0.22400043298436234709323279989579 dots$ \
$0.50000000000000000000000000000000 dots$ \
$0.77743449234234876990120909480009 dots$ \
$dots$
构造一个新数，其第 $n$ 位小数与列表第 $n$ 个数的第 $n$ 位不同（若该位为 4 取 5，否则取 4）。对以上列表，新数开头为 $0.44544445 dots$。它与列表中每个数都不同，故列表不完整。这种技术称为对角线法。

#aside(kind: "人物", color: rgb("#2a6f6f"), img: "cantor.png", img-w: 24mm)[
  格奥尔格·康托尔（1845–1918）的超越数理论最初被视为反直觉甚至令人震惊，遭到同时代数学家的抵制。与弗雷格一样，他的工作生前未被接受，后来才获认可。1904 年英国皇家学会授予他西尔维斯特奖章。
]

#thm("4.9", [若 $X$ 不可数，$K$ 是 $X$ 的可数子集，则 $X without K$ 不可数。])
#proof[
  设 $X$ 不可数，$K subset.eq X$ 可数，$L=X without K$。假设 $L$ 可数，则 $X=K union L$ 是两个可数集之并，故 $X$ 可数，与 $X$ 不可数矛盾。
]

#cor("4.10", [无理数集不可数。])
#proof[
  无理数集为 $RR without QQ$；$RR$ 不可数、$QQ$ 可数，由定理 4.9 得证。
]

#thm("4.11", [对任意集合 $X$，不存在 $X$ 与 $P(X)$ 之间的一一对应。])
#proof[
  给定任意函数 $f:X->P(X)$，证 $f$ 不满射。令 $A={x in X | x in.not f(x)}$。因 $A subset.eq X$，故 $A in P(X)$。对任意 $y in X$，若 $y in f(y)$，则 $y in.not A$，故 $f(y) != A$；若 $y in.not f(y)$，则 $y in A$，仍 $f(y) != A$。所以 $A$ 不在 $f$ 的像中，$f$ 不是满射，从而不是一一对应。
]

由此可见 $|P(RR)|>|RR|$，还可继续取幂集得到越来越大的基数，基数没有上界。

#heading(level: 3, outlined: true, bookmarked: true)[4.7.4　关于无穷的最后说明]

$|RR|>|NN|$。是否存在 $RR$ 的子集，既不与 $NN$ 一一对应也不与 $RR$ 一一对应？即 $|RR|$ 是否是 $|NN|$ 之后的下一个基数？这个问题长期未解，答案出人意料：“是”与“否”都与集合论公理系统一致，问题在该系统中不可判定。第 5 章将回到不可判定性。可不同方式扩展集合论公理：某些扩展中答案为是，另一些为否。

#exhead()
#exercises[
  #prob("1.", [设 $A,B,C$ 是两两不相交的有限集。用 $|A|,|B|,|C|$ 表示下列集合的基数，并指出哪些答案依赖于两两不相交：
    #alist((
      [$P(A union B)$], [$(A times (B^C))$], [$P(A) times P(C)$],
      [$A^(B times C)$], [$(A times B)^C$], [$P(A^B)$],
      [$(A union B)^C$], [$(A union B) times A$], [$A times A times B times B$],
    ))
  ])
  #prob("2.", [设 $A,B$ 是未必不相交的有限集。$|A union B|$ 的所有可能值是什么？])
  #prob("3.", [标识符由一个或两个字符组成：第一个是 26 个字母之一；第二个若有，则是字母或十个数字之一。有多少不同标识符？用并集与笛卡尔积解释。])
  #prob("4.", [有五本书可带去度假。若至少带一本，有多少种决定方式？为什么？])
  #prob("5.", [证明有限集的基数良定义：若 $f:A->NN_n$ 与 $g:A->NN_m$ 都是双射，则 $n=m$。])
  #prob("6.", [完成定理 4.7 的证明：设 $A$ 非空、$x in A$、$B=A without {x}$、$X={C subset.eq A | x in C}$，定义 $f:P(B)->X$ 为 $f(C)=C union {x}$，证明 $f$ 是双射。])
  #prob("7.", [对 $B$ 的基数归纳证明对任意有限集 $A,B$，$|A^B|=|A|^(|B|)$。])
  #prob("8.", [设 $A,B$ 有限，$|A|=n,|B|=m$，$B={b_0,dots,b_(m-1)}$。定义 $F:A^B -> A times dots times A$（$m$ 个 $A$）为 $F(f)=(f(b_0),dots,f(b_(m-1)))$。证明 $F$ 是一一对应。])
  #prob("9.", [通过找 $NN$ 与 $ZZ$ 的一一对应，证明 $ZZ$ 可数。])
  #prob("10.", [证明 $NN times NN$ 可数。])
  #prob("11.", [完成定理 4.9 的证明：
    #alist((
      [设 $A,B$ 可数无限，证明 $A union B$ 可数无限；],
      [设 $A,B$ 可数，证明 $A union B$ 可数。],
    ))
  ])
  #prob("12.", [用反证法证明：
    #alist((
      [若 $X$ 可数无限，$N$ 是 $X$ 的有限子集，则 $X without N$ 可数无限；],
      [若 $A$ 无限，$X subset.eq A$，则 $X$ 与 $A without X$ 中至少一个无限；],
      [有限集的每个子集有限。],
    ))
  ])
  #prob("13.", [设 $A,B$ 是集合，$bot$ 是不属于 $B$ 的实体。证明从 $A$ 到 $B union {bot}$ 的函数集合与从 $A$ 到 $B$ 的部分函数集合之间有一一对应。])
]

// ==================== 4.8 关系 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.8　关系]

“母亲”是函数关系，因为每人恰有一位生物学母亲；“孩子”不是函数关系，因为某人可无子女或有多个子女。但“孩子”关系当然也值得研究，并且已在树中见过“孩子”这一数学概念。

许多非函数关系：自然数 $n,m$ 之间的 $n<=m$；人与所借图书之间的关系；涉及三个以上实体的关系，如地址簿中姓名、地址、电话的关系，或实数 $x,y,z$ 满足 $x^2+y^2+z^2=1$ 的关系。这些关系都可用“关系”数学表示。

两个集合 $A,B$ 上的关系定义为 $A times B$ 的子集。由于函数 $A->B$ 形式上是满足特定性质的 $A times B$ 子集，所以函数也是关系；但关系更一般，任何子集都是关系。类似地，$A,B,C$ 之间的关系是 $A times B times C$ 的子集。

例如 $P$ 是人群、$B$ 是图书馆藏书，关系 $R={(p,b) in P times B | p "借了" b}$。这类事实集合存储在计算机中就是数据库；数据库常用关系表示数据。

若 $A$ 是集合，$A$ 与 $A$ 上的关系称为 $A$ 上的二元关系，即 $A times A$ 的子集。$A$ 上的三元关系是 $A times A times A$ 的子集。一般地，$A$ 上的 $n$ 元关系是 $A^n$ 的子集。本节只讨论二元关系。若 $R subset.eq A times A$，且 $(a,b) in R$，称 $a$ 与 $b$ 由 $R$ 相关，常写 $a R b$，这类似 $n<=m$ 的记号。

#heading(level: 3, outlined: true, bookmarked: true)[4.8.1　关系的性质]

设 $A$ 是集合，$R$ 是 $A$ 上的二元关系。
#bullets((
  [自反：$forall a in A (a R a)$。例如 $NN$ 上的 $<=$ 自反；$<$ 不自反，因 $17<17$ 为假。],
  [传递：$forall a,b,c in A ((a R b and b R c) -> a R c)$。例如“后代”关系传递；“孩子”关系不传递，因为孩子的孩子不是其孩子。$NN$ 上 $<=$ 与 $<$ 都传递。],
  [对称：$forall a,b in A (a R b -> b R a)$。例如“表亲”关系对称；“孩子”关系不对称；$<=$ 不对称。],
  [反对称：$forall a,b in A ((a R b and b R a) -> a=b)$。即不同元素不能互相相关。$NN$ 上 $<=$ 反对称，因为 $n<=m$ 与 $m<=n$ 推出 $n=m$；“孩子”关系也反对称。],
))

满足自反、反对称、传递的二元关系称为偏序。例如 $NN$ 上的 $<=$ 是偏序；任意集合的幂集上的子集关系 $subset.eq$ 也是偏序：自反、反对称（由定理 4.1）、传递（4.1 节习题 11）。

若偏序还满足对任意 $a,b in A$，$a R b$ 或 $b R a$，则称为全序。$NN$ 上的 $<=$ 是全序，但 $P(X)$ 上的 $subset.eq$ 不是（两子集可以互不包含）。字母表上按字母序也是全序。

#heading(level: 3, outlined: true, bookmarked: true)[4.8.2　等价关系]

集合 $A$ 的划分是 $A$ 的一族非空子集，使其中任意两个不同子集不相交，且所有子集之并为 $A$。例如 ${1,2,6},{3,7},{4,5,8,10},{9}$ 是 ${1,dots,10}$ 的划分。生物学家把所有人分为 XY 与 XX 两类；图书馆把书分为小说、传记、诗歌等。现实分类的边界未必清晰，数学中的划分则边界分明。

由划分可定义关系 $R$：$a R b$ 当且仅当 $a,b$ 属于划分中的同一子集。该关系显然自反、对称、传递。称自反、对称、传递的二元关系为等价关系。反之，每个等价关系都定义划分。

设 $R$ 是 $A$ 上的等价关系，$a in A$，定义 $a$ 的等价类 $[a]_R={b in A | b R a}$，即所有与 $a$ 相关的元素。多数情况下省略下标写作 $[a]$。每个等价类是 $A$ 的子集。

#thm("4.12", [设 $R$ 是集合 $A$ 上的等价关系，则所有等价类组成 $A$ 的一个划分。])
#proof[
  每个 $[a]$ 非空（$a in [a]$，由自反性）；每个 $a in A$ 属于某个等价类，故所有等价类之并为 $A$。再证不同等价类不相交：设 $a,b in A$，若 $[a] inter [b] != emptyset$，则存在 $x in [a] inter [b]$。于是 $x R a$、$x R b$。由对称性 $a R x$，由传递性 $a R b$。对任意 $c in [a]$，有 $c R a$，结合 $a R b$ 得 $c R b$，故 $c in [b]$，即 $[a] subset.eq [b]$；对称地 $[b] subset.eq [a]$，故 $[a]=[b]$。因此不同等价类不相交。
]

例如对任意集合 $U$，在 $P(U)$ 上定义 $X tilde Y$ 当且仅当存在从 $X$ 到 $Y$ 的双射（即基数相同），这给出等价关系；等价类 $[X]$ 是所有与 $X$ 基数相同的子集。

#aside(kind: "说明", [
  魔方状态按“可通过一系列旋转互相得到”定义等价，给出等价关系；该关系恰有 12 个等价类。魔方购买时处于复原状态，合法旋转不能改变等价类，因此只有拆开重装才能进入另一类。
])

设 $R$ 是 $A$ 上的二元关系。若把 $a R b$ 看作“一步相关”，则“一步或多步相关”的关系称为 $R$ 的传递闭包，记作 $R^*$：$a R^* b$ 当且仅当存在 $x_0,a=x_0,x_1,dots,x_n=b$（$n>0$）使每步 $x_(i-1) R x_i$。例如 $a R c$、$c R d$、$d R b$，则 $a R^* b$；也有 $a R^* c$、$a R^* d$。

#exhead()
#exercises[
  #prob("1.", [设 $A={a,b,c,d}$ 且四者互异。判断下列关系是否自反、对称、反对称、传递，是否为偏序或等价关系：
    #alist((
      [$R={(a,b),(a,c),(a,d)}$],
      [$S={(a,a),(b,b),(c,c),(d,d),(a,b),(b,a)}$],
      [$T={(b,b),(c,c),(d,d)}$],
      [$C={(a,b),(b,c),(a,c),(d,d)}$],
      [$D={(a,b),(b,a),(c,d),(d,c)}$],
    ))
  ])
  #prob("2.", [设 $A={1,2,3,4,5,6}$，划分 ${1,4,5},{3},{2,6}$，写出对应等价关系的有序对集合。])
  #prob("3.", [判断人群上的下列关系是否自反、对称、传递、等价：
    #alist((
      [$x,y$ 有相同的生身父母；], [$x,y$ 至少有一个共同生身父母；], [$x,y$ 出生在同一年；],
      [$x$ 比 $y$ 高；], [$x,y$ 都去过印度尼西亚；], [$x,y$ 都患过同一种疾病。],
    ))
  ])
  #prob("4.", [关系可同时对称且反对称，如相等关系。设 $R$ 在 $A$ 上对称且反对称，证明 $R$ 是 $=$ 的子集，即 $forall a,b in A (a R b -> a=b)$。])
  #prob("5.", [在 $RR$ 上定义 $x tilde y$ 当且仅当 $x-y in ZZ$。例如 $sqrt(2)-1 tilde sqrt(2)+17$，因为差为 $-18 in ZZ$。证明它是等价关系，且每个等价类 $[x]$ 恰含一个 $a in [0,1)$。])
  #prob("6.", [设 $f:A->B$，在 $A$ 上定义 $x tilde y$ 当且仅当 $f(x)=f(y)$。证明 $tilde$ 是等价关系。])
  #prob("7.", [设 $ZZ^+={1,2,3,dots}$，在 $ZZ^+$ 上定义 $n D m$ 当且仅当 $n$ 整除 $m$（即存在 $k in ZZ^+$ 使 $m=n k$）。证明 $D$ 是偏序。])
  #prob("8.", [在 $NN times NN$ 上定义 $(m,n) prec.eq (k,l)$ 当且仅当 $m<k$ 或 $(m=k and n<=l)$。判断：
    #alist((
      [$(2,7) prec.eq (5,1)$], [$(8,5) prec.eq (8,0)$], [$(0,1) prec.eq (0,2)$], [$(17,17) prec.eq (17,17)$],
    ))
    并证明 $prec.eq$ 是 $NN times NN$ 上的全序。
  ])
  #prob("9.", [在 $NN times NN$ 上定义 $(n,m) tilde (k,l)$ 当且仅当 $n+l=m+k$。证明 $tilde$ 是等价关系。])
  #prob("10.", [设 $C$ 是“孩子”关系，$x C y$ 表示 $x$ 是 $y$ 的孩子。$C^*$ 的含义是什么？解释。])
  #prob("11.", [设 $R$ 是 $NN$ 上的关系，$x R y$ 当且仅当 $y=x+1$。指出传递闭包 $R^*$（它是著名关系）并解释。])
  #prob("12.", [设 $R$ 是 $A$ 上自反、对称的二元关系，证明 $R^*$ 是等价关系。])
]

// ==================== 4.9 应用：关系数据库 ====================
#heading(level: 2, outlined: true, bookmarked: true)[4.9　应用：关系数据库 \*]

数据库是组织起来的数据集合，可增删信息、更新数据、检索指定部分。数据库管理系统（DBMS）是创建和操作数据库的计算机程序。DBMS 接受并处理操作数据库中数据的命令，称为查询；编写查询的语言称为查询语言。数据最常存储在关系中；数据库中的关系就是数学意义的关系，即集合笛卡尔积的子集。以关系存储数据的数据库称为关系数据库；大多数关系 DBMS 的查询语言是 SQL。

关系是集合笛卡尔积的子集；由于讨论数据的计算机表示，这里的集合是数据类型。例如 `int × int × string` 的关系含 $(17,42,"hike")$ 这样的三元组。关系数据库中的数据以一张或多张表存储；关系称为表，元组称为行或记录。

例如图书馆要存储会员、藏书及借阅信息，可用三张表表示（图 4.8）。表的行即元组。每列有名字，供查询语言操作数据。Members 表的 MemberID 是主键，唯一标识一行；Books 表的 BookID 是主键；Loans 表中 MemberID 与 BookID 说明借阅者与书。每个表都有主键，主键可含多列；DBMS 强制主键唯一。

因为关系是集合（元组集合），不能含重复元组；表中不能有两个相同的行。而主键唯一使两行不能完全相同。

SQL 有 `INSERT`、`DELETE`、`UPDATE` 命令。例如：
#codeblock("INSERT INTO Members
VALUES (999, \"Barack Obama\",
\"1600 Pennsylvania Ave\", \"Washington, DC\")")
#codeblock("DELETE FROM Members
WHERE MemberID = 4277")
#codeblock("UPDATE Members
SET Address=\"19 South St\", City=\"Hartford, CT\"
WHERE MemberID = 4277")
检索用 `SELECT`：
#codeblock("SELECT Name, Address
FROM Members
WHERE City = \"New York, NY\"")
结果以表返回。`SELECT` 返回的单列表可与 `IN` 运算符一起用于更复杂查询。例如：
#codeblock("SELECT BookID
FROM Loans
WHERE MemberID IN (SELECT MemberID
  FROM Members
  WHERE City = \"New York, NY\")")
查询的 `FROM` 部分可列多张表，它们连接成一张大表（本质上是交叉积）。例如要得到纽约市会员借阅的书名：
#codeblock("SELECT Title
FROM Books, Loans
WHERE MemberID IN (SELECT MemberID
  FROM Members
  WHERE City = \"New York, NY\")")
不用嵌套 `SELECT` 时，可用表名限定列名：
#codeblock("SELECT Title
FROM Books, Loans
WHERE City = \"New York, NY\"
AND Members.MemberID = Loans.MemberID")
`WHERE` 条件可很复杂，DBMS 会在执行前优化查询。操作和化简查询的规则构成关系代数，关系数据库的理论研究很大部分是关系代数研究。

#figc("4.8", grid(columns: (1fr,), row-gutter: 0.6em,
  [#text(weight: "bold")[Members] #v(-0.3em)
   #table(columns: 4, inset: 3pt, stroke: (x,y) => (bottom: 0.3pt + luma(190)),
     [#text(weight:"bold")[MemberID]], [#text(weight:"bold")[Name]], [#text(weight:"bold")[Address]], [#text(weight:"bold")[City]],
     [1782], [Smit, Johan], [107 Main St], [New York, NY],
     [2889], [Jones, Mary], [1515 Center Ave], [New York, NY],
     [378], [Lee, Joseph], [90 Park Ave], [New York, NY],
     [4277], [Smit, Johan], [2390 River St], [Newark, NJ],
     [5704], [De Jong, Sally], [89 Main St], [New York, NY],
   )],
  [#text(weight: "bold")[Books] #v(-0.3em)
   #table(columns: 3, inset: 3pt, stroke: (x,y) => (bottom: 0.3pt + luma(190)),
     [#text(weight:"bold")[BookID]], [#text(weight:"bold")[Title]], [#text(weight:"bold")[Author]],
     [182], [I, Robot], [Isaac Asimov],
     [221], [The Sound and the Fury], [William Faulkner],
     [38], [Summer Lightning], [P.G. Wodehouse],
     [437], [Pride and Prejudice], [Jane Austen],
     [598], [Left Hand of Darkness], [Ursula LeGuin],
     [629], [Foundation Trilogy], [Isaac Asimov],
     [720], [The Amber Spyglass], [Philip Pullman],
   )],
  [#text(weight: "bold")[Loans] #v(-0.3em)
   #table(columns: 3, inset: 3pt, stroke: (x,y) => (bottom: 0.3pt + luma(190)),
     [#text(weight:"bold")[MemberID]], [#text(weight:"bold")[BookID]], [#text(weight:"bold")[DueDate]],
     [378], [221], [8 October 2010],
     [2889], [182], [1 November 2010],
     [4277], [221], [1 November 2010],
     [1782], [38], [30 October 2010],
   )],
), [可能是关系数据库一部分的表。每张表有表名（标题上方），每列有列名（首行），其余行保存数据。], width: 100%)

#exhead()
#exercises[
  #prob("1.", [利用图 4.8 的图书馆数据库，下列 SQL 命令的结果是什么？
    #alist((
      [`SELECT Name, Address FROM Members WHERE Name = "Smit, Johan"`],
      [`DELETE FROM Books WHERE Author = "Isaac Asimov"`],
      [`UPDATE Loans SET DueDate = "20 November" WHERE BookID = 221`],
      [`SELECT Title FROM Books, Loans WHERE Books.BookID = Loans.BookID`],
      [`DELETE FROM Loans WHERE MemberID IN (SELECT MemberID FROM Members WHERE Name = "Lee, Joseph")`],
    ))
  ])
  #prob("2.", [利用图 4.8 的数据库，写出完成下列操作的 SQL 命令：
    #alist((
      [找出所有 2010 年 11 月 1 日到期的书的 BookID。],
      [把 BookID 为 221 的书的 DueDate 改为 2010 年 11 月 15 日。],
      [把书名 “Summer Lightning” 的 DueDate 改为 2010 年 11 月 14 日，使用嵌套 SELECT。],
      [找出所有借了书的会员姓名，在 FROM 子句中使用连接表。],
    ))
  ])
  #prob("3.", [某大学学院要用数据库存储学生、某学期开设课程及选课信息。设计关系数据库表，并写出 SQL 完成：
    #alist((
      [把 ID 为 1928882900 的学生注册到 “English 260”。],
      [把 “Johan Smit” 从 “Biology 110” 移除。],
      [把 ID 为 2099299001 的学生从其所选每门课程中移除。],
      [找出选修 “Computer Science 229” 的学生的姓名和地址。],
      [取消课程 “History 101”。],
    ))
  ])
]
