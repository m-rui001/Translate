// 图 8.6：V>C（左）与 V<C（右）两种情形下 w_H（蓝实线）与 w_D（红虚线）随频率 p 的变化
#set page(width: 12.34cm, height: 6.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1491
#let H = 814
#let u = 12.34 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#1f4e79")
#let red = rgb("#b03a2e")
#let gray = luma(140)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左面板：V > C =================
  draw.line(P(166, 60), P(166, 693), stroke: 1.3pt + ink)
  draw.line(P(166, 693), P(759, 693), stroke: 1.3pt + ink)
  // 灰色水平参考线（0）
  draw.line(P(166, 556), P(759, 556), stroke: 0.9pt + gray)
  // 纵轴刻度
  for y in (103, 331, 442, 556) { draw.line(P(166, y), P(180, y), stroke: 1.0pt + ink) }
  // 曲线
  draw.line(P(166, 103), P(759, 442), stroke: 1.4pt + blue)
  draw.line(P(166, 331), P(759, 555), stroke: (paint: red, thickness: 1.4pt, dash: (5pt, 3pt)))
  // 标注
  draw.content(P(463, 28), anchor: "center", text(size: 12pt, fill: ink)[$V > C$])
  draw.content(P(102, 109), anchor: "east", text(size: 11pt, fill: ink)[$V$])
  draw.content(P(102, 332), anchor: "east", text(size: 11pt, fill: ink)[$V slash 2$])
  draw.content(P(102, 448), anchor: "east", text(size: 10pt, fill: ink)[$(V - C) slash 2$])
  draw.content(P(102, 556), anchor: "east", text(size: 11pt, fill: ink)[$0$])
  draw.content(P(166, 724), anchor: "center", text(size: 11pt, fill: ink)[$0$])
  draw.content(P(757, 724), anchor: "center", text(size: 11pt, fill: ink)[$1$])
  draw.content(P(462, 786), anchor: "center", text(size: 10.5pt, fill: ink)[$p_H$])
  draw.content(P(290, 225), anchor: "center", text(size: 10.5pt, fill: blue)[$w_H$])
  draw.content(P(485, 505), anchor: "center", text(size: 10.5pt, fill: red)[$w_D$])

  // ================= 右面板：V < C =================
  draw.line(P(876, 60), P(876, 693), stroke: 1.3pt + ink)
  draw.line(P(876, 693), P(1469, 693), stroke: 1.3pt + ink)
  draw.line(P(876, 480), P(1469, 480), stroke: 0.9pt + gray)
  draw.line(P(876, 120), P(1469, 646), stroke: 1.4pt + blue)
  draw.line(P(876, 300), P(1469, 480), stroke: (paint: red, thickness: 1.4pt, dash: (5pt, 3pt)))
  // 纵轴刻度
  for y in (120, 300, 480, 646) { draw.line(P(876, y), P(890, y), stroke: 1.0pt + ink) }
  draw.content(P(1173, 28), anchor: "center", text(size: 12pt, fill: ink)[$V < C$])
  draw.content(P(864, 120), anchor: "east", text(size: 11pt, fill: ink)[$V$])
  draw.content(P(864, 300), anchor: "east", text(size: 11pt, fill: ink)[$V slash 2$])
  draw.content(P(864, 480), anchor: "east", text(size: 11pt, fill: ink)[$0$])
  draw.content(P(864, 646), anchor: "east", text(size: 10pt, fill: ink)[$(V - C) slash 2$])
  draw.content(P(875, 724), anchor: "center", text(size: 11pt, fill: ink)[$0$])
  draw.content(P(1467, 724), anchor: "center", text(size: 11pt, fill: ink)[$1$])
  draw.content(P(1172, 786), anchor: "center", text(size: 10.5pt, fill: ink)[$p_H$])
  draw.content(P(950, 95), anchor: "center", text(size: 10.5pt, fill: blue)[$w_H$])
  draw.content(P(1100, 424), anchor: "center", text(size: 10.5pt, fill: red)[$w_D$])
})
