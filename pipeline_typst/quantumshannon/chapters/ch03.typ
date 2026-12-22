#import "../template.typ": *
== 第 3 章　无噪量子理论

最简单的量子系统是物理量子比特或简称为#emph("qubit")（量子比特）。量子比特是一个双能级量子系统——例如量子比特系统可以是电子的自旋、光子的偏振，或者具有基态和激发态的双能级原子。在本章中，我们并不过多关心物理实现，而是专注于量子理论的数学公设以及我们能够对量子比特施加的操作。从量子比特出发，我们进而研究物理的#emph("qudits")（量子dit）。量子dit是具有 $d$ 个能级的量子系统，它们是量子比特的重要推广。同样，我们不讨论量子dit的物理实现。

噪声会影响量子系统，我们必须理解量子理论中对噪声进行建模的方法，因为我们的最终目标是构建用于保护量子系统免受噪声有害影响的方案。在第 1 章中，我们曾讨论过自然界中存在的不同类型的噪声。第一种、也是或许更容易理解的噪声，是由我们对给定场景缺乏信息而引起的。我们在赌场中会观察到这种类型的噪声，无论是每次洗牌还是掷骰子。这些事件是随机的，概率论的随机变量对它们进行建模，因为结果是不可预测的。这种噪声与所有经典信息处理系统中的噪声相同。

另一方面，量子理论具有一种根本不同的噪声。量子噪声是自然界固有的，并非由于我们缺乏信息，而是由自然界本身所致。这种类型噪声的一个例子是由测不准原理导致的“海森堡噪声”。如果我们通过对给定粒子进行精确测量来获知其动量，那么我们对其位置将一无所知——对其位置的测量将给出随机的结果。类似地，如果我们通过精确测量得知一个光子的直线偏振，那么未来对其对角偏振的测量将给出随机的结果。保持这两种类型噪声之间的区别清晰是非常重要的。

我们在本章中探讨量子理论的公设，并对量子比特给予特别关注。这些公设适用于与宇宙中所有其他事物隔离的封闭量子系统。我们将这第一章命名为“无噪声量子理论”，因为封闭量子系统不与其周围环境相互作用，因此不会遭受破坏和信息丢失。与周围系统的相互作用可能会导致我们上面所描述的经典意义上的信息丢失。封闭量子系统确实会经历某种类型的量子噪声，例如来自测不准原理和测量行为的噪声，因为它们服从量子理论的公设。因此，“无噪声量子理论”这一名称表明了所讨论的量子系统的封闭、理想性质。

本章介绍了量子理论的四条公设。量子理论的数学工具依赖于线性代数的基础——复数向量和矩阵。初看起来，为了在量子理论中描述一个物理系统而需要引入线性代数的机制似乎很奇怪，但事实证明，这种描述使用了最简单的一套数学工具来预测量子系统所表现出的现象。量子理论的一个标志是某些操作彼此不对易，而矩阵正是捕捉这种不对易性概念的最简单的数学对象。



=== 3.1　Overview



我们首先简要概述如何使用量子系统处理信息。这通常包含三个步骤：态制备、量子操作和测量。态制备是指将量子系统初始化为某个初始态，具体取决于我们希望量子系统执行什么操作。可能会有某种经典控制设备来初始化量子系统的状态。请注意，此步骤的输入系统是经典系统，输出系统则是量子系统。在初始化量子系统的状态之后，我们执行一些使其状态演化的量子操作。在这个阶段，我们可以利用量子效应来增强信息处理能力。此步骤的输入和输出系统都是量子的。最后，我们需要某种方式来读出计算结果，我们可以通过测量来做到这一点。此步骤的输入系统是量子的，输出则是经典的。图 3.1 描绘了所有这些步骤。在一个量子通信协议中，处于不同空间位置的各方可能会执行这些步骤的不同部分，而我们所关注的是追踪实现该通信协议所需的非局域资源。第 3.2 节描述了量子态（从而也描述了态制备），第 3.3 节描述了量子态的无噪演化，而第 3.4 节描述了“读出”或测量。目前，我们假设可以完美地执行所有这些步骤，随后的章节将讨论如何纳入噪声的影响。
#fig("3.1", [典型的无噪量子信息处理协议中的所有步骤。经典控制（由左侧的粗黑线表示）初始化量子系统的态。随后，该量子系统按照某种酉操作（在第 3.3 节中描述）演化。最后一步是测量，从量子系统中读出某些经典数据 $m$。])[#image("/figures/F00471.png", width: 100%)]




=== 3.2　量子比特



最简单的量子系统是一个二能级系统：物理量子比特。令 $\| 0 chevron.r$ 表示该系统的一种可能状态。左侧的竖线和右侧的尖括号表示我们正在使用狄拉克符号来表示该态。狄拉克符号在量子理论中进行计算时具有一些优势，随着我们的深入展开，我们将重点介绍其中一些优势。令 $\| 1 chevron.r$ 表示该量子比特的另一种可能状态。我们可以通过以下映射将经典比特或#emph("cbit")编码到一个量子比特中：
#eqn("3.1",[$ 0 arrow.r \| 0 chevron.r \, 1 arrow.r \| 1 chevron.r . $])


到目前为止，我们上面的描述中没有任何东西能够区分经典比特和量子比特，除了我们在比特值周围放置的花哨的竖线和尖括号。然而，量子理论预测上述状态并不是量子比特仅有的可能状态。由于量子理论是一个线性理论，上述两个态的任意_叠加_（线性组合）也是可能的。简而言之，量子理论的线性性源于控制量子系统演化的薛定谔方程的线性性。#footnote[我们不会在这本书中给出薛定谔方程，而是专注于量子理论的“量子信息”呈现形式。如果你感兴趣，格里菲斯的量子力学教材从薛定谔方程出发介绍了量子理论 （Griffiths, 1995）。] 一个一般的无噪量子比特可以处于以下状态：
#eqn("3.2",[$ \| psi chevron.r ≡ alpha \| 0 chevron.r + beta \| 1 chevron.r \, $])
 其中系数 $alpha$ 和 $beta$ 是模为 1 的任意复数：$lr(|alpha|)^2 + lr(|beta|)^2 = 1 .$ 系数 $alpha$ 和 $beta$ 是#idxterm("概率振幅")_概率幅_——它们本身不是概率，但它们确实允许我们计算概率。单位模约束导致了量子理论的_波恩规则_（概率解释）#idxterm("出生规则")，当我们引入测量公设时，我们会对这个约束和概率幅做更多讨论。

叠加态的可能性#idxterm("叠加")表明，我们无法用各自的经典比特 $0$ 和 $1$ 的布尔代数来表示状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$，因为布尔代数不允许叠加态。相反，我们需要借助_线性代数_的数学来描述这些状态。起初，定义状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 的向量表示是有益的：
#eqn("3.3",[$ \| 0 chevron.r ≡ mat(delim: "[", 1; 0) \, \| 1 chevron.r ≡ mat(delim: "[", 0; 1) . $])
 在狄拉克符号的语言中，$\| 0 chevron.r$ 和 $\| 1 chevron.r$ 态被称为“右矢”（ket），起初最好把它们仅仅看作列向量。于是，（3.2）中的叠加态可以表示为以下二维向量：
#eqn("3.4",[$ \| psi chevron.r = alpha \| 0 chevron.r + beta \| 1 chevron.r = mat(delim: "[", alpha; beta) . $])
 用向量表示量子态有助于理解支撑该理论的一些数学，但事实证明，为了我们的目的，直接使用狄拉克符号要有用得多。我们暂时给出向量表示，但在后文中，我们将专门使用狄拉克符号。

_布洛赫球面_#idxterm("布洛赫球")（如 图 3.2 所示）为可视化量子比特提供了一种极有价值的方法。考虑任意两个相差一个全局相位的等价量子比特。例如，这两个量子比特可以表示为
#eqn("3.5",[$ \| psi_0 chevron.r ≡ \| psi chevron.r \, \| psi_1 chevron.r ≡ e^(i chi) \| psi chevron.r \, $])
，其中 $0 lt.eq chi < 2 pi$。这两个量子比特是物理上等价的，因为当我们对它们进行测量时，它们会给出相同的物理结果（当我们引入 第 3.4 节 中的测量公设时，将会对此进行更多讨论）。假设概率幅 $alpha$ 和 $beta$ 具有以下复数表示：
#eqn("3.6",[$ alpha = r_0 e^(i phi_0) \, beta = r_1 e^(i phi_1) . $])
 我们可以从系数 $alpha$ 和 $beta$ 中提取出相位 $e^(i phi_0)$，此时我们得到的仍然是一个与式 （3.2） 中的状态物理等价的状态：
#eqn("3.7",[$ \| psi chevron.r ≡ r_0 \| 0 chevron.r + r_1 e^(i (phi_1 - phi_0)) \| 1 chevron.r \, $])
 其中由于式 （3.5） 中提及的等价性，我们重新定义了 $\| psi chevron.r$ 来表示该状态。设 $phi ≡ phi_1 - phi_0$，其中 $0 lt.eq phi < 2 pi$。回想一下，单位范数约束要求 $lr(|r_0|)^2 + lr(|r_1|)^2 = 1$。因此，我们可以用一个参数 $theta$ 来参数化 $r_0$ 和 $r_1$ 的值，使得：
#eqn("3.8",[$ r_0 = cos \( theta \/ 2 \) \, r_1 = sin \( theta \/ 2 \) . $])
 参数 $theta$ 在 $0$ 和 $pi$ 之间变化。此 $theta$ 的取值范围以及二倍的因子给出了量子比特的唯一表示。人们可能会考虑让 $theta$ 在 $0$ 和 $2 pi$ 之间变化并省略该二倍因子，但这种参数化无法通过参数 $theta$ 和 $phi$ 唯一地表征该量子比特。利用 $theta$ 和 $phi$ 的参数化给出了式 （3.2） 中量子比特的布洛赫球面表示：
#eqn("3.9",[$ \| psi chevron.r ≡ cos \( theta \/ 2 \) \| 0 chevron.r + sin \( theta \/ 2 \) e^(i phi) \| 1 chevron.r . $])



#fig("3.2", [量子比特的布洛赫球表示。任何量子比特 $\| psi chevron.r$ 都可以用两个角度 $theta$ 和 $phi$ 来表示，其中 $0 lt.eq theta lt.eq pi$ 和 $0 lt.eq phi < 2 pi$。任何量子比特的状态通过这些角度表示为 $\| psi chevron.r = cos \( theta \/ 2 \) \| 0 chevron.r + e^(i phi) sin \( theta \/ 2 \) \| 1 chevron.r$。])[#image("/figures/F00472.png", width: 64%)]
 在线性代数中，列向量并不是唯一的向量类型——行向量同样也很有用。在狄拉克符号中是否存在行向量的等价物呢？狄拉克符号提供了一个称为“bra”的实体，它具有行向量的表示。对应于 ket $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 的 bra 如下所示：
#eqn("3.10",[$ chevron.l 0 \| ≡ mat(delim: "[", 1, 0) \, chevron.l 1 \| ≡ mat(delim: "[", 0, 1) \, $])
 它们是 ket $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 的矩阵共轭转置：
#eqn("3.11",[$ chevron.l 0 \| = (\| 0 chevron.r)^dagger \, chevron.l 1 \| = (\| 1 chevron.r)^dagger . $])
 我们需要共轭转置操作（而不仅仅是转置），因为一般量子态的数学表示可以包含复数分量。

bra 不代表量子态，但它们有助于计算概率幅。对于我们在式 （3.2） 中的示例量子比特，假设我们想要确定该状态为 $\| 0 chevron.r$ 的概率幅。我们可以将式 （3.2） 中的状态与 bra $chevron.l 0 \|$ 组合如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l 0 \| \| psi chevron.r$], [$= chevron.l 0 \| (alpha \| 0 chevron.r + beta \| 1 chevron.r)$], text(size: 9.2pt)[(3.12)],
  [$$], [$= alpha chevron.l 0 \| \| 0 chevron.r + beta chevron.l 0 \| \| 1 chevron.r$], text(size: 9.2pt)[(3.13)],
  [$$], [$= alpha mat(delim: "[", 1, 0) mat(delim: "[", 1; 0) + beta mat(delim: "[", 1, 0) mat(delim: "[", 0; 1)$], text(size: 9.2pt)[(3.14)],
  [$$], [$= alpha dot.op 1 + beta dot.op 0$], text(size: 9.2pt)[(3.15)],
  [$$], [$= alpha .$], text(size: 9.2pt)[(3.16)]
)
]
 上述计算看起来可能仅仅是一场线性代数的练习，带有一种“美化版”的狄拉克符号，但它是量子理论中的标准计算。像 $chevron.l 0 \| \| psi chevron.r$ 这样的量在量子理论中经常出现，以至于我们将其简写为：
#eqn("3.17",[$ ⟨0 \| psi⟩ ≡ chevron.l 0 \| \| psi chevron.r \, $])
 上述符号被称为“braket（括号）”。#footnote[正是出于这个（略显滑稽的）原因，狄拉克决定使用“bra”和“ket”这两个名称，因为把它们放在一起就构成了“braket”。符号中的名称可能有点滑稽，但符号本身却经受住了时间的考验，因为这种表示量子态的方法证明是非常有用的。我们将尽可能避免使用“bra”和“ket”这两个术语，仅在必要时才求助于它们。] 量子 $⟨0 \| psi⟩$ 的物理解释是：它是处于状态 $\| 0 chevron.r$ 的概率幅；同样地，量 $⟨1 \| psi⟩$ 是处于状态 $\| 1 chevron.r$ 的概率幅。我们还可以确定振幅 $⟨1 \| 0⟩$（对应于状态 $\| 0 chevron.r$ 处于状态 $\| 1 chevron.r$）以及振幅 $⟨0 \| 1⟩$ 都等于零。这两个状态是_正交态_，因为它们没有重叠。通过类似的计算，振幅 $⟨0 \| 0⟩$ 和 $⟨1 \| 1⟩$ 都等于 1。

我们的下一个任务看起来可能是一项无聊的练习，但我们希望确定任意状态 $\| psi chevron.r$ 处于状态 $\| psi chevron.r$ 的振幅，即它自身处于自身的振幅。遵循上述方法，该振幅为 $⟨psi \| psi⟩$，我们计算如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨psi \| psi⟩$], [$= (chevron.l 0 \| alpha^(*) + chevron.l 1 \| beta^(*)) (alpha \| 0 chevron.r + beta \| 1 chevron.r)$], text(size: 9.2pt)[(3.18)],
  [$$], [$= alpha^(*) alpha ⟨0 \| 0⟩ + beta^(*) alpha ⟨1 \| 0⟩ + alpha^(*) beta ⟨0 \| 1⟩ + beta^(*) beta ⟨1 \| 1⟩$], text(size: 9.2pt)[(3.19)],
  [$$], [$= lr(|alpha|)^2 + lr(|beta|)^2$], text(size: 9.2pt)[(3.20)],
  [$$], [$= 1 \,$], text(size: 9.2pt)[(3.21)]
)
]
 其中我们使用了 $⟨0 \| 0⟩$、$⟨1 \| 0⟩$、$⟨0 \| 1⟩$ 和 $⟨1 \| 1⟩$ 的正交关系以及单位范数约束。我们也可以用 $\| psi chevron.r$ 的欧几里得范数将其写为：
#eqn("3.22",[$ bar.v.double \| psi chevron.r bar.v.double_2 ≡ sqrt(chevron.l psi \| psi chevron.r) = 1 . $])
 我们在讨论量子测量时会回到单位范数约束，但就目前而言，我们已经证明了任何量子态处于自身的振幅均为 1。

状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 是量子比特的一组特定基，我们称之为_计算基_。计算基是我们于量子计算和通信中采用的标准基，但其他基同样也很重要。考虑以下两个向量构成的一组正交归一基：
#eqn("3.23",[$ 1 / sqrt(2) mat(delim: "[", 1; 1) \, 1 / sqrt(2) mat(delim: "[", 1; - 1) . $])
 上述替代基在量子信息论中非常重要，以至于我们为其定义了一个狄拉克符号简写，并且我们也可以用计算基来定义该基：
#eqn("3.24",[$ \| + chevron.r ≡ frac(\| 0 chevron.r + \| 1 chevron.r, sqrt(2)) \, \| - chevron.r ≡ frac(\| 0 chevron.r - \| 1 chevron.r, sqrt(2)) . $])
 这组替代基的常用名称为“$+$/$-$”基、阿达马基（Hadamard basis）或对角基。我们更倾向于使用狄拉克符号，但目前我们仍使用向量表示作为辅助。


#exer("3.2.1")[ 确定态 $\| + chevron.r$ 和 $\| - chevron.r$ 的布洛赫球面角 $theta$ 和 $phi$。 ]


（3.2）中的态处于态 $\| + chevron.r$ 的振幅是多少？它处于态 $\|-⟩$ 的振幅又是多少？量子理论为这些问题提供了简单的答案。我们利用左矢 $chevron.l + \|$ 并计算振幅 $⟨+ \| psi⟩$ 如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨+ \| psi⟩$], [$= chevron.l + \| (alpha \| 0 chevron.r + beta \| 1 chevron.r)$], text(size: 9.2pt)[(3.25)],
  [$$], [$= alpha ⟨+ \| 0⟩ + beta ⟨+ \| 1⟩$], text(size: 9.2pt)[(3.26)],
  [$$], [$= frac(alpha + beta, sqrt(2)) .$], text(size: 9.2pt)[(3.27)]
)
]
 利用（3.24）中的定义并进行类似于（3.16）中例子的线性代数计算，即可得出结果。 我们还可以计算振幅 $⟨- \| psi⟩$ 如下：
#eqn("3.28",[$ ⟨- \| psi⟩ = frac(alpha - beta, sqrt(2)) . $])
 上述计算遵循类似的操作。

$+$/$-$ 基是一个_完备_正交归一基，这意味着我们可以用两个基态 $\|+⟩$ 和 $\| - chevron.r$ 来表示任意量子比特态。事实上，上述概率振幅的计算以及 $+$/$-$ 基是完备的事实表明，我们可以将（3.29）中的量子比特表示为以下叠加态：
#eqn("3.29",[$ \| psi chevron.r = (frac(alpha + beta, sqrt(2))) \| + chevron.r + (frac(alpha - beta, sqrt(2))) \|-⟩ . $])
 如果我们想“看到”量子比特态在 $+$/$-$ 基下的表示，上述表示法则是一种替代方案。我们可以代入（3.27）和（3.28）中的等式，将态 $\| psi chevron.r$ 表示为：
