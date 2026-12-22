#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 D　电磁学]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  法拉第是，并且将永远是，那门扩展的电磁学科学的父亲。\ 
  ——詹姆斯·克拉克·麦克斯韦
]

本附录包含对 EMC 设计工程师有用的电磁学内容与定义，介绍最基本的电磁定义和物理量。

#h2[D.1　电压]

电压是电路或系统中两点之间的电位差。对于正弦电压波，常使用复数相量表示 [4]：

#eqn("D.1", $ V = |V| e^(j(omega t + phi)) = hat(V) e^(j(omega t + phi)) $)

其中 $omega = 2 pi f$ [rad/s]，$|V| = hat(V)$ = 电压 $V$ 的幅度/峰值/振幅 [V]，$t$ 为时间 [s]，$phi$ 为任意角度 [rad]。

电压的单位是伏特 [V]；电位差的 SI 单位是 V。电压的参考电平表示为：

#blist((
  [$["dBV"] = 20 log_10 (V/(1 thin "V"))$。电压 $V$ [V] 相对于 1 V 的分贝值。],
  [$["dBµV"] = 20 log_10 (V/(1 thin "µV"))$。电压 $V$ [V] 相对于 1 µV 的分贝值。],
))

#h2[D.2　电流]

电流是带电粒子（如电子或离子）通过电导体（例如导线或 PCB 走线）或空间（例如空气）的流动。对于正弦电流波，常使用复数相量表示 [4]：

#eqn("D.2", $ I = |I| e^(j(omega t + phi)) = hat(I) e^(j(omega t + phi)) $)

其中 $omega = 2 pi f$ [rad/s]，$|I| = hat(I)$ = 电流 $I$ 的幅度/峰值/振幅 [A]，$t$ 为时间 [s]，$phi$ 为任意角度 [rad]。

电流的单位是安培 [A]。电流 $I$ 的 SI 单位是 A。电流的参考电平表示为：

#blist((
  [$["dBA"] = 20 log_10 (I/(1 thin "A"))$。电流 $I$ [A] 相对于 1 A 的分贝值。],
  [$["dBµA"] = 20 log_10 (I/(1 thin "µA"))$。电流 $I$ [A] 相对于 1 µA 的分贝值。],
))

#h2[D.3　阻抗]

电阻抗 $Z$ [Ω] 是器件（如电阻器、滤波器、天线）的一种电气属性，描述该器件中电压与电流如何相互作用。阻抗定义为具有实部 $R$（电阻）和虚部 $X$（电抗）的复数：

#eqn("D.3", $ Z = R + j X $)

$R$ 与 $X$ 的单位为欧姆 [Ω]。对于直流电，电抗 $X$ [Ω] 为零，因此 $Z = R$。

欧姆定律指出：

#eqn("D.4", $ Z = V/I $)

其中 $V$ [V] 是阻抗为 $Z$ [Ω] 的器件两端复电压，$I$ [A] 是流过阻抗 $Z$ 的复电流。对于直流（DC），欧姆定律可简化为：

#eqn("D.5", $ R = V/I $)

阻抗 $Z$ 是复数，其导出 SI 单位是欧姆 [Ω]。

#h2[D.4　功率]

功率 $P$ [W] 是单位时间内转移或转换的能量。电功率 $P$ [W] 是电路转移电能 $E$ [Ws, J] 的速率（单位时间）。电功率是电压 $V$ [V] 与电流 $I$ [A] 的函数：

#eqn("D.6", $ P = V_"RMS" · I_"RMS" $)

其中 $V_"RMS"$ 是均方根电压 [V]，$I_"RMS"$ 是均方根电流 [A]。在电阻为 $R$ [Ω] 的元件中转换的有功电功率 $P$ [W] 可计算为：

#eqn("D.7", $ P = V_"RMS"^2/R = I_"RMS"^2 · R $)

在相量域中——$V = hat(V) e^(j(omega t + phi_V))$、$I = hat(I) e^(j(omega t + phi_I))$——平均功率定义为 [4]：

#eqn("D.8", $ P = 1/2 op("Re")(V · I^*) $)

