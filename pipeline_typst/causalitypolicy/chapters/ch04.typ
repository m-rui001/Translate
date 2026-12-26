#import "../template.typ": *

#chapter-head(4, "相关不等于因果，然而……通过匹配与加权获得更好的反事实",
  "Correlation Is Not Causation, Yet… Matching and Weighting for Better Counterfactuals",
  "Fedra Negri")

#abstract-box[
  任何上过统计学课程的人都听过那句古老格言“相关不等于因果”，后面通常跟着一系列展示虚假相关的搞笑图表。即便我们强烈赞同它，这一提醒也被推得有点过头了：它像咒语一样被反复念诵，用以批评每一项观察研究都无法在统计关联背后探测到因果关系。本章帮助读者超越这一咒语：首先解释在观察研究中“相关不等于因果”是因为选择偏误（即处理组与对照组的构成遵循非随机选择）与参数模型依赖；然后向读者介绍加权与匹配技术——用于减少处理组与对照组之间处理前协变量经验分布不平衡的聪明统计工具；最后通过聚焦两种强大算法——熵平衡（EB）与粗化精确匹配（CEM）——提供一个经验例示。本章以若干告诫作结。
]

#objective-box(items: (
  [理解在哪些假设下，相关能够在观察研究中揭示因果关系。],
  [理解最常见倾向得分匹配程序背后的推断逻辑及其关键实施步骤。],
  [理解与所谓“倾向得分同义反复”相关的逻辑与计算问题。],
  [分别掌握熵平衡与粗化精确匹配所引入的理论与计算改进。],
  [通过 ebalance 与 cem 算法，在统计软件 Stata 中生成良好平衡的样本。],
  [公开讨论在观察数据上作出因果解释所需的条件。],
))

#sec[4.1　引言]

几乎每个人在统计学入门课上学的第一个概念就是“相关不等于因果”。通常，老师会呈现若干虚假相关的例子，以强调两个变量同步变动并不必然意味着它们之间存在因果关系。一个典型例子是大学最终成绩与学生花在学习上的时间之间的负向统计显著相关（Atkinson et al., 1996），网上还有许多搞笑图表（见 www.tylervigen.com）。

让我们把话说清楚：我们强烈赞同“相关不等于因果”。然而，我们也认为在统计学的日常实践、尤其是统计学教学中，这句话所承载的信息被推得有点过远，超出了它的范围。事实上，它像咒语一样被反复念诵，用以批评每一项观察研究都无法在统计关联背后探测到因果关系。“相关不等于因果”的警告让许多社会科学家对因果推断如此不安，以至于他们甚至试图回避因果语言（King et al., 1994: 75–76）。诸如“效应”或“影响”这样的术语，以及“决定”或“塑造”这样的动词，在科学出版物中常被回避，而被刻意含糊的“关联”“联系”以及“增加/减少”所取代（Hernán, 2018）。

这里应当强调两个相关的要点。第一，尽管“相关不等于因果”固然正确，但“因果蕴含相关”：如果两个变量具有因果关系，一个变量的变化必然引发另一个变量的变化（Cook & Campbell, 1979; Miles & Shevlin, 2001: 113）。第二，即使统计关联（例如回归系数）支持我们已有的观点、理论主张或我们希望为真的情境（所谓确认偏误），在观察研究中，对因果推断的不确定性也永远不会被完全消除。因此，统计关联是作出因果主张的非充分但必要的条件。这意味着我们不应放弃；相反，我们应当向读者提供关于我们因果主张不确定性的最佳、最诚实的估计（King et al., 1994: 75–76）。

本章结构如下。4.2 节解释为什么在观察研究中“相关不等于因果”，即由于选择偏误与模型依赖。4.3 节向读者介绍匹配程序——通过调整构成来纠正可观察特征所导致选择偏误的聪明统计工具（第 3 章 3.2.5 与 3.2.6 节对不可观察因素导致的选择偏误作了更一般的讨论）。具体而言，本节回顾并简化匹配文献的最新贡献，以强调这些技术的力量与局限。4.4 节使用统计软件 Stata 提供一个应用，描述 Heinmueller（2012）以及 Iacus 等人（2009, 2011, 2012, 2019）开发的算法。若干告诫为本章作结。

#sec[4.2　不只是咒语：相关不等于因果，因为……]

#subsec[4.2.1　因果推断蕴含一个识别问题]

因果推断（即我们据以对因果关系作出主张的过程）可以被视为一个识别问题。非形式地说，如果理论上有可能用无限多个观测值知道某个参数的真值，那么该参数就在模型中被识别了（Matzkin, 2007: 第 3.1 节）。当我们即使样本无限也没有足够信息知道该参数的真值时，就出现了识别问题（Manski, 1995）。

潜在结果框架（Rubin, 1974; Holland, 1986）把因果推断的识别问题形式化，并称之为“因果推断的根本问题”。正如第 3 章所详细讨论的（细节见 3.2.2 与 3.2.3 节），在潜在结果框架中，每个单元 $i$ 有两个潜在结果：若单元 $i$ 受处理（$D_i = 1$）则为 $Y_i (1)$，若未受处理（$D_i = 0$）则为 $Y_i (0)$，但只有一个实际结果，它取决于单元 $i$ 实际接受的处理。于是，单元层面处理效应 $Delta_i = Y_i (1) - Y_i (0)$ 无法估计，因为对每个单元而言两个潜在结果之一无法被识别：对于处理组单元，我们只观察到 $Y_i = Y_i (1)$；对于对照组单元，我们只观察到 $Y_i = Y_i (0)$。

通常，我们关注平均处理效应（ATE），即一对潜在结果在所关注总体上平均后的差异：$op("ATE") = E(Y_i (1) - Y_i (0))$。ATE 也常被定义为针对暴露于处理的子人群，即处理组平均处理效应（ATT）：$op("ATT") = E(Y_i (1) - Y_i (0) | D_i = 1)$。类似地，未处理组平均处理效应（ATNT）为：$op("ATNT") = E(Y_i (1) - Y_i (0) | D_i = 0)$。

然而，从单元层面处理效应转向处理组或未处理组平均处理效应，并不能解决我们最初的因果推断识别问题。事实上，就 ATT 而言，再多的额外数据也无法让我们观察到处理组中那些单元在对照条件下的平均结果 $E(Y_i (0) | D_i = 1)$；转向 ATNT，再多的额外数据也无法让我们观察到对照组中那些单元在处理条件下的平均结果 $E(Y_i (1) | D_i = 0)$。进阶读者可在 Keele（2015: 314–318）找到更形式化的讨论。

因此，潜在结果框架帮助我们理解：因果推断蕴含一个不可避免的识别问题。既然没有更多数据能帮助我们解决这一问题，我们就需要找到一种可信的识别策略。

#subsec[4.2.2　每一种识别策略都蕴含一组假设]

识别策略是一种研究设计，蕴含一组假设；其合理性关键取决于经验情境，应当逐案讨论（Angrist & Pischke, 2009; Morgan & Winship, 2014）。某些假设的合理性是可检验的。例如想一想随机实验中遵从处理指派的程度，或带工具性变异的自然实验中的第一阶段要求（细节见第 3 章 3.5.3.4 节）。不幸的是，情况并非总是如此：在因果推断中，不可检验的假设不可避免。这就是为什么对研究者所选研究设计所蕴含假设的合理性进行推理，是社会科学家探测因果效应的关键预备步骤。这一步先于数据收集与统计分析，并且常常涉及关于制度与经验情境的定性信息（Keele, 2015: 323–324）。

在下文中，我们总结在不同研究设计下为使统计估计获得因果解释所需要的假设。第 3 章已经描述了三种常见研究设计：处理指派随机的随机实验，以及提供随机化可信替代品的准实验——即工具性变异与断点回归设计（细节见第 3 章 3.5 与 3.6 节）。

理想情况下，如果满足三项要求，随机实验能够实现有效且相对直接的因果推断：（1）从给定总体中随机选择要观察的单元；（2）把处理值随机分配给每个被观察单元；（3）大样本量。随机选择（1）通过保证从给定总体中被选中的概率仅通过随机机会与潜在结果相关，避免选择偏误。把随机选择（1）与大样本量（3）结合起来，保证出错的概率极小。随机指派（2）保证即使不包含任何控制变量也不存在遗漏变量偏误。在这里，随机指派（2）加上大样本量（3）同样最小化了遗漏变量偏误的机会（Ho et al., 2007: 205–206；另见第 3 章 3.4 节）。

