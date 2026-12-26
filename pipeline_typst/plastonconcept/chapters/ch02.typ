#import "../template.typ": *
#import "../cetz_figs.typ": *

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[第 2 章　基于自由能的金属缺陷形核动力学与热力学原子尺度研究——塑性应变载体“塑变子”]

#align(center)[#text(size: 9.8pt, fill: luma(70))[Shigenobu Ogata]]

#v(0.45cm)

== 2.1 引言

与倾向于以更宽泛、更均匀的应变分布发生的弹性变形不同，塑性变形以更为局域化的方式推进。它通过局部原子尺度缺陷的形核与迁移来实现，这些缺陷包括晶体中的位错、位错偶极子（disconnection）、向错、空位/杂质/间隙原子，以及玻璃中的剪切转变区。如上一节所述，这些缺陷在本书中被统称为“塑变子”（plaston）。在金属等可塑性变形的材料中，这些缺陷充当塑性应变的“载体”，通过其运动释放弹性拉伸/压缩（降低内部弹性应变能）。这些缺陷活动最终引起材料结构与织构的变化（例如相变、孪生、层错形成、裂纹扩展与钝化、表面形貌变化、晶粒长大与转动，以及玻璃弛豫）。在塑性及其动力学中，温度和应力相关的变形动力学（例如应变速率及其对温度和应力的依赖性）是关键因素。这些因素常常通过改变可用缺陷活动的动力学，从而改变材料中的主导变形过程。例如，随着应力增加和/或温度降低，蠕变中的主导变形过程会从扩散型（原子扩散以及晶界（GB）迁移与滑动）转变为更具位移型（位错滑移）的过程（Wang 等，2011）。因此，研究不同温度和应力条件下所有可用的缺陷活动及其相应的动力学，对于理解并进而控制塑性动力学至关重要。

问题在于，为了理解和控制塑性动力学，可以做些什么。一个可能的答案是：针对可用的缺陷活动，选取合适的校正变量（corrective variable，CV），揭示其自由能景观。自由能景观通过激活能直接提供与缺陷动力学相关的信息，激活能被定义为所考虑缺陷活动的局部平衡态与鞍点态之间的自由能差。此外，动力学的温度和应力依赖性可由自由能的相应依赖性通过激活体积和激活熵等激活参数自然地描述出来。再者，热力学可根据局部平衡态之间的自由能差得到完整描述。因此，一旦理解了涵盖可能（可及）缺陷活动的自由能景观，材料在任意温度和应力条件下的塑性动力学便可被完整定义和预测。基于可靠能量描述的原子尺度建模方法，如密度泛函理论和精细的原子间相互作用，是阐明缺陷活动自由能景观的有力工具，因为这些活动通常处于原子尺度。幸运的是，近期原子尺度建模方法取得了实质性进展，已能阐明自由能景观。

值得注意的是，正如经典形核理论所述，自由能景观在许多情况下呈现出多尺度特征。例如，依据自由能概念研究材料中形核位点的位错形核过程，可以揭示位错环扩展过程中某一环尺寸下的鞍点构型。然而，仔细考察位错线的一段及其在原子尺度上的运动，可以揭示出“局部”鞍点，这些鞍点归因于各段依次克服佩尔斯势垒的运动。所有这些鞍点都对位错环形核的动力学有贡献；然而，前者定义了整个环形核过程的激活自由能垒。

本节从自由能的角度介绍关于塑变子动力学与热力学的原子尺度建模研究，例如形变孪晶的形核以及位错的异质与均匀形核。

== 2.2 六方密排镁中由“shuffling”主导的 {10̄12}⟨10̄1̄1⟩ 形变孪晶（Ishii 等，2016）

在形变孪晶（DT）中（Christian Mahajan，1995），晶体转变为具有转变应变 εfinal 的镜像构型，其是与位错同等重要的变形模式。尽管已开展了大量原子尺度的 DT 模拟与实验，DT 的形核路径与动力学仍不明确。这些问题在塑性研究中仍存争议。形核路径与动力学必然由孪晶界形核与迁移主导，而后者可由局部原子尺度的剪切变形驱动。在许多情况下，原子层间滑移即可实现原子尺度的局部剪切变形。然而，在某些情形下，例如下述六方密排（HCP）情形，由于激活吉布斯自由能较低，会发生更复杂的原子运动，如非仿射原子“shuffling”。

1̄210

（Ishii 等，2016）。四原子超胞形状由红色虚线描绘

图 2.1 给出了在 $sigma = 0$ 时，对应于 $chevron.l 1 overline(2) 1 0 chevron.r$ 的完美（$lambda = 0$）与孪晶（$lambda = 1$）HCP 原子结构。包含原子 A、B、C 和 D 的四原子超胞（$"M" = 4$）是呈现 $\{10 overline(1) 2\}chevron.l 10 overline(1) overline(1) chevron.r$ 孪晶剪切变形过程中原子排布所需的最小晶格对应模式单元（Li 和 Ma，2009；Wang 等，2013）。该变形单元具有在几何上独立于晶格应变的内禀自由度。重要的是，外部应力无法独立于晶格应变来控制这些内禀自由度，即所谓的非仿射原子“shuffling”（非仿射原子重排），因为这些内禀自由度仅仅是仿射晶格应变的“奴隶”。然而，实际变形发生在有限温度下。热涨落由热能引起。热能可以独立于晶格应变扰动内禀自由度（即将这些自由度从奴役状态中解放出来）并激发它们。因此，仅靠施加应力往往无法达到吉布斯自由能景观上的失稳点（鞍点），而在该点处软模主要沿非仿射原子重排方向分布。于是，在零温下施加应力的方法可能无法发现这些失稳点。在由晶格应变与重排自由度张成的空间中构建吉布斯自由能景观可以解决这一问题，从而能够在考虑仿射晶格应变之外的非仿射原子重排的情况下，估计最小能量路径（MEP）及相应的激活吉布斯自由能。

