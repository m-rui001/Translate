// =====================================================================
// 图 14.5 —— DNA 复杂度与 cot 曲线（CeTZ 手工重绘）
// 原图：fig_14.5.png（948×580 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 948
#let H = 580
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#C05050")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(474, 35), text(size: 7.81pt, weight: "bold", fill: red)[DNA Complexity: #text(fill: ink)[a的百分比]], anchor: "center")
  draw.content(P(474, 92), text(size: 7.81pt, weight: "bold", fill: ink)[独特的基因组，中等程度], anchor: "center")
  draw.content(P(474, 149), text(size: 7.81pt, weight: "bold", fill: ink)[重复或高度重复。], anchor: "center")
  // 坐标轴
  draw.line(P(310, 215), P(310, 490), stroke: 3pt)
  draw.line(P(310, 490), P(935, 490), stroke: 3pt)
  // 复性曲线 1（多步）
  draw.bezier(P(330, 470), P(370, 470), P(385, 466), P(400, 452), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(400, 452), P(410, 440), P(415, 415), P(440, 405), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(440, 405), P(475, 395), P(510, 395), P(540, 385), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(540, 385), P(560, 378), P(575, 360), P(580, 340), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(580, 340), P(585, 320), P(610, 310), P(635, 310), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(635, 310), P(680, 310), P(725, 305), P(748, 298), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(748, 298), P(765, 292), P(775, 270), P(780, 245), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(780, 245), P(785, 220), P(805, 213), P(825, 213), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(825, 213), P(880, 210), P(910, 210), P(930, 208), stroke: stroke(paint: red, thickness: 3.6pt))
  // 复性曲线 2（单步，右侧）
  draw.bezier(P(690, 478), P(740, 478), P(770, 478), P(790, 465), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(790, 465), P(810, 452), P(818, 410), P(828, 320), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(828, 320), P(838, 240), P(850, 210), P(872, 208), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(872, 208), P(900, 205), P(920, 205), P(935, 205), stroke: stroke(paint: red, thickness: 3.6pt))
  // 标签
  draw.content(P(110, 300), text(size: 7.81pt, weight: "bold", fill: ink)[%], anchor: "center")
  draw.content(P(85, 380), text(size: 7.81pt, weight: "bold", fill: ink)[重新缔合的], anchor: "center")
  draw.content(P(625, 548), text(size: 8.3pt, weight: "bold", fill: ink)[log of CoT ([DNA] x time)], anchor: "center")
})
