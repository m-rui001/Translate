// =====================================================================
// 图 14.2 —— 概率向量・系数矩阵・概率向量的展开
// 原图：figures/fig14.2.png（1101×243）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1101
#let H = 243
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 1.0pt)
  // 左侧 1×4 概率向量
  let xs = (10, 168, 323, 455, 518)
  let ys = (85, 195)
  rect(xs.first(), ys.first(), xs.last(), ys.last(), stroke: lw)
  for x in xs.slice(1, -1) { ln((x, ys.first()), (x, ys.last()), stroke: lw) }
  let labs = (
    [$(1 - r_1)(1 - r_2)$], [$(1 - r_1)r_2$], [$r_1(1 - r_2)$], [$r_1 r_2$],
  )
  for (j, t) in labs.enumerate() {
    txt((xs.at(j) + xs.at(j + 1)) / 2, 140, t, size: 12pt)
  }
  txt(530, 140, [$dot.c$], size: 15pt)

  // 中间 4×4 系数矩阵
  let mxs = (535, 592, 648, 704, 760)
  let mys = (10, 65, 120, 175, 228)
  rect(mxs.first(), mys.first(), mxs.last(), mys.last(), stroke: lw)
  for x in mxs.slice(1, -1) { ln((x, mys.first()), (x, mys.last()), stroke: lw) }
  for y in mys.slice(1, -1) { ln((mxs.first(), y), (mxs.last(), y), stroke: lw) }
  let mat = (
    (3, 5, 7, 9),
    (1, 2, 3, 4),
    (2, 4, 6, 8),
    (0, 3, 6, 9),
  )
  for (i, row) in mat.enumerate() {
    for (j, v) in row.enumerate() {
      txt((mxs.at(j) + mxs.at(j + 1)) / 2, (mys.at(i) + mys.at(i + 1)) / 2, [#v], size: 13pt)
    }
  }
  txt(797, 140, [\$dot.c\$], size: 15pt)

  // 右侧 4×1 概率向量
  let rxs = (830, 1035)
  let rys = (10, 65, 120, 175, 228)
  rect(rxs.first(), rys.first(), rxs.last(), rys.last(), stroke: lw)
  for y in rys.slice(1, -1) { ln((rxs.first(), y), (rxs.last(), y), stroke: lw) }
  let rlab = (
    [$(1 - r_3)(1 - r_4)$],
    [$(1 - r_3)r_4$],
    [$r_3(1 - r_4)$],
    [$r_3 r_4$],
  )
  for (i, t) in rlab.enumerate() {
    txt((rxs.first() + rxs.last()) / 2, (rys.at(i) + rys.at(i + 1)) / 2, t, size: 12pt)
  }
})
