// 附录 D 优化手册
#import "template.typ": *

#pagebreak(weak: true)

= 附录 D 优化手册

本章旨在汇集一些技巧与表述方法，它们能把看似非光滑的约束变得光滑，把看似非凸的约束变得凸，等等。（这一部分仍在持续完善中……）

== D.1 矩阵

#utodo[最大特征值、最小特征值、秩（核范数等）]

== D.2 椭球

设想一个以原点为中心的椭球：$E = { x \| x^T S x lt.eq 1 }$，其中 $S = S^T succ 0$。该椭球的体积与 $\( det S^(- 1) \)^(1 / 2)$ 成正比。我们知道 $log det \( S \)$ 是关于 $S$ 各元素的凹函数 \[107\]。

最大化体积。

最小化体积。

半代数集的体积。（通过一个内含椭球）

== D.3 多面体

#utodo[Sadra 的多面体包含关系的线性编码]

== D.4 透视函数

== D.5 （混合）整数规划

== D.6 双线性矩阵不等式（BMI）

#utodo[来自 LQR 的 PQ 技巧]

#utodo[秩最小化]

== D.7 几何（SE(3)、穿透与接触）

#utodo[Hongkai 的多边形光滑无穿透约束]

#utodo[“软”绝对值：$\| x \|_e p s i l o n approx sqrt(x^2 + epsilon.alt)$。import numpy as np import matplotlib.pyplot as plt x = np.linspace(-2.,2.,101) plt.plot(x, np.sqrt(np.power(x,2) + 0.01))]

#utodo[Grandia 2019《Feedback MPC for Torque-Controlled Legged Robots》中用于摩擦锥的障碍函数。]

#utodo[《Real-time Model Predictive Control for Versatile Dynamic Motions in Quadrupedal Robots》中旋转矩阵的线性化]

#utodo[Briat15 的第 1 章包含一些针对 LPV 系统的实用建模技巧]

