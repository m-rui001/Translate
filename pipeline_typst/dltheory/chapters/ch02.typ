= 神经网络
<ch:NN>
#block[
每当有人问：“感知机今天表现如何？”我常忍不住回答：“很好，谢谢，那中子和电子表现如何？”

Frank Rosenblatt，感知机的发明者，也是 Perceptron 的发明者 \[6\]。

]
数学课程结束后，我们转向深度学习的入门概述。

在 @sec:MLP_intro 中，我们介绍神经网络架构的基本组件——神经元、激活、偏置、权重和层——以定义#emph[多层感知机]（MLP），这是一种由这些基本组件迭代组合而成的简单模型。由于所有深层网络按定义都是由许多结构相同的层迭代组合而成，MLP 将在全书中扮演原型网络架构的角色，用以说明深度学习原理。这类神经网络模型足够丰富，能捕捉深度学习理论的所有本质方面，同时又足够简单，以保持本书的教学焦点。尽管如此，我们也会简要评论如何为其他网络架构建立有效理论。

在 @sec:activations 中，我们列出实践中常用的一些激活函数。

最后，我们在 @sec:MLP_distribution 中讨论 MLP 如何初始化。这里我们作一个关键的概念转变：不再把权重和偏置看作随机变量，而是考虑它们在神经活动和网络输出上诱导出的分布。我们在这里推导的表达式，将为我们在 @ch:ngp 中开始发展一般激活函数 MLP 的有效理论时提供自然起点。

== 函数逼近
<sec:MLP_intro>
#emph[人工神经网络]这一主题有着悠久历史，它作为认知科学和受神经科学启发的人工智能而发展。#footnote[#emph[人工神经元]由 McCulloch 和 Pitts 于 1943 年发明 \[7\]，作为#emph[生物神经元]的模型。他们的神经元本质上是一个带偏置的感知机，但没有可学习的权重。带可学习权重的感知机模型由 Rosenblatt 于 1958 年发明 \[8\]。在人们意识到图形处理器（GPU）非常适合训练和运行神经网络所需的并行计算之后，深度学习才在 2012 年真正崭露头角 \[9\]。] 这里，我们的起点将是讨论函数 $f \( x \)$。

有些函数非常简单，容易用初等运算——加、减、乘、除——来描述。例如，考虑恒等函数 $f \( x \) = x$ 或指数函数 $f \( x \) = e^x$。前者是平凡的定义，不涉及任何运算。后者是一个特殊函数，可以用许多方式定义，比如通过它的泰勒级数

$ e^x equiv sum_(k = 0)^oo frac(x^k, k !) thin . $<eq:exponential-Taylor-expansion>

这个定义用加、乘、除这些初等运算构造指数函数：分子 $x^k$ 表示变量 $x$ 重复相乘 $k$ 次，分母中的阶乘 $k !$ 表示整数重复相乘 $k ! = 1 times 2 times dots.h.c times \( k - 1 \) times k$。虽然这个指数函数的描述涉及无穷多项之和，但用这些简单运算计算该函数的实际指令 @eq:exponential-Taylor-expansion 非常紧凑，只占大约七分之一行；而且对许多用途而言，只取级数中前几项就能得到 $e^x$ 的有用近似。

有些函数非常复杂，用初等运算对它们的描述不太可能塞进任何印刷书籍的篇幅里。例如，设想一个函数 $f \( x \)$，它以图像 $x_i$——表示为与黑白像素图像对应的数字向量——作为输入；如果图像 $x_i$ 描绘的是猫，就输出 $1$，否则输出 $0$。虽然这样的分类函数应当存在，因为人类能认出猫的图像，但如何用加法和乘法这类简单运算描述这个函数，却一点也不清楚。#strong[人工智能]（AI）这门学科主要关心的正是这类函数：人类容易计算，却难以用初等运算描述。

表示这类难以描述的函数所需的概念飞跃，是从一个灵活的#emph[函数集合] ${f \( x \; theta \)}$ 开始，它由简单组件构造，并由可调#strong[模型参数]向量 $theta_mu$ 参数化。然后我们尝试明智地调节这些模型参数 $theta_mu$，以逼近原来的复杂函数，使得 $f \( x \; theta^star.op \) approx f \( x \)$。函数集合 ${f \( x \; theta \)}$ 的描述以及模型参数 $theta_mu^star.op$ 的设置，就作为目标函数 $f \( x \)$ 的有用近似描述。这叫作#strong[函数逼近]，而调节模型参数 $theta_mu$ 的过程叫作#strong[学习算法]。

更具体地说，让我们把函数 $f \( x \)$ 的输入集合表示为 $n_0$ 维向量组成的集合 $cal(D)$：

$ cal(D) = {x_(i \; alpha)}_(alpha = 1 \, dots.h \, N_(cal(D))) thin \, $

称为#strong[输入数据]。这里，#strong[样本指标] $alpha$ 标记数据集中 $N_(cal(D))$ 个元素里的每个样本，向量指标 $i = 1 \, dots.h \, n_0$ 标记输入向量的分量。在上面那个启发性例子中，每个数字 $x_(i \; alpha)$ 指数据集中第 $alpha$ 张图像的第 $i$ 个像素；数据集 $cal(D)$ 共有 $N_(cal(D))$ 张图像，每张图像都可能画着猫，也可能没有。通过调节模型参数 $theta_mu$，使函数 $f \( x \; theta^star.op \)$ 对尽可能多的输入数据输出正确答案，我们就可以尝试以一种不再无法描述的方式逼近那个难以捉摸的“是猫与否”函数。用数据集 $cal(D)$ #emph[训练]这类函数——而不是#emph[编程]它们——的整体思想叫作#strong[机器学习]，与传统的冯·诺依曼数字计算机模型形成对照。

