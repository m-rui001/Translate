#import "../template.typ": *
#import "../cetz_ch11.typ": *

// ============================================================
//  第 11 章  用于统计匹配的自动化机器学习流水线
// ============================================================

#chapter-head(11, [用于统计匹配的自动化机器学习流水线], [An Automated Machine Learning Pipeline for Statistical Matching])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *特蕾莎·金茨勒*（Theresa Küntzler）\
    德国复兴信贷银行（KfW），德国美因河畔法兰克福
  ]
]

== 11.1　引言

官方统计的使命是就广泛主题提供数据与信息，同时除其他事项外确保高质量标准（Saidani et al. 2023; European Statistical System Committee 2019; Saidani and Dumpert 2025）。与此同时，为了减轻公众的财务负担和对信息提供者的要求，适度节约是可取的。除了高质量标准和审慎预算的需要之外，对官方统计的第三项日益增长的要求是及时性。特别是在新冠大流行之后，对快速、稳健信息以及官方统计适应新数据需求的需要有所增加（Commission Future Statistics 2024）。合并多个数据源、从而多次使用同一数据，为落实上述节约提供了机会，使资源得到有效利用以满足预算约束。同时，把若干已有数据源结合起来，可以在必要时以相对较短的时间扩展官方统计提供的信息服务（例如 D'Alberto and Raggi 2024; Lewaa et al. 2021; D'Orazio 2019a）。

统计匹配是一种数据合并技术，当所关注的两个数据源并不覆盖完全相同的实体、当没有共同标识符来链接观测、或当其他链接技术受到法律限制时，它特别有用。粗略地说，统计匹配旨在把关于某个所关注变量的信息从一个文件（称为供体文件）转移到第二个文件（称为接收方文件）。这是通过估计一个模型来实现的：该模型基于两个数据集中都有的特征，利用供体数据预测所关注变量。这些特征常常可以是一系列社会人口学变量。在最后一步，该模型应用于接收方数据（Rässler 2012）。经典的建模策略包括使用最近邻方法（例如 D'Orazio 2019a; European Commission et al. 2017; Abello and Phillips 2004）或回归模型（例如 Webber and Tonkin 2013）。在本章中，我提出使用若干其他非参数算法，它们通常被称为经典机器学习策略。这些算法已被证明在预测非线性关系方面具有巨大潜力。然而，在统计匹配文献中，特别是在官方统计中，这类模型很少被探索和使用。

为把机器学习用于统计匹配，本文提出一个统计匹配流水线。#footnote[该项目完全是在德国联邦统计局开发的。] 该流水线自动化整个流程：从数据摄取，经过一系列数据预处理步骤，训练、调优和比较多种潜在建模策略，估计最终模型，进行匹配本身，并以一份关于供体与接收方数据、匹配过程和匹配数据的综合报告收尾。该方法包含若干考虑，以评估匹配过程的质量，并确保官方统计所期望的高方法论标准。特别是，使用嵌套重采样策略来评估哪种算法可能最适合手头的数据与问题（Bischl et al. 2023; Becker et al. 2024）。统计匹配流水线的代码已向公众开放（Küntzler 2024）。流水线的早期阶段是与奥利弗·豪克（Oliver Hauke）合作开发的。在同一项目中，还研究了联邦学习——另一种现代模型估计策略——在官方统计中的适用性（Stock et al. 2023）。

本章的贡献有两方面：第一，我呈现统计匹配流水线，它在很高程度上自动化匹配过程；第二，我提出机器学习技术在统计匹配中的有用性，并提供证据比较统计匹配流水线与其他匹配策略以及人工驱动过程的性能。

第 11.2 节简要介绍该方法并回顾官方统计中的近期应用。在第 11.3 节中，我逐步介绍统计匹配流水线，以及实现的技术细节。第 11.4 节与第 11.5 节通过一项模拟研究和对一个非自动化项目的复现，提供统计匹配流水线性能的经验证据。第 11.6 节总结全章。

== 11.2　文献综述

=== 11.2.1　方法

所提出的流水线旨在执行统计匹配。统计匹配是一种向数据集添加变量的技术，这些变量最初只存在于第二个数据源中。两个来源都由从同一总体抽取的不同样本所收集的数据组成，但由于总体规模大、选择概率小，它们不太可能覆盖相同的观测（Marella and Pfeffermann 2019）。

形式化地，设想两个独立样本：所谓供体样本 $A$，规模为 $n_A$；以及接收方样本 $B$，规模为 $n_B$。假设两个样本都来自同一个由独立记录 $(x_i, y_i, z_i)$ 构成的总体，其特征为联合密度函数 $f(x, y, z; Theta)$，依赖于参数向量 $Theta$。需要合并的原因在于，并非所有变量 $(X, Y, Z)$ 都在两个样本中同时被观测。具体而言，样本 $A$ 只包含其单元在变量 $(X, Z)$ 上的观测，而样本 $B$ 只包含 $(Y, Z)$ 观测（Marella and Pfeffermann 2019; Rässler 2012）。然而，变量 $X$ 与 $Y$ 之间的关联令人感兴趣，却未被联合观测。所提出的统计匹配流水线应用的统计匹配技术，是估计一个模型，利用两个数据集中都有的特征（即上述集合 $Z$），预测在供体数据中观测到的所关注变量 $X$。随后，所估计模型应用于接收方数据 $B$，利用共享特征 $Z$ 为 $B$ 中每个观测估计 $hat(X)$。结果是一个所谓的合成数据集 $hat(B)$，由 $(Y, Z, hat(X))$ 组成。

为使这一过程产生有效结果，它依赖一个核心而强有力的假设（在多个假设之中）：条件独立假设（CIA）。该假设使识别问题得以解决——识别问题指出，最初两个从未一起观测的变量 $X$ 与 $Y$ 之间的条件关联无法从给定数据中估计（Rubin 1974; Rässler 2003）。然而，假设 $X$ 与 $Y$ 在给定联合观测变量 $Z$ 的条件下条件独立，识别问题便可解决。该假设使把联合分布 $f(x, y, z; Theta)$ 的识别分解为可由观测数据解决的更小估计问题成为可能（Rubin 1974; D'Alberto and Raggi 2024; Rässler 2004, 2003）。

对基于条件独立假设的统计匹配应用的一个常见批评是：尽管条件独立假设在理论上解决了识别问题，但在实践中该假设很少完全成立。此外，条件独立假设无法检验。从业者只能依靠一系列检查来表明匹配成功，从而表明条件独立假设有效。大多数检查支持 Rässler (2012, 2004) 提出的统计匹配第四（也是最低）级有效性：边缘分布的保持。匹配过程之后，$X$ 与 $Z$ 的边缘分布和联合分布在两个文件中应当相似，即在比较供体样本与匹配后的接收方样本时，$f_(hat(X)) = f_X$ 且 $f_(hat(X) Z) = f_(X Z)$。其他三个统计有效性层级仍无法检验。第三级要求保持相关结构；第二级要求保持所有变量的联合分布（$f_(hat(X), Y, Z) = f_(X, Y, Z)$）；第一级也是最高级，则通过保持个体值得到满足。

除了四级有效性之外，另一个关于成功匹配前景的有趣指标是 $Z$ 对 $X$ 与 $Y$ 的预测能力或相关结构（Rässler 2004; Rodgers 1984）。第一，相当明显的是，只有当 $Z$ 包含 $X$ 的良好预测变量时，才可能构建良好的预测模型。如果 $Z$ 不包含或只包含很少关于 $X$ 的信息，匹配注定失败。此外，$Z$ 还必须包含关于 $Y$ 的相关信息，才能实现或至少近似条件独立。对于无法完全建立条件独立的情形，Rässler (2004) 给出了一个很好的例子，说明如何基于观测到的相关结构 $rho_(Z X)$ 与 $rho_(Z Y)$ 构造合理相关区间 $rho_(X Y)$。不过，要使这一点有信息量，观测到的相关仍必须很高（Rässler 2004; Rodgers 1984; Kadane 2001）。然而，当数据结构复杂且高维时，估计此类界限有问题或不可行（Rässler 2004）。

