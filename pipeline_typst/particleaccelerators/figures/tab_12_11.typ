// tab_12_11  ZGOUBI 输入/输出清单（等宽文本矢量重排）
#set page(width: 15.00cm, height: 2.91cm, margin: 0.08cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.81pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "set xlabel \"dp/p_treff\" font\"roman,18\";setylabel\"/SymboldfN//Symboldip/N_o\"font           \"roman,18\nset xtics mirror font \"roman,1i\";set ytics mirror font\"roman,11\"\nset key  t r font \"roman,1o\"  ; set key maxcol 1\n\n#MONTECARLOTRACKINGDATA:\nnpass = 1 ; npart = le4 ; nbin = 120 ; dpBin = (2.1 - .1) / nbin\n\nplot  [-1.:1.1] \"zgoubi.HISTo.out'\nu (s10==7 && $1l==3 ? $1-1. : 1/0):(s2/npart/dpBin) w lp ps .4 pt 1o lw 2 lc rgb \"black\" notit; pause 1")