虽然任何参数化函数集合都可用于函数逼近，#footnote[例如，考虑高斯函数之和，其中每个高斯的均值和方差扮演可调参数的角色。] 但我们的重点将放在一组最初由简化大脑模型导出的可组合函数上。这类函数最初被称为#strong[人工神经网络]，现在则简称#strong[神经网络]。#strong[深度学习]是机器学习的一个分支，它使用神经网络作为函数逼近器，特别强调堆叠#emph[许多层]结构相似的组件。让我们更详细地看看这如何运作。

神经网络最基本的组件是#strong[神经元]。人工神经元大致受生物神经元行为启发，本质上由两个简单操作组成：

- 神经元的#strong[预激活] $z_i$ 是输入信号 $s_j$ 的线性聚合，每个信号由 $W_(i j)$ 加权并由 $b_i$ 偏置：

  $ z_i \( s \) = b_i + sum_(j = 1)^(n_("输入")) W_(i j) thin s_j thin quad "对" quad i = 1 \, dots.h \, n_("输出") thin . $<eq:preactivation>

- 然后每个神经元根据加权并偏置后的证据——即根据预激活 $z_i$ 的值——#emph[发放]或不发放，并产生一个#strong[激活]

  $ sigma_i equiv sigma #h(-0.17em) (z_i) thin . $

  标量值函数 $sigma \( z \)$ 称为#strong[激活函数]，它独立作用于预激活向量的每个分量。

合在一起，这 $n_("输出")$ 个神经元构成一个#strong[层]，它接受 $n_("输入")$ 维信号向量 $s_j$，输出 $n_("输出")$ 维激活向量 $sigma_i$。用这种集体视角，一层由#strong[偏置]向量 $b_i$ 和#strong[权重]矩阵 $W_(i j)$ 参数化，其中 $i = 1 \, dots.h \, n_("输出")$、$j = 1 \, dots.h \, n_("输入")$，再加上一个固定的激活函数 $sigma \( z \)$。

有了这些组件，我们可以通过把许多神经元组织成一层，再迭代地堆叠许多这样的层来构造越来越灵活的函数集合，使得一层中神经元的输出激活成为另一层神经元的输入信号。神经元的组织方式及其连接模式称为神经网络#strong[架构]。基于这种堆叠许多神经元层原理的典型神经网络架构叫作#strong[多层感知机]（MLP）。#footnote[这里，“感知机”这个名字继承自 Rosenblatt 的感知机架构 \[8\]，后者最初被设想用来模拟#emph[人类知觉]。“感知机”这个名字也用来指最初的阶跃函数激活函数，参见 @sec:activations 的第一项。]

激活函数通常选为非线性函数，以增加神经网络函数 $f \( x \; theta \)$ 的表达能力。最简单——也是历史上最早——的激活函数要么发放，要么不发放：当 $z gt.eq 0$ 时取 $sigma \( z \) = 1$，当 $z < 0$ 时取 $sigma \( z \) = 0$。换句话说，每个神经元发放当且仅当加权累积证据 $sum_j W_(i j) thin x_j$ 超过发放阈值 $- b_i$。更一般地，激活函数不必是二值的，可以把证据的强度纳入输出。在 @sec:activations 中，我们将描述深度学习中许多常用的激活函数。

#figure([#block[
  #box(image("../images/mlp.pdf"))
  ]],
  caption: [
    #strong[左：] 一个示例多层感知机（MLP）架构的神经元与连接示意。这个 MLP 有 $L = 4$ 层，定义了一组函数 $f \( x \; theta \)$，输入维数为 $n_0 = 4$，输出维数为 $n_4 = 1$。三个隐藏层各有五个神经元 $n_1 \, n_2 \, n_3 = 5$，意味着总共有 $P = 91$ 个模型参数。描述神经元之间连接的图是一个#emph[有向无环图]，意味着信号只沿一个方向传播，不会在网络内部回环。因此，MLP 有时也称为#emph[前馈]网络。#strong[右：] 每个神经元的详细结构，它 #emph[（i）] 把偏置与加权信号相加得到预激活，#emph[（ii）] 由预激活生成激活，#emph[（iii）] 再把激活乘以下一层的权重。
  ]
)
<fig:ff-example>

MLP 由下面的迭代方程递归定义：

$  & z_i^(\( 1 \)) \( x_alpha \) equiv b_i^(\( 1 \)) + sum_(j = 1)^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha) thin \, quad "对" quad i = 1 \, dots.h \, n_1 thin \, thin\
 & z_i^(\( ell + 1 \)) \( x_alpha \) equiv b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma #h(-0.17em) (z_j^(\( ell \)) \( x_alpha \)) thin \, quad "对" quad i = 1 \, dots.h \, n_(ell + 1) thin \; med ell = 1 \, dots.h \, L - 1 thin \, $<eq:mlp-definition>

