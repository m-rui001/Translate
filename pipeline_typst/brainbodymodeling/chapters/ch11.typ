#import "../template.typ": *

= 第 11 章　紧密排列的锥体新皮质神经元紧凑簇的 EEG/MEG 响应多尺度建模

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Sergey N. Makarov、Jyrki Ahveninen、Matti Hämäläinen、Yoshio Okada、Gregory M. Noetscher、Aapo Nummenmaa]]

== 1　引言

脑电图 (EEG) \[19, 25\] 和脑磁图 (MEG) \[7\] 分别无创地记录神经电流产生的电位和磁场。这些方法被用作临床研究、基础神经科学的工具以及临床实践中的诊断和监测措施。此外，脑电图以及侵入性神经生理学记录可用于实现脑机接口或脑机接口（参见例如\[1,12,26\]），以减轻各种神经障碍\[34\]。

在最苛刻的临床评估中，脑电图和/或脑磁图随后是硬膜下或实质内深度电极的直接记录。现代高分辨率颅内记录技术——颅内脑电图或iEEG——正在人类神经科学的各个领域蓬勃发展\[21\]。目前，设计并测试了电极尺寸小至 20 μm、电极间距 25-100 μm 的皮质内阵列（参见，例如，\[37\]）。例如，局部场电位 (LFP) 电极是直径 50 μm 的钨微丝 \[36\]。对于更精确的 MEG 测量技术，也观察到了类似的精细分辨率趋势 \[9, 24\]。

任何类型的神经生理学记录的最终目标是估计生成测量信号模式的源。这些来源是在微米大小的稀疏神经元乔木中流动的电流；例如，考虑图 1a 所示的新皮质第二层和第三层中锥体神经元的乔木。图 1b 所示的一大群或一簇此类同步激活的皮质神经元是 EEG 和 MEG 分析的基本模块。目前，常用的数值方法，即有限元法、边界元法和有限差分法，还无法对这种极其复杂的电流分布进行直接建模。

#figimg("1", [(a) 神经元乔木的计算机重建，由来自 NeuroMorpho.Org 库存版本 7.5 的真实锥体神经元 ID NMO\_86955 的克隆组成，位于第 II 层和第 III 层，密度约为每毫米 150 个神经元 #super[2] \[2\]。在这项工作中，我们没有研究源自 V 层的场，尽管该层中的大 PN 也可以在大脑内部局部产生强电场和磁场。(b) 人类连接组项目 \#101309 受试者的前中央回第 II 层和第 III 层中重建的神经元簇，面积约为 16 mm #super[2] 和 2450 个单个神经元 \[31\]；另请参见人口头模型存储库 \[11, 30\]。(c) 位于簇“电”重心的等效电流偶极子模型。GM代表灰质，WM代表白质，CF代表脑脊液电导率边界], "figures/ch11_fig1.jpg", width: 84%)

因此，图 1c 所示的集总宏观电流偶极子模型由导电介质中紧密间隔或重合的电流源和汇组成，传统上在 EEG 和 MEG 分析中用作同步激活皮质神经元簇的源替代品 \[7,15,19,25\]。有几个优秀的开源软件包可用于基于偶极子的 EEG/MEG 分析，包括 Brainstorm \[29\]、FieldTrip \[20\] 和 MNE \[5\]。

该模型确实是均匀导电介质和远场（即距离显着超过簇大小）中任何微观偶极电流源集合的物理有效替代品。然而，当簇附近存在不规则的电导率边界时，它们可能会干扰电流分布。因此，即使积分远场响应也可能不同于等效偶极子的远场响应。

快速多极方法或 FMM \[6, 23\] 能够在短时间内计算数百万个微观电源的响应，以实现相当数量甚至更多的观测或目标点。快速多极子方法和边界元方法（\[8,13,14\]中建议的 BEM-FMM 方法）的适当耦合，进一步能够计算组织电导率边界处相应的感应电荷分布，从而获得边界处和空间各处的精确电流、电压和磁场分布。

