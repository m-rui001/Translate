#import "../template.typ": *
#import "../cetz_ch3.typ": *

// ============================================================
//  第 3 章  基于重采样的性能估计面临的挑战
// ============================================================

#chapter-head(3, [基于重采样的性能估计面临的挑战], [Challenges in Resampling-Based Performance Estimation])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *汉娜·舒尔茨—金佩尔*（Hannah Schulz-Kümpel）· *塞巴斯蒂安·菲舍尔*（Sebastian Fischer）\
    慕尼黑大学统计系，德国慕尼黑；电子邮箱：hannah.kuempel\@stat.uni-muenchen.de；sebastian.fischer\@stat.uni-muenchen.de \
    *安娜—洛尔·布莱斯泰*（Anne-Laure Boulesteix）· *罗曼·霍农*（Roman Hornung）\
    慕尼黑大学医学院医学信息处理、生物计量与流行病学研究所，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑；电子邮箱：boulesteix\@ibe.med.uni-muenchen.de；hornung\@ibe.med.uni-muenchen.de
  ]
]

== 3.1　泛化误差

=== 3.1.1　泛化误差的两种变体：定义与解释

在官方统计中，确保透明度、记录假设并传达统计发现的不确定性至关重要。这些做法不仅对于准确解释结果必不可少，也有助于增强对数据以及负责生产数据的机构的信任。尤其鉴于机器学习模型日益复杂，这种透明度对于政策制定者、研究人员和公众作出知情决策是必要的。在此背景下，评估模型性能（尤其是在新的、未见过的数据上）的量是重要工具。就未观测数据上的模型性能进行推断，最先进的方法是使用重采样技术，其具体细节将在第 3.1.2 节描述。

在本章中，我们探讨泛化误差的概念，它是在对可用数据进行重采样的基础上，评估机器学习模型在未见数据上表现的关键指标。更准确地说，“泛化误差”（GE）一词是两个非常相似的量的统称，它们揭示模型预期在新的、未见实例上的表现如何，从而提供衡量模型在现实场景中可靠性与预测能力的关键度量。

具体而言，对于在含有 $n$ 个观测的数据 $cal(D)$ 上拟合模型所得的预测函数 $hat(f)_(cal(D))$，泛化误差通常（参见 Bates et al. 2024 与 Schulz-Kümpel et al. 2025）指以下两个量之一：

#eqn("3.1")[$ cal(R)_P (hat(f)_(cal(D))) = EE[L(bold(y)^*, hat(f)_(cal(D))(bold(x)^*)) | cal(D)] $]

#eqn("3.2")[$ EE[cal(R)_P (hat(f)_(cal(D)))] = EE_(cal(D))[EE[L(bold(y)^*, hat(f)_(cal(D))(bold(x)^*)) | cal(D)]], $]

其中 $L$ 表示某个损失函数，$(bold(y)^*, bold(x)^*)$ 是从与 $cal(D)$ 中观测相同的分布中抽取的一个新的、未见的数据点。

我们将式（3.1）与式（3.2）分别称为*风险*（$cal(R)_P (hat(f)_(cal(D)))$）与*期望风险*（$EE[cal(R)_P (hat(f)_(cal(D)))]$）。

*泛化误差量的解释*

一般而言，可以说泛化误差量化了期望损失，即对一个新的、未见数据点，观测与模型预测之间距离的某种度量。不过，更准确的说法是对（期望）风险的如下不同解释；另见 Schulz-Kümpel et al. (2025) 的注 1。

#bullet-list(
  [风险 $cal(R)_P (hat(f)_(cal(D)))$ 揭示一个在特定数据 $cal(D)$ 上拟合的特定模型，平均而言在预测来自与 $cal(D)$ 相同数据生成过程的数据时有多合适。],
  [与此同时，期望风险 $EE[cal(R)_P (hat(f)_(cal(D)))]$ 更一般地揭示：使用某种算法在大小为 $n$ 的数据上拟合得到的模型，平均而言在预测来自同一数据生成过程的数据时有多合适。因此，它可以被解释为揭示某种算法对某类数据的适用性。]
)

当然，要对定义中包含未观测数据点的量进行推断，在只有一个数据集的情况下，实践中必须生成拟合模型的预测与相应的（未必用于拟合该模型的）观测之间的损失观测。如前所述，这通过重采样可用数据集并反复重新拟合模型来实现。第 3.1.2 节将详细解释这一过程及其带来的复杂性。

=== 3.1.2　通过重采样对泛化误差进行推断

对泛化误差进行推断的最先进方法是利用重采样，它指各种反复生成训练集与测试集配对的技术。这使得可以对每个训练集反复应用模型拟合算法，并在相应测试集上评估所得模型。下表概述了最常见的重采样技术。

由于对泛化误差进行推断（尤其是在构造置信区间时）存在固有挑战，文献中提出了许多其他重采样方法（Jiang et al. 2008; Nadeau and Bengio 2003; Bates et al. 2024; Noma et al. 2021; Dietterich 1998）。这些方法在很大程度上是表 3.1 所述方法的组合与修改。更全面的概述请读者参阅 Schulz-Kümpel et al. (2025)。

#tab("3.1", [常见的重采样技术], {
  set text(size: 8.6pt)
  set par(leading: 0.68em)
  table(
    columns: (1.45fr, 0.7fr, 2.25fr, 1.35fr),
    align: (left, center, left, left),
    stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(40), bottom: 0.6pt + luma(40)) } else { (bottom: 0.35pt + luma(200)) },
    inset: (x: 5pt, y: 2.8pt),
    table.header([*重采样方法*], [*重拟合次数*], [*说明*], [*参考文献*]),
    [留出法（Holdout）], [1], [数据 $cal(D)$ 仅被划分一次，分为 $cal(D)_"train"$ 与 $cal(D)_"test"$], [James et al. (2021), 第 5.1.1 章],
    [子抽样（Subsampling）], [$K$], [把留出法过程重复 $K$ 次], [Shao and Wu (1989)，作为 delete-$d$ 刀切法],
    [交叉验证（CV）], [$K$], [数据 $cal(D)$ 被划分为 $K$ 折，每折大小为 $floor(n \/ K)$。每一折 $cal(D)_"test"^((i))$ 被用作一次测试集，其余各折用作训练数据 $cal(D)_"train"^((i))$], [James et al. (2021), 第 5.1.3 章],
    [留一交叉验证], [$n$], [采用 $K = n$ 的交叉验证], [James et al. (2021), 第 5.1.2 章],
    [自助法（Bootstrap）], [$R$], [有放回地抽取 $R$ 个大小为 $m$（通常 $m = n$）的数据集，把每个样本用作训练数据，并把相应的袋外数据用作测试集], [James et al. (2021), 第 5.2 章],
    [样本内（Insample）], [1], [把整个数据 $cal(D)$ 同时用作训练与测试数据], [],
  )
})

