#import "../template.typ": *

= 第 10 章　结合人脑活动的无创电磁与血流动力学测量

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Fa-Hsuan Lin、Thomas Witzel、Matti S. Hämäläinen、Aapo Nummenmaa]]

== 1　引言

目前用于大脑活动无创电磁或血流动力学测量的每种技术都提供不同的时空分辨率和生理灵敏度。人类功能性 MRI \[6, 30\] 在时间上受到相对脑血流量 (CBF)、脑血容量 (rCBV) 和代谢变化（神经元信号转导的间接标记）造成的缓慢血流动力学反应（〜秒）的限制。使用平面回波成像 \[36\] 技术，功能磁共振成像通常可以提供毫米级的空间采样，具有均匀的体积灵敏度和全脑覆盖。

脑磁图（MEG）和脑电图（EEG）反过来检测颅外磁场和头皮上的电位差，这两者都是由空间聚集和时间相干的突触后神经元电流引起的\[40\]。因此，MEG/EEG 可用于以毫秒分辨率研究神经元动力学。与通常获得断层扫描图像的功能磁共振成像不同，MEG/EEG 的空间分辨率与从颅外测量中解析颅内电流源的能力有关。为了表征负责宏观测量电压和磁场的突触后神经元电流的分布，我们必须解决电磁反问题，该问题没有唯一的解决方案 \[26, 28\]。通过辅助的数学和生理假设，我们可以对生成 MEG（和 EEG）测量的神经元电流的空间分布进行合理的估计（见图 1）。

#figimg("1", [(a) 模拟皮质表面上显示的模拟“点状”电流偶极子，是通过将解剖 MRI 分割的内颅骨缩小约 1 厘米而获得的。偶极子的方向与皮质表面相切。(b) 模拟 MEG 测量显示真实的外皮肤表面和实际测量的传感器位置。(c) 最小范数估计 (MNE) 矢量场用黑色箭头显示，MNE 幅度以色标显示。(d) MNE 点扩散函数的半高全宽 (FWHM) 给出了源定位方法的空间分辨率的估计], "figures/ch10_fig1.jpg", width: 84%)

MEG/EEG 逆问题有两种主要方法（综述，请参见 \[22\]）。最传统的假设是由少量等效电流偶极子 (ECD) 生成测量结果。这种方法的主要挑战是：i) 寻找 ECD 最佳匹配参数的优化问题是非线性的；ii) 随着偶极子数量的增加，优化变得越来越困难。处理先验未知数量的偶极子的问题也是一个不平凡的问题，因为它需要相当复杂的数值方法 \[3, 29\]。最小范数估计 (MNE) 方法通过假设源位置的离散网格（每个源位置具有三个正交偶极子方向）来规避估计电流源位置和方向的非线性。对于估计偶极子振幅，逆问题是线性的。最小二乘估计量（即 MNE）可以通过标准数值方法计算。好处是不需要先验地知道源的数量，并且可以以计算稳健的形式获得封闭形式的解决方案。这种方法的自然缺点是每个“本地源”的身份变得不太明确。在图1的情况下，MNE和单个ECD都同样很好地解释了数据，这体现了逆解的非唯一性。

原则上，可以整合功能磁共振成像和脑电图/脑磁图数据，以实现高时空脑成像（有关综述，请参见例如\[44\]）。这种数据整合的基本原理基于神经生理学证据：灵长类动物的侵入性研究表明 BOLD fMRI 信号增加与产生 MEG 反应的相同突触后神经元活动密切相关 \[34\] \[22, 40\]。在啮齿动物的体感系统中也报道了神经元和血管事件之间的紧密耦合\[12, 13\]。暂时，这些观察结果支持使用 fMRI（神经元事件的血管标记物）的计算策略，作为减少 MEG/EEG 源定位空间模糊性的生理约束。例如，MEG/EEG 源定位中的 ECD 拟合方法可以通过 fMRI 获悉 \[2,20,48\]。从 fMRI 数据导出的统计图也可以用作分布式源重建的空间先验 \[10,32,33\]。使用模拟进行的进一步研究证明了在存在 fMRI 可见源和 fMRI 不可见源的情况下，结合 fMRI 和 EEG 在不同信噪比 (SNR) 下实现更高效率的皮层电流密度估计的优势 \[5\]。MEG 具有毫秒时间分辨率，非常适合研究皮质振荡。研究表明，功能磁共振成像和脑磁图的结合还可以改善皮层振荡活动源的定位\[31\]。

