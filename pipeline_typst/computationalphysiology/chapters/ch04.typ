#import "../template.typ": *

#h1[第 4 章　经心电图的胎儿缺血无创检测]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 10.6pt, fill: luma(35))[Álvaro José Bocanegra Pérez, Matthew J. Magoon, Manisha Sahota, Leonie Schicketanz, Julie J. Uv, Patrick M. Boyle, Hermenegild J. Arevalo]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.4pt, fill: luma(75))
    #set par(leading: 0.66em, spacing: 0.24em)
    Álvaro José Bocanegra Pérez：西班牙庞培法布拉大学生理与生物医学传感研究组（Physense）；Matthew J. Magoon：美国华盛顿大学生物工程系；\
    Manisha Sahota：英国伦敦国王学院生物医学工程系；Leonie Schicketanz：德国卡尔斯鲁厄理工学院生物医学工程研究所；\
    Julie J. Uv、Hermenegild J. Arevalo：挪威 Simula 研究实验室计算生理学系；\
    Patrick M. Boyle：美国华盛顿大学生物工程系、干细胞与再生医学研究所及心血管生物学中心。\
    通讯作者：Hermenegild J. Arevalo（#link("mailto:hermenegild@simula.no")[#text("hermenegild@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　妊娠期间，需要临床干预的胎儿窘迫难以被准确监测和诊断，因此需要技术进步来为患者及其医护团队提供清晰的信息。无创胎儿心电图（NI-fECG）监测可能有助于更早、更可靠地检测由缺氧引起的全心缺血。然而，相对于母体心跳，胎儿心跳的信噪比较低，仍然是一个挑战。为了实现 NI-fECG 中缺血的可靠识别，我们提出一种将孕妇躯干仿真与无监督机器学习方法相结合的方法。模型中引入了三个阶段的胎儿心脏缺血：无（健康）、中度和重度。对每种情况，使用标准 12 导联加 3 个额外腹部导联仿真心电图（ECG）。采用 $k$-均值聚类的无监督多核学习（MKL）识别出与胎儿心脏缺血一致的变化，尽管存在来自母体心脏的噪声。因此，在这项早期概念验证研究中，我们的结果表明 NI-fECG 可能提供一种检测全心缺血的手段。
]

== 4.1　引言

临床实践中监测胎儿窘迫最常用的技术是单探头手持式多普勒超声或胎心监护（CTG），它们提供有关胎心率（FHR）的信息。然而，多普勒超声技术无法提供胎心率变异性（FHRV）的估计，且 FHR 估计的准确性在技术上受到低采样频率以及与胎儿心脏对齐不精确等因素的限制。由于 FHR 监测缺乏稳健性，剖宫产常常在缺乏减少不良长期新生儿结局证据的情况下进行 [1]。

近期研究凸显了胎儿心电图（fECG）在提供更可靠胎儿窘迫评估方面的潜力。目前，fECG 通过直接附着于胎儿头皮的头皮电极获取 [2]。由于该过程是有创的且需要破膜，因此并非常规开展。无创胎儿心电图（NI-fECG）为持续的宫内胎儿监测提供了一种替代方法，对母体和胎儿的风险可忽略不计，因为它只需在母体皮肤上放置皮肤接触电极即可获取胎儿心脏活动的信息 [3]。在临床实践中，常规分析 ECG 波形以提供成人心脏功能的信息。然而，由于 NI-fECG 采集方案缺乏标准化，以及腹部 ECG 中信噪比低（原因是母体心脏信号干扰、胎儿心肌体积小以及母体和胎儿运动伪影），NI-fECG 的解释更具挑战性 [4]。

因此，需要复杂的后处理技术来从腹部信号混合中提取 NI-fECG。常见的 NI-fECG 提取技术包括自适应滤波 [5, 6, 7, 8, 9]、Kalman 滤波 [10, 11, 12] 和小波变换 [13, 14]。此外，盲源分离是一种利用主成分分析（PCA）和独立成分分析（ICA）来分离腹部 ECG 中独立信号混合的技术 [15, 16, 17]。其他 NI-fECG 提取技术包括模板减法，即利用从腹部信号估计的母体 QRS 波群生成合成母体 ECG 模板，再将其减去 [18, 19, 20, 21, 22, 23]。虽然这些技术对单通道 ECG 去噪有效，但 NI-fECG 提取技术在很大程度上受到精确检测母体 QRS 波群需要的限制，而在母体与胎儿 R 波在时间上重叠的情况下，这一检测颇具挑战 [24]。

深度神经网络近期作为 NI-fECG 提取的替代方法出现 [25]，若干研究提出了深度卷积编码器—解码器网络实现，从腹部信号混合中提取 NI-fECG [26, 27, 28, 29]。然而，这类基于深度学习的方法存在许多挑战。这些挑战包括：由于 NI-fECG 显著弱于母体 ECG，训练模型直接提取 NI-fECG 存在困难；以及提取出的 NI-fECG 被残留的母体 ECG 污染，使得 P 波和 T 波的识别具有挑战性。此外，缺乏可用于评估 NI-fECG 提取算法的金标准训练数据和 NI-fECG 数据库，可能妨碍模型的稳健性和泛化性能 [30]。

