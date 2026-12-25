// =====================================================================
// 图 7.1 —— 气体体积元内的分子运动与速度分量（Lx, Ly, Lz 长方体）
// 原图：pipeline_typst/understandingacoustics/figures/fig_7_1.png（717×423 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 717
#let Hp = 423
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let grey = luma(140)

// 双箭头尺寸线
#let dim(p0, p1, w: 10) = {
  draw.line(p0, p1, stroke: 0.8pt + ink)
  let (xa, ya) = p0
  let (xb, yb) = p1
  let dx = xb - xa
  let dy = yb - ya
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  for (x, y, s) in ((xa, ya, 1), (xb, yb, -1)) {
    draw.line(P(x, y), P(x + s * ux * w - uy * 5, y + s * uy * w + ux * 5), stroke: 0.8pt + ink)
    draw.line(P(x, y), P(x + s * ux * w + uy * 5, y + s * uy * w - ux * 5), stroke: 0.8pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 长方体：前面矩形与右侧/顶面斜边
  draw.rect(P(86, 54), P(608, 374), stroke: 2.0pt + ink, fill: white)
  draw.line(P(86, 54), P(132, 24), P(654, 24), P(608, 54), stroke: 2.0pt + ink)
  draw.line(P(654, 24), P(654, 344), P(608, 374), stroke: 2.0pt + ink)

  // 内部随机分子（实心圆点）
  let dots = (
    (132, 96), (192, 90), (240, 86), (300, 102), (344, 106), (430, 112), (476, 104), (530, 116),
    (118, 134), (160, 148), (224, 150), (262, 142), (336, 160), (388, 186), (456, 160), (522, 162),
    (126, 196), (184, 220), (262, 206), (330, 226), (390, 220), (444, 240), (558, 196),
    (108, 248), (168, 270), (206, 254), (252, 266), (306, 248), (366, 274), (540, 250),
    (150, 320), (242, 316), (300, 330), (410, 312), (540, 300), (588, 324),
    (110, 346), (200, 358), (280, 350), (360, 344), (430, 358), (500, 338), (566, 356),
  )
  for (dx, dy) in dots {
    draw.circle(P(dx, dy), radius: 8.5 * u, fill: ink, stroke: none)
  }

  // 选中分子的速度矢量 vy 与 vx
  draw.line(P(524, 270), P(580, 232), stroke: 1.2pt + ink)
  // 箭头（右上）
  draw.line(P(580, 232), P(566, 236), stroke: 1.2pt + ink)
  draw.line(P(580, 232), P(574, 246), stroke: 1.2pt + ink)
  draw.content(P(594, 208), text(size: 13pt, style: "italic")[v], anchor: "west")
  draw.line(P(604, 198), P(614, 214), stroke: 0.8pt + ink)

  draw.line(P(524, 270), P(600, 270), stroke: 1.2pt + ink)
  draw.line(P(600, 270), P(586, 264), stroke: 1.2pt + ink)
  draw.line(P(600, 270), P(586, 276), stroke: 1.2pt + ink)
  draw.content(P(596, 286), text(size: 12pt)[$v_x$], anchor: "center")

  // 尺寸标注 Lx, Ly, Lz
  // Ly（左侧竖直）
  draw.line(P(32, 54), P(32, 374), stroke: 0.7pt + ink)
  for yy in (54, 374) {
    draw.line(P(24, yy), P(40, yy), stroke: 0.7pt + ink)
    draw.line(P(32, yy), P(40, yy + (if yy == 54 { 8 } else { -8 })), stroke: 0.7pt + ink)
    draw.line(P(32, yy), P(24, yy + (if yy == 54 { 8 } else { -8 })), stroke: 0.7pt + ink)
  }
  draw.content(P(16, 210), text(size: 13pt)[$L_y$], anchor: "center")
  // Lx（底部水平）
  draw.line(P(86, 404), P(608, 404), stroke: 0.7pt + ink)
  draw.line(P(86, 388), P(86, 412), stroke: 0.7pt + ink)
  draw.line(P(608, 388), P(608, 412), stroke: 0.7pt + ink)
  draw.line(P(86, 404), P(96, 398), stroke: 0.7pt + ink)
  draw.line(P(86, 404), P(96, 410), stroke: 0.7pt + ink)
  draw.line(P(608, 404), P(598, 398), stroke: 0.7pt + ink)
  draw.line(P(608, 404), P(598, 410), stroke: 0.7pt + ink)
  draw.content(P(345, 408), text(size: 13pt)[$L_x$], anchor: "center")
  // Lz（左上斜向深度）
  draw.line(P(28, 44), P(78, 20), stroke: 0.7pt + ink)
  draw.line(P(28, 44), P(36, 36), stroke: 0.7pt + ink)
  draw.line(P(28, 44), P(42, 44), stroke: 0.7pt + ink)
  draw.line(P(78, 20), P(64, 18), stroke: 0.7pt + ink)
  draw.line(P(78, 20), P(72, 30), stroke: 0.7pt + ink)
  draw.content(P(72, 6), text(size: 13pt)[$L_z$], anchor: "center")
})
