// =====================================================================
// 图 14.4 —— 细菌 DNA 复性动力学曲线（CeTZ 手工重绘）
// 原图：fig_14.4.png（1134×571 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1134
#let H = 571
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#C85050")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(570, 42), text(size: 9.9pt, weight: "bold", fill: ink)[细菌DNA], anchor: "center")
  draw.content(P(570, 108), text(size: 9.9pt, weight: "bold", fill: ink)[复性动力学图], anchor: "center")
  // 坐标轴
  draw.line(P(368, 155), P(368, 485), stroke: 3pt)
  draw.line(P(368, 485), P(1120, 485), stroke: 3pt)
  // 红色单步 S 形曲线
  draw.bezier(P(555, 478), P(620, 478), P(650, 478), P(660, 460), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(660, 460), P(668, 440), P(672, 380), P(690, 290), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(690, 290), P(705, 215), P(720, 185), P(750, 182), stroke: stroke(paint: red, thickness: 4pt))
  draw.bezier(P(750, 182), P(790, 178), P(810, 178), P(820, 178), stroke: stroke(paint: red, thickness: 4pt))
  // 轴标签
  draw.content(P(180, 225), text(size: 7.81pt, weight: "bold", fill: ink)[dsDNA的量], anchor: "center")
  draw.content(P(180, 275), text(size: 7.81pt, weight: "bold", fill: ink)[占……的百分比], anchor: "center")
  draw.content(P(180, 325), text(size: 7.81pt, weight: "bold", fill: ink)[重新缔合的], anchor: "center")
  draw.content(P(180, 375), text(size: 7.81pt, weight: "bold", fill: ink)[（再退火）DNA], anchor: "center")
  draw.content(P(740, 530), text(size: 9.38pt, weight: "bold", fill: ink)[log#sub[时间] (days)], anchor: "center")
})