#fig("3.1", scale(104%, reflow: true, fig_3_1()), [五折交叉验证（CV）的可视化。灰色区域表示每个折的训练数据 $cal(D)_"train"^((i))$，$i = 1, 2, 3, 4, 5$，与各折中的测试数据（每行中显示为一个白色块）相对应])

让我们考察泛化误差常用的 $K$ 折交叉验证（CV）点估计，以说明此语境中基于重采样的推断。为便于阅读，图 3.1 给出了五折 CV 的可视化。

在这个例子中，给定独立同分布（i.i.d.）的原始数据 $cal(D)$，计算每个测试集中的每个观测与基于相应训练集拟合模型的相应预测之间的逐点损失，总共得到 $n$ 个逐点损失观测。对这些损失观测取算术平均，便给出点估计：

#eqn("3.3")[$ tilde("GE")^"(CV)" := 1/n sum_(i=1)^K sum_((x,y) in cal(D)_"test"^((i))) L(y, hat(f)_(cal(D)_"train"^((i)))(x)). $]

请注意，尽管式（3.3）常被用作任何泛化误差量的点估计，但从技术上看，它可能更适合作为大小为 $n(1 - 1/K)$ 的训练集上的平均风险的点估计，因为逐点损失的平均是在 $K$ 个在该大小数据上拟合的模型上取得的。

事实上，所有基于重采样的推断、因而所有对泛化误差的推断，都以某种方式受到以下因素影响：可用于训练的观测数量较少、算法被反复拟合，或两者兼有。此外，在重采样过程（如 $K$ 折 CV）中把同一批观测用于训练和测试，会导致逐点损失之间存在依赖关系。后一点尤其影响泛化误差置信区间（CI）的构造，即便原始观测来自 i.i.d. 设定；见第 3.2.2 节。

在非标准数据设定中——尤其是数据并非 i.i.d. 的设定——会出现另一种挑战。这里，标准重采样技术往往产生次优的、特别是*有偏的*泛化误差估计。在此类情况下，需要专门的重复采样技术，显式考虑预测模型将应用于的新数据与给定训练数据之间的关系。

接下来，第 3.2 节将更详细地讨论推导泛化误差置信区间这一复杂而重要的推断问题，并介绍当前文献中两种表现良好的方法。随后，第 3.3 节将讨论在不同非标准设定下对泛化误差进行点估计的专门重采样技术，其中大多数设定偏离了 i.i.d. 假设。

#keybox([本章其余部分的要点])[
  #num-list(
    [泛化误差（GE）是风险与期望风险的统称，是机器学习模型的重要性能指标，量化新的、未见数据点上观测与模型预测之间的期望损失。],
    [关于泛化误差的推断基于重采样方法。],
    [由于重采样可用数据会产生依赖结构，即使在 i.i.d. 数据设定中，推导（期望）风险的置信区间也很复杂。],
    [在 i.i.d. 数据设定中，泛化误差的点估计相对直接，但当数据并非 i.i.d. 时情况并非如此。]
  )
]

== 3.2　为泛化误差构造置信区间

本节探讨在独立同分布（i.i.d.）数据上拟合的模型之泛化误差的置信区间构造方法。在讨论置信区间在此语境中的重要性之后，我们讨论留出法和 $K$ 折 CV 等简单技术，它们提供基本但有用的估计。最后，我们介绍更先进的方法——校正重采样 t 法（Corrected Resampled-T）与保守 Z 法（Conservative-Z）——它们相对这些较简单的技术有所改进，并为从业者何时采用各种方法提供具体建议。

=== 3.2.1　泛化误差置信区间为何重要以及如何构造

泛化误差的点估计在评估机器学习模型性能方面起着核心作用，因为它们揭示模型对未来观测到的新数据进行预测的准确程度。然而，报告期望逐点损失的单个点估计——例如分类模型错误率为 5%——掩盖了这样一个事实：这个数字本身是不确定的。如果观测到略有不同的数据，可能会得到不同的估计。此外，当应用诸如 XGBoost（见 Chen et al. 2023）之类的随机模型时（其随机性来自超参数调优等来源），即便在同一数据上，也只有在设定固定随机种子的情况下，确切的点估计才可能复现。若没有对这种变异性的度量，就有对结果过度自信的风险——这在官方统计中尤其应当避免，因为基于模型的决策必须透明、可复现且统计上稳健；见第 3.2.1.2 节。

置信区间提供了一种解决方案，它量化泛化误差点估计周围的不确定性。我们不必声称模型的（期望）风险是 5%，而可以报告它以 95% 的置信度位于 3.8% 与 6.2% 之间。更准确地说，所报告的置信区间可以作如下解释：如果我们能把计算泛化误差点估计与置信区间的同一程序应用于 100 个与用于计算该置信区间的数据同样大小、来自同一分布的数据集，那么（平均而言）其中 95 个置信区间将覆盖真实的泛化误差。这样的区间传达了仅“做一次实验”（在我们的情形中，是把估计程序应用于唯一可用的数据集一次）所带来的固有不确定性。由此，它使更谨慎、更有依据的决策成为可能。

==== 3.2.1.1　什么是好的置信区间

如第 3.1 节所述，为泛化误差计算置信区间是一个复杂问题，文献中已提出许多不同程序。在第 3.2.3 节就哪些方法可普遍认为可靠给出建议时，这一评估基于以下三个性质。

*高覆盖概率*

显然，可靠的置信区间应当以所声明的置信水平（例如 95%）包含真实的（期望）风险。即便在当前常见模型无关方法所局限的 i.i.d. 数据经典设定内，一个关键点也是：给定方法能否在广泛的模型类别上保持准确的覆盖。可靠的置信区间应当覆盖不同模型类别（从简单线性回归到深度神经网络）的泛化误差，但只有少数方法能够为即便只有中等随机性（例如来自超参数调优）的机器学习模型提供稳定覆盖；见 Schulz-Kümpel et al. (2025)。

*较窄的宽度*

一般而言，极宽的置信区间可能表明对估计相应的高度不确定性。然而，一些计算泛化误差置信区间的方法通过过宽的置信区间实现高覆盖概率。当然，为可靠覆盖而接受更大的宽度一般是合理的——这类置信区间被称为保守的——但在覆盖与精度之间取得平衡至关重要。因此，以可靠的覆盖率产生总体较窄的置信区间，是任何所考虑方法都期望具备的性质。

