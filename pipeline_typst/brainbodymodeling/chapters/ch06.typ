#import "../template.typ": *

= 第 6 章　结合纤维束成像分析的脑刺激计算模型

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Stefanie Riel、Mohammad Bashiri、Werner Hemmert、Siwei Bai]]

== 1　引言

计算头部模型已广泛用于电生理学研究中，以定位脑电图 (EEG) 分析中的偶极源，并研究脑刺激（例如电惊厥治疗 (ECT)）中的电流分布情况。他们已经能够提供无法从实验或成像研究中获得或难以获得的有用信息\[1\]。然而，这些头部模型大多数是体积导体模型，其中神经元的电活动被假设为空间固定的并且时间上独立于其他来源产生的活动。事实上，大脑是一个耦合网络系统，通过突触输入不断地相互交互，电信号在神经元内传播。因此，为了利用头部模型更好地理解大脑刺激的机制，无法模拟主动膜动力学的被动模型的实用性有限。白等人。提出了一种有限元（FE）全头部模型，结合了基于 Hodgkin-Huxley 的大脑连续兴奋神经描述，能够模拟 ECT 直接引起的大脑激活的动态变化 \[2\]。然而，计算过程相当漫长。此外，模型中的细胞内电位被假设为与远程固定电位电阻相关，其生理意义在现实中很难找到。这种限制还导致大脑中神经网络兴奋传播的缺失（癫痫发作）。McIntyre 的团队多年来引入了丘脑底核 (STN) 附近的白质 (WM) 纤维的表示，并结合了深部脑刺激 (DBS) 的体积导体模型 \[3, 4\]。在有限元求解器计算出 DBS 装置感应的电势后，使用基于沿每个轴突长度的插值电势分布的 Hodgkin-Huxley 型模型求解神经元中的时间依赖性跨膜电势。该模型能够预测STN神经元和内囊纤维的激活，并且激活程度与动物实验数据吻合良好\[3\]。本章介绍了实现人体头部计算建模所需的步骤，包括白质纤维束成像分析，以确定两种规定的 ECT 设置的电压、电场和激活函数分布。神经激活通过神经激活函数进行分析，神经激活函数又通过电势的二阶空间导数进行近似，假设轴突直径、轴浆电阻率和容量恒定。

== 2　方法

为了评估沿神经纤维的电场和神经激活功能，将脑电刺激的 FE 体积导体模型（本例中为 ECT）与大脑的白质纤维束成像模型相结合。图 1 详细介绍了脑电刺激组合纤维束成像分析的所有必要步骤。

#figimg("1", [流程图描述了生成有限元体积导体模型和头部白质纤维束成像的工作流程。电场和激活函数的信息可以通过沿纤维的电压空间导数的数值近似来计算，而空间导数又可以通过结合有限元头部模型和纤维束图来提取], "figures/ch06_fig1.jpg", width: 84%)

=== 2.1　图像预处理

FE 体积导体模型和白质纤维束成像模型均根据同一受试者的磁共振图像 (MRI) 数据重建。MRI 数据取自 NIH 人类连接组计划 (HCP) 提供的受试者 MGH1010（性别：女性，年龄：25-29）\[5\]。该数据集包括结构 T1 加权扫描、高分辨率 T2 加权扫描和一组高分辨率、高 b 值扩散加权 (DWI) 扫描。HCP 提供的这些 MR 扫描已经过预处理，因此消除了由涡流、梯度非线性和运动引起的图像失真/伪影电流 \[6\]。为了确保单独获取的图像数据集具有相同的参考系，有必要进行图像配准。使用三线性插值将分辨率为 1 mm 的结构图像数据重新采样至分辨率为 1.5 mm，以匹配 DWI 数据的尺寸。随后，在固定DWI数据和浮动T1加权图像之间进行六自由度刚体配准。由于转换是对结构数据（与 DWI 数据对齐）进行的，因此无需进一步处理辅助扩散数据（DWI 扫描的梯度表）。这些操作是使用 FMRIB 软件库 (FSL) 中提供的 FLIRT（FMRIB 的线性图像配准工具）来实现的，该软件库由牛津脑功能 MRI 中心开发 (https:\/\/fsl.fmrib.ox.ac.uk/fsl/fslwiki/FLIRT) \[7,8,9\]。

