#import "../template.typ": *


= 第 4 章　合并效应量 <pooling-es>

#fig-block((image("../figures/ch04_ch04-0002_pooling_es.jpg", width: 100%),), none)

我们已经走过了一段漫长而曲折的道路。幸运的是，现在终于抵达了每项元分析的核心部分：效应量的合并。我们希望你能抵制住直接跳到本章开始阅读的诱惑。在本书中，我们已经讨论了诸多主题，包括研究问题的界定、检索、筛选和提取研究数据的指南，以及如何准备效应量。

充分的准备是做好一项元分析的关键要素，对接下来的各个步骤也大有裨益。我们可以向你保证，你花在前几章上的时间是值得的。

在 #emph[R] 中，有许多包可以用来合并效应量。本章我们将重点介绍 #strong[{meta}] 包中的函数，该包已在 第 2.2 节 中安装。这个包对用户非常友好，只需几行代码就能给出几乎所有重要的元分析结果。在上一章中，我们讲过，效应量会因所关注的结局不同而呈现不同的“类型”。#strong[{meta}] 包为每一种效应量指标都提供了专门的元分析函数，而且这些函数的结构几乎完全相同。

因此，一旦我们对 #strong[{meta}] 包的工作原理有了基本了解，无论关注的是哪种效应量，编写元分析代码都会变得十分简单。本章将介绍 #strong[{meta}] 包的总体结构。当然，我们还会通过实际操作示例，更深入地探索该包的元分析函数。

#strong[{meta}] 包允许我们对效应量合并方式的诸多细节进行调整。正如前文所述，元分析存在许多“研究者自由度”。在可以采用的统计技术和方法上，我们有无数种选择，而一种方法是否优于另一种，往往取决于具体情境。

因此，在开始用 #emph[R] 进行分析之前，我们必须先对元分析的统计假设及其背后的数学原理有一个基本了解。同样重要的是，我们还将讨论元分析背后的“思想”。在统计学中，这种“思想”体现为一个#strong[模型]，我们将看看元分析模型究竟是什么样子。

正如我们将看到的，元分析的性质要求我们立即做出一个根本性的决定：我们必须假定#strong[固定效应模型]或#strong[随机效应模型]二者之一。要明智地判断这两种模型（连同其他分析设定）在何种情境下更为适用，就需要了解元分析合并背后的概念。


== 4.1　固定效应模型与随机效应模型 <fem-rem>

在具体设定元分析模型之前，我们首先应当弄清楚统计模型究竟是什么。统计学中充满了“模型”，你很可能在此前的语境中已经听过这个词。例如“线性模型”、“广义线性模型”、“混合模型”、“高斯加性模型”、“结构方程模型”，等等。

模型在统计学中无处不在，这恰恰表明了这一概念的重要性。无论以何种形式，模型都构成了我们统计工具箱中几乎所有部分的基础。$t$ 检验、方差分析（ANOVA）和回归的背后都有一个模型。每一个假设检验都有其对应的统计模型。

在定义统计模型时，我们从已经获得的信息出发。从字面意义上讲，这正是我们的#strong[数据]#footnote["Data" 一词源自拉丁语 #strong[datum]，意为“被给予的事物”。]。在元分析中，数据是纳入研究中所观测到的效应量。我们的模型用于描述这些观测数据得以产生的过程。

数据被视为某个#strong[黑箱]的产物，而我们的模型旨在阐明黑箱内部究竟发生了什么。

#fig-block((image("../figures/ch04_ch04-0015_0_model_concept_sep.png", width: 50%),), [图 4.1　效应量与标准误关系的概念示意图])

通常来说，统计模型就像一种特殊类型的#strong[理论]。模型试图解释产生我们所观测数据的机制，尤其是当这些机制本身无法被直接观测时。它们是#strong[对生活的模仿]，用数学公式以理想化的方式描述我们周围世界中的种种过程。

模型的这种解释性特征深深植根于现代统计学之中，元分析也不例外。将模型视为解释载体的这种观念，是一种统计“文化”的标志——正如 Breiman @breiman2001statistical#h(0pt) 的著名估计所言，98% 的统计学家都信奉这一文化。

通过设定一个统计模型，我们试图为数据背后的“现实”找到一个近似的表达。我们想要一个数学公式，它能解释如何基于各研究的观测结果，找出所有研究背后共同的#strong[真实]效应量。正如我们在第 1.1 节中所学到的，元分析的最终目标之一，就是找到一个能刻画研究#strong[整体]的数值，尽管各研究观测到的效应量各不相同。因此，元分析模型必须解释：既然只有一个总体效应，为什么各研究的观测结果会有差异，以及差异有多大。

有两个模型正是试图回答这个问题：#strong[固定效应模型]和#strong[随机效应模型]。尽管两者基于不同的假设，但它们之间仍存在紧密的联系，我们很快就会看到。


=== 4.1.1　固定效应模型 <fem>

固定效应模型假设所有效应量都来自同一个同质总体。该模型认为，所有研究共享#strong[同一个]真实效应量。这一真实效应就是我们在元分析中想要计算的总体效应量，记为 $θ$。

根据固定效应模型，研究 $k$ 的观测效应量 $hat(θ)_k$ 之所以偏离 $θ$，唯一的原因就是其抽样误差 $ε_k$。固定效应模型告诉我们，产生各研究不同效应量的过程——即“黑箱”中的内容——其实很简单：所有研究都是同一个真实效应量的估计量。然而，由于每个研究只能从无限大的研究总体中抽取或大或小的样本，其结果都带有抽样误差。正是这种抽样误差导致观测效应偏离总体真实效应。

我们可以用如下方式描述这种关系 @borenstein2011introduction[第 11 章]#h(0pt)：

$ hat(θ)_k = θ + ε_k $ <eq-pes1>

细心的读者可能会觉得，这个公式与第 3.1 节中的公式出奇地相似。你的感觉没有错。在前一个公式中，我们定义了：某个研究 $k$ 的观测效应量 $hat(θ)_k$ 是该研究真实效应量 $θ_k$ 的估计量，并带有该研究的抽样误差 $ε_k$。

前一个公式与固定效应模型的公式之间只有一个细微却颇具启发性的差别。在固定效应模型的公式中，真实效应量不是用 $θ_k$ 表示，而是用 $θ$ 表示；下标 $k$ 被省略了。

此前，我们只对#strong[单个]研究的真实效应量 $k$ 做出了论断。固定效应模型则更进一步。它告诉我们，如果我们求得了研究 $k$ 的真实效应量，那么这一效应量不仅对 $k$ 本身成立，而且对元分析中的#strong[所有]研究都成立。#strong[单个研究]的真实效应量 $θ_k$ 与#strong[总体]的合并效应量 $θ$ 是#strong[完全相同]的。

#callout("boxinfo", [提示])[
#strong[固定效应模型背后的思想]是：观察到的效应量可能因研究而异，但这仅仅是抽样误差所致。实际上，它们的真实效应量#strong[全都相同]：是固定不变的。因此，固定效应模型有时也被称为#strong[“等效应”]模型或#strong[“共同效应”]模型。#footnote[#strong[{metafor}] 包使用的是“等效应模型”（equal effects model）这一术语，而 #strong[{meta}] 包则使用“共同效应模型”（common effect model）。]
]

固定效应模型的公式告诉我们，观察到的效应量 $θ_k$ 之所以会偏离真实的总体效应，只有一个原因：抽样误差 $ε_k$。在 第 3.1 节 中，我们已经讨论过抽样误差与研究的样本量之间存在关联。在其他条件相同的情况下，样本量越大，抽样误差就越小。我们还了解到，抽样误差在数值上可以用#strong[标准误]来表示，而标准误同样会随着样本量的增大而变小。

尽管我们并不知道各研究的真实总体效应量，但我们可以利用这种关系，尽可能得到真实总体效应 $hat(θ)$ 的最佳估计。我们知道，较小的标准误对应着较小的抽样误差；因此，标准误较小的研究对真实总体效应的估计应当优于标准误较大的研究。

我们可以通过模拟来说明这一点。使用我们之前使用过的`rnorm`函数，我们模拟了一系列研究，其中真实的总体效果是$θ = 0$。我们采取了几个样本，但改变了样本大小，以便“观察到的”效应之间的标准误差有所不同。模拟结果可以在图 4.2中找到。

#fig-block((image("../figures/ch04_ch04-0033_0_funnel1-1.png", width: 50%),), [图 4.2　效应量与标准误之间的关系。])

模拟的结果显示出一种有趣的模式。可以看到，抽样误差较小的效应量紧密地聚集在真实效应量 $θ = 0$ 周围。随着 y 轴#footnote[在绘图之前，我们对标准误进行了对数变换，以便更容易看出这一模式。]上标准误的增大，效应量的#strong[离散程度]越来越大，观察到的效应也越来越偏离真实效应。

这种行为可以通过固定效应模型的公式来预测。我们知道，标准误较小的研究其抽样误差也较小，因此它们对总体效应量的估计更有可能接近真实值。

我们已经看到，虽然所有观测到的效应量都是真实效应的估计量，但其中有些比另一些更好。因此，在元分析中合并效应时，我们应当给#strong[精度]更高（即标准误更小）的效应量赋予更大的#strong[权重]。如果我们想在固定效应模型下计算合并效应量，只需使用所有研究的#strong[加权平均值]即可。

要计算每个研究 $k$ 的权重 $w_k$，我们可以使用标准误，将其平方即可得到每个效应量的#strong[方差] $s^2_k$。由于方差越#strong[低]表示精度越高，因此使用方差的#strong[倒数]来确定每个研究的权重。

$ w_k = frac(1, s^2_k) $ <eq-pes2>

一旦知道了权重，我们就可以计算加权平均值，即对真实合并效应 $hat(θ)$ 的估计。我们只需将每个研究的效应量 $hat(θ)_k$ 与其对应的权重 $w_k$ 相乘，将元分析中所有研究 $K$ 的结果求和，再除以所有单个权重之和即可。

$ hat(θ) = frac(sum^(K)_(k=1) hat(θ)_k w_k, sum^(K)_(k=1) w_k) $ <eq-pes3>

这种方法是元分析中计算平均效应最常用的方法。由于我们使用了方差的倒数，它通常被称为#strong[逆方差加权]，或简称为#strong[逆方差元分析]。

对于二元效应量数据，还有其他计算加权平均值的方法，包括 #strong[Mantel-Haenszel]、#strong[Peto] 或 Bakbergenuly @bakbergenuly2020methods#h(0pt) 的样本量加权方法。我们将在Risk & Odds Ratios中讨论这些方法。

#strong[{meta}] 包让固定效应元分析变得非常容易。不过在此之前，让我们先在 #emph[R] 中“手动”尝试一下逆方差合并。在本例中，我们将使用 `SuicidePrevention` 数据集，它已经在 第 2.4 节 中导入过了。

#callout("boxdmetar", [#strong[“SuicidePrevention” 数据集]])[
`SuicidePrevention` 数据集也直接包含在 #strong[{dmetar}] 包中。如果你已经安装了 #strong[{dmetar}] 并从库中加载了它，运行 `data(SuicidePrevention)` 就会自动将该数据集保存到你的 #emph[R] 环境中。此时数据集就可以使用了。如果你没有安装 #strong[{dmetar}]，可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/suicideprevention.rda")[互联网]下载该数据集的 #emph[.rda] 文件，将其保存到你的工作目录中，然后在 RStudio 窗口中点击该文件即可将其导入。
]

