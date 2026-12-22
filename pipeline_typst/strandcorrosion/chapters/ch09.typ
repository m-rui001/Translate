#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 9 章 考虑灌浆缺陷与黏结退化的锈蚀后张法梁承载力预测]

#heading(level: 2)[9.1 引言]

灌浆是预应力混凝土（PC）梁制造中的关键工序，可避免环境侵蚀的影响并提高 PC 梁的承载力。施工质量差、水分蒸发以及灌浆管道内滞留气泡等均会产生不利空洞 [25, 26]。长期使用的 PC 梁中可发现灌浆问题 [19, 23, 28, 31]。黏结退化同样不利于 PC 梁的承载力，它会促使锈蚀钢绞线从周围混凝土中滑出，引起应变不协调并降低 PC 梁的抗弯承载力 [12]。更糟的是，黏结退化可能导致预应力损失并引发钢绞线锚固问题，从而造成 PC 梁提前失效 [24]。

锈蚀下 PC 梁的承载力预测受到专家学者关注 [7, 20]。灌浆缺陷区预应力筋与混凝土的黏结性能退化，协调性下降。梁的应变变形不再满足平截面假定，但可通过整个灌浆缺陷段的整体变形确定 [14]。一些学者采用有限元计算方法研究无黏结结构构件的抗弯性能，并建立了考虑外力的无黏结预应力筋应变与应力增量计算模型 [1, 14, 29]。

灌浆缺陷的计算比应变不协调结构构件的计算更为复杂，还受到灌浆缺陷类型、位置和长度的不同影响。Cavell 等 [8] 考虑局部不灌浆和预应力筋锈蚀断裂的影响计算了构件承载力，但其解析模型仅考虑锈蚀预应力筋的情况，未考虑锈蚀预应力筋性能退化的影响。目前仍缺乏考虑局部灌浆缺陷和锈蚀的结构变形计算方法。

钢绞线锈蚀是混凝土结构性能退化的关键因素。钢绞线锈蚀可引起钢绞线截面减小、混凝土保护层开裂和黏结退化，以及材料力学性能劣化。这些因素会削弱混凝土梁的承载力。此外，PC 梁中的锈蚀在高应力状态下常引起无预兆的脆性破坏，比钢筋混凝土（RC）构件更危险。

随着锈蚀损失增大，试件破坏模式由弯曲破坏转变为剪切破坏 [4, 9, 32]。与锈蚀 RC 梁抗弯强度研究相比，针对锈蚀下 PC 梁承载力的研究较少。一些试验研究探讨了锈蚀对 PC 构件开裂、刚度、延性、极限强度和破坏模式的影响 [8]，发现锈蚀损失会减少弯曲裂缝数量、增大裂缝间距并降低极限力 [5]。当锈蚀损失达到 20% 时，承载力降低 67% [6]。一些研究还调查了老化混凝土桥梁中先张构件的承载力，例如 28 块使用 25 年的混凝土板和 2 根服役至少 45 年的混凝土梁 [15, 16]。这些梁经加载研究抗弯性能退化，指出钢绞线锈蚀会降低钢绞线极限承载力和延性，并改变破坏模式。

准确预测锈蚀后 RC 梁的抗弯承载力对于制定维护和加固决策十分重要。然而，现有预测理论采用经验系数考虑黏结退化 [1, 18, 27]。这些经验系数 [1, 18, 27] 由试验结果导出，其有效性有限。Eyre 和 Nokhasteh [34] 以及 Cairns 和 Zhao [35] 考虑锈蚀钢筋与混凝土之间的黏结损失预测梁的抗弯承载力。Bhargava 等 [4] 讨论了试件跨中钢绞线黏结破坏引起的极限承载力。El Maaddawy 等 [36] 研究了考虑黏结退化影响预测抗弯承载力时两弯曲裂缝之间的钢筋应变，但其解析模型忽略了不同裂缝条件下钢筋的滑移。

锈蚀可减小钢绞线截面、降低黏结强度、诱发混凝土开裂并劣化材料性能，进而降低 PC 梁承载力。抗弯承载力预测模型应合理考虑这些因素的共同作用。如何在考虑锈蚀时合理考虑上述因素对 PC 梁承载力的影响，仍需进一步研究。

本章安排如下：首先建立局部不灌浆 PT 梁抗弯承载力预测解析模型；其次建立考虑锈蚀引起黏结退化的 PT 梁抗弯性能评估模型；最后讨论结论。

#heading(level: 2)[9.2 PT 梁抗弯承载力解析模型]

#heading(level: 3)[9.2.1 简化计算方法]

针对局部不灌浆 PC 梁，采用解析模型评估其残余抗弯承载力。解析模型考虑了应变不协调、钢绞线截面损失以及锈蚀引起的材料退化，并提出了一种预测梁非对称变形下局部刚度退化的新方法。

不灌浆管道为无黏结区。在无黏结区内，钢绞线应变与混凝土应变不协调，但无黏结区钢绞线的总伸长应与相应混凝土的伸长相等。基于这一规律，可由下文计算得到无灌浆管道中的钢绞线应变。

为简化应变计算，可分别将密实灌浆管道和不灌浆管道视为完全黏结区和无黏结区。黏结区不考虑钢绞线与混凝土之间的局部滑移。接下来将 PC 结构划分为若干段，如图 9.1 所示。密实灌浆段编号为 1 至 e、f 至 m 和 n 至 g；不灌浆段编号为 e 至 f 和 m 至 n。密实灌浆区和无灌浆区中的任意段分别记为 $i$ 和 $j$。

段 $i$ 在施加荷载 $tilde(n) m$ 下的应力—应变分布如图 9.2 所示。综合上述理论，钢绞线位置处混凝土的应变增量 $Delta epsilon_(p c, i)$ 可计算为：

#eqn("9.1", $Delta epsilon_(p c, i) = (epsilon_(c b, i) - epsilon_(c b e, i)) + (d_p / h)[(epsilon_(c t, i) - epsilon_(c t e, i)) - (epsilon_(c b, i) - epsilon_(c b e, i))], $)

其中 $epsilon_(c t, i)$ 和 $epsilon_(c b, i)$ 分别为混凝土顶、底纤维应变；$epsilon_(c t e, i)$ 和 $epsilon_(c b e, i)$ 分别为混凝土顶、底纤维压应变；$h$ 为梁高；$d_p$ 为混凝土顶纤维到钢绞线形心的距离。

无灌浆管道中钢绞线伸长量等于相应混凝土的总伸长量，计算为：

#eqn("9.2", $Delta L_w = Delta L_c = sum_(i=n)^m Delta epsilon_(p c, i) l_(w, i), $)

其中 $Delta L_w$ 和 $Delta L_c$ 分别为无灌浆管道中钢绞线和相应混凝土的总伸长量；$l_(w, i)$ 为任意段 $i$ 的长度；$n$ 和 $m$ 为无灌浆管道的首、末段。

无灌浆区通常忽略钢绞线与混凝土之间的摩擦。于是任意无灌浆段 $i$ 中钢绞线的平均应变增量 $Delta epsilon_(p, i)$ 可表示为：

#eqn("9.3", $Delta epsilon_(p, i) = (Delta L_w) / L_w, $)

