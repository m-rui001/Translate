#import "../template.typ": *


= 第 12 章　网络荟萃分析 <netwma>

#fig-block((image("../figures/ch12_ch12-0002_network.jpg", width: 100%),), none)

当我们对临床试验或其他类型的干预研究进行荟萃分析时，我们通常会估计#strong[一种]特定治疗的真实效果大小。我们纳入了将相同类型的干预措施与类似对照组（例如安慰剂）进行比较的研究。在其他条件相同的情况下，这可以评估#strong[特定]类型的治疗是否有效。

然而，在许多研究领域，不仅有一种“最终”的治疗方法，还有多种治疗方法。例如，偏头痛可以用多种药物治疗，也存在非药物治疗选择。尤其是在“成熟”的研究领域，证明某种治疗方法是有益的往往不太相关。相反，我们想找出哪种治疗方法对于某些特定适应症#strong[最]有效。

这会导致新的问题。为了评估传统荟萃分析中几种治疗方法的比较有效性，需要对两种治疗方法进行充分的头对头比较。可惜，情况往往并非如此。在许多研究领域，通常发现只有很少（如果有的话）试验直接比较两种治疗方法的效果，而不是“较弱”的对照组。这通常意味着传统的荟萃分析不能用于建立关于几种治疗方法的#strong[相对]有效性的确凿证据。

然而，虽然两种或多种治疗方法之间可能不存在直接比较，但通常可以获得#strong[间接]证据。不同的治疗方法可能在#strong[单独的]试验中进行了评估，但所有这些试验可能都使用了#strong[相同的]对照组。例如，两种药物可能从未被直接比较，但两种药物与药丸安慰剂相比的效果已被广泛研究。

#strong[网络荟萃分析]可用于合并此类间接比较，从而使我们能够同时比较几种干预措施的效果@dias2013evidence#h(0pt)。网络荟萃分析也称为#strong[混合治疗比较荟萃分析]@van2012automating#h(0pt)。这是因为它将多种直接和间接治疗比较集成到一个模型中，可以将其形式化为比较的“网络”。

网络元分析是一个“热门”研究课题。在过去的十年中，它越来越多地被生物医学领域和其他学科的应用研究人员所采用。然而，这种方法也带来了额外的挑战和陷阱，特别是在异构性和所谓的#strong[网络不一致]@salanti2014evaluating#h(0pt)方面。

因此，首先讨论网络元分析模型的核心组成部分和假设非常重要。网络元分析的基础有时可能有点抽象。因此，我们将分步骤介绍基本细节，以便更好地理解该方法。


== 12.1　什么是网络元分析？ <what-is-net-ma>


=== 12.1.1　直接和间接证据 <direct-indirect-evidence>

首先，我们必须了解治疗“网络”的含义。想象一下，我们从一些随机对照试验$i$中提取了数据，该试验将治疗 A 的效果与另一种情况 B（例如等待名单对照组）的效果进行了比较。我们可以用图形方式说明这种比较：

#fig-block((image("../figures/ch12_ch12-0013_0_graph1_col_sep.png", width: 75%),), [图 12.1　网络元分析：两两比较证据网络图])

这种治疗比较的视觉表示称为#strong[图]。图是用于建模不同对象如何相互关联的结构，并且有一个完整的数学子领域，#strong[图论]，专门讨论这个主题。

我们的图有两个核心组件。第一个是两个圆圈（所谓的#strong[节点]），代表试验$i$中的两个条件A和B。第二个组件是连接这两个节点的线。这条线称为#strong[边]。边代表 A 和 B 之间的关系。在我们的例子中，这条线的解释非常简单。我们可以用比较 A 和 B 时观察到的效应大小 $hat(θ)_(i",A,B")$ 来描述 A 和 B 之间的关系。该效应大小可以表示为 SMD 或优势比，具体取决于结果测量。

现在，假设我们还从另一项研究$j$中获得了数据。该试验也使用了对照条件 B。但是本研究没有使用 A，而是使用了另一种治疗 C。在研究 $j$ 中，治疗 C 也与 B 进行了比较。我们可以将此信息添加到我们的图表中：

#fig-block((image("../figures/ch12_ch12-0017_0_graph2_col_sep.png", width: 75%),), [图 12.2　网络元分析：直接比较证据结构图])

这创建了我们的第一个小型网络。可以清楚地看到，该图现在包含两个效应大小估计：$hat(θ)_(i",A,B")$，A 与 B 之间的比较，以及 $hat(θ)_(j",C,B")$，C 与 B 之间的比较。由于这两种效应大小都是在“真实”试验中直接观察到的，因此我们将此类信息称为“直接证据”。因此，我们用 $hat(θ)^("direct")_("B,A")$ 和 $hat(θ)^("direct")_("B,C")$ 表示这些效应大小。条件 B 在这种表示法中排在第一位，因为我们确定它是我们的#strong[参考]组。我们选择B作为参考条件，因为两项试验都使用它作为对照组。

在新图中，所有节点（条件）要么#strong[直接]，要么#strong[间接]连接。 B 条件（我们的对照组）直接连接到所有其他节点。图中，从 B 到另外两个节点 A 和 C：B $→$ A、B $→$ C，只需要一个“步骤”。相反，A 和 C 只有一个直接连接，并且它们都连接到 B：A $→$ B 和 C $→$ B。

但是，A 和 C 之间存在间接连接。这种连接之所以存在，是因为 B 作为两个条件之间的联系或#strong[桥梁]：A$→$B$→$C。因此，A和C之间的关系有#strong[间接证据]，可以从网络结构中得出：

#fig-block((image("../figures/ch12_ch12-0021_0_graph3_col_sep.png", width: 75%),), [图 12.3　网络元分析：治疗措施比较关系图])

使用来自直接观察到的边缘的信息，我们可以计算A和C之间#strong[间接]观察到的比较的效果。我们将这种不可观察的间接效应大小表示为$hat(θ)^("indirect")_("A,C")$。效果估计可以使用以下公式 @dias2018network[第 1 章]#h(0pt):

$ hat(θ)_("A,C")^("indirect") = hat(θ)_("B,A")^("direct") - hat(θ)_("B,C")^("direct") $ <eq-networkes>

得出。此步骤是网络荟萃分析的重要组成部分。上面的等式让我们可以估计比较的效果大小，即使它从未在试验中直接评估过。

网络荟萃分析涉及将直接和间接证据结合在一个模型中。根据这些信息，我们可以估计每种治疗的（相对）效果。通过添加间接证据，我们还提高了效应大小估计的精度，即使有直接证据支持该特定比较。总的来说，网络荟萃分析有几个好处：

- 它使我们能够在一次分析中汇集一组相关研究中的所有可用信息。想想我们通常如何处理传统的荟萃分析，以及将不同治疗方法与安慰剂进行比较的试验。我们必须在单独的荟萃分析中汇总每个比较（例如治疗 A 与安慰剂相比、治疗 B 与安慰剂比较、治疗 A 与治疗 B 比较等）。
- 网络荟萃分析可以将间接证据纳入网络中，这在传统荟萃分析中是不可能的。在成对荟萃分析中，我们只能从试验中实际包含的比较中汇集直接证据。
- 如果满足所有假设，并且结果足够确凿，网络荟萃分析使我们能够推断哪种类型的治疗可能更适合所研究的目标人群。

所有这些听起来都很有趣，但我们必须考虑一些重要的限制。首先，看看间接效应大小估计的方差是如何计算的：

$ "Var" (hat(θ)_("A,C")^("indirect") ) = "Var" (hat(θ)_("B,A")^("direct") ) + "Var" (hat(θ)_("B,C")^("direct") ) $ <eq-nw2>

为了计算间接比较的方差，我们#strong[将直接比较的方差相加]。这意味着，与基于直接证据@dias2018network[第 1 章]#h(0pt)的效应大小相比，从间接证据估计的效应大小总是具有更大的方差，因此精度较低。这完全符合逻辑。与必须通过数学推断的结果相比，我们对根据观察数据估计的效应大小有更高的信心。

还有一个问题。之前的式 (133)，它允许我们通过直接比较来估计间接证据，只有在满足一个关键的先决条件时才成立：#strong[传递性]的假设。从统计的角度来看，这个假设转化为网络#strong[一致性]@efthimiou2016getreal#h(0pt)。下面，我们解释这两个术语的含义以及它们的重要性。


=== 12.1.2　传递性和一致性 <transitivity-consistency>

网络荟萃分析无疑是标准荟萃分析方法的有价值的扩展。然而，它们的有效性并非没有争议。正如您可能已经猜到的那样，对网络元分析的大多数批评都围绕着间接证据@edwards2009indirect#h(0pt)；@ioannidis2006indirect#h(0pt)的使用。这尤其涉及实际上可用于比较的直接证据的情况。

关键问题是，虽然（随机）试验的参与者#strong[偶然]被分配到一种治疗条件（例如 A 和 B），但试验条件本身并不是在我们的网络中随机选择的。这当然是合乎逻辑的。将参与者随机分配到试验的几种条件之一通常没有问题。然而，很难想象研究人员在开展研究之前通过掷骰子等方式确定试验中使用的治疗条件。在网络荟萃分析中，所选试验条件的组成几乎不会遵循随机模式。

对于网络元分析模型\_本身\_@dias2018network[第 1 章]#h(0pt)来说，这并不构成问题。只有当试验中特定比较的选择或不选择取决于该比较的真实效果@dias2013evidence#h(0pt)时，我们的网络荟萃分析模型才会出现偏差。这个说法相当抽象，所以让我们详细说明一下。

我们刚才提到的要求源自网络元分析的#strong[传递性]假设。关于这是否是网络荟萃分析特有的假设，或者仅仅是传统成对荟萃分析中假设的延伸，文献中存在分歧。分歧也可能部分是由于文献@dias2018network#h(0pt)；@efthimiou2016getreal#h(0pt)；@song2009methodological#h(0pt)；@lu2009modeling#h(0pt)中术语的使用不一致造成的。

及物性假设的核心原则是，我们可以结合直接证据（例如，来自比较 A $−$ B 和 C $−$ B）来创建有关相关比较的间接证据（例如 A $−$ C），就像我们在使用 式 (133) @efthimiou2016getreal#h(0pt) 之前所做的那样。

传递性假设涉及#strong[可交换性]的概念。我们已经在第 4.1.2 节中描述了这个先决条件，其中我们讨论了随机效应模型。可交换性假设表明，某些比较 $i$ 的每个真实效果大小 $θ_i$ 是从真实效果大小的“总体”分布中随机、#strong[独立]抽取的结果。

为了将此假设转化为我们的场景，请将网络元分析视为一组 $K$ 试验。现在，我们假设模型中的每个试验都包含网络中#strong[所有可能]的治疗比较，用 $M$ 表示（例如 A $−$ B、A $−$ C、B $−$ C 等）。然而，一些治疗比较已被#strong[“删除”]，因此在一些试验中#strong[“缺失”]。其原因是，在实践中，研究无法评估所有可能的治疗方案@dias2013evidence#h(0pt)。

关键假设是比较的效果，例如A $-$ B，在试验之间#strong[可交换]——无论试验是否实际评估了这种比较，或者它是否“缺失”。在网络荟萃分析中，当某种比较$i$的效果$hat(θ)_i$基于从真实效果的总体分布中随机、独立抽取时，就实现了可交换性，无论该效果大小是通过直接还是间接证据得出的。

当协变量或其他效应调节因子（例如研究人群的年龄组或治疗强度）在评估试验中分布不均匀时，例如条件 A 与 B、C 与 B @song2009methodological#h(0pt)，则可能违反传递性假设。传递性本身无法进行统计检验，但可以通过仅纳入人群、方法和目标条件尽可能相似的研究来降低违反此假设的风险@salanti2014evaluating#h(0pt)。

传递性的统计表现称为#strong[一致性]，缺乏传递性称为#strong[不一致性] @efthimiou2016getreal#h(0pt)；@cipriani2013conceptual#h(0pt)。一致性是指基于直接证据的比较（例如A$-$B）与基于间接证据@schwarzer2015meta[第 8 章]#h(0pt)的比较的相对效果没有差异：

$ θ_("A,B")^("indirect") = θ_("A,B")^("direct") $ <eq-nw3>

#v(4.0mm)

已经提出了几种方法来诊断网络荟萃分析模型中的不一致性，包括#strong[净热图]@krahn2013graphical#h(0pt)和#strong[节点分裂]方法@dias2010checking#h(0pt)。我们将在以下部分中更详细地描述这些方法。


