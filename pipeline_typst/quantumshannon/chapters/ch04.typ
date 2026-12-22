#import "../template.typ": *
== 第 4 章　有噪量子理论

一般而言，我们可能无法确定自己是否拥有某个特定的量子态。相反，我们可能只拥有关于某个量子态系综的概率性描述。本章将重新建立量子理论的基础，使其能够纳入对量子系统缺乏完整信息的情形。密度算子形式体系是描述这一场景的强大数学工具。本章还将阐明如何对量子系统的有噪演化进行建模，并探讨有噪量子信道的模型，这些模型是第 2 章第 2.2.3 节中所讨论的有噪经典信道的推广。

你可能已经注意到，前一章的论述依赖这样一个前提：量子系统的持有者对给定系统的态具有完全的知识。例如，我们假设 Alice 知道她拥有一个处于态 $\| psi chevron.r$ 的量子比特，其中
#eqn("4.1",[$ \| psi chevron.r = alpha \| 0 chevron.r + beta \| 1 chevron.r \, $])
对某些满足 $\| alpha \|^2 + \| beta \|^2 = 1$ 的 $alpha \, beta ∈ bb(C)$ 成立。此外，在一些例子中，我们假设 Alice 和 Bob 知道他们共享一个 ebit（纠缠比特）$\|Phi^(+)⟩_(A B)$。我们甚至假设，量子态的持有者对其可能施加的酉演化或特定测量也具有完全的知识。

这种关于拥有量子态完全、确定知识的假设在实践中很难成立。在现实中，想要完全按照我们的意愿制备、演化或测量一个量子态是极具挑战性的。由于器件不精确，或者与我们所控制之系统外部的其他自由度发生耦合，制备、演化或测量过程中可能会出现轻微的误差。这种不精确性的一个例子可能发生在两个光子在分束器处的耦合过程中：我们可能无法精确调节分束器的反射率，也可能无法精确设定光子的到达时间。我们在前一节中所介绍的无噪量子理论无法处理此类不精确性。

在本章中，我们放宽对量子态制备、演化或测量具有完全知识的假设，发展一种能够纳入对这些态之不精确知识的有噪量子理论。有噪量子理论将概率论与量子理论融合成一个统一的形式体系。

我们按以下顺序展开对有噪量子理论的构建：


#listblock((
li([1.], [我们首先介绍密度算子#idxterm("密度算符")形式体系，它为有噪的、不精确的量子态提供了一种表示。]),
li([2.], [然后，我们讨论测量的一般形式，以及它们对我们描述有噪量子态所产生的影响。]),
li([3.], [接着，我们研究具有特定形式的复合有噪系统，并讨论复合有噪系统的几种可能状态，包括乘积态、#idxterm("可分态")可分态、经典–量子态、纠缠态以及任意态。]),
li([4.], [接下来，我们考察量子信道的克劳斯表示#idxterm("克劳斯表示")，它提供了一种描述有噪演化的方法，并讨论有噪量子信道的重要例子。我们还将强调，迄今为止讨论过的每一种操作（包括制备和测量）都可以被视为量子信道。]),
))




=== 4.1　有噪量子态



一般而言，我们可能并不完全了解所制备的量子态。假设第三方 Bob 为我们制备了一个态，但只向我们提供关于它的概率性描述。也就是说，我们可能只知道 Bob 以某个概率 $p_X \( x \)$ 选择态 $\| psi_x chevron.r$。此时，我们对这个态的描述是量子态的一个系综 $cal(E)$，其中
#eqn("4.2",[$ cal(E) ≡ {p_X \( x \) \, \| psi_x chevron.r}_(x ∈ cal(X)) . $])
 在上式中，$X$ 是一个分布为 $p_X \( x \)$ 的随机变量。随机变量$med X$的每个实现$med x$都属于一个字母表 $cal(X)$。因此，实现 $x$ 仅起到指标的作用，表示量子态以概率 $p_X \( x \)$ 处于 $\| psi_x chevron.r$。我们还假设每个态 $\| psi_x chevron.r$ 都是一个 $d$ 维的量子dit态。

一个简单的例子是如下系综：${{1 \/ 3 \, \| 1 chevron.r} \, {2 \/ 3 \, \| 3 chevron.r}}$。态 $\| 1 chevron.r$ 和 $\| 3 chevron.r$ 位于以 ${\| 0 chevron.r \, \| 1 chevron.r \, \| 2 chevron.r \, \| 3 chevron.r}$ 为基态的四维希尔伯特空间中。该系综的含义是：量子态以概率$med 1 \/ 3$处于$med \| 1 chevron.r$，并以概率$med 2 \/ 3$处于$med \| 3 chevron.r$。



==== 4.1.1　密度算子



现在假设我们有能力对一个具有（4.2）中系综描述 $cal(E)$ 的系统执行完美的投影测量。设 $Pi_j$ 为该投影测量的元素，使得 $∑_j Pi_j = I$，并设 $J$ 为对应于测量结果 $j$ 的随机变量。首先不失一般性地假设，系综中的状态为某个 $x ∈ cal(X)$ 对应的 $\| psi_x chevron.r$。那么无噪量子理论的玻恩规则#idxterm("出生规则")指出，在给定状态为 $\| psi_x chevron.r$ 的条件下，获得测量结果 $j$ 的条件概率 $p_(J \| X) \( j \| x \)$ 等于 
#eqn("4.3",[$ p_(J \| X) \( j \| x \) = chevron.l psi_x \| Pi_j \| psi_x chevron.r \, $])
 且测量后的状态为 $Pi_j \| psi_x chevron.r \/ sqrt(p_(J \| X) \( j \| x \)) .$ 然而，我们也希望知道对于系综描述 $cal(E)$，获得测量结果 $j$ 的无条件概率 $p_J \( j \)$。由_全概率公式_，无条件概率 $p_J \( j \)$ 为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_J \( j \)$], [$= ∑_(x ∈ cal(X)) p_(J \| X) \( j \| x \) p_X \( x \)$], text(size: 9.2pt)[(4.4)],
  [$$], [$= ∑_(x ∈ cal(X)) chevron.l psi_x \| Pi_j \| psi_x chevron.r p_X \( x \) .$], text(size: 9.2pt)[(4.5)]
)
]


在此，引入方算子的_迹_对我们很有帮助，它将在本书中得到广泛使用。


#thmbox("定义", "4.1.1", [迹])[作用在希尔伯特空间 $cal(H)$ 上的方算子 $A$ 的_迹_#idxterm("追踪")$"Tr"{A}$ 定义如下： 
#eqn("4.6",[$ "Tr"{A} ≡ ∑_i chevron.l i \| A \| i chevron.r \, $])
 其中 ${ \| i chevron.r }$ 是 $cal(H)$ 的某组完备正交归一基。 ]


请注意，迹运算是_线性_的。它也与我们选择哪一组正交归一基无关，因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{A}$], [$= ∑_i chevron.l i \| A \| i chevron.r$], text(size: 9.2pt)[(4.7)],
  [$$], [$= ∑_i chevron.l i \| A (∑_j \| phi.alt_j chevron.r chevron.l phi.alt_j \|) \| i chevron.r$], text(size: 9.2pt)[(4.8)],
  [$$], [$= ∑_(i \, j) chevron.l i \| A \| phi.alt_j chevron.r chevron.l phi.alt_j \| i chevron.r$], text(size: 9.2pt)[(4.9)],
  [$$], [$= ∑_(i \, j) chevron.l phi.alt_j \| i chevron.r chevron.l i \| A \| phi.alt_j chevron.r$], text(size: 9.2pt)[(4.10)],
  [$$], [$= ∑_j chevron.l phi.alt_j \| (∑_i \| i chevron.r chevron.l i \|) A \| phi.alt_j chevron.r$], text(size: 9.2pt)[(4.11)],
  [$$], [$= ∑_j chevron.l phi.alt_j \| A \| phi.alt_j chevron.r .$], text(size: 9.2pt)[(4.12)]
)
]
 在上式中，${ \| phi.alt_j chevron.r }$ 是 $cal(H)$ 的另一组正交归一基，并且我们利用了完备性关系：$I = ∑_j \| phi.alt_j chevron.r chevron.l phi.alt_j \| = ∑_i \| i chevron.r chevron.l i \|$。


#exer("4.1.1")[ 证明迹#idxterm("追踪！循环性")具有循环性。也就是说，对于三个算子 $A$、$B$ 和 $C$，如下关系成立：$"Tr"{ A B C } = "Tr"{ C A B } = "Tr"{ B C A } .$ ]


回到（4.5），我们可以证明如下有用的性质：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l psi_x \| Pi_j \| psi_x chevron.r$], [$= chevron.l psi_x \| (∑_i \| i chevron.r chevron.l i \|) Pi_j \| psi_x chevron.r$], text(size: 9.2pt)[(4.13)],
  [$$], [$= ∑_i ⟨psi_x \| i⟩ chevron.l i \| Pi_j \| psi_x chevron.r$], text(size: 9.2pt)[(4.14)],
  [$$], [$= ∑_i chevron.l i \| Pi_j \| psi_x chevron.r ⟨psi_x \| i⟩$], text(size: 9.2pt)[(4.15)],
  [$$], [$= "Tr"{Pi_j \| psi_x chevron.r chevron.l psi_x \|} .$], text(size: 9.2pt)[(4.16)]
)
]
 第一个等式使用了完备性关系 $∑_i \| i chevron.r chevron.l i \| = I$。因此，我们继续（4.5）中的推导并证明
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_J \( j \)$], [$= ∑_(x ∈ cal(X)) "Tr"{Pi_j \| psi_x chevron.r chevron.l psi_x \|} p_X \( x \)$], text(size: 9.2pt)[(4.17)],
  [$$], [$= "Tr"{Pi_j ∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|} .$], text(size: 9.2pt)[(4.18)]
)
]
 我们可以将最后一个等式重写如下：
#eqn("4.19",[$ p_J \( j \) = "Tr"{Pi_j rho} \, $])
 其中引入 $rho$ 作为对应于系综 $cal(E)$ 的_密度算子_：


#thmbox("定义", "4.1.2", [密度算子])[对应于系综 $cal(E) ≡ {p_X \( x \) \, \| psi_x chevron.r}_(x ∈ cal(X))$ 的#idxterm("密度算符")_密度算子_ $rho$ 定义为 
#eqn("4.20",[$ rho ≡ ∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| . $])


]


上述定义的算子 $rho$ 被称为_密度_算子，因为它是概率密度函数的量子推广。在本书中，我们经常使用符号 $rho$、$sigma$、$tau$、$pi$ 和 $omega$ 来表示密度算子。

我们有时将密度算子称为_期望密度算子_，因为在某种意义上，我们是对系综中的所有态取期望以得到密度算子。我们也可以等价地将密度算子写作：
#eqn("4.21",[$ rho = bb(E)_X {\| psi_X chevron.r chevron.l psi_X \|} \, $])
 其中期望是关于随机变量 $X$ 取的。请注意，我们在期望内部小心地使用了记号 $\| psi_X chevron.r$ 而非记号 $\| psi_x chevron.r$ 来表示该态，因为态 $\| psi_X chevron.r$ 是一个随机量子态，它相对于经典随机变量 $X$ 是随机的。


#exer("4.1.2")[ 假设系综具有退化概率分布，比如说 $p_X \( 0 \) = 1$，且对所有 $x eq.not 0$ 有 $p_X \( x \) = 0$。这个退化系综的密度算子是什么？ ]



#exer("4.1.3")[ 证明如下等式：
#eqn("4.22",[$ "Tr"{A} = chevron.l Gamma \|_(R S) I_R ⊗ A_S \| Gamma chevron.r_(R S) \, $])
 其中 $A$ 是作用在希尔伯特空间 $cal(H)_S$ 上的方算子，$I_R$ 是作用在与 $cal(H)_S$ 同构的希尔伯特空间 $cal(H)_R$ 上的恒等算子，且 $\| Gamma chevron.r_(R S)$ 是（3.233）中的未归一化最大纠缠矢量。这给出了方算子 $A$ 的迹的另一种公式。 ]



#exer("4.1.4")[ 证明 $"Tr"{ f \( G^dagger G \) } = "Tr"{ f \( G G^dagger \) } \,$，其中 $G$ 是#strong[任意]算子（不一定是厄米算子），$f$ 是任意函数。（回顾定义 3.3.1 中给出的算子函数约定。） ]




===== 4.1.1.1　密度算子的性质



给定一个对应于系综的密度算子，它满足哪些性质？让我们考虑对 $rho$ 取迹：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{rho}$], [$= "Tr"{∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|}$], text(size: 9.2pt)[(4.23)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) "Tr"{\| psi_x chevron.r chevron.l psi_x \|}$], text(size: 9.2pt)[(4.24)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) ⟨psi_x \| psi_x⟩$], text(size: 9.2pt)[(4.25)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \)$], text(size: 9.2pt)[(4.26)],
  [$$], [$= 1 .$], text(size: 9.2pt)[(4.27)]
)
]
 上述推导表明，对应于系综的每个密度算子都具有_单位迹_。

让我们考虑对密度算子 $rho$ 取共轭转置：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho^dagger$], [$= (∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|)^dagger$], text(size: 9.2pt)[(4.28)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) (\| psi_x chevron.r chevron.l psi_x \|)^dagger$], text(size: 9.2pt)[(4.29)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|$], text(size: 9.2pt)[(4.30)],
  [$$], [$= rho .$], text(size: 9.2pt)[(4.31)]
)
]
 因此，每个密度算子也是_厄米_算子，因为 $rho$ 的共轭转置是 $rho$。

此外，每个密度算子都是_半正定_#idxterm("正半定")的，这意味着 
#eqn("4.32",[$ chevron.l phi \| rho \| phi chevron.r gt.eq 0 ∀ \| phi chevron.r . $])
 我们用 $rho gt.eq 0$ 来表示一个算子是半正定的。任意密度算子 $rho$ 非负性的证明如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l phi \| rho \| phi chevron.r$], [$= chevron.l phi \| (∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|) \| phi chevron.r$], text(size: 9.2pt)[(4.33)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) ⟨phi \| psi_x⟩ ⟨psi_x \| phi⟩$], text(size: 9.2pt)[(4.34)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) lr(|⟨phi \| psi_x⟩|)^2 gt.eq 0 .$], text(size: 9.2pt)[(4.35)]
)
]
 该不等式成立是因为每个 $p_X \( x \)$ 都是概率，因而是非负的。



===== 4.1.1.2　系综与密度算子



每个系综都有唯一的密度算子，但反之不一定成立：并非每个密度算子都对应唯一的系综，它可能对应许多系综。然而，哪些系综能够实现给定的密度算子是存在限制的，而且它们之间存在着某种关系。在发展出更多工具之后，我们将在第 5.1.2 节回到这个问题。


#exer("4.1.5")[ 证明系综 ${{1 \/ 2 \, \| 0 chevron.r} \, {1 \/ 2 \, \| 1 chevron.r}}$ 和 ${{1 \/ 2 \, \|+⟩} \, {1 \/ 2 \, \| - chevron.r}}$ 具有相同的密度算子。 ]


上述结果对量子理论的预言具有深远意义，因为两个或更多完全不同的系综可能对测量结果给出相同的概率。它对量子香农理论同样具有重要意义。

由谱定理可知，每个密度算子 $rho$ 都具有以本征态 ${\| phi.alt_x chevron.r}_(x ∈ {0 \, dots.h \, d - 1})$ 表示的谱分解，因为每个 $rho$ 都是厄米的：
#eqn("4.36",[$ rho = ∑_(x = 0)^(d - 1) lambda_x \| phi.alt_x chevron.r chevron.l phi.alt_x \| \, $])
 其中系数 $lambda_x$ 是本征值。


#exer("4.1.6")[ 利用 $"Tr"{rho} = 1$ 和 $rho gt.eq 0$ 的事实，证明系数 $lambda_x$ 是概率。 ]


因此，给定任意密度算子 $rho$，我们可以定义一个与之对应的“正则”系综 ${lambda_x \, \| phi.alt_x chevron.r}$。注意，该系综并不是唯一的：如果 $lambda_x = lambda_(x')$ 对 $x eq.not x'$ 成立，那么对应于这些本征值的本征向量的选取就不是唯一的。一个系综可以对应一个密度算子这一事实对量子香农理论至关重要，以至于我们在全书中会反复看到这一思想。在某种意义上，由谱定理得到的任何系综都是最“高效”的系综，我们将在关于量子数据压缩的第 18 章中更深入地探讨这一思想。



===== 4.1.1.3　作为态的密度算子



我们也可以将密度算子称为给定量子系统的_态_，因为可以用它来计算对该系统执行的任何测量的概率。我们无需系综描述就能进行这些计算——我们所需要的只是密度算子。有噪量子理论也涵盖了无噪量子理论，因为任意态 $\| psi chevron.r$ 在有噪量子理论中都有一个对应的密度算子 $\| psi chevron.r chevron.l psi \|$，并且在有噪量子理论中使用该密度算子进行的所有计算，都与在无噪量子理论中使用态 $\| psi chevron.r$ 得到的结果相同。由于这些原因，我们将称给定量子系统的_态_是一个密度算子。


#thmbox("定义", "4.1.3", [作为态的密度算子])[量子系统的态由密度算子 $rho$ 给出，它是一个迹等于一的半正定算子。设 $cal(D) \( cal(H) \)$ 表示作用在希尔伯特空间 $cal(H)$ 上的所有密度算子构成的集合。 ]


最重要的态之一是最大混合态 $pi$：


#thmbox("定义", "4.1.4", [最大混合态])[#idxterm("最大混合态") 最大混合态 $pi$ 是对应于正交态 ${1 / d \, \| x chevron.r}$ 的均匀系综的密度算子，其中 $d$ 是希尔伯特空间的维数。于是最大混合态 $pi$ 等于 
#eqn("4.37",[$ pi ≡ 1 / d ∑_(x ∈ cal(X)) \| x chevron.r chevron.l x \| = I / d . $])


]



#exer("4.1.7")[ 证明 $pi$ 是以等概率选取 $\| 0 chevron.r$、$\| 1 chevron.r$、$\| + chevron.r$、$\| - chevron.r$ 的系综的密度算子。 ]



#exer("4.1.8")[证明作用在给定希尔伯特空间上的密度算子集合是一个凸集。也就是说，如果 $lambda ∈ [0 \, 1]$，且 $rho$ 和 $sigma$ 都是密度算子，那么 $lambda rho + \( 1 - lambda \) sigma$ 也是一个密度算子。 ]



#thmbox("定义", "4.1.5", [纯度])[#idxterm("纯净") 密度算子 $rho$ 的纯度 $P \( rho \)$ 等于
#eqn("4.38",[$ P \( rho \) ≡ "Tr"{rho^dagger rho} = "Tr"{rho^2} . $])


]


纯度是衡量量子态噪声程度的一种特定度量。纯态的纯度等于一，而混合态的纯度严格小于一，正如下面的习题所要求验证的那样。


#exer("4.1.9")[ 证明密度算子 $rho$ 的纯度等于一，当且仅当 $rho$ 是纯态，即它可以写成 $rho = \| psi chevron.r chevron.l psi \|$ 的形式，其中 $psi$ 为某个单位向量。 ]




===== 4.1.1.4　布洛赫球面上的密度算子



考虑如下纯#idxterm("布洛赫球") 量子比特态
#eqn("4.39",[$ \| psi chevron.r ≡ cos \( theta \/ 2 \) \| 0 chevron.r + e^(i phi) sin \( theta \/ 2 \) \| 1 chevron.r $])
 其密度算子表示如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| psi chevron.r chevron.l psi \|$], [$= (cos \( theta \/ 2 \) \| 0 chevron.r + e^(i phi) sin \( theta \/ 2 \) \| 1 chevron.r) (cos \( theta \/ 2 \) chevron.l 0 \| + e^(- i phi) sin \( theta \/ 2 \) chevron.l 1 \|)$], text(size: 9.2pt)[(4.40)],
  [$$], [$= cos^2 \( theta \/ 2 \) \| 0 chevron.r chevron.l 0 \| + e^(- i phi) sin \( theta \/ 2 \) cos \( theta \/ 2 \) \| 0 chevron.r chevron.l 1 \|$], text(size: 9.2pt)[],
  [$$], [$+ e^(i phi) sin \( theta \/ 2 \) cos \( theta \/ 2 \) \| 1 chevron.r chevron.l 0 \| + sin^2 \( theta \/ 2 \) \| 1 chevron.r chevron.l 1 \| .$], text(size: 9.2pt)[(4.41)]
)
]
 该密度算子关于计算基的矩阵表示，即_密度矩阵_，如下：
#eqn("4.42",[$ mat(delim: "[", cos^2 \( theta \/ 2 \), e^(- i phi) sin \( theta \/ 2 \) cos \( theta \/ 2 \); e^(i phi) sin \( theta \/ 2 \) cos \( theta \/ 2 \), sin^2 \( theta \/ 2 \)) . $])
 利用三角恒等式，可知该密度矩阵等于如下矩阵：
#eqn("4.43",[$ 1 / 2 mat(delim: "[", 1 + cos \( theta \), sin \( theta \) (cos (phi) - i sin \( phi \)); sin \( theta \) (cos \( phi \) + i sin (phi)), 1 - cos \( theta \)) . $])
 我们可以进一步利用第 3.3.3 节中定义的泡利矩阵，将该密度矩阵表示如下：
#eqn("4.44",[$ 1 / 2 (I + r_x X + r_y Y + r_z Z) \, $])
 其中 $r_x = sin \( theta \) cos \( phi \)$、$r_y = sin \( theta \) sin \( phi \)$ 和 $r_z = cos \( theta \)$。系数 $r_x$、$r_y$ 和 $r_z$ 正是角度 $theta$ 和 $phi$ 的笛卡尔坐标表示，因此它们对应一个单位向量。

更一般地，（4.44）中的公式可以表示任意量子比特密度算子，其中系数 $r_x$、$r_y$ 和 $r_z$ 不一定对应于单位矢量，而是对应于满足 $lr(bar.v.double bold(r)) bar.v.double)_2 lt.eq 1$ 的矢量 $bold(r))$。考虑（4.44）中的密度矩阵如下所示：
#eqn("4.45",[$ 1 / 2 mat(delim: "[", 1 + r_z, r_x - i r_y; r_x + i r_y, 1 - r_z) . $])
 上述矩阵对应于一个有效的密度矩阵，因为它具有单位迹、是厄米的且是非负的（下一道习题要求你验证这些事实）。这种将密度矩阵表示为布洛赫球中矢量的替代表示法，对于在有噪量子理论中可视化有噪量子比特过程非常有用。


#exer("4.1.10")[ 证明对于所有满足 $lr(bar.v.double bold(r)) bar.v.double)_2 lt.eq 1$ 的 $bold(r))$，（4.45）中的矩阵具有单位迹、是厄米的且是非负的。因此它对应于任意有效的密度矩阵。 ]



#exer("4.1.11")[ 证明利用（4.45）中的表示和习题 3.3.6 的结果，我们可以分别通过公式 $"Tr"{X rho}$、$"Tr"{Y rho}$ 和 $"Tr"{Z rho}$ 计算布洛赫球坐标 $r_x$、$r_y$ 和 $r_z$。 ]



#exer("4.1.12")[ 证明密度矩阵表示如（4.45）所示的一般量子比特密度算子的特征值如下：$1 / 2 (1 plus.minus lr(bar.v.double bold(r)) bar.v.double)_2) .$ ]



#exer("4.1.13")[ 证明各自具有布洛赫矢量 $bold(r))_j$ 和概率 $p \( j \)$ 的纯态 $\| psi_j chevron.r$ 的混合，会给出具有布洛赫矢量 $bold(r))$ 的密度矩阵，其中 $bold(r =)) ∑_j p \( j \) bold(r))_j .$ ]




==== 4.1.2　系综的系综



我们能构造的最一般的系综是_系综的系综_，即由密度算子构成的系综 $cal(F)$，其中
#eqn("4.46",[$ cal(F) ≡ {p_X \( x \) \, rho_x} . $])
 系综 $cal(F)$ 本质上具有两层随机化。第一层来自概率分布 $p_X \( x \)$。$cal(F)$ 中的每个密度算子 $rho_x$ 都来自一个系综 ${p_(Y \| X) \( y \| x \) \, \| psi_(x \, y) chevron.r}$。条件分布 $p_(Y \| X) \( y \| x \)$ 代表第二层随机化。关于上述系综，每个 $med rho_x$ 都是一个密度算子：
