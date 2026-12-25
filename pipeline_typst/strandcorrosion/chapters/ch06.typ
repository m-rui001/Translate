#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 6 章　锈胀开裂先张法混凝土结构的预应力损失与传递长度预测]

#heading(level: 2)[6.1　引言]

预应力混凝土因经济、耐久、性能优越而在工程结构中广泛应用 [8, 13]。然而，近年来多起事故引发了人们对既有预应力混凝土结构安全性的关注 [17, 18]。导致 PC 结构劣化的因素很多，钢绞线腐蚀是主要因素之一 [28, 39]。评估锈胀开裂引起的预应力损失与传递长度，对既有混凝土结构的适用性和安全性十分必要。

腐蚀引起预应力损失的评估是一个复杂问题。锈蚀钢绞线截面减小、混凝土开裂和黏结退化均可导致预应力损失。与后张法混凝土构件相比，锈胀开裂和黏结退化对先张法混凝土结构有效预应力的影响更大。如何评估锈胀开裂引起的先张法混凝土结构预应力损失仍需进一步研究。已有大量研究阐明了钢绞线直径、有效预应力、混凝土强度及保护层厚度对传递长度的影响 [9, 23, 24, 33]，但上述研究未考察腐蚀对 PC 结构传递长度的影响，锈胀开裂 PC 梁的传递长度预测也有待深入研究。Youakim 等 [37] 根据应变协调与力平衡原理评估了预应力混凝土结构的长期预应力损失。Kottari 等 [16] 进一步改进了 AASHTO-LRFD 规范提出的预应力损失计算方法，并研究了混凝土龄期、相对湿度、钢筋数量和混凝土强度等参数的敏感性。为确保钢绞线预应力的有效传递，钢绞线与混凝土界面的有效黏结非常重要。当 PC 梁处于腐蚀环境时，混凝土中的钢绞线将逐渐锈蚀 [17, 18, 20, 29, 41]。

锈胀开裂降低钢绞线黏结性能，对结构中有效预应力的传递产生不利影响，最终使结构性能劣化 [3, 14, 19, 30, 38, 40]。与其他混凝土结构相比，预应力传递对 PC 结构尤为重要。锈胀开裂降低钢绞线黏结应力，对传递长度产生不利影响。研究者对锈蚀预应力钢绞线的黏结行为进行了试验研究，结果表明黏结应力随腐蚀程度增加先增大到一定程度，然后减小 [7, 21, 22, 34, 35]。

本章提出评估锈蚀结构预应力损失的分析模型，考虑混凝土开裂与黏结退化的耦合效应；然后提出结合霍耶效应与锈胀裂缝耦合效应的 PC 梁传递长度预测分析模型。

#heading(level: 2)[6.2　锈胀压力计算]

钢绞线腐蚀会引起混凝土结构开裂并降低混凝土与钢绞线之间的黏结强度，导致钢绞线预应力损失。预应力损失评估中必须考虑混凝土开裂与黏结退化的影响。

当锈胀引起的环向拉应力大于混凝土抗拉强度时，假定混凝土开裂。腐蚀引起的混凝土开裂情况见图 6.1。PC 结构中常用七丝钢绞线作为预应力筋。钢绞线在不利环境中腐蚀时，腐蚀首先从钢绞线外侧开始，如图 6.1 所示。钢绞线锈蚀后，腐蚀损失 $rho$ 可表示为

#eqn("6.1", $ rho = (6 Delta A)/(A_p) , $)

其中 $Delta A$ 为单根钢丝的面积损失，$Delta A = 2/3 pi (R_0^2 - R_rho^2)$；$A_p$ 为锈蚀钢绞线截面积；$R_0$ 为腐蚀前钢丝半径；$R_rho$ 为腐蚀后钢丝半径。

根据等体积原理，单位长度钢绞线的体积减小量 $Delta V_w$ 可写为

#eqn("6.2", $ Delta V_w = 1/(gamma - 1) (Delta V_c + Delta V_e) , $)

其中 $Delta V_w = 4 pi (R_0^2 - R_rho^2)$；$gamma$ 为锈胀率；$Delta V_c$ 为单位长度孔隙和裂缝中腐蚀产物的体积；$Delta V_e$ 为单位长度混凝土的体积变化，$Delta V_e = 4 pi (R_t^2 - R_0^2)$，$R_t$ 为含腐蚀产物钢丝的半径。

#imgfig("6.1", [钢绞线腐蚀引起的混凝土开裂], "figures/fig6_1.svg", width: 56%)

填充孔隙和裂缝的腐蚀产物单位长度体积可表示为 [2]：

#eqn("6.3", $ Delta V_c = 4 pi (R_t - R_0)(R_u - R_t) , $)

其中 $R_u$ 为开裂区半径。

由式 (6.1)～式 (6.3) 可计算膨胀压力引起的混凝土位移 $u_c$：

#eqn("6.4", $ u_c = R_t - R_0 = ((gamma - 1) A_p rho)/(4 pi (R_u + R_0)) . $)

采用弹性厚壁圆筒理论阐明混凝土应力状态。未开裂混凝土中的环向应力 $sigma_theta(t)$ 和径向位移 $u(t)$ 为 [32]：

#eqn("6.5a", $ sigma_theta (t) = (R_u^2 P_u)/(R_c^2 - R_u^2) (1 + (R_c^2)/(t^2)) , $)
#eqn("6.5b", $ u(t) = (R_u^2 P_u)/(E_c (R_c^2 - R_u^2)) [ (1 + nu_c)(R_c^2)/t + (1 - nu_c) t ] , $)

其中 $t$ 为未开裂混凝土区的半径，$R_u <= t <= R_c$，$R_c = R_0 + C$，$C$ 为混凝土保护层厚度；$P_u$ 为膨胀压力，作用在开裂区与未开裂区界面；$E_c$ 为混凝土弹性模量；$nu_c$ 为混凝土泊松比。

根据同一位置应力分布的等效原理，未开裂区与开裂区界面处混凝土拉应力 $sigma_theta(R_u)$ 应等于混凝土抗拉强度 $f_t$，即 $sigma_theta(R_u) = f_t$。由式 (6.5a) 可得未开裂区与开裂区界面的膨胀压力：

#eqn("6.6", $ P_u = f_t (R_c^2 - R_u^2)/(R_c^2 + R_u^2) . $)

将式 (6.6) 代入式 (6.5b) 可计算未开裂混凝土的径向位移 $u(t)$。假定开裂混凝土中的径向位移 $u(r)$ 仍满足线性分布原理，则径向位移可表示为

#eqn("6.7", $ u(r) = (f_t R_u^2)/(E_c (R_c^2 + R_u^2)) [ (1 + nu_c)(R_c^2)/r + (1 - nu_c) r ] , $)

其中 $r$ 为开裂混凝土区半径，$R_0 <= r <= R_u$。