其中 $L_w$ 为无灌浆管道的总长度。

在密实灌浆区 $m tilde(e)$ 的任意段 $j$ 中，通常假定钢绞线与混凝土黏结良好。钢绞线应变增量 $Delta epsilon_(p, j)$ 等于相应混凝土应变增量，计算为：

#eqn("9.4", $Delta epsilon_(p, j) = (epsilon_(c b, j) - epsilon_(c b e, j)) + (d_p / h)[(epsilon_(c t, j) - epsilon_(c t e, j)) - (epsilon_(c b, j) - epsilon_(c b e, j))], $)

其中 $epsilon_(c t, j)$ 和 $epsilon_(c b, j)$ 分别为混凝土顶、底纤维应变；$epsilon_(c t e, j)$ 和 $epsilon_(c b e, j)$ 分别为混凝土顶、底纤维预压应变。

提高应变可得到钢绞线有效预应力，任意段 $k$ 中钢绞线应变 $epsilon_(p, k)$ 计算为：

#eqn("9.5", $epsilon_(p, k) = Delta epsilon_(p, k) + epsilon_(p e, k), $)

其中 $k$ 为任意截面编号，无灌浆区中 $k=i$，密实灌浆区中 $k=j$；$epsilon_(p, k)$ 为钢绞线应变；$Delta epsilon_(p, k)$ 为钢绞线应变增量；$epsilon_(p e, k)$ 为钢绞线有效预应变。

外荷载下钢绞线拉力与其截面面积、钢绞线应变和本构关系有关。所提本构模型可用于锈蚀钢绞线拉伸试验。此外，通常可采用最大锈蚀损失衡量无灌浆区钢绞线在等效力下的剩余截面面积。任意段 $k$ 中钢绞线拉力计算为：

#eqn("9.6", $T_(p, k) = sigma(epsilon_(p, k), rho) A_p (1 - rho), $)

其中 $T_(p, k)$ 为钢绞线拉力；$sigma(epsilon_(p, k), rho)$ 为钢绞线应力，与钢绞线应变及钢绞线锈蚀损失有关，可按式 (9.1) 计算；$epsilon_(p, k)$ 为钢绞线应变；$A_p$ 为钢绞线初始截面面积。

基于上述截面假定，截面 $k$ 中纵向钢筋和架立钢筋的应变可计算为：

#eqn("9.7", $epsilon_(s, k) = epsilon_(c t, k) + (epsilon_(c b, k) - epsilon_(c t, k)) / h h_0 $)

#eqn("9.8", $epsilon_(s, k)' = epsilon_(c t, k) + (epsilon_(c b, k) - epsilon_(c t, k)) / h a_s', $)

其中 $epsilon_(s, k)$ 和 $epsilon_(s, k)'$ 分别为纵向钢筋和架立钢筋应变；$h_0$ 和 $a_s'$ 分别为混凝土顶纤维到纵向钢筋和架立钢筋形心的距离。钢筋应力—应变关系可采用弹塑性模型。纵向钢筋力 $F_(s, k)$ 和架立钢筋力 $F_(s, k)'$ 计算为：

#eqn("9.9", $F_(s, k) = A_s E_s epsilon_(s, k) <= f_(s y) A_s $)

#eqn("9.10", $F_(s, k)' = A_s' E_s' epsilon_(s, k)' <= f_(s y)' A_s', $)

其中 $A_s, E_s, f_(s y)$ 分别为纵向钢筋的截面面积、弹性模量和屈服强度；$A_s', E_s', f_(s y)'$ 分别为架立钢筋的截面面积、弹性模量和屈服强度。

本研究采用 Zhang 等 [33] 给出的混凝土非线性本构模型。该本构关系忽略混凝土受拉，可表达为：

#eqn("9.11", $f_c = cases(f_c'[2(epsilon / epsilon_0) - (epsilon / epsilon_0)^2] & quad epsilon >= 0, 0 & quad epsilon < 0) $)

其中 $f_c'$ 为混凝土轴心抗压强度设计值，$epsilon_0$ 为钢绞线相应应变。

将混凝土底部纤维极限应力与顶部纤维极限应力相结合，是计算混凝土压力的有效方法，可表示为：

#eqn("9.12", $F_(c, k) = integral_0^h f_c b dif y, $)

其中 $F_(c, k)$ 为混凝土压力；$b$ 为梁宽。

#eqn("9.13", $Y_k = (integral_0^h f_c b y dif y) / (F_(c, k)), $)

其中 $Y_k$ 为混凝土压力合力形心到混凝土受压顶缘的距离。

对于给定受力状态，各段施加弯矩已知。任意段 $k$ 中，钢绞线、架立钢筋、纵向钢筋和混凝土的总力之和为零；且每段总力矩等于受力状态下的施加弯矩。弯矩、钢绞线力、混凝土力、纵向钢筋力和架立钢筋力应满足以下计算方程：

#eqn("9.14", $F_(c, k) + F_(s, k)' + F_(s, k) + T_(p, k) = 0 $)

#eqn("9.15", $M_(s, k) = F_(c, k)(d_p - Y_k) + F_(s, k)'(d_p - a_s') + F_(s, k)(h - d_p - a_s), $)

其中 $M_(s, k)$ 为弯矩；$a_s$ 为混凝土底纤维到纵向钢筋形心的距离。

#heading(level: 3)[9.2.2 计算步骤]

无灌浆段的求解并不容易，因为它由无灌浆区混凝土的总伸长确定。因此，提出迭代方法按以下步骤求解。对于密实灌浆段，各变量相互独立，式 (9.14) 和 (9.15) 中混凝土应变可由平截面假定快速求解。首先，阶段 1 到阶段 11 的计算流程见图 9.4。(1) 根据施加荷载 $P$ 计算混凝土弯矩 $M_(s, k)$，并假定无灌浆区内各管道段拉力 $T_(p, k)$ 相同；(2) 利用上述计算方程（式 (9.14)、(9.15)）计算混凝土应变 $epsilon_(c t, k)$ 和 $epsilon_(c b, k)$；(3) 按上述准则，由式 (9.1)--(9.6) 计算钢绞线力 $T_(p, k)'$，修正 $T_(p, k)$ 并重复上述过程，直至 $T_(p, k)$ 等于 $T_(p, k)'$。由平截面假定可得到混凝土应变、钢绞线力、纵向钢筋力、架立钢筋力及混凝土力的相应结果。

截面曲率是处理 PC 梁挠度的可行方法。现有模型已提出通过截面曲率计算承载力 [16]，这些工作主要研究结构的对称挠度。考虑锈蚀的局部不灌浆梁变形见图 9.3。因此，所提模型适用于评估不灌浆梁的挠度。

本文提出预测锈蚀梁非对称变形的两步法：首先采用试错法确定最大变形及其位置；其次结合截面曲率评估其他截面的变形。

根据图 9.2 中梁截面的应变分布，任意段 $k$ 的截面曲率计算为：

#eqn("9.16", $phi_k = ((epsilon_(c b, k) - epsilon_(c b e, k)) - (epsilon_(c t, k) - epsilon_(c t e, k))) / h, $)

其中 $phi_k$ 为截面曲率；$epsilon_(c t e, k)$ 和 $epsilon_(c b e, k)$ 分别为混凝土顶、底纤维预压应变。