然而，社会科学研究通常使用不满足全部三项要求的观察数据。例如，调查研究保证大样本量（3），但由于无应答率上升，随机选择受访者（1）变得越来越困难（1），而满足随机指派要求（2）几乎不可能。

处理观察数据时，要使统计估计获得因果解释，还需要一项关键假设：所谓“基于可观察变量的选择”假设（Barnow et al., 1980; Heckman & Robb, 1985）。非形式地说，研究者必须假定存在一组协变量 $X_i$，使得处理指派 $D_i$ 在这些协变量的条件下是随机的。这一假设是无可反驳的，因为它无法用观察数据验证（Manski, 2007）。

这一假设有若干不同名称。在计量经济学中，它也被称为“无遗漏变量偏误”，以强调模型设定必须包含所有在因果上先于处理指派 $D_i$、在经验上与 $D_i$ 相关、并且在给定 $D_i$ 条件下影响所观察潜在结果 $Y_i$ 的变量（Goldberger, 1991; King et al., 1994: 76–82）。记住，只有随机指派才能保证 $D_i$ 独立于任何 $X_i$（无论测量与否），除非通过随机机会（见第 3 章 3.4 节）。

在统计学中，同一假设被称为“可忽略性”，以强调在给定一组协变量 $X_i$ 与所观察潜在结果的条件下，处理指派 $D_i$ 与未观察潜在结果独立，因此没有能够使我们的估计产生偏误的未观察因素（Rubin, 1978）。其他标签还有“无未测量混杂”或“条件独立假设”。

无论叫什么名字，“基于可观察变量的选择是一个非常强的假设……一般而言，在变得可信之前，基于可观察变量的选择需要与若干不同设计要素相结合”（Keele, 2015: 322）。事实上，即便承认研究者心中已有一份应纳入模型设定以满足这一假设的“正确”协变量清单，（1）额外的数据收集可能昂贵而繁重；（2）长模型设定增加了陷入过度控制或坏控制的可能性（Angrist & Pischke, 2009: 69）。当我们在模型设定中纳入处理后协变量时，问题（2）就出现了。在实验情境中，识别处理前与处理后协变量相当容易；对于观察数据，事情就变得更难。例如想一想调查的题项：如果我们排除受访者的外生特征（如年龄、性别、公民身份或父母受教育程度），就很难确定地说某个协变量“真正”是处理前的，因而不是 $D_i$ 的结果。注意另一个被称为“M 偏误”的复杂问题（Pearl, 2009a, b）将在第 6 章详细讨论。

本节旨在阐明：没有轻松的出路，也没有魔法。识别问题无法仅靠观察数据来解决；相反，我们需要诉诸识别策略，而每一种策略都立足于一系列假设。当数据是观察数据时，清单上会添加一个非常强的假设：“基于可观察变量的选择”。这就是“相关［本身］不等于因果”的原因。然而，这并不是故事的结局：基于可观察变量的选择可以与统计工具结合，以增强其可信性（Keele, 2015）。

#subsec[4.2.3　最后但同样重要的是：模型依赖]

当然，我们为增强识别策略可信性而选择的任何特定统计工具都会作出额外假设（Ho et al., 2007: 2010–2011）。

让我们诚实地说：作为社会与政治科学家，我们通常花费大量时间收集、合并、清洗与重新编码原始数据。然后，我们终于把数据集载入喜爱的统计软件，并运用最适合我们数据的参数统计技术（例如 OLS、离散选择模型、持续时间模型等）运行若干模型设定。

这一常见程序的主要问题在于，所有参数方法都假定我们在查看估计值之前就知道“正确”的模型设定。一个模型如果（很好地近似于）数据生成过程，它就是“正确”的。否则，模型将遗漏现实的重要方面，推断将系统性地出错或过度精确。

相反，在日常研究中，我们从一个由理论框架、先前工作或常识所提示的通用模型设定出发，然后通过加入或删除控制变量与交互项、改变某些变量的操作化或函数形式、限制样本等来修改它。

遵循这种归纳程序，我们最终得到关于所关注变量与因变量之间统计关系的若干替代估计。然而，为提高可读性，我们通常最多选择十个模型设定写入论文。这一在查看估计值之后作出的选择，蕴含方法论与伦理困境。此外，它迫使我们使读者（与审稿人）相信我们挑选的是“正确”的设定，而不仅仅是那些最支持我们初始假设的设定。

因此，即便很少被承认，在观察研究中相关也不蕴含因果，因为效应估计至少在某种程度上可能依赖于模型（Ho et al., 2007）。

#sec[4.3　通过匹配预处理数据以提高估计的可信性]

设想我们想估计一项政策在受控随机化不可行、不道德或政治敏感时的效应，并且没有令人信服的自然实验提供随机化的替代（如第 3 章 3.5 与 3.6 节所述的工具有性变异与 RDD）。在这些情境中，匹配可能是一种强大的非参数技术，用以提升估计的可信性。它立足于如下观念：通过从原始数据中丢弃异质观测、从而把推断限制在精心选择的子样本上，一些严重的统计问题（即模型依赖、估计误差与偏误）可以被淡化。

#subsec[4.3.1　没有魔法：匹配能做什么与不能做什么]

在讨论任何技术细节之前，我们要强调关于匹配的一个关键点。它不是因果效应的估计方法，而“仅仅”是一种非参数统计工具，用于预处理原始数据，使处理组在研究者在挑选的一组协变量上尽可能与对照组相似（Arceneaux et al., 2006; Sekhon, 2009）。一旦处理组单元按照现有匹配程序之一与对照组单元匹配，仍需要某种估计方法才能获得因果效应的估计。如果处理组与对照组在研究者在挑选的协变量集上完全平衡（即处理组与对照组的协变量分布相同），那么估计方法可以可信地是两组结果之间的简单均值差。然而，如果两组并非完全平衡（即它们之间仍存在系统差异，这通常会发生），那么研究者必须用本来无论如何都会使用的参数模型进一步调整匹配样本（例如 Ho et al., 2007; Iacus et al., 2019）。因此，匹配只是一种令人信服的方式，用来选择随后应当在其上应用某种估计方法（带有其自身额外假设）的观测。

正如把多元回归模型的系数解释为因果效应时一样，匹配程序立足于基于可观察变量选择的强假设。这意味着在理论上应当可信：进入处理的选择完全由一组研究者可观察的协变量 $X_i$ 决定，使得在 $X_i$ 条件下，处理指派的性能如同随机。换句话说，在理论上应当可信：没有额外的不可观察变量能够把单元推入处理。#footnote[鉴于匹配与回归都基于基于可观察变量选择的假设，读者可能想知匹配是否真的不同于恰当地识别了控制变量的回归。这个问题是方法学家之间激烈争论的对象。一些人坚持认为回归与匹配都是控制策略，因此二者之间的差异不太可能具有重大经验重要性（Angrist & Pischke, 2009: 第 3.3.1 节）。另一些人指出回归相对于匹配的缺点：例如 Dehejia 与 Wahba（1999）发现倾向得分匹配程序比单独回归更接近随机实验的结果。还有人强调回归是一种参数路径，对 $X$ 与 $Y$ 施加全局线性关系并使用所有可用观测，从而涉及一定量的外推；而匹配是一种非参数路径，会丢弃找不到相当接近匹配的观测（Martini & Sisti, 2009: 221–225）。另一些人则说匹配在实施中涉及若干选择，可能导致结果的主观性。按照 Imbens 与 Wooldridge 的说法，“最佳实践是把线性回归与倾向得分或匹配方法结合起来”（2008: 19–20），因为这样估计效应将明确依赖对回归函数的局部而非全局线性近似。尽管在这些观点之间作出裁断超出本章范围，4.4 节所讨论的应用采纳了最后这条建议，从而把 CEM 算法与 OLS 回归结合起来。]