`SuicidePrevention` 数据集包含原始效果大小数据，这意味着我们必须首先计算效果大小。在此示例中，我们计算小样本调整标准化均差 (Hedges' $g$)。为此，我们使用 #strong[{esc}] 包 (Between-Group Standardized Mean Difference) 中的 `esc_mean_sd` 函数。

该函数还有一个额外的参数 `es.type`，通过该参数我们可以指定进行小样本校正（即将其设置为 `es.type = "g"`；第 3.4.1 节）。

自 #emph[R] 4.2.1 版发布以来，我们还需要把对 `esc_mean_sd` 的调用嵌入 `pmap_dfr` 函数中，以便为数据集中的每一行计算标准化均数差：

#r-code("# Load dmetar, esc and tidyverse (for pipe)\nlibrary(dmetar)\nlibrary(esc)\nlibrary(tidyverse)\n\n# Load data set from dmetar\ndata(SuicidePrevention)\n\n# Calculate Hedges' g and the Standard Error\n# - We save the study names in \"study\".\n# - We use the pmap_dfr function to calculate the effect size\n#   for each row.\nSP_calc <- pmap_dfr(SuicidePrevention, \n                    function(mean.e, sd.e, n.e, mean.c,\n                             sd.c, n.c, author, ...){\n                      esc_mean_sd(grp1m = mean.e,\n                                  grp1sd = sd.e,\n                                  grp1n = n.e,\n                                  grp2m = mean.c,\n                                  grp2sd = sd.c,\n                                  grp2n = n.c,\n                                  study = author,\n                                  es.type = \"g\") %>% \n                        as.data.frame()}) \n\n# Let us catch a glimpse of the data\n# The data set contains Hedges' g (\"es\") and standard error (\"se\")\nglimpse(SP_calc)")

#r-output("## Rows: 9\n## Columns: 9\n## $ study       <chr> \"Berry et al.\", \"DeVries et …\n## $ es          <dbl> -0.14279447, -0.60770928, -0…\n## $ weight      <dbl> 46.09784, 34.77314, 14.97625…\n## $ sample.size <dbl> 185, 146, 60, 129, 100, 220,…\n## $ se          <dbl> 0.1472854, 0.1695813, 0.2584…\n## $ var         <dbl> 0.02169299, 0.02875783, 0.06…\n## $ ci.lo       <dbl> -0.4314686, -0.9400826, -0.6…\n## $ ci.hi       <dbl> 0.145879624, -0.275335960, 0…\n## $ measure     <chr> \"g\", \"g\", \"g\", \"g\", \"g\", \"g\"…")

接下来，我们利用这些结果来套用固定效应模型的公式：

#r-code("# Calculate the inverse variance-weights for each study\nSP_calc$w <- 1/SP_calc$se^2\n\n# Then, we use the weights to calculate the pooled effect\npooled_effect <- sum(SP_calc$w*SP_calc$es)/sum(SP_calc$w)\npooled_effect")

#r-output("## [1] -0.2311121")

计算结果表明，在假定固定效应模型的情况下，合并效应量为 $g ≈$ -0.23。


=== 4.1.2　随机效应模型 <rem>

正如我们所看到的，固定效应模型是对元分析数据的产生过程以及效应如何合并进行概念化的一种方式。然而，重要的问题在于：这种方法能否充分反映现实？

固定效应模型假定，我们纳入的所有研究都属于一个同质的总体，且观察效应之间出现差异的唯一原因是研究的抽样误差。如果计算每项研究的效应量时不存在抽样误差，那么所有真实效应量将完全相同。

只要对这一观点稍作现实检验，我们就会发现，在许多实际应用中，固定效应模型的假设可能过于简单化了。元分析中的研究总是完全同质，这根本不现实。研究之间往往存在差异，哪怕只是细微的差异。所关注的结局可能采用了不同的测量方式。也许治疗的类型并不完全相同，或者治疗的强度和时长有所不同。研究的目标人群可能并非完全一致，所使用的对照组之间也可能存在差异。

你的元分析中的研究很可能不只是在其中一个方面存在差异，而是同时在多个方面存在差异。如果事实如此，我们可以预期各研究的真实效应之间存在相当大的研究间#strong[异质性]。

这一切都使固定效应模型的有效性受到质疑。例如，如果一些研究采用了不同类型的治疗，那么其中一种形式比另一种更有效，这似乎再正常不过了。若假设这些差异只是研究抽样误差所产生的噪声，那就过于牵强了。

恰恰相反，研究的#strong[真实]效应量之间之所以存在#strong[实际]差异，其原因可能数不胜数。随机效应模型正是为了应对这一问题。它为我们提供了一个通常能更好地反映数据背后现实的模型。

在随机效应模型中，我们想要解释的是这样一个事实：与从单一同质总体中抽取的情况相比，效应量表现出更大的方差 @hedges1998fixed#h(0pt)。因此，我们假设各研究的效应并非仅仅因抽样误差而偏离，而是还存在#strong[另一种]方差来源。

这一额外的方差成分源于这样一个事实：研究并非来自同一个单一总体。相反，每项研究都被视为从由多个总体组成的“宇宙”中进行的一次独立抽取。

#callout("boxinfo", [提示])[
随机效应模型假设真实效应量并非只有一个，而是存在一个真实效应量的#strong[分布]。因此，随机效应模型的目标不是估计所有研究共有的那一个真实效应量，而是估计真实效应#strong[分布]的#strong[均值]。
]

下面我们来看看随机效应模型如何用公式来表达。与固定效应模型类似，随机效应模型首先假设：观察到的效应量 $hat(θ)_k$ 是该研究真实效应量 $θ_k$ 的一个估计量，并受抽样误差 $ε_k$ 的影响：

$ hat(θ)_k = θ_k + ε_k $ <eq-pes4>

我们使用 $θ_k$ 而非 $θ$，这一事实本身就已经指向了一个重要的区别。随机效应模型仅假设 $θ_k$ 是#strong[单个]研究 $k$ 的真实效应量。该模型规定还存在第二种误差来源，记作 $ζ_k$。这第二种误差来源源于这样一个事实：即便是研究 $k$ 的真实效应量 $θ_k$，也只是一个统摄全部真实效应量的分布的一部分，而该分布的均值为 $μ$。

$ θ_k = μ + ζ_k $ <eq-pes5>

随机效应模型告诉我们，在我们的黑箱 @thompson2001multilevel#h(0pt) 内部发生着两个具有层次之分的进程：研究的观测效应量会因抽样误差而偏离其真实值；但即便是真实效应量，也只是从真实效应的总体中随机抽取的一个值，该总体的均值 $μ$ 正是我们想要作为元分析合并效应来估计的对象。

通过将第二个公式代入第一个公式（即将$θ_k$替换为第二个公式中的定义），我们可以用一行@borenstein2011introduction[第 12 章]#h(0pt)来表达随机效应模型：

$ hat(θ)_k = μ + ζ_k + ε_k $ <eq-pes6>

这个公式清楚地表明，我们的观测效应量之所以会偏离合并效应 $μ$，是由于 $ζ_k$ 和 $ε_k$ 这两个误差项所致。这一关系在 图 4.3 中得到了可视化呈现。

随机效应模型的一个关键假设是：$ζ_k$ 的大小与 $k$ #strong[相互独立]。换言之，我们假设没有任何依据能够#strong[先验地]表明某项研究中的 $ζ_k$ 会高于另一项研究。我们预先假定 $ζ_k$ 的大小是偶然的产物，而且仅仅是偶然的产物。

这就是所谓的随机效应模型的#strong[可交换性]假设 @higgins2009re#h(0pt)；@lunn2012bugs[第 10.1 章]#h(0pt)。所有真实效应量都被假定为可交换的，也就是说，在看到数据之前，我们没有任何依据可以判断某项研究 $k$ 中的 $ζ_k$ 会有多大。

#callout("boxinfo", [#strong[我该使用哪种模型？]])[
#v(2.0mm)

在实践中，要找到一组完全同质的研究是非常罕见的。即使我们遵循最佳实践，并试图通过 PICO（第 1.4.1 节）尽可能精确地界定分析的范围，情况也是如此。

#v(4.0mm)

因此，在医学和社会科学等许多领域中，惯例是#strong[始终]使用随机效应模型，因为实际上几乎总能预期到一定程度的研究间异质性。只有当我们未能检测到任何研究间异质性（我们将在 第 5 章 中讨论具体做法）#strong[并且]有非常充分的理由假定真实效应是固定的时候，才可以使用固定效应模型。例如，当仅考虑对某项研究的精确重复时，或者当我们对一项大型研究的各个子集进行元分析时，情况可能就是如此。不用说，这种情况很少见，固定效应模型在“现实应用”中的使用也相当罕见。

#v(4.0mm)

尽管通常先验地使用随机效应模型，但这种方法并非毫无争议。在计算荟萃分析@schwarzer2015meta[第 2.3 章]#h(0pt)的整体效果时，随机效应模型更关注小型研究。然而，小型研究尤其常常充满偏见（参见第 9.2.1 节）。这就是为什么有些人认为固定效应模型（有时）更可取@poole1999random#h(0pt)；@furukawa2003low#h(0pt)。 Stanley、Doucouliagos 和 Ioannidis @stanley2022beyond#h(0pt) 提出了类似的观点，并认为在某些学科中，应该使用所谓的“无限制加权最小二乘”（UWLS）模型来代替随机效应模型。
]

#fig-block((image("../figures/ch04_ch04-0083_0_rem_sep2.png", width: 60%),), [图 4.3　随机效应模型参数的示意图。])


==== 研究间异质性的估计量 <tau-estimators>

随机效应模型带来的挑战在于，我们必须将误差 $ζ_k$ 考虑在内。为此，我们需要估计真实效应量分布的#strong[方差]。这一方差被称为 $τ^2$，即 #strong[tau 平方]。一旦知道了 $τ^2$ 的值，我们就可以在确定每个效应量的逆方差权重时将研究间异质性纳入其中。

因此，在随机效应模型中，我们要为每个观测值计算一个经过调整的#strong[随机效应权重] $w^*_k$。公式如下：

$ w^*_k = frac(1, s^2_k+τ^2) $ <eq-pes7>

利用这些调整后的随机效应权重，我们随后使用逆方差法计算合并效应量，就像在固定效应模型中所做的那样：

$ hat(θ) = frac(sum^(K)_(k=1) hat(θ)_k w^*_k, sum^(K)_(k=1) w^*_k) $ <eq-pes8>

估计 $τ^2$ 的方法有多种，其中大多数过于复杂，难以手工完成。不过幸运的是，这些估计量已在 #strong[{meta}] 包的函数中实现，该包会自动为我们完成计算。下面列出了最常用的估计量，以及它们在 #strong[{meta}] 中被引用时所用的代码：

- #strong[DerSimonian-Laird]（`"DL"`）估计量 @dersimonian1986meta#h(0pt)。
- #strong[限制最大似然] (`"REML"`) 或 #strong[最大似然] (`"ML"`) 过程@viechtbauer2005bias#h(0pt)。
- #strong[Paule-Mandel] (`"PM"`) 程序@paule1982consensus#h(0pt)。
- #strong[经验贝叶斯] (`"EB"`) 过程@sidik2019note#h(0pt)，实际上与 Paule-Mandel 方法相同。
- #strong[Sidik-Jonkman]（`"SJ"`）估计量@sidik2005simple#h(0pt)。

