// 图 3.16 —— 带误差棒的基因平均表达量条形图（原图 600×600，ggplot 风格）
// 四根彩色柱（Fgf4 红、Gata4 黄绿、Gata6 青、Sox2 紫），黑色误差棒为均值标准误。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8.5 / W
#let genes = (
  ("Fgf4", rgb("#F8766D"), 6.0, 0.70),
  ("Gata4", rgb("#7CAF00"), 5.3, 0.45),
  ("Gata6", rgb("#00B0C4"), 4.7, 0.18),
  ("Sox2", rgb("#B07CE8"), 8.3, 0.75),
)

#fig(W, H, u, P => {
  let px0 = 58
  let px1 = 435
  let py0 = 20
  let py1 = 520
  let y(v) = 500 - v / 9.5 * 460
  let xc(i) = 110 + i * 80
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3)), yg: (y(0.0), y(2.5), y(5.0), y(7.5)))
  for (i, (lab, col, v, se)) in genes.enumerate() {
    let xx = xc(i)
    box(P, xx - 30, y(v), xx + 30, y(0), fill: col, paint: none)
    // 误差棒（黑色，带上下横帽）
    seg(P, xx, y(v), xx, y(v + se), paint: black, sw: 1.8pt)
    seg(P, xx - 15, y(v + se), xx + 15, y(v + se), paint: black, sw: 1.8pt)
    t(P, xx, py1 + 20, lab, size: 9pt, anchor: "center")
  }
  for (v, lab) in ((0.0, "0.0"), (2.5, "2.5"), (5.0, "5.0"), (7.5, "7.5")) {
    t(P, px0 - 8, y(v), lab, size: 9pt, anchor: "end")
  }
  t(P, 245, 580, "基因", size: 11pt, anchor: "center")
  t(P, 22, 270, "值", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 462
  let ly = 230
  t(P, lx + 20, ly - 25, "基因", size: 10.5pt, anchor: "center")
  for (i, (lab, col, v, se)) in genes.enumerate() {
    let yy = ly + i * 36
    box(P, lx, yy, lx + 38, yy + 26, fill: col, paint: none)
    t(P, lx + 48, yy + 17, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
