#import "../template.typ": *
== 第 15 章　量子典型性

本章标志着我们量子信息渐近理论研究的开始，在这里我们将发展支撑该理论的技术工具。对它的直觉类似于我们在上一章关于典型序列中发展起来的直觉，但我们将发现经典情况与量子情况之间存在一些重要的差异。

到目前为止，在量子香农理论中，还没有一个已知的信息处理任务#idxterm("量子典型性")是本章工具在证明编码定理的可实现性部分时无用的。在大多数情况下，我们可以直接将上一章关于典型序列的许多思想引入量子信息的渐近理论中。然而，一开始人们可能会认为这样做存在一些障碍。例如，量子信息源的类比是什么？一旦我们建立了这个概念，如何确定从量子信息源发出的状态是否是典型状态？在经典情况下，确定典型性的一种简单方法是检查序列中的所有比特。但在量子情况下，这种方法存在问题。 领域——“观察量子比特”等同于进行一次测量，而这样做会破坏我们希望在任何后续量子信息处理任务中保留的脆弱叠加状态。

那么，我们如何才能绕过前面提到的问题，并构建一个有用的量子典型性概念呢？好吧，当一个问题只有两个可能答案时，我们不应该在确定答案时过于激进。毕竟，我们只是问“这个状态是典型的还是不典型的？”，而我们可以在提出这个问题的方式上更为细致。打个比方，假设鲍勃想知道爱丽丝是否能和他一起去海边的不错餐厅吃晚餐。他很可能只是给她打电话，礼貌地问：“亲爱的爱丽丝，你有空一起去海边享受一次愉快的晚餐吗？”，而不是闯进她的公寓，翻找她所有的物品来寻找她的日程安排，并要求她如果有空就必须和他一起去。这种后者的冒犯行为很可能会让她非常不快，甚至永远不愿再和他说话。 再次（如果没有这两者的交流，量子香农理论将会怎样呢！）。量子信息也是一样——我们在处理量子态时必须小心。否则，我们会干扰量子态，以至于它在未来的任何量子信息处理任务中都将毫无用处。

我们可以通过构建仅有两个结果的不完整测量，轻轻地向量子系统提出一个二元问题。如果其中一个结果发生的概率很高，那么在得知该结果后我们对状态不会学到太多信息，因此我们可以预期这种询问不会对状态造成很大干扰。对于上述情况，我们可以将问题“状态是典型的还是不典型的？”表述为一个二元测量，该测量仅返回问题的答案，而不提供更多信息。由于状态确实是典型状态的可能性很高，我们可以预期这种询问不会对状态造成很大干扰，因此我们可以将其用于进一步的量子信息处理任务。这就是本章的核心内容，并且为了提供严格的理论基础，需要若干技术细节。

我们将本章的结构安排如下。我们首先讨论典型子空间的概念（典型集的量子类比）。在量子典型性的定义中，我们可以采用弱或强的典型性概念。第 15.2 节随后讨论条件量子典型性，这是一种适用于根据经典序列随机选择的量子态的量子典型性形式。我们以对量子系统类型方法的简要讨论结束本章。所有这些发展对于理解量子信息的渐近性质以及确定使用量子介质进行存储和传输的最终极限都非常重要。



=== 15.1　典型子空间



我们的第一个任务是建立#idxterm("量子信息源")量子信息源的概念。它类似于经典信息源的概念，意思是该源会根据某种概率分布随机输出量子态，但它输出的态不必像经典情况那样可区分。


#thmbox("定义", "15.1.1", [量子信息源])[ 量子信息源是某种设备，它在有限维度的希尔伯特空间 $cal(H)_A$ 中随机发射纯 qudit 态。 ]


我们使用符号 $A$ 来表示量子信息源的量子系统。假设该源根据某个概率分布 $p_Y \( y \)$ 随机输出状态 $\| psi_y chevron.r$。注意，这些状态 $\| psi_y chevron.r$ 不一定必须形成一组正交归一集。然后，源的密度算符 $rho_A$ 是期望发射的状态：
#eqn("15.1",[$ rho_A ≡ bb(E)_Y {\| psi_Y chevron.r chevron.l psi_Y \|_A} = ∑_y p_Y \( y \) \| psi_y chevron.r chevron.l psi_y \|_A . $])
。

密度算符作为秩一投影算符的凸和有许多分解（上述分解就是一个例子），但其中最重要的分解可能是密度算符 $rho$ 的谱分解：
#eqn("15.2",[$ rho_A = ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_A . $])
。

上述状态 $\| x chevron.r_A$ 是 $rho_A$ 的特征向量，并形成希尔伯特空间 $cal(H)_A$ 的完整正交归一基，而非负的凸实数 $p_X \( x \)$ 是 $med rho_A$ 的特征值。

我们以提示性的符号写出了状态 $\| x chevron.r_A$ 和本征值 $p_X \( x \)$，因为实际上可以将我们的量子源看作是一个经典信息源——发射的状态 ${ \| x chevron.r_A }_(x ∈ cal(X))$ 是正交归一的，每个对应的本征值 $p_X \( x \)$ 起着选择 $\| x chevron.r_A$ 的概率作用。我们可以说我们的源是经典的，因为它以概率 $p_X \( x \)$ 发射正交的、因此可区分的状态 $\| x chevron.r_A$。这种描述等价于集合 ${p_Y \( y \) \, \| psi_y chevron.r}_y$，因为这两种集合会产生相同的密度算符（回想一下，两个具有相同密度算符的集合本质上是等价的，因为它们对系统上任何测量结果的概率都是相同的）。我们的 量子信息源随后对应于纯态集合：
#eqn("15.3",[$ {p_X \( x \) \, \| x chevron.r_A}_(x ∈ cal(X)) . $])


回想一下，密度算符 $rho_A$ 的量子熵 $H \( A \)_rho$ 如下（定义 11.1.1）：
#eqn("15.4",[$ H \( A \)_rho ≡ - "Tr"{rho_A log rho_A} . $])
 可以很容易地证明，量子熵 $H \( A \)_rho$ 等于随机变量 $X$ 的香农熵 $med H \( X \)$，其分布为 $p_X \( x \)$，因为基态 $\| x chevron.r_A$ 是正交归一的。

现在假设量子信息源发射大量随机量子态$n$，因此描述发射态的密度算符如下：
#eqn("15.5",[$ rho_(A^n) ≡ underbrace(rho_(A_1) ⊗ dots.h.c ⊗ rho_(A_n))\
n = \( rho_A \)^(⊗ n) . $])
 标签$A_1$、…、$A_n$表示对应不同量子系统的希尔伯特空间，但密度算符对每个量子系统$A_1$、…、$A_n$相同，等于$rho_A$。上述量子源的描述属于量子域的i.i.d.设定内。在（15.5）中对该态的谱分解如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(A^n)$], [$= ∑_(x_1 ∈ cal(X)) p_X \( x_1 \) \| x_1 chevron.r chevron.l x_1 \|_(A_1) ⊗ dots.h.c ⊗ ∑_(x_n ∈ cal(X)) p_X \( x_n \) \| x_n chevron.r chevron.l x_n \|_(A_n)$], text(size: 9.2pt)[(15.6)],
  [$$], [$= ∑_(x_1 \, dots.h.c \, x_n ∈ cal(X)) p_X \( x_1 \) dots.h.c p_X \( x_n \) (\| x_1 chevron.r dots.h.c \| x_n chevron.r) (chevron.l x_1 \| dots.h.c chevron.l x_n \|)_(A_1 \, dots.h \, A_n)$], text(size: 9.2pt)[(15.7)],
  [$$], [$= ∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) \| x^n chevron.r chevron.l x^n \|_(A^n) \,$], text(size: 9.2pt)[(15.8)]
)
]
，我们采用简写：
#eqn("15.9",[$ p_(X^n) \( x^n \) ≡ p_X \( x_1 \) dots.h.c p_X \( x_n \) \, \| x^n chevron.r_(A^n) ≡ \| x_1 chevron.r_(A_1) dots.h.c \| x_n chevron.r_(A_n) . $])
 上述密度算符的量子描述本质上等价于经典的$n$随机变量$X$实现，每个特征值$p_(X_1) \( x_1 \) dots.h.c p_(X_n) \( x_n \)$作为 概率，因为状态集合 ${ \| x_1 chevron.r dots.h.c \| x_n chevron.r_(A_1 \, dots.h \, A_n) }_(x_1 \, dots.h.c \, x_n ∈ cal(X))$ 是一个正交归一集合。

我们现在可以将“量化”或者将典型性的概念扩展到量子信息源。定义直接来自第14章的经典定义。量子典型性的定义可以采用弱概念，如定义14.2.3，或者采用强概念，如定义14.7.2。我们不区分典型子空间#idxterm("典型子空间")和典型集合的符号，因为从上下文中应该能清楚我们使用的是哪种典型性。


#thmbox("定义", "15.1.2", [典型子空间])[ $delta$-_典型子空间_ $T_(A^n)^delta$ 是整个 Hilbert 空间 $cal(H)_(A^n) = cal(H)_(A_1) ⊗ dots.h.c ⊗ cal(H)_(A_n)$ 的一个子空间，与许多密度算符的副本相关，例如（15.2）中的那个。它由状态 $\| x^n chevron.r_(A^n)$ 张成，这些状态对应的经典序列 $x^n$ 是 $delta$-典型的：
#eqn("15.10",[$ T_(A^n)^delta ≡ "span"{\| x^n chevron.r_(A^n) : x^n ∈ T_delta^(X^n)} \, $])
其中隐含左边的典型子空间 $T_(A^n)^delta$ 是相对于密度算符 $rho$ 的，而右边的典型集合 $T_delta^(X^n)$ 是相对于 $rho$ 在（15.2）中的谱分解所得分布 $p_X \( x \)$ 的。我们也可以将典型子空间表示为 $T_(A^n)^(rho \, delta)$，如果我们想更明确地表示该空间对 $rho$ 的依赖。 ]




