#import "../style.typ": *

#chapter("第 6 章　超参数调优与优化应用", authors: ("Thomas Bartz-Beielstein",))

#abstract[本章反思超参数调优（Hyperparameter Tuning，HPT）的优势、使用意义及其缺点。特别地，本章说明即使 HPT 运行得完美无缺，把人类留在回路中仍然多么重要。本章呈现一组 HPT 研究。首先描述机器学习（ML）与深度学习（DL）中的 HPT 应用，特别关注自动化 ML、神经架构搜索以及组合方法。接着介绍 HPT 软件。最后讨论基于模型的方法，尤其是序列参数优化工具箱（Sequential Parameter Optimization Toolbox，SPOT）的应用。]

== 6.1　代理优化

从 20 世纪 60 年代开始，响应面方法（Response Surface Methodology，RSM）与相关实验设计（Design of Experiments，DOE）方法从工程领域（例如物理学、农业、化学和航空航天）转移到计算机科学（Montgomery 2017）。随着计算能力不断增强，计算机模拟、科学计算和计算统计变得日益重要（Gentle et al. 2004；Strang 2007）。Kleijnen（1987）以非常易懂的方式为模拟从业者总结了这些思想和方法。在计算机模拟取代昂贵的实验室实验之后，这些计算机模拟本身又被更廉价的计算机模型所替代：出现了模仿复杂数值计算的代理模型（surrogate models，简称 surrogates）。从地质统计学中计算机实验汲取思想的 Kriging 代理（或高斯过程（Gaussian Process，GP），又称贝叶斯优化（Bayesian Optimization，BO））具有广泛的适用性，特别是在需要预测的领域。今天，GP 模型被用作工程和 ML 中各类应用的强大预测器。GP 方法已在许多领域取代经典回归方法。Santner et al.（2003）、Forrester et al.（2008b）与 Gramacy（2020）在这一领域写下了开创性著作。在全局优化中，高效全局优化（Efficient Global Optimization，EGO）成为一种非常流行的方法（Schonlau 1997；Jones et al. 1998）。Emmerich（2005）表明，在评估耗时的情况下，代理可以显著加速进化多目标优化算法。

SPOT 是最早把经典回归、代理优化（Kriging）以及特别针对非连续变量的决策树结合起来优化算法（超）参数的方法之一（Bartz-Beielstein et al. 2004, 2005）。应用于进化计算（Evolutionary Computation，EC）中的超参数优化时，参见例如 Lobo et al.（2007）；文集 *Experimental Methods for the Analysis of Optimization Algorithms* 收录了该领域的重要文献（Bartz-Beielstein et al. 2010）。例如，以下贡献为 HPT 的重要发展铺平了道路：

- Ridge and Kudenko（2010）描述了经典 DOE 方法，例如如何为算法基准测试建立实验设计。
- Hutter et al.（2010b）的序列基于模型的优化（Sequential Model-Based Optimization）一文为 ML 中的代理优化奠定了基础，并催生了诸如 SMAC（Sequential Model-Based Optimization for General Algorithm Configuration，Hutter et al. 2010a）之类的软件工具。
- 迭代竞赛法（Iterative Racing，IRACE）是 Iterated F-race 方法的推广，也是自动配置优化算法的另一流行工具（Birattari et al. 2009）。

代理优化是复杂优化问题（尤其是连续变量问题）的事实标准。Bartz-Beielstein and Zaefferer（2017）提出了基于 Kriging 的连续与离散优化方法。虽然代理模型在连续优化领域已经成熟，但在具有离散或组合解表示的更复杂搜索空间中的应用较少（Zaefferer et al. 2014）。Zaefferer（2018）的博士论文填补了这一空白，表明只要候选解之间有相似性度量，Kriging 等代理模型就可以扩展到任意问题类型。今天，代理优化既应用于工程领域，也应用于计算机科学，例如用于 HPT。

#exmp("混合离散问题", [
  许多真实世界优化问题考虑序数整数、类别整数、二元变量、排列、字符串、树或一般图结构的优化。这些真实世界问题构成复杂的搜索空间，需要深入理解底层解表示。

  其中一些（例如整数）更适合用经典优化算法处理；另一些（例如树）必须用专门开发的优化算法处理。一般而言，求解这类问题通常需要大量目标函数评估。然而在许多工程问题中，单次评估基于实验分析或数值分析，这会带来显著的时间或资源成本。

  基于代理模型的优化（Surrogate Model Based Optimization，SMBO）旨在同时应对复杂的变量结构与有限的预算。序列参数优化（Sequential Parameter Optimization，SPO）通过预算分配过程识别全局最优，该过程最大化有希望区域中的信息增益。Gentile et al.（2021）提出了一种使用代理处理混合离散优化问题的高效方法。
])

