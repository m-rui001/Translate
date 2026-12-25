// 第 15 章  Random Forest for Genomic Prediction
// 自动生成，请勿手改；修改 translated/ch15_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 15 章　随机森林

== 15.1　随机森林的动机

基因组数据的复杂性和高维性要求使用灵活且强大的统计机器学习工具进行有效统计分析。随机森林(RF)已被证明是适用于这类场景的有效工具,并已产生许多成功应用(Chen and Ishwaran 2012)。RF 是一种监督机器学习算法,非常灵活、易用,且无需太多努力就能对连续、二分类、分类和计数结局产生非常有竞争力的预测。此外,RF 允许度量每个预测变量(自变量)对预测的相对重要性。因此,RF 是最流行且最强大的机器学习算法之一,已成功应用于银行、医学、电子商务、股票市场和金融等领域。

由于没有适用于所有情况的通用模型,许多统计机器学习模型已被用于基因组预测。RF 是用于基因组预测的模型之一,有许多成功应用(Sarkar et al. 2015; Stephan et al. 2015; Waldmann 2016; Naderi et al. 2016; Li et al. 2018)。例如,García-Magariños 等(2009)发现,当样本量大且缺失数据百分比较低时,RF 对二分类性状的表现优于其他方法。Naderi 等(2016)发现,对于二分类性状,RF 仅在结合最高遗传力、最大密集标记面板(50K SNP 芯片)和最多 QTL 数的场景中优于 GBLUP 方法。González-Recio and Forni(2011)发现,在根据遗传标记检测抗性和易感动物时,RF 表现优于贝叶斯回归。他们还报告 RF 产生最一致的结果,具有非常好的预测能力,并在正确分类方面优于其他方法。

RF 模型日益流行的一些原因包括:(a) 它们需要非常简单的输入准备,可以处理二分类、分类、计数和连续因变量,无需对自变量进行缩放等预处理;(b) 它们执行隐式变量选择并提供预测变量(特征)重要性排序;(c) 就训练所需计算资源而言成本低廉,因为通常需要调优的超参数很少(树的数量、采样特征数量、叶节点样本数),而且每次不是直接同时处理所有自变量,而是只使用一部分自变量;(d) 一些算法可能优于随机森林,但优势从不会很大,而其他算法构建和调优所需时间往往比 RF 长得多;(e) 与真正难以构建的深度神经网络相反,构建糟糕的随机森林很难,因为它依赖很少的超参数且其中一些不太敏感,这意味着获得不错的随机森林模型不需要大量调整和摆弄;(f) 它们具有非常简单的学习算法;(g) 它们易于实施,因为有许多免费开源实现;(h) RF 可以并行化,因为每棵决策树独立生长。

因此,本章提供构建 RF 模型的基础知识,以及基因组预测背景下连续、二分类、分类和计数响应变量的许多说明性示例。所有示例都在基因组选择背景下提供,旨在促进没有强统计和计算机科学背景用户的学习过程。

== 15.2　决策树

决策树是用于从社会科学到天体物理等多个领域的预测模型。给定一组数据,制造与基于规则的预测系统非常相似的逻辑构造图,用于表示和分类连续出现的一系列条件以解决问题。决策树中的节点涉及测试特定自变量(属性)。通常将属性值与常数比较。

如图 15.1 所示,决策树对回归或分类使用分治方法。它们自顶向下工作,每个阶段寻求分裂最能分离分类问题中类别的属性,然后递归处理分裂产生的子问题。该策略构建的决策树可转换为决策规则。叶节点给出适用于到达该叶的所有实例的分类,或一组分类,或所有可能分类上的概率分布(图 15.1b)。在决策树中,每个内部节点表示对自变量的“测试”,每个分支表示测试结果,每个叶节点表示分类问题中的类别标签。要对新个体分类,根据连续节点中测试的自变量值将其沿树向下传递,到达叶时根据分配给该叶的类别对新个体分类。

#figx("figures/ch15_15_Fig1.png", "15.1", [分类问题决策树的示意], width: 16.30cm)

接下来,以下合成数据集说明如何使用 party 库的 `ctree()` 函数。

```
> Data_GY
 GY X1 X2 X3 X4
1 9.98 7.56 8.45 10.0 8.99
2 9.48 7.39 8.23 9.92 9.04
3 10.0 8.32 8.84 9.25 10.0
4 7.11 6.96 7.13 9.24 8.49
5 9.07 7.07 9.07 9.41 8.63
6 10.0 9.02 9.65 10.0 9.93
7 8.79 7.91 8.27 8.89 8.48
8 8.61 7.24 8.22 8.38 9.86
9 10.0 8.34 8.55 9.50 8.95
10 10.0 8.30 9.72 9.66 10.0
11 7.84 6.60 8.49 9.00 8.67
12 6.41 7.11 7.34 8.83 8.29
```

在库中构建决策树的基本 R 代码下面给出:

```
Control_GY=ctree_control(teststat = c("quad", "max"),
  testtype = c("Univariate"),
  mincriterion = 0.05, minsplit =2, minbucket = 1,
  stump = FALSE, nresample = 101, maxsurrogate =2,
  mtry =2, savesplitstats = TRUE, maxdepth = 30, remove_weights = FALSE)
Grades_tree=ctree(GY~X1+X2+X3+X4, controls= Control_GY, data=Data_GY)
```

使用 `ctree()` 函数构建的决策树输出下面给出:

```
> Grades_tree
```

具有五个终端节点的条件推断树

响应:GY

输入:X1、X2、X3、X4

观测数:12

```
1) X2 <= 7.34; criterion = 0.991, statistic = 6.812
 2)* weights = 2
1) X2 > 7.34
 3) X1 <= 7.24; criterion = 0.982, statistic = 5.561
 4)* weights = 3
 3) X1 > 7.24
 5) X3 <= 9.25; criterion = 0.85, statistic = 2.07
 6)* weights = 2
 5) X3 > 9.25
 7) X4 <= 9.04; criterion = 0.55, statistic = 0.57
 8)* weights = 3
 7) X4 > 9.04
 9)* weights = 2
```

该决策树对应的图下面给出(图 15.2):

#figx("figures/ch15_15_Fig2.png", "15.2", [具有五个终端节点的回归问题决策树], width: 16.30cm)

party 包的 `ctree()` 函数允许拟合条件决策树。回归树或分类树的选择取决于响应变量是连续类型还是因子类型,自动完成。需要注意仅允许这两种响应变量类型;如果传递字符类型,则返回错误。

基于单棵树的模型预测能力远低于其他模型。这是由于这些模型倾向于过拟合和高方差。改善决策树泛化性的一种方法是使用正则化或组合多棵树,其中一种方法称为随机森林。决策树对不平衡训练数据(一个类别支配其他类别)也敏感。处理连续预测变量时,决策树在节点分裂时将其分类,从而丢失部分信息。如前所述,树分支的创建通过递归二元分裂算法完成。该算法根据某种度量(RSS、Gini、熵等)识别并评估每个预测变量的可能划分。连续预测变量更可能仅凭偶然包含某个最优截断点,这也是它们在创建树时往往受青睐的原因。因此,决策树无法外推到训练数据中观察到的预测变量范围之外。

== 15.3　随机森林

随机森林(RF)是一种基于决策树的监督统计机器学习技术。其主要优点是相对于决策树,在相似训练性能下获得更好的泛化性能。这种泛化改进通过补偿不同决策树预测中的误差实现。为确保树彼此不同,我们使用随机训练数据样本训练每棵树。该策略称为装袋(bagging)。

如前所述,RF 是决策树与自助采样(装袋)组合的集合(集成)。使用自助采样时,实际发生的是不同树看到数据的不同部分。没有树看到全部训练数据。这导致森林中每棵树对同一问题使用相当不同的数据样本训练。这样通过组合它们的结果,一些误差被其他误差补偿,我们得到泛化更好的预测。RF 在生长树时向模型添加额外随机性。它在分裂节点时不是在全部自变量中搜索最重要的自变量,而是在随机自变量子集中搜索最佳自变量。这产生广泛的异质性,通常改善模型性能。良好的二元分裂将数据从父树节点划分为两个子节点,使子节点的同质性相对父节点得到改善。

在图 15.3 中,我们可以看到生长了一组 ntree \> 1 棵树,其中每棵树使用原始数据的自助样本独立生长。树的终端节点包含预测值,这些预测值经树聚合以获得森林预测。例如在分类中,每棵树为类别投票,多数票决定预测类别标签;而在回归问题中,预测值是终端节点中观测的平均值。RF 不是使用全部 p 个自变量(特征)分裂树节点,而是如上所述在每棵树的每个节点选择随机子集 1 ≤ mtry ≤ p 个自变量用于分裂节点,其中通常 mtry 远小于 p。这种两步随机化的目的是使树去相关并减少方差。RF 树生长得很深(有许多分支),这减少偏差。一般而言,RF 树在约束每个终端节点必须包含不少于 nodesize ≥ 1 个案例的条件下尽可能深地生长。nodesize 是终端节点的最小大小。

// CeTZ 重绘:图 15.3 随机森林模型的工作原理（中文标注，对照原图 ch15_15_Fig3.png）
#import "@preview/cetz:0.5.3": canvas, draw

#figc({
  canvas(length: 0.9cm, {
    import draw: *
    // 训练数据
    line((-7.2, 2.9), (-5.8, 2.9), (-5.8, -2.9), (-7.2, -2.9), close: true,
      fill: rgb("#e05a4f"), stroke: rgb("#b53c32"), thickness: 0.8pt)
    content((-6.5, 0.7), text(size: 9pt, weight: "bold", fill: white)[训练])
    content((-6.5, -0.1), text(size: 9pt, weight: "bold", fill: white)[数据])
    let yss = (2.35, 0.78, -0.78, -2.35)
    let votes = ([1], [1], [0], [1])
    for k in range(4) {
      let y = yss.at(k)
      // 训练数据到自助样本
      line((-5.78, y), (-5.02, y), stroke: rgb("#c0392b"), thickness: 0.8pt, mark: (end: "stealth"))
      line((-5.05, y + 0.38), (-3.95, y + 0.38), (-3.95, y - 0.38), (-5.05, y - 0.38), close: true,
        fill: rgb("#f7d7d3"), stroke: rgb("#c0392b"), thickness: 0.8pt)
      content((-4.5, y), text(size: 7.2pt)[自助样本])
      // 自助样本到树
      line((-3.93, y), (-2.55, y), stroke: rgb("#7a6a58"), thickness: 0.7pt, mark: (end: "stealth"))
      // 简化决策树：根节点 + 两个叶子
      circle((-2.1, y), radius: 0.20, fill: rgb("#eef3fa"), stroke: rgb("#4d7fae"), thickness: 0.7pt)
      circle((-1.55, y + 0.34), radius: 0.16, fill: white, stroke: rgb("#7a6a58"), thickness: 0.6pt)
      circle((-1.55, y - 0.34), radius: 0.16, fill: white, stroke: rgb("#7a6a58"), thickness: 0.6pt)
      line((-1.92, y + 0.12), (-1.69, y + 0.27), stroke: rgb("#7a6a58"), thickness: 0.6pt)
      line((-1.92, y - 0.12), (-1.69, y - 0.27), stroke: rgb("#7a6a58"), thickness: 0.6pt)
      // 树到投票
      line((-1.36, y), (0.78, y), stroke: rgb("#555555"), thickness: 0.7pt, mark: (end: "stealth"))
      line((0.85, y + 0.20), (1.47, y + 0.20), (1.47, y - 0.20), (0.85, y - 0.20), close: true,
        fill: rgb("#5b8fc7"), stroke: rgb("#286090"), thickness: 0.7pt)
      content((1.16, y), text(size: 8pt, weight: "bold", fill: white)[#votes.at(k)])
    }
    // 汇总括号与输出
    let bx = 2.05
    line((bx, 2.55), (bx, -2.55), stroke: rgb("#333333"), thickness: 1.0pt)
    line((bx, 2.55), (bx + 0.35, 2.55), stroke: rgb("#333333"), thickness: 1.0pt)
    line((bx, -2.55), (bx + 0.35, -2.55), stroke: rgb("#333333"), thickness: 1.0pt)
    line((bx + 0.2, 0), (bx + 0.75, 0), stroke: rgb("#333333"), thickness: 1.0pt, mark: (end: "stealth"))
    line((bx + 0.85, 0.28), (bx + 1.48, 0.28), (bx + 1.48, -0.28), (bx + 0.85, -0.28), close: true,
      fill: rgb("#5b8fc7"), stroke: rgb("#286090"), thickness: 0.8pt)
    content((bx + 1.17, 0), text(size: 9pt, weight: "bold", fill: white)[1])
    content((bx + 1.25, 0.72), text(size: 7.8pt)[多数投票 / 平均])
    // 新数据
    line((-2.35, -4.15), (-0.95, -4.15), (-0.95, -4.75), (-2.35, -4.75), close: true,
      fill: rgb("#e05a4f"), stroke: rgb("#b53c32"), thickness: 0.8pt)
    content((-1.65, -4.45), text(size: 8pt, weight: "bold", fill: white)[新数据])
    line((-1.65, -4.13), (-1.65, -3.0), stroke: rgb("#b53c32"), thickness: 0.9pt, mark: (end: "stealth"))
  })
}, "15.3", [随机森林模型如何工作并组合多棵树的示意])

图 15.4 更详细地展示了两种随机化如何发生。我们可以看到自助样本与原始训练数据具有相同观测数,但区别在于并非所有观测都存在,因为一些行重复。一般而言,原始观测的 2/3(63.2%)保留在自助样本中。此外,图 15.4 中还显示并非所有自变量都出现在每个自助样本中,且每个自助样本中仅存在三个随机选择的样本(观测)。需要指出,自助采样阶段与特征子采样是独立的。

#figx("figures/ch15_15_Fig4.png", "15.4", [随机森林模型下自助样本和预测变量样本如何选择的示意], width: 13.42cm)