这是一个正在进行的研究问题，这些估计器中的哪一个对于不同类型的数据表现最好。其中一种方法是否优于另一种通常取决于参数，例如研究数量$k$、每项研究中的参与者数量$n$、不同研究之间的$n$差异以及$τ^2$有多大。多项研究分析了这些不同场景 @veroniki2016methods#h(0pt)；@viechtbauer2005bias#h(0pt)；@sidik2007comparison#h(0pt)；@langan2019comparison#h(0pt) 下 $τ^2$ 估计量的偏差。

可以说，最常用的估计器是 DerSimonian 和 Laird 的估计器。估计器是在元分析人员过去常用的软件中实现的，例如#strong[RevMan]（由 Cochrane 开发的程序）或#strong[综合元分析]。它也曾经是 #strong[{meta}]#footnote[在较新版本的 #strong[{meta}] 中使用的默认估计器，现在使用限制最大似然 (`"REML"`) 估计器作为默认值。]。由于这一历史遗留问题，人们经常发现研究论文中“使用随机效应模型”与使用 DerSimonian-Laird 估计器同义。

然而，人们发现该估计量可能存在偏差，特别是当研究数量较少且异质性较高时@hartung1999alternative#h(0pt)；@hartung2001refined#h(0pt)；@hartung2001tests#h(0pt)；@follmann1999valid#h(0pt)；@makambi2004effect#h(0pt)。这是一个很大的问题，因为荟萃分析的研究很少且异质性很高，这是很常见的。

在一篇概述论文中，Veroniki 和同事@veroniki2016methods#h(0pt) 审查了各种 $τ^2$ 估计量的稳健性证据。他们推荐对二元和连续效应大小数据使用 Paule-Mandel 方法，并对连续结果使用限制最大似然估计。受限最大似然估计器也是 #strong[{metafor}] 包使用的默认方法。 Langan 及其同事最近进行的一项模拟研究

@langan2019comparison#h(0pt) 得出了类似的结果，但发现当研究的样本量变化很大时，Paule-Mandel 估计量可能不是最优的。 Bakbergenuly 及其同事@bakbergenuly2020methods#h(0pt) 的另一项研究发现，Paule-Mandel 估计量非常适合，特别是当研究数量较少时。 Sidik-Jonkman 估计器，也称为 #strong[模型误差方差方法]，仅在 $τ^2$ 非常大 @sidik2007comparison#h(0pt) 时才非常适合。

#callout("boxinfo", [#strong[我应该使用哪种估计量？]])[
#v(2.0mm)

关于究竟应该使用哪种估计量，并没有铁定的规则。在许多情况下，各种估计量所产生的结果只会存在细微差异，因此你不必#strong[过于]担心这个问题。

#v(4.0mm)

拿不准的时候，你随时可以用不同的 $τ^2$ 估计量重新运行分析，看看结果解读是否会因此改变。以下是一些尝试性的指南，供你在自己的元分析中参考：

+ 对于基于连续型结局数据的效应量，可以首先使用限制性最大似然估计量作为起点。
+ 对于二分类效应量数据，只要样本量不存在极端差异，Paule-Mandel 估计量就是一个很好的首选。
+ 当你有非常充分的理由相信样本中的效应异质性非常大，并且避免假阳性具有很高的优先级时，可以使用 Sidik-Jonkman 估计量。
+ 如果你希望他人能够在 #emph[R] 之外尽可能精确地复现你的结果，那么 DerSimonian-Laird 估计量是首选方法。

#v(2.0mm)
]

总体而言，$τ^2$ 的估计量可分为两大类。其中一些，例如 DerSimonian-Laird 估计量和 Sidik-Jonkman 估计量，基于#strong[闭式表达式]，也就是说它们可以直接通过公式计算。

(限制性)最大似然估计量、Paule-Mandel 估计量和经验贝叶斯估计量则通过#strong[迭代算法]求出 $τ^2$ 的最优值。因此，后一类估计量有时计算结果所需的时间会稍长一些。不过，在大多数实际应用中，这些时间差异充其量也微乎其微。


==== Knapp-Hartung 调整 <knapp-hartung>

除了我们选择 $τ^2$ 估计器之外，我们还必须决定是否要应用所谓的 Knapp-Hartung 调整#footnote[这种方法也称为“Hartung-Knapp 调整”或“Hartung-Knapp-Sidik-Jonkman”（HKSJ）方法。] @knapp2003improved#h(0pt)；@sidik2002simple#h(0pt)。这些调整会影响我们汇总效应大小$hat(θ)$的标准误差（以及置信区间）的计算方式。

Knapp-Hartung 调整试图控制我们对研究间异质性估计的不确定性。虽然汇总效应的显着性检验通常假设呈正态分布（所谓的 #strong[Wald 型]检验），但 Knapp-Hartung 方法基于 $t$ 分布。 Knapp-Hartung 调整只能用于随机效应模型，并且通常会导致合并效应的置信区间变得稍大。

#callout("boxreport", [#strong[报告荟萃分析中使用的模型类型]])[
#v(2.0mm)

强烈建议指定您在荟萃分析报告的方法部分中使用的模型类型。这里有一个例子：

#block(width: 90%, inset: (left: 1.1em), stroke: (left: 1.3pt + luma(150)), above: 0.5em, below: 0.5em, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.76em)
  #emph[“由于我们预期研究间存在相当大的异质性，因此使用随机效应模型来汇集效应大小。限制最大似然估计器（Viechtbauer，2005）用于计算异质性方差$τ^2$。我们使用Knapp-Hartung调整（Knapp＆Hartung，2003）来计算汇总周围的置信区间效果。”]
]
]

应用 Knapp-Hartung 调整通常是明智的。几项研究@inthout2014hartung#h(0pt)；@langan2019comparison#h(0pt)表明，这些调整可以减少误报的机会，特别是当研究数量较少时。

然而，纳普-哈通平差的使用并非没有争议。例如，Wiksten 和同事 @wiksten2016hartung#h(0pt) 认为，当效果非常均匀时，该方法在（很少）情况下可能会导致反保守的结果。


== 4.2　#emph[R] 中的效果大小池化 <pooling-es-r>

是时候将我们学到的知识付诸实践了。在本章的其余部分中，我们将探讨如何直接在 #emph[R] 中运行不同效应大小的荟萃分析。我们将用来执行此操作的 #strong[{meta}] 包具有特殊的结构。它包含多个荟萃分析函数，每个函数都专注于一种类型的效应量数据。有一组参数可以在所有这些函数中以相同的方式指定；例如，如果我们想应用固定效应或随机效应模型，或者应该使用哪个 $τ^2$ 估计器。除此之外，还有#strong[特定于函数的]参数，这些参数允许我们调整仅与特定类型的数据相关的元分析的细节。

图 4.4 提供了 #strong[{meta}] 结构的概述。为了确定使用哪个函数，我们首先必须明确我们想要合成什么样的效应量数据。最基本的区别是#strong[原始]和#strong[预先计算的]效果大小数据之间的区别。当我们拥有计算存储在数据框中的所需效果大小所需的所有必要信息但尚未计算实际效果大小时，我们会说“原始”数据。我们之前使用的`SuicidePrevention`数据集包含原始数据：两组的均值、标准差和样本量，需要计算标准化均值差。

另一方面，当效应量数据已经包含每项研究的最终效应量以及标准误差时，我们将效应量数据称为“预先计算的”。如果我们想使用效果度量的校正版本（例如 Hedges 的$g$、第 3.4.1 节），则必须在开始池化之前将此校正应用于预先计算的效果大小数据。

#fig-block((image("../figures/ch04_ch04-0126_0_meta_flow_sep.png", width: 100%),), [图 4.4　荟萃分析功能的概念概述。])

如果可能，最好在我们的荟萃分析中使用原始数据。这使得其他人更容易理解我们如何计算效应大小并复制结果。然而，在实践中使用原始数据通常是不可能的，因为研究经常以不同的方式报告结果（第 3.5.1 节）。

这让我们别无选择，只能立即预先计算每项研究所需的效果大小，以便所有研究都具有相同的格式。本书“有用工具”部分中的第 17 章提供了一些公式，可以帮助您将报告的效果大小转换为所需的指标。

预先计算效应大小的选择函数是`metagen`。它的名字代表通用逆方差荟萃分析。如果我们将 `metagen` 与二进制数据（例如比例、风险比、优势比）一起使用，正如我们在 第 3.3.2 节 中所述，重要的是在使用函数之前对效应大小进行对数转换。

当我们可以使用原始效应量数据时，#strong[{meta}] 为每种效应量类型都提供了专门的函数。对于均数、（标准化）均数差和相关系数，我们可以分别使用 `metamean`、`metacont` 和 `metacor` 函数。我们可以使用 `metarate`、`metaprop` 和 `metainc` 函数来合并（发病）率、比例和发病率比。当我们处理风险比或比值比时，则可以使用 `metabin` 函数。

#strong[{meta}] 中所有的元分析函数都遵循相同的结构。我们需要向这些函数提供（原始或预先计算好的）效应量数据，以及用于控制分析具体细节的其他参数。每个函数中都可以指定以下六个核心参数：

- #strong[`studlab`]。该参数将每个效应量与一个#strong[研究标签]相关联。如果我们的数据集中存储了研究的名称或作者，只需指定相应列的名称即可（例如 `studlab = author`）。
- #strong[`sm`]。该参数控制#strong[汇总测度]（summary measure），即我们想在元分析中使用的效应量指标。对于使用原始效应量数据的函数来说，这一选项尤为重要。#strong[{meta}] 包使用代码来表示不同的效应量格式，例如 `"SMD"` 或 `"OR"`。各函数可用的汇总测度并不相同，我们将在接下来的章节中针对每种情况讨论最常见的选项。
- #strong[`fixed`]。我们需要为该参数提供一个逻辑值（`TRUE` 或 `FALSE`），以指示是否应计算固定效应模型的元分析#footnote[在 #strong[{meta}] 的旧版本（5.0-0 之前）中，该参数名为 `comb.fixed`。]。
- #strong[`random`]。类似地，该参数控制是否应使用随机效应模型。如果 `comb.fixed` 和 `comb.random` 都被设置为 `TRUE`，则会同时计算并显示两种模型#footnote[在 #strong[{meta}] 的旧版本（5.0-0 之前）中，该参数名为 `comb.random`。]。
- #strong[`method.tau`]。该参数定义了 $τ^2$ 估计器。所有函数都使用我们在前一章中介绍过的不同估计器的代码（例如，对于 DerSimonian-Laird 方法：`method.tau = "DL"`）。
- #strong[`method.random.ci`]。该参数控制使用随机效应模型时置信区间的计算方式。当设置 `method.random.ci = "HK"` 时，将应用 Knapp–Hartung 校正。在 #strong[{meta}] 的旧版本中，这一功能是通过将 `hakn` 参数设置为 `TRUE` 来控制的。在大多数情况下，建议使用 Knapp–Hartung 校正（见 Knapp-Hartung Adjustments）。
- #strong[`data`]。在该参数中，我们向 #strong[{meta}] 提供元分析数据集的名称。
- #strong[`title`]（#strong[非必需]）。该参数接受一个字符串，用于指定分析的名称。虽然不必为该参数提供输入，但它有助于我们之后识别该分析。

