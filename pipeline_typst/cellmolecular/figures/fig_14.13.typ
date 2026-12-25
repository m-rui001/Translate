// =====================================================================
// 图 14.13 —— 复合转座子（Tn 元件）的结构（CeTZ 手工重绘）
// 原图：fig_14.13.png（1237×301 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1237
#let H = 301
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#6A2AA0")
#let lpurple = rgb("#B8A8E0")
#let yellow = rgb("#F0C800")
#let brown = rgb("#B06030")
#let blue = rgb("#1A1AE8")
// 左侧 IS 的 8 个紫色竖条
#let is-left(x0) = {
  for i in range(8) {
    draw.rect(P(x0 + i * 20, 160), P(x0 + i * 20 + 12, 205), fill: purple, stroke: 1pt)
  }
}
// 右侧 IS 的紫色竖条
#let is-right(x0) = {
  for i in range(8) {
    draw.rect(P(x0 + i * 20, 160), P(x0 + i * 20 + 12, 205), fill: purple, stroke: 1pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(540, 42), text(size: 9.77pt, weight: "bold", fill: ink)[复合转座子（Tn元件）], anchor: "center")
  // 顶部大括号
  draw.line(P(215, 145), P(215, 128), P(1080, 128), P(1080, 145), stroke: 2.4pt)
  draw.line(P(640, 128), P(640, 115), stroke: 2.4pt)
  // IS 左端竖条 + 棕色三角 + 浅紫框
  is-left(70)
  draw.line(P(226, 160), P(280, 160), P(252, 205), close: true, fill: brown, stroke: 1pt)
  draw.rect(P(252, 160), P(295, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(292, 160), P(292, 205), stroke: 3pt)
  // 左右箭头（浅紫底色）
  draw.rect(P(295, 160), P(360, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(355, 182), P(305, 182), stroke: 2.4pt)
  draw.line(P(316, 172), P(303, 182), P(316, 192), stroke: 2.4pt)
  draw.rect(P(360, 160), P(425, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(367, 182), P(417, 182), stroke: 2.4pt)
  draw.line(P(405, 172), P(418, 182), P(405, 192), stroke: 2.4pt)
  // 中央黄色基因框
  draw.rect(P(425, 160), P(905, 205), fill: yellow, stroke: 1.4pt)
  draw.content(P(665, 185), text(size: 9.77pt, weight: "bold", style: "italic", fill: blue)[例如，抗生素抗性基因], anchor: "center")
  // 右侧箭头
  draw.rect(P(905, 160), P(970, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(912, 182), P(962, 182), stroke: 2.4pt)
  draw.line(P(950, 172), P(963, 182), P(950, 192), stroke: 2.4pt)
  draw.rect(P(970, 160), P(1035, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(1028, 182), P(978, 182), stroke: 2.4pt)
  draw.line(P(990, 172), P(976, 182), P(990, 192), stroke: 2.4pt)
  draw.line(P(1012, 160), P(1012, 205), stroke: 3pt)
  draw.rect(P(1012, 160), P(1055, 205), fill: lpurple, stroke: 1.4pt)
  draw.line(P(1030, 160), P(1055, 205), P(1055, 160), close: true, fill: brown, stroke: 1pt)
  is-right(1080)
  // 底部紫色大括号
  draw.line(P(70, 245), P(70, 275), P(248, 275), P(248, 245), stroke: 3pt)
  draw.line(P(145, 275), P(145, 290), stroke: 3pt)
  draw.content(P(140, 255), text(size: 7.81pt, weight: "bold", fill: ink)[IS，直接], anchor: "center")
  draw.content(P(150, 292), text(size: 7.81pt, weight: "bold", fill: ink)[插入位点重复序列], anchor: "center")
  draw.line(P(985, 245), P(985, 275), P(1170, 275), P(1170, 245), stroke: 3pt)
  draw.line(P(1080, 275), P(1080, 290), stroke: 3pt)
  draw.content(P(1080, 255), text(size: 7.81pt, weight: "bold", fill: ink)[IS，直接], anchor: "center")
  draw.content(P(1090, 292), text(size: 7.81pt, weight: "bold", fill: ink)[插入位点重复序列], anchor: "center")
})
