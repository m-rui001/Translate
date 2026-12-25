// 图 10.8　前十个类别预测的准确率与 F1 分数
// 横轴为 K 预测数，纵轴为 Accuracy / F1-Score；蓝线与三角为 Accuracy，橙线与圆点为 F1-Score。
#set page(width: 15cm, height: 15cm * 859 / 1218, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1218
#let H = 859
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let marker(x, y, kind, col) = {
  if kind == "tri" {
    let s = 9.0
    draw.line(P(x, y - s), P(x + s, y + s * 0.85), P(x - s, y + s * 0.85), close: true, fill: col, stroke: none)
  } else {
    draw.circle(P(x, y), radius: 8.0 * u, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 128
  let x1 = 1092
  let y0 = 54
  let y1 = 692
  let ymin = 0.55
  let ymax = 1.0
  let X(k) = x0 + (x1 - x0) * (k - 1) / 9
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)

  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + luma(15))
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + luma(15))
  // 纵轴刻度 0.6..1.0
  let ylabs = ("0.6", "0.7", "0.8", "0.9", "1.0")
  for k in range(0, 5) {
    let v = 0.6 + k * 0.1
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 - 5, yy), stroke: 0.7pt + luma(15))
    draw.content(P(x0 - 9, yy), anchor: "east", text(size: 8.0pt, fill: luma(20))[#(ylabs.at(k))])
  }
  // 横轴刻度 1..10
  for k in range(1, 11) {
    draw.line(P(X(k), y1), P(X(k), y1 + 5), stroke: 0.7pt + luma(15))
    draw.content(P(X(k), y1 + 16), text(size: 8.0pt, fill: luma(20))[#k])
  }
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 55), text(size: 8.6pt, fill: luma(15))[K Predictions])
  draw.content(P(24, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.6pt, fill: luma(15))[Accuracy/F1-Score]))
  // 标题
  draw.content(P((x0 + x1) / 2, 26), text(size: 9.4pt, fill: luma(15))[Top-K Prediction Accuracy])

  // 数据（由原图逐点量取）
  let acc = (0.783, 0.891, 0.930, 0.949, 0.961, 0.967, 0.973, 0.977, 0.980, 0.982)
  let f1 = (0.558, 0.710, 0.766, 0.793, 0.808, 0.824, 0.842, 0.851, 0.860, 0.868)
  let blue = rgb("#3b6fb6")
  let orange = rgb("#e08a2e")
  // 折线
  for (arr, col) in ((acc, blue), (f1, orange)) {
    for i in range(1, arr.len()) {
      draw.line(P(X(i), Y(arr.at(i - 1))), P(X(i + 1), Y(arr.at(i))), stroke: 1.4pt + col)
    }
  }
  // 突出标记（K≈4.5）
  draw.line(P(X(4), Y(acc.at(3))), P(X(5), Y(acc.at(4))), stroke: 1.4pt + blue)
  draw.line(P(X(4), Y(f1.at(3))), P(X(5), Y(f1.at(4))), stroke: 1.4pt + orange)
  marker((X(4) + X(5)) / 2, (Y(acc.at(3)) + Y(acc.at(4))) / 2, "tri", blue)
  marker((X(4) + X(5)) / 2, (Y(f1.at(3)) + Y(f1.at(4))) / 2, "circle", orange)

  // 图例
  draw.rect(P(780, 545), P(1090, 688), fill: white, stroke: 0.7pt + luma(130))
  draw.line(P(805, 586), P(865, 586), stroke: 1.4pt + blue)
  marker(835, 586, "tri", blue)
  draw.content(P(880, 586), anchor: "west", text(size: 8.2pt, fill: luma(15))[Accuracy])
  draw.line(P(805, 640), P(865, 640), stroke: 1.4pt + orange)
  marker(835, 640, "circle", orange)
  draw.content(P(880, 640), anchor: "west", text(size: 8.2pt, fill: luma(15))[F1-Score])
})
