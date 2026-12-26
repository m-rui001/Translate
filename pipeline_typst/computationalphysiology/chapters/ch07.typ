#import "../template.typ": *

#h1[第 7 章　建模假设对脑动脉瘤破裂预测血流动力学应力的影响]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 10.8pt, fill: luma(35))[Guillermo L. Nozaleda, Sofia Poloni, Luca Soliveri, Kristian Valen-Sendstad]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.4pt, fill: luma(75))
    #set par(leading: 0.66em, spacing: 0.24em)
    Guillermo L. Nozaleda：美国加州大学圣迭戈分校机械与航空航天工程系；Sofia Poloni：意大利贝加莫大学工程与应用科学系；\
    Luca Soliveri：意大利马里奥·内格里药理研究所（IRCCS）生物医学工程系；\
    Kristian Valen-Sendstad：挪威 Simula 研究实验室计算生理学系。\
    通讯作者：Kristian Valen-Sendstad（#link("mailto:kvs@simula.no")[#text("kvs@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　据估计约 $3%$ 的人口患有脑动脉瘤，而脑动脉瘤是蛛网膜下腔出血的主要原因。令人信服的证据表明，壁面剪应力（WSS）在血管重塑和血管疾病发展中起作用。由于 WSS 无法直接测量，研究人员借助常规临床实践中的医学图像来模拟计算流体力学（CFD），并研究患者特定的血管状况。他们回顾性分析 WSS 与疾病结局之间的相关性，以寻找未来可用的潜在临床工具。然而，这些模型大多基于会引入变异性和误差的假设。在本工作中，我们研究了非牛顿黏度模型和流入不确定性对常用血流动力学指标预测的影响。我们的结果表明，非牛顿模型和血流量对 CFD 结果有显著影响，凸显了在 CFD 仿真中纳入非牛顿流变学和患者特定血流量测量的必要性。
]

== 7.1　引言

据估计约 $3%$ 的人类人口受到脑动脉瘤的影响，脑动脉瘤是蛛网膜下腔出血的主要诱因 [1]。动脉瘤的形成涉及血管壁内生物过程与血流动力学因素之间复杂的相互作用 [2]。潜在假说认为，异常的 WSS 触发炎症反应，影响动脉壁重塑，并显著促发动脉瘤的发生与进展 [3]。如果动脉壁无法承受这些力，动脉瘤可能破裂，导致高死亡风险 [4]。

因此在动脉瘤管理中，评估破裂风险对临床医生至关重要 [5]。血流动力学因素，特别是 WSS 测量值，是常见的破裂指标。然而，从临床观察中直接测量 WSS 并不可行 [6]。作为替代，研究人员利用常规临床实践中的真实几何结构进行计算流体力学（CFD）仿真，并研究患者特定的血管状况 [7, 8, 9, 10, 11, 12]。尽管如此，CFD 在动脉瘤管理背景下的可靠性仍是一个持续争论的主题。在此背景下，Steinman 近期的综述 [6] 探讨了患者特定 CFD 流水线的每个阶段，强调了变异性和误差来源的影响。这些来源包括成像技术、血液流变学与动脉壁表征、规定的边界条件、分割方法以及求解器数值格式的变化。虽然其中一些变异性可以通过适当的建模加以减轻，但某些假设更难克服，主要原因是缺乏患者特定数据。

血液表现为非牛顿流体，而动脉壁会发生周期性变形。然而，Steinman [6] 认为，将这些特性纳入 CFD 仿真可能带来的潜在益处，可能被所需计算量所抵消。因此，许多研究倾向于采用恒定黏度和刚性壁的简化假设，从而降低计算成本和建模复杂性。尽管已有一些研究探讨这些简化的影响 [13, 14, 15]，但关于恰当建模技术的争论仍未解决。在边界条件方面，采用适当的缩放定律来确定合理的流出率非常重要 [16]。至于流入率，普遍缺乏患者特定数据使得必须依赖估计。这成为首要局限，尤其是因为 WSS 的大小和分布对这些规定值的变化高度敏感 [13, 17]。此外，还应仔细考虑模型截断位置和直径测量，以确保结果准确 [6]。关于求解器数值格式，Valen-Sendstad [18] 表明，与采用细密空间和时间离散的高阶方法相比，动脉瘤 CFD 中常用的格式、网格和时间步长可能会抑制流动不稳定性并改变应力分布。另一方面，Khan 等人 [19] 警告不要依赖商业软件的默认格式。此外，许多研究假设层流并采用耗散格式以保持稳定性，这可能影响精度。因此，获得可靠的数值解需要先进的格式、避免层流假设、确保最小耗散以及细密离散。我们的工作考虑了这些方面以提高精度和稳健性。

