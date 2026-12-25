// 图 3.11：欧姆控制（传导受限）下沿电极厚度方向的分布
// 过电位 η/b 为常数；浓度 c/c₀ 与电流 i/i₀ 都从 1 衰减到 0，i/i₀ 衰减更快；
// 左侧边框带断轴缺口表示纵轴截断。原图 529 × 718 px
#set page(width: 8.5cm, height: 8.5 * 718 / 529 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 23pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 529
#let H = 718
#let CW = 8.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")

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

// c/c₀ 曲线采样点（上支，较慢衰减到 0）
#let c-c0-pts = (
  (80, 301.0), (86, 331.0), (92, 354.2), (98, 370.1), (104, 387.3), (110, 403.6),
  (116, 422.5), (120, 434.1), (140, 482.1), (160, 517.5), (180, 541.2),
  (200, 557.9), (220, 570.9), (240, 580.8), (260, 587.9), (280, 594.0),
  (300, 600.2), (317, 604.9), (334, 608.6), (351, 611.3), (368, 613.3),
  (385, 615.3), (402, 617.3), (419, 619.4), (436, 621.5), (453, 623.4),
  (469, 625.0),
)

// i/i₀ 曲线采样点（下支，较快衰减到 0）
#let i-i0-pts = (
  (80, 301.0), (82, 305.0), (84, 332.0), (86, 360.0), (88, 378.0), (90, 392.0),
  (92, 402.6), (94, 412.2), (96, 421.2), (98, 430.0), (100, 438.6),
  (120, 512.4), (140, 551.8), (160, 572.7), (180, 585.9), (200, 595.6),
  (220, 603.2), (240, 609.1), (260, 613.7), (280, 616.8), (300, 619.0),
  (317, 620.7), (334, 622.6), (351, 624.5), (368, 626.3), (385, 627.5),
  (402, 628.4), (419, 629.3), (436, 629.8), (453, 630.1), (469, 630.3),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== η/b 常数水平线 =====================
  draw.line(P(80, 111), P(470, 111), stroke: 4pt + c-blue-l)

  // ===================== 浓度与电流衰减曲线 =====================
  draw.line(..c-c0-pts.map(((x, y)) => P(x, y)), stroke: 4pt + c-blue-l)
  draw.line(..i-i0-pts.map(((x, y)) => P(x, y)), stroke: 4pt + c-blue-l)

  // ===================== 带断轴缺口的矩形边框 =====================
  draw.line(
    P(79, 23), P(471, 23), P(471, 633), P(79, 633), P(79, 242.5),
    stroke: 1.1pt + c-ink,
  )
  draw.line(
    P(79, 23), P(79, 204), P(60, 213.5), P(101, 230), P(79, 242.5),
    stroke: 1.1pt + c-ink,
  )

  // ===================== x 方向箭头 =====================
  draw.line(P(255, 671.5), P(336, 671.5), stroke: 2.6pt + c-ink)
  _head((356, 671.5), (1, 0), 20, 11, c-ink)

  // ===================== 文字 =====================
  draw.content(P(188.5, 71.5), text(size: 23pt)[$eta \/ b$], anchor: "center")
  draw.content(P(51.5, 312.5), text(size: 23pt)[$1$], anchor: "center")
  draw.content(P(217, 508), text(size: 23pt)[$c \/ c_0$], anchor: "center")
  draw.content(P(127, 603), text(size: 23pt)[$i \/ i_0$], anchor: "center")
  draw.content(P(54, 628), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(81, 667), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(221, 668), text(size: 23pt)[$x$], anchor: "center")
  draw.content(P(474, 662.5), text(size: 23pt)[$L$], anchor: "center")
})
