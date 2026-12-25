#import "../_vec_common.typ": *
// HIV 数据的 PCA 碎石图：各维度解释方差百分比
#fig(640, 720, 10 / 640, P => {
  gpanel(P, 95, 30, 625, 600, xg: (130, 185, 240, 290, 345, 400, 455, 510, 565, 615), yg: (65, 185, 305, 425, 535))
  let vals = (20.4, 12.2, 8.5, 2.7, 2.3, 2.0, 1.9, 1.8, 1.5, 1.4)
  let cs = (rgb("#3b7fb8"), rgb("#3b7fb8"), rgb("#3b7fb8"), rgb("#5b9bd5"))
  for (i, v) in vals.enumerate() {
    let x = 110 + i * 55
    let h = v * 24.6
    let c = if i < 3 { rgb("#3b7fb8") } else { rgb("#5b9bd5") }
    draw.rect(P(x, 590), P(x + 36, 590 - h), fill: c, stroke: none)
  }
  for i in range(10) { t(P, 128 + i * 55, 618, str(i + 1), size: 8pt, anchor: "center") }
  t(P, 360, 675, [维度], size: 10pt, anchor: "center")
  t(P, 35, 330, [解释方差百分比], size: 10pt, anchor: "center", rot: -90deg)
  for (y, s) in ((590, [0]), (535, [5]), (425, [10]), (305, [15]), (185, [20])) {
    t(P, 86, y, s, size: 8pt, anchor: "end")
  }
})
