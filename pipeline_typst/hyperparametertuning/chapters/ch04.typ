#import "../style.typ": *

#chapter("第 4 章　超参数调优方法", authors: ("Thomas Bartz-Beielstein", "Martin Zaefferer"))

#abstract[本章对不同的超参数调优方法作广泛概述，详述 HPT 的过程，并讨论流行的 HPT 方法与难点。重点放在代理优化上，因为它是最强大的方法。本章介绍序列参数优化工具箱（Sequential Parameter Optimization Toolbox，SPOT）作为一种典型的代理方法。SPOT 成熟且持续维护、开源、可在综合 R 档案网络（CRAN）上获得，并能捕捉错误。由于 SPOT 开源且文档完善，人始终保留在决策回路之中。对 SPOT 的介绍配有实现与程序代码的详细描述。本章尤其深入剖析作为该方法主力工具的 Kriging（又称高斯过程 GP，又称贝叶斯优化 BO）。因此本章非常注重动手实践。]

== 4.1　超参数调优：方法与目标

以下 HPT 方法较为流行：

- 手动搜索（或试错法（Meignan 等，2015））；
- 简单随机搜索（Random Search，RS），即随机且反复地选择超参数进行评估；
- 网格搜索（Tatsis 和 Parsopoulos，2016）；
- 有向、无模型算法，即不显式使用模型的算法，例如进化策略（Evolution Strategies，ES）（Hansen，2006；Bartz-Beielstein 等，2014）或模式搜索（Lewis 等，2000）；
- Hyperband，即一种多臂老虎机策略，它动态地为一批随机配置分配资源，并使用逐次减半来停止表现不佳的配置（Li 等，2016）；
- 基于代理模型的优化（Surrogate Model Based Optimization，SMBO），例如 SPOT（Bartz-Beielstein 等，2005，2021）。#footnote[缩写 SMBO 起源于工程领域（Booker 等，1999；Mack 等，2007）。它在 ML 社区也很流行，那里它代表序列基于模型的优化。我们将把序列基于模型的优化与代理模型优化这两个术语同义使用。]

手动搜索和网格搜索可能是 HPT 最流行的算法。与 Bartz-Beielstein 等人（2020a）的建议类似，我们提出以下开展 HPT 研究的建议：

*(R-1) 目标*：清楚说明开展 HPT 的理由。改进已有解、为新的未知问题寻找解，或对两种方法进行基准测试，只是目标不同的三个例子。每个目标都需要不同的实验设计。

*(R-2) 问题*：选择合适的问题。决定需要多少个不同的问题或问题实例。在某些情况下，代理（例如计算流体力学 CFD 模拟）可以加速调优（Bartz-Beielstein 等，2018）。

*(R-3) 算法*：选择要纳入 HPT 实验研究的 ML 与 DL 算法组合。考虑基线方法（如 RS）以及使用默认超参数设置的方法。

*(R-4) 性能*：指定性能度量。见第 2.2 节的讨论。

*(R-5) 分析*：描述如何评估结果。决定参数方法还是非参数方法适用。见第 5 章的讨论。

*(R-6) 设计*：建立研究的实验设计，例如要进行多少次运行。强烈建议使用试验设计（Design of Experiments，DOE）与计算机试验设计与分析（Design and Analysis of Computer Experiments，DACE）中的工具。见第 5.6.5 节的讨论。

*(R-7) 呈现*：选择恰当的结果呈现方式。考虑受众：面向管理层的报告可能与期刊论文不同。

*(R-8) 可复现性*：考虑如何保证科学上可靠的结果以及如何保证持久的影响，例如在可比性方面。López-Ibáñez 等人（2021a）提出了重要的想法。

除这些建议之外，还有一些由 ML 与 DL 设定引起的特定问题。

我们考虑一种基于 SPOT 的 HPT 方法，它聚焦于以下主题：

- *有限资源*。我们关注计算资源有限的情形。这可能仅仅是由于硬件的可用性与成本，或者是因为机密数据必须严格在本地处理。
- *理解*。与标准 HPO 方法不同，SPOT 提供统计工具来理解超参数重要性以及多个超参数之间的交互作用。
- *可解释性*。理解是实现透明性与可解释性的关键工具，例如量化 ML 与 DL 组件（层、激活函数等）的贡献。
- *可复现性*。本研究所用的软件代码可在开源 R 软件环境（R）的包 SPOT 中获得，该包位于 CRAN 上。可复现性在第 2.7.2 节讨论。SPOT 是一个成熟的开源软件，已维护超过 15 年（Bartz-Beielstein 等，2005）。

此外，Falkner 等人（2018）声称实用的 HPO 解决方案应满足以下要求：

- 强大的随时（anytime）性能与最终性能；
- 有效利用并行资源；
- 可扩展性，以及稳健性与灵活性。

当然，我们并不追求那个能在每个问题领域都优于任何其他方法的整体最佳超参数配置（Wolpert 和 Macready，1997）。结果是针对某一个具体问题实例的——它们对其他问题实例甚至其他问题领域的可推广性并非不言自明，而必须得到证明（Haftka，2016）。

== 4.2　特殊情况：单调超参数

一种特殊情况是对所调优模型的质量与运行时间（和/或内存需求）具有单调影响的超参数。在我们的综述中（见表 4.1），包含两个例子：num.trees（RF）与 thresh（EN）。由于单调性，考虑区别对待这些参数是可能的。下面我们以 num.trees 为例进行讨论，因为该参数在文献与网络社区中经常被讨论（Probst 等，2018）。文献已知，较大的 num.trees 值通常导致更好的模型。随着规模增大，会出现饱和，导致质量增益逐渐减小。应当注意，这未必对每一种质量度量都成立。例如，Probst 等人（2018）表明这种关系对 log-loss 与 Brier 分数成立，但对受试者工作特征曲线下面积（AUC）不成立。

