#import "../_vec_common.typ": *
// 抽样效应下的成对相关函数：g(r) 随 r 增大整体上翘
#fig(800, 800, 10.5 / 800, P => {
  draw.rect(P(0, 0), P(800, 800), fill: white, stroke: none)
  draw.rect(P(150, 120), P(690, 650), fill: white, stroke: (paint: black, thickness: 1.4pt))
  t(P, 420, 55, [pcfIn2], size: 17pt, anchor: "center")
  let pts = ()
  for k in range(50) {
    let r = k / 5
    let g = if r < 0.6 { 1.0 - 1.3 * r } else { 0.2 + 0.65 * r + 0.25 * calc.sin(r * 2.2) + 0.12 * calc.sin(r * 5.1) + 0.05 * calc.exp((r - 8) * 0.8) }
    let x = 150 + 540 * r / 10
    let y = 650 - (g * 100)
    pts.push(P(x, calc.max(140, calc.min(640, y))))
  }
  draw.line(..pts, stroke: (paint: rgb("#222222"), thickness: 1.6pt))
  draw.line(P(150, 550), P(690, 550), stroke: (paint: rgb("#e06666"), thickness: 1.5pt))
  for (x, s) in ((150, [0]), (258, [2]), (366, [4]), (474, [6]), (582, [8]), (690, [10])) { t(P, x, 685, s, size: 11pt, anchor: "center") }
  for (y, s) in ((650, [0]), (550, [2]), (450, [4]), (350, [6])) { t(P, 138, y, s, size: 11pt, anchor: "end", rot: -90deg) }
  t(P, 420, 745, [r], size: 13pt, anchor: "center")
  t(P, 45, 385, [g(r)], size: 13pt, anchor: "center", rot: -90deg)
  draw.rect(P(170, 140), P(400, 220), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(190, 170), P(230, 170), stroke: (paint: rgb("#222222"), thickness: 1.6pt))
  t(P, 240, 176, [$g(r)$], size: 12pt)
  draw.line(P(190, 198), P(230, 198), stroke: (paint: rgb("#e06666"), thickness: 1.5pt))
  t(P, 240, 204, [$g_("pois")(r)$], size: 12pt)
})