#exmp("阿尔茨海默病", [
  Bloch and Friedrich（2021）使用 ML 进行阿尔茨海默病的早期检测，尤其基于磁共振成像。作者使用 BO 来时间高效地为随机森林（Random Forest，RF）和极端梯度提升（Extreme Gradient Boosting，XGBoost）模型寻找良好超参数；这些模型分别基于四个和七个超参数，并有望取得良好分类结果。这些模型用于区分阿尔茨海默病神经影像倡议数据集中轻度认知障碍受试者是否会在前瞻性随访中转化为阿尔茨海默病。

  结果显示，使用 BO 训练的模型与网格搜索训练的模型具有相当的交叉验证（Cross Validation，CV）分类精度，而 BO 更省时。与本书介绍的方法（以及许多其他 BO 研究）类似，BO 的初始组合通过拉丁超立方设计（Latin Hypercube Design，LHD）和随机初始化设定。此外，许多使用 BO 训练的模型在独立测试数据集上的分类结果优于基于网格搜索的模型。最佳模型是用 BO 训练的 XGBoost 模型。
])

#exmp("电梯仿真与优化", [
  现代电梯系统由电梯群控制器控制，它为各电梯轿厢分配运行与停靠策略。设计合适的电梯群控制（Elevator Group Control，EGC）策略因诸多原因具有挑战性，其中一个原因是优化目标相互冲突。Vodopija et al.（2022）通过建立相应的约束多目标优化问题来处理该任务，并且与这一领域的大多数研究不同，他们使用真正的多目标优化方法来求解，能够找到帕累托最优解的近似。

  具体而言，他们应用了五种带有默认约束处理技术的多目标优化算法，并展示了它们在优化九个不同复杂度电梯系统的 EGC 时的性能。SPO 被用于调优算法参数。实验结果证实了所提方法的可扩展性，并表明配备约束支配原则的 NSGA-II 在测试 EGC 系统上性能最佳。所提出的问题表述与方法学使人能更好地理解 EGC 设计问题，并为参与决定电梯系统配置与控制策略的利益相关者提供有洞见的信息。
])

#exmp("信息物理生产系统", [
  Bunte et al.（2019）为信息物理生产系统（Cyber-physical Production Systems，CPPS）中的人工智能（Artificial Intelligence，AI）开发了一种认知架构。该架构的目标是减少 AI 算法在 CPPS 中的实现工作量。声明式用户目标与所提供的算法知识库使动态流水线编排与配置成为可能。一个大数据平台实例化流水线并监控 CPPS 的性能，以便通过认知模块进一步评估。因此，认知模块能够在不同用例中为流程流水线选择可行而稳健的配置。此外，它还能基于模型质量和资源消耗自动调整模型与算法。认知模块还实例化额外流水线，在测试函数上评估不同类别的算法。
])

#exmp("医院资源规划", [
  流行病对医疗机构构成严峻挑战。为支持科隆地区卫生当局的资源规划，Bartz-Beielstein et al.（2021a）创建了基于离散事件仿真的容量规划工具 BaBSim.Hospital。仿真的预测质量由 29 个参数决定，其合理的默认值是在与医疗专业人员讨论后得到的。Bartz-Beielstein et al.（2021b）旨在通过代理优化方法和深入的敏感性分析来研究和优化这些参数，以改进 BaBSim.Hospital。

  由于 SMBO 是通过仿真进行优化的默认方法，应用领域还有许多其他例子；例如 Waibel et al.（2019）提出了为计算昂贵的、基于仿真的优化问题选择搜索启发式已调优超参数的方法。
])

== 6.2　机器学习与深度学习中的超参数调优

与优化中的 HPT 不同——在那里目标函数及其相关输入参数对调优器而言是明确规定的——ML 中的情况更为复杂。如图 2.2 所示，调优器面对多个损失函数、指标和数据集。正如 2.3 节所讨论的，这个问题没有明确答案。

