#import "../template.typ": *

// ================= 第 2 章 不确定性的类型 =================
#ch[第 2 章　不确定性的类型]
#authors[彼得·F. 佩尔茨（Peter F. Pelz）、马克·E. 普费奇（Marc E. Pfetsch）、塞巴斯蒂安·克斯廷（Sebastian Kersting）、米夏埃尔·科勒（Michael Kohler）、亚历山大·马泰（Alexander Matei）、托比亚斯·梅尔茨（Tobias Melz）、罗兰·普拉茨（Roland Platz）、马克西米利安·舍夫纳（Maximilian Schaeffner）、斯特凡·乌尔布里希（Stefan Ulbrich）]

#absblock[本章旨在定义技术系统中不同类型的不确定性，并为全书提供统一的术语。不确定性确实有着不同的面孔。首先依据对不确定性来源的认知程度加以区分：随机不确定性、不精确性（incertitude）或无知。随后讨论不确定性的三种主要表现形式：数据不确定性、模型不确定性与结构不确定性。]

本书关注被设计、制造和使用的物理系统与信息物理系统。因此，我们的语境是工程设计、生产与使用，并结合提供方法与策略的应用数学，以及提供社会与司法框架的法学。不确定性出现在系统设计、生产与使用的每一步，并需要在设计阶段予以预见。本章围绕不同类型的不确定性及其量化展开，以支撑分析。

事实上，在驾驭不确定性之前，必须先识别不确定性。为此，定义各个不确定性类型是有益的。我们用两个相互独立的分类器对不确定性进行分类，分别识别其表现形式与效应。第一个分类器把握不确定性对系统核心的效应，区分随机不确定性、不精确性与无知，所得决策图见图 2.1。第二个分类器区分数据、部件与结构。二者共同得到图 2.2 所示的 $3 times 3$ 矩阵。

#fig("2.1", [依据效应与概率将不确定性划分为随机不确定性、不精确性与无知的分类器 [8, 18]])

该矩阵可以应用于产品生命周期的所有阶段，即设计、生产与使用阶段。这一点尤为重要，因为在过去二十年里，不确定性量化已成为工程、计算机科学与数学中一个蓬勃发展的研究领域 [20, 39]。

= 按效应与概率分类

图 2.1 以决策图的形式展示了第一个分类器。第一个决策是：不确定的过程特性对过程或结构功能的效应是已知还是未知？这包括对系统功能与质量的效应是已知还是未知的判断；回顾一下，系统功能通常表示为一个约束 $g(x) <= 0$，而质量用努力 $F_1$、可用性 $F_2$ 与可接受性 $F_3$ 来衡量，见第 1.6 节。

若效应未知，我们称之为无知。若效应已知，则称之为概率。第二个问题是：效应的概率是已知还是未知？如果效应的概率只得到部分量化，我们称之为不精确性；如果效应的概率得到充分量化（如图 1.4 示意），则称之为随机不确定性 [8, 18]。

随机不确定性这一类意味着过程状态的概率密度函数（如图 1.4 所示）是已知的。此时，可以描述、量化并评价不确定性。不精确性这一类在机械工程中非常常见，它被用于大批量生产中的许多过程，例如 1899 年弗朗茨·罗伊洛（Franz Reuleaux，书中写作 Relaux）所描述的互换性制造（Austauschbau）[47]：尽管不同的人在不同的机器上制造两个零件，零件 A 仍能与零件 B 配合。互换性制造的不精确性通过系统抽取样本的测量数据或体现在公差等级中的经验来驾驭。随机不确定性与不精确性这两类导致非确定性系统设计，而无知（即被忽视的不确定性）则意味着确定性系统设计。

= 按数据、部件与结构分类

第一个分类器区分不确定性的效应与量化；第二个分类器的动机来自系统设计 [42]。理解这个分类器的最好方式是心中想着一个物理系统，例如第 3.6 节介绍的三个演示系统——轻量化结构 MAFDS、主动空气弹簧和 3D 伺服压力机，或图 1.7 所示的静液传动。

过程链、系统与结构由实现系统各子功能的部件或单个过程组成。下文中提到模型与模型不确定性时，我们可能把模型理解为系统的单个过程或部件；也可能指满足一个或多个特定系统功能 $g_s$ 的组合系统。正如第 1 章所指出的，不同系统可能满足同一功能；某些可能的系统可能未被评价。我们称这种不知为结构不确定性。

应用第二个分类器得到（a）数据不确定性、（b）模型不确定性与（c）结构不确定性，它们构成图 2.2 的各列。图 2.1 所示的第一个分类器则给出图 2.2 矩阵的各行：（i）随机不确定性、（ii）不精确性与（iii）无知。

从上到下，对数据、模型与结构的置信度依次递减。于是，数据中不同类型的不确定性（即数据不确定性）的区分如下。数据 $theta = overline(theta) + delta theta$ 若可以建模为具有分布 $P(theta)$ 或密度 $p(theta)$ 以及期望值/均值 $overline(theta)$ 的随机变量的实现，则服从随机不确定性。若数据只知道位于给定的模糊集或区间之内，则出现不精确性。若在问题分析中不考虑数据的不确定性从而将其忽略，则称为无知。更详细的讨论见第 2.1 节。

对于模型不确定性，分类如下：经过验证与确认的模型服从已量化的随机不确定性；只要模型只是被猜想，即在没有实验证据的情况下被假设，就存在不精确性；若模型未知，则称为无知，这与图 1.5 所示的图式一致。上述分类由第 1.3 节给出的所需模型特征加以补充；这里模型具有以下三项品质：一致性、正确性与简洁性，见第 1.3 节。

#fig("2.2", [不确定性分类：（i）随机不确定性、（ii）不精确性、（iii）无知；以及 a 数据不确定性、b 模型不确定性、c 结构不确定性])