开裂混凝土中的环向应力 $sigma_theta(r)$ 可表示为 [27]：

#eqn("6.8", $ sigma_theta (r) = cases(
  E_c epsilon_theta (r) & quad epsilon_theta (r) <= epsilon_(c t) ,
  f_t [1 - 0.85 (epsilon_theta(r) - epsilon_(c t))/(epsilon_1 - epsilon_(c t))] & quad epsilon_(c t) < epsilon_theta(r) <= epsilon_1 ,
  0.15 f_t & quad epsilon_theta(r) > epsilon_1
) , $)

其中 $sigma_theta(r)$ 为混凝土环向应力，$epsilon_theta(r)$ 为混凝土环向应变；$epsilon_(c t)$ 和 $epsilon_u$ 分别为混凝土抗拉强度对应的应变和混凝土极限应变；$epsilon_1$ 为混凝土抗拉强度 15% 对应的应变；$epsilon_u$ 为混凝土极限应变。

保护层开裂前，膨胀压力由未开裂混凝土的约束应力和开裂混凝土的残余拉应力共同抵抗。钢绞线与混凝土界面的膨胀压力 $P_c$ 可表示为

#eqn("6.9", $ P_c (R_0) = P_u R_u + integral_(R_0)^(R_u) sigma_theta (r) dif r . $)

保护层开裂后，混凝土中的残余抗拉强度主要用于抵抗腐蚀产物产生的膨胀压力。钢绞线—混凝土界面的膨胀压力可改写为 [12, 32]

#eqn("6.10", $ P_c (R_0) = integral_(R_0)^(R_c) sigma_theta (r) dif r . $)

#heading(level: 3)[6.2.1　锈胀开裂下的预应力损失预测模型]

#heading(level: 4)[6.2.1.1　锈蚀钢绞线中的应力变化]

将半梁单元编号为 1 至 $n$，如图 6.2 所示。对于任意单元 $i$，钢绞线应力 $f_(p, i)$ 可表示为

#eqn("6.11", $ f_(p, i) = f_(p, i+1) - Delta f_(p, i) , $)

其中 $Delta f_(p, i)$ 为锈蚀钢绞线第 $i$ 单元的局部应力变化，$1 <= i <= n$。

外丝与混凝土的接触面积 $S$ 等于表面积的 2/3，可写为 $S = 4/3 pi R_(rho, i) l_i$，$R_(rho, i)$ 为第 $i$ 单元锈蚀钢丝的残余半径，$l_i$ 为单元长度。锈蚀钢绞线的局部应力变化可写为

#eqn("6.12", $ Delta f_(p, i) = (6 S)/(A_(p, i)(eta)) tau_eta , $)

其中 $A_(p, i)(eta)$ 为第 $i$ 单元锈蚀钢绞线的残余截面积。

#imgfig("6.2", [锈蚀钢绞线中的应力变化], "figures/fig6_2.svg", width: 82%)

#heading(level: 4)[6.2.2　钢绞线腐蚀引起的黏结退化]

腐蚀会减小钢绞线的几何形状，锈胀开裂会降低混凝土约束，这些因素均影响锈蚀钢绞线的黏结性能。黏结强度可从约束应力、膨胀压力和黏结应力等方面评估。锈蚀钢绞线的黏结应力 $tau_eta$ 可表示为

#eqn("6.13", $ tau_eta = tau_a + tau_b + tau_c , $)

其中 $tau_a$ 为黏结界面的粘结应力；$tau_b$ 为混凝土约束应力；$tau_c$ 为膨胀压力引起的黏结应力。

锈蚀钢绞线的粘结应力可表示为 [5]：

#eqn("6.14", $ tau_a = (k A_r [cot delta + tan(delta + theta)])/(pi D s_r) f_(c o h) , $)

其中 $k$ 为横向肋数量；$A_r$ 为平面内肋与钢绞线轴线成直角的面积；$delta$ 为肋倾角；$theta$ 为钢绞线与混凝土之间的摩擦角；$D$ 和 $s_r$ 分别为钢绞线直径和肋间距；$f_(c o h)$ 为粘结应力系数。

混凝土周围约束应力表示为 [11]：

#eqn("6.15", $ tau_b = (k C_r tan(delta + theta))/(pi) p_x , $)

其中 $C_r$ 为形状系数常数；$p_x$ 为黏结破坏时的最大压力。

膨胀压力引起的黏结应力可表示为

#eqn("6.16", $ tau_c = k_c P_c , $)

其中 $k_c$ 为锈蚀钢绞线与开裂混凝土之间的摩擦系数。

将式 (6.14)～式 (6.16) 代入式 (6.13)，可得锈蚀钢绞线的黏结应力。对于先张法混凝土结构，预应力通过粘结应力从钢绞线传递至混凝土。在锈胀开裂与黏结退化已可估算的基础上，可提出腐蚀引起的预应力损失模型：未锈蚀钢绞线有效预应力与锈蚀钢绞线有效预应力之差即为腐蚀引起的预应力损失。锈蚀钢绞线的有效预应力可基于应变协调与力平衡方程评估。

#heading(level: 4)[6.2.3　预应力损失计算流程]

对于锈蚀先张法混凝土结构，梁端钢绞线预应力为零，即 $f_(p, 1) = 0$。锈蚀钢绞线拉力 $T_(p, i)$ 可计算为

#eqn("6.17", $ T_(p, i) = f_(p, i) A_(p, i)(eta) . $)

锈蚀后第 $i$ 单元钢绞线的应变变化 $Delta epsilon_(p, i)$ 可表示为

#eqn("6.18", $ Delta epsilon_(p, i) = (T_(p i))/(E_p A_p) - (T_(p, i))/(E_p A_(p, i)(eta)) , $)

其中 $T_(p i)$ 为第 $i$ 单元未锈蚀钢绞线的初始预应力；$E_p$ 为钢绞线弹性模量。

当锈蚀钢绞线应力等于有效预应力时，为保持应变协调，混凝土应变变化 $Delta epsilon_(c, i)$ 应等于锈蚀钢绞线位置应变变化 $Delta epsilon_(p, i)$，即 $Delta epsilon_(c, i) = Delta epsilon_(p, i)$。锈蚀后第 $i$ 单元混凝土应变 $epsilon_(c p, i)$ 应写为

#eqn("6.19", $ epsilon_(c p, i) = (T_(p i))/(E_c) (1/A + (e_p^2)/(I)) - Delta epsilon_(c, i) , $)

其中 $e_p$ 为钢绞线偏心距；$A$ 为混凝土截面面积；$I$ 为混凝土毛截面惯性矩。

本研究主要研究钢绞线腐蚀引起的预应力损失，不考虑普通钢筋锈蚀。梁截面应变分布见图 6.3。受拉区钢筋应变 $epsilon_(s, i)$ 和受压区钢筋应变 $epsilon'_ (s, i)$ 可写为