此外，ML 中的情况比优化更具挑战性，因为 ML 方法的复杂度不断增加。尽管对特定问题（尤其是具备领域知识时），支持向量机（Support Vector Machine，SVM）或弹性网（Elastic Net，EN）等方法在严格的时间和计算约束下可能无法被更复杂的方法击败。在这些界定良好的设定中，手工设计的 SVM 核方法不会被复杂方法击败。因此，在某些定义明确的领域，SVM 及相关浅层方法仍可被视为高效方法。

随着计算能力与内存增加，越来越复杂的方法受到欢迎。一些 ML 标准方法评估成本低廉，例如决策树（Decision Tree，DT）；模型复杂度与性能不断提高：RF 取代了简单树，甚至 XGBoost 等更复杂的方法也被视为最先进技术。

当把深度神经网络（Deep Neural Network，DNN）纳入考虑时，情况变得更加严峻：模型复杂度没有上限。因此，HPT 正迅速发展以追赶这种爆炸式增长的模型复杂度。人们提出了既有 HPT 分支的新分支与扩展，例如组合算法选择与超参数优化（Combined Algorithm Selection and Hyperparameter optimization，CASH）、神经架构搜索（Neural Architecture Search，NAS）、自动化超参数与架构搜索（Automated Hyperparameter and Architecture Search，AutoHAS）以及更多“Auto-\*”方法（Thornton et al. 2013；Dong et al. 2020）。新 ML 与 DL 的丛林伴随着大量 HPT 方法与相关软件工具。Hutter et al.（2019）给出了自动化机器学习（Automated Machine Learning，AutoML）的综述。

虽然 DL 长期是 AI 的一部分——最早的思想可追溯到 20 世纪 40 年代——但它的突破发生在 2010 年代初（McCulloch and Pitts 1943；Krizhevsky et al. 2012）。自 2012 年以来，卷积神经网络（Convolutional Neural Network，CNN）成为计算机视觉与图像分类中的主导方法。与此同时，DL 也被应用于若干其他领域，例如自然语言处理（Natural Language Processing，NLP）。DL 方法在广泛的应用中超越了 SVM 等标准 ML 方法（Chollet and Allaire 2018）。虽然为 SVM 等浅层方法寻找良好超参数可能很有挑战性，但 DL 方法显著增加了难度，因为它们使超参数空间的维度爆炸式增长。

因此，值得考察为 DL 开发的 HPT 策略。例如，Snoek et al.（2012）使用加拿大高级研究所 10 类（CIFAR-10）数据集——包含 10 个类别的 60,000 张 $32 × 32$ 彩色图像——来优化 CNN 的超参数。Bergstra et al.（2013）提出了一种元建模方法以支持自动化超参数优化（Hyperparameter Optimization，HPO），目标是提供替代手工调参的实用工具。他们优化了一个三层 CNN。Eggensperger et al.（2013）收集了一个 HPO 基准库，并评估了三种 BO 方法。Zoph et al.（2017）研究了一种设计 CNN 架构的新范式，描述了在感兴趣的数据集（例如 ImageNet 分类数据集）上优化这些架构的可扩展方法。

下面的例子描述了 DL 中 HPT 的典型方法。

#exmp("DL 中稳健而高效的超参数优化", [
  Falkner et al.（2018）优化了六个超参数，它们控制全连接 DNN 的训练过程（初始学习率、批大小、dropout、学习率的指数衰减因子）和架构（层数、每层单元数），针对从 OpenML 收集的六个不同数据集（Vanschoren et al. 2014），见表 6.1。作者使用代理 DNN 作为直接训练网络的替代。为构建该代理，他们对每个数据集采样了 10 000 个随机配置，训练 50 个 epoch，并记录每个 epoch 后的分类误差以及总训练时间。随后拟合两个独立 RF 模型，以所用超参数配置为函数来预测这两个量。Falkner et al.（2018）指出，Hyperband（HB）起初比普通 BO 方法表现好得多，相对于随机搜索（Random Search，RS）实现了大约三倍的加速。

  本研究使用了人工玩具函数，并且由于 BO 在高维混合连续与类别配置空间上表现不佳，他们使用一个简单的计数 1 问题来分析该问题。
])