可假定最大变形位置出现在段 $q$（见图 9.3），计算为：

#eqn("9.17", $Delta_(max, q l) = sum_(k=1)^q phi_k l_(w, k) x_(l, k) $)

#eqn("9.18", $Delta_(max, q r) = sum_(k=q+1)^g phi_k l_(w, k) x_(r, k), $)

其中 $Delta_(max, q l)$ 和 $Delta_(max, q r)$ 分别为由左、右支点计算的 maximum 挠度；$x_(l, k)$ 和 $x_(r, k)$ 分别为左、右支点到段 $k$ 的距离；$l_(w, k)$ 为段 $k$ 长度；$g$ 为段总数。

若 $q$ 为真实最大挠度所在段，则由式 (9.17)、(9.18) 得到的两个变形必须相等；否则该关系无效。根据试差法，任意段最大变形可按上述规律计算。首先可将任意段最大变形视为常数，其次用上述两式计算变形；校准两个计算最大挠度并修正该段，直至左支点和右支点计算的最大挠度相等。最大变形可表示为：

#eqn("9.19", $Delta_(max, q) = Delta_(max, q l) = Delta_(max, q r), $)

其中 $Delta_(max, q)$ 为梁的最大变形。

完成上述计算步骤后，可求得最大挠度及其位置。段 $p$（见图 9.3）的变形可表示为：

#eqn("9.20", $Delta_p = Delta_(max, q) - sum_(k=p)^q phi_k l_(w, k) X_(p, k), $)

其中 $Delta_p$ 为段 $p$ 的挠度；$X_(p, k)$ 为段 $p$ 到段 $k$ 的距离。

若从较小加载条件开始计算，可随给定荷载增加进行修正。由梁的整体弯曲响应可获得混凝土应变、钢绞线力、纵向钢筋力、混凝土力以及变形段的挠度。PC 梁极限状态可按以下两个条件确定：例如 (1) 顶纤维混凝土应变 $epsilon_(c t, max)$ 超过极限压应变 $epsilon_(c u)$；或 (2) 钢绞线应变 $epsilon_(p, max)$ 达到极限应变 $epsilon_(p u)$。计算流程见图 9.4。

#imgfig("9.1", [梁的分段], "figures/img/fig9_1.png", width: 78%)

#imgfig("9.2", [应力—应变分布], "figures/img/fig9_2.png", width: 72%)

#imgfig("9.3", [试件挠度预测示意], "figures/img/fig9_3.png", width: 80%)

#imgfig("9.4", [PC 梁抗弯承载力计算流程], "figures/img/fig9_4.png", width: 84%)

#heading(level: 2)[9.3 模型验证]

所提模型可有效评估试验梁的抗弯性能。将梁划分为 200 段，每段长 9 mm。初始力设为常数 1 kN，每步增加 1 kN。混凝土极限压应变 $epsilon_(c u)$ 取常数 0.0035。锈蚀钢绞线应力—应变关系通常由式 (9.1) 的本构模型确定，初始应变屈服值和最终应变分别为 0.0094 和 0.028。

结果表明，模型预测与 PC 梁试验结果吻合良好。极限变形预测的试验误差源于钢绞线锈蚀损失评估和材料退化的不确定性。如上所述，对于严重锈蚀 PC 梁，钢绞线极限应变通常可视为常数。

图 9.5 给出了相近锈蚀损失下 PC 梁的荷载—变形曲线。由于现有条件，可通过以下比较选取四根梁（PD1、PD4、PD7、PD8）。试验与预测转角见图 9.6。无灌浆端和密实灌浆端的理论转角与无灌浆端和密实灌浆区的试验转角吻合良好。

图 9.7 给出了考虑极限受力状态时四根梁混凝土压应力预测结果，并给出已有裂缝形态以供比较。无灌浆端与密实灌浆端的应力分布不同：密实灌浆端压应力小于无灌浆端，且受压区深度大于无灌浆端。随着锈蚀损失增大，这些差异将变得显著。该现象与裂缝形态吻合良好：无灌浆端裂缝比密实灌浆端裂缝向受压区延伸更深。

#imgfig("9.5", [不同条件下的荷载—变形响应：(a) PD8；(b) PD3；(c) PD4；(d) PD7；(e) PD6；(f) PD5；(g) PD1；(h) PD2], "figures/img/fig9_5.png", width: 80%)

#imgfig("9.6", [试验与预测荷载—转角曲线：(a) 荷载；(b) 锈蚀损失], "figures/img/fig9_6.png", width: 80%)

#imgfig("9.7", [混凝土应力与裂缝形态预测：(a) PD8；(b) PD4；(c) PD7；(d) PD1], "figures/img/fig9_7.png", width: 80%)

通过上述比较，所建立应力分布模型能够合理预测材料的应力分布。

表 9.1 给出了试件的试验与预测极限强度。试验梁极限强度预测误差小于 5%。预测误差可来源于三个方面：材料性能变异性、试验误差和模型误差。总体而言，所提模型能够合理评估锈蚀后梁抗弯性能退化，并考虑 PC 结构应力分布和试件极限强度计算非对称变形。

#tableblock("9.1", [试验数据与验证结果], {
  datatable(
    ([梁号], [PD8], [PD3], [PD4], [PD7], [PD6], [PD5], [PD1], [PD2]),
    (
      ([试验值 (kN)], [115], [105], [102], [76], [65], [53], [38], [33]),
      ([预测值 (kN)], [113], [105], [101], [75], [66], [58], [38], [30]),
      ([误差 (%)], [−2], [0], [−1], [−1], [+1], [+5], [0], [−3]),
    ),
    widths: (1.4fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr, 0.8fr),
  )
})

#heading(level: 2)[9.4 黏结—滑移区锈蚀引起的不协调变形量化]

#heading(level: 3)[9.4.1 黏结—滑移区的量化原理]

钢绞线与混凝土之间的黏结应力与相应滑移值有关。黏结作用是黏结—滑移区之前提供初始黏结应力的有效方式。随滑移增大，黏结应力可由摩擦力和机械咬合力提供。摩擦力与咬合力将不断增大，直至过大滑移表明混凝土咬合齿被剪断。此后仅纵向摩擦力可提供黏结力，但数值较小。因此，钢筋与混凝土之间的有效黏结力在过大黏结滑移前主要由黏结力和咬合力提供，相应区域称为有效黏结区；另一方面，过大滑移后的黏结力称为残余黏结力，由钢绞线与混凝土之间的较小摩擦力提供，其区域称为滑移区。

图 9.8 给出了有效黏结力沿纵向随外荷载增大的变化。黏结力随外荷载 $F_p$ 增大而增大。在有效黏结区，相应滑移值较小。当钢绞线力 $F_p$ 超过有效黏结力与预应力筋预应力和 ($F_(e b)+F_(p e)$) 时，有效黏结区开始移动。滑移区面积增大导致残余黏结力增大。有效黏结区不断移动，直至有效黏结力、残余黏结力和预应力筋预应力和 ($F_(e b)+F_(p e)+F_(r b)$) 等于钢绞线力 $F_p$。上述理论可用于确定老化 PC 梁中滑移区范围。

