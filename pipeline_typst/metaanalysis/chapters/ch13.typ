#import "../template.typ": *


#counter("chap").update(13)
#counter(math.equation).update(0)
= 第 13 章　贝叶斯元分析 <bayesian-ma>

#fig-block((image("../figures/ch13_ch13-0002_waves.jpg", width: 100%),), none)

在最后几章中，我们深入研究了元分析的更复杂的扩展，例如“多级”模型（第 10 章）、元分析结构方程建模（第 11 章）和网络元分析（第 12 章）。现在，我们将退后一步，再次回顾“传统”荟萃分析——但这一次是从另一个角度。在本章中，我们讨论#strong[贝叶斯荟萃分析]。

我们已经在网络元分析的最后一章中介绍了贝叶斯模型。在那里，我们讨论了贝叶斯统计背后的主要思想，包括贝叶斯定理和先验分布的思想（参见第 12.3.1 节）。在本章中，我们将在这些知识的基础上尝试更深入地理解“贝叶斯方法”进行元分析。例如，当我们建立贝叶斯网络元分析模型时，#strong[gemtc] 包会自动为我们指定先验。在这里，我们将自己做这件事。

虽然其背景稍微复杂一些，但我们将看到贝叶斯荟萃分析本质上旨在做与任何“传统”荟萃分析相同的事情：它将观察到的效应大小汇集到一个整体（真实）效应中。然而，与频率论方法相比，使用贝叶斯模型还具有一些实际优势。这使得我们有必要学习如何使用 #emph[R] 来实现此类模型。


== 13.1　贝叶斯分层模型 <bayes-hierarchical-model>

为了执行贝叶斯荟萃分析，我们采用所谓的 #strong[贝叶斯分层模型] @rover2017bayesian#h(0pt)；@higgins2009re#h(0pt)。我们已经在网络元分析章节（第 12.3.2 节）中简要介绍了此类模型。

在第 10 章中，我们了解到每个元分析模型都具有固有的“多级”，因此具有#strong[分层]结构。在第一层，我们有个人参与者。此级别的数据通常以每项研究 $k$ 的计算效果大小 $hat(θ)_k$ 的形式到达我们。我们假设参与者嵌套在第二层的研究中，并且我们的荟萃分析中不同研究的真实效应大小$θ_k$遵循各自的分布。这种真实效应的分布具有均值 $μ$（我们想要估计的汇总“真实”效应）和方差 $τ^2$，代表研究间的异质性。

让我们尝试将其形式化。在第一级，我们假设研究$k$中报告的观察到的效应大小$hat(θ)_k$是本研究中“真实”效应$θ_k$的估计。由于采样误差$ε_k$，观察到的效果$hat(θ)_k$偏离$θ_k$。这是因为我们假设 $hat(θ)_k$ 是从$k$ 的总体中抽取（抽样）的。该总体可以视为具有均值 $θ_k$（研究的“真实”效果）和方差 $σ^2$ 的分布。

在第二步中，我们假设真实效果大小 $θ_k$ 本身只是真实效果大小总体分布的样本。该分布的平均值$μ$是我们要估计的汇总效应大小。研究特定的真实效果$θ_k$偏离$μ$，因为总体分布也有方差$τ^2$，表示研究之间的异质性。合在一起，得到这两个方程：

$ hat(θ)_k &∼ cal(N)(θ_k,σ_k^2) \ θ_k &∼ cal(N)(μ,τ^2) $ <eq-by1>

这里，我们使用 $cal(N)$ 来指示左侧的参数是从 #strong[正态] 分布中采样的。有些人可能会认为这是对第二个方程 @higgins2009re#h(0pt) 不必要的严格假设，但此处所示的公式是大多数时候使用的公式。如前所述，固定效应模型只是该模型的一种特殊情况，其中我们假设$τ^2 = 0$，这意味着研究间不存在异质性，并且所有研究共享一个真实效应大小（即所有研究$k$：$θ_k = μ$）。

我们还可以使用边际形式来简化这个公式：

$ hat(θ)_k ∼ cal(N)(μ,σ_k^2 + τ^2) $ <eq-by2>