==== 15.1.1　典型的子空间测量



典型子空间的定义（定义 15.1.2） 提供了一种将 $n$ 个量子比特的 Hilbert 空间划分为两个子空间的方法：典型子空间和非典型子空间。典型子空间的性质与我们在典型序列中发现的性质相似。也就是说，典型子空间在指数上比 $n$ 个量子比特的完整 Hilbert 空间小得多，但它几乎包含了所有的概率（在下面我们将展示的意义上）。典型子空间这些性质的直觉与经典情况相同，如图 14.2 所示，一旦我们得到了密度算符的谱分解。

所谓的_典型投影算子_#idxterm("典型投影仪")是投影到典型子空间的投影算子，而互补投影算子则投影到非典型子空间。这些投影算子在量子香农理论中具有重要的操作作用，因为我们可以由它们构造一个量子测量。也就是说，这种测量是询问“状态是否典型”的最佳方式，因为它在提取这一比特信息的同时对状态的扰动最小。


#thmbox("定义", "15.1.3", [典型投影算符])[ 设 $Pi_(A^n)^delta$ 表示密度算符 $rho_A$ 的典型子空间的典型投影算符，其谱分解见（15.2）。它是一个投影到典型子空间的投影算符：
#eqn("15.11",[$ Pi_(A^n)^delta ≡ ∑_(x^n ∈ T_delta^(X^n)) \| x^n chevron.r chevron.l x^n \|_(A^n) \, $])
 其中隐含的意思是，下面求和中的 $x^n$ 是典型集合 $T_delta^(X^n)$ 中的一个经典序列，并且状态 $\| x^n chevron.r$ 是在（15.9）中给出的量子态，并通过 $rho$ 在（15.2）中的谱分解与经典序列 $x^n$ 相关联。如果我们希望明确其对 $rho$ 的依赖，也可以将典型投影算符表示为 $Pi_(A^n)^(rho \, delta)$。 ]


将密度算符 $rho_(A^n)$ 与典型投影算符 $Pi_(A^n)^delta$ 相乘的作用是选出 $rho_(A^n)$ 中处于典型子空间的所有基态，并形成一个接近原始密度算符 $rho_(A^n)$ 的“切片”算符 $tilde(rho)_(A^n)$: 
#eqn("15.12",[$ tilde(rho)_(A^n) ≡ Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta = ∑_(x^n ∈ T_delta^(X^n)) p_(X^n) \( x^n \) \| x^n chevron.r chevron.l x^n \|_(A^n) . $])
。也就是说，将一个态投影到典型子空间 $T_(A^n)^delta$ 的效果是“切片”出态 $rho_(A^n)$ 中不在典型子空间 $T_(A^n)^delta$ 的任何分量。


#exer("15.1.1")[ 证明典型投影算符 $Pi_(A^n)^delta$ 与密度算符 $med rho_(A^n)$:
#eqn("15.13",[$ rho_(A^n) Pi_(A^n)^delta = Pi_(A^n)^delta rho_(A^n) . $])
 对易

]


典型投影器使我们能够制定一种操作方法，来细致地提出问题：“该状态是典型的还是非典型的？” 我们可以构建一个量子测量，该测量包含两个结果：结果“1”表明该状态位于典型子空间中，而“0”表明它不在其中。这种典型子空间测量通常是量子香农理论中大多数协议的第一个重要步骤之一。


#thmbox("定义", "15.1.4", [典型子空间测量])[以下映射是一个量子仪器（参见第 4.6.8 节），它实现了#idxterm("典型子空间！测量")典型子空间测量：
#eqn("15.14",[$ sigma arrow.r (I - Pi_(A^n)^delta) sigma (I - Pi_(A^n)^delta) ⊗ \| 0 chevron.r chevron.l 0 \| + Pi_(A^n)^delta sigma Pi_(A^n)^delta ⊗ \| 1 chevron.r chevron.l 1 \| \, $])
 其中$sigma$是作用在希尔伯特空间$cal(H)_(A^n)$上的某个密度算符。它将经典寄存器与测量结果相关联——经典寄存器的值为$\| 0 chevron.r$对应于不在典型子空间的状态$sigma$的支撑，而对于在典型子空间的状态$sigma$的支撑，则等于$\| 1 chevron.r$。 ]


如果我们希望获得证明量子香农理论中许多结果所需的测度集中效应，目前典型子空间测量的实现距离实验上可达到的现实还很远。回想图14.1，我们需要大约一百万比特的序列才能获得所需的测度集中效应。我们将需要类似数量的量子比特从量子信息源发出，此外，我们还需要能够对大约一百万或更多量子比特执行无噪声的相干操作，以实现典型子空间测量。如此令人望而生畏的要求稳固地把量子香农理论定位为“高度理论化的理论”，而不是一种能够与当前实验紧密联系的理论。 实践。#footnote[我们应该注意到，当克劳德·香农在1948年发展信息论时，情况显然也是如此，但在那之后的许多年里，实用经典码在实现经典信道的经典容量方面取得了很大进展。]



==== 15.1.2　典型集合与典型子空间的区别



我们现在提供一个简明的例子来讨论与典型集合相关的经典观点和与典型子空间相关的量子观点之间的差异。假设一个量子信息源以概率$1 \/ 2$发射状态$\| + chevron.r$，以概率$1 \/ 2$发射状态$\| 0 chevron.r$。暂时让我们忽略两个状态$\| + chevron.r$和$\| 0 chevron.r$不是完全可区分的事实，而假设它们是可区分的。那么，事实证明，从该源发射的几乎每一个序列都是典型序列，因为该源的分布是均匀的。回想一下，典型集合的大小大致等于$2^(n H \( X \))$，在这种情况下，分布$(1 / 2 \, 1 / 2)$的熵等于一比特。 因此，典型集的大小大致与该分布的所有序列的集合的大小相同，因为$2^(n H \( X \)) = 2^n$。

现在让我们考虑到状态 $\|+⟩$ 和 $\| 0 chevron.r$ 并非完全可区分，并使用 定义 15.1.2 中给出的典型子空间的规定。上述集合的密度算符如下：
#eqn("15.15",[$ 1 / 2 \| + chevron.r chevron.l + \| + 1 / 2 \| 0 chevron.r chevron.l 0 \| = mat(delim: "[", 3 / 4, 1 / 4; 1 / 4, 1 / 4) \, $])
，其矩阵表示是相对于计算基的。密度算符的谱分解为 
#eqn("15.16",[$ cos^2 \( pi \/ 8 \) \| psi_0 chevron.r chevron.l psi_0 \| + sin^2 \( pi \/ 8 \) \| psi_1 chevron.r chevron.l psi_1 \| \, $])
，其中状态 $\| psi_0 chevron.r$ 和 $\| psi_1 chevron.r$ 是正交的，因此彼此可区分。输出 $\| 0 chevron.r$ 和 $\| + chevron.r$ 等概率的量子信息源因此等价于以概率 $cos^2 \( pi \/ 8 \)$ 输出 $\| psi_0 chevron.r$，以概率 $sin^2 \( pi \/ 8 \)$ 输出 $\| psi_1 chevron.r$ 的源。

我们通过取状态 $\| psi_0 chevron.r chevron.l psi_0 \|$ 和 $\| psi_1 chevron.r chevron.l psi_1 \|$ 的典型字符串的和，而不是状态 $\| 0 chevron.r chevron.l 0 \|$ 和 $\| + chevron.r chevron.l + \|$，来构造典型子空间的投影算符，其中典型性是相对于分布 $(cos^2 \( pi \/ 8 \) \, sin^2 \( pi \/ 8 \))$ 的。对应于量子信息源的典型子空间的维度与前述对应于分布 $(1 \/ 2 \, 1 \/ 2)$ 的典型集合的大小有很大不同。它大约等于 $2^(0.6 n)$，因为分布 $(cos^2 \( pi \/ 8 \) \, sin^2 \( pi \/ 8 \))$ 的熵约为 0.6 比特。这种大小上的巨大差异与对原始集合描述的状态的非正交性有关。也就是说，集合中状态的非正交性意味着典型子空间的大小可能会远小于 对应于集合中状态分布的典型集合的大小。这个结果对于量子信息的可压缩性具有重要意义，我们将在第18章中更详细地讨论这些思想。现在，我们继续研究典型子空间的技术细节。



==== 15.1.3　典型子空间的属性



典型子空间 $T_(A^n)^delta$ 拥有几个有用的性质，这些性质是典型序列性质的“量子化”版本：


#thmbox("性质", "15.1.1", [单元概率])[ 假设我们对状态 $rho_(A^n)$ 进行典型子空间测量。那么，当 $n$ 变大时，量子状态 $rho_(A^n)$ 落在典型子空间 $T_(A^n)^delta$ 的概率趋近于一。也就是说，对于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 和足够大的 $n$，有 
#eqn("15.17",[$ "Tr"{Pi_(A^n)^delta rho_(A^n)} gt.eq 1 - epsilon \, $])
，其中 $Pi_(A^n)^delta$ 是定义 15.1.3 中的典型子空间投影算符。 ]