== 15.4　针对连续、二分类和分类响应变量的 RF 算法

RF 是自助聚合的交互,它构建大量树的集合然后平均结果。每棵树使用适合每种响应变量类型(连续、二分类、分类和计数)的分裂准则(损失函数)构建。对于训练数据(Breiman 2001),RF 取 B 个自助样本,并随机选择自变量子集作为分裂树节点的候选预测变量。每棵决策树将在自助(重采样)数据中最小化平均损失函数,并使用以下算法构建:

#listblock(
  [•], [对于 $b = 1, dots, B$ 个自助样本 ${y_b, X_b}$],
)

步骤 1。从训练数据集中抽取大小为 $N_"train"$ 的自助样本。

步骤 2。使用自助数据,按特定分裂准则(适合每种响应变量),通过递归重复以下步骤对树的每个终端节点生长随机森林树 $T_b$, 直到达到最小节点大小(终端节点的最小大小)。

#listblock(
  [(a)], [(a) 从 p 个自变量(IV)中随机抽取 mtry 个;mtry 是用户指定的参数,应小于或等于 p(IV 总数)。],
  [(b)], [(b) 在 mtry 个 IV 中选择最佳自变量。],
  [(c)], [(c) 将节点分裂为两个子节点。达到停止准则时结束分裂,例如当节点观测数小于预定数量时。不进行剪枝。],
)

步骤 3。获得树集合 ${T_b}_1^B$。

当响应变量为连续时,输入为 $x_i$ 的测试集个体($hat(y)_i$)的预测值计算为 $hat(y)_i = 1/B sum_(b = 1)^B T_b(bold(x)_i)$;当响应变量为二分类或分类时,预测值计算为 $hat(y)_(i c) = "majority vote" {hat(C)_b(bold(x)_i)}_1^B$,其中 $hat(C)_b(bold(x)_i)$ 是第 $b$ 个 RF 树的类别预测。关于 RF 理论的细节,读者可参考 Breiman(2001)和 Waldmann(2016)。如上所述,分裂函数的选择非常重要,因为需要对每种响应变量类型使用不同分裂规则。

此外,适当选择这些超参数可以显著改善模型预测性能,但最优值的选择取决于具体案例。下面给出这些调优参数对预测性能的重要性和影响,假设输入和响应变量对应同一时间点或个体。

#listblock(
  [(a)], [(a) 森林中的树数量(ntree)。用于构建集成的决策树数量对预测性能有明确影响。树的数量越多,误差越小。但该趋势是渐近的:如果树的数量足够大,增加树数量不会显著提高预测准确率。此外,使用更多树需要更长计算时间。因此,树数量根据计算时间与预测性能之间的折中方案设定。每棵树使用约三分之二(63.2%)的观测构建树。其余观测称为袋外(OOB)。可以使用所有该观测为 OOB 的树预测第 i 个观测的响应。],
  [(b)], [(b) RF 中每次分裂随机考虑的自变量数量(mtry)。选择 mtry 参数值时必须考虑输入变量之间的相关性。输入变量高度相关时,最好使用较小值。一般而言,回归森林(连续输出)mtry = p/3,分类(二分类或分类输出)森林 $"mtry" = sqrt(p)$(p 为输入变量总数)。另一方面,如果有许多不相关输入变量,需要较大 mtry 值以获得更好预测。在任何问题中,都可能存在相对不重要(不相关)的自变量。与其余输入高度不相关的输入变量可能因其在分析中的独特作用而非常重要,或者如果与响应无关则在预测中完全不重要。],
  [(c)], [(c) 节点大小。决策树通过递归划分训练集工作。决策树的每个节点 $t$ 与训练集中的一组 $n_t$ 个观测相关:],
)

节点大小我们理解为最小节点大小;在图 15.5 中最小节点大小为 12。该参数本质上设定决策树的深度。每棵特定决策树的深度可以手动微调,或让算法自动选择。当决策树生长过深时,有过拟合风险。因此,该参数也需要调优。树的终端节点包含预测值,它们经树聚合(连续变量取平均,分类变量取多数票)以获得森林预测。这意味着在分类中每棵树为类别投票,多数票决定预测类别标签;而在连续响应变量中报告平均值作为预测性能。

#figx("figures/ch15_15_Fig5.svg", "15.5", [决策树中最小节点大小的示意], width: 15.95cm)

=== 15.4.1　分裂规则

分裂规则定义为如何决定是否分裂节点的规则,是 RF 模型的核心组成部分,对 RF 模型每棵树的性能至关重要。对于连续响应变量,有许多准则决定在哪里分裂,最常见分裂准则是最小二乘准则。假设根节点提议的分裂形式为 X ≤ c 和 X \> c,其中 X 为连续变量,c 为分裂阈值。最佳分裂是最小化加权平方误差和(SSE)的分裂:

#eqn(none)[$ "SSE" = "SS" "E"_L 𝛺_L + "SS" "E"_R 𝛺_R \, $]

其中 $"SS" "E"_L = sum_(i = 1)^L (y_i - overline(y_L))^2$ 表示左节点的平方误差和,L 表示包含左分区元素数量,$overline(y_L)$ 是左分区元素响应变量的均值,$Omega_L = n_L / n$ 是左节点观测比例。$"SS" "E"_R = sum_(i = 1)^R (y_i - overline(y_R))^2$ 表示右节点的平方误差和,R 是包含右分区元素数量,$overline(y_R)$ 是右分区元素响应变量的均值。$Omega_R = n_R / n$ 是右节点观测比例,$n = n_L + n_R$。当 $Omega_L = Omega_R = 1$ 时,SSE 简化为未加权版本。

对于二分类和分类响应变量,有一些分裂准则选项。下面给出应最小化的加权 Gini 指数准则:

#eqn(none)[$ "GI" = [sum_(i = 1)^C p_(L i) (1 - p_(L i))] 𝛺_L + [sum_(i = 1)^C p_(R i) (1 - p_(R i))] 𝛺_R \, $]

其中 C 是响应变量中的类别数,$p_(L i) = n_(L i) / n_L$ 是类别 i 在左节点出现的概率,$Omega_L = n_L / n$ 是左节点观测比例,$p_(R i) = n_(R i) / n_R$ 是类别 i 在右节点出现的概率,$Omega_R = n_R / n$ 是右节点观测比例,$n = n_L + n_R$。使 $Omega_L = Omega_R = 1$ 的 GI 简化为未加权 Gini 指数。

二分类和分类响应变量的另一种分裂准则是加权二元(或分类)交叉熵,定义为

#eqn(none)[$ "CE" = - [sum_(i = 1)^C p_(L i) log (p_("Li"))] 𝛺_L - [sum_(i = 1)^C p_(R i) log (p_("Ri"))] 𝛺_R $]

同样,通过使 $Omega_L = Omega_R = 1$,加权二元(或分类)交叉熵简化为未加权版本。大多数示例中,我们将使用用于生存、回归和分类的快速统一随机森林 randomForestSRC R 包。该包对 Breiman 随机森林(Breiman 2001)进行并行计算,适用于多种数据设置,包括回归、分类、右删失生存和竞争风险(Ishwaran and Kogalur 2008)。其他重要应用涵盖多变量分类/回归、分位数回归(见 quantreg)、无监督森林以及类别不平衡数据的新解决方案。然而,本章只使用 randomForestSRC 库说明二分类、分类和连续响应变量的单变量和多变量结局 RF 实施。RF 应用中可以调用不同分裂规则,还可以为每个预测变量计算变量重要性度量(VIM)。变量重要性有许多度量;回归树的一种常见方法是计算测试数据集中预测准确率的下降。对于每棵树,将数据的测试集部分通过树并记录预测误差(PE)。然后对每个预测变量随机置换并计算新的 PE。将两者之差对所有树取平均,并用差值的标准差归一化。预测准确率下降最大的变量最重要。这些 VIM 可显示在排名靠前变量的变量重要性图中。

为在 randomForestSRC 包中实施 RF 模型,我们使用 `rfsrc()` 函数,下面展示其用法的主要元素:

```
rfsrc(formula, data, ntree = 1000, mtry = NULL, nodesize= NULL, splitrule = NULL, importance =TRUE),
```

其中 `formula` 是待拟合模型的符号描述。如果缺失,则实施无监督分裂;`data` 是包含 y 结局和 x 变量的数据框;`ntree` 表示树的数量;`mtry` 表示随机选作节点分裂候选的变量数。回归的默认值为 mtry = p/3,其中 p 等于自变量数。对于所有其他族(包括无监督设置),默认值为 $"mtry" = sqrt(p)$。值总是向上取整。`nodesize` 表示森林终端节点中唯一案例(数据点)的平均数量。默认值分别为分类(1)、回归(5)、竞争风险(15)、生存(15)、混合结局(3)和无监督(3)。探索不同 `nodesize` 值是良好实践。`splitrule` 表示分裂规则,回归分析(连续响应变量)可使用均方误差(mse),也称为最小二乘准则。mse 分裂规则实施加权均方误差分裂准则(Breiman et al. 1984, Chapter 8.4);而对于分类分析(二分类和分类响应变量),该包中有三种分裂规则可用:(a) Gini:默认 `splitrule` 实施 Gini 指数分裂(Breiman et al. 1984, Chapter 4.3);(b) auc:二分类和多分类设置下的 AUC(ROC 曲线下面积)分裂,AUC 分裂适用于不平衡数据;(c) entropy:熵分裂(Breiman et al. 1984, Chapter 2.5, 4.3)。`importance = TRUE` 为每个预测变量计算 VIM。默认操作为 `importance = "none"`。

下面提供一些为连续、二分类和分类响应变量实施 RF 模型的示例。

=== 例 15.1

本示例也使用 `Data_Toy_EYT.RData` 数据集,它由 40 个品系、四个环境(Bed5IR、EHT、Flat5IR 和 LHT)以及四个响应变量 DTHD、DTMT、GY 和 Height 组成。`G_Toy_EYT` 是维度 40 × 40 的基因组关系矩阵。前两个变量是有三个类别的有序变量,第三个是连续变量(GY = 籽粒产量),最后一个是二分类变量(Height)。

首先,使用连续响应变量(GY),我们说明如何为连续结局实施 RF。我们构建设计矩阵,它们共同构成 RF 模型的输入。本例的设计矩阵构建为

```
### Design matrix of genotypes ###
ZG <- model.matrix(~0 + GID, data=Pheno)
### Compute the Cholesky factorization of the genomic relationship matrix
ZL <- chol(Geno)
###Incorporating the information of the GRM to the design matrix of genotypes
ZGL <- ZG %*% ZL
####Design matrix of environments
ZE <- model.matrix(~0 + Env, data=Pheno)
### Design matrix of the interaction between genotype and environment (GE)
ZGE <- model.matrix(~0 + ZGL:Env, data=Pheno)
```

连接环境和基因型设计矩阵

```
X <- cbind(ZGL, ZE)
```

首先,使用 `Data_Toy_EYT.RData` 中手头的全部数据,我们展示如何用连续结局训练 RF 模型以及如何提取和绘制变量重要性。需要指出,作为输入我们并未直接使用标记信息,而是使用基因组关系矩阵的平方根。

```
# Data frame with the response variable and all predictors (environments + genotypes)
Data <- data.frame(y=Pheno$GY, X)
# Fit the model with importance=TRUE for computing the variable importance
model <- rfsrc(y ~ ., data=Data, importance=TRUE)
```

获取变量重要性

```
> head(model$importance)
 EnvBed5IR EnvEHT EnvFlat5IR EnvLHT
 0.1471930788 0.3345026471 0.2117008212 1.7597458640
 GID6569128 GID6688880
-0.0001849502 -0.0003675786
```

用各自函数绘制十个最重要变量

```
Plot <- plot_importances(model$importance, how_many=10)
Plot
```

如上所述,使用 `rfsrc()` 时,连续响应变量的 RF 模型默认使用 mse 分裂规则拟合;然后使用 `model$importance` 提取矩阵 X 的每个自变量的变量重要性值;但只打印其中十个。当响应变量为分类变量时,VIM 值是概率;因此 VIM 输出是概率分布,即每个分类响应一个概率,每行(个体)之和为 1。因此,提取 VIM 应针对每个类别进行;例如 `model$importance[, 2]` 和 `model$importance[, C]` 分别提取响应变量类别 2 和 C 的 VIM。然后使用附录 1 中可用的 `plot_importance()`,只针对十个最重要的自变量生成图。对于上面给出的连续响应变量(GY)示例,该图见图 15.6。生成图 15.6 的完整代码见附录 2。

#figx("figures/ch15_15_Fig6.png", "15.6", [数据集 #raw("Data_Toy_EYT.RData") 中十个最重要预测变量的变量重要性度量(VIM)], width: 11.30cm)

图 15.6 显示最重要的预测变量是环境的虚拟变量,而每个品系效应很小。然而,需要指出,该图中遗传效应和环境效应放在一起,但图 15.6 中所见并不罕见,因为在植物育种试验中环境主效应总是大于遗传效应。

提取和构建 VIM 的方式对连续、二分类和分类结局类似;如上所述,因此无需为其他响应变量类型给出示例。

接下来,我们将说明如何用 RF 对新数据做预测,但现在不仅在预测变量中使用环境和基因型信息,还考虑基因型—环境互作。因此,我们再次首先堆叠环境、品系和基因型—环境互作的信息。

连接环境、基因型和互作 GE 项的设计矩阵

```
X <- cbind(ZGL, ZE, ZGE)
```

需要指出,由于响应变量是连续的(GY),使用 mse(也称为最小二乘准则)作为分裂规则。由于 RF 模型在这些示例中有需要调优的超参数,以下值网格用于以下三个超参数:

```
 ntrees=c(100, 200, 300)
 mtry=c(80, 100, 120)
 nodesize=c(3, 6, 9)
```