=== 2.2　白质纤维束成像

白质由有髓神经元束组成，将大脑的不同部分互连起来。这种神经纤维网络导致大脑内水分子的高度各向异性扩散行为。沿着纤维的扩散比沿着横向的扩散要高\[10\]。DWI 扫描利用了这一特性，在图像采集过程中在不同方向上施加磁梯度，从而对图像数据中每个梯度方向的扩散敏感度进行编码。白质纤维的电导率也发现了类似的各向异性行为，并且电导率和水扩散之间的线性关系已得到实验验证\[11, 12\]。因此，利用解剖学约束的纤维束成像技术，我们从 DWI 数据中提取了神经纤维的几何模型，该模型提供了有关白质纤维轨迹的信息。包含大脑结构组成信息的结构 T1 加权 MRI 数据用于确定每根纤维的起点和终点。

==== 2.2.1　图像分割

为了采用纤维束成像的解剖学约束，首先对结构数据进行分段。通常使用 T1 加权图像数据，因为它提供了头部结构之间的良好对比度，尤其是灰质和白质之间的对比度 \[13\]。图像分割分两个步骤进行：大脑提取和脑组织分割。大脑提取程序是在 FSL 大脑提取工具 (BET) (https:\/\/fsl.fmrib.ox.ac.uk/fsl/fslwiki/BET/UserGuide) 中实施的。使用结构图像的强度直方图来找到区分大脑区域和非大脑区域的阈值。球面的三角形镶嵌被初始化并迭代变形——基于大脑/非大脑强度阈值——以包裹整个大脑体积\[14\]。然后将提取的脑体积分割为皮质灰质、皮质下灰质、白质、脑脊液和病理组织。该过程在 FLS 自动分割工具中执行：FAST (https:\/\/fsl.fmrib.ox.ac.uk/fsl/fslwiki/FAST) 和 FIRST (https:\/\/fsl.fmrib.ox.ac.uk/fsl/fslwiki/FIRST)。FSL FAST 利用隐马尔可夫随机场方法对灰质、白质和脑脊液进行分类\[15\]。由于对比度较差，基于强度的分割程序无法分割皮质下灰质，但利用皮质下灰质的先验知识的 FSL FIRST 改进了分割结果\[16\]。

==== 2.2.2　纤维取向分布

每个白质纤维束成像的基础是从 DWI 数据中识别纤维方向。纤维取向分布 (FOD) 保存有关每个体素内某些纤维方向的概率的信息。(θ, phi) 方向上的测量信号 S (θ, phi) 通过满足以下条件的轴对称响应函数 R (θ) 与 FOD 相关联：

#eq("1", $ bold(S) (theta  \,  phi.alt) = bold(F O D) (theta  \,  phi.alt) times.o bold(R) (theta) $)

其中 R (θ) 对包含单个相干定向纤维群的体素的预期信号进行建模。

FOD 是通过使用球面谐波和旋转谐波进行约束球面反卷积获得的，这些谐波在球面和纯旋转空间上形成了完整的正交基函数集。然后对正纤维方向施加约束\[17,18,19\]。该过程在 MRtrix3 软件包 (https:\/\/www.mrtrix.org/) 中执行，该软件包提供了 DWI 数据分析工具 \[20\]。

==== 2.2.3　解剖学约束的纤维束成像

FOD 估计白质纤维沿给定方向排列的概率。当从 FOD 导出概率密度函数 (PDF) 时，可以构建神经纤维的轨迹。

