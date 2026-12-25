// =====================================================================
// 图 29.2 —— 含健康概念与学校/学生/教育标题的期刊文章数柱状图
// 原图 1004×950 px；数据严格照录原表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 13.0
#let PW = 1004
#let PH = 950
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(502, 70), block(width: 720 * U * 1cm, align(center, text(size: 9pt)[包括健康在内的期刊文章数量\\ 与学校、学生和\\ 职称教育])), anchor: "center")
  let cx = (82, 205, 328, 451, 574, 760)
  let x0 = 130
  let x1 = 940
  let y0 = 610
  let ymax = 35000
  let yh = 420
  let yv(v) = y0 - v / ymax * yh
  // 坐标轴与刻度
  draw.line(P(x0, y0), P(x1 + 30, y0), stroke: stroke(thickness: 0.8pt))
  draw.line(P(x0, y0), P(x0, y0 - yh - 10), stroke: stroke(thickness: 0.8pt))
  for v in range(0, 35001, step: 5000) {
    let y = yv(v)
    draw.line(P(x0 - 5, y), P(x1, y), stroke: stroke(paint: rgb("#CCC"), thickness: 0.4pt))
    draw.content(P(x0 - 12, y), text(size: 7pt)[#v], anchor: "east")
  }
  let concepts = ([的感觉\\ 连贯性], [福祉], [自我\\ 功效], [的质量\\ 生活], [健康\\ 识字能力])
  let vals = ((247, 2150, 8599, 12371, 1800), (349, 2005, 17675, 10333, 1583), (358, 2911, 15563, 29293, 6254))
  let cols = (rgb("#4472C4"), rgb("#ED7D31"), rgb("#A5A5A5"))
  let bw = 34
  for i in range(0, 5) {
    let base = x0 + 60 + i * 155
    for j in range(0, 3) {
      let v = vals.at(j).at(i)
      let x = base + j * (bw + 4)
      draw.rect(P(x, yv(v)), P(x + bw, y0), fill: cols.at(j), stroke: none)
    }
  }
  // 概念标签
  for (i, c) in concepts.enumerate() {
    let x = x0 + 60 + i * 155 + 55
    draw.content(P(x, y0 + 28), block(width: 110 * U * 1cm, align(center, text(size: 7.5pt, c))), anchor: "center")
  }
  // 图例
  let leg = ((rgb("#4472C4"), [学校]), (rgb("#ED7D31"), [学生]), (rgb("#A5A5A5"), [教育]))
  for (i, it) in leg.enumerate() {
    draw.rect(P(360 + i * 80, 760), P(374 + i * 80, 772), fill: it.at(0), stroke: none)
    draw.content(P(380 + i * 80, 766), text(size: 7.5pt, it.at(1)), anchor: "west")
  }
  // 数据表
  let rows = (
    ([学校], [247], [2,150], [8,599], [12,371], [1,800], rgb("#4472C4")),
    ([学生], [349], [2,005], [17,675], [10,333], [1,583], rgb("#ED7D31")),
    ([教育], [358], [2,911], [15,563], [29,293], [6,254], rgb("#A5A5A5")),
  )
  for (j, r) in rows.enumerate() {
    let y = 800 + j * 34
    draw.rect(P(150, y), P(930, y + 28), fill: rgb("#F2F2F2"), stroke: stroke(paint: rgb("#CCC"), thickness: 0.4pt))
    draw.rect(P(150, y), P(222, y + 28), fill: r.at(6), stroke: none)
    draw.content(P(186, y + 14), text(size: 7.5pt, fill: white, weight: "bold", r.at(0)), anchor: "center")
    for i in range(0, 5) {
      draw.content(P(260 + i * 145, y + 14), text(size: 7.5pt, r.at(i + 1)), anchor: "center")
    }
  }
  // 表头（概念名）
  for (i, c) in concepts.enumerate() {
    draw.content(P(260 + i * 145, 775), text(size: 7pt, c), anchor: "center")
  }
})
