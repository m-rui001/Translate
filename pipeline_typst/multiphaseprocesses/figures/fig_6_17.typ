// =====================================================================
// 图 6.17 —— 缩放后的 recourse 变量及其误差棒（MATLAB 风格柱点图，CeTZ 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_17.png（696×561 px）
//
// 内容：六个操作/设计参数（T_Reac、p_H2、p_CO、W_MeOH/W_DDC、T_Dec、c_Cat）
// 对应的缩放 recourse 变量（0~1），菱形标记为标称值，细竖线加端帽为误差范围：
//   T_Reac     : 1.00，范围 0 ~ 1（误差棒与坐标框重合）
//   p_H2       : 0.35，上界 0.947
//   p_CO       : 0.65，下界 0.052
//   W_MeOH/W_DDC: 0.80，下界 0.611
//   T_Dec、c_Cat: 0.00（无误差棒）
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：696 : 561，宽 24 cm
#let u = 24 / 696
#set page(width: 24cm, height: 561 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13.61pt, fill: rgb("#221F20"), lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 坐标框与数据映射（像素）
// ---------------------------------------------------------------------
#let c-ink = rgb("#221F20") // 坐标轴、文字、误差棒
#let c-axis-stroke = (paint: c-ink, thickness: 1.8pt, cap: "butt", join: "miter")
#let c-bar-stroke  = (paint: c-ink, thickness: 2.0pt, cap: "butt")

#let x-left  = 105.5 // 坐标框左边
#let x-right = 681.5 // 坐标框右边
#let y-top   = 26    // 坐标框上边（v = 1）
#let y-bot   = 471   // 坐标框下边（v = 0）

// 纵轴数值 v ∈ [0, 1] → 像素 y
#let Y(v) = y-bot - (y-bot - y-top) * v

// 六个横轴刻度的像素 x（间距 96 px，MATLAB 等距刻度）
#let xs = (153.5, 249.5, 345.5, 441.5, 537.5, 633.5)

// 误差棒端帽半宽（px）
#let cap-half = 10

// ---------------------------------------------------------------------
// 误差棒：竖线 + 上/下端帽
// ---------------------------------------------------------------------
#let error-bar(x, y0, y1, top-cap: false, bot-cap: false) = {
  draw.line(P(x, y0), P(x, y1), stroke: c-bar-stroke)
  if top-cap {
    draw.line(P(x - cap-half, y0), P(x + cap-half, y0), stroke: c-bar-stroke)
  }
  if bot-cap {
    draw.line(P(x - cap-half, y1), P(x + cap-half, y1), stroke: c-bar-stroke)
  }
}

// 菱形标记：空心（不填充，误差棒竖线从中间穿过），半对角线 rx × ry（px）
#let diamond(x, y, rx: 5.5, ry: 7.5) = draw.line(
  P(x, y - ry), P(x + rx, y), P(x, y + ry), P(x - rx, y),
  close: true,
  fill: none,
  stroke: (paint: c-ink, thickness: 1.6pt, join: "miter"),
)

// 旋转的横轴刻度标签（原图顺时针倾斜约 30°；变量名均为正体无衬线，下标缩小）
#let xlabel(x, body, dx: -3) = draw.content(
  P(x + dx, 481),
  rotate(-30deg, reflow: true, body),
  anchor: "north",
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(696, 561), fill: white, stroke: none)

  // --- 误差棒（先画，菱形与坐标框压在其上） ---
  // T_Reac：0 ~ 1（上端被菱形与上框线遮住，无独立端帽）
  error-bar(xs.at(0), y-top, y-bot)
  // p_H2：0 ~ 0.947，仅上端帽
  error-bar(xs.at(1), Y(0.947), y-bot, top-cap: true)
  // p_CO：0.052 ~ 1，仅下端帽
  error-bar(xs.at(2), y-top, Y(0.052), bot-cap: true)
  // W_MeOH/W_DDC：0.611 ~ 1，仅下端帽
  error-bar(xs.at(3), y-top, Y(0.611), bot-cap: true)

  // --- 坐标框与内向刻度线 ---
  draw.line(P(x-left, y-top), P(x-right, y-top), P(x-right, y-bot), P(x-left, y-bot), close: true, stroke: c-axis-stroke)
  let tick = 7 // 刻度线长度（px，向框内）
  for x in xs {
    draw.line(P(x, y-top), P(x, y-top + tick), stroke: c-axis-stroke)
    draw.line(P(x, y-bot), P(x, y-bot - tick), stroke: c-axis-stroke)
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = Y(v)
    draw.line(P(x-left, y), P(x-left + tick, y), stroke: c-axis-stroke)
    draw.line(P(x-right, y), P(x-right - tick, y), stroke: c-axis-stroke)
  }

  // --- 六个菱形标记（画在误差棒之上） ---
  let values = (1.0, 0.35, 0.65, 0.80, 0.0, 0.0)
  for (x, v) in xs.enumerate().map(((i, x)) => (x, values.at(i))) {
    diamond(x, Y(v))
  }

  // --- 纵轴刻度文字（右对齐） ---
  for (v, lab) in ((1.0, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0.0, "0")) {
    draw.content(P(98, Y(v)), text(size: 13.61pt, lab), anchor: "east")
  }

  // --- 纵轴标题（逆时针旋转 90°，居中于坐标框高度） ---
  draw.content(
    P(24.5, (y-top + y-bot) / 2),
    rotate(-90deg, reflow: true, text(size: 13.61pt)[Scaled recourse variable [-]]),
    anchor: "center",
  )

  // --- 横轴刻度标签（顺时针倾斜 30°） ---
  // T_Reac
  xlabel(xs.at(0), text(size: 12.53pt)[T#sub[反应]], dx: -10.5)
  // p_H2
  xlabel(xs.at(1), text(size: 12.53pt)[p#sub[H2]], dx: -4)
  // p_CO
  xlabel(xs.at(2), text(size: 12.53pt)[p#sub[CO]], dx: -5)
  // W_MeOH / W_DDC（分式：上下两行 + 分数线）
  xlabel(xs.at(3), text(size: 11.98pt)[
    #grid(
      columns: 1,
      align: center,
      row-gutter: 2.5pt,
      [W#sub[MeOH]],
      [#line(length: 42pt, stroke: 1.0pt)],
      [W#sub[DDC]],
    )
  ], dx: -34)
  // T_Dec
  xlabel(xs.at(4), text(size: 12.53pt)[T#sub[Dec]], dx: -7)
  // c_Cat
  xlabel(xs.at(5), text(size: 12.53pt)[c#sub[催化剂]], dx: -3)
})