*计算可行性*

当底层程序的计算效率不足以在实践中应用时，置信区间方法在覆盖与宽度方面的优异表现也不够。这在官方统计中尤其如此，因为复杂模型经常应用于大型数据集。由于计算泛化误差置信区间必须进行重采样，计算效率的驱动力在于一种方法需要多少次训练—测试划分，从而需要多少次重新拟合给定模型。

第 3.2.3 节将详述最初由 Nadeau and Bengio (2003) 提出的两种基于子抽样的置信区间方法，它们在前述三个指标上表现都很好。与此同时，Bates et al. (2024) 最近提出的嵌套交叉验证程序则是一个例子，它只在随机性较弱的模型类别上表现很好，至少在能达到实际计算效率的重采样规格下如此。

==== 3.2.1.2　质量报告中的置信区间

正如总体估计（例如无子女率与生活满意度）的不确定性量化在官方统计的质量报告中已很常见，定期把所应用任何模型的泛化误差置信区间纳入质量报告，是进一步提高透明度并传达在 i.i.d. 数据上训练模型之可靠性的极佳工具。除了传达单个模型性能的不确定性之外，报告此类置信区间还可以评估一种建模方法对长期常规收集数据的适用性，并比较不同模型对同一应用的适用性。

事实上，尽管本章聚焦于为单个模型在新数据上的期望损失构造置信区间，所讨论的所有方法也可以直接用于构造两个模型之间期望损失差异的置信区间。具体而言，对于参考模型 $hat(f)_(cal(D))^"ref"$ 与备选模型 $hat(f)_(cal(D))^"new"$，只需把式（3.1）与式（3.2）中的 $L(bold(y)^*, hat(f)_(cal(D))(bold(x)^*))$ 替换为 $L(bold(y)^*, hat(f)_(cal(D))^"new"(bold(x)^*)) - L(bold(y)^*, hat(f)_(cal(D))^"ref"(bold(x)^*))$ 即可实现。此时，包含 0 的置信区间将表明几乎没有证据显示这两个模型的性能存在显著差异。

最后，由于可用于计算泛化误差置信区间的方法多种多样，有必要记录具体使用了哪种方法、选择了哪个损失函数、采用了多少次重采样以及任何其他相关参数设定。这些规格的建议在第 3.2.3 节给出，最近已在 R 包 mlr3inferr 中实现；见 Fischer and Schulz-Kümpel (2025)。

=== 3.2.2　基本方法：留出法与 K 折交叉验证

一般而言，任何重采样方案都会自然地产生泛化误差的一个点估计，它就是在测试集上使用基于相应训练集的预测所计算的全部逐点损失的算术平均，如第 3.1.2 节所解释。下面定义只划分一次数据的留出法重采样与把数据划分为 $K$ 折的 $K$ 折 CV 的这种点估计（常见重采样方法的详细描述见表 3.1）：

#dmath[$ tilde("GE") := cases(
  1/n_"test" sum_((x,y) in cal(D)_"test") L(y, hat(f)_(cal(D)_"train")(x)) & "对留出法重采样",
  1/n sum_(i=1)^K sum_((x,y) in cal(D)_"test"^((i))) L(y, hat(f)_(cal(D)_"train"^((i)))(x)) & "对" K "折交叉验证重采样"
) $]

尽管这类点估计通常是其目标（近乎）无偏的估计，但要获得其方差的无偏估计却出了名地困难，甚至在理论上不可能；见 Bengio and Grandvalet (2004)。这一困难源于在不同测试集上计算的逐点损失之间的依赖关系；由于期望值的性质，这些依赖关系不影响点估计，却使方差估计显著复杂化。当然，在所有常见重采样方法中，只有留出法不受这种依赖关系影响，因为它只产生一个测试集；但它也有自身的缺点，详见下文。

无论如何，可以选择与点估计相同的思路来进行方差估计：把所有测试集上计算的逐点损失视为一个样本，并计算样本方差。这会得到置信区间，但其形式目标既不是风险也不是期望风险。不过，对留出法和 $K$ 折 CV 而言，这些目标与称为泛化误差的形式量目标足够接近，因此文献中已建议使用此类区间。具体而言，对留出法和 $K$ 折 CV 分别采用这一方法，得到如下方差估计：

#dmath[$ hat(sigma)^2 := cases(
  1/(n_"test" - 1) sum_((x,y) in cal(D)_"test") (L(y, hat(f)_(cal(D)_"train")(x)) - tilde("GE"))^2 & "对留出法重采样",
  1/n sum_(i=1)^K sum_((x,y) in cal(D)_"test"^((i))) (L(y, hat(f)_(cal(D)_"train"^((i)))(x)) - tilde("GE"))^2 & "对" K "折交叉验证重采样"
) $]

并产生如下形式的置信区间：

#eqn("3.4")[$ tilde("GE") plus.minus z_(1 - alpha/2) hat(sigma)/sqrt(N), $]

其中对留出法 $N$ 等于 $n_"test"$，对 $K$ 折 CV 则等于 $n$，而 $z_(1 - alpha/2)$ 表示正态分布的 $(1 - alpha/2)$ 分位数。

#fig("3.2", image("../figures/fig3.2.svg", width: 100%), [先进的、基于子抽样的置信区间方法的覆盖率，用 Schulz-Kümpel et al. (2025) 基准研究的一部分结果说明。更多结果见该文图 3。回归选用平方误差作为损失，分类选用 0–1 损失。水平黑线表示目标置信水平，其余线表示三种可能目标的平均覆盖率，并按模型类别着色。相应置信区间的中位宽度由底部条形表示；由于它们纯用于比较所描绘的置信区间方法，故未给出绝对值])

对留出法而言，与式（3.4）对应的形式目标量就是 $EE[L(bold(y)^*, hat(f)_(cal(D)_"train")(bold(x)^*)) | cal(D)_"train"]$：即以训练数据（而非整个数据集）为条件的风险。与此同时，对 $K$ 折 CV，Bayle et al. (2020) 已证明式（3.4）形式上覆盖的是 $K$ 折检验误差

#dmath[$ 1/n sum_(i=1)^K sum_((x,y) in cal(D)_"test"^((i))) EE[L(y, hat(f)_(cal(I), cal(D)_"test"^((i)))(x)) | cal(D)_"train"^((i))]. $]

在后一情形中，通过对以不同训练集为条件的风险取平均，绕开了测试集之间的依赖问题。

