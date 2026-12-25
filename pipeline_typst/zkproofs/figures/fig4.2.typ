// =====================================================================
// 图 4.2 —— 布尔电路语法树（根 ∧，两层 ∨/∧，底层叶子 x1..x4 与两个 ¬）
// 原图：figures/fig4.2.png（764×468）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 764
#let H = 468
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 0.9pt)
  let r = 29
  // 节点表：x, y, 标签
  let nd = (
    (317, 23, [∧]), (229, 95, [∨]), (419, 91, [∧]),
    (158, 175, [∧]), (282, 173, [∨]), (373, 172, [∨]), (480, 168, [∧]),
    (146, 275, [∧]), (280, 276, [∨]), (402, 278, [∨]), (511, 269, [∨]),
    (70, 335, [¬]), (588, 333, [¬]),
    (62, 413, [$x_1$]), (273, 413, [$x_2$]), (368, 412, [$x_3$]), (515, 411, [$x_4$]),
  )
  for (x, y, lab) in nd {
    circle(x, y, r, stroke: lw)
    txt(x, y + (if y > 400 { 2 } else { 0 }), lab, size: if y > 400 { 13pt } else { 16pt })
  }
  // 边：子节点顶 → 父节点底（索引按 nd 顺序）
  let edges = (
    (1, 0), (2, 0),
    (3, 1), (4, 1), (5, 2), (6, 2),
    (7, 3), (7, 5), (8, 3), (8, 4), (9, 4), (9, 5), (9, 6), (10, 6),
    (11, 7), (13, 8), (13, 10), (13, 11),
    (14, 7), (15, 8), (15, 9), (16, 9), (16, 12),
  )
  for (c, p) in edges {
    let (cx, cy, _) = nd.at(c)
    let (px, py, _) = nd.at(p)
    arr((cx, cy - r), (px, py + r), t: 1.5pt, scale: 0.45)
  }
})