纤维束追踪法首先将种子随机散布在规定的播种区域内。从每个种子点，通过对 FOD 的二阶积分导出的 PDF 进行随机采样来计算步骤的方向 \[21\]。步长是预先定义的。两点之间的连接不是沿着步长定义的直线段步进，而是通过固定长度（步长）的圆弧实现，与当前点处的电流跟踪方向相切。每条路径的概率被计算为每个无穷小步骤的联合概率，从而组成路径。该联合概率通过计算 FOD 幅度的乘积来近似，该乘积在沿路径切线的四个点（在圆弧段上）进行评估。PDF 的采样是使用拒绝采样（一种简单的蒙特卡罗方法）实现的。流线是通过沿着由步长大小、从 PDF 导出的方向以及流线最大曲率约束确定的路径迭代生成的。重复该过程直到满足停止标准。

由于重建的流线代表连接空间上遥远的灰质区域的白质纤维，因此起点和终点应该出现在灰质内。一些纤维可能会投射到脊髓，但纤维永远不应终止于白质或充满液体的区域内。该先验信息用于定义播种区域并得出终止标准。仅接受起始和终止于皮质或皮质下灰质内的纤维。终止于充满液体的区域或白质内部的纤维被拒绝\[22\]。

由于重建流线的密度不一定代表解剖连接的真实密度，因此原始束图需要滤波器。为了找到与扩散信号最匹配的流线子集，使用了球形反卷积通知过滤程序\[23\]。FOD 与 DWI 信号和体积像素内的纤维体积成正比。首先使用单位半球的一大组基本方向对 FOD 进行采样。然后将采样的 FOD 分割成代表 FOD 峰值方向的各个波瓣。随后将纤维束图映射到 DWI 扫描的体素网格，并针对每个体素生成 FOD 波瓣查找表。每个体素内的流线被分配给一个叶。对于每个体素，特定方向（单位长度）的流线数量需要匹配 FOD 峰值方向的幅度。因此，引入了基于所有体素上的 FOD 波瓣振幅和总轨迹密度的代价函数，并通过从轨迹图中删除单个流线来最小化该代价函数。表 1 列出了纤维束图和输入设置的主要特征。

#tab("1", [概率纤维束成像参数], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  [步长],
  [0.75毫米],
  [最大曲率],
  [15°],
  [播种面积],
  [灰质-白质界面],
  [最大。种子数],
  [500,000,000],
  [流线数量（原始束图）],
  [500,000],
  [流线数（过滤后）],
  [207,485],
  [流线长度],
  [3–150 毫米],
  [轨道终止],
  [解剖学限制],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

==== 2.2.4　后处理

在将白质几何形状与体积导体有限元模型结合之前，还需要两个处理步骤：模型简化和纤维平滑。过滤后的纤维束图仍包含超过 200,000 条直径为 3 至 150 毫米的白质纤维。为了优化初步分析的计算时间，减少了纤维束图中的纤维总数。图 2 显示了 1000、2000、5000 和 10,000 根 50 至 150 毫米纤维的白质纤维束图。虽然 1000 条流线对于对激活功能进行适当的目视检查来说显得过于稀疏，但 2000 条及更多纤维以足够的密度覆盖了整个大脑体积。为了限制计算费用，选择了 2000 根纤维的白质模型。提取的流线并不遵循平滑的轨迹，因为纤维束成像算法允许在每一步之后方向突然改变（在纤维曲率约束内）。为了降低由于空间不连续性而导致潜在错误和噪声的风险，对每条流线的轨迹进行平滑处理并随后进行过采样。使用三次样条来拟合分别穿过流线上所有提供的点的所有三个维度的流线数据。每条流线均按 10 倍进行过采样，增加了点数并将步长从 0.75 毫米减小到 0.075 毫米。这是使用 Python SciPy 包 (https:\/\/www.scipy.org/) 提供的单变量样条插值函数完成的。

#figimg("2", [不同流线数的纤维束成像模型], "figures/ch06_fig2.jpg", width: 62%)

=== 2.3　ECT脑刺激的有限元分析