#figimg("2.1", [完整六方密排（HCP）构型与孪晶六方密排构型的原子排列], "/figures/fig_2_1.png", width: 83%)

用于表示重排自由度的标量（Ishii 等，2016）定义为

#eqn("2.1")[$ "I" equiv (bold("s") - bold("s")_"ini")^"T" "H"^"T" "H" (bold("s")_"fin" - bold("s")_"ini") / "M" $]

其中，$"s"_"ini"$ 与 $"s"_"fin"$ 分别表示在给定 $sigma$ 下，标记原子在变形前（$lambda = 0$）与变形后（$lambda = 1$）的内坐标。需要注意的是，式（2.1）中的 $"s"$ 差值对应于不施加周期性边界条件（PBC）回绕时的内坐标变化。$"I"$ 的单位为 $"Å"^2$。当变形完成时，$"I"$ 表示非仿射位移均方值（MSDs）的含义。晶体从参考构型转变为应变为 $epsilon_"final"$ 的另一构型。用于描述变形的超胞可视为一种不可约晶格对应模式，其尺寸可以大于母相晶格的初基胞。该变形可在原子尺度上表示为

#eqn("2.2")[$ "x"_"m" (lambda) = "H" (lambda) "s"_"m" (lambda), quad "H" (lambda) = "R" (lambda) ("I" + 2 epsilon (lambda))^(1/2) "H"_0, $]

其中 $bold("x")_"m"$ 表示笛卡尔坐标，$lambda$ 表示反应进度变量（标量），$bold("s")_"m" = ["s"_("m" 1); "s"_("m" 2); "s"_("m" 3)] in [0, 1)$ 指周期性边界条件（PBC）下原子 $"m"$ 的约化坐标矢量。此外，$bold("H") = [bold("h")_1 bold("h")_2 bold("h")_3]$ 是一个 $3 times 3$ 矩阵，其中 $bold("h")_1$、$bold("h")_2$ 和 $bold("h")_3$ 分别对应超胞的三个棱矢量，$"m" = 1, ..., "M"$ 为超胞中的原子索引。$(bold("I") + 2 bold(epsilon)(lambda))^(1/2)$ 和 $bold("R")(lambda)$ 分别是与变形梯度的无旋转部分和旋转部分相对应的方程分量，其中 $bold(epsilon)(lambda)$ 表示相对于初始构型的拉格朗日应变。

随后，可以在恒定外部应力 $sigma$ 下基于从头算第一性原理计算，计算具有最小 $"M"$ 的最小能量路径（MEP），从而得到以 $sigma$ 为参数的激活吉布斯自由能 $"G"(lambda, sigma)$ 随反应坐标 $lambda$ 的变化关系。可以采用诸如微动弹性带（NEB）方法（Jonsson 等，1998）之类的算法来获得 MEP，并确定 MEP 上的鞍点：

#eqn("2.3")[$ "Q"(sigma) equiv "G"(lambda^*, sigma) - "G"(0, sigma) $]

在联合的 $epsilon times.o "s"$ 空间上（Sheppard 等，2012），其中 $lambda = 0$ 和 $1$ 分别表示变形前和变形后的状态，$lambda^*$ 表示在恒定外部应力 $sigma$ 下的鞍点。吉布斯自由能景观可以通过改变 $epsilon$ 和 $"s"$ 利用从头算第一性原理计算进行数值估算。

#eqn("2.4")[$ "G"(epsilon, "s", sigma) equiv "U"(epsilon, "s") - "W"(epsilon, sigma), $]

其中 $"W"(epsilon, sigma)$ 是恒定外部柯西应力 $sigma$ 所做的功（Wang 等，1995）：

#eqn("2.5")[$ "W"(epsilon, sigma) equiv integral_0^1 "dif" "l" det abs("J"(eta = "l" epsilon) "H"_0) times "Tr" ["J"^(-1)(eta = "l" epsilon) sigma "J"^(-"T")(eta = "l" epsilon) epsilon], $]

其中 $eta = "l" epsilon = 1/2 ("J"^"T" "J" - "I")$ 表示拉格朗日应变张量，$"J"$ 表示相应的变形梯度张量，

#eqn("2.6")[$ "J" = "R" ("I" + 2 eta)^(1/2) $]

其中 R 是一个附加的旋转矩阵，满足 $"R"^"T" "R" = "I"$，当选定相变坐标系的约定后，该矩阵即被完全确定。尽管此时已用式（2.4）定义了 $"G"(epsilon, "s", sigma)$，但由于 $epsilon times "s"$ 空间是 $3"M" + 6$ 维的，直接将其可视化十分困难。因此，可以借助式（2.1）来辅助可视化。通过对超胞系统中除 $gamma$ 和 $"I"$ 之外的所有自由度实施能量最小化，我们可以唯一地计算出 $"G"(gamma, "I", sigma)$：