#eqn("3.30",[$ \| psi chevron.r = ⟨+ \| psi⟩ \| + chevron.r + ⟨- \| psi⟩ \| - chevron.r . $])
 振幅 $⟨+ \| psi⟩$ 和 $⟨- \| psi⟩$ 都是标量，因此上述量等于以下量：
#eqn("3.31",[$ \| psi chevron.r = \| + chevron.r chevron.l + \| psi chevron.r + \| - chevron.r chevron.l - \| psi chevron.r . $])
 项 $\| + chevron.r chevron.l + \| psi chevron.r$ 和 $\| - chevron.r chevron.l - \| psi chevron.r$ 中的乘法顺序并不重要，即以下等式成立：
#eqn("3.32",[$ \| + chevron.r (⟨+ \| psi⟩) = (\| + chevron.r chevron.l + \|) \| psi chevron.r \, $])
 对于 $\| - chevron.r ⟨- \| psi⟩$ 也是如此。左侧的量是一个右矢乘以一个振幅，而右侧的量是一个线性算子乘以一个右矢，但线性代数告诉我们这两个量是相等的。算子 $\| + chevron.r chevron.l + \|$ 和 $\| - chevron.r chevron.l - \|$ 是特殊的算子——它们是秩为一的投影算子，这意味着它们投影到一维子空间上。利用线性性，我们有以下等式：
#eqn("3.33",[$ \| psi chevron.r = (\| + chevron.r chevron.l + \| + \| - chevron.r chevron.l - \|) \| psi chevron.r . $])
 上述方程指出了一个看似微不足道但却很重要的一点——算子 $\| + chevron.r chevron.l + \| + \| - chevron.r chevron.l - \|$ 等于恒等算子，我们可以写出：
#eqn("3.34",[$ I = \| + chevron.r chevron.l + \| + \| - chevron.r chevron.l - \| \, $])
 其中 $I$ 代表恒等算子。这个关系被称为_完备关系_或_单位解_。 给定任意正交归一基，我们总可以通过对由每个正交归一基态构成的秩一投影算子求和，来构造一个单位解。例如，计算基态提供了构造恒等算子的另一种方法：
#eqn("3.35",[$ I = \| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \| . $])
 这个简单的技巧提供了一种在任意基下寻找量子态表示的方法。



=== 3.3　可逆演化



物理系统随着时间推移而演化。 对电子施加磁场可以改变其自旋，用激光脉冲激发原子可以将其中的一个电子从基态激發到激发态。这些只是物理系统能够发生变化的几种方式。

薛定谔方程支配着闭合量子系统的演化。 在本书中，我们甚至不会列出薛定谔方程，而是专注于它的一個重要推论。_如果我们不了解系统态的任何信息（也就是说，如果我们不测量它），那么闭合量子系统的演化就是可逆的_。可逆性意味着，给定输出态和关于演化的知识，我们可以确定演化的输入态。单量子比特可逆操作的一个例子是非门（NOT gate）：
#eqn("3.36",[$ \| 0 chevron.r arrow.r \| 1 chevron.r \, \| 1 chevron.r arrow.r \| 0 chevron.r . $])
 在经典世界中，我们会说非门仅仅翻转了输入经典比特的值。在量子世界中，非门翻转了基态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$。非门是可逆的，因为我们只需再次应用非门即可恢复原始输入态——非门是它自己的逆。


#fig("3.3", [一个量子电路图，描绘了量子态 $\| psi chevron.r$ 根据酉算子 $U$ 的演变。])[#image("/figures/F00473.png", width: 100%)]
 通常，闭合量子系统根据酉算子 $U$ 进行演化。酉演化意味着可逆性，因为酉算子总是具有逆——其逆就是 $U^dagger$，即共轭转置。这个性质给出了以下关系：
#eqn("3.37",[$ U^dagger U = U U^dagger = I . $])
 酉性质还确保了演化保持单位模长约束（这是我们在 第 3.4 节 中讨论的物理态的一个重要要求）。考虑将酉算子 $U$ 应用于（3.2）中的示例量子比特态：$U \| psi chevron.r .$ 图 3.3 描绘了酉演化的量子电路图。

与上述态对偶的左矢是 $chevron.l psi \| U^dagger$（我们再次应用共轭转置操作来得到左矢）。我们在（3.18）–（3.21）中证明了，每个量子态作为自身时的振幅都应为 1。该关系对于态 $U \| psi chevron.r$ 成立，因为算子 $U$ 是酉算子：
#eqn("3.38",[$ chevron.l psi \| U^dagger U \| psi chevron.r = chevron.l psi \| I \| psi chevron.r = ⟨psi \| psi⟩ = 1 . $])
 向量作为自身时的振幅始终为 1 这一假设是量子理论的关键假设之一，上述推理证明了酉演化与这一假设相辅相成。


#exer("3.3.1")[ 若对于所有量子态 $\| psi chevron.r$（单位向量），均满足 $bar.v.double T \| psi chevron.r bar.v.double_2 = bar.v.double \| psi chevron.r bar.v.double_2$，则称线性算子 $T$ 是保范的，其中欧几里得范数定义在（3.22）中。证明算子 $T$ 是等距映射（满足 $T^dagger T = I$）当且仅当它是保范的。_提示：为证明“仅当”部分，考虑使用极化恒等式：_ 
#eqn("3.39",[$ chevron.l psi \| phi.alt chevron.r = 1 / 4 (bar.v.double \| psi chevron.r + \| phi.alt chevron.r bar.v.double_2^2 - bar.v.double \| psi chevron.r - \| phi.alt chevron.r bar.v.double_2^2 + i bar.v.double \| psi chevron.r + i \| phi.alt chevron.r bar.v.double_2^2 - i bar.v.double \| psi chevron.r - i \| phi.alt chevron.r bar.v.double_2^2) . $])


]




==== 3.3.1　算子的矩阵表示



我们现在探讨 NOT 门的某些性质。令 $X$ 表示与 NOT 门对应的算子。$X$ 在计算基态上的作用如下：
#eqn("3.40",[$ X \| i chevron.r = \|i xor 1⟩ \, $])
 其中 $i = {0 \, 1}$ 和 $xor$ 表示二进制加法。假设 NOT 门作用于一个叠加态：
#eqn("3.41",[$ X (alpha \| 0 chevron.r + beta \| 1 chevron.r) . $])
 根据量子理论的线性性，$X$ 算子满足分配律，从而上述表达式等于以下表达式：
#eqn("3.42",[$ alpha X \| 0 chevron.r + beta X \| 1 chevron.r = alpha \| 1 chevron.r + beta \| 0 chevron.r . $])
 事实上，当在计算基下表示时，NOT 门 $X$ 仅仅是翻转了任意量子态的基态。

我们可以利用左矢 $chevron.l 0 \|$ 和 $chevron.l 1 \|$ 来确定算子 $X$ 的_矩阵表示_#idxterm("矩阵表示")。 考虑（3.40）中的关系。让我们将这些关系与左矢 $chevron.l 0 \|$ 结合起来：
#eqn("3.43",[$ chevron.l 0 \| X \| 0 chevron.r = ⟨0 \| 1⟩ = 0 \, chevron.l 0 \| X \| 1 chevron.r = ⟨0 \| 0⟩ = 1 . $])
 同样地，我们可以将其与左矢 $chevron.l 1 \|$ 结合：
#eqn("3.44",[$ chevron.l 1 \| X \| 0 chevron.r = ⟨1 \| 1⟩ = 1 \, chevron.l 1 \| X \| 1 chevron.r = ⟨1 \| 0⟩ = 0 . $])
 我们可以将这些矩阵元素放入一个矩阵中，给出算子 $X$ 的矩阵表示：
#eqn("3.45",[$ mat(delim: "[", chevron.l 0 \| X \| 0 chevron.r, chevron.l 0 \| X \| 1 chevron.r; chevron.l 1 \| X \| 0 chevron.r, chevron.l 1 \| X \| 1 chevron.r) \, $])
 其中我们根据左矢排列行，根据右矢排列列。然后我们记作
#eqn("3.46",[$ X = mat(delim: "[", 0, 1; 1, 0) \, $])
 并采用以下约定：符号 $X$ 既指算子 $X$ 又指其矩阵表示（这是一种符号滥用，但从上下文中应该可以清楚看出 $X$ 何时指算子，何时指算子的矩阵表示）。

现在，让我们观察一些独一无二的量子行为。我们希望考虑 NOT 算子 $X$ 在 $+$/$-$ 基下的作用。首先，让我们考虑如果用 $X$ 算子作用于 $\| + chevron.r$ 态会发生什么。回想一下状态 $\| + chevron.r = (\| 0 chevron.r + \| 1 chevron.r) \/ sqrt(2)$ 使得
#eqn("3.47",[$ X \| + chevron.r = X (frac(\| 0 chevron.r + \| 1 chevron.r, sqrt(2))) = frac(X \| 0 chevron.r + X \| 1 chevron.r, sqrt(2)) = frac(\| 1 chevron.r + \| 0 chevron.r, sqrt(2)) = \| + chevron.r . $])
 上述推导表明，相对于 NOT 算子 $X$ 而言，状态 $\| + chevron.r$ 是一个特殊的状态——它是 $X$ 的一个本征值为一的_本征态_。算子的本征态是指在该算子作用下保持不变的状态。本征态前面的系数是与该本征态对应的_本征值_。在酉演化下，本征态前面的系数只是一个复相位，但由于两个量子态在相差一个全局相位的意义下是等价的，因此这个全局相位对状态测量产生的结果没有任何影响。

现在，让我们考虑 NOT 算子 $X$ 在状态 $\| - chevron.r$ 上的作用。回想一下 $\| - chevron.r = (\| 0 chevron.r - \| 1 chevron.r) \/ sqrt(2)$。通过类似的计算，我们得到
#eqn("3.48",[$ X \| - chevron.r = X (frac(\| 0 chevron.r - \| 1 chevron.r, sqrt(2))) = frac(X \| 0 chevron.r - X \| 1 chevron.r, sqrt(2)) = frac(\| 1 chevron.r - \| 0 chevron.r, sqrt(2)) = - \| - chevron.r . $])
 所以状态 $\| - chevron.r$ 也是算子 $X$ 的一个本征态，但其本征值为 $- 1$。

我们同样可以求出 $X$ 算子在 $+$/$-$ 基下的矩阵表示：
#eqn("3.49",[$ mat(delim: "[", chevron.l + \| X \| + chevron.r, chevron.l + \| X \|-⟩; chevron.l - \| X \| + chevron.r, chevron.l - \| X \| - chevron.r) = mat(delim: "[", 1, 0; 0, - 1) . $])
 该表示表明 $X$ 算子相对于 $+$/$-$ 基是対角化的，因此，$+$/$-$ 基是 $X$ 算子的一个_本征基_。了解酉算子$med U$的本征基总是很方便的，因为这个本征基给出了在由 $med U$ 决定的演化下保持不变的状态。

令 $Z$ 表示在 $+$/$-$ 基中翻转状态的算子：
#eqn("3.50",[$ Z \| + chevron.r arrow.r \| - chevron.r \, Z \| - chevron.r arrow.r \| + chevron.r . $])
 通过类似于我们对 $X$ 算子所做的分析，我们可以找到 $Z$ 算子在 $+$/$-$ 基下的矩阵表示：
#eqn("3.51",[$ mat(delim: "[", chevron.l + \| Z \| + chevron.r, chevron.l + \| Z \|-⟩; chevron.l - \| Z \| + chevron.r, chevron.l - \| Z \| - chevron.r) = mat(delim: "[", 0, 1; 1, 0) . $])
 有趣的是，$Z$ 算子在 $+$/$-$ 基下的矩阵表示与 $X$ 算子在计算基下的矩阵表示相同。基于这个原因，我们称 $Z$ 算子为_相位翻转_算子#idxterm("相位翻转算符")。#footnote[一个更贴切的名字可能是“在 $+$/$-$ 基下的比特翻转算子”，但这个名字太长了，所以我们保留“相位翻转”这个术语。]

由于量子理论是一个线性理论，我们期望以下步骤成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Z (frac(\| + chevron.r + \| - chevron.r, sqrt(2)))$], [$= frac(Z \| + chevron.r + Z \| - chevron.r, sqrt(2)) = frac(\|-⟩ + \| + chevron.r, sqrt(2)) = frac(\| + chevron.r + \|-⟩, sqrt(2)) \,$], text(size: 9.2pt)[(3.52)],
  [$Z (frac(\| + chevron.r - \| - chevron.r, sqrt(2)))$], [$= frac(Z \| + chevron.r - Z \| - chevron.r, sqrt(2)) = frac(\|-⟩ - \| + chevron.r, sqrt(2)) = - (frac(\| + chevron.r - \| - chevron.r, sqrt(2))) .$], text(size: 9.2pt)[(3.53)]
)
]
 上述步骤证明了状态 $(\| + chevron.r + \|-⟩) \/ sqrt(2)$ 和 $(\| + chevron.r - \| - chevron.r) \/ sqrt(2)$ 都是 $Z$ 算子的本征态。通过检查（3.24）中的定义，这些状态正是对应的计算基态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$。因此，$Z$ 算子在计算基下的矩阵表示为
#eqn("3.54",[$ mat(delim: "[", chevron.l 0 \| Z \| 0 chevron.r, chevron.l 0 \| Z \| 1 chevron.r; chevron.l 1 \| Z \| 0 chevron.r, chevron.l 1 \| Z \| 1 chevron.r) = mat(delim: "[", 1, 0; 0, - 1) \, $])
 并且它是算子 $Z$ 的对角化。所以，$Z$ 算子在计算基下的行为与 $X$ 算子在 $+$/$-$ 基下的行为是相同的。



==== 3.3.2　对易子与反对易子



两个算子 $A$ 和 $B$ 的_对易子_#idxterm("换向器") $[A \, B]$ 定义如下：
#eqn("3.55",[$ [A \, B] ≡ A B - B A . $])
 两个算子对易当且仅当它们的对易子等于零。

两个算子 $A$ 和 $B$ 的_反对易子_#idxterm("反对易算子") ${A \, B}$ 定义如下：
#eqn("3.56",[$ {A \, B} ≡ A B + B A . $])
 如果两个算子的反对易子等于零，我们称这两个算子_反对易_。


#exer("3.3.2")[ 求 $[X \, Z]$ 在基 ${\| 0 chevron.r \, \| 1 chevron.r}$ 下的矩阵表示。 ]




==== 3.3.3　泡利矩阵



量子理论中的惯例#idxterm("泡利矩阵")是取计算基作为表示物理量子比特的_标准基_。当我们选择计算基作为标准基时，上述两个算子的标准矩阵表示如下：
#eqn("3.57",[$ X ≡ mat(delim: "[", 0, 1; 1, 0) \, Z ≡ mat(delim: "[", 1, 0; 0, - 1) . $])
 恒等算子 $I$ 在任意基下具有以下表示：
#eqn("3.58",[$ I ≡ mat(delim: "[", 1, 0; 0, 1) . $])
 另一个算子，即 $Y$ 算子，同样是一个值得考虑的有用算子。$Y$ 算子在计算基下具有以下矩阵表示：
#eqn("3.59",[$ Y ≡ mat(delim: "[", 0, - i; i, 0) . $])
 易于验证 $Y = i X Z$，正因如此，我们可以将 $Y$ 算子视为比特翻转与相位翻转的组合。这四个矩阵 $I$、$X$、$Y$ 和 $Z$ 对于物理量子比特的操控非常特殊，被称为_泡利矩阵_。


#exer("3.3.3")[ 证明泡利矩阵皆为厄米算子、酉算子，它们的平方为恒等算子，且其特征值为 $plus.minus 1$。 ]



#exer("3.3.4")[ 在计算基下表示 $Y$ 算子的本征态。 ]



#exer("3.3.5")[ 证明泡利矩阵要么对易，要么反对易。 ]



#exer("3.3.6")[ 让我们将泡利矩阵标记为 $sigma_0 ≡ I$、$sigma_1 ≡ X$、$sigma_2 ≡ Y$ 和 $sigma_3 ≡ Z$。证明对于所有的 $i \, j ∈ {0 \, dots.h \, 3}$ 都有 $"Tr"{sigma_i sigma_j} = 2 delta_(i j)$ 其中 $"Tr"$ 表示矩阵的迹，定义为对角线上各元素的总和（另见 定义 4.1.1）。 ]




==== 3.3.4　阿达玛门



另一个重要的酉算子是将计算基变换为 $+$/$-$ 基的变换。该变换即为#idxterm("哈达玛门")阿达玛变换：
#eqn("3.60",[$ \| 0 chevron.r arrow.r \| + chevron.r \, \| 1 chevron.r arrow.r \| - chevron.r . $])
 利用上述关系，我们可以将阿达玛变换表示为以下算子：
#eqn("3.61",[$ H ≡ \| + chevron.r chevron.l 0 \| + \| - chevron.r chevron.l 1 \| . $])
 直接验证即可证明上述算子实现了 （3.60） 中的变换。

现在考虑上述构造的推广。假设一个正交归一基为 ${\|psi_i⟩}_(i ∈ {0 \, 1})$，另一个为 ${\|phi.alt_i⟩}_(i ∈ {0 \, 1})$，其中指标 $i$ 仅用于标号各个正交归一基中的状态。那么，将第一组基中的状态变换为第二组基中的状态的酉算子为：
#eqn("3.62",[$ ∑_(i = 0 \, 1) \| phi.alt_i chevron.r chevron.l psi_i \| . $])



#exer("3.3.7")[ 证明阿达玛算子 $H$ 在计算基下具有以下矩阵表示：
#eqn("3.63",[$ H = 1 / sqrt(2) mat(delim: "[", 1, 1; 1, - 1) . $])


]



#exer("3.3.8")[ 通过应用上述矩阵表示并使用其在 （3.61） 中的算子形式，证明阿达玛算子是其自身的逆。 ]



#exer("3.3.9")[ 如果阿达玛门是其自身的逆，那么它将状态 $\|+⟩$ 和 $\| - chevron.r$ 分别变换为状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$，并且我们可以将其表示为以下算子： $H = \| 0 chevron.r chevron.l + \| + \| 1 chevron.r chevron.l - \| .$ 证明 $\| 0 chevron.r chevron.l + \| + \| 1 chevron.r chevron.l - \| = \| + chevron.r chevron.l 0 \| + \| - chevron.r chevron.l 1 \| .$ ]



#exer("3.3.10")[ 证明 $H X H = Z$ 且 $H Z H = X$。 ]




