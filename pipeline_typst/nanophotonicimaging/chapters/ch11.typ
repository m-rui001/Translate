#import "../template.typ": *
#chapter(11, "具统计保证的光子成像：从多尺度检验到多尺度估计")[
#chap-author[Axel Munk、Katharina Proksch、Housen Li、Frank Werner]
#chap-affil[德国格廷根大学数学随机学研究所，Goldschmidtstr. 7,37077 Göttingen，德国；德国格廷根马克斯·普朗克生物物理化学研究所，Am Faßberg 11,37077 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章讨论如何在光子成像中获得统计保证。我们从成像背景下的假设检验介绍开始，更准确地说，描述如何检验特定感兴趣区域(RoI)中是有信号还是仅有噪声。之后把该方法扩展到一族 RoI，并考察出现的问题，如第一类错误膨胀和依赖性问题。我们讨论如何通过不同修正控制族系误差率，并给出与极值理论的联系。随后给出向逆问题的可能扩展。从检验转向估计，最后介绍一种构造目标量估计量并具有自动光滑性保证的方法。
]
#text(size: 9pt)[2010 数学主题分类：主类 62-01, 62G10 · 次类 62G20, 62F17]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[11.1 引言]]
光子图像分析通常涉及对测量感兴趣对象的重建，该对象成为进一步评价的主题。这种方法经常用于光子图像分析，尽管由于若干原因它可能相当成问题。
1. 由于图像有噪声且常常本质上是随机的，完整重建依赖于正则化泛函的选择以及相应的图像先验假设，这些假设常常隐含在重建算法中。与此相关，重建依赖于一个或多个调节参数的选择。恰当选择是一项敏感任务，特别是当噪声水平高和/或不均匀时。
2. 物体尺寸可能低于光学器件的分辨率，这进一步阻碍完整重建。
3. 随着分辨率提高，待恢复对象本身也变得随机，因为其精细结构随后取决于例如蛋白质的构象状态，且恢复对象的解释可能成为问题。

本章旨在仔细讨论此类问题，并讨论具有统计保证的光子图像分析。这将分两步进行。在第11.2节中，我们综述一些近期方法，它们避开图像的完整恢复，在上述困难情形中提取某些相关信息。在此基础上(见第11.3节)，我们把这些方法也扩展到完整重建合理但仍困难的情形，例如当必须恢复对象的多尺度性质时。在两种情形中，我们都特别强调所提供方法的统计保证。

通常完整恢复感兴趣对象并非有效任务的例子如图11.1中央所示，其中显示一个大得多的图像的细节(完整图像见[1]图1)。被研究样品由 DNA 折纸组成，其设计使每个信号簇包含多达 24 个荧光标记，排列成两条各多达 12 个标记、间距 71 纳米(nm)的链(此类 DNA 折纸的草图见图11.1左图)。由于基本上已知真值，它用作真实世界幻影。

数据用 STED(受激辐射损耗)显微镜在马克斯·普朗克生物物理化学研究所纳米生物光子学系 Stefan Hell 实验室记录。与经典荧光显微术相反，STED 显微术的分辨率理论上不受限，可以通过增加损耗激光强度提高[2]。然而这种增加以焦斑强度下降为代价，这在实际中限制分辨率。因此，潜在信号与 STED 显微镜 PSF 的卷积不可避免，DNA 折纸(或标记形状)的完整重建似乎困难。然而对多数目的这也不相关。相反，不那么宏大的任务仍提供重要信息，例如这些荧光标记的位置。这可以通过统计检验完成，这大概比重建(统计术语中为估计)简单得多的任务，并且可以定制来回答特定问题："有多少条标记链?"以及"DNA 折纸位于何处?"。图11.1右图显示通过这种统计检验找到的标记位置(来自图11.1中间图的数据)，该检验将在后面介绍。

#figfile("11.1", [[1]图1的细节。左：单个 DNA 折纸的草图；中：随机分布 DNA 折纸图像的细节；右：检测到的标记链], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[11.2 统计假设检验]]
#text(size: 10.8pt, weight: "bold")[11.2.1 引言]
我们将看到，在上述例子(图11.1)中恰当检验已经是复杂任务。因此，在本节中我们首先在基本设置中介绍统计检验概念。统计假设检验的第一步是定义所谓原假设 $H$ 和备择假设 $K$:
$H$:"待否定的假设";$K$:"待证实的假设"。
例如，$H$ 可能对应图像中某个给定区域不含标记的假设，$K$ 对应相反，即该区域至少有一个标记。统计显著性检验是一种决策规则，它基于给定数据允许区分 $H$ 和 $K$。如果满足某准则，就拒绝 $H$ 并假定 $K$。若不满足，则不能拒绝 $H$。例如，噪声图像中某给定区域的光子计数使人相信其中至少有一个标记。这可以通过检查该区域探测到的总光子数是否大于某阈值来检验。然而，由于光子发射和背景噪声涉及的随机性，这种发现关联着(一定)出错风险。统计检验旨在控制这一风险。因此，在进行统计检验之前，指定可容忍风险 $alpha$，通常在 0.01 到 0.1 范围，对应对错误率的接受：平均而言最多在 $alpha dot 100%$ 的情况下原假设 $H$ 被错误拒绝。这样的 $alpha$ 称为显著性水平。写为
#eqn("11.1")[$ P("H 被拒绝而 H 为真") <= alpha. $]
#noind[这里 $P$ 泛指 $H$ 下所有可能分布，$P(A)$ 表示事件 $A$ 的概率。如果检验准则选择使(11.1)成立，相应检验称为水平 $alpha$ 检验。检验正确拒绝 $H$ 的能力称为检测功效。如果 $H$ 对应某给定区域没有标记的假设，则检验(即基于数据的决策程序)被构造为使在空区域错误检测标记的概率 $alpha$ 得到控制。$H$ 和 $K$ 的选择使 $H$ 的错误拒绝被视为更严重的错误并预先控制。在我们的情形中，这意味着把荧光团的错误检测视为比漏掉荧光团更严重的错误。]

#text(size: 10.8pt, weight: "bold")[11.2.2 一个简单例子]
为更严格地展示这一概念，我们现在考虑一个非常简单的 高斯模型，它可作为更复杂模型的代理。假设观察到数据
#eqn("11.2")[$ Y_i = mu_i + epsilon_i, quad i = 1, dots, n, $]
#noind[其中 $mu_i >= 0$ 表示隐藏在观测 $Y_i$ 中的可能"信号",$epsilon_i tilde cal(N)(0, 1)$ 是独立正态随机变量，方差 $sigma^2 = 1$(为简单起见)。暂时假设所有信号具有相同强度，$mu_i equiv mu >= 0$。兴趣在于确立 $mu > 0$，即数据中存在这种信号。因此我们设]
#eqn("11.3")[$ H: mu = 0 ("待否定") quad "对" quad K: mu > 0 ("待证实"). $]
#noind[现在目标是在给定 $Y_1, dots, Y_n$ 下找到合适准则，以有利于或反对 $H$ 的方式决策，使错误拒绝 $H$ 的误差由 $alpha$ 控制。从统计角度看，目标是推断 $Y_i$ 的均值，它应接近数据的经验均值 $overline(Y) = 1/n sum_(i=1)^n Y_i$。直观决策规则是检查 $overline(Y)$ 是否"明显"大于零，比如对合适阈值 $gamma_alpha > 0$ 检查 $overline(Y) > gamma_alpha$。我们考虑归一化(即单位方差)和]
#eqn("11.4")[$ T(Y) := 1/(sqrt(n)) sum_(i=1)^n Y_i, $]
#noind[并对给定 $alpha > 0$ 选择阈值 $gamma_alpha$ 使(11.1)中取等号。由于在假设 $H$ 下 $mu = 0$，这给出]
#eqn("11.5")[$ P("H 被错误拒绝") = P(1/sqrt(n) sum_(i=1)^n epsilon_i >= gamma_alpha) = P(cal(N)(0, 1) >= gamma_alpha) = 1 - Phi(gamma_alpha) = alpha, $]
#noind[因为 $1/sqrt(n) sum_(i=1)^n epsilon_i tilde cal(N)(0, 1)$。这里 $Phi$ 表示标准正态随机变量的累积分布函数：$Phi(x) = 1/sqrt(2 pi) integral_(-infinity)^x e^(-y^2/2) dif y$。如果 $H$ 成立，即 $mu = 0$，选择 $gamma_alpha = z_(1-alpha)$ 时(11.5)成立，其中 $z_(1-alpha)$ 是标准正态分布的 $(1-alpha)$ 分位数，例如 $alpha = 0.05$ 时 $z_(1-alpha) = 1.6449$。当 $T(Y) > z_(1-alpha)$ 时拒绝 $H$ 的统计检验称为 Z 检验，是水平 $alpha$ 检验。]

