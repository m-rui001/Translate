// 第 11 章  Artificial Neural Networks and Deep Learning for Genomic Prediction of Continuous Outcomes
// 自动生成，请勿手改；修改 translated/ch11_zh.txt 后重新运行 assemble.py
#import "../template.typ": *

= 第 11 章　用于连续结局基因组预测的人工神经网络与深度学习

== 11.1　在 ANN 和 DL 中需要调优的超参数

ANN 或 DL 的成功应用与用户选择正确超参数的能力有关。超参数选择的目标是使模型既不对训练数据集欠拟合也不对训练数据集过拟合。然而,这项任务具有挑战性,因为 ANN 和 DL 中需要大量超参数。下面我们给出实现 ANN 和 DL 模型时需要调优的超参数列表。

#listblock(
  [1.], [(1.) 网络拓扑],
  [2.], [(2.) 激活函数],
  [3.], [(3.) 损失函数],
  [4.], [(4.) 隐藏层数],
  [5.], [(5.) 每层神经元数],
  [6.], [(6.) 正则化类型],
  [7.], [(7.) 学习率],
  [8.], [(8.) epoch 数和批次数],
  [9.], [(9.) 输入数据的归一化方案],
)

下面给出选择每个超参数的一些一般性提示。

=== 11.1.1　网络拓扑

选择神经网络拓扑是成功实施 ANN 和 DL 模型的关键步骤。一种安全的方法是选择具有大量神经元的前馈网络,因为有大量经验证据表明这种神经网络能执行良好的优化过程并找到合适的权重,同时避免过拟合。尽管有经验证据表明其他拓扑在某些情况下也表现良好,但 DL 的应用仍处于早期阶段(实验阶段),尚无明确结论。选择正确的网络拓扑与其说是科学,不如说是艺术,只有实践才能造就合格的神经网络架构师(Chollet and Allaire 2017)。然而,对于图像数据,最强大的 DNN 是卷积神经网络,见第 13 章。

=== 11.1.2　激活函数

为输出层选择激活函数的主要规则取决于手头的响应变量类型。因此,对于二元数据,最佳选择是 sigmoid 激活函数;对于有序或多类分类问题,是 softmax 激活函数;对于连续数据,建议使用线性激活函数。然而,尽管选择隐藏层激活函数没有明确规则,但有很多证据表明,对隐藏层使用 sigmoid 激活函数不是好选择,因为 sigmoid 函数在正向和反向传播中常常因饱和而丢弃信息。如当今现代深度学习网络所示,ReLU 激活函数最常用于隐藏神经元,但 ReLU 激活函数存在一些问题,即某些神经元在整个训练数据集上可能永远不会激活。因此,建议在隐藏层使用 leaky ReLU 激活函数,它对所有输入值都没有零梯度(Patterson and Gibson 2017)。

=== 11.1.3　损失函数

选择正确的损失函数是成功实施 ANN 和 DL 模型的关键组成部分。下面给出选择正确损失函数的一些一般规则:(a) 当响应变量为连续时,以平方和误差损失为首选,以绝对百分比误差和为备选;(b) 当响应变量为二元时,使用 hinge 损失或 logistic(交叉熵)损失;(c) 然而,如果你对每个个体的成功概率感兴趣,logistic 损失是最佳选择;(d) 对于分类响应,分类交叉熵损失最常用,但当响应变量为计数时,合理选择是 Poisson 损失或负二项损失。

=== 11.1.4　隐藏层数

选择隐藏层数是 DL 模型配置过程中非常重要的问题。根据万能逼近定理(Cybenko 1989),具有一个隐藏层和大量神经元的网络足以将任意函数逼近到所需精度。然而,现实情况是,很多时候所需神经元数量如此之大,以致实施不切实际。此外,有大量证据表明,当数据不是线性可分时(图 11.1b),需要多于一个隐藏层。因此,如果你的数据是线性可分的(图 11.1a)(在你开始编写 ANN 或 DL 模型代码时往往不知道),那么你根本不需要任何隐藏层。当然,你也不需要 ANN 或 DL 模型来解决数据问题,但它仍然能完成工作。一个隐藏层足以解决大多数问题。

#figx("figures/ch11_11_Fig1.png", "11.1", [线性可分和非线性可分模式的示意图。(a) 线性可分模式。(b) 非线性可分模式], width: 16.30cm)

一般而言,具有两个隐藏层的神经网络可以表示任意形状的函数。目前没有强有力的理论理由使用具有多于两个隐藏层的神经网络,但经验证据表明,使用多于两个隐藏层可以更好地捕获非线性模式和复杂互作(Chollet and Allaire 2017)。此外,对于许多实际问题,没有理由使用多于一个隐藏层。需要两个隐藏层的问题并不常见。隐藏层数之间的差异总结在表 11.1 中。

#tabx("11.1", [确定隐藏层数的指南], {
table(columns: (0.63fr, 2.20fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: center + horizon)[#text(weight: "bold")[隐藏层数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[结果]]
  ),
  table.cell(align: center + horizon)[无],
  table.cell(align: left + horizon)[只能表示线性可分函数或决策],
  table.cell(align: center + horizon)[1],
  table.cell(align: left + horizon)[能很好逼近任何包含从一个有限空间到另一个有限空间连续映射的函数],
  table.cell(align: center + horizon)[2],
  table.cell(align: left + horizon)[使用有理激活函数可以任意精度表示决策边界,并可任意精度逼近任何光滑映射],
)
}, size: 8.8pt, long: false)

=== 11.1.5　每层的神经元数

网络中的神经元数量非常重要,因为在隐藏层中使用太少神经元会导致欠拟合,而在隐藏层中使用太多神经元会导致严重过拟合。对于输入层,神经元数量由输入数据的输入特征(预测变量)数量预先确定。同样,在输出层中,神经元数量由要预测的响应变量(输出)数量决定,或者当响应变量为有序或分类时由其类别数决定。例如,如果我们想预测籽粒产量(连续结局),使用 3000 个标记信息作为输入变量,这意味着输入层应有 3000 个神经元,输出层只有 1 个神经元,因为我们只对一连续响应变量感兴趣。然而,如果我们不是预测连续结局,而是对预测具有十个类别的分类输出感兴趣,在这种情况下,输出层所需神经元数量应等于分类响应变量中的类别数。但确定隐藏层中神经元数量具有挑战性,需要用户在训练模型之前决定使用哪个数字。根据我们所做的文献综述,我们发现没有唯一可靠的规则来确定隐藏层中所需神经元数量,因为这个数量取决于:(a) 输入神经元数量;(b) 训练数据量;(c) 训练数据质量;(d) 学习任务的复杂度(Lantz 2015)。

作为一般规则,网络拓扑越复杂(神经元、层数更多等),网络学习更复杂问题的能力越强。也就是说,使用的神经元和层数越多,对训练数据的表示越好,这意味着预测值应非常接近训练集中观测到的真实值;然而,这有过拟合风险,并且可能对新数据泛化很差。我们还需要意识到,增加网络复杂度也意味着其实施需要更多计算资源(Lantz 2015)。然而,如前所述,经验证据表明,即使对于复杂应用,只有一个具有大量神经元的隐藏层就足够,因为增加层数会因神经网络复杂度而增加所需计算资源。因此,一般而言,建议增加神经元数量而不是层数;例如,如果我们有一个在单个隐藏层中有 100 个神经元的神经网络,计算上更好地将同一隐藏层增加到 200 个神经元,而不是添加具有 100 个神经元的第二隐藏层。当然,这个建议并不总是有效,因为在模式识别和图像分类等领域有许多应用,需要能够创建足够复杂的决策边界。添加更多隐藏层以更好地捕获我们要预测现象的复杂性非常重要。

鉴于上述困难,有两种非常通用的方法来确定隐藏层中所需的神经元数量。第一种称为后向方法,建议从非常多的神经元开始并评估其性能,然后减少神经元数量直到测试误差的降低不再有更多收益。第二种称为前向方法,建议从输入神经元的一半(50%)开始,然后增加神经元数量直到样本数据的预测性能不再有显著收益。由于对于如何选择所需隐藏神经元数没有共识,下面给出一些一般规则:(a) 隐藏神经元数应在输入层大小和输出层大小之间;(b) 隐藏神经元数应为输入层大小的 2/3 加上输出层大小;(c) 隐藏神经元数应小于输入层大小的两倍;(d) Hecht-Nielsen(1987)建议对于具有一个隐藏层的网络计算任意函数时使用 $2 P + 1$ 个隐藏神经元(其中 $P$ 是输入数);(e) Lippmann(1987)建议单隐藏层所需最大神经元数应等于 $L times (P + 1)$,其中 $L$ 是输出神经元数;(f) 对于单隐藏层分类器,上界约为 $2 P + 1$ 个隐藏神经元,取两者中较大者。

但实际上,隐藏层的最佳大小通常介于输入层大小和输出层大小之间。在一些问题中,只需遵循以下两条规则设置隐藏层配置,就可能获得不错性能(甚至无需第二步优化):

#listblock(
  [1.], [(1.) 隐藏层数等于一,且],
  [2.], [(2.) 该层中的神经元数是输入层和输出层神经元数的平均值。],
)

这些规则只是你可能考虑采用的起点。最终,神经网络神经元的选择将归结为按照后向或前向方法进行试错。当然,目标是使用尽可能少的神经元,同时在验证数据集中提供良好性能。一般而言,规则 (e) 和 (f) 很多时候是保守的,因为较少的神经元通常就足够了,因为在很多情况下,人工神经网络中仅使用少量隐藏神经元就提供巨大的学习能力。此外,我们需要回忆,根据万能逼近定理,至少具有一个包含大量神经元的隐藏层的人工神经网络就是良好的万能函数逼近器(Lantz 2015)。

=== 11.1.6　正则化类型

正则化的主要目标是避免过拟合,其基本思想是以某种方式惩罚权重,使模型提高其样本外数据的预测性能。最常用的方法是 $L_2$(Ridge 惩罚)、$L_1$(Lasso 惩罚)、$L_2$-$L_1$(弹性网惩罚)和 dropout 方法。$L_1$ 正则化迫使许多权重恰好为零,提供稀疏解;而使用 $L_2$ 正则化时,权重越大,惩罚越强。$L_2$-$L_1$ 介于 $L_2$ 和 $L_1$ 正则化之间;dropout 方法则把输入或隐藏神经元中一定百分比的权重固定为恰好零。然而,很难推荐其中一种,因为它们都在特定背景下做合理的工作,但任何一种都不能对所有类型数据都效果良好。一般而言,$L_2$ 和 dropout 正则化在许多应用中表现良好。

=== 11.1.7　学习率

学习率修改神经网络的权重和阈值(偏置),以使给定输入到网络产生所期望的输出。它还决定反向传播算法收敛到最优解的速度。通常使用 0.001 或更小的值初始化学习率;然而一般而言,选择合适的学习率是一项困难的任务。在解释选择学习率所涉及的问题之前,我们先提一下,反向传播算法停止的原因是:(1) 达到允许的最大 epoch 数;(2) 找到最优解(Baysolow II 2017)。图 11.2 说明如何用最优学习率达到最优解。

#figx("figures/ch11_11_Fig2.png", "11.2", [用于高效误差最小化的最优学习率(Samarasinghe 2007)], width: 16.30cm)

下面解释选择过小或过大学习率的后果。当学习率非常小时,更可能由于满足第一个停止条件而使反向传播算法停在非最优状态。尽管表面上可以通过增加 epoch 数来解决,但该方案不是最优的,因为增加 epoch 数会显著增加所需计算资源。另一方面,当学习率非常大时,可能无法达到最优解,因为每个 epoch 中的损失函数可能过度校正,并给出过小或过大的系数更新值(图 11.3 和 11.4)。因此,建议尝试若干学习率值,并观察算法在各个 epoch 中的表现(Baysolow II 2017)。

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
      content((-4.5, y + 0.14), text(size: 7.3pt)[自助样本])
      content((-4.5, y - 0.22), text(size: 6.8pt, fill: rgb("#7a1f17"))[重抽样])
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