#eqn("6.20", $ epsilon_(s, i) = (h_x - a_s)/(h_x - a_p) epsilon_(c p, i) , $)
#eqn("6.21", $ epsilon'_ (s, i) = (h - h_x - a'_s)/(h_x - a_p) epsilon_(c p, i) , $)

其中 $h$ 为梁高；$h_x$ 为重力中心至混凝土梁的长度；$a_p$ 和 $a_s$ 分别为钢绞线中心和受拉钢筋中心至梁底的距离；$a'_s$ 为受压钢筋中心至混凝土梁顶的高度。

#imgfig("6.3", [截面应变分布], "figures/fig6_3.svg", width: 50%)

钢筋应力—应变行为可采用弹塑性本构模型描述 [11]：

#eqn("6.22", $ f_s = cases(
  E_s epsilon_s & quad epsilon_s <= epsilon_(s y) ,
  f_(s y) + E_(s p)(epsilon_s - epsilon_(s y)) & quad epsilon_s > epsilon_(s y)
) , $)

其中 $f_s$ 为钢筋应力；$epsilon_s$ 为钢筋应变；$E_s$ 为钢筋弹性模量，$E_(s p)$ 为钢筋硬化模量；$f_(s y)$ 为钢筋屈服强度；$epsilon_(s y)$ 为钢筋屈服应变。

$F_(s, i)$ 为受拉区钢筋力，$F'_ (s, i)$ 为受压区钢筋力，可写为

#eqn("6.23", $ F_(s, i) = A_s f_s (epsilon_(s, i)) , quad F'_ (s, i) = A'_s f_s (epsilon'_ (s, i)) , $)

其中 $A_s$ 为受拉区钢筋截面积，$A'_s$ 为受压区钢筋截面积；$f_s(epsilon_(s, i))$ 为受拉区钢筋应力，$f_s(epsilon'_ (s, i))$ 为受压区钢筋应力。

混凝土受拉力学行为可用线弹性本构律模拟 [25]，受压力学行为采用文献 [6] 提出的混凝土非线性本构律描述。混凝土应力—应变曲线表示为

#eqn("6.24", $ f_c = cases(
  f'_c [2 (epsilon_c/epsilon_0) - (epsilon_c/epsilon_0)^2] & quad "受压" ,
  E_c epsilon_c & quad "受拉"
) , $)

其中 $f_c$ 为混凝土应力，$epsilon_c$ 为混凝土应变，$f'_c$ 为混凝土抗压强度，$epsilon_0$ 为混凝土抗压强度对应应变，取 0.002。

混凝土总力 $C_i$ 表示为

#eqn("6.25", $ C_i = integral_(A_c) f_c dif A_c , $)

其中 $A_c$ 为损伤混凝土截面区域。

对于锈蚀先张法混凝土结构，预应力钢绞线、钢筋和混凝土中的力应满足平衡方程：

#eqn("6.26", $ C_i + F'_(s, i) - T_(p, i) - F_(s, i) = 0 . $)

综上所述，本文提出考虑混凝土开裂与黏结退化耦合效应的新模型评估锈蚀引起的预应力损失。预应力损失计算流程见图 6.4。

#imgfig("6.4", [预应力损失计算流程图], "figures/fig6_4.svg", width: 68%)

#heading(level: 3)[6.2.4　有效预应力评估]

#heading(level: 4)[6.2.4.1　加速腐蚀与数据测量]

混凝土采用普通硅酸盐水泥浇筑。混凝土配合比为：细骨料 676 kg/m³，水泥 417 kg/m³，粗骨料 1026 kg/m³，水灰比 0.44。为加速腐蚀过程，在混凝土中掺加氯化钠。混凝土构件养护 28 d 后测得单轴抗压强度为 44.1 MPa。

试验参数见表 6.1。为研究不同应力和腐蚀水平下的预应力损失，设计四个钢绞线应力水平：0、$0.25 f_p$、$0.5 f_p$ 和 $0.75 f_p$，其中 $f_p = 1860$ MPa。A 组和 B 组的腐蚀时间分别为 15 d 和 20 d。

#tableblock("6.1", [混凝土抗压强度], {
  datatable(
    ([梁编号（预应力）], [PA0], [PA1], [PA2], [PA3], [PB0], [PB1], [PB2], [PB3]),
    ([抗压强度（MPa）], [42.8], [43.5], [44.8], [43.9], [41.6], [45.9], [43.4], [46.8]),
    widths: (1.8fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    size: 8.0pt,
  )
})

试验设计 8 根混凝土梁，截面 130 mm × 150 mm，长 2000 mm。试验梁配置直径 15.2 mm 的七丝钢绞线，所选钢绞线屈服强度为 1830 MPa，极限强度为 1910 MPa。梁内采用直径 6 mm、间距 100 mm 的箍筋，梁底设置 2 根直径 6 mm 钢筋作为纵向钢筋。带肋钢筋屈服强度为 400 MPa，极限强度为 540 MPa。试件详图见图 6.5。普通钢筋保护层厚度 30 mm，钢绞线保护层厚度 42.4 mm。

#imgfig("6.5", [试件详图], "figures/fig6_5.svg", width: 82%)

混凝土抗压强度列于表 6.2。本试验采用电化学方法加速钢绞线腐蚀。仅考虑腐蚀对钢绞线预应力损失的影响，在钢筋表面涂覆环氧树脂以防腐蚀。加速腐蚀装置由直流电源和不锈钢板组成，钢绞线连接阳极，不锈钢板连接阴极，采用 10% 氯化钠溶液作为腐蚀溶液；采用恒电位仪对钢绞线施加直流电流，加速腐蚀时工作电流为 0.1 A。

#tableblock("6.2", [试验参数], {
  datatable(
    ([混凝土梁编号], [PA0], [PA1], [PA2], [PA3], [PB0], [PB1], [PB2], [PB3]),
    (
      ([腐蚀时间（d）], [15], [15], [15], [15], [20], [20], [20], [20]),
      ([预应力（MPa）], [0], [$0.25 f_p$], [$0.5 f_p$], [$0.75 f_p$], [0], [$0.25 f_p$], [$0.5 f_p$], [$0.75 f_p$]),
    ),
    widths: (1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    size: 8.0pt,
  )
})

加速腐蚀后，采用分辨率 0.01 mm 的便携式显微镜测量混凝土表面每隔 10 cm 的裂缝宽度。测量钢绞线纵向平均质量损失以反映整体区域钢绞线的腐蚀水平；测量每 10 cm 区段的平均质量损失以反映不同区域腐蚀程度的变化。