=== 12.1.3　网络元分析模型 <netw-which-model>

我们对网络元分析模型的基本理论和假设的描述到此结束。之前，我们使用了一个具有三个节点和边的简单网络作为说明。然而，实际上，网络荟萃分析中包含的治疗数量通常要高得多。这很快就会导致网络变得更加复杂，例如如下所示的网络：

#v(4.0mm)

#fig-block((image("../figures/ch12_ch12-0050_0_graph4_col_sep.png", width: 75%),), [图 12.4　网络元分析：完整证据网络图])

然而，随着我们网络中处理数量$S$的增加，（直接和间接）成对比较$C$的数量我们必须估计猛增：

#v(4.0mm)

#fig-block((image("../figures/ch12_ch12-0053_0_unnamed-chunk-351-1.png", width: 45%),), [图 12.5　统计图形])

#v(4.0mm)

因此，我们需要一种计算模型，使我们能够以有效且内部一致的方式汇集所有可用的网络数据。已经开发了几种用于网络元分析@efthimiou2016getreal#h(0pt)的统计方法。在接下来的章节中，我们将讨论#strong[频率论]以及#strong[贝叶斯分层模型]，以及如何在 #emph[R] 中实现它们。

#callout("boxinfo", [#strong[我应该使用哪种建模方法？]])[
#v(2.0mm)

虽然网络荟萃分析模型的统计方法可能有所不同，但好处是，当样本量足够时，所有模型都应该产生相同的结果 @shim2019network#h(0pt)。一般来说，没有一种网络荟萃分析方法比另一种方法更有效或更不有效。因此，您可以安全地选择一种或另一种方法，具体取决于您认为哪种方法更直观，或者基于实现它的 #emph[R] 包@efthimiou2016getreal#h(0pt)的功能。

#v(2.0mm)

在大多数学科中，基于频率推理的方法（仍然）比贝叶斯方法更为常见。这意味着有些人可能更容易理解频率论模型产生的结果类型。缺点是 #emph[R] 中频率网络元分析的实现（我们将在接下来介绍）尚不支持元回归，而这可以使用贝叶斯模型实现。

#v(2.0mm)

在实践中，一个有用的策略是选择一种方法进行主要分析，然后在敏感性分析中采用另一种方法。如果两种方法得出相同的结论，这就会增加我们对研究结果可信的信心。
]


== 12.2　Frequentist 网络元分析 <frequentist-ma>

下面，我们将描述如何使用 #strong[{netmeta}] 包@nemeta#h(0pt) 执行网络元分析。该软件包允许在#strong[频率论]框架内估计网络元分析模型。 #strong[{netmeta}] 使用的方法源自图论技术，该技术最初是为电力网络@rucker2012network#h(0pt)开发的。

#callout("boxinfo", [#strong[概率论的频率解释]])[
#v(2.0mm)

频率论是解释某些事件$E$ 的概率的常见理论方法。频率主义方法根据如果我们重复某个过程（例如，实验）#strong[很多很多次] @aronow2019foundations[第 1.1.1 章]#h(0pt)，预期发生$E$的频率来定义$E$的概率。

频率论思想是定量研究人员日常使用的许多统计程序的核心，例如显着性检验、置信区间计算或 $p$ 值。
]


=== 12.2.1　图论模型

现在让我们描述如何制定在 #strong[{netmeta}] 包中实现的网络元分析模型。想象一下，我们已经从多项试验中收集了效应量数据。然后，我们遍历所有$K$试验并计算研究中包含的治疗比较的总数。成对比较的次数用 $M$ 表示。

然后，我们计算每个比较 $m$ 的效应大小 $hat(θ)_m$，并将所有效应大小收集到向量 $bold(hat(θ)) = (hat(θ)_1, hat(θ)_2, …, hat(θ)_M)$ 中。为了运行网络荟萃分析，我们现在需要一个模型来描述如何生成观察到的效应大小向量$bold(hat(θ))$。在#strong[{netmeta}]中，使用以下模型@schwarzer2015meta[第 8 章]#h(0pt)：

$ bold(hat(θ)) =bold(X) bold(θ)_("treat") + bold(ε) $ <eq-nw4>

我们假设观察到的效应大小向量 $bold(hat(θ))$ 是由方程右侧（我们的模型）生成的。第一部分，$bold(X)$是$m × n$ #strong[设计矩阵]，其中列代表不同处理$n$，行代表处理比较$m$。在矩阵中，治疗比较由同一行中的 1 和 -1 定义，其中列位置与正在比较的治疗相对应。

公式中最重要的部分是向量$bold(θ)_("treat")$。该向量包含我们网络中$n$独特治疗的#strong[真实]效果。这个向量是我们的网络荟萃分析模型需要估计的，因为它使我们能够确定网络中的哪些治疗方法是最有效的。

参数$bold(ε)$是一个向量，包含所有比较的采样误差$ε_m$。假设每次比较的抽样误差是从均值为零、方差$σ^2_m$：

$ ε_m ∼ cal(N)(0,σ_m^2) $ <eq-nw4>

的高斯正态分布中随机抽取的。为了说明模型公式[参见\@schwarzer2015meta，第189页]，假设我们的网络荟萃分析由$K=$ 5项研究组成。每项研究都包含独特的治疗比较（即$K=M$）。这些比较是 A $-$ B、A $-$ C、A $-$ D、B $-$ C 和 B $-$ D。这会产生（观察到的）比较向量 $bold(hat(θ)) = (hat(θ)_(1",A,B"), hat(θ)_(2",A,C"), hat(θ)_(4",A,D"), hat(θ)_(4",B,C"), hat(θ)_(5",B,D"))^⊤$。我们的目标是估计我们的网络$bold(θ)_("treat") = (θ_("A"), θ_("B"), θ_("C"), θ_("D"))^⊤$中包含的所有四个条件的真实效应大小。如果我们将这些参数代入模型公式中，我们会得到以下方程：

$ bold(hat(θ)) &= bold(X) bold(θ)_("treat") + bold(ε) \ mat(delim: "[", hat(θ)_(1",A,B"); hat(θ)_(2",A,C"); hat(θ)_(3",A,D"); hat(θ)_(4",B,C"); hat(θ)_(5",B,D"))
 &=
 mat(delim: "[", 1, -1, 0, 0; 1, 0, -1, 0; 1, 0, 0, -1; 0, 1, -1, 0; 0, 1, 0, -1)
 mat(delim: "[", θ_("A"); θ_("B"); θ_("C"); θ_("D"))
 +
 mat(delim: "[", ε_(1); ε_(2); ε_(3); ε_(4); ε_(5)) $ <eq-nw5>

值得注意的是，在当前形式下，从数学角度来看，该模型公式是有问题的。目前，该模型#strong[过度参数化]。我们的模型中有太多参数$bold(θ)_("treat")$，无法根据现有信息进行估计。

这与设计矩阵$bold(X)$ 没有#strong[满秩]有关。在我们的例子中，当矩阵的列不都是#strong[独立]时，它就没有满秩；或者，换句话来说，当#strong[独立]列数小于#strong[总]列数时，$n$#footnote[如果我们的矩阵的行数少于列数（$m < n$），则如果独立#strong[行数]小于总行数$m$，则该矩阵将不是满秩。]。因为我们正在处理治疗的#strong[网络]，所以很明显，治疗组合不会完全相互独立。例如，处理 D 的列（第四列）可以描述为前三列的#strong[线性组合]#footnote[当我们将前三列（代表处理 A、B 和 C）乘以 -1 并添加结果时，我们得到第四列中的值：$(-bold(x)_1) + (-bold(x)_2) + (-bold(x)_3) = bold(x)_4$.]。

总体而言，最多会有 $n-1$ 独立治疗比较，但我们的模型始终必须估计 $n$ 治疗在 $bold(θ)_("treat")$ 中的真实效果。因此，该矩阵没有满秩。 $bold(X)$ 没有满秩意味着它不是#strong[可逆的]；因此，无法使用（加权）最小二乘法直接估计$bold(θ)_("treat")$。

这就是 #strong[{netmeta}] 中实现的 #strong[图论] 方法提供的解决方案。我们将为您省去这种方法背后繁琐的数学细节，特别是因为 #strong[{netmeta}] 包无论如何都会为我们完成繁重的工作。我们只提一下，这种方法涉及构建所谓的 #strong[Moore-Penrose 伪逆矩阵]，然后允许使用加权最小二乘法计算我们的网络模型的拟合值。

该程序还负责#strong[多臂]研究，这些研究有助于进行不止一项配对比较（即比较两种以上条件的研究）。多臂比较是#strong[相关的]，因为至少一个条件被比较多次（第 3.5.2 节）。这意味着多臂研究比较的精度被人为地提高——除非我们的模型考虑到了这一点。

该模型还允许我们纳入研究间异质性的估计。与“传统”随机效应模型 (第 4.1.2 节) 一样，这是通过将估计的异质性方差 $hat(τ)^2$ 添加到比较方差 $m$: $s^2_m + hat(τ)^2$ 来实现的。在 #strong[{netmeta}] 包中，使用 DerSimonian-Laird 估计器 @jackson2013matrix[see also Estimators of the Between-Study Heterogeneity]#h(0pt) 的改编版本来估计 $τ^2$ 值。

还可以计算出$I^2$的等价物，它现在代表我们网络中#strong[不一致性]的数量。就像希金斯和汤普森的公式一样（参见第 5.1.2 节），这个$I^2$版本源自$Q$。然而，在网络荟萃分析中，$Q$转化为#strong[网络]中的总异质性（也用$Q_("total")$表示）。因此，使用以下公式：

$ I^2 = "max" (frac(Q_("total")-"d.f.", Q_("total")), 0 ) $ <eq-nw6>

其中我们网络中的自由度为：

$ "d.f." = ( sum^K_(k=1)p_k-1 )- (n-1) $ <eq-nw7>

，其中$K$是研究总数，$p$某些研究中的条件数量$k$，$n$我们网络模型中的治疗总数。


=== 12.2.2　#emph[R] 中的频率论网络元分析

在完成所有这些输入之后，是时候进行实践示例了。下面，我们将使用#strong[{netmeta}]来进行我们自己的网络元分析。与往常一样，我们首先安装包，然后从库中加载它。

#r-code("library(netmeta)")


==== 数据准备

在此示例中，我们使用`TherapyFormats` 数据。该数据集是根据真实的网络荟萃分析建模的，该分析评估了不同的认知行为疗法治疗抑郁症@cuijpers2019effectiveness#h(0pt)的有效性。所有纳入的研究都是随机对照试验，在测试后测量对抑郁症状的影响。所包含的比较的效应大小表示为两个分析条件之间的标准化平均差（SMD）。

#callout("boxdmetar", [#strong[“TherapyFormats”数据集]])[
#v(2.0mm)

`TherapyFormats` 数据集是 #strong[{dmetar}] 包的一部分。如果您已安装 #strong[{dmetar}] 并从库中加载它，则运行 `data(TherapyFormats)` 会自动将数据集保存在您的 #emph[R] 环境中。然后数据集就可以使用了。

#v(2.0mm)

如果您还没有安装#strong[{dmetar}]，您可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/TherapyFormats.rda")[Internet]下载数据集作为#emph(".rda")文件，将其保存在您的工作目录中，然后在R Studio窗口中单击它以导入它。
]

让我们看一下数据。

#r-code("library(dmetar)\ndata(TherapyFormats)\n\nhead(TherapyFormats[1:5])")

- 第二列`TE`包含所有比较的效果大小，以及`seTE`相应的标准误差。要使用 #strong[{netmeta}]，我们数据集中的所有效应大小都必须预先计算。在第 3 章中，我们已经介绍了如何计算最常见的效应大小，并且可以在第 17 章中找到其他工具。
- `treat1` 和 `treat2` 代表正在比较的两个条件。我们的数据集还包含两个附加列，此处未显示：`treat1.long`和`treat2.long`。这些列仅包含条件的完整名称。
- `studlab` 列包含独特的研究标签，表示从哪个研究中提取了特定的治疗比较。此栏有助于检查多臂研究（即具有多个比较的研究）。我们可以使用 `table` 和 `as.matrix` 函数来做到这一点：

#r-code("as.matrix(table(TherapyFormats$author))")

