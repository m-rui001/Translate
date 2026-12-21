#import "../template.typ": *

= 附录 B　数据与示例

本附录介绍并描述所使用的数据集。

== 13.1　法国机动车第三方责任数据

我们考虑一个法国机动车第三方责任（MTPL）索赔数据集。该数据集可通过由 Dutang–Charpentier \[113\] 托管的 R 库 CASdatasets #footnote[CASdatasets 网站：http://cas.uqam.ca/。] 获取。从 CASdatasets 中选用的具体数据集称为 FreMTPL2freq 和 FreMTPL2sev，前者包含保险保单与索赔频率信息，后者包含相应的索赔额信息。#footnote[我们使用 CASdatasets 版本 1.0–8，该版本于 2018-05-20 打包。此版本对 22 个法国大区使用标签 R11、…、R94。在 CASdatasets 的后续版本中，这些标签已被大区名称取代；在此转换中，标签 R31（Nord-Pas-de-Calais）和 R41（Lorraine）被合并为一个称为 Nord-Pas-de-Calais 的大区。我们认为这是一个错误，因此更倾向于使用较旧版本的 CASdatasets。该较旧版本可在 R 中通过 library(OpenML), library(farff), freMTPL2freq \<- getOMLDataSet(data.id = 41214)\$data 下载]

在使用该数据集之前，我们进行数据清洗。Loser \[259\] 指出，FreMTPL2freq 中保单 ID ≤ 24500 的保险保单上的索赔次数似乎不正确，因为这些索赔在 FreMTPL2sev 中没有相应的索赔额记录。因此，我们使用从后一个文件中提取的索赔次数。在代码清单 13.1 中，我们给出用于数据清洗的代码。#footnote[代码清单 13.1 中的代码是 Loser \[259\] 提供的 R 代码的修改版本。] 在该代码中，我们将 FreMTPL2freq 与每份保险保单上的汇总索赔额合并，并从 FreMTPL2sev 获得相应的索赔次数；这一步在代码清单 13.1 的第 2–11 行完成。对数据的进一步检查表明，索赔次数超过 5 次的保单可能是数据错误，因为它们似乎都属于同一名驾驶员（且其风险暴露非常短）。#footnote[短风险暴露保单也可能属于商业汽车租赁公司。] 因此，我们在第 12 行删除这些记录。在第 13 行，我们将风险暴露截尾于一个会计年度（因为这些保单在一个日历年度内有效）。最后，在第 15–16 行，我们重新设置 VehBrands 的因子水平。#footnote[CASdatasets 中的数据集 FreMTPLfreq 是 FreMTPL2freq 的一个子集，其特征分量略有变化；例如，前一个数据集所包含的汽车品牌名称比后一个数据集更为聚合，见下文表 13.2。] 所有后续分析均基于这一清洗后的数据集。

#envblock([代码清单 13.1 应用于法国 MTPL 数据集的数据清洗], [
#align(center)[#image("../figures/fig_ch13_x01.png", width: 100%)]
], listing: true)

#envblock([代码清单 13.2 法国 MTPL 数据集摘录], [
#align(center)[#image("../figures/fig_ch13_x02.png", width: 100%)]
], listing: true)

代码清单 13.2 给出了清洗后的法国 MTPL 数据集摘录，第 2–14 行给出保险保单和索赔次数信息，第 17–18 行显示单笔索赔额。我们在第 4–12 行有 9 个特征分量（1 个二值分量、3 个分类分量和 5 个连续分量），在第 3 行有一个风险暴露变量，在第 13–14 行和第 18 行有索赔信息。总共有 678’007 份保险保单上的 26’383 笔索赔。

我们首先对数据进行描述性分析，这密切遵循 Noll 等\[287\] 的做法。我们有以下保险保单信息：