#eqn("4.47",[$ rho_x ≡ ∑_y p_(Y \| X) \( y \| x \) \| psi_(x \, y) chevron.r chevron.l psi_(x \, y) \| . $])
 系综 $cal(F)$ 有其自身的密度算子 $rho$，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho$], [$≡ ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| psi_(x \, y) chevron.r chevron.l psi_(x \, y) \| = ∑_x p_X \( x \) rho_x .$], text(size: 9.2pt)[(4.48)]
)
]
 密度算子 $rho thin$ 是从不掌握 $x$ 的人的角度来看的密度算子。图 4.1 展示了我们可以选择系综 $cal(F)$ 的过程。
#fig("4.1", [混合过程通过它我们可以生成一个“集合的集合”。首先根据分布$p_X \( x \)$选择一个实现$x$。然后根据条件分布$p_(Y \| X) \( y \| x \)$选择一个实现$y$。最后根据实现$x$和$y$选择一个状态$\| psi_(x \, y) chevron.r$。这将得到一个集合${p_X \( x \) \, rho_x}$，其$rho_x ≡ ∑_y p_(Y \| X) \( y \| x \) \| psi_(x \, y) chevron.r chevron.l psi_(x \, y) \|$。])[#image("/figures/F01605.png", width: 100%)]




==== 4.1.3　系综的无噪演化



量子态可以通过酉算子或测量以无噪的方式演化。在本节中，我们将确定系综及其对应密度算子的无噪演化。我们还将展示密度算子在量子测量下如何演化。



===== 4.1.3.1　有噪态的无噪酉演化



我们首先考虑按照某个酉算子 $U$ 进行的无噪演化。假设我们有（4.2）中的系综 $cal(E)$，其密度算子为 $rho$。不失一般性，假设该态为 $\| psi_x chevron.r$。那么无噪量子理论的演化公设给出，经过酉演化后的态如下：$U \| psi_x chevron.r$。这一结果意味着演化导致了一个新的系综
#eqn("4.49",[$ cal(E)_U ≡ {p_X \( x \) \, U \| psi_x chevron.r}_(x ∈ cal(X)) . $])
 演化后系综的密度算子为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_(x ∈ cal(X)) p_X \( x \) U \| psi_x chevron.r chevron.l psi_x \| U^dagger$], [$= U (∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|) U^dagger$], text(size: 9.2pt)[(4.50)],
  [$$], [$= U rho U^dagger .$], text(size: 9.2pt)[(4.51)]
)
]
 因此，上述关系表明我们可以只追踪密度算子 $med rho$ 的演化，而不必担心去追踪系综中每一个态 $med cal(E)$ 的演化。只需追踪密度算子的演化就足够了，因为这个算子足以确定对系统进行任何测量时的概率。



===== 4.1.3.2　有噪态的无噪测量



以类似的方式，我们可以分析对具有（4.2）中系综描述 $cal(E)$ 的系统进行测量的结果。假设我们执行一个投影算子为 ${Pi_j}_j$ 的投影测量，其中 $∑_j Pi_j = I$。本节的主要结果是，测量发生后会有两件事发生。首先，如（4.19）之前的推导所示，我们以概率 $p_J \( j \) = "Tr"{ Pi_j rho }$ 得到结果 $j$。其次，如果测量结果是 $j$，那么该态演化如下： 
#eqn("4.52",[$ rho arrow.r frac(Pi_j rho Pi_j, p_J \( j \)) . $])


为了理解上述结论，让我们假设系综 $cal(E)$ 中的态是 $\| psi_x chevron.r$。那么无噪量子理论预测，在给定指标 $x$ 的条件下获得结果 $j$ 的概率为
#eqn("4.53",[$ p_(J \| X) \( j \| x \) = chevron.l psi_x \| Pi_j \| psi_x chevron.r \, $])
 且由此得到的态为
#eqn("4.54",[$ frac(Pi_j \| psi_x chevron.r, sqrt(p_(J \| X) \( j \| x \))) . $])
 假设我们得到了结果 $j$，那么我们有了一个新的系综：
#eqn("4.55",[$ cal(E)_j ≡ {p_(X \| J) \( x \| j \) \, frac(Pi_j \| psi_x chevron.r, sqrt(p_(J \| X) \( j \| x \)))}_(x ∈ cal(X)) . $])
 这个系综的密度算子为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$∑_(x ∈ cal(X)) p_(X \| J) \( x \| j \) frac(Pi_j \| psi_x chevron.r chevron.l psi_x \| Pi_j, p_(J \| X) \( j \| x \))$], text(size: 9.2pt)[],
  [$$], [$= Pi_j (∑_(x ∈ cal(X)) frac(p_(X \| J) \( x \| j \), p_(J \| X) \( j \| x \)) \| psi_x chevron.r chevron.l psi_x \|) Pi_j$], text(size: 9.2pt)[(4.56)],
  [$$], [$= Pi_j (∑_(x ∈ cal(X)) frac(p_(J \| X) \( j \| x \) p_X \( x \), p_(J \| X) \( j \| x \) p_J \( j \)) \| psi_x chevron.r chevron.l psi_x \|) Pi_j$], text(size: 9.2pt)[(4.57)],
  [$$], [$= frac(Pi_j (∑_(x ∈ cal(X)) p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|) Pi_j, p_J \( j \))$], text(size: 9.2pt)[(4.58)],
  [$$], [$= frac(Pi_j rho Pi_j, p_J \( j \)) .$], text(size: 9.2pt)[(4.59)]
)
]
 第二个等号是通过应用贝叶斯规则得到的：$p_(X \| J) \( x \| j \) = p_(J \| X) \( j \| x \) p_X \( x \) \/ p_J \( j \)$。



==== 4.1.4　作为特例的概率论



通过展示有噪量子理论如何将概率论包含为特例，可能有助于建立对有噪量子理论的一些直觉。事实上，如果有用噪量子理论对物理世界作出概率性预测，我们就应该期望概率论被包含在有噪量子理论之中。

让我们再次从一个量子态系综出发，但这一次，我们选取系综中的态为彼此正交的特殊态。如果系综中的态彼此两两正交，那么它们本质上就是经典态，因为存在一种测量能够将它们彼此区分开来。因此，让我们选取系综为 ${p_X \( x \) \, \| x chevron.r}_(x ∈ cal(X))$，其中态 ${\| x chevron.r}_(x ∈ cal(X))$ 构成维数为 $lr(|cal(X)|)$ 的希尔伯特空间的一组正交归一基。这些态是经典的，因为具有以下投影算子的测量能够区分它们：
#eqn("4.60",[$ {\| x chevron.r chevron.l x \|}_(x ∈ cal(X)) . $])


概率分布在量子世界中的推广是密度算子：
#eqn("4.61",[$ p_X \( x \) arrow.l.r rho . $])
 原因在于，我们可以利用密度算子来计算可观测量的期望与矩。此外，概率分布可以编码为关于某组已知正交归一基对角的密度算子，如下所示： 
#eqn("4.62",[$ ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \| . $])


随机变量的推广是可观测量。例如，我们考虑如下可观测量：
#eqn("4.63",[$ X ≡ ∑_(x ∈ cal(X)) x \| x chevron.r chevron.l x \| \, $])
 它类似于（3.220）中的可观测量。我们进行如下计算以确定可观测量 $X$ 的期望：
#eqn("4.64",[$ bb(E)_rho [X] = "Tr"{X rho} . $])
 显式计算该量后，我们发现它与服从概率分布 $p_X \( x \)$ 的随机变量 $X$ 的期望公式一致：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{X rho}$], [$= "Tr"{∑_(x ∈ cal(X)) x \| x chevron.r chevron.l x \| ∑_(x' ∈ cal(X)) p_X \( x' \) \| x' chevron.r chevron.l x' \|}$], text(size: 9.2pt)[(4.65)],
  [$$], [$= ∑_(x \, x' ∈ cal(X)) x p_X \( x' \) lr(|⟨x \| x'⟩|)^2$], text(size: 9.2pt)[(4.66)],
  [$$], [$= ∑_(x ∈ cal(X)) x p_X \( x \) .$], text(size: 9.2pt)[(4.67)]
)
]


概率论中的另一个有用概念是指示随机变量 $I_A \( X \)$。我们将集合 $A$ 的指示函数#idxterm("指示函数") $I_A \( x \)$ 定义如下：
#eqn("4.68",[$ I_A \( x \) ≡ {1 & : & x ∈ A\
0 & : & x ∈.not A . $])
 指示随机变量 $I_A \( X \)$ 的期望 $bb(E) [I_A \( X \)]$ 为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E) [I_A \( X \)]$], [$= ∑_(x ∈ A) p_X \( x \) ≡ p_X \( A \) \,$], text(size: 9.2pt)[(4.69)]
)
]
 其中 $p_X \( A \)$ 表示集合 $A$ 的概率。在量子理论中，我们可以定义指示可观测量 $I_A \( X \)$：
#eqn("4.70",[$ I_A \( X \) ≡ ∑_(x ∈ A) \| x chevron.r chevron.l x \| . $])
 对于所有指标 $x$ 属于集合 $A$ 的本征向量，其本征值等于 1；对于所有指标位于 $A$ 之外的本征向量，其本征值为 0。很容易证明，指示可观测量 $I_A \( X \)$ 的期望 $"Tr"{I_A \( X \) rho}$ 为 $p_X \( A \)$。

你可能已经注意到，指示可观测量同时也是一个投影算子。因此，根据量子理论的基本公设，我们可以执行具有如下元素的测量：
#eqn("4.71",[$ {I_A \( X \) \, I_(A^c) \( X \) ≡ I - I_A \( X \)} . $])
 这种投影测量的结果是以概率 $p_X \( A \)$ 投影到由 $I_A \( X \)$ 给出的子空间上，并以概率 $1 - p_X \( A \)$ 投影到由 $I_(A^c) \( X \)$ 给出的补子空间上。

我们再通过两个例子来强调有噪量子理论与概率论之间的联系。首先，假设我们有两个_不相交_的集合 $A$ 和 $B$。那么它们并集的概率等于各个集合概率之和：
#eqn("4.72",[$ Pr {A ∪ B} = Pr {A} + Pr {B} \, $])
 并且补集 $(A ∪ B)^c = A^c ∩ B^c$ 的概率等于 $1 - Pr {A} - Pr {B}$。我们可以在有噪量子理论中进行类似的计算。考虑两个投影算子
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi \( A \)$], [$≡ ∑_(x ∈ A) \| x chevron.r chevron.l x \| \, Pi \( B \) ≡ ∑_(x ∈ B) \| x chevron.r chevron.l x \| .$], text(size: 9.2pt)[(4.73)]
)
]
 这两个投影算子之和给出了到并集 $A ∪ B$ 上的投影：
#eqn("4.74",[$ Pi (A ∪ B) ≡ ∑_(x ∈ A ∪ B) \| x chevron.r chevron.l x \| = Pi \( A \) + Pi \( B \) . $])



#exer("4.1.14")[ 证明：只要投影算子 $Pi \( A \)$ 和 $Pi \( B \)$ 满足 $Pi \( A \) Pi \( B \) = 0$，且密度算子 $rho$ 与 $Pi \( A \)$ 和 $Pi \( B \)$ 在同一组基下对角，就有 $"Tr"{Pi \( A ∪ B \) rho} = Pr { A } + Pr { B }$。 ]


我们还可以考虑集合的交集。假设我们有两个集合 $A$ 和 $B$。这两个集合的交集由同时属于两个集合的所有元素组成。该交集对应一个概率 $Pr {A ∩ B}$。我们同样可以在有噪量子理论中表述这一思想。考虑（4.73）中的投影算子。这两个投影算子的乘积给出了到两个空间交集上的投影算子：
#eqn("4.75",[$ Pi (A ∩ B) = Pi \( A \) Pi \( B \) . $])



#exer("4.1.15")[ 证明：只要密度算子 $rho$ 与 $Pi \( A \)$ 和 $Pi \( B \)$ 在同一组基下对角，就有 $"Tr"{Pi \( A \) Pi \( B \) rho} = Pr {A ∩ B}$。 ]


这类思想以及与经典世界的联系对于理解量子香农理论至关重要。在许多时候，我们会考虑不相交子空间的并，而将其类比为不相交集合的并会很有帮助。此外，在关于覆盖引理的第 17 章中，我们将使用投影算子移除算子的部分支撑，这一操作类似于集合求交。

尽管对于经典态存在很强的联系，但考虑到量子态的非正交性，其中一部分直觉便不再成立。例如，考虑投影算子 $Pi_0 ≡ \| 0 chevron.r chevron.l 0 \|$ 和 $Pi_(+) ≡ \| + chevron.r chevron.l + \|$ 的情况。这两个算子所投影到的两个子空间并不相交，然而我们知道这两个投影算子存在某种重叠，因为它们对应的态是非正交的。交集运算的一种类比是用一个算子将另一个算子夹在中间。例如，我们可以构造算子
#eqn("4.76",[$ Pi_0 Pi_(+) Pi_0 \, Pi_(+) Pi_0 Pi_(+) . $])
 如果这两个投影算子对易，那么这一顺序就无关紧要，且所得算子将是到两个子空间交集上的投影算子。但对于这里的例子而言并非如此，所得到的算子截然不同。


#exer("4.1.16")[针对对易投影算子 $Pi_1$ 和 $Pi_2$（其中 $0 lt.eq Pi_1 \, Pi_2 lt.eq I$）以及_任意_密度算子 $rho$（不必在与 $Pi_1$ 和 $Pi_2$ 相同的基下对角），证明如下并集界：
#eqn("4.77",[$ "Tr"{(I - Pi_1 Pi_2) rho} lt.eq "Tr"{(I - Pi_1) rho} + "Tr"{(I - Pi_2) rho} . $])


]




=== 4.2　有噪量子理论中的测量



我们已经使用一组构成恒等分解的投影算子描述了量子理论中的测量。例如，投影算子集合 ${Pi_j}_j$ 若满足条件 $∑_j Pi_j = I$，则构成一个合法的投影量子测量。

量子测量还有另一种描述方式：让目标系统与一个探针系统进行酉相互作用，并在相互作用发生后测量该探针系统。因此，假设目标系统处于态 $\| psi chevron.r_S$，探针处于态 $\| 0 chevron.r_P$，则在一切发生之前的整体态如下：
#eqn("4.78",[$ \| psi chevron.r_S ⊗ \| 0 chevron.r_P . $])
 设 ${ \| 0 chevron.r_P \, \| 1 chevron.r_P \, dots.h \, \| d - 1 chevron.r_P }$ 是探针系统的一组正交归一基（假设其维数为 $d$）。现在假设系统与探针按照酉算子 $U_(S P)$ 进行相互作用，然后我们对探针系统执行一次由测量算子 ${ \| j chevron.r chevron.l j \|_P }$ 描述的测量。获得结果 $j$ 的概率为
#eqn("4.79",[$ p_J \( j \) = (chevron.l psi \|_S ⊗ chevron.l 0 \|_P U_(S P)^dagger) (I_S ⊗ \| j chevron.r chevron.l j \|_P) (U_(S P) \| psi chevron.r_S ⊗ \| 0 chevron.r_P) \, $])
 而获得结果 $j$ 后的测量后态为
#eqn("4.80",[$ 1 / sqrt(p_J \( j \)) (I_S ⊗ \| j chevron.r chevron.l j \|_P) (U_(S P) \| psi chevron.r_S ⊗ \| 0 chevron.r_P) . $])


我们可以用另一种方式重写上述表达式。让我们将酉算子 $U_(S P)$ 在探针系统的正交归一基 $P$ 中展开如下：
#eqn("4.81",[$ U_(S P) = ∑_(j \, k) M_S^(j \, k) ⊗ \| j chevron.r chevron.l k \|_P \, $])
 其中 ${ M_S^(j \, k) }$ 是一组算子。在不计 $S$ 和 $P$ 系统的置换并利用张量积的数学性质（见第 3.5.1 节）的情况下，这等价于将酉算子 $U_(S P)$ 写成如下形式：
#eqn("4.82",[$ mat(delim: "[", M_S^(0 \, 0), M_S^(0 \, 1), dots.h.c, M_S^(0 \, d - 1); M_S^(1 \, 0), M_S^(1 \, 1), dots.h.c, M_S^(1 \, d - 1); dots.v, dots.v, dots.down, dots.v; M_S^(d - 1 \, 0), M_S^(d - 1 \, 1), dots.h.c, M_S^(d - 1 \, d - 1)) . $])
 这一集合 ${ M_S^(j \, k) }$ 需要满足对应于 $U_(S P)$ 的酉性的一些约束。特别地，考虑如下算子：
#eqn("4.83",[$ ∑_j M_S^(j \, 0) ⊗ \| j chevron.r chevron.l 0 \|_P \, $])
 它对应于（4.82）所示 $U_(S P)$ 中的第一列算子值矩阵元。在下文中，我们采用简写 $M_S^j ≡ M_S^(j \, 0)$。由 $U_(S P)^dagger U_(S P) = I_(S P) = I_S ⊗ I_P$ 这一事实，我们推出如下等式必然成立
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I_S ⊗ \| 0 chevron.r chevron.l 0 \|_P$], [$= (∑_(j') M_S^(j' dagger) ⊗ \| 0 chevron.r chevron.l j' \|_P) (∑_j M_S^j ⊗ \| j chevron.r chevron.l 0 \|_P)$], text(size: 9.2pt)[(4.84)],
  [$$], [$= ∑_(j' \, j) M_S^(j' dagger) M_S^j ⊗ \| 0 chevron.r ⟨j' \| j⟩ chevron.l 0 \|_P$], text(size: 9.2pt)[(4.85)],
  [$$], [$= ∑_j M_S^(j dagger) M_S^j ⊗ \| 0 chevron.r chevron.l 0 \|_P \,$], text(size: 9.2pt)[(4.86)]
)
]
 其中最后一行利用了我们在（4.81）中表示 $U_(S P)$ 时所选取的是正交归一基这一事实。因此上述等式蕴含如下条件成立
#eqn("4.87",[$ ∑_j M_S^(j dagger) M_S^j = I_S . $])


将（4.81）代入（4.79）和（4.80），经过一段简短计算（与上面类似）可知它们化简为如下形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_J \( j \)$], [$= chevron.l psi \| M_j^dagger M_j \| psi chevron.r \,$], text(size: 9.2pt)[(4.88)],
  [$1 / sqrt(p_J \( j \)) (I_S ⊗ \| j chevron.r chevron.l j \|_P) (U_(S P) \| psi chevron.r_S ⊗ \| 0 chevron.r_P)$], [$= frac(M_j \| psi chevron.r_S ⊗ \| j chevron.r_P, sqrt(p_J \( j \))) .$], text(size: 9.2pt)[(4.89)]
)
]
 由于测量发生后系统与探针处于纯直积态（因而彼此独立），我们可以丢弃探针系统，并得出系统 $S$ 的测量后态就是 $M_j \| psi chevron.r_S \/ sqrt(p_J \( j \))$。

受上述推导的启发，我们引入量子测量的另一种概念：它由一组满足如下完备性条件的测量算子 ${M_j}_j$ 组成：
#eqn("4.90",[$ ∑_j M_j^dagger M_j = I . $])
 从上述推导可以看出，这是算子 ${ M_j }$ 唯一需要满足的约束。这一约束是酉性的结果，但也可以被视为构成投影量子测量的一组投影算子完备性关系的推广。给定一组上述形式的测量算子，获得结果 $j$（当测量态 $\| psi chevron.r$ 时）的概率为
#eqn("4.91",[$ p_J \( j \) ≡ chevron.l psi \| M_j^dagger M_j \| psi chevron.r \, $])
 而当我们获得结果 $j$ 时的测量后态为
#eqn("4.92",[$ frac(M_j \| psi chevron.r, sqrt(p_J \( j \))) . $])


假设我们转而有一个系综 ${p_X \( x \) \, \| psi_x chevron.r}$，其密度算子为 $rho$。我们可以进行与导出（4.59）类似的分析，从而得出概率 $p_J \( j \)$（即获得结果 $j$ 的概率）为
#eqn("4.93",[$ p_J \( j \) ≡ "Tr"{ M_j^dagger M_j rho } \, $])
 而当我们测得结果 $j$ 时的测量后态为
#eqn("4.94",[$ frac(M_j rho M_j^dagger, p_J \( j \)) . $])
 表达式 $p_J \( j \) = "Tr"{ M_j^dagger M_j rho }$ 是玻恩规则的一种重新表述。



==== 4.2.1　POVM 形式体系



有时，我们可能根本不关心量子测量的测量后态，而只关心获得某个特定结果的概率。例如，在量子信道上传输经典数据时就会出现这种情况。在这种情况下，我们只关心最小化经典传输的错误概率。接收者不关心测量后态，因为他在该量子信息处理协议中不再需要它。我们可以用 POVM 来刻画这类测量，其定义如下：


#thmbox("定义", "4.2.1", [POVM])[正算子值测度#idxterm("正算子值测度")（POVM）是一组满足非负性和完备性的算子 ${Lambda_j}_j$：
#eqn("4.95",[$ ∀ j : Lambda_j gt.eq 0 \, ∑_j Lambda_j = I . $])


]


获得结果 $j$ 的概率为
#eqn("4.96",[$ chevron.l psi \| Lambda_j \| psi chevron.r \, $])
如果该态是某个纯态 $\| psi chevron.r$。获得结果 $j$ 的概率为
#eqn("4.97",[$ "Tr"{Lambda_j rho} \, $])
如果该态是某个由密度算子 $rho$ 描述的混合态。这是玻恩规则的另一种重新表述。


#exer("4.2.1")[ 考虑如下五个“Chrysler”态：
#eqn("4.98",[$ \| e_k chevron.r ≡ cos \( 2 pi k \/ 5 \) \| 0 chevron.r + sin \( 2 pi k \/ 5 \) \| 1 chevron.r \, $])
 其中 $k ∈ {0 \, dots.h \, 4}$。这些态之所以被称为“Chrysler”态，是因为它们在布洛赫球的 $X Z$ 平面上构成一个五边形。证明如下算子集合构成一个有效的 POVM：${2 / 5 \| e_k chevron.r chevron.l e_k \|} .$ ]



#exer("4.2.2")[ 设我们有一个密度算子系综 ${p_X \( x \) \, rho_x}$ 和一个元素为 ${Lambda_x}$ 的 POVM，它应当以高概率识别态 $rho_x$，即我们希望 $"Tr"{Lambda_x rho_x}$ 尽可能大。于是该 POVM 的期望成功概率为
#eqn("4.99",[$ ∑_x p_X \( x \) "Tr"{Lambda_x rho_x} . $])
 假设存在某个算子 $tau$，使得
#eqn("4.100",[$ tau gt.eq p_X \( x \) rho_x "," $])
 其中条件 $tau gt.eq p_X \( x \) rho_x$ 等价于 $tau - p_X \( x \) rho_x gt.eq 0$（即算子 $tau - p_X \( x \) rho_x$ 是一个半正定算子）。证明 $"Tr"{tau}$ 是该 POVM 期望成功概率的一个上界。完成证明后，考虑将 $n$ 个比特编码到一个 $d$ 维子空间中的情形。通过均匀随机地选取态（即系综 ${2^(- n) \, rho_i}_(i ∈ {0 \, 1}^n)$ 的情形），证明期望成功概率以 $d 2^(- n)$ 为上界。因此，不可能将超过 $n$ 个经典比特存储在 $n$ 个量子比特中并实现完美的提取成功概率。 ]




=== 4.3　复合有噪量子系统



我们再次关注将两个或多个量子系统结合在一起时的行为。一些最为奇特、真正“量子”的行为正出现在联合量子系统中，而且我们观察到它与经典世界有着显著的偏离。



==== 4.3.1　独立系综



