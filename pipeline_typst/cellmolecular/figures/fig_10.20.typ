// =====================================================================
// 图 10.20 —— 真核 mRNA 的 3' poly(A) 尾（CeTZ 手工重绘）
// 原图：fig_10.20.png（1332×509 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1332
#let H = 509
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#let red = rgb("#E02010")
#let green = rgb("#107A1A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(666, 45), text(size: 8.25pt, weight: "bold", fill: ink)[Eukaryotic mRNAs also get a 3’ #text(fill: red)[多聚腺苷酸尾]…], anchor: "center")
  draw.content(P(666, 140), text(size: 7.38pt, weight: "bold", fill: blue)[聚腺苷酸聚合酶], anchor: "center")
  draw.content(P(820, 140), text(size: 7.38pt, weight: "bold", fill: ink)[识别], anchor: "center")
  draw.content(P(666, 208), text(size: 7.38pt, weight: "bold", fill: ink)[mRNA 3’端附近的序列……], anchor: "center")
  // 两个蓝色聚合酶
  draw.line(P(505, 250), P(570, 235), P(595, 270), P(605, 300), P(565, 315), P(520, 300), P(495, 280), close: true, fill: blue, stroke: none)
  draw.line(P(795, 350), P(850, 335), P(895, 365), P(900, 405), P(860, 430), P(810, 420), P(790, 385), close: true, fill: blue, stroke: none)
  // 虚线箭头
  for k in range(12) {
    let t = k / 11
    let x = 630 + 160 * t
    let y = 312 + 100 * t + 20 * t * t
    draw.circle(P(x, y), radius: 2.6 * u, fill: ink, stroke: none)
  }
  draw.line(P(780, 420), P(795, 400), P(804, 418), stroke: 2pt)
  // mRNA 绿色线
  draw.bezier(P(200, 470), P(280, 435), P(400, 445), P(520, 432), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(520, 432), P(640, 420), P(740, 450), P(820, 430), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(140, 465), text(size: 9.55pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // poly(A) 尾
  draw.line(P(880, 442), P(950, 435), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(1175, 425), text(size: 7.38pt, weight: "bold", fill: green)[AAAAAAAAAAAn], anchor: "center")
  draw.content(P(1120, 485), text(size: 8.25pt, weight: "bold", fill: ink)[200-400 As], anchor: "center")
  // ATP → PPi 弯箭头
  draw.content(P(1010, 290), text(size: 8.68pt, weight: "bold", fill: red)[ATP], anchor: "center")
  draw.content(P(1180, 290), text(size: 8.68pt, weight: "bold", fill: red)[PPi], anchor: "center")
  draw.bezier(P(1035, 312), P(1060, 365), P(1120, 365), P(1150, 318), stroke: 3pt)
  draw.line(P(1138, 328), P(1152, 314), P(1160, 330), stroke: 3pt)
})