这意味着网格包含 3 × 3 × 3 = 27 种需要评估的组合,使用部分训练集,然后选择最佳组合并用整个训练(外训练)集重新拟合 RF 模型。用该最终拟合模型对测试集进行预测。需要指出,网格越大,改善测试集预测性能的可能性越大。本例中为评估预测性能,使用十个随机划分,每个划分中 80% 信息用于外训练,20% 用于测试;但每个随机划分中的外训练集(原始数据集的 80%)也被划分,其中 80% 数据用于内训练,其余 20% 用于调优集。外训练和内训练概念的回顾见第 4 章。上述网格集的 27 种超参数组合用内训练集评估。用于调优过程的基本代码下面给出:

```
tuning_model <- rfsrc(y ~ ., data=DataInnerTraining, ntree=flags$ntree,
  mtry=flags$mtry, nodesize=flags$nodesize, splitrule ="mse" )
predictions <- predict(tuning_model, newdata=DataInnerTesting)$predicted
```

该代码用于调优过程,因此对网格的 27 种组合中的每一种都使用具有连续响应变量(splitrule = “mse”)的 RF,并用 `predict()` 函数计算 27 种组合中每一种的预测值;该函数需要拟合模型(`tuning_model`)作为输入,本例中应获得预测的新数据为 `DataInnerTesting`(调优集)。最后,仅从该函数提取预测值以计算网格中每种组合的预测性能。然后选择最佳超参数组合,并用该最佳组合重新拟合 RF,但使用全部外训练集(内训练 + 调优集)。完成该训练过程的 R 代码相同,但使用整个外训练集:

```
model <- rfsrc(y ~ ., data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize, splitrule ="mse")
predicted <- predict(model, newdata=DataTesting)$predicted
```

最后,用该拟合模型计算十个测试集各自的预测性能。报告十个划分的平均\[MAAPE、平均 Pearson 相关(PC)、决定系数(R2)和预测均方误差(MSE)\]作为预测性能。计算这些指标以及绘制变量重要性度量的代码见附录 1。重现表 15.1 结果的完整代码见附录 3。如前所述,如果忽略 `splitrule`,默认实施 mse 分裂规则。

#tabx("15.1", [连续性状(GY)在 MAAPE、平均 Pearson 相关(PC)、决定系数(R2)和均方误差(MSE)方面的预测性能。使用十个随机划分,80% 数据用于训练,20% 用于测试], {
table(columns: (0.95fr, 0.84fr, 1.05fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[R2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[R2]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.0421],
  table.cell(align: center + horizon)[0.0042],
  table.cell(align: center + horizon)[0.4805],
  table.cell(align: center + horizon)[0.0747],
  table.cell(align: center + horizon)[0.2811],
  table.cell(align: center + horizon)[0.0754],
  table.cell(align: center + horizon)[0.1087],
  table.cell(align: center + horizon)[0.0178],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.067],
  table.cell(align: center + horizon)[0.0019],
  table.cell(align: center + horizon)[0.3004],
  table.cell(align: center + horizon)[0.1244],
  table.cell(align: center + horizon)[0.2294],
  table.cell(align: center + horizon)[0.0889],
  table.cell(align: center + horizon)[0.3086],
  table.cell(align: center + horizon)[0.0165],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.0933],
  table.cell(align: center + horizon)[0.0094],
  table.cell(align: center + horizon)[0.4728],
  table.cell(align: center + horizon)[0.0951],
  table.cell(align: center + horizon)[0.305],
  table.cell(align: center + horizon)[0.0956],
  table.cell(align: center + horizon)[0.4782],
  table.cell(align: center + horizon)[0.0717],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.1124],
  table.cell(align: center + horizon)[0.0129],
  table.cell(align: center + horizon)[0.0193],
  table.cell(align: center + horizon)[0.1395],
  table.cell(align: center + horizon)[0.1755],
  table.cell(align: center + horizon)[0.0783],
  table.cell(align: center + horizon)[0.1708],
  table.cell(align: center + horizon)[0.0295],
)
}, size: 7.1pt, long: false)

表 15.1 表明,在 MAAPE 下最佳预测在环境 Bed5IR 和 EHT 中观察到,而在 PC 和 R2 下最佳预测在环境 Bed5IR 和 Flat5IR 中观察到。然而,在 MSE 下最佳预测在环境 Bed5IR 和 LHT 中。这些结果表明选择部分受用于评估预测性能的指标影响;因此建议使用多于一个指标。

接下来,我们展示如何使用 RF 预测二分类响应变量(Height);本例使用的自变量(X)与之前连续响应变量示例中使用的完全相同,包含环境、基因型和基因型×环境互作信息。然而,由于现在想为二分类结局训练 RF,首先需要将响应变量转换为因子:

```
 Pheno$y <- as.factor(Pheno$y)
```

`Pheno$y` 是二分类的株高性状。调优过程使用的网格也完全相同,由三个 ntrees 值、三个 mtry 值和三个 nodesize 值产生 27 种组合。然而,现在不是使用随机划分评估预测性能,而是使用五折交叉验证,每次其中四折用于训练(外训练),一折用于测试。我们使用另一种交叉验证策略只是为了说明在某些情况下一种策略应优于其他策略。然而,k 折交叉验证保证正交折。为选择超参数,我们也使用五折交叉验证,四折用于训练(内训练),一折用于调优,但现在每个外训练集中都执行该五折交叉验证。实施 RF 调优的关键代码下面给出:

```
tuning_model <- rfsrc(y ~ ., data=DataInnerTraining, ntree=flags$ntree,
  mtry=flags$mtry, nodesize=flags$nodesize, splitrule="gini")
predictions <- predict(tuning_model, newdata=DataInnerTesting)$predicted
```

现在不使用 MSE 作为 `splitrule`,而是使用适合二分类和分类响应变量的 Gini。然而,如果未指定 `splitrule`,但响应变量用作因子,则默认使用 Gini 分裂规则;当响应变量为连续时,默认使用 MSE 分裂规则。同样,一旦在每个外训练集中选出最佳超参数组合,就用整个外训练集(内训练 + 调优集)重新拟合 RF,并用该最终重新拟合模型对每个测试集进行预测。下面给出使用 `rfsrc()` 以整个训练集进行最终拟合的 R 代码,它与调优过程完全相同。

```
 model <- rfsrc(y ~ ., data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize, splitrule="gini")
predicted <- predict(model, newdata=DataTesting)$predicted
```

为二分类响应变量实施 RF 的完整 R 代码见附录 4。最后,使用每个测试集的所有预测值计算五个测试集各自的正确分类案例比例(PCCC)和 Kappa 系数(Kappa),并报告五折平均值作为每个环境的预测性能。

表 15.2 表明最佳预测性能在环境 Bed5IR(PCCC = 0.7331,Kappa = 0.3746)和 EHT(PCCC = 0.680079,Kappa = 0.2964)中观察到。

#tabx("15.2", [二分类性状(Height)在正确分类案例比例(PCCC)和 Kappa 系数方面的预测性能。使用五折交叉验证], {
table(columns: (0.95fr, 0.84fr, 0.95fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.7331],
  table.cell(align: center + horizon)[0.0616],
  table.cell(align: center + horizon)[0.3746],
  table.cell(align: center + horizon)[0.183],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.68],
  table.cell(align: center + horizon)[0.107],
  table.cell(align: center + horizon)[0.2964],
  table.cell(align: center + horizon)[0.2436],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.591],
  table.cell(align: center + horizon)[0.0679],
  table.cell(align: center + horizon)[0.0552],
  table.cell(align: center + horizon)[0.1519],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.611],
  table.cell(align: center + horizon)[0.1056],
  table.cell(align: center + horizon)[0.2397],
  table.cell(align: center + horizon)[0.1919],
)
}, size: 8.3pt, long: false)

接下来,我们提供对相同数据集实施 RF 的结果,但现在使用分类响应变量 DTHD。实施也采用五折交叉验证(外层和内层),所有输入和调优过程使用的网格与前面二分类示例相同,区别在于现在响应变量是分类变量。附录 4 中给出的 R 代码也可用于分类响应变量,只需将二分类响应变量(Height)替换为分类响应变量(DTHD)。以 PCCC 和 Kappa 系数表示的预测性能结果见表 15.3;最佳预测性能在环境 Bed5IR(PCCC = 0.7623,Kappa = 0.5693)和 EHT(PCCC = 0.8057,Kappa = 0.678)中观察到。

#tabx("15.3", [分类性状(DTHD)在正确分类案例比例(PCCC)和 Kappa 系数方面的预测性能。使用五折交叉验证], {
table(columns: (0.95fr, 0.84fr, 0.95fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.7623],
  table.cell(align: center + horizon)[0.0562],
  table.cell(align: center + horizon)[0.5693],
  table.cell(align: center + horizon)[0.0707],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.8057],
  table.cell(align: center + horizon)[0.069],
  table.cell(align: center + horizon)[0.678],
  table.cell(align: center + horizon)[0.0938],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.7371],
  table.cell(align: center + horizon)[0.0948],
  table.cell(align: center + horizon)[0.5921],
  table.cell(align: center + horizon)[0.1426],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.7783],
  table.cell(align: center + horizon)[0.1095],
  table.cell(align: center + horizon)[0.5856],
  table.cell(align: center + horizon)[0.1933],
)
}, size: 8.3pt, long: false)

== 15.5　针对计数响应变量的 RF 算法

前面介绍的流行 RF 模型最初是为连续、二分类和分类数据开发的。也有用于计数数据的 RF 模型(Chaudhuri et al. 1995; Loh 2002),可使用 party 包在 R 中实施(Therneau and Atkinson 2019)。然而,这些计数数据 RF 模型不适用于零过多的计数。为此,Lee and Jin(2006)提出了一种通过用零膨胀 Poisson 分布构建分裂准则来处理零过多计数的 RF 方法;但所提方法联合建模零过多部分和 Poisson 部分,这与使用两个模型的基本 hurdle 和零膨胀回归模型不同,从而允许两部分具有不同协变量效应。零过多由与计数值断开的过程产生,零过多可以独立建模。因此,零过多计数的经典回归模型使用逻辑模型预测零过多,并使用截断 Poisson 模型处理大于零的计数。

因此,下面描述 Mathlouthi 等(2019)提出并由 Montesinos-López 等(2021)应用于基因组预测的两种零过多计数数据算法。第一种称为零改变 Poisson 随机森林($"ZAP"_"RF"$),另一种称为零改变 Poisson 自定义随机森林($"ZAPC"_"RF"$),两种算法（零改变 Poisson（ZAP）回归模型）都假设 $Y = 0$ 的概率为 $theta$（$0 <= theta < 1$）,且在 $Y > 0$ 条件下 $Y$ 服从参数 $mu$（$mu > 0$）的零截断 Poisson 分布(Mathlouthi et al. 2019)。即它们基于 ZAP 随机变量:

#eqn(none)[$ P (Y = y) = {theta #h(2em) y = 0\
 frac((1 - theta) exp (- mu) mu^y, (1 - exp (- mu)) y !) quad y > 0 $]

ZAP 的均值和方差为

#eqn(none)[$ E \( Y \) = frac((1 - theta) exp (- mu), (1 - exp (- mu))) "and" med "Var" \( Y \) = (1 - theta) / (1 - exp (- mu)) (mu + mu^2) - ((1 - theta) / (1 - exp (- mu)) mu)^2 $]

一般而言,零改变模型是两部分模型,第一部分是逻辑模型,第二部分是截断计数模型。然而,在 $"ZAP"_"RF"$ 和 $"ZAPC"_"RF"$ 下,不是像 ZAP 回归模型那样假设线性预测变量,而是假设协变量与响应之间通过 $mu$ 和 $theta$ 的联系由非参数联系函数给出(Mathlouthi et al. 2019),如:

#eqn("15.1")[$ log (mu) = f_mu (bold(x)) med "and" med log (frac(theta, 1 - theta)) = f_theta (bold(x)) \, $]

其中 $f_mu$ 和 $f_theta$ 是一般未知联系函数。可使用一般非参数灵活过程估计（15.1）中的 $f_mu$ 和 $f_theta$。然而,这里我们分两步使用随机森林而不是参数模型:

步骤 1。零模型。对响应 I(Y = 0) 拟合二元 RF,即当 Y = 0 时二元变量取值 1,当 Y \> 0 时取值 0。该模型产生 $hat(theta)$ 的估计。

步骤 2。截断模型。仅使用正观测(Y \> 0)拟合 RF。假设有 N⁺ 个这样的观测,记为 $Y_1^(+), ..., Y_(N^(+))^(+)$。该模型产生 $hat(mu)$ 的估计。然而,为利用 Poisson 假设,截断部分 RF 中使用的分裂准则来自零截断 Poisson 似然,其等于:

#eqn("15.2")[$ L L^(+) = - N^(+) log (1 - exp (- mu)) + log (mu) sum_i^(N^(+)) Y_i^(+) - N^(+) mu - sum_i^(N^(+)) log (Y_i^(+) !) \, $]

其中 LL⁺ 是零截断 Poisson 分布样本的对数似然函数。μ 的估计通过求解 $frac(partial L L^(+), partial mu) = 0$ 获得,它简化为

#eqn(none)[$ frac(sum_i^(N^(+)) Y_i^(+) med, N^(+)) = frac(mu, 1 - exp (- mu)) $]

对于给定候选分裂,分别在两个子节点中计算(15.2)中给出的对数似然函数,最佳分裂是最大化以下值的分裂:

#eqn(none)[$ hat(L L^(+)) med ("left" med "node") + hat(L L^(+)) med ("right" med "node") \, $]

其中 $hat(L L^(+))$（左节点）和 $hat(L L^(+))$（右节点）分别是每个节点的对数似然。

一旦获得 $mu$ 和 $theta$ 的估计,在 $"ZAP"_"RF"$ 下 $Y$ 的预测值通过下式获得:

