#import "../template.typ": *

= 第 7 章　tCS/tES 多电极配置的个体化：方法与优势

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[R. Salvador、M. C. Biagi、O. Puonti、M. Splittgerber、V. Moliadze、M. Siniatchkin、A. Thielscher、G. Ruffini]]

== 1　引言

经颅电流刺激 (tCS)，包括经颅直流电刺激 (tDCS)、经颅交流电刺激 (tACS) 和经颅随机噪声刺激 (tRNS)，是一系列无创神经调节技术，通过放置在头皮上的电极长时间（20-40 分钟）施加微弱（1-4 mA）电流 \[1, 2\]。刺激的并发影响范围从皮质兴奋性的变化\[3\]到持续内源性振荡的调节\[4\]。假设基于赫布的机制会导致大脑中持久的可塑性变化\[5\]，从而导致人们对一系列神经系统疾病的假定治疗应用越来越感兴趣\[6\]。限制 tCS 实用性的因素之一是广泛报道的受试者对刺激反应的差异性 \[7\]。有几个因素可以解释变异性，但在这里我们将重点关注 tCS 对神经元影响的物理因素：组织中感应的电场 (E 场)。

=== 1.1　tCS 的生物物理方面

头部电流的分布可以通过 tCS 感应的电场（E 场）矢量进行数学描述。根据后者相对于神经元过程的方向，锥体神经元的膜被极化（每 1 V/m 电场值大约 0.2 mV，\[8\]），这导致观察到刺激的并发效应。一种常见的假设机制是锥体细胞体的极化，这是由于垂直于皮质表面的电场分量 (E #sub[n]) 引起的，\[9\]。然而，其他相互作用机制也是可能的，例如轴突末端的极化\[10\]。

电场分布取决于头部几何形状（头部组织的厚度和形状）、组织的电特性（电导率，σ）、电极的位置和几何形状以及通过电极施加的电流等因素\[11\]。由于电场的体内测量仍然存在许多技术挑战 \[12, 13\] 并且不容易进行，因此通常采用基于结构数据（通常是头部 MRI）的计算头部模型来估计它 \[14, 15\]。

计算头模型的最初用途仅限于对实验协议中通常应用的电极组合的电场分布进行后验分析 \[15, 16\]。近年来，已经描述了几种利用这些头部模型的算法，其目的是优化一些剂量参数（刺激电极的位置和电流）以针对特定的大脑区域和/或皮质网络\[9,17,18,19,20\]。

这种从“单一模型适合所有人”电极组合到利用特定受试者头部模型和剂量优化算法的个性化电极组合的范式转变有可能减少 tCS 结果的受试者间变异性，并允许更有效和安全的方案。然而，有几个参数会影响这些建模和优化流程的结果。在这项工作中，我们将研究目标规范、组织电导率和神经调节效应阈值的不确定性如何影响优化结果。我们还将讨论这些管道的一些潜在好处，特别是在减少优化结果的受试者间变异性方面。

== 2　方法

=== 2.1　受试者

我们纳入了 7 名 10-17 岁健康儿童和青少年（三名男性）（M 14；SD 2）。该研究得到了德国基尔大学医学院伦理委员会的批准。#super[脚注 1] 所有参与者及其父母均已了解有关该研究的信息，并根据《关于涉及人类受试者的生物医学研究的赫尔辛基宣言》获得了书面知情同意书。该研究是 STIPED 项目的一部分。#super[脚注2]

=== 2.2　头部模型生成

每个受试者在 3 T Philips Achieva 扫描仪上接受结构头部扫描，在此期间采集以下序列：T1 加权扫描（1 mm #super[3]，TR = 2530 ms，TE = 3.5 ms，TI = 1100 ms，FA = 7°，快速水激发），T2 加权扫描（1 mm #super[3]，TR = 3200 ms，TE = 300 ms，无脂肪抑制）和扩散 MRI (dMRI) 扫描（2 mm #super[3]，TR = 6300 ms，TE = 51 ms，67 个方向，b = 1000）。

组织分割是使用内部实现结合新分割方法中的脑外组织分割来进行的，该方法将包含在开源模拟工具箱 SimNIBS 的未来版本中，#super[脚注 3] 与 FreeSurfer 的脑组织分割和皮质灰质 (GM) 表面重建\[21\]。然后生成有限元头部模型（见图 1），包括头皮、颅骨、脑脊液 (CSF)、灰质和白质 (WM) 的表示。头部模型还包含放置在 10-10 EEG 系统的 61 个位置的 Pistim 电极（半径 1 厘米，圆柱形 Ag/AgCl 电极#super[脚注 4]）的表示。对于电极，头部模型中仅呈现金属连接器下方的导电凝胶。除非另有说明，否则头皮、颅骨和脑脊液被建模为各向同性，电导率分别为 0.33 S/m、0.008 S/m 和 1.79 S/m，这些值是 tCS 中使用的 DC 低频值的适当值 \[15\]。GM 和 WM 被建模为各向异性（体积归一化，\[22\]，各向同性电导率值用于扩散张量缩放 0.40 S/m–0.15 S/m，对于 GM – WM，\[15\]）。在 COMSOL #super[脚注 5] 中使用二阶四面体网格单元进行电场计算来求解拉普拉斯方程 \[11\]。

#figimg("1", [为本研究中的一名受试者生成的有限元头部模型。该模型包括头皮（黄色）、颅骨（灰色）、脑脊液（蓝色）、GM（灰色）和 WM（白色）以及电极下方的凝胶（绿色）。气腔被表示为网格中的空腔，从而有效地将空气建模为绝缘体], "figures/ch07_fig1.jpg", width: 62%)

=== 2.3　电极组合优化算法

本研究中使用的优化算法基于 Stimweaver 算法 \[9\]。我们假设皮质 (GM-CSF) 表面 E #sub[n] 电场的法向分量是刺激急性效应的原因。正/负 E #sub[n] 值，对应于进入/离开皮质表面的 E 场，导致锥体细胞体的兴奋性增加/减少。该算法的输入包括目标 E #sub[n] -maps，以及有关皮质表面每个节点中的目标 E #sub[n] -field (E #sub[n] #super[Target]) 的信息；权重图，包含有关优化中分配给每个节点的优先级（权重，w）的信息；电极组合的电流约束（最大电流，绝对值，每通道 I #sub[maxchannel] = max #sub[i] {| I #sub[i] | } 和最大总注入电流 $I_(italic(max) med t o t a l) = 1 / 2 sum_(i = 1)^(N_(C h a n n e l s)) divides I_i divides$）；以及电极组合中电极的最大数量。优化中的目标函数是相对于无干预的误差（ERNI，单位为mV #super[2] /mm #super[2]）：

#eqn($ E R N I = sum_(i = 1)^N frac((w_i sum_(j = 1)^(N_(c h a n n e l s) - 1) E_(n  \,  i)^(j - C z) I_j - w_i E_(n  \,  i)^(T a r g e t) med)^2 - (w_i E_(n  \,  i)^(T a r g e t) med)^2, sum_(j = 1)^N w_j^2) $)

其中 N 是网格节点的数量，N #sub[channels] 是可用于优化的电极数量，$E_(n \, i)^(j - C z)$ 是列向量（前导场向量），其电场的法向分量由双极电极组合引起，其中 j 作为阳极 (+1 mA)，Cz 作为阴极 (−1 mA)，I #sub[j] 是正在评估的电极组合中电极 j 的电流（以 mA 为单位）。术语 $sum_(j = 1)^(N_(C h a n n e l s) - 1) E_(n \, i)^(j - C z) I_j$ 产生正在评估的电极组合中电场的法向分量（对于每个节点 i），如下线性原理 \[9\] 所示。引导字段项 $E_(n \, i)^(j - C z)$ 是使用上一节中详细介绍的方法在特定受试者的基础上计算的。在不限制有效电极数量的情况下，通过使用 SciPy 库以 Python 编写的内部脚本执行优化。#super[脚注6]为了限制最终电极组合的电极数量，按照\[9\]中描述的方法实施遗传算法（GA）。

=== 2.4　进行的研究

在这项工作中，我们进行了多项研究，以阐明多个输入和参数对优化算法结果的影响。第一项研究（研究 a）旨在确定目标大小对优化结果的影响。这与 tCS 效应背后的刺激感知机制有关，一些研究侧重于高度局部化的目标，例如从 EEG 源定位信息获得的目标 \[17, 20\]，而其他研究则侧重于更广泛的皮层区域，其信息从细胞结构信息 \[23\] 或功能成像数据 \[24\] 中提取。优化算法可以解决这两种情况，但目前尚不清楚电流约束如何影响随着目标区域大小的增加而实现所需目标 E#sub[n] 场的能力。

影响电场分布以及优化结果的另一个重要参数是头部组织的电导率。体内测量这些值仍然存在一些局限性，并且文献中可用的数据具有很大的可变性，代表了不同的测量方法和组织样本的来源\[25\]。此外，一些报告表明该值可能会根据受试者的年龄而变化，至少对于颅骨而言是这样的\[26\]。在研究 b 中，我们通过评估颅骨组织的不同电导率值对优化结果的影响部分解决了这个问题。

在研究 c 中，我们研究了优化算法对实验设计的一些潜在好处，即 E #sub[n] 场分布的可变性较小。

有关每项研究如何进行的更多详细信息将在下一节中介绍。在提出表面平均 E #sub[n] 值的研究中，它们是用以下表达式计算的：

#eqn($ < E : n > = frac(integral_(A r e a P a t c h) E_n d A, A_(P a t c h)) = frac(sum_(i = 1)^(N_(P a t c h)) E_(n  \,  i) A_i, sum_(i = 1)^(N_(P a t c h)) A_i) $)

其中 A #sub[i] 是与网格的每个节点关联的面积（连接到该节点的所有三角形面积之和除以 3），N #sub[patch] 是计算平均值的表面补丁中的节点数。

== 3　结果

=== 3.1　研究 A：目标尺寸的影响

在本研究中，我们研究了目标大小和电流约束如何影响在给定电流约束的情况下在目标上可实现的实际 \< E #sub[n] \>。目标位于左侧中央前回，其大小从 9 mm #super[2]（回冠上的一个小点）到 \~275 mm #super[2]（大约整个左额叶）不等。首先在模板大脑模型 (Colin27 #super[脚注 7]) 的皮质表面上识别出不同的区域，从最小的区域开始，逐渐扩大到所考虑的最大尺寸。然后将每个区域分别重新映射到本研究参与者之一的皮质表面，并创建单个目标图：将目标区域分配给激励，具有两个 E #sub[n] #super[Target] 值（0.25 V/m 和 0.50 V/m），最大权重 w #sub[stim] = 10；皮层的其余部分没有分配刺激（E #sub[n] #super[Target] = 0 V/m），每个区域的权重 w #sub[no-stim] 不同，这样两种条件对 ERNI 计算具有相同的相对重要性：（w #sub[no-stim] /w #sub[stim]）#super[2] = Area #sub[stim] /Area #sub[no-stim]。

图 2 显示了目标上的 \< E #sub[n] \> 作为目标大小的函数。E #sub[n] 分布是由具有不受限制的电极数量的优化电极组合得出的，是针对 E #sub[n] #super[Target]、每个电极的最大电流和总注入电流（I #sub[单通道最大]、I #sub[最大总]）的不同组合获得的，包括超过 4.0 mA 的通常安全限值的值。

#figimg("2", [目标上电场的平均法向分量（GM 表面上的红色区域），作为目标面积的函数（以对数刻度表示），对于目标法向电场的不同值（E #sub[n] #super[Target] = 0.25 V/m 虚线，E #sub[n] #super[Target] = 0.50 V/m 连续线）以及单个和总电流约束的组合（黄色，I #sub[max 总计] = 2 mA；粉色和红色，I #sub[总最大] = 2 mA；灰色和黑色，I #sub[总最大] = 4 mA；绿色，I #sub[总最大] = 8 mA)。图片还显示了头皮上电极的可用位置], "figures/ch07_fig2.jpg", width: 84%)

对于所有电流约束和 E #sub[n] #super[Target] 值，我们观察到 \< E #sub[n] \> 随目标大小整体呈对数减小。对于较高的 E #sub[n] #super[Target]，这种下降更快，并且它遵循非单调趋势，该趋势可以与目标区域的皮质曲率以及目标区域和电极之间的距离相关。事实上，显着下降为 108 mm #super[2] w.r.t.之前的大小可能是由于 ROI 现在足够大，可以包含沟的两个面，这些面具有指向相反方向的表面法向（因此法向电场）：一旦在整个 ROI 上进行平均，就会导致 \< E #sub[n] \> 的减小。随着下一次面积的增加，ROI延伸出沟，越过两个相邻的回旋，并接近两个最近的电极中心的法向投影，这反映在\<E#sub[n]\>的缓慢增加上，在656mm#super[2]处达到局部峰值。面积进一步增加，在图的后半部分，重复此模式，最终由目标区域的回转和距覆盖电极的距离的复合效应产生。

关于电流约束，在图 3 中，我们分别考察 I #sub[max 总和] (3a) 和 I #sub[max 通道] (3b) 的影响。图 3a 中的蓝色阴影区域表示每个目标中可实现的最大值 \< E #sub[n] \>，对于 E #sub[n] #super[Target]，相对于 E #sub[n] #super[Target] 进行归一化。该最大值 \< E #sub[n] \> 是通过具有不受限制的最大个体和总注入电流的电极组合优化获得的，并且对于 E #sub[n] #super[Target] 的两个值是相同的。正如我们所观察到的，它也随着目标面积呈对数衰减，从最小目标的 95% E #sub[n] #super[Target] 到最大目标的 15% E #sub[n] #super[Target]。在这种情况下，衰减完全归因于头部解剖结构和电极位置的影响。该图还显示了在不同电流约束下获得的 \< E #sub[n] \>，针对 E #sub[n] #super[Target] 相对于可实现的最大值 \< E #sub[n] \> 进行了归一化。

#figimg("3", [对于不同的目标 E #sub[n] 场，总注入 (a) 和单独 (b) 电流约束对不同大小的目标区域 \< E #sub[n] \> 的影响。(a) 条形图显示相对 \< E #sub[n] \> w.r.t. \< E #sub[n] \> 使用无约束电流、每个目标区域和 E #sub[n] #super[Target] 计算；该区域显示相对无约束 \< E #sub[n] \> w.r.t. E #sub[n] #super[Target]（E #sub[n] #super[Target] 的值相同）。(b) 阴影区域表示在 1 mA 内使用 I #sub[max 通道] 和 I #sub[总最大] 获得的 \< E #sub[n] \>，其中 E #sub[n] #super[Target] = 0.50 V/m 且 I #sub[总最大] = 4 mA（实心灰色），E #sub[n] #super[Target] = 0.50 V/m 且 I #sub[总最大] = 2 mA（实心）红色），E #sub[n] #super[目标] = 0.25 V/m 和 I #sub[总最大] = 4 mA（灰色虚线），E #sub[n] #super[目标] = 0.25 V/m 和 I #sub[总最大] = 4 mA（红色虚线）。这些线代表 I #sub[单通道最大] = I #sub[总最大] /2 的解决方案，其中 E #sub[n] #super[目标] = 0.50 V/m（实线）和 E #sub[n] #super[目标] = 0.25 V/m（虚线）], "figures/ch07_fig3.jpg", width: 84%)

我们观察到，对于 E #sub[n] #super[Target] = 0.50 V/m，仅当 I #sub[max Total] = 8.0 mA 时，才可能在所有区域中诱导 \< E #sub[n] \> 至少超过可实现的最大值 \< E #sub[n] \> 80%。另一方面，在任何目标（包括最小的目标）中，1.0 mA 的总注入电流 I #sub[max Total] 甚至都没有达到可实现的最大电流 \< E #sub[n] \> 的一半。此外，我们观察到，由于 I #sub[max Total] 和 E #sub[n] #super[Target] 的线性关系，对于 E #sub[n] #super[Target] = 0.25 V/m 的不太严格条件，可以使用总电流的一半在每个目标区域上实现完全相同的相对\< E #sub[n] \>。因此，在这种情况下，I #sub[max Total] = 4.0 mA 足以达到可实现的最大值 \< E #sub[n] \> 的至少 80%。在图 3b 中，我们重点关注研究 b 和 c 中考虑的电流约束。该图表明 I #sub[单通道最大] 仅将 \< E #sub[n] \> 调制到给定的目标尺寸（对于要求较低的条件，该尺寸较小：E #sub[n] #super[Target] = 0.25 V/m）。在这个阈值区域之后，唯一影响\<E#sub[n]\>的因素变成I#sub[maxtotal]。

=== 3.2　研究 B：组织电导率值

在本研究中，我们评估了颅骨电导率 (σ #sub[skull]) 值如何影响优化结果。我们尝试了三种不同的电导率值：0.008 S/m（我们的标准电导率值，对应于头皮与颅骨电导率的比率为 41）、0.011 S/m（头皮与颅骨电导率的比率为 30）和 0.041 S/m（比率为 8）。这些值涵盖了文献\[26\]中报道的各种值。对于本研究中的一个受试者，我们计算了前导场矩阵并针对一个共同目标进行了优化：由 Brodmann 区域 46 识别的左背外侧前额叶皮层 (IDLPFC) \[27\]。该区域的皮质表面节点设置为目标 E #sub[n] 值 0.25 V/m 或 0.50 V/m，权重为 10。其余节点设置为目标 E #sub[n] 值 0 V/m，权重为 2。电流约束设置为 (I #sub[max Channel], I #sub[max Total]) = (2.0, 4.0) mA 和 (I #sub[max通道]，I #sub[总最大]) = (1.0, 2.0) mA。

图 4a 将 lDLPFC 上的 \<E #sub[n] \> 显示为不同电流和目标 E #sub[n] 约束下 σ #sub[skull] 的函数。对于每组约束，平均 E #sub[n] 值均随 σ #sub[skull] 非线性增加，但不太严格的约束除外：目标 E #sub[n] 为 0.25 V/m，其中 (I #sub[单通道最大], I #sub[总最大]) = (2.0, 4.0) mA。图 4b 显示了每个电极组合中总注入电流 (I #sub[total]) 随 σ #sub[skull] 的变化。I #sub[total] 趋于随着 σ #sub[skull] 的增加而非线性减小，但最严格的约束除外：目标 E #sub[n] 为 0.50 V/m，且 (I #sub[max Channel], I #sub[max Total]) = (1.0, 2.0) mA。在这种情况下，I #sub[total] 在允许的最高值 (2.0 mA) 上几乎保持恒定。

#figimg("4", [IDLPFC (a) 中的 E #sub[n] 平均值（以 V/m 为单位）和优化电极组合的总注入电流（I #sub[总最大] 以 mA 为单位，b）作为颅骨电导率的函数（以 S/m 为单位）。针对四种不同的约束条件获得了优化], "figures/ch07_fig4.jpg", width: 84%)

图 5 提供了本研究中执行的所有优化的 E #sub[n] 在皮质表面的分布。对于所有优化和最高 σ #sub[skull]，优化电极组合中电极的位置在不同的约束集上非常相似，只有电流值不同。对于较低的 σ #sub[skull] 值，特别是在更严格的优化约束下，电极组合在电极位置上也有所不同，通常在阳极和阴极之间采用更大的间距。

#figimg("5", [由不同电极组合引起的皮质表面电场法向分量的分布，经过优化以增加 lDLPFC 的兴奋性（显示为 a 中的插图）作为颅骨电导率的函数。每个优化中的电流约束（I #sub[单通道最大]、I #sub[总最大]）以及目标 E #sub[n] 字段 (E #sub[n] #super[Target]) 显示在每组图像（a、b、c 和 d）旁边。每组图像中颅骨电导率的顺序是相同的（参见a）。电极组合仅限于八个频道。色标对于所有图都是通用的], "figures/ch07_fig5.jpg", width: 84%)

我们还评估了当在具有与用于导出电极组合的模型不同的 σ #sub[skull] 的模型中评估优化电极组合时，平均 E #sub[n] 值会发生的变化（σ #sub[skull] #super[Eval] ≠ σ #sub[skull] #super[Optim]）。这导致平均 E #sub[n] 值的变化范围为 σ #sub[skull] #super[Eval] = σ #sub[skull] #super[Optim] 时获得的值的 -45% 到 137%。当 σ #sub[skull] #super[Eval] \< σ #sub[skull] #super[Optim] 时，平均 E #sub[n] 值减小，否则增加。

=== 3.3　研究 C：受试者间变异性

在研究 c 中，我们研究了电极组合优化在电场分布的受试者间变异性方面带来的优势。为此，我们对本研究中的六个受试者进行了特定于受试者的优化。对于每个受试者，优化参数与研究 b 中采用的参数相同。然后，每个优化不仅在其所衍生的受试者头部模型上进行评估，而且还在所有剩余的头部模型上进行评估。对于每次评估，我们计算了 lDLPFC 的平均 \<E #sub[n] \> 值。为了检验不同分布的同方差性，我们使用了 Levene 检验。为了比较不同组的平均值，我们使用了韦尔奇 t 检验。

如图 6 所示，与非个性化电极组合相比，使用个性化电极组合时，受试者间 \<E #sub[n] \> 的方差显着较低（Levene 测试，p 值 \<0.05），除了最严格的优化（具有最高 E #sub[n] #super[Target] 的最低电流约束，Levene 测试 p 值 = 0.73）。如图所示，当目标 E #sub[n] 保持恒定时，对于跨受试者的 \<E #sub[n] \> 值的组平均值（韦尔奇的 t 检验 p 值\>0.651），个性化和非个性化电极组合之间没有发现统计显着差异。无论电流约束如何（韦尔奇的 t 检验 p 值\<7.6 × 10 #super[−4]），增加目标 E #sub[n] 都会导致统计上显着更高的 \<E #sub[n] \>。

#figimg("6", [电流约束和目标 E #sub[n] 值对在 IDLPFC 上计算的 \<E #sub[n] \> 的影响，用于个性化（蓝色）和非个性化（粉色）优化电极组合。上图 (a) 显示 (I #sub[单通道最大], I #sub[总最大]) = (1.0, 2.0) mA 电流约束的结果，而下图 (b) 显示 (I #sub[单通道最大], I #sub[总最大]) = (2.0, 4.0) mA 约束的结果。进行韦尔奇 t 检验以比较不同组的平均值。进行 Levene 检验是为了检验具有相同约束的组之间的同方差性], "figures/ch07_fig6.jpg", width: 84%)

== 4　讨论

=== 4.1　目标尺寸、皮质几何形状和优化约束的相互作用

在分析目标尺寸和优化约束的影响时，我们发现随着目标面积的增加，\< E #sub[n] \> 预计会减少。如前所述，减少的非单调性质可归因于不同参数的相互作用：皮质几何形状、可用于优化的电极位置和优化参数（电流约束和目标 E#sub[n] 场）。对于不包含多个脑沟和/或脑回的小目标，只要设置足够的（总注入）电流作为限制，甚至可以实现最高的平均 \< E #sub[n] \> 值 (0.5 V/m)。将电流限制为大多数研究中使用的安全值 \[28\]，(I #sub[单通道最大], I #sub[总最大]) = (2.0, 4.0 mA)，甚至无法实现 0.25 V/m 的 \< E #sub[n] \> 值。这当然取决于目标位置和电极阵列。例如，在一些可用电极位置下的脑沟底部，由于 CSF 层的漏斗效应而产生了局部最大值 \[15\]。在这些区域中，在相同的电流约束下，可能可以实现更高的 \< E #sub[n] \> 值。对于这些小目标，我们还发现 I #sub[单通道最大] 的约束会限制可实现的 \< E #sub[n] \>，当 I #sub[单通道最大] 设置为与 I #sub[总最大] 相同的值时，可能会出现更高的值。对于较大的目标，可实现的最大 \< E #sub[n] \> 会降低，首先是由于皮质表面和电极分布的折叠性质（如 \< E #sub[n] \> 的快速衰减所示，即使在无约束电流的情况下），然后是电流限制。特别是，I #sub[max Total] 是 \< E #sub[n] \> 的主要限制因素，而对 I #sub[max channel] 的限制并不那么重要。这是预期的，因为较大的目标需要将电流分布在更多电极上以覆盖整个区域并实现相同的 E #sub[n]。

尽管本研究中没有测试可用于优化的更密集电极阵列的效果，但它们可能对较小的目标更有利（另见\[19\]），允许在相同的电流约束下实现更高的\<E#sub[n]\>。

=== 4.2　颅骨电导率的影响

颅骨和其他组织的电导率对 tCS 中电场分布的影响是一个公认的事实 \[29, 30\]。如果优化算法有足够的电流可用，所有模型都达到类似的目标值。对于更严格的约束（较低的电流和/或较高的目标 E #sub[n] -场），可能无法在模型之间保持类似的 \< E #sub[n] \>（这再次取决于目标大小）。对于后面的优化，我们发现所选的电极组合采用更高的电流和阳极和阴极之间更大的间距来增加\< E #sub[n] \>。

然而，在更现实的场景中，受试者的颅骨电导率与模型中使用的颅骨电导率之间的差异是主要问题。正如我们的结果所表明的，这可能会导致计划的和有效的 \<E #sub[n] \> 之间存在很大的差异。这些结果强调需要评估受试者特定的组织电导率值并将其与受试者特定的计算头模型一起使用。

=== 4.3　电极组合优化和受试者间变异性

与之前发表的研究一致\[16\]，我们发现在计算非个性化电极组合在六个头部模型中引起的 \<E #sub[n] \> 时存在很大的变异性（平均标准差是所有情况下平均值的 21%）。除了更严格的优化（图 6 右上框）之外，在所有情况下，采用个性化电极组合都显着减少了变异（平均值的 8% 标准差）。在这种情况下（(I #sub[单通道最大], I #sub[总最大]) = (1.0, 2.0) mA 且 E #sub[n] #super[目标] 为 0.50 V/m），电极组合的个性化不会减少可变性或导致目标处平均 \<E #sub[n] \> 的增加。我们将此解释为基本上表明所提出的优化问题很难实现，因此即使进行个性化，结果也会不同。将目标 E #sub[n] #super[Target] 增加到 0.50 V/m 确实会导致两个电流约束的 \<E #sub[n] \> 显着增加。最终，这可能比降低结果的变异性更重要。在分析研究结果时，受试者之间 \<E #sub[n] \> 的异质性始终可以用作回归量（参见\[31\]）。

=== 4.4　研究局限性

由于所有研究都涉及计算头部模型，因此本研究存在许多与模型所采用的简化相关的局限性。最大的简化是采用颅骨组织的均匀隔室，忽略松质骨区域\[32\]。尽管这肯定会影响此处报告的 \<E #sub[n] \> 值，并影响不同电流约束的效果，但不同研究的总体定性结论不太可能受到影响。

另一个限制与我们只关注电场的法向分量进行优化这一事实有关。本研究中采用的优化方法可以轻松地与其他电场组件一起使用，但优化后的电极组合将采用与此处报告的电极位置非常不同的电极位置。同样，这不太可能影响本研究的总体结论，并且当对电场的其他组成部分感兴趣时，可以扩展其一般建议。

关于目标，我们只考虑连接的单个目标区域，尽管最近人们对涉及多个分布式目标的应用程序产生了兴趣（如来自皮质网络的目标，\[5, 24\]）。同样，刺激方案可以很容易地适应这些类型的目标（权重反映相关性的统计显着性）。关于这些类型的优化中电流约束的影响的结论可能与此处针对较大区域报告的结论相似，但需要进一步研究。

最后，我们应该提到这项研究中采用的受试者数量较少，这限制了其结果的普遍性，特别是在研究 c 中。未来的研究正在进行中，将在更大的人群中调查这些发现。

=== 4.5　对方案设计的影响

这里给出的结果清楚地证明了采用优化电极组合来确定 tCS 方案中剂量参数的优势。它们有可能通过考虑个体头部解剖结构、电气特性甚至目标位置等特殊的受试者特性来减少研究中受试者之间电场分布的变异性。当然，这些改进需要提供适当的数据，例如针对组织分割优化参数的 MRI 扫描 \[33\]、以快速可靠的方式无创确定组织电导率的协议 \[34, 35\]，以及功能和结构数据的组合以确定优化目标。关于目标大小和位置，这应该指导研究电流约束的确定，正如之前的结果清楚地说明的那样。

电极组合优化的另一个重要限制是缺乏有关 tCS 机制的信息。然而，已经发表的几项研究说明了电场与神经元的相互作用 \[10\] 以及网络放大效应，这些效应可能导致干预的最终长期效果 \[4\]。开发电极组合优化协议的下一步是结合电流传播的生物物理方面的信息和电场的电生理方面的信息——神经元相互作用和神经元-神经元通信\[5,36,37\]。

== 参考文献

#reflist((
  [Woods, A. J., Antal, A., Bikson, M., Boggio, P. S., Brunoni, A. R., Celnik, P., Cohen, L. G., Fregni, F., Herrmann, C. S., Kappenman, E. S., Knotkova, H., Liebetanz, D., Miniussi, C., Miranda, P. C., Paulus, W., Priori, A., Reato, D., Stagg, C., Wenderoth, N., & Nitsche, M. A. (2016). A technical guide to tDCS, and related non-invasive brain stimulation tools. Clinical Neurophysiology, 127, 1031–1048.],
  [Ruffini, G., Wendling, F., Merlet, I., Molaee-Ardekani, B., Mekkonen, A., Salvador, R., Soria-Frisch, A., Grau, C., Dunne, S., & Miranda, P. C. (2013). Transcranial current brain stimulation (tCS): Models and technologies. IEEE Transactions on Neural Systems and Rehabilitation Engineering, 21 (3), 333–345.],
  [Lefaucheur, J.-P., & Wendling, F. (2019). Mechanisms of action of tDCS: A brief and practical overview. Neurophysiologie Clinique, 49 (4), 269–275.],
  [Reato, D., Rahman, A., Bikson, M., & Parra, L. C. (2013, October). Effects of weak transcranial alternating current stimulation on brain activity-a review of known mechanisms from animal studies. Frontiers in Human Neuroscience, 7, 1–8.],
  [Ruffini, G., Wendling, F., Sanchez-Todo, R., & Santarnecchi, E. (2018). Targeting brain networks with multichannel transcranial current stimulation (tCS). Current Opinion in Biomedical Engineering, 8, 70–77.],
  [Lefaucheur, J. P., Antal, A., Ayache, S. S., Benninger, D. H., Brunelin, J., Cogiamanian, F., Cotelli, M., De Ridder, D., Ferrucci, R., Langguth, B., Marangolo, P., Mylius, V., Nitsche, M. A., Padberg, F., Palm, U., Poulet, E., Priori, A., Rossi, S., Schecklmann, M., Vanneste, S., Ziemann, U., Garcia-Larrea, L., & Paulus, W. (2017). Evidence-based guidelines on the therapeutic use of transcranial direct current stimulation (tDCS). Clinical Neurophysiology, 128 (1), 56–92.],
  [Polanía, R., Nitsche, M. A., & Ruff, C. C. (2018). Studying and modifying brain function with non-invasive brain stimulation. Nature Neuroscience, 21 (2), 174–187.],
  [Radman, T., Ramos, R. L., Brumberg, J. C., & Bikson, M. (2009). Role of cortical cell type and morphology in subthreshold and suprathreshold uniform electric field stimulation in vitro. Brain Stimulation, 2 (4), 215–228.],
  [Ruffini, G., Fox, M. D., Ripolles, O., Miranda, P. C., & Pascual-Leone, A. (2014, April). Optimization of multifocal transcranial current stimulation for weighted cortical pattern targeting from realistic modeling of electric fields. NeuroImage, 89, 216–225.],
  [Rahman, A., Reato, D., Arlotti, M., Gasca, F., Datta, A., Parra, L. C., & Bikson, M. (2013). Cellular effects of acute direct current stimulation: Somatic and synaptic terminal effects. Journal of Physiology (London), 591 (10), 2563–2578.],
  [Miranda, P. C., Lomarev, M., & Hallett, M. (2006). Modeling the current distribution during transcranial direct current stimulation. Clinical Neurophysiology, 117 (7), 1623–1629.],
  [Huang, Y., Lafon, B., Bikson, M., Parra, L. C., Liu, A. A., Friedman, D., Wang, X., Doyle, W. K., Devinsky, O., & Dayan, M. (2017). Measurements and models of electric fields in the in vivo human brain during transcranial electric stimulation. eLife, 6, 1–26.],
  [Opitz, A., Falchier, A., Yan, C. G., Yeagle, E. M., Linn, G. S., Megevand, P., Thielscher, A., Deborah, A. R., Milham, M. P., Mehta, A. D., & Schroeder, C. E. (2016). Spatiotemporal structure of intracranial electric fields induced by transcranial electric stimulation in humans and nonhuman primates. Scientific Reports, 6, 31236.],
  [Datta, A., Bansal, V., Diaz, J., Patel, J., Reato, D., & Bikson, M. (2009). Gyri-precise head model of transcranial direct current stimulation: Improved spatial focality using a ring electrode versus conventional rectangular pad. Brain Stimulation, 2 (4), 201–207.],
  [Miranda, P. C., Mekonnen, A., Salvador, R., & Ruffini, G. (2013, April). The electric field in the cortex during transcranial current stimulation. NeuroImage, 70, 48–58.],
  [Laakso, I., Tanaka, S., Koyama, S., De Santis, V., & Hirata, A. (2015). Inter-subject variability in electric fields of motor cortical tDCS. Brain Stimulation, 8 (5), 906–913.],
  [Dmochowski, J. P., Datta, A., Bikson, M., Su, Y. Z., & Parra, L. C. (2011). Optimized multi-electrode stimulation increases focality and intensity at target. Journal of Neural Engineering, 8, 4.],
  [Guler, S., Dannhauer, M., Erem, B., Macleod, R., Tucker, D., Turovets, S., Luu, P., Erdogmus, D., & Brooks, D. H. (2016). Optimization of focality and direction in dense electrode array transcranial direct current stimulation (tDCS). Journal of Neural Engineering, 13 (3), 1–31.],
  [Saturnino, G. B., Siebner, H. R., Thielscher, A., & Madsen, K. H. (2019). Accessibility of cortical regions to focal TES: Dependence on spatial position, safety, and practical constraints. NeuroImage, 203, 116183.],
  [Wagner, S., Burger, M., & Wolters, C. H. (2016). An optimization approach for well-targeted transcranial direct current stimulation. SIAM Journal of Applied Mathematics, 76 (6), 2154–2174.],
  [Fischl, B., Salat, D. H., Busa, E., Albert, M., Dieterich, M., Haselgrove, C., Van Der Kouwe, A., Killiany, R., Kennedy, D., Klaveness, S., Montillo, A., Makris, N., Rosen, B., & Dale, A. M. (2002). Whole brain segmentation: Automated labeling of neuroanatomical structures in the human brain. Neuron, 33, 341–355.],
  [Opitz, A., Windhoff, M., Heidemann, R. M., Turner, R., & Thielscher, A. (2011). How the brain tissue shapes the electric field induced by transcranial magnetic stimulation. NeuroImage, 58 (3), 849–859.],
  [Neri, F., Mencarelli, L., Menardi, A., Giovannelli, F., Rossi, S., Sprugnoli, G., Rossi, A., Pascual-leone, A., Salvador, R., Ruffini, G., & Santarnecchi, E. (2019). A novel tDCS sham approach based on model-driven controlled shunting. Brain Stimulation, 13 (2), 507–516.],
  [Fischer, D. B., Fried, P. J., Ruffini, G., Ripolles, O., Salvador, R., Banus, J., Ketchabaw, W. T., Santarnecchi, E., Pascual-Leone, A., & Fox, M. D. (2017). Multifocal tDCS targeting the resting state motor network increases cortical excitability beyond traditional tDCS targeting unilateral motor cortex. NeuroImage, 157, 34–44.],
  [Wagner, T., Eden, U., Rushmore, J., Russo, C. J., Dipietro, L., Fregni, F., Simon, S., Rotman, S., Pitskel, N. B., Ramos-Estebanez, C., Pascual-Leone, A., Grodzinsky, A. J., Zahn, M., & Valero-Cabre, A. (2014). Impact of brain tissue filtering on neurostimulation fields: A modeling study. NeuroImage, 85 (Pt 3), 1048–1057.],
  [Wendel, K., Väisänen, J., Seemann, G., Hyttinen, J., & Malmivuo, J. (2010). The influence of age and skull conductivity on surface and subdermal bipolar EEG leads. Computational Intelligence and Neuroscience, 2010, 1–7.],
  [Petrides, M., & Pandya, D. N. (1999). Dorsolateral prefrontal cortex: Comparative cytoarchitectonic analysis in the human and the macaque brain and corticocortical connection patterns. European Journal of Neuroscience, 11, 1–2.],
  [Bikson, M., Grossman, P., Thomas, C., Zannou, A. L., Jiang, J., Adnan, T., Mourdoukoutas, A. P., Kronberg, G., Truong, D., Boggio, P., Brunoni, A. R., Charvet, L., Fregni, F., Fritsch, B., Gillick, B., Hamilton, R. H., Hampstead, B. M., Jankord, R., Kirton, A., Knotkova, H., Liebetanz, D., Liu, A., Loo, C., Nitsche, M. A., Reis, J., Richardson, J. D., Rotenberg, A., Turkeltaub, P. E., & Woods, A. J. (2016). Safety of transcranial direct current stimulation: Evidence based update 2016. Brain Stimulation, 9, 641–661.],
  [Saturnino, G. B., Thielscher, A., Madsen, K. H., Knösche, T. R., & Weise, K. (2019). A principled approach to conductivity uncertainty analysis in electric field calculations. NeuroImage, 188, 821–834.],
  [Salvador, R., Ramirez, F., V’yacheslavovna, M., & Miranda, P. C. (2012) Effects of tissue dielectric properties on the electric field induced in tDCS: A sensitivity analysis. In: 34th Annual International Conference of the IEEE Engineering in Medicine and Biology Society (EMBC), pp. 787–790.],
  [Laakso, I., Mikkonen, M., Koyama, S., Hirata, A., & Tanaka, S. (2019). Can electric fields explain inter-individual variability in transcranial direct current stimulation of the motor cortex? Scientific Reports, 9, 626.],
  [Opitz, A., Paulus, W., Will, S., Antunes, A., & Thielscher, A. (2015). Determinants of the electric field during transcranial direct current stimulation. NeuroImage, 109, 140–150.],
  [Windhoff, M., Opitz, A., & Thielscher, A. (2013). Electric field calculations in brain stimulation based on finite elements: An optimized processing pipeline for the generation and usage of accurate individual head models. Human Brain Mapping, 34, 923–935.],
  [Aydin, U., Rampp, S., Wollbrink, A., Kugel, H., Cho, J., Knosche, T. R., Grova, C., Wellmer, J., & Wolters, C. H. (2017). Zoomed MRI guided by combined EEG/MEG source analysis: A multimodal approach for optimizing presurgical epilepsy work-up and its application in a multi-focal epilepsy patient case study. Brain Topography, 30, 417–433.],
  [Fernandez-Corazza, M., Turovets, S., Luu, P., Price, N., Muravchik, C. H., & Tucker, D. (2018). Skull modeling effects in conductivity estimates using parametric electrical impedance tomography. IEEE Transactions on Biomedical Engineering, 65, 1785–1797.],
  [Sanchez-Todo, R., Salvador, R. Santarnecchi, E., Wendling, F., Deco, G., & Ruffini, G. (2018). Personalization of hybrid brain models from neuroimaging and electrophysiology data. bioRxiv 461350 \[Preprint\].],
  [Ruffini, G., Salvador, R., Tadayon, E., Sanchez-Todo, R., Pascual-Leone, A., & Santarnecchi, E. (2019). Realistic modeling of ephaptic fields in the human brain, bioRxiv, 688101 \[Preprint\].]))