图 3.2 说明了关于这些基本置信区间方法的一个重要提醒：尽管它们的形式目标量在数学上与（期望）风险相似，但在实践中其数值可能相差很大。比较三种可能目标的覆盖率可以发现，至少对某些重采样规格而言，不同模型类别之间存在显著差异。

最先明显的一点是，当训练—测试划分为 90%:10%（即 9:1）时，留出法对大型数据能为形式目标量与泛化误差提供稳固的覆盖。然而，这种覆盖的代价是置信区间相对非常宽。此外，早已确立的是，留出法点估计的表现通常不如基于 $K$ 折 CV 及其他更精细重采样程序得到的点估计；见 James et al. (2021)。尽管如此，当可获得极大的数据（远大于 $100 000$）时，采用 9:1 划分的留出法无疑是计算泛化误差置信区间的一个有效选择。

与此同时，基于五折 CV 的置信区间以及采用 2:1 训练—测试划分的留出法，能可靠地覆盖各自的形式目标量与岭惩罚线性或逻辑回归的泛化误差，而对于随机森林模型，泛化误差的覆盖率实际上随数据规模增大而显著下降。这是以较小规模数据为条件所导致的泛化误差与形式目标量之间悲观偏差的结果；当模型随着观测数量增加仍有陡峭的学习曲线时（随机森林正是如此），这种偏差尤其明显。

=== 3.2.3　先进的基于子抽样的方法：校正重采样 t 法与保守 Z 法

Nadeau and Bengio (2003) 提出的校正重采样 t 法（Corrected Resampled-T）与保守 Z 法（Conservative-Z）是基于子抽样的方法，为第 3.2.2 节讨论的基本方法提供了高度可靠的替代方案。与基本方法不同，这些方法的形式目标量迄今尚未在文献中从理论上得到；但在 i.i.d. 数据设定下，校正重采样 t 法与保守 Z 法已在各模型类别上展现出极好的经验覆盖率；见 Schulz-Kümpel et al. (2025)。此外，除了式（3.1）与式（3.2）的逐点损失设定之外，这两种方法还可以应用于用 AUC 或 F1 等不可分解指标估计泛化误差。

对两种方法而言，置信区间都围绕如下点估计构造：子抽样程序（把留出法过程重复 $K$ 次，见表 3.1）给出

#dmath[$ tilde("GE")^"sub" := 1/K sum_(i=1)^K 1/n_"test" sum_((x,y) in cal(D)_"test"^((i))) L(y, hat(f)_(cal(D)_"train"^((i)))(x)), $]

其中 $cal(D)_"test"^((i))$ 与 $cal(D)_"train"^((i))$ 表示在子抽样过程中第 $i$ 次留出所对应的测试集与训练集。

随后，校正重采样 t 法使用自由度为 $K - 1$ 的 $t$ 分布分位数，以及方差估计

#dmath[$ hat(sigma)_"cort"^2 := 1/K sum_(i=1)^K (1/n_"test" sum_((x,y) in cal(D)_"test"^((i))) L(y, hat(f)_(cal(D)_"train"^((i)))(x)) - tilde("GE")^"sub")^2, $]

并通过乘以项 $(1/K + n_"test"/(n - n_"test"))$ 加以调整。

与此同时，保守 Z 法利用配对子抽样直接估计置信区间的标准误。在这一重采样程序中，可用数据被 $R$ 次划分为两个等大的集合，并对这两个集合都进行常规子抽样。然后，使用如下形式的估计量作为标准误估计：

#dmath[$ hat(P)_(r,t)^"conz" := 1/K sum_(i=1)^K 1/n_"test" sum_((x,y) in cal(D)_("test",r,t)^((i))) L(y, hat(f)_(cal(D)_("train",r,t)^((i)))(x)), quad r = 1, dots, R, t in {1, 2}, $]

其中 $cal(D)_("test",r,t)^((i))$ 与 $cal(D)_("train",r,t)^((i))$ 表示在第 $r$ 次子抽样过程中对第 $t$ 个（共两个）原始数据划分进行第 $i$ 次留出所对应的测试集与训练集。

这些预备结果现在给出如下平方标准误估计：

#dmath[$ hat("SE")^2 := cases(
  (1/K + n_"test"/(n - n_"test")) dot hat(sigma)_"cort"^2 & "对校正重采样 t 法",
  1/(2R) sum_(r=1)^R (hat(P)_(r,1)^"conz" - hat(P)_(r,2)^"conz")^2 & "对保守 Z 法"
) $]

相应的置信区间为

#eqn("3.5")[$ [tilde("GE")^"sub" plus.minus q_(1 - alpha/2) hat("SE")], $]

其中对保守 Z 法，$q_(1 - alpha/2)$ 等于正态分布的 $(1 - alpha/2)$ 分位数；对校正重采样 t 法，则等于自由度为 $K - 1$ 的 $t$ 分布的相应分位数。

#keybox([校正重采样 t 法与保守 Z 法的推荐设定])[
  校正重采样 t 法与保守 Z 法比第 3.2.2 节的基本方法需要指定更多参数。基于 Schulz-Kümpel et al. (2025) 的基准研究，我们建议作如下选择。

  *保守 Z 法：*
  #bullet-list(
    [对中等规模的数据（$>= 500$）：点估计的子抽样与标准误估计的配对子抽样方案均取 $K = 5$。对后者，建议重复配对子抽样 $R = 10$ 次以估计方差，总共产生 105 次重复。#footnote[该程序需要 $(2R + 1)K$ 次模型重新拟合；见 Schulz-Kümpel et al. (2025) 表 2。]],
    [对较小规模的数据（$< 500$），同样的设定有效，不过如果计算能力允许，$K$ 与 $R$ 都可以在此略微增大（见 Schulz-Kümpel et al. 2025）。]
  )
  在（配对）子抽样中，建议采用 9:1 划分的留出法。

  *校正重采样 t 法：* 我们建议仅对中等规模的数据（$>= 500$）使用该方法。这里建议在子抽样中取 $K = 25$ 并采用 9:1 的留出划分，总共产生 25 次重复。
]

图 3.3 展示了在上文推荐的中等规模数据参数设定下，保守 Z 法与校正重采样 t 法在覆盖泛化误差方面的可靠表现。顾名思义，保守 Z 法产生更宽的置信区间，从而在所考察的模型类别与数据规模上带来更加稳定的覆盖。然而，由于重复次数（即模型重新拟合次数）很高，预期其计算开销约为校正重采样 t 法的四倍。值得注意的是，两种方法对于随机性更强的模型类别（例如 XGBoost；Chen et al. 2023）也能提供可靠覆盖——其他方法在这方面颇为吃力——其中保守 Z 法再次证明略为更稳定。