此外，如果存在信号，即 $mu_i equiv mu > 0$，则
#text(size: 8.8pt)[$ P_(mu_i equiv mu)("H 被正确拒绝") = P_(mu_i equiv mu)(1/n sum_(i=1)^n (mu + epsilon_i) >= gamma_alpha) = 1 - P(cal(N)(0, 1) > mu sqrt(n) - z_(1-alpha)) = 1 - Phi(mu sqrt(n) - z_(1-alpha)). $]
#noind[由于对 $x >= 1/sqrt(2 pi)$ 有 $1 - Phi(x) <= exp(-1/2 x^2)$(见例如[3]不等式(1.8))，我们得到]
#text(size: 8.8pt)[$ P_(mu_i equiv mu)("H 被正确拒绝") >= 1 - exp(-1/2 n (mu - z_(1-alpha)/sqrt(n))^2) >= 1 - exp(-1/4 n mu^2), $]
#noind[对足够大的 $n$。这意味着如果数据点数 $n$ 增长，Z 检验的检测功效($mu > 0$ 情形)指数快速收敛到 1。这个检验以直观方式导出，但可以证明它是一致最强大(UMP)检验(见[4]第3.4章)。这意味着对所有 $mu > 0$(即备择 $K$ 成立)，检测功效在所有满足(11.1)的水平 $alpha$ 检验中被最大化，即对我们基于数据 $Y_1, dots, Y_n$ 的设定中可能想到的所有决策规则。]

#figfile("11.2", [三种不同信号(上行)和噪声信号(下行)], width: 82%)

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[Z 检验] 把测量集合的归一化经验均值与给定阈值比较，以评估与给定常数 $mu_0$ 的位置差异。当 $mu_0 = 0$ 时，Z 检验在 $1/sqrt(n) sum_(i=1)^n Y_i > z_(1-alpha)$ 时拒绝 $H: mu = mu_0 = 0$ 以支持 $K: mu > 0$。如果数据 $Y_1, dots, Y_n$ 独立且 $cal(N)(mu, 1)$ 分布，这是水平 $alpha$ 下最好的可能检验。
]

#text(size: 10.8pt, weight: "bold")[11.2.3 图像上的检验]
随后，我们考虑三幅大小为 $60 times 60$ 的说明性合成图像，如图11.2所示(上方面板为无噪声版本，下面板为噪声图像)。这些用于解释如何把上述简单 Z 检验扩展到检测图像中的信号，这是更复杂的任务。为说明，暂时假设这些图像中每个像素的强度 $Y_i, i = 1, dots, n$ 服从 $cal(N)(mu_i, 1)$ 分布，其中每个 $mu_i$ 取四个值 $0, 2, 3.5$ 和 5 之一(见图11.2)。现在目标是把图像分割成有信号区域和空区域，同时保持统计误差保证。注意我们并不旨在恢复每个 $mu_i$ 的精确值，只恢复它是否为正(有信号)。为此，我们将在这幅图像的不同(且可能重叠)区域上执行许多"局部"统计 Z 检验。我们将讨论若干方法(情景 1--5)，逐步推导我们的最终解决方案(情景 5)。结果表明，关键问题将是同时控制所有这些检验错误决策的统计误差(总误差)。

*情景 1(已知位置，对中心 $20 times 20$ 方块作一次检验)* 暂时假设我们只对中心 $20 times 20$ 方块(图11.3上行蓝框)中是否有信号感兴趣，即固定待研究位置。对于该任务，现在对中心方块作水平 $alpha = 0.05$ 的 Z 检验，像素数 $n = 20 times 20 = 400$，即检验统计量
#eqn("11.6")[$ T_"中央 20×20 方块"(Y) := 1/20 sum_"中央 20×20 方块" Y_i $]
#noind[与 $z_(1-alpha) = 1.6449$ 比较。检验只允许两种结果：拒绝($H$：方块中无信号)或不拒绝。图11.3第二行描绘结果。在三幅检验图像的每一幅中，Z 检验正确识别中心方块有信号，为可视化，该方块标为绿色。检验决策正确，然而无法从该检验得出更多(局部的)信息。尽管如此，这给我们关于如何获得区域分割的第一指导，这是我们的最终任务。注意，虽然我们没有假定所有信号强度相同的备择(回顾第11.2.2节)，我们推导的 Z 检验仍然适用。这只会影响功效。关键是在所有信号 $mu_i = 0$ 的假设下检验正确控制水平 $alpha$ 的误差。]

给定感兴趣区域(RoI)，像上一情景那样对整个区域作一次检验，只能推断整个 RoI，即最大尺度， finer details 无法辨别。下一步我们考虑最细的可能尺度，即在单像素上检验，希望同时提取图像不同部分的更详细 信息。

*情景 2(已知位置，$20 times 20$ 方块中逐像素检验)* 再次假设我们只对中心 $20 times 20$ 方块内检验感兴趣。现在对中心 $20 times 20$ 区域中每个条目分别作检验，总共 400 次检验。检验统计量 $T_("第 i 个像素")(Y)$ 由像素值给出。为简单，我们考虑仅基于像素 $i$ 的观测 $Y_i$ 检验像素 "$i$" 处信号存在性，即
#eqn("11.7")[$ T_("第 i 个像素")(Y) = Y_i, $]
#noind[并与 $z_(1-alpha) = 1.6449$ 比较。每个检验只允许两种结果：拒绝或不拒绝。图11.4第二行描绘示例结果(所有作出阳性检验决策的像素标为绿色)。显然情景 2 给出更详细的信号信息，但以若干错误检测为代价。这是重要问题，将在下节更详细讨论。还显然部分弱信号被漏掉(见图11.4：在左检验图像中只检测到 71.25% 的活动像素，在第二幅中为 85%)。这是由于局部检验未考虑邻居信息(周围数据)，而这些信息可借来检测强度。这也会在随后各节中改进。]

#figfile("11.3", [噪声信号(上行)和情景 1 的检验结果(下行)。方块标为绿色表示对三幅图像检验均显著], width: 82%)
#figfile("11.4", [噪声信号(上行)和情景 2 的相应检验结果(下行)。显著像素标为绿色，不显著像素为蓝色], width: 82%)

#text(weight: "bold")[错误检验决策]
有两种可能的错误检验决策：
1. 第一类错误(发生概率由 $alpha$ 控制)。这里：选择了一个不含任何信号的 RoI(见图11.4右下图)。
2. 第二类错误(漏掉拒绝，未控制)。这里：未能选择包含信号的 RoI(见图11.4左下图)。

