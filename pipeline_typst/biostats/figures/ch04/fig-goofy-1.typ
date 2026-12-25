// 图 4.x —— 两个分组的回归散点图（原图 1280×640，ggplot 风格）
// 组 1 为红色圆点、组 2 为青色三角形；x 约 0–10，y 约 0–50；右侧带 gr 图例。
#import "/figures/_vec_common.typ": *
#let W = 1280
#let H = 640
#let u = 11 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}
#let tri(P, cx, cy, r, fill) = {
  draw.line(P(cx, cy - r), P(cx - r * 0.95, cy + r * 0.75), P(cx + r * 0.95, cy + r * 0.75), closed: true, fill: fill, stroke: none)
}

#fig(W, H, u, P => {
  let px0 = 88
  let px1 = 1020
  let py0 = 35
  let py1 = 555
  let x(v) = px0 + v / 10.6 * (px1 - px0)
  let y(v) = py1 - v / 55 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2.5), x(5), x(7.5), x(10)), yg: (y(0), y(20), y(40)))
  // 组 1（红色圆点）：沿主对角线上升，右上方还有一簇
  for i in range(130) {
    let xv = 0.5 + 8.7 * rnd(i, 1)
    let yv = if i < 90 { 2.5 + 4.6 * xv + (rnd(i, 2) - 0.5) * 8 } else { 30 + 2.0 * (xv - 7.0) + (rnd(i, 2) - 0.5) * 9 }
    if yv > 0 and yv < 52 {
      draw.circle(P(x(xv), y(yv)), radius: 4.2 * u, fill: rgb("#D62728"), stroke: none)
    }
  }
  // 组 2（青色三角形）：先上升到 x≈6 达 ~42，再回落到 x≈9.5 的 ~20
  for i in range(120) {
    let xv = 0.5 + 9.0 * rnd(i, 3)
    let mu = 14 + 4.6 * xv - 0.55 * xv * xv
    let yv = mu + (rnd(i, 4) - 0.5) * 9
    if yv > 5 and yv < 50 {
      tri(P, x(xv), y(yv), 4.4 * u, rgb("#17A2A8"))
    }
  }
  // 坐标轴
  for v in (0, 2.5, 5, 7.5, 10) { t(P, x(v), py1 + 26, str(v), size: 14pt, anchor: "center") }
  for v in (0, 20, 40) { t(P, px0 - 12, y(v), str(v), size: 14pt, anchor: "end") }
  t(P, 550, 620, "x", size: 19pt, anchor: "center")
  t(P, 30, 295, "yn", size: 19pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 1170
  let ly = 250
  t(P, lx + 25, ly - 28, "gr", size: 16pt, anchor: "start")
  box(P, lx, ly, lx + 50, ly + 130, fill: rgb("#F2F2F2"), paint: none)
  draw.circle(P(lx + 25, ly + 38), radius: 6 * u, fill: rgb("#D62728"), stroke: none)
  t(P, lx + 62, ly + 46, "1", size: 15pt, anchor: "start")
  tri(P, lx + 25, ly + 92, 6.5 * u, rgb("#17A2A8"))
  t(P, lx + 62, ly + 100, "2", size: 15pt, anchor: "start")
}, size: 8pt)