一旦按上述方式理解统计匹配，它与相关方法记录链接的区别就清楚了：尽管统计匹配与记录链接的两个数据源都来自同一目标总体，但记录链接所依据的假设是两个来源覆盖相同的观测。因此，记录链接的目标是在两个数据集中找到相同观测的匹配，并生成一个包含共享且直接观测信息的完整文件（Rässler 2012; Rodgers 1984）。相反，统计匹配的目的是创建一个合成数据集，其中包含基于利用供体数据构建的模型对接收方数据集中观测的合理预测（Eurostat 2023）。

在方法上，统计匹配也可以应用于混合场景：其中一些观测在两个数据集中都被覆盖，但两个来源也包含不同的观测。然而，把来自不同来源的数据链接到同一观测单元可能受到更强的法律限制，在把统计匹配应用于此类混合场景之前需要仔细考虑。

本章所用术语的定义尤为重要，因为文献中术语的使用并不一致。统计匹配也被称为数据融合（Cielebak and Rässler 2014; Lewaa et al. 2021; Rässler 2004）或合成匹配（D'Orazio 2019b），而精确匹配是用于上文所述记录链接的另一个术语。数据集成最常被用作统计匹配与记录链接的总称（Lewaa et al. 2021），但也只作为记录链接的同义词出现（Cielebak and Rässler 2014）。更复杂的是，即便直译成其他语言也可能导致术语定义的偏移（Cielebak and Rässler 2014）。为避免混淆，我将在全章严格使用统计匹配一词，不使用潜在同义词。上文所述并在本章使用的术语是该主题研究中最广泛接受的（Marella and Pfeffermann 2019; Rässler 2012; Lewaa et al. 2021; Eurostat 2023）。

=== 11.2.2　统计匹配的演进

统计匹配从起源到现在的演进由 D'Alberto and Raggi (2024) 详细描述，其中包括相关论文与应用的全面清单。下面给出简要概述：官方统计中合并两个数据集的一个非常早的应用是“1966 合并文件”。奥克纳（Okner 1972）观察到一种新的“对大量分解的经济与人口信息的有效需求”（Okner 1972, 第 325 页）。为满足这一需求，来自 1967 年经济机会调查的人口数据与纳税申报数据合并，使得能够在一系列人口群体中观测收入分布。

1980 年代，罗杰斯（Rodgers 1984）对在未满足某些假设时匹配文件的有效性提出重要关切，这又危及所有基于匹配文件的后续分析（D'Alberto and Raggi 2024）。尽管存在方法论批评，美国和加拿大的官方统计仍在若干应用中使用统计匹配（D'Alberto and Raggi 2024）。大致同一时期在欧洲，直到 1990 年代末，统计匹配主要用于法国和德国的营销与市场研究领域，通常是把电视收视与其他数据整合（D'Alberto and Raggi 2024; Rässler 2012）。

统计匹配的系统理论框架在 1990 年代和 2000 年代初发展起来（D'Alberto and Raggi 2024），由 Rässler (2012, 2004, 2003) 和 D'Orazio et al. (2006a) 大力推动。从那时起，统计匹配在研究研究和官方统计中常用于整合多个来源的数据（概述见 Beck et al. (2018)、D'Alberto and Raggi (2024) 及其中的参考文献）。

过去二十年官方统计中的应用涵盖多种主题。收入、家庭支出与生活条件备受关注，因为欧盟收入与生活条件统计（EU-SILC）是统计匹配的常见目标（European Commission et al. 2017; Beck et al. 2018; Schaller 2021; Webber and Tonkin 2013; Leulescu and Agafitei 2013），以及其他家庭支出调查（Sutherland et al. 2002; Abello and Phillips 2004）。时间利用及其与劳动力的联系也得到研究（Leulescu and Agafitei 2013; Gazzelloni et al. 2008）。其他感兴趣的主题包括健康支出（Gutman et al. 2013; Abello and Phillips 2004）和农业（D'Alberto et al. 2018; D'Orazio and Catanese 2016）。

这些应用绝大多数使用的方法都是经典匹配技术。使用现代非参数机器学习算法来估计匹配变量的预测值——如本章所提流水线所建议的——在近期官方统计应用文献中很少尝试或应用。唯一的例外是使用某种形式的最近邻方法，也称随机热甲板或基于距离的热甲板方法，这是一种非常常见的非参数匹配策略（D'Orazio 2019a; European Commission et al. 2017; Schaller 2021; Webber and Tonkin 2013; Gazzelloni et al. 2008; Abello and Phillips 2004; Leulescu and Agafitei 2013; D'Orazio and Catanese 2016; D'Alberto et al. 2018）。可以观察到的其他策略包括基于回归的模型（European Commission et al. 2017; Webber and Tonkin 2013; Leulescu and Agafitei 2013）、预测均值匹配（Schaller 2021; Leulescu and Agafitei 2013）、贝叶斯方法（Gutman et al. 2013; Rässler 2012），或上述方法的混合（European Commission et al. 2017; Webber and Tonkin 2013）。一个例外是 Leulescu and Agafitei (2013)，他们测试的模型中包括一棵决策树，其表现优于最近邻方法，但被多重插补策略超越。第二个例外是 D'Orazio (2019a)，他在模拟设置中评估了不同机器学习算法的性能。

总体而言，现代机器学习算法（如基于树的模型等）在统计匹配文献中很少被探索，特别是在官方统计中。然而，在存在潜在非线性关系的预测任务中，这些模型已展现出巨大潜力（Hastie et al. 2009）。所提出的统计匹配流水线提供了此类模型的创新应用，以及用于模型比较与性能评估的严格策略。一般而言，匹配模型的性能评估需要考虑并报告。此外，不同模型之间的比较需要谨慎处理（Bischl et al. 2023）。所提流水线确保了这两点。

== 11.3　统计匹配流水线

本章提出的统计匹配流水线在很高程度上自动化匹配过程。图 11.1 勾勒了完整过程。给定一系列输入（1），流水线执行以下步骤：（2）数据预处理，包括简单插补等；（3）使用默认超参数搜索空间训练并调优各种可能模型，包裹在嵌套重采样中，随后（4）评估每个模型的性能；（5）对最佳表现模型在完整数据集上重新训练并调优，最后（6）用于估计接收方数据集中所关注变量；（7）流水线的输出是匹配数据本身，以及一份自动生成的报告，其中包含数据信息、不同所关注分布、流水线性能以及所关注变量之间的关系。下文先描述技术实现细节，然后描述每个流水线步骤。流水线的完整代码公开可用（Küntzler 2024）。

#fig("11.1", scale(108%, reflow: true, fig_11_1()), [统计匹配流水线（注：大多数图标由 Freepik (2023) 设计，作者作了修改）])

=== 11.3.1　技术实现：mlr3、targets 与 markdown

统计匹配流水线以 R 语言实现（R Core Team 2021）。#footnote[使用的所有 R 包：DataExplorer (Cui 2020)、data.table (Dowle and Srinivasan 2023)、dplyr (Wickham et al. 2023)、DT (Xie et al. 2023)、ggplot2 (Wickham 2016)、here (Müller 2020)、inspectdf (Rushworth 2022)、magrittr (Bache and Wickham 2022)、Metrics (Hamner and Frasco 2018)、mlr3 (Lang et al. 2019)、mlr3learners (Lang et al. 2023a)、mlr3measures (Lang 2022)、mlr3misc (Lang and Schratz 2023)、mlr3pipelines (Binder et al. 2021)、mlr3tuningspaces (Becker 2023)、mlr3viz (Lang et al. 2023c)、paradox (Lang et al. 2023b)、progressr (Bengtsson 2023)、skimr (Waring et al. 2022)、stringr (Wickham 2022)、tarchetypes (Landau 2021a)、targets (Landau 2021b)、tibble (Müller and Wickham 2023)、twosamples (Dowd 2023) 以及 VIM (Kowarik and Templ 2016)。] 流水线设计利用三个主要生态系统或包，它们为在 R 内或与 R 一起使用而开发：mlr3（Lang et al. 2019; Bischl et al. 2024）、targets（Landau 2021b）和 R Markdown（Allaire et al. 2024）。