首先设我们有两个对应于量子系统 $A$ 和 $B$ 的独立系综。第一个量子系统属于 Alice，第二个量子系统属于 Bob，它们在空间上可能分离，也可能不分离。设 ${ p_X \( x \) \, \| psi_x chevron.r }$ 是系统 $A$ 的系综，设 ${ p_Y \( y \) \, \| phi.alt_y chevron.r }$ 是系统 $B$ 的系综。暂且假设系统 $A$ 上的态为 $\| psi_x chevron.r$（对某个 $x$），且系统 $B$ 上的态为 $\| phi.alt_y chevron.r$（对某个 $y$）。那么，根据无噪量子理论的复合系统公设，对于给定的 $x$ 和 $y$，联合态为 $\| psi_x chevron.r ⊗ \| phi.alt_y chevron.r$。联合量子系统的密度算子是态 $\| psi_x chevron.r ⊗ \| phi.alt_y chevron.r$ 关于描述各个独立系综的随机变量 $X$ 和 $Y$ 的期望：
#eqn("4.101",[$ bb(E)_(X \, Y) {(\| psi_X chevron.r ⊗ \| phi.alt_Y chevron.r) (chevron.l psi_X \| ⊗ chevron.l phi.alt_Y \|)} . $])
 上述表达式等于如下表达式：
#eqn("4.102",[$ bb(E)_(X \, Y) {\| psi_X chevron.r chevron.l psi_X \| ⊗ \| phi.alt_Y chevron.r chevron.l phi.alt_Y \|} \, $])
 因为 $(\| psi_x chevron.r ⊗ \| phi.alt_y chevron.r) (chevron.l psi_x \| ⊗ chevron.l phi.alt_y \|) = \| psi_x chevron.r chevron.l psi_x \| ⊗ \| phi.alt_y chevron.r chevron.l phi.alt_y \|$。然后我们将期望显式地写成对概率的求和：
#eqn("4.103",[$ ∑_(x \, y) p_X \( x \) p_Y \( y \) \| psi_x chevron.r chevron.l psi_x \| ⊗ \| phi.alt_y chevron.r chevron.l phi.alt_y \| . $])
 由于张量积满足分配律，我们可以对概率和求和号进行分配：
#eqn("4.104",[$ ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| ⊗ ∑_y p_Y \( y \) \| phi.alt_y chevron.r chevron.l phi.alt_y \| . $])
 该系综的密度算子可以写成如下简洁形式：
#eqn("4.105",[$ rho ⊗ sigma \, $])
 其中 $rho = ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|$ 是 $X$ 系综的密度算子，$sigma = ∑_y p_Y \( y \) \| phi.alt_y chevron.r chevron.l phi.alt_y \|$ 是 $Y$ 系综的密度算子。我们可以称 Alice 的局域密度算子为 $rho$，Bob 的局域密度算子为 $sigma$。整体态是这两个密度算子的张量积。


#thmbox("定义", "4.3.1", [乘积态])[#idxterm("产品状态") 如果一个密度算子等于两个或多个密度算子的张量积，则它是一个_乘积态_。 ]


我们本就预期密度算子会像上面那样因式分解，因为我们假设了这些系综是独立的。除了各个系综中的态可能与同一系综中的其他态非正交这一事实之外，这种情形与经典世界并没有太大的区别。但即使在这里，每个系综也都存在某种用正交归一基表示的等价描述，因此这种描述与分解为两个独立分布的联合概率分布之间实际上也没有太大差别。


#exer("4.3.1")[ 证明纯度 $P \( rho_A \)$ 等于如下表达式：
#eqn("4.106",[$ P \( rho_A \) = "Tr"{(rho_A ⊗ rho_(A')) F_(A A')} . $])
 其中系统 $A'$ 具有与系统 $A$ 同构的希尔伯特空间结构，且 $F_(A A')$ 是交换算子，它对 $A$ 和 $A'$ 中的右矢有如下作用：
#eqn("4.107",[$ ∀ x \, y F_(A A') \| x chevron.r_A \| y chevron.r_(A') = \| y chevron.r_A \| x chevron.r_(A') . $])
 （事实上可以更一般地证明，$"Tr"{f \( rho_A \)} = "Tr"{(f \( rho_A \) ⊗ I_(A')) F_(A A')}$，其中 $f$ 是系统 $A$ 中算子上的任意函数。） ]




==== 4.3.2　可分态



现在考虑两个系统 $A$ 和 $B$，它们对应的系综以经典方式相关联。我们将这个相关联的系综描述为联合系综
#eqn("4.108",[$ {p_X \( x \) \, \| psi_x chevron.r ⊗ \| phi.alt_x chevron.r} . $])
 很容易验证，这个相关联的系综的密度算子具有如下形式：
#eqn("4.109",[$ bb(E)_X {(\| psi_X chevron.r ⊗ \| phi.alt_X chevron.r) (chevron.l psi_X \| ⊗ ⟨phi.alt_X\|)} = ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \| . $])
 通过忽略 Bob 的系统，Alice 的局域密度算子具有如下形式
#eqn("4.110",[$ bb(E)_X {\| psi_X chevron.r chevron.l psi_X \|} = ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| \, $])
 类似地，Bob 的局域密度算子为
#eqn("4.111",[$ bb(E)_X {\| phi.alt_X chevron.r chevron.l phi.alt_X \|} = ∑_x p_X \( x \) \| phi.alt_x chevron.r chevron.l phi.alt_x \| . $])


具有（4.109）形式的态可以通过经典过程生成。第三方生成一个符号 $x$（服从概率分布 $p_X \( x \)$），并将符号 $x$ 同时发送给 Alice 和 Bob。然后 Alice 制备态 $\| psi_x chevron.r$，Bob 制备态 $\| phi.alt_x chevron.r$。如果他们随后丢弃符号 $x$，那么他们系统的态就由（4.109）给出。

我们可以将这一经典制备过程再推广一步，使用类似于第 4.1.2 节中“系综的系综”的思想。假设我们首先按照某个分布 $p_Z \( z \)$ 生成一个随机变量 $Z$。然后，以随机变量 $Z$ 的取值为条件，生成另外两个系综。设 ${ p_(X \| Z) \( x \| z \) \, \|psi_(x \, z)⟩ }$ 为第一个系综，设 ${ p_(Y \| Z) \( y \| z \) \, \| phi.alt_(y \, z) chevron.r }$ 为第二个系综，其中随机变量 $X$ 和 $Y$ 在给定 $Z$ 的条件下相互独立。我们将给定特定实现 $z$ 时第一个和第二个系综的密度算子分别记为 $rho_z$ 和 $med sigma_z$。那么不难验证，由这一经典制备过程所生成的系综的密度算子具有如下形式：
#eqn("4.112",[$ bb(E)_(X \, Y \, Z) {(\|psi_(X \, Z)⟩ ⊗ \| phi.alt_(Y \, Z) chevron.r) (⟨psi_(X \, Z)\| ⊗ chevron.l phi.alt_(Y \, Z) \|)} = ∑_z p_Z \( z \) rho_z ⊗ sigma_z . $])



#exer("4.3.2")[ 通过忽略 Bob 的系统，我们可以确定 Alice 的局域密度算子。证明
#eqn("4.113",[$ bb(E)_(X \, Y \, Z) {\| psi_(X \, Z) chevron.r chevron.l psi_(X \, Z) \|} = ∑_z p_Z \( z \) rho_z \, $])
 从而上述表达式即为 Alice 的密度算子。类似地，Bob 的局域密度算子为
#eqn("4.114",[$ bb(E)_(X \, Y \, Z) {\| phi.alt_(Y \, Z) chevron.r chevron.l phi.alt_(Y \, Z) \|} = ∑_z p_Z \( z \) sigma_z . $])


]



#exer("4.3.3")[ 通过对（4.112）中的一般形式进行变形，证明我们总可以将形如（4.112）的态写作纯乘积态的凸组合：
#eqn("4.115",[$ ∑_w p_W \( w \) \| phi.alt_w chevron.r chevron.l phi.alt_w \| ⊗ \| psi_w chevron.r chevron.l psi_w \| \, $])
 ]


由习题 4.3.3 可知，任何形如（4.112）的态都可以写作纯乘积态的凸组合。这样的态称为#idxterm("可分态")_可分_态，其正式定义如下：


#thmbox("定义", "4.3.2", [可分态])[ #idxterm("可分态") 一个二体密度算子 $sigma_(A B)$ 是可分态，如果它可以写成如下形式： 
#eqn("4.116",[$ sigma_(A B) = ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|_A ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \|_B $])
 其中 $p_X \( x \)$ 是某个概率分布，${ \| psi_x chevron.r_A }$ 和 ${ \| phi.alt_x chevron.r_B }$ 是纯态的集合。 ]


“可分”一词意味着上述态中不存在量子纠缠，也就是说，存在一个完全经典的程序来制备上述态。事实上，这引出了一般二体密度算子纠缠的定义：


#thmbox("定义", "4.3.3", [纠缠态])[ #idxterm("纠缠态") 一个二体密度算子 $rho_(A B)$ 是纠缠的，如果它不是可分的。 ]



#exer("4.3.4")[证明作用在给定张量积希尔伯特空间上的可分态集合是一个凸集。也就是说，如果 $lambda ∈ [0 \, 1]$ 和 $rho_(A B)$ 以及 $sigma_(A B)$ 是可分态，那么 $lambda rho_(A B) + \( 1 - lambda \) sigma_(A B)$ 是可分态。 ]




===== 4.3.2.1　可分态与 CHSH 博弈

 #idxterm("CHSH 游戏")

定义 4.3.2 和定义 4.3.3 的一个动机上文已经给出：对于可分态，存在一个经典过程可用于制备它。因此，对于纠缠态，不存在这样的过程。也就是说，要制备一个纠缠态，系统之间必须存在非经典的（量子）相互作用。

另一个相关的动机是，可分态可以用第 3.6.2 节中讨论的 CHSH 博弈的经典策略来解释。回忆（3.163），经典策略 $p_(A B \| X Y) \( a \, b \| x \, y \)$ 具有如下形式： 
#eqn("4.117",[$ p_(A B \| X Y) \( a \, b \| x \, y \) = integral d lambda p_Lambda \( lambda \) p_(A \| Lambda X) \( a \| lambda \, x \) p_(B \| Lambda Y) \( b \| lambda \, y \) . $])
 如果我们允许可分态使用连续指标 $lambda$，那么可以将这样的态写成如下形式： 
#eqn("4.118",[$ sigma_(A B) = integral d lambda p_Lambda \( lambda \) \| psi_lambda chevron.r chevron.l psi_lambda \|_A ⊗ \| phi.alt_lambda chevron.r chevron.l phi.alt_lambda \|_B . $])
 回忆在一般的量子策略中，存在测量 ${ Pi_a^(\( x \)) }$ 和 ${ Pi_b^(\( y \)) }$，它们根据输入比特 $x$ 和 $y$ 给出输出比特 $a$ 和 $b$，并导致如下策略： 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_(A B \| X Y) \( a \, b \| x \, y \)$], [$= "Tr"{ \( Pi_a^(\( x \)) ⊗ Pi_b^(\( y \)) \) sigma_(A B) }$], text(size: 9.2pt)[(4.119)],
  [$$], [$= "Tr"{\( Pi_a^(\( x \)) ⊗ Pi_b^(\( y \)) \) (integral d lambda p_Lambda \( lambda \) \| psi_lambda chevron.r chevron.l psi_lambda \|_A ⊗ \| phi.alt_lambda chevron.r chevron.l phi.alt_lambda \|_B)}$], text(size: 9.2pt)[(4.120)],
  [$$], [$= integral d lambda p_Lambda \( lambda \) "Tr"{Pi_a^(\( x \)) \| psi_lambda chevron.r chevron.l psi_lambda \|_A ⊗ Pi_b^(\( y \)) \| phi.alt_lambda chevron.r chevron.l phi.alt_lambda \|_B}$], text(size: 9.2pt)[(4.121)],
  [$$], [$= integral d lambda p_Lambda \( lambda \) chevron.l psi_lambda \|_A Pi_a^(\( x \)) \| psi_lambda chevron.r_A chevron.l phi.alt_lambda \|_B Pi_b^(\( y \)) \| phi.alt_lambda chevron.r_B .$], text(size: 9.2pt)[(4.122)]
)
]
 通过如下选取（4.117）中的概率分布 $p_(A \| Lambda X) \( a \| lambda \, x \)$ 和 $p_(B \| Lambda Y) \( b \| lambda \, y \)$： 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_(A \| Lambda X) \( a \| lambda \, x \)$], [$= chevron.l psi_lambda \|_A Pi_a^(\( x \)) \| psi_lambda chevron.r_A \,$], text(size: 9.2pt)[(4.123)],
  [$p_(B \| Lambda Y) \( b \| lambda \, y \)$], [$= chevron.l phi.alt_lambda \|_B Pi_b^(\( y \)) \| phi.alt_lambda chevron.r_B \,$], text(size: 9.2pt)[(4.124)]
)
]
 我们看到存在一个经典策略，可以模拟在 CHSH 博弈中使用可分态的任何量子策略。因此，涉及可分态的量子策略的获胜概率受限于第 3.6.2 节推导出的经典界 $3 \/ 4$。在这个意义上，这类策略实质上是经典的。



==== 4.3.3　局域密度算子与偏迹





===== 4.3.3.1　第一个例子



考虑共享在系统 $A$ 和 $B$ 上的纠缠贝尔态 $\|Phi^(+)⟩_(A B)$。在上述分析中，我们为 Alice 和 Bob 都确定了局域密度算子描述。现在，我们好奇是否能够针对态 $\|Phi^(+)⟩_(A B)$ 或更一般的态，为 Alice 和 Bob 确定这样的局域密度算子描述。

作为探讨该问题的第一步，回忆密度算子描述之所以有用，是因为它能够用来确定特定测量结果的概率。我们说密度算子是系统的“态”，是因为它是一种数学表示，使我们能够计算物理测量所产生的概率。因此，如果我们想要确定一个“局域密度算子”，那么这样一个局域密度算子应当能够预测局域测量的结果。

让我们考虑 Alice 可以在她的系统上执行的一个局域 POVM ${Lambda^j}_j$。该局域测量对应的全局测量算子为 ${ Lambda_A^j ⊗ I_B }_j$，因为 Bob 的系统上什么也没有发生（即作用了恒等算子）。在态 $\|Phi^(+)⟩_(A B)$ 上执行此测量时获得结果 $j$ 的概率为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨Phi^(+)\|_(A B) Lambda_A^j ⊗ I_B \|Phi^(+)⟩_(A B)$], [$= 1 / 2 ∑_(k \, l = 0)^1 chevron.l k k \|_(A B) Lambda_A^j ⊗ I_B \|l l⟩_(A B)$], text(size: 9.2pt)[(4.125)],
  [$$], [$= 1 / 2 ∑_(k \, l = 0)^1 chevron.l k \|_A Lambda_A^j \| l chevron.r_A ⟨k \| l⟩_B$], text(size: 9.2pt)[(4.126)],
  [$$], [$= 1 / 2 (chevron.l 0 \|_A Lambda_A^j \| 0 chevron.r_A + chevron.l 1 \|_A Lambda_A^j \| 1 chevron.r_A)$], text(size: 9.2pt)[(4.127)],
  [$$], [$= 1 / 2 ("Tr"{Lambda_A^j \| 0 chevron.r chevron.l 0 \|_A} + "Tr"{Lambda_A^j \| 1 chevron.r chevron.l 1 \|_A})$], text(size: 9.2pt)[(4.128)],
  [$$], [$= "Tr"{Lambda_A^j 1 / 2 (\| 0 chevron.r chevron.l 0 \|_A + \| 1 chevron.r chevron.l 1 \|_A)}$], text(size: 9.2pt)[(4.129)],
  [$$], [$= "Tr"{Lambda_A^j pi_A} .$], text(size: 9.2pt)[(4.130)]
)
]
 上述步骤源于对张量积算子取内积的规则。最后一行源于回忆（4.37）中最大混合态 $pi$ 的定义，其中这里的 $pi$ 是量子比特最大混合态。

上述计算表明，我们可以利用密度算子 $pi$ 来预测任何局域“Alice”测量的结果。因此，我们有理由说 Alice 的局域密度算子是 $pi$，甚至可以进一步说她的_局域态_是 $pi$。一个对称的计算表明，Bob 的局域态也是 $pi$。

关于他们局域密度算子的这一结果起初可能看起来有些奇怪。以下全局态对局域测量给出等价的预测：
#eqn("4.131",[$ pi_A ⊗ pi_B . $])
 那么，我们是否可以得出结论说，上述态是该全局态的一种等价表示？绝对不能。全局态 $\|Phi^(+)⟩_(A B)$ 与上述态对全局测量给出截然不同的预测。下面的习题 4.3.6 要求你确定当全局态为 $\|Phi^(+)⟩_(A B)$ 或 $pi_A ⊗ pi_B$ 时测量全局算子 $Z_A ⊗ Z_B$ 的概率，结果是它们的预测大不相同。


#exer("4.3.5")[ 证明对应于可观测量 $Z_A ⊗ Z_B$ 的测量的投影算子如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_("even")$], [$≡ 1 / 2 (I_A ⊗ I_B + Z_A ⊗ Z_B) = \| 00 chevron.r chevron.l 00 \|_(A B) + \| 11 chevron.r chevron.l 11 \|_(A B) \,$], text(size: 9.2pt)[(4.132)],
  [$Pi_("odd")$], [$≡ 1 / 2 (I_A ⊗ I_B - Z_A ⊗ Z_B) = \| 01 chevron.r chevron.l 01 \|_(A B) + \| 10 chevron.r chevron.l 10 \|_(A B) .$], text(size: 9.2pt)[(4.133)]
)
]
 这种测量是宇称测量，其中测量算子 $Pi_("even")$ 相干地测量偶宇称，测量算子 $Pi_("odd")$ 测量奇宇称。 ]



#exer("4.3.6")[ 证明对态 $\|Phi^(+)⟩_(A B)$ 进行宇称测量（如上一习题中所定义）会以概率 1 返回偶宇称结果，而对态 $pi_A ⊗ pi_B$ 进行宇称测量会以等概率返回偶宇称或奇宇称结果。因此，尽管这些态具有相同的局域描述，但它们的全局行为却截然不同。证明对于由以下算子给出的相位宇称测量，情况同样如此：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_("even")^X$], [$≡ 1 / 2 (I_A ⊗ I_B + X_A ⊗ X_B) \,$], text(size: 9.2pt)[(4.134)],
  [$Pi_("odd")^X$], [$≡ 1 / 2 (I_A ⊗ I_B - X_A ⊗ X_B) .$], text(size: 9.2pt)[(4.135)]
)
]


]



#exer("4.3.7")[ 证明最大关联态 $overline(Phi)_(A B)$，其中
#eqn("4.136",[$ overline(Phi)_(A B) = 1 / 2 (\| 00 chevron.r chevron.l 00 \|_(A B) + \| 11 chevron.r chevron.l 11 \|_(A B)) \, $])
 对局域测量给出的结果与最大纠缠态 $med \|Phi^(+)⟩_(A B)$ 的结果相同。证明上述宇称测量可以区分这些态。 ]




===== 4.3.3.2　偏迹



 一般来说，我们希望确定一个能够预测所有局域测量结果的局域密度算子。确定局域密度算子的一般方法是使用#idxterm("部分迹")_偏迹运算_，我们将在此作为第 4.3.3.1 节开头所讨论例子的推广，阐述其动机并给出定义。

假设 Alice 和 Bob 共享一个两体态 $rho_(A B)$，且 Alice 在她的系统上执行一个由 POVM ${ Lambda_A^j }$ 描述的局域测量。那么联合系统上的整体 POVM 为 ${ Lambda_A^j ⊗ I_B }$，因为我们假设 Bob 没有对他的系统做任何操作。根据玻恩规则，Alice 在执行测量后得到结果 $j$ 的概率由以下表达式给出：
#eqn("4.137",[$ p_J \( j \) = "Tr"{ \( Lambda_A^j ⊗ I_B \) rho_(A B) } . $])
 为了计算这个迹，我们可以任意选择一组正交归一基（见定义 4.1.1 及其后续说明）。取 ${ \| k chevron.r_A }$ 为 Alice 希尔伯特空间的一组正交归一基，${ \| l chevron.r_B }$ 为 Bob 希尔伯特空间的一组正交归一基，则集合 ${ \| k chevron.r_A ⊗ \| l chevron.r_B }$ 构成他们希尔伯特空间张量积的一组正交归一基。因此，我们可以按如下方式计算（4.137）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{ \( Lambda_A^j ⊗ I_B \) rho_(A B) }$], [$= ∑_(k \, l) (chevron.l k \|_A ⊗ chevron.l l \|_B) [\( Lambda_A^j ⊗ I_B \) rho_(A B)] (\| k chevron.r_A ⊗ \| l chevron.r_B)$], text(size: 9.2pt)[(4.138)],
  [$$], [$= ∑_(k \, l) chevron.l k \|_A (I_A ⊗ chevron.l l \|_B) [\( Lambda_A^j ⊗ I_B \) rho_(A B)] (I_A ⊗ \| l chevron.r_B) \| k chevron.r_A$], text(size: 9.2pt)[(4.139)],
  [$$], [$= ∑_(k \, l) chevron.l k \|_A Lambda_A^j (I_A ⊗ chevron.l l \|_B) rho_(A B) (I_A ⊗ \| l chevron.r_B) \| k chevron.r_A$], text(size: 9.2pt)[(4.140)],
  [$$], [$= ∑_k chevron.l k \|_A Lambda_A^j [∑_l (I_A ⊗ chevron.l l \|_B) rho_(A B) (I_A ⊗ \| l chevron.r_B)] \| k chevron.r_A .$], text(size: 9.2pt)[(4.141)]
)
]
 第一个等号来自定义 4.1.1 中迹的定义以及使用正交归一基 ${ \| k chevron.r_A ⊗ \| l chevron.r_B }$。第二个等号成立是因为
#eqn("4.142",[$ \| k chevron.r_A ⊗ \| l chevron.r_B = (I_A ⊗ \| l chevron.r_B) \| k chevron.r_A . $])
 第三个等号成立是因为
#eqn("4.143",[$ (I_A ⊗ chevron.l l \|_B) \( Lambda_A^j ⊗ I_B \) = Lambda_A^j (I_A ⊗ chevron.l l \|_B) . $])
 第四个等号通过将对 $l$ 的求和移入内部得到。利用定义 4.1.1 中迹的定义以及 ${ \| k chevron.r_A }$ 是 Alice 希尔伯特空间的一组正交归一基这一事实，我们可以将（4.141）改写为
#eqn("4.144",[$ "Tr"{Lambda_A^j [∑_l (I_A ⊗ chevron.l l \|_B) rho_(A B) (I_A ⊗ \| l chevron.r_B)]} . $])
 我们的最后一步是如下定义偏迹运算：


#thmbox("定义", "4.3.4", [偏迹])[设 $X_(A B)$ 是作用在张量积希尔伯特空间 $cal(H)_A ⊗ cal(H)_B$ 上的方形算子，且 ${ \| l chevron.r_B }$ 是 $cal(H)_B$ 的一组正交归一基。那么对希尔伯特空间 $cal(H)_B$ 的偏迹定义如下：
#eqn("4.145",[$ "Tr"_B { X_(A B) } ≡ ∑_l (I_A ⊗ chevron.l l \|_B) X_(A B) (I_A ⊗ \| l chevron.r_B) . $])
 为简便起见，我们通常省略恒等算子 $I_A$，将其写作如下形式：
#eqn("4.146",[$ "Tr"_B { X_(A B) } ≡ ∑_l chevron.l l \|_B X_(A B) \| l chevron.r_B . $])


]


出于与迹的定义在选择正交归一基下不变相同的原因，部分迹运算也具有相同的性质。我们还可以从上述定义中观察到，部分迹是一个线性运算。继续我们上面的发展，我们可以使用部分迹定义一个局部算子 $rho_A$，如下所示：
#eqn("4.147",[$ rho_A = "Tr"_B { rho_(A B) } . $])
 这随后使我们能够将（4.144）重写为 $"Tr"{ Lambda_A^j rho_A } \,$，从而得出 
