// =====================================================================
// brick_on_half_plane —— 砖块置于半平面上的受力示意（手绘风格矢量重绘）
// 原图：pipeline_typst/manipulation/figures/brick_on_half_plane.jpg（1625×1000 px）
// 橙色砖块、绿色法向力、红色切向力、蓝色 z 轴力矩箭头、重力 mg。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1625
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 1000 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "en")

#let green = rgb("#2ca02c")
#let blue = rgb("#2e75d6")
#let red = rgb("#d62728")
#let orange = rgb("#e69138")

#let hand-arrow(x1, y1, x2, y2, col, th: 2.6pt, len: 34, w: 18) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - len * ux + w * uy, y2 - len * uy - w * ux), stroke: (paint: col, thickness: th))
  draw.line(P(x2, y2), P(x2 - len * ux - w * uy, y2 - len * uy + w * ux), stroke: (paint: col, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(1625, 1000), fill: white, stroke: none)

  // 地面线
  draw.line(P(0, 560), P(1625, 560), stroke: 3.2pt)
  // 地面阴影斜线
  for k in range(14) {
    let x = 120 + 100 * k
    draw.line(P(x, 690), P(x + 40, 590), stroke: 2.2pt)
  }

  // 橙色砖块
  draw.rect(P(515, 205), P(1155, 560), fill: rgb("#fbe5d0").transparentize(55%), stroke: (paint: orange, thickness: 2.6pt))
  // 内部橙色斜线
  for k in range(11) {
    let x = 535 + 50 * k
    draw.line(P(x, 545), P(x + 235, 225), stroke: (paint: orange, thickness: 1.8pt))
  }

  // 左侧法向力（绿色向上）
  hand-arrow(515, 558, 515, 212, green, th: 3pt, len: 34, w: 18)
  // 右侧法向力
  hand-arrow(1155, 558, 1155, 212, green, th: 3pt, len: 34, w: 18)
  // 左侧切向力（红色向右）
  hand-arrow(515, 548, 690, 548, red, th: 3pt, len: 34, w: 18)
  // 右侧切向力
  hand-arrow(1155, 548, 1320, 548, red, th: 3pt, len: 34, w: 18)

  // 蓝色 z 轴弧形箭头（左/右接触点）
  draw.line(P(515, 420), P(495, 405), P(488, 388), P(492, 372), P(496, 360), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(497, 360), P(484, 372), stroke: (paint: blue, thickness: 2.4pt))
  draw.line(P(497, 360), P(510, 370), stroke: (paint: blue, thickness: 2.4pt))
  draw.line(P(1155, 415), P(1135, 400), P(1130, 383), P(1134, 367), P(1138, 355), stroke: (paint: blue, thickness: 3pt))
  draw.line(P(1140, 355), P(1127, 367), stroke: (paint: blue, thickness: 2.4pt))
  draw.line(P(1140, 355), P(1153, 365), stroke: (paint: blue, thickness: 2.4pt))

  // 重力 mg（黑色向下）
  hand-arrow(800, 395, 800, 805, black, th: 3pt, len: 30, w: 22)
  draw.content(P(900, 880), text(size: 30pt, style: "italic")[m g], anchor: "center")

  // 标注
  draw.content(P(350, 478), $C_1$, anchor: "center")
  draw.content(P(1305, 482), $C_2$, anchor: "center")
  draw.content(P(450, 405), $z$, anchor: "center")
  draw.content(P(1170, 360), $z$, anchor: "center")
  draw.content(P(620, 640), $x$, anchor: "center")
  draw.content(P(1275, 622), $x$, anchor: "center")
  draw.content(P(355, 105), text(size: 22pt, fill: green)[$f_(C_1)$], anchor: "center")
  draw.content(P(1270, 95), text(size: 22pt, fill: green)[$f_(C_2)$], anchor: "center")
})