其中 $I^*$ [A] 是 $I$ [A] 的复共轭，因子 $1\/2$ 出现是因为 $V$ [V] 与 $I$ [A] 表示峰值。

功率的单位是瓦特 [W] 或焦耳每秒 [J/s]。功率的参考电平表示为：

#blist((
  [$["dBW"] = 20 log_10 (P/(1 thin "W"))$。功率 $P$ [W] 相对于 1 W 的分贝值。],
  [$["dBm"] = 20 log_10 (P/(1 thin "mW"))$。功率 $P$ [W] 相对于 1 mW 的分贝值。],
))

#h2[D.5　复介电常数]

介电常数 $epsilon$ [F/m] 是介电材料电极化率的量度。高介电常数材料在施加电场 $arrow(E)$ [V/m] 时比低介电常数材料极化更强。因此，具有大介电常数（介电常数）的材料能储存更多能量。电位移场 $arrow(D)$ [C/m²] 表示给定介质中由电场 $arrow(E)$ 存在引起的电荷分布 [4]：

#eqn("D.9", $ arrow(D) = epsilon arrow(E) $)

介电常数 $epsilon$ [F/m] 不是常数，因为它会随施加场的频率、施加场的场强、湿度、温度及其他参数变化。

相对介电常数 $epsilon_r$ 定义为绝对介电常数 $epsilon$ [F/m] 与真空介电常数 $epsilon_0$ [F/m] 之比：

#eqn("D.10", $ epsilon_r = epsilon/epsilon_0 $)

相对介电常数与电极化率 $chi_e$ 直接相关 [3]：

#eqn("D.11", $ chi_e = epsilon_r - 1 $)

或写为：

#eqn("D.12", $ epsilon = epsilon_r epsilon_0 = (1 + chi_e) · epsilon_0 $)

介电常数可写为复数值 [2]：

#eqn("D.13", $ epsilon = underbrace(epsilon_r, "复相对介电常数") · underbrace(epsilon_0, "真空介电常数") = (underbrace(epsilon'_r, "实部 储能") - j underbrace(epsilon''_r, "虚部 介电损耗")) · underbrace(epsilon_0, "真空介电常数") = epsilon' - j epsilon'' $)

其中 $epsilon'$ 表示施加外电场时介质储存能量的能力，$epsilon''$ 表示能量损耗——介质在外电场影响下耗散的能量。

信号角频率 $omega$ [rad/s] 与材料损耗因子 $epsilon'' = epsilon''_r epsilon_0$ [F/m] 的乘积等于材料的电导率 $sigma$ [S/m] [5]：

#eqn("D.14", $ sigma = omega epsilon'' $)
#eqn("D.15", $ epsilon'' = sigma/omega $)

这意味着对于理想无损耗绝缘体（$sigma = 0$）：$epsilon'' = 0$ 且 $epsilon = epsilon' = epsilon_r epsilon_0$。

#h2[D.6　复磁导率]

磁导率 $mu$ [H/m] 是材料响应施加磁场而获得磁化的量度。电磁学中，“磁场”一词用于两个不同但密切相关的矢量场：$arrow(H)$ [A/m]（磁场）与 $arrow(B)$ [T]（磁通密度）。但 $arrow(H)$ [A/m] 与 $arrow(B)$ [T] 对磁化的处理方式不同，这两个磁场矢量之间的关系为 [4]：

#eqn("D.16", $ arrow(B) = mu arrow(H) $)

磁导率不是常数，它会随施加磁场的频率、场强、湿度、温度及其他参数变化。

相对磁导率 $mu_r$ 是绝对磁导率 $mu$ [H/m] 与真空磁导率 $mu_0$ [H/m] 之比：

#eqn("D.17", $ mu_r = mu/mu_0 $)

相对磁导率与磁化率 $chi_m$ 直接相关 [3]：

#eqn("D.18", $ chi_m = mu_r - 1 $)

或写为：

#eqn("D.19", $ mu = mu_r mu_0 = (1 + chi_m) · mu_0 $)

