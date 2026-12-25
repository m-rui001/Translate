#import "../template.typ": *

= 第 8 章　补充练习

练习 8.1 是一道综合各章知识的练习。练习 8.2–8.8 构成一场 3 小时、共 40 分的闭卷模拟考试。只可使用公式表。答案从第 103 页起给出。达到 22 分即为通过。

#block(breakable: true)[
#set par(leading: 0.78em)
#let exer(num, title: none) = block(above: 0.6em, below: 0.35em)[
  #set par(first-line-indent: 0em)
  #text(size: 11pt, weight: "bold", fill: c-accent)[练习 #num#{
    if title != none { [　#title] }
  }]
]
#exer("8.1")
在本补充练习中，我们将建立一个解析电池模型，包括各章讨论的许多理论。为具体起见，考虑一个制氢的水电解槽。开始时尽量不查阅正文回答问题；在问题末尾，可能需要查阅一些资料。
a. 仅考虑平衡电势 $V_("eq")$ 和面积比电阻 $A R$，给出电池电压作为电流密度 $j$ 的函数的表达式。
b. 当电阻完全来自厚度 $l$、孔隙率 $epsilon$ 的微孔隔膜中液体电解质的有限电导率 $kappa$ 时，假定 Bruggeman 关系，给出 $A R$ 的表达式。
c. 若计入光滑平面阳极（忽略阴极）的活化过电位，其满足 Tafel 斜率为 $b$、交换电流密度为 $j^*$ 的 Tafel 动力学，应在电池电压模型中加入什么项？
d. 若将相同阳极材料制成体积表面积为 $a$、厚度为 $L$ 的多孔电极，有效总交换电流密度是多少？
e. 若电极有效性因子为 $cal(E)$，给出活化过电位的表达式。
f. 用 Thiele 模数 $M$ 给出有效性因子 $cal(E) << 1$ 的表达式。
g. 若有效电极电导率为 $kappa$，给出电极内部欧姆限制情形下 Thiele 模数的表达式。
h. 在碱性水电解中，每转移一个电子，阴极产生一个氢氧根离子（$chem("OH-")$），阳极消耗一个。考虑两电极之间间隙厚度为 $d$，存在不含 $chem("OH-")$ 的大量过量支持电解质。给出由于 $chem("OH-")$ 的有限浓度 $c$ 和扩散系数 $D$ 引起的极限电流密度表达式。
i. 也给出不存在支持电解质时的极限电流密度表达式。
j. 阳极的析氧反应对 $chem("OH-")$ 浓度一级。假定平面电极上的 Tafel 动力学，用极限电流密度 $j_("lim")$ 给出浓差过电位表达式。
k. 由于支持电解质，电极内部欧姆限制消失，但存在由 $chem("OH-")$ 引起的扩散限制。假定多孔电极“入口”处浓度为 $c$，给出 $cal(E) << 1$ 的表达式。
l. 也给出不存在支持电解质、氧化反应电荷转移系数为 $alpha$ 时 $cal(E) << 1$ 的表达式。
m. 假定阳极由具有小纳米孔的多孔颗粒组成，这些纳米孔使氢氧根扩散系数降至 $D$。若在 $t = 0$ 接通电流，并用恒定浓度梯度区域近似所得浓度分布，给出极限电流密度表达式。
n. 在传统“间隙电解槽”配置中，阳阴极之间厚度 $d$ 的间隙内加入平行于电极的流动以移除反应热。当流动电解质含一种在阳极表面反应非常迅速的污染物，且 Sherwood 数可近似为常数 $"Sh"$ 时，经过多长距离其浓度降低为原来的 $1\/e = 0.368$？
o. 若大部分损失来自阴极间隙的欧姆电阻，氢气泡在什么高度使电流密度相比底部降低 1%？假定 Bruggeman 关系成立且液体速度可忽略。