#tab("4.1", [全局超参数概览。“质量”列给出所有预期参数值与模型质量之间存在单调关系的参数（↑↑：参数值增大时质量提高；↑↓：参数值增大时质量下降）。相应地，“运行时间”列给出参数值与运行时间的相同信息。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0pt)
  let rows = (
    ([KNN], [$k$], [↑↑], [—]),
    ([], [$p$], [—], [—]),
    ([EN], [alpha], [—], [—]),
    ([], [lambda], [—], [—]),
    ([], [thresh], [↑↓], [↑↓]),
    ([DT], [minsplit], [↑↓], [—]),
    ([], [minbucket], [↑↓], [—]),
    ([], [cp], [↑↓], [—]),
    ([], [maxdepth], [↑↑], [—]),
    ([RF], [num.trees], [↑↑], [↑↑]),
    ([], [mtry], [↑↑], [—]),
    ([], [sample.fraction], [↑↑], [—]),
    ([], [replace], [—], [—]),
    ([], [respect.unordered.factors], [—], [—]),
    ([xgBoost], [eta], [—], [—]),
    ([], [nrounds], [↑↑], [↑↑]),
    ([], [lambda], [—], [—]),
    ([], [alpha], [—], [—]),
    ([], [subsample], [↑↑], [—]),
    ([], [colsample_bytree], [↑↑], [—]),
    ([], [gamma], [↑↓], [—]),
    ([], [maxdepth], [↑↑], [—]),
    ([], [min_child_weight], [↑↓], [—]),
    ([SVM], [kernel], [—], [—]),
    ([], [degree], [—], [—]),
    ([], [gamma], [—], [—]),
    ([], [coef0], [—], [—]),
    ([], [cost], [—], [—]),
    ([], [epsilon], [—], [—]),
    ([DL], [—], [—], [—]),
  )
  set text(size: 7.4pt)
  table(
    columns: (auto, auto, 2.2em, 2.6em),
    stroke: none,
    column-gutter: 0.5em,
    row-gutter: 0.8pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*模型*], [*超参数*], [*质量*], [*运行时间*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

由于这种关系，Probst 等人（2018）主张不应优化 num.trees。相反，建议把该参数设为“计算上可行的大数”（Probst 等，2018）。对于某些应用，特别是相对较小或中等规模的数据集，我们支持这一评价。不过，至少在展望上，本书的分析考虑了针对非常大数据集（许多观测和/或许多特征）的超参数调优。对于这种用例，我们并不认同该建议，因为模型的所需运行时间起着越来越重要的作用，而该建议并未明确考虑这一点。在这种情况下，“计算上可行的大数”并不容易确定。

总的来说，我们考虑处理单调超参数的五种方案：

*(M-1) 手动设置*：把参数设为在可用计算资源下仍然可行的最大可能值。该方案有以下风险：
a. 调优过程中的单次评估会不必要地浪费时间。
b. 不考虑与参数（例如 mtry）的交互作用。
c. 从模型质量角度看该值可能不必要地大。
d. 确定该值可能很困难，需要关于数据集规模、模型实现效率、可用资源（内存/计算核心/时间）的详细知识。

*(M-2) 手动调整调优过程*：在初步检查（例如由 SPOT 的初始设计步骤所表示）之后进行用户干预。基于初步调查，用户选择一个看起来合理的值，并在调优的后续过程中不再改变它。该方案有以下风险：
a. 初步调查本身花费太多时间。
b. 初步调查之后的决策需要用户干预（对自动化不利）。虽然这对个别情况可行，但对不同数据的众多实验（如第 12 章研究中的实验）并不实用。此外，这降低了结果的可复现性。
c. 取决于初步研究的范围与方法，与其他参数的交互作用可能未被充分纳入考虑。

*(M-3) 不作区分*：像 num.trees 这样的参数与其他所有超参数一样由调优过程优化。该方案有以下风险：
a. 参数的上界设得太低，从而调优过程可能探索不到潜在的好模型。（注意：搜索空间边界设得过紧是普遍风险，也可能影响其他所有超参数。）
b. 上界设得太高，导致单次评估在调优期间耗费不必要的时间。
c. 从模型质量角度看，找到的最佳值可能变得不必要地大。

*(M-4) 多目标*：在多目标优化的背景下，可以同时优化运行时间与模型质量。该方案有以下风险：
a. 同样需要手动评价（选择 Pareto 前沿的某个扇区），以避免研究那些从实践角度看无关（但可能 Pareto 最优）的解。
b. 这种手动评价也降低了可复现性。

*(M-5) 通过加权和正则化*：可以把树的数量（或类似参数）纳入目标函数。此时目标函数变为模型质量与树的数量（或运行时间）的加权和，权重因子为 $theta$。
a. 必须确定调优过程的新参数 $theta$。
b. 此外，如果 Pareto 前沿非凸，加权和的优化无法找到某些 Pareto 最优解。

在第 12 章的实验研究中，我们采用方案 (M-3)。即相应参数被调优，但在调优过程中不进行任何特殊处理。由于实验数量巨大，不可能进行用户干预，而且这也会使结果的可复现性复杂化。原则上，我们建议在实践中使用这一方案。

在个别情况下，或者在能很好地理解算法与数据时，也可以使用方案 (M-2)。为此，可以在第一个评估步骤之后中断 SPOT，以便把相应参数设为某个值，或在必要时调整边界（例如，若 num.trees 以过低的上界进行了考察）。

== 4.3　无模型搜索

=== 4.3.1　手动搜索

一种常用的方法是由人手动配置 ML 与 DL 方法（Bergstra 和 Bengio，2012）。用户运用自身经验与试错来寻找合理的超参数值。

在个别情况下，当具备关于数据、方法与参数的专家知识时，这种方法确实可能产生好结果。同时，该方法有重大弱点：例如，它可能需要用户花费大量工作时间；错误的假设可能引入偏差；并行计算的选择有限；可复现性极其有限。因此，自动化的方法值得关注。

=== 4.3.2　无向搜索

无向搜索算法在确定新的超参数值时，独立于其评估的任何结果。两个重要例子是网格搜索与 RS。

网格搜索以规则网格覆盖搜索空间，每个网格点都会被评估。RS 在搜索空间中随机（通常独立、均匀分布地）选择新值。

网格搜索是一种常用的方法，因为它易于理解和实现（包括并行化）。正如 Bergstra 与 Bengio（2012）所讨论的，RS 具有网格搜索的优点。然而，他们表明 RS 可能优于网格搜索，特别是在高维空间中，或者当单个参数的重要性相当不均匀时。因此，他们建议在需要这种简单程序时使用 RS 而不是网格搜索。Probst 等人（2019a）也使用 RS 的一个变体来确定模型与超参数的可调性。出于这些原因，我们在第 12 章的实验研究中把 RS 作为比较的基线。

除网格搜索与 RS 之外，还有其他无向搜索方法。Hyperband 是 RS 的扩展，它控制某些资源（例如迭代次数、训练时间）的使用（Li 等，2018）。另一组相关方法是试验设计方法，例如拉丁超立方设计（Leary 等，2003）。

#attention(title: "随机搜索与网格搜索", [
有趣的是，Bergstra 与 Bengio（2012）通过经验证明并从理论上表明，对于 HPT，随机选择的试验比网格上的试验更高效。由于他们的结果具有实际意义，这里简要总结如下：在网格搜索中，试验集合由值的所有可能组合构成，网格搜索受制于维数灾难，因为联合值的数量随超参数数量呈指数增长。

对“超参数到验证集性能”的函数所做的高斯过程分析揭示，对于大多数数据集，只有少数超参数真正重要，但在不同数据集上重要的超参数各不相同。这一现象使得网格搜索成为为新数据集配置算法时的糟糕选择（Bergstra 和 Bengio，2012）。

令 $Psi$ 表示超参数响应函数空间。Bergstra 与 Bengio（2012）声称 RS 在 ML 中比网格搜索更高效，因为超参数响应函数 $psi in Psi$ 通常具有低有效维数（见定义 2.25），即 $psi$ 对某些维度变化的敏感性高于其他维度（Caflisch 等，1997）。

“只有少数参数重要”这一观察在工程领域也能看到，在那里压力或温度等参数起主导作用。与 DL 不同，在不同情况下这组重要参数并不会发生根本变化。我们假定 DL 重要超参数集合的高方差是由混杂造成的。
])

由于其简单性，在许多情况下 RS 被证明是最好的解，特别是在高维空间中。Hyperband 在此语境下也值得一提，不过它的最终性能可能比基于模型的方法差，因为它只是随机采样配置，并不从先前采样的配置中学习（Li 等，2016）。Bergstra 与 Bengio（2012）指出，RS 或许可以通过自动化手动搜索所做的事情——即使用 SMBO 方法（如 SPOT）——得到改进。

HPT 是一项强大的技术，是在任何真实学习任务（例如分类与回归）上获得前沿模型的绝对必要条件。然而，进行 HPT 时有一些重要问题需要牢记：例如可能发生验证集过拟合，因为超参数通常是基于从验证数据导出的信息来优化的。

=== 4.3.3　有向搜索

无向搜索的一个明显缺点是，大量计算工作可能花在评估覆盖整个搜索空间的解上，因此只有相对较少的计算预算会花在搜索空间中潜在最优或至少有希望的区域。

相比之下，有向搜索可能提供一种更有目的性的方法。基本上任何无梯度全局优化算法都可以使用。著名的例子有迭代局部搜索（Iterative Local Search，ILS）（Hutter 等，2010b）与迭代竞赛（Iterative Racing，IRACE）（López-Ibáñez 等，2016）。进化算法（EA）或群体优化等元启发式方法也适用（Yang 和 Shami，2020）。与无向搜索过程相比，有向搜索有两个常见缺点：复杂度增加使实现成为更大的问题，以及并行化更复杂。

本书采用一种基于模型的有向搜索过程，将在下面第 4.4 节描述。

== 4.4　基于模型的搜索

无模型有向搜索过程的一个缺点是，它们可能需要相对大量的评估（即很长的运行时间）来逼近最优超参数的值。

如果在大型数据集上调优复杂方法，调优 ML 与 DL 算法可能变得成问题，因为评估单个超参数配置的运行时间可能达到数小时甚至数天。基于模型的搜索是解决这一问题的一种方法。这类搜索过程利用搜索期间收集的信息来学习超参数值与性能度量（例如误分类误差）之间的关系。编码这种学习到的关系的模型称为代理模型或代理。

#defn("4.1", "代理优化", [代理优化使用两个阶段。

*构建代理*：生成（随机）解。在这些点上评估（昂贵的）目标函数。构建目标函数的代理 $S$，例如通过建立 GP 即 Kriging 模型（代理）。

*搜索最小值*：在（廉价的）代理上搜索目标函数的最小值。选择最佳点作为候选点，在最佳候选点处评估目标函数。该点称为填充点（infill point）。利用该值更新代理并再次搜索。])

这种代理优化的优势在于，相当大一部分评估负担（即计算工作）可以从真实评估转移到代理评估，而代理评估应当更快。

在 HPT 中，混合优化问题很常见，即变量是连续的或离散的（Cuesta Ramirez 等，2022）。Bartz-Beielstein 与 Zaefferer（2017）概述了已经使用或可以用于优化的元模型。他们展示了如何通过这样的认识来实现：混合变量中的 GP 核（协方差函数）可以通过组合连续核与离散核来构造。在这种情况下，填充准则（采集函数）定义在与目标函数相同的空间上，因此最大化采集函数也是一个混合变量问题。

基于模型的搜索的一个变体是 SPOT（Bartz-Beielstein，2005），将在第 4.5 节描述。

== 4.5　序列参数优化工具箱

SMBO 方法是仿真与优化中的常用方法。开发 SPOT 是因为非常需要对仿真与优化算法进行可靠的统计分析。SPOT 包含基于经典回归与方差分析技术的调优方法；基于树的模型，如分类与回归树（CART）和随机森林；BO（高斯过程模型，即 Kriging）；以及不同元建模方法的组合。

基于 Kriging 的代理优化的基本要素（如插值、期望改进与回归）在附录第 4.6 节中给出。序列参数优化（SPO）工具箱实现了该方法的一个修改版本，将在本节描述。

SPOT 实现了探索性适应度景观分析与敏感性分析等关键技术。SPOT 可用于理解算法的性能并深入了解算法行为。此外，SPOT 可用作优化器，并用于自动与交互式调优。

SPOT 及其在实践中的应用细节由 Bartz-Beielstein 等人（2021）给出。SPOT 最初是为优化算法的调优而开发的。优化中算法调优的需求与挑战很大程度上反映了调优机器学习模型的需求与挑战。SPOT 使用以下方法（外层循环）：

