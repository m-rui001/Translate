// 图 4.x —— 非线性回归的散点图（原图 480×480，ggplot 风格）
// 黑色实心点，x 约 0–10，y 约 0–50；点云呈弯曲走向（先升、后降、再升）。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 8 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 462
  let py0 = 22
  let py1 = 420
  let x(v) = px0 + v / 10.8 * (px1 - px0)
  let y(v) = py1 - v / 55 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2.5), x(5), x(7.5), x(10)), yg: (y(0), y(20), y(40)))
  for i in range(230) {
    let xv = 0.5 + 9.2 * rnd(i, 1)
    // 弯曲均值：在 x=4 附近下凹，x=7 附近上凸
    let mu = 22 + 18 * calc.sin((xv - 1.5) * 1.05) + 4.0 * (xv - 5.0)
    let yv = mu + (rnd(i, 2) + rnd(i, 3) - 1.0) * 14
    if yv > 1 and yv < 53 {
      draw.circle(P(x(xv), y(yv)), radius: 4.0 * u, fill: black, stroke: none)
    }
  }
  for v in (0, 2.5, 5, 7.5, 10) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 20, 40) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 250, 460, "x", size: 11pt, anchor: "center")
  t(P, 18, 220, "yn", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