还有一些其他参数，我们将在后面的章节中了解。在本指南中，我们无法逐一讨论 #strong[{meta}] 函数的#strong[所有]参数：这些参数超过 100 个。

所幸，这些参数中的大多数很少用到，或者设有合理的默认值。如有疑问，你随时可以在 #emph[R] 控制台中运行函数名，并在其前面加上问号（例如 `?metagen`），这样就会打开该函数的文档。

#callout("boxinfo", [#strong[默认参数与位置匹配]])[
#v(2.0mm)

对于 #emph[R] 初学者来说，了解函数中的#strong[默认参数]和#strong[基于位置的匹配]通常很有帮助。

#v(2.0mm)

默认参数由函数的编写者指定。它们将函数参数设为一个预定义的值，除非我们明确提供不同的值，否则该值会被自动使用。在 #strong[{meta}] 中，许多（但并非全部）参数都有默认值。

#v(2.0mm)

默认值显示在函数文档的“用法”（usage）部分。如果函数为某个参数定义了默认值，那么除非我们对默认行为不满意，否则无需在函数调用中包含该参数。

#v(2.0mm)

#strong[没有]默认值的参数则始终需要在函数调用中加以指定。#strong[{meta}] 包提供了一个名为 `gs` 的便捷函数，我们可以用它来查看某个特定参数所使用的默认值。例如，试着运行 `gs("method.tau")`。如果没有默认值，`gs` 将返回 `NULL`。

#v(2.0mm)

关于 #emph[R] 函数还有一个有趣的细节：位置匹配。通常，我们在函数调用中必须写出参数的名称及其取值。但通过位置匹配，我们可以省略参数的名称，只需输入参数的取值即可。只要我们在函数调用中按照该参数在文档中出现的#strong[位置]来指定它，就可以这样做。

以 `sqrt` 函数为例。完整写出该函数的调用形式应为 `sqrt(x = 4)`。不过，由于我们知道 `x` 这个数字是第一个参数，因此只需输入 `sqrt(4)`，就能得到相同的结果。
]


=== 4.2.1　预先计算的效应量数据 <pre-calculated-es>

让我们从 `metagen` 开始我们的元分析函数之旅。正如前面所学，该函数可用于预先计算好的效应量数据。在第一个例子中，我们将使用该函数对 `ThirdWave` 数据集进行元分析。

该数据集包含的研究考察了所谓“第三浪潮”心理疗法对大学生感知压力的影响。对于每项研究，均计算了后测时干预组与对照组之间的标准化均数差，并进行了小样本校正。因此，本元分析所用的效应量指标是 Hedges' $g$。让我们来看看这些数据。

#callout("boxdmetar", [#strong[“ThirdWave” 数据集]])[
#v(2.0mm)

`ThirdWave` 数据集直接包含在 #strong[{dmetar}] 包中。如果你已经安装了 #strong[{dmetar}] 并从库中加载了它，运行 `data(ThirdWave)` 就会自动将该数据集保存到你的 #emph[R] 环境中，之后即可直接使用。如果你没有安装 #strong[{dmetar}]，可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/thirdwave.rda")[互联网]下载该数据集的 #emph[.rda] 文件，将其保存到你的工作目录中，然后在 RStudio 窗口中点击该文件将其导入。
]

#r-code("library(tidyverse) # needed for 'glimpse'\nlibrary(dmetar)\nlibrary(meta)\n\ndata(ThirdWave)\nglimpse(ThirdWave)")

我们看到数据集有八列，其中最重要的是`Author`、`TE`和`seTE`。 `TE`列包含每个研究的$g$值，`seTE`是$g$的标准误。其他列代表描述每项研究所属的亚组类别的变量。这些变量目前不相关。

现在，我们可以开始思考想要进行哪种类型的元分析了。观察这些亚组列可以发现，各研究至少在偏倚风险、对照组、干预时长、干预类型和实施方式等方面存在差异。

这清楚地表明，可以预期会存在一定的研究间异质性，而且假定所有研究都具有同一个固定的真实效应也是没有意义的。因此，我们可以采用随机效应模型进行合并。鉴于限制性最大似然（`"REML"`）估计量在连续型结局数据中表现稳健，本例中我们选择该估计量。我们还将使用 Knapp–Hartung 校正，以降低出现假阳性结果的风险。

既然这些基本问题已经确定下来，我们调用 `metagen` 时的参数设定就变得相当简单直接了。在使用该函数时，有两个函数特有的参数是必须指定的：

- #strong[`TE`]：数据集中包含已计算效应量的那一列的名称。
- #strong[`seTE`]：存储效应量标准误的那一列的名称。

其余参数都是我们在上一章已经介绍过的 #strong[{meta}] 通用参数。由于本分析处理的是标准化均数差，我们还要指定 `sm = "SMD"`。不过在本例中，这一设定并不会对结果产生实际影响，因为各研究的效应量已经计算完毕。它只是让函数在输出中将效应量标注为 SMD 而已。

至此，我们已掌握了首次调用 `metagen` 所需的全部信息。我们将把该函数的结果存储在一个名为 `m.gen` 的对象中。

#r-code("m.gen <- metagen(TE = TE,\n                 seTE = seTE,\n                 studlab = Author,\n                 data = ThirdWave,\n                 sm = \"SMD\",\n                 fixed = FALSE,\n                 random = TRUE,\n                 method.tau = \"REML\",\n                 method.random.ci = \"HK\",\n                 title = \"Third Wave Psychotherapies\")")

现在，我们的 `m.gen` 对象已经包含了全部元分析结果。要获得一个概览，一个简便的方法是使用 `summary` 函数#footnote[在 #strong[{meta}] 的旧版本（5.0-0 之前的版本）中，无需使用 `summary` 即可打印出这一概览，只需在 #emph[R] 控制台中直接调用新建的元分析对象即可。]。

#r-code("summary(m.gen)")

#r-output("## Review:     Third Wave Psychotherapies\n##                       SMD            95%-CI %W(random)\n## Call et al.        0.7091 [ 0.1979; 1.2203]        5.0\n## Cavanagh et al.    0.3549 [-0.0300; 0.7397]        6.3\n## DanitzOrsillo      1.7912 [ 1.1139; 2.4685]        3.8\n## de Vibe et al.     0.1825 [-0.0484; 0.4133]        7.9\n## Frazier et al.     0.4219 [ 0.1380; 0.7057]        7.3\n## Frogeli et al.     0.6300 [ 0.2458; 1.0142]        6.3\n## Gallego et al.     0.7249 [ 0.2846; 1.1652]        5.7\n## Hazlett-Steve…     0.5287 [ 0.1162; 0.9412]        6.0\n## Hintz et al.       0.2840 [-0.0453; 0.6133]        6.9\n## Kang et al.        1.2751 [ 0.6142; 1.9360]        3.9\n## Kuhlmann et al.    0.1036 [-0.2781; 0.4853]        6.3\n## Lever Taylor…      0.3884 [-0.0639; 0.8407]        5.6\n## Phang et al.       0.5407 [ 0.0619; 1.0196]        5.3\n## Rasanen et al.     0.4262 [-0.0794; 0.9317]        5.1\n## Ratanasiripong     0.5154 [-0.1731; 1.2039]        3.7\n## Shapiro et al.     1.4797 [ 0.8618; 2.0977]        4.2\n## Song & Lindquist   0.6126 [ 0.1683; 1.0569]        5.7\n## Warnecke et al.    0.6000 [ 0.1120; 1.0880]        5.2\n## \n## Number of studies combined: k = 18\n## \n##                         SMD           95%-CI    t  p-value\n## Random effects model 0.5771 [0.3782; 0.7760] 6.12 < 0.0001\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.0820 [0.0295; 0.3533]; tau = 0.2863 [0.1717; 0.5944];\n##  I^2 = 62.6% [37.9%; 77.5%]; H = 1.64 [1.27; 2.11]\n## \n## Test of heterogeneity:\n##      Q d.f. p-value\n##  45.50   17  0.0002\n## \n## Details on meta-analytical method:\n## - Inverse variance method\n## - Restricted maximum-likelihood estimator for tau^2\n## - Q-profile method for confidence interval of tau^2 and tau\n## - Hartung-Knapp adjustment for random effects model")

这是我们使用 #emph[R] 进行的第一次荟萃分析的结果。有很多内容需要解压，因此让我们逐步查看输出。

- 输出的第一部分包含各个研究及其效应大小和置信区间。由于效果是预先计算好的，因此这里没有太多新内容。 `%W(random)` 列包含随机效应模型赋予每项研究的权重（以百分比表示）。我们可以看到，在我们的荟萃分析中，de Vibe 的研究权重最大，占 7.9%。 Ratanasiripong 的研究权重最小。看看这项研究的置信区间，我们就可以明白为什么会出现这种情况。汇总效应周围的 CI 非常宽，这意味着标准误差非常高，因此该研究的效应大小估计不是很精确。
- 此外，输出还告诉我们荟萃分析中的研究总数。我们看到 $K=$ 18 项研究被合并。
- 下一节为我们提供核心结果：汇集效应大小。我们看到估计值为 $g ≈$ 0.58，95% 置信区间范围为 $g ≈$ 0.38 到 0.78。我们还收到了确定效应大小是否显着的测试结果。情况就是这样（$p<$0.001）。重要的是，我们还看到了相关的检验统计量，用 `t` 表示。这是因为我们应用了 Knapp-Hartung 调整，该调整基于 $t$ 分布。
- 在下面，我们看到了有关研究间异质性的结果。我们将在后面的章节中了解更多关于这里显示的一些结果，所以让我们只关注$τ^2$。在 `tau^2` 旁边，我们看到真实效应方差的估计：$τ^2$ = 0.08。我们看到`tau^2`的置信区间不包括零（0.03--0.35），这意味着$τ^2$显着大于零。所有这些都表明我们的数据中存在研究间异质性，并且随机效应模型是一个不错的选择。
- 最后一部分提供了元分析的详细信息。可以看到，效应采用逆方差法进行合并，使用了限制性最大似然估计量，并应用了 Knapp–Hartung 校正。

我们也可以直接访问存储在 `m.gen` 中的信息。#strong[{meta}] 生成的元分析结果默认存储了大量对象，查看文档中的 “value” 部分即可了解它们的含义。我们可以使用 `$` 运算符来打印分析中的特定结果。例如，合并效应就存储在 `TE.random` 中。

#r-code("m.gen$TE.random")

即使我们指定了 `fixed = FALSE`，#strong[{meta}] 的函数在内部也总会同时计算固定效应模型的结果。因此，我们也可以获取基于固定效应模型的合并效应。

#r-code("m.gen$TE.fixed")

可以看到，该估计值与随机效应模型的结果相差较大。

当我们想调整分析的某些细节时，`update` 函数会很有用。该函数需要以 #strong[{meta}] 对象作为输入，并指定我们想要修改的参数。假设我们想检验：如果使用 Paule-Mandel 估计量而非限制性最大似然估计量，结果是否会有实质性差异。可以使用以下代码来实现：

#r-code("m.gen_update <- update(m.gen, method.tau = \"PM\")\n\n# Get pooled effect\nm.gen_update$TE.random\n\n# Get tau^2 estimate\nm.gen_update$tau2")

可以看到，虽然合并效应相差不大，但 Paule-Mandel 估计量给出的 $τ^2$ 近似值会稍大一些。

最后，把结果保存下来以备后用总是很有帮助。使用 `save` 函数，可以轻松地将 #strong[{meta}] 生成的对象保存为 #emph[.rda]（#emph[R] 数据）文件。