钢绞线锈蚀损失和 $F_p$ 可确定滑移区范围，具体见图 9.9。未锈蚀和轻度锈蚀 PC 梁中预应力钢绞线与混凝土的黏结优于严重锈蚀 PC 梁。在整个加载过程中，有效黏结力与预应力和 ($F_(e b)+F_(p e)$) 超过最大拉力 $F_p$，有效黏结区保持不变且无明显滑移，如图 9.9a 所示。钢绞线和混凝土应变由平截面假定确定。随着力增大，钢绞线拉力 $F_p$ 可能大于有效黏结力与预应力荷载之和 ($F_(e b)+F_(p e)$)。在图 9.9b 中，有效黏结区向梁端移动。该移动减小预应力筋中的拉力，但增大了总黏结力，直至钢绞线拉力等于有效黏结力时停止。随后根据上述理论确定滑移区范围。滑移区内钢绞线与混凝土应变满足钢绞线总伸长等于滑移区相应混凝土伸长，但不服从平截面假定。钢绞线与混凝土应变可按上述理论评估，详见下一节。

#imgfig("9.8", [黏结力不同转移状态：(a) 转移前；(b) 转移后], "figures/img/fig9_8.png", width: 78%)

#imgfig("9.9", [黏结—滑移区的确定], "figures/img/fig9_9.png", width: 78%)

研究指出，随施加荷载增大，有效黏结区可向梁端移动，如图 9.9c 所示。此时滑移区中的后张段与先张段不同。先张钢绞线将黏结力直接传递至周围混凝土，直至黏结长度超过距梁端的某一长度时停止。当有效黏结区移动到 PC 梁端时，钢绞线后张段继续锚固在梁段中。因此，滑移区范围可通过构件总长度减去有效区两段长度确定。有效黏结区附近钢绞线拉力随力增大而增大，钢绞线和混凝土应变也可由其滑移区等效总伸长获得。相应钢绞线力应称为梁的承载力。对于先张预应力构件，当有效黏结区移动到 PC 梁端时，钢绞线锚固会立即失效 [5, 21, 22]，如图 9.9d 所示。

#heading(level: 3)[9.4.2 不协调变形的量化方法]

如前所述，梁挠度响应的求解依赖施加力 $F_p$ 和锈蚀损失。未锈蚀、轻度锈蚀和严重锈蚀梁在较小施加力下均不会滑移。根据这些条件，可采用平截面假定方法计算其抗弯响应。对于严重锈蚀梁，在很大外力条件下会出现过大滑移；讨论前需先确定滑移区。在这种情况下，钢绞线应变和混凝土应变不服从平截面假定，但钢绞线总伸长等于滑移区相应混凝土伸长。锈蚀下 PC 梁的抗弯响应可由下节按上述理论得到。

为优化计算过程，将梁划分为若干任意段以获得钢绞线和混凝土总伸长，如图 9.10 所示。这些段编号为 1 至 g。滑移区长度设为 $L_s$，滑移区内各段编号为 $m$ 至 $n$；整个弯曲区的截面编号为 $e$ 至 $f$。截面长度定义为 $l_(s, i)$。采用截面平均值表达任意段的应变—应力关系。

Zhang 等 [3] 提出了考虑 PC 梁锈蚀损失差异的钢绞线本构模型，本文采用该模型表征钢绞线力学性能。可假定所有钢绞线在屈服前具有相同的等效应力—应变曲线，随后应力—应变曲线随锈蚀损失增大而改变。当钢绞线锈蚀损失小于临界值 $eta_c$ 时，钢绞线可进入强化阶段；当锈蚀损失小于临界值时，其极限应变随锈蚀损失增大而线性减小；进一步锈蚀的钢绞线在屈服后立即失效。

根据试验结果，锈蚀损失临界值 $eta_c$ 取 11%。考虑锈蚀损失差异的钢绞线本构关系如下：

#eqn("9.21", $f_p = cases(E_p epsilon & quad epsilon <= epsilon_(p y), f_(p y) + E_(p p)(epsilon - epsilon_(p y)) & quad epsilon_(p y) < epsilon <= epsilon_(p u) - (eta / eta_c)(epsilon_(p u) - epsilon_(p y)), quad eta <= eta_c, E_p epsilon & quad epsilon <= epsilon_(p y), quad eta > eta_c, f_(p y) + E_(p p)(epsilon - epsilon_(p y)) & quad epsilon > epsilon_(p y), quad eta > eta_c) $)

#eqn("9.22", $f_c(epsilon_c) = f_c'[ (2 epsilon_c) / (epsilon_(c 0)) - ((epsilon_c) / (epsilon_(c 0)))^2 ], $)

其中 $f_c'$ 为混凝土轴心抗压强度设计值，$epsilon_(c 0)$ 为混凝土相应应变。

钢筋应力—应变关系可理想化为线性弹塑性，屈服后应变硬化取常数 1% [33]，表达为：

#eqn("9.23", $f_s(epsilon_s) = cases(epsilon_s E_s & quad epsilon_s <= epsilon_(s y), f_(s y) + E_(s p)(epsilon_s - epsilon_(s y)) & quad epsilon_s > epsilon_(s y)) $)

其中 $E_s, f_(s y)$ 和 $epsilon_(s y)$ 分别为钢绞线弹性模量、屈服强度和屈服应变；$E_(s p)$ 为钢绞线硬化模量。

对于给定受力状态，当有效黏结力等于有效黏结—滑移区附近的拉力增量时，可识别滑移区。在 $m$ 或 $n$ 段中，钢绞线拉力增量应等于有效黏结力 $F_(e b)$。对于 $m$ 段，相应定义为：

#eqn("9.24", $F_(p, m) = F_(p e) + Delta F_(p, m) = F_(p e) + F_(e b), $)

其中 $F_(p, m)$ 为有效黏结区附近 $m$ 段钢绞线拉力；$F_(p e)$ 为有效预应力，$Delta F_(p, m)$ 为 $m$ 段拉力增量。

滑移区任意段 $i$ 的钢绞线拉力计算为：

#eqn("9.25", $F_(p, i) = cases(F_(p, m) + L_p R(eta) tau_f l_(i m) & quad m <= i < e, F_(p, m) + L_p R(eta) tau_f l_(e m) & quad e <= i < f, F_(p, m) + L_p R(eta) tau_f (l_(n m) - l_(i m)) & quad f <= i < n) $)

其中 $F_(p, i)$ 为任意段 $i$ 的钢绞线拉力；$l_(i m)$ 为段 $i$ 到段 $m$ 的距离；$l_(e m)$ 为段 $e$ 到段 $m$ 的距离；$l_(n m)$ 为段 $n$ 到段 $m$ 的距离。

根据式 (9.21) 给出的钢绞线本构模型，任意段 $i$ 的钢绞线应变定义为：

#eqn("9.26", $epsilon_(p, i) = cases((F_(p, i)) / ((1 - eta) A_p E_p) & quad F_(p, i) <= (1 - eta) A_p f_(p y), epsilon_(p y) + (F_(p, i)) / ((1 - eta) A_p E_(p p)) - (f_(p y)) / (E_(p p)) & quad F_(p, i) > (1 - eta) A_p f_(p y)) $)

其中 $epsilon_(p, i)$ 为段 $i$ 中钢绞线应变；$A_p$ 为锈蚀前钢绞线截面面积。

