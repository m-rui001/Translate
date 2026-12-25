// 表 9.15  SATURNE 2 环中 50 MeV → 3 GeV 加速输入文件 SatII_accel.INC.dat（等宽文本矢量重排）
#set page(width: 15cm, height: 19.9cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.4pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name:  SatII_accel.INC.dat
! Acceleration in SATURNE 2 Ring.
'MARKER'   SatII_accel.INC.dat_S                                          ! Just for edition purposes.
'MCOBJET'
1.03527036749193 * 1e3                                    ! Reference Brho: 50 MeV proton.
3                                ! Create a 13 particle set, proper for MATRIX computation.
30
2 2 2 2 2 2                       ! Gaussian densities, horiz., vertic. and long.
0. 0. 0. 0. 1.
-0.062696  15.827646  1e-6  1         ! Periodic alpha_Y, beta_Y, and emittance truncated at 1-sigma;
-0.082216   2.001473  1e-6  1         ! periodic alpha_Z, beta_Z, and emittance truncated at 1-sigma;
0. 1. 1.e-8 1                                        ! Gaussian dp/p, rms 1e-4, truncated at 1-sigma.
123456 234567 345678
'PARTICUL'
PROTON        ! Necessary data in order to allow acceleration (CAVITE needs to know mass and charge).

'OPTIONS'
1 1
.plt 0                            ! Inhibits possible logging to zgoubi.plt by any optical element.

'FAISTORE'
zgoubi.fai
7                                  ! Log every 7 turn  - to save on CPU time and file volume.

'SCALING'                     ! Scale field in the following 3 optical elements, during acceleration.
1  3                 ! The field in these magnets must be set for a rigidity of 1 Tm, which is the
QUADRUPO                                                       ! case in their respective INCLUDed files.
-1    ! This option '-1' causes the field to be ramped in proportion of rigidity increase by CAVITE.
1.03527036749193                                    ! Initial value of the field scaling factor.
1
MULTIPOL
-1
1.03527036749193
1
BEND
-1
1.03527036749193
1

'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]

'CAVITE'   ! IOPT=2 accounts for RF pahse at particle arrival (use IOPT=3 for constant energy-kick).
2    ! PRINT added here would log RF data to zgoubi.cavite.Out (for post-treatment, plot, debug ...).
105.555614  3.                       ! Length of closed orbit (taken from former TWISS run); harmonic number.
1.e6   0.523598775598                                    ! Peak voltage; synchronous phase.

'REBELOTE'
6000 0.3 99

'FAISCEAU'

'SYSTEM'
1
gnuplot < ./gnuplot_Zfai_YZD.vs.turn_multiplot.gnu                    ! Produce Y, Z, D vs. turn graphs.

'MARKER'   SatII_accel.INC.dat_E                                          ! Just for edition purposes.
'END'")