#eqn("4.148",[$ p_J \( j \) = "Tr"{ \( Lambda_A^j ⊗ I_B \) rho_(A B) } = "Tr"{ Lambda_A^j rho_A } . $])
 因此，根据算子 $rho_A$，我们可以预测 Alice 在她的系统上进行的局部测量的结果。这里同样重要的是，整体图景中，具有密度算子 $rho_(A B)$ 和${ Lambda_A^j ⊗ I_B }$形式的测量，是一致的。 局部图景中，测量记为${ Lambda_A^j }$，并使用算符$rho_A$来计算概率$p_J \( j \)$。算符$rho_A$本身是一个密度算符，称为_局部_或_约化密度算符_，下一道练习要求你验证它确实是一个密度算符。


#exer("4.3.8")[设 #idxterm("密度算符！局部")$rho_(A B)$ 是作用在双分量希尔伯特空间上的密度算符。证明 $rho_A = "Tr"_B { rho_(A B) }$ 是一个密度算符， 意味着它是半正定的并且迹等于一。 ]


总之，给定一个描述爱丽丝和鲍勃共同状态的密度算符 $rho_(A B)$，我们总是可以计算出一个局部密度算符 $rho_A$，它描述了如果鲍勃的系统对她不可访问时爱丽丝的局部状态。

描述部分迹（partial trace）还有另一种方式，了解这一点是有帮助的。对于一个简单的形式为
#eqn("4.149",[$ \| x chevron.r chevron.l x \|_A ⊗ \| y chevron.r chevron.l y \|_B \, $])
的状态，其中$\| x chevron.r_A$和$\| y chevron.r_B$各自是单位向量，部分迹的作用如下：
#eqn("4.150",[$ "Tr"_B {\| x chevron.r chevron.l x \|_A ⊗ \| y chevron.r chevron.l y \|_B} = \| x chevron.r chevron.l x \|_A "Tr"{\| y chevron.r chevron.l y \|_B} = \| x chevron.r chevron.l x \|_A \, $])
这里我们通过“迹出”第二个系统来确定第一个系统的局部密度算符。如果部分迹作用在一个秩一算符的张量积上（不一定对应某个状态）
#eqn("4.151",[$ \| x_1 chevron.r chevron.l x_2 \|_A ⊗ \| y_1 chevron.r chevron.l y_2 \|_B \, $])
，其作用如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_B {\| x_1 chevron.r chevron.l x_2 \|_A ⊗ \| y_1 chevron.r chevron.l y_2 \|_B}$], [$= \| x_1 chevron.r chevron.l x_2 \|_A "Tr"{\| y_1 chevron.r chevron.l y_2 \|_B}$], text(size: 9.2pt)[(4.152)],
  [$$], [$= \| x_1 chevron.r chevron.l x_2 \|_A ⟨y_2 \| y_1⟩ .$], text(size: 9.2pt)[(4.153)]
)
]
实际上，定义部分迹的另一种方式就是如上定义，并通过线性性进行扩展。


#exer("4.3.9")[ 证明部分迹运算的两种概念是一致的。也就是说，证明
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_B {\| x_1 chevron.r chevron.l x_2 \|_A ⊗ \| y_1 chevron.r chevron.l y_2 \|_B}$], [$= ∑_i chevron.l i \|_B (\| x_1 chevron.r chevron.l x_2 \|_A ⊗ \| y_1 chevron.r chevron.l y_2 \|_B) \| i chevron.r_B$], text(size: 9.2pt)[(4.154)],
  [$$], [$= \| x_1 chevron.r chevron.l x_2 \|_A ⟨y_2 \| y_1⟩ \,$], text(size: 9.2pt)[(4.155)]
)
]
 对于Bob系统上的某个正交归一基${ \| i chevron.r_B }$成立。 ]


看到部分迹的另一种概念详细展开是很有帮助的。两个系统 $A$ 和 $B$ 上最一般的密度算符是某个算符 $rho_(A B)$，它是半正定并且迹为一的。我们可以通过对 $B$ 系统进行迹操作，从 $rho_(A B)$ 得到局部密度算符 $rho_A$：
#eqn("4.156",[$ rho_A = "Tr"_B {rho_(A B)} . $])
 更详细地，让我们用一个正交归一基 ${ \| i chevron.r_A ⊗ \| j chevron.r_B }_(i \, j)$ 展开任意密度算符 $rho_(A B)$，用于双体（两方）态：
#eqn("4.157",[$ rho_(A B) = ∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) \( \| i chevron.r_A ⊗ \| j chevron.r_B \) \( chevron.l k \|_A ⊗ chevron.l l \|_B \) . $])
 系数 $lambda_(i \, j \, k \, l)$ 是算符 $rho_(A B)$ 在基 ${ \| i chevron.r_A ⊗ \| j chevron.r_B }_(i \, j)$ 下的矩阵元素，并且它们必须满足 $rho_(A B)$ 的非负性和迹为一的约束。我们可以将上述算符重写为 
#eqn("4.158",[$ rho_(A B) = ∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) \| i chevron.r chevron.l k \|_A ⊗ \| j chevron.r chevron.l l \|_B . $])
 现在我们可以计算部分迹：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_A$], [$= "Tr"_B {∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) \| i chevron.r chevron.l k \|_A ⊗ \| j chevron.r chevron.l l \|_B}$], text(size: 9.2pt)[(4.159)],
  [$$], [$= ∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) "Tr"_B {\| i chevron.r chevron.l k \|_A ⊗ \| j chevron.r chevron.l l \|_B}$], text(size: 9.2pt)[(4.160)],
  [$$], [$= ∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) \| i chevron.r chevron.l k \|_A "Tr"{\| j chevron.r chevron.l l \|_B}$], text(size: 9.2pt)[(4.161)],
  [$$], [$= ∑_(i \, j \, k \, l) lambda_(i \, j \, k \, l) \| i chevron.r chevron.l k \|_A ⟨j \| l⟩$], text(size: 9.2pt)[(4.162)],
  [$$], [$= ∑_(i \, j \, k) lambda_(i \, j \, k \, j) \| i chevron.r chevron.l k \|_A$], text(size: 9.2pt)[(4.163)],
  [$$], [$= ∑_(i \, k) (∑_j lambda_(i \, j \, k \, j)) \| i chevron.r chevron.l k \|_A .$], text(size: 9.2pt)[(4.164)]
)
]
 第二个等式利用了部分迹运算的线性性。 
#exer("4.3.10")[ 验证一个积态的部分迹会得到积态中的一个密度算符：
#eqn("4.165",[$ "Tr"_B {rho_A ⊗ sigma_B} = rho_A . $])
 这个结果与（4.105）附近的观察一致。 ]



#exer("4.3.11")[ 验证可分状态的偏迹是否给出（4.113）中的结果：
#eqn("4.166",[$ "Tr"_B {∑_z p_Z \( z \) rho_A^z ⊗ sigma_B^z} = ∑_z p_Z \( z \) rho_A^z . $])


]



#exer("4.3.12")[ 考虑以下嵌入联合概率分布 $p_(X \, Y) \( x \, y \)$ 的密度算符，在一个双体量子态中：
#eqn("4.167",[$ rho = ∑_(x \, y) p_(X \, Y) \( x \, y \) \| x chevron.r chevron.l x \| ⊗ \| y chevron.r chevron.l y \| \, $])
 其中状态集合 ${\| x chevron.r}_x$ 和 ${\| y chevron.r}_y$ 各自构成一个正交归一基。证明，在这种情况下，对第二个系统取迹等同于对联合分布 $p_(X \, Y) \( x \, y \)$ 取边际分布 $p_X \( x \) = ∑_y p_(X \, Y) \( x \, y \)$。也就是说，我们得到的密度算符形式为
#eqn("4.168",[$ ∑_x p_X \( x \) \| x chevron.r chevron.l x \| . $])
 请记住，部分迹是边际化的一种推广，因为它可以处理除了上述“经典”状态之外的更奇特的量子态。 ]



#exer("4.3.13")[ 证明在双体系统上以任意顺序进行的两个部分迹等价于完全迹：
#eqn("4.169",[$ "Tr"{rho_(A B)} = "Tr"_A {"Tr"_B {rho_(A B)}} = "Tr"_B {"Tr"_A {rho_(A B)}} . $])


]



#exer("4.3.14")[ 验证如果 Bob 执行一个幺正算符或进行一次测量，但没有将测量结果告知 Alice，Alice 的局部密度算符不会发生变化。 ]



#exer("4.3.15")[ 证明偏迹运算满足一个循环关系，满足 对于那些只作用于我们追踪的系统上的操作员。也就是说， 设 $X_(A B)$ 是一个作用在张量积希尔伯特空间上的平方算子 $cal(H)_A ⊗ cal(H)_B$，并设 $Y_B$、$Z_B$ 和 $W_B$ 是作用于希尔伯特空间$cal(H)_B$的平方算符。证明 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_B { X_(A B) Y_B Z_B W_B }$], [$= "Tr"_B { W_B X_(A B) Y_B Z_B }$], text(size: 9.2pt)[(4.170)],
  [$$], [$= "Tr"_B { Z_B W_B X_(A B) Y_B }$], text(size: 9.2pt)[(4.171)],
  [$$], [$= "Tr"_B { Y_B Z_B W_B X_(A B) } .$], text(size: 9.2pt)[(4.172)]
)
]
 在上述中，隐含了$Y_B = I_A ⊗ Y_B$等。 ]



#exer("4.3.16")[ 回想密度算符$rho_A$的纯度等于 $"Tr"{rho_A^2}$。假设$rho_A = "Tr"_B {Phi_(A B)}$，其中$Phi_(A B)$为 一个最大纠缠态。证明纯度等于 的逆 $A$ 系统的维度。 ]




==== 4.3.4　经典–量子系综



我们通过讨论最后一种联合系综——_经典–量子系综_——来结束对复合有噪量子系统的概述。这一系综是前面所述“系综的系综”的推广。

让我们考虑如下密度算子系综：
#eqn("4.173",[$ {p_X \( x \) \, rho_A^x}_(x ∈ cal(X)) . $])
 这里的直观含义是，Alice 以概率 $p_X \( x \)$ 将一个量子系统制备在态 $rho_A^x$ 上。随后她将该系综传递给 Bob，而 Bob 的任务是了解这一系综。如果 Alice 以相同方式制备大量这样的系综，他便可以了解该系综。

一旦 Alice 制备好这个系综，随机变量 $X$ 中的信息通常会有所损失。如果每个密度算子 $rho_A^x$ 都是纯态 $\| x chevron.r chevron.l x \|$，且态 ${\| x chevron.r}_(x ∈ cal(X))$ 构成一组正交归一基，那么 Bob 就更容易了解随机变量 $X$ 的分布。由此得到的密度算子为
#eqn("4.174",[$ rho_A = ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_A . $])
 随后，Bob 可以执行测量算子为 ${\| x chevron.r chevron.l x \|}_(x ∈ cal(X))$ 的测量，并通过大量测量了解分布 $p_X \( x \)$。

在一般情形下，密度算子 ${rho_A^x}_(x ∈ cal(X))$ 并不对应纯态，更谈不上彼此正交归一，因此 Bob 更难了解随机变量 $X$。该系综的密度算子为
#eqn("4.175",[$ rho_A = ∑_(x ∈ cal(X)) p_X \( x \) rho_A^x \, $])
 关于随机变量 $X$ 分布的信息会“混杂”在密度算子 $rho_x$ 的“混合性”之中。于是，Bob 无法对 $rho$ 执行任何测量来直接了解随机变量 $med X$ 的概率分布。

这一问题的一个解决方案是，让 Alice 制备如下经典–量子系综：
#eqn("4.176",[$ {p_X \( x \) \, \| x chevron.r chevron.l x \|_X ⊗ rho_A^x}_(x ∈ cal(X)) \, $])
 其中我们将第一个系统标记为 $X$，第二个系统标记为 $A$。她只需将态 $\| x chevron.r$ 与每个密度算子 $rho_A^x$ 相关联，其中态 ${\| x chevron.r}_(x ∈ cal(X))$ 构成一组正交归一基。我们称这一系综为“经典–量子”系综，因为第一个系统是经典的，而第二个系统是量子的。由此引出_经典–量子态_#idxterm("经典-量子状态") $rho_(X A)$ 的概念，定义如下：


#thmbox("定义", "4.3.5", [经典–量子态])[如上所述，与经典–量子系综 ${p_X \( x \) \, \| x chevron.r chevron.l x \|_X ⊗ rho_A^x}_(x ∈ cal(X))$ 对应的密度算子称为经典–量子态，其形式如下：
#eqn("4.177",[$ rho_(X A) ≡ ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])
 它是系统 $X$ 和 $A$ 的一种特殊可分态，其中 $X$ 系统的各个态完全可区分，因而是经典的。 ]


（4.176）中这一“扩大后的”系综使 Bob 能够轻松地了解随机变量 $X$，同时也能了解 Alice 所制备的系综。Bob 可以通过对系统 $X$ 执行局域测量来了解随机变量 $X$ 的分布。他也可以通过对 $A$ 执行测量，并将该测量结果与第一次测量的结果相结合，从而了解态 $rho_x$。接下来的习题要求你验证这些陈述。


#exer("4.3.17")[ 证明对系统 $X$ 的局域测量能够重现概率分布 $p_X \( x \)$。利用局域测量算子 ${\| x chevron.r chevron.l x \|}_(x ∈ cal(X))$ 证明 $p_X \( x \) = "Tr"{rho_(X A) (\| x chevron.r chevron.l x \|_X ⊗ I_A)}$。 ]



#exer("4.3.18")[ 证明对系统 $A$ 执行测量算子为 ${ Lambda_A^j }$ 的测量，等价于对（4.173）中的系综执行测量。也就是说，证明 $"Tr"{ rho_A Lambda_A^j } = "Tr"{ rho_(X A) \( I_X ⊗ Lambda_A^j \) }$，其中 $rho_A$ 由（4.175）定义。 ]



#exer("4.3.19")[证明经典–量子态的集合不是凸集。也就是说，证明存在经典–量子态 $rho_(X A)$ 和另一个经典–量子态 $sigma_(X A)$ 以及 $lambda ∈ [0 \, 1]$，使得 $lambda rho_(X A) + \( 1 - lambda \) sigma_(X A)$ 不是经典–量子态。 ]




=== 4.4　量子演化



量子态的演化从来都不是完美的。在本节中，我们首先讨论理解量子演化的最一般方法：_公理化方法_。这一强有力的方法从任何量子演化都应满足的三条在物理上合理的公理出发，由此推导出任何量子演化都应满足的一组数学约束（即_崔–克劳斯定理_）。在全书中，我们将满足这些约束的量子演化称为_量子信道_。随后，我们将证明，由于丢失量子系统的信息或无法访问环境系统而产生的噪声，与我们从崔–克劳斯定理得到的结论是等价的。最后，我们将讨论迄今为止介绍过的每一种操作（包括制备和测量）如何都可以视为量子信道，并随后给出若干重要的量子信道示例。



==== 4.4.1　量子演化的公理化方法



我们现在讨论一种理解量子物理演化的强大方法，称为_公理化方法_。在这里，我们提出三个任何量子演化都应满足的物理上合理的假设，然后证明这些公理会对任何量子物理演化的形式施加数学约束。

我们施加的所有约束都是基于一个合理的要求：如果演化的输入是量子态（密度算符），那么演化的输出也应当是量子态（密度算符）。一个需要在一开始就澄清的重要假设是，我们将量子物理演化视为“黑箱”，意味着 Alice 可以在演化开始之前准备她希望的任意状态，包括纯态或混态。关键的是，我们甚至允许她输入一部分纠缠态。这是量子信息理论中的一个标准假设，但人们当然可以质疑这个假设是否合理。如果我们接受这个标准是物理上合理的，那么量子演化的 Choi–Kraus 表示定理便由此作为一个推论得出。


#thmbox("记号", "4.4.1", [密度算符与线性算符])[设 $cal(D) \( cal(H) \)$ 表示作用于希尔伯特空间 $cal(H)$ 的密度算符空间，设 $cal(L) \( cal(H) \)$ 表示作用于 $cal(H)$ 的平方线性算符空间，设 $cal(L) \( cal(H)_A \, cal(H)_B \)$ 表示将希尔伯特空间 $cal(H)_A$ 映射到希尔伯特空间 $cal(H)_B$ 的线性算符空间。 ]


在整个发展过程中，我们令 $cal(N)$ 表示一个映射，它将 $cal(D) \( cal(H)_A \)$ 中的密度算符映射到 $cal(D) \( cal(H)_B \)$ 中的密度算符。一般来说，相应的输入和输出希尔伯特空间 $cal(H)_A$ 和 $cal(H)_B$ 不必相同。隐含地，我们已经说明了对 $cal(N)$ 施加的第一个物理上合理的要求，即 $cal(N) \( rho_A \) ∈ cal(D) \( cal(H)_B \)$ 如果 $rho_A ∈ cal(D) \( cal(H)_A \)$。在此要求的基础上，我们要求 $cal(N)$ 在作用于 $cal(D) \( cal(H)_A \)$ 时应是_凸线性_：
#eqn("4.178",[$ cal(N) \( lambda rho_A + \( 1 - lambda \) sigma_A \) = lambda cal(N) \( rho_A \) + \( 1 - lambda \) cal(N) \( sigma_A \) \, $])
 其中 $rho_A \, sigma_A ∈ cal(D) \( cal(H)_A \)$ 和 $lambda ∈ [0 \, 1]$。

这一凸线性要求的物理解释是在重复实验的背景下。假设进行了大量实验，其中在部分实验中以状态$rho_A$准备相同的量子系统，占实验的$lambda$比例，而在另一部分实验中以状态$sigma_A$准备，占实验的$1 - lambda$比例。进一步假设并未透露哪些实验准备了哪些状态。在允许你对每个系统进行测量之前，每个系统都会经历演化$cal(N)$。用于描述这些实验中每个系统状态的密度算符随后为$cal(N) \( lambda rho_A + \( 1 - lambda \) sigma_A \)$。然后你可以对每个系统进行测量，在大量实验之后，你能够推断出密度算符为$cal(N) \( lambda rho_A + \( 1 - lambda \) sigma_A \)$。 现在，原则上，可以揭示有多少比例的实验准备了状态$rho_A$，有多少比例的实验准备了状态$sigma_A$。在这种情况下，描述$rho_A$实验的密度算符将是$cal(N) \( rho_A \)$，而描述$sigma_A$实验的密度算符将是$cal(N) \( sigma_A \)$。因此，可以合理地预期，在第一种情景中你所观察到的测量结果的统计数据将与在第二种情景中观察到的统计数据一致，这就是要求（4.178）所表达的物理含义。

现在，从数学上讲，将量子通道的定义域和值域扩展，不仅适用于密度算符，还适用于所有线性算符，是很方便的。为此，可以找到任何量子演化 $cal(N)$ 的唯一线性扩展 $tilde(cal(N))$（最初仅通过其对密度算符的作用定义，并满足凸线性）。完整的发展见附录 B。因此，从数学上将这一唯一线性扩展 $tilde(cal(N))$ 与量子物理演化 $cal(N)$ 关联是合理的，在下文（以及本书其余部分）中，我们简单地将物理演化 $cal(N)$ 识别为其唯一的线性扩展 $tilde(cal(N))$，这就是我们所称的_量子通道_。基于这些原因，我们现在规定任何量子通道 $cal(N)$ 都是线性的：


#thmbox("判据", "4.4.1", [线性])[ 一个量子通道 $cal(N)$ 是一个线性映射：
#eqn("4.179",[$ cal(N) \( alpha X_A + beta Y_A \) = alpha cal(N) \( X_A \) + beta cal(N) \( Y_A \) \, $])
 其中 $X_A \, Y_A ∈ cal(L) \( cal(H)_A \)$ 和 $alpha \, beta ∈ bb(C)$。 ]


我们已经要求量子物理演化应该将密度算符映射到密度算符。结合线性性（特别是尺度不变性）意味着量子通道应该保持半正定算符的类别。也就是说，它们应该是正映射，如下所定义：


#thmbox("定义", "4.4.1", [正映射])[ 一个线性映射如果对于所有正半定矩阵都是正半定的，则称为正映射。 ]


如果我们处理的是经典系统，那么正定性就足以描述物理演化的类别。然而，上文我们已经论证，我们正在处理量子物理演化的“黑箱”图景，在这里，原则上，我们允许爱丽丝将输入系统 $A$ 准备为任意两方状态 $rho_(R A) ∈ cal(D) \( cal(H)_R ⊗ cal(H)_A \)$ 的一个部分，其中 $R$ 是任意大小的参考系统。因此，这意味着由在参考系统 $R$ 上作用的恒等操作和在系统 $A$ 上作用的映射 $cal(N)$ 构成的演化应当将 $rho_(R A)$ 变为系统 $R$ 和 $B$ 的密度算符。令 $"id"_R ⊗ cal(N)_(A arrow.r B)$ 表示该演化，其中 $"id"_R$ 表示作用于系统 $R$ 的恒等超算符。

我们如何用数学描述进化 $"id"_R ⊗ cal(N)_(A arrow.r B)$？设 $X_(R A)$ 是作用在 $cal(H)_R ⊗ cal(H)_A$ 上的任意算符，并且设 ${ \| i chevron.r_R }$ 是 $cal(H)_R$ 的一个标准正交基。然后我们可以相对于这个基展开 $X_(R A)$ 如下：
#eqn("4.180",[$ X_(R A) = ∑_(i \, j) \| i chevron.r chevron.l j \|_R ⊗ X_A^(i \, j) \, $])
 并且 $"id"_R ⊗ cal(N)_(A arrow.r B)$ 在 $X_(R A)$ 上的作用（对于线性 $cal(N)$）定义如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$("id"_R ⊗ cal(N)_(A arrow.r B)) (X_(R A))$], [$= ("id"_R ⊗ cal(N)_(A arrow.r B)) (∑_(i \, j) \| i chevron.r chevron.l j \|_R ⊗ X_A^(i \, j))$], text(size: 9.2pt)[(4.181)],
  [$$], [$= ∑_(i \, j) ("id"_R ⊗ cal(N)_(A arrow.r B)) (\| i chevron.r chevron.l j \|_R ⊗ X_A^(i \, j))$], text(size: 9.2pt)[(4.182)],
  [$$], [$= ∑_(i \, j) "id"_R (\| i chevron.r chevron.l j \|_R) ⊗ cal(N)_(A arrow.r B) (X_A^(i \, j))$], text(size: 9.2pt)[(4.183)],
  [$$], [$= ∑_(i \, j) \| i chevron.r chevron.l j \|_R ⊗ cal(N)_(A arrow.r B) (X_A^(i \, j)) .$], text(size: 9.2pt)[(4.184)]
)
]
 也就是说，恒等超算符 $"id"_R$ 对 $R$ 系统没有影响。上述发展引出了线性映射 	_完全正_ 的概念，以及我们对于任何量子物理演化的下一个标准：


#thmbox("定义", "4.4.2", [完全正映射])[ 一个线性映射#idxterm("完全正映射") $cal(M) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$是完全正的，如果对于任意大小的参考系统$R$，$"id"_R ⊗ cal(M)$是一个正映射。 ]



#thmbox("判据", "4.4.2", none)[ 【完全正性】量子通道是一个完全正映射。 ]