- *设置*：第一步创建若干候选解（这里是超参数值的不同组合）。这些是函数 spot 中的步骤 (S-1) 与 (S-2)，见图 4.1。
- *评估*：对所有新候选解进行评估（这里是用指定超参数值训练相应的 ML 或 DL 模型并度量质量/性能）。这是步骤 (S-3)。
- *终止*：检查是否已达到终止准则（例如迭代次数、评估次数、运行时间，或已找到令人满意的解）。这些是步骤 (S-4) 至 (S-9)。
- *选择*：选择用于构建代理 $S$ 的样本。这是步骤 (S-10)。
- *训练*：用从已评估候选解导出的所有数据训练代理 $S$，从而学习超参数如何影响模型质量。这是步骤 (S-11)。
- *代理搜索*：用训练好的模型搜索新的、有希望的候选解。这些是步骤 (S-12) 与 (S-16)。
- *预算*：最优计算预算分配（OCBA）用于确定重复评估的次数。这是步骤 (S-17)。
- *评估*：在目标函数上评估新解，例如确定损失。这些是步骤 (S-18) 至 (S-22)。
- *利用*：使用优化器在 $S$ 上进行局部搜索以改进找到的最佳解。这些是步骤 (S-23) 与 (S-24)。

主循环中对代理的优化是探索与利用的加权组合（默认使用期望改进 EI 作为加权机制），而这个最终优化步骤则是纯粹利用性的。

注意，在评估步骤之后允许用户与调优器交互可能是有用的。这样用户可以影响搜索空间的变化（拉伸或收缩参数边界、消除参数）。不过，在我们的实验中我们将考虑自动搜索。

我们使用 R 包 SPOT 所提供的 SPOT 的 R 实现（Bartz-Beielstein 等，2021，2021c）。SPOT 工作流将在以下各节描述。

在本书余下部分，SPOT 指一般方法，而 spot 指 R 包 SPOT 中的函数。

spot 过程的步骤、子例程与数据如图 4.2 所示。

#fig("4.1", [使用 SPOT 的基于模型搜索的可视化表示。], [#figph("4.1")])

#fig("4.2", [spot 函数的步骤、函数与变量。], [#figph("4.2")])

=== 4.5.1　spot 作为优化器

spot 使用与 optim 相同的语法，optim 是 R 中基于 Nelder–Mead、拟牛顿与共轭梯度算法的通用优化函数（R Core Team，2022）。可以如下例所示调用 spot。

#exmp("spot", [SPOT 自带许多预定义的优化函数，例如 Sphere、Rosenbrock 或 Branin。这些实现使用前缀“fun”，例如 funSphere 是球面函数的名称。包 SPOTMisc 提供 funBBOBCall，它是实参数黑箱优化基准（BBOB）函数套件（Mersmann 等，2010a）的接口。此外，用户也可以指定自己的目标函数。

在区间 $(-1, -1)$ 到 $(1, 1)$ 上搜索（二维）球面函数 funSphere 的最优值，即 $f(x) = sum_(i=1)^2 x_i^2$，可以如下进行：])

```r
library("SPOT")
spot(x = NULL, fun = funSphere, lower = c(-1, -1), upper = c(1, 1))
```

向 spot 传递四个参数：由于参数 x 设为 NULL，不使用显式的优化起点；还传递函数 funSphere 以及下界和上界。下界参数的长度定义问题维数 $n$。

=== 4.5.2　spot 的初始阶段

初始阶段由五个步骤 (S-1) 至 (S-5) 组成。相应的 R 代码见第 4.7 节。

*(S-1) 设置。* 对控制列表进行初始检查之后，控制列表被补全。控制列表包含表 4.3 中的参数。

*(S-2) 初始设计。* 在生成初始设计 $X$ 之前，使用参数 seedSPOT 为 spot 设置随机种子。设计类型通过 `control$design` 指定。推荐的设计函数是 designLHD，即拉丁超立方设计（LHD），这也是默认配置。

#tab("4.2", [SPOT 参数。本表展示必需参数。可以使用列表 control 向 spot 传递附加参数。向目标函数 fun 传递的附加实参可以通过“...”传入，类似其他编程语言中的可变参数方法。], {
  set text(size: 7.9pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0pt)
  let rows = (
    ([x], [NULL], [起点]),
    ([fun], [], [目标函数，例如 funSphere，或如第 8.4 节所述]),
    ([lower], [], [下界，定义问题维数 $n$]),
    ([upper], [], [上界]),
    ([control], [List], [见第 4.3 表说明]),
    ([...], [], [用于把附加实参传递给目标函数 fun]),
  )
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.5em,
    row-gutter: 1.6pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*默认值*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#note(title: "必需参数", [实参 x、fun、lower 与 upper 对 spot 是必需的，见表 4.2。])

可以向 spot 传递附加实参，它们允许非常灵活的处理，例如把额外实参传给目标函数 fun。为便于总览，参数组织为列表。“主”列表称为 control，见表 4.3；它收集 spot 的参数，其中一些本身又组织为列表，见表 4.4。

control 列表用于管理 SPOT 的参数化，例如定义超参数类型与范围。

