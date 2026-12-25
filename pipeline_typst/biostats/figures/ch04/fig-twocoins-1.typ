// 图 4.x —— 两枚硬币投掷总点数的直方图（原图 640×640，ggplot 风格）
// 紫红色柱；x=value（0–4），y=count（0–400）；双峰在 1 与 3 附近，谷底在 2。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W
#let rnd(i) = {
  let s = calc.sin(i * 12.9898) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 78
  let px1 = 620
  let py0 = 25
  let py1 = 545
  let x(v) = px0 + (v + 1.0) / 6.0 * (px1 - px0)
  let y(v) = py1 - v / 430 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2), x(4)), yg: (y(0), y(100), y(200), y(300), y(400)))
  for k in range(140) {
    let v = -0.8 + k * 0.04
    let h = 410 * calc.exp(-0.5 * calc.pow((v - 1.0) / 0.42, 2)) + 405 * calc.exp(-0.5 * calc.pow((v - 3.0) / 0.42, 2)) + 45 * calc.exp(-0.5 * calc.pow((v - 2.0) / 0.45, 2))
    h *= 0.88 + 0.24 * rnd(k)
    if h > 3 and v > -0.4 {
      box(P, x(v), y(h), x(v + 0.04) - 0.3, y(0), fill: rgb("#A020F0"), paint: none)
    }
  }
  for v in (0, 2, 4) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0, 100, 200, 300, 400) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 350, 630, "值", size: 11pt, anchor: "center")
  t(P, 20, 280, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
