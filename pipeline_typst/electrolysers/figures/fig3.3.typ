// 图 3.3：多孔介质中流动的迂曲度（tortuosity）定义
// 两个浅蓝区域为固体骨架，中间白色弯曲通道为孔隙；黑色曲线为孔内流线；
// 左侧灰色小箭头为表观（超级ficial）流速 U = εu；虚线平行四边形为一代表性单元，
// 单元内灰色箭头为孔隙尺度流速 u_pore，τ = u_pore/u 为迂曲度；底部长双向箭头为宏观尺度 l，
// 沿孔道两端的弧长标为 l_∥。原图 1060 × 668 px
#set page(width: 13cm, height: 13 * 668 / 1060 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1060
#let H = 668
#let CW = 13
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")
#let c-grey-a = rgb("#a9a9a9")
#let c-grey-b = rgb("#c4c4c4")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 任意方向箭头（像素坐标）
#let _arrow(from, tip, col, half: 9, len: 18, thickness: 1.8pt) = {
  let dx = tip.at(0) - from.at(0)
  let dy = tip.at(1) - from.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(from.at(0), from.at(1)), P(tip.at(0) - ux * len, tip.at(1) - uy * len), stroke: thickness + col)
  _head(tip, (ux, uy), len, half, col)
}

// 上骨架下边界（白色通道上缘）
#let top-edge = (
  (141, 180), (170, 158), (200, 138), (230, 124), (265, 112), (300, 107),
  (340, 106), (385, 116), (425, 132), (465, 150), (505, 162), (545, 172),
  (585, 184), (625, 200), (665, 220), (700, 245), (735, 275), (770, 305),
  (805, 330), (840, 350), (875, 362), (910, 364), (945, 356), (980, 340),
  (1019, 320),
)

// 下骨架上边界（白色通道下缘）
#let bot-edge = (
  (141, 353), (170, 330), (200, 312), (230, 297), (265, 285), (305, 282),
  (345, 291), (385, 307), (425, 328), (465, 350), (505, 372), (545, 396),
  (585, 420), (625, 442), (665, 462), (700, 480), (735, 498), (770, 514),
  (805, 527), (840, 539), (875, 548), (910, 552), (945, 550), (980, 538),
  (1019, 514),
)

// 黑色流线
#let stream-pts = (
  (172, 220), (200, 203), (230, 191), (260, 185), (300, 191), (350, 205),
  (400, 225), (450, 248), (500, 273), (550, 300), (600, 328), (650, 355),
  (700, 382), (750, 408), (800, 430), (850, 447), (900, 455), (940, 453),
  (975, 440), (1000, 428),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 固体骨架（上下两块浅蓝区域，形成弯曲通道）=====================
  draw.line(
    ..(top-edge + ((1019, 68), (141, 68))).map(((x, y)) => P(x, y)),
    close: true, fill: c-blue-l, stroke: none,
  )
  draw.line(
    ..(bot-edge + ((1019, 571), (141, 571))).map(((x, y)) => P(x, y)),
    close: true, fill: c-blue-l, stroke: none,
  )

  // ===================== 左侧表观流速 U 的灰色小箭头阵列 =====================
  for i in range(12) {
    let y = 84 + i * 38.6
    _arrow((78, y), (104, y), c-grey-a, half: 7, len: 12, thickness: 1.1pt)
  }

  // ===================== 流线与两端箭头 =====================
  draw.line(..stream-pts.map(((x, y)) => P(x, y)), stroke: 2.2pt + c-ink)
  _arrow((172, 220), (141, 249), c-ink, half: 9, len: 20, thickness: 2.2pt)
  _arrow((1000, 428), (1021, 414), c-ink, half: 9, len: 20, thickness: 2.2pt)

  // ===================== 代表性单元（虚线四边形）=====================
  for (a, b) in (
    ((490, 163), (593, 163)),
    ((490, 163), (412, 318)),
    ((593, 163), (531, 380)),
    ((412, 318), (531, 380)),
  ) {
    draw.line(
      P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: c-ink, thickness: 1.3pt, dash: (6.9pt, 4.2pt)),
    )
  }

  // ===================== 单元内孔隙尺度流速（灰色箭头）=====================
  _arrow((470, 188), (648, 398), c-grey-b, half: 8, len: 16, thickness: 1.6pt)
  _arrow((460, 214), (628, 400), c-grey-b, half: 8, len: 16, thickness: 1.6pt)
  _arrow((418, 322), (530, 384), c-grey-b, half: 8, len: 16, thickness: 1.6pt)
  _arrow((442, 300), (552, 380), c-grey-b, half: 8, len: 16, thickness: 1.6pt)
  // 单元内绕流回路（灰色弧线箭头）
  draw.line(
    ..((480, 190), (545, 196), (620, 232), (676, 300), (690, 365), (650, 400), (590, 402), (540, 388)).map(((x, y)) => P(x, y)),
    stroke: 1.6pt + c-grey-b,
  )
  _arrow((540, 388), (512, 376), c-grey-b, half: 8, len: 16, thickness: 1.6pt)

  // ===================== 顶部两个尺度箭头 =====================
  _arrow((490, 163), (598, 163), c-ink, half: 9, len: 18, thickness: 2.2pt)
  _arrow((555, 200), (597, 225), c-ink, half: 9, len: 18, thickness: 2.2pt)

  // ===================== 外框与底部尺度 l 双向箭头 =====================
  draw.rect(P(141, 68), P(1019, 572), fill: none, stroke: 1.3pt + c-ink)
  draw.line(P(165, 597), P(997, 597), stroke: 2pt + c-ink)
  _head((145, 597), (-1, 0), 20, 9, c-ink)
  _head((1017, 597), (1, 0), 20, 9, c-ink)

  // ===================== 文字 =====================
  draw.content(P(115, 40), text(size: 17.5pt)[$U = epsilon u$], anchor: "center")
  draw.content(P(735, 156), text(size: 17.5pt)[$u = u_"pore" \/ tau$], anchor: "center")
  draw.content(P(664, 229), text(size: 17.5pt)[$u_"pore"$], anchor: "center")
  draw.content(P(994, 395), text(size: 17.5pt)[$l_(parallel)$], anchor: "center")
  draw.content(P(538, 640), text(size: 17.5pt)[$l$], anchor: "center")
})
