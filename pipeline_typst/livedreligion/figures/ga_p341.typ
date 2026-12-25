// =====================================================================
// 图（第 16 章 图 8）—— 黎巴嫩 Becaa 谷地及周边圣所遗址分布图
// 原图：pipeline_typst/livedreligion/figures/ga_p341.jpg（742×709）
// 卫星影像底图：西侧地中海与海岸（Berytus、Byblos），中部黎巴嫩山，
// 东侧 Beka 谷、前黎巴嫩山与沙漠；标注 15 处遗址点（白三角）。
// 矢量重绘：分层地形色带 + 山名 + 遗址名 + 比例尺 + 指北针 + 数据来源。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 742
#set page(width: W * 1cm, height: 709 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let P(x, y) = (x * u, -y * u)
#let lbl(x, y, t, size: 10pt, fill: rgb("#111111")) = draw.content(P(x, y), text(size: size, fill: fill)[#t], anchor: "west")
#let site(x, y, t, dy: 0) = {
  draw.line(P(x, y), P(x - 6, y + 9), P(x + 6, y + 9), close: true, fill: white, stroke: 1.2pt + rgb("#111111"))
  draw.content(P(x + 9, y + dy), text(size: 10pt, weight: "bold", fill: rgb("#111111"))[#t], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(742, 709), fill: rgb("#d8c7a8"), stroke: none)
  // 海域（左）
  draw.line(P(0, 0), P(160, 0), P(120, 140), P(48, 286), P(22, 380), P(10, 480), P(0, 560), close: true, fill: rgb("#1f3f6e"), stroke: none)
  // 海岸带（绿）
  draw.line(P(160, 0), P(120, 140), P(48, 286), P(22, 380), P(10, 480), P(0, 560), P(0, 620), P(40, 580), P(80, 480), P(110, 400), P(190, 300), P(260, 200), P(300, 80), P(320, 0), close: true, fill: rgb("#5a7a4a"), stroke: none)
  // 黎巴嫩山（深绿褐山系，斜贯中上部）
  draw.line(P(300, 0), P(430, 60), P(520, 150), P(540, 230), P(480, 360), P(400, 440), P(300, 420), P(240, 300), P(210, 200), P(250, 90), close: true, fill: rgb("#6e6a3f"), stroke: none)
  // 前黎巴嫩山（东侧棕山系）
  draw.line(P(540, 150), P(640, 100), P(700, 160), P(690, 280), P(600, 380), P(520, 420), P(480, 360), P(540, 230), close: true, fill: rgb("#9c7a55"), stroke: none)
  // 贝卡谷地（中部浅绿带）
  draw.line(P(430, 90), P(500, 150), P(520, 230), P(470, 350), P(400, 410), P(370, 360), P(430, 260), P(420, 160), close: true, fill: rgb("#b7a86a"), stroke: none)
  // 东部沙漠（浅黄）
  draw.line(P(700, 0), P(742, 0), P(742, 709), P(560, 709), P(500, 560), P(560, 460), P(690, 280), P(700, 160), close: true, fill: rgb("#d8c08c"), stroke: none)
  // 北部白色雪线/高地
  for i in range(0, 40) {
    let x = 300 + calc.rem(i * 67, 220)
    let y = 20 + calc.rem(i * 37, 80)
    draw.circle(P(x, y), radius: (3 + calc.rem(i * 5, 6)) * 1pt, fill: rgb("#e8e2d2"), stroke: none)
  }

  // 斜向山名（沿山脊方向）
  draw.content(P(400, 120), text(size: 10pt, rotate(62deg, reflow: true)[黎巴嫩山]), anchor: "center")
  draw.content(P(395, 255), text(size: 10pt, rotate(64deg, reflow: true)[贝卡]), anchor: "center")
  draw.content(P(590, 200), text(size: 10pt, rotate(42deg, reflow: true)[反黎巴嫩山]), anchor: "center")
  draw.content(P(330, 470), text(size: 10pt, rotate(-62deg, reflow: true)[赫尔蒙山]), anchor: "center")

  // 遗址标记与标签
  site(160, 128, "Byblos", dy: 2)
  site(52, 282, "Berytus", dy: 2)
  draw.content(P(378, 222), text(size: 10pt, weight: "bold")[赫利奥波利斯/], anchor: "west")
  draw.content(P(378, 236), text(size: 10pt, weight: "bold")[巴勒贝克], anchor: "west")
  draw.line(P(374, 228), P(362, 240), stroke: 1.2pt + rgb("#111111"))
  site(360, 246, "Ain Houchbay")
  site(316, 268, "Hosn Niha")
  draw.content(P(322, 282), text(size: 10pt, weight: "bold")[尼哈], anchor: "west")
  site(352, 292, "Temnine el-Fouqa")
  site(366, 306, "Temnine el-Tahta")
  draw.content(P(340, 322), text(size: 10pt, weight: "bold")[芬佐尔], anchor: "west")
  draw.content(P(288, 350), text(size: 10pt, weight: "bold")[卡拉肯诺赫], anchor: "west")
  site(278, 402, "Baithmare")
  draw.content(P(298, 428), text(size: 10pt, weight: "bold")[拉赫勒], anchor: "west")
  draw.circle(P(322, 462), radius: 3pt, fill: white, stroke: 1.2pt + rgb("#111111"))
  draw.content(P(330, 462), text(size: 10pt, weight: "bold")[大马士革], anchor: "west")
  draw.content(P(296, 518), text(size: 10pt, weight: "bold")[塞吉拉？], anchor: "west")
  draw.circle(P(284, 506), radius: 2pt, fill: white, stroke: 1.2pt + rgb("#111111"))
  site(182, 552, "Caesarea Philippi", dy: 2)

  // 指北针
  draw.line(P(690, 560), P(690, 504), stroke: 2pt + rgb("#111111"))
  draw.line(P(690, 504), P(680, 526), P(700, 526), close: true, fill: rgb("#111111"), stroke: 1.5pt + rgb("#111111"))
  draw.content(P(690, 488), text(size: 12pt, weight: "bold")[N], anchor: "center")

  // 比例尺 0 15 30 60 km
  let sx = 468
  draw.rect(P(sx, 620), P(sx + 60, 632), fill: rgb("#111111"), stroke: none)
  draw.rect(P(sx + 60, 620), P(sx + 120, 632), fill: rgb("#d8c7a8"), stroke: 0.8pt + rgb("#111111"))
  draw.rect(P(sx + 120, 620), P(sx + 240, 632), fill: rgb("#111111"), stroke: none)
  for (k, t) in ((0, "0"), (60, "15"), (120, "30"), (240, "60 km")) {
    draw.line(P(sx + k, 614), P(sx + k, 638), stroke: 1pt + rgb("#111111"))
    draw.content(P(sx + k, 602), text(size: 10pt, weight: "bold")[#t], anchor: "center")
  }
  // 数据来源
  draw.content(P(380, 676), text(size: 8pt, fill: rgb("#333333"))[数据来源：Esri、DigitalGlobe、GeoEye、Earthstar Geographics、], anchor: "west")
  draw.content(P(380, 690), text(size: 8pt, fill: rgb("#333333"))[CNES/Airbus DS、USDA、USGS、AeroGRID、IGN 及 GIS], anchor: "west")
  draw.content(P(380, 704), text(size: 8pt, fill: rgb("#333333"))[用户社区], anchor: "west")
})