#tableblock("6.3", [试验结果汇总], {
  datatable(
    ([梁编号], [PA0], [PA1], [PA2], [PA3], [PB0], [PB1], [PB2], [PB3]),
    (
      ([$rho_c$（%）], [7.05], [7.47], [8.35], [9.41], [10.45], [11.52], [12.48], [14.69]),
      ([$F_c$（kN）], [5.0], [8.5], [11.5], [14.0], [4.5], [7.0], [9.5], [11.5]),
      ([$F_u$（kN）], [38.0], [42.0], [45.5], [48.0], [28.3], [31.0], [33.5], [36.7]),
      ([$F_(e, t)$（kN）], [0.0], [52.6], [89.7], [120.7], [0.0], [37.5], [56.4], [74.0]),
      ([$f_(e, t)$（MPa）], [0.0], [409.0], [704.1], [958.5], [0.0], [304.9], [463.6], [624.0]),
      ([归一化预应力损失（%）], [0.0], [12.0], [24.3], [31.3], [0.0], [34.4], [50.2], [55.3]),
    ),
    widths: (1.9fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    size: 8.0pt,
  )
}, note: [注：$rho_c$ 为质量损失，$F_c$ 为开裂荷载，$F_u$ 为极限荷载，$F_(e, t)$ 为预压力，$f_(e, t)$ 为有效预应力。])

本研究中采用均匀腐蚀模型预测预应力损失，预测结果较为合理。为反映钢绞线纵向腐蚀损失和混凝土构件裂缝宽度变化，以 10 cm 间隔给出混凝土构件裂缝宽度和钢绞线质量损失。预应力会加速锈胀开裂。研究表明，锈蚀钢筋质量损失与锈胀裂缝宽度密切相关 [15]。综上，采用混凝土裂缝宽度评估锈蚀钢绞线质量损失是可行的。

对比表 6.3 试验数据，将钢绞线应力水平从 0 提高到 $75% f_p$，质量损失平均增加 37.0%，表明预应力会加速钢绞线质量损失。PA0 与 PA3 的质量损失分别为 7.05% 和 9.41%，PB0 与 PB3 的质量损失分别为 10.45% 和 14.69%。

#heading(level: 4)[6.2.5　有效预应力评估]

目前评估预应力混凝土结构有效预应力主要有四种方法 [4]：(1) 将钢绞线切割至代表性长度测量钢绞线应变变化；(2) 通过荷载试验确定开裂荷载；(3) 测量预应力钢绞线重心处混凝土纵向应变随时间的变化；(4) 确定在小型圆柱孔中闭合裂缝所需的侧向压力。四种方法均需对试验结果进行处理后才能计算有效预应力。

如图 6.6 所示，采用四点受弯试验获得锈蚀试件的荷载—挠度曲线。试验梁弯曲跨度为 600 mm，净跨 1800 mm，单调加载，荷载值由压力传感器测量；采用电子数显千分表测量加载点、支座点和跨中的竖向挠度。试验梁荷载—挠度曲线通过跨中位移反映，见图 6.7。梁的开裂荷载与极限荷载见表 6.3。随着施加荷载增大，梁挠度相应增大；当施加荷载达到破坏荷载时，荷载突然下降，试验梁破坏。

#imgfig("6.6", [加载试验示意图], "figures/fig6_6.svg", width: 82%)

#imgfig("6.7", [荷载—挠度曲线], "figures/fig6_7.svg", width: 58%)

加载试验过程中，一旦拉应力超过混凝土抗拉强度，试验梁底部出现裂缝。混凝土开裂临界条件可表示为

#eqn("6.27", $ f_t = f_(p, eta) A_p (eta) (1/(A_c) + (e_p)/(I_c) y_b) - (M_s)/(I_c) y_b - (M_c)/(I_c) y_b , $)

其中 $f_(p, eta)$ 为锈蚀 PC 梁中的有效预应力；$A_p(eta)$ 为锈蚀钢绞线剩余截面积；$y_b$ 为中性轴至梁底的距离；$M_s$ 为梁自重引起的弯矩；$M_c$ 为开裂弯矩；$I_c$ 为损伤混凝土全截面惯性矩。

按表 6.3 可估算锈蚀预应力混凝土结构的有效预压力与预应力损失。研究发现，钢绞线高应力会加速腐蚀引起的预应力损失：PA1 与 PA3 的预应力损失分别为 12.0% 和 31.3%；PB1 与 PB3 的预应力损失分别为 34.4% 和 55.3%。本试验中将钢绞线应力水平从 $25% f_p$ 提高到 $75% f_p$，腐蚀引起的预应力损失增加 20.1%。

#heading(level: 3)[6.2.6　预应力损失模型验证]

评估腐蚀引起的预应力损失时，黏结退化是关键因素，需首先明确。为研究钢绞线腐蚀对黏结强度的影响，图 6.8 给出了不同腐蚀水平下的黏结强度。图 6.8 中归一化黏结强度定义为锈蚀钢绞线与未锈蚀钢绞线的黏结强度之比。

#imgfig("6.8", [不同腐蚀损失下的粘结强度], "figures/fig6_8.svg", width: 82%)

如图 6.8 所示，当钢绞线腐蚀小于 6.6% 时，黏结应力随腐蚀增大而增大；进一步腐蚀则逐渐引起黏结应力退化。钢绞线腐蚀程度小于 6.6% 时，腐蚀产物增大了钢绞线与混凝土界面的摩擦力和齿合力，因此轻微锈蚀钢绞线的黏结应力增大；腐蚀水平超过 6.6% 后，可能导致严重混凝土开裂，降低混凝土约束，导致黏结应力劣化。

预测有效预应力与试验结果见图 6.9。腐蚀损失小于 6.6% 的钢绞线被认为与未锈蚀钢绞线具有相似的黏结应力；采用本研究提出的黏结强度模型进行有效预应力预测。

#imgfig("6.9", [试验与预测预应力], "figures/fig6_9.svg", width: 82%)

预测平均误差为 4.8%，预测标准差为 0.02。预测误差定义为 $|P_t - P_p|\/P_t$，其中 $P_t$ 为实测有效预应力，$P_p$ 为预测有效预应力。模型简化以及试验数据测量的不确定性均可能导致误差；但考虑到腐蚀过程的复杂性，模型预测精度可以接受。

Wang 等 [32] 设计了 10 根梁研究不同腐蚀水平下钢绞线—混凝土界面的黏结退化，提出了预测锈蚀钢绞线黏结强度的经验模型：

#eqn("6.28", $ R_eta = cases(
  1.0 & quad eta <= 6.0% ,
  2.03 e^(-11.8 eta) & quad eta > 6.0%
) , $)

其中 $R_eta$ 为锈蚀钢绞线与未锈蚀钢绞线的黏结应力比。

如图 6.10 所示，该模型 [33] 的临界腐蚀水平分别为 6.6% 和 6.0%；当腐蚀水平低于临界值时，黏结强度与有效预应力不降低。腐蚀水平超过临界值后，钢绞线腐蚀可引起 PC 梁严重开裂，从而降低黏结强度和有效预应力。当腐蚀水平超过 34.0% 时，有效预应力降至零。两个模型预测的预应力损失趋势相近，如图 6.10 所示。结果表明，本研究提出的模型能够准确预测预应力混凝土结构中腐蚀引起的预应力损失。