磁导率可写为复数值 [2]：

#eqn("D.20", $ mu = underbrace(mu_r, "复相对磁导率") · underbrace(mu_0, "真空磁导率") = (underbrace(mu'_r, "实部 储能") - j underbrace(mu''_r, "虚部 磁损耗")) · underbrace(mu_0, "真空磁导率") = mu' - j mu'' $)

其中 $mu'$ [H/m] 表示施加外磁场时介质储存能量的能力，$mu''$ [H/m] 表示能量损耗（介质在外磁场影响下耗散的能量）。

#h2[D.7　电场]

电场是包围每个电荷并对场内所有其他电荷施加力的物理场。静电力是矢量，电场 $arrow(E)$ [V/m] 也是矢量。特定位置处的电场 $arrow(E)$ [V/m] 等于置于该点的无限小正试探电荷 $q$ [C] 所受到的静电力 $arrow(F)$ [N]（库仑力）[4]：

#eqn("D.21", $ arrow(E) = arrow(F)/q $)

其中 $arrow(E)$ 的单位为伏特每米 [V/m]，$arrow(F)$ 单位为牛顿 [N]，$q$ 单位为库仑 [C]。

电场 $E$ 的导出 SI 单位是伏特每米 [V/m]。电场强度的参考电平表示为：

#blist((
  [$["dBV/m"] = 20 log_10 (E/(1 thin "V/m"))$。电场强度 $E$ [V/m] 相对于 1 V/m 的分贝值。],
  [$["dBµV/m"] = 20 log_10 (E/(1 thin "µV/m"))$。电场强度 $E$ [V/m] 相对于 1 µV/m 的分贝值。],
))

#h2[D.8　电通量]

穿过表面的电通量 $Phi_E$ [Vm] 是电场 $arrow(E)$ [V/m] 的法向分量在该表面 $arrow(A)$ [m²] 上的面积分。电通量与穿过表面的电场线总数成正比。若电场均匀，穿过矢量面积 $arrow(A)$ [m²] 表面的电通量为 [4]：

#eqn("D.22", $ Phi_E = arrow(E) · arrow(A) = |E| · |A| · cos theta $)

其中 $|E|$ [V/m] 是电场（电场矢量 $arrow(E)$）的大小，$|A|$ [m²] 是表面面积，$theta$ [rad] 是电场矢量与 $arrow(A)$ [m²] 法线（垂直方向）之间的夹角。

电通量 $Phi_E$ 的导出 SI 单位是 [Vm]。

#h2[D.9　电通量密度]

在介电材料中，电场 $arrow(E)$ [V/m] 的存在使材料中的束缚电荷（原子核及其电子）轻微分离，感应出局部电偶极矩。电通量密度 $arrow(D)$ [C/m²]——也称电位移场——定义为 [4]：

#eqn("D.23", $ arrow(D) = epsilon_0 arrow(E) + arrow(P) = epsilon_0 (1 + chi_e) arrow(E) = epsilon_0 epsilon'_r arrow(E) $)

其中 $epsilon_0$ [F/m] 是真空介电常数（自由空间介电常数），$arrow(E)$ [V/m] 是电场强度，$arrow(P)$ [C/m²] 是极化密度矢量场（或电极化，或简称极化），表示介电材料中永久或感应电偶极矩的密度，$chi_e$ 是材料的电极化率（无量纲比例常数，表示介电材料响应施加电场的极化程度），$epsilon'_r$ 是材料的复相对介电常数（介电常数）。对于真空：$chi_e = 0$，因此 $epsilon'_r = 1$。

电位移场 $D$ 的导出 SI 单位是库仑每平方米 [C/m²]。

#h2[D.10　位移电流密度]

位移电流密度 $arrow(J)_D = partial arrow(D)\/partial t$ [A/m²] 定义为电通量密度 $arrow(D)$ [C/m²] 的变化率。换言之，位移电流是电通量密度对时间的偏导数 $arrow(J)_D = partial arrow(D)\/partial t$ [A/m²]。位移电流密度 $arrow(J)_D$ [A/m²] 与电流密度 $arrow(J)$ [A/m²] 单位相同，并且与电流 $I$ [A] 一样是磁场 $arrow(H)$ [A/m] 的源。但位移电流密度不是运动电荷的电流 $I$ [A]，而是时变电场 $partial arrow(E)\/partial t$。位移电流密度定义为 [4]：