您可能已经发现这些公式看起来很像我们在讨论随机效应 (第 4.1.2 节) 和三级荟萃分析 (第 10.1 节) 模型时定义的公式。事实上，这个公式并没有什么特别“贝叶斯”的地方。然而，当我们添加以下方程@williams2018bayesian#h(0pt)时，情况会发生变化：

$ (μ, τ^2) &∼ p(.) \ τ^2 &> 0 $ <eq-by3>

第一行尤其重要。它定义了参数$μ$和$τ^2$的#strong[先验分布]。这使我们能够先验地指定我们对真实的汇总效应大小$μ$和研究间异质性$τ^2$的看法，以及我们对此的确定程度。第二个方程添加了研究间异质性方差必须大于零的约束。但是，此公式并未指定用于 $μ$ 和 $τ^2$ 的先验分布的确切 #strong[类型]。它只告诉我们假设#strong[一些]先验分布。稍后我们将更详细地介绍贝叶斯荟萃分析模型的合理、具体先验。

在网络元分析一章中，我们已经介绍了贝叶斯方法估计模型参数的方法。回顾一下，这涉及使用基于#strong[马尔可夫链蒙特卡罗]的抽样程序，例如#strong[吉布斯抽样]。在本章中我们将使用的#strong[brms]包中，使用了所谓的#strong[No-U-Turn]采样[NUTS，\@hoffman2014no]#footnote[NUTS是所谓的#strong[哈密尔顿蒙特卡罗]（HMC）的扩展，后者是另一种类型的马尔可夫链蒙特卡罗方法。与其他方法（例如吉布斯采样）相比，HMC 可以提供更有效的解决方案来估计分层模型[例如用于荟萃分析的模型，\@betancourt2015hamiltonian]。 HMC 和 NUTS 的简要说明可以在 #strong[Stan] \<a href="https://mc-stan.org/docs/2\_26/reference-manual/hamiltonian-monte-carlo.html" target="\_blank"\>参考手册\</a\>中找到（Stan 是 #strong[brms] 所基于的低级编程语言，请参阅第 13.3 节）。]。

在前面的章节中，我们主要使用了 #strong[meta] 和 #strong[metafor] 包。这些软件包允许基于非贝叶斯或#strong[频率主义]框架进行荟萃分析。因此，您可能想知道为什么应该开始使用贝叶斯方法，因为我们已经可以使用“传统”方法求助于如此强大的工具。原因是贝叶斯荟萃分析具有一些明显的优势@williams2018bayesian#h(0pt)；@mcneish2016using#h(0pt)；@chung2013nondegenerate#h(0pt)：

- 贝叶斯方法允许直接对我们估计的$τ^2$中的#strong[不确定性]进行建模。它们在估计汇总效应方面也可能表现出色，特别是当纳入的研究数量较少时（实践中经常出现这种情况）。
- 贝叶斯方法为 $μ$ 和 $τ^2$ 生成完整的#strong[后验分布]。这允许计算 $μ$ 或 $τ^2$ 小于或大于某个指定值的精确#strong[概率]。这与频率论方法形成鲜明对比，在频率论方法中我们只计算置信区间。然而，（95%）置信区间仅表明，如果数据采样重复很多很多次，总体参数（如$μ$或$τ^2$）的真实值将落入95%样本的置信区间范围内。它们没有告诉我们真实参数位于两个指定值之间的#strong[概率]。
- 贝叶斯方法允许我们在计算荟萃分析时整合#strong[先验知识]和假设。


== 13.2　设置先验分布 <priors>

之前，我们形式化了可用于在贝叶斯荟萃分析中汇集效应的分层模型。然而，要运行这样的模型，我们必须指定 $μ$ 和 $τ^2$ 的先验分布。特别是当研究数量较少时，先验会对结果产生相当大的影响，因此我们应该明智地选择它们。

一般来说，一个好的方法是使用#strong[弱信息性]先验@williams2018bayesian#h(0pt)。弱信息先验可以与#strong[非信息]先验进行对比。非信息先验是先验分布的最简单形式。它们通常基于#strong[均匀]分布，并用于表示所有值都同样可信。另一方面，

