// 表 9.19  固定能量非线性相空间输入文件 SATII_3rdInt.INC.dat（等宽文本矢量重排）
#set page(width: 15cm, height: 18.78cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7pt, fill: black)
#set par(leading: 0.65em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name: SATII_3rdInt.INC.dat  (or SATII_4thInt.INC.dat)
! Acceleration in SATURNE 2 Ring.
'MARKER'   SatII_3rdInt_S                                        ! Just for edition purposes.
'OBJET'
1. * 1e3
2
5 1
.1  0.  0.  0.  0.  1.  'o'
.5  0.  0.  0.  0.  1.  'a'
1.  0.  0.  0.  0.  1.  'b'
2.  0.  0.  0.  0.  1.  'c'
2.  2.  0.  0.  0.  1.  'e'
1 1 1 1 1                     ! '-1' will inhibit tracking of the particle(s) concerned.

'OPTIONS'
1 1
.plt 0                      ! Inhibits possible logging to zgoubi.plt by any optical element.

'FAISTORE'
zgoubi.fai
7                       ! For smaller volume zgoubi.fai: log particle data every 7 passes.

'SCALING'                     ! Scale field in the following 3 optical elements, during acceleration.
1  3         ! The field in these magnets must be set for a rigidity of 1 Tm, which is the
QUADRUPO                                                      ! case in their respective INCLUDed files.
-1    ! This option '-1' causes the field to be ramped in proportion of rigidity increase by CAVITE.
1. *1.0056                       ! Case b, nuY=0.75:  * 1.0220177.
1
MULTIPOL
-1
1. *1.0006548                                              ! Case b, nuY=0.75:  * 1.0025472.
1
BEND
-1
1.
1

'MULTIPOL'                          ! Non-linear thin lens, with sextupole or octupole component.
0
1e-2  10.  0.  0.  1.e1  0.  0.  0.  0.  0.  0.  0.          ! Case b, nuY=0.75:  1e4 octupole component.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6 .1122 6.2671 -1.4982 3.5882 -2.1209 1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#40|4|40
1 0. 0. 0.

'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]

'REBELOTE'
9999 0.3 99

'FAISCEAU'

'SYSTEM'
1
gnuplot < ./gnuplot_Zfai_YZD.vs.turn_multiplot.gnu                    ! Produce Y, Z, D vs. turn graphs.

'MARKER'   SatII_3rdInt_E                                        ! Just for edition purposes.
'END'")
