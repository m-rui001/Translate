// tab_2_6  ZGOUBI 输入/输出清单（等宽文本矢量重排）
#set page(width: 15.00cm, height: 16.41cm, margin: 0.08cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 12.00pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "scanTunes.INc.dat file. Tune scan vs. momentum.\n'OBJET'\n15.23683   ! Rigidity(kG.cm) ->   0.4 KeV N2+ (mass=28)\n5\n0.01 0.001  0.01   0.001   0.  .0001\n0. 0.  0.   0.  0. 1.\n'PARTICUL'\n26.082E3 1.60217733E-190. 0. 0.    !uma=.9311->26070.8\n\n\"INCLUDE'\n1\nhalf-ring.inc[half-ring_S:half-ring_E]\n\"INCLUDE'\n1\nhalf-ring.inc[half-ring_S:half-ring_E]\n\n'MATRIX'\n11PRINT       ! Tunes etc. logged in zgoubi.MATRIX.out\n\n\"REBELOTE' ! Change OBJET[D], and repeat 1-turn tracking\n34 1.1 0 1                        ! a total of 34 times\n1\nOBJET 350.996:1.012   !from D=Brho/BORO=0.996 to 1.012\n\n'SYSTEM'\n1\ngnuplot<./gnuplot_MATRIX_Qxy.gnu\n'END'")
