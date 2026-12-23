#import "../template.typ": *

= 第 9 章　公式表

== 常数

法拉第常数 $F = 96485$ C/mol，元电荷 $e = 1.60217662 dot 10^(-19)$ C，气体常数 $R = 8.314$ J/mol/K。

== 公式

#eqn("1.19")[$ j_("⊥") = n F N_("⊥") quad "（法拉第定律）" $]
#eqn("1.27")[$ j_("⊥") = j^* ( (c_("R")) / (c_("R,eq")) e^(alpha_("O") F eta \/ (R T)) - (c_("O")) / (c_("O,eq")) e^(- alpha_("R") F eta \/ (R T)) ) quad "（Butler–Volmer 方程）" $]
#eqn("1.35")[$ V_("cell") = V_("eq") + eta_("c") - eta_("a") - Delta phi - Delta V quad "（电池电压）" $]
#eqn("2.25")[$ bold(N)_i = c_i bold(u) - D_i (nabla c_i + z_i c_i (F) / (R T) nabla phi) quad "（能斯特–普朗克方程）" $]
#eqn("2.31")[$ kappa = (F^2) / (R T) sum_i z_i^2 D_i c_i quad "（离子电导率）" $]
#eqn("2.42")[$ D_("a") equiv t_- D_+ + t_+ D_- = (2 D_+ D_-) / (D_+ + D_-) quad "（双极扩散系数）" $]
#eqn("2.57")[$ k_("m0") = sqrt((pi D) / (4 t)) , quad k_("m")^infinity = (5 D) / R quad "（Sand / 充分发展球形颗粒）" $]
#eqn("3.15")[$ (partial (epsilon c)) / (partial t) = - nabla dot bold(N) + a N_("⊥") quad "（守恒方程）" $]
#eqn("3.67")[$ cal(E) approx 1 / (1 + j \/ J_("D") + j \/ (2 J_kappa)) quad "（有效性因子）" $]
#eqn("4.24")[$ (chevron.l C chevron.r) / (C_("max")) = e^(- integral (a_("s")) / (1\/k + 1\/k_("m")) d t) quad "（单电池颗粒 SOC）" $]
#eqn("5.5")[$ p_("c") = p_("l") - p_("g") = (2 gamma cos theta.alt) / r quad "（Laplace 压力）" $]
#eqn("5.11")[$ - (dif p_("l")) / (dif x) = (mu U_("l")) / (K k) quad "（Darcy 定律）" $]
#eqn("5.13")[$ (dif s) / (dif x) = - (lambda mu) / (p_("t") K) U_("l") s^3 , quad "忽略" p'_("g") quad "（水饱和度）" $]
#eqn("6.4")[$ F_("D") = 3 pi mu d (w_("g") - w_("l")) quad "（Stokes 阻力）" $]
#eqn("6.9")[$ epsilon = (W_("g")) / (w_("S") + W_("l") + W_("g") \/ epsilon_max) quad "（气泡气体分数）" $]
#eqn("7.9")[$ Delta p_("f") = (12 mu W_("l")) / (l^2) h quad "（平面 Hagen–Poiseuille）" $]
#eqn("7.27")[$ eta_0 = b ln( (j \/ (cal(E) J^*)) / ( (c_("m")) / (c_("in")) (1 - j \/ j_("lim")) ) ) quad "（活化过电位）" $]

与特征电流密度 $J_("D") = n F D c_0 \/ L$、$J_kappa = b kappa \/ L$ 和 $J^* = a L j^*$ 相关的多孔电极方程为
#eqn("3.44")[$ c' = i / (n F D) $]
#eqn("3.45")[$ eta' = i / kappa $]
#eqn("3.46")[$ i' = a j^* (c) / (c_0) e^(eta \/ b) $]

== 不在公式表中的内容

上述方程代表本书可视为最重要公式的选集。不过还有许多相关方程未列出，原因可能是假定它们已广为人知、应熟记，或可由上述公式推导。下面较详细地讨论这些类别。

=== 假定的背景知识

这一类别包括例如直径为 $d$ 的球体面积（$pi d^2$）和体积（$pi d^3 \/ 6$）、理想气体定律（$p V_("m") = R T$）、欧姆定律（$bold(i) = kappa bold(E)$）、体积 $V$ 所受浮力（$F_("b") = rho g V$）、一般守恒方程（$(partial c) \/ (partial t) = - nabla dot bold(N) + S$）、对流–扩散方程（$(partial c) \/ (partial t) + bold(u) dot nabla c = D nabla^2 c$）以及静水压 $p_("h") approx (1 - epsilon) rho g h$。

=== 本课程需熟记的内容

应熟记的内容包括符号表一节末尾或 4.1.2 节讨论的约定和定义，活化过电位的定义（$eta = (E - phi) - (E - phi)_("eq")$），球体的 Bruggeman 关系 $tau^2 approx epsilon^(-1\/2)$ 和圆柱的 $tau^2 approx epsilon^(-1)$，一些关系如 $alpha_("O") + alpha_("R") = 1$，能量/电压效率定义（伽伐尼电池 $phi_("e") = V_("cell")\/V_("eq")$，电解池 $phi_("e") = V_("eq")\/V_("cell")$），以及：