为了模拟通过 ECT 引入头部的势场，根据结构 MRI 数据生成了头部的体积有限元模型。这包括图像分割、有限元网格生成、电气属性设置以及最终在数值解算器中运行模拟。本研究模拟了两种不同的 ECT 电极放置方式，并为白质室选择了三种不同的电导率设置。ECT脑刺激的有限元分析基于Bai等人的研究。\[25\]。

==== 2.3.1　有限元模型重建

结构 T1 加权 MRI 数据用于重建 FE 头部模型。对结构数据进行对比度和边缘增强后，使用医学图像处理开源软件平台 3D Slicer (https:\/\/www.slicer.org/) 对头皮、颅骨、鼻旁窦、脑脊液、灰质和白质进行分割。每个组织区室都分配有一个标签图，该标签图使用从直方图导出的范围，代表所需组织类型的灰度级。通过在单个切片上设置阈值来选择所需的组织，然后使用画笔手动修改和纠正选择。在图像体积的每第二个或第三个切片上重复此过程，并通过使用三线性插值自动连接稀疏的轮廓集来创建完整的分割。然后再次使用画笔进一步修改组织图，直到达到所需的精度。由于为了保持受试者身份的匿名性，受试者的面部被从图像中移除，因此使用光滑的表面来代替头部模型的面部。对于每个组织隔室，在 3D Slicer 中生成表面三角形网格。为了提高网格质量和平滑度，将头部模型的表面网格导入到 Geomagic Wrap（3D Systems，美国）中。去除非流形边缘，分割自相交三角形，减少边缘折痕，平滑尖峰，并修复现有孔。然后将处理后的表面网格传输到 ANSYS ICEM CFD（ANSYS，美国）以创建体积网格。定义了隔室之间相交处和所需电极接触位置处的边缘，并生成了具有适当网格划分和粗化参数的四面体体积网格。为了计算电压数据，最终的体积网格（包含大约 50 万个四面体单元）被导出到跨平台有限元求解器 COMSOL Multiphysics（瑞典 COMSOL Inc.）。

==== 2.3.2　组织电导率

为了计算 ECT 感应的势场，需要将电特性分配给体积头部模型的不同组织隔室。除白质室外，头部模型的所有部分均被认为是电均匀且各向同性的。表 2 列出了头皮、颅骨、鼻窦、脑脊液和灰质的电导率值。模拟了三种不同的白质电导率设置，标记为 G、GW 和各向异性，以比较其对电位分布以及导出的电场和激活功能的影响：

#glist(
  [G：各向同性灰质电导率（0.31 S/m）],
  [GW：各向同性电导率（0.14 S/m）],
  [Anisotropic：基于电导率张量的各向异性电导率 \[26, 27\]])

#tab("2", [头部模型中所有组织隔室的电导率 \[25\]], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[结构]], [#strong[电导率（S/m）]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [头皮],
  [0.41],
  [颅骨、致密骨],
  [0.06],
  [颅骨、松质骨],
  [0.028],
  [鼻旁窦],
  [0],
  [脑脊液],
  [1.79],
  [灰质],
  [0.31],
  [白质（各向同性）],
  [0.14],
  [白质（各向异性）],
  [0.065（纤维横向） 0.65（纤维纵向）],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

==== 2.3.3　白质电导率各向异性

电导率张量和水扩散张量之间的线性关系意味着两者具有相同的特征向量 \[11, 12\]。使用 FSL DTIFIT (https:\/\/fsl.fmrib.ox.ac.uk/fsl/fslwiki/FDT) 中实现的 DWI 数据的扩散张量拟合算法提取水扩散张量。白质有限元的电导率张量 σ #sub[C] 建模为

#eq("2", $ sigma_C = bold(E)_(bold(N)) italic("diag") (sigma_C^(l o n g)  \,  sigma_C^(t r a n s)  \,  sigma_C^(t r a n s)) bold(E)_(bold(N))^T $)

