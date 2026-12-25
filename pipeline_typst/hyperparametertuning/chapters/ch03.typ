#import "../style.typ": *

#chapter("第 3 章　模型", authors: ("Thomas Bartz-Beielstein", "Martin Zaefferer"))

#abstract[本章对机器学习（ML）与深度学习（DL）方法给出了独特而全面的概述与阐释。文中介绍了常用的 ML 与 DL 方法、它们的超参数配置，以及类型、敏感性和稳健性等特征，还有确定超参数的启发式规则、约束条件和可能的交互作用。我们特别涵盖以下方法：K 近邻（KNN）、弹性网（EN）、决策树（DT）、随机森林（RF）、极端梯度提升（XGBoost）、支持向量机（SVM）以及 DL。本章本身即可作为一本独立的手册使用，它凝聚了将理论知识转化为实用指南的多年经验。]

== 3.1　方法与超参数

下面我们对 ML 与 DL 方法的超参数进行综述与描述。需要强调的是，这并不是它们参数的完整列表，而是涵盖了根据文献使用相当频繁的那些参数。

由于超参数的具体名称和含义可能取决于所用的实际实现，我们为每个模型选择了一个参考实现。所选实现均为统计编程语言 R 中的包。因此，我们的描述与用户的实际体验保持一致，用户在实践中调优 ML 与 DL 方法时便能识别出相关参数。具体而言，我们涵盖表 3.1 所示的方法。

#tab("3.1", [概览：本书分析的方法与超参数。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.64em, spacing: 0pt)
  let rows = (
    ([KNN，kknn], [$k$], [邻居数]),
    ([], [$p$], [$p$ 范数]),
    ([EN，glmnet], [alpha], [损失函数的权重项]),
    ([], [lambda], [模型质量与复杂度之间的权衡]),
    ([], [thresh], [模型收敛阈值，即内部坐标下降的收敛阈值]),
    ([DT，rpart], [minsplit], [一次分裂所需的最少观测数]),
    ([], [minbucket], [端节点（叶）中的最少观测数]),
    ([], [cp], [复杂度参数]),
    ([], [maxdepth], [决策树中叶的最大深度]),
    ([RF，ranger], [num.trees], [集成模型中组合的树的数量]),
    ([], [mtry], [每次分裂随机选择的特征数]),
    ([], [sample.fraction], [为训练某棵树而随机抽取的观测数（比例）]),
    ([], [replace], [随机抽取样本是否放回]),
    ([], [respect.unordered.factors], [分类变量分裂的处理方式]),
    ([XGBoost，xgboost], [eta], [学习率，也称“收缩”参数]),
    ([], [nrounds], [提升步数]),
    ([], [lambda], [模型的正则化]),
    ([], [alpha], [权重 L1 正则化的参数]),
    ([], [subsample], [每次迭代中随机选取的观测比例]),
    ([], [colsample_bytree], [为树的分裂选择的特征数]),
    ([], [gamma], [在假定每次分裂有最小改进时树的分裂数]),
    ([], [maxdepth], [决策树中叶的最大深度]),
    ([], [min_child_weight], [限制每棵树的分裂数]),
    ([SVM，e1071], [degree], [多项式的次数（多项式核函数的参数）]),
    ([], [gamma], [多项式核、径向基核与 sigmoid 核函数的参数]),
    ([], [coef0], [多项式核与 sigmoid 核函数的参数]),
    ([], [cost], [正则化参数，对模型的约束违反进行加权]),
    ([], [epsilon], [正则化参数，定义预测值周围的带状区间]),
    ([DL，keras/tensorflow], [—], [参见第 8、9、10、11 章]),
  )
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.55em,
    row-gutter: 1.8pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*模型，R 包*], [*超参数*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

本表概述了这些方法、它们的 R 包以及相关超参数。在对具体超参数作简短的一般性描述之后，将针对每个超参数描述以下特征：

- *类型*：描述类型（例如 integer）与复杂度（例如标量）。这些数据类型在第 2.7.3 节中描述。书中还列出了本书实验所用 R 包 SPOTMisc 中该实现的变量类型。
- *默认值*：R 包 SPOTMisc 中 getModelConf 指定的默认值。
- *敏感性*：描述模型受参数变化影响的程度。敏感性与 Probst 等人（2019a）定义的可调性密切相关，因为可调性表示参数在参考值附近获得改进的潜力。
- *启发式规则*：描述寻找良好超参数设置的方法。
- *范围*：描述可行值，即下界与上界、约束等。
- *变换*：getModelConf 中指定的变换。
- *边界*：getModelConf 中指定的下界与上界。
- *约束*：针对特定设置或算法的附加约束。
- *交互作用*：描述参数之间的交互作用。

每个描述的最后都附有简短的文献实例综述，给出该方法如何被调优的线索。

#attention(title: "默认超参数", [本章中的默认值指的是未经变换的值，即描述中列出的变换并未应用。])

== 3.2　K 近邻

=== 3.2.1　描述

在统计判别领域，KNN 分类是一种成熟而成功的方法。Hechenbichler 与 Schliep（2004）开发了一种扩展的 KNN 版本，其中可以考虑最近邻的距离。KNN 模型为每个 $x$ 确定距离 $x$ 最近的 $k$ 个邻居，例如基于闵可夫斯基距离（式（2.1））。对于回归，使用邻居的均值（James 等，2017）；对于分类，模型的预测是邻域中观测到的最频繁类别。由此产生两个相关超参数（$k$、$p$）。此外，还可以考虑一个分类超参数：评估算法的选择（例如在暴力搜索与 KD 树之间选择）（Friedman 等，1977）。不过，这主要影响计算效率，而非实际性能。

我们考虑 R 包 kknn#footnote[https://cran.r-project.org/package=kknn。]（Schliep 等，2016）中的实现。

=== 3.2.2　K 近邻的超参数

*KNN 超参数 $k$*

参数 $k$ 确定模型考虑的邻居数量。在回归情况下，它影响模型预测函数的平滑程度；类似地，它影响分类情况下决策边界的平滑程度。

较小的 $k$ 值导致相当非线性的预测器（或决策边界），而较大的 $k$ 值趋向于更线性的形状（James 等，2017）。当 $k = 1$ 时，模型在任何训练数据样本上的误差均为零，但这并不能对泛化误差作出任何结论（James 等，2017）。较大的 $k$ 值有助于处理噪声较大的数据。此外，较大的 $k$ 值会增加模型的运行时间。

*类型*：integer，标量。*默认值*：7。*敏感性*：通过 $k$ 确定邻域大小是一个相当敏感的决策。James 等人（2017）将其描述为一种剧烈的影响。不过，这仅在各个类别难以分离（分类情况下）时成立。如果类别之间有很大的间隔，决策边界的形状就不那么重要（见 Domingos 2012，图 3）。因此，超参数的敏感性取决于所考虑的问题与数据。Probst 等人（2019a）也把 $k$ 认定为敏感（即可调）的超参数。*启发式规则*：如上所述，$k$ 的选择可能依赖于数据性质，因此无法给出一般规则。在个别情况下，确定距离……*变换*：trans_id。*边界*：lower = 1；upper = 30。*约束*：无。*交互作用*：我们不知道超参数之间有任何交互作用。不过，$k$ 与 $p$ 都会改变样本的感知邻域，从而改变决策边界的形状。因此，这两个超参数之间很可能存在交互作用。

*KNN 超参数 $p$*

超参数 $p$ 影响 KNN 中用于确定最近邻的距离度量。常用的度量是闵可夫斯基距离，见式（2.1）。此外，对于数据集中非数值特征，也可以选择其他距离（即对分类特征使用汉明距离）。R 包 kknn 中的实现通过虚拟编码把分类变量转换为数值变量，然后在结果数据上使用闵可夫斯基距离。与 $k$ 类似，$p$ 会改变观测到的邻域。虽然 $p$ 不改变邻居的数量，但它仍会影响邻居的选择。

*类型*：double，标量。*默认值*：log10(2)。*敏感性*：可以预期，模型对 $p$ 的变化不如对 $k$ 的变化敏感，因为要改变特定数据样本的邻居集合，需要相当极端的变化。这就解释了为什么许多出版物在调优时不考虑 $p$，见表 3.2。然而，Alfeilat 等人（2019）的详细研究表明，距离度量的变化会对模型准确率产生显著影响。Alfeilat 等人（2019）只测试了闵可夫斯基距离（式（2.1））的几个特例：曼哈顿距离（$p = 1$）、欧几里得距离（$p = 2$）与切比雪夫距离（$p = infinity$）。他们没有说明其他值是否也可能有意义。*启发式规则*：距离度量（因而 $p$）的选择取决于数据，很难推导出一般性建议或经验法则（Alfeilat 等，2019）。*范围*：通常考虑区间 $1 <= p <= 2$。下界为 $p > 0$。注意：当 $p < 1$ 时，闵可夫斯基距离不是度量（Alfeilat 等，2019）。理论上 $p = infinity$ 是可能的（得到切比雪夫距离），但在 kknn 实现中不可行。*变换*：trans_10pow。*边界*：lower = -1；upper = 2。*约束*：无。

#tab("3.2", [KNN 调优的文献实例综述。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.64em, spacing: 0pt)
  let rows = (
    ([], [—], [(Schratz 等，2019)，加权 KNN 变体，空间数据，1 个数据集)], [], []),
    ([$k$], [10–400], [NA], [], [(Khan 等，2020)，缺陷检测，5 个数据集]),
    ([$p$], [1–100], [NA], [], []),
    ([$k$], [1–17], [NA], [], [(Osman 等，2017)，缺陷检测，5 个数据集]),
    ([$p$], [0.5–5], [NA], [], []),
    ([$k$], [1–5], [2 或 5], [\*], [(Probst 等，2019a)，各种应用，38 个数据集]),
    ([$k$], [1–30], [2 至 30], [\*], [(Doan 等，2020)，钢筋混凝土冲击损伤，1 个数据集]),
    ([$k$], [7–51], [9], [], []),
    ([$p$], [1–11], [3], [], []),
  )
  table(
    columns: (3.0em, 4.2em, 4.2em, 2.2em, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.8pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  v(2pt)
  text(size: 7.8pt)[$*$ 表示结果依赖于数据集（多个数据集）。]
})

表 3.2 简要综述了 KNN 被调优的文献实例。

