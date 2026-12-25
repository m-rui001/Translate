// 表 9.12  SATURNE 2 FODO 单元输入文件 saturneFODO.inc（等宽文本矢量重排）
#set page(width: 15cm, height: 13.76cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 5.6pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1.06fr, 1fr), column-gutter: 0.2cm,
  col("File name: saturneFODO.inc
! SATURNE 2 FODO.
'MARKER'   SatII_FODO.inc_S          ! Just for edition purposes.
'OBJET'
1000.                                                          ! 1 T m rigidity.
5                    ! Allows computation of transport matrix from 13 rays.
.001 .01 .001 .01 .0 .0001
0. 0. 0. 0. 0. 1.

'MARKER' sat_FODO_S
'MARKER'     PUH
'MULTIPOL'         HDEF
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10     ! Quad
1 0. 0. 0.
'MULTIPOL'         HKIC
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10     ! Quad
1 0. 0. 0.
'QUADRUPO'    Half_QF
0
23.3615 10. .763695                              ! Half a QF quad.
0. 0.                                ! Hard-edge entrance field model.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0.                                 ! Hard-edge exit field model.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.                                                ! Integration step size.
1 0. 0. 0.
'ESL'         LSS_up
392.148
'MARKER'      PUV"),
  col("'MULTIPOL'          VDEF
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.57079632679 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10       ! Quad
1 0. 0. 0.
'MULTIPOL'         VKIC
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.57079632679 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10       ! Quad
1 0. 0. 0.
'MULTIPOL'          QD
0
48.6273 10. 0. -.765533 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
1.
1 0. 0. 0.
'ESL'          LSS_dw
392.148
'QUADRUPO'    Half_QF
0
23.3615 10. .763695
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.
1 0. 0. 0.
'MARKER' sat_FODO_E

'FAISCEAU'
'MATRIX'
1 0       ! Compute transport matrix, from OBJET down to here.

'MARKER'    SatII_FODO.inc_E
'END'"))
