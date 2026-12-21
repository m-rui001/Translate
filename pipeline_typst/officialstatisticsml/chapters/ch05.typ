#import "../template.typ": *

// ============================================================
//  第 5 章  面向官方统计的可解释机器学习
// ============================================================

#chapter-head(5, [面向官方统计的可解释机器学习], [Interpretable Machine Learning for Official Statistics])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *苏珊娜·丹德尔*（Susanne Dandl）· *贝恩德·比施尔*（Bernd Bischl）· *路德维希·博特曼*（Ludwig Bothmann）\
    慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑 \
    电子邮箱：bernd.bischl\@stat.uni-muenchen.de；ludwig.bothmann\@lmu.de
  ]
]

== 5.1　引言

机器学习（ML）因其预测性能而在辅助决策过程方面具有巨大潜力。遗憾的是，这些机器学习模型往往是黑箱，过于复杂而难以被人类理解，例如由多棵决策树组成的随机森林，或具有多层神经元的深度神经网络。缺乏解释可能成为应用机器学习模型的障碍，在官方统计这类关键领域中尤其如此，因为预测可能对某些群体产生不利影响。过去十年间，围绕机器学习模型的解释兴起了一个完整的研究领域，称为可解释机器学习（IML）或可解释人工智能（XAI）。该领域大致可分为两个研究方向：第一个方向关注（高性能）可解释模型的开发，例如通过把神经网络蒸馏为一棵简单决策树（Frosst and Hinton 2017）；第二个方向关注开发在模型拟合之后对复杂模型进行事后解释的方法。在本章中，我们讨论后一方向，即事后解释方法。我们总结其目的（第 5.2 节），概述各种方法（第 5.3 节），并重点介绍该领域的一些最新进展，它们尤其可应用于官方统计（第 5.3.1–5.3.3 节），最后讨论开放的研究问题（第 5.4 节）。

贯穿本章，我们使用如下任务来说明官方统计如何从所介绍解释方法的洞见中受益：预测输入中的潜在错误（软编辑规则，“Kann-Fehler”）是否需要更正。潜在错误是由硬编码规则指出的不合理之处。一个潜在错误的例子是：一名 16 岁男性已婚，年收入为 €120,000。这条记录似乎不合理，但由于它不一定错误，仍需要审核。为减少人工审核的负担，可以用以往的审核数据训练一个机器学习模型，预测某个潜在错误是否应导致修改。

== 5.2　解释目标

机器学习模型的可解释性从多个角度看都很重要。第一，解释方法有助于发现并获取对模型的全局洞见。用户可以了解哪些特征对预测影响最大，以及这些特征平均而言如何影响预测。解释方法还有助于理解和控制单个决策。对单个算法决策获得解释的权利同样植根于《通用数据保护条例》（序言第 71 条，GDPR）：#footnote[参见 #link("https://gdpr.eu/")[https://gdpr.eu/]。]

#qblock[
  在任何情况下，此类处理都应当受到适当保障措施的约束，其中包括向数据主体提供具体信息，以及获得人工干预、表达其观点、获得对此类评估所作决定之解释并对决定提出异议的权利。
]

这些洞见可以作为识别模型或数据中缺陷的基础。因此，它们还有助于模型审计，为此必须把获得的洞见与领域知识进行比较。随后便可针对后续模型纠正不准确之处。当模型表现出歧视性行为时，这一点尤其相关——例如，当对个人的预测取决于其性别或族裔时。如果预测被用作现实世界中进一步行动或决策的基础，就会带来伦理问题。例如，博特曼等（Bothmann et al. 2024）提出了一种把哲学问题转化为可操作的公平感知机器学习框架的方法，而卡顿与哈斯（Caton and Haas 2024）讨论了算法公平性的当前研究。下一节概述旨在实现单一解释目标或一组解释目标的事后解释方法。

== 5.3　事后可解释性方法概述

事后解释方法可以依据这些方法的某些性质划分为若干类别。以下区分基于 Molnar (2022) 与 Molnar et al. (2022)。