使用 BEM-FMM，人们可能会偏离图 1c 中的简化偶极子模型，转向更现实的计算模型，该模型遵循神经元每个树突或轴突分支中的实际微观电流流动，如图 2a、b 所示。与此同时，根据基尔霍夫电流定律或 KCL 执行电流分离和组合，如图 2c 所示。

#figimg("2", [(a) 来自 NeuroMorpho.Org 库存版本 7.5 的新皮质锥体神经元 ID NMO\_86955 的形态。(b) 微观心轴内的真实电流路径用小圆圈示意性地表示。这些圆圈同时是极点（在本例中为 9318）或位于发射心室内的基本电流源（微观电偶极子）的源和汇。(c) 通过不同大小的极点说明电流守恒定律——微观电流偶极子强度。我们假设顶端树突的所有突触连接（乔木末端）处都有相同的电流流入/流出，总电流累积到体细胞], "figures/ch11_fig2.jpg", width: 84%)

此外，我们可以模拟一大群这种紧密间隔的同时放电的神经元，即直接模拟整个紧凑的皮质神经元簇。这样的簇可能位于大脑皮层的任何地方。实际的集群大小可能高达 10,000 个单独的神经元，而标准服务器上的总体计算时间不会超过几分钟。

本研究旨在应用所开发的方法来回答以下问题：当接近皮质边界时，传统偶极子模型对面积为 16–25 mm #super[2]（大脑皮层总面积的 1/7500 至 1/4800）的神经元簇的近似程度如何？

== 2　材料与方法

=== 2.1　脑回簇的构建与分析

由于皮质神经元的几何形状和电生理学特征，基本上与颅骨表面平行的回簇预计会产生强烈的脑电图反应，但产生微弱的脑电图反应。图 3 a-c 显示了一个重建的回簇，其面积约为 16 mm#super[2] 和 2450 个单独的锥体神经元（来自 NeuroMorpho.Org 的 ID NMO\_86955），位于人类连接组项目 \#101309 受试者前中央回的第 II 层和第 III 层 \[31\]。已实现每毫米 #super[2] \[2\] 约 150 个神经元的实际神经元密度。为此，我们针对白质（WM）和灰质（GM）表面之间的大量位置克隆了图2a所示的单个神经元模型，将神经元与表面法向向量对齐，然后将它们沿其外部法向向量方向移向距WM三角形表面约1毫米的位置。

#figimg("3", [（a）灰质壳下方回簇的位置以及冠状和矢状观察平面。(b) 放大灰质和白质壳之间的簇的位置——最近的宏观电导率边界。(c) 放大显示长度约为 4 mm 的簇拓扑。浅象牙色对应于顶端树突], "figures/ch11_fig3.jpg", width: 84%)

EEG/MEG 中初级电流的微观神经起源被认为是在空间对齐的大的新皮质锥体神经元或 PN 的顶端树突内流动的突触后纵向电流的集合 \[18, 27\]。因此，我们假设同步电流仅在神经元的顶端树突中流动，如图 3c 中的浅象牙色所示。最长的顶端树突分支的长度约为 500 μm。我们还假设所有可用突触连接处的流出电流相等，总电流累积（通过准确地遍历树突树），然后终止于体细胞。

单个神经元的顶端树突分支被分为 M = 2387 个单独的直段——微观电流偶极子——每个平均长度为 1.2 μm。相应的极点见图2c。这个详细模型对于 EEG 或 iEEG 目的来说有些多余，因为沿着分支的所有中间电流源都将抵消，只有末端突触源和相反极性的体细胞源仍然重要。然而，这对于 MEG 目的是有意义的，因为沿神经元乔木的整个电流路径将反映在测量中。当前簇中微观偶极子源的总数约为 6 M。

为了选择源区域中电流偶极矩密度 q #sub[0]（活动皮层单位横截面积的电流偶极矩）的实际值，我们使用 Murakami 和 Okada \[17\] 发现的值 q #sub[0] = 1 nA ∙ m/mm #super[2]。在从爬行动物到人类的广泛系统发育尺度上，该值在大脑皮层、海马体和小脑中都是不变的。该值也与神经电流磁共振成像 (MRI) 研究估计的偶极矩密度一致 \[28\]。当微观偶极子矢量长度为 d #sub[m] 且其相对权重（在本例中，突触处等于 1，体细胞处等于 18）为 w #sub[m] 时，所得电流常数 I #sub[0] 的表达式如下：