流水线的核心建立在 mlr3 生态系统中，它提供“一个用于 R 语言的通用、面向对象、可扩展的框架，用于回归……、分类……以及其他机器学习任务……”（Kotthoff et al. 2024）。mlr3 提供庞大的生态系统，用于构建机器学习流水线，可包括预处理步骤、特征选择、用于比较多种算法的基准测试，以及各种训练与调优技术（Bischl et al. 2024）。mlr3 生态系统的特点是严格面向对象的编程范式。这带来了一个轻微缺点：如果先前的编程经验主要基于 R 语言，可能难以适应 mlr3。mlr3 的另一个优势是它依赖 R 包 data.table，允许快速的数据操作与计算，但除此之外 mlr3 在依赖方面保持非常轻量。此外，它具有内置并行化机会（Lang et al. 2024）。特别是在调优期间使用重采样策略时，也在其他情况下，许多过程彼此独立且同时计算要求高。通过并行化而非顺序执行，在给定相应硬件的情况下，可以显著减少匹配过程的运行时间。

由于使用重采样技术估计多个机器学习算法可能计算要求很高，用 mlr3 构建的统计匹配流水线还被包裹在所谓的 targets 流水线中。targets 是一个 R 包，允许把代码写为一系列步骤，每个步骤定义单个对象，称为 target。一系列此类对象或 target 构成一条流水线，因而可用于构建机器学习流水线。target 之间的依赖关系被自动检测，并可可视化为网络（Landau 2021b）。例如，两个 target 之间的依赖关系存在于供体数据与显示该供体数据相关矩阵的图之间。targets 监测每个元素本身或其依赖项的变化。当 targets 流水线运行时，只有那些发生变化或依赖于变化 target 的 target 才会执行。所有其他 target 不执行，而是从缓存加载。在上面的例子中，如果供体数据改变，图将基于更新后的数据重新渲染；而另一个表示未变接收方数据的图则不会再次执行。这种把 mlr3 流水线包裹在 targets 流水线中的设置，使计算密集的工作高效得多，因为未变化元素在新的估计运行中被跳过。如何把 mlr3 机器学习流水线与 targets 流水线相结合，见 Schratz (2022)。

第三个主要技术设计要素是使用 R Markdown 构建报告。R Markdown 提供可按章节组织的动态文档，结合代码片段、代码输出以及图形等渲染元素。参数化的 R Markdown 文件（Xie et al. 2018）构建报告的骨架。若干参数控制报告的外观与行为。这些参数可以简单到报告标题，但参数也用于把关于优化标准的信息从 mlr3 流水线传递到报告。为充分利用技术设置，大多数报告元素（如图形和表格）都是单独的 target，因而在流水线执行期间构建。只要其依赖不变，这些元素就留在 target 缓存中，并可从生成报告的 R Markdown 文档中调用。此外，报告本身的 R Markdown 文档也是一个 target，使得能够实施报告结构变更而无需重新运行整个匹配过程。

=== 11.3.2　输入

流水线需要若干输入，涵盖研究者的匹配策略决策并控制后续行为。最明显的输入是供体 $A$ 与接收方 $B$ 数据文件。要求两个数据源事先协调一致。协调确保供体与接收方数据中包含的所有 $Z$ 变量具有相同含义。例如，这包括它们基于相同的操作化定义、因子覆盖相同的类别、度量变量以相同单位测量。这一过程很可能事先手动完成。由于文件本身可能很大，流水线输入被简化为一个文件位置。流水线包含一个读取多种文件格式的函数，包括 RDS、csv、DTA、sas7bdat 和 xls(x)。

此外，流水线需要指定供体数据 $A$ 中的目标变量 $X$、包含在 $B$ 中的第二个所关注变量 $Y$，以及一个可用于建模的变量名清单 $Z$，这些变量同时包含在两个数据集中。

除数据之外，还需要提供一系列方法论信息。需要指定任务类型（即分类还是回归），以及二分类情形下正类的值。

流水线的核心是针对给定问题评估多种算法。显然，需要指定要测试的算法。在 mlr3 生态系统中，算法也称为学习器。与学习器一起，还需要用于调优的相应超参数搜索空间。由于流水线基于 mlr3 生态系统支持的默认超参数搜索空间（Becker 2023; Binder et al. 2020; Bischl et al. 2023; Kühn et al. 2018），可供选择的模型受到具有默认超参数空间的模型的限制。不过这一限制可以接受，因为最广泛选择的学习器都已包含。在撰写本文时，可以从以下实现中选择：$k$ 近邻（Schliep and Hechenbichler 2016）、决策树（Therneau and Atkinson 2022）、随机森林（Wright and Ziegler 2017）、支持向量机（Meyer et al. 2023）、带弹性网正则化的广义线性模型（Friedman et al. 2010）以及极端梯度提升（Chen et al. 2023）。此外，还可以添加一个无特征算法作为基线。

重采样与调优过程也需要用户输入规格。嵌套重采样分为内层和外层重采样。简言之，内层重采样包括更熟悉的常规重采样程序，而外层重采样增加了一层，从而允许跨多种算法进行比较。详见第 11.3.4 节。为指定内层重采样，首先需要决定策略本身。可以使用 mlr3（Lang et al. 2019）提供的所有可能性，包括交叉验证或自助法。此外，还必须选择调优策略。同样，可以使用 mlr3 生态系统中提供的所有选项（Becker et al. 2023），例如随机搜索。内层调优的最后一项输入是终止条件的定义。可能的准则包括特定时钟时间、最大评估次数或达到特定性能水平（Becker et al. 2023）。最后，必须定义外层重采样的重采样策略。

另外两个可选特性如果选用也需要输入。第一，流水线可以为每个输入数据集附加单独的预处理脚本。如果协调的某些部分或其他数据清洗步骤只应适用于用作流水线输入的数据、而不适用于存储在给定文件位置的原始数据，这会很有用。这种预处理也可用于选择数据样本进行试运行，或在技术限制要求缩减数据时使用。

第二个可选特性是模拟选项。如果只希望进行模拟匹配，流水线可以在单个输入数据集上运行。此时，数据被划分为模拟供体集与接收方集。这一划分需要额外输入分配到各个模拟数据集的数据比例。

=== 11.3.3　数据预处理

数据预处理包含多个步骤。首先是可选的，对供体与接收方数据运行单独的预处理脚本，如第 11.3.2 节所述。这允许纳入例如协调的某些方面，或从数据中抽取样本。

接下来是两个更技术性的实现：输入中设置的超参数被分配给各自的学习器。此外，每个学习器附加一个所谓的回退学习器。当原始学习器返回错误时，回退学习器就会起作用。某些算法可能失败的典型例子是在重采样期间，当测试集包含训练时未见的因子水平，因而无法进行预测。设置回退学习器可以防止失败，并允许基于该回退作出预测。mlr3 允许无特征回退学习器，它对分类预测多数类，对回归问题预测平均值。应对失败算法的替代程序要么忽略那些运行——这导致高估性能，因为只有无问题的运行才被纳入估计——要么使用最差可能预测惩罚失败——这可能导致低估性能（Lang et al. 2024）。

预处理的最后一步是应用 mlr3 的 robustify 流水线（Thomas 2024）。该选项为每个学习器配备一系列预处理步骤。这些步骤包括去除常量特征、插补缺失特征以及因子独热编码等。稳健化步骤根据各自算法和手头任务进行调整，例如只有当学习器无法处理缺失值时才应用缺失值插补。

=== 11.3.4　模型选择：嵌套重采样

为给手头问题选择最合适的算法，需要以有效方式比较不同训练和调优算法在数据上的性能。嵌套重采样提供了做到这一点的方法：估计一个经过训练和调优的算法在特定数据集上的性能（以泛化误差衡量）。Becker et al. (2024) 与 Bischl et al. (2023) 详细解释了该方法及其必要性。

简言之，嵌套重采样允许先通过交叉验证（内层重采样）训练和调优算法。为估计泛化误差，换言之性能，仍然需要在未参与调优过程的新数据上测试调优后的算法。因此，必须在调优前留出一部分数据。为避免特别幸运或不幸划分的可能性，在过程中增加了外层交叉验证（外层重采样）。