==== 3.3.5　旋转算子

 
#fig("3.4", [该图为布洛赫球上的态提供了更多标签。$Z$ 轴上的点是泡利 $Z$ 算符的本征态，$X$ 轴上的点是泡利 $X$ 算符的本征态，而 $Y$ 轴上的点是泡利 $Y$ 算符的本征态。旋转算符 $R_X \( phi.alt \)$、$R_Y \( phi.alt \)$ 和 $R_Z \( phi.alt \)$ 会使球面上的态绕各自的 $X$、$Y$ 和 $Z$ 轴旋转 $phi.alt$ 角度。])[#image("/figures/F00474.png", width: 80%)]
 我们通过讨论“旋转演化”并给出布洛赫球更完整的图像，来结束本节关于量子态演化的内容。旋转算子 $R_X \( phi.alt \)$、$R_Y \( phi.alt \)$、$R_Z \( phi.alt \)$ 是各自泡利算子 $X$、$Y$、$Z$ 的函数，其中
#eqn("3.64",[$ R_X \( phi.alt \) ≡ exp {i X phi.alt \/ 2} \, R_Y \( phi.alt \) ≡ exp {i Y phi.alt \/ 2} \, R_Z \( phi.alt \) ≡ exp {i Z phi.alt \/ 2} \, $])
 且 $phi.alt$ 是满足 $0 lt.eq phi.alt < 2 pi$ 的某个角度。我们如何确定一个算子的函数？标准的方法是将算子在其对角基中表示，并将该函数作用于算子的非零特征值上。例如，$X$ 算子的对角表示为：
#eqn("3.65",[$ X = \| + chevron.r chevron.l + \| - \| - chevron.r chevron.l - \| . $])
 将函数 $exp {i X phi.alt \/ 2}$ 作用于 $X$ 的非零特征值可得：
#eqn("3.66",[$ R_X \( phi.alt \) = exp {i phi.alt \/ 2} \| + chevron.r chevron.l + \| + exp {- i phi.alt \/ 2} \| - chevron.r chevron.l - \| . $])
 这是我们全书遵循的以下更一般惯例的特例：


#thmbox("定义", "3.3.1", [厄米算子的函数])[ 假设某个厄米算子 $A$ 具有针对某个正交归一基 ${\| i chevron.r}$ 的谱分解 $A = ∑_i a_i \| i chevron.r chevron.l i \|$。那么，对于某个函数 $f$，算子 $f \( A \)$ 定义如下：
#eqn("3.67",[$ f \( A \) ≡ ∑_(i : a_i ∈ "Dom" \( f \)) f \( a_i \) \| i chevron.r chevron.l i \| \, $])
 其中 $"Dom" \( f \)$ 表示函数 $f$ 的定义域。 ]



#exer("3.3.11")[ 利用 $cos \( phi.alt \/ 2 \) = 1 / 2 (e^(i phi.alt \/ 2) + e^(- i phi.alt \/ 2))$ 和 $sin \( phi.alt \/ 2 \) = frac(1, 2 i) (e^(i phi.alt \/ 2) - e^(- i phi.alt \/ 2))$ 的性质，证明#idxterm("旋转算子")旋转算子 $R_X \( phi.alt \)$、$R_Y \( phi.alt \)$、$R_Z \( phi.alt \)$ 等于以下表达式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$R_X \( phi.alt \)$], [$= cos \( phi.alt \/ 2 \) I + i sin \( phi.alt \/ 2 \) X \,$], text(size: 9.2pt)[(3.68)],
  [$R_Y \( phi.alt \)$], [$= cos \( phi.alt \/ 2 \) I + i sin \( phi.alt \/ 2 \) Y \,$], text(size: 9.2pt)[(3.69)],
  [$R_Z \( phi.alt \)$], [$= cos \( phi.alt \/ 2 \) I + i sin \( phi.alt \/ 2 \) Z \,$], text(size: 9.2pt)[(3.70)]
)
]
 ]


图 3.4 提供了布洛赫球更详细的图像，因为我们现在已经建立了泡利算子及其本征态。计算基态是 $Z$ 算子的本征态，也是布洛赫球上的北极和南极。$+$/$-$ 基态是 $X$ 算子的本征态，习题 3.2.1 中的计算表明它们是布洛赫球的“东极和西极”。我们留作另一个习题，以证明 $Y$ 本征态是布洛赫球赤道沿线的其他两极。


#exer("3.3.12")[ 求泡利 $Y$ 算子本征态的布洛赫球面角 $theta$ 和 $phi$。 ]




=== 3.4　Measurement



测量是量子系统可以经历的另一种演化。这是一种允许我们从量子态中检索经典信息的演化，因此它是我们能够“读出”信息的方式。假设我们想要了解（3.2）中的量子态 $\| psi chevron.r$。如果我们对该状态的一个副本只能执行一次量子测量，大自然会阻止我们了解关于概率振幅 $alpha$ 和 $beta$ 的任何信息。大自然只允许我们测量_可观测量_。可观测量#idxterm("可观察的")是诸如粒子的位置或动量之类的物理变量。在量子理论中，我们将可观测量表示为厄米算子，部分原因在于它们的特征值是实数，并且每个测量设备输出的都是实数。我们可以测量的量子比特可观测量示例有泡利算子 $X$、$Y$ 和 $Z$。

假设我们测量 $Z$ 算子。该测量被称为“在计算基下的测量”或“对 $Z$ 可观测量的测量”，因为我们正在测量 $Z$ 算子的特征值。量子理论的测量假设，也被称为_玻恩规则_，#idxterm("出生规则")指出，系统以概率 $lr(|alpha|)^2$ 坍缩到状态 $\| 0 chevron.r$，并以概率 $lr(|beta|)^2$ 坍缩到状态 $\| 1 chevron.r$。也就是说，所得的概率是概率振幅的平方。测量后，我们的测量仪会告诉我们状态是坍缩到 $\| 0 chevron.r$ 还是 $\| 1 chevron.r$——如果所得状态是 $\| 0 chevron.r$，它返回 $+ 1$；如果所得状态是 $\| 1 chevron.r$，它返回 $- 1$。这些返回值就是 $Z$ 算子的特征值。测量假设是量子理论中使其具有概率性或“跳跃性”的方面，也是量子理论“奇异性”的一部分。图 3.5 描绘了我们在本书各处的图示中将使用的测量符号。


#fig("3.5", [该图展示了我们关于量子测量的示意图。细线表示量子信息，粗线表示经典信息。测量的结果是根据量子理论的玻恩规则，以概率分布的方式输出一个经典变量 $m$。])[#image("/figures/F00475.png", width: 100%)]
如果我们测量 $\| psi chevron.r$ 在 $+$/$-$ 基下的状态，结果会是什么？考虑到我们可以将 $\| psi chevron.r$ 表示为 $\| + chevron.r$ 和 $\|-⟩$ 状态的叠加，如（3.29）中所给出。然后，测量假设表明，对 $X$ 算子的测量给出状态 $\| + chevron.r$ 的概率为 $lr(|alpha + beta|)^2 \/ 2$，给出状态 $\| - chevron.r$ 的概率为 $lr(|alpha - beta|)^2 \/ 2$。量子干涉现在开始发挥作用，因为振幅 $alpha$ 和 $beta$ 彼此干涉。因此，这种效应在量子信息论中扮演着重要的角色。

在某些情况下，基态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 可能不代表电子的自旋状态，而可能代表电子的_位置_。因此，解释这个测量假设的一种方式是，电子“跳入”某个特定位置，具体取决于测量结果。但在测量之前电子的状态是什么？在本书中，我们只说它处于叠加态、不确定态或模糊态，而不是试图确定某种哲学解释。有些人可能会说电子“同时处于两个不同的位置”。

此外，我们应当强调，我们不能将测量假设解释为意味着在测量发生之前，状态以各自的概率 $lr(|alpha|)^2$ 和 $lr(|beta|)^2$ 处于 $\| 0 chevron.r$ 或 $\| 1 chevron.r$中，因为后一种解释在物理上与我们上面描述的不同，而且完全是经典的。叠加#idxterm("叠加")态 $alpha \| 0 chevron.r + beta \| 1 chevron.r$ 产生了与“以各自的概率 $lr(|alpha|)^2$ 和 $lr(|beta|)^2$ 处于 $\| 0 chevron.r$ 或 $\| 1 chevron.r$ 中的状态的概率描述”根本不同的行为。假设我们有两种不同的状态描述（叠加态和概率态）并测量 $Z$ 算子。我们在两种情况下得到相同的结果——所得状态以各自的概率 $lr(|alpha|)^2$ 和 $lr(|beta|)^2$ 为 $\| 0 chevron.r$ 或 $\| 1 chevron.r$。

但现在假设我们测量 $X$ 算子。叠加态给出了与之前相同的结果——我们以概率 $lr(|alpha + beta|)^2 \/ 2$ 得到态 $\| + chevron.r$，并以概率 $lr(|alpha - beta|)^2 \/ 2$ 得到态 $\|-⟩$。 概率描述则给出了截然不同的结果。假设该态为 $\| 0 chevron.r$。我们知道 $\| 0 chevron.r$ 是 $\| + chevron.r$ 和 $\| - chevron.r$ 的均匀叠加：
#eqn("3.71",[$ \| 0 chevron.r = frac(\| + chevron.r + \| - chevron.r, sqrt(2)) . $])
 因此在这种情况下，该态以相等的概率坍缩为 $\| + chevron.r$ 或 $\| - chevron.r$。如果该态为 $\| 1 chevron.r$，那么它同样以相等的概率坍缩为 $\| + chevron.r$ 或 $\| - chevron.r$。将这些概率求和后得出，对 $X$ 算子的测量以概率 $(lr(|alpha|)^2 + lr(|beta|)^2) \/ 2 = 1 \/ 2$ 给出态 $\| + chevron.r$，并以相同的概率给出态 $\| - chevron.r$。这些结果与态为叠加态 $\| psi chevron.r$ 时的结果有着根本的不同，并且一次又一次的实验支持了量子理论的预测。表 3.1 总结了我们刚刚讨论的结果。 
#tbl[
#tabcap("3.1")[该表总结了处于叠加态 $alpha \| 0 chevron.r + beta \| 1 chevron.r$ 的量子态与作为 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 概率混合的经典态在概率上的差异。]
#table(columns: 3, align: center, stroke: 0.5pt + luma(170), inset: 5pt, row-gutter: 4pt,
  table.header([#strong[量子态]], [#strong[$\| + chevron.r$的概率]], [#strong[$\| - chevron.r$的概率]]),
  [叠加态], [$lr(|alpha + beta|)^2 \/ 2$], [$lr(|alpha - beta|)^2 \/ 2$],
  [概率描述], [$1 \/ 2$], [$1 \/ 2$]
)
]


现在我们考虑一个类似“斯特恩-革拉赫”（Stern–Gerlach）的论证，用以说明基本量子行为的另一个例子（Gerlach and Stern, 1922）。斯特恩-革拉赫实验对于确定量子自旋态的“奇异”行为至关重要。假设我们制备了态 $\| 0 chevron.r$。如果我们在这组 $Z$ 基底中测量该态，其结果是我们总是得到态 $med \| 0 chevron.r$，因为所制备的态是一个确定的 $Z$ 本征态。 现在假设我们测量 $X$ 算子。态 $\| 0 chevron.r$ 等于 $\| + chevron.r$ 和 $\| - chevron.r$ 的均匀叠加。于是测量假设表明，在执行此测量后，我们以相等的概率得到态 $\| + chevron.r$ 或 $\|-⟩$。如果我们随后再次测量 $Z$ 算子，其结果将是完全随机的。如果 $X$ 测量的结果是 $\| + chevron.r$，那么 $Z$ 的测量结果以相等的概率为 $\| 0 chevron.r$ 或 $\| 1 chevron.r$；而如果 $X$ 测量的结果是 $\|-⟩$，则会出现相同的结局。这一论证表明，对 $X$ 算子的测量会“干扰”对 $Z$ 算子的测量。斯特恩-革拉赫实验是最早验证量子理论预测的实验之一。



==== 3.4.1　算子的概率、期望值与方差



我们有一种替代的、更形式化的方式来表述测量假设，事实证明这对于一般的量子系统更有用。假设我们正在测量 $~Z$ 算子。该算子的对角表示为 
#eqn("3.72",[$ Z = \| 0 chevron.r chevron.l 0 \| - \| 1 chevron.r chevron.l 1 \| . $])
 考虑厄米算子 
#eqn("3.73",[$ Pi_0 ≡ \| 0 chevron.r chevron.l 0 \| . $])
 它是一个投影算子，因为连续应用两次的效果与应用一次相同：$med Pi_0^2 = Pi_0$。它投影到由单一向量 $\| 0 chevron.r$ 张成的子空间上。类似的分析过程也适用于投影算子 
#eqn("3.74",[$ Pi_1 ≡ \| 1 chevron.r chevron.l 1 \| . $])
 因此我们可以将 $Z$ 算子表示为 $Pi_0 - Pi_1$。执行对 $Z$ 算子的测量等同于提出这样一个问题：该态是 $\| 0 chevron.r$ 还是 $\| 1 chevron.r$？考虑量 $chevron.l psi \| Pi_0 \| psi chevron.r$：
#eqn("3.75",[$ chevron.l psi \| Pi_0 \| psi chevron.r = ⟨psi \| 0⟩ ⟨0 \| psi⟩ = alpha^(*) alpha = lr(|alpha|)^2 . $])
 类似分析表明 
#eqn("3.76",[$ chevron.l psi \| Pi_1 \| psi chevron.r = lr(|beta|)^2 . $])
 于是，这两个量给出了该态坍缩为 $\| 0 chevron.r$ 或 $\| 1 chevron.r$ 的概率。

表达对 $Z$ 基底测量的一种更通用方法是，我们拥有一个由测量算子组成的集合 ${Pi_i}_(i ∈ {0 \, 1})$，它们决定了结果概率。这些测量算子还决定了测量后产生的态。如果测量结果是 $+ 1$，则产生的态为 
#eqn("3.77",[$ frac(Pi_0 \| psi chevron.r, sqrt(chevron.l psi \| Pi_0 \| psi chevron.r)) = \| 0 chevron.r \, $])
 其中我们隐式地忽略了无关的全局位相因子 $alpha / lr(|alpha|)$。如果测量结果是 $- 1$，则产生的态为 
#eqn("3.78",[$ frac(Pi_1 \| psi chevron.r, sqrt(chevron.l psi \| Pi_1 \| psi chevron.r)) = \| 1 chevron.r \, $])
 其中我们同样隐式地忽略了无关的全局位相因子 $beta / lr(|beta|)$。对满足 $i = 0 \, 1$ 的 $sqrt(chevron.l psi \| Pi_i \| psi chevron.r)$ 进行除法归一化，确保了测量后产生的态对应于物理态（单位向量）。

我们也可以用这种方式测量任何正交归一基底——这种类型的投影测量被称为 #idxterm("冯·诺依曼测量")_冯·诺依曼测量_。对于任意正交归一基底 ${\| phi.alt_i chevron.r}_(i ∈ {0 \, 1})$，其测量算子为 ${\| phi.alt_i chevron.r chevron.l phi.alt_i \|}_(i ∈ {0 \, 1})$，并且该态以概率 $⟨psi \| phi.alt_i⟩ ⟨phi.alt_i \| psi⟩ = lr(|⟨phi.alt_i \| psi⟩|)^2$ 坍缩为 $\| phi.alt_i chevron.r chevron.l phi.alt_i \| psi chevron.r \/ lr(|⟨phi.alt_i \| psi⟩|)$。


#exer("3.4.1")[ 确定与测量 $X$ 可观测量相对应的测量算子集合。 ]


我们可能想要确定测量 $Z$ 可观测量时测量结果的期望值。得到对应于 $\| 0 chevron.r$ 状态的 $+ 1$ 值的概率是 $lr(|alpha|)^2$，而得到对应于 $- 1$ 本征态的 $- 1$ 值的概率是 $lr(|beta|)^2$。标准概率论随后为我们提供了一种方法，来计算当状态为 $\| psi chevron.r$ 时对 $Z$ 可观测量进行测量的期望值：
#eqn("3.79",[$ bb(E) [Z] = lr(|alpha|)^2 (1) + lr(|beta|)^2 (- 1) = lr(|alpha|)^2 - lr(|beta|)^2 . $])
 通过利用狄拉克符号，我们可以构建另一种书写该期望值的方法：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E) [Z]$], [$= lr(|alpha|)^2 (1) + lr(|beta|)^2 (- 1)$], text(size: 9.2pt)[(3.80)],
  [$$], [$= chevron.l psi \| Pi_0 \| psi chevron.r + chevron.l psi \| Pi_1 \| psi chevron.r (- 1)$], text(size: 9.2pt)[(3.81)],
  [$$], [$= chevron.l psi \| Pi_0 - Pi_1 \| psi chevron.r$], text(size: 9.2pt)[(3.82)],
  [$$], [$= chevron.l psi \| Z \| psi chevron.r .$], text(size: 9.2pt)[(3.83)]
)
]
 当默认该期望值是相对于状态 $\| psi chevron.r$ 而言时，物理学家通常将此期望值记为 
#eqn("3.84",[$ ⟨Z⟩ ≡ chevron.l psi \| Z \| psi chevron.r \, $])
。这种类型的表达式很常见，接下来的习题将要求你证明它对于 $X$ 和 $Y$ 可观测量同样适用。


#exer("3.4.2")[ 证明在分别以 $X$ 和 $Y$ 基底测量状态 $\| psi chevron.r$ 时，表达式 $chevron.l psi \| X \| psi chevron.r$ 和 $chevron.l psi \| Y \| psi chevron.r$ 分别给出了期望值 $bb(E) [X]$ 和 $bb(E) [Y]$。 ]


我们可能还想确定对 $Z$ 可观测量进行测量的方差。标准概率论再次给出：
#eqn("3.85",[$ "Var" [Z] = bb(E) [Z^2] - bb(E) [Z]^2 . $])
 物理学家将对 $Z$ 可观测量进行测量的标准差记为 
#eqn("3.86",[$ Delta Z ≡ ⟨(Z - ⟨Z⟩)^2⟩^(1 \/ 2) \, $])
，因此方差等于 $(Delta Z)^2$。物理学家经常将 $Delta Z$ 称为当状态为 $\| psi chevron.r$ 时可观测量 $Z$ 的不确定性。

为了计算方差 Var$[Z]$，我们实际上只需要二阶矩 $bb(E) [Z^2]$，因为我们已经有了期望值 $bb(E) [Z]$：
#eqn("3.87",[$ bb(E) [Z^2] = lr(|alpha|)^2 (1)^2 + lr(|beta|)^2 (- 1)^2 = lr(|alpha|)^2 + lr(|beta|)^2 . $])
 我们同样可以用狄拉克符号来计算这个量。量 $chevron.l psi \| Z^2 \| psi chevron.r$ 与 $bb(E) [Z^2]$ 相同，接下来的习题将要求你给出证明。


