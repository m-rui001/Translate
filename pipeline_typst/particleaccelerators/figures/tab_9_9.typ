// 表 9.10  在直轴和偏离中平面 5 cm 的 BEND 上产生磁场的输入文件（等宽文本矢量重排）
#set page(width: 15cm, height: 9.78cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.6pt, fill: black)
#set par(leading: 0.75em, first-line-indent: 0pt, justify: false)
#raw(block: true, "SaturneBEND_field.INC.dat.
! Field in SATURNE bending magnet.
'OBJET'
1000.                                                                         ! 1 T m rigidity.
2
2 1
0. 0. 0. 0. 0. 1. 'o'       ! D=1 here. Could be set to 1e10 for a similar effect to OPTIONS[CONSTY].
0. 0. 5. 0. 0. 1. 'z'
1 1

'OPTIONS'
1 2
.plt 2                                   ! Set IL=2 in optical elements (log stepwise data in zgoubi.plt).
CONSTY  ON                  ! Force particles to maintain their initial Y_0 and Z_0 coodinates.

'MARKER' satBEND_S
'BEND'
0
247.30039  0.  1.57776            ! Straight length of the magnet: 2*rho*sin(alpha/2); unused; field.
20. 8. .04276056667
4 .2401  1.8639  -.5572  .3904 0. 0.
20. 8. .04276056667
4 .2401  1.8639  -.5572  .3904 0. 0.
#60|220|60   bend         ! Integration step sizes: 60 steps in fringe field regions, 220 in body.
1 0. 0. 0.
'MARKER' satBEND_E

'FAISCEAU'
'END'")