#r-output("## [...]\n## Bengston, 2004              1\n## Blevins, 2003               1\n## Bond, 1988                  1\n## Bonertz, 2015               1\n## Breiman, 2001               3\n## [...]")

我们的 `TherapyFormats` 数据集仅包含一项多臂研究，即 Breiman 的一项研究。正如我们所看到的，这项研究包含三个比较，而所有其他研究只包含一个。

当我们准备网络荟萃分析数据时，必须始终（1）在数据集中包含研究标签列，（2）在列中为每个单独的研究提供唯一的名称，以及（3）为提供两个或多个比较的研究提供#strong[完全相同]相同的名称。


==== 模型拟合

我们现在可以使用 `netmeta` 函数拟合我们的第一个网络元分析模型。最重要的参数是：

- #strong[`TE`]。数据集中的列名称，包含每次比较的效果大小。
- #strong[`seTE`]。包含每次比较的标准误差的列的名称。
- #strong[`treat1`]。我们数据集中的列包含#strong[第一个]治疗的名称。
- #strong[`treat2`]。我们数据集中的列包含 #strong[第二] 治疗的名称。
- #strong[`studlab`]。从中提取比较的研究。尽管此参数本身是可选的，但我们建议始终指定它。这是让函数知道我们的网络中是否存在多臂试验的唯一方法。
- #strong[`data`]。我们的数据集的名称。
- #strong[`sm`]。我们使用的效果大小类型。可以是`"RD"`（风险差）、`"RR"`（风险比）、`"OR"`（比值比）、`"HR"`（风险比）、`"MD"`（平均差）、`"SMD"`（标准化平均差）等。检查功能文档 (`?netmeta`) 了解其他可用措施。
- #strong[`fixed`]。是否应该进行固定效应网络荟萃分析？必须是`TRUE`或`FALSE`。
- #strong[`random`]。应该使用随机效应模型吗？ `TRUE` 或`FALSE`。
- #strong[`reference.group`]。这让我们可以指定哪种治疗应用作所有其他治疗的参考治疗（例如`reference.group = "grp"`）。
- #strong[`tol.multiarm`]。多组研究的比较效果大小在设计上是一致的。然而，有时，原始论文可能会报告每次比较的略有偏差的结果，这可能会导致违反一致性。这个参数让我们为模型中允许的效应大小及其标准误差的不一致指定一个#strong[容差阈值]（一个数值）。
- #strong[`details.chkmultiarm`]。是否打印效果大小不一致的多臂比较的估计值（`TRUE`或`FALSE`）。
- #strong[`sep.trts`]。在比较标签中用作分隔符的字符（例如 `" vs. "`）。

我们将第一次网络荟萃分析的结果保存在 `m.netmeta` 名称下。作为参考组，我们使用“照常护理”（`"cau"`）条件。现在，让我们假设固定效应模型是合适的。这给出了以下代码：

#v(2.0mm)

#r-code("m.netmeta <- netmeta(TE = TE,\n                     seTE = seTE,\n                     treat1 = treat1,\n                     treat2 = treat2,\n                     studlab = author,\n                     data = TherapyFormats,\n                     sm = \"SMD\",\n                     fixed = TRUE,\n                     random = FALSE,\n                     reference.group = \"cau\",\n                     details.chkmultiarm = TRUE,\n                     sep.trts = \" vs \")\nsummary(m.netmeta)")

#r-output("## Original data (with adjusted standard errors for multi-arm studies):\n## \n##                    treat1 treat2    TE seTE seTE.adj narms multiarm\n## [...]\n## Burgan, 2012          ind    tel -0.31 0.13   0.1390     2         \n## Belk, 1986            ind    tel -0.17 0.08   0.0830     2         \n## Ledbetter, 1984       ind    tel -0.00 0.23   0.2310     2         \n## Narum, 1986           ind    tel  0.03 0.33   0.3380     2         \n## Breiman, 2001         ind    wlc -0.75 0.51   0.6267     3        *\n## [...]\n## \n## Number of treatment arms (by study):\n##                          narms\n## Ausbun, 1997                 2\n## Crable, 1986                 2\n## Thiede, 2011                 2\n## Bonertz, 2015                2\n## Joy, 2002                    2\n## [...]\n## \n## Results (fixed effects model):\n## \n##                treat1 treat2   SMD         95%-CI      Q leverage\n## Ausbun, 1997      grp    ind  0.06 [ 0.00;  0.12]   0.64     0.03\n## Crable, 1986      grp    ind  0.06 [ 0.00;  0.12]   3.05     0.01\n## Thiede, 2011      grp    ind  0.06 [ 0.00;  0.12]   0.05     0.03\n## Bonertz, 2015     grp    ind  0.06 [ 0.00;  0.12]   0.01     0.01\n## Joy, 2002         grp    ind  0.06 [ 0.00;  0.12]   0.02     0.00\n## [....]\n## \n## Number of studies: k = 182\n## Number of treatments: n = 7\n## Number of pairwise comparisons: m = 184\n## Number of designs: d = 17\n## \n## Fixed effects model\n## \n## Treatment estimate (sm = 'SMD', comparison: other treatments vs 'cau'):\n##         SMD             95%-CI      z  p-value\n## cau       .                  .      .        .\n## grp -0.5767 [-0.6310; -0.5224] -20.81 < 0.0001\n## gsh -0.3940 [-0.4588; -0.3292] -11.92 < 0.0001\n## ind -0.6403 [-0.6890; -0.5915] -25.74 < 0.0001\n## tel -0.5134 [-0.6078; -0.4190] -10.65 < 0.0001\n## ush -0.1294 [-0.2149; -0.0439]  -2.97   0.0030\n## wlc  0.2584 [ 0.2011;  0.3157]   8.84 < 0.0001\n##\n## \n## Quantifying heterogeneity / inconsistency:\n## tau^2 = 0.26; tau = 0.51; I^2 = 89.6% [88.3%; 90.7%]\n## \n## Tests of heterogeneity (within designs) and inconsistency (between designs):\n##                       Q d.f.  p-value\n## Total           1696.84  177 < 0.0001\n## Within designs  1595.02  165 < 0.0001\n## Between designs  101.83   12 < 0.0001")

此输出中有很多内容值得一看，所以让我们一步一步地看一下。我们首先看到的是每次比较的计算效果大小。星号表示我们的多臂研究，其标准误差已被纠正（以考虑效应大小依赖性）。下面，我们看到了每项纳入研究中治疗组数量的概述。

下表显示了（固定效应）网络荟萃分析模型中每次比较的拟合值。此表中的 $Q$ 列通常非常有趣，因为它告诉我们哪个比较对网络中的整体不一致产生了重大影响。例如，我们看到`Crable, 1986`的$Q$值相当高，$Q=$为3.05。

然后，我们进入网络元分析的核心：`Treatment estimate`。正如所指定的，所有治疗的效果都是与通常情况下的护理相比显示的，这就是为什么`cau`没有显示效果。下面，我们可以看到我们的网络模型中的异质性/不一致性非常高，$I^2=$ 89.6%。这表明选择固定效应模型可能#strong[不]合适（我们稍后会回到这一点）。

输出的最后一部分（`Tests of heterogeneity`）分解了我们网络中的总异质性。有两个组成部分：#strong[设计内]异质性，以及#strong[设计之间]不一致。 “设计”被定义为一次试验中包含的一系列条件，例如 A $-$ B 或 A $-$ B $-$ C。当包含完全相同条件的研究之间存在真正的效果大小差异时，我们可以说设计内异质性。另一方面，设计之间的差异反映了我们网络的不一致。设计内异质性和设计间不一致都非常显着（$p$s \< 0.001）。

这是可能表明随机效应模型的另一个迹象。为了进一步证实这一点，我们可以基于#strong[完整的治疗设计交互随机效应模型]@higgins2012consistency#h(0pt)来计算总的不一致性。为此，我们只需将 `m.netmeta` 对象插入到 `decomp.design` 函数中。

#v(2.0mm)

#r-code("decomp.design(m.netmeta)")

#r-output("## Q statistics to assess homogeneity / consistency\n##  [...]\n## Design-specific decomposition of within-designs Q statistic\n## \n##      Design      Q df  p-value\n##  cau vs grp   82.5 20 < 0.0001\n##  cau vs gsh    0.7  7   0.9982\n##  cau vs ind  100.0 29 < 0.0001\n##  cau vs tel   11.4  5   0.0440\n##  [...]\n## \n## Between-designs Q statistic after detaching of single designs\n## \n##    Detached design      Q df  p-value\n##  [...]\n##         ind vs wlc  77.23 11 < 0.0001\n##         tel vs wlc  95.45 11 < 0.0001\n##         ush vs wlc  95.81 11 < 0.0001\n##  gsh vs ind vs wlc 101.78 10 < 0.0001\n##\n## Q statistic to assess consistency under the assumption of\n## a full design-by-treatment interaction random effects model\n## \n##                    Q df p-value tau.within tau2.within\n## Between designs 3.82 12  0.9865     0.5403      0.2919")

在输出中，我们首先看到 $Q$ 值，显示每个设计对模型中设计内和设计间异质性/不一致性的单独贡献。输出的重要部分在最后一部分（`Q statistic to assess consistency under the assumption of a full design-by-treatment interaction random effects model`）。我们看到，当假设一个完整的逐个治疗设计随机效应模型时，$Q$的值显着下降（之前$Q=$ 101.83，现在$Q=$ 3.83），并且设计之间的不一致不再显着（$p=$ 0.986）。

这也表明随机效应模型可以（至少部分）解释我们网络模型中的不一致和异质性。


==== 网络模型的进一步检查


==== 网络图

使用 `netmeta` 拟合网络元分析模型后，可以生成 #strong[网络图]。 This can be done using the `netgraph` function. `netgraph` 函数有许多参数，您可以通过在控制台中运行 `?netgraph` 来查找这些参数。然而，大多数参数都有非常合理的默认值，因此无需指定太多。

作为第一步，我们使用拟合模型 `m.netmeta` 为函数提供数据。由于我们在模型中使用了缩短的标签，因此我们应该在图中将它们替换为长版本（存储在`treat1.long`和`treat2.long`中）。这可以使用 `labels` 参数来实现，我们必须提供所有处理的全名。处理标签的顺序应与`m.netmeta$trts`中存储的顺序相同。

#v(4.0mm)

#r-code("# Show treatment order (shortened labels)\nm.netmeta$trts")

#r-code("# Replace with full name (see treat1.long and treat2.long)\nlong.labels <- c(\"Care As Usual\", \"Group\", \n                 \"Guided Self-Help\", \n                 \"Individual\", \"Telephone\", \n                 \"Unguided Self-Help\", \n                 \"Waitlist\")\n\nnetgraph(m.netmeta, \n         labels = long.labels)")

#fig-block((image("../figures/ch12_ch12-0146_0_unnamed-chunk-363-1.png", width: 55%),), [图 12.6　R 输出图形])

该网络图传输多种信息。首先，我们看到网络中比较的整体结构。这使我们能够更好地了解原始数据中哪些治疗方法是相互比较的。

此外，我们可以看到图中的边缘具有不同的#strong[厚度]。厚度代表我们在网络中找到特定比较的频率。例如，我们看到在许多试验中将引导式自助格式与等候名单进行了比较。我们还在网络中看到多臂试验，它由阴影三角形表示。这是布雷曼的研究，比较了指导自助、个体治疗和等待名单。

`netgraph` 函数还允许绘制 #strong[3D 图形]，这有助于更好地掌握复杂的网络结构。该功能需要安装并加载 #strong[{rgl}] 包。要生成 3D 图形，我们只需将 `dim` 参数设置为 `"3d"`。

#r-code("library(rgl)\nnetgraph(m.netmeta, dim = \"3d\")")


==== 可视化直接和间接证据

在下一步中，让我们看看用于估计每次比较的 #strong[直接] 和 #strong[间接] 证据的比例。 #strong[{dmetar}] 中的 `direct.evidence.plot` 函数就是为此目的而开发的。

#callout("boxdmetar", [#strong[The "direct.evidence.plot" Function]])[
#v(4.0mm)

`direct.evidence.plot` 函数包含在 #strong[{dmetar}] 包中。一旦 #strong[{dmetar}] 安装并加载到您的计算机上，该功能就可以使用了。如果您#strong[没有]安装#strong[{dmetar}]，请按照以下说明操作：