它描述一个具有 $L$ 层神经元的网络，其中每层 $ell$ 由 $n_ell$ 个神经元组成。#footnote[MLP 更现代的名称是#emph[全连接网络]（FCN），强调第 $ell$ 层的每个神经元都与第 $ell + 1$ 层的每个神经元相连，正如 @fig:ff-example 所清楚显示的。这种稠密连接模式在架构所需参数数量方面计算昂贵，应与本节末尾描述的更稀疏架构形成对照。为了强调网络的#emph[深层性]而非连接的#emph[稠密性]，本书中我们将主要使用“#emph[多层]感知机”这个名称，而不是“#emph[全连接]网络”。] 我们在@fig:ff-example 中画出了一个示例 MLP 架构。层数 $L$ 定义网络的#strong[深度]，各层不同的神经元数 $n_(ell = 1 \, dots.h \, L - 1)$ 定义各层的#strong[宽度]。深度和隐藏层宽度是可变的#strong[架构超参数]，它们定义网络的形状；而 $n_0$ 和 $n_L$ 的值分别由函数逼近任务的输入和输出维数设定。特别地，网络计算出的最后一层预激活

$ f #h(-0.17em) (x \; theta) = z^(\( L \)) \( x \) \, $

充当函数逼近器，其模型参数 $theta_mu$ 是所有层的偏置和权重的并集。有时把这一模型参数集合看成显式向量 $theta_mu$ 会很方便，其分量涵盖所有模型参数。此时，$theta_mu$ 的维数，也就是模型参数的总数，为

$ P = sum_(ell = 1)^L (n_ell + n_ell n_(ell - 1)) thin \, $

它随网络宽度二次增长，随深度线性增长。

中间层 $ell = 1 \, dots.h \, L - 1$ 称为#strong[隐藏层]，因为这些层神经元的预激活和激活不是网络输出的一部分。一方面，变量 $z^(\( ell \)) \( x \)$（$ell < L$）只是为构造越来越灵活的函数集合而引入的临时变量，其表达能力足以有机会逼近难以描述的函数。另一方面，类比于物理大脑，人们认为这些变量编码了关于神经网络#emph[如何]进行逼近的有用信息；例如，某个特定神经元可能在识别出尾巴、胡须或代表毛发的模式时发放——这些都可能是有用的#emph[特征]，用于判断图像中是否有猫。

超越 MLP，神经网络架构的选择常常由我们试图逼近的函数的性质所驱动。例如，当数据集 $cal(D)$ 的性质已知且被清楚表达时，可以用来把#strong[归纳偏置]构建到架构中，使所得函数集合能更好地表示底层函数。#footnote[我们将在 @ch:bayesian-inference、@ch:features 和尾声 @epi:overparameterization 中从各种不同视角讨论 MLP 的归纳偏置。] 让我们看几个例子。

- 对于#strong[计算机视觉]（CV）应用，使用#strong[卷积神经网络]（CNN）或卷积网络 \[10, 11, 12, 13, 9\]，以利用图像中的信息按空间局部方式组织、常常满足#emph[平移不变性]这一事实。#footnote[对二维卷积层，MLP 的迭代方程 @eq:mlp-definition 被替换为

  $ z_(i \, \( c \, d \))^(\( ell + 1 \)) \( x_alpha \) equiv b_i^(\( ell + 1 \)) + sum_(j = 1)^(n_ell) sum_(c' = - k)^k sum_(d' = - k)^k W_(i j)^(\( ell + 1 \)) sigma #h(-0.17em) (z_(j \, \( c + c' \, d + d' \))^(\( ell \)) \( x_alpha \)) thin \, $<eq:conv-layer>

  其中在 $z_(i \, \( c \, d \))^(\( ell \))$ 中，第一个指标 $i$ 是辅助#emph[通道]指标，配对指标 $\( c \, d \)$ 是二维空间指标，数字 $k$ 是每层的固定常数，决定卷积窗口的大小。特别地，相同权重被用于输入的不同空间位置，这强化了图像数据往往平移不变的归纳偏置。换句话说，一只猫无论出现在图像何处都还是猫。在撰写本书时，卷积层是许多现代深度学习架构必不可少的部分，但未来情况可能会改变。请#emph[注意]。]

- 对于#strong[自然语言处理]（NLP）应用，#strong[Transformer] 架构（尚无缩写）用于处理序列输入——例如一段文本或编码蛋白质的氨基酸序列——其方式鼓励序列中任意元素之间发展出关联 \[14\]。模型的这一性质被恰当地称为#emph[注意力]。

这些归纳偏置的一个重要性质是，它们会在权重之间诱导约束或关系。例如，我们可以把卷积层看成一种特殊类型的 MLP 层：许多权重被设为零，其余权重的值进一步在若干不同神经元之间共享。这一性质称为#emph[权重绑定]。这意味着卷积层实际上属于可用 MLP 层描述的函数类，但除非显式施加约束，否则通过训练很不可能找到它们。只要空间局部性和平移不变性的归纳偏置有充分依据，卷积层就通过大幅削减需要训练和存储的权重数量而具有明显的计算优势。

无论这些具体归纳偏置如何嵌入现代深度学习所用的神经网络架构，所有架构的共同主线都是：把神经组件组织成许多迭代层，从而构造灵活的函数集合。MLP 是依赖这种堆叠思想的最简单神经网络架构，因此为#strong[深度学习有效理论]提供了一个#emph[最小模型]。具体来说，我们期望：（#emph[a]）我们揭示的#emph[深度学习理论原理]是普遍的，适用于基于堆叠多层神经组件思想的大量架构；（#emph[b]）所得的有效理论形式体系可以按需特化到感兴趣的特定架构，本书可作为如何构建此类理论的指南。特别地，在我们的形式体系中研究其他架构，只需在适当位置替换 MLP 迭代方程 @eq:mlp-definition——例如替换为卷积层迭代方程 @eq:conv-layer。当我们在 @ch:ngp 开始构建有效理论时，会指出在何处作这类替换。

