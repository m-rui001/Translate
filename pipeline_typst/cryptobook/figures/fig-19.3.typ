// 图 19.3：针对 Schnorr 签名不可伪造性的归约算法（模拟签名与随机预言机并判定伪造）
#set page(width: 13cm, height: 11.28cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.0
#let u = W / 748.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(748, 649), fill: white, stroke: none)
  t(65, 27)[初始化：]
  t(100, 60)[$alpha arrow.l^"R" bb(Z)_q, u arrow.l g^alpha$]
  t(100, 89)[初始化空关联数组 $M a p: cal(M) times bb(G) arrow.r cal(C)$ 和]
  t(150, 119)[$E x p l i c i t: cal(M) times bb(G) arrow.r bb(Z)$]
  t(100, 148)[将公钥 $u$ 发送给 $cal(A)$；]
  t(45, 187)[收到第 $i$ 个签名查询 $m_i in cal(M)$:]
  t(100, 217)[$alpha_(t i) arrow.l^"R" bb(Z)_q, u_(t i) arrow.l g^(alpha_(t i)), c_i arrow.l^"R" cal(C)$]
  t(15, 247)[(1)]
  t(100, 247)[若 $(m_i, u_(t i)) in "Domain"(M a p)$ 则 $c_i arrow.l M a p [m_i, u_(t i)]$]
  t(100, 276)[$M a p [m_i, u_(t i)] arrow.l c_i$]
  t(100, 307)[$alpha_(z i) arrow.l alpha_(t i) + alpha c_i$]
  t(100, 336)[将 $(u_(t i), alpha_(z i))$ 发送给 $cal(A)$；]
  t(45, 376)[收到第 $j$ 个随机预言机查询 $(hat(m)_j, hat(u)_j) in cal(M) times bb(G)$:]
  t(100, 405)[若 $(hat(m)_j, hat(u)_j) in.not "Domain"(M a p)$ 则]
  t(150, 435)[$M a p [hat(m)_j, hat(u)_j] arrow.l^"R" cal(C), E x p l i c i t [hat(m)_j, hat(u)_j] arrow.l j$]
  t(100, 465)[将 $M a p [hat(m)_j, hat(u)_j]$ 发送给 $cal(A)$；]
  t(45, 503)[收到伪造尝试 $(m, u_t, alpha_z)$:]
  t(100, 532)[$italic("//")$ #h(0.4em) $italic("由假设，") (m, u_t) in "Domain"(E x p l i c i t)$]
  t(100, 562)[若 $g^(alpha_z) = u_t dot u^c$ 其中 $c = M a p [m, u_t]$]
  t(150, 592)[则输出 "win"]
  t(150, 622)[否则输出 "lose"]
})
