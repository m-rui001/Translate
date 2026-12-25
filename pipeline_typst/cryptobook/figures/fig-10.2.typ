// 图 10.2：Diffie–Hellman 密钥交换（双方在同一循环群 G 中生成随机指数并交换）
#set page(width: 10cm, height: 7.23cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let u = W / 545.0
#let P(x, y) = (x * u, -y * u)
#let shadow-box(x1, y1, x2, y2) = {
  draw.rect(P(x1 + 4, y1 + 4), P(x2 + 4, y2 + 4), fill: black, stroke: none)
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1pt))
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))

#canvas({
  draw.rect(P(0, 0), P(545, 394), fill: white, stroke: none)
  draw.content(P(90, 50), text(size: 11pt)[$bb(G), g, q$])
  draw.content(P(465, 50), text(size: 11pt)[$bb(G), g, q$])
  arr(90, 62, 90, 112)
  arr(465, 62, 465, 112)
  shadow-box(40, 120, 140, 278)
  shadow-box(415, 120, 515, 278)
  draw.content(P(90, 150), text(size: 11pt)[Alice])
  draw.content(P(465, 150), text(size: 11pt)[Bob])
  draw.content(P(90, 190), text(size: 11pt)[$alpha arrow.l^"R" bb(Z)_q$])
  draw.content(P(465, 190), text(size: 11pt)[$beta arrow.l^"R" bb(Z)_q$])
  // 交换群元素
  arr(140, 178, 415, 178)
  draw.content(P(245, 166), text(size: 10pt)[$u arrow.l g^alpha$])
  arr(415, 242, 140, 242)
  draw.content(P(245, 230), text(size: 10pt)[$v arrow.l g^beta$])
  // 输出共享密钥
  arr(90, 282, 90, 332)
  arr(465, 282, 465, 332)
  draw.content(P(90, 355), text(size: 11pt)[$w arrow.l v^alpha = g^(alpha beta)$])
  draw.content(P(465, 355), text(size: 11pt)[$w arrow.l u^beta = g^(alpha beta)$])
})
