#import "../template.typ": *

#h1[第 5 章　从异质功能测量重构胰腺 β 细胞网络]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 10.8pt, fill: luma(35))[Roshni Shetty, Radhika Singh-Agarwal, Stefan Meier, Christian Goetz, Andrew G. Edwards]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.4pt, fill: luma(75))
    #set par(leading: 0.66em, spacing: 0.24em)
    Roshni Shetty：美国加州大学戴维斯分校药理学系；Radhika Singh-Agarwal：美国纽约州立大学下州健康科学大学生理学与药理学系；\
    Stefan Meier：荷兰马斯特里赫特大学心脏病学系、马斯特里赫特心血管研究所（CARIM）；Christian Goetz：德国卡尔斯鲁厄理工学院生物医学工程研究所；\
    Andrew G. Edwards：挪威 Simula 研究实验室计算生理学系。\
    通讯作者：Andrew G. Edwards（#link("mailto:andy@simula.no")[#text("andy@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　细胞间异质性大多数生物组织的基本特征。对于某些细胞类型，异质性被认为导致了不同的细胞表型与功能角色。在胰岛中，表型不同的 β 细胞亚群（枢纽细胞与领导细胞）被认为协调 β 细胞网络的电活动。这一假说已通过实验和计算方法加以研究，但尚无研究尝试直接从测得的异质性重构功能专门化。为评估仅电生理异质性是否能够解释这些特殊功能角色，我们构建了一个人类 β 细胞模型群体（通过遗传算法优化），以重现大型膜片钳数据集（1021 个胰腺细胞）中的异质性。随后，我们应用简化 Kirchhoff 网络（SKNM）形式模拟该群体在相互连接的 β 细胞网络中的活动。我们未能在异质网络中直接观察到具有明显枢纽或领导表型的细胞。不过，通过本研究，我们为进一步“自下而上”地研究 β 细胞异质性与人类胰岛功能之间的关系奠定了基础。此外，我们的工作流可以推广到其他可获得大量电生理数据集且异质性被认为影响组织功能的组织，例如人类心房。
]

== 5.1　引言

细胞间异质性是功能复杂性的基石，使组织内细胞能够产生协调响应和专门化功能 [1]。因此，研究细胞间异质性以揭示许多器官基本功能以及疾病和发育的机制变得越来越重要。然而，在足够数量的细胞中对细胞特性进行详细评估以恰当表征异质性，往往受到实验通量的限制。从历史上看，这对许多组织的电生理表征确实如此，并且至今仍然如此（脑是一个重要例外）。对于大多数电生理变量，人们很少报告除高斯均值和某种分布离散度度量之外的特性。RNA 和蛋白质水平的表达测量通常提供更多细节，例如可通过流式细胞术检测的标志物。然而，对于作为细胞电活动基本构建单元的离子转运体，这也是罕见的。迄今为止，实验数据收集中的这些挑战在很大程度上阻碍了试图将细胞特性异质性系统性地与宏观电生理功能联系起来的建模方法。

胰腺是一个同时具有内分泌和外分泌功能的器官。内分泌细胞（α、β、γ、δ 和 ε 细胞）排列成称为胰岛的小簇（数百至一千个细胞），这些胰岛充当微型器官。胰岛中的细胞协同工作以维持血糖稳态 [2]。合成并分泌胰岛素的 β 细胞约占人类胰岛细胞的 $70%$ [3]。对分离 β 细胞的实验研究表明，它们在基础葡萄糖浓度（2–3 mM）下以及对提高葡萄糖以模拟进食条件时的胰岛素分泌方面表现出高度的细胞间变异性。这种功能异质性对正常胰岛行为和胰岛素释放调节极为重要 [4]。β 细胞生物学领域的一个突出假说是，β 细胞亚群在决定电活动和胰岛素释放方面扮演不同角色（例如领导细胞、枢纽细胞和首响应细胞）[5, 6]。然而，这些不同整合表型的代谢和电学特征尚未被明确表征。在此，我们尝试回答：描述一系列细胞电生理特性的异质性的实验数据，能否解释胰岛内异质 β 细胞的专门化功能角色。

在本研究中，我们将来自近期一个全面的人类分离 β 细胞膜片钳数据集 [7] 的体外数据，与一个计算设计框架相结合，以在计算机 β 细胞模型群体（PoM）方法 [8, 9] 中重构这种异质性。在该方法中，改变关键模型参数（例如通道电导、转运体最大转运速度）以重现测得的参考数据。为使模拟群体分布与实验分布对齐，我们采用遗传算法作为一种有能力的优化方法，寻找合适的参数调整。这些是优化问题的“足够好”的解，但通常不唯一。随后，将多样的模拟群体耦合到组织水平架构中，以启发式方式指定细胞间耦合，使其与测量一致，但相对于细胞电表型是随机的。然后可以对该计算机胰岛施加扰动，以深入了解组织水平异质性的功能意义。

