// 图 9.35（正文内 FIT 输出小图）第 11 次迭代后的 FIT 变量与约束状态表（等宽文本矢量重排）
#set page(width: 15cm, height: 3.60cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas", "Courier New"), size: 7.4pt, fill: black)
#set par(leading: 0.68em, first-line-indent: 0pt, justify: false)
#raw(block: true, "          FIT  variables   and  constraints  in  good  order,  FIT  will  proceed.
STATUS OF VARIABLES  (Iteration #      11  /     999  max.)
LMNT  VAR  PARAM  MINIMUM       INITIAL            FINAL        MAXIMUM       STEP        NAME     LBL1     LBL2
   4    1      4    0.805         1.02            1.0220177        1.21      6.131E-07    SCALING     -        -
   4    2      8    0.801         1.00            1.0025472        1.20      6.101E-07    SCALING     -        -

STATUS OF CONSTRAINTS  (Target penalty =   1.0000E-10)
TYPE   I   J  LMNT#     DESIRED            WEIGHT          REACHED           KI2        NAME     LBL1       LBL2
  0    7    0    160     7.500000E-01      1.000E+00      7.500061E-01      8.10E-01    MARKER   satCell_E     -
  0    8    0    160     6.041600E-01      1.000E+00      6.041629E-01      1.90E-01    MARKER   satCell_E     -
 Fit reached penalty value     4.5228E-11")
