// 图 14.5：30 个等间距观测点及 5（黑）、21（红）、29（绿）个 Fourier 基函数的拟合
#import "../fig_common.typ": *
#let W = 1381
#let H = 1121
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110.0
  let x1 = 1310.0
  let y0 = 80.0
  let y1 = 1000.0
  let vmin = 0.15
  let vmax = 1.08
  let xm(t) = x0 + t / 12 * (x1 - x0)
  let ym(v) = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: 1pt))
  for t in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(xm(t), y1), P(xm(t), y1 + 12), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(xm(t), y1 + 38), text(font: sans-font, size: 13pt, str(t)), anchor: "center", padding: 0pt)
  }
  draw.content(P((x0 + x1) / 2, y1 + 82), text(font: sans-font, size: 15pt, "t"), anchor: "center", padding: 0pt)
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, ym(v)), P(x0 - 12, ym(v)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 42, ym(v)), text(font: sans-font, size: 13pt, str(v)), anchor: "center", padding: 0pt)
  }
  draw.content(P(42, (y0 + y1) / 2), text(font: sans-font, size: 14pt, rotate(-90deg, reflow: true, "x(t)")), anchor: "center", padding: 0pt)
  // 右上角图例
  let leg(ly, col, lab) = {
    draw.line(P(1070, ly), P(1120, ly), stroke: (paint: col, thickness: 1.3pt))
    draw.content(P(1132, ly), text(font: sans-font, size: 13pt, lab), anchor: "west", padding: 0pt)
  }
  leg(110, black, "5 basis")
  leg(155, rgb("#e41a1c"), "21 basis")
  leg(200, rgb("#4daf4a"), "29 basis")
  // 30 个等间距观测（t = 0.4, 0.8, ..., 12）
  let xs = range(30).map(i => 0.4 * (i + 1))
  let ys = (0.90, 0.925, 0.955, 0.985, 1.00, 1.005, 1.02, 1.015, 1.005, 1.01, 0.995, 0.985, 0.97, 0.945, 0.915, 0.875, 0.835, 0.785, 0.725, 0.665, 0.605, 0.55, 0.49, 0.435, 0.385, 0.345, 0.305, 0.275, 0.25, 0.24)
  // 5 个基函数（黑色）：用少量控制点的三次 Hermite 平滑曲线描述
  let c5x = (0.0, 1.5, 2.8, 4.0, 5.5, 7.0, 8.5, 10.0, 11.0, 12.0)
  let c5y = (0.60, 1.00, 1.08, 1.05, 0.93, 1.00, 0.85, 0.55, 0.42, 0.60)
  let curve(f, col) = {
    let pts = range(241).map(j => {
      let t = j * 12 / 240
      (xm(t), ym(f(t)))
    })
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: 1.4pt))
  }
  curve(t => hermite(t, c5x, c5y), black)
  curve(t => hermite(t, xs, ys), rgb("#e41a1c"))
  curve(t => interp(t, xs, ys), rgb("#4daf4a"))
  for i in range(30) {
    draw.circle(P(xm(xs.at(i)), ym(ys.at(i))), radius: 5.0 * u, fill: white, stroke: (paint: black, thickness: 1.1pt))
  }
})