#eqn("15.3")[$ hat(Y) = frac((1 - hat(theta)) exp (- hat(mu)), (1 - exp (- hat(mu)))) $]

需要指出,在上面给出的预测公式(15.3)中,$hat(Y)$ 等于 ZAP 模型的均值;而在 $"ZAPC"_"RF"$ 下,预测值通过下式获得:

#eqn("15.4")[$ hat(Y) = {0 \, #h(2em) hat(theta) > 0.5\
 hat(mu) \, #h(2em) hat(theta) lt.eq 0.5 $]

$"ZAPC"_"RF"$ 如同传统逻辑回归,预测值是概率,若概率大于(或小于)某个概率阈值(大多数时候该阈值为 0.5),则将这些概率转换为二分类结局。然而,在 $"ZAPC"_"RF"$ 下,不是将概率转换为 0 和 1,而是如果 $hat(theta) > 0.5$(15.4),则转换为零;如果 $hat(theta) lt.eq 0.5$(15.4),则转换为估计的期望计数值($hat(mu)$)。$"ZAPC"_"RF"$ 与逻辑回归共有的一个限制是概率阈值不唯一,因为可以使用 0 到 1 之间的许多其他值。然而,大多数时候使用阈值 0.5,因为它假设没有先验信息,因此两个类别发生的概率相同(Montesinos-López et al. 2021)。

$"ZAP"_"RF"$ 和 $"ZAPC"_"RF"$ 的实施可使用以下函数完成:

```
tuning_model<-zap.rfsrc(X_training, y_training, ntree_theta=ntree_1,
  mtry_theta=mtry_1, nodesize_theta=nodesize_1,ntree_lambda=ntree_2,
  mtry_lambda=mtry_2, nodesize_lambda=nodesize_2)
predictions <- predict(tuning_model, X_testing, type="original")$predicted
```

需要指出,对于 `zap.rfsrc()` 函数,我们需要提供带预测变量 $X_"training"$ 和计数响应变量 $y_"training"$的训练集。此外,如同 `rfsrc()` 函数,我们需要提供 ntree、mtry 和 nodesize;但需要为 $"ZAP"_"RF"$ 模型和 $"ZAPC"_"RF"$ 的两部分(零模型和截断模型)指定这些参数。以 `_theta` 结尾的参数用于零模型,以 `_lambda` 结尾的参数用于截断模型。需要指出,上面 `zap.rfsrc()` 中的指定对 $"ZAP"_"RF"$ 和 $"ZAPC"_"RF"$ 都有效,因为两个模型之间唯一差异是预测执行方式。因此,只需在 `predict()` 函数中将实施 $"ZAP"_"RF"$ 的 `type = "original"` 参数改为 `type = "custom"`,即可实施 $"ZAPC"_"RF"$ 模型。

接下来,我们展示如何使用与前面示例相同的数据集实施 $"ZAP"_"RF"$ 模型。首先需要指出,实施本例所用的所有输入信息与前面示例相同(相同设计矩阵、相同调优网格等),只是现在为说明过程,假设响应变量为计数。但由于我们使用与前面示例相同的数据集(`Data_Toy_EYT.RData`),我们假设性状 DTHD 为计数。下面给出调优过程的基本 R 代码:

```
tuning_model=zap.rfsrc(X_inner_training, y_inner_training, ntree_theta=flags$ntree,
  mtry_theta=flags$mtry, nodesize_theta=flags$nodesize, ntree_lambda=flags$ntree,
  mtry_lambda=flags$mtry,  nodesize_lambda=flags$nodesize)
 predictions <- predict(tuning_model, X_inner_testing, type="original")$predicted
```

用最佳超参数组合重新拟合模型的 R 代码与上面相同,唯一区别是不使用内层信息,而是使用整个训练集(#raw("inner_training") + tuning 集)。实施 $"ZAP"_"RF"$ 的完整代码见附录 5。

表 15.4 表明,由于分类性状(DTHD)被假设为计数(仅用于说明),预测性能以连续性状所用指标(MAAPE、PC、R2、MSE)报告。表 15.4 显示,就 MAAPE、PC 和 R2 而言,最佳预测在环境 Bed5IR 和 EHT 中观察到;就 MSE 而言,最佳预测在环境 EHT 和 LHT 中观察到。

#tabx("15.4", [分类性状(DTHD)假设为计数响应变量时 $"ZAP"_"RF"$ 模型下采用五折交叉验证的预测性能], {
table(columns: (0.95fr, 0.84fr, 1.05fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[R2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[R2]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.3328],
  table.cell(align: center + horizon)[0.0527],
  table.cell(align: center + horizon)[0.3503],
  table.cell(align: center + horizon)[0.1150],
  table.cell(align: center + horizon)[0.1756],
  table.cell(align: center + horizon)[0.0716],
  table.cell(align: center + horizon)[0.7286],
  table.cell(align: center + horizon)[0.1614],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.2895],
  table.cell(align: center + horizon)[0.0403],
  table.cell(align: center + horizon)[0.2779],
  table.cell(align: center + horizon)[0.2712],
  table.cell(align: center + horizon)[0.3715],
  table.cell(align: center + horizon)[0.0984],
  table.cell(align: center + horizon)[0.7111],
  table.cell(align: center + horizon)[0.1585],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.3196],
  table.cell(align: center + horizon)[0.0342],
  table.cell(align: center + horizon)[0.5332],
  table.cell(align: center + horizon)[0.0970],
  table.cell(align: center + horizon)[0.3196],
  table.cell(align: center + horizon)[0.1059],
  table.cell(align: center + horizon)[0.9044],
  table.cell(align: center + horizon)[0.1663],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.3332],
  table.cell(align: center + horizon)[0.0586],
  table.cell(align: center + horizon)[0.3700],
  table.cell(align: center + horizon)[0.1782],
  table.cell(align: center + horizon)[0.2639],
  table.cell(align: center + horizon)[0.1003],
  table.cell(align: center + horizon)[0.7222],
  table.cell(align: center + horizon)[0.1681],
)
}, size: 7.1pt, long: false)

接下来,我们获得 $"ZAPC"_"RF"$ 下的预测,它只在 `predict()` 函数内指定 `type = "custom"` 与 $"ZAP"_"RF"$ 模型不同,如下所示。

```
predictions <- predict(tuning_model, X_inner_testing, type="custom")$predicte
```

因此,附录 5 中给出的代码也可用于实施 $"ZAPC"_"RF"$,只需将 `type = "original"` 改为 `type = "custom"`。$"ZAPC"_"RF"$ 的预测性能见表 15.5。在 MAAPE 下,最佳预测在 Bed5IR 和 LHT 环境中观察到;在 PC、R2 和 MSE 下,最佳预测分别在环境 EHT 和 LHT 中观察到。

#tabx("15.5", [分类性状(DTHD)假设为计数响应变量时 $"ZAPC"_"RF"$ 模型下采用五折交叉验证的预测性能], {
table(columns: (0.95fr, 0.84fr, 1.05fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[R2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[R2]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: center + horizon)[0.4518],
  table.cell(align: center + horizon)[0.0486],
  table.cell(align: center + horizon)[0.2464],
  table.cell(align: center + horizon)[0.1546],
  table.cell(align: center + horizon)[0.1563],
  table.cell(align: center + horizon)[0.078],
  table.cell(align: center + horizon)[1.138],
  table.cell(align: center + horizon)[0.1837],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: center + horizon)[0.3599],
  table.cell(align: center + horizon)[0.023],
  table.cell(align: center + horizon)[0.356],
  table.cell(align: center + horizon)[0.165],
  table.cell(align: center + horizon)[0.2356],
  table.cell(align: center + horizon)[0.048],
  table.cell(align: center + horizon)[1.0579],
  table.cell(align: center + horizon)[0.2311],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: center + horizon)[0.361],
  table.cell(align: center + horizon)[0.0276],
  table.cell(align: center + horizon)[0.3302],
  table.cell(align: center + horizon)[0.1637],
  table.cell(align: center + horizon)[0.2162],
  table.cell(align: center + horizon)[0.083],
  table.cell(align: center + horizon)[1.1595],
  table.cell(align: center + horizon)[0.3545],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: center + horizon)[0.3729],
  table.cell(align: center + horizon)[0.0443],
  table.cell(align: center + horizon)[0.3428],
  table.cell(align: center + horizon)[0.1802],
  table.cell(align: center + horizon)[0.2473],
  table.cell(align: center + horizon)[0.0353],
  table.cell(align: center + horizon)[0.9504],
  table.cell(align: center + horizon)[0.2104],
)
}, size: 7.1pt, long: false)

== 15.6　针对多变量响应变量的 RF 算法

多变量 RF 模型是单变量 RF 模型的推广,而典型单变量 RF 模型涉及每个实例只有一个(连续、二分类、分类或计数响应)响应值的数据集。多变量(多性状)RF 问题中的实例有两个或更多响应值,即输出值是向量而不是标量。解决多变量 RF 问题有两种一般方法:将问题转换为多个单变量问题,或调整 RF 算法使其直接同时处理多变量响应变量。将多变量问题转换为多个单变量响应问题的朴素方法既适用于回归(连续响应变量),也适用于分类(二分类和分类),并且适用同样的注意事项。

训练任何统计机器学习模型来预测连续、二分类、分类和计数响应变量都是耗时任务,尤其是当训练数据集非常大时。当需要使用相同预测变量但不同响应变量训练多个模型时,时间消耗可能迅速失控。因此,对于非常大的问题,将多变量方法转换为单变量分析可能不合适。使用算法改编方法,可以经单次训练迭代直接创建同时预测一组两个或更多连续、二分类、分类或计数响应,甚至混合响应变量(连续、二分类和分类)的模型。更重要的是,当预测任务相关时(即响应值之间存在相关性或协方差),训练协调一致的多变量模型可能比训练多个不相交模型带来预测性能提升的潜在好处(Evgeniou and Pontil 2004)。

