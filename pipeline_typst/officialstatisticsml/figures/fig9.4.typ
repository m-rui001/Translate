// 图 9.4　在“合同类型”任务上训练 SteA-BERT 与 gBERT 的比较
// 横轴 Epochs 1–10，纵轴 F1 Score Weighted；四条曲线分别对应两种模型的全量训练与 1000 子样本训练。
#set page(width: 15cm, height: 15cm * 782 / 1055, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 782
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 90
  let x1 = 970
  let y0 = 45
  let y1 = 650
  let Y(v) = y1 - v * (y1 - y0)
  let X(e) = x0 + (e - 1) / 9 * (x1 - x0)

  // 网格与刻度
  let ylabs = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let v = k * 0.2
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(190))
    draw.content(P(x0 - 12, yy), anchor: "east", text(size: 7.8pt, fill: luma(20))[#(ylabs.at(k))])
  }
  for e in range(1, 11) {
    draw.line(P(X(e), y0), P(X(e), y1), stroke: 0.4pt + luma(215))
    if calc.rem(e, 2) == 0 { draw.content(P(X(e), y1 + 20), text(size: 7.8pt, fill: luma(20))[#e]) }
  }
  // 边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + luma(40))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 60), text(size: 8.8pt, fill: luma(15))[Epochs])
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 8.8pt, fill: luma(15))[F1 Score Weighted]))
  draw.content(P((x0 + x1) / 2, 22), text(size: 9.6pt, fill: luma(15))[Comparison of gBERT and SteA-BERT for Contract Type])

  // 四条曲线
  let series = (
    (name: [gBERT_1000], dash: none, pts: ((2, 0.0), (3, 0.41), (4, 0.715), (5, 0.745), (6, 0.752), (7, 0.755), (8, 0.786), (9, 0.805), (10, 0.795))),
    (name: [SteA-BERT_1000], dash: (5pt, 3pt), pts: ((1, 0.0), (2, 0.45), (3, 0.782), (4, 0.800), (5, 0.820), (6, 0.830), (7, 0.830), (8, 0.834), (9, 0.834), (10, 0.835))),
    (name: [gBERT_full], dash: (5pt, 3pt), pts: ((1, 0.705), (2, 0.790), (3, 0.840), (4, 0.820), (5, 0.823), (6, 0.827), (7, 0.828), (8, 0.837), (9, 0.840), (10, 0.840))),
    (name: [SteA-BERT_full], dash: (1pt, 2pt), pts: ((1, 0.810), (2, 0.832), (3, 0.848), (4, 0.842), (5, 0.842), (6, 0.844), (7, 0.842), (8, 0.846), (9, 0.840), (10, 0.842))),
  )
  // 第三条曲线实际为点划线
  for (si, s) in series.enumerate() {
    for i in range(1, s.pts.len()) {
      let (e1, v1) = s.pts.at(i - 1)
      let (e2, v2) = s.pts.at(i)
      let d = if si == 2 { (6pt, 2pt, 1pt, 2pt) } else { s.dash }
      if d == none { draw.line(P(X(e1), Y(v1)), P(X(e2), Y(v2)), stroke: 1.4pt + luma(10)) }
      else { draw.line(P(X(e1), Y(v1)), P(X(e2), Y(v2)), stroke: 1.3pt + luma(10), dash: d) }
    }
    for (e, v) in s.pts {
      draw.circle(P(X(e), Y(v)), radius: 4.2 * u, fill: luma(10), stroke: none)
    }
  }

  // 图例（右下角）
  draw.rect(P(700, 505), P(960, 640), fill: white, stroke: 0.7pt + luma(120))
  for (k, s) in series.enumerate() {
    let yy = 530 + k * 28
    let d = if k == 2 { (6pt, 2pt, 1pt, 2pt) } else { s.dash }
    if d == none { draw.line(P(720, yy), P(790, yy), stroke: 1.4pt + luma(10)) }
    else { draw.line(P(720, yy), P(790, yy), stroke: 1.3pt + luma(10), dash: d) }
    draw.circle(P(755, yy), radius: 3.5 * u, fill: luma(10), stroke: none)
    draw.content(P(800, yy), anchor: "west", text(size: 7.6pt, fill: luma(15), s.name))
  }
})