#tab("6.1", [典型 HPT 研究的要素：Falkner et al.（2018）定义的全连接网络的超参数与架构选择。], {
  set text(size: 8.2pt)
  set par(first-line-indent: 0pt, leading: 0.62em, spacing: 0pt)
  let rows = (
    ([批大小], [$2^3$], [$2^8$], [是]),
    ([Dropout 率], [0], [0.5], [否]),
    ([初始学习率], [$1"e"-6$], [$1"e"-2$], [是]),
    ([指数衰减因子], [$-0.185$], [0], [否]),
    ([隐藏层数], [1], [5], [否]),
    ([每层单元数], [$2^4$], [$2^8$], [是]),
  )
  table(
    columns: (auto, auto, auto, auto),
    stroke: none,
    column-gutter: 0.55em,
    row-gutter: 1.6pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*超参数*], [*下界*], [*上界*], [*对数变换*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

#tips("处理混合连续、类别与组合配置空间", [
  Zaefferer et al.（2014）详细讨论了这些话题。Bartz-Beielstein and Zaefferer（2017）的开创性论文分析了如何为离散（以及连续）优化问题实现 BO。此外，Zaefferer（2018）对该主题进行了深入处理。在实践中，SPOT 可以处理类别变量与混合变量，如 4.5 节所述。排列、字符串或图等组合问题可以用 R 包 CEGO（Zaefferer 2021）处理。
])

Kedziora et al.（2020）分析了这些系统由什么构成，并综述了 HPO 的发展，例如多组件模型、神经网络（Neural Network，NN）架构搜索、自动化特征工程、元学习、多级集成、多目标评估、灵活的用户参与以及泛化原则等，这里仅举几例。

Wistuba et al.（2019）描述了如何把复杂 DL 架构看作少数元素（所谓单元 cell）的组合，这些单元重复以构建完整网络。Zoph and Le（2016）率先提出基于单元的方法，即关于 NN 架构的决策是元操作集合及其在单元内的排列。另一个有趣的例子是 Auto-Keras 包实现的保函数态射（function-preserving morphisms），用于有效遍历潜在网络（Jin et al. 2019）。

NAS 的讨论见 Elsken et al.（2019）。Mazzawi et al.（2019）引入了一个 NAS 框架来改进关键词唤醒与口语语言识别模型。Lindauer and Hutter（2020）描述了用于 NAS 的 AutoML。

由于优化器会显著影响 DNN 性能，近年来发表了一些专注于优化器的调优研究：Schneider et al.（2019）引入了一个称为深度学习优化器基准套件（Deep Learning Optimizer Benchmark Suite，DeepOBS）的基准框架，它包括广泛的真实 DL 问题和评估优化器的标准化流程。Schmidt et al.（2020）对十五种特别流行的 DL 优化器进行了广泛的标准化基准测试。

Menghani（2021）综述了 DL 效率的核心领域，例如涵盖建模技术、基础设施与硬件，并附有基于实验的指南及供从业者优化模型训练与部署的代码。

可调性（tunability，见定义 2.26）是一个有趣的概念，值得在 HPT 语境中提及（Probst et al. 2019a）。其希望在于：识别可调超参数（即模型性能对其特别敏感的超参数）将使其他设置可以被忽略，从而缩小超参数搜索空间。遗憾的是，可调性强烈依赖于数据集 $(X, Y)$ 的选择，这使结果的泛化非常困难。

Bischl et al.（2021a）给出了 HPO 的综述。

== 6.3　HPT 软件工具

HPT 软件工具领域正在迅速发展。除本书讨论的 SPOT 之外，还开发了若干其他超参数优化软件包。我们将列出那些表现出一定连续性、并有望在不久的将来仍然可用的软件包。

`irace` 包实现了 Iterated Race 方法，它是 Iterated F-race 方法的推广，用于自动配置优化算法。通过为给定的一组优化问题实例寻找最合适的设置来调优超参数。它建立在 Birattari et al.（2009）的 `race` 包之上，并以 R 实现（López-Ibáñez et al. 2016）。