*交互作用*：我们不知道超参数之间有任何已知的交互作用。不过，$k$ 与 $p$ 都会改变样本被感知的邻域，从而改变决策边界的形状。这两个超参数之间很可能存在交互作用。

== 3.3　正则化回归（弹性网）

=== 3.3.1　描述

EN 是一种正则化回归方法（Zou 和 Hastie，2005）。正则化回归可用于拟合模型系数较少的回归模型。EN 的特例包括 Lasso 与岭回归。

当 $k$ 较大时，即数据集为高维时（特别是但不限于 $k > n$ 时），或者当数据集中的变量彼此高度相关时，正则化是有用的（Zou 和 Hastie，2005）。较简单的模型（即系数较少，另见定义 2.27）有助于减少过拟合。过拟合是指模型对训练数据适应得极好，但因此泛化很差，即对未见数据的预测很差。由于复杂度降低，所得模型也更容易为人类所理解。

在训练过程中，非正则化回归降低模型误差（例如通过最小二乘法），但不降低模型复杂度。EN 还考虑一个惩罚项，它随模型中包含的系数数量（即非零系数的数量）而增长。

作为参考实现，我们使用 R 包 glmnet#footnote[https://cran.r-project.org/package=glmnet。]（Friedman 等，2020；Simon 等，2011）。

=== 3.3.2　弹性网的超参数

*EN 超参数 alpha*

参数 alpha（$alpha$）对 EN 模型中损失函数惩罚项的两个组成部分进行加权（Friedman 等，2010）：

#eqn("3.1", [$ min_(beta_0, beta) 1/(2n) sum_(i=1)^n (y_i - beta_0 - x_i^T beta)^2 + lambda P(alpha, beta). $])

惩罚项 $P(alpha, beta)$ 为（Friedman 等，2010）

#eqn("3.2", [$ (1 - alpha) 1/2 ||beta||_2^2 + alpha ||beta||_1, $])

其中 $beta in RR^p$ 是 $p$ 个模型系数组成的向量，$beta_0 in RR$ 是截距系数。$alpha = 0$ 对应岭回归的特例，$alpha = 1$ 对应 Lasso 回归（Friedman 等，2010）。

参数 alpha 允许在 Lasso 与岭回归之间找到一个折中或权衡。这可能是有利的，因为两种变体有不同的后果。岭回归使强相关变量的系数彼此接近（极端情况：完全相同的变量获得相同的系数）（Friedman 等，2010）。相比之下，Lasso 回归在这种情况下往往只产生一个系数（其他系数为零）（Friedman 等，2010）。

*类型*：double，标量。*默认值*：1。*敏感性*：Friedman 等人（2010）的经验结果表明，EN 模型对 alpha 的变化可能相当敏感。*启发式规则*：我们不知道设置该参数的启发式规则。正如 Friedman 等人（2010）所述，如果希望得到一个系数较少且无退化风险的模型，可以把 alpha 设为接近 1 的值。*范围*：$alpha in [0, 1]$。*变换*：trans_id。*边界*：lower = 0；upper = 1。*约束*：无。*交互作用*：lambda 与 alpha 相互作用，见第 3.3.2 节。

*EN 超参数 lambda*

超参数 lambda 影响式（3.1）中惩罚项 $P(alpha, beta)$ 的作用强度。非常大的 lambda 值会使许多模型系数（$beta$）被置为零。相应地，如果 lambda 很小（接近零），则只有少数模型系数变为零。因此，lambda 常常与其他超参数区别对待：在许多情况下，感兴趣的是若干个 lambda 值，而不是单个值（Simon 等，2011）。lambda 不存在唯一的“最优解”，因为它控制着模型质量与复杂度（非零系数的数量）之间的权衡。因此，通常会向用户推荐一整套 lambda 值，由用户从中选择能提供其所希望的特定权衡的模型。

*类型*：double，标量。*默认值*：未实现，因为该参数不被调优。*敏感性*：EN 必然对 lambda 敏感，因为极端值会导致完全不同的模型，即所有系数均为零或没有系数为零。Friedman 等人（2010）的图 1 也表明了这一点。*启发式规则*：通常，lambda 由某种网格搜索确定，其中测试一系列递减的 lambda 值（Friedman 等，2010；Simon 等，2011）。序列从一个足够大的 lambda 值开始，使得 $beta = 0$。当所得模型开始逼近非正则化模型时，序列结束（Simon 等，2011）。*范围*：$lambda in (0, infinity)$（注意：$lambda = 0$ 也是可能的，但会导致简单的非正则化模型）。使用对数尺度似乎是合理的，如 Probst 等人（2019a）的研究中所用，以覆盖非常小和非常大的广泛取值。*变换*：未实现，因为该参数不被调优。*边界*：未实现，因为该参数不被调优。*约束*：无。*交互作用*：lambda 与 alpha 相互作用，二者对确定系数 $beta$ 都是核心的（另见 Friedman 等，2010，图 1）。

#tab("3.3", [EN 调优的文献实例综述。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.64em, spacing: 0pt)
  let rows = (
    ([], [], [], [], [(Probst 等，2019a)，各种应用，38 个数据集)]),
    ([minsplit], [1–60], [6.7 至 49.15], [\*], []),
    ([maxdepth], [1–30], [9 至 28], [\*], []),
    ([cp], [0–1], [0 至 0.528], [\*], []),
    ([minbucket], [1–60], [1 至 44.1], [\*], []),
    ([], [], [], [], [(Wong 等，2019)，医疗数据，1 个数据集)]),
    ([cp], [$10^(-6)$–$10^(-1)$], [$10^(-2)$], [], []),
    ([], [], [], [], [(Khan 等，2020)，软件缺陷检测，5 个数据集)]),
    ([minbucket], [1–50], [NA], [], []),
    ([], [], [], [], [(Gomes Mantovani 等，2018)，各种数据集，94 个数据集)]),
    ([minsplit], [1–50], [], [], []),
    ([minbucket], [1–50], [], [], []),
    ([cp], [0.0001–0.1], [], [], []),
    ([maxdepth], [1–50], [], [], []),
    ([], [], [], [], [本研究，见第 8 章，Census-Income（KDD）数据集（CID）]),
    ([minsplit], [1–300], [16（不相关）], [], []),
    ([minbucket], [0.1–0.5], [0.17（不相关）], [], []),
    ([cp], [$10^(-10)$–1], [$10^(-3)$（最相关的超参数）], [], []),
    ([maxdepth], [1–30], [>10], [], []),
  )
  table(
    columns: (6.5em, 4.2em, 5.8em, 2.5em, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.8pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  v(2pt)
  text(size: 7.8pt)[$*$ 结果依赖于数据集（多个数据集）。$**$ 使用了 glmnet 中集成的自动调优过程。]
})

*EN 超参数 thresh*

参数 thresh 是模型收敛（即内部坐标下降收敛）的阈值。当系数更新后的变化低于该值时，模型训练结束（Friedman 等，2020）。与 lambda 之类的参数不同，thresh 不是正则化参数，因此 thresh 与模型系数数量之间存在明确的联系。

作为停止准则，thresh 会影响模型训练的持续时间（较大的 thresh 值会加快训练）以及模型质量（较大的 thresh 值可能会降低质量）。

*类型*：double，标量。*默认值*：-7。*敏感性*：只要 thresh 处于合理的取值范围内，模型就不会对其变化敏感。极大的值可能导致相当差的模型，极小的值可能导致显著更长的训练时间。*启发式规则*：未知。*范围*：$"thresh" approx 0$，$"thresh" > 0$。由于 thresh 在大多数情况下敏感性较低，把它设在粒度较粗的对数尺度上似乎是合理的。*示例*：$"thresh" = 10^(-20), 10^(-18), ..., 10^(-4)$。*变换*：trans_10pow。*边界*：lower = -8；upper = -1。*交互作用*：未知。

总之，表 3.3 简要综述了 EN 被调优的文献实例。

== 3.4　决策树

=== 3.4.1　描述

决策树与回归树是通过相继决策（称为分裂）把数据空间划分为各个片段的模型。

决策树的过程大体如下：从根节点（包含所有观测）开始进行第一次分裂。每次分裂作用于一个变量（或特征）。该变量与一个阈值进行比较。所有小于该阈值的观测被分配到一个新节点，其余观测被分配到另一个新节点。然后对每个节点重复这一过程，直到达到终止准则，或每个端节点中只剩下一个观测。端节点也称为叶（沿用树的类比）。

James 等人（2014）给出了基于树的模型的详细描述。Zharmagambetov 等人（2019）概述了决策树的实现与算法。Gomes Mantovani 等人（2018）描述了若干实现的超参数调优。作为参考实现，我们参考 R 包 rpart（Therneau 和 Atkinson，2019；Therneau 等，2019）。

=== 3.4.2　决策树的超参数

*DT 超参数 minsplit*

如果树中某个节点的观测数少于 minsplit，则不再对该节点进行进一步分裂。因此，minsplit 限制了树的复杂度（节点数）。minsplit 值较大时，进行的分类较少。恰当选择 minsplit 可以避免过拟合。此外，该参数还影响决策树训练的时间（Hastie 等，2017）。

*类型*：integer，标量。*默认值*：20。*敏感性*：树可能对影响其复杂度的参数非常敏感。与 minbucket、cp 和 maxdepth 一起，minsplit 是最重要的超参数之一（Gomes Mantovani 等，2018）。*启发式规则*：在某些实现中，如果该参数可用，minsplit 会被设为 minbucket 的三倍（Therneau 和 Atkinson，2019）。*范围*：$"minsplit" in [1, n]$，建议 $"minsplit" << n$，否则会出现节点极少的树。只有整数值有效。*变换*：trans_id。*边界*：lower = 1；upper = 300。*约束*：$"minsplit" > "minbucket"$。这是一个软约束，即即使违反也会创建有效模型，但 minsplit 将不再有任何作用。*交互作用*：参数 minsplit、minbucket、cp 和 maxdepth 都会影响树的复杂度，因此这些参数之间很可能存在交互作用。此外，对于 minbucket 的某些值，minsplit 不起作用（见约束）。其他参数组合之间也可能存在类似（取决于数据的）关系。

*DT 超参数 minbucket*

minbucket 指定树中端节点（叶）的最少数据点数。其实际含义与 minsplit 类似。取值越大，minbucket 也越会限制分裂次数，从而限制树的复杂度。补充说明：minbucket 是相对于 minsplit 设置的，即我们使用表示相对于 minsplit 的百分比的数值。若 $"minbucket" = 1.0$，则 $"minbucket" = "minsplit"$。minsplit 应大于或等于 minbucket。