在校正重采样 t 法与保守 Z 法之间作选择时，应当把这些因素相互权衡。

#fig("3.3", image("../figures/fig3.3.svg", width: 100%), [先进的、基于子抽样的置信区间方法的覆盖率，用 Schulz-Kümpel et al. (2025) 基准研究的一部分结果说明。更多结果见该文图 3。回归选用平方误差作为损失，分类选用 0–1 损失。水平黑线表示目标置信水平，其余线表示三种可能目标的平均覆盖率，并按模型类别着色。同样，相应置信区间的中位宽度由底部条形表示；由于它们纯用于比较所描绘的置信区间方法，故未给出绝对值。因此，不应把条形的绝对高度与图 3.2 中的条形高度相比较，因为基本方法通常产生比校正重采样 t 法与保守 Z 法宽得多的置信区间])

#keybox([计算泛化误差置信区间的要点])[
  #num-list(
    [在极大 i.i.d. 数据（远大于 $100,000$）上拟合模型时，采用 9:1 划分的留出法是计算泛化误差置信区间的一种稳健且计算上非常高效的选择。],
    [在中等规模的 i.i.d. 数据上拟合模型时，我们建议使用保守 Z 法（$R = 10$、$K = 5$）或校正重采样 t 法（$K = 25$），二者全程采用 9:1 的留出划分来计算泛化误差置信区间。],
    [在较小规模的 i.i.d. 数据上拟合模型时，仅推荐保守 Z 法。如果计算上可行，参数 $R$ 与 $K$ 可以略微增大。],
    [计算泛化误差置信区间的推荐方法已在 R 包 mlr3inferr 中实现；见 Fischer and Schulz-Kümpel (2025)。]
  )
]

== 3.3　非标准数据设定中的泛化误差估计

=== 3.3.1　所考虑的数据设定与对专门重采样的需求

前一节的讨论仅聚焦于 i.i.d. 数据，这是机器学习研究与实践中最基本、最常见的数据类型。尽管 i.i.d. 数据假设广受重视，但它在官方统计中并不总是成立，因为官方统计中的数据常常呈现更复杂的结构。把为 i.i.d. 数据设计的方法应用于这些非标准数据设定，可能导致次优、尤其是有偏的结果。

在本节中，我们把注意力转向各种非标准数据设定中基于重采样的泛化误差估计。特别是，我们不再像前面那样讨论与泛化误差有关的推断问题。需要承认的是，前面描述的推断方法很可能不适合这里讨论的非标准设定。

我们考虑以下非标准设定：聚类数据、空间数据、不等抽样概率、概念漂移以及层次结构化的结果。除最后一种之外，这些设定都不符合 i.i.d. 假设。本节内容在很大程度上借鉴了 Hornung et al. (2025) 的工作，该文旨在为在这些具有挑战性的条件下以最小偏差和方差估计泛化误差提供实用指导。该文对现有文献作了广泛综述，并引入了旨在填补知识空白的原创模拟研究，从而提供了尽可能全面的指导。

本节讨论的重采样技术所共有的一个基本原则是：在每次迭代中，测试数据应当反映模型将被应用的新观测。更准确地说，测试数据与训练数据之间的关系，应当映射最终模型将被应用的数据与最终模型据以开发的数据之间的关系。此外，每次迭代所选的训练数据在规模和组成上应当与用于开发最终模型的数​​据相似。这一原则既直观又实用，为设计估计本节未涵盖的非标准设定下泛化误差的策略提供了有价值的框架。

=== 3.3.2　聚类数据

聚类数据在官方统计中经常出现，尤其是在调查和普查中，其中聚类可以是例如住户或公寓楼。聚类一般定义为一组以某种方式相互关联的观测。可以区分两种不同类型的聚类：由不同个体的测量组成的聚类，以及由单个个体的测量组成的聚类。在后一种情形中，所有测量通常具有相同的响应变量值。

文献中已反复表明，标准重采样程序应用于聚类数据时会引入乐观偏差（Brenning and Lausen 2008; Saeb et al. 2017; Gholamiangonabadi et al. 2020; Kunjan et al. 2021; Tougui et al. 2021）。这种偏差的产生，是因为同一聚类内的测量往往比不同聚类的测量更相似。在标准重采样中，每次迭代的训练数据和测试数据都包含来自相同聚类的观测。因此，在训练预测模型时，使用了同时出现在训练集和测试集中的聚类所特有的信息，使模型更适合测试数据，而不是新的、此前未见过的聚类。因此，建议使用分组重采样；它与标准重采样的不同之处在于，重采样在聚类层面而不是在单个观测层面进行。

在分组重采样中，每次迭代都在不同聚类上进行训练和测试。这种方法的一种常见变体是留一受试者交叉验证（Gholamiangonabadi et al. 2020; Kunjan et al. 2021），也被称为留一对象交叉验证（Bischl et al. 2024）。标准重采样适用的一个例外情形是：应用目标是预测新观测的响应变量值，而这些新观测来自已出现在用于训练最终模型的数据中的聚类。此时，训练数据与测试数据之间的聚类重叠是有益的，因为它映射了用于训练最终模型的数据与最终模型将被应用的数据之间的聚类重叠。

如前所述，迄今的经验分析与模拟研究表明，标准重采样会大幅低估泛化误差。不过，这些研究考虑的是聚类内响应值相等或聚类较大的情形；在两种情形中，预期低估都特别严重。相比之下，Hornung et al. (2025) 考虑了大小各异且每个聚类响应值不同的聚类，发现误差仅被轻微低估，且随着存在聚类恒定的协变量而增大。然而，作为一般指导原则，当处理聚类数据且预测目标涉及估计来自新聚类的观测的响应值时，建议采用分组重采样。

=== 3.3.3　空间数据

与官方统计的性质相符，空间数据在这一领域十分普遍。这些数据可分为连续型和离散型。对连续空间数据，每个观测的精确位置已知；而对离散空间数据，只能识别较大的空间区域（例如县或联邦州）。

空间数据通常表现出空间相关性，因为彼此位置接近的观测往往比相距较远的观测更相似。在监督机器学习语境中，这意味着协变量的值与响应变量的值都表现出依赖于观测间距离的相关性。以往研究强调，在泛化误差估计中忽视空间结构和预测目标可能导致过于乐观的估计；例如参见 Heikkinen et al. (2012)、Wenger and Olden (2012)、Roberts et al. (2017)、Schratz et al. (2019) 以及 Schratz et al. (2022)。

