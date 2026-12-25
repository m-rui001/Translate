// 图 4.x —— 泊松–伽马模型生成的离散计数值散点图（原图 640×400，ggplot 风格）
// 黑色实心点，x 约 0–10，y 约 0–50；随 x 增大均值上升、离散度也增大。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 400
#let u = 8.5 / W
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}

#fig(W, H, u, P => {
  let px0 = 68
  let px1 = 615
  let py0 = 22
  let py1 = 340
  let x(v) = px0 + v / 10.8 * (px1 - px0)
  let y(v) = py1 - v / 54 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(2.5), x(5), x(7.5), x(10)), yg: (y(0), y(20), y(40)))
  for i in range(260) {
    let xv = 0.4 + 9.4 * rnd(i, 1)
    let mu = 1.5 + 4.6 * xv
    let yv = mu + (rnd(i, 2) + rnd(i, 3) + rnd(i, 4) - 1.5) * (4 + 2.3 * xv)
    if yv > 0 and yv < 52 {
      draw.circle(P(x(xv), y(yv)), radius: 2.9 * u, fill: black, stroke: none)
    }
  }
  for v in (0, 2.5, 5, 7.5, 10) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0, 20, 40) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 340, 378, "x", size: 11pt, anchor: "center")
  t(P, 18, 180, "yn", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
