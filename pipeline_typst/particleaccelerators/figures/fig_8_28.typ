// 图 8.28  Zgoubi 拟合迭代（FIT）输出：变量与约束状态表
// 原图 1055×266 px，等宽终端文本
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 3.66cm, margin: 0pt)
#let W = 1055
#let H = 266
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.0pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, " 变量状态  (迭代 #     4 /    999 最大.)")
  L(4, 20, " LMNT VAR PARAM  极小值     初始          最终         极大值       步长      名称    LBL1")
  L(4, 40, "   2   1    30    0.168       0.211      0.21056000       0.253    1.040E-05   OBJET     -")
  L(4, 58, "   2   2    40    0.00        0.00       0.00000000       0.00       0.00      OBJET     -")
  L(4, 76, "   2   3    50   -0.253      -0.210     -0.21040403      -0.168    1.040E-05   OBJET     -")
  L(4, 100, " 约束状态  (目标罚值 =   1.0000E-10)")
  L(4, 118, "TYPE   I   J LMNT#    目标值            权重         达到值          KI2      名称     LBL1")
  L(4, 138, "  3    1   2    12   0.000000E+00   1.000E+00   1.466978E-06   6.70E-01  MARKER   E_SatI_单元")
  L(4, 156, "  3    2   2    12   0.000000E+00   1.000E+00   6.028957E-07   1.13E-01  MARKER   E_SatI_单元")
  L(4, 174, "  3    3   2    12   0.000000E+00   1.000E+00   8.357183E-07   2.17E-01  MARKER   E_SatI_单元")
  L(4, 198, " 拟合达到罚值    3.2139E-12")
})
