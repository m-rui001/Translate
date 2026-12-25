// 图 14.10　六种检索策略的召回率（按段落切分深柱 / 按页切分浅柱，含误差棒）
// 纵轴 Recall 0–100%；Fuzzy Synonym Search 达到 100%。
#set page(width: 15cm, height: 15cm * 783 / 1201, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1201
#let H = 783
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 85
  let x1 = 1130
  let y0 = 85
  let y1 = 640
  let Y(v) = y1 - v / 100 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + luma(25))
  for k in range(0, 6) {
    let v = k * 20
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.4pt + luma(220))
    draw.content(P(x0 - 12, Y(v)), anchor: "east", text(size: 8.0pt, fill: luma(20))[#v%])
  }
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.4pt, fill: luma(15))[Recall]))

  // 图例
  draw.rect(P(350, 38), P(395, 54), fill: luma(45), stroke: none)
  draw.content(P(402, 46), anchor: "west", text(size: 7.8pt, fill: luma(15))[Split by Paragraph])
  draw.rect(P(610, 38), P(655, 54), fill: luma(135), stroke: none)
  draw.content(P(662, 46), anchor: "west", text(size: 7.8pt, fill: luma(15))[Split by Page])

  let names = ([Judged by LLM], [Exact match], [Fuzzy Match \ (Partial Ratio >= 99%)], [Fuzzy Synonym Search \ (Ratio >=85%)], [Jaccard \ Similarity >= 40%], [Simple Search])
  let para = (62.0, 6.4, 23.0, 99.0, 40.0, 24.0)
  let page = (70.2, 8.8, 25.8, 99.4, 41.2, 23.8)
  let errp = (80, 13, 32, 100, 50, 40)
  let errg = (86, 16, 36, 100, 53, 40)
  for k in range(6) {
    let cx = x0 + 80 + k * 170
    draw.rect(P(cx - 44, Y(para.at(k))), P(cx - 4, y1), fill: luma(45), stroke: none)
    draw.rect(P(cx + 4, Y(page.at(k))), P(cx + 44, y1), fill: luma(135), stroke: none)
    // 误差棒
    draw.line(P(cx - 24, Y(para.at(k))), P(cx - 24, Y(errp.at(k))), stroke: 1.0pt + luma(25))
    draw.line(P(cx - 34, Y(errp.at(k))), P(cx - 14, Y(errp.at(k))), stroke: 1.0pt + luma(25))
    draw.line(P(cx + 24, Y(page.at(k))), P(cx + 24, Y(errg.at(k))), stroke: 1.0pt + luma(25))
    draw.line(P(cx + 14, Y(errg.at(k))), P(cx + 34, Y(errg.at(k))), stroke: 1.0pt + luma(25))
    draw.content(P(cx, y1 + 16), anchor: "north", text(size: 5.8pt, fill: luma(15), names.at(k)))
  }
})
