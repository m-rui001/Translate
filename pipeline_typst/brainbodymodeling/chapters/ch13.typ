#import "../template.typ": *

= 第 13 章　计算建模的启示：视网膜神经节细胞的选择性刺激

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Tianruo Guo、David Tsai、Siwei Bai、Mohit Shivdasani、Madhuvanthi Muralidharan、Liming Li、Socrates Dokos、Nigel H. Lovell]]

== 1　引言

视网膜假体旨在通过电刺激退化视网膜中幸存的神经元来恢复色素性视网膜炎患者的图案视力。尽管全球对开发高分辨率植入物的“竞赛”产生了浓厚的兴趣，该领域的三种设备已商业化，并且大量人体试验证明了设备恢复部分功能性视力的能力，但大多数植入患者的体验在很大程度上令人印象深刻。迄今为止，所有测试的植入物诱发的光幻视仍然很复杂，人类受试者报告诱发的感知类似于光环、斑点、楔形、条纹或其他形状\[1,2,3,4\]。因此，目前的设备仅适用于严重失明的患者，直到视力质量显着改善。许多残留视力的患者本来可以从这种技术的采用中受益，但他们仍在“等待”替代的适当治疗方法。

现有的视网膜神经假体无法提供更好的视觉感知的一个可能的主要原因可能是在视网膜的大面积区域中不加区别地激活不同类型的神经元，从而向高级视觉中心提供相互矛盾的信息。为了解决这个问题，我们需要更好地了解不同功能性视网膜神经节细胞（RGC）类型如何响应人工电刺激。特别是，如果不同的 RGC 类型可以在所需的时空序列中选择性或差异性地激活，则大脑可以更准确地解释引发的信号，从而产生更有意义和实用的视觉感知。

先前的报告表明，1-6 kHz 高频电刺激 (HFS) 可能会引起不同 RGC 的差异兴奋，其方式类似于健康视网膜中 RGC 对光刺激的反应 \[5,6,7,8\]。这些研究表明，在引发与 RGC 编码平行的 RGC 反应方面具有巨大的前景：一种 RGC 类型在电刺激期间表现出尖峰活动增加，而另一种类型在给予相同的刺激参数时表现出尖峰活动减少。为了测试更大范围的 HFS 参数是否可以改善甚至最大化 ON 和 OFF RGC 通路的差异激励，我们首先使用 NEURON 计算环境使用 ON 和 OFF RGC 的生物物理和形态学详细计算模型进行计算机研究，以评估一系列电刺激幅度 (10–70 μA) 和频率 (1–10 kHz) 对 RGC 响应的性能。

此外，为了研究ON和OFF RGC树突形态对HFS诱导反应的影响，我们开发了一种神经形态生成器，能够生成具有可调形态特性的RGC，包括树突域半径、总树突长度和分层水平。据报道，神经元形态在塑造反应特性以及整个中枢神经系统 (CNS) 中许多细胞类型的神经元输入整合中发挥着至关重要的作用 \[9, 10\]。因此，RGC 中可能也存在类似的形态依赖性。

最后，我们使用基于群体的 ON 和 OFF 层计算模型来探索具有临床相关电极尺寸和位置以及刺激持续时间的电刺激的性能。

== 2　材料与方法

=== 2.1　ON和OFF RGC簇的计算模型

ON 和 OFF RGC 集群是使用计算软件 NEURON \[11\] 实现的。用于模拟单个 RGC 的技术之前已详细描述过 \[12,13,14\]。

首先，通过定制的神经形态发生器模拟不同RGC的形态结构\[13, 15\]（见图1A）。RGC 胞体最初被定义为原点处的一个点。以胞体为中心，在具有用户定义半径的圆形平面区域内分布多个随机载体点，作为树突生长的基础。一种基于最小生成树算法\[16\]的算法，通过将不连接的载体点连接到树的节点来生成树突分支。在每一步中，都会从体体开始扫描所有节点，以找到最接近树的载体点。使用代价函数计算载体点与树中节点之间的加权距离$upright("d") med^tilde.op$，如下：

#eq("1", $ d^tilde.op = d_e bullet (1 - b f) + d_p bullet b f $)