#tab("4.3", [SPOT：control 列表的参数。], {
  set text(size: 7.3pt)
  set par(first-line-indent: 0pt, leading: 0.56em, spacing: 0pt)
  let rows = (
    ([design], [designLHD，函数], [设计函数，用于生成初始设计（见 spot）并生成多个起点（见 getMultiStartPoints）]),
    ([directOpt], [optimNLOPTR，函数], [SMBO 完成后用于直接优化的优化器]),
    ([funEvals], [20], [目标函数（fun）的评估次数]),
    ([infillCriterion], [NULL，函数], [定义优化模型时所用填充准则的函数]),
    ([model], [buildKriging，函数], [构建观测数据统计模型的函数]),
    ([multiStart], [1（无多重起点），整数], [代理模型上优化器的重启次数]),
    ([noise], [FALSE，逻辑], [是否假定目标函数有噪声]),
    ([OCBA], [FALSE，逻辑], [是否使用 OCBA]),
    ([OCBABudget], [3，整数], [OCBA 的预算]),
    ([optimizer], [函数], [代理模型上的优化器]),
    ([parNames], [character，paste0("x", 1:dimension)], [超参数名称]),
    ([plots], [FALSE，逻辑], [是否显示进度图]),
    ([progress], [FALSE，逻辑], [是否显示进度的数值信息]),
    ([replicateResults], [FALSE，逻辑], [评估配置，不执行 SMBO]),
    ([replicates], [integer], [重复次数]),
    ([returnFullControlList], [logical], [是否返回完整的 control 列表]),
    ([seedFun], [seed], [目标函数的随机种子]),
    ([seedSPOT], [seed], [spot 所用随机种子]),
    ([subsetSelect], [selectAll], [用于拟合代理模型的子集]),
    ([tolerance], [numerical], [#raw("sqrt(.Machine$double.eps)")]),
    ([transformFun], [vector], [变量变换]),
    ([types], [rep("numeric", dimension)], [超参数类型]),
    ([verbosity], [integer], [详细程度]),
    ([xNewActualSize], [integer], [代理模型建议的新设计点数]),
    ([designControl], [list], [设计函数所用参数]),
    ([directOptControl], [list], [直接优化函数所用参数]),
    ([modelControl], [list], [代理模型所用参数]),
    ([optimizerControl], [list], [优化器所用参数]),
    ([subsetControl], [list], [subsetSelect 函数所用参数]),
    ([time], [list], [时间相关参数]),
    ([yImputation], [list], [确定插补值、处理缺失值的函数列表]),
  )
  table(
    columns: (auto, 1.25fr, 2.2fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*默认值，类型*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tab("4.4", [SPOT：其他列表的参数。], {
  set text(size: 7.2pt)
  set par(first-line-indent: 0pt, leading: 0.55em, spacing: 0pt)
  let rows = (
    ([designControl], [replicates], [Rinit], [设计函数的重复次数]),
    ([], [size], [#raw("initSizeFactor * length(cfg$lower)")], [初始设计规模]),
    ([directOptControl], [—], [list], [直接优化函数所用的参数。若 #raw("control$directOptControl$funEvals > 0")，则执行直接优化]),
    ([modelControl], [target], [krigingTarget], [预测目标]),
    ([], [useLambda], [krigingUseLambda], [是否使用块金效应]),
    ([], [reinterpolate], [krigingReinterpolate], [重插值适用于随机实验，需要非插值模型避免在样本位置预测非零误差；当模型是确定的（即重复评估同一参数向量不会得到不同值）但具有“噪声”结构（例如由计算不精确、系统性误差引起）时也有用]),
    ([], [infillCriterion], [NULL], [填充准则]),
    ([optimizerControl], [funEvals], [#raw("multFun * length(cfg$lower)")], [优化器的函数评估次数]),
    ([time], [maxTime], [Inf], [以分钟计的时间预算]),
    ([yImputation], [handleNAsMethod], [handleNAsMethod], [处理 NA 的方法]),
    ([], [imputeCriteriaFuns], [imputeCriteriaFuns], [插补准则函数]),
    ([], [penaltyImputation], [3], [插补惩罚值]),
  )
  table(
    columns: (auto, auto, auto, 2.2fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*列表*], [*参数*], [*默认值，类型*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#fig("4.3", [初始设计。由 designLHD 生成的前十个点。], [#figph("4.3")])

此时已有十个初始设计点，因为当使用函数 designLHD 时，指定初始设计规模的参数 `designControl$size` 的默认值为 10（图 4.3）。

*程序代码：步骤 (S-1) 与 (S-2)*。步骤 (S-1) 与 (S-2) 实现如下：

```r
## (S-1) Setup:
fun <- funNoise
lower <- c(-1, -1)
upper <- c(1, 1)
control <- list(
  OCBA = TRUE,
  OCBABudget = 3,
  replicates = 2,
  noise = TRUE,
  multiStart = 2,
  designControl = list(replicates = 2)
)
control <- spotFillControlList(control, lower, upper)

## (S-2) Initial design:
set.seed(control$seedSPOT)
x <- control$design(
  x = NULL,
  lower = lower,
  upper = upper,
  control = control$designControl
)
x <- repairNonNumeric(x, control$types)
```

#exmp("修改初始设计规模", [通过修改 designControl 列表的 size 参数，可以生成任意初始设计规模：

```r
control$designControl$size <- 5
```

下面是初始设计规模为五时启动 spot 的完整代码：

```r
spot(
  x = NULL,
  fun = funSphere,
  lower = c(-1, -1),
  upper = c(1, 1),
  control = list(designControl = list(size = 5))
)
```])

由于下界设为 $(-1, -1)$，定义了一个二维问题，即 $f(x_1, x_2) = x_1^2 + x_2^2$。这次 spot 运行的结果以列表形式保存在变量 return 中。

变量类型被假定为 numeric，这是未指定其他类型时的默认类型。来自 #raw("config$types") 的类型信息用于变换变量。函数 spot 能够处理 numeric、integer 与 factor 数据类型。函数 repairNonNumeric 把非数值映射为整数。

*(S-3) 初始设计的评估。* 使用 objectiveFunctionEvaluation，在初始设计矩阵 x 上评估目标函数 fun。除了 xnew（已了解的解得矩阵，用于确定是否需要为新解递增随机数生成器 RNG 种子）之外，其他内容也可以传给函数 objectiveFunctionEvaluation。

#attention(title: "变量变换", [如果定义了变量变换函数，则在执行函数 objectiveFunctionEvaluation 期间对参数应用函数 transformX。])

函数 objectiveFunctionEvaluation 返回矩阵 y。

*(S-4) 插补：处理缺失值。* 检查 y 矩阵的可行性。应用处理 NA 与无穷 y 值的方法，这些方法通过函数 imputeY 提供。初始阶段之后开始 spot 循环，调用函数 spotLoop。

*程序代码：步骤 (S-3) 与 (S-4)*。步骤 (S-3) 与 (S-4) 实现如下：

```r
## (S-3) Eval initial design:
y <- objectiveFunctionEvaluation(
  x = NULL, xnew = x, fun = fun, control = control
)

## (S-4) Imputation:
if (!is.null(control$yImputation$handleNAsMethod)) {
  y <- imputeY(
    x = x, y = y, control = control
  )
}
```

=== 4.5.3　函数 spotLoop

*(S-5) 调用 spotLoop 函数。* 初始阶段结束后，调用函数 spotLoop，它管理主循环。它实现为独立函数，因为可以单独调用，例如继续被中断的实验。借助这一机制，spot 提供了一种便捷方式，可在不同计算机上继续实验或扩展现有实验，例如当结果不确定，或应先进行预实验研究时。

#exmp("继续已有实验", [第 5.8.1、5.8.2 与 5.8.3 节的研究从一个相对较小的预实验设计开始。预实验测试的结果与完整实验的结果相结合。])

*(S-6) 一致性检查与初始化。* 由于 spotLoop 可用于继续被中断的 spot 运行，它在主循环开始前执行一致性检查。

*(S-7) 插补。* 调用由参数 `control$yImputation$handleNAsMethod` 定义的函数来处理 NA、Inf 等。这里这是必要的，因为 spotLoop 可以作为继续被中断的 spot 优化运行的入口点。如何继续已有的 spot 运行在 spotLoop 文档中有说明。

*(S-8) 计数器与日志数据。* 此外，初始化计数器与日志变量。矩阵 yBestVec 保存迄今找到的最佳函数值，它用初始设计上目标函数的最小值初始化。注意，跟踪代理 $S$ 上目标函数值的 ySurr 为 NA，因为此时尚未构建代理。

*程序代码：步骤 (S-5) 至 (S-8)*：

```r
## (S-5) Enter spotLoop:

## (S-6) Initial check:
initialInputCheck(x, fun, lower, upper, control, inSpotLoop = TRUE)
dimension <- length(lower)
con <- spotControl(dimension)
con[names(control)] <- control
control <- con
rm(con)
control <- spotFillControlList(control, lower, upper)

## (S-7) Imputation:
if (!is.null(control$yImputation$handleNAsMethod)) {
  y <- imputeY(
    x = x, y = y, control = control
  )
}

## (S-8) Counter and logs:
count <- nrow(y)
modelFit <- NA
ybestVec <- rep(min(y[, 1]), count)
ySurr <- matrix(NA, nrow = 1, ncol = count)
```

=== 4.5.4　进入主循环

*(S-9) 终止准则与条件。* 主循环按如下方式进入：

```r
while ((count < control$funEvals) &
  (difftime(Sys.time(), control$time$startTime, units = "mins")
    < control$time$maxTime))
```

实现了两个终止准则：
a. 目标函数评估次数必须小于 funEvals；
b. 时间必须小于 maxTime。

*(S-10) 代理的子集选择。* 代理可以用全部或缩减的可用 x 与 y 值集合构建。在构建代理 $S$ 之前，可以使用通过 `control$subsetSelect` 定义的子集选择方法。如果 subsetSelect 设为默认的 selectAll，则使用所有点。只用可用点的子集拟合代理 $S$ 看似反直觉，但可能是合理的，例如当样本点彼此太接近，或问题动态变化时。

*(S-11) 拟合代理。* SPOT 可以使用任意回归模型作为代理，例如 RF 或 GP 模型（Kriging）。

函数 model 必须接受参数 x 与 y。模型函数必须返回一个提供 predict 方法的拟合对象。高斯过程模型在许多情况下表现良好，并能很好地处理离散与连续超参数，是 SPOT 的默认模型。随机森林不太适合作为连续参数的代理，因为它必须以分段常数方式近似这些参数。函数 `control$model` 作用于 x 与 y 矩阵。默认模型通过函数 buildKriging 拟合到数据。

*程序代码：步骤 (S-9) 至 (S-11)*：

```r
## (S-9) Termination (while loop):

## (S-10) Subset select:
selectRes <- control$subsetSelect(
  x = x,
  y = y[, 1, drop = FALSE],
  control = control$subsetControl
)

## (S-11) Surrogate fit:
modelFit <- control$model(
  x = selectRes$x,
  y = selectRes$y,
  control = control$modelControl
)
```

#tab("4.5", [spot 中的代理需要两个参数 x 与 y。build\* 函数的返回值如下所示。], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([x], [matrix], [x 值]),
    ([y], [matrix], [y 值]),
    ([fit], [object], [拟合的模型]),
    ([pNames], [character], [自变量名称]),
    ([yName], [character], [因变量名称]),
    ([class], [character], [模型类名称]),
  )
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.6em,
    row-gutter: 1.6pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*返回值*], [*类型*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#note(title: "背景：代理", [spot 中的代理有命名约定：函数名应以“build”前缀开头。spot 中的代理使用相同接口。它们接受必须为矩阵的参数 x、y 以及列表 control。它们拟合一个模型，例如 buildLM 使用 lm，后者提供 predict 方法。每个模型返回相应模型类的对象，这里是 "spotLinearModel"，带有 predict 方法。返回值实现为列表，其条目见表 4.5。

注意，buildLM 是一个非常简单的模型。SPOT 的主力是通过最大似然估计（MLE）拟合的 Kriging 模型。buildKriging 将在第 4.6.5 节解释。])

*(S-12) 代理上的目标函数（预测）。* 构建代理之后，模型 modelFit（代理模型）就可用。它用于定义函数 funSurrogate，该函数作为代理 $S$ 上的目标函数：funSurrogate 不在原函数 $f$ 上评估解，而是在代理 $S$ 上评估。因此，spot 搜索的是预测能带来最佳模型质量的超参数配置。为此，基于 modelFit 通过 predict 生成目标函数。

*程序代码：步骤 (S-12)*：

```r
## (S-12) Surrogate optimization function:
funSurrogate <- evaluateModel(
  modelFit, control$infillCriterion, control$verbosity
)
```

#note(title: "背景：代理与填充准则", [
函数 evaluateModel 生成一个目标函数，用于预测代理上的函数值。有些代理优化过程不使用代理 $S$ 的函数值，而使用填充准则。

#defn("4.2", "填充准则，采集函数", [填充准则是引导代理探索的方法。它们组合来自 GP 模型生成的预测均值与预测方差的信息。在 BO 中，术语“采集函数”（acquisition function）用于实现填充准则的函数。])

例如，函数 buildKriging 提供三个返回值，可用于生成基本填充准则。这些返回值通过参数 target 指定，target 是字符串向量，每个字符串指定要预测的值，例如 "y" 表示均值，"s" 表示标准差，"ei" 表示期望改进。除这些基本值之外，spot 提供函数 infillCriterion 以指定用户自定义准则。管理 spot 中填充准则的函数 evaluateModel 如下所示。
])

#raw(read("../code/evalModel.r"), lang: "r", block: true)

#exmp("期望改进", [EI 是流行的填充准则，其定义见式（4.10）。它按式（4.11）计算，并可通过 `modelControl = list(target = c("ei"))` 从 evaluateModel 调用。下面的代码展示了一个 EI 实现，它返回一个向量，元素为期望改进值的负对数 $-log_10("EI")$。当参数 "ei" 被选为目标时调用函数 expectedImprovement，例如 `spot(, fun, l, u, control = list(modelControl = list(target = "ei")))`。])

#raw(read("../code/expectedImprovement.r"), lang: "r", block: true)

*(S-13) 多个起点。* 如果当前最佳点可行，则把它用作代理 $S$ 上搜索的起点。由于代理可能是多峰的，建议使用多个起点。函数 getMultiStartPoints 实现多起点机制。spot 提供函数 getMultiStartPoints。除当前最佳点之外，还可以使用更多起点，其数量由 multiStart 的值指定。若 `multiStart > 1`，则使用附加起点。第 4.5.2 节中用于生成初始设计的设计函数将在这里用于生成附加点。

*(S-14) 代理上的优化。* 接下来可以在代理 $S$ 上搜索。最简单的目标函数是 optimLHD，它从一组相对较大的 LHD 点中选取函数值最小的点。其他目标函数也可用，例如 optimLBFGS 或 optimDE。为找到下一个候选解，通过差分进化（Storn 和 Price，1997）优化代理的预测值。也可以使用其他全局优化算法。甚至 RS 也是可行策略。

#note(title: "必需参数", [优化函数必须使用与 spot 相同的接口，即 `function(x, fun, lower, upper, control = list(), ...)`。参数 fun、lower 与 upper 对优化函数是必需的。这类似于 R 通用优化函数 optim 的接口。])

如第 4.5.4 节所述，代理 $S$ 上的优化可以在有或没有预定义起点的情况下进行。我们先描述无起点搜索。

*(S-14a) 无起点搜索。* 若未提供搜索起点，则调用通过 `control$optimizer` 指定的优化器。该优化的结果保存在列表 optimResSurr 中。代理上搜索得到的最优值为 `optimResSurr$xbest`，相应的 y 值为 `optimResSurr$ybest`。或者，代理上的搜索也可以带起点进行。

*(S-14b) 带起点搜索。* 若使用起点对代理进行优化，则通过 `x = x0` 把起点传给优化器。多个起点会产生多个 `optimResSurr$xbest` 与 `optimResSurr$ybest` 值，从中选出最佳者，即 y 值最小的点。例如，若选择 `multiStart = 2`，则使用当前最佳点与一个随机点。对每个起点分别执行代理 $S$ 上的优化，并计算矩阵 xnew。xnew 基于多起点结果确定。

*(S-15) 整理代理搜索结果。* xnew（来自 (S-14a) 或 (S-14b)）的函数值保存为 ySurrNew。注意，这些函数值可以通过 `control$modelControl$target` 修改，例如 "y"、"s2" 或 "ei"，即代理上的优化可以基于预测的新值 "y"、由 "y" 与方差组成的组合，或 EI "ei"。

*(S-16) 新点的噪声、重复与一致性检查。* 确定新候选解 xnew 及其在代理上关联的函数值 ySurrNew 之后，spot 检查重复并确定重复次数。该步骤以不同方式处理有噪声与确定性的目标函数。若 `control$noise == TRUE`，则允许重复，即单个解 $x$ 可被评估多次；若 `control$noise == FALSE`，则每个解只评估一次。

*程序代码：步骤 (S-13) 至 (S-16)*：

```r
## (S-13) Random starting points for optimization on the surrogate
x0 <- getMultiStartPoints(x, y, control)
resSurr <- matrix(NA, nrow = nrow(x0), ncol = ncol(x0) + 1)

## (S-14b) Search on the surrogate with starting point/s x0:
for (i in 1:nrow(x0)) {
  optimResSurr <- control$optimizer(
    x = x0[i, , drop = FALSE], funSurrogate, lower,
    upper, control$optimizerControl
  )
  resSurr[i, ] <- c(optimResSurr$xbest, optimResSurr$ybest)
}

## (S-15) Compile surrogate results:
m <- which.min(resSurr[, ncol(x) + 1])
## Determine xnew based on multi start results
xnew <- resSurr[m, 1:ncol(x), drop = FALSE]
## value on the surrogate (can be "y", "s2", "ei", "negLog10ei" etc.)
ySurrNew <- resSurr[m, ncol(x) + 1]

## (S-16) Duplicate handling:
xnew <- duplicateAndReplicateHandling(xnew, x, lower, upper, control)
# Repair non-numeric results
xnew <- repairNonNumeric(xnew, control$types)
```

#note(title: "背景：重复与复制", [
函数 duplicateAndReplicateHandling 检查新解 xnew 之前是否已被评估。若是，则按原样保留，不再执行额外评估；若 xnew 之前未被评估，则对其进行评估。评估次数由 `control$replicates` 定义。spot 中的重复与复制处理取决于参数 noise 的设置。若其值为 TRUE，则检查 xnew 是新点还是之前已评估过。若 xnew 是新点（之前未评估），则应评估 replicates 次。假设 `control$replicates <- 3`，即需要三次初始重复，而 xnew 之前未被评估，则应再执行两次评估，即 xtmp 包含两个条目，与 xnew 中已有的一个条目合并。

```r
control$replicates <- 3
xtmp <- NULL
for (i in 1:nrow(xnew)) {
  if (!any(apply(x, 1, identical, xnew[i, ]))) {
    xtmp <- rbind(xtmp, xnew[rep(i, control$replicates - 1), ])
  }
}
xnew <- rbind(xnew, xtmp)
xnew
##          [,1]       [,2]
## [1,] -0.01292055 -0.02666901
## [2,] -0.01292055 -0.02666901
## [3,] -0.01292055 -0.02666901
```

若参数 noise 的值为 FALSE，则必须区分两种情况。第一，若 xnew 之前未被评估，则应只评估一次（而不是 replicates 次），因为额外评估无用——在确定性情形下它们会产生相同结果。

```r
for (i in 1:nrow(xnew)) {
  if (any(apply(x, 1, identical, xnew[i, ]))) {
    warning("Duplicate is replaced by random solution.")
    control$designControl$replicates <- 1
    control$designControl$size <- 1
    xnew[i, ] <-
      designUniformRandom(, lower, upper, control$designControl)
  }
}
xnew
##          [,1]       [,2]
## [1,] -0.01292055 -0.02666901
## [2,] -0.01292055 -0.02666901
## [3,] -0.01292055 -0.02666901
```

第二，若 xnew 之前已被评估，则发出警告，并对 xnew 中的每个条目使用随机生成的解。

```r
# xnew has two already known solutions:
xnew <- x[1:2, ]
for (i in 1:nrow(xnew)) {
  if (any(apply(x, 1, identical, xnew[i, ]))) {
    warning("Duplicate is replaced by random solution.")
    control$designControl$replicates <- 1
    control$designControl$size <- 1
    xnew[i, ] <-
      designUniformRandom(, lower, upper, control$designControl)
  }
}
xnew
##          [,1]      [,2]
## [1,] 0.6704420 0.1762307
## [2,] 0.5094811 0.3023359
```

此外还执行类型检查，即优化器生成的所有非数值都进行舍入。])

*(S-17) 对已知点使用 OCBA。* 如果 OCBA 与 noise 都设为 TRUE，则接下来调用 OCBA：函数 repeatsOCBA 返回一个向量，指定每个已知解应被重新评估（或复制）多少次。该函数可以花费 `control$OCBABudget` 的额外评估预算。repeatsOCBA 建议的解被添加到新的 x 候选集 xnew 中。由于 OCBA 计算方差的估计，它基于已评估的解及其函数值，即 x 与 y 值。

*程序代码：步骤 (S-17)*：

```r
## (S-17) OCBA:
if (control$noise & control$OCBA) {
  xnew <- rbind(xnew, repeatsOCBA(
    x, y[, 1, drop = FALSE], control$OCBABudget
  ))
}
```

#note(title: "背景：最优计算预算分配", [
如果目标函数有噪声，OCBA 是解决“一般排序与选择问题”的非常高效的解（Chen，2010；Bartz-Beielstein 等，2011）。它以不均匀的方式分配函数评估，以识别最佳解并降低总优化成本。

#defn("4.1", "定理（OCBA）", [给定总优化样本数 $N$ 要分配给 $k$ 个相互竞争的候选解，其性能分别由均值为 $overline(y)_i$（$i = 1, 2, ..., k$）、方差有限的随机变量刻画。当 $N -> infinity$ 时，当
#eqn("4.1", [$ N_i / N_j = ((sigma_i \/ delta_(b,i)) / (sigma_j \/ delta_(b,j)))^2, quad i, j in {1, 2, ..., k}, quad i != j != b, $])
且
#eqn("4.2", [$ N_b = sigma_b sqrt(sum_(i=1, i != b)^k (N_i^2) / (sigma_i^2)), $])
时，近似正确选择概率（APCS）可以渐近最大化，其中 $N_i$ 是分配给解 $i$ 的重复次数，$delta_(b,i) = overline(y)_b - overline(y)_i$，且 $overline(y)_b <= min_(i != b) overline(y)_i$（Chen，2010）。])])

*(S-18) 评估新解。* 为避免超出由 `control$funEvals` 指定的目标函数评估预算，会执行检查。候选解传给函数 objectiveFunctionEvaluation，它在函数 fun 上计算关联的目标函数值 ynew。

*(S-19) 插补。* 由于候选解的评估可能产生无穷 Inf 或非数 NaN 的 ynew 值，因此调用处理非数值的函数 imputeY。

*(S-20) 更新计数器与日志数据。* 接下来更新计数器 count 以及关于代理 $S$ 上函数值的信息 ySurr。计算进展并准备进展图结束了主循环。主循环的最后一步整理列表 return，并将其返回给函数 spot。

*(S-21) while 循环后的报告。* while 循环结束后，整理结果。有些目标函数返回多个值（多目标优化 MOO），相应值存为 logInfo，因为默认的 spot 函数只使用一个目标函数值。该机制使 spot 能处理 MOO 问题。变换后参数的值存为 xt。对有噪声优化重要的是以下特性：OCBA 可用于选择最佳值。函数 ocbaRanking 计算最佳 x 与 y 值，即 xBestOcba 与 yBestOcba。yBestOcba 是对应 x 参数设置 xBestOcba 的均值。

*程序代码：步骤 (S-18) 至 (S-22)*：

```r
## (S-18) Evaluate xnew:
ynew <- tryCatch(
  expr = {
    objectiveFunctionEvaluation(
      x = x, xnew = xnew, fun = fun, control = control
    )
  },
  error = function(e) {
    if (!is.null(control$yImputation$handleNAsMethod)) {
      n <- nrow(xnew)
      m <- ncol(y)
      return(matrix(rep(NA, m * n), nrow = n))
    }
  }
)

## (S-19) Impute:
colnames(xnew) <- colnames(x)
x <- rbind(x, xnew)
y <- rbind(y, ynew)
if (!is.null(control$yImputation$handleNAsMethod)) {
  y <- imputeY(x = x, y = y, control = control)
}

## (S-20) Update counter, logs, etc.:
ySurr <- c(ySurr, ySurrNew)
count <- count + nrow(ynew)
indexBest <- which.min(y[, 1, drop = FALSE])
ybestVec <- c(ybestVec, y[indexBest, 1, drop = FALSE])
## END while loop

## (S-21) Reporting after while loop in spotLoop
if (ncol(y) > 1) {
  logInfo <- y[, -1, drop = FALSE]
} else {
  logInfo <- NA
}
if (length(control$transformFun) > 0) {
  xt <- transformX(xNat = x, fn = control$transformFun)
} else {
  xt <- NA
}

# (S-22) OCBA-best selection:
if (control$noise & control$OCBA) {
  ocbaRes <- ocbaRanking(
    x = x, y = y, fun = fun, control = control
  )
  control$xBestOcba <- ocbaRes[1, 1:(ncol(ocbaRes) - 1)]
  control$yBestOcba <- ocbaRes[1, ncol(ocbaRes)]
}
# Compile results in spotLoop
result <- list(
  xbest = x[indexBest, , drop = FALSE],
  ybest = y[indexBest, 1, drop = FALSE],
  xBestOcba = matrix(control$xBestOcba, ncol = length(lower)),
  yBestOcba = matrix(control$yBestOcba, ncol = length(lower)),
  x = x, xt = xt, y = y[, 1, drop = FALSE],
  logInfo = logInfo, count = count,
  msg = "budget exhausted", modelFit = modelFit,
  ybestVec = ybestVec, ySurr = ySurr
)
## END spotLoop()
```

函数 spotLoop 到此结束，随后执行主函数 spot 的最后步骤，下一节对此总结。

#tab("4.6", [spot：返回参数。], {
  set text(size: 7.8pt)
  set par(first-line-indent: 0pt, leading: 0.6em, spacing: 0pt)
  let rows = (
    ([xbest], [matrix], [最佳 x 值]),
    ([ybest], [matrix], [最佳 y 值]),
    ([xBestOcba], [matrix], [最佳 x 值]),
    ([yBestOcba], [matrix], [最佳 y 值]),
    ([x], [matrix], [x 值]),
    ([xt], [matrix], [变换后的 x 值]),
    ([y], [matrix], [y 值]),
    ([logInfo], [matrix], [附加 y 信息，也包括多目标值]),
    ([count], [integer], [函数评估次数]),
    ([msg], [character], [关于优化的信息]),
    ([modelFit], [—], [拟合的代理模型]),
    ([yBestVec], [matrix], [最佳 y 值的历史]),
    ([ySurr], [matrix], [代理上的 y 值]),
    ([control], [list], [控制参数]),
  )
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.55em,
    row-gutter: 1.5pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*值，类型*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

=== 4.5.5　最后步骤

为了利用主循环中用 spotLoop 在 SMBO 期间确定的、来自代理 $S$ 的最佳解所在区域，SPOT 允许一个局部优化步骤。如果 `control$directOptControl$funEvals` 大于零，则启动该优化。如果代理给出的最佳解 xbest 满足不等式约束，则把它作为局部优化器 `control$directOpt` 的局部优化起点。例如，可以使用 `directOpt = optimNLOPTR` 或 `directOpt = optimLBFGSB`。

直接优化的结果将追加到基于 SMBO 的 x 与 y 值矩阵中。SPOT 以列表形式返回所收集的信息（表 4.6）。由于 SPOT 注重可靠性与可复现性，它并不是最快的算法。

== 4.6　Kriging

这里介绍基于 Kriging 的代理优化的基本要素，如插值、期望改进与回归。介绍遵循 Forrester 等人（2008a）所述的方法。

=== 4.6.1　Kriging 模型

考虑来自 $n$ 个位置的样本数据 $X$ 与 $y$，它们以矩阵形式给出：$X$ 是 $(n times k)$ 矩阵，其中 $k$ 表示问题维数，$y$ 是 $(n times 1)$ 向量。观测响应 $y$ 被视为来自一个随机过程，记为

#ceq[$ vec(Y(x^((1))), dots, Y(x^((n))))^T. $]

这组随机向量（也称为“随机场”）的均值为 $1 mu$，是一个 $(n times 1)$ 向量。随机向量之间通过基函数表达式相关：

#ceq[$ "Cor" [Y(x^((i))), Y(x^((l)))] = exp(-sum_(j=1)^k theta_j |x_j^((i)) - x_j^((l))|^(p_j)). $]

观测样本数据的 $(n times n)$ 相关矩阵为

#eqn("4.3", [$ Psi = mat("Cor"[Y(x^((1))), Y(x^((1)))], dots, "Cor"[Y(x^((1))), Y(x^((n)))]; dots.v, dots.down, dots.v; "Cor"[Y(x^((n))), Y(x^((1)))], dots, "Cor"[Y(x^((n))), Y(x^((n)))]). $])

注意：相关性取决于样本点之间的绝对距离 $|x_j^((n)) - x_j^((n))|$ 以及参数 $p_j$ 与 $theta_j$。

为估计 $theta$ 与 $p$ 的值，选择它们使 $y$ 的似然最大，可表示为

#ceq[$ L(Y(x^((1))), ..., Y(x^((n))) | mu, sigma) = 1/((2 pi sigma)^(n\/2)) exp(-(sum_(j=1)^n (Y^((j)) - mu)^2) / (2 sigma^2)), $]

用样本数据可表示为

#ceq[$ L(Y(x^((1))), ..., Y(x^((n))) | mu, sigma) = 1/((2 pi sigma)^(n\/2) |Psi|^(1\/2)) exp(-((y - 1 mu)^T Psi^(-1) (y - 1 mu)) / (2 sigma^2)), $]

并写成对数似然：

#eqn("4.4", [$ ln(L) = -n/2 ln(2 pi sigma) - 1/2 ln |Psi| - ((y - 1 mu)^T Psi^(-1) (y - 1 mu)) / (2 sigma^2). $])

对 $mu$ 与 $sigma$ 求导并优化对数似然，得到

#eqn("4.5", [$ hat(mu) = (1^T Psi^(-1) y) / (1^T Psi^(-1) 1) $])

以及

#eqn("4.6", [$ hat(sigma) = ((y - 1 mu)^T Psi^(-1) (y - 1 mu)) / n. $])

把 (4.5) 与 (4.6) 代入 (4.4)，得到集中对数似然：

#eqn("4.7", [$ ln(L) = -n/2 ln(hat(sigma)) - 1/2 ln |Psi|. $])

注意：为使 $ln(L)$ 最大，$theta$ 与 $p$ 的最优值通过数值方式确定，因为 (4.7) 不可微。

=== 4.6.2　Kriging 预测

对于在 $x$ 处的新预测 $hat(y)$，选择 $hat(y)$ 的值，使得在给定相关参数 $theta$ 与 $p$ 时，样本数据 $X$ 与预测的似然最大。观测数据 $y$ 用新预测 $hat(y)$ 增广，得到增广向量 $tilde(y) = (y^T, hat(y))^T$。观测数据与新预测之间的相关向量定义为

#ceq[$ psi = vec("Cor"[Y(x^((1))), Y(x)], dots, "Cor"[Y(x^((n))), Y(x)])^T = vec(psi^((1)), dots, psi^((n)))^T. $]

增广相关矩阵构造为

#ceq[$ tilde(Psi) = mat(Psi, psi; psi^T, 1). $]

与 (4.4) 类似，增广数据的对数似然为

#eqn("4.8", [$ ln(L) = -n/2 ln(2 pi) - n/2 ln(hat(sigma)^2) - 1/2 ln |hat(Psi)| - ((tilde(y) - 1 hat(mu))^T tilde(Psi)^(-1) (tilde(y) - 1 hat(mu))) / (2 hat(sigma)^2). $])

$hat(y)$ 的 MLE 可计算为

#eqn("4.9", [$ hat(y)(x) = hat(mu) + psi^T tilde(Psi)^(-1) (y - 1 hat(mu)). $])

方程 (4.9) 揭示了 Kriging 预测器的两个重要性质。

- 基函数影响向量 $psi$，它包含新点 $x$ 与观测位置之间的 $n$ 个相关性。来自 $n$ 个基函数的值以权重 $w = tilde(Psi)^((-1))(y - 1 hat(mu))$ 加到均值基项 $mu$ 上。
- 预测插值样本数据。当计算第 $i$ 个样本点 $x^((i))$ 处的预测时，$Psi^(-1)$ 的第 $i$ 列是 $psi$，而 $psi^T Psi^(-1)$ 是第 $i$ 个单位向量。因此 $hat(y)(x^((i))) = y^((i))$。

=== 4.6.3　期望改进

EI 是基于误差的探索准则，它使用 Kriging 预测的 MSE。MSE 计算为

#ceq[$ s^2 (x) = sigma^2 (1 - psi^T Psi^(-1) psi + ((1 - 1^T Psi^(-1) psi)^2) / (1^T Psi^(-1) 1)). $]

这里，在样本点处 $s^2 (x) = 0$；在贝叶斯设定中最后一项省略。

由于 EI 扩展了改进概率（Probability of Improvement，PI），先描述 PI。令 $y_min$ 表示迄今观测到的最佳值，并把 $hat(y)(x)$ 视为随机变量的实现。那么改进 $I = y_min - Y(x)$ 的概率可计算为

#ceq[$ P(I(x)) = 1/2 (1 + "erf"((y_min - hat(y)(x)) / (hat(s) sqrt(2)))). $]

EI 计算的不是出现某种改进的概率，而是期望改进的量。使用这一期望的理由是：如果改进的幅度很小，即使改进的概率很高，我们也不太感兴趣。EI 定义如下。

#defn("4.3", "期望改进", [
#eqn("4.10", [$ E(I(x)) = cases((y_min - hat(y)(x)) Phi((y_min - hat(y)(x)) / (hat(s)(x))) + hat(s)(x) phi((y_min - hat(y)(x)) / (hat(s)(x))) & "若" hat(s) > 0, 0 & "若" hat(s) = 0) , $])
其中 $Phi(dot)$ 与 $phi(dot)$ 分别为累积分布函数（CDF）与概率分布函数（PDF）。])