为了表示特定部件或系统，采用隐式形式的模型

#eqn("2.1", $ f(u, y, z, m, ...) = 0, $)

其中 $f$ 为模型函数，$u$ 为输入（如控制值或边界值），$y$ 为内部变量（如状态），$z$ 为模型输出（即所关注的量），$m$ 为需要标定的模型参数。有时 $u$ 被划分为二值设计变量或其他决策变量。在许多情况下，上述方程对给定的 $u$ 与 $m$ 可解，从而 $y$ 与 $z$ 唯一确定，此时模型化简为显式形式。当模型表示输入—输出关系时，这种情况经常出现。

如第 1 章所述，在工程与自然科学中不存在精确的模型。因此，为了表示现实，可以使用一个模型差异函数 $delta f(...)$ 来刻画现实与由 $f$ 给出的模型之间的差异，从而得到"真实"模型

#eqn("2.2", $ f(u, y, z, m, ...) + delta f (...) = 0. $)

因此，$delta f$ 在多数情况下不为零，其解析表达式一般是未知的。如果 $delta f$ 可以建模为随机变量，我们就把它视为随机模型不确定性；此时，$delta f$ 的分布取决于参数 $m$ 以及附加的先验假设。如果采用非概率方法对差异函数建模，则 $delta f$ 的极小—极大值与参数 $m$ 之间存在函数关系。如果 $delta f$ 无法量化，则假定模型不精确，无知占主导，正如第 1 章所指出的。更详细的讨论见第 2.2 节。

关于结构不确定性，存在 $N >> 1$ 个相互竞争的结构 $S_i$（$i = 1, ..., N$），它们在精度区间 $g_s - g = plus.minus delta g$ 内都满足同一特定系统功能 $g_s$，但这些结构在质量 $F$ 上可能不同。如果完整的设计规范未被探索，即 $S != S_"opt"$，我们就称之为被忽视的结构不确定性。第 2.3 节将更详细地讨论结构不确定性。

== 2.1　数据不确定性

#authors[塞巴斯蒂安·克斯廷（Sebastian Kersting）、罗兰·普拉茨（Roland Platz）、米夏埃尔·科勒（Michael Kohler）、托比亚斯·梅尔茨（Tobias Melz）]

在工程科学中，为数值模拟生成与评价数据、高安全要求技术系统的实验测试、代表性过程或归档数据，对于充分预测与评价系统性能起着重要作用，参见第 1.4 节。当所需数据（如模型参数）的数量、类型与分布不完整、未知或不足时，就存在数据不确定性；在此背景下，第 1.4 节讨论的数据质量是一个重要因素。本节阐明"数据不确定性"这一表述，并对描述其不同形式的各种途径进行分类。为此，简要概述分析数据不确定性的概率方法（进一步区分频率学派与贝叶斯推断）与非概率方法，以及参数方法与非参数方法。按照这些途径，本节讨论图 2.1 所示的随机数据不确定性与不精确性分类。

=== 2.1.1　引言

在本书中，我们区分两类一般类型的数据：具有可量化值的模型参数 $m$ 与状态变量 $u$、$z$。模型参数描述技术系统的特性，例如数学或计算机模型的几何与材料特性，如梁单元的长度或宽度、质量、杨氏模量等。把一个或多个部件的几何与材料特性聚合成影响系统或结构中过程的新模型参数表达式，如刚度或阻尼，是承载系统计算机模型中的重要量。模型以数学方式与这些参数相关联，模型不确定性可能变得相关，见第 2.2 节。状态变量描述输入与输出条件，如机械载荷、应力与应变、位移、速度、加速度等，它们通过模型与模型参数在数学上相关联。

一方面，模型参数 $m$ 与状态变量 $u$ 是用计算机模型进行数值模拟以预测系统行为（例如结构在振动激励下的动态行为）的输入数据，它们也是用于确认预测的实验测试的输入量。另一方面，作为模拟与测试输出 $z$ 的系统行为，大多是从模型参数经数学转换可推断出的状态变量或其他测量量。例如，测量梁单元的侧向力及由此产生的侧向挠度即可得到其刚度。

以模型参数或状态变量形式出现的数据可能是单一值或分布值，二者都受不确定性影响。单一值或分布值可能以多种方式变化，取决于设计者对数据的了解以及使其不确定的其他条件。例如，梁单元长度这样的模型参数可能因生产公差而变化，从而影响计算机模拟或实验测试的输出。

一般而言，会出现两种基本类型的数据不确定性：偶然型（aleatoric）或认知型（epistemic）数据不确定性。偶然型不确定性 [67] 也称为不可约不确定性 [62] 或变异性 [67]，它是客观的 [32]，通常用概率分布函数来刻画；文献 [7] 将其假定为现象的内在随机性。认知型不确定性也称为可约不确定性 [50, 62]、无知不确定性 [50] 或简称不确定性 [67]，它是可约的 [62]、主观的 [32]，源于知识缺乏 [62] 以及数据不足或不完整 [7]。两类不确定性都可以通过概率方法与非概率方法来描述，参见 [33, 38, 44]。概率方法可进一步分为参数方法（采用频率学派或贝叶斯推断）与非参数方法。

考虑到偶然型与认知型数据不确定性，本书区分随机数据不确定性与不精确性。它们取决于关于数据分布的知识与假设，具体说明如下。

=== 2.1.2　随机数据不确定性

若数据可以建模为具有分布 $P(theta)$ 的随机变量 $theta$ 的实现，我们假定数据服从随机不确定性。此时，可以使用参数或非参数方法以及频率学派或贝叶斯推断方法来近似分布，以供进一步的不确定性分析。这些方法很大程度上取决于关于数据的知识，例如是否存在测量数据样本以及（若有）其样本量。所有分析随机数据不确定性的方法都在如下假设下进行：某个事件以给定概率是可能的 [33]。

