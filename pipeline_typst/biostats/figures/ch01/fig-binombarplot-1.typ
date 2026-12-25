// 图 1.3 —— 二项分布 B(15, 0.3) 理论概率条形图（原图 1120×960，base R 风格）
// 红色柱：P(X=k) = C(15,k) 0.3^k 0.7^(15-k)，k=0..15；最高柱在 k=4。
#import "/figures/_vec_common.typ": *
#let W = 1120
#let H = 960
#let u = 10.5 / W
#let red = rgb("#FF0000")

// 二项分布 B(15, 0.3) 概率，k = 0..15
#let p = (0.004748, 0.030521, 0.091808, 0.170860, 0.218628, 0.212885, 0.167131, 0.107996, 0.057945, 0.025878, 0.009985, 0.003342, 0.000955, 0.000226, 0.000042, 0.000005)

#fig(W, H, u, P => {
  let x0 = 132 // y 轴
  let y0 = 789 // y=0 基线
  let ymax = 0.235
  let sy = (y0 - 115) / ymax
  let xc(k) = 187 + 54.0 * k // 柱中心
  let bw = 21
  // 坐标轴
  seg(P, x0, y0, 1070, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 118, sw: 0.9pt)
  // 红色柱
  for k in range(p.len()) {
    let h = p.at(k)
    let top = y0 - h * sy
    box(P, xc(k) - bw, top, xc(k) + bw, y0, fill: red, paint: black, sw: 0.9pt)
  }
  // y 轴刻度：0.00, 0.05, 0.10, 0.15, 0.20
  for (v, lab) in ((0.0, "0.00"), (0.05, "0.05"), (0.10, "0.10"), (0.15, "0.15"), (0.20, "0.20")) {
    by-tick(P, x0, y0 - v * sy, lab, size: 9pt, tick: 9)
  }
  // x 轴标签 0..15
  for k in range(16) {
    bx-tick(P, xc(k), y0, str(k), size: 9pt, tick: 0)
  }
}, size: 8pt)
