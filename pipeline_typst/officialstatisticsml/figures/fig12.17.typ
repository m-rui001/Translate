// 图 12.17　OJA ROC 曲线比较
// RandomForestTFIDF / SVM / Logistic / NaiveBayes 四条曲线（各带 AUC）。
#set page(width: 12cm, height: 12cm * 949 / 1076, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1076
#let H = 949
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 80
  let x1 = 1028
  let y0 = 70
  let y1 = 848
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)

  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(40))
  let tl = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let v = k * 0.2
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.5pt + luma(45))
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.7pt + luma(45))
    draw.content(P(x0 - 12, Y(v)), anchor: "east", text(size: 8pt, fill: luma(20))[#(tl.at(k))])
    draw.content(P(X(v), y1 + 18), text(size: 8pt, fill: luma(20))[#(tl.at(k))])
  }
  draw.content(P((x0 + x1) / 2, 30), text(size: 9.4pt, fill: luma(15))[Receiver operating characteristic])
  draw.content(P((x0 + x1) / 2, y1 + 48), text(size: 8.8pt, fill: luma(15))[False Positive Rate])
  draw.content(P(18, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.8pt, fill: luma(15))[True Positive Rate]))

  draw.line(P(X(0), Y(0)), P(X(1), Y(1)), stroke: 1.2pt + rgb("#e6b23a"), dash: (5pt, 3pt))

  let fpr = (0.0, 0.01, 0.02, 0.05, 0.10, 0.20, 0.40, 0.60, 0.80, 1.0)
  let curves = (
    (col: rgb("#3a7ab0"), dash: none, name: [RandomForestTFIDF (area = 0.8807)], vals: (0.0, 0.68, 0.78, 0.84, 0.87, 0.90, 0.93, 0.955, 0.978, 1.0)),
    (col: rgb("#e08a2e"), dash: (1pt, 2pt), name: [SVM (area = 0.8072)], vals: (0.0, 0.34, 0.50, 0.62, 0.70, 0.78, 0.86, 0.91, 0.96, 1.0)),
    (col: rgb("#2b9a4a"), dash: (4pt, 2pt), name: [Logistic (area = 0.7507)], vals: (0.0, 0.08, 0.18, 0.32, 0.46, 0.60, 0.74, 0.83, 0.92, 1.0)),
    (col: rgb("#b03a3a"), dash: (5pt, 2pt, 1pt, 2pt), name: [NaiveBayes (area = 0.6638)], vals: (0.0, 0.02, 0.07, 0.16, 0.30, 0.46, 0.64, 0.77, 0.88, 1.0)),
  )
  for c in curves {
    for i in range(1, fpr.len()) {
      let a = P(X(fpr.at(i - 1)), Y(c.vals.at(i - 1)))
      let b = P(X(fpr.at(i)), Y(c.vals.at(i)))
      if c.dash == none { draw.line(a, b, stroke: 1.5pt + c.col) }
      else { draw.line(a, b, stroke: 1.5pt + c.col, dash: c.dash) }
    }
  }

  draw.rect(P(590, 700), P(1008, 828), fill: white, stroke: 0.5pt + luma(200))
  for (k, c) in curves.enumerate() {
    let yy = 724 + k * 29
    if c.dash == none { draw.line(P(606, yy), P(648, yy), stroke: 1.5pt + c.col) }
    else { draw.line(P(606, yy), P(648, yy), stroke: 1.5pt + c.col, dash: c.dash) }
    draw.content(P(658, yy), anchor: "west", text(size: 7.6pt, fill: luma(20), c.name))
  }
})