对于量子物理演化，我们还有最后一个要求，称为_迹保持_。这个要求同样源于一个合理的约束，即$cal(N)$应当把密度算符映射为密度算符。也就是说，对于所有输入密度算符$rho_A$，都应满足$"Tr"{ rho_A } = "Tr"{ cal(N) \( rho_A \) } = 1$。然而，现在我们已经论证了每个量子物理演化的线性性，密度算符上的迹保持性结合线性性意味着量子通道在所有算符的集合上都是迹保持的。这是因为存在一些密度算符集合可以构成$cal(L) \( cal(H)_A \)$的基。事实上，其中一个密度算符基如下：
#eqn("4.185",[$ rho_A^(x \, y) = {\| x chevron.r chevron.l x \|_A & upright("if ") x = y\
1 / 2 (\| x chevron.r_A + \| y chevron.r_A) (chevron.l x \|_A + chevron.l y \|_A) & upright("if ") x < y\
1 / 2 (\| x chevron.r_A + i \| y chevron.r_A) (chevron.l x \|_A - i chevron.l y \|_A) & upright("if ") x > y . $])
 考虑对于所有$x \, y$，使得$x < y$，以下成立
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| x chevron.r chevron.l y \|_A$], [$= (rho_A^(x \, y) - 1 / 2 rho_A^(x \, x) - 1 / 2 rho_A^(y \, y)) - i (rho_A^(y \, x) - 1 / 2 rho_A^(x \, x) - 1 / 2 rho_A^(y \, y)) \,$], text(size: 9.2pt)[(4.186)],
  [$\| y chevron.r chevron.l x \|_A$], [$= (rho_A^(x \, y) - 1 / 2 rho_A^(x \, x) - 1 / 2 rho_A^(y \, y)) + i (rho_A^(y \, x) - 1 / 2 rho_A^(x \, x) - 1 / 2 rho_A^(y \, y)) \,$], text(size: 9.2pt)[(4.187)]
)
]
 这样我们就可以将任何算符 $X_A$ 表示为集合 ${rho_A^(x \, y)}$ 中密度算符的线性组合。这引出了我们对量子通道的最终准则：


#thmbox("判据", "4.4.3", [迹保持])[一个量子通道是迹保持的，#idxterm("迹保持映射")， 意思是对于所有的 $X_A ∈ cal(L) \( cal(H)_A \)$ 有 $"Tr"{ X_A } = "Tr"{ cal(N) \( X_A \) }$。 ]



#thmbox("定义", "4.4.3", [量子通道])[量子通道是一个线性、完全正的、保持迹的映射，对应于量子物理演化。 ]


上述的判据 4.4.1、判据 4.4.2 和判据 4.4.3 自然导向 Choi–Kraus 表示定理，该定理指出，一个映射当且仅当它根据 Choi–Kraus 分解采用特定形式时，才能满足所有三个判据：


#thmbox("定理", "4.4.1", [Choi–Kraus])[ 一个映射 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ #idxterm("崔–克劳斯定理")（也记作 $cal(N)_(A arrow.r B)$）是线性的、完全正的并且保持迹当且仅当它具有如下 Choi–Kraus 分解：
#eqn("4.188",[$ cal(N)_(A arrow.r B) \( X_A \) = ∑_(l = 0)^(d - 1) V_l X_A V_l^dagger \, $])
 其中 $X_A ∈ cal(L) \( cal(H)_A \)$、$V_l ∈ cal(L) \( cal(H)_A \, cal(H)_B \)$ 对所有 $l ∈ {0 \, dots.h \, d - 1}$ 成立，
#eqn("4.189",[$ ∑_(l = 0)^(d - 1) V_l^dagger V_l = I_A \, $])
 并且 $d$ 不必大于 $dim \( cal(H)_A \) dim \( cal(H)_B \)$。 ]


在我们深入证明之前，先给出一个大致说明是有帮助的。证明有一个较容易的部分和一个较具挑战性的部分。对于较具挑战性的部分，一个有用的工具是称为蔡氏算符的算符：


#thmbox("定义", "4.4.4", [Choi算子])[ #idxterm("乔伊算子")设 $cal(H)_R$ 和 $cal(H)_A$ 是同构的Hilbert空间，且设 ${ \| i chevron.r_R }$ 和 ${ \| i chevron.r_A }$ 分别是 $cal(H)_R$ 和 $cal(H)_A$ 的正交归一基。设 $cal(H)_B$ 是某个其他的Hilbert空间，且设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为一个线性映射（也记作 $cal(N)_(A arrow.r B)$）。对应于 $cal(N)_(A arrow.r B)$ 及基 ${ \| i chevron.r_R }$ 和 ${ \| i chevron.r_A }$ 的Choi算子定义为如下算子：
#eqn("4.190",[$ ("id"_R ⊗ cal(N)_(A arrow.r B)) (\| Gamma chevron.r chevron.l Gamma \|_(R A)) = ∑_(i \, j = 0)^(d_A - 1) \| i chevron.r chevron.l j \|_R ⊗ cal(N)_(A arrow.r B) \( \| i chevron.r chevron.l j \|_A \) \, $])
 其中 $d_A ≡ dim \( cal(H)_A \)$ 和 $\| Gamma chevron.r_(R A)$ 为非归一化的最大纠缠向量，如（3.233）中所定义：
#eqn("4.191",[$ \| Gamma chevron.r_(R A) ≡ ∑_(i = 0)^(d_A - 1) \|i⟩_R ⊗ \| i chevron.r_A . $])
 #idxterm("崔级")Choi算子的秩称为Choi秩。 ]


如果 $cal(N)_(A arrow.r B)$ 是一个完全正映射，那么 Choi 算子是半正定的。这直接是定义 4.4.2 和 $\| Gamma chevron.r chevron.l Gamma \|_(R A)$ 是半正定这一事实的结果。反过来也是成立的，习题 4.4.1 要求你验证这一点。反过来在某种意义上是一个更强有力的陈述。定义 4.4.2 表明，为了验证一个给定的线性映射是否完全正，我们似乎需要检查无数的情况，但反向陈述说明我们只需检查一个条件：Choi 算子是否是半正定的。

Choi 算子还有什么其他用途呢？另一个重要原因是它能够编码量子通道如何作用于任何可能的输入算子 $X_A$，从而完全描述该通道。考虑我们可以通过利用张量积的性质，将 Choi 算子以矩阵的矩阵形式（总大小为 $d_A d_B × d_A d_B$）展开如下：
#eqn("4.192",[$ mat(delim: "[", cal(N)_(A arrow.r B) \( \| 0 chevron.r chevron.l 0 \|_A \), cal(N)_(A arrow.r B) \( \| 0 chevron.r chevron.l 1 \|_A \), dots.h.c, cal(N)_(A arrow.r B) \( \| 0 chevron.r chevron.l d_A - 1 \|_A \); cal(N)_(A arrow.r B) \( \| 1 chevron.r chevron.l 0 \|_A \), cal(N)_(A arrow.r B) \( \| 1 chevron.r chevron.l 1 \|_A \), dots.h.c, cal(N)_(A arrow.r B) \( \| 1 chevron.r chevron.l d_A - 1 \|_A \); dots.v, dots.v, dots.down, dots.v; cal(N)_(A arrow.r B) \( \| d_A - 1 chevron.r chevron.l 0 \|_A \), cal(N)_(A arrow.r B) \( \| d_A - 1 chevron.r chevron.l 1 \|_A \), dots.h.c, cal(N)_(A arrow.r B) \( \| d_A - 1 chevron.r chevron.l d_A - 1 \|_A \)) . $])
 因此，如果我们想要弄清楚通道 $cal(N)_(A arrow.r B)$ 如何作用于输入算子 $X_A$，我们可以首先将 $X_A$ 关于正交基 ${ \| i chevron.r_A }$ 展开为 $X_A = ∑_(i \, j) x^(i \, j) \| i chevron.r chevron.l j \|_A$，然后利用线性性应用该通道：
#eqn("4.193",[$ cal(N)_(A arrow.r B) \( X_A \) = cal(N)_(A arrow.r B) (∑_(i \, j) x^(i \, j) \| i chevron.r chevron.l j \|_A) = ∑_(i \, j) x^(i \, j) cal(N)_(A arrow.r B) \( \| i chevron.r chevron.l j \|_A \) . $])
 所以这个过程是将 $X_A$ 如上展开，将系数 $(i \, j)$ $x^(i \, j)$ 与 Choi 算子中的 $\( i \, j \)$ 条目相乘，然后在所有指标 $i$ 和 $j$ 上对这些算子求和。


#proofblock[ 我们首先证明这个定理中较容易的“如果部分”。所以我们假设 $cal(N)_(A arrow.r B)$ 具有 （4.188） 中的形式，并且 （4.189） 中的条件也成立。则 $cal(N)_(A arrow.r B)$ 显然是一个线性映射。它是完全正的，因为 $\( "id"_R ⊗ cal(N)_(A arrow.r B) \) \( X_(R A) \) gt.eq 0$ 如果 $X_(R A) gt.eq 0$ 当 $cal(N)_(A arrow.r B)$ 具有 （4.188） 中的形式时，并且这对于任意大小的参考系统 $R$ 都成立。也就是说，从 （4.184） 中考虑 ${ I_R ⊗ V_l }$ 是扩展信道 $"id"_R ⊗ cal(N)_(A arrow.r B)$ 的 Kraus 算子集合，因此 
#eqn("4.194",[$ \( "id"_R ⊗ cal(N)_(A arrow.r B) \) \( X_(R A) \) = ∑_(l = 0)^(d - 1) \( I_R ⊗ V_l \) X_(R A) \( I_R ⊗ V_l^dagger \) . $])
。 我们知道当 $X_(R A) gt.eq 0$ 时，所有 $l$ 的 $\( I_R ⊗ V_l \) X_(R A) \( I_R ⊗ V_l \)^dagger gt.eq 0$ 都成立，对于求和也是一样的。保持迹性是因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{cal(N)_(A arrow.r B) \( X_A \)}$], [$= "Tr"{∑_(l = 0)^(d - 1) V_l X_A V_l^dagger}$], text(size: 9.2pt)[(4.195)],
  [$$], [$= "Tr"{∑_(l = 0)^(d - 1) V_l^dagger V_l X_A}$], text(size: 9.2pt)[(4.196)],
  [$$], [$= "Tr"{X_A} \,$], text(size: 9.2pt)[(4.197)]
)
]
，其中第二行来自线性性和迹的循环性，最后一行来自 （4.189） 中的条件。

我们现在证明更困难的“唯当”部分。设 $d_A ≡ dim \( cal(H)_A \)$ 和 $d_B ≡ dim \( cal(H)_B \)$。考虑到我们可以将 Choi 算子对角化，如 定义 4.4.4 所示，因为它是半正定的：
#eqn("4.198",[$ cal(N)_(A arrow.r B) (\| Gamma chevron.r chevron.l Gamma \|_(R A)) = ∑_(l = 0)^(d - 1) \| phi.alt_l chevron.r chevron.l phi.alt_l \|_(R B) \, $])
，其中 $d lt.eq d_A d_B$ 是映射 $cal(N)_(A arrow.r B)$ 的 Choi 秩。（这种分解不一定要求向量 ${\| phi.alt_l chevron.r_(R B)}$ 是正交归一的，但请记住，总是可以选择使 $d lt.eq d_A d_B$。）通过检查（（4.190））可知
#eqn("4.199",[$ (chevron.l i \|_R ⊗ I_B) (cal(N)_(A arrow.r B) (\| Gamma chevron.r chevron.l Gamma \|_(R A))) (\| j chevron.r_R ⊗ I_B) = cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|) . $])


现在，考虑对于任何双向向量 $\| phi.alt chevron.r_(R B)$，我们可以用正交规范基 ${\| j chevron.r_B}$ 和上面给出的基 ${\|i⟩_R}$ 来展开它：
#eqn("4.200",[$ \| phi.alt chevron.r_(R B) = ∑_(i = 0)^(d_A - 1) ∑_(j = 0)^(d_B - 1) alpha_(i j) \| i chevron.r_R ⊗ \| j chevron.r_B . $])
 令 $V_(A arrow.r B)$ 表示以下线性算子：
#eqn("4.201",[$ V_(A arrow.r B) ≡ ∑_(i = 0)^(d_A - 1) ∑_(j = 0)^(d_B - 1) alpha_(i \, j) \| j chevron.r_B chevron.l i \|_A \, $])
 其中 ${\| i chevron.r_A}$ 是上面给出的正交规范基。然后我们看到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(I_R ⊗ V_(A arrow.r B)) \| Gamma chevron.r_(R A)$], [$= ∑_(i = 0)^(d_A - 1) ∑_(j = 0)^(d_B - 1) alpha_(i \, j) \|j⟩_B chevron.l i \|_A ∑_(k = 0)^(d_A - 1) \| k chevron.r_R ⊗ \| k chevron.r_A$], text(size: 9.2pt)[(4.202)],
  [$$], [$= ∑_(i = 0)^(d_A - 1) ∑_(j = 0)^(d_B - 1) ∑_(k = 0)^(d_A - 1) alpha_(i \, j) \| k chevron.r_R ⊗ \| j chevron.r_B ⟨i \| k⟩_A$], text(size: 9.2pt)[(4.203)],
  [$$], [$= ∑_(i = 0)^(d_A - 1) ∑_(j = 0)^(d_B - 1) alpha_(i j) \|i⟩_R ⊗ \| j chevron.r_B$], text(size: 9.2pt)[(4.204)],
  [$$], [$= \| phi.alt chevron.r_(R B) .$], text(size: 9.2pt)[(4.205)]
)
]
 所以这意味着对于所有双向向量 $\| phi.alt chevron.r_(R B)$，我们可以找到一个线性算子 $V_(A arrow.r B)$ 使得 $(I_R ⊗ V_(A arrow.r B)) \| Gamma chevron.r_(R A) = \| phi.alt chevron.r_(R B)$。同时考虑到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l i \|_R \| phi.alt chevron.r_(R B)$], [$= chevron.l i \|_R (I_R ⊗ V_(A arrow.r B)) \| Gamma chevron.r_(R A)$], text(size: 9.2pt)[(4.206)],
  [$$], [$= V_(A arrow.r B) \| i chevron.r_A .$], text(size: 9.2pt)[(4.207)]
)
]
 将其应用于我们感兴趣的情况，对于每个 $l$，我们可以写为 
#eqn("4.208",[$ \| phi.alt_l chevron.r_(R B) = I_R ⊗ (V_l)_(A arrow.r B) \| Gamma chevron.r_(R A) \, $])
 其中 $(V_l)_(A arrow.r B)$ 是具有（4.201）形式的一些线性算子。在做出这个观察后，我们意识到可以写作 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|)$], [$= (chevron.l i \|_R ⊗ I_B) (cal(N)_(A arrow.r B) (\| Gamma chevron.r chevron.l Gamma \|_(R A))) (\| j chevron.r_R ⊗ I_B)$], text(size: 9.2pt)[(4.209)],
  [$$], [$= (chevron.l i \|_R ⊗ I_B) ∑_(l = 0)^(d - 1) \| phi.alt_l chevron.r chevron.l phi.alt_l \|_(R B) (\| j chevron.r_R ⊗ I_B)$], text(size: 9.2pt)[(4.210)],
  [$$], [$= ∑_(l = 0)^(d - 1) [(chevron.l i \|_R ⊗ I_B) \| phi.alt_l chevron.r_(R B)] [chevron.l phi.alt_l \|_(R B) (\| j chevron.r_R ⊗ I_B)]$], text(size: 9.2pt)[(4.211)],
  [$$], [$= ∑_(l = 0)^(d - 1) V_l \| i chevron.r chevron.l j \|_A V_l^dagger .$], text(size: 9.2pt)[(4.212)]
)
]
 通过映射 $cal(N)_(A arrow.r B)$ 的线性性，利用上述结果，以及（4.193）中的展开，可以得出 $cal(N)_(A arrow.r B)$ 对任何输入的作用 运算符 $X_A$ 可以写成如下形式：
#eqn("4.213",[$ cal(N)_(A arrow.r B) \( X_A \) = ∑_(l = 0)^(d - 1) V_l X_A V_l^dagger . $])


为了证明（4.189）中的条件，让我们从利用映射 $cal(N)_(A arrow.r B)$ 是迹保持的事实开始，因此对所有算子 ${\| i chevron.r chevron.l j \|_A}_(i \, j)$ 有 
#eqn("4.214",[$ "Tr"{cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A)} = "Tr"{\| i chevron.r chevron.l j \|_A} = delta_(i j) . $])
。但是 同时考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A)}$], [$= "Tr"{∑_l V_l (\| i chevron.r chevron.l j \|_A) V_l^dagger}$], text(size: 9.2pt)[(4.215)],
  [$$], [$= "Tr"{∑_l V_l^dagger V_l (\| i chevron.r chevron.l j \|_A)}$], text(size: 9.2pt)[(4.216)],
  [$$], [$= chevron.l j \|_A ∑_l V_l^dagger V_l \|i⟩_A .$], text(size: 9.2pt)[(4.217)]
)
]
。 因此，为了与（4.214）保持一致，我们需要 $chevron.l j \|_A ∑_l V_l^dagger V_l \| i chevron.r_A = delta_(i \, j)$，或者等价地，才能使（4.189）成立。 ]



#thmbox("注记", "4.4.1", none)[ 如果（4.198）中的分解是谱分解，那么由此可得 Kraus 算子 ${V_l}$ 在 Hilbert–Schmidt 内积下是正交的：
#eqn("4.218",[$ "Tr"{V_l^dagger V_k} = "Tr"{V_l^dagger V_l} delta_(l \, k) . $])
 这是由以下事实得出的：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$delta_(l \, k) ⟨phi.alt_l \| phi.alt_l⟩$], [$= ⟨phi.alt_l \| phi.alt_k⟩$], text(size: 9.2pt)[(4.219)],
  [$$], [$= chevron.l Gamma \|_(R B) [I_R ⊗ (V_l^dagger V_k)_B] \| Gamma chevron.r_(R B)$], text(size: 9.2pt)[(4.220)],
  [$$], [$= "Tr"{V_l^dagger V_k} \,$], text(size: 9.2pt)[(4.221)]
)
]
 在第三行中我们应用了习题 4.1.3 的结果。 ]



#exer("4.4.1")[ 证明线性映射$cal(N)$是完全的 如果是对应的 Choi 算子，则为正数，如定义于 定义 4.4.4，是一个正半定算子。（提示： 利用任何正半定算符都可以对角化的事实， 事实是$"id"_R ⊗ cal(N)$是线性的，并且使用 类似于（4.202）–（4.205））。 ]




==== 4.4.2　量子通道的唯一规范



我们再次强调，任何线性映射$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$都可以完全由它对形如$\| i chevron.r chevron.l j \|_A$的算子的作用$cal(N)_(A arrow.r B) \( \| i chevron.r chevron.l j \|_A \)$来确定，其中${\| i chevron.r_A}$是某个正交归一基。因此，如果两个线性映射$cal(N)_(A arrow.r B)$和$cal(M)_(A arrow.r B)$对所有形如$\| i chevron.r chevron.l j \|$的算子产生相同的效果，它们就是相等的：
#eqn("4.222",[$ cal(N)_(A arrow.r B) = cal(M)_(A arrow.r B) #h(1em) arrow.l.r.double ∀ i \, j cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A) = cal(M)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A) . $])


因此，有一种有趣的方法可以测试两个量子通道是否相互相等。现在我们考虑一个最大纠缠的 qudit 态 $\|Phi⟩_(R A)$，其中 
#eqn("4.223",[$ \|Phi⟩_(R A) = 1 / sqrt(d) ∑_(i = 0)^(d - 1) \| i chevron.r_R \| i chevron.r_A \, $])
，并且 $d$ 是每个系统 $R$ 和 $A$ 的维度。对应于 $\|Phi⟩_(R A)$ 的密度算符 $Phi_(R A)$ 如下：
#eqn("4.224",[$ Phi_(R A) = 1 / d ∑_(i \, j = 0)^(d - 1) \| i chevron.r chevron.l j \|_R ⊗ \| i chevron.r chevron.l j \|_A . $])
。现在让我们通过量子通道 $cal(N)$ 发送 $Phi_(R A)$ 的 $A$ 系统：
#eqn("4.225",[$ ("id"_R ⊗ cal(N)_(A arrow.r B)) (Phi_(R A)) = 1 / d ∑_(i \, j = 0)^(d - 1) \| i chevron.r chevron.l j \|_R ⊗ cal(N)_(A arrow.r B) \( \| i chevron.r chevron.l j \|_A \) . $])


由此产生的状态完全表征了量子信道$cal(N)$，因为以下映射在（4.225）中的状态与（4.222）中的算符$cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A)$之间建立了对应关系：
#eqn("4.226",[$ d chevron.l i \|_R ("id"_R ⊗ cal(N)_(A arrow.r B)) (Phi_(R A)) \| j chevron.r_R = cal(N)_(A arrow.r B) (\| i chevron.r chevron.l j \|_A) . $])
 因此，我们可以通过确定将最大纠缠态的一份通过信道发送后产生的量子状态，来完全表征量子信道，并且以下条件对于任意两个量子信道相等是必要且充分的：
#eqn("4.227",[$ cal(N) = cal(M) arrow.l.r.double ("id"_R ⊗ cal(N)_(A arrow.r B)) (Phi_(R A)) = ("id"_R ⊗ cal(M)_(A arrow.r B)) (Phi_(R A)) . $])
 它等价于（4.222）中的条件。



==== 4.4.3　量子信道的串联连接



一个量子态可能经历的不仅仅是一种类型的量子演化——它当然可以经历一个量子通道，然后再经历另一个量子通道。设$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$表示第一个量子通道，$cal(M) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_C \)$表示第二个量子通道。假设$cal(N)$的 Kraus 算符是${N_k}$，$cal(M)$的 Kraus 算符是${M_k}$。定义这两个量子通道的串联$cal(M)_(B arrow.r C) compose cal(N)_(A arrow.r B)$是直接的。考虑第一个通道的输出是
#eqn("4.228",[$ cal(N)_(A arrow.r B) \( rho_A \) ≡ ∑_k N_k rho_A N_k^dagger \, $])
，对应某个输入密度算符$rho_A ∈ cal(D) \( cal(H)_A \)$。则串联通道$cal(M)_(B arrow.r C) compose cal(N)_(A arrow.r B)$的输出为
#eqn("4.229",[$ (cal(M)_(B arrow.r C) compose cal(N)_(A arrow.r B)) \( rho_A \) = ∑_k M_k cal(N)_(A arrow.r B) \( rho \) M_k^dagger = ∑_(k \, k') M_k N_(k') rho_A N_(k')^dagger M_k^dagger . $])
。显然，串联通道$cal(M)_(B arrow.r C) compose cal(N)_(A arrow.r B)$的 Kraus 算符为${M_k N_(k')}_(k \, k')$。通道的串联可以显然推广到多个通道的串联。



==== 4.4.4　量子信道的并联串联



我们也可以并行使用两个通道。也就是说，假设我们通过通道 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_C \)$ 发送系统 $A$，并通过通道 $cal(M) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_D \)$ 发送系统 $B$。进一步假设 $cal(N)_(A arrow.r C)$ 的 Kraus 算符是 ${ N_k }$，而 $cal(M)_(B arrow.r D)$ 的 Kraus 算符是 ${ M_(k') }$。那么这两个通道的并行连接等效于以下串联：
#eqn("4.230",[$ cal(N)_(A arrow.r C) ⊗ cal(M)_(B arrow.r D) = \( cal(N)_(A arrow.r C) ⊗ "id"_D \) \( "id"_A ⊗ cal(M)_(B arrow.r D) \) \, $])
 或者等价地 
#eqn("4.231",[$ cal(N)_(A arrow.r C) ⊗ cal(M)_(B arrow.r D) = \( "id"_C ⊗ cal(M)_(B arrow.r D) \) \( cal(N)_(A arrow.r C) ⊗ "id"_B \) . $])
。直观地说，如果 Alice 在进行局部操作，Bob 也在进行局部操作，他们进行操作的顺序对于确定最终输出状态并不重要。我们已经讨论过，$cal(N)_(A arrow.r C) ⊗ "id"_D$ 的一组 Kraus 算符是 ${ N_k ⊗ I_D }$，而 $"id"_A ⊗ cal(M)_(B arrow.r D)$ 的一组是 ${ I_A ⊗ M_(k') }$，因此很容易验证 $cal(N)_(A arrow.r C) ⊗ cal(M)_(B arrow.r D)$ 的一组 Kraus 算符是 ${ N_k ⊗ M_(k') }$。 因此，并行级联通道$cal(N)_(A arrow.r C) ⊗ cal(M)_(B arrow.r D)$对输入密度算符$rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$的作用如下：
#eqn("4.232",[$ \( cal(N)_(A arrow.r C) ⊗ cal(M)_(B arrow.r D) \) \( rho_(A B) \) = ∑_(k \, k') (N_k ⊗ M_(k')) \( rho_(A B) \) (N_k ⊗ M_(k'))^dagger \, $])
 通道的并行级联也显然可以推广到两个以上的通道。



==== 4.4.5　量子信道的单位映射与伴随映射



回想一下，一个线性算子 $G$ 的伴随算子 $G^dagger$ 被定义为满足以下方程组的唯一线性算子：
#eqn("4.233",[$ ⟨y \, G x⟩ = chevron.l G^dagger y \, x chevron.r \, $])
 对于所有向量 $x$ 和 $y$，并且 $⟨z \, w⟩ = ∑_i z_i^(*) w_i$ 被定义为向量 $z$ 和 $w$ 之间的内积。

作为这一思想的延伸，我们可以为算子定义一个内积：


#thmbox("定义", "4.4.5", [希尔伯特–施密特内积])[ 两个算子 $C \, D ∈ cal(L) \( cal(H) \)$ 之间的希尔伯特–施密特内积 #idxterm("希尔伯特-施密特内积") 定义如下：
#eqn("4.234",[$ ⟨C \, D⟩ ≡ "Tr"{ C^dagger D } . $])


]


这就允许我们以类似于（4.233）的方式定义线性映射$cal(N)$的#idxterm("伴随的")伴随$cal(N)^dagger$：


#thmbox("定义", "4.4.6", [伴随映射])[设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为一个线性映射。线性映射 $cal(N)$ 的伴随映射 $cal(N)^dagger : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_A \)$ 是满足以下方程组的唯一线性映射：
#eqn("4.235",[$ ⟨Y \, cal(N) \( X \)⟩ = chevron.l cal(N)^dagger \( Y \) \, X chevron.r \, $])
 对所有 $X ∈ cal(L) \( cal(H)_A \)$ 和 $Y ∈ cal(L) \( cal(H)_B \)$ 成立。 ]