#eqn("2.7")[$ "G"(gamma, "I", sigma) equiv min_(epsilon in gamma, "s" in "I") "G"(epsilon, "s", sigma) $]

图 2.2 给出了在不同外部柯西剪应力（孪生方向上的 $sigma_("y" "z") = sigma_("z" "y") = 0.0$、1.0 和 2.0 GPa）下得到的吉布斯自由能景观 $Delta "G"(gamma, "I")$。吉布斯自由能景观上的红色曲线表示在这些外部剪应力下从原始构型到孪晶构型的 MEP，这些路径由 NEB 方法确定。外部剪应力的变化会改变孪生前后平衡态的位置以及鞍点。值得注意的是，鞍点位于 $"I"$ 为有限值的位置，且 MEP 与 $"I"$ 轴的平行程度高于其与 $gamma$ 轴的平行程度，这表明

#figimg("2.2", [在 $sigma_("yz") = sigma_("zy") =$ a 0.0、b 1.0 和 c 2.0 GPa 时的吉布斯自由能景观 $Delta "G"(gamma, "I")$。红色虚线曲线表示形变孪晶过程的最小能量路径（MEPs）（Ishii et al. 2016）], "/figures/fig_2_2.png", width: 47%)

$"I"$ 主导形变孪晶（DT）过程。在这种情况下，仅达到剪切应变 $gamma$ 不足以克服激活吉布斯自由能势垒。图 2.4a 给出了不同外部剪切应力下沿 MEP 的吉布斯自由能分布。吉布斯自由能势垒随外部剪切应力的变化如图 2.4b 所示。为验证上述讨论，独立进行了两次 NEB 计算：（1）关于内部原子构型 $"I"$，其中超胞形状在预定义外部应力下弛豫（$"I"$ 控制 NEB）；（2）关于 $gamma$，其中内部原子构型 $"s"$ 针对每个超胞框架形状进行弛豫（$gamma$ 控制 NEB）。在图 2.4b 中，比较了两种计算的吉布斯自由能势垒；结果表明，使用 $"I"$ 控制 NEB 获得的吉布斯自由能势垒与使用二维吉布斯自由能景观获得的结果一致。另一方面，采用 γ 控制 NEB 得到的吉布斯自由能势垒显著大于采用 I 控制 NEB 得到的结果。这些结果清楚地表明，形变孪晶（DT）对应的是以 I 为主导（非仿射位移主导）的变形，而非以 γ 为主导。因此，由于声子在有限温度下能够拨动“内部齿轮”，孪晶结构可以首先在不产生局部剪切应变的情况下生成。在拨动内部齿轮之后，局部 γ 随后可以沿孪晶构型自发弛豫。由于这些过程在 DT 过程中实际上几乎同时发生，因此无法通过观察 DT 的原子运动来判断是以 I 为主导还是以 γ 为主导。要深入理解其基本机制，需要进行吉布斯自由能景观分析。图 2.3 展示了无应力条件下沿 MEP 的原子位置与超胞形状变化。可以清晰地观察到，超胞形状发生均匀变化（剪切应变），同时 A–B 键与 C–D 键发生交错旋转。直观上，仅依靠沿形变孪晶（DT）方向施加的外部剪切应力，很难实现后一种键旋转行为。图 2.4b 表明，在无热条件下，若要通过 γ 控制机制在吉布斯自由能变化为 ΔG meV/atom 时实现形变孪晶，需要施加高达约 3.0 GPa 的临界外部剪切应力；而在有限温度下，所需的外部剪切应力要低得多，因为热能会激活系统朝 I 方向演化。

#figimg("2.3", [沿最小能量路径的原子位置与超胞形状变化（Ishii 等，2016）。绿色和黑色原子位于不同的原子层。], "/figures/fig_2_3.png", width: 83%)

#figimg("2.4", [a 沿最小能量路径的吉布斯自由能分布；b 沿最小能量路径的能垒随外加剪切应力变化的变化。图 (b) 表明 DT 过程以 I 为主导，因为 I 控制的 NEB 的吉布斯能垒再现了使用二维吉布斯自由能景观（2D-land）获得的吉布斯自由能垒（Ishii et al. 2016）], "/figures/fig_2_4.png", width: 93%)

因此，采用适当反应坐标（如 I 和 γ）构建的自由能景观，成功描述了 HCP 中由“shuffling”主导的形变孪晶所隐藏的鞍点。值得注意的是，由“shuffling”主导的变形不应仅限于 HCP 形变孪晶；它应当普遍存在，因而也应在 FCC 和 BCC 金属、玻璃以及具有复杂晶体结构的陶瓷的剪切变形中被发现。

== 2.3 晶界位错形核（Du 等，2016）

界面缺陷引发的位错形核主导着体积受限且塑性变形载体数量有限和/或活性受限的材料的塑性变形。例如，

界面缺陷处的位错形核主导着体积受限材料的塑性变形，这类材料中塑性变形载体的数量和/或活动能力可能有限。例如，具有高强度的纳米晶金属在低温和高应变速率下的塑性变形，是由晶界处的位错形核所主导的（Wang 等，2011）；这种位错形核所需的激活应力高于通常位错运动所需的应力。分子动力学（MD）是研究晶界位错形核的最佳工具之一，因为形核事件是原子尺度的，从而能够对细节进行细致考察。然而，在 MD 模拟中，典型的应变速率约为 $10^6$ $"s"^(-1)$，与实验中的应变速率（约为 $10^(-3)$ $"s"^(-1)$）存在显著差异，这是由于 MD 模拟的时间尺度有限所致。因此，为研究温度和应变率敏感性，可采用加速分子动力学方法，如自适应增强分子动力学（ABMD）（Ishii 等，2012，2013），这也是一种基于自由能的原子尺度建模方法。使用 ABMD 的优势在于，它不仅能直接计算与应力相关的激活自由能，还能直接计算与温度相关的激活自由能。