#numlist((
[
1\.
IDpol：保单编号（唯一标识符）；
],
[
2\.
Exposure：以年为单位的总风险暴露（风险年数），且位于 (0, 1\] 内；
],
[
3\.
Area：地区代码（分类的有序变量，共 6 个水平）；
],
[
4\.
VehPower：汽车功率（连续变量）；
],
[
5\.
VehAge：汽车车龄（以年计）；
],
[
6\.
DrivAge：驾驶员（最常见者）的年龄（以年计）；
],
[
7\.
BonusMalus：奖惩等级，介于50至230之间（初始等级为100）；
],
[
8\.
VehBrand：汽车品牌（分类变量，名义型，含11个水平），另见表13.2；
],
[
9\.
VehGas：柴油车或普通燃油车（二值变量）；
],
[
10\.
Density：驾驶员居住地所在位置的每 km#super[2]; 人口密度；
],
[
11\.
Region：法国的大区（2016年之前），另见图13.1（分类变量）。
#fig("13.1", [1982年至2015年间法国的22个大区], [#image("../figures/fig_ch13_13_1.png", width: 76%)])
]
,))

我们首先描述 Exposure（风险暴露）。风险暴露以年为单位度量保险保单的持续期；有时也称为风险年数。我们数据集中最短的风险暴露为0.0027，对应1天；最长的风险暴露为1，对应1年。图13.2（左图、中图）展示了这些风险暴露的直方图和箱线图。从直方图可以看出，约有1/4的保单具有1个完整日历年的风险暴露，而所有其他保单在日历年内均只暴露了部分时间。从保险实务的角度看，部分暴露保单占比如此之高似乎相当不寻常。对数据的进一步检查表明，年内保单续保在数据集中对应两条独立记录。当然，此类拆分保单应合并为一份年度保单。遗憾的是，我们没有执行这一合并所需的信息，因此需要按数据现有状态进行处理。

#fig("13.2", [（左图）Exposure 的直方图，（中图）Exposure 的箱线图，（右图）法国 MTPL 数据中观测到的索赔次数 ClaimNb], [#image("../figures/fig_ch13_13_2.png", width: 100%)])

在表13.1和图13.2（右图）中，我们按索赔次数对保单组合进行划分。在653’069份保险保单（合计风险暴露为341’090风险年）上没有任何索赔，而在其余24’938份保单（17’269风险年）上至少有一次索赔。整个保单组合的索赔频率（相对于 Exposure）为$overline(lambda) = 7.35 %$。

#tab("13.1", [按索赔次数划分组合], [#tablebody[
#table(
  columns: 7,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[索赔次数]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[0]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[1]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[2]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[3]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[4]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[5]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[保单数]],
  table.cell(align: left + horizon)[653’069],
  table.cell(align: left + horizon)[23’571],
  table.cell(align: left + horizon)[1’298],
  table.cell(align: left + horizon)[62],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[2],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[总风险暴露]],
  table.cell(align: left + horizon)[341’090],
  table.cell(align: left + horizon)[16’315],
  table.cell(align: left + horizon)[909],
  table.cell(align: left + horizon)[42],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[1]
)
]])

#tab("13.2", [车辆品牌分配], [#tablebody[
#table(
  columns: 2,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[雷诺、日产和雪铁龙]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[B1 / B2]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[大众、奥迪、斯柯达和西雅特]],
  table.cell(align: left + horizon)[B3],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[欧宝、通用汽车和福特]],
  table.cell(align: left + horizon)[B4 / B5],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[菲亚特]],
  table.cell(align: left + horizon)[B6],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[梅赛德斯、克莱斯勒和宝马]],
  table.cell(align: left + horizon)[B10 / B11],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[日本（日产除外）和韩国汽车]],
  table.cell(align: left + horizon)[B12],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[其他汽车]],
  table.cell(align: left + horizon)[B13 / B14]
)
]])

我们研究这一总体频率$overline(lambda) = 7.35 %$在不同特征水平间的拆分。该实证分析对于回归建模中的模型选择至关重要。#footnote[本讲义中的实证分析与 Noll 等\[287\] 不同，因为这里的数据清洗方式不同，参见代码清单 13.1。] 在实证分析中，我们为每个特征分量（适用时）提供3种不同类型的图，见图13.3、13.4、13.5、13.6、13.7、13.8、13.9、13.10和13.11。第一幅图（左图）给出总风险暴露在不同特征水平间的拆分，第二幅图（中图）给出每个法国地区的平均特征值（绿色表示低，红色表示高），#footnote[我们感谢通过 UNEP/GRID-Geneva 使用 UNESCO (1987) 数据库制作法国地图。] 第三幅图（右图）给出每个特征水平的观测平均频率。该观测频率通过将索赔总次数除以每个特征水平的总风险暴露得到。频率配有双标准差置信界（阴影区域）。这些置信界对应于估计标准差的两倍。标准差在泊松假设下估计，因此通过下式得到，其中$overline(lambda)_k$为观测频率，Exposure#sub[k];为给定特征水平k的总风险暴露。我们注意到，在所有频率图中，y轴范围为0%至20%，但BonusMalus图的最大值设为60%，DrivAge图的最大值设为40%除外。从这些图我们得出结论：某些水平仅具有较小的基础风险暴露；BonusMalus导致频率变异性最高，其次是DrivAge；并且存在相当大的异质性。