+ #link("https://raw.githubusercontent.com/MathiasHarrer/dmetar/master/R/direct.evidence.plot.R")[在线]访问该函数的源代码。
+ 让 #emph[R] 通过将整个源代码复制并粘贴到控制台（R Studio 的左下窗格）中来“学习”该函数，然后按“Enter”。
+ 确保 #strong[{ggplot2}] 和 #strong[{gridExtra}] 软件包已安装并加载。
]

该函数为我们提供了一个图表，显示用于每个估计比较的直接和间接证据的百分比。 `direct.evidence.plot` 函数唯一需要的输入是我们的拟合网络元分析模型 `m.netmeta`。

#v(2.0mm)

#r-code("library(dmetar)\n\nd.evidence <- direct.evidence.plot(m.netmeta)\nplot(d.evidence)")

#fig-block((image("../figures/ch12_ch12-0162_0_unnamed-chunk-367-1.png", width: 75%),), [图 12.7　R 输出图形])

#v(2.0mm)

正如我们所看到的，我们的网络模型中有几个估计必须仅通过间接证据来推断。该图还为我们提供了两个额外的指标：每次估计比较的#strong[最小并行度]和#strong[平均路径长度]。根据 König、Krahn 和 Binder @konig2013visualizing#h(0pt)，平均路径长度 \> 2 意味着应该特别谨慎地解释比较估计值。


==== 效果估计表

接下来，我们可以看看我们的网络对所有可能的治疗比较的估计。为此，我们可以使用`m.netmeta$TE.fixed`（如果我们使用固定效应模型）或`m.netmeta$TE.random`（如果我们使用随机效应模型）中保存的矩阵。我们需要进行一些预处理步骤以使矩阵更易于阅读。首先，我们从 `m.netmeta` 对象中提取数据，并将矩阵中的数字四舍五入到小数点后两位。

#r-code("result.matrix <- m.netmeta$TE.fixed\nresult.matrix <- round(result.matrix, 2)")

鉴于矩阵中的一个“三角形”将保存冗余信息，我们使用以下代码将下三角形替换为空值：

#r-code("result.matrix[lower.tri(result.matrix, diag = FALSE)] <- NA")

这给出了以下结果：

#r-code("result.matrix")

如果我们想在我们的研究论文中报告这些结果，一个好主意可能是还包括每个效应大小估计的置信区间。这些可以通过与之前使用`m.netmeta`中的`lower.fixed`和`upper.fixed`（或`lower.random`和`upper.random`）矩阵相同的方式获得。

导出所有估计效应大小的一种更方便的方法是使用 `netleague` 函数。该函数创建一个与我们上面创建的表类似的表。然而，在`netleague`生成的矩阵中，上三角形将仅显示我们网络中可用的#strong[直接比较]的汇总效应大小，有点像如果我们对每次比较进行传统的荟萃分析，人们就会获得它们。由于我们没有所有比较的直接证据，因此上三角形中的某些字段将保留为空。由`netleague`生成的矩阵的下三角包含#strong[每个]比较的估计效果大小（即使是那些只有间接证据可用的）。

`netleague` 的输出可以轻松导出到 .csv 文件中。它可用于在单个表格中报告我们的网络荟萃分析的综合结果。使用此函数的另一大优点是效应大小估计#strong[和]置信区间将一起显示在每个单元格中。假设我们想要生成这样一个治疗估计表，并将其保存为名为“netleague.csv”的 .csv 文件。这可以使用以下代码来实现：

#r-code("# Produce effect table\nnetleague <- netleague(m.netmeta, \n                       bracket = \"(\", # use round brackets\n                       digits=2)      # round to two digits\n\n# Save results (here: the ones of the fixed-effect model)\nwrite.csv(netleague$fixed, \"netleague.csv\")")


==== 治疗排名

我们在网络荟萃分析中可以回答的最有趣的问题是哪种治疗效果最高。 #strong[{netmeta}] 中实现的 `netrank` 函数在这方面很有帮助。它使我们能够生成治疗的#strong[排名]，表明哪种治疗或多或少可能产生最大的益处。

`netrank` 函数与 `netmeta` 本身使用的模型一样，基于频率论方法。这种频率论方法使用 #strong[P 分数] 对治疗进行排名，衡量一种治疗优于另一种治疗的确定性，对所有竞争治疗进行平均。 P 分数已被证明相当于 #strong[SUCRA] 分数 @rucker2015ranking#h(0pt)，我们将在贝叶斯网络荟萃分析章节中对其进行描述。

`netrank` 函数需要我们的 `m.netmeta` 模型作为输入。此外，我们还应该指定 `small.values` 参数，该参数定义比较中较小（即负面）效果大小是否表示有益（`"good"`）或有害（`"bad"`）效果。在这里，我们使用`small.values = "good"`，因为负面效应大小意味着治疗在#strong[减少]抑郁症方面更有效。

#r-code("netrank(m.netmeta, small.values = \"good\")")

我们看到个体治疗 (`ind`) 的 P 分数最高，表明这种治疗形式可能特别有帮助。相反，等待名单 (`wlc`) 的 P 分数为零，这似乎符合我们的直觉，即简单地让人们等待治疗并不是最佳选择。

尽管如此，人们永远不应该仅仅因为一种治疗方法在排名中得分最高@mbuagbaw2017approaches#h(0pt)就自动得出结论，认为一种治疗方法是“最好的”。更好地可视化网络中的#strong[不确定性]的一种方法是生成森林图，其中将一个条件用作对照组。

在 #strong[{netmeta}] 中，这可以使用 `forest` 函数来实现。 #strong[{netmeta}] 中的 `forest` 函数的工作方式与我们已经在 第 6 章 中描述的 #strong[{meta}] 包的函数非常相似。主要区别在于我们需要使用 `reference.group` 参数指定森林图中的参考组。我们再次像往常一样小心（`"cau"`）。

#v(4.0mm)

#r-code("forest(m.netmeta, \n       reference.group = \"cau\",\n       sortvar = TE,\n       xlim = c(-1.3, 0.5),\n       smlab = paste(\"Therapy Formats vs. Care As Usual \\n\",\n                     \"(Depressive Symptoms)\"),\n       drop.reference.group = TRUE,\n       label.left = \"Favors Intervention\",\n       label.right = \"Favors Care As Usual\",\n       labels = long.labels)")

#fig-block((image("../figures/ch12_ch12-0185_0_unnamed-chunk-373-1.png", width: 80%),), [图 12.8　森林图])

#v(4.0mm)

森林图显示，除了个体治疗之外，还有其他高效的治疗形式。我们还看到一些置信区间是重叠的。这使得做出明确的决定变得不那么容易。虽然个体治疗似乎确实能产生最佳效果，但与常规护理相比，有几种治疗形式也能提供显着的益处。


==== 评估结果的有效性


==== 净热图 <net-heat-plot>

#strong[{netmeta}] 包有一个内置函数 `netheat`，它允许我们生成 #strong[净热图]。网络热图对于评估我们的网络模型中的不一致性以及哪些设计对其造成影响非常有帮助。

`netheat` 函数只需要一个拟合的网络元分析对象即可生成绘图。

#r-code("netheat(m.netmeta)")

#fig-block((image("../figures/ch12_ch12-0193_0_heat_fixed_col_sep.png", width: 60%),), [图 12.9　固定效应模型下各治疗排序概率热图])

该函数生成二次热图，其中行中的每个设计与其他设计（列中）进行比较。重要的是，行和列表示特定的#strong[设计]，而不是我们网络中的个体治疗#strong[比较]。因此，该图还具有我们多组研究中使用的设计的行和列，该研究比较了引导自助、个体治疗和等待名单。净热图有两个重要特征@schwarzer2015meta[第 8 章]#h(0pt)：

- #strong[灰盒]。灰色框表示治疗比较对于估计另一个治疗比较的重要性。盒子越大，比较就越重要。分析这一点的一种简单方法是逐行浏览图中的行，并检查每一行中哪些框最大。一个常见的发现是热图对角线上的方框很大，因为这意味着使用了直接证据。例如，在“cau vs grp”行和“cau vs grp”列的交叉处可以看到一个特别大的框。
- #strong[彩色背景]。彩色背景表示#strong[行]中设计的#strong[不一致]程度，这些#strong[不一致]可归因于#strong[列]中的设计。字段颜色的范围可以从深红色（表示强烈不一致）到蓝色（表示此设计中的证据支持该行中的证据）。 `netheat` 函数使用一种算法将行和列排序到具有较高和较低不一致程度的簇中。在我们的图中，左上角显示了几个不一致的字段。例如，在“ind vs wlc”行中，我们看到“cau vs grp”列中的条目显示为红色。这意味着“cau vs grp”为估计“ind vs wlc”提供的证据不一致。另一方面，我们看到“gsh vs wlc”列中的字段具有深蓝色背景，这表明该设计的证据#strong[支持]行设计“ind vs wlc”的证据。

我们应该提醒自己，这些结果是基于固定效应模型的，因为我们用它来拟合我们的网络荟萃分析模型。然而，从我们迄今为止所了解到的情况来看，越来越明显的是，使用固定效应模型是不合适的——存在太多的异质性和设计不一致。

因此，让我们检查一下当我们假设随机效应模型时净热图如何变化。我们可以通过将`netheat`中的`random`参数设置为`TRUE`来做到这一点。

#r-code("netheat(m.netmeta, random = TRUE)")

#fig-block((image("../figures/ch12_ch12-0200_0_heat_random_col_sep.png", width: 60%),), [图 12.10　随机效应模型下各治疗排序概率热图])

我们发现这会大大减少我们网络中的不一致性。现在没有带有深红色背景的字段，这表明一旦使用随机效应模型，我们模型的整体一致性就会大大提高。

因此，我们可以得出结论，随机效应模型更适合我们的数据。实际上，这意味着我们使用`netmeta`重新运行模型，同时将`comb.random`设置为`TRUE`（以及`comb.fixed`设置为`FALSE`），并且我们仅报告基于随机效应模型的分析结果。我们在这里省略这一步，因为我们之前介绍的所有分析也可以以完全相同的方式应用于随机效应网络模型。


==== 净分割 <net-splitting>

检查网络一致性的另一种方法是#strong[网络分裂]。这种方法将我们的网络估计分为直接和间接证据的贡献，这使我们能够控制网络中个体比较估计的不一致。要应用网络分割技术，我们只需为我们的拟合模型提供 `netsplit` 函数。

#r-code("netsplit(m.netmeta)")

#r-output("## Separate indirect from direct evidence using back-calculation method\n## \n## Fixed effects model: \n## \n##  comparison  k prop     nma  direct  indir.    Diff     z  p-value\n##  grp vs cau 21 0.58 -0.5767 -0.3727 -0.8628  0.4901  8.72 < 0.0001\n##  gsh vs cau  8 0.22 -0.3940 -0.5684 -0.3442 -0.2243 -2.82   0.0048\n##  ind vs cau 30 0.71 -0.6403 -0.7037 -0.4863 -0.2174 -3.97 < 0.0001\n##  tel vs cau  6 0.35 -0.5134 -0.7471 -0.3867 -0.3604 -3.57   0.0004\n##  ush vs cau  9 0.35 -0.1294 -0.1919 -0.0953 -0.0966 -1.06   0.2903\n##  [...]\n## \n## Legend:\n##  [...]\n##  Diff       - Difference between direct and indirect estimates\n##  z          - z-value of test for disagreement (direct vs. indirect)\n##  p-value    - p-value of test for disagreement (direct vs. indirect)")

输出中呈现的最重要的信息是基于直接和间接证据的效果估计之间的差异 (`Diff`)，以及这种差异是否显着（如`p-value` 列所示）。当差异为 $p<$ 0.05 时，直接估计和间接估计之间存在显着分歧（不一致）。

我们在输出中看到，确实有许多比较表明直接证据和间接证据之间存在显着不一致（当使用固定效应模型时）。可视化净分割结果的一个好方法是通过森林图。

#r-code("netsplit(m.netmeta) %>% forest()")

#fig-block((image("../figures/ch12_ch12-0209_0_unnamed-chunk-379-1.png", width: 79%),), [图 12.11　节点拆分一致性检验森林图])


==== 比较调整漏斗图

评估网络元分析模型中的发表偏差很困难。一旦我们从传统元分析转向网络元分析，我们在第 9 章中介绍的大多数技术就不再直接适用。然而，#strong[比较调整漏斗图]已被提议用于评估网络荟萃分析中发表偏倚的风险，并且可以在某些情况下使用@salanti2014evaluating#h(0pt)。当我们对发表偏见如何影响我们的网络模型有一个具体的假设时，这种漏斗图就适用。