采用 ABMD 方法研究了在较低外应力和温度条件下，FCC Cu 中 Σ = 9⟨110⟩{221} 对称倾转晶界处位错形核事件；在这些条件下，常规 MD 因位错形核的孕育时间较长而不适用。ABMD 直接估计形核频率（孕育时间）。基于形核频率，可利用过渡态理论计算自由能垒以及激活焓和激活熵。ABMD 方法在原始势上添加一个偏置势（boost potential），该偏置势对“被加速原子”产生加速力以加速事件。偏置势通过 MD 正则系综采样自动构造为预定义 CV 的函数。CV 是被加速原子位置的函数。为将 ABMD 方法应用于位错形核，可将相邻原子面沿滑移方向的相对位移视为 CV。

在 300 K 和 2.8 GPa 下的常规分子动力学模拟中，Σ9 晶界通过集体多位错形核机制在皮秒时间尺度上发射不全位错（图 2.5a、b）。然而，在较低的单轴拉伸应力下（类似于 300 K 和 2.5 GPa 下的情况，此时只能采用加速分子动力学（即 ABMD）），首先在秒的时间尺度上发生“shuffling”辅助的单一位错形核（图 2.5c、d）。这一发现表明，在较低应力下，“shuffling”辅助的单一位错形核机制所表现出的自由能势垒低于集体多位错形核机制所表现出的自由能势垒。为了计算有限温度下的激活自由能 $"Q"(sigma, "T")$，将 ABMD 或常规分子动力学给出的形核频率 $nu(sigma, "T")$ 与 $"Q"(sigma, "T")$ 关联为

#figimg("2.5", [a 集体多位错形核机制的原子尺度位移矢量场，b 按中心对称性着色的相应分位错（Kelchner et al. 1998）。c 塑变子辅助的单一位错形核机制的原子尺度位移矢量场，d 按中心对称性着色的相应分位错。Du et al. (2016) 转载图，经 [Du JP, Wang YJ, Lo YC, Wan L, Ogata S, Physical Review B, 94, 104110 (2016).] 许可，版权 (2016) 归美国物理学会所有], "/figures/fig_2_5.png", width: 92%)

#eqn("2.8")[$ nu(sigma, "T") = "N" nu_0 exp(-"Q"(sigma, "T")/("k"_"B" "T")) $]

其中 $nu_0 tilde 10^11 "s"^(-1)$ 表示尝试频率，其值由 MEP 的曲率计算得到（Zhu 等，2008）；$"N"$ 表示等效形核位点的数目；$"k"_"B"$ 表示玻尔兹曼常数。图 2.6a 给出了激活自由能。在所有温度下，两种机制（即“shuffling”辅助的单一位错形核与集体多位错形核）之间都存在明显的交叉（各曲线的肩部）。此外，在特定 $sigma$ 下，$"Q"(sigma, "T")$ 随 $"T"$ 升高而急剧下降，这表明不全位错形核速率具有强烈的温度依赖性，且激活熵为较大的正值。在实验中，变形测试多在恒定应变速率下进行，并据此估算位错形核应力的应变速率依赖性。在纳米晶金属中，位错形核应力与屈服应力直接相关，因为晶粒内的位错活动受到相当严格的限制。在特定拉伸应变速率下，临界位错形核应力可通过求解以下方程得到（Zhu 等，2008；Weinberger 等，2012）：

#figimg("2.6", [a 塑变子辅助单一位错形核（实心符号）与集体多位错形核（空心符号）机制的激活自由能。0K 能量分布采用自由端微动弹性带方法计算。有限温度能量分布则通过 ABMD（实心符号）和常规 MD（空心符号）构建。b (a) 的放大图（Du 等，2016）。转载自 [Du JP, Wang YJ, Lo YC, Wan L, Ogata S, Physical Review B, 94, 104110 (2016).]，经美国物理学会许可，版权 (2016)。], "/figures/fig_2_6.png", width: 93%)

#eqn("2.9")[$"Q"(sigma, "T")/("k"_"B" "T" "N" nu_0) = ln("k"_"B" "T")/("E" dot(epsilon) Omega(sigma, "T"))$]

其中 $"E"$ 表示表观杨氏模量，$dot(epsilon)$ 表示应变率，$nu_0$ 表示尝试频率，$"N"$ 表示等效形核位点数。为简化起见，图 2.6 中的激活能 $"Q"(sigma, "T")$ 采用两种机制的解析函数进行拟合。激活体积，即激活自由能对应力的导数，可利用拟合得到的解析函数计算。临界形核应力较低的机制可视为特定应变率下的主导机制。图 2.7 给出了临界形核应力随应变率的变化关系。此处，重排辅助的单一位错形核机制与集体多位错形核机制分别发生在低应变率（例如在所评估温度范围内为 $10^(-3) "s"^(-1)$）和高应变率（例如在所考察温度范围内为 $10^9 "s"^(-1)$）下，这一现象已在常规高应变率分子动力学模拟中被观察到。位错形核机制的转变表现为各曲线上的一个拐点，而这一拐点在常规分子动力学模拟中无法被检测到。即使在实验上可实现的应变速率和温度条件下（包括约 $10^1$ $"s"^(-1)$ 至 $10^3$ $"s"^(-1)$ 以及 300 K），也能观察到该机制转变。

