// 第 4 章  Overfitting, Model Tuning, and Evaluation of Prediction Performance
// 自动生成，请勿手改；修改 translated/ch04_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 4 章　过拟合、模型调优与预测性能评估

== 4.1　过拟合与欠拟合问题

当统计机器学习模型对训练数据集学得"太好",以至于在未见过的数据集上表现很差时,就发生了过拟合现象。换句话说,这意味着预测值与训练数据集中的真实观测值吻合得过好,从而产生所谓的过拟合。当统计机器学习模型学习到训练数据中的系统性部分和噪声(随机波动)部分,以至于对模型在新数据上的性能产生负面影响时,就会发生过拟合。这意味着统计机器学习模型既很好地适应了训练数据中的噪声,也很好地适应了其中的信号。问题在于,这些概念并不适用于独立(新)数据,并且会负面地影响模型的泛化能力。从较复杂(具有更大灵活性)的统计机器学习模型中学习损失函数时,过拟合更有可能发生。出于这个原因,许多非参数统计机器学习模型还在损失函数中加入约束,以改进统计机器学习模型的学习过程。例如,后面将要提到的人工神经网络(ANN)是一种非常灵活的非参数统计机器学习模型,容易对训练数据过拟合。这一问题可以通过丢弃(dropout,即将一定比例的隐藏单元权重设为零)来解决,以避免过拟合。

另一方面,当统计机器学习模型中包含的预测变量很少,即模型非常简单,无法很好地刻画主要数据模式的完整图景时,就会出现欠拟合现象。当训练数据集太小或不能代表总体数据时,也会出现这个问题。欠拟合模型对训练数据的拟合效果很差,因此不能期望它能令人满意地预测新数据点。这意味着在未见数据上的预测很弱,因为个体被视为不熟悉训练数据集的"陌生人"。

考虑平面上的一系列散点 $(y_1, x_1), dots, (y_n, x_n)$,我们想用一种统计机器学习方法去拟合它们。这意味着我们在寻找最佳的 $f(x_i)$,以解释响应变量 $(y_i)$ 与预测变量 $(x_1, dots, x_n)$ 之间的既有关系。假设我们对 $f(x_i)$ 有三种选择:M1 是图 4.1a 所示的简单模型;M2 是图 4.1b 所示的中间模型;M3 是图 4.1c 所示的复杂模型。

#figx("figures/ch04_4_Fig1.png", "4.1", [用于分类的三种模型示意图:(a) 欠拟合的 M1;(b) 适度拟合的 M2;(c) 过拟合的 M3], width: 16.30cm)

在分类框架下,图 4.1 的第一个面板(左侧面板 a)显示出一种不令人满意的拟合(欠拟合),因为直线没有覆盖图中的大部分点(具有高偏差)。因此,我们预计该模型 M1 对未见数据的预测表现会很差。相比之下,图 4.1 的面板 c 显示出几乎完美的拟合,因为预测直线覆盖了所有数据点。虽然乍一看你可能会认为模型 M3 在预测未见数据时会表现良好,但实际上并非如此,因为预测直线同时覆盖了所有噪声点和信号点(过拟合);由于这种模型复杂且方差大,它在预测未来数据时同样表现很差。因此,预测未见数据的最佳选择是模型 M2(图 4.1 面板 b),因为它足够好地刻画了主要(平滑)模式,在代表明显数据模式的同时保持了偏差与方差之间的平衡。出于这个原因,拟合良好的模型是忠实代表数据中所寻求的主要模式、同时忽略训练数据中个别特性的模型。因此,拟合良好的模型在测试集上的准确率应当接近其基于训练数据集的准确率,即模型在测试集上的准确率应大致等于其在训练集上的准确率。相比之下,过拟合模型在测试数据集上的准确率将远离其基于训练数据集的准确率范围,并且通常其在训练集上的预测性能非常高(好),而在测试集上的预测性能则很低(差)(Ratner 2017)。

过拟合悖论被定义为:复杂模型包含更多关于训练数据的信息,但包含更少关于测试数据(我们想要预测的未来数据)的信息。在统计机器学习中,过拟合是一个重要问题,会导致研究中出现一些严重问题:(a) 一些看似统计显著的关系其实只是噪声;(b) 相对于所提供的数据量,统计机器学习模型的复杂度非常高;(c) 模型总体上不可复制,并且预测效果很差。

由于开发和实施统计机器学习方法的主要目标是预测未用于训练统计机器学习算法的未见数据,研究者主要关注的是最小化测试误差(适用于未来样本的泛化误差),而不是最小化适用于训练算法所用观测数据的训练误差。

根据 Shalev-Shwartz 和 Ben-David(2014),如果学习失败,可以采取以下一些途径:

#listblock(
  [1.], [增加训练集的样本量。],
  [2.], [通过以下方式修改假设:(a) 扩大它;(b) 缩小它;(c) 完全改变它;(d) 改变所使用的参数。我们把假设理解为正在评估的模型及其参数。这一点对于为你的数据获得一个合理的模型非常重要。],
  [3.], [改变数据的特征表示。],
  [4.], [改变所使用的统计机器学习算法。],
)

== 4.2　预测准确性与模型可解释性之间的权衡

准确性是统计机器学习模型做出正确预测的能力,复杂性更高(称为灵活模型)的模型在准确性方面更好,而简单、复杂性较低的模型(称为不灵活模型)准确性较低但可解释性更强。可解释性表明模型在多大程度上允许人类理解自然现象。出于这些原因,当研究的目的是预测时,应使用灵活模型;然而,当研究的目的是推断时,不灵活模型更合适,因为它们更容易解释响应变量与预测变量之间的关系。随着统计机器学习模型复杂度的增加,偏差减小而方差增大。因此,当统计机器学习模型中包含更多参数时,模型的复杂度增加,方差成为主要关注点,而偏差则稳步下降。例如,James 等(2013)指出,线性回归模型是一种相对不灵活的方法,因为它只生成线性函数,而支持向量机方法是最灵活的统计机器学习方法之一。

在给出偏差与方差之间权衡的解析解释之前,我们必须理解这两个概念的含义。偏差是我们的统计机器学习模型的期望预测与真实观测值之间的差异。例如,假设你对某个城市进行民调,该城市一半人口是高收入者,另一半是低收入者。如果你收集的样本全是高收入者,你就会得出整个城市都是高收入的结论。这意味着你的结论有很大偏差,因为你只抽样了高收入者。另一方面,误差方差是指使用不同训练数据集时目标函数估计值会发生变化的程度。换句话说,误差方差考虑了在相同训练集下不同重复之间预测的偏离。理想情况下,当误差方差低的统计机器学习模型进行预测时,即使从一个训练数据集换到另一个,预测值也应几乎保持不变;然而,如果模型方差高,则统计机器学习方法的预测值会受到数据集取值的影响。我们用靶心图给出偏差与方差的直观可视化(见图 4.2)。我们假设靶心是一个能够完美预测正确答案的统计机器学习模型。随着我们远离靶心,预测就变差。假设我们可以重复整个统计机器学习建模过程,从而在靶上得到若干次独立的命中。每次命中代表在给定所收集训练数据的随机变异下,我们的统计机器学习模型的一次个别实现。有时我们能够准确预测感兴趣的观测,因为训练数据中捕获了有代表性的样本;而另一些时候我们得到不可靠的预测,因为训练数据可能充满了离群值或非代表性值。高偏差、低偏差与高方差、低方差所组合出的四种情形如图 4.2 所示。

#figx("figures/ch04_4_Fig2.png", "4.2", [不同偏差与方差水平的图形表示], width: 10.40cm)

Burger(2018)总结认为,最佳情形是低偏差和低方差,因为样本是对总体的可接受代表(图 4.2);而在高偏差和低方差情形下,样本相当一致,但并非特别能代表总体(图 4.2)。然而,当低偏差和高方差时,样本在一致性方面差异很大,只有部分可能代表总体(图 4.2)。最后,在高偏差和高方差下,样本有一定一致性,但不太可能代表总体(图 4.2)。

如果我们把试图预测的变量记为 $y$,把协变量记为 $x_i$,可以假设 $y$ 与 $x_i$ 之间存在关系,如第 1 章式(1.1)所给出的关系,其中误差项服从均值为零、方差为 $sigma^2$ 的正态分布。使用二次损失函数时,新观测值 $x$ 的期望预测误差由 Hastie 等(2008, 第 223 页)给出:

#eqn(none)[$ E (y - hat(f) {bold(x)_i})^2 = E (y - f {bold(x)_i})^2 + (E (hat(f) {bold(x)_i}) - f {bold(x)_i})^2 + E {hat(f) (bold(x)_i) - E (hat(f) {bold(x)_i})}^2\
 = "Var" \( y \) + ["Bias" (hat(f) {bold(x)_i})]^2 + "Var" (hat(f) (bold(x)_i))\
 = "Var" (epsilon.alt) + ["Bias" (hat(f) {bold(x)_i})]^2 + "Var" (hat(f) (bold(x)_i)) \, $]