#exer("8.2")
环境条件下含氧 $f = 21$ vol% 的空气进入 PEM 燃料电池阴极流道，流道厚度 $l = 1$ mm、长度 $h = 0.1$ m，足够长以用常数值 $"Sh" = 2.7$ 近似通道 Sherwood 数。流道与催化剂层之间的疏水扩散层厚度 $l_("d") = 0.6$ mm、孔隙率 $epsilon_("d") = 0.8$、曲折度平方 $tau^2 = 1.7$，可假定不含水。氧在空气中的分子扩散系数 $D_("m") = 2 dot 10^(-5)$ m²/s。催化剂层由近似等大球形湿团聚体组成，半径 $R = 10^(-6)$ m，有效氧扩散系数 $D_("agg") = 10^(-9)$ m²/s。团聚体表面溶解氧浓度将为 $c = 1$ mol/m³。燃料电池在 1 A/cm² 下运行。
a.（3 分）忽略其他所有输运损失，给出扩散层附近团聚体内部有效性因子 $cal(E)_("a")$ 的粗略近似值。
b.（3 分）为供应足够氧气以维持阴极反应，流道中平均气流速度 $chevron.l w chevron.r$ 最小需要多少？
c.（5 分）假定 $chevron.l w chevron.r$ 远大于前一问计算值，估计极限电流密度 $j_("lim")$。

#figcetz("8.3", [练习 8.3 的多孔介质示意：$8$ µm 与 $2$ µm 的方形固体–孔隙周期结构沿三个方向无限延伸，输运沿箭头所示的水平方向进行。], fig83-periodic(), width: 56%)

#exer("8.3")
考虑图 8.3 示意所示的介质。所示图案沿 $x$、$y$、$z$ 三个方向无限延伸。输运沿箭头所示的水平方向进行。
a.（1 分）利用其定义估计该多孔介质在所示输运方向上的曲折度。
b.（1 分）计算该材料的孔隙率。
c.（1 分）利用 a) 和 b) 的值，该介质在数值上满足 Bruggeman 关系吗？为什么（不）？
d.（1 分）若输运方向垂直于所示方向（垂直纸面、平行于梁状结构），在相同浓度梯度下可获得更高、更低还是相等的扩散通量？为什么？
e.（1 分）计算该材料的体积表面积 $a$。

#exer("8.4")
一种特殊类型的无膜碱性水电解槽由两块平行板组成，间距非常小 $l = 0.01$ mm，因此即使在低电解质浓度下也能以低欧姆损失运行。假定电解质浓度 $c = 0.1$ M，由扩散系数 $D_+ = 2 dot 10^(-9)$ m²/s 的钾阳离子 $chem("K+")$ 和扩散系数 $D_- = 5 dot 10^(-9)$ m²/s 的氢氧根阴离子 $chem("OH-")$ 组成。可忽略电极边缘效应、水消耗、流动和气泡，因此可考虑阳极 $x = 0$ 与阴极 $x = l$ 之间的一维浓度分布。假定环境条件。
a.（5 分）给出以极限电流密度 $j_("lim")$ 的 80% 电流密度 $j$ 运行时，电极之间稳态电解质电势降 $Delta phi$。提示：接通电流后电解质总量保持不变。考虑阳离子浓度与电势之间的关系。
b.（4 分）加入一价支持电解质（阴、阳离子扩散系数均等于 $10^(-9)$ m²/s），使支持电解质浓度为 1 M。在等于新极限电流密度 80% 的电流密度下，电极间间隙上的近似电解质电势降 $Delta phi$ 是多少？

#exer("8.5")
a.（2 分）分别说明多孔电池电极的移动反应区模型和单颗粒模型可在什么假定下使用，并用公式形式的定量判据说明。

#exer("8.6")
考虑用于氧化还原反应的平面阳极，满足与浓度无关的 Butler–Volmer 动力学，交换电流密度 $j^*$、电荷转移系数 $alpha$。
a.（1 分）在什么条件下活化过电位 $eta$ 随电流密度增加线性增大？用公式给出判据。
b.（2 分）推导此情形下等效面积比电阻 $A R$ 的表达式。

#exer("8.7")
考虑高压零间隙电解槽，电解质因反应产生气泡的自然对流而在电极附近向上流动，并在移除气泡后通过下降段回流。高度 $h$ 的电极与各自集流体之间距离 $l$ 内的层流可视为层流并由平面 Hagen–Poiseuille 方程描述。
a.（4 分）在极低气体分数下，忽略气泡滑移和下降段摩擦，电极附近表观液体循环速度 $W_("l")$ 正比于电流密度 $j$ 的平方根增加。为什么？用公式解释。
b.（2 分）下降段中的黏性摩擦会增加还是减小电极附近的气体分数？为什么？

#exer("8.8")
a.（4 分）考虑体积表面积 $a$、厚度 $L$ 的多孔阳极，其孔隙充满支持电解质，有效离子电导率为 $kappa$。所考虑氧化反应满足与浓度无关的 Tafel 动力学，Tafel 斜率 $b$、交换电流密度 $j^*$。给出离子电流离开电极处活化过电位 $eta_0$ 作为电流密度 $j$ 的函数的近似方程，包括欧姆限制的影响。由此推导高电流密度下有效 Tafel 斜率 $(partial eta_0) \/ (partial ln j) = j (partial eta_0) \/ (partial j)$ 等于 $2 b$，并用文字解释 Tafel 斜率加倍的原因。

]

