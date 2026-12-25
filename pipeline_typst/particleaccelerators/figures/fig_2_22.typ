// 图 2.22  ZGOUBI 输出列表：SPINPRT 打印的自旋分量、角度与自旋传递矩阵
#set page(width: 14cm, height: 5.57cm, margin: 0.15cm)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 4.9pt, fill: black)
#set par(leading: 0.42em, first-line-indent: 0pt, justify: false)
#raw(block: true, "  10 Keyword, label(s):  SPINPRT     PRINT        MATRIX                         IPASS= 1001
                             -- 1 GROUPS OF MOMENTA FOLLOW  --
         Momentum group #1 (D=  1.377085E+00; particles 1 to 3 :
                                                             Spin components of the  3 particles, spin angles :
        INITIAL                             FINAL                          ---- angles ----
   SX   SY   SZ |S|          SX      SY      SZ ||    GAMMA   |Si.Sf|  (Z.SE.yz) (Z.SF)  (SE.yz : projection of SF on YZ plane)
 1 1.  0.  1.   0.  1.       0.942706 -0.333625  0.  1.      2.1184  19.489   90.000  90.000  1
 0 1   0.  1.   0.  1.       0.333625  0.942706  0.  1.      2.1184  19.489   90.000  90.000  2
 0 1   0.  1.   0.  1.      -0.000000  0.000000  1.  1.      2.1184   0.000    0.000   0.000  3

                                                             Spin transfer matrix, momentum group # 1 :
                                                            0.942706  0.333625   -2.040746E-17
                                                           -0.333625  0.942706    3.567997E-18
                                                            2.042861E-17  3.571694E-18   1.00000")