#r-code("save(m.gen, file = \"path/to/my/meta-analysis.rda\") # example path")


=== 4.2.2　（标准化）均数差 <pooling-smd>

以两组均数和标准差形式呈现的原始效应量数据，可以使用 `metacont` 进行合并。该函数既可用于标准化的组间均数差，也可用于未标准化的组间均数差。通过指定 `sm = "SMD"` 或 `sm = "MD"`，即可分别得到这两种效应量。除此之外，我们还需要提供该函数特有的七个参数：

- #strong[`n.e`]：处理组/实验组的观测数。
- #strong[`mean.e`]：处理组/实验组的均数。
- #strong[`sd.e`]：处理组/实验组的标准差。
- #strong[`n.c`]：对照组的观测数。
- #strong[`mean.c`]：对照组的均数。
- #strong[`sd.c`]：对照组的标准差。
- #strong[`method.smd`]。这仅在 `sm = "SMD"` 时相关。 `metacont` 函数允许我们计算三种不同类型的标准化均值差。当我们设置`method.smd = "Cohen"`时，未校正的标准化平均差（Cohen的$d$）用作效应大小度量。另外两个选项是 `"Hedges"`（默认且推荐），用于计算 Hedges 的 $g$ 和 `"Glass"`，用于计算 Glass 的 $Δ$ (#emph[delta])。 Glass' $Δ$ 使用对照组标准差而不是合并标准差来标准化均值差。当有多个治疗组时，有时会在初步研究中使用这种效应大小，但通常不是荟萃分析的首选指标。

对于我们的示例分析，我们将回收在 第 2.4 节 和 第 4.1.1 节 中使用过的 `SuicidePrevention` 数据集。我们样本中的所有研究并非完全相同，因此使用随机效应模型是有必要的。我们还将再次使用 Knapp-Hartung 调整，以及 $τ^2$ 的限制最大似然估计器。我们告诉 `metacont` 纠正小样本偏差，生成 Hedges 的 $g$ 作为效应大小指标。结果保存在我们命名为`m.cont`的对象中。

总的来说，我们的代码如下：

#r-code("# Make sure meta and dmetar are already loaded\nlibrary(meta)\nlibrary(dmetar)\nlibrary(meta)\n\n# Load dataset from dmetar (or download and open manually)\ndata(SuicidePrevention)\n\n# Use metcont to pool results.\nm.cont <- metacont(n.e = n.e,\n                   mean.e = mean.e,\n                   sd.e = sd.e,\n                   n.c = n.c,\n                   mean.c = mean.c,\n                   sd.c = sd.c,\n                   studlab = author,\n                   data = SuicidePrevention,\n                   sm = \"SMD\",\n                   method.smd = \"Hedges\",\n                   fixed = FALSE,\n                   random = TRUE,\n                   method.tau = \"REML\",\n                   method.random.ci = \"HK\",\n                   title = \"Suicide Prevention\")")

让我们来看看结果如何：

#r-code("summary(m.cont)")

查看输出并将其与我们在第 4.2.1 节中收到的输出进行比较，我们已经看到了#strong[{meta}]最伟大的资产之一。尽管`metagen`和`metacont`是需要不同数据类型的不同函数，但输出的结构看起来几乎相同。这使得解释结果变得非常容易。我们看到，根据随机效应模型的汇总效应为 $g=$ -0.23，95% 置信区间范围为 -0.09 到 -0.37。效果显着（$p=$0.006）。

我们看到效应量带有负号。在我们的元分析背景下，这代表了一个良好的结果，因为这意味着治疗组中的自杀意念低于对照组。为了让他人更清楚地理解这一点，我们也可以统一反转效应量的符号（例如改写为 $g=$ 0.23），这样正效应量就始终代表“积极”的结果。

限制最大似然法估计研究间异质性方差为 $τ^2$ = 0.004。查看`tau^2`，我们看到置信区间包括零，这意味着真实效应大小的方差不会显着大于零。

在详细信息部分可以看到，Hedges' $g$ 被用作效应量指标——正如我们所要求的那样。


=== 4.2.3　二分类结局


==== 风险比与比值比 <pooling-or-rr>

`metabin` 函数可用于合并基于二分类数据的效应量，尤其是风险比和比值比。在开始使用该函数之前，我们先要讨论一下基于这类效应量的元分析的一些特殊性。

我们可以使用在 第 4.1.1 节 和 Estimators of the Between-Study Heterogeneity 中介绍过的通用逆方差法来合并二分类效应量。我们需要计算对数比值比或风险比，以及每个效应的标准误，然后便可以利用效应量方差的倒数来确定合并时的权重。

然而，对于二分类结局数据而言，这种方法并非最优 @higgins2019cochrane[第 10.4.1 章]#h(0pt)。当我们处理#strong[稀疏]数据时，即某研究的事件数或总样本量很小，计算得到的标准误可能并不是该二分类效应量精度的良好估计量。


==== Mantel-Haenszel 法 <mantel-haenszel>

因此，#strong[Mantel-Haenszel] 法 @mantel1959statistical#h(0pt)；@robins1986general#h(0pt) 有时被用作替代方法，来计算基于二分类结局数据的研究的（固定效应）权重。它也是 `metabin` 中默认采用的方法。该方法利用治疗组和对照组中事件与非事件的数量来确定一项研究的权重。根据我们要计算的是风险比还是比值比，有着不同的公式。

#v(8.0mm)

#strong[风险比：]

$ w_k = frac((a_k+b_k) c_k, n_k) $ <eq-pes9>

#strong[比值比：]

$ w_k = frac(b_k c_k, n_k) $ <eq-pes10>

在公式中，我们使用与 Risk Ratio 中相同的记号：$a_k$ 为治疗组的事件数，$c_k$ 为对照组的事件数，$b_k$ 为治疗组的非事件数，$d_k$ 为对照组的非事件数，$n_k$ 为总样本量。


==== Peto 法

第二种方法是 #strong[Peto] 方法 @yusuf1985beta#h(0pt)。从本质上讲，该方法基于我们已然了解的逆方差原理。不过，它使用了一种特殊的效应量，即 #strong[Peto 比值比]，我们将其记为 $hat(ψ)_k$。

要计算 $hat(ψ)_k$，我们需要知道 $O_k$，即治疗组中观察到的事件数，并计算 $E_k$，即治疗组中#strong[期望]的病例数。然后将差值 $O_k-E_k$ 除以 $O_k$ 与 $E_k$ 之差的方差 $V_k$，从而得到 $hat(ψ)_k$ 经对数转换后的形式。沿用与之前相同的单元格记号，计算 $E_k$、$O_k$ 和 $V_k$ 的公式如下：

$ O_k = a_k $ <eq-pes11>

$ E_k = frac((a_k+b_k)(a_k+c_k), a_k+b_k+c_k+d_k) $ <eq-pes12>

#v(4.0mm)

$ V_k = frac((a_k+b_k)(c_k+d_k)(a_k+c_k)(b_k+d_k), (a_k+b_k+c_k+d_k)^2(a_k+b_k+c_k+d_k-1)) $ <eq-pes13>

#v(4.0mm)

$ log hat(ψ)_k = frac(O_k-E_k, V_k) $ <eq-pes14>

在合并效应量时，$log hat(ψ)_k$ 的方差的倒数即被用作权重#footnote[对数 Peto 比值比 $log hat(ψ)_k$ 的方差定义为 $"SE"_(log hat(ψ)_k)^2 = hat("Var")(log hat(ψ)_k)=V_k^(-1)$，因此使用 Peto 方法时的合并权重定义为 $w^("(Peto)")_k=hat("Var")(log hat(ψ)_k)^(-1)$。]。


==== Bakbergenuly 样本量法

最近，Bakbergenuly 等人 @bakbergenuly2020methods#h(0pt) 提出了另一种方法，其中效应的权重仅由研究的样本量决定，并且他们证明这种方法可能优于 Mantel 和 Haenszel 的方法。我们将其称为#strong[样本量法]。这种方法的公式相当简单。我们只需要知道治疗组与对照组的样本量 $n_("treat"_k)$ 和 $n_("control"_k)$。

$ w_k = frac(n_("treat"_k)n_("control"_k), n_("treat"_k) + n_("control"_k)) $ <eq-pes15>

当我们在`metabin`中实现这种池化方法时，固定效应和随机效应模型的权重和整体效果将是相同的，因为在这两种情况下样本量都将用作权重。只有合并效应的$p$值和置信区间会有所不同。

#callout("boxinfo", [#strong[我应该使用哪种合并方法？]])[
#v(4.0mm)

在 Risk Ratio 中，我们已经详细讨论过#strong[零单元格]和#strong[连续性校正]的问题。当存在零单元格时，Peto 方法和样本量法都无需任何修正即可使用；而在使用 Mantel-Haenszel 方法时，通常会给零单元格加上 0.5。这也是 `metabin` 中的默认行为。

然而，连续性校正的使用已不被推荐 @efthimiou2018practical#h(0pt)，因为它们可能导致有偏的结果。只有当某个特定单元格在#strong[所有]纳入的研究中均为零时，Mantel-Haenszel 方法才#strong[真正]需要连续性校正，而这种情况很少出现。因此，通常建议通过在 `metabin` 中设置 `MH.exact = TRUE`，来使用不带连续性校正的#strong[精确] Mantel-Haenszel 方法。

#v(4.0mm)

Peto 方法也有其局限性。首先，它只能用于比值比。此外，模拟研究还表明，该方法只有在满足以下条件时才能表现良好：（1）处理组与对照组的观测数相近；（2）所观测的事件较为罕见（\<1%）；（3）处理效应不过大 @bradburn2007much#h(0pt)；@j2004add#h(0pt)。

最后，Bakbergenuly 样本量法是一种相当新的方法，这意味着对它的研究不如另外两种方法充分。

#v(2.0mm)

总而言之，在大多数情况下，最好遵循 Cochrane 的一般性评估 @higgins2019cochrane[第 10.4 章]#h(0pt)，使用 Mantel-Haenszel 方法（不进行连续性校正）。当所需的效应量指标是比值比，且预期所关注的事件较为罕见时，可以使用 Peto 方法。

同样需要记住的是，这些替代方法主要与#strong[固定效应模型]相关。使用随机效应模型得到的合并估计本质上仍将基于（通用的）逆方差法。例如，即使在 `metabin` 中指定了 Mantel-Haenszel 方法，合并效应仍是使用我们在 Estimators of the Between-Study Heterogeneity 中讨论过的同一种加权方法推导得出的。对于 Peto 方法，则会使用 Peto 对数比值比的方差来应用逆方差法。
]


==== 在 #emph[R] 中合并二分类效应量 <ppoolbin>

`metabin` 中有八个重要的函数专有参数：

