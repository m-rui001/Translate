#import "../template.typ": *


#counter("chap").update(11)
#counter(math.equation).update(0)
= 第 11 章　结构方程模型元分析 <sem>

#fig-block((image("../figures/ch11_ch11-0002_semtitle_leaf.jpg", width: 100%),), none)

在上一章中，我们展示了元分析模型具有固有的多级结构。例如，这种特性可用于将传统的荟萃分析扩展到三水平模型。

统计方法的一个奇特之处在于它们经常被放入单独的“盒子”中。它们在研究和实践中被视为无关，但事实上并非如此。例如，对于许多社会科学专业的学生来说，听到#strong[方差分析] (ANOVA) 和带有分类预测变量的线性回归本质上是做同样的事情#footnote[ANOVA 基于模型 $y_(i j) = μ + τ_i + ε_(i j)$，其中 $τ_i$ 是第 $i$ 个因子水平/处理的影响，$ε_(i j)$ 表示由于（无法解释）导致的偏差随机误差@montgomery[第 3.2 章]#h(0pt)。这只不过是线性回归模型的一个特例。主要区别在于$τ_i$是#strong[效果编码]（例如，治疗变量是-1和1，以便分类治疗效果总和为零：$sum_(i=1)^(a) τ_i = 0$）。相反，在线性回归模型中，分类预测变量通常是虚拟编码的（例如 0 和 1）。]。这种情况经常发生，因为这两种方法传统上在不同的环境中使用，并且作为单独的实体进行教授。

同样，直到最近，研究人员才开始将多级模型视为#strong[结构方程模型]（或 SEM @mehta2005people#h(0pt)；@bauer2003estimating#h(0pt)）的特殊形式。据我们了解，每个荟萃分析都基于多级模型。因此，我们还可以将荟萃分析视为结构方程模型，其中汇总效应大小被视为潜在（或未观察到）变量@cheung2015meta[第 4.6 章]#h(0pt)。简而言之：荟萃分析是多层次模型；因此，它们也可以表示为结构方程模型。

这不仅意味着我们可以从结构方程建模的角度概念化先前涵盖的荟萃分析类型。它还允许我们使用 SEM 构建更复杂的荟萃分析模型。使用#strong[元分析] SEM，我们可以测试#strong[因子分析]模型，或执行#strong[多变量元分析]，其中包括多个感兴趣的结果（仅举几个应用程序）。

当我们考虑所有可用证据后想要评估文献中的某些模型是否真正成立时，元分析 SEM 会很有帮助。相反，它也可以用来检查一个理论是否没有证据支持；或者，更有趣的是，如果它仅适用于个人或实体的子群体。

当然，元分析 SEM 技术的应用前提是对结构方程建模有基本的熟悉。因此，在下一节中，我们将简要讨论结构方程建模背后的一般思想及其元分析扩展。


== 11.1　什么是元分析结构方程模型？ <what-is-meta-sem>

结构方程建模是一种统计技术，用于检验有关#strong[显性]（观察到的）和#strong[潜在]变量@kline2015principles[第 1 章]#h(0pt)关系的假设。潜在变量要么未观察到，要么#strong[可观察]。例如，人格是一种只能间接测量的构造，例如通过调查问卷中的不同项目。在 SEM 中，使用显性测量变量对显性变量和潜在变量（“结构”）之间的假设关系进行建模，同时考虑其测量误差。

SEM 分析与“传统”统计假设检验（例如 $t$ 检验）有些不同。通常，统计检验涉及对#strong[零假设]进行检验，例如$H_0: μ_1 = μ_2$（其中$μ_1$和$μ_2$是两组的平均值）。在这样的测试中，研究人员“旨在”#strong[拒绝]原假设，因为这可以得出两组不同的结论。然而在SEM中，事先提出了一个特定的结构模型，并且如果拟合优度足够@cheung2015meta[第 2.4.6 章]#h(0pt)，研究人员反而“旨在”#strong[接受]这个模型。


=== 11.1.1　模型规范

通常，SEM 通过一系列#strong[矩阵] 进行指定和数学表示。您可以将矩阵视为包含行和列的简单表格，很像 #emph[R] 中的 `data.frame` 对象（事实上，大多数数据框可以使用 `as.matrix` 函数轻松转换为矩阵）。从视觉上看，SEM 可以表示为#strong[路径图]。此类路径图通常非常直观且解释简单。因此，我们首先从视觉上指定 SEM 开始，然后再转向矩阵表示法。


==== 路径图

路径图以图形方式表示我们的 SEM。对于如何绘制路径图尚未达成完全共识，但有一些约定。以下是路径图的主要组成部分及其代表的含义。

#tbl-block([
#set par(first-line-indent: 0pt)
#set text(size: 8.4pt)
#table(columns: 3, stroke: 0.45pt + luma(185), inset: (x: 4.5pt, y: 3.2pt), align: left, table.header(table.cell(fill: rgb("#eef4f8"))[#strong[符号]], table.cell(fill: rgb("#eef4f8"))[#strong[名称]], table.cell(fill: rgb("#eef4f8"))[#strong[描述]]), [$s q u a r e$], [矩形], [清单/观察变量。], [$c i r c$], [圆圈], [潜在/未观察到的变量。], [$t r i a n g l e$], [三角形], [截距（1s 的固定向量）。], [$→$], [箭头], [预测。箭头开头的变量预测箭头结尾的变量：预测器$→$目标。], [$l e f t r i g h t a r r o w$], [双箭头], [(Co-) 方差。如果双箭头连接两个变量（矩形/圆形），则表示两个变量之间的协方差/相关性。如果双箭头在一个变量之上形成一个循环，则表示该变量的方差。])
],
[表 11.1　结构方程模型路径图符号说明])

作为说明，让我们为简单的线性（“非元分析”）回归模型创建一个路径图，其中我们希望用 $x$ 来预测 $y$。模型公式如下所示：

$ y_i = β_0 + β_1x_i + e_i $ <eq-sem1>

Now, let us "deconstruct" this formula.在模型中，$x_i$和$y_i$是观测变量。 There are no unobserved (latent) variables. $y$的真实总体均值是回归截距$β_0$，而$μ_x$表示$x$的总体均值。我们观察到的预测变量$x$的方差用$σ^2_x$表示。假设 $x$ 不是 $y$ 的完美预测器，则会存在与 $y$ 相关的一定量的残差方差 $σ^2_(e_y)$。有两个回归系数：$β_0$（截距）和$β_1$（$x$ 的斜率系数）。

使用这些组件，我们可以为线性回归模型构建路径图，如下所示。

#fig-block((image("../figures/ch11_ch11-0021_0_regression_path_sep.png", width: 43%),), [图 11.1　结构方程模型路径图符号示例])