#imgfig("6.10", [预应力损失与腐蚀损失], "figures/fig6_10.svg", width: 58%)

#heading(level: 3)[6.2.7　锈胀开裂下传递长度预测]

#heading(level: 4)[6.2.7.1　霍耶效应与腐蚀引起的膨胀压力]

预测锈胀开裂 PC 梁的传递长度时，钢绞线—混凝土界面的膨胀压力是重要参数。试验梁腐蚀过程中，膨胀压力受霍耶效应与腐蚀的耦合效应影响。如图 6.11 所示，钢绞线腐蚀产物引起的膨胀压力会影响混凝土开裂。预测锈蚀预应力混凝土结构的传递长度时，需考虑霍耶效应和腐蚀引起的膨胀压力。本研究提出传递长度预测模型，其优点是能够考虑霍耶效应与钢绞线腐蚀的耦合效应，并采用厚壁圆筒理论评估膨胀压力 [26]，如图 6.12 所示。

#imgfig("6.11", [霍耶效应与钢绞线腐蚀引起的膨胀压力示意图], "figures/fig6_11.svg", width: 78%)

#imgfig("6.12", [混凝土裂缝的厚壁圆筒理论], "figures/fig6_12.svg", width: 56%)

张拉预应力钢绞线后，其半径 $R_t$ 表示为

#eqn("6.29", $ R_t = (1 - (f_(p t))/(E_p) nu_p) R_0 , $)

其中 $R_0$ 为钢绞线原始半径，$nu_p$、$f_(p t)$、$E_p$ 分别为钢绞线泊松比、拉应力和弹性模量。

预应力释放后，预应力钢绞线的径向位移 $u$ 为 [26]：

#eqn("6.30", $ u = (-P_h R_t)/(E_c (1\/R_c^2 - 1\/R_t^2)) [ ((1 - nu_c))/(R_c^2) + ((1 + nu_c))/(R_t^2) ] - (nu_c f_(c z) R_t)/(E_c) , $)

其中 $R_c$ 为钢绞线中心至混凝土保护层边缘的距离；$E_c$ 和 $nu_c$ 分别为混凝土弹性模量和泊松比；$f_(c z)$ 和 $P_h$ 分别为钢绞线位置处混凝土压应力和霍耶效应下的膨胀压力。

钢绞线位置处混凝土纵向压应力 $f_(c z)$ 可表示为

#eqn("6.31", $ f_(c z) = f_(p z) A_p (1/A + (e_p)/(I_c) y_b) , $)

其中 $f_(p z)$ 为相应位置钢绞线轴向应力；$A_p$ 和 $A$ 分别为钢绞线初始截面积和混凝土截面积；$I_c$ 为混凝土截面惯性矩；$e_p$ 为预应力钢绞线偏心距；$y_b$ 为梁中性轴至梁底的距离。

考虑霍耶效应条件，膨胀压力 $P_h$ 表示为 [26]：

#eqn("6.32", $ P_h = (R_0 (1 - nu_p f_(p z) \/ E_p) - R_t (1 - nu_c f_(c z) \/ E_c))/((1 - nu_p) R_0 \/ E_p + [nu_c - (R_t^2 + R_c^2)\/(R_t^2 - R_c^2)] R_t ...) , $)

腐蚀后预应力钢绞线剩余截面积 $A'_p$ 可由腐蚀损失 $rho$ 得到：

#eqn("6.33", $ A'_p = A_p (1 - rho) . $)

混凝土中钢绞线锈蚀后，混凝土压应力可改写为

#eqn("6.34", $ f'_(c z) = (1 - rho) f_(c z) . $)

结合式 (6.29)～式 (6.34)，可计算预应力钢绞线径向位移 $u_c$ 以及霍耶效应与钢绞线腐蚀共同引起的膨胀压力 $P$：

#eqn("6.35", $ u_c = (-P R_t)/(E_c (1\/R_c^2 - 1\/R_t^2)) [ ((1 - nu_c))/(R_c^2) + ((1 + nu_c))/(R_t^2) ] - (nu_c f'_(c z) R_t)/(E_c) , $)
#eqn("6.36", $ P = (R_0 (1 - nu_p f_(p z) \/ E_p) - R_t (1 - nu_c f'_(c z) \/ E_c))/((1 - nu_p) R_0 \/ E_p + [nu_c - (R_t^2 + R_c^2)\/(R_t^2 - R_c^2)] R_t ...) . $)

#heading(level: 4)[6.2.7.2　传递长度计算]

PC 梁中预应力的传递可由钢绞线与混凝土之间的黏结强度获得。混凝土锈胀开裂影响膨胀压力并降低混凝土与钢绞线之间的黏结强度，从而改变 PC 梁的传递长度。黏结应力 $tau$ 可写为

#eqn("6.37", $ tau = mu dot P , $)

其中 $mu$ 为摩擦系数。

将半梁离散为若干长度为 $Delta l$ 的单元，分析预应力钢绞线中的应力变化，如图 6.13 所示。第 $i$ 单元钢绞线应力增量 $Delta f_(p, i)$ 可表示为

#eqn("6.38", $ Delta f_(p, i) = (pi d'_p tau_i)/(A'_p) Delta l , $)

其中 $d'_p$ 为腐蚀后钢绞线剩余直径，$tau_i$ 为第 $i$ 单元锈蚀钢绞线的黏结应力。

第 $i$ 单元预应力钢绞线应力变化 $f_(p, i)$ 和应变变化 $Delta epsilon_(p, i)$ 可写为

#eqn("6.39", $ f_(p, i) = f_(p, i-1) + Delta f_(p, i) , quad Delta epsilon_(p, i) = epsilon_(p, 0) - (f_(p, i))/(E_p) , $)

其中 $epsilon_(p, 0)$ 为钢绞线初始预应变。

第 $i$ 单元混凝土应变 $epsilon_(c, i)$ 可表示为

#eqn("6.40", $ epsilon_(c, i) = (f_(p, i) A'_p)/(E_c) (1/A + (e_p)/(I_c) y_b) . $)

梁端钢绞线无应力；传递长度末端钢绞线应力达到有效预应力。当第 $i$ 单元预应力钢绞线应变变化 $Delta epsilon_(p, i)$ 等于混凝土应变 $epsilon_(c, i)$ 时，可确定传递长度，即 $Delta epsilon_(p, i) = epsilon_(c, i)$。锈蚀 PC 梁的传递长度 $l_t$ 可写为

#eqn("6.41", $ l_t = i dot Delta l . $)

#imgfig("6.13", [锈蚀 PC 梁单元离散示意图], "figures/fig6_13.svg", width: 82%)

