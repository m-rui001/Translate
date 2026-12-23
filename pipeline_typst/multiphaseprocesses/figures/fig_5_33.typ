// =====================================================================
// 图 5.33 —— 8 个优化输入的归一化最优值（分组柱状图，CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_33.png（1059×449 px）
//
// 内容：
//   * 横轴：n_dot(1-dodecene), n_dot(DMF), n_dot(n-decane), n_dot(cat),
//           T_R, p_R, y_CO, T_D；
//   * 纵轴：Normalized value at optimum [-]，0~1，主刻度 0.2；
//   * 每个输入两根柱：蓝 = Direct Kriging，红 = Direct ANN；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：1059 px → 15 cm
#let u = 15 / 1059
#set page(width: 15cm, height: 449 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（自原图取色）
// ---------------------------------------------------------------------
#let c-blue = rgb("#0EAEE5") // Direct Kriging
#let c-red  = rgb("#ED1C24") // Direct ANN
#let c-ink  = rgb("#1A1A1A") // 轴、文字与柱描边

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let x-left  = 85
#let x-right = 1045
#let y-top   = 20
#let y-bot   = 395.5
#let plot-h  = y-bot - y-top // 375.5 px 对应 0~1
#let bar-w   = 17  // 单柱宽
#let bar-off = 11  // 柱心距组中心
#let gc0     = 144 // 第一组中心
#let gdx     = 120.25 // 组间距
#let axis-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let bar-stroke  = stroke(paint: c-ink, thickness: 0.6pt)

// 8 个类别（Typst 数学内容）
#let cats = (
  [$dot(n)_"1-dodecene"$],
  [$dot(n)_"DMF"$],
  [$dot(n)_"n-decane"$],
  [$dot(n)_"cat"$],
  [$T_R$],
  [$p_R$],
  [$y_"CO"$],
  [$T_D$],
)
// 两组数值（蓝、红），由原图柱高反算：value = (y-bot - top) / plot-h
#let data = (
  (0.342, 0.342), (0.148, 0.158), (0.230, 0.209), (0.0, 0.0),
  (1.0, 1.0), (1.0, 1.0), (0.625, 0.606), (0.0, 0.0),
)

// 单根柱：从底线 y-bot 向上画到 value 对应高度
#let bar(cx, value, fill-col) = {
  if value <= 0 { return }
  let top = y-bot - value * plot-h
  draw.rect(P(cx - bar-w / 2, top), P(cx + bar-w / 2, y-bot),
    fill: fill-col, stroke: bar-stroke)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 1059×449
  draw.rect(P(0, 0), P(1059, 449), fill: white, stroke: none)

  // --- 绘图区边框 ---
  draw.rect(P(x-left, y-top), P(x-right, y-bot), stroke: axis-stroke)

  // --- 纵轴主刻度（左、右两侧向内）与数字 ---
  for k in range(0, 6) {
    let v = k * 0.2
    let y = y-bot - v * plot-h
    draw.line(P(x-left, y), P(x-left + 8, y), stroke: axis-stroke)
    draw.line(P(x-right, y), P(x-right - 8, y), stroke: axis-stroke)
    let lab = if v == 0 [0] else if v == 1 [1] else [#calc.round(v, digits: 1)]
    draw.content(P(x-left - 6, y), text(size: 9.5pt, fill: c-ink, lab), anchor: "east")
  }

  // --- 横轴刻度（上、下两侧向内）与柱对 ---
  for (i, (b, r)) in data.enumerate() {
    let gc = gc0 + i * gdx
    // 上下刻度短线
    draw.line(P(gc, y-bot), P(gc, y-bot - 8), stroke: axis-stroke)
    draw.line(P(gc, y-top), P(gc, y-top + 8), stroke: axis-stroke)
    // 左蓝右红两根柱
    bar(gc - bar-off, b, c-blue)
    bar(gc + bar-off, r, c-red)
    // 类别名
    draw.content(P(gc, 428), text(size: 10pt, fill: c-ink, cats.at(i)), anchor: "center")
  }

  // --- 纵轴标题（旋转 90°，居左） ---
  draw.content(P(24, (y-top + y-bot) / 2),
    rotate(-90deg, origin: center, reflow: false,
      text(size: 10pt, fill: c-ink)[Normalized value at optimum [-]]),
    anchor: "center")

  // --- 图例：白色圆角矩形框 + 两条色块 ---
  draw.rect(P(97, 31), P(305, 100), radius: 5 * u, fill: white,
    stroke: stroke(paint: rgb("#7F7F7F"), thickness: 0.7pt))
  draw.rect(P(110, 41), P(153, 61), fill: c-blue, stroke: none)
  draw.content(P(160, 51), text(size: 9.5pt, fill: c-ink)[Direct Kriging], anchor: "west")
  draw.rect(P(110, 70), P(153, 89), fill: c-red, stroke: none)
  draw.content(P(160, 79.5), text(size: 9.5pt, fill: c-ink)[Direct ANN], anchor: "west")
})