我们还可以使用这个图形模型作为起点来重新组装回归模型方程。从模型中，我们可以推断$y$受到两个分量的影响：$x × β_1$和$1 × β_0$。如果我们将这两部分加在一起，我们再次得出之前的$y$公式。


==== 矩阵表示

通过矩阵 @joreskog2006lisrel#h(0pt)；@muthen2012mplus#h(0pt)；@mcardle1984some#h(0pt) 来表示 SEM 有多种方法。在这里，我们将重点关注 #strong[网状作用模型] 公式，或 RAM @mcardle1984some#h(0pt)。我们这样做是因为这个公式被我们稍后将介绍的 #strong[metaSEM] 包使用。 RAM 使用四个矩阵：$bold(F)$、$bold(A)$、$bold(S)$ 和 $bold(M)$。因为 $bold(M)$ 矩阵不需要适合我们介绍的元分析 SEM，所以我们在这里省略它 [有关更广泛的介绍，请参阅 \@cheung2015meta]。

现在，我们将为之前的线性回归模型指定剩余的 $bold(A)$、$bold(F)$ 和 $bold(S)$ 矩阵。这三个矩阵都具有相同的行数和列数，与我们模型中的变量相对应：$x$和$y$。因此，我们的回归模型的通用矩阵结构总是如下所示：

#fig-block((image("../figures/ch11_ch11-0026_0_M1.png", width: 18%),), [图 11.2　结构方程模型路径图 M1 示例])

#strong[$bold(A)$ 矩阵：单箭头]

$bold(A)$ 矩阵表示路径模型中的不对称（单）箭头。我们可以通过搜索箭头开始的变量的#strong[列]条目（$x$）来填充这个矩阵，然后搜索箭头结束的变量的矩阵#strong[行]条目（$y$）。我们的箭头值 $β_1$ 放置在矩阵中所选列和行相交的位置 ($i_(y,x)$)。鉴于模型中的变量之间没有其他路径，我们用 0 填充剩余字段。因此，我们示例的 $bold(A)$ 矩阵如下所示：

#fig-block((image("../figures/ch11_ch11-0029_0_M2.png", width: 20%),), [图 11.3　结构方程模型路径图 M2 示例])

#strong[$bold(S)$ 矩阵：单箭头]

$bold(S)$ 矩阵表示我们要估计所包含变量的（共同）方差。对于我们的预测器$x$，我们需要估计方差$σ^2_x$。 For our predicted variable $y$, we want to know the prediction error variance $σ^2_(e_y)$.因此，我们这样指定 $bold(S)$：

#fig-block((image("../figures/ch11_ch11-0032_0_M4.png", width: 20%),), [图 11.4　结构方程模型路径图 M4 示例])

#strong[$bold(F)$ 矩阵：单箭头]

$bold(F)$ 矩阵允许我们指定模型中的 #strong[观察到的] 变量。为了指定一个变量已被观察到，我们只需在矩阵的相应对角域中插入 1 即可。鉴于我们的模型中同时观察到 $x$ 和 $y$，我们将 1 插入到两个对角线字段中：

#fig-block((image("../figures/ch11_ch11-0035_0_M3.png", width: 20%),), [图 11.5　结构方程模型路径图 M3 示例])

一旦设置了这些矩阵，就可以估计 SEM 中的参数，并评估指定模型与数据的拟合程度。 This involves some matrix algebra and parameter estimation through maximum likelihood estimation, the mathematical minutiae of which we will omit here.如果您有兴趣了解此步骤背后的细节，可以查看\@cheung2015meta，第 4.3 章。


=== 11.1.2　从结构方程模型视角看元分析

现在，我们将结合关于元分析模型和结构方程模型的知识，将元分析表述为结构方程模型 @cheung2008model#h(0pt)。

首先，让我们回到随机效应模型的公式。 Previously, we already described that the meta-analysis model follows a multilevel structure (see 第 10.1 节), which looks like this:

#v(2.0mm)

#strong[第一层]

$ hat(θ)_k = θ_k + ε_k $ <eq-sem2>

#v(2.0mm)

#strong[第二层]

$ θ_k = μ + ζ_k $ <eq-sem3>

在第一级，我们假设研究$k$中报告的效应大小$hat(θ)_k$是真实效应大小$θ_k$的估计量。由于抽样误差$ε_k$，观察到的效应大小偏离真实效应，用方差$hat("Var")(hat(θ)_k)=v_k$表示。

In a random-effects model, we assume that even the true effect size of each study is only drawn from a population of true effect sizes at level 2. The mean of this true effect size population, $μ$, is what we want to estimate, since it represents the pooled effect size.为此，我们还需要估计真实效应大小$hat("Var")(θ)=τ^2$的方差（即研究间异质性）。固定效应模型是随机效应模型的特例，其中假设 $τ^2$ 为零。

将此模型表示为 SEM 图非常简单。 We use the parameters on level 1 as latent variables to “explain” how the effect sizes we observe came into being @cheung2015meta[第 4.6.2 章]#h(0pt):

#fig-block((image("../figures/ch11_ch11-0049_0_REM_SEM_sep.png", width: 45%),), [图 11.6　随机效应元分析结构方程模型示意图])

In the graphical model, we see that the observed effect size $hat(θ)_k$ of some study $k$ is "influenced" by two arms: the sampling error $ε_k$ with variance $v_k$, and the true effect size $θ_k$，方差$τ^2$。


=== 11.1.3　两阶段荟萃分析 SEM 方法

上面，我们从 SEM 角度定义了（随机效应）荟萃分析模型。 Although this is interesting from a theoretical standpoint, the model above is not more or less capable than the meta-analysis techniques we covered before: it describes that effect sizes are pooled assuming a random-effects model.

要真正利用元分析 SEM 的多功能性，需要采用两步方法 @tang2016testing#h(0pt)；@cheung2015meta[第 7 章]#h(0pt)。在#strong[两阶段结构方程模型]（TSSEM）中，我们首先汇总每项研究的效应大小。通常，这些效应大小是我们想要用于建模的几个变量之间的相关性。对于每项研究$k$，我们都有一系列相关性，由向量$bold(r_k) = (r_1, r_2, …, r_p)$表示，其中$p$是（唯一）相关性的总数。与正态随机效应模型一样，我们假设由于抽样误差 $ε_k$ 和研究间异质性 $ζ_k$，研究 $k$ 中观察到的每个相关性都偏离真实的平均相关性 $ρ$。

当我们考虑到 $bold(r_k)$ 代表一项研究中包含的 #strong[几个] 相关性时，我们得到随机效应模型的以下方程：

