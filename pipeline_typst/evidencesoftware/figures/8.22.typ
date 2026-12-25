// =====================================================================
// 图 8.22 —— 批处理与在线系统调试各种程序所花费的时间（水平小提琴图）
// 原图：figures/8.22.png（747×616 px）
// 横轴：时间（分钟，0–10000）；纵轴 8 种程序类型。
// 颜色自上而下：品红/紫/蓝/青/绿/黄绿/橙/红（示意近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 747
#set page(width: W*1cm, height: 616 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (
  rgb("#FF00CC"), rgb("#CC00FF"), rgb("#6600FF"), rgb("#00CCFF"),
  rgb("#00FF66"), rgb("#CCFF00"), rgb("#FF8800"), rgb("#FF0000"),
)
#let items = (
  "在线·D_迷宫", "在线·D_代数", "在线·D_字节", "在线·D_求和",
  "批处理·D_迷宫", "批处理·D_代数", "批处理·D_字节", "批处理·D_求和",
)

#context canvas({
  draw.rect(P(0, 0), P(747, 616), fill: white, stroke: none)
  draw.line(P(120, 25), P(120, 545), stroke: 1.1pt + K)
  draw.line(P(120, 545), P(735, 545), stroke: 1.1pt + K)
  for (i, t) in ("0", "2000", "4000", "6000", "8000", "10000").enumerate() {
    let x = 130 + i * 116
    draw.line(P(x, 545), P(x, 552), stroke: 1pt + K)
    draw.content(P(x, 578), [#t], anchor: "center")
  }
  draw.content(P(430, 600), [时间（分钟）], anchor: "center")
  for (i, lab) in items.enumerate() {
    let y = 55 + i * 62
    draw.content(P(112, y), text(size: 8pt)[#lab], anchor: "east")
    let col = cols.at(i)
    let len = 100 + 340 * (0.22 + 0.5 * calc.sin(i * 1.7 + 0.5) * calc.sin(i * 0.9 + 1.3) + 0.45)
    let w = 18 + 8 * calc.sin(i * 0.7)
    // 水平小提琴（细长梭形）
    draw.bezier(P(140, y), P(140 + len, y), P(140 + len * 0.35, y - w), P(140 + len * 0.35, y - w), stroke: 1.2pt + col)
    draw.bezier(P(140, y), P(140 + len, y), P(140 + len * 0.35, y + w), P(140 + len * 0.35, y + w), stroke: 1.2pt + col)
    draw.line(P(140, y), P(140 + len, y), stroke: 1.2pt + col)
    draw.circle(P(140 + len * 0.45, y), radius: 4.5 * u, fill: K, stroke: none)
  }
})