滑移区内钢绞线伸长量之和，包括两个有效黏结区伸长和所有滑移段钢绞线伸长，计算为：

#eqn("9.27", $Delta L_p = 2 s_3 + sum_(i=m)^n [l_(s, i)(epsilon_(p, i) - epsilon_(p e, i))], $)

其中 $Delta L_p$ 为滑移区内钢绞线总伸长；$epsilon_(p e, i)$ 为钢绞线预应变；$s_3$ 为有效黏结区内考虑相对较小值的滑移距离，如图 9.10 所示。$s_3$ 值随锈蚀增大而减小，本文忽略其影响 [10]。

给定受力状态下可快速获得各段弯矩 $M_(s, i)$。各段钢绞线拉力 $F_(p, i)$ 由式 (9.25) 计算。接下来，各段混凝土顶、底纤维应变 $epsilon_(c t, i)$ 和 $epsilon_(c b, i)$ 可根据平衡方程按以下内容获得。

本研究假定钢筋未锈蚀。此时钢筋和混凝土应变均符合平截面假定，如图 9.11 所示。纵向钢筋和架立钢筋应变可计算为：

#eqn("9.28", $epsilon_(s, i) = epsilon_(c t, i) + (epsilon_(c b, i) - epsilon_(c t, i)) / h h_0 $)

#eqn("9.29", $epsilon_(s, i)' = epsilon_(c t, i) + (epsilon_(c b, i) - epsilon_(c t, i)) / h a_s', $)

其中 $epsilon_(s, i)$ 和 $epsilon_(s, i)'$ 分别为纵向钢筋和架立钢筋应变；$h$ 为段高；$h_0$ 为纵向钢筋中心到梁顶纤维的距离；$a_s'$ 为架立钢筋中心到梁顶纤维的距离。

纵向钢筋和架立钢筋的力计算为：

#eqn("9.30", $F_(s, i) = A_s f_s(epsilon_(s, i)) $)

#eqn("9.31", $F_(s, i)' = A_s' f_s(epsilon_(s, i)'), $)