在文献中，大多数研究倾向于评估单一因素对 WSS 的影响。这通常涉及比较采用不同 CFD 设置和方法开展的工作，由于依赖特定的数值方面，可能导致模糊且误导性的结论。为克服这一局限，本研究采取更全面的方法，开展兼顾多种建模假设的分析。主要目标是评估这些不同条件如何影响 CFD 结果，从而进一步理解变异性和误差来源。具体而言，本工作比较了有争议的非牛顿模型的影响与流入率的影响，后者被普遍认为是建模假设中最具影响力的因素之一。

== 7.2　方法

=== 7.2.1　研究人群与设计

从开源 AneuriskWeb 仓库 [20] 中选取了五个动脉瘤几何。这些病例均为颈内动脉（ICA）动脉瘤，以确保分析的一致性。对每个几何，我们进行了四次仿真：i）标准仿真（V0），使用标准流入和恒定黏度；ii）非牛顿黏度模型；iii）血流量减少 $25%$；iv）血流量增加 $25%$。这些仿真基于 Hoi 等人 [21] 报告的标准差，使用高性能 Saga HPC 集群求解，计算节点具有 20 个 Intel Xeon-Gold 6138 2.0 GHz 核心。每次仿真的典型计算时间平均为 $12$ 小时。

=== 7.2.2　计算流体力学

考虑运动黏度为 $nu$、密度为 $rho$ 的不可压缩流体，在无体积力的情况下，问题简化为求解

#eq("7.1", $(partial bold(u))/(partial t) + (bold(u) dot.op nabla) bold(u) = nu nabla^2 bold(u) - nabla p,$)
#eq("7.2", $nabla dot.op bold(u) = 0,$)

其中 $bold(u) = (u_1, u_2, u_3)$ 和 $p$ 分别为流体速度和约化压力。Navier–Stokes 方程 (7.1)–(7.2) 使用 Oasis 进行数值求解，Oasis 是一个开源且经过验证的 CFD 求解器 [22]。Oasis 基于在 FEniCS 计算平台 [23] 上实现的有限元方法。它采用分离式、空间/时间中心化的增量压力修正格式，以在最小化数值色散和扩散的同时获得精确解 [24]。下面给出 Oasis 所用空间和时间离散的描述。关于求解器及其数值实现的更多细节，读者可参阅 Mortensen 等人的原始论文 [22]。

==== 7.2.2.1　分数步算法

在 Oasis 中，使用空间/时间中心的分数步法推进时间。令 $[0, T]$ 表示一个心动周期，将其划分为长度为 $Delta t = t_n - t_(n-1)$ 的均匀区间，其中 $n in ZZ$。具体而言，设 $T = 0.951$ s，$Delta t = 0.0951$ ms，从而每个周期有 $10,000$ 个时间步。仿真跨越 3 个心动周期。记 $u_k^n$ 为时刻 $t_n$ 的第 $k$ 个速度分量，算法如下：

*第 1 步：*

#eq("7.3", $(u_k^I - u_k^(n-1))/(Delta t) + B_k^(n-1\/2) = nu nabla^2 tilde(u)_k - nabla_k p^*, quad "for" quad k = {1, 2, 3},$)

*第 2 步：*

#eq("7.4", $nabla^2 phi = -1/(Delta t) nabla dot.op bold(u)^I,$)

*第 3 步：*

#eq("7.5", $(u_k^n - u_k^I)/(Delta t) = -nabla_k phi, quad "for" quad k = {1, 2, 3},$)

其中 $phi = p^(n-1\/2) - p^*$ 表示压力修正，$p^*$ 是试探压力。在第 1 步 (7.3) 中，黏性项采用 Crank–Nicolson 格式处理，使得 $tilde(u)_k = 0.5(u_k^I + u_k^(n-1))$，而对流项包含在 $B_k^(n-1\/2)$ 中。对于后者的计算，Oasis 提供两种选择：

