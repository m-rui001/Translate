// 图 22.1：门限解密与门限签名示意图：(a) 两方响应门限解密；(b) 两方响应门限签名
#set page(width: 16cm, height: 16 * 564 / 1030 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.5pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1030.0
#let P(x, y) = (x * u, -y * u)
// 带右下阴影的方框
#let shbox(x1, y1, x2, y2) = {
  draw.rect(P(x1 + 4, y1 + 4), P(x2 + 4, y2 + 4), fill: black, stroke: none)
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 0.9pt))
}
// 实心细箭头
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black))

#canvas({
  draw.rect(P(0, 0), P(1030, 564), fill: white, stroke: none)

  // ============ (a) 门限解密 ============
  draw.content(P(250, 40), text(size: 10pt)[密文 $c$], anchor: "west")
  arr(235, 26, 235, 70)
  shbox(160, 74, 310, 108)
  draw.content(P(235, 91), text(size: 10pt)[组合器], anchor: "center")
  // combiner 向三个解密服务器分发 c
  arr(235, 112, 108, 184)
  arr(235, 112, 235, 184)
  arr(235, 112, 360, 184)
  draw.content(P(146, 147), text(size: 10pt)[$c$], anchor: "center")
  draw.content(P(235, 150), text(size: 10pt)[$c$], anchor: "center")
  draw.content(P(322, 145), text(size: 10pt)[$c$], anchor: "center")
  shbox(62, 185, 155, 220)
  shbox(190, 185, 275, 220)
  shbox(305, 185, 398, 220)
  draw.content(P(108, 202), text(size: 10pt)[$s k_1$], anchor: "center")
  draw.content(P(232, 202), text(size: 10pt)[$s k_2$], anchor: "center")
  draw.content(P(351, 202), text(size: 10pt)[$s k_3$], anchor: "center")
  // 两台服务器响应
  arr(105, 224, 175, 283)
  arr(350, 224, 300, 283)
  draw.content(P(177, 247), text(size: 10pt)[$c'_1$], anchor: "center")
  draw.content(P(285, 247), text(size: 10pt)[$c'_3$], anchor: "center")
  shbox(160, 285, 310, 320)
  draw.content(P(235, 302), text(size: 10pt)[组合器], anchor: "center")
  arr(235, 324, 235, 362)
  draw.content(P(250, 346), text(size: 10pt)[明文 $m$], anchor: "west")
  // 图注 (a)
  draw.content(P(16, 392), block(width: 490 * u * 1cm, text(size: 8.2pt)[*门限解密*：使用三个解密服务器中两个的响应。组合器将密文 $c$ 发送给全部三个解密服务器，两个服务器响应后，组合器得到明文 $m$。]), anchor: "north-west")

  // ============ (b) 门限签名 ============
  draw.content(P(645, 40), text(size: 10pt)[消息 $m$], anchor: "west")
  arr(610, 26, 610, 70)
  shbox(545, 74, 675, 108)
  draw.content(P(610, 91), text(size: 10pt)[组合器], anchor: "center")
  arr(610, 112, 490, 184)
  arr(610, 112, 610, 184)
  arr(610, 112, 730, 184)
  draw.content(P(540, 147), text(size: 10pt)[$m$], anchor: "center")
  draw.content(P(612, 150), text(size: 10pt)[$m$], anchor: "center")
  draw.content(P(690, 145), text(size: 10pt)[$m$], anchor: "center")
  shbox(455, 185, 530, 220)
  shbox(575, 185, 655, 220)
  shbox(685, 185, 770, 220)
  draw.content(P(492, 202), text(size: 10pt)[$s k_1$], anchor: "center")
  draw.content(P(615, 202), text(size: 10pt)[$s k_2$], anchor: "center")
  draw.content(P(727, 202), text(size: 10pt)[$s k_3$], anchor: "center")
  arr(500, 224, 575, 283)
  arr(715, 224, 645, 283)
  draw.content(P(565, 247), text(size: 10pt)[$sigma'_1$], anchor: "center")
  draw.content(P(660, 247), text(size: 10pt)[$sigma'_3$], anchor: "center")
  shbox(545, 285, 675, 320)
  draw.content(P(610, 302), text(size: 10pt)[组合器], anchor: "center")
  arr(610, 324, 610, 362)
  draw.content(P(628, 346), text(size: 10pt)[签名 $sigma$], anchor: "west")
  // 图注 (b)
  draw.content(P(528, 392), block(width: 490 * u * 1cm, text(size: 8.2pt)[*门限签名*：使用三个签名服务器中两个的响应。组合器将消息 $m$ 发送给全部三个签名服务器，两个服务器响应后，组合器得到签名 $sigma$。]), anchor: "north-west")
})
