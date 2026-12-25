// 表 9.8  康奈尔 RCS 环仿真输入文件 ring.INC.dat（等宽文本矢量重排）
#set page(width: 15cm, height: 8.30cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7pt, fill: black)
#set par(leading: 0.65em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1fr, 1fr), column-gutter: 0.3cm,
  col("File: ring.INC.dat.  Cornell RCS ring
'OBJET'
1. *1e3
5
.001 .001 .001 .001 0. .0001
0. 0. 0. 0. 0. 1.

'OPTIONS'
1 1
WRITE OFF

'SCALING'
1  3
MULTIPOL
-1
1.
1
MULTIPOL F_BEND
-1
0.99292280
1
MULTIPOL D_BEND
-1
1.1294084
1"),
  col("'INCLUDE'
1
6 * superCell.inc[superCell_S:superCell_E]

'OPTIONS'
1 1
WRITE ON

!'TWISS'      ! Uncomment to get a TWISS and graphs.
!2  1. 1.
!'SYSTEM'
!1
!gnuplot <./gnuplot_TWISS.gnu
!'END'

'FIT2' ! Set SCALING coefficients for requested tunes.
2
3  8 0 .2
3 12 0 .2
2
0.1 7 0 #End 0.62 1. 0
0.1 8 0 #End 0.82 1. 0

!'MATRIX'
!1 11
'TWISS'
2 1. 1.
'END'"))