#eq("7.6", $B_k^(n-1\/2) = 3/2 bold(u)^(n-1) dot.op nabla u_k^(n-1) - 1/2 bold(u)^(n-2) dot.op nabla u_k^(n-2) quad "and" quad B_k^(n-1\/2) = overline(bold(u)) dot.op nabla tilde(u)_k.$)

(7.6) 中的第一种方法是完全显式的 Adams–Bashforth 离散。相比之下，第二种格式是隐式的，其中 $overline(bold(u)) = 1.5 bold(u)^(n-1) - 0.5 bold(u)^(n-2)$，且 $tilde(u)_k = 0.5(u_k^I + u_k^(n-1))$，如上所给。

我们的目标是计算每个时间步更新后的 $bold(u)^n$ 和 $p^(n-1\/2)$ 值。为此，我们首先求解 (7.3) 确定试探速度 $bold(u)^I$，它是无散度的（即 $nabla dot.op bold(u)^I != 0$）。然后利用速度 $bold(u)^I$ 在求解 Poisson 方程 (7.4) 后确定 $p^(n-1\/2)$。最后，由 (7.5) 计算更新后的无散度速度场 $bold(u)^n$。

==== 7.2.2.2　变分形式

对于空间离散，使用有限元方法在有界域 $Omega subset RR^3$（边界为 $partial Omega$）上离散 (7.3)–(7.5)。所有仿真对速度采用二次 Lagrange 多项式，对压力采用一次 Lagrange 多项式。该格式保证了 $L^2$ 范数下的二阶精度，随着网格尺寸 $h$ 细化，误差衰减率至少为 $O(h^2)$。使用 VaMPy 获得包含 $210,000$–$240,000$ 个单元的网格，等价于 $1.68$–$1.92$ 百万个线性单元 [25]。我们定义试探和检验空间

#eq("7.7", $V = {v in H^1(Omega) : v = u_0 "on" partial Omega}, quad hat(V) = {v in H^1(Omega) : v = 0 "on" partial Omega},$)

其中 $H^1(Omega)$ 是 Sobolev 空间，包含满足 $v^2$ 和 $|nabla v|^2$ 在 $Omega$ 上积分有限的函数 $v$。令 $v$ 和 $q$ 分别为速度和压力的检验函数。将每个方程乘以相应的检验函数并沿区域积分，可得到 (7.3)–(7.5) 的变分形式：

#eq("7.8", $integral_Omega ((u_k^I - u_k^(n-1))/(Delta t) v + B_k^(n-1\/2) v + nu nabla tilde(u)_k dot.op nabla v) dif x = integral_(partial Omega) nu nabla_n tilde(u)_k v dif s - integral_Omega nabla_k p^* v dif x,$)
#eq("7.9", $integral_Omega nabla phi dot.op nabla q dif x - integral_(partial Omega) nabla_n phi q dif s = integral_Omega (nabla dot.op bold(u)^I)/(Delta t) q dif x,$)
#eq("7.10", $integral_Omega ((u_k^n - u_k^I)/(Delta t)) v dif x = -integral_Omega nabla_k phi v dif x,$)

其中使用了分部积分。上式中 $nabla_n$ 表示沿边界 $partial Omega$ 外法线方向的梯度。

==== 7.2.2.3　边界条件与黏度模型

在缺乏患者特定测量值的情况下，依据 [21] 在入口处施加平均血流量 $4.05$ cm³/s。入口边界条件使用 Oasis 的广义血流曲线建立。调整出口压力条件以实现基于出口横截面积的流量分配。

血液黏度响应剪应力而变化，这种现象称为非牛顿行为。尽管有此认识，许多颅内动脉瘤研究将血液简化为牛顿流体 [10, 11, 12]，假设黏度恒定。本工作旨在将牛顿近似与更精确的流体流变学表征进行对比。具体而言，采用修正 Cross 模型 [26, 27]

#eq("7.11", $(mu(dot(gamma)) - mu_oo)/(mu_0 - mu_oo) = 1/[1 + (lambda dot(gamma))^m]^a$)

来刻画血液的非牛顿行为。上式中 $dot(gamma)$ 是剪切率，$mu_oo = 3.372$ mPa·s 和 $mu_0 = 3.372$ mPa·s 分别为无穷剪切黏度和零剪切黏度（原文二者数值相同——译注），而 $lambda = 3.736$ s、$m = 2.406$、$a = 0.34$ 表示拟合参数。上述表述中使用的运动黏度可由 (7.11) 通过 $nu = mu\/rho$ 得到。

