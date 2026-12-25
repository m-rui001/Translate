// =====================================================================
// 图 13.14  ZGOUBI 输出：SEARCH 关键字进行水平焦点搜索
// 原图：fig_13_14.png（1056×80 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1056, 80, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1056, 80, fill: white, stroke: none)
  mono(0, 4, (
    " 22 Keyword, label(s) :  SEARCH   IPASS= 1",
    " RECHERCHE DU POINT DE FOCALISATION HORIZONTAL DE     3 TRAJECTOIRES (SUR      3)",
  ), size: 8.00pt, lh: 34.0)
})