#thmbox("性质", "15.1.2", [维度呈指数级缩小])[ 当量子信息源的输出不是最大混合态时，$delta$-典型子空间的维度 $dim \( T_(A^n)^delta \)$ 比整个量子状态空间的维度 $lr(|A|)^n$ 指数级地小。我们将该性质正式表述如下：
#eqn("15.18",[$ "Tr"{Pi_(A^n)^delta} lt.eq 2^(n (H \( A \) + c delta)) \, $])
 其中 $c$ 是某个正的常数，取决于我们使用的是弱典型性还是强典型性。我们还可以从下界限制 $delta$-典型子空间的维度 $dim \( T_(A^n)^delta \)$ ：
#eqn("15.19",[$ "Tr"{Pi_(A^n)^delta} gt.eq (1 - epsilon) 2^(n (H \( A \) - c delta)) \, $])
 适用于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 以及足够大的 $n$。 ]



#thmbox("性质", "15.1.3", [等分配])[ 运算符 $Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta$ 对应于密度算符 $rho_(A^n)$ 的“切片”，其中我们切出并仅保留典型子空间中支持的部分。然后我们可以将切片算符 $Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta$ 的所有特征值界定如下：
#eqn("15.20",[$ 2^(- n (H \( A \) + c delta)) Pi_(A^n)^delta lt.eq Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta lt.eq 2^(- n (H \( A \) - c delta)) Pi_(A^n)^delta . $])
 上述不等式是一个算符不等式。它是关于算符 $Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta$ 和 $Pi_(A^n)^delta$ 特征值的陈述，并且这些算符有相同的特征向量，因为它们是可交换的。因此，上述不等式等价于适用于经典情况的以下不等式：
#eqn("15.21",[$ ∀ x^n ∈ T_delta^(X^n) : 2^(- n (H \( A \) + c delta)) lt.eq p_(X^n) \( x^n \) lt.eq 2^(- n (H \( A \) - c delta)) . $])
 这种等价性成立，因为每个概率 $p_(X^n) \( x^n \)$ 都是 $Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta$ 的一个特征值。 ]


当量子信息源的密度算符是最大混合时，$delta$-典型子空间的维度$dim \( T_(A^n)^delta \)$大约等于整个空间的维度$lr(|cal(X)|)^n$，因为
#eqn("15.22",[$ "Tr"{Pi_(A^n)^delta} lt.eq lr(|A|)^n dot.op 2^(n delta) tilde.eq lr(|A|)^n . $])


上述性质的证明本质上与经典情形中第 14.7.3 节和第 14.9.3 节的证明相同，无论我们使用量子典型性的弱概念还是强概念。我们将证明留作下面的三个练习。


#exer("15.1.2")[ 证明 $delta$-典型子空间的单位概率性质（性质 15.1.1）。首先证明，多份密度算符落在 $delta$-典型子空间的概率等于随机序列是 $delta$-典型的概率：
#eqn("15.23",[$ "Tr"{Pi_(A^n)^delta rho_(A^n)} = Pr {X^n ∈ T_delta^(X^n)} . $])


]



#exer("15.1.3")[ 证明 的指数级小维性质 $delta$-典型子空间（性质 15.1.2）。首先证明 典型投影仪的迹量 $Pi_(A^n)^delta$ 等于 典型子空间$T_(A^n)^delta$：
#eqn("15.24",[$ dim \( T_(A^n)^delta \) = "Tr"{Pi_(A^n)^delta} . $])
的维数 然后证明该性质。 ]



#exer("15.1.4")[ 证明 $delta$-典型子空间的能量均分性质 (性质 15.1.3)。首先证明 
#eqn("15.25",[$ Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta = ∑_(x^n ∈ T_delta^(X^n)) p_(X^n) \( x^n \) \| x^n chevron.r chevron.l x^n \|_(A^n) \, $])
， 然后给出证明的论证。 ]


以下练习的结果显示，切片算子 $tilde(rho)_(A^n) ≡ Pi_(A^n)^delta rho_(A^n) Pi_(A^n)^delta$ 在大量状态副本的极限下是原始状态 $rho_(A^n)$ 的一个良好近似，并且它有效地提供了一种量子数据压缩方案（关于这一点将在第18章中详细讨论）。


#exer("15.1.5")[ 使用温和算子引理 (引理 9.4.2) 来证明当 $n$ 很大时，$rho_(A^n)$ 与切片算子 $tilde(rho)_(A^n)$ 在 $2 sqrt(epsilon)$ 意义下是接近的:
#eqn("15.26",[$ lr(bar.v.double rho_(A^n) - tilde(rho)_(A^n) bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])
 使用温和测量引理 (引理 9.4.1) 来证明切片态 
#eqn("15.27",[$ ["Tr"{Pi_(A^n)^delta rho_(A^n)}]^(- 1) tilde(rho)_(A^n) $])
 在迹距离上与 $tilde(rho)_(A^n)$ 是 $2 sqrt(epsilon)$ 接近的。 ]



#exer("15.1.6")[ 证明，对于足够大的 $n$ 和任意 $epsilon ∈ \( 0 \, 1 \)$，切片态 $tilde(rho)_(A^n)$ 的纯度 $"Tr"{(tilde(rho)_(A^n))^2}$ 满足以下界（使用弱量子典型性）：
#eqn("15.28",[$ (1 - epsilon) 2^(- n (H \( A \) + delta)) lt.eq "Tr"{(tilde(rho)_(A^n))^2} lt.eq 2^(- n (H \( A \) - delta)) . $])


]



#exer("15.1.7")[ 证明对任意 $epsilon ∈ \( 0 \, 1 \)$ 和足够大的 $n$，切片态 $tilde(rho)_(A^n)$ 的秩和 $oo$-范数满足以下界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(1 - epsilon) 2^(n (H \( A \) - delta))$], [$lt.eq "rank" \( tilde(rho)_(A^n) \) lt.eq 2^(n (H \( A \) + delta)) \,$], text(size: 9.2pt)[(15.29)],
  [$2^(- n (H \( A \) + delta))$], [$lt.eq lr(bar.v.double tilde(rho)_(A^n) bar.v.double)_oo lt.eq 2^(- n (H \( A \) - delta)) .$], text(size: 9.2pt)[(15.30)]
)
]
 （回想一下，算子的秩等于其支撑的大小，且无穷范数等于其最大特征值。再次使用弱量子典型性。） ]




==== 15.1.4　二分或多分状态的典型子空间



回想第 14.5 节，两条经典序列 $x^n$ 和 $y^n$ 若满足联合样本熵 $x^n y^n$ 接近联合熵 $H \( X \, Y \)$，并且各自序列的样本熵接近它们各自的边际熵 $H \( X \)$ 和 $H \( Y \)$（这些熵是相对于某个联合分布 $p_(X \, Y) \( x \, y \)$ 计算的），则称它们是弱联合典型的。那么我们实际上该如何检查这些条件是否成立呢？最明显的方法就是直接查看序列 $x^n y^n$，计算它的联合样本熵，将该数值与真实的联合熵进行比较，判断差值是否低于阈值 $delta$，对边际序列进行同样的操作。这两个操作在某种意义上是可交换的，因为我们可以先确定边际是否…… 典型的，然后如果关节顺序是典型的，或者反过来，也没有差别我们先做哪一个。

但是这种互换在量子世界中不一定成立。我们确定量子态是否典型的方法是执行典型子空间测量。如果我们先对整个系统进行典型子空间测量，然后对边缘系统进行此类测量，得到的状态不一定与先进行边缘测量再进行联合测量的结果相同。因此，在量子情况下，定义 14.5.3 中给出的弱联合典型性概念通常并不存在。尽管如此，我们仍将简要概述如何处理这种情况，并在后面给出一个受限状态类别的例子，其中弱联合典型性成立。

假设我们有一个量子系统处于混合态$rho_(A B)$，该混合态在两个方之间$A$和$B$共享。我们可以用谱定理对混合态进行分解：
#eqn("15.31",[$ rho_(A B) = ∑_(z ∈ cal(Z)) p_Z \( z \) \| psi_z chevron.r chevron.l psi_z \|_(A B) \, $])
，其中状态${ \| psi_z chevron.r_(A B) }_(z ∈ cal(Z))$构成联合作用量子系统$A B$的正交归一基，且每个状态$\| psi_z chevron.r_(A B)$通常可以是纠缠的。

我们可以考虑上述状态的$n$次扩展$rho_(A^n B^n)$，并将其谱分解简写如下：
#eqn("15.32",[$ rho_(A^n B^n) ≡ \( rho_(A B) \)^(⊗ n) = ∑_(z^n ∈ cal(Z)^n) p_(Z^n) \( z^n \) \| psi_(z^n) chevron.r chevron.l psi_(z^n) \|_(A^n B^n) \, $])
，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_(Z^n) \( z^n \)$], [$≡ p_Z \( z_1 \) dots.h.c p_Z \( z_n \) \,$], text(size: 9.2pt)[(15.33)],
  [$\| psi_(z^n) chevron.r_(A^n B^n)$], [$≡ \|psi_(z_1)⟩_(A_1 B_1) dots.h.c \|psi_(z_n)⟩_(A_n B_n) .$], text(size: 9.2pt)[(15.34)]
)
]
。这一发展立即引出了双部分态的典型子空间的定义。


