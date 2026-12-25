// 表 9.20  SATURNE 2 环 SVD 轨道校正输入文件 SatII_RING_SVDOC（等宽文本矢量重排）
#set page(width: 15cm, height: 20.2cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.8pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "File name: saturneRing.inc
! SATURNE 2 Ring.
'MARKER'  SatII_RING_SVDOC_S                                          ! Just for edition purposes.
'OBJET'
1000.
2
1 1                                ! A single particle. Its closed orbit coordinantes will be found by FIT.
0. 0. 0. 0. 0. 1.  'o'
1
'FAISCEAU'
'OPTIONS'
1 1
WRITE ON
'FAISTORE'
zgoubi.fai   none ! all
1
'ERRORS'
0  2 123456   PRINT
MULTIPOL{HDEF} 1 BP A U 0. 1.e5  3  ! Huge field coefficient due to H/VDEF and H/VKIC being thin lens
MULTIPOL{VDEF} 1 BP A U 0. 1.e5  3                  ! of length 1e-5 cm.

'INCLUDE'
1
4 * saturneCell.inc[satCell_S:satCell_E]
'FAISCEAU'  atFIT

'FIT2'                                        ! Find the closed orbit, at each SVDOC loops.
4        ! final (NOT nofinal) is mandatory, that causes store of actual c.o. in zgoubi.SVD.out.
2 30 0 [-3.9,3.9]                    ! vary Y0 coordinate in OBJET (OBJET is element 32, follos MARKER),
2 31 0 [-9,9]                                                                    ! T0,
2 32 0 [-1.9,1.9]                                                                ! Z0,
2 33 0 [-9,9]                                                                    ! P0.
4   1e-10                                                              ! 4 constraints:
3.1 1 2 #End 0. 1. 0                                                           ! Yfinal = Y0,
3.1 1 3 #End 0. 1. 0                                                           ! Tfinal = T0,
3.1 1 4 #End 0. 1. 0                                                           ! Zfinal = Z0,
3.1 1 5 #End 0. 1. 0                                                           ! Pfinal = P0.
'FAISCEAU'   atSVDOC
'DRIFT'                                                        ! just for greater accuracy on coordinates.
0.
'SVDOC'
1  0   zgoubi.SVD.out
PUH{PUH}  PUV{PUV}     ! Names of the 12 PU-H, 12 PU-V families; no PU-HV here (max each =MPULAB/3=1).
CRH{HKIC}  CRV{VKIC}                              ! Name of 12 H- and 12 V-corrector families;
1e-4       1e-4                                                ! kick values for SVD matrix coputation (rad).
1  2  5         ! '1' triggers ERRORS; '2' data are changed prior to that, following 2 lines; 5 trials.
ERRORS   12                                       ! parameter 12 in ERRORS: value of HKIC dipole field: will set H orbit,
ERRORS   22                                       ! parameter 22 in ERRORS: value of VKIC dipole field: will set V orbit.
!
!                                                      step 1: A^-1 is applied to correctors.
!
!              Step 2: when back down to FIT (from here), FIT will get the corrected periodic orbit.
'SYSTEM'
4
gnuplot <./gnuplot_SVDOrbits.gnu
!cp gnuplot_SVDOrbits.eps gnuplot_SVDOrbits_24PUx24COR.eps
sed -i 's0zgoubi.fai none@ zgoubi.fai all @g' zgoubi.FIT.out.dat
sed -i \"s0'SVDOC'@'END'  'SVDOC'@g\" zgoubi.FIT.out.dat
!~/zgoubi/current/zgoubi/zgoubi -in zgoubi.FIT.out.dat
!gnuplot <./gnuplot_zgoubi.fai_YZ.vs.s.gnu
!cp ./gnuplot_zgoubi.fai_YZ.vs.s.eps ./gnuplot_zgoubi.fai_24PUx24COR.eps

'MARKER'  SatII_RING_SVDOC_E   ! Just for edition purposes.
'END'")
