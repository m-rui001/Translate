// 图 4.x —— EM 算法示意：两个重叠的直方图分量（原图 400×400，ggplot 风格）
// 粉色柱（均值约 1.2）与紫色柱（均值约 2.0）半透明叠加，x=数值，y=count。
#import "/figures/_vec_common.typ": *
#let W = 400
#let H = 400
#let u = 7.5 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 52
  let px1 = 385
  let py0 = 22
  let py1 = 340
  let x(v) = px0 + (v + 1.4) / 5.6 * (px1 - px0)
  let y(v) = py1 - v / 85 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(-1), x(0), x(1), x(2), x(3), x(4)), yg: (y(0), y(20), y(40), y(60), y(80)))
  // 粉色分量（均值约 1.25，宽约 0.7）
  for k in range(60) {
    let v = -0.8 + k * 0.075
    let h = 80 * calc.exp(-0.5 * calc.pow((v - 1.25) / 0.75, 2)) * (0.86 + 0.28 * rnd(k, 1))
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.075) - 0.3, y(0), fill: rgb(244, 165, 180, 65%), paint: none)
    }
  }
  // 紫色分量（均值约 2.0，宽约 0.75）
  for k in range(60) {
    let v = -0.1 + k * 0.075
    let h = 78 * calc.exp(-0.5 * calc.pow((v - 2.0) / 0.75, 2)) * (0.86 + 0.28 * rnd(k, 2))
    if h > 2 {
      box(P, x(v), y(h), x(v + 0.075) - 0.3, y(0), fill: rgb(160, 130, 230, 60%), paint: none)
    }
  }
  for v in (-1, 0, 1, 2, 3, 4) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 20, 40, 60, 80) { t(P, px0 - 8, y(v), str(v), size: 8.5pt, anchor: "end") }
  t(P, 220, 382, "数值", size: 11pt, anchor: "center")
  t(P, 18, 185, "计数", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