#eq("1", $ frac(N e u r o n s, m m^2) times I_0 sum_(m = 1)^M w_m bold(d)_m = q_0 $)

得出 I #sub[0] = 1.8 nA。

图 1c 所示的等效集总偶极矩是簇中所有单个偶极矩的矢量和。等效集总偶极子的中心被发现为簇中所有单个偶极子中心的加权平均值。权重是各个偶极矩的大小。

最后，底层宏观头部模型使用人口头部模型存储库 \[11, 30\] 的七个脑室的表面网格。此外，使用 1 × 4 重心三角形细分对表面网格进行细化（过采样），然后应用表面保留拉普拉斯平滑 \[32, 33\]。这导致皮质中的表面网格分辨率（边缘长度）为 0.75 毫米。

通过数值计算获得的两个可测量的输出量是 EEG/iEEG 的电位和 MEG 的磁场。我们对所有表面图使用线性标度，包括内颅骨或软脑膜表面、皮肤表面以及距皮肤 18 毫米的表面（仅用于 MEG 目的的“磁力计”表面）。对于表面图，仅绘制并分析了平面 MEG 磁力计记录的磁场的法向分量。

对于与靠近簇的颅内记录相对应的体积图，可以观察到更大的电势/场变化。在最后一种情况下，我们使用了对数模变换 \[10\]

#eq("2", $ phi_(d B) = italic("sign") (phi) bullet 20 log_10 (phi / phi_0 + 1)  \,  phi_0 = 0.4 med mu upright("V") $)

对 B #sub[0] = 0.4 pT 的磁场强度应用类似的对数变换，但加性常数不等于 1。

为了分析表面/界面数据，我们使用两种误差测量来分别区分地形误差和幅度误差。这些是相对差异度量或 RDM，此处定义为 \[3, 16, 22, 35\]：

#eq("3", $ E = lr(bar.v.double phi_1 / lr(bar.v.double phi_1 bar.v.double) - phi_2 / lr(bar.v.double phi_2 bar.v.double) bar.v.double) $)

幅度 (MAG) 误差定义为 \[16\]：

#eq("4", $ M A G = lr(bar.v.double phi_1 bar.v.double) / lr(bar.v.double phi_2 bar.v.double) $)

其中 φ #sub[1] 是簇势。

除此之外，我们还计算了最大电位差的比率。相同的定义适用于界面处磁场的法向分量。

=== 2.2　脑沟簇的构建与分析

脑沟簇基本上垂直于颅骨表面，预计会产生微弱的脑电图反应，但会产生强烈的脑电图反应。图 4 a-c 显示了一个重建的沟簇，面积约为 25 mm #super[2] 和 3175 个单独的锥体神经元（来自 NeuroMorpho.Org 的 ID NMO\_86955），大约 8 M 显微偶极子源位于人类连接组项目 \#101309 的同一受试者的额上沟的 II 层和 III 层中 \[31\]。使用稍低的神经元密度，约为每毫米 #super[2] 112 个神经元。然而，对于电流偶极矩密度，我们再次使用 Murakami 和 Okada \[17\] 发现的值 q #sub[0] = 1 nA ∙ m/mm #super[2]，使得簇的总偶极矩比之前的情况大约大 25/16 倍。这样做是为了补偿距颅骨表面的较大距离，在本例中该距离大约增大了 5/4 倍。否则，所有其他参数和分析方法保持不变。

#figimg("4", [（a）灰质壳下方沟簇的位置以及冠状和矢状观察平面。(b) 放大灰质和白质壳之间的簇的位置——最近的宏观电导率边界。(c) 放大显示长度约为 2 mm 的簇拓扑。浅象牙色对应于顶端树突], "figures/ch11_fig4.jpg", width: 84%)

