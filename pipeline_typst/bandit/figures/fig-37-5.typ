// =====================================================================
// 图 37.5 —— T-increasing 向量与 in-tree 结构示意
// 原图：figures/fig-37-5.png（759×542）
// 大灰圆为 S 中的 Pareto 最优动作（5、10、12——Root），小圆为复制动作
// （6、7、2、3 等）以及由 Pareto 动作的线性组合得到的退化动作（4、8、9、11）；
// 箭头表示 in-tree 方向，y 沿箭头方向递增。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 759
#let H = 542
#let WCM = 13.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe UI", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let bigfill = rgb("#c6c6c6")
#let smallfill = rgb("#c7c7c7")
#let garrow = rgb("#898989")

// 小节点（白/浅灰填充、黑边、内写编号）
#let snode(x, y, label, r: 18.5) = {
  draw.circle(P(x, y), radius: r * u, fill: smallfill, stroke: st(ink, 2.6pt))
  txt(x, y + 1, label, size: 12pt)
}
// 大节点（灰填充、黑边、内写编号）
#let bnode(x, y, label, r: 65) = {
  draw.circle(P(x, y), radius: r * u, fill: bigfill, stroke: st(ink, 3.2pt))
  txt(x, y + 2, label, size: 12pt)
}
// 粗箭头（实心三角）
#let tarrow(a, b, w: 3.6pt, size: 20) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  draw.line(P(x0, y0), P(x1 - ux * size * 0.7, y1 - uy * size * 0.7), stroke: st(ink, w))
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.45, by + py * size * 0.45), P(bx - px * size * 0.45, by - py * size * 0.45), fill: ink, stroke: none, close: true)
}
// 灰色细箭头
#let garrow-fn(a, b, size: 12) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  draw.line(P(x0, y0), P(x1 - ux * size * 0.7, y1 - uy * size * 0.7), stroke: st(garrow, 2.2pt))
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.45, by + py * size * 0.45), P(bx - px * size * 0.45, by - py * size * 0.45), fill: garrow, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三条主箭头（in-tree 方向） ----
  tarrow((163, 145), (594, 147))       // 5 → 8 → 9 → 12
  tarrow((98, 345), (98, 218))         // 1 → 4 → 5
  tarrow((659, 345), (659, 220))       // 10 → 11 → 12

  // ---- 灰色“退化动作”指示箭头 ----
  garrow-fn((290, 288), (306, 172))
  garrow-fn((392, 288), (417, 172))
  garrow-fn((270, 310), (126, 310))
  garrow-fn((455, 310), (632, 310))
  txt(366, 292, [退化], size: 13.5pt)
  txt(366, 330, [动作], size: 13.5pt)

  // ---- 大节点与内部复制动作 ----
  bnode(98, 145, [5])
  snode(109, 108, [7], r: 17)
  snode(61, 162, [6], r: 17)
  bnode(98, 439, [1])
  snode(58, 430, [2], r: 16)
  snode(133, 457, [3], r: 15)
  bnode(659, 147, [12])
  txt(650, 72, [根], size: 13.5pt)
  bnode(659, 440, [10])

  // ---- 中间小节点（退化动作） ----
  snode(283, 147, [8], r: 20)
  snode(424, 147, [9], r: 20)
  snode(98, 309, [4], r: 18.5)
  snode(660, 309, [11], r: 18.5)
})