在参数方法中，假定底层分布依赖于有限维参数，这些参数完全描述分布 $P(theta)$。对于测量误差或生产公差，典型的选择是正态分布，此时随机变量 $theta$ 的分布由均值 $overline(theta)$ 与标准差 $sigma(theta)$ 唯一确定。若分布信息不完整或没有可用样本，可利用工程或物理知识来近似参数；若有足够的样本，则可应用极大似然估计器估计分布参数，参见 [21]。

在非参数方法中，分布的描述仅基于观测，参见 [57, 第 4.8 章]。底层分布不需要特定的有限维参数，而可以例如应用核密度估计器来估计 $P(theta)$ 相应的概率密度函数 $p(theta)$，参见 [43, 49]。在多数情况下，若只有少于 50 个数据点的相对较小样本，且分布假设正确，极大似然方法在收敛性方面比核密度估计器给出更充分的结果。然而，达到充分结果所需的实际样本量可能不同，并取决于具体应用。

若输入数据的分布已知或按上述方式估计得到，则可使用若干方法进行概率计算机模拟以获得其概率输出预测，例如文献 [5, 10, 15, 39, 41, 51, 54] 中所述的蒙特卡罗模拟（MCS）方法。

MCS 方法取决于所选取的推断途径，这意味着输出数据分布可能因频率学派或贝叶斯视角而不同，它们在关于数据分布性质的底层假设上存在差异 [57]。在频率学派看来，概率定义为在大量重复实验时事件发生的频率；贝叶斯视角则把概率视为基于先验知识与假设的主观值分布，并随着数据的观测而构建或更新，其算法例如马尔可夫链蒙特卡罗技术、Metropolis–Hastings 算法等，见 [57]。基于贝叶斯推断的方法主要用于模型参数标定与确定模型不确定性，见第 2.2、4.1 与 4.3 节。然而，由于需要推断每个参数的后验分布，其计算量很大 [9]。

=== 2.1.3　不精确性

若数据不能建模为具有分布 $P(theta)$ 的 $theta$ 的实现，我们就说数据服从不精确性。输入数据的分布是未知的，分析可以基于模糊集理论或直接区间分析来进行，它们提供关于某一数据值位于最小值与最大值之间的可能性信息。这些可能性方法与评价随机数据不确定性的概率方法不同，基本上分析一个事件是可能的还是不可能的 [33]。下面简要说明。

= 模糊数据不确定性

模糊集理论由扎德（Zadeh）于 1965 年提出 [66]。此后涌现出模糊逻辑、模糊建模、模糊算术等众多子领域 [19]。在模糊框架下，数据被表示为集合 $A$ 的成员元素，可用特征函数或隶属函数 $mu_A : A -> [0, 1]$ 来定义：若 $mu_A (x) = 1$ 则元素 $x$ 属于该集合，若 $mu_A (x) = 0$ 则不属于 [19]。隶属函数的形式多种多样，可以是三角形、高斯型、指数型等。一种实用方法是使用所谓的 $alpha$ 截集，把隶属函数划分为若干区间，以确定一个值位于该区间内的可能性 [33]。文献 [48] 给出了工程应用中用于数据不确定性分析的模糊方法综述，应用模糊算术可参见 [19]，基于模糊算术的模糊集理论在 [66] 中讨论。然而，由于缺乏结构化、系统化的理论阐述，目前只有少数实用方法 [19]。

= 基于区间的数据不确定性

如果既没有分布函数也没有隶属函数来描述数据的出现，那么基于区间的方法可能是有用的。此时通常假定不确定数据位于最小值与最大值之间。从悲观视角看，最坏情况便成为进一步研究的对象。每个参数区间由一对最小/最大值构成，加、减、乘、除四条基本运算规则对每个区间参数都成立。然而，直接区间算术评价的质量取决于区间参数在确定性计算机模型的支配函数中出现的频繁程度，即区间在传播时会变大。此外，构建含成对最小/最大值的区间参数计算机模型可能要求高且耗时；而且，在区间算术中仅使用极少出现的极端值，往往会导致高估不确定性 [1]。

区间可以由随机方式引出，例如若假定数据服从正态分布，则 $overline(theta) plus.minus 3 sigma(theta)$ 这样的区间可指定最小与最大值（原文为"$overline(theta) plus.minus 3 sigma(theta) 2$-intervals"，其中 2 疑为样本量或误排）。最终，可以采用如 [1, 40] 所示的可能性方法。

在高维情形下，为避免使用导致高估的极端值，通常把限制区间替换为椭球，此时最坏情况分析变得更复杂。例如 [11, 28–30, 55] 所示，在这种悲观设定下驾驭数据不确定性需要引入不确定性集合的精细优化技术，另见第 6.1 节。

== 2.2　模型不确定性

#authors[亚历山大·马泰（Alexander Matei）、罗兰·普拉茨（Roland Platz）、斯特凡·乌尔布里希（Stefan Ulbrich）、马克西米利安·舍夫纳（Maximilian Schaeffner）]

在科学与技术中，数学模型常被用来解释自然现象，并描述、量化与控制工程过程。我们特别关注数学模型及其精度；关于其他类型的模型，参见第 1 章。之所以如此，是因为数学模型使数值模拟能够预测真实技术产品、系统与过程在其生命周期中的行为、结果或成果，见第 1.2 节。然而，一个常见的观察是，这些模型的使用受到不确定性的影响，而这种不确定性可以追溯到系统设计阶段。在早期产品开发尤其是数学建模中，可以识别出造成这种不确定性的若干原因。我们关于技术系统物理行为的无知，导致模型只是现实的近似，可能只在特定的输入与参数范围内有效，参见图 1.5。

