// ============================================================
//  图：正中矢状切面中的垂体（HypothalamusPituitary-1024x462）
//  垂体（绿色）位于下丘脑（蓝色）正下方；丘脑为橙色。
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

  // ---------- 高亮：丘脑（橙）、下丘脑（蓝）、垂体（绿）----------
  draw.circle(P(579, 219), radius: (33 * u, 19 * u), fill: rgb("#e7b773"), stroke: 1.6pt + INK)
  let hypo = (P(520, 255), P(528, 238), P(548, 229), P(574, 227), P(596, 240),
              P(598, 258), P(585, 274), P(565, 282), P(548, 288), P(534, 280), P(525, 268))
  draw.line(..hypo, close: true, fill: rgb("#8789a8"), stroke: 1.5pt + INK)
  // 垂体：下丘脑下方的小绿色椭圆（带短柄）
  draw.line(P(534, 276), P(534, 282), stroke: 4.2pt + rgb("#82b57c"))
  draw.circle(P(534, 289), radius: (6 * u, 11 * u), fill: rgb("#82b57c"), stroke: 1.4pt + INK)

  // ---------- 标注与引出箭头 ----------
  T(P(268, 213), [丘脑], size: 9.5pt, anchor: "east")
  callout-arrow(u, (276, 216), (542, 216))
  T(P(268, 256), [下丘脑], size: 9.5pt, anchor: "east")
  callout-arrow(u, (276, 256), (526, 256))
  T(P(268, 296), [垂体], size: 9.5pt, anchor: "east")
  callout-arrow(u, (276, 296), (524, 296))
})
