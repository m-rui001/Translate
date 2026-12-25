// 图 4.x —— 观测直方图与拟合混合密度的比较（原图 560×480，R base 风格）
// 灰色柱+黑边，叠加红色虚线曲线；x 取 0–23，y=count（0–30）；峰值在 6 附近。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 70
  let px1 = 530
  let py0 = 30
  let py1 = 420
  let x(v) = px0 + v / 23.5 * (px1 - px0)
  let y(v) = py1 - v / 34 * (py1 - py0)
  // 直方图
  for k in range(24) {
    let h = 29.5 * calc.exp(-0.5 * calc.pow((k - 6.0) / 3.6, 2)) + 2.2 * calc.exp(-0.5 * calc.pow((k - 14.0) / 4.0, 2))
    h *= 0.88 + 0.22 * rnd(k)
    if h > 0.5 {
      box(P, x(k), y(h), x(k + 1) - 0.8, y(0), fill: rgb("#BEBEBE"), paint: black, sw: 0.7pt)
    }
  }
  // 红色拟合曲线（虚线）
  let pts = ()
  for k in range(0, 95) {
    let v = k * 0.25
    let h = 30 * calc.exp(-0.5 * calc.pow((v - 6.2) / 3.7, 2)) + 2.2 * calc.exp(-0.5 * calc.pow((v - 14.0) / 4.2, 2))
    pts.push((x(v), y(h)))
  }
  ln(P, pts, paint: rgb("#E02020"), sw: 2.2pt, dash: (4pt, 3pt))
  // 坐标轴
  seg(P, px0, py1, px1, py1, paint: black, sw: 1pt)
  seg(P, px0, py1, px0, py0, paint: black, sw: 1pt)
  for k in range(24) {
    seg(P, x(k), py1, x(k), py1 + 5, paint: black, sw: 0.8pt)
    t(P, x(k), py1 + 18, str(k), size: 6.8pt, anchor: "center")
  }
  for v in (0, 10, 20, 30) {
    seg(P, px0, y(v), px0 - 5, y(v), paint: black, sw: 0.8pt)
    t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end")
  }
  t(P, 300, 460, "x", size: 11pt, anchor: "center")
  t(P, 20, 230, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
