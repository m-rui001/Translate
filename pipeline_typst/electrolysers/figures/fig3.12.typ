// 图 3.12：混合控制（反应与传导均不可忽略）下沿电极厚度方向的分布
// 过电位 η/b 从最大值逐渐下降并在右端趋于平台；c/c₀ 基本保持在 1 附近略呈 U 形；
// i/i₀ 从 1 衰减到 L 处为 0；左侧边框带断轴缺口表示纵轴截断。原图 527 × 718 px
#set page(width: 8.5cm, height: 8.5 * 718 / 527 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 23pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 527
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

// 过电位 η/b 曲线（从左上角衰减到右端平台）
#let eta-pts = (
  (81, 40.0), (86, 47.9), (91, 53.9), (96, 59.0), (101, 63.4), (106, 67.9),
  (111, 73.0), (116, 77.6), (120, 81.0), (142, 98.2), (164, 114.4),
  (186, 128.7), (208, 141.0), (230, 151.8), (252, 161.5), (274, 169.9),
  (296, 176.8), (318, 183.0), (340, 188.0), (362, 192.3), (384, 195.0),
  (406, 197.1), (428, 198.1), (450, 198.2), (470, 198.0),
)

// 浓度 c/c₀ 曲线（近似为 1，中部略凹）
#let cc-pts = (
  (81, 321.0), (86, 321.3), (91, 321.8), (96, 322.5), (101, 323.0),
  (106, 323.4), (111, 323.8), (116, 324.2), (120, 324.5), (142, 326.7),
  (164, 328.6), (186, 330.0), (208, 331.2), (230, 332.3), (252, 333.3),
  (274, 334.2), (296, 335.0), (318, 335.6), (340, 336.0), (362, 336.3),
  (384, 336.5), (406, 336.5), (428, 336.3), (450, 335.9), (470, 335.5),
)

// 电流 i/i₀ 曲线（从 1 单调衰减到 0）
#let ii-pts = (
  (81, 321.0), (86, 332.8), (91, 338.4), (96, 353.0), (101, 363.2),
  (106, 372.2), (111, 381.1), (116, 389.7), (120, 396.5), (142, 432.8),
  (164, 465.3), (186, 494.2), (208, 519.4), (230, 540.8), (252, 559.0),
  (274, 574.6), (296, 587.5), (318, 598.1), (340, 606.8), (362, 613.5),
  (384, 618.9), (406, 622.6), (428, 624.6), (450, 625.8), (470, 627.0),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 三条分布曲线 =====================
  draw.line(..eta-pts.map(((x, y)) => P(x, y)), stroke: 4pt + c-blue-l)
  draw.line(..cc-pts.map(((x, y)) => P(x, y)), stroke: 4pt + c-blue-l)
  draw.line(..ii-pts.map(((x, y)) => P(x, y)), stroke: 4pt + c-blue-l)

  // ===================== 带断轴缺口的矩形边框 =====================
  draw.line(
    P(80, 24), P(472, 24), P(472, 631), P(80, 631), P(80, 244),
    stroke: 1.1pt + c-ink,
  )
  draw.line(
    P(80, 24), P(80, 202), P(60, 213), P(101, 230), P(80, 244),
    stroke: 1.1pt + c-ink,
  )

  // ===================== x 方向箭头 =====================
  draw.line(P(257, 672), P(337, 672), stroke: 2.6pt + c-ink)
  _head((357, 672), (1, 0), 20, 11, c-ink)

  // ===================== 文字 =====================
  draw.content(P(188.5, 71.5), text(size: 23pt)[$eta \/ b$], anchor: "center")
  draw.content(P(51.5, 312.5), text(size: 23pt)[$1$], anchor: "center")
  draw.content(P(249.5, 371.5), text(size: 23pt)[$c \/ c_0$], anchor: "center")
  draw.content(P(154, 541.5), text(size: 23pt)[$i \/ i_0$], anchor: "center")
  draw.content(P(54, 628), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(81, 667), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(222, 670.5), text(size: 23pt)[$x$], anchor: "center")
  draw.content(P(474, 662.5), text(size: 23pt)[$L$], anchor: "center")
})
