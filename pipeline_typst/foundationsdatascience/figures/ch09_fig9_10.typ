// 图 9.10：三个因子方框 a、b、c 与两个变量 i、j 的因子图
#set page(width: 14cm, height: 5.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1040.0
#let PH = 386.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#let box(x, y, w, h, lab) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), stroke: 1.2pt, fill: white)
  draw.content(P(x, y), anchor: "center", text(size: 26pt)[$#lab$])
}
#let cnode(x, y, lab) = {
  draw.circle(P(x, y), radius: 68 * u, fill: white, stroke: 1.2pt)
  draw.content(P(x, y), anchor: "center", text(size: 26pt)[$#lab$])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let a = (190, 85)
  let b = (550, 85)
  let c = (900, 85)
  let i = (95, 310)
  let j = (385, 310)

  // 边
  draw.line(P(190, 138), P(..i), stroke: 1.3pt)
  draw.line(P(190, 138), P(..j), stroke: 1.3pt)
  draw.line(P(550, 138), P(..j), stroke: 1.3pt)
  draw.line(P(900, 138), P(..j), stroke: 1.3pt)

  box(..a, 240, 105, "a")
  box(..b, 240, 105, "b")
  box(..c, 240, 105, "c")
  cnode(..i, "i")
  cnode(..j, "j")
})