- #strong[`event.e`]：处理组/实验组中的事件数。
- #strong[`n.e`]：处理组/实验组中的观测数。
- #strong[`event.c`]：对照组中的事件数。
- #strong[`n.c`]：对照组中的观测数。
- #strong[`method`]：要使用的合并方法。可以是 `"Inverse"`（通用逆方差合并法）、`"MH"`（Mantel-Haenszel 法；默认方法，也是固定效应模型的推荐方法）、`"Peto"`（Peto 法），或 `"SSW"`（Bakbergenuly 样本量法；仅当 `sm = "OR"` 时）。
- #strong[`sm`]：要计算的汇总测度（即效应量指标）。我们可以使用 `"RR"` 来计算风险比，使用 `"OR"` 来计算比值比。
- #strong[`incr`]：为零格子进行连续性校正时所加入的增量。如果我们指定 `incr = 0.5`，则会加入 0.5 的增量。如果设置 `incr = "TACC"`，则会采用处理组连续性校正法（参见 Risk Ratio）。如前所述，通常建议省略该参数，不进行连续性校正。
- #strong[`MH.exact`]：当 `method = "MH"` 时，我们可以将该参数设置为 `TRUE`，表示我们不希望在 Mantel-Haenszel 法中使用连续性校正。

在下面的实操示例中，我们将使用 `DepressionMortality` 数据集。该数据集基于 Cuijpers 和 Smit 的一项元分析 @cuijpers2002excess#h(0pt)，该研究考察了罹患抑郁症对全因死亡率的影响。数据集包含患抑郁症与未患抑郁症的人数，以及数年后两组中各自的死亡人数。

#callout("boxdmetar", [#strong[“DepressionMortality” 数据集]])[
#v(2.0mm)

`DepressionMortality` 数据集直接包含在 #strong[{dmetar}] 包中。如果你已经安装了 #strong[{dmetar}]，并在库中加载了它，那么运行 `data(DepressionMortality)` 就会自动将该数据集保存到你的 #emph[R] 环境中，之后即可直接使用。如果你没有安装 #strong[{dmetar}]，可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/depressionmortality.rda")[互联网]上以 #emph[.rda] 文件的格式下载该数据集，将其保存到你的工作目录中，然后在 RStudio 窗口中点击该文件即可将其导入。
]

我们先来看一看这个数据集：

#r-code("library(dmetar)\nlibrary(tidyverse)\nlibrary(meta)\n\ndata(DepressionMortality)\nglimpse(DepressionMortality)")

在本例中，我们将计算风险比作为效应大小指标，正如 Cuijpers 和 Smit 所做的那样。我们将使用随机效应池模型，并且由于我们正在处理二进制结果数据，因此我们将使用 Paule-Mandel 估计器来计算 $τ^2$。

查看数据，我们发现不同研究的样本量差异很大，在这种情况下，Paule-Mandel 方法可能会略有偏差（参见Estimators of the Between-Study Heterogeneity）。记住这一点，我们还可以尝试另一个 $τ^2$ 估计器作为敏感性分析，以检查结果是否有很大差异。

数据集不包含零单元，因此我们不必担心连续性校正，并且可以立即使用精确的Mantel-Haenszel方法。我们将荟萃分析结果保存在名为 `m.bin` 的对象中。

#r-code("m.bin <- metabin(event.e = event.e, \n                 n.e = n.e,\n                 event.c = event.c,\n                 n.c = n.c,\n                 studlab = author,\n                 data = DepressionMortality,\n                 sm = \"RR\",\n                 method = \"MH\",\n                 MH.exact = TRUE,\n                 fixed = TRUE,\n                 random = TRUE,\n                 method.tau = \"PM\",\n                 method.random.ci = \"HK\",\n                 title = \"Depression and Mortality\")\nsummary(m.bin)")

#r-output("## Review:     Depression and Mortality\n## \n##                           RR            95%-CI %W(common) %W(random)\n## Aaroma et al., 1994   2.0998 [1.4128;  3.1208]        4.6        6.0\n## Black et al., 1998    1.7512 [1.3139;  2.3341]       11.6        6.6\n## Bruce et al., 1989    2.5183 [1.0785;  5.8802]        0.8        3.7\n## Bruce et al., 1994    1.1605 [0.8560;  1.5733]        9.0        6.5\n## Enzell et al., 1984   1.8285 [1.2853;  2.6014]        6.8        6.3\n## Fredman et al., 1989  0.3971 [0.0566;  2.7861]        1.0        1.2\n## Murphy et al., 1987   1.7640 [1.2644;  2.4610]        5.2        6.4\n## Penninx et al., 1999  1.4647 [0.9361;  2.2919]        4.1        5.8\n## Pulska et al., 1998   1.9436 [1.3441;  2.8107]        3.1        6.2\n## Roberts et al., 1990  2.3010 [1.9206;  2.7567]       23.7        7.0\n## Saz et al., 1999      2.1837 [1.5533;  3.0700]        5.5        6.3\n## Sharma et al., 1998   2.0500 [1.0744;  3.9114]        2.5        4.7\n## Takeida et al., 1997  6.9784 [4.1303; 11.7902]        1.5        5.3\n## Takeida et al., 1999  5.8124 [3.8816;  8.7035]        3.3        6.0\n## Thomas et al., 1992   1.3303 [0.7780;  2.2745]        4.0        5.3\n## Thomas et al., 1992   1.7722 [1.1073;  2.8363]        4.1        5.6\n## Weissman et al., 1986 1.2500 [0.6678;  2.3398]        2.7        4.8\n## Zheng et al., 1997    1.9803 [1.4001;  2.8011]        6.4        6.3\n## \n## Number of studies: k = 18\n## Number of observations: o = 94770 (o.e = 4514, o.c = 90256)\n## Number of events: e = 5439\n## \n##                          RR           95%-CI   z|t  p-value\n## Common effect model  2.0634 [1.8909; 2.2516] 16.26 < 0.0001\n## Random effects model 2.0217 [1.5786; 2.5892]  6.00 < 0.0001\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.1865 [0.0739; 0.5568]; tau = 0.4319 [0.2718; 0.7462]\n##  I^2 = 77.2% [64.3%; 85.4%]; H = 2.09 [1.67; 2.62]\n## \n## Test of heterogeneity:\n##      Q d.f.  p-value\n##  74.49   17 < 0.0001\n## \n## Details on meta-analytical method:\n## - Mantel-Haenszel method (common effect model)\n## - Inverse variance method (random effects model)\n## - Paule-Mandel estimator for tau^2\n## - Q-Profile method for confidence interval of tau^2 and tau\n## - Hartung-Knapp adjustment for random effects model (df = 17)")

我们可以看到，基于随机效应模型得到的合并效应量为 RR $=$ 2.02。合并效应显著（$p<$ 0.001），表明罹患抑郁会使死亡风险翻倍。可以看到，我们对研究间异质性方差的估计为 $τ^2 ≈$ 0.19。使用固定效应模型得到的效应为 RR $=$ 2.06，与随机效应模型的结果非常接近。

$τ^2$ 的置信区间不包括零，表明研究之间存在显着的异质性。最后，查看输出的详细信息部分可以发现，`metabin` 函数按照预期使用了 Mantel-Haenszel 方法在固定效应模型中进行池化。

正如上面所宣布的，让我们看看用于估计$τ^2$的方法是否对结果有影响。使用 `update` 函数，我们重新运行分析，但这次使用受限最大似然估计器。

#r-code("m.bin_update <- update(m.bin, method.tau = \"REML\")")

现在，让我们通过查看 `TE.random` 再次看看合并效应。这里需要记住，二分类结局的元分析实际上是用效应量的对数转换形式来进行的。在呈现结果时，`metabin` 只是为了方便我们，才将效应量指标重新转换回原始形式。如果我们查看元分析对象中的元素，这一步并不会执行。

要重新转换对数转换后的效果大小，我们必须对该值进行#strong[取幂]。求幂可以看作是对数转换数据的“拮抗剂”，可以在#emph("R")中使用`exp`函数#footnote[一般来说，求幂是一个包含两个变量$b$和$x$的运算。当$x$取幂时，我们计算$b$（底数）的$x$（指数）次方：$b^x$。最常见的是，$b$ 被定义为欧拉数$e ≈$ 2.718）。使用 $e^x$ 创建一个 #strong[指数函数] $exp(x)$，可用于将某些对数转换值 $x$ 重新转换回其原始比例。此操作也称为#strong[“取反日志”]。]。让我们将其付诸实践。

#r-code("exp(m.bin_update$TE.random)")

我们可以看到，使用限制性极大似然估计量得到的合并效应几乎完全相同。现在，让我们看看 $τ^2$ 的估计值：

#r-code("m.bin_update$tau2")

该值存在一定偏差，但还不至于让我们对最初结果的有效性产生怀疑。

如果我们当初决定合并比值比，对 `metabin` 的调用看起来会完全一样。唯一需要修改的是 `sm` 参数，需将其设置为 `"OR"`。与其再把整个函数调用写一遍，我们可以再次使用 `update` 函数来计算合并 OR。

#r-code("m.bin_or <- update(m.bin, sm = \"OR\")\nm.bin_or")

#r-output("## Review:     Depression and Mortality\n##\n## [...]\n## \n## Number of studies combined: k = 18\n## \n##                          OR           95%-CI   z|t  p-value\n## Common effect model  2.3249 [2.0950; 2.5801] 15.88 < 0.0001\n## Random effects model 2.2901 [1.7512; 2.9949]  6.52 < 0.0001\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.2032 [0.0744; 0.6314]; tau = 0.4508 [0.2728; 0.7946]\n##  I^2 = 72.9% [56.7%; 83.0%]; H = 1.92 [1.52; 2.43]\n## \n## Test of heterogeneity:\n##      Q d.f.  p-value\n##  62.73   17 < 0.0001\n## \n## Details on meta-analytical method:\n## - Mantel-Haenszel method (common effect model)\n## - Inverse variance method (random effects model)\n## - Paule-Mandel estimator for tau^2\n## - Q-Profile method for confidence interval of tau^2 and tau\n## - Hartung-Knapp adjustment for random effects model (df = 17)")

在输出中，我们看到使用优势比的汇总效应为 OR = 2.29。


==== 汇集预先计算的二元效应大小 <m-gen-bin>

有时不可能提取计算每项研究中的风险或比值比所需的原始效应量数据。例如，一项主要研究可能会报告比值比，但不会报告该效应大小所基于的数据。如果作者没有向我们提供原始数据，这可能需要我们根据预先计算的效应量数据进行荟萃分析。正如我们所知，我们可以用来执行此操作的函数是`metagen`。

在处理二进制结果数据时，如果除了使用预先计算的效果大小数据之外没有其他选择，我们应该小心。 `metagen` 函数始终使用逆方差方法来池化效应大小（即使对于固定效应模型），并且不能使用更好的选项（例如 Mantel-Haenszel 方法）。然而，如果其他一切都失败了，它仍然是一个可行的选择。

使用`DepressionMortality` 数据集，让我们模拟我们正在处理预先计算的效应量荟萃分析。我们可以提取`m.bin`中的`TE`和`seTE`对象来得到每个研究的效应大小和标准误。我们将此信息保存在 `DepressionMortality` 数据集中。

#r-code("DepressionMortality$TE <- m.bin$TE\nDepressionMortality$seTE <- m.bin$seTE")

现在，假设我们有一个效应，我们知道其置信区间的下限和上限，但不知道标准误。为了模拟这种情景，我们将：(1) 将研究 7（Murphy 等，1987）的标准误定义为缺失（即将其值设为 `NA`）；(2) 在数据集中定义两个新的空列 `lower` 和 `upper`；(3) 用研究 7 中“报告的”置信区间的对数转换值填充 `lower` 和 `upper`。

