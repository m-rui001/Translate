// 图 2.25  gnuplot 命令行片段
#set page(width: 14cm, height: 0.83cm, margin: 0.08cm)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.8pt, fill: black)
#set par(leading: 0.45em, first-line-indent: 0pt, justify: false)
#raw(block: true, "cm2m = 1e-2; mrd2rd = 1e-3
plot './zgoubi.fai' u ($10 *cm2m):($11 *mrd2rd) w p ps .9 pt ; pause 2")
