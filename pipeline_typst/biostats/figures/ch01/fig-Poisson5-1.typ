// 图 1.1 —— Poisson(5) 概率条形图（原图 640×640，base R 风格）
// 红色柱为理论概率 P(X=k) = e^-5 5^k / k!，k=0..12；y 轴 0.00–0.15，x 轴偶数标注。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 9 / W
#let red = rgb("#FF0000")

// 理论概率（Poisson(5)），k = 0..12
#let p = (0.006738, 0.033690, 0.084224, 0.140374, 0.175467, 0.175467, 0.146223, 0.104445, 0.065278, 0.036266, 0.018133, 0.008242, 0.003434)

#fig(W, H, u, P => {
  let x0 = 137 // y 轴位置
  let y0 = 473 // y=0 基线
  let ymax = 0.215
  let sy = (y0 - 25) / ymax // 每单位概率像素数
  let xc(k) = 161 + 31.9 * k // 柱中心
  let bw = 23 / 2
  // 坐标轴（L 形）
  seg(P, x0, y0, 570, y0, sw: 0.9pt)
  seg(P, x0, y0, x0, 30, sw: 0.9pt)
  // 红色柱 + 黑色描边
  for k in range(p.len()) {
    let h = p.at(k)
    let top = y0 - h * sy
    box(P, xc(k) - bw, top, xc(k) + bw, y0, fill: red, paint: black, sw: 0.8pt)
  }
  // y 轴刻度：0.00, 0.05, 0.10, 0.15（竖排标签）
  for (v, lab) in ((0.0, "0.00"), (0.05, "0.05"), (0.10, "0.10"), (0.15, "0.15")) {
    by-tick(P, x0, y0 - v * sy, lab, size: 8.5pt, tick: 9)
  }
  // x 轴刻度标签：0,2,4,...,12
  for k in (0, 2, 4, 6, 8, 10, 12) {
    bx-tick(P, xc(k), y0, str(k), size: 8.5pt, tick: 0)
  }
}, size: 8pt)