然而，与回归相比，用匹配预处理原始数据消除了、或至少减少了由研究者在挑选的协变量集所导致的选择偏误，这使得任何后续参数调整要么无关紧要（如果完全实现平衡），要么不那么重要（如果部分实现平衡）。简言之，给定基于可观察变量选择假设的合理性，用匹配预处理数据使基于后续参数分析的因果效应估计远不那么依赖于建模选择与设定。引用 Ho 等人（2007: 233）的话：“使用预处理的分析者有两次把分析做对的机会：如果匹配程序或后续参数分析中任一被正确设定（甚至两者之一被错误设定），因果估计仍将是一致的”（关于这一点，另见 Robins & Rotnitzky, 2001）。此外，已经证明，当匹配被仔细应用，使匹配样本中的 $n$ 不比原始样本小很多时，它会导致后续参数分析估计的偏误与方差双双下降（Rubin & Thomas, 1996; Imai & van Dyk, 2004）。

#subsec[4.3.2　有用的起点：精确匹配]

让我们把基于可观察变量选择的假设形式化。记住我们旨在估计处理组平均处理效应：$op("ATT") = E(Y_i (1) - Y_i (0) | D_i = 1)$。不幸的是，我们观察到的是对照组中那些单元在对照条件下的平均结果 $E(Y_i (0) | D_i = 0)$，而不是处理组中那些单元在对照条件下的平均结果 $E(Y_i (0) | D_i = 1)$。如第 3 章 3.2.3 节所讨论的，按处理状态对结果作朴素比较会提供 ATT 的有偏估计：

$ E(Y_i (1) | D_i = 1) - E(Y_i (0) | D_i = 0) = E(Y_i (1) - Y_i (0) | D_i = 1) + [E(Y_i (0) | D_i = 1) - E(Y_i (0) | D_i = 0)] . $

等式右边的第一项是 ATT（我们感兴趣的量）；第二项是样本选择偏误，它解释了处理组与对照组之间在对照条件下结果的差异。我们已经知道，只有当理想 RCT 的三项要求都满足（即（1）随机选择、（2）随机处理指派、（3）大样本量）时，样本选择偏误才为零，从而按处理状态对结果作朴素比较才能提供 ATT 的无偏估计。

现在，令 $X_i$ 为一组处理前协变量。研究者对协变量集 $X_i$ 的选择是一个关键步骤。根据避免遗漏变量偏误的通常规则，$X_i$ 应包含所有既影响处理指派 $D_i$、又在控制处理条件下影响因变量 $Y_i$ 的变量（这并不意味着每个可用的处理前变量都应纳入 $X_i$，因为那会降低效率）。然而，为避免“处理后偏误”（King & Zeng, 2007），即使只是稍有可能是处理变量之后果的变量，也绝不应纳入 $X_i$（Cox, 1958: 第 4.2 节; Rosenbaum, 1984; Rosenbaum, 2002: 73–4）。

根据基于可观察变量选择的假设，一旦以 $X_i$ 为条件，处理指派 $D_i$ 就独立于未观察潜在结果 $Y_i (0)$ 与 $Y_i (1)$：

$ Y_i (1), Y_i (0) perp D_i | X_i . $

在这一假设下，以 $X_i$ 为条件，对照组中那些单元在对照条件下的平均结果等于处理组中那些单元在对照条件下的平均结果：

$ E(Y_i (0) | D_i = 0, X_i) = E(Y_i (0) | D_i = 1, X_i) = E(Y_i (0) | X_i) . $

类似地，以 $X_i$ 为条件，对照组中那些单元在处理条件下的平均结果等于处理组中那些单元在处理条件下的平均结果：

$ E(Y_i (1) | D_i = 0, X_i) = E(Y_i (1) | D_i = 1, X_i) = E(Y_i (1) | X_i) . $

因此，给定 $X_i$，$Y_i$ 的期望值独立于 $D_i$。利用迭代期望定律，ATT 由下式给出：

$ op("ATT") &= E[Y_i (1) - Y_i (0) | D_i = 1] \
  &= E[E[Y_i (1) - Y_i (0) | D_i = 1, X_i] | D_i = 1] \
  &= E[E[Y_i (1) | D_i = 1, X_i] - E[Y_i (0) | D_i = 1, X_i] | D_i = 1] . $

项 $E[Y_i (0) | D_i = 1, X_i]$ 是反事实的，但在基于可观察变量选择的假设下，我们有：

$ op("ATT") = E[E[Y_i (1) | D_i = 1, X_i] - E[Y_i (0) | D_i = 0, X_i] | D_i = 1] . $

我们可以把它改写为：

$ op("ATT") = E[delta_x | D_i = 1] , $

其中 $delta_x$ 是在每个 $X_i$ 值处按处理状态划分的均值差：

$ delta_x = E[Y_i (1) | D_i = 1, X_i] - E[Y_i (0) | D_i = 0, X_i] . $

这就是所谓“精确匹配”所采用的识别策略。非形式地说，它建议预处理数据，使每个处理组单元与所有具有完全相同协变量值的可用对照组单元匹配（不要把精确匹配与一对一精确匹配混淆，后者更有限，因为每个处理组单元只使用一个对照组单元）。如果在精确匹配之后，大量处理组单元与一个或多个对照组单元精确匹配，那么我们就以很小的低效率实现了精确平衡。这意味着匹配处理组与对照组单元平均结果之间的（加权）差异足以获得 ATT 的无偏估计。我们在括号里加上“加权”，因为每个处理组单元可以与不止一个对照组单元匹配，建议在精确匹配子类之间采用加权均值差，以考虑处理组与对照组单元数量的差异。注意，如果某些处理组单元因不存在至少一个具有完全相同协变量值的对照组单元而无法匹配，精确匹配程序就会丢弃这些处理组单元。通过丢弃某些处理组单元，我们改变了估计目标：它不再是 ATT，而是其更局部的版本（Crump et al., 2009; Rubin, 2010）。如第 3 章 3.3.3 节所讨论的，这可能削弱估计的外部有效性。只要研究者对此透明并说明其就新的处理组单元集合而言的后果，这一选择就是合理的（Iacus et al., 2012: 5）。

如果找不到足够数量的精确匹配，从而必须丢弃许多处理组单元，研究者就必须转向其他匹配程序，这些程序预处理数据，使每个处理组单元与所有具有近似相同协变量值的可用对照组单元匹配。

#subsec[4.3.3　倾向得分同义反复]

近似匹配程序的最佳实践包括两个步骤。第一步丢弃位于两组所谓“共同支撑”之外的处理组与对照组单元。非形式地说，共同支撑假设要求：对于任何具有给定协变量值的处理组单元，也必须能够观察到具有相同（或近似相同）协变量值的对照组单元。因此，确保共同支撑要求研究者丢弃处理组与对照组单元经验密度不重叠的观测，因为纳入这些观测将需要从数据外推，从而可能产生相当大的模型依赖。

为完成这第一步，King 与 Zeng（2007）建议从对照组中修剪位于处理组“凸包”之外的观测。非形式地说，只有一个处理前协变量 $X$ 时，处理组的凸包就是处理组中 $X$ 观测子集的范围，因此 $X$ 值大于 $max(X | T = 1)$ 或低于 $min(X | T = 1)$ 的对照组单元被丢弃。类似地，如果任何处理组单元落在对照组单元的凸包之外，它们也被丢弃（另见 Iacus & Porro, 2009 提出的另一种识别共同支撑的保守方式）。再次记住，丢弃处理组单元会改变估计目标：它不再是 ATT，而是其更局部的版本。

第二步按某种度量把处理组单元与对照组单元匹配，使它们尽可能接近。然而，正如所预料的，确定应在哪些维度上评估处理组与对照组单元之间的接近程度（即选择纳入 $X_i$ 的处理前协变量）并不容易：研究者可能愿意纳入大量协变量，其中许多是多值或连续的。这个问题被称为“维度灾难”。

Rosenbaum 与 Rubin（1983）通过发展一种基于倾向得分的匹配程序解决了这一问题；倾向得分被定义为在研究者所选处理前协变量条件下接受处理的条件概率。他们从通常的基于可观察变量选择假设出发：一旦以 $X_i$ 为条件，处理组中那些单元在对照条件下的平均潜在结果应当等于对照组中那些单元在对照条件下的平均潜在结果。因此，以 $X_i$ 为条件，对照条件下的平均潜在结果应相同，无论处理条件如何：