== 5.2　方法

=== 5.2.1　数据与模型

本研究所用的实验数据来自 Camunas-Soler 等人 [7]（#link("https://github.com/jcamunas/patchseq")[https://github.com/jcamunas/patchseq]），其中包括一个涵盖 1021 个胰腺细胞的大型膜片钳数据集。在该数据集中，从 4 种不同电压钳方案的一系列记录中提取了有关 6 个关键电生理结果指标的信息。这些指标为：(1) 早期外排（EE）和 (2) 总外排（TE）（单位 fF/pF）；(3) 早期和 (4) 晚期 $"Ca"^(2+)$ 电流（pA/pF）；(5) 峰值 $"Na"^+$ 电流（pA/pF）；以及 (6) $"Na"^+$ 通道半失活电压（$V_"half"$，mV）。这些数据在 180 个健康 β 细胞中测得。图 5.3 展示了结果指标的实验分布。为对计算机模型群体中的每个成员实施电压钳方案并导出六个结果指标，我们使用 MATLAB（2022B 版本）。这些仿真在 Riz 等人 [10] 开发的人类胰腺 β 细胞模型上执行。

=== 5.2.2　工作流程

图 5.1 展示了为将模拟模型数据分布与实验电生理数据分布 [7] 相匹配所遵循的工作流程，该流程计算昂贵。随后，优化后的参数用于创建人类胰腺胰岛网络的三维异质模型。首先，我们进行敏感性分析，以识别与 $"Na"^+$ 和 $"Ca"^(2+)$ 结果（即 EE 和 TE（fF/pF）、早期与晚期 $"Ca"^(2+)$ 电流峰值（pA/pF）、峰值 $"Na"^+$ 电流（pA/pF）以及 $V_"half"$（mV））相关的最重要参数，从而缩小参数空间并提高计算效率。在最初的 86 个参数中，仅选择 8 个用于优化。随后，采用通过遗传算法进行模型生成和参数优化的迭代过程，将模型分布映射到实验分布。一旦拟合充分匹配，就生成若干群体。最后，将这些群体嵌入由相互连接的 β 细胞组成的网络中，形成胰腺胰岛的三维异质模型。