#figimg("2.7", [分别对应 shuffling 辅助的单一位错形核与集体多位错形核机制（实线与虚线）的临界形核应力的应变率依赖性。每幅图中均可看到一个明显的机制转变，表现为“拐点”；该拐点无法通过常规分子动力学模拟检测到。Du 等（2016）。转载图，经 [Du JP, Wang YJ, Lo YC, Wan L, Ogata S, Physical Review B, 94, 104110 (2016).] 许可，版权（2016）归美国物理学会所有。], "/figures/fig_2_7.png", width: 69%)

因此，先进的原子尺度建模与基于自由能的分析揭示了晶界处位错形核随温度和应变速率可能发生的机制转变，以及该转变对力学性能的影响。

== 2.4 纳米压痕中的均匀位错形核（Sato 等，2019）

在纳米压痕实验中，在载荷控制条件下可以观察到被称为“pop-in”的位移突跳。特别是首次 pop-in 已被充分研究，因为首次 pop-in 时的压入载荷可以与目标材料的理想强度相关联，从而与均匀位错形核的临界应力相关联（Shim 等，2008；Morris 等，2011；Li 等，2012；Wu 等，2015；Phani 等，2013）。由于均匀位错形核是一个热激活事件，首次 pop-in 载荷表现出强烈的温度和加载速率依赖性，实际上遵循热激活理论（Mann 和 Pethica，1996，1999；Biener 等，2007；Rajulapati 等，2010；Franke 等，2015；Schuh 和 Lund，2004；Schuh 等，2005；Mason 等，2006）。最近，通过基于自由能分析构建均匀形核速率，实现了对首次 pop-in 载荷的温度和加载速率依赖性的原子尺度预测。

Sato 等（2019）提出了一种基于原子尺度建模的多尺度（双尺度）方法，该方法规避了时间尺度问题，由三个步骤组成。该方法利用嵌入原子法原子间势（Mendelev 等，2003；Ravelo 等，2013）在 BCC Fe 和 Ta 上得到了验证。他们首先在低于首次 pop-in 载荷的各种压入载荷下进行简单的分子动力学模拟，并确定压头下方的应力状态（步骤 1）。随后，他们利用完美晶体原子模型，通过叠加步骤 1 中获得的各压入载荷下的应力状态，对均匀位错形核进行 NEB 分析（Henkelman 和 Jönsson，2000），以确定均匀位错形核的压入载荷相关激活能（步骤 2）。接着，利用步骤 2 中获得的压入载荷相关激活能，他们通过解析方法估算了 pop-in 事件的概率分布和临界载荷，以及相应的温度和加载速率依赖性（步骤 3）。各步骤的更多细节描述如下。

（步骤 1）通过对原子模型进行直接的分子动力学纳米压痕模拟（图 2.8），利用原子应力张量分析（Thompson 等，2009）并结合 Voronoi 原子体积（Du 等，1999；Rycroft，2009），确定了局部应力张量。在 Fe 和 Ta 的第一个失稳点处，沿滑移面的应力张量分量（在图 2.8 所示坐标系中）为

#figimg("2.8", [Fe 和 Ta 的 Step 1 纳米压痕模拟原子模型：(a) Fe；(b) Ta（Sato et al. 2019）], "/figures/fig_2_8.png", width: 50%)

#eqn("2.10")[$ sigma_("Fe")^max = mat(-37.8, -23.3, 10.2; -23.3, -42.1, 10.5; 10.2, 10.5, -20.4) "GPa", $]

#eqn("2.11")[$ sigma_("Ta")^max = mat(-21.1, 13.5, 4.7; 13.5, -25.4, -5.0; 4.7, -5.0, -10.6) "GPa". $]

这些应力状态非常复杂，远非纯剪切条件。已知由于材料的弹性各向异性和非线性弹性，非剪切分量会改变晶格失稳的临界应力。有趣的是，尽管 Fe 和 Ta 剪切的是相同的 BCC 结构，它们却表现出不同的应力状态。这一差异归因于它们不同的弹性各向异性。因此，Fe 和 Ta 的第一失稳点（位错形核点）也不同（图 2.9）。

#figimg("2.9", [图像显示 Fe (a) 和 Ta (b) 首次弹出前后的情况（Sato 等，2019）；颜色表示中心对称参数（Kelchner 等，1998）], "/figures/fig_2_9.png", width: 79%)

（第 2 步）采用 NEB 方法确定了均匀位错形核的激活能与压痕载荷之间的关系。为了用完美晶体模型模拟实际压痕载荷下压头下方的位错形核事件，需使该位置的实际应力达到第 1 步中得到的最大分切应力。通过使超胞形状发生变形，将该应力叠加到包含完美晶体的超胞上（图 2.10）。在 NEB 计算过程中，应变超胞的形状保持固定。可以合理地将无位错环的完美晶体和 $(overline(1)10)$ 面上带位错环的晶体分别选作 NEB 的初始和最终构型。图 2.11 给出了沿最小能量路径的典型能量变化及相应的位错环状态（Fe 和 Ta 分别在 P = 1.73 × 10⁻² µN 与 P = 4.01 × 10⁻² µN、z_ind = 0.080 nm 与 z_ind = 0.102 nm 条件下）。与压入载荷相关的激活能 $"E"("P")$ 对应于初始构型（完整晶体）与鞍点构型（含位错环胚）之间的势能差。图 2.12 给出了 $"E"("P")$，其以压头半径 $"R"$ 的平方归一化。在 Fe 和 Ta 中，$"E"("P")$ 均随压入载荷增大而单调降低（Barnoush 等，2010）。Ta 的激活能高于 Fe。$"E"("P")$ 可用 Kocks 等（1975）提出的形式合理拟合，

