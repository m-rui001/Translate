// =====================================================================
// 图 8.x —— 调用者与被调用者 CFG 的粘合（原图 ch8_glue.png，1071×705 px）
// 左侧虚线椭圆为调用者 main 的 CFG，右侧虚线椭圆为被调用者 f 的 CFG。
// 调用者中的调用节点 □ = f(E1,...,En) 经实线箭头连到被调用者入口 f(b1,...,bn)；
// 被调用者的出口（result = E 下方空心圆）再连回调用者的调用后节点 X = □。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1071
#let PH = 705
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let hole(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white,
  stroke: (thickness: 1.1pt, dash: "dashed"))

// 虚线椭圆
#let dashed-oval(cx, cy, rx, ry) = draw.circle(P(cx, cy), radius: (rx * u, ry * u),
  fill: white, stroke: (thickness: 1.2pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 两个虚线椭圆区域 ----
  dashed-oval(295, 353, 270, 338)
  dashed-oval(842, 377, 162, 272)

  // ---- 左侧：调用者 ----
  // 调用节点 □ = f(E1,...,En)
  draw.rect(P(186, 310), P(422, 352), fill: white, stroke: 1.4pt)
  hole(198, 321, 213, 336)
  draw.content(P(220, 331), text(size: 13pt)[$= f(E_1, ..., E_n)$], anchor: "west")
  draw.line(P(267, 205), P(267, 308), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.0))

  // 调用后节点 X = □
  draw.rect(P(224, 404), P(348, 446), fill: white, stroke: 1.4pt)
  draw.content(P(240, 425), text(size: 13pt)[$X =$], anchor: "west")
  hole(296, 417, 311, 432)
  draw.line(P(266, 446), P(266, 500), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.0))

  // 左侧虚线曲线箭头（调用节点 → 调用后节点）
  draw.bezier(P(186, 340), P(223, 425),
    P(125, 345), P(125, 420),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.6))

  // ---- 右侧：被调用者 ----
  // 入口：空心圆 + 文字 f(b1,...,bn)
  draw.circle(P(866, 104), radius: 10 * u, fill: white, stroke: 1.3pt)
  draw.content(P(850, 62), text(size: 13pt)[$f(b_1, ..., b_n)$], anchor: "center")
  draw.line(P(866, 114), P(866, 195), stroke: 1.4pt,
    mark: (end: "stealth", fill: black, scale: 1.9))

  // 出口语句 result = E
  draw.rect(P(775, 506), P(978, 549), fill: white, stroke: 1.4pt)
  draw.content(P(876, 527), text(size: 13pt)[
    #text(font: ("Consolas", "DejaVu Sans Mono"))[result] #h(0.15em) $= E$
  ], anchor: "center")
  draw.line(P(866, 420), P(866, 504), stroke: 1.4pt,
    mark: (end: "stealth", fill: black, scale: 1.9))

  // 出口空心圆
  draw.circle(P(866, 650), radius: 10 * u, fill: white, stroke: 1.3pt)
  draw.line(P(866, 549), P(866, 640), stroke: 1.4pt,
    mark: (end: "stealth", fill: black, scale: 1.9))

  // ---- 跨区域实线箭头 ----
  // 调用节点 → 被调用者入口
  draw.bezier(P(422, 331), P(854, 109),
    P(620, 250), P(760, 160),
    stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 1.9))
  // 调用后节点 → 被调用者出口圆
  draw.bezier(P(348, 432), P(856, 648),
    P(560, 520), P(700, 620),
    stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 1.9))
})