#figblock("5.1", [参数选择、优化、模型生成与三维仿真的工作流程。], {
  align(center, box(width: 96%, canvas({
    import draw: *
    let boxes = ((-6.5, -0.8, -3.5, 0.85), (-3.15, -0.8, -0.15, 0.85), (0.2, -0.8, 3.2, 0.85), (3.55, -0.8, 6.55, 0.85))
    let caps = ([参数选择], [遗传算法优化], [模型群体生成], [三维网络仿真])
    let subs = ([敏感性分析 \ 86 → 8 个参数], [拟合实验分布 \ 标准差迭代调整], [对数正态采样 \ 最终群体], [257 个 β 细胞 \ SKNM 电紧张耦合])
    for k in range(4) {
      let b = boxes.at(k)
      rect((b.at(0), b.at(1)), (b.at(2), b.at(3)), fill: if k == 3 { rgb("#fbf4e8") } else { rgb("#eef5f8") }, stroke: 0.8pt + (if k == 3 { rgb("#b06a1f") } else { accent }), radius: 2pt)
      content(((b.at(0) + b.at(2)) / 2, 0.46), anchor: "center", text(size: 7.8pt, {[#text(size: 7.8pt, weight: "bold")[#caps.at(k)]]}))
      content(((b.at(0) + b.at(2)) / 2, -0.18), anchor: "center", text(size: 6.0pt, fill: luma(60), {[#subs.at(k)]}))
    }
    for k in range(3) {
      let x0 = boxes.at(k).at(2) + 0.08
      let x1 = boxes.at(k + 1).at(0) - 0.08
      line((x0, 0.05), (x1, 0.05), stroke: 0.8pt + luma(50), mark: (end: "stealth", scale: 0.5))
    }
    content((0, 1.4), text(size: 6.8pt, fill: luma(60), {[输入：膜片钳数据（1021 个细胞，6 个结果指标）与电压钳方案]}))
    content((5.05, -1.2), text(size: 6.8pt, fill: luma(60), {[输出：异质 β 细胞群体用于组织级仿真]}))
  })))
})

=== 5.2.3　敏感性分析

进行敏感性分析以更好地理解各参数对 $"Na"^+$ 相关和 $"Ca"^(2+)$ 相关结果参数的影响，从而约束优化算法的搜索空间。对每个模型参数分别施加简单的线性缩放——倍数为 4、2、1、0.5 和 0.25——同时其余参数保持基线值。首先，将电压钳方案预起搏至少 10 s，然后评估方案。将每个缩放因子下的结果参数变化与其基线值进行比较。

=== 5.2.4　遗传算法优化与群体生成

通过敏感性分析，识别出对电生理指标影响最大的参数，并统一定义为集合 ${P}$。集合 ${P}$ 中每个参数的初始标准差从独立的小样本数据源 [11] 获得，并用作 β 细胞群体内这些参数变异的初始猜测。对于 GA 的每次迭代，通过将集合 ${P}$ 中的标准差应用于以 Riz 等人模型基线值为中心的对数正态分布采样，生成新的 β 细胞群体。每个群体生成 750 个模型。

为解决在 $"Na"^+$ 电流半失活中观察到的双峰分布，我们向 Riz 等人模型引入第二个 $"Na"^+$ 电流成分。该次级电流具有较低的平均半失活电压，从而得到一个群体，其中每个细胞表达默认的高 $"Na"^+$ 电流（如原始 Riz 等人模型）或新引入的低 $"Na"^+$ 电流。参数 $"Frac"_"high"$ 控制表达高、低 $"Na"^+$ 电流成分的模型比例（假定每个模型细胞只表现一种主导电流形式）。初始值设为 0.15，得到 113 个模型表示高 $"Na"^+$ 电流，637 个模型表达低失活 $"Na"^+$ 电流。接下来，评估群体中每个模型的六个结果指标。优化的主要目标是将这些指标的模拟群体分布与相应实验分布紧密对齐。

鉴于分布的非正态性质，计算参数以捕捉偏度（$S$）、峰度（$K$）以及均值与标准差之比（$bold(mu) slash bold(sigma)$），同时针对偏态高斯指标的实验和模拟分布（例如早期和总外排、早期与晚期 $"Ca"^(2+)$ 电流峰值以及峰值 $"Na"^+$ 电流）。这些计算借助 MATLAB 内置函数完成，GA 的代价函数旨在减小两个分布之间 $(S)$、$(K)$ 和 $(bold(mu) slash bold(sigma))$ 的误差（式 5.1 和 5.2）：

#eq("5.1", $"Cost function" = arg min E_1(k)$)
#eq("5.2", $E_1(k) = sum_k (|S_e - S_s| + |K_e - K_s| + |mu_e\/sigma_e - mu_s\/sigma_s|),$)

其中 $k$ 为指标分布的类型，下标 $e$ 和 $s$ 分别表示由实验分布和模拟分布导出的值。

对于 $"Na"^+$ 电流半失活的双峰分布，使用 MATLAB 曲线拟合工具箱拟合双高斯曲线。选择参数 $mu_1$、$mu_2$、$sigma_1$、$sigma_2$ 以及两个高斯峰之比 $a_1 slash a_2$ 进行优化。同样地，在代价函数中最小化实验分布与模拟分布之间这些参数的差异（式 5.3 和 5.4）：

#eq("5.3", $"Cost function" = arg min E_2(k)$)
#eq("5.4", $E_2(k) = sum_k (|mu_(1e) - mu_(1s)| + |mu_(2e) - mu_(2s)| + |sigma_(1e) - sigma_(1s)| + |sigma_(2e) - sigma_(2s)| + |a_(1e)\/a_(2e) - a_(1s)\/a_(2s)|).$)

GA 优化使用 MATLAB 的全局优化工具箱进行 [12, 13]。图 5.1 概述了该过程的主要步骤。在每一代中迭代调整集合 ${P}$ 中参数的标准差以及 $"Frac"_"high"$，以最小化模拟分布与实验分布之间的误差。选择集合 ${P}$ 和 $"Frac"_"high"$ 的优化标准差来构建最终群体，最终群体同样通过对集合 ${P}$ 中参数以及 $"Frac"_"high"$ 的对数正态采样构建。对于其他未优化参数（未被敏感性分析识别），细胞间变异性（标准差）的独立度量取自用于构建基线 Riz 模型的源数据或类似的人类 β 细胞数据集（[11]）。与之前一样，这种对数正态变异的均值始终以 Riz 等人模型参数的基线值为中心。表 5.1 列出了所有变化的参数及其相应的均值和标准差（归一化至 Riz 等人模型基线值）。

=== 5.2.5　三维 β 细胞网络仿真

近年来已开发出多种基于细胞的模型 [14, 15, 16, 17, 18, 19]，以在不同详细程度上捕捉组织电扩散。近期发表的一个旨在平衡细胞级精度与计算效率需求的模型是 KNM [20]。该模型纳入单个细胞，并显式表示局部细胞外空间。该模型的基本原理与 Kirchhoff 电流定律有关，即流入一个节点（细胞）的所有电流之和等于流出该节点（细胞）的所有电流之和。在纳入单个细胞的同时，KNM 的计算效率仍可与细胞外和细胞内空间在几何上不作区分的模型（例如双域（BD）模型 [20]）相媲美。通过假设细胞内、外电导具有相同各向异性，KNM 可约化为简化 KNM（SKNM），从而进一步提高效率，而对真实性的损失很小 [21]。在本研究中，我们应用 SKNM 研究细胞异质性对相互连接的胰岛 β 细胞网络整合功能的影响。我们假设细胞外电位可忽略（等于 0），由此得到以下方程 [21]（或 $G_e^(j,k) >> G_i^(j,k)$）：

#eq("5.5", $C_m (d v_k)/(d t) = 1/(A_m^k) sum_(j in N_k) G_i^(j,k)(v_j - v_k) - I_"ion"^k(v_k, s_k),$)
#eq("5.6", $(d s_k)/(d t) = F^k(s_k, v_k).$)

这里 $C_m$ 表示比膜电容（µF/cm²），$A_m^k$ 是细胞 $k$ 的膜面积（cm²），$N_k$ 是与细胞 $k$ 相连的细胞数，$G_i^(j,k)$ 是细胞 $j$ 与 $k$ 之间的细胞内电导（mS），$v_k$ 是细胞 $k$ 的膜电位（mV）（$v_j$ 类似），$I_"ion"^k$ 是细胞 $k$ 膜上通过离子通道、泵和交换体的离子电流密度（µA/cm²）。最后，$F^k$ 是一个描述若干状态变量 $s_k$ 动力学的函数，这些状态变量对细胞 $k$ 的膜动力学建模 [21]。

对于计算域，我们使用由 257 个单独 β 细胞组成的人类胰岛，其根据共聚焦显微数据重建，包含所有 β 细胞之间的位置、半径和接触信息（基于 [22, 23]）。为确定哪些细胞通过间隙连接发生电紧张耦合，并为这些相连的 β 细胞设定电导，我们计算共聚焦数据集中相邻细胞之间的重叠（或分隔距离）。我们假设间隙连接电导与该距离成正比，平均间隙连接电导为 $G_"mean" = 2 times 10^(-7)$ mS [24]。于是，细胞 $j$ 与 $k$ 之间的个体间隙连接电导 $G_i^(j,k)$ 根据细胞 $j$ 与 $k$ 之间的距离 $l_(j,k)$ 相对于所有细胞之间的平均距离 $l_"mean"$ 归一化计算：

#eq("5.7", $G_i^(j,k) = (l_(j,k))/(l_"mean") dot G_"mean".$)

作为基线，我们对均质网络进行仿真，即几何中的每个 β 细胞代表默认 Riz 等人模型的一个实例（使用原始参数）。为研究电—代谢异质性的影响，我们将这些默认模型实例中的每一个替换为取自 Riz 等人模型最终群体的实例。于是，异质 β 细胞网络中的每个细胞都有一个 Riz 等人模型实例，其底层参数相对默认值有所变化（表 5.1），尽管所有细胞的总体分布仍与实验分布拟合。最后，方程系统在每个时间步分两个独立步骤求解。首先，使用前向 Euler 方法求解细胞模型的常微分方程（ODE）。求解 ODE 的时间步长通常比偏微分方程（PDE）大十倍，以确保膜模型达到稳态。其次，求解 PDE 并更新膜电位。时间离散和数值求解器的参数见补充材料。

== 5.3　结果

=== 5.3.1　敏感性分析

正如预期，与 $"Ca"^(2+)$ 通道及 $"Na"^+$ 电导和门控相关的参数主要影响所关注的结果指标（即 EE、TE、$V_"half"$、峰值 $I_"Na"$、峰值 $I_"Ca"$ 和晚期 $I_"Ca"$），而与 $"K"^+$ 通道相关的参数则不然。根据 2 倍和 0.5 倍缩放结果，为 GA 优化过程选择了以下参数：$g_"Na"$、$g_"CaPQ"$、$g_"CaL"$、$g_"NaLow"$、$V_"mNa"$、$V_"hNa"$、$V_"mNaLow"$ 和 $V_"hNaLow"$（图 5.2）。

=== 5.3.2　遗传算法优化与群体生成

按照第 5.2.4 节所述执行了两组 GA 优化。第一组集中于优化 $g_"CaPQ"$ 和 $g_"CaL"$ 的标准差，同时最小化与四个分布相关（即 EE 和 TE、早期与晚期 $"Ca"^(2+)$ 电流峰值）的 $E_("R1")$。第二组优化针对 $g_"Na"$、$g_"NaLow"$、$V_"mNa"$、$V_"hNa"$、$V_"mNaLow"$、$V_"hNaLow"$ 以及参数 $"Frac"_"high"$ 的标准差。在这种情况下，针对峰值 $"Na"^+$ 电流最小化 $E_("R1")$，而针对 $"Na"^+$ 电流半失活（mV）最小化 $E_("R2")$。

所有在群体中变化的参数的详细汇总见表 5.1，包括通过 GA 优化的 9 个参数，以及标准差取自独立数据源的另外 13 个参数。最终群体通过对数正态变异生成，使用优化后的参数标准差以及 $"Frac"_"high"$（由 GA 确定），如第 5.2.4 节所述。图 5.3 给出了所有结果指标的实验分布与模拟指标分布的比较。

#figimg("5.2", [敏感性分析。上图显示 2 倍参数缩放的结果，下图显示 0.5 倍参数缩放的结果。], "figures/ch5_fig5_2.png", width: 58%)

#figimg("5.3", [实验与模拟群体分布的结果指标概率密度直方图 [蓝色：实验分布（$n = 180$）；红色：优化后的模拟分布（$n = 750$）；紫色：重叠部分]。], "figures/ch5_fig5_3.png", width: 92%)

#tab("5.1", [为创建最终群体而在模型中变化的参数及其相应均值（$mu$）与标准差（$sigma$）；由 GA 优化的参数以粗体显示。], table(
  columns: (auto, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 7pt, y: 2.4pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*参数*], [$mu$], [$sigma$], [*参考文献*]),
  [$V_"GK"^"max"$], [$1.31$], [$1.15$], [[25]],
  [$K_"GK"$], [$1.48$], [$1.44$], [[26]],
  [$V_"PFK"^"max"$], [$1.00$], [$0.03$], [[27]],
  [$K_"PFK"$], [$1.00$], [$0.09$], [[27]],
  [$h_"PFK"$], [$1.02$], [$0.14$], [[27]],
  [$V_"GAPDH"^"max"$], [$1.02$], [$0.29$], [[28]],
  [$g_"Kv"$], [$1.08$], [$0.40$], [[29]],
  [$g_"BK"$], [$1.26$], [$1.14$], [[29]],
  [*$g_"CaL"$*], [$1.01$], [$0.15$], [GA],
  [*$g_"CaPQ"$*], [$1.20$], [$0.68$], [GA],
  [$g_"CaT"$], [$1.07$], [$0.44$], [[29]],
  [$g_"KATP"$], [$1.47$], [$1.53$], [[30]],
  [$g_"HERG"$], [$1.05$], [$0.34$], [[31]],
  [*$V_"hNa"$*], [$1.01$], [$0.18$], [GA],
  [$n_"hNa"$], [$1.00$], [$0.12$], [[29]],
  [*$g_"Na"$*], [$1.54$], [$1.72$], [GA],
  [*$V_"mNa"$*], [$1.00$], [$0.25$], [GA],
  [*$V_"hNaLow"$*], [$1.02$], [$0.24$], [GA],
  [$n_"hNaLow"$], [$0.98$], [$0.16$], [[7]],
  [*$g_"NaLow"$*], [$1.33$], [$1.01$], [GA],
  [*$V_"mNaLow"$*], [$0.97$], [$0.35$], [GA],
  [*$"Frac"_"high"$*], [$0.21$], [—], [GA],
), size: 8.4pt)

=== 5.3.3　三维 β 细胞网络仿真

为评估异质性对完整 β 细胞网络行为的影响，我们比较了均质 β 细胞网络与异质网络，后者中的细胞从拟合实验分布优化得到的群体中采样。对于两组仿真，所用胰岛结构均由 257 个 β 细胞组成，且连接关系相同。图 5.4 显示了这些仿真的膜电位帧。在左列中，我们看到均质网络的所有 β 细胞同时从静息膜电位（RMP）$-68$ mV 去极化至峰值膜电位 $-11$ mV。这是可以预期的，因为几何中的所有细胞具有相同的细胞特性。相比之下，在异质网络中观察不到协调的去极化。虽然一些 β 细胞去极化到峰值膜电位 $16$ mV，但大多数 β 细胞保持在 $-73$ mV 至 $-30$ mV 之间的膜电位。

为探索异质网络中特定亚群的作用，我们分析了单个 β 细胞膜电位的时间过程。图 5.5a 展示了均质网络中一个典型 β 细胞在两个爆发活动周期（40 s–74 s 和 185 s–219 s）内的膜电位，其峰值膜电位为 $-11$ mV。在异质网络中，我们识别出所有具有爆发活动的 β 细胞，并评估相邻细胞是否表现出协调活动。图 5.5b 展示了异质网络中可以观察到相互依赖关系的六个相邻细胞子集。最显著的爆发活动出现在 β 细胞 141，其峰值膜电位为 $-27$ mV。然而，异质网络所有 β 细胞的 RMP 均显著高于均质网络，膜电位为 $-50 plus.minus 5$ mV。为评估 β 细胞 141 是否表现出类枢纽行为，我们展示了其子网络中细胞的行为。图 5.5c 显示了 β 细胞 141 与相邻 β 细胞的连接。可以观察到，β 细胞的振幅随距细胞 141 距离的增加而减小——参见图 5.5b 中 β 细胞 141、156、157 和 154 的膜电位。然而，β 细胞 158 和 153 的振幅显著小于 β 细胞 157，尽管它们都连接到 β 细胞 156。总之，在异质网络中仅观察到一个由六个相邻 β 细胞组成的子集表现出协调的去极化。此外，去极化振幅随距振幅最高 β 细胞距离的增加而减小。这些分析共同表明，细胞 141 的较高活动不足以克服其耦合相邻 β 细胞的电紧张负荷。

#figblock("5.4", [具有均质（左列）和异质细胞特性（右列）的人体胰岛在不同时间步的膜电位。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch5_fig5_4_1.png", sub: [(a) $t = 50.00$ s 后均质胰岛中的膜电位。]),
    panel("figures/ch5_fig5_4_2.png", sub: [(b) $t = 50.00$ s 后异质胰岛中的膜电位。]),
    panel("figures/ch5_fig5_4_3.png", sub: [(c) $t = 50.16$ s 后均质胰岛中的膜电位。]),
    panel("figures/ch5_fig5_4_4.png", sub: [(d) $t = 50.16$ s 后异质胰岛中的膜电位。]),
    panel("figures/ch5_fig5_4_5.png", sub: [(e) $t = 50.18$ s 后均质胰岛中的膜电位。]),
    panel("figures/ch5_fig5_4_6.png", sub: [(f) $t = 50.18$ s 后异质胰岛中的膜电位。]),
  )
})