其中 Bias 是对统计模型 $f$ 设定错误的结果。估计方差(第三项)是使用样本估计 $f$ 的结果。第一项是即使模型被正确设定并准确估计也会出现的误差(不可约误差)。该不可约误差是真实关系中的噪声项,本质上无法被任何模型消除。给定真实模型和无限数据来训练(校准)它,我们应该能够把偏差项和方差项都降到 0。然而,在不完美的模型和有限数据的现实世界中,最小化偏差与最小化方差之间存在权衡。上述分解揭示了解释性建模与预测性建模之间差异的一个根源:在解释性建模中,重点是最小化偏差,以获得对潜在理论最准确的表示。相比之下,预测性建模寻求最小化偏差与估计方差的组合,有时为了提高经验精度而牺牲理论准确性(Shmueli 2010)。

这四个方面影响着建模过程的每一步,使得在解释性情境和预测性情境下得到的 $f$ 明显不同。

假设 $f$ 是对关联构念 X 与 Y 的真实函数(F)的合理操作化。从理论—解释立场看,故意选择有偏的 $f^(*)$ 代替 $f$ 是很不可取的。然而,在预测方法下,选择 $f^(*)$ 比 $f$ 更可取。我们用统计模型 $y = beta_1 x_1 + beta_2 x_2 + beta_3 x_3 + epsilon$ 来说明这一点,假设它相对于 F 被正确设定。利用数据,我们得到估计模型 $hat(f)$,它具有以下性质:

#eqn(none)[$ "Bias" = 0 $]

#eqn(none)[$ "Var" (hat(f) (bold(x)_i)) = "Var" (hat(beta)_1 x_1 + hat(beta)_2 x_2 + hat(beta)_3 x_3) = sigma^2 bold(x)^("T") (bold(X) bold(X)^("T"))^(- 1) bold(x) \, $]

其中 $bold(x)$ 是向量 $bold(x) = [x_1, x_2, x_3]^("T")$,$bold(X)$ 是基于所有预测变量的设计矩阵。把偏差平方与方差相加,正如预期的那样得到预测误差(EPE)。

#eqn(none)[$ E (y - hat(f) {bold(x)_i})^2 = sigma^2 + 0 + sigma^2 bold(x)^("T") (bold(X) bold(X)^("T"))^(- upright(bold(1))) bold(x) = sigma^2 [1 + bold(x)^("T") (bold(X) bold(X)^("T"))^(- 1) bold(x)] . $]

作为比较,考虑设定不足的估计形式 $hat(f)^(*)(bold(x)_i) = x_1 hat(gamma)$。此时的偏差和方差为

偏差 $= E (hat(f) (bold(x)_i)) - f (bold(x)_i) = x_1 (x_1 x_1^("T"))^(- 1) x_1^("T") (beta_1 x_1 + beta_2 x_2 + beta_3 x_3) - (beta_1 x_1 + beta_2 x_2 + beta_3 x_3)$

$"Var"(hat(f) (bold(x)_i)) = sigma^2 x_1 (x_1 x_1^("T"))^(- 1) x_1^("T")$

把偏差平方与方差结合起来,EPE 等于

#eqn(none)[$ E (y - hat(f) {bold(x)_i})^2 = [x_1 (x_1 x_1^("T"))^(- 1) x_1^("T") (x_2 beta_2 + x_3 beta_3) - (x_2 beta_2 + x_3 beta_3)]^2 + sigma^2 [1 + x_1 (x_1 x_1^("T"))^(- 1) x_1^("T")] . $]

尽管设定不足的模型 $f^(*)(x_i)$ 的偏差大于 $f(x_i)$ 的偏差,但其方差可能更小,并且在某些情况下小到使设定不足模型的总体 EPE 更低。Wu 等(2007)给出了含多个预测变量的设定不足线性回归模型的一般结果。特别地,他们证明了当以下不等式成立时,漏掉 $q$ 个预测变量的设定不足模型具有更低的 EPE:

#eqn(none)[$ q sigma^2 > beta_2^("T") X_2^("T") (I - H_1) X_2 beta_2 $]

这意味着在以下情况下,设定不足的模型(以更低的 EPE 衡量)会产生更准确的预测:(a) 数据噪声很大(大的 $sigma^2$);(b) 被排除参数(在我们的例子中是 $beta_2$ 和 $beta_3$)的真实绝对值很小;(c) 预测变量高度相关;(d) 样本量小或遗漏变量的取值范围小(Shmueli 2010)。

Hagerty 和 Srinivasan(1991)很好地总结了这种情形:"我们注意到,应用研究中得出预测效度更高的模型'更真实'的结论,并不是有效的推断。本文表明,一个简约但不太真实的模型可以比一个更真实但不那么简约的模型具有更高的预测效度。"

== 4.3　交叉验证

交叉验证(CV)是一种模型选择或算法选择的策略。CV 包括对数据划分(至少一次)以估计每个算法的误差。一部分数据(训练集)用于训练每个算法,剩余部分(测试集)用于估计算法的误差。然后,CV 选择估计误差最小的算法。因此,CV 用于评估统计机器学习模型在样本外数据上的预测性能。该技术确保用于训练统计机器学习模型的数据与评估预测性能的测试数据集相互独立。它包括在不同划分上重复并记录由评估度量得到的算术平均值。在稍后更详细解释的 $k$ 折交叉验证中,这一过程总共重复 $k$ 次,每个折都有机会扮演测试数据的角色,其余 $k - 1$ 折用作训练数据。这样,我们得到预测误差的 $k$ 个不同估计。作为预测性能报告的是这些预测误差估计的平均值。CV 在数据分析中用于验证所实施模型的性能,其主要目标是预测,也用于估计将在实践中实施的统计学习模型的预测性能。换句话说,CV 评估统计机器学习模型对未用于训练的新的数据的泛化程度。CV 的结果很大程度上取决于训练集与测试集之间如何进行划分。因此,在以下各节中,我们给出在统计学习模型实施中更常用的 CV 类型。

=== 4.3.1　单次留出集方法

单次留出集或验证集方法包括将可用数据集随机划分为训练集和验证集或留出集(图 4.3)。用训练集训练统计机器学习模型,同时用留出集(测试集)研究该统计机器学习模型在未见数据上的表现如何。例如,80% 的数据可用于训练模型,剩余 20% 的数据用于测试模型。留出(验证)集方法的一个弱点是它只依赖一次训练—测试划分,其性能取决于数据如何划分为训练集和测试集。

#figx("figures/ch04_4_Fig3.png", "4.3", [留出集方法的示意图。一组观测被随机划分为训练集(包含个体 I40、I5、I82 等)和测试集(包含观测 I45、I88 等)。统计机器学习模型在训练集上拟合,并在验证集上评估其性能(James et al. 2013)], width: 16.30cm)

=== 4.3.2　$k$ 折交叉验证

在 $k$ 折 CV 中,数据集被随机划分为 $k$ 个互补的折(组),大小大致相等。其中一个子集用作测试数据,其余 $(k - 1)$ 个子集用作训练数据。然后用 $k - 1$ 折训练统计机器学习模型,剩余一折用于评估样本外预测性能。因此,统计机器学习模型使用不同的划分(折)作为测试集、剩余 $k - 1$ 折作为训练集进行 $k$ 次拟合。最后,得到 $k$ 折的算术平均值,并报告为统计机器学习模型的预测性能(见图 4.4)。这种方法非常准确,因为它把原始数据集划分成的 $k$ 个训练和测试数据集所产生的 $k$ 个拟合度量合并在一起,但代价是更多的计算资源。在实践中,折数的选择取决于数据集的测量,尽管 5 折或 10 折是最常见的选择。

#figx("figures/ch04_4_Fig4.svg", "4.4", [$k = 5$ 时互补子集的 $k$ 折交叉验证示意图], width: 16.30cm)

需要指出的是,为减少变异性,我们建议多次实施 $k$ 折 CV,每次使用不同的互补子集构成折;验证结果在各轮(次)之间进行合并(例如取平均),以给出统计机器学习模型预测性能的更好估计。

=== 4.3.3　留一交叉验证

留一(LOO)CV 非常简单,因为每个训练数据集都包含除一个个体之外的所有个体,而测试集只包含被排除的那个个体。因此,对于完整数据集中的 $n$ 个个体,我们有 $n$ 个不同的训练集和测试集。这种 CV 方案浪费的数据最少,因为训练集中只移除一个个体。

关于刚才解释的 $k$ 折交叉验证,这里构建 $n$ 个模型(来自 $n$ 个个体或样本)而不是 $k$ 个模型,其中 $n > k$。此外,每个模型在 $n - 1$ 个样本而非 $(k - 1)n / k$ 个样本上训练。在两种情况下,由于 $k$ 通常不太大且 $k < n$,LOO 的计算代价高于 $k$ 折交叉验证。就预测性能而言,LOO 对测试误差的估计通常产生高方差。因为 $n$ 个样本中有 $n - 1$ 个用于构建每个统计机器学习模型,由各折构建的模型彼此之间以及与在整个训练集上构建的模型几乎相同。然而,当所评估训练规模的学习曲线很陡时,5 折或 10 折交叉验证通常会高估泛化误差。

学习曲线(LC)被认为是监测员工接触新任务时表现的有效工具。LC 提供了随着任务重复而进行的学习过程的数学表示。在统计机器学习中,LC 是学习(纵轴)随经验(横轴)变化的折线图。学习曲线广泛用于统计机器学习中随时间增量学习(其参数)的算法,例如深度神经网络。总体而言,有相当多的经验证据表明,5 折或 10 折交叉验证应优先于 LOO。