其中 $F_(s, i)$ 为纵向钢筋力，$F_(s, i)'$ 为架立钢筋力；$A_s$ 为纵向钢筋截面面积，$A_s'$ 为架立钢筋截面面积；$f_s(epsilon_(s, i))$ 和 $f_s(epsilon_(s, i)')$ 分别为纵向钢筋和架立钢筋应力。上述参数可由相应应变按式 (9.23) 本构关系确定。

混凝土压力由 0 到 $h$ 积分极限应力获得，计算为：

#eqn("9.32", $F_(c, i) = integral_0^h f_c(epsilon_c) b dif y $)

#eqn("9.33", $overline(y)_i = (integral_0^h f_c(epsilon_c) b y dif y) / (F_(c, i)), $)

其中 $F_(c, i)$ 为混凝土压力；$f_c(epsilon_c)$ 为混凝土应力；$b$ 为梁宽；$y$ 为混凝土顶纤维到截面高度的距离；$overline(y)_i$ 为混凝土等效压力块形心到顶纤维的距离。

所有段中钢筋力、预应力钢绞线力、弯矩和混凝土力应满足以下平衡方程。各段混凝土顶、底纤维应变 $epsilon_(c t, i)$、$epsilon_(c b, i)$ 表达为：

#eqn("9.34", $F_(p, i) + F_(s, i) + F_(s, i)' + F_(c, i) = 0 $)

#eqn("9.35", $F_(s, i)(h_0 - d_p) + F_(s, i)'(d_p - a_s') + F_(c, i)(d_p - overline(y)_i) = M_(s, i), $)

其中 $d_p$ 为预应力钢绞线中心到 PC 梁顶纤维的距离。

根据上述理论，钢绞线位置处混凝土应变增量计算为：

#eqn("9.36", $Delta epsilon_(p c, i) = (epsilon_(c b, i) - epsilon_(c b e, i)) + (d_p / h)[(epsilon_(c t, i) - epsilon_(c t e, i)) - (epsilon_(c b, i) - epsilon_(c b e, i))], $)

其中 $Delta epsilon_(p c, i)$ 为钢绞线位置处混凝土应变增量；$epsilon_(c t e, i)$ 和 $epsilon_(c b e, i)$ 分别为混凝土顶、底纤维预应变。

钢绞线位置处混凝土伸长量之和为：

#eqn("9.37", $Delta L_(p c) = sum_(i=m)^n l_(s, i) Delta epsilon_(p c, i), $)

其中 $Delta L_(p c)$ 为钢绞线位置处混凝土伸长量之和。在预应力钢绞线伸长量之和与相应混凝土伸长量之和相等之前，可表达为：

#eqn("9.38", $Delta L_p = Delta L_(p c) $)

若上述钢绞线伸长量与相应混凝土伸长量不相等，可修正假定的滑移区长度 $L_s$ 并按式 (9.37) 修正计算过程。给定受力状态下可获得混凝土、钢筋和预应力钢绞线的应变、应力及力。随给定力增大，混凝土或预应力钢绞线应变超过相应允许值是确定梁抗弯强度的关键。

#imgfig("9.10", [试件分段], "figures/img/fig9_10.png", width: 78%)

#imgfig("9.11", [应变与应力分布], "figures/img/fig9_11.png", width: 72%)

#heading(level: 2)[9.5 考虑黏结退化的承载力评估]

#heading(level: 3)[9.5.1 黏结退化模型]

本研究中，Wang 等 [30] 提出评估锈蚀后混凝土与钢绞线黏结—滑移关系的本构模型。该考虑局部黏结特性的本构模型由 CEB Model Code [3] 求解变形钢筋问题的方法发展而来，并已验证适用于埋入混凝土中的钢绞线 [30]。如图 9.12 所示，黏结传递区可分为三个不同区段：非线性区（黏结应力持续增大至最大值）、线性下降区和线性不变区，计算为：

#eqn("9.39", $tau = cases(tau_(max)(s / s_2)^alpha & quad 0 <= s <= s_2, tau_(max) - (tau_(max) - tau_f)((s - s_2) / (s_3 - s_2)) & quad s_2 <= s <= s_3, tau_f & quad s_3 <= s) $)

其中 $tau_(max)$ 为黏结应力最大值，良好黏结条件下取 $1.25 sqrt(f_(c k))$，其他黏结条件下取 $2.5 sqrt(f_(c k))$；$f_(c k)$ 为混凝土抗压强度标准值；$tau_f$ 为考虑残余摩擦的应力，取 $0.4 tau_(max)$；$alpha$ 取常数 0.4；对应滑移区中，$s_2$ 为最大黏结应力对应滑移，$s_3$ 为残余摩擦应力对应滑移。

本研究提出等效双均匀黏结应力模型以简化上述计算过程。黏结应力通过过大滑移前的耗能等效获得，并定义为常数，即沿钢绞线长度方向等效耗能以满足非均匀分布要求，如图 9.12 所示。等效平均黏结应力 $tau_(a v e)$ 计算为：

#eqn("9.40", $tau_(a v e) = (integral_0^(s_2) [tau_(max)(s / s_2)^alpha] dif s + integral_(s_2)^(s_3) [tau_(max) - (tau_(max) - tau_f)((s - s_2) / (s_3 - s_2))] dif s) / (s_3) $)

将这些参数代入式 (9.40)，等效平均黏结应力 $tau_(a v e)$ 可计算为：

#eqn("9.41", $tau_(a v e) = (s_2) / ((alpha + 1) s_3) tau_(max) + (s_3 - s_2) / (2 s_3) (tau_(max) + tau_f) approx 0.7 tau_(max) $)

钢绞线锈蚀损失增大会降低黏结强度，并在较小给定力条件下导致有效黏结力提前传递。本研究中，Wang 等 [30] 研究了评估钢绞线锈蚀后黏结应力退化的模型。归一化后最大黏结应力降低，可视为考虑钢绞线锈蚀损失的函数，如图 9.13 所示。当钢绞线锈蚀低于 6% 时，钢绞线最大黏结应力保持不变；当锈蚀损失超过 6% 时，黏结应力呈指数下降。该函数可表达为：

#eqn("9.42", $R(eta) = cases(1.0 & quad eta <= 6%, 2.03 e^(-0.118 eta) & quad eta > 6%) $)

其中 $R(eta)$ 为归一化后最大黏结应力；$eta$ 为钢绞线锈蚀损失。

过大滑移通常在钢绞线屈服后出现。根据 ACI 318 [13]，钢绞线拉力下有效黏结长度增量可表达为：

#eqn("9.43", $l_(e b) = (f_(p y) - f_(p e)) / 7 d_p, $)

其中 $l_(e b)$ 为有效黏结区长度；$f_(p y)$ 为钢绞线屈服强度；$f_(p e)$ 为钢绞线有效应力；$d_p$ 为钢绞线直径。

锈蚀下钢绞线的有效黏结力计算为：

#eqn("9.44", $F_(e b) = 0.7 R(eta) tau_(max) L_p l_(e b), $)

其中 $F_(e b)$ 为钢绞线有效黏结力；$L_p$ 为钢绞线周长。

#imgfig("9.12", [钢绞线—混凝土界面黏结应力—滑移关系], "figures/img/fig9_12.png", width: 78%)

#imgfig("9.13", [归一化黏结应力与锈蚀损失], "figures/img/fig9_13.png", width: 68%)

#heading(level: 3)[9.5.2 承载力计算]

对于锚固不良的后张构件或先张构件，承载力由钢绞线不同锚固失效决定。图 9.14 给出承载力计算流程。

阶段 I：计算参数有效黏结力并划分平面单元。计算钢绞线与混凝土之间的有效黏结力 $F_(e b)$ 和有效黏结长度 $l_(e b)$。计算锈蚀黏结—滑移区最大长度 $L_(s, max)$，约为梁长减去两倍有效黏结长度。然后将最大黏结—滑移区划分为平面单元。

阶段 II：有效黏结区滑移前分析与计算。给定较小的计算力 $P$，计算各单元弯矩值 $M_(s, i)$。此时力值较小，混凝土梁不滑移，因此按平截面假定计算最大混凝土应变、钢绞线应变和拉力。钢绞线拉力随计算荷载增大而增大；当超过有效黏结力与钢绞线有效预应力之和 ($F_(p e)+F_(e b)$) 时，进入下一步计算；否则继续增大荷载并重复此步。计算中检查钢绞线拉应变和混凝土压应变是否超过允许值，从而确定抗弯承载力。

阶段 III：有效黏结区滑移过程分析与计算。此时有效黏结段附近钢绞线拉力已知 ($F_(p, m)=F_(p e)+F_(e b)$)，但黏结滑移段长度 $L_s$ 未知。因此，首先假定钢绞线黏结—滑移段长度 $L_s$，按式 (9.25)--(9.27) 计算相应应力变形及黏结—滑移段总伸长 $Delta L_p$；然后按式 (9.28)--(9.37) 计算各单元混凝土应变及黏结—滑移段混凝土总伸长 $Delta L_c$。若考虑有效黏结段后计算钢绞线总伸长 $Delta L_p$ 与计算混凝土总伸长 $Delta L_c$ 不相等，需重新假定黏结—滑移段长度 $L_s$ 并重新计算直至相等。$L_s$ 随计算力增大而增大；一旦超过其最大长度 $L_(s, max)$，进入下一步计算；否则继续增大荷载并重复此步。计算中检查钢绞线拉应变和混凝土压应变是否超过允许值，从而确定抗弯承载力。

阶段 IV：有效黏结区滑移至端部时的分析与计算。此时混凝土梁黏结—滑移段长度已知 ($L_s = L_(s, max)$)，但有效黏结段附近钢绞线拉力 $F_(p, m)$ 未知。因此，首先假定端部钢绞线拉力 $F_(p, m)$，按式 (9.25)--(9.27) 计算黏结滑移段相应应力变形和总伸长 $Delta L_p$；然后按式 (9.28)--(9.37) 计算各单元混凝土应变及黏结—滑移段混凝土总伸长 $Delta L_c$。若有效黏结段钢绞线计算总伸长 $Delta L_p$ 与混凝土总伸长 $Delta L_c$ 不相等，需重新假定端部钢绞线拉力 $F_(p, m)$ 并重新计算直至相等。钢绞线拉力 $F_(p, m)$ 随计算力增大而在梁端增大。当总有效黏结力与端部锚固力之和 ($F_(e b)+F_(p, "end")$) 小于 $F_(p, m)$ 时，试件发生锚固失效；否则继续增大荷载并重复此步。计算中检查钢绞线拉应变和混凝土压应变是否超过允许值，以确定抗弯承载力。

#imgfig("9.14", [计算流程], "figures/img/fig9_14.png", width: 58%)

#heading(level: 3)[9.5.3 模型验证]

采用 8 根后张 PC 梁验证模型可行性。梁尺寸为 150 mm × 220 mm × 2000 mm。梁底锚固 2 根 8 mm 普通钢筋；梁顶布置间距 90 mm 的 8 mm 箍筋和 2 根 12 mm 带肋钢筋。梁底和梁顶采用 15.2 mm 七丝钢绞线施加预应力，初始预应力 1395 MPa，并浇筑于 32 mm 混凝土管道中。预应力钢绞线张拉后对管道灌浆。不同时间的预应力钢绞线加速锈蚀可产生不同锈蚀损失。对梁进行三分点加载试验研究其抗弯强度，如图 9.15 所示。

预应力钢绞线屈服强度和极限强度分别取 1830 MPa 和 1910 MPa，8 mm 光圆钢筋分别取 235 MPa 和 310 MPa，12 mm 带肋钢筋分别取 335 MPa 和 425 MPa。预应力钢绞线弹性模量取 195 GPa，普通钢筋取 210 GPa。试验条件下各 PC 梁的混凝土强度 $f_c$、钢绞线锈蚀损失 $eta$ 和承载力 $M_(exp)$ 见表 9.2。

试验梁抗弯强度可由上述模型确定。将锈蚀梁划分为 200 段，每段长 10 mm，给定荷载 1 kN，每步增加 1 kN。有效黏结区的整个剪弯跨度可由上述计算方法确定，且有效黏结区在加载过程中会发生移动。根据上述条件，最大黏结应力可取较大值 $2.5 sqrt(f_(c k))$，有效黏结区长度按 ACI 318 [13] 提出的钢绞线传递长度计算方法修正为较小值，计算为：

#eqn("9.45", $l_(e b) = (f_(p y) - f_(p e)) / 21 d_p $)

预测抗弯强度 $M_(c a l, p)$ 见图 9.16 并列于表 9.1。上述方法对梁承载力的预测与试验结果吻合良好，最大预测误差约为 15%。上述模型可为合理预测锈蚀 PC 梁承载力提供有效方法。表 9.2 给出了仅考虑钢绞线截面损失和材料劣化的简化理论，其预测抗弯承载力为 $M_(c a l, s)$。由于锈蚀钢绞线与混凝土黏结退化引起应变不协调，简化理论的误差逐渐增大；且随着锈蚀损失增大，误差值对 PC 结构承载力有重要影响。上述模型给出了计算 PC 结构不协调应变的关键方法。不同受力过程下梁的协调系数见图 9.16。

#imgfig("9.15", [梁构造详图（单位：mm）], "figures/img/fig9_15.png", width: 82%)

#tableblock("9.2", [梁的相应参数值], {
  datatable(
    ([梁号], [$f_c$ (MPa)], [$eta$ (%)], [$M_(exp)$ (kN·m)], [$M_(c a l, s)$ (kN·m)], [$M_(c a l, s) slash M_(exp)$], [$Omega_u$], [$M_(c a l, p)$ (kN·m)], [$M_(c a l, p) slash M_(exp)$]),
    (
      ([PE0], [34.1], [0], [37.8], [37.5], [0.99], [1.0], [37.5], [0.99]),
      ([PE5], [32.4], [12.1], [33.0], [33.9], [1.03], [1.0], [33.9], [1.03]),
      ([PE6], [32.4], [19.5], [31.5], [32.1], [1.02], [0.79], [30.9], [0.98]),
      ([PE7], [34.3], [27.0], [28.8], [30], [1.04], [0.74], [29.1], [1.01]),
      ([PE2], [33.7], [46.0], [21.0], [24.6], [1.17], [0.68], [22.2], [1.06]),
      ([PE3], [33.7], [61.7], [15.9], [20.1], [1.26], [0.66], [18.3], [1.15]),
      ([PE1], [33.7], [73.7], [13.5], [16.5], [1.22], [0.67], [14.7], [1.09]),
      ([PE4], [33.7], [84.7], [11.7], [13.2], [1.13], [0.66], [12.0], [1.03]),
    ),
    widths: (0.65fr, 0.8fr, 0.7fr, 0.95fr, 1.05fr, 1.05fr, 0.65fr, 1.05fr, 1.05fr),
    size: 7.6pt,
  )
})

