// 图 7.6：沿流道方向（z）浓度剖面 c_in、c_m、c_w 的演化
// 蓝实线为不同 z 截面处的浓度分布，点线为混合杯浓度 c_m，虚线为壁面浓度 c_w；x 为竖直/深度方向。原图 1149 × 391 px
#set page(width: 15cm, height: 15 * 391 / 1149 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 22pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1149
#let H = 391
#let CW = 15
#let u = CW / W
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#000000")
#let c-line = rgb("#6ea6ce")

#let _arrow(a, b, thickness: 3.0pt, scale: 1.5) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴：原点 (360, 315)
  _arrow(P(360, 315), P(360, 40), thickness: 3.8pt, scale: 1.7)      // 竖直向上（x 方向）
  _arrow(P(360, 315), P(675, 315), thickness: 3.8pt, scale: 1.7)     // z 方向
  _arrow(P(360, 315), P(88, 212), thickness: 3.6pt, scale: 1.7)      // 深度方向
  draw.content(P(65, 262), text(size: 27pt, style: "italic")[x], anchor: "center")
  draw.content(P(690, 348), text(size: 27pt, style: "italic")[z], anchor: "center")

  // 虚线边界框
  let dash = (paint: c-ink, thickness: 2.2pt, dash: (10pt, 8pt))
  draw.line(P(92, 35), P(1055, 35), stroke: dash)      // 顶面后缘
  draw.line(P(92, 35), P(92, 235), stroke: dash)       // 左侧竖直
  draw.line(P(92, 225), P(1055, 225), stroke: dash)    // 底面后缘
  draw.line(P(675, 325), P(1055, 325), stroke: dash)   // 底面前缘延长

  // 入口浓度截面（最左，近乎竖直）
  draw.bezier(P(95, 38), P(290, 128), P(130, 58), P(220, 88), stroke: 3.6pt + c-line)
  draw.content(P(248, 138), text(size: 27pt)[$c_"in"$], anchor: "center")

  // 三个后续截面（随 z 增大，浓度边界层向流道内部扩展）
  draw.bezier(P(335, 45), P(565, 200), P(390, 60), P(472, 122), stroke: 3.6pt + c-line)
  draw.bezier(P(512, 52), P(805, 300), P(590, 120), P(700, 205), stroke: 3.6pt + c-line)
  draw.bezier(P(720, 58), P(1010, 315), P(810, 130), P(925, 225), stroke: 3.6pt + c-line)

  // 混合杯浓度 c_m（点线）
  draw.line(P(280, 100), P(1050, 228),
    stroke: (paint: c-line, thickness: 3.2pt, dash: (2pt, 5pt)))
  draw.content(P(1095, 232), text(size: 27pt)[$c_"m"$], anchor: "center")

  // 壁面浓度 c_w（虚线）
  draw.line(P(110, 78), P(1050, 320),
    stroke: (paint: c-line, thickness: 3.4pt, dash: (9pt, 7pt)))
  draw.content(P(1092, 330), text(size: 27pt)[$c_"w"$], anchor: "center")
})
