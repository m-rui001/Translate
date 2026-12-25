// =====================================================================
// 图 14.2 —— 动物 DNA 复性动力学曲线（CeTZ 手工重绘）
// 原图：fig_14.2.png（948×477 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 948
#let H = 477
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#C85050")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(520, 42), text(size: 10.82pt, weight: "bold", fill: ink)[动物DNA图], anchor: "center")
  draw.content(P(520, 105), text(size: 10.82pt, weight: "bold", fill: ink)[复性动力学], anchor: "center")
  // 坐标轴
  draw.line(P(290, 130), P(290, 370), stroke: 3pt)
  draw.line(P(290, 370), P(935, 370), stroke: 3pt)
  // 红色三段台阶曲线
  draw.bezier(P(290, 345), P(330, 345), P(350, 345), P(370, 330), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(370, 330), P(385, 315), P(395, 300), P(420, 300), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(420, 300), P(460, 300), P(480, 300), P(505, 300), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(505, 300), P(525, 300), P(540, 295), P(545, 260), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(545, 260), P(555, 225), P(565, 210), P(590, 210), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(590, 210), P(640, 205), P(690, 205), P(725, 200), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(725, 200), P(745, 198), P(750, 180), P(755, 160), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(755, 160), P(760, 148), P(770, 145), P(790, 145), stroke: stroke(paint: red, thickness: 3.6pt))
  draw.bezier(P(790, 145), P(840, 142), P(880, 140), P(915, 138), stroke: stroke(paint: red, thickness: 3.6pt))
  // 轴标签
  draw.content(P(70, 205), text(size: 7.81pt, weight: "bold", fill: ink)[dsDNA的量], anchor: "center")
  draw.content(P(70, 248), text(size: 7.81pt, weight: "bold", fill: ink)[占……的百分比], anchor: "center")
  draw.content(P(70, 291), text(size: 7.81pt, weight: "bold", fill: ink)[重新缔合的], anchor: "center")
  draw.content(P(70, 334), text(size: 7.81pt, weight: "bold", fill: ink)[（再退火）], anchor: "center")
  draw.content(P(70, 377), text(size: 7.81pt, weight: "bold", fill: ink)[DNA], anchor: "center")
  draw.content(P(620, 418), text(size: 9.02pt, weight: "bold", fill: ink)[Log#sub[时间] (days)], anchor: "center")
  // 图内说明
  draw.content(P(700, 300), text(size: 7.51pt, weight: "bold", fill: ink)[The x-axis is #text(style: "italic")[时间对数] so the], anchor: "center")
  draw.content(P(700, 340), text(size: 7.51pt, weight: "bold", fill: ink)[图表可以放在一页上！], anchor: "center")
})