#eqn("D.24", $ arrow(J)_D = (partial arrow(D))/(partial t) = underbrace(epsilon_0 (partial arrow(E))/(partial t), "位移电流") + underbrace((partial arrow(P))/(partial t), "极化电流") $)

其中 $epsilon_0$ [F/m] 是真空介电常数，$arrow(E)$ [V/m] 是电场矢量，$arrow(P)$ [C/m²] 是介质的极化矢量。

项 $(epsilon_0 partial arrow(E)\/partial t)$ 指真空中的位移电流密度 $arrow(J)_D$ [A/m²]，它不一定来自任何实际电荷运动。但它具有伴随磁场 $arrow(H)$ [A/m]，就像电荷运动引起的电流 $I$ [A] 一样。一些作者仅把 $(epsilon_0 partial arrow(E)\/partial t)$ 称为位移电流。

项 $(partial arrow(P)\/partial t)$ 来自介质（例如介电材料）中单个分子极化的变化。施加电场 $arrow(E)$ [V/m] 影响下，分子中的电荷从完全抵消的位置移动，导致极化状态 $arrow(P)$ [C/m²] 增加。极化状态变化对应电荷运动，因而等效于电流，故称极化电流。

位移电流密度 $J_D$ 的导出 SI 单位是安培每平方米 [A/m²]。

#h2[D.11　极化密度]

极化密度 $arrow(P)$ [C/m²]——也称电极化或简称极化——是表示介电材料中永久或感应电偶极矩密度的矢量场。施加在介电材料上的外电场 $arrow(E)$ [V/m] 使束缚带电单元位移。这些单元束缚于分子，不能在材料中自由移动。正带电单元沿场方向位移，负带电单元逆场方向位移。分子可保持电中性，但形成电偶极矩。

一般而言，偶极矩 $arrow(p)$ [Cm] 在介质内逐点变化。因此，在具有无限小偶极矩 $d arrow(p)$ [Cm] 的无限小体积 $d V$ [m³] 内，介质的极化密度 $arrow(P)$ [C/m²] 为：

#eqn("D.25", $ arrow(P) = (d arrow(p))/(d V) $)

极化密度 $P$ 的导出 SI 单位是库仑每平方米 [C/m²]。

#h2[D.12　电流密度]

电流密度矢量 $arrow(J)$ [A/m²] 定义为：大小等于空间给定点处单位截面积 $A$ [m²] 的电流 $I$ [A]，方向为正电荷运动方向。电流 $I$ [A] 可由电流密度的积分定义 [4]：

#eqn("D.26", $ I = integral_integral_A arrow(J) · d arrow(a) $)

其中 $integral_integral_A$ 是表面积 $A$ [m²] 上的面积分，$arrow(J)$ [A/m²] 是穿过该截面 $A$ [m²] 的电流密度矢量，$d arrow(a)$ [m²] 是微分截面积矢量。

有限电阻材料的电流密度 $arrow(J)$ [A/m²] 与该介质中的电场 $arrow(E)$ [V/m] 成正比。比例常数是材料的电导率 $sigma$ [S/m, 1/(Ω·m)] 或电阻率 $rho$ [Ω·m] [4]：

#eqn("D.27", $ arrow(J) = sigma arrow(E) = arrow(E)/rho $)

电流密度 $J$ 的导出 SI 单位是安培每平方米 [A/m²]。

#h2[D.13　磁场]

磁场 $arrow(H)$ [A/m] 是描述对运动电荷、电流和磁性材料磁影响的矢量场。磁场 $arrow(H)$ [A/m] 定义为 [4]：

#eqn("D.28", $ arrow(H) = 1/mu_0 · arrow(B) - arrow(M) $)

