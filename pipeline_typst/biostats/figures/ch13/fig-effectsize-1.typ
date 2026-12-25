#import "../_vec_common.typ": *
// 效应量示意：disease 与 healthy 两组的 biomarker 水平差异（红箭头）
#fig(320, 480, 7 / 320, P => {
  gpanel(P, 55, 20, 300, 400, xg: (105, 180, 260), yg: (55, 150, 240, 330))
  let blue = rgb("#1a2ae0")
  // disease 组（高）
  for (dx, yy) in ((0, 75), (10, 65), (-8, 82), (4, 95), (12, 88), (-5, 102), (8, 110), (0, 120)) {
    draw.circle(P(100 + dx, yy), radius: 4pt, fill: black, stroke: none)
  }
  draw.rect(P(80, 70), P(146, 120), fill: none, stroke: (paint: blue, thickness: 1.6pt))
  draw.line(P(80, 95), P(146, 95), stroke: (paint: blue, thickness: 2.2pt))
  // healthy 组（低）
  for (dx, yy) in ((0, 280), (8, 292), (-6, 300), (6, 310), (0, 325), (10, 335), (-4, 345), (4, 360)) {
    draw.circle(P(225 + dx, yy), radius: 4pt, fill: black, stroke: none)
  }
  draw.rect(P(205, 285), P(271, 345), fill: none, stroke: (paint: blue, thickness: 1.6pt))
  draw.line(P(205, 315), P(271, 315), stroke: (paint: blue, thickness: 2.2pt))
  // 红色双向箭头
  draw.line(P(160, 105), P(160, 300), stroke: (paint: rgb("#e01b1b"), thickness: 7pt))
  draw.line(P(160, 105), P(145, 130), P(175, 130), closed: true, fill: rgb("#e01b1b"), stroke: none)
  draw.line(P(160, 300), P(145, 275), P(175, 275), closed: true, fill: rgb("#e01b1b"), stroke: none)
  // 轴
  for (cx, s) in ((105, [疾病]), (225, [健康])) {
    draw.content(P(cx, 430), anchor: "center", text(size: 8pt, rotate(30deg, reflow: true, s)))
  }
  t(P, 160, 455, [状态], size: 9pt, anchor: "center")
  for (y, s) in ((330, [1.4]), (240, [1.6]), (150, [1.8]), (65, [2.0])) { t(P, 48, y, s, size: 8pt, anchor: "end") }
  t(P, 20, 200, [生物标志物水平], size: 9pt, anchor: "center", rot: -90deg)
})