#fig("13.3", [（左图）按Area code划分的风险暴露直方图，（中图）每个地区的平均Area code，我们作映射(A, …, F)↦(1, …, 6)，（右图）按Area code划分的观测频率], [#image("../figures/fig_ch13_13_3.png", width: 100%)])

#fig("13.4", [（左图）按VehPower划分的风险暴露直方图，（中图）每个地区的平均VehPower，（右图）按VehPower划分的观测频率], [#image("../figures/fig_ch13_13_4.png", width: 100%)])

#fig("13.5", [（左图）按VehAge（在20处删失）划分的风险暴露直方图，（中图）每个地区的平均VehAge，（右图）按VehAge划分的观测频率], [#image("../figures/fig_ch13_13_5.png", width: 100%)])

#fig("13.6", [（左图）按DrivAge（在90处删失）划分的风险暴露直方图，（中图）每个地区的平均DrivAge，（右图）按DrivAge划分的观测频率（与其他频率图相比，y轴尺度不同）], [#image("../figures/fig_ch13_13_6.png", width: 100%)])

#fig("13.7", [（左图）按BonusMalus水平（在150处删失）划分的风险暴露直方图，（中图）每个地区的平均BonusMalus水平，（右图）按BonusMalus水平划分的观测频率（与其他频率图相比，y轴尺度不同）], [#image("../figures/fig_ch13_13_7.png", width: 100%)])

#fig("13.8", [（左图）按VehBrand划分的风险暴露直方图，（右图）按VehBrand划分的观测频率；关于VehBrand的赋值，参见表13.2], [#image("../figures/fig_ch13_13_8.png", width: 100%)])

#fig("13.9", [（左图）按VehGas划分的风险暴露直方图，（中图）每个地区的平均VehGas（柴油为绿色，普通汽油为红色），（右图）按VehGas划分的观测频率], [#image("../figures/fig_ch13_13_9.png", width: 100%)])

#fig("13.10", [（左图）按人口密度Density（对数尺度）划分的风险暴露直方图，（中图）每个地区的平均人口密度Density，（右图）按人口密度Density划分的观测频率；一般而言，我们始终在对数尺度上考虑Density], [#image("../figures/fig_ch13_13_10.png", width: 100%)])

#fig("13.11", [（左图）风险暴露Exposure的直方图，以及（中图、右图）法国每个地区的观测索赔频率（2016年之前）], [#image("../figures/fig_ch13_13_11.png", width: 100%)])

表 13.2 给出了不同 VehBrand 水平与汽车品牌之间的对应关系。该列表是根据 R 包 CASdatasets \[113\] 中包含的两个数据集 FreMTPLfreq 和 FreMTPL2freq 整理而成，参见脚注 5。

接下来，我们分析特征分量之间的共线性。为此，我们计算连续特征分量的 Pearson 相关系数和 Spearman’s Rho，见表 13.3。总体而言，这些相关性较低，但 DrivAge 与 BonusMalus 除外。当然，后者非常合理，因为 BonusMalus 水平低于 100 需要一定年限的无索赔驾驶经历。相应的箱线图见图 13.12（左），它证实了这种负相关。

#fig("13.12", [箱线图：（左）BonusMalus 与 DrivAge，（右）log-Density 与 Area code；这些图受 Lorentzen–Mayer \[258\] 中图 2 的启发], [#image("../figures/fig_ch13_13_12.png", width: 90%)])

