// 表 9.21  Cornell RCS 加速循环输入文件（320 MeV → ~8 GeV，等宽文本矢量重排）
#set page(width: 15cm, height: 12.30cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.1pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#let col(s) = raw(block: true, s)
#grid(columns: (1.07fr, 1fr), column-gutter: 0.2cm,
  col("Cornell RCS. Track w/o SR, 320 MeV to ~7 GeV.
'MCOBJET'
1.0674037436922512 * 1E3              ! 320 MeV.
3
1
                      ! Just 1 particle.
2 2 2 2  1 1
0. 0. 0. 0. 1.
0.089591    23.410413    25.e-6  3.
-0.145912    6.924692    25.e-6  3.
0.         1e-6         0.      1
123456 234567 345678
'PARTICUL'
POSITRON

! Uncomment to get spins tracked.
! 'SPNTRK'
!3

'FAISTORE'
zgoubi.fai
1

! Uncomment to account for SR loss.
!'SRLOSS'
!1
!MULTIPOL
!0 123456

'SCALING'
1  3
MULTIPOL
-1
1.0674037436922512
1
MULTIPOL F_BEND
-1
0.99292280 * 1.0674037436922512
1
MULTIPOL D_BEND
-1
1.1294084 * 1.0674037436922512
1"),
  col("'INCLUDE'
1
6 * superCell.inc[superCell_S:superCell_E]

'FAISCEAU'
'SRPRNT'

! Comment when accounting for SR loss.
'CAVITE'
2
786.9469435  1800
6e6   2.61799387799                  ! DE = 3MV/turn.

! Uncomment to account for SR loss.
! 'CAVITE'
!11     CornellSynch
!786.9469435  1800
!0. 1.0471975512 9.48145321E-6

'FAISCEAU'
'SRPRNT'
'REBELOTE'
3000 0.2 99

'SYSTEM'
1
gnuplot < ./gnuplot_Zfai_phaseSpaces_multiplot.gnu
!                                  A gnuplot script found in
!                                  zgoubi-code/toolbox/gnuplotFiles/.
'END'"))
