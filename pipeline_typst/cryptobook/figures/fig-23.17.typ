// 图 23.17：Otway–Rees 类密钥交换/认证协议的参与者与消息流（P_S 与 P_R）
#set page(width: 15cm, height: 15 * 293 / 904 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let u = W / 904.0
#let P(x, y) = (x * u, -y * u)
#let t(x, y, body) = draw.content(P(x, y), body, anchor: "west")
// 开口箭头
#let oarr(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 0.9pt))
  let dir = if x2 > x1 { 1 } else { -1 }
  draw.line(P(x2 - dir * 10, y - 5), P(x2, y), P(x2 - dir * 10, y + 5), stroke: (paint: black, thickness: 0.9pt))
}
#let under(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 0.8pt))

#canvas({
  draw.rect(P(0, 0), P(904, 293), fill: white, stroke: none)
  // 标题与下划线
  t(18, 36)[$P_"S" :$ 输入 $(m_0, m_1) in bb(G) times bb(G)$]
  under(18, 313, 52)
  t(646, 36)[$P_"R" :$ 输入 $sigma in {0, 1}$]
  under(646, 855, 52)
  // P_S 侧计算
  t(18, 96)[$d arrow.l^"R" bb(G)$]
  t(18, 156)[$beta arrow.l^"R" bb(Z)_q, v arrow.l g^beta$]
  t(18, 209)[$c_0 arrow.l u_0^beta m_0, c_1 arrow.l u_1^beta m_1$]
  // P_R 侧计算
  t(646, 96)[$alpha arrow.l^"R" bb(Z)_q$]
  t(646, 123)[$u_sigma arrow.l g^alpha, u_(1 - sigma) arrow.l d \/ g^alpha$]
  t(646, 248)[输出 $c_sigma \/ v^alpha$]
  // 三条消息箭头
  oarr(393, 620, 96)
  draw.content(P(506, 77), text(size: 11pt)[$d$], anchor: "center")
  oarr(620, 393, 171)
  draw.content(P(506, 153), text(size: 11pt)[$(u_0, u_1)$], anchor: "center")
  oarr(393, 620, 249)
  draw.content(P(506, 233), text(size: 11pt)[$(v, c_0, c_1)$], anchor: "center")
})