最后，在附录 @app:residual 中，我们将研究带#emph[残差连接]的神经网络，即#strong[残差网络]。这些架构经过特殊修改，以支持训练越来越深的网络。在该附录最后一节中，我们还将解释如何把有效理论方法推广到#emph[一般]残差网络，包括#emph[残差卷积网络]即#strong[ResNet]以及#emph[Transformer] 架构。

== 激活函数
<sec:activations>
#figure([#block[
  #box(image("../images/activations.pdf"))
  ]],
  caption: [
    常用的激活函数 $sigma \( z \)$。网格单位对预激活 $z$ 和激活 $sigma$ 均为 1。（$mono("leaky ReLU")$ 未画出。）
  ]
)
<fig:activations>

本节讨论一些最常见的激活函数。这份清单并不穷尽，所以希望你不会觉得这一节令人精疲力竭。为了便于你查看，我们在@fig:activations 中把所有激活函数画在一起。在 @ch:eft-mlp 中，我们将用有效理论评估这些激活函数在让输入信号有效通过深度网络方面的相对有用性。

==== 感知机
<perceptron>
$mono("感知机")$ 是最初的激活函数 \[7\]。它就是一个阶跃函数

$ sigma \( z \) = cases(delim: "{", 1 thin \, & z gt.eq 0 thin \,, 0 thin \, & z < 0 thin \,) $

对应计算机科学家对简单性的理解：神经元要么#emph[发放]并输出 $1$，要么#emph[不发放]并输出 $0$。#footnote[或者，也可以平移和缩放 $mono("感知机")$，使得 $sigma \( z \) = upright("sign") \( z \)$。]

尽管逻辑上简单，结果证明这是个糟糕选择。正如我们将看到的，为了既有效地让信号通过网络（@ch:eft-mlp 和 @ch:eft-ntk），又训练网络（@ch:NTHb），传播关于预激活 $z$ 的多于一个比特的信息是有帮助的。$mono("感知机")$ 具有历史意义，但从不用于深度神经网络。

==== Sigmoid
<sigmoid>
$mono("sigmoid")$ 激活函数是逻辑函数

$ sigma \( z \) = frac(1, 1 + e^(- z)) = 1 / 2 + 1 / 2 tanh #h(-0.17em) (z / 2) thin \, $<eq:sigmoid>

它是 $mono("感知机")$ 的平滑版本。它不仅是连续的，而且保留了预激活大小的信息，尽管主要是在 $z = 0$ 附近函数近乎线性的范围内。在此范围之外，$mono("sigmoid")$ 会严重压缩这类信息：当 $z arrow.r oo$ 时它越来越像 $mono("感知机")$，#emph[饱和]为 $sigma \( z \) = 1$；当 $z arrow.r - oo$ 时饱和为 $sigma \( z \) = 0$。

作为从 $\( - oo \, oo \)$ 定义域到值域 $\[ 0 \, 1 \]$ 的映射，$mono("sigmoid")$ 还具有把对数几率转换为概率的自然解释，这是它在机器学习中的主要应用。对深度学习而言，$mono("sigmoid")$ 的可微性对于发展训练含隐藏层神经网络的学习算法——反向传播——至关重要 \[15\]。尽管如此，$mono("sigmoid")$ 激活函数在#emph[深层]神经网络中仍是糟糕选择：正如我们在 @ch:eft-mlp 中看到的，问题源于它不经过原点。

==== Tanh
<tanh>
双曲正切或 $mono("tanh")$ 激活函数

$ sigma \( z \) = tanh \( z \) = frac(e^z - e^(- z), e^z + e^(- z)) = frac(e^(2 z) - 1, e^(2 z) + 1) thin \, $

是经过缩放（激活前后都缩放）和平移的 $mono("sigmoid")$，从 @eq:sigmoid 可以清楚看出这一点。特别重要的是它经过平移，使得 $sigma \( 0 \) = 0$ \[16\]。

除了稍后讨论的 $mono("ReLU")$ 或类 $mono("ReLU")$ 激活函数外，$mono("tanh")$ 大概是最流行的激活函数选择；可以说 $mono("tanh")$ 是最流行的平滑激活函数。作为典型的平滑激活函数，$mono("tanh")$ 在本书中会引起我们相当大的兴趣。

==== Sin
<sin>
$mono("sin")$ 激活函数就是顾名思义：

$ sigma \( z \) = sin \( z \) thin \, $

即三个标准三角函数之一。周期非线性已流行又退流行了很长一段时间，例如参见 \[17\]，尽管它们从未真正获得广泛流行。

==== 尺度不变：linear、ReLU 与 leaky ReLU
<scale-invariant-linear-relu-and-leaky-relu>
尺度不变激活函数是满足

$ sigma \( lambda z \) = lambda sigma \( z \) thin \, $<eq:scale-invariant-def-first>

对任意正缩放 $lambda$ 成立的任意激活函数。我们称这些激活函数为尺度不变的，因为对预激活 $z arrow.r lambda z$ 的任何缩放都可以被激活 $sigma \( z \) arrow.r lambda^(- 1) sigma \( z \)$ 的逆缩放抵消。这一条件被以下且仅被以下#footnote[为了证明这一必要性陈述，先对尺度不变方程 @eq:scale-invariant-def-first 关于 $z$ 求导，得到对任意 $lambda > 0$ 有 $sigma' \( lambda z \) = sigma' \( z \)$。然后注意这迫使 $z > 0$ 时导数为常数 $a_(+)$，而 $z < 0$ 时导数为另一常数 $a_(-)$。最后，为满足 @eq:scale-invariant-def-first，还必须有 $lim_(z arrow.r plus.minus 0) sigma \( z \) = 0$。量子电动力学。]——形如