#eqn("2.28")[$ bold(i) = sum_i z_i F bold(N)_i quad "（离子电流密度）" $]
#eqn("3.42")[$ eta_0 = b ln( j / (J^* cal(E)) ) , quad "（多孔电极入口过电位）" $]
#eqn("3.67")[$ cal(E) approx 1 / (1 + j \/ J_("D") + j \/ (2 J_kappa)) quad "（有效性因子）" $]
#eqn("1.20")[$ N_("⊥") = k c^r quad "（r 级反应）" $]
#eqn("3.11")[$ D = epsilon / tau^2 D_("m") quad "（有效输运系数）" $]
#eqn("3.4")[$ a = (1 - epsilon) a_("s") quad "（体积表面积）" $]
#eqn("3.19")[$ 0 = - nabla dot bold(i) - a j_("⊥") quad "（电荷守恒）" $]

将式 (3.67) 代入式 (3.42) 得
#eqn("3.69")[$ eta_0 approx 2 b ln( j / sqrt(a j^*) sqrt(1 \/ (2 kappa b) + 1 \/ (n F D c_0)) ) . $]
有效性因子的表达式也可由公式表中的公式推导#footnote[对多孔电极方程 (3.B.96) 关于 $x$ 求导并代入式 (3.B.97)，得 $dif^2 c \/ dif (x\/L)^2 = M^2 c$，其中 $M^2 = J^* e^(eta\/b) \/ J_("D")$；对恒定 $M^2 >> 1$，解为 $c = c_0 e^(- M x\/L)$，利用式 (3.42) 有效性因子 $cal(E) = chevron.l c chevron.r \/ c_0 = 1\/M = J_("D") \/ j$。对欧姆限制 $M approx j \/ (2 J_kappa)$，对二元电解质 $M = (1 + r + alpha) \/ 2 (j \/ J_("D"))$。]，但记住这些可能更容易。下一段考虑一些可由公式表推导的关系，因此不必一定记住。

=== 由公式表推导

- 由能斯特–普朗克方程 (2.25)，可推导中性粒子的对流–扩散通量 $bold(N) = bold(u) c - D nabla c$、欧姆定律 $bold(i) = - kappa nabla phi$、离子电导率 $kappa = (F^2 \/ (R T)) sum z_i^2 D_i c_i$，以及玻尔兹曼分布（零通量离子 $i$ 的 $c prop e^(- z_i (F) \/ (R T) phi)$）。
- 由法拉第定律和菲克定律 $N_("⊥") = D Delta c \/ delta$，可推出极限电流密度 $j_("lim") = D Delta c \/ (n F delta)$。由 Sand 方程 (2.57) 得增长边界层的传质系数为 $k_("m") equiv N_("⊥") \/ Delta c = D \/ delta = sqrt(pi D \/ (4 t))$，即式 (4.19)。
- Stokes 上升速度 $w_("S") = rho g d^2 \/ (18 mu)$ 由令 $F_("b") = rho g pi d^3 \/ 6$ 等于 Stokes 阻力得到，适用于 $rho w_("S") d \/ mu ≲ 1$。
- 给出了电池颗粒的荷电状态 $ "SoC" = chevron.l C chevron.r \/ C_("max")$，包括小时间和大时间下的 $k_("m") = N_("⊥") \/ (C_("max") - chevron.l C chevron.r)$。对依赖浓度的 Tafel 动力学，一级反应速率系数可由 $k = N_("⊥") \/ c = j^* e^(eta\/b) \/ (n F)$ 得到。
- 由 Butler–Volmer 方程 (1.27)，可推导与浓度无关的 Butler–Volmer 动力学 $j_("⊥") = j^* (e^(alpha_("O") F eta \/ (R T)) - e^(- alpha_("R") F eta \/ (R T)))$、对称动力学 $eta = b "asinh"(j_("⊥") \/ (2 j^*))$、Tafel 动力学 $j_("⊥") = j^* (c \/ c_0) e^(eta\/b)$、与浓度无关的线性动力学 $j_("⊥") = j^* F eta \/ (R T)$#footnote[对小变量用 $e^(alpha_("O") F eta \/ (R T)) approx 1 + alpha_("O") F eta \/ (R T)$，并利用 $alpha_("O") + alpha_("R") = 1$。]，以及能斯特方程 $V_("eq") = phi_("eq") + (R T) \/ F ln((k_("O") c_("R,eq")) \/ (k_("R") c_("O,eq")))$。对依赖浓度的 Tafel 情形，活化过电位与浓差过电位的表达式为
#eqn("2.10")[$ eta = b ln( j / j^* (c_("eq")) / c ) = b ln( j / j^* ) + b ln( (c_("eq")) / c ) . $]
