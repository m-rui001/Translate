#import "../_vec_common.typ": *
// PCA 碎石图（三表数据，前 10 个维度）
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 85, 30, 610, 530, xg: (130, 185, 240, 295, 350, 405, 460, 515, 570, 610), yg: (55, 170, 285, 400, 520))
  let vals = (20.3, 16.4, 8.9, 7.2, 5.8, 5.0, 4.5, 3.9, 3.2, 2.9)
  let pts = ()
  for (i, v) in vals.enumerate() {
    let x = 112 + i * 50
    let top = 520 - v * 21.5
    draw.rect(P(x, 520), P(x + 34, top), fill: rgb("#3b7fb8"), stroke: none)
    pts.push((x + 17, top))
  }
  for i in range(10) { t(P, 130 + i * 50, 550, str(i + 1), size: 8pt, anchor: "center") }
  let cpts = ()
  for (x, y) in pts { cpts.push(P(x, y + 4)) }
  draw.line(..cpts, stroke: (paint: black, thickness: 1.3pt))
  for (x, y) in pts { draw.circle(P(x, y + 4), radius: 3.2pt, fill: black, stroke: none) }
  t(P, 350, 600, [维度], size: 10pt, anchor: "center")
  t(P, 30, 290, [解释方差百分比], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((520, [0]), (370, [5]), (220, [10]), (70, [15])) { t(P, 76, y, s, size: 8pt, anchor: "end") }
})