EI 的具体计算公式为

#eqn("4.11", [$ E(I(x)) = (y_min - hat(y)(x)) 1/2 (1 + "erf"((y_min - hat(Y)(x)) / (hat(s) sqrt(2)))) + hat(s) 1/sqrt(2 pi) exp(-(y_min - hat(y)(x))^2 / (2 hat(s)^2)). $])

=== 4.6.4　噪声数据下的填充准则

EI 填充准则是在真实底层函数确定、光滑且连续的假设下建立的。在确定性设定中，Kriging 预测器应当插值数据。噪声会使建模过程复杂化：预测可能变得不稳定，因为远离观测数据的区域有很高的 MSE。因此，应当放弃插值性质以过滤噪声。在 $Psi$ 的对角线上加入回归常数 $lambda$，使用 $Psi + lambda I$。此时 $Psi + lambda I$ 不再包含 $psi$ 作为列，数据也不被插值。与插值 Kriging 相同的推导方法（式 (4.9)）可用于回归 Kriging。回归 Kriging 预测为

#ceq[$ hat(y)_r (x) = hat(mu)_r + psi^T (Psi + lambda I)^(-1) (y - 1 hat(mu)_r), $]

其中

#ceq[$ hat(mu)_r = (1^T (Psi + lambda I)^(-1) y) / (1^T (Psi + lambda I)^(-1) 1). $]