其中 E #sub[N] 是扩散张量的归一化特征向量的正交矩阵。$sigma_C^(l o n g)$ 和 $sigma_C^(t r a n s)$ 是平行和垂直于纤维方向的特征值，且 $sigma_C^(t r a n s)$ ≤ $sigma_C^(l o n g)$ \[27\]。电导率张量的特征值是使用 Wolters 等人提出的体积约束来确定的。\[26\]。为了确保仅考虑具有高水平各向异性的白质体素来计算电导率张量，使用从扩散张量导出的分数各向异性（FA）。具有低 FA 值（通常 FA \< 0.45）的区域（表明局部各向异性较低）已从张量分析中删除。

==== 2.3.4　ECT 脑刺激设置

在生物电磁学领域，由于生物电事件的频率较低，生物组织通常被视为体积导体，其中电阻抗的电容性和电感性分量被忽略\[28\]。因此，所有头部隔室均被公式化为无源体积导体，并且通过求解拉普拉斯方程获得 ECT 产生的电势

#eq("3", $ nabla bullet (- bold(sigma)_(bold(C)) nabla V) = 0  \,  $)

其中 V 是电势，σ #sub[C] 是电导率张量。ECT 电极被定义为头皮上半径为 2.5 cm 的圆形边界。通过刺激电极传递 800 mA 的刺激。模拟两个双极 ECT 电极放置，如图 3 所示：

#figimg("3", [双颞叶 (a) 和右单侧 (b) ECT 电极放置示意图。（图片改编自\[24\]）], "figures/ch06_fig3.svg", width: 84%)

#glist(
  [双颞侧（A）：两个电极均放置在外耳道与同侧眼侧角连线中点上方 3 cm 处，刺激电极位于右侧，返回电极位于左侧。],
  [右单侧（B）：刺激电极放置在右外耳道与右眼侧角连线中点上方 3 cm 处，返回电极放置在头顶右侧。])

此外，刺激电极的恒定电流密度 J #sub[n] 定义为

#eq("4", $ integral_(S_E) J_n d S = I_S $)

其中 S #sub[E] 是电极面积，I #sub[S] 是 800 mA 恒定直流电平下施加的刺激电流。所有外部边界都被指定为电绝缘体，并且假设所有内部边界上都有连续的电流密度。

=== 2.4　模型组合

建立两个模型后，FE 体积导体模型（求解给定电极放置的头部内的电位分布）可以与白质纤维束成像模型结合起来。对于每个白质纤维电导率设置和 ECT 电极位置，纤维束图中沿纤维的电压数据均从 COMSOL 模型导出。对于与有限元网格点不重合的纤维坐标，使用三线性插值。为了研究神经激活，神经激活函数

#eq("5", $ f_A = frac(1, r_(a x) c_m) frac(partial^2 V, partial x^2) $)

进行了评估，将激活与沿纤维的电势的二阶空间导数联系起来\[29\]。在等式中。(5)、r #sub[ax] 是由纤维直径和轴浆电阻率决定的轴突电阻，c #sub[m] 是纤维的容量。本章中的激活函数由电势的二阶空间导数近似，假设 r #sub[ax] 和 c #sub[m] 恒定。

电场 (EF) E = − ∇ V 是沿光纤的电势的负一阶空间导数。一阶空间导数 $frac(partial V, partial x)$ 通过中心差分来近似：

#eq("6", $ V_k^(prime) = - bold(E)_k approx frac(V_(k+1) - V_(k-1), |r_(k+1,k)| + |r_(k,k-1)|) $)

其中 k 代表单根光纤上的第 k 个节点，$V'_k$ 是 V 在第 k 个节点处的一阶空间导数，| r #sub[k + 1, k] |和 ∣ r #sub[k, k − 1] ∣ 分别是第 (k + 1) 个和第 k 个节点之间以及第 k 和第 (k − 1) 个节点之间的距离。沿光纤 $frac(partial^2 V, partial x^2)$ 的二阶空间导数通过电场的中心差分法进行近似，使得