建议采用空间 CV 方法来处理这些问题。这些方法确保在每次迭代中测试数据在地理上与训练数据分离。存在多种空间 CV 方法，其中许多带有用户可选的参数。这些方法的选择与配置应当考虑数据的空间结构和具体的预测目标。

一种基本方法是将数据一次性划分为空间上分离的训练集与测试集。当新数据（需要对其作出预测）与训练数据之间的空间关系已知时，这很合适。

对于新数据在地理上相距较远的场景，建议在训练集与测试集之间加入缓冲区。该区域既被排除在训练之外，也被排除在测试之外，起到空间缓冲的作用。缓冲区适用于各种空间 CV 方法，仅当希望预测新区域时才应使用，其宽度应反映新数据与训练数据之间的预期距离。经验相关图的范围参数（表示观测不相关的最小距离）通常可指导缓冲区的最小宽度（Brenning 2005）。

除简单的数据划分之外，另一种 CV 变体是矩形瓦片方法：把观测区域划分为矩形区块，用作 CV 折。瓦片宽度应当与预测模型的应用相匹配，类似于缓冲区考虑，由经验相关图为新区域预测提供指导。

如果观测分布不均匀，矩形瓦片方法可能导致各瓦片的观测数量相差悬殊。在此类情况下，首选 $k$ 个聚类组方法，它通过聚类空间坐标来定义 CV 折。另一种变体则基于协变量值而非坐标进行聚类，当预测涉及训练数据中未出现的新协变量值时，这种变体很合适。为防止这种方法产生乐观偏差，仍需要考虑空间相关性。例如，可以通过把空间坐标纳入聚类过程来实现这一点。

总之，空间 CV 对于用空间数据进行泛化误差估计至关重要，并且存在多种方法。这些方法的选择与设置应当以数据的空间结构和预测目标为依据。

=== 3.3.4　不等抽样概率

在官方统计调查中，观测常以不等概率被抽中。这可能有多种原因。例如，可能希望过度抽样某些子群（例如少数群体），以确保它们在样本中得到充分代表。偏离所有观测均匀选择概率的抽样策略被称为“非简单随机抽样”（NSRS）方案。

NSRS 方案的实施会得到不能准确代表总体的样本。这一差异必须在参数估计中加以处理，以避免偏差和方差增大。为估计总体参数（例如均值或总量），通常应用霍维茨—汤普森（Horvitz–Thompson）定理。在估计均值的情形中，使用如下公式：

#eqn("3.6")[$ hat(Y)_"HT" = 1/N sum_(i=1)^n 1/pi^((i)) y^((i)), $]

其中 $N$ 是总体规模，$n$ 是样本规模，$y^((i))$ 表示第 $i$ 个观测的值，$pi^((i))$ 是观测 $i$ 被选入样本的概率。我们有 $pi^((i)) = n pi^(*(i))$，其中 $pi^(*(i))$ 是在单次抽取中选中观测 $i$ 的概率。

最近的研究表明，在存在 NSRS 方案的情况下，霍维茨—汤普森定理也可用于泛化误差的无偏估计（Holbrook et al. 2020）。设 $bold(y)^"test"$ 表示大小为 $n_"test"$ 的测试数据集中的响应值向量，$hat(f)_(cal(D))^"test"$ 表示相应的预测值。与损失函数 $L$ 相关的泛化误差可以如下无偏地估计：

#eqn("3.7")[$ hat(rho)_(L,"HT")(bold(y)^"test", hat(f)_(cal(D))^"test") = 1/(N n_"test") sum_(i=1)^(n_"test") 1/(pi^(*(i))) L(y^((i)), hat(f)_(cal(D))(x^((i)))), $]

其中 $pi^(*(i))$ 同样是在单次抽取中选中观测 $i$ 的概率，$y^((i))$ 与 $hat(f)_(cal(D))(x^((i)))$ 分别是 $bold(y)^"test"$ 与 $hat(f)_(cal(D))^"test"$ 中的元素。在 CV 语境中，对每个测试折计算该估计量，然后在所有折上取平均。需要注意的是，样本缺乏代表性也会对学到的模型产生影响。不过，目前的讨论聚焦于泛化误差估计，关于抽样一致学习方法的全面综述，读者可参阅 Breidt and Opsomer (2017)。

Hornung et al. (2025) 中的模拟表明，未经霍维茨—汤普森定理校正的标准泛化误差估计量的偏差取决于模型类别与设定，而霍维茨—汤普森调整后的估计量始终给出无偏估计。因此，处理 NSRS 时推荐使用霍维茨—汤普森校正的估计量。

=== 3.3.5　概念漂移

“概念漂移”一词指数据分布随时间变化的情形。这种变化带来挑战，因为如果预测模型不更新或不定期重新训练，其预测性能就会退化。此外，在估计泛化误差时必须考虑概念漂移，以防止高度有偏的估计。在官方统计领域，预测模型常常在较长时期内使用，概念漂移是常见现象。例如，随时间推移的社会老龄化（European Commission 2023），或政府政策或法规的转变（World Bank Group 2019）——最近的 COVID-19 大流行便是一例——都可能引起概念漂移。

概念漂移可以分为不同类型。纯协变量漂移只在协变量的分布 $PP_x$ 变化、而给定协变量时响应的条件分布 $PP_(y|x)$ 保持不变时发生。这类漂移被认为问题较小，因为预测模型依赖于 $PP_(y|x)$。其他类型的概念漂移包括纯响应漂移（只有 $PP_(y|x)$ 变化而 $PP_x$ 保持不变）和完全概念漂移（$PP_(y|x)$ 与 $PP_x$ 都变化）。此外，还可以根据变化的性质来刻画概念漂移：突变、连续变化和循环概念。突变描述数据分布的突然转变；连续变化指稳定演化或逐渐转向新分布；循环概念描述暂时性变化，其分布最终回到原始状态。在实践中，概念漂移可能并不整齐地归入单一类别，混合形式是可能的。

存在若干用于检测概念漂移的统计检验，关注预测模型错误率或数据分布的变化。为在模型训练中适应概念漂移，人们采用各种方法。增量学习涉及使用所有历史数据定期重新训练模型。对于（无限）数据流，可以应用窗口技术，使用特定时间范围内的数据进行训练，使模型能够更灵活地适应分布变化。或者，也可以在不完全重新训练的情况下把模型调整到新数据分布，从而对分布变化作出更灵活的响应。

