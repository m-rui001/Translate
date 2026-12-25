#import "../_vec_common.typ": *
// 维度灾难：训练/测试误分类率随 p 变化（青=test，红=train）
#fig(560, 480, 9.5 / 560, P => {
  gpanel(P, 80, 30, 460, 400, xg: (110, 170, 230, 290, 350, 410), yg: (50, 130, 210, 290, 370))
  let ps = (3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)
  let test = (0.285, 0.252, 0.228, 0.206, 0.185, 0.192, 0.208, 0.228, 0.248, 0.268, 0.287, 0.305, 0.32, 0.36, 0.387, 0.378, 0.36, 0.354)
  let train = (0.206, 0.158, 0.112, 0.075, 0.056, 0.044, 0.036, 0.028, 0.023, 0.018, 0.014, 0.011, 0.008, 0.006, 0.004, 0.003, 0.002, 0.001)
  let xx(p) = 80 + (p - 2.5) * 21
  let yy(v) = 370 - v * 820
  let p1 = ()
  let p2 = ()
  for (i, p) in ps.enumerate() {
    p1.push(P(xx(p), yy(test.at(i))))
    p2.push(P(xx(p), yy(train.at(i))))
  }
  draw.line(..p1, stroke: (paint: rgb("#1fb6c8"), thickness: 1.8pt))
  draw.line(..p2, stroke: (paint: rgb("#ef7a72"), thickness: 1.8pt))
  for (i, p) in ps.enumerate() {
    draw.circle(P(xx(p), yy(test.at(i))), radius: 4pt, fill: rgb("#1fb6c8"), stroke: none)
    draw.circle(P(xx(p), yy(train.at(i))), radius: 4pt, fill: rgb("#ef7a72"), stroke: none)
  }
  for (p, s) in ((5, [5]), (10, [10]), (15, [15]), (20, [20])) { t(P, xx(p), 425, s, size: 9pt, anchor: "center") }
  t(P, 270, 465, [p], size: 11pt, anchor: "center")
  t(P, 30, 215, [误分类率], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((370, [0.0]), (290, [0.1]), (210, [0.2]), (130, [0.3]), (50, [0.4])) { t(P, 70, y, s, size: 9pt, anchor: "end") }
  t(P, 490, 100, [变量], size: 10pt)
  draw.rect(P(480, 130), P(505, 155), fill: rgb("#ef7a72"), stroke: none)
  t(P, 514, 148, [train], size: 9pt)
  draw.rect(P(480, 170), P(505, 195), fill: rgb("#1fb6c8"), stroke: none)
  t(P, 514, 188, [测试], size: 9pt)
})