另一类重要的线性映射是幺映射#idxterm("幺映射")，定义如下：


#thmbox("定义", "4.4.7", [幺映射])[ 如果一个线性映射 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 保持单位算子，即 $cal(N) \( I_A \) = I_B$，则称其为幺映射。 ]


鉴于伴随映射的概念，自然会想知道量子信道的伴随是什么，此外，它有什么解释。因此，我们现在假设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 是具有一组 Kraus 算符 ${ V_l }$ 并满足 $∑_l V_l^dagger V_l = I_A$ 的量子信道。然后我们计算 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨Y \, cal(N) \( X \)⟩$], [$= "Tr"{Y^dagger ∑_l V_l X V_l^dagger} = "Tr"{∑_l V_l^dagger Y^dagger V_l X}$], text(size: 9.2pt)[(4.236)],
  [$$], [$= "Tr"{(∑_l V_l^dagger Y V_l)^dagger X} = ⟨∑_l V_l^dagger Y V_l \, X⟩ \,$], text(size: 9.2pt)[(4.237)]
)
]
，其中第二个等式来自线性性和迹的循环性，最后一个等式来自 Hilbert–Schmidt 内积的定义。因此，任何量子信道 $cal(N)$ 的伴随 $cal(N)^dagger$ 由 
#eqn("4.238",[$ cal(N)^dagger \( Y \) = ∑_l V_l^dagger Y V_l . $])
 给出。伴随 $cal(N)^dagger$ 是完全正的，可以通过应用习题 4.4.1 来验证。此外，伴随 $cal(N)^dagger$ 是幺正的，因为 
#eqn("4.239",[$ cal(N)^dagger \( I_B \) = ∑_l V_l^dagger I_B V_l = ∑_l V_l^dagger V_l = I_A . $])
。我们将这些结果总结如下：


#thmbox("命题", "4.4.1", none)[ 量子通道 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 的伴随映射 $cal(N)^dagger : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_A \)$ 是一个完全正的、幺正映射。 ]


量子信道伴随的物理诠释是什么？它建立了量子物理学中薛定谔绘景（关注态的演化）与海森堡绘景（关注可观测量或测量算子的演化）之间的联系。为说明这一点，设 ${ Lambda_B^j }$ 为一个 POVM，$rho_A$ 为一个密度算子，$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为一个量子信道。假设我们制备态 $rho_A$，施加信道 $cal(N)$，然后执行测量 ${ Lambda_B^j }$。从该测量中获得结果 $j$ 的概率由玻恩规则给出：
#eqn("4.240",[$ p_J \( j \) = "Tr"{ Lambda_B^j cal(N) \( rho_A \) } = "Tr"{ cal(N)^dagger \( Lambda_B^j \) rho_A } \, $])
 其中第二个等式成立是因为 $cal(N)^dagger$ 是 $cal(N)$ 的伴随。后一个表达式正是对应于海森堡绘景的形式。在这里，其诠释是每个测量算子 $Lambda_B^j$ “向后演化”为 $cal(N)^dagger \( Lambda_B^j \)$，然后对态 $rho_A$ 执行测量 ${ cal(N)^dagger \( Lambda_B^j \) }$。我们应当验证集合 ${ cal(N)^dagger \( Lambda_B^j \) }$ 确实构成一个测量。注意到，鉴于伴随是一个完全正映射，每个 $cal(N)^dagger \( Lambda_B^j \)$ 都是半正定的，并且有
#eqn("4.241",[$ ∑_j cal(N)^dagger \( Lambda_B^j \) = cal(N)^dagger (∑_j Lambda_B^j) = cal(N)^dagger \( I_B \) = I_A \, $])
 其中这些等式成立是因为 $cal(N)^dagger$ 是线性且保单位的。测量 ${ cal(N)^dagger \( Lambda_B^j \) }$ 的诠释是：它对应于先施加信道 $cal(N)$ 再执行测量 ${ Lambda_B^j }$ 的物理过程，而这当然是一个有效的测量过程。



=== 4.5　量子信道的诠释



我们现在详细阐述量子信道的两种诠释，它们均与崔–克劳斯定理（定理 4.4.1）相一致。第一种是我们可以将量子信道中出现的噪声诠释为测量结果的丢失；第二种是我们可以将噪声诠释为与我们无法访问的环境之间发生酉相互作用所致。



==== 4.5.1　作为测量结果丢失的有噪演化



我们可以将量子信道产生的噪声诠释为源自测量结果的丢失（见图 4.2）。假设一个系统的态由密度算子 $rho$ 描述，随后我们用一组满足 $∑_k M_k^dagger M_k = I$ 的测量算子 ${M_k}$ 执行测量。如第 4.2 节末尾所讨论的，从该测量中获得结果 $k$ 的概率由玻恩规则给出：$p_K \( k \) = "Tr"{ M_k^dagger M_k rho }$，测量后态为 $M_k rho M_k^dagger \/ p_K \( k \)$。现在假设我们丢失了测量结果，或者等价地，其他人对该系统进行了测量但没有将测量结果告知我们。由此得到的系综描述为
#eqn("4.242",[$ {p_K \( k \) \, M_k rho M_k^dagger \/ p_K \( k \)}_k . $])
 与该系综对应的密度算子则为
#eqn("4.243",[$ ∑_k p_K \( k \) frac(M_k rho M_k^dagger, p_K \( k \)) = ∑_k M_k rho M_k^dagger . $])
 因此，我们可以将该演化写成一个量子信道 $cal(N) \( rho \)$，其中 $cal(N) \( rho \) = ∑_k M_k rho M_k^dagger$。在该演化中，测量算子扮演着克劳斯算子的角色。


#fig("4.2", [左侧的图示描绘了一个量子通道 $cal(N)_(A arrow.r B)$，它将量子系统 $A$ 转换为量子系统 $B$。这个量子通道可以通过右侧的图示进行解释，其中某第三方对输入系统进行测量，但并不告知接收方测量结果。])[#image("/figures/F01606.png", width: 100%)]




==== 4.5.2　来自酉相互作用的有噪演化



关于量子噪声，还有另一种值得考虑的视角。它与我们在第 5 章讨论等距演化时给出的视角是等价的。假设一个量子系统 $A$ 最初处于态 $rho_A$，同时存在一个处于纯态 $\| 0 chevron.r_E$ 的环境系统 $E$。因此，联合系统 $A E$ 的初始态为 $rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E .$ 假设这两个系统通过某个同时作用于系统 $A$ 和 $E$ 的酉算子 $U_(A E)$ 发生相互作用。如果在相互作用之后我们只能访问系统 $A$，那么我们通过对环境 $E$ 求偏迹来计算该系统的态 $sigma_A$：
#eqn("4.244",[$ sigma_A = "Tr"_E {U_(A E) (rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E) U_(A E)^dagger} . $])
 该演化等价于一个以 ${ B_i ≡ (I_A ⊗ chevron.l i \|_E) U_(A E) (I_A ⊗ \| 0 chevron.r_E) }_i$ 为克劳斯算子的完全正保迹映射。这一点成立，是因为我们可以关于环境的一个正交归一基 ${ \| i chevron.r_E }$ 来求偏迹：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$"Tr"_E {U_(A E) (rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E) U_(A E)^dagger}$], text(size: 9.2pt)[],
  [$$], [$= ∑_i (I_A ⊗ chevron.l i \|_E) U_(A E) (rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E) U_(A E)^dagger (I_A ⊗ \| i chevron.r_E)$], text(size: 9.2pt)[(4.245)],
  [$$], [$= ∑_i (I_A ⊗ chevron.l i \|_E) U_(A E) (I_A ⊗ \| 0 chevron.r_E) (rho_A) (I_A ⊗ chevron.l 0 \|_E) U_(A E)^dagger (I_A ⊗ \| i chevron.r_E)$], text(size: 9.2pt)[(4.246)],
  [$$], [$= ∑_i B_i rho_A B_i^dagger .$], text(size: 9.2pt)[(4.247)]
)
]
 第一个等式来自偏迹的定义 4.3.4。第二个等式成立是因为
#eqn("4.248",[$ rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E = (I_A ⊗ \| 0 chevron.r_E) (rho_A) (I_A ⊗ chevron.l 0 \|_E) . $])
 算子 ${B_i}$ 构成一组满足 $∑_i B_i^dagger B_i = I_A$ 的合法克劳斯算子，这一点由 $U_(A E)$ 的酉性和基 ${ \|i⟩_E }$ 的正交归一性得出：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_i B_i^dagger B_i$], [$= ∑_i (I_A ⊗ chevron.l 0 \|_E) U_(A E)^dagger (I_A ⊗ \| i chevron.r_E) (I_A ⊗ chevron.l i \|_E) U_(A E) (I_A ⊗ \| 0 chevron.r_E)$], text(size: 9.2pt)[(4.249)],
  [$$], [$= (I_A ⊗ chevron.l 0 \|_E) U_(A E)^dagger (I_A ⊗ ∑_i \| i chevron.r chevron.l i \|_E) U_(A E) (I_A ⊗ \| 0 chevron.r_E)$], text(size: 9.2pt)[(4.250)],
  [$$], [$= (I_A ⊗ chevron.l 0 \|_E) U_(A E)^dagger U_(A E) (I_A ⊗ \| 0 chevron.r_E)$], text(size: 9.2pt)[(4.251)],
  [$$], [$= (I_A ⊗ chevron.l 0 \|_E) I_A ⊗ I_E (I_A ⊗ \| 0 chevron.r_E)$], text(size: 9.2pt)[(4.252)],
  [$$], [$= I_A .$], text(size: 9.2pt)[(4.253)]
)
]




=== 4.6　量子信道包罗万象



在本节中，我们展示迄今为止所考虑的一切事物如何都可以被视为一个量子信道。这包括我们迄今讨论过的物理演化，此外（或许令人惊讶的是）还包括密度算子、系统的丢弃以及量子测量。从这一视角出发，人们可以说量子物理学其实只有一个基本公设：我们在该理论中考虑的一切事物都只是某种形式的量子信道。



==== 4.6.1　制备信道与附加信道



将系统 $A$ 准备在状态 $rho_A ∈ cal(D) \( cal(H)_A \)$ 是一种特定类型的量子通道，其输入希尔伯特空间 $bb(C)$ 是平凡的，而输出希尔伯特空间为 $cal(H)_A$。设 $rho_A = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_A$ 为 $rho_A$ 的谱分解。那么该通道的 Kraus 算符为 ${ N_x ≡ sqrt(p_X \( x \)) \| x chevron.r_A }$，我们可以通过计算 
#eqn("4.254",[$ ∑_x N_x^dagger N_x = ∑_x (sqrt(p_X \( x \)) chevron.l x \|_A) (sqrt(p_X \( x \)) \| x chevron.r_A) = ∑_x p_X \( x \) = 1 \, $])
 轻松验证这些是合法的 Kraus 算符，从而保证完备性关系成立，因为数字 $1$ 对于平凡希尔伯特空间 $bb(C)$ 是单位算符。考虑到数字 $1$ 也是 $cal(D) \( bb(C) \)$ 中唯一的密度算符，我们可以将此通道看作是将平凡密度算符 $1$ 映射为密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$。因此，它是一个制备通道。


#thmbox("定义", "4.6.1", [制备通道])[一个制备通道 $cal(P)_A ≡ cal(P)_(bb(C) arrow.r A)$ 将量子系统 $A$ 制备在给定状态 $rho_A ∈ cal(D) \( cal(H)_A \)$ 中。 ]


这会导致一个相关的通道，称为附加通道：


#thmbox("定义", "4.6.2", [附加信道])[ 附加信道是单位信道与制备信道的并联串联。 ]


因此，一个附加通道在状态为 $sigma_B$ 的系统 $B$ 上具有以下作用
#eqn("4.255",[$ (cal(P)_A ⊗ "id"_B) \( sigma_B \) = rho_A ⊗ sigma_B . $])
： 这种附加通道的 Kraus 算子随后是 ${ sqrt(p_X \( x \)) \| x chevron.r_A ⊗ I_B }$。



==== 4.6.2　追踪消除和丢弃通道



从某种意义上说，准备的对立面是丢弃。因此，假设我们完全丢弃一个量子系统 $A$ 的内容。执行这一操作的通道称为_trace-out通道_ $"Tr"_A$，其作用是将任意密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$ 映射为平凡密度算符 $1$。trace-out 通道的 Kraus 算符为 ${ N_x ≡ chevron.l x \|_A }$，其中 ${ \| x chevron.r_A }$ 是系统 $A$ 的某个正交归一基。这些 Kraus 算符满足完备关系，因为 
#eqn("4.256",[$ ∑_x N_x^dagger N_x = ∑_x \| x chevron.r chevron.l x \|_A = I_A . $])
。该通道与在定义 4.1.1 中给出的迹操作直接对应。

现在假设我们有两个系统 $A$ 和 $B$，并且我们只想丢弃系统 $A$。实现这一操作的通道称为_丢弃通道_，它是迹出通道 $"Tr"_A$ 和恒等通道 $"id"_B$ 的并行串联。它对密度算符 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 的作用如下：
#eqn("4.257",[$ ("Tr"_A ⊗ "id"_B) \( rho_(A B) \) = ∑_x (chevron.l x \|_A ⊗ I_B) rho_(A B) (\| x chevron.r_A ⊗ I_B) = "Tr"_A { rho_(A B) } \, $])
，其中我们取 $"Tr"_A ⊗ "id"_B$ 的克劳斯算符为 ${ chevron.l x \|_A ⊗ I_B }$。显然，该通道与定义 4.3.4 中给出的部分迹操作有直接对应关系。



==== 4.6.3　单向和等距通道



幺正演化是一种特殊类型的量子通道，其中只有一个Kraus算符$U ∈ cal(L) \( cal(H) \)$，满足$U U^dagger = U^dagger U = I_(cal(H))$。因此，幺正通道是完全正的、保持迹的和幺正的。设$rho ∈ cal(D) \( cal(H) \)$。在幺正通道$cal(U)$的作用下，该态演化为
#eqn("4.258",[$ cal(U) \( rho \) = U rho U^dagger \, $])
，其中$cal(U) \( rho \) ∈ cal(D) \( cal(H) \)$。我们今后的约定是用$cal(U)$表示幺正通道，用$U$表示幺正算符。

有一种相关的，但更一般的量子通道，称为_等距_量子#idxterm("等距通道")通道。在定义它之前，我们需要定义线性等距的概念：


#thmbox("定义", "4.6.3", [等距映射])[#idxterm("等距") 设 $cal(H)$ 和 $cal(H)'$ 为希尔伯特空间，使得 $dim \( cal(H) \) lt.eq dim \( cal(H)' \)$。一个等距映射 $V$ 是从 $cal(H)$ 到 $cal(H)'$ 的线性映射，使得 $V^dagger V = I_(cal(H))$。等价地，等距映射 $V$ 是一个线性且保持范数的算子，即对所有 $\| psi chevron.r ∈ cal(H)$ 有 $bar.v.double \| psi chevron.r bar.v.double_2 = bar.v.double V \| psi chevron.r bar.v.double_2$。 ]


等距映射是一种单元运算的推广，因为它在不同维度的空间之间映射，因此通常是矩形的，并且不需要满足 $V V^dagger = I_(cal(H)')$。相反，它满足 $V V^dagger = Pi_(cal(H)')$，其中 $Pi_(cal(H)')$ 是某种投影到 $cal(H)'$，因为 
#eqn("4.259",[$ \( V V^dagger \) \( V V^dagger \) = V \( V^dagger V \) V^dagger = V I_(cal(H)) V^dagger = V V^dagger . $])
。在后面的章节中，我们会反复使用等距映射的概念。

我们现在可以定义一个等距通道：


#thmbox("定义", "4.6.4", [等距信道])[ 如果存在一个线性等距映射 $V : cal(H) arrow.r cal(H)'$，使得  
#eqn("4.260",[$ cal(V) \( X \) = V X V^dagger \, $])
 对 $X ∈ cal(L) \( cal(H) \)$ 成立，则信道 $cal(V) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$ 是等距信道。 ]


等距通道是完全正的并且保持迹不变。此外，正如在幺正通道的情况下，有且只有一个克劳斯算符 $V$ 满足 $V^dagger V = I_(cal(H))$。



===== 4.6.3.1　反转单向和等距通道



假设我们想要逆转幺正通道$cal(U)$的作用。这很容易做到：伴随映射$cal(U)^dagger$是一个幺正通道，通过在$cal(U)$之后执行它，我们得到
#eqn("4.261",[$ \( cal(U)^dagger compose cal(U) \) \( X \) = U^dagger U X U^dagger U = X \, $])
用于$X ∈ cal(L) \( cal(H) \)$。

如果我们想要逆转一个等距通道 $cal(V)$ 的作用，我们需要更加小心。在这种情况下，伴随映射 $cal(V)^dagger$ 并不是一个通道，因为它不是保持迹的。考虑到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{ cal(V)^dagger \( Y \) }$], [$= "Tr"{ V^dagger Y V } = "Tr"{ V V^dagger Y }$], text(size: 9.2pt)[(4.262)],
  [$$], [$= "Tr"{ Pi_(cal(H)') Y } lt.eq "Tr"{ Y } \,$], text(size: 9.2pt)[(4.263)]
)
]
 对于 $Y ∈ cal(L) \( cal(H)' \)$ 并且投影 $Pi_(cal(H)') ≡ V V^dagger$。

然而，可以通过以下方式为任何等距通道构建_反转通道_ $cal(R)$$cal(V)$
#eqn("4.264",[$ cal(R) \( Y \) ≡ cal(V)^dagger \( Y \) + "Tr"{ (I_(cal(H)') - Pi_(cal(H)')) Y } sigma \, $])
 其中 $sigma ∈ cal(D) \( cal(H) \)$。可以验证映射 $cal(R)$ 是完全正的，并且它是保持迹的，因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{ cal(R) \( Y \) }$], [$= "Tr"{ [cal(V)^dagger \( Y \) + "Tr"{ (I_(cal(H)') - Pi_(cal(H)')) Y } sigma] }$], text(size: 9.2pt)[(4.265)],
  [$$], [$= "Tr"{ cal(V)^dagger \( Y \) } + "Tr"{ (I_(cal(H)') - Pi_(cal(H)')) Y } "Tr"{ sigma }$], text(size: 9.2pt)[(4.266)],
  [$$], [$= "Tr"{ Pi_(cal(H)') Y } + "Tr"{ (I_(cal(H)') - Pi_(cal(H)')) Y }$], text(size: 9.2pt)[(4.267)],
  [$$], [$= "Tr"{ Y } .$], text(size: 9.2pt)[(4.268)]
)
]
。此外，它完美地逆转了等距通道 $cal(V)$ 的作用，因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\( cal(R) compose cal(V) \) \( X \)$], [$= cal(V)^dagger \( cal(V) \( X \) \) + "Tr"{ (I_(cal(H)') - Pi_(cal(H)')) cal(V) \( X \) } sigma$], text(size: 9.2pt)[(4.269)],
  [$$], [$= V^dagger V X V^dagger V + "Tr"{ (I_(cal(H)') - V V^dagger) V X V^dagger } sigma$], text(size: 9.2pt)[(4.270)],
  [$$], [$= X + ["Tr"{ V X V^dagger } - "Tr"{ V V^dagger V X V^dagger }] sigma$], text(size: 9.2pt)[(4.271)],
  [$$], [$= X + ["Tr"{ V^dagger V X } - "Tr"{ V^dagger V V^dagger V X }] sigma$], text(size: 9.2pt)[(4.272)],
  [$$], [$= X + ["Tr"{ X } - "Tr"{ X }] sigma$], text(size: 9.2pt)[(4.273)],
  [$$], [$= X \,$], text(size: 9.2pt)[(4.274)]
)
]
 对 $X ∈ cal(L) \( cal(H) \)$。



==== 4.6.4　经典到经典通道



自然地可以预期，经典信道是量子信道的特殊#idxterm("经典到经典信道")情况，实际上确实如此。要理解这一点，固定一个输入概率分布$p_X \( x \)$和一个经典信道$p_(Y \| X) \( y \| x \)$。固定一个对应输入字母的正交归一基${ \| x chevron.r }$和一个对应输出字母的正交归一基${ \| y chevron.r }$。然后我们可以将输入概率分布$p_X \( x \)$编码为如下形式的密度算符$rho$：
#eqn("4.275",[$ rho = ∑_x p_X \( x \) \| x chevron.r chevron.l x \| . $])
 令$cal(N)$是具有如下Kraus算符的量子信道
#eqn("4.276",[$ {sqrt(p_(Y \| X) \( y \| x \)) \| y chevron.r chevron.l x \|}_(x \, y) . $])
（这些是合法的Kraus算符的事实直接来源于$p_(Y \| X) \( y \| x \)$是条件概率分布。）量子信道对输入$rho$的作用如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(N) \( rho \)$], [$= ∑_(x \, y) sqrt(p_(Y \| X) \( y \| x \)) \| y chevron.r chevron.l x \| (∑_(x') p_X \( x' \) \| x' chevron.r chevron.l x' \|) sqrt(p_(Y \| X) \( y \| x \)) \| x chevron.r chevron.l y \|$], text(size: 9.2pt)[(4.277)],
  [$$], [$= ∑_(x \, y \, x') p_(Y \| X) \( y \| x \) p_X \( x' \) lr(|⟨x' \| x⟩|)^2 \| y chevron.r chevron.l y \|$], text(size: 9.2pt)[(4.278)],
  [$$], [$= ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| y chevron.r chevron.l y \|$], text(size: 9.2pt)[(4.279)],
  [$$], [$= ∑_y (∑_x p_(Y \| X) \( y \| x \) p_X \( x \)) \| y chevron.r chevron.l y \| .$], text(size: 9.2pt)[(4.280)]
)
]
 因此，这种演化与一个嘈杂的经典信道 $p_(Y \| X) \( y \| x \)$ 对一个概率分布 $p_X \( x \)$ 所施加的作用相同，它将其在输出端带到 
#eqn("4.281",[$ p_Y \( y \) = ∑_x p_(Y \| X) \( y \| x \) p_X \( x \) $])
。

由于无噪声经典信道具有$p_(Y \| X) \( y \| x \) = delta_(x \, y)$，我们得到以下定义：


#thmbox("定义", "4.6.5", [无噪声经典信道])[ 设 ${ \| x chevron.r }$ 为希尔伯特空间 $cal(H)$ 的一个正交归一基。一个无噪声经典信道在密度算符 $rho ∈ cal(D) \( cal(H) \)$ 上的作用如下： 
#eqn("4.282",[$ rho arrow.r ∑_x \| x chevron.r chevron.l x \| rho \| x chevron.r chevron.l x \| . $])
 也就是说，当以基 ${ \| x chevron.r }$ 表示为矩阵时，它会去掉 $rho$ 的非对角元。 ]