=== 4.3.4　留 $m$ 交叉验证

留 $m$(LmO)CV 与 LOO 非常相似,因为它通过从完整集合中移除 $m$ 个样本来创建所有可能的训练/测试集。对于 $n$ 个样本,这产生 $mat(delim: "(", n, m)$ 对训练—测试集。与 LOO 和 $k$ 折不同,当 $m > 1$ 时测试集将会重叠。例如,在含四个样本(I1、I2、I3 和 I4)的数据集的留 2 交叉验证中,训练—测试集总数为 $mat(delim: "(", 4, 2) = 6$;这意味着六个训练—测试集为:\[I3, I4\] \[I1, I2\]、\[I2, I4\] \[I1, I3\]、\[I2, I3\] \[I1, I4\]、\[I1, I4\] \[I2, I3\]、\[I1, I3\] \[I2, I4\] 和 \[I1, I2\] \[I3, I4\],而训练集是各测试集的补集元素。

=== 4.3.5　随机交叉验证

在这种类型的 CV 中,划分(独立的训练—测试数据集划分)的数量由用户定义,划分越多越好。每个划分通过将整个数据集随机划分为两个子集生成:训练(TRN)数据集和测试(TST)数据集。分配给 TRN 和 TST 数据集的整个数据集百分比也由用户固定。例如,对于每个随机划分,用户可以决定将整个数据集的 80% 分配给 TRN 数据集,剩余 20% 分配给 TST 数据集。随机交叉验证与 $k$ 折交叉验证的不同之处在于划分不是互斥的;这意味着在随机交叉验证方法中,一个观测可以出现在多个划分中。因此,有些样本无法被评估,而另一些样本可以被评估多次,这意味着测试子集和训练子集可以重叠(Montesinos-López et al. 2018a, b)。为控制随机性以便复现,我们建议在随机数生成器中使用特定种子。我们建议使用至少十次随机划分,以获得预测性能估计的足够精度。

=== 4.3.6　留一组交叉验证

当个体被分组时(按环境、年份或甚至其他标准),留一组(LOGO)CV 很有用,其中组数 $g$ 至少为 2,用 $g - 1$ 个组的信息作为训练集,而剩余组的所有个体用作测试集。例如,在基因组选择背景下,当植物育种者有兴趣预测这些品系在另一环境中的表现时,相同(或不同)的品系常常在代表组的 $g$ 个环境或年份中评估。Jarquín 等(2017)在植物育种背景下将这种 CV 策略称为 CV1。在这种方法下,对每个 $g$ 组分别报告预测,因为科学家对每个环境的预测性能感兴趣。很多时候,组是所研究的年份,目的是预测一个完整年份的信息。然而,当组是年份,并且我们怀疑时间上接近的观测之间存在相当大的相关性时,就必须在"未来"观测上评估我们的统计机器学习模型对时间序列数据的表现。在这个意义上,训练集由之前的年份组成,用以预测随后的一年。该方法也可以视为 $k$ 折 CV 的一种变体,其中前几折用于训练统计机器学习模型,第 $(k + 1)$ 折是对应的测试集。该 CV 方法的主要区别在于,后续训练集是之前训练集的超集。此外,它把所有剩余数据添加到第一个训练划分中,该划分始终用于训练模型(见图 4.5)。

#figx("figures/ch04_4_Fig5.png", "4.5", [含 5 个年份的时间序列数据示意图,使用前一年预测下一年。然而,在一些实际应用中,我们不想把时间回溯得太远,因为回溯越远,训练集与测试集之间的关系就越弱], width: 16.30cm)

图 4.5 表明,在这种 CV 下,对于时间序列数据,预测的是 $g - 1$ 个年份;第一年的个体不被预测,因为没有可用的训练集。

=== 4.3.7　自助法交叉验证

首先,我们定义自助法(bootstrapping),以理解它如何在 CV 方法中使用,此后应该就很容易理解了。自助法是一种重抽样方法,例如,从单个原始样本中有放回地重复抽取 $B = 10$ 个相同大小的样本。然后,用这些 $B$ 个样本分别估计总体的统计量(例如均值、方差、中位数、最小值等),并报告目标统计量的所有 $B$ 个样本估计的平均值作为最终估计。在统计机器学习的背景下,这些样本用于评估所研究算法在未见数据上的预测性能。这种 CV 方法与上面解释的所有过程的一个重要区别是,现在训练集与原始样本具有相同大小(观测数),因为自助法多次替换了某些个体。根据 Kuhn 和 Johnson(2013),其结果是,一些观测在自助样本中会出现多次,而另一些完全不会被选中;未被选中的那些观测被称为测试集,不过这种 CV 策略与前面解释的相当不同。Efron(1983)指出,自助样本的预测性能往往比 $k$ 折交叉验证具有更小的不确定性,因为平均而言,在任何样本量下,63.2% 的数据点至少被表示(用于训练)一次。因此,这种 CV 方法具有与实施 $k = 2$ 折交叉验证相似的偏差,而且训练集越小,偏差问题越严重。为了理解这种 CV 方法,我们给出一个简单的例子说明如何构建训练和测试样本。如果有一个含 12 个个体(I1, I2, …, I12)的样本,我们将选择 $B = 5$ 个自助样本。每个自助样本通过有放回抽样获得,其中出现的个体对应训练样本;未出现的个体对应测试集。图 4.6 给出五个自助样本;每个训练样本与原始样本大小相同,但每个自助样本中只出现一部分个体,而未出现的个体被包含在测试集中。例如,在第一个折中,训练自助样本包含七个不同个体(I2、I3、I4、I6、I7、I8 和 I9),而测试集包含五个个体(I1、I5、I10、I11 和 I12)。需要指出的是,由于训练样本与原始样本大小相同,训练样本中某些个体至少重复两次;在第一个折中,个体 I4 重复三次,而 I6、I7 和 I8 重复两次。最后,与其他方法类似,用每个训练集训练统计机器学习模型;同样,在每个测试集上评估模型的预测性能。这些样本预测的平均值被报告为估计的测试误差。

#figx("figures/ch04_4_Fig6.png", "4.6", [自助法交叉验证示意图], width: 16.30cm)

=== 4.3.8　不完全区组交叉验证

当有 $J$ 个处理在 $I$ 个区组中评估,且所有区组中评估的是相同处理时,应使用不完全区组(IB)CV。这种方法背后的思想是,某些处理应出现在某些区组中而在另一些区组中不出现,同时同一处理应至少出现在一个环境(区组)中。实验设计统计领域中发展的不完全区组设计理论可用于构建训练集。例如,在平衡不完全区组(BIB)设计中,"不完全"意味着每个区组中的所有处理不能都被评估,而"平衡"意味着每对处理共同出现 $lambda$ 次。训练集的构建首先通过方程 $s I = J r = N_("TRN")$ 定义 TRN 集中的个体百分比,其中 $J$ 表示所研究的处理数,$I$ 表示所研究的区组数,$r$ 表示每个处理的重复次数,$s$ 表示每个区组的处理数。例如,假设我们有 $J = 10$ 个处理和 $I = 3$ 个区组(即 30 个个体),并决定使用总个体中的 $N_("TRN") = 21$(70%)进入 TRN 集。那么可以通过解 $s I = N_("TRN")$ 得到每个区组的处理数 $s = N_("TRN") / I$。这意味着 $s = 21 / 3 = 7$ 个处理每区组。然后,可以用 R 统计软件 crossdes 包的 `find.BIB(10, 3, 7)` 函数获得训练集的相应元素。函数 `find.BIB()` 中使用的数字分别表示处理、区组和每区组处理数。最后,构成 TRN 集的处理如表 4.1 所示。

#tabx("4.1", [$I = 3$ 个区组、$J = 10$ 个处理且 70% 数据用于训练的 TRN 数据集], {
table(columns: (0.74fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[区组]],
    table.cell(colspan: 7, align: center + horizon)[#text(weight: "bold")[每区组的处理]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[10],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[9],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[6],
  table.cell(align: left + horizon)[7],
  table.cell(align: left + horizon)[8],
  table.cell(align: left + horizon)[10],
)
}, size: 7.1pt, long: false)

根据表 4.1 可以清楚看出,每个处理出现在两个区组中,并缺失于一个区组中。例如,在区组 1 中,测试集包含处理 2、4 和 6;在区组 2 中,测试集由处理 1、8 和 10 组成;在区组 3 中,测试集由处理 3、5 和 9 组成。

=== 4.3.9　带区组的随机交叉验证