$ bold(r_k) &= bold(ρ) + bold(ζ_k) + bold(ε_k) \ mat(delim: "[", r_1; r_2; ⋮; r_p) &=
 mat(delim: "[", ρ_1; ρ_2; ⋮; ρ_p) +
 mat(delim: "[", ζ_1; ζ_2; ⋮; ζ_p) +
 mat(delim: "[", ε_1; ε_2; ⋮; ε_p) $ <eq-sem4>

使用此模型，我们可以计算 #strong[合并] 相关性的向量 $bold(r)$。第一个汇集步骤可以评估研究之间效果的异质性，以及是否应使用随机效应模型或亚组分析。由于 #strong[metaSEM] 包使用基于最大似然的方法，即使是部分缺失数据的研究也可以包含在此步骤中。

在第二步中，我们使用#strong[加权最小二乘]（参见第 8.1.3 节）来拟合我们指定的结构方程模型。指定模型$ρ(hat(θ))$的函数为@cheung2009two#h(0pt)；@cheung2015meta[第 7.4.2 章]#h(0pt)：

$ F_("WLS")(hat(θ)) = (bold(r) - ρ(hat(θ)))^⊤ bold(V)^(-1) (r - ρ(hat(θ))) $ <eq-sem5>

其中$bold(r)$是池化相关向量。这个公式的重要部分是$bold(V)^(-1)$，它是一个包含$bold(r)$协方差的逆矩阵。该矩阵用于加权。重要的是，无论我们假设随机模型还是固定效应模型，第二步中的公式都是相同的，因为研究之间的异质性（如果存在）已在步骤 1 中得到处理。


== 11.2　多元荟萃分析 <multivariate-ma>

是时候深入研究我们的第一个元分析 SEM 示例了。我们将首先使用 SEM 方法进行#strong[多变量荟萃分析]，这是我们尚未涉及的内容。在多变量荟萃分析中，我们尝试同时估计多种效应。当我们正在研究一个有多个主要结果（而不仅仅是一个）的研究主题时，此类类型的荟萃分析非常有用。

想象一下我们正在检查某种治疗的效果。对于这种治疗，可能有两种类型的结果，大多数专家认为这两种结果很重要，因此在大多数研究中进行了评估。多变量荟萃分析可以通过在一个模型中#strong[联合]估计两种结果的效应大小来解决这一问题。这种多变量方法还允许我们考虑两个结果之间的相关性。这可用于确定对一种结果具有高效应量的研究是否对另一种结果也具有较高的效应量。或者，我们也可能发现两个结果之间存在负相关关系或根本没有关联。

值得注意的是，多元荟萃分析也可以在 SEM 框架@schwarzer2015meta[第 7 章]#h(0pt)；@mvmeta#h(0pt) 之外进行。然而，在这里，我们将向您展示如何从 SEM 角度执行它们。在本例和以下示例中，我们将使用 #strong[metaSEM]，这是由 Mike Cheung @metasem#h(0pt) 开发的一个出色的元分析 SEM 软件包。与往常一样，我们首先必须安装 #strong[metaSEM] 包并从您的库中加载它。

#r-code("library(metaSEM)")

在我们的示例中，我们将再次使用 #strong[dmetar] 的 `ThirdWave` 数据集（参见 第 4.2.1 节）。默认情况下，该数据集仅包含对一种结果（感知压力）的影响。现在，想象一下这项荟萃分析中的大多数研究也测量了对#strong[焦虑]的影响，这是另一个重要的心理健康相关结果。因此，我们可以使用多变量荟萃分析来共同估计对压力和焦虑的影响，以及它们之间的关系。

因此，为了继续进行，我们必须首先创建一个新的数据框架，其中包含两种结果的数据。首先，我们定义一个向量，其中包含每项研究中报告的对焦虑的影响（表示为 Hedges $g$）及其标准误差。我们还需要定义一个向量，其中包含每项研究中报告的压力和焦虑之间的#strong[协方差]。一项研究没有评估焦虑结果，因此我们在三个向量中使用`NA`来表明信息缺失。

#r-code("# Define vector with effects on anxiety (Hedges g)\nAnxiety <- c(0.224,0.389,0.913,0.255,0.615,-0.021,0.201, \n             0.665,0.373,1.118,0.158,0.252,0.142,NA, \n             0.410,1.139,-0.002,1.084)\n\n# Standard error of anxiety effects\nAnxiety_SE <- c(0.193,0.194,0.314,0.165,0.270,0.233,0.159,\n                0.298,0.153,0.388,0.206,0.256,0.256,NA,\n                0.431,0.242,0.274,0.250)\n\n# Covariance between stress and anxiety outcomes\nCovariance <- c(0.023,0.028,0.065,0.008,0.018,0.032,0.026, \n                0.046,0.020,0.063,0.017,0.043,0.037,NA, \n                0.079,0.046,0.040,0.041)")

然后，我们使用这些数据以及来自`ThirdWave`的信息来创建一个名为`ThirdWaveMV`的新数据框。在此数据集中，我们包括效应大小 #strong[方差] `Stress_var` 和 `Anxiety_var`，可以通过对标准误差进行平方来获得。

#r-code("ThirdWaveMV <- data.frame(Author = ThirdWave$Author,\n                          Stress = ThirdWave$TE,\n                          Stress_var = ThirdWave$seTE^2,\n                          Anxiety = Anxiety,\n                          Anxiety_var = Anxiety_SE^2,\n                          Covariance = Covariance)\n\nformat(head(ThirdWaveMV), digits = 2)")

#r-output("##            Author Stress Stress_var Anxiety Anxiety_var Covariance\n## 1     Call et al.   0.71      0.068   0.224       0.037      0.023\n## 2 Cavanagh et al.   0.35      0.039   0.389       0.038      0.028\n## 3   DanitzOrsillo   1.79      0.119   0.913       0.099      0.065\n## 4  de Vibe et al.   0.18      0.014   0.255       0.027      0.008\n## 5  Frazier et al.   0.42      0.021   0.615       0.073      0.018\n## 6  Frogeli et al.   0.63      0.038  -0.021       0.054      0.032")

正如我们所看到的，新数据集包含压力和焦虑的效应大小，以及各自的采样方差。 `Covariance` 列存储每项研究中测量的压力和焦虑之间的协方差。

实践中的一个常见问题是原始研究中没有报告两个结果之间的协方差（或相关性）。如果是这种情况，我们必须基于关于结果之间相关性的合理假设来#strong[估计]协方差。

想象一下，我们还不知道每项研究的协方差。我们如何估计呢？一个好的方法是寻找以前评估两种结果之间相关性的文献，最好是在我们现在正在处理的同类背景下进行评估。假设我们在文献中发现，在临床试验后的测试中，压力和焦虑的相关性非常高，$r_("S,A") ≈$ 0.6。基于这种假设的相关性，我们可以使用以下公式@schwarzer2015meta[第 7 章]#h(0pt)来近似某些研究$k$的协方差：

