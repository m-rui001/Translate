// 图 3.17 —— 四个基因表达值的箱线图（原图 600×600，ggplot 风格）
// 箱体按基因着色（Fgf4 红、Gata4 黄绿、Gata6 青、Sox2 紫），离群点为黑色实心圆点。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8.5 / W
#let genes = (
  ("Fgf4", rgb("#F8766D"), 1.8, 3.1, 4.0, 9.5, 12.4, ()),
  ("Gata4", rgb("#7CAF00"), 3.6, 4.2, 4.4, 5.5, 7.5, (8.2, 8.6, 9.8, 10.0, 10.4)),
  ("Gata6", rgb("#00B0C4"), 3.7, 4.1, 4.4, 4.8, 5.6, (5.9, 6.2, 6.6, 7.2, 7.5, 8.8)),
  ("Sox2", rgb("#B07CE8"), 1.7, 6.0, 9.8, 10.8, 12.4, ()),
)

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 435
  let py0 = 20
  let py1 = 520
  let y(v) = 500 - (v - 1.5) / 11.5 * 460
  let xc(i) = 110 + i * 80
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3)), yg: (y(2.5), y(5.0), y(7.5), y(10.0), y(12.5)))
  for (i, (lab, col, w0, q1, med, q3, w1, outs)) in genes.enumerate() {
    let xx = xc(i)
    // 须（黑色竖线 + 端帽）
    seg(P, xx, y(q3), xx, y(w1), paint: black, sw: 1.3pt)
    seg(P, xx - 17, y(w1), xx + 17, y(w1), paint: black, sw: 1.3pt)
    seg(P, xx, y(q1), xx, y(w0), paint: black, sw: 1.3pt)
    seg(P, xx - 17, y(w0), xx + 17, y(w0), paint: black, sw: 1.3pt)
    // 箱体
    box(P, xx - 28, y(q3), xx + 28, y(q1), fill: col, paint: black, sw: 1.6pt)
    seg(P, xx - 28, y(med), xx + 28, y(med), paint: black, sw: 3pt)
    // 离群点
    for o in outs {
      cr(P, xx, y(o), 4.2 * u, fill: black)
    }
    t(P, xx, py1 + 20, lab, size: 9pt, anchor: "center")
  }
  for (v, lab) in ((2.5, "2.5"), (5.0, "5.0"), (7.5, "7.5"), (10.0, "10.0"), (12.5, "12.5")) {
    t(P, px0 - 8, y(v), lab, size: 9pt, anchor: "end")
  }
  t(P, 245, 580, "基因", size: 11pt, anchor: "center")
  t(P, 22, 270, "值", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 460
  let ly = 230
  t(P, lx + 20, ly - 25, "基因", size: 10.5pt, anchor: "center")
  for (i, (lab, col, ..rest)) in genes.enumerate() {
    let yy = ly + i * 36
    box(P, lx, yy, lx + 38, yy + 26, fill: col, paint: black, sw: 1pt)
    seg(P, lx, yy + 13, lx + 38, yy + 13, paint: black, sw: 2pt)
    t(P, lx + 48, yy + 17, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