#text(size: 10.8pt, weight: "bold")[11.2.4 多重假设检验]
在前节的情景 2 中，我们对合成图像中心方块应用了 400 次单 Z 检验。从图11.4明显看出，该方法遭受许多错误检测，特别是当信号变稀疏时(见图11.4右下图)。如果检验数增加，问题变得更加严重，如下检验情景所示。

*情景 3(未知位置，逐像素检验，整幅图像)* 如果我们没有关于应研究特定区域的先验信息，需要扫描整幅图像。把情景 2(RoI 现在是整幅图像)推广到未知信号位置情形，检验整幅图像的所有单像素。这导致 3600 次检验。结果如图11.5第二行所示。显然错误拒绝数随检验数增加。事实上这并非随机发生，而是当我们在同一图像上天真地同时执行许多检验时遇到的系统性缺陷。

*11.2.4.1 错误拒绝数* 错误拒绝的统计控制是在多重检验(即在相同数据上同时检验许多假设)中遇到的一般问题。错误拒绝随检验数增加而增加称为多重性效应。

图11.6显示在 $n$ 个独立 Z 检验中，至少发生 1(实线)、10(虚线)、75(点线)和 150(点划线)次错误拒绝的概率。曲线表明在情景 3 情形下我们需要预期至少 150 次错误检测。事实上，在 $N$ 次检验中(每次水平 $alpha$)，对数据集进行检验时发生许多错误拒绝的概率指数快速收敛到 1。

#figfile("11.6", [在 $n$(x 轴)个水平 $alpha = 0.05$ 的独立 Z 检验中，至少发生 1(实线)、10(虚线)、75(点线)和 150(点划线)次错误拒绝的精确概率(y 轴)。这里 $n = 1, 2, dots, 4000$，只要 $n$ 小于 10、75 或 150，相应概率分别为零], width: 70%)

*引理 11.1* 若 $0 < alpha <= 1/2$,$N >= 2$ 且 $k <= N log(1 + alpha) / log(N)$，则
$ P("N 次检验中至少 k 次错误拒绝") >= 1 - (1 - alpha^2)^N. $

#noind[*证明* 随机变量 $I("{第 i 次检验拒绝"})$(其中 $I$ 表示指示函数)服从参数 $alpha$ 的 Bernoulli 分布。因此，若 $alpha <= 1/2$，我们可以估计 $N >= 2$ 次检验中发生 $k$ 次错误拒绝的概率为]
#text(size: 8.8pt)[$ P("N 次中至少 k 次错误拒绝") = 1 - sum_(j=0)^(k-1) P("恰有 j 次错误拒绝") = 1 - sum_(j=0)^(k-1) binom(N, j) (1-alpha)^(N-j) alpha^j >= 1 - (1-alpha)^N sum_(j=0)^(k-1) binom(N, j). $]
#noind[由对 $k$ 的归纳(对任意 $N >= 2$)可得 $sum_(j=0)^(k-1) binom(N, j) <= N^k$，这意味着]
$ P("N 次中至少 k 次错误拒绝") >= 1 - (1-alpha)^N N^k. $
#noind[对 $k <= N log(1+alpha)/log(N)$，于是得到]
$ P("N 次中至少 k 次错误拒绝") >= 1 - (1-alpha^2)^N. $
#noind[因此，当 $N -> infinity$ 时，$N$ 次检验中至少 $k$ 次错误拒绝的概率指数快速收敛到 1。$square$]

为减少错误检测数，必须进行所谓多重性调整。关于这方面两种一般方法是控制族系误差率(FWER)和错误发现率(FDR)。这里主要关注 FWER，但将在第11.2.9节简要讨论 FDR 控制。进一步阅读参见[5]的专著及其中文献。

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[多重性效应] 如果执行多个检验而不考虑多重性，当虚假原假设稀疏时，犯许多第一类错误的机会相当大(见图11.5)。
]

#text(size: 10.8pt, weight: "bold")[11.2.4.2 FWER 的控制]
处理多重性的一种可能方法是控制族系误差率(FWER)，即控制所有执行检验中作出任何错误决策的概率。假设模型(11.2)，记 $bold(mu) = (mu_1, dots, mu_n)$ 为所有真实均值的向量，$P_bold(mu)$ 为配置 $bold(mu)$ 下的概率。在前面成像例子中，样本量 $n$ 对应像素数。情景 2 和 3 基于许多单检验(在许多单像素上)。此类单检验下文称为局部检验。每个(例如 $N$ 个)局部检验对应其自己的(局部)假设 $H_i$ 对 $K_i$。例如在情景 3 设置中，局部假设是 $H_i: mu_i = 0$ 对局部备择 $K_i: mu_i > 0$，对某个 $i = 1, dots, n$。此时当所有局部假设都检验时 $n = N$。若只检验少数，则 $N << n$。此外若检验所有 $2 times 2$ RoI，总共执行 $N approx 2n$ 次检验。

现在假设所有局部检验 $H_i$ 对 $K_i$ 都执行，每个在误差水平 $alpha/N$。那么作出任何错误拒绝的风险在水平 $alpha$ 控制，即 FWER 被控制。

*定理 11.1(Bonferroni 修正)* 给定 $N$ 个检验问题 $H_i$ 对 $K_i$,$i = 1, dots, N$，以及水平 $alpha/N$ 的局部检验，对任意配置 $bold(mu)$ 有
$ P_bold(mu)("至少一次错误拒绝") <= alpha. $

#noind[*证明*]
$ P_bold(mu)("至少一次错误拒绝") <= sum_(i=1)^N P_bold(mu)("第 i 次检验错误拒绝") <= sum_(i=1)^N P_(H_i)("第 i 次检验错误拒绝") <= sum_(i=1)^N alpha/N = alpha. $

#noind[由于右端与 $bold(mu)$ 无关，我们说 FWER 在强意义下被控制。因此每个发现可视为 $alpha$ 显著，可用于最终分割的段。在调整水平(如 $alpha/N$ 而非 $alpha$)执行检验称为水平调整检验，多重检验"拒绝那些在调整水平 $alpha/N$ 显著的 $H_i$"称为 Bonferroni 程序。我们强调，虽然定理 11.1 是为独立高斯噪声信号检测的特殊情形表述，Bonferroni 程序在更一般情形下强控制 FWER，特别是不对不同检验间依赖结构作任何假设[5，例如见第3.1.1章更详细讨论]。]

*情景 4(未知位置，逐像素，Bonferroni 调整)* 在情景 3 情形下，现在对整幅图像，即所有 $60 times 60 = 3600$ 个条目执行 Bonferroni 程序(见图11.7)。局部检验问题是 $H_i$:"第 $i$ 个像素无信号"，即 $mu_i = 0$，对 $K_i: mu_i > 0$。现在 $n = N = 3600$,$alpha = 0.05$ 时 $alpha/N approx 1.3889 times 10^(-5)$。在此情景中所有单条目与 $z_(1 - 0.05/3600) approx 4.19096$ 比较(回顾在情景 2 和 3 中每个条目与更小的阈值 1.6449 比较；注意任何水平调整对应检验阈值的增加)。结果如图11.7第二行。虽然这些检验未提供错误发现，但总共检测太少，因为只检测到部分信号。

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[Bonferroni 多重性调整] 当同时执行多个检验时调整(增加)阈值以控制总体第一类错误，即 FWER。这是非常一般但也保守的方法(特别是当信号不稀疏时)。
]