#thmbox("定义", "15.1.5", [双体状态的典型子空间])[ $delta$_-典型子空间_ $T_(A^n B^n)^delta$ 位于 $rho_(A B)$ 中，由状态 $\| psi_(z^n) chevron.r_(A^n B^n)$ 生成，这些状态对应的经典序列 $z^n$ 位于典型集合 $T_delta^(Z^n)$ 中：
#eqn("15.35",[$ T_(A^n B^n)^delta ≡ "span"{\| psi_(z^n) chevron.r_(A^n B^n) : z^n ∈ T_delta^(Z^n)} . $])
 这些状态 $\| psi_(z^n) chevron.r_(A^n B^n)$ 来自 $rho_(A B)$ 的谱分解，并且考虑经典序列 $z^n$ 的典型性分布是来自谱分解的 $p_Z \( z \)$。 ]



#thmbox("定义", "15.1.6", [双态的典型投影算子])[ 设 $Pi_(A^n B^n)^delta$ 表示投影到 $rho_(A B)$:
#eqn("15.36",[$ Pi_(A^n B^n)^delta ≡ ∑_(z^n ∈ T_delta^(Z^n)) \| psi_(z^n) chevron.r chevron.l psi_(z^n) \|_(A^n B^n) . $])
 的典型子空间上的投影算子

]


因此，对于双体态的典型子空间和单方态的典型子空间，最终没有区别，因为谱分解提供了在两种情况下确定典型子空间和典型投影的方法。也许唯一的区别只是表面上的，因为$A B$表示双体系统，而$Z$表示由谱分解给出的分布的随机变量。最后，性质15.1.1–性质15.1.3对于双体态的量子典型性成立。



==== 15.1.5　经典状态的共同典型子空间



弱联合典型性的概念在一般情况下可能不成立，但对于一类完全经典的特殊状态，它是成立的。现在假设两方 $A$ 和 $B$ 共享的混合态 $rho_(A B)$ 具有以下特殊形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(A B)$], [$= ∑_(x ∈ cal(X)) ∑_(y ∈ cal(Y)) p_(X \, Y) \( x \, y \) (\| x chevron.r ⊗ \| y chevron.r) (chevron.l x \| ⊗ chevron.l y \|)_(A B)$], text(size: 9.2pt)[(15.37)],
  [$$], [$= ∑_(x ∈ cal(X)) ∑_(y ∈ cal(Y)) p_(X \, Y) \( x \, y \) \| x chevron.r chevron.l x \|_A ⊗ \| y chevron.r chevron.l y \|_B \,$], text(size: 9.2pt)[(15.38)]
)
]
，其中状态 ${ \| x chevron.r_A }_(x ∈ cal(X))$ 和 ${ \| y chevron.r_B }_(y ∈ cal(Y))$ 构成各自系统 $cal(X)$ 和 $cal(Y)$ 的正交归一基。该状态仅具有经典关联，因为 Alice 和 Bob 可以仅通过局部操作和经典通信就制备它。也就是说，Alice 可以在她的实验室中从分布 $p_(X \, Y) \( x \, y \)$ 采样，并将变量 $y$ 发送给 Bob。此外，$A$ 和 $B$ 上的状态在局部形式上构成一个可区分的集合。

我们可以考虑上述状态的$n$次扩展$rho_(A^n B^n)$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(A^n B^n)$], [$≡ \( rho_(A B) \)^(⊗ n)$], text(size: 9.2pt)[(15.39)],
  [$$], [$= ∑_(x^n ∈ cal(X)^n \, y^n ∈ cal(Y)^n) p_(X^n \, Y^n) \( x^n \, y^n \) (\| x^n chevron.r ⊗ \| y^n chevron.r) (chevron.l x^n \| ⊗ chevron.l y^n \|)_(A^n B^n)$], text(size: 9.2pt)[(15.40)],
  [$$], [$= ∑_(x^n ∈ cal(X)^n \, y^n ∈ cal(Y)^n) p_(X^n \, Y^n) \( x^n \, y^n \) \| x^n chevron.r chevron.l x^n \|_(A^n) ⊗ \| y^n chevron.r chevron.l y^n \|_(B^n) .$], text(size: 9.2pt)[(15.41)]
)
]
 这一发展立即引出了该特殊情况的弱联合典型子空间的定义。


#thmbox("定义", "15.1.7", [联合典型子空间])[ 弱 $delta$-_联合典型子空间_ $T_(A^n B^n)^delta$ 是由状态 $\| x^n chevron.r \| y^n chevron.r_(A^n B^n)$ 张成的空间，其对应的经典序列 $x^n y^n$ 位于 _联合_典型集合中：
#eqn("15.42",[$ T_(A^n B^n)^delta ≡ "span"{\| x^n chevron.r_(A^n) \| y^n chevron.r_(B^n) : x^n y^n ∈ T_delta^(X^n Y^n)} . $])


]



#thmbox("定义", "15.1.8", [联合典型投影算子])[ 设 $Pi_(A^n B^n)^delta$ 表示联合典型投影算子。它是投影到联合典型子空间上的投影算子：
#eqn("15.43",[$ Pi_(A^n B^n)^delta ≡ ∑_(x^n \, y^n ∈ T_delta^(X^n Y^n)) \| x^n chevron.r chevron.l x^n \|_(A^n) ⊗ \| y^n chevron.r chevron.l y^n \|_(B^n) . $])


]




===== 15.1.5.1　经典投影仪联合典型投影仪的属性 州份



性质 15.1.1–性质 15.1.3 适用于联合典型子空间 $T_(A^n B^n)^delta$，因为它是一个典型子空间。下列性质，类似于经典联合典型性的性质 14.5.4，在状态 $rho_(A B)$ 具有 （15.37） 中的特殊形式时成立：


#thmbox("性质", "15.1.4", [联合典型性的概率])[设 $rho_(A^n B^n)$ 为如（15.39）中给出的经典态。考虑以下边缘密度算符：
#eqn("15.44",[$ rho_(A^n) ≡ "Tr"_(B^n) {rho_(A^n B^n)} \, rho_(B^n) ≡ "Tr"_(A^n) {rho_(A^n B^n)} . $])
 定义 $rho_(tilde(A)^n tilde(B)^n)$ 为以下密度算符：
#eqn("15.45",[$ rho_(tilde(A)^n tilde(B)^n) ≡ rho_(A^n) ⊗ rho_(B^n) eq.not rho_(A^n B^n) "." $])
 因此，$rho_(tilde(A)^n tilde(B)^n)$ 的边缘密度算符等同于 $rho_(A^n B^n)$ 的边缘密度算符。 然后我们可以对态 $rho_(tilde(A)^n tilde(B)^n)$ 落在典型子空间 $T_(A^n B^n)^delta$ 的概率进行界定：
#eqn("15.46",[$ "Tr"{Pi_(A^n B^n)^delta rho_(tilde(A)^n tilde(B)^n)} lt.eq 2^(- n (I \( A \; B \) - 3 delta)) . $])


]



#exer("15.1.8")[ 证明性质 15.1.4 中的界限:
#eqn("15.47",[$ "Tr"{Pi_(A^n B^n)^delta rho_(tilde(A)^n tilde(B)^n)} lt.eq 2^(- n (I \( A \; B \) - 3 delta)) . $])


]




=== 15.2　条件量子典型性



条件量子典型性的概念#idxterm("量子典型性！条件的")与经典领域中的条件典型性概念有些相似，但我们很快会注意到一些差异，因为不同的量子态不必完全可区分。本节中发展起来的条件量子典型性的技术工具对于开发通过量子信道发送公开或私有经典信息的方案非常重要（相关主题在第 20 章和第 23 章讨论）。

我们首先提出条件量子信息源的概念。考虑一个随机变量 $X$，其概率分布为 $p_X \( x \)$。设 $cal(X)$ 为该随机变量的字母表，并且用 $lr(|cal(X)|)$ 表示其基数。我们还将量子系统 $X$ 与随机变量 $X$ 关联，并使用一个正交归一集合 ${\| x chevron.r}_(x ∈ cal(X))$ 来表示其实现。我们再次将字母表 $cal(X)$ 的元素标记为 ${x}_(x ∈ cal(X))$。

假设我们根据分布 $p_X \( x \)$ 生成随机变量 $X$ 的一个实现 $x$，随后根据某些条件分布生成一个随机量子态。这个过程随后给我们一组 $lr(|cal(X)|)$ 量子信息源（它们中的每一个都如定义 15.1.1 所示）。我们用经典索引 $x$ 对它们进行索引，如果发射的经典索引是 $x$，量子信息源的期望密度算符为 $rho_B^x$。此外，我们施加约束，使得每一个 $rho_B^x$ 具有相同的维数（可以通过将低维态嵌入更大的希尔伯特空间来实现）。因此，这个量子信息源是一个“条件量子信息源”。令 $cal(H)_B$ 和 $B$ 分别表示相应的希尔伯特空间和系统。 与条件量子信息源的量子输出对应的标签。我们称生成的集合为“经典–量子集合”，并说“经典–量子信息源”生成它。经典–量子集合如下：
#eqn("15.48",[$ {p_X \( x \) \, \| x chevron.r chevron.l x \|_X ⊗ rho_B^x}_(x ∈ cal(X)) \, $])
，其中我们将经典态 $\| x chevron.r_X$ 与条件量子信息源的密度算符 $rho_B^x$ 关联起来。上述经典–量子集合的期望密度算符为如下经典–量子态（在第 4.3.4 节讨论）：
#eqn("15.49",[$ rho_(X B) ≡ ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x . $])


经典-量子状态 $rho_(X B)$ 的条件量子熵 $H \( B \| X \)_rho$ 如下：
#eqn("15.50",[$ H \( B \| X \)_rho = ∑_(x ∈ cal(X)) p_X \( x \) H \( rho_B^x \) . $])
 我们可以将每个条件密度算符 $rho_B^x$ 分解为谱分解如下：
