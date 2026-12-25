// =====================================================================
// 图 12.39  ZGOUBI 输出：IMAGE / IMAGEZ 关键词搜索水平与垂直焦点
// 原图：fig_12_38.png（1800×402 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1800, 402, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1800, 402, fill: white, stroke: none)
  mono(0, 4, (
    "Keyword, label(s) :  IMAGE",
    "  RECHERCHE DU POINT DE FOCALISATION HORIZONTAL DE  10000 TRAJECTOIRES  (SUR  10000)",
    "  POINT DE FOCALISATION HORIZONTAL SUR L ORBITE MOYENNE    X = -4.669011E-03 CM    Y =  2.017584E-05 CM",
    "  LARGEUR IMAGE,  A MI-HAUTEUR =  3.363129E-04 CM,  TOTALE =  1.606970E-03 CM",
    "",
    "",
    "Keyword, label(s) :  IMAGEZ",
    "  RECHERCHE DU POINT DE FOCALISATION VERTICAL    DE  10000 TRAJECTOIRES  (SUR  10000)",
    "  POINT DE FOCALISATION VERTICAL    SUR L ORBITE MOYENNE    X = -1.316689E-03 CM    Z = -1.060501E-04 CM",
    "  HAUTEUR IMAGE,  A MI-HAUTEUR =  3.103773E-04 CM,  TOTALE =  1.311241E-03 CM",
  ), size: 8.6pt, lh: 40)
})
