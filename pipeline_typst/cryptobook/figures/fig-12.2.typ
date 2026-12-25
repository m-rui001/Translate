// 图 12.2：基于 DHP 的 Fujisaki–Okamoto 类变换的 IND-CCA 安全实验
#set page(width: 12cm, height: 11.94cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let u = W / 821.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(821, 817), fill: white, stroke: none)
  // 初始化
  t(85, 40)[初始化：]
  t(115, 70)[$alpha, beta arrow.l^"R" bb(Z)_q, u arrow.l g^alpha, v arrow.l g^beta, w arrow.l g^(alpha beta)$]
  t(115, 100)[$k arrow.l^"R" cal(K), b arrow.l^"R" {0, 1}$]
  t(115, 130)[$c arrow.l bot$]
  t(115, 160)[初始化三个空关联数组]
  t(175, 188)[$M a p: bb(G)^2 arrow.r cal(K), M a p': bb(G) arrow.r cal(K)$, 和 $S o l: bb(G) arrow.r bb(G)$]
  t(25, 218)[(1)]
  t(115, 218)[$M a p [v, w] arrow.l k, M a p' [v] arrow.l k$]
  t(115, 248)[将公钥 $u$ 发送给 $cal(A)$；]
  // 加密查询
  t(65, 278)[收到加密查询 $(m_0, m_1) in cal(M)^2$:]
  t(115, 308)[$c arrow.l^"R" E_s (k, m_b)$, 将 $(v, c)$ 发送给 $cal(A)$；]
  // 解密查询
  t(65, 338)[收到解密查询 $(hat(v), hat(c)) in bb(G) times cal(C)$, 的像元，其中 $(hat(v), hat(c)) != (v, c)$:]
  t(115, 368)[若 $hat(v) = v$ 则]
  t(165, 398)[$hat(m) arrow.l D_s (k, hat(c))$]
  t(115, 428)[否则]
  t(165, 458)[若 $hat(v) in.not "Domain"(M a p')$ 则 $M a p' [hat(v)] arrow.l^"R" cal(K)$]
  t(165, 488)[$hat(k) arrow.l M a p' [hat(v)], hat(m) arrow.l D_s (hat(k), hat(c))$]
  t(115, 518)[将 $hat(m)$ 发送给 $cal(A)$；]
  // 随机预言机查询
  t(65, 548)[收到随机预言机查询 $(hat(v), hat(w)) in bb(G)^2$:]
  t(115, 578)[若 $(hat(v), hat(w)) in.not "Domain"(M a p)$ 则]
  t(165, 608)[若 $"DHP"(alpha, hat(v), hat(w))$ 则]
  t(215, 638)[若 $hat(v) in.not "Domain"(M a p')$ 则 $M a p' [hat(v)] arrow.l^"R" cal(K)$]
  t(215, 668)[$M a p [hat(v), hat(w)] arrow.l M a p' [hat(v)], S o l [hat(v)] arrow.l hat(w)$]
  t(165, 698)[否则]
  t(215, 728)[$M a p [hat(v), hat(w)] arrow.l^"R" cal(K)$]
  t(115, 758)[将 $M a p [hat(v), hat(w)]$ 发送给 $cal(A)$]
})