#tab("13.3", [特征分量间的相关性：右上角显示 Pearson 相关性；左下角显示 Spearman’s Rho；Density 按对数尺度考虑；显著相关性以粗体显示], [#tablebody[
#table(
  columns: 6,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[VehPower]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[VehAge]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[DrivAge]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[BonusMalus]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[Density]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[VehPower]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[− 0.01],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[− 0.08],
  table.cell(align: left + horizon)[0.01],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[VehAge]],
  table.cell(align: left + horizon)[0.00],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[− 0.06],
  table.cell(align: left + horizon)[0.08],
  table.cell(align: left + horizon)[− 0.10],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[DrivAge]],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[− 0.08],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[−0.48],
  table.cell(align: left + horizon)[− 0.05],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[BonusMalus]],
  table.cell(align: left + horizon)[− 0.07],
  table.cell(align: left + horizon)[0.08],
  table.cell(align: left + horizon)[−0.57],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[0.13],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[密度]],
  table.cell(align: left + horizon)[− 0.01],
  table.cell(align: left + horizon)[− 0.10],
  table.cell(align: left + horizon)[− 0.05],
  table.cell(align: left + horizon)[0.14],
  table.cell(align: left + horizon)[]
)
]])

图 13.12（右侧）给出了对数密度关于区域代码的箱线图。从该图可得，区域代码很可能是依据对数密度设定的。对我们的回归模型而言，这意味着可以舍弃区域代码信息，而只应使用密度。尽管如此，我们仍将使用区域代码来展示特征分量共线时会发生什么，即如果我们用 (A, …, F)↦(1, …, 6) 进行替换。

图 13.13 展示了每个连续特征分量关于不同 VehBrand 的情况。汽车品牌 B10 和 B11（梅赛德斯、克莱斯勒和宝马）的 VehPower 高于其他汽车，其中 B10 更可能是柴油车；而汽车品牌 B12（日本和韩国汽车）在人口更稠密的法国地区拥有相对较新的汽车。

#fig("13.13", [分别给出每个汽车品牌 VehBrand 下变量 VehPower、VehAge、DrivAge、BonusMalus、对数密度、VehGas 的分布], [#image("../figures/fig_ch13_13_13.png", height: 12.8cm)])

更正式地说，分类变量之间的依赖强度可以用 Cramér’s V 度量。Cramér’s V 基于列联表独立性检验的 χ#super[2]; 检验。我们简要说明这一点。假设有二维分类特征$bold(x) = \( x_1 \, x_2 \) in cal(X)$，其分别具有 m#sub[1]; 和 m#sub[2]; 个水平。令 p#sub[x]; 描述在$cal(X)$上随机选取的保险单取特征 x 的概率，并令$p_(x_1)$和$p_(x_2)$为 p#sub[x]; 的边缘分布。若 x 的两个分量关于这两个边缘分布相互独立，则得到特殊的（独立性）分布

#dmath($ pi_(bold(x)) = p_(x_1) p_(x_2) #h(2em) upright("对所有 ") bold(x) = \( x_1 \, x_2 \) in cal(X) . $)

独立性 χ#super[2]; 检验现在分析 p#sub[x]; 与 π#sub[x];。假设有 n 个观测。用$n_(bold(x)) = n_(x_1 \, x_2)$表示具有特征 x=(x#sub[1];, x#sub[2];) 的实例数，并令$n_(x_1 \, bold(dot.op))$和$n_(bold(dot.op) \, x_2)$为相应的边缘观测数。χ#super[2]; 检验统计量由下式给出

#dmath($ chi^2 = sum_(bold(x) = \( x_1 \, x_2 \) in cal(X)) (n_(bold(x)) - frac(n_(x_1 \, bold(dot.op)) med n_(bold(dot.op) \, x_2), n))^2 / frac(n_(x_1 \, bold(dot.op)) med n_(bold(dot.op) \, x_2), n) . $)

在 x 的各分量相互独立的原假设下，若独立抽取的实例数趋于无穷，则检验统计量 χ#super[2]; 依分布收敛到自由度为 (m#sub[1]; m#sub[2]; − 1) 的 χ#super[2]; 分布。Benhamou–Melot \[30\] 给出了该命题的七种不同证明。我们将检验统计量除以同单调（最大相依）情形下的值以及样本量 n，将其缩放到区间\[0, 1\]。这引出 Cramér’s V