#r-code("# Set seTE of study 7 to NA\nDepressionMortality$seTE[7] <- NA\n\n# Create empty columns 'lower' and 'upper'\nDepressionMortality[,\"lower\"] <- NA\nDepressionMortality[,\"upper\"] <- NA\n\n# Fill in values for 'lower' and 'upper' in study 7\n# As always, binary effect sizes need to be log-transformed\nDepressionMortality$lower[7] <- log(1.26)\nDepressionMortality$upper[7] <- log(2.46)")

现在让我们看看我们刚刚创建的数据。

#r-code("DepressionMortality[,c(\"author\", \"TE\", \"seTE\", \"lower\", \"upper\")]")

#r-output("##                   author      TE    seTE  lower  upper\n## 1    Aaroma et al., 1994  0.7418 0.20217     NA     NA\n## 2     Black et al., 1998  0.5603 0.14659     NA     NA\n## 3     Bruce et al., 1989  0.9235 0.43266     NA     NA\n## 4     Bruce et al., 1994  0.1488 0.15526     NA     NA\n## 5    Enzell et al., 1984  0.6035 0.17986     NA     NA\n## 6   Fredman et al., 1989 -0.9236 0.99403     NA     NA\n## 7    Murphy et al., 1987  0.5675      NA 0.2311 0.9001\n## 8   Penninx et al., 1999  0.3816 0.22842     NA     NA\n## [...]")

在实践中，遇到这样的数据集并不少见。对大多数研究而言，我们或许能够计算出对数风险比，但对另外少数几项研究，我们通常掌握的唯一信息只有（经过对数变换的）风险比及其置信区间。

幸运的是，`metagen` 使我们能够合并这样的数据。我们只需将包含置信区间下限和上限的列名提供给 `lower` 和 `upper` 参数即可。当标准误不可用时，`metagen` 函数会利用这些信息对效应进行加权。我们的函数调用如下所示：

#r-code("m.gen_bin <- metagen(TE = TE,\n                     seTE = seTE,\n                     lower = lower,\n                     upper = upper,\n                     studlab = author,\n                     data = DepressionMortality,\n                     sm = \"RR\",\n                     method.tau = \"PM\",\n                     fixed = FALSE,\n                     random = TRUE,\n                     title = \"Depression Mortality (Pre-calculated)\")\n\nsummary(m.gen_bin)")

#r-output("## Review:     Depression Mortality (Pre-calculated)\n##\n## [...]\n## \n## Number of studies combined: k = 18\n## \n##                          RR           95%-CI    z  p-value\n## Random effects model 2.0218 [1.6066; 2.5442] 6.00 < 0.0001\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.1865 [0.0739; 0.5568]; tau = 0.4319 [0.2718; 0.7462];\n##  I^2 = 77.2% [64.3%; 85.4%]; H = 2.09 [1.67; 2.62]\n## \n## [...]")

在输出中，我们看到所有$K=$ 18项研究都可以合并到荟萃分析中，这意味着`metagen`使用了为研究7提供的`lower`和`upper`中的信息。输出还表明，使用逆方差方法得到的结果与我们之前使用原始结果数据获得的结果几乎相同。


==== 发病率比 <pooling-irr>

基于发病率的效应量（即发病率比，第 3.3.3 节）可以使用 `metainc` 函数来合并。该函数的参数与 `metabin` 非常相似：

- #strong[`event.e`]：治疗组/实验组中的事件数。
- #strong[`time.e`]：治疗组/实验组中处于风险中的人时。
- #strong[`event.c`]：对照组中发生事件的人数。
- #strong[`time.c`]：对照组的风险人时。
- #strong[`method`]：与 `metabin` 一样，默认的合并方法是 Mantel 和 Haenszel 提出的方法（`"MH"`），该方法通常最适用于固定效应模型。此外，我们也可以使用通用逆方差合并法（`"Inverse"`）。
- #strong[`sm`]：汇总测量指标。我们可以在发病率比（`"IRR"`）和发病率差（`"IRD"`）之间进行选择。
- #strong[`incr`]：在对零单元格进行连续性校正时想要加上的增量。

与 `metabin` 不同，`metainc` 默认不使用连续性校正。因此，无需将 `MH.exact` 指定为 `TRUE`。只有当我们选择通用逆方差合并法（`method = "Inverse"`）时，才会进行连续性校正。

在我们的实操示例中，我们将使用 `EatingDisorderPrevention` 数据集。该数据基于一项元分析，该元分析考察了在大学中开展的预防干预措施对进食障碍发病率的影响 @harrer2020prevention#h(0pt)。在该数据集中，风险人时以人年表示。

#callout("boxdmetar", [#strong["EatingDisorderPrevention" 数据集]])[
#v(2.0mm)

`EatingDisorderPrevention` 数据集包含在 #strong[{dmetar}] 包中。如果你已经安装了 #strong[{dmetar}] 并从库中加载了它，运行 `data(EatingDisorderPrevention)` 就会自动将该数据集保存到你的 #emph[R] 环境中，之后即可直接使用该数据集。如果你没有安装 #strong[{dmetar}]，可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/eatingdisorderprevention.rda")[互联网]下载该数据集的 #emph[.rda] 文件，将其保存到你的工作目录中，然后在 RStudio 窗口中点击该文件即可将其导入。
]

和往常一样，我们先来大致看一下数据：

#r-code("library(dmetar)\nlibrary(tidyverse)\nlibrary(meta)\n\ndata(EatingDisorderPrevention)\n\nglimpse(EatingDisorderPrevention)")

我们使用 `metainc` 来合并效应量数据，以发病率比作为效应量指标。这里采用 Mantel-Haenszel 方法，并使用 Paule-Mandel 估计量来计算研究间异质性方差。

#r-code("m.inc <- metainc(event.e = event.e, \n                 time.e = time.e,\n                 event.c = event.c,\n                 time.c = time.c,\n                 studlab = Author,\n                 data = EatingDisorderPrevention,\n                 sm = \"IRR\",\n                 method = \"MH\",\n                 fixed = TRUE,\n                 random = TRUE,\n                 method.tau = \"PM\",\n                 method.random.ci = \"HK\",\n                 title = \"Eating Disorder Prevention\")\n\nsummary(m.inc)")

可以看到，采用随机效应模型得到的合并效应为 IRR = 0.62。该效应显著（$p=$ 0.04），尽管比前面的例子更接近常规的显著性阈值。基于这一合并效应，我们可以说预防性干预使一年内进食障碍的发病率降低了 38%。最后，我们看到异质性方差 $τ^2$ 的估计值为零。


=== 4.2.4　相关系数 <pooling-cor>

相关性可以使用 `metacor` 函数进行池化，该函数使用通用的逆方差池化方法。在 Pearson Product-Moment Correlation 中，我们介绍了相关性应该在合并之前进行 Fisher $z$ 转换。默认情况下，`metacor`会自动为我们进行此转换。因此，为该函数提供研究中报告的原始的、未转换的相关性就足够了。 `metacor` 函数只有两个相关的函数特定参数：

- #strong[`cor`]：（未转换的）相关系数。
- #strong[`n`]：研究中的观测数量。

为了演示 `metacor` 的功能，我们将使用 `HealthWellbeing` 数据集。该数据集基于一项考察健康与幸福感之间关联的大型元分析 @ngamaba2017strongly#h(0pt)。

#callout("boxdmetar", [#strong[“HealthWellbeing” 数据集]])[
#v(2.0mm)

`HealthWellbeing` 数据集包含在 #strong[{dmetar}] 包中。如果您已安装 #strong[{dmetar}] 并从库中加载它，则运行 `data(HealthWellbeing)` 会自动将数据集保存在您的 #emph[R] 环境中。然后数据集就可以使用了。

#v(2.0mm)

如果您没有安装#strong[{dmetar}]，您可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/healthwellbeing.rda")[Internet]下载数据集作为\_.rda\_文件，将其保存在您的工作目录中，然后在R Studio窗口中单击它以导入它。
]

让我们看一下数据：

#r-code("library(dmetar)\nlibrary(tidyverse)\nlibrary(meta)\n\ndata(HealthWellbeing)\nglimpse(HealthWellbeing)")

我们预计此荟萃分析中研究间存在相当大的异质性，因此采用随机效应模型。受限最大似然估计器用于$τ^2$。

#r-code("m.cor <- metacor(cor = cor, \n                 n = n,\n                 studlab = author,\n                 data = HealthWellbeing,\n                 fixed = FALSE,\n                 random = TRUE,\n                 method.tau = \"REML\",\n                 method.random.ci = \"HK\",\n                 title = \"Health and Wellbeing\")\nsummary(m.cor)")

#r-output("## Review:     Health and Wellbeing\n##                        COR           95%-CI %W(random)\n## An, 2008            0.6200 [0.4964; 0.7189]        2.8\n## Angner, 2013        0.3720 [0.2823; 0.4552]        3.4\n## Barger, 2009        0.2900 [0.2870; 0.2930]        3.8\n## Doherty, 2013       0.3330 [0.2908; 0.3739]        3.7\n## Dubrovina, 2012     0.7300 [0.7255; 0.7344]        3.8\n## Fisher, 2010        0.4050 [0.2373; 0.5493]        2.8\n## [...]\n## \n## Number of studies combined: k = 29\n## Number of observations: o = 853794\n## \n##                         COR           95%-CI     t  p-value\n## Random effects model 0.3632 [0.3092; 0.4148] 12.81 < 0.0001\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.0241 [0.0141; 0.0436]; tau = 0.1554 [0.1186; 0.2088];\n##  I^2 = 99.8% [99.8%; 99.8%]; H = 24.14 [23.29; 25.03]\n## \n## Test of heterogeneity:\n##         Q d.f. p-value\n##  16320.87   28       0\n## \n## Details on meta-analytical method:\n## - Inverse variance method\n## - Restricted maximum-likelihood estimator for tau^2\n## - Q-profile method for confidence interval of tau^2 and tau\n## - Hartung-Knapp adjustment for random effects model\n## - Fisher's z transformation of correlations")

我们看到健康与幸福之间的汇总关联为 $r=$ 0.36，并且这种影响非常显着 ($p<$ 0.001)。使用科恩惯例，这可以被视为中等大小的相关性。

在输出中，`metacor` 已将 Fisher 的 $z$ 变换相关性重新转换为原始形式。然而，查看详细信息部分的最后一行，我们会发现 $z$ 值确实已用于汇集效果。最后，我们看到该荟萃分析估计的异质性方差显着大于零。


=== 4.2.5　均值 <pooling-mean>

可以使用 `metamean` 函数对均值进行荟萃分析。该函数使用通用逆方差方法来池化数据。使用`metamean`时，我们必须首先确定是否要对原始平均值或对数转换平均值进行荟萃分析。

与比值比和风险比不同，对均数进行对数变换通常并非必要。不过，当处理非负量（例如身高）的均数，或某些均数接近于零时，建议使用这种变换。这可以通过 `sm` 参数来控制。如果我们设置 `sm = "MRAW`，则会对原始均数进行合并；当设置 `sm = "MLN"` 时，则会执行对数变换。该函数特有的参数如下：

- #strong[`n`]：观测数。
- #strong[`mean`]：均数。
- #strong[`sd`]：均数的标准差。
- #strong[`sm`]：用于合并的汇总测度类型（见上文）。

在我们的实操示例中，我们将使用 `BdiScores` 数据集。该数据集包含贝克抑郁量表第二版（Beck Depression Inventory II）@beck1996beck#h(0pt) 的得分均数，这些得分测量自参加心理治疗和抗抑郁药物试验的抑郁症患者样本 @furukawa2020translating#h(0pt)。

