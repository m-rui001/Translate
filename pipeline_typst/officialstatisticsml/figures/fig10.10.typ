// 图 10.10　使用数据增强的线性支持向量分类器（LinearSVC）F1 分数
// 4 种数据增强方法随增强比例变化的 F1 曲线（纵轴约 0.43–0.505）。
#set page(width: 15cm, height: 15cm * 634 / 1174, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1174
#let H = 634
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let mark-symbol(x, y, kind, col) = {
  if kind == "tri" {
    let s = 6.5
    draw.line(P(x, y - s), P(x + s, y + s * 0.8), P(x - s, y + s * 0.8), close: true, fill: col, stroke: none)
  } else if kind == "square" {
    draw.rect(P(x - 5.5, y - 5.5), P(x + 5.5, y + 5.5), fill: col, stroke: none)
  } else if kind == "circle" {
    draw.circle(P(x, y), radius: 5.8 * u, fill: col, stroke: none)
  } else {
    for a in range(3) { let ang = a * 60deg; draw.line(P(x - 6 * calc.cos(ang), y - 6 * calc.sin(ang)), P(x + 6 * calc.cos(ang), y + 6 * calc.sin(ang)), stroke: 1.2pt + col) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 78
  let x1 = 1150
  let y0 = 66
  let y1 = 548
  let ymin = 0.430
  let ymax = 0.505
  let lbl = ("0.0", "0.025", "0.05", "0.075", "0.1", "0.125", "0.150", "0.175", "0.2", "0.300")
  let X(i) = x0 + (x1 - x0) * i / 9
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)

  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let ylabs = ("0.430", "0.440", "0.450", "0.460", "0.470", "0.480", "0.490", "0.500")
  for k in range(1, 9) {
    let v = 0.43 + k * 0.01
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(245))
    draw.content(P(x0 - 8, yy), anchor: "east", text(size: 6.4pt, fill: luma(40))[#(ylabs.at(k - 1))])
  }
  for i in range(10) {
    draw.line(P(X(i), y0), P(X(i), y1), stroke: 0.5pt + luma(245))
    draw.content(P(X(i), y1 + 14), text(size: 6.2pt, fill: luma(40), rotate(-30deg, reflow: true, lbl.at(i))))
  }
  draw.content(P((x0 + x1) / 2, 618), text(size: 8.0pt, fill: luma(20))[Augmentation Fraction])
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.0pt, fill: luma(20))[F1]))
  draw.content(P((x0 + x1) / 2, 26), text(size: 10pt, fill: luma(15))[LinearSVC, Trainfraction=0.8])

  let series = (
    (name: [Synonym Replacement], kind: "square", col: rgb("#e07b39"), vals: (0.470, 0.503, 0.499, 0.491, 0.486, 0.476, 0.469, 0.463, 0.458, 0.447)),
    (name: [Random Oversampling], kind: "star", col: rgb("#8d6e63"), vals: (0.470, 0.496, 0.499, 0.491, 0.489, 0.480, 0.472, 0.466, 0.460, 0.450)),
    (name: [Random Insertion], kind: "circle", col: rgb("#9b7bbf"), vals: (0.470, 0.489, 0.500, 0.500, 0.495, 0.489, 0.483, 0.476, 0.470, 0.460)),
    (name: [Random Deletion], kind: "tri", col: rgb("#3a78b5"), vals: (0.470, 0.490, 0.482, 0.477, 0.472, 0.464, 0.456, 0.450, 0.444, 0.429)),
  )
  for s in series {
    for i in range(1, 10) {
      draw.line(P(X(i - 1), Y(s.vals.at(i - 1))), P(X(i), Y(s.vals.at(i))), stroke: 1.3pt + s.col)
    }
  }
  mark-symbol(X(4), Y(0.482), "square", rgb("#e07b39"))
  mark-symbol(X(4), Y(0.478), "star", rgb("#8d6e63"))
  mark-symbol(X(4), Y(0.468), "circle", rgb("#9b7bbf"))
  mark-symbol(X(4), Y(0.458), "tri", rgb("#3a78b5"))

  for (k, s) in series.enumerate() {
    let yy = 78 + k * 26
    let lx = 820
    if s.kind == "star" { for a in range(3) { let ang = a * 60deg; draw.line(P(lx - 6 * calc.cos(ang), yy - 6 * calc.sin(ang)), P(lx + 6 * calc.cos(ang), yy + 6 * calc.sin(ang)), stroke: 1.1pt + s.col) } }
    else { mark-symbol(lx, yy, s.kind, s.col) }
    draw.content(P(lx + 16, yy), anchor: "west", text(size: 7.0pt, fill: luma(20), s.name))
  }
})