通过人工智能分析 ECG 信号的另一种方法是无监督机器学习，它能够分析数据的自然分布。由于数据集的复杂性，无监督机器学习通常与降维技术结合使用，从而在保留所提供信息的同时减少输入集合的维数。主成分分析（PCA）是最常用的降维技术 [31]。然而，在处理临床数据时，它可能不够充分，因为它是单变量且线性的。其他技术，例如多核学习（MKL），已被用作多元和非线性的替代方法来分析生物信号 [32, 33, 34]。

在临床实践中，常规监测成人 12 导联 ECG 中的 ST 段以诊断心肌缺血 [35]。ST 段分析还被确定为缺氧所致胎儿窘迫的标志物 [36, 37]。然而，胎儿 ST 分析的应用仍然有限，因为目前它通过有创胎儿头皮电极进行。值得注意的是，Clifford 等人比较了从胎儿头皮电极数据和非侵入性腹部电极得到的 FHR 与 ST 偏移，强调了它们的临床相似性 [38]。这为利用计算心脏电生理学获取合成 NI-fECG 并开发机器学习技术以增强对指示胎儿缺血的 ST 段偏移的检测提供了机会，从而可能改善关于何时进行剖宫产以优化母体和胎儿结局的临床决策。在本文中，我们使用基于图像的孕妇躯干有限元模型进行胎儿和母体心脏电生理仿真，以获取健康和患病条件下逼真的仿真 NI-fECG，从而确定我们能够在多大程度上检测胎儿缺血。

== 4.2　方法

为了生成数据集，使用 openCARP [39] 进行了 10 次仿真，随后采用基于机器学习的方法表征 NI-fECG 中的缺血。

=== 4.2.1　几何网格构建

本研究使用了 Uv 等人 [4] 开发的孕妇躯干几何网格。简言之，将基于 CT 的心脏双心室几何 [40] 与基于 MRI 的全身孕妇模型 [41] 相结合，以表示嵌入解剖学孕妇躯干中的母体和胎儿心脏。母体心脏经缩放、平移和旋转得到胎儿心脏。心外膜、心肌和心内膜层分别定义为心脏壁厚度的 $30%$、$25%$ 和 $45%$ [42]。使用先前经过验证的基于规则的方法 [43] 为模型指定心肌纤维取向。

=== 4.2.2　电生理建模

==== 4.2.2.1　离子模型

采用人类心室肌细胞的 ten Tusscher 模型确定母体心脏的离子电流特性 [44]。对于胎儿心脏，修改离子模型以反映三个阶段的递进缺血水平：健康、中度缺血和重度缺血。表 4.1 给出了按照 [45] 工作对默认特性的修改。对于胎儿心外膜、中层心肌和心内膜层，膜瞬时外向电导 $g_"to"$ 设为 $0.073$ S m⁻¹ [3]。

在心肌中，细胞内和细胞外电导率在纵向、横向和法向分别设为 $g_i = (0.27, 0.081, 0.045)$ S m⁻¹ 和 $g_e = (0.9828, 0.3654, 0.3654)$ S m⁻¹，躯干则给定各向同性电导率 $0.216$ S m⁻¹ [3]。组织传播采用单域方法建模。

#tab("4.1", [人类心室肌细胞 ten Tusscher 离子模型 [44] 的参数汇总，经修改以模拟胎儿心内膜层的健康、中度缺血和重度缺血。], table(
  columns: (1fr, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 5pt, y: 3pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*细胞模型参数*], [*健康*], [*中度缺血*], [*重度缺血*]),
  [$["K"^+]_o$（mmol/l）], [$5.4$], [$12.5$], [$15.0$],
  [$g_"Na", g_("Ca",L)$（%）], [$100$], [$75$], [$50$],
  [$P_"NaK"$（%）], [$100$], [$100$], [$30$],
  [$k_"NaCa"$（%）], [$100$], [$100$], [$20$],
  [$V_"maxup"$（%）], [$100$], [$100$], [$90$],
  [$V_"rel"$（%）], [$100$], [$100$], [$5$],
))

==== 4.2.2.2　刺激方案

胎儿和母体心脏均按照 Durrer 等人 [46] 提出的方案进行刺激。在所有仿真中，母体心跳的周期长度设为 $667$ ms，对应孕中期健康的成人 $90$ bpm 心跳 [47]。对于胎儿心脏，对以下不同心动周期长度（心率）进行仿真：$462$ ms（$130$ bpm）、$400$ ms（$150$ bpm）、$353$ ms（$170$ bpm）。对于大于 32 周的孕龄，这些心率对应 $110$–$160$ bpm 的正常胎心率范围 [48]。

