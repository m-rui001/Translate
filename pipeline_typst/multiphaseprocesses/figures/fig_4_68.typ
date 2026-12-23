// =====================================================================
// 图 4.68 —— 端烯的钯催化氢羧基化反应方程式（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_68.png（657×109 px）
//
// 反应：R–CH2–CH=CH2 + CO + H2O  --[Pd]/水+表面活性剂-->  R–CH2–CH2–COOH
// 绘制约定：
//   * 所有化学键、原子标签与反应条件均为手写 CeTZ 矢量元素；
//   * 骨架坐标由原图像素量取，P(x, y) 将像素换算为 cm（y 向上）；
//   * 字体为原图的无衬线体（Arial）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：12 cm 宽，按原图比例 657 : 109
#let W = 12
#let u = W / 657
#set page(width: W * 1cm, height: 109 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板：原图为纯黑线条与文字
#let c-ink = rgb("#1A1A1A")

// 化学键线宽（原图约 1.6 px）
#let bond-stroke = stroke(paint: c-ink, thickness: 0.95pt)
// 原子标签（R、O、OH 等，约 17 px 字高）
#let atom-text(body) = text(size: 13pt, fill: c-ink, body)
// 反应条件文字（约 13 px 字高）
#let cond-text(body) = text(size: 11pt, fill: c-ink, body)

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(657, 109), fill: white, stroke: none)

  // =================================================================
  // 左侧：反应物  R–CH2–CH=CH2（端烯）
  // =================================================================
  // 取代基 R
  draw.content(P(21, 76), atom-text[R], anchor: "center")
  // 碳骨架：R–C1（上）–C2（下）=C3（上）
  draw.line(P(37.5, 78.0), P(63, 64.0), stroke: bond-stroke) // R–C1
  draw.line(P(63, 64.0), P(120, 96.0), stroke: bond-stroke) // C1–C2
  draw.line(P(120, 96.0), P(179, 63.5), stroke: bond-stroke) // C2=C3（主键）
  draw.line(P(122, 80.5), P(173, 54.0), stroke: bond-stroke) // C2=C3（副键，平行偏移）

  // =================================================================
  // 中间：反应箭头与条件
  // =================================================================
  // 反应主箭头（水平长线 + 开放式箭头头部）
  draw.line(P(206, 64), P(396, 64), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(
    P(388, 57), P(396, 64), P(388, 71),
    stroke: stroke(paint: c-ink, thickness: 1pt),
  )
  // 箭头上方：催化剂与反应气体
  draw.content(P(296, 44), cond-text[\[Pd\], CO, H#sub[2]O], anchor: "center")
  // 箭头下方：溶剂/表面活性剂
  draw.content(P(310, 83), cond-text[water, surfactant], anchor: "center")

  // =================================================================
  // 右侧：产物  R–CH2–CH2–COOH（羧酸）
  // =================================================================
  // 取代基 R
  draw.content(P(438, 78), atom-text[R], anchor: "center")
  // 碳骨架：R–C1（上）–C2（下）–C3（上，羰基碳）–OH
  draw.line(P(449, 74.0), P(481, 57.0), stroke: bond-stroke) // R–C1
  draw.line(P(481, 57.0), P(533, 84.0), stroke: bond-stroke) // C1–C2
  draw.line(P(533, 84.0), P(586, 57.5), stroke: bond-stroke) // C2–C3
  draw.line(P(586, 57.5), P(608, 69.0), stroke: bond-stroke) // C3–OH
  // 羰基 C=O：两条平行竖线
  draw.line(P(583.5, 57.5), P(583.5, 35.5), stroke: bond-stroke)
  draw.line(P(588.5, 57.5), P(588.5, 35.5), stroke: bond-stroke)
  // 羰基氧 O
  draw.content(P(586, 23.5), atom-text[O], anchor: "center")
  // 羟基 OH
  draw.content(P(629, 79), atom-text[OH], anchor: "center")
})
