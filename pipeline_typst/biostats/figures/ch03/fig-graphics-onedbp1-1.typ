// 图 3.15 —— 四个探针基因的平均表达量条形图（原图 480×600，ggplot 风格）
// 深灰色柱（#4D4D4D），y 轴 value 0–8；无误差棒。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 600
#let u = 8 / W

#let vals = (("Fgf4", 6.0), ("Gata4", 5.3), ("Gata6", 4.7), ("Sox2", 8.3))

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 430
  let py0 = 20
  let py1 = 520
  let y(v) = 500 - v / 9.0 * 460
  let xc(i) = 100 + i * 80
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3)), yg: (y(0), y(2), y(4), y(6), y(8)))
  for (i, (lab, v)) in vals.enumerate() {
    box(P, xc(i) - 30, y(v), xc(i) + 30, y(0), fill: rgb("#4D4D4D"), paint: none)
    t(P, xc(i), py1 + 20, lab, size: 9pt, anchor: "center")
  }
  for (v, lab) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) {
    t(P, px0 - 8, y(v), lab, size: 9pt, anchor: "end")
  }
  t(P, 240, 575, "基因", size: 11pt, anchor: "center")
  t(P, 22, 270, "值", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