$ E(Y_i (0) | D_i = 1, X_i) = E(Y_i (0) | D_i = 0, X_i) = E(Y_i (0) | X_i) . $

他们接着证明：如果潜在结果在协变量集 $X_i$ 条件下独立于处理状态，那么潜在结果在同一协变量集 $X_i$ 的某个标量函数（称为“倾向得分”）条件下也独立于处理状态。他们把协变量集 $X_i$ 压缩成一个一维变量，对每个单元 $i$ 度量在给定其协变量集 $X_i$ 值的情况下接受处理的概率 $P(D_i = 1 | X_i)$。通常，它通过 logit 或 probit 函数估计，把 $D_i$ 对一个常数项和研究者选择的协变量集 $X_i$ 回归，而不看 $Y_i$：

$ E(Y_i (0) | D_i = 1, P(X_i)) = E(Y_i (0) | D_i = 0, P(X_i)) = E(Y_i (0) | P(X_i)) . $

基于倾向得分的近似匹配方法倾向于跳过第一步，只在为每个观测 $i$ 估计倾向得分之后才检查共同支撑。事实上，它们丢弃倾向得分低于处理组单元倾向得分最小值或高于最大值的对照组单元（Khandker et al., 2010）。

然而，读者可能已经意识到，Rosenbaum 与 Rubin（1983）的倾向得分解决方案是一种同义反复。倾向得分是为了解决维度灾难问题（即要控制太多维度才能匹配处理组与对照组单元）而发展的。然而，既然我们不知道“真实”倾向得分，它就必须通过一个概率模型来估计，而该模型又把相同的维度作为自变量加入。此外，检查所估计倾向得分设定有效性的唯一方式（即检查所估计倾向得分是否是“真实”倾向得分的一致估计）是把样本按小的倾向得分区间分层，然后对每个区间中的每个协变量检验处理组与对照组单元的均值是否在统计上无差异。如果情况并非如此，研究者就必须改进其用于估计倾向得分的 probit 或 logit 函数设定，然后重新开始（Dehejia & Wahba, 1999; Becker & Ichino, 2002）。不幸的是，人们无法走出倾向得分同义反复：“它行得通时就行得通［当按倾向得分匹配能平衡原始协变量时］；它行不通时就真的行不通（而当它行不通时，就继续琢磨它）”（Ho et al., 2007: 219）。

#subsec[4.3.4　如何在匹配程序之间作选择？]

一旦研究者估计了每个单元 $i$ 的倾向得分，他们就必须选择一种度量来匹配处理组与对照组单元。可用的度量有若干种：它们在选择匹配项的策略以及给每个匹配项赋予的权重上有所不同。表 4.1 列出最广泛使用的基于倾向得分的近似匹配程序，并提供进一步阅读的参考文献（另见 Caliendo & Kopeinig, 2008）。

#tab("4.1", [基于倾向得分的最常见近似匹配技术], {
  set text(size: 8.4pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: true)
  align(center, table(
    columns: (0.20fr, 0.58fr, 0.22fr),
    inset: (x: 4pt, y: 3pt),
    align: (left + top, left + top, left + top),
    stroke: none,
    table.header([*技术*], [*描述*], [*进一步阅读*]),
    table.hline(stroke: 0.6pt),
    [最近邻匹配], [对每个处理组单元，算法找到倾向得分最近的对照组单元。这可以在有放回或无放回的情况下进行。在前一种情形中，一个未处理单元可以被用作多次匹配。在后一种情形中，如果最近的对照组单元已与另一个处理组单元匹配，算法就不再考虑它，并寻找一个新的。], [Smith (1997), Smith and Todd (2005)],
    [卡尺与半径匹配], [对每个处理组单元，卡尺匹配算法找到倾向得分落在研究者所选半径 $r$ 内的最近对照组单元。半径版本把每个处理组单元与半径 $r$ 内的所有对照组单元匹配。], [Smith and Todd (2005), Dehejia and Wahba (2002)],
    [分层匹配], [算法把样本划分为一组区间（层），使得在每一层中，处理组与对照组单元的倾向得分具有相同的均值。], [Imbens (2004)],
    [核匹配], [算法把每个处理组单元与（几乎）所有对照组单元的加权平均匹配，权重与倾向得分之间的距离成反比。], [Heckman et al. (1997, 1998)],
    table.hline(stroke: 0.5pt),
  ))
})

面对这份冗长且非穷尽的近似匹配程序清单，我们如何从中选择？方法论文献没有给出明确答案。既然匹配成功的主要诊断指标是平衡（即处理组与对照组协变量分布彼此相似的程度）以及预处理原始数据后保留的观测数量，一条经验法则是通过运行尽可能多的近似匹配程序来预处理原始数据。为避免任何确认偏误，研究者在不查看 $Y$ 的情况下进行这一比较至关重要。然后，他们必须选择在保持 $n$ 尽可能大的同时最大化平衡的程序（Ho et al., 2007）。正如读者可能预见的，这种寻找最大化平衡与观测数量的匹配程序可能很枯燥，因为研究者必须在可用算法之间手动迭代（Ho et al., 2007; Iacus et al., 2009; Heinmueller, 2012; King & Nielsen, 2019）。4.4 节描述两种解决这一问题的技术。

为评估平衡，Ho 等人（2007: 221）建议以下选项：第一，比较处理组中每个变量 $X_i$ 的均值与对照组中每个变量的均值（如果这些差异中有一个或多个超过相应 $X_i$ 变量标准差的四分之一，就需要更好的平衡）（Cochran, 1968）；第二，一次一个变量地比较处理组与对照组的直方图；第三，对每个变量使用分位数—分位数图（QQ 图）比较处理组与对照组每个变量的完整经验分布；最后，同样的 QQ 图也可用于处理组与对照组的倾向得分。即便这是同义反复的（它依赖倾向得分作为数据摘要来检查所选倾向得分匹配是否恰当），它也可能是一个好的低维摘要（Ho et al., 2007: 221–223; 另见 Rubin, 2001; Austin & Mamdani, 2006; Imai et al., 2008）。

有人可能反对说，通过丢弃未匹配观测来提高平衡会降低统计效率（即估计效应的均方误差可能增加）。然而，“效率应当是观察性研究者的次要关切”（Keele, 2015: 325）。在随机实验中，选择偏误已知为零，增加观测只是增加功效。另一方面，在观察研究中，增加样本量可能把置信区间缩小到排除了“真实”处理效应点估计的程度（Cochran & Chambers, 1965）。此外，Rosenbaum（2004, 2005）证明，在观察研究中，减少单元异质性既能降低抽样变异性，又能降低对未观察协变量偏误的敏感性。因此，作为经验法则，有理由通过匹配程序预处理原始数据，以根据一组可观察协变量减少处理组与对照组之间的异质性（关于理论与模拟结果，另见 Rubin & Thomas, 1992, 1996; Imai & Van Dyk, 2004; Imbens, 2004; Morgan & Winship, 2014; Stuart, 2010）。

#subsec[4.3.5　终点：参数结果分析]

在选择了在保持 $n$ 尽可能大的同时最大化平衡的匹配算法之后，研究者必须转向通常的参数分析以获得因果效应估计。事实上，匹配只是一种非参数统计工具，用于对原始数据中的单元重新加权或简单丢弃，使处理组与对照组在一组可观察协变量上尽可能相似；或者换一种说法，使处理变量尽可能独立于背景特征。

只有当处理组与对照组完全平衡时，才能通过观察到的两组结果之间的简单（加权）均值差估计因果效应。事实上，均值差等价于把 $Y_i$ 对 $D_i$ 回归而不包含任何控制变量，从而假定 $D_i$ 与 $X_i$ 不相关。这一假定只有在处理组单元实现精确匹配时才合理，而这非常不可能。在一个仍存在某些处理组与对照组不平衡的预处理样本上计算简单均值差，我们必定会陷入遗漏变量偏误。

因此，只要处理组与对照组并非完全平衡，研究者最好使用他们本来在未经预处理的原始数据上也会使用的同一参数模型。用匹配预处理数据使基于后续参数分析的因果效应估计远不那么依赖于建模选择与设定（Ho et al., 2007; Iacus et al., 2019）。

#sec[4.4　经验例示]