=== 4.2.3　细胞外电位测量

细胞外电位在 openCARP 后处理步骤中于图 4.1 定义的电极位置处恢复。四个肢体电极和六个胸导联电极符合标准电极位置，以计算 12 导联 ECG。图 4.1 还说明了根据先前工作 [4] 的电极位置计算三个腹部导联的方法。

由于在不扭曲波形形态的情况下提取 NI-fECG 仍是一个未解决的问题，因此需要一种仅显示胎儿活动的 ECG。于是，我们假设仅一个心脏活动时的仿真结果可通过叠加近似得到母体和胎儿心脏混合活动的仿真结果。为获得纯胎儿信号，执行仅母体心脏活动的仿真，并从母体与胎儿心脏活动同时存在的仿真结果中减去该结果。

为考察我们提出的分析方案对 NI-fECG 提取不充分的敏感性，我们开发了一种线性抑制腹部记录中母体活动的方法。据此，对胸部导联和腹部导联进行缩放并相互相减，仅使用以相同方向捕获母体活动的导联，例如 12 导联 ECG 中的 A52 和 aVF 导联。

==== 4.2.3.1　仿真设置

通过改变胎心率并在胎儿心脏中诱导三个递进缺血阶段，共生成九组 5 s 记录的仿真。为减少总计算时间，执行了一次仅母体心脏活动的仿真，用于为全部九种情况获取纯胎儿信号。