#exer("3.4.3")[ 证明 $bb(E) [X^2] = chevron.l psi \| X^2 \| psi chevron.r$、$bb(E) [Y^2] = chevron.l psi \| Y^2 \| psi chevron.r$ 和 $bb(E) [Z^2] = chevron.l psi \| Z^2 \| psi chevron.r$。 ]




==== 3.4.2　测不准原理



测不准原理 #idxterm("不确定性原理") 是量子理论的一个基本特征。对于量子比特的情况，测不准原理的一个实例给出了 $Z$ 可测量的不确定性与 $X$ 可测量的不确定性乘积的一个下界：
#eqn("3.88",[$ Delta Z Delta X gt.eq 1 / 2 lr(|chevron.l psi \| [Z \, X] \| psi chevron.r|) . $])
 我们可以使用量子理论的假设来证明这一原理。让我们定义算子 $Z_0 ≡ Z - ⟨Z⟩$ 和 $X_0 ≡ X - ⟨X⟩$。首先，考虑：
#eqn("3.89",[$ Delta Z Delta X = chevron.l psi \| Z_0^2 \| psi chevron.r^(1 \/ 2) chevron.l psi \| X_0^2 \| psi chevron.r^(1 \/ 2) gt.eq lr(|chevron.l psi \| Z_0 X_0 \| psi chevron.r|) . $])
 上述步骤是通过对向量 $X_0 \| psi chevron.r$ 和 $Z_0 \| psi chevron.r$ 应用柯西-施瓦茨不等式得到的。对于任意算子 $A$，我们将其实部 $"Re"{A}$ 定义为 $"Re"{A} ≡ \( A + A^dagger \) \/ 2 \,$，将其虚部 $"Im"{A}$ 定义为 $"Im"{A} ≡ \( A - A^dagger \) \/ 2 i \,$，从而 $A = "Re"{A} + i "Im"{A} .$。因此，算子 $Z_0 X_0$ 的实部和虚部为：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Re"{Z_0 X_0}$], [$= frac(Z_0 X_0 + X_0 Z_0, 2) ≡ {Z_0 \, X_0} / 2 \,$], text(size: 9.2pt)[(3.90)],
  [$"Im"{Z_0 X_0}$], [$= frac(Z_0 X_0 - X_0 Z_0, 2 i) ≡ frac([Z_0 \, X_0], 2 i) \,$], text(size: 9.2pt)[(3.91)]
)
]
 其中 ${Z_0 \, X_0}$ 是 $Z_0$ 和 $X_0$ 的反对易子，而 $[Z_0 \, X_0]$ 是这两个算子的对易子。然后，我们可以用 $Z_0 X_0$ 的实部和虚部来表示量 $lr(|chevron.l psi \| Z_0 X_0 \| psi chevron.r|)$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|chevron.l psi \| Z_0 X_0 \| psi chevron.r|)$], [$= lr(|chevron.l psi \| "Re"{Z_0 X_0} \| psi chevron.r + i chevron.l psi \| "Im"{Z_0 X_0} \| psi chevron.r|)$], text(size: 9.2pt)[(3.92)],
  [$$], [$gt.eq lr(|chevron.l psi \| "Im"{Z_0 X_0} \| psi chevron.r|)$], text(size: 9.2pt)[(3.93)],
  [$$], [$= lr(|chevron.l psi \| [Z_0 \, X_0] \| psi chevron.r|) \/ 2$], text(size: 9.2pt)[(3.94)],
  [$$], [$= lr(|chevron.l psi \| [Z \, X] \| psi chevron.r|) \/ 2 .$], text(size: 9.2pt)[(3.95)]
)
]
 第一个等号由代入得出。第一个不等式成立的原因是，任何复数的模长都大于其虚部的模长。第二个等号由代入（3.91）得出。最后，第三个等号由下面的习题 3.4.4 的结果得出。我们针对作用于量子比特状态的特定可观测量推导了上述演算，但请注意，它对于一般的可观测量和量子态同样成立。

算子 $Z$ 和 $X$ 的对易子出现在下界中，因此，算子 $Z$ 和 $X$ 的不对易性是它们存在测不准原理的根本原因。此外，对于任意两个彼此对易的算子，不存在测不准原理。

对（3.88）中的测不准原理进行物理解释是很有意义的，它在进行了大量两种不同类型的独立实验之后才真正获得物理解释。在第一种类型的实验中，人们制备状态 $\| psi chevron.r$ 并测量 $Z$ 可观测量。在独立地重复该实验许多次之后，人们可以计算出标准差 $Delta Z$ 的估计值，随着独立实验次数的增加，该估计值会越来越接近真实的标准差 $Delta Z$。在第二种类型的实验中，人们制备状态 $\| psi chevron.r$ 并测量 $X$ 可观测量。在重复多次之后，人们可以计算出 $Delta X$ 的估计值。然后，测不准原理表明，这些估计值（对于大量独立实验）的乘积由对易子的期望值从下方界定：$1 / 2 lr(|chevron.l psi \| [X \, Z] \| psi chevron.r|)$。


#exer("3.4.4")[ 证明 $[Z_0 \, X_0] = [Z \, X]$ 以及 $[Z \, X] = 2 i Y$。 ]



#exer("3.4.5")[ 式（3.88）中的测不准原理具有下述性质：其下界依赖于态 $\| psi chevron.r$。试寻找一个态 $\| psi chevron.r$，使得测不准乘积 $Delta X Delta Z$ 的下界为零。#footnote[不要被这个习题的结果惊到！测不准原理通常的表述仅给出了测不准乘积的一个下界。对于位置和动量可观测量的情形，由于这两个可观测量的对易子等于恒等算子乘以 $i$，因此该下界永不为零；但对于本习题中给出的算子，它却可以为零。] ]




=== 3.5　复合量子系统

 #idxterm("复合量子系统")单个物理量子比特是一个有趣的物理系统，展现出独一无二的量子现象，但它凭自身并没有特别大的用处（正如单个经典比特对于经典通信或计算没有特别大的用处一样）。只有当我们把量子比特组合在一起时，才能执行有趣的量子信息处理任务。因此，我们需要一种方法来描述它们结合成复合量子系统时的行为。

考虑两个经典比特 $c_0$ 和 $c_1$。为了描述对这两个 cbit 的比特操作，我们将它们写作一个有序对 $(c_1 \, c_0)$。所有可能比特值的空间是集合 $bb(Z)_2 ≡ {0 \, 1}$ 的两个副本的笛卡尔积 $bb(Z)_2 × bb(Z)_2$：
#eqn("3.96",[$ bb(Z)_2 × bb(Z)_2 ≡ {(0 \, 0) \, (0 \, 1) \, (1 \, 0) \, \( 1 \, 1 \)} . $])
 通常，在表示 cbit 态时，我们会简写为 $c_1 c_0 ≡ (c_1 \, c_0)$。

我们可以用量子比特的特定态来表示两个 cbit 的态。例如，我们可以使用以下映射来表示双 cbit 态 $00$：
#eqn("3.97",[$ 00 arrow.r \| 0 chevron.r \| 0 chevron.r . $])
 很多时候，在用量子比特表示双 cbit 态时，我们会简写为 $\| 00 chevron.r ≡ \| 0 chevron.r \| 0 chevron.r$。任意的双 cbit 态 $c_1 c_0$ 具有以下作为双量子比特态的表示：
#eqn("3.98",[$ c_1 c_0 arrow.r \|c_1 c_0⟩ . $])


上述量子比特态并不是量子理论中可能出现的全部态。根据叠加原理，双 cbit 态集合的任意可能线性组合都是一个可能的双量子比特态：
#eqn("3.99",[$ \|xi⟩ ≡ alpha \| 00 chevron.r + beta \| 01 chevron.r + gamma \| 10 chevron.r + delta \| 11 chevron.r . $])
 单位范数条件 $lr(|alpha|)^2 + lr(|beta|)^2 + lr(|gamma|)^2 + lr(|delta|)^2 = 1$ 必须再次成立，双量子比特态才能对应于一个物理量子态。现在很明显，笛卡尔积不足以表示双量子比特量子态，因为它不允许态的线性组合（正如布尔代数的数学不足以表示单量子比特态一样）。

我们再次转向线性代数来确定一个充足的表示。 _张量积_#idxterm("张量积") 是一种足以给出双量子比特量子态表示的数学运算。假设我们有两个二维向量：
#eqn("3.100",[$ mat(delim: "[", a_1; b_1) \, mat(delim: "[", a_2; b_2) . $])
 这两个向量的张量积为
#eqn("3.101",[$ mat(delim: "[", a_1; b_1) ⊗ mat(delim: "[", a_2; b_2) ≡ mat(delim: "[", a_1 mat(delim: "[", a_2; b_2); b_1 mat(delim: "[", a_2; b_2)) = mat(delim: "[", a_1 a_2; a_1 b_2; b_1 a_2; b_1 b_2) . $])
 人们可以这样理解该运算：取右侧的向量并将它的两个副本叠放在一起，同时将每个副本乘以第一个向量中的对应数字。

回想（3.3），单量子比特态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 的向量表示。使用这些向量表示以及上述张量积的定义，双量子比特基态具有以下向量表示：
#eqn("3.102",[$ \| 00 chevron.r = mat(delim: "[", 1; 0; 0; 0) \, \| 01 chevron.r = mat(delim: "[", 0; 1; 0; 0) \, \| 10 chevron.r = mat(delim: "[", 0; 0; 1; 0) \, \| 11 chevron.r = mat(delim: "[", 0; 0; 0; 1) . $])
 记住这些表示的一个简单方法是，ket 内部的比特指示了向量中等于 1 的元素。例如，$\| 01 chevron.r$ 的向量表示在其第二个元素处有一个 1，因为 $01$ 是双比特字符串的第二个索引。式（3.99）中叠加态的向量表示为
#eqn("3.103",[$ mat(delim: "[", alpha; beta; gamma; delta) . $])


事实上，我们编写双量子比特态的方法有很多种，我们现在就把这些全部列出来。物理学家已经开发了许多简写记号，了解其中的每一个非常重要，因为它们经常出现在文献中（本书甚至根据上下文使用不同的记号）。如果两个量子比特局限于某一方，且协议中只涉及一方，我们可以使用以下任意一种双量子比特记号：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$alpha \| 0 chevron.r ⊗ \| 0 chevron.r + beta \| 0 chevron.r ⊗ \| 1 chevron.r + gamma \| 1 chevron.r ⊗ \| 0 chevron.r + delta \| 1 chevron.r ⊗ \| 1 chevron.r \,$], text(size: 9.2pt)[(3.104)],
  [$$], [$alpha \| 0 chevron.r \| 0 chevron.r + beta \| 0 chevron.r \| 1 chevron.r + gamma \| 1 chevron.r \| 0 chevron.r + delta \| 1 chevron.r \| 1 chevron.r \,$], text(size: 9.2pt)[(3.105)],
  [$$], [$alpha \| 00 chevron.r + beta \| 01 chevron.r + gamma \| 10 chevron.r + delta \| 11 chevron.r .$], text(size: 9.2pt)[(3.106)]
)
]
 如果涉及两个或更多的方（例如 $A$ 和 $B$），我们可以在量子比特上加上标记
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$alpha \| 0 chevron.r_A ⊗ \| 0 chevron.r_B + beta \| 0 chevron.r_A ⊗ \| 1 chevron.r_B + gamma \| 1 chevron.r_A ⊗ \| 0 chevron.r_B + delta \| 1 chevron.r_A ⊗ \| 1 chevron.r_B \,$], text(size: 9.2pt)[(3.107)],
  [$$], [$alpha \| 0 chevron.r_A \| 0 chevron.r_B + beta \| 0 chevron.r_A \| 1 chevron.r_B + gamma \| 1 chevron.r_A \| 0 chevron.r_B + delta \| 1 chevron.r_A \| 1 chevron.r_B \,$], text(size: 9.2pt)[(3.108)],
  [$$], [$alpha \| 00 chevron.r_(A B) + beta \| 01 chevron.r_(A B) + gamma \| 10 chevron.r_(A B) + delta \| 11 chevron.r_(A B) .$], text(size: 9.2pt)[(3.109)]
)
]
 这第二个场景与第一个场景不同，因为两个空间分离的方共享该双量子比特态。如果该态具有量子关联，那么它就可以作为一种通信资源发挥价值。我们在 第 3.6 节 中对该主题进行了更详细的讨论，该节探讨了_纠缠_。



==== 3.5.1　复合系统的演化



关于酉演化的假定同样可以推广到双量子比特场景。首先，让我们建立两个算子 $A$ 和 $B$ 的张量积 $A ⊗ B$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$A ⊗ B$], [$≡ mat(delim: "[", a_11, a_12; a_21, a_22) ⊗ mat(delim: "[", b_11, b_12; b_21, b_22)$], text(size: 9.2pt)[(3.110)],
  [$$], [$≡ mat(delim: "[", a_11 mat(delim: "[", b_11, b_12; b_21, b_22), a_12 mat(delim: "[", b_11, b_12; b_21, b_22); a_21 mat(delim: "[", b_11, b_12; b_21, b_22), a_22 mat(delim: "[", b_11, b_12; b_21, b_22))$], text(size: 9.2pt)[(3.111)],
  [$$], [$= mat(delim: "[", a_11 b_11, a_11 b_12, a_12 b_11, a_12 b_12; a_11 b_21, a_11 b_22, a_12 b_21, a_12 b_22; a_21 b_11, a_21 b_12, a_22 b_11, a_22 b_12; a_21 b_21, a_21 b_22, a_22 b_21, a_22 b_22) .$], text(size: 9.2pt)[(3.112)]
)
]
 矩阵的张量积运算类似于我们对向量所做的那样，但现在我们将右侧矩阵的副本在垂直和水平方向上同时叠放，并将每个副本乘以第一个矩阵中的对应数字。

考虑（3.99）中的两量子比特态。我们可以在第一个量子比特上执行非门（NOT gate），使其变为 $alpha \| 10 chevron.r + beta \| 11 chevron.r + gamma \| 00 chevron.r + delta \| 01 chevron.r .$。或者，我们可以翻转它的第二个量子比特：$alpha \| 01 chevron.r + beta \| 00 chevron.r + gamma \| 11 chevron.r + delta \| 10 chevron.r \,$，或者同时翻转两者：$alpha \| 11 chevron.r + beta \| 10 chevron.r + gamma \| 01 chevron.r + delta \| 00 chevron.r .$。图 3.6 描绘了这些操作的量子电路表示。这些全都是可逆操作，因为再次应用它们会给出（3.99）中的原始态。在第一种情况下，我们对第二个量子比特什么也没做；在第二种情况下，我们对第一个量子比特什么也没做。恒等算子作用于那些什么也没有发生的量子比特上。
#fig("3.6", [该图展示了示例两量子比特幺正算子 $X_1 I_2$、$I_1 X_2$ 和 $X_1 X_2$ 的电路。])[#image("/figures/F00476.png", width: 100%)]


让我们将第一个量子比特标记为“$1$”，第二个量子比特标记为“$2$”。然后，我们可以将第一个操作的算子标记为 $X_1 I_2$，因为该算子翻转第一个量子比特，并对第二个量子比特什么也不做（应用恒等算子）。我们还可以分别将第二个和第三个操作的算子标记为 $I_1 X_2$ 和 $X_1 X_2$。算子 $X_1 I_2$ 的矩阵表示是 $X$ 的矩阵表示与 $I$ 的矩阵表示的张量积——对于算子 $I_1 X_2$ 和 $X_1 X_2$，该关系同样成立。我们证明它对算子 $X_1 I_2$ 成立，并请你验证另外两种情况。我们可以使用两量子比特计算基来得到两量子比特算子 $X_1 I_2$ 的矩阵表示：
#eqmulti("3.113",[$ mat(delim: "[", chevron.l 00 \| X_1 I_2 \| 00 chevron.r, chevron.l 00 \| X_1 I_2 \| 01 chevron.r, chevron.l 00 \| X_1 I_2 \| 10 chevron.r, chevron.l 00 \| X_1 I_2 \| 11 chevron.r; chevron.l 01 \| X_1 I_2 \| 00 chevron.r, chevron.l 01 \| X_1 I_2 \| 01 chevron.r, chevron.l 01 \| X_1 I_2 \| 10 chevron.r, chevron.l 01 \| X_1 I_2 \| 11 chevron.r; chevron.l 10 \| X_1 I_2 \| 00 chevron.r, chevron.l 10 \| X_1 I_2 \| 01 chevron.r, chevron.l 10 \| X_1 I_2 \| 10 chevron.r, chevron.l 10 \| X_1 I_2 \| 11 chevron.r; chevron.l 11 \| X_1 I_2 \| 00 chevron.r, chevron.l 11 \| X_1 I_2 \| 01 chevron.r, chevron.l 11 \| X_1 I_2 \| 10 chevron.r, chevron.l 11 \| X_1 I_2 \| 11 chevron.r)\
= mat(delim: "[", ⟨00 \| 10⟩, ⟨00 \| 11⟩, ⟨00 \| 00⟩, ⟨00 \| 01⟩; ⟨01 \| 10⟩, ⟨01 \| 11⟩, ⟨01 \| 00⟩, ⟨01 \| 01⟩; ⟨10 \| 10⟩, ⟨10 \| 11⟩, ⟨10 \| 00⟩, ⟨10 \| 01⟩; ⟨11 \| 10⟩, ⟨11 \| 11⟩, ⟨11 \| 00⟩, ⟨11 \| 01⟩) = mat(delim: "[", 0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0) . $])
 通过检查（3.110）中矩阵张量积的定义，最后一个矩阵等于张量积 $X ⊗ I$。


#exer("3.5.1")[ 证明算子 $I_1 X_2$ 的矩阵表示等于张量积 $I ⊗ X$。对 $X_1 X_2$ 和 $X ⊗ X$ 证明相同的结果。 ]




==== 3.5.2　复合系统的概率幅



我们在上述矩阵表示中计算诸如 $⟨00 \| 10⟩$ 或 $⟨00 \| 00⟩$ 的 #idxterm("概率振幅") 概率幅时，依赖于两量子比特计算基态的正交性。事实证明，还有另一种计算这些振幅的方法，它仅依赖于单量子比特计算基态的正交性。假设我们有四个单量子比特态 $med \| phi.alt_0 chevron.r$、$\|phi.alt_1⟩$、$\| psi_0 chevron.r$、$\| psi_1 chevron.r$，并且我们用它们构造以下两量子比特态：
#eqn("3.114",[$ \| phi.alt_0 chevron.r ⊗ \| psi_0 chevron.r \, \| phi.alt_1 chevron.r ⊗ \| psi_1 chevron.r . $])
 我们同样可以如下表示这些态：