包含回归常数 $lambda$ 后，下面的方程可以计算噪声数据下 Kriging 回归模型的误差估计：

#eqn("4.12", [$ hat(s)_r^2 (x) = hat(sigma)_r^2 (1 + lambda - psi^T (Psi + lambda I)^(-1) psi + ((1 - 1^T (Psi + lambda I)^(-1) psi)^2) / (1^T (Psi + lambda I)^(-1) 1)), $])

其中

#ceq[$ hat(sigma)_r^2 = ((y - 1 hat(mu)_r)^T (Psi + lambda I)^(-1) (y - 1 hat(mu)_r)) / n. $]

注意：式 (4.12) 包含与数据中噪声关联的误差。所有区域都有非零误差，导致所有区域都有非零 EI。因此可能发生重采样。如果重复评估产生不同结果，重采样可能有用。尽管重采样的可能性会破坏向全局最优的收敛，但在有噪声数据的优化中，重采样可以是一个期望的特性。在确定性设定中，重采样是不受欢迎的特性，因为对同一点的新评估不提供额外信息，并可能使优化过程停滞。

重插值可用于从模型中消除由数据噪声引起的误差。重插值把估计误差建立在回归模型在样本位置预测点的插值之上。其过程如下：使用

#ceq[$ hat(y)_r = 1 hat(mu) + (Psi + lambda I)^(-1) (y - 1 hat(mu)) $]

