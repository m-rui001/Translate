#import "../_vec_common.typ": *
// 蒙特卡洛/交叉验证误分类率随 p 变化（test 青、train 红）
#fig(640, 720, 10 / 640, P => {
  gpanel(P, 80, 30, 520, 580, xg: (120, 200, 280, 360, 440, 500), yg: (60, 185, 310, 435, 560))
  let ps = (2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22)
  let test = (0.31, 0.26, 0.40, 0.50, 0.42, 0.40, 0.46, 0.31, 0.45, 0.54, 0.65, 0.42, 0.50)
  let train = (0.255, 0.20, 0.165, 0.17, 0.155, 0.13, 0.065, 0.012, 0.004, 0.005, 0.002, 0.008, 0.02)
  let ps2 = (1, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24)
  let xx(p) = 80 + p * 17.5
  let yy(v) = 560 - v * 760
  let p1 = ()
  let p2 = ()
  for (i, p) in ps2.enumerate() {
    p1.push(P(xx(p), yy(test.at(i))))
    p2.push(P(xx(p), yy(train.at(i))))
  }
  draw.line(..p1, stroke: (paint: rgb("#1fb6c8"), thickness: 1.8pt))
  draw.line(..p2, stroke: (paint: rgb("#ef7a72"), thickness: 1.8pt))
  for (i, p) in ps2.enumerate() {
    draw.circle(P(xx(p), yy(test.at(i))), radius: 4pt, fill: rgb("#1fb6c8"), stroke: none)
    draw.circle(P(xx(p), yy(train.at(i))), radius: 4pt, fill: rgb("#ef7a72"), stroke: none)
  }
  for (p, s) in ((5, [5]), (10, [10]), (15, [15]), (20, [20])) { t(P, xx(p), 605, s, size: 9pt, anchor: "center") }
  t(P, 300, 660, [p], size: 11pt, anchor: "center")
  t(P, 28, 305, [误分类率], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((560, [0.0]), (435, [0.2]), (310, [0.4]), (185, [0.6])) { t(P, 70, y, s, size: 9pt, anchor: "end") }
  t(P, 550, 250, [变量], size: 10pt)
  draw.rect(P(540, 280), P(566, 305), fill: rgb("#ef7a72"), stroke: none)
  t(P, 576, 298, [train], size: 9pt)
  draw.rect(P(540, 320), P(566, 345), fill: rgb("#1fb6c8"), stroke: none)
  t(P, 576, 338, [测试], size: 9pt)
})
