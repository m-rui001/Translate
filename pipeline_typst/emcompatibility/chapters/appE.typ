#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 E　麦克斯韦方程与洛伦兹力定律]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  狭义相对论的起源归功于麦克斯韦电磁场方程。\ 
  ——阿尔伯特·爱因斯坦
]

本附录给出麦克斯韦方程与洛伦兹力定律。这些公式是经典电磁学的基础。

#h2[E.1　电场的高斯定律]

电场线从正电荷发出并汇聚到负电荷；电荷是电场的源。任意闭合表面向外的电通量 $Phi_E$ [Vm] 与表面 $A$ [m²] 内包围的总电荷 $q$ [C] 成正比 [1]：

#eqn("E.1", $ integral.cont_A arrow(E) · d arrow(a) = q/epsilon_0 $)

其中积分是围成封闭表面 $A$（例如球面）的闭合面积分，$arrow(E)$ 为电场矢量 [V/m]，$d arrow(a)$ 为无限小面积矢量 [m²]，$q$ 为闭合表面 $A$ 内的电荷 [C]，$A$ 为包围电荷 $q$ 的闭合表面积 [m²]，$epsilon_0 = 8.854 · 10^(-12)$ F/m 为真空介电常数。

#h2[E.2　磁场的高斯定律]

磁场线不发散，磁通密度场无源；不存在磁单极子。任意闭合表面 $A$ [m²] 向外的净磁通 $Phi_B$ [Wb] 为零 [1]：

#eqn("E.2", $ integral.cont_A arrow(B) · d arrow(a) = 0 $)

其中积分是围成封闭表面 $A$（例如球面）的闭合面积分，$arrow(B)$ 为磁通密度矢量 [T]，$d arrow(a)$ 为无限小面积矢量 [m²]，$A$ 为闭合表面积 [m²]。

#h2[E.3　法拉第定律]

电场 $arrow(E)$ [V/m] 沿闭合回路 $L$ [m] 的线积分等于穿过回路所围面积的磁通 $Phi_B$ [Wb] 变化率的负值。该线积分等于回路中产生的电压或电动势 emf [V]。法拉第定律是发电机的基础 [1]：

#eqn("E.3", $ integral.cont_L arrow(E) · d arrow(l) = - d/(d t) integral_integral_A arrow(B) · d arrow(a) = "emf" $)

其中积分是沿闭合回路 $L$（例如圆周）的闭合线积分，$arrow(E)$ 为电场矢量 [V/m]，$d arrow(l)$ 为沿闭合回路的无限小矢量 [m]，$integral_integral_A$ 为表面 $A$（由 $L$ 包围）的面积分，$arrow(B)$ 为磁通密度矢量 [T]，$d arrow(a)$ 为无限小面积矢量 [m²]，$L$ 为闭合回路的长度 [m]，$A$ 为表面积（由 $L$ 包围）[m²]，$"emf"$ 为电动势：发电机/电池（源）两端产生的开路输出电压 [V]。

#h2[E.4　安培定律]

对于静电场 $arrow(E)$ [V/m]（即 $partial arrow(E)\/partial t = 0$），磁通密度 $arrow(B)$ [T] 沿包围面积 $A$ [m²] 的闭合回路 $L$ [m] 的线积分与流过回路面积的传导电流 $I_C$ [A] 成正比 [1]：

#eqn("E.4", $ integral.cont_L arrow(B) · d arrow(l) = mu_0 integral_integral_A (arrow(J)_C + arrow(J)_D) · d arrow(a) $)
#eqn("E.5", $ = integral_integral_A (mu_0 arrow(J)_C + mu_0 partial arrow(D)/(partial t)) · d arrow(a) $)
#eqn("E.6", $ = integral_integral_A (mu_0 arrow(J)_C + mu_0 epsilon_0 (partial arrow(E))/(partial t)) · d arrow(a) $)
#eqn("E.7", $ = integral_integral_A mu_0 arrow(J)_C · d arrow(a) + mu_0 epsilon_0 · d/(d t) integral_integral_A arrow(E) · d arrow(a) $)
#eqn("E.8", $ = mu_0 I_C + mu_0 epsilon_0 (d Phi_E)/(d t) $)
#eqn("E.9", $ = mu_0 (I_C + I_D) $)

其中积分是沿闭合回路 $L$（例如圆周）的闭合线积分，$arrow(B)$ 为磁通密度矢量 [T]，$d arrow(l)$ 为沿闭合回路的无限小矢量 [m]，$integral_integral_A$ 为表面 $A$（由 $L$ 包围）的面积分，$arrow(J)_C$ 为传导电流密度矢量 [A/m²]，$arrow(J)_D$ 为位移电流密度矢量 [A/m²]，$mu_0 = 12.57 · 10^(-7)$ H/m 为真空磁导率，$epsilon_0 = 8.854 · 10^(-12)$ F/m 为真空介电常数，$partial arrow(E)\/partial t$ 为电场随时间变化率 [(V/m)/s]，$d arrow(a)$ 为无限小面积矢量 [m²]，$Phi_E$ 为穿过面积 $A$ 的电通量 [Vm]，$I_C$ 为电荷流过回路 $L$ 所围面积 $A$ 的传导电流 [A]，$I_D$ 为电场 $arrow(E)$ 穿过回路 $L$ 所围面积 $A$ 的变化率引起的位移电流 [A]。

#h2[E.5　洛伦兹力定律]

洛伦兹力（或电磁力）是电磁场 $arrow(E)$ [V/m] 与 $arrow(B)$ [T] 对点电荷 $q$ [C] 的电场力与磁场力的组合。电荷为 $q$ [C]、以速度 $arrow(v)$ [m/s] 在电场 $arrow(E)$ [V/m] 和磁通密度为 $arrow(B)$ [T] 的磁场中运动的粒子受到力 [1]：

#eqn("E.10", $ arrow(F) = underbrace(q arrow(E), "电场力") + underbrace(q arrow(v) × arrow(B), "磁场力") $)

其中 $arrow(F)$ 为电荷 $q$ 受到的力矢量 [N]，$q$ 为（运动）粒子的电荷 [C]，$arrow(E)$ 为电场矢量 [V/m]，$arrow(B)$ 为磁通密度矢量 [T]，$arrow(v)$ 为速度矢量 [m/s]。

#h2[参考文献]

#ref-entry[[1] Clayton R. Paul and Syed A. Nasar. Introduction to electromagnetic fields. McGraw-Hill, 1982.]