#figblock("4.1", [孕妇躯干模型可视化，显示电极位置及计算得到的腹部导联。], {
  align(center, box(width: 76%, canvas({
    import draw: *
    // 平滑的孕妇躯干轮廓
    let torso = (
      (0, 4.9), (1.05, 4.78), (1.9, 4.45), (2.45, 3.85),
      (2.65, 2.8), (2.35, 1.75), (2.15, 0.75), (2.35, -0.35),
      (2.75, -1.45), (2.7, -2.6), (2.1, -3.35), (1.0, -3.72),
      (0, -3.85), (-1.0, -3.72), (-2.1, -3.35), (-2.7, -2.6),
      (-2.75, -1.45), (-2.35, -0.35), (-2.15, 0.75), (-2.35, 1.75),
      (-2.65, 2.8), (-2.45, 3.85), (-1.9, 4.45), (-1.05, 4.78)
    )
    catmull(..torso, close: true, fill: rgb("#f6ece5"), stroke: 0.9pt + rgb("#a98772"))
    // 母体心脏
    circle((-1.0, 2.7), radius: 0.4, fill: rgb("#d98b8b"), stroke: 0.7pt + rgb("#8f3f3f"))
    content((-1.0, 2.7), text(size: 7.2pt, weight: "bold", fill: white)[母体])
    // 子宫与胎儿
    circle((0.05, -0.65), radius: (1.45, 1.55), fill: rgb("#ece0f0"), stroke: 0.8pt + rgb("#8a5f9a"))
    content((0.05, 0.55), text(size: 7.4pt, fill: rgb("#6b4a78"))[子宫])
    circle((0.2, -0.65), radius: 0.5, fill: rgb("#e7b1a4"), stroke: 0.7pt + rgb("#9c5a4c"))
    content((0.2, -0.65), text(size: 7.2pt, weight: "bold", fill: white)[胎儿])
    // 红/蓝电极配色
    let red = rgb("#c0392b")
    let blue = rgb("#2c6f9f")
    let red-lab = rgb("#7b2d23")
    let blue-lab = rgb("#1d4e73")
    // 肢体导联
    for (x, y, lab) in ((-2.25, 3.3, "RA"), (2.25, 3.3, "LA"), (-2.3, -2.75, "RL"), (2.3, -2.75, "LL")) {
      circle((x, y), radius: 0.19, fill: red, stroke: 0.5pt + white)
      let left = x < 0
      content((x + if left { -0.34 } else { 0.34 }, y), text(size: 7.8pt, weight: "bold", fill: red-lab)[#lab], anchor: if left { "east" } else { "west" })
    }
    // 胸导联 V1–V6
    let vx = (-1.9, -1.25, -0.6, 0.3, 0.95, 1.6)
    let vy = (1.3, 1.42, 1.54, 1.54, 1.42, 1.3)
    for k in range(6) {
      circle((vx.at(k), vy.at(k)), radius: 0.17, fill: red, stroke: 0.5pt + white)
      content((vx.at(k), vy.at(k) + 0.34), text(size: 7.2pt, weight: "bold", fill: red-lab)[V#(k + 1)])
    }
    // 腹部导联
    for (x, y, lab, lx, ly, anc) in (
      (-1.7, -1.55, "A41", -2.06, -1.55, "east"),
      (0.1, -2.35, "A52", 0.1, -2.72, "north"),
      (1.7, -1.55, "A63", 2.06, -1.55, "west")
    ) {
      circle((x, y), radius: 0.17, fill: blue, stroke: 0.5pt + white)
      content((lx, ly), text(size: 7.2pt, weight: "bold", fill: blue-lab)[#lab], anchor: anc)
    }
    // 图例
    rect((4.0, 2.3), (6.45, 3.8), fill: rgb("#fbf8f4"), stroke: 0.6pt + luma(165), radius: 2pt)
    circle((4.3, 3.45), radius: 0.12, fill: red, stroke: 0.4pt + white)
    content((4.62, 3.45), text(size: 7.6pt)[肢体/胸导联], anchor: "west")
    circle((4.3, 2.98), radius: 0.12, fill: blue, stroke: 0.4pt + white)
    content((4.62, 2.98), text(size: 7.6pt)[腹部导联], anchor: "west")
    content((4.3, 2.6), text(size: 7.0pt, fill: luma(80))[A41、A52、A63], anchor: "west")
  })))
})

==== 4.2.4.1　信号描记

所使用的 ECG 描记网络能够分割我们认为与该问题相关的生物标志物。将 NI-fECG 与母体 ECG 分离不在本项目范围内。然而，由于我们的目标是分析 NI-fECG 形态，我们将描记网络应用于仅显示胎儿心脏活动的纯 NI-fECG。随后，将掩膜应用于胎儿和母体心脏均活动的原始信号。因此，理想的分割使分析的焦点能够保持在解决方案的判别能力上。

==== 4.2.4.2　降维

为增加数据集中的病例数量，我们将每个心动周期视为一条单独记录。由于仿真使用双心室几何，因此不产生 P 波。于是，心动周期的起点取为 QRS 波群的开始，心动周期的终点标记为 T 波的结束。随后将所有片段重采样为相同长度并对齐，以便 MKL 算法生成降维空间。

==== 4.2.4.3　聚类分析

使用 $k$-均值聚类将数据划分为多个聚类，以确定是否能够检测健康、中度缺血和重度缺血 NI-fECG 之间的潜在差异。聚类数目使用轮廓系数方法 [51] 确定，从而选择最能分离数据的聚类数。

== 4.3　结果

=== 4.3.1　仿真结果

从每次仿真构建 15 导联 ECG，包含标准 12 导联 ECG 数据以及 3 个额外腹部导联：A41、A52 和 A63（图 4.2）。通过从每个导联中减去已知的母体贡献，构建理想 NI-fECG。然而，我们模型的实际原始信号中来自母体心脏的贡献远多于胎儿心脏，甚至掩盖了 ST 段和 T 波的显著变化。应用一种简单的线性方法抑制母体心脏信号，使得 NI-fECG 信号中的缺血变化能够被可视化，尽管该方法仍未能重现理想信号（图 4.3）。

#figimg("4.2", [健康胎儿（心率 $130$ bpm）的 15 导联仿真心电图。注意，即使对腹部导联 A41、A52 和 A63，胎儿成分也受到母体心跳的强烈掩盖。箭头指示每次胎儿心跳的开始。], "figures/ch4_fig4_2.svg", width: 96%)

#figimg("4.3", [健康、中度缺血和重度缺血胎儿心跳示例（$130$ bpm）。母体心跳分别通过理想方式（左）和简单线性抑制技术（右）去除。箭头指示每次胎儿心跳的开始。], "figures/ch4_fig4_3.svg", width: 96%)

=== 4.3.2　信号分析

将描记网络应用于纯 NI-fECG 信号，并将起点掩膜应用于受母体 ECG 污染的原始信号。单个导联的结果如图 4.4 所示。分析所选的生物标志物为 QRS 波群（红色）、T 波（蓝色）和 ST 段（每个 QRS 波群结束与 T 波开始之间的区间）。

#figblock("4.4", [理想分离的 NI-fECG（左）与包含母体和胎儿心脏活动的原始 NI-fECG（右）的分段心电图。QRS 波群（红）和 ST 段（蓝）的分段在分离的 NI-fECG（左）中检测，并应用于原始 NI-fECG（右），本例均来自 aVF 导联。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch4_fig4_4_left.svg", sub: [左：理想分离的 NI-fECG。]),
    panel("figures/ch4_fig4_4_right.svg", sub: [右：含母体与胎儿活动的原始 NI-fECG。]),
  )
})

将每个心动周期视为 MKL 方法的单个输入。在对齐周期后，将每个片段插值到固定的采样数，使数据库能够存储为数组。最后，对数据集应用 MKL 算法生成输出空间。该过程既应用于仅胎儿心脏活动的理想腹部 ECG 数据集，也应用于抑制母体心脏活动后的原始腹部 ECG。

图 4.5 展示了降维后每种情况的输出空间。MKL 算法的输出具有 $N - 1$ 维，其中 $N$ 表示输入或记录的数量。然而，最大的变异性集中在第一维。对于聚类分析，我们考虑累积了输出空间 $95%$ 变异性的维度。

为对这些结果进行聚类，将输出空间作为 $k$-均值算法的输入。聚类数目通过轮廓系数方法确定，得到 $3$ 到 $16$ 之间的最佳聚类数。从仿真中已知某个数据点对应健康、中度缺血还是重度缺血数据。利用这一信息，图 4.5 展示了不同病例在输出空间中的分布，突出了所提方法区分三个缺血水平的能力。对每个缺血水平，还计算了每个聚类内的记录总数，汇总于图 4.6。由此可见，健康数据点大多被分配到同一聚类。基于应用母体抑制后的原始腹部 ECG 的数据，比基于纯 NI-fECG 的数据更有可能被分配到主要与健康数据点相关的聚类。无论对于哪个数据集，根据聚类分配来区分中度与重度缺血 NI-fECG 都是模糊的。

#figblock("4.5", [不同缺血水平在仅显示胎儿心脏活动的腹部心电导联（左）以及应用母体抑制方法后的原始 ECG（右）中的输出空间。标记表示每个点所属的聚类，显示左侧数据集检测到四个不同聚类、右侧数据集检测到三个聚类。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch4_fig4_5_left.svg", sub: [左：仅胎儿心脏活动的理想腹部 ECG（4 个聚类）。]),
    panel("figures/ch4_fig4_5_right.svg", sub: [右：母体抑制后的原始腹部 ECG（3 个聚类）。]),
  )
})