例如，可能会产生发表偏见，因为具有“新颖”发现的研究更有可能发表——即使它们的样本量很小。科学有自然的动力去产生“突破性”的结果，例如表明一种新型的治疗方法优于当前的技术水平。

这意味着我们的数据中存在类似于小型研究效应（参见第 9.2.1 节）的东西。我们预计新疗法与旧疗法的比较效果在漏斗图中#strong[不对称]分布。这是因为“令人失望”的结果（即新的治疗方法并不比旧的治疗方法更好）最终被扔进了文件抽屉。随着样本量的减少，新疗法的益处必须越来越大才能变得显着，因此值得发表。理论上，这将创建我们在标准荟萃分析中也发现的特征性不对称漏斗图。

当然，只有当我们图中的效应大小以某种方式编码时，这种模式才会出现。例如，为了检验我们的“新与旧”假设，我们必须确保图中使用的每个效应大小可以具有相同的解释。我们必须确保（例如）正效应大小始终表明“新”治疗更优越，而负号则意味着相反。我们可以通过定义从旧到新的治疗“排名”，并使用该排名来定义每种效果的标志来做到这一点。

#strong[{netmeta}] 中的 `funnel` 函数可用于生成此类经过比较调整的漏斗图。以下是最重要的论点：

- #strong[`order`]。这个论点指定了假设的发表偏倚机制的顺序。我们只需提供网络中所有治疗方法的名称，并根据我们的假设对它们进行排序。例如，如果我们想测试发表偏倚是否有利于“新”治疗，我们插入所有治疗的名称，从最旧的治疗开始，以最新颖的干预类型结束。
- #strong[`pch`]。这让我们可以指定用于漏斗图中研究的符号。例如，将其设置为 `19` 会给出简单的点。
- #strong[`col`]。使用这个参数，我们可以指定用于区分不同比较的颜色。我们在此处指定的颜色数量必须与漏斗图中#strong[唯一]比较的数量相同。实际上，这可能意味着需要许多不同的颜色。 #emph[R] 可用于绘图的完整颜色列表可以在#link("http://www.stat.columbia.edu/~tzheng/files/Rcolor.pdf")[在线] 找到。
- #strong[`linreg`]。当设置为`TRUE`时，进行Egger漏斗图不对称性检验（Egger's Regression Test），并且其$p$值显示在图中。

还可以另外使用 #strong[{meta}] 中为 `funnel` 函数定义的参数。

#r-code("funnel(m.netmeta, \n      order = c(\"wlc\", \"cau\", \"ind\", \"grp\", # from old to new\n                \"tel\", \"ush\", \"gsh\"), \n      pch = c(1:4, 5, 6, 8, 15:19, 21:24), \n      col = c(\"blue\", \"red\", \"purple\", \"forestgreen\", \"grey\", \n              \"green\", \"black\", \"brown\", \"orange\", \"pink\", \n              \"khaki\", \"plum\", \"aquamarine\", \"sandybrown\", \n              \"coral\", \"gold4\"), \n      linreg = TRUE)")

#fig-block((image("../figures/ch12_ch12-0222_0_unnamed-chunk-381-1.png", width: 78%),), [图 12.12　漏斗图])

如果我们的假设成立，我们可以预期小样本（因此标准误差较高）的研究在图中的零线周围不对称分布。这是因为将一种新疗法与旧疗法进行比较但发现新疗法并不更好的小型研究不太可能发表。因此，它们在漏斗的一侧系统性地缺失。

然而，情节看起来相当对称。 Egger 检验证实了这一点，该检验并不显着（$p=$ 0.402）。总体而言，这并不表明我们的网络中存在小型研究效应。至少不是因为具有优越效果的“创新”治疗更有可能在已发表的文献中找到。

#callout("boxinfo", [#strong[使用 {netmeta} 进行网络元分析：结束语]])[
#v(2.0mm)

这是一章很长的章节，我们讨论了许多新主题。我们展示了 #strong[{netmeta}] 使用的统计模型背后的核心思想，描述了如何使用这种方法拟合网络元分析模型，如何可视化和解释结果，以及如何评估研究结果的有效性。网络荟萃分析中的（临床）决策不应基于单一测试或指标，这一点无论如何强调都不为过。

相反，我们必须睁大眼睛探索我们的模型及其结果，检查我们发现的模式的一致性，并考虑到通常与某些估计相关的巨大不确定性。

#v(2.0mm)

在下一章中，我们将尝试从贝叶斯的角度（重新）思考网络元分析。尽管这种方法背后的原理与我们在此描述的原理有很大不同，但这两种技术本质上都试图实现相同的目标。在实践中，分析“管道”也惊人地相似。是时候采用贝叶斯了！
]


== 12.3　贝叶斯网络元分析 <bayesian-net-ma>

下面，我们将描述如何基于贝叶斯分层框架进行网络元分析。我们将用来执行此操作的 #emph[R] 包称为 #strong[{gemtc}] @van2012automating#h(0pt)。但首先，让我们考虑一下贝叶斯推理背后的一般思想，以及我们可以用于网络元分析的贝叶斯模型的类型。


=== 12.3.1　贝叶斯推理 <bayesian-inference>

除了频率论方法之外，#strong[贝叶斯]推理是推理统计的另一个重要方面。可以说，频率统计在大多数研究领域中使用得更频繁。然而，贝叶斯方法实际上更为古老。尽管近年来越来越多地被研究人员发现@marsman2017bayesian#h(0pt)，但它从未真正“消失”@mcgrayne2011theory#h(0pt)。

贝叶斯统计的基础是#strong[贝叶斯定理]，最初由牧师 Thomas Bayes [1701-1761，\@bellhouse2004reverend] 提出。贝叶斯统计与频率主义不同，因为它还结合了“主观”#strong[先验]知识来进行推断。贝叶斯定理允许我们估计事件 A 的概率，#strong[假设]我们已经知道另一个事件 B 已经发生。这会产生#strong[条件概率]，可以表示为：$P("A"|"B")$。该定理基于解释如何计算此条件概率的公式：

$ P("A"|"B")=frac(P("B"|"A")×
P("A"), P("B")) $ <eq-nw8>

在该公式中，分数分子中的两个概率各自有自己的名称。 $P("B"|"A")$ 部分称为 #strong[似然]。它是事件 B 的概率，假设 A 是这种情况，或者发生@etz2018introduction#h(0pt)。 $P("A")$ 是$A$ 发生的#strong[先验]概率。最后，$P("A"|"B")$是#strong[后验]概率：A给定B的概率。由于$P("B")$是一个固定常数，所以上面的公式通常被简化：

$ P("A"|"B") ∝ P("B"|"A")× P("A") $ <eq-nw9>

其中 $∝$ 符号意味着，由于我们丢弃了分数的分母，因此随着值的变化，左边的概率至少与右边的部分成#strong[比例]。

如果我们将上面的公式视为一个从等式右侧开始的过程，就更容易理解贝叶斯定理。我们只需将 A 概率的先验信息与 A 发生时 B 的可能性结合起来，即可生成 A 的后验概率或调整后的概率：$P("A"|"B")$。这里的关键点是，当我们考虑到先前的知识时，我们可以对 A 的概率产生“更好的”（后验）估计。这个知识就是 A 的假设（先验）概率。

贝叶斯定理通常以我们刚才的方式进行解释，其中 A 和 B 代表特定事件。然而，我们也可以将 A 和 B 视为两个变量的概率#strong[分布]。假设 A 是服从正态分布的随机变量。这种分布可以用一组参数来表征，我们用$bold(θ)$表示。由于A是正态分布的，$bold(θ)$包含两个元素：A的真实均值$μ$和方差$σ^2$。这些参数$bold(θ)$是我们实际想要估计的。

此外，想象一下对于 B，我们已经收集了 #strong[实际数据]，我们想用它来估计 $bold(θ)$。我们将观察到的数据存储在向量$bold(Y)$中。我们观察到的数据也服从正态分布，用$P(Y)$表示。这导致了一个如下所示的公式：

$ P(bold(θ) | bold(Y) ) ∝ P( bold(Y) | bold(θ) )× P( bold(θ)) $ <eq-bayes>

新方程包含 $P(bold(θ))$，即 $bold(θ)$ 的假设先验分布。这个先验分布可以由我们\_先验\_定义，要么基于我们之前的知识，要么甚至只是关于 $bold(θ)$ 可能是什么样子的直觉。与似然分布$P(bold(Y)|bold(θ))$（给定参数$bold(θ)$）我们收集的数据的概率一起，我们可以估计后验分布$P(bold(θ)|bold(Y))$。如果我们同时考虑观察到的数据和先验知识，这个后验分布代表了我们对 $bold(θ)$ 的估计。

重要的是，后验仍然是一个#strong[分布]，而不是一个估计的“真实”值。这意味着即使是贝叶斯推理的结果仍然是#strong[概率性的]。它们也是#strong[主观的]，因为它们代表了我们对实际参数值的#strong[信念]。因此，在贝叶斯统计中，我们不计算估计值周围的置信区间，而是计算#strong[可信区间] (CrI)。

这是我们之前描述的三个分布的可视化，以及它们在具体示例中的外观：

#fig-block((image("../figures/ch12_ch12-0247_0_prior_col_sep.png", width: 93%),), [图 12.13　网络元分析参数的先验分布图])

贝叶斯方法的另一个优点是参数不必遵循钟形曲线分布，就像我们可视化中的分布一样。还可以对其他类型（更复杂）的分布进行建模。然而，贝叶斯推理的缺点是，从我们收集的数据生成（联合）分布的计算成本可能非常高。特殊的#strong[马尔可夫链蒙特卡罗]模拟程序，例如#strong[吉布斯采样算法]，已被开发用于生成后验分布。马尔可夫链蒙特卡罗也用在#strong[{gemtc}]包中来运行我们的贝叶斯网络元分析模型@van2012automating#h(0pt)。


=== 12.3.2　贝叶斯网络元分析模型 <bayesian-net-ma-model>


==== 成对元分析

我们现在将制定 #strong[{gemtc}] 用于网络元分析的贝叶斯分层模型。让我们首先定义传统的成对荟萃分析模型。

这个定义相当于第 4.1.2 节中提供的定义，我们在其中讨论“标准”随机效应模型。我们下面描述的只是概念化元分析的“贝叶斯方法”。另一方面，成对荟萃分析的贝叶斯定义已经非常丰富，因为它直接适用于网络荟萃分析，无需任何进一步的扩展@dias2013evidence#h(0pt)。

我们将此模型称为贝叶斯#strong[分层]模型@efthimiou2016getreal[see 第 13.1 节 for a more detailed discussion]#h(0pt)。这里的“等级”一词并没有什么神秘之处。事实上，我们已经在第 10 章中描述过，每个元分析模型都预设了分层或“多级”结构。

假设我们想要进行常规的荟萃分析。我们纳入了$K$研究，并计算了每一项的观察到的效应大小$hat(θ)_k$。然后，我们可以像这样定义固定效应模型：

$ hat(θ)_k ∼ cal(N)(θ,σ_k^2) $ <eq-nw11>

此公式表示效应大小的#strong[可能性]（式 (143) 中的 $P(bold(Y)|bold(θ))$ 部分）- 假设它们遵循正态分布。我们假设每个效应大小都是来自同一分布，其均值是真实效应大小$θ$，方差是$σ^2_k$。在固定效应模型中，我们假设所有研究的真实效应大小都是相同的，因此对于不同的研究 $k$ 及其观察到的效应大小 $hat(θ)_k$ 来说，$θ$ 保持相同。

贝叶斯模型的一个有趣的方面是，虽然$θ$ 的真实效果未知，但我们仍然可以为其定义先验分布。这个先验分布近似于我们认为的 $θ$ #strong[可能] 的样子。例如，我们可以假设先验基于均值为零的正态分布$θ ∼ cal(N)(0, σ^2)$，其中我们指定$σ^2$。

默认情况下，#strong[{gemtc}] 包使用所谓的#strong[无信息先验]，这是具有非常大方差的先验分布。这样做是为了让我们先前的“信念”不会对后验结果产生太大影响，我们主要让实际观察到的数据“说话”。我们可以轻松地将公式扩展到随机效应模型：

$ hat(θ)_k ∼ cal(N)(θ_k,σ_k^2) $ <eq-nw12>

