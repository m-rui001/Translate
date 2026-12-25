// 图 4.x —— 分段线性变换（pcwlin）的响应曲线（原图 480×480，ggplot 风格）
// 黑色实心点 + 连线；x 为输入（0–1000），y=trsf（约 2–18.5）；曲线先陡后缓（对数/平方根型）。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 8 / W
#let pts = ((25, 2.8), (50, 5.0), (75, 7.0), (100, 9.0), (150, 11.0), (200, 13.0), (250, 14.5), (500, 16.5), (1000, 18.5))

#fig(W, H, u, P => {
  let px0 = 62
  let px1 = 462
  let py0 = 22
  let py1 = 420
  let x(v) = px0 + v / 1100 * (px1 - px0)
  let y(v) = py1 - (v - 1.5) / 18.5 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(250), x(500), x(750), x(1000)), yg: (y(5), y(10), y(15)))
  ln(P, pts.map(((a, b)) => (x(a), y(b))), paint: black, sw: 1.8pt)
  for (a, b) in pts {
    draw.circle(P(x(a), y(b)), radius: 4.8 * u, fill: black, stroke: none)
  }
  for v in (0, 250, 500, 750, 1000) { t(P, x(v), py1 + 18, str(v), size: 9pt, anchor: "center") }
  for v in (5, 10, 15) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 265, 458, "x", size: 11pt, anchor: "center")
  t(P, 20, 220, "trsf", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