#eqn("15.51",[$ ∑_(y ∈ cal(Y)) p_(Y \| X) \( y \| x \) \| y_x chevron.r chevron.l y_x \|_B \, $])
 其中集合 ${y}_(y ∈ cal(Y))$ 的元素标记字母表 $cal(Y)$ 的元素，正交归一集合 ${ \| y_x chevron.r_B }_(y ∈ cal(Y))$ 是 $rho_B^x$ 的特征向量集合，相应的特征值为 ${p_(Y \| X) \( y \| x \)}_(y ∈ cal(Y))$。我们需要 $x$ 来标记正交归一集合 ${ \| y_x chevron.r_B }_(y ∈ cal(Y))$，因为不同密度算符 $rho_B^x$ 的分解可能不同。上述表示法再次具有提示性，因为特征值 $p_(Y \| X) \( y \| x \)$ 对应条件概率，而特征向量集合 ${ \| y_x chevron.r_B }$ 对应于条件于标签 $x$ 的量子态的正交归一集合。 通过这种表示，条件熵 $H \( B \| X \)$ 简化为一个类似于经典条件熵的公式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( B \| X \)$], [$= ∑_(x ∈ cal(X)) p_X \( x \) H \( rho_B^x \)$], text(size: 9.2pt)[(15.52)],
  [$$], [$= ∑_(x ∈ cal(X) \, y ∈ cal(Y)) p_X \( x \) p_(Y \| X) \( y \| x \) log frac(1, p_(Y \| X) \( y \| x \)) .$], text(size: 9.2pt)[(15.53)]
)
]


我们现在考虑当经典–量子信息源发出大量$n$态时。输出态$rho_(X^n B^n)$的密度算符如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$rho_(X^n B^n)$], text(size: 9.2pt)[],
  [$$], [$≡ (rho_(X B))^(⊗ n)$], text(size: 9.2pt)[(15.54)],
  [$$], [$= (∑_(x_1 ∈ cal(X)) p_X \( x_1 \) \| x_1 chevron.r chevron.l x_1 \|_(X_1) ⊗ rho_(B_1)^(x_1)) ⊗ dots.h.c ⊗ (∑_(x_n ∈ cal(X)) p_X \( x_n \) \| x_n chevron.r chevron.l x_n \|_(X_n) ⊗ rho_(B_n)^(x_n))$], text(size: 9.2pt)[(15.55)],
  [$$], [$= ∑_(x_1 \, dots.h \, x_n ∈ cal(X)) p_X \( x_1 \) dots.h.c p_X \( x_n \) \| x_1 chevron.r dots.h.c \| x_n chevron.r chevron.l x_1 \| dots.h.c chevron.l x_n \|_(X^n) ⊗ (rho_(B_1)^(x_1) ⊗ dots.h.c ⊗ rho_(B_n)^(x_n)) .$], text(size: 9.2pt)[(15.56)]
)
]
 我们可以将上述态简记为
#eqn("15.57",[$ ∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) \| x^n chevron.r chevron.l x^n \|_(X^n) ⊗ rho_(B^n)^(x^n) \, $])
 其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_(X^n) \( x^n \)$], [$≡ p_X \( x_1 \) dots.h.c p_X \( x_n \) \,$], text(size: 9.2pt)[(15.58)],
  [$\| x^n chevron.r_(X^n)$], [$≡ \| x_1 chevron.r_(X_1) dots.h.c \| x_n chevron.r_(X_n) \, rho_(B^n)^(x^n) ≡ rho_(B_1)^(x_1) ⊗ dots.h.c ⊗ rho_(B_n)^(x_n) \,$], text(size: 9.2pt)[(15.59)]
)
]
 状态$rho_(B^n)^(x^n)$的谱分解为
#eqn("15.60",[$ rho_(B^n)^(x^n) = ∑_(y^n ∈ cal(Y)^n) p_(Y^n \| X^n) \( y^n \| x^n \) \| y_(x^n)^n chevron.r chevron.l y_(x^n)^n \|_(B^n) \, $])
 其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_(Y^n \| X^n) \( y^n \| x^n \)$], [$≡ p_(Y_1 \| X_1) \( y_1 \| x_1 \) dots.h.c p_(Y_n \| X_n) \( y_n \| x_n \) \,$], text(size: 9.2pt)[(15.61)],
  [$\| y_(x^n)^n chevron.r_(B^n)$], [$≡ \| y_1_(x_1) chevron.r_(B_1) dots.h.c \| y_n_(x_n) chevron.r_(B_n) .$], text(size: 9.2pt)[(15.62)]
)
]
 上述发展是制定弱条件量子典型性和强条件量子典型性定义过程中的一步。



==== 15.2.1　弱条件量子典型性



我们可以“量化”弱经典条件典型性的概念，使其适用于经典-量子信息源。#idxterm("量子典型性！条件的！弱")


#thmbox("定义", "15.2.1", [弱条件典型子空间])[条件典型子空间 $T_(B^n \| x^n)^delta$ 对应于特定的序列 $x^n$ 和一个集合 ${p_X \( x \) \, rho_B^x}$。它是由状态 $\| y_(x^n)^n chevron.r_(B^n)$ 张成的子空间，这些状态的条件样本熵与真实条件量子熵 $delta$ 相近：
#eqn("15.63",[$ T_(B^n \| x^n)^delta ≡ "span"{\| y_(x^n)^n chevron.r_(B^n) : lr(|overline(H) \( y^n \| x^n \) - H \( B \| X \)|) lt.eq delta} \, $])
 其中状态 $\| y_(x^n)^n chevron.r_(B^n)$ 是由密度算符 $rho_B^x$ 的本征态形成的（它们的形式如（15.62）所示），样本熵是针对分布 $p_(Y \| X) \( y \| x \)$ （来自（15.51））计算的。 ]



#thmbox("定义", "15.2.2", [弱条件典型投影算符])[ 投影算符 $Pi_(B^n \| x^n)^delta$ 对应条件典型子空间 $T_(B^n \| x^n)^delta$，其定义如下：
#eqn("15.64",[$ Pi_(B^n \| x^n)^delta ≡ ∑_(y_(x^n)^n ∈ T_delta^(Y^n \| x^n)) \| y_(x^n)^n chevron.r chevron.l y_(x^n)^n \|_(B^n) . $])


]




==== 15.2.2　弱条件典型子空间的属性



弱条件典型子空间#idxterm("典型子空间！有条件地！弱")$T_(B^n \| x^n)^delta$具有几个有用的性质，这些性质是第 14.6 节中讨论的弱条件典型序列性质的“量子化”版本。我们应当指出，对于某个特定序列$x^n$，我们实际上无法说太多关于其性质，但是我们可以对随机序列$X^n$在平均意义上进行描述。因此，其中几个性质给出了随机序列$X^n$的预期行为。量子弱条件典型性的这一约定与第 14.6 节中经典弱条件典型性的约定是相同的。


#thmbox("性质", "15.2.1", [单位概率])[当 $n$ 变大时，我们测量随机量子态 $rho_(B^n)^(X^n)$ 落在条件典型子空间 $T_(B^n \| X^n)^delta$ 的概率的期望值趋近于一：
#eqn("15.65",[$ bb(E)_(X^n) {"Tr"{Pi_(B^n \| X^n)^delta rho_(B^n)^(X^n)}} gt.eq 1 - epsilon \, $])
 对所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 以及足够大的 $n$ 成立。 ]



#thmbox("性质", "15.2.2", [维数指数级较小])[ $delta$ 条件典型子空间的维数 $dim \( T_(B^n \| x^n)^delta \)$ 相比于整个量子态空间的维数 $lr(|cal(Y)|)^n$ 对于大多数经典–量子源来说是指数级较小的。我们正式陈述这个性质如下：
#eqn("15.66",[$ "Tr"{Pi_(B^n \| x^n)^delta} lt.eq 2^(n (H \( B \| X \) + delta)) . $])
 我们也可以从下方界定 $delta$ 条件典型子空间的维数 $dim \( T_(B^n \| x^n)^delta \)$：
#eqn("15.67",[$ bb(E)_(X^n) {"Tr"{Pi_(B^n \| X^n)^delta}} gt.eq (1 - epsilon) 2^(n (H \( B \| X \) - delta)) \, $])
 对于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$，以及足够大的 $n$。 ]



#thmbox("性质", "15.2.3", [等分配])[ 当投影到条件典型子空间时，密度算符 $rho_(B^n)^(x^n)$ 大致呈现最大混态：
#eqn("15.68",[$ 2^(- n (H \( B \| X \) + delta)) Pi_(B^n \| x^n)^delta lt.eq Pi_(B^n \| x^n)^delta rho_(B^n)^(x^n) Pi_(B^n \| x^n)^delta lt.eq 2^(- n (H \( B \| X \) - delta)) Pi_(B^n \| x^n)^delta . $])


]



#exer("15.2.1")[ 证明以上三条关于弱条件量子典型性的性质。 ]




==== 15.2.3　强条件量子典型性



我们现在发展强条件量子#idxterm("量子典型性！条件的！强")典型性的概念。这个概念同样适用于一个集合，或者像那样的经典–量子状态 如（15.49）所示。然而，它不同于弱条件量子典型性，因为我们可以证明关于条件量子系统渐近行为的更强陈述 （就像我们在第 14.9 节中对经典情况所做的那样）。我们本节开始时用一个例子来建立我们的直觉。然后我们给出强条件量子典型性的正式定义，最后证明强条件典型子空间的一些性质。

