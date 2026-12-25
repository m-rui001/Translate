// 图 12.3：基于 DHP 的 CCA 安全加密方案（CHK 类）的解密应答实验
#set page(width: 14cm, height: 10.45cm, margin: 0pt)
#set text(font: "Times New Roman", size: 9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 1004.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")

#canvas({
  draw.rect(P(0, 0), P(1004, 749), fill: white, stroke: none)
  // 初始化
  t(90, 32)[初始化：]
  t(120, 62)[$alpha, beta arrow.l^"R" bb(Z)_q$]
  t(25, 92)[(1)]
  t(120, 92)[$gamma arrow.l alpha beta$]
  t(120, 122)[$u arrow.l g^alpha, v arrow.l g^beta, w arrow.l g^gamma$]
  t(120, 152)[$rho arrow.l H'(v, w)$]
  t(120, 182)[$sigma, tau arrow.l^"R" bb(Z)_q, h arrow.l g^sigma u^tau$, 令 $f := f_(sigma, tau)$ （同式 (12.13)）]
  t(120, 212)[$sigma_1, tau_1, sigma_2, tau_2 arrow.l^"R" bb(Z)_q, h_1 arrow.l g^(sigma_1) u^(tau_1), h_2 arrow.l g^(sigma_2) u^(tau_2)$, 令 $f' := f'_(sigma_1, tau_1, sigma_2, tau_2)$ （同式 (12.16)）]
  t(25, 242)[(2)]
  t(120, 242)[$z arrow.l h^beta$]
  t(25, 272)[(3)]
  t(120, 272)[$z' arrow.l (h_1 h_2^rho)^beta$]
  t(25, 302)[(4)]
  t(120, 302)[$k arrow.l H(v, z)$]
  t(120, 332)[$b arrow.l^"R" {0, 1}, c arrow.l bot$]
  t(120, 362)[将公钥 $(u, h, h_1, h_2)$ 发送给 $cal(A)$；]
  // 加密查询
  t(60, 392)[收到加密查询 $(m_0, m_1) in cal(M)^2$:]
  t(120, 422)[$c arrow.l^"R" E_s (k, m_b)$, 将 $(v, w, z', c)$ 发送给 $cal(A)$；]
  // 解密查询
  t(60, 452)[收到解密查询 $(hat(v), hat(w), hat(z)', hat(c)) in bb(G)^3 times cal(C)$, 的像元，其中 $(hat(v), hat(w), hat(z)', hat(c)) != (v, w, z', c)$:]
  t(120, 482)[若 $(hat(v), hat(w), hat(z)') = (v, w, z')$ 则]
  t(175, 512)[$hat(m) arrow.l D_s (k, hat(c))$]
  t(120, 542)[否则]
  t(175, 572)[$hat(rho) arrow.l H'(hat(v), hat(w))$]
  t(25, 602)[(5)]
  t(175, 602)[若 $hat(z)' != f'(hat(v), hat(w), hat(rho))$]
  t(230, 632)[则 $hat(m) arrow.l "reject"$]
  t(230, 662)[否则 $hat(z) arrow.l f(hat(v), hat(w)), hat(k) arrow.l H(hat(v), hat(z)), hat(m) arrow.l D_s (hat(k), hat(c))$]
  t(120, 692)[将 $hat(m)$ 发送给 $cal(A).$；]
})
