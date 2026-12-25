// 图 4.x —— 更好的直方图（频数而非密度，原图 640×640，ggplot 风格）
// 紫红色柱；x 轴 0–30，y=count（0–500）；右偏单峰，主峰在 3–4。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 80
  let px1 = 620
  let py0 = 25
  let py1 = 545
  let x(v) = px0 + v / 31 * (px1 - px0)
  let y(v) = py1 - v / 520 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(10), x(20), x(30)), yg: (y(0), y(100), y(200), y(300), y(400), y(500)))
  for k in range(160) {
    let v = k * 0.2
    let h = 485 * calc.exp(-0.5 * calc.pow((v - 3.6) / 1.45, 2)) + 120 * calc.exp(-0.5 * calc.pow((v - 7.0) / 2.2, 2)) + 50 * calc.exp(-0.5 * calc.pow((v - 12.0) / 3.2, 2))
    h *= 0.9 + 0.18 * rnd(k)
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.2) - 0.3, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (0, 10, 20, 30) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 100, 200, 300, 400, 500) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 350, 630, "x", size: 11pt, anchor: "center")
  t(P, 20, 280, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