在本文中，我们使用皮质约束分布式源建模框架来说明如何使用 fMRI 信息来协助 MEG/EEG 定位，以及这种方法的潜在好处和缺陷是什么。然后，我们简要讨论文献中提出的 fMRI 加权 MNE 的进一步建模工作和扩展。我们还详细阐述了设计成功的 MEG/EEG/fMRI 实验、数据分析和结果解释的实际问题。还描述了神经血管耦合、技术挑战以及进一步优化集成的机会。由于脑磁图和脑电图信号具有相似的生理起源，但它们的传感器具有不同的灵敏度配置文件，因此两者的结合理论上可以产生最佳的定位结果。然而，EEG 对体积导体模型更加敏感：导电性差的颅骨会扭曲并模糊头皮电势，而颅骨和头皮中的电流对 MEG 的影响很小 \[23\]。在下文中，所有模型和方法都可以根据 MEG 和 EEG 测量来制定，但由于前向模型不易出错，我们使用 MEG 作为主要示例。最终，我们期望开发多模态 MEG/EEG/fMRI 神经影像方法，以高灵敏度和准确性来表征人脑大规模神经网络中的时空功能连接。

== 2　方法

=== 2.1　最小范数估计

在麦克斯韦方程组 \[22\] 的准静态近似下，测量的 MEG 信号和底层电流源通过线性变换相关：

#eq("1", $ upright(bold(Y)) ( t ) = upright(bold(A X)) ( t ) + upright(bold(N)) ( t )  \,  $)

其中 Y (t) 是 m 维向量，包含 m 个传感器在时刻 t 的测量值；X(t)是一个3 n维向量，表示n个电流源的三个分量的未知幅度；A是表示从单位偶极子分量到MEG传感器的映射的增益矩阵，即前向问题的解；N(t)表示测量数据中的噪声。对于诱发反应的典型分析，测量噪声 N (t) 可以假设为具有零均值的高斯分布和与时间无关的空间协方差矩阵 C，该矩阵可以根据数据进行估计。传感器的数量约为数百个，任何覆盖皮质的实际间隔网格都需要数千个源点。因此，反演问题严重欠定，因为方程的数量 m（传感器）的数量级小于未知数 3 n（源幅度）的数量。利用目前可用的皮质表面精确重建\[8,15,16\]，可以根据个体解剖结构来限制源的位置。如果我们假设锥体细胞的顶端树突（主要垂直于皮质地幔）是 MEG 信号的主要发生器 \[40\]，我们还可以固定源的方向并将未知数从 3 n 减少到 n （见图 2）。

#figimg("2", [(a) FreeSurfer 重建的左皮质半球灰白质边界的表面模型。(b) 感觉运动皮层的特写视图，将偶极源显示为红色箭头，方向垂直于皮层表面], "figures/ch10_fig2.jpg", width: 62%)

如果我们进一步假设源幅度具有与时间无关的协方差矩阵 R 的高斯先验分布，我们就获得最大后验 (MAP) 估计或 ℓ #sub[2] 最小范数解，它与测量值线性相关 \[9\]：

#eq("2", $ upright(bold(X))^(upright("MNE")) ( t ) = upright(bold(R A))^T (upright(bold(A R A))^T + lambda^2 upright(bold(C)))^(- 1) upright(bold(Y)) ( t ) = lambda^(- 2) upright(bold(R A))^T (lambda^(- 2) upright(bold(A R A))^T + upright(bold(C)))^(- 1) upright(bold(Y)) ( t ) = upright(bold(W Y)) ( t )  \,  $)

其中λ#super[2]是正则化参数，引入该参数是为了避免矩阵求逆时的噪声放大，上标T表示矩阵转置。参数 λ #super[2] 可以根据白化数据的幅度信噪比 (SNR) 来估计：$lambda^2 = upright("tr") (tilde(upright(bold(A))) upright(bold(R)) tilde(upright(bold(A)))^T) \/ upright("tr") (upright(bold(I))_(m times m)) \/ overline(S N R)^2$。这里tr(·)表示矩阵的迹。白化前向算子是 $tilde(upright(bold(A))) = upright(bold(C))^(- 1 \/ 2) upright(bold(A))$，I #sub[m × m] 是白化（单位）噪声协方差。$overline(S N R)$ 是对数据 SNR 的估计。