= 练习答案

== 第 1 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*1.1：* $-0.3$ V

*1.2：* $ (V_("eq") - eta) / (2 A R) $

*1.3：* a. $b_("a") + b_("c")$；b. $1 \/ ( (1 \/ alpha_("a")) + (1 \/ alpha_("c")) ) = (alpha_("a") alpha_("c")) \/ (alpha_("a") + alpha_("c"))$；c. $j_("*a")^(b_("a")\/b) j_("*c")^(b_("c")\/b) = j_("*a")^(alpha\/alpha_("a")) j_("*c")^(alpha\/alpha_("c"))$

*1.4：* a. $7.2 dot 10^3$ m²；b. 63%
]

== 第 2 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*2.1：* a. 4；b. $(4 F D c) \/ L$；c. $(4 F D c) \/ (L epsilon)$

*2.2：* a. $(D_("a")) \/ (2 (1 - t_+))$；b. $(j (1 - t_+)) \/ (F D_("a")) (L\/2 - x) + c$；c. $2.1 times 10^(-10)$ m²/s；d. 数分钟，是，$ (2 F D c \/ L) \/ (1 - t_+) $

*2.3：* a. $D c \/ L$；b. $c_0 (e^(u x \/ D) - e^(u L \/ D)) \/ (1 - e^(u L \/ D))$；c. $N = N_0 "Pe" e^("Pe") \/ (e^("Pe") - 1)$；d. $3.2 dot 10^(-6)$ m/s
]

== 第 3 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*3.1：* a. 0.4；b. 10 µm

*3.2：* 1.93 A/cm²

*3.3：* a. $abs(eta) << R T \/ F$；b. $(R T \/ F) \/ (a L j^*)$；c. $j sinh(nu (1 - x\/L)) \/ sinh(nu)$；d. $tanh(nu) \/ nu$

*3.4：* 0.18 V
]

== 第 4 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*4.1：* a. 12E；b. 600 kW

*4.2：* a. $j L_("s") \/ kappa_("s")$；b. $x_("d") = (j t) \/ q$；c. $Delta phi_("d") = (j x_("d")) \/ kappa_("d") = (j^2 t) \/ (q kappa_("d"))$；d. $V_("eq") - (j L_("s")) \/ kappa_("s") - (j^2 t) \/ (q kappa_("d"))$；e. $j V_("eq") t - (j^2 L_("s")) \/ kappa_("s") t - (j^3) \/ (2 q kappa_("d")) t^2$；f. $(V_("eq") kappa_("d")) \/ j - (L_("s") kappa_("d")) \/ kappa_("s")$

*4.3：* a. 0.01 A；b. 75%
]

== 第 5 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*5.1：* a. $(4 F D c_L) \/ L$；b. 13 A/cm²；c. $(k_1 k_2) \/ (k_1 + k_2)$；d. $n F c_L \/ (1\/k + L\/D)$

*5.2：* a. $(dif s)\/(dif x) = - lambda \/ (p_("t") K) ( (mu_("g") U_("g")) \/ (1 - s)^3 + (mu U_("l")) \/ s^3 )$；b. $1 \/ (1 + (mu_("g") V_("m,g") \/ (2 mu V_("m,l")))^(1\/3)) approx 0.36$

*5.3：* a. $3 phi.alt \/ R$；b. 0.12 A/cm³；c. 0.49 V；d. $b ln(10)$；e. 0.2
]

== 第 6 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*6.1：* a. $(n F l \/ (j V_("m"))) (epsilon_("c") \/ (1 - epsilon_("c")\/epsilon_max)) (w_("S") + W_("l"))$；b. 0.7 m

*6.2：* a. $(j l) \/ (kappa_("m") (1 - epsilon)^2)$；b. $(j l \/ kappa_("m")) (1 + h \/ z_("c"))$；c. $(j^2 l \/ kappa_("m")) (h \/ z_("c")) A$；d. $j ( (l h^2) \/ (24 mu kappa_("m")) (V_("m") \/ (n F)) )^(1\/3)$；e. 2.4 m/s

*6.3：* a. $(j V_("m")) \/ (n F)$；b. $(j V_("m") z) \/ (n F epsilon w_("g"))$；c. 4.3 mm

