// 图 9.5：多项式求值的表达式树（逐层向上求和）与对应公式
#set page(width: 14cm, height: 12.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1482.0
#let PH = 1355.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#let cnode(cx, cy, lab) = {
  draw.circle(P(cx, cy), radius: 62 * u, fill: white, stroke: 1.1pt)
  draw.content(P(cx, cy), anchor: "center", text(size: 11pt, lab))
}
#let bnode(cx, cy, w, lab) = {
  draw.rect(P(cx - w / 2, cy - 48), P(cx + w / 2, cy + 48), stroke: 1.1pt, fill: white)
  draw.content(P(cx, cy), anchor: "center", text(size: 11pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 树的各层 ----------
  // 根节点 x_1
  draw.line(P(420, 20), P(420, 90), stroke: 1.1pt)
  cnode(420, 150, [$x_1$])

  // 第二层：左侧矩形 x_1 与中间矩形 x_1+x_2+x_3
  draw.line(P(392, 182), P(140, 342), stroke: 1.1pt)
  bnode(140, 390, 190, [$x_1$])
  draw.line(P(420, 212), P(420, 342), stroke: 1.1pt)
  bnode(480, 390, 280, [$x_1 + x_2 + x_3$])

  // x_2、x_3
  draw.line(P(480, 438), P(360, 548), stroke: 1.1pt)
  draw.line(P(480, 438), P(570, 548), stroke: 1.1pt)
  cnode(350, 610, [$x_2$])
  cnode(580, 610, [$x_3$])

  // 第三层矩形 x_3+x_4+x_5
  draw.line(P(580, 672), P(580, 772), stroke: 1.1pt)
  bnode(580, 820, 280, [$x_3 + x_4 + x_5$])

  // x_4、x_5
  draw.line(P(580, 868), P(420, 968), stroke: 1.1pt)
  draw.line(P(580, 868), P(760, 968), stroke: 1.1pt)
  cnode(410, 1030, [$x_4$])
  cnode(770, 1030, [$x_5$])

  // 叶子矩形
  draw.line(P(410, 1092), P(410, 1192), stroke: 1.1pt)
  bnode(410, 1240, 200, [$x_4$])
  draw.line(P(770, 1092), P(770, 1192), stroke: 1.1pt)
  bnode(770, 1240, 180, [$x_5$])

  // 向上求和的小标注
  draw.content(P(262, 235), anchor: "center", text(size: 11pt)[$x_1 arrow.t$])
  draw.content(P(230, 500), anchor: "center", text(size: 11pt)[$1 arrow.t$])
  draw.content(P(300, 920), anchor: "center", text(size: 11pt)[$x_4 arrow.t$])
  draw.content(P(870, 920), anchor: "center", text(size: 11pt)[$x_5 arrow.t$])
  draw.content(P(300, 1150), anchor: "center", text(size: 11pt)[$x_4 arrow.t$])
  draw.content(P(870, 1150), anchor: "center", text(size: 11pt)[$x_5 arrow.t$])
  draw.content(P(750, 815), anchor: "center", text(size: 11pt)[$x_5 arrow.t$])

  // ---------- 右侧公式 ----------
  draw.content(P(560, 45), anchor: "north-west", text(size: 10.5pt)[
    $sum_(x_2, x_3) x_1 (x_1 + x_2 + x_3)(2 + x_3) = 10 x_1^2 + 11 x_1$
  ])
  draw.content(P(720, 265), anchor: "north-west", text(size: 13pt)[
    $(x_1 + x_2 + x_3)(2 + x_3) arrow.t$
  ])
  draw.content(P(780, 500), anchor: "north-west", text(size: 13pt)[
    $sum_(x_4, x_5) (x_3 + x_4 + x_5) x_4 x_5$ \
    $= 2 + x_3 arrow.t$
  ])
  draw.content(P(880, 760), anchor: "north-west", text(size: 13pt)[
    $(x_3 + x_4 + x_5) x_4 x_5 arrow.t$
  ])
})