#figimg("2.10", [压头下方应力状态与 NEB 模型的叠加（Sato 等，2019）], "/figures/fig_2_10.png", width: 77%)

#figimg("2.11", [位错环形核及在最大分切应力位置沿最小能量路径的势能变化（Sato et al. 2019）], "/figures/fig_2_11.png", width: 93%)

#figimg("2.12", [压痕载荷相关的位错环形核激活能 $"E"("P")$。实线为拟合曲线（Sato et al. 2019）], "/figures/fig_2_12.png", width: 55%)

$ "E"("P") = "E"_0 {1 - ("P" / "P"_"c")^alpha}^beta $，

其中 $"E"_0$ 表示无应力条件下的激活能，$"P"_"c"$ 表示失稳点处的压入载荷，$alpha$ 与 $beta$ 为参数。

这种双尺度建模——包括通过分子动力学压入模拟获得应力分布（尺度 1）以及通过 NEB 分析确定激活能（尺度 2）——隐含地假定了压头下方应力分布的尺度不变性。当压头半径远大于鞍点处的位错环尺寸时，该假设是合理的。

（尺度 2）隐含地假设了压头下方应力分布的尺度不变性。当压头半径远大于鞍点处的位错环尺寸时，该假设是合理的。换言之，在位错环区域内应力必须近似为常数。

（第 3 步）最后，为估计首次弹出载荷的温度依赖性与加载速率依赖性，必须确定位错形核相对于压入载荷的概率分布。根据过渡态理论，弹出事件的概率分布 $"p"("P")$ 与累积概率 $"Q"("P")$ 可表示为

#eqn("2.12")[$ "p"("P") = ("k"("P") exp(-dot("P")^(-1) integral_0^"P" "k"("P"') "dif" "P"')) / (1 - exp(-dot("P")^(-1) integral_0^("P"_"c") "k"("P"') "dif" "P"')) , $]

#eqn("2.13")[$ "Q"("P") = integral_0^"P" "p"("P") "dif" "P" , $]

其中

#eqn("2.14")[$ "k"("P") = sum_"i" "k"_0 ("R"_"i") exp(-("G"("P", "R"_"i"))/("k"_"B" "T")) , $]

#eqn("2.15")[$ "G"("P", "R"_"i") = "E"("P", "R"_"i") (1 - "T"/"T"_"m") . $]

$"k"("P")$ 表示与载荷 $"P"$ 相关的位错形核速率，$"G"("P", "R"_"i")$ 是带有温度依赖因子 $(1 - "T"/"T"_"m")$ 的激活自由能（Zhu 等，2008），其中 $"T"$ 表示绝对温度，$"T"_"m"$ 可近似取为熔点温度，$"k"_"B"$ 表示玻尔兹曼常数，$"k"_0$ 表示形核位置 $"i"$ 处的尝试频率，$"R"_"i"$ 表示可能形核位置 $"i"$ 的位置，$"N"$ 表示可能形核位置的数量。$"E"("P", "R"_"i")$ 指的是形核位置 $"i"$ 在 0 K 时的激活能。这里假设最大分切应力位置处的形核主导形核速率 $"k"("P")$，因为高应力点应当高度局域化。此外，位错形核速率随切应力呈指数下降；因此，

#eqn("2.16")[$ "k"("P") approx "N"_("eq") "k"_0 ("R"_("MRSS")("P")) exp(-("G"("P", "R"_("MRSS")("P")))/("k"_"B" "T")), $]

其中，对于 BCC，$"N"_("eq") = 8$，等于等效滑移系的数量，并且

$"RMRSS"("P")$ 表示在压痕载荷 $"P"$ 下呈现最大分切应力的位置。图 2.13 和图 2.14 给出了累积概率 $"Q"("P")$ 随温度和加载速率变化的计算结果。首次 pop-in 载荷随温度升高和加载速率降低而减小，这与在其他实验研究（Biener 等，2007；Rajulapati 等，2010；Franke 等，2015）中观察到的一致，也符合理论预期（Schuh 和 Lund，2004）。Fe 的 pop-in 载荷对温度和加载速率的敏感性均高于 Ta。

#figimg("2.13", [预测的 $"a"$ Fe 和 $"b"$ Ta 中 pop-in 累积概率的温度依赖性。载荷按 $"R"_"sim"$ 的平方归一化（Sato et al. 2019）], "/figures/fig_2_13.png", width: 44%)

#figimg("2.14", [预测的纳米压痕加载速率依赖性：在 $"T" = 300$ K 下，a 为 Fe、b 为 Ta 时 pop-in 累积概率。载荷由 $"R"_"sim"$ 的平方归一化（Sato et al. 2019）], "/figures/fig_2_14.png", width: 44%)

