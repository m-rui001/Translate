// =====================================================================
// 图 4.5 —— 4×4 矩阵 A 与其多线性扩展 f_A 在 {0,1}^4 上的 16 个取值
// 原图：figures/fig4.5.png（1337×765）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1337
#let H = 765
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, pl, txt) = (k.P, k.rect, k.ln, k.pl, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 1.0pt)
  // 左侧 4×4 矩阵
  let xs = (120, 185, 250, 315, 380)
  let ys = (165, 222, 280, 337, 395)
  rect(xs.first(), ys.first(), xs.last(), ys.last(), stroke: lw)
  for x in xs.slice(1, -1) { ln((x, ys.first()), (x, ys.last()), stroke: lw) }
  for y in ys.slice(1, -1) { ln((xs.first(), y), (xs.last(), y), stroke: lw) }
  let mat = ((1, 3, 5, 7), (2, 4, 6, 8), (3, 5, 7, 9), (4, 6, 8, 10))
  for (i, row) in mat.enumerate() {
    for (j, v) in row.enumerate() {
      txt((xs.at(j) + xs.at(j + 1)) / 2, (ys.at(i) + ys.at(i + 1)) / 2, [#v], size: 11pt)
    }
  }
  txt(220, 488, [$A in bb(F)^(4 times 4)$], size: 13pt)
  // 粗黑块箭头
  pl(((405, 255), (585, 255), (585, 240), (602, 265), (585, 290), (585, 275), (405, 275)), fill: ink, stroke: none, close: true)

  // 右侧 16 行取值表
  let tx = (695, 985)
  let ty = 85
  let dy = 40
  let rows = (
    "0,0,0,0", "0,0,0,1", "0,0,1,0", "0,0,1,1",
    "0,1,0,0", "0,1,0,1", "0,1,1,0", "0,1,1,1",
    "1,0,0,0", "1,0,0,1", "1,0,1,0", "1,0,1,1",
    "1,1,0,0", "1,1,0,1", "1,1,1,0", "1,1,1,1",
  )
  let vals = (1, 3, 5, 7, 2, 4, 6, 8, 3, 5, 7, 9, 4, 6, 8, 10)
  rect(tx.first(), ty, tx.last(), ty + 16 * dy, stroke: lw)
  for i in range(1, 16) { ln((tx.first(), ty + i * dy), (tx.last(), ty + i * dy), stroke: lw) }
  for (i, r) in rows.enumerate() {
    txt((tx.first() + tx.last()) / 2, ty + (i + 0.5) * dy,
      [$f_A (#r) = #(vals.at(i))$], size: 9pt)
  }
})