#heading(level: 2)[6.3　锈蚀 PC 梁传递长度评估]

#heading(level: 3)[6.3.1　试件设计与数据分析]

设计 10 个试件研究锈蚀 PC 梁的传递长度。试件梁尺寸相同，跨中设置长 500 mm、宽 60 mm、高 100 mm 的空槽。试验梁宽 200 mm、高 350 mm、长 3800 mm。预应力钢绞线直径 15.2 mm，保护层厚度 67.4 mm。

梁顶埋置 2 根直径 10 mm 的带肋钢筋作为受压钢筋，梁底设置 2 根直径 16 mm 带肋钢筋作为受拉钢筋。直径 8 mm 箍筋在梁端间距 70 mm，跨中间距 100 mm。带肋钢筋弹性模量、屈服强度和极限强度分别为 200 GPa、400 MPa 和 570 MPa；钢绞线弹性模量、屈服强度和极限强度分别为 195 GPa、1830 MPa 和 1910 MPa。混凝土养护 28 d 后平均抗压强度为 41.7 MPa。试验梁详图见图 6.14。

#imgfig("6.14", [试件详图（单位：mm）], "figures/fig6_14.svg", width: 82%)

本研究采用电化学腐蚀方法实现钢绞线腐蚀，钢筋涂覆环氧树脂以防腐蚀。未锈蚀梁 S0 作为对照试件。根据锈蚀位置不同，9 个试件分为 A、B、C 三组（见图 6.15），每组包含 3 个不同腐蚀时间的试件（见表 6.4）。

#tableblock("6.4", [锈蚀位置与腐蚀制度], {
  datatable(
    ([编号, A 组 A1, A2, A3, B 组 B1, B2, B3, C 组 C1, C2, C3],),
    (
      ([腐蚀时间（d）, 15, 25, 35, 15, 25, 35, 15, 25, 35],),
      ([腐蚀损失（%）, 14.8, 25.1, 35.0, 14.7, 25.1, 34.3, 15.1, 24.4, 35.4],),
    ),
    widths: (1.4fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr, 0.9fr),
    size: 8.0pt,
  )
})

#imgfig("6.15", [试件局部锈蚀位置（单位：mm）], "figures/fig6_15.svg", width: 82%)

如图 6.15 所示，在局部锈蚀区域安装长 200 mm 的 PVC 槽。腐蚀装置由直流电源、预应力钢绞线和浸入氯化物溶液的不锈钢板三部分组成，钢绞线和不锈钢板分别连接阳极和阴极；腐蚀过程中工作电流强度为 0.5 A。

锈胀裂缝宽度与腐蚀对传递长度的影响相关。测量试件的腐蚀损失、平均裂缝宽度和最大裂缝宽度。随着腐蚀从跨中区域向梁端延伸，锈胀裂缝宽度增大。与 B3、C3 相比，A3 的平均裂缝宽度分别增大 4.8% 和 22.2%，最大裂缝宽度分别增大 6.9% 和 25.6%（图 6.16）。

#imgfig("6.16", [锈胀裂缝宽度：a 平均值；b 最大值], "figures/fig6_16.svg", width: 82%)

#heading(level: 3)[6.3.2　锈胀开裂下传递长度评估]

有效预应力与传递长度之间有关系，传递长度可通过开裂荷载反算评估。ACI 318 对 PC 梁传递长度的设计标准规定如下（ACI 318）：

#eqn("6.42", $ l_t = 0.048 f_(p e) d_P , $)

其中 $f_(p e)$ 为有效预应力，$d_P$ 为预应力钢绞线直径。

施加荷载下，梁底混凝土拉应力增大，有效预应力表示为

#eqn("6.43", $ f_(p e) = (f_t + (M_s)/(I_c) y_b + (M_c)/(I_c) y_b) \/ [A'_p (1/(A_c) + (e_p)/(I_c) y_b)] , $)

其中 $M_s$ 和 $M_c$ 分别为梁自重弯矩和开裂弯矩。

如上所述，由式 (6.43) 计算的开裂荷载可获得有效预应力；式 (6.42) 中的有效预应力可用于估算锈蚀 PC 梁的传递长度。本研究通过静力试验获得试件开裂荷载，并由开裂荷载估算传递长度。

采用四点弯曲试验测量梁的开裂荷载。试验梁支承跨径设为 3500 mm，单调逐级加载直至结构破坏。如图 6.17 所示，采用百分表测量加载点、支座点和跨中竖向位移；记录每级加载阶段的竖向位移与裂缝宽度。

#imgfig("6.17", [加载装置示意图（单位：cm）], "figures/fig6_17.svg", width: 82%)

跨中竖向位移用于表示梁挠度。试件荷载—挠度曲线见图 6.18。整个加载过程可概括为三个阶段：开裂点、屈服点和破坏点。当施加荷载小于开裂荷载时，试验梁荷载—挠度曲线近似线性，因为受弯刚度主要取决于混凝土截面惯性矩；因此混凝土开裂前钢绞线腐蚀对试验梁受弯刚度无显著影响。

#imgfig("6.18", [试验梁荷载—挠度曲线], "figures/fig6_18.svg", width: 58%)

钢绞线腐蚀加剧时，试验梁受弯刚度显著降低。相同腐蚀损失下，A、B、C 组受弯刚度依次降低，表明在腐蚀作用下，混凝土开裂后跨中区域的受弯刚度退化比梁端区域更严重。最终，受压区钢绞线断裂或混凝土压碎时梁破坏。

如图 6.18 所示，试验梁的开裂荷载和极限荷载也随腐蚀程度增大而降低。与 S0 相比，A3、B3 和 C3 的开裂荷载分别降低 60.0%、77.8% 和 100.0%；各组极限荷载均有不同程度降低，A3 降低 10.7%，B3 降低 14.4%，C3 降低 35.0%。

以 S0 为对照组，根据混凝土开裂荷载和钢绞线腐蚀损失可计算试验梁传递长度。PC 梁传递长度随腐蚀程度增大而增大：与 S0 相比，A3、B3 和 C3 的传递长度分别增大 24.3%、17.7% 和 14.4%。此外，当局部锈蚀位置由跨中向梁端移动时，钢绞线腐蚀引起的传递长度也会增大：与 C3 相比，A3 和 B3 的传递长度分别增大 8.6% 和 2.9%。

#tableblock("6.5", [试验梁开裂荷载与传递长度], {
  datatable(
    ([编号, 开裂荷载（kN）, 极限荷载（kN）, $l_(t, e)$（mm）, $l_(t, p)$（mm）],),
    (
      ([S0, 32, 135, 700, 732],),
      ([A1, 28, 133, 768, 818],),
      ([A2, 26, 126, 845, 897],),
      ([A3, 20, 122, 870, 923],),
      ([B1, 26, 128, 745, 795],),
      ([B2, 22, 120, 781, 831],),
      ([B3, 18, 118, 824, 876],),
      ([C1, 24, 110, 719, 763],),
      ([C2, 22, 105, 774, 724],),
      ([C3, 16, 100, 801, 849],),
    ),
    widths: (1fr, 1.3fr, 1.3fr, 1.2fr, 1.2fr),
    size: 8.4pt,
  )
})

