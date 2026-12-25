// 图 20.2：模拟器 Sim（用于零知识证明的模拟）的查询应答算法
#set page(width: 11.5cm, height: 6.39cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11.5
#let u = W / 671.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(671, 373), fill: white, stroke: none)
  t(60, 28)[初始化：]
  t(95, 59)[初始化一个空关联数组 $M a p: cal(Y) times cal(T) arrow.r cal(C)$；]
  t(20, 98)[收到 (sim-proof-query, $y$)：]
  t(95, 128)[$c arrow.l^"R" cal(C), (t, z) arrow.l^"R" "Sim"_1 (y, c)$]
  t(95, 158)[若 $(y, t) in.not "Domain"(M a p)$]
  t(135, 187)[则 $M a p [y, t] arrow.l c$]
  t(180, 217)[返回 $(t, z)$]
  t(135, 247)[否则返回失败；]
  t(20, 285)[收到 (sim-oracle-query, $(hat(y), hat(t))$)：]
  t(95, 315)[若 $(hat(y), hat(t)) in.not "Domain"(M a p)$ 则 $M a p [hat(y), hat(t)] arrow.l^"R" cal(C)$]
  t(95, 345)[返回 $M a p [hat(y), hat(t)]$]
})