因此，基于原子尺度信息的两尺度建模与自由能景观分析使我们能够预测 pop-in 载荷及其对温度和加载速率的依赖性，而由于空间和时间尺度的限制，这些内容无法用传统的分子动力学模拟方法进行评估。

== 2.5 小结

简要介绍了三项基于自由能的缺陷形核原子尺度研究。最先进的原子尺度建模方法使我们能够准确阐明缺陷形核的自由能景观。

简要介绍了三项基于自由能的缺陷形核原子尺度研究。当前最先进的原子尺度建模方法使我们能够准确阐明缺陷形核的自由能景观，以及在不同温度和应力下的迁移与扩展行为，从而完整描述缺陷的动力学与热力学。下一步是确定如何控制这些动力学与热力学，即如何设计自由能景观并调控材料的塑性以管理其力学性能。众所周知，力学性能可通过控制加载条件（如温度和应变速率）来调控，也可能通过控制化学环境以及管理材料中的织构及其演化与合金化来调控。然而，推断最佳条件仍然具有挑战性，因为这是一个高度非线性的反问题。将原子尺度自由能分析与机器学习技术相结合，可能是克服这一挑战的一种有前景的方法。

致谢 本工作得到日本文部科学省（MEXT）结构材料元素战略计划（ESISM）的资助（资助编号 JPMXP[PHONE]）。

== 参考文献

#refitem([1], [Barnoush A, Dake J, Kheradmand N, Vehoff H (2010) Examination of hydrogen embrittlement in FeAl by means of in situ electrochemical micropillar compression and nanoindentation techniques. Intermetallics 18:1385–1389. https://doi.org/10.1016/j.intermet.2010.01.001])

#refitem([2], [Biener MM, Biener J, Hodge AM, Hamza AV (2007) Dislocation nucleation in bcc Ta single crystals studied by nanoindentation. Phys Rev B 76:165422–1–6. https://doi.org/10.1103/PhysRevB.76. 165422])

#refitem([3], [Christian JW, Mahajan S (1995) Deformation twining. Prog Mater Sci 39:1–157])

#refitem([4], [Du Q, Faber V, Gunzburger M (1999) Centroidal Voronoi tessellations: applications and algorithms. SIAM Rev 41:637–676. https://doi.org/10.1137/S0036144599352836])

#refitem([5], [Du JP, Wang YJ, Lo YC, Wan L, Ogata S (2016) Mechanism transition and strong temperature dependence of dislocation nucleation from grain boundaries: an accelerated molecular dynamics study. Phys Rev B 94(104):110. https://doi.org/10.1103/PhysRevB.94.10411])

#refitem([6], [Franke O, Alcalá J, Dalmau R, Duan ZC, Biener J, Biener MM, Hodge AM (2015) Incipient plasticity of single-crystal tantalum as a function of temperature and orientation. Philos Mag 95:1866–1877. https://doi.org/10.1080/14786435.2014.949324])

#refitem([7], [Henkelman G, Jönsson H (2000) Improved tangent estimate in the nudged elastic band method for ﬁnding minimum energy paths and saddle points. J Chem Phys 113:9978–9985. https://doi.org/ 10.1063/1.1323224])

#refitem([8], [Ishii A, Ogata S, Kimizuka H, Li J (2012) Adaptive-boost molecular dynamics simulation of carbon diffusion in iron. Phys Rev B 85(064):303. https://doi.org/10.1103/PhysRevB.85.064303])

#refitem([9], [Ishii A, Li J, Ogata S (2013) “Conjugate channeling” effect in dislocation core diffusion: carbon transport in dislocated bcc iron. PLoS ONE 8:e60586-1–7. https://doi.org/10.1371/journal.pone. 0060586])

#refitem([10], [Ishii A, Li J, Ogata S (2016) Shufﬂing-controlled versus strain-controlled deformation twinning: the case for HCP Mg twin nucleation. Int J Plas 82:32–43])

#refitem([11], [Jonsson H, Mills G, Jacobsen KW (1998) Nudged elastic band method for ﬁnding minimum energy paths of transitions. In: Berne BJ, Ciccotti G, Coker DF (eds) Classical and quantum dynamics in condensed phase simulations. World Scientiﬁc, Singapore])

#refitem([12], [Kelchner CL, Plimpton SJ, Hamilton JC (1998b) Dislocation nucleation and defect structure during surface indentation. Phys Rev B 58:11085–11088. https://doi.org/10.1103/PhysRevB.58.11085])

#refitem([13], [Kocks UF, Argon AS, Ashby MF (1975) Thermodynamics and kinetics of slip, vol 19. Pergamon Press])

#refitem([14], [Li B, Ma E (2009) Atomic shufﬂing dominated mechanism for deformation twinning in magnesium. Phys Rev Lett 103: 035503-1-4. https://doi.org/10.1103/PhysRevLett.103.035503])

#refitem([15], [Li TL, Bei H, Morris JR, George EP, Gao YF (2012) Scale effects in convoluted thermal/spatial statistics of plasticity initiation in small stressed volumes during nanoindentation. Mater Sci Technol 28:1055–1059. https://doi.org/10.1179/1743284712Y.0000000007])

#refitem([16], [Mann AB, Pethica JB (1996) The role of atomic size asperities in the mechanical deformation of nanocontacts. Appl Phys Lett 69:907–909. https://doi.org/10.1063/1.116939])