LaLonde（1986）第一个以实验数据为基准评估若干非实验估计量的表现。他的实验数据来自全国支持性工作示范项目（NSWD），这是一个 1975–1976 年在美国开展的补贴性工作经验项目。该项目包括先在庇护性培训环境中为受训者提供工作，然后帮助他们寻找正规工作。为参加 NSWD，潜在参与者必须满足一组旨在识别具有显著就业障碍之个人的资格标准。随后，实际处理（即补贴性工作经验）在满足资格标准的申请者中随机分配。

LaLonde（1986）使用处理组与对照组观察到的干预后收入之间的简单均值差，获得了补贴性工作经验效应的无偏估计：该程序估计使干预后收入增加 1,794 美元，95% 置信区间为 [551; 3,038]。因此，根据这一实验结果，该程序是成功的。然后，他把这一实验结果与若干非实验估计量的结果相比较；这些估计量应用于接受培训的 NSWD 观测（仅处理组单元）以及一组事后由两个标准总体调查数据集（即 CPS 与 PSID）构造的对照观测。他的发现表明，替代的非实验估计量产生非常不同的估计，其中大多数与实验基准有实质性偏离。

随后若干研究使用更近的统计程序重新分析了 LaLonde 的结果（例如 Dehejia & Wahba, 1999; Becker & Ichino, 2002; Smith & Todd, 2005; Iacus et al., 2009, 2012, 2019）。值得注意的是，Dehejia 与 Wahba（1999）把 LaLonde 的数据集限制为有 1974 年先前收入数据的个人，并把若干匹配估计与对 $X$ 完全饱和的 OLS 回归相比较（原始样本与复现材料可在 Dehejia 的页面获取：https://users.nber.org/~rdehejia/nswdata2.html）。他们得出结论：匹配程序优于对 $X$ 完全饱和的回归。然而，Smith 与 Todd（2005）表明，Dehejia 与 Wahba 的发现来自作者所选择的特定样本，在其他样本上并不成立。因此，他们主张，仅通过匹配预处理数据然后计算处理组与对照组之间（加权）均值差来估计因果效应，似乎并不比对 $X$ 完全饱和的 OLS 回归表现更好。因此，如 4.3.5 节所解释的，在用最大化平衡同时保留足够 $n$ 的匹配程序预处理数据之后，应当应用一种估计方法。例如，Smith 与 Todd（2005）发现匹配与双重差分的组合表现最佳。

本节为读者总结并简化这场关于 LaLonde 结果与匹配程序的漫长争论的最新贡献。我们确实聚焦于 Heinmueller（2012）与 Iacus 等人（2019）的理论细化，以及他们各自开发的算法：熵平衡（EB; Heinmueller & Xu, 2013）与粗化精确匹配（CEM; Blackwell et al., 2009）。

EB 与 CEM 在若干方面相似。这两种技术都用于观察研究，在基于可观察变量选择的假设下估计二值处理效应之前预处理原始数据，并且二者都旨在改善处理组与对照组之间的协变量平衡。此外，两种技术都通过要求研究者在预处理调整之前确立所需协变量平衡程度，克服了倾向得分同义反复。最后，二者在计算上都高效，并已被证明能降低通过参数结果分析随后估计处理效应时的模型依赖。

然而，它们也在重要方面有所不同。如下文所解释的，CEM 把每个协变量粗化为由研究者事先识别的实质上有意义的类别，然后在这一粗化尺度上精确匹配单元。无法精确匹配的处理组与对照组单元被丢弃。正如读者已经知道的，通过丢弃处理组单元，CEM 把估计目标从 ATT 变为对剩余处理组单元更局部的处理效应（关于这为何可能有益的理由见 Iacus et al., 2009）。另一方面，EB 不丢弃处理组单元，因此估计目标不变。4.4.1 与 4.4.2 节帮助读者熟悉这两种算法。

#subsec[4.4.1　熵平衡]

EB 是 Heinmueller（2012）提出的一种数据预处理方法。粗略地说，该算法如下运作。照例，研究者必须根据其实质知识、先前研究与数据可得性识别一组处理前协变量。然后，对每个协变量，研究者必须事先指定一组可能很大的平衡约束，以使处理组与对照组之间协变量分布的矩相等。矩指均值（一阶矩）、方差（二阶矩）与偏度（三阶矩）。例如，研究者可以要求对照组中一组协变量的均值（一阶矩）与处理组中同一组协变量的均值完全相等。此外，他们还可以纳入交互项，使得例如一个协变量的均值在另一个协变量的子组之间得到平衡。最后，算法搜索一组熵权重以满足研究者施加的平衡约束，同时尽可能接近均匀分布的基础权重，以防止信息损失。

EB 有若干吸引人的特征。其重新加权方案直接纳入研究者关于处理组中矩的知识，并调整权重以在有限样本中精确平衡协变量分布，而不丢弃任何处理组单元。这些是关键改进，因为它们克服了耗时的倾向得分模型搜索而不改变估计目标。此外，EB 产生的权重可以轻松纳入研究者即使没有预处理步骤本来也会使用的任何标准统计模型。

为说明 EB 的运作，Heinmueller 与 Xu（2013）依赖 Dehejia 与 Wahba（1999）已经使用过的原始 LaLonde 数据集（1986）的子集。该数据集提供关于 185 个参与补贴性工作经验的 NSWD 处理组单元以及 15,992 个来自当前人口调查社会保障署文件（CPS-1）的非参与者的信息。前者构成处理组，后者构成对照组。记住，这一对照组不是 NSWD 期间通过随机化识别的对照组；相反，这一对照组是事后使用 CPS 构造的。

处理变量 `treat` 对参与者为 1，对非参与者为 0。结果变量是 1978 年美元计的实际收入（`re78`）。可用的处理前协变量包括年龄（`age`）、受教育年限（`educ`）、婚姻状况（`married`）、无高中文凭（`nodegree`）、种族（`black`、`hispanic`）、1974 年（`u74`）与 1975 年（`u75`）失业的指示变量，以及 1974 年（`re74`）与 1975 年（`re75`）的实际收入。估计目标是因补贴性工作经验导致的 1978 年收入增加。

通过简单地把 `re78` 对处理变量与所有控制变量回归，似乎暴露于补贴性工作经验使 1978 年收入增加了 1,068 美元（图 4.1）。然而，95% 置信区间足够大，使相对估计在统计上与 0 没有不同。记住，在这一幸运情形中，我们从 NSWD 实验结果知道暴露于处理使 1978 年收入增加 1,794 美元，95% 置信区间为 [551; 3,038]。因此，原始数据上的 OLS 估计实质性地低于实验数据所确立的基准效应。

#fig("4.1", [原始数据上的 OLS 回归。], image("../figures/fig_4_1.png", width: 100%), width: 100%)

因此，作者使用 EB 预处理原始数据。`ebalance` 命令的基本句法要求研究者列出其将聚焦的处理变量（`treat`）与处理前协变量（例如 `age`、`educ`、`black` 与 `hispan`）。`ebalance` 中最重要的选项是 `targets(numlist)`，因为它允许研究者对纳入的协变量施加平衡约束。具体而言，研究者必须指定一个数字（1、2 或 3），对应于应为每个协变量调整的最高协变量矩。

例如，以下代码要求调整变量 `age`、`educ`、`black` 与 `hispan` 的均值、方差与偏度：

#raw(block: true, "ebalance treat age educ black hispan, targets (3)")

如图 4.2 所示，该命令返回处理组与对照组单元的数量。注意 EB 不丢弃处理组单元（185 个），从而保持原始估计目标。然后，它报告所选协变量在处理组与对照组中、在重新加权程序前后的均值、方差与偏度描述统计。正如所要求的，算法通过拟合 EB 权重完美地在一阶、二阶与三阶矩上平衡两组。默认情况下，EB 权重存储在一个名为 `_webal` 的变量中，可随时用于后续分析。

#fig("4.2", [`ebalance` 命令的输出。], image("../figures/fig_4_2.png", width: 100%), width: 100%)

通过在圆括号中写 2 而不是 3，算法本会只平衡同一变量的均值与方差；写 1，则只平衡同一变量的均值。该命令还允许为每个变量指定具体约束（见图 4.3）。例如，根据如下命令，`ebalance` 将为 `age` 与 `educ` 调整一阶矩，为 `black` 调整一阶与二阶矩，为 `hispan` 调整一阶、二阶与三阶矩。