这在方程中没有太大变化，只是现在我们不假设每个研究都是相同真实效应大小$θ$的估计量。相反，我们假设存在由每个观察到的效应大小 $hat(θ)_k$ 估计的“研究特定”真实效应 $θ_k$。此外，这些研究特定的真实效应是真实效应大小总体分布的一部分。这种真实的效应大小分布由其均值 $μ$ 和方差 $τ^2$（我们的研究间异质性）定义。

$ θ_k ∼ cal(N)(μ,τ^2) $ <eq-nw13>

在贝叶斯模型中，我们还为 $μ$ 和 $τ^2$ 提供（无信息的）先验分布。


==== 网络荟萃分析的扩展

现在我们已经介绍了如何为一对一比较制定贝叶斯荟萃分析模型，我们可以开始将其扩展到网络荟萃分析。为此可以重复使用之前随机效应模型的两个公式。我们只需稍微不同地概念化模型参数即可。由于网络荟萃分析中的比较可能包含不同的治疗方法，因此我们将某些研究中发现的效应大小用$k$表示为$hat(θ)_(k ",A,B")$。这表示研究 $k$ 中治疗 A 与治疗 B 进行比较的一些效应大小。如果我们应用这个新的符号，我们会得到以下公式：

$ hat(θ)_(k ",A,B") &∼ cal(N)(θ_(k ",A,B"),σ_k^2) \ θ_(k ",A,B") &∼ cal(N)(θ_("A,B"),τ^2) $ <eq-nw14>

我们看到方程中表达的总体想法保持不变。我们现在假设 A $-$ B 比较的（特定于研究的）真实效果 $θ_(k ",A,B")$ 是真实效果总体分布的一部分，平均值为 $θ_("A,B")$。这个平均真实效果大小$θ_("A,B")$是从$θ_(1",B")$减去$θ_(1",A")$的结果，其中$θ_(1",A")$是治疗A与某些预定义参考治疗$1$相比的效果。类似地，$θ_(1",B")$ 定义为治疗 B 与相同参考治疗相比的效果。在贝叶斯模型中，与参考组相比的这些效应也给出了先验分布。

正如我们在上一章关于频率论网络元分析中已经提到的，将多臂研究纳入我们的网络模型是有问题的，因为效应大小是相关的。在贝叶斯网络荟萃分析中，可以通过假设多臂研究的效果源于#strong[多变量]（正态）分布来解决这个问题。

想象一下，一项多臂研究$k$总共检查了$n=$ 5种治疗：A、B、C、D和E。当我们选择E作为参考治疗时，这会导致$n$ - 1 = 4种治疗效果。使用贝叶斯分层模型，我们假设这些观察到的治疗效果是从以下形式的多元正态分布中得出的#footnote[在实践中，通常假设多臂试验中的研究间异质性方差$τ^2$在比较中是#strong[同质]（即相同）。这允许我们将矩阵中的所有协方差定义为$τ^2/2$。]：

$ mat(delim: "[", hat(θ)_(k",A,E"); hat(θ)_(k",B,E"); hat(θ)_(k",C,E"); hat(θ)_(k",D,E"))
 &=
 cal(N)(
 mat(delim: "[", θ_("A,E"); θ_("B,E"); θ_("C,E"); θ_("D,E"))
 ,
 mat(delim: "[", τ^2, τ^2/2, τ^2/2, τ^2/2; τ^2/2, τ^2, τ^2/2, τ^2/2; τ^2/2, τ^2/2, τ^2, τ^2/2; τ^2/2, τ^2/2, τ^2/2, τ^2)
 ). $ <eq-nw15>


=== 12.3.3　#emph[R]

中的贝叶斯网络元分析 现在，让我们使用 #strong[{gemtc}] 包来执行我们的第一个贝叶斯网络元分析。与往常一样，我们必须首先安装该软件包，然后从我们的库中加载它。

#r-code("library(gemtc)")

#strong[{gemtc}] 包依赖于 #strong[{rjags}] @rjags#h(0pt)，它用于我们之前描述的吉布斯采样过程 (第 12.3.1 节)。但是，在安装和加载此软件包之前，我们首先必须安装另一个名为 #strong[JAGS]（“Just Another Gibbs Sampler”的缩写）的软件。该软件适用于Windows和Mac，您可以从#link("https://sourceforge.net/projects/mcmc-jags/files/")[Internet]免费下载。完成之后，我们就可以安装并加载#strong[{rjags}]包了#footnote[从技术上来说，#strong[JAGS]不仅仅是一个计算机程序，也是#strong[{gemtc}]在后台使用的贝叶斯建模的编程语言（你可以在#link("https://people.stat.sc.edu/hansont/stat740/jags_user_manual.pdf")[这里]找到手册）。 JAGS 本身严重依赖 #strong[BUGS]（“使用吉布斯采样的贝叶斯推理”的缩写）语言，该语言自 20 世纪 80 年代末以来就存在@lunn2012bugs[第 2.2.1 章]#h(0pt)。]。

#v(2.0mm)

#r-code("install.packages(\"rjags\")\nlibrary(rjags)")


==== 数据准备

在我们的示例中，我们将再次使用`TherapyFormats` 数据集，我们已经使用该数据集来拟合频率论网络元分析。但是，有必要进行调整稍微调整一下我们的数据结构，以便可以在 #strong[{gemtc}] 中使用。

原始 `TherapyFormats` 数据集包括列 `TE` 和 `seTE`，其中包含标准化平均差和标准误差，如果我们想在 #strong[{gemtc}] 中使用此类相对效应数据，我们必须重新调整数据框，使每一行代表一个单一的结果。此外，我们必须通过在效果大小列中填写`NA`来指定在比较中使用哪个治疗组。我们已将数据集的重塑版本保存为名称`TherapyFormatsGeMTC`#footnote[我们还准备了一个#emph("R")小插图，描述如何将“更宽”#strong[{netmeta}]格式的网络荟萃分析数据转换为相对效果大小数据所需的“更长”格式。 #strong[{gemtc}] 该插图可以在线找到：https://www.protectlab.org/vignettes/reshape-gemtc/]。

#callout("boxinfo", [#strong[“TherapyFormatsGeMTC”数据集]])[
#v(2.0mm)

`TherapyFormatsGeMTC` 数据集是 #strong[{dmetar}] 包的一部分。如果您已安装 #strong[{dmetar}] 并从库中加载它，则运行 `data(TherapyFormatsGeMTC)` 会自动将数据集保存在您的 #emph[R] 环境中。然后数据集就可以使用了。如果您没有安装#strong[{dmetar}]，您可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/TherapyFormatsGeMTC.rda")[Internet]下载数据集作为#emph(".rda")文件，将其保存在您的工作目录中，然后在R Studio窗口中单击它以导入它。
]

`TherapyFormatsGeMTC`数据集实际上是一个包含两个元素的列表，其中一个元素称为`data`。该元素是我们拟合模型所需的数据框。让我们来看看吧。

#r-code("library(dmetar)\ndata(TherapyFormatsGeMTC)\n\nhead(TherapyFormatsGeMTC$data)")

#strong[{gemtc}] 包还要求我们的数据框的列被正确标记。如果我们使用基于连续结果的效应量（例如平均差或标准化平均差），我们的数据集必须包含这些列：

- #strong[`study`]。此列包含我们网络中包含的每项研究的（唯一）标签，相当于 #strong[{netmeta}] 中使用的 `studlab` 列。
- #strong[`treatment`]。此列包含治疗的标签或缩写代码。
- #strong[`diff`]。此列包含为比较而计算的效应大小（例如标准化平均差）。重要的是，`diff` 列包含 `NA`，在比较中使用的参考处理行中缺失。然后，与参考治疗进行比较的治疗行保存为该比较计算的实际效果大小。另请记住，参考类别是按#strong[研究方式]定义的，而不是#strong[按比较方式]定义的。这意味着在多臂研究中，我们仍然只有一种参考治疗方法，可以与所有其他治疗方法进行比较。例如，对于三组研究，我们需要包括两个效应大小：一个用于与参考组相比的第一个治疗，另一个用于与参考组相比的其他治疗。
- #strong[`std.err`]。此列包含效应大小的标准误差。它在参考组中也设置为`NA`，并且仅在与参考组进行比较的治疗行中定义。

请注意，其他数据输入格式也是可能的，例如二进制结果数据。 #strong[{gemtc}] 文档详细介绍了针对不同类型的效果大小数据构建数据集的方式。您可以通过在控制台中运行 `?mtc.model` 来访问它，然后滚动到“详细信息”部分。


==== 网络图

现在我们已经准备好了数据，我们将其输入到 `mtc.network` 函数。这会生成一个 `mtc.network` 类的对象，我们可以将其用于后续建模步骤。因为我们使用预先计算的效果大小数据，所以我们必须使用 `mtc.network` 中的 `data.re` 参数指定我们的数据集。对于原始效应量数据（例如平均值、标准差和样本量），我们将使用 `data.ab` 参数。

可选的 `treatments` 参数可用于为 #strong[{gemtc}] 提供网络中包含的所有处理的实际名称。此信息应在具有 `id` 和 `description` 列的数据框中准备。我们创建了这样一个数据框，并将其保存为`TherapyFormatsGeMTC`中的`treat.codes`：

#r-code("TherapyFormatsGeMTC$treat.codes")

我们使用这个数据框和`TherapyFormatsGeMTC`中的效果大小数据来构建我们的`mtc.network`对象。我们将其保存在名称`network`下。

#r-code("network <- mtc.network(data.re  = TherapyFormatsGeMTC$data,\n                       treatments = TherapyFormatsGeMTC$treat.codes)")

将生成的对象插入到 `summary` 函数中已经为我们提供了一些有关网络的有趣信息。

#r-code("summary(network)")

#r-output("## $Description\n## [1] \"MTC dataset: Network\"\n## \n## $`Studies per treatment`\n## ind grp gsh tel wlc cau ush \n##  62  52  57  11  83  74  26  \n## \n## $`Number of n-arm studies`\n## 2-arm 3-arm \n##   181     1 \n## \n## $`Studies per treatment comparison`\n##     t1  t2 nr\n## 1  ind tel  4\n## 2  ind wlc 18\n## 3  grp ind  7\n## [...]")

我们还可以使用 `plot` 函数来生成网络图。与 #strong[{netmeta}] 包生成的网络一样，边缘厚度与我们用于比较的研究数量相对应。

#v(2.0mm)

#r-code("plot(network, \n     use.description = TRUE) # Use full treatment names")

#fig-block((image("../figures/ch12_ch12-0303_0_unnamed-chunk-393-1.png", width: 55%),), [图 12.14　证据网络图])

#v(2.0mm)

作为替代方案，我们还可以检查是否可以使用 #strong[Fruchterman-Reingold 算法] 创建更好的网络可视化。该算法具有一些固有的随机性，这意味着我们必须设置种子以使结果可重现。

网络图是使用 #strong[{igraph}] 包 @igraph#h(0pt) 创建的。安装并加载此包后，我们还可以使用其他参数来更改绘图的外观。不同样式选项的详细说明可以在在线 #strong[{igraph}] #link("https://igraph.org/r/doc/plot.common.html")[手册] 中找到。

#v(2.0mm)

#r-code("library(igraph)\nset.seed(12345) # set seed for reproducibility\n\nplot(network, \n     use.description = TRUE,            # Use full treatment names\n     vertex.color = \"white\",            # node color\n     vertex.label.color = \"gray10\",     # treatment label color\n     vertex.shape = \"sphere\",           # shape of the node\n     vertex.label.family = \"Helvetica\", # label font\n     vertex.size = 20,                  # size of the node\n     vertex.label.dist = 2,             # distance label-node center\n     vertex.label.cex = 1.5,            # node label size\n     edge.curved = 0.2,                 # edge curvature\n     layout = layout.fruchterman.reingold)")

#fig-block((image("../figures/ch12_ch12-0309_0_unnamed-chunk-395-1.png", width: 55%),), [图 12.15　证据网络图])


==== 模型编译

使用我们的`mtc.network`对象，我们现在可以开始指定和编译我们的模型。 #strong[{gemtc}] 包的伟大之处在于它可以自动执行贝叶斯推理过程的大部分部分，例如通过为模型中的所有参数选择适当的先验分布。