$ sigma \( z \) = cases(delim: "{", a_(+) z thin \, & z gt.eq 0 thin \,, a_(-) z thin \, & z < 0 thin .) $<eq:scale-invariant-def>

的激活函数满足。尺度不变激活函数类包括 $mono("linear")$（$a_(+) = a_(-) = a$）、整流线性单元即 $mono("ReLU")$（$a_(+) = 1$，$a_(-) = 0$）\[18, 19\]，以及 $mono("leaky ReLU")$（$a_(+) = 1$，$a_(-) = a$）\[20\] 激活函数。$mono("ReLU")$ 是深度神经网络中最流行的激活函数，因此在本书中会引起我们相当大的兴趣。

为了加深对尺度不变性的理解，让我们考虑其他激活函数如何破坏它。例如，考虑 $mono("tanh")$ 激活函数 $sigma \( z \) = tanh \( z \)$。在数学上，$mono("tanh")$ 违反尺度不变性，因为除非 $lambda = 1$，否则 $tanh \( lambda z \) eq.not lambda tanh sigma \( z \)$。特别地，虽然激活函数在小预激活时近似线性，即 $\| z \| lt.double 1$ 时 $tanh \( z \) approx z$，但在大预激活时饱和，即 $\| z \| gt.double 1$ 时 $\| tanh \( z \) \| approx 1$。因此，$mono("tanh")$ 带有一个把两个区域分开的内禀交叉尺度 $\| z \| tilde.op 1$。我们可以在@fig:activations 中直观看到这一点：如果缩小视野，所有非尺度不变激活函数——例如 $mono("感知机")$、$mono("sigmoid")$ 和 $mono("tanh")$——都会显得被压扁，而尺度不变激活函数——例如 $mono("ReLU")$ 和 $mono("linear")$——在任何尺度下看起来都一样。

最后注意，除 aptly-named 的 $mono("linear")$ 激活外，所有尺度不变激活函数都会由于原点 $z = 0$ 处的折点而在网络输入与输出之间产生非线性关系。堆叠许多具有这些非线性激活函数的神经元层会累积非线性，使这类深度神经网络能够表达高度非线性的函数。

==== 类 ReLU：softplus、SWISH 与 GELU
<relu-like-softplus-swish-and-gelu>
尽管 $mono("ReLU")$ 很流行，但它不平滑这一点令人不安。为了纠正这一状况，人们提出了多种平滑化的类 $mono("ReLU")$ 激活函数并获得了半流行地位，下面我们考虑其中三种：

- $mono("softplus")$ 激活函数 \[21\]

  $ sigma \( z \) = log #h(-0.17em) (1 + e^z) thin \, $<eq:softplus>

  对大参数 $z gt.double 1$ 呈线性行为 $sigma \( z \) approx z$，对负参数按指数衰减，当 $z < 0$ 时 $sigma \( z \) approx e^(- \| z \|)$。重要的是，$mono("softplus")$ 不经过原点：$sigma \( 0 \) = log \( 2 \)$。

- $mono("SWISH")$ 激活函数 \[22\] 定义为

  $ sigma \( z \) = frac(z, 1 + e^(- z)) thin \, $

  它是逻辑函数 @eq:sigmoid 乘以预激活 $z$。逻辑函数表现得像一个连续的开关，因此 $mono("SWISH")$ 近似 $mono("ReLU")$；回忆后者定义为离散开关乘以预激活 $z$。特别地，当 $z > 0$ 时，$mono("SWISH")$ 表现为 $sigma \( z \) approx z$；当 $z < 0$ 时，它表现为 $sigma \( z \) approx 0$。此外，乘以 $z$ 确保 $mono("SWISH")$ 经过原点 $sigma \( 0 \) = 0$。