#eq("7", $ V_k^('') approx frac(frac(V_(k + 1) - V_k, divides r_(k + 1  \,  k) divides) - frac(V_k - V_(k - 1), divides r_(k  \,  k - 1) divides), frac(divides r_(k + 1  \,  k - 1) divides, 2)) $)

== 3　结果

=== 3.1　白质纤维束成像模型

最终的神经纤维模型（如图 4 所示）由 2000 根长度在 50 至 150 毫米之间的单独纤维组成。每根纤维的空间采样为 0.075 mm，每根纤维都遵循灰质内起始和终止的解剖学边界条件。纤维被手动分类为连合纤维（红色，连接两个半球）、投射纤维（蓝色，连接大脑和脊髓）和关联纤维（绿色，连接同一半球内的大脑区域）。连接小脑两个半球（红色）的脑桥纤维仅标记出一小部分纤维。该模型包含 58% 的联合纤维、24% 的连合纤维（包括脑桥纤维）和 18% 的投射纤维。

#figimg("4", [最终神经纤维模型包含 2000 根长度在 50 至 150 毫米之间的纤维。红色纤维是连合纤维，连接左右半球；蓝色纤维是投射纤维，向下投射到脊髓；绿色是连接同一半球内大脑区域的关联纤维], "figures/ch06_fig4.jpg", width: 84%)

=== 3.2　三种白质电导率设置的电场和激活函数

图 5 显示了双颞叶和右单侧电极放置的电位分布以及沿纤维的电场和激活函数的近似值。白质三种不同电导率设置的比较表明，白质各向异性的结合导致电位分布的范围更宽和更大的不均匀性。与两种各向同性电导率设置相比，非均匀电位分布还导致一阶和二阶空间导数的振幅更高且分布更独特。此外，在具有各向异性白质电导率的模型中，对深部大脑结构的影响最为明显。

#figimg("5", [使用三种不同的白质电导率设置，双颞（左）和右单侧（右）电极放置的电位以及沿着纤维的电位的一阶和二阶空间导数。在“G”中，白质电导率被赋予与灰质相同的值（0.31 S/m）；在“GW”中，白质电导率的各向同性值为 0.14 S/m；在“各向异性”中，白质纤维电导率是从纤维取向分布导出的各向异性电导率张量], "figures/ch06_fig5.jpg", width: 84%)

=== 3.3　白质激活

图 6 显示了各向异性双颞 ECT 模型中单个连合纤维的电势以及沿纤维的电势的一阶和二阶空间导数。高电位值出现在纤维的左侧，即左半球。纤维从右半球开始陡峭地下降到胼胝体，在那里它几乎平行，然后上下转动。对称的电极放置导致从右半球到左半球的强电位梯度。给定纤维的轨迹，一阶空间导数中出现两个峰值，导致纤维的开头和结尾处有较高的二阶空间导数。当穿过胼胝体时，电场几乎恒定，因此导致激活函数的近似值接近于零。图 7 显示了具有各向异性白质电导率的两个 ECT 模型的二阶空间导数的四个视图。对于双颞叶电极放置，穿过两个半球的额叶、颞叶和顶叶的关联纤维表现出更高的激活概率。对于右侧单侧电极放置，激活更有可能从右半球、胼胝体压部以及在额叶后部与顶叶和颞叶之间传播的关联纤维之间开始。

#figimg("6", [在各向异性双颞 ECT 模型中，沿着从右半球到达左半球的单一流线的电势（左上）、电势的一阶空间导数（左中）和二阶空间导数（左下）。纤维轨迹在纤维图中用红色表示（右）], "figures/ch06_fig6.svg", width: 84%)

#figimg("7", [具有各向异性白质电导率的双颞（上）和右单侧（下）ECT 头部模型的二阶空间导数沿纤维的三个投影], "figures/ch06_fig7.jpg", width: 84%)

== 4　讨论