这里简要提及两类无知。第一类称为知识缺乏（lack of knowledge），指对我们而言未知、不熟悉、尚无名称的对象或过程。只要一种新材料置于新环境之中，就会出现知识缺乏的例子：它对环境的反应、在载荷或压力下的行为及其磨损，都需要被观察、评价和概括。这对科学家和工程师都是挑战。第二类包括我们已知但在建模中被忽略、忽视或排除在考虑之外的效应，我们称之为知识漠视（disregard of knowledge）。例如，线性弹性弹簧在载荷下其变形与载荷力成正比，但这只在载荷低于某一阈值时成立；当载荷超过该极限时，弹簧材料表现出非线性、塑性或滞回型行为，这种非线性的行为难以建模，因而常被忽略。

模型不确定性的另一个来源是用于离散化无法解析求解的方程时所采用的数值方法。在工程应用中，有限元方法是一种常用的数值近似方案。在多数情况下，有限元数值离散化引起的不确定性不仅可以量化，而且可以通过标准方法加以驾驭，例如建立误差估计 [46]。多数情况下数值误差相对较小，而更严重的模型不确定性来源是物理或经验关系的缺失或不完整。此外，人为因素也会造成模型不确定性。本书介绍用于检测、量化和驾驭模型不确定性的方法与技术（见第 4.3 节），它们通常普遍适用，与上述原因无关。

当输入与输出、模型参数与其他内部变量之间的函数关系，以及模型的范围与复杂性未知、不完整、不充分或不合理时，就存在模型不确定性。设计者所面临的困境是：在早期设计阶段，在标定、验证与确认过程开始之前，不确定性的程度难以检测。即使在最终产品装配完成后的使用阶段，仍会残留一定程度的不确定性，因为全尺寸产品与缩比原型并不完全一致，计算机模型同样如此。人们已发展了各种数学方法，利用关于函数关系、范围与复杂性以及所需数据（这些数据本身也可能不确定）的不同先验知识来应对模型不确定性。

本书的一个目标是理解并评价尤其是高安全要求承载机械系统中的不确定性。本节简要概述描述、量化与驾驭模型不确定性的不同途径。在此语境下，"驾驭"意味着在验证与确认过程中意识到并能够量化模型不确定性，例如通过基于数据的训练。由此得到经过调整的数学模型，最终足以描述并预测现实中观察到的系统与过程行为。

=== 2.2.1　数学模型的函数关系、范围与复杂性

在本章中，我们把模型视为数学抽象领域中现实的映像。这些映射以隐式给出的函数关系这一语言来描述或表示关于系统的知识：

#eqn("2.3", $ f(u, y, z, m) = 0 $)

它联系输入 $u$ 与输出数据 $z$、模型参数 $m$（如材料特性）以及内部变量 $y$（如状态）。因此，我们所说的模型不确定性是指这些现实的映像是不完美的，即输入、输出、参数与内部变量之间的支配物理关系 $f$ 未知或不完整，或者部分被约化为更复杂但昂贵表达式的物理上不一致的近似（第 1.3 节）。于是，在存在模型不确定性的情况下，式 (2.3) 并不反映现实。模型不确定性的一种常见表示引入模型差异函数 $delta f$，用以反映前文所述的数学建模中的知识缺乏或漠视、数值误差与人为因素。此时"真实"的函数关系被认为由下式隐式给出：

#eqn("2.4", $ f(u, y, z, m) + delta f (...) = 0. $)

许多情况下，对给定的 $u$ 与 $m$ 求解隐式方程 (2.3)，以显式求得模型输出 $z$。若模型函数 $f$ 可微且其关于内部变量 $y$ 的导数可逆，则隐函数定理给出一个约化模型 $eta$，它表示输入与所关注量 $z$ 之间的输入—输出关系。模型方程现在可以写成显式形式

#eqn("2.5", $ eta(u, m) = z, $)

加上模型差异函数的情况同理，参见式 (2.4)。在下文中，我们遵循这一主题的主要文献，只考虑计算机模型 $eta$，即描述输入—输出关系的约化模型。

显然，关于函数关系的不同假设（如公理化的或经验的、线性的或非线性的、时不变的或时变的）会显著改变模型的输出 [37]。此外，模型的范围与复杂性也可以变化。因此，任何基于不确定模型的计算机模拟都会导致对所关注量的错误预测，从而影响为证明模型的一致性与正确性所必需的验证与确认过程，参见第 1.3 节。

设计者可以从上述关于函数关系以及范围与复杂性的可能建模假设中进行选择。当数学模型建立之后，函数关系要经过验证与标定过程，以证明并更新数值模拟、计算机代码以及（在适用时）模型参数 [2]。最终，计算机模型针对真实系统的实验测试进行确认，例如模块化主动弹簧—阻尼系统，见第 3.6.1 节。就范围与复杂性而言，自由度数目可能很高且代价高昂，取决于模型的形式与离散化方式，例如解析模型、有限元模型或多体模型，它们也会影响验证、标定与确认过程的结果。此外，奥卡姆剃刀可以作为使模型尽可能简单的指导原则，见第 1.3 节，因为更复杂的模型往往更容易受到不确定性的影响。

模型的函数关系以及范围与复杂性被认为与模型参数和输入数据以何种方式出现——单一值、随机分布或区间——相互独立。这些属于数据不确定性，在第 2.1 节中讨论。

=== 2.2.2　检测、量化与驾驭模型不确定性的途径