$ hat("Cov")(θ_(1),θ_(2)) = "SE"_(θ_(1)) × "SE"_(θ_(2)) × hat(ρ)_(1, 2) $ <eq-sem6>

使用我们的示例数据并假设$r_("S,A") ≈$ 0.6，该公式可以在 #emph[R] 中实现，如下所示：

#r-code("# We use the square root of the variance since SE = sqrt(var)\ncov.est <- with(ThirdWaveMV, \n                sqrt(Stress_var) * sqrt(Anxiety_var) * 0.6)")

请注意，当我们以这种方式计算协方差时，假设相关性的选择会对结果。因此，强烈建议（1）始终报告假设的相关系数，（2）进行敏感性分析，我们检查结果如何根据我们选择的相关性而变化。


=== 11.2.1　指定模型

要指定多元荟萃分析模型，我们不必以编程方式遵循 TSSEM 过程（请参阅上一章），也不必指定任何 RAM 矩阵。对于这样一个相对简单的模型，我们可以使用 #strong[metaSEM] 中的 `meta` 函数，只需一步即可拟合元分析 SEM。要使用`meta`，我们只需指定三个基本参数：

- #strong[`y`]。我们的数据集的列包含效应大小数据。在多变量荟萃分析中，我们必须使用 `cbind` 组合我们想要包含的效应大小列。
- #strong[`v`]。我们的数据集的列包含效应大小方差。在多变量荟萃分析中，我们必须使用 `cbind` 组合想要包含的方差列。我们还必须包括包含效应大小之间协方差的列。论证的结构应该是`cbind(variance_1, covariance, variance_2)`。
- #strong[`data`]。存储效应大小和方差的数据集。

我们将拟合模型保存在名称 `m.mv` 下。重要的是，在运行`meta`之前，请确保#strong[meta]包#strong[未]加载。 #strong[meta] 和 #strong[metaSEM] 中的某些函数具有相同的名称，这可能会导致在 #emph[R] 中运行代码时出现错误。可以使用 `detach` 函数“卸载”包。

可以使用 `summary` 检查生成的 `m.mv` 对象。

#r-code("m.mv <- meta(y = cbind(Stress, Anxiety), \n             v = cbind(Stress_var, Covariance, Anxiety_var),\n             data = ThirdWaveMV)\n\nsummary(m.mv)")

#r-output("## [...]\n## Coefficients:\n##            Estimate Std.Error lbound ubound z value Pr(>|z|)    \n## Intercept1    0.570     0.087  0.399  0.740  6.5455  5.9e-13 ***\n## Intercept2    0.407     0.083  0.244  0.570  4.9006  9.5e-09 ***\n## Tau2_1_1      0.073     0.049 -0.023  0.169  1.4861   0.1372    \n## Tau2_2_1      0.028     0.035 -0.041  0.099  0.8040   0.4214    \n## Tau2_2_2      0.057     0.042 -0.025  0.140  1.3643   0.1725    \n## ---\n## Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1\n## [...]\n## \n## Heterogeneity indices (based on the estimated Tau2):\n##                              Estimate\n## Intercept1: I2 (Q statistic)   0.6203\n## Intercept2: I2 (Q statistic)   0.5292\n## \n## Number of studies (or clusters): 18\n## [...]\n## OpenMx status1: 0 (\"0\" or \"1\": The optimization is considered fine.\n## Other values may indicate problems.)")


=== 11.2.2　评估结果

鉴于 SEM 模型是使用最大似然算法拟合的，我们要做的第一件事就是检查输出末尾的 `OpenMx status`。最大似然估计是一种优化过程，其中迭代地更改参数，直到找到手头数据的最佳解决方案。然而，特别是对于更复杂的模型，即使经过多次迭代也可能无法达到最佳效果；然后最大似然算法将停止并输出迄今为止近似的参数值。然而，我们模型组件的这些值很可能是不正确的，不应被信任。

我们模型的`OpenMx status` 是`0`，这表明最大似然估计效果很好。如果状态为 0 或 1 以外的任何值，则需要使用以下代码重新运行模型：

#r-code("rerun(m.mv)")

在输出中，两个合并效应大小显示为 `Intercept1` 和 `Intercept2`。效果大小按照我们将它们插入到`meta`调用中的顺序进行编号。我们可以看到，合并效应大小为 $g_("Stress")$ = 0.57 和 $g_("Anxiety")$ = 0.41。两种效应大小都很显着。在 `Heterogeneity indices` 下，我们还可以看到 $I^2$ 的值，即 $I^2_("Stress")$ = 62% 和 $I^2_("Anxiety")$ = 53%，这表明两个结果存在显着的研究间异质性。

还提供了研究间异质性方差$τ^2$的直接估计。我们看到不仅有两个估计，而是三个。为了理解这意味着什么，我们可以从 `m.mv` 对象中提取“随机”值。

#r-code("tau.coefs <- coef(m.mv, select = \"random\")")

然后，我们使用 `vec2symMat` 函数创建系数矩阵。我们为矩阵的行和列指定变量的名称：`Stress` 和 `Anxiety`。

#r-code("# Create matrix\ntc.mat <- vec2symMat(tau.coefs)\n\n# Label rows and columns\ndimnames(tc.mat)[[1]] <- dimnames(tc.mat)[[2]] <- c(\"Stress\", \n                                                    \"Anxiety\")\n\ntc.mat")

我们现在更好地理解了三个 $τ^2$ 值的含义：它们代表矩阵对角线中研究间方差（异质性）。在其他两个字段中，矩阵显示了压力和焦虑之间的估计协方差。鉴于协方差只是相关性的非标准化版本，我们可以使用 `cov2cor` 函数将这些值转换为相关性。

#r-code("cov2cor(tc.mat)")

我们看到，从逻辑上讲，矩阵对角线元素的相关性为 1。对压力和焦虑的影响之间的相关性为 $r_("S,A")$ = 0.45。这是一个有趣的发现：它表明治疗对感知压力的影响与其对焦虑的影响之间存在正相关关系。我们可以说，对压力有较高效果的治疗似乎对焦虑也有较高效果。

值得注意的是，`m.mv`摘要中呈现的置信区间是Wald型区间（参见Knapp-Hartung Adjustments）。这种 Wald 型区间有时可能不准确，特别是在小样本@diciccio1996bootstrap#h(0pt) 中。因此，通过使用“基于可能性的”置信区间以另一种方式构建置信区间可能很有价值。我们可以通过重新运行`meta`函数并另外指定`intervals.type = "LB"`来获取这些CI。