回想一下第 14.7 节的例子。以与该例子类似的方式，我们可以根据以下分布从字母表 ${0 \, 1 \, 2}$ 中抽取一个序列：
#eqn("15.69",[$ p_X \( 0 \) = 1 / 4 \, p_X \( 1 \) = 1 / 4 \, p_X \( 2 \) = 1 / 2 . $])
 一个可能的实现序列如下：
#eqn("15.70",[$ 201020102212 . $])
 上述序列有四个“零”，三个“ 一”，和五个“ 二”，因此该序列的经验分布为 $(1 \/ 3 \, 1 \/ 4 \, 5 \/ 12)$，其与（15.69）中的真实分布的最大偏差为 $1 \/ 12$。

对于上述序列中的每个符号，我们可以根据经典索引是$0$、$1$还是$2$，从三个量子信息源中的一个抽取。假设第一个量子信息源的期望密度算符是$rho^0$，第二个是$rho^1$，第三个是$rho^2$。那么由此得到的量子态序列的密度算符如下：
#eqn("15.71",[$ rho_(B_1)^2 ⊗ rho_(B_2)^0 ⊗ rho_(B_3)^1 ⊗ rho_(B_4)^0 ⊗ rho_(B_5)^2 ⊗ rho_(B_6)^0 ⊗ rho_(B_7)^1 ⊗ rho_(B_8)^0 ⊗ rho_(B_9)^2 ⊗ rho_(B_10)^2 ⊗ rho_(B_11)^1 ⊗ rho_(B_12)^2 \, $])
，下标如常标记系统。因此，系统$B_1$、$B_5$、$B_9$、$B_10$和$B_12$的状态等于五个$rho^2$的副本，系统$B_2$、$B_4$、$B_6$和$B_8$的状态等于四个$rho^0$的副本，系统$B_3$、$B_7$和$B_11$的状态等于三个$rho^1$的副本。设$I_x$为一个 为每个 $x ∈ {0 \, 1 \, 2}$ 设置指示器，以便 $I_x$ 包含序列中所有符号等于 $x$ 的索引。在上述示例中，
#eqn("15.72",[$ I_0 = {2 \, 4 \, 6 \, 8} \, I_1 = {3 \, 7 \, 11} \, I_2 = {1 \, 5 \, 9 \, 10 \, 12} . $])
 这些集合作为将所有相同的密度算符分组的一种方式，因为它们对应相同的经典符号，如果我们希望在渐近情形下考虑测度集中效应，这是很重要的。作为视觉辅助，如果我们希望看到具有相同密度算符的系统被分组，我们可以对（15.71）中的密度算符序列进行排列：
#eqn("15.73",[$ rho_(B_2)^0 ⊗ rho_(B_4)^0 ⊗ rho_(B_6)^0 ⊗ rho_(B_8)^0 ⊗ rho_(B_3)^1 ⊗ rho_(B_7)^1 ⊗ rho_(B_11)^1 ⊗ rho_(B_1)^2 ⊗ rho_(B_5)^2 ⊗ rho_(B_9)^2 ⊗ rho_(B_10)^2 ⊗ rho_(B_12)^2 . $])
 对于密度算符为 $rho^0$ 的前四个系统，有一个典型投影算符，对于密度算符为 $rho^1$ 的接下来的三个系统，有一个不同的典型投影算符，而对于 最后五个具有密度算符 $rho^2$ 的系统（然而，上述量子序列的长度显然不足以观察到任何测度集中效应！）。因此，指示集合 $I_x$ 用于识别哪些系统具有相同的密度算符，以便我们确定特定典型投影应作用于哪些系统。

这个例子有助于构建我们对强条件量子典型性的直觉，现在我们可以开始说明在渐近情形下会有什么预期。假设原始的经典序列很大且高度典型，因此它大约有$n \/ 4$个“零”的出现，$n \/ 4$个“一”的出现，以及$n \/ 2$个“二”的出现。然后我们会期望当$n$足够大时，大数定律会对$n \/ 4$和$n \/ 2$起作用。因此，我们可以使用经典序列来识别哪些量子系统具有相同的密度算符，并对这些量子系统的每个子集应用一个典型投影算符。然后只要$n$足够大，典型子空间的所有有用渐近性质都适用。

我们现在可以陈述强条件典型子空间和强条件典型投影的定义，并通过利用典型子空间的性质来证明它们的一些渐近性质。


#thmbox("定义", "15.2.3", [强条件典型子空间])[ 强条件典型子空间对应于序列 $x^n$ 和集合 ${p_X \( x \) \, rho_B^x}$。令每个状态 $rho_B^x$ 的谱分解如（15.51）中所示，分布为 $p_(Y \| X) \( y \| x \)$，相应的特征态为 $\| y_x chevron.r$。则强条件典型子空间 $T_(B^n \| x^n)^delta$ 如下：
#eqn("15.74",[$ T_(B^n \| x^n)^delta ≡ "span"{⨂_(x ∈ cal(X)) \| y_x^(I_x) chevron.r_(B^(I_x)) : ∀ x \, y^(I_x) ∈ T_delta^((Y \| x)^(lr(|I_x|)))} \, $])
，其中 $I_x ≡ {i : x_i = x}$ 是一个指示集合，用来选择序列 $x^n$ 中的索引 $i$，这些索引对应的第 $i$ 个符号 $x_i$ 等于 $x ∈ cal(X)$；$B^(I_x)$ 用于选择系统 $B^n$ 中的子集，其中经典序列 $x^n$ 等于符号 $x$；$\| y_x^(I_x) chevron.r$ 是来自集合 ${\| y_x chevron.r}$ 的某些状态串；$y^(I_x)$ 是对应于该状态串的经典串；$Y \| x$ 是一个随机变量，其分布为 $p_(Y \| X) \( y \| x \)$，而 $lr(|I_x|)$ 是指示器集合 $I_x$ 的基数。]



#thmbox("定义", "15.2.4", [强条件典型投影算子])[强条件典型投影算子对应于一个序列 $x^n$ 和一个集合 ${p_X \( x \) \, rho_B^x}$。它是集合中每个状态 $rho_B^x$ 的典型投影算子的张量积：
#eqn("15.75",[$ Pi_(B^n \| x^n)^delta ≡ ⨂_(x ∈ cal(X)) Pi_(B^(I_x))^(rho_x \, delta) \, $])
 其中 $I_x$ 在定义 $med$ 定义 15.2.3 中给出，并且 $B^(I_x)$ 表示某个特定典型投影算子所投影的系统 $rho_x$。#footnote[在下标中使用条件密度算子与本章中我们的一般惯例有些不同，但在此明确指示哪个密度算子对应于典型投影算子是有用的。] ]




==== 15.2.4　强条件典型子空间的性质



强条件典型子空间具有几个有用的渐近性质，类似于我们之前看到的，而证明它们的策略与我们在第 14.9.3 节中证明强条件典型集合的类似性质的方式相似。假设我们从概率分布 $p_X \( x \)$ 中抽取一个序列 $x^n$，并且我们可以抽取任意多的样本，以使得序列 $x^n$ 很可能是强典型的，并且每个符号 $x$ 的出现次数 $N \( x \| x^n \)$ 可以任意大。那么对于强典型的 $x^n$ 和每个大的 $N \( x \| x^n \)$，以下性质成立。


#thmbox("性质", "15.2.4", [单位概率])[我们测量量子态 $rho_(B^n)^(x^n)$ 位于条件典型子空间 $T_(B^n \| x^n)^delta$ 的概率具有以下下界：
#eqn("15.76",[$ "Tr"{Pi_(B^n \| x^n)^delta rho_(B^n)^(x^n)} gt.eq 1 - epsilon \, $])
，适用于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 以及足够大的 $n$。 ]



#thmbox("性质", "15.2.5", [维度指数级更小])[ $delta$-条件典型子空间的维度 $dim \( T_(B^n \| x^n)^delta \)$ 比整个量子态空间的维度 $lr(|B|)^n$ 指数级更小，除了那些所有密度算符都是最大混合态的经典-量子信息源之外。我们将该性质正式表述如下：
#eqn("15.77",[$ "Tr"{Pi_(B^n \| x^n)^delta} lt.eq 2^(n (H \( B \| X \) + delta^(''))) \, $])
，其中 $delta^('')$ 在（15.92）中给出。 我们也可以从下界限制 $delta$-条件典型子空间的维度 $dim \( T_delta^(Y^n \| x^n) \)$：
#eqn("15.78",[$ "Tr"{Pi_(B^n \| x^n)^delta} gt.eq (1 - epsilon) 2^(n (H \( B \| X \) - delta^(''))) \, $])
 对所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 和足够大的 $n$ 成立。 ]



#thmbox("性质", "15.2.6", [均分])[当态 $rho_(B^n)^(x^n)$ 投影到强态时，近似是最大混合状态 条件典型子空间：
#eqn("15.79",[$ 2^(- n (H \( B \| X \) + delta^(''))) Pi_(B^n \| x^n)^delta lt.eq Pi_(B^n \| x^n)^delta rho_(B^n)^(x^n) Pi_(B^n \| x^n)^delta lt.eq 2^(- n (H \( B \| X \) - delta^(''))) Pi_(B^n \| x^n)^delta \, $])
 其中 $delta^('')$ 见于 （15.92）。 ]




==== 15.2.5　强条件典型子空间性质的证明