#fig("4.3", [`ebalance` 命令的选项。], image("../figures/fig_4_3.png", width: 100%), width: 100%)

为重新加权原始 LaLonde（1986）数据集，Heinmueller 与 Xu（2013）纳入全部 10 个处理前协变量的均值、方差与偏度，再加上同一 10 个协变量的平方项与一阶交互项，以及 `age`、`educ`、`re74` 与 `re75` 的三次项，从而调整样本。

通过在重新加权数据上运行初始 OLS 回归，处理效应估计提示暴露于补贴性工作经验使 1978 年收入增加 1,761 美元，95% 置信区间为 [333; 3,190]。因此，重新加权数据上的简单 OLS 估计非常接近实验目标答案（1,794 美元，95% 置信区间 [551; 3,038]）。通过把 `re78` 仅对 `treat` 回归也可以得到类似结论（图 4.4）。

#fig("4.4", [重新加权数据上的 OLS 回归。], image("../figures/fig_4_4.png", width: 100%), width: 100%)

#subsec[4.4.2　粗化精确匹配]

所有基于倾向得分的匹配程序（见表 4.1）都假定数据生成过程基于简单随机抽样，这意味着从具有协变量 $X$ 的 $theta$ 个单元的总体中随机抽取固定规模 $n < infinity$ 的重复假设样本时，每个含 $n$ 个观测的样本具有相等的被选概率。

CEM 修改这一假设，理论化数据生成过程保证分层随机抽样。非形式地说，“分层”一词意味着随机抽样并不直接适用于 $theta$ 个单元的总体，而是适用于这一总体内由研究者根据其对协变量集 $X$ 的知识所识别的层或分区。例如，如果协变量集 $X$ 包括年龄、性别与收入，一个层可以指收入超过 25,000 美元的年轻男性。在这一层内部，样本选择应当是随机的（Iacus et al., 2019: 48–49）。然后，与所有其他匹配程序一样，CEM 立足于基于可观察变量选择的假设与共同支撑假设（即便是在每一层内部；见 Iacus et al., 2019: 50–51）。

正如读者可能已经意识到的，重点在于研究者对层的定义。作者强调，这一步是具体案例特定的，并关键地反映“研究者必须具备的知识”（Iacus et al., 2019: 54）。事实上，CEM 算法帮助研究者把被判定为相关的一组处理前协变量中的每个变量粗化为实质上有意义的类别，这些类别在减少变异的同时保留信息。最简单的例子是报告受教育年限的变量，它可以很容易地粗化为高中、大学肄业、大学毕业生等类别。

从 LaLonde 的数据集（1986）出发，Iacus 等人（2009, 2011, 2012, 2019）表明，CEM 在大量真实与模拟数据集上平均而言优于常用匹配程序，因为它降低了不平衡、模型依赖、估计误差、偏误、方差与均方误差。此外，它通常产生更多匹配单元。而且，改进倾向得分匹配时，研究者必须边际性地改变并重跑模型、重新检查不平衡、再重跑模型若干次（King & Nielsen, 2019）；而 CEM 使找到改善平衡的设定更容易。事实上，层是由研究者根据其对协变量的实质知识事先明确定义的：减少一个变量上的最大不平衡从不会对任何其他变量指定的最大不平衡产生任何影响（Iacus et al., 2012: 21）。让我们把这一算法应用于 Dehejia 与 Wahba（1999）已经使用过的原始 LaLonde 数据集（1986）的子集。关于在原始实验性 LaLonde 数据集上的应用，见 Blackwell et al.（2009）。

首先，我们必须通过 $lambda_1$ 统计量（Iacus et al., 2008）评估原始未匹配数据中的不平衡。这一统计量范围从 0（表示处理组与对照组之间完美的全局平衡）到 1（表示二者完全分离）（图 4.5）。

`imb`（意为“不平衡”）命令如下工作。研究者必须列出他们想要聚焦的处理前协变量（在例子中为 `age`、`educ`、`black` 与 `hispan`），随后是处理变量的标识（`treat`）。首先，Stata 输出显示 $lambda_1$ 统计量。在我们的例子中，$lambda_1 = 0.893$，表明原始未匹配数据高度不平衡。注意 $lambda_1$ 值本身并无价值：它是作为不同匹配解之间的比较点。0.893 是未匹配数据的基线参考。研究者必须把匹配数据上获得的 $lambda_1$ 值与未匹配数据上获得的 0.893 相比较，并验证匹配解是否带来了平衡的改善（Blackwell et al., 2009: 531）。

然后，输出显示额外的一维不平衡度量。第一列标记为 `L1`，报告为每个变量单独计算的 $lambda_1$ 统计量。第二列 `mean` 报告处理组与对照组之间的均值差。其余列报告两组分布经验分位数之差异对于每个变量的第 0、25、50、75 与 100 百分位数（图 4.6）。

#fig("4.5", [`imb` 命令的输出。], image("../figures/fig_4_5.png", width: 100%), width: 100%)

在获得未匹配数据的基线参考 $lambda_1$ 值后，我们通过调用 `cem` 命令应用 CEM 算法。粗略地说，CEM（1）从协变量 $X$ 开始并复制一份 $X^*$，（2）根据用户定义的切点（或 CEM 的自动分箱算法）粗化 $X^*$，（3）为 $X^*$ 的每个唯一观测创建一个层并把每个观测放入一个层，（4）把这些层指派给原始数据 $X$，并丢弃其层不包含至少一个处理组单元与一个对照组单元的任何观测。注意（4）可能同时丢弃处理组与对照组单元，从而改变估计目标；然而，它以透明的方式这样做。显然，较少的层会导致同一层内更多异质观测，从而更高不平衡，反之亦然（Blackwell et al., 2009: 527）。

#fig("4.6", [`cem` 命令的输出。], image("../figures/fig_4_6.png", width: 100%), width: 100%)

按照这一基本编码，`cem` 执行自动粗化。输出提供一个小表，报告按处理组划分的总观测数（`All`）、匹配数与未匹配数。值得注意的是，有两个处理组观测因为没有良好匹配而被丢弃（因此估计目标改变了）。

然后，输出提供关于匹配数据中不平衡的信息。预处理数据集中的不平衡等于 0.343，这意味着处理组与对照组单元之间的共同基础等于 66%。由于未匹配数据的基线参考 $lambda_1$ 值为 0.893，这一匹配解提高了两组之间的平衡。注意 `cem` 还生成权重（存储在 `cem_weights` 中）以供后续分析使用（图 4.7）。

#fig("4.7", [指定粗化方案的 `cem` 命令输出。], image("../figures/fig_4_7.png", width: 100%), width: 100%)

正如所预料的，`cem` 的附加价值在于它允许研究者为每个变量设定粗化方式，使实质上周无法区分的值被归为一组。例如，以下代码要求 `cem` 精确匹配所有二值变量与教育，并根据标准劳动力类别（即 15–19、20–24、25–34、35 及以上）匹配年龄。

这一匹配解不同于自动方法所得结果：平衡更差（从自动预处理数据集中的 0.343 变为按用户选择预处理数据集中的 0.431），但所有处理组单元都已匹配。由于我们尚未在处理组与对照组之间实现完美平衡，通过统计模型调整剩余不平衡是一个好主意。这可以利用 cem 权重来完成（图 4.8）。

#fig("4.8", [使用 `cem` 权重的 OLS 回归。], image("../figures/fig_4_8.png", width: 100%), width: 100%)

通过在重新加权数据上运行初始 OLS 回归，处理效应估计提示暴露于补贴性工作经验使 1978 年收入增加 1,499 美元，95% 置信区间为 [571; 2,428]。因此，cem 重新加权数据上的 OLS 估计相当接近实验目标答案（1,794 美元，95% 置信区间 [551; 3,038]）。

#sec[4.5　结论]

本章讨论了当受控随机化在实践中通常不可行或政治敏感、且没有令人信服的自然实验提供随机化替代时，统计相关据以证成因果解释所需的必要假设。

