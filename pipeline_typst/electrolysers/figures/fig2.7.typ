// 图 2.7：有通量物种 c 与零通量物种 c̃ 的浓度剖面，二者之和为恒定总浓度 C = c + c̃
// 横轴为位置 x（0 到 L），纵轴为浓度；深蓝水平线为 C，浅蓝上升线为 c̃，橙色下降线为 c。
// 有限通量物种向右输运引入 Stefan 流速 u（黑色箭头）。原图 974 × 654 px
#set page(width: 13cm, height: 13 * 654 / 974 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 19pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 974
#let H = 654
#let CW = 13
#let u = CW / W
// 像素坐标（左上原点、y 向下）→ CeTZ 坐标
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-darkblue = rgb("#1b5d8e")
#let c-lightblue = rgb("#bcd6ed")
#let c-orange = rgb("#f4b68b")

// 实心三角箭头（屏幕坐标）：tip 为箭尖，dir 为单位方向，len 为箭长，half 为半宽
#let _tri(tip, dir, len, half) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: c-ink, stroke: none,
  )
}

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴 =====================
  // 纵轴：从原点向上，箭尖位于 y≈27
  draw.line(P(60, 555), P(60, 48), stroke: 1.5pt + c-ink)
  _tri((60, 27), (0, -1), 21, 11)
  // 横轴：从原点向右，箭尖位于 x≈885
  draw.line(P(60, 555), P(865, 555), stroke: 1.5pt + c-ink)
  _tri((885, 555), (1, 0), 20, 10)

  // ===================== 三条浓度线 =====================
  // 总浓度 C = c + c̃：深蓝水平线（y≈93.5）
  draw.line(P(63, 93.5), P(804, 93.5), stroke: 3pt + c-darkblue)
  // 零通量物种 c̃：浅蓝上升直线，(63,253) → (808,166)
  draw.line(P(63, 253), P(808, 166), stroke: 3pt + c-lightblue)
  // 有限通量物种 c：橙色下降直线，(63,393.5) → (806,486.5)
  draw.line(P(63, 393.5), P(806, 486.5), stroke: 3pt + c-orange)

  // ===================== Stefan 流速 u =====================
  draw.line(P(659, 315), P(788, 315), stroke: 1.8pt + c-ink)
  _tri((807, 315), (1, 0), 20, 10)

  // ===================== 文字标注 =====================
  draw.content(P(512, 57), text(size: 19pt)[$C = c + tilde(c)$], anchor: "center")
  draw.content(P(419, 170), text(size: 19pt)[$tilde(c)$], anchor: "center")
  draw.content(P(419, 404), text(size: 19pt)[$c$], anchor: "center")
  draw.content(P(607, 317), text(size: 19pt)[$bold(u)$], anchor: "center")
  draw.content(P(51, 601), text(size: 19pt)[$0$], anchor: "center")
  draw.content(P(817, 606), text(size: 19pt)[$L$], anchor: "center")
  draw.content(P(923, 564), text(size: 19pt)[$x$], anchor: "center")
})