#figfile("11.5", [噪声信号(上行)和情景 3 的相应检验结果(下行)。显著像素标为绿色], width: 80%)
#figfile("11.7", [噪声信号(上行)和情景 4(FWER 控制，下行)的相应检验结果。显著像素标为绿色，不显著像素为蓝色], width: 80%)

#text(size: 10.8pt, weight: "bold")[11.2.5 与极值理论的联系]
情景 3 情形下 FWER 控制与极值理论有密切联系。回顾目标是对任意配置 $bold(mu)$ 控制 $P_bold(mu)("至少一次错误拒绝")$。由单调性，
$ P_bold(mu)("至少一次错误拒绝") <= P_(bold(mu)=0)("至少一次错误拒绝"), $
#noind[这意味着如果选择多重检验的阈值 $q$ 使]
#eqn("11.8")[$ P_(bold(mu)=0)("至少一次错误拒绝") = P(exists i in {1, dots, N}: epsilon_i > q) <= alpha, $]
#noind[则 FWER 被控制。现在由于 $P(exists i in {1, dots, N}: epsilon_i > q) = P(max{epsilon_1, dots, epsilon_N} > q)$,$q$ 可选为全局原假设 $H$ 下 $max{epsilon_1, dots, epsilon_N}$ 的 $(1-alpha)$ 分位数，]
#eqn("11.9")[$ H = union.big_(i=1)^3600 H_i: "完全没有信号", $]
#noind[即对所有 $i = 1, dots, 3600$ 有 $mu_i = 0$。此情形中(11.8)取等号。注意]
#text(size: 8.8pt)[$
  P(max{epsilon_1, dots, epsilon_N} > q) = 1 - P(max{epsilon_1, dots, epsilon_N} <= q) = 1 - P(epsilon_1 <= q "且" epsilon_2 <= q "且" dots "且" epsilon_N <= q) \
  = 1 - (P(epsilon_1 <= q))^N = 1 - (Phi(q))^N.
$]
因此
$ P(max{epsilon_1, dots, epsilon_N} > q) = alpha <==> (Phi(q))^N = 1 - alpha <==> Phi(q) = (1-alpha)^(1/N), $
#noind[给出 $q = z_((1-alpha)^(1/N))$。由于由 Bernoulli 不等式 $(1-alpha)^(1/N) < 1 - alpha/N$,$Phi^(-1)$ 的严格单调性意味着阈值相同次序，即 $z_((1-alpha)^(1/N)) < z_(1-alpha/N)$。然而容易证明对 $N >= 1$ 和 $alpha <= 1/2$,]
$ 1 - alpha + alpha^2/N < (1-alpha)^(1/N), $
#noind[因此 $z_((1-alpha)^(1/N))$ 和 $z_(1-alpha/N)$ 的差相当小，例如 $z_((1-0.05)^(1/3600)) approx 4.18516$,$z_(1-0.05/3600) approx 4.19096$。]

以下引理表明 $z_(1-alpha/N) approx sqrt(2 log(N))$(因而 $z_((1-alpha)^(1/N)) approx sqrt(2 log(N))$)。

*引理 11.2* 存在 $N_0 in NN$，使得对所有 $N >= N_0$
$ sqrt(2 log(N)) - (log log(N))/sqrt(2 log(N)) <= z_(1-alpha/N) <= sqrt(2 log(N)). $

#noind[*证明* 为从上下界估计正态分位数，我们使用]
$ phi(x)/(x + 1/x) < 1 - Phi(x) < phi(x)/x, $
#noind[[6，见不等式(10)]，其中 $phi$ 和 $Phi$ 分别是标准正态分布的密度和 cdf。由于对足够大的 $N$,]
$ 1 - Phi(sqrt(2 log(N))) <= phi(sqrt(2 log(N)))/sqrt(2 log(N)) = 1/N sqrt(4 pi log(N)) <= alpha/N, $
#noind[因而]
$ 1 - alpha/N <= Phi(sqrt(2 log(N))) <==> z_(1-alpha/N) = Phi^(-1)(1-alpha/N) <= sqrt(2 log(N)), $
#noind[右端得证。进一步有]
#text(size: 8.8pt)[$ 1 - Phi(sqrt(2 log(N)) - (log log(N))/sqrt(2 log(N))) >= phi(sqrt(2 log(N)) - (log log(N))/sqrt(2 log(N))) / (sqrt(2 log(N)) - (log log(N))/sqrt(2 log(N)) + 1/(sqrt(2 log(N)) - (log log(N))/sqrt(2 log(N)))) >= log(N)/N sqrt(2 pi) exp(-(log log(N))/(4 log(N))) >= alpha/N, $]
#noind[对足够大的 $N$，左端得证。$square$]

*11.2.5.1 走向更好的检测性质* Bonferroni 方法在多数一般情形有效。然而如图11.7所见，若逐像素应用，水平调整(及由此产生的阈值增加)对我们的目的(过于)严格。这不是 Bonferroni 调整本身造成的，因为可以证明 Bonferroni 方法的检测功效一般不能显著改进[7，第1.4.1节]。问题在于我们只把每个单像素作为局部检验输入。因此，我们将把 这从单像素扩展到更大的 RoI 系统，允许"从邻近像素借强度"。只要信号有某种结构就有意义，例如每当信号出现在(小)簇或纤维状结构中。为看出这一点，假设对 $k > 1$ 有 $mu_1 = mu_2 = dots = mu_k = mu$。未修正的逐像素 Z 检验将把每个 $Y_i$ 与阈值 $z_(1-alpha)$ 比较，即若
$ Y_i = (Y_i - mu) + mu > z_(1-alpha) $
#noind[则检测到像素中信号。如果 $mu$ 太小或噪声取负值，这几乎不可能，若执行多重性调整则更糟。如果我们把前 $k$ 个像素分组并执行分组 Z 检验，即比较 $1/sqrt(k) sum_(j=1)^k Y_j$ 与 $z_(1-alpha)$，则若]
$ sqrt(k) mu + cal(N)(0, 1) > z_(1-alpha) $
#noind[则检测到信号。这样信号被因子 $sqrt(k)$ "放大"。不幸的是，对任意 $k$ 执行将 $k$ 个像素分组的每个检验(从而纳入相关像素位置 $i$ 和数量 $k$ 一般未知的事实)不可行。然而如果数据在空间上成簇，我们可以构造遵循类似路径的合理检验程序。与其执行所有分组任意 $k$ 像素配置的检验，我们执行合并 $k times k$ 方块中所有像素的检验，对许多不同 $k$ 值，以计算和统计可行的方式"扫描"图像中此类区域的信号。现在局部检验变得(局部高度)相关(见第11.2.6节)，简单 Bonferroni 调整不再提供最佳检测功效，尽管(11.7)仍有效。这将是第11.2.6和11.2.7节的主题。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[通过聚合放大信号强度] 如果信号在空间上成簇分组，按簇检验可提高其可检测性。检验区域内所有信号强度的平均被放大簇大小的平方根倍。
]