计算样本位置处的 Kriging 回归值。该向量可代入式 (4.9)，再代入 (4.6)，得到

#ceq[$ hat(sigma)_(r i)^2 = ((y - 1 hat(mu))^T (Psi + lambda I)^(-1) (Psi + lambda I)^(-1) (y - 1 hat(mu))) / n. $]

使用插值 Kriging 误差估计 (4.12)，重插值误差估计为

#ceq[$ hat(s)_(r i)^2 (x) = hat(sigma)_(r i)^2 (1 - psi^T Psi^(-1) psi + ((1 - 1^T (Psi + lambda I)^(-1) psi)^2) / (1^T (Psi + lambda I)^(-1) 1)). $]

=== 4.6.5　spot 的主力：Kriging

本节解释 SPOT 中函数 buildKriging 的实现。

*(K-1) 设置参数。* buildKriging 使用表 4.7 所示的参数。它返回一个类为 kriging 的对象，本质上是一个列表，包含模型所需的选项与找到的参数，必须传给该类的 predict 方法。

*程序代码：步骤 (K-1)*：

```r
buildKriging <- function(x, y, control = list()) {
  ## (K-1) Set Parameters
  k <- ncol(x) # dimension
  n <- nrow(x) # number of observations
  con <- list(
    thetaLower = 1e-4, thetaUpper = 1e2,
    types = rep("numeric", k),
    algTheta = optimDE, budgetAlgTheta = 200,
    optimizeP = FALSE, useLambda = TRUE,
    lambdaLower = -6, lambdaUpper = 0,
    startTheta = NULL, reinterpolate = TRUE,
    target = "y"
  )
  fit <- control
  fit$x <- x
  fit$y <- y
  LowerTheta <- rep(1, k) * log10(fit$thetaLower)
  UpperTheta <- rep(1, k) * log10(fit$thetaUpper)
```

#tab("4.7", [buildKriging：除设计矩阵 x 及相应观测 y 之外，函数还接受包含下表参数的列表。], {
  set text(size: 7.4pt)
  set par(first-line-indent: 0pt, leading: 0.57em, spacing: 0pt)
  let rows = (
    ([types], [character vector], [给出每个变量数据类型的字符向量。除 factor 之外都按数值处理；factor（分类）变量将使用汉明距离]),
    ([thetaLower], [1e-4，数值], [theta 的下界]),
    ([thetaUpper], [1e2], [theta 的上界]),
    ([algTheta], [optimDE，函数], [通过 MLE 寻找 theta 的算法]),
    ([budgetAlgTheta], [200，整数], [算法 algTheta 的预算。该值将乘以待优化模型参数向量的长度]),
    ([optimizeP], [FALSE，逻辑], [指定是否优化指数（p）；否则设为二]),
    ([useLambda], [TRUE，逻辑], [是否使用正则化常数 lambda（块金效应）]),
    ([lambdaLower], [-6，数值], [$log_10(lambda)$ 的下界]),
    ([lambdaUpper], [0，数值], [$log_10(lambda)$ 的上界]),
    ([startTheta], [NULL，数值], [theta 优化的可选起始值]),
    ([reinterpolate], [TRUE，逻辑], [是否执行重插值]),
    ([target], ["y"，字符向量], [预测值。每个元素指定要预测的值，例如 "y" 表示均值，"s" 表示标准差，"ei" 表示 EI]),
  )
  table(
    columns: (auto, auto, 1fr),
    stroke: none,
    column-gutter: 0.45em,
    row-gutter: 1.2pt,
    align: (left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*参数*], [*值，类型*], [*说明*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c)) => (a, b, c)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

*(K-2) 归一化。* 函数 normalizeMatrix 用于归一化数据，即 $(n, k)$ 矩阵 $X$ 的每一列取值在零到一的范围内。

*程序代码：步骤 (K-2)*：

```r
## (K-2) Normalize input data
fit$normalizeymin <- 0
fit$normalizeymax <- 1
res <- normalizeMatrix(fit$x, ymin, ymax)
fit$scaledx <- res$y
fit$normalizexmin <- res$xmin
fit$normalizexmax <- res$xmax
```

*(K-3) 相关矩阵。* 准备相关矩阵 $Psi$（式 (4.3)）与优化的起点。确定距离矩阵。$(k, n^2)$ 矩阵 $A$ 的第 $i$ 行包含第 $i$ 列（维度）元素之间的距离。$A(1, 1)$ 是第一个维度中第一个元素到自身的距离，$A(1, 2)$ 是第一个维度中第一个元素到第二个元素的距离，$A(1, n + 1)$ 是第一个维度中第二个元素到第一个元素的距离，依此类推。

*程序代码：步骤 (K-3)*：

```r
## (K-3) Prepare distance/correlation matrix
A <- matrix(0, k, n * n)
for (i in 1:k) {
  if (control$types[i] != "factor") {
    A[i, ] <-
      as.numeric(as.matrix(dist(fit$scaledx[, i]))) # euclidean distance
  } else {
    tmp <-
      outer(fit$scaledx[, i], fit$scaledx[, i], "!=") # hamming distance
    class(tmp) <- "numeric"
    A[i, ] <- tmp
  }
}
```

