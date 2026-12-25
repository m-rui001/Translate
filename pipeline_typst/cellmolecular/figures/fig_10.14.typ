// =====================================================================
// 图 10.14 —— RNA pol II 转录前体 mRNA 并经剪接去除内含子（CeTZ 手工重绘）
// 原图：fig_10.14.png（976×671 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 976
#let H = 671
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let yellow = rgb("#FAF06A")
#let sky = rgb("#62C8F0")
#let blue = rgb("#1010F0")
// 一条基因条带：蓝(=非外显子/内含子)与黄(外显子)块
#let bar(x0, y, segs, h: 64) = {
  for s in segs {
    draw.rect(P(s.at(0), y - h / 2), P(s.at(1), y + h / 2), fill: s.at(2), stroke: 2pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(488, 40), text(size: 8.47pt, weight: "bold", style: "italic", fill: ink)[RNA polymerase II transcribes #emph[前体]], anchor: "center")
  draw.content(P(488, 86), text(size: 8.47pt, weight: "bold", style: "italic", fill: ink)[被剪接的mRNA（前体mRNA）：], anchor: "center")
  // 基因
  draw.content(P(60, 150), text(size: 7.81pt, weight: "bold", fill: ink)[DNA中的基因], anchor: "west")
  bar(0, 205, ((50, 140, sky), (140, 340, yellow), (340, 640, sky), (640, 825, yellow), (825, 930, sky)))
  // 两侧延伸虚线（被截断的 DNA）
  for k in range(2) {
    draw.line(P(8 + k * 26, 205), P(16 + k * 26, 205), stroke: 3pt)
    draw.line(P(942 + k * 26, 205), P(950 + k * 26, 205), stroke: 3pt)
  }
  draw.content(P(240, 205), text(size: 7.16pt, weight: "bold", fill: ink)[外显子1], anchor: "center")
  draw.content(P(490, 205), text(size: 7.16pt, weight: "bold", fill: ink)[内含子], anchor: "center")
  draw.content(P(732, 205), text(size: 7.16pt, weight: "bold", fill: ink)[外显子2], anchor: "center")
  // 步骤 1：转录
  draw.line(P(472, 258), P(472, 320), stroke: 3pt)
  draw.line(P(462, 306), P(472, 322), P(482, 306), stroke: 3pt)
  draw.content(P(450, 290), text(size: 7.81pt, weight: "bold", style: "italic", fill: blue)[1], anchor: "east")
  draw.content(P(505, 290), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[转录], anchor: "west")
  // Pre-mRNA
  draw.content(P(60, 372), text(size: 7.81pt, weight: "bold", fill: ink)[前体 mRNA], anchor: "west")
  bar(50, 430, ((50, 140, sky), (140, 340, yellow), (340, 640, sky), (640, 825, yellow), (825, 930, sky)))
  draw.content(P(240, 430), text(size: 7.16pt, weight: "bold", fill: ink)[外显子1], anchor: "center")
  draw.content(P(490, 430), text(size: 7.16pt, weight: "bold", fill: ink)[内含子], anchor: "center")
  draw.content(P(732, 430), text(size: 7.16pt, weight: "bold", fill: ink)[外显子2], anchor: "center")
  // 步骤 2：剪接
  draw.line(P(472, 485), P(472, 570), stroke: 3pt)
  draw.line(P(462, 556), P(472, 572), P(482, 556), stroke: 3pt)
  draw.content(P(450, 527), text(size: 7.81pt, weight: "bold", style: "italic", fill: blue)[2], anchor: "east")
  draw.content(P(505, 527), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[剪接], anchor: "west")
  // 剪接后的 mRNA
  draw.content(P(488, 592), text(size: 8.47pt, weight: "bold", fill: ink)[剪接的mRNA], anchor: "center")
  bar(200, 636, ((200, 290, sky), (290, 490, yellow), (490, 690, yellow), (690, 780, sky)))
  draw.content(P(390, 636), text(size: 7.16pt, weight: "bold", fill: ink)[外显子1], anchor: "center")
  draw.content(P(590, 636), text(size: 7.16pt, weight: "bold", fill: ink)[外显子2], anchor: "center")
})