#callout("boxinfo", [#strong["BdiScores" 数据集]])[
#v(2.0mm)

`BdiScores` 数据集直接包含在 #strong[{dmetar}] 包中。如果你已经安装了 #strong[{dmetar}] 并从库中加载了该包，那么运行 `data(BdiScores)` 就会自动将数据集保存到你的 #emph[R] 环境中，此时数据集即可直接使用。如果你没有安装 #strong[{dmetar}]，可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/bdiscores.rda")[互联网]下载该数据集的 #emph[.rda] 文件，将其保存到你的工作目录中，然后在 RStudio 窗口中点击该文件将其导入。
]

#r-code("library(dmetar)\nlibrary(tidyverse)\nlibrary(meta)\ndata(BdiScores)\n\n# We only need the first four columns\nglimpse(BdiScores[,1:4])")

我们的目标是基于这组研究计算出抑郁得分的总体均数。我们将使用随机效应模型和限制性最大似然估计量来合并数据集中的原始均数，并将结果保存在一个名为 `m.mean` 的对象中。

#r-code("m.mean <- metamean(n = n,\n                   mean = mean,\n                   sd = sd,\n                   studlab = author,\n                   data = BdiScores,\n                   sm = \"MRAW\",\n                   fixed = FALSE,\n                   random = TRUE,\n                   method.tau = \"REML\",\n                   method.random.ci = \"HK\",\n                   title = \"BDI-II Scores\")\nsummary(m.mean)")

假设采用随机效应模型，合并均数为 $m$ = 31.12。我们还可以看到，本元分析中的研究间异质性方差 $τ^2$ 显著大于零。


=== 4.2.6　比例 <pooling-props>

`metaprop` 函数可用于合并比例。在 第 3.2.2 节 中，我们已经讨论过，最好在执行元分析之前先对比例进行 logit 变换。如果我们指定 `sm = "PLOGIT"`，`metaprop` 函数就会自动为我们完成这一变换。如果想合并原始比例，可以使用 `sm = "PRAW"`，但请记住，并不推荐这样做。

`metaprop` 合并比例的默认方法有些特殊。如果我们使用 logit 变换后的值，该函数不会使用逆方差法进行合并，而是构建一个#strong[广义线性混合效应模型]（GLMM）。本质上，该函数会对我们的数据拟合一个 logistic 回归模型，其中包含随机效应，以考虑真实效应量在研究间存在差异这一事实。

你可能以前听说过“混合效应模型”这个术语。这类模型在许多研究领域的原始研究中都很常用。在 第 7 章 和 第 8 章 中，我们将通过讨论亚组分析和元回归——二者是混合效应模型的特殊应用——来更深入地探讨这一主题。不过就目前而言，只需理解混合效应模型的基本思想即可。

混合效应模型是同时包含“固定”成分和“随机”成分的回归模型。固定元素是 $β$ 权重。一个非常简单的回归模型包含两个 $β$ 项：截距 $β_0$，以及一个回归项 $β_1x$。二者结合使用，通过某个其他量 $x$ 来预测观测数据 $y$。这种预测几乎不可能完美，因而会留下一些随机误差 $ε_i$。综合起来，就得到如下公式：

$ y_i = β_0 + β_1x_i + ε_i $ <eq-pes16>

关键的一点是，在该方程中，$β$ 权重的值对每个观测 $i$ 而言都保持不变。$x$ 的值可能随观测不同而变化，但 $β_0$ 和 $β_1$ 则从不变化，因为它们是固定的。

在加入随机效应之后，这个回归方程就可以转化为#strong[混合]效应模型。我们用 $u_i$ 来表示这个随机效应项。如下标 $i$ 所示，随机效应项对每个观测可以取不同的值。$u_i$ 项以零为中心，可以增大或减小固定效应所产生的估计值：

$ y_i = β_0 + β_1x_i + u_i + ε_i $ <eq-pes17>

荟萃分析可以看作是该模型的一种特殊类型，其中没有$β_1x_i$项。该模型仅包含截距 $β_0$，它与随机效应模型中的总体效应大小 $μ$ 相对应。 $u_i$和$ε_i$部分对应于荟萃分析中的$ζ_k$和$ε_k$误差项。这清楚地表明，荟萃分析相当于混合效应回归模型。然而，该混合效应模型仅包含截距以及与该截距相关的随机效应。使用二项式 logit-link#footnote[对于研究 $k$，logit 变换定义为 $θ_k^("LO")=log_e(frac(p_k, 1-p_k))$，导致 $θ_k^("LO") ∼ θ+u_k$，以及 $u_k ∼ cal(N)(0, τ^2)$。在比例元分析 GLMM 中，假设研究中的事件数量 ($a_k$) 遵循二项式分布：$a_k ∼ "B"(n_k, frac(exp(θ_k^("LO")), 1+ exp(θ_k^("LO"))))$。有关更详细的描述，请参阅\@schwarzer2019seriously，A.2.2.]，因此我们可以应用（广义）逻辑混合效应模型来估计汇总效应。

GLMM 不仅可以应用于比例，还可以应用于基于二进制和计数数据的其他结果测量，例如比值比或发生率比@stijnen2010random#h(0pt)。虽然 GLMM 并未普遍推荐用于二元结果数据@bakbergenuly2018meta#h(0pt)的荟萃分析，但已提倡将其用于比例@schwarzer2019seriously#h(0pt)。

使用 GLMM 作为 `metaprop` 的一部分具有三个含义：(1) 输出不会显示每种效应的元分析权重，(2) $τ^2$ 估计器只能设置为 `"ML"`（因为使用最大似然来估计 GLMM），以及 (3) 我们的估计将没有置信区间$τ^2$。如果需要此信息，您可以转而执行逆方差荟萃分析。 `metaprop` 有五个特定于函数的参数：

- #strong[`event`]。事件的数量。
- #strong[`n`]。观察的数量。
- #strong[`method`]。池化方法。可以是 GLMM (`method = "GLMM"`) 或逆方差池化 (`method = "Inverse"`)。
- #strong[`incr`]。为零单元中的连续性校正而添加的增量。这仅在使用逆方差池时才相关。
- #strong[`sm`]。要使用的汇总度量。建议通过设置`sm = "PLOGIT"`（默认）来使用logit转换的比例。

为了说明 `metaprop` 函数，我们将使用 `OpioidMisuse` 数据集。该数据源自一项荟萃分析，该分析调查了美国青少年和年轻人中 12 个月处方阿片类药物滥用的流行率 @jordan2017past#h(0pt)。

#callout("boxdmetar", [#strong[“阿片类药物滥用”数据集]])[
#v(2.0mm)

`OpioidMisuse`数据集直接包含在#strong[{dmetar}]包中。如果您已安装 #strong[{dmetar}] 并从库中加载它，则运行 `data(OpioidMisuse)` 会自动将数据集保存在您的 #emph[R] 环境中。然后数据集就可以使用了。如果您没有安装#strong[{dmetar}]，您可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/opioidmisuse.rda")[Internet]下载数据集作为\_.rda\_文件，将其保存在您的工作目录中，然后在R Studio窗口中单击它以导入它。
]

让我们加载数据集并查看一下：

#r-code("library(dmetar)\nlibrary(meta)\nlibrary(tidyverse)\n\ndata(OpioidMisuse)\nglimpse(OpioidMisuse)")

我们使用 GLMM 和 logit 转换比例来汇集流行率数据。

#r-code("m.prop <- metaprop(event = event,\n                   n = n,\n                   studlab = author,\n                   data = OpioidMisuse,\n                   method = \"GLMM\",\n                   sm = \"PLOGIT\",\n                   fixed = FALSE,\n                   random = TRUE,\n                   method.random.ci = \"HK\",\n                   title = \"Opioid Misuse\")\nsummary(m.prop)")

#r-output("## Review:     Opioid Misuse\n##                proportion           95%-CI\n## Becker, 2008       0.1002 [0.0962; 0.1042]\n## Boyd, 2009         0.0998 [0.0811; 0.1211]\n## Boyd, 2007         0.1162 [0.0978; 0.1368]\n## Cerda, 2014        0.0710 [0.0654; 0.0770]\n## Fiellin, 2013      0.1176 [0.1150; 0.1204]\n## [...]\n## \n## \n## Number of studies combined: k = 15\n## Number of observations: o = 434385\n## Number of events: e = 41364\n## \n##                      proportion           95%-CI\n## Random effects model     0.0944 [0.0836; 0.1066]\n## \n## Quantifying heterogeneity:\n##  tau^2 = 0.0558; tau = 0.2362; I^2 = 98.3% [97.9%; 98.7%]; H = 7.74 [6.92; 8.66]\n## \n## Test of heterogeneity:\n##       Q d.f.  p-value             Test\n##  838.21   14 < 0.0001        Wald-type\n##  826.87   14 < 0.0001 Likelihood-Ratio\n## \n## Details on meta-analytical method:\n## - Random intercept logistic regression model\n## - Maximum-likelihood estimator for tau^2\n## - Hartung-Knapp adjustment for random effects model\n## - Logit transformation\n## - Clopper-Pearson confidence interval for individual studies")

在输出中，我们看到所选研究中处方阿片类药物滥用的 12 个月汇总患病率为 9.4%，置信区间范围为 8.36 至 10.66%。

如前所述，输出不显示每个效果的单独权重。同样，我们得到了研究间异质性的估计 ($τ^2 =$ 0.056)，但没有周围的置信区间。

#align(right)[#text(fill: accent)[■]]


== 4.3　问题与解答

#callout("boxquestion", [#strong[测试您的知识！]])[
#v(4.0mm)

+ 固定效应模型与随机效应模型之间有什么区别？

#v(-2.0mm)

+ 你能想到一个固定效应模型和随机效应模型结果完全相同的情形吗？

#v(-2.0mm)

+ $τ^2$ 是什么？如何对其进行估计？

#v(-2.0mm)

+ Knapp-Hartung 校正基于哪种分布？它有什么作用？

#v(-2.0mm)

+ “逆方差”合并是什么意思？什么时候这种方法#strong[不是]最佳方案？

#v(-2.0mm)

+ 你想对二分类结局数据进行元分析。各研究组的观测数大致相近，观察到的事件非常罕见，而且你不预期治疗效应会很大。你会使用哪种合并方法？

#v(-2.0mm)

+ GLMM 可用于哪些结局指标？

#v(4.0mm)

#strong[这些问题的答案列于本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda4")[附录 A]中。]
]


== 4.4　本章小结

- 在统计学中，模型可以被视为简化的“理论”，描述生成观察数据的过程。荟萃分析中有两种替代模型：固定效应模型和随机效应模型。
- 虽然固定效应模型假设存在一个真实效应大小，但随机效应模型指出真实效应大小在荟萃分析中也会有所不同。因此，随机效应模型的目标是找到数据背后的真实效应大小分布的平均值。
- 真实效应大小的方差$τ^2$，也称为研究间异质性方差，必须在随机效应荟萃分析中进行估计。有多种方法可以实现此目的，哪种方法最有效取决于具体情况。
- 计算合并效应大小的最常见方法是通过逆方差方法。然而，对于二进制结果数据，其他方法（例如 Mantel-Haenszel 方法）可能更可取。
- 在 #strong[{meta}] 包中，有一个函数可以对预先计算的效果大小数据执行荟萃分析，以及一组可用于不同类型的“原始”结果数据的函数。