其中 $mu_0 = 12.57 · 10^(-7)$ H/m 是真空磁导率，$arrow(B)$ [T] 是磁通密度矢量场，$arrow(M)$ [A/m] 是磁化矢量（材料区域被磁化的强度）。真空中 $arrow(B)$ [T] 与 $arrow(H)$ [A/m] 通过真空磁导率关联：$arrow(B)\/mu_0 = arrow(H)$；但在磁化材料中，两者在每一点相差材料磁化强度 $arrow(M)$ [A/m]。

磁场 $arrow(H)$ [A/m] 与磁通密度 $arrow(B)$ [T] 的关系常用下式描述：

#eqn("D.29", $ arrow(H) = 1/(mu_0 · mu_r) · arrow(B) $)

其中 $mu_r$ 是被磁通 $Phi_M$ [Wb] 穿过的材料的复相对磁导率。

磁场 $H$ 的导出 SI 单位是安培每米 [A/m]。磁场强度的参考电平表示为：

#blist((
  [$["dBA/m"] = 20 log_10 (H/(1 thin "A/m"))$。磁场强度 $H$ [A/m] 相对于 1 A/m 的分贝值。],
  [$["dBµA/m"] = 20 log_10 (H/(1 thin "µA/m"))$。磁场强度 $H$ [A/m] 相对于 1 µA/m 的分贝值。],
))

#h2[D.14　磁通]

穿过表面的磁通 $Phi_M$ [Wb] 是磁场 $arrow(B)$ [T] 的法向分量在该表面上的面积分。它类似于电路中的电流 $I$ [A]。若磁场均匀，穿过矢量面积 $arrow(A)$ [m²] 表面的磁通为 [4]：

#eqn("D.30", $ Phi_M = arrow(B) · arrow(A) = |B| · |A| · cos theta $)

其中 $|B|$ [T] 是磁场（磁通密度矢量 $arrow(B)$）的大小，$|A|$ [m²] 是表面面积，$theta$ [rad] 是磁场矢量与 $arrow(A)$ [m²] 法线之间的夹角。

磁通 $Phi_M$ 的导出 SI 单位是韦伯 [Wb]。

#h2[D.15　磁通密度]

穿过垂直于磁场 $arrow(H)$ [A/m] 的单位面积的磁通线数 $Phi_M$ [Wb] 称为磁通密度 $arrow(B)$ [T]。磁通密度 $arrow(B)$ [T] 与磁场 $arrow(H)$ [A/m] 的关系常用下式描述 [4]：

#eqn("D.31", $ arrow(B) = mu_0 (arrow(H) + arrow(M)) $)

其中 $mu_0$ [H/m] 是真空磁导率，$arrow(M)$ [A/m] 是磁化矢量。真空中 $arrow(B)$ [T] 与 $arrow(H)$ [A/m] 成正比，比例常数取决于物理单位。材料内部二者不同且不成正比（非线性关系）。磁通密度矢量 $arrow(B)$ 的另一种记号是：

#eqn("D.32", $ arrow(B) = mu_0 mu_r arrow(H) $)

其中 $mu_r$ 是被磁通穿过的材料的复相对磁导率。

特斯拉 [T] 是磁感应（磁通密度）的导出 SI 单位。1 特斯拉等于 1 韦伯每平方米 [Wb/m²]。根据洛伦兹力定律（见附录 E.5），带 1 库仑 [C] 电荷的粒子以 1 米每秒 [m/s] 速度垂直穿过 1 特斯拉 [T] 磁场时，受到的力大小为 1 牛顿 [N]。

$"T" = ("V"·"s")/"m"^2 = "N"/("A"·"m") = "J"/("A"·"m"^2) = ("H"·"A")/"m"^2 = "Wb"/"m"^2$

其中 T = 特斯拉，V = 伏特，s = 秒，m = 米，N = 牛顿，A = 安培，J = 焦耳，H = 亨利，Wb = 韦伯。$1$ T $= 10 000$ G。

$1 thin "mT" = 1 · 10^(-3) "T" = 10$ G。

$1 thin "pT" = 1 · 10^(-12) "T" = 1 · 10^(-8)$ G。

