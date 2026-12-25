// tab_11_7  ZGOUBI 输入/输出清单（双栏等宽文本矢量重排）
#set page(width: 15.00cm, height: 9.08cm, margin: 0.08cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 6.43pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#grid(columns: (0.3950fr, 0.6050fr), column-gutter: 0.12cm,
  raw(block: true, "'MARKER'   S_linacModule\n'DRIFT'   CAV_UP\n1.41994249041e2\n'DRIFT'\n-88.745\n'CAVITE'\n10         PRINT\n1.7749     422260000.@\n31476190.4762     1.57079632679 +1\n'DRIFT'\n-88.745\n'DRIFT'   CAV_DO\n1.41994249041e2\n'MARKER'   E_linacModule\n\"END'"),
  raw(block: true, "linac.INc.dat file.\n\"MCOBJET'\n55.038075681301d3\n\n299\n2 2 2 2 2 2\n0. 0.  @. @. 0. 1.20257640E+00  1.28269760E+00\n!25mu_mnorm.at19.82Gev1. 120.  6.7337413106e-10 9.\n1. 120.  6.7337413106e-10 9.\n8.  .5e-6 1.\n123456 234567 345678\n\n'PARTICUL'\n@.510998921.60217653e-191.15965218076e-3@.0@.0\n\n'FAISTORE'\nzgoubi.fai  #StartL CAV_DO  #EndL\n\n\n'MARKER'   #StartL\n'FAISCEAU'\n\n'DRIFT'  DltaPhase\n0.\n\n\"INCLUDE'\n\n42 * linacModule.inc[S_linacModule:E_linacModule]\n\n'FAISCEAU'   #EndL\n'\"END'"),
)
