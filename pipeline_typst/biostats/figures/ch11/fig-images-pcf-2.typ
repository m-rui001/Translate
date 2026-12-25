#import "../_vec_common.typ": *
// 成对相关函数（短距离视图）：r 到 10，g(r) 先降后升到 5
#fig(800, 800, 10.5 / 800, P => {
  draw.rect(P(0, 0), P(800, 800), fill: white, stroke: none)
  draw.rect(P(140, 120), P(700, 660), fill: white, stroke: (paint: black, thickness: 1.4pt))
  t(P, 420, 60, [pcfIn], size: 17pt, anchor: "center")
  // g(r) 折线：从 (0,1) 降到 (1.5,0.3) 再线性升到 (9.5,5)
  let pts = ((0, 1.0), (0.5, 0.85), (1.5, 0.3), (2.5, 1.1), (4.0, 3.2), (5.4, 5.0), (7.0, 4.7), (8.2, 4.5), (9.5, 5.15))
  let pp = pts.map(((x, y)) => P(140 + 560 * x / 10, 660 - (y - 0.0) * 100))
  draw.line(..pp, stroke: (paint: rgb("#222222"), thickness: 1.8pt))
  // 理论线 g_pois=1
  draw.line(P(140, 560), P(700, 560), stroke: (paint: rgb("#e06666"), thickness: 1.6pt))
  for (x, s) in ((140, [0]), (252, [2]), (364, [4]), (476, [6]), (588, [8]), (700, [10])) { t(P, x, 695, s, size: 11pt, anchor: "center") }
  for (y, s) in ((660, [0]), (560, [1]), (460, [2]), (360, [3]), (260, [4]), (160, [5])) { t(P, 125, y, s, size: 11pt, anchor: "end", rot: -90deg) }
  t(P, 420, 755, [r], size: 13pt, anchor: "center")
  t(P, 50, 390, [g(r)], size: 13pt, anchor: "center", rot: -90deg)
  // 图例
  draw.rect(P(170, 140), P(400, 220), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(190, 170), P(230, 170), stroke: (paint: rgb("#222222"), thickness: 1.8pt))
  t(P, 240, 176, [$g(r)$], size: 12pt)
  draw.line(P(190, 198), P(230, 198), stroke: (paint: rgb("#e06666"), thickness: 1.6pt))
  t(P, 240, 204, [$g_("pois")(r)$], size: 12pt)
})
