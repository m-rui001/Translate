// =====================================================================
// 图 12.44  ZGOUBI 输出：IMAGE 关键词对 5000 条轨道的焦点与束斑尺寸
// 原图：fig_12_43.png（1928×536 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1928, 536, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1928, 536, fill: white, stroke: none)
  mono(0, 6, (
    "Keyword, label(s) :  IMAGE",
    "  RECHERCHE DU POINT DE FOCALISATION HORIZONTAL DE  5000 TRAJECTOIRES  (SUR  5000)",
    "  POINT DE FOCALISATION HORIZONTAL SUR L ORBITE MOYENNE    X =  2.000000E-03 CM    Y =  1.000000E-04 CM",
    "  LARGEUR IMAGE,  A MI-HAUTEUR =  2.000000E-04 CM,  TOTALE =  1.000000E-03 CM",
    "",
    "Keyword, label(s) :  IMAGEZ",
    "  RECHERCHE DU POINT DE FOCALISATION VERTICAL    DE  5000 TRAJECTOIRES  (SUR  5000)",
    "  POINT DE FOCALISATION VERTICAL    SUR L ORBITE MOYENNE    X =  2.000000E-03 CM    Z =  1.000000E-04 CM",
    "  HAUTEUR IMAGE,  A MI-HAUTEUR =  2.000000E-04 CM,  TOTALE =  1.000000E-03 CM",
    "",
    "  COMPARAISON DES POINTS DE FOCALISATION HORIZONTAL ET VERTICAL",
    "  X(H) =  2.000000E-03 CM   X(V) =  2.000000E-03 CM   DELTA X =  0.000000E+00 CM",
  ), size: 8.0pt, lh: 40)
})