RF 已被调整为处理连续、二分类、分类和混合(连续、二分类和分类)结局的多变量响应变量(Segal 1992; Larsen and Speckman 2004; Zhang 1998; De'Ath 2002; Faddoul et al. 2012; Segal and Xiao 2011; Glocker et al. 2012)。对于多变量回归分析,Tang and Ishwaran(2017)建议使用平均标准化方差分裂规则。假设每个观测有 $q$ 个性状的度量,即 $y_i = (y_(i,1), dots, y_(i,q))^"T"$, 目标是最小化多变量平方和（MSS）:

#eqn("15.5")[$ "MSS" = sum_(j = 1)^q (sum_(i = 1)^L (y_(i j) - overline(y)_(L j))^2 + sum_(i = 1)^R (y_(i j) - overline(y)_(R j))^2 thin) \, $]

其中 $overline(y)_(L j)$ 和 $overline(y)_(R j)$ 分别是左、右子节点中第 j 个响应变量的样本均值。注意这种分裂规则(15.5)只有在每个响应变量都在相同尺度上测量时才有效,否则可能有某个响应变量 j 的值非常大,其贡献将支配 MSS。因此,我们通过假设每个响应变量已标准化(均值零、方差一)来校准 MSS。标准化在分裂节点之前应用。为明确标准化,我们用 $y_(i j)^(*)$ 表示标准化响应(Tang and Ishwaran 2017)。通过一些初等变换,可以验证最小化 MSS 等价于最小化

#eqn("15.6")[$ "MSS" = sum_(j = 1)^q (1 / n_L (sum_(i = 1)^L y_(i j)^(*))^2 + 1 / n_R (sum_(i = 1)^R y_(i j)^(*))^2) $]

对于多变量分类,使用平均标准化 Gini 分裂规则。根据 Tang and Ishwaran(2017),X 的最佳分裂 s 通过最大化下式获得:

#eqn("15.7")[$ "MGI" = sum_(j = 1)^r (1 / C_j sum_(k = 1)^(C_j) (1 / n_L (sum_(i = 1)^L z_(i \( k \) j))^2 + 1 / n_R (sum_(i = 1)^R z_(i \( k \) j))^2)) \, $]

其中 $r$ 表示分类性状数量,响应变量 $y_(i j)$ 是来自 ${1, dots, C_j}$（$C_j >= 2$）的类别标签,且 $z_(i(k) j) = 1_({y_(i j) = k})$。注意（15.7）中采用的归一化 $1 / C_j$ 用于标准化该响应变量的 Gini 分裂贡献。注意（15.6）和（15.7）是等价优化问题,回归中关于 $y_(i j)$ 的优化,分类中关于 $z_(i(k) j)$ 的优化。这导致回归和分类设置中相似的理论分裂性质。鉴于这种相似性,可以组合两种分裂规则((15.6)和(15.7))形成复合分裂规则。混合结局分裂规则 MCI 是均方误差(15.6)和 Gini 指数分裂(15.7)的复合标准化分裂规则,即

#eqn("15.8")[$ "MCI" = "MSS" + "MGI" \, $]

其中 p = q + r。X 的最佳分裂是使 MCI(15.8)最大化的 s 值。这种均方误差和 Gini 指数分裂的多变量归一化复合分裂函数可在 `rfsrc()` 函数中用 `splitrule = "mv.mix"` 调用,以实施混合结局(二分类、分类和连续)的多变量 RF。

还有其他用于连续和分类响应变量的分裂函数。对于连续多变量响应,Segal(1992)提出了多变量 Mahalanobis 分裂规则:

#eqn(none)[$ "SSE" = sum_(i = 1)^L (bold(y)_i - overline(bold(y)_L)) hat(bold(Sigma))^(- 1) (theta \, t) (bold(y)_i - overline(bold(y)_L)) + sum_(i = 1)^R (bold(y)_i - overline(bold(y)_R)) hat(bold(Sigma))^(- 1) (theta \, t) (bold(y)_i - overline(bold(y)_R)) \, $]

其中 $hat(bold(Sigma))(theta, t)$ 是从分裂前的父节点 t 获得的协方差矩阵估计,可以通过参数向量 θ 对其建模以强制特定结构,例如可交换或自回归。即使不强制结构——即使用样本协方差矩阵——$hat(bold(Sigma))(theta, t)$ 仍在分裂前的父节点上计算。Mahalanobis 分裂规则允许纳入响应变量之间的相关性;然而它在 `rfsrc()` 函数中不可用。

当响应变量仅包含二分类或分类变量时,分裂准则为

#eqn(none)[$ "CE" = sum_(k = 1)^S #scale(x: 180%, y: 180%)[\(] n_k^L n (hat(pi)_k^L) + n_k^R n (hat(pi)_k^R) $]

假设有 $r$ 个分类响应,并令 $s_j$ 为分类结局 $f_j$ 的不同值数量, $j = 1, dots, r$。整个向量 $(f_1, dots, f_r)$ 可以通过单个变量 $S$ 描述,取 $S = product_(j = 1)^r s_j$ 个可能值或状态,即每个状态对应原始变量的一个唯一组合。这样,原始分类响应向量被转换为具有 S 个可能值的单个多项结局,不失一般性假设其为 1, 2, …, S。该准则相当于将所有个体响应转换为具有 S 个值的单个分类结局,然后使用通常的熵准则。这符合我们尽可能不受假设约束的目标,但显然当 S 太大时该解决方案变得不切实际。此时需要降维。

此外,为实施多变量 RF,我们将使用 `rfsrc()` 函数,但不是在 `~` 前只指定一个响应变量,而是需要在 `Multivar(GY, DTHD, DTMT, Height)` 函数或 `cbind(GY, DTHD, DTMT, Height)` 规范中指定至少两个响应变量,其中 GY、DTHD、DTMT、Height 表示四个响应变量。其余参数指定相同。例如,下面展示执行调优过程的基本代码:

```
 tuning_model <- rfsrc(Multivar(GY, DTHD, DTMT, Height) ~ ., data=DataInnerTraining,
  ntree=flags$ntree, mtry=flags$mtry, nodesize=flags$nodesize)
 predictions <- predict(tuning_model, DataInnerTesting)
```

实施连续性状多变量 RF 的完整 R 代码见附录 6。在多变量框架下,所有连续响应变量默认使用 mv.mse 分裂规则。表 15.6 表明,就 MAAPE 而言最佳预测性能在 GY 性状中观察到;然而就 PC 和 R2 而言,最佳预测在性状 DTMT 中观察到。MSE 下的预测在性状之间不可比较,因为性状处于不同尺度。

#tabx("15.6", [假设所有性状均为连续时多变量 RF 下采用五折交叉验证的预测性能], {
table(columns: (0.95fr, 0.84fr, 0.84fr, 1.05fr, 0.95fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[R2]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[R2]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.0552],
  table.cell(align: center + horizon)[0.0054],
  table.cell(align: center + horizon)[0.3816],
  table.cell(align: center + horizon)[0.1730],
  table.cell(align: center + horizon)[0.2654],
  table.cell(align: center + horizon)[0.1159],
  table.cell(align: center + horizon)[0.1544],
  table.cell(align: center + horizon)[0.0223],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.0696],
  table.cell(align: center + horizon)[0.0045],
  table.cell(align: center + horizon)[0.5570],
  table.cell(align: center + horizon)[0.1411],
  table.cell(align: center + horizon)[0.3900],
  table.cell(align: center + horizon)[0.1600],
  table.cell(align: center + horizon)[0.3257],
  table.cell(align: center + horizon)[0.0548],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.0826],
  table.cell(align: center + horizon)[0.0105],
  table.cell(align: center + horizon)[0.4762],
  table.cell(align: center + horizon)[0.1356],
  table.cell(align: center + horizon)[0.3003],
  table.cell(align: center + horizon)[0.1354],
  table.cell(align: center + horizon)[0.4528],
  table.cell(align: center + horizon)[0.0882],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: center + horizon)[0.1182],
  table.cell(align: center + horizon)[0.0198],
  table.cell(align: center + horizon)[0.2989],
  table.cell(align: center + horizon)[0.2116],
  table.cell(align: center + horizon)[0.2685],
  table.cell(align: center + horizon)[0.1350],
  table.cell(align: center + horizon)[0.1864],
  table.cell(align: center + horizon)[0.0452],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.3491],
  table.cell(align: center + horizon)[0.0451],
  table.cell(align: center + horizon)[0.6757],
  table.cell(align: center + horizon)[0.0448],
  table.cell(align: center + horizon)[0.4646],
  table.cell(align: center + horizon)[0.0619],
  table.cell(align: center + horizon)[0.5074],
  table.cell(align: center + horizon)[0.1008],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.2862],
  table.cell(align: center + horizon)[0.0158],
  table.cell(align: center + horizon)[0.7457],
  table.cell(align: center + horizon)[0.0338],
  table.cell(align: center + horizon)[0.5606],
  table.cell(align: center + horizon)[0.0491],
  table.cell(align: center + horizon)[0.4571],
  table.cell(align: center + horizon)[0.0499],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.3041],
  table.cell(align: center + horizon)[0.0470],
  table.cell(align: center + horizon)[0.6552],
  table.cell(align: center + horizon)[0.1854],
  table.cell(align: center + horizon)[0.5667],
  table.cell(align: center + horizon)[0.1569],
  table.cell(align: center + horizon)[0.4145],
  table.cell(align: center + horizon)[0.1183],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.4290],
  table.cell(align: center + horizon)[0.0538],
  table.cell(align: center + horizon)[0.4422],
  table.cell(align: center + horizon)[0.1769],
  table.cell(align: center + horizon)[0.3207],
  table.cell(align: center + horizon)[0.1573],
  table.cell(align: center + horizon)[0.7926],
  table.cell(align: center + horizon)[0.1456],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.3000],
  table.cell(align: center + horizon)[0.0561],
  table.cell(align: center + horizon)[0.7519],
  table.cell(align: center + horizon)[0.0358],
  table.cell(align: center + horizon)[0.5704],
  table.cell(align: center + horizon)[0.0515],
  table.cell(align: center + horizon)[0.4197],
  table.cell(align: center + horizon)[0.1294],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.2583],
  table.cell(align: center + horizon)[0.0189],
  table.cell(align: center + horizon)[0.7589],
  table.cell(align: center + horizon)[0.0454],
  table.cell(align: center + horizon)[0.5842],
  table.cell(align: center + horizon)[0.0673],
  table.cell(align: center + horizon)[0.3382],
  table.cell(align: center + horizon)[0.0494],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.2469],
  table.cell(align: center + horizon)[0.0352],
  table.cell(align: center + horizon)[0.7238],
  table.cell(align: center + horizon)[0.0966],
  table.cell(align: center + horizon)[0.5611],
  table.cell(align: center + horizon)[0.1217],
  table.cell(align: center + horizon)[0.3005],
  table.cell(align: center + horizon)[0.0889],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.3889],
  table.cell(align: center + horizon)[0.0611],
  table.cell(align: center + horizon)[0.4973],
  table.cell(align: center + horizon)[0.0995],
  table.cell(align: center + horizon)[0.2869],
  table.cell(align: center + horizon)[0.1013],
  table.cell(align: center + horizon)[0.6722],
  table.cell(align: center + horizon)[0.0967],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.9263],
  table.cell(align: center + horizon)[0.1213],
  table.cell(align: center + horizon)[0.6199],
  table.cell(align: center + horizon)[0.0930],
  table.cell(align: center + horizon)[0.4189],
  table.cell(align: center + horizon)[0.0977],
  table.cell(align: center + horizon)[0.1694],
  table.cell(align: center + horizon)[0.0151],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.7842],
  table.cell(align: center + horizon)[0.0771],
  table.cell(align: center + horizon)[0.6243],
  table.cell(align: center + horizon)[0.1354],
  table.cell(align: center + horizon)[0.4630],
  table.cell(align: center + horizon)[0.1297],
  table.cell(align: center + horizon)[0.1804],
  table.cell(align: center + horizon)[0.0369],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[1.1624],
  table.cell(align: center + horizon)[0.0326],
  table.cell(align: center + horizon)[0.4456],
  table.cell(align: center + horizon)[0.1230],
  table.cell(align: center + horizon)[0.2591],
  table.cell(align: center + horizon)[0.1138],
  table.cell(align: center + horizon)[0.1924],
  table.cell(align: center + horizon)[0.0234],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[1.0032],
  table.cell(align: center + horizon)[0.0785],
  table.cell(align: center + horizon)[−0.1675],
  table.cell(align: center + horizon)[0.2371],
  table.cell(align: center + horizon)[0.2529],
  table.cell(align: center + horizon)[0.1632],
  table.cell(align: center + horizon)[0.2795],
  table.cell(align: center + horizon)[0.0231],
)
}, size: 7.1pt, long: false)

接下来提供为分类响应变量实施多变量 RF 的基本 R 代码。

```
 model <- rfsrc(cbind(DTHD, DTMT, Height) ~ .,
  data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize
 predicted <- predict(model, DataTesting)
```

我们可以看到,连续和分类响应变量的多变量 RF 模型指定之间没有差异;然而,为分类结局实施多变量 RF 时,所有响应变量都应转换为因子。这很重要,因为如果忽略此转换,RF 将假设所有响应变量都是连续的,使用 mv.mse 分裂函数实施。当所有响应变量均为分类变量时,默认使用多变量 Gini 分裂规则(`splitrule = "mv.gini"`)。在 `rfsrc()` 中,这是多变量分类结局唯一可用的分裂函数。

接下来给出一个二分类性状(Height)和两个分类性状(DTHD 和 DTMT)的 PCCC 与 Kappa 系数结果(表 15.7)。跨环境最佳预测在性状 DTHD 中观察到(PCCC = 0.7348,Kappa = 0.5799),最差的是 Height 性状(PCCC = 0.6988,Kappa = 0.3959)。对于性状 DTHD,最佳预测在 DHT 环境中观察到;对于性状 DTMT,最佳预测在环境 Bed5IR 中观察到;最后对于性状 Height,最佳预测在环境 EHT 中观察到。

#tabx("15.7", [假设所有性状均为分类时多变量 RF 下采用五折交叉验证的预测性能], {
table(columns: (0.95fr, 0.84fr, 0.84fr, 0.95fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[PCCC]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[PCCC]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[Kappa]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[Kappa]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.6929],
  table.cell(align: center + horizon)[0.1381],
  table.cell(align: center + horizon)[0.5888],
  table.cell(align: center + horizon)[0.156],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.7839],
  table.cell(align: center + horizon)[0.0516],
  table.cell(align: center + horizon)[0.6052],
  table.cell(align: center + horizon)[0.0943],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.7486],
  table.cell(align: center + horizon)[0.0734],
  table.cell(align: center + horizon)[0.5697],
  table.cell(align: center + horizon)[0.1184],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: center + horizon)[0.7138],
  table.cell(align: center + horizon)[0.092],
  table.cell(align: center + horizon)[0.556],
  table.cell(align: center + horizon)[0.1349],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.7429],
  table.cell(align: center + horizon)[0.0863],
  table.cell(align: center + horizon)[0.6133],
  table.cell(align: center + horizon)[0.1203],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.7367],
  table.cell(align: center + horizon)[0.0493],
  table.cell(align: center + horizon)[0.5679],
  table.cell(align: center + horizon)[0.0656],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.662],
  table.cell(align: center + horizon)[0.0409],
  table.cell(align: center + horizon)[0.4342],
  table.cell(align: center + horizon)[0.0494],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: center + horizon)[0.5968],
  table.cell(align: center + horizon)[0.0822],
  table.cell(align: center + horizon)[0.3876],
  table.cell(align: center + horizon)[0.1019],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.6857],
  table.cell(align: center + horizon)[0.1126],
  table.cell(align: center + horizon)[0.3743],
  table.cell(align: center + horizon)[0.2244],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.7911],
  table.cell(align: center + horizon)[0.1039],
  table.cell(align: center + horizon)[0.5515],
  table.cell(align: center + horizon)[0.2386],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.7024],
  table.cell(align: center + horizon)[0.1107],
  table.cell(align: center + horizon)[0.3323],
  table.cell(align: center + horizon)[0.2521],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: center + horizon)[0.6161],
  table.cell(align: center + horizon)[0.0864],
  table.cell(align: center + horizon)[0.3258],
  table.cell(align: center + horizon)[0.1287],
)
}, size: 7.8pt, long: false)

最后,具有混合结局(连续、二分类和分类)的多变量 RF 模型在 `rfsrc()` 函数中的指定与上面所有连续结局或所有分类结局的指定相同,但需要将分类响应变量设为因子,将连续结局设为数值;这样,用于执行训练过程的分裂函数将是 `splitrule = "mv.mix"`,分析应以正确方式进行。在表 15.8 中,我们可以看到对于连续性状 GY,在所有性状中最佳预测在 Bed5IR 环境中观察到。对于二分类和分类性状,在两个指标下,跨环境最佳预测均在性状 Height 中观察到。