弱信息先验则稍微复杂一些。它们依赖于分布，这些分布代表我们有一个“弱”信念，即某些价值观比其他价值观更可信。然而，他们仍然没有对根据我们的数据估计的参数值做出任何具体声明。

直觉上，这很有道理。例如，在许多荟萃分析中，假设真实效果介于 SMD = -2.0 和 2.0 之间似乎是合理的，但不太可能是 SMD = 50。基于此基本原理，我们的 $μ$ 先验的良好起点可能是均值 0 和方差 1 的正态分布。这意味着我们授予大约 95% 的先验概率，真实的合并效应大小 $μ$ 位于−2.0 和 2.0：

$ μ ∼ cal(N)(0,1) $ <eq-by4>

我们必须指定的下一个先验是$τ^2$。这个有点困难，因为我们知道 $τ^2$ 应该始终为非负数，但可以（接近）零。对于这种情况，推荐的分布是 #strong[Half-Cauchy] 先验，并且经常用于 $τ^2$ 等方差。 Half-Cauchy 分布是 Cauchy 分布的一种特殊情况，仅针对分布的一个“一半”（即正侧）进行定义#footnote[标准柯西分布本身是 $t$ 分布与 $"d.f."=1$ 的一种特殊情况。]。

Half-Cauchy 分布由两个参数控制。第一个是位置参数$x_0$，它指定分布的峰值。第二个是$s$，缩放参数。它控制分布的#strong[重尾]程度（即它“扩散”到更高值的程度）。 Half-Cauchy 分布用 $cal("HC")(x_0,s)$ 表示。

下图可视化了$s$不同值的半柯西分布，$x_0$的值固定为0。

#v(2.0mm)

#fig-block((image("../figures/ch13_ch13-0033_0_unnamed-chunk-432-1.png", width: 55%),), [图 13.1　统计图形])

#v(2.0mm)

半柯西分布通常具有相当重的尾部，这使得它作为$τ$的先验分布特别有用。重尾确保我们仍然给出非常高的 $τ$ #strong[一些] 概率值，同时假设较低的值更有可能。

在许多荟萃分析中，$τ$（$τ^2$ 的平方根）位于 0.3 左右，或者至少在相同的范围内。为了指定 Half-Cauchy 先验，我们可以使用 $s=$ 0.3。这确保小于 $τ=$ 0.3 的值有 50% 的概率@williams2018bayesian#h(0pt)。我们可以使用 #strong[extraDistr] 包 @extradistr#h(0pt) 的 `phcauchy` 函数中实现的 Half-Cauchy 分布函数来确认这一点。

#r-code("library(extraDistr)\nphcauchy(0.3, sigma = 0.3)")

然而，这已经是关于$τ$真实值的一个非常具体的假设。更保守的方法（我们将在实践示例中遵循）是将 $s$ 设置为 0.5；这使得分布更加平坦。一般来说，建议始终使用不同的先前规格进行敏感性分析，以检查它们是否对结果产生重大影响。使用 $s=$ 0.5 作为 Half-Cauchy 分布的参数，我们可以像这样写下我们的 $τ$ 先验：

$ τ ∼ cal("HC")(0,0.5) $ <eq-by5>

我们现在可以将分层模型的公式和我们的先验规范放在一起。这形成了我们可以用于贝叶斯荟萃分析的完整模型：

$ hat(θ)_k &∼ cal(N)(θ_k,σ_k^2) \ θ_k &∼ cal(N)(μ,τ^2) \ μ &∼ cal(N)(0,1) \ τ &∼ cal("HC")(0,0.5) $ <eq-by5>


== 13.3　#emph[R] <bayes-ma-R>

中的贝叶斯元分析 现在我们已经为元分析定义了贝叶斯模型，是时候在 #emph[R] 中实现它了。在这里，我们使用 #strong[brms] 包 @burknerJSS#h(0pt)；@burkner2017advanced#h(0pt) 来拟合我们的模型。 #strong[brms] 包是一个非常通用且强大的工具，可以拟合贝叶斯回归模型。它可用于广泛的应用，包括多级（混合效应）模型、广义线性模型、多元模型和广义加性模型等。这些模型中的大多数需要个人级别的数据，但 #strong[brms] 也可以用于元分析，我们在其中处理（加权）研究级别的数据#footnote[#strong[brms] 包基于 #strong[Stan]，这是一种用于贝叶斯建模的低级编程语言。 Stan 项目有自己的、积极维护的在线论坛 (https://discourse.mc-stan.org/)，也可以在其中讨论与 #strong[brms] 有关的问题。该论坛还有一个“元分析”标签，可以过滤掉潜在的相关主题。]。

