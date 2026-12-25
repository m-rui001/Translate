// 图 12.4：基于重加密/随机化函数 E_a 的明文恢复性（IND-PRE）实验
#set page(width: 12.5cm, height: 9.87cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 832.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(832, 657), fill: white, stroke: none)
  // 初始化
  t(70, 38)[初始化：]
  t(105, 68)[$(p k, s k) arrow.l^"R" G_a (), x arrow.l^"R" cal(X), r arrow.l^"R" cal(R), y arrow.l E_a (p k, x; r)$]
  t(105, 98)[初始化空关联数组 $M a p: cal(X) arrow.r cal(R)$ 和 $"Pre": cal(Y) arrow.r cal(X)$]
  t(20, 128)[(1)]
  t(105, 128)[$M a p [x] arrow.l r$]
  t(105, 158)[将公钥 $p k$ 发送给 $cal(A)$；]
  // 图像预言机查询
  t(55, 188)[收到像预言机查询 $hat(y) in cal(Y)$:]
  t(105, 218)[若 $hat(y) = y$ 则]
  t(155, 248)[$italic("result") arrow.l "yes"$]
  t(105, 278)[否则]
  t(155, 308)[$hat(x) arrow.l D_a (s k, hat(y))$]
  t(155, 338)[若 $hat(x) in.not "Domain"(M a p)$ 则 $M a p [hat(x)] arrow.l^"R" cal(R)$]
  t(155, 368)[$hat(r) arrow.l M a p [hat(x)]$]
  t(20, 398)[(2)]
  t(155, 398)[若 $E_a (p k, hat(x); hat(r)) = hat(y)$]
  t(210, 428)[则 $italic("result") arrow.l "yes"$]
  t(210, 458)[否则 $italic("result") arrow.l "no"$]
  t(105, 488)[将 $italic("result")$ 发送给 $cal(A)$；]
  // 随机预言机查询
  t(55, 518)[收到随机预言机查询 $hat(x) in cal(X)$:]
  t(105, 548)[若 $hat(x) in.not "Domain"(M a p)$ 则 $M a p [hat(x)] arrow.l^"R" cal(R)$]
  t(105, 578)[$hat(r) arrow.l M a p [hat(x)], hat(y) arrow.l E_a (p k, hat(x); hat(r)), "Pre"[hat(y)] arrow.l hat(x)$]
  t(105, 608)[将 $hat(r)$ 发送给 $cal(A)$；]
})