首先，我们可以区分模型专属方法与模型无关方法。模型专属方法只适用于特定的机器学习模型，例如 Breiman (2001) 用于随机森林的基尼重要性方法，或 Simonyan et al. (2013) 用于基于神经网络的图像分类器的显著性图。这些方法利用模型结构，即森林的树结构或对神经网络梯度的访问。因此，它们不能应用于其他类型的模型。相比之下，模型无关方法不利用模型结构，可应用于任何类型的模型。#footnote[这并不必然意味着这些方法可以应用于二分类、多分类或回归模型。例如，反事实解释方法通常针对二分类分类器定制；不过模型是随机森林、线性模型还是神经网络并不重要。] 如果要对不同模型的解释进行比较，例如评估模型是否符合用户自己的领域知识，模型无关方法尤其有用。#footnote[例如，如果某个领域的专家确信特征 $X$ 对结果 $Y$ 有巨大影响，而该特征 $X$ 并不是给定预测模型中最重要的特征之一，这就会让他担忧。] 在本章余下部分，我们只关注模型无关方法。

第二种区分基于方法究竟旨在解释一般的模型行为——这类方法称为全局方法——还是旨在解释模型对单个所关注数据点及其邻近区域的行为；这类方法称为局部方法。

第三，我们可以把方法分为特征效应方法与特征重要性方法。特征效应方法的目标是评估特征值变化所导致的结果变化的方向与大小。特征重要性方法评估特征对模型性能（例如通过损失函数）或对预测函数方差的贡献。

下面两个小节聚焦于特征重要性与特征效应方法的两个子类：基于损失的特征重要性方法（第 5.3.1 节）与半事实解释（第 5.3.2 节）。

=== 5.3.1　聚焦：基于损失的特征重要性

本节简要、高层次地概述全局的、基于损失的、模型无关的特征重要性（FI）方法。它在很大程度上基于 Ewald et al. (2024) 的工作，该文是一份综合指南，旨在为研究者提供工具，以便针对其具体分析需求就选择最合适的方法作出知情决策。

特征重要性方法在机器学习模型生成的复杂预测与对底层数据生成过程获得可解释洞见的需求之间架起桥梁。通过量化每个特征对预测过程的贡献，这些方法为不同特征在驱动模型结果方面的相对重要性提供了宝贵洞见。这种理解不仅对模型解释必不可少，对假设生成、特征选择和领域特定洞见也很重要。在上述潜在错误的例子中，最重要的特征可以指示哪些特征可能需要修改。

Ewald et al. (2024) 区分了三类特征重要性技术：单变量扰动、边缘化以及模型重新拟合。下面简要介绍三种最突出的基于损失的特征重要性方法并讨论其差异。更多方法及深入洞见请参阅 Ewald et al. (2024)。

置换特征重要性（PFI）（Breiman 2001; Fisher et al. 2019）是一种单变量扰动特征重要性方法。为计算所关注特征（FOI）$X_j$ 的 PFI，对该特征的相应观测进行置换，使得 FOI 与目标之间以及 FOI 与所有其他特征之间的依赖关系被打破。使用扰动特征时模型的期望损失与使用原始特征时模型的期望损失之间的差异，给出特征 $X_j$ 的 PFI。Ewald et al. (2024) 指出，PFI 可用于评估无条件特征重要性。然而，PFI 需要关于特征独立性的假设，这在现实世界数据集中通常不现实。尽管 PFI 在理论上稳健，这可能限制其实际适用性。

接下来的两种方法在所关注的是条件特征重要性时尤其合适，即特征在其余特征给定条件下的重要性。

条件特征重要性（CFI）（Strobl et al. 2008）也是一种基于单变量置换的方法。它与 PFI 类似，唯一区别在于，对所关注特征观测的置换是在保持与其他特征依赖关系的同时打破目标与 $X_j$ 之间关系的方式进行的。CFI 需要单变量条件分布的精确模型，而这些模型可能并不总是现成可用，或者推导起来很复杂。