*类型*：integer，标量。*默认值*：1/3。*敏感性*：见 minsplit。*启发式规则*：在参考实现中，如果该参数可用，minbucket 被设为 minsplit 值的三分之一（Therneau 等，2019）。*范围*：$"minbucket" in [1, n]$，建议 $"minbucket" << n$，否则会出现节点极少的树。只有整数值有效。*变换*：trans_id。*边界*：lower = 0.1；upper = 0.5。*约束*：$"minsplit" > "minbucket"$（这是软约束，即使违反也会创建有效模型，但 minsplit 将不再有任何作用）。*交互作用*：见 minsplit。由于 minsplit 与 minbucket 相似，只调优这两个参数中的一个可能是有意义的。

*DT 超参数 cp*

阈值复杂度 cp 控制模型的复杂度，其方式是分裂决策与最小改进挂钩。这意味着，如果一次分裂不能使基于树的模型至少改进因子 cp，则该分裂不会执行。取值越大，cp 越会限制分裂次数，从而限制树的复杂度。

Therneau 与 Atkinson（2019）对 cp 参数描述如下：

#block(width: 92%, inset: (left: 10pt), above: 4pt, below: 6pt, stroke: (left: 1pt + luma(170)), {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.5em)
  set text(size: 9.2pt, fill: luma(45))
  [复杂度参数 cp 与 minsplit 一样是一个建议性参数，但有用得多。它按如下公式指定：
  #eqn("3.3", [$ R_("cp")(T) equiv R(T) + "cp" times |T| times R(T_1), $])
  其中 $T_1$ 是不分裂的树，$|T|$ 是一棵树的分裂次数，$R$ 是风险。这个缩放后的版本比原始的 CART 公式对用户友好得多，因为它没有量纲。$"cp" = 1$ 总会得到一棵不分裂的树。对于回归模型，缩放后的 cp 有非常直接的解释：如果任何一次分裂不能使模型的整体 $R^2$ 至少增加 cp（其中 $R^2$ 是线性模型中的通常定义），那么该分裂就被判定为先验地不值得进行。程序不再继续分裂该分支，从而节省了大量计算工作。默认值 0.01 在“预剪枝”树上相当成功，使得交叉验证步骤只需移除一两个层；但它有时会过度剪枝，特别是在大型数据集上。]
})