方程中的解 X #super[MNE] (t) (2) 提供了在最小二乘意义上最适合 MEG 测量的电流幅度值，并具有最小（欧几里得）ℓ #sub[2] 范数的附​​加约束。可能需要进一步将所得的电流分布估计转换为统计图，该统计图考虑了由噪声引起的源估计波动的空间分布\[10\]。为此，当数据仅包含噪声时，我们需要考虑线性逆估计的方差：

#eq("3", $ w_k^2 = (upright(bold(W)) upright(bold(C W))^T)_(k k) = (tilde(upright(bold(W))) tilde(upright(bold(W)))^T)_(k k) . $)

对于固定方向源，我们现在获得 k #super[th] 偶极子和 t #super[th] 时间点的噪声归一化活动估计作为比率

#eq("4", $ X_k^(d S P M) ( t ) = frac(X_k^(upright("MNE")) ( t ), w_k) . $)

因此，dSPM 通过由反演数据（仅包含噪声）产生的 MNE 波动的标准偏差对实际 MNE 进行归一化。

为了整合来自 fMRI 的空间信息，有人建议，与显着 fMRI 活动一致的 MEG 源位置在先验源协方差矩阵 R 中被赋予更高的方差 \[10, 32\]。具体来说，源协方差矩阵假设为对角线，源位置 k 的 fMRI 权重编码为：

#eq("5", $ R_(k k) = cases(sigma_1^2 & "若" k "在 fMRI 中激活", sigma_0^2 & "其他情况") $)

模拟研究建议活跃 ($sigma_1^2$) 和不活跃皮质位置 ($sigma_0^2$) 之间的权重比为 10:1 \[32\]。

=== 2.2　示例：MNE 分析及 fMRI 加权的影响

图 3a 显示了由两个激活皮层斑块组成的模拟源，大约位于运动和听觉区域。根据近球形体积导体中偶极电流源产生的准静态磁场的物理规律，MEG 对脑沟壁中的源最敏感。听觉皮层源完全位于侧裂壁，而运动皮层源延伸到中央前回，因此 MEG 场的总和不太理想。这在图 3b 中很容易看出：听觉皮层的偶极场模​​式更加突出。这直接转化为图 3c 的 MNE：即使最初具有相似的幅度，运动皮层源估计也较弱，并且源的回旋部分丢失。由于较小的较表层源可以产生与较大的深层源相似的 MEG 场，因此最小范数约束倾向于将估计推向大脑表面的较表层部分。然而，由于表面部分在逆估计中也更容易出现噪声波动，因此 dSPM 噪声归一化的效果抵消了这一点，并将源最大值推得更深（图 3d）。

#figimg("3", [(a) 皮质表面上的模拟源，源方向垂直于皮质层。(b) 与 (a) 的源配置相对应的模拟 MEG 测量。(c) 由此产生的皮质受限的 MNE。(d) 噪声敏感性归一化 MNE (dSPM)], "figures/ch10_fig3.jpg", width: 84%)

继续使用相同的模拟源，图 4 展示了结合 fMRI 加权的效果。第一行显示 fMRI 权重与真实源非常匹配的情况。因此，两个源都被恢复，并且额外的纹波被抑制。第二行对应于功能磁共振成像中看不到运动皮层活动的情况。然后，fMRI 加权还从具有所选 MNE 阈值的 MEG 逆解中消除了该源。对于最后一行，我们演示了 fMRI 中存在额外激活簇的情况，导致相应的 fMRI 加权 MNE 出现一些假阳性源。

#figimg("4", [第一行：在 fMRI 先验信息与 MEG 源一致的情况下，fMRI 加权 MNE。第二行：功能磁共振成像图中缺少运动皮质源。第三行：在听觉皮层源附近的 fMRI 图中存在多余的激活簇], "figures/ch10_fig4.jpg", width: 84%)

请注意，对于所有皮质图像，阈值设置为最大幅度的 30%，并且使用全色标度来显示皮质表面上的源或估计值。这种选择是相当任意的，并且对估计的视觉外观有明显的影响，例如，明显更加集中。

== 3　讨论

=== 3.1　fMRI加权MNE的发展

从模拟例子可以看出，简单的“fMRI加权MEG”的主要问题是对fMRI数据的相对较强的偏差。从生物物理学角度来看，我们有理由预期 MEG 和 fMRI 检测到的“活跃”区域可能只是部分重叠。一方面，毫秒级神经元活动的时间同步和求和对于引发可测量的 MEG 反应至关重要。另一方面，功能磁共振成像血流动力学响应允许对数秒内的活动进行求和。例如，剧烈的瞬时刺激可能会产生在 MEG 中清晰可见的反应，但可能不足以推动血管系统产生强大的血流动力学反应。相反，微弱但异步持续的活动可能会暂时整合到可测量的功能磁共振成像响应中，但仍然无法被 MEG 检测到。除了时间求和之外，MEG 和 fMRI 还具有不同的空间灵敏度：fMRI 没有空间抵消，因为神经元电流与 MEG 具有不相干的方向 \[1\]，并且它对于检测脑回和脑沟的活动具有相同的灵敏度。

