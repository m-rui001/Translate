// =====================================================================
// 图 10.19 —— 5' 端加帽：鸟苷酸转移酶催化 GMP 加到转录本 5' 端（CeTZ 手工重绘）
// 原图：fig_10.19.png（1423×746 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1423
#let H = 746
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let brown = rgb("#5A3A12")
#let green = rgb("#107A1A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(711, 42), text(size: 7.81pt, weight: "bold", fill: ink)[#text(fill: brown, style: "italic")[加帽：] enzyme-catalyzed addition], anchor: "center")
  draw.content(P(711, 108), text(size: 7.81pt, weight: "bold", fill: ink)[of CH#sub[3]-guanosine to 5’ ends of transcripts:], anchor: "center")
  // 加帽酶（棕色团块）
  draw.line(P(500, 170), P(545, 160), P(590, 185), P(595, 215), P(570, 245), P(530, 250), P(505, 225), P(480, 215), close: true, fill: brown, stroke: none)
  draw.content(P(630, 195), text(size: 7.81pt, weight: "bold", style: "italic", fill: brown)[加帽酶], anchor: "west")
  // 虚线弯箭头
  for k in range(11) {
    let t = k / 10
    let x = 505 - 110 * t
    let y = 235 + 130 * t * t
    draw.circle(P(x, y), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(368, 356), P(385, 388), P(405, 360), stroke: 2pt)
  // 5' 帽子结构
  draw.content(P(80, 245), text(size: 7.81pt, weight: "bold", fill: ink)[CH#sub[3]-G], anchor: "west")
  // 核糖（斜线）与三磷酸
  draw.line(P(150, 265), P(245, 420), stroke: stroke(paint: green, thickness: 4pt))
  draw.line(P(245, 420), P(335, 350), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(130, 330), text(size: 6.58pt, weight: "bold", fill: ink, rotate(-42deg, reflow: true)[核糖]), anchor: "center")
  draw.content(P(330, 370), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(395, 338), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(430, 380), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(358, 305), text(size: 5.76pt, weight: "bold", fill: ink)[5’–5’], anchor: "center")
  draw.content(P(368, 350), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(455, 390), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(492, 405), text(size: 5.76pt, weight: "bold", fill: ink)[P], anchor: "center")
  // 转录本（绿色锯齿链）向右延伸
  let pts = ((450, 380), (520, 450), (590, 370), (665, 450), (735, 370), (815, 450), (890, 370), (970, 450), (1045, 370), (1125, 450), (1200, 370), (1280, 450), (1360, 375))
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: stroke(paint: green, thickness: 4pt))
  }
  // 缩合反应弯箭头与 H2O
  draw.bezier(P(420, 405), P(420, 455), P(450, 475), P(480, 480), stroke: 3pt)
  draw.line(P(468, 470), P(484, 480), P(468, 490), stroke: 3pt)
  draw.content(P(565, 500), text(size: 8.23pt, weight: "bold", fill: ink)[H#sub[2]O], anchor: "center")
  draw.content(P(711, 650), text(size: 8.23pt, weight: "bold", fill: ink)[……缩合反应], anchor: "center")
})
