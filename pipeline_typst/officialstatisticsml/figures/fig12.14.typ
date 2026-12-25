// 图 12.14　调优后神经网络模型的 ROC 曲线
// Train / Validation / Test 三条 ROC 曲线与对角参考线；图例给出各自 AUC。
#set page(width: 12cm, height: 12cm * 918 / 1210, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1210
#let H = 918
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 95
  let x1 = 1115
  let y0 = 70
  let y1 = 822
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = y1 - v * (y1 - y0)

  // 白底绘图区边框与 0.2 网格
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(40))
  let tl = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let v = k * 0.2
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.5pt + luma(45))
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.7pt + luma(45))
    draw.content(P(x0 - 14, Y(v)), anchor: "east", text(size: 8pt, fill: luma(20))[#(tl.at(k))])
    draw.content(P(X(v), y1 + 20), text(size: 8pt, fill: luma(20))[#(tl.at(k))])
  }
  draw.content(P((x0 + x1) / 2, 28), text(size: 9.2pt, fill: luma(15))[Receiver operating characteristic])
  draw.content(P((x0 + x1) / 2, y1 + 55), text(size: 8.6pt, fill: luma(15))[False Positive Rate])
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.6pt, fill: luma(15))[True Positive Rate]))

  // 对角参考线
  draw.line(P(X(0), Y(0)), P(X(1), Y(1)), stroke: 1.2pt + rgb("#e6b23a"), dash: (5pt, 3pt))

  let fpr = (0.0, 0.02, 0.05, 0.10, 0.15, 0.20, 0.30, 0.40, 0.60, 0.80, 1.0)
  let curves = (
    (col: rgb("#3a9a5c"), vals: (0.0, 0.38, 0.69, 0.84, 0.92, 0.96, 0.982, 0.990, 0.996, 0.998, 1.0)),
    (col: rgb("#3a5fa0"), vals: (0.0, 0.34, 0.65, 0.82, 0.905, 0.945, 0.978, 0.987, 0.995, 0.998, 1.0)),
    (col: rgb("#b03a3a"), vals: (0.0, 0.30, 0.61, 0.79, 0.89, 0.932, 0.972, 0.984, 0.994, 0.998, 1.0)),
  )
  for c in curves {
    for i in range(1, fpr.len()) {
      draw.line(P(X(fpr.at(i - 1)), Y(c.vals.at(i - 1))), P(X(fpr.at(i)), Y(c.vals.at(i))), stroke: 1.6pt + c.col)
    }
  }

  // 图例（右下角）
  draw.rect(P(710, 680), P(1100, 812), fill: white, stroke: 0.5pt + luma(200))
  let names = ([Train (area = 0.8660)], [Validation (area = 0.8568)], [Test (area = 0.8614)])
  for (k, c) in curves.enumerate() {
    let yy = 705 + k * 34
    draw.line(P(728, yy), P(768, yy), stroke: 1.6pt + c.col)
    draw.content(P(778, yy), anchor: "west", text(size: 7.8pt, fill: luma(20), names.at(k)))
  }
})
