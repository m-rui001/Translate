// 表 9.13  SATURNE 2 单元输入文件 saturneCell.inc（等宽文本矢量重排）
#set page(width: 10.0cm, height: 10.66cm, margin: 0.15cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.8pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name: saturneCell.inc
! SATURNE 2 Cell.
'MARKER'  SatII_CELL.inc_S  ! Just for edition purposes.
'OBJET'
1000.
5
.001 .01 .001 .01 .0 .0001
0. 0. 0. 0. 0. 1.

'MARKER' satCell_S
'INCLUDE'
1
2* saturneHalfArc.inc[sat_HalfArc_S:sat_HalfArc_E]
'INCLUDE'
1
saturneFODO.inc[sat_FODO_S:sat_FODO_E]
'MARKER' satCell_E

'TWISS'
2 1. 1.

'SYSTEM'
1                       ! Produces graphs of the orbits and
gnuplot <./gnuplot_TWISS.gnu         ! optical functions.

'MARKER'   SatII_CELL.inc_E  ! Just for edition purposes.
'END'")