=== 2.3　建模算法

边界元快速多极子方法的完整数学算法以及论证示例将在别处描述。目前的计算使用最初由 Gimbutas 和 Greengard \[4\] 开发的最新版本的 FMM 库，并在具有 256 GB RAM 的 Intel Xeon E5-2683 v4 CPU (2.1 GHz) 服务器、Windows Server 2008 R2 Enterprise 上运行，在 MATLAB 2018a 平台上实现。除了计算特定于静态模型的参数（宏观边界的潜在表面积分）之外，相应的迭代解在大约 80 秒和十次迭代中达到了 10 #super[−3] 的相对残差。这些数据适用于具有大约 3 M 个小面和 6-8 M 个单独微观偶极子源的宏观头部模型。

== 3　结果

=== 3.1　脑脑脑回（近水平）簇

图 5 显示了电势数据。左列对应于簇模型，右列对应于等效宏观电流偶极子。图 5a、b 分别显示了团簇和偶极子附近的体积电势分布。由方程给出的以分贝为单位的对数标度。使用(2)。正如预期的那样，偶极子响应“更尖锐”，即在空间中更局部化，特别是靠近软脑膜或颅骨内表面。这种情况可能会导致方程式给出的更大的 RDM 误差。（3），尽管两种反应的“重心”几乎重合，如软脑膜（图 5c，d）和皮肤（图 5e，f）表面上的电位分布分别所示。值得注意的是，软脑膜表面电位的最大值相差大约两倍。

#figimg("5", [回簇的电势数据（左列）与等效偶极子数据（右列）。（a，b）分别使用对数标度，分别紧邻团簇和偶极子的体积电势分布。(c, d) 使用线性标度在内颅骨 (pia) 表面上的表面电位分布。(e, f) 使用线性标度在皮肤表面上的表面电势分布], "figures/ch11_fig5.jpg", width: 84%)

图 6 显示了相应的磁场数据。左列对应于簇模型，右列对应于等效宏观电流偶极子。图 6a、b 分别显示了簇和偶极子附近总磁场强度的体积分布。集群响应更加不均匀。由方程给出的以分贝为单位的对数标度。使用(2)。图 6c-f 显示了磁力计分别记录的软脑膜和皮肤表面磁场的法向表面分量（沿外法向矢量方向）。我们观察到场分布模式发生了适度的变化。

#figimg("6", [回簇的磁场数据（左列）与等效偶极子数据（右列）。（a，b）分别使用对数标度，分别紧邻簇和偶极子的体积场强度分布。(c, d) 使用线性刻度在内颅骨 (pia) 表面上的法向磁场分布。(e, f) 使用线性刻度在皮肤表面上的法向磁场], "figures/ch11_fig6.jpg", width: 84%)

=== 3.2　脑沟（以垂直方向为主）簇

图 7 显示了电势数据。左列对应于簇模型，右列对应于等效宏观电流偶极子。图 7a、b 分别显示了团簇和偶极子附近的体积电势分布。由方程给出的以分贝为单位的对数标度。使用(2)。同样，偶极子响应在某种程度上“更尖锐”，即在空间中更局域化。一个典型的例子是图 7a、b 中对应于 38 dB 的等值曲线。软脑膜（图 7c，d）和皮肤（图 7e，f）表面上的电位分布在视觉上看起来很相似，至少乍一看是这样。

#figimg("7", [沟簇的电势数据（左列）与等效偶极子数据（右列）。（a，b）分别使用对数标度，分别紧邻团簇和偶极子的体积电势分布。(c, d) 使用线性标度在颅骨内表面上的表面电势分布。(e, f) 使用线性标度在皮肤表面上的表面电势分布], "figures/ch11_fig7.jpg", width: 84%)

值得注意的是，团簇的最大表面电势差似乎更高，这与之前的情况正好相反。