#figx("figures/ch11_11_Fig4.png", "11.4", [学习率过高对学习过程的影响(Samarasinghe 2007)], width: 16.30cm)

=== 11.1.8　epoch 数与批次数

在定义 epoch 之前,我们将样本(个体)定义为一行数据,其中包含输入算法的输入以及用于与真实值比较以计算误差的输出(预测)。epoch 数是定义学习算法在整个训练数据集上工作次数的超参数。一个 epoch 意味着训练数据集中每个样本都有机会更新内部模型参数。一个 epoch 由一个或多个批次组成。例如,假设你有一个包含 600 个样本(数据行)的数据集,并选择批量大小为 15、epoch 数为 500。这意味着数据集将被划分为 40 个批次,每批 15 个样本。模型权重将在每批 15 个样本之后更新。这也意味着一个 epoch 将涉及 40 个批次或 40 次 15 个样本的更新。经过 500 个 epoch,模型将接触或遍历整个数据集 500 次。也就是说,整个训练过程中总共有 $40 times 500 = 20 000$ 个批次。因此,这个例子清楚表明,每个 epoch 中的批次数等于数据集中的样本数除以批量大小。为了更好地理解这两个超参数,你可以将其想象为对 epoch 数的一个 for 循环,每个循环遍历训练数据集的批次。在这个 for 循环内部还有另一个嵌套 for 循环,遍历每个样本批次,其中一个批次具有指定的"批量大小"数量的样本。

epoch 数传统上很大,通常为数百或数千,允许学习算法运行直到模型的误差已充分最小化。你可能会在文献和教程中看到 epoch 数被设为 10、100、500、1000 及更大。这意味着 epoch 数可以设为 1 到很大值之间的整数值。你可以随意运行算法任意长时间,甚至可以使用除固定 epoch 数之外的其他准则停止,例如模型误差随时间的变化(或缺乏变化)。数据中的特征和关系越复杂,模型学习、调整权重和最小化损失函数所需的 epoch 数就越多。至于批量大小,即在更新模型之前处理的样本数,该超参数应大于或等于 1 且小于或等于训练数据集中的样本数。常见的批量大小包括 32、64、128 个样本等。

通常会创建折线图,用 x 轴表示 epoch(时间),y 轴表示模型的误差或技能。这些图在第 10 章提到过,在早停规则下称为学习曲线。这些图有助于诊断模型是否过度学习、学习不足或是否适当地拟合了训练数据集。由于如何配置这些参数没有神奇规则,你必须尝试不同值并看看什么最适合你的问题。

=== 11.1.9　输入数据的归一化方案

通常良好的做法是缩放输入变量,使其具有相同尺度。当输入变量具有不同尺度时,网络权重的尺度也会相应变化。这在使权重正则化时引入问题,因为必须将权重的绝对值或平方值相加用于惩罚。此外,如果不归一化,数值范围较大的输入变量比较小数值范围的输入变量影响更大,这反过来可能影响预测精度。该问题可以通过对每个输入变量应用以下方法解决:

标准化。减去均值并除以标准差。很多时候,良好的做法是只将每个输入除以标准差而不中心化。

最小—最大归一化。从每个观测中减去输入的最小值,然后除以输入的范围(最大值减最小值)。最小—最大归一化技术的缺点是有将数据拉向均值的倾向。该方法和其他缩放方法的细节见本书第 2 章。

== 11.2　流行 DL 框架

鉴于 DL 的采用以惊人速度推进,生态系统的成熟度也表现出非凡的改善。得益于许多大型科技组织和开源倡议,我们现在有大量选择。由于软件行业的发展,今天开发高端软件比几年前容易得多,这归功于可用工具将复杂问题自动化,以简单易用的方式呈现。

鉴于当今可用软件工具的成熟度,我们可以承担自动化背景下发生的若干复杂性的代价。这些工具不过是软件系统的构建模块。从技术上讲,你不需要从零开始;相反,可以依赖已经显著成熟的强大工具来处理若干软件构建服务。鉴于框架提供的抽象水平,我们可以将其分类为:

#listblock(
  [(a)], [((a)) 低级 DL 框架,以及],
  [(b)], [((b)) 高级 DL 框架],
)

一些流行的低级 DL 框架有 Theano、Torch、PyTorch、MxNet、TensorFlow 等。前面提到的框架可以定义为 DL 模型的第一级抽象。你仍然需要编写相当长的代码和脚本来准备好 DL 模型,尽管比只使用 Python 或 C++ 少得多。使用第一级抽象的优势在于它在设计模型时提供的灵活性。然而,为了简化 DL 模型的过程,我们有在第二级抽象上工作的框架,称为高级 DL 框架。我们可以在现有框架之上使用新框架,而不必直接使用前面提到的框架,从而进一步简化 DL 模型开发。为 DL 模型开发提供第二级抽象的最流行高级 DL 框架是 Keras。其他框架如 Gluon、Lasagne 等也可用,但 Keras 是采用最广泛的。

Keras 是用 Python 编写的高级神经网络 API,它可以帮助你用几行代码开发功能完整的 DL 模型。由于用 Python 编写,它拥有更大的用户和支持者社区,并且非常容易上手。Keras 的简单性在于它帮助用户快速开发 DL 模型,并在保持高级 API 的同时提供大量灵活性。这确实使 Keras 成为一个特殊的工作框架。迄今为止,Keras 最广泛的用法是与 TensorFlow 作为后端一起使用(即 Keras 作为高级 DL API,TensorFlow 作为其低级 API 后端)。简而言之,你在 Keras 中编写的代码会转换为 TensorFlow,然后在计算实例上运行。你可以在 https://keras.io/ 阅读更多关于 Keras 及其近期发展的内容。

因此,本书使用 Keras 来实现 ANN 和 DL 模型(Allaire and Chollet 2019)。后面的示例使用该框架。

== 11.3　优化器

优化器是模型训练过程的关键组成部分。到目前为止,我们只熟悉反向传播算法,它向模型提供反馈以达到良好的训练过程。ANN 的损失函数是理解当前权重集在训练样本上表现好坏的主要元素。模型的下一步是减少损失。它如何知道应该对权重执行什么步骤或更新来减少损失?如上一章所观察到的,优化器函数是一种数学算法,使用微积分(导数和偏导数)估计网络在损失函数中需要多大变化才能达到最小值。损失函数的变化(减少或增加)有助于找到连接权重所需变化的方向。所需的数学方程对每个优化器是特定的,超出本书范围(Géron 2019),但一般问题与第 10 章中反向传播算法提供的问题相同。

批量梯度下降(BGD)。BGD 的实现需要在每一步使用完整数据集训练模型。因此,在非常大的训练集上相当慢。对于固定学习率的凸函数,BGD 最终会收敛到最优解,但需要相当长的时间(Géron 2019)。在 BGD 下,当输入具有相同尺度时,代价函数具有碗状;但特征尺度不同时也可能出现细长碗状。图 11.5 显示特征 1 和 2 具有相同尺度的训练集上的梯度下降(左),以及特征 1 的值远小于特征 2 的训练集上的梯度下降(右)。

#figx("figures/ch11_11_Fig5.png", "11.5", [有和无输入(特征)缩放时的梯度下降(Géron 2019)。左侧显示相同尺度的两个特征更快达到目标,而右侧两个特征具有不同尺度,需要更长时间达到目标], width: 16.30cm)

下面列出 Keras 中可用的其他基于梯度下降的优化器。

随机梯度下降(SGD)。SGD 在极端情况下只是在每一步随机选择训练集中的一个实例,并只在该单个实例上计算梯度,即 SGD 在模型训练函数中使用 `batch_size = 1`。显然,这使算法快得多,因为在每次迭代中它要处理的数据更少(图 11.6)。为了减少 SGD 优化中的高波动,更好的方法是减少小批量中受影响的迭代数。小批量梯度下降是梯度下降方法的一种修改,它将训练数据集分成小批量,用于计算模型预测误差并更新模型系数。这种方法更成功,并产生更流畅的训练过程。批量大小通常设为 2 的幂(即 32、64、128 等)(Géron 2019)。

#figx("figures/ch11_11_Fig6.png", "11.6", [随机梯度下降(Géron 2019)], width: 13.68cm)

自适应矩估计(Adam)。这是目前 DL 中最流行且广泛使用的优化器。在大多数情况下,你可以盲目选择 Adam 优化器而忘记其他优化替代方案。这种优化技术为每个参数计算自适应学习率。它定义梯度的动量和方差,并利用组合效应更新权重参数。方差和动量一起有助于平滑学习曲线并有效改善学习过程。

其他重要优化器。DL 模型还有许多其他流行优化器。本书不讨论全部。我们只列出 Keras 中使用和可用的一些最流行的优化替代方案(Adadelta、RMSProp、Adagrad、Adamax、Nadam)。没有完美的优化方法,因为每种都有其优缺点。每个优化器都需要可调参数,如学习率、动量和衰减。鞍点和消失梯度是 DL 中经常面临的两个问题。在选择最佳优化器时可以更详细地探讨这些问题。但在大多数情况下 Adam 总是表现良好(Géron 2019)。

== 11.4　示例

=== 例 11.1 MaizeToy

在本例中,我们使用 MaizeToy 数据集。该数据集预加载在 BMTME 库中,因此首先安装该库以及 Keras 库非常重要。要查看该数据集的信息,可以使用:

```
rm(list=ls())
library(keras)
library(BMTME)
##########Set seed for reproducible results###################
use_session_with_seed(45)
#################Loading the MaizeToy data sets#############
data("MaizeToy")
ls()
head(phenoMaizeToy)
```

使用这段代码,我们可以在控制台看到该数据集有两个对象:“genoMaizeToy”和“phenoMaizeToy”。第一个包含品系的基因组关系矩阵(GRM),第二个包含表型信息;使用 `head()` 命令得到的前六个观测如下:

```
> head(phenoMaizeToy)
 Line Env Yield ASI PH
1 CKDHL0008 EBU 6.88 2.7 226
2 CKDHL0008 KAK 4.83 1.7 227
3 CKDHL0008 KTI 4.84 3.0 240
4 CKDHL0039 EBU 6.85 1.3 239
5 CKDHL0039 KAK 5.23 0.7 212
6 CKDHL0039 KTI 6.18 2.0 238
```

从这里可以看到,该数据集中第一列包含品系名称,第二列包含环境名称,而第 3–5 列包含测定的性状:籽粒产量(Yield)、抽雄—吐丝间隔(ASI)和株高(PH)。

接下来,我们使用以下命令对数据排序:先按环境排序,再在每个环境内按品系排序:

```
##################Ordering the data ###############################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,5)
```

使用 `head()` 函数得到的五个观测输出为:

```
> head(phenoMaizeToy,5)
 Line Env Yield ASI PH
1 CKDHL0008 EBU 6.88 2.7 226
2 CKDHL0039 EBU 6.85 1.3 239
3 CKDHL0042 EBU 6.37 2.3 238
4 CKDHL0050 EBU 4.98 3.1 239
5 CKDHL0060 EBU 7.07 1.4 242
```

这里清楚表明,数据先按环境排序,再在每个环境内按品系排序。接下来,我们构建实施模型所需的设计矩阵,该模型的预测变量包含环境信息、品系信息以及基因型×环境互作信息。为此,可使用以下代码:

```
#################Design matrices####################################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*% LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG<-model.matrix(~0 +as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
```

需要指出的是,设计矩阵使用 R 中专门用于此任务的模型矩阵命令构建,但所得品系设计矩阵和基因型×环境互作设计矩阵会右乘品系 GRM 或基因型×环境 GRM 的 Cholesky 分解。在下一段代码中,我们选择可用的响应变量,并使用五折 CV 策略创建训练—测试集。