#tabx("15.8", [混合性状(Height = 二分类,DTHD 和 DTMT = 分类,GY = 连续)下多变量 RF 采用五折交叉验证的预测性能], {
table(columns: (0.95fr, 0.84fr, 0.74fr, 1.05fr, 0.74fr, 1.05fr, 0.74fr, 0.74fr, 0.74fr, 0.84fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]],
    table.cell(align: left + horizon)[#text(weight: "bold")[PC]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[PC]]],
    table.cell(align: left + horizon)[#text(weight: "bold")[R2]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[R2]]],
    table.cell(align: left + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: left + horizon)[#text(weight: "bold")[SE#sub[MSE]]]
  ),
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[0.049],
  table.cell(align: left + horizon)[0.009],
  table.cell(align: left + horizon)[0.607],
  table.cell(align: left + horizon)[0.145],
  table.cell(align: center + horizon)[0.453],
  table.cell(align: center + horizon)[0.149],
  table.cell(align: center + horizon)[0.139],
  table.cell(align: center + horizon)[0.042],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[0.078],
  table.cell(align: left + horizon)[0.010],
  table.cell(align: left + horizon)[0.033],
  table.cell(align: left + horizon)[0.170],
  table.cell(align: center + horizon)[0.117],
  table.cell(align: center + horizon)[0.072],
  table.cell(align: center + horizon)[0.415],
  table.cell(align: center + horizon)[0.119],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[0.080],
  table.cell(align: left + horizon)[0.010],
  table.cell(align: left + horizon)[0.650],
  table.cell(align: left + horizon)[0.063],
  table.cell(align: center + horizon)[0.439],
  table.cell(align: center + horizon)[0.075],
  table.cell(align: center + horizon)[0.371],
  table.cell(align: center + horizon)[0.082],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[GY],
  table.cell(align: left + horizon)[0.121],
  table.cell(align: left + horizon)[0.021],
  table.cell(align: left + horizon)[0.280],
  table.cell(align: left + horizon)[0.215],
  table.cell(align: center + horizon)[0.263],
  table.cell(align: center + horizon)[0.139],
  table.cell(align: center + horizon)[0.182],
  table.cell(align: center + horizon)[0.040],
  table.cell(align: left + horizon)[Env],
  table.cell(align: left + horizon)[Trait],
  table.cell(align: left + horizon)[PCCC],
  table.cell(align: left + horizon)[SE#sub[PCCC]],
  table.cell(align: left + horizon)[Kappa],
  table.cell(align: left + horizon)[SE#sub[Kappa]],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[0.545],
  table.cell(align: left + horizon)[0.101],
  table.cell(align: left + horizon)[0.260],
  table.cell(align: left + horizon)[0.141],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[0.657],
  table.cell(align: left + horizon)[0.067],
  table.cell(align: left + horizon)[0.079],
  table.cell(align: left + horizon)[0.146],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[0.665],
  table.cell(align: left + horizon)[0.059],
  table.cell(align: left + horizon)[0.476],
  table.cell(align: left + horizon)[0.082],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTHD],
  table.cell(align: left + horizon)[0.425],
  table.cell(align: left + horizon)[0.074],
  table.cell(align: left + horizon)[0.056],
  table.cell(align: left + horizon)[0.056],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[0.673],
  table.cell(align: left + horizon)[0.118],
  table.cell(align: left + horizon)[0.296],
  table.cell(align: left + horizon)[0.267],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[0.690],
  table.cell(align: left + horizon)[0.041],
  table.cell(align: left + horizon)[0.286],
  table.cell(align: left + horizon)[0.113],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[0.655],
  table.cell(align: left + horizon)[0.095],
  table.cell(align: left + horizon)[0.440],
  table.cell(align: left + horizon)[0.152],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[DTMT],
  table.cell(align: left + horizon)[0.294],
  table.cell(align: left + horizon)[0.055],
  table.cell(align: left + horizon)[0.085],
  table.cell(align: left + horizon)[0.153],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Bed5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[0.712],
  table.cell(align: left + horizon)[0.071],
  table.cell(align: left + horizon)[0.417],
  table.cell(align: left + horizon)[0.144],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[EHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[0.677],
  table.cell(align: left + horizon)[0.090],
  table.cell(align: left + horizon)[0.277],
  table.cell(align: left + horizon)[0.118],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[Flat5IR],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[0.798],
  table.cell(align: left + horizon)[0.075],
  table.cell(align: left + horizon)[0.575],
  table.cell(align: left + horizon)[0.112],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[LHT],
  table.cell(align: left + horizon)[Height],
  table.cell(align: left + horizon)[0.493],
  table.cell(align: left + horizon)[0.083],
  table.cell(align: left + horizon)[0.134],
  table.cell(align: left + horizon)[0.068],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
  table.cell(align: left + horizon)[],
)
}, size: 7.1pt, long: false)

== 15.7　最终评述

RF 力量的一部分来自它引入两种随机化。第一,使用从训练数据中随机抽取的自助样本生长树。第二,在树的每个节点,随机选择变量(协变量)子集作为分裂候选变量。这意味着不是在全部 p 个变量(特征)中分裂树节点,而是在每棵树的每个节点选择随机子集 1 ≤ mtry ≤ p 个变量用于分裂节点,其中通常 mtry 远小于 p。这种两步随机化的目的是使树去相关并减少方差。RF 树生长得很深,这减少偏差。跨树平均与生长树时使用的子采样过程相结合,使 RF 能够近似丰富类型的函数,同时保持低泛化误差。大量经验证据表明 RF 高度准确,可与装袋\[Breiman 1996\]、提升\[Schapire et al. 1998\]和支持向量机\[Cortes and Vapnik 1995\]等最先进方法媲美。

作为高度数据自适应的基于树的集成统计机器学习工具,RF 可成功应用于“大 p、小 n”问题,并且能够捕获自变量之间的相关性及互作(Chen and Ishwaran 2012)。RF 在基因组选择中越来越常用,因为与传统方法不同,它能高效同时分析数千个位点并考虑非加性互作。因此,RF 对高维基因组数据分析非常有吸引力。本章提供了 RF 用于基因组预测的动机、基础和部分应用,涉及基因组选择中非常常见的连续、二分类、有序和计数响应变量的基因组数据。

RF 相对于其他机器学习方法的另一个优势是变量重要性度量,它可用于识别相关自变量(输入)或执行变量选择。一般而言,RF 提供非常强大的算法,通常具有很高的预测准确率,并由于在非常多样的问题中产生良好结果而成为预测领域的基准之一。RF 具备决策树(代理分裂除外)和装袋的所有优点,但大大减少不稳定性和树间相关性。而且由于增加了分裂变量选择属性,RF 模型也比装袋(本书未解释)更快,因为它们在每次树分裂时具有更小的特征搜索空间。然而,随着数据集变大,RF 仍会受计算速度慢的影响;但与装袋类似,该算法建立在独立步骤之上,大多数现代实现允许并行化以改善训练时间。

=== 附录 1

计算预测性能和变量重要性图的指标。

```
library(dplyr)
library(caret)
# Mean Square Error of prediction
mse <- function(actual, predicted) {
 return(mean((actual - predicted)^2, na.rm=TRUE))
}
# Proportion of cases correctly classified
pccc <- function(actual, predicted) mean(actual == predicted, na.rm=TRUE)
# Mean arctangent absolute percentage error
maape <- function(actual, predicted) {
 return(mean(atan(abs(actual - predicted) / abs(actual)),
 na.rm=TRUE))
}
# Kappa coefficient
kappa <- function(actual, predicted) {
 confusion_matrix <- confusionMatrix(table(actual, predicted))
 return(confusion_matrix$overall[2])
}
# Generates folds for K-fold cross-validation.
# From a data set with "n_records" returns a list with "k"
# lists containing the elements to be used as training and testing in each fold.
CV.Kfold <- function(n_records, k=5) {
 folds_vector <- findInterval(cut(sample(n_records, n_records),
   breaks=k), 1:n_records)
 folds <- list()
 for (fold_num in 1:k) {
 current_fold <- list()
 current_fold$testing <- which(folds_vector == fold_num)
 current_fold$training <- setdiff(1:n_records, current_fold$testing)
 folds[[fold_num]] <- current_fold
 }
 return(folds)
}
# Generates folds for random cross-validation.
# From a data set with "n_records" it is returned a list with "n_folds"
# lists containing "testing_proportion" elements records for testing and the
# complement for training.
CV.Random <- function(n_records, n_folds=10, testing_proportion=0.2) {
 folds <- list()
 for (fold_num in 1:n_folds) {
 current_fold <- list()
 current_fold$testing <- sample(n_records, n_records * testing_proportion)
 current_fold$training <- setdiff(1:n_records, current_fold$testing)
 folds[[fold_num]] <- current_fold
 }
 return(folds)
}
apply_white_theme <- function(Plot) {
 Plot <- Plot + theme(axis.text=element_text(size=14),
  axis.title=element_text(size=14, face="bold")) +
  theme_bw() +
  theme(text=element_text(size=18))
 return(Plot)
}
plot_importances <- function(importances, how_many=10, color="#248a8a") {
 importances <- importances[!is.na(importances)]
 importances <- importances[importances > 0]
 n_indices <- min(length(importances), how_many)
 indices <- order(importances, decreasing = TRUE)[1:n_indices]
 best_importances <- importances[indices]
 X_names <- names(best_importances)
 if (is.null(X_names)) {
 X_names <- 1:length(best_importances)
 }
 X_names <- factor(X_names, levels=X_names)
 PlotData <- data.frame(value=best_importances, variable=X_names)
 Plot <- ggplot(PlotData, aes(x=variable, y=value)) +
 geom_bar(stat="identity", color=color, fill=color) +
 coord_flip()
 Plot <- apply_white_theme(Plot)
 return(Plot)
}
save_plot <- function(Plot, file="plot.png", width=700, height=450, res=110) {
 png(file=file, width=width, height=height, res=res)
 print(Plot)
 dev.off()
}
```

=== 附录 2

为连续响应变量实施 RF 以及如何提取预测变量重要性的 R 代码。

```
# Remove all variables from our workspace
rm(list=ls(all=TRUE))
library(randomForestSRC)
library(dplyr)
library(ggplot2)
# Import the own function for plotting variable importances
source("utils.R")
# Import the data set
load("Data_Toy_EYT.RData", verbose=TRUE)
Pheno <- Pheno_Toy_EYT
Pheno$Env <- as.factor(Pheno$Env)
Geno <- G_Toy_EYT
# Sorting data
Pheno <- Pheno[order(Pheno$Env, Pheno$GID), ]
geno_sort_lines <- sort(rownames(Geno))
Geno <- Geno[geno_sort_lines, geno_sort_lines]
### Design matrices definition ###
ZG <- model.matrix(~0 + GID, data=Pheno)
# Compute the Choleski factorization
ZL <- chol(Geno)
ZGL <- ZG %*% ZL
ZE <- model.matrix(~0 + Env, data=Pheno)
# Bind all design matrices in a single matrix to be used as predictor
X <- cbind(ZE,ZGL)
dim(X)
# Create a data frame with the information of response variable and all
# predictors
Data <- data.frame(y=Pheno$GY, X)
head(Data[, 1:5])
# Fit the model with importance=TRUE for also computing the variable importance
model <- rfsrc(y ~ ., data=Data, importance=TRUE)
# Get the variable importance
head(model$importance,10)
# Plot the 30 most important variables with own function
Plot <- plot_importances(model$importance, how_many=10)
Plot
save_plot(Plot, "plots/1.continuous.png")
```

=== 附录 3

带十个随机划分的连续响应变量 RF 实施 R 代码。

```
# Remove all variables from our workspace
rm(list=ls(all=TRUE))
library(randomForestSRC)
library(dplyr)
library(caret)
library(purrr)
# Import some useful functions such as CV.Random, CV.Kfold, mse, maape, etc.
source("utils.R")
# Import the data set
load("Data_Toy_EYT.RData", verbose=TRUE)
Pheno <- Pheno_Toy_EYT
Geno <- G_Toy_EYT
########## PREPARE DATA ##########
Pheno$Env <- as.factor(Pheno$Env)
Pheno$Height <- as.factor(Pheno$Height)
# Sorting data
Pheno <- Pheno[order(Pheno$Env, Pheno$GID), ]
geno_sort_lines <- sort(rownames(Geno))
Geno <- Geno[geno_sort_lines, geno_sort_lines]
### Design matrices definition ###
ZG <- model.matrix(~0 + GID, data=Pheno)
### Compute the Choleski factorization
ZL<-chol(Geno)
ZGL<-ZG %*% ZL
ZE<-model.matrix(~0 + Env, data=Pheno)
#Interaction design matrix
ZGE <- model.matrix(~0 + ZGL:Env, data=Pheno)
###Joining the three design matrices
X <- cbind(ZGL, ZE, ZGE)
dim(X)
# Create a data frame with the information of response variable and all
# predictors
Data <- data.frame(y=Pheno$GY, X)
head(Data[, 1:5])
n_records <- nrow(Pheno)
n_outer_folds <- 10
outer_testing_proportion <- 0.2
n_inner_folds <- 1
inner_testing_proportion <- 0.2
# Get the indices of the elements that are going to be used as training and
# testing in each fold
outer_folds <- CV.Random(n_records, n_folds=n_outer_folds,
  testing_proportion=outer_testing_proportion)
# Grid values for the tuning process
tuning_values <- list(ntrees=c(100, 200, 300),
  mtry=c(80, 100, 120),
  nodesize=c(3, 6, 9))
# Get all possible combinations of the defined tuning values -(3 * 3 * 3)
all_combinations <- cross(tuning_values)
n_combinations <- length(all_combinations)
########## RANDOM FOREST TUNING AND EVALUATION ##########
# Define the variable where the final results of each fold will be stored in
Predictions <- data.frame()
# Iterate over each generated fold
for (i in 1:n_outer_folds) {
 cat("Outer Fold:", i, "/", n_outer_folds, "\n")
 outer_fold <- outer_folds[[i]]
 # Divide our data into testing and training sets
 DataTraining <- Data[outer_fold$training, ]
 DataTesting <- Data[outer_fold$testing, ]
 ### Tuning only with training data ###
 n_tuning_records <- nrow(DataTraining)
 # Variable that will hold the best combination of hyperparameters and the MSE
 # that was produced.
 best_params <- list(mse=Inf)
 inner_folds <- CV.Random(n_tuning_records, n_folds=n_inner_folds,
  testing_proportion=inner_testing_proportion)
 for (j in 1:n_combinations) {
 cat("\tCombination:", j, "/", n_combinations, "\n")
 flags <- all_combinations[[j]]
 cat("\t\tInner folds: ")
 for (m in 1:n_inner_folds) {
 cat(m, ", ")
 inner_fold <- inner_folds[[m]]
 DataInnerTraining <- DataTraining[inner_fold$training, ]
 DataInnerTesting <- DataTraining[inner_fold$testing, ]
 # Fit the model using the current combination of hyperparameters
 tuning_model <- rfsrc(y ~ ., data=DataInnerTraining, ntree=flags$ntree,
  mtry=flags$mtry, nodesize=flags$nodesize, splitrule="mse")
 predictions <- predict(tuning_model, newdata=DataInnerTesting)$predicted
 # Compute MSE for the current combination of hyperparameters
 current_mse <- mse(DataInnerTesting$y, predictions)
 # If the current combination gives a lower MSE set it as new best_params
 if (current_mse < best_params$mse) {
 best_params <- flags
 best_params$mse <- current_mse
 }
 }
 cat("\n")
 }
 # Using the best params combination retrain the model but using the complete
 # training set
 model <- rfsrc(y ~ ., data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize, splitrule="mse")
 predicted <- predict(model, newdata=DataTesting)$predicted
 # Save the information of the predictions in the current fold
 CurrentPredictions <- data.frame(Position=outer_fold$testing,
   GID=Pheno$GID[outer_fold$testing],
   Env=Pheno$Env[outer_fold$testing],
   Partition=i,
   Observed=DataTesting$y,
   Predicted=predicted)
 Predictions <- rbind(Predictions, CurrentPredictions)
}
head(Predictions)
tail(Predictions)
# Summarize the results across environment computing four metrics
ByEnvSummary <- Predictions %>%
 # Calculate the metrics disaggregated by Partition and Env
 group_by(Partition, Env) %>%
 summarise(MSE=mse(Observed, Predicted),
  Cor=cor(Predicted, Observed, use="na.or.complete"),
  R2=cor(Predicted, Observed, use="na.or.complete")^2,
  MAAPE=maape(Observed, Predicted)) %>%
 select_all() %>%
 # Calculate the metrics disaggregated Env with standard errors
 # of each partition
 group_by(Env) %>%
 summarise(SE_MAAPE=sd(MAAPE, na.rm=TRUE) / sqrt(n()),
  MAAPE=mean(MAAPE, na.rm=TRUE),
  SE_Cor=sd(Cor, na.rm=TRUE) / sqrt(n()),
  Cor=mean(Cor, na.rm=TRUE),
  SE_R2=sd(R2, na.rm=TRUE) / sqrt(n()),
  R2=mean(R2, na.rm=TRUE),
  SE_MSE=sd(MSE, na.rm=TRUE) / sqrt(n()),
  MSE=mean(MSE, na.rm=TRUE)) %>%
 select_all() %>%
 mutate_if(is.numeric, ~round(., 4)) %>%
 as.data.frame()
ByEnvSummary
write.csv(Predictions, file="results/2.GY_random_all.csv", row.names=FALSE)
write.csv(ByEnvSummary, file="results/2.GY_random_summary.csv", row.names=FALSE)
```

=== 附录 4

带五折交叉验证的二分类响应变量 RF 实施 R 代码。

```
# Remove all variables from our workspace
rm(list=ls(all=TRUE))
library(randomForestSRC)
library(dplyr)
library(caret)
library(purrr)
# Import some useful functions such as CV.Random, CV.Kfold, mse, maape, etc.
source("utils.R")
# Import the data set
load("Data_Toy_EYT.RData", verbose=TRUE)
Pheno <- Pheno_Toy_EYT
Geno <- G_Toy_EYT
########## PREPARE DATA ##########
Pheno$Env <- as.factor(Pheno$Env)
Pheno$Height <- as.factor(Pheno$Height)
# Sorting data
Pheno <- Pheno[order(Pheno$Env, Pheno$GID), ]
geno_sort_lines <- sort(rownames(Geno))
Geno <- Geno[geno_sort_lines, geno_sort_lines]
### Design matrices definition ###
ZG <- model.matrix(~0 + GID, data=Pheno)
# Compute the Choleski factorization
ZL <- chol(Geno)
ZGL <- ZG %*% ZL
ZE <- model.matrix(~0 + Env, data=Pheno)
# Interaction design matrix
ZGE <- model.matrix(~0 + ZGL:Env, data=Pheno)
# Bind all design matrices in a single matrix to be used as predictor
X <- cbind(ZGL, ZE, ZGE)
dim(X)
# Create a data frame with the information of response variable and all
# predictors. As Height is binary response variable that is already condired as factor variable automatically it will be trained a classifier
# random forest.
Data <- data.frame(y=Pheno$Height, X)
head(Data[, 1:5])
n_records <- nrow(Pheno)
n_outer_folds <- 5
n_inner_folds <- 5
# Get the indices of the elements that are going to be used as training and
# testing in each fold
outer_folds <- CV.Kfold(n_records, k=n_outer_folds)
# Define the values which are going to be evaluated in the tuning process
tuning_values <- list(ntrees=c(100, 200, 300),
  mtry=c(80, 100, 120),
  nodesize=c(3, 6, 9))
# Get all possible combinations of the defined tuning values -(3 * 3 * 3)
all_combinations <- cross(tuning_values)
n_combinations <- length(all_combinations)
########## RANDOM FOREST TUNING AND EVALUATION ##########
# Define the variable where the final results of each fold will be stored
Predictions <- data.frame()
# Iterate over each generated fold
for (i in 1:n_outer_folds) {
 cat("Outer Fold:", i, "/", n_outer_folds, "\n")
 outer_fold <- outer_folds[[i]]
 # Divide our data into testing and training sets
 DataTraining <- Data[outer_fold$training, ]
 DataTesting <- Data[outer_fold$testing, ]
 ### Tuning only with training data ###
 n_tuning_records <- nrow(DataTraining)
 # Variable that will hold the best combination of hyperparameters and the PCCC
 # that was produced.
 best_params <- list(pccc=-Inf)
 inner_folds <- CV.Kfold(n_tuning_records, k=n_inner_folds)
 for (j in 1:n_combinations) {
 cat("\tCombination:", j, "/", n_combinations, "\n")
 flags <- all_combinations[[j]]
 cat("\t\tInner folds: ")
 for (m in 1:n_inner_folds) {
 cat(m, ", ")
 inner_fold <- inner_folds[[m]]
 DataInnerTraining <- DataTraining[inner_fold$training, ]
 DataInnerTesting <- DataTraining[inner_fold$testing, ]
 # Fit the model using the current combination of hyperparameters
 tuning_model <- rfsrc(y ~ ., data=DataInnerTraining, ntree=flags$ntree,
  mtry=flags$mtry, nodesize=flags$nodesize)
 predictions <- predict(tuning_model, newdata=DataInnerTesting)$class
 # Compute PCCC for the current combination of hyperparameters
 current_pccc <- pccc(DataInnerTesting$y, predictions)
 # If the current combination gives a greater PCCC, set it as new best_params
 if (current_pccc > best_params$pccc) {
 best_params <- flags
 best_params$pccc <- current_pccc
 }
 }
 cat("\n")
 }
 # Using the best params combination, retrain the model but using the complete
 # training set
 model <- rfsrc(y ~ ., data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize)
 predicted <- predict(model, newdata=DataTesting)$class
 # Save the information of the predictions in the current fold
 CurrentPredictions <- data.frame(Position=outer_fold$testing,
   GID=Pheno$GID[outer_fold$testing],
   Env=Pheno$Env[outer_fold$testing],
   Partition=i,
   Observed=DataTesting$y,
   Predicted=predicted)
 Predictions <- rbind(Predictions, CurrentPredictions)
}
head(Predictions)
tail(Predictions)
# Summarize the results across environment computing two metrics
ByEnvSummary <- Predictions %>%
 # Calculate the metrics disaggregated by Partition and Env
 group_by(Partition, Env) %>%
 summarise(PCCC=pccc(Observed, Predicted),
  Kappa=kappa(Observed, Predicted)) %>%
 select_all() %>%
 # Calculate the metrics disaggregated Env with standard errors
 # of each partition
 group_by(Env) %>%
 summarize(SE_PCCC=sd(PCCC, na.rm=TRUE) / sqrt(n()),
  PCCC=mean(PCCC, na.rm=TRUE),
  SE_Kappa=sd(Kappa, na.rm=TRUE) / sqrt(n()),
  Kappa=mean(Kappa, na.rm=TRUE)) %>%
 select_all() %>%
 mutate_if(is.numeric, ~round(., 4)) %>%
 as.data.frame()
ByEnvSummary
write.csv(Predictions, file="results/3.Height_k_fold_all.csv", row.names=FALSE)
write.csv(ByEnvSummary, file="results/3.Height_k_fold_summary.csv", row.names=FALSE)
```

=== 附录 5

带五折交叉验证的计数响应变量 RF 实施 R 代码。

```
# Remove all variables from our workspace
rm(list=ls(all=TRUE))
# Install the needed version of randomForestSRC library from this Github repo
# that contains the zap.rfsrc function if not installed or if you have another
# version of randomForestSRC
# devtools::install_github("brandon-mosqueda/randomForestSRC")
library(randomForestSRC)
library(dplyr)
library(caret)
library(purrr)
# Import some useful functions such as CV.Random, CV.Kfold, mse, maape, etc.
source("utils.R")
# Import the data set
load("Data_Toy_EYT.RData", verbose=TRUE)
Pheno <- Pheno_Toy_EYT
Pheno$Env <- as.factor(Pheno$Env)
Geno <- G_Toy_EYT
# Sorting data
Pheno <- Pheno[order(Pheno$Env, Pheno$GID), ]
geno_sort_lines <- sort(rownames(Geno))
Geno <- Geno[geno_sort_lines, geno_sort_lines]
### Design matrices definition ###
ZG <- model.matrix(~0 + GID, data=Pheno)
# Compute the Choleski factorization
ZL <- chol(Geno)
ZGL <- ZG %*% ZL
ZE <- model.matrix(~0 + Env, data=Pheno)
# Interaction design matrix
ZGE <- model.matrix(~0 + ZGL:Env, data=Pheno)
# Bind all design matrices in a single matrix to be used as predictor
X <- data.frame(cbind(ZGL, ZE, ZGE))
dim(X)
# Response variable
y <- Pheno$DTHD
n_records <- nrow(Pheno)
n_outer_folds <- 5
n_inner_folds <- 5
# Get the indices of the elements that are going to be used as training and
# testing in each fold
outer_folds <- CV.Kfold(n_records, k=n_outer_folds)
# Define the values that are going to be evaluated in the tuning process
tuning_values <- list(ntrees=c(100, 200, 300),
  mtry=c(80, 100, 120),
  nodesize=c(3, 6, 9))
# Get all possible combinations of the defined tuning values -(3 * 3 * 3)
all_combinations <- cross(tuning_values)
n_combinations <- length(all_combinations)
########## RANDOM FOREST TUNING AND EVALUATION ##########
# Define the variable where the final results of each fold will be stored
Predictions <- data.frame()
# Iterate over each generated fold
for (i in 1:n_outer_folds) {
 cat("Outer Fold:", i, "/", n_outer_folds, "\n")
 outer_fold <- outer_folds[[i]]
 # Divide our data into testing and training sets
 X_training <- X[outer_fold$training, ]
 y_training <- y[outer_fold$training]
 X_testing <- X[outer_fold$testing, ]
 y_testing <- y[outer_fold$testing]
 ### Tuning only with training data ###
 n_tuning_records <- nrow(X_training)
 # Variable that will hold the best combination of hyperparameters and the MSE
 # that was produced.
 best_params <- list(mse=Inf)
 inner_folds <- CV.Kfold(n_tuning_records, k=n_inner_folds)
 for (j in 1:n_combinations) {
 cat("\tCombination:", j, "/", n_combinations, "\n")
 flags <- all_combinations[[j]]
 cat("\t\tInner folds: ")
 for (m in 1:n_inner_folds) {
 cat(m, ", ")
 inner_fold <- inner_folds[[m]]
 X_inner_training <- X_training[inner_fold$training, ]
 y_inner_training <- y_training[inner_fold$training]
 X_inner_testing <- X_training[inner_fold$testing, ]
 y_inner_testing <- y_training[inner_fold$testing]
 # Fit the model using the current combination of hyperparameters
 tuning_model <- zap.rfsrc(X_inner_training, y_inner_training,
  ntree_theta=flags$ntree,
  mtry_theta=flags$mtry,
  nodesize_theta=flags$nodesize,
  ntree_lambda=flags$ntree,
  mtry_lambda=flags$mtry,
  nodesize_lambda=flags$nodesize)
 # You can also use custom as prediction type
 predictions <- predict(tuning_model, X_inner_testing)$predicted
 # Compute MSE for the current combination of hyperparameters
 current_mse <- mse(y_inner_testing, predictions)
 # If the current combination gives a lower MSE, set it as new best_params
 if (current_mse < best_params$mse) {
 best_params <- flags
 best_params$mse <- current_mse
 }
 }
 cat("\n")
 }
 # Using the best params combination, retrain the model but using the complete
 # training set
 model <- zap.rfsrc(X_training, y_training,
 ntree_theta=best_params$ntree,
 mtry_theta=best_params$mtry,
 nodesize_theta=best_params$nodesize,
 ntree_lambda=best_params$ntree,
 mtry_lambda=best_params$mtry,
 nodesize_lambda=best_params$nodesize)
 # You can also use custom as prediction type
 predicted <- predict(model, X_testing, type="original")$predicted
 # Save the information of the predictions in the current fold
 CurrentPredictions <- data.frame(Position=outer_fold$testing,
   GID=Pheno$GID[outer_fold$testing],
   Env=Pheno$Env[outer_fold$testing],
   Partition=i,
   Observed=y_testing,
   Predicted=predicted)
 Predictions <- rbind(Predictions, CurrentPredictions)
}
head(Predictions)
tail(Predictions)
# Summarize the results across environment computing four metrics
ByEnvSummary <- Predictions %>%
 # Calculate the metrics disaggregated by Partition and Env
 group_by(Partition, Env) %>%
 summarise(MSE=mse(Observed, Predicted),
  Cor=cor(Predicted, Observed, use="na.or.complete"),
  R2=cor(Predicted, Observed, use="na.or.complete")^2,
  MAAPE=maape(Observed, Predicted)) %>%
 select_all() %>%
 # Calculate the metrics disaggregated Env with standard errors
 # of each partition
 group_by(Env) %>%
 summarise(SE_MAAPE=sd(MAAPE, na.rm=TRUE) / sqrt(n()),
  MAAPE=mean(MAAPE, na.rm=TRUE),
  SE_Cor=sd(Cor, na.rm=TRUE) / sqrt(n()),
  Cor=mean(Cor, na.rm=TRUE),
  SE_R2=sd(R2, na.rm=TRUE) / sqrt(n()),
  R2=mean(R2, na.rm=TRUE),
  SE_MSE=sd(MSE, na.rm=TRUE) / sqrt(n()),
  MSE=mean(MSE, na.rm=TRUE)) %>%
 select_all() %>%
 mutate_if(is.numeric, ~round(., 4)) %>%
 as.data.frame()
ByEnvSummary
write.csv(Predictions, file="results/7.DTHD_k_fold_all.csv", row.names=FALSE)
write.csv(ByEnvSummary, file="results/7.DTHD_k_fold_summary.csv", row.names=FALSE)
```

=== 附录 6

带五折交叉验证的多变量连续响应变量 RF 实施 R 代码。

```
# Remove all variables from our workspace
rm(list=ls(all=TRUE))
library(randomForestSRC)
library(dplyr)
library(caret)
library(purrr)
# Import some useful functions such as CV.Random, CV.Kfold, mse, maape, etc.
source("utils.R")
# Import the data set
load("Data_Toy_EYT.RData", verbose=TRUE)
Pheno <- Pheno_Toy_EYT
Pheno$Env <- as.factor(Pheno$Env)
# Verify all variables are numeric
str(Pheno)
Geno <- G_Toy_EYT
# Sorting data
Pheno <- Pheno[order(Pheno$Env, Pheno$GID), ]
geno_sorted_lines <- sort(rownames(Geno))
Geno <- Geno[geno_sorted_lines, geno_sorted_lines]
### Design matrices definition ###
ZG <- model.matrix(~0 + GID, data=Pheno)
# Compute the Choleski factorization
ZL <- chol(Geno)
ZGL <- ZG %*% ZL
ZE <- model.matrix(~0 + Env, data=Pheno)
# Interaction design matrix
ZGE <- model.matrix(~0 + ZGL:Env, data=Pheno)
# Bind all design matrices in a single matrix to be used as predictor
X <- cbind(ZGL, ZE, ZGE)
dim(X)
# Create a data frame with the information of the four response variables and all
# predictors
Data <- data.frame(GY=Pheno$GY, DTHD=Pheno$DTHD,
  DTMT=Pheno$DTMT, Height=Pheno$Height, X)
head(Data[, 1:8])
responses <- c("GY", "DTHD", "DTMT", "Height")
n_records <- nrow(Pheno)
n_outer_folds <- 5
n_inner_folds <- 5
# Get the indices of the elements that are going to be used as training and
# testing in each fold
outer_folds <- CV.Kfold(n_records, k=n_outer_folds)
# Define the values which are going to be evaluated in the tuning process
tuning_values <- list(ntrees=c(100, 200, 300),
  mtry=c(80, 100, 120),
  nodesize=c(3, 6, 9))
# Get all possible combinations of the defined tuning values (3 * 3 * 3)
all_combinations <- cross(tuning_values)
n_combinations <- length(all_combinations)
########## RANDOM FOREST TUNING AND EVALUATION ##########
# Define the variable where the final results of each fold will be stored
Predictions <- data.frame()
# Iterate over each generated fold
for (i in 1:n_outer_folds) {
 cat("Outer Fold:", i, "/", n_outer_folds, "\n")
 outer_fold <- outer_folds[[i]]
 # Divide our data into testing and training sets
 DataTraining <- Data[outer_fold$training, ]
 DataTesting <- Data[outer_fold$testing, ]
 ### Tuning only with training data ###
 n_tuning_records <- nrow(DataTraining)
 # Variable that will hold the best combination of hyperparameters and the
 # MAAPE that was produced.
 best_params <- list(maape=Inf)
 inner_folds <- CV.Kfold(n_tuning_records, k=n_inner_folds)
 for (j in 1:n_combinations) {
 cat("\tCombination:", j, "/", n_combinations, "\n")
 flags <- all_combinations[[j]]
 cat("\t\tInner folds: ")
 for (m in 1:n_inner_folds) {
 cat(m, ", ")
 inner_fold <- inner_folds[[m]]
 DataInnerTraining <- DataTraining[inner_fold$training, ]
 DataInnerTesting <- DataTraining[inner_fold$testing, ]
 # Fit the multivariate model using the current combination of
 # hyperparameters
 tuning_model <- rfsrc(Multivar(GY, DTHD, DTMT, Height) ~ .,
  data=DataInnerTraining, ntree=flags$ntree,
  mtry=flags$mtry, nodesize=flags$nodesize, splitrule="mv.mse")
 predictions <- predict(tuning_model, DataInnerTesting)
 # Compute MAAPE for all response variables with the current combination of
 # hyperparameters
 gy_maape <- maape(DataInnerTesting$GY,
 predictions$regrOutput$GY$predicted)
 dthd_maape <- maape(DataInnerTesting$DTHD,
  predictions$regrOutput$DTHD$predicted)
 dtmt_maape <- maape(DataInnerTesting$DTMT,
  predictions$regrOutput$DTMT$predicted)
 height_maape <- maape(DataInnerTesting$Height,
  predictions$regrOutput$Height$predicted)
 current_maape <- mean(c(gy_maape, dthd_maape, dtmt_maape, height_maape))
 # If the current combination gives a lower MAAPE set it as new best_params
 if (current_maape < best_params$maape) {
 best_params <- flags
 best_params$maape <- current_maape
 }
 }
 cat("\n")
 }
 # Using the best hyper-params combination, retrain the model but using the complete
 # training set
 model <- rfsrc(Multivar(GY, DTHD, DTMT, Height) ~ .,
  data=DataTraining, ntree=best_params$ntree,
  mtry=best_params$mtry, nodesize=best_params$nodesize, splitrule="mv.mse")
 predicted <- predict(model, DataTesting)
 CurrentPredictions <- data.frame()
 # Bind the predictions of each response variable in the current fold
 for (response_name in responses) {
 CurrentPredictions <- rbind(
 CurrentPredictions,
 data.frame(
 Position=outer_fold$testing,
 GID=Pheno$GID[outer_fold$testing],
 Env=Pheno$Env[outer_fold$testing],
 Partition=i,
 Trait=response_name,
 Observed=DataTesting[[response_name]],
 Predicted=predicted$regrOutput[[response_name]]$predicted
 )
 )
 }
 Predictions <- rbind(Predictions, CurrentPredictions)
}
head(Predictions)
tail(Predictions)
# Summarize the results across environment computing four metrics per response
ByEnvSummary <- Predictions %>%
 # Calculate the metrics disaggregated by Partition and Env
 group_by(Trait, Partition, Env) %>%
 summarise(MSE=mse(Observed, Predicted),
  Cor=cor(Predicted, Observed, use="na.or.complete"),
  R2=cor(Predicted, Observed, use="na.or.complete")^2,
  MAAPE=maape(Observed, Predicted)) %>%
 select_all() %>%
 # Calculate the metrics disaggregated Env with standard errors
 # of each partition
 group_by(Env, Trait) %>%
 summarise(SE_MAAPE=sd(MAAPE, na.rm=TRUE) / sqrt(n()),
  MAAPE=mean(MAAPE, na.rm=TRUE),
  SE_Cor=sd(Cor, na.rm=TRUE) / sqrt(n()),
  Cor=mean(Cor, na.rm=TRUE),
  SE_R2=sd(R2, na.rm=TRUE) / sqrt(n()),
  R2=mean(R2, na.rm=TRUE),
  SE_MSE=sd(MSE, na.rm=TRUE) / sqrt(n()),
  MSE=mean(MSE, na.rm=TRUE)) %>%
 select_all() %>%
 # Order by Trait
 arrange(Trait) %>%
 mutate_if(is.numeric, ~round(., 4)) %>%
 as.data.frame()
ByEnvSummary
write.csv(Predictions,
 file="multivariate/results/1.all_as_continuous_all.csv",
 row.names=FALSE)
write.csv(ByEnvSummary,
 file="multivariate/results/1.all_as_continuous_summary.csv",
 row.names=FALSE)
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Breiman L (1996) Bagging predictors. Mach Learn 26:123–140],
  [\[2\]], [Breiman L (2001) Random forests. Mach Learn 45:5–32],
  [\[3\]], [Breiman L, Friedman JH, Olshen RA, Stone CJ (1984) Classification and regression trees. Wadsworth, Belmont, California. MR0726392],
  [\[4\]], [Chaudhuri P, Lo WD, Loh WY, Yang C-C (1995) Generalized regression trees. Stat Sin 1995:641–666],
  [\[5\]], [Chen X, Ishwaran H (2012) Random forests for genomic data analysis. Genomics 99:323–329],
  [\[6\]], [Cortes C, Vapnik VN (1995) Support-vector networks. Mach Learn 20:273–297],
  [\[7\]], [De’Ath G (2002) Multivariate regression trees: a new technique for modeling species-environment relationships. Ecology 83(4):1105–1117],
  [\[8\]], [Evgeniou T, Pontil M (2004) Regularized multi–task learning. In: Proceedings of the tenth ACM SIGKDD international conference on Knowledge discovery and data mining, ACM, pp 109–117],
  [\[9\]], [Faddoul JB, Chidlovskii B, Gilleron R, Torre F (2012) Learning multiple tasks with boosted decision trees. In: Machine learning and knowledge discovery in databases. Springer, pp 681–696],
  [\[10\]], [García-Magariños M, Inaki LU, Cao R, Salas A (2009) Evaluating the ability of tree-based methods and logistic regression for the detection of SNP-SNP interaction. Ann Hum Genet 73:360–369],
  [\[11\]], [Glocker B, Pauly O, Konukoglu E, Criminisi A (2012) Joint classification-regression forests for spatially structured multi-object segmentation. In: Computer vision–ECCV 2012. Springer, pp 870–881],
  [\[12\]], [González-Recio O, Forni S (2011) Genome-wide prediction of discrete traits using Bayesian regressions and machine learning. Genet Sel Evol 43:7],
  [\[13\]], [Ishwaran H, Kogalur UB (2008) RandomSurvivalForest 3.2.2. R package. http://cran.r-project.org],
  [\[14\]], [Larsen DR, Speckman PL (2004) Multivariate regression trees for analysis of abundance data. Biometrics 60(2):543–549],
  [\[15\]], [Lee SK, Jin S (2006) Decision tree approaches for zero-inflated count data. J Appl Stat 33:853–865],
  [\[16\]], [Li B, Zhang N, Wang Y-G, George AW, Reverter A, Li Y (2018) Genomic prediction of breeding values using a subset of SNPs identified by three machine learning methods. Front Genet 9:237. https://doi.org/10.3389/fgene.2018.00237],
  [\[17\]], [Loh WY (2002) Regression trees with unbiased variable selection and interaction detection. Stat Sin 2002:361–386],
  [\[18\]], [Mathlouthi W, Larocque D, Fredette M (2019) Random forests for homogeneous and non-homogeneous Poisson processes with excess zeros. Stat Methods Med Res 29(8):2217–2237],
  [\[19\]], [Montesinos-López OA, Montesinos-López A, Mosqueda-Gonzalez BA, Montesinos-López JC, Crossa J, Lozano-Ramirez N, Singh P, Valladares-Anguiano FA (2021) A zero altered Poisson random forest model for genomic-enabled prediction. Genes, Genome and Genetics 11(2):jkaa057],
  [\[20\]], [Naderi S, Yin T, König S (2016) Random forest estimation of genomic breeding values for disease susceptibility over different disease incidences and genomic architectures in simulated cow calibration groups. J Dairy Sci 99:7261–7273. https://doi.org/10.3168/jds.2016-10887],
  [\[21\]], [Sarkar RK, Rao AR, Meher PK, Nepolean T, Mohapatra T (2015) Evaluation of random forest regression for prediction of breeding value from genomewide SNPs. J Genet 94(2):187–192. https://doi.org/10.1007/s12041-015-0501-5],
  [\[22\]], [Schapire R, Freund Y, Bartlett P, Lee W (1998) Boosting the margin: a new explanation for the effectiveness of voting methods. Ann Statist 26:1651–1686. MR1673273],
  [\[23\]], [Segal MR (1992) Tree-structured methods for longitudinal data. J Am Stat Assoc 87(418):407–418],
  [\[24\]], [Segal M, Xiao Y (2011) Multivariate random forests. WIREs Data Min Knowl Discov 1(1):80–87],
  [\[25\]], [Stephan J, Stegle O, Beyer A (2015) A random forest approach to capture genetic effects in the presence of population structure. Nat Commun 6:7432. https://doi.org/10.1038/ncomms8432],
  [\[26\]], [Tang F, Ishwaran H (2017) Random forest missing data algorithms. Stat Anal Data Min 10:363–377],
  [\[27\]], [Therneau T, Atkinson B (2019) rpart: recursive partitioning and regression trees. R Package Version 4:1–15. https://CRAN.R-project.org/package=rpart . Accessed Aug 2019],
  [\[28\]], [Waldmann P (2016) Genome-wide prediction using Bayesian additive regression trees. Genet Sel Evol 48:42. https://doi.org/10.1186/s12711-016-0219-8],
  [\[29\]], [Zhang H (1998) Classification trees for multiple binary responses. J Am Stat Assoc 93(441):180–193],
)

