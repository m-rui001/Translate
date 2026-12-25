// =====================================================================
// spatial_velocity_moving_frame —— 运动坐标系下的空间速度示意（两连杆机构）
// 原图：pipeline_typst/manipulation/figures/spatial_velocity_moving_frame.png（1604×864 px）
// 左侧六棱柱基座 A（坐标系 x,y,z）、中间竖直圆柱（转轴 θ(t)）与右侧圆柱 B（x,y,z），
// 标注杆长 l0、l1、l2。全部为 CeTZ 矢量线稿重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 1604
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 864 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "en")

#let ellipse(cx, cy, rx, ry, stroke: 1.5pt, fill: white, start: 0deg, stop: 360deg) = {
  let n = if stop - start >= 360deg { 64 } else { 30 }
  let pts = range(n + 1).map(i => {
    let t = start + (stop - start) * i / n
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  if stop - start >= 360deg {
    draw.line(..pts, close: true, stroke: stroke, fill: fill)
  } else {
    draw.line(..pts, stroke: stroke)
  }
}
#let axis-arrow(x1, y1, x2, y2, col, th: 3.2pt, len: 26, w: 12) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th))
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x2, y2), P(x2 - len * ux + w * uy, y2 - len * uy - w * ux), stroke: (paint: col, thickness: th))
  draw.line(P(x2, y2), P(x2 - len * ux - w * uy, y2 - len * uy + w * ux), stroke: (paint: col, thickness: th))
}
#let dashv(x, y1, y2) = draw.line(P(x, y1), P(x, y2), stroke: (paint: black, thickness: 2.6pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(1604, 864), fill: white, stroke: none)

  let lw = 2.2pt

  // ---- 左侧六棱柱 A ----
  draw.line(P(55, 172), P(150, 145), P(365, 145), P(420, 172), P(360, 198), P(115, 200), close: true, stroke: lw)
  draw.line(P(115, 200), P(55, 172), stroke: lw)
  draw.line(P(55, 172), P(55, 680), P(115, 710), P(360, 695), P(360, 198), stroke: lw)
  draw.line(P(115, 200), P(115, 710), stroke: lw)
  draw.line(P(365, 145), P(365, 625), P(275, 675), stroke: lw)
  draw.line(P(275, 200), P(275, 675), stroke: lw)
  draw.line(P(360, 625), P(365, 625), stroke: lw)

  // ---- 基座到中间圆柱的水平轴 ----
  draw.line(P(360, 382), P(560, 382), P(560, 448), P(360, 448), close: true, fill: white, stroke: lw)
  draw.line(P(360, 448), P(360, 382), stroke: lw)
  draw.line(P(360, 385), P(345, 400), P(345, 445), P(360, 448), stroke: lw)

  // ---- 中间竖直圆柱 ----
  draw.rect(P(566, 160), P(846, 482), fill: white, stroke: none)
  draw.line(P(566, 160), P(566, 482), stroke: lw)
  draw.line(P(846, 160), P(846, 482), stroke: lw)
  ellipse(706, 160, 140, 30, stroke: lw, fill: white)
  ellipse(706, 480, 140, 30, stroke: lw, fill: white)
  // 中部环线
  ellipse(706, 305, 140, 30, stroke: lw, fill: none, start: 0deg, stop: 180deg)
  ellipse(706, 340, 140, 30, stroke: lw, fill: none, start: 0deg, stop: 180deg)

  // ---- 中间圆柱到右侧圆柱的水平轴 ----
  draw.line(P(846, 228), P(1135, 228), P(1135, 290), P(846, 290), close: true, fill: white, stroke: lw)
  draw.line(P(846, 290), P(846, 228), stroke: lw)
  draw.line(P(846, 255), P(1135, 255), stroke: (paint: black, thickness: 1.6pt))

  // ---- 右侧圆柱 B ----
  draw.rect(P(1135, 180), P(1415, 372), fill: white, stroke: none)
  draw.line(P(1135, 180), P(1135, 372), stroke: lw)
  draw.line(P(1415, 180), P(1415, 372), stroke: lw)
  ellipse(1275, 180, 140, 34, stroke: lw, fill: white)
  ellipse(1275, 372, 140, 34, stroke: lw, fill: white)

  // ---- 竖直虚线转轴 ----
  dashv(708, 18, 658)
  // 顶部向上箭头
  draw.line(P(708, 18), P(695, 44), stroke: 2.8pt)
  draw.line(P(708, 18), P(721, 44), stroke: 2.8pt)
  dashv(1280, 420, 660)
  // 中间轴下方旋转椭圆箭头 + θ(t)
  ellipse(712, 575, 88, 18, stroke: 2.4pt, fill: none, start: 0deg, stop: 360deg)
  // 旋转箭头头部（顶部小箭头）
  draw.line(P(746, 558), P(730, 548), stroke: 2.4pt)
  draw.line(P(746, 558), P(752, 572), stroke: 2.4pt)
  draw.content(P(850, 612), $theta(t)$, anchor: "center")

  // ---- 坐标系 A ----
  let ax = rgb("#0b3d91")
  let gx = rgb("#6aa84f")
  let rx = rgb("#cc0000")
  axis-arrow(200, 650, 200, 480, ax)
  axis-arrow(200, 650, 380, 668, gx)
  axis-arrow(200, 650, 65, 705, rx)
  draw.circle(P(200, 650), radius: 9 * u * 1cm, fill: black, stroke: none)
  draw.content(P(152, 600), text(size: 24pt)[A], anchor: "center")
  draw.content(P(200, 456), text(size: 12pt)[z], anchor: "center")
  draw.content(P(396, 680), text(size: 12pt)[y], anchor: "center")
  draw.content(P(42, 728), text(size: 12pt)[x], anchor: "center")

  // ---- 坐标系 B ----
  let bx = 1265
  let by = 260
  axis-arrow(bx, by, bx, 110, ax)
  axis-arrow(bx, by, 1460, 275, gx)
  axis-arrow(bx, by, 1115, 320, rx)
  draw.circle(P(bx, by), radius: 10 * u * 1cm, fill: black, stroke: none)
  draw.content(P(1282, 332), text(size: 24pt)[B], anchor: "center")

  // ---- 尺寸标注 l1, l2, l0 ----
  let dim = rgb("#3d4b5c")
  // l1: x=200 到 720，在 y=750
  draw.line(P(200, 750), P(720, 750), stroke: (paint: dim, thickness: 2.2pt))
  for (x, s) in ((200, 1), (720, -1)) {
    draw.line(P(x, 750), P(x + s * 12, 740), stroke: (paint: dim, thickness: 2.2pt))
    draw.line(P(x, 750), P(x + s * 12, 760), stroke: (paint: dim, thickness: 2.2pt))
  }
  draw.content(P(445, 805), $l_1$, anchor: "center")
  // l2: x=740 到 1278
  draw.line(P(740, 750), P(1278, 750), stroke: (paint: dim, thickness: 2.2pt))
  for (x, s) in ((740, 1), (1278, -1)) {
    draw.line(P(x, 750), P(x + s * 12, 740), stroke: (paint: dim, thickness: 2.2pt))
    draw.line(P(x, 750), P(x + s * 12, 760), stroke: (paint: dim, thickness: 2.2pt))
  }
  draw.content(P(1000, 806), $l_2$, anchor: "center")
  // l0: 竖直，x=1500，y=270 到 690
  draw.line(P(1500, 270), P(1500, 690), stroke: (paint: dim, thickness: 2.2pt))
  for (y, s) in ((270, 1), (690, -1)) {
    draw.line(P(1500, y), P(1490, y + s * 12), stroke: (paint: dim, thickness: 2.2pt))
    draw.line(P(1500, y), P(1510, y + s * 12), stroke: (paint: dim, thickness: 2.2pt))
  }
  draw.content(P(1535, 525), $l_0$, anchor: "center")
})
