#import "../_vec_common.typ": *
// 成对相关函数估计 g(r) 与泊松理论值 g_pois(r)=1（r 到 700）
#fig(640, 720, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 720), fill: white, stroke: none)
  draw.rect(P(110, 110), P(560, 600), fill: white, stroke: (paint: black, thickness: 1.3pt))
  t(P, 335, 55, [pcfIn], size: 15pt, anchor: "center")
  // g(r)：r 很小处尖峰 5，迅速衰减后在 1.5–2.8 间振荡
  let pts = ()
  for k in range(140) {
    let r = k * 5
    let x = 110 + 450 * r / 700
    let g = 1.4 + 3.6 * calc.exp(-r / 22) + 0.55 * calc.exp(-r / 120) + 0.35 * calc.sin(r * 0.19) + 0.25 * calc.sin(r * 0.5)
    let y = 600 - (g - 0.5) * 100
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#222222"), thickness: 1.4pt))
  // 理论线 g_pois=1
  draw.line(P(110, 550), P(560, 550), stroke: (paint: rgb("#e06666"), thickness: 1.4pt))
  // 刻度
  for (x, s) in ((110, [0]), (175, [100]), (240, [200]), (305, [300]), (370, [400])) { t(P, x, 625, s, size: 9pt, anchor: "center") }
  for (x, s) in ((435, [500]), (495, [600]), (555, [700])) { t(P, x, 625, s, size: 9pt, anchor: "center") }
  for (y, s) in ((600, [0]), (550, [1]), (500, [2]), (450, [3]), (400, [4]), (350, [5])) { t(P, 100, y, s, size: 9pt, anchor: "end") }
  t(P, 335, 680, [r], size: 11pt, anchor: "center")
  t(P, 40, 350, [g(r)], size: 11pt, anchor: "center", rot: -90deg)
  // 图例
  draw.rect(P(300, 120), P(550, 190), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.line(P(315, 145), P(350, 145), stroke: (paint: rgb("#222222"), thickness: 1.4pt))
  t(P, 360, 150, [$g(r)$], size: 10pt)
  draw.line(P(315, 172), P(350, 172), stroke: (paint: rgb("#e06666"), thickness: 1.4pt))
  t(P, 360, 177, [$g_("pois")(r)$], size: 10pt)
})