因此，在使用 `mtc.model` 函数编译模型时，我们只需指定几个参数。首先，我们必须指定之前创建的`mtc.network`对象。此外，我们必须通过 `linearModel` 参数来决定是使用随机效应模型还是固定效应模型。鉴于我们之前的频率分析表明存在很大的异质性和不一致（参见The Net Heat Plot），我们将使用`linearModel = "random"`。我们还必须指定要使用的 #strong[马尔可夫链] 的数量。这里 3 到 4 之间的值是合理的，我们采用 `n.chain = 4`。

还有两个附加的可选参数，称为 `likelihood` 和 `link`。这两个参数根据我们使用的效果大小数据的类型而变化，并且除非明确指定，否则由 #strong[{gemtc}] 自动推断。由于我们处理基于连续结果数据（即 SMD）的效应大小，因此我们假设 `"normal"` 可能性以及 `"identity"` 链接。

如果我们使用二元结果度量（例如对数比值比），则适当的可能性和链接将分别为`"binom"`（二项式）和`"logit"`。有关这方面的更多详细信息可以在`mtc.model`的文档中找到。然而，当上一步正确准备数据时，`mtc.model`通常会自动选择正确的设置。

#r-code("# We give our compiled model the name `model`.\nmodel <- mtc.model(network,\n                   likelihood = \"normal\",\n                   link = \"identity\",\n                   linearModel = \"random\",\n                   n.chain = 4)")


==== 马尔可夫链蒙特卡罗采样

现在我们进入分析的关键部分：马尔可夫链蒙特卡罗 (MCMC) 采样。 MCMC 模拟可以估计参数的后验分布，从而生成网络荟萃分析的结果。在此过程中，我们希望实现两个重要的愿望：

- 我们希望马尔可夫链蒙特卡罗模拟的前几次运行（这可能会产生不充分的结果）不会对整个模拟结果产生太大影响。
- 马尔可夫链蒙特卡罗过程应该运行足够长的时间，以便我们获得模型参数的准确估计（即它应该#strong[收敛]）。

为了解决这些问题，我们将马尔可夫链蒙特卡罗算法迭代推断模型结果的次数分为#strong[两个阶段]：首先，我们定义一些#strong[老化]迭代（`n.adapt`），其结果将被丢弃。对于接下来的阶段，我们指定实际模拟迭代的次数（`n.iter`），这些迭代实际上用于估计模型参数。

考虑到我们通常会模拟很多很多迭代，我们还可以指定 `thin` 参数，它允许我们只提取每个 $i$ 次迭代的值。这有助于减少所需的计算机内存。

可以使用`mtc.run`功能进行模拟。在我们的示例中，我们将使用不同的设置执行两次单独的运行，以比较哪一个效果更好。我们必须为函数提供编译后的`model`对象，并指定我们刚才描述的参数。

首先，我们进行仅几次迭代的模拟，然后进行第二次迭代次数较多的模拟。我们将这两个对象分别保存为`mcmc1`和`mcmc2`。请注意，根据网络的大小，模拟可能需要一些时间才能完成。

#v(2.0mm)

#r-code("mcmc1 <- mtc.run(model, n.adapt = 50, n.iter = 1000, thin = 10)\nmcmc2 <- mtc.run(model, n.adapt = 5000, n.iter = 1e5, thin = 10)")


==== 评估模型收敛性 <bayesian-model-convergence>

要查看我们的模拟是否导致算法收敛，并检查哪些设置更可取，我们可以评估 `mcmc1` 和 `mcmc2` 对象的一些输出。一个好的开始是使用 `plot` 函数。这为我们提供了一种“时间序列”，通常称为#strong[跟踪图]，用于所有迭代中的每次治疗比较。在此示例中，我们仅关注个体治疗 (`ind`) 与等待名单控制 (`wlc`) 比较的估计。

#r-code("plot(mcmc1)\nplot(mcmc2)")

#fig-block((image("../figures/ch12_ch12-0329_0_unnamed-chunk-399-1.png", width: 100%), image("../figures/ch12_ch12-0329_1_unnamed-chunk-399-2.png", width: 100%),), [图 12.16　MCMC 后验密度图], cols: 2)

当比较 `mcmc1` 中较早和较晚的迭代时，我们发现时间序列的整体趋势存在轻微的不连续性。当从图的前半部分移动到后半部分时，四个不同链（四条线）的估计在其过程中略有不同。另一方面，在 `mcmc2` 图中，我们看到更快速的上下变化，但没有真正的长期趋势。这首先表明`mcmc2`中的设置更合适#footnote[为了可靠，估计参数的马尔可夫链在模拟过程中应该达到#strong[平稳性]，这意味着所有线随机分散在一个共同的、稳定的平均值周围。当达到这一点时，迹线图中的链通常类似于“肥毛毛毛虫”@lunn2012bugs[第 4.4.1 章]#h(0pt).]。

我们可以通过查看后验效应大小估计的密度图来继续我们的收敛评估。我们看到，虽然 `mcmc1` 的分布仍然与平滑正态分布有所不同，但 `mcmc2` 的结果更接近经典的钟形曲线。

#v(2.0mm)

#fig-block((image("../figures/ch12_ch12-0333_0_unnamed-chunk-400-1.png", width: 100%), image("../figures/ch12_ch12-0333_1_unnamed-chunk-400-2.png", width: 100%),), [图 12.17　MCMC 后验密度图], cols: 2)

评估收敛性的另一个非常有用的方法是#strong[盖尔曼-鲁宾图]。该图显示了所谓的#strong[潜在规模减少因子] (PSRF)，它将每个链内的变化与链之间的变化进行比较，以及两者如何随着时间的推移而发展。在收敛的情况下，PRSF应该随着迭代次数的增加而逐渐缩小到0，并且最终至少应该低于1.05。

要生成此图，我们只需将 `mtc.run` 对象插入到 `gelman.plot` 函数中即可。这是两个模拟的结果（同样仅显示 `ind` 与 `wlc` 比较）。

#v(2.0mm)

#r-code("gelman.plot(mcmc1)\ngelman.plot(mcmc2)")

#fig-block((image("../figures/ch12_ch12-0338_0_unnamed-chunk-402-1.png", width: 100%), image("../figures/ch12_ch12-0338_1_unnamed-chunk-402-2.png", width: 100%),), [图 12.18　Gelman–Rubin 收敛诊断图], cols: 2)

我们还可以使用以下代码直接访问模型的 #strong[总体] PSRF：

#r-code("gelman.diag(mcmc1)$mpsrf")

#r-output("## [1] 1.034131")

#r-code("gelman.diag(mcmc2)$mpsrf")

#r-output("## [1] 1.000351")

我们看到，虽然两次模拟中总体 PRSF 都低于阈值，但 `mcmc2` 中的值要低得多并且非常接近 1。这表明应该使用第二个模型。


==== 评估不一致：Nodesplit 方法

与 #strong[{netmeta}] 包一样，#strong[{gemtc}] 包也为我们提供了一种评估网络模型一致性的方法：#emph[nodesplit] 方法（​​Dias 等人，2010）。此过程背后的想法类似于我们之前描述的网络分割方法（Net Splitting）。为了执行#emph("nodesplit")分析，我们使用`mtc.nodesplit`函数，使用与`mcmc2`中相同的设置。我们将结果保存为`nodesplit`。

请注意，节点分割模型计算可能需要很长时间，甚至长达几个小时，具体取决于网络的复杂程度。

#r-code("nodesplit <- mtc.nodesplit(network, \n                           linearModel = \"random\", \n                           likelihood = \"normal\",\n                           link = \"identity\",\n                           n.adapt = 5000, \n                           n.iter = 1e5, \n                           thin = 10)")

使用`summary`函数，我们可以打印结果。

#r-code("summary(nodesplit)")

#r-output("## Node-splitting analysis of inconsistency\n## ========================================\n## \n##    comparison  p.value CrI                  \n## 1  d.ind.tel   0.62785                      \n## 2  -> direct           0.13 (-0.39, 0.64)   \n## 3  -> indirect         -0.037 (-0.46, 0.38) \n## 4  -> network          0.034 (-0.30, 0.36)  \n## 5  d.ind.wlc   0.87530                      \n## 6  -> direct           1.0 (0.74, 1.3)      \n## 7  -> indirect         0.97 (0.71, 1.2)     \n## 8  -> network          0.98 (0.80, 1.2)     \n## 9  d.ind.grp   0.61380                      \n## 10 -> direct           0.14 (-0.29, 0.57)   \n## 11 -> indirect         0.26 (0.044, 0.48)   \n## 12 -> network          0.24 (0.041, 0.43)   \n## [...]")

函数输出向我们展示了仅使用直接、仅间接和所有可用证据时不同比较的效果的结果。使用直接和间接证据的不同估计表明存在不一致。我们可以通过查看贝叶斯 `p.value` 列来控制这一点。与 $p<$ 0.05 的一次或多次比较是有问题的，因为这表明我们的网络中存在不一致。从输出中，我们看到我们的（随机效应模型）示例中的情况并非如此。

当节点分割方法#strong[确实]在某些估计中显示出不一致时，再次检查#strong[所有]包含的证据以了解设计之间的潜在差异非常重要。例如，比较 A 和 B 的研究可能包括与其他也评估 A 的研究系统不同的人群。

另一种方法是检查当网络中仅包含合理的研究子集时，不一致是否仍然存在。最后，还可以通过运行网络元回归来评估不一致的原因，我们将在稍后介绍。

还可以使用 `plot` 函数为节点分割模型生成森林图。然而，只有当我们首先将nodesplit对象插入`summary`时才会生成森林。

#r-code("plot(summary(nodesplit))")

#fig-block((image("../figures/ch12_ch12-0358_0_nodesplit_forest_sep.png", width: 90%),), [图 12.19　节点拆分一致性检验森林图])


==== 生成网络元分析结果

现在我们已经安装了网络元分析模型，并且确信它是值得信赖的，是时候最终生成结果了。

如前所述，我们在网络荟萃分析中可能想要回答的主要问题是哪种治疗效果最好。要回答这个问题，我们可以先运行`rank.probability`函数。此函数计算治疗成为最佳选项、第二最佳选项、第三最佳选项等的概率。该函数需要我们的 `mcmc2` 对象作为输入，并且我们另外指定 `preferredDirection` 参数。如果较小的（即负的）效应量表明更好的结果，我们将此参数设置为 `-1`。否则，我们使用`1`。

我们将结果保存在名称`rank`下，然后使用所谓的#strong[排名图]将它们可视化。

#r-code("rank <- rank.probability(mcmc2, preferredDirection = -1)\nplot(rank, beside=TRUE)")

#fig-block((image("../figures/ch12_ch12-0364_0_unnamed-chunk-411-1.png", width: 65%),), [图 12.20　治疗排序概率图])

在此图中，我们看到个体治疗 (ind) 可能是我们网络中的最佳治疗选择，因为它的第一个条形（表示第一等级）是最大的。这一发现与频率分析的结果一致，我们发现了相同的模式。

此外，我们还可以使用 `forest` 函数生成结果的森林图。为此，我们首先必须将结果对象放入`relative.effect`函数中，并指定`t1`（参考处理）。我们再次使用照常护理（`"cau"`）作为参考组。然后，我们对结果调用 `forest` 函数来生成绘图。

#r-code("forest(relative.effect(mcmc2, t1 = \"cau\"), \n       use.description = TRUE, # Use long treatment names\n       xlim = c(-1.5, 0.5))")

#fig-block((image("../figures/ch12_ch12-0368_0_unnamed-chunk-413-1.png", width: 80%),), [图 12.21　森林图])

在频率论网络元分析一章中，我们已经将 P 分数作为衡量网络中哪种治疗方法可能最有效的指标。与 P 分数相当的是 #strong[Surface Under the Cumulative Ranking] (SUCRA) 分数，可以这样计算 @salanti2011graphical#h(0pt):

$ "SUCRA"_j = frac(sum_(b=1)^(a-1)"cum"_(j b), a-1) $ <eq-nw16>

其中$j$是某种治疗方法，$a$是所有竞争治疗方法，$b$是$b = 1, 2, …, a-1$最佳治疗方法，$"cum"$表示治疗方法属于$b$最佳治疗方法的#strong[累积概率]。要计算 #emph[R] 中的 SUCRA 分数，我们可以使用 `sucra` 函数。

#callout("boxdmetar", [#strong[“sucra”函数]])[
#v(4.0mm)

`sucra` 函数包含在 #strong[{dmetar}] 包中。一旦 #strong[{dmetar}] 安装并加载到您的计算机上，该功能就可以使用了。如果您#strong[没有]安装#strong[{dmetar}]，请按照以下说明操作：