留一协变量法（LOCO）（Lei et al. 2018）与 PFI、CFI 不同，是一种模型重新拟合的特征重要性方法。顾名思义，LOCO 通过从数据中移除某个特征并用相同学习器在不含该特征的情况下重新拟合模型来确定该特征的重要性。不含该特征模型的损失与完整模型的损失之间的差异量化了 LOCO 重要性度量。由于需要多次重新拟合模型，该方法计算开销较高。

总体而言，选择最合适的特征重要性方法需要仔细考虑若干因素。研究者必须评估数据的性质、模型的复杂性以及他们试图回答的具体问题。尽管每种特征重要性技术都有其优势，其实用性取决于具体应用和可用的计算资源。例如，在潜在错误的例子中，输入数据可能按（硬编码的）定义就是不合理的，因而 PFI 的独立性假设危害小于其他用例。一般而言，从业者应当根据自身具体需求，选择在准确性、假设和计算要求之间取得平衡的方法。

为说明这些方法的实际应用，Ewald et al. (2024) 使用了著名的“共享单车”数据集。该数据集包含 731 个观测和 12 个与天气、温度、风速、季节和星期几相关的特征。通过把 PFI 与 LOCO 同时应用于该数据集，他们强调了不同方法可能产生不同结果，并讨论了这些差异对理解数据生成过程的含义。Felderer et al. (2024) 给出了把特征重要性应用于调查统计的一个例子，他们使用机器学习方法预测调查问题的效度与信度，并通过 PFI 解释训练好的模型。

不确定性估计是解释特征重要性度量的关键方面。Ewald et al. (2024) 讨论了估计这些度量不确定性的各种技术，例如重采样方法和统计推断技术。他们强调使用独立测试数据以避免有偏估计的重要性，并重点介绍了确保结果可靠的最佳实践。

最后，该章指出了若干开放挑战与未来研究方向，包括：（i）开发能够在特征之间存在复杂交互时准确估计特征重要性的方法；（ii）创建基准与实证研究，以比较不同特征重要性方法在各种场景下的表现；（iii）研究特征与目标变量之间的因果关系，超越单纯的关联以理解底层机制。

通过应对这些挑战，未来研究可以提高特征重要性方法的可靠性与适用性，使其对科学推断和实际应用都更有用。

=== 5.3.2　聚焦：反事实解释与半事实解释

==== 5.3.2.1　动机

反事实解释（CFE）与半事实解释（SFE）是局部解释方法，旨在解释模型对单个观测的行为（Doshi-Velez and Kim 2017）。CFE 突出显示为改变预测所需的最小特征变化，而 SFE 则展示为保持预测不变的最大可能变化。例如，在潜在错误场景中，CFE 可能表明年龄增大会导致更改概率降低；相反，SFE 可能表明即便把婚姻状况改为单身，更改概率仍然很高。理解某一事件为何发生，涉及识别其原因，这一概念植根于反事实推理。正如休谟（Hume 1748）与刘易斯（Lewis 1973）所提出的，这涉及考虑如果情形不同会发生什么。

尽管生成 CFE 已有许多可用方法（反事实解释方法及相关软件包概述见 Dandl et al. 2023b），关于生成 SFE 的研究却相当有限。下一小节描述一种具体的 SFE 方法，即“可解释区域描述符”。该方法由 Dandl et al. (2023a) 提出，方法细节请读者参阅原始文献。

==== 5.3.2.2　可解释区域描述符

可解释区域描述符（IRD）是一种生成局部、模型无关解释的新技术。该方法使用超矩形来刻画某个观测的特征值可以如何改变而不影响其预测。这种方法有助于理解预测的稳健性，并提供 SFE，后者指示将保持预测不变的特征值范围。此类洞见对模型开发者以及受机器学习模型决策影响的个人都有价值。

IRD 回答的问题是：在保持相同预测的情况下，特征值可以变化多少？它们产生一组“即使……也……”式的解释，通过表明即使特征值不同结果仍将保持不变，来帮助为决策提供理由。例如，在上述潜在错误场景中，IRD 可能表明即使该个体的婚姻状况是单身而非已婚，即使收入降至 €50,000，需要更改的概率仍然很高（例如高于 60%）。

