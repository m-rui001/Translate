#import "../_vec_common.typ": *
// PCA 碎石图（前 10 个维度）：柱高为解释方差百分比，折线为累计
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 85, 30, 610, 530, xg: (130, 185, 240, 295, 350, 405, 460, 515, 570, 610), yg: (65, 185, 305, 425, 520))
  let vals = (22.0, 16.2, 9.1, 7.9, 5.9, 5.0, 4.6, 3.3, 3.1, 2.8)
  let pts = ()
  for (i, v) in vals.enumerate() {
    let x = 112 + i * 50
    let top = 520 - v * 20.2
    draw.rect(P(x, 520), P(x + 34, top), fill: rgb("#3b7fb8"), stroke: none)
    pts.push((x + 17, top))
  }
  for i in range(10) { t(P, 130 + i * 50, 550, str(i + 1), size: 8pt, anchor: "center") }
  // 黑折线与圆点
  let cum = 0
  let cpts = ()
  for (i, (x, y)) in pts.enumerate() {
    let yy = 520 - (520 - y) * 0.98
    cpts.push(P(x, yy - 4))
  }
  draw.line(..cpts, stroke: (paint: black, thickness: 1.3pt))
  for (x, y) in pts { draw.circle(P(x, 520 - (520 - y) * 0.98 - 4), radius: 3.2pt, fill: black, stroke: none) }
  t(P, 350, 600, [维度], size: 10pt, anchor: "center")
  t(P, 30, 290, [解释方差百分比], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((520, [0]), (390, [5]), (260, [10]), (130, [15])) { t(P, 76, y, s, size: 8pt, anchor: "end") }
})
