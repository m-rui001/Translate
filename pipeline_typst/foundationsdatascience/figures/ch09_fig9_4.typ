// 图 9.4：五个子句约束与五个变量之间的关联图
#set page(width: 16cm, height: 4.52cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1570.0
#let PH = 444.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#let clabel(cx, cy, rx, ry, lab) = {
  let pts = range(0, 49).map(i => {
    let t = i / 48 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: 1.1pt, fill: white)
  draw.content(P(cx, cy), anchor: "center", text(size: 11pt, lab))
}

#let vnode(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 68 * u, fill: white, stroke: 1.1pt)
  draw.content(P(cx, cy), anchor: "center", text(size: 12pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let bot = ((135, 350), (440, 350), (790, 350), (1110, 350), (1420, 350))

  // 显式连线
  draw.line(P(135, 150), P(..bot.at(0)), stroke: 1.0pt)
  for j in (0, 1, 2) {
    draw.line(P(460, 152), P(..bot.at(j)), stroke: 1.0pt)
  }
  for j in (2, 3, 4) {
    draw.line(P(785, 152), P(..bot.at(j)), stroke: 1.0pt)
  }
  draw.line(P(1110, 140), P(..bot.at(3)), stroke: 1.0pt)
  draw.line(P(1420, 145), P(..bot.at(4)), stroke: 1.0pt)

  for (cx, rx, lab) in (
    (135, 120, [$x_1$]),
    (460, 160, [$x_1 + x_2 + x_3$]),
    (785, 160, [$x_3 + x_4 + x_5$]),
    (1110, 120, [$x_4$]),
    (1420, 120, [$x_5$]),
  ) {
    clabel(cx, 85, rx, 62, lab)
  }
  for (i, p) in bot.enumerate() {
    vnode(p.at(0), p.at(1), [$x_#(i + 1)$])
  }
})
