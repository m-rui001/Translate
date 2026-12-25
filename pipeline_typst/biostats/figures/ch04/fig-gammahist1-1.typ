// 图 4.x —— 单细胞表达值的双峰直方图（原图 640×400，ggplot 风格）
// 紫红色柱；x=数值（-1..5），y=count（0–10000）；在 1 与 3 处双峰。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 400
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 75
  let px1 = 615
  let py0 = 22
  let py1 = 340
  let x(v) = px0 + (v + 1.3) / 6.6 * (px1 - px0)
  let y(v) = py1 - v / 14000 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2), x(4)), yg: (y(0), y(5000), y(10000)))
  for k in range(180) {
    let v = -1.0 + k * 0.032
    let h = 12800 * calc.exp(-0.5 * calc.pow((v - 0.95) / 0.48, 2)) + 12300 * calc.exp(-0.5 * calc.pow((v - 2.95) / 0.48, 2)) + 500 * calc.exp(-0.5 * calc.pow((v - 2.0) / 0.8, 2))
    if h > 5 {
      box(P, x(v), y(h), x(v + 0.032) - 0.2, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (0, 2, 4) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 5000, 10000) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 345, 380, "数值", size: 11pt, anchor: "center")
  t(P, 18, 180, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