在开始拟合模型之前，我们首先必须安装并加载 #strong[brms] 包。

#r-code("library(brms)")


=== 13.3.1　拟合模型

在我们的实践示例中，我们再次使用`ThirdWave`数据集，其中包含来自调查“第三波”心理治疗对大学生影响的荟萃分析的信息（第 4.2.1 节）。在拟合模型之前，我们首先指定总体效应大小$μ$和研究间异质性$τ$的先验分布。之前，我们定义了$μ ∼ cal(N)(0,1)$和$τ ∼ cal("HC")(0,0.5)$。

我们可以使用`prior`函数来指定分布。该函数有两个参数。在第一个参数中，我们指定先验假设的分布，包括分布参数。在第二个参数中，我们必须定义先验的`class`。对于$μ$，适当的类别是`Intercept`，因为它是固定的人口水平效应。对于$τ$，类别是`sd`，因为它是方差（或者，更准确地说，是#strong[标准差]）。我们可以使用`prior`函数定义两个先验，然后将它们连接起来，并将结果对象保存为`priors`。

#r-code("priors <- c(prior(normal(0,1), class = Intercept),\n            prior(cauchy(0,0.5), class = sd))")

现在，我们可以继续并拟合模型。为此，我们使用 #strong[brms] 中的 `brm` 函数。该函数有很多参数，但只有少数与我们相关。

在 #strong[`formula`] 参数中，指定了模型的公式。 #strong[brms] 包使用回归公式表示法，其中结果（在我们的例子中是观察到的效应大小）`y` 由一个或多个预测变量`x` 预测。波形符 (`~`) 用于指定存在预测关系：`y ~ x`。

荟萃分析有些特殊，因为我们没有预测效应大小的变量（除非我们执行荟萃回归）。这意味着`x`必须替换为`1`，表示#strong[仅拦截]模型。此外，我们不能简单地使用`y`#strong[中每项研究的效应大小]。我们还必须给予精度更高（即样本量）的研究更大的权重。这可以通过使用`y|se(se_y)`而不是仅使用`y`来完成，其中`se(se_y)`部分代表我们数据集中每个效应大小`y`的标准误差。

如果我们想使用随机效应模型，最后一步是在公式右侧添加随机效应项 `(1|study)`。这指定假设`y`中的效应大小嵌套在研究中，其真实效应本身是从真实效应大小的总体总体中随机抽取的。如果我们想使用固定效应模型，我们可以简单地省略这一项。因此，随机效应模型的通用完整公式如下所示：`y|se(se_y) ~ 1 + (1|random)`。要了解有关 `brm` 模型中的公式设置的更多信息，您可以在控制台中键入 `?brmsformula` 打开文档。

其他论点相当简单。在`prior`中，我们指定要为模型定义的先验。在我们的示例中，我们可以简单地插入之前创建的 `priors` 对象。 `iter` 参数指定 MCMC 算法的迭代次数。您的模型越复杂，这个数字应该越高。然而，更多的迭代也意味着函数需要更长的时间才能完成。最后，我们还必须指定`data`，我们只需提供数据集的名称。

我们将拟合的贝叶斯荟萃分析模型保存在名称`m.brm`下。代码如下所示：

#r-code("m.brm <- brm(TE|se(seTE) ~ 1 + (1|Author),\n             data = ThirdWave,\n             prior = priors,\n             iter = 4000)")

请注意，与我们之前介绍的标准元分析技术相比，贝叶斯方法的计算成本要高得多。因此，采样可能需要几分钟才能完成。


=== 13.3.2　评估收敛性和模型有效性