=== 7.2.3　后处理

结果的后处理利用 VaMPy [25] 功能和 ParaView 软件完成。后处理在第三个周期上进行，以避免初始化伪影，并仅关注动脉瘤囊。常用的破裂风险指标，即时间平均壁面剪应力（TAWSS）和振荡剪切指数（OSI），计算如下：

#eq("7.12", $"TAWSS" = 1/T integral_0^T tau_W dif t quad "and" quad "OSI" = 1/2 - (1 - |integral_0^T tau_W dif t|/(integral_0^T |tau_W| dif t)).$)

此外，VaMPy 经过调整以在后处理中处理非牛顿效应，包括存储仿真中的黏度值以用于应力计算。

== 7.3　结果

图 7.1 展示了所分析的四种情况在收缩峰值的定性速度幅值等值面：标准仿真（V0）、非牛顿模型，以及流入率变化 $plus.minus 25%$。在标准仿真中，动脉瘤囊内存在明显的低速再循环区和复杂的流动表型。当纳入非牛顿效应时，由于低剪切率对应更高黏度值，同一区域的速度梯度减小。在流入率减少或增加 $25%$ 的情景中，动脉瘤区域内的速度相应减小或增大。

#figimg("7.1", [速度幅值等值面。Q：血流量；THR：速度阈值。], "figures/ch7_fig7_1.png", width: 100%)

考察图 7.2（A） 中 TAWSS 的分布，可以明显看出 TAWSS 在动脉瘤颈处记录到较高值，而在再循环显著的囊内呈现较低值。这一模式对于此处考虑的所有模型都保持一致。此外，图 7.2（B） 量化了建模假设对动脉瘤囊内 TAWSS 相对于 V0 仿真的影响。在非牛顿假设下，由于黏度升高，应力降低。这一效应与减少流入的后果相似；直观上，较低的流量导致 TAWSS 降低。同样，流入增加导致动脉瘤囊内 TAWSS 升高，符合预期。为总结这部分分析，表 7.1 概述了不同建模假设对 TAWSS 的影响，以相对于 V0 仿真的百分比变化表示。此处报告的数字证实了所有情况都对 TAWSS 产生显著影响这一观察。值得注意的是，TAWSS 对流量变化的敏感性高于线性关系所预期的程度。非牛顿假设对应力水平的影响尤为显著，其结果与流入减少 $25%$ 相当。

#figimg("7.2", [a）TAWSS 分布图。b）建模假设对 TAWSS 相对于 V0 仿真的影响。Q：血流量；TAWSS：时间平均壁面剪应力。], "figures/ch7_fig7_2.png", width: 96%)

#tab("7.1", [建模假设的影响：TAWSS 相对于 V0 仿真的百分比变化。Q：血流量；TAWSS：时间平均壁面剪应力。], table(
  columns: (auto, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 8pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*TAWSS*], [*非牛顿*], [$Q - 25%$], [$Q + 25%$]),
  [C0001], [$-37.62$], [$-38.13$], [$44.01$],
  [C0002], [$-41.76$], [$-38.69$], [$43.17$],
  [C0005], [$-32.50$], [$-33.10$], [$32.98$],
  [C0006], [$-37.29$], [$-37.40$], [$40.01$],
  [C0067], [$-39.58$], [$-35.20$], [$39.15$],
))

图 7.3（A） 关注所有几何和模型的 OSI 分布，突出了动脉瘤囊内 OSI 值升高的区域，表明流动受扰。从定量结果（图 7.3（B） 和表 7.2）可以得出，OSI 变化更为复杂，且与流入的变化不相关。相反，显著的变异性表明 OSI 对模型几何更为敏感。关于非牛顿效应的影响，结果强调其对 OSI 大小具有实质性影响。

#figimg("7.3", [a）OSI 分布图。b）建模假设对 OSI 相对于 V0 仿真的影响。Q：血流量；OSI：振荡剪切指数。], "figures/ch7_fig7_3.png", width: 96%)

