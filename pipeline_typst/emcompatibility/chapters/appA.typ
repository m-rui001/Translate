#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 A　常数]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  为简洁起见，我们将始终用字母 $e$ 表示数字 2.718281828459……\ 
  ——莱昂哈德·欧拉
]

本附录包含 EMC 设计工程师有用的物理与数学常数。

#blist((
  [光速：$c = 1\/sqrt(epsilon_0 mu_0) = 2.998 · 10^8$ m/s $approx 3 · 10^8$ m/s。],
  [欧拉数：$e = 2.718281828459$],
  [圆周率：$pi = 3.141592653589793$],
  [真空介电常数：$epsilon_0 = 8.854 · 10^(-12)$ F/m。],
  [真空磁导率：$mu_0 = 4 pi · 10^(-7)$ H/m $= 12.57 · 10^(-7)$ H/m。],
  [真空本征阻抗：$eta_0 = sqrt(mu_0\/epsilon_0) = 376.7303 thin Omega approx 377 thin Omega$。],
))