#refitem([17], [Mann AB, Pethica JB (1999) The effect of tip momentum on the contact stiffness and yielding during nanoindentation testing. Philos Mag A Phys Cond Matter Struct Defects Mech Prop 79:577–592. https://doi.org/10.1080/01418619908210318])

#refitem([18], [Mason JK, Lund AC, Schuh CA (2006) Determining the activation energy and volume for the onset of plasticity during nanoindentation. Phys Rev B 73:054102–1–14. https://doi.org/10.1103/ PhysRevB.73.054102])

#refitem([19], [Mendelev MI, Han S, Srolovitz DJ, Ackland GJ, Sun DY, Asta M (2003) Development of new interatomic potentials appropriate for crystalline and liquid iron. Phil Mag 83:3977–3994. https:// doi.org/10.1080/14786430310001613264])

#refitem([20], [Morris JR, Bei H, Pharr GM, George EP (2011) Size effects and stochastic behavior of nanoindentation pop in. Phys Rev Lett 106:165502–1–4. https://doi.org/10.1103/PhysRevLett.106.165502])

#refitem([21], [Ogata S, Li J, Yip S (2002) Ideal pure shear strength of aluminum and copper. Science 298:807–811. https://doi.org/10.1126/science.1076652])

#refitem([22], [Ogata S, Li J, Yip S (2005) Energy landscape of deformation twinning in bcc and fcc metals. Phys Rev B 71:224102-1-11. https://doi.org/10.1103/PhysRevB.71.224102])

#refitem([23], [Phani PS, Johanns KE, George EP, Pharr GM (2013) A stochastic model for the size dependence of spherical indentation pop-in. J Mater Res 28:2728–2739. https://doi.org/10.1557/jmr.2013.254])

#refitem([24], [Rajulapati KV, Biener MM, Biener J, Hodge AM (2010) Temperature dependence of the plastic ﬂow behavior of tantalum. Philos Mag Lett 90:35–42. https://doi.org/10.1080/09500830903356893])

#refitem([25], [Ravelo R, Germann TC, Guerrero O, An Q, Holian BL (2013) Shock-induced plasticity in tantalum single crystals: interatomic potentials and large-scale molecular-dynamics simulations. Phys Rev B 88:134101–1–17. https://doi.org/10.1103/PhysRevB.88.134101])

#refitem([26], [Rycroft CH (2009) Voro++: a three-dimensional Voronoi cell library in C++. Chaos Interdiscipl J Nonlinear Sci 19:041111. https://doi.org/10.1063/1.3215722])

#refitem([27], [Sato Y, Shinzato S, Ohmura T, Ogata S (2019) Atomistic prediction of the temperature- and loadingrate dependent ﬁrst pop-in load in nanoindentation. Int J Plast 121:280–292. https://doi.org/10. 1016/j.ijplas.2019.06.012])

#refitem([28], [Schuh CA, Lund AC (2004) Application of nucleation theory to the rate dependence of incipient plasticityduringnanoindentation.JMaterRes19:2152–2158.https://doi.org/10.1557/JMR.2004. 0276])

#refitem([29], [Schuh CA, Mason JK, Lund AC (2005) Quantitative insight into dislocation nucleation from high-temperature nanoindentation experiments. Nat Mater 4:617–621. https://doi.org/10.1038/ nmat1429])

#refitem([30], [Sheppard D, Xiao P, Chemelewski W, Johnson DD, Henkelman G (2012) A generalized solid-state nudged elastic band method. J Chem Phys 136(074):103])

#refitem([31], [Shim S, Bei H, George EP, Pharr GM (2008) A different type of indentation size effect. Scripta Mater 59:1095–1098. https://doi.org/10.1016/j.scriptamat.2008.07.026])

#refitem([32], [Thompson AP, Plimpton SJ, Mattson W (2009) General formulation of pressure and stress tensor for arbitrary many-body interaction potentials under periodic boundary conditions. J Chem Phys 131:154107–1–6. https://doi.org/10.1063/1.3245303])

#refitem([33], [Wang J, Li J, Yip S, Phillpot S, Wolf D (1995) Mechanical instabilities of homogeneous crystals. Phys Rev B 52:12627–12635. https://doi.org/10.1103/PhysRevB.52.12627])

#refitem([34], [Wang J, Yadav SK, Hirth JP, Tomé CN, Beyerlein IJ (2013) Pure-shufﬂe nucleation of deformation twins in hexagonal-close-packed metals. Mater Res Lett 1:126–132])

#refitem([35], [Wang YJ, Ishii A, Ogata S (2011) Transition of creep mechanism in nanocrystalline metals. Phys Rev B 224102. https://doi.org/10.1103/PhysRevB.84.22410])

#refitem([36], [Weinberger C, Jennings A, Kang K, Greer J (2012) Atomistic simulations and continuum modeling of dislocation nucleation and strength in gold nanowires. J Mech Phys Solids 60:84–103. https:// doi.org/10.1016/j.jmps.2011.09.010])

#refitem([37], [Wu D, Morris JR, Nieh TG (2015) Effect of tip radius on the incipient plasticity of chromium studied by nanoindentation. Scripta Mater 94:52–55. https://doi.org/10.1016/j.scriptamat.2014. 09.017])

#refitem([38], [Zhu T, J Li AS, Leach A, Gall K (2008) Temperature and strain-rate dependence of surface dislocation nucleation. Phys Rev Lett 100:025502–1–4. https://doi.org/10.1103/PhysRevLett.100. 025502])
