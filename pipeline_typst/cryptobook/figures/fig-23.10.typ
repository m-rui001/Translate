// 图 23.10：MPC 的两种世界观：(a) 真实世界（协议 π、敌手 A、挑战者 C）；(b) 理想世界（函数 F、模拟器 S）
#set page(width: 12cm, height: 12 * 363 / 642 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let u = W / 642.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label, fs: 13pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
}
#let line(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.1pt))

#canvas({
  draw.rect(P(0, 0), P(642, 363), fill: white, stroke: none)
  // ============ (a) 真实世界 ============
  box(29, 18, 282, 91, $Z$, fs: 14pt)
  line(87, 91, 87, 100)
  line(245, 91, 245, 159)
  // 云朵（π）：先画黑色圆并集，再覆盖白色内圆，得到云形轮廓
  let clouds = ((52, 126, 27), (105, 126, 26), (38, 158, 25), (125, 160, 22), (58, 197, 24), (100, 197, 25), (80, 160, 30))
  for (cx, cy, r) in clouds {
    draw.circle(P(cx, cy), radius: (r + 2) * u, fill: black, stroke: none)
  }
  for (cx, cy, r) in clouds {
    draw.circle(P(cx, cy), radius: (r - 1.5) * u, fill: white, stroke: none)
  }
  draw.content(P(82, 160), text(size: 15pt)[$pi$], anchor: "center")
  // 连接线
  line(135, 179, 207, 179)   // π → A
  line(85, 225, 85, 251)     // π → C
  line(124, 271, 207, 271)   // C → A
  box(206, 159, 282, 292, $cal(A)$, fs: 14pt)
  box(49, 251, 124, 292, $cal(C)$, fs: 13pt)
  draw.content(P(156, 328), text(size: 10.5pt)[(a) 真实世界], anchor: "center")

  // ============ (b) 理想世界 ============
  box(369, 18, 622, 91, $Z$, fs: 14pt)
  line(414, 91, 414, 159)
  line(585, 91, 585, 159)
  box(376, 159, 452, 231, $cal(F)$, fs: 13pt)
  box(546, 159, 622, 231, $cal(S)$, fs: 13pt)
  line(452, 194, 546, 194)
  draw.content(P(496, 328), text(size: 10.5pt)[(b) 理想世界], anchor: "center")
})
