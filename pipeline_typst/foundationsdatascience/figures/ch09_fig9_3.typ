// 图 9.3：四个子句约束椭圆连接到三个变量圆
#set page(width: 16cm, height: 4.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1752.0
#let PH = 533.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 椭圆约束节点
#let clabel(cx, cy, lab) = {
  let rx = 132
  let ry = 45
  let pts = range(0, 97).map(i => {
    let t = i / 96 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: 1.1pt, fill: white)
  draw.content(P(cx, cy), anchor: "center", text(size: 11.5pt, lab))
}

// 变量圆
#let vnode(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 82 * u, fill: white, stroke: 1.1pt)
  draw.content(P(cx, cy), anchor: "center", text(size: 15pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 四个约束椭圆（第一行）与三个变量圆（第二行）
  let cons = (
    (190, [$x_1 + x_2 + x_3$]),
    (645, [$x_1 + overline(x_2)$]),
    (1105, [$overline(x_1) + overline(x_3)$]),
    (1575, [$overline(x_2) + overline(x_3)$]),
  )
  let bot = ((435, 400), (885, 400), (1335, 400))

  // 边（先画线，再由白底节点遮盖端点）
  // 1) x1+x2+x3 连接 x1,x2,x3
  for b in bot {
    draw.line(P(190, 90), P(..b), stroke: 1.0pt)
  }
  // 2) x1+x2 连接 x1,x2
  draw.line(P(645, 90), P(..bot.at(0)), stroke: 1.0pt)
  draw.line(P(645, 90), P(..bot.at(1)), stroke: 1.0pt)
  // 3) x1+x3 连接 x1,x3
  draw.line(P(1105, 90), P(..bot.at(0)), stroke: 1.0pt)
  draw.line(P(1105, 90), P(..bot.at(2)), stroke: 1.0pt)
  // 4) x2+x3 连接 x2,x3
  draw.line(P(1575, 90), P(..bot.at(1)), stroke: 1.0pt)
  draw.line(P(1575, 90), P(..bot.at(2)), stroke: 1.0pt)

  for (cx, lab) in cons {
    clabel(cx, 48, lab)
  }
  for (i, p) in bot.enumerate() {
    vnode(p.at(0), p.at(1), [$x_#(i + 1)$])
  }
})