带区组的随机交叉验证由 Lopez-Cruz 等(2015)提出,属于 Daetwyler 等(2012)出版物中出现的所谓重复 TRN–TST 交叉验证,因为有些个体永远不能成为训练集的一部分。该算法与不完全区组交叉验证类似,适用于我们有兴趣在 $I$ 个区组或环境中评估 $J$ 个品系的情形,并试图模拟育种者在完全不完整田间试验中面临的预测问题,其中品系只在部分而非全部目标环境中评估。构建 TRN–TST 集的算法由以下步骤描述:步骤 1. 计算所研究的观测总数 $N = J times I$;步骤 2. 定义用于训练和测试的观测比例,即 $P_("TRN")$ 和 $P_("TST")$;步骤 3. 计算测试集大小 $N_("TST") = N times P_("TST")$;步骤 4. 若 $J >= N_("TST")$ 则不放回地随机选择 $N_("TST")$ 个品系,否则有放回地选择;步骤 5. 每个被选中的品系随后被分配给随机不放回选出的 $I$ 个环境之一;步骤 5. 所有被选中的品系和环境构成训练集,而未被选中的品系和环境构成相应的测试集;步骤 6. 根据所需的 TRN–TST 划分数重复步骤 1–5(Lopez-Cruz et al. 2015)。这种 CV 在 Jarquín 等(2017)中称为 CV2。接下来,假设我们有十个品系或处理以及三个环境或区组,它们将构成仅一个划分的相应训练—测试集:步骤 1. 所研究的观测总数为 $N = 10 times 3 = 30$;步骤 2. 我们定义 $P_("TRN") = 0.7$ 和 $P_("TST") = 0.3$;步骤 3. 测试集大小为 $N_("TST") = 30 times 0.3 = 9$;步骤 4. 由于 $J = 10 >= N_("TST") = 9$,我们不放回地随机选择以下品系:L1、L2、L3、L4、L5、L6、L7、L8、L9 和 L10;步骤 5. 每个被选中的品系被分配给随机不放回选出的 $I = 3$ 个环境之一,如表 4.2 所示。需要指出的是,这种 CV 策略与不完全区组交叉验证的唯一区别在于品系分配给区组的方式。

#tabx("4.2", [$J = 10$ 个品系和 $I = 3$ 个环境的 TRN–TST 数据集], {
table(columns: (1.37fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr, 0.55fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(colspan: 10, align: center + horizon)[#text(weight: "bold")[品系]],
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L3]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L4]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L5]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L6]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L7]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L8]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L9]],
    table.cell(align: left + horizon)[#text(weight: "bold")[L10]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TST],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TRN],
  table.cell(align: left + horizon)[TST],
)
}, size: 6.5pt, long: false)

=== 4.3.10　其他选项及关于交叉验证的一般评论

需要强调的是,当数据集体量相当大时,最好将其随机划分为三部分:训练集、验证集(或调优集)和测试集。训练集和测试集如前所述使用,而验证集(调优集)用于估计模型选择的预测误差,即估计不同模型的性能以选择最佳模型的过程;或者用于在一系列超参数取值下评估所选统计机器学习模型,以选择具有最佳预测性能的超参数组合,然后使用这些超参数(或最佳模型)来评估测试集上的预测性能(图 4.7)。需要指出的是,图 4.7 仅显示了数据在训练集、测试集和验证集方面的一次随机划分。

#figx("figures/ch04_4_Fig7.png", "4.7", [Cook(2017)提出的训练集、验证(调优)集和测试集示意图], width: 16.30cm)

例如,假设我们的数据集有 50,000 行(观测),并且决定用其中 5000 个作为测试集,另 5000 个作为验证集。这意味着剩下 40,000 行用于训练集。此时,我们用训练集的超参数网格的每个分量训练统计机器学习模型,并在验证集上评估预测性能,如图 4.7 中部所示。最后,我们选出在验证集预测性能方面最佳的模型(最佳超参数子集),然后准备评估测试集上的预测性能。接着,我们在测试集上报告测试误差,如图 4.7 底部所示(Cook 2017)。在这种方法下,测试集和验证集大小大致相同,以保证相似的样本外预测性能。由于很难给出关于如何在三个部分中分别选择观测数的通用规则,典型的数量可能是训练 50%、验证和测试各 25%(Hastie et al. 2008),或者训练、验证、测试分别为 70%、15%、15%。另一种利用网格搜索寻找超参数最优设置的方法(在深度学习中非常常见)包括:从每个参数的有限选项集合中挑选取值\[例如,轮数 (100, 150, 200, 250, 300);批大小 (25, 50, 75, 100, 125);层数 (1, 2, 3, 4, 5);以及激活函数类型 (RELU, Sigmoid),……\],并用训练集对每种超参数选择排列训练统计机器学习模型。然后,选择在验证集上预测性能最佳的超参数组合,并报告最佳所选模型(超参数集)在测试集上的预测性能(Buduma 2017)。上述例子在超参数优化过程中使用验证数据集作为准确性的代理度量。然而,它也可以作为模型选择的准确性代理度量,并且可以不使用超参数网格,而使用一组不同的统计机器学习模型;此时选择的是最佳模型而不是最佳超参数组合。重要的是要理解,当你有多个随机划分(训练—测试—验证)时,如图 4.8 所示,遵循图 4.7 中提供的相同过程,但报告所有划分的平均值作为预测性能的度量。另外,如果需要对估计的预测性能有更高精度,可以将图 4.8 中的过程重复多次,并报告所有重复的平均值作为预测性能的度量。

#figx("figures/ch04_4_Fig8.png", "4.8", [训练—验证—测试的五次划分], width: 16.30cm)

如上所述,这种方法(图 4.7 和 4.8)适用于大数据集;然而,对于较小的数据集,我们建议修改这种方法,以避免在验证集上浪费过多训练数据。这种修改包括实施内部交叉验证方法,因为训练集被划分为互补子集,每个模型在一对不同子集组合上训练,随后在剩余部分上验证。一旦模型超参数选定,就用整个训练集训练(重新拟合)最终模型,并在测试集上测量广义预测性能。这种方法由 Montesinos-López 等(2018a, b)应用,他们也将原始数据划分为训练集和测试集。随后,每个训练集再被划分,80% 的数据用于训练超参数网格,剩余 20% 用于验证(调优)预测性能并选择具有最佳预测性能的超参数组合。此时,用整个训练集重新拟合深度学习算法,并据此评估样本外预测。他们称传统的训练—测试划分为外部交叉验证,而在每个用于超参数调优的训练集内进行的划分称为内部交叉验证。需要强调的是,外部 CV 与内部 CV 以及训练—验证—测试之间没有区别。最后还应提到,本节中提到的任何类型的交叉验证策略(随机 CV、$k$ 折 CV、Bootstrap CV、IB CV 等)都可用于外部和内部 CV,例如五折 CV 的情形。

== 4.4　模型调优

超参数是在学习过程开始之前其值就被设定好的参数。超参数控制统计机器学习模型行为的许多方面,例如从数据中学习特征的能力、模型在遇到新数据时表现出的泛化程度,以及训练模型的时间和内存成本,因为不同超参数通常会产生性能显著不同的模型。这意味着调优超参数值是统计机器学习训练过程的一个关键方面,也是决定所得到预测精度质量的关键要素。然而,选择适当的超参数具有挑战性(Montesinos-López et al. 2018a)。超参数调优通过在原始数据集上使用算法和指定的超参数取值范围运行许多训练集,找到统计机器学习模型的最佳版本。然后选择通过所选指标评估在样本外预测中提供最佳性能的超参数值。

搜索最佳超参数有很多方法。然而,一种通用方法为每个超参数定义一组候选值。然后,将这组候选值的每个值应用于所选统计机器学习方法的训练集重抽样,我们汇总所有留出预测,从中选择最佳超参数并用整个集合重新拟合模型(Kuhn and Johnson 2013)。Kuhn 和 Johnson(2013)提出的调优过程示意图见图 4.9。需要强调的是,这一过程必须正确执行,因为当同一数据既用于训练又用于评估预测性能时,所获得的预测性能会极为乐观。

#figx("figures/ch04_4_Fig9.png", "4.9", [Kuhn 和 Johnson(2013)提出的调优过程示意图], width: 16.30cm)

例如,假设一位育种者有兴趣开发一种算法,利用可用的训练数据集将未见植物分类为患病或未患病。目标是最小化误分类率或最大化正确分类病例百分比(PCCC)。另外,假设你是统计机器学习领域的新手,只理解 $k$ 最近邻方法。由于该算法仅依赖于称为邻居数 $(k)$ 的超参数,问题是要选择哪个 $k$ 值,才能使该算法在植物样本预测中的预测性能最佳。为了找到 $k$ 超参数的最佳值,你必须为 $k$ 指定一个取值范围(例如从 1 到 60,步长为 1),然后用随机选取的一部分训练数据集,称为训练内部集(或内循环中对应训练数据的调优集),继续用 $k$ 最近邻方法评估这 60 个 $k$ 值,并在训练集的剩余部分(验证集)评估预测性能。接下来,你从这个取值范围中选择对样本外数据(验证集)预测最佳的 $k$ 值(例如根据 PCCC),并使用该值来预测未用于训练模型的未见植物(测试集)。这是一种被广泛采用的做法,包括搜索(通常通过暴力循环)在验证集上产生最佳性能的参数。然而,这里说明的过程非常简单,因为 $k$ 最近邻模型只依赖一个超参数;但是其他统计机器学习算法(例如深度学习方法)需要对相当多的超参数进行调优。因此,我们建议在选择统计机器学习算法时要谨慎,因为执行调优过程所需的工作量取决于所选方法。

=== 4.4.1　为什么模型调优很重要?