与使用 fMRI 作为空间先验不同，Daunizeau 及其同事通过构建一个模型，提出了一种用于 fMRI 和 MEG/EEG 数据多模态集成的对称方法，其中假定每个解剖学定义的皮质块中的空间激活分布在两种模态中都是相似的 \[11\]。两种模式中都不存在的激活被建模为高斯残差，允许不同类型的数据之间存在自然差异。随着模态之间的变量变得时空纠缠，该模型在计算上变得相当复杂。尽管从理论角度来看，耦合源和非耦合源的显式建模很有吸引力，但让 MEG/EEG 数据显着影响 fMRI 血流动力学响应的估计波形是否值得，这有些疑问。Henson 及其同事保持了模态之间的不对称性，但在保留基本高斯模型结构的同时考虑更灵活的 fMRI 先验，这使得计算高度易于处理 \[27\]。该工作将先验协方差表示为多个方差/协方差分量 R #sub[i]：R = Σ #sub[i] λ #sub[i] R #sub[i]，每个分量都有一个自适应权重参数 λ #sub[i]。协方差分量 R #sub[i] 是基于 fMRI 分析生成的，而协方差分量权重 $hat(lambda)_i$ 的适当值是使用参数经验贝叶斯 (PEB) 方法根据 MEG/EEG 数据估计的。一旦先验协方差 R 固定为 PEB 估计 $hat(upright(bold(R))) = Sigma_i hat(lambda)_i upright(bold(R))_i$，偶极子振幅的解就会减少为 fMRI 加权 MNE。那么明显的问题是如何将 fMRI 激活图划分为不同的方差/协方差分量 R #sub[i] - 限制情况是所有确定的活动位置形成一个对角方差分量 R #sub[1]，而非活动位置形成另一个 R #sub[0]，本着原始 fMRI 加权 MNE 的精神（参见等式（5）），或者每个 fMRI 激活位置/簇都分配给单独的方差分量。此外，还可以引入组件中的非对角协方差项：我们可能有先验的理由相信，例如，如果向两个听觉通路传递相同的刺激，则左和右初级听觉皮层应该以类似的方式激活。由于功能磁共振成像数据可分为协方差分量的方式相当多，如何生成适当复杂度的合理先验结构的实际问题仍然是一个重要的挑战。fMRI 知情区域估计 (FIRE) 方法 \[41\] 结合了对称方法和自动相关性确定 (ARD) 方法的元素 \[19,39,45,50\]。FIRE 还利用了皮质的解剖分区 \[17\]，并假设电磁和血流动力学活动在每个分区具有共同的空间轮廓，但具有独立的时间波形。自适应地估计每个区域的总体源方差，ARD 结构允许每个地块的源强度有足够的可变性，从而抑制非活动区域。与对称方法不同，FIRE 方法假设直接观察血流动力学反应。因此，FIRE 计算上易于处理且概念上简单。结果是，对于那些检测到清晰的 fMRI 响应的区域，MEG 源定位依赖于可用的 fMRI 空间信息，如果 fMRI 信息缺失但检测到 MEG 信号，则定位结果与基本 MNE 类似。

=== 3.2　实验设计、模型比较和验证以及神经血管耦合模型

如上所述，信号的不同生理起源给如何设计实验以使多模态数据融合有意义带来了自然的挑战。在 MEG/EEG 中，引发瞬态响应的刺激可能是高时间分辨率 MEG/EEG 测量的最佳选择，而提供“连续”刺激序列可能更适合驱动血管系统进入稳定状态，以获得高对比度噪声比 (CNR) fMRI 数据。因此，数据的综合分析需要特别注意。根据定义，跨国公司的 fMRI 加权先验应该对我们在看到 MEG/EEG 数据之前（先验）所掌握的现象信息进行编码。因此，确定跨国公司的功能磁共振成像权重应仅基于功能磁共振成像数据。严格来说，在看到 fMRI 加权 MNE 的结果后调整 fMRI 是不正确的。然而，说（fMRI）先验不应依赖于要建模的（MEG/EEG）数据并不意味着先验不能具有从数据估计的未知参数，例如 PEB 方法中的先验协方差权重 λ #sub[i] \[27\]。对称方法 \[11, 27\] 和 FIRE 方法 \[41\] 部分避免了这个问题，因为先验主要由皮质分割和其他关于电磁和血液动力学响应的空间一致性的显式建模假设来确定。

