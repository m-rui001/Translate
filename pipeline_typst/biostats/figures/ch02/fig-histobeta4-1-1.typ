// 图 2.x —— 含 Beta(0.5,0.5) 与均匀先验的 Beta 密度对比（原图 560×560，ggplot 风格）
// 红：Beta(0.5,0.5)；橄榄：Beta(10,30)；绿：Beta(20,60)；蓝：Beta(50,150)；洋红：U(0,1)。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W
#let red = rgb("#F8766D")
#let olive = rgb("#B79F00")
#let grn = rgb("#00BA38")
#let blu = rgb("#619CFF")
#let mag = rgb("#F564E3")

#let bdens(p, a, b, lnc) = calc.exp(lnc + (a - 1) * calc.ln(p) + (b - 1) * calc.ln(1 - p))

#fig(W, H, u, P => {
  let px0 = 50
  let px1 = 398
  let py0 = 62
  let py1 = 455
  let x(p) = px0 + 20 + p * 308
  let y(v) = 442 - v * 33.2 // 0..12
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(0.25), x(0.5), x(0.75), x(1)), yg: (y(0), y(5), y(10)))
  let curve(a, b, lnc, col) = {
    let pts = ()
    for k in range(180) {
      let p = 0.002 + k * (0.996 - 0.002) / 179
      pts.push((x(p), y(calc.min(12.4, bdens(p, a, b, lnc)))))
    }
    ln(P, pts, paint: col, sw: 1.9pt)
  }
  curve(0.5, 0.5, -1.1447, red)
  curve(10, 30, 22.5729, olive)
  curve(20, 60, 45.4174, grn)
  curve(50, 150, 113.3585, blu)
  // 均匀分布 U(0,1)：y=1 水平线
  seg(P, x(0.002), y(1), x(0.998), y(1), paint: mag, sw: 1.9pt)
  // 均值处红色竖虚线
  seg(P, x(0.25), py0, x(0.25), py1, paint: rgb("#C0392B"), sw: 1.3pt, dash: (4pt, 3pt))
  for (p, lab) in ((0, "0.00"), (0.25, "0.25"), (0.5, "0.50"), (0.75, "0.75"), (1, "1.00")) {
    t(P, x(p), py1 + 16, lab, size: 8pt, anchor: "center")
  }
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10")) {
    t(P, px0 - 4, y(v), lab, size: 8pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, py1 + 48, "p", size: 9pt, anchor: "center")
  t(P, 20, (py0 + py1) / 2, "dbeta", size: 9pt, anchor: "center", rot: 90deg)
  // 图例（5 项）
  let lx0 = 412
  let lx1 = 550
  let ly0 = 200
  let ly1 = 405
  box(P, lx0, ly0, lx1, ly1, fill: rgb("#F2F2F2"), paint: rgb("#BEBEBE"), sw: 0.7pt)
  for (i, col, lab) in ((0, red, "0.5, 0.5"), (1, olive, "10, 30"), (2, grn, "20, 60"), (3, blu, "50, 150"), (4, mag, "1, 1")) {
    let yy = ly0 + 22 + i * 34
    seg(P, lx0 + 10, yy, lx0 + 38, yy, paint: col, sw: 2pt)
    t(P, lx0 + 46, yy, lab, size: 7.4pt, anchor: "start")
  }
}, size: 8pt)