调优模型的超参数是优化统计机器学习模型以在样本外预测中表现良好的关键要素。调优过程与其说是科学,不如说是艺术,因为文献中没有唯一正式的科学程序可用。如今,调优过程是试错,包括用不同超参数值多次实施统计机器学习模型,然后在验证集上比较其性能,以确定哪组超参数产生最准确的模型;在最终实施时,使用最佳模型的超参数集。如上所述,对于 $k$ 最近邻分类器,我们需要使用调优过程选择邻居数 $(k)$,以获得该算法的最佳预测性能;而对于传统的 Ridge 回归,参数 $lambda$ 通过调优获得,以改进样本外预测。我们刚才提到的这两种统计机器学习算法只需要一个超参数;然而,其他统计机器学习方法可能需要更多超参数,例如深度学习模型至少需要三个超参数(神经元数、隐藏层数、激活函数类型、批大小等)。在调优所需超参数之后,统计机器学习模型从数据中学习参数,用于对测试集进行最终预测。超参数的选择显著影响训练和测试统计机器学习模型所需的时间。超参数可以是连续的或整数类型的;因此,存在混合类型超参数优化方法。

=== 4.4.2　超参数调优方法(网格搜索、随机搜索等)

统计机器学习模型的手动调优当然是可能的,但严重依赖用户的专业知识和对手头问题的理解。此外,由于模型评估耗时、大模型(由数十甚至数百个超参数组成)中非线性的超参数交互等因素,手动调优可能不可行,因为它等价于暴力搜索。因此,文献中报道的四种最常见的超参数调优方法是:(a) 网格搜索;(b) 随机搜索;(c) 拉丁超立方抽样;(d) 优化(Koch et al. 2017)。

在网格搜索方法中,每个感兴趣的超参数被离散化为期望研究的取值集合,对所有超参数取值的所有组合(即"网格")训练和评估模型。尽管实施起来相当简单直接,但当有限数量的超参数只有少数取值时,网格搜索是合适的。然而,尽管这是评估不同超参数值的全面方式,当某些或许多超参数有很多取值时,由于超参数数量以及每个超参数的离散水平数量,它会迅速变得非常昂贵。例如,在 Ridge 回归中,该方法实施如下:由于 $lambda$ 是待调优的超参数,我们首先为该超参数提出例如一个含 100 个值的网格,从 $lambda = 10^(10)$ 到 $lambda = 10^(-2)$;然后将训练集划分为五个内部训练集和五个内部测试(调优)集,其中网格的 100 个值中的每一个都用内部训练集拟合,并用内部测试集评估测试误差。然后得到平均预测测试误差,并从网格的 100 个值中挑选产生最佳预测性能的一个值。接下来,使用挑出的 $lambda$ 值在整个训练集上重新拟合统计机器学习方法,最后使用具有最佳 $lambda$ 值的训练集所学参数对测试集进行预测。在所有只有一个超参数的模型中,实施网格搜索方法是实用的;但例如在深度学习中,常常需要调优六个超参数,即使每个超参数只用三个值,也需要评估 $3^6 = 729$ 种组合,很快就变得计算上不可行。

随机搜索与网格搜索的不同之处在于,它不是为每个超参数提供一组离散的取值来探索,而是为每个超参数确定一个统计分布,从该分布中可以随机抽样取值。这为找到每个超参数的有效值提供了大得多的机会。拉丁超立方抽样与上一种方法类似,但它是一种更结构化的方法(McKay 1992),因为它是一种实验设计,其中样本在每个超参数上恰好均匀分布,但在组合上是随机的。这些所谓的低偏差点集试图确保点在空间中彼此大致等距,以有效填充空间。这种抽样支持覆盖每个超参数的整个范围,更有可能找到每个超参数的良好取值。

上述两种超参数调优方法通过用各种超参数值构建模型并记录每个模型的性能来进行独立实验。由于每个实验是孤立进行的,该过程可以并行化,但无法利用一个实验的信息来改进下一个实验。相比之下,优化方法由序贯的基于模型的优化组成,其中先前实验的结果用于改进下一个实验的抽样方法。这些方法旨在智能地利用较少的评估,从而节省总体计算时间(Koch et al. 2017)。统计机器学习中用于超参数调优的优化算法通常包括 Broyden–Fletcher–Goldfarb–Shanno(BFGS)(Konen et al. 2011)、协方差矩阵自适应进化策略(CMA-ES)(Konen et al. 2011)、粒子群(PS)(Renukadevi and Thangaraj 2014)、禁忌搜索(TS)、遗传算法(GA)(Lorena and de Carvalho 2008),以及最近基于代理的贝叶斯优化(Dewancker et al. 2016)。另外,最近还探索了使用响应曲面方法在随机森林模型中调优超参数(Lujan-Moreno et al. 2018)。然而,这些优化方法的实施并不简单,因为它需要昂贵的计算;此外还需要软件开发来自动实现这些算法。在 SAS、R 和 Python 软件中,一些机器学习算法在这方面已经取得进展(Koch et al. 2017)。另一个挑战是使用不同超参数值训练和验证预测模型可能带来不可预测的计算开销。最后,尽管具有挑战性,调优过程通常会产生比默认值更好的超参数设置,因为它对这些设置提供了启发式验证,从而更有把握地确保具有更高精度的模型配置未被忽视。

== 4.5　预测性能评估指标

任何统计机器学习方法在给定数据集上的预测性能质量,在于评估预测值与真实观测值的接近程度。换句话说,预测性能量化了给定观测的预测响应值与该观测真实响应值之间的匹配程度(James et al. 2013)。然而,用于量化预测性能的指标取决于所研究的响应变量类型;因此,下面我们给出用于四种响应变量类型的最常用指标。

=== 4.5.1　预测性能的定量度量

在实施统计机器学习模型之前,假设我们有训练观测 ${(bold(x)_1, y_1), (bold(x)_2, y_2), dots, (bold(x)_n, y_n)}$,并用所选统计机器学习模型估计 $f$,即 $hat(f)$。然后我们可以用 $hat(f)(bold(x)_i)$ 对每个响应值 $(y_i)$ 进行预测,并计算训练集中每个 $n$ 观测的预测值;利用这些值,我们可以按 $E = 1 / n sum_(i = 1)^n (y_i - hat(f)(bold(x)_i))^2$ 计算训练数据集的均方误差(MSE);然而,我们真正想要预测的是未用于训练统计机器学习模型的未见测试观测的值。假设未见测试集为 ${(bold(x)_(n + 1), y_(n + 1)), (bold(x)_(n + 2), y_(n + 2)), dots, (bold(x)_(n + T), y_(n + T))}$,则测试数据集的 MSE 应计算为

#eqn("4.1")[$ "MSE"_("TST") = 1 / T sum_(i = n + 1)^(n + T) (y_i - hat(f) (x_i))^2 \, $]

其中 $hat(f)(bold(x)_i)$ 是 $hat(f)$ 对第 $i$ 个观测给出的预测。$"MSE"_("TST")$ 值越低,预测越好,这意味着预测值非常接近真实观测值。此外,$"MSE"_("TST")$ 的平方根也可用作预测性能的度量,称为均方根误差(RMSE)。

Pearson 相关系数是植物育种中非常流行的预测性能度量,可计算为

#eqn("4.2")[$ r_("TST") = frac(sum_(i = n + 1)^(n + T) (hat(f) (x_i) - overline(hat(f) (x_i))) (y_i - overline(y)_i), sqrt(sum_(i = n + 1)^(n + T) (hat(f) (x_i) - overline(hat(f) (x_i)))^2) sqrt(sum_(i = n + 1)^(n + T) (y_i - overline(y)_i)^2)) \, $]

其中 $overline(hat(f)(bold(x)_i))$ 是构成测试集的 $T$ 个预测的平均值,$overline(y)_i$ 是 $T$ 个真实观测值的平均值。在这种情况下,预测值越接近 1,所实施的统计机器学习模型表现越好。需要指出的是,Pearson 相关系数定义在 $-1$ 和 1 之间。然而,为了确信观测值与预测值相匹配,通常的做法是绘制预测值对观测值(或反之)的散点图,当观测值和预测值遵循从左下角到右上角的直线(45° 对角线)时,表明观测值与预测值之间完美匹配。因此,Pearson 相关系数作为一种指标应结合截距和斜率一起使用,因为斜率和截距分别描述了模型的一致性和偏差(Smith and Rose 1995; Mesple et al. 1996)。为了获得斜率和截距,将观测值(作为 $y$)对预测值(作为 $x$)进行回归,除了 Pearson 相关系数外,还应报告这些值(斜率和截距)。如果观测值与预测值之间获得的相关性高,则期望截距为零、斜率为 1。重要的是要避免以相反方式进行回归,即以预测值作为 $y$、观测值作为 $x$,因为这会导致斜率和 $y$ 截距的错误估计。这意味着当把预测值对观测值回归并与 1:1 线比较时,会给回归参数添加虚假效应。用户还应记住,随着 Pearson 相关值的降低,斜率的低估和 $y$ 截距的高估会增加。我们强烈建议科学家通过将观测值对预测值回归来评估模型,并检验斜率 = 1、截距 = 0 的显著性(Piñeiro et al. 2008)。最后,需要记住 Pearson 相关系数的平方也可用作衡量预测性能的指标,因为它代表回归模型所解释的总方差比例,称为决定系数,记为 $R^2$。