如果将多种 fMRI-MEG/EEG 集成方法应用于给定数据集，这些模型的有效性或准确性如何？我们能否比较模型并选择某种意义上最有可能的模型？贝叶斯模型比较和选择有一些标准，例如\[27\]中使用的模型证据，这对于评估模型复杂性和指导模型选择过程很有用。原则上，由于 MEG/EEG 逆问题，任何统计测试都没有可以选出的“真实”解决方案 - 无论我们收集多少 MEG/EEG 数据，或者我们制作的体积导体（头部）模型有多真实，都会有多个源配置同样适合一组给定的 MEG/EEG 数据。即使有全能的贝叶斯在场，沉默的源头仍然保持沉默。如果通过 fMRI 检测到假设的静音 MEG/EEG 源配置并将其合并到空间先验中，我们将无法获得其电磁特性的进一步信息 - 逆算子和零测量值（由于静音 MEG/EEG 源）之间的乘积仍然产生零源估计。显然，较差的模型可以通过比较来检测，例如，将给定模型的数据拟合与标准模型（例如在最小假设下运行的跨国公司）进行比较。然而，任何模型都不可能为 MEG/EEG 数据产生更好的数据拟合，因为 MNE 也是最小二乘意义上的最优估计器。某些形式的交叉验证也可用于测试和比较预测误差并检测过度拟合。

=== 3.3　神经血管耦合：fMRI 和 MEG 源建模整合的生理基础

更好地理解神经血管耦合对于整合血流动力学和神经元活动数据至关重要（综述，请参阅\[25, 35\]）。BOLD 对比功能磁共振成像被认为与输入突触活动 \[34\] 和神经元输出尖峰密切相关 \[24, 37\]。当突触后神经元信号高度同步时，它们构成了 MEG 在豚鼠中测量的磁场 \[40, 43\]。侵入性记录可以直接测量神经血管耦合，因此为进一步测试和验证非侵入性模型提供更详细的信息。需要动物模型和人类颅内测量来为无创成像方法的发展提供支柱，由于观察的间接性质，该方法始终依赖于一些重要的建模假设。神经血管耦合的群体水平模型还可以提供有关各种情况下的非侵入性数据的见解和预测 \[4, 47\]。

人类视觉系统 \[24,38,43,46,49\] 和运动系统 \[42\] 的研究表明神经元信号强度和血流动力学信号之间存在线性关系。然而，使用啮齿动物模型，局部血流动力学反应强度和神经元活动之间也存在非线性关系\[12\]。这种血流动力学输出可以解释为局部电生理反应的时空卷积\[13\]。在人类听觉系统中还发现了 MEG 和 BOLD fMRI 响应之间更复杂的相关结构：相同的听觉点击可以引发瞬态和持续的 MEG 响应，且瞬态响应与 BOLD fMRI 信号更密切相关\[21\]。总而言之，MEG 和 fMRI 信号耦合的机制，以及随后观察到的宏观响应相关性程度，仍仅部分阐明。

从 MEG/EEG 源建模的角度来看，人们非常有动力探索和利用 fMRI 数据作为空间先验，以补充使用颅外记录估计神经元电流源分布的非唯一性\[26\]。这种数据融合技术得到了研究的支持，这些研究表明血流动力学反应和神经元活动之间存在可靠的相关性，如上所述：通过功能磁共振成像测量显示显着血流动力学反应的大脑区域预计会参与相应的神经元活动，其同步突触成分通过 MEG 测量。这一基本原理也得到了研究的支持，研究表明 MEG 和 fMRI 可以共同定位于视觉系统 \[7\] 和运动系统 \[18\] 中的相同皮质区域。然而，应该指出的是，电生理活动和血流动力学反应之间的空间分布并不完全一致。在体感区域，fMRI图的中心与电生理图的中心之间的距离可以相距约1cm\[14\]。总之，对神经血管耦合的进一步研究应该为开发整合 fMRI 和 MEG 数据的数学模型提供支持，以实现人脑激活的时空敏感和功能特异性检测。