在开始分析结果之前，我们必须确保模型已经#strong[收敛]（即 MCMC 算法找到了最优解）。如果情况并非如此，则参数不可信且不应被解释。不收敛在贝叶斯模型中经常发生，通常可以通过多次迭代重新运行模型来解决 (`iter`)。为了评估我们模型的收敛性和整体有效性，我们应该始终做两件事。首先，检查参数估计的$hat(R)$值，其次，进行#strong[后验预测检查]。

$hat(R)$ 值代表我们在讨论贝叶斯网络元分析 (Assessing Model Convergence) 时已经介绍过的 #strong[潜在规模缩减因子] (PSRF)。我们估计的$hat(R)$值应该小于1.01。为了检查这一点，我们可以生成 `m.brm` 对象的 `summary`。

#r-code("summary(m.brm)")

#r-output("## Family: gaussian \n##   Links: mu = identity; sigma = identity \n## Formula: TE | se(seTE) ~ 1 + (1 | Author) \n##    Data: ThirdWave (Number of observations: 18) \n## Samples: 4 chains, each with iter = 4000; warmup = 2000; thin = 1;\n##          total post-warmup samples = 8000\n## \n## Group-Level Effects: \n## ~Author (Number of levels: 18) \n##               Estimate Est.Error l-95% CI u-95% CI Rhat Bulk_ESS \n## sd(Intercept)     0.29      0.10     0.11     0.51 1.00     2086   \n## \n## Population-Level Effects: \n##           Estimate Est.Error l-95% CI u-95% CI Rhat Bulk_ESS \n## Intercept     0.57      0.09     0.39     0.76 1.00     3660    \n## \n##\n## [...]\n## \n## Samples were drawn using sampling(NUTS). For each parameter, \n## Bulk_ESS and Tail_ESS are effective sample size measures, \n## and Rhat is the potential scale reduction factor on split \n## chains (at convergence, Rhat = 1).")

我们可以看到，`Rhat` 两个参数的值都是 1，表示收敛。这意味着结果是可以解释的。

另一方面，在后验预测检查中，通过从后验预测分布中随机抽取数据来模拟数据，然后与观察到的数据进行比较。如果模型已经收敛并很好地捕获了数据，我们可以预期重复的密度与观察到的数据的密度大致相似。使用 `pp_check` 函数的输出可以轻松检查这一点。

#v(2.0mm)

#r-code("pp_check(m.brm)")

#fig-block((image("../figures/ch13_ch13-0068_0_ppcheck_sep.png", width: 50%),), [图 13.2　贝叶斯模型的后验预测检验图])


=== 13.3.3　解释结果

我们可以首先查看摘要输出中的 `Group-Level Effects` 来开始解释结果。这部分是为我们在公式中定义的随机效应保留的。由于我们拟合了随机效应荟萃分析模型，因此表示各个研究的变量`~Author`已使用随机截距进行建模。正如我们之前所描述的，这代表了我们对第 2 级的假设，即每项研究都有其自己的“真实”效应大小，该效应大小是从真实效应大小的总体分布中采样的。我们还看到，我们的组级效应有 18 个级别，与我们数据中的 $K=$ 18 个研究相对应。

研究间异质性的估计`sd(Intercept)` 为$τ=$ 0.29，因此与我们在设置先验时最初的“最佳猜测”非常相似。使用 `ranef` 函数，我们还可以从汇总效应中提取每个研究的“真实”效应大小的估计偏差：

#r-code("ranef(m.brm)")

#r-output("## $Author\n## , , Intercept\n##                           Estimate Est.Error         Q2.5       Q97.5\n## Call et al.             0.06836636 0.1991649 -0.327463365  0.47663987\n## Cavanagh et al.        -0.14151644 0.1767123 -0.510165576  0.18799272\n## DanitzOrsillo           0.48091338 0.2829719 -0.003425284  1.08636421\n## de Vibe et al.         -0.31923470 0.1454819 -0.612269461 -0.03795683\n## Frazier et al.         -0.11388029 0.1497128 -0.417029387  0.17085917\n## [...]")

我们可以解释的输出的下一部分是 `Population-Level Effects`。本节代表我们建模的“固定”总体参数。在我们的例子中，这是 $μ$，我们荟萃分析的总体效应大小。