#text(size: 10.8pt, weight: "bold")[11.2.6 扫描]
在某种方式上，在整幅图像上聚合数据(情景 1)与执行逐像素检验(如情景 2--4)两种方法是最极端的情景。经验法则是，聚合使检测更容易但以损失空间精度为代价，而逐像素检验提供最高可能空间精度但使检测更难(在 Bonferroni 水平调整后，如情景 4 所见。回顾由于检验独立，我们知道没有实质上更好的方式控制 FWER)。下一步我们结合两种思想。我们在各种不同大小方块上检验，以在可能处达到精度(小区域)，在信号不够强无法逐像素检测处(小空间尺度)获得检测功效(较大区域)。由于图像所有子方块系统由许多重叠方块组成，我们必须处理局部高度依赖的检验统计量。表11.1通过给出基于每次 1000 次模拟运行、预指定值 $alpha = 0.05$ 的族系误差率模拟值说明这一效应。考虑 $60 times 60$ 图像中大小为 $h times h$,$h in {1, 2, 3, 4, 5}$ 的方块。参数 $h$ 称为空间尺度。这个小模拟研究的结果表明，如果我们在较大方块中聚合数据，Bonferroni 修正过于严格。以下情景针对这种特定依赖结构，称为多尺度扫描。这里水平调整以最优空间自适应方式进行，即阈值既足够大以控制 FWER，又足够小使更小阈值不再能保证 FWER 控制。关键是利用所有适合 $n times n$ 图像的 $h times h$ 方块系统高度冗余。例如若一个方块向右移一像素，两个方块共享大部分像素，其内容不应作为独立处理。我们在第11.2.5节讨论了，除 Bonferroni 阈值 $z_(1-alpha/N)$ 外，全局原假设 $H$ 下 $N$ 个独立标准正态随机变量最大值分布的 $(1-alpha)$ 分位数也可用作阈值。这一思想可以通过使用
$ max_h w(h)(T_(h times h "方块")(Y) - w(h)) $
#noind[的 $(1-alpha)$ 分位数转移到此设置，其中 $w(h)$ 是大小相关修正项，给定为]
#eqn("11.10")[$ w(h) := sqrt(2 ln N / h^2 + 7 ln(sqrt(2 ln N / h^2)) / (2 ln N / h^2)). $]
#noind[在 $H$ 下，分位数可按算法 1 模拟。回顾引理 11.2 证明了分位数 $z_(1-alpha/N)$ 以及最大值分位数 $z_((1-alpha)^(1/N))$ 大约为 $sqrt(2 log(N))$。当像素在 $h times h$ 方块上聚合时，相应分位数可证明一阶渐近为 $sqrt(2 log(N/h^2))$((11.10)中 $w(h)$ 的首项，详见定理 11.2)，这对应 $N/h^2$ 个独立检验情形。这被纳入算法 1 所述阈值构造。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[算法 1：阈值的模拟] \
*参数：* 蒙特卡洛运行数 $M in NN$，最大尺寸 $h_max in NN$，显著性水平 $alpha in (0, 1)$ \
1. 对 $n = 1, 2, dots, M$ 做 \
2. 抽取 i.i.d. 数据 $Y_i tilde cal(N)(0, 1)$,$1 <= i <= n$; \
3. 对 $1 <= h <= h_max$ 做 \
4. 计算所有检验统计量 $T_(h times h "方块")(Y)$; \
5. 计算所有 $w(h)(T_(h times h "方块")(Y) - w(h))$; \
6. 把其最大值存入 $q_h$; \
7. 设 $t_i := max_(1<=h<=h_max) q_h$; \
8. 对值 $t_i$ 排序使 $t_1 <= dots <= t_M$; \
9. 选择 $j in {1, dots, M}$ 使 $j/M <= alpha < (j+1)/M$; \
10. 设 $q_(1-alpha)^h = t_j / w(h) + w(h)$;
]

算法 1 第 12 行定义了大小相关阈值 $q_(1-alpha)^h = t_j/w(h) + w(h)$。把每个 $T_(h times h "方块")(Y)$ 与 $q_(1-alpha)^h$ 比较得到多重性调整的多重检验程序。注意算法 1 近似了全局原假设下所有局部相关检验统计量最大值的分位数。这样，依赖结构被精确考虑。

*情景 5(未知位置，多尺度扫描)* 现在对若干不同扫描检验聚合检验结果。我们考虑检验每个像素，以及检验每个 $2 times 2$、$3 times 3$、$4 times 4$ 和 $5 times 5$ 方块。总共 16,830 次检验。现在调整水平以考虑局部相关性。固定 $alpha = 0.05$ 并计算所有检验统计量 $T_(h times h "方块")(Y)$(见(11.6))。局部假设 $H_(h times h "方块")$ 是
#eqn("11.11")[$ H_(h times h "方块"): "mu_i equiv 0 于" h times h "方块". $]
#noind[每个 $T_(h times h "方块")(Y)$ 与大小相关阈值 $q_(1-alpha)^h$ 比较，这些阈值按算法 1 生成并列于表11.2。若相应检验统计量大于阈值，即若]
#eqn("11.12")[$ T_(h times h "方块")(Y) = 1/h sum_(h times h "方块") Y_i > q_(1-alpha)^h, $]
#noind[则拒绝特定 $h times h$ 方块中无信号的局部假设。所有显著方块被存储，最后在所有方块比较完成后，对每个像素绘制显著的最小方块。不同大小的发现被颜色编码，对每个像素绘制检测到信号的最小方块对应颜色。结果如图11.8所示。该方法的一大优势是弱信号现在也完全包含在分割中，与甚至未调整的情景 2 方法相反(比较图11.4和11.8左下图)。颜色编码还可视化了强信号区域，因此包含数据的"结构信息"。]

#tableblock("11.1", [大小为 $h times h$ 像素的局部平均矩阵在标称水平 $alpha = 0.05$ 下的 FWER 模拟值],
 table(columns: (auto, auto, auto, auto, auto, auto, auto), inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([$h times h$], [1×1], [2×2], [3×3], [4×4], [5×5], [10×10]),
  [观测错误率], [0.049], [0.046], [0.043], [0.028], [0.025], [0.016]))
#tableblock("11.2", [可变大小窗口扫描检验的尺度相关分位数],
 table(columns: (auto, auto, auto, auto, auto, auto, auto), inset: 3pt, align: center, stroke: 0.4pt + luma(160),
  table.header([$alpha$], [$q_(1-alpha)^1$], [$q_(1-alpha)^2$], [$q_(1-alpha)^3$], [$q_(1-alpha)^4$], [$q_(1-alpha)^5$], [16,830 次检验 Bonferroni]),
  [0.1], [5.115], [4.760], [4.531], [4.345], [4.208], [4.380],
  [0.05], [5.267], [4.921], [4.698], [4.527], [4.385], [4.528],
  [0.01], [5.581], [5.2538], [5.043], [4.883], [4.750], [4.875]))

情景 5 的程序仍强控制 FWER，尽管阈值可以选得比 Bonferroni 方法小。当 $N$ 和 $h$ 增大时更是如此，但从 $h = 4$ 起可见，与表11.1中值相符。这得益于检验间强局部相关性。粗略地说，对移动窗口每个大小，对该大小的(最大)非重叠方块数作 Bonferroni 型调整，这是相当大的放松。值得注意的是，包含许多不同大小的代价极小。更多理论细节见第11.2.7节。

结束本节时应强调，在许多情形中我们不会遇到矩形信号，然而小矩形可视为更复杂结构的构建块。如果可获得特定形状信息，只要区域不太不规则且区域集满足 Vapnik-Cervonenkis 型复杂度条件(详见[8])，就可纳入检验程序。多尺度扫描方法文献浩瀚。在成像特定背景下，读者也可参看[9–12]的相关思想。

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[多尺度扫描] 以概率保证 $1-alpha$，情景 5 所述多尺度扫描程序中选择的所有 RoI 都有效。因此，我们得到定位的 RoI：信号足够强处，并从聚合中获益，如第11.2.5.1节所述；信号弱且逐点检测太困难处也是如此。
]