#imgfig("9.16", [试验与预测抗弯承载力对比], "figures/img/fig9_16.png", width: 68%)

#heading(level: 3)[9.5.4 锈蚀对不协调变形的影响]

如上所述，锈蚀引起的黏结退化会导致钢绞线与混凝土之间产生不协调应变，从而影响承载力。针对这种情况，采用协调系数评估这些梁中的不协调应变，并采用所提模型计算锈蚀损失增大对不协调应变的影响。

钢绞线、混凝土和钢筋在给定力下的应变示意图见图 9.12。协调系数可由下式计算并用于计算相应值：

#eqn("9.46", $Omega = (epsilon_p) / (epsilon_(p, c a l)), $)

其中 $Omega$ 为协调系数；$epsilon_p$ 为 PC 结构跨中位置钢绞线应变；$epsilon_(p, c a l) = epsilon_(p e) + Delta epsilon_(p c)$ 为按平截面假定方法计算的钢绞线相应应变；$epsilon_(p e)$ 为钢绞线有效预应力；$Delta epsilon_(p c)$ 为混凝土钢绞线位置处应变增量。

#imgfig("9.17", [不同锈蚀 PC 梁的协调系数（CL：锈蚀损失）], "figures/img/fig9_17.png", width: 78%)

利用该模型计算了各梁加载过程中的协调系数。图 9.17 给出了所有试验 PC 梁的计算协调系数。锈蚀损失为 15% 和 38% 的梁协调系数也可在图 9.17 中给出。协调系数随锈蚀损失增大和荷载率增大而减小。对于未锈蚀结构 PE0 和轻度锈蚀结构 PE5，由于有效黏结，不发生滑移，整个加载过程中协调系数通常可取常数 1.0。这表明锈蚀损失小于 13% 时，其值对相应不协调应变几乎没有影响。

随着力增大，进一步锈蚀梁的协调系数下降。PC 梁锈蚀越严重，在小力条件下协调系数下降越早。轻度锈蚀梁 PE6、PE7 的协调系数在较大给定力条件下才会下降；协调系数减小时梁的失效更为缓慢。对于严重锈蚀梁，协调系数在小加载条件下就会降低，但这些 PC 梁破坏较慢，且基本达到等效协调系数值。

极限协调系数定义为梁在极限状态下的协调系数，是评估承载力的有效方法，见图 9.18 和表 9.2。在 PC 梁锈蚀损失超过 13% 之前，极限协调系数保持常数 1.0；随后迅速下降至较小常数，并在梁进一步锈蚀时保持该较小值不变。

#imgfig("9.18", [锈蚀 PC 结构的极限协调系数], "figures/img/fig9_18.png", width: 68%)

极限协调系数预测及其变化与黏结承载力下降吻合良好。对于轻度锈蚀梁和未锈蚀梁，在加载试验过程中不发生滑移和协调应变，其黏结能力可定义为最佳黏结能力，相应协调系数通常保持常数 1.0。对于中度锈蚀 PC 梁，钢绞线拉力超过有效黏结力后开始滑移，导致协调系数降低；这些梁在有效黏结区移动过程中发生破坏。滑移区的差异导致锈蚀 PC 梁极限协调系数降低。对于严重锈蚀梁，黏结能力较差，有效黏结区往往迅速向 PC 梁端移动。上述方法能够准确评估有效黏结退化并合理预测承载力。

#heading(level: 2)[9.6 结论]

1. 锈蚀降低钢绞线极限应变，导致钢绞线脆性破坏。锈蚀对钢绞线弹性模量和屈服强度影响较小。锈蚀降低 PC 梁极限承载力并改变破坏模式。

2. 本文提出锈蚀 PC 梁残余承载力解析模型。该模型可考虑黏结劣化引起的不协调应变及不同破坏模式。

3. 通过试验研究验证了直线锚固、弯钩锚固和焊接锚固锈蚀 PC 梁预测模型的精度。所提模型能有效量化锈蚀引起的黏结劣化，并合理预测锈蚀 PC 梁的抗弯承载力与破坏模式。

4. 黏结退化引起不协调应变。当锈蚀损失低于 13% 时，其对相应不协调应变影响较小；随施加力增大，进一步锈蚀使协调系数迅速降至较小值。

#refs-heading()