#proofblock[该性质的证明类似于强条件典型集性质 14.9.1 的证明。由于我们处理的是独立同分布分布，我们可以在不丢失一般性的情况下假设序列 $x^n$ 在字母表上的顺序为 $cal(X)$。我们将 $cal(X)$ 的元素写作 $a_1$， …， $a_(lr(|cal(X)|))$。那么字典序意味着我们可以将量子态序列 $rho_(x^n)$ 写成如下：
#eqn("15.80",[$ rho_(x^n) = underbrace(rho_(a_1) ⊗ dots.h.c ⊗ rho_(a_1), N \( a_1 \| x^n \)) ⊗ underbrace(rho_(a_2) ⊗ dots.h.c ⊗ rho_(a_2), N \( a_2 \| x^n \)) ⊗ dots.h.c ⊗ underbrace(rho_(a_(lr(|cal(X)|))) ⊗ dots.h.c ⊗ rho_(a_(lr(|cal(X)|))), N \( a_(lr(|cal(X)|)) \| x^n \)) . $])
 由此可得 $N \( a_i \| x^n \) gt.eq n (p_X \( a_i \) - delta')$ 由 $x^n$ 的典型性推导出，因此对于每个长度为 $N \( a_i \| x^n \)$ 的块 $a_i dots.h.c a_i$ 的大数定律就适用。该系统的强条件典型投影子 $Pi_(B^n \| x^n)^delta$ 如下：
#eqn("15.81",[$ Pi_(B^n \| x^n)^delta ≡ ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) \, $])
 因为我们假设了序列 $x^n$ 中符号的词典序排列。上面张量积中的每个投影算符 $Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta)$ 在 $N \( x \| x^n \) ≈ n p_X \( x \)$ 变得非常大时，都是密度算符 $rho_x$ 的典型投影算符。然后我们可以对这些典型投影算符中的每一个应用单位概率性质（性质 15.1.1），因此得出 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(B^n \| x^n)^delta rho_(B^n)^(x^n)}$], [$= "Tr"{⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) rho_x^(⊗ N \( x \| x^n \))}$], text(size: 9.2pt)[(15.82)],
  [$$], [$= product_(x ∈ cal(X)) "Tr"{Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) rho_x^(⊗ N \( x \| x^n \))}$], text(size: 9.2pt)[(15.83)],
  [$$], [$gt.eq (1 - epsilon)^(lr(|cal(X)|))$], text(size: 9.2pt)[(15.84)],
  [$$], [$gt.eq 1 - lr(|cal(X)|) epsilon \,$], text(size: 9.2pt)[(15.85)]
)
]
 从而完成证明。]



#proofblock[我们首先不失一般性地假设我们可以按字典顺序将状态 $rho_(B^n)^(x^n)$ 写成（15.80）中的形式。然后强条件典型投影算子再次如（15.81）所示。由此可得 
#eqn("15.86",[$ Pi_(B^n \| x^n)^delta rho_(x^n) Pi_(B^n \| x^n)^delta = ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) rho_x^(⊗ N \( x \| x^n \)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) . $])
 我们可以对每个典型投影算子 $Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta)$ 应用典型子空间的等分性质（性质 15.1.3）：
#eqmulti("15.87",[$ ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) 2^(- N \( x \| x^n \) (H (rho_x) + c delta)) lt.eq ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) rho_x^(⊗ N \( x \| x^n \)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta)\
lt.eq ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) 2^(- N \( x \| x^n \) (H (rho_x) - c delta)) . $])
 下面的不等式成立，因为序列 $x^n$ 如定义 14.7.2 所定义是强典型的：
#eqmulti("15.88",[$ ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) 2^(- n (p_X \( x \) + delta') (H \( rho_x \) + c delta)) lt.eq Pi_(B^n \| x^n)^delta rho_(x^n) Pi_(B^n \| x^n)^delta\
lt.eq ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) 2^(- n (p_X \( x \) - delta') (H \( rho_x \) - c delta)) . $])
 我们可以从张量积中提取每一项 $2^(- n (p_X \( x \) + delta') (H \( rho_x \) + c delta))$ ：
#eqmulti("15.89",[$ product_(x ∈ cal(X)) 2^(- n (p_X \( x \) + delta') (H \( rho_x \) + c delta)) ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) lt.eq Pi_(B^n \| x^n)^delta rho_(x^n) Pi_(B^n \| x^n)^delta\
lt.eq product_(x ∈ cal(X)) 2^(- n (p_X \( x \) - delta') (H \( rho_x \) - c delta)) ⨂_(x ∈ cal(X)) Pi_(B^(N \( x \| x^n \)))^(rho_x \, delta) . $])
 然后我们将 $lr(|cal(X)|)$ 项 $2^(- n (p_X \( x \) + delta') (H (rho_x) + c delta))$ 展开：
#eqmulti("15.90",[$ 2^(- n (H \( B \| X \) + ∑_x (H \( rho_x \) delta' + c p_X \( x \) delta + c delta delta'))) Pi_(B^n \| x^n)^delta lt.eq Pi_(B^n \| x^n)^delta rho_(x^n) Pi_(B^n \| x^n)^delta\
lt.eq 2^(- n (H \( B \| X \) + ∑_x c delta delta' - H (rho_x) delta' - c p_X \( x \) delta)) Pi_(B^n \| x^n)^delta . $])
 下面的最后一步成立，因为 $∑_x p_X \( x \) = 1$ 并且因为界 $∑ H \( rho_x \) lt.eq lr(|cal(X)|) log d$ 适用，其中 $d$ 是密度算子 $rho_x$ 的维数：
#eqn("15.91",[$ 2^(- n (H \( B \| X \) + delta^(''))) Pi_(B^n \| x^n)^delta lt.eq Pi_(B^n \| x^n)^delta rho_(x^n) Pi_(B^n \| x^n)^delta lt.eq 2^(- n (H \( B \| X \) - delta^(''))) Pi_(B^n \| x^n)^delta \, $])
 其中 
#eqn("15.92",[$ delta^('') ≡ delta' lr(|cal(X)|) log d + c delta + lr(|cal(X)|) c delta delta' . $])
 证明完毕。 结束证明


#exer("15.2.2")[ 证明性质 15.2.5。 ]




==== 15.2.6　强条件与边缘量子典型性



我们通过证明一个最终性质来结束关于强条件量子典型性的这一部分，该性质适用于从一个集合中抽取的态以及该集合的期望密度算符的典型子空间。


#thmbox("性质", "15.2.7", none)[ 考虑一个形式为 ${p_X \( x \) \, rho_x}$ 的集合，其期望密度算符为 $rho ≡ ∑_x p_X \( x \) rho_x$。假设 $x^n$ 是关于分布 $p_X \( x \)$ 的强典型序列，并产生条件密度算符 $rho_(x^n)$。那么在 $rho$ 的强典型子空间中测量 $rho_(x^n)$ 的概率很高：
#eqn("15.93",[$ "Tr"{Pi_(rho \, delta)^n rho_(x^n)} gt.eq 1 - epsilon \, $])
 对于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$，以及足够大的 $n$，其中典型投影算符 $Pi_(rho \, delta)^n$ 是关于密度算符 $rho$ 定义的。 ]



#proofblock[令期望密度算符具有以下谱分解：
#eqn("15.94",[$ rho = ∑_z p_Z \( z \) \| z chevron.r chevron.l z \| . $])
 我们将“捏合”操作定义为相对于基${\| z chevron.r}$的去相干化：
#eqn("15.95",[$ sigma arrow.r Delta \( sigma \) ≡ ∑_z \| z chevron.r chevron.l z \| sigma \| z chevron.r chevron.l z \| . $])
 令$overline(rho)_x$表示条件密度算符$rho_x$的捏合版本：
#eqn("15.96",[$ overline(rho)_x ≡ Delta \( rho_x \) = ∑_z \| z chevron.r chevron.l z \| rho_x \| z chevron.r chevron.l z \| = ∑_z p_(Z \| X) \( z \| x \) \| z chevron.r chevron.l z \| \, $])
 其中$p_(Z \| X) \( z \| x \) ≡ chevron.l z \| rho_x \| z chevron.r$。这种捏合是证明的关键洞见，因为所有捏合后的密度算符$overline(rho)_x$具有共同的特征基，从而分析可以从量子问题简化为利用强边际、条件和联合典型性性质的经典问题。利用上述定义，可以得到以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(rho \, delta)^n rho_(x^n)}$], [$= "Tr"{∑_(z^n ∈ T_delta^(Z^n)) \| z^n chevron.r chevron.l z^n \| rho_(x^n)}$], text(size: 9.2pt)[(15.97)],
  [$$], [$= "Tr"{∑_(z^n ∈ T_delta^(Z^n)) \| z^n chevron.r ⟨z^n \| z^n⟩ chevron.l z^n \| rho_(x^n)}$], text(size: 9.2pt)[(15.98)],
  [$$], [$= "Tr"{∑_(z^n ∈ T_delta^(Z^n)) \| z^n chevron.r chevron.l z^n \| rho_(x^n) \| z^n chevron.r chevron.l z^n \|}$], text(size: 9.2pt)[(15.99)],
  [$$], [$= "Tr"{∑_(z^n ∈ T_delta^(Z^n)) p_(Z^n \| X^n) \( z^n \| x^n \) \| z^n chevron.r chevron.l z^n \|}$], text(size: 9.2pt)[(15.100)],
  [$$], [$= ∑_(z^n ∈ T_delta^(Z^n)) p_(Z^n \| X^n) \( z^n \| x^n \) .$], text(size: 9.2pt)[(15.101)]
)
]
 第一个等号来自典型投影算符$Pi_(rho \, delta)^n$的定义。 第二个等式成立是因为 $\| z^n chevron.r chevron.l z^n \|$ 是一个投影算子，第三个等式成立是由于迹的线性性和循环性。第四个等式成立是因为 
#eqn("15.102",[$ chevron.l z^n \| rho_(x^n) \| z^n chevron.r = product_(i = 1)^n ⟨z_i\| rho_(x_i) \|z_i⟩ = product_(i = 1)^n p_(Z \| X) (z_i \| x_i) ≡ p_(Z^n \| X^n) \( z^n \| x^n \) . $])
。现在考虑这个最终表达式 $∑_(z^n ∈ T_delta^(Z^n)) p_(Z^n \| X^n) \( z^n \| x^n \)$。它等于随机条件序列 $Z^n \| x^n$ 属于 $p_Z \( z \)$ 的典型集合的概率：
#eqn("15.103",[$ Pr {Z^n \| x^n ∈ T_delta^(Z^n)} . $])
 通过选择 $n$ 足够大，大数定律保证随机条件序列 $Z^n \| x^n$ 很有可能（对于任意 $epsilon > 0$ ，概率大于 $1 - epsilon$）属于某个 $delta'$ 的条件典型集合 $T_(delta')^(Z^n \| x^n)$。由此可得，该条件序列在无条件典型集合 $T_delta^(Z^n)$ 中具有很高的概率，因为我们假设序列 $x^n$ 是强典型的，并且引理 14.9.1 说明序列 $z^n$ 是 如果 $x^n$ 是强典型的且 $z^n$ 是强条件典型的，则无条件典型。]




