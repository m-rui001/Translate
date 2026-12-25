// =====================================================================
// 图 12.7 —— cAMP-CAP 蛋白使 DNA 弯曲（CeTZ 手工重绘）
// 原图：fig_12.7.png（1312×1145 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1312
#let H = 1145
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let magenta = rgb("#F07AF0")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(656, 70), text(size: 8.73pt, weight: "bold", fill: ink)[cAMP-加帽蛋白], anchor: "center")
  draw.content(P(656, 190), text(size: 8.73pt, weight: "bold", fill: ink)[导致 DNA #text(style: "italic")[弯曲！]], anchor: "center")
  // 弯曲 DNA 双线（左端大弯，向右水平）
  draw.bezier(P(500, 500), P(140, 560), P(20, 780), P(220, 1000), stroke: 4pt)
  draw.bezier(P(220, 1000), P(350, 1075), P(500, 1100), P(700, 1100), stroke: 4pt)
  draw.bezier(P(540, 520), P(160, 580), P(40, 790), P(240, 980), stroke: 4pt)
  draw.bezier(P(240, 980), P(360, 1055), P(510, 1080), P(700, 1080), stroke: 4pt)
  // 右侧虚线
  for k in range(14) {
    let x = 700 + k * 38
    draw.line(P(x, 490), P(x + 22, 490), stroke: 4pt)
    draw.line(P(x, 520), P(x + 22, 520), stroke: 4pt)
    draw.line(P(x, 1078), P(x + 22, 1078), stroke: 4pt)
    draw.line(P(x, 1102), P(x + 22, 1102), stroke: 4pt)
  }
  // 基因 Z 转录起始箭头
  draw.line(P(700, 490), P(700, 385), P(1025, 385), stroke: 4pt)
  draw.line(P(1004, 370), P(1030, 385), P(1004, 400), stroke: 4pt)
  draw.content(P(880, 450), text(size: 7.76pt, weight: "bold", fill: ink)[gene #text(style: "italic")[Z]...], anchor: "center")
  // 品红 CAP 蛋白块
  draw.line(P(70, 760), P(110, 700), P(190, 690), P(250, 710), P(330, 790), P(300, 870), P(320, 930), P(250, 975), P(160, 950), P(80, 890), P(40, 820), close: true, fill: magenta, stroke: 1.4pt)
  draw.content(P(185, 842), text(size: 8.73pt, weight: "bold", fill: ink)[CAP], anchor: "center")
  draw.content(P(420, 820), text(size: 7.76pt, weight: "bold", fill: ink)[-cAMP], anchor: "center")
})
