// 图 14.8：受扰动的 30 个数据点及 BIC（左）与 LOOCV（右）选出的 Fourier / B 样条表示
#import "../fig_common.typ": *
#let W = 1381
#let H = 522
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let xs = range(30).map(i => 0.4 * (i + 1))
  let ys = (0.92, 0.90, 0.96, 0.97, 1.01, 0.99, 1.03, 1.00, 1.02, 0.99, 1.00, 0.97, 0.98, 0.93, 0.92, 0.86, 0.84, 0.77, 0.73, 0.65, 0.61, 0.54, 0.50, 0.42, 0.39, 0.34, 0.31, 0.27, 0.25, 0.24)
  let panel(bx0, bx1, title, fblack, fred, legb, legr) = {
    let y0 = 40.0
    let y1 = 430.0
    let vmin = 0.05
    let vmax = 1.15
    let xm(t) = bx0 + t / 12 * (bx1 - bx0)
    let ym(v) = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
    draw.line(P(bx0, y0), P(bx1, y0), P(bx1, y1), P(bx0, y1), close: true, stroke: (paint: black, thickness: 1pt))
    draw.content(P((bx0 + bx1) / 2, 20), text(font: sans-font, size: 11pt, weight: "bold", title), anchor: "center", padding: 0pt)
    for t in (0, 2, 4, 6, 8, 10, 12) {
      draw.line(P(xm(t), y1), P(xm(t), y1 + 8), stroke: (paint: black, thickness: 0.7pt))
      draw.content(P(xm(t), y1 + 26), text(font: sans-font, size: 9pt, str(t)), anchor: "center", padding: 0pt)
    }
    draw.content(P((bx0 + bx1) / 2, y1 + 48), text(font: sans-font, size: 10pt, "t"), anchor: "center", padding: 0pt)
    for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
      draw.line(P(bx0, ym(v)), P(bx0 - 8, ym(v)), stroke: (paint: black, thickness: 0.7pt))
      draw.content(P(bx0 - 28, ym(v)), text(font: sans-font, size: 9pt, str(v)), anchor: "center", padding: 0pt)
    }
    draw.content(P(bx0 - 52, (y0 + y1) / 2), text(font: sans-font, size: 10pt, rotate(-90deg, reflow: true, "x(t)")), anchor: "center", padding: 0pt)
    for (f, col) in ((fblack, black), (fred, rgb("#e41a1c"))) {
      let pts = range(241).map(j => {
        let t = j * 12 / 240
        (xm(t), ym(f(t)))
      })
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: 1.2pt))
    }
    for i in range(30) {
      draw.circle(P(xm(xs.at(i)), ym(ys.at(i))), radius: 3.6 * u, fill: white, stroke: (paint: black, thickness: 1pt))
    }
    // 右上角图例
    let lx = bx1 - 188.0
    let ly = y0 + 22.0
    draw.line(P(lx, ly), P(lx + 26, ly), stroke: (paint: black, thickness: 1.3pt))
    draw.content(P(lx + 32, ly), text(font: sans-font, size: 8.5pt, legb), anchor: "west", padding: 0pt)
    draw.line(P(lx, ly + 22), P(lx + 26, ly + 22), stroke: (paint: rgb("#e41a1c"), thickness: 1.3pt))
    draw.content(P(lx + 32, ly + 22), text(font: sans-font, size: 8.5pt, legr), anchor: "west", padding: 0pt)
  }
  let kx = (0.0, 1.5, 2.8, 4.0, 5.5, 7.0, 8.5, 10.0, 11.0, 12.0)
  let ky5 = (0.56, 0.99, 1.08, 1.05, 0.92, 0.96, 0.86, 0.50, 0.40, 0.57)
  let ky7 = (0.60, 1.00, 1.06, 1.04, 0.93, 0.97, 0.82, 0.48, 0.42, 0.60)
  let bxk = (0.0, 2.0, 4.0, 6.0, 8.0, 10.0, 12.0)
  let b5y = (0.86, 1.02, 1.03, 0.96, 0.80, 0.50, 0.18)
  let b6y = (0.87, 1.02, 1.02, 0.95, 0.80, 0.49, 0.17)
  panel(75, 650, "BIC", t => hermite(t, kx, ky5), t => hermite(t, bxk, b5y), "Fourier (5)", "B 样条 (5)")
  panel(780, 1340, "LOOCV", t => hermite(t, kx, ky7), t => hermite(t, bxk, b6y), "傅里叶 (7)", "B 样条 (6)")
})
