// 图 8.51  弧区工作点/相位函数随 s 的变化：两段拱形 + 中央平台（matplotlib 风格）
// 原图 709×695 px，单曲线图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 12.25cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Noto Sans SC"), size: 10pt)
#let W = 709
#let H = 695
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let pur = rgb("#7a1fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 85
  let x1 = 680
  let y0 = 30
  let y1 = 620
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.9pt), fill: none)
  let xm(s) = x0 + s / 40 * (x1 - x0)
  let ym(v) = y1 - (v - 38.0) / 1.2 * (y1 - y0)
  for i in (0, 5, 10, 15, 20, 25, 30, 35, 40) {
    draw.line(P(xm(i), y1), P(xm(i), y1 + 7), stroke: 0.7pt)
    draw.content(P(xm(i), y1 + 22), anchor: "center", text(size: 10pt)[#i])
  }
  for i in range(0, 7) {
    let v = 38.0 + i * 0.2
    draw.line(P(x0, ym(v)), P(x0 - 7, ym(v)), stroke: 0.7pt)
    draw.content(P(x0 - 12, ym(v)), anchor: "east", text(size: 10pt)[#calc.round(v, digits: 1)])
  }
  // 分段曲线：两端平台 + 两个拱
  let pts = range(0, 500).map(i => {
    let s = i / 499 * 40
    let v = if s < 3.0 {
      36.85
    } else if s < 9.5 {
      36.85 + (38.99 - 36.85) * calc.sin(calc.pi * (s - 3.0) / 6.5)
    } else if s < 13.0 {
      38.15
    } else if s < 19.0 {
      38.15 + (38.99 - 38.15) * calc.sin(calc.pi * (s - 13.0) / 6.0)
    } else if s < 23.0 {
      38.15
    } else if s < 31.0 {
      38.15 + (38.99 - 38.15) * calc.sin(calc.pi * (s - 23.0) / 8.0)
    } else if s < 37.0 {
      36.85
    } else {
      36.85
    }
    P(xm(s), ym(v))
  })
  draw.line(..pts, stroke: (paint: pur, thickness: 2.2pt))
  draw.content(P(382, 670), anchor: "center", text(size: 12pt)[$s$ (m)])
  draw.content(P(30, 325), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$nu_z$]))
})