=== 15.3　量子系统类型方法



本章我们的最终发展是建立量子领域中的类型方法，而第 14.7 节的经典工具有一个直接的推广。

我们可以将$n$个量子位的希尔伯特空间划分成不同类型类的子空间，就像我们可以将所有序列的集合划分成不同类型类一样。例如，考虑三个量子比特的希尔伯特空间。计算基是整个三个量子比特希尔伯特空间的正交归一基：
#eqn("15.104",[$ {\| 000 chevron.r \, \| 001 chevron.r \, \| 010 chevron.r \, \| 011 chevron.r \, \| 100 chevron.r \, \| 101 chevron.r \, \| 110 chevron.r \, \| 111 chevron.r} . $])
 然后具有相同汉明权的计算基态形成每个类型类子空间的基。因此，对于上述例子，类型类子空间如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$T_0$], [$≡ {\| 000 chevron.r} \,$], text(size: 9.2pt)[(15.105)],
  [$T_1$], [$≡ {\| 001 chevron.r \, \| 010 chevron.r \, \| 100 chevron.r} \,$], text(size: 9.2pt)[(15.106)],
  [$T_2$], [$≡ {\| 011 chevron.r \, \| 101 chevron.r \, \| 110 chevron.r} \,$], text(size: 9.2pt)[(15.107)],
  [$T_3$], [$≡ {\| 111 chevron.r} \,$], text(size: 9.2pt)[(15.108)]
)
]
 而投影到不同类型类子空间的投影算符如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_0$], [$≡ \| 000 chevron.r chevron.l 000 \| \,$], text(size: 9.2pt)[(15.109)],
  [$Pi_1$], [$≡ \| 001 chevron.r chevron.l 001 \| + \| 010 chevron.r chevron.l 010 \| + \| 100 chevron.r chevron.l 100 \| \,$], text(size: 9.2pt)[(15.110)],
  [$Pi_2$], [$≡ \| 011 chevron.r chevron.l 011 \| + \| 101 chevron.r chevron.l 101 \| + \| 110 chevron.r chevron.l 110 \| \,$], text(size: 9.2pt)[(15.111)],
  [$Pi_3$], [$≡ \| 111 chevron.r chevron.l 111 \| .$], text(size: 9.2pt)[(15.112)]
)
]


我们可以使用类型方法，将上述示例推广到$n$重的量子比特系统张量积。


#thmbox("定义", "15.3.1", [类型类子空间])[ #idxterm("类型 类！子空间") 类型类子空间是由所有具有相同类型的状态所生成的子空间：
#eqn("15.113",[$ T_(A^n)^t ≡ "span"{\| x^n chevron.r_(A^n) : x^n ∈ T_t^(X^n)} \, $])
 其中左侧的符号 $T_(A^n)^t$ 表示类型类子空间，右侧的符号 $T_t^(X^n)$ 表示经典序列 $x^n$ 的类型类。 ]



#thmbox("定义", "15.3.2", [类型类投影器])[ 设 $Pi_(A^n)^t$ 表示类型类子空间 #idxterm("类型 类！投影器") 投影器: 
#eqn("15.114",[$ Pi_(A^n)^t ≡ ∑_(x^n ∈ T_t^(X^n)) \| x^n chevron.r chevron.l x^n \|_(A^n) . $])


]



#thmbox("性质", "15.3.1", [带类型类投影算子的单位算符分解])[所有类型类投影算子的总和在完整希尔伯特空间 $cal(H)_(A^n)$ 上构成单位算符的分解，对于 $n$ 个 qudits：
#eqn("15.115",[$ I_(A^n) = ∑_t Pi_(A^n)^t \, $])
 其中 $I_(A^n)$ 是 $cal(H)_(A^n)$ 上的单位算符。 ]



#thmbox("定义", "15.3.3", [最大混合类型类状态])[ 与类型类子空间投影算符成正比的最大混合密度算符是
#eqn("15.116",[$ pi_(A^n)^t ≡ D_t^(- 1) Pi_(A^n)^t \, $])
 其中 $D_t$ 是类型类的维数：
#eqn("15.117",[$ D_t ≡ "Tr"{Pi_(A^n)^t} . $])


]


回想一下定义 14.7.4，$delta$-典型类型是指其经验分布与真实分布的最大偏差为 $delta$ 的类型，并且 $tau_delta$ 是所有 $delta$-典型类型的集合。对于量子情况，我们确定一个类型与真实分布 $p_X \( x \)$（这是由密度算符 $rho$ 的谱分解得到的分布）之间的最大偏差 $delta$。这个定义允许我们将 $rho$ 的强 $delta$-典型子空间投影算符 $Pi_(A^n)^delta$ 写成所有 $delta$-典型类型类投影算符 $Pi_(A^n)^t$ 的和：
#eqn("15.118",[$ Pi_(A^n)^delta = ∑_(t ∈ tau_delta) Pi_(A^n)^t . $])


量子香农理论中的一些协议，例如第19章中的纠缠浓缩，利用了上述典型子空间投影算符按类型的分解。这类协议的工作方式首先是在多个状态副本上执行典型子空间测量，而该测量以高概率成功。协议中的一方然后执行类型类测量${Pi_(A^n)^t}_t$。如果我们希望状态在类型类中的状态上具有均匀分布，我们就在协议中执行这个后者测量。人们可能最初会认为剩余状态的维数不会特别大，但实际上，由于我们可以获得任何典型类型类投影算符维数的以下有用下界，因此维数实际上是很大的。


#thmbox("性质", "15.3.2", [典型类型投影算子的最小维数])[ 假设 $p_X \( x \)$ 是密度算子 $rho$ 的谱分解所得的分布，并且 $tau_delta$ 收集了所有与分布 $p_X \( x \)$ 最大偏差为 $delta$ 的类型类子空间。则对于任意类型 $t ∈ tau_delta$ 并且当 $n$ 足够大时，我们可以将类型类投影算子 $Pi_(A^n)^t$ 的维数从下方界定如下：
#eqn("15.119",[$ "Tr"{Pi_(A^n)^t} gt.eq 2^(n \[ H \( rho \) - eta \( d delta \) - d 1 / n log (n + 1) \]) \, $])
 其中 $d$ 是 $rho$ 作用的希尔伯特空间的维数，函数 $eta \( d delta \) arrow.r 0$ 定义为 $delta arrow.r 0$。 ]



#proofblock[证明可以直接通过利用前一章的性质 14.7.5 得出。 ]




=== 15.4　结论语



本章讨论了在独立同分布（i.i.d.）情形下量子信息的渐近性质。主要的技术发展是典型子空间的概念，我们在这里的方法只是简单地将上一章中典型集合的定义“量子化”。典型子空间具有与典型集合类似的性质——当副本数量趋于无穷大时，多份密度算符落在典型子空间中的概率趋近于一，典型子空间的维度比完整希尔伯特空间的维度指数级更小，并且多份密度算符在典型子空间上近似呈最大混态。本章的其余内容涉及将这些思想扩展到条件量子典型性。

本章的内容在这里是为了提供一个严谨的基础，以便我们日后可以快速引用。在掌握了本章的结果以及接下来两章的工具之后，我们将做好准备去证明量子香农理论中的许多重要结果。



=== 15.5　历史与延伸阅读



Ohya 和 Petz（1993）提出了典型子空间的概念，后来 Schumacher（1995）在证明以他命名的量子数据压缩定理时独立提出了该概念。Holevo（1998）以及 Schumacher 和 Westmoreland（1997）引入了条件典型子空间，以证明 HSW 编码定理。Winter 的论文是证明量子典型性若干性质的一个很好的来源（Winter(1999b)）。Nielsen 和 Chuang（2000）使用弱条件量子典型性来证明 HSW 定理。Bennett 等（2002）以及 Holevo (2002b)引入了频率典型（或强典型）子空间到量子信息理论中，以证明受纠缠辅助的经典容量定理。Devetak 在（Devetak, 2005）的附录 B 中使用强典型性来证明 HSW 编码定理。]

