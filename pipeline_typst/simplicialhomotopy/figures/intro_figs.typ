// 引言与导读中的示意图（CeTZ 重绘，中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#222222")
#let acc = rgb("#2f6690")

// 线性序（单纯复合形状）：0 -> 1 -> ... -> n
#let cetz-intro-linear() = canvas({
  import draw: *
  let w = 4.4
  draw.line((0, 0), (w, 0), stroke: (paint: ink, thickness: 1.1pt))
  for x in (0, 1.1, 2.2, 3.3, 4.4) {
    draw.circle((x, 0), radius: 0.06, fill: ink)
  }
  draw.content((0, -0.32), [$0$])
  draw.content((1.1, -0.32), [$1$])
  draw.content((2.2, -0.32), [$dots.c$])
  draw.content((3.3, -0.32), [$n-1$])
  draw.content((4.4, -0.32), [$n$])
  for x in (0.55, 1.65, 2.75, 3.85) {
    draw.line((x - 0.08, 0.22), (x + 0.08, 0.22), stroke: (paint: acc, thickness: 0.9pt), mark: (end: "stealth"))
  }
}, length: 0.62cm)

// 操作子复合的有根树
#let cetz-intro-tree() = canvas({
  import draw: *
  // 根 f，内部顶点 q，子顶点 p 与 c, b, d, a
  let pos = (
    f: (0, 0),
    q: (0, 1.15),
    p: (-0.75, 2.3),
    a: (-1.35, 3.45),
    e: (0, 3.45),
    b: (-1.35, 4.6),
    c: (-0.75, 4.6),
    d: (-0.15, 4.6),
  )
  let edge(u, v) = draw.line(pos.at(u), pos.at(v), stroke: (paint: ink, thickness: 1.1pt))
  edge("f", "q")    // f -> q
  edge("q", "p")
  edge("q", "e")
  edge("p", "a")
  edge("p", "b")
  edge("p", "c")
  edge("p", "d")
  draw.circle(pos.q, radius: 0.045, fill: ink)
  draw.circle(pos.p, radius: 0.045, fill: ink)
  draw.content((0.28, 0.55), [$q$])
  draw.content((-1.0, 1.72), [$p$])
  draw.content((-0.26, 0.05), [$f$], anchor: "east")
  draw.content((-1.57, 3.45), [$a$], anchor: "east")
  draw.content((0.22, 3.45), [$e$], anchor: "west")
  draw.content((-1.57, 4.6), [$b$], anchor: "east")
  draw.content((-0.75, 4.88), [$c$], anchor: "south")
  draw.content((0.07, 4.6), [$d$], anchor: "west")
}, length: 0.62cm)

// 引言方形：范畴 / 操作子 与 单纯集 / 树状集
#let cetz-intro-square() = canvas({
  import draw: *
  let nw = (0, 2.2)
  let ne = (5.8, 2.2)
  let sw = (0, 0)
  let se = (5.8, 0)
  draw.content(nw, [范畴])
  draw.content(ne, [操作子])
  draw.content(sw, [单纯集])
  draw.content(se, [#text(fill: acc)[???]])
  // 上箭头：多输入推广
  draw.line((1.5, 2.45), (4.3, 2.45), stroke: (paint: acc, thickness: 1pt), mark: (end: "stealth"))
  draw.content((2.9, 2.95), [#text(size: 8.5pt, fill: acc)[多个输入]])
  // 左箭头：神经
  draw.line((0, 1.75), (0, 0.45), stroke: (paint: ink, thickness: 1pt), mark: (end: "stealth"))
  draw.content((-0.55, 1.1), [#text(size: 8.5pt)[神经]])
  // 右箭头：神经
  draw.line((5.8, 1.75), (5.8, 0.45), stroke: (paint: ink, thickness: 1pt), mark: (end: "stealth"))
  draw.content((6.35, 1.1), [#text(size: 8.5pt)[神经]])
  // 下箭头：?
  draw.line((1.5, 0.25), (4.3, 0.25), stroke: (paint: acc, thickness: 1pt), mark: (end: "stealth"))
  draw.content((2.9, -0.78), [#text(size: 8.5pt, fill: acc)[树状集]])
}, length: 0.62cm)

// 阅读路线图 1
#let cetz-intro-read1() = canvas({
  import draw: *
  draw.content((0, 1.6), align(center)[#text(size: 9pt)[单纯集入门]])
  draw.content((0, 0), align(center)[#text(size: 9pt)[第 2 章]])
  draw.content((0, -1.2), align(center)[#text(size: 9pt)[第 5 章]])
  draw.content((6.2, 1.6), align(center)[#text(size: 9pt)[树状集入门]])
  draw.content((5.0, 0), align(center)[#text(size: 9pt)[第 1 章]])
  draw.content((6.2, 0), align(center)[#text(size: 9pt)[第 3 章]])
  draw.content((6.2, -1.2), align(center)[#text(size: 9pt)[第 4 章]])
  draw.content((7.4, -1.2), align(center)[#text(size: 9pt)[第 6 章]])
  // 实线箭头
  draw.line((0.55, 0.05), (4.45, 0.05), stroke: (paint: ink, thickness: 0.9pt), mark: (end: "stealth"))
  draw.line((6.2, -0.3), (6.2, -0.9), stroke: (paint: ink, thickness: 0.9pt), mark: (end: "stealth"))
  // 虚线箭头：第 5 章 -> 第 6 章
  draw.line((0.7, -1.2), (5.55, -1.2), stroke: (paint: acc, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth"))
  draw.line((0.5, 0.3), (0.5, -0.9), stroke: (paint: ink, thickness: 0.9pt), mark: (end: "stealth"))
  draw.line((0.5, 0.75), (0.5, 1.0), stroke: (paint: ink, thickness: 0.9pt))
}, length: 0.62cm)

// 阅读路线图 2
#let cetz-intro-read2() = canvas({
  import draw: *
  draw.content((0.0, 1.4), align(center)[#text(size: 9pt)[模型范畴入门]])
  draw.content((0.0, 0.2), align(center)[#text(size: 9pt)[第 7 章]])
  draw.content((2.9, -1.0), align(center)[#text(size: 9pt)[第 10 章]])
  draw.content((4.0, 0.2), align(center)[#text(size: 9pt)[第 11 章]])
  draw.line((0.35, 0.2), (2.55, -1.0), stroke: (paint: ink, thickness: 0.9pt))
  draw.line((3.25, -1.0), (3.65, 0.2), stroke: (paint: ink, thickness: 0.9pt))
}, length: 0.62cm)

// 阅读路线图 3
#let cetz-intro-read3() = canvas({
  import draw: *
  draw.content((0, 1.3), align(center)[#text(size: 9pt)[单纯同伦理论]])
  draw.content((0, 0), align(center)[#text(size: 9pt)[第 8 章]])
  draw.content((5.6, 1.3), align(center)[#text(size: 9pt)[树状同伦理论]])
  draw.content((4.4, 0), align(center)[#text(size: 9pt)[第 9 章]])
  draw.content((5.6, 0), align(center)[#text(size: 9pt)[第 12 章]])
  draw.content((6.8, 0), align(center)[#text(size: 9pt)[第 13–14 章]])
}, length: 0.62cm)