在输出中，我们看到估计值（偏差校正）SMD 为 0.57，95% 可信区间范围为 95%CrI：0.39−0.76。这表明本荟萃分析中研究的干预措施具有中等程度的总体效果。

因为这是贝叶斯模型，所以我们在这里找不到任何 $p$ 值。但我们的例子应该强调，我们也可以做出合理的推论，而不必诉诸经典的显着性检验。我们可以在贝叶斯中做的一件伟大的事情，但在频率主义元分析中却不能做的事情，就是对我们想要#strong[概率]估计的参数进行建模。贝叶斯模型不仅估计感兴趣的参数，还估计 $τ^2$ 和 $μ$ 的整个后验分布，我们可以很容易地访问它。我们只需要使用`posterior_samples`函数。

#r-code("post.samples <- posterior_samples(m.brm, c(\"^b\", \"^sd\"))\nnames(post.samples)")

#r-output("## [1] \"b_Intercept\"          \"sd_Author__Intercept\"")

生成的数据框包含两列：`b_Intercept`，汇总效应大小的后验样本数据，以及 `sd_Author_Intercept`，研究间异质性 $τ$。我们重命名列 `smd` 和 `tau` 以使名称包含更多信息。

#r-code("names(post.samples) <- c(\"smd\", \"tau\")")

#v(2.0mm)

使用`post.samples`中的数据，我们现在可以生成后验分布的#strong[密度图]。我们使用 #strong[ggplot2] 包进行绘图。

#r-code("ggplot(aes(x = smd), data = post.samples) +\n  geom_density(fill = \"lightblue\",                # set the color\n               color = \"lightblue\", alpha = 0.7) +  \n  geom_point(y = 0,                               # add point at mean\n             x = mean(post.samples$smd)) +\n  labs(x = expression(italic(SMD)),\n       y = element_blank()) +\n  theme_minimal()\n\nggplot(aes(x = tau), data = post.samples) +\n  geom_density(fill = \"lightgreen\",               # set the color\n               color = \"lightgreen\", alpha = 0.7) +  \n  geom_point(y = 0, \n             x = mean(post.samples$tau)) +        # add point at mean\n    labs(x = expression(tau),\n       y = element_blank()) +\n  theme_minimal()")

#fig-block((image("../figures/ch13_ch13-0085_0_posterior1_sep.png", width: 100%), image("../figures/ch13_ch13-0085_1_posterior2_sep.png", width: 100%),), [图 13.3　模型参数的后验分布图（一）], cols: 2)

我们看到后验分布遵循单峰且大致正态分布，在 $μ$ 和 $τ$ 的估计值附近达到峰值。

事实上，贝叶斯方法为我们感兴趣的参数创建了一个实际的采样分布，这意味着我们可以计算 $μ$ 或 $τ$ 大于或小于某个特定值的#strong[精确概率]。想象一下，在之前的文献中发现，如果干预的效果低于 SMD = 0.30，则它们不再有意义。因此，根据我们的模型，我们可以计算荟萃分析中真实总体效应小于 SMD = 0.30 的概率。

这可以通过查看#strong[经验累积分布函数]（ECDF）来完成。 ECDF 让我们选择一个特定值 $X$，并根据提供的数据返回某个值 $x$ 小于 $X$ 的概率。我们示例中$μ$后验分布的ECDF如下所示。

#v(2.0mm)

#fig-block((image("../figures/ch13_ch13-0091_0_ecdf_sep.png", width: 50%),), [图 13.4　后验分布的经验累积分布函数图])

我们可以使用`ecdf`函数在#emph("R")中定义一个ECDF，然后检查我们的池效应小于0.30的概率。代码如下所示：

#r-code("smd.ecdf <- ecdf(post.samples$smd)\nsmd.ecdf(0.3)")

#r-output("## [1] 0.002125")

我们看到，在 0.21% 的情况下，我们的合并效应小于 0.30 的概率非常非常低。假设截止值有效，这意味着我们在荟萃分析中发现的干预措施的总体效果很可能是有意义的。


=== 13.3.4　生成森林图