总之，MEG/EEG 和 fMRI 等无创成像技术的多模态集成领域仍处于相当早期的阶段，随着更多关于信号生理起源的数据的积累，该方法将继续发展。

== 参考文献

#reflist((
  [Ahlfors, S. P., Han, J., Lin, F. H., Witzel, T., Belliveau, J. W., Hamalainen, M. S., & Halgren, E. (2010). Cancellation of EEG and MEG signals generated by extended and distributed sources. Human Brain Mapping, 31, 140–149.],
  [Ahlfors, S. P., Simpson, G. V., Dale, A. M., Belliveau, J. W., Liu, A. K., Korvenoja, A., Virtanen, J., Huotilainen, M., Tootell, R. B., Aronen, H. J., & Ilmoniemi, R. J. (1999). Spatiotemporal activity of a cortical network for processing visual motion revealed by MEG and fMRI. Journal of Neurophysiology, 82, 2545–2555.],
  [Auranen, T., Nummenmaa, A., Hamalainen, M. S., Jaaskelainen, I. P., Lampinen, J., Vehtari, A., & Sams, M. (2007). Bayesian inverse analysis of neuromagnetic data using cortically constrained multiple dipoles. Human Brain Mapping, 28, 979–994.],
  [Babajani, A., & Soltanian-Zadeh, H. (2006). Integrated MEG/EEG and fMRI model based on neural masses. IEEE Transactions on Biomedical Engineering, 53, 1794–1801.],
  [Babiloni, F., Babiloni, C., Carducci, F., Romani, G. L., Rossini, P. M., Angelone, L. M., & Cincotti, F. (2003). Multimodal integration of high-resolution EEG and functional magnetic resonance imaging data: A simulation study. NeuroImage, 19, 1–15.],
  [Belliveau, J. W., Kennedy, D. N., Jr., McKinstry, R. C., Buchbinder, B. R., Weisskoff, R. M., Cohen, M. S., Vevea, J. M., Brady, T. J., & Rosen, B. R. (1991). Functional mapping of the human visual cortex by magnetic resonance imaging. Science, 254, 716–719.],
  [Brookes, M. J., Gibson, A. M., Hall, S. D., Furlong, P. L., Barnes, G. R., Hillebrand, A., Singh, K. D., Holliday, I. E., Francis, S. T., & Morris, P. G. (2005). GLM-beamformer method demonstrates stationary field, alpha ERD and gamma ERS co-localisation with fMRI BOLD response in visual cortex. NeuroImage, 26, 302–308.],
  [Dale, A., Fischl, B., & Sereno, M. (1999). Cortical surface-based analysis. I. Segmentation and surface reconstruction. Neuroimage, 9, 179–194.],
  [Dale, A., & Sereno, M. (1993). Improved localization of cortical activity by combining EEG and MEG with MRI cortical surface reconstruction: A linear approach. Journal of Cognitive Neuroscience, 5, 162–176.],
  [Dale, A. M., Liu, A. K., Fischl, B. R., Buckner, R. L., Belliveau, J. W., Lewine, J. D., & Halgren, E. (2000). Dynamic statistical parametric mapping: Combining fMRI and MEG for high-resolution imaging of cortical activity. Neuron, 26, 55–67.],
  [Daunizeau, J., Grova, C., Marrelec, G., Mattout, J., Jbabdi, S., Pélégrini-Issac, M., Lina, J.-M., & Benali, H. (2007). Symmetrical event-related EEG/fMRI information fusion in a variational Bayesian framework. NeuroImage, 36, 69–87.],
  [Devor, A., Dunn, A. K., Andermann, M. L., Ulbert, I., Boas, D. A., & Dale, A. M. (2003). Coupling of total hemoglobin concentration, oxygenation, and neural activity in rat somatosensory cortex. Neuron, 39, 353–359.],
  [Devor, A., Ulbert, I., Dunn, A. K., Narayanan, S. N., Jones, S. R., Andermann, M. L., Boas, D. A., & Dale, A. M. (2005). Coupling of the cortical hemodynamic response to cortical and thalamic neuronal activity. Proceedings of the National Academy of Sciences of the United States of America, 102, 3822–3827.],
  [Disbrow, E. A., Slutsky, D. A., Roberts, T. P., & Krubitzer, L. A. (2000). Functional MRI at 1.5 tesla: A comparison of the blood oxygenation level-dependent signal and electrophysiology. Proceedings of the National Academy of Sciences of the United States of America, 97, 9718–9723.],
  [Fischl, B., Liu, A., & Dale, A. M. (2001). Automated manifold surgery: Constructing geometrically accurate and topologically correct models of the human cerebral cortex. IEEE Transactions on Medical Imaging, 20, 70–80.],
  [Fischl, B., Sereno, M., & Dale, A. (1999). Cortical surface-based analysis. II: Inflation, flattening, and a surface-based coordinate system. NeuroImage, 9, 195–207.],
  [Fischl, B., van der Kouwe, A., Destrieux, C., Halgren, E., Ségonne, F., Salat, D. H., Busa, E., Seidman, L. J., Goldstein, J., Kennedy, D., Caviness, V., Makris, N., Rosen, B., & Dale, A. M. (2004). Automatically parcellating the human cerebral cortex. Cerebral Cortex, 14, 11–22.],
  [Formaggio, E., Storti, S. F., Avesani, M., Cerini, R., Milanese, F., Gasparini, A., Acler, M., Pozzi Mucelli, R., Fiaschi, A., & Manganotti, P. (2008). EEG and FMRI coregistration to investigate the cortical oscillatory activities during finger movement. Brain Topography, 21, 100–111.],
  [Friston, K., Harrison, L., Daunizeau, J., Kiebel, S., Phillips, C., Trujillo-Barreto, N., Henson, R., Flandin, G., & Mattout, J. (2008). Multiple sparse priors for the M/EEG inverse problem. NeuroImage, 39, 1104–1120.],
  [George, J. S., Aine, C. J., Mosher, J. C., Schmidt, D. M., Ranken, D. M., Schlitt, H. A., Wood, C. C., Lewine, J. D., Sanders, J. A., & Belliveau, J. W. (1995). Mapping function in the human brain with magnetoencephalography, anatomical magnetic resonance imaging, and functional magnetic resonance imaging. Journal of Clinical Neurophysiology, 12, 406–431.],
  [Gutschalk, A., Hamalainen, M. S., & Melcher, J. R. (2010). BOLD responses in human auditory cortex are more closely related to transient MEG responses than to sustained ones. Journal of Neurophysiology, 103, 2015–2026.],
  [Hamalainen, M., Hari, R., Ilmoniemi, R. J., Knuutila, J., & Lounasmaa, O. V. (1993). Magnetoencephalography – Theory, instrumentation, and application to noninvasive studies of the working human brain. Review of Modern Physics, 65, 413–497.],
  [Hamalainen, M. S., & Sarvas, J. (1989). Realistic conductivity geometry model of the human head for interpretation of neuromagnetic data. IEEE Transactions on Biomedical Engineering, 36, 165–171.],
  [Heeger, D. J., Huk, A. C., Geisler, W. S., & Albrecht, D. G. (2000). Spikes versus BOLD: What does neuroimaging tell us about neuronal activity? Nature Neuroscience, 3, 631–633.],
  [Heeger, D. J., & Ress, D. (2002). What does fMRI tell us about neuronal activity? Nature Reviews. Neuroscience, 3, 142–151.],
  [Helmholtz, H. (1853). Ueber einige Gesetze der Vertheilung elektrischer Strome in korperlichen Leitern, mit Anwendung auf die thierisch-elektrischen Versuche. Annals of Physical Chemistry, 89 (211–233), 353–377.],
  [Henson, R. N., Flandin, G., Friston, K. J., & Mattout, J. (2010). A parametric empirical Bayesian framework for fMRI-constrained MEG/EEG source reconstruction. Human Brain Mapping, 31, 1512–1531.],
  [Ilmoniemi, R. J. (1995). Magnetoencephalography-a tool for studies of information processing in the human brain. In H. Lubbig (Ed.), The inverse problem (pp. 89–106). Berlin: Akademie Verlag.],
  [Jun, S. C., George, J. S., Pare-Blagoev, J., Plis, S. M., Ranken, D. M., Schmidt, D. M., & Wood, C. C. (2005). Spatiotemporal Bayesian inference dipole analysis for MEG neuroimaging data. NeuroImage, 28, 84–98.],
  [Kwong, K. K., Belliveau, J. W., Chesler, D. A., Goldberg, I. E., Weisskoff, R. M., Poncelet, B. P., Kennedy, D. N., Hoppel, B. E., Cohen, M. S., Turner, R., Cheng, H., Brady, T. J., & Rosen, B. R. (1992). Dynamic magnetic resonance imaging of human brain activity during primary sensory stimulation. Proceedings of the National Academy of Sciences of the United States of America, 89, 5675–5679.],
  [Lin, F. H., Witzel, T., Hamalainen, M. S., Dale, A. M., Belliveau, J. W., & Stufflebeam, S. M. (2004). Spectral spatiotemporal imaging of cortical oscillations and interactions in the human brain. NeuroImage, 23, 582–595.],
  [Liu, A. K., Belliveau, J. W., & Dale, A. M. (1998). Spatiotemporal imaging of human brain activity using functional MRI constrained magnetoencephalography data: Monte Carlo simulations. Proceedings of the National Academy of Sciences of the United States of America, 95, 8945–8950.],
  [Liu, A. K., Dale, A. M., & Belliveau, J. W. (2002). Monte Carlo simulation studies of EEG and MEG localization accuracy. Human Brain Mapping, 16, 47–62.],
  [Logothetis, N., Pauls, J., Augath, M., Trinath, T., & Oeltermann, A. (2001). Neurophysiological investigation of the basis of the fMRI signal. Nature, 412, 150–157.],
  [Logothetis, N. K. (2008). What we can do and what we cannot do with fMRI. Nature, 453, 869–878.],
  [Mansfield, P. (1977). Multi-planar image formation using NMR spin echos. Journal of Physics, C10, L55–L58.],
  [Mukamel, R., Gelbard, H., Arieli, A., Hasson, U., Fried, I., & Malach, R. (2005). Coupling between neuronal firing, field potentials, and FMRI in human auditory cortex. Science, 309, 951–954.],
  [Niessing, J., Ebisch, B., Schmidt, K. E., Niessing, M., Singer, W., & Galuske, R. A. (2005). Hemodynamic signals correlate tightly with synchronized gamma oscillations. Science, 309, 948–951.],
  [Nummenmaa, A., Auranen, T., Hämäläinen, M. S., Jääskeläinen, I. P., Sams, M., Vehtari, A., & Lampinen, J. (2007). Automatic relevance determination based hierarchical Bayesian MEG inversion in practice. NeuroImage, 37, 876–889.],
  [Okada, Y., Wu, J., & Kyuhou, S. (1997). Genesis of MEG signals in a mammalian CNS structure. Electroencephalography and Clinical Neurophysiology, 103, 474–485.],
  [Ou, W., Nummenmaa, A., Ahveninen, J., Belliveau, J. W., Hamalainen, M. S., & Golland, P. (2010). Multimodal functional imaging using fMRI-informed regional EEG/MEG source estimation. NeuroImage, 52, 97–108.],
  [Parkes, L. M., Bastiaansen, M. C., & Norris, D. G. (2006). Combining EEG and fMRI to investigate the post-movement beta rebound. NeuroImage, 29, 685–696.],
  [Rees, G., Friston, K., & Koch, C. (2000). A direct quantitative relationship between the functional properties of human and macaque V5. Nature Neuroscience, 3, 716–723.],
  [Rosa, M. J., Daunizeau, J., & Friston, K. J. (2010). EEG-fMRI integration: A critical review of biophysical modeling and data analysis approaches. Journal of Integrative Neuroscience, 9, 453–476.],
  [Sato, M.-a., Yoshioka, T., Kajihara, S., Toyama, K., Goda, N., Doya, K., & Kawato, M. (2004). Hierarchical Bayesian estimation for MEG inverse problem. NeuroImage, 23, 806–826.],
  [Singh, M., Kim, S., & Kim, T. S. (2003). Correlation between BOLD-fMRI and EEG signal changes in response to visual stimulus frequency in humans. Magnetic Resonance in Medicine, 49, 108–114.],
  [Sotero, R. C., & Trujillo-Barreto, N. J. (2008). Biophysical model for integrating neuronal activity, EEG, fMRI and metabolism. NeuroImage, 39, 290–309.],
  [Vanni, S., Warnking, J., Dojat, M., Delon-Martin, C., Bullier, J., & Segebarth, C. (2004). Sequence of pattern onset responses in the human visual areas: An fMRI constrained VEP source analysis. NeuroImage, 21, 801–817.],
  [Wan, X., Riera, J., Iwata, K., Takahashi, M., Wakabayashi, T., & Kawashima, R. (2006). The neural basis of the hemodynamic response nonlinearity in human primary visual cortex: Implications for neurovascular coupling mechanism. NeuroImage, 32, 616–625.],
  [Wipf, D., & Nagarajan, S. (2009). A unified Bayesian framework for MEG/EEG source imaging. NeuroImage, 44, 947–966.]))
