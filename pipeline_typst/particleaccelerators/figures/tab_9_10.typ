// 表 9.11  SATURNE 2 半弧输入文件 saturneHalfArc.inc（等宽文本矢量重排）
#set page(width: 15cm, height: 15.75cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 5.4pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1.08fr, 1fr), column-gutter: 0.2cm,
  col("File name: saturneHalfArc.inc
! SATURNE 2 half arc.
'MARKER'        SatII_HalfArc.inc_S   ! Just for edition purposes.
'OBJET'
1000.
5
.001 .01 .001 .01 .0 .0001
0. 0. 0. 0. 0. 1.

'MARKER' sat_HalfArc_S
'MARKER'     PUH           ! Provision for further SVDOC simulations.
'MULTIPOL'        HDEF    ! Provision for further SVDOC simulations.
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10     ! Quad
1 0. 0. 0.
'MULTIPOL'        HKIC      ! Provision for further SVDOC simulations.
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
0                    ! A trick here: with pole tip radius 10cm, the field value
23.3615 10. .763695           ! in kG identifies with gradient in T/m.
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.
1 0. 0. 0.
'ESL'
71.6256

'INCLUDE'
1
saturneBEND.inc[satBEND_S:satBEND_E]

'ESL'
71.6256
'MARKER'   PUV              ! For SVDOC simulations."),
  col("'MULTIPOL'        VDEF
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.57079632679 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10     ! Quad
1 0. 0. 0.
'MULTIPOL'        VKIC
0
1e-3 10. 0.  0. 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.57079632679 0. 0. 0. 0. 0. 0. 0. 0. 0.
#10|3|10     ! Quad
1 0. 0. 0.
'MULTIPOL'        QD
0
48.6273 10. 0. -.765533 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
1.
1 0. 0. 0.
'ESL'
71.6256

'INCLUDE'
1
saturneBEND.inc[satBEND_S:satBEND_E]

'ESL'
71.6256
'QUADRUPO'
0
23.3615 10. .763695
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
1.
1 0. 0. 0.
'MARKER' sat_HalfArc_E

'FAISCEAU'
'MATRIX'
1 0

'MARKER'    SatII_HalfArc.inc_E
'END'"))