```
##############Selecting the response variable######################
Y <- as.matrix(phenoMaizeToy[, -c(1, 2)])
####Training–testing sets using the BMTME package###############
pheno <- data.frame(GID = phenoMaizeToy[, 1], Env = phenoMaizeToy[, 2],
  Response = phenoMaizeToy[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
```

Y 矩阵包含 MaizeToy 数据集中三个可用性状的信息。`pheno` 变量是一个辅助对象,包含品系信息、环境信息以及仅一个性状的响应变量,以便按照五折交叉验证策略创建训练—测试划分,其中某些品系的信息在某些环境中缺失但并非在所有环境中都缺失。`CrossV$CrossValidation_list` 参数用于打印每一折的测试观测。

```
> CrossV$CrossValidation_list
$partition1
 [1] 88 79 59 67 3 36 90 14 23 78 10 27 26 24 74 9 13 72
$partition2
 [1] 12 39 30 69 41 65 83 63 87 57 48 53 2 38 20 31 43 29
$partition3
 [1] 89 80 75 17 11 54 33 52 28 84 56 7 35 37 42 21 34 70
$partition4
 [1] 81 58 44 8 73 19 4 66 51 6 86 60 40 76 61 16 15 64
$partition5
 [1] 45 82 18 5 71 47 46 49 85 50 25 55 62 22 32 68 1 77
```

我们使用以下代码仅选择一个性状作为响应变量(Yield),同时将环境、品系和基因型×环境信息收集在 X 矩阵中,作为人工深度神经网络模型的输入:

```
################Part 0: Final X and y before splitting ################
y=(phenoMaizeToy[, 3])
length(y)
X=cbind(Z.E,Z.G,Z.EG)
dim(X)
```

这段代码的输出显示,观测总数为 90,即每个环境 30 个,输入变量(预测变量)数为 123,对应矩阵 X 的列数。目前,我们只使用五个训练—测试集中的一个折,并指定用于在 Keras 中实施第一个深度人工神经网络模型的 epoch 数和 units(神经元)数。

```
#####################One holdout cross-validation##################
tst_set=CrossV$CrossValidation_list[[2]]
No_Epoch=1000
N_Units=33
X_trn=X[-tst_set,]
X_tst=X[tst_set,]
y_trn=y[-tst_set]
y_tst=y[tst_set]
```

在指定模型之前,我们将解释 Keras 库中连接函数或操作的管道运算符(`%>%`)。我们将使用管道运算符向网络添加层。管道运算符允许将其左侧的值作为右侧函数的第一个参数传入。

接下来,我们在 Keras 中定义人工神经网络模型并编译:

```
build_model <- function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =N_Units, activation = "relu", input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate = 0.0) %>%
 layer_dense(units = 1, activation = "linear")
model %>% compile(
 loss = "mse",
 optimizer = "rmsprop",
 metrics = c("mse"))
model}
model <- build_model()
model %>% summary()
```

这段代码的第一部分指定模型的类型和拓扑。通过 `keras_model_sequential`,我们使用 Keras 实施前馈(或全连接)网络。序列模型由线性堆叠的层组成。层包括输入层、隐藏层和输出层。当可用信息为二维时——一维用于样本(观测或个体),另一维用于预测变量(特征)——序列模型是合适的,因为可用数据集是一个矩阵,行对应观测,列对应当前特征。第一个 `layer_dense` 用于指定第一个隐藏层以及所需的神经元数(units),并在 `input_shape` 中指定输入变量的维度(本例中等于预测变量训练集的列数,即 123)。这里还指定了线性激活函数,它输出正值。接下来在 `layer_dropout()` 中,我们指示 Keras 第一个隐藏层神经元的任何权重都将被置零;也就是说,由于 `rate = 0`,所有指定神经元都会被使用。然后第二个 `layer_dense()` 用于指定输出层,该层只使用一个神经元,因为所研究的响应变量是连续且唯一的(单变量);在这一层我们使用线性激活函数,这对连续输出是良好选择。第二个或其他隐藏层不需要 `input_shape` 参数,因为其输入形状会自动推断为前一层的输出。

接下来进行编译步骤,配置网络的学习过程,并指定优化器、损失函数以及用于监控观测值与预测值匹配程度的指标。本例中,优化器指定为“rmsprop”,这是一种基于梯度下降的算法,结合了 Adagrad 和 Adadelta 的自适应学习能力。Adagrad 是一种基于梯度下降的算法,累积先前的代价以进行自适应学习。Adadelta 是一种基于梯度下降的算法,使用 Hessian 近似进行自适应学习。本例中使用的损失函数和指标是均方误差(mse),因为响应变量是定量的。这段代码的最后两行提供将要实施的模型摘要。

在图 11.7 中,底部面板绘制均方误差,顶部面板绘制损失。从图中可以看到,经过 250 个 epoch 后,验证集的预测性能没有相关改善。接下来,我们计算训练集的 MSE;测试集的预测值和 MSE 使用以下代码获得:

```
############MSE for No_epochs=1000 in the outer testing set##########
model_fit$metrics$val_mse[No_Epoch]
pred=model%>% predict(X_tst)
Pred=c(pred)
Obs=y_tst
MSE_First=mean((Obs-Pred)^2)
MSE_First
```

代码的第一部分提取以 1000 个 epoch 实施的训练集 MSE,其值为 4.5429;第二部分手动计算测试集 MSE,其值为 1.8688。接下来我们重新拟合模型,但使用早停方法,当预测精度不再有改善时停止训练过程。

#figx("figures/ch11_11_Fig7.png", "11.7", [训练与验证指标], width: 16.30cm)

```
########Fitting the model with early stopping#######
######## The patience parameter is the amount of epochs to check for improvement.
early_stop <- callback_early_stopping(monitor = "val_loss", mode='min', patience =50)
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trn, y_trn,
 shuffle=F,
 epochs =No_Epoch, batch_size =72,
 validation_split = 0.2,
 verbose=0, callbacks = list(early_stop,print_dot_callback))
########################Plot history #############################
length(model_fit_Final$metrics$mean_squared_error)
plot(model_fit_Final)
```

这段代码的第一部分是一个函数,用于在 Keras 中帮助实施早停过程,监控的函数是验证损失分数。`patience` 参数是没有改善的 epoch 数,超过该数后训练将停止。第二部分与之前用于拟合模型的代码完全相同,区别在于现在训练过程将根据早停函数提供的信息停止。代码 `length(model_fit_Final$metrics$mse)` 打印停止过程中的 epoch 数。最后,训练和验证过程的历程绘制在此图(图 11.8)中。

#figx("figures/ch11_11_Fig8.png", "11.8", [早停方法下的训练与验证指标], width: 16.30cm)

从图中可以清楚看到,停止发生在第 282 个 epoch,这意味着训练过程使用该 epoch 数完成,而不是之前的 1000。最后,使用以下代码获得以 282 个 epoch 的训练信息对测试集的预测值和 MSE。还打印了两个 MSE:一个使用原来的 1000 个 epoch(`MSE_First`),最后一个使用 282 个 epoch。

```
################Prediction of testing set##########################
predicted=model_Final %>% predict(X_tst)
Predicted=c(predicted)
Observed=y_tst
plot(Observed,Predicted)
MSE=mean((Observed-predicted)^2)
MSE
Obs_Pred=cbind(Observed,predicted)
colnames(Obs_Pred)=c("Observed","Predicted")
Obs_Pred
########Results with and without early stopping MSE and MSE_First##
MSE_First
MSE
```

最后,这段代码除了提供观测值和预测值(我们只显示前六个观测)外,还提供两种训练过程的 MSE:

```
> head(Obs_Pred)
 Observed Predicted
[1,] 7.55  5.824002
[2,] 5.91  4.806885
[3,] 5.62  4.344528
[4,] 5.39  4.817317
[5,] 5.23  4.776768
[6,] 6.39  5.039447
>
>
> ########Results with and without early stopping are printed as MSE and MSE_Firt, respectively ##
> MSE_First
[1] 1.868842
> MSE
[1] 1.806609
```

从该输出可以清楚看到,当使用早停方法完成训练过程时,测试集的 MSE 比使用原来全部 epoch 时好 3.4%(尽管由于预测值仍与真实值相差较大,这可能并不那么相关)。然而,需要指出的是,早停方法并不总能改善预测性能。

=== 例 11.2 MaizeToy 示例:带调优过程

上一个示例说明了如何使用早停规则训练 ANN 或 DL 模型。然而,该示例只使用了一次数据集划分(一个 80% 的 TRN 和一个 20% 的 TST)和一个神经元数值。如果使用其他 TRN–TST 划分和神经元数,预期 MSE 会不同。为此,接下来我们将训练分成五个 TRN–TST 内部子集,并使用两个神经元值和两个 dropout 值的网格训练 ANN 模型。

调优 DNN 模型通常需要探索许多超参数,以找到产生最佳样本外预测的最佳组合。在 Keras 中,最好的方法是针对关键参数定义外部标志(flags,即模型参数名称与要尝试的值排列之间的映射),你可能希望改变这些参数,而不是每次都逐步修改训练脚本源代码。换句话说,这是 Keras 中指定网格搜索的一种方式。`flags()` 函数提供了定义标志并在不同训练运行之间改变它们的灵活机制。因此,为了在 Keras 中调优超参数,我们现在使用 tfruns 包(Allaire 2018),它使用标志,并为在 R 中跟踪、可视化和管理训练运行与实验提供了大量灵活性。该包允许跟踪每次训练运行的指标、超参数、源代码和输出,并可视化单个运行的结果以及运行之间的比较。为此,我们首先创建带标志的 Keras 脚本 `Code_Tuning_With_Flags_00.R`,如下所示:

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.01),
 flag_numeric("val_split",0.2),
 flag_numeric("reg_l1",0.001))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1, input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units=1, activation ="linear")
#####c) Compiling the DNN model
model %>% compile(
 loss = "mse",
 optimizer =optimizer_adam(FLAGS$learning_rate),
 metrics = c("mse"))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split = FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

在上述代码的 a) 部分,我们声明每个待调优候选超参数的标志。需要指出的是,使用的标志类型取决于超参数类型,共有四种标志类型:a) `flag_integer()` 用于整数值,如 1、2、3、4 等;b) `flag_numeric()` 用于浮点值,如 2.5、4.4、−1.23、1.35 等;c) `flag_boolean()` 用于逻辑值(例如 true、false、1、0);d) `flag_string()` 用于字符值(例如 “RELU”)。

接下来我们将标志参数纳入模型。在代码的 b) 部分,定义了一个前馈神经网络,但纳入 units 和隐藏激活函数的标志使我们能够改变这些超参数的值,而不只是使用这些超参数的字面值。DNN 模型的定义与之前的 DNN 模型不同之处在于使用了标志。在 c) 部分,使用标志编译 DNN 模型,这里使用的唯一标志是学习率。最后,在 d) 部分拟合模型;这里也使用了标志,但现在是针对 epoch、`batch_size` 和 `validation_split`。

接下来我们创建超参数网格,并调用最后一个 R 代码(`Code_Tuning_With_Flags_00.R`),通过 `tfruns::tuning_run()` 函数用一组值改变每个标志,其中指定了每个超参数的值网格。以下代码执行调优过程以选择最优超参数。这里使用的数据与之前相同(MaizeToy 数据集),但需要指出,为了使用这段代码,首先应运行例 11.1 中使用的所有代码,直到第 0 部分:拆分前的最终 X 和 y。