*(K-4) 准备起点。*

*(K-4.1) $theta$。* 确定 $theta$ 优化的起点。若未指定显式起点，则选择

#eqn("4.13", [$ theta_0 = n / (100 k). $])

*(K-4.2) $p$。* 参数 optimizeP 决定是否优化 $p$。在后一种情况下设 $p = 2$，并对矩阵 $A$ 平方。否则，$p$ 优化的起点选为 $p_0 = 1.9$，搜索区间设为 $[0.01, 2]$。

*(K-4.3) 块金。* 若应纳入块金效应，则 $lambda$ 优化的起点设为

#eqn("4.14", [$ lambda_0 = (lambda_"lower" + lambda_"upper") / 2. $])

*(K-4.4) 惩罚。* 惩罚值设为

#eqn("4.15", [$ phi = n times log("Var"(y)) + 1"e"4. $])

注意：该惩罚值不应是硬常数。似然的尺度，即 $n times log("SigmaSqr") + ln |Psi|$，至少依赖于 $log("Var"(y))$ 与样本数。因此，样本数很大时，可能出现惩罚低于大多数有效参数化的似然的情况。建议的惩罚因此为 $phi = n times log("Var"(y)) + 1"e"4$。目前，该惩罚在 buildKriging 函数调用 krigingLikelihood 时设置。

*程序代码：步骤 (K-4)*：

```r
## (K-4) Prepare starting points, search bounds and penalty value
## for MLE optimization
## 4.1 theta
x1 <- rep(n / (100 * k), k) # start point for theta
## 4.2 p
LowerTheta <- c(LowerTheta, rep(1, k) * 0.01)
UpperTheta <- c(UpperTheta, rep(1, k) * 2)
x3 <- rep(1, k) * 1.9 # start values for p
x0 <- c(x1, x3)
## 4.3 lambda
# start value for lambda:
x2 <- (fit$lambdaUpper + fit$lambdaLower) / 2
x0 <- c(x0, x2) # append regression constant lambda (nugget)
LowerTheta <- c(LowerTheta, fit$lambdaLower)
UpperTheta <- c(UpperTheta, fit$lambdaUpper)
x0 <- matrix(x0, 1) # matrix with one row
opts <- list(funEvals = fit$budgetAlgTheta * ncol(x0))
## 4.4 penalty
penval <- n * log(var(y)) + 1e4
```

*(K-5) 目标函数。* 本步骤定义用于 MLE 优化器 algTheta 的目标函数 fitFun。

*(K-6) krigingLikelihood。* 调用函数 krigingLikelihood，见第 4.6.6 节。

*程序代码：步骤 (K-5) 与 (K-6)*：

```r
## (K-5) MLE objective function
fitFun <-
  function(x, fX, fy, optimizeP, useLambda, penval) {
    krigingLikelihood(x, fX, fy, optimizeP, useLambda, penval)$NegLnLike
  }
## (K-6) See krigingLikelihood
```

*(K-7) 用 fitFun 执行优化。* 优化器如下调用：

*程序代码：步骤 (K-7)*：

```r
## (K-7) MLE optimization
res <- fit$algTheta(
  x = x0,
  fun =
    function(x, fX, fy, optimizeP, useLambda, penval) {
      apply(x, 1, fitFun, fX, fy, optimizeP, useLambda, penval)
    },
  lower = LowerTheta, upper = UpperTheta, control = opts,
  fX = A, fy = fit$y, optimizeP = fit$optimizeP,
  useLambda = fit$useLambda, penval = penval
)
```

*(K-8) 整理结果。* 优化运行返回的值存于列表 res，加入到指定 kriging 类对象的列表 fit 中。列表 fit 包含以下优化值：$theta^(*)$ 存为 Theta，$10^(theta^(*))$ 存为 dmodeltheta，$p^(*)$ 存为 P，$lambda^(*)$ 存为 Lambda，$10^(lambda^(*))$ 存为 dmodellambda。

*程序代码：步骤 (K-8)*：

```r
## (K-8) Compile results from MLE optimization (to fit object)
Params <- res$xbest
nevals <- as.numeric(res$count[[1]])
fit$Theta <- Params[1:k]
fit$dmodeltheta <- 10^Params[1:k]
fit$P <- Params[(k + 1):(2 * k)]
fit$Lambda <- Params[length(Params)]
fit$dmodellambda <- 10^Params[length(Params)]
```

*(K-9) 用结果确定似然与最佳参数。* 用这些优化值 $theta^(*)$、$p^(*)$ 与 $lambda^(*)$ 调用函数 krigingLikelihood，以确定用于拟合 Kriging 模型的值。

*程序代码：步骤 (K-9)*：

```r
## (K-9) Evaluate with optimized parameters
res <-
  krigingLikelihood(
    c(fit$Theta, fit$P, fit$Lambda), A, fit$y,
    fit$optimizeP, fit$useLambda
  )
```

*(K-10) 整理拟合对象。* 此次调用 krigingLikelihood 的返回值加入 fit 对象。

*程序代码：步骤 (K-10)*：

```r
## (K-10) Add results from MLE evaluation to fit object
fit$yonemu <- res$yonemu
fit$ssq <- as.numeric(res$ssq)
fit$mu <- res$mu
fit$Psi <- res$Psi
fit$Psinv <- res$Psinv
fit$nevals <- nevals
fit$like <- res$NegLnLike
fit$returnCrossCor <- FALSE
```

*(K-11) 计算目标函数均值。* 除 MLE 优化结果之外，还计算最佳 x 值处（$y_min$）的目标函数均值，并作为 min 存入列表 fit。该值用于 EI 计算。此时拟合已完成，可用于预测。

=== 4.6.6　krigingLikelihood

步骤：用 krigingLikelihood 进行 MLE 优化。目标函数接受以下参数：x，包含参数 $log_10(theta)$、$log_10(lambda)$ 与 $p$ 的向量；AX，由 buildKriging 从样本位置构造的三维数组；Ay，样本位置处的观测向量；optimizeP，逻辑值，指定是否优化参数 $p$（指数）或固定为二；useLambda，逻辑值，指定是否使用块金；penval，惩罚值，影响对无效相关矩阵或配置返回的值。函数 krigingLikelihood 执行以下计算：更新 $theta$ 与 $lambda$ 值：

#eqn("4.16", [$ theta_j = 10^(theta_j^0) quad (j = 1, ..., n) $])
#eqn("4.17", [$ lambda = 10^(lambda) $])
#eqn("4.18", [$ A X[j, ] = |(A X)_j|^p quad (j = 1, ..., n) $])

*(L-1) 起点。*

*(L-2) 相关矩阵 $Psi$。* 可以计算矩阵 $Psi$。若 `useLambda == TRUE`，则加上块金效应 $lambda$。

*(L-3) Cholesky 分解。* 由于 $Psi > 0$，计算其 Cholesky 分解。

*(L-4) 行列式。* 计算 $Psi$ 行列式的自然对数 LnDetPsi，因为它在数值上更可靠，并且比使用 det 或 determinant 更快。

*(L-5) 矩阵求逆、均值、误差与似然。* 使用 chol2inv，可以计算以下值：$ln(L)$（式 (4.7)）、$hat(mu)$（式 (4.5)）与 $hat(sigma)$（式 (4.6)）。连同矩阵 $Psi$ 与 $Psi^(-1)$ 以及向量 $1 mu$，这些值组合成一个列表，由函数 krigingLikelihood 返回。

下面的代码说明了 krigingLikelihood 的主要组成部分。

*程序代码：krigingLikelihood 函数*：

#raw(read("../code/krigingLikelihood.r"), lang: "r", block: true)

=== 4.6.7　预测

R 包 spot 中的 buildKriging 函数提供两种 Kriging 预测器：带重插值与不带重插值的预测。这里介绍重插值，因为它避免了可能造成全局收敛不良的错误近似。重插值把估计误差的计算建立在回归模型在样本位置预测点的插值之上，见 Forrester 等人（2008a）。

函数 predictKrigingReinterpolation 需要两个参数：(i) object，类为 kriging 的 Kriging 模型（设置与参数）；(ii) newdata，要预测的设计矩阵。

函数 normalizeMatrix2 用于归一化数据。它利用 Kriging 模型构建阶段所做的归一化信息，即 normalizexmin 与 normalizexmax，以确保已知数据与新数据的相同缩放。此外，从 Kriging 模型中提取以下优化参数：scaledx、dmodeltheta、dmodellambda、Psi、Psinv、mu 与 yonemu。

对于重插值，计算模型中排除噪声引起误差后的误差。进行以下修改：

#raw(read("../code/krigingPredict.r"), lang: "r", block: true)

$hat(y)$ 的 MLE 为

#eqn("4.19", [$ hat(y)(x) = hat(mu) + psi^T tilde(Psi)^(-1) (y - 1 hat(mu)). $])

这是 Forrester 等人（2008a）中的式 (2.40)。根据参数 target 的设置，返回 y 与 s，或 y、s 与 ei。

== 4.7　程序代码

下面展示一次完整的 spot 运行。为提高可读性，只执行一次 spotLoop 迭代。

*程序代码：spot 运行*：

#raw(read("../code/spot-run.r"), lang: "r", block: true)

一次 spotLoop 的结果保存在变量 result 中。

#block(width: 100%, above: 10pt, below: 8pt, {
  set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.35em)
  set text(size: 8.4pt, fill: luma(60))
  [开放获取　本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权。]
})
