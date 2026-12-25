// 表 9.9  SATURNE 2 偶极子输运矩阵计算输入文件 saturneBEND.inc（等宽文本矢量重排）
#set page(width: 15cm, height: 12.34cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.4pt, fill: black)
#set par(leading: 0.75em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name:  saturneBEND.inc
! SATURNE bending magnet.
'MARKER'  SatII_BEND.inc_S                                        ! Just for edition purposes.
'OBJET'
1000.                                                                ! 1 T m rigidity.
5
.001 .01 .001 .01 .0 .0001                  ! Allows computation of transport matrix from 13 rays.
0. 0. 0. 0. 0. 1.         ! Initial coordinates of the reference particle (particle #1 of 13).

'OPTIONS'
1 1
.plt 2                                     ! Set IL=2 in optical elements (log stepwise data in zgoubi.plt).

'MARKER' satBEND_S
'BEND'
0
247.30039  0.  1.57776            ! Straight length of the magnet: 2*rho*sin(alpha/2); unused; field.
30. 8. .04276056667
4 .2401  1.8639  -.5572  .3904 0. 0.
30. 8. .04276056667
4 .2401  1.8639  -.5572  .3904 0. 0.
#60|220|60  bend         ! Integration step sizes: 60 steps in fringe field regions, 220 in body.
3 0. -2.1866472E-02 0.     ! Option KPOS=3 computes change of frame such that magnet gets half-bend
!                          in and out tilt (CHANGREF upstream and downstream could be used instead).
'MARKER' satBEND_E

'FIT2'                     ! Find the symmetric orbit arc, by allowing a small YCE offset of the dipole.
1                                                                             ! 1 variable:
5 72 0 [-1,1]                                   ! YCE offset (parameter 72) of BEND (element #4 in sequence).
2 1e-15                      ! 2 constraints to ensure symmetrically positionned trajectory in BEND:
3.1 1 2 #End 0. 1. 0                                                 ! Dinal Y=Y0 (= 0).
3.1 1 3 #End 0. 1. 0                                                 ! Final T=T0 (= 0).

'MATRIX'
1 0                                            ! Compute transport matrix, from OBJET down to here.
'MARKER'  SatII_BEND.inc_E                                       ! Just for edition purposes.
'END'")