#tab("7.2", [建模假设的影响：OSI 相对于 V0 仿真的百分比变化。Q：血流量；OSI：振荡剪切指数。], table(
  columns: (auto, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 8pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*OSI*], [*非牛顿*], [$Q - 25%$], [$Q + 25%$]),
  [C0001], [$-41.29$], [$-8.53$], [$4.64$],
  [C0002], [$-25.40$], [$-6.15$], [$0.11$],
  [C0005], [$-64.08$], [$-32.46$], [$23.23$],
  [C0006], [$-23.09$], [$1.23$], [$-0.08$],
  [C0067], [$-56.03$], [$-20.85$], [$22.42$],
))

== 7.4　结论

=== 7.4.1　影响

临床实践中可获得的医学图像被广泛用于模拟 CFD 和探索患者特定的血管状况，最终目的是预测脑动脉瘤破裂。然而，大多数计算模型仅在管腔几何方面是患者特定的，并且依赖于众多假设，这引入了广泛的不确定性和误差。

在本研究中，我们对 5 个 ICA 动脉瘤几何在不同建模假设下进行了 CFD 仿真。具体而言，我们的工作旨在比较有争议的非牛顿模型（广泛的模型局限）与流入率（不确定性的主要原因）的影响。

我们的结果表明，TAWSS 对流量变化的反应比线性关系更敏感，$25%$ 的血流量变化导致 WSS 变化 $33$–$44%$。相反，OSI 相对于入口流量变化的变化更为复杂，表现出高度变异性。非牛顿黏度模型显著影响 CFD 结果。修正 Cross 模型导致的 TAWSS 降低与血流量减少 $25%$ 相匹配（$-33%$ 至 $-42%$）。OSI 值也发现对流体的流变特性高度敏感（$-23%$ 至 $-56%$）。这些发现凸显了在 CFD 分析中使用患者特定流量数据和非牛顿流变学以提高可靠性并降低变异性的必要性。

=== 7.4.2　与他人工作的关系

关于入口血流量假设对 WSS 指标的影响，Evju [13] 也指出血流量减少 $25%$ 时 TAWSS 降低 $-47%$。同样，OSI 结果与现有文献一致，表现出与流入变化不相关的复杂行为 [28]。

与入口流量率相关的变异性可以通过纳入临床实践中通过多普勒超声测量的患者特定流量来减轻。非牛顿模型的影响则更加复杂。Steinman 的综述 [6] 深入探讨了非牛顿争议，指出许多 CFD 分析忽略非牛顿黏度，因为计算成本超过所认为的收益。然而，我们的工作揭示了非牛顿黏度对近壁血流动力学参数的实质性影响。我们的发现呼应了 Mahrous 近期关于颅内动脉瘤非牛顿 CFD 模型的综述，表明常用的牛顿假设导致动脉瘤 WSS 被高估 $17$–$50%$ [29]。这种效应也延伸到 OSI，正如 Oliveira [30] 所强调的，其观察到表面平均 OSI 被低估超过 $30%$。因此，我们坚持认为纳入非牛顿黏度模型至关重要，应成为未来脑动脉瘤 CFD 研究中的一个考虑因素。

=== 7.4.3　局限性

患者特定流水线 [6] 的某些方面未在我们的讨论中探讨，这代表了本工作的局限以及未来研究的可能方向。例如，我们未考虑个体之间流变特性的变异性。根据 [31]，不同受试者之间黏度变化可达 $plus.minus 20%$。关于边界条件，我们的研究未探讨不同流出条件的影响。我们对所有模型均应用了来自文献的入口血流量和波形，而不论载瘤动脉直径如何。后者可能导致较小口径血管中的 WSS 值偏高。

其他局限包括未评估成像和管腔分割，这些是已知的误差来源 [32, 33]。此外，我们的后处理仅针对动脉瘤囊区域，动脉瘤颈处切割区域的选择具有任意性且依赖操作者，从而引入变异性。数值方面构成另一个局限，因为我们没有广泛考察空间和时间上的收敛性。然而，所采用的空间和时间离散保证了结果的精度。最后，我们的定量分析集中于 TAWSS 和 OSI 的计算，而文献中大量其他血流动力学指标也可加以探索。

== 参考文献

