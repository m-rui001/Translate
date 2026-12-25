// 图 3.10  回旋加速器中的轨道半径、磁场与向心力：R0、R、F=qvB、mv²/R
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 326
#let H = 123
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 圆心 C 与径向线
  draw.circle(P(14, 110), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(22, 118), anchor: "center", text(7pt)[$C$])
  // 三条径向参考线
  draw.line(P(14, 110), P(112, 34), stroke: 0.5pt)
  draw.line(P(14, 110), P(120, 66), stroke: 0.5pt)
  draw.line(P(14, 110), P(106, 102), stroke: 0.5pt)
  // 黄色/蓝绿圆弧轨道
  draw.line(P(58, 44), P(70, 58), P(76, 74), P(74, 90), P(64, 104), P(48, 112),
    stroke: (paint: blue, thickness: 1.2pt))
  draw.line(P(96, 48), P(110, 64), P(116, 82), P(112, 100), P(100, 112),
    stroke: (paint: rgb("#d0a020"), thickness: 1.2pt))
  // 半径标注 R0、R
  draw.content(P(46, 56), anchor: "center", text(7pt)[$R_0$])
  draw.content(P(62, 74), anchor: "center", text(7pt)[$r$])
  // 速度与受力箭头
  draw.line(P(74, 74), P(100, 58), stroke: (paint: blue, thickness: 0.7pt),
    mark: (end: "stealth", fill: blue, scale: 0.45))
  draw.content(P(96, 50), anchor: "center", text(6pt, fill: blue)[$v$])
  draw.line(P(74, 74), P(52, 78), stroke: (paint: red, thickness: 0.8pt),
    mark: (end: "stealth", fill: red, scale: 0.45))
  draw.content(P(46, 84), anchor: "center", text(5.5pt, fill: red)[$q v B$])
  // 右侧文字：R decreases / R increases / T increases
  draw.content(P(150, 40), anchor: "west", text(7pt)[$bold("B")$ $R$ 减小])
  draw.content(P(150, 54), anchor: "west", text(7pt)[力 朝向 $C$])
  draw.content(P(150, 74), anchor: "west", text(7pt)[$R$ 增大])
  draw.content(P(150, 88), anchor: "west", text(7pt)[$T$ 减小])
  // 公式
  draw.content(P(260, 34), anchor: "center", text(7pt)[$q v B$])
  draw.content(P(260, 54), anchor: "center", text(7pt)[$m v^2 / R$])
  // 底部速度标注
  draw.content(P(80, 114), anchor: "center", text(5.5pt)[$v tilde R omega$])
  draw.content(P(250, 100), anchor: "center", text(5.5pt)[$B$ $R$ 小 / 大])
})
