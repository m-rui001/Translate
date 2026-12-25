// 表 9.14  SATURNE 2 环输入文件 saturneRing.inc（等宽文本矢量重排）
#set page(width: 9.6cm, height: 13.16cm, margin: 0.15cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 8.2pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name: saturneRing.inc
! SATURNE 2 Ring.
'MARKER'  SatII_RING.inc_S  ! Just for edition purposes.
'OBJET'
1000.
5 ! Define a 13-particle sample for MATRIX computation.
.001 .01 .001 .01 .0 .0001          ! Coordinate sampling.
0. 0. 0. 0. 0. 1.                  ! Reference particle (#1).

'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]

'FIT2'          ! Find initial coordinates (at OBJET) of
4                             ! the closed orbit.
2 30  0  [-1.,1.]
2 31  0  [-10.,10.]
2 32  0  [-1.,1.]
2 33  0  [-10.,10.]
4   1e-15
3.1 1 2 #End 0. 1. 0
3.1 1 3 #End 0. 1. 0
3.1 1 4 #End 0. 1. 0
3.1 1 5 #End 0. 1. 0

'TWISS'
2 1. 1.

'SYSTEM'
1
gnuplot <./gnuplot_TWISS.gnu

'MARKER'  SatII_RING.inc_E  ! Just for edition purposes.
'END'")