第一，本章承认在观察研究中，由于基于可观察变量选择的强假设无法轻易通过查看原始数据来检验（关于评估 OLS 对遗漏变量偏误的稳健性，见 Oster, 2019），因果推断始终有风险。本章阐明，归根结底，通过预处理原始数据所得估计的可靠性取决于基于可观察变量选择假设的有效性，这应由研究者逐案讨论。简言之，一旦你识别出一组协变量 $X_i$，你就应当问自己是否存在能够把单元推入处理的额外不可观察变量。如果答案是“否”，那么基于可观察变量选择的假设在理论上得到满足，匹配与加权程序就可能可信地帮助你发现因果关系。

第二，本章认可通过加权与匹配技术预处理原始数据以生成良好平衡样本，然后应用研究者本来无论如何都会在原始数据集上使用的熟悉估计方法的做法。事实上，即便这些实施步骤不能克服基于可观察变量选择的假设（即即便你对上一问题的回答是“是”），加权与匹配技术也会降低随后通过参数分析估计处理效应时的模型依赖。这意味着效应估计对模型设定中看似任意的选择变得远不那么敏感：如果处理组与对照组良好平衡，略微不同的模型设定不太可能改变分析的实质性经验结论。因此，强烈建议通过加权与匹配技术预处理原始数据以生成良好平衡的样本。在这方面，记住 CEM 可能丢弃处理组单元，而 EB 使估计目标保持不变。即便丢弃未匹配的处理组单元可能有益（Iacus et al., 2009），这一选择也应由研究者公开逐案讨论：例如，在调查中丢弃一个处理组受访者可能比丢弃整个地理区域更容易证成。

动手部分分别为 EB 与 CEM 算法的实施提供了实践指南。这一练习在著名的 LaLonde（1986）数据集上进行——这是一个幸运情形，我们知道来自 RCT 的“真实”平均处理效应，必须匹配或加权观测并调整模型设定，使估计尽可能接近实验结果（关于把 CEM 应用于评估波斯尼亚内战中维和任务有效性的例子，另见 Costalli & Negri, 2021）。

这并非实践中通常发生的情况。由于研究者不知道“真实”平均处理效应，他们在统计分析实施中面临若干决策，而且并不总是有经验法则可循。这里建议的实施步骤最可取的特征是，它们迫使研究者把必须满足的假设从阴影中取出，并在查看结果之前使其明确。

有若干事情可能出错。例如，研究者在检查低维摘要时可能遗漏不平衡的更高维方面，这可能影响估计。然而，由于即便没有预处理这也可能发生，遵循这里建议的步骤至少不应让事情更糟。此外，当预处理意味着损失某些处理组单元时，研究者应当公开讨论其在外部有效性方面的后果。

最后，与第 3 章与第 5 章所涵盖的技术一样，这里讨论的研究设计适合在控制混杂因素的同时，确立所关注给定变量（处理）与结果变量之间的因果关系。这里描述的实施步骤并非为探究连接所关注因素与结果的路径（见第 6 章）、识别观察到正面结果的完整条件集（见第 7 章）或已揭示效应背后的机制（见第 8 章）而设计。在承认这些局限的同时，这些实施步骤帮助研究者评估自己是否满足在应用中产生有效推断的必要条件，或者还差多远。祝你的应用研究好运。

#point-box("复习问题")[
  #num-list((
    [讨论为什么统计关联是作出因果主张的必要但非充分条件。],
    [通过潜在结果框架的透镜把因果推断识别问题形式化并加以讨论。],
    [匹配程序是否克服了与基于可观察变量选择假设相关的推断问题？],
    [精确匹配与近似匹配程序之间有何区别？列出上述四种基于倾向得分的近似匹配程序，并描述其中两种。],
    [为什么倾向得分对维度灾难的解决方案可以被视为一种同义反复？],
    [一旦处理组单元按照现有匹配算法之一与对照组单元匹配，通过处理组与对照组观察结果之间的简单均值差估计因果效应是否正确？],
    [比较 EB 与 CEM 预处理技术，强调它们分别如何应对倾向得分同义反复。],
    [定义以下关键词：确认偏误；基于可观察变量的选择；模型依赖；共同支撑；倾向得分；平衡。],
  ))
]

#point-box("复现材料")[
  4.4 节的数据与复现材料见：https://github.com/FedraNegri/CorrelationIsNotCausationYet-.git
]

#refs-heading()

#ref-entry[Angrist, J. D., & Pischke, J.-S. (2009). _Mostly harmless econometrics_. Princeton University Press.]

#ref-entry[Arceneaux, K., Gerber, A. S., & Green, D. P. (2006). Comparing experimental and matching methods using a large-scale voter mobilization study. _Political Analysis, 14_(1), 37–62.]

#ref-entry[Atkinson, R. L., Atkinson, R. C., Smith, E. E., Bem, D. J., & Nolan-Hoeksema, S. (1996). _Hilgard’s introduction to psychology_ (12th ed.). Harcourt Brace Jovanovich.]

#ref-entry[Austin, P. C., & Mamdani, M. M. (2006). A comparison of propensity score methods: A case-study estimating the effectiveness of post-AMI statin use. _Statistics in Medicine, 25_, 2084–2106.]

#ref-entry[Barnow, B. S., Cain, G. G., & Goldberger, A. S. (1980). Issues in the analysis of selectivity bias. In E. Stromsdorfer & G. Farkas (Eds.), _Evaluation studies_ (Vol. 5, pp. 43–59). Sage Publications.]

#ref-entry[Becker, S. O., & Ichino, A. (2002). Estimation of average treatment effects based on propensity scores. _The Stata Journal, 2_, 358–377.]

#ref-entry[Blackwell, M., Iacus, S., King, G., & Porro, G. (2009). cem: Coarsened exact matching in Stata. _The Stata Journal, 9_(4), 524–546.]

#ref-entry[Caliendo, M., & Kopeinig, S. (2008). Some practical guidance for the implementation of propensity score matching. _Journal of Economic Surveys, 22_(1), 31–72.]

#ref-entry[Cochran, W. G. (1968). The effectiveness of adjustment by subclassification in removing bias in observational studies. _Biometrics, 24_, 295–313.]

#ref-entry[Cochran, W. G., & Chambers, S. P. (1965). The planning of observational studies of human populations. _Journal of Royal Statistical Society, Series A, 128_(2), 234–265.]

#ref-entry[Cook, T. D., & Campbell, D. T. (1979). _Quasi-experimentation_. Houghton Mifflin.]

#ref-entry[Costalli, S., & Negri, F. (2021). Looking for twins: How to build better counterfactuals with matching. _Italian Political Science Review/Rivista Italiana di Scienza Politica, 51_(2), 215–230.]

#ref-entry[Cox, D. R. (1958). _Planning of experiments_. Wiley.]

#ref-entry[Crump, R. K., Hotz, V. J., Imbens, G. W., & Mitnik, O. (2009). Dealing with limited overlap in estimation of average treatment effects. _Biometrika, 96_, 187.]

#ref-entry[Dehejia, R. H., & Wahba, S. (1999). Causal effects in nonexperimental studies: Re-evaluating the evaluation of training programs. _Journal of the American Statistical Association, 94_(448), 1053–1062.]

#ref-entry[Dehejia, R. H., & Wahba, S. (2002). Propensity score matching methods for nonexperimental causal studies. _Review of Economics and Statistics, 84_(1), 151–161.]

#ref-entry[Goldberger, A. (1991). _A course in econometrics_. Harvard University Press.]

#ref-entry[Heckman, J. J., & Robb, R. (1985). Alternative methods for evaluating the impacts of interventions. In J. Heckman & B. Singer (Eds.), _Longitudinal analysis of labor market data_. Cambridge University Press.]

#ref-entry[Heckman, J., Ichimura, H., & Todd, P. (1997). Matching as an econometric evaluation estimator: Evidence from evaluating a job training programme. _Review of Economic Studies, 64_(4), 605–654.]

#ref-entry[Heckman, J., Ichimura, H., & Todd, P. (1998). Matching as an econometric evaluation estimator. _Review of Economic Studies, 65_(2), 261–294.]

#ref-entry[Heinmueller, J. (2012). Entropy balancing for causal effects: A multivariate reweighting method to produce balanced samples in observational studies. _Political Analysis, 20_, 25–46.]

#ref-entry[Heinmueller, J., & Xu, Y. (2013). ebalance: A Stata package for entropy balancing. _Journal of Statistical Software, 54_(7), 1–18.]

