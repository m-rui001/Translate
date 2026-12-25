// =====================================================================
// 图 14.3 —— 复性动力学图的解读：三类序列组分（CeTZ 手工重绘）
// 原图：fig_14.3.png（1215×649 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1215
#let H = 649
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#C85050")
#let lgray = rgb("#E8E8E8")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(610, 42), text(size: 9.9pt, weight: "bold", fill: ink)[……的解释], anchor: "center")
  draw.content(P(610, 108), text(size: 9.9pt, weight: "bold", fill: ink)[复性动力学图], anchor: "center")
  // 三个灰框（从后到前）
  draw.rect(P(940, 165), P(1200, 320), fill: lgray, stroke: 1.4pt)
  draw.content(P(1070, 200), text(size: 7.81pt, weight: "bold", fill: ink)[独特组分], anchor: "center")
  draw.rect(P(625, 210), P(905, 470), fill: lgray, stroke: 1.4pt)
  draw.content(P(765, 245), text(size: 7.81pt, weight: "bold", fill: ink)[中等程度], anchor: "center")
  draw.content(P(765, 280), text(size: 7.81pt, weight: "bold", fill: ink)[重复的], anchor: "center")
  draw.content(P(765, 315), text(size: 7.81pt, weight: "bold", fill: ink)[组分], anchor: "center")
  draw.rect(P(380, 355), P(570, 545), fill: lgray, stroke: 1.4pt)
  draw.content(P(475, 395), text(size: 7.81pt, weight: "bold", fill: ink)[高度], anchor: "center")
  draw.content(P(475, 435), text(size: 7.81pt, weight: "bold", fill: ink)[重复的], anchor: "center")
  draw.content(P(475, 475), text(size: 7.81pt, weight: "bold", fill: ink)[组分], anchor: "center")
  // 坐标轴
  draw.line(P(365, 180), P(365, 565), stroke: 3pt)
  draw.line(P(365, 565), P(1205, 565), stroke: 3pt)
  // 红色三段台阶曲线
  draw.bezier(P(365, 540), P(420, 540), P(440, 540), P(460, 525), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(460, 525), P(478, 512), P(488, 495), P(515, 495), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(515, 495), P(555, 495), P(575, 495), P(600, 495), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(600, 495), P(620, 495), P(635, 488), P(640, 455), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(640, 455), P(650, 420), P(660, 405), P(685, 405), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(685, 405), P(740, 395), P(790, 395), P(825, 390), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(825, 390), P(845, 388), P(850, 368), P(855, 350), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(855, 350), P(860, 335), P(870, 330), P(890, 330), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(890, 330), P(950, 328), P(1100, 320), P(1190, 318), stroke: stroke(paint: red, thickness: 4pt))
  // 曲线最前端的小段
  draw.bezier(P(315, 545), P(330, 545), P(345, 545), P(365, 540), stroke: stroke(paint: red, thickness: 4pt))
  // 轴标签
  draw.content(P(140, 260), text(size: 7.29pt, weight: "bold", fill: ink)[dsDNA的量], anchor: "center")
  draw.content(P(140, 305), text(size: 7.29pt, weight: "bold", fill: ink)[占……的百分比], anchor: "center")
  draw.content(P(140, 350), text(size: 7.29pt, weight: "bold", fill: ink)[重新缔合的], anchor: "center")
  draw.content(P(140, 395), text(size: 7.29pt, weight: "bold", fill: ink)[（再退火）DNA], anchor: "center")
  draw.content(P(760, 610), text(size: 8.86pt, weight: "bold", fill: ink)[时间对数（天）], anchor: "center")
})