#eqn("3.115",[$ \|phi.alt_0 \, psi_0⟩ \, \|phi.alt_1 \, psi_1⟩ \, $])
 因为狄拉克符号具有多功能性（只要其含义不含糊，几乎任何东西都可以放入右矢内部）。左矢 $⟨phi.alt_1 \, psi_1\|$ 是右矢 $\|phi.alt_1 \, psi_1⟩$ 的对偶，我们可以用它来计算以下概率幅：
#eqn("3.116",[$ ⟨phi.alt_1 \, psi_1 \| phi.alt_0 \, psi_0⟩ . $])
 该概率幅等于单量子比特概率幅的乘积：
#eqn("3.117",[$ ⟨phi.alt_1 \, psi_1 \| phi.alt_0 \, psi_0⟩ = ⟨phi.alt_1 \| phi.alt_0⟩ ⟨psi_1 \| psi_0⟩ . $])



#exer("3.5.2")[ 验证概率幅 ${⟨i j \| k l⟩}_(i \, j \, k \, l ∈ {0 \, 1})$ 分别等于概率幅 ${⟨i \| k⟩ ⟨j \| l⟩}_(i \, j \, k \, l ∈ {0 \, 1})$。通过线性性，本习题证明了（3.117）中的关系（至少对于两量子比特态而言）。 ]




==== 3.5.3　受控门



一个重要的两量子比特 #idxterm("受控门") 酉演化是受控非门（CNOT gate）。我们首先考虑它的经典版本。经典门作用于两个 cbit。如果第一位等于零，它什么也不做；如果第一位等于一步（译者注：原文为one），它翻转第二位：
#eqn("3.118",[$ 00 arrow.r 00 \, 01 arrow.r 01 \, 10 arrow.r 11 \, 11 arrow.r 10 . $])
 通过要求它对两量子比特计算基态以相同的方式作用，我们将这个门转化为一个量子门#footnote[将经典操作转化为量子操作的行为有其他一些术语。一些例子是“使其相干”（“ making it coherent”）、“相干化”（“ coherifying”），或者该量子门是经典门的“相干化”（“ coherification”）。术语“ coherify”不是一个规范的英语单词，但我们在某些地方仍然会使用它。]：
#eqn("3.119",[$ \| 00 chevron.r arrow.r \| 00 chevron.r \, \| 01 chevron.r arrow.r \| 01 chevron.r \, \| 10 chevron.r arrow.r \| 11 chevron.r \, \| 11 chevron.r arrow.r \| 10 chevron.r . $])
 通过线性性，这种行为同样延续到了叠加态：
#eqn("3.120",[$ alpha \| 00 chevron.r + beta \| 01 chevron.r + gamma \| 10 chevron.r + delta \| 11 chevron.r accent("CNOT", ⃯) alpha \| 00 chevron.r + beta \| 01 chevron.r + gamma \| 11 chevron.r + delta \| 10 chevron.r . $])


CNOT 门的一个有用的算子表示是：
#eqn("3.121",[$ "CNOT" ≡ \| 0 chevron.r chevron.l 0 \| ⊗ I + \| 1 chevron.r chevron.l 1 \| ⊗ X . $])
 上述表示真正抓住了 CNOT 门的相干量子本质。在经典的 CNOT 门中，我们可以说它是一个条件门，即该门根据第一位的值条件性地作用于第二位。在量子的 CNOT 门中，第二个操作受控于第一个量子比特的基态（因此得名“受控非门”）。也就是说，该门作用于量子态的叠加并保持这些叠加，在这样做时重新分配概率幅。门无效的一种情况是：第一个量子比特制备在态 $\| 0 chevron.r$ 中，而第二个量子比特的态是任意的。


#fig("3.7", [我们用于 (a) CNOT 门和 (b) 受控-$U$ 门的电路图。])[#image("/figures/F00477.png", width: 90%)]
受控-$U$ 门类似于（3.121）中的 CNOT 门。它只是将酉算子 $med U$（假设为单量子比特酉算子）作用于第二个量子比特，受控于第一个量子比特：
#eqn("3.122",[$ upright("controlled-") U ≡ \| 0 chevron.r chevron.l 0 \| ⊗ I + \| 1 chevron.r chevron.l 1 \| ⊗ U . $])
 控制量子比特也可以替代地关于任意正交归一基 ${\| phi.alt_0 chevron.r \, \|phi.alt_1⟩}$ 进行控制：
#eqn("3.123",[$ \| phi.alt_0 chevron.r chevron.l phi.alt_0 \| ⊗ I + \| phi.alt_1 chevron.r chevron.l phi.alt_1 \| ⊗ U . $])
 图 3.7 描绘了受控非门和受控-$U$ 操作的电路图。


#exer("3.5.3")[ 验证 $"CNOT"$ 门在计算基下的矩阵表示为：
#eqn("3.124",[$ mat(delim: "[", 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0) . $])


]



#exer("3.5.4")[ 考虑在 $"CNOT"$ 作用于第一和第二个量子比特之前和之后，对它们施加 Hadamard 门。证明该门等价于 $"CNOT"$，只不过是在 $+$/$-$ 基下（回想一下，$Z$ 算子会翻转 $+$/$-$ 基）：
#eqn("3.125",[$ H_1 H_2 "CNOT" H_1 H_2 = \| + chevron.r chevron.l + \| ⊗ I + \| - chevron.r chevron.l - \| ⊗ Z . $])


]



#exer("3.5.5")[ 证明两个具有相同控制量子比特的 $"CNOT"$ 门相互对易。 ]



#exer("3.5.6")[ 证明两个具有相同目标量子比特的 $"CNOT"$ 门相互对易。 ]




==== 3.5.4　不可克隆定理



不可克隆定理#idxterm("不可克隆定理")是量子理论中最简单的结果之一，但它却具有一些最为深远的影响。它指出，不可能构造出量子态的_通用复制器_。所谓通用复制器，是指能够复制输入其中的任意量子态的装置。初听起来，复制量子信息是不可能的或许令人惊讶，因为复制经典信息随处可见。

下面我们给出不可克隆定理的一个简单证明。用反证法，假设存在一个两量子比特酉算子 $U$，它作为量子信息的通用复制器。也就是说，如果我们输入任意态 $\| psi chevron.r = alpha \| 0 chevron.r + beta \| 1 chevron.r$ 作为第一个量子比特，并输入一个辅助量子比特 $\| 0 chevron.r$ 作为第二个量子比特，这样的装置应当将第一个量子比特“写入”第二个量子比特的位置，如下所示：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$U \| psi chevron.r \| 0 chevron.r$], [$= \| psi chevron.r \| psi chevron.r$], text(size: 9.2pt)[(3.126)],
  [$$], [$= (alpha \| 0 chevron.r + beta \| 1 chevron.r) (alpha \| 0 chevron.r + beta \| 1 chevron.r)$], text(size: 9.2pt)[(3.127)],
  [$$], [$= alpha^2 \| 0 chevron.r \| 0 chevron.r + alpha beta \| 0 chevron.r \| 1 chevron.r + alpha beta \| 1 chevron.r \| 0 chevron.r + beta^2 \| 1 chevron.r \| 1 chevron.r .$], text(size: 9.2pt)[(3.128)]
)
]
 该复制器是通用的，这意味着它能够复制任意态。特别是，它也复制态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$： 
#eqn("3.129",[$ U \| 0 chevron.r \| 0 chevron.r = \| 0 chevron.r \| 0 chevron.r \, U \| 1 chevron.r \| 0 chevron.r = \| 1 chevron.r \| 1 chevron.r . $])
 于是，量子理论的线性性意味着该酉算子作用于叠加态 $alpha \| 0 chevron.r + beta \| 1 chevron.r$ 的结果如下：
#eqn("3.130",[$ U (alpha \| 0 chevron.r + beta \| 1 chevron.r) \| 0 chevron.r = alpha \| 0 chevron.r \| 0 chevron.r + beta \| 1 chevron.r \| 1 chevron.r . $])
 然而，（3.128）中的结果与（3.130）中的结果相矛盾，因为这两个表达式并不必对所有 $alpha$ 和 $beta$ 都相等：
#eqn("3.131",[$ ∃ alpha \, beta : alpha^2 \| 0 chevron.r \| 0 chevron.r + alpha beta \| 0 chevron.r \| 1 chevron.r + alpha beta \| 1 chevron.r \| 0 chevron.r + beta^2 \| 1 chevron.r \| 1 chevron.r eq.not alpha \| 0 chevron.r \| 0 chevron.r + beta \| 1 chevron.r \| 1 chevron.r . $])
 因此，量子理论的线性性与通用量子复制器的存在相矛盾。

我们要强调的是，这一证明并不意味着不可能复制某些量子态——它只是表明不存在_通用_复制器。观察到对于 $alpha = 1 \, beta = 0$ 或 $alpha = 0 \, beta = 1$，（3.131）是成立的，因此我们可以复制在基 $\| 0 chevron.r \, \| 1 chevron.r$（或就此而言，在任何其他正交归一基）下制备的未知经典态。

不可克隆定理的另一个证明通过利用量子演化的酉性来导出矛盾。我们再次假设存在一个通用复制器 $U$。考虑两个任意态 $\| psi chevron.r$ 和 $\| phi.alt chevron.r$。如果通用复制器 $U$ 存在，那么它对这两个态执行如下复制操作： 
#eqn("3.132",[$ U \| psi chevron.r \| 0 chevron.r = \| psi chevron.r \| psi chevron.r \, U \| phi.alt chevron.r \| 0 chevron.r = \|phi.alt⟩ \| phi.alt chevron.r . $])
 考虑概率幅 $chevron.l psi \| chevron.l psi \| \| phi.alt chevron.r \| phi.alt chevron.r$：
#eqn("3.133",[$ chevron.l psi \| chevron.l psi \| \| phi.alt chevron.r \| phi.alt chevron.r = ⟨psi \| phi.alt⟩ ⟨psi \| phi.alt⟩ = ⟨psi \| phi.alt⟩^2 . $])
 关于 $chevron.l psi \| chevron.l psi \| \| phi.alt chevron.r \| phi.alt chevron.r$ 的以下关系同样成立，这可通过利用（3.132）中的结果以及酉性 $U^dagger U = I$ 得到：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l psi \| chevron.l psi \| \| phi.alt chevron.r \| phi.alt chevron.r$], [$= chevron.l psi \| chevron.l 0 \| U^dagger U \| phi.alt chevron.r \| 0 chevron.r$], text(size: 9.2pt)[(3.134)],
  [$$], [$= chevron.l psi \| chevron.l 0 \| \| phi.alt chevron.r \| 0 chevron.r$], text(size: 9.2pt)[(3.135)],
  [$$], [$= ⟨psi \| phi.alt⟩ ⟨0 \| 0⟩$], text(size: 9.2pt)[(3.136)],
  [$$], [$= ⟨psi \| phi.alt⟩ .$], text(size: 9.2pt)[(3.137)]
)
]
 因此，利用上述两个结果，我们发现
#eqn("3.138",[$ chevron.l psi \| chevron.l psi \| \| phi.alt chevron.r \| phi.alt chevron.r = ⟨psi \| phi.alt⟩^2 = ⟨psi \| phi.alt⟩ \, $])
 等式 $⟨psi \| phi.alt⟩^2 = ⟨psi \| phi.alt⟩$ 恰好在两种情况下成立，即 $⟨psi \| phi.alt⟩ = 1$ 和 $⟨psi \| phi.alt⟩ = 0$。第一种情况仅当两个态是同一个态时成立，第二种情况在两个态彼此正交时成立。因此，在任何其他情况下都不可能复制量子信息，因为这会与酉性相矛盾。

不可克隆定理在量子信息处理中有若干应用。首先，它是量子密钥分发协议安全性的基础，因为它确保攻击者无法复制通信双方用来建立秘密密钥的量子态。它在量子香农理论中也有应用，因为我们可以用它来推断一类称为擦除信道的量子信道的量子容量。我们将在第 24 章回到这一点。


#exer("3.5.7")[ 假设两个态 $\| psi chevron.r$ 和 $\| psi^perp chevron.r$ 是正交的：$chevron.l psi \| psi^perp chevron.r = 0 .$ 构造一个能够复制这两个态的两量子比特酉算子，即找出一个作用如下的酉算子 $U$： $U \| psi chevron.r \| 0 chevron.r = \| psi chevron.r \| psi chevron.r$，$U \| psi^perp chevron.r \| 0 chevron.r = \| psi^perp chevron.r \| psi^perp chevron.r .$ ]



#exer("3.5.8")[与不可克隆定理有些相关的是#idxterm("无删除定理")不可删除定理。假设我们有某个量子态 $\| psi chevron.r$ 的两份拷贝，目标是通过酉相互作用删除其中一份。也就是说，应当存在一个通用量子删除器 $U$，它对 $\| psi chevron.r$ 的两份拷贝以及一个辅助态 $\|A⟩$ 具有如下作用，而无论输入态 $\| psi chevron.r$ 是什么：
#eqn("3.139",[$ U \| psi chevron.r \| psi chevron.r \|A⟩ = \| psi chevron.r \| 0 chevron.r \|A'⟩ \, $])
 其中 $\|A'⟩$ 是另一个态。证明这是不可能的。 ]




==== 3.5.5　复合系统的测量



测量公设也推广到复合量子系统。再次假设我们拥有（3.99）中的两量子比特量子态。通过与单量子比特情形进行直接类比，我们可以确定如下概率幅：
#eqn("3.140",[$ ⟨00 \| xi⟩ = alpha \, ⟨01 \| xi⟩ = beta \, ⟨10 \| xi⟩ = gamma \, ⟨11 \| xi⟩ = delta . $])
 我们还可以定义如下投影算子：
#eqn("3.141",[$ Pi_00 ≡ \| 00 chevron.r chevron.l 00 \| \, Pi_01 ≡ \| 01 chevron.r chevron.l 01 \| \, Pi_10 ≡ \| 10 chevron.r chevron.l 10 \| \, Pi_11 ≡ \| 11 chevron.r chevron.l 11 \| \, $])
 并应用玻恩规则#idxterm("出生规则")来确定各个结果的概率：
#eqn("3.142",[$ ⟨xi\| Pi_00 \|xi⟩ = lr(|alpha|)^2 \, ⟨xi\| Pi_01 \|xi⟩ = lr(|beta|)^2 \, ⟨xi\| Pi_10 \|xi⟩ = lr(|gamma|)^2 \, ⟨xi\| Pi_11 \|xi⟩ = lr(|delta|)^2 . $])


假设我们希望仅对第一个量子比特执行 $Z$ 算子的测量。描述这种测量的投影算子集合是什么？答案类似于我们为复合系统演化所找到的结果。由于未对第二个量子比特进行测量，我们对其应用恒等算子。因此，测量算子集合为 
#eqn("3.143",[$ {Pi_0 ⊗ I \, Pi_1 ⊗ I} \, $])
，其中 $Pi_0$ 和 $Pi_1$ 的定义见（3.73）–（3.74）。该状态以概率 $⟨xi\| (Pi_0 ⊗ I) \|xi⟩ = lr(|alpha|)^2 + lr(|beta|)^2$ 坍缩为 
#eqn("3.144",[$ frac((Pi_0 ⊗ I) \|xi⟩, sqrt(⟨xi\| (Pi_0 ⊗ I) \|xi⟩)) = frac(alpha \| 00 chevron.r + beta \| 01 chevron.r, sqrt(lr(|alpha|)^2 + lr(|beta|)^2)) \, $])
，并以概率 $⟨xi\| (Pi_1 ⊗ I) \|xi⟩ = lr(|gamma|)^2 + lr(|delta|)^2$ 坍缩为 
#eqn("3.145",[$ frac((Pi_1 ⊗ I) \|xi⟩, sqrt(⟨xi\| (Pi_1 ⊗ I) \|xi⟩)) = frac(gamma \| 10 chevron.r + delta \| 11 chevron.r, sqrt(lr(|gamma|)^2 + lr(|delta|)^2)) \, $])
。再次通过 $sqrt(⟨xi\| (Pi_0 ⊗ I) \|xi⟩)$ 和 $sqrt(⟨xi\| (Pi_1 ⊗ I) \|xi⟩)$ 进行归一化，确保所得向量对应于一个物理状态。



=== 3.6　Entanglement



复合量子系统会产生一种独特的量子现象：_纠缠_。薛定谔（Schrödinger）首先观察到两个或更多的量子系统可以处于纠缠状态，并在注意到该现象的一些奇异后果后创造了这一术语。#footnote[薛定谔实际上使用了德语单词“Verschränkung”来描述这一现象，其字面翻译为“一些微小的部分，尽管彼此相距甚远，但它们之间的距离始终保持完全不变”。该词的英文单字翻译为“entanglement”（纠缠）。爱因斯坦将“Verschränkung”描述为“spukhafte Fernwirkung”，最贴切的翻译是“远距离幽灵般的效应”，或者更常见表述中的“超距幽灵作用”。]

我们首先考虑两个参与者（爱丽丝和鲍勃）可能共享的一个简单的、未纠缠的状态，以便观察未纠缠态与纠缠态的对照。假设他们共享状态 
#eqn("3.146",[$ \| 0 chevron.r_A \| 0 chevron.r_B \, $])
，其中爱丽丝拥有系统 $A$ 中的量子比特，鲍勃拥有系统 $B$ 中的量子比特。爱丽丝可以确定地说她的量子比特处于状态 $\| 0 chevron.r_A$，鲍勃可以确定地说他的量子比特处于状态 $\| 0 chevron.r_B$。这个场景并没有什么真正过于奇怪的地方。

现在，考虑复合量子状态 $\|Phi^(+)⟩_(A B)$：
#eqn("3.147",[$ \|Phi^(+)⟩_(A B) ≡ 1 / sqrt(2) (\| 0 chevron.r_A \| 0 chevron.r_B + \| 1 chevron.r_A \| 1 chevron.r_B) . $])
。爱丽丝再次拥有系统 $A$ 中的第一个量子比特，鲍勃拥有系统 $B$ 中的第二个量子比特。但现在，从上述描述中并不清楚如何确定爱丽丝的个体状态或鲍勃的个体状态。上述状态实际上是联合状态 $\| 0 chevron.r_A \| 0 chevron.r_B$ 和联合状态 $\| 1 chevron.r_A \| 1 chevron.r_B$ 的均匀叠加，在无噪量子理论中，无法用爱丽丝或鲍勃的个体状态来描述它。对于任意状态 $\| phi.alt chevron.r_A$ 或 $\| psi chevron.r_B$，我们也无法将纠缠态 $\|Phi^(+)⟩_(A B)$ 描述为形如 $\| phi.alt chevron.r_A \| psi chevron.r_B$ 的乘积态。这引出了以下一般性定义：


