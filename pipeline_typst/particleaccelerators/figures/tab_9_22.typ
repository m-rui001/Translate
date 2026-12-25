// 表 9.23  通过 Gγ = 7 − νZ 自旋共振加速输入文件 Saturne_Gg7-NuZ.INC.dat（等宽文本矢量重排）
#set page(width: 15cm, height: 23.3cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.4pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name: Saturne_Gg7-NuZ.INC.dat
! Acceleration through G.gamma=7-nu_Z in SATURNE 2 Ring.
'MARKER'    SatII_Gg7-NuZ_S                                      ! Just for edition purposes.
'OBJET'
5.01 * 1e3                   ! Reference Brho: about 1,000 turns upstream fo Ggamma=7-nu_Z.
2
4  1
0.    0.    .458  0.   0.   1.        'o'
0.    0.    .458  0.   0.   1.0005    '1'
0.    0.    .458  0.   0.   1.001     '2'
0.    0.    .458  0.   0.   1.00159   '3'                          ! Near longitudinal separatrix.
1 1 1 1
'PARTICUL'
PROTON        ! Necessary data in order to allow acceleration (CAVITE needs to know mass and charge).
'SPNTRK'                                                   ! Set all spins vertical.
3
'OPTIONS'
1 1
.plt 0                        ! Inhibits possible logging to zgoubi.plt by any optical element.
'FAISTORE'
zgoubi.fai
1
'SCALING'                              ! Scale field in the following 3 optical elements, during acceleration.
1  4         ! The field in these magnets must be set for a rigidity of 1 Tm, which is the
QUADRUPO                                                              ! case in their respective INCLUDed files.
-1     ! This option '-1' causes the field to be ramped in proportion of rigidity increase by CAVITE.
5.01                                                ! Initial value of the field scaling factor.
1
MULTIPOL
-1
5.01
1
MULTIPOL DCFT                                                 ! Break 4-periodicity (0 or 5.01).
-1
5.01  ! * 0.  to zero it!
1
BEND
-1
5.01
1

'MULTIPOL'  DCFT  ! Break 4-periodicity: A thin QD quadrupole, with 1/10th of a QD integrated strength.
0
48.6273e-4  10.  0.  -.765533e3  0.  0.  0.  0.  0.  0.  0.  0.
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#40|40|40
1 0. 0. 0.
'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]

'CAVITE'    ! IOPT=2 accounts for RF pahse at particle arrival (use IOPT=3 for constant energy-kick).
2     ! PRINT added here would log RF data to zgoubi.cavite.Out (for post-treatment, plot, debug ...).
105.555614  3.                 ! Length of closed orbit (taken from former TWISS run); harmonic number.
6e3   0.2363176                                         ! Peak voltage; synchronous phase.

'REBELOTE'
6000 0.3 99
'FAISCEAU'

'SYSTEM'
1
gnuplot < ./gnuplot_Zfai_YZD.vs.turn_multiplot.gnu                    ! Produce Y, Z, D vs. turn graphs.
'MARKER'    SatII_Gg7-NuZ_E                                      ! Just for edition purposes.
'END'")
