// =====================================================================
// 图 14.17 —— 真核生物 II 类转座子结构（CeTZ 手工重绘）
// 原图：fig_14.17.png（1213×519 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1213
#let H = 519
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let purple = rgb("#7A3AA8")
#let lpurple = rgb("#B8A8D8")
#let brown = rgb("#B06030")
#let yellow = rgb("#F8F000")
#let dbrown = rgb("#7A5A10")
// 两端紫色竖条
#let endbars(x0, x1) = {
  for i in range(5) {
    draw.rect(P(x0 + i * 22, 205), P(x0 + i * 22 + 12, 260), fill: purple, stroke: 1pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(606, 42), text(size: 9.77pt, weight: "bold", fill: ink)[真核DNA（II类）转座子结构], anchor: "center")
  // 红色文字
  draw.content(P(160, 115), text(size: 7.81pt, weight: "bold", fill: red)[直接重复], anchor: "center")
  draw.content(P(160, 155), text(size: 7.81pt, weight: "bold", fill: red)[基因组插入], anchor: "center")
  draw.content(P(160, 195), text(size: 7.81pt, weight: "bold", fill: red)[位点 DNA], anchor: "center")
  draw.content(P(1040, 115), text(size: 7.81pt, weight: "bold", fill: red)[直接重复], anchor: "center")
  draw.content(P(1040, 155), text(size: 7.81pt, weight: "bold", fill: red)[基因组插入], anchor: "center")
  draw.content(P(1040, 195), text(size: 7.81pt, weight: "bold", fill: red)[位点 DNA], anchor: "center")
  // 左端竖条 + 红色三角 + 棕色框
  endbars(40, 130)
  draw.line(P(150, 205), P(195, 205), P(172, 260), close: true, fill: red, stroke: 1pt)
  draw.rect(P(172, 205), P(238, 260), fill: brown, stroke: 1.4pt)
  draw.line(P(232, 230), P(180, 230), stroke: 2.4pt)
  draw.line(P(190, 221), P(178, 230), P(190, 239), stroke: 2.4pt)
  // 中央 Transposase 基因
  draw.rect(P(238, 205), P(960, 260), fill: brown, stroke: 1.4pt)
  draw.line(P(248, 210), P(950, 210), stroke: 1pt)
  draw.line(P(248, 255), P(950, 255), stroke: 1pt)
  draw.content(P(600, 232), text(size: 8.79pt, weight: "bold", style: "italic", fill: yellow)[转座酶基因], anchor: "center")
  // 右端
  draw.rect(P(960, 205), P(1027, 260), fill: brown, stroke: 1.4pt)
  draw.line(P(968, 230), P(1018, 230), stroke: 2.4pt)
  draw.line(P(1006, 221), P(1018, 230), P(1006, 239), stroke: 2.4pt)
  draw.line(P(1027, 205), P(1070, 205), P(1048, 260), close: true, fill: red, stroke: 1pt)
  endbars(1070, 1160)
  // genomic DNA
  draw.content(P(85, 300), text(size: 7.81pt, weight: "bold", fill: purple)[基因组的], anchor: "center")
  draw.content(P(110, 345), text(size: 7.81pt, weight: "bold", fill: purple)[DNA], anchor: "center")
  draw.content(P(1095, 300), text(size: 7.81pt, weight: "bold", fill: purple)[基因组的], anchor: "center")
  draw.content(P(1120, 345), text(size: 7.81pt, weight: "bold", fill: purple)[DNA], anchor: "center")
  // 底部大括号
  draw.line(P(140, 245), P(140, 290), P(245, 290), P(245, 245), stroke: 2.4pt)
  draw.line(P(1015, 245), P(1015, 290), P(1070, 290), P(1070, 245), stroke: 2.4pt)
  draw.line(P(210, 290), P(920, 290), stroke: 2.4pt)
  draw.line(P(210, 290), P(220, 275), stroke: 2.4pt)
  draw.line(P(920, 290), P(910, 275), stroke: 2.4pt)
  draw.line(P(575, 290), P(575, 320), stroke: 2.4pt)
  draw.content(P(590, 375), text(size: 8.79pt, weight: "bold", fill: ink)[侧翼反向重复序列], anchor: "center")
  draw.line(P(150, 380), P(150, 425), P(1050, 425), P(1050, 380), stroke: 2.4pt)
  draw.line(P(600, 425), P(600, 455), stroke: 2.4pt)
  draw.content(P(590, 490), text(size: 9.28pt, weight: "bold", fill: ink)[转座子], anchor: "center")
})
