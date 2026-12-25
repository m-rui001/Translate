// 图 12.1：Fujisaki–Okamoto 变换（FO）在选择密文攻击（IND-CCA）下的解密应答实验
#set page(width: 13.5cm, height: 10.65cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 923.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(923, 728), fill: white, stroke: none)
  // 初始化
  t(110, 36)[初始化：]
  t(140, 66)[$(p k, s k) arrow.l^"R" G(), x arrow.l^"R" cal(X), y arrow.l F(p k, x)$]
  t(140, 96)[$c arrow.l bot$]
  t(140, 127)[初始化空关联数组 $"Pre": cal(Y) arrow.r cal(X)$ 和 $M a p': cal(Y) arrow.r cal(K)$]
  t(140, 157)[$k arrow.l^"R" cal(K), b arrow.l^"R" {0, 1}$]
  t(30, 187)[(1)]
  t(140, 187)[$M a p' [y] arrow.l k$]
  t(140, 217)[将公钥 $p k$ 发送给 $cal(A)$；]
  // 加密查询
  t(70, 247)[收到加密查询 $(m_0, m_1) in cal(M)^2$:]
  t(140, 277)[$c arrow.l^"R" E_s (k, m_b)$, 将 $(y, c)$ 发送给 $cal(A)$；]
  // 解密查询
  t(70, 307)[收到解密查询 $(hat(y), hat(c)) in cal(X) times cal(C)$, 的像元，其中 $(hat(y), hat(c)) != (y, c)$:]
  t(140, 337)[若 $hat(y) = y$ 则]
  t(195, 367)[$hat(m) arrow.l D_s (k, hat(c))$]
  t(140, 397)[否则]
  t(195, 427)[若 $hat(y) in.not "Domain"(M a p')$ 则 $M a p' [hat(y)] arrow.l^"R" cal(K)$]
  t(30, 457)[(2)]
  t(195, 457)[若 $"Image"(p k, s k, hat(y)) = "no"$ #text("//") i.e., $hat(y)$ is not in the image of $F(p k, dot)$]
  t(250, 487)[则 $hat(m) arrow.l "reject"$]
  t(250, 517)[否则 $hat(k) arrow.l M a p' [hat(y)], hat(m) arrow.l D_s (hat(k), hat(c))$]
  t(140, 547)[将 $hat(m)$ 发送给 $cal(A)$；]
  // 随机预言机查询
  t(70, 577)[收到随机预言机查询 $hat(x) in cal(X)$:]
  t(140, 607)[$hat(y) arrow.l F(p k, hat(x)), "Pre"[hat(y)] arrow.l hat(x)$]
  t(140, 637)[若 $hat(y) in.not "Domain"(M a p')$ 则 $M a p' [hat(y)] arrow.l^"R" cal(K)$]
  t(140, 667)[将 $M a p' [hat(y)]$ 发送给 $cal(A)$]
})