图 11.2 以六个步骤图形化描绘了该方法。第一，完整数据被划分为 $k_("outer")$ 个外层折，图 11.2 中 $k_("outer") = 3$。第二，每个外层训练批次再次被划分为 $k_("inner")$ 个折，图 11.2 中同样 $k_("inner") = 3$。第三，基于内层重采样，现在可以测试多种超参数配置，例如通过网格搜索或随机搜索。第四，来自内层重采样的最佳超参数配置在未见的外层测试集上测试。第五，为获得无偏的泛化误差，把不同外层测试集上的评估结合起来，通常取均值。最后，对每个可能算法执行这一过程。这允许在给定具体数据和建模任务下对不同算法进行无偏比较。

#fig("11.2", image("../figures/fig11.2.png", width: 100%), [嵌套重采样（注：图依据 Becker et al. (2024, 图 4.5)。表示算法的图标由 Freepik (2023) 设计，作者作了修改）])

=== 11.3.5　最终模型的训练与调优

一旦确定哪个算法预期在给定数据和问题上表现最好，就构建最终模型。这开始对该算法的新一轮训练与调优。交叉验证模式和用于调优的搜索算法与内层重采样保持一致。不过，在这次最终训练与调优中，使用完整供体数据 $A$，以便算法能从给定数据中尽可能多地学习。注意，为模型报告的泛化误差仍然是嵌套重采样的结果，不应基于这一步骤的单阶段重采样。

=== 11.3.6　预测

匹配程序的最后一步是把上一步训练和调优的模型应用于接收方数据 $B$。由于模型仅建立在两个数据集中都有的特征 $Z$ 上，模型可用于预测接收方数据中的所关注变量 $X$。需要注意，与其他匹配技术不同，该技术为 $B$ 中每个观测生成 $X$ 的预测，而不是在 $A$ 中找到最接近的可能观测并回收对应的 $X$ 观测值。结果是包含 $(Y, Z, hat(X))$ 的合成数据 $hat(B)$。

=== 11.3.7　输出：数据与报告

统计匹配流水线的输出是双重的：显然，给出包含 $(Y, Z, hat(X))$ 的匹配数据 $hat(B)$。第二个输出是关于两个数据集和匹配程序的综合报告。报告的目的是让使用流水线的研究者能够判断：基本假设是否可能成立，以及结果是否有效可靠。需要强调，这一最终决定必须是由应用研究者作出的知情决定，不能留给自动化过程本身。

报告分为若干节。第一，报告包含分别针对供体与接收方数据的探索性数据分析。这些信息主要用于评估数据质量本身。每个数据集以概览表（Waring et al. 2022）呈现，其中显示例如变量类型、因子水平和数值特征的分布信息。此外，还给出每个特征的缺失值比例和相关矩阵。

第二节提供类似信息，但以可比较的方式。若干图形并排展示供体与接收方数据的变量类型、变量中缺失值比例、分类数据的类别分布与数值变量的分箱分布、数值变量之间相关性的比较，以及关于数据内存使用的信息（Rushworth 2022）。

报告第三节专门讨论两个数据集的可比性。这些分析应有助于判断两个数据源覆盖同一总体的假设是否成立。用于模型估计的公共变量集合 $Z$ 中所含每个特征的分布被绘制在同一图中。数值变量通过叠加密度图表示，分类特征通过条形图表示。为调整不同样本量，绘制每个类别的比例而不是绝对数量。

关于嵌套重采样过程的信息在报告第五节介绍。它以箱线图开始，展示外层重采样运行性能估计的分布（Lang et al. 2023c）。类似信息也包含在一个表格中，概述每个算法的平均性能估计、外层重采样迭代次数，以及过程中出现的警告和错误数量。该表中显示的性能估计也是算法总体比较的基础。第二个表包含内层重采样的细节（Becker et al. 2023），对每个重采样迭代显示所测试的超参数及相应性能度量。

倒数第二节涉及最终模型。同样，一个表显示所选超参数以及基于重采样的性能估计。再次注意，这一度量可能是有偏的，无偏估计来自上一步的嵌套重采样结果。

报告的主要部分以所关注两个变量 $X$ 与 $Y$ 之间关系的图形说明结束。技术附录以各种 target 的网络图形式包含流水线信息（Landau 2021b）。

=== 11.3.8　局限与潜在发展

所述过程存在若干局限。最重要的是，我想重申：匹配是否成功、是否足够可靠以用于进一步分析的决定，掌握在使用流水线的研究者手中。机器不能作出这一最终决定。该决定的一部分是对条件独立假设的评估。统计匹配流水线中实现的方法依赖于该假设成立（Rubin 1974; D'Alberto and Raggi 2024; Rässler 2004, 2003）。

未来潜在发展包括放宽条件独立假设并估计所关注值可能区间的方法（D'Orazio et al. 2006a,b; Rässler 2004）。这与为生成估计提供额外不确定性度量（Conti et al. 2017, 2013, 2012）以及利用来自其他样本的额外信息密切相关。流水线另一个有趣的潜在发展领域，是使匹配过程适应复杂且信息丰富的样本（Marella and Pfeffermann 2019; Nalenz et al. 2024; D'Alberto and Raggi 2024）。

一个更偏技术、较少方法论性的潜在发展是纳入具有用户指定搜索空间的模型的可能性。这一方面允许在存在可利用信息时把搜索空间个体化到具体问题；另一方面，这也为尝试在 mlr3 中（尚）没有默认搜索空间的算法打开了可能性（Becker et al. 2024）。此外，尽管当前版本的输出报告已经全面，总有更多内容可以添加。比较供体数据与匹配数据中目标变量 $X$ 和来自 $Z$ 的特征变量的边缘分布，将是有信息量的补充。基于 mlr3 的 robustify 流水线（Thomas 2024）所应用预处理的有关信息也值得加入，因为这些步骤是根据学习器和数据动态选择的。

== 11.4　模拟研究：欧洲社会调查

=== 11.4.1　设计

为测试统计匹配流水线的性能，我执行一个模拟统计匹配案例。遵循 D'Orazio (2019a)，我使用欧洲社会调查（ESS）第 7 轮数据（Norwegian Agency for Shared Services in Education and Research, Norway 2014），通过把数据集一分为二、再用流水线将其重新合并来模拟匹配。ESS 是一项两年一次、以面对面访谈方式开展的跨国调查，涵盖态度、信念与行为（European Social Survey 2024）。

该用例有三个优点：第一，使用模拟案例为匹配程序要生成的数据提供了已知观测。这使匹配数据中的估计性能度量与关系能够与实际观测案例比较，后者可作为某种“地面真值”。第二，通过使用与 D'Orazio (2019a) 相同的案例，可以把他研究的结果与基于流水线的结果进行比较。第三，ESS 数据提供了一个对许多欧洲国家都感兴趣的用例，而不是只针对单一国家的例子。

在模拟中，所关注的关系介于：（a）一个二元指标，表示受访者及其家庭是否能够靠家庭收入舒适生活；（b）家庭净收入总额，以十分位给出。靠家庭收入舒适生活的感受在假设的供体数据集 $A$ 中充当 $X$ 变量，而净收入总额将是模拟接收方数据集 $B$ 中的所关注变量 $Y$。此外，一组 11 个社会人口学变量#footnote[构成 $Z$ 的社会人口学变量如下：受访者性别、年龄、最高教育程度、过去 7 天的主要活动（如工作、教育等）、受访者是否有有偿就业、雇佣关系、受访者是否与丈夫/妻子/伴侣同住、法定婚姻状况、是否有子女住在受访者家庭中、受访者父母的最高教育程度以及居住地区。]构成集合 $Z$，它同时存在于供体与接收方数据集中。

下文所用数据集包含上述所有被确定为 $X$、$Y$ 与 $Z$ 的变量。此外，只纳入所关注变量 $X$ 与 $Y$ 上的完整案例。这得到一个包含 31,827 个观测的数据集。

作为匹配期间使用的潜在算法，流水线获得一个 $k$ 近邻（Schliep and Hechenbichler 2016）、一棵决策树（Therneau and Atkinson 2022）和一个随机森林（Wright and Ziegler 2017），以及 Becker (2023) 建议的默认搜索空间。对外层重采样策略，我应用三折交叉验证。对内层重采样，我也应用三折交叉验证，并结合每次对六个超参数配置进行随机搜索的调优。随机搜索建议在默认搜索空间给定的边界内随机选取超参数配置（Becker 2023）。待优化的度量为准确率。

