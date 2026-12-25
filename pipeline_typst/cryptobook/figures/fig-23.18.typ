// 图 23.18：带承诺/校验的三方 OT 类协议（P_h、P_S、P_R 的消息流）
#set page(width: 16cm, height: 16 * 420 / 1043 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1043.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")
#let oarr(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 0.9pt))
  let dir = if x2 > x1 { 1 } else { -1 }
  draw.line(P(x2 - dir * 10, y - 5), P(x2, y), P(x2 - dir * 10, y + 5), stroke: (paint: black, thickness: 0.9pt))
}
#let under(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 0.8pt))

#canvas({
  draw.rect(P(0, 0), P(1043, 420), fill: white, stroke: none)
  // 标题与下划线
  t(19, 33)[$P_"h"$]
  under(19, 80, 45)
  t(406, 33)[$P_"S" :$ 输入 $(m_0, m_1) in cal(M) times cal(M)$]
  under(406, 721, 45)
  t(815, 33)[$P_"R" :$ 输入 $sigma in {0, 1}$]
  under(815, 1023, 45)

  // P_h 侧计算
  t(18, 76)[$p_0, p_1 arrow.l^"R" cal(M)$]
  t(18, 105)[$r_0, r_1 arrow.l^"R" cal(R)$]
  t(18, 135)[$beta arrow.l^"R" {0, 1}$]
  t(18, 165)[$c_(beta xor 1) arrow.l H(p_(beta xor 1), r_(beta xor 1))$]

  // P_R 侧计算与输出
  t(807, 165)[$tau arrow.l sigma xor beta$]
  t(807, 195)[$c_beta arrow.l H(p_beta, r_beta)$]
  t(807, 367)[输出 $e_sigma xor p_beta$]

  // P_S 侧校验与加密
  t(407, 241)[校验 $c_0 = H(p_0, r_0)$]
  t(407, 270)[校验 $c_1 = H(p_1, r_1)$]
  t(407, 302)[$e_0 arrow.l m_0 xor p_tau$]
  t(407, 331)[$e_1 arrow.l m_1 xor p_(tau xor 1)$]

  // 消息箭头
  oarr(262, 790, 168)
  draw.content(P(563, 149), text(size: 11pt)[$(beta, p_beta, r_beta, c_(beta xor 1))$], anchor: "center")
  oarr(248, 383, 241)
  draw.content(P(315, 222), text(size: 11pt)[$(p_0, r_0, p_1, r_1)$], anchor: "center")
  oarr(787, 663, 241)
  draw.content(P(725, 222), text(size: 11pt)[$(tau, c_0, c_1)$], anchor: "center")
  oarr(647, 787, 365)
  draw.content(P(717, 346), text(size: 11pt)[$(e_0, e_1)$], anchor: "center")
})