图 8 显示了相应的磁场数据。左列对应于簇模型，右列对应于等效宏观电流偶极子。图 8a、b 分别显示了簇和偶极子附近磁场强度的体积分布。集群响应更加不均匀。由方程给出的以分贝为单位的对数标度。使用(2)。图 8c-f 显示了磁力计分别记录的软脑膜和皮肤表面磁场的法向表面分量（沿外法向矢量方向）。我们观察到场分布模式的视觉相似性。

#figimg("8", [沟簇的磁场数据（左列）与等效偶极子数据（右列）。（a，b）分别使用对数标度，分别紧邻簇和偶极子的体积场强度分布。(c, d) 使用线性比例尺在内颅骨表面上的法向磁场分布。(e, f) 使用线性刻度在皮肤表面上的法向磁场], "figures/ch11_fig8.jpg", width: 84%)

=== 3.3　定量误差测量

表 1 和表 2 总结了公式 1 给出的 RDM 误差数据。(3)，对数幅度 (lnMAG) 误差由方程给出。（4），以及两种情况下电势或法向表面磁场的最大摆幅的误差。对于法向磁场，我们还添加了磁力计表面的数据，该表面被选为距离皮肤表面 18 毫米。非常令人惊讶的是，尽管在图 2 和 3 中观察到良好的视觉一致性，但电势产生了相对较大的地形误差。分别为5和7。

#tab("1", [定量电位/法向磁场偏差：16 mm² 的脑回簇], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*7,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[表面]], [#strong[电位（图 5）]], [#strong[]], [#strong[]], [#strong[法向磁场（图 6）]], [#strong[]], [#strong[]], [#strong[]], [#strong[RDM（形状）误差，%]], [#strong[最大电位差比（簇/偶极子）]], [#strong[MAG 指标]], [#strong[RDM（形状）误差，%]], [#strong[最大场差比（簇/偶极子）]], [#strong[MAG 指标]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [软脑膜],
  [27],
  [0.6],
  [0.8],
  [74],
  [0.8],
  [0.8],
  [皮肤],
  [58],
  [0.8],
  [0.8],
  [36],
  [1.0],
  [1.0],
  [距皮肤 18 mm 表面],
  [—],
  [—],
  [—],
  [31],
  [1.0],
  [1.1],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#tab("2", [定量电位/法向磁场偏差：25 mm² 的脑沟簇], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*7,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[表面]], [#strong[电位（图 7）]], [#strong[]], [#strong[]], [#strong[法向磁场（图 8）]], [#strong[]], [#strong[]], [#strong[]], [#strong[RDM（形状）误差，%]], [#strong[最大电位差比（簇/偶极子）]], [#strong[MAG 指标]], [#strong[RDM（形状）误差，%]], [#strong[最大场差比（簇/偶极子）]], [#strong[MAG 指标]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [软脑膜],
  [27],
  [1.7],
  [2.1],
  [18],
  [1.8],
  [2.1],
  [皮肤],
  [46],
  [2.1],
  [2.3],
  [5],
  [2.3],
  [2.3],
  [距皮肤 18 mm 表面],
  [—],
  [—],
  [—],
  [9],
  [2.3],
  [2.3],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

== 4　结论

当忽略绝对响应值并且仅关注空间中的响应拓扑或分布时，代表性误差测量是分别在表1和表2中标记为蓝色的RDM误差。从这些表中可以看出，从数量上看，MEG 数据通常表明分布式多尺度神经元簇模型与等效的宏观集总偶极子模型之间具有更好的一致性。对于与皮肤分离的磁力计表面以及最重要的 MEG 沟簇的情况尤其如此。当与集群的距离增加时，MEG RDM 误差通常也会减小。这与 EEG/iEEG 数据相反，当从软脑膜表面移动到皮肤表面时，RDM 误差甚至可能会增加（！）（表 1）。

至于绝对响应值，我们从图 2-3 观察到。5、6、7和8，来自表1和表2，以及来自EEG/iEEG集总偶极子模型的相关建模数据

#glistx((
  [稍微高估了脑回簇的最大 iEEG/EEG 响应],
  [明显低估了沟簇的最大 iEEG/EEG 响应]))

另一方面，MEG 偶极子模型

