// 图 12.7：高能有效耦合三参数拟合（左）与 lambda_*-b 扫描点（右）
#set page(width: 15cm, height: (15 * 428 / 1163) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1163
#let H = 428
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：高能有效耦合三参数拟合
  let ox = 70
  let oy = 30
  let w = 470
  let h = 360
  let Xp = (v) => ox + (v + 2) / 20 * w
  let Yp = (v) => oy + (0.10 - v) / 0.14 * h
  axis-box(P, ox, oy, ox + w, oy + h, (0, 5, 10, 15, 18), (-0.04, -0.02, 0, 0.02, 0.04, 0.06, 0.08, 0.10), xlab: $phi ("GeV")$, ylab: $lambda_"eff"$, fs: 7pt)
  // 灰色双圈曲线、青色虚线拟合、红色虚线拟合
  plot-line(Xp, Yp, P, ((-1, 0.10), (-0.2, 0.09), (1, 0.06), (3, 0.04), (5, 0.025), (8, 0.011), (11, 0.001), (14, -0.004), (18, -0.008)), gray, smooth: true, w: 1pt)
  plot-line(Xp, Yp, P, ((-0.5, 0.034), (2, 0.023), (5, 0.015), (8, 0.008), (11, 0.001), (14, -0.005), (18, -0.011)), rgb("#4a90c2"), smooth: true, w: 1pt, dash: "dashed")
  for (off, col) in ((0.0, rgb("#c0392b")), (0.006, red), (0.012, red)) {
    plot-line(Xp, Yp, P, ((-0.8, 0.10 + off), (0.5, 0.074 + off), (2, 0.052 + off), (4, 0.035 + off), (6, 0.023 + off), (9, 0.009 + off), (12, 0.0 + off), (15, -0.007 + off), (18, -0.013 + off)), col, smooth: true, w: 0.9pt, dash: "dashed")
  }
  draw.content(P(Xp(8), Yp(0.043)), text(size: 8pt)[$M_t = 172 "GeV"$])
  draw.content(P(Xp(8), Yp(-0.028)), text(size: 8pt)[$M_t = 174 "GeV"$])
  // 右：lambda_* 与 b 扫描点
  let rx0 = 650
  let rw = 430
  let rh = 360
  let RX = (v) => rx0 + (v + 0.022) / 0.02 * rw
  let RY = (v) => oy + (2.1e-5 - v) / 1.2e-5 * rh
  axis-box(P, rx0, oy, rx0 + rw, oy + rh, (-0.02, -0.015, -0.01, -0.005), (1e-5, 1.2e-5, 1.4e-5, 1.6e-5, 1.8e-5, 2e-5), fs: 7pt)
  draw.content(P(rx0 + rw / 2, oy + rh + 28), text(size: 8pt)[$lambda_*$])
  draw.content(P(rx0 - 40, oy + rh / 2), text(size: 8pt, rotate(-90deg, reflow: true)[$b$]))
  // 灰色矩形扫描区域
  draw.rect(P(RX(-0.02), RY(1.4e-5)), P(RX(-0.006), RY(1.2e-5)), fill: rgb("#e6e6e6"), stroke: 1pt + ink)
  // 菱形点
  let diamond(x, y) = { draw.line(P(x, y - 5), P(x + 5, y), P(x, y + 5), P(x - 5, y), close: true, fill: ink, stroke: none) }
  for (tx, ty) in ((-0.02, 1.4e-5), (-0.013, 2e-5), (-0.013, 1.5e-5), (-0.013, 1e-5), (-0.01, 1.4e-5), (-0.005, 1.4e-5), (-0.013, 1.3e-5)) { diamond(RX(tx), RY(ty)) }
  draw.circle(P(RX(-0.013), RY(1.3e-5)), radius: 6 * u, fill: green)
  draw.circle(P(RX(-0.02), RY(1.2e-5)), radius: 6 * u, fill: blue)
  draw.circle(P(RX(-0.0068), RY(1.4e-5)), radius: 6 * u, fill: rgb("#e67e22"))
  draw.content(P(RX(-0.009), RY(1.82e-5)), text(size: 8pt, fill: red)[$M_t = 172 "GeV"$])
  draw.content(P(RX(-0.009), RY(1.66e-5)), text(size: 8pt, fill: green)[$M_t = 173 "GeV"$])
  draw.content(P(RX(-0.009), RY(1.5e-5)), text(size: 8pt, fill: blue)[$M_t = 174 "GeV"$])
})
