// =====================================================================
// 图 13.16  ZGOUBI 输出：水平焦点搜索结果（3 条轨迹）
// 原图：fig_13_16.png（1088×142 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1088, 142, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1088, 142, fill: white, stroke: none)
  mono(0, 2, (
    " RECHERCHE DU POINT DE FOCALISATION HORIZONTAL DE     3 TRAJECTOIRES (SUR      3)",
    " POINT DE FOCALISATION HORIZONTAL SUR L ORBITE MOYENNE X= -1.1143E+02 CM  Y= -5.55146E+01 CM  ATAN(Y/X)=  2.648E+01 DEG",
    " DECALAGE DU CENTRE DE GRAVITE EN Y =   -7.185363E-03 CM",
    " LARGEUR IMAGE,  A MI-HAUTEUR =   1.194944E-02 CM,  TOTALE =   1.102654E-02 CM",
    "                      .........                      .........",
    "                         TRACE DU FAISCEAU",
    "                           3 TRAJECTOIRES",
  ), size: 5.81pt, lh: 19.0)
})
