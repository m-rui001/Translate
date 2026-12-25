// 图 12.16　电子商务 ROC 曲线比较
// RandomForestTFIDF / SVM / Logistic / NaiveBayes 四条曲线（各带 AUC）。
#set page(width: 12cm, height: 12cm * 941 / 1068, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1068
#let H = 941
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 80
  let x1 = 1020
  let y0 = 70
  let y1 = 840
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
    (col: rgb("#3a7ab0"), dash: none, name: [RandomForestTFIDF (area = 0.9482)], vals: (0.0, 0.78, 0.92, 0.95, 0.965, 0.975, 0.985, 0.990, 0.995, 1.0)),
    (col: rgb("#e08a2e"), dash: (1pt, 2pt), name: [SVM (area = 0.8246)], vals: (0.0, 0.55, 0.64, 0.70, 0.75, 0.82, 0.88, 0.92, 0.96, 1.0)),
    (col: rgb("#2b9a4a"), dash: (4pt, 2pt), name: [Logistic (area = 0.7044)], vals: (0.0, 0.16, 0.24, 0.34, 0.44, 0.56, 0.70, 0.80, 0.90, 1.0)),
    (col: rgb("#b03a3a"), dash: (5pt, 2pt, 1pt, 2pt), name: [NaiveBayes (area = 0.6732)], vals: (0.0, 0.08, 0.14, 0.22, 0.32, 0.44, 0.60, 0.74, 0.86, 1.0)),
  )
  for c in curves {
    for i in range(1, fpr.len()) {
      let a = P(X(fpr.at(i - 1)), Y(c.vals.at(i - 1)))
      let b = P(X(fpr.at(i)), Y(c.vals.at(i)))
      if c.dash == none { draw.line(a, b, stroke: 1.5pt + c.col) }
      else { draw.line(a, b, stroke: 1.5pt + c.col, dash: c.dash) }
    }
  }

  // 图例（右下角）
  draw.rect(P(590, 690), P(1000, 820), fill: white, stroke: 0.5pt + luma(200))
  for (k, c) in curves.enumerate() {
    let yy = 716 + k * 30
    if c.dash == none { draw.line(P(606, yy), P(648, yy), stroke: 1.5pt + c.col) }
    else { draw.line(P(606, yy), P(648, yy), stroke: 1.5pt + c.col, dash: c.dash) }
    draw.content(P(658, yy), anchor: "west", text(size: 7.6pt, fill: luma(20), c.name))
  }
})