#glistx((
  [与回簇的皮肤表面和磁力计表面（距离皮肤 18 mm）上的簇模型非常吻合],
  [显着低估了沟簇的最大 MEG pia/皮肤/磁力计表面响应。]))

这些观察结果通过运行几个其他相关案例得到了证实。

由于开发的 BEM-FMM 算法非常快，因此将来有可能通过分布式神经元乔木建模来取代整个宏观偶极子方法。

== 参考文献

#reflist((
  [Al-Qaysi, Z. T., Zaidan, B. B., Zaidan, A. A., & Suzani, M. S. (2018). A review of disability EEG based wheelchair control system: Coherent taxonomy, open challenges and recommendations. Computer Methods and Programs in Biomedicine, pii: S0169–2607(18)30462–0. https:\/\/doi.org/10.1016/j.cmpb.2018.06.012.],
  [Benes, F. M., Vincent, S. L., & Todtenkopf, M. (2001). The density of pyramidal and nonpyramidal neurons in anterior cingulate cortex of schizophrenic and bipolar subjects. Biological Psychiatry, 50 (6), 395–406.],
  [Engwer, C., Vorwerk, J., Ludewig, J., & Wolters, C. H. (2017). A discontinuous Galerkin method to solve the EEG forward problem using the subtraction approach. SIAM Journal on Scientific Computing, 39 (1), B138–B164. https:\/\/doi.org/10.1137/15M1048392.],
  [Gimbutas, Z., & Greengard, L. (2015). Simple FMM libraries for electrostatics, slow viscous flow, and frequency-domain wave propagation. Communications in Computational Physics, 18 (2), 516–528. https:\/\/doi.org/10.4208/cicp.150215.260615sw.],
  [Gramfort, A., Luessi, M., Larson, E., Engemann, D. A., Strohmeier, D., Brodbeck, C., Parkkonen, L., & Hämäläinen, M. S. (2014). MNE software for processing MEG and EEG data. NeuroImage, 86, 446–460. https:\/\/doi.org/10.1016/j.neuroimage.2013.10.027.],
  [Greengard, L., & Rokhlin, V. (1987). A fast algorithm for particle simulations. Journal of Computational Physics, 73 (2), 325–348. https:\/\/doi.org/10.1016/0021-9991(87)90140-9.],
  [Hämäläinen, M. S., Hari, R., Ilmoniemi, R. J., Knuutila, J., & Lounasmaa, O. V. (1993). Magnetoencephalography—Theory, instrumentation, and applications to noninvasive studies of the working human brain. Reviews of Modern Physics, 65 (2), 413–449. https:\/\/doi.org/10.1103/RevModPhys.65.413.],
  [Htet, A. T., Saturnino, G. B., Burnham, E. H., Noetscher, G., Nummenmaa, A., & Makarov, S. N. (2019). Comparative performance of the finite element method and the boundary element fast multipole method for problems mimicking transcranial magnetic stimulation (TMS). Journal of Neural Engineering, 16, 1–13. https:\/\/doi.org/10.1088/1741-2552/aafbb9.],
  [Iivanainen, J., Stenroos, M., & Parkkonen, L. (2017). Measuring MEG closer to the brain: Performance of on-scalp sensor arrays. NeuroImage, 147, 542–553. https:\/\/doi.org/10.1016/j.neuroimage.2016.12.048.],
  [John, J. A., & Draper, N. R. (1980). An alternative family of transformations. Journal of the Royal Statistical Society. Series C (Applied Statistics), 29 (2), 190–197. https:\/\/www.jstor.org/stable/2986305.],
  [Lee, E., Duffy, W., Hadimani, R., Waris, M., Siddiqui, W., Islam, F., Rajamani, M., Nathan, R., & Jiles, D. (2016). Investigational effect of brain-scalp distance on the efficacy of Transcranial magnetic stimulation treatment in depression. IEEE Transactions on Magnetics, 52 (7), 1–4. https:\/\/doi.org/10.1109/TMAG.2015.2514158.],
  [Leuthardt, E. C., Schalk, G., Wolpaw, J. R., Ojemann, J. G., & Moran, D. W. (2004). A brain-computer interface using electrocorticographic signals in humans. Journal of Neural Engineering, 1 (2), 63–71. https:\/\/doi.org/10.1088/1741-2560/1/2/001.],
  [Makarov, S. N., Noetscher, G. M., Raij, T., & Nummenmaa, A. (2018a). A quasi-static boundary element approach with fast multipole acceleration for high-resolution bioelectromagnetic models. IEEE Transactions on Biomedical Engineering, 65 (12), 2675–2683. https:\/\/doi.org/10.1109/TBME.2018.2813261.],
  [Makarov, S. N., Noetscher, G. M., & Sundaram, P. (2018b). Microscopic and macroscopic response of a cortical neuron to an external electric field computed with the boundary element fast multipole method. bioRxiv Preprint Aug. 13, 2018; https:\/\/doi.org/10.1101/391060.],
  [Malmivuo, J., & Plonsey, R. (1995). Bioelectromagnetism. Principles and applications of bioelectric and biomagnetic fields. Oxford: Oxford University Press. Ch. 8. ISBN-10: 0195058232. Book],
  [Meijs, J. W., Weier, O. W., Peters, M. J., & van Oosterom, A. (1989). On the numerical accuracy of the boundary element method. IEEE Transactions on Biomedical Engineering, 36 (10), 1038–1049. https:\/\/doi.org/10.1109/10.40805.],
  [Murakami, S., & Okada, Y. (2015). Invariance in current dipole moment density across brain structures and species: Physiological constraint for neuroimaging. NeuroImage, 111, 49–58. https:\/\/doi.org/10.1016/j.neuroimage.2015.02.003.],
  [Murakami, S., & Okada, Y. (2006). Contributions of principal neocortical neurons to magnetoencephalography and electroencephalography signals. The Journal of Physiology, 575, 925–936. https:\/\/doi.org/10.1113/jphysiol.2006.105379.],
  [Nunes, P. L., & Srinivasan, R. (2006). Electric fields of the brain. The neurophysics of EEG (2nd ed.). Oxford: Oxford University Press. ISBN-10:019505038X. Book],
  [Oostenveld, R., Fries, P., Maris, E., & Schoffelen, J. M. (2011). FieldTrip: Open source software for advanced analysis of MEG, EEG, and invasive electrophysiological data. Computational Intelligence and Neuroscience, 2011, 156869. https:\/\/doi.org/10.1155/2011/156869.],
  [Parvizi, J., & Kastner, S. (2018). Promises and limitations of human intracranial electroencephalography. Nature Neuroscience, 21 (4), 474–483. https:\/\/doi.org/10.1038/s41593-018-0108-2.],
  [Piastra, M. C., Nüßing, A., Vorwerk, J., Bornfleth, H., Oostenveld, R., Engwer, C., & Wolters, C. H. (2018). The discontinuous galerkin finite element method for solving the MEG and the combined MEG/EEG forward problem. Frontiers in Neuroscience, 12 (Article 30), 1–18. https:\/\/doi.org/10.3389/fnins.2018.00030.],
  [Rokhlin, V. (1985). Rapid solution of integral equations of classical potential theory. Journal of Computational Physics, 60 (2), 187–207. https:\/\/doi.org/10.1016/0021-9991(85)90002-6.],
  [Sander, T. H., Preusser, J., Mhaskar, R., Kitching, J., Trahms, L., & Knappe, S. (2012). Magnetoencephalography with a chip-scale atomic magnetometer. Biomedical Optics Express, 3 (5), 981–990. https:\/\/doi.org/10.1364/BOE.3.000981.],
  [Schomer, D. L., & Lopes da Silva, F. H. (Eds.). (2017). Niedermeyer’s electroencephalography: Basic principles, clinical applications, and related fields (7th ed.). Oxford: Oxford University Press. ISBN-10: 0190228482.],
  [Semprini, M., Laffranchi, M., Sanguineti, V., Avanzino, L., De Icco, R., De Michieli, L., & Chiappalone, M. (2018). Technological approaches for neurorehabilitation: From robotic devices to brain stimulation and beyond. Frontiers in Neurology, 9, 212. https:\/\/doi.org/10.3389/fneur.2018.00212.],
  [Sherman, M. A., Lee, S., Law, R., Haegens, S., Thorn, C. A., Hämäläinen, M. S., Moore, C. I., & Jones, S. R. (2016). Neural mechanisms of transient neocortical beta rhythms: Converging evidence from humans, computational modeling, monkeys, and mice. Proceedings of the National Academy of Sciences of the United States of America, 113 (33), E4885–E4894. https:\/\/doi.org/10.1073/pnas.1604135113.],
  [Sundaram, P., Nummenmaa, A., Wells, W., Orbach, D., Orringer, D., Mulkern, R., & Okada, Y. (2016). Direct neural current imaging in an intact cerebellum with magnetic resonance imaging. NeuroImage, 132, 477–490. https:\/\/doi.org/10.1016/j.neuroimage.2016.01.059.],
  [Tadel, F., Baillet, S., Mosher, J. C., Pantazis, D., & Leahy, R. M. (2011). Brainstorm: A user-friendly application for MEG/EEG analysis. Computational Intelligence and Neuroscience, 2011, 879716. https:\/\/doi.org/10.1155/2011/879716.],
  [The Population Head Model Repository. (2017). IT’IS Foundation website. doi: https:\/\/doi.org/10.13099/VIP-PHM-V1.0. Retrieved from: https:\/\/www.itis.ethz.ch/virtual-population/regional-human-models/phm-repository/],
  [Van Essen, D. C., Ugurbil, K., Auerbach, E., Barch, D., Behrens, T. E., Bucholz, R., Chang, A., Chen, L., Corbetta, M., Curtiss, S. W., Della Penna, S., Feinberg, D., Glasser, M. F., Harel, N., Heath, A. C., Larson-Prior, L., Marcus, D., Michalareas, G., Moeller, S., Oostenveld, R., Petersen, S. E., Prior, F., Schlaggar, B. L., Smith, S. M., Snyder, A. Z., Xu, J., & Yacoub, E. (2012). The Human Connectome Project: A data acquisition perspective. NeuroImage, 62 (4), 2222–2231. https:\/\/doi.org/10.1016/j.neuroimage.2012.02.018.],
  [Vollmer, J., Mencl, R., & Müller, H. (1999a). Improved Laplacian smoothing of noisy surface meshes. Computer Graphics Forum, 18 (3), 131–138. https:\/\/doi.org/10.1111/1467-8659.00334.],
  [Vollmer, J., Mencl, R., & Müller, H. (1999b). Improved Laplacian smoothing of noisy surface meshes. EUROGRAPHICS ‘99. Brunet P., & Scopigno R. (Guest Editors), vol. 18. https:\/\/doi.org/10.1111/1467-8659.00334.],
  [Wolpaw, J. R., Birbaumer, N., McFarland, D. J., Pfurtscheller, G., & Vaughan, T. M. (2002). Brain-computer interfaces for communication and control. Clinical Neurophysiology, 113 (6), 767–791.],
  [Wolters, C., Koestler, H., Moeller, C., Haerdtlein, J., Grasedyck, L., & Hackbusch, W. (2007). Numerical mathematics of the subtraction method for the modeling of a current dipole in EEG source reconstruction using finite element head models. SIAM Journal on Scientific Computing, 30 (1), 24–45. https:\/\/doi.org/10.1137/060659053.],
  [Xu, W., de Carvalho, F., & Jackson, A. (2019). Sequential neural activity in primary motor cortex during sleep. Journal of Neuroscience pii: 1408–18. https:\/\/doi.org/10.1523/JNEUROSCI.1408-18.2019.],
  [Zátonyi, A., Fedor, F., Borhegyi, Z., & Fekete, Z. (2018). In vitro and in vivo stability of black-platinum coatings on flexible, polymer microECoG arrays. Journal of Neural Engineering, 15 (5), 054003. https:\/\/doi.org/10.1088/1741-2552/aacf71.]))