==== 4.6.5　经典到量子通道




#fig("4.3", [该图说明了经典-量子信道的内部工作原理。它首先在某个基底 ${\| k chevron.r}$ 上测量输入态，并根据测量结果输出量子态 $sigma_k$。])[#image("/figures/F01607.png", width: 100%)]
经典到量子通道，或简称经典–量子通道，是将经典系统转化为量子系统的通道。因此，它们比经典到经典通道和制备通道更进一步。更一般地说，它们使给定的量子系统变为经典系统，然后制备一个量子态，如下面的定义所讨论的那样：


#thmbox("定义", "4.6.6", [经典–量子信道])[ 经典–量子信道首先在特定的正交归一基下测量输入态，并根据测量结果输出密度算符。给定一个正交归一基 ${ \| k chevron.r_A }$ 和一组态 ${ sigma_B^k }$，每个态属于 $cal(D) \( cal(H)_B \)$，经典–量子信道对输入密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$ 的作用如下：
#eqn("4.283",[$ rho_A arrow.r ∑_k chevron.l k \|_A rho_A \| k chevron.r_A sigma_B^k . $])


]


让我们使用上述定义来看这如何发生。经典-量子通道首先在基 ${\| k chevron.r_A}$ 下测量输入态 $rho_A$。给定测量结果为 $k$，测量后的态为 
#eqn("4.284",[$ frac(\| k chevron.r chevron.l k \| rho_A \| k chevron.r chevron.l k \|, chevron.l k \| rho_A \| k chevron.r) . $])
。通道随后将密度算符 $sigma_B^k$ 与测量后的态 $med k$ 关联：
#eqn("4.285",[$ frac(\| k chevron.r chevron.l k \| rho_A \| k chevron.r chevron.l k \|, chevron.l k \| rho_A \| k chevron.r) ⊗ sigma_B^k . $])
。这一操作导致一个集合：
#eqn("4.286",[$ {chevron.l k \| rho_A \| k chevron.r \, frac(\| k chevron.r chevron.l k \| rho_A \| k chevron.r chevron.l k \|, chevron.l k \| rho_A \| k chevron.r) ⊗ sigma_B^k} \, $])
，而该集合的密度算符为 
#eqn("4.287",[$ ∑_k chevron.l k \| rho_A \| k chevron.r frac(\| k chevron.r chevron.l k \| rho_A \| k chevron.r chevron.l k \|, chevron.l k \| rho_A \| k chevron.r) ⊗ sigma_B^k = ∑_k \| k chevron.r chevron.l k \| rho_A \| k chevron.r chevron.l k \| ⊗ sigma_B^k . $])
。通道随后仅输出右边的系统（迹掉第一个系统），因此得到的通道如公式（4.283）所示。


#exer("4.6.1")[ 什么是经典-量子信道的Kraus算子集？ ]




==== 4.6.6　量子到经典通道（测量通道）



量子到经典，简称量子–经典通道，#idxterm("量子到经典通道")#idxterm("测量通道")在某种意义上是经典–量子通道的相反。它们将量子系统转化为经典系统，因此， 它们与测量直接对应。因此，有时它们被称为测量通道。它们还代表了一种不同于经典-量子通道的经典通道的泛化方式。


#thmbox("定义", "4.6.7", [量子-经典通道])[设 ${ \| x chevron.r_X }$ 为希尔伯特空间 $cal(H)_X$ 的一个标准正交基，并设 ${ Lambda_A^x }$ 为作用于系统 $A$ 的 POVM。量子-经典通道对输入密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$ 的作用如下：
#eqn("4.288",[$ rho_A arrow.r ∑_x "Tr"{ Lambda_A^x rho_A } \| x chevron.r chevron.l x \|_X . $])


]


我们应该通过确定其克劳斯算符来验证这确实是一个量子通道。考虑到迹运算可以写成 $"Tr"{ dot.op } = ∑_j chevron.l j \|_A dot.op \| j chevron.r_A$，其中 ${ \| j chevron.r_A }$ 是 $cal(H)_A$ 的某个正交归一基。然后我们可以将（4.288）重写为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_x "Tr"{ Lambda_A^x rho_A } \| x chevron.r chevron.l x \|_X$], [$= ∑_x "Tr"{sqrt(Lambda_A^x) rho_A sqrt(Lambda_A^x)} \| x chevron.r chevron.l x \|_X$], text(size: 9.2pt)[(4.289)],
  [$$], [$= ∑_(x \, j) chevron.l j \|_A sqrt(Lambda_A^x) rho_A sqrt(Lambda_A^x) \| j chevron.r_A \| x chevron.r chevron.l x \|_X$], text(size: 9.2pt)[(4.290)],
  [$$], [$= ∑_(x \, j) \| x chevron.r_X chevron.l j \|_A sqrt(Lambda_A^x) rho_A sqrt(Lambda_A^x) \| j chevron.r_A chevron.l x \|_X .$], text(size: 9.2pt)[(4.291)]
)
]
。 因此这一发展表明，（4.288）中通道的一组克劳斯算符为 ${ N_(x \, j) ≡ \| x chevron.r_X chevron.l j \|_A sqrt(Lambda_A^x) }$。让我们验证它们的完备性关系：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_(x \, j) N_(x \, j)^dagger N_(x \, j)$], [$= ∑_(x \, j) sqrt(Lambda_A^x) \| j chevron.r_A chevron.l x \|_X \| x chevron.r_X chevron.l j \|_A sqrt(Lambda_A^x)$], text(size: 9.2pt)[(4.292)],
  [$$], [$= ∑_(x \, j) sqrt(Lambda_A^x) \| j chevron.r_A chevron.l j \|_A sqrt(Lambda_A^x)$], text(size: 9.2pt)[(4.293)],
  [$$], [$= ∑_x Lambda_A^x = I_A \,$], text(size: 9.2pt)[(4.294)]
)
]
，最后一个等号成立是因为 ${ Lambda_A^x }$ 是一个POVM。



==== 4.6.7　纠缠破坏信道

 #idxterm("纠缠破坏信道")一类重要的信道是纠缠破坏信道集合，#idxterm("纠缠破坏信道")我们将看到，量子-经典信道和经典-量子信道都是它们的特殊情况。


#thmbox("定义", "4.6.8", [纠缠破坏信道])[ 一个#idxterm("纠缠破坏信道")纠缠破坏信道$cal(N)^("EB") : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$被定义为具有以下性质的信道$"id"_R ⊗ cal(N)_(A arrow.r B)^("EB")$：该信道对任何 将状态 $rho_(R A)$ 转化为可分离状态，其中 $R$ 是任意大小的参考系统。 ]


幸运的是，我们不需要对所有可能的 $rho_(R A)$ 检查这个性质。实际上，只需检查 $("id"_R ⊗ cal(N)_(A arrow.r B)^("EB")) \( Phi_(R A) \)$ 是否为可分状态，其中 $Phi_(R A)$ 是最大纠缠状态，如（3.232）中所定义。


#exer("4.6.2")[ 证明：若 $("id"_R ⊗ cal(N)_(A arrow.r B)) \( Phi_(R A) \)$ 是可分态，其中 $Phi_(R A)$ 为最大纠缠态，则量子信道 $cal(N)_(A arrow.r B)$ 是#idxterm("纠缠破坏信道")纠缠破坏的。（提示：你可以使用与求解习题 4.4.1 时相类似的技巧。或者，你也可以查看下文定理 4.6.1 的证明。） ]



#exer("4.6.3")[ 证明经典–量子信道和量子–经典信道都是#idxterm("纠缠破坏信道")纠缠破坏的——即如果我们将两体态 $rho_(R A)$ 的 $A$ 系统输入到这两类信道中的任意一个，则在系统 $R B$ 上得到的态是可分的。 ]


我们可以利用纠缠破坏信道的定义，证明一个关于它的更一般的结构定理。


#thmbox("定理", "4.6.1", none)[ 一个信道是#idxterm("纠缠破坏信道")纠缠破坏的，当且仅当它具有一个由秩为一的克劳斯算子组成的克劳斯表示。 ]



#proofblock[我们首先证明该定理的“如果”部分。假设量子信道 $cal(N)_(A arrow.r B)$ 的克劳斯算子为
#eqn("4.295",[$ { N_z ≡ \| xi_z chevron.r_B chevron.l phi_z \|_A } . $])
 不失一般性，只需对相应的 $\| phi_z chevron.r_A$ 进行重新缩放，我们就可以取每个 $\| xi_z chevron.r_B$ 为单位向量。为使该集合构成一组合法的克劳斯算子，应满足以下条件
#eqn("4.296",[$ I_A = ∑_z N_z^dagger N_z = ∑_z \| phi_z chevron.r_A chevron.l xi_z \|_B \| xi_z chevron.r_B chevron.l phi_z \|_A = ∑_z \| phi_z chevron.r chevron.l phi_z \|_A . $])
 现在考虑当这样一个信道作用于一般两体态 $rho_(R A) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 的其中一个子系统时的情形：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\( "id"_R ⊗ cal(N)_(A arrow.r B) \) \( rho_(R A) \)$], [$= ∑_z (I_R ⊗ \| xi_z chevron.r_B chevron.l phi_z \|_A) rho_(R A) (I_R ⊗ \| phi_z chevron.r_A chevron.l xi_z \|_B)$], text(size: 9.2pt)[(4.297)],
  [$$], [$= ∑_z "Tr"_A { \| phi_z chevron.r chevron.l phi_z \|_A rho_(R A) } ⊗ \| xi_z chevron.r chevron.l xi_z \|_B$], text(size: 9.2pt)[(4.298)],
  [$$], [$= ∑_z p_Z \( z \) rho_R^z ⊗ \| xi_z chevron.r chevron.l xi_z \|_B \,$], text(size: 9.2pt)[(4.299)]
)
]
 其中在最后一行中，我们根据 $p_Z \( z \) = "Tr"{ \| phi_z chevron.r chevron.l phi_z \|_A rho_(R A) }$ 定义了态 $rho_R^z ≡ "Tr"_A { \| phi_z chevron.r chevron.l phi_z \|_A rho_(R A) } \/ p_Z \( z \)$ 和概率分布 $p_Z$（$p_Z$ 是一个概率分布这一事实由（4.296）得出）。现在注意，上面最后一行的密度算子是可分的。由于 $rho_(R A)$ 是任意的，因此定理的“如果”部分得证。

现在我们证明“仅当”部分。考虑#idxterm("纠缠破坏信道")纠缠破坏信道 $cal(N)^("EB")$ 作用于最大纠缠态 $Phi_(R A)$ 的其中一个子系统时的输出如下：
#eqn("4.300",[$ ("id"_R ⊗ cal(N)_(A arrow.r B)^("EB")) \( Phi_(R A) \) = ∑_z p_Z \( z \) \| phi.alt_z chevron.r chevron.l phi.alt_z \|_R ⊗ \| psi_z chevron.r chevron.l psi_z \|_B \, $])
 其中 $p_Z$ 是概率分布，${ \| phi.alt_z chevron.r_R }$ 和 ${ \| psi_z chevron.r_B }$ 是纯态集合。这是因为信道的输出是一个可分态（该信道“破坏”了纠缠），而且总是可以找到该可分态的纯态表示（见习题 4.3.3）。现在考虑构造一个具有如下秩为一的克劳斯算子的量子信道 $cal(M)$：
#eqn("4.301",[$ N_z ≡ {sqrt(d p_Z \( z \)) \| psi_z chevron.r_B chevron.l phi.alt_z^(*) \|_A}_z \, $])
 其中 $d$ 是最大纠缠态 $Phi_(R A)$ 的施密特秩，而 $\| phi.alt_z^(*) chevron.r_A$ 是态 $\| phi.alt_z chevron.r_A$ 的所有元素相对于由 $Phi_(R A)$ 定义的基取复共轭后的态。我们首先应该通过检验 $∑_z N_z^dagger N_z = I_A$ 来验证这些克劳斯算子构成一个有效的信道：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_z N_z^dagger N_z$], [$= ∑_z d p_Z \( z \) \| phi.alt_z^(*) chevron.r_A ⟨psi_z \| psi_z⟩_B chevron.l phi.alt_z^(*) \|_A$], text(size: 9.2pt)[(4.302)],
  [$$], [$= d ∑_z p_Z \( z \) \| phi.alt_z^(*) chevron.r chevron.l phi.alt_z^(*) \|_A .$], text(size: 9.2pt)[(4.303)]
)
]
 注意到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_B {("id"_R ⊗ cal(N)_(A arrow.r B)^("EB")) \( Phi_(R A) \)}$], [$= pi_R$], text(size: 9.2pt)[(4.304)],
  [$$], [$= "Tr"_B {∑_z p_Z \( z \) \| phi.alt_z chevron.r chevron.l phi.alt_z \|_R ⊗ \| psi_z chevron.r chevron.l psi_z \|_B}$], text(size: 9.2pt)[(4.305)],
  [$$], [$= ∑_z p_Z \( z \) \| phi.alt_z chevron.r chevron.l phi.alt_z \|_R \,$], text(size: 9.2pt)[(4.306)]
)
]
 其中 $pi_R$ 是最大混合态。因此，$cal(M)$ 是一个有效的量子信道，因为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$d ∑_z p_Z \( z \) \| phi.alt_z chevron.r chevron.l phi.alt_z \|_R$], [$= d pi_R = I_R = (I_A)^(*)$], text(size: 9.2pt)[(4.307)],
  [$$], [$= d ∑_z p_Z \( z \) \| phi.alt_z^(*) chevron.r chevron.l phi.alt_z^(*) \|_A = ∑_z N_z^dagger N_z .$], text(size: 9.2pt)[(4.308)]
)
]
 现在让我们考虑信道 $med cal(M)$ 在最大纠缠态上的作用：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$("id"_R ⊗ cal(M)_(A arrow.r B)) \( Phi_(R A) \)$], text(size: 9.2pt)[(4.309)],
  [$$], [$= 1 / d ∑_(z \, i \, j) \| i chevron.r chevron.l j \|_R ⊗ sqrt(d p_Z \( z \)) \| psi_z chevron.r_B chevron.l phi.alt_z^(*) \|_A \| i chevron.r chevron.l j \|_A \| phi.alt_z^(*) chevron.r_A chevron.l psi_z \|_B sqrt(d p_Z \( z \))$], text(size: 9.2pt)[(4.310)],
  [$$], [$= ∑_(z \, i \, j) p_Z \( z \) \| i chevron.r chevron.l j \|_R ⊗ ⟨phi.alt_z^(*) \| i⟩ ⟨j \| phi.alt_z^(*)⟩ \| psi_z chevron.r chevron.l psi_z \|_B$], text(size: 9.2pt)[(4.311)],
  [$$], [$= ∑_(z \, i \, j) p_Z \( z \) \| i chevron.r ⟨j \| phi.alt_z^(*)⟩ ⟨phi.alt_z^(*) \| i⟩ chevron.l j \|_R ⊗ \| psi_z chevron.r chevron.l psi_z \|_B$], text(size: 9.2pt)[(4.312)],
  [$$], [$= ∑_z p_Z \( z \) \| phi.alt_z chevron.r chevron.l phi.alt_z \|_R ⊗ \| psi_z chevron.r chevron.l psi_z \|_B .$], text(size: 9.2pt)[(4.313)]
)
]
 最后一个等式来自将 $∑_(i \, j) \|i⟩ chevron.l j \| dot.op \| i chevron.r chevron.l j \|$ 识别为（相对于由 $Phi_(R A)$ 给出的基的）转置操作，并注意到对于厄米算子 $\| phi.alt_z chevron.r chevron.l phi.alt_z \|$，转置等价于复共轭。最后，由于 $cal(N)_(A arrow.r B)^("EB")$ 和 $cal(M)_(A arrow.r B)$ 在最大纠缠态上的作用相同，我们可以得出这两个信道相等的结论（见第 4.4.2 节）。因此，$cal(M)$ 是该信道的一个由秩为一的克劳斯算子组成的表示。 ]


上述定理的证明引出以下重要推论：


#thmbox("推论", "4.6.1", none)[ 一个#idxterm("纠缠破坏信道")纠缠破坏信道 $cal(N)_(A arrow.r B)^("EB")$ 是一个量子–经典信道 $cal(M)_(A arrow.r Z)$ 与一个经典–量子信道 $cal(P)_(Z arrow.r B)$ 的串联，即 $cal(N)_(A arrow.r B)^("EB") = cal(P)_(Z arrow.r B) compose cal(M)_(A arrow.r Z)$。也就是说，每个纠缠破坏信道都可以写成先测量后制备的形式。 ]



#proofblock[由上述定理，我们可以将纠缠破坏信道 $cal(N)_(A arrow.r B)^("EB")$ 的克劳斯算子取为（4.295）中的形式，其中 ${ \| xi_z chevron.r_B }$ 是一组单位向量，且 ${ \| phi_z chevron.r_A }$ 满足（4.296）。设 ${ \| z chevron.r_Z }$ 是希尔伯特空间 $cal(H)_Z$ 的一组正交归一基。然后取量子–经典信道 $cal(M)_(A arrow.r Z)$ 为
#eqn("4.314",[$ cal(M)_(A arrow.r Z) \( rho_A \) = ∑_z "Tr"{ \| phi_z chevron.r chevron.l phi_z \|_A rho_A } \| z chevron.r chevron.l z \|_Z $])
 并取经典–量子信道 $cal(P)_(Z arrow.r B)$ 为
#eqn("4.315",[$ cal(P)_(Z arrow.r B) \( sigma_Z \) = ∑_z chevron.l z \| sigma_Z \| z chevron.r_Z \| xi_z chevron.r chevron.l xi_z \|_B . $])
 于是可以验证 $cal(N)_(A arrow.r B)^("EB") = cal(P)_(Z arrow.r B) compose cal(M)_(A arrow.r Z)$。 ]




==== 4.6.8　量子仪器



用克劳斯算子描述的量子信道给出了量子态所能经历的最一般的演化。对于另一类场景，我们可能希望将这一定义稍作特化。假设我们想要确定输入为一个量子系统、输出同时包含一个量子系统和一个经典系统的最一般演化。这样的场景可能出现在如下情形中：Alice 试图同时传输经典信息和量子信息，而 Bob 利用一个量子仪器来解码这两类信息。_量子仪器_给出了具有这种混合输出的演化。


#thmbox("定义", "4.6.9", [迹不增映射])[线性映射 $cal(M)$ 是迹不增的，如果 $"Tr"{ cal(M) \( X \) } lt.eq "Tr"{ X }$ 对所有半正定 $X ∈ cal(L) \( cal(H) \)$ 成立，其中 $cal(H)$ 是希尔伯特空间。 ]



#thmbox("定义", "4.6.10", [量子仪器])[量子仪器由一族完全正、迹不增映射 ${ cal(E)_j }$ 组成，使得求和映射 $∑_j cal(E)_j$ 是保迹的。设 ${ \| j chevron.r }$ 为希尔伯特空间 $cal(H)_J$ 的一组正交归一基。量子仪器作用在密度算子 $rho ∈ cal(D) \( cal(H) \)$ 上的结果是如下量子信道，它同时具有量子输出与经典输出：
#eqn("4.316",[$ rho arrow.r ∑_j cal(E)_j \( rho \) ⊗ \| j chevron.r chevron.l j \|_J . $])


]


下面我们来看看这一定义是如何产生的。回忆一下，如（4.243）所示，我们可以将有噪量子信道视为遗忘了测量结果所产生的演化。现在假设某个第三方执行了一个具有两个结果 $j$ 和 $k$ 的测量，但不让我们获知测量结果 $j$。设这个双结果测量的测量算子为 ${M_(j \, k)}_(j \, k)$。我们首先假设第三方对一个密度算子为 $rho$ 的量子系统执行该测量，并把两个测量结果都告诉我们。这种情形下的测量后态为
#eqn("4.317",[$ frac(M_(j \, k) rho M_(j \, k)^dagger, p_(J \, K) \( j \, k \)) \, $])
 其中结果 $j$ 和 $k$ 的联合分布为
#eqn("4.318",[$ p_(J \, K) \( j \, k \) = "Tr"{ M_(j \, k)^dagger M_(j \, k) rho } . $])
 我们可以根据全概率公式计算边缘分布 $p_J \( j \)$ 和 $p_K \( k \)$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_J \( j \)$], [$= ∑_k p_(J \, K) \( j \, k \) = ∑_k "Tr"{ M_(j \, k)^dagger M_(j \, k) rho } \,$], text(size: 9.2pt)[(4.319)],
  [$p_K \( k \)$], [$= ∑_j p_(J \, K) \( j \, k \) = ∑_j "Tr"{ M_(j \, k)^dagger M_(j \, k) rho } .$], text(size: 9.2pt)[(4.320)]
)
]
 假设测量装置还将这两个经典结果存入经典寄存器 $J$ 和 $K$ 中，于是测量后态为
#eqn("4.321",[$ frac(M_(j \, k) rho M_(j \, k)^dagger, p_(J \, K) \( j \, k \)) ⊗ \| j chevron.r chevron.l j \|_J ⊗ \| k chevron.r chevron.l k \|_K \, $])
 其中集合 ${\| j chevron.r}$ 和 ${\| k chevron.r}$ 分别构成正交归一基。这样的操作在物理上是可行的，而且我们可以在之后的某个时刻通过对寄存器 $J$ 和 $K$ 执行完全投影测量来取回这些经典信息。如果我们想要确定整体量子演化的克劳斯映射，只需对所有测量结果 $j$ 和 $k$ 取期望即可：
#eqmulti("4.322",[$ ∑_(j \, k) p_(J \, K) \( j \, k \) (frac(M_(j \, k) rho M_(j \, k)^dagger, p_(J \, K) \( j \, k \))) ⊗ \| j chevron.r chevron.l j \|_J ⊗ \| k chevron.r chevron.l k \|_K\
= ∑_(j \, k) M_(j \, k) rho M_(j \, k)^dagger ⊗ \| j chevron.r chevron.l j \|_J ⊗ \| k chevron.r chevron.l k \|_K . $])
 现在假设我们无法获取测量结果 $k$。这种无法获取等价于无法访问经典寄存器 $K$。为了确定所得到的态，我们应当对经典寄存器 $K$ 求偏迹。于是我们的映射变为
#eqn("4.323",[$ ∑_(j \, k) M_(j \, k) rho M_(j \, k)^dagger ⊗ \| j chevron.r chevron.l j \|_J . $])
 上述映射对应于一个#idxterm("量子仪器")量子仪器，是一种同时产生量子输出与经典输出的一般有噪量子演化。图 4.4 描绘了一个量子仪器。
#fig("4.4", [左图说明了一个量子工具，一个产生量子输出和经典输出的一般噪声演化。右图说明了量子工具的内部工作机制，显示它是由于只能部分获取测量结果而产生的。])[#image("/figures/F01608.png", width: 100%)]


我们可以将上述映射更明确地重写如下：
#eqn("4.324",[$ ∑_j (∑_k M_(j \, k) rho M_(j \, k)^dagger) ⊗ \| j chevron.r chevron.l j \|_J = ∑_j cal(E)_j \( rho \) ⊗ \| j chevron.r chevron.l j \|_J \, $])
 其中我们定义
#eqn("4.325",[$ cal(E)_j \( rho \) ≡ ∑_k M_(j \, k) rho M_(j \, k)^dagger . $])
 由于 $"Tr"{cal(E)_j \( rho \)} lt.eq 1$，每个依赖于 $j$ 的映射 $cal(E)_j \( rho \)$ 都是完全正、迹不增映射。事实上，通过考察 $cal(E)_j \( rho \)$ 的定义并与（4.319）比较，可得
#eqn("4.326",[$ "Tr"{cal(E)_j \( rho \)} = p_J \( j \) . $])
 值得注意的是，概率 $p_J \( j \)$ 依赖于输入到该仪器中的密度算子 $rho$。我们可以通过对经典寄存器 $J$ 求偏迹来确定该仪器的量子输出。由此得到的量子输出为