#r-code("m.mv <- meta(y = cbind(Stress, Anxiety), \n             v = cbind(Stress_var, Covariance, Anxiety_var),\n             data = ThirdWaveMV,\n             intervals.type = \"LB\")")

我们已经看到，m.mv 的输出包含研究间异质性 $τ^2$ 的非零估计。因此，我们可以得出结论，我们刚刚拟合的模型是随机效应模型。 `meta` 函数自动使用随机效应模型。考虑到我们输出中的 $I^2$ 值，我们可以得出结论，这确实足够了。但是，如果我们无论如何都想拟合固定效应模型，我们可以通过重新运行分析并添加参数 `RE.constraints = matrix(0, nrow=2, ncol=2)` 来实现。这将创建一个 0 矩阵，将所有 $τ^2$ 值限制为零：

#v(2.0mm)

#r-code("m.mv <- meta(y = cbind(Stress, Anxiety), \n             v = cbind(Stress_var, Covariance, Anxiety_var),\n             data = ThirdWaveMV,\n             RE.constraints = matrix(0, nrow=2, ncol=2))")


=== 11.2.3　可视化结果

要绘制多元荟萃分析模型，我们可以使用 `plot` 函数。我们还制定了一些额外的规范来改变绘图的外观。如果您想查看所有样式选项，可以将 `?metaSEM::plot.meta` 粘贴到控制台，然后按 Enter。

#v(2.0mm)

#r-code("plot(m.mv, \n     axis.labels = c(\"Perceived Stress\", \"Anxiety\"), \n     randeff.ellipse.col = \"#014d64\",\n     univariate.arrows.col = \"gray40\",\n     univariate.arrows.lwd = 9,\n     univariate.polygon.col = \"gray40\",\n     estimate.ellipse.col = \"gray40\",\n     estimate.col = \"firebrick\")")

#fig-block((image("../figures/ch11_ch11-0111_0_forest_metasem.png", width: 70%),), [图 11.7　多元元分析的双变量效应量及置信区域图])

让我们回顾一下我们所看到的。该图有两个轴：x 轴显示对压力的影响，y 轴显示对焦虑的影响。我们还看到了两种结果的汇总效应及其 95% 置信区间，以黑色菱形表示。

在图的中间，两个变量的汇总效应显示为红色菱形。较小的蓝色椭圆代表我们的汇总效应的 95% 置信区间；而较大的黑色椭圆描绘了 95% #strong[预测] 区间 (第 5.2 节)#footnote[这些预测区间（或“合理值区间”）基于与 #strong[meta] 和 #strong[metafor] 使用的公式不同的公式 [$hat(μ) ± 1.96 × hat(τ)$, \@raudenbush2009pi]（第 5.2 节 中的方程 5.7），导致稍微更窄的间隔。]

最后，黑点显示各个研究，其中带虚线的椭圆代表 95% 置信区间。


== 11.3　验证性因素分析 <cfa>

验证性因子分析 (CFA) 是一种流行的 SEM 方法，其中指定观察到的变量如何与假设的潜在变量@thompson2004exploratory[chapters 1.1 and 1.2]#h(0pt)相关。 CFA 通常用于评估问卷或其他类型评估的心理测量特性。它允许研究人员确定评估的变量是否确实测量了他们想要测量的潜在变量，以及几个潜在变量如何相互关联。

对于常用的问卷，通常有很多实证研究来报告不同问卷项目之间的相关性。此类数据可用于荟萃分析 SEM。这使我们能够根据所有可用的证据评估哪种潜在因素结构是最合适的。

在这个例子中，我们想要确认（虚构的）睡眠问题问卷的潜在因素结构。假设问卷测量的是表征睡眠问题的两个不同的潜在变量：#strong[失眠]和#strong[疲倦]。 Koffel 和 Watson @koffel2009two#h(0pt) 认为睡眠问题确实可以通过这两个潜在因素来描述。

为了练习荟萃分析 CFA，我们模拟了 11 项研究的结果，其中评估了我们想象的睡眠问卷。我们将这个数据集命名为`SleepProblems`。每项研究都包含通过我们的问卷直接测量的睡眠投诉症状之间的相互关系。这些测量指标包括睡眠质量、睡眠潜伏期、睡眠效率、日间功能障碍和#strong[睡眠过多]（即睡得太多）。我们假设前三个症状是相关的，因为它们都将失眠作为潜在变量来衡量，而白天功能障碍和嗜睡是相关的，因为它们是倦怠因素的症状。

以图形模型表示的建议结构如下所示#footnote[请注意，路径图中的标签有些“特殊”，以便稍后更容易识别模型的相关组件。]：

#fig-block((image("../figures/ch11_ch11-0121_0_CFA_Graph-1_sep.png", width: 60%),), [图 11.8　睡眠问题问卷的验证性因子分析模型图])


=== 11.3.1　数据准备

让我们首先看一下我们想要用于模型的 `SleepProblems` 数据。该数据集具有特殊的结构：它是一个 `list` 对象，包含 (1) 另一个 `list` 矩阵和 (2) 一个数值向量。列表是一种非常通用的_R_对象，允许将不同元素绑定到一个大对象中。可以使用 `$` 运算符像数据帧一样访问列表。 `names`函数可用于打印列表中对象的名称。

#callout("boxdmetar", [#strong[“SleepProblems”数据集]])[
#v(2.0mm)

`SleepProblems` 数据集是 #strong[dmetar] 包的一部分。如果您已安装 #strong[dmetar] 并从库中加载它，则运行 `data(SleepProblems)` 会自动将数据集保存在您的 #emph[R] 环境中。然后数据集就可以使用了。

#v(2.0mm)

如果您还没有安装#strong[dmetar]，您可以从#link("https://www.protectlab.org/meta-analysis-in-r/data/SleepProblems.rda")[Internet]下载数据集作为\_.rda\_文件，将其保存在您的工作目录中，然后在R Studio窗口中单击它以导入它。
]

#r-code("data(SleepProblems)\nnames(SleepProblems)")

我们看到列表包含两个元素，我们实际的`data`和`n`，即每个研究的样本量。 `data`对象本身就是一个`list`，因此我们还可以使用`names`函数获取其内容的名称。

#r-code("names(SleepProblems$data)")

#r-output("## [1] \"Coleman et al. (2003)\"  \"Salazar et al. (2008)\" \n## [3] \"Newman et al. (2016)\"   \"Delacruz et al. (2009)\"\n## [5] \"Wyatt et al. (2002)\"    \"Pacheco et al. (2016)\"\n## [...]")

还可以使用 `$` 运算符显示 `data` 中的特定元素。

#r-code("SleepProblems$data$`Coleman et al. (2003)`")

`data` 列表包含 11 个元素，每个元素对应 11 项纳入的研究。仔细看看科尔曼等人。 (2003) 研究表明，数据存储为具有五个变量的相关矩阵。矩阵中的每一行和每一列都对应于我们的调查问卷评估的睡眠投诉症状之一。