磁通密度 $B$ [T] 的分贝值表示为 ["dBpT"] $= 20 log_10 (B/(1 thin "pT"))$，相对于 1 pT。

高斯 [G] 是磁感应（也称磁通密度）的测量单位：$1$ G $= 1 · 10^(-4)$ T $= 0.1$ mT。

#h2[D.16　电磁场]

电磁场可视为电场 $arrow(E)$ [V/m] 与磁场 $arrow(H)$ [A/m] 的组合。电场 $arrow(E)$ [V/m] 由静电荷产生，磁场 $arrow(H)$ [A/m] 由运动电荷（电流）产生。电荷与电流如何与电磁场相互作用由麦克斯韦方程和洛伦兹力定律描述（见附录 E.5）。

坡印廷矢量 #footnote[坡印廷矢量表示电磁场的有向能流（单位面积单位时间的能量传递）。坡印廷矢量的 SI 单位是瓦特每平方米 [W/m²]。它以发现者约翰·亨利·坡印廷命名，他于 1884 年首次推导出该矢量。] $arrow(S)$ [W/m²] 表示电磁波的传播方向。$arrow(S)$ [W/m²] 定义为两个矢量场 $arrow(E)$ [V/m] 与 $arrow(H)^*$ [A/m] 的叉积 [1]：

#eqn("D.33", $ arrow(S) = arrow(E) × arrow(H)^* $)

其中 $arrow(H)^*$ [A/m] 是 $arrow(H)$ [A/m] 的复共轭。对于时变场应用，常需要求平均功率密度 $arrow(S)_"av"$ [W/m²]。时间平均坡印廷矢量 $arrow(S)_"av"$ [W/m²] 可写为 [1]：

#eqn("D.34", $ arrow(S)_"av" = 1/2 op("Re")(arrow(E) × arrow(H)^*) $)

其中因子 $1\/2$ 出现是因为 $arrow(E)$ [V/m] 与 $arrow(H)$ [A/m] 场表示峰值。

对于均匀平面波（远场电磁场：波阻抗 $Z_w$ [Ω] 等于本征阻抗 $eta$ [Ω]）在无损耗介质（$epsilon_r = 1$ 且 $mu_r = 1$）中，平均功率密度 $S_"av"$ [W/m²] 的计算可简化为：

#eqn("D.35", $ S_"av" = 1/2 |arrow(E)| · |arrow(H)| = |arrow(E)|^2/(2|eta|) = (|arrow(H)|^2 |eta|)/2 $)

其中 $|arrow(E)|$ [V/m] 是电场幅度（大小），$|arrow(H)|$ [A/m] 是磁场幅度，$|eta|$ [Ω] 是波传播介质的本征阻抗。对于 $arrow(E)$ [V/m] 与 $arrow(H)$ [A/m] 的 RMS 值，因子 $1\/2$ 可省略。对于自由空间，$|eta|$ 可设为 $eta_0 = 377 thin Omega$。

辐射电磁场功率密度 $S$ 的导出 SI 单位是瓦特每平方米 [W/m²]。[dBmW/m²] $= 20 log_10 (S/(1 thin "mW/m²"))$ 是功率密度 $S$ [W/m²] 相对于 1 mW/m² 的分贝值。

#h2[参考文献]

#ref-entry[[1] Constantine A. Balanis. Antenna Theory – Analysis and Design. 3rd edition. John Wiley & Sons Inc., 2005.]
#ref-entry[[2] Arthur von Hippel. Dielectrics and Waves. Artech House, 1954.]
#ref-entry[[3] Sophocles J. Orfanidis. Electromagnetic Waves and Antennas. Rutgers University, Aug. 1, 2016. URL: https://www.ece.rutgers.edu/~orfanidi/ewa/.]
#ref-entry[[4] Clayton R. Paul and Syed A. Nasar. Introduction to electromagnetic fields. McGraw-Hill, 1982.]
#ref-entry[[5] John S. Seybold. Introduction to RF Propagation. John Wiley & Sons Inc., 2005.]
