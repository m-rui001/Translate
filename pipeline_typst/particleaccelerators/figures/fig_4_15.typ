// 图 4.15  ZGOUBI 输出列表：FIT 优化变量状态与惩罚函数值
#set page(width: 13cm, height: 3.60cm, margin: 0.12cm)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 5.0pt, fill: black)
#set par(leading: 0.45em, first-line-indent: 0pt, justify: false)
#raw(block: true, " 6 Keyword, label(s) : FIT
STATUS OF VARIABLES (iteration # 249 / 199 max ) :
  i  NAME    STEP    VALUE
  1   B0      1.38E-07  15.1
  2   38      3.121042  45.967274
STATUS OF CONSTRAINTS (Target penalty = 1.9996E-03)
  i  TYPE           value         Target   penalty    WEIGHT    LEAST-SQUARES       XI2   NAME
  1  2      9.068950E-02   9.108930E-02   1.00E-04   1.000000   0   0   0.0000E+00   KOBJ 5
  2  2      1.999295E+05   1.999295E+05   0.00E+00   1.000000   0   0   0.0000E+00   ORBIT
  |Fit reached penalty value
  1.1548E-08")
