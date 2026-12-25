#import "../_vec_common.typ": *
// 死记硬背（过拟合）曲线：误分类率随 p 先降到 0 再略回升（黑线黑点）
#fig(480, 480, 9.5 / 480, P => {
  gpanel(P, 75, 25, 465, 410, xg: (110, 190, 270, 350, 440), yg: (55, 130, 205, 280, 355, 400))
  let ps = (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22)
  let vs = (0.335, 0.33, 0.30, 0.28, 0.26, 0.235, 0.215, 0.20, 0.18, 0.165, 0.145, 0.12, 0.10, 0.08, 0.06,
    0.045, 0.028, 0.015, 0.010, 0.008, 0.016, 0.020)
  let xx(p) = 85 + p * 17
  let yy(v) = 400 - v * 1000
  let pts = ()
  for (i, p) in ps.enumerate() {
    pts.push(P(xx(p), yy(vs.at(i))))
    draw.circle(P(xx(p), yy(vs.at(i))), radius: 4pt, fill: black, stroke: none)
  }
  draw.line(..pts, stroke: (paint: black, thickness: 1.8pt))
  for (p, s) in ((5, [5]), (10, [10]), (15, [15]), (20, [20])) { t(P, xx(p), 440, s, size: 9pt, anchor: "center") }
  t(P, 270, 465, [p], size: 11pt, anchor: "center")
  t(P, 25, 220, [误分类率], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((400, [0.0]), (320, [0.1]), (240, [0.2]), (160, [0.3])) { t(P, 66, y, s, size: 9pt, anchor: "end") }
})