#figblock("4.6", [基于仅胎儿心脏活动的腹部导联记录（左）以及应用母体抑制方法后的原始腹部 ECG（右），数据点在各聚类中的分布汇总。每种颜色的柱表示每个缺血水平分配给特定聚类的数据点百分比。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch4_fig4_6_left.svg", sub: [左：仅胎儿心脏活动。]),
    panel("figures/ch4_fig4_6_right.svg", sub: [右：应用母体抑制方法后。]),
  )
})

== 4.4　讨论

所提出的模型框架成功生成了包含母体和胎儿双方信号贡献的合成腹部 ECG。此外，实现了一种简单的线性 NI-fECG 提取方法以抑制母体信号，从而能够识别缺血胎儿中显著的 ST 段变化。还展示了使用常见机器学习技术（如用于降维的 MKL 和用于分析 ECG 信号的 $k$-均值聚类）的可行性，为描述胎儿缺血程度的独特聚类提供了定性和定量证据。

由于执行全躯干电生理仿真的计算成本很高，在这项初步研究中仅进行了单域仿真。此外，躯干被建模为均匀介质，因此未考虑影响波前传播的组织电导率变化。执行双域仿真并考虑骨、肺和胎儿胎脂等额外组织类型，将提供更逼真的整个躯干传导，从而得到更逼真的 ECG。值得注意的是，本研究所用的 Panfilov–ten Tusscher 离子模型是使用基于成人心脏的数据修改以模拟胎儿缺血的。修改离子模型以反映缺血胎儿心脏，对于获得更临床上逼真的 NI-fECG 信号将很重要。此外，由于这是一项初步研究，我们仅关注模拟胎儿心脏心内膜层的重度缺血，以确保缺血变化足够大以在 NI-fECG 中检测到变化。未来研究模拟整个胎儿心脏中较低水平的缺血，将呈现更具临床相关性的情景，其中胎儿有更大的复苏机会。虽然本研究所开发的流水线展示了一个有前景的概念验证，但使用简单线性方法抑制母体心脏信号在临床环境中并不现实。NI-fECG 提取仍然是一个具有挑战性的问题，因此随着 NI-fECG 提取算法不断演进和改进，应使用真实临床数据验证这些技术并将其纳入本研究所开发的工作流，以增强所提方法的稳健性。

== 4.5　结论

据我们所知，我们开发了一种新的工作流：通过在孕妇躯干模型中仿真母体和胎儿心脏电生理，并使用带 $k$-均值聚类的 MKL 识别胎儿贡献被放大信号中的缺血变化，来检测胎儿缺血。通过持续开发和进一步优化，我们的方法可能改善胎儿心脏缺血的检测，从而更好地指导临床决策。在未来的工作中，该流水线将应用于更多孕妇躯干模型，并在胎儿心脏全局施加较低水平的缺血，以更好地无创表征胎儿窘迫。此外，应探索纳入时间相关因素（如胎儿运动以及母体呼吸和肌肉收缩引起的生理伪影）的影响。

== 4.6　致谢

本工作部分得到挪威教育与研究部和挪威研究理事会（303178）的支持。本简讯中报告的研究还部分得到美国国立卫生研究院（NIH）国家普通医学科学研究所的资助（T32GM007266，资助 MJM）。仿真在 Sigma2（挪威高性能计算与数据存储国家基础设施）提供的资源上进行。本工作还受益于华盛顿大学 Hyak 超级计算机系统提供的高级计算、存储和网络基础设施。内容仅由作者负责，不一定代表美国国立卫生研究院的官方观点。