基于准备好的数据和如上设置的流水线，我通过以下步骤执行 100 次来衡量流水线性能：

#num-list(
  [随机划分数据集，三分之二的观测作为供体数据集 $A$，其余三分之一的观测作为接收方数据集 $B$。],
  [从供体集 $A$ 中移除家庭净收入总额，从接收方集 $B$ 中移除靠家庭收入舒适生活的感受，使两个数据集分别包含 $A(X, Z)$ 与 $B(Y, Z)$。],
  [运行流水线，基于数据 $A$ 为 $X$ 估计模型，并使用该模型预测 $B$ 中的 $X$。],
  [评估匹配。]
)

=== 11.4.2　评估

评估的第一步是评估每次运行中流水线选择哪些算法作为该问题的最佳拟合。在大多数运行（91 次）中，嵌套重采样为最终匹配模型选出随机森林。在其余运行（9 次）中，匹配基于决策树。第三个选项 $k$ 近邻模型从未被选中。这是一个有趣的结果，因为 $k$ 近邻方法常用于解决匹配问题（D'Orazio 2019a; European Commission et al. 2017; Schaller 2021; Webber and Tonkin 2013; Gazzelloni et al. 2008; Abello and Phillips 2004; Leulescu and Agafitei 2013; D'Orazio and Catanese 2016; D'Alberto et al. 2018）。

为评估实际匹配的质量，以下讨论三个所关注问题：

#num-list(
  [匹配在接收方数据集中多好地再现了靠家庭收入舒适生活之感受 $X$ 的观测值？],
  [$X$ 的边缘分布在接收方数据集中被保持到什么程度？],
  [$X$ 与 $Y$ 之间所关注的关联在匹配数据集中被再现到什么程度？]
)

第一个问题考察模型多好地再现 $X$ 的未知值。Rässler (2012) 提出了“命中率”（Rässler 2012, 第 30 页），即正确再现值的比例。因此，我用准确率作为这一层面的度量。有两个准确率值令人关注。第一，可以在每个样本中计算靠家庭收入舒适生活之感受的观测值与预测值之间的准确率 $"accuracy"_"measure"$。第二，在重采样过程中，基于交叉验证估计准确率 $"accuracy"_"estim"$。因此，估计准确率与观测准确率匹配得如何也令人关注。

在 100 个样本上，把匹配数据与观测数据比较的平均准确率为 $overline("accuracy")_"measure" = 0.694$（$overline(sigma) = 0.006$）。总体而言，我认为这是中等准确率。不过，结果落在 D'Orazio (2019a) 研究中最佳（朴素贝叶斯模型：0.791）与次佳（AdaBoost 模型：0.688）准确率之间。

平均估计准确率为 $overline("accuracy")_"estim" = 0.693$（$overline(sigma) = 0.003$）。测量准确率与估计准确率之间的微小差异 $-0.001$ 可视为随机误差，支持对估计程序的信心。

为评估第二个问题，即 $X$ 边缘分布的保持，我遵循 D'Orazio (2019a)，使用总方差指数或相异指数（Agresti 2013, 第 352–353 页）来估计 $X$ 的观测分布与匹配分布之间的距离。该指数以 0 和 1 为界，0 表示完全相似，1 表示完全相异。在手头的二分类情形中，相异指数为

#eqn("11.1")[$ hat(Delta) = 1/2 sum_(i=1)^2 |p_i^"obs" - p_i^"pred"|, $]

其中 $p_i^"obs"$ 表示观测数据中属于第 $i$ 类（这里要么为 1，要么为 0）的观测比例，$p_i^"pred"$ 表示匹配数据中的相同比例。

在 100 个样本中，匹配 $X$ 与观测 $X$ 之间的平均相异度为 $overline(hat(Delta)) = 0.165$（$overline(sigma) = 0.027$）。两个边缘分布之间的相似性可视为中等。考虑到中等的准确率，两个结果是连贯的。不过，D'Orazio (2019a) 的模拟得到 0.078 及以下的相异度分数，这表明在给定数据下可能取得更好的结果。

需要回答的最重要问题是匹配多好地再现了所关注关系：靠家庭收入舒适生活之感受（$X$）与家庭净收入总额（$Y$）之间的关系。统计匹配的目的是推断通常不被共同观测的变量之间的关系。因此，再现这一关系的能力是进行匹配的理由，因而具有最高重要性。

为度量所关注关系，我使用克拉默 V（Cramer's V）。图 11.3 展示结果。100 次样本运行的平均克拉默 V 为 $overline(phi)_"matched" = 0.33$（$overline(sigma) = 0.024$）。完整数据上观测到的克拉默 V 为 $phi_"observed" = 0.398$。在图 11.3 中，这种低估显而易见。观察 100 个样本中的观测值，它们也显示出轻微但可忽略的克拉默 V 低估。总体低估所关注关系的倾向在 D'Orazio (2019a) 的结果中也很明显，甚至更为显著。图 11.3 中的点划线显示所引研究的最佳与次佳结果。本研究中所报告的算术平均与中位数比 D'Orazio (2019a) 报告的最佳模型更接近克拉默 V 的观测值。所有 100 个匹配流水线结果给出的所关注关系估计都优于 D'Orazio (2019a) 展示的次佳结果。

#fig("11.3", image("../figures/fig11.3.png", width: 80%), [100 次流水线运行中克拉默 V 的分布（注：箱线图分别描绘 100 次数据划分中由使用流水线的匹配程序所得克拉默 V 的分布，以及在样本数据中观测到的分布。此外，虚线显示完整数据中观测到的克拉默 V 值。两条点划线显示 D'Orazio (2019a) 的最佳与次佳结果以供参考）])

总而言之，上述模拟研究基于 ESS 第 7 轮数据（Norwegian Agency for Shared Services in Education and Research, Norway 2014）。数据经过轻微预处理，然后被随机划分 100 次，形成供体 $A$ 与接收方 $B$ 数据集。两个数据集连同估计过程的一系列规格作为输入运行统计匹配流水线。每次运行中，各自的供体集用于估计匹配变量 $X$（靠家庭收入舒适生活之感受）的模型。该模型用于预测接收方数据集 $B$ 中的 $X$，从而估计 $B$ 中 $X$ 与 $Y$ 之间的关系。

流水线的结果总体给出了对所关注关系的良好估计。然而，存在小而系统的低估。这一模拟中明显的另一个结果是所有估计的方差总体较小。这是统计匹配流水线中实施的嵌套重采样的结果。这样的结果增强了对真实用例中单个匹配程序的信心。该模拟的另一个值得注意的结果是算法相对较低的实施时间与运行时间。在上述技术条件下，100 次流水线运行（包括通过嵌套重采样对多种算法进行调优）的总运行时间约为 7 小时。手工编程和评估算法将需要不成比例更多的时间。此外，流水线的结果与当前最先进的匹配技术（例如 D'Orazio (2019a) 针对同一问题所实现的技术）相比相当或更好。

== 11.5　复现研究：微型普查与外国人中央登记册（德国）

下面这项研究评估自动化流水线与更偏手工、人工主导的方法在实际用例中的性能比较。把统计匹配流水线应用于该案例所带来的大量自动化，暗示着大幅减少人工劳动的可能性。然而，与此同时，随之而来的泛化与标准化程度也带来因较少微调、因而模型不够具体而损失部分性能的风险。为进行这一比较，最近在联邦统计局从事过一个匹配项目的同事（Smilde-Becker and Eberle 2024）慷慨地允许我用统计匹配流水线复现他们的工作。

原始研究（Smilde-Becker and Eberle 2024）旨在估计德国难民劳动力参与情况。特别是在过去十年，德国和许多其他欧洲国家面临大量来自叙利亚、伊拉克、阿富汗以及最近乌克兰等国的难民和处于类似难民处境的人（Eberle 2019）。他们融入劳动力市场具有重大政治意义。为监测并可能作出政策决策，拥有关于这一问题的充分数据很重要。