其中 d #sub[e] 是树突树中载体点与节点之间的欧氏距离；d #sub[p] 为从体体到承载点沿对应分支的路径长度，为 d #sub[e] 与从体体到对应节点的分支长度之和；b #sub[f] 是一个平衡因子，它在代价函数中对 d #sub[e] 和 d #sub[p] 进行权衡。选择$upright("d") med^tilde.op$最短的承载点作为与相应节点连接的候选点。创建树突树后，体细胞被延伸成 15 微米的片段。随后添加了 50 μm 长的轴突小丘和 1000 μm 长的轴突。轴突和体细胞之间的垂直距离设置为10μm，轴突的第一个50μm段被定义为轴突初始段（AIS）。RGC树突形态参数\[17\]，包括树突域半径（μm）、总树突长度（μm）和分层水平（μm），根据已发表的豚鼠视网膜ON和OFF RGC形态数据进行调整（见表1）。

#figimg("1", [（一个）。重建 ON（红色）和 OFF（蓝色）细胞的 RGC 形态。（二）。基于群体的模型的缩放区域，具有 ON（红色）和 OFF（蓝色）RGC 层。RGC 均匀分布在方形网格上，相邻细胞之间横向距离为 40 μm，纵向距离为 40 μm。每层总共模拟 21 × 21 个细胞。视网膜下刺激电极（Φ = 200 μm）放置在 RGC 体细胞阵列上方 200 μm 处], "figures/ch13_fig1.jpg", width: 84%)

#tab("1", [RGC形态参数], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*4,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[RGC]], [#strong[电阻率（μm）]], [#strong[长（微米）]], [#strong[S（微米）]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [开],
  [287],
  [7300],
  [10],
  [关闭],
  [218],
  [6700],
  [50],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

其次，本研究中使用的离子模型可以用等效电缆方程表示：

#eq("2", $ sigma frac(partial^2 V_m, partial x^2) = A (C_m frac(partial V_m, partial t) + J_(i o n)) $)

其中 V #sub[m] 表示膜电位，x 是轴向电缆距离，σ 是细胞内电导率 (mS∙cm #super[−1])，A 是局部细胞表面积与体积之比 (cm #super[−1])，每单位膜面积的膜电容 (C #sub[m]) 设置为 1 μF∙cm #super[−2]。细胞内轴向电阻率 (1/σ) 设置为 110 Ω·cm。模拟温度为37°C。J #sub[ion] (mA∙cm #super[−2]) 表示总细胞膜离子电流，由 7 个时间相关电流和 1 个泄漏电流组成：

#eq("3", $ J_(i o n) = I_(N a) + I_K + I_(K A) + I_(C a) + I_(K C a) + I_h + I_(C a T) + I_L $)

I #sub[Na]、I #sub[K]、I #sub[KA]、I #sub[Ca] 和 I #sub[KCa] 在之前的 RGC 模型中定义\[18\]，而超极化激活的非选择性阳离子电流 (I #sub[h]) 和低阈值电压激活的钙电流 (I #sub[CaT]) 是较新的补充，已知后两种电流有助于 RGC 激发 \[19，20、21\]。除 I #sub[CaT] 之外的所有门控变量均满足以下一阶常微分方程 (ODE)：

#eq("4", $ d x \/ d t = alpha_x (1 - x) - beta_x x $)

其中 x 是门控变量，α #sub[x]、β #sub[x] 分别是其打开和关闭速率，通常是膜电位 V #sub[m] 的函数。

对于 I #sub[CaT]，使用二阶动力学：

#eqn($ m T : frac(d m_T, d t) = m_T (1 - alpha_(m T)) - beta_(m T) alpha_(m T) $)

#eqn($ h T : d h_T \/ d t = alpha_(h T) (1 - h_T - d_T) - beta_(h T) h_T $)

#eq("5", $ d T : d (d_T) \/ d t = beta_(d T) (1 - h_T - d_T) - alpha_(d T) d_T $)

其中 I #sub[CaT] 的失活过程使用两个转换步骤进行建模：h #sub[T] 和 d #sub[T] \[22\]。