接下来,我们介绍平均绝对误差(MAE)指标,它衡量两个连续变量(观测值和预测值)之间的差异。MAE 可用以下表达式计算:

#eqn("4.3")[$ "MAE"_("TST") = 1 / T sum_(i = n + 1)^(n + T) lr(|y_i - hat(f) (x_i)|) $]

下面我们介绍另一种用于评估任何统计机器学习模型预测性能的指标;它由 Kim 和 Kim(2016)提出,称为平均反正切绝对百分比误差(MAAPE),其计算如下:

#eqn("4.4")[$ "MAAPE"_("TST") = frac(sum_(i = n + 1)^(n + T) arctan (lr(|frac(y_i - hat(f) (x_i), y_i)|)), T) $]

尽管当响应变量(即 $y_i = 0$)等于零时 MAAPE 是有限的,因为它具有令人满意的三角表示。然而,由于 MAAPE 的值以弧度表示,它不太直观,此外它是无量纲的。该指标是平均绝对百分比误差(MAPE)的修正,而 MAPE 存在问题,因为当响应变量等于零 $(y_i = 0)$ 时它无定义。MAAPE 还是非对称的,因为除以零是有定义的,不构成问题。需要指出的是,还有其他衡量连续数据预测准确性的指标,但我们只介绍了最流行的几个。

区分训练 MSE 和测试 MSE 很重要,因为我们对统计机器学习方法在训练数据集上的表现不感兴趣,因为我们主要目标是在未见测试数据中进行准确预测。例如,一位植物育种者可能有兴趣开发一种算法,根据在一组环境中收集的记录来预测植物在新环境中的抗病性。我们可以用在所收集环境集合中收集的信息训练统计机器学习方法,但兴趣并不在于该方法在这些先前收集的环境中的预测效果。环境科学家也可能有兴趣利用过去 20 年的数据训练模型,预测墨西哥某市镇的年平均降雨量。这种度量可能包括海表温度、时间、地球每年公转等。在这种情况下,科学家真正感兴趣的是预测未来 1 年或 2 年的平均降雨量,而不是准确预测训练集中测量的年份。

=== 4.5.2　预测性能的二元和有序度量

二元和有序响应变量在分类问题中非常常见,分类问题的目标是预测某物属于哪一类别。分类问题的一个例子是分析金融数据以确定客户是否会被授予信用。另一个例子是分析育种数据以预测动物是否处于某种疾病的高风险中。下面,我们提供一些流行指标来评估这类数据的预测性能。

第一个指标称为混淆矩阵,它是一种可视化统计机器学习算法性能的工具,用于监督学习中对分类和二元数据进行分类。矩阵的每一列表示每个类别中的预测数,而每一行表示真实类别中的实例。混淆矩阵的优点之一是易于确定系统是否在混淆类别。表 4.3 给出了含 $C$ 个类别的混淆矩阵样例格式。

#tabx("4.3", [多于两个类别的混淆矩阵], {
table(columns: (1.79fr, 0.95fr, 1.16fr, 1.16fr, 0.63fr, 1.16fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(rowspan: 2, colspan: 2, align: center + horizon)[#text(weight: "bold")[]],
    table.cell(colspan: 4, align: center + horizon)[#text(weight: "bold")[预测值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[类别 1]],
    table.cell(align: left + horizon)[#text(weight: "bold")[类别 2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[…]],
    table.cell(align: left + horizon)[#text(weight: "bold")[类别 C]]
  ),
  table.cell(rowspan: 4, align: left + horizon)[观测值],
  table.cell(align: left + horizon)[类别 1],
  table.cell(align: left + horizon)[$n_(11)$],
  table.cell(align: left + horizon)[$n_(12)$],
  table.cell(align: left + horizon)[…],
  table.cell(align: left + horizon)[$n_(1 C)$],
  table.cell(align: left + horizon)[类别 2],
  table.cell(align: left + horizon)[$n_(21)$],
  table.cell(align: left + horizon)[$n_(22)$],
  table.cell(align: left + horizon)[…],
  table.cell(align: left + horizon)[$n_(2 C)$],
  table.cell(align: left + horizon)[⋮],
  table.cell(align: left + horizon)[⋮],
  table.cell(align: left + horizon)[⋮],
  table.cell(align: left + horizon)[⋮],
  table.cell(align: left + horizon)[⋮],
  table.cell(align: left + horizon)[类别 C],
  table.cell(align: left + horizon)[$n_(C 1)$],
  table.cell(align: left + horizon)[$n_(C 2)$],
  table.cell(align: left + horizon)[…],
  table.cell(align: left + horizon)[$n_(CC)$],
)
}, size: 7.8pt, long: false)

利用式(4.5–4.8),我们可以分别计算每个类别 $i$ 的假阴性总数(TFN)、假阳性总数(TFP)、真阴性总数(TTN),以及系统中真阳性总数:

#eqn("4.5")[$ "TFN"_i = sum_(j = 1\
 j eq.not i)^C n_(i j) $]

#eqn("4.6")[$ "TFP"_i = sum_(j = 1\
 j eq.not i)^C n_(j i) $]

#eqn("4.7")[$ "TTN"_i = sum_(j = 1\
 j eq.not i)^C sum_(k = 1\
 k eq.not i)^C n_(j i) $]

#eqn("4.8")[$ "TTP"_("all") = sum_(j = 1)^C n_(j j) $]

下面,我们定义灵敏度 $(S_e)$、精确率 $(P)$ 和特异度 $(S_p)$。灵敏度表示我们的统计学习算法确定测试正确识别的真阳性比例的能力。精确率是统计机器学习模型正确分类的比例,代表正确分类病例的比例;而特异度是统计机器学习模型对真阴性病例分类的能力,即特异度是测试正确识别的真阴性比例。在"一对全部"基础上,即每个类别与剩余类别的组合信息相比较,我们给出计算每个类别 $i$ 的广义精确率、灵敏度和特异度的表达式:

#eqn("4.9")[$ P_i = frac("TTP"_("all"), "TTP"_("all") + "TFP"_i) $]

#eqn("4.10")[$ S_(e i) = frac("TTP"_("all"), "TTP"_("all") + "TFN"_i) $]

#eqn("4.11")[$ S_(p i) = frac("TTN"_("all"), "TTN"_("all") + "TFP"_i) $]

#eqn("4.12")[$ "pCCC" = frac("TTN"_("all"), sum_(i = 1)^C sum_(j = 1)^C n_(i j)) $]

术语 pCCC 表示正确分类病例的比例,它是总体准确性的度量,乘以 100 则表示正确分类病例的百分比。很多时候,这是在多分类问题中衡量预测性能时唯一报告的指标。然而,仅 PCCC 有时会产生相当大的误导,因为可能有模型具有相对"高"的准确率,但它相当准确地预测了"不重要"的类别标签(例如"未知桶")。然而,模型可能对实际应用至关重要的类别犯各种错误。当输入数据中不同类别的样本数非常不平衡时,这个问题很严重。例如,如果类别 1 有 990 个样本,而类别 2 只有 10 个,分类器很容易偏向类别 1。如果分类器把所有样本都分类为类别 1,其准确率将是 99%。这并不意味着它是一个合适的分类器,因为它在分类类别 2 样本时错误率为 100%。因此,建议将该指标与式(4.9–4.11)中报告的指标一起报告,以便更好地了解任何统计机器学习方法的预测性能(Ratner 2017)。此外,需要强调的是,当问题只有两个类别时,混淆矩阵简化为表 4.4。