生成 IRD 的过程涉及构造一个优化问题，其目标是围绕所关注的点找到最大的超矩形（即覆盖特征空间大部分区域的超矩形）。该超矩形必须包含产生落在用户定义接近区域内的预测的特征值。优化寻求找到一个在特征空间中覆盖最大、同时保持高精度的超矩形，即超矩形内的点应当产生位于指定范围内的预测。

生成 IRD 的过程包括几个步骤：

#num-list(
  [*限制搜索空间*：初始搜索空间被限制在所关注点周围最大的局部超矩形。对数值特征，这涉及在网格上改变特征值，直到预测落到期望范围之外。对分类特征，纳入所有仍产生位于期望范围内预测的类别。],
  [*选择数据集*：用于生成 IRD 的数据集可以是训练数据，也可以是为均匀覆盖所关注特征空间而生成的数据。这一选择影响覆盖率和精度的经验度量。],
  [*初始化*：取决于具体方法，初始超矩形可以是覆盖（搜索空间内）所有数据点的最大局部盒子，也可以是只包含所关注点的最小可能盒子。],
  [*优化*：迭代调整超矩形的边界，以在保持精度的同时最大化覆盖。自顶向下方法收缩最大盒子，同时确保所关注点仍在超矩形内；自底向上方法则扩张所关注点周围的最小盒子。],
  [*后处理*：为细化超矩形边界，从特征空间中抽样额外的数据点，并调整盒子以改进精度与覆盖。这一步有助于处理超矩形中覆盖或精度可能欠佳的区域。]
)

遵循这些步骤，IRD 提供了一种全面且可解释的方法来理解复杂机器学习模型所做预测的稳定性。它们特别适用于为决策提供理由，以及识别对预测没有局部影响的特征。

=== 5.3.3　聚焦：R 中的模型摘要

Dandl et al. (2024) 开发的 R 包 mlr3summary 旨在为机器学习模型生成简洁且可解释的摘要。受 R 中广义线性模型（GLM）的 summary 函数启发，mlr3summary 扩展其功能使其模型无关，从而为参数与非参数机器学习模型提供统一的摘要输出（Dandl et al. 2024）。该包能够给出数据集特征、模型性能、复杂性、估计的特征重要性、特征效应与公平性指标#footnote[mlr3fairness 包（Pfisterer et al. 2023）中的所有公平性指标均可用；其中包括人口统计均等或均等化几率等常用度量。]方面的信息，所有这些都使用重采样策略进行评估，以获得无偏的性能估计。

随着机器学习在各领域的决策中变得不可或缺，对可解释模型的需求至关重要。R 中传统的 summary 函数（例如用于 GLM 的函数）能提供对模型参数与拟合的洞见，但局限于特定模型类型，不能推广到更复杂的机器学习模型。mlr3summary 包通过为多种模型提供标准化的诊断输出填补了这一空白，从而便于模型比较与选择。

mlr3summary 融合了若干关键特性，以增强机器学习模型的可解释性与评估：#footnote[一个详尽的实例应用另见 Dandl et al. (2024)。]

#bullet-list(
  [*模型无关摘要*：为各种类型的模型提供一致的摘要格式，既包括线性模型，也包括随机森林和梯度提升树等复杂模型。],
  [*基于重采样的评估*：使用交叉验证等技术提供模型性能与特征重要性的无偏估计。],
  [*详细指标*：包括性能指标（例如 AUC、F1 分数）、模型复杂性度量（例如稀疏性、交互强度）、特征重要性（例如部分依赖图、置换特征重要性）以及公平性评估。],
  [*可定制输出*：用户可以使用 summary_control 函数定制摘要输出，以适应具体需求与偏好。]
)

mlr3summary 的核心功能是其面向 mlr3（Lang et al. 2019）Learner 对象的基于 S3 的 summary 函数。典型工作流包括初始化任务、选择学习器、训练模型并应用重采样策略评估模型。随后 summary 函数给出模型及其性能的全面概览，包括一般模型信息、残差、性能指标、模型复杂性、特征重要性与效应图等部分。每个部分都源自重采样结果，以确保无偏评估。

