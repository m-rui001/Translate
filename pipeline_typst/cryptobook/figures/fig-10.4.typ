// 图 10.4：带主动攻击者（中间人）的 Diffie–Hellman 密钥交换
#set page(width: 13cm, height: 6.49cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.0
#let u = W / 839.0
#let P(x, y) = (x * u, -y * u)
#let shadow-box(x1, y1, x2, y2) = {
  draw.rect(P(x1 + 4, y1 + 4), P(x2 + 4, y2 + 4), fill: black, stroke: none)
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1pt))
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))

#canvas({
  draw.rect(P(0, 0), P(839, 419), fill: white, stroke: none)
  draw.content(P(130, 30), text(size: 11pt)[Alice])
  draw.content(P(425, 28), text(size: 11pt)[对手])
  draw.content(P(745, 30), text(size: 11pt)[Bob])
  shadow-box(43, 45, 175, 287)
  shadow-box(357, 45, 490, 287)
  shadow-box(680, 45, 812, 287)
  draw.content(P(125, 155), text(size: 11pt)[$alpha arrow.l^"R" bb(Z)_q$])
  draw.content(P(405, 155), text(size: 11pt)[$alpha' arrow.l^"R" bb(Z)_q$])
  draw.content(P(405, 215), text(size: 11pt)[$beta' arrow.l^"R" bb(Z)_q$])
  draw.content(P(760, 155), text(size: 11pt)[$beta arrow.l^"R" bb(Z)_q$])
  // Alice 与攻击者之间的消息
  arr(175, 180, 357, 180)
  draw.content(P(255, 168), text(size: 10pt)[$u arrow.l g^alpha$])
  arr(357, 242, 175, 242)
  draw.content(P(250, 230), text(size: 10pt)[$v' arrow.l g^(beta')$])
  // 攻击者与 Bob 之间的消息
  arr(490, 180, 680, 180)
  draw.content(P(580, 168), text(size: 10pt)[$u' arrow.l g^(alpha')$])
  arr(680, 242, 490, 242)
  draw.content(P(580, 230), text(size: 10pt)[$v arrow.l g^beta$])
  // 各自计算出的密钥
  arr(95, 287, 95, 345)
  arr(430, 287, 430, 345)
  arr(745, 287, 745, 345)
  draw.content(P(90, 368), text(size: 10pt)[$k_a arrow.l (v')^alpha = g^(alpha beta')$])
  draw.content(P(430, 368), text(size: 10pt)[$k_a, k_b$])
  draw.content(P(745, 368), text(size: 10pt)[$k_b arrow.l (u')^beta = g^(alpha' beta)$])
})