```
################a) Inner cross-validation##########################
nCVI=5 ####Number of folds for inner CV
Hyperpar=data.frame()
for (i in 1:nCVI){
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
############b) Grid search using the tuning_run() function of tfruns package########
runs.sp<-tuning_run("Code_Tuning_With_Flags_00.R",runs_dir = '_tuningE1',flags=list(dropout1= c(0,0.05),
   units = c(33,67),
   activation1=("relu"),
   batchsize1=c(28),
   Epoch1=c(1000),
   learning_rate=c(0.001),
   val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
#####c) Saving each combination of hyperparameters in the Hyperpar data.frame
 #### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_dropout1),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_mse=runs.sp$metric_val_mse,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
#####d) Summarizing the five inner fold by hyperparameter combination
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_mse=mean(metric_val_mse),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_mse,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
######e) Selecting the optimal hyperparameters############
 Min=min(Hyperpar_Opt$val_mse)
 pos_opt=which(Hyperpar_Opt$val_mse==Min)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
########f) Refitting the model with the optimal values#################
model_Sec<-keras_model_sequential()
model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1, activation =activation_O)
model_Sec %>% compile(
 loss = "mean_squared_error",
 optimizer = optimizer_adam(lr=lr_O),
 metrics = c("mean_squared_error"))
ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
#############g) Prediction of testing set ##########################
Yhat=model_Sec%>% predict(X_tst)
y_p=Yhat
y_p_tst=as.numeric(y_p)
y_tst=y[tst_set]
plot(y_tst,y_p_tst)
MSE=mean((y_tst-y_p_tst)^2)
MSE
```

在上述代码的 a) 部分,指定将实施的内部 TRN–TST 分区数;本例中为 5。然后定义名为 `Hyperpar` 的 `data.frame`,用于保存每个内部划分所产生的每种超参数组合的结果。然后开始循环,实施五个内部 CV 策略以选择最佳超参数。然后对外部训练集进行混洗(置换;使用无放回抽样),使得 Keras 内部使用 `validation_set` 函数构建的 TRN–TST 分区在每个内部划分中不使用相同的验证集和训练集。

本代码的 b) 部分为每个超参数指定网格。需要指出,dropout 使用了两个值,0(0%)和 0.05(5%);units 也使用了两个值,33 和 67,而其余超参数只使用一个值。因此,总共应评估四种超参数组合。需要指出,你可以为每个超参数放入更多值,例如每个超参数 4 个值的网格意味着总共 $4^7 = 16\\,384$ 种组合,因为上述代码中指定了 7 个可调超参数;这说明 DL 模型的超参数搜索空间会迅速爆炸,因为需要调优的超参数很多。因此,`tuning_run()` 函数除了默认实施完整笛卡尔网格搜索(`sample = 1`)外,还允许通过在 `tuning_run()` 函数内的 `sample` 命令中指定 0 到 1 之间的值来实施随机网格搜索。例如,指定 `sample = 0.25` 时,只需评估总超参数组合的 25%。

在代码的 c) 部分,首先对保存在 `runs.sp` 对象中的 `tuning_run` 函数输出排序。应对所有具有多个待评估值的超参数进行排序。我们只对 dropout1 和 units(超参数神经元)进行排序,它们各有两个待评估值。然而,如果更多超参数包含多个待评估值,也应进行排序。然后我们向 `runs.sp` 数据框添加每个待研究超参数组合的唯一连续编号。然后在 `parameters` 中,除网格长度外,将每个内部折的重要超参数保存在 `Hyperpar` 数据框中。在 d) 部分,获得本问题中研究的四种超参数各自的平均预测性能。在 e) 部分,选择最佳超参数组合。然后在 f) 部分,用最优超参数重新拟合模型,最后在 g) 部分,获得第二次外部交叉验证的预测值。

在给出重新拟合模型的输出之前,我们打印了网格搜索中四种超参数组合在第二次划分的外部折交叉验证中五个内部交叉验证的平均预测性能:

```
> Hyperpar_Opt
 grid_length val_mse dropout1 units batchsize1 learning_rate epochs
1 1 8.093 0.00 33 28 0.001 298.0
2 2 1.008 0.05 33 28 0.001 299.4
3 3  13.309 0.00 67 28 0.001 177.2
4 4 0.971 0.05 67 28 0.001 247.6
```

我们可以看到,在划分 2 中,内部交叉验证的最佳超参数组合是组合 4(dropout = 0.05、units = 67、epochs = 247.6),因为它在测试集(验证集)中具有最低的 MSE(0.971)。然后使用最优的 dropout、epoch 和神经元值重新拟合 ANN,但使用整个第二次外训练集;然后使用最终训练好的 ANN 获得外测试集的预测值。最后,绘制外测试集观测值和预测值的图,如图 11.9 所示。计算 MSE 等于 0.810,低于仅对划分 2 使用一次拆分(内部 TRN–TST)时的 MSE(1.222)。

#figx("figures/ch11_11_Fig9.png", "11.9", [使用网格搜索训练的第 2 折观测值与预测值], width: 16.30cm)

最后,使用附录 1 中给出的代码,我们用五个外部折和五个内部折实现了上述代码,五个外部 CV 平均得到的 MSE 等于 0.892;它略大于仅使用第 2 折时的值,这意味着折与折之间的变异性相当大。

=== 例 11.3 使用 dropout 的五折 CV 的 MaizeToy 示例

接下来,我们对 MaizeToy 数据集执行五折 CV,但使用不同的 dropout 百分比,dropout 是一种正则化类型。需要指出的是,现在除了报告每一折的 MSE 外,我们还提供每个环境的 MSE。首先提供每个环境的 MSE,然后对五折取平均,输入为环境信息 + 品系信息(考虑标记信息)。获得这些结果所用的代码见附录 2。该代码也使用 `Code_Tuning_With_Flags_00.R`,但现在网格搜索不只针对两个超参数,因为我们为以下超参数使用两个值:units、batchsize 和 #raw("learning_rate"),这意味着需要评估的总组合数等于 $2^3 = 8$;而其余四个超参数 validation split、dropout、激活函数和 epoch 数分别固定为 0.20、0、relu 和 1000。下面给出附录 2 代码的关键部分:

```
runs.sp<-tuning_run("Code_Tuning_With_Flags_00.R",flags=list(dropout1= c(0),
   units = c(33,67),
   activation1=("relu"),
   batchsize1=c(28,56),
   Epoch1=c(1000),
   learning_rate=c(0.001,0.01),
   val_split=c(0.2)), sample=1, confirm=FALSE,echo =F),
```

这里可以清楚看到 dropout 百分比值固定为零。当然,当你想使用其他 dropout 百分比时,只需在上述调优代码的 dropout1 中指定新值,它会在 `Code_Tuning_With_Flags_00.R` 的以下代码部分中被修改:

```
layer_dropout(rate = 0.05) %>%
```

这意味着,当 `Code_Tuning_With_Flags_00.R` 以 5% dropout 执行时,该代码中上面的行会被修改为 `rate = 0.05`;如果你想以 25% dropout 运行,`rate` 参数改为 0.25。附录 2 中的这段代码对以下 dropout 百分比运行:0%、5%、15%、25% 和 35%。该代码针对五个 dropout 百分比值的网格运行一次,但首先不考虑基因型×环境互作,然后考虑基因型×环境互作。需要指出的是,通过改变 `tuning_run()` 函数中 `sample` 参数的值,我们可以实施随机搜索网格,只测试 `sample` 指定的超参数组合比例。例如,指定 `sample = 0.5` 意味着只评估网格中总超参数组合数的一半;而指定 `sample = 0.10` 意味着只评估总超参数组合的 10%。然而,要将附录 2 中的代码用于小于 1 的 `sample` 值,还需要将内部测试 CV 的折数修改为 1(`nCVI = 1, ####Number of folds for inner CV`),因为当折数大于 2(`nCVI = 2, 3, 4, …`)时,附录 2 中给出的 R 代码无效。

表 11.2 表明,总体而言,使用不同 dropout 百分比改善了 MSE 和 MAAPE 方面的预测性能,因为使用 15% dropout 时观察到最佳预测性能(粗体行)。

#tabx("11.2", [不同 dropout 百分比下五折 CV 的产量性状预测性能(不含基因型×环境互作项)], {
table(columns: (1.16fr, 1.37fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[丢包率(%)]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.538],
  table.cell(align: center + horizon)[0.350],
  table.cell(align: center + horizon)[0.174],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.443],
  table.cell(align: center + horizon)[0.097],
  table.cell(align: center + horizon)[0.103],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.222],
  table.cell(align: center + horizon)[0.185],
  table.cell(align: center + horizon)[0.154],
  table.cell(align: center + horizon)[0.021],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.371],
  table.cell(align: center + horizon)[0.315],
  table.cell(align: center + horizon)[0.163],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.407],
  table.cell(align: center + horizon)[0.091],
  table.cell(align: center + horizon)[0.105],
  table.cell(align: center + horizon)[0.012],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.140],
  table.cell(align: center + horizon)[0.206],
  table.cell(align: center + horizon)[0.144],
  table.cell(align: center + horizon)[0.021],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.465],
  table.cell(align: center + horizon)[0.278],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.380],
  table.cell(align: center + horizon)[0.066],
  table.cell(align: center + horizon)[0.101],
  table.cell(align: center + horizon)[0.009],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.055],
  table.cell(align: center + horizon)[0.214],
  table.cell(align: center + horizon)[0.138],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.540],
  table.cell(align: center + horizon)[0.332],
  table.cell(align: center + horizon)[0.174],
  table.cell(align: center + horizon)[0.020],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.473],
  table.cell(align: center + horizon)[0.112],
  table.cell(align: center + horizon)[0.112],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.194],
  table.cell(align: center + horizon)[0.184],
  table.cell(align: center + horizon)[0.144],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.348],
  table.cell(align: center + horizon)[0.227],
  table.cell(align: center + horizon)[0.169],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.411],
  table.cell(align: center + horizon)[0.110],
  table.cell(align: center + horizon)[0.100],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.280],
  table.cell(align: center + horizon)[0.183],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.019],
)
}, size: 7.8pt, long: false)

表 11.3 给出了使用相同 dropout 百分比并采用附录 2 代码的预测性能,但现在将 G × E 互作项对应的信息作为预测变量,这通过在附录 2 中用 `X = cbind(Z.E, Z.G, Z.EG)` 替换 `X = cbind(Z.E, Z.G)` 获得。该表显示,dropout 百分比大于零时预测性能有所增益,最佳预测在 15% dropout 时获得。然而,显然当忽略 G × E 互作项时预测更差,这可以部分归因于所用数据集数量较小,以及至少具有一个隐藏层的 ANN 可以通过隐藏层中的非线性变换捕获复杂互作。也许由于这个原因,在许多情况下提供 G × E 互作项对应的信息作为输入并非必需。可以通过增加隐藏层中的神经元数来提高该模型含 G × E 互作项时的预测精度,但这也会增加所需计算资源。