== 参考文献

#reflist((
  [Zarko Alfirevic, Gillian ML Gyte, Anna Cuthbert, and Declan Devane. Continuous cardiotocography (ctg) as a form of electronic fetal monitoring (efm) for fetal assessment during labour. *Cochrane database of systematic reviews*, (2), 2017.],
  [Jr Charles A Hunter, Robert J Braunlin, Kenneth G Lansford, and Suzanne B Knoebel. Method for obtaining a fetal electrocardiogram, February 4 1964. US Patent 3,120,227.],
  [Eleftheria Pervolaraki, Sam Hodgson, Arun V Holden, and Alan P Benson. Towards computational modelling of the human foetal electrocardiogram: normal sinus rhythm and congenital heart block. *Europace*, 16(5):758–765, 2014.],
  [Julie J Uv and Hermenegild Arevalo. Electrophysiological simulation of maternal-fetal ecg on a 3d maternal torso model. In *2022 Computing in Cardiology (CinC)*, volume 498, pages 1–4. IEEE, 2022.],
  [Radek Martinek, Radana Kahankova, Homer Nazeran, Jaromir Konecny, Janusz Jezewski, Petr Janku, Petr Bilik, Jan Zidek, Jan Nedoma, and Marcel Fajkus. Non-invasive fetal monitoring: A maternal surface ecg electrode placement-based novel approach for optimization of adaptive filter control parameters using the lms and rls algorithms. *Sensors*, 17(5):1154, 2017.],
  [Eleni Fotiadou, Judith OEH Van Laar, S Guid Oei, and Rik Vullings. Enhancement of low-quality fetal electrocardiogram based on time-sequenced adaptive filtering. *Medical & biological engineering & computing*, 56:2313–2323, 2018.],
  [Abdullah Mohammed Kaleem and Rajendra D Kokate. An efficient adaptive filter for fetal ecg extraction using neural network. *Journal of Intelligent Systems*, 28(4):589–600, 2019.],
  [Shuicai Wu, Yanni Shen, Zhuhuang Zhou, Lan Lin, Yanjun Zeng, and Xiaofeng Gao. Research of fetal ecg extraction using wavelet analysis and adaptive filtering. *Computers in biology and medicine*, 43(10):1622–1627, 2013.],
  [Manuja Sharma, Peter Ritchie, Tadesse Ghirmai, Hung Cao, and Michael PH Lau. Unobtrusive acquisition and extraction of fetal and maternal ecg in the home setting. In *2017 IEEE SENSORS*, pages 1–3. IEEE, 2017.],
  [Rik Vullings, Bert De Vries, and Jan WM Bergmans. An adaptive kalman filter for ecg signal enhancement. *IEEE transactions on biomedical engineering*, 58(4):1094–1103, 2010.],
  [M Suganthy and S Manjula. Enhancement of snr in fetal ecg signal extraction using combined swt and wlsr in parallel ekf. *Cluster Computing*, 22(Suppl 2):3875–3881, 2019.],
  [Fernando Andreotti, Maik Riedl, Tilo Himmelsbach, Daniel Wedekind, Sebastian Zaunseder, Niels Wessel, and Hagen Malberg. Maternal signal estimation by kalman filtering and template adaptation for fetal heart rate extraction. In *Computing in Cardiology 2013*, pages 193–196. IEEE, 2013.],
  [S Hema Jothi and K Helen Prabha. Fetal electrocardiogram extraction using adaptive neuro-fuzzy inference systems and undecimated wavelet transform. *IETE Journal of Research*, 58(6):469–475, 2012.],
  [Radek Martinek, Radana Kahankova, Jan Nedoma, Marcel Fajkus, and Kristyna Cholevova. Fetal ecg preprocessing using wavelet transform. In *Proceedings of the 10th International Conference on Computer Modeling and Simulation*, pages 39–43, 2018.],
  [Dharmendra Gurve, Jeevan K Pant, and Sridhar Krishnan. Real-time fetal ecg extraction from multichannel abdominal ecg using compressive sensing and ica. In *2017 39th Annual International Conference of the IEEE Engineering in Medicine and Biology Society (EMBC)*, pages 2794–2797. IEEE, 2017.],
  [A Karimi Rahmati, SK Setarehdan, and BN Araabi. A pca/ica based fetal ecg extraction from mother abdominal recordings by means of a novel data-driven approach to fetal ecg quality assessment. *Journal of biomedical physics & engineering*, 7(1):37, 2017.],
  [Radek Martinek, Radana Kahankova, Janusz Jezewski, Rene Jaros, Jitka Mohylova, Marcel Fajkus, Jan Nedoma, Petr Janku, and Homer Nazeran. Comparative effectiveness of ica and pca in extraction of fetal ecg from abdominal signals: Toward non-invasive fetal monitoring. *Frontiers in physiology*, 9:648, 2018.],
  [Mihaela Ungureanu, Johannes WM Bergmans, Swan Guid Oei, and Rodica Strungaru. Fetal ecg extraction during labor using an adaptive maternal beat subtraction technique. 2007.],
  [Maurizio Varanini, G Tartarisco, L Billeci, A Macerata, G Pioggia, and R Balocchi. An efficient unsupervised fetal qrs complex detection from abdominal maternal ecg. *Physiological measurement*, 35(8):1607, 2014.],
  [Sebastian Zaunseder, Fernando Andreotti, Marcos Cruz, Holger Stepan, Claudia Schmieder, Hagen Malberg, Alexander Jank, and Niels Wessel. Fetal qrs detection by means of kalman filtering and using the event synchronous canceller. In *Proceedings of the 7th International Workshop on Biosignal Interpretation*, Como, Italy, pages 2–4, 2012.],
  [Joachim Behar, Julien Oster, and Gari D Clifford. Combining and benchmarking methods of foetal ecg extraction without maternal or scalp electrode data. *Physiological measurement*, 35(8):1569, 2014.],
  [Kwang Jin Lee and Boreom Lee. Sequential total variation denoising for the extraction of fetal ecg from single-channel maternal abdominal ecg. *Sensors*, 16(7):1020, 2016.],
  [He Liu, Deyun Chen, and Guanghao Sun. Detection of fetal ecg r wave from single-lead abdominal ecg using a combination of rr time-series smoothing and template-matching approach. *IEEE Access*, 7:66633–66643, 2019.],
  [Reza Sameni. *Extraction of Fetal Cardiac Signals from an Array of Maternal Abdominal Recordings*. PhD thesis, 07 2008.],
  [Abdullah Mohammed Kaleem and Rajendra D Kokate. A survey on fecg extraction using neural network and adaptive filter. *Soft Computing*, 25:4379–4392, 2021.],
  [Wei Zhong, Lijuan Liao, Xuemei Guo, and Guoli Wang. Fetal electrocardiography extraction with residual convolutional encoder–decoder networks. *Australasian physical & engineering sciences in medicine*, 42:1081–1089, 2019.],
  [Qinghua Guo, Shichao Jin, Min Li, Qiuli Yang, Kexin Xu, Yuanzhen Ju, Jing Zhang, Jing Xuan, Jin Liu, Yanjun Su, et al. Application of deep learning in ecological resource research: Theories, methods, and challenges. *Science China Earth Sciences*, 63:1457–1474, 2020.],
  [Jun Seong Lee, Minseok Seo, Sang Woo Kim, and Minho Choi. Fetal qrs detection based on convolutional neural networks in noninvasive fetal electrocardiogram. In *2018 4th International Conference on Frontiers of Signal Processing (ICFSP)*, pages 75–78. IEEE, 2018.],
  [Shi Cao, Hui Xiao, Gao Gong, Weiyang Fang, and Chaomin Chen. Morphology extraction of fetal ecg using temporal cnn-based nonlinear adaptive noise cancelling. *Plos one*, 17(12):e0278917, 2022.],
  [Radana Kahankova, Radek Martinek, Rene Jaros, Khosrow Behbehani, Adam Matonia, Michal Jezewski, and Joachim A Behar. A review of signal processing techniques for non-invasive fetal electrocardiography. *IEEE reviews in biomedical engineering*, 13:51–73, 2019.],
  [Sasan Karamizadeh, Shahidan M Abdullah, Azizah A Manaf, Mazdak Zamani, and Alireza Hooman. An overview of principal component analysis. *Journal of Signal and Information Processing*, 4(3B):173, 2013.],
  [Sergio Sanchez-Martinez, Nicolas Duchateau, Tamas Erdei, Alan G Fraser, Bart H Bijnens, and Gemma Piella. Characterization of myocardial motion patterns by unsupervised multiple kernel learning. *Medical image analysis*, 35:70–82, 2017.],
  [Yen-Yu Lin, Tyng-Luh Liu, and Chiou-Shann Fuh. Multiple kernel learning for dimensionality reduction. *IEEE Transactions on Pattern Analysis and Machine Intelligence*, 33(6):1147–1160, 2010.],
  [Mehmet Gönen and Ethem Alpaydın. Multiple kernel learning algorithms. *The Journal of Machine Learning Research*, 12:2211–2268, 2011.],
  [Jean-Philippe Collet, Holger Thiele, Emanuele Barbato, Olivier Barthélémy, Johann Bauersachs, Deepak L Bhatt, Paul Dendale, Maria Dorobantu, Thor Edvardsen, Thierry Folliguet, et al. 2020 esc guidelines for the management of acute coronary syndromes in patients presenting without persistent st-segment elevation: The task force for the management of acute coronary syndromes in patients presenting without persistent st-segment elevation of the european society of cardiology (esc). *European heart journal*, 42(14):1289–1367, 2021.],
  [MBBS Edwin Chandraharan, DCRM DFFP, Lead Consultant Labour Ward, and NHS St George's Healthcare. Stan: An introduction to its use, limitations and caveats.],
  [Alexandra DJ Hulsenboom, Kim MJ Verdurmen, Rik Vullings, M Beatrijs van der Hout-van der Jagt, Anneke Kwee, Judith OEH van Laar, and S Guid Oei. Relative versus absolute rises in t/qrs ratio by st analysis of fetal electrocardiograms in labour: a case-control pilot study. *Plos one*, 14(3):e0214357, 2019.],
  [Gari Clifford, Reza Sameni, Jay Ward, Julian Robinson, and Adam J Wolfberg. Clinically accurate fetal ecg parameters acquired from maternal abdominal sensors. *American journal of obstetrics and gynecology*, 205(1):47–e1, 2011.],
  [Gernot Plank, Axel Loewe, Aurel Neic, Christoph Augustin, Yung-Lin (Cary) Huang, Matthias Gsell, Elias Karabelas, Mark Nothstein, Jorge Sánchez, Anton Prassl, Gunnar Seemann, and Ed Vigmond. The openCARP simulation environment for cardiac electrophysiology. *Computer Methods and Programs in Biomedicine*, 208:106223, 2021.],
  [H Martinez-Navarro, B Rodriguez, A Bueno-Orovio, and A Minchole. Repository for modelling acute myocardial ischemia: simulation scripts and torso-heart mesh. 2019.],
  [Lazar Bibin, Jérémie Anquez, Juan Pablo de la Plata Alcalde, Tamy Boubekeur, Elsa D. Angelini, and Isabelle Bloch. Whole-body pregnant woman modeling by digital geometry processing with detailed uterofetal unit based on medical images. *IEEE Transactions on Biomedical Engineering*, 57(10):2346–2358, 2010.],
  [Hector Martinez-Navarro, Ana Mincholé, Alfonso Bueno-Orovio, and Blanca Rodriguez. High arrhythmic risk in antero-septal acute myocardial ischemia is explained by increased transmural reentry occurrence. *Scientific reports*, 9(1):16803, 2019.],
  [Daniel D Streeter Jr, Henry M Spotnitz, Dali P Patel, John Ross Jr, and Edmund H Sonnenblick. Fiber orientation in the canine left ventricle during diastole and systole. *Circulation research*, 24(3):339–347, 1969.],
  [Kirsten HWJ Ten Tusscher and Alexander V Panfilov. Alternans and spiral breakup in a human ventricular tissue model. *American Journal of Physiology-Heart and Circulatory Physiology*, 291(3):H1088–H1100, 2006.],
  [Mathias Wilhelms, Olaf Dössel, and Gunnar Seemann. Comparing simulated electrocardiograms of different stages of acute cardiac ischemia. In *Functional Imaging and Modeling of the Heart: 6th International Conference, FIMH 2011, New York City, NY, USA, May 25-27, 2011. Proceedings 6*, pages 11–19. Springer, 2011.],
  [Dirk Durrer, R Th Van Dam, GE Freud, MJ Janse, FL Meijler, and RC Arzbaecher. Total excitation of the isolated human heart. *Circulation*, 41(6):899–912, 1970.],
  [Lauren J Green, Lucy H Mackillop, Dario Salvi, Rebecca Pullon, Lise Loerup, Lionel Tarassenko, Jude Mossop, Clare Edwards, Stephen Gerry, Jacqueline Birks, et al. Gestation-specific vital sign reference ranges in pregnancy. *Obstetrics & Gynecology*, 135(3):653–664, 2020.],
  [Eric H Dellinger, Frank H Boehm, and Martin M Crane. Electronic fetal heart rate monitoring: early neonatal outcomes associated with normal rate, fetal stress, and fetal distress. *American journal of obstetrics and gynecology*, 182(1):214–220, 2000.],
  [G Jimenez-Perez, F Loncaric, PM Marti Castellote, M Ramos Jovani, E Gonzales Lopez, J Gonzales Mirelis, G Piella, O Camara, A Garcia-Alvarez, P Garcia-Pavia, et al. Machine learning-based phenotyping and risk assessment of hypertrophic cardiomyopathy-linking ecgs, morphology and genotypes. *European Heart Journal-Cardiovascular Imaging*, 23(Supplement 1):jeab289–431, 2022.],
  [Guillermo Jimenez-Perez, Alejandro Alcaine, and Oscar Camara. Delineation of the electrocardiogram with a mixed-quality-annotations dataset using convolutional neural networks. *Scientific reports*, 11(1):863, 2021.],
  [Peter J. Rousseeuw. Silhouettes: A graphical aid to the interpretation and validation of cluster analysis. *Journal of Computational and Applied Mathematics*, 20:53–65, 1987.],
))