#figfile("11.8", [噪声信号(上行)和情景 5 的相应检验结果(下行)。显著 $5 times 5$ 方块绘为黄色。显著 $1 times 1$–$4 times 4$ 方块绘为绿色，亮度递增。对每个像素绘制发现显著的最小方块。不显著区域着蓝色], width: 82%)

#text(size: 10.8pt, weight: "bold")[11.2.7 多尺度扫描检验的理论]
以下定理是情景 5 的理论基础。

*定理 11.2* 假设观测到独立 $cal(N)(mu_i, 1)$ 变量的 $n times n$ 阵列，$H subset {1, dots, n}$ 是方块边长集合。对 $h in H$ 记 $cal(S)(h)$ 为所有 $h times h$ 方块集合。令 $N = n^2$, $w(h)$ 如(11.10)定义，并令 $q_(1-alpha)$ 为
#eqn("11.13")[$ max_(h in H) max_(S in cal(S)(h)) w(h)(T_S(Y) - w(h)) $]
#noind[在全局假设 $H$:"任何方块中均无信号"下的 $1-alpha$ 分位数。对每个满足]
#eqn("11.14")[$ T(R) >= q_(1-alpha)/w(h) + w(h) $]
#noind[的假设 $H_(h times h "方块")$(见(11.11))拒绝。
(i) 这给出多重检验，其水平 $alpha$ 的 FWER 在渐近(当 $|H|/n -> 0$, $n -> infinity$)强意义下被控制。
(ii) 该检验在检测信号稀疏矩形区域方面是极小极大最优的。]

断言(i)和(ii)由[1]中定理 7 和 2 得出。粗略而言，前一定理的实质是，我们只需对大约 $n^2/h^2$(对应独立检验数)作多重性控制，而不是 $(n-h+1)^2$(对应全部检验实际数)。强意义 FWER 控制意味着所有显著方块可用于最终分割(图11.8下行)。

在本章中我们主要关注 FWER 控制，然而更弱的误差控制方式也受到关注。非常突出的是错误发现率(FDR,[13])，我们将在第11.2.9节简要讨论。

#text(size: 10.8pt, weight: "bold")[11.2.8 反卷积与扫描]
在光子成像中会出现额外困难。首先，我们必须处理非高斯和非 i.i.d. 数据(见第4章)，例如服从强度为 $lambda_i$ 的非齐次泊松分布。只要强度不太小，高斯近似就验证模型(11.2)是此类情形的合理代理。相应多尺度检验的形式论证基于[14]的近期结果，细节见[1]。这种近似付出的代价是可使用检验区域尺寸有下界，因为需要聚合若干数据点($n$ 的对数阶)以使高斯近似有效。为记号简便，第11.2.7节只讨论高斯情形，其它分布的推广见[8]。

其次，与成像器件 PSF 的卷积导致模糊。图11.9第一行显示图11.2上行所示合成图像的卷积版本，中间行是这些卷积图像的噪声版本。注意卷积后一些结构肉眼不再可辨。把情景 5 的多尺度扫描方法天真地应用于卷积数据(图11.9中间行)时，结果(图11.11下行)表明这确实不是竞争策略，并强烈建议考虑卷积。

我们现在简要概述如何把多尺度扫描程序(情景 5)适配到卷积设置。注意在数据(11.2)情形下，对特定方块 $S$，检验统计量(11.6)可写为
$ T_S(Y) = ⟨ I_S, Y ⟩, $
#noind[其中 $Y = (Y_1, dots, Y_n)$ 表示数据向量，$I_S$ 表示 $S$ 上的缩放指示函数，即若 $j in S$ 则 $I_S(j) = 1/sqrt(|S|)$，否则为 0。现在把指示函数视为探针函数系统，在数据 $Y$ 上检验。在与 PSF $k$(例如显微镜的)卷积情形下，模型(11.2)变为]
#eqn("11.15")[$ Y_i^* = (mu * k)_i + epsilon_i, quad i = 1, dots, n, $]
#noind[其中 $"*"$ 表示卷积。目标是找到作用于卷积数据的探针函数，记为 $I_S^*$，使]
$ ⟨ I_S^*, Y^* ⟩ approx ⟨ I_S, Y ⟩, $
#noind[即 $I_S^*$ 应局部反卷积。令 $bold(mu) = (mu_1, dots, mu_n)$。若 $cal(F)$ 表示离散傅里叶变换，由 Plancherel 等距和卷积定理]
$ ⟨ I_S, bold(mu) ⟩ = ⟨ cal(F)^(-1)(cal(F) I_S / cal(F) k), bold(mu) * k ⟩. $
#noind[这意味着(若 $cal(F) k != 0$)]
#eqn("11.16")[$ I_S^* = cal(F)^(-1)(cal(F) I_S / cal(F) k) $]
#noind[是数据(11.15)的合理探针系统选择，适配卷积的统计量为]
$ T_S^*(Y^*) = ⟨ I_S^*, Y^* ⟩. $
#noind[现在可按算法 1 导出合适阈值执行情景 5，用 $I_S^*$ 替代 $I_S$,FWER 被控制。更准确地说，可以证明定理 11.2 也适用于此情景(详见[1])。图11.10d 显示该适配检验程序(MISCAT)应用于原始数据(图11.10a)的结果。作为比较，我们也把情景 5 天真地应用于数据集(图11.10f)。类似于[15]，可选择 $I_S$ 使带 $I_S^*$ 的 MISCAT 在检测功效方面表现最优。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[反卷积与扫描] 在卷积问题中，空间区域(例如方块)上的像素值之和将被像素上的探针泛函(加权和)替代，这些泛函可针对给定卷积 $K$ 最优设计。所得多尺度检验扫描所有探针泛函，产生实质上更精确的分割结果(直接比较见图11.10左下和右下面板)。它仍控制 FWER。
]

#figfile("11.9", [卷积后的信号(上行)、噪声版本(中间行)以及情景 5 天真应用于卷积数据的相应检验结果(下行)。显著 $5 times 5$ 方块绘为黄色。显著 $1 times 1$–$4 times 4$ 方块绘为绿色，亮度递增。对每个像素绘制发现显著的最小方块。不显著区域着蓝色], width: 92%)
#figfile("11.10", [[1]中图 2。实验数据及由不同检验计算的相应 90% 显著性图。显著性图的颜色编码始终显示最小显著性的尺寸($"nm"^2$)，参见正文。a--c 数据及放大区域，d MISCAT,e 带反卷积的单尺度检验，f 无反卷积的多尺度扫描检验], width: 96%)

#text(size: 10.8pt, weight: "bold")[11.2.9 FDR 控制]
如本章前几节所述，随着样本量增加(因而检验数增加),FWER 控制变得更困难，因此可能导致低检测功效，例如三维成像中。因此，获得不那么保守的误差控制程序的一种策略是放松 FWER。最突出的放松是错误发现率(FDR [13])，定义为
$ "FDR" = EE(("错误拒绝数") / max{"所有拒绝数", 1}), $
#noind[即所有拒绝中错误拒绝的平均比例。因此与 FWER 相反，该准则随拒绝数缩放。FDR 控制一般比 FWER 控制要求更弱。控制 FDR 的程序通常用 p 值表示。在 Z 检验情形，检验统计量如(11.12)中 $T_(h times h "方块")(Y)$,p 值给出为]
#eqn("11.17")[$ p_(h times h "方块") = 1 - Phi(T_(h times h "方块")(Y)), $]
#noind[其中 $Phi$ 表示标准正态分布的累积分布函数。p 值越小，应拒绝原假设的证据越强。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[Benjamini-Hochberg 程序([13])] 考虑由独立检验组成的多重检验程序，其 p 值为 $p_1, dots, p_N$。把 p 值递增排序，$p_((1)) <= p_((2)) dots <= p_((N))$，拒绝所有满足 $p_i <= alpha hat(k)/N$ 的原假设，其中 $hat(k) = max{k | p_((k)) <= alpha k/N}$。
]