#figblock("5.5", [均质（a）和异质（b）胰岛网络中单个 β 细胞的膜电位时间过程，以及胰岛网络细胞间接触的示意子集（c）。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch5_fig5_5_a.png", sub: [(a) 均质胰岛网络中一个 β 细胞的膜电位时间过程。]),
    panel("figures/ch5_fig5_5_b.png", sub: [(b) 异质胰岛网络中六个相邻 β 细胞的膜电位时间过程。]),
  )
  v(0.35em)
  align(center, box(width: 55%)[
    #panel("figures/ch5_fig5_5_c.png", sub: [(c) 胰岛网络细胞间接触的子集，显示细胞 141 的相邻细胞。])
  ])
})

== 5.4　讨论

在本研究中，我们提供了一个工作流，用于创建反映实验数据的异质模型群体，进而研究这种异质性对耦合胰腺 β 细胞网络的影响。敏感性分析是缩小参数空间并加速模型拟合与优化过程的第一步，同时可了解模型如何响应参数变化。在本研究中，我们使用与 Meier 等人 [32] 相似的线性缩放技术来缩放单个参数，这相对于 Monte Carlo 和贝叶斯方法 [33] 而言较为初步。参数选择基于 2 倍和 0.5 倍缩放，因为这些缩放产生了稳健的变化而未产生非生理行为。图 5.2 还表明参数以非线性方式变化。例如，$V_"hNaLow"$ 降低 0.5 倍导致峰值 $I_"Ca"$ 和晚期 $I_"Ca"$ 增加超过 2 倍，而将该参数增加 2 倍并未显著改变峰值 $I_"Ca"$ 和晚期 $I_"Ca"$。尽管如此，通过线性敏感性分析识别出的参数为 GA 提供了良好的起点，并通过将参数空间缩小到仅 9 个参数，大幅提高了计算效率。