德国微型普查提供关于一般人口的广泛社会经济信息，包括关于一般移民的信息。然而，它不能可靠地把难民及处于类似难民处境的人与其他移民区分开。这一区分由全国外国人中央登记册（Bundesverwaltungsamt 2024）涵盖。外国人中央登记册涵盖所有在德国居住或已居住三个月以上的外国国籍人士，除其他事项外还包括关于合法居留身份的信息。然而，外国人中央登记册不包含关于就业或住房条件的社会经济信息。因此，合并两个数据源（微型普查与外国人中央登记册）是可取的。

正如 Smilde-Becker and Eberle (2024) 所指出的，这些数据集“既没有共同的个人标识符，也没有足以进行概率链接的信息”（第 2 页）。因此，统计匹配是生成（合成）共同数据集的唯一选择。

在该用例中，目标是分析难民身份（$X$）与就业状况（$Y$）之间未被观测的关系。外国人中央登记册数据作为供体数据集 $A$，其中难民身份 $X$ 被直接观测。因此，微型普查被用作接收方数据集 $B$。一组在两个数据集中都被观测的社会经济变量#footnote[构成 $Z$ 的社会人口学变量如下：性别、年龄、国籍、移民时年龄、移民年份、婚姻状况和居住区。]作为预测变量 $Z$。Smilde-Becker and Eberle (2024) 提供了 2019 年和 2021 年经协调的数据。复现对两个年份分别独立进行，但遵循相同的设计。协调后，外国人中央登记册 2019 年包含 1,120 万人，2021 年包含 1,160 万人，其中 2019 年约有 180 万人寻求人道主义保护，2021 年约有 190 万人。微型普查数据被缩减为外国人，2019 年包含约 72,000 个观测，2021 年包含约 85,500 个观测。

由于硬件能力不足，当时无法在完整的外国人中央登记册数据上运行统计匹配流水线。作为变通，对每个年份抽取五个各含 100 万观测的不同样本。把流水线应用于全部五个数据集，并报告平均结果。要测试的算法是一棵决策树（Therneau and Atkinson 2022）和一个随机森林（Wright and Ziegler 2017）。最近邻方法因在较小数据样本上性能不佳且运行时间很长，在较早阶段被排除。作为外层重采样策略，我设置三折交叉验证。内层重采样设为四折交叉验证，每折测试四个超参数配置，每折随机选择。由于在构成小得多的类别的外国人中识别难民特别受关注，待优化的参数是精确率，给出为

#eqn("11.2")[$ "prec" = ("true positives")/("true positives" + "false positives"). $]

全部五次流水线运行都选择随机森林模型作为给定数据的最佳拟合。在原始研究中，作者选择了另一种基于树的建模方法，即包含提升的 C5.0 分类树（Kuhn and Johnson 2013）。

最相关的度量——精确率——在两项研究中几乎相同。对 2021 年，Smilde-Becker and Eberle (2024) 报告的精确率为 $hat("prec")_"original" = 0.77$，而我发现复现的平均精确率为 $overline(hat("prec"))_"replication-2021" = 0.78$。对 2019 年数据，原始精确率仍为 $hat("prec")_"original" = 0.77$。在复现中我发现 $overline(hat("prec"))_"replication-2019" = 0.8$。这些结果表明，统计匹配流水线在这一案例研究中完全复现了人工主导的优化。

理论上，人们可以想象原始项目与复现研究之间存在信息泄漏。为防止此类泄漏，原始研究的作者注意只共享经协调、未经任何处理的数据。在实施流水线之前，已知基于树的模型在手工情形中表现最好，但没有披露任何超参数设置。此外，如上述使用流水线评估了若干模型，而未影响自动过程。总而言之，所有参与者都意识到信息泄漏的潜在负面影响，并采取一切措施加以避免。

== 11.6　结论

在本章中，我首先论证现代机器学习算法在执行统计匹配时可以具有优势。其次，我呈现一条自动化统计匹配流水线，它实施的工作流允许在保持高方法论标准的同时，以自动化机器学习执行统计匹配。统计匹配应用，特别是在官方统计中，通常依赖某种版本的最近邻方法（D'Orazio 2019a; European Commission et al. 2017; Schaller 2021; Webber and Tonkin 2013; Gazzelloni et al. 2008; Abello and Phillips 2004; Leulescu and Agafitei 2013; D'Orazio and Catanese 2016; D'Alberto et al. 2018）或参数模型（European Commission et al. 2017; Webber and Tonkin 2013; Leulescu and Agafitei 2013; Gutman et al. 2013; Rässler 2012）。据我所知，其他非参数建模策略的潜力很少被探索或使用。

所提出的统计匹配流水线自动化了从（1）数据输入，（2）数据预处理，（3）训练、调优和比较一组模型，为手头任务与数据选择最可能最佳的算法，（4）重新训练最有前景的模型，（5）执行实际匹配，到（6）返回匹配数据以及关于数据、过程和匹配结果的综合输出报告的全过程。待使用算法的选择基于嵌套重采样，以确保准确且可比的泛化误差估计（Bischl et al. 2023; Becker et al. 2024）。这与所谓的回退学习器相结合，当重采样期间单次运行失败时，防止高估或低估模型性能（Lang et al. 2024）。

在一项实证研究中，我在一个模拟匹配案例研究中测试统计匹配流水线，使用欧洲社会调查（ESS）第 7 轮数据（Norwegian Agency for Shared Services in Education and Research, Norway 2014）。模拟的所关注关系介于：（a）一个二元指标，表示受访者及其家庭是否能够靠家庭收入舒适生活；（b）家庭净收入总额，以十分位给出。数据被划分为两个数据集，然后使用流水线把数据重新合并。该案例既与许多欧洲国家统计机构相关，也允许把结果与应用于同一数据的其他最先进匹配技术的结果进行比较（D'Orazio 2019a）。结果表明，与原始观测相比，单个观测的准确率中等。然而，估计准确率高度一致。在所关注关系的估计方面，尽管克拉默 V 存在小而一致的低估，我仍发现良好结果。与其他现代匹配技术相比，在统计匹配流水线中使用机器学习算法可产生相当或改进的结果。

在第二项研究中，我复现了一个最初在德国联邦统计局以更偏手工方法开发的匹配应用（Smilde-Becker and Eberle 2024）。在该案例中，德国外国人中央登记册（Bundesverwaltungsamt 2024）作为供体数据，用移民难民身份信息补充微型普查。基于原始研究作者慷慨提供的协调数据，能够在几天内——而不是数月的开发——以几乎相同的精确率复现他们的模型。这展示了统计匹配流水线的效率，以及节省资源与时间的巨大潜力。

总而言之，本章所呈现的、使用自动化机器学习的统计匹配流水线，证实了匹配技术对官方统计的巨大潜力。该方法本身使得能够充分利用官方统计机构中已有的数据与信息。这减轻了信息提供者的负担，也减少了收集超出必要范围的数据所需的资源。所提出的统计匹配流水线在多个方面提升了匹配技术。第一，广泛的自动化大幅加快了匹配过程，允许在匹配项目中节约配置资源。此外，它打开了及时响应政治、经济或公共领域出现的新信息需求的可能性。第二，使用现代机器学习算法使得能够更好地估计非线性关系。第三，为模型估计和模型选择精心选择的方法论标准，有力地支持了官方统计对高质量与可信性的要求。

#v(0.4em)
#block[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(size: 9.3pt, fill: luma(55))[*致谢*　部分图标由 Freepik 设计。]
]