关于概念漂移语境下泛化误差估计的文献相对稀少。一种常用方法是“前序验证”（prequential validation；Dawid 1984），也称“时间序列 CV”（Hyndman and Athanasopoulos 2018），其中数据被划分为时间上连续的折，按顺序进行训练和测试。另一种方法是样本外验证，它把数据一次性划分为训练集和测试集，测试集位于观测期末端，与现实应用场景密切吻合。该方法与前序验证一样，可以在训练数据和测试数据之间加入时间缓冲区，以估计在稍远未来预期的泛化误差。

在 Hornung et al. (2025) 的模拟研究中，使用样本外验证对泛化误差的估计大体上是无偏的。引入缓冲区使得能够以很小偏差估计稍远未来的泛化误差。然而，不鼓励尝试估计很远的未来，因为可能出现未预料到的分布变化，主张频繁重新训练或更新模型。前序验证与普通 CV 都导致有偏的泛化误差估计。该模拟使用了增量漂移。不过，正如 Hornung et al. (2025) 所论证的，样本外验证很可能也适用于其他类型的漂移。样本外验证的一个缺点是，对小型数据集其方差相当高。然而，前序验证与普通 CV 的偏差要明显得多。取决于模型类别，纯协变量漂移在模拟中也导致预测性能下降，因此“预测模型对这类概念漂移具有稳健性”这一常见假设似乎并不普遍成立。

=== 3.3.6　层次分类

层次分类问题的特点是：每个观测属于一组嵌套类别构成的层次，而不是属于单一类别。例如，职业“宠物美容师”在国际劳工组织（International Labour Organization 2012）制定的职业分类系统 ISCO-08 中可以层次化地分类如下：（1）大类“5 服务与销售人员”；（2）中类“51 个人服务人员”；（3）小类“516 其他个人服务人员”；（4）细类“5164 宠物美容师与动物护理人员”。此类分类系统在官方统计中非常普遍。

#fig("3.4", scale(105%, reflow: true, fig_3_4()), [层次分类问题中的类别树示例。树中位置较高的节点代表更一般的类别——由最初为 Hornung et al. (2025) 开发的图修改而来])

在方法上，层次分类结构有不同类型，但本文聚焦于像 ISCO-08 这样的树结构分类问题，其中每个观测在每一层上恰好被分配到一个类别。图 3.4 展示了这样一棵类别树。

在开发预测模型时考虑层次结构至关重要。有多种方法，大致可分为两组：局部分类器方法与“大爆炸”方法。局部分类器方法把层次分类问题分解为多个独立任务，每个任务采用标准分类器。这类方法的一个子类在树层级的每个节点上使用多类分类器。在图 3.4 所示的例子中，一个分类器区分 A 类与 B 类；另一个区分 A.a 与 A.b；第三个区分 B.c、B.d 与 B.e；第四个区分 A.b.1、A.b.2 与 A.b.3。相反，“大爆炸”方法整体处理层次分类问题，便于对跨不同树层的参数关系进行建模。通常，层次分类采用自顶向下的策略：每个观测从顶层沿层级向下行进，在每个节点被分配到后续子类之一。这种方法的一个局限是误差传播：早期阶段的错误分类会导致后续的误分类。

有多种评估指标用于评估层次分类模型的预测性能。它们考虑层次结构的多个方面，承认预测可能在一层上错误而在另一层上正确（Kiritchenko et al. 2005）、某些类别在层次内比其他类别更密切相关（Wang et al. 1999），以及较高层次上的误分类比较低层次上的误分类后果更严重（Blockeel et al. 2002; Cesa-Bianchi et al. 2004; Wu et al. 2019）。

在 Hornung et al. (2025) 之前，似乎缺少为层次分类选择合适重采样方法的指南。借鉴 Kohavi (1995) 的发现，Hornung et al. (2025) 假定层次分类中的分层 CV 相比传统 CV 可能表现出更低的偏差和方差。在 Hornung et al. (2025) 的模拟研究中，普通 CV 略微低估了预测性能，而分层 CV 除了在非常小的数据集上之外没有偏差。另一个例外是宏平均性能指标，分层 CV 在那里也导致有偏结果，可能是由于模拟的特定设计。该研究未发现分层 CV 与普通 CV 在方差上的差异。

#keybox([非标准数据设定中泛化误差的要点])[
  #num-list(
    [*聚类数据*：分组交叉验证（CV）按聚类而非按观测分配折，提供无偏的泛化误差估计。],
    [*空间数据*：空间 CV 技术产生现实的泛化误差估计；合适技术的选择与配置取决于预测目标和数据结构。],
    [*不等抽样概率*：霍维茨—汤普森校正可实现无偏的泛化误差估计。],
    [*概念漂移*：样本外验证（测试数据来自观测期末端）提供现实的泛化误差估计。],
    [*层次分类*：与分层 CV 相比，普通 CV 可能略微低估性能。],
    [*一般原则*：重采样技术应当（除其他事项外）考虑训练数据与新数据之间的关系。]
  )
]

