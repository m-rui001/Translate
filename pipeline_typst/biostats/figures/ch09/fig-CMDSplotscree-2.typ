#import "../_vec_common.typ": *
// CMDS 第二层碎石图：特征值 eig 对维度 k
#fig(400, 480, 8.5 / 400, P => {
  gpanel(P, 62, 30, 385, 415, xg: (110, 185, 260, 335), yg: (65, 150, 235, 320, 400))
  let heights = (380, 265, 35, 22)
  let xs = (92, 167, 242, 317)
  for (i, h) in heights.enumerate() {
    let x = xs.at(i)
    draw.rect(P(x, 400), P(x + 42, 400 - h), fill: rgb("#f2d21a"), stroke: (paint: rgb("#1f6fb2"), thickness: 1.2pt))
  }
  for (i, s) in ([1], [2], [3], [4]).enumerate() {
    t(P, xs.at(i) + 21, 435, s, size: 9pt, anchor: "center")
  }
  t(P, 223, 465, [k], size: 10pt, anchor: "center")
  t(P, 22, 225, [eig], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((400, [0e+00]), (193, [5e+05]), (65, [1e+06])) {
    t(P, 55, y, s, size: 8pt, anchor: "end")
  }
})
