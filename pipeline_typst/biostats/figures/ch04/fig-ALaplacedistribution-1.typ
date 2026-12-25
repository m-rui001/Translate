// 图 4.x —— 拉普拉斯分布样本的直方图（原图 480×384，ggplot 风格）
// 紫红色柱，x=alps（约 -2..2），y=count（0..1500）；单峰右偏，峰值在 -0.7 附近。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 384
#let u = 8 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}
#let hv(x) = {
  let p = calc.exp(-calc.abs(x + 0.72) / 0.42)
  if x < -2.2 or x > 2.8 { 0 } else { 1450 * p * (0.9 + 0.2 * rnd(x * 10)) }
}

#fig(W, H, u, P => {
  let px0 = 58
  let px1 = 462
  let py0 = 22
  let py1 = 335
  let x(v) = px0 + (v + 2.4) / 5.8 * (px1 - px0)
  let y(v) = py1 - v / 1700 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(-2), x(-1), x(0), x(1), x(2)), yg: (y(0), y(500), y(1000), y(1500)))
  for k in range(70) {
    let xa = -2.2 + k * 0.07
    let h = hv(xa + 0.035)
    if h > 8 {
      box(P, x(xa), y(h), x(xa + 0.07) - 0.4, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (-2, -1, 0, 1, 2) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 500, 1000, 1500) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 260, 368, "alps", size: 11pt, anchor: "center")
  t(P, 18, 180, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
