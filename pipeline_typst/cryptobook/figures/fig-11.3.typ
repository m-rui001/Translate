// 图 11.3：基于 CDH 的 ElGamal 变体的随机预言机安全实验
#set page(width: 11.5cm, height: 7.04cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5
#let u = W / 684.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(684, 419), fill: white, stroke: none)
  // 初始化阶段
  t(70, 22)[初始化：]
  t(18, 52)[(1)]
  t(125, 52)[$alpha, beta arrow.l^"R" bb(Z)_q, u arrow.l g^alpha, v arrow.l g^beta, w arrow.l g^(alpha beta)$]
  t(125, 80)[初始化一个空关联数组 $M a p: bb(G)^2 arrow.r cal(K)$]
  t(18, 109)[(2)]
  t(125, 109)[$k arrow.l^"R" cal(K), b arrow.l^"R" {0, 1}$]
  t(18, 137)[(3)]
  t(125, 137)[$M a p [v, w] arrow.l k$]
  t(125, 164)[将公钥 $u$ 发送给 $cal(A)$；]
  // 单次加密查询
  t(70, 196)[收到唯一的加密查询 $(m_0, m_1) in cal(M)^2$:]
  t(18, 226)[(4)]
  t(125, 226)[$c arrow.l^"R" E_s (k, m_b)$]
  t(125, 253)[将 $(v, c)$ 发送给 $cal(A)$；]
  // 随机预言机查询
  t(70, 285)[收到随机预言机查询 $(hat(v), hat(w)) in bb(G)^2$:]
  t(125, 312)[若 $(hat(v), hat(w)) in.not "Domain"(M a p)$ 则 $M a p [hat(v), hat(w)] arrow.l^"R" cal(K)$]
  t(125, 340)[将 $M a p [hat(v), hat(w)]$ 发送给 $cal(A)$]
})
