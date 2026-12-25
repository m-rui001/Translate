// =====================================================================
// 图 12.35  gnuplot 脚本（读取 ZGOUBI 矩阵输出并作图，等宽文本）
// 原图：fig_12_34.png（984×184 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(984, 184, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Courier New"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 984, 184, fill: white, stroke: none)
  mono(0, 4, (
    "ip1=1; ip2=1; ip3=1; ip4=1; ip5=1; ip6=1",
    "\"zgoubi.MATRIX.out\" u ($0/100):($1):($2):($3):($4):($5):($6) w lp lt 1 lc rgb 'black' t \"Matrix elements\"",
    "",
    "gnuplot> set terminal postscript enhanced color 'Helvetica' 12",
    "gnuplot> set output \"matrix.ps\"",
    "gnuplot> plot \"zgoubi.MATRIX.out\" u 1:2 w l",
  ), size: 10pt, lh: 28)
})