#refentry(1)[A.K. Azad, S. Ahmad, S.A.J.A.M.J. Azher, Residual strength of corrosion-damaged reinforced concrete beams, 104(1), 40 (2007)]
#refentry(2)[A.J.M.O.C.R. Baker, A plastic theory of design for ordinary reinforced and prestressed concrete including moment re-distribution in continuous members. 1(2), 57–66 (1949)]
#refentry(3)[B. Belletti, C. Damoni, J.A. den Uijl, M.A. Hendriks, J.C. Walraven, Shear resistance evaluation of prestressed concrete bridge beams: fib Model Code 2010 guidelines for level IV approximations. Struct. Concr. 14(3), 242–249 (2013)]
#refentry(4)[K. Bhargava, A. Ghosh, Y. Mori, S.J.N.E. Ramanujam, Design, Corrosion-induced bond strength degradation in reinforced concrete—Analytical and empirical models. 237(11), 1140–1157 (2007)]
#refentry(5)[L.A. Caro, J.R. Martí-Vargas, P.J.E.S. Serna, Prestress losses evaluation in prestressed concrete prismatic specimens. 48, 704–715 (2013)]
#refentry(6)[A. Castel, D. Coronelli, N.A. Vu, R.J.J.O.S.E. François, Structural response of corroded, unbonded posttensioned beams. 137(7), 761–771 (2011)]
#refentry(7)[A. Castel, R. François, G. Arliguie, Mechanical behaviour of corroded reinforced concrete beams—Part 2: bond and notch effects. Mater. Struct. 33(9), 545–551 (2000)]
#refentry(8)[D. Cavell, P.J.C. Waldron, Structures, A residual strength model for deteriorating post-tensioned concrete bridges. 79(4), 361–373 (2001)]
#refentry(9)[L. Chung, J.-H.J. Kim, S.-T.J.C. Yi, C. Composites, Bond strength prediction for reinforced concrete members with highly corroded reinforcing bars. 30(7), 603–611 (2008)]
#refentry(10)[M.P. Collins, D. Mitchell, Shear and torsion design of prestressed and non-prestressed concrete beams. PCI J. 25(5), 32–100 (1980)]
#refentry(11)[A. Committee, Building Code Requirements for Structural Concrete (ACI 318-08) and Commentary (American Concrete Institute, 2008)]
#refentry(12)[M. Dekoster, F. Buyle-Bodin, O. Maurel, Y. Delmas, Modelling of the flexural behaviour of RC beams subjected to localised and uniform corrosion. Eng. Struct. 25(10), 1333–1341 (2003)]
#refentry(13)[S. El-Tawil, C. Ogunc, A. Okeil, M. Shahawy, Static and fatigue analyses of RC beams strengthened with CFRP laminates. J. Compos. Constr. 5(4), 258–267 (2001)]
#refentry(14)[M.H.J.A.S.J. Harajli, On the stress in unbonded tendons at ultimate: critical assessment and proposed changes. 103(6), 803 (2006)]
#refentry(15)[K.A.J.J.O.B.E. Harries, Structural testing of prestressed concrete girders from the Lake View Drive Bridge. 14(2), 78–92 (2009)]
#refentry(16)[C. Higgins, W.C. Farrow III., Tests of reinforced concrete beams with corrosion-damaged stirrups. ACI Mater. J. 103(1), 133 (2006)]
#refentry(17)[M. Kiviste, J.J.E.S. Miljan, Evaluation of residual flexural capacity of existing pre-cast prestressed concrete panels—A case study. 32(10), 3377–3383 (2010)]
#refentry(18)[C.Q. Li, J.J.M.O.C.R. Zheng, Propagation of reinforcement corrosion in concrete and its effects on structural deterioration. 57(5), 261–271 (2005)]
#refentry(19)[Q. Liu, P. Zhang, J. Zhao, Duct grouting investigation and research on mechanical properties of steel strand in PC continuous bridges. Constr. Technol 36(2), 63–66 (2007)]
#refentry(20)[P.S. Mangat, M.S. Elgarf, Flexural strength of concrete beams with corroding reinforcement. Struct. J. 96(1), 149–158 (1999)]
#refentry(21)[J.R. Martí-Vargas, P. Serna, J. Navarro-Gregori, J. Bonet, Effects of concrete composition on transmission length of prestressing strands. Constr. Build. Mater. 27(1), 350–356 (2012)]
#refentry(22)[J.R. Martí-Vargas, L. Caro, P. Serna, Experimental technique for measuring the long-term transfer length in prestressed concrete. Strain 49(2), 125–134 (2013)]
#refentry(23)[R. Powers, Corrosion evaluation of post-tensioned tendons on the Niles Channel Bridge. (FDOT, Gainesville, FL, 1999)]
#refentry(24)[Z. Rinaldi, S. Imperatore, C. Valente, Experimental evaluation of the flexural behavior of corroded P/C beams. Constr. Build. Mater. 24(11), 2267–2278 (2010)]
#refentry(25)[A.J. Schokker, J.E. Breen, M.E. Kreger, Grouts for bonded post-tensioning in corrosive environments. Mater. J. 98(4), 296–305 (2001)]
#refentry(26)[M. Schupack, PT grout: bleed water voids. Concr. Int. 26(8), 69–77 (2004)]
#refentry(27)[A.A. Torres-Acosta, S. Navarro-Gutierrez, J.J.E.S. Terán-Guillén, Residual flexure capacity of corroded reinforced concrete beams. 29(6), 1145–1152 (2007)]
#refentry(28)[F.D.O. Transportation, Sunshine Skyway Bridge post-tensioned tendons investigation (Parsons Brinckerhoff Quade and Douglas, Tallahassee, FL, 2001)]
#refentry(29)[N.A. Vu, A. Castel, R.J.E.S. François, Response of post-tensioned concrete beams with unbonded tendons including serviceability and ultimate state. 32(2), 556–569 (2010)]
#refentry(30)[L. Wang, X. Zhang, J. Zhang, J. Yi, Y. Liu, Simplified model for corrosion-induced bond degradation between steel strand and concrete. J. Mater. Civ. Eng. 29(4), 04016257 (2017)]
#refentry(31)[W.-Q. Wu, X.-G. Chen, B. Li, Q.-H. Xie, Investigation of construction quality evaluating indices in PC continuous box-girder. J. Architect. Civil Eng. 3 (2009)]
#refentry(32)[Y.-Z. Wu, H.-L. Lv, S.-C. Zhou, Z.-N.J.C. Fang, B. Materials, Degradation model of bond performance between deteriorated concrete and corroded deformed steel bars. 119, 89–95 (2016)]
#refentry(33)[X. Zhang, L. Wang, J. Zhang, Y. Liu, Corrosion-induced flexural behavior degradation of locally ungrouted post-tensioned concrete beams. Constr. Build. Mater. 134, 7–17 (2017)]
#refentry(34)[J.R. Eyre, M.A. Nokhasteh, Strength assessment of corrosion damaged reinforced concrete slabs and beams. Proceedings of the Institution of Civil Engineers—Structures and Buildings 94(2), 197–203 (1992)]
#refentry(35)[J. Cairns, Z. Zhao, Behaviour of concrete beams with exposed reinforcement. Proceedings of the Institution of Civil Engineers—Structures and Buildings 99(2), 141–154 (1993)]
#refentry(36)[T.E. Maaddawy, K. Soudki, T. Topper, Analytical model to predict nonlinear flexural behavior of corroded reinforced concrete beams. ACI Structural Journal 102(4), 550 (2005)]
