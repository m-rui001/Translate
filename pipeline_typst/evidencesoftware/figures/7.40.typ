// =====================================================================
// 图 7.40 —— 项目 Java 源码中重复 token 序列的分数（2,637 个项目）
// 原图：figures/7.40.png（747×762 px）
// 横轴：序列长度（3–60）；纵轴：重复序列（分数 0–1）。
// 彩色小提琴形为各序列长度的分布（近似以其对称菱形柱重绘）；
// 黄线及白点为跨序列长度的平均/拟合趋势（示意近似，见报告）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 747
#set page(width: W*1cm, height: 762 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let YC = rgb("#FFFF00")
#let cols = (
  "#FF0000", "#FF4400", "#FF8800", "#FFCC00", "#FFFF00",
  "#CCFF00", "#88FF00", "#00FF00", "#00FF88", "#00FFCC",
  "#00FFFF", "#00CCFF", "#0088FF", "#0000FF", "#4400FF",
  "#8800FF", "#CC00FF", "#FF00CC", "#FF0088", "#FF0044",
)

#context canvas({
  draw.rect(P(0, 0), P(747, 762), fill: white, stroke: none)
  draw.line(P(138, 30), P(138, 668), stroke: 1.1pt + K)
  draw.line(P(137, 668), P(730, 668), stroke: 1.1pt + K)
  // x 轴：序列长度 3–60
  for (x, t) in ((185, "3"), (260, "9"), (335, "15"), (410, "24"), (485, "33"), (560, "42"), (635, "51"), (705, "60")) {
    draw.line(P(x, 668), P(x, 675), stroke: 1pt + K)
    draw.content(P(x, 700), [#t], anchor: "center")
  }
  // y 轴：0–1.0
  for (y, t) in ((32, "1.0"), (154, "0.8"), (275, "0.6"), (397, "0.4"), (518, "0.2"), (640, "0.0")) {
    draw.line(P(131, y), P(138, y), stroke: 1pt + K)
    draw.content(P(125, y), [#t], anchor: "east")
  }
  draw.content(P(430, 735), [序列长度], anchor: "center")
  draw.content(P(44, 330), text(rotate(-90deg, reflow: true)[重复序列（分数）]), anchor: "center")
  // 小提琴（对称菱形柱）
  for i in range(20) {
    let x = 185 + i * 27.4
    let col = rgb(cols.at(i))
    draw.line(P(x, 30), P(x + 13, 336), P(x, 642), P(x - 13, 336), P(x, 30), fill: col, stroke: none, close: true)
  }
  // 黄色趋势线与白色点
  draw.line(P(182, 190), P(705, 558), stroke: 1.6pt + YC)
  for i in range(20) {
    let x = 185 + i * 27.4
    let y = 190 + (x - 182) / (705 - 182) * (558 - 190)
    draw.circle(P(x, y), radius: 5.2 * u, fill: white, stroke: none)
  }
})
