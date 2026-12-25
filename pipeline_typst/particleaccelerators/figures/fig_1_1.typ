// 图 1.1  ZGOUBI 光学序列输入文件示例（等宽代码清单，文本重排为矢量 SVG）
#set page(width: 12cm, height: 12.15cm, margin: 0.25cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 8.6pt, fill: black)
#set par(leading: 0.62em, first-line-indent: 0pt, justify: false)

#raw(block: true, "Title: this is my optical sequence. Particles will be
! pushed through, all the way to 'END'
'OBJET'
a few lines of data define initial particle coordinates (initial
conditions are needed to solve the differential equation of motion!)
'DIPOLE'
a few lines of parameters: field, fringe fields, etc.
                                       ! this is a comment line
'FAISCEAU'                     ! print out local particle coordinates
'QUADRUPO'
a few lines of parameters: field, fringe fields, etc.
'DIPOLE'
a second dipole

                                an empty line, not a problem
'BEND'
another type of dipole, with its own parameters and subtleties
'DRIFT'
drift length
'FAISCEAU'                     ! print out local particle coordinates
'SYSTEM'
2                                       ! 2 commands follow
echo 'this is a system call'
gnuplot < ./gnuplot_ellipses.gnu       ! some gnuplot script
'END'                                ! execution stops here
trash                           ! whatever follows is trash, ignored
more trash")
