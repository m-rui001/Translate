// tab_14_5  ZGOUBI 输入/输出清单（等宽文本矢量重排）
#set page(width: 15.00cm, height: 6.32cm, margin: 0.08cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 8.25pt, fill: black)
#set par(leading: 0.85em, first-line-indent: 0pt, justify: false)
#raw(block: true, "!A3meterlongsolenoidfieldmap.\nMARKER'  opticalLmntsProbSolenoc_S\n'OBJET\"\n1000.\n!OBJETStyleKOBJ=2\n11\n0.0.0.0.1.0                           !Initial coordinates Yo,To,Zo,Po,Xo,Do\n1\n\"SOLENOID'\n200                          ! Log particle data to zgoubi.plt, every other 1oo steps\n100.  .1  62.8318530718      !length (cm);radius (cm);field (kG);[MODL=1] default\n100. 100.             ! Extent of integration regions upstream and downstream of coil\n5.\n0. 0. 0.\nFAISCEAU'\n'END'")