*类型*：double，标量。*默认值*：-2。*敏感性*：见 minsplit。*启发式规则*：未知。*范围*：$"paramcp" in [0, 1[$。*变换*：trans_10pow。*边界*：lower = -10；upper = 0。*约束*：无。*交互作用*：见 minsplit。由于 cp 表达的是模型改进的相对因子，它也可能与相应的质量度量（分裂参数）存在交互作用。

*DT 超参数 maxdepth*

参数 maxdepth 限制决策树中叶的最大深度。叶的深度是根与叶之间路径上的节点数。根节点本身不计数（Therneau 和 Atkinson，2019）。

其实际含义与 minsplit 类似。minsplit 与 maxdepth 都可以用来限制树的复杂度。不过，maxdepth 的较小值会降低树的复杂度，而 minsplit 则相反（较大的值导致更低的复杂度）。

#tab("3.4", [DT：文献实例综述。基于树的调优示例配置。], {
  set text(size: 8.0pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([], [—], [], [], [(Probst 等，2019a)，各种应用，38 个数据集]),
    ([minsplit], [1–60], [6.7 至 49.15], [\*]),
    ([maxdepth], [1–30], [9 至 28], [\*]),
    ([cp], [0–1], [0 至 0.528], [\*]),
    ([], [—], [], [], [(Wong 等，2019)，医疗数据，1 个数据集]),
    ([minbucket], [1–60], [1 至 44.1], [\*], []),
    ([cp], [$10^(-6)$–$10^(-1)$], [$10^(-2)$], []),
    ([], [—], [], [], [(Khan 等，2020)，软件缺陷检测，5 个数据集]),
    ([minbucket], [1–50], [NA], []),
    ([], [—], [], [], [(Gomes Mantovani 等，2018)，各种数据集，94 个数据集]),
    ([minsplit], [1–50], [], []),
    ([minbucket], [1–50], [], []),
    ([cp], [0.0001–0.1], [], []),
    ([maxdepth], [1–50], [], []),
    ([], [—], [], [], [本研究，见第 8 章，Census-Income（KDD）数据集（CID）]),
    ([minsplit], [1–300], [16（不相关）], []),
    ([minbucket], [0.1–0.5], [0.17（不相关）], []),
    ([cp], [$10^(-10)$–1], [$10^(-3)$（最相关的超参数）], []),
    ([maxdepth], [1–30], [>10], []),
  )
  table(
    columns: (auto, auto, auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.7pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  text(size: 7.8pt)[$*$ 表示结果依赖于数据集。]
})

*类型*：integer，标量。*默认值*：30。*敏感性*：见 minsplit。*启发式规则*：未知。*范围*：$"maxdepth" in [0, n]$。只有整数值有效。*变换*：trans_id。*边界*：lower = 1；upper = 30。*约束*：无。*交互作用*：见 minsplit。

表 3.4 给出了文献中的实例。

== 3.5　随机森林

=== 3.5.1　描述

决策树的模型质量常常可以通过集成方法得到改进。在这里，许多单独的模型（即许多单独的树）被合并为一个整体模型（集成）。常见的例子是 RF 与 XGBoost 方法。本节讨论 RF 方法，XGBoost 方法将在第 3.6 节讨论。RF 方法同时创建许多决策树，然后通常使用均值（回归情况下）或多数投票（分类情况下）进行预测。

Breiman（2001）所描述的 RF 变体使用两个重要步骤来降低泛化误差：第一，在创建单棵树时，每次分裂只考虑特征的一个随机子集；第二，每棵树获得随机抽取的观测子集用于训练。通常使用自助聚合或 bagging（James 等，2017）的方法。Louppe（2015）对随机森林模型作了全面的讨论，并详细讨论了超参数。Scornet（2017）总结了 RF 模型超参数的理论结果。RF 的调优通常也会考虑第 3.4 节所述的决策树本身的参数。本报告研究的参考实现来自 R 包 ranger#footnote[https://cran.r-project.org/package=ranger。]（Wright，2020；Wright 和 Ziegler，2017）。

=== 3.5.2　随机森林的超参数

*RF 超参数 num.trees*

num.trees 确定在整体集成模型中组合的树的数量。在实践中，它影响方法的质量（更多的树提高质量）以及模型的运行时间（更多的树导致更长的训练与预测时间）。

*类型*：integer，标量。*默认值*：$log(500, 2)$。*敏感性*：根据 Breiman（2001），模型的泛化误差随着树的数量增加而收敛到一个下界。这意味着随着 num.trees 值的增加，模型对该参数的变化会变得不那么敏感。Louppe（2015）的基准测试也表明了这一点。只有当取值相对较小（$"num.trees" < 50$）时，模型才对该参数的变化相当敏感。Probst 等人（2019a）的经验结果也表明，num.trees 的可调性估计相当低。*启发式规则*：已有关于模型相对于 num.trees 收敛的理论结果（Breiman，2001；Scornet，2017），但这并不能形成设置该参数的明确启发式方法。一个常见的建议是把 num.trees 选得足够大（Probst 等，2019c）（因为通常树越多越好），同时确保模型的运行时间不会变得过长。*范围*：$"num.trees" in [1, infinity)$。通常使用几百或几千棵树，另见表 3.5。*变换*：trans_2pow_round。*边界*：lower = 0；upper = 11。*约束*：无。*交互作用*：未知。

*RF 超参数 mtry*

超参数 mtry 确定每次分裂考虑多少个随机选择的特征。因此，它控制着单棵树随机化的一个重要方面。mtry 值 $\ll n$ 意味着树之间的差异更大（更多的随机性）。这增加了单棵树的潜在误差，但整体集成会受益（Breiman，2001；Louppe，2015）。作为一个有益的副作用，mtry $\ll n$ 还可能显著减少运行时间（Louppe，2015）。不过，关于这一参数的结论很大程度上依赖于启发式规则和经验结果。根据 Scornet（2017），目前还没有关于分裂特征随机化的理论结果。

*类型*：integer，标量。*默认值*：$floor(sqrt("nFeatures"))$。*敏感性*：根据 Breiman（2001），RF 对 mtry 的变化相对不敏感：“但该过程对 $F$ 的取值并不过分敏感。使用 $F = 1$ 与较大的 $F$ 值之间的平均绝对误差率之差小于 1。”（Breiman，2001）（此处 $F$ 对应 mtry）。这似乎与 Louppe（2015）的基准测试相矛盾，后者确定 mtry 确实可能有相当大的影响，特别是对于较低的 mtry 值。Probst 等人（2019a）关于可调性的研究也把 mtry 认定为重要（即可调）的参数。这不一定与 Breiman 的观察矛盾，因为 Probst 等人（2019a）在其实验研究中把 RF 确定为可调性最低的模型。因此，虽然 mtry 可能有一定影响（与其他参数相比），但与其他模型的超参数相比时，它可能不那么敏感。*启发式规则*：Breiman（2001）提出以下启发式规则：

#ceq[$ "mtry" = floor(log_2(n) + 1). $]

若存在分类特征，Breiman 建议把该值加倍或变为三倍，但没有给出理论动机。另一个常见的建议是 $"mtry" = sqrt(n)$（或 $"mtry" = floor(sqrt(n))$）。虽然各种 RF 实现都使用这些建议，但并未给出明确的理论动机。当 $n < 20$ 时，两种启发式规则给出的值非常接近。某些实现区分分类（$"mtry" = sqrt(n)$）与回归（$"mtry" = n/3$）。Probst 等人（2019c）描述了使用这些启发式规则的经验结果。*范围*：$"mtry" in [1, n]$。*变换*：trans_id。*边界*：lower = 1；upper = nFeatures。*约束*：无。*交互作用*：未知。

*RF 超参数 sample.fraction*

参数 sample.fraction 确定随机抽取多少个观测来训练某一棵特定的树。

Probst 等人（2019c）写道，sample.fraction 的作用与 mtry 类似。也就是说，它影响树的特性：较小的 sample.fraction（对应较小的 mtry）使单棵树较弱（就预测质量而言），但增加了树的多样性，从而改善集成模型的质量。较小的 sample.fraction 值会减少运行时间（Probst 等，2019c）（在其他参数相等的情况下）。

*类型*：double，标量。*默认值*：1。*敏感性*：sample.fraction 可能对模型质量产生相关影响。Scornet 报告称：“然而，根据经验结果，随机森林中子抽样或树深度的默认值并没有依据，因为对其中任一者进行优化都会带来更好的性能。”*启发式规则*：未知。*范围*：$"sample.fraction" in (0, 1]$。*变换*：trans_id。*边界*：lower = 0.1；upper = 1。*约束*：无。*交互作用*：sample.fraction 可能与影响单棵树训练的 DT 参数（例如 maxdepth、minsplit、cp）存在交互作用。Scornet 指出：“根据中位数森林的理论分析，我们知道不需要同时优化子样本大小与树深度：只优化这两个参数中的一个，其性能与同时优化二者相同”（Scornet，2017）。不过，这一理论观察只对相应的中位数树成立，未必适用于我们所考虑的经典 RF 模型。

*RF 超参数 replace*

参数 replace 指定随机抽取的样本是否放回，即单棵树训练时单个样本是否可以被多次抽到（`replace = TRUE`）或不能（`replace = FALSE`）。若 `replace = TRUE`，两棵树收到同一个数据样本的概率会降低，这可能进一步去相关化树并提高质量。

*类型*：logical，标量。*默认值*：2（TRUE）。*敏感性*：replace 的敏感性通常相当小。不过，Probst 等人（2019c）的综述指出，当存在水平数可变的分类变量时，`replace = TRUE` 可能存在潜在的有害偏差。*启发式规则*：由于上述偏差，选择可以取决于数据特征中基数的方差。然而，目前没有可量化的建议。*范围*：$"replace" in {"TRUE", "FALSE"}$。*变换*：trans_id。*边界*：lower = 1（FALSE）；upper = 2（TRUE）。*约束*：无。*交互作用*：一个明显的交互作用是与 sample.fraction 的交互。两个参数都控制对每棵树训练数据的随机选择。设置（`replace = TRUE` 且 `sample.fraction = 1`）以及设置（`replace = FALSE` 且 `sample.fraction < 1`）都意味着单棵树不会看到整个数据集。

*RF 超参数 respect.unordered.factors*

该参数决定如何处理分类变量的分裂。基本上有三种选项：ignore、order 或 partition，下面简要解释。Wright 与 König（2019）给出了详细讨论。Breiman（2001）也使用的标准是 `respect.unordered.factors = partition`。在这种情况下，考虑名义分类变量的所有潜在分裂。这会得到良好的模型，但所考虑的分裂数量很大，可能导致运行时间不利。

一个朴素的替代方案是 `respect.unordered.factors = ignore`。这里忽略变量的分类性质，转而假定该变量是有序的，分裂的选择方式与数值变量相同。这减少了运行时间，但可能降低模型质量。

更好的选择应是 `respect.unordered.factors = order`。这里首先对每个分类变量排序，排序依据是每个水平在两个类别中第一个类别里的频率（分类情况下），或者依赖于因变量的平均值（回归情况下）。排序之后，该变量被视为数值变量。这样可以得到与 `respect.unordered.factors = ignore` 相当的运行时间，但模型质量可能更好。对于多于两个类别的分类，由于缺乏明确的排序准则，这可能不可行（Wright 和 König，2019；Wright，2020）。

在特定情况下，`respect.unordered.factors = ignore` 在实践中可能效果不错。当变量实际上是名义变量（而对分析者未知）时，就可能出现这种情况。

*类型*：character，标量。*默认值*：1（ignore）。*敏感性*：未知。*启发式规则*：无。*范围*：$"respect.unordered.factors" in {"ignore", "order", "partition"}$。参数 respect.unordered.factors 也可以理解为二值：此时 TRUE 对应 order，FALSE 对应 ignore（Wright，2020）。*变换*：trans_id。*边界*：lower = 1（ignore）；upper = 2（order）。*约束*：无。*交互作用*：未知。

总之，表 3.5 简要综述了 RF 被调优的文献实例。

#tab("3.5", [RF：随机森林调优的文献实例综述。], {
  set text(size: 8.0pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([], [—], [], [], [(Probst 等，2019a)，各种应用，38 个数据集]),
    ([num.trees], [1–2000], [187.85 至 1908.25], [\*], []),
    ([replace], [FALSE], [二进制], [], []),
    ([sample.fraction], [0.1–1], [0.257 至 0.974], [\*], []),
    ([mtry], [0–1], [0.035 至 0.954], [\*], [经变换：$"mtry" times m$]),
    ([respect.unordered.factors], [FALSE 或 TRUE], [二进制], [], []),
    ([min.node.size], [0–1], [0.007 至 0.513], [\*], [经变换：$n_"min.node.size"$]),
    ([], [—], [], [], [(Schratz 等，2019)，空间数据，1 个数据集]),
    ([num.trees], [10–10000], [NA], [], []),
    ([mtry], [1–11], [NA], [], []),
    ([], [—], [], [], [(Wong 等，2019)，医疗数据，1 个数据集]),
    ([num.trees], [10–2000], [1000], [], []),
    ([mtry], [10–200], [50], [], []),
  )
  table(
    columns: (auto, auto, auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.7pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  text(size: 7.8pt)[$*$ 结果依赖于数据集（多个数据集）。]
})

== 3.6　梯度提升（xgboost）

=== 3.6.1　描述

提升（boosting）是一种集成过程。与随机森林（见第 3.5 节）不同，各个模型（这里是决策树）不是同时创建与评估的，而是顺序创建的。其基本思想是让每个后续模型尝试弥补先前模型的不足。

为此，模型被反复创建。模型以加权数据进行训练。开始时这些权重是相同分布的。模型预测或识别得不好的数据在下一步会被赋予更大的权重，从而对下一个模型产生更大的影响。以这种方式生成的所有模型作为线性组合合并成一个整体模型（Freund 和 Schapire，1997；Drucker 和 Cortes，1995）。对这种方法的直观描述是“慢学习”，因为它不试图一步理解整个数据库，而是一步一步地改进理解（James 等，2014）。梯度提升（GB）是这种方法的一个变体，有一个关键区别：不是改变数据的权重，而是顺序地创建追随损失函数梯度的模型。在回归情况下，模型使用所有先前模型之和的残差进行学习。每个单独的模型试图减少集成的不足（这里是残差）（Friedman，2001）。

下面我们考虑 GB 的一个版本即 XGBoost（Chen 和 Guestrin，2016）的超参数。原则上，任何模型都可以通过提升在集成中连接起来。我们把 XGBoost 应用于决策树。作为参考实现，我们参考 R 包 xgboost（Chen 等，2020）。Brownlee（2018）描述了用于调优 XGBoost 的一些经验超参数值。

=== 3.6.2　梯度提升的超参数

*XGBoost 超参数 nrounds*

参数 nrounds 指定提升步数。由于每个提升步都会创建一棵树，nrounds 也控制着整体集成中包含的树的数量。它的实际含义可以这样描述：较大的 nrounds 值意味着更复杂、可能更精确的模型，但也导致更长的运行时间。因此，其实际含义与随机森林中的 num.trees 非常相似。与 num.trees 不同的是，取决于 eta、lambda、alpha 等其他参数，取值非常大时存在过拟合的风险。例如，Friedman（2001）的经验结果表明，在 eta 较低时，即使 nrounds 较高也不会导致过拟合。

*类型*：integer，标量。*默认值*：0。*敏感性/稳健性*：与随机森林参数 num.trees 类似，nrounds 也具有较高的敏感性，特别是在取值较低时（Friedman，2001）。*启发式规则*：无法从文献中推导出启发式规则。通常把数百到数千棵树的值设为上限（Brownlee，2018）。*范围*：$in [1, infinity[$。只有整数值有效。*变换*：trans_2pow_round。*边界*：lower = 0；upper = 11。*约束*：无。*交互作用*：超参数 eta、nrounds 与 subsample 之间存在联系。

*XGBoost 超参数 eta*

参数 eta 是学习率，也称为“收缩”（shrinkage）参数。它控制每个提升步中权重的降低（Chen 和 Guestrin，2016；Friedman，2002）。其实际含义如下：降低权重有助于减少单棵树对集成的影响，这也可以避免过拟合（Chen 和 Guestrin，2016）。

*类型*：double，标量。*默认值*：$log_2(0.3)$。*敏感性*：经验结果表明，当 eta 较大时 XGBoost 对 eta 更敏感（Friedman，2001）。一般而言，较小的值更好。在一项实证研究中，Probst 等人（2018）把 eta 描述为可调性相对较高的参数。*启发式规则*：由于依赖于其他参数与数据情形，很难形成启发式规则，但 Hastie 等人（2017）建议

#block(width: 88%, inset: (left: 10pt), above: 4pt, below: 6pt, stroke: (left: 1pt + luma(170)), {
  set par(first-line-indent: 0pt, leading: 0.74em)
  set text(size: 9.2pt, fill: luma(45))
  [……最佳策略似乎是把 eta 设得很小（eta < 0.1），然后通过早停来选择 nrounds。]
})

由于 nrounds 很大，这可能导致相应更长的运行时间。Brownlee（2018）提到一个启发式规则，描述了依赖于 nrounds 的搜索范围。*范围*：$"eta" in [0, 1]$。使用对数尺度似乎是合理的，例如 $2^(-10), ..., 2^0$，如 Probst 等人（2018）或 Sigrist（2020）的研究中所用，因为接近零的值往往表现良好。*变换*：trans_2pow。*边界*：lower = -10；upper = 0。*约束*：无。*交互作用*：eta 与 nrounds 之间存在联系：如果两个参数之一增大，为保持误差不变，另一个应减小（Friedman，2001；Probst 等，2019a）。Hastie 等人（2017）也证明了这一点：

#block(width: 88%, inset: (left: 10pt), above: 4pt, below: 6pt, stroke: (left: 1pt + luma(170)), {
  set par(first-line-indent: 0pt, leading: 0.74em)
  set text(size: 9.2pt, fill: luma(45))
  [在相同的训练风险下，较小的 eta 值导致较大的 nrounds 值，因此二者之间存在权衡。]
})