- 高斯误差线性单元（$mono("GELU")$）激活函数 \[23\] 很像 $mono("SWISH")$。它由表达式

  $ sigma \( z \) = [1 / 2 + 1 / 2 upright("erf") #h(-0.17em) (z / sqrt(2))] times z thin \, $

  给出，其中误差函数 $upright("erf") \( z \)$ 为

  $ upright("erf") \( z \) equiv 2 / sqrt(pi) integral_0^z d t thin e^(- t^2) thin \, $

  它是高斯函数的部分积分。特别地，$upright("erf") \( z \)$ 的图像与 $tanh \( z \)$ 的图像非常相似，因此 $mono("GELU")$ 定义中使用的缩放平移版本的图像 $1 / 2 + 1 / 2 upright("erf") (z / sqrt(2))$，与逻辑函数 @eq:sigmoid 的图像非常相似。与 $mono("SWISH")$ 一样，它穿过原点，并且在任一方向上远离 $0$ 时表现得越来越像 $mono("ReLU")$。

在平滑化 $mono("ReLU")$ 的过程中，这三种激活函数都引入了内禀尺度，并违反了尺度不变条件 @eq:scale-invariant-def-first。

== 系综
<sec:MLP_distribution>
正如我们在 @sec:MLP_intro 中讨论的，神经网络是被#emph[训练]而不是被#emph[编程]的。实际上，要开始训练一个用于函数逼近的神经网络，我们需要设置偏置 $b_i^(\( ell \))$ 和权重 $W_(i j)^(\( ell \))$ 的初始值。由于这些模型参数的学习值几乎总是从初值迭代建立起来的，初始化策略会对函数逼近的成败产生重大影响。

也许最简单的策略是把所有偏置和权重设为零，$b_i^(\( ell \)) = W_(i j)^(\( ell \)) = 0$。然而，这种初始化无法打破隐藏层 $ell$ 中 $n_ell$ 个不同神经元之间的置换对称性。如果这一对称性不被打破，我们就无法区分一层中的不同神经元，因为所有这些神经元执行完全相同的计算。结果，网络的行为就如同每个隐藏层里只有一个神经元 $n_ell = 1$。因此，为了利用更宽网络中偏置和权重的所有不同分量，我们需要设法打破置换对称性。

也许打破这种置换对称性的最简单策略，是从某个#emph[概率分布]中独立采样每个偏置和权重。从理论上说，我们应选择这个#strong[初始化分布]，使所得的网络#strong[系综]在函数逼近任务方面表现良好。本节为分析这样的系综做好自我准备。

==== 偏置与权重的初始化分布
<initialization-distribution-of-biases-and-weights>
在初始化分布的许多潜在合理选择中，显而易见的选择是高斯分布。#footnote[在实践中还能见到的另外两种初始化分布选择是均匀分布和截断正态分布。对于权重，当均值设为零、方差设为相等时，高斯分布与其他任何分布的差异在宽网络中被证明会被 $1 \/ "宽度"$ 压低。也就是说，由于中心极限定理，最终权重初始化分布真正有影响的只有第一和第二矩——即均值和方差。因此，我们不妨就用高斯分布。对于偏置，高斯分布与其他分布的差异在实践中大多无关紧要，因为我们将会发现，对所有好的激活函数，偏置方差 $C_b^(\( ell \))$ 都应设为零。] 正如我们所讨论的，高斯分布完全由其均值和方差定义，因此易于指定，在理论中也易于处理。它们也极易采样，这在实践中选择采样分布时也是一个必不可少的考虑。

特别地，为了初始化 MLP，我们从零均值高斯分布中独立采样每个偏置和每个权重，其方差分别由

$ bb(E) [b_(i_1)^(\( ell \)) b_(i_2)^(\( ell \))] = delta_(i_1 i_2) C_b^(\( ell \)) thin \, $<eq:bias-variance-def-naive>

$ bb(E) [W_(i_1 j_1)^(\( ell \)) W_(i_2 j_2)^(\( ell \))] = delta_(i_1 i_2) delta_(j_1 j_2) C_W^(\( ell \)) / n_(ell - 1) thin \, $<eq:weight-variance-def-naive>

给出。这里克罗内克 δ 表示每个偏置和每个权重都独立于其他量抽取。显式地，这些高斯分布的函数形式为

$ p #h(-0.17em) (b_i^(\( ell \))) = 1 / sqrt(2 pi C_b^(\( ell \))) exp #h(-0.17em) [- frac(1, 2 C_b^(\( ell \))) (b_i^(\( ell \)))^2] thin \, $<eq:full-bias-initialization>

$ p #h(-0.17em) (W_(i j)^(\( ell \))) = sqrt(frac(n_(ell - 1), 2 pi C_W^(\( ell \)))) exp #h(-0.17em) [- frac(n_(ell - 1), 2 C_W^(\( ell \))) (W_(i j)^(\( ell \)))^2] thin . $<eq:full-weights-initialization>

这里用 $1 \/ n_(ell - 1)$ 归一化权重方差纯粹是约定，但正如我们将要在 @ch:deep-linear-eft 和 @ch:ngp 中显式展示的，它对宽神经网络是必要的，也便于比较不同宽度网络的行为。#footnote[我们可以把这一约定追溯到 MLP 迭代方程 @eq:mlp-definition。为了计算预激活 $z_(i \; alpha)^(\( ell \)) = b_i^(\( ell \)) + sum_(j = 1)^(n_(ell - 1)) W_(i j)^(\( ell \)) sigma_(j \; alpha)^(\( ell - 1 \))$，我们本质上是把 $n_(ell - 1)$ 个随机权重加在一起。对于大的 $n_(ell - 1)$，方差中的归一化因子 $1 \/ n_(ell - 1)$——等价于把每个权重按 $1 \/ sqrt(n_(ell - 1))$ 归一化——本质上抵消了许多零均值随机数的求和。由于偏置没有这种求和，因此不需要这样的归一化因子。] 还要注意，我们允许偏置方差 $C_b^(\( ell \))$ 和缩放后的权重方差 $C_W^(\( ell \))$ 逐层变化。合在一起，偏置方差集合 ${C_b^(\( 1 \)) \, dots.h \, C_b^(\( L \))}$ 与缩放权重方差集合 ${C_W^(\( 1 \)) \, dots.h \, C_W^(\( L \))}$ 称为#strong[初始化超参数]。我们的有效理论方法的一个实际成果，将是给出如何设置这些初始化超参数的处方，使神经网络输出表现良好。

==== 诱导分布
<induced-distributions>
给定由 $N_(cal(D))$ 个输入数据组成的数据集 $cal(D) = {x_(i \; alpha)}$，具有模型参数 $theta_mu = {b_i^(\( ell \)) \, W_(i j)^(\( ell \))}$ 的 MLP 在 $cal(D)$ 上求值会输出一个由 $n_L times N_(cal(D))$ 个数组成的数组

$ f_i #h(-0.17em) (x_alpha \; theta) = z_i^(\( L \)) \( x_alpha \) equiv z_(i \; alpha)^(\( L \)) thin \, $

它同时以#strong[神经元指标] $i = 1 \, dots.h \, n_L$ 和#strong[样本指标] $alpha = 1 \, dots.h \, N_(cal(D))$ 为索引。每次我们从初始化分布 $p \( theta \)$ 中抽取模型参数 $theta_mu$ 来实例化 MLP，都会得到一组不同的初始输出 $z_(i \; alpha)^(\( L \))$。由此可知，既然偏置 $b_i^(\( ell \))$ 和权重 $W_(i j)^(\( ell \))$ 在初始化时是随机变量，那么网络输出 $z_(i \; alpha)^(\( L \))$ 也一定是随机变量。这样，初始化分布就在网络输出上#emph[诱导]出一个分布。

这个#strong[输出分布]

$p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D))$