科尔曼等人。 (2003) 研究包含报告的每种症状组合的相关性。但是，也可以使用某些字段中存在缺失值（编码为 `NA`）的研究。这是因为元分析 SEM 可以处理缺失的数据——至少在某种程度上。

在我们继续之前，让我们快速展示一下如何自己构建这样一个列表。假设我们已经提取了两项研究的相关矩阵，并将其作为数据帧导入到 #emph[R] 中。假设这些数据框称为`df1`和`df2`，我们可以使用以下“配方”来创建适合进一步分析的`list`对象。

#v(2.0mm)

#r-code("# Convert both data.frames to matrices\nmat1 <- as.matrix(df1)\nmat2 <- as.matrix(df2)\n\n# Define the row labels\ndimnames(mat1)[[1]] <- c(\"Variable 1\", \"Variable 2\", \"Variable 3\")\ndimnames(mat2)[[1]] <- c(\"Variable 1\", \"Variable 2\", \"Variable 3\")\n\n# Bind the correlation matrices together in a list\ndata <- list(mat1, mat2)\nnames(data) <- c(\"Study1\", \"Study2\")\n\n# Define sample size of both studies\nn <- c(205, # N of study 1\n       830) # N of study 2\n\n# Bind matrices and sample size together\ncfa.data <- list(data, n)")


=== 11.3.2　模型规范

为了指定我们的 CFA 模型，我们必须使用我们之前提到的 RAM 规范和两阶段元分析 SEM 过程。 #strong[metaSEM] 包包含两个阶段 `tssem1` 和 `tssem2` 中每个阶段的单独函数。第一个函数汇集了所有研究的相关矩阵，第二个函数将建议的模型与数据进行拟合。


==== 第 1 阶段

在第一阶段，我们使用 `tssem1` 函数汇集相关矩阵。我们必须在函数中指定四个重要的参数。

- #strong[`Cov`]。我们想要池化的相关矩阵的`list`。请注意，列表中的所有相关矩阵都需要具有相同的结构。
- #strong[`n`]。包含每个研究的样本量的数值向量，其顺序与 `Cov` 中包含的矩阵相同。
- #strong[`method`]。指定我们是否要使用固定效应模型（`"FEM"`）或随机效应模型（`"REM"`）。
- #strong[`RE.type`]。当使用随机效应模型时，这指定了如何估计随机效应。默认值为 `"Symm"`，它估计所有 $τ^2$ 值，包括两个变量之间的协方差。当设置为 `"Diag"` 时，仅估计随机效应矩阵的对角线元素。这意味着我们假设随机效应是独立的。尽管 `"Diag"` 会产生高度简化的模型，但它通常是更可取的，因为需要估计的参数较少。当变量数量较多或研究数量较少时，这一点尤其有意义。

在我们的示例中，我们假设一个随机效应模型，并使用 `RE.type = "Diag"`。我将模型保存为`cfa1`，然后调用`summary`函数来检索输出。

#r-code("cfa1 <- tssem1(SleepProblems$data, \n               SleepProblems$n, \n               method=\"REM\",\n               RE.type = \"Diag\")\n\nsummary(cfa1)")

[...]
系数：
 估计标准误差 lbound ubound z 值 Pr(\>|z|) 
截距1 0.444 0.057 0.331 0.557 7.733 \< 0.001 #strong[\*
截距2 0.478 0.042 0.394 0.561 11.249 \< 0.001 ]\*
截距3 0.032 0.071 -0.106 0.172 0.459 0.645 
截距4 0.132 0.048 0.038 0.227 2.756 0.005 #strong[ 
截距5 0.509 0.036 0.438 0.581 13.965 \< 0.001 ]\*
截距6 0.120 0.040 0.040 0.201 2.954 0.003 #strong[ 
截距7 0.192 0.060 0.073 0.311 3.170 0.001 ] 
截距8 0.221 0.039 0.143 0.298 5.586 \< 0.001 #strong[\*
截距9 0.189 0.045 0.100 0.279 4.163 \< 0.001 ]\*
截距10 0.509 0.023 0.462 0.556 21.231 \< 0.001 #strong[\*
Tau2\_1\_1 0.032 0.015 0.002 0.061 2.153 0.031 \* 
Tau2\_2\_2 0.016 0.008 0.000 0.032 1.963 0.049 \* 
Tau2\_3\_3 0.049 0.023 0.003 0.096 2.091 0.036 \* 
Tau2\_4\_4 0.019 0.010 0.000 0.039 1.975 0.048 \* 
Tau2\_5\_5 0.010 0.006 -0.001 0.022 1.787 0.073 。 
Tau2\_6\_6 0.012 0.007 -0.002 0.027 1.605 0.108 
Tau2\_7\_7 0.034 0.016 0.001 0.067 2.070 0.038 \* 
Tau2\_8\_8 0.012 0.006 -0.000 0.025 1.849 0.064 。 
Tau2\_9\_9 0.017 0.009 -0.001 0.036 1.849 0.064 。 
Tau2\_10\_10 0.003 0.002 -0.001 0.008 1.390 0.164 
---
西尼夫。代码： 0 ‘]#emph[’ 0.001 ‘]#emph[’ 0.01 ‘]’ 0.05 ‘.’ 0.1 ‘ ’ 1
[...]

异质性指数（基于估计的 Tau2）：
 估计
截距 1：I2（Q 统计量）0.9316
截距2：I2（Q统计量）0.8837
截距3：I2（Q 统计量）0.9336
截距4：I2（Q 统计量）0.8547
截距5：I2（Q统计量）0.8315
截距6：I2（Q 统计量）0.7800
截距7：I2（Q 统计量）0.9093
截距8：I2（Q 统计量）0.7958
截距9：I2（Q 统计量）0.8366
截距 10：I2（Q 统计量）0.6486

[...]
OpenMx status1: 0（“0”或“1”：优化被认为很好。
其他值可能表明存在问题。）

查看 `OpenMx status` 可以确认模型估计值是值得信赖的。为了使结果更容易理解，我们可以使用 `coef` 函数提取固定效应（我们估计的合并相关性）。然后，我们使用 `vec2symMat` 从系数中创建一个对称矩阵，并添加维度名称以便于解释。

#v(2.0mm)

#r-code("# Extract the fixed coefficients (correlations)\nfixed.coefs <- coef(cfa1, \"fixed\")\n\n# Make a symmetric matrix\nfc.mat <- vec2symMat(fixed.coefs, diag = FALSE)\n\n# Label rows and columns\ndimnames(fc.mat)[[1]] <- c(\"Quality\", \"Latency\", \n                           \"Efficiency\", \"DTDysf\", \"HypSomnia\")\ndimnames(fc.mat)[[2]] <- c(\"Quality\", \"Latency\", \n                           \"Efficiency\", \"DTDysf\", \"HypSomnia\")\n\n# Print correlation matrix (3 digits)\nround(fc.mat, 3)")