本章介绍了一项研究，首次在 ECT 的 FE 模型中使用白质纤维束成像分析，该模型可应用于其他类型的脑刺激模型。事实上，大脑是由灰质中紧密的神经元胞体及其在白质中连接其他神经元的延伸部分（轴突）组成。根据神经元外部刺激理论\[29\]，同质轴突的神经元兴奋可以用电位V的二阶空间导数来表示，即电场沿轴突的负导数。同质轴突的假设仅在白质中有效。在细胞胞体所在的灰质中，胞体轴突直径的变化违反了这一条件，必须评估神经元的精确电解剖学以及细胞外电位 V 的变化。因此，我们将纤维束成像分析与体积导体模型结合起来，并得出白质中轴突最有可能被 ECT 激活的大脑位置。然而应该注意的是，只有通过包含神经元电缆模型才能对激活模式进行更准确的分析。此外，添加电缆模型还可以用于模拟激活的传播，例如癫痫发作。然而，由于大脑不同功能区域的神经元被发现具有不同的几何和离子通道特性，因此在整个大脑中整合电缆模型可能是一项具有挑战性且计算成本高昂的任务。

为了避免在计算 V 沿轴突路径的二阶导数时出现较大的数值误差，有必要平滑轴突的路径并将电位数据小心地插值到纤维轨迹上。纤维束成像的目的是大规模研究电信号沿纤维的分布。因此，正确表示大脑内所有类型的白质纤维非常重要。然而，对于这项初步研究，在选择长纤维的下采样过程之后，并没有很好地呈现神经通路的全部种类，特别是短投影纤维。尽管如此，对过滤后的纤维束图的仔细检查显示出连接两个半球以及大脑与脑干和小脑的主要纤维的良好表征。此外，还证实纤维不会穿过充满液体的区域，并且每根纤维在灰质内开始和结束。

== 参考文献