迭代优化启发式分析器（Iterative Optimization Heuristics profiler，IOHprofiler）是一个用于优化启发式的基准测试与性能分析工具，由两个主要组件构成（Doerr et al. 2018）：迭代优化启发式分析器（IOHanalyzer）提供交互式环境，按各种准则评估算法性能，例如通过固定目标运行时间分布与固定预算函数值（Wang et al. 2022）。实验平台迭代优化启发式实验器（IOHexperimenter）旨在简化性能数据的生成。其日志功能允许追踪算法参数的演化，使该工具特别适用于分析、比较和设计带有（自）适应超参数的算法。Balaprakash et al.（2018）提出了 DeepHyper，这是一个 Python 包，为实现和研究可扩展的超参数搜索方法提供通用接口。Karmanov et al.（2018）创建了 DL 框架的“罗塞塔石碑”，使数据科学家能够轻松地把专长从一个框架迁移到另一个框架。他们提供了跨 GPU（可能是不同 CUDA 版本与精度）以及跨语言（Python、Julia、R）比较的通用设置。O’Malley et al.（2019）提出了 Keras tuner，一个用于 Keras 与 TensorFlow（TF）2.0 的超参数调优器，可用的调优器为 RS 与 Hyperband。Mendoza et al.（2019）引入了 Auto-Net，一个通过 SMAC 自动配置 NN 的系统，遵循与 Auto-WEKA 和 Auto-sklearn 相同的 AutoML 方法。Zimmer et al.（2020）开发了 Auto-PyTorch，一个自动化深度学习（Automated Deep Learning，AutoDL）框架，使用贝叶斯优化 HyperBand（BOHB）作为后端来优化完整 DL 流水线，包括数据预处理、网络训练技术和正则化方法。Mazzawi and Gonzalvo（2021）提出了 Google 的 Model Search，一个用于基于 TF 寻找最优 ML 模型的开源平台，它并不聚焦于特定领域。

遗憾的是，这些软件工具中许多来自有限期资助的研究项目。当项目结束（并且开发者成功完成博士学业）后，软件包将不再维护。尽管这一领域充满动态性与易变性，我们仍不回避对可用软件工具作一概述。表 6.2 给出了概览，它应被视为不完整的快照，而不是该领域的全貌。

#tab("6.2", [HPT 与 HPO 方法概览。], {
  set text(size: 7.6pt)
  set par(first-line-indent: 0pt, leading: 0.58em, spacing: 0pt)
  let rows = (
    ([AutoPyTorch], [全自动 DL（AutoDL）], [BOHB], [Zimmer et al. (2020)]),
    ([Auto-Sklearn], [自动化 ML 工具包], [BO、元学习与集成构建], [Feurer et al. (2020)]),
    ([Auto-WEKA], [搜索正确的 WEKA ML 算法并优化其超参数], [BO], [Kotthoff et al. (2017)]),
    ([BOHB], [分布式 HB], [BO 与基于 bandit 的方法], [Falkner et al. (2018)]),
    ([CAVE], [报告生成], [EDA、参数重要性分析], [Biedenkapp et al. (2018)]),
    ([DEHB], [黑盒优化], [HB、DE], [Awad et al. (2021)]),
    ([Google's model search], [构建于 TF 之上，架构搜索、多个训练器、搜索算法、迁移学习算法；用于存储 ML 与 DL 模型的数据库], [—], [Mazzawi and Gonzalvo (2021)]),
    ([Hyperopt], [用于串行和并行优化的 Python 库，可处理实值、离散和条件维度], [RS 与 TPE], [Bergstra et al. (2013), Koehrsen (2018)]),
    ([IOHprofiler, IOHanalyzer, IOHexperimenter], [分析与可视化 IOH 的经验性能，交互式绘图、统计评估、报告生成], [R 包 Shiny、Plotly、Rcpp], [Doerr et al. (2018), Wang et al. (2022)]),
    ([irace], [启发式、优化与决策算法的自动配置，针对给定问题实例集寻找算法适当设置], [迭代竞赛], [López-Ibáñez et al. (2016)]),
    ([keras tuner], [Keras/TF 的超参数调优器], [RS、HB], [O’Malley et al. (2019)]),
    ([mlmachine], [以 Hyperopt 为基础开展实验], [BO], [Koehrsen (2018)]),
    ([Optuna], [ML 软件框架], [TPE、RS、网格搜索、CMA-ES], [Akiba et al. (2019)]),
    ([Ray-Tune], [PyTorch、XGBoost、MXNet、Keras 及其他框架], [封装 HyperOpt、SigOpt、Dragonfly、Facebook Ax 等开源优化库], [Liaw et al. (2018)]),
    ([SMAC], [算法配置工具], [BO、竞赛机制], [Lindauer et al. (2022)]),
    ([SPOT], [代理优化], [多种代理与优化器、BO、RSM], [Bartz-Beielstein et al. (2017)]),
  )
  table(
    columns: (1.05fr, 1.9fr, 1.35fr, 1.1fr),
    stroke: none,
    column-gutter: 0.4em,
    row-gutter: 1.3pt,
    align: (left + top, left + top, left + top, left + top),
    table.hline(stroke: 0.8pt + luma(40)),
    [*软件*], [*应用*], [*方法*], [*文献*],
    table.hline(stroke: 0.5pt + luma(90)),
    ..rows.map(((a, b, c, d)) => (a, b, c, d)).flatten(),
    table.hline(stroke: 0.5pt + luma(40)),
  )
})