#dmath($ V = sqrt(frac(chi^2 \/ n, min { m_1 - 1 \, m_2 - 1 })) in \[ 0 \, 1 \] . $)

Cohen \[78\] 的第 7.2.3 节给出了小、中、大依赖程度的经验法则。Cohen \[78\] 将 x#sub[1]; 与 x#sub[2]; 之间的关联称为小关联，若其小于 0.1；大小为 0.3 时为中等强度；该值约为 0.5 时为大效应。我们的结果见表 13.4。显然，VehBrand 与 VehPower 及 VehAge 之间均存在一定关联，这也可从图 13.13 看出；对于其余变量，依赖程度稍弱。不出所料，Cramér’s V 在 Region 与对数密度之间最大。

#tab("13.4", [分类特征分量与分类后的连续分量之间的 Cramér’s V], [#tablebody[
#table(
  columns: 8,
  inset: 4pt,
  stroke: 0.45pt + luma(190),
  table.header(table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[VehPower]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[车辆年龄]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[驾驶人年龄]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[奖惩等级]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[对数密度]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[车辆燃料类型]],
table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[地区]]),
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[车辆品牌]],
  table.cell(align: left + horizon)[0.16],
  table.cell(align: left + horizon)[0.17],
  table.cell(align: left + horizon)[0.06],
  table.cell(align: left + horizon)[0.03],
  table.cell(align: left + horizon)[0.05],
  table.cell(align: left + horizon)[0.12],
  table.cell(align: left + horizon)[0.13],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[地区]],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[0.09],
  table.cell(align: left + horizon)[0.05],
  table.cell(align: left + horizon)[0.04],
  table.cell(align: left + horizon)[0.24],
  table.cell(align: left + horizon)[0.09],
  table.cell(align: left + horizon)[],
  table.cell(fill: luma(238), align: center + horizon)[#text(weight: "bold")[区域]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[0.87],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[]
)
]])

在图 13.14 中，我们展示了不同法国地区中的车辆品牌；对于这两个分类变量，Cramér’s V 为 0.13，相乘后得到的值大于 0.4，根据 Cohen \[78\]，这属于相当强的关联。我们注意到，在某些地区，法国汽车品牌 B1 和 B2 非常占主导地位，而在科西嘉岛（R94），我们业务组合中 80% 的汽车是日本或韩国汽车 B12。我们的业务组合在地区 R24 的风险暴露最大，见图 13.11；在该地区，法国汽车占主导地位。

#fig("13.14", [不同法国地区的车辆品牌], [#image("../figures/fig_ch13_13_14.png", width: 100%)])

接下来，我们研究该法国 MTPL 示例的索赔额。图 13.15 展示了经验密度图和双对数图。这两幅图已经揭示了我们在索赔额建模中经常面临的主要困难。从经验密度图中可观察到，存在许多固定金额的赔付（红色竖线），它们不符合任何绝对连续分布函数假设。双对数图显示出厚尾性，因为在对数尺度上渐近观察到一条负斜率直线；这表明尾部正则变化，因此 EDF 在原始观测尺度上不是合适的模型。

#fig("13.15", [观测索赔额的经验密度图与双对数图], [#image("../figures/fig_ch13_13_15.png", width: 100%)])

图 13.16 给出了各特征水平下索赔额的箱线图（我们省略须线之外的索赔，因为重尾性会扭曲图形）。橙色的经验均值远大于红色的中位数，这也体现了重尾性。从这些图我们得出结论：索赔额对特征值似乎不太敏感，这可能使对索赔额使用回归模型受到质疑。

#fig("13.16", [各特征水平下索赔额的箱线图：这些图省略了须线之外的索赔；红色表示中位数，橙色表示经验均值], [#image("../figures/fig_ch13_13_16.png", width: 76%)])

图 13.17 给出了不同特征水平的密度图。有趣的是，特征似乎决定了各峰值的大小，例如，若关注 Area，图 13.17（左上），可见地区代码主要影响各峰值的大小。这或许可解释为各峰值对应不同索赔类型，而这些类型在地区代码间的发生频率不同。

#fig("13.17", [按特征分量不同水平划分的经验索赔额密度], [#image("../figures/fig_ch13_13_17.png", width: 76%)])

== 13.2　瑞典摩托车数据