#tabx("11.3", [不同 dropout 百分比下五折 CV 的产量性状预测性能(含 G × E 互作项)], {
table(columns: (1.16fr, 1.37fr, 0.74fr, 0.84fr, 0.84fr, 0.74fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[丢包率(%)]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.772],
  table.cell(align: center + horizon)[0.137],
  table.cell(align: center + horizon)[0.176],
  table.cell(align: center + horizon)[0.012],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.696],
  table.cell(align: center + horizon)[0.212],
  table.cell(align: center + horizon)[0.126],
  table.cell(align: center + horizon)[0.020],
  table.cell(align: left + horizon)[0],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.422],
  table.cell(align: center + horizon)[0.255],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[10.849],
  table.cell(align: center + horizon)[9.412],
  table.cell(align: center + horizon)[0.289],
  table.cell(align: center + horizon)[0.125],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[5.518],
  table.cell(align: center + horizon)[5.003],
  table.cell(align: center + horizon)[0.246],
  table.cell(align: center + horizon)[0.135],
  table.cell(align: left + horizon)[5],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[6.801],
  table.cell(align: center + horizon)[5.397],
  table.cell(align: center + horizon)[0.279],
  table.cell(align: center + horizon)[0.128],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.680],
  table.cell(align: center + horizon)[0.235],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.012],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.536],
  table.cell(align: center + horizon)[0.094],
  table.cell(align: center + horizon)[0.116],
  table.cell(align: center + horizon)[0.011],
  table.cell(align: left + horizon)[15],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.426],
  table.cell(align: center + horizon)[0.243],
  table.cell(align: center + horizon)[0.153],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.867],
  table.cell(align: center + horizon)[0.259],
  table.cell(align: center + horizon)[0.185],
  table.cell(align: center + horizon)[0.010],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.592],
  table.cell(align: center + horizon)[0.162],
  table.cell(align: center + horizon)[0.116],
  table.cell(align: center + horizon)[0.017],
  table.cell(align: left + horizon)[25],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.393],
  table.cell(align: center + horizon)[0.285],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.013],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.771],
  table.cell(align: center + horizon)[0.289],
  table.cell(align: center + horizon)[0.175],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.581],
  table.cell(align: center + horizon)[0.128],
  table.cell(align: center + horizon)[0.113],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[35],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.413],
  table.cell(align: center + horizon)[0.294],
  table.cell(align: center + horizon)[0.147],
  table.cell(align: center + horizon)[0.015],
)
}, size: 7.8pt, long: false)

=== 例 11.4 具有多个隐藏层和内部 CV 的 MaizeToy 示例

本节的目的是展示如何训练具有不同层数的 DL 模型以及它们如何影响预测性能。现在的网格包含神经元数(33、67)、三个 dropout 百分比(0、5 和 10%)以及两个批量大小值(28、56),并再次使用早停方法选择 epoch 数。全部 12 种组合都被评估,因为它们使用 `sample = 1` 的完整网格搜索实施。需要指出,该网格使用外部 5FCV 和内部 5FCV 实施。用于实施四隐藏层该网格的代码见附录 4(该代码调用附录 3 中包含标志的代码)。它与附录 2 中使用的代码非常相似,但最重要的部分之一是如何向该代码添加层。下面给出添加层的部分。

```
model %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
```

这段作为附录 4 一部分的代码用于具有四个隐藏层的 DL 模型;以 `layer_dense()` 开头的行指定所有层,但前四个对应隐藏层,最后一个对应输出层。此外,该 DL 模型对应具有五层的神经网络。

表 11.4 显示了一个到四个不同隐藏层时的预测性能;预测性能受所用隐藏层数影响,但本例中跨环境的最佳预测在三个隐藏层时获得。

#tabx("11.4", [不同 dropout 百分比下五外层折 CV、五内部折 CV 的产量性状预测性能(不含 G × E 互作项)。Env 表示环境], {
table(columns: (1.26fr, 1.37fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[层数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.489],
  table.cell(align: center + horizon)[0.316],
  table.cell(align: center + horizon)[0.170],
  table.cell(align: center + horizon)[0.018],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.426],
  table.cell(align: center + horizon)[0.088],
  table.cell(align: center + horizon)[0.102],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.251],
  table.cell(align: center + horizon)[0.147],
  table.cell(align: center + horizon)[0.153],
  table.cell(align: center + horizon)[0.020],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.456],
  table.cell(align: center + horizon)[0.260],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.427],
  table.cell(align: center + horizon)[0.110],
  table.cell(align: center + horizon)[0.103],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.118],
  table.cell(align: center + horizon)[0.115],
  table.cell(align: center + horizon)[0.151],
  table.cell(align: center + horizon)[0.016],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.372],
  table.cell(align: center + horizon)[0.212],
  table.cell(align: center + horizon)[0.157],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.412],
  table.cell(align: center + horizon)[0.062],
  table.cell(align: center + horizon)[0.101],
  table.cell(align: center + horizon)[0.007],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.134],
  table.cell(align: center + horizon)[0.203],
  table.cell(align: center + horizon)[0.148],
  table.cell(align: center + horizon)[0.022],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.724],
  table.cell(align: center + horizon)[0.291],
  table.cell(align: center + horizon)[0.184],
  table.cell(align: center + horizon)[0.017],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.350],
  table.cell(align: center + horizon)[0.060],
  table.cell(align: center + horizon)[0.092],
  table.cell(align: center + horizon)[0.008],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.320],
  table.cell(align: center + horizon)[0.298],
  table.cell(align: center + horizon)[0.162],
  table.cell(align: center + horizon)[0.024],
)
}, size: 7.8pt, long: false)

=== 例 11.5 具有多个隐藏层但无内部 CV 的 MaizeToy 示例

本示例的目标是实施与例 11.4 中使用的完全相同的网格,但不实施五内部折 CV,而是只使用一个内部随机划分。这里使用的代码是附录 5 中仅使用一个内部交叉验证的代码。

表 11.5 显示在三个隐藏层时观察到最佳预测,但需要指出,总体而言,只使用一个内部随机划分时的预测性能与使用五内部折 CV 时的性能不太相似,如例 11.4 的表 11.4 所示。

#tabx("11.5", [不同隐藏层下五外层折 CV、一内部折 CV 的产量性状预测性能(不含 G × E 互作项及内部 CV)], {
table(columns: (1.26fr, 0.55fr, 0.74fr, 0.84fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[层数]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2767],
  table.cell(align: center + horizon)[0.1807],
  table.cell(align: center + horizon)[0.1469],
  table.cell(align: center + horizon)[0.0131],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.3508],
  table.cell(align: center + horizon)[0.0613],
  table.cell(align: center + horizon)[0.0962],
  table.cell(align: center + horizon)[0.0123],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.0319],
  table.cell(align: center + horizon)[0.1332],
  table.cell(align: center + horizon)[0.138],
  table.cell(align: center + horizon)[0.0135],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.1731],
  table.cell(align: center + horizon)[0.1579],
  table.cell(align: center + horizon)[0.1408],
  table.cell(align: center + horizon)[0.012],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4397],
  table.cell(align: center + horizon)[0.1274],
  table.cell(align: center + horizon)[0.1049],
  table.cell(align: center + horizon)[0.0161],
  table.cell(align: left + horizon)[2],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2271],
  table.cell(align: center + horizon)[0.1211],
  table.cell(align: center + horizon)[0.151],
  table.cell(align: center + horizon)[0.0134],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.1565],
  table.cell(align: center + horizon)[0.1844],
  table.cell(align: center + horizon)[0.1435],
  table.cell(align: center + horizon)[0.007],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4852],
  table.cell(align: center + horizon)[0.1157],
  table.cell(align: center + horizon)[0.1138],
  table.cell(align: center + horizon)[0.0186],
  table.cell(align: left + horizon)[3],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.1017],
  table.cell(align: center + horizon)[0.1213],
  table.cell(align: center + horizon)[0.1376],
  table.cell(align: center + horizon)[0.0155],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.3575],
  table.cell(align: center + horizon)[0.1894],
  table.cell(align: center + horizon)[0.1602],
  table.cell(align: center + horizon)[0.0077],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4864],
  table.cell(align: center + horizon)[0.1152],
  table.cell(align: center + horizon)[0.1238],
  table.cell(align: center + horizon)[0.0189],
  table.cell(align: left + horizon)[4],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2323],
  table.cell(align: center + horizon)[0.2545],
  table.cell(align: center + horizon)[0.1481],
  table.cell(align: center + horizon)[0.0092],
)
}, size: 7.8pt, long: false)

=== 例 11.6 具有一个隐藏层、内部 CV 以及 Ridge、Lasso 和弹性网(Ridge-Lasso)正则化的 MaizeToy 示例

用于实施带 Ridge 正则化(L2)的外部和内部 CV 网格搜索的代码与附录 2 中给出的代码类似,区别在于现在指定模型时使用以下代码部分:

```
model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O,kernel_regularizer=regularizer_l2(Reg_l2_O), input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1, activation =”linear”)
```

这段代码唯一新增的部分是包含 `kernel_regularizer = regularizer_l2(Reg_l2_O)` 的部分,它指定 Ridge 正则化;在 `Ridge_values` 中使用了以下值:0.001、0.01、0.1、0.5、1。这里的网格由四个值组成,原因是有两个 unit 值(33、67)和两个批量大小值(28、56);我们使用 `sample = 1`,这意味着四个超参数都被评估。这些值中的每一个都会向网络总损失添加 $"Ridge"_"val" times "weight"_"coefficient"_"value"$。由于该惩罚仅在训练时添加,该网络在训练时的损失将比测试时大得多。要重现这些结果,你可以在附录 A3 和 A4 中用上面提供的模型规范替换每次需要修改的 `kernel_regularizer = regularizer_l2(Reg_l2_O)` 中对应的 Ridge 正则化参数值。

表 11.6 给出了不考虑 G × E 互作、使用以下 L2 正则化 lambda 值(0.001、0.01、0.1、0.5、1)并采用早停方法实施的输出。从表 11.6 可以看到,使用 L2 正则化超参数值 0.01 时获得最佳性能。

#tabx("11.6", [不同 L2 正则化值(0.001、0.01、0.1、0.5、1)下五外层折 CV 和五内部折 CV 的产量性状预测性能(不含 G × E 互作项)], {
table(columns: (1.05fr, 1.37fr, 0.74fr, 0.74fr, 0.84fr, 0.74fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[L2 值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.639],
  table.cell(align: center + horizon)[0.231],
  table.cell(align: center + horizon)[0.166],
  table.cell(align: center + horizon)[0.011],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.495],
  table.cell(align: center + horizon)[0.118],
  table.cell(align: center + horizon)[0.105],
  table.cell(align: center + horizon)[0.008],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.366],
  table.cell(align: center + horizon)[0.268],
  table.cell(align: center + horizon)[0.150],
  table.cell(align: center + horizon)[0.017],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.387],
  table.cell(align: center + horizon)[0.119],
  table.cell(align: center + horizon)[0.169],
  table.cell(align: center + horizon)[0.013],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.338],
  table.cell(align: center + horizon)[0.080],
  table.cell(align: center + horizon)[0.085],
  table.cell(align: center + horizon)[0.008],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.132],
  table.cell(align: center + horizon)[0.217],
  table.cell(align: center + horizon)[0.149],
  table.cell(align: center + horizon)[0.023],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.371],
  table.cell(align: center + horizon)[0.252],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.022],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.384],
  table.cell(align: center + horizon)[0.090],
  table.cell(align: center + horizon)[0.093],
  table.cell(align: center + horizon)[0.010],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.165],
  table.cell(align: center + horizon)[0.247],
  table.cell(align: center + horizon)[0.144],
  table.cell(align: center + horizon)[0.026],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.372],
  table.cell(align: center + horizon)[0.315],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: center + horizon)[0.026],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.428],
  table.cell(align: center + horizon)[0.132],
  table.cell(align: center + horizon)[0.101],
  table.cell(align: center + horizon)[0.015],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.194],
  table.cell(align: center + horizon)[0.234],
  table.cell(align: center + horizon)[0.141],
  table.cell(align: center + horizon)[0.025],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.413],
  table.cell(align: center + horizon)[0.342],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.027],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.461],
  table.cell(align: center + horizon)[0.151],
  table.cell(align: center + horizon)[0.107],
  table.cell(align: center + horizon)[0.019],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.215],
  table.cell(align: center + horizon)[0.233],
  table.cell(align: center + horizon)[0.142],
  table.cell(align: center + horizon)[0.025],
)
}, size: 7.8pt, long: false)

表 11.7 提供了不考虑 G × E 互作时 L1 正则化的输出,使用相同网格,包含以下 lambda 值:0.001、0.01、0.1、0.5、1,两个神经元值(33、67),两个批量大小值(28、56),以及采用早停实施的 1000 个 epoch。使用不同 L1 正则化值时的性能非常相似,但使用值 0.01 的 L1 正则化下性能略好。