#refs((
  [R. Abello, B. Phillips, Statistical matching of the HES and NHS: an exploration of issues in the use of unconstrained and constrained approaches in creating a basefile for a microsimulation model of the pharmaceutical benefits scheme. Technical report, Australian Bureau of Statistics (2004)],
  [A. Agresti, _Categorical Data Analysis_, 3rd edn. (John Wiley & Sons, Hoboken, 2013)],
  [J. Allaire, Y. Xie, C. Dervieux, J. McPherson, J. Luraschi, K. Ushey, A. Atkins, H. Wickham, J. Cheng, W. Chang, R. Iannone, rmarkdown: Dynamic Documents for R (2024). https://github.com/rstudio/rmarkdown. R package version 2.27],
  [S.M. Bache, H. Wickham, magrittr: A Forward-Pipe Operator for R (2022). https://magrittr.tidyverse.org],
  [M. Beck, F. Dumpert, J. Feuerhake, Machine learning in official statistics (2018). https://arxiv.org/abs/1812.10422],
  [M. Becker, mlr3tuningspaces: Search Spaces for 'mlr3' (2023). https://mlr3tuningspaces.mlr-org.com],
  [M. Becker, M. Lang, J. Richter, B. Bischl, D. Schalk, mlr3tuning: Hyperparameter Optimization for 'mlr3' (2023). https://mlr3tuning.mlr-org.com],
  [M. Becker, L. Schneider, S. Fischer, Hyperparameter optimization, in _Applied Machine Learning Using mlr3 in R_, ed. by B. Bischl, R. Sonabend, L. Kotthoff, M. Lang (CRC Press, Boca Raton, 2024). https://mlr3book.mlr-org.com/hyperparameter_optimization.html],
  [H. Bengtsson, progressr: An Inclusive, Unifying API for Progress Updates (2023). https://progressr.futureverse.org],
  [M. Binder, F. Pfisterer, B. Bischl, Collecting empirical data about hyperparameters for data driven AutoML, in _Democratizing Machine Learning Contributions in AutoML and Fairness_ (2020), p. 93],
  [M. Binder, F. Pfisterer, M. Lang, L. Schneider, L. Kotthoff, B. Bischl, mlr3pipelines – flexible machine learning pipelines in R. J. Machine Learning Res. 22(184), 1–7 (2021)],
  [B. Bischl, M. Binder, M. Lang, T. Pielok, J. Richter, S. Coors, J. Thomas, T. Ullmann, M. Becker, A.-L. Boulesteix, et al., Hyperparameter optimization: foundations, algorithms, best practices, and open challenges. Wiley Interdiscip. Rev.: Data Min. Knowl. Discovery 13(2), e1484 (2023)],
  [B. Bischl, R. Sonabend, L. Kotthoff, M. Lang (eds.), _Applied Machine Learning Using mlr3 in R_ (CRC Press, Boca Raton, 2024). https://mlr3book.mlr-org.com],
  [Bundesverwaltungsamt, Auslaenderzentralregister (2024). https://www.bva.bund.de/DE/Das-BVA/Aufgaben/A/Auslaenderzentralregister/azr_node.html],
  [T. Chen, T. He, M. Benesty, V. Khotilovich, Y. Tang, H. Cho, K. Chen, R. Mitchell, I. Cano, T. Zhou, M. Li, J. Xie, M. Lin, Y. Geng, Y. Li, J. Yuan, xgboost: Extreme Gradient Boosting (2023). https://github.com/dmlc/xgboost. R package version 1.7.5.1],
  [J. Cielebak, S. Rässler, Data fusion, record linkage und data mining, in _Handbuch Methoden der empirischen Sozialforschung_, ed. by N. Baur, J. Blasius (Springer, Berlin, 2014), pp. 367–382],
  [Commission Future Statistics, Recommendations of the commission future statistics (2024). https://www.destatis.de/DE/Ueber-uns/Leitung-Organisation/KomZS/abschlussbericht-en.pdf],
  [P.L. Conti, D. Marella, M. Scanu, Uncertainty analysis in statistical matching. J. Off. Stat. 28(1), 69–88 (2012)],
  [P.L. Conti, D. Marella, M. Scanu, Uncertainty analysis for statistical matching of ordered categorical variables. Comput. Stat. Data Anal. 68, 311–325 (2013)],
  [P.L. Conti, D. Marella, M. Scanu, How far from identifiability? A systematic overview of the statistical matching problem in a non parametric framework. Commun. Stat. Theory Methods 46(2), 967–994 (2017)],
  [B. Cui, DataExplorer: Automate Data Exploration and Treatment (2020). http://boxuancui.github.io/DataExplorer/. R package version 0.8.2],
  [R. D'Alberto, M. Raggi, Integrating rather than collecting: statistical matching in the data flood era. Stat. Pap. 65, 2135–2163 (2024)],
  [R. D'Alberto, M. Zavalloni, M. Raggi, D. Viaggi, AES impact evaluation with integrated farm data: combining statistical matching and propensity score matching. Sustainability 10(11), 4320 (2018)],
  [M. D'Orazio, E. Catanese, Evaluating revenues and economic growth for farms producing renewable energies: an investigation based on integration of FSS and EOAH 2013 survey data, in _Proceedings of the Seventh International Conference on Agricultural Statistics_ (2016), pp. 1–8],
  [M. D'Orazio, Statistical learning in official statistics: the case of statistical matching. Stat. J. IAOS 35(3), 435–441 (2019a)],
  [M. D'Orazio, Statistical learning in official statistics: the case of statistical matching (2019b). https://www.researchgate.net/publication/331772580],
  [M. D'Orazio, M. Di Zio, M. Scanu, _Statistical Matching: Theory and Practice_ (John Wiley & Sons, Hoboken, 2006a)],
  [M. D'Orazio, M. Di Zio, M. Scanu, Statistical matching for categorical data: displaying uncertainty and using logical constraints. J. Off. Stat. 22(1), 137–157 (2006b)],
  [C. Dowd, twosamples: Fast Permutation Based Two Sample Tests (2023). https://twosampletest.com],
  [M. Dowle, A. Srinivasan, data.table: Extension of 'data.frame' (2023). https://r-datatable.com],
  [J. Eberle, Ein Konzept zur Quantifizierung des Bestands an Ausländerinnen und Ausländern, die sich aus humanitären Gründen in Deutschland aufhalten. WISTA Wirtschaft und Statistik 71(1), 19–34 (2019)],
  [European Commission, Eurostat, P. Serafino, R. Tonkin, Statistical matching of European Union statistics on income and living conditions (EU-SILC) and the household budget survey. Statistical Working Papers (2017)],
  [European Social Survey, About ESS (2024). https://europeansocialsurvey.org/about-ess],
  [European Statistical System Committee, Quality assurance framework of the European statistical system (2019). https://ec.europa.eu/eurostat/documents/64157/4392716/ESS-QAF-V2.0-final.pdf],
  [Eurostat, Statistical matching methods (method) (2023). https://cros-legacy.ec.europa.eu/content/statistical-matching-methods-method_en],
  [Freepik, Freepik (2023). www.freepik.com],
  [J. Friedman, R. Tibshirani, T. Hastie, Regularization paths for generalized linear models via coordinate descent. J. Stat. Software 33(1), 1–22 (2010)],
  [S. Gazzelloni, M.C. Romano, G. Corsetti, M. Di Zio, M. D'Orazio, F. Pintaldi, M. Scanu, N. Torelli, Time use and labour force: a proposal to integrate the data through statistical matching, in _Time Use in Daily Life: A Multidisciplinary Approach to the Time Use's Analysis_ (Istat, 2008), pp. 297–320],
  [R. Gutman, C.C. Afendulis, A.M. Zaslavsky, A Bayesian procedure for file linking to analyze end-of-life medical costs. J. Am. Stat. Assoc. 108(501), 34–47 (2013)],
  [B. Hamner, M. Frasco, Metrics: Evaluation Metrics for Machine Learning (2018). https://github.com/mfrasco/Metrics. R package version 0.1.4],
  [T. Hastie, R. Tibshirani, J.H. Friedman, _The Elements of Statistical Learning: Data Mining, Inference, and Prediction_, 2nd edn. (Springer, Berlin, 2009)],
  [J.B. Kadane, Some statistical problems in merging data files. J. Off. Stat. 17(3), 423–433 (2001)],
  [L. Kotthoff, R. Sonabend, N. Foss, B. Bischl, Introduction and overview, in _Applied Machine Learning Using mlr3 in R_, ed. by B. Bischl, R. Sonabend, L. Kotthoff, M. Lang (CRC Press, Boca Raton, 2024). https://mlr3book.mlr-org.com/introduction_and_overview.html],
  [A. Kowarik, M. Templ, Imputation with the R package VIM. J. Stat. Software 74(7), 1–16 (2016)],
  [M. Kuhn, K. Johnson, Classification trees and rule-based models, in _Applied Predictive Modeling_ (Springer, Berlin, 2013)],
  [D. Kühn, P. Probst, J. Thomas, B. Bischl, Automatic Exploration of Machine Learning Experiments on OpenML (2018). https://arxiv.org/abs/1806.10961],
  [T. Küntzler, Statistical matching pipeline (2024). https://gitlab.opencode.de/oc00004345291/statistical-matching-pipeline],
  [W.M. Landau, tarchetypes: Archetypes for Targets (2021a). https://docs.ropensci.org/tarchetypes/],
  [W.M. Landau, The targets R package: a dynamic make-like function-oriented pipeline toolkit for reproducibility and high-performance computing. J. Open Source Software 6(57), 2959 (2021b)],
  [M. Lang, mlr3measures: Performance Measures for 'mlr3' (2022). https://mlr3measures.mlr-org.com],
  [M. Lang, P. Schratz, mlr3misc: Helper Functions for 'mlr3' (2023). https://mlr3misc.mlr-org.com],
  [M. Lang, M. Binder, J. Richter, P. Schratz, F. Pfisterer, S. Coors, Q. Au, G. Casalicchio, L. Kotthoff, B. Bischl, mlr3: a modern object-oriented machine learning framework in R. J. Open Source Software 4(44), 1903 (2019)],
  [M. Lang, Q. Au, S. Coors, P. Schratz, mlr3learners: Recommended Learners for 'mlr3' (2023a). https://mlr3learners.mlr-org.com],
  [M. Lang, B. Bischl, J. Richter, X. Sun, M. Binder, paradox: Define and Work with Parameter Spaces for Complex Algorithms (2023b). https://paradox.mlr-org.com],
  [M. Lang, P. Schratz, R. Sonabend, M. Becker, J. Richter, mlr3viz: Visualizations for 'mlr3' (2023c). https://mlr3viz.mlr-org.com],
  [M. Lang, S. Fischer, R. Sonabend, Advanced technical aspects of mlr3, in _Applied Machine Learning Using mlr3 in R_, ed. by B. Bischl, R. Sonabend, L. Kotthoff, M. Lang (CRC Press, Boca Raton, 2024). https://mlr3book.mlr-org.com/advanced_technical_aspects_of_mlr3.html],
  [A. Leulescu, M. Agafitei, Statistical matching: a model based approach for data integration. Eurostat – Methodologies and Working Papers (2013)],
  [I. Lewaa, M.S. Hafez, M.A. Ismail, Data integration using statistical matching techniques: a review. Stat. J. IAOS 37, 1391–1410 (2021)],
  [D. Marella, D. Pfeffermann, Matching information from two independent informative samples. J. Stat. Plan. Infer. 203, 70–81 (2019)],
  [D. Meyer, E. Dimitriadou, K. Hornik, A. Weingessel, F. Leisch, e1071: Misc Functions of the Department of Statistics, Probability Theory Group (Formerly: E1071), TU Wien (2023). R package version 1.7-13],
  [K. Müller, here: A Simpler Way to Find Your Files (2020). https://here.r-lib.org/],
  [K. Müller, H. Wickham, tibble: Simple Data Frames (2023). https://tibble.tidyverse.org/],
  [M. Nalenz, J. Rodemann, T. Augustin, Learning de-biased regression trees and forests from complex samples. Mach. Learn. 113, 3379–3398 (2024)],
  [Norwegian Agency for Shared Services in Education and Research, Norway, European Social Survey Round 7 Data. Data Archive and distributor of ESS data for ESS ERIC (2014). https://doi.org/10.21338/NSD-ESS7-2014],
  [B. Okner, Constructing a new data base from existing microdata sets: the 1966 merge file, in _Annals of Economic and Social Measurement_, vol. 1 (NBER, Cambridge, 1972), pp. 325–362],
  [S. Rässler, A non-iterative Bayesian approach to statistical matching. Stat. Neerl. 57(1), 58–74 (2003)],
  [S. Rässler, Data fusion: identification problems, validity, and multiple imputation. Aust. J. Stat. 33(1&2), 153–171 (2004)],
  [S. Rässler, _Statistical Matching: A Frequentist Theory, Practical Applications, and Alternative Bayesian Approaches_ (Springer, Berlin, 2012)],
  [R Core Team, _R: A Language and Environment for Statistical Computing_ (R Foundation for Statistical Computing, 2021). https://www.R-project.org/],
  [W.L. Rodgers, An evaluation of statistical matching. J. Bus. Econ. Stat. 2(1), 91–102 (1984)],
  [D.B. Rubin, Characterizing the estimation of parameters in incomplete-data problems. J. Am. Stat. Assoc. 69(346), 467–474 (1974)],
  [A. Rushworth, inspectdf: Inspection, Comparison and Visualisation of Data Frames (2022). https://alastairrushworth.github.io/inspectdf/. R package version 0.0.12],
  [Y. Saidani, F. Dumpert, Quality dimensions and quality guidelines for machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 4 (Springer, Berlin, 2025)],
  [Y. Saidani, F. Dumpert, C. Borgs, A. Brand, A. Nickl, A. Rittmann, J. Rohde, C. Salwiczek, N. Storfinger, S. Straub, Qualitätsdimensionen maschinellen Lernens in der amtlichen Statistik. AStA Wirtschafts- und Sozialstatistisches Archiv 17(3), 253–303 (2023)],
  [J. Schaller, Datenfusion von EU-SILC und Household Budget Survey – ein Vergleich zweier Fusionsmethoden. WISTA Wirtschaft und Statistik 73(4), 76–86 (2021)],
  [K. Schliep, K. Hechenbichler, kknn: Weighted k-Nearest Neighbors (2016). https://github.com/KlausVigo/kknn. R package version 1.3.1],
  [P. Schratz, mlr3-targets (2022). https://github.com/mlr-org/mlr3-targets],
  [M. Smilde-Becker, J. Eberle, Estimating labour force participation of refugees by statistical matching of administrative and survey data. Working Paper (2024). https://unece.org/sites/default/files/2024-04/0.Workshop.Panel1%20GER%20Eberle.pdf],
  [J. Stock, O. Hauke, J. Weißmann, H. Federrath, The applicability of federated learning to official statistics, in _International Conference on Intelligent Data Engineering and Automated Learning_ (Springer, Berlin, 2023), pp. 70–81],
  [H. Sutherland, R. Taylor, J. Gomulka, Combining household income and expenditure data in policy simulations. Rev. Income Wealth 48(4), 517–536 (2002)],
  [T. Therneau, B. Atkinson, rpart: Recursive Partitioning and Regression Trees (2022). https://github.com/bethatkinson/rpart],
  [J. Thomas, Preprocessing, in _Applied Machine Learning Using mlr3 in R_, ed. by B. Bischl, R. Sonabend, L. Kotthoff, M. Lang (CRC Press, Boca Raton, 2024). https://mlr3book.mlr-org.com/preprocessing.html],
  [E. Waring, M. Quinn, A. McNamara, E. Arino de la Rubia, H. Zhu, S. Ellis, skimr: Compact and Flexible Summaries of Data (2022). https://docs.ropensci.org/skimr/],
  [D. Webber, R. Tonkin, Statistical matching of EU-SILC and the household budget survey to compare poverty estimates using income. Expenditures and Material Deprivation, Luxembourg: Publications Office of the European Union (2013)],
  [H. Wickham, _ggplot2: Elegant Graphics for Data Analysis_ (Springer, Berlin, 2016). https://ggplot2.tidyverse.org],
  [H. Wickham, stringr: Simple, Consistent Wrappers for Common String Operations (2022). https://stringr.tidyverse.org],
  [H. Wickham, R. François, L. Henry, K. Müller, D. Vaughan, dplyr: A Grammar of Data Manipulation (2023). https://dplyr.tidyverse.org],
  [M.N. Wright, A. Ziegler, ranger: A fast implementation of random forests for high dimensional data in C++ and R. J. Stat. Software 77(1), 1–17 (2017)],
  [Y. Xie, J. Allaire, G. Grolemund, _R Markdown: The Definitive Guide_ (Chapman and Hall/CRC, Boca Raton, 2018). https://bookdown.org/yihui/rmarkdown],
  [Y. Xie, J. Cheng, X. Tan, DT: A Wrapper of the JavaScript Library 'DataTables' (2023). https://github.com/rstudio/DT. R package version 0.29],
))