一个主要的初始假设是，在参数空间内实施对数正态变异将产生早期和晚期外排、早期与晚期 $"Ca"^(2+)$ 电流峰值以及峰值 $"Na"^+$ 电流的偏态分布，同时产生 $"Na"^+$ 电流半失活的双高斯分布。我们的发现验证了这一假设，表明优化后的最终模拟群体与实验分布紧密对齐（如图 5.3 所示）。这一结果印证了若干先前研究 [34, 35] 的见解。鉴于模拟分布中观察到的一致性，可以可信地声称模拟群体反映了实验电生理指标中观察到的固有异质性。

通过我们的 SKNM 网络仿真，我们表明随机应用受实验约束的电生理异质性倾向于稳定耦合人类 β 细胞网络的整体行为。此外，我们未能基于细胞间异质性在网络中观察到局部专门化的功能角色。尽管存在局部重要电紧张同步的明确例子，但电紧张负荷过大，无法允许更广泛的影响以及再生的局部或全局激活。相邻细胞的特性在决定这种局部电紧张负荷方面很重要。这可以在图 5.5b 和图 5.5c 中看到，其中电紧张距离（距源细胞 141 的细胞数）在决定其响应方面不如耦合细胞的特性重要。因此，要观察到典型的枢纽细胞或领导细胞角色，可能需要对细胞特性进行非随机分布，或者减少或区域化细胞间耦合。这些关系需要进一步评估，现在可以通过从实验数据集中提取亚群并将这些参数集应用于胰岛特定区域来在未来进行研究。