文献[16]已提出上述程序，但指出该方法缺乏理论依据，[13]给出了理论依据，证明 $"FDR" <= N_0/N alpha$，其中 $N_0$ 表示真实原假设数。

*情景 6(Benjamini-Hochberg(BH)程序)* 在情景 3 情形下，我们也对第三幅检验图像的所有 $60 times 60 = 3600$ 个条目执行 BH 程序(见图11.11左图)。结果如图11.11最右面板所示，而中间为比较起见显示同一数据集上 Bonferroni 程序结果。显然找到了更多信号部分，然而仍漏掉若干阳性，并包含一个错误发现。

FDR 控制文献浩瀚，已有许多推广。例如如果 $N_0/N$ 远小于 1，对应非稀疏信号情形，该程序在远低于 $alpha$ 的水平控制 FDR，并且已提出从数据估计 $N_0/N$ 的 BH 改进版本(见例如[17,18]及其中文献)。

虽然由于像素间独立，BH 程序在检验情景 2 和 3 中保证 FDR 控制，但在情景 5 中由于强局部相关性，特别是存在卷积时，情况更微妙，合适的 FDR 程序仍是开放问题，作者正在研究。我们强调，虽然许多作者研究了特定依赖结构下的 FDR 控制，例如[19,20]及其中文献，但现有方法没有提供针对光子成像中出现的反卷积问题定制的程序。构造此类调整方法是未来研究的一个有价值重点。

#figfile("11.11", [噪声信号(左)、Bonferroni 调整后逐像素检验结果(中)以及情景 6 的 FDR 控制检验结果(右)。两个多重检验程序均取 $alpha = 0.05$。显著像素标为绿色，不显著区域着蓝色], width: 92%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[11.3 统计多尺度估计]]
如果进一步对未知信号的恢复(估计)感兴趣，第11.2.6和11.2.8节发展的多尺度检验程序实际上为该任务提供了一组可行候选，因为落入上述检验之一接受区域的所有信号可视为"可能"，因为它们不能被这种扫描检验拒绝。更准确地说，假设模型(11.15)，任何满足
#eqn("11.18")[$ max_(h in H) max_(S in cal(S)(h)) w(h)(⟨ I_S^*, Y^* - tilde(bold(mu)) * k ⟩ - w(h)) <= q_(1-alpha)^* $]
#noind[的信号 $tilde(bold(mu))$ 都不能被拒绝。这里 $H$ 和 $cal(S)(h)$ 在定理 11.2 中定义，$q_(1-alpha)^*$ 是(11.18)左端把 $(Y^* - tilde(bold(mu)) * k)$ 替换为噪声 $epsilon$ 时的 $(1-alpha)$ 分位数，$w(h)$ 是(11.10)给出的尺度修正项，$I_S^*$ 如(11.16)。]

在所有满足(11.18)的候选 $tilde(bold(mu))$ 中，我们选取最正则的估计。这通过定义在 $bold(mu)$ 定义域 $D$ 上的(凸)泛函 $S(dot)$ 完成，它编码未知信号的先验信息，例如稀疏性或光滑性。因此，最终估计量 $hat(bold(mu))$ 定义为
#eqn("11.19")[$ hat(bold(mu)) in arg min_(tilde(bold(mu))) S(tilde(bold(mu))) quad "受约束于" quad tilde(bold(mu)) "满足" (11.18). $]
#noind[由于 $q_(1-alpha)^*$ 的选择，我们容易得到正则性保证]
$ P_bold(mu)(S(hat(bold(mu))) <= S(bold(mu))) >= 1 - alpha $
#noind[对所有 $bold(mu) in D$ 一致成立，即所得估计量至少与真值一样正则的概率为 $1-alpha$，无论真值配置 $bold(mu)$ 如何。此外，剩余残差 $Y^* - hat(bold(mu)) * k$ 被第11.2.8节所述多尺度程序接受为纯噪声。]

在讨论如何求解最小化问题(11.19)的可能方式之前，注意
$ ⟨ I_S^*, Y - tilde(bold(mu)) * k ⟩ = ⟨ I_S^*, Y ⟩ - ⟨ I_S, tilde(bold(mu)) ⟩ $
#noind[在(11.18)中成立，因此可以通过避免 $tilde(bold(mu))$ 与 $k$ 间卷积来加速计算。接下来强调(11.19)的离散化具有形式]
#eqn("11.20")[$ arg min_(tilde(bold(mu))) S(tilde(bold(mu))) quad "受约束于" quad lambda <= K tilde(bold(mu)) <= overline(lambda), $]
#noind[其中 $lambda, overline(lambda)$ 是向量，$K$ 是矩阵，且 $"<="$ 逐元素作用。因此，只要 $S$ 凸，整个问题就是凸的(但非光滑)，可用许多流行方法求解。算法 2 给出一种可能，它来自把原始-对偶混合梯度方法[21]应用于(11.20)一阶最优性条件的等价重构(由凸性这些条件必要且充分)。]

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[算法 2:(11.20)的原始-对偶混合梯度方法] \
*参数：* 取 $sigma, tau > 0$ 使 $sigma tau norm(K)^2 < 1$，以及 $theta in [0, 1]$；初始化：设 $overline(bold(mu))^0 = bold(mu)^0 in D(K)$, $nu^0 in R(K)$ \
1. 对 $n = 1, 2, dots$ 做 \
2. $nu^n = nu^(n-1) + sigma K overline(bold(mu))^(n-1);$ \
3. $nu^n = max{nu^n - sigma overline(lambda), 0} + min{nu^n - sigma lambda, 0};$ \
4. $bold(mu)^n = arg min_(tilde(bold(mu))) 1/(2 tau) norm(tilde(bold(mu)) - (bold(mu)^(n-1) - tau K^* nu^n))^2 + S(tilde(bold(mu)));$ \
5. $overline(bold(mu))^n = bold(mu)^n + theta(bold(mu)^n - bold(mu)^(n-1));$
]

算法 2 依赖所谓 $S$ 近端算子的高效计算，见第 4 行。多数情形中，若 $S$ 是 $ell_p$ 范数($1 <= p <= infinity$)，它有解析形式；若 $S$ 是全变差半范数，则有高效求解器[22]。

算法 2 的一个替代是交替方向乘子法(ADMM)，它可直接应用于(11.20)，并与任何凸泛函 $S$ 兼容[23]。然而算法 2 避免投影到凸集交集上，若算法 2 第 4 步能高效计算，实践中快得多。与此问题相关的进一步算法见第6章和第12章。

我们强调，(11.18)--(11.19)中估计量 $hat(bold(mu))$ 的关键部分是从第11.2.8节选择探针泛函 $I_S^*$。图11.12中，该估计量称为 MiScan(多尺度图像扫描缩写)，而 MrScan(多尺度残差扫描缩写)表示形式类似的估计量，但 $I_S^*$ 替换为 $I_S$(见[23–26])，即探针泛函中未显式考虑卷积。在一系列尺度(即各种大小)上，MiScan 相比 MrScan 恢复显著更多特征。