*6.4：* a. $(j L) \/ (kappa epsilon (1 - epsilon))$；b. $(j L) \/ (2 b kappa epsilon (1 - epsilon))$；c. 0.57；d. $b ln(1 \/ (1 - epsilon))$
]

== 第 7 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*7.1：* a. 0.11；b. 0.215；c. 0.22 m/s；d. $1 - 0.01^n$

*7.2：* 7.6 cm/s

*7.3：* a. $c_("w") + (chevron.l w chevron.r l^2 \/ (h D)) ( (x\/l)^2 (1 - x \/ (2 l)) - 1 ) (partial c) \/ (partial overline(z)) x\/l$（按原书答案形式）；b. $35\/13 approx 2.7$
]

== 第 8 章

#block(width: 100%, above: 0.4em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*8.2：* a. 粗略地可用 $cal(E)_("a") tilde 1 \/ (1 + j\/J_("D"))$，其中 $J_("D") = n F D_("agg") c \/ R$。取每个氧分子 $n = 4$ 个电子，$j \/ J_("D") = 26$，故 $cal(E)_("a") tilde 0.04$。b. 氧气体积守恒给出 $chevron.l w chevron.r = j h \/ (n F l c_("in"))$。由理想气体定律 $c_("in") = f p \/ (R T) = 8.6$ mol/m³，故 $chevron.l w chevron.r = 0.3$ m/s。c. 假定高流速使通道浓度近似恒定并等于 $c_("in")$。将通道和扩散层的传质阻力串联，得 $j_("lim") = n F c_("in") \/ (l_("d")\/D_("d") + l\/("Sh" D_("m")))$。利用有效扩散层扩散系数 $D_("d") = D_("m") epsilon_("d") \/ tau^2 approx 9.4 dot 10^(-6)$ m²/s，得 $j_("lim") = 4 dot 10^4$ A/m²。

*8.3：* a. 沿固体之间的“通道”从左到右追踪路径直到图案重复，水平距离 $l = 20$ µm，竖直方向向上 5 µm、向下 5 µm，总路径 $l_(parallel) = 30$ µm，因此 $tau = l_(parallel)\/l = 1.5$。b. 考虑围绕一根深 1 m 的固体“梁”、截面积 $A = 100$ µm² 的重复单元，截面孔隙面积 $A_("pore") = 8$ µm $times$ 4 µm $= 32$ µm² $+ 4 times 1$ µm² $= 36$ µm²，因此 $epsilon = A_("pore")\/A = 0.36$。c. Bruggeman 近似断言 $tau^2 approx epsilon^(-B)$，对随机多分散球体 $B = 1\/2$，对圆柱 $B = 1$。这两个结果都不描述我们在 (a) 和 (b) 的答案，这也在意料之中；我们得到 $B approx 0.8$，介于球体和圆柱结果之间。d. 平行于梁状结构方向，曲折度 $tau = 1$ 更低，有效扩散系数更高，它与 $epsilon\/tau^2$ 成正比，因此在相同浓度梯度下可获得更高扩散通量。e. (b) 中考虑的单位晶胞表面积 $A_("s") = 4 times 8$ µm $times$ 1 m $= 32 dot 10^(-6)$ m²，体积 $V = A times 1$ m $= 1 dot 10^(-10)$ m³，故 $a = A_("s")\/V = 3.2 dot 10^5$ m⁻¹。

*8.4：* a. 不动阳离子满足 $N_+ = - D_+ ((dif c)\/(dif x) + c (F \/ (R T)) (dif phi)\/(dif x)) = 0$，其中 $phi$ 为电解质电势。因此浓度满足玻尔兹曼分布 $c prop e^((F \/ (R T)) phi)$。于是电势降 $Delta phi = (R T \/ F) Delta ln c = (R T \/ F) ln(c_("c")\/c_("a"))$，其中 $c_("a")$、$c_("c")$ 分别为阳极和阴极处电解质浓度。由于电极之间无反应，浓度分布随空间线性变化。在极限电流密度下，消耗 $chem("OH-")$ 的阳极处 $c_("a") = 0$；在生成 $chem("OH-")$ 的阴极处，为给出平均值 $c = 0.1$ M，有 $c_("c") = 0.2$ M。在极限电流密度的 80% 下，浓度梯度为极限电流密度时的 80%，故 $c_("a") = 0.02$ M、$c_("c") = 0.18$ M，$Delta phi = 0.02$ V。b. 由于支持电解质浓度高，用欧姆定律写 $Delta phi = j_("lim") l \/ kappa$。极限电流密度 $j_("lim") = n F D_- Delta c \/ l$。每个 $chem("OH-")$ 对应 $n = 1$ 个电子、$Delta c = 0.2$ M，得 $j_("lim") = 7.7 dot 10^3$ A/m²。电导率 $kappa = (F^2 \/ (R T)) sum z_i^2 D_i c_i approx 7.6$ S/m，利用支持电解质的 $z_i^2 = 1$、$D_i = 10^(-9)$ m²/s。这给出 $Delta phi approx 10^(-2)$ V。