#v(2.0mm)

+ #link("https://raw.githubusercontent.com/MathiasHarrer/dmetar/master/R/sucra.R")[在线]访问该函数的源代码。
+ 让 #emph[R] 通过将整个源代码复制并粘贴到控制台（R Studio 的左下窗格）中来“学习”该函数，然后按“Enter”。
+ 确保 #strong[{ggplot2}] 包已安装并加载。
]

`sucra` 函数只需要一个 `rank.probability` 对象作为输入，并且我们需要指定较低的值是否表示更好的结果。这可以使用 `lower.is.better` 参数来完成。让我们看看我们得到了什么结果。

#r-code("library(dmetar)\nrank.probability <- rank.probability(mcmc2)\nsucra <- dmetar::sucra(rank.probability, lower.is.better = TRUE)\n\nsucra")

#r-output("##         SUCRA\n## ind 0.9225292\n## tel 0.8516583\n## gsh 0.6451292\n## [...]")

#r-code("plot(sucra)")

#fig-block((image("../figures/ch12_ch12-0383_0_unnamed-chunk-417-1.png", width: 50%),), [图 12.22　SUCRA 累积排序概率曲线])

查看每种治疗的 SUCRA 值，我们再次发现个体治疗可能是最佳选择，其次是电话治疗和引导自助。

通常，我们希望根据我们的模型报告每个治疗比较的效果大小估计。可以使用`relative.effect.table`功能导出治疗效果表。我们将此函数的结果保存在名为 `result` 的对象中，然后可以将其导出为 .csv 文件。

`relative.effect.table` 函数自动创建一个治疗比较矩阵，其中包含估计效果以及每次比较的可信区间。

#r-code("results <- relative.effect.table(mcmc2)\nsave(results, file = \"results.csv\")")


=== 12.3.4　网络元回归

#strong[{gemtc}] 包的一大资产是它允许我们进行#strong[网络元回归]。与传统的元回归（第 8 章）非常相似，我们可以使用此功能来确定特定的研究特征是否影响我们网络中发现的效应大小的大小。它还可以成为检查可能解释不一致的变量的有用工具。

想象一下，我们想要评估一项研究的偏倚风险是否会影响我们的网络荟萃分析的效果。例如，与对照组或替代疗法相比，具有高偏倚风险的研究通常报告的效果可能更高。通过将偏倚风险作为模型的预测因子，我们可以控制这种关联，并评估其对我们结果的影响。

要在 #strong[{gemtc}] 中运行网络元回归，我们必须遵循与之前相似的步骤，当时我们安装了没有协变量的贝叶斯网络元分析模型。首先，我们需要使用 `mtc.network` 设置网络。然而，这一次，我们指定了一个名为 `studies` 的附加参数。该论点需要一个数据框，其中存储每个研究的预测变量信息。 `TherapyFormatsGeMTC`数据集包含一个元素`study.info`，其中包含每项研究的偏倚风险。

让我们快速看一下数据。

#r-code("TherapyFormatsGeMTC$study.info")

#r-output("##                        study rob\n## 1             Campbell, 2000   1\n## 2             Reynolds, 1989   1\n## 3            Carpenter, 1994   0\n## 4             Shrednik, 2000   1\n## [...]")

该数据集包含两列：`study`，我们网络中包含的研究名称和`rob`，其偏倚风险。请注意，研究标签必须与实际效果大小数据集中使用的标签完全相同。 `rob` 变量是虚拟编码的预测变量，其中 `0` 表示低偏差风险，`1` 高偏差风险。使用`study.info`数据框，我们现在可以使用`mtc.network`创建元回归网络。

#r-code("network.mr <- mtc.network(data.re = TherapyFormatsGeMTC$data,\n                          studies = TherapyFormatsGeMTC$study.info,\n                          treatments = TherapyFormatsGeMTC$treat.codes)")

现在，我们必须定义要包含在网络元分析模型中的 #strong[回归量]。这可以通过生成一个包含三个元素的列表对象来完成：

- #strong[`coefficient`]：我们将此元素设置为`"shared"`，因为我们想要估计网络荟萃分析中包含的所有治疗中（高）偏倚风险影响的一个共享系数。
- #strong[`variable`]：这指定了我们要用作预测变量的变量的名称（此处：`"rob"`）。
- #strong[`control`]：我们还必须指定要用作参考组的治疗方法。我们在示例中使用`"cau"`（照常护理）。

#r-code("regressor <- list(coefficient = \"shared\",\n                  variable = \"rob\",\n                  control = \"cau\")")

接下来，我们编译我们的模型。我们为 `mtc.model` 函数提供刚刚生成的网络，将模型的类型设置为 `"regression"`，并为该函数提供刚刚生成的 `regressor` 对象。我们将输出保存在名称`model.mr`下。

#r-code("model.mr <- mtc.model(network.mr,\n                      likelihood = \"normal\",\n                      link = \"identity\",\n                      type = \"regression\",\n                      regressor = regressor)")

完成此步骤后，我们可以使用 `mtc.run` 函数运行模型。我们使用与之前拟合`mcmc2`模型相同的规格。结果保存为`mcmc3`。

#r-code("mcmc3 <- mtc.run(model.mr,\n                 n.adapt = 5000,\n                 n.iter = 1e5,\n                 thin = 10)")

现在，我们可以使用`summary`函数分析结果。

#r-code("summary(mcmc3)")

#r-output("## Results on the Mean Difference scale\n## [...]\n## \n## 1. Empirical mean and standard deviation for each variable,\n##    plus standard error of the mean:\n## \n##              Mean      SD  Naive SE Time-series SE\n## d.ind.cau  0.6992 0.07970 0.0003985      0.0004201\n## d.ind.grp  0.1933 0.10009 0.0005005      0.0005321\n## [...]\n## B         -0.3297 0.13047 0.0006523      0.0010379\n## \n## 2. Quantiles for each variable:\n## \n##                2.5%      25%      50%     75%    97.5%\n## d.ind.cau  0.542044  0.64602  0.69967  0.7529  0.85571\n## d.ind.grp -0.002622  0.12599  0.19353  0.2608  0.38962\n## [...]\n## B         -0.586266 -0.41790 -0.32957 -0.2417 -0.07455\n## \n## [...]\n## -- Regression settings:\n## \n## Regression on \"rob\", shared coefficients, \"cau\" as control\n## Input standardized: x' = (rob - 0.4340659) / 1\n## Estimates at the centering value: rob = 0.4340659")

我们的预测器的结果报告在`B` 旁边。因为我们的预测变量是虚拟编码的，所以`B`的值代表具有#strong[高]偏倚风险的研究的效果。估计值为$b=$ -0.33，当查看第二个表（`Quantiles for each variable`）时，我们看到$b$的95%可信区间范围为-0.59到-0.08。由于可信区间不包括零，我们可以得出结论，偏倚风险确实会影响结果。当偏倚风险较高时 (`rob` = 1)，我们可以预测更高的总体效应（因为在我们的示例中，负效应大小表示“更好”的结果）。

我们可以通过生成两个森林图来进一步探索预测变量的效果：一个用于偏倚风险高时的估计治疗效果，另一个用于偏倚风险低时的估计治疗效果。我们可以使用 `relative.effect` 函数来执行此操作，在其中指定 `covariate` 值。值`covariate = 0`代表低偏倚风险的研究，`covariate = 1`代表高偏倚风险。

#r-code("forest(relative.effect(mcmc3, t1 = \"cau\", covariate = 1),\n       use.description = TRUE, xlim = c(-1.5, 1))\ntitle(\"High Risk of Bias\")\n        \nforest(relative.effect(mcmc3, t1 = \"cau\", covariate = 0),\n       use.description = TRUE, xlim = c(-1.5, 1))\ntitle(\"Low Risk of Bias\")")

#fig-block((image("../figures/ch12_ch12-0413_0_unnamed-chunk-427-1.png", width: 80%),), [图 12.23　森林图])

#fig-block((image("../figures/ch12_ch12-0414_0_unnamed-chunk-428-1.png", width: 80%),), [图 12.24　森林图])

比较森林图，我们可以看到有一个模式。基于高风险偏倚研究的治疗效果通常更高（即更负面）。这与拟合模型中预测器$b$的估计一致。

最后，我们还可以检查我们刚刚生成的网络元回归模型是否比之前的“正常”网络元分析模型更适合数据。为此，我们可以比较#strong[偏差信息标准]（DIC），它相当于频率统计中的 AIC 和 BIC 值。我们可以使用以下代码访问 `mcmc3` 和 `mcmc2` 的 DIC：

#r-code("summary(mcmc3)$DIC\nsummary(mcmc2)$DIC")

我们在输出中看到元回归模型的 DIC 值 (261.19) 低于我们之前未控制偏差风险的模型 (DIC = 323.6)。 DIC 值越低表示拟合越好。基于这一发现，我们可以得出结论，我们的网络元回归模型比没有协变量的模型更适合数据。

#callout("boxinfo", [#strong[延伸阅读]])[
#v(2.0mm)

我们对使用#emph("R")进行网络元分析的简要介绍到此结束。我们描述了网络元分析背后的一般思想、与之相关的假设和一些注意事项、可以进行网络元分析的两种不同的统计方法，以及它们如何在 #emph[R] 中实现。

#v(2.0mm)

我们想强调的是，我们在这里介绍的内容只能被视为粗略的概述。尽管我们已经介绍了一些主要陷阱，但一旦您开始自己的网络元分析，您仍然可能会陷入困境。

#v(2.0mm)

《用于决策的网络元分析》是了解更多关于网络元分析及其如何在实践中应用的优秀资源，由 Dias 和同事 @dias2018network#h(0pt) 编写。本书还提供了几个实践示例，并展示了如何使用开源软件#emph("WinBUGS")运行网络元分析模型。 Efthimiou 等人的开放获取论文中可以找到对网络元分析“最新技术”的更简短（且相当技术性）的概述。 @efthimiou2016getreal#h(0pt)。
]

#align(right)[#text(fill: accent)[■]]


== 12.4　问题与解答

#callout("boxquestion", [#strong[测试您的知识！]])[
#v(4.0mm)

+ 网络荟萃分析何时有用？与标准荟萃分析相比，它们的优势是什么？

#v(-2.0mm)

+ 治疗网络中的直接证据和间接证据有什么区别？如何利用直接证据产生间接证据？

#v(-2.0mm)

+ 网络元分析中传递性假设背后的主要思想是什么？

#v(-2.0mm)

+ 传递性和一致性之间有什么关系？

#v(-2.0mm)

+ 说出两种可用于进行网络荟萃分析的建模方法。其中一个比另一个更好吗？

#v(-2.0mm)

+ 当我们对一项研究（即多臂研究）进行多次比较时，这会导致什么问题？

#v(-2.0mm)

+ 在解读不同治疗的P-或SUCRA评分时我们必须牢记什么？

#v(4.0mm)

#strong[这些问题的答案列于本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda12")[附录A]。]
]


== 12.5　总结

- 网络荟萃分析是联合评估各种治疗或干预措施的#strong[相对有效性]的有用工具。
- 为了估计治疗效果，网络荟萃分析#strong[结合]直接（即观察到的）和间接证据。然而，这是基于#strong[传递性]的假设。当我们可以结合两次比较的直接证据来得出关于第三次比较的有效间接证据时，传递性就得到了满足。
- 及物性的#strong[统计表现]是一致性，其反面是不一致性。当基于直接证据的某些比较的真实效果与基于间接证据的比较的真实效果不一致时，就会出现不一致。
- 一些方法，例如节点分裂或网络热图，可用于#strong[识别]我们网络中的不一致。当发现不一致时，这会威胁到我们整体结果的有效性。在这种情况下，应检查整个网络是否存在可能导致研究/设计之间系统差异的特征。
- 网络元分析可以使用#strong[频率]或#strong[贝叶斯]方法。在实践中，每种方法都有各自的优点，但总体结果通常非常相似。
- 在基于贝叶斯分层模型的网络荟萃分析中，我们还可以添加预测效应大小差异的研究#strong[协变量]。这产生了网络元回归模型。
- SUCRA 或 P 分数等指数可用于检查哪种类型的治疗可能是我们网络中#strong[最有效的]。然而，将不确定性纳入我们的决策过程也很重要。不同处理方法的置信/可信区间经常重叠，这使得不太清楚一种格式是否真正优于所有其他格式。
