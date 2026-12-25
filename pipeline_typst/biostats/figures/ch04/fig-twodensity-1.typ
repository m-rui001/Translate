// 图 4.x —— 两分量混合密度曲线（原图 560×560，ggplot 风格）
// 粗红线；x=mixture（-1..3），y=mixture 密度（0–0.4）；双峰位于 1 与 3，谷底约 0.105。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 75
  let px1 = 540
  let py0 = 25
  let py1 = 475
  let x(v) = px0 + (v + 1.2) / 5.8 * (px1 - px0)
  let y(v) = py1 - v / 0.45 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2), x(4)), yg: (y(0.0), y(0.1), y(0.2), y(0.3), y(0.4)))
  let f(v) = 0.40 * calc.exp(-0.5 * calc.pow((v - 1.0) / 0.55, 2)) + 0.40 * calc.exp(-0.5 * calc.pow((v - 3.0) / 0.55, 2))
  let pts = ()
  for k in range(0, 161) {
    let v = -1.1 + k * 5.7 / 160
    pts.push((x(v), y(f(v))))
  }
  ln(P, pts, paint: rgb("#E00020"), sw: 4pt)
  for v in (-1, 0, 1, 2, 3, 4) { t(P, x(v), py1 + 18, str(v), size: 9.5pt, anchor: "center") }
  for v in (0.0, 0.1, 0.2, 0.3, 0.4) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 320, 528, "x", size: 13pt, anchor: "center")
  t(P, 20, 250, "mixture 密度", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
