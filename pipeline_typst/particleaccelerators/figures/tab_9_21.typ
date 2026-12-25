// 表 9.22  一对偶极子仿真输入文件 LEP MINI WIGGLER（等宽文本矢量重排）
#set page(width: 15cm, height: 11.06cm, margin: 0.1cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.4pt, fill: black)
#set par(leading: 0.65em, first-line-indent: 0pt, justify: false)
#raw(block: true, "LEP MINI WIGGLER
'OBJET'
150103.8428                                                                   Rigidity(kG.cm) - 45 GeV electrons.
2
1  1                                                                                                       ! Defines a single electron.
0.   0.4  0.  0.  0.  1.  'O'    ! Initial coordinates of electron. Incidence is half the dipole bend angle.
1
'MULTIPOL'                                                                                                       ! First dipole.
2                                ! IL=2 logs stepwise particle data in zgoubi.plt, for further plotting.
52.602  10.  2.282861  0.  0.  0.  0.  0.  0.  0.  0.  0.               ! Length(cm), field(kG).
10. 10. 0. 0. 0. .0 .0 0. 0. 0. 0. 0.                                             ! Entrance fringe field.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723                                     ! Enge coefficients.
10. 10. 0. 0. 0. .0 .0 0. 0. 0. 0. 0.                                             ! Entrance fringe field.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#200|1000|200                                    ! 1000 steps in body, 200 in end fields if any.
1  0.  0.  0.
'FAISCEAU'
! 'END'
'ESL'
23.098  split 10 2               ! Distance d. DRIFT[split,IL=2] causes log of particle data to zgoubi.plt.
'MULTIPOL'                                                                                                       ! Second dipole.
2                                ! IL=2 logs stepwise particle data in zgoubi.plt, for further plotting.
52.602  10.  -2.282861  0.  0.  .0  .0  0.  0.  0.  0.  0.
10. 10. 0. 0. 0. .0 .0 0. 0. 0. 0. 0.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723
10. 10. 0. 0. 0. .0 .0 0. 0. 0. 0. 0.
6   .1122  6.2671  -1.4982  3.5882  -2.1209  1.723
0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0. 0.
#200|1000|200                                    ! 1000 steps in body, 200 in end fields if any.
1  0.  0.  0.
'FAISCEAU'
'END'")