#heading(level: 2)[6.4　模型验证与参数敏感性分析]

#heading(level: 3)[6.4.1　所提模型验证]

试验结果与所提模型预测一致。腐蚀过程中，腐蚀产物从局部锈蚀区向试件端部扩散。假定钢绞线腐蚀从局部锈蚀区向梁端线性减小，本模型中梁端钢绞线腐蚀损失减小至零。模型取混凝土弹性模量为 $3.25 times 10^4$ MPa，泊松比为 0.3；文献 [36] 表明预应力钢绞线摩擦系数在 0.23～0.7 之间，模型取摩擦系数 $mu = 0.34$。计算所得试件理论传递长度见表 6.5。

本研究将试验梁理论传递长度与试验传递长度进行比较，如图 6.19 所示，平均误差为 6.1%。误差定义为 $(l_(t, p) - l_(t, e))\/l_(t, e)$，其中 $l_(t, p)$ 为理论传递长度，$l_(t, e)$ 为试验传递长度。考虑到钢绞线腐蚀过程的不确定性，模型预测误差可以接受，表明所提模型能够准确预测锈胀开裂 PC 梁的传递长度。

#imgfig("6.19", [理论与试验传递长度], "figures/fig6_19.svg", width: 62%)

#heading(level: 3)[6.4.2　材料参数对膨胀压力的影响]

钢绞线与混凝土界面的膨胀压力是评估腐蚀下预应力混凝土梁传递长度的重要因素。钢绞线腐蚀率为 35% 时，膨胀压力与归一化传递长度的关系如图 6.20 所示。霍耶效应与腐蚀耦合作用下的膨胀压力在梁端最大，沿纵向逐渐减小。传递长度末端存在腐蚀引起的膨胀压力，但霍耶效应引起的膨胀压力为零。当混凝土弹性模量从 $3 times 10^4$ MPa 增至 $3.45 times 10^4$ MPa 时，梁端膨胀压力增大 13.6%。锈蚀钢绞线与混凝土界面的膨胀压力受泊松比的影响大于受混凝土弹性模量的影响。

#imgfig("6.20", [材料参数对膨胀压力的影响], "figures/fig6_20.svg", width: 82%)

#heading(level: 3)[6.4.3　材料参数对传递长度的影响]

本研究讨论不同腐蚀水平下的传递长度，以评估腐蚀对传递长度的影响，如图 6.21 所示。传递长度增长率也随钢绞线腐蚀程度增大而相应增大。在 PC 梁锈胀开裂条件下，传递长度随钢绞线泊松比和混凝土弹性模量增大而减小。将钢绞线泊松比从 0.2 提高到 0.4 时，腐蚀损失为 35% 的传递长度减小 88.2%；将混凝土弹性模量从 $3 times 10^4$ MPa 提高到 $3.45 times 10^4$ MPa 时，腐蚀损失达到 35% 时传递长度减小 8.6%。与弹性模量相比，泊松比对锈胀开裂梁传递长度的影响更显著。

#imgfig("6.21", [材料参数对钢绞线锈蚀后传递长度的影响], "figures/fig6_21.svg", width: 82%)

#heading(level: 2)[6.5　结论]

1. 提出了预测预应力混凝土结构腐蚀引起预应力损失的新模型，该模型考虑锈胀开裂与黏结退化的耦合效应。

2. 当腐蚀水平不超过 6.6% 时，锈胀开裂不降低黏结强度和有效预应力；随着腐蚀发展，黏结强度和有效预应力下降，当腐蚀水平达到 34.0% 时，黏结强度和有效预应力降至零。

3. 钢绞线高应力会加速腐蚀引起的预应力损失。本试验中将钢绞线应力水平从抗拉强度的 25% 提高到 75%，腐蚀引起的预应力损失增加 20.1%。

4. 提出了结合霍耶效应与锈胀开裂的分析模型，用于预测锈胀开裂 PC 结构的传递长度。该模型的创新之处在于能够考虑霍耶效应与锈胀开裂的耦合效应。

5. 传递长度取决于锈蚀位置和腐蚀程度。当腐蚀位置由跨中移至梁端时，腐蚀损失为 35% 的传递长度将延长 8.6%；钢绞线腐蚀损失达到 35% 时，传递长度增大 24.3%。

6. 锈胀开裂 PC 梁的传递长度受钢绞线泊松比和混凝土弹性模量影响；锈胀开裂下的传递长度随钢绞线泊松比和混凝土弹性模量增大而相应增大。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]

