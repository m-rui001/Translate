// 图 10.1：基于陷门置换的公钥加密（Alice 生成密钥，Bob 用 pk 加密，Alice 用 sk 解密）
#set page(width: 11cm, height: 6.09cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.0
#let u = W / 627.0
#let P(x, y) = (x * u, -y * u)
// 带右下阴影的方框，模拟原图的立体边框
#let shadow-box(x1, y1, x2, y2) = {
  draw.rect(P(x1 + 4, y1 + 4), P(x2 + 4, y2 + 4), fill: black, stroke: none)
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1pt))
}

#canvas({
  draw.rect(P(0, 0), P(627, 347), fill: white, stroke: none)
  shadow-box(16, 20, 180, 218)
  shadow-box(450, 20, 611, 218)
  draw.content(P(98, 43), text(size: 11pt)[Alice])
  draw.content(P(540, 45), text(size: 11pt)[Bob])
  draw.content(P(98, 92), text(size: 11pt)[$(p k, s k) arrow.l^"R" G()$])
  draw.content(P(540, 92), text(size: 11pt)[$x arrow.l^"R" cal(X)$])
  // Alice 向 Bob 发送 pk
  draw.line(P(180, 113), P(450, 113), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))
  draw.content(P(268, 101), text(size: 10pt)[$p k$])
  // Bob 向 Alice 发送密文
  draw.line(P(450, 181), P(180, 181), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))
  draw.content(P(326, 169), text(size: 10pt)[$y arrow.l F(p k, x)$])
  // Alice 输出明文
  draw.line(P(97, 222), P(97, 280), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))
  draw.content(P(97, 297), text(size: 11pt)[$x arrow.l I(s k, y)$])
  // Bob 输出 x
  draw.line(P(554, 222), P(554, 280), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))
  draw.content(P(554, 297), text(size: 11pt)[$x$])
})
