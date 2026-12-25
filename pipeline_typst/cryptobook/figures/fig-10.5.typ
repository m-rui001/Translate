// 图 10.5：Merkle 谜题密钥交换（Alice 发送谜题集合，Bob 选取并返回解答）
#set page(width: 11.5cm, height: 5.23cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5
#let u = W / 746.0
#let P(x, y) = (x * u, -y * u)
#let shadow-box(x1, y1, x2, y2) = {
  draw.rect(P(x1 + 4, y1 + 4), P(x2 + 4, y2 + 4), fill: black, stroke: none)
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1pt))
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black))

#canvas({
  draw.rect(P(0, 0), P(746, 339), fill: white, stroke: none)
  draw.content(P(118, 30), text(size: 11pt)[Alice])
  draw.content(P(640, 30), text(size: 11pt)[Bob])
  shadow-box(24, 42, 195, 232)
  shadow-box(565, 42, 738, 232)
  // Alice -> Bob：谜题列表
  arr(195, 110, 565, 110)
  draw.content(P(390, 92), text(size: 10pt)[谜题 $P_1, dots.h, P_L$])
  // Bob -> Alice：解答编号与密钥
  arr(565, 193, 195, 193)
  draw.content(P(370, 175), text(size: 10pt)[$ell arrow.l D(k, c_2)$])
  // Bob 内部选择与谜题内容
  draw.content(P(640, 110), text(size: 10pt)[$j arrow.l^"R" {1, dots.h, ell}$])
  draw.content(P(648, 170), text(size: 10pt)[$P_j = (c_1, c_2, c_3)$])
  // 输出
  arr(107, 232, 107, 290)
  arr(652, 232, 652, 290)
  draw.content(P(95, 320), text(size: 10pt)[$k arrow.l s_ell$])
  draw.content(P(652, 320), text(size: 10pt)[$k arrow.l s_ell$])
})
