// 图 4.x —— 按组着色的非线性回归散点图（原图 480×480，ggplot 风格）
// 红圆点（gr=1）与青三角（gr=2）；x 约 0–10，y 约 0–50；右侧带图例。
#import "/figures/_vec_common.typ": *
#let W = 480
#let H = 480
#let u = 8 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}
#let tri(P, cx, cy, r, fill) = {
  draw.line(P(cx, cy - r), P(cx - r * 0.95, cy + r * 0.75), P(cx + r * 0.95, cy + r * 0.75), closed: true, fill: fill, stroke: none)
}

#fig(W, H, u, P => {
  let px0 = 55
  let px1 = 385
  let py0 = 22
  let py1 = 415
  let x(v) = px0 + v / 10.8 * (px1 - px0)
  let y(v) = py1 - v / 55 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2.5), x(5), x(7.5), x(10)), yg: (y(0), y(20), y(40)))
  // gr=1 红色圆点：低值对角带 + 右上小簇
  for i in range(95) {
    let xv = 0.4 + 8.9 * rnd(i, 1)
    let yv = if i < 62 { 1.5 + 4.4 * xv + (rnd(i, 2) - 0.5) * 8 } else { 28 + 2.4 * (xv - 6.5) + (rnd(i, 2) - 0.5) * 9 }
    if yv > 0 and yv < 52 {
      draw.circle(P(x(xv), y(yv)), radius: 3.2 * u, fill: rgb("#D62728"), stroke: none)
    }
  }
  // gr=2 青色三角：上升弧线后回落
  for i in range(75) {
    let xv = 0.4 + 9.2 * rnd(i, 3)
    let mu = 16 + 4.8 * xv - 0.58 * xv * xv
    let yv = mu + (rnd(i, 4) - 0.5) * 8
    if yv > 6 and yv < 50 {
      tri(P, x(xv), y(yv), 3.5 * u, rgb("#17A2A8"))
    }
  }
  for v in (0, 2.5, 5, 7.5, 10) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 20, 40) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 225, 458, "x", size: 11pt, anchor: "center")
  t(P, 18, 220, "yn", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 400
  let ly = 160
  t(P, lx + 18, ly - 18, "gr", size: 10pt, anchor: "start")
  box(P, lx, ly, lx + 42, ly + 104, fill: rgb("#F2F2F2"), paint: none)
  draw.circle(P(lx + 20, ly + 30), radius: 4.6 * u, fill: rgb("#D62728"), stroke: none)
  t(P, lx + 48, ly + 36, "1", size: 9pt, anchor: "start")
  tri(P, lx + 20, ly + 72, 5 * u, rgb("#17A2A8"))
  t(P, lx + 48, ly + 78, "2", size: 9pt, anchor: "start")
}, size: 8pt)
