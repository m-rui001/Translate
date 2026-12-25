// 图 19.4：针对 Schnorr 签名 EUF-CMA 安全性的归约算法（利用窃听对话模拟签名器并冒充验证者）
#set page(width: 14.5cm, height: 9.28cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.4pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 925.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(925, 592), fill: white, stroke: none)
  t(60, 27)[初始化：]
  t(90, 59)[从挑战者处获得验证密钥 $u$ （来自挑战者）]
  t(90, 89)[从挑战者处获得窃听会话 $(u_(t i), c_i, alpha_(z i))$ 对 $i = 1, dots.h, Q_s$ （来自挑战者）]
  t(90, 118)[初始化空关联数组 $M a p: cal(M) times bb(G) arrow.r cal(C)$ 和]
  t(135, 148)[$E x p l i c i t: cal(M) times bb(G) arrow.r bb(Z)$]
  t(90, 178)[将 $u$ 发送给 $cal(A)$；]
  t(35, 217)[收到第 $i$ 个签名查询 $m_i in cal(M)$ 来自 $cal(A)$：]
  t(90, 246)[$M a p [m_i, u_(t i)] arrow.l c_i$]
  t(90, 276)[将 $(u_(t i), alpha_(z i))$ 发送给 $cal(A)$；]
  t(35, 316)[收到第 $j$ 个随机预言机查询 $(hat(m)_j, hat(u)_j) in cal(M) times bb(G)$:]
  t(90, 346)[若 $(hat(m)_j, hat(u)_j) in.not "Domain"(M a p)$ 则]
  t(135, 376)[对验证者发起冒充尝试 $V_j$:]
  t(180, 405)[将 $hat(u)_j$ 发送给 $V_j$, ，其返回挑战 $hat(c)_j$；]
  t(135, 435)[$M a p [hat(m)_j, hat(u)_j] arrow.l hat(c)_j, E x p l i c i t [hat(m)_j, hat(u)_j] arrow.l j$]
  t(90, 465)[将 $M a p [hat(m)_j, hat(u)_j]$ 发送给 $cal(A)$；]
  t(35, 502)[收到伪造尝试 $(m, u_t, alpha_z)$:]
  t(90, 532)[$italic("//")$ #h(0.4em) $italic("由假设，") (m, u_t) in "Domain"(E x p l i c i t)$]
  t(90, 563)[将最终消息 $alpha_z$ 发送给 $V_j$, 其中 $j = E x p l i c i t [m, u_t]$]
})
