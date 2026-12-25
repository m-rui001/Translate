// 图 8.1：两个面板中策略 A（蓝实线 w_A）与策略 B（红虚线 w_B）的适合度随频率 p_A 的变化
#set page(width: 12.05cm, height: 7.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1301
#let H = 765
#let u = 12.05 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#1f4e79")
#let red = rgb("#b03a2e")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 1 =================
  draw.line(P(23, 10), P(23, 644), stroke: 1.3pt + ink)
  draw.line(P(23, 644), P(595, 644), stroke: 1.3pt + ink)
  for (x, lab) in ((23, "0"), (592, "1")) {
    draw.line(P(x, 644), P(x, 631), stroke: 1.2pt + ink)
    draw.content(P(x, 674), anchor: "center", text(size: 11pt, fill: ink)[#lab])
  }
  draw.line(P(306, 644), P(306, 633), stroke: 1.0pt + ink)
  draw.line(P(23, 528), P(592, 208), stroke: 1.7pt + blue)
  draw.line(P(23, 154), P(592, 474), stroke: (paint: red, thickness: 1.7pt, dash: (5pt, 3pt)))
  draw.content(P(395, 245), anchor: "center", text(size: 12pt, fill: blue)[$w_A$])
  draw.content(P(398, 448), anchor: "center", text(size: 12pt, fill: red)[$w_B$])
  draw.content(P(336, 25), anchor: "center", text(size: 14pt, fill: ink)[面板 1])
  draw.content(P(306, 739), anchor: "center", text(size: 12pt, fill: ink)[$p_A$])

  // ================= 面板 2 =================
  draw.line(P(708, 10), P(708, 644), stroke: 1.3pt + ink)
  draw.line(P(708, 644), P(1279, 644), stroke: 1.3pt + ink)
  for (x, lab) in ((708, "0"), (1277, "1")) {
    draw.line(P(x, 644), P(x, 631), stroke: 1.2pt + ink)
    draw.content(P(x, 674), anchor: "center", text(size: 11pt, fill: ink)[#lab])
  }
  draw.line(P(991, 644), P(991, 633), stroke: 1.0pt + ink)
  draw.line(P(708, 385), P(1277, 180), stroke: 1.7pt + blue)
  draw.line(P(708, 584), P(1277, 181), stroke: (paint: red, thickness: 1.7pt, dash: (5pt, 3pt)))
  draw.content(P(790, 285), anchor: "center", text(size: 12pt, fill: blue)[$w_A$])
  draw.content(P(870, 555), anchor: "center", text(size: 12pt, fill: red)[$w_B$])
  draw.content(P(993, 25), anchor: "center", text(size: 14pt, fill: ink)[面板 2])
  draw.content(P(993, 739), anchor: "center", text(size: 12pt, fill: ink)[$p_A$])
})
