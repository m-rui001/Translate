// RNA-seq 两样本计数散点（六边形分箱 + 两条拟合线，手写 CeTZ 近似）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.0 / 640
#let X(v) = 70 + v * 175
#let Y(v) = 500 - v * 178
#context canvas({
  bg(u, 640, 560)
  gpanel(u, 60, 18, 535, 520, gx: (X(0), X(0.5), X(1), X(1.5), X(2)), gy: (Y(0), Y(0.5), Y(1), Y(1.5), Y(2)))
  gaxis(u, 60, 18, 535, 520,
    xticks: ((X(0), "0"), (X(0.5), "0.5"), (X(1), "1"), (X(1.5), "1.5"), (X(2), "2")),
    yticks: ((Y(0), "0"), (Y(0.5), "0.5"), (Y(1), "1"), (Y(1.5), "1.5"), (Y(2), "2")),
    xlab: "sample 1", ylab: "sample 2", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 42, tick: 9pt, lab: 11pt)
  // 六边形分箱云：沿 y=x 对角线集中，中心在 (0.8,0.8)
  let r = 6.0; let dx = r * 1.732; let dy = r * 1.5
  for i in range(0, 34) {
    for j in range(0, 52) {
      let cx = 63 + i * dx + (if calc.rem(j, 2) == 1 { dx / 2 } else { 0 })
      let cy = 18 + j * dy
      if cx > 534 or cy > 519 { continue }
      let xv = (cx - 70) / 175
      let yv = (500 - cy) / 178
      let mu = xv
      let w = calc.exp(-((yv - mu) * (yv - mu)) / (2 * 0.11 * 0.11)) * calc.exp(-((xv - 0.85) * (xv - 0.85)) / 0.55)
      if w > 0.16 {
        let t = calc.min(1, w / 0.9)
        let col = if t > 0.7 { rgb("#08306B") } else if t > 0.4 { rgb("#2C7FB8") } else { rgb("#9ECAE1") }
        dot(u, cx, cy, r: 4.8, fill: col)
      }
    }
  }
  // 两条参考线：橙色 y=x；蓝色 y≈0.72x+0.42
  ln(u, X(0.05), Y(0.05), X(2.05), Y(2.05), stroke: 1.5pt + rgb("#F28E2B"))
  ln(u, X(0.0), Y(0.42), X(2.2), Y(2.0), stroke: 1.5pt + rgb("#2C7FB8"))
  // 右侧颜色条
  draw.rect(P(u, 553, 60), P(u, 574, 470), fill: rgb("#08306B"), stroke: 0.4pt + rgb("#555555"))
  for k in range(0, 8) {
    let yy = 470 - k * 58.5
    let col = if k > 5 { rgb("#F7FBFF") } else if k > 3 { rgb("#9ECAE1") } else { rgb("#2171B5") }
    draw.rect(P(u, 553, yy - 7.3), P(u, 574, yy), fill: col, stroke: none)
  }
  txtr(u, 535, 265, "计数", size: 10pt, ang: 90deg)
  txt(u, 582, 470, "500", size: 8pt, anchor: "west")
  txt(u, 582, 382, "1000", size: 8pt, anchor: "west")
  txt(u, 582, 294, "1500", size: 8pt, anchor: "west")
  txt(u, 582, 206, "2000", size: 8pt, anchor: "west")
})