控制初始化时网络输出的统计性质。实践中，这个分布的性质与网络通过迭代调整模型参数来逼近目标函数的难易程度直接相关。因此，从实践者角度看，控制这个分布非常重要。从理论家角度看，尽管模型参数的初始化分布按设计很简单，但诱导出的输出分布并不简单。理论上，我们需要计算下面这个对所有模型参数的巨大积分：

$ p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = integral [product_(mu = 1)^P d theta_mu] p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(D)) p \( theta \) thin . $<eq:gigantic-beast-that-we-tame>

在进行这一英雄式积分之前，注意 @eq:gigantic-beast-that-we-tame 被积函数中的条件分布 $p #h(-0.17em) (z^(\( L \)) #scale(x: 180%, y: 180%)[\|] theta \, cal(D))$ 实际上是#emph[确定性的]。换句话说，如果我们知道输入集合 $cal(D)$ 以及所有模型参数 $theta_mu$ 的设置，我们就知道如何计算网络输出：只需使用定义 MLP 的迭代方程 @eq:mlp-definition。我们尚不知道的是如何把这种确定性表达为一个分布。

==== 确定性分布与狄拉克 δ 函数
<deterministic-distributions-and-the-dirac-delta-function>
什么样的概率分布是#emph[确定性的]？让我们抽象地把这样的分布记为 $p \( z \| s \) = delta \( z \| s \)$，它意在编码确定性关系 $z = s$。这个分布应具有哪些性质？首先，$z$ 的均值应为 $s$：

$ bb(E) [z] = integral d z med delta \( z \| s \) thin z equiv s thin . $<eq:dirac-mean>

其次，方差应消失，因为这是确定性关系。换句话说，

$ bb(E) \[ z^2 \] - (bb(E) [z])^2 = [integral d z med delta \( z \| s \) thin z^2] - s^2 equiv 0 thin \, $<eq:dirac-variance-zero>

或等价地，

$ integral d z med delta \( z \| s \) thin z^2 equiv s^2 . $<eq:dirac-variance>

事实上，这种确定性意味着一个更强的条件。特别地，$z$ 的任意函数 $f \( z \)$ 的期望应等于 $f \( s \)$：

$ bb(E) [f \( z \)] = integral d z med delta \( z \| s \) thin f \( z \) equiv f \( s \) thin \, $<eq:dirac-defining-property>

它分别以 $f \( z \) = z$ 和 $f \( z \) = z^2$ 为特例包含了性质 @eq:dirac-mean 与 @eq:dirac-variance，以及概率归一化条件

$ integral d z med delta \( z \| s \) = 1 thin \, $<eq:dirac-delta-normalization>

（当 $f \( z \) = 1$ 时）。#footnote[满足 $bb(E) [f \( z \)] = f #h(-0.17em) (bb(E) [z])$ 的随机变量称为#emph[自平均]的，意味着我们可以交换期望与函数求值的顺序。条件 @eq:dirac-defining-property 等价于说分布 $delta \( z \| s \)$ 是自平均的。] <footnote:self-average> 事实上，@eq:dirac-defining-property 就是#strong[狄拉克 δ 函数]的定义性质。#footnote[狄拉克 δ 函数其实是克罗内克 δ @eq:Kronecker-delta 对连续变量的推广。在这个脚注中我们也附上必不可少的免责声明：尽管名字如此，狄拉克 δ 函数是一个#emph[分布]而不是#emph[函数]，从我们的讨论中本应清楚这一点。尽管如此，我们仍沿用通行约定，继续称它为#emph[狄拉克 δ 函数]。]

不过作为一种表示，@eq:dirac-defining-property 即使对我们来说也还是太抽象了。然而，上面的讨论为更具体的表示铺平了道路。既然狄拉克 δ 函数是均值为 $s$（@eq:dirac-mean）、方差为零（@eq:dirac-variance-zero）的归一化分布（@eq:dirac-delta-normalization），让我们考虑均值为 $s$（@eq:Gaussian-with-mean）的归一化高斯分布，并取方差 $K$ 趋于零的极限：

$ delta \( z \| s \) equiv lim_(K arrow.r + 0) 1 / sqrt(2 pi K) e^(- frac(\( z - s \)^2, 2 K)) thin . $<eq:gaussian-limit-delta-function>

这个分布在 $z = s$ 处无限尖峰，而在其他各处消失，所以任何函数 $f \( z \)$ 与 @eq:gaussian-limit-delta-function 积分后取极限都会给出 $f \( s \)$。换句话说，它满足狄拉克 δ 函数的定义性质 @eq:dirac-defining-property。