#v(2.0mm)

我们现在可以看到变量的合并相关矩阵。回顾模型输出，我们还发现所有相关系数均显着（$p<$ 0.05），除了一个：睡眠质量与日间功能障碍之间的相关性不显着。从我们假设的模型的角度来看，这是有道理的，因为我们期望这些变量加载到不同的因素上。我们还看到不同估计的$I^2$值非常大（65-93%）。


==== 第 2 阶段

合并相关矩阵后，现在是时候确定我们提出的因子模型是否很好地拟合数据。为了指定我们的模型，这次我们必须使用 RAM 公式，并指定 $bold(A)$、$bold(S)$ 和 $bold(F)$ 矩阵。要填充每个矩阵中的字段，通常最好先构造一个空矩阵。从结构上来说，我们定义的所有矩阵不仅包含观察到的变量，还包含假设的潜在变量`f_Insomnia`和`f_Lassitude`。以下是我们如何创建零矩阵作为起点：

#v(2.0mm)

#r-code("# Create vector of column/row names\ndims <- c(\"Quality\", \"Latency\", \"Efficiency\", \n          \"DTDysf\", \"HypSomnia\", \"f_Insomnia\", \"f_Lassitude\")\n\n# Create 7x7 matrix of zeros\nmat <- matrix(rep(0, 7*7), nrow = 7, ncol = 7)\n\n# Label the rows and columns\ndimnames(mat)[[1]] <- dimnames(mat)[[2]] <- dims\nmat")

#r-output("##             Qlty Ltncy Effcncy DTDysf HypSmn f_Insmn f_Lsstd\n## Quality        0     0       0      0      0       0       0\n## Latency        0     0       0      0      0       0       0\n## Efficiency     0     0       0      0      0       0       0\n## DTDysf         0     0       0      0      0       0       0\n## HypSomnia      0     0       0      0      0       0       0\n## f_Insomnia     0     0       0      0      0       0       0\n## f_Lassitude    0     0       0      0      0       0       0")

$bold(A)$ #strong[矩阵]

在 $bold(A)$ 矩阵中，我们在模型中指定不对称（即单个）箭头。每个单箭头从列变量开始，到列与行变量条目相交的位置结束。所有其他不代表箭头的字段均填充为`0`。

我们指定必须通过向$bold(A)$ 矩阵添加字符串来“估计”箭头。该字符串以优化过程的起始值（通常在 0.1 到 0.3 之间）开头，后跟 `*`。在 `*` 符号之后，我们指定该值的标签。如果 $bold(A)$ 矩阵中的两个字段具有相同的标签，这意味着我们假设这些字段具有相同的值。

在我们的示例中，我们对所有估计箭头使用 0.3 的起始值，并根据我们之前介绍的路径图标记字段。

#v(2.0mm)

#r-code("A <- matrix(c(0, 0, 0, 0, 0, \"0.3*Ins_Q\", 0          ,\n              0, 0, 0, 0, 0, \"0.3*Ins_L\", 0          ,\n              0, 0, 0, 0, 0, \"0.3*Ins_E\", 0          ,\n              0, 0, 0, 0, 0, 0          , \"0.3*Las_D\",\n              0, 0, 0, 0, 0, 0          , \"0.3*Las_H\",\n              0, 0, 0, 0, 0, 0          , 0          ,\n              0, 0, 0, 0, 0, 0          , 0\n              ), nrow = 7, ncol = 7, byrow=TRUE)\n\n# Label columns and rows\ndimnames(A)[[1]] <- dimnames(A)[[2]] <- dims")

最后一步是将 $bold(A)$ 矩阵插入到 `as.mxMatrix` 函数中，使其可用于第 2 阶段模型。

#r-code("A <- as.mxMatrix(A)")

$bold(S)$ #strong[矩阵]

在 $bold(S)$ 矩阵中，我们指定要估计的方差。在我们的示例中，这些是所有观察到的变量的方差，以及两个潜在因素之间的相关性。首先，我们将潜在因子与其自身的相关性设置为 1。此外，我们对观测变量的方差使用起始值 0.2，对相关性使用起始值 0.3。所有这些都可以使用以下代码指定：

#v(2.0mm)

#r-code("# Make a diagonal matrix for the variances\nVars <- Diag(c(\"0.2*var_Q\", \"0.2*var_L\", \n               \"0.2*var_E\", \"0.2*var_D\", \"0.2*var_H\"))\n\n# Make the matrix for the latent variables\nCors <- matrix(c(1, \"0.3*cor_InsLas\",\n                 \"0.3*cor_InsLas\", 1),\n               nrow=2, ncol=2)\n\n# Combine\nS <- bdiagMat(list(Vars, Cors))\n\n# Label columns and rows\ndimnames(S)[[1]] <- dimnames(S)[[2]] <- dims")

我们再次使用 `as.mxMatrix` 转换矩阵。

#r-code("S <- as.mxMatrix(S)")

$bold(F)$ #strong[矩阵]

最后，$bold(F)$ 矩阵很容易指定。在观察变量的对角线元素中，我们填写 1。在其他地方，我们使用 0。此外，我们只选择矩阵中至少有一个元素不为零的行（即最后两行被删除，因为它们只包含零）。

#r-code("# Construct diagonal matrix\nF <- Diag(c(1, 1, 1, 1, 1, 0, 0))\n\n# Only select non-null rows\nF <- F[1:5,]\n\n# Specify row and column labels\ndimnames(F)[[1]] <- dims[1:5]\ndimnames(F)[[2]] <- dims\n\nF <- as.mxMatrix(F)")


=== 11.3.3　模型拟合

现在，是时候将我们提出的模型与汇总数据相匹配了。为此，我们使用 `tssem2` 函数。我们只需提供第一阶段模型`cfa1`、三个矩阵，并指定`diag.constraints=FALSE`（因为我们没有拟合中介模型）。我们将结果对象保存为`cfa2`，然后使用`summary`访问它。

#v(2.0mm)

#r-code("cfa2 <- tssem2(cfa1, \n               Amatrix = A, \n               Smatrix = S, \n               Fmatrix = F, \n               diag.constraints = FALSE)\nsummary(cfa2)")