#tabx("11.7", [不同 L1 正则化值(0.001、0.01、0.1、0.5、1)下五外层折 CV、五内部折 CV 的产量性状预测性能(不含 G × E 互作项的网格)], {
table(columns: (1.05fr, 1.37fr, 0.74fr, 0.84fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[L1 值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.5623],
  table.cell(align: center + horizon)[0.2358],
  table.cell(align: center + horizon)[0.1668],
  table.cell(align: center + horizon)[0.0154],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4312],
  table.cell(align: center + horizon)[0.099],
  table.cell(align: center + horizon)[0.0959],
  table.cell(align: center + horizon)[0.0038],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2691],
  table.cell(align: center + horizon)[0.2402],
  table.cell(align: center + horizon)[0.1459],
  table.cell(align: center + horizon)[0.0178],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4894],
  table.cell(align: center + horizon)[0.2366],
  table.cell(align: center + horizon)[0.1762],
  table.cell(align: center + horizon)[0.0186],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4366],
  table.cell(align: center + horizon)[0.0717],
  table.cell(align: center + horizon)[0.1055],
  table.cell(align: center + horizon)[0.0113],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.1368],
  table.cell(align: center + horizon)[0.2443],
  table.cell(align: center + horizon)[0.1365],
  table.cell(align: center + horizon)[0.0285],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4492],
  table.cell(align: center + horizon)[0.3605],
  table.cell(align: center + horizon)[0.1679],
  table.cell(align: center + horizon)[0.0275],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4813],
  table.cell(align: center + horizon)[0.1466],
  table.cell(align: center + horizon)[0.1138],
  table.cell(align: center + horizon)[0.0203],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2664],
  table.cell(align: center + horizon)[0.2405],
  table.cell(align: center + horizon)[0.1439],
  table.cell(align: center + horizon)[0.0236],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.6529],
  table.cell(align: center + horizon)[0.389],
  table.cell(align: center + horizon)[0.1669],
  table.cell(align: center + horizon)[0.0288],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.0277],
  table.cell(align: center + horizon)[0.2506],
  table.cell(align: center + horizon)[0.183],
  table.cell(align: center + horizon)[0.025],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2195],
  table.cell(align: center + horizon)[0.2598],
  table.cell(align: center + horizon)[0.1403],
  table.cell(align: center + horizon)[0.0232],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.6669],
  table.cell(align: center + horizon)[0.3923],
  table.cell(align: center + horizon)[0.1675],
  table.cell(align: center + horizon)[0.029],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.0326],
  table.cell(align: center + horizon)[0.2575],
  table.cell(align: center + horizon)[0.1829],
  table.cell(align: center + horizon)[0.026],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2108],
  table.cell(align: center + horizon)[0.2631],
  table.cell(align: center + horizon)[0.1398],
  table.cell(align: center + horizon)[0.0233],
)
}, size: 7.8pt, long: false)

类似地,表 11.8 给出了不考虑 G × E 互作时五个正则化参数(0.001、0.01、0.1、0.5、1)使用弹性网正则化(L1-L2)的输出,包含两个神经元值(33、67)、两个批量大小值(28、56),以及采用早停实施的 1000 个 epoch。从表 11.8 可以看到,在 MAAPE 下跨环境的最佳性能由 L1-L2 正则化参数值 0.001 获得,而在 MSE 下最佳性能由 L1-L2 正则化参数值 0.01 获得。

#tabx("11.8", [不同 L1-L2 正则化值(0.001、0.01、0.1、0.5、1)下五外层折 CV、五内部折 CV 的产量性状预测性能(不含 G × E 互作项的网格)], {
table(columns: (1.37fr, 1.37fr, 0.74fr, 0.84fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[#raw("L1_L2") 值]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4893],
  table.cell(align: center + horizon)[0.1938],
  table.cell(align: center + horizon)[0.167],
  table.cell(align: center + horizon)[0.0154],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.3991],
  table.cell(align: center + horizon)[0.1053],
  table.cell(align: center + horizon)[0.0909],
  table.cell(align: center + horizon)[0.0067],
  table.cell(align: left + horizon)[0.001],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2316],
  table.cell(align: center + horizon)[0.2226],
  table.cell(align: center + horizon)[0.1459],
  table.cell(align: center + horizon)[0.0181],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4719],
  table.cell(align: center + horizon)[0.2554],
  table.cell(align: center + horizon)[0.1761],
  table.cell(align: center + horizon)[0.0207],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4286],
  table.cell(align: center + horizon)[0.0767],
  table.cell(align: center + horizon)[0.1038],
  table.cell(align: center + horizon)[0.0096],
  table.cell(align: left + horizon)[0.01],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.1693],
  table.cell(align: center + horizon)[0.2441],
  table.cell(align: center + horizon)[0.139],
  table.cell(align: center + horizon)[0.0276],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4484],
  table.cell(align: center + horizon)[0.3632],
  table.cell(align: center + horizon)[0.1677],
  table.cell(align: center + horizon)[0.0277],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.5088],
  table.cell(align: center + horizon)[0.164],
  table.cell(align: center + horizon)[0.1141],
  table.cell(align: center + horizon)[0.0213],
  table.cell(align: left + horizon)[0.1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2798],
  table.cell(align: center + horizon)[0.2451],
  table.cell(align: center + horizon)[0.1436],
  table.cell(align: center + horizon)[0.0236],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.6546],
  table.cell(align: center + horizon)[0.3837],
  table.cell(align: center + horizon)[0.1672],
  table.cell(align: center + horizon)[0.0289],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.0238],
  table.cell(align: center + horizon)[0.2445],
  table.cell(align: center + horizon)[0.1825],
  table.cell(align: center + horizon)[0.0247],
  table.cell(align: left + horizon)[0.5],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2159],
  table.cell(align: center + horizon)[0.2599],
  table.cell(align: center + horizon)[0.1398],
  table.cell(align: center + horizon)[0.023],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.6574],
  table.cell(align: center + horizon)[0.3836],
  table.cell(align: center + horizon)[0.1674],
  table.cell(align: center + horizon)[0.0288],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.0372],
  table.cell(align: center + horizon)[0.256],
  table.cell(align: center + horizon)[0.1833],
  table.cell(align: center + horizon)[0.026],
  table.cell(align: left + horizon)[1],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2208],
  table.cell(align: center + horizon)[0.2609],
  table.cell(align: center + horizon)[0.1402],
  table.cell(align: center + horizon)[0.0234],
)
}, size: 7.8pt, long: false)

=== 例 11.7 具有单个隐藏层、内部 CV、5% dropout 率及不同优化器的 MaizeToy 示例

表 11.9 给出了在不考虑基因型×环境互作时对七种优化器进行五外层折和五内部折交叉验证评估的结果。本实施使用附录 2 中给出的代码,但 dropout 率为 0%,且只有一个隐藏层。神经元网格包含两个值(33 和 67),两个批量大小(28、56),并使用早停寻找最优 epoch 数,固定为 1000。由于每次都使用附录 2 中的代码,因此通过在优化器中替换七种优化器之一来运行该代码。表 11.9 的结果表明,就预测精度而言,最佳性能出现在 `optimizer_adamax` 下,最差出现在 `optimizer_adagrad` 下。

