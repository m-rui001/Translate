#import "../_vec_common.typ": *
// 头发颜色数据的对应分析：Dim1 vs Dim2，点和文字按类别着色
#fig(640, 480, 10.5 / 640, P => {
  // 浅色网格面板
  for x in (120, 250, 400, 550) { draw.line(P(x, 40), P(x, 420), stroke: (paint: rgb("#e6e6e6"), thickness: 0.6pt)) }
  for y in (60, 150, 250, 340, 410) { draw.line(P(50, y), P(610, y), stroke: (paint: rgb("#e6e6e6"), thickness: 0.6pt)) }
  draw.line(P(50, 40), P(610, 40), stroke: (paint: rgb("#444444"), thickness: 0.9pt))
  draw.line(P(50, 40), P(50, 420), stroke: (paint: rgb("#444444"), thickness: 0.9pt))
  draw.line(P(330, 40), P(330, 420), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(50, 145), P(610, 145), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  // 点与标签
  let purple = rgb("#8a2be2")
  let brown = rgb("#8b2e2e")
  let pt(x, y, s, lx, ly, c) = {
    draw.circle(P(x, y), radius: 2.6pt, fill: c, stroke: none)
    t(P, lx, ly, s, size: 11pt, fill: c, anchor: "start")
  }
  pt(430, 195, [Black], 432, 170, purple)
  draw.line(P(500, 90), P(497, 100), stroke: (paint: brown, thickness: 1.2pt))
  draw.line(P(488, 92), P(506, 92), stroke: (paint: brown, thickness: 1.2pt))
  draw.line(P(488, 92), P(497, 102), stroke: (paint: brown, thickness: 1.2pt))
  draw.line(P(506, 92), P(497, 102), stroke: (paint: brown, thickness: 1.2pt))
  t(P, 520, 100, [Brown], size: 11pt, fill: brown)
  pt(95, 120, [Blond], 75, 95, purple)
  t(P, 90, 140, [Blue], size: 11pt, fill: rgb("#b03a2e"))
  t(P, 88, 130, [▲], size: 9pt, fill: rgb("#8b2e2e"))
  pt(435, 275, [Brown], 405, 250, purple)
  t(P, 505, 295, [Hazel], size: 11pt, fill: rgb("#8b2e2e"))
  t(P, 400, 320, [Green], size: 11pt, fill: rgb("#8b2e2e"))
  draw.line(P(380, 310), P(392, 322), stroke: (paint: brown, thickness: 1.2pt))
  draw.line(P(380, 322), P(392, 310), stroke: (paint: brown, thickness: 1.2pt))
  // 轴与刻度
  t(P, 260, 455, [Dim1 (88.8%)], size: 9pt, anchor: "center")
  t(P, 20, 240, [Dim2 (9.6%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((200, [-0.5]), (360, [0.0]), (520, [0.5])) {
    t(P, x, 435, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((70, [0.50]), (150, [0.25]), (250, [0.00]), (340, [-0.25]), (415, [-0.50])) {
    t(P, 42, y, s, size: 8pt, anchor: "end")
  }
})
