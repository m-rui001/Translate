// 表 9.18  SATURNE 2 调谐 FIT 输入文件 SatII_FITnuY.INC.dat（等宽文本矢量重排）
#set page(width: 15cm, height: 13.84cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.8pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name:  SatII_FITnuY.INC.dat
'MARKER'    SatII_FITnuY_S                                       ! Just for edition purposes.
'OBJET'
1. * 1e3
5
0.001 0.01 0.001 0.01 0.001 0.0001
0. 0. 0. 0. 0. 1.

'OPTIONS'
1 1
.plt 0                         ! Inhibits possible logging to zgoubi.plt by any optical element.

'SCALING'                              ! Scale field in the following 3 optical elements.
1  3
QUADRUPO                                                              ! Focusing family.
-1     ! This option '-1' causes the field to be ramped in proportion of rigidity increase by CAVITE.
1.0056333   ! (case b, nuY=0.75: 1.0220177)                         ! FIT variable #1.
1
MULTIPOL                                                             ! Defocusing family.
-1
1.0006548   ! (case b, nuY=0.75: 1.0025472)                         ! FIT variable #2.
1
BEND
-1
1.
1

'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]

'FIT'
2                                                                         ! 2 variables:
4 4 0 .2                                           ! vary QUADRUPO scaling coefficient,
4 8 0 .2                                          ! vary MULTIPOL scaling coefficient.
2                                                                        ! 2 constraints:
0.1 7 0 #End 0.6666  1. 0           ! horizontal (fractional) tune (or 0.75, case b),
0.1 8 0 #End 0.60416 1. 0                    ! vertical (fractional) tune, unchanged.

'MARKER'    SatII_FITnuY_E                                        ! Just for edition purposes.
'END'")
