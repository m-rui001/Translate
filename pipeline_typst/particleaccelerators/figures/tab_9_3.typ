// 表 9.4  聚焦（左）与散焦（右）组合功能偶极子仿真输入文件 F_BEND.inc / D_BEND.inc（等宽文本矢量重排）
#set page(width: 15cm, height: 10.52cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 5.7pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1fr, 1fr), column-gutter: 0.25cm,
  col("RCS focusing combined function dipole
! File: F_BEND.inc
'OBJET'
1. *1e3
5
.001 .001 .001 .001 0. .0001
0. 0. 0. 0. 0. 1.

'SCALING'
1 1
MULTIPOL F_BEND
-1
0.98523998
1

'MARKER'  F_BEND_S

'MULTIPOL'  F_BEND
0  .Dip
320.2700 10. 0.1021746 0.0435214 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 10.00 4.0 0.800 0.00 0.00 0.00 0.00 0. 0. 0.
4 .1455  2.2670  -.6395  1.1558  0. 0. 0.
0. 0. 10.00 4.0 0.800 0.00 0.00 0.00 0.00 0. 0. 0.
4 .1455  2.2670  -.6395  1.1558  0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#30|320|30       ! YCE offset found by FIT
3  0.000000000E+00 0.52818473  -1.6362461735E-02

'MARKER'  F_BEND_E

'FIT'
1
4 65 0 [-4.,4.]
2
3.1 1 2 #End 0. 1. 0
3.1 1 3 #End 0. 1. 0

'END'"),
  col("RCS defocusing combined function dipole
! File: D_BEND.inc
'OBJET'
1. *1e3
5
.001 .001 .001 .001 0. .0001
0. 0. 0. 0. 0. 1.

'SCALING'
1 1
MULTIPOL D_BEND
-1
1.1078694
1

'MARKER'  D_BEND_S

'MULTIPOL'  D_BEND
0  .Dip
320.0150 10. 0.1022560 -0.0437325 0. 0. 0. 0. 0. 0. 0. 0.
0. 0. 10.00 4.0 0.800 0.00 0.00 0.00 0.00 0. 0. 0.
4 .1455  2.2670  -.6395  1.1558  0. 0. 0.
0. 0. 10.00 4.0 0.800 0.00 0.00 0.00 0.00 0. 0. 0.
4 .1455  2.2670  -.6395  1.1558  0. 0. 0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#30|320|30       ! YCE offset found by FIT
3  0.000000000E+00 -1.4110319   -1.6362461735E-02

'MARKER'  D_BEND_E

'FIT'
1
4 65 0 [-2.,2.]
2
3.1 1 2 #End 0. 1. 0
3.1 1 3 #End 0. 1. 0

'END'"))
