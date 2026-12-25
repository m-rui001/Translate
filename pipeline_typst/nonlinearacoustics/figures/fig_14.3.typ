// =====================================================================
// 图 14.3 —— 悬浮颗粒介质中两束交叉声波的波矢与宽度几何
// 原图：figures/fig_14.3.png（414×610 px）
//   竖直声束与斜声束交叉，标注波矢 k₁、k₂、k₃、k₄、夹角 θ、宽度 w
//   坐标 X（向右）、Z（向下）；文字 Particle Suspension
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 414
#let H = 610
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#let arrow(a, b, stroke: 2.4pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let hx = b.at(0) - 15 * ux
  let hy = b.at(1) - 15 * uy
  let nx = -uy * 6
  let ny = ux * 6
  draw.line(P(hx + nx, hy + ny), P(b.at(0), b.at(1)), P(hx - nx, hy - ny), stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 竖直声束（宽度 w，两条粗边界之间）----------------
  // 边界线：x=140 与 x=282，从 y=12 到 y=500
  // 内部横向细线（表示波前）
  for j in range(0, 27) {
    let y = 22 + j * 18.3
    draw.line(P(142, y), P(280, y), stroke: 0.9pt)
  }
  // 中央轴
  draw.line(P(211, 12), P(211, 500), stroke: 1.7pt)
  arrow((211, 22), (211, 168), stroke: 2.4pt)
  draw.content(P(225, 86), text(size: 13pt, weight: "bold")[k#sub[1]], anchor: "west")
  arrow((211, 372), (211, 478), stroke: 2.2pt)
  draw.content(P(225, 420), text(size: 13pt, weight: "bold")[k#sub[2]], anchor: "west")

  // ---------------- 斜声束 1（左上→右下）：k3 ----------------
  // 由两条粗平行边界和内部细线构成
  let dir1 = (0.62, 0.78) // 方向向量（屏幕）
  let perp1 = (-0.78, 0.62)
  // 左上边界条带：中心线经过 (68,150)，宽度约 110
  let c1a = (65, 163)
  let c1b = (252, 390)
  // 画斜条带的细线（沿方向）
  let n1 = 8
  for j in range(0, n1 + 1) {
    let off = (j - n1 / 2) * 13
    let ox = perp1.at(0) * off
    let oy = perp1.at(1) * off
    draw.line(P(c1a.at(0) + ox, c1a.at(1) + oy), P(c1b.at(0) + ox, c1b.at(1) + oy), stroke: 0.9pt)
  }
  // 中心轴与箭头
  arrow((62, 160), (132, 248), stroke: 2.2pt)
  draw.content(P(100, 185), text(size: 13pt, weight: "bold")[k#sub[3]], anchor: "center")

  // ---------------- 斜声束 2（右上→左下）：k4 ----------------
  let c2a = (350, 165)
  let c2b = (162, 392)
  let perp2 = (0.78, 0.62)
  for j in range(0, n1 + 1) {
    let off = (j - n1 / 2) * 13
    let ox = perp2.at(0) * off
    let oy = perp2.at(1) * off
    draw.line(P(c2a.at(0) + ox, c2a.at(1) + oy), P(c2b.at(0) + ox, c2b.at(1) + oy), stroke: 0.9pt)
  }
  arrow((280, 250), (338, 195), stroke: 2.2pt)
  draw.content(P(315, 185), text(size: 13pt, weight: "bold")[k#sub[4]], anchor: "center")

  // ---------------- 交叉区菱形轮廓与阴影 ----------------
  // 交叉区域约在 (211, 265)：叠加菱形细网格
  let diam = ((211, 205), (283, 268), (211, 335), (139, 268))
  draw.line(..diam.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.6pt)
  // 交叉区内部斜纹（两个方向）
  for j in range(0, 7) {
    let t = (j + 1) / 8
    draw.line(P(211, 205 + 126 * t * 0.1), P(211 + 72 * (1 - t), 268 + 67 * t), stroke: 0.5pt)
  }

  // 夹角 θ 弧（顶部竖直轴与斜束之间）
  draw.line(P(211, 145), P(240, 136), stroke: 1.2pt)
  draw.content(P(240, 132), text(size: 13pt, weight: "bold")[θ], anchor: "west")

  // 坐标轴 X（向右）与 Z（向下）
  arrow((300, 268), (388, 268), stroke: 1.8pt)
  draw.content(P(401, 268), text(size: 13pt, weight: "bold")[X], anchor: "west")
  arrow((211, 505), (211, 562), stroke: 1.8pt)
  draw.content(P(225, 545), text(size: 13pt, weight: "bold")[Z], anchor: "west")

  // 宽度 w 双箭头
  draw.line(P(142, 578), P(280, 578), stroke: 1.6pt)
  draw.line(P(142, 578), P(156, 572), stroke: 1.5pt)
  draw.line(P(142, 578), P(156, 584), stroke: 1.5pt)
  draw.line(P(280, 578), P(266, 572), stroke: 1.5pt)
  draw.line(P(280, 578), P(266, 584), stroke: 1.5pt)
  draw.content(P(211, 600), text(size: 13pt, weight: "bold")[w], anchor: "center")

  // 粗边界线（竖直声束两侧，最上层）
  draw.line(P(140, 12), P(140, 500), stroke: 2.4pt)
  draw.line(P(282, 12), P(282, 500), stroke: 2.4pt)
  // 竖直声束顶底横线
  draw.line(P(140, 12), P(282, 12), stroke: 2.2pt)
  draw.line(P(140, 500), P(282, 500), stroke: 2.2pt)

  // 文字
  draw.content(P(10, 380), text(size: 12pt)[粒子], anchor: "west")
  draw.content(P(10, 402), text(size: 12pt)[悬浮], anchor: "west")
})
