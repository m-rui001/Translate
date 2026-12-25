// 图 10.9　使用数据增强的朴素贝叶斯（MultinomialNB）F1 分数
// 4 种数据增强方法随增强比例（Augmentation Fraction）变化的 F1 曲线；
// 三角/方块/圆/星号标出各方法选定的增强比例点。
#set page(width: 15cm, height: 15cm * 634 / 1185, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1185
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
    // 星号
    for a in range(3) {
      let ang = a * 60deg
      draw.line(P(x - 6 * calc.cos(ang), y - 6 * calc.sin(ang)), P(x + 6 * calc.cos(ang), y + 6 * calc.sin(ang)), stroke: 1.2pt + col)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 78
  let x1 = 1162
  let y0 = 66
  let y1 = 548
  let ymin = 0.275
  let ymax = 0.450
  let xs = (0.0, 0.025, 0.05, 0.075, 0.1, 0.125, 0.150, 0.175, 0.2, 0.300, 0.400, 0.500, 0.600, 0.700, 0.800, 0.900, 1.000)
  let lbl = ("0.0", "0.025", "0.05", "0.075", "0.1", "0.125", "0.150", "0.175", "0.2", "0.300", "0.400", "0.500", "0.600", "0.700", "0.800", "0.900", "1.000")
  let X(i) = x0 + (x1 - x0) * i / 16
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)

  // 灰色绘图区 + 白色网格
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let ylabs = ("0.275", "0.300", "0.325", "0.350", "0.375", "0.400", "0.425", "0.450")
  for k in range(0, 8) {
    let v = 0.275 + k * 0.025
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(245))
    draw.content(P(x0 - 8, yy), anchor: "east", text(size: 6.4pt, fill: luma(40))[#(ylabs.at(k))])
  }
  for i in range(17) {
    draw.line(P(X(i), y0), P(X(i), y1), stroke: 0.5pt + luma(245))
    draw.content(P(X(i), y1 + 14), text(size: 6.0pt, fill: luma(40), rotate(-30deg, reflow: true, lbl.at(i))))
  }
  draw.content(P((x0 + x1) / 2, 618), text(size: 8.0pt, fill: luma(20))[Augmentation Fraction])
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.0pt, fill: luma(20))[F1]))
  draw.content(P((x0 + x1) / 2, 26), text(size: 10pt, fill: luma(15))[MultinomialNB, Trainfraction=0.8])

  // 四种方法曲线（按原图量取的近似点）
  let series = (
    (name: [Synonym Replacement], kind: "square", col: rgb("#e07b39"), vals: (0.278, 0.402, 0.428, 0.440, 0.444, 0.443, 0.439, 0.434, 0.428, 0.402, 0.394, 0.390, 0.387, 0.384, 0.381, 0.379, 0.378)),
    (name: [Random Oversampling], kind: "star", col: rgb("#8d6e63"), vals: (0.278, 0.400, 0.426, 0.440, 0.445, 0.444, 0.440, 0.436, 0.430, 0.405, 0.397, 0.393, 0.390, 0.387, 0.384, 0.382, 0.381)),
    (name: [Random Insertion], kind: "circle", col: rgb("#9b7bbf"), vals: (0.278, 0.398, 0.424, 0.438, 0.442, 0.441, 0.437, 0.432, 0.426, 0.400, 0.392, 0.388, 0.385, 0.382, 0.379, 0.377, 0.375)),
    (name: [Random Deletion], kind: "tri", col: rgb("#3a78b5"), vals: (0.278, 0.405, 0.432, 0.444, 0.448, 0.446, 0.442, 0.438, 0.433, 0.410, 0.402, 0.398, 0.395, 0.392, 0.389, 0.386, 0.384)),
  )
  for s in series {
    for i in range(1, 17) {
      draw.line(P(X(i - 1), Y(s.vals.at(i - 1))), P(X(i), Y(s.vals.at(i))), stroke: 1.3pt + s.col)
    }
  }
  // 选定点标记（x=0.2 附近）
  mark-symbol(X(8), Y(0.420), "square", rgb("#e07b39"))
  mark-symbol(X(8), Y(0.418), "star", rgb("#8d6e63"))
  mark-symbol(X(8), Y(0.414), "circle", rgb("#9b7bbf"))
  mark-symbol(X(8), Y(0.438), "tri", rgb("#3a78b5"))

  // 图例（右上角）
  for (k, s) in series.enumerate() {
    let yy = 78 + k * 26
    let lx = 820
    if s.kind == "star" {
      for a in range(3) { let ang = a * 60deg; draw.line(P(lx - 6 * calc.cos(ang), yy - 6 * calc.sin(ang)), P(lx + 6 * calc.cos(ang), yy + 6 * calc.sin(ang)), stroke: 1.1pt + s.col) }
    } else {
      mark-symbol(lx, yy, s.kind, s.col)
    }
    draw.content(P(lx + 16, yy), anchor: "west", text(size: 7.0pt, fill: luma(20), s.name))
  }
})
