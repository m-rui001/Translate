// =====================================================================
// 图 13.ua（无编号插图）—— GRR 与 SRR 的概括/具体关系（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_13_ua.png（1002×140 px）
//
// 上下蓝色粗横线夹一行蓝色斜体文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let pw = 1002
#let ph = 140
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-bar = rgb("#6FA8DC")
#let c-text = rgb("#24476E")

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 上下蓝色粗横线
  draw.rect(P(2, 3), P(998, 12), fill: c-bar, stroke: none)
  draw.rect(P(2, 128), P(998, 137), fill: c-bar, stroke: none)
  // 引文
  draw.content(
    P(501, 70),
    text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, style: "italic", fill: c-text)[
      A GRR is a generality, and an SRR is a particularity.
    ],
    anchor: "center",
  )
})
