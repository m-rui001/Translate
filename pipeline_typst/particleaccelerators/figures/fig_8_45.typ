// 图 8.45  共振跃迁后的多级平台演化：s_z 随 Gγ 逐级下降（含噪声的数值轨迹）
// 原图 1063×748 px，单面板 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 9.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 748
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let dk = rgb("#7a1a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let x1 = 900
  let y0 = 45
  let y1 = 650
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.8pt), fill: none)
  let xm(g) = x0 + (g - 5.95) / 1.35 * (x1 - x0)
  let ym(v) = y1 - (v - 0.55) / 0.45 * (y1 - y0)
  for i in range(0, 6) {
    let g = 6.0 + i * 0.2
    draw.line(P(xm(g), y1), P(xm(g), y1 + 8), stroke: 0.7pt)
    draw.content(P(xm(g), y1 + 22), anchor: "center", text(size: 10pt)[#calc.round(g, digits: 1)])
  }
  for (v, lab) in ((0.6, "0.6"), (0.7, "0.7"), (0.8, "0.8"), (0.9, "0.9"), (1.0, "1.0")) {
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#lab])
  }
  // 阶梯下降曲线：平台 + 下降沿
  let steps = ((6.1, 1.0), (6.33, 0.955), (6.62, 0.915), (6.78, 0.885), (7.18, 0.83), (7.27, 0.80))
  let pts = range(0, 500).map(i => {
    let g = 6.0 + i / 499 * 1.32
    let v = 1.0
    for (gx, val) in steps {
      v = val + (v - val) / (1 + calc.exp((g - gx) * 120))
    }
    let n = 0.0025 * calc.sin(i * 1.9) * calc.sin(i * 0.13) * (1.0 - 0.5 * (g - 6.0))
    P(xm(g), ym(calc.min(1.03, v + n)))
  })
  draw.line(..pts, stroke: (paint: dk, thickness: 0.8pt))
  draw.content(P(505, 700), anchor: "center", text(size: 12pt)[$G dot gamma$])
  draw.content(P(42, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$s_z$]))
  draw.content(P(520, 24), anchor: "center", text(size: 10pt)[Zgoubi / Zpop])
})
