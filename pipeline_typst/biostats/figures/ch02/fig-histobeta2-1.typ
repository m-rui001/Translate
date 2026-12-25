// 图 2.19 —— 三个 Beta 先验密度（α=10,20,50；β=30,60,150）（原图 560×560，ggplot 风格）
// 三条曲线均值相同（0.25），但集中程度不同；红/绿/蓝三色，红色竖虚线标出均值 0.25。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W
#let red = rgb("#F8766D")
#let grn = rgb("#00BA38")
#let blu = rgb("#619CFF")

// Beta 密度：lnC 为对数归一化常数
#let bdens(p, a, b, lnc) = calc.exp(lnc + (a - 1) * calc.ln(p) + (b - 1) * calc.ln(1 - p))

#fig(W, H, u, P => {
  // 面板与坐标映射
  let px0 = 48
  let px1 = 390
  let py0 = 62
  let py1 = 452
  let x(p) = px0 + 20 + p * 305 // p: 0..1 → 68..373
  let y(v) = 440 - v * 32.6 // v: 0..12
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(0.25), x(0.5), x(0.75), x(1)), yg: (y(0), y(5), y(10)))
  // 三条 Beta 曲线
  let curve(a, b, lnc, col) = {
    let pts = ()
    for k in range(160) {
      let p = 0.004 + k * (0.992 - 0.004) / 159
      pts.push((x(p), y(calc.min(12.5, bdens(p, a, b, lnc)))))
    }
    ln(P, pts, paint: col, sw: 1.9pt)
  }
  curve(10, 30, 22.5729, red)
  curve(20, 60, 45.4174, grn)
  curve(50, 150, 113.3585, blu)
  // 均值处的红色竖虚线
  seg(P, x(0.25), py0, x(0.25), py1, paint: rgb("#C0392B"), sw: 1.3pt, dash: (4pt, 3pt))
  // 坐标轴标签
  for (p, lab) in ((0, "0.00"), (0.25, "0.25"), (0.5, "0.50"), (0.75, "0.75"), (1, "1.00")) {
    t(P, x(p), py1 + 16, lab, size: 8pt, anchor: "center")
  }
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10")) {
    t(P, px0 - 4, y(v), lab, size: 8pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, py1 + 48, "p", size: 9pt, anchor: "center")
  t(P, 20, (py0 + py1) / 2, "dbeta", size: 9pt, anchor: "center", rot: 90deg)
  // 图例
  let lx0 = 406
  let lx1 = 548
  let ly0 = 250
  let ly1 = 380
  box(P, lx0, ly0, lx1, ly1, fill: rgb("#F2F2F2"), paint: rgb("#BEBEBE"), sw: 0.7pt)
  for (i, col, lab) in ((0, red, "10, 30"), (1, grn, "20, 60"), (2, blu, "50, 150")) {
    let yy = ly0 + 28 + i * 34
    seg(P, lx0 + 12, yy, lx0 + 44, yy, paint: col, sw: 2pt)
    t(P, lx0 + 54, yy, lab, size: 8pt, anchor: "start")
  }
}, size: 8pt)
