// 图 J.1 RCM（Regulatory Compliance Mark）认证标志：圆角三角形内圆圈 + 对勾
#import "./_kit.typ": *
#fig(221, 159, 8.5, u => {
  let dk = rgb("#1a1a1a")
  // 圆角三角形（用三段粗线 + 圆角近似）
  let A = (110, 24)
  let B = (188, 124)
  let C = (32, 124)
  pl(u, (A, B), stroke: 6.5pt + dk)
  pl(u, (B, C), stroke: 6.5pt + dk)
  pl(u, (C, A), stroke: 6.5pt + dk)
  circ(u, 110, 92, 26, stroke: 7.0pt + dk)
  // 对勾（画成折线）
  let ck = ((95, 90), (106, 104), (130, 76))
  pl(u, ck, stroke: 7.5pt + dk)
  circ(u, 95, 90, 4, fill: white, stroke: none)
})