在本章中，ON 和 OFF RGC 模型对所有离子电流共享相同的动力学定义参数。不同细胞区域的离子通道分布被设置为细胞特异性，以重现最近发表的体外全细胞膜片钳数据的刺激依赖性\[14, 23\]。表 2 和表 3 列出了每个池中每个区域的每个速率的估计动力学定义参数和最大膜电导值 (mS/cm #super[2])。

#tab("2", [离子电流公式和动力学参数], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[膜电流]], [#strong[配方]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [我#sub[娜]],
  [$I_(N a) = overline(g)_(N a) m^3 h (V_m - 35)$],
  [$alpha_m = - 0.6 (V_m + 30) \/ ( e^(- 0.1 (V_m + 30)) - 1$],
  [$beta_m = 20 e^(- (V_m + 55) \/ 18)$],
  [$alpha_h = 0.4 e^(- (V_m + 50) \/ 20)$],
  [$beta_h = 6 \/ (1 + e^(- 0.1 (V_m + 20)))$],
  [我#sub[Ca]],
  [$I_(C a) = overline(g)_(C a) c^3 (V_m - V_(C a))$],
  [$frac(d [C a^(2 +)]_i, d t) = - (frac(3, 2 F r) I_(C a)) - frac([C a^(2 +)]_i - 0.0001, 55)$],
  [$V_(C a) = frac(R T, 2 F) med ln (1.8 / [C a^(2 +)]_i)$],
  [$alpha_c = - 0.15 (V_m + 13) \/ (e^(- 0.1 (V_m + 13)) - 1)$],
  [$beta_c = 10 e^(- (V_m + 38) \/ 18)$],
  [我#sub[K]],
  [$I_K = overline(g)_K n^4 (V_m + 68)$],
  [$alpha_n = - 0.02 (V_m + 40) \/ (e^(- 0.1 (V_m + 40)) - 1)$],
  [$beta_n = 0.4 e^(- (V_m + 50) \/ 80)$],
  [我#sub[KA]],
  [$I_(K A) = overline(g)_(K A) A^3 h_A (V_m + 68)$],
  [$alpha_A = - 0.003 (V_m + 90) \/ (e^(- 0.1 (V_m + 90)) - 1)$],
  [$beta_A = 0.1 e^(- (V_m + 30) \/ 10)$],
  [$beta_(h A) = 0.04 e^(- (V_m + 70) \/ 20)$],
  [$beta_(h A) = 0.6 \/ (1 + e^(- 0.1 (V_m + 40)))$],
  [我#sub[KCa]],
  [$I_(K C a) = overline(g)_(K C a) (V_m + 68)$],
  [$g_(K C a) = overline(g)_(K C a) [([C a^(2 +)]_i / 0.001)^2 \/ (1 + ([C a^(2 +)]_i / 0.001)^2)]$],
  [],
  [我#sub[h]],
  [$I_h = overline(g)_(N a) med y med (V_m + 26.8)$],
  [y #sub[∞] = 1/(1 + e #super[(V + 75)/5.5])],
  [$tau_h = 588.2 med e^(0.01 (V_m + 10)) \/ (1 + e^(0.2 (V_m + 10)))$],
  [我#sub[CaT]],
  [$I_(C a T) = overline(g)_(N a) med m_T^3 h_T med (V_m - V_(C a))$],
  [$alpha_(m T) = 1 \/ (1.7 + upright("e")^(- (V_m + 28.8) \/ 13.5))$],
  [$beta_(m T) = (1 + upright("e")^(- frac(V_m + 63, 7.8))) \/ (1.7 + upright("e")^(- frac(V_m + 28.8, 13.5)) med)$],
  [$alpha_(h T) = upright("e")^(- (V_m + 160.3) \/ 17.8)$],
  [$beta_(h T) = alpha_(h T) (sqrt(0.25 + upright("e")^(frac(V_m + 83.5, 6.3))) - 0.5)$],
  [$alpha_d = (1 + upright("e")^(frac(V_m + 37.4, 30))) \/ (240 (0.5 + sqrt(0.25 + e^(frac(V_m + 83.5, 6.3))) med))$],
  [$beta_d = alpha_d sqrt(0.25 + upright("e")^((V_m + 83.5) / 6.3))$],
  [我#sub[L]],
  [$bold(I)_(bold(L)) = overline(bold(g))_(bold(L)) (bold(V)_(bold(m)) + upright(bold(70.5)))$],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#tab("3", [离子通道分布], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*6,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[频道]], [#strong[区域最大膜电导（mS/cm #super[2]）]], [#strong[]], [#strong[]], [#strong[]], [#strong[]], [#strong[索马]], [#strong[轴突]], [#strong[船舶自动识别系统]], [#strong[希尔洛克]], [#strong[树突]], [#strong[]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [开],
  [],
  [],
  [],
  [],
  [],
  [我#sub[娜]],
  [68.4],
  [68.4],
  [254.1],
  [68.4],
  [7.2],
  [我#sub[K]],
  [45.9],
  [45.9],
  [68.85],
  [45.9],
  [42.83],
  [我#sub[KA]],
  [18.9],
  [–],
  [18.9],
  [18.9],
  [13.86],
  [我#sub[Ca]],
  [1.6],
  [–],
  [1.6],
  [1.6],
  [2.133],
  [我#sub[KCa]],
  [0.0474],
  [0.0474],
  [0.0474],
  [0.0474],
  [–],
  [我#sub[h]],
  [0.0286],
  [0.0286],
  [0.0286],
  [0.0286],
  [0.0572],
  [我#sub[CaT]],
  [–],
  [–],
  [–],
  [–],
  [–],
  [我#sub[L]],
  [0.2590],
  [0.2590],
  [0.2590],
  [0.2590],
  [0.2590],
  [关闭],
  [],
  [],
  [],
  [],
  [],
  [我#sub[娜]],
  [45.6],
  [45.6],
  [165.9],
  [45.6],
  [4.818],
  [我#sub[K]],
  [45.9],
  [45.9],
  [68.85],
  [45.9],
  [42.83],
  [我#sub[KA]],
  [18.9],
  [–],
  [18.9],
  [18.9],
  [13.86],
  [我#sub[Ca]],
  [1.6],
  [–],
  [1.6],
  [1.6],
  [2.133],
  [我#sub[KCa]],
  [0.0474],
  [0.0474],
  [0.0474],
  [0.0474],
  [–],
  [我#sub[h]],
  [2.1],
  [2.1],
  [2.1],
  [2.1],
  [4.2],
  [我#sub[CaT]],
  [0.1983],
  [0.1983],
  [0.1983],
  [0.1983],
  [0.9915],
  [我#sub[L]],
  [0.0519],
  [0.0519],
  [0.0519],
  [0.0519],
  [0.0519],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

=== 2.2　ON层和OFF层模拟

为了探索 HFS 诱导的差异激活与更多临床相关电极尺寸、位置和刺激持续时间的普遍性，我们使用基于群体的神经元模型进行了计算机研究。ON 和 OFF RGC 均匀分布在方形网格上，相邻细胞之间的横向距离为 40 μm，纵向距离为 40 μm。每层总共模拟了 21 × 21 个细胞（见图 1B）。

=== 2.3　细胞外电刺激和电极设置

为了模拟细胞外刺激，我们使用了接地位于无穷远处的单极圆形电极盘，并使细胞外域近似均匀。每个空间点的细胞外电位根据分析公式进行调整\[24,25,26\]：

#eq("6", $ V_e = frac(2 V_o, pi) sans(sin)^(- 1) (frac(2 R, sqrt((r - R)^2 + z^2) + sqrt((r + R)^2 + z^2))) $)

其中 r 和 z 分别是距离圆盘中心的径向和轴向距离（z ≠ 0），R 是圆盘的半径。圆盘电位 V #sub[o] 可以通过电刺激电流 I 和细胞外电阻率 ρ #sub[e] (500 Ω∙cm) 确定\[25\]：

#eq("7", $ V_o = frac(I rho_e, 4 R) $)

为了模拟单次ON和OFF RGC刺激，我们定义了一个3D笛卡尔（x，y，z）坐标系，以体细胞为原点，使得RGC树突域的上表面在x-y平面上对齐，并且RGC轴突与y轴对齐。六极电极阵列（每个圆盘电极半径为 15 μm，中心距为 60 μm）位于 (0, -40, -50) μm 位置，其中 (0, 0, 0) μm 是胞体的局部 3D 坐标 \[23\]。使用阴极优先、电荷平衡、对称、恒定电流双相刺激，每相脉冲宽度为 50 μs，没有相间间隔。细胞外刺激幅度范围为 10 至 70 μA，步长为 5 μA，刺激频率范围为 1.0 至 10 kHz，步长为 0.5 kHz。所有脉冲序列的持续时间均为 200 毫秒。

对于基于群体的模拟，使用视网膜下放置的大直径电极（Φ = 200 μm）刺激 ON 层和 OFF 层，该电极位于 RGC 体细胞层上方 200 μm 处。刺激频率设置为 10 kHz。细胞外刺激幅度范围为 10 至 350 μA，步长为 10 μA。所有脉冲序列的持续时间均缩短至 40 毫秒。在体细胞处观察并计数所有引发的尖峰。差异激活是根据一个细胞簇与另一个细胞簇之间的平均总尖峰数的差异来确定的。

== 3　结果

=== 3.1　利用大范围 HFS 参数空间差异激活单个 ON 与 OFF RGC

图 2 A1-2 说明了响应大范围刺激频率（从 1 到 10 kHz）的刺激相关（从 20 到 140 μA）ON 和 OFF RGC 动作电位尖峰计数（尖峰/200 ms）。在体细胞处观察并计数引起的尖峰。我们的模型预测引发的 RGC 尖峰计数高度依赖于刺激频率和幅度。图 2 A1-2 中的颜色表示给定刺激频率和脉冲幅度下 ON 或 OFF 细胞诱发的尖峰数量。

#figimg("2", [使用视网膜前六极电极阵列的开和关 RGC 的计算模型。（A1-A2）。激活图显示了 ON 和 OFF RGC 响应于 200 ms 间隔内传递的一系列刺激幅度 (10–70 μA) 和频率 (1–10 kHz) 引起的总尖峰数量（尖峰/200 ms）。（二）。在 1 至 10 kHz 的频率范围内，将 ON 和 OFF 尖峰计数与刺激幅度并列。（三）。差异 RGC 兴奋性图，定义为 ON 和 OFF RGC 之间总尖峰计数的差异，指示可以优先激活一种细胞类型，同时最小化激活另一种类型的刺激参数], "figures/ch13_fig2.jpg", width: 84%)

当刺激电流在频率高达 6.5 kHz 时超过特定阈值时，ON 单元（图 A1）的总尖峰计数达到稳定水平。然而，当频率高于 7 kHz 时，总尖峰数量最初随着刺激幅度的增加而增加，随后随着幅度的进一步增加而突然下降，从而在频率-幅度拓扑空间中形成非单调表面。相比之下，OFF 细胞（图 A2）在刺激频率高于 2 kHz 时表现出非单调分布。然而，两个激活图都表明，随着刺激频率的增加，HFS 脉冲序列的刺激阈值呈下降趋势，其中阈值定义为能够引发每个非单调尖峰刺激曲线最大尖峰数量 10% 的刺激幅度。

如图2B所示，随着刺激频率的增加，ON和OFF RGC都表现出以尖峰/μA为单位的上升阶段的斜率增加（尖峰计数随着刺激电流的增加而增加的时期），并且随之而来的是下降阶段的较早开始（其中总尖峰数量饱和或下降）。有趣的是，只有在刺激频率高于 9 kHz 时，ON 细胞的刺激依赖性响应才变得相对稳定，而 OFF 细胞响应在高于 5 kHz 的频率下趋于保持不变，从而表明 ON/OFF 细胞特定的频率依赖性。

图 2C 中所示的差异激活图提供了 RGC 类型在每个刺激频率和幅度下的差异激活的替代可视化。每个网格点定义为 ON 和 OFF 细胞的总尖峰数（尖峰/200 ms）之差。我们的模型表明，ON RGC 的差异激活在高刺激幅度（\> 45 μA）和频率（3 至 10 kHz 之间）下最大化。相比之下，所有测试频率的 HFS 脉冲序列均以 10 至 50 μA 的不同刺激幅度诱导关闭 RGC 的强烈差异激活。此外，在图1C中，随着刺激频率从1kHz增加到6kHz，两种细胞类型开始差异激活的阈值逐渐降低。当刺激频率从2 kHz增加到5 kHz时，优先激活ON RGC的刺激电流范围增加，然后当刺激频率从7 kHz增加到10 kHz时逐渐减小。相比之下，优先激活关闭 RGC 的刺激电流范围在所有频率上基本稳定。

根据图2提供的信息，可以选择潜在的最佳刺激参数组合来选择性地刺激ON和OFF细胞。例如，在 60 μA 的 7-kHz 刺激下，ON RGC 被强烈激活，同时阻断 OFF RGC 自发尖峰。相反，在 30 μA 的 1-kHz 刺激下，OFF RGC 被强烈激活，而 ON RGC 保持沉默。

=== 3.2　模拟临床相关条件下的群体 RGC 活动

图 3 显示了模型使用视网膜下放置的大直径电极 (200 μm)（位于 RGC 层上方 200 μm 处）预测 21 × 21 对 ON 和 OFF 细胞群中差异激活的能力。图 3A 显示了整个模拟 ON 和 OFF 群体中引发的总尖峰数量（尖峰/40 毫秒）。我们的模型表明，10kHz HFS 脉冲序列仍然能够诱导具有不同刺激幅度参数的 ON 和 OFF RGC 群体的差异激活。图 3B 所示的差异兴奋性是由 ON 群体和 OFF 群体之间总尖峰数的差异决定的。我们的模型表明，ON RGC 群体的激活在较高的刺激幅度 (\>200 μA) 下最大化。相反，OFF 群体的激发在 20 至 80 μA 的幅度范围内达到最大。

#figimg("3", [使用 21 × 21 对 ON 和 OFF 细胞进行基于计算机群体的 RGC 响应。每个网格点代表给定 X-Y​​ 位置处细胞引发的总尖峰数（尖峰/40 毫秒）。刺激电极位于中心。（一个）。将所有 ON 和 OFF 细胞记录的总引发尖峰数与刺激幅度并置。（二）。差异兴奋性被确定为 ON 和 OFF 群体的总尖峰数之差。（三）。在不同刺激幅度下刺激的 ON 和 OFF 群体的激活图示例。(C1-C2)：当使用小振幅 (60 μA) 刺激时，大量 OFF 群体被强烈激活，而只有局部 ON RGC 被弱激活。白色箭头表示 RGC 轴突方向。(C3-C4)：当刺激幅度逐渐增加到一定水平(\>120μA)时，电极下方局部OFF RGC开始受到抑制，而ON RGC仍逐渐兴奋], "figures/ch13_fig3.jpg", width: 62%)

图 3C 所示的激励图提供了 HFS 期间 ON 和 OFF 群体的不同刺激依赖性。例如，当以小刺激幅度（60μA）刺激时，大量OFF群体（C2）被强烈激活，而只有靠近电极的局部ON RGC（C1）被弱激活。然而，当刺激幅度逐渐增加到一定水平（\>120μA）以上时，电极下方的局部OFF RGC开始受到抑制，而大量ON RGC仍然被越来越兴奋。

== 4　讨论与结论

本章说明的模拟结果表明，通过以下方式将差分神经激活方面的最新实验室进展转化为大规模的临床相关条件的可能性：（1）放宽要求刺激电极靠近RGC细胞体的限制，而在临床条件下不可能定位这些电极，以及（2）将基于HFS的差分激活从视网膜前刺激转化为视网膜下刺激。计算 RGC 模型提供了通过改变关键刺激参数来研究神经调节的能力。该计算方法的优点之一是模型生成的响应空间图可以任意大且细粒度，以便彻底探索刺激参数。由于细胞内记录的侵入性，通过生物实验实现这一点即使不是不可能，也是很困难的。此外，模拟还可用于指导体外实验设计。例如，值得研究基于人群的 RGC 对我们的模型使用高密度多电极阵列 \[27\] 或使用钙成像技术 \[28\] 预测的 HFS 的反应。

通过电刺激区分 RGC 的开启和关闭是改善人工视觉的第一步。直到最近，视网膜刺激还无法提供开和关 RGC 的差异激活。这种共激活是非常不自然的，会向高级视觉中心提供相互矛盾的信息，并可能降低视网膜植入物的功效。本章以之前的体外 \[5,8,23,29\] 和计算机模拟 \[6,7,26,30\] 研究为基础，证明可以实现个体和群体 RGC 类型的优先或差异激活。在这里，我们进一步证明了这种效果在广泛的 HFS 参数范围内是可能的。特别地，ON RGC可以以相对较高的刺激幅度和频率为目标，而OFF RGC可以以所有测试频率上的较低刺激幅度为目标。RGC 差异激活的精确机制仍然很大程度上未知。仍需要进一步的建模和体外研究，以更好地了解影响视网膜神经元对双相 HFS 反应的因素。特别是，应致力于评估 RGC 固有特性的贡献，包括细胞特异性离子通道分布在形成 RGC 尖峰分布中的作用。据我们所知，尚无研究确定 RGC 类型之间不同离子通道亚型的分布。脊髓感觉神经元的实验研究表明，不同的钠通道亚型可能对高刺激频率有不同的反应\[31\]。因此，RGC 中也可能存在类似的频率依赖性。基于可变离子通道标识符的进一步实验\[32,33,34\]将帮助我们更好地理解每种 RGC 类型独特的刺激依赖性的原因。

这里描述的基于 HFS 的刺激策略可能有助于密切模仿 RGC 视觉模式的自然编码。具体来说，随着刺激电流的增加，ON 神经节细胞显示出尖峰计数（尖峰/200 ms）增加，而 OFF RGC 反应则受到刺激增加的抑制。此外，我们的结果表明，ON RGC 的差异激活可能在 5-10 kHz 的刺激频率内最大化，如图 2 所示。然而，应该注意的是，较高的频率会降低刺激效果 \[29, 35\]。因此，电流幅度和 HFS 频率之间的平衡对于实际的刺激策略可能是必要的。

总之，建模方法可以预测最佳刺激参数空间可能在哪里，而无需详细的实验研究，从而提供对可能进一步促进视网膜假体开发的刺激策略的见解。

== 参考文献

#reflist((
  [Rizzo, J. F., Wyatt, J., Loewenstein, J., Kelly, S., & Shire, D. (2003). Perceptual efficacy of electrical stimulation of human retina with a microelectrode array during short-term surgical trials. Investigative Ophthalmology & Visual Science, 44, 5362–5369.],
  [Zrenner, E., Bartz-Schmidt, K. U., Benav, H., Besch, D., Bruckmann, A., Gabel, V. P., et al. (2011). Subretinal electronic chips allow blind patients to read letters and combine them to words. Proceedings of the Royal Society B: Biological Sciences, 278, 1489–1497.],
  [Humayun, M. S., Weiland, J. D., Fujii, G. Y., Greenberg, R., Williamson, R., Little, J., et al. (2003). Visual perception in a blind subject with a chronic microelectronic retinal prosthesis. Vision Research, 43, 2573–2581.],
  [Sinclair, N. C., Shivdasani, M. N., Perera, T., Gillespie, L. N., McDermott, H. J., Ayton, L. N., et al. (2016). The appearance of phosphenes elicited using a suprachoroidal retinal prosthesis. Investigative Ophthalmology & Visual Science, 57, 4948–4961.],
  [Twyford, P., Cai, C., & Fried, S. (2014). Differential responses to high-frequency electrical stimulation in ON and OFF retinal ganglion cells. Journal of Neural Engineering, 11, 025001.],
  [Kameneva, T., Maturana, M. I., Hadjinicolaou, A. E., Cloherty, S. L., Ibbotson, M. R., Grayden, D. B., et al. (2016). Retinal ganglion cells: Mechanisms underlying depolarization block and differential responses to high frequency electrical stimulation of ON and OFF cells. Journal of Neural Engineering, 13, 016017.],
  [Guo, T., Lovell, N. H., Tsai, D., Twyford, P., Fried, S., Morley, J. W., et al. (2014). Selective activation of ON and OFF retinal ganglion cells to high-frequency electrical stimulation: A modeling study. In: Presented at the 36th annual international conference of the IEEE engineering in medicine and biology society, Chicago, US.],
  [Cai, C., Twyford, P., & Fried, S. (2013). The response of retinal neurons to high-frequency stimulation. Journal of Neural Engineering, 10, 036009.],
  [Vetter, P., Roth, A., & Hausser, M. (2001). Propagation of action potentials in dendrites depends on dendritic morphology. Journal of Neurophysiology, 85, 926–937.],
  [Spruston, N. (2008). Pyramidal neurons: Dendritic structure and synaptic integration. Nature Reviews. Neuroscience, 9, 206–221.],
  [Hines, M. L., & Carnevale, N. T. (1997). The NEURON simulation environment. Neural Computation, 9, 1179–1209.],
  [Guo, T., Tsai, D., Morley, J. W., Suaning, G. J., Kameneva, T., Lovell, N. H., et al. (2016). Electrical activity of ON and OFF retinal ganglion cells: A modelling study. Journal of Neural Engineering, 13, 025005.],
  [Bai, S. W., Guo, T. R., Tsai, D., Morley, J. W., Suaning, G. J., Lovell, N. H., et al. (2015). Influence of retinal ganglion cell morphology on neuronal response properties – A simulation study. In: Presented at the 2015 7th international IEEE/EMBS conference on neural engineering, Paris, France.],
  [Guo, T., Tsai, D., Yang, C. Y., Al Abed, A., Twyford, P., Fried, S. I., et al. (2019). Mediating retinal ganglion cell spike rates using high-frequency electrical stimulation. Frontiers in Neuroscience, 13, 413.],
  [Cuntz, H., Forstner, F., Borst, A., & Hausser, M. (2010). One rule to grow them all: A general theory of neuronal branching and its practical application. PLOS Computational Biology, 6, e1000877.],
  [Prim, R. C. (1957). Shortest connection networks and some generalizations. At&T Technical Journal, 36, 1389–1401.],
  [Ratliff, C. P., Borghuis, B. G., Kao, Y. H., Sterling, P., & Balasubramanian, V. (2010). Retina is structured to process an excess of darkness in natural scenes. Proceedings of the National Academy of Sciences of the United States of America, 107, 17368–17373.],
  [Fohlmeister, J. F., & Miller, R. F. (1997). Impulse encoding mechanisms of ganglion cells in the tiger salamander retina. Journal of Neurophysiology, 78, 1935–1947.],
  [Henderson, D., & Miller, R. F. (2003). Evidence for low-voltage-activated (LVA) calcium currents in the dendrites of tiger salamander retinal ganglion cells. Visual Neuroscience, 20, 141–152.],
  [Margolis, D. J., Gartland, A. J., Euler, T., & Detwiler, P. B. (2010). Dendritic calcium signaling in ON and OFF mouse retinal ganglion cells. The Journal of Neuroscience, 30, 7127–7138.],
  [Tabata, T., & Ishida, A. T. (1996). Transient and sustained depolarization of retinal ganglion cells by Ih. Journal of Neurophysiology, 75, 1932–1943.],
  [Wang, X. J., Rinzel, J., & Rogawski, M. A. (1991). A model of the T-type calcium current and the low-threshold spike in thalamic neurons. Journal of Neurophysiology, 66, 839–850.],
  [Guo, T., Yang, C. Y., Tsai, D., Muralidharan, M., Suaning, G. J., Morley, J. W., et al. (2018). Closed-loop efficient searching of optimal electrical stimulation parameters for preferential excitation of retinal ganglion cells. Frontiers in Neuroscience, 12, 168.],
  [Tsai, D., Chen, S., Protti, D. A., Morley, J. W., Suaning, G. J., & Lovell, N. H. (2012). Responses of retinal ganglion cells to extracellular electrical stimulation, from single cell to population: Model-based analysis. PLoS One, 7, e53357.],
  [Mueller, J. K., & Grill, W. M. (2013). Model-based analysis of multiple electrode array stimulation for epiretinal visual prostheses. Journal of Neural Engineering, 10, 036002.],
  [Guo, T., Lovell, N. H., Tsai, D., Twyford, P., Fried, S., Morley, J. W., et al. (2015). Optimizing retinal ganglion cell responses to high-frequency electrical stimulation strategies for preferential neuronal excitation. In: Presented at the 2015 7th international IEEE/EMBS conference on neural engineering, Paris, France.],
  [Tsai, D., Sawyer, D., Bradd, A., Yuste, R., & Shepard, K. L. (2017). A very large-scale microelectrode array for cellular-resolution electrophysiology. Nature Communications, 8, 1802.],
  [Weitz, A. C., Nanduri, D., Behrend, M. R., Gonzalez-Calle, A., Greenberg, R. J., Humayun, M. S., et al. (2015). Improving the spatial resolution of epiretinal implants by increasing stimulus pulse duration. Science Translational Medicine, 7, 318–203.],
  [Cai, C. S., Ren, Q. S., Desai, N. J., Rizzo, J. F., & Fried, S. I. (2011). Response variability to high rates of electric stimulation in retinal ganglion cells. Journal of Neurophysiology, 106, 153–162.],
  [Guo, T., Barriga-Rivera, A., Suaning, G. J., Tsai, D., Dokos, S., Morley, J. W., et al. (2017). Mimicking natural neural encoding through retinal electrostimulation. In: Presented at the 2017 8th international international IEEE/EMBS conference on neural engineering, Shanghai, China.],
  [Rush, A. M., Dib-Hajj, S. D., & Waxman, S. G. (2005). Electrophysiological properties of two axonal sodium channels, Na(v)1.2 and Nav1.6, expressed in mouse spinal sensory neurones. Journal of Physiology-London, 564, 803–815.],
  [Van Wart, A., Trimmer, J. S., & Matthews, G. (2007). Polarized distribution of ion channels within microdomains of the axon initial segment. The Journal of Comparative Neurology, 500, 339–352.],
  [Fjell, J., Dib-Hajj, S., Fried, K., Black, J., & Waxman, S. (1997). Differential expression of sodium channel genes in retinal ganglion cells. Brain Research. Molecular Brain Research, 50, 197–204.],
  [Boiko, T., Van Wart, A., Caldwell, J. H., Levinson, S. R., Trimmer, J. S., & Matthews, G. (2003). Functional specialization of the axon initial segment by isoform-specific sodium channel targeting. Journal of Neuroscience, 23, 2306–2313.],
  [Hadjinicolaou, A. E., Savage, C. O., Apollo, N. V., Garrett, D. J., Cloherty, S. L., Ibbotson, M. R., et al. (2015). Optimizing the electrical stimulation of retinal ganglion cells. IEEE Transactions on Neural Systems and Rehabilitation Engineering, 23, 169–178.]))