#ref-entry[Hernán, M. A. (2018). The C-word: Scientific euphemisms do not improve causal inference from observational data. _American Journal of Public Health, 108_, 616–619. https://doi.org/10.2105/AJPH.2018.304337]

#ref-entry[Ho, D. E., Imai, K., King, G., & Stuart, E. A. (2007). Matching as nonparametric preprocessing for reducing model dependence in parametric causal inference. _Political Analysis, 15_, 199–236.]

#ref-entry[Holland, P. W. (1986). Statistics and causal inference. _Journal of the American Statistical Association, 81_(396), 945–960.]

#ref-entry[Iacus, S. M., & Porro, G. (2009). Random recursive partitioning: A matching method for the estimation of the average treatment effect. _Journal of Applied Econometrics, 24_, 163–185.]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2008). _Matching for causal inference without balance checking_. http://gking.harvard.edu/files/cem.pdf]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2009). CEM: Coarsened exact matching software. _Journal of Statistical Software, 30_(9). http://gking.harvard.edu/cem]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2011). Multivariate matching methods that are monotonic imbalance bounding. _Journal of the American Statistical Association, 106_(493), 345–361.]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2012). Causal inference without balance checking: Coarsened exact matching. _Political Analysis, 20_, 1–24.]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2019). A theory of statistical inference for matching methods in causal research. _Political Analysis, 27_(1), 46–68.]

#ref-entry[Imai, K., & van Dyk, D. A. (2004). Causal inference with general treatment regimes: Generalizing the propensity score. _Journal of the American Statistical Association, 99_(September), 854–866.]

#ref-entry[Imai, K., King, G., & Stuart, E. (2008). Misunderstandings among experimentalists and observationalists about causal inference. _Journal of the Royal Statistical Society, Series A, 171_, 481–502.]

#ref-entry[Imbens, G. W. (2004). Nonparametric estimation of average treatment effects under exogeneity: A review. _Review of Economics and Statistics, 86_, 4–29.]

#ref-entry[Imbens, G. M., & Wooldridge, J. M. (2008). Recent developments in the econometrics of program evaluation. _NBER Working Paper No. 14251_. http://www.nber.org/papers/w14251]

#ref-entry[Keele, L. (2015). The statistics of causal inference: A view from political methodology. _Political Analysis, 23_, 313–335.]

#ref-entry[Khandker, S. R., Koolwal, G. B., & Samad, H. A. (2010). _Handbook on impact evaluation: Quantitative methods and practices_. World Bank. https://openknowledge.worldbank.org/handle/10986/2693 License: CC BY 3.0 IGO.]

#ref-entry[King, G., & Nielsen, R. (2019). Why propensity scores should not be used for matching. _Political Analysis, 27_(4), 435–454.]

#ref-entry[King, G., & Zeng, L. (2006). The dangers of extreme counterfactuals. _Political Analysis, 14_, 131–159.]

#ref-entry[King, G., & Zeng, L. (2007). Detecting model dependence in statistical inference: A response. _International Studies Quarterly, 51_, 231–241.]

#ref-entry[King, G., Keohane, R. O., & Verba, S. (1994). _Designing social inquiry: Scientific inference in qualitative research_. Princeton University Press.]

#ref-entry[LaLonde, R. (1986). Evaluating the econometric evaluations of training programs. _American Economic Review, 76_, 604–620.]

#ref-entry[Manski, C. F. (1995). _Identification problems in the social sciences_. Harvard University Press.]

#ref-entry[Manski, C. F. (2007). _Identification for prediction and decision_. Harvard University Press.]

#ref-entry[Martini, A., & Sisti, M. (2009). _Valutare il successo delle politiche pubbliche_. Il Mulino.]

#ref-entry[Matzkin, R. L. (2007). Nonparametric identification. _Handbook of Econometrics, 6_, 5307–5368.]

#ref-entry[Miles, J., & Shevlin, M. (2001). _Applying regression & correlation. A guide for students and researchers_ (pp. 113–135). Sage Publications.]

#ref-entry[Morgan, S. L., & Winship, C. (2014). _Counterfactuals and causal inference: Methods and principles for social research_ (2nd ed.). Cambridge University Press.]

#ref-entry[Oster, E. (2019). Unobservable selection and coefficient stability: Theory and evidence. _Journal of Business & Economic Statistics, 37_(2), 187–204.]

#ref-entry[Pearl, J. (2009a). _Causality: Models, reasoning, and inference_ (2nd ed.). Cambridge University Press.]

#ref-entry[Pearl, J. (2009b). Letter to the editor. _Statistics in Medicine, 28_, 1415–1416.]

#ref-entry[Robins, J. M., & Rotnitzky, A. (2001). Comment on the Peter J. Bickel and Jaimyoung Kwon, ‘Inference for semiparametric models: Some questions and an answer’. _Statistica Sinica, 11_, 920–936.]

#ref-entry[Rosenbaum, P. R. (1984). The consequences of adjusting for a concomitant variable that has been affected by the treatment. _Journal of the Royal Statistical Society, Series A, 147_, 656–666.]

#ref-entry[Rosenbaum, P. R. (2002). _Observational studies_ (2nd ed.). Springer.]

#ref-entry[Rosenbaum, P. R. (2004). Design sensitivity in observational studies. _Biometrika, 91_(1), 153–164.]

#ref-entry[Rosenbaum, P. R. (2005). Heterogeneity and causality: Unit heterogeneity and design sensitivity in observational studies. _American Statistician, 59_(2), 147–152.]

#ref-entry[Rosenbaum, P. R., & Rubin, D. B. (1983). The central role of the propensity score in observational studies for causal effects. _Biometrika, 70_, 41–55.]

#ref-entry[Rubin, D. B. (1974). Estimating causal effects of treatments in randomized and nonrandomized studies. _Journal of Educational Psychology, 6_, 688–701.]

#ref-entry[Rubin, D. B. (1978). Bayesian inference for causal effects: The role of randomization. _The Annals of Statistics, 6_, 34–58.]

#ref-entry[Rubin, D. B. (2001). Using propensity scores to help design observational studies: Application to the tobacco litigation. _Health Services & Outcomes Research Methodology, 2_(December), 169–188.]

#ref-entry[Rubin, D. B. (2010). On the limitations of comparative effectiveness research. _Statistics in Medicine, 29_(19), 1991–1995.]

#ref-entry[Rubin, D. B., & Thomas, N. (1992). Characterizing the effect of matching using linear propensity score methods with normal distributions. _Biometrika, 79_, 797–809.]

#ref-entry[Rubin, D. B., & Thomas, N. (1996). Matching using estimated propensity scores, relating theory to practice. _Biometrics, 52_, 249–264.]

#ref-entry[Sekhon, J. S. (2009). Opiates for the matches: Matching methods for causal inference. _Annual Review of Political Science, 12_, 487–508.]

#ref-entry[Smith, H. (1997). Matching with multiple controls to estimate treatment effects in observational studies. _Sociological Methodology, 27_, 325–353.]

#ref-entry[Smith, J. A., & Todd, P. E. (2005). Does matching overcome LaLonde’s critique of nonexperimental estimators? _Journal of Econometrics, 125_, 305–353.]

#ref-entry[Stuart, E. A. (2010). Matching methods for causal inference: A review and a look forward. _Statistical Science, 25_(1), 1–21.]

#subsec[延伸阅读]

#ref-entry[Caliendo, M., & Kopeinig, S. (2008). Some practical guidance for the implementation of propensity score matching. _Journal of Economic Surveys, 22_(1), 31–72.]

#ref-entry[Heinmueller, J. (2012). Entropy balancing for causal effects: A multivariate reweighting method to produce balanced samples in observational studies. _Political Analysis, 20_, 25–46.]

#ref-entry[Iacus, S. M., King, G., & Porro, G. (2019). A theory of statistical inference for matching methods in causal research. _Political Analysis, 27_(1), 46–68.]

#ref-entry[Keele, L. (2015). The statistics of causal inference: A view from political methodology. _Political Analysis, 23_, 313–335.]

#ref-entry[Smith, J. A., & Todd, P. E. (2005). Does matching overcome LaLonde’s critique of nonexperimental estimators? _Journal of Econometrics, 125_, 305–353.]
