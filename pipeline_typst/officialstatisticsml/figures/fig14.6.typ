// 图 14.6　各检索/匹配策略的召回率与精度（堆叠条形，含误差棒）
// 横轴 5 种策略；每根柱深色为 precision、浅色为 recall（或相反），柱上标注数值；
// 注释“Larger sections: conditional on finding any datasets”指向 Fuzzy Synonym Search 柱。
#set page(width: 15cm, height: 15cm * 783 / 1165, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1165
#let H = 783
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 65
  let x1 = 1080
  let y0 = 55
  let y1 = 640
  let Y(v) = y1 - v / 100 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + luma(25))
  for k in range(0, 6) {
    let v = k * 20
    draw.line(P(x0, Y(v)), P(x0 - 8, Y(v)), stroke: 1.0pt + luma(25))
    draw.content(P(x0 - 12, Y(v)), anchor: "east", text(size: 8.4pt, fill: luma(20))[#v%])
  }
  draw.content(P(30, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Recall]))

  // 五种策略：柱内 lower、upper 分段（百分比）
  let data = (
    (labels: ([Judged by LLM], [Exact match], [Fuzzy Match \ (Partial Ratio >= 99%)], [Fuzzy Synonym Search \ (Ratio >=85%)], [Jaccard \ Similarity >= 40%]),
     lo: (34.02, 12.45, 17.07, 71.43, 20.22),
     hi: (62.04, 17.29, 23.71, 100.0, 28.08),
     err: (72, 25, 32, 82, 37)),
  )
  let d = data.at(0)
  let bw = 110
  for (k, lo) in d.lo.enumerate() {
    let hi = d.hi.at(k)
    let cx = x0 + 85 + k * 190
    let bx1 = cx - bw / 2
    let bx2 = cx + bw / 2
    // 深色下段
    draw.rect(P(bx1, Y(lo)), P(bx2, y1), fill: luma(35), stroke: none)
    // 浅色上段
    draw.rect(P(bx1, Y(hi)), P(bx2, Y(lo)), fill: luma(125), stroke: none)
    // 白色数值
    draw.content(P(cx, Y(lo / 2)), text(size: 8.0pt, fill: white)[#(lo)])
    draw.content(P(cx, Y((lo + hi) / 2)), text(size: 8.0pt, fill: white)[#(hi)])
    // 误差棒
    let e = d.err.at(k)
    draw.line(P(cx, Y(lo)), P(cx, Y(e)), stroke: 1.0pt + luma(25))
    draw.line(P(cx - 5, Y(e)), P(cx + 5, Y(e)), stroke: 1.0pt + luma(25))
    // 横轴标签
    let lab = d.labels.at(k)
    draw.content(P(cx, y1 + 22), anchor: "north", text(size: 6.6pt, fill: luma(15), lab))
  }
  // 注释与箭头
  draw.content(P(520, 150), text(size: 8.2pt, fill: luma(15))[Larger sections:])
  draw.content(P(520, 172), text(size: 8.2pt, fill: luma(15))[conditional on finding any datasets])
  draw.line(P(680, 195), P(510, 300), stroke: 1.0pt + luma(20), mark: (end: "stealth"))
})
