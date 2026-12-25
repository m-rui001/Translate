// 图 13.2：针对 RSA-FDH 签名的安全性归约（B 模拟签名预言机并向 A 提供挑战公钥）
#set page(width: 13.5cm, height: 9.38cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9.2pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 836.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(836, 581), fill: white, stroke: none)
  t(70, 40)[初始化： #h(0.6em) $italic("//")$ #h(0.4em) $italic("生成随机") y_1, dots.h, y_t in cal(Y)$]
  t(120, 70)[$Omega arrow.l emptyset$]
  t(120, 100)[对 $i = 1, dots.h, t$:]
  t(180, 130)[抛一枚偏置硬币 $c_i in {0, 1}$ 使得 $Pr [c_i = 1] = 1 \/ (Q + 1)$]
  t(180, 160)[若 $c_i = 1$ 则 $Omega arrow.l Omega union {i}$]
  t(25, 190)[(1)]
  t(180, 190)[重复]
  t(235, 220)[$x_i arrow.l^"R" bb(Z)_n$, #h(0.6em) $y_i arrow.l x_i^e dot y_*^(c_i)$ #h(0.8em) $italic("//")$ #h(0.4em) 因此 $y_i = x_i^e$ 或 $y_i = x_i^e dot y_*$]
  t(180, 250)[直到 $y_i in cal(Y)$]
  t(120, 280)[将 $(n, e)$ 与 $(y_1, dots.h, y_t)$ 发送给 $cal(A)$]
  t(70, 310)[$italic("//")$ #h(0.4em) $cal(B)$ 现在已知所有 $y_i$ 其中 $i in.not Omega$]
  t(70, 340)[收到揭示查询 $j in {1, dots.h, t}$ 来自 $cal(A)$：]
  t(120, 370)[若 $j in.not Omega$]
  t(170, 400)[则 将 $x_j$ 发送给 $cal(A)$]
  t(170, 430)[否则输出失败并停止]
  t(70, 460)[当 $cal(A)$ 输出一对 $(nu, x)$:]
  t(120, 490)[若 $nu in Omega$]
  t(25, 520)[(2)]
  t(170, 520)[则 $hat(x) arrow.l x \/ x_nu$, 输出 $hat(x)$]
  t(170, 550)[否则输出失败并停止]
})
