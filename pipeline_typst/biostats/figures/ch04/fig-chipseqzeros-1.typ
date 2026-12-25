// 图 4.x —— ChIP-seq 读段计数的直方图（原图 560×480，ggplot 风格）
// 紫红色柱；x 约 0–20，y=count（0–1000）；峰值约 6，右侧拖尾至 16。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 65
  let px1 = 530
  let py0 = 25
  let py1 = 410
  let x(v) = px0 + v / 22 * (px1 - px0)
  let y(v) = py1 - v / 1350 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(5), x(10), x(15), x(20)), yg: (y(0), y(500), y(1000)))
  for k in range(120) {
    let v = k * 0.18
    let h = 1250 * calc.exp(-0.5 * calc.pow((v - 5.8) / 2.1, 2)) + 300 * calc.exp(-0.5 * calc.pow((v - 3.0) / 1.1, 2))
    h *= 0.86 + 0.28 * rnd(k)
    if h > 3 and v > 0.2 {
      box(P, x(v), y(h), x(v + 0.18) - 0.5, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (0, 5, 10, 15, 20) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 500, 1000) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 300, 455, "x", size: 11pt, anchor: "center")
  t(P, 20, 215, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
