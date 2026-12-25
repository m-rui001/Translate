// 图 11.2：针对公钥加密方案的随机预言机选择明文攻击（IND-CPA）安全实验
#set page(width: 11.5cm, height: 7.04cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5
#let u = W / 684.0
#let P(x, y) = (x * u, -y * u)
// 在给定像素坐标处放置一行左对齐文本
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(684, 419), fill: white, stroke: none)
  // 初始化阶段
  t(70, 50)[初始化：]
  t(18, 83)[(1)]
  t(125, 83)[$(p k, s k) arrow.l^"R" G(), x arrow.l^"R" cal(X), y arrow.l F(p k, x)$]
  t(125, 111)[初始化一个空关联数组 $M a p: cal(X) arrow.r cal(K)$]
  t(18, 140)[(2)]
  t(125, 140)[$k arrow.l^"R" cal(K), b arrow.l^"R" {0, 1}$]
  t(18, 168)[(3)]
  t(125, 168)[$M a p [x] arrow.l k$]
  t(125, 195)[将公钥 $p k$ 发送给 $cal(A)$；]
  // 单次加密查询
  t(70, 225)[收到唯一的加密查询 $(m_0, m_1) in cal(M)^2$:]
  t(18, 255)[(4)]
  t(125, 255)[$c arrow.l^"R" E_s (k, m_b)$]
  t(125, 282)[将 $(y, c)$ 发送给 $cal(A)$；]
  // 随机预言机查询
  t(70, 313)[收到随机预言机查询 $hat(x) in cal(X)$:]
  t(125, 340)[若 $hat(x) in.not "Domain"(M a p)$ 则 $M a p [hat(x)] arrow.l^"R" cal(K)$]
  t(125, 368)[将 $M a p [hat(x)]$ 发送给 $cal(A)$]
})