基本上，有两种不同途径提供关于可检测、可量化、可驾驭的模型不确定性的信息：确定性分析，以及概率频率学派或概率贝叶斯推断视角。后者需要主观的先验数据分布信息，如第 2.1 节所讨论。确定性方法与基于贝叶斯推断的方法允许基于数据的训练，这是验证与确认过程的一个重要准则。然而，找到适当的修正项或先验信息，尤其是对于高度复杂的模型，仍然是一个挑战 [9]。而采用概率频率学派方法（见第 2.1 节）则不考虑随机性之外的先验信息。

按照本书的记号，确定性方法不驾驭数学模型中的随机不确定性；然而，它们可能适合量化和驾驭不精确性，例如当只知道或假定最小值与最大值等极端值时，或者当模型缺少部分内容以检测无知时，参见图 2.2。概率方法则能描述并驾驭全部三类不确定性。下面概述这两种途径。

= 确定性框架

一方面，确定性分析可用于例如故障诊断 [56] 中量化模型方程中的不确定性。为此，用一个被假定保持在有界不确定性集合 $U_eta$ 内的模型差异函数 $delta eta$ 来调整模型：

#eqn("2.6", $ eta(u, m) + delta eta(u) = z, quad delta eta in U_eta. $)

随后，标准残差分析使工程师能够区分部件失效与模型不确定性的效应。然而，该方法强烈依赖于模型差异函数 $delta eta$ 保持在有界不确定性集合 $U_eta$ 内的假设。

另一方面，确定性分析可用于模型验证与确认过程。文献 [9, 57] 提到，可以用多项式 $p$ 近似模型输出与观测到的所关注量之间的残差。此时，多项式 $p$ 充当差异函数的角色：

#eqn("2.7", $ eta(u, m) + p(u, m, theta) = z. $)

这必然导致一个增广参数集 $(m, theta)$，它由原有的物理公理化与经验参数 $m$ 以及非物理的多项式参数 $theta$ 组成；后者并不能加深对模型不确定性或其在预测现实方面缺陷的基于物理的理解 [9]。增广参数集需要标定，通常由优化方案完成。

= 概率框架

在概率框架内，基于贝叶斯推断的方法常被用来在给定实验数据下评价数学模型的预测质量 [9, 16, 52, 61]。文献 [34] 或 [37] 使用贝叶斯标定技术与合理性先验论证来进行模型选择。另一种重要途径为差异函数引入随机过程 $delta$ [22]：

#eqn("2.8", $ eta(u, m) + delta(u, m, phi) + epsilon = z, $)

其中 $epsilon$ 是随机噪声，通常由测量误差产生；$phi$ 是超参数，需要通过优化方案调节。基于这一设定，文献 [64] 提出了一种模型确认技术；文献 [3] 针对时变系统提出了一种方法。文献 [13] 利用高保真模型、低保真模型与实验数据的组合来构建多保真模型，并提出将其作为改进的预测器。文献 [17] 使用缩放高斯过程进行模型标定与预测，声称该方法弥合了最小二乘标定与高斯过程标定之间的鸿沟，从而改进了文献 [22] 提出的方法。此外，文献 [36] 的基于贝叶斯区间假设的方法与文献 [37] 的基于贝叶斯推断的方法，被用于根据公理化或经验假设得到的内部函数关系来比较不同模型；关于模块化主动弹簧—阻尼系统（见第 3.6.1 节）模型不确定性的评价，另见第 4.3.3 节。

为了应用贝叶斯方法，必须选择先验分布。这往往是主观的，且如何选择并不明确，可能导致不切实际的假设。此外，文献 [60] 指出，在计算机模型不完美的情况下，文献 [22] 的方法可能导致不充分的结果；因此，需要对计算机代码进行进一步验证。

从频率学派的视角看，量化模型不确定性的一种简单方法是使用确认度量，例如面积确认度量 [35] 或马氏距离 [68]。它们基于观测测量，给出模型输出与观测到的所关注量之间不一致程度的定量度量。为了选择最充分的模型，可以对度量施加任意阈值，或进行经典假设检验。代理模型常被用于量化技术系统中的不确定性；这些方法通常利用计算机模拟与小样本实验数据来估计概率分布的性质，如分位数 [25–27] 或密度 [14, 23, 24]。基于不完美计算机模型的方法在第 4.3.8 节详细描述；假定计算机模型符合现实的情形见第 5.2.6 节。文献 [12] 提出了另一种基于最优试验设计与假设检验的模型不确定性检测方法，另见第 4.3.1 节。文献 [65] 发展了另一种量化模型误差的方法，它通过回归估计（例如平滑样条或人工神经网络）在自助样本上估计模型差异函数。

然而，频率学派方法的应用往往需要较大的样本量，这可能成为问题，因为生成数据是昂贵且耗时的过程。

== 2.3　结构不确定性

#authors[彼得·F. 佩尔茨（Peter F. Pelz）、马克·E. 普费奇（Marc E. Pfetsch）]

除第 2.1 节与第 2.2 节介绍的数据不确定性与模型不确定性之外，结构不确定性构成本书所考虑的不确定性的第三个重要支柱。结构不确定性是指：在可能的解中只对一部分就不确定性进行了评价。在这个意义上，系统的模型是不完整的；但此时关注的是系统本身，而不是像模型不确定性那样关注系统各部件模型的无知。

让我们从经典产品设计的视角开始。给定所需的系统功能，设计者规划系统结构。系统由部件与模块装配而成，这些部件与模块进而构成系统；在生产中，这体现为把单个过程组合为过程链。当一个给定的系统功能可以由众多不同的功能结构产生，而每个功能结构又可由众多元素产生时，就会出现可能性的"组合爆炸"，一般而言人类已无法对其加以评价。这种对其他可能性的知识缺乏便称为结构不确定性。