此外，Hastie 等人（2017）还指出了与 subsample 参数的相关性：在一项实证研究中，`subsample = 1` 且 `eta = 1` 的结果明显差于 `subsample = 0.5` 且 `eta = 0.1`。若 `subsample = 0.5` 且 `eta = 1`，结果甚至比 `eta = 1` 且 `subsample = 1` 更差。不过，在最佳情况下（`subsample = 0.5` 且 `eta = 0.1`），需要更大的 nrounds 值才能获得最优结果。

*XGBoost 超参数 lambda*

参数 lambda 用于模型的正则化，它影响模型的复杂度（Chen 和 Guestrin，2016；Chen 等，2020）（类似于 EN 中的同名参数）。其实际意义可以这样描述：作为正则化参数，lambda 有助于防止过拟合（Chen 和 Guestrin，2016）。取值越大，预期模型越平滑或越简单。

*类型*：double，标量。*默认值*：0。*敏感性*：未知。*启发式规则*：未知。*范围*：$lambda in [0, infinity[$。使用对数尺度似乎有用，例如 $2^(-10), ..., 2^(10)$，如 Probst 等人（2019a）的研究中所用，以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = -10；upper = 10。*约束*：无。*交互作用*：由于 lambda 与 alpha 都控制模型的正则化，很可能存在交互作用。

*XGBoost 超参数 alpha*

R 包 xgboost 的作者 Chen 与 Guestrin（2016）没有提到该参数。参考实现的文档也没有给出关于 alpha 的详细信息。根据其作为权重 l1 正则化参数的描述（Chen 等，2020），可以假定其用法与弹性网中的同名参数高度相似。其实际意义可以这样描述：与 lambda 类似，alpha 也起正则化参数的作用。

*类型*：double，标量。*默认值*：-10。*敏感性*：未知。*启发式规则*：未知。*范围*：$alpha in [0, infinity[$。使用对数尺度似乎有用，例如 $2^(-10), ..., 2^(10)$，如 Probst 等人（2019a）的研究中所用，以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = -10；upper = 10。*约束*：无。*交互作用*：（与 lambda 的交互作用很可能存在。）

*XGBoost 超参数 subsample*

在每个提升步中，要创建的新树通常只在整个数据集的一个子集上训练，这与随机森林类似（Friedman，2002）。参数 subsample 指定每次迭代中随机选择的数据比例。其实际意义可以这样描述：较小的 subsample 值的一个明显效果是减少单棵树训练的运行时间，该时间与 subsample 成正比（Hastie 等，2017）。

*类型*：double，标量。*默认值*：1。*敏感性*：Friedman（2002）的研究表明，对于 subsample 的很小或很大的值具有高敏感性。然而，在 subsample 约为 0.3 至 0.6 的相当大范围内，模型质量几乎观察不到差异。*确定启发式规则*：Hastie 等人（2017）建议把 `subsample = 0.5` 作为良好的起始值，但指出当 nrounds 增加时该值可以减小。当树很多（nrounds 很大）时，每棵单独的树只看到数据的一小部分就足够了，因为未见数据更可能被其他树考虑。*范围*：$"subsample" in (0, 1]$。基于 Friedman（2002）、Hastie 等人（2017）的经验结果，不建议使用对数尺度。*变换*：trans_id。*边界*：lower = 0.1；upper = 1。*约束*：无。*交互作用*：eta、nrounds 与 subsample 之间存在联系。

*XGBoost 超参数 colsample_bytree*

参数 colsample_bytree 与随机森林中的 mtry 参数有相似之处。这里同样为树的分裂随机选择一定数量的特征。不过在 XGBoost 中，这种选择对每棵创建的树只进行一次，而不是对每次分裂进行（xgboost 开发者，2020）。这里 colsample_bytree 是一个相对因子，所选特征数因此为 $"colsample_bytree" times n$。其实际含义与 mtry 相似：colsample_bytree 使集成中的树具有更大的多样性。运行时间也会减少，因为每次需要检查的分裂数更少（当 `colsample_bytree < 1` 时）。

*类型*：double，标量。*默认值*：1。*敏感性*：Probst 等人（2019a）的实证研究表明，当 colsample_bytree 值接近 1 时，模型对其变化特别敏感；不过，在更合适的值附近，这种敏感性会降低。*启发式规则*：未知。*范围*：$"colsample_bytree" in (0, 1]$。Brownlee（2018）提到诸如 `colsample_bytree = 0.4, 0.6, 0.8, 1` 的搜索范围，但多数情况下使用 0.1、0.2、……、1。*变换*：trans_id。*边界*：lower = $1 / "nFeatures"$；upper = 1。*约束*：无。*交互作用*：未知。

*XGBoost 超参数 gamma*

这一单棵决策树参数与参数 cp 非常相似：与 cp 一样，gamma 通过假定每次分裂有最小改进来控制树的分裂数。根据文档（Chen 等，2020）：

#block(width: 90%, inset: (left: 10pt), above: 4pt, below: 6pt, stroke: (left: 1pt + luma(170)), {
  set par(first-line-indent: 0pt, leading: 0.74em)
  set text(size: 9.2pt, fill: luma(45))
  [在树的叶节点上进行进一步划分所需的最小损失减少量。该值越大，算法就越保守。]
})

cp 与 gamma 的主要区别在于 cp 定义为相对因子，而 gamma 定义为绝对值，这也意味着二者的范围不同。

*默认值*：-10。*范围*：$gamma in [0, infinity[$。使用对数尺度似乎合理，例如 $2^(-10), ..., 2^(10)$，如 Thomas 等人（2018）的研究所用，以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = -10；upper = 10。

*XGBoost 超参数 maxdepth*

这一单棵决策树参数已经以 maxdepth 的名称出现过。

*默认值*：6。*敏感性/启发式规则*：Hastie 等人（2017）指出：

#block(width: 90%, inset: (left: 10pt), above: 4pt, below: 6pt, stroke: (left: 1pt + luma(170)), {
  set par(first-line-indent: 0pt, leading: 0.74em)
  set text(size: 9.2pt, fill: luma(45))
  [尽管在许多应用中 $J = 2$ 不够用，但不太可能需要 $J > 10$。迄今的经验表明，在提升的背景下 $4 <= J <= 8$ 效果良好，并且在该范围内结果对具体选择相当不敏感。$"J"$#footnote[J 是树中节点的数量，它深受 maxdepth 的影响。]]
})

*变换*：trans_id。*边界*：lower = 1；upper = 15。

*XGBoost 超参数 min_child_weight*

与 gamma 和 maxdepth 一样，min_child_weight 限制每棵树的分裂数。对于 min_child_weight，这一限制是使用损失函数的 Hessian 矩阵（对每个新终端节点中的所有观测求和）确定的（Chen 等，2020；Sigrist，2020）。在 Sigrist（2020）的实验中，该参数被证明相对难以调优：结果表明，用 min_child_weight 调优得到的结果比用类似参数（限制每个叶的样本数）调优更差（Sigrist，2020）。

*类型*：double，标量。*默认值*：0。*敏感性*：未知。*启发式规则*：未知。*范围*：$"min_child_weight" in [0, infinity[$。使用对数尺度似乎合理，例如 $2^(-10), ..., 2^(10)$，如 Probst 等人（2019a）的研究所用，以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = 0；upper = 7。*约束*：无。*交互作用*：很可能与 gamma、maxdepth 等参数存在交互作用，因为这三个参数都影响集成中单棵树的复杂度。

表 3.6 给出了文献中 XGBoost 的参数设置示例。

#tab("3.6", [综述：XGBoost 调优的文献实例。], {
  set text(size: 7.9pt)
  set par(first-line-indent: 0pt, leading: 0.61em, spacing: 0pt)
  let rows = (
    ([], [—], [(Probst 等，2019a)，若干应用，38 个数据集]),
    ([nrounds], [1–5000], [920.7 至 4847.15], [\*], []),
    ([eta], [$2^(-10)$–$2^0$], [0.002 至 0.445], [\*], []),
    ([subsample], [0.1–1], [0.545 至 0.964], [\*], []),
    ([maxdepth], [1–15], [2.6 至 14], [\*], []),
    ([min_child_weight], [20–27], [1.061 至 7.502], [\*], []),
    ([colsample_bytree], [0–1], [0.334 至 0.922], [\*], []),
    ([lambda], [$2^(-10)$–$2^(10)$], [0.004 至 29.755], [\*], []),
    ([alpha], [$2^(-10)$–$2^(10)$], [0.002 至 6.105], [\*], []),
    ([], [—], [(Thomas 等，2018)，若干应用，16 个数据集]),
    ([eta], [0.01–0.2], [], [], []),
    ([gamma], [$2^(-7)$–$2^6$], [], [], []),
    ([subsample], [0.5–1], [], [], []),
    ([maxdepth], [3–20], [], [], []),
    ([colsample_bytree], [0.5–1], [], [], []),
    ([lambda], [$2^(-10)$–$2^(10)$], [], [], []),
    ([alpha], [$2^(-10)$–$2^(10)$], [], [], []),
    ([], [—], [(Wang，2019)，风险分类，1 个数据集]),
    ([eta], [0.005–0.2], [], [], []),
    ([subsample], [0.8–1], [], [], []),
    ([maxdepth], [5–30], [], [], []),
    ([min_child_weight], [0–10], [], [], []),
    ([colsample_bytree], [0.8–1], [], [], []),
    ([gamma], [0–0.02], [], [], [(Zhou 等，2020)，隧道施工，1 个数据集]),
    ([nrounds], [1–150], [103], [], []),
    ([eta], [0.00001–1], [0.152], [], []),
    ([maxdepth], [1–15], [15], [], []),
    ([lambda], [1–15], [13], [], []),
    ([alpha], [1–15], [1], [], [本研究，见第 9.1 节，CID]),
    ([nrounds], [0–32], [256], [], []),
    ([eta], [$2^(-10)$–$2^0$], [0.125], [], []),
  )
  table(
    columns: (auto, auto, auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.65pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  text(size: 7.8pt)[$*$ 表示结果依赖于数据（多个数据集）。]
})

== 3.7　支持向量机

=== 3.7.1　描述

SVM 是一种基于核的方法。

#defn("3.1", "核", [核是一个实值、对称的函数 $k(x, x')$（通常是正定的），它往往表达两个观测 $x$、$x'$ 之间的某种相似性。])

核的有用性可以用核技巧（Kernel-Trick）来解释。核技巧描述了核把数据转换到更高维特征空间的能力，从而即使在原始特征空间中数据非线性可分的情况下，也能用线性决策边界（超平面）进行分类（Schölkopf 和 Smola，2001）。

作为参考实现，我们使用 R 包 e1071#footnote[https://cran.r-project.org/package=e1071。]（Meyer 等，2020），它基于 libsvm（Chang 和 Lin，2011）。

=== 3.7.2　SVM 的超参数

*SVM 超参数 kernel*

参数 kernel 对 SVM 模型至关重要。它描述函数 $k(x, x')$ 的选择。在实践中，$k(x, x')$ 常常可以理解为相似性的度量，即核函数描述两个观测根据其特征值有多相似。

*类型*：character，标量。*默认值*：1（radial）。*敏感性*：Probst 等人（2019a）的实证研究表明，“在 svm 中，通过调优 kernel、gamma 或 degree 可以获得最大的性能提升，而 cost 参数似乎不太可调”。这并不必然意味着不应调优 cost，因为 Probst 等人（2019a）所研究的可调性总是考虑一个参考值（例如默认值）。*启发式规则*：非正式地，人们常建议使用 `kernel = radial basis`。这也与文献中的结果和观察相当吻合（Probst 等，2019a；Guenther 和 Schonlau，2016）。当观测数和/或特征数非常大时，Hsu 等人（2016）建议使用 `kernel = linear`。这些并非绝对可靠的规则，取决于数据集，其他核可能表现更好。这凸显了使用超参数调优来选择核的必要性。*范围*：

- linear：$k(x, x') = x^T x'$；
- polynomial：$k(x, x') = ("gamma" x^T x' + "coef0")^"degree"$；
- radial basis：$k(x, x') = exp(-"gamma" ||x - x'||^2)$；
- sigmoid：$k(x, x') = tanh("gamma" x^T x' + "coef0")$。

*变换*：trans_id。*边界*：lower = 1（radial）；upper = 2（sigmoid）。*约束*：无。*交互作用*：核函数本身带有参数（degree、gamma 和 coef0），其取值只有在选择了相应函数时才有意义。

*SVM 超参数 degree*

若选择了多项式核，参数 degree 会影响核函数：

- polynomial：$k(x, x') = ("gamma" x^T x' + "coef0")^"degree"$。

degree 的整数值决定多项式的次数。非整数值也是可能的，尽管不会导致经典意义上的多项式。若 degree 值接近 1，则多项式核近似于线性核；否则，核相应地变为非线性。

*类型*：double，标量。*默认值*：未实现，因为该参数不被调优。*敏感性*：Probst 等人（2019a）的实证研究表明，“在 svm 中，通过调优 kernel、gamma 或 degree 可以获得最大的性能提升，而 cost 参数似乎不太可调”。*启发式规则*：未知。*范围*：$"degree" in (0, infinity)$。*变换*：未实现，因为该参数不被调优。*边界*：未实现，因为该参数不被调优。*约束*：无。*交互作用*：该参数仅当 `kernel = polynomial` 时才有影响。

*SVM 超参数 gamma*

参数 gamma 影响三个核函数：

- polynomial：$k(x, x') = ("gamma" x^T x' + "coef0")^"degree"$；
- radial basis：$k(x, x') = exp(-"gamma" ||x - x'||^2)$；
- sigmoid：$k(x, x') = tanh("gamma" x^T x' + "coef0")$。

对于 polynomial 与 sigmoid，gamma 充当两个特征向量内积的乘子；对于 radial basis，gamma 充当两个特征向量距离的乘子。

在实践中，gamma 缩放单个数据样本在影响模型方面所能达到的范围。gamma 值较小时，单个观测可能潜在地在更大邻域内影响预测，因为随着 $x$ 与 $x'$ 之间距离的增加，它们的相似性下降得更慢（特别是当 `kernel = radial basis` 时）。

*类型*：double，标量。*默认值*：$log(1 / "nFeatures", 2)$。*敏感性*：van Rijn 与 Hutter（2018）的实证研究表明 gamma 相当敏感。*启发式规则*：参考实现使用一个简单的启发式规则来确定 gamma：$"gamma" = 1/n$（Meyer 等，2020）。另一个实现（kernlab#footnote[https://cran.r-project.org/package=kernlab。] 中的 sigest 函数）首先对所有输入数据缩放，使每个特征具有零均值和单位方差；然后利用缩放后数据样本之间距离的 10% 和 90% 分位数确定 gamma 的良好区间。默认情况下，使用从输入数据中随机选取的 50% 样本。*范围*：$gamma in [0, infinity)$。使用对数尺度似乎是合理的（例如 $2^(-10), ..., 2^(10)$，如 Probst 等，2019a 所用），以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = -10；upper = 10。*约束*：无。*交互作用*：当 `kernel = linear` 时该参数无效。此外，经验结果表明它与 cost 存在明显的交互作用（van Rijn 和 Hutter，2018）。

*SVM 超参数 coef0*

参数 coef0 影响两个核函数：

- polynomial：$k(x, x') = ("gamma" x^T x' + "coef0")^"degree"$；
- sigmoid：$k(x, x') = tanh("gamma" x^T x' + "coef0")$。

在这两种情况下，coef0 都加到两个特征向量的内积上。

*类型*：double，标量。*默认值*：0。*敏感性*：Zhou 等人（2011）的经验结果表明，在多项式核的情况下 coef0 有很强的影响（但仅当 `degree = 2` 时）。*启发式规则*：Guenther 与 Schonlau（2016）建议把该参数保持为 `coef0 = 0`。*范围*：$"coef0" in RR$。*变换*：trans_id。*边界*：lower = -1；upper = 1。*约束*：无。*交互作用*：该参数仅在 `kernel = polynomial` 或 `kernel = sigmoid` 时起作用。

*SVM 超参数 cost*

参数 cost（常写作 $C$）是一个常数，对模型的约束违反进行加权。$C$ 是典型的正则化参数，它控制模型的复杂度（Cherkassky 和 Ma，2004），并有助于避免过拟合或处理含噪声的数据。#footnote[这里的复杂度不是指模型系数个数（如线性模型）或分裂次数（决策树），而是指生成更活跃/更粗糙函数的潜力。在此背景下，$C$ 影响模型中支持向量的数量。高模型复杂度（许多支持向量）可能产生有许多峰的函数，从而导致过拟合。]

*类型*：double，标量。*默认值*：0。*敏感性*：van Rijn 与 Hutter（2018）的经验结果表明 cost 对模型有很强的影响，而 Probst 等人（2019a）的研究只发现较小的可调性。这种分歧或许可以这样解释：cost 在极端情况下可能有巨大影响，但在默认值附近就能找到良好的参数值。*启发式规则*：Cherkassky 与 Ma（2004）建议：

#ceq[$ "cost" = max(|overline(y) + 3 sigma_y|, |overline(y) - 3 sigma_y|). $]

这里，$overline(y)$ 是训练数据中观测到的 $y$ 值的均值，$sigma_y$ 是标准差。

他们为这一启发式规则给出的理由是，cost 与预测的 $y$ 之间存在联系：作为约束，cost 限制 SVM 模型（回归）的输出值，因此应设在与观测 $y$ 相近的数量级上（Cherkassky 和 Ma，2004）。*范围*：$"cost" in [0, infinity)$。使用对数尺度似乎是合理的（例如 $2^(-10), ..., 2^(10)$，如 Probst 等，2019a 所用），以覆盖非常小和非常大的广泛取值。*变换*：trans_2pow。*边界*：lower = -10；upper = 10。*约束*：无。*交互作用*：经验结果表明它与 gamma 存在明显的交互作用（van Rijn 和 Hutter，2018）。

*SVM 超参数 epsilon*

参数 epsilon 定义预测值周围的走廊或“带状”区域。该带状区域内的残差被模型容忍，即不受惩罚（Schölkopf 和 Smola，2001）。该参数仅用于 SVM 回归，不用于分类。在第 12.1 节的实验中，仅当 SVM 用于回归时才考虑 epsilon。

与 cost 类似，epsilon 是正则化参数。取值越大，epsilon 允许的误差/残差越大。这减少了支持向量的数量（顺便也减少了运行时间），模型变得更平滑（参见 Schölkopf 和 Smola，2001，图 9.4）。这有助于处理噪声数据并避免过拟合，但模型质量可能下降。

*类型*：double，标量。*默认值*：-1。*敏感性*：如上所述，epsilon 对模型有显著影响。*启发式规则*：对于 SVM 回归，Cherkassky 与 Ma（2004）基于简化假设与经验结果建议：

#ceq[$ epsilon = (3 sigma sqrt(ln(n))) / n. $]

这里，$sigma^2$ 是噪声方差，必须从数据中估计，例如见 Cherkassky 与 Ma（2004）中的式（22）、（23）与（24）。噪声方差是观测 $y$ 中无法由理想模型解释的剩余方差。这一理想模型必须用最近邻模型来近似（Cherkassky 和 Ma，2004），从而带来额外的计算开销。*范围*：$epsilon in (0, infinity)$。*变换*：trans_10pow。*边界*：lower = -8；upper = 0。

*约束*：无。*交互作用*：未知。

总之，表 3.7 简要综述了 SVM 被调优的文献实例。

#tab("3.7", [SVM 调优的文献实例综述。], {
  set text(size: 8.0pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([], [—], [(Probst 等，2019a)，各种应用，38 个数据集]),
    ([kernel], [radial basis], [], [], []),
    ([cost], [$2^(-10)$–$2^(10)$], [0.002 至 963.81], [\*], []),
    ([gamma], [$2^(-10)$–$2^(10)$], [0.003 至 276.02], [\*], []),
    ([degree], [2–5], [2 至 4], [\*], [(Mantovani 等，2015)，各种应用，70 个数据集]),
    ([cost], [$2^(-2)$–$2^(15)$], [], [], []),
    ([gamma], [$2^(-15)$–$2^3$], [], [], []),
    ([], [—], [(van Rijn 和 Hutter，2018)，各种应用，100 个数据集]),
    ([cost], [$2^(-5)$–$2^(15)$], [], [], []),
    ([gamma], [$2^(-15)$–$2^3$], [], [], []),
    ([coef0], [$-1$–1], [], [仅 sigmoid], []),
    ([tolerance], [$10^(-5)$–$10^(-1)$], [], [], []),
    ([], [—], [(Sudheer 等，2013)，流量预测（水文学），1 个数据集]),
    ([cost], [$10^(-5)$–$10^5$], [1.12 至 1.93], [\*], []),
    ([epsilon], [0–10], [0.023 至 0.983], [\*], []),
    ([gamma], [0–10], [0.59 至 0.87], [\*], []),
  )
  table(
    columns: (auto, auto, auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.7pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*结果*], [*备注*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(_r5).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
  text(size: 7.8pt)[$*$ 表示结果依赖于数据集（多个数据集）。]
})

== 3.8　深度神经网络

=== 3.8.1　描述

DL 描述的是方法论，而深度神经网络（DNN）是 DL 中使用的模型。DL 模型需要指定一组架构级参数，它们是重要的超参数。DL 中的超参数在超参数调优过程的外层循环中优化。它们不同于 DL 方法的参数，后者在初始循环中优化，例如在神经网络（NN）通过反向传播进行训练的阶段。超参数值在模型执行之前确定——在模型构建与执行期间保持不变，而参数则会被修改。选择参数优化方法是典型的超参数调优（HPT）任务。可用的优化方法（如自适应矩估计算法 ADAM）将在第 3.8.2 节中描述。

关于 DL 模型中超参数的典型问题如下：

1. 应当组合多少层？
2. 何种 dropout 率可以防止过拟合？
3. 每一层应使用多少个滤波器（单元）？

已有若干实证研究与基准测试套件，见第 6.2 节。但迄今为止，还没有全面的理论能够充分解释如何回答这些问题。最近，Roberts 等人（2021）首次尝试建立 DL 理论。

除本节讨论的超参数之外，还有用于定义权重初始化方案或正则化惩罚的附加参数。此外，应当注意 DL 方法中的超参数可以是条件相关的（ML 中也是如此），例如依赖于层数，如下例所示：

#exmp("条件相关的超参数", [Mendoza 等人（2019）除 NN 超参数（例如批量大小、层数、学习率、dropout 输出率和优化器）外，还考虑了以求解器类型为条件的超参数（例如 $beta_1$ 与 $beta_2$）、以学习率策略为条件的超参数，以及逐层超参数（例如激活函数、单元数）。出于实际原因，Mendoza 等人（2019）把层数限制在 1 到 6 的范围内：首先，他们想让单个配置的训练时间保持较低；其次，每一层都会向配置空间增加八个逐层超参数，允许更多层会使配置过程进一步复杂化。])

=== 3.8.2　深度神经网络的超参数

*DL 超参数 layers*

参数 layers 确定 NN 的层数。只有隐藏层的数量会受影响，因为输入层与输出层是每个 NN 的基本要素。较大的值意味着更复杂的模型，相应地也有更多的模型系数、更高的运行时间，但也可能有更高的模型质量。如果没有实施正则化措施或使用早停等方法，过拟合风险也会增加（Prechelt，2012）。

*类型*：integer。*默认值*：1。*敏感性*：layers 的影响可能非常极端。通过改变该值，可以生成极其简单（没有隐藏层，或只有一个含极少神经元的隐藏层）或极其复杂（数千层与数千神经元）的模型。此外，Li 等人（2018）的研究表明，网络深度对权重优化有很强的影响。随着网络深度增加并包含更多局部最优，权重与模型质量之间的函数关系变得越来越非线性，因此权重优化问题的难度增加。同时，当每层使用更多神经元时，这种难度会降低（Li 等，2018）。另外，“跳跃连接”（跨层的网络连接）也有助于降低难度。*启发式规则*：我们不知道任何定量的启发式规则。Bengio（2012）建议在考虑计算资源影响的情况下把层数选得尽可能大；只要采用适当的正则化程序，更大的网络会表现出更好的模型性能（Bengio，2012）。*范围*：$"layers"_i in [1, infinity)$，其中 $i = {1, 2, ..., infinity}$。只有整数值有效。*变换*：identity。*边界*：lower = 1；upper = 4。*约束*：无。*交互作用*：预期 units、dropout 与 layers 之间存在交互作用。这些参数共同决定网络中的节点总数。Srivastava 等人（2014）的例子也表明了这一点。

*DL 超参数 units*

参数 units 确定相应网络层的大小（该层中的神经元数）。只有隐藏层会受影响，因为输入层与输出层的维数已预先确定，即输入层的单元数取决于数据的维数，输出层的单元数取决于任务（例如二分类、多分类或回归）。与 layers 类似，较大的值意味着更复杂的模型，相应地也有更多的模型系数、更高的运行时间，但也可能有更高的模型质量。若不采取正则化措施或使用早停等方法，过拟合风险也会增加（Prechelt，2012）。

*类型*：integer，向量。*默认值*：5。*敏感性*：units 的影响可能非常极端。通过改变该向量，可以生成极其简单或极其复杂的模型。此外，Li 等人（2018）的研究表明网络深度对权重优化有很强的影响；权重与模型质量之间的函数关系随着网络深度增加而越来越非线性，并包含更多局部最优，从而使权重优化问题更难。同时，当每层使用更多神经元时，这种难度会降低（Li 等，2018）。跳跃连接也有助于降低难度。*启发式规则*：我们不知道任何定量的启发式规则。只要采用适当的正则化程序，更大的网络会表现出更好的模型性能（Bengio，2012）。此外，根据经验结果（Bengio，2012），建议选择第一个隐藏层，使其神经元数多于输入层（即 units 的第一个元素应大于 $n$）。*范围*：$"units"_i in [1, infinity)$，$i = {1, 2, ..., infinity}$。只有整数值有效。*变换*：trans2_pow。*边界*：lower = 0；upper = 5。*约束*：无。*交互作用*：预期 layers、dropout 与 units 之间存在交互作用。这些参数共同决定网络中的节点总数，Srivastava 等人（2014）的例子也表明了这一点。

*DL 超参数 activation*

参数 activation 指定网络节点（神经元）的激活函数。在 tensorflow 中，该参数通常针对每一层指定。该函数决定每个节点的输入值如何转换为输出值。

激活函数的选择可能对模型性能产生强烈影响。除其他方面外，激活函数还影响网络的一个基本性质：近似非线性函数的能力。只有非线性激活函数才能实现这一点（Goldberg，2016）。

*类型*：character/函数，向量。标准激活函数可通过名称选择，否则可在 tensorflow 或 keras 中实现自定义函数。*默认值*：relu（该参数不被调优）。*敏感性*：未知。*启发式规则*：未知。一个流行的选择是 `activation = relu`（Bengio，2012），不过 `activation = tanh` 也显示出成功（LeCun 等，2012）。激活函数的选择通常基于经验数据或针对特定问题的实证研究来得到经验性论证（Goldberg，2016）。这凸显了调优该参数的必要性。*范围*：$"activation" in {"tanh", "sigmoid", "relu", "linear", "swish", ...}$。*变换*：未实现，因为该参数不被调优。*边界*：未实现，因为该参数不被调优。*约束*：作为软约束，激活函数的选择可能影响 tensorflow 中能否使用 GPU 加速，即某些激活函数在需要 GPU 支持时无法使用。*交互作用*：未知。

*DL 超参数 dropout*

Dropout 是 DNN 常用的一种正则化技术：在训练期间，该层输出特征的某个百分比会被随机置零（“丢弃”），即 dropout 指的是随机移除网络中的节点（单元）（Chollet 和 Allaire，2018；Srivastava 等，2014）。参数 dropout（通常也记为 $p$（Srivastava 等，2014））是任一节点被移除的概率。随机移除节点有助于避免过拟合，因此 dropout 起到正则化的作用（Srivastava 等，2014）。在 tensorflow 中，该参数通常针对每一层指定。

*类型*：double，向量。*默认值*：0。*敏感性*：NN 模型的质量可能对 dropout 非常敏感。Srivastava 等人（2014）在一个例子中表明，在隐藏节点数恒定（网络结构不变）的情况下，当 dropout 值在 0.4 与 0.6 之间时，模型在测试数据上的误差大致不变；但对于更大或更小的 dropout 值，模型误差会增加。*启发式规则*：未知。*范围*：$"dropout" in (0, 1]$。*变换*：identity。*边界*：lower = 0；upper = 0.4。*约束*：无。*交互作用*：预期 dropout 与 units、layers 之间存在交互作用。这些参数共同决定网络中的节点总数，Srivastava 等人（2014）的例子也说明了这一点。

*DL 超参数 learning_rate*

学习率（learning_rate）是 NN 中所用权重优化算法的参数。它可以理解为 NN 训练过程中每次迭代里梯度的乘子。其结果用于确定网络权重的新值（Bengio，2012）。

学习率对模型至关重要。当确定权重的梯度时，学习率决定沿梯度方向迈出多大的一步。非常大的值一方面可能使进展更快，另一方面可能导致不稳定，从而妨碍训练的收敛。

*类型*：double，标量/向量。通常是标量，但也可以向大多数 tensorflow 优化器提供不同值的调度。*默认值*：1e-3。*敏感性*：学习率对模型有显著影响。根据 Bengio（2012），该参数往往是在调优神经网络时始终应考虑的最重要参数。*启发式规则*：LeCun 等人（2012）建议对每个权重分别估计学习率，与节点输入数的平方根成比例。另一方面，Bengio（2012）指出：“最优学习率通常接近（相差不超过 2 倍）不导致训练准则发散的、最大的学习率。”基于这一观察的启发式规则需要多次重启网络训练过程（例如，从较大的学习率开始，逐步除以三，直到模型训练开始收敛（Bengio，2012））。*范围*：$"learning_rate" in (0, infinity)$。*变换*：identity。*边界*：lower = 1e-6；upper = 1e-2。*约束*：无。*交互作用*：预期 batch_size、epochs 与 learning_rate 之间存在交互作用：较小的学习率或批量大小可能需要更多的 epochs 才能使模型收敛。

*DL 超参数 epochs*

参数 epochs 确定在模型训练期间执行的迭代（这里指 epoch）次数。一个 epoch 描述基于计算出的局部梯度对网络权重的一次更新。通常，在一个 epoch 内，会考虑整个训练数据集来确定梯度（Bengio，2012）。每个 epoch 又可以（取决于 batch_size）细分为若干单步。

在实践中，epochs 往往不是经典的调优参数，因为它主要影响调优过程的运行时间。较大的值一般对模型质量更好，但对所需运行时间不利。不过，如果没有采取对策，更大的运行时间也可能增加过拟合风险。

*类型*：integer，标量。*默认值*：4。*敏感性*：当 epochs 较小时，NN 对 epochs 的变化敏感；随着 epochs 增加（即随着模型日益收敛），对变化越来越不敏感。*启发式规则*：未知。*范围*：$"epochs" in [1, infinity]$。只有整数值有效。*变换*：trans_2pow。*边界*：lower = 3；upper = 7。*约束*：无。*交互作用*：见 batch_size 与 learning_rate。

*DL 超参数 optimizer*

优化算法，例如均方根传播（Root Mean Square Propagation，RMSProp）（在 Keras 中实现为 optimizer_rmsprop）或 ADAM（optimizer_adam）。Choi 等人（2019）考虑了带动量的 RMSProp（Tieleman 和 Hinton，2012）、ADAM（Kingma 和 Ba，2015）以及 ADAM（Dozat，2016），并提出以下关系成立：

#ceq[$ "SGD" subset.eq "Momentum" subset.eq "RMSProp", quad "SGD" subset.eq "Momentum" subset.eq "Adam", $]
#ceq[$ "SGD" subset.eq "Nesterov" subset.eq "NAdam". $]

ADAM 可以近似模拟 MOMENTUM：如果实现了考虑 ADAM 偏差校正的学习率调度，MOMENTUM 可以用 ADAM 来近似。Choi 等人（2019）证明了这些包含关系在实践中是有意义的。在 HPT 与超参数优化（HPO）的背景下，包含关系可以显著降低实验设计的复杂度。这些包含关系为选择基本集合提供了依据，例如 RMSProp、ADAM 和 Nesterov 加速自适应矩估计（NADAM）。

*类型*：factor。*默认值*：5。*敏感性*：未知。*启发式规则*：我们不知道启发式规则。*范围*：$"optimizer" in {"SGD", "RMSPROP", "ADAGRAD", "ADADELTA", "ADAM", "ADAMAX", "NADAM"}$。*变换*：identity。*边界*：lower = 1；upper = 7。*约束*：无。*交互作用*：必然存在交互作用。

*DL 超参数 loss*

该参数确定训练网络（优化权重）时最小化的损失函数。损失函数可能对模型质量产生显著影响（Janocha 和 Czarnecki，2017）。不过，它不是典型的调优参数，部分原因是调优过程本身需要一个一致的损失函数来识别更好的超参数配置。因此，loss 参数通常由用户在调优过程之前单独选择。

*类型*：character，标量。*默认值*：取决于问题，该参数不被调优。*敏感性*：未知。*启发式规则*：未知。*范围*：tensorflow 中提供了若干标准损失函数（例如均方误差 MSE），用户也可以提供自定义损失函数。*变换*：未实现，因为该参数不被调优。*边界*：未实现，因为该参数不被调优。*约束*：某些损失函数特定于某些任务（即分类：交叉熵；回归：MSE）。*交互作用*：未知。

*DL 超参数 batch_size*

在确定网络权重的梯度时，既可以使用整个数据集，也可以只使用一个子集（这里称为批量）。该子集的大小由 batch_size 指定。

参数 batch_size 主要影响训练的运行时间（Bengio，2012）。不过，batch_size 也影响模型质量。较小的批量大小可能给权重更新引入很强的随机因素，这既可能妨碍也可能有益于学习过程。Shallue 等人（2019）与 Zhang 等人（2019）通过实验表明，增大批量大小可能增大不同优化器之间训练时间的差距。

*类型*：integer，标量。*默认值*：32。*敏感性*：未知。*启发式规则*：我们不知道启发式规则，32 被建议作为良好的默认值（Bengio，2012）。不过，根据本专家评估作者们的经验，这在很大程度上取决于数据情形、计算机架构以及模型的进一步配置。还应考虑把 batch_size 设为 $n$ 的函数。*范围*：$"batch_size" in (1, n]$。只有整数值有效。常见的 batch_size 值在 10 到几百之间（Bengio，2012），但几千也是可能的（Mendoza 等，2016）。*变换*：未实现，因为该参数不被调优。*边界*：未实现，因为该参数不被调优。*约束*：无。*交互作用*：batch_size 与 epochs 之间必然存在交互作用，因为二者共同决定训练过程的步数。此外，预期 batch_size、epochs 与 learning_rate 之间也存在交互作用。Bengio（2012）也提到了 batch_size 与 learning_rate 之间的交互作用。

== 3.9　小结与讨论

基于我们的文献综述，我们建议对文中介绍的 ML 模型超参数进行调优。在本研究所描述的实验中，我们还研究了五个附加参数：

- dropoutfact 是 dropout 的乘子，它减少或增加网络中每个后续层的 dropout；
- unitsfact 对 units 起相同作用；以及
- beta_1、beta_2 和 epsilon 是影响优化器的参数。

所有所研究参数的合理边界汇总于表 3.8。

#tab("3.8", [实验中超参数概览。对于数据类型，我们采用 R 中使用的记法。对于分类参数，我们列出类别而非边界。表中的“默认”指 mlr 中的 ML 默认值与 SPOTMisc 中的 DL 默认值。], {
  set text(size: 6.6pt)
  set par(first-line-indent: 0pt, leading: 0.55em, spacing: 0pt)
  let rows = (
    ([KNN], [k], [Integer], [7], [1], [30], [1], [30], [—]),
    ([], [p], [Numeric], [2], [0.1], [100], [$-1$], [2], [$10^p$]),
    ([EN], [alpha], [Numeric], [1], [0], [1], [0], [1], [—]),
    ([], [thresh], [Numeric], [$10^(-7)$], [$10^(-8)$], [$10^(-1)$], [$-8$], [$-1$], [$10^"thresh"$]),
    ([DT], [minsplit], [Integer], [20], [1], [300], [1], [300], [—]),
    ([], [minbucket], [Integer], [20/3], [1], [150], [0.1], [0.5], [round(max(minsplit × minbucket, 1))]),
    ([], [cp], [Numeric], [$10^(-2)$], [$10^(-10)$], [$10^0$], [$-10$], [0], [$10^"cp"$]),
    ([], [maxdepth], [Integer], [30], [1], [30], [1], [30], [—]),
    ([RF], [num.trees], [Integer], [500], [1], [2048], [0], [11], [round($2^"num.trees"$)]),
    ([], [mtry], [Integer], [$floor(sqrt(n))$], [1], [$n$], [1], [$n$], [—]),
    ([], [sample.fraction], [Numeric], [1], [0.1], [1], [0.1], [1], [—]),
    ([], [replace], [Factor], [TRUE], [TRUE, FALSE], [], [], [], [—]),
    ([], [respect.unordered.factors], [Factor], [ignore], [ignore, order], [], [], [], [—]),
    ([xgBoost], [eta], [Numeric], [0.3], [$2^(-10)$], [$2^0$], [$-10$], [0], [$2^"eta"$]),
    ([], [nrounds], [Integer], [1], [1], [2048], [0], [11], [$2^"nrounds"$]),
    ([], [lambda], [Numeric], [1], [$2^(-10)$], [$2^(10)$], [$-10$], [10], [$2^lambda$]),
    ([], [alpha], [Numeric], [$2^(-10)$], [$2^(-10)$], [$2^(10)$], [$-10$], [10], [$2^alpha$]),
    ([], [subsample], [Numeric], [1], [0.1], [1], [0.1], [1], [—]),
    ([], [colsample_bytree], [Numeric], [1], [$1/n$], [1], [$1/n$], [1], [—]),
    ([], [gamma], [Numeric], [$2^(-10)$], [$2^(-10)$], [$2^(10)$], [$-10$], [10], [$2^gamma$]),
    ([], [maxdepth], [Integer], [6], [1], [15], [1], [15], [—]),
    ([], [min_child_weight], [Numeric], [1], [1], [128], [0], [7], [$2^"min_child_weight"$]),
    ([SVM], [kernel], [Factor], [radial], [radial, sigmoid], [], [], [], [—]),
    ([], [gamma], [Numeric], [$1/n$], [$2^(-10)$], [$2^(10)$], [$-10$], [10], [$2^gamma$]),
    ([], [coef0], [Numeric], [0], [$-1$], [1], [$-1$], [1], [—]),
    ([], [cost], [Numeric], [1], [$2^(-10)$], [$2^(10)$], [$-10$], [10], [$2^"cost"$]),
    ([], [epsilon], [Numeric], [0.1], [$10^(-8)$], [$10^0$], [$-8$], [0], [$10^epsilon$]),
    ([DL], [dropout], [Numeric], [0], [0], [0.4], [0], [0.4], [—]),
    ([], [dropoutfact], [Numeric], [0], [0], [0.5], [0], [0.5], [—]),
    ([], [units], [Integer], [32], [1], [32], [0], [5], [$2^"units"$]),
    ([], [unitsfact], [Numeric], [0.5], [0.25], [1], [0.25], [1], [—]),
    ([], [learning_rate], [Numeric], [1e-3], [1e-6], [1e-2], [1e-6], [1e-2], [—]),
    ([], [epochs], [Integer], [16], [8], [128], [3], [7], [$2^"epochs"$]),
    ([], [beta_1], [Numeric], [0.9], [0.9], [0.99], [0.9], [0.99], [—]),
    ([], [beta_2], [Numeric], [0.999], [0.99], [0.9999], [0.99], [0.9999], [—]),
    ([], [layers], [Integer], [1], [1], [4], [1], [4], [—]),
    ([], [epsilon], [Numeric], [1e-7], [1e-9], [1e-8], [1e-9], [1e-8], [—]),
    ([], [optimizer], [Factor], [5], [1], [7], [1], [7], [—]),
  )
  table(
    columns: (2.4em, 6.0em, 2.7em, 2.9em, 2.7em, 2.9em, 2.2em, 2.2em, 1fr),
    stroke: none,
    column-gutter: 0.3em,
    row-gutter: 0.8pt,
    inset: (x: 1.0pt, y: 1.2pt),
    align: (left + top, left + top, left + top, left + top, left + top, left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*模型*], [*超参数*], [*类型*], [*默认（变换）*], [*下界（变换）*], [*上界（变换）*], [*下界*], [*上界*], [*变换*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d, e, f, g, h, i)) => (a, b, c, d, e, f, g, h, i)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#block(width: 100%, above: 10pt, below: 8pt, {
  set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  set text(size: 8.4pt, fill: luma(60))
  [开放获取　本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权。]
})