正如您所看到的，贝叶斯模型允许我们提取它们的采样后验分布。这对于直接评估给定模型的特定值的概率非常有帮助。我们还可以利用此功能来创建增强的#strong[森林图] (第 6 章)，这些图信息丰富且赏心悦目#footnote[我们在此介绍的一些代码的灵感来自于 Matti Vuorre @vuorre2016bayesian#h(0pt) 编写的#link("https://mvuorre.github.io/posts/2016-09-29-bayesian-meta-analysis/")[博客文章]。]。

不幸的是，目前没有维护的软件包可以直接从 #strong[brms] 模型创建森林图。但可以使用 #strong[tidybayes] 包 @tidybayes#h(0pt) 的功能自行构建它们。因此，在继续之前，让我们首先加载这个包以及其他一些包。

#r-code("library(tidybayes)\nlibrary(dplyr)\nlibrary(ggplot2)\nlibrary(ggridges)\nlibrary(glue)\nlibrary(stringr)\nlibrary(forcats)")

#v(2.0mm)

在生成绘图之前，我们必须准备数据。特别是，我们需要单独提取#strong[每项研究]的后验分布（因为森林图也描述了每项研究的具体效应大小）。为了实现这一点，我们可以使用 #strong[tidybayes] 包中的 `spread_draws` 函数。该函数需要三个参数作为输入：我们的拟合 #strong[brms] 模型、对结果进行索引的随机效应因子以及我们要提取的参数（此处为 `b_Intercept`，因为我们要提取固定项：效应大小）。

使用管道运算符，我们可以直接操作输出。使用 #strong[dplyr] 中的 `mutate` 函数，我们通过将汇总效应大小 `b_Intercept` 添加到每项研究的估计偏差中来计算每项研究的实际效应大小。我们将结果保存为`study.draws`。

#r-code("study.draws <- spread_draws(m.brm, r_Author[Author,], b_Intercept) %>% \n  mutate(b_Intercept = r_Author + b_Intercept)")

#v(2.0mm)

接下来，我们希望以类似的方式生成合并效应的分布（因为在森林图中，汇总效应通常显示在最后一行）。因此，我们稍微调整了之前的代码，删除第二个参数以仅获得合并效果。对`mutate`的调用仅添加一个名为`"Author"`的额外列。我们将结果保存为`pooled.effect.draws`。

#r-code("pooled.effect.draws <- spread_draws(m.brm, b_Intercept) %>% \n  mutate(Author = \"Pooled Effect\")")

#v(2.0mm)

接下来，我们将 `study.draws` 和 `pooled.effect.draws` 绑定在一个数据框中。然后，我们再次启动管道，首先调用 `ungroup`，然后使用 `mutate` (1) 清理研究标签（即用空格替换点），以及 (2) 按效应大小（从高到低）对研究因子水平重新排序。结果就是我们绘图所需的数据，我们将其保存为`forest.data`。

#r-code("forest.data <- bind_rows(study.draws, \n                         pooled.effect.draws) %>% \n   ungroup() %>%\n   mutate(Author = str_replace_all(Author, \"[.]\", \" \")) %>% \n   mutate(Author = reorder(Author, b_Intercept))")

最后，森林图还应显示每个研究的效应大小（SMD 和可信区间）。为此，我们使用新生成的 `forest.data` 数据集，按 `Author` 进行分组，然后使用 `mean_qi` 函数来计算这些值。我们将输出保存为`forest.data.summary`。

#r-code("forest.data.summary <- group_by(forest.data, Author) %>% \n  mean_qi(b_Intercept)")

#v(2.0mm)

我们现在准备使用 #strong[ggplot2] 包生成森林图。生成绘图的代码如下所示：