对这种不确定性的考虑似乎是新的，但"结构不确定性"一词有时在"模型结构不确定性"的意义上使用，即模型的结构是不确定的。不同学科中的一些例子见 [4, 6, 58, 59]。在本书中，后一含义由"模型不确定性"一词涵盖，见第 2.2 节。

与数据不确定性和模型不确定性相比，结构不确定性的优点在于它的存在对产品安全没有直接的负面影响；但经济上更优的解可能会被错过。

结构不确定性可以通过（离散）数学优化方法来处理，这些方法能够考虑所有可能性，并针对预定义的目标函数选出最佳的系统方案。这些技术要求结合领域知识来建立物理模型并定义允许的元素，然后将其整合为数学优化模型，并用优化软件求解。通常，需要在模型的精确性与获得最优解的努力之间取得平衡；关于这种平衡的一般讨论见第 1.3 节。为了达到实际可行的求解时间，往往需要发展针对性的求解方法。因此，结构不确定性的量化方法高度依赖于具体语境。

本书包含说明这一途径的例子，例如参见第 1.5 节与第 6.3.5 节；更多例子可在文献中找到，例如 [31, 45, 53, 63]。这些例子展示了数学规划在处理结构不确定性不同表现形式方面的灵活性。然而，目前仍需要专家知识来推导并高效求解适当的现实模型。

结构不确定性还有另外两个方面需要简要提及。

#nlist((
  [在使用模型组合系统时，模型预定了可供选择的可能部件，即模型只能在其模型视界内进行优化，见第 1.3 节。同样，由于模型的选择，可能有趣的解会被错过。人们需要意识到这一限制，正如模型总是现实的近似一样。],
  [第一个方面源于系统是由更小的元素构建而成。然而，不确定性的定量评价通常只在单个元素层面进行，因为对整个系统进行分析过于复杂，或进行测量过于昂贵。本书讨论了几种处理这种不确定性的方法。例如，处理相应不确定性的一种常见途径是灵活性，见第 6.2 节；另一种方法是使系统稳健，或在数学模型中就考虑不确定参数的影响并进行稳健优化，见第 6.1 节。],
))

= 参考文献