我们的第二个例子考虑瑞典摩托车数据，该数据最初用于 Ohlsson–Johansson \[290\]。可通过 R 库 CASdatasets \[113\] 获取，名称为 swmotorcycle。Listing 13.3 给出了我们采用的数据清理，Listing 13.4 给出了清理后数据的摘录。

#envblock([Listing 13.3 应用于瑞典摩托车数据集的数据清理], [
#align(center)[#image("../figures/fig_ch13_x03.png", width: 100%)]
], listing: true)

#envblock([Listing 13.4 瑞典摩托车数据集的摘录], [
#align(center)[#image("../figures/fig_ch13_x04.png", width: 100%)]
], listing: true)

我们简要描述该数据。该数据考虑摩托车的综合保险。其承保摩托车除碰撞以外的损失或损坏，例如由盗窃、火灾或恶意破坏造成的损失或损坏。该数据考虑 1994–1998 年按特征水平汇总的索赔。在 62’036 个不同特征中，有 656 个存在索赔，因此，在所考虑期间，所有特征组合中只有略高于 1% 发生索赔。

我们首先描述 Listing 13.4 第 2–10 行列出的可用变量：

#numlist((
[
1\.
OwnerAge：摩托车车主年龄，取值于 {18, …, 70} 岁（由于 70 岁以上数据稀少，我们在 70 岁处作删失）；
],
[
2\.
性别：摩托车所有者的性别，为女性或男性；
],
[
3\.
地区：瑞典的7个地理区域，分别为(1)瑞典三大城市的中心部分，(2)郊区和中等城镇，(3)除区域(5)–(7)以外的小城镇，(4)除区域(5)–(7)以外的小城镇和乡村，(5)北部城镇，(6)北部乡村，以及(7)哥特兰岛（瑞典最大的岛屿）；
],
[
4\.
风险等级：根据所谓的EV比率得到的7个有序摩托车类别，该比率定义为（发动机功率（kW）× 100）/（车辆重量（kg）+ 75kg）；
],
[
5\.
车辆年龄：摩托车的年龄，以{0, …, 30}年计（我们在30处删失）；
],
[
6\.
奖励等级：从1到7的有序奖惩等级，入门等级为1；
],
[
7\.
风险暴露：以年度单位计的总风险暴露，这些风险暴露针对给定的特征组合进行汇总，得到总风险暴露\[0.0274, 31.3397\]，最短的记录对应10天，最长的记录对应超过31年；
],
[
8\.
索赔次数：给定特征下的索赔次数N#sub[i];；
],
[
9\.
索赔额：给定特征下的总索赔额（对所有索赔汇总）。
]
,))

我们从对清单13.4中瑞典摩托车数据的描述性和探索性分析开始。我们有n = 62′036个具有正风险暴露的不同特征组合。该风险暴露是对具有固定特征组合的各个保单进行汇总得到的。我们用N#sub[i];表示特征i上的索赔次数，这对应于ClaimNb，总索赔额ClaimAmount记为$S_i = sum_(j = 1)^(N_i) Z_(i \, j)$，其中Z#sub[i,j];是特征i上的单个索赔额（在发生索赔的情况下）。经验索赔频率为$macron(lambda) = sum_(i = 1)^n N_i \/ sum_(i = 1)^n v_i = 1.05 %$，平均索赔额为$macron(mu) = sum_(i = 1)^n S_i \/ sum_(i = 1)^n N_i = 24' 641$瑞典克朗SEK。

图13.18显示了所有风险暴露的箱线图以及所有保险保单上的索赔次数。我们注意到，保险索赔对该产品而言是稀有事件，因为经验索赔频率仅为$macron(lambda) = 1.05 %$。

#fig("13.18", [（左）对数尺度下风险暴露的箱线图（水平线对应1个会计年度），（右）瑞典摩托车数据中每个特征下观测到的索赔次数ClaimNb的直方图], [#image("../figures/fig_ch13_13_18.png", width: 100%)])

