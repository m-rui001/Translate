// =====================================================================
// 图 3.2 —— 5×5 取值表（列 0..4、行 0..4）
// 原图：figures/fig3.2.png（435×418）
// 说明：网格线按像素实测（x=49,122,194,266,339,411；y=50,119,189,258,328,397）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 435
#let H = 418
#let k = kit(W, H, wcm: 9.5)
#let (P, rect, ln, txt) = (k.P, k.rect, k.ln, k.txt)

#set page(width: 9.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11.5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let xs = (49, 122, 194, 266, 339, 411)
  let ys = (50, 119, 189, 258, 328, 397)
  let lw = st(ink, 0.8pt)
  // 外框与 5×5 内部网格
  rect(xs.first(), ys.first(), xs.last(), ys.last(), stroke: lw)
  for x in xs.slice(1, -1) { ln((x, ys.first()), (x, ys.last()), stroke: lw) }
  for y in ys.slice(1, -1) { ln((xs.first(), y), (xs.last(), y), stroke: lw) }

  // 列标题 0..4（位于表格上方）
  let colx = (85.5, 158, 230, 302.5, 375)
  for (j, x) in colx.enumerate() { txt(x, 24, [#j], size: 12.5pt) }
  // 行标题 0..4（位于表格左侧）
  let rowy = (84.5, 154, 223.5, 293, 362.5)
  for (i, y) in rowy.enumerate() { txt(21, y, [#i], size: 12.5pt) }

  // 数据（原图逐格照录）
  let data = (
    (1, 2, 3, 4, 0),
    (1, 4, 2, 0, 3),
    (1, 1, 1, 1, 1),
    (1, 3, 0, 2, 4),
    (1, 0, 4, 3, 2),
  )
  for (i, row) in data.enumerate() {
    for (j, v) in row.enumerate() {
      txt(colx.at(j), rowy.at(i), [#v], size: 12.5pt)
    }
  }
})
