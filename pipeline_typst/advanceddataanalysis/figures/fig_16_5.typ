// 图 16.5：结构方程/因子模型的路径图（圆形潜变量与残差、方形观测变量、带系数箭头）
#set page(width: 12cm, height: (12 * 435 / 692) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 692
#let H = 435
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 圆形节点
#let circ(x, y, r, label) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: 8pt, fill: ink, label), anchor: "center")
}
// 方形节点
#let boxn(x, y, w, h, label) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: 8pt, fill: ink, label), anchor: "center")
}
// 曲线箭头（二次贝塞尔近似为多段折线）
#let carrow(x1, y1, x2, y2, bend: 0.0, label: none, lx: 0, ly: 0) = {
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  let dx = x2 - x1
  let dy = y2 - y1
  let cx = mx - dy * bend
  let cy = my + dx * bend
  let pts2 = ()
  for i in range(0, 21) {
    let t = i / 20
    let a = (1 - t) * (1 - t)
    let b = 2 * (1 - t) * t
    let c = t * t
    pts2.push(P(a * x1 + b * cx + c * x2, a * y1 + b * cy + c * y2))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  if label != none {
    draw.content(P(lx, ly), text(size: 7pt, fill: ink, label), anchor: "center")
  }
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 顶部因子（圆）
  circ(135, 55, 28, [G1])
  circ(275, 55, 28, [G2])
  circ(560, 55, 28, [F3])
  // 观测变量（方）
  boxn(105, 248, 45, 30, [X1])
  boxn(218, 248, 45, 30, [X2])
  boxn(330, 248, 45, 30, [X3])
  boxn(440, 248, 45, 30, [X4])
  boxn(565, 248, 45, 30, [X5])
  boxn(655, 248, 45, 30, [X6])
  // 残差（圆）
  circ(105, 398, 28, [E1])
  circ(218, 398, 28, [E2])
  circ(330, 398, 28, [E3])
  circ(440, 398, 28, [E4])
  circ(565, 398, 28, [E5])
  circ(655, 398, 28, [E6])
  // 残差 → 观测变量 的直箭头
  for (x, yx) in ((105, 248), (218, 248), (330, 248), (440, 248), (565, 248), (655, 248)) {
    draw.line(P(x, 370), P(x, yx + 18), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  }
  // G1 出发的路径
  carrow(112, 75, 85, 228, bend: 0.28, label: [0.13], lx: 34, ly: 152)
  carrow(125, 82, 190, 230, bend: 0.10, label: [-0.45], lx: 165, ly: 152)
  carrow(145, 80, 315, 230, bend: -0.05, label: [0.86], lx: 243, ly: 168)
  carrow(160, 70, 420, 232, bend: -0.22, label: [-0.13], lx: 322, ly: 196)
  // G2 出发的路径
  carrow(270, 82, 120, 232, bend: 0.24, label: [-0.69], lx: 200, ly: 190)
  carrow(285, 80, 205, 232, bend: 0.02, label: [0.02], lx: 305, ly: 190)
  carrow(295, 70, 430, 232, bend: -0.18, label: [-0.20], lx: 380, ly: 178)
  carrow(255, 80, 325, 232, bend: 0.18, label: [0.03], lx: 402, ly: 220)
  // F3 出发的路径
  carrow(545, 80, 455, 232, bend: 0.16, label: [0.73], lx: 548, ly: 168)
  carrow(558, 83, 562, 232, bend: 0.00, label: [0.10], lx: 592, ly: 152)
  carrow(565, 83, 600, 232, bend: -0.12, label: [0.15], lx: 608, ly: 168)
  carrow(575, 78, 650, 232, bend: -0.20, label: [0.45], lx: 640, ly: 152)
})