可以使用 summary_control 函数按具体需求定制摘要输出。用户可以指定要包含哪些度量、显示多少个重要特征以及隐藏哪些部分。此外，通过指定受保护属性还可以纳入公平性指标。该包包含高效处理大型数据集和复杂模型的功能。

mlr3summary 为以一致且可解释的方式总结机器学习模型提供了稳健工具。这对官方统计尤其有价值，因为透明度和完整报告对官方统计至关重要。未来发展可能包括对更多可解释性方法的扩展支持、增强的可视化能力，以及与其他模型诊断工具的集成。

更多信息及获取该包，请访问 GitHub 仓库 #link("https://github.com/mlr-org/mlr3summary")[https://github.com/mlr-org/mlr3summary] 以及 CRAN 页面 #link("https://cran.r-project.org/package=mlr3summary")[https://cran.r-project.org/package=mlr3summary]。

== 5.4　讨论

上文介绍的 Ewald et al. (2024) 与 Dandl et al. (2023a, 2024) 的工作突出了可解释机器学习领域的若干进展。每项贡献都增强了在官方统计中使用机器学习技术的可能性：Ewald et al. (2024) 描述了如何在不同的特征重要性方法之间作出选择；Dandl et al. (2023a) 展示了如何创建可解释的半事实解释——回答“即使……也……”式问题；Dandl et al. (2024) 则为从业者提供了一个用户友好的工具，用以总结黑箱机器学习模型，从而改进模型诊断与模型选择的可能性。然而，除了先进的可解释性方法之外，伦理问题在官方统计中也很重要。正如 Bothmann et al. (2023) 所描述的，并由 Bothmann and Peters (2024) 应用于“公平”租金价格问题那样，未来——尤其是在官方统计中——应当更加关注使用因果推断方法来处理现实世界数据中历史偏差的方法。正如 Leininger et al. (2025) 所表明的，当使用因果预处理方法处理历史偏差时，不同的公平性指标可以同时以高预测性能实现。最后，Bothmann et al. (2025) 提出的“特权分数”方法可用于对特权进行个体与全局量化，也可用于官方统计，例如识别与性别或种族等受保护属性有关的不必要歧视。

