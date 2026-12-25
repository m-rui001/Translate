// 图 2.12：三元电解质能斯特层配置——离子 i 在 x=0 处反应，支持电解质 c_± 通量为零
// 浅灰框为 0 ≤ x ≤ L 的电解质层（左 L，右 0）；右侧粗黑竖条为 x=0 电极；
// 浅蓝 c_± 近乎水平；深蓝 c_i 在左边界层外线性下降；橙色电势 φ 从 0 上升。
// 原图 856 × 526 px
#set page(width: 10cm, height: 10 * 526 / 856 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 856
#let H = 526
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-grey = rgb("#eaeaea")
#let c-blue-l = rgb("#bcd6ed")
#let c-blue = rgb("#6ea6ce")
#let c-orange = rgb("#f4b68b")

// 电势 φ 曲线采样点（右端加速上升）
#let phi-pts = (
  (242, 431.5), (270, 428.7), (298, 427.0), (326, 425.7), (354, 424.1),
  (382, 422.3), (410, 420.3), (438, 418.4), (466, 416.3), (494, 414.1),
  (522, 411.8), (550, 409.4), (578, 407.0), (606, 404.9), (634, 402.6),
  (662, 398.8), (690, 393.5), (718, 387.0), (746, 379.6), (774, 372.6),
  (802, 364.7), (807, 363.3),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 灰色电解质层边框 =====================
  draw.rect(P(240, 24), P(812, 434), fill: none, stroke: 1.1pt + c-grey)

  // ===================== 浓度与电势曲线 =====================
  // 电势 φ（橙色，先画，交叉处被 c_i 覆盖）
  draw.line(..phi-pts.map(((x, y)) => P(x, y)), stroke: 3pt + c-orange)

  // c_i（深蓝）：左侧平直，L 之后线性下降
  draw.line(
    P(45, 363.5), P(240, 363.5), P(807, 405),
    stroke: 3pt + c-blue,
  )

  // c_±（浅蓝）：左侧平直，L 之后轻微线性上升
  draw.line(
    P(39, 101.5), P(240, 101.5), P(807, 75),
    stroke: 3pt + c-blue-l,
  )

  // ===================== x=0 电极（粗黑竖条）=====================
  draw.line(P(811, 24), P(811, 434), stroke: 2pt + c-ink)

  // ===================== 文字标注 =====================
  draw.content(P(106, 137), text(size: 17pt)[$c_(plus.minus "," "eq")$], anchor: "center")
  draw.content(P(438, 123), text(size: 17pt)[$c_(plus.minus)$], anchor: "center")
  draw.content(P(100, 339), text(size: 17pt)[$c_(i "," "eq")$], anchor: "center")
  draw.content(P(366, 345), text(size: 17pt)[$c_i$], anchor: "center")
  draw.content(P(732, 328), text(size: 17pt)[$phi.alt$], anchor: "center")
  draw.content(P(205, 423), text(size: 17pt)[$0$], anchor: "center")
  draw.content(P(239, 475), text(size: 17pt)[$L$], anchor: "center")
  draw.content(P(524, 480), text(size: 17pt)[$x$], anchor: "center")
  draw.content(P(804, 475), text(size: 17pt)[$0$], anchor: "center")
})