#tabx("4.4", [含两个类别的混淆矩阵], {
table(columns: (1.79fr, 0.74fr, 1.05fr, 1.05fr, 0.95fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 2 { luma(238) } else { none },
  table.header(
    table.cell(rowspan: 2, colspan: 2, align: center + horizon)[#text(weight: "bold")[]],
    table.cell(colspan: 2, align: center + horizon)[#text(weight: "bold")[预测值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[]],
    table.cell(align: left + horizon)[#text(weight: "bold")[真]],
    table.cell(align: left + horizon)[#text(weight: "bold")[假]],
    table.cell(align: left + horizon)[#text(weight: "bold")[合计]]
  ),
  table.cell(rowspan: 3, align: left + horizon)[观测值],
  table.cell(align: left + horizon)[真],
  table.cell(align: left + horizon)[tp],
  table.cell(align: left + horizon)[fn],
  table.cell(align: left + horizon)[tp + fn],
  table.cell(align: left + horizon)[假],
  table.cell(align: left + horizon)[fp],
  table.cell(align: left + horizon)[tn],
  table.cell(align: left + horizon)[fp + tn],
  table.cell(align: left + horizon)[合计],
  table.cell(align: left + horizon)[tp + fp],
  table.cell(align: left + horizon)[fn + tn],
  table.cell(align: left + horizon)[$n$],
)
}, size: 8.3pt, long: false)

由表 4.4,PCCC 按 $frac("tp" + "tn", n)$ 计算,而 $S_e = frac("tp", "tp" + "fn")$,$S_p = frac("tn", "tn" + "fp")$,$P = frac("tp", "tp" + "fp")$。此外,当只有两个类别时,González-Camacho 等(2018)建议计算 Kappa 系数 $(kappa)$ 或 Cohen's Kappa,其定义为

#eqn(none)[$ kappa = frac(P_0 - P_e, 1 - P_e) \, $]

其中 $P_0$ 是观测值与预测值之间的一致性,由上述两类别的 PCCC 计算;$P_e$ 是一致性概率,计算为 $P_e = frac("tp" + "fn", n) times frac("tp" + "fp", n) + frac("fp" + "tn", n) times frac("fn" + "tn", n)$,其中 fp 是假阳性数,fn 是假阴性数(表 4.4)。该统计量取值可在 $-1$ 和 1 之间;值为 0 表示观测类别与预测类别之间没有一致性,而值为 1 表示模型预测与观测类别之间完全一致。负值表示预测可能不正确;然而,在处理预测模型时,大的负值很少出现。视情境而定,Kappa 值从 0.30 到 0.50 表示合理的一致性(Kuhn and Johnson 2013)。当数据不平衡时,Kappa 系数是合适的,因为它通过考虑仅由偶然性预期的巧合来估计正确识别的病例比例(Fielding and Bell 1997)。需要指出的是,该统计量最初是为评估两个评分者之间的一致性而设计的(Cohen 1960)。

二元数据的另一个流行指标是受试者工作特征曲线下面积(AUC–ROC),它对正预测的排序高于负预测。ROC 曲线定义为 $1 - "特异度"$ 或假阳性率(FPR)作为 $x$ 轴与其模型灵敏度作为 $y$ 轴的图。对于给定的一组阈值 $tau$,它是评估诊断测试质量或性能的有效方法,并广泛用于统计机器学习中评估学习算法的预测性能。由于本书不需要该指标的数学构造,我们用一个简单例子说明其计算。假设实施统计机器学习模型后得到的观测 $(y)$、预测概率 $(pi)$ 和预测值 $(hat(y))$ 为 $y = {1, 0, 1, 1, 0, 0, 1, 1, 0, 1}$,$pi = {0.6, 0.55, 0.8, 0.78, 0.3, 0.42, 0.9, 0.45, 0.3, 0.88}$,以及 $hat(y) = {1, 1, 1, 1, 0, 0, 1, 0, 0, 1}$;然后,使用以下 R 代码,我们可以获得二元数据的许多指标(图 4.10):

```
########################Libraries required########################
 library(caret)
 library(pROC)
 ##Observed (y), predicted probability (pi) and predicted values of synthetic data##
 y=c(1, 0,1, 1, 0, 0, 1, 1, 0, 1)
 pi=c(0.6, 0.55, 0.8, 0.78, 0.3, 0.42, 0.9, 0.45, 0.3, 0.88)
 yhat=c(1, 1, 1, 1, 0, 0, 1, 0, 0, 1)
 xtab <- table(y,yhat)
 confusionMatrix(xtab)
 plot.roc(y,pi) #####This make the ROC curve plot
 Confusion Matrix and Statistics
 yhat
 y 0 1
 0 3 1
 1 1 5
  Accuracy : 0.8
   95% CI : (0.4439, 0.9748)
  No Information Rate : 0.6
 P-Value [Acc > NIR] : 0.1673
  Kappa : 0.5833
 Mcnemar's Test P-Value : 1.0000
  Sensitivity : 0.7500
  Specificity : 0.8333
  Pos Pred Value : 0.7500
  Neg Pred Value : 0.8333
  Prevalence : 0.4000
 Detection Rate : 0.3000
 Detection Prevalence : 0.4000
  Balanced Accuracy : 0.7917
  'Positive' Class : 0
```

#figx("figures/ch04_4_Fig10.svg", "4.10", [合成数据的 ROC 曲线], width: 12.83cm)

需要指出的是,当类别多于两个时,这些指标(准确率、灵敏度、特异度等)可以在"一对全部"基础上计算,即使用每个类别与剩余类别的集合进行比较,正如多于两个类别的混淆矩阵所说明的那样(James et al. 2013)。

当统计机器学习模型能正确区分两组时,它产生一条与图的左侧和顶部重合的曲线。在这种情况下,完美模型将具有 100% 的灵敏度和特异度,ROC 曲线将是在 $(0, 0)$ 和 $(0, 1)$ 之间的单个阶梯,并从 $(0, 1)$ 到 $(1, 1)$ 保持不变;这意味着模型的 ROC 曲线下面积将为 1。一般而言,ROC 曲线下面积越大,模型在预测性能方面越好。另一方面,完全无用的统计机器学习算法将给出从图左下角到右上角的直线(45° 对角线)。可以通过将不同统计机器学习模型或同一模型在不同训练集或超参数下的 ROC 曲线叠加到同一图上进行比较。在实践中,大多数时候两组的取值会重叠,因此曲线通常位于这些极端之间。

从这条 ROC 曲线,我们可以通过测量受试者工作特征曲线下面积来获得统计机器学习方法预测性能的总体评估。该面积等于样本中存在目标的随机个体(人)的测量值高于不存在目标的随机个体的概率。

当统计机器学习模型无法区分正类和负类时,这意味着它的判别力低。因此,只有在具有良好判别力的统计机器学习模型中,我们才能对其提供的预测有信心,而且提供明显高于该曲线之曲线的模型会更好。

Matthews 相关系数(MCC)。由 Brian Matthews(1975)于 1975 年提出,并被许多科学家认为是连接混淆矩阵中所有四个度量的最具信息量的得分。Matthews 相关系数通常用于统计机器学习中衡量二元分类的质量,在类别大小(数据)存在显著不平衡时特别有用。MCC 按以下表达式计算:

#eqn("4.13")[$ "MCC" = frac("tp" times "tn" - "fp" times "fn", sqrt(("tp" + "fp") times ("tp" + "fn") times ("tn" + "fp") times ("tn" + "fn"))) $]

如果式(4.13)中分母任一项等于零,则将其设为 1,MCC 变为零,这已被证明是正确的极限值。它返回 $-1$ 和 1 之间的值,其中 1 表示完美预测,0 表示不比随机好,$-1$ 表示预测值与观测值完全不一致。

接下来,我们介绍用于分类或二元数据的 Brier 得分(Brier 1950),可计算为

#eqn("4.14")[$ "BS" = T^(- 1) sum_(i = n + 1)^(n + T) sum_(c = 1)^C (hat(pi)_(i c) - d_(i c))^2 \, $]

其中 $hat(pi)_i$ 表示由估计模型为观测 $i$ 导出的估计概率(预测分布),$d_(i c)$ 在个体 $i$ 观测到的分类响应落入类别 $c$ 时取值为 1,否则 $d_(i c) = 0$。式(4.14)中分类数据的 BS 范围在 0 和 2 之间。因此,我们建议除以 2,即 $"BS" / 2$,以获得介于 0 和 1 之间的 Brier 得分;得分越低意味着预测越好(Montesinos-López et al. 2015a, b)。

最后,我们描述使用负对数似然(MLL)来评估预测性能。该指标的特点是预测越好值越低,因此它类似于 MSE。对于分类数据,

#eqn(none)[$ "MLL" = - 1 / T [sum_(i = n + 1)^(n + T) sum_(c = 1)^C 1 {y_i = k} log (hat(pi)_(i c))] \, $]

其中 $1{y_i = k}$ 是一个指示变量,当第 $i$ 个观测被分配到类别 $c$(对 $c = 1, 2, dots, C$,发生在第 $i$ 个观测上)时取值为 1。当数据是二元时,MLL 简化为 $"MLL" = - 1 / T [sum_(i = n + 1)^(n + T) [y_i log (hat(pi)_i) + (1 - y_i) log (1 - hat(pi)_i)]]$。下面,我们给出使用 MLL 作为预测性能度量的一些优点:(a) 它定义简单,从纯直觉角度看,似乎是比较预测的合理基础;(b) 它在数学上是最优的,因为通过最大化似然拟合的校准模型参数估计通常是最准确的估计(见 Cassella and Berger 2002);(c) 它是将单个预测最常用的技巧评分推广到概率预测;(d) 似然的性质在过去 90 多年中得到了深入研究,因此已被很好地理解;(e) 它既是分辨率的度量也是可靠性的度量;(f) 似然既可用于校准又可用于评估:这在两种操作之间产生了一致性;(g) 使用似然还与其他统计建模活动产生一致性,因为大多数其他统计建模使用似然,在预测的使用只是更大统计建模工作一小部分的情况下这一点很重要,正如我们特定业务的情形;(h) 似然可用于所有类型的响应变量;(i) 似然可以用单一得分以合理的方式同时比较多个候选、多个变量和多个地点,即使这些候选、变量和地点是交叉相关的。

=== 4.5.3　预测性能的计数度量

对于计数数据,建议使用 Spearman 相关系数和 MLL 来衡量预测性能。

对于 Spearman 相关系数的应用,可以使用式(4.2)中给出的 Pearson 相关系数公式;然而,不是直接使用观测值和预测值,而是将它们替换为相应的秩。例如,假设观测值和预测值为 $y = {15, 9, 12, 27, 6, 3, 36, 15, 21, 30}$ 和 $hat(y) = {20, 17, 24, 25, 3, 3, 34, 22, 21, 33}$,我们可以展示如何得到观测值的秩:$"rank"_y = {5, 3, 4, 8, 2, 1, 10, 6, 7, 9}$。然而,在这个向量中,观测 1 和观测 8 相同,因此它们的位置相加并除以二,即 $frac(5 + 6, 2) = 5.5$。因此,观测值的最终秩为 $"rank"_y = {5.5, 3, 4, 8, 2, 1, 10, 5.5, 7, 9}$。现在预测值的秩为 $"rank"_hat(y) = {4, 3, 7, 8, 1, 2, 10, 6, 5, 9}$,但同样,由于值 5 和 6 相同,我们把它们的秩相加,由于这重复了两次,除以二得到 $frac(1 + 2, 2) = 1.5$。因此,预测值的最终秩为 $"rank"_hat(y) = {4, 3, 7, 8, 1.5, 1.5, 10, 6, 5, 9}$。最后,为了获得 Spearman 相关,我们使用式(4.2)中给出的 Pearson 相关表达式,但不是使用原始观测值和预测值,而是使用 $"rank"_y$ 和 $"rank"_hat(y)$。该指标的解释与 Pearson 相关相同,即越接近 1,所实施的统计学习方法预测性能越好。应当注意,当观测值和预测值中重复值的数量大于两个时,调整后的秩是重复秩之和除以重复值的数量;然后将这个新秩赋给重复值。在这种情况下,同样重要的是使用观测值和预测值的秩将观测值对预测值进行回归,以获得截距和斜率。

也可以使用 MLL 准则评估计数数据的预测性能;然而,新的表达式现在基于 Poisson 分布的负对数似然,其等于

#eqn(none)[$ "MLL" = 1 / T sum_(i = n + 1)^(n + T) [- hat(f) (x_i) + y_i log (hat(f) #scale(x: 180%, y: 180%)[\(] x_i)] $]

同样,当 MLL 值越低时,观测值与预测值彼此越接近。

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Brier GW (1950) Verification of forecasts expressed in terms of probability. Mon Weather Rev 78:1–3],
  [\[2\]], [Buduma M (2017) Fundamentals of deep learning, 1st edn. O’Reilly, Sabastopol, CA],
  [\[3\]], [Burger SV (2018) Introduction to machine learning with R. Rigorous mathematical analysis, 1st edn. O’Reilly, Sabastopol, CA],
  [\[4\]], [Cassella G, Berger RL (2002) Statistical inference. Duxbury, Belmont, CA],
  [\[5\]], [Cohen J (1960) A coefficient of agreement for national data. Educ Psychol Meas 20:37–46],
  [\[6\]], [Cook D (2017) Practical machine learning with H 2 O. O’Reilly Media, Inc, Sabastopol, CA],
  [\[7\]], [Daetwyler HD, Calus MPL, Pong-Wong R, de los Campos G, Hickey JM (2012) Genomic prediction in animals and plants: simulation of data, validation, reporting and benchmarking. Genetics 193:347–365],
  [\[8\]], [Dewancker I, McCourt M, Clark S, Hayes P, Johnson A, Ke G (2016) A stratified analysis of Bayesian optimization methods. arXiv:1603.09441v1],
  [\[9\]], [Efron B (1983) Estimating the error rate of a prediction rule: improvement on cross-validation. J Am Stat Assoc 78(382):316–331],
  [\[10\]], [Fielding AH, Bell JF (1997) A review of methods for the assessment of prediction errors in conservation presence/absence models. Environ Conserv 24:38–49. https://doi.org/10.1017/S0376892997000088],
  [\[11\]], [González-Camacho JM, Ornella L, Pérez-Rodríguez P, Gianola D, Dreisigacker S, Crossa J (2018) Applications of machine learning methods to genomic selection in breeding wheat for rust resistance. Plant Genome 11(2):1–15. https://doi.org/10.3835/plantgenome2017.11.0104],
  [\[12\]], [Hagerty MR, Srinivasan S (1991) Comparing the predictive powers of alternative multiple regression models. Psychometrika 56:77–85. MR1115296],
  [\[13\]], [Hastie T, Tibshirani R, Friedman J (2008) The elements of statistical learning: data mining, inference, and prediction, Springer series in statistics, 2nd edn. Springer, New York],
  [\[14\]], [James G, Witten D, Hastie T, Tibshirani R (2013) An introduction to statistical learning: with applications in R. Springer, New York],
  [\[15\]], [Jarquín D, Lemes da Silva C, Gaynor RC, Poland J, Fritz AR et al (2017) Increasing genomic-enabled prediction accuracy by modeling genotype × environment interactions in Kansas wheat. Plant Genome 10(2):1–15. https://doi.org/10.3835/plantgenome2016.12.0130],
  [\[16\]], [Kim S, Kim H (2016) A new metric of absolute percentage error for intermittent demand forecasts. Int J Forecast 32(3):669–679],
  [\[17\]], [Koch P, Wujek B, Golovidov O, Gardner S (2017) Automated hyperparameter tuning for effective machine learning. In: Proceedings of the SAS global forum 2017 conference. SAS Institute Inc, Cary, NC. http://support.sas.com/resources/papers/proceedings17/SAS514-2017.pdf],
  [\[18\]], [Konen W, Koch P, Flasch O, Bartz-Beielstein T, Friese M, Naujoks B (2011) Tuned data mining: a benchmark study on different tuners. In: Proceedings of the 13th annual conference on genetic and evolutionary computation (GECCO-2011). SIGEVO/ACM, New York],
  [\[19\]], [Kuhn M, Johnson K (2013) Applied predictive modeling. Springer, New York],
  [\[20\]], [Lopez-Cruz M, Crossa J, Bonnett D, Dreisigacker S, Poland J, Jannink J-L, Singh RP, Autrique E, de los Campos, G. (2015) Increased prediction accuracy in wheat breeding trials using a marker × environment interaction genomic selection method. G3 5(4):569–582],
  [\[21\]], [Lorena AC, de Carvalho ACPLF (2008) Evolutionary tuning of SVM parameter values in multiclass problems. Neurocomputing 71:3326–3334],
  [\[22\]], [Lujan-Moreno GA, Howard PR, Rojas OG, Montgomery DC (2018) Design of experiments and response surface methodology to tune machine learning hyperparameters, with a random forest case-study. Expert Syst Appl 109:195–205],
  [\[23\]], [Matthews BW (1975) Comparison of the predicted and observed secondary structure of T4 phage lysozyme. Biochim Biophys Acta Protein Struct 405:442–451],
  [\[24\]], [McKay MD (1992) Latin hypercube sampling as a tool in uncertainty analysis of computer models. In: Swain JJ, Goldsman D, Crain RC, Wilson JR (eds) Proceedings of the 24th conference on winter simulation (WSC 1992). ACM, New York, pp 557–564],
  [\[25\]], [Mesple F, Troussellier M, Casellas C, Legendre P (1996) Evaluation of simple statistical criteria to qualify a simulation. Ecol Model 88:9–18],
  [\[26\]], [Montesinos-López OA, Montesinos-López A, Pérez-Rodríguez P, de los Campos G, Eskridge KM, Crossa J (2015a) Threshold models for genome-enabled prediction of ordinal categorical traits in plant breeding. G3 5(1):291–300],
  [\[27\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Burgueño J, Eskridge K (2015b) Genomic-enabled prediction of ordinal data with Bayesian logistic ordinal regression. G3 5(10):2113–2126. https://doi.org/10.1534/g3.115.021154],
  [\[28\]], [Montesinos-López A, Montesinos-López OA, Gianola D, Crossa J, Hernández-Suárez CM (2018a) Multi-environment genomic prediction of plant traits using deep learners with a dense architecture. G3 8(12):3813–3828. https://doi.org/10.1534/g3.118.200740],
  [\[29\]], [Montesinos-López OA, Montesinos-López A, Crossa J, Gianola D, Hernández-Suárez CM et al (2018b) Multi-trait, multi-environment deep learning modeling for genomic-enabled prediction of plant traits. G3 8(12):3829–3840. https://doi.org/10.1534/g3.118.200728],
  [\[30\]], [Piñeiro G, Perelman S, Guerschman JP, Paruelo JM (2008) How to evaluate models: observed vs. predicted or predicted vs. observed? Ecol Model 216:316–322],
  [\[31\]], [Ratner B (2017) Statistical and machine-learning data mining. Techniques for better predictive modelling and analysis of big data, 3rd edn. CRC Press Taylor & Francis Group, Boca Raton, FL],
  [\[32\]], [Renukadevi NT, Thangaraj P (2014) Performance analysis of optimization techniques for medical image retrieval. J Theor Appl Inf Technol 59:390–399],
  [\[33\]], [Shalev-Shwartz S, Ben-David S (2014) Understanding machine learning from theory to algorithms. Cambridge University press, New York],
  [\[34\]], [Shmueli G (2010) To explain or to predict? Stat Sci 25(3):289–310],
  [\[35\]], [Smith EP, Rose KA (1995) Model goodness-of-fit analysis using regression and related techniques. Ecol Model 77:49–64],
  [\[36\]], [Wu S, Harris T, Mcauley K (2007) The use of simplified or misspecified models: linear case. Canad J Chem Eng 85:386–398],
)

