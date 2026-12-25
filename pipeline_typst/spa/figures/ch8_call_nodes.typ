// =====================================================================
// 图 8.x —— 函数调用对应的调用节点与调用后节点（原图 ch8_call_nodes.png，297×324 px）
// 上框为调用节点 □ = f(E_1, ..., E_n)，下框为调用后节点 X = □；
// 两框左侧由一条虚线曲线箭头相连（表示返回值的传递），上下各有一条入/出边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9.0
#let PW = 297
#let PH = 324
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 虚线占位方框（原图中的 □ 占位符）
#let hole(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white,
  stroke: (thickness: 1.1pt, dash: "dashed"))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 上下两个语句方框 ----
  draw.rect(P(66, 100), P(273, 141), fill: white, stroke: 1.5pt)
  draw.rect(P(104, 189), P(214, 230), fill: white, stroke: 1.5pt)

  // ---- 上框：□ = f(E_1,...,E_n) ----
  hole(82, 113, 97, 128)
  draw.content(P(104, 120.5), text(size: 17pt)[$= f(E_1, ..., E_n)$], anchor: "west")

  // ---- 下框：X = □ ----
  draw.content(P(118, 209.5), text(size: 17pt)[$X =$], anchor: "west")
  hole(165, 202, 180, 217)

  // ---- 上方进入调用节点的箭头 ----
  draw.line(P(143, 0), P(143, 97), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.0))

  // ---- 下方离开调用后节点的箭头 ----
  draw.line(P(143, 230), P(143, 306), stroke: 1.5pt,
    mark: (end: "stealth", fill: black, scale: 2.0))

  // ---- 左侧虚线曲线箭头：从调用节点连到调用后节点 ----
  draw.bezier(P(66, 120), P(103, 205),
    P(22, 125), P(22, 198),
    stroke: (thickness: 1.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.6))
})