#thmbox("定义", "3.6.1", [Pure-State Entanglement])[纯二分态 $\| psi chevron.r_(A B)$ 是纠缠的，如果对于状态 $\| phi.alt chevron.r_A$ 和 $\| phi chevron.r_B$ 的任意选择，它都不能写成乘积态 $\| phi.alt chevron.r_A ⊗ \| phi chevron.r_B$。 ]



#exer("3.6.1")[ 证明纠缠态 $\|Phi^(+)⟩_(A B)$ 在 $+$/$-$ 基底中具有以下表示：
#eqn("3.148",[$ \|Phi^(+)⟩_(A B) = 1 / sqrt(2) (\|+⟩_A \| + chevron.r_B + \| - chevron.r_A \|-⟩_B) . $])


]


图 3.8 给出了纠缠的图形描绘。我们在本书中经常使用这种描绘。爱丽丝和鲍勃必须以某种方式接收纠缠，该图表表明某个源向他们分发了纠缠对。它表明爱丽丝和鲍勃在空间上是分离的，并且他们在一段时间后拥有了纠缠态。如果他们在（3.147）中共享该纠缠态，我们称他们共享了一个纠缠比特，或一个 #emph("ebit")。“ebit”一词暗示存在某种量化纠缠的方法，我们将在第 19 章中阐明这一概念。
#fig("3.8", [我们使用上图来描述两个参与方 $A$ 和 $B$ 之间共享的纠缠。该图表明一个源位置创建纠缠并将一个系统分发给 $A$，另一个系统分发给 $B$。纠缠的标准单位是 ebit $\|Phi^(+)⟩_(A B) ≡ \( \|00⟩_(A B) + \|11⟩_(A B) \) \/ sqrt(2)$。])[#image("/figures/F00478.png", width: 90%)]




==== 3.6.1　Entanglement as a Resource



在本书中，我们关注纠缠作为一种资源的使用。本书的大部分内容涉及量子信息处理资源理论，并且我们有一套用于资源理论的标准记号。让我们将共享 ebit 的资源表示为 
#eqn("3.149",[$ [q q] \, $])
，这意味着该 ebit 是两个参与者之间共享的无噪量子资源。方括号表示无噪资源，字母 $q$ 表示量子资源，两个字母 $q$ 表示双方资源。

我们使用纠缠的第一个例子是它在生成_共享随机性_中的作用。我们将一比特的共享随机性定义为两个二元随机变量 $X_A$ 和 $X_B$ 的以下概率分布：
#eqn("3.150",[$ p_(X_A \, X_B) \( x_A \, x_B \) = 1 / 2 delta \( x_A \, x_B \) \, $])
，其中 $delta$ 是克罗内克函数。假设爱丽丝拥有随机变量 $X_A$，鲍勃拥有随机变量 $X_B$。因此，以概率 $1 \/ 2$，他们要么都为零，要么都为一。我们将一比特共享随机性的资源表示为 
#eqn("3.151",[$ [c c] \, $])
，这表明一比特的共享随机性是两个参与者之间共享的无噪经典资源。

现在假设爱丽丝和鲍勃共享一个 ebit，并且他们决定各自在计算基下测量他们的量子比特。不失一般性，假设爱丽丝首先进行测量。因此，爱丽丝对 $Z_A$ 算子进行测量，这意味着她测量 $Z_A ⊗ I_B$（她不能对鲍勃的量子比特执行任何操作，因为他们在空间上是分隔的）。该测量的投影算子由 （3.143）给出，并且它们投影联合态。就在爱丽丝查看她的测量结果之前，她还不知道结果，我们可以将系统描述为处于以下量子态系综中：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$\| 0 chevron.r_A \| 0 chevron.r_B upright(" with probability ") 1 / 2 \,$], text(size: 9.2pt)[(3.152)],
  [$$], [$\| 1 chevron.r_A \| 1 chevron.r_B upright(" with probability ") 1 / 2 .$], text(size: 9.2pt)[(3.153)]
)
]
 上述系综有趣的地方在于，鲍勃的结果甚至在他测量之前、就在爱丽丝的测量发生后就已经确定了。假设爱丽丝知道她的测量结果是 $\| 0 chevron.r_A$。当鲍勃测量他的系统时，他以概率一获得状态 $\| 0 chevron.r_B$，并且_爱丽丝知道他测量出了这个结果_。此外，如果鲍勃获得 $\| 0 chevron.r_B$，他就会知道爱丽丝的状态是 $\| 0 chevron.r_A$。如果爱丽丝知道她的测量结果是 $\| 1 chevron.r_A$，同样的结果也成立。因此，该协议是他们生成如 （3.150）所定义的比特共享随机数的方法。

我们可以将上述协议表述为以下_资源不等式_：
#eqn("3.154",[$ [q q] gt.eq [c c] . $])
 上述资源不等式的物理解释是_存在一个协议，通过消耗左侧的资源并仅使用局域操作来生成右侧的资源_，正因如此，左侧的资源比右侧的资源更强。资源不等式理论在本书中扮演着重要角色，它是表达量子协议的一种实用的简写形式。

一个自然的问题是，是否存在一种协议，能够完全从共享随机数中生成纠缠。这是不可能做到的，证明这种资源不等价性的原因之一是另一种类型的不等式（不同于上述提到的资源不等式），称为 #idxterm("贝尔不等式")贝尔不等式。简而言之，贝尔定理对任何两个经典系统中的关联施加了上限。纠缠违反了这一不等式，这表明它没有已知的经典对应物。因此，纠缠是严格强于共享随机数的资源，并且 （3.154）中的资源不等式仅在给定的方向上成立。

共享随机数是经典信息论中的一种资源，在某些场景下可能很有用，但它实际上是一种相当弱的资源。当然，生成共享随机数并不是纠缠的唯一用途。事实证明，通过将纠缠资源与其他资源结合，我们可以构建更加奇特的协议，例如量子隐形传态协议或超密编码协议。我们将在 第 6 章 中讨论这些协议。


#exer("3.6.2")[ 利用习题 3.6.1 中的 ebit 表示，证明爱丽丝和鲍勃可以测量 $X$ 算子来生成共享随机数。双方通过在 $Z$ 或 $X$ 基下进行测量来获得共享随机数的能力，是基于纠缠的密钥分发协议的基础。 ]



#exer("3.6.3")[证明，如果存在一个通用量子克隆机，那么爱丽丝就有可能仅利用他们之间共享的 ebit 态 $\|Phi^(+)⟩_(A B)$ 且无需任何通信，就能以超光速向鲍勃发送信令。也就是说，展示这样一个协议的存在性。（提示：一种可能是，爱丽丝在她所持有的 ebit 部分局域测量 $X$ 或 $Z$ 泡利算子，然后鲍勃利用通用量子克隆机。考虑 （3.147）和（3.148）中 ebit 的表示。注意，这个问题的答案可能会有多种，因为如果我们假设克隆机的存在，量子理论实际上会变成非线性的！） ]




==== 3.6.2　CHSH 博弈中的纠缠



#idxterm("CHSH 游戏") #idxterm("贝尔定理")展示纠缠威力最简单的方法之一是两方博弈，被称为 CHSH 博弈（以克劳斯、霍恩、希莫尼和霍尔特的名字命名），它是贝尔定理中原始装置的一个特定变体。我们首先介绍博弈的规则，然后求出按照经典策略行事的玩家获胜概率的上限。最后，我们留作一个习题：证明共享最大纠缠贝尔态 $\|Phi^(+)⟩$ 的玩家使用量子策略获胜的机会可以高出大约 \$10%\$。这一结果被称为_贝尔定理_，代表了经典物理学与量子物理学之间最显著的分离之一。

该博弈的参与者是爱丽丝（Alice）和鲍勃（Bob），从博弈开始到结束，他们在空间上都是相互隔离的。博弈开始时，裁判（referee）一致随机地选择两个比特 $x$ 和 $y$。然后，裁判将 $x$ 发送给爱丽丝，将 $y$ 发送给鲍勃。此时，爱丽丝和鲍勃不允许以任何方式进行通信。爱丽丝向裁判回传一个比特 $a$，鲍勃回传一个比特 $b$。由于他们在空间上是隔离的，爱丽丝的响应比特 $a$ 不能依赖于鲍勃的输入比特 $y$；同理，鲍勃的响应比特 $b$ 也不能依赖于爱丽丝的输入比特 $x$。在收到响应比特 $a$ 和 $b$ 后，裁判确定 $x$ 和 $y$ 的逻辑与（AND）是否等于 $a$ 和 $b$ 的异或（exclusive OR）。如果是，那么爱丽丝和鲍勃赢得博弈。也就是说，获胜条件为 
#eqn("3.155",[$ x and y = a xor b . $])
 图 3.9 描绘了 CHSH 博弈。
#fig("3.9", [CHSH 游戏的描绘。裁判在第一轮将比特 $x$ 和 $y$ 发给 Alice 和 Bob。在第二轮，Alice 和 Bob 将比特 $a$ 和 $b$ 返回给裁判。])[#image("/figures/F00479.png", width: 80%)]


我们需要找出 CHSH 博弈获胜概率的表达式。设 $V \( x \, y \, a \, b \)$ 表示关于他们在博弈的某个特定实例中是否获胜的如下示性函数：
#eqn("3.156",[$ V \( x \, y \, a \, b \) = {1 & upright("if ") x and y = a xor b\
0 & upright("else") . $])
 存在一个条件概率分布 $p_(A B \| X Y) \( a \, b \| x \, y \)$，它对应于爱丽丝和鲍勃所采用的具体策略。由于输入 $x$ 和 $y$ 是均匀随机选择的，并且各自取两个可能的值，因此 $x$ 和 $y$ 的分布 $p_(X Y) \( x \, y \)$ 如下所示：
#eqn("3.157",[$ p_(X Y) \( x \, y \) = 1 \/ 4 . $])
 因此，CHSH 博弈获胜概率的表达式为 
#eqn("3.158",[$ 1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) p_(A B \| X Y) \( a \, b \| x \, y \) . $])



#fig("3.10", [CHSH 游戏中经典策略的各种简化：（i）不受限制的策略，（ii）要求参数 $lambda$ 与输入位 $x$ 和 $y$ 无关而得到的策略，及（iii）进一步要求 Alice 和 Bob 的行为相互独立，并且他们无法获取对方的输入位。])[#image("/figures/F00480.png", width: 64%)]
为了计算经典策略或量子策略下的这个获胜概率，我们需要进一步理解分布 $p_(A B \| X Y) \( a \, b \| x \, y \)$。为此，我们需要一种描述爱丽丝和鲍勃所采用策略的方法。出于这个目的，我们假设存在一个取值为 $lambda$ 的随机变量 $Lambda$，它描述经典策略或量子策略，其取值可以是矩阵中的所有条目，甚至可以取连续值。利用全概率公式，我们可以将条件概率 $p_(A B \| X Y) \( a \, b \| x \, y \)$ 展开如下：
#eqn("3.159",[$ p_(A B \| X Y) \( a \, b \| x \, y \) = integral d lambda p_(A B \| Lambda X Y) \( a \, b \| lambda \, x \, y \) p_(Lambda \| X Y) \( lambda \| x \, y \) \, $])
 其中 $p_(Lambda \| X Y) \( lambda \| x \, y \)$ 是一个条件概率分布。 以这种方式分解分布 $p_(A B \| X Y) \( a \, b \| x \, y \)$ 导出了图 3.10(i) 中对他们策略的描绘。



===== 3.6.2.1　经典策略



让我们假设他们按照经典策略行事。这种策略最一般形式是什么？观察图 3.10(i) 中的图片，其中有几个方面与我们对博弈运作方式的理解不一致。

在经典策略中，随机变量 $Lambda$ 对应于爱丽丝和鲍勃在_博弈开始前_可以共享的经典关联。他们可以在事先会面，并随机选择 $Lambda$ 的一个值 $lambda$。根据博弈的规范，爱丽丝和鲍勃的输入比特 $x$ 和 $y$ 是独立随机选择的，因此随机变量 $Lambda$ 不能依赖于比特 $x$ 和 $y$。所以条件分布 $p_(Lambda \| X Y) \( lambda \| x \, y \)$ 简化如下：
#eqn("3.160",[$ p_(Lambda \| X Y) \( lambda \| x \, y \) = p_Lambda \( lambda \) \, $])
 图 3.10(ii) 反映了这一约束。

接下来，爱丽丝和鲍勃在空间上是隔离的且各自独立行事，因此分布 $p_(A B \| Lambda X Y) \( a \, b \| lambda \, x \, y \)$ 具有如下的乘积形式：
#eqn("3.161",[$ p_(A B \| Lambda X Y) \( a \, b \| lambda \, x \, y \) = p_(A \| Lambda X Y) \( a \| lambda \, x \, y \) p_(B \| Lambda X Y) \( b \| lambda \, x \, y \) . $])
 但我们也说过，由于爱丽丝和鲍勃在空间上是隔离的，爱丽丝的策略不能依赖于鲍勃的输入比特 $y$，鲍勃的策略也不能依赖于爱丽丝的输入 $x$。然而，他们的策略可以依赖于随机变量 $Lambda$，在博弈开始前允许他们共享该变量。所有这些意味着，描述他们策略的条件分布应当具有如下的乘积形式：
#eqn("3.162",[$ p_(A B \| Lambda X Y) \( a \, b \| lambda \, x \, y \) = p_(A \| Lambda X) \( a \| lambda \, x \) p_(B \| Lambda Y) \( b \| lambda \, y \) \, $])
 图 3.10(iii) 反映了这一变化。现在，如果 $Lambda$ 对应于爱丽丝和鲍勃在博弈开始前都被允许访问的随机变量，那么图 3.10(iii) 就描绘了爱丽丝和鲍勃可以采用的最一般的经典策略。

综上所述，经典策略的条件分布$p_(A B \| X Y) \( a \, b \| x \, y \)$具有如下形式：
#eqn("3.163",[$ p_(A B \| X Y) \( a \, b \| x \, y \) = integral d lambda p_(A \| Lambda X) \( a \| lambda \, x \) p_(B \| Lambda Y) \( b \| lambda \, y \) p_Lambda \( lambda \) \, $])
现在我们可以考虑针对所有经典策略优化（3.158）中的获胜概率。 注意到，任意随机映射$p_(A \| Lambda X) \( a \| lambda \, x \)$都可以通过将一个确定性的二值函数$f \( a \| lambda \, x \, n \)$作用于一个取值由$n$标记的局域随机变量$N$来模拟。也就是说，我们总能找到一个随机变量$N$，使得
#eqn("3.164",[$ p_(A \| Lambda X) \( a \| lambda \, x \) = integral d n f \( a \| lambda \, x \, n \) p_N \( n \) . $])
对随机映射$p_(B \| Lambda Y) \( b \| lambda \, y \)$也是如此；即存在一个随机变量$M$，使得
#eqn("3.165",[$ p_(B \| Lambda Y) \( b \| lambda \, y \) = integral d m g \( b \| lambda \, y \, m \) p_M \( m \) \, $])
其中$g$是一个确定性的二值函数。因此，这意味着
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$p_(A B \| X Y) \( a \, b \| x \, y \)$], text(size: 9.2pt)[],
  [$$], [$= integral d lambda p_(A \| Lambda X) \( a \| lambda \, x \) p_(B \| Lambda Y) \( b \| lambda \, y \) p_Lambda \( lambda \)$], text(size: 9.2pt)[(3.166)],
  [$$], [$= integral d lambda [integral d n f \( a \| lambda \, x \, n \) p_N \( n \)] [integral d m g \( b \| lambda \, y \, m \) p_M \( m \)] p_Lambda \( lambda \)$], text(size: 9.2pt)[(3.167)],
  [$$], [$= integral integral integral d lambda d n d m f \( a \| lambda \, x \, n \) g \( b \| lambda \, y \, m \) p_Lambda \( lambda \) p_N \( n \) p_M \( m \) .$], text(size: 9.2pt)[(3.168)]
)
]
观察上面的最后一行，显然我们可以让共享随机变量$Lambda$包含局域随机变量$N$和$M$，从而可以将经典策略的任意条件分布$p_(A B \| X Y) \( a \, b \| x \, y \)$写成如下形式：
#eqn("3.169",[$ p_(A B \| X Y) \( a \, b \| x \, y \) = integral d lambda f' \( a \| lambda \, x \) g' \( b \| lambda \, y \) p_Lambda \( lambda \) \, $])
其中$f'$和$g'$是确定性的二值函数（与$f$和$g$相关）。将该表达式代入（3.158）中的获胜概率表达式，我们得到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) p_(A B \| X Y) \( a \, b \| x \, y \)$], text(size: 9.2pt)[],
  [$$], [$= 1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) integral d lambda f' \( a \| lambda \, x \) g' \( b \| lambda \, y \) p_Lambda \( lambda \)$], text(size: 9.2pt)[(3.170)],
  [$$], [$= integral d lambda p_Lambda \( lambda \) [1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) f' \( a \| lambda \, x \) g' \( b \| lambda \, y \)]$], text(size: 9.2pt)[(3.171)],
  [$$], [$lt.eq 1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) f' \( a \| lambda^(*) \, x \) g' \( b \| lambda^(*) \, y \) .$], text(size: 9.2pt)[(3.172)]
)
]
在第二个等式中，我们只是交换了对$lambda$的积分与求和。在最后一步的不等式中，我们利用了平均值总是小于最大值这一事实。也就是说，总存在某个特定值$lambda^(*)$，它所带来的获胜概率与对$lambda$所有取值取平均时相同或更高。由上述推导可知，在分析获胜概率时，只需考虑Alice和Bob的确定性策略即可。

既然我们现在知道在所有经典策略中确定性策略是最优的，那就让我们专注于这些策略。在确定性策略中，Alice会根据她收到的比特$x$来选择一个比特$a_x$；类似地，Bob会根据$y$来选择一个比特$b_y$。下表给出了在该确定性策略下，$x$和$y$的四种不同取值对应的获胜条件：
#eqn("3.173",[$ mat(delim: #none, x, y, x ∧ y, = a_x ⊕ b_y; 0, 0, 0, = a_0 ⊕ b_0; 0, 1, 0, = a_0 ⊕ b_1; 1, 0, 0, = a_1 ⊕ b_0; 1, 1, 1, = a_1 ⊕ b_1) . $])
然而，我们可以观察到他们不可能总是获胜。如果我们将列$x and y$中的各项相加，二元和等于1，而如果我们将列$= a_x xor b_y$中的各项相加，二元和等于0。因此，这些等式不可能全部同时满足。它们最多只能满足四个中的三个，从而使用经典确定性策略的最大获胜概率$p_(A B \| X Y) \( a \, b \| x \, y \)$至多为$3 \/ 4$：
#eqn("3.174",[$ 1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) p_(A B \| X Y) \( a \, b \| x \, y \) lt.eq 3 / 4 . $])
然后我们可以看到，他们达到这一上界的一个策略是：无论$x$和$y$的取值如何，Alice和Bob总是分别返回$a = 0$和$b = 0$。