图13.19和13.20给出了协变量组分OwnerAge、Area、RiskClass、VehAge和BonusClass的边际总风险暴露（按性别划分）、边际索赔频率和边际平均索赔额。我们观察到性别之间的组合非常不平衡，只有11%的总风险暴露来自女性。女性的经验索赔频率为0.86%，男性为1.08%。我们注意到女性索赔频率来自（仅）61次索赔（基于女性7’094会计年度的风险暴露，而男性为57’679）。因此，很难单独分析女性，图13.19和13.20（中间和rhs）中的所有边际索赔频率和索赔额都是对两性联合分析的。如果我们运行一个仅包含Gender作为特征组分的简单泊松GLM，结果表明女性频率比男性频率低20%（记住每个虚拟变量具有平衡性质，见例5.12），但在5%显著性水平上，该变量不应保留在模型中。索赔额也是如此。

#fig("13.19", [（顶行、中行和底行）OwnerAge、Area、RiskClass：（lhs）风险暴露直方图（按性别划分），（中间）观测索赔频率，（rhs）具有N#sub[i]; \> 0的特征的观测平均索赔额$macron(mu)_i = S_i \/ N_i$的箱线图（对数尺度）], [#image("../figures/fig_ch13_13_19.png", width: 76%)])

#fig("13.20", [（顶行和底行）VehAge、BonusClass：（lhs）风险暴露直方图（按性别划分），（中间）观测索赔频率，（rhs）具有N#sub[i]; \> 0的特征的观测平均索赔额$macron(mu)_i = S_i \/ N_i$的箱线图（对数尺度）], [#image("../figures/fig_ch13_13_20.png", width: 90%)])

图13.19和13.20（中间）中的经验边际频率补充了±2个标准差的置信带。从图中我们得出结论，应保留解释变量OwnerAge、Area、RiskClass和VehAge，但变量BonusClass似乎没有任何预测能力。乍一看，这似乎令人惊讶，因为奖励等级编码了过去索赔历史。我们的索赔不需要奖励等级的原因是我们考虑的是摩托车综合保险，承保碰撞以外的摩托车损失或损坏（例如由盗窃、火灾或故意破坏造成的），而奖励等级编码的是碰撞索赔。

对于回归分析，由于风险暴露小且行为相似，区域5至7应合并，同样适用于RiskClass 6和7，以及VehAge大于20。

图13.21显示了特征之间的相关性：（顶部）连续特征之间的相关性，（底部）连续特征与分类Area特征之间的依赖关系。我们存在一些依赖关系，例如，在区域1（瑞典三个最大的城市）中，摩托车更轻（RiskClass）且不那么旧。年长者驾驶的摩托车不那么重且更旧，而较旧的摩托车不那么重。

#fig("13.21", [（顶部）相关性：右上角显示Pearson相关性；左下角显示Spearman的Rho；（底部）OwnerAge、RiskClass、VehAge对Area的箱线图（其中区域5–7已合并）], [#image("../figures/fig_ch13_13_21.png", width: 90%)])

图13.22给出了平均索赔额$macron(mu)_i = S_i \/ N_i$的经验密度、经验分布和双对数图。由双对数图可得出结论：对于该摩托车保险产品，平均索赔额并非重尾。

#fig("13.22", [（左）经验密度，（中）经验分布，（右）N#sub[i]; \> 0 的特征的平均索赔额$macron(mu)_i = S_i \/ N_i$的双对数图], [#image("../figures/fig_ch13_13_22.png", width: 100%)])

== 13.3　威斯康星地方政府财产保险基金

第三个例子考虑威斯康星地方政府财产保险基金（LGPIF）的财产保险索赔。该数据#footnote[https://github.com/OpenActTexts/Loss-Data-Analytics/tree/master/Data.]已通过 Frees \[135\] 的图书项目提供，#footnote[https://ewfrees.github.io/Loss-Data-Analytics/.]并也在 Lee 等\[236\] 中使用。威斯康星 LGPIF 是一个由威斯康星州保险专员办公室管理的保险池。该基金为县、学校、图书馆、机场等地方政府机构提供保险保障。它为建筑物和机动车辆的财产索赔提供保险，并排除某些自然和人为风险，如洪水、地震或核事故。我们给出数据描述（已对原始数据做了一些数据清洗）。

#envblock([清单 13.5 威斯康星 LGPIF 数据集摘录], [
#align(center)[#image("../figures/fig_ch13_x05.png", width: 100%)]
], listing: true)

