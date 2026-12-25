// =====================================================================
// 图 13.13  ZGOUBI 输出：IMAGES 关键字给出的水平焦面与 3 条轨迹的像
// 原图：fig_13_13.png（1318×313 px，等宽文本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1318, 313, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1318, 313, fill: white, stroke: none)
  mono(0, 2, (
    " 22 Keyword, label(s) : IMAGES",
    " RECHERCHE DU POINT DE FOCALISATION HORIZONTAL DE     3 TRAJECTOIRES (SUR      3)",
    " POINT DE FOCALISATION HORIZONTAL SUR L ORBITE MOYENNE X= -3.71452E+00 CM  Y= -1.9929E+00 CM  ATAN(Y/X)= 2.821E+01 DEG",
    " DECALAGE DU CENTRE DE GRAVITE EN Y =    6.274219E-02 CM",
    " LARGEUR IMAGE,  A MI-HAUTEUR =   0.104271    CM,   TOTALE =   9.493492E-02 CM",
    "                      .........                      .........",
    "                         TRACE DU FAISCEAU",
    "                           3 TRAJECTOIRES",
    "                     OBJET                                        FAISCEAU",
    "     D       Y(cm)   T(mr)    Z(cm)    P(mr)    S(cm)    D-1     Y(cm)    T(mr)    Z(cm)    P(mr)    S(cm)",
    "O 1  1.0000    0.000    0.000    0.000    0.000   0.0000  0.0000   -1.993    0.001    0.000    0.000   7.139608E+02   1",
    "A 1  1.0000    0.000   20.000    0.000    0.000   0.0000  0.0000   -2.078  -48.459    0.000    0.000   7.292358E+02   2",
    "B 1  1.0000    0.000  -20.000    0.000    0.000   0.0000  0.0000   -1.710   51.063    0.000    0.000   6.991264E+02   3",
  ), size: 6.17pt, lh: 27.0)
})
