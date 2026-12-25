// ============================================================
//  图：腹侧被盖区与黑质（VentralTegmentalArea-1024x462）
//  腹侧被盖区（橙色）位于中脑，邻近黑质（绿色）；两者均向下游靶点释放多巴胺。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 462 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1024, 462), fill: white, stroke: none)

  // ---------- 脑正中矢状面基底 ----------
  brain-medial(u)

  // ---------- 高亮：黑质（绿）与腹侧被盖区（橙）----------
  draw.circle(P(561, 254), radius: (9.5 * u, 12 * u), fill: rgb("#82b57c"), stroke: 1.4pt + INK)
  draw.circle(P(549, 271), radius: (10 * u, 12.5 * u), fill: rgb("#e7b773"), stroke: 1.4pt + INK)

  // ---------- 标注与引出箭头 ----------
  T(P(880, 178), [黑质], size: 9.5pt)
  T(P(880, 201), [黑质], size: 9.5pt)
  callout-arrow(u, (828, 189), (578, 250))

  T(P(882, 258), [腹侧], size: 9.5pt)
  T(P(882, 281), [被盖], size: 9.5pt)
  T(P(882, 304), [区], size: 9.5pt)
  callout-arrow(u, (830, 276), (566, 276))
})