#refs((
  [S. Bates, T. Hastie, R. Tibshirani, Cross-validation: what does it estimate and how well does it do it? J. Am. Stat. Assoc. 119(546), 1434–1445 (2024)],
  [P. Bayle, A. Bayle, L. Janson, L. Mackey, Cross-validation confidence intervals for test error. Adv. Neural Inf. Process. Syst. 33, 16339–16350 (2020)],
  [Y. Bengio, Y. Grandvalet, No unbiased estimator of the variance of k-fold cross-validation. J. Mach. Learn. Res. 5, 1089–1105 (2004)],
  [B. Bischl, R. Sonabend, L. Kotthoff, M. Lang, (eds.) _Applied Machine Learning Using mlr3 in R_, Chapter 3 (CRC Press, Boca Raton, 2024)],
  [H. Blockeel, M. Bruynooghe, S. Džeroski, J. Ramon, J. Struyf, Hierarchical multi-classification, in _Workshop Notes of the KDD'02 Workshop on Multi-Relational Data Mining_ (2002), pp. 21–35],
  [F.J. Breidt, J.D. Opsomer, Model-assisted survey estimation with modern prediction techniques. Stat. Sci. 32(2), 190–205 (2017)],
  [A. Brenning, Spatial prediction models for landslide hazards: review, comparison and evaluation. Nat. Hazards Earth Syst. Sci. 5(6), 853–862 (2005)],
  [A. Brenning, B. Lausen, Estimating error rates in the classification of paired organs. Stat. Med. 27(22), 4515–4531 (2008)],
  [N. Cesa-Bianchi, C. Gentile, L. Zaniboni, Incremental algorithms for hierarchical classification, in _Advances in Neural Information Processing Systems_, ed. by L.K. Saul, Y. Weiss, L. Bottou, vol. 17 (MIT Press, Cambridge, 2004), pp. 233–240],
  [T. Chen, T. He, M. Benesty, V. Khotilovich, Y. Tang, H. Cho, K. Chen, R. Mitchell, I. Cano, T. Zhou, M. Li, J. Xie, M. Lin, Y. Geng, Y. Li, J. Yuan, xgboost: Extreme Gradient Boosting (2023). https://CRAN.R-project.org/package=xgboost. R package version 1.7.3.1],
  [A.P. Dawid, Present position and potential developments: some personal views statistical theory the prequential approach. J. R. Stat. Soc. Ser. A 147(2), 278–290 (1984)],
  [T.G. Dietterich, Approximate statistical tests for comparing supervised classification learning algorithms. Neural Comput. 10(7), 1895–1923 (1998)],
  [European Commission, The impact of demographic change – in a changing environment. Commission Staff Working Document SWD(2023) 21 final (2023). https://commission.europa.eu/system/files/2023-01/theimpactofdemographicchangeinachangingenvironment2023.pdf],
  [S. Fischer, H. Schulz-Kümpel, mlr3inferr: Inference on the Generalization Error (2025). https://mlr3inferr.mlr-org.com. R package version 0.1.0, https://github.com/mlr-org/mlr3inferr],
  [D. Gholamiangonabadi, N. Kiselov, K. Grolinger, Deep neural networks for human activity recognition with wearable sensors: leave-one-subject-out cross-validation for model selection. IEEE Access 8, 133982–133994 (2020)],
  [R.K. Heikkinen, M. Marmion, M. Luoto, Does the interpolation accuracy of species distribution models come at the expense of transferability? Ecography 35(3), 276–288 (2012)],
  [A. Holbrook, T. Lumley, D. Gillen, Estimating prediction error for complex samples. Canadian J. Stat. 48(2), 204–221 (2020)],
  [R. Hornung, M. Nalenz, L. Schneider, A. Bender, L. Bothmann, F. Dumpert, B. Bischl, T. Augustin, A.-L. Boulesteix, Evaluating machine learning models in non-standard settings: an overview and new findings. Stat. Sci. (2025). Accepted],
  [R.J. Hyndman, G. Athanasopoulos, _Forecasting: Principles and Practice_ (OTexts, Melbourne, 2018)],
  [International Labour Organization, International standard classification of occupations: ISCO-08. Technical report, 2012. https://webapps.ilo.org/ilostat-files/ISCO/newdocs-08-2021/ISCO-08/ISCO-08%20EN%20Vol%201.pdf],
  [G. James, D. Witten, T. Hastie, R. Tibshirani, _An Introduction to Statistical Learning: with Applications in R_ (Springer, Berlin, 2021)],
  [W. Jiang, S. Varma, R. Simon, Calculating confidence intervals for prediction error in microarray classification using resampling. Stat. Appl. Genet. Mol. Biol. 7(1), Article 8 (2008)],
  [S. Kiritchenko, S. Matwin, A.F. Famili, Functional annotation of genes using hierarchical text categorization, in _Proceedings of the BioLINK SIG: Linking Literature, Information and Knowledge for Biology_ (Held at ISMB-05) (2005)],
  [R. Kohavi, A study of cross-validation and bootstrap for accuracy estimation and model selection, in _Proceedings of the 14th International Joint Conference on Artificial Intelligence_ (1995), pp. 1137–1143],
  [S. Kunjan, T.S. Grummett, K.J. Pope, D.M. Powers, S.P. Fitzgibbon, T. Bastiampillai, M. Battersby, T.W. Lewis, The necessity of leave one subject out (LOSO) cross validation for EEG disease diagnosis, in _Proceedings of the 14th International Conference on Brain Informatics_, Virtual Event (2021), pp. 558–567],
  [C. Nadeau, Y. Bengio, Inference for the generalization error. Mach. Learn. 52(3), 239–281 (2003)],
  [H. Noma, T. Shinozaki, K. Iba, S. Teramukai, T.A. Furukawa, Confidence intervals of prediction accuracy measures for multivariable prediction models based on the bootstrap-based optimism correction methods. Stat. Med. 40(26), 5691–5701 (2021)],
  [D.R. Roberts, V. Bahn, S. Ciuti, M.S. Boyce, J. Elith, G. Guillera-Arroita, S. Hauenstein, J.J. Lahoz-Monfort, B. Schröder, W. Thuiller, D.I. Warton, B.A. Wintle, F. Hartig, C.F. Dormann, Cross-validation strategies for data with temporal, spatial, hierarchical, or phylogenetic structure. Ecography 40(8), 913–929 (2017)],
  [S. Saeb, L. Lonini, A. Jayaraman, D.C. Mohr, K.P. Kording, The need to approximate the use-case in clinical machine learning. GigaScience 6(5), gix019 (2017)],
  [P. Schratz, J. Muenchow, E. Iturritxa, J. Richter, A. Brenning, Hyperparameter tuning and performance assessment of statistical and machine-learning algorithms using spatial data. Ecol. Model. 406, 109–120 (2019)],
  [P. Schratz, M. Becker, M. Lang, A. Brenning, mlr3spatiotempcv: Spatiotemporal resampling methods for machine learning in R (2022). https://arxiv.org/abs/2110.12674],
  [H. Schulz-Kümpel, S. Fischer, R. Hornung, A.-L. Boulesteix, T. Nagler, B. Bischl, Constructing confidence intervals for 'the' generalization error – a comprehensive benchmark study. J. Data-Centric Mach. Learn. Res. 6, 1–73 (2025)],
  [J. Shao, C.F.J. Wu, A general theory for jackknife variance estimation. Ann. Stat. 17(3), 1176–1197 (1989)],
  [I. Tougui, A. Jilbab, J. El Mhamdi, Impact of the choice of cross-validation techniques on the results of machine learning-based diagnostic applications. Healthcare Inf. Res. 27(3), 189–199 (2021)],
  [K. Wang, S. Zhou, S.C. Liew, Building hierarchical classifiers using class proximity, in _Proceedings of the 25th International Conference on Very Large Data Bases_ (1999), pp. 363–374],
  [S.J. Wenger, J.D. Olden, Assessing transferability of ecological models: an underappreciated aspect of statistical validation. Methods Ecol. Evol. 3(2), 260–267 (2012)],
  [World Bank Group, The Changing Nature of Work. _World Development Report_. World Bank (2019)],
  [C. Wu, M. Tygert, Y. LeCun, A hierarchical loss and its problems when classifying non-hierarchically. PLOS ONE 14(12), e0226222 (2019)],
))