#r-output("## [...]\n## Coefficients:\n##            Estimate Std.Error lbound ubound z value Pr(>|z|)    \n## Las_D         0.688     0.081  0.527  0.848   8.409  < 0.001 ***\n## Ins_E         0.789     0.060  0.670  0.908  13.026  < 0.001 ***\n## Las_H         0.741     0.088  0.568  0.914   8.384  < 0.001 ***\n## Ins_L         0.658     0.053  0.553  0.763  12.275  < 0.001 ***\n## Ins_Q         0.613     0.051  0.512  0.714  11.941  < 0.001 ***\n## cor_InsLas    0.330     0.045  0.240  0.419   7.241  < 0.001 ***\n## ---\n## Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1\n## \n## Goodness-of-fit indices:\n##                                                Value\n## Sample size                                3272.0000\n## Chi-square of target model                    5.2640\n## DF of target model                            4.0000\n## p value of target model                       0.2613\n## [...]\n## RMSEA                                         0.0098\n## RMSEA lower 95% CI                            0.0000\n## RMSEA upper 95% CI                            0.0297\n## [...]\n## OpenMx status1: 0 (\"0\" or \"1\": The optimization is considered fine.\n## Other values indicate problems.)")

我们看到`OpenMx status`是`0`，这意味着优化效果很好。在输出中，我们提供了两个潜在因素与观察到的症状之间路径的估计值，例如倦怠$→$日间功能障碍 (`Las_D`) 的值为 0.69。我们还看到，根据模型，两个潜在因子之间存在显着相关性：$r_("Ins,Las")$ = 0.33。

然而，最重要的是，我们需要检查假设的模型与我们的数据的拟合程度。这可以通过查看 `Goodness-of-fit indices` 来实现。我们看到拟合优度检验#strong[不]显着，$χ^2_4=$ 5.26，$p=$ 0.26。与其他统计测试相反，这个结果是我们所期望的，因为这意味着我们接受我们的模型#strong[很好]拟合数据的零假设。

此外，我们看到#strong[均方根近似误差] (RMSEA) 值为 0.0098。根据经验，当模型的 RSMEA 值低于 0.05 时，可以认为模型能够很好地拟合数据，值越小表明拟合效果越好 @rmsea#h(0pt)。因此，这个拟合优度指数也表明该模型很好地拟合了我们的数据。

#callout("boximportant", [#strong[替代型号]])[
#v(2.0mm)

SEM 研究中的一个常见问题是，研究人员往往只关注自己提出的模型，以及它是否与数据吻合良好。如果发现假设的模型与数据非常吻合，许多研究人员往往会直接得出结论：数据证明了他们的理论。

这是有问题的，因为多个模型可以很好地拟合相同的数据。因此，有必要检查替代模型假设和结构。如果替代模型也能很好地拟合数据，那么我们提出的结构是否真的是“正确”的结构就变得不太清楚了。
]


=== 11.3.4　路径图

模型拟合后，#strong[metaSEM] 使我们可以轻松地以图形方式对其进行可视化。然而，要绘制路径图，我们首先必须安装并加载#strong[semPlot]包@semplot#h(0pt)。

#v(2.0mm)

#r-code("library(semPlot)")

要绘制模型，我们必须将其转换为 #strong[semPlot] 可以使用的格式。这可以使用 `meta2semPlot` 函数来完成。

#v(2.0mm)

#r-code("cfa.plot <- meta2semPlot(cfa2)")

然后我们可以使用 #strong[semPlot] 中的 `semPaths` 函数来生成图表。该函数有很多参数，可以通过在控制台中输入`?semPaths`，然后按 Enter 来访问这些参数。这是我们的代码和结果图：

#v(2.0mm)

#r-code("# Create Plot labels (left to right, bottom to top)\nlabels <- c(\"Sleep\\nQuality\",\n            \"Sleep\\nLatency\",\n            \"Sleep\\nEfficiency\",\n            \"Daytime\\nDysfunction\",\n            \"Hyper-\\nsomnia\",\"Insomnia\", \n            \"Lassitude\")\n\n# Plot\nsemPaths(cfa.plot, \n         whatLabels = \"est\", \n         edge.color = \"black\", \n         nodeLabels = labels,\n         sizeMan = 10, \n         sizeLat = 10, \n         edge.label.cex = 1)")

#fig-block((image("../figures/ch11_ch11-0204_0_cfa.png", width: 65%),), [图 11.9　验证性因子分析路径系数图])

#callout("boxinfo", [#strong[进一步阅读]])[
#v(2.0mm)

我们在本章中介绍的内容最多应该被视为元分析 SEM 的基本介绍。有关此方法的更详细的讨论可以在 Mike Cheung 的权威著作 #strong[元分析：结构方程建模方法] @cheung2015meta#h(0pt) 中找到。本书还描述了我们尚未涵盖的各种其他类型的元分析结构方程模型，并描述了如何使用 #emph[R] 来实现它们。

#v(2.0mm)

如果您正在寻找更短（且可公开访问）的资源，您可以查看 #strong[metaSEM] 包小插图。该小插图简要讨论了元分析 SEM 背后的理论，并包含几个带有 #emph[R] 的插图。加载 #strong[metaSEM] 后，可以通过在控制台中运行 `vignette("metaSEM")` 从互联网下载插图。
]

#align(right)[#text(fill: accent)[■]]


== 11.4　问题与解答

#callout("boxquestion", [#strong[测试您的知识！]])[
#v(4.0mm)

+ 什么是结构方程建模，有什么用？

#v(-2.0mm)

+ SEM 可以通过哪两种方式表示？

#v(-2.0mm)

+ 从 SEM 角度描述随机效应荟萃分析。

#v(-2.0mm)

+ 什么是多元荟萃分析，什么时候有用？

#v(-2.0mm)

+ 当我们发现我们提出的元分析 SEM 很好地拟合数据时，这是否自动意味着该模型是“正确”的？

#v(4.0mm)

#strong[这些问题的答案列于本书末尾的#link("https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/qanda.html#qanda11")[附录A]。]
]


== 11.5　总结

- 结构方程模型 (SEM) 是一种统计技术，可用于测试观察到的（即明显的）变量和未观察到的（即潜在的）变量之间的#strong[复杂关系]。
- 荟萃分析基于多级模型，因此也可以从 SEM 角度制定。这可用于将随机效应荟萃分析“复制”为结构方程模型。然而，更重要的是，这使我们能够进行荟萃分析，对观察到的效应大小之间更复杂的关系进行建模。例如，
- 荟萃分析 SEM 可用于执行#strong[多变量荟萃分析]。在多变量荟萃分析中，联合估计两个或多个结果，同时考虑两个结果测量之间的相关性。
- 荟萃分析 SEM 的另一个应用是#strong[验证性因素分析]。为了测试提议的因子模型在所有纳入研究中的拟合度，必须使用两步程序。在第一阶段，汇总各个研究的相关矩阵。然后，使用这个合并的相关矩阵来拟合假设的 SEM。
