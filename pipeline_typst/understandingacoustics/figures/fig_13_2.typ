// 图 13.2：波数轴（K_x）上的离散波数刻度 0, π/L, 2π/L, … 5π/L
#set page(width: 14cm, height: 2.92cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 113
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平轴与右端实心箭头
  draw.line(P(28, 25), P(470, 25), stroke: 2.2pt + ink)
  draw.line(P(470, 25), P(452, 16), stroke: 2.2pt + ink)
  draw.line(P(470, 25), P(452, 34), stroke: 2.2pt + ink)
  // 左端空心圆（原点）
  draw.circle(P(18, 25), radius: 9 * u, fill: white, stroke: 2pt + ink)
  // 各波数刻度的竖线与标注
  let labs = (($pi/L$, 160), ($2pi/L$, 330), ($3pi/L$, 505), ($4pi/L$, 680), ($5pi/L$, 845))
  for (s, x) in labs {
    draw.line(P(x, 42), P(x, 92), stroke: 1.8pt + ink)
    draw.content(P(x, 110), anchor: "center", text(size: 22pt, fill: ink)[#s])
  }
  draw.content(P(12, 92), anchor: "center", text(size: 22pt, fill: ink)[0])
  draw.content(P(1015, 22), anchor: "center", text(size: 26pt, fill: ink)[$K_x$])
})
