// 图 4.x —— 负二项分布均值与离散度系列（原图 480×480，ggplot 风格）
// 黑色圆点 + 竖向误差线；x=mu（0–1000），y=mean（0–2000）；mu 越大误差范围越宽。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 8 / W
// (mu, 观测均值, 下界, 上界)
#let pts = ((10, 10, 5, 20), (25, 25, 12, 55), (50, 50, 22, 110), (100, 100, 30, 220), (150, 150, 40, 300), (250, 270, 60, 590), (500, 520, 130, 1130), (1000, 1050, 280, 2280))

#fig(W, H, u, P => {
  let px0 = 70
  let px1 = 460
  let py0 = 22
  let py1 = 415
  let x(v) = px0 + v / 1100 * (px1 - px0)
  let y(v) = py1 - v / 2400 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(250), x(500), x(750), x(1000)), yg: (y(0), y(500), y(1000), y(1500), y(2000)))
  for (mu, m, lo, hi) in pts {
    seg(P, x(mu), y(lo), x(mu), y(hi), paint: black, sw: 2pt)
    draw.circle(P(x(mu), y(m)), radius: 5.2 * u, fill: black, stroke: none)
  }
  for v in (0, 250, 500, 750, 1000) { t(P, x(v), py1 + 18, str(v), size: 9pt, anchor: "center") }
  for v in (0, 500, 1000, 1500, 2000) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 265, 458, "mu", size: 11pt, anchor: "center")
  t(P, 20, 220, "mean", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