对于回归模型(11.2)，即模型(11.15)中 $k = delta_0$ 狄拉克 delta 函数，(11.18)--(11.19)估计量 $hat(bold(mu))$ 有良好理论认识。在 $S$ 为 Sobolev 范数情形，[27]证明了固定光滑性 Sobolev 函数中 $hat(bold(mu))$ 的极小极大最优性，[28]进一步证明变光滑性 Sobolev 函数上的最优性(自适应性)。在 $S$ 为全变差半范数情形，[29]证明此类估计量对有界变差函数的极小极大最优性。以上所有结果都针对 $L^p$ 风险($1 <= p <= infinity$)建立。对更一般的模型(11.15),[30]给出关于相对较弱误差度量 Bregman 散度的一些渐近分析。在卷积模型中探索(11.16)探针泛函的 MiScan 详细分析仍开放，作者正在研究。

#figfile("11.12", [反卷积问题上的比较(SNR = 100，卷积核 $k$ 满足 $cal(F) k = 1/(1 + 0.09 norm(dot)^2)$)。MiScan 由(11.18)--(11.19)定义；MrScan 类似 MiScan，但 $I_S^*$ 替换为 $I_S$；两种方法的正则化泛函 $S$ 均选为全变差半范数], width: 92%)

#refhead()
#refs-list(
 [1. Proksch, K., Werner, F., Munk, A.: Multiscale scanning in inverse problems. Ann. Statist. *46*(6B), 3569–3602 (2018). https://doi.org/10.1214/17-AOS1669],
 [2. Hell, S.W.: Far-field optical nanoscopy. Science *316*, 1153–1158 (2007)],
 [3. Feller, W.: An Introduction to Probability Theory and Its Applications. Vol. I, 2nd ed. John Wiley and Sons, Inc., New York; Chapman and Hall, Ltd., London (1957)],
 [4. Lehmann, E.L., Romano, J.P.: Testing Statistical Hypotheses. Springer Texts in Statistics, 3rd edn. Springer, New York (2005)],
 [5. Dickhaus, T.: Simultaneous Statistical Inference. Springer, Heidelberg (2014). https://doi.org/10.1007/978-3-642-45182-9. With applications in the life sciences],
 [6. Gordon, R.D.: Values of Mills' ratio of area to bounding ordinate and of the normal probability integral for large values of the argument. Ann. Math. Stat. *12*, 364–366 (1941)],
 [7. Donoho, D., Jin, J.: Higher criticism for detecting sparse heterogeneous mixtures. Ann. Statist. *32*(3), 962–994 (2004). https://doi.org/10.1214/009053604000000265],
 [8. König, C., Munk, A., Werner, F.: Multidimensional multiscale scanning in exponential families: limit theory and statistical consequences (2018+). Ann. Statist., to appear],
 [9. Arias-Castro, E., Donoho, D.L., Huo, X.: Near-optimal detection of geometric objects by fast multiscale methods. IEEE Trans. Inform. Theory *51*(7), 2402–2425 (2005). https://doi.org/10.1109/TIT.2005.850056],
 [10. Donoho, D.L., Huo, X.: Beamlets and multiscale image analysis. In: Multiscale and Multiresolution Methods, Lect. Notes Comput. Sci. Eng., vol. 20, pp. 149–196. Springer, Berlin (2002). https://doi.org/10.1007/978-3-642-56205-1_3],
 [11. Sharpnack, J., Arias-Castro, E.: Exact asymptotics for the scan statistic and fast alternatives. Electron. J. Stat. *10*(2), 2641–2684 (2016). https://doi.org/10.1214/16-EJS1188],
 [12. Siegmund, D., Yakir, B.: Tail probabilities for the null distribution of scanning statistics. Bernoulli *6*(2), 191–213 (2000). https://doi.org/10.2307/3318574],
 [13. Benjamini, Y., Hochberg, Y.: Controlling the false discovery rate: a practical and powerful approach to multiple testing. J. Roy. Statist. Soc. Ser. B *57*(1), 289–300 (1995)],
 [14. Chernozhukov, V., Chetverikov, D., Kato, K.: Gaussian approximation of suprema of empirical processes. Ann. Statist. *42*(4), 1564–1597 (2014). https://doi.org/10.1214/14-AOS1230],
 [15. Schmidt-Hieber, J., Munk, A., Dümbgen, L.: Multiscale methods for shape constraints in deconvolution: confidence statements for qualitative features. Ann. Statist. *41*(3), 1299–1328 (2013). https://doi.org/10.1214/13-AOS1089],
 [16. Simes, R.J.: An improved Bonferroni procedure for multiple tests of significance. Biometrika *73*(3), 751–754 (1986). https://doi.org/10.1093/biomet/73.3.751],
 [17. Kumar Patra, R., Sen, B.: Estimation of a two-component mixture model with applications to multiple testing. J. Roy. Statist. Soc. Ser. B *78*(4), 869–893 (2016). https://doi.org/10.1111/rssb.12148],
 [18. Storey, J.D., Taylor, J.E., Siegmund, D.: Strong control, conservative point estimation and simultaneous conservative consistency of false discovery rates: a unified approach. J. Roy. Statist. Soc. Ser. B *66*(1), 187–205 (2004). https://doi.org/10.1111/j.1467-9868.2004.00439.x],
 [19. Benjamini, Y., Yekutieli, D.: The control of the false discovery rate in multiple testing under dependency. Ann. Statist. *29*(4), 1165–1188 (2001). https://doi.org/10.1214/aos/1013699998],
 [20. Finner, H., Dickhaus, T., Roters, M.: Dependency and false discovery rate: asymptotics. Ann. Statist. *35*(4), 1432–1455 (2007). https://doi.org/10.1214/009053607000000046],
 [21. Chambolle, A., Pock, T.: A first-order primal-dual algorithm for convex problems with applications to imaging. J. Math. Imaging Vision *40*(1), 120–145 (2011). https://doi.org/10.1007/s10851-010-0251-1],
 [22. Chambolle, A.: An algorithm for total variation minimization and applications. J. Math. Imaging Vision *20*(1-2), 89–97 (2004)],
 [23. Frick, K., Marnitz, P., Munk, A.: Statistical multiresolution Dantzig estimation in imaging: fundamental concepts and algorithmic framework. Electron. J. Stat. *6*, 231–268 (2012). https://doi.org/10.1214/12-EJS671],
 [24. Aspelmeier, T., Egner, A., Munk, A.: Modern statistical challenges in high-resolution fluorescence microscopy. Annu. Rev. Stat. Appl. *2*, 163–202 (2015)],
 [25. Frick, K., Marnitz, P., Munk, A.: Statistical multiresolution estimation for variational imaging: with an application in Poisson-biophotonics. J. Math. Imaging Vision *46*(3), 370–387 (2013). https://doi.org/10.1007/s10851-012-0368-5],
 [26. Li, H.: Variational estimators in statistical multiscale analysis. Ph.D. thesis, Georg-August-Universität Göttingen (2016)],
 [27. Nemirovski, A.: Nonparametric estimation of smooth regression functions. Izv. Akad. Nauk. SSR Teckhn. Kibernet. (in Russian) *3*, 50–60 (1985). J. Comput. System Sci., 23:1–11, 1986 (in English)],
 [28. Grasmair, M., Li, H., Munk, A.: Variational multiscale nonparametric regression: smooth functions. Ann. Inst. Henri Poincaré Probab. Stat. *54*(2), 1058–1097 (2018). https://doi.org/10.1214/17-AIHP832],
 [29. del Álamo, M., Li, H., Munk, A.: Frame-constrained total variation regularization for white noise regression (2018). arXiv preprint arXiv:1807.02038],
 [30. Frick, K., Marnitz, P., Munk, A.: Shape-constrained regularization by statistical multiresolution for inverse problems: asymptotic analysis. Inverse Probl. *28*(6), 065006, 31 (2012). https://doi.org/10.1088/0266-5611/28/6/065006],
)
]
