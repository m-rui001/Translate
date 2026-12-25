// 图 4.x —— 密度估计与理论分布叠加（原图 640×640，ggplot 风格）
// 紫色填充密度曲线 + 红色理论曲线；x=数值（-1..3），y=密度（0–0.8）。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 640
#let u = 8.5 / W

#fig(W, H, u, P => {
  let px0 = 85
  let px1 = 620
  let py0 = 25
  let py1 = 545
  let x(v) = px0 + (v + 1.5) / 5.2 * (px1 - px0)
  let y(v) = py1 - v / 0.88 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(-1), x(0), x(1), x(2), x(3)), yg: (y(0), y(0.2), y(0.4), y(0.6), y(0.8)))
  let f(v) = 0.795 * calc.exp(-0.5 * calc.pow((v - 1.0) / 0.63, 2)) * (1 + 0.10 * calc.sin((v - 1.0) * 2.2))
  // 紫色填充区域
  let pts = ()
  for k in range(0, 121) {
    let v = -1.4 + k * 5.0 / 120
    pts.push((x(v), y(f(v))))
  }
  ln(P, ((x(-1.4), y(0)),) + pts + ((x(3.6), y(0)),), closed: true, fill: rgb("#A020F0"), paint: none)
  // 红色曲线
  ln(P, pts, paint: rgb("#E02020"), sw: 1.8pt)
  for v in (-1, 0, 1, 2, 3) { t(P, x(v), py1 + 16, str(v), size: 9.5pt, anchor: "center") }
  for v in (0.0, 0.2, 0.4, 0.6, 0.8) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 350, 630, "数值", size: 11pt, anchor: "center")
  t(P, 20, 280, "密度", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