#eqn("4.327",[$ "Tr"_J {∑_j cal(E)_j \( rho \) ⊗ \| j chevron.r chevron.l j \|_J} = ∑_j cal(E)_j \( rho \) . $])
 上述“求和映射”是一个保迹映射，因为
#eqn("4.328",[$ "Tr"{∑_j cal(E)_j \( rho \)} = ∑_j "Tr"{cal(E)_j \( rho \)} = ∑_j p_J \( j \) = 1 \, $])
 其中最后一个等式成立是因为边缘概率 $p_J \( j \)$ 之和为一。以上所述是量子仪器最显著的特征。当我们需要一个同时输出经典系统和量子系统的装置时，就会利用这种类型的演化。

需要强调的是，量子仪器比对量子态施加 CPTP 映射的混合更具一般性。假设我们对量子态 $rho$ 施加按分布 $p_J \( j \)$ 选取的 CPTP 映射的混合 ${cal(N)_j}$。由此得到的期望态如下：
#eqn("4.329",[$ ∑_j p_J \( j \) \| j chevron.r chevron.l j \|_J ⊗ cal(N)_j \( rho \) . $])
 这里的概率 $p_J \( j \)$ 与输入到 CPTP 映射混合中的态 $rho$ 无关，但对于量子仪器而言通常并非如此。在量子仪器中，概率 $p_J \( j \)$ 可以依赖于输入的态 $rho$——因此将这些概率写作 $p_J \( j \| rho \)$ 可能更有益，因为其中隐含着以输入到仪器的态为条件。



=== 4.7　量子信道的例子



本节讨论本书将要考察的一些最重要的量子信道的例子。在全书各处，我们都将考察这些不同信道的信息承载能力。它们将为量子香农理论提供一些有用的、“实践性的”洞见。



==== 4.7.1　来自随机酉变换的有噪演化



也许量子信道最简单的例子就是量子比特翻转信道，它对量子比特密度算子 $rho$ 的作用如下：
#eqn("4.330",[$ p X rho X^dagger + \( 1 - p \) rho . $])
 上述密度算子比原来的密度算子更“混合”，我们将在第 10 章研究熵时使这一陈述更加精确。演化 $rho arrow.r p X rho X^dagger + \( 1 - p \) rho$ 显然是一个合法的量子信道。这里的克劳斯算子是 ${ sqrt(p) X \, sqrt(1 - p) I }$，它们显然满足完备性关系。

上述讨论的一个推广是考虑某个酉算子系综（随机酉变换）${p \( k \) \, U_k}$，将其作用在密度算子 $rho$ 上，从而得到如下输出密度算子：
#eqn("4.331",[$ ∑_k p \( k \) U_k rho U_k^dagger . $])




==== 4.7.2　退相位信道



我们已经在第 4.7.1 节给出了噪声量子比特翻转信道的例子。另一个重要的例子是在共轭基中的比特翻转，或者等价地，	_相位翻转信道_。该信道对任意给定的密度算符的作用如下：
#eqn("4.332",[$ rho arrow.r \( 1 - p \) rho + p Z rho Z . $])
 它也被称为#idxterm("相位消相干信道")	_去相干信道_。

对于$p = 1 \/ 2$，去相干信道对给定量子态的作用等价于在计算基上测量量子比特并忘记测量结果。我们通过一个例子来更加清楚地说明这个想法。首先，假设我们有一个量子比特
#eqn("4.333",[$ \| psi chevron.r = alpha \| 0 chevron.r + beta \| 1 chevron.r \, $])
，并在计算基上对其进行测量。然后根据量子理论的公设，量子比特以概率$lr(|alpha|)^2$变为$\| 0 chevron.r$，以概率$lr(|beta|)^2$变为$\| 1 chevron.r$。假设我们忘记了测量结果，或者换句话说，无法获得它。那么我们对量子比特的最佳描述是以下集合：
#eqn("4.334",[$ {{lr(|alpha|)^2 \, \| 0 chevron.r} \, {lr(|beta|)^2 \, \| 1 chevron.r}} . $])
。该集合的密度算符为
#eqn("4.335",[$ lr(|alpha|)^2 \| 0 chevron.r chevron.l 0 \| + lr(|beta|)^2 \| 1 chevron.r chevron.l 1 \| . $])
。

现在让我们检查去相干通道是否表现得和上面的遗忘测量相同。我们可以将量子比特视为一个集合${1 \, \| psi chevron.r}$，即状态确定为$\| psi chevron.r$。该集合的密度算符为$rho$，其中
#eqn("4.336",[$ rho = lr(|alpha|)^2 \| 0 chevron.r chevron.l 0 \| + alpha beta^(*) \| 0 chevron.r chevron.l 1 \| + alpha^(*) beta \| 1 chevron.r chevron.l 0 \| + lr(|beta|)^2 \| 1 chevron.r chevron.l 1 \| . $])
 如果我们对密度算符$rho$施加带有$p = 1 \/ 2$的去相干通道，那么它以概率$1 \/ 2$保持该密度算符，并以概率$1 \/ 2$对量子比特进行相位翻转：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / 2 rho + 1 / 2 Z rho Z$], text(size: 9.2pt)[],
  [$$], [$= 1 / 2 (lr(|alpha|)^2 \| 0 chevron.r chevron.l 0 \| + alpha beta^(*) \| 0 chevron.r chevron.l 1 \| + alpha^(*) beta \| 1 chevron.r chevron.l 0 \| + lr(|beta|)^2 \| 1 chevron.r chevron.l 1 \|) +$], text(size: 9.2pt)[],
  [$$], [$1 / 2 (lr(|alpha|)^2 \| 0 chevron.r chevron.l 0 \| - alpha beta^(*) \| 0 chevron.r chevron.l 1 \| - alpha^(*) beta \| 1 chevron.r chevron.l 0 \| + lr(|beta|)^2 \| 1 chevron.r chevron.l 1 \|)$], text(size: 9.2pt)[(4.337)],
  [$$], [$= lr(|alpha|)^2 \| 0 chevron.r chevron.l 0 \| + lr(|beta|)^2 \| 1 chevron.r chevron.l 1 \| .$], text(size: 9.2pt)[(4.338)]
)
]
 去相干通道在以计算基表示时会消除密度算符的非对角项。所得的密度算符描述与我们在遗忘测量中找到的相同。它也等价于定义 4.6.5 中给出的经典通道。


#exer("4.7.1")[ 验证去相干通道对布洛赫向量的作用是
#eqmulti("4.339",[$ 1 / 2 (I + r_x X + r_y Y + r_z Z) arrow.r\
1 / 2 (I + \( 1 - 2 p \) r_x X + \( 1 - 2 p \) r_y Y + r_z Z) \, $])
， 使得该通道保留布洛赫向量在$Z$方向上的任何分量， 同时缩小在$X$或$Y$方向上的任何分量。 ]




==== 4.7.3　Pauli Channels



保利通道#idxterm("Pauli 通道")是上述去相干通道和比特翻转通道的推广。它只是根据概率分布随机应用一个保利算符。单量子比特保利通道的映射是
#eqn("4.340",[$ rho arrow.r ∑_(i \, j = 0)^1 p \( i \, j \) Z^i X^j rho X^j Z^i . $])
。将该通道推广到多维量子态（qudit）是直接的。我们只需将保利算符替换为海森堡–韦伊尔（Heisenberg–Weyl）算符。保利多维量子态通道是
#eqn("4.341",[$ rho arrow.r ∑_(i \, j = 0)^(d - 1) p \( i \, j \) Z \( i \) X \( j \) rho X^dagger \( j \) Z^dagger \( i \) . $])
。这些通道在量子密钥分发的研究中非常突出。


#exer("4.7.2")[ 我们可以将泡利信道写为
#eqn("4.342",[$ rho arrow.r p_I rho + p_X X rho X + p_Y Y rho Y + p_Z Z rho Z . $])
 验证泡利信道对布洛赫向量的作用是
#eqmulti("4.343",[$ (r_x \, r_y \, r_z) arrow.r\
((p_I + p_X - p_Y - p_Z) r_x \, (p_I + p_Y - p_X - p_Z) r_y \, (p_I + p_Z - p_X - p_Y) r_z) . $])


]




==== 4.7.4　去极化通道



退相化通道#idxterm("去极化信道")是一个“最坏情况”通道。它假设我们以某种概率完全丢失输入量子比特，即用最大混合态替代丢失的量子比特。退相化通道的映射为
#eqn("4.344",[$ rho arrow.r \( 1 - p \) rho + p pi \, $])
，其中$pi$是最大混合态：$pi = I \/ 2$。

大多数情况下，这个通道过于悲观。通常，我们可以通过一些估算过程了解通道的物理特性。只有当我们对实际物理通道几乎没有信息时，我们才应该考虑使用去极化通道作为模型。


#exer("4.7.3")[证明随机以均匀概率将泡利算符 $I$、$X$、$Y$、$Z$ 作用于任何密度算符，会得到最大混合态：
#eqn("4.345",[$ 1 / 4 rho + 1 / 4 X rho X + 1 / 4 Y rho Y + 1 / 4 Z rho Z = pi . $])
 （提示：将密度算符表示为 $rho = (I + r_x X + r_y Y + r_z Z) \/ 2$ 并应用泡利算符的对易规则。） 这被称为“旋转”操作 #idxterm("旋转")。 ]



#exer("4.7.4")[ 证明我们可以将去极化信道改写为以下保利信道：
#eqn("4.346",[$ rho arrow.r (1 - 3 p \/ 4) rho + p (1 / 4 X rho X + 1 / 4 Y rho Y + 1 / 4 Z rho Z) . $])


]



#exer("4.7.5")[ 证明去极化信道对布洛赫向量的作用是
#eqn("4.347",[$ (r_x \, r_y \, r_z) arrow.r (\( 1 - p \) r_x \, \( 1 - p \) r_y \, \( 1 - p \) r_z) . $])
 因此，它会均匀地缩小布洛赫向量，使其更接近最大混合态。 ]


将退极化信道推广到 qudit 再次是直接的。它与（4.344）中的映射相同，不同之处在于密度算符 $rho$ 和 $pi$ 是 qudit 密度算符。


#exer("4.7.6")[证明以均匀概率随机施加 Heisenberg–Weyl 算子
#eqn("4.348",[$ {X \( i \) Z \( j \)}_(i \, j ∈ {0 \, dots.h \, d - 1}) $])
到任意 qudit 密度算符，会得到最大混合态 $pi$:
#eqn("4.349",[$ 1 / d^2 ∑_(i \, j = 0)^(d - 1) X \( i \) Z \( j \) rho Z^dagger \( j \) X^dagger \( i \) = pi . $])
 （提示：你可以做完整计算，或者将此通道分解为两个完全去相干通道的组合，其中第一个是在计算基中的去相干，接下来的在共轭基中的去相干）。 ]




==== 4.7.5　幅度阻尼通道



振幅阻尼通道#idxterm("振幅阻尼信道")是对许多物理系统中发生的噪声演化的一种近似，这些系统包括光学系统、1/2自旋粒子链以及原子自发发射光子等。

为了激发这个通道，我们给我们的计算基态赋予物理解释。让我们将 $\| 0 chevron.r$ 状态视为双能级原子的基态，并将 $\| 1 chevron.r$ 状态视为原子的激发态。自发发射是一个过程，它倾向于使原子从激发态衰变到基态，即使原子处于基态和激发态的叠加态中。令参数 $gamma$ 表示衰变的概率，因此 $0 lt.eq gamma lt.eq 1$。一个能捕捉衰变行为的克劳斯算符是 
#eqn("4.350",[$ A_0 = sqrt(gamma) \| 0 chevron.r chevron.l 1 \| . $])
。算符 $A_0$ 对基态起湮灭作用：
#eqn("4.351",[$ A_0 \| 0 chevron.r chevron.l 0 \| A_0^dagger = 0 \, $])
，并将激发态衰变到基态：
#eqn("4.352",[$ A_0 \| 1 chevron.r chevron.l 1 \| A_0^dagger = gamma \| 0 chevron.r chevron.l 0 \| . $])
。单独的克劳斯算符 $A_0$ 并不能指定一个物理映射，因为 $A_0^dagger A_0 = gamma \| 1 chevron.r chevron.l 1 \|$（回想克劳斯算符 任何通道的算符都应满足条件 $∑_k A_k^dagger A_k = I$)。我们可以通过选择另一个算符 $A_1$ 来满足此条件，使
#eqn("4.353",[$ A_1^dagger A_1 = I - A_0^dagger A_0 = \| 0 chevron.r chevron.l 0 \| + (1 - gamma) \| 1 chevron.r chevron.l 1 \| . $])
。以下对 $A_1$ 的选择满足上述条件：
#eqn("4.354",[$ A_1 ≡ \| 0 chevron.r chevron.l 0 \| + sqrt(1 - gamma) \| 1 chevron.r chevron.l 1 \| . $])
 因此，算符 $A_0$ 和 $A_1$ 是振幅阻尼通道的有效 Kraus 算符。


#exer("4.7.7")[ 考虑一个单量子比特的密度算符，其在计算基下的矩阵表示为：
#eqn("4.355",[$ rho = mat(delim: "[", 1 - p, eta; eta^(*), p) \, $])
 其中 $0 lt.eq p lt.eq 1$ 和 $eta$ 是某些复数。证明对具有上述密度算符的量子比特应用参数为 $gamma$ 的振幅阻尼信道会得到一个密度算符，其矩阵表示为：
#eqn("4.356",[$ mat(delim: "[", 1 - (1 - gamma) p, sqrt(1 - gamma) eta; sqrt(1 - gamma) eta^(*), (1 - gamma) p) . $])


]



#exer("4.7.8")[ 证明振幅耗散信道遵循组合规则。考虑一个传输参数为 $(1 - gamma_1)$ 的振幅耗散信道 $cal(N)_1$，以及另一个传输参数为 $(1 - gamma_2)$ 的振幅耗散信道 $cal(N)_2$。 证明组合信道 $cal(N)_2 compose cal(N)_1$ 是一个传输参数为 $(1 - gamma_1) (1 - gamma_2)$ 的振幅耗散信道。（注意，传输参数等于 1 减去耗散参数。） ]




==== 4.7.6　Erasure Channels



擦除信道#idxterm("擦除信道")是量子香农理论中另一个重要的信道。它具有一个简单的模型，并且当我们稍后讨论其容量时，分析起来相对直接。擦除信道可以作为光学系统中光子损失的简化模型。

我们首先回顾纠删信道的经典定义。经典纠删信道要么以某种概率 $1 - epsilon$ 传输一个比特，要么以某种概率 $epsilon$ 将其替换为擦除符号 $e$。输出字母表比输入字母表多一个符号，即擦除符号 $e$。

将经典擦除信道推广到量子世界是直接的。它实现以下映射：
#eqn("4.357",[$ rho arrow.r (1 - epsilon) rho + epsilon \| e chevron.r chevron.l e \| \, $])
，其中$\| e chevron.r$是某个不在输入希尔伯特空间中的态，因此与其正交。擦除信道的输出空间比它的输入空间大一维。量子擦除信道的解释与经典擦除信道类似。它以概率$1 - epsilon$传输一个量子比特，并以概率$epsilon$“擦除”它（用一个正交的擦除态替代）。


#exer("4.7.9")[ 证明以下算符是量子擦除信道的 Kraus 算符：${ sqrt(1 - epsilon) \( \| 0 chevron.r_B chevron.l 0 \|_A + \| 1 chevron.r_B chevron.l 1 \|_A \) \, sqrt(epsilon) \| e chevron.r_B chevron.l 0 \|_A \, sqrt(epsilon) \| e chevron.r_B chevron.l 1 \|_A }$。 ]


在信道的接收端，一个简单的测量可以确定是否发生了擦除。我们使用测量算符 ${Pi_("∈") \, \| e chevron.r chevron.l e \|}$ 进行测量，其中 $Pi_("∈")$ 是输入希尔伯特空间的投影算符。该测量的优点是不会检测到超过必要的信息。它仅仅检测是否发生了擦除，因此如果没有发生擦除，它能够保留输入的量子信息。



==== 4.7.7　条件量子通道



我们以考虑最后一种演化类型来结束本章。一个_条件量子编码器_ ($cal(E)_(M A arrow.r B)$)，或者(#idxterm("条件量子信道")_条件量子通道_)，是一组${cal(E)_(A arrow.r B)^m}_m$ CPTP 映射。它的输入是一个经典系统$M$和一个量子系统$A$，输出是一个量子系统$B$。条件量子编码器可以作为经典信息和量子信息的编码器。


#fig("4.5", [左边的图展示了一个通用操作——条件量子编码器，它将经典系统转换为量子系统。右边的图展示了条件量子编码器的内部工作原理。])[#image("/figures/F01609.png", width: 100%)]
 一个经典–量子态 $rho_(M A)$，其中 
#eqn("4.358",[$ rho_(M A) ≡ ∑_m p \( m \) \| m chevron.r chevron.l m \|_M ⊗ rho_A^m \, $])
 可以作为条件量子编码器 $cal(E)_(M A arrow.r B)$ 的输入。条件量子编码器 $cal(E)_(M A arrow.r B)$ 对经典–量子态 $rho_(M A)$ 的作用如下：
#eqn("4.359",[$ cal(E)_(M A arrow.r B) (rho_(M A)) = "Tr"_M {∑_m p \( m \) \| m chevron.r chevron.l m \|_M ⊗ cal(E)_(A arrow.r B)^m (rho_A^m)} . $])
 图 4.5 描述了条件量子编码器的行为。

实际上，当其输入是#idxterm("经典-量子状态")类经典–量子态时，确实可以将_任意_量子信道写成条件量子编码器。事实上，考虑任意具有输入系统$X$和$A$及输出系统$B$的量子信道$cal(N)_(X A arrow.r B)$。假设该信道的 Kraus 分解如下：
#eqn("4.360",[$ cal(N)_(X A arrow.r B) \( rho \) ≡ ∑_j A_j rho A_j^dagger . $])
 现在假设信道的输入是以下经典–量子态：
#eqn("4.361",[$ sigma_(X A) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])
 那么信道$cal(N)_(X A arrow.r B)$在经典–量子态$sigma_(X A)$上的作用如下：
#eqn("4.362",[$ cal(N)_(X A arrow.r B) (sigma_(X A)) = ∑_(j \, x) A_j (p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x) A_j^dagger . $])
 考虑通过利用张量积，经典–量子态可以表示为以下矩阵形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x$], text(size: 9.2pt)[(4.363)],
  [$$], [$= mat(delim: "[", p_X \( x_1 \) rho_A^(x_1), 0, dots.h.c, 0; 0, p_X \( x_2 \) rho_A^(x_2), , dots.v; dots.v, , dots.down, 0; 0, dots.h.c, 0, p_X \( x_(lr(|cal(X)|)) \) rho_A^(x_(lr(|cal(X)|))))$], text(size: 9.2pt)[(4.364)],
  [$$], [$= xor_(x ∈ cal(X)) p_X \( x \) rho_x .$], text(size: 9.2pt)[(4.365)]
)
]
 可以用$lr(|cal(X)|)$的块矩阵为每个 Kraus 算符$A_j$指定矩阵表示：
#eqn("4.366",[$ A_j = mat(delim: "[", A_(j \, 1), A_(j \, 2), dots.h.c, A_(j \, lr(|cal(X)|))) . $])
 然后在（4.362）中的求和中的每个算符$A_j (p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x) A_j^dagger$ 采取以下形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$A_j (p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x) A_j^dagger$], text(size: 9.2pt)[(4.367)],
  [$$], [$= mat(delim: "[", A_(j \, 1), A_(j \, 2), dots.h.c, A_(j \, lr(|cal(X)|))) mat(delim: "[", p_X \( x_1 \) rho_A^(x_1), 0, dots.h.c, 0; 0, dots.down, , dots.v; dots.v, , dots.down, 0; 0, dots.h.c, 0, p_X \( x_(lr(|cal(X)|)) \) rho_A^(x_(lr(|cal(X)|)))) mat(delim: "[", A_(j \, 1)^dagger; A_(j \, 2)^dagger; dots.v; A_(j \, lr(|cal(X)|))^dagger)$], text(size: 9.2pt)[(4.368)],
  [$$], [$= ∑_(x ∈ lr(|cal(X)|)) p_X \( x \) A_(j \, x) rho_A^x A_(j \, x)^dagger .$], text(size: 9.2pt)[(4.369)]
)
]
 我们可以将整体映射写为：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(N)_(X A arrow.r B) (sigma_(X A))$], [$= ∑_j ∑_(x ∈ cal(X)) p_X \( x \) A_(j \, x) rho_A^x A_(j \, x)^dagger$], text(size: 9.2pt)[(4.370)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) ∑_j A_(j \, x) rho_A^x A_(j \, x)^dagger$], text(size: 9.2pt)[(4.371)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) cal(N)_(A arrow.r B)^x \( rho_A^x \) \,$], text(size: 9.2pt)[(4.372)]
)
]
 其中我们定义每个映射 $cal(N)_(A arrow.r B)^x$ 如下：
#eqn("4.373",[$ cal(N)_(A arrow.r B)^x \( rho_A^x \) = ∑_j A_(j \, x) rho_A^x A_(j \, x)^dagger . $])
 因此，任何量子信道对经典–量子态的作用与条件量子编码器的作用相同。


#exer("4.7.10")[ 证明条件 $∑_j A_j^dagger A_j = I$ 蕴含 $lr(|cal(X)|)$ 条件：
#eqn("4.374",[$ ∀ x ∈ cal(X) : ∑_j A_(j \, x)^dagger A_(j \, x) = I . $])


]




=== 4.8　摘要



我们对本章的主要结果进行了简要总结。我们从无噪声量子理论和集合观点推导出了所有这些结果。另一种观点是说密度算符是系统的状态，然后用密度算符来给出量子力学的公设。无论你认为哪种观点更为根本，它们都是相互一致的。

对于一个集合 ${p_X \( x \) \, \| psi_x chevron.r}$，其密度算符 $rho$ 是以下期望值：
#eqn("4.375",[$ rho = ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| . $])
 根据酉算符 $U$，密度算符的演化为
#eqn("4.376",[$ rho arrow.r U rho U^dagger . $])
 根据测量 ${M_j}$ 对状态进行测量，其中 $∑_j M_j^dagger M_j = I$ 导致以下测量后状态：
#eqn("4.377",[$ rho arrow.r frac(M_j rho M_j^dagger, p_J \( j \)) \, $])
 其中获得结果 $j$ 的概率 $p_J \( j \)$ 为
#eqn("4.378",[$ p_J \( j \) = "Tr"{M_j^dagger M_j rho} . $])
 量子态可以经历的最一般噪声演化是根据完全正、保持迹映射 $cal(N) \( rho \)$，我们可以写为：
#eqn("4.379",[$ cal(N) \( rho \) = ∑_j A_j rho A_j^dagger \, $])
 其中 $∑_j A_j^dagger A_j = I$。这种演化的一个特例是量子仪器。量子仪器具有量子输入以及经典和量子输出。表示量子仪器的最一般方法如下：
#eqn("4.380",[$ rho arrow.r ∑_j cal(E)_j \( rho \) ⊗ \| j chevron.r chevron.l j \|_J \, $])
 其中每个映射 $cal(E)_j$ 都是完全正的, 迹非增加映射，其中
#eqn("4.381",[$ cal(E)_j \( rho \) = ∑_k A_(j \, k) rho A_(j \, k)^dagger \, $])
和$∑_(j \, k) A_(j \, k)^dagger A_(j \, k) = I$，以使整体映射保持迹不变。



=== 4.9　历史与延伸阅读



Nielsen 和 Chuang（2000）对噪声量子通道给出了极好的介绍。Werner（1989）定义了多方的含义 量子态要纠缠。Horodecki 等人（2003）引入了#idxterm("纠缠破坏信道")纠缠破坏信道，并证明了它们的若干性质（例如，证明了 定理 4.6.1）。Davies 和 Lewis（1970）引入了量子测量仪形式主义，Ozawa（1984）对其进行了进一步发展。Grassl 等人（1997）引入了量子抹除信道，并为其构造了一些简单的量子纠错码。关于条件量子信道的讨论见 Yard（2005）。