#tabx("11.9", [不同优化器下五外层折和五内部折 CV 的产量性状预测性能(不含基因型×环境互作项)], {
table(columns: (2.11fr, 1.37fr, 0.74fr, 0.95fr, 0.84fr, 0.84fr, 1.05fr),
  stroke: 0.4pt + luma(165),
  inset: 3pt,
  fill: (x, y) => if y < 1 { luma(238) } else { none },
  table.header(
    table.cell(align: left + horizon)[#text(weight: "bold")[优化器]],
    table.cell(align: left + horizon)[#text(weight: "bold")[环境]],
    table.cell(align: left + horizon)[#text(weight: "bold")[性状]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MSE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MSE]]],
    table.cell(align: center + horizon)[#text(weight: "bold")[MAAPE]],
    table.cell(align: center + horizon)[#text(weight: "bold")[SE#sub[MAAPE]]]
  ),
  table.cell(align: left + horizon)[#raw("optimizer_adam")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.7009],
  table.cell(align: center + horizon)[0.2456],
  table.cell(align: center + horizon)[0.1679],
  table.cell(align: center + horizon)[0.0098],
  table.cell(align: left + horizon)[#raw("optimizer_adam")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.6735],
  table.cell(align: center + horizon)[0.1827],
  table.cell(align: center + horizon)[0.1254],
  table.cell(align: center + horizon)[0.019],
  table.cell(align: left + horizon)[#raw("optimizer_adam")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4192],
  table.cell(align: center + horizon)[0.295],
  table.cell(align: center + horizon)[0.1505],
  table.cell(align: center + horizon)[0.0157],
  table.cell(align: left + horizon)[#raw("optimizer_sgd")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.457],
  table.cell(align: center + horizon)[0.3499],
  table.cell(align: center + horizon)[0.1702],
  table.cell(align: center + horizon)[0.0264],
  table.cell(align: left + horizon)[#raw("optimizer_sgd")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.4953],
  table.cell(align: center + horizon)[0.1385],
  table.cell(align: center + horizon)[0.1074],
  table.cell(align: center + horizon)[0.014],
  table.cell(align: left + horizon)[#raw("optimizer_sgd")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2861],
  table.cell(align: center + horizon)[0.2312],
  table.cell(align: center + horizon)[0.1457],
  table.cell(align: center + horizon)[0.0236],
  table.cell(align: left + horizon)[#raw("optimizer_rmsprop")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.7165],
  table.cell(align: center + horizon)[0.2187],
  table.cell(align: center + horizon)[0.1682],
  table.cell(align: center + horizon)[0.0093],
  table.cell(align: left + horizon)[#raw("optimizer_rmsprop")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.862],
  table.cell(align: center + horizon)[0.2246],
  table.cell(align: center + horizon)[0.1484],
  table.cell(align: center + horizon)[0.0242],
  table.cell(align: left + horizon)[#raw("optimizer_rmsprop")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.5172],
  table.cell(align: center + horizon)[0.2486],
  table.cell(align: center + horizon)[0.1582],
  table.cell(align: center + horizon)[0.0103],
  table.cell(align: left + horizon)[#raw("optimizer_adagrad")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[32.0716],
  table.cell(align: center + horizon)[2.8222],
  table.cell(align: center + horizon)[0.7224],
  table.cell(align: center + horizon)[0.009],
  table.cell(align: left + horizon)[#raw("optimizer_adagrad")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[19.0737],
  table.cell(align: center + horizon)[1.3223],
  table.cell(align: center + horizon)[0.7157],
  table.cell(align: center + horizon)[0.0146],
  table.cell(align: left + horizon)[#raw("optimizer_adagrad")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[26.0565],
  table.cell(align: center + horizon)[1.9791],
  table.cell(align: center + horizon)[0.7131],
  table.cell(align: center + horizon)[0.0079],
  table.cell(align: left + horizon)[#raw("optimizer_adadelta")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[39.5482],
  table.cell(align: center + horizon)[2.2787],
  table.cell(align: center + horizon)[0.7805],
  table.cell(align: center + horizon)[0.0018],
  table.cell(align: left + horizon)[#raw("optimizer_adadelta")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[24.0182],
  table.cell(align: center + horizon)[0.9201],
  table.cell(align: center + horizon)[0.7783],
  table.cell(align: center + horizon)[0.007],
  table.cell(align: left + horizon)[#raw("optimizer_adadelta")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[33.2928],
  table.cell(align: center + horizon)[2.8686],
  table.cell(align: center + horizon)[0.7779],
  table.cell(align: center + horizon)[0.0041],
  table.cell(align: left + horizon)[#raw("optimizer_adamax")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4955],
  table.cell(align: center + horizon)[0.1743],
  table.cell(align: center + horizon)[0.1664],
  table.cell(align: center + horizon)[0.0117],
  table.cell(align: left + horizon)[#raw("optimizer_adamax")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.427],
  table.cell(align: center + horizon)[0.117],
  table.cell(align: center + horizon)[0.0932],
  table.cell(align: center + horizon)[0.0093],
  table.cell(align: left + horizon)[#raw("optimizer_adamax")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.2982],
  table.cell(align: center + horizon)[0.2195],
  table.cell(align: center + horizon)[0.1522],
  table.cell(align: center + horizon)[0.0229],
  table.cell(align: left + horizon)[#raw("optimizer_nadam")],
  table.cell(align: left + horizon)[EBU],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.709],
  table.cell(align: center + horizon)[0.2438],
  table.cell(align: center + horizon)[0.168],
  table.cell(align: center + horizon)[0.0098],
  table.cell(align: left + horizon)[#raw("optimizer_nadam")],
  table.cell(align: left + horizon)[KAK],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[0.6759],
  table.cell(align: center + horizon)[0.1839],
  table.cell(align: center + horizon)[0.1255],
  table.cell(align: center + horizon)[0.0191],
  table.cell(align: left + horizon)[#raw("optimizer_nadam")],
  table.cell(align: left + horizon)[KTI],
  table.cell(align: left + horizon)[产量],
  table.cell(align: center + horizon)[1.4208],
  table.cell(align: center + horizon)[0.2942],
  table.cell(align: center + horizon)[0.1506],
  table.cell(align: center + horizon)[0.0155],
)
}, size: 7.8pt, long: false)

最后,通过这些示例,我们说明了如何在 Keras 中使用 DNN 模型实施连续结局的基因组预测模型。解释了实施 DNN 模型的大多数关键要素,使你能够毫无困难地在自己的数据上实施这些模型。然而,如前所述,由于调优超参数的复杂性,DNN 训练过程具有挑战性;但借助 tfruns 等函数,这项工作不再那么困难。然而,为了能够更快、更高效地实施 DNN 模型,还需要对这些活动进行更多研究和自动化,因为调优过程仍然需要大量时间。

=== 附录 1

五折 CV 的 MaizeToy 示例。

```
rm(list=ls())
library(lsa)
library(keras)
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
################Set seed for reproducible results###################
use_session_with_seed(45)
####################Loading the MaizeToy data sets##################
data("MaizeToy")
head(phenoMaizeToy)
#################Ordering the data ################################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,8)
#######################Design matrices############################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*%LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
###############Selecting the response variable#####################
Y <- as.matrix(phenoMaizeToy[, -c(1, 2)])
##########Training–testing sets using the BMTME package##############
pheno <- data.frame(GID = phenoMaizeToy[, 1], Env = phenoMaizeToy[, 2],
  Response = phenoMaizeToy[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
################Final X and y for fitting the model###################
y=(phenoMaizeToy[, 3])
X=cbind(Z.E,Z.G)
#####################Outer cross-validation#######################
digits=4
Names_Traits=colnames(Y)
results=data.frame()
t=1
for (o in 1:5){
#o=2
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=(y[-tst_set])
 y_tst=(y[tst_set])
 ###################Inner cross-validation########################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 set.seed(i+100)
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
 #########Using the tuning_run function for tuning hyperparameters#####
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00.R",flags=list(dropout1= c(0,0.05), units = c(33,67), activation1=("relu"), batchsize1=c(28), Epoch1=c(1000), learning_rate=c(0.001), val_split=c(0.2)), sample=1,confirm =FALSE,echo =F)
 ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_dropout1),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_mse=runs.sp$metric_val_mse,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_mse=mean(metric_val_mse),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_mse,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
########################Optimal hyperparameters##################
 Min=min(Hyperpar_Opt$val_mse)
 pos_opt=which(Hyperpar_Opt$val_mse==Min)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values##############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
 model_Sec %>% compile(
 loss = "mean_squared_error",
 optimizer = optimizer_adam(lr=lr_O),
 metrics = c("mean_squared_error"))
 ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ################Prediction of testing set #########################
 Yhat=model_Sec%>% predict(X_tst)
 y_p=Yhat
 y_p_tst=as.numeric(y_p)
 y_tst=y[tst_set]
 MSE=mean((y_tst-y_p_tst)^2)
 MSE
 ###########Saving the predictions of each outer testing set##########
 results<-rbind(results, data.frame(Partition=o,MSE_Env=MSE))
 cat("CV=",o,"\n")
}
####Average prediction performance
MSE_global=mean(results$MSE_Env)
MSE_global
```

=== 附录 2

带 dropout 的五折 CV 的 MaizeToy 示例。

```
rm(list=ls())
library(lsa)
library(keras)
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
options(bitmapType='cairo')
################Set seed for reproducible results###################
use_session_with_seed(45)
#####################Loading the MaizeToy data sets#################
data("MaizeToy")
head(phenoMaizeToy)
###################Ordering the data ##############################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,8)
#####################Design matrices##############################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*%LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
###############Selecting the response variable#####################
Y <- as.matrix(phenoMaizeToy[, -c(1, 2)])
#########Training–testing sets using the BMTME package###############
pheno <- data.frame(GID = phenoMaizeToy[, 1], Env = phenoMaizeToy[, 2],
  Response = phenoMaizeToy[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
################Function for averaging the predictions##############
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
################Final X and y for fitting the model###################
y=(phenoMaizeToy[, 3])
X=cbind(Z.E,Z.G)
Drop_per=c(0,0.05,0.15,0.25,0.35)
Final_results=data.frame()
for (e in 1:5){
 #e=1
 ############Outer cross-validation#######################
 digits=4
 Names_Traits=colnames(Y)
 results=data.frame()
 t=1
 for (o in 1:5){
 #o=1
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=(y[-tst_set])
 y_tst=(y[tst_set])
 ################Inner cross-validation###########################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 #i=1
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
 #########Using the tuning_fun function for tuning hyperparameters#####
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00.R",flags=list(dropout1= Drop_per[e],
    units = c(33,67),
    activation1=("relu"),
    batchsize1=c(28,56),
    Epoch1=c(1000),
    learning_rate=c(0.001,0.01),
    val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
 ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_batchsize1,runs.sp$flag_learning_rate),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_mse=runs.sp$metric_val_mse,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_mse=mean(metric_val_mse),
 dropout1=mean(flag_dropout1),
 units=mean(flag_units),
 batchsize1=mean(flag_batchsize1),
 learning_rate=mean(flag_learning_rate),
 epochs=mean( epochs_completed)) %>%
 select(grid_length,val_mse,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
 ############Optimal hyperparameters############
 Min=min(Hyperpar_Opt$val_mse)
 pos_opt=which(Hyperpar_Opt$val_mse==Min)
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 pos_opt=pos_opt[1]
 #####Selecting the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 #############Refitting the model with the optimal values############
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
 model_Sec %>% compile(
 loss = "mean_squared_error",
 optimizer = optimizer_adam(lr=lr_O),
 metrics = c("mean_squared_error"))
 ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ####Prediction of testing set ##########################
 Yhat=model_Sec%>% predict(X_tst)
 y_p=Yhat
 y_p_tst=as.numeric(y_p)
 ###########Saving the predictions of each outer testing set#################
 results<-rbind(results, data.frame(Position=tst_set,
  Environment=CrossV$Environments[tst_set],
  Partition=o,
  Units=Units_O,
  Epochs=Epoch_O,
  Observed=round(y[tst_set], digits), #$response, digits),
  Predicted=round(y_p_tst, digits),
  Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
 }
 results
 #############Average of prediction performance#####################
 Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
 Pred_Summary
 Final_results=rbind(Final_results,data.frame(Pred_Summary))
}
Final_results
write.csv(Final_results, file="Example5_AppendixA2_modified_Table11.2.csv")
```

=== 附录 3

具有四个隐藏层的标志。

```
####a) Declaring the flags for hyperparameters
FLAGS = flags(
 flag_numeric("dropout1", 0.05),
 flag_integer("units",33),
 flag_string("activation1", "relu"),
 flag_integer("batchsize1",56),
 flag_integer("Epoch1",1000),
 flag_numeric("learning_rate", 0.001),
 flag_numeric("val_split",0.2))
####b) Defining the DNN model
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1, input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units =FLAGS$units, activation =FLAGS$activation1) %>%
 layer_dropout(rate=FLAGS$dropout1) %>%
 layer_dense(units=1, activation =”linear”)
#####c) Compiling the DNN model
model %>% compile(
 loss = "mse",
 optimizer =optimizer_adam(lr=FLAGS$learning_rate),
 metrics = c("mse"))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
###########d) Fitting the DNN model#################
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =FLAGS$Epoch1, batch_size =FLAGS$batchsize1,
 shuffled=F,
 validation_split =FLAGS$val_split,
 verbose=0,callbacks = list(early_stop,print_dot_callback))
```

=== 附录 4

不含 G × E 互作项且具有四个隐藏层的 MaizeToy 示例,采用五外层折 CV 和五内部折 CV。

```
rm(list=ls())
library(lsa)
library(keras)
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
library(tfruns)
library(tfestimators) # provides grid search & model training interface
##########Set seed for reproducible results###################
use_session_with_seed(45)
#################Loading the MaizeToy data sets###############
data("MaizeToy")
head(phenoMaizeToy)
#################Ordering the data ################################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,8)
####################Design matrices###############################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*%LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
############Selecting the response variable#######################
Y <- as.matrix(phenoMaizeToy[, -c(1, 2)])
####Training–testing sets using the BMTME package###############
pheno <- data.frame(GID = phenoMaizeToy[, 1], Env = phenoMaizeToy[, 2],
  Response = phenoMaizeToy[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
################Function for averaging the predictions############
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
################Final X and y for fitting the model###################
y=(phenoMaizeToy[, 3])
X=cbind(Z.E,Z.G)
#####################Outer sross-validation#######################
digits=4
Names_Traits=colnames(Y)
results=data.frame()
t=1
for (o in 1:5){
 #o=1
 tst_set=CrossV$CrossValidation_list[[o]]
 X_trn=(X[-tst_set,])
 X_tst=(X[tst_set,])
 y_trn=(y[-tst_set])
 y_tst=(y[tst_set])
 ###################Inner cross-validation########################
 nCVI=5 ####Number of folds for inner CV
 Hyperpar=data.frame()
 for (i in 1:nCVI){
 #i=1
 Sam_per=sample(1:nrow(X_trn),nrow(X_trn))
 X_trII=X_trn[Sam_per,]
 y_trII=y_trn[Sam_per]
 #########Using the tuning_fun function for tuning hyperparameters#####
 runs.sp<-tuning_run("Code_Tuning_With_Flags_00_4HL.R",flags=list(dropout1= c(0,0.05,0.1),
   units = c(33,67),
   activation1=("relu"),
   batchsize1=c(28,56),
   Epoch1=c(1000),
   learning_rate=c(0.001),
   val_split=c(0.2)),sample=1,confirm =FALSE,echo =F)
 ###### Ordering in the same way all grids
 runs.sp=runs.sp[order(runs.sp$flag_units,runs.sp$flag_dropout1,runs.sp$flag_batchsize1),]
 runs.sp$grid_length=1:nrow(runs.sp)
 Parameters=data.frame(grid_length=runs.sp$grid_length,
  metric_val_mse=runs.sp$metric_val_mse,flag_dropout1=runs.sp$flag_dropout1,
  flag_units=runs.sp$flag_units, flag_batchsize1=runs.sp$flag_batchsize1,
  epochs_completed=runs.sp$epochs_completed,
  flag_learning_rate=runs.sp$flag_learning_rate,
  flag_activation1=runs.sp$flag_activation1)
 Hyperpar=rbind(Hyperpar,data.frame(Parameters))
 }
 Hyperpar %>%
 group_by(grid_length) %>%
 summarise(val_mse=mean(metric_val_mse),
  dropout1=mean(flag_dropout1),
  units=mean(flag_units),
  batchsize1=mean(flag_batchsize1),
  learning_rate=mean(flag_learning_rate),
  epochs=mean( epochs_completed)) %>%
 select(grid_length,val_mse,dropout1,units,batchsize1,learning_rate, epochs) %>%
 mutate_if(is.numeric, funs(round(., 3))) %>%
 as.data.frame() -> Hyperpar_Opt
 ############Optimal hyperparameters############
 Min=min(Hyperpar_Opt$val_mse)
 pos_opt=which(Hyperpar_Opt$val_mse==Min)
 pos_opt=pos_opt[1]
 Optimal_Hyper=Hyperpar_Opt[pos_opt,]
 #####Selecting the best hyperparameters
 Drop_O=Optimal_Hyper$dropout1
 Epoch_O=round(Optimal_Hyper$epochs,0)
 Units_O=round(Optimal_Hyper$units,0)
 activation_O=unique(Hyperpar$flag_activation1)
 batchsize_O=round(Optimal_Hyper$batchsize1,0)
 lr_O=Optimal_Hyper$learning_rate
 print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")})
 ###########Refitting the model with the optimal values################
 model_Sec<-keras_model_sequential()
 model_Sec %>%
 layer_dense(units =Units_O , activation =activation_O, input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =Units_O , activation =activation_O) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
 model_Sec %>% compile(
 loss = "mean_squared_error",
 optimizer = optimizer_adam(),
 metrics = c("mean_squared_error"))
 ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =batchsize_O, #####validation_split=0.2,early_stop,
 verbose=0,callbacks=list(print_dot_callback))
 ################Prediction of testing set #########################
 Yhat=model_Sec%>% predict(X_tst)
 y_p=Yhat
 y_p_tst=as.numeric(y_p)
 ###########Saving the predicctions of each outer testing set#################
 results<-rbind(results, data.frame(Position=tst_set,
   Environment=CrossV$Environments[tst_set],
   Partition=o,
   Units=Units_O,
   Epochs=Epoch_O,
   Observed=round(y[tst_set], digits), #$response, digits),
   Predicted=round(y_p_tst, digits),
   Trait=Names_Traits[t]))
 cat("CV=",o,"\n")
}
results
#############Average of prediction performance#####################
Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
Pred_Summary
```

=== 附录 5

仅含一个内部 CV 的五折 CV MaizeToy 示例。

```
rm(list=ls())
library(lsa)
library(keras)
library(BMTME)
library(plyr)
library(tidyr)
library(dplyr)
################Set seed for reproducible results###################
use_session_with_seed(45)
####################Loading the MaizeToy data sets##################
data("MaizeToy")
head(phenoMaizeToy)
#################Ordering the data ################################
phenoMaizeToy<-(phenoMaizeToy[order(phenoMaizeToy$Env,phenoMaizeToy$Line),])
rownames(phenoMaizeToy)=1:nrow(phenoMaizeToy)
head(phenoMaizeToy,8)
####################Design matrices###############################
LG <- cholesky(genoMaizeToy)
ZG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line))
Z.G <- ZG %*%LG
Z.E <- model.matrix(~0 + as.factor(phenoMaizeToy$Env))
ZEG <- model.matrix(~0 + as.factor(phenoMaizeToy$Line):as.factor(phenoMaizeToy$Env))
G2 <- kronecker(diag(length(unique(phenoMaizeToy$Env))), data.matrix(genoMaizeToy))
LG2 <- cholesky(G2)
Z.EG <- ZEG %*% LG2
###############Selecting the response variable#####################
Y <- as.matrix(phenoMaizeToy[, -c(1, 2)])
##########Training–testing sets using the BMTME package##############
pheno <- data.frame(GID = phenoMaizeToy[, 1], Env = phenoMaizeToy[, 2],
  Response = phenoMaizeToy[, 3])
CrossV <- CV.KFold(pheno, DataSetID = 'GID', K = 5, set_seed = 123)
###############Grid of hyperparameters#############################
Stage <- expand.grid(units_M =seq(33,67,33),epochs_M=1000, Dropout=c(0.0,0.05,0.15, 0.25, 0.35))
################Function for averaging the predictions############
summary.BMTMECV <- function(results, information = 'compact', digits = 4, ...) {
 results %>%
 group_by(Environment, Trait, Partition) %>%
 summarise(MSE = mean((Predicted-Observed)^2),
  MAAPE = mean(atan(abs(Observed-Predicted)/abs(Observed)))) %>%
 select(Environment, Trait, Partition, MSE, MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> presum
 presum %>% group_by(Environment, Trait) %>%
 summarise(SE_MAAPE = sd(MAAPE, na.rm = T)/sqrt(n()), MAAPE = mean(MAAPE, na.rm = T),
  SE_MSE = sd(MSE, na.rm = T)/sqrt(n()), MSE = mean(MSE, na.rm = T)) %>%
 select(Environment, Trait, MSE, SE_MSE, MAAPE, SE_MAAPE) %>%
 mutate_if(is.numeric, funs(round(., digits))) %>%
 as.data.frame() -> finalSum
 out <- switch(information,
 compact = finalSum,
 complete = presum,
 extended = {
 finalSum$Partition <- 'All'
 presum$Partition <- as.character(presum$Partition)
 presum$SE_MSE <- NA
 presum$SE_MAAPE <- NA
 rbind(presum, finalSum)
 }
 )
 return(out)
}
################Final X and y for fitting the model###################
y=(phenoMaizeToy[, 3])
X=cbind(Z.E,Z.G)
#####################Outer cross-validation#######################
digits=4
Names_Traits=colnames(Y)
results=data.frame()
t=1
for (o in 1:5){
tst_set=CrossV$CrossValidation_list[[o]]
X_trn=(X[-tst_set,])
X_tst=(X[tst_set,])
y_trn=(y[-tst_set])
y_tst=(y[tst_set])
nCVI=1 ####Number of folds for inner CV
i=1
############Matrices for saving the output of inner CV################
Tab_pred_MSE=matrix(NA,ncol=length(Stage[,1]), nrow= nCVI)
Tab_pred_Epoch=matrix(NA,ncol=length(Stage[,1]), nrow= nCVI)
Tab_pred_Units=matrix(NA,ncol=length(Stage[,1]), nrow= nCVI)
Tab_pred_Drop=matrix(NA,ncol=length(Stage[,1]), nrow= nCVI)
X_trI=X_trn
y_trI=y_trn
for (stage in seq_len(dim(Stage)[1])) {
 X_trII=X_trI
 y_trII=y_trI
 units_M <- Stage[stage, 1]
 epochs_M <- Stage[stage, 2]
 Drop_per= Stage[stage, 3]
build_model<-function() {
model <- keras_model_sequential()
model %>%
 layer_dense(units =units_M, activation = "relu", input_shape = c(dim(X_trII)[2])) %>%
 layer_dropout(rate=Drop_per) %>%
 layer_dense(units=1)
model %>% compile(
 loss = "mse",
 optimizer =optimizer_adam(),
 metrics = c("mse"))
model}
model<-build_model()
model %>% summary()
print_dot_callback <- callback_lambda(
 on_epoch_end = function(epoch, logs) {
 if (epoch %% 20 == 0) cat("\n")
 cat(".")
 })
#################Fitting the model with early stopping#############
early_stop <- callback_early_stopping(monitor = "val_loss",mode='min',patience =50)
##############Fit of the model for each values of the grid#############
model_Final<-build_model()
model_fit_Final<-model_Final %>% fit(
 X_trII, y_trII,
 epochs =epochs_M, batch_size =72,
 ###shuffled=F,
 validation_split = 0.2,
 verbose=0,callbacks = list(early_stop, print_dot_callback))
##############Saving the output of each hyperparameter###############
No.Epoch_Min=length(model_fit_Final$metrics$val_mse)
Min_MSE=model_fit_Final$metrics$val_mean_squared_error[No.Epoch_Min]
Tab_pred_MSE[i,stage]=Min_MSE
Tab_pred_Units[i,stage]=units_M
Tab_pred_Epoch[i,stage]=No.Epoch_Min[1]
Tab_pred_Drop[i,stage]=Drop_per
}
#################Selecting the optimal hyperparameters#############
Median_MSE_Inner=apply(Tab_pred_MSE,2,median)
Units_Inner=apply(Tab_pred_Units,2,max)
Drop_Inner=apply(Tab_pred_Drop,2,max)
Epoch_Inner=apply(Tab_pred_Epoch,2,median)
Pos_Min_MSE=which(Median_MSE_Inner==min(Median_MSE_Inner))
Units_O=Units_Inner[Pos_Min_MSE]
Epoch_O= Epoch_Inner[Pos_Min_MSE]
Drop_O= Drop_Inner[Pos_Min_MSE]
##############Refitting the model with the optimal values#############
model_Sec<-keras_model_sequential()
model_Sec %>%
 layer_dense(units =Units_O , activation ="relu", input_shape = c(dim(X_trn)[2])) %>%
 layer_dropout(rate =Drop_O) %>%
 layer_dense(units =1)
model_Sec %>% compile(
 loss = "mean_squared_error",
 optimizer = optimizer_adam(),
 metrics = c("mean_squared_error"))
ModelFited <-model_Sec %>% fit(
 X_trn, y_trn,
 epochs=Epoch_O, batch_size =30,
 ####### validation_split=0.2,early_stop,
 verbose=0, callbacks=list(print_dot_callback))
################Prediction of testing set ##########################
Yhat=model_Sec %>% predict(X_tst)
y_p=Yhat
y_p_tst=as.numeric(y_p)
#########Saving the predicctions of each outer testing set###########
results<-rbind(results, data.frame(Position=tst_set,
   Environment=CrossV$Environments[tst_set],
   Partition=o,
   Units=Units_O,
   Epochs=Epoch_O,
   Drop_Out=Drop_O,
   Observed=round(y[tst_set], digits), #$response, digits),
   Predicted=round(y_p_tst, digits),
   Trait=Names_Traits[t]))
cat("CV=",o,"\n")
}
results
#############Average of prediction performance#####################
Pred_Summary=summary.BMTMECV(results=results, information = 'compact', digits = 4)
Pred_Summary
```

#heading(level: 2, outlined: false, bookmarked: true)[参考文献]
#refblock(
  [\[1\]], [Allaire JJ (2018) Tfruns: training run tools for ‘tensorflow’. https://CRAN.R-project.org/package=tfruns],
  [\[2\]], [Allaire JJ, Chollet F (2019) Keras: R interface to Keras. https://CRAN.R-project.org/package=keras],
  [\[3\]], [Baysolow II T (2017) Introduction to deep learning using R. A step-by step guide to learning and implementing Deep learning models using R. Apress],
  [\[4\]], [Chollet F, Allaire JJ (2017) Deep learning with R. Manning Publications, Manning Early Access Program (MEA), 1st edn],
  [\[5\]], [Cybenko G (1989) Approximations by superpositions of sigmoidal functions. Math Control Signal Syst 2:303–314],
  [\[6\]], [Géron A (2019) Hands-on machine learning with Scikit-Learn, Keras, and TensorFlow. Concepts, tools, and techniques to build intelligent systems. O’Reilly Media, Inc., California],
  [\[7\]], [Hecht-Nielsen R (1987) Counterpropagation networks. Appl Opt 26:4979–4984],
  [\[8\]], [Lantz B (2015) Machine learning with R, 2nd edn. Packt Publishing Ltd, Birmingham],
  [\[9\]], [Lippmann R (1987) An introduction to computing with neural nets. IEEE ASSP Mag 4(2):4–22],
  [\[10\]], [Patterson J, Gibson A (2017) Deep learning: a practitioner’s approach. O’Reilly Media],
  [\[11\]], [Samarasinghe S (2007) Neural networks for applied sciences and engineering. From fundamentals to complex pattern recognition. Auerbach Publications, Taylor & Francis Group, Boca Raton, New York],
)

