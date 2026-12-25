// =====================================================================
// 图 4.1 —— 布尔公式的语法树（叶子 x1,x2,x̄2,x3,x̄1,x̄3,x4,x̄2）
// 原图：figures/fig4.1.png（615×400）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 615
#let H = 400
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, arr, txt) = (k.P, k.circle, k.arr, k.txt)

#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 0.9pt)
  let nodes = (
    (313, 47, 28, [∨]),
    (162, 137, 28, [∧]),
    (461, 137, 28, [∧]),
    (100, 227, 28, [∧]),
    (215, 227, 28, [∨]),
    (392, 227, 28, [∧]),
    (518, 227, 28, [∨]),
    (47, 350, 28, [$x_1$]),
    (120, 350, 28, [$x_2$]),
    (198, 350, 28, [$overline(x)_2$]),
    (277, 350, 28, [$x_3$]),
    (355, 350, 28, [$overline(x)_1$]),
    (430, 350, 28, [$overline(x)_3$]),
    (505, 350, 28, [$x_4$]),
    (578, 350, 28, [$overline(x)_2$]),
  )
  for (x, y, r, lab) in nodes {
    circle(x, y, r, stroke: lw)
    txt(x, y, lab, size: 11pt)
  }
  let sc = 0.5
  // 叶子 → 第三层
  arr((55, 324), (89, 255), scale: sc)
  arr((112, 324), (100, 255), scale: sc)
  arr((200, 324), (207, 255), scale: sc)
  arr((268, 324), (223, 255), scale: sc)
  arr((363, 324), (385, 255), scale: sc)
  arr((423, 324), (400, 255), scale: sc)
  arr((509, 324), (518, 255), scale: sc)
  arr((568, 324), (524, 255), scale: sc)
  // 第三层 → 第二层
  arr((106, 201), (148, 165), scale: sc)
  arr((209, 201), (174, 165), scale: sc)
  arr((390, 201), (449, 165), scale: sc)
  arr((508, 201), (475, 165), scale: sc)
  // 第二层 → 根
  arr((176, 112), (286, 73), scale: sc)
  arr((443, 112), (342, 73), scale: sc)
})