#reflist((
  [Bai, S., Loo, C., & Dokos, S. (2013). A review of computational models of transcranial electrical stimulation. Critical Reviews in Biomedical Engineering, 41 (1), 21–35.],
  [Bai, S., Loo, C., Al Abed, A., & Dokos, S. (2012). A computational model of direct brain excitation induced by electroconvulsive therapy: Comparison among three conventional electrode placements. Brain Stimulation, 5 (3), 408–421.],
  [Butson, C. R., & McIntyre, C. C. (2006). Role of electrode design on the volume of tissue activated during deep brain stimulation. Journal of Neural Engineering, 3, 1–8.],
  [Gunalan, K., et al. (2017). Creating and parameterizing patient-specific deep brain stimulation pathway-activation models using the hyperdirect pathway as an example. PLoS One, 7, e0176132.],
  [Fan, Q., et al. (2016). MGH-USC Human Connectome Project datasets with ultra-high b-value diffusion MRI. NeuroImage, 124, 1108–1114.],
  [Fan, Q., et al. (2014). Investigating the capability to resolve complex white matter structures with high b-value diffusion magnetic resonance imaging on the MGH-USC Connectom scanner. Brain Connectivity, 4, 718–726.],
  [Jenkinson, M., Bannister, P., Brady, M., & Smith, S. (2002, October). Improved optimization for the robust and accurate linear registration and motion correction of brain images. NeuroImage, 17 (2), 825–841.],
  [Jenkinson, M., & Smith, S. (2001, June). A global optimisation method for robust affine registration of brain images. Medical Image Analysis, 5 (2), 143–156.],
  [Greve, D. N., & Fischl, B. (2009). Accurate and robust brain image alignment using boundary-based registration. NeuroImage, 48, 63–72.],
  [Bai, S., Loo, C., Geng, G., & Dokos, S. (2011). Effect of white matter anisotropy in modeling electroconvulsive therapy. Conference Proceedings: Annual International Conference of the IEEE Engineering in Medicine and Biology Society, 2011, 5492–5495.],
  [Tuch, D. S., Wedeen, V. J., Dale, A. M., George, J. S., & Belliveau, J. W. (2001). Conductivity tensor mapping of the human brain using diffusion tensor MRI. Proceedings of the National Academy of Sciences of the United States of America, 98, 11697–11701.],
  [Lee, S., Cho, M., Kim, T., Kim, I., & Oh, S. (2006). Electrical conductivity estimation from diffusion tensor and T2: A silk yarn phantom study. Proceedings of the 14th Science Meeteeting International Society for Magnetic Resonance in Medicine, 14, 3034.],
  [Ahmad Bakir, A., Bai, S., Lovell, N. H., Martin, D., Loo, C., & Dokos, S. (2019). Finite element modelling framework for electroconvulsive therapy and other transcranial stimulations. In Brain and human body modeling. Cham: Springer.],
  [Smith, S. M. (2002). Fast robust automated brain extraction. Human Brain Mapping, 17, 143–155.],
  [Zhang, Y., Brady, M., & Smith, S. (2001). Segmentation of brain MR images through a hidden Markov random field model and the expectation-maximization algorithm. IEEE Transactions on Medical Imaging, 20, 45–57.],
  [Patenaude, B., Smith, S. M., Kennedy, D. N., & Jenkinson, M. (2011). A Bayesian model of shape and appearance for subcortical brain segmentation. NeuroImage, 56, 907–922.],
  [Tournier, J. D., Calamante, F., Gadian, D. G., & Connelly, A. (2004). Direct estimation of the fiber orientation density function from diffusion-weighted MRI data using spherical deconvolution. NeuroImage, 23, 1176–1185.],
  [Tournier, J. D., Calamante, F., & Connelly, A. (2007). Robust determination of the fibre orientation distribution in diffusion MRI: Non-negativity constrained super-resolved spherical deconvolution. NeuroImage, 35, 1459–1472.],
  [Jeurissen, B., Tournier, J. D., Dhollander, T., Connelly, A., & Sijbers, J. (2014). Multi-tissue constrained spherical deconvolution for improved analysis of multi-shell diffusion MRI data. NeuroImage, 103, 411–426.],
  [Tournier, J.-D., et al. (2019). MRtrix3: A fast, flexible and open software framework for medical image processing and visualisation. NeuroImage, 202, 116137.],
  [Tournier, J.-D., Connelly, A., & Calamante, F. (2010). Improved probabilistic streamlines tractography by 2nd order integration over fibre orientation distributions. Proc. Intl. Soc. Mag. Reson. Med. (ISMRM). 1670.],
  [Smith, R. E., Tournier, J. D., Calamante, F., & Connelly, A. (2012). Anatomically-constrained tractography: Improved diffusion MRI streamlines tractography through effective use of anatomical information. NeuroImage, 62, 1924–1938.],
  [Smith, R. E., Tournier, J. D., Calamante, F., & Connelly, A. (2013). SIFT: Spherical-deconvolution informed filtering of tractograms. NeuroImage, 67, 298–312.],
  [McNally, K. A., & Blumenfeld, H. (2004, February). Focal network involvement in generalized seizures: New insights from electroconvulsive therapy. Epilepsy & Behavior, 5 (1), 3–12.],
  [Bai, S., Dokos, S., Ho, K. A., & Loo, C. (2014). A computational modelling study of transcranial direct current stimulation montages used in depression. NeuroImage, 87, 332–344.],
  [Wolters, C. H., Anwander, A., Tricoche, X., Weinstein, D., Koch, M. A., & MacLeod, R. S. (2006). Influence of tissue conductivity anisotropy on EEG/MEG field and return current computation in a realistic head model: A simulation and visualization study using high-resolution finite element modeling. NeuroImage, 30, 813–826.],
  [Shimony, J. S., et al. (1999). Quantitative diffusion-tensor anisotropy brain MR imaging: Normative human data and anatomic analysis. Radiology, 212, 770–784.],
  [Malmivuo, J., & Plonsey, R. (2012). Bioelectromagnetism: Principles and applications of bioelectric and biomagnetic fields. New York: Oxford University Press.],
  [Rattay, F. (1986). Analysis of Models for External Stimulation of Axons. IEEE Transactions on Biomedical Engineering, BME-33, 974–977.]))