@eq:gaussian-limit-delta-function 中的极限总应在把分布与某个函数积分之后取。话虽如此，这个表示可能仍会让你有点不舒服，因为它仍是一个奇异的极限。让我们试着修正这一点，找到更好的表示。这里有一个魔术：从 @eq:gaussian-limit-delta-function 出发，在右边插入“1”：

$ delta \( z \| s \) = & lim_(K arrow.r + 0) 1 / sqrt(2 pi K) e^(- frac(\( z - s \)^2, 2 K)) {1 / sqrt(2 pi \/ K) integral_(- oo)^oo d Lambda med exp #h(-0.17em) [- K / 2 (Lambda - frac(i \( z - s \), K))^2]} thin\
= & lim_(K arrow.r + 0) frac(1, 2 pi) integral_(- oo)^oo d Lambda med exp #h(-0.17em) [- 1 / 2 K Lambda^2 + i Lambda \( z - s \)] thin \, $

其中花括号里我们插入了一个对哑变量 $Lambda$ 的积分，其被积函数是方差为 $1 \/ K$、虚均值为 $i \( z - s \) \/ K$ 的归一化高斯；第二行则简单地把指数合并。现在我们可以轻松取极限 $K arrow.r + 0$，求得狄拉克 δ 函数的一个#emph[积分表示]：

$ delta \( z \| s \) = frac(1, 2 pi) integral_(- oo)^oo d Lambda med e^(i Lambda \( z - s \)) equiv delta \( z - s \) thin . $<eq:integral-form-delta-function>

在这个最终表达式中，我们注意到该函数只依赖于差 $z - s$。这个积分表示在 @ch:ngp 中会派上用场。

==== 再论诱导分布
<induced-distributions-redux>
既然我们已经熟悉了狄拉克 δ 函数，就可以用它更具体地表达输出分布 @eq:gigantic-beast-that-we-tame。首先，对于深度为 $L = 1$ 的一层网络，第一层输出的分布 @eq:mlp-definition 由

$ p #h(-0.17em) (z^(\( 1 \)) #scale(x: 180%, y: 180%)[\|] cal(D)) = & integral [product_(i = 1)^(n_1) d b_i^(\( 1 \)) med p #h(-0.17em) (b_i^(\( 1 \)))] [product_(i = 1)^(n_1) product_(j = 1)^(n_0) d W_(i j)^(\( 1 \)) med p #h(-0.17em) (W_(i j)^(\( 1 \)))] thin\
 & quad times [product_(i = 1)^(n_1) product_(alpha in cal(D)) delta #h(-0.17em) (z_(i \; alpha)^(\( 1 \)) - b_i^(\( 1 \)) - sum_(j = 1)^(n_0) W_(i j)^(\( 1 \)) x_(j \; alpha))] thin . $<eq:first-layer-formal-expression-first-encounter>

给出。这里我们需要 $n_1 times N_(cal(D))$ 个狄拉克 δ 函数，每个对应 $z_(i \; alpha)^(\( 1 \))$ 的一个分量。在 @sec:first-layer-gaussian 中我们将显式求出上面的积分，不过如果你迫不及待，现在自己算也可以。顺便我们也引入 @eq:first-layer-formal-expression-first-encounter 的一个表亲：

$ p #h(-0.17em) (z^(\( ell + 1 \)) #scale(x: 180%, y: 180%)[\|] z^(\( ell \))) = & integral [product_(i = 1)^(n_(ell + 1)) d b_i^(\( ell + 1 \)) med p #h(-0.17em) (b_i^(\( ell + 1 \)))] [product_(i = 1)^(n_(ell + 1)) product_(j = 1)^(n_ell) d W_(i j)^(\( ell + 1 \)) med p #h(-0.17em) (W_(i j)^(\( ell + 1 \)))] thin\
 & quad times [product_(i = 1)^(n_(ell + 1)) product_(alpha in cal(D)) delta #h(-0.17em) (z_(i \; alpha)^(\( ell + 1 \)) - b_i^(\( ell + 1 \)) - sum_(j = 1)^(n_ell) W_(i j)^(\( ell + 1 \)) sigma #h(-0.17em) (z_(j \; alpha)^(\( ell \))))] thin \, $<eq:deeper-layer-formal-expression-first-encounter>

它在积分掉模型参数后，确定第 $\( ell + 1 \)$ 层预激活的分布（以第 $ell$ 层预激活为条件）。

更一般地，对于任何参数化模型，其输出为 $z_(i \; alpha)^("输出") equiv f_i \( x_alpha \; theta \)$（$i = 1 \, dots.h \, n_("输出")$），模型参数 $theta_mu$ 按 $p \( theta \)$ 分布，输出分布 @eq:gigantic-beast-that-we-tame 可以用狄拉克 δ 函数写成

$ p #h(-0.17em) (z^("输出") #scale(x: 180%, y: 180%)[\|] cal(D)) = integral [product_(mu = 1)^P d theta_mu] p \( theta \) [product_(i = 1)^(n_("输出")) product_(alpha in cal(D)) delta #scale(x: 180%, y: 180%)[\(] z_(i \; alpha)^("输出") - f_i \( x_alpha \; theta \) #scale(x: 180%, y: 180%)[\)]] thin . $<eq:gigantic-beast-that-we-tame-with-Dirac>

我们的预训练正是为对 MLP 计算这个积分而准备的。