#refs((
  [L. Bothmann, K. Peters, Fairness als Qualitätskriterium im Maschinellen Lernen – Rekonstruktion des philosophischen Konzepts und Implikationen für die Nutzung außergesetzlicher Merkmale bei qualifizierten Mietspiegeln. AStA Wirtschafts- und Sozialstatistisches Archiv 18(2), 185–201 (2024)],
  [L. Bothmann, S. Dandl, M. Schomaker, Causal fair machine learning via rank-preserving interventional distributions, in _Proceedings of the 1st Workshop on Fairness and Bias in AI co-located with 26th European Conference on Artificial Intelligence (ECAI 2023)_. CEUR Workshop Proceedings (2023). https://ceur-ws.org/Vol-3523/],
  [L. Bothmann, K. Peters, B. Bischl, What is fairness? On the role of protected attributes and fictitious worlds (2024). https://arxiv.org/abs/2205.09622],
  [L. Bothmann, P.A. Boustani, J.M. Alvarez, G. Casalicchio, B. Bischl, S. Dandl, Privilege scores (2025). https://arxiv.org/abs/2502.01211],
  [L. Breiman, Random forests. Mach. Learn. 45(1), 5–32 (2001)],
  [S. Caton, C. Haas, Fairness in machine learning: a survey. ACM Comput. Surveys 56(7), 1–38 (2024)],
  [S. Dandl, G. Casalicchio, B. Bischl, L. Bothmann, Interpretable regional descriptors: hyperbox-based local explanations, in _Machine Learning and Knowledge Discovery in Databases: Research Track_, ed. by D. Koutra, C. Plant, M. Gomez Rodriguez, E. Baralis, F. Bonchi (Springer, Berlin, 2023a), pp. 479–495],
  [S. Dandl, A. Hofheinz, M. Binder, B. Bischl, G. Casalicchio, counterfactuals: an R package for counterfactual explanation methods (2023b). https://arxiv.org/abs/2304.06569],
  [S. Dandl, M. Becker, B. Bischl, G. Casalicchio, L. Bothmann, mlr3summary: concise and interpretable summaries for machine learning models, in _Joint Proceedings of the xAI 2024 Late-breaking Work, Demos and Doctoral Consortium co-located with the 2nd World Conference on eXplainable Artificial Intelligence (xAI-2024)_, Valletta, July 17–19, 2024, ed. by L. Longo, W. Liu, G. Montavon, vol. 3793. CEUR-WS.org (2024)],
  [F. Doshi-Velez, B. Kim, Towards a rigorous science of interpretable machine learning (2017). https://arxiv.org/abs/1702.08608],
  [F.K. Ewald, L. Bothmann, M.N. Wright, B. Bischl, G. Casalicchio, G. König, A guide to feature importance methods for scientific inference, in _Explainable Artificial Intelligence_, ed. by L. Longo, S. Lapuschkin, C. Seifert (Springer, Berlin, 2024), pp. 440–464],
  [B. Felderer, L. Repke, W. Weber, J. Schweisthal, L. Bothmann, Predicting the validity and reliability of survey questions (2024). https://doi.org/10.31219/osf.io/hkngd],
  [A. Fisher, C. Rudin, F. Dominici, All models are wrong, but many are useful: Learning a variable's importance by studying an entire class of prediction models simultaneously. J. Mach. Learn. Res. 20(177), 1–81 (2019)],
  [N. Frosst, G.E. Hinton, Distilling a neural network into a soft decision tree, in _Proceedings of the First International Workshop on Comprehensibility and Explanation in AI and ML 2017 co-located with 16th International Conference of the Italian Association for Artificial Intelligence (AI*IA 2017)_, Bari, November 16th and 17th, 2017, vol. 2071. CEUR Workshop Proceedings, ed. by T.R. Besold, O. Kutz. CEUR-WS.org (2017)],
  [D. Hume, _An Enquiry Concerning Human Understanding_ (1748)],
  [M. Lang, M. Binder, J. Richter, P. Schratz, F. Pfisterer, S. Coors, Q. Au, G. Casalicchio, L. Kotthoff, B. Bischl, mlr3: a modern object-oriented machine learning framework in R. J. Open Source Software 4(44), 1903 (2019)],
  [J. Lei, M. G'Sell, A. Rinaldo, R.J. Tibshirani, L. Wasserman, Distribution-free predictive inference for regression. J. Am. Stat. Assoc. 113(523), 1094–1111 (2018)],
  [C. Leininger, S. Rittel, L. Bothmann, Overcoming fairness trade-offs via pre-processing: a causal perspective (2025). https://arxiv.org/abs/2501.14710],
  [D.K. Lewis, _Counterfactuals_ (Blackwell, Hoboken, 1973)],
  [C. Molnar, _Interpretable Machine Learning_, 2nd edn. (2022). https://christophm.github.io/interpretable-ml-book],
  [C. Molnar, G. König, J. Herbinger, T. Freiesleben, S. Dandl, C.A. Scholbeck, G. Casalicchio, M. Grosse-Wentrup, B. Bischl, General pitfalls of model-agnostic interpretation methods for machine learning models, in _xxAI – Beyond Explainable AI: International Workshop_, ed. by A. Holzinger, R. Goebel, R. Fong, T. Moon, K.-R. Müller, W. Samek (Springer, Berlin, 2022), pp. 39–68],
  [F. Pfisterer, W. Siyi, M. Lang, mlr3fairness: fairness auditing and debiasing for 'mlr3' (2023). https://CRAN.R-project.org/package=mlr3fairness. R package version 0.3.2],
  [K. Simonyan, A. Vedaldi, A. Zisserman, Deep inside convolutional networks: visualising image classification models and saliency maps. CoRR, abs/1312.6034 (2013). https://api.semanticscholar.org/CorpusID:1450294],
  [C. Strobl, A.-L. Boulesteix, T. Kneib, T. Augustin, A. Zeileis, Conditional variable importance for random forests. BMC Bioinform 9(1), 307 (2008)],
))