#reflist((
  [Monique HM Vlak. Prevalence of unruptured intracranial aneurysms, with emphasis on sex, age, comorbidity, country, and time period: a systematic review and meta-analysis. *The Lancet Neurology*, 10:626–636, 2011.],
  [Juan C Lasheras. The biomechanics of arterial aneurysms. *Annu. Rev. Fluid Mech.*, 39:293–319, 2007.],
  [Juhana Frösen, Juan Cebral, Anne M Robertson, and Tomohiro Aoki. Flow-induced, inflammation-mediated arterial wall remodeling in the formation and progression of intracranial aneurysms. *Neurosurgical focus*, 47(1):E21, 2019.],
  [Andre A Le Roux and M Christopher Wallace. Outcome and cost of aneurysmal subarachnoid hemorrhage. *Neurosurgery Clinics*, 21(2):235–246, 2010.],
  [David O Wiebers. Unruptured intracranial aneurysms: natural history, clinical outcome, and risks of surgical and endovascular treatment. *The Lancet*, 362(9378):103–110, 2003.],
  [David A. Steinman and Vitor M. Pereira. How patient specific are patient-specific computational models of cerebral aneurysms? an overview of sources of error and variability. *Neurosurgical focus*, 47(E14), 2019.],
  [Tamer Hassan, Eugene V Timofeev, Masayuki Ezura, Tsutomu Saito, Akira Takahashi, Kazuyoshi Takayama, and Takashi Yoshimoto. Hemodynamic analysis of an adult vein of galen aneurysm malformation by use of 3d image-based computational fluid dynamics. *American journal of neuroradiology*, 24(6):1075–1082, 2003.],
  [Liang-Der Jou, Christopher M Quick, William L Young, Michael T Lawton, Randall Higashida, Alastair Martin, and David Saloner. Computational approach to quantifying hemodynamic forces in giant cerebral aneurysms. *American Journal of Neuroradiology*, 24(9):1804–1810, 2003.],
  [David A Steinman, Jaques S Milner, Chris J Norley, Stephen P Lownie, and David W Holdsworth. Image-based computational simulation of flow dynamics in a giant intracranial aneurysm. *American Journal of Neuroradiology*, 24(4):559–566, 2003.],
  [Juan R Cebral, Fernando Mut, Jane Weir, and Christopher Putman. Quantitative characterization of the hemodynamic environment in ruptured and unruptured brain aneurysms. *American Journal of Neuroradiology*, 32(1):145–151, 2011.],
  [Juan R Cebral, Fernando Mut, Jane Weir, and Christopher M Putman. Association of hemodynamic characteristics and cerebral aneurysm rupture. *American Journal of Neuroradiology*, 32(2):264–270, 2011.],
  [Jianping Xiang, Sabareesh K Natarajan, Markus Tremmel, Ding Ma, J Mocco, L Nelson Hopkins, Adnan H Siddiqui, Elad I Levy, and Hui Meng. Hemodynamic–morphologic discriminants for intracranial aneurysm rupture. *Stroke*, 42(1):144–152, 2011.],
  [Øyvind Evju, Kristian Valen-Sendstad, and Kent-André Mardal. A study of wall shear stress in 12 aneurysms with respect to different viscosity models and flow conditions. *Journal of biomechanics*, 46(16):2802–2808, 2013.],
  [Ryo Torii, Marie Oshima, Toshio Kobayashi, Kiyoshi Takagi, and Tayfun E Tezduyar. Fluid–structure interaction modeling of blood flow and cerebral aneurysm: significance of artery and aneurysm shapes. *Computer Methods in Applied Mechanics and Engineering*, 198(45-46):3613–3621, 2009.],
  [Yuri Bazilevs, M-C Hsu, Y Zhang, W Wang, X Liang, T Kvamsdal, R Brekken, and JG Isaksen. A fully-coupled fluid-structure interaction simulation of cerebral aneurysms. *Computational mechanics*, 46:3–16, 2010.],
  [C Chnafa, O Brina, VM Pereira, and DA Steinman. Better than nothing: a rational approach for minimizing the impact of outflow strategy on cerebrovascular simulations. *American journal of neuroradiology*, 39(2):337–343, 2018.],
  [Alberto Marzo, Pankaj Singh, Ignacio Larrabide, Alessandro Radaelli, Stuart Coley, Matt Gwilliam, Iain D Wilkinson, Patricia Lawford, Philippe Reymond, Umang Patel, et al. Computational hemodynamics in cerebral aneurysms: the effects of modeled versus measured boundary conditions. *Annals of biomedical engineering*, 39:884–896, 2011.],
  [Steinman DA Valen-Sendstad K. Mind the gap: impact of computational fluid dynamics solution strategy on prediction of intracranial aneurysm hemodynamics and rupture status indicators. *American journal of neuroradiology*, 35(3):536–43, 2014.],
  [Steinman DA Khan MO, Valen-Sendstad K. Narrowing the expertise gap for predicting intracranial aneurysm hemodynamics: Impact of solver numerics versus mesh and time-step resolution. *American journal of neuroradiology*, 37(7):1310–1316, 2015.],
  [Aneurisk-Team. AneuriskWeb project website, http://ecm2.mathcs.emory.edu/aneuriskweb. Web Site, 2012.],
  [Yiemeng Hoi, Bruce A Wasserman, Yuanyuan J Xie, Samer S Najjar, Luigi Ferruci, Edward G Lakatta, Gary Gerstenblith, and David A Steinman. Characterization of volumetric flow rate waveforms at the carotid bifurcations of older adults. *Physiological measurement*, 31(3):291, 2010.],
  [Mikael Mortensen and Kristian Valen-Sendstad. Oasis: a high-level/high-performance open source navier–stokes solver. *Computer physics communications*, 188:177–188, 2015.],
  [Fenics project. https://fenicsproject.org/, 2019-04-01. 0.4.],
  [George Em Karniadakis, George Karniadakis, and Spencer Sherwin. *Spectral/hp element methods for computational fluid dynamics*. Oxford University Press, 2005.],
  [Henrik A. Kjeldsberg, Aslak W. Bergersen, and Kristian Valen-Sendstad. Vampy: An automated and objective pipeline for modeling vascular geometries. *Journal of Open Source Software*, 8(85):5278, 2023.],
  [MO Khan, K Valen-Sendstad, and DA Steinman. Direct numerical simulation of laminar-turbulent transition in a non-axisymmetric stenosis model for newtonian vs. shear-thinning non-newtonian rheologies. *Flow, Turbulence and Combustion*, 102:43–72, 2019.],
  [AL Haley, K Valen-Sendstad, and DA Steinman. On delayed transition to turbulence in an eccentric stenosis model for clean vs. noisy high-fidelity cfd. *Journal of Biomechanics*, 125:110588, 2021.],
  [Hamidreza Rajabzadeh-Oghaz, Pim van Ooij, Sricharan S Veeturi, Vincent M Tutino, Jaco JM Zwanenburg, and Hui Meng. Inter-patient variations in flow boundary conditions at middle cerebral artery from 7t pc-mri and influence on computational fluid dynamics of intracranial aneurysms. *Computers in biology and medicine*, 120:103759, 2020.],
  [Samar A Mahrous, Nor Azwadi Che Sidik, and Khalid M Saqr. Newtonian and non-newtonian cfd models of intracranial aneurysm: a review. *CFD Letters*, 12(1):62–86, 2020.],
  [Iago L Oliveira, Gabriel B Santos, José L Gasche, Julio Militzer, and Carlos E Baccin. Non-newtonian blood modeling in intracranial aneurysm hemodynamics: impact on the wall shear stress and oscillatory shear index metrics for ruptured and unruptured cases. *Journal of Biomechanical Engineering*, 143(7):071006, 2021.],
  [Frieke MA Box, Rob J van der Geest, Marcel CM Rutten, and Johan HC Reiber. The influence of flow, vessel diameter, and non-newtonian blood viscosity on the wall shear stress in a carotid bifurcation model for unsteady flow. *Investigative radiology*, 40(5):277–294, 2005.],
  [Kristian Valen-Sendstad, Aslak W Bergersen, Yuji Shimogonya, Leonid Goubergrits, Jan Bruening, Jordi Pallares, Salvatore Cito, Senol Piskin, Kerem Pekkan, Arjan J Geers, et al. Real-world variability in the prediction of intracranial aneurysm wall shear stress: the 2015 international aneurysm cfd challenge. *Cardiovascular engineering and technology*, 9:544–564, 2018.],
  [Philipp Berg, Samuel Voß, Sylvia Saalfeld, Gábor Janiga, Aslak W Bergersen, Kristian Valen-Sendstad, Jan Bruening, Leonid Goubergrits, Andreas Spuler, Nicole M Cancelliere, et al. Multiple aneurysms anatomy challenge 2018 (match): phase i: segmentation. *Cardiovascular engineering and technology*, 9:565–581, 2018.],
))