该数据的一个特殊之处在于，我们在清单 13.5 的第 11 行有一段简短的索赔描述。该描述使我们能够更好地理解索赔类型，而不只是知道受到了哪种风险类型的影响。

图13.23给出了观测到的 LGPIF 索赔额的经验密度（在 50’000 处上截断）和双对数图。大多数索赔低于 10’000，然而双对数图清楚表明该数据是重尾的，最大索赔额为 12’922’218，且有 13 笔索赔超过 100 万。清单 13.5 中给出的特征对这些索赔作了进一步描述。

#fig("13.23", [（左）经验密度（在 50’000 处上截断），（右）观测到的 LGPIF 索赔额的双对数图], [#image("../figures/fig_ch13_13_23.png", width: 100%)])

在我们的例子中，我们不着重于对索赔额大小建模，而是旨在根据索赔描述预测风险类型。共有 9 种不同的风险类型：火灾（Fire）、雷击（Lightning）、冰雹（Hail）、风灾（Wind）、WaterW、WaterNW、车辆（Vehicle）、故意破坏（Vandalism）和杂项（Misc）。最后一个标签包含所有无法归入前述任一风险类型的索赔，WaterW 指与天气有关的水相关索赔，WaterNW 指与天气无关的水相关索赔。若只关注后一个问题，则有更多可用数据，因为有一个训练数据集和一个验证数据集，二者均包含风险类型和索赔描述。#footnote[https://github.com/OpenActTexts/Loss-Data-Analytics/tree/master/Data。] 这样的索赔描述共有 6’031 条，见清单 13.6，这些描述在第 10 章的文本识别中研究。

#envblock([清单 13.6 威斯康星 LGPIF 索赔描述摘录], [
#align(center)[#image("../figures/fig_ch13_x06.png", width: 100%)]
], listing: true)

== 13.4　瑞士事故保险数据

我们的下一个例子考虑瑞士意外保险数据。#footnote[https://www.unfallstatistik.ch/。]该数据集不公开。瑞士意外保险对雇员是强制性的，即依法每位雇主都必须签订保险合同，以保护雇员免受意外事故伤害。该保险覆盖工作事故和休闲事故，并涵盖医疗费用和每日津贴。Listing 13.7 给出了数据摘录。BU 行表明是工作事故还是休闲事故，第10行给出医疗费用，第12行显示津贴费用。在后续分析中，我们仅考虑医疗费用。

#envblock([Listing 13.7 瑞士意外保险数据集摘录], [
#align(center)[#image("../figures/fig_ch13_x07.png", width: 100%)]
], listing: true)

Sector 表示投保公司的劳动行业部门，AccQuart 给出事故季度，因为休闲索赔具有季节性成分，RepDel 以年为单位给出报告延迟，Age 是受伤者的年龄（以5岁为组距），InjType 和 InjPart 分别表示伤害类型和受伤身体部位。

图13.24给出了观测到的瑞士意外保险索赔额的经验密度（在10’000处上截断）和双对数图。大多数索赔低于5’000，然而，双对数图显示出一定的重尾性，最大索赔额超过1’300’000 CHF。

#fig("13.24", [（左）经验密度（在10’000处上截断），（右）观测到的瑞士意外保险索赔额的双对数图], [#image("../figures/fig_ch13_13_24.png", width: 100%)])

图13.25显示了按不同特征分量划分的平均索赔额：（上排）Sector、AccQuart、RepDel，（下排）Age、InjType、InjPart，此外还按工作事故和休闲事故划分（彩色版中为青色和灰色）。通常，休闲事故的数量更多，且平均成本高于工作场所事故。从图13.25（上排左侧）可以观察到，不同劳动行业部门之间的平均索赔额差异相当大（青色柱），而平均休闲索赔额（灰色柱）在不同劳动行业部门之间相近。平均索赔额在伤害类型和受伤身体部位之间差异相当大（下排中间和右侧），但在工作索赔和休闲索赔之间没有差异。

#fig("13.25", [按不同特征分量划分的平均索赔额：（上排）Sector、AccQuart、RepDel，（下排）Age、InjType、InjPart，并按工作事故和休闲事故划分（彩色版中为青色/灰色）], [#image("../figures/fig_ch13_13_25.png", width: 90%)])
