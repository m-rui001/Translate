// 图 9.34（正文内 FIT 输出小图）FIT 变量与约束状态表（等宽文本矢量重排）
#set page(width: 15cm, height: 3.56cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.4pt, fill: black)
#set par(leading: 0.68em, first-line-indent: 0pt, justify: false)
#raw(block: true, "          FIT  variables   and  constraints  in  good  order,  FIT  will  proceed.
STATUS OF VARIABLES  (Iteration #       1  /     999  max.)
LMNT  VAR  PARAM  MINIMUM       INITIAL            FINAL        MAXIMUM       STEP        NAME     LBL1     LBL2
   4    1      4    0.805         1.01            1.0056333        1.21      1.341E-03    SCALING     -        -
   4    2      8    0.801         1.00            1.0006548        1.20      1.334E-03    SCALING     -        -

STATUS OF CONSTRAINTS  (Target penalty =   1.0000E-10)
TYPE   I   J  LMNT#     DESIRED            WEIGHT          REACHED           KI2        NAME     LBL1       LBL2
  0    7    0    160     6.666000E-01      1.000E+00      6.665979E-01      3.90E-01    MARKER   satCell_E     -
  0    8    0    160     6.041600E-01      1.000E+00      6.041574E-01      6.10E-01    MARKER   satCell_E     -
 Fit reached penalty value     1.13E-11")