#r-code("ggplot(aes(b_Intercept, \n           relevel(Author, \"Pooled Effect\", \n                   after = Inf)), \n       data = forest.data) +\n  \n  # Add vertical lines for pooled effect and CI\n  geom_vline(xintercept = fixef(m.brm)[1, 1], \n             color = \"grey\", size = 1) +\n  geom_vline(xintercept = fixef(m.brm)[1, 3:4], \n             color = \"grey\", linetype = 2) +\n  geom_vline(xintercept = 0, color = \"black\", \n             size = 1) +\n  \n  # Add densities\n  geom_density_ridges(fill = \"blue\", \n                      rel_min_height = 0.01, \n                      col = NA, scale = 1,\n                      alpha = 0.8) +\n  geom_pointintervalh(data = forest.data.summary, \n                      size = 1) +\n  \n  # Add text and labels\n  geom_text(data = mutate_if(forest.data.summary, \n                             is.numeric, round, 2),\n    aes(label = glue(\"{b_Intercept} [{.lower}, {.upper}]\"), \n        x = Inf), hjust = \"inward\") +\n  labs(x = \"Standardized Mean Difference\", # summary measure\n       y = element_blank()) +\n  theme_minimal()")

#v(4.0mm)

#fig-block((image("../figures/ch13_ch13-0117_0_tidybayes_sep.png", width: 80%),), [图 13.5　tidybayes 后验分布与区间图])

#callout("boximportant", [#strong[观察到的效应大小与基于模型的效应大小]])[
#v(4.0mm)

这里有一点非常重要。森林图中显示的效应大小并不代表原始研究中观察到的效应大小，而是基于贝叶斯模型的研究“真实”效应大小 ($θ_k$) 的估计。森林图中显示的点相当于我们在使用 `ranef` 提取随机效应时看到的研究估计（除了这些值以汇总效应为中心）。

此外，查看效应量非常高的研究值（例如“DanitzOrsillo”和“Shapiro et al.”等异常值），我们发现基于模型的效应量#strong[比最初观察到的值更接近总体效果] $hat(μ)$#footnote[例如“DanitzOrsillo”中观察到的效果为 1.79，而模型内的估计效果为 1.05]。

这种#strong[均值收缩]对于具有共同总体分布的分层模型来说是典型的，例如元分析随机效应模型。在估计过程中，贝叶斯模型“补充”了关于#strong[一项]研究$k$的效果的信息，以及元分析中所有效果大小$K$联合估计的真实效果大小的#strong[总体]分布的信息。

这种#strong[“借力”]意味着极端效应研究的数值被拉向平均值@lunn2012bugs[第 10.1 章]#h(0pt)。对于提供相对较少信息的研究（即标准误差较大的研究），这种行为更为明显。
]

#align(right)[#text(fill: accent)[■]]


== 13.4　问题与解答

#callout("boxinfo", [#strong[测试您的知识！]])[
#v(4.0mm)

+ “传统”随机效应模型和贝叶斯分层模型之间有哪些区别和相似之处？

#v(-2.0mm)

+ 列出贝叶斯荟萃分析与频率论分析相比的三个优点。

#v(-2.0mm)

+ 解释弱信息先验和无信息先验之间的区别。

#v(-2.0mm)

+ 什么是 Half-Cauchy 分布，为什么它对贝叶斯荟萃分析有用？

#v(-2.0mm)

+ 什么是 ECDF？它如何用于贝叶斯荟萃分析？

#v(4.0mm)

#strong[这些问题的答案列在本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda13")[附录A]中。]
]


== 13.5　总结

- 虽然荟萃分析通常使用频率统计进行，但也可以进行贝叶斯荟萃分析。
- 贝叶斯荟萃分析基于贝叶斯分层模型。该模型的核心原则与“传统”随机效应模型相同。然而，不同之处在于（信息丰富、信息较弱或信息不丰富）#strong[先验分布]假设为 $μ$ 和 $τ^2$。
- 对于贝叶斯荟萃分析模型，假设#strong[信息较弱]先验通常是一个好主意。弱信息先验用于表示“弱”信念，即某些价值观比其他价值观更可信。
- 要指定研究间异质性方差 $τ^2$ 的先验分布，可以使用 Half-Cauchy 分布。半柯西分布特别适合此任务，因为它们仅定义为正值，并且具有较重的尾部。这可以用来表示 $τ^2$ 值非常高的可能性较小，但仍然很有可能。
- 在拟合贝叶斯荟萃分析模型时，重要的是 (1) 始终检查模型是否包含#strong[足够的迭代]来收敛（例如通过检查 $hat(R)$ 值），以及 (2) 使用不同的先验规范进行#strong[敏感性分析]，以评估对结果的影响。