#refs((
  [1], [Alefeld G, Mayer G (2000) Interval analysis: Theory and applications. J Comput Appl Math 121(1–2):421–464],
  [2], [American Society of Mechanical Engineers (ASME) Standards Committee on Verification and Validation in Computational Solid Mechanics (PTC 60/V&V 10) (2007) Guide for verification and validation in computational solid mechanics. ASME publications],
  [3], [Bayarri MJ, Berger JO, Cafeo J, Garcia-Donato G, Liu F, Palomo J, Parthasarathy RJ, Paulo R, Sacks J, Walsh D: Computer model validation with functional output. Annals of Statistics 35(5), 1874–1906 (2007). https://doi.org/10.1214/009053607000000163],
  [4], [Bojke L, Claxton K, Sculpher M, Palmer S (2009) Characterizing structural uncertainty in decision analytic models: A review and application of methods. Value in Health 12(5):739–749. https://doi.org/10.1111/j.1524-4733.2008.00502.x],
  [5], [Braaten E, Weller G: An improved low-discrepancy sequence for multidimensional quasi-Monte Carlo integration. Journal of Computational Physics 33(2), 249–258 (1979)],
  [6], [Briggs AH, Weinstein MC, Fenwick EA, Karnon J, Sculpher MJ, Paltiel AD (2012) Model parameter estimation and uncertainty: A report of the ISPOR-SMDM Modeling Good Research Practices Task Force-6. Value in Health 15(6):835–842. https://doi.org/10.1016/j.jval.2012.04.014],
  [7], [Der Kiureghian A, Ditlevsen O: Aleatory or epistemic? Does it matter? Structural Safety 31(2), 105–112 (2009)],
  [8], [Engelhardt RA, Koenen JF, Enss GC, Sichau A, Platz R, Kloberdanz H, Birkhofer H (2010) A model to categorise uncertainty in load-carrying systems. In: 1st MMEP international conference on modelling and management engineering processes, pp 53–64],
  [9], [Farajpour I, Atamturktur S: Error and uncertainty analysis of inexact and imprecise computer models. Journal of Computing in Civil Engineering 27(4), 407–418 (2012)],
  [10], [Felber T, Kohler M, Krzyżak A (2015) Adaptive density estimation from data with small measurement errors. IEEE Trans. Inform. Theory 61(6):3446–3456. https://doi.org/10.1109/TIT.2015.2421297],
  [11], [Gally T, Gehb CM, Kolvenbach P, Kuttich A, Pfetsch ME, Ulbrich S (2015) Robust truss topology design with beam elements via mixed integer nonlinear semidefinite programming. In: Pelz PF, Groche P (eds) Uncertainty in mechanical engineering II, vol 807. Applied mechanics and materials. Trans Tech Publications, pp 229–238],
  [12], [Gally T, Groche P, Hoppe F, Kuttich A, Matei A, Pfetsch ME, Rakowitsch M, Ulbrich S (2021) Identification of model uncertainty via optimal design of experiments applied to a mechanical press. Optim Eng, to appear],
  [13], [Goh J, Bingham D, Holloway JP, Grosskopf MJ, Kuranz CC, Rutter E (2013) Prediction and computer model calibration using outputs from multifidelity simulators. Technometrics 55(4):501–512. https://doi.org/10.1080/00401706.2013.838910],
  [14], [Götz B, Kersting S, Kohler M (2020) Estimation of an improved surrogate model in uncertainty quantification by neural networks. Ann Inst Stat Math. To appear],
  [15], [Graham C, Talay D (2013) Stochastic Simulation and Monte Carlo Methods: Mathematical Foundations of Stochastic Simulation, vol 68. Springer],
  [16], [Green PL: Bayesian system identification of a nonlinear dynamical system using a novel variant of simulated annealing. Mechanical Systems and Signal Processing 52, 133–146 (2015)],
  [17], [Gu M, Wang L (2018) Scaled Gaussian stochastic process for computer model calibration and prediction. SIAM/ASA Journal on Uncertainty Quantification 6(4):1555–1583. https://doi.org/10.1137/17M1159890],
  [18], [Hanselka H, Platz R (2010) Ansätze und Maßnahmen zur Beherrschung von Unsicherheit in lasttragenden Systemen des Maschinenbaus. Konstruktion (11/12):55–62],
  [19], [Hanss M (2005) Applied Fuzzy Arithmetic: An Introduction With Engineering Applications. Springer],
  [20], [Imholz M, Vandepitte D, Moens D (2015) Analysis of the effect of uncertainty clamping stiffness on the dynamical behaviour of structures using interval field methods. In: Pelz PF, Groche P (eds) Uncertainty in mechanical engineering II, vol 807. Applied mechanics and materials. Trans Tech Publications, pp 195–204],
  [21], [Kalbfleisch JG (1979) Probability and Statistical Inference. II. Springer, New York],
  [22], [Kennedy MC, O'Hagan A (2001) Bayesian calibration of computer models. Journal of the Royal Statistical Society: Series B (Statistical Methodology) 63(3):425–464. https://doi.org/10.1111/1467-9868.00294],
  [23], [Kersting S, Kohler M (2019) Uncertainty quantification based on (imperfect) simulation models with estimated input distributions. Submitted for publication],
  [24], [Kohler M, Krzyżak A (2017) Improving a surrogate model in uncertainty quantification by real data. Submitted for publication],
  [25], [Kohler M, Krzyzak A (2018) Estimating quantiles in imperfect simulation models using conditional density estimation. Ann Inst Stat Math. https://doi.org/10.1007/s10463-018-0683-8],
  [26], [Kohler M, Krzyżak A (2019) Estimation of extreme quantiles in a simulation model. Journal of Nonparametric Statistics 31(2):393–419. https://doi.org/10.1080/10485252.2019.1567727],
  [27], [Kohler M, Tent R (2019) Nonparametric quantile estimation using surrogate models and importance sampling. Metrika 83:141–169. https://doi.org/10.1007/s00184-019-00736-3],
  [28], [Kolvenbach P, Lass O, Ulbrich S (2018) An approach for robust PDE-constrained optimization with application to shape optimization of electrical engines and of dynamic elastic structures under uncertainty. Optim Eng 697–731. https://doi.org/10.1007/s11081-018-9388-3],
  [29], [Kuttich A, Ulbrich S (2017) Feedback controller design and topology optimization for truss structures under uncertain dynamic loads. In: von Scheven M, Keip MA, Karajan N (eds) 7th GACM colloquium on computational mechanics for young scientists from academia and industry],
  [30], [Lass O, Ulbrich S (2017) Model order reduction techniques with a posteriori error control for nonlinear robust optimization governed by partial differential equations. SIAM J Sci Comput 39(5):S112–S139. https://doi.org/10.1137/16M108269X],
  [31], [Leise P, Altherr LC (2018) Optimizing the design and control of decentralized water supply systems – a case-study of a hotel building. In: International conference on engineering optimization. Springer, pp 1241–1252],
  [32], [Lemaire M (2014) Mechanics and uncertainty. Wiley Online Library],
  [33], [Li S, Platz R (2017) Observations by evaluating the uncertainty of stress distribution in truss structures based on probabilistic and possibilistic methods. Journal of Verification, Validation and Uncertainty Quantification 2(3):031006. https://doi.org/10.1115/1.4038486],
  [34], [Lima E, Oden JT, Wohlmuth B, Shahmoradi A, Hormuth II DA, Yankeelov TE, Scarabosio L, Horger T: Selection and validation of predictive models of radiation effects on tumor growth based on noninvasive imaging data. Computer Methods in Applied Mechanics and Engineering 327, 277–305 (2017)],
  [35], [Liu Y, Chen W, Arendt P, Huang HZ: Toward a better understanding of model validation metrics. Journal of Mechanical Design 133(7), 071005 (2011)],
  [36], [Mallapur S, Platz R (2018) Quantification of uncertainty in the mathematical modelling of a multivariable suspension strut using Bayesian interval hypothesis-based approach. In: Pelz PF, Groche P (eds) Uncertainty in mechanical engineering III, vol 885. Applied mechanics and materials. Trans Tech Publications, pp 3–17],
  [37], [Mallapur, S., Platz, R.: Uncertainty quantification in the mathematical modelling of a suspension strut using Bayesian inference. Mechanical Systems and Signal Processing 118, 158–170 (2019)],
  [38], [Melzer C, Platz R, Melz T (2015) Comparison of methodical approaches to describe and evaluate uncertainty in the load-bearing capacity of a truss structure. In: Fourth international conference on soft computing technology in civil, structural and environmental engineering. Paper 26],
  [39], [Melzer CM, Krech M, Kristl L, Freund T, Kuttich A, Zocholl M, Groche P, Kohler M, Platz R (2015) Methodical approaches to describe and evaluate uncertainty in the transmission behavior of a sensory rod. In: Pelz PF, Groche P (eds) Uncertainty in mechanical engineering II, vol 807. Applied mechanics and materials. Trans Tech Publications, pp 205–217. https://doi.org/10.4028/www.scientific.net/AMM.807.205],
  [40], [Moore, R., Lodwick, W.: Interval analysis and fuzzy set theory. Fuzzy Sets and Systems 135(1), 5–9 (2003)],
  [41], [Müller-Gronbach T, Novak E, Ritter K (2012) Monte Carlo-Algorithmen. Springer],
  [42], [Pahl G, Beitz W, Feldhusen J, Grote KH (2007) Engineering design: a systematic approach, 3rd edn. Springer, London. https://doi.org/10.1007/978-1-84628-319-2],
  [43], [Parzen E (1962) On estimation of a probability density function and mode. Ann Math Stat 33:1065–1076. https://doi.org/10.1214/aoms/1177704472],
  [44], [Platz R, Ondoua S, Habermehl K, Bedarff T, Hauer T, Schmitt S, Hanselka H (2010) Approach to validate the influences of uncertainties in manufacturing on using load-carrying structures. In: Proceedings of USD2010 international conference on uncertainty in structural dynamics, pp 20–22],
  [45], [Pöttgen P, Ederer T, Altherr L, Lorenz U, Pelz PF (2016) Examination and optimization of a heating circuit for energy-efficient buildings. Energ Technol 4(1):136–144],
  [46], [Repin SI, Sauter SA (2020) Accuracy of mathematical models. EMS tracts in mathematics, vol 33. European Mathematical Society Publishing House. https://doi.org/10.4171/206],
  [47], [Reuleaux F (1899) Der Konstrukteur: Ein Handbuch zum Gebrauch beim Maschinen-Entwerfen. Vieweg],
  [48], [Reuter U, Möller B (2007) Uncertainty Forecasting in Engineering. Springer],
  [49], [Rosenblatt M (1956) Remarks on some nonparametric estimates of a density function. Ann Math Stat 27:832–837. https://doi.org/10.1214/aoms/1177728190],
  [50], [Roy CJ, Oberkampf WL (2011) A comprehensive framework for verification, validation, and uncertainty quantification in scientific computing. Comput. Methods Appl. Mech. Engrg. 200(25–28):2131–2144. https://doi.org/10.1016/j.cma.2011.03.016],
  [51], [Saltelli A, Ratto M, Andres T, Campolongo F, Cariboni J, Gatelli D, Saisana M, Tarantola S (2008) Global Sensitivity Analysis: The Primer. John Wiley & Sons],
  [52], [Sankararaman S, Mahadevan S (2011) Model validation under epistemic uncertainty. Reliability Engineering & System Safety 96(9):1232–1241],
  [53], [Schänzle C, Altherr LC, Ederer T, Lorenz U, Pelz PF (2015) As good as it can be – ventilation system design by a combined scaling and discrete optimization method. In: Proceedings of the FAN],
  [54], [Schueller G, Pradlwarter H: Uncertainty analysis of complex structural systems. International Journal for Numerical Methods in Engineering 80(6–7), 881–913 (2009)],
  [55], [Sichau A, Ulbrich S (2012) A second order approximation technique for robust shape optimization. In: Hanselka H, Groche P, Platz R (eds) Uncertainty in mechanical engineering, vol 104. Applied mechanics and materials. Trans Tech Publications, pp 13–22. https://doi.org/10.4028/www.scientific.net/AMM.104.13],
  [56], [Simani S, Fantuzzi C, Patton RJ (2003) Model-based fault diagnosis techniques. In: Model-based fault diagnosis in dynamic systems using identification techniques. Springer, pp 19–60],
  [57], [Smith RC (2014) Uncertainty Quantification; Theory, Implementation, and Applications, Computational Science & Engineering, vol 12. SIAM, Philadelphia, PA],
  [58], [Strong M, Oakley JE (2014) When is a model good enough? Deriving the expected value of model improvement via specifying internal model discrepancies. SIAM/ASA Journal on Uncertainty Quantification 2(1):106–125. https://doi.org/10.1137/120889563],
  [59], [Thore P, Shtuka A, Lecour M, Ait-Ettajer T, Cognot R (2002) Structural uncertainties: Determination, management, and applications. Geophysics 67(3):840–852. https://doi.org/10.1190/1.1484528],
  [60], [Tuo R, Wu CFJ (2015) Efficient calibration for imperfect computer models. Ann Stat 43(6):2331–2352. https://doi.org/10.1214/15-AOS1314],
  [61], [Tuomi M, Pinfield D, Jones HRA (2011) Application of Bayesian model inadequacy criterion for multiple datasets to radial velocity models of exoplanet systems. Astronomy & Astrophysics 532:A116],
  [62], [Vandepitte D, Moens D (2011) Quantification of uncertain and variable model parameters in non-deterministic analysis. In: IUTAM symposium on the vibration analysis of structures with uncertainties. Springer, pp 15–28],
  [63], [Vergé A, Pöttgen P, Altherr LC, Ederer T, Pelz PF (2016) Lebensdauer als Optimierungsziel – Algorithmische Struktursynthese am Beispiel eines hydrostatischen Getriebes. O+P – Ölhydraulik und Pneumatik 60(1–2)],
  [64], [Wang S, Chen W, Tsui KL (2009) Bayesian validation of computer models. Technometrics 51(4):439–451. https://doi.org/10.1198/TECH.2009.07011],
  [65], [Wong RKW, Storlie CB, Lee TCM (2017) A frequentist approach to computer model calibration. J R Stat Soc Ser B Stat Methodol 79(2):635–648. https://doi.org/10.1111/rssb.12182],
  [66], [Zadeh LA (1965) Fuzzy sets. Inf Control 8(3):338–353],
  [67], [Zang TA, Hemsch MJ, Hilburger MW, Kenny SP, Luckring JM, Maghami P, Padula SL, Stroud WJ (2002) Needs and opportunities for uncertainty-based multidisciplinary design methods for aerospace vehicles. Technical report, TM-2002-211462, NASA],
  [68], [Zhao L, Lu Z, Yun W, Wang W (2017) Validation metric based on Mahalanobis distance for models with multiple correlated responses. Reliability Engineering & System Safety 159:80–89],
))
