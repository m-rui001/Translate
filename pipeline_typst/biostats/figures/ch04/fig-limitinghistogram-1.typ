// 图 4.x —— 极限直方图（两个重叠组分，原图 640×640，ggplot 风格）
// 紫红色柱；x=数值（0–4.5），y=count（0–10000）；在 1 与 3 处双峰。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 80
  let px1 = 620
  let py0 = 25
  let py1 = 545
  let x(v) = px0 + (v + 1.2) / 6.4 * (px1 - px0)
  let y(v) = py1 - v / 14500 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2), x(4)), yg: (y(0), y(5000), y(10000)))
  for k in range(160) {
    let v = -0.8 + k * 0.035
    let h = 13200 * calc.exp(-0.5 * calc.pow((v - 1.0) / 0.48, 2)) + 12800 * calc.exp(-0.5 * calc.pow((v - 3.0) / 0.48, 2)) + 600 * calc.exp(-0.5 * calc.pow((v - 2.0) / 0.8, 2))
    if h > 5 {
      box(P, x(v), y(h), x(v + 0.035) - 0.2, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (0, 2, 4) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 5000, 10000) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 350, 630, "数值", size: 11pt, anchor: "center")
  t(P, 20, 280, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