#refentry(1)[ACI318-14. Building Code Requirements for Structural Concrete and Commentary. (American Concrete Institute, Farmington Hill, 2011)]
#refentry(2)[K. Bhargava, A.K. Ghosh, Y. Mori, S. Ramanujam, Model for cover cracking due to rebar corrosion in RC structures. Eng. Struct. 28(8), 1093–1109 (2006)]
#refentry(3)[F. Biondini, D.M. Frangopol, Life-cycle performance of deteriorating structural systems under uncertainty. J. Struct. Eng. 142(9), F4016001 (2016)]
#refentry(4)[L.A. Caro, J.R. Marti-Vargas, P. Serna, Prestress losses evaluation in prestressed concrete prismatic specimens. Eng. Struct. 48(Mar), 704–715 (2013)]
#refentry(5)[H.-P. Chen, J. Nepal, Analytical model for residual bond strength of corroded reinforcement in concrete structures. J. Eng. Mech. 142(2), 04015079 (2016)]
#refentry(6)[M. Collins, D. Mitchell, A. Felber, D. Kuchma. RESPONSE V 1.0. Provided with Prestressed Concrete Structures (Englewood Cliffs, Prentice Hall NJ. 1991)]
#refentry(7)[L. Dai, Y. Chen, L. Wang, Y. Ma, Secondary anchorage and residual prestressing force in locally corroded PT beams after strand fracture. Constr. Build. Mater. 275, 122137 (2021)]
#refentry(8)[C.N. Dang, R.W. Floyd, G.S. Prinz, W. Micah Hale, Determination of bond stress distribution coefficient by maximum likelihood method. J. Struct. Eng. 142(5), 04016003 (2016)]
#refentry(9)[C.N. Dang, C.D. Murray, R.W. Floyd, W.M. Hale, J.R. Marti-Vargas, A correlation of strand surface quality to transfer length. ACI Struct. J. 111(5), 1245–1252 (2014)]
#refentry(10)[Dario, Coronelli. Corrosion cracking and bond strength modeling for corroded bars in reinforced concrete. ACI Struct. J. (2002)]
#refentry(11)[S. El-Tawil, Static and fatigue analyses of RC beams strengthened with CFRP laminates. J. Compos. Const. 5(4), 258–267 (2001)]
#refentry(12)[S.J. Han, D.H. Lee, S.H. Cho, S.B. Ka, K.S. Kim, Estimation of transfer lengths in precast pretensioned concrete members based on a modified thick-walled cylinder model. Struct. Concr. 17(1), 52–62 (2016)]
#refentry(13)[W. Han, J. Wu, C. Cai, S. Chen, Characteristics and dynamic impact of overloaded extra heavy trucks on typical highway bridges. J. Bridg. Eng. 20(2), 05014011 (2015)]
#refentry(14)[L. Jin, M. Liu, R. Zhang, X. Du, 3D meso-scale modelling of the interface behavior between ribbed steel bar and concrete. Eng. Fract. Mech. 239, 107291 (2020)]
#refentry(15)[I. Khan, R. François, A.J.C. Castel, Prediction of reinforcement corrosion using corrosion induced cracks width in corroded reinforced concrete beams 56, 84–96]
#refentry(16)[A.K. Kottari, P.B. Shing, Estimation of long-term prestress losses in post-tensioned girders. ACI Struct. J. (2013)]
#refentry(17)[F. Li, Y. Yuan, C.-Q. Li, Corrosion propagation of prestressing steel strands in concrete subject to chloride attack. Constr. Build. Mater. 25(10), 3878–3885 (2011)]
#refentry(18)[S. Lim, M. Akiyama, D.M. Frangopol, Assessment of the structural performance of corrosion-affected RC members based on experimental study and probabilistic modeling. Eng. Struct. 127, 189–205 (2016)]
#refentry(19)[C. Lu, S. Yuan, P. Cheng, R. Liu, Mechanical properties of corroded steel bars in pre-cracked concrete suffering from chloride attack. Constr. Build. Mater. 123, 649–660 (2016)]
#refentry(20)[N. Lu, Y. Liu, M. Noori, X. Xiao, System reliability assessment of cable-supported bridges under stochastic traffic loads based on deep belief networks. Appl. Sci. 10(22), 8049 (2020)]
#refentry(21)[Y. Ma, Z. Guo, L. Wang, J. Zhang, Probabilistic life prediction for reinforced concrete structures subjected to seasonal corrosion-fatigue damage. J. Struct. Eng. 146(7), 04020117 (2020)]
#refentry(22)[Y. Ma, A. Peng, X. Su, L. Wang, J. Zhang, Modeling constitutive relationship of steel bar removed from corroded PC beams after fatigue considering spatial location effect. J. Mater. Civ. Eng. 33(4), 04021019 (2021)]
#refentry(23)[J. Martí-Vargas, P. Serna, J. Navarro-Gregori, J.L. Bonet, Effects of concrete composition on transmission length of prestressing strands. Constr. Build. Mater. 27(1), 350–356 (2012)]
#refentry(24)[P. Motwani, A. Laskar, Influence of excessive end slippage on transfer length of prestressing strands in PC members. Structures 20, 676–688 (2019)]
#refentry(25)[N.A. Vu, A. Castel, R. François. Response of post-tensioned concrete beams with unbonded tendons including serviceability and ultimate state. Eng. Struct. (2010)]
#refentry(26)[H.B. Oh, S.E. Kim, C.Y. Choi, Theoretical analysis of transfer lengths in pretensioned prestressed concrete members. J. Eng. Mech. 132(10), 1057–1066 (2006)]
#refentry(27)[S.J. Pantazopoulou, K. Papoulia, Modeling cover-cracking due to reinforcement corrosion in RC structures. J. Eng. Mech. 127(4), 342–351 (2001)]
#refentry(28)[R.G. Pillai, D. Trejo, P. Gardoni, M.B.D. Hueste, K. Reinschmidt, Time-variant flexural reliability of posttensioned, segmental concrete bridges exposed to corrosive environments. J. Struct. Eng. 140(8), A4014018 (2014)]
#refentry(29)[X.-H. Shen, Q.-F. Liu, Z. Hu, W.-Q. Jiang, X. Lin, D. Hou, P. Hao, Combine ingress of chloride and carbonation in marine-exposed concrete under unsaturated environment: a numerical study. Ocean Eng. 189, 106350 (2019)]
#refentry(30)[D.V. Val, L. Chernin, M.G. Stewart, Experimental and numerical investigation of corrosion-induced cover cracking in reinforced concrete structures. J. Struct. Eng. 135(4), 376–385 (2009)]
#refentry(31)[L. Wang, X. Zhang, J. Zhang, J. Yi, Y. Liu, Simplified model for corrosion-induced bond degradation between steel strand and concrete. J. Mater. Civ. Eng. 29(4), 04016257 (2017)]
#refentry(32)[X. Wang, X. Liu, Bond strength modeling for corroded reinforcement. Constr. Build. Mater. (2006)]
#refentry(33)[K. Warenycia, M. Diaz-Arancibia, P. Okumus, Effects of confinement and concrete nonlinearity on transfer length of prestress in concrete. Structures, 11, 11–21 (2017)]
#refentry(34)[L. Xiao, J. Peng, J. Zhang, Y. Ma, C. Cai, Comparative assessment of mechanical properties of HPS between electrochemical corrosion and spray corrosion. Constr. Build. Mater. 237, 117735 (2020)]
#refentry(35)[Y. Yang, J. Peng, X. Liu, S.C. Cai, J. Zhang, Probability analysis of web cracking of corroded prestressed concrete box-girder bridges considering aleatory and epistemic uncertainties. Eng. Struct. 228, 111486 (2021)]
#refentry(36)[S. Yi, R. Burgueho, Stress transfer characteristics of sheathed strand in prestressed concrete beams: computational study. PCI J. 59(3), 95–109 (2014)]
#refentry(37)[S. Youakim, A.G.S. Hida, V. Karbhari, Prediction of Long-Term Prestress Losses. PCI J. 52(2), 15 (2007)]
#refentry(38)[W. Zhang, X. Liu, X. Gu, Fatigue behavior of corroded prestressed concrete beams. Constr. Build. Mater. 106, 198–208 (2016)]
#refentry(39)[W. Zhang, Z. Ye, X. Gu, X. Liu, S. Li, Assessment of fatigue life for corroded reinforced concrete beams under uniaxial bending. J. Struct. Eng. 143(7), 04017048 (2017)]
#refentry(40)[W. Zhang, H. Yuan, Corrosion fatigue effects on life estimation of deteriorated bridges under vehicle impacts. Eng. Struct. 71, 128–136 (2014)]
#refentry(41)[W. Zhang, B. Zhou, X. Gu, H. Dai, Probability distribution model for cross-sectional area of corroded reinforcing steel bars. J. Mater. Civ. Eng. 26(5), 822–832 (2014)]