===== 3.6.2.2　量子策略



Alice和Bob的量子策略是什么样的呢？这里的参数$lambda$可以对应于一个共享的量子态$\| phi.alt chevron.r_(A B)$。Alice和Bob根据他们各自收到的输入$x$和$y$的值执行局域测量。我们可以将Alice依赖于$x$的测量写作${ Pi_a^(\( x \)) }$，其中对于每个$x$，$Pi_a^(\( x \))$是一个投影算子，且$∑_a Pi_a^(\( x \)) = I$。类似地，我们可以将Bob依赖于$y$的测量写作${ Pi_b^(\( y \)) }$。此时我们改用玻恩规则来确定条件概率分布$p_(A B \| X Y) \( a \, b \| x \, y \)$：
#eqn("3.175",[$ p_(A B \| X Y) \( a \, b \| x \, y \) = chevron.l phi.alt \|_(A B) Pi_a^(\( x \)) ⊗ Pi_b^(\( y \)) \| phi.alt chevron.r_(A B) \, $])
于是，使用某一特定量子策略的获胜概率如下：
#eqn("3.176",[$ 1 / 4 ∑_(a \, b \, x \, y) V \( x \, y \, a \, b \) chevron.l phi.alt \|_(A B) Pi_a^(\( x \)) ⊗ Pi_b^(\( y \)) \| phi.alt chevron.r_(A B) . $])


有趣的是，如果Alice和Bob共享一个最大纠缠态，他们就能达到比仅共享经典关联更高的获胜概率。这是纠缠威力的一个体现，我们将证明如下量子策略在CHSH博弈中达到获胜概率$cos^2 \( pi \/ 8 \) ≈ 0.85$留作习题。


#exer("3.6.4")[ 假设Alice和Bob共享一个最大纠缠态$\|Phi^(+)⟩$。证明以下策略的获胜概率为$cos^2 \( pi \/ 8 \)$。如果Alice从裁判那里收到$x = 0$，她就在自己的系统上执行泡利$Z$测量，并在将$a = 0$与测量结果$+ 1$对应、将$a = 1$与测量结果$- 1$对应之后，将该测量结果作为“a”返回。（以下情形均采用相同的约定。）如果她收到$x = 1$，她就执行泡利$X$测量并将结果作为“a”返回。如果Bob从裁判那里收到$y = 0$，他就在自己的系统上执行$(X + Z) \/ sqrt(2)$测量并将结果作为$b$返回。如果Bob收到$y = 1$，他就执行$(Z - X) \/ sqrt(2)$测量并将结果作为$b$返回。 ]




===== 3.6.2.3　最大量子获胜概率

 #idxterm("Tsirelson 界限")

既然经典策略的获胜概率不可能超过$3 \/ 4$，人们自然会想量子策略的获胜概率是否存在一个上界。事实证明，$cos^2 \( pi \/ 8 \)$是 Alice 和 Bob 使用量子策略赢得 CHSH 博弈的最大概率，这一结果被称为_Tsirelson 界_。为了建立这一结果，让我们回到 CHSH 博弈。在输入$x$和$y$等于 00、01 或 10 的条件下，我们知道如果 Alice 和 Bob 返回相同的结果，他们就获胜。对于给定的量子策略，这种情况发生的概率是
#eqn("3.177",[$ chevron.l phi.alt \|_(A B) Pi_0^(\( x \)) ⊗ Pi_0^(\( y \)) \| phi.alt chevron.r_(A B) + chevron.l phi.alt \|_(A B) Pi_1^(\( x \)) ⊗ Pi_1^(\( y \)) \| phi.alt chevron.r_(A B) \, $])
而不发生的概率是
#eqn("3.178",[$ chevron.l phi.alt \|_(A B) Pi_0^(\( x \)) ⊗ Pi_1^(\( y \)) \| phi.alt chevron.r_(A B) + chevron.l phi.alt \|_(A B) Pi_1^(\( x \)) ⊗ Pi_0^(\( y \)) \| phi.alt chevron.r_(A B) . $])
因此，在$x$和$y$等于 00、01 或 10 的条件下，获胜概率减去失败概率为
#eqn("3.179",[$ chevron.l phi.alt \|_(A B) A^(\( x \)) ⊗ B^(\( y \)) \| phi.alt chevron.r_(A B) \, $])
其中我们将_可观测量_$A^(\( x \))$和$B^(\( y \))$定义如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$A^(\( x \))$], [$≡ Pi_0^(\( x \)) - Pi_1^(\( x \)) \,$], text(size: 9.2pt)[(3.180)],
  [$B^(\( y \))$], [$≡ Pi_0^(\( y \)) - Pi_1^(\( y \)) .$], text(size: 9.2pt)[(3.181)]
)
]
如果$x$和$y$都等于 1，那么 Alice 和 Bob 应当返回不同的结果，与上面类似，可以算出获胜概率减去失败概率等于
#eqn("3.182",[$ - chevron.l phi.alt \|_(A B) A^(\( 1 \)) ⊗ B^(\( 1 \)) \| phi.alt chevron.r_(A B) . $])
因此，当对输入比特的所有取值求平均时，获胜概率减去失败概率等于
#eqn("3.183",[$ 1 / 4 chevron.l phi.alt \|_(A B) C_(A B) \| phi.alt chevron.r_(A B) \, $])
其中$C_(A B)$是 CHSH 算子，定义为
#eqn("3.184",[$ C_(A B) ≡ A^(\( 0 \)) ⊗ B^(\( 0 \)) + A^(\( 0 \)) ⊗ B^(\( 1 \)) + A^(\( 1 \)) ⊗ B^(\( 0 \)) - A^(\( 1 \)) ⊗ B^(\( 1 \)) . $])
验证如下关系是一个简单的习题：
#eqn("3.185",[$ C_(A B)^2 = 4 I_(A B) - [A^(\( 0 \)) \, A^(\( 1 \))] ⊗ [B^(\( 0 \)) \, B^(\( 1 \))] . $])
算子$R$的无穷范数$lr(bar.v.double R bar.v.double)_oo$等于它的最大奇异值。它满足以下关系：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double c R bar.v.double)_oo$], [$= lr(|c|) lr(bar.v.double R bar.v.double)_oo \,$], text(size: 9.2pt)[(3.186)],
  [$lr(bar.v.double R S bar.v.double)_oo$], [$lt.eq lr(bar.v.double R bar.v.double)_oo lr(bar.v.double S bar.v.double)_oo \,$], text(size: 9.2pt)[(3.187)],
  [$lr(bar.v.double R + S bar.v.double)_oo$], [$lt.eq lr(bar.v.double R bar.v.double)_oo + lr(bar.v.double S bar.v.double)_oo \,$], text(size: 9.2pt)[(3.188)]
)
]
其中$c ∈ bb(C)$，并且$S$是另一个算子。利用这些关系，我们发现
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double C_(A B)^2 bar.v.double)_oo$], [$= lr(bar.v.double 4 I_(A B) - [A^(\( 0 \)) \, A^(\( 1 \))] ⊗ [B^(\( 0 \)) \, B^(\( 1 \))] bar.v.double)_oo$], text(size: 9.2pt)[(3.189)],
  [$$], [$lt.eq 4 lr(bar.v.double I_(A B) bar.v.double)_oo + lr(bar.v.double [A^(\( 0 \)) \, A^(\( 1 \))] ⊗ [B^(\( 0 \)) \, B^(\( 1 \))] bar.v.double)_oo$], text(size: 9.2pt)[(3.190)],
  [$$], [$= 4 + lr(bar.v.double [A^(\( 0 \)) \, A^(\( 1 \))] bar.v.double)_oo lr(bar.v.double [B^(\( 0 \)) \, B^(\( 1 \))] bar.v.double)_oo$], text(size: 9.2pt)[(3.191)],
  [$$], [$lt.eq 4 + 2 dot.op 2 = 8 \,$], text(size: 9.2pt)[(3.192)]
)
]
这意味着
#eqn("3.193",[$ lr(bar.v.double C_(A B) bar.v.double)_oo lt.eq sqrt(8) = 2 sqrt(2) . $])
结合这一结论和（3.183）中的表达式，对于任何量子策略，获胜概率减去失败概率永远不可能大于$sqrt(2) \/ 2$。再加上获胜概率与失败概率之和等于 1 这一事实，我们发现任何量子策略的获胜概率永远不可能大于$1 \/ 2 + sqrt(2) \/ 4 = cos^2 \( pi \/ 8 \)$。



==== 3.6.3　Bell 态

 #idxterm("贝尔态")除了标准的 ebit 之外，还有其他有用的纠缠态。假设 Alice 对她所持有的那部分 ebit $\|Phi^(+)⟩_(A B)$执行一个$Z_A$操作。那么得到的态为
#eqn("3.194",[$ \|Phi^(-)⟩_(A B) ≡ 1 / sqrt(2) (\| 00 chevron.r_(A B) - \| 11 chevron.r_(A B)) . $])
类似地，如果 Alice 执行一个$X$算子或一个$Y$算子，全局态（在相差一个全局相位的前提下）分别变换为以下态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|Psi^(+)⟩_(A B)$], [$≡ 1 / sqrt(2) (\| 01 chevron.r_(A B) + \| 10 chevron.r_(A B)) \,$], text(size: 9.2pt)[(3.195)],
  [$\|Psi^(-)⟩_(A B)$], [$≡ 1 / sqrt(2) (\| 01 chevron.r_(A B) - \| 10 chevron.r_(A B)) .$], text(size: 9.2pt)[(3.196)]
)
]
态$\|Phi^(+)⟩_(A B)$、$\|Phi^(-)⟩_(A B)$、$\|Psi^(+)⟩_(A B)$和$\|Psi^(-)⟩_(A B)$被称为_Bell 态_，是两量子比特系统中最重要的纠缠态。它们构成两量子比特空间的一组正交归一基，称为_Bell 基_。我们也可以将 Bell 态标记为
#eqn("3.197",[$ \|Phi^(z x)⟩_(A B) ≡ Z_A^z X_A^x \|Phi^(+)⟩_(A B) \, $])
其中两位二进制数$z x$表示 Alice 施加的是$I_A$、$Z_A$、$X_A$还是$Z_A X_A$。于是态$\|Phi^00⟩_(A B)$、$\|Phi^01⟩_(A B)$、$\|Phi^10⟩_(A B)$和$\|Phi^11⟩_(A B)$分别与态$\|Phi^(+)⟩_(A B)$、$\|Psi^(+)⟩_(A B)$、$\|Phi^(-)⟩_(A B)$和$\|Psi^(-)⟩_(A B)$相对应。


#exer("3.6.5")[ 证明 Bell 态构成一组正交归一基：
#eqn("3.198",[$ ⟨Phi^(z_1 x_1) \| Phi^(z_2 x_2)⟩ = delta_(z_1 \, z_2) delta_(x_1 \, x_2) . $])


]



#exer("3.6.6")[ 证明以下恒等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| 00 chevron.r_(A B)$], [$= 1 / sqrt(2) (\|Phi^(+)⟩_(A B) + \|Phi^(-)⟩_(A B)) \,$], text(size: 9.2pt)[(3.199)],
  [$\| 01 chevron.r_(A B)$], [$= 1 / sqrt(2) (\|Psi^(+)⟩_(A B) + \|Psi^(-)⟩_(A B)) \,$], text(size: 9.2pt)[(3.200)],
  [$\| 10 chevron.r_(A B)$], [$= 1 / sqrt(2) (\|Psi^(+)⟩_(A B) - \|Psi^(-)⟩_(A B)) \,$], text(size: 9.2pt)[(3.201)],
  [$\| 11 chevron.r_(A B)$], [$= 1 / sqrt(2) (\|Phi^(+)⟩_(A B) - \|Phi^(-)⟩_(A B)) .$], text(size: 9.2pt)[(3.202)]
)
]


]



#exer("3.6.7")[ 利用（3.197）中的关系证明以下恒等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|Phi^(+)⟩_(A B)$], [$= 1 / sqrt(2) (\|+ +⟩_(A B) + \|- -⟩_(A B)) \,$], text(size: 9.2pt)[(3.203)],
  [$\|Phi^(-)⟩_(A B)$], [$= 1 / sqrt(2) (\|- +⟩_(A B) + \|+ -⟩_(A B)) \,$], text(size: 9.2pt)[(3.204)],
  [$\|Psi^(+)⟩_(A B)$], [$= 1 / sqrt(2) (\|+ +⟩_(A B) - \|- -⟩_(A B)) \,$], text(size: 9.2pt)[(3.205)],
  [$\|Psi^(-)⟩_(A B)$], [$= 1 / sqrt(2) (\|- +⟩_(A B) - \|+ -⟩_(A B)) .$], text(size: 9.2pt)[(3.206)]
)
]


]


纠缠是量子计算、量子通信以及本书所探讨的量子香农理论框架中最有用的资源之一。本书的目标仅仅是将纠缠作为一种资源来研究，但纠缠还有许多其他方面值得研究，例如纠缠度量、多体纠缠和广义 Bell 不等式 （Horodecki et al., 2009）。



=== 3.7　总结以及向量子dit态的推广



现在，我们通过用$d$维系统上的量子态来总结无噪量子理论的主要公设，从而结束对其的概述。这类态被称为_量子dit态_，类比于二维量子系统的名称“量子比特”。



==== 3.7.1　量子dit



一个量子dit #idxterm("量子位")态$\| psi chevron.r$是某个$d$维量子系统的一组正交归一基态${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$的任意叠加：
#eqn("3.207",[$ \| psi chevron.r ≡ ∑_(j = 0)^(d - 1) alpha_j \| j chevron.r . $])
振幅$alpha_j$满足归一化条件$∑_(j = 0)^(d - 1) lr(|alpha_j|)^2 = 1$。



==== 3.7.2　酉演化



量子理论的第一条公设是，我们可以对该态执行一个酉（可逆）演化$U$。得到的态是$U \| psi chevron.r \,$，这意味着我们将算子$U$作用在态$\| psi chevron.r$上。

酉演化的一个例子是循环移位算子$X \( x \)$，它对正交归一态${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$的作用如下：
#eqn("3.208",[$ X \( x \) \| j chevron.r = \|x xor j⟩ \, $])
其中$xor$是循环加法算子，意即加法的结果是$(x + j) mod (d)$。注意到$X$ Pauli 算子在量子比特计算基态上具有类似的行为，因为
#eqn("3.209",[$ X \| i chevron.r = \|i xor 1⟩ \, $])
对$i ∈ {0 \, 1}$成立。因此，算子$X \( x \)$是$X$ Pauli 算子的量子dit推广。


#exer("3.7.1")[ 证明$X \( x \)$的逆是$X \( - x \)$。 ]



#exer("3.7.2")[ 证明 $X \( x \)$ 算子关于标准基 ${ \| j chevron.r }$ 的矩阵表示 $X \( x \)$ 是一个矩阵元为 $[X \( x \)]_(i \, j) = delta_(i \, j xor x) .$ 的矩阵。 ]


酉演化的另一个例子是_相位算子_ $Z \( z \)$。它对基态施加一个依赖于态的相位。它在量子dit计算基态 ${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$ 上的作用如下：
#eqn("3.210",[$ Z \( z \) \| j chevron.r = exp {i 2 pi z j \/ d} \|j⟩ . $])
 该算子是泡利 $Z$ 算子在量子dit情形下的类似物。这 $d^2$ 个算子 ${X \( x \) Z \( z \)}_(x \, z ∈ {0 \, dots.h \, d - 1})$ 称为 #idxterm("海森堡-韦尔算符") _海森堡–外尔算子_。


#exer("3.7.3")[ 证明当维数 $d = 2$ 时，$Z \( 1 \)$ 等价于泡利 $Z$ 算子。 ]



#exer("3.7.4")[ 证明 $Z \( z \)$ 的逆是 $Z \( - z \)$。 ]



#exer("3.7.5")[ 证明相位算子 $Z \( z \)$ 关于标准基 ${ \| j chevron.r }$ 的矩阵表示为
#eqn("3.211",[$ [Z \( z \)]_(j \, k) = exp {i 2 pi z j \/ d} delta_(j \, k) . $])
 特别地，这一结果表明 $Z \( z \)$ 算子关于量子dit计算基态 ${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$ 具有对角矩阵表示。 因此，量子dit计算基态 ${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$ 是相位算子 $Z \( z \)$ 的本征态（类似于量子比特计算基态是泡利 $Z$ 算子的本征态）。本征态 $\| j chevron.r$ 对应的本征值是 $exp {i 2 pi z j \/ d}$。 ]



#exer("3.7.6")[ 证明循环移位算子 $X \( 1 \)$ 的本征态 $\| tilde(l) chevron.r$ 是傅里叶变换态 $\| tilde(l) chevron.r$， 其中
#eqn("3.212",[$ \| tilde(l) chevron.r ≡ 1 / sqrt(d) ∑_(j = 0)^(d - 1) exp {i 2 pi l j \/ d} \| j chevron.r \, $])
 且 $l$ 是集合 ${0 \, dots.h \, d - 1}$ 中的整数。证明态 $\| tilde(l) chevron.r$ 对应的本征值是 $exp {- i 2 pi l \/ d}$。由此得出这些态也是算子 $X \( x \)$ 的本征态，但对应的本征值是 $exp {- i 2 pi l x \/ d}$。 ]



#exer("3.7.7")[ 证明 $+$/$-$ 基态是式（3.212）中态在 $d = 2$ 时的特例。 ]



#exer("3.7.8")[ 傅里叶变换#idxterm("傅里叶变换") 算子 $F$ 是 Hadamard $H$ 在量子dit情形下的类似物。我们将其定义为把 $Z$ 的本征态映为 $X$ 的本征态：$F ≡ ∑_(j = 0)^(d - 1) \| tilde(j) chevron.r chevron.l j \| \,$，其中态 $\| tilde(j) chevron.r$ 定义于式（3.212）。它对量子dit计算基态执行如下变换：
#eqn("3.213",[$ \| j chevron.r arrow.r 1 / sqrt(d) ∑_(k = 0)^(d - 1) exp {i 2 pi j k \/ d} \| k chevron.r . $])
 证明傅里叶变换算子 $F$ 满足如下关系： $F X \( x \) F^dagger = Z \( x \)$，$F Z \( z \) F^dagger = X \( - z \)$。 ]



#exer("3.7.9")[ 证明循环移位算子 $X \( x \)$ 和相位算子 $Z \( z \)$ 的对易关系如下：
#eqmulti("3.214",[$ X \( x_1 \) Z \( z_1 \) X \( x_2 \) Z \( z_2 \) =\
exp {2 pi i (z_1 x_2 - x_1 z_2) \/ d} X \( x_2 \) Z \( z_2 \) X \( x_1 \) Z \( z_1 \) . $])
 你可以先证明如下关系来得到该结果：
