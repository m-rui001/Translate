// =====================================================================
// impedance-based-flip-up —— 基于阻抗控制的翻转三阶段示意（手绘风格矢量重绘）
// 原图：pipeline_typst/manipulation/figures/impedance-based-flip-up.jpeg（1176×460 px）
// 三幅子图：平放 → 倾斜 → 近乎竖直；蓝色方块、红色弹簧、绿色翻转箭头、mg 重力。
// 手绘笔触以平滑折线近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1176
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 460 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let blue = rgb("#2e75b6")
#let red = rgb("#c00000")
#let green = rgb("#2ca02c")

#let arrowhead(x, y, dx, dy, col, len: 14, w: 7) = {
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x, y), P(x - len * ux + w * uy, y - len * uy - w * ux), stroke: (paint: col, thickness: 2.2pt))
  draw.line(P(x, y), P(x - len * ux - w * uy, y - len * uy + w * ux), stroke: (paint: col, thickness: 2.2pt))
}
#let spring(x1, y1, x2, y2) = {
  // 用小折线表示弹簧（红）
  let n = 8
  let pts = range(n + 1).map(i => {
    let t = i / n
    let x = x1 + (x2 - x1) * t
    let y = y1 + (y2 - y1) * t
    let off = if i == 0 or i == n { 0 } else { 4 * calc.sin(i * calc.pi) * (if calc.rem(i, 2) == 0 { 1 } else { -1 }) }
    (x, y + off)
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: red, thickness: 2.2pt))
  draw.circle(P(x1, y1), radius: 4 * u * 1cm, fill: red, stroke: none)
  draw.circle(P(x2, y2), radius: 4 * u * 1cm, fill: red, stroke: none)
}
#let wall-ground(wx, gy, gx1, gx2) = {
  draw.line(P(wx, 140), P(wx, gy), P(gx2, gy), stroke: 2.6pt)
  // 墙/地阴影短线
  for k in range(8) {
    let y = 160 + 22 * k
    draw.line(P(wx - 22, y), P(wx - 2, y + 12), stroke: 1.4pt)
  }
  for k in range(9) {
    let x = gx1 + 24 * k
    draw.line(P(x, gy + 6), P(x - 10, gy + 26), stroke: 1.4pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1176, 460), fill: white, stroke: none)

  // ================= 子图 1：方块平放 =================
  wall-ground(75, 335, 35, 360)
  // 蓝色方块
  draw.rect(P(205, 235), P(315, 335), fill: blue, stroke: rgb("#1f4e79"))
  // 弹簧（墙→方块左上角）
  spring(88, 170, 205, 240)
  // 绿色翻转箭头（沿方块顶面）
  draw.line(P(225, 222), P(330, 250), stroke: (paint: green, thickness: 2.6pt))
  arrowhead(330, 250, 105, 28, green)
  // 重力 mg
  draw.circle(P(190, 270), radius: 6 * u * 1cm, fill: blue, stroke: none)
  draw.line(P(190, 276), P(190, 375), stroke: 2.4pt)
  arrowhead(190, 375, 0, 1, black)
  draw.content(P(225, 388), text(size: 9pt, style: "italic")[m g], anchor: "center")

  // ================= 子图 2：方块倾斜 =================
  wall-ground(495, 335, 460, 770)
  // 倾斜方块（逆时针约 30°）
  let blk2 = ((530, 285), (610, 178), (705, 232), (625, 342))
  draw.line(..blk2.map(p => P(p.at(0), p.at(1))), close: true, fill: blue, stroke: rgb("#1f4e79"))
  // 弹簧（墙→方块左上）
  spring(512, 155, 600, 205)
  // 绿色箭头（沿顶面向右）
  draw.line(P(650, 195), P(768, 220), stroke: (paint: green, thickness: 2.6pt))
  arrowhead(768, 220, 118, 25, green)
  // 重力
  draw.circle(P(635, 245), radius: 6 * u * 1cm, fill: blue, stroke: none)
  draw.line(P(635, 251), P(635, 360), stroke: 2.4pt)
  arrowhead(635, 360, 0, 1, black)
  draw.content(P(675, 375), text(size: 9pt, style: "italic")[m g], anchor: "center")

  // ================= 子图 3：方块近竖直 =================
  wall-ground(900, 335, 865, 1175)
  // 近竖直方块
  let blk3 = ((910, 330), (965, 155), (1065, 175), (1010, 345))
  draw.line(..blk3.map(p => P(p.at(0), p.at(1))), close: true, fill: blue, stroke: rgb("#1f4e79"))
  // 弹簧（墙上→方块顶部）
  spring(925, 150, 975, 95)
  // 绿色箭头（向上翻）
  draw.line(P(990, 105), P(1085, 80), stroke: (paint: green, thickness: 2.6pt))
  arrowhead(1085, 80, 95, -25, green)
  // 重力
  draw.circle(P(995, 250), radius: 6 * u * 1cm, fill: blue, stroke: none)
  draw.line(P(995, 256), P(1005, 385), stroke: 2.4pt)
  arrowhead(1005, 385, 10, 129, black)
  draw.content(P(1050, 400), text(size: 9pt, style: "italic")[m g], anchor: "center")
})
