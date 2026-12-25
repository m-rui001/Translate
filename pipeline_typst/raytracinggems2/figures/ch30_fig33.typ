// ============================================================
// 图 30-33：三种光源（平行光、点/聚光、面光源）与波浪表面的
// 入射路径对比（884×170 像素）。蓝色波纹表面，黄色光线。
// ============================================================
#set page(width: 884pt, height: 170pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 12pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(60, 140, 210)
#let yellow = rgb(240, 205, 70)

#let wave(x0, x1, y0) = {
  let pts = ()
  for k in range(41) {
    let t = k / 40
    let x = x0 + t * (x1 - x0)
    pts.push((x, -(y0 + 10 * calc.sin(t * 3 * 3.14))))
  }
  draw.line(..pts, stroke: 1.8pt + blue)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 170), fill: white, stroke: none)

  // (a) 平行光
  wave(24, 240, 104)
  for k in range(4) {
    let x = 66 + k * 42
    draw.line(P(x, 36), P(x - 16, 84), stroke: 1.6pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  }
  draw.content(P(132, 148), anchor: "center", text(size: 12pt)[平行光])

  // (b) 点光/聚光
  wave(280, 500, 104)
  draw.circle(P(400, 42), radius: 5, fill: yellow, stroke: 1pt + rgb(190, 150, 20))
  for k in range(4) {
    let x = 340 + k * 36
    draw.line(P(400, 46), P(x, 88), stroke: 1.6pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  }
  draw.content(P(390, 148), anchor: "center", text(size: 12pt)[点光源或聚光灯])

  // (c) 面光源
  wave(620, 840, 104)
  draw.line(..(P(672, 26), P(760, 26), P(764, 46), P(676, 46)), close: true, fill: rgb(235, 235, 235), stroke: 1.2pt + rgb(120, 120, 120))
  draw.circle(P(690, 36), radius: 4, fill: yellow, stroke: none)
  draw.circle(P(730, 36), radius: 4, fill: yellow, stroke: none)
  for (sx, ex) in ((682, 650), (700, 690), (720, 740), (744, 780), (756, 812)) {
    draw.line(P(sx, 46), P(ex, 90), stroke: 1.6pt + yellow, mark: (end: "stealth", scale: 0.5, fill: yellow))
  }
  draw.content(P(720, 148), anchor: "center", text(size: 12pt)[面光源])

  draw.line(P(14, 156), P(870, 156), stroke: 4pt + rgb(0, 71, 49))
})