#eqn("3.215",[$ X \( x \) Z \( z \) = exp {- 2 pi i z x \/ d} Z \( z \) X \( x \) . $])


]




==== 3.7.3　量子dit的测量



量子dit的测量与量子比特的测量类似。假设我们有某个态 $\| psi chevron.r$。进一步假设我们想要测量某个厄米算子 $A$，其对角化形式如下：
#eqn("3.216",[$ A = ∑_j f \( j \) Pi_j \, $])
 其中 $Pi_j Pi_k = Pi_j delta_(j \, k)$，且 $∑_j Pi_j = I$。那么对算子 $A$ 的测量将以如下概率返回结果 $j$：
#eqn("3.217",[$ p \( j \) = chevron.l psi \| Pi_j \| psi chevron.r \, $])
 且所得的态为
#eqn("3.218",[$ frac(Pi_j \| psi chevron.r, sqrt(p \( j \))) . $])
 算子 $A$ 的期望值计算与量子比特情形类似：
#eqn("3.219",[$ bb(E) [A] = ∑_j f \( j \) chevron.l psi \| Pi_j \| psi chevron.r = chevron.l psi \| ∑_j f \( j \) Pi_j \| psi chevron.r = chevron.l psi \| A \| psi chevron.r . $])


我们给出两个可能需要测量的量子dit算子的简短例子。算子 $X \( 1 \)$ 和 $Z \( 1 \)$ 并不完全类似于对应的泡利 $X$ 和泡利 $Z$ 算子，因为 $X \( 1 \)$ 和 $Z \( 1 \)$ 不是厄米算子。因此，我们不能直接测量这些算子。取而代之，我们构造一些本质上等价于“测量算子” $X \( 1 \)$ 和 $Z \( 1 \)$ 的算子。让我们先考虑 $Z \( 1 \)$ 算子。它的本征态是量子dit计算基态 ${\| j chevron.r}_(j ∈ {0 \, dots.h \, d - 1})$。我们可以构造算子 $M_(Z \( 1 \))$ 如下： 
#eqn("3.220",[$ M_(Z \( 1 \)) ≡ ∑_(j = 0)^(d - 1) j \| j chevron.r chevron.l j \| . $])
 测量该算子等价于在量子dit计算基下进行测量。对于处于式（3.207）中态的量子dit $\| psi chevron.r$，该算子的期望值为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E) [M_(Z \( 1 \))]$], [$= chevron.l psi \| M_(Z \( 1 \)) \| psi chevron.r$], text(size: 9.2pt)[(3.221)],
  [$$], [$= ∑_(j' = 0)^(d - 1) chevron.l j' \| alpha_(j')^(*) ∑_(j = 0)^(d - 1) j \| j chevron.r chevron.l j \| ∑_(j^('') = 0)^(d - 1) alpha_(j^('')) \|j^('')⟩$], text(size: 9.2pt)[(3.222)],
  [$$], [$= ∑_(j' \, j \, j^('') = 0)^(d - 1) j alpha_(j')^(*) alpha_(j^('')) ⟨j' \| j⟩ ⟨j \| j^('')⟩$], text(size: 9.2pt)[(3.223)],
  [$$], [$= ∑_(j = 0)^(d - 1) j lr(|alpha_j|)^2 .$], text(size: 9.2pt)[(3.224)]
)
]
 类似地，我们可以利用 $X \( 1 \)$ 算子的本征态 $\| j chevron.r_X$ 构造一个算子 $M_(X \( 1 \))$，用于“测量算子 $X \( 1 \)$”：
#eqn("3.225",[$ M_(X \( 1 \)) ≡ ∑_(j = 0)^(d - 1) j \| tilde(j) chevron.r chevron.l tilde(j) \| . $])
 我们将确定测量 $M_(X \( 1 \))$ 算子时的期望值留作习题。


#exer("3.7.10")[ 假设量子dit处于式（3.207）中的态 $\| psi chevron.r$。证明 $M_(X (1))$ 算子的期望值为
#eqn("3.226",[$ bb(E) [M_(X \( 1 \))] = 1 / d ∑_(j = 0)^(d - 1) j lr(|∑_(j' = 0)^(d - 1) alpha_(j') exp {- i 2 pi j' j \/ d}|)^2 . $])
 _提示_：首先证明我们可以将态 $\| psi chevron.r$ 在 $X \( 1 \)$ 的本征基下表示如下：
#eqn("3.227",[$ \| psi chevron.r = ∑_(l = 0)^(d - 1) 1 / sqrt(d) (∑_(j = 0)^(d - 1) alpha_j exp {- i 2 pi l j \/ d}) \| tilde(l) chevron.r . $])


]




==== 3.7.4　量子dit的复合系统



我们同样可以通过使用张量积来定义多个量子dit的系统。系统 $A$ 和 $B$ 上的一般两量子dit态具有如下形式：
#eqn("3.228",[$ \|xi⟩_(A B) ≡ ∑_(j \, k = 0)^(d - 1) alpha_(j \, k) \| j chevron.r_A \| k chevron.r_B . $])
 两量子dit态的演化与之前类似。假设 Alice 对她的量子dit施加一个酉算子 $U_A$。结果如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(U_A ⊗ I_B) \|xi⟩_(A B)$], [$= (U_A ⊗ I_B) ∑_(j \, k = 0)^(d - 1) alpha_(j \, k) \|j⟩_A \| k chevron.r_B$], text(size: 9.2pt)[(3.229)],
  [$$], [$= ∑_(j \, k = 0)^(d - 1) alpha_(j \, k) (U_A \| j chevron.r_A) \| k chevron.r_B \,$], text(size: 9.2pt)[(3.230)]
)
]
 这由线性性得出。Bob 施加局域酉算子 $U_B$ 也具有类似的形式。施加某个全局酉算子 $U_(A B)$ 则得到态 
#eqn("3.231",[$ U_(A B) \|xi⟩_(A B) . $])




===== 3.7.4.1　量子dit贝尔态



双 qudit #idxterm("贝尔态")态同样可以纠缠。最大纠缠 qudit 态如下：
#eqn("3.232",[$ \|Phi⟩_(A B) ≡ 1 / sqrt(d) ∑_(i = 0)^(d - 1) \| i chevron.r_A \| i chevron.r_B . $])
 当爱丽丝拥有第一个 qudit、鲍勃拥有第二个 qudit 且它们在空间上分离时，上述态是一种被称为 #emph("edit")（发音为“ee $dot.op$ dit”）的资源。 它在第 6 章讨论的 qudit 版本的量子隐形传态协议和超密编码协议中非常有用。在全书过程中，我们经常发现使用未归一化的最大纠缠向量会很方便：
#eqn("3.233",[$ \| Gamma chevron.r_(A B) ≡ ∑_(i = 0)^(d - 1) \|i⟩_A \| i chevron.r_B . $])


考虑将算子 $X \( x \) Z \( z \)$ 作用于爱丽丝所持有的最大纠缠态 $\|Phi⟩_(A B)$ 的份额上。我们使用以下记号：
#eqn("3.234",[$ \| Phi^(x \, z) chevron.r_(A B) ≡ (X_A \( x \) Z_A \( z \) ⊗ I_B) \|Phi⟩_(A B) . $])
 这 $d^2$ 个态 ${\| Phi^(x \, z) chevron.r_(A B)}_(x \, z = 0)^(d - 1)$ 被称为 qudit 贝尔态，它们在 qudit 量子协议和量子香农理论中非常重要。 习题 3.7.11 要求你验证这些态构成一个完备的正交归一基。因此，人们可以在 qudit 贝尔基下对两个 qudit 进行测量。与量子比特的情况类似，通过推广第 3.6.1 节中的论证，很容易看出该 qudit 态可以产生一个共享随机性的 #emph("dit")。


#exer("3.7.11")[ 证明态集合 ${\| Phi^(x \, z) chevron.r_(A B)}_(x \, z = 0)^(d - 1)$ 构成一个完备的正交归一基：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l Phi^(x_1 \, z_1) \| Phi^(x_2 \, z_2) chevron.r$], [$= delta_(x_1 \, x_2) delta_(z_1 \, z_2) \,$], text(size: 9.2pt)[(3.235)],
  [$∑_(x \, z = 0)^(d - 1) \| Phi^(x \, z) chevron.r chevron.l Phi^(x \, z) \|_(A B)$], [$= I_(A B) .$], text(size: 9.2pt)[(3.236)]
)
]


]



#exer("3.7.12")[证明对于最大纠缠态 $\|Phi⟩_(A B)$（如（3.232）中所定义）以及任意 $d × d$ 矩阵 $M$，以下“转置技巧”或“回弹”性质成立：
#eqn("3.237",[$ (M_A ⊗ I_B) \|Phi⟩_(A B) = (I_A ⊗ M_B^T) \|Phi⟩_(A B) \, $])
 其中 $M^T$ 是算子 $M$ 相对于（3.232）中的基 ${\| i chevron.r_B}$ 的转置。其含义是，爱丽丝对 $\|Phi⟩_(A B)$ 的某些局域操作等价于鲍勃在他所持有的那部分态上执行该操作的转置。当然，对于来自（3.233）的未归一化最大纠缠向量 $\| Gamma chevron.r_(A B)$，相同的等式也成立：
#eqbody([$ (M_A ⊗ I_B) \| Gamma chevron.r_(A B) = (I_A ⊗ M_B^T) \| Gamma chevron.r_(A B) . $])


]




=== 3.8　施密特分解



施密特分解#idxterm("施密特分解")是量子信息论中分析二分纯态最重要的工具之一，它表明可以将任何纯二分态分解为协调的正交归一态的叠加。它是线性代数中著名的奇异值分解定理的推论。我们将该结果正式表述为以下定理：


#thmbox("定理", "3.8.1", [施密特分解])[假设我们有一个二分纯态：
#eqn("3.238",[$ \| psi chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B \, $])
 其中 $cal(H)_A$ 和 $cal(H)_B$ 是有限维希尔伯特空间，不一定具有相同的维数，且 $lr(bar.v.double \| psi chevron.r_(A B) bar.v.double)_2 = 1$。那么可以将该态表示为如下形式：
#eqn("3.239",[$ \| psi chevron.r_(A B) ≡ ∑_(i = 0)^(d - 1) lambda_i \|i⟩_A \| i chevron.r_B \, $])
 其中振幅 $lambda_i$ 是实数、严格正的，且归一化为 $∑_i lambda_i^2 = 1$，态 ${ \| i chevron.r_A }$ 构成系统 $A$ 的正交归一基，态 ${ \| i chevron.r_B }$ 构成系统 $B$ 的正交归一基。向量 $[lambda_i]_(i ∈ {0 \, dots.h \, d - 1})$ 称为施密特系数向量。二分态的施密特秩 $d$ 等于其施密特分解中施密特系数 $lambda_i$ 的数量，并满足
#eqn("3.240",[$ d lt.eq min {dim \( cal(H)_A \) \, dim \( cal(H)_B \)} . $])


]



#proofblock[这本质上是矩阵奇异值分解的重新表述。考虑一个任意的二分纯态 $\| psi chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B$。设 $d_A ≡ dim \( cal(H)_A \)$ 且 $d_B ≡ dim \( cal(H)_B \)$。我们可以将 $\| psi chevron.r_(A B)$ 表示为：
#eqn("3.241",[$ \| psi chevron.r_(A B) = ∑_(j = 0)^(d_A - 1) ∑_(k = 0)^(d_B - 1) alpha_(j \, k) \| j chevron.r_A \| k chevron.r_B \, $])
 其中包含某些振幅 $alpha_(j \, k)$ 以及分别在系统 $A$ 和 $B$ 上的某些正交归一基 ${ \|j⟩_A }$ 和 ${ \| k chevron.r_B }$。让我们将由系数 $alpha_(j \, k)$ 构成的矩阵写成某个 $d_A × d_B$ 矩阵 $G$，其中
#eqn("3.242",[$ [G]_(j \, k) = alpha_(j \, k) . $])
 既然每个矩阵都有奇异值分解，我们可以将 $G$ 写为：
#eqn("3.243",[$ G = U Lambda V \, $])
 其中 $U$ 是一个 $d_A × d_A$ 酉矩阵， $V$ 是一个 $d_B × d_B$ 酉矩阵，而 $Lambda$ 是一个 $d_A × d_B$ 矩阵，其对角线上有 $d$ 个实数、严格正的数字 $lambda_i$，其余地方为零。让我们将 $U$ 的矩阵元素记为 $u_(j \, i)$，将 $V$ 的矩阵元素记为 $v_(i \, k)$。于是上述矩阵方程等价于以下一组方程：
#eqn("3.244",[$ alpha_(j \, k) = ∑_(i = 0)^(d - 1) u_(j \, i) lambda_i v_(i \, k) . $])
 让我们将此代入（3.241）中对态的表达式：
#eqn("3.245",[$ \| psi chevron.r_(A B) = ∑_(j = 0)^(d_A - 1) ∑_(k = 0)^(d_B - 1) (∑_(i = 0)^(d - 1) u_(j \, i) lambda_i v_(i \, k)) \| j chevron.r_A \| k chevron.r_B . $])
 利用张量积的性质重新调整一些项，我们发现：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| psi chevron.r_(A B)$], [$= ∑_(i = 0)^(d - 1) lambda_i (∑_(j = 0)^(d_A - 1) u_(j \, i) \| j chevron.r_A) ⊗ (∑_(k = 0)^(d_B - 1) v_(i \, k) \| k chevron.r_B)$], text(size: 9.2pt)[(3.246)],
  [$$], [$= ∑_(i = 0)^(d - 1) lambda_i \| i chevron.r_A \| i chevron.r_B \,$], text(size: 9.2pt)[(3.247)]
)
]
 其中我们将 $A$ 系统上的正交归一基定义为 $\|i⟩_A ≡ ∑_j u_(j \, i) \| j chevron.r_A$，并将 $B$ 系统上的正交归一基定义为 $\| i chevron.r_B ≡ ∑_k v_(i \, k) \| k chevron.r_B$。这最后一步完成了定理的证明，但习题 3.8.1 要求你验证态集合 ${ \| i chevron.r_A }$ 构成一个正交归一基（关于态集合 ${ \| i chevron.r_B }$ 的证明是类似的）。 ]


停下来进一步思考一下，定理 3.8.1 的陈述其实相当令人惊叹。例如，Alice 的希尔伯特空间 $cal(H)_A$ 可能是一个二维的量子比特希尔伯特空间，而 Bob 的希尔伯特空间 $cal(H)_B$ 的维数则可能是十亿（或其他某个大数）。那么，尽管 Bob 的希尔伯特空间维数如此巨大，只要我们知道系统 $A$ 和 $B$ 的态是纯态，就总能在 $cal(H)_B$ 中找到一个二维子空间，它与 $cal(H)_A$ 一起就足以表示该态。因此，在这个例子中，所有那些额外的自由度都是不必要的。在量子香农理论中，我们经常需要在纯态上对某些函数进行优化。在这种情况下，施密特分解定理有助于限制我们在这类优化问题中必须考虑的空间规模。


#thmbox("注记", "3.8.1", none)[ 施密特分解不仅适用于二体系统，也适用于任意数量且可进行二体划分的系统。例如，假设系统 $A B C D E$ 上有一个态 $\| phi.alt chevron.r_(A B C D E)$。我们可以把 $A B$ 视为一个系统的一部分，把 $C D E$ 视为另一个系统的一部分，并将该态的施密特分解写如下：
#eqn("3.248",[$ \| phi.alt chevron.r_(A B C D E) = ∑_y sqrt(p_Y \( y \)) \| y chevron.r_(A B) \| y chevron.r_(C D E) \, $])
 其中 ${ \| y chevron.r_(A B) }$ 是联合系统 $A B$ 的一组正交归一基，而 ${ \| y chevron.r_(C D E) }$ 是联合系统 $C D E$ 的一组正交归一基。 ]



#exer("3.8.1")[ 利用矩阵 $U$ 的酉性，验证定理 3.8.1 证明中的态集合 ${ \|i⟩_A }$ 构成一组正交归一基。 ]



#exer("3.8.2")[ 证明施密特分解提供了一种判别纯态是纠缠态还是乘积态的方法。具体而言，证明一个纯二体态是纠缠态，当且仅当它有不止一个施密特系数。首先，假设纯二体态 $\| phi.alt chevron.r_(A B)$ 只有一个施密特系数。证明它与乘积态的最大重叠等于一：
#eqn("3.249",[$ max_(\| phi chevron.r_A \, \| psi chevron.r_B) lr(|chevron.l phi \|_A ⊗ chevron.l psi \|_B \| phi.alt chevron.r_(A B)|)^2 = 1 . $])
 现在，假设态 $\| phi.alt chevron.r_(A B)$ 有不止一个施密特系数。证明该态与乘积态的最大重叠严格小于一（因此它不能写成乘积态）：
#eqn("3.250",[$ max_(\| phi chevron.r_A \, \| psi chevron.r_B) lr(|chevron.l phi \|_A ⊗ chevron.l psi \|_B \| phi.alt chevron.r_(A B)|)^2 < 1 . $])
 （_提示：用施密特！用施瓦茨！（即柯西–施瓦茨不等式……）_） ]




=== 3.9　历史与延伸阅读



有许多优秀的量子力学书籍概述了相关的数学背景，（Bohm, 1989）、（Sakurai, 1994） 以及 （Nielsen and Chuang, 2000） 的著作均在此列。资源不等式形式体系的思想最早出现在科普文章 （Bennett, 1995） 以及 Bennett 的另一篇论文 （Bennett, 2004） 中。不可删除定理见于 （Pati and Braunstein, 2000）。Horodecki 家族的综述文章是研究量子纠缠的有用参考文献（Horodecki et al., 2009）。我们对 CHSH 博弈及其分析的阐述遵循 （Scarani, 2013） 中的详细方法。CHSH 博弈最大量子获胜概率的界由 （Tsirelson, 1980） 建立。
