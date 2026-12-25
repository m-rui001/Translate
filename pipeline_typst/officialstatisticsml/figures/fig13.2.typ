// 图 13.2　相对伪偏差绝对值随修订单元数的降低（咨询测试集）
// 上：含缺失值的单元未列入待修订单元清单（n = 24363）；下：含缺失值的单元列入清单（n = 27401）。
#set page(width: 12cm, height: 12cm * 1294 / 1041, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 1294
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#let panel(y0, y1, title, ntxt, ymax, xticks, xtick-labels, decay) = {
  draw.content(P(470, y0 - 78), text(size: 8.2pt, weight: "bold", fill: luma(15), title))
  draw.content(P(60, y0 - 54), anchor: "west", text(size: 6.8pt, fill: luma(25), ntxt))
  draw.content(P(60, y0 - 34), anchor: "west", text(size: 6.8pt, fill: luma(25))[Note: ranks were assigned with consideration of the weights])
  let x0 = 78
  let x1 = 900
  let Y(v) = y1 - v / ymax * (y1 - y0)
  let X(v) = x0 + v * (x1 - x0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(45))
  for k in range(0, 5) {
    let v = k * ymax / 4
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(215))
    draw.content(P(x0 - 8, yy), anchor: "east", text(size: 6.6pt, fill: luma(25))[#(v)])
  }
  for (k, lab) in xticks.enumerate() {
    let xx = X(k / (xticks.len() - 1))
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.4pt + luma(225))
    draw.content(P(xx, y1 + 14), text(size: 6.6pt, fill: luma(25), xtick-labels.at(k)))
  }
  draw.content(P(28, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 7.4pt, fill: luma(20))[pseudobias]))
  draw.content(P((x0 + x1) / 2, y1 + 38), text(size: 7.4pt, fill: luma(20))[$n_"ed"$])
  // 红色衰减曲线
  for i in range(1, 160) {
    let t1 = (i - 1) / 159
    let t2 = i / 159
    let v(t) = ymax * (0.02 + 0.98 * calc.pow(1 - t, decay)) * if t < 0.01 { 1.0 } else { 1.0 }
    let va = if i - 1 == 0 { ymax * 0.98 } else { v(t1) * 0.8 + 0.0 }
    let vb = if i == 1 { ymax * 0.92 } else { v(t2) * 0.8 }
    // 使用分段幂律更贴近原图：前几个点急剧下降，之后长尾靠近 0
    let fa(t) = ymax * (0.006 + 0.994 * calc.pow(1 - t, decay) * if t < 0.05 { 0.25 / (t * 4 + 0.25) } else { 1.0 })
    draw.line(P(X(if i - 1 == 0 { 0.004 } else { t1 }), Y(fa(if i - 1 == 0 { 0.004 } else { t1 }))), P(X(t2), Y(fa(t2))), stroke: 0.8pt + rgb("#c0392b"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(110, 520, [Absolute relative pseudo bias by number of edited units], [n = 24363, subset without missing values in turnover], 0.024, (0, 5000, 10000, 15000, 20000, 25000), ("0", "5000", "10000", "15000", "20000", "25000"), 2.8)
  panel(720, 1130, [Absolute relative pseudo bias by number of edited units], [n = 27401,], 0.032, (0, 10000, 20000), ("0", "10000", "20000"), 1.7)
})