== 5.5　结论

本研究展示了一种将生理上逼真的异质性引入 β 细胞网络模型的通用方法，它结合了模型群体方法与基于细胞的组织电传导模型——SKNM。由于将异质性（从拟合群体中获得）随机应用于网络模型并未立即产生典型的葡萄糖响应或实验观察到的网络内功能专门化，因此需要进一步研究以确定细胞表型区域相似性或细胞间耦合实现这些行为的潜力。

本工作为生成由近期大规模实验数据集驱动的人类胰岛异质模型定义了一个初始框架。这类模型可能有助于理解细胞间异质性在驱动网络行为特定方面的作用。

== 参考文献

#reflist((
  [Steffen Walherr. Estimation methods for heterogeneous cell population models in systems biology. *Journal of Royal Society*, October 2018.],
  [Kara Rogers. *islets of Langerhans*, volume 2. Encyclopedia Britannica, 2022.],
  [Joseph W. Kim, John Z.Q. Luo, and Luguang Luo. Chapter 10 - bone marrow mesenchymal stem cells as a new therapeutic approach for diabetes mellitus. In Xiao-Dong Chen, editor, *A Roadmap to Non-Hematopoietic Stem Cell-based Therapeutics*, pages 251–273. Academic Press, 2019.],
  [Richard KP Benninger and Vira Kravets. The physiological role of β-cell heterogeneity in pancreatic islet function. *Nature Reviews Endocrinology*, 18(1):9–22, 2022.],
  [Gabriela Da Silva Xavier and Guy A. Rutter. Metabolic and functional heterogeneity in pancreatic ß cells. *Journal of Molecular Biology*, 432(5):1395–1406, 2020. Islet Biology in Type 2 diabetes.],
  [Natalie R. Johnston, Ryan K. Mitchell, Elizabeth Haythorne, Maria Paiva Pessoa, Francesca Semplici, Jorge Ferrer, Lorenzo Piemonti, Piero Marchetti, Marco Bugliani, Domenico Bosco, Ekaterine Berishvili, Philip Duncanson, Michael Watkinson, Johannes Broichhagen, Dirk Trauner, Guy A. Rutter, and David J. Hodson. Beta cell hubs dictate pancreatic islet responses to glucose. *Cell Metabolism*, 24(3):389–401, 2016.],
  [Joan Camunas-Soler, Xiao-Qing Dai, Yan Hang, Austin Bautista, James Lyon, Kunimasa Suzuki, Seung K. Kim, Stephen R. Quake, and Patrick E. MacDonald. Patch-seq links single-cell transcriptomes to human islet dysfunction in diabetes. *Cell Metabolism*, 31(5):1017–1031.e4, May 2020.],
  [Eric A. Sobie. Parameter Sensitivity Analysis in Electrophysiological Models Using Multivariable Regression. *Biophysical Journal*, 96(4):1264–1274, February 2009.],
  [Stefano Morotti and Eleonora Grandi. Logistic regression analysis of populations of electrophysiological models to assess proarrythmic risk. *MethodsX*, 4:25–34, January 2017.],
  [Michela Riz, Matthias Braun, and Morten Gram Pedersen. Mathematical modeling of heterogeneous electrophysiological responses in human β-cells. *PLoS Computational Biology*, 10(1):e1003389, January 2014.],
  [Matthias Braun, Reshma Ramracheya, Martin Bengtsson, Quan Zhang, Jovita Karanauskaite, Chris Partridge, Paul R Johnson, and Patrik Rorsman. Voltage-gated ion channels in human pancreatic beta-cells: electrophysiological characterization and role in insulin secretion. *Diabetes*, 57(6):1618–28, 2008.],
  [The MathWorks Inc. Global optimization toolbox version 4.8.1 (r2023a), 2023.],
  [The MathWorks Inc. Parallel computing toolbox version 7.8 (r2023a), 2023.],
  [Karoline Jæger and Aslak Tveito. *Derivation of a Cell-Based Mathematical Model of Excitable Cells*, pages 1–13. Springer International Publishing, 10 2020.],
  [Aslak Tveito, Karoline Jæger, Miroslav Kuchta, Kent-Andre Mardal, and Marie Rognes. A cell-based framework for numerical modeling of electrical conduction in cardiac tissue. *Frontiers in Physics*, 5, 10 2017.],
  [Karoline Jæger, Andrew Edwards, Wayne Giles, and Aslak Tveito. From millimeters to micrometers; re-introducing myocytes in models of cardiac electrophysiology. *Frontiers in Physiology*, 12, 10 2021.],
  [Ada Ellingsrud, Andreas Solbrå, Gaute Einevoll, Geir Halnes, and Marie Rognes. Finite element simulation of ionic electrodiffusion in cellular geometries. *Frontiers in Neuroinformatics*, 14:11, 03 2020.],
  [Ada Ellingsrud, Cécile Daversin-Catty, and Marie Rognes. *A Cell-Based Model for Ionic Electrodiffusion in Excitable Tissue*, pages 14–27. Springer International Publishing, 10 2020.],
  [Åshild Telle, James Trotter, Xing Cai, Henrik Finsberg, Miroslav Kuchta, Joakim Sundnes, and Samuel Wall. A cell-based framework for modeling cardiac mechanics. *Biomechanics and Modeling in Mechanobiology*, 22, 01 2023.],
  [Karoline Jæger and Aslak Tveito. Efficient, cell-based simulations of cardiac electrophysiology; the kirchhoff network model (knm). *NPJ systems biology and applications*, 9:25, 06 2023.],
  [Karoline Jæger and Aslak Tveito. The simplified kirchhoff network model (sknm); a cell-based reaction-diffusion model of excitable tissue. Unpublished, 2023.],
  [Gerardo J. Félix-Martínez, Aurelio N. Mata, and J. Rafael Godínez-Fernández. Reconstructing human pancreatic islet architectures using computational optimization. *Islets*, 12(6):1–13, 2020.],
  [Gerardo J. Félix-Martínez and J. R. Godínez-Fernández. Comparative analysis of reconstructed architectures from mice and human islets. *Islets*, 14(1):23–35, 2021.],
  [Habo J. Jongsma and Ronald Wilders. Gap junctions in cardiovascular disease. *Circulation Research*, 86(12):1193–1197, 2000.],
  [J Takeda, M Gidh-Jain, L Z Xu, P Froguel, G Velho, M Vaxillaire, D Cohen, F Shimada, H Makino, and S Nishi. Structure/function studies of human beta-cell glucokinase. enzymatic properties of a sequence polymorphism, mutations associated with diabetes, and other site-directed mutants. *J. Biol. Chem.*, 268(20):15200–15204, July 1993.],
  [M Gidh-Jain, J Takeda, L Z Xu, A J Lange, N Vionnet, M Stoffel, P Froguel, G Velho, F Sun, and D Cohen. Glucokinase mutations associated with non-insulin-dependent (type 2) diabetes mellitus have decreased enzymatic activity: implications for structure/function relationships. *Proceedings of the National Academy of Sciences*, 90(5):1932–1936, March 1993.],
  [Peter M. Fernandes, James Kinkead, Iain McNae, Paul A.M. Michels, and Malcolm D. Walkinshaw. Biochemical and transcript level differences between the three human phosphofructokinases show optimisation of each isoform for specific metabolic niches. *Biochemical Journal*, 477(22):4425–4441, November 2020.],
  [Michael J. Mac Donald. Does glyceraldehyde enter pancreatic islet metabolism via both the triokinase and the glyceraldehyde phosphate dehydrogenase reactions? *Archives of Biochemistry and Biophysics*, 270(1):15–22, April 1989.],
  [Matthias Braun, Reshma Ramracheya, Martin Bengtsson, Quan Zhang, Jovita Karanauskaite, Chris Partridge, Paul R. Johnson, and Patrik Rorsman. Voltage-gated ion channels in human pancreatic β-cells: Electrophysiological characterization and role in insulin secretion. *Diabetes*, 57(6):1618–1628, June 2008.],
  [R Bränström, Craig A Aspinwall, S Vålimåki, C-G Östensson, A Tibell, M Eckhard, H Brandhorst, BE Corkey, P-O Berggren, and O Larsson. Long-chain coa esters activate human pancreatic beta-cell k atp channels: potential role in type 2 diabetes. *Diabetologia*, 47:277–283, 2004.],
  [Barbara Rosati, Piero Marchetti, Olivia Crociani, Marzia Lecchi, Roberto Lupi, Annarosa Arcangeli, Massimo Olivotto, and Enzo Wanke. Glucose-and arginine-induced insulin secretion by human pancreatic β-cells: the role of HERG K+ channels in firing and release. *The FASEB Journal*, 14(15):2601–2610, 2000.],
  [Stefan Meier, Adaïa Grundland, Dobromir Dobrev, Paul G. A. Volders, and Jordi Heijman. In silico analysis of the dynamic regulation of cardiac electrophysiology by kv11.1 ion-channel trafficking. *The Journal of Physiology*, 601(13):2711–2731, February 2023.],
  [Brodie A. J. Lawson, Christopher C. Drovandi, Nicole Cusimano, Pamela Burrage, Blanca Rodriguez, and Kevin Burrage. Unlocking data sets by calibrating populations of models to data density: A study in atrial electrophysiology. *Science Advances*, 4(1), January 2018.],
  [Trine Krogh-Madsen, Eric A. Sobie, and David J. Christini. Improving cardiomyocyte model fidelity and utility via dynamic electrophysiology protocols and optimization algorithms. *The Journal of Physiology*, 594(9):2525–2536, 2016.],
  [Trine Krogh-Madsen, Anna F. Jacobson, Francis A. Ortega, and David J. Christini. Global Optimization of Ventricular Myocyte Model to Multi-Variable Objective Improves Predictions of Drug-Induced Torsades de Pointes. *Frontiers in Physiology*, 8, 2017.],
))