*8.5：* 移动反应区模型的薄反应层假定需要有效性因子 $cal(E) << 1$。假定 Tafel 动力学，这需要高电流密度 $j >> J_kappa = kappa b \/ L$，其中 $kappa$ 为有效电极电导率、$b$ 为 Tafel 斜率、$L$ 为电极厚度。单颗粒模型假定整个电极中过电位和反应物浓度恒定，故 $cal(E) approx 1$。恒定过电位需要 $j << J_kappa$；恒定反应物浓度需要 $j << j_("D") = n F D c_0 \/ L$，其中 $n$ 为每个反应物分子的电子数、$D$ 为有效反应物扩散系数、$c_0$ 为电极“入口”处反应物浓度。对反应的二元电解质，这两个判据是相关的。

*8.6：* a. 与浓度无关的 Butler–Volmer 方程 $j_("⊥") = j^* (e^(alpha F eta \/ (R T)) - e^(-(1 - alpha) F eta \/ (R T)))$ 中的指数项，当其变量 $alpha F eta \/ (R T)$、$(1 - alpha) F eta \/ (R T) << 1$ 时可线性化；此时 $j_("⊥")$ 正比于 $eta$。b. 对 $x << 1$ 用首阶级数展开 $e^x approx 1 + x$，得 $j_("⊥") approx eta \/ (A R)$，其中 $A R = R T \/ (j^* F)$。

*8.7：* a. 忽略下降段摩擦，上升段顶部与底部之间的静水压差 $rho_("l") g h$ 等于 $rho_("l") (1 - chevron.l epsilon chevron.r) g h + 12 mu W_("l") \/ l^2$，故 $W_("l") = rho_("l") chevron.l epsilon chevron.r g h l^2 \/ (12 mu)$。忽略滑移，在极低气体分数下 $epsilon = W_("g") \/ (w_("s") + W_("l") + W_("g")\/epsilon_max) approx W_("g") \/ W_("l")$。于是 $W_("l") prop chevron.l epsilon chevron.r prop W_("g") \/ W_("l")$，所以 $W_("l") prop sqrt(W_("g")) prop sqrt(j)$。因为随液体速度增加气泡逸出更快，自然循环的驱动力随液体流量增加而减小。b. 下降段中的黏性摩擦减小 $W_("l")$。由于 $epsilon approx W_("g") \/ W_("l")$，这将增大气体分数。较低液体速度输运更少气体，从而增加电极附近的气体分数。]

#block(width: 100%, breakable: true, above: 0.6em, below: 0.4em)[
#set par(first-line-indent: 0em, leading: 0.78em, spacing: 0.55em)
*8.8：* 对与浓度无关的 Tafel 动力学，$eta_0 = b ln(j \/ (cal(E) J^*))$，其中 $J^* = a L j^*$；考虑欧姆限制，有效性因子 $cal(E) tilde 1 \/ (1 + 2 j \/ J_kappa)$，$J_kappa = kappa b \/ L$。因此
#eqn("8.1")[$ eta_0 approx cases( b ln(j \/ J^*) & quad j << J_kappa , b ln( (j^2) \/ (2 J^* L kappa b) ) = 2 b ln( j \/ sqrt(2 J^* L kappa b) ) & quad j >> J_kappa . ) $]
由这些极限可见，Tafel 斜率 $(partial eta_0) \/ (partial ln j)$ 在 $j << J_kappa$ 时为 $b$，在 $j >> J_kappa$ 时加倍为 $2 b$。在高电流密度下，有效性因子 $cal(E) approx 2 kappa b \/ (j L)$ 变得与 $j$ 成反比，因为欧姆电阻使活化过电位在反比于 $j$ 的穿透深度上降低。因此有效可用反应面积即 $J^* cal(E)$ 与 $j$ 成反比减小，导致 Tafel 斜率加倍。
]
