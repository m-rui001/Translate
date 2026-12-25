// =====================================================================
// 图 9.2 —— 两辆自行车与下方明渠收缩段（A_J、A_o 与流向）
// 原图：figures/fig9.2.png（799×405）
// 左右各一辆自行车与带阀门的管道；中部竖井，虚线弯曲流线向下流入面积 A_J 的
// 收缩喉部，下方 A_o 为出口面积。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 799
#let H = 405
#let k = kit(W, H, wcm: 13.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let sk = st(ink, 2.6pt)

/// 自行车（mirror: false 车把在右；true 车把在左）
#let bike(x0, mir: false) = {
  let X(x) = if mir { x0 - x } else { x0 + x }
  // 两轮
  draw.circle(P(X(0), 86), radius: 46 * u, stroke: st(ink, 2.6pt))
  draw.circle(P(X(168), 86), radius: 46 * u, stroke: st(ink, 2.6pt))
  // 车架
  draw.line(P(X(0), 86), P(X(60), 86), stroke: sk)
  draw.line(P(X(60), 86), P(X(42), 12), stroke: sk)
  draw.line(P(X(42), 12), P(X(130), 26), stroke: sk)
  draw.line(P(X(60), 86), P(X(130), 26), stroke: sk)
  draw.line(P(X(0), 86), P(X(42), 12), stroke: sk)
  draw.line(P(X(130), 26), P(X(168), 86), stroke: sk)
  draw.line(P(X(130), 26), P(X(120), 55), stroke: sk)
  // 车座与车把
  draw.line(P(X(35), 12), P(X(60), 12), stroke: st(ink, 4.5pt))
  draw.line(P(X(130), 26), P(X(140), 2), stroke: sk)
  draw.line(P(X(140), 2), P(X(155), 2), stroke: st(ink, 4.5pt))
  draw.line(P(X(0), 150), P(X(168), 150), stroke: st(ink, 2.6pt, dash: (2pt, 4pt)))
  draw.line(P(X(168), 150), P(X(280), 150), stroke: st(ink, 2.6pt, dash: (2pt, 4pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 自行车
  bike(50, mir: false)
  bike(520, mir: true)

  // 左侧管道与阀门
  draw.line(P(0, 215), P(322, 215), stroke: st(ink, 8.0pt))
  draw.line(P(50, 188), P(150, 188), stroke: st(ink, 8.0pt))
  draw.line(P(130, 170), P(130, 204), stroke: st(ink, 8.0pt))
  draw.line(P(188, 172), P(205, 172), stroke: st(ink, 5.0pt))
  draw.line(P(205, 172), P(205, 204), stroke: st(ink, 5.0pt))
  draw.line(P(188, 204), P(205, 204), stroke: st(ink, 5.0pt))
  // 左侧流线（虚线弯曲向下）
  draw.line(..range(13).map(i => {
    let t = i / 12
    P(295 + 48 * t * t, 195 + 95 * t)
  }), stroke: st(ink, 2.4pt, dash: (5pt, 4pt)))
  draw.line(P(345, 278), P(345, 296), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.3, fill: ink))
  draw.line(P(337, 262), P(342, 330), stroke: st(ink, 2.0pt, dash: (4pt, 3pt)))

  // 右侧管道与阀门
  draw.line(P(468, 212), P(799, 212), stroke: st(ink, 8.0pt))
  draw.line(P(648, 188), P(750, 188), stroke: st(ink, 8.0pt))
  draw.line(P(675, 170), P(675, 204), stroke: st(ink, 8.0pt))
  draw.line(P(598, 172), P(615, 172), stroke: st(ink, 5.0pt))
  draw.line(P(598, 172), P(598, 204), stroke: st(ink, 5.0pt))
  draw.line(P(598, 204), P(615, 204), stroke: st(ink, 5.0pt))
  // 右侧流线
  draw.line(..range(13).map(i => {
    let t = i / 12
    P(490 - 48 * t * t, 192 + 98 * t)
  }), stroke: st(ink, 2.4pt, dash: (5pt, 4pt)))
  draw.line(P(440, 278), P(440, 296), stroke: st(ink, 2.6pt),
    mark: (end: "triangle", scale: 1.3, fill: ink))
  draw.line(P(462, 262), P(456, 330), stroke: st(ink, 2.0pt, dash: (4pt, 3pt)))

  // 喉部尺寸 A_J
  draw.line(P(345, 318), P(450, 318), stroke: st(ink, 2.8pt))
  draw.line(P(335, 330), P(352, 305), stroke: st(ink, 3.4pt))
  draw.line(P(442, 330), P(458, 305), stroke: st(ink, 3.4pt))
  txt(410, 280, [$A#sub[J]$], size: 20pt)
  // 出口尺寸 A_o
  draw.line(P(328, 360), P(482, 360), stroke: st(ink, 2.8pt))
  draw.line(P(320, 385), P(350, 333), stroke: st(ink, 3.4pt))
  draw.line(P(476, 385), P(446, 333), stroke: st(ink, 3.4pt))
  txt(428, 385, [$A#sub[o]$], size: 20pt)
})
