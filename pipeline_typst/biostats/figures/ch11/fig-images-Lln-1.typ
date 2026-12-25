#import "../_vec_common.typ": *
// 非齐次 L 函数的三种估计对比：边界校正核估计、边界校正、泊松
#fig(640, 944, 9.5 / 640, P => {
  draw.rect(P(0, 0), P(640, 944), fill: white, stroke: none)
  draw.rect(P(180, 140), P(530, 700), fill: white, stroke: (paint: black, thickness: 1.3pt))
  t(P, 340, 60, [Lln], size: 15pt, anchor: "center")
  // 三条曲线：蓝（最上）、红（稍下）、绿（最下），均大致线性上升
  draw.line(P(200, 680), P(510, 200), stroke: (paint: rgb("#3a6fc4"), thickness: 1.8pt))
  draw.line(P(200, 680), P(510, 225), stroke: (paint: rgb("#d95f5f"), thickness: 1.5pt))
  draw.line(P(200, 680), P(510, 360), stroke: (paint: rgb("#3aa05a"), thickness: 1.5pt))
  // 坐标轴刻度
  for (x, s) in ((200, [0]), (270, [100]), (340, [300])) { t(P, x, 724, s, size: 10pt, anchor: "center") }
  for (x, s) in ((410, [500]), (500, [700])) { t(P, x, 724, s, size: 10pt, anchor: "center") }
  for (y, s) in ((680, [0]), (560, [200]), (450, [400]), (330, [600]), (215, [800]), (150, [1000])) { t(P, 168, y, s, size: 9pt, anchor: "end", rot: -90deg) }
  t(P, 355, 780, [r], size: 11pt, anchor: "center")
  t(P, 70, 420, [$L_("inhom")(r)$], size: 11pt, anchor: "center", rot: -90deg)
  // 图例
  draw.rect(P(195, 170), P(390, 330), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.line(P(210, 195), P(250, 195), stroke: (paint: rgb("#d95f5f"), thickness: 1.5pt))
  t(P, 258, 200, text(size: 10pt, $hat(L)_("inhom")^("bordm")(r)$))
  draw.line(P(210, 235), P(250, 235), stroke: (paint: rgb("#3a6fc4"), thickness: 1.8pt))
  t(P, 258, 240, text(size: 10pt, $hat(L)_("inhom")^("bord")(r)$))
  draw.line(P(210, 280), P(250, 280), stroke: (paint: rgb("#3aa05a"), thickness: 1.5pt))
  t(P, 258, 285, text(size: 10pt, $hat(L)_("pois")(r)$))
})