== 6.4　总结与讨论

由于计算能力增强，算法与模型复杂度不断增长到新的区域。理解复杂神经网络的工作机制越来越重要。综合起来可以清楚看到：

+ 需要超参数调优；
+ 代理优化是一种高效方法，它可以加速搜索；
+ 混合变量类型（连续、离散）使超参数调优更加困难。特别是不同超参数之间的依赖关系带来了新挑战。

为结束本章，我们想提及对 HPT 的相关批评。一些作者甚至声称，广泛的 HPT 根本没有必要。例如，Erickson et al.（2020）引入了一个框架（AutoGluon-Tabular），“只需一行 Python 就能在未处理的表格数据集（如 CSV 文件）上训练高度准确的机器学习模型”。AutoGluon-Tabular 集成若干模型并把它们堆叠多层。作者声称 AutoGluon-Tabular 优于 TPOT、H2O、AutoWEKA、auto-sklearn、AutoGluon 与 Google AutoML Tables 等 AutoML 平台。

Choi et al.（2019）进行了一项非常值得推荐的研究，他们提出了一个一阶优化方法分类体系。此外，Choi et al.（2019）证明了优化器比较对超参数调优协议的敏感性：“只需修改超参数调优协议，就可以轻易改变优化器排名。”这些结果对某些经验比较方式所得结论的实际相关性提出了严肃质疑。他们还声称，研究 NN 优化器的工作与训练 NN 解决特定问题的工作在调优协议上往往不同。

Yu、Sciuto、Jaggi、Musat 与 Salzmann（Yang and Shami）声称，所评估的最先进 NAS 算法并没有以显著幅度超过 RS，甚至在循环神经网络（Recurrent Neural Network，RNN）搜索空间中表现更差。

Balaji and Allen（2018）报告了尝试执行自动 ML 框架时遇到的诸多问题。例如，关于随机过程，作者指出：“一个常见失败发生在大型多类分类任务中，其中一个类别完全落在训练–测试划分的一侧。”

Li and Talwalkar（2019）指出以下几点是必要的：（i）能准确量化 NAS 方法性能增益的更好基线；（ii）通过移除网络部分来了解 NN 的消融研究，以分离单个 NAS 组件的影响；（iii）能建立信任并促进科学进步的可复现结果。

Liu（2018）评论道：“对大多数现有 AutoML 工作而言，无论外层算法的层数有多少，最外层的配置肯定是由人类专家完成的。”人类专家被推移到更高层次，但仍然留在回路中。当前 AutoML 系统缺乏洞见（Drozdal et al. 2020）甚至达到这样的地步：一些用户宁愿手动调优，因为他们相信自己能从这个过程中学到更多（Hasebrook et al. 2022）。

认真对待这些批评，我们可以得出结论：ML/DL 方法与 HPT 过程的透明性和可解释性都是必需的。这一结论在安全关键应用中变得非常重要，例如安全关键基础设施（饮用水）、医学或自动驾驶。

但一般而言，我们可以得出结论：HPT 是理解 ML 与 DL 方法的宝贵工具，在某些情况下甚至是必需的。最后但同样重要的是：HPT 工具可以帮助建立对 AI 系统的信任。

#block(width: 100%, above: 1.2em, below: 0.6em, stroke: (top: 0.5pt + luma(170), bottom: 0.5pt + luma(170)), inset: (y: 6pt), {
  set par(first-line-indent: 0pt, leading: 0.70em, spacing: 0.35em)
  set text(size: 8.6pt, fill: luma(60))
  [开放获取 本章依据知识共享署名 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by/4.0/")[http://creativecommons.org/licenses/by/4.0/]）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供知识共享许可协议链接，并说明是否作了修改。]
  parbreak()
  [本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可协议中，且您的预期使用未获法定条例许可或超出许可使用范围，则需直接向版权持有人取得许可。]
})
