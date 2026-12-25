// 图 9.7：带观测因子（方框 y_1 … y_n）的链式/环式图模型
#set page(width: 13cm, height: 8.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1192.0
#let PH = 800.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

#let ybox(x, y, lab) = {
  draw.rect(P(x - 62, y - 48), P(x + 62, y + 48), stroke: 1.2pt, fill: white)
  draw.content(P(x, y), anchor: "center", text(size: 16pt, lab))
}
#let xnode(x, y, lab) = {
  draw.circle(P(x, y), radius: 66 * u, fill: white, stroke: 1.2pt)
  draw.content(P(x, y), anchor: "center", text(size: 16pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x1 = (310, 420)
  let x2 = (485, 270)
  let x3 = (705, 260)
  let x4 = (895, 410)
  let xn = (310, 625)
  let y1 = (78, 420)
  let y2 = (485, 65)
  let y3 = (700, 65)
  let y4 = (1105, 425)
  let yn = (78, 625)

  // 变量之间的边
  draw.line(P(..x1), P(..x2), stroke: 1.4pt)
  draw.line(P(..x2), P(..x3), stroke: 1.4pt)
  draw.line(P(..x3), P(..x4), stroke: 1.4pt)
  draw.line(P(..x1), P(..xn), stroke: 1.4pt)
  // 观测因子与变量的边
  draw.line(P(..y1), P(..x1), stroke: 1.4pt)
  draw.line(P(..y2), P(..x2), stroke: 1.4pt)
  draw.line(P(..y3), P(..x3), stroke: 1.4pt)
  draw.line(P(..y4), P(..x4), stroke: 1.4pt)
  draw.line(P(..yn), P(..xn), stroke: 1.4pt)

  // 长虚线弧：从 x4 下方绕到 xn 下方（四分之一圆弧）
  let arc = range(0, 49).map(i => {
    let t = i / 48 * calc.pi / 2
    P(880 - 500 * (1 - calc.cos(t)), 560 + 200 * calc.sin(t))
  })
  draw.line(..arc, stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

  xnode(..x1, [$x_1$])
  xnode(..x2, [$x_2$])
  xnode(..x3, [$x_3$])
  xnode(..x4, [$x_4$])
  xnode(..xn, [$x_n$])
  ybox(..y1, [$y_1$])
  ybox(..y2, [$y_2$])
  ybox(..y3, [$y_3$])
  ybox(..y4, [$y_4$])
  ybox(..yn, [$y_n$])
})
