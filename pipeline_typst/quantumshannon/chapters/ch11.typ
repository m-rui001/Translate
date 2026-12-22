#import "../template.typ": *
== 第 11 章　量子信息与熵

在本章中，我们讨论了几种重要的信息测量方法，这些方法对于量化量子系统中存在的信息量和相关性非常重要。我们介绍的第一个基本测量方法 是#idxterm("冯·诺依曼熵")冯·诺依曼熵（或简称为_量子熵_）。它是香农熵的量子推广，但它在量子态中同时捕捉了经典和量子不确定性。#footnote[我们应该指出 指出经典熵和量子熵在历史发展中的讽刺意味。冯·诺依曼熵在现代量子信息理论中得到了广泛使用，也许这会让人认为冯·诺依曼是在香农之后很久才发现这个量。但事实上，恰恰相反。冯·诺依曼最早发现了现在被称为冯·诺依曼熵的量，并将其应用于 关于统计物理学中的问题。晚些时候，香农确定了一个信息论公式，并问冯·诺依曼他应该称它为什么。冯·诺依曼告诉他叫它熵，原因有两点：1）它是冯·诺依曼熵的一个特例；2）他在辩论中总会占优势，因为冯·诺依曼声称当时没有人真正理解熵。量子熵赋予了“信息量子比特”这一概念以意义。这个概念不同于物理量子比特，后者是电子或光子量子状态的描述。信息量子比特是量子信息的基本测量单位，决定了一个量子系统中存在多少量子信息。

这里的初步定义类似于熵的经典定义，但我们很快发现与上一章中直观的经典概念有一个根本性的差异：对于某些量子态，条件量子熵可以为负。在经典世界中，这种负值根本不会出现，但在量子信息理论中它具有特殊意义。纠缠的纯量子态具有比经典更强的关联性，是具有负条件熵的状态的例子。条件量子熵的负值在量子信息理论中非常重要，以至于我们甚至为它取了一个专门的名称：#idxterm("连贯的信息")相干信息。我们发现相干信息遵循量子数据处理不等式，从而为它奠定了坚实的基础 量子相关性的特定信息度量。

然后我们定义几个其他的量子信息度量，例如量子互信息，它们的定义与经典世界中类似，但将香农熵替换为量子熵。这个替换表面上看似使量子熵显得有些平凡，但一个简单的计算显示，两个量子比特上的最大纠缠态记录了_两比特_的量子互信息（回想一下，在经典世界中，对于两个最大相关的比特，互信息最大只能是_一比特_）。然后我们讨论几个在量子信息处理过程中起重要作用的熵不等式：量子相对熵的单调性、强子加性、量子数据处理不等式，以及量子熵的连续性。



=== 11.1　量子熵



我们可能会期望量子系统的熵度量与上一章的经典熵度量有很大不同，因为量子系统不仅具有经典不确定性，还具有由不确定性原理引起的量子不确定性。但回想一下，密度算符同时捕获了这两种不确定性，并允许我们确定对给定系统进行任何测量的结果的概率。因此，量子不确定性的度量应该是密度算符的直接函数，就像经典不确定性的度量是概率密度函数的直接函数一样。事实证明，这个函数与经典熵的形式惊人地相似，正如我们下面所看到的那样。


#thmbox("定义", "11.1.1", [量子熵])[#idxterm("冯·诺依曼熵")假设Alice将某个量子系统$A$制备在一个状态$rho_A ∈ cal(D) \( cal(H)_A \)$中。那么该状态的熵$H \( A \)_rho$定义如下：
#eqn("11.1",[$ H \( A \)_rho ≡ - "Tr"{rho_A log rho_A} . $])


]


量子系统的熵也称为_冯·诺依曼熵_或_量子熵_，但我们通常简单地称其为_熵_。我们可以用$H \( A \)_rho$或$H \( rho_A \)$表示它，以显示其对密度算符$rho_A$的显式依赖。量子熵与密度算符的特征值有特殊的关系，正如下面的练习要求你验证的那样。


#exer("11.1.1")[ 考虑一个密度算符 $rho_A$，其具有以下谱分解：
#eqn("11.2",[$ rho_A = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_A . $])
 证明量子熵 $H \( A \)_rho$ 与具有概率分布 $p_X \( x \)$ 的随机变量 $X$ 的香农熵 $H \( X \)$ 相同。 ]


在我们对量子熵的定义中，我们使用与经典情况中相同的符号 $H$ 来表示量子系统的熵。应该可以从上下文中清楚地看出我们是指量子系统的熵还是经典系统的熵。

量子熵可以被直观地理解。假设 Alice 在她的实验室中根据某个概率密度 $p_Y \( y \)$ 生成一个量子态 $\| psi_y chevron.r$，对应一个随机变量 $Y$。进一步假设 Bob 尚未从 Alice 那里收到该量子态，也不知道她发送的是哪一个。从 Bob 的角度来看，期望密度算符为 
#eqn("11.3",[$ sigma = bb(E)_Y {\| psi_Y chevron.r chevron.l psi_Y \|} = ∑_y p_Y \( y \) \| psi_y chevron.r chevron.l psi_y \| . $])
。熵 $H \( sigma \)$ 的解释是，它量化了 Bob 对 Alice 发送的量子态的不确定性——他在接收并测量 Alice 发送的态后，期望获得的信息量为 $H \( sigma \)$ 量子比特。Schumacher 的无噪声量子编码定理，如第18章所述，通过证明 Alice 需要向 Bob 发送量子比特，在量子熵上给出了另一种操作性解释。 评估 $H \( sigma \)$，以便他能够解码压缩的量子态。

上述对量子熵的解释在定性上似乎与经典熵的解释相似。然而，存在一个重要的定量差异，它揭示了香农熵与量子熵之间的区别。让我们考虑一个例子。假设 Alice 根据以下“BB84”集合生成一系列量子态 $\| psi_1 chevron.r \|psi_2⟩ dots.h.c \|psi_n⟩$：
#eqn("11.4",[$ {{1 \/ 4 \, \| 0 chevron.r} \, {1 \/ 4 \, \| 1 chevron.r} \, {1 \/ 4 \, \| + chevron.r} \, {1 \/ 4 \, \| - chevron.r}} . $])
 假设 Alice 和 Bob 共享一个无噪声的经典通道。如果她采用香农的经典无噪声编码协议，她应该以每个源态两次经典通道使用的速率向 Bob 传输经典数据，$\|psi_i⟩$ 以便他能够可靠地恢复再现 Alice 所传输的状态序列所需的经典数据（均匀分布 $1 \/ 4$ 的香农熵为 $2$ 比特）。

现在让我们考虑计算上述集合的量子熵。首先，我们确定爱丽丝集合的期望密度算符：
#eqn("11.5",[$ 1 / 4 (\| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \| + \| + chevron.r chevron.l + \| + \| - chevron.r chevron.l - \|) = pi \, $])
，其中$pi$是最大混合态。上述密度算符的量子熵为一比特，因为$pi$的特征值都等于$1 \/ 2$。现在假设一个无噪声量子信道连接爱丽丝和鲍勃——这是一个可以在不与环境相互作用的情况下保持量子相干的信道。那么，如果爱丽丝采用一种称为舒马赫压缩#idxterm("舒马赫压缩")的协议（我们在第18章中详细讨论该协议），她只需以每个源符号一次信道使用的速率发送量子比特。然后，鲍勃可以可靠地解码爱丽丝发送的量子比特。该协议也会对状态造成轻微扰动，不过在大量情况下这种扰动会消失。 对源的调用。上述与经典信息理论的偏离一般成立——本章习题 11.9.3 要求你证明，任何集合的香农熵从不小于其期望密度算符的量子熵。



==== 11.1.1　量子熵的数学性质



我们现在讨论量子熵的几个数学性质：非负性、最小值、最大值、关于等距变换的不变性以及凹性。这前三个性质可以从经典世界中的类似性质推导而来，因为密度算符的量子熵就是其特征值的香农熵（参见习题 11.1.1）。我们在下面正式陈述这些性质：


#thmbox("性质", "11.1.1", [非负性])[ 量子熵#idxterm("冯·诺依曼熵! 正值性")$H \( rho \)$对于任何密度算符$rho$:
#eqn("11.6",[$ H \( rho \) gt.eq 0 . $])
都是非负的

]



#proofblock[这可以由香农熵的非负性得出。 ]



#thmbox("性质", "11.1.2", [最小值])[量子熵的最小值为零，当密度算符是纯态时出现。 ]



#proofblock[当密度算符的特征值分布为所有概率质量集中在一个特征向量上，而其他特征向量上的概率为零时，取极小值，因此该密度算符为秩一，对应于纯态。 ]


为什么纯量子态的熵应该为零？看起来量子态本身存在固有的量子不确定性，而量子不确定性的度量应该能够反映这一事实。这个最后的观察只有在我们对所制备的态一无所知时才有意义。但如果我们完全知道它是如何被制备的，我们可以进行一次特殊的量子测量来验证这一点，而我们从这次测量中不会学到任何东西，因为测量的结果总是确定的。例如，假设爱丽丝制备了态 $\| phi.alt chevron.r$，而鲍勃知道她这样做。然后他可以进行如下测量 ${\| phi.alt chevron.r chevron.l phi.alt \| \, I - \| phi.alt chevron.r chevron.l phi.alt \|}$ 来验证她制备了这个态。他总是从测量中得到第一个结果，因此从中从来不会获得任何信息。因此，从这个意义上讲，熵为 一个纯态消失了。


#thmbox("性质", "11.1.3", [最大值])[量子熵的最大值是 $log d$，其中 $d$ 是系统的维数，并且它出现在最大混合态时。 ]



#proofblock[上述性质的证明与经典情况的证明相同。 ]



#thmbox("性质", "11.1.4", [凹性])[#idxterm("冯·诺依曼熵!凹性")设 $rho_x ∈ cal(D) \( cal(H) \)$ 并设 $p_X \( x \)$ 为一个概率分布。熵在密度算符中是凹的：
#eqn("11.7",[$ H \( rho \) gt.eq ∑_x p_X \( x \) H \( rho_x \) \, $])
 其中 $rho ≡ ∑_x p_X \( x \) rho_x$。 ]


凹性的物理解释与经典熵相同：在混合操作下熵永远不会减少。这个不等式是熵的一个基本性质，我们将在发展一些重要的熵工具之后证明它（见习题 11.6.10）。


#thmbox("性质", "11.1.5", [等距不变性])[ 设 $rho ∈ cal(D) \( cal(H) \)$ 和 $U : cal(H) arrow.r cal(H)'$ 是一个等距变换。密度算子的熵对于等距变换是不变的，具体来说：
#eqn("11.8",[$ H \( rho \) = H \( U rho U^dagger \) . $])


]



#proofblock[熵的等距不变性可以通过观察密度算子的特征值对于等距变换是不变的来得出：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$U rho U^dagger$], [$= U ∑_x p_X \( x \) \| x chevron.r chevron.l x \| U^dagger$], text(size: 9.2pt)[(11.9)],
  [$$], [$= ∑_x p_X \( x \) \| phi.alt_x chevron.r chevron.l phi.alt_x \| \,$], text(size: 9.2pt)[(11.10)]
)
]
 其中 ${\| phi.alt_x chevron.r}$ 是某个正交归一基，使得 $U \| x chevron.r = \| phi.alt_x chevron.r$。上述性质之所以成立，是因为熵是密度算子特征值的函数。 ]


在此上下文中，幺正算子或等距算子是置换在量子上的推广（回想经典熵的性质 10.1.3）。



==== 11.1.2　量子熵的另一种表述



对于一个状态 $rho$ 的量子熵，有一个有趣的替代表征，即当对其执行秩一 POVM 时的最小 Shannon 熵（我们在第 10.9.1 节中简要讨论过）。 从这个意义上讲，对于 $rho$ 存在某个最优测量，使其熵等于量子熵，而这个最优测量就是“要问的正确问题”（正如我们在第 1.2.2 节很早就讨论过的）。


#thmbox("定理", "11.1.1", none)[ 设 $rho ∈ cal(D) \( cal(H) \)$。量子熵 $H \( rho \)$ 具有以下特性：
#eqn("11.11",[$ H \( rho \) = min_({Lambda_y}) [- ∑_y "Tr"{Lambda_y rho} log ("Tr"{Lambda_y rho})] \, $])
 其中最小值限制在秩一 POVM（那些对于一些向量 $\| phi.alt_y chevron.r$ 有 $Lambda_y = \| phi.alt_y chevron.r chevron.l phi.alt_y \|$ 并且满足 $"Tr"{\| phi.alt_y chevron.r chevron.l phi.alt_y \|} lt.eq 1$ 和 $∑_y \| phi.alt_y chevron.r chevron.l phi.alt_y \| = I$）上。 ]



#proofblock[为了证明上述结果，我们首先应该意识到，在$rho$的本征基下进行完整的投影测量应当能够实现最小值。也就是说，如果 $rho = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|$，我们应当预期测量 ${\| x chevron.r chevron.l x \|}$实现最小值。在这种情况下，如习题 11.1.1 所讨论的，测量的香农熵等于 $p_X \( x \)$ 的香农熵。

我们现在证明，任何其他的一阶POVM的熵都比该测量给出的要高。考虑到${\| phi.alt_y chevron.r chevron.l phi.alt_y \|}$的测量结果分布等于
#eqn("11.12",[$ "Tr"{\| phi.alt_y chevron.r chevron.l phi.alt_y \| rho} = ∑_x lr(|⟨phi.alt_y \| x⟩|)^2 p_X \( x \) \, $])
，因此我们可以将$lr(|⟨phi.alt_y \| x⟩|)^2$视为条件概率分布。引入$eta \( p \) ≡ - p log p$，它是一个凹函数，我们可以将量子熵写成
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( rho \)$], [$= ∑_x eta \( p_X \( x \) \)$], text(size: 9.2pt)[(11.13)],
  [$$], [$= ∑_x eta \( p_X \( x \) \) + eta \( p_X \( x_0 \) \) \,$], text(size: 9.2pt)[(11.14)]
)
]
，其中$x_0$是添加到$x$字母表中的符号，以便$p_X \( x_0 \) = 0$。让我们用符号$x'$表示扩展后的字母表，使得$H \( rho \) = ∑_(x') eta \( p_X \( x' \) \)$。我们知道$∑_y lr(|⟨phi.alt_y \| x⟩|)^2 = 1$，因为集合${\| phi.alt_y chevron.r chevron.l phi.alt_y \|}$构成了POVM，且$\| x chevron.r$是归一化的状态。我们还知道$∑_x lr(|⟨phi.alt_y \| x⟩|)^2 lt.eq 1$，因为$"Tr"{\| phi.alt_y chevron.r chevron.l phi.alt_y \|} lt.eq 1$对应于一个一阶POVM。将$lr(|⟨phi.alt_y \| x⟩|)^2$视为$x$上的分布时，我们可以添加一个概率为$1 - ⟨phi.alt_y \| phi.alt_y⟩$的符号$x_0$，使其成为一个归一化分布。 让我们称这个分布为 $p \( x' \| y \)$。然后我们有 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( rho \)$], [$= ∑_x eta \( p_X \( x \) \)$], text(size: 9.2pt)[(11.15)],
  [$$], [$= ∑_(x \, y) lr(|⟨phi.alt_y \| x⟩|)^2 eta \( p_X \( x \) \)$], text(size: 9.2pt)[(11.16)],
  [$$], [$= ∑_(x' \, y) p \( x' \| y \) eta \( p_X \( x' \) \)$], text(size: 9.2pt)[(11.17)],
  [$$], [$= ∑_y (∑_(x') p \( x' \| y \) eta \( p_X \( x' \) \))$], text(size: 9.2pt)[(11.18)],
  [$$], [$lt.eq ∑_y eta (∑_(x') p \( x' \| y \) p_X \( x' \))$], text(size: 9.2pt)[(11.19)],
  [$$], [$= ∑_y eta ("Tr"{\| phi.alt_y chevron.r chevron.l phi.alt_y \| rho}) .$], text(size: 9.2pt)[(11.20)]
)
]
。第三个等式是由于对于添加的符号 $x_0$，有 $p_X \( x_0 \) = 0$。唯一的不等式是由 $eta$ 的凹性引起的。最后的表达式等于在状态 $rho$ 上执行 POVM ${\| phi.alt_y chevron.r chevron.l phi.alt_y \|}$ 的 Shannon 熵。]




=== 11.2　联合量子熵



密度算符 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 对于双部系统 $A B$ 的联合量子熵 #idxterm("冯·诺依曼熵!联合")$H \( A B \)_rho$ 自然地来源于量子熵的定义：
#eqn("11.21",[$ H \( A B \)_rho ≡ - "Tr"{rho_(A B) log rho_(A B)} . $])
 现在假设 $rho_(A B C)$ 是一个三方态，即在 $cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。那么在这种情况下，熵 $H \( A B \)_rho$ 的定义如上，其中 $rho_(A B) = "Tr"_C { rho_(A B C) }$。这是我们在本书中统一采用的约定。我们在下面的小节中介绍联合量子熵的一些性质。



==== 11.2.1　纯二分态的边际熵



上一节中量子熵的五个性质可能会让你觉得量子信息的本质与经典信息并没有太大不同。我们已经证明了这些性质在经典情况下成立，而在量子情况下的证明似乎也类似。前三个甚至还借用了经典情况下的证明方法！

定理 11.2.1 下面是我们首次看到明显偏离经典世界的地方。它指出，纯双体态的边际熵是相等的，而整体态的熵等于零。回顾一下，两个随机变量 $X$ 和 $Y$ 的联合熵 $H \( X \, Y \)$ 从不小于任一边际熵 $H \( X \)$ 或 $H \( Y \)$: 
#eqn("11.22",[$ H \( X \, Y \) gt.eq H \( X \) \, H \( X \, Y \) gt.eq H \( Y \) . $])
 上述不等式来源于经典条件熵的非负性。但在量子世界中，这些不等式并不总是成立，下列定理表明，对于任意 Schmidt 秩大于一的纯双体量子态，它们并不成立（Schmidt 秩的定义见定理 3.8.1）。联合量子熵可以小于边际量子熵这一事实是 经典信息与量子信息之间最基本的差异之一。


#thmbox("定理", "11.2.1", none)[ 纯双体态 $\| phi.alt chevron.r_(A B)$ 的边际熵 $H \( A \)_phi.alt$ 和 $H \( B \)_phi.alt$ 相等：
#eqn("11.23",[$ H \( A \)_phi.alt = H \( B \)_phi.alt \, $])
 而联合熵 $H \( A B \)_phi.alt$ 消失：
#eqn("11.24",[$ H \( A B \)_phi.alt = 0 . $])


]



#proofblock[证明本定理的关键因素是施密特分解（定理 3.8.1）。回顾任意双分区态 $\| phi.alt chevron.r_(A B)$ 都可表示为如下形式的施密特分解：
#eqn("11.25",[$ \| phi.alt chevron.r_(A B) = ∑_i sqrt(lambda_i) \|i⟩_A \| i chevron.r_B \, $])
 其中 $lambda_i > 0$ 对所有 $i$、$∑_i lambda_i = 1$、${ \| i chevron.r_A }$ 是系统 $A$ 上的一组正交归一基，${ \| i chevron.r_B }$ 是系统 $B$ 上的一组正交归一基。回顾施密特秩等于非零系数 $lambda_i$ 的个数。于是，系统 $A$ 和 $B$ 上的各自边缘态 $rho_A$ 和 $rho_B$ 如下：
#eqn("11.26",[$ rho_A = ∑_i lambda_i \| i chevron.r chevron.l i \|_A \, rho_B = ∑_i lambda_i \| i chevron.r chevron.l i \|_B . $])
 因此，边缘态可以进行具有相同特征值的谱分解。定理随之得证，因为量子熵仅依赖于给定谱分解的特征值。 ]


该定理不仅适用于两个系统 $A$ 和 $B$，而且如果我们对系统进行二分割，它也适用于任意数量的系统。例如，如果状态为 $\| phi.alt chevron.r_(A B C D E)$，那么通过应用定理 11.2.1 和 注记 3.8.1，可得以下等式（以及来自不同组合的其他等式）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \)_phi.alt$], [$= H \( B C D E \)_phi.alt \,$], text(size: 9.2pt)[(11.27)],
  [$H \( A B \)_phi.alt$], [$= H \( C D E \)_phi.alt \,$], text(size: 9.2pt)[(11.28)],
  [$H \( A B C \)_phi.alt$], [$= H \( D E \)_phi.alt \,$], text(size: 9.2pt)[(11.29)],
  [$H \( A B C D \)_phi.alt$], [$= H \( E \)_phi.alt .$], text(size: 9.2pt)[(11.30)]
)
]


在经典世界中，与上述特性最接近的类比是当我们复制一个随机变量 $X$。也就是说，假设 $X$ 有一个分布 $p_X \( x \)$，并且 $hat(X)$ 是它的某个副本，以使得联合随机变量 $X hat(X)$ 的分布为 $p_X \( x \) delta_(x \, hat(x))$。那么边际熵 $H \( X \)$ 和 $H \( hat(X) \)$ 都相等。但请注意，联合熵 $H \( X hat(X) \)$ 也等于 $H \( X \)$，这就是类比失效的地方。也就是说，纯化的概念在经典世界中没有强类比。



==== 11.2.2　Additivity




#thmbox("性质", "11.2.1", [可加性])[设 $rho_A ∈ cal(D) \( cal(H)_A \)$ 和 $sigma_B ∈ cal(D) \( cal(H)_B \)$。量子熵对于张量积态是可加的 #idxterm("冯·诺依曼熵!可加性"): 
#eqn("11.31",[$ H \( rho_A ⊗ sigma_B \) = H \( rho_A \) + H \( sigma_B \) . $])


]


人们可以通过对两个密度算符进行对角化，并利用特征值的联合香农熵的可加性，来简单地验证这一性质。

可加性是一个直观的性质，我们希望它能适用于任何信息度量。例如，假设 Alice 根据集 ${p_X \( x \) \, \| psi_x chevron.r}$ 生成一个大型量子态序列 $\|psi_(x_1)⟩ \|psi_(x_2)⟩ dots.h.c \|psi_(x_n)⟩$。她可能知道经典索引 $x_1 x_2 dots.h.c x_n$，但第三方接收她发送的量子序列时，可能并不知道这些值。那么，对这个第三方来说，量子态的描述就是 $rho ⊗ dots.h.c ⊗ rho$，其中 $rho ≡ bb(E)_X {\| psi_X chevron.r chevron.l psi_X \|}$，并且通过归纳应用（11.31），该 $n$ 重张量积态的量子熵为 $H \( rho ⊗ dots.h.c ⊗ rho \) = n H \( rho \)$。



==== 11.2.3　经典-量子态的联合量子熵



回想一下定义 4.3.5，经典-量子态是一个双体态，其中经典系统和量子系统是经典相关的。这类态的一个例子如下：
#eqn("11.32",[$ rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x . $])
 该态的联合量子熵具有特殊的形式，看起来类似于经典世界中的熵。


#thmbox("定理", "11.2.2", none)[ 联合熵$H \( X B \)_rho$ 经典-量子态，如（11.32）所示，如下：
#eqn("11.33",[$ H \( X B \)_rho = H \( X \) + ∑_x p_X \( x \) H \( rho_B^x \) \, $])
 其中 $H \( X \)$ 是随机变量 $X$ 的熵，其分布为 $p_X \( x \)$。 ]



#proofblock[考虑 $H \( X B \)_rho = - "Tr"{rho_(X B) log rho_(X B)} .$ 因此我们需要计算算子 $log rho_(X B)$，并且我们可以为它找到一个简化形式，因为 $rho_(X B)$ 是一个经典-量子状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log rho_(X B)$], [$= log [∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x]$], text(size: 9.2pt)[(11.34)],
  [$$], [$= log [∑_x \| x chevron.r chevron.l x \|_X ⊗ p_X \( x \) rho_B^x]$], text(size: 9.2pt)[(11.35)],
  [$$], [$= ∑_x \| x chevron.r chevron.l x \|_X ⊗ log [p_X \( x \) rho_B^x] .$], text(size: 9.2pt)[(11.36)]
)
]
 然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) - "Tr"{rho_(X B) log rho_(X B)}$], text(size: 9.2pt)[],
  [$$], [$= - "Tr"{[∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x] [∑_(x') \| x' chevron.r chevron.l x' \|_X ⊗ log [p_X \( x' \) rho_B^(x')]]}$], text(size: 9.2pt)[(11.37)],
  [$$], [$= - "Tr"{∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ (rho_B^x log [p_X \( x \) rho_B^x])}$], text(size: 9.2pt)[(11.38)],
  [$$], [$= - ∑_x p_X \( x \) "Tr"{rho_B^x log [p_X \( x \) rho_B^x]} .$], text(size: 9.2pt)[(11.39)]
)
]
 考虑 
#eqn("11.40",[$ log [p_X \( x \) rho_B^x] = log (p_X \( x \)) I + log rho_B^x \, $])
 这意味着（11.39）等于 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$- ∑_x p_X \( x \) ["Tr"{rho_B^x log [p_X \( x \)]} + "Tr"{rho_B^x log rho_B^x}]$], text(size: 9.2pt)[(11.41)],
  [$$], [$= - ∑_x p_X \( x \) [log [p_X \( x \)] + "Tr"{rho_B^x log rho_B^x}] .$], text(size: 9.2pt)[(11.42)]
)
]
 这一最后一行等价于定理的陈述。 ]




=== 11.3　条件量子的潜在但不令人满意的定义 熵



条件量子熵起初可能看起来有些难以定义，因为在量子理论中没有正式的条件概率概念。然而，有两种意义可能最接近条件概率的概念，但它们都未能给出令人满意的条件量子熵定义。不过，简单探索这两种概念对我们来说具有启发性。第一种出现在有噪声的量子理论中，第二种出现在净化的量子理论中。

我们发展了第一个概念。考虑一个任意的二分态 $rho_(A B)$。假设 Alice 对她的系统进行完整的投影测量 $Pi ≡ {\| x chevron.r chevron.l x \|}$，其中 ${\| x chevron.r}$ 是一个正交归一基。这一过程会导致一个 集合 ${ p_X \( x \) \, \| x chevron.r chevron.l x \|_A ⊗ rho_B^x }$，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_B^x$], [$≡ frac(1, p_X \( x \)) "Tr"_A {(\| x chevron.r chevron.l x \|_A ⊗ I_B) rho_(A B) (\| x chevron.r chevron.l x \|_A ⊗ I_B)} \,$], text(size: 9.2pt)[(11.43)],
  [$p_X \( x \)$], [$≡ "Tr"{(\| x chevron.r chevron.l x \|_A ⊗ I_B) rho_(A B)} .$], text(size: 9.2pt)[(11.44)]
)
]
 然后可以将密度算符 $rho_B^x$ 理解为依赖于测量结果的条件，这些密度算符描述了 Bob 在已知测量结果情况下的状态。

我们可以潜在地将条件熵定义如下：
#eqn("11.45",[$ H \( B \| A \)_Pi ≡ ∑_x p_X \( x \) H \( rho_B^x \) \, $])
 类似于经典熵在 （10.17）中的定义。这种方法似乎可能导致条件量子熵的有用定义，但问题在于该熵依赖于所选择的测量（符号 $H \( B \| A \)_Pi$ 明确指出了这种依赖性）。在经典世界中不会出现这个问题，因为测量结果的概率本身不依赖于所选择的测量，除非我们对结果进行某种粗粒化。然而，这种对测量的依赖是量子理论的一个基本方面。

然后我们可以尝试通过将条件量子熵定义为对所有可能测量的$H \( B \| A \)_Pi$取最小值，从而去除上述定义对特定测量$Pi$的依赖。这里的直觉可能是，熵应该是在对另一部分进行尽可能最佳测量之后，系统中条件不确定性的最小量。然而，解决了一个问题却引出另一个问题！随着系统变大，这种优化的条件熵现在很难计算，而在经典世界中，如果已知条件概率，计算条件熵是很简单的。上述想法是有用的，但我们暂且搁置它，因为存在一个更简单的条件量子熵定义，它在量子信息理论中起着基础性作用。

条件概率的第二种概念实际上与上述概念类似，尽管我们从纯化的视角来呈现它。考虑一个三方态 $\| psi chevron.r_(A B C)$ 和系统 $A$、$B$、$C$ 的二分切割 $A \| B C$。定理 3.8.1 说明每个二方态都可以进行施密特分解，而状态 $\| psi chevron.r_(A B C)$ 也不例外。因此，我们可以将其施密特分解写为如下形式：
#eqn("11.46",[$ \| psi chevron.r_(A B C) = ∑_x sqrt(p_X \( x \)) \| x chevron.r_A \| phi.alt_x chevron.r_(B C) \, $])
，其中 $p_X \( x \)$ 是某种概率密度，${\| x chevron.r}$ 是系统 $A$ 的正交基，${\| phi.alt_x chevron.r}$ 是系统 $B C$ 的正交基。每个状态 $\| phi.alt_x chevron.r_(B C)$ 都是一个纯二方态，因此我们可以再次对这些状态进行施密特分解：
#eqn("11.47",[$ \| phi.alt_x chevron.r_(B C) = ∑_y sqrt(p_(Y \| X) \( y \| x \)) \| y_x chevron.r_B \| y_x chevron.r_C \, $])
，其中 $p_(Y \| X) \( y \| x \)$ 是依赖于 $x$ 值的某种条件概率分布，${ \| y_x chevron.r_B }$ 和 ${ \| y_x chevron.r_C }$ 是 两者都是依赖于数值 $x$ 的正交归一基。因此，总体状态具有如下形式：
#eqn("11.48",[$ \| psi chevron.r_(A B C) = ∑_(x \, y) sqrt(p_(Y \| X) \( y \| x \) p_X \( x \)) \| x chevron.r_A \| y_x chevron.r_B \| y_x chevron.r_C . $])
 假设 Alice 在基 ${ \| x chevron.r chevron.l x \|_A }$ 上执行完全投影测量。那么 Bob 和 Charlie 系统上的状态为 $\| psi_x chevron.r_(B C)$，而系统 $B$ 或 $C$ 的边际熵为 $H \( sigma_x \)$，其中 $sigma_x ≡ ∑_y p_(Y \| X) \( y \| x \) \| y_x chevron.r chevron.l y_x \|$。我们可能将条件量子熵定义为 
#eqn("11.49",[$ ∑_x p_X \( x \) H \( sigma_x \) . $])
。这个量不像以前那样依赖测量，因为我们只是从 Schmidt 分解中选择测量。但上述条件量子熵的概念存在很多问题：它仅对纯量子态定义，不清楚如何将其应用于双体量子态，以及 Bob 系统在已知 Alice 的情况下的条件熵 鉴于爱丽丝的，查理的情况是相同的（这也许是最奇怪的！）。因此，这种条件概率的概念对于条件量子熵的定义没有用。



=== 11.4　条件量子熵

 #idxterm("冯·诺依曼熵!条件")在量子信息理论中最有用的条件量子熵定义是以下这个简单的定义，它的灵感来自习题 10.3.1 中联合熵与边际熵之间的关系。


#thmbox("定义", "11.4.1", [条件量子熵])[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。 $rho_(A B)$ 的条件量子熵 $H \( A \| B \)_rho$ 等于联合量子熵 $H \( A B \)_rho$ 与边缘熵 $H \( B \)_rho$ 的差：
#eqn("11.50",[$ H \( A \| B \)_rho ≡ H \( A B \)_rho - H \( B \)_rho . $])


]


上述定义是最自然的定义，这既是因为它对于任何二分状态都易于计算，也因为它遵循许多经典条件熵遵循的关系（例如熵链规则和条件化会降低熵）。我们将在接下来的章节中探讨这些关系。现在，我们将“条件化不会增加熵”陈述为以下定理，并在开发一些更多工具后再来证明它。


#thmbox("定理", "11.4.1", [条件反射不会增加熵])[考虑一个二分量子态$rho_(A B)$。那么以下不等式如下 适用于边际熵$H \( A \)_rho$和条件量子 熵 $H \( A \| B \)_rho$：
#eqn("11.51",[$ H \( A \)_rho gt.eq H \( A \| B \)_rho . $])
 我们可以将上述不平等解释为条件反射不能 增加熵，即使调节系统是量子的。 ]




==== 11.4.1　经典-量子态的条件熵



经典–量子态是一个状态的例子，其中条件量子熵的表现如同在经典世界中。假设两方共享一个形式如（11.32）中的经典–量子态$rho_(X B)$。系统$X$是经典的，系统$B$是量子的，并且这些系统之间的相关性完全是经典的，由概率分布$p_X \( x \)$决定。让我们计算该状态的条件量子熵$H \( B \| X \)_rho$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( B \| X \)_rho$], [$= H \( X B \)_rho - H \( X \)_rho$], text(size: 9.2pt)[(11.52)],
  [$$], [$= H \( X \)_rho + ∑_x p_X \( x \) H \( rho_B^x \) - H \( X \)_rho$], text(size: 9.2pt)[(11.53)],
  [$$], [$= ∑_x p_X \( x \) H \( rho_B^x \) .$], text(size: 9.2pt)[(11.54)]
)
]
 第一个等号来自定义 11.4.1。第二个等号来自定理 11.2.2，而最后一个等号是由代数得出的。

上述条件熵的形式与（10.17）中的经典公式完全类似，并且在条件系统是经典系统时成立。



==== 11.4.2　负条件量子熵



在定义 11.4.1 中，条件量子熵的一个性质乍一看似乎违反直觉，那就是它可以为负。这种负值适用于 Alice 和 Bob 之间共享的一个 ebit $\|Phi^(+)⟩_(A B)$。Bob 系统上的边缘态是最大混合态 $pi_B$。因此，边缘熵 $H \( B \)$ 等于一，但联合熵消失，因此条件量子熵 $H \( A \| B \) = - 1$ 亦为负。

我们该如何理解这个结果？嗯，这是经典世界和量子世界之间的基本差异之一，也许正是从信息论角度出发的本质差异。信息论的说法是，我们有时对一个量子系统的整体状态比对其任何一个单独部分的状态更有把握，这也是条件量子熵可以为负的原因。这实际上就是薛定谔对纠缠态所做的同样观察（薛定谔, 1935）:


#quoteblock[“当两个系统，由各自的代表来了解其状态，由于已知的相互作用力而暂时发生物理相互作用，并且在相互影响一段时间后系统再次分离时，那么它们不再能够像以前那样被描述，即不能仅仅通过赋予各自一个代表来描述。我不会称之为单一特征，而是量子力学的特征性特质，是促使其完全脱离经典思维方式的特质。通过相互作用，这两个代表[量子态]已经纠缠在一起。另一种表达这种特殊情况的方式是：对整体的最佳可能认识不一定包括对所有部分的最佳可能认识，即使它们可能完全分离。” 因此实际上能够被“尽可能最好地认识”，即每一个都拥有其自身的一个代表。知识的缺乏绝不是因为相互作用被了解得不充分——至少不是以可以更完全地了解的方式——而是因为相互作用本身。

这些解释可能在理解负条件熵方面有所帮助，但我们是否真正理解某个信息度量的最终检验是，它是否能作为某个操作任务的答案。给条件量子熵提供解释的任务被称为_状态合并_。假设 Alice 和 Bob 共享 $n$ 份双方状态 $rho_(A B)$，其中 $n$ 是一个很大的数，而 $A$ 和 $B$ 是量子比特系统。我们还允许他们自由访问经典辅助信道，但我们要计算他们使用无噪声量子比特信道的次数。Alice 希望通过无噪声量子比特信道将量子比特发送给 Bob，使他收到她的状态份额 $rho_(A B)$，也就是说，使他拥有所有的 $A$ 份额。 天真的做法是让爱丽丝简单地通过无噪声量子比特通道发送她所持有的状态份额，即，她将使用该通道 $n$ 次来发送所有 $n$ 份额。但状态合并协议允许她做得更好，这取决于状态 $rho_(A B)$。如果状态 $rho_(A B)$ 具有正的条件量子熵，她只需要使用无噪声量子比特通道 $≈ n H \( A \| B \)$ 次（我们稍后将证明，对于任何在量子比特系统上的双体态，$H \( A \| B \) lt.eq 1$）。然而，如果条件量子熵为负，她根本不需要使用无噪声量子比特通道，并且在协议结束时，爱丽丝和鲍勃共享 $≈ n H \( A \| B \)$ 个无噪声 ebit！然后，他们可以将这些 ebit 用于未来的通信用途，例如量子传送或超密编码协议（参见第 6 章）。 因此，负条件量子熵意味着爱丽丝和鲍勃获得了未来量子通信的潜力，从操作意义上明确说明了负条件量子熵的含义。#footnote[在 Horodecki、Oppenheim 和 Winter 发表状态合并#idxterm("状态合并")协议（Horodecki 等, 2005）之后，#emph("Bristol Evening Post") 以“科学家知道的比无还少”为有趣标题刊登了关于 Andreas Winter 的报道，这是对条件量子熵可能为负的一个幽默引用。当然，对于外行人来说，这样的标题可能显得有些荒谬，但它确实抓住了这样一个观点：我们对量子系统某一部分的了解可能比对整体的了解还要少。]（我们将在第 22 章中介绍该协议）。


#exer("11.4.1")[ 设 $sigma_(A B C) = rho_(A B) ⊗ tau_C$，其中 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 和 $tau_C ∈ cal(D) \( cal(H)_C \)$。证明 $H \( A \| B \)_rho = H \( A \| B C \)_sigma$。 ]




=== 11.5　连贯信息



条件量子熵的负值在量子信息理论中非常重要，以至于我们甚至有一个信息量和一个特殊符号来表示条件量子熵的负值：


#thmbox("定义", "11.5.1", [相干信息])[ 双系状态 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 的 #idxterm("连贯的信息") 相干信息 $I \( A chevron.r B \)_rho$ 如下：
#eqn("11.55",[$ I \( A chevron.r B \)_rho ≡ H \( B \)_rho - H \( A B \)_rho . $])


]


你应该立即注意到，这个量是定义 11.4.1 中条件量子熵的相反数，但也许更有用的方式是将相干信息不仅仅看作条件量子熵的负值，而是作为其自身的一个信息量来看待。这就是我们为其使用单独符号的原因。“$I$”的存在是因为相干信息是一种衡量量子相关性的数据信息量，就像经典情况下的互信息一样。例如，我们已经看到，一个 ebit 的相干信息等于一。因此，它衡量的是我们对系统的一部分的了解比对其整体的了解少的程度。也许令人惊讶的是，相干信息遵循量子数据处理不等式（在…中讨论） 第 11.9.2 节），这进一步支持了它的符号中存在“$I$”。狄拉克符号“$chevron.r$”的存在表明该量是一个量子信息量，在量子世界中才具有良好的意义。选择“$chevron.r$”而不是“$chevron.l$”还表明了从 Alice 到 Bob 的方向性，当我们开始讨论量子信道的相干信息时，这种符号将更有意义，见第 13 章。


#exer("11.5.1")[ 计算最大纠缠态
#eqn("11.56",[$ \|Phi⟩_(A B) ≡ 1 / sqrt(d) ∑_(i = 1)^d \| i chevron.r_A \| i chevron.r_B . $])
的相干信息$I \( A chevron.r B \)_Phi$ 计算最大相关态
#eqn("11.57",[$ overline(Phi)_(A B) ≡ 1 / d ∑_(i = 1)^d \| i chevron.r chevron.l i \|_A ⊗ \| i chevron.r chevron.l i \|_B . $])
的相干信息$I \( A chevron.r B \)_(overline(Phi))$

]



#exer("11.5.2")[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。考虑将该状态净化到某个环境系统 $\| psi chevron.r_(A B E)$ 的一个纯化 $E$。证明 
#eqn("11.58",[$ I \( A chevron.r B \)_rho = H \( B \)_psi - H \( E \)_psi . $])
 因此，在某种意义上，相干信息衡量了 Bob 的不确定性与环境的不确定性之间的差异。 ]



#exer("11.5.3")[证明#idxterm("冯·诺依曼熵！条件！对偶性") $- H \( A \| B \)_rho = I \( A chevron.r B \)_rho = H \( A \| E \)_psi$ 用于净化 上述练习。 ]


相干信息可以是正的也可以是负的，这取决于我们评估它的双分量状态，但它不可能无限大或无限小。以下定理对其绝对值给出了一个有用的界限。


#thmbox("定理", "11.5.1", none)[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。下列界适用于条件熵 $H \( A \| B \)_rho$ 的绝对值：
#eqn("11.59",[$ lr(|H \( A \| B \)_rho|) lt.eq log dim \( cal(H)_A \) . $])
 当 $rho_(A B) = pi_A ⊗ sigma_B$ 时，界被达到，其中 $pi_A$ 是最大混合态，$sigma_B ∈ cal(D) \( cal(H)_B \)$，以及当 $rho_(A B) = Phi_(A B)$（最大纠缠态）时也达到。 ]



#proofblock[我们首先证明不等式 $H \( A \| B \)_rho lt.eq log dim \( cal(H)_A \)$:
#eqn("11.60",[$ H \( A \| B \)_rho lt.eq H \( A \)_rho lt.eq log dim \( cal(H)_A \) . $])
。 第一个不等式成立是因为条件化会减少熵（定理 11.4.1），第二个不等式成立是因为熵 $H \( A \)_rho$ 的最大值为 $log dim \( cal(H)_A \)$。 现在我们证明不等式 $H \( A \| B \)_rho gt.eq - log dim \( cal(H)_A \)$。考虑状态 $rho_(A B)$ 的一个纯化 $\| psi chevron.r_(E A B)$。 然后我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_rho$], [$= - H \( A \| E \)_psi$], text(size: 9.2pt)[(11.61)],
  [$$], [$gt.eq - H \( A \)_rho$], text(size: 9.2pt)[(11.62)],
  [$$], [$gt.eq - log dim \( cal(H)_A \) .$], text(size: 9.2pt)[(11.63)]
)
]
。 第一个等号来自习题 11.5.3。 第一个和第二个不等式与上一段中的不等式的理由相同。 ]



#exer("11.5.4")[考虑一个三方态 $rho_(A B C)$。 证明 
#eqn("11.64",[$ I \( A chevron.r B C \)_rho = I \( A chevron.r B \| C \)_rho \, $])
 其中 $I \( A chevron.r B \| C \)_rho ≡ H \( B \| C \)_rho - H \( A B \| C \)_rho$ 是 #idxterm("连贯的信息！条件") 条件相干信息。 ]



#exer("11.5.5")[假设我们有一个经典–量子态 $sigma_(X A B)$，其中
#eqn("11.65",[$ sigma_(X A B) = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_(A B)^x \, $])
 $p_X$是在有限字母表 $cal(X)$ 上的概率分布，并且 $sigma_(A B)^x ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 对所有 $x ∈ cal(X)$ 成立。证明 
#eqn("11.66",[$ I \( A chevron.r B X \)_sigma = ∑_x p_X \( x \) I \( A chevron.r B \)_(sigma^x) . $])


]




=== 11.6　量子互信息



在经典世界中，衡量相关性的标准信息量度是互信息，这一量在衡量量子世界中的经典和量子相关性时也起着重要作用。


#thmbox("定义", "11.6.1", [量子互信息])[ 双体态$rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$的量子互信息#idxterm("量子互信息")定义如下：
#eqn("11.67",[$ I \( A \; B \)_rho ≡ H \( A \)_rho + H \( B \)_rho - H \( A B \)_rho . $])


]


对于量子互信息，下列关系成立，类似于经典情形：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$= H \( A \)_rho - H \( A \| B \)_rho$], text(size: 9.2pt)[(11.68)],
  [$$], [$= H \( B \)_rho - H \( B \| A \)_rho .$], text(size: 9.2pt)[(11.69)]
)
]
 这立即导致量子互信息与相干信息之间的下列关系：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$= H \( A \)_rho + I \( A chevron.r B \)_rho$], text(size: 9.2pt)[(11.70)],
  [$$], [$= H \( B \)_rho + I \( B chevron.r A \)_rho .$], text(size: 9.2pt)[(11.71)]
)
]


下面的定理给出了量子互信息的一个基本下界——我们现在仅陈述它，完整的证明稍后给出。


#thmbox("定理", "11.6.1", [量子互信息的非负性])[ #idxterm("量子互信息！非负性")任意双部量子态的量子互信息$rho_(A B)$都是非负的：
#eqn("11.72",[$ I \( A \; B \)_rho gt.eq 0 . $])


]



#exer("11.6.1")[证明量子互信息的非负性意味着条件化不会增加熵（定理 11.4.1）。 ]



#exer("11.6.2")[ 计算最大纠缠态$med Phi_(A B)$的量子互信息$I \( A \; B \)_Phi$。计算最大相关态$med overline(Phi)_(A B)$的量子互信息$I \( A \; B \)_(overline(Phi))$。 ]



#exer("11.6.3")[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。证明以下界适用于量子互信息：
#eqn("11.73",[$ I \( A \; B \)_rho lt.eq 2 log [min {dim \( cal(H)_A \) \, dim \( cal(H)_B \)}] . $])
 什么是一个使该界达到的状态示例？ ]



#exer("11.6.4")[ 考虑一个纯态 $\| psi chevron.r_(R A) ∈ cal(H)_R ⊗ cal(H)_A$。假设一个幺正映射 $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 作用在 $\| psi chevron.r_(R A)$ 的 $A$ 系统上以产生纯态 $\| phi.alt chevron.r_(R B E) ∈ cal(H)_R ⊗ cal(H)_B ⊗ cal(H)_E$。证明 
#eqn("11.74",[$ I \( R \; B \)_phi.alt + I \( R \; E \)_phi.alt = I \( R \; A \)_psi . $])


]



#exer("11.6.5")[ 考虑一个三方纯态 $\| psi chevron.r_(S R A) ∈ cal(H)_S ⊗ cal(H)_R ⊗ cal(H)_A$。假设有一个等距变换 $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 作用在 $A$ 系统的 $\| psi chevron.r_(S R A)$ 上以产生态 $\| phi.alt chevron.r_(S R B E) ∈ cal(H)_S ⊗ cal(H)_R ⊗ cal(H)_B ⊗ cal(H)_E$。证明 
#eqn("11.75",[$ I \( R \; A \)_psi + I \( R \; S \)_psi = I \( R \; B \)_phi.alt + I \( R \; S E \)_phi.alt . $])


]



#exer("11.6.6")[考虑系统 $A B E$ 上的纯态 $\| phi.alt chevron.r_(A B E)$。利用关于双分割 $A \| B E$ 的 Schmidt 分解，我们可以将 $\| phi.alt chevron.r_(A B E)$ 写成如下形式：
#eqn("11.76",[$ \| phi.alt chevron.r_(A B E) = ∑_x sqrt(p_X \( x \)) \| x chevron.r_A ⊗ \| phi.alt_x chevron.r_(B E) \, $])
 其中 ${ \| x chevron.r_A }_(x ∈ cal(X))$ 是系统 $A$ 上的一组正交归一态，而 ${ \| phi.alt_x chevron.r_(B E) }$ 是联合系统 $B E$ 上的一组正交归一态。证明以下关系：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B \)_phi.alt$], [$= 1 / 2 I \( A \; B \)_phi.alt - 1 / 2 I \( A \; E \)_phi.alt \,$], text(size: 9.2pt)[(11.77)],
  [$H \( A \)_phi.alt$], [$= 1 / 2 I \( A \; B \)_phi.alt + 1 / 2 I \( A \; E \)_phi.alt .$], text(size: 9.2pt)[(11.78)]
)
]


]



#exer("11.6.7")[我们通过在基␣␣␣␣␣␣系统中测量基␣获得状态在习题 11.6.6 中的去相干版本$overline(phi.alt)_(A B E)$。现在我们将␣␣␣␣␣␣系统记为␣␣␣␣␣␣系统，因为它在测量后成为一个经典系统：
#eqn("11.79",[$ overline(phi.alt)_(X B E) = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ phi.alt_(B E)^x . $])
 证明以下关系：
#eqn("11.80",[$ I \( A chevron.r B \)_phi.alt = I \( X \; B \)_(overline(phi.alt)) - I \( X \; E \)_(overline(phi.alt)) . $])
 右边的量被称为私人信息，因为在某种意义上，它量化了␣␣␣␣␣␣在对 Bob 可访问的同时对 Eve 保持私密的经典信息。 ]



#exer("11.6.8")[设 $rho_(A_1 B_1) ∈ cal(D) \( cal(H)_(A_1) ⊗ cal(H)_(B_1) \)$ 和 $sigma_(A_2 B_2) ∈ cal(D) \( cal(H)_(A_2) ⊗ cal(H)_(B_2) \)$。 设 $omega_(A_1 B_1 A_2 B_2) ≡ rho_(A_1 B_1) ⊗ sigma_(A_2 B_2)$。证明 $I \( A_1 A_2 \; B_1 B_2 \)_omega = I \( A_1 \; B_1 \)_rho + I \( A_2 \; B_2 \)_sigma$。 ]




==== 11.6.1　Holevo 信息



假设爱丽丝准备了一些经典集合 $cal(E) ≡ {p_X \( x \) \, rho_B^x}$，然后在不告诉鲍勃经典指标 $x$ 的情况下把这个集合交给他。这个集合的期望密度算符是 
#eqn("11.81",[$ rho_B ≡ bb(E)_X {rho_B^X} = ∑_x p_X \( x \) rho_B^x \, $])
，而这个密度算符 $rho_B$ 从鲍勃的角度描述了状态，因为他不知道经典指标 $x$。他的任务是通过对他的系统 $B$ 进行某种测量来确定经典指标 $x$。回想第 10.9.2 节，可达信息量量化了鲍勃在对他的系统 $B$ 进行某种最优测量 ${Lambda_y}$ 后获得的信息：
#eqn("11.82",[$ I_("acc") \( cal(E) \) = max_({Lambda_y}) I \( X \; Y \) \, $])
，其中 $Y$ 是对应测量结果的随机变量。

集合的可获取信息#idxterm("可获取的信息")是什么？一般来说，这个量很难计算，但另一个称为#idxterm("霍列沃信息")霍尔沃信息的量提供了一个有用的上界。集合的霍尔沃信息$chi \( cal(E) \)$是
#eqn("11.83",[$ chi \( cal(E) \) ≡ H \( rho_B \) - ∑_x p_X \( x \) H \( rho_B^x \) . $])
。习题 11.9.2 要求你在我们发展量子互信息的量子数据处理不等式之后证明这个上界。霍尔沃信息描述了经典变量$X$与量子系统$B$之间的关联。


#exer("11.6.9")[考虑以下表示集合 $cal(E)$ 的经典-量子态：
#eqn("11.84",[$ sigma_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x . $])
 证明 Holevo 信息 $chi \( cal(E) \)$ 等于互信息 $I \( X \; B \)_sigma$：
#eqn("11.85",[$ chi \( cal(E) \) = I \( X \; B \)_sigma . $])
 从这个意义上说，经典-量子态的量子互信息 最类似于 Shannon 的经典互信息。 ]



#exer("11.6.10")[#idxterm("冯·诺依曼熵!凹性")利用定理 11.6.1 和习题 11.6.9 的结果证明熵的凹性（性质 11.1.4）。 ]



#exer("11.6.11")[ 设 $sigma_(X B) ∈ cal(D) \( cal(H)_X ⊗ cal(H)_B \)$ 为如下形式的经典-量子态：
#eqn("11.86",[$ sigma_(X B) = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_B^x . $])
#idxterm("霍列沃信息！维数界") 证明以下界对 Holevo 信息成立：
#eqn("11.87",[$ I \( X \; B \)_sigma lt.eq log [min {dim \( cal(H)_X \) \, dim \( cal(H)_B \)}] . $])
 给出一个达到此界的态的例子。 ]




=== 11.7　条件量子互信息



我们将任意三方态的条件量子互信息$I \( A \; B \| C \)_rho$$rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$的定义，与我们在经典情形中的做法类似
#eqn("11.88",[$ I \( A \; B \| C \)_rho ≡ H \( A \| C \)_rho + H \( B \| C \)_rho - H \( A B \| C \)_rho . $])
。在下文中，我们有时将“条件量子互信息”缩写为CQMI。

可以利用上述定义以及量子互信息的定义来证明量子互信息的链式法则。


#thmbox("性质", "11.7.1", [量子互信息的链式法则])[量子互信息#idxterm("量子互信息！链式法则")遵循链式法则：
#eqn("11.89",[$ I \( A \; B C \)_rho = I \( A \; B \)_rho + I \( A \; C \| B \)_rho . $])
链式法则的解释是，我们可以分两步建立$A$与$B C$之间的关联：在第一步中，我们建立$A$与$B$之间的关联，现在$B$可用（因此作为条件），我们建立$A$与$C$之间的关联。 ]



#exer("11.7.1")[ 使用量子互信息的链式法则来证明
#eqn("11.90",[$ I \( A \; B C \)_rho = I \( A C \; B \)_rho + I \( A \; C \)_rho - I \( B \; C \)_rho . $])


]




==== 11.7.1　CQMI的非负性



在经典世界中，条件互信息的非负性可以从互信息的非负性直接得到（回忆 定理 10.6.1）。在量子世界中，条件量子互信息的非负性证明远非显而易见，除非条件系统是经典的（见 习题 11.7.2）。这是一个基础性的结果，这一量的非负性成立是基础性的，因为量子信息理论的很多内容都建立在这个定理之上（实际上，我们可以说这个不等式是量子信息理论的“基石”之一）。它的推论列表包括量子数据处理不等式、量子香农理论中一些加性问题的解答、霍列沃界，以及其他结果。定理 11.7.1 的证明直接来源于 量子相对熵的单调性（定理 11.8.1），我们将在第 12 章中证明。事实上，也可以证明量子相对熵的单调性也可以从强子加性推出，因此这两个熵不等式本质上是等价的陈述。


#thmbox("定理", "11.7.1", [条件量子互信息的非负性])[ 令 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。 则条件量子互信息 #idxterm("量子互信息！条件！非负性") 是非负的：
#eqn("11.91",[$ I \( A \; B \| C \)_rho gt.eq 0 . $])
 该条件等价于习题 11.7.7 中的强次可加性不等式 #idxterm("强次可加性")， 因此我们也将此熵不等式称为强次可加性。 ]



#exer("11.7.2")[考虑一个形式如（11.65）中的经典–量子态 $sigma_(X A B)$。证明以下关系：
#eqn("11.92",[$ I \( A \; B \| X \)_sigma = ∑_x p_X \( x \) I \( A \; B \)_(sigma_x) . $])
 得出结论：在这个条件系统是经典的特殊情况下，条件量子互信息的非负性是显而易见的，只需利用量子互信息的非负性（定理 11.6.1）。 ]



#exer("11.7.3")[设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。证明定理 11.7.1 等价于定理 11.4.1 的以下更强形式：
#eqn("11.93",[$ H \( B \| C \)_rho gt.eq H \( B \| A C \)_rho . $])


]



#exer("11.7.4")[证明如果存在一个恢复通道 $cal(R)_(C arrow.r A C)$，使得 $rho_(A B C) = cal(R)_(C arrow.r A C) \( rho_(B C) \)$ 对于 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$ 成立，则 $H \( B \| C \)_rho = H \( B \| A C \)_rho$。 （我们稍后将看到，这可以加强为“当且仅当”。） ]



#exer("11.7.5")[证明强次可加性意味着条件熵#idxterm("冯·诺依曼熵！条件！凹性")是凹的。也就是说，证明
#eqn("11.94",[$ ∑_x p_X \( x \) H \( A \| B \)_(rho^x) lt.eq H \( A \| B \)_rho \, $])
 其中 $p_X$ 是在有限字母表 $cal(X)$ 上的概率分布，$rho_(A B)^x ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 对所有 $x ∈ cal(X)$ 成立，并且 $rho_(A B) ≡ ∑_x p_X \( x \) rho_(A B)^x$。 ]



#exer("11.7.6")[证明相干信息#idxterm("连贯的信息！凸性")是凸的：
#eqn("11.95",[$ ∑_x p_X \( x \) I \( A chevron.r B \)_(rho^x) gt.eq I \( A chevron.r B \)_rho \, $])
，通过利用上述练习的结果。 ]



#exer("11.7.7")[ 定理 11.7.1 也被称为“强次可加性”，因为它是一个强次可加函数$phi.alt$的例子
#eqn("11.96",[$ phi.alt \( E \) + phi.alt \( F \) gt.eq phi.alt \( E ∩ F \) + phi.alt \( E ∪ F \) . $])
。 设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。证明条件量子互信息的非负性等价于量子熵的以下强次可加性#idxterm("强次可加性")
#eqn("11.97",[$ H \( A C \)_rho + H \( B C \)_rho gt.eq H \( C \)_rho + H \( A B C \)_rho \, $])
： 其中我们将（11.96）中的 $phi.alt$ 看作熵函数 $H$， 将（11.96）中的参数 $E$ 看作 $A C$， 将（11.96）中的参数 $F$ 看作 $B C$。 ]



#exer("11.7.8")[#idxterm("量子互信息！条件！对偶性") 设 $\| psi chevron.r_(A B C D) ∈ cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C ⊗ cal(H)_D$ 为纯态。证明 
#eqn("11.98",[$ I \( A \; B \| C \)_psi = I \( A \; B \| D \)_psi . $])


]



#exer("11.7.9")[ #idxterm("量子互信息！条件！维度界")设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。证明以下维数界：
#eqn("11.99",[$ I \( A \; B \| C \)_rho lt.eq 2 log [min {dim \( cal(H)_A \) \, dim \( cal(H)_B \)}] . $])
 设 $sigma_(X B C) ∈ cal(D) \( cal(H)_X ⊗ cal(H)_B ⊗ cal(H)_C \)$ 是一个经典–量子–量子态，其形式为 
#eqn("11.100",[$ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_(B C)^x . $])
 证明 
#eqn("11.101",[$ I \( X \; B \| C \)_sigma lt.eq log dim \( cal(H)_X \) . $])


]



#exer("11.7.10")[ #idxterm("荒木—利布三角不等式")设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。证明 
#eqn("11.102",[$ lr(|H \( A \)_rho - H \( B \)_rho|) lt.eq H \( A B \)_rho . $])


]




=== 11.8　量子相对熵



量子相对熵是量子信息理论中最重要的熵量之一，主要因为我们可以用它来重新表达前面各节中给出的许多熵。这反过来又使我们能够从相对熵的性质来建立这些量的许多性质。它的定义是经典相对熵定义的自然扩展（参见定义 10.5.2）。在定义它之前，我们需要算符的支撑（support）的概念：


#thmbox("定义", "11.8.1", [核与支撑])[#idxterm("操作员的支持") #idxterm("内核")算子 $A ∈ cal(L) \( cal(H) \, cal(H)' \)$ 的核定义为
#eqn("11.103",[$ ker \( A \) ≡ { \| psi chevron.r ∈ cal(H) : A \| psi chevron.r = 0 } . $])
 $A$ 的支撑是 $cal(H)$ 的子空间，与其核正交：
#eqn("11.104",[$ "supp" \( A \) ≡ ker \( A \)^perp ≡ { \| psi chevron.r ∈ cal(H) : chevron.l psi \| phi.alt chevron.r = 0 #h(1em) ∀ \| phi.alt chevron.r ∈ ker \( A \) } . $])
 如果 $A$ 是厄米的，因此具有谱分解形式 $A = ∑_(i : a_i eq.not 0) a_i \| i chevron.r chevron.l i \|$，则 $"supp" \( A \) = "span"{ \| i chevron.r : a_i eq.not 0 }$。 投影到 $A$ 的支撑上记作
#eqn("11.105",[$ Pi_A ≡ ∑_(i : a_i eq.not 0) \| i chevron.r chevron.l i \| . $])


]



#thmbox("定义", "11.8.2", [量子相对熵])[量子相对熵#idxterm("量子相对熵")$D \( rho bar.v.double sigma \)$在密度算符 $rho ∈ cal(D) \( cal(H) \)$ 和正半定算符 $sigma ∈ cal(L) \( cal(H) \)$ 之间定义如下：
#eqn("11.106",[$ D \( rho bar.v.double sigma \) ≡ "Tr"{ rho [log rho - log sigma] } \, $])
 如果满足以下支撑条件
#eqn("11.107",[$ "supp" \( rho \) subset.eq "supp" \( sigma \) \, $])
， 否则定义为等于 $+ oo$。 ]


这个定义与定义 10.5.2 中的经典定义是一致的。然而，我们应该注意到，可以有几种方式将经典定义推广以获得相对熵的量子定义。例如，可以将
#eqn("11.108",[$ D' \( rho bar.v.double sigma \) = "Tr"{rho log (rho^(1 \/ 2) sigma^(- 1) rho^(1 \/ 2))} \, $])
作为定义，并且它也会简化为定义 10.5.2 中的经典定义。事实上，很容易看出，经典相对熵定义存在无限多种量子推广。那么我们如何确定使用哪个定义是正确的呢？公式（11.106）中给出的定义是量子假设检验情境下有意义的量子信息处理任务的答案（我们在这里不作进一步详细说明，只提到它被称为量子斯坦引理）。此外，这 这个定义概括了我们在本章中给出的量子熵相关量，这些量子熵量又都是有意义的量子信息处理任务的答案。基于这些原因，我们将（11.106）中给出的定义视为_量子相对熵_。回想一下，正是这一推理过程使我们能够在经典情况下将熵和互信息确定为信息的有意义度量。

类似于经典情形，我们可以直观地将量子相对熵视为量子态之间的距离度量。但它在数学意义上并不是严格的距离度量，因为它不对称，而且不遵守三角不等式。

以下命题解释了为什么我们对量子相对熵的定义要具有上述特定的支撑条件：


#thmbox("命题", "11.8.1", none)[ 设 $rho ∈ cal(D) \( cal(H) \)$ 和 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定。量子相对熵与以下极限一致：
#eqn("11.109",[$ D \( rho bar.v.double sigma \) = lim_(epsilon arrow.br 0) D \( rho bar.v.double sigma + epsilon I \) . $])


]



#proofblock[首先观察算子 $sigma + epsilon I$ 的支集等于 $cal(H)$ 对所有 $epsilon > 0$，因此 $D \( rho bar.v.double sigma + epsilon I \)$ 对所有 $epsilon > 0$ 都是有限的。我们将看到，如果满足（11.107），极限是有限的并且与（11.106）一致，否则极限将发散到无穷大。证明这个命题的思想是将 $rho$ 和 $sigma$ 相对于分解 $cal(H) = "supp" \( sigma \) xor ker \( sigma \)$ 表示。令 $Pi_sigma$ 表示在 $"supp" \( sigma \)$ 上的投影，令 $Pi_sigma^perp$ 表示在 $ker \( sigma \)$ 上的投影。因此我们取 
#eqn("11.110",[$ rho = mat(delim: "[", rho_00, rho_01; rho_10, rho_11) \, sigma = mat(delim: "[", sigma_0, 0; 0, 0) . $])


首先假设（11.107）中的支撑条件得到满足。那么这意味着$rho_01 = rho_10^dagger = 0$和$rho_11 = 0$。观察
#eqn("11.111",[$ D \( rho bar.v.double sigma + epsilon I \) = "Tr"{rho log rho} - "Tr"{rho log (sigma + epsilon I)} . $])
。对于任何$rho$，第一个项都是有限的，因此我们应当专注于第二个项，因为问题可能出现在这里。然后
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{rho log (sigma + epsilon I)}$], [$= "Tr"{mat(delim: "[", rho_00, 0; 0, 0) log mat(delim: "[", sigma_0 + epsilon Pi_sigma, 0; 0, epsilon Pi_sigma^perp)}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{mat(delim: "[", rho_00, 0; 0, 0) mat(delim: "[", log (sigma_0 + epsilon Pi_sigma), 0; 0, log (epsilon Pi_sigma^perp))}$], text(size: 9.2pt)[(11.112)],
  [$$], [$= "Tr"{rho_00 log (sigma_0 + epsilon Pi_sigma)} + "Tr"{0 dot.op log (epsilon Pi_sigma^perp)}$], text(size: 9.2pt)[(11.113)],
  [$$], [$= "Tr"{rho_00 log (sigma_0 + epsilon Pi_sigma)} .$], text(size: 9.2pt)[(11.114)]
)
]
。取极限$epsilon arrow.br 0$，我们得到
#eqn("11.115",[$ lim_(epsilon arrow.br 0) "Tr"{rho_00 log (sigma_0 + epsilon Pi_sigma)} = "Tr"{rho_00 log sigma_0} = "Tr"{rho log sigma} . $])
。所以我们可以得出结论，
#eqn("11.116",[$ lim_(epsilon arrow.br 0) D \( rho bar.v.double sigma + epsilon I \) = "Tr"{rho log rho} - "Tr"{rho log sigma} \, $])
在这种情况下成立。

现在假设 （11.107） 中的支撑条件为 不满意。然后$rho_11 eq.not 0$，我们发现
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{rho log (sigma + epsilon I)}$], [$= "Tr"{mat(delim: "[", rho_00, rho_01; rho_10, rho_11) mat(delim: "[", log (sigma_0 + epsilon Pi_sigma), 0; 0, log (epsilon Pi_sigma^perp))}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{rho_00 log (sigma_0 + epsilon Pi_sigma)} + "Tr"{rho_11 dot.op log (epsilon Pi_sigma^perp)} \,$], text(size: 9.2pt)[(11.117)]
)
]
 因此 $lim_(epsilon arrow.br 0) D \( rho bar.v.double sigma + epsilon I \) = + oo$，前提是 $lim_(epsilon arrow.br 0) [- log epsilon] = + oo$。 ]


量子信息理论中最基本的熵不等式之一是量子相对熵的单调性。当量子相对熵的参数是量子态时，这个熵不等式的物理解释是，当噪声作用于量子态时，量子态变得不那么可区分。我们将在第12章给出该定理的证明，同时也将在该章中建立其一个加强形式。


#thmbox("定理", "11.8.1", [量子相对熵的单调性])[设 $rho ∈ cal(D) \( cal(H) \)$、$sigma ∈ cal(L) \( cal(H) \)$ 为半正定，且 $cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$ 为量子通道。如果我们对 $rho$ 和 $sigma$ 应用相同的量子通道 $cal(N)$，量子相对熵 #idxterm("量子相对熵！单调性") 只能减小或保持不变：
#eqn("11.118",[$ D \( rho bar.v.double sigma \) gt.eq D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \) . $])


]


定理 11.8.1 然后在某些情况下意味着量子相对熵的非负性。


#thmbox("定理", "11.8.2", [非负性])[ 设 $rho ∈ cal(D) \( cal(H) \)$，且 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定且满足 $"Tr"{ sigma } lt.eq 1$。则 #idxterm("量子相对熵！非负性") 量子相对熵 $D \( rho bar.v.double sigma \)$ 是非负的：
#eqn("11.119",[$ D \( rho bar.v.double sigma \) gt.eq 0 \, $])
，并且 $D \( rho bar.v.double sigma \) = 0$ 当且仅当 $rho = sigma$。 ]



#proofblock[定理的第一部分可以通过应用定理 11.8.1 得出，将量子通道取为迹出映射。我们于是有 
#eqn("11.120",[$ D \( rho bar.v.double sigma \) gt.eq D \( "Tr"{ rho } bar.v.double "Tr"{ sigma } \) = "Tr"{ rho } log #h(-0.17em) (frac("Tr"{ rho }, "Tr"{ sigma })) gt.eq 0 . $])
 如果 $rho = sigma$，那么条件（11.107）中的支撑条件得到满足，并代入（11.106）得出 $D \( rho bar.v.double sigma \) = 0$。现在假设 $D \( rho bar.v.double sigma \) = 0$。这意味着上述不等式被饱和，因此 $"Tr"{ sigma } = "Tr"{ rho } = 1$，从而 $sigma$ 是一个密度算符。设 $cal(M)$ 为任意测量通道。根据量子相对熵的单调性（定理 11.8.1），我们可以得出 $D \( cal(M) \( rho \) bar.v.double cal(M) \( sigma \) \) = 0$。经典相对熵非负性的等式条件（定理 10.7.1）反过来又意味着 $cal(M) \( rho \) = cal(M) \( sigma \)$。现在由于该等式对于任何可能的测量通道都成立，我们可以得出 $rho = sigma$。（例如，我们 可以将$cal(M)$作为迹距的最优测量值，这使我们得出结论：$max_(cal(M)) lr(bar.v.double cal(M) \( rho \) - cal(M) \( sigma \) bar.v.double)_1 = lr(bar.v.double rho - sigma bar.v.double)_1 = 0$，因此得出$rho = sigma$。）]




==== 11.8.1　从量子相对熵导出其他熵



在某种意义上，量子相对熵是量子信息理论中其他熵的“母量”，例如量子熵、条件量子熵、量子互信息以及条件量子互信息。以下练习探讨了这些关系。解决其中一些练习的主要工具是量子相对熵的非负性。


#exer("11.8.1")[设 $P_A ∈ cal(L) \( cal(H)_A \)$ 和 $Q_B ∈ cal(L) \( cal(H)_B \)$ 为半正定算子。证明以下恒等式成立：
#eqn("11.121",[$ log (P_A ⊗ Q_B) = log (P_A) ⊗ I_B + I_A ⊗ log (Q_B) . $])


]



#exer("11.8.2")[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。证明以下恒等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$= D \( rho_(A B) bar.v.double rho_A ⊗ rho_B \)$], text(size: 9.2pt)[(11.122)],
  [$$], [$= min_(sigma_B) D \( rho_(A B) bar.v.double rho_A ⊗ sigma_B \)$], text(size: 9.2pt)[(11.123)],
  [$$], [$= min_(omega_A) D \( rho_(A B) bar.v.double omega_A ⊗ rho_B \)$], text(size: 9.2pt)[(11.124)],
  [$$], [$= min_(omega_A \, sigma_B) D \( rho_(A B) bar.v.double omega_A ⊗ sigma_B \) \,$], text(size: 9.2pt)[(11.125)]
)
]
 其中优化是针对 $omega_A ∈ cal(D) \( cal(H)_A \)$ 和 $sigma_B ∈ cal(D) \( cal(H)_B \)$。 ]



#exer("11.8.3")[ 令 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。证明以下恒等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B \)_rho$], [$= D \( rho_(A B) bar.v.double I_A ⊗ rho_B \)$], text(size: 9.2pt)[(11.126)],
  [$$], [$= min_(sigma_B ∈ cal(D) \( cal(H)_B \)) D \( rho_(A B) bar.v.double I_A ⊗ sigma_B \) .$], text(size: 9.2pt)[(11.127)]
)
]
 注意，这些等价于
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_rho$], [$= - D \( rho_(A B) bar.v.double I_A ⊗ rho_B \)$], text(size: 9.2pt)[(11.128)],
  [$$], [$= - min_(sigma_B ∈ cal(D) \( cal(H)_B \)) D \( rho_(A B) bar.v.double I_A ⊗ sigma_B \) .$], text(size: 9.2pt)[(11.129)]
)
]


]



#exer("11.8.4")[ 【CQMI 与相对熵】设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。设 $omega_(A B C)$ 为下列正半定算符：
#eqn("11.130",[$ omega_(A B C) ≡ 2^([log rho_(A C) + log rho_(B C) - log rho_C]) \, $])
 其中如果未写明则默认为单位算符（例如，$rho_(B C)$ 是 $I_A ⊗ rho_(B C)$ 的简写）。证明 
#eqn("11.131",[$ I \( A \; B \| C \)_rho = D \( rho_(A B C) bar.v.double omega_(A B C) \) . $])


]



#exer("11.8.5")[设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。 证明以下维数界：
#eqn("11.132",[$ I \( A chevron.r B C \)_rho lt.eq I \( A C chevron.r B \)_rho + log dim \( cal(H)_C \) . $])
 （提示：一种方法是使用公式（11.127）。另一种方法是使用链式法则和之前的维数界。） ]



#thmbox("推论", "11.8.1", [量子熵的次可加性])[ 对于一个双体态$rho_(A B)$，量子熵#idxterm("冯·诺依曼熵!次可加性")是次可加的：
#eqn("11.133",[$ H \( A \)_rho + H \( B \)_rho gt.eq H \( A B \)_rho . $])


]



#proofblock[熵的次可加性等价于量子互信息的非负性。我们可以利用习题 11.8.2 的结果以及量子相对熵的非负性（定理 11.8.2）来证明非负性。 ]




==== 11.8.2　量子相对熵的数学性质



本节包含量子相对熵的几个辅助数学性质，包括其等距不变性、张量积状态的可加性、以及其在经典-量子状态下的形式（这些内容留作练习）。另外，还给出了两个在相对熵计算中常用的性质。


#exer("11.8.6")[ #idxterm("量子相对熵！等距不变性")设 $rho ∈ cal(D) \( cal(H) \)$ 和 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定。证明量子相对熵对于一个等距变换 $U : cal(H) arrow.r cal(H)'$:
#eqn("11.134",[$ D \( rho bar.v.double sigma \) = D \( U rho U^dagger bar.v.double U sigma U^dagger \) . $])
 是不变的

]



#exer("11.8.7")[ #idxterm("量子相对熵！可加性")设 $rho_1 ∈ cal(D) \( cal(H)_1 \)$ 和 $rho_2 ∈ cal(D) \( cal(H)_1 \)$ 为密度算符，且 $sigma_1 ∈ cal(L) \( cal(H)_1 \)$ 和 $sigma_2 ∈ cal(L) \( cal(H)_2 \)$ 为正半定算符。证明量子相对熵在以下意义下是可加的：
#eqn("11.135",[$ D \( rho_1 ⊗ rho_2 bar.v.double sigma_1 ⊗ sigma_2 \) = D \( rho_1 bar.v.double sigma_1 \) + D \( rho_2 bar.v.double sigma_2 \) . $])
 我们可以对上述可加性关系进行归纳应用，以得出
#eqn("11.136",[$ D \( rho^(⊗ n) bar.v.double sigma^(⊗ n) \) = n D \( rho bar.v.double sigma \) \, $])
 对 $rho ∈ cal(D) \( cal(H) \)$ 和 $sigma ∈ cal(L) \( cal(H) \)$ 为正半定算符成立。 ]



#exer("11.8.8")[ #idxterm("量子相对熵！用于经典-量子态")证明经典-量子态之间的量子相对熵 $rho_(X B)$ 和 $sigma_(X B)$ 如下：
#eqn("11.137",[$ D \( rho_(X B) bar.v.double sigma_(X B) \) = ∑_x p \( x \) D \( rho_B^x bar.v.double sigma_B^x \) + D \( p parallel q \) \, upright("where") $])

#eqn("11.138",[$ rho_(X B) ≡ ∑_x p \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x \, sigma_(X B) ≡ ∑_x q \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_B^x \, $])
 其中 $p$ 和 $q$ 是在有限字母表 $cal(X)$ 上的概率分布， $rho_B^x ∈ cal(D) \( cal(H)_B \)$ 对所有 $x ∈ cal(X)$ 成立，并且 $sigma_B^x ∈ cal(L) \( cal(H)_B \)$ 对所有 $x ∈ cal(X)$ 是半正定的。 ]



#exer("11.8.9")[ 设 $a \, b > 0$、$rho ∈ cal(D) \( cal(H) \)$ 和 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定矩阵。证明 
#eqn("11.139",[$ D \( a rho bar.v.double b sigma \) = a [D \( rho bar.v.double sigma \) + log (a \/ b)] . $])
。 （注意，我们只定义了量子相对熵要求其第一个参数为密度算符，但更一般地可以允许第一个参数为半正定矩阵。） ]



#thmbox("命题", "11.8.2", none)[ 设 $rho ∈ cal(D) \( cal(H) \)$ 和 $sigma \, sigma' ∈ cal(L) \( cal(H) \)$ 为半正定。 假设 $sigma lt.eq sigma'$。那么 
#eqn("11.140",[$ D \( rho bar.v.double sigma' \) lt.eq D \( rho bar.v.double sigma \) . $])


]



#proofblock[假设 $sigma lt.eq sigma'$ 等价于 $sigma' - sigma$ 是正半定的。然后下面的算子是正半定的：$sigma ⊗ \| 0 chevron.r chevron.l 0 \|_X + (sigma' - sigma) ⊗ \| 1 chevron.r chevron.l 1 \|_X$， 因此 
#eqn("11.141",[$ D \( rho bar.v.double sigma \) = D \( rho ⊗ \| 0 chevron.r chevron.l 0 \|_X bar.v.double [sigma ⊗ \| 0 chevron.r chevron.l 0 \|_X + (sigma' - sigma) ⊗ \| 1 chevron.r chevron.l 1 \|_X] \) \, $])
，这是通过直接计算得到的（基本上与解决习题 11.8.8 使用的推理相同）。 根据量子相对熵的单调性（定理 11.8.1），丢弃系统 $X$ 后量子相对熵不会增加，因此 
#eqmulti("11.142",[$ D \( rho ⊗ \| 0 chevron.r chevron.l 0 \|_X bar.v.double [sigma ⊗ \| 0 chevron.r chevron.l 0 \|_X + (sigma' - sigma) ⊗ \| 1 chevron.r chevron.l 1 \|_X] \)\
gt.eq D \( rho bar.v.double [sigma + (sigma' - sigma)] \) = D \( rho bar.v.double sigma' \) \, $])
，从而完成证明。 ]




=== 11.9　量子熵不等式



量子相对熵的单调性作为推论包含了量子信息理论中许多重要的熵不等式（但请记住，其中一些也同样意味着量子相对熵的单调性）。


#thmbox("推论", "11.9.1", none)[ 【强子可加性】 #idxterm("强次可加性")设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。量子熵具有强子可加性，其意义如下：
#eqn("11.143",[$ H \( A C \)_rho + H \( B C \)_rho gt.eq H \( A B C \)_rho + H \( C \)_rho . $])


]



#proofblock[考虑来自习题 11.7.7 的内容 
#eqn("11.144",[$ I \( A \; B \| C \)_rho = H \( A C \)_rho + H \( B C \)_rho - H \( A B C \)_rho - H \( C \)_rho \, $])
 因此 
#eqn("11.145",[$ I \( A \; B \| C \)_rho = H \( B \| C \)_rho - H \( B \| A C \)_rho . $])
 由习题 11.8.3，我们知道 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$- H \( B \| A C \)_rho$], [$= D \( rho_(A B C) bar.v.double I_B ⊗ rho_(A C) \) \,$], text(size: 9.2pt)[(11.146)],
  [$H \( B \| C \)_rho$], [$= - D \( rho_(B C) bar.v.double I_B ⊗ rho_C \) .$], text(size: 9.2pt)[(11.147)]
)
]
 然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho_(A B C) bar.v.double I_B ⊗ rho_(A C) \)$], [$gt.eq D \( "Tr"_A { rho_(A B C) } bar.v.double "Tr"_A { I_B ⊗ rho_(A C) } \)$], text(size: 9.2pt)[(11.148)],
  [$$], [$= D \( rho_(B C) bar.v.double I_B ⊗ rho_C \) .$], text(size: 9.2pt)[(11.149)]
)
]
 这个不等式是量子相对熵单调性的结果（定理 11.8.1），取 $rho = rho_(A B C)$, $sigma = I_B ⊗ rho_(A C)$, 和 $cal(N) = "Tr"_A$。 根据（11.144）–（11.147），（11.148）–（11.149）中的不等式等价于推论陈述中的不等式。 ]



#thmbox("推论", "11.9.2", [量子相对熵的联合凸性])[设 $p_X$ 是在有限字母表 $cal(X)$ 上的概率分布，且对所有 $x ∈ cal(X)$ 有 $rho^x ∈ cal(D) \( cal(H) \)$，并且对所有 $x ∈ cal(X)$ 有 $sigma^x ∈ cal(L) \( cal(H) \)$ 为半正定。设 $overline(rho) ≡ ∑_x p_X \( x \) rho^x$ 和 $overline(sigma) ≡ ∑_x p_X \( x \) sigma^x$。量子相对熵 #idxterm("量子相对熵！联合凸性") 在其参数上是联合凸的：
#eqn("11.150",[$ ∑_x p_X \( x \) D \( rho^x bar.v.double sigma^x \) gt.eq D \( overline(rho) bar.v.double overline(sigma) \) . $])


]



#proofblock[考虑以下形式的经典-量子态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x \,$], text(size: 9.2pt)[(11.151)],
  [$sigma_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_B^x .$], text(size: 9.2pt)[(11.152)]
)
]
 注意 $overline(rho) = rho_B$ 和 $overline(sigma) = sigma_B$。 然后 
#eqn("11.153",[$ ∑_x p_X \( x \) D \( rho_B^x bar.v.double sigma_B^x \) = D \( rho_(X B) bar.v.double sigma_(X B) \) gt.eq D \( rho_B bar.v.double sigma_B \) . $])
 该等式来源于习题 11.8.8，不等式则来源于量子相对熵的单调性 （定理 11.8.1），其中我们取通道为对系统 $X$ 的部分迹。 ]



#thmbox("推论", "11.9.3", [幺元信道增加熵])[设 $rho ∈ cal(D) \( cal(H) \)$ 并且 $cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H) \)$ 是一个幺元量子信道 (见 定义 4.4.7)。则 
#eqn("11.154",[$ H \( cal(N) \( rho \) \) gt.eq H \( rho \) . $])


]



#proofblock[考虑到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( rho \)$], [$= - D \( rho bar.v.double I \) \,$], text(size: 9.2pt)[(11.155)],
  [$H \( cal(N) \( rho \) \)$], [$= - D \( cal(N) \( rho \) bar.v.double I \) = - D \( cal(N) \( rho \) bar.v.double cal(N) \( I \) \) \,$], text(size: 9.2pt)[(11.156)]
)
]
 其中在最后的等式中，我们使用了$cal(N)$是一个幺量子通道。 （11.154）中的不等式是量子相对熵单调性的结果（定理 11.8.1），因为$D \( rho bar.v.double I \) gt.eq D \( cal(N) \( rho \) bar.v.double cal(N) \( I \) \)$。 ]


当我们相对于某个去相干基完全去相干一个密度算符 $rho$ 时，便出现了酉通道的一个特定例子。设 $omega$ 表示 $rho$ 的去相干版本：
#eqn("11.157",[$ omega ≡ Delta_Y \( rho \) = ∑_y \| y chevron.r chevron.l y \| rho \| y chevron.r chevron.l y \| . $])
。 那么完全去相干状态的熵 $H \( omega \)$ 永远不会小于原始状态的熵 $H \( rho \)$。更一般地，如果我们有一组投影算符 ${ Pi_x }$ 满足 $∑_x Pi_x = I$，那么通道 $rho arrow.r ∑_x Pi_x rho Pi_x$ 是酉的，因此 
#eqn("11.158",[$ H (∑_x Pi_x rho Pi_x) gt.eq H \( rho \) . $])
。

量子相对熵本身并不是一种距离度量，但它实际上给出了两个量子态之间迹距离的有用上界。这个结果被称为量子Pinsker不等式。因此，从这个意义上讲，我们可以把量子相对熵看作是可与距离度量相比较的——如果两个量子态之间的量子相对熵很小，那么它们的迹距离也很小。我们可以将量子Pinsker不等式视为量子相对熵非负性陈述（定理 11.8.2）的一个改进。


#thmbox("定理", "11.9.1", [量子 Pinsker 不等式])[ #idxterm("Pinsker 不等式！量子")设 $rho ∈ cal(D) \( cal(H) \)$ 并且 $sigma ∈ cal(L) \( cal(H) \)$ 是正半定的，使得 $"Tr"{ sigma } lt.eq 1$。那么 
#eqn("11.159",[$ D \( rho bar.v.double sigma \) gt.eq frac(1, 2 ln 2) lr(bar.v.double rho - sigma bar.v.double)_1^2 . $])


]



#proofblock[这是经典Pinsker不等式(定理 10.8.1)的直接结果，以及测量能够达到迹距离的事实(见习题 9.1.10)。为了得到子归一化$sigma$的结论，我们在Hilbert空间$cal(H)$上添加了一个额外维度。设$rho' ≡ rho xor [0]$和$sigma' ≡ sigma xor [1 - "Tr"{ sigma }]$，使得$sigma'$是一个密度算符。设$cal(M)$表示一个测量通道，它可以实现$rho'$和$sigma'$的迹距离(见习题 9.1.10)。那么
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \)$], [$= D \( rho' bar.v.double sigma' \)$], text(size: 9.2pt)[(11.160)],
  [$$], [$gt.eq D \( cal(M) \( rho' \) bar.v.double cal(M) \( sigma' \) \)$], text(size: 9.2pt)[(11.161)],
  [$$], [$gt.eq frac(1, 2 ln 2) lr(bar.v.double cal(M) \( rho' \) - cal(M) \( sigma' \) bar.v.double)_1^2$], text(size: 9.2pt)[(11.162)],
  [$$], [$= frac(1, 2 ln 2) lr(bar.v.double rho' - sigma' bar.v.double)_1^2$], text(size: 9.2pt)[(11.163)],
  [$$], [$= frac(1, 2 ln 2) [lr(bar.v.double rho - sigma bar.v.double)_1 + \( 1 - "Tr"{ sigma } \)]^2$], text(size: 9.2pt)[(11.164)],
  [$$], [$gt.eq frac(1, 2 ln 2) lr(bar.v.double rho - sigma bar.v.double)_1^2 .$], text(size: 9.2pt)[(11.165)]
)
]
 第一个不等式是量子相对熵单调性(定理 11.8.1)的结果。第二个不等式来自经典Pinsker不等式(定理 10.8.1)。第二个等号成立是因为我们选择测量通道$cal(M)$以实现迹距离。 ]




==== 11.9.1　量子熵不等式的等价



我们已经看到量子相对熵的单调性（定理 11.8.1）如何推导出量子信息论中的许多重要熵不等式。然而，不那么显而易见的是，其中一些其他熵不等式也能推导出量子相对熵的单调性。因此，我们可以说，这些熵不等式共同构成了量子信息论的一条“规律”，即在量子信道作用下，信息、相关性或可区分性减小，或者在量子信道作用于条件系统时条件不确定性增加。我们在下列定理中形式化了这种等价性：


#thmbox("定理", "11.9.2", none)[ 下列陈述是等价的， 也就是说，可以从其中一个陈述出发证明其他陈述:


#listblock((
li([1.], [量子相对熵相对于量子而言是单调的 通道：$D \( rho bar.v.double sigma \) gt.eq D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$，其中$rho \, sigma ∈ cal(D) \( cal(H) \)$，而$cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$为a 量子通道。]),
li([2.], [量子相对熵对于部分迹是单调的：$D \( rho_(A B) bar.v.double sigma_(A B) \) gt.eq D \( rho_B bar.v.double sigma_B \)$，其中 $rho_(A B) \, sigma_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。]),
li([3.], [量子相对熵是联合凸的：$∑_x p_X \( x \) D \( rho^x bar.v.double sigma^x \) gt.eq D \( overline(rho) bar.v.double overline(sigma) \)$， 其中 $p_X$ 是有限字母表上的概率分布 $cal(X)$， $rho^x \, sigma^x ∈ cal(D) \( cal(H) \)$ 适用于所有人 $x ∈ cal(X)$、$rho ≡ ∑_x p_X \( x \) rho^x$、以及$sigma ≡ ∑_x p_X \( x \) sigma^x$。]),
li([4.], [条件量子互信息是非负的：$I \( A \; B \| C \)_rho gt.eq 0$，其中 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。]),
li([5.], [条件量子熵是凹的：$H \( A \| B \)_rho gt.eq ∑_x p_X \( x \) H \( A \| B \)_(rho^x)$，其中$p_X$是 上的一个概率分布 有限字母表 $cal(X)$，$rho_(A B)^x ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 对所有 $x ∈ cal(X)$ 和 $rho_(A B) ≡ ∑_x p_X \( x \) rho_(A B)^x$。]),
))
 ]



#proofblock[我们已经从 1 出发证明了 2-4，并且也从 4 证明了 5（其中一些留作练习），所以剩下的就是从其他命题倒推回到 1。考虑我们可以使用 Stinespring 扩张定理从 2 得到 1。也就是说，设 $U : cal(H) arrow.r cal(H)' ⊗ cal(H)_E$ 为通道 $cal(N)$ 的一个等距扩展。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \)$], [$= D \( U rho U^dagger bar.v.double U sigma U^dagger \)$], text(size: 9.2pt)[(11.166)],
  [$$], [$gt.eq D \( "Tr"_E { U rho U^dagger } bar.v.double "Tr"_E { U sigma U^dagger } \)$], text(size: 9.2pt)[(11.167)],
  [$$], [$= D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \) .$], text(size: 9.2pt)[(11.168)]
)
]
。 第一个等号来自量子相对熵对于等距变换的不变性（习题 11.8.6）。不等号来自对部分迹的单调性（根据假设），而最后一个等号来自于 $U$ 是 $cal(N)$ 的等距扩展的事实。

我们也可以通过相关的方法从3得到1。设$d = dim \( cal(H)_E \)$和${V_E^i}$为环境系统$E$的一组Heisenberg–Weyl幺正算符。考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$], [$= D \( cal(N) \( rho \) ⊗ pi_E bar.v.double cal(N) \( sigma \) ⊗ pi_E \)$], text(size: 9.2pt)[(11.169)],
  [$$], [$= D (1 / d^2 ∑_i V_E^i U rho U^dagger (V_E^i)^dagger mid(bar.v.double) 1 / d^2 ∑_i V_E^i U sigma U^dagger (V_E^i)^dagger)$], text(size: 9.2pt)[(11.170)],
  [$$], [$lt.eq 1 / d^2 ∑_i D \( V_E^i U rho U^dagger (V_E^i)^dagger bar.v.double V_E^i U sigma U^dagger (V_E^i)^dagger \)$], text(size: 9.2pt)[(11.171)],
  [$$], [$= D \( rho bar.v.double sigma \) .$], text(size: 9.2pt)[(11.172)]
)
]
。第一个等号来自量子相对熵的可加性（习题11.8.7）以及$D \( pi_E bar.v.double pi_E \) = 0$的事实。第二个等号来自以下事实：随机应用Heisenberg–Weyl幺正算符等价于一个信道，该信道将系统$E$舍弃，并用$pi_E$替换（见习题4.7.6）。不等号来自联合凸性（根据假设），最后一个等号来自量子相对熵对等距变换的不变性（习题11.8.6）。

我们现在展示条件熵的凹性意味着量子相对熵的单调性，这具有最复杂的证明。在此之前，我们需要一个来自矩阵分析的有些高级的定理。假设 $f$ 是在某个自伴算子 $A$ 的谱的开放邻域上可微的函数。那么它在 $A$ 的导数 $D f$ 由 
#eqn("11.173",[$ D f \( A \) : K arrow.r ∑_(lambda \, eta) f^([1]) \( lambda \, eta \) P_A \( lambda \) K P_A \( eta \) \, $])
 给出，其中 $A = ∑_lambda lambda P_A \( lambda \)$ 是 $A$ 的谱分解，$f^([1])$ 是所谓的第一差分函数。特别地，如果 $x mapsto A \( x \) ∈ cal(L) \( cal(H) \)$（其中 $A \( x \)$ 为半正定）是在 $bb(R)$ 的某个开区间上可微的函数，导数为 $A'$，则 
#eqn("11.174",[$ frac(d, d x) f \( A \( x \) \) = ∑_(lambda \, eta) f^([1]) \( lambda \, eta \) P_(A \( x \)) \( lambda \) A' \( x \) P_(A \( x \)) \( eta \) \, $])
，从而 
#eqn("11.175",[$ frac(d, d x) upright("Tr") {f \( A \( x \) \)} = upright("Tr") {f' \( A \( x \) \) A' \( x \)} . $])
 注意（11.175）与普通的链式法则惊人地相似。因此如果 $A \( x \) = A + x B$，则 
#eqn("11.176",[$ frac(d, d x) upright("Tr") {f \( A \( x \) \)} = upright("Tr") {f' \( A \( x \) \) B} \, $])
 这是我们需要进行的主要公式。在接下来的内容中，我们将采用$A \( x \) = sigma_(A B) + x rho_(A B)$，其中$rho_(A B) \, sigma_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$和$x > 0$。如果我们没有$"supp" \( rho_(A B) \) subset.eq "supp" \( sigma_(A B) \)$，那么我们可以取$sigma'_(A B) ≡ \( 1 - epsilon \) sigma_(A B) + epsilon pi_(A B)$作为$epsilon ∈ \( 0 \, 1 \)$并$pi_(A B)$最大混合态。完成此操作后，我们可以在最后取$epsilon arrow.r 0$的极限。我们还利用了一个标准事实，即函数$f : X arrow.r X^(- 1)$在可逆密度算子的集合上处处可微，并且在可逆$X$处，其导数为$f' \( X \) : Y arrow.r - X^(- 1) Y X^(- 1)$。考虑条件熵是齐次的，即
#eqn("11.177",[$ H \( A \| B \)_(x G) = x H \( A \| B \)_G \, $])
，其中$G_(A B) ∈ cal(L) \( cal(H)_A ⊗ cal(H)_B \)$是一个半正定算子。设
#eqn("11.178",[$ xi_(Y A B) ≡ frac(1, x + 1) \| 0 chevron.r chevron.l 0 \|_Y ⊗ sigma_(A B) + frac(x, x + 1) \| 1 chevron.r chevron.l 1 \|_Y ⊗ rho_(A B) . $])
。由条件熵的齐次性和凹性（根据假设取5为真）可得
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_(sigma + x rho)$], [$= \( x + 1 \) H \( A \| B \)_xi$], text(size: 9.2pt)[(11.179)],
  [$$], [$gt.eq \( x + 1 \) [frac(1, x + 1) H \( A \| B \)_sigma + frac(x, x + 1) H \( A \| B \)_rho]$], text(size: 9.2pt)[(11.180)],
  [$$], [$= H \( A \| B \)_sigma + x H \( A \| B \)_rho .$], text(size: 9.2pt)[(11.181)]
)
]
。对上述不等式进行操作后得到
#eqn("11.182",[$ frac(H \( A \| B \)_(sigma + x rho) - H \( A \| B \)_sigma, x) gt.eq H \( A \| B \)_rho \, $])
。 取极限为$x arrow.br 0$给出
#eqn("11.183",[$ lim_(x arrow.br 0) frac(H \( A \| B \)_(sigma + x rho) - H \( A \| B \)_sigma, x) = frac(d, d x) H \( A \| B \)_(sigma + x rho)\|_(x = 0) gt.eq H \( A \| B \)_rho . $])
。我们现在在左侧计算极限。因此我们考虑
#eqmulti("11.184",[$ frac(d, d x) H \( A \| B \)_(sigma + x rho) = frac(d, d x) [- "Tr"{(sigma_(A B) + x rho_(A B)) log (sigma_(A B) + x rho_(A B))}]\
+ frac(d, d x) "Tr"{(sigma_B + x rho_B) log (sigma_B + x rho_B)} . $])
 我们通过$frac(d, d y) [g \( y \) log g \( y \)] = [log g \( y \) + 1] g' \( y \)$（利用二进制对数计算至最大缩放因子$ln 2$）和（（11.176））来求得
#eqn("11.185",[$ frac(d, d x) "Tr"{(sigma_(A B) + x rho_(A B)) log (sigma_(A B) + x rho_(A B))} = "Tr"{[log (sigma_(A B) + x rho_(A B)) + I_(A B)] rho_(A B)} \, $])
，使得
#eqn("11.186",[$ frac(d, d x) H \( A \| B \)_(sigma + x rho) = - "Tr"{rho_(A B) log (sigma_(A B) + x rho_(A B))} + "Tr"{rho_B log (sigma_B + x rho_B)} \, $])
，因此
#eqn("11.187",[$ frac(d, d x) H \( A \| B \)_(sigma + x rho)\|_(x = 0) = - "Tr"{rho_(A B) log sigma_(A B)} + "Tr"{rho_B log sigma_B} . $])
 代入不等式（11.183），我们得到
#eqn("11.188",[$ - "Tr"{rho_(A B) log sigma_(A B)} + "Tr"{rho_B log sigma_B} gt.eq - "Tr"{rho_(A B) log rho_(A B)} + "Tr"{rho_B log rho_B} \, $])
，这等价于
#eqn("11.189",[$ D \( rho_(A B) bar.v.double sigma_(A B) \) gt.eq D \( rho_B bar.v.double sigma_B \) . $])
。如果支撑条件$"supp" \( rho_(A B) \) subset.eq "supp" \( sigma_(A B) \)$不成立，那么我们可以取上述$sigma'_(A B)$，上述所有发展都成立。最后，我们可以取极限为$epsilon arrow.r 0$，以求得$D \( rho_(A B) bar.v.double sigma_(A B) \) = + oo$，因此不等式在此情况下是平凡的。]




==== 11.9.2　量子数据处理



下面讨论的量子数据处理不等式 #idxterm("量子数据处理不等式") 在精神上类似于经典数据处理不等式。回想一下，经典数据处理不等式指出，处理经典数据会减少经典相关性。量子数据处理不等式指出，处理量子数据会减少量子相关性。

一种变体适用于以下情景。假设 Alice 和 Bob 共享某些双体态$med rho_(A B)$。相干信息$I \( A chevron.r B \)_rho$是衡量该态中存在的量子关联的一种方式。然后 Bob 根据某个量子通道$cal(N)_(B arrow.r B')$处理他的系统$B$以产生某个量子系统$B'$，并用 $sigma_(A B')$ 表示由此得到的状态。量子数据处理不等式指出，这一步的量子数据处理会减少量子关联，意义是
#eqn("11.190",[$ I \( A chevron.r B \)_rho gt.eq I \( A chevron.r B' \)_sigma . $])



#thmbox("定理", "11.9.3", [相干信息的数据处理])[#idxterm("数据处理不等式！相干信息")设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 并且设 $cal(N) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_(B') \)$ 为一个量子信道。设 $sigma_(A B') ≡ cal(N)_(B arrow.r B') \( rho_(A B) \)$。那么以下量子数据处理不等式成立
#eqn("11.191",[$ I \( A chevron.r B \)_rho gt.eq I \( A chevron.r B' \)_sigma . $])


]



#proofblock[这是习题 11.8.3 和定理 11.8.1 的结果。根据习题 11.8.3， 我们知道 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B \)_rho$], [$= D \( rho_(A B) bar.v.double I_A ⊗ rho_B \) \,$], text(size: 9.2pt)[(11.192)],
  [$I \( A chevron.r B' \)_sigma$], [$= D \( sigma_(A B') bar.v.double I_A ⊗ sigma_(B') \)$], text(size: 9.2pt)[(11.193)],
  [$$], [$= D \( cal(N)_(B arrow.r B') \( rho_(A B) \) bar.v.double I_A ⊗ cal(N)_(B arrow.r B') \( rho_B \) \)$], text(size: 9.2pt)[(11.194)],
  [$$], [$= D \( cal(N)_(B arrow.r B') \( rho_(A B) \) bar.v.double cal(N)_(B arrow.r B') \( I_A ⊗ rho_B \) \) .$], text(size: 9.2pt)[(11.195)]
)
]
 然后，通过在定理 11.8.1 中选择 $rho = rho_(A B)$、$sigma = I_A ⊗ rho_B$ 和 $cal(N) = "id"_A ⊗ cal(N)_(B arrow.r B')$，该命题便从量子相对熵的单调性得出。 ]



#thmbox("定理", "11.9.4", [互信息的数据处理])[#idxterm("数据处理不等式！量子互信息")设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$，$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_(A') \)$ 为量子信道，且 $cal(M) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_(B') \)$ 为量子信道。设 $sigma_(A' B') ≡ \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_(A B) \)$。则以下量子数据处理不等式适用于量子互信息：
#eqn("11.196",[$ I \( A \; B \)_rho gt.eq I \( A' \; B' \)_sigma . $])


]



#proofblock[根据习题 11.8.2，我们知道
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$= D \( rho_(A B) bar.v.double rho_A ⊗ rho_B \) \,$], text(size: 9.2pt)[(11.197)],
  [$I \( A' \; B' \)_sigma$], [$= D \( sigma_(A' B') bar.v.double sigma_(A') ⊗ sigma_(B') \)$], text(size: 9.2pt)[(11.198)],
  [$$], [$= D \( \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_(A B) \) bar.v.double cal(N)_(A arrow.r A') \( rho_A \) ⊗ cal(M)_(B arrow.r B') \( rho_B \) \)$], text(size: 9.2pt)[(11.199)],
  [$$], [$= D \( \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_(A B) \) bar.v.double \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_A ⊗ rho_B \) \) .$], text(size: 9.2pt)[(11.200)]
)
]
 然后通过量子相对熵的单调性得出该结论， 方法是选择 $rho = rho_(A B)$、$sigma = rho_A ⊗ rho_B$ 和 $cal(N) = cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B')$ 在定理 11.8.1 中。 ]



#exer("11.9.1")[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$、$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_(A') \)$ 为一酉量子通道，$cal(M) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_(B') \)$ 为一个量子通道。设 $sigma_(A' B') ≡ \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_(A B) \)$。证明 
#eqn("11.201",[$ I \( A chevron.r B \)_rho gt.eq I \( A' chevron.r B' \)_sigma . $])


]



#exer("11.9.2")[使用 #idxterm("霍列沃界")量子数据处理不等式来证明 Holevo 信息 $chi \( cal(E) \)$是可获取信息的上界 $I_("acc") \( cal(E) \)$:
#eqn("11.202",[$ I_("acc") \( cal(E) \) lt.eq chi \( cal(E) \) \, $])
 其中 $cal(E)$ 是一组量子态。 (参见第 10.9.2 节关于可获取信息的定义。) ]



#exer("11.9.3")[ 考虑一个集合 ${p_X \( x \) \, \| psi_x chevron.r}$。该集合的期望密度算符为 
#eqn("11.203",[$ rho ≡ ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| . $])
。 使用量子数据处理不等式证明香农熵 $H \( X \)$ 永远不小于期望密度算符的量子熵 $rho$：
#eqn("11.204",[$ H \( X \) gt.eq H \( rho \) . $])
。 （提示：从一个经典共享随机状态 $∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| x chevron.r chevron.l x \|_(X')$ 开始，并对系统 $X'$ 应用制备通道）。得出结论：当集合中的状态不正交时，该集合的香农熵严格大于量子熵。 ]



#exer("11.9.4")[ 利用上述练习中的概念来展示 条件熵 $H \( X \| B \)_rho$ 在任意情况下总是非负的 态 $rho_(X B)$ 是一个经典-量子态：
#eqn("11.205",[$ rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x . $])
 此外，还要证明 $H \( X \| B \)_rho gt.eq 0$ 等价于 $H \( B \)_rho lt.eq H \( X \)_rho + H \( B \| X \)_rho$ 和 $I \( X \; B \)_rho lt.eq H \( X \)_rho$。 ]



#exer("11.9.5")[证明以下不等式对任何可分状态 $rho_(A B)$ 都成立:
#eqn("11.206",[$ max {I \( A chevron.r B \)_rho \, I \( B chevron.r A \)_rho} lt.eq 0 . $])


]



#exer("11.9.6")[#idxterm("数据处理不等式！条件量子互信息")设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_B \)$、$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_(A') \)$ 为量子通道，且 $cal(M) : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_(B') \)$ 为量子通道。设 $sigma_(A' B' C) ≡ \( cal(N)_(A arrow.r A') ⊗ cal(M)_(B arrow.r B') \) \( rho_(A B C) \)$。证明 
#eqn("11.207",[$ I \( A \; B \| C \)_rho gt.eq I \( A' \; B' \| C \)_sigma . $])


]




==== 11.9.3　熵不确定性原理



#idxterm("不确定性原理")第 3.4.2 节中回顾的不确定性原理旨在捕捉量子力学的一个基本特征，即在测量不相容（不对易）观测量的结果时存在不可避免的不确定性。这一不确定性原理与经典直觉有着根本的差异，在经典直觉中，似乎测量位置和动量等不相容的观测量不会有任何障碍。

然而，我们之前回顾的不确定性原理（大多数教材中的标准版本）存在一些缺陷。首先，这里使用的不确定性度量是标准差，它不仅是测量结果概率的函数，也取决于结果的取值。因此，结果的取值可能会影响不确定性的测量（不过，总是可以重新标记取值以避免这个问题）。更重要的是，从信息论的角度来看，标准差没有像熵那样明确的操作性解释。其次，公式（3.88）中的下界不仅依赖于可观测量，也依赖于状态。在习题 3.4.5 中，我们看到即使分布存在，这个下界在某些状态下也可能消失。 与测量结果相对应的实际上确实存在不确定性。因此，将这个下限分成两个部分会是理想的：一个只依赖于测量不兼容性，另一个只依赖于状态。

此外，似乎给两方访问一个最大纠缠态的能力可以让他们违背不确定性原理（这也是在量子力学建立之后困扰爱因斯坦、波多尔斯基和罗森的原因）。实际上，假设爱丽丝和鲍勃共享一个贝尔态 $\|Phi^(+)⟩ = 2^(- 1 \/ 2) (\| 00 chevron.r + \| 11 chevron.r) = 2^(- 1 \/ 2) (\|+ +⟩ + \|- -⟩)$。如果爱丽丝测量她系统上的泡利算符 $Z$，那么鲍勃就能够确定地猜出她的测量结果。同样地，如果爱丽丝改为测量她系统上的泡利算符 $X$，那么尽管 $Z$ 和 $X$ 是互不兼容的可观测量，鲍勃依然能够确定地猜出她的测量结果。因此，显然需要修订不确定性原理，以解释在鲍勃拥有	_量子记忆_的情景下，这种可能性。 与爱丽丝的系统相关。

在量子记忆存在的情况下的不确定性原理是一种符合上述所有期望的修订。它以量子熵而非标准差来量化不确定性，并且也考虑了观察者拥有与被测系统相关联的量子记忆的情况。因此，假设 Alice 和 Bob 分别共享系统 $A$ 和 $B$，其处于某个状态 $rho_(A B)$。如果 Alice 对她的系统 $A$ 进行对应于 POVM ${Lambda_A^x}$ 的测量通道操作，那么测量后的状态如下：
#eqn("11.208",[$ sigma_(X B) ≡ ∑_x \| x chevron.r chevron.l x \|_X ⊗ "Tr"_A {(Lambda_A^x ⊗ I_B) rho_(A B)} . $])
 在上述经典–量子状态中，测量结果 $x$ 被编码到经典寄存器 $X$ 的正交归一态 ${\| x chevron.r}$ 中，获得测量结果 $x$ 的概率为 $"Tr"{(Lambda_A^x ⊗ I_B) rho_(A B)}$。 我们希望量化鲍勃对测量结果的不确定性，一个自然的量度是条件量子熵$H \( X \| B \)_sigma$。类似地，从状态$rho_(A B)$出发，爱丽丝可以选择对她的系统$A$执行对应于 POVM ${Gamma_A^z}$ 的其他测量通道。在这种情况下，测量后的状态如下：
#eqn("11.209",[$ tau_(Z B) ≡ ∑_z \| z chevron.r chevron.l z \|_Z ⊗ "Tr"_A {(Gamma_A^z ⊗ I_B) rho_(A B)} \, $])
，其解释与之前类似。我们可以用条件量子熵$H \( Z \| B \)_tau$来量化鲍勃对测量结果$z$的不确定性。我们将鲍勃对测量结果的总不确定性定义为两种熵的和：$H \( X \| B \)_sigma + H \( Z \| B \)_tau$。我们将其称为_不确定性和_，类比于（3.88）中的不确定性积。

我们在上文中指出，最好能够对由测量不兼容性项和与状态相关项组成的不确定性总和给出下界。量化POVMs ${Lambda_A^x}$ 和 ${Gamma_A^z}$ 不兼容性的一种方法是使用以下量：
#eqn("11.210",[$ c ≡ max_(x \, z) lr(bar.v.double sqrt(Lambda_A^x) sqrt(Gamma_A^z) bar.v.double)_oo^2 \, $])
，其中 $lr(bar.v.double dot.op bar.v.double)_oo$ 是算符的无穷范数（对于有限维情况，$lr(bar.v.double A bar.v.double)_oo$ 就是 $lr(|A|)$ 的最大特征值）。为了直观理解这一不兼容性度量，假设 ${Lambda_A^x}$ 和 ${Gamma_A^z}$ 实际上是有一个公共元素的完备投影测量。在这种情况下，它可以得出 $c = 1$，因此这些测量被认为是最大兼容的。另一方面，如果测量是泡利算符 $X$ 和 $Z$，则对于二维希尔伯特空间来说，它们是最大不兼容的。 空间和 $c = 1 \/ 2$。我们现在在存在量子记忆的情况下陈述不确定性原理：


#thmbox("定理", "11.9.5", [具有量子记忆的不确定性原理])[ 假设 Alice 和 Bob 共享一个状态 $rho_(A B)$，且 Alice 在她所持有的部分上执行 POVM ${Lambda_A^x}$ 或 ${Gamma_A^z}$（至少有一个 ${Lambda_A^x}$ 或 ${Gamma_A^z}$ 是一阶 POVM）。那么，Bob 对测量结果的总不确定性具有如下下界：
#eqn("11.211",[$ H \( X \| B \)_sigma + H \( Z \| B \)_tau gt.eq log (1 \/ c) + H \( A \| B \)_rho \, $])
 其中状态 $sigma_(X B)$ 和 $tau_(Z B)$ 分别在（11.208）和（11.209）中定义， 测量不相容性在（11.210）中定义。 ]


有趣的是，上述定理中给出的下界由测量不相容性和依赖于状态的项$H \( A \| B \)_rho$组成。正如我们从习题 11.9.5 所知，当条件量子熵$H \( A \| B \)_rho$变为负值时，这意味着状态$rho_(A B)$是纠缠的（但不一定反之成立）。因此，负的条件熵意味着不确定性和的下界可以低于$log (1 \/ c)$，而且，可能有办法将 Bob 对测量结果的总不确定性降低到零。确实，对于我们之前提到的在最大纠缠贝尔态上测量 Pauli $X$ 和 $Z$ 的例子，情况正是如此。对于这种情况可以验证 $log \( 1 \/ c \) = 1$ 和 $H \( A \| B \) = - 1$，因此这与该例子中 $H \( X \| B \)_sigma + H \( Z \| B \)_tau = 0$ 的事实相一致。 我们现在给出证明上述定理的路径（将最后的步骤留作练习）。


#proofblock[我们实际上证明以下不确定性关系：
#eqn("11.212",[$ H \( X \| B \)_sigma + H \( Z \| E \)_omega gt.eq log \( 1 \/ c \) \, $])
 其中 $omega_(Z E)$ 是如下形式的经典-量子状态：
#eqn("11.213",[$ omega_(Z E) ≡ ∑_z \| z chevron.r chevron.l z \|_Z ⊗ "Tr"_(A B) {(Gamma_A^z ⊗ I_(B E)) phi.alt_(A B E)^rho} \, $])
 并且 $phi.alt_(A B E)^rho$ 是 $rho_(A B)$ 的一个纯化。我们将其留作习题，以证明上述不确定性关系在 $Gamma_A^z$ 为一秩 POVM 时，蕴含定理陈述中的不确定性关系。考虑以下 ${Lambda_A^x}$ 和 ${Gamma_A^z}$ 测量通道的等距扩展：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$U_(A arrow.r X X' A)$], [$≡ ∑_x \| x chevron.r_X ⊗ \| x chevron.r_(X') ⊗ sqrt(Lambda_A^x) \,$], text(size: 9.2pt)[(11.214)],
  [$V_(A arrow.r Z Z' A)$], [$≡ ∑_z \| z chevron.r_Z ⊗ \| z chevron.r_(Z') ⊗ sqrt(Gamma_A^z) \,$], text(size: 9.2pt)[(11.215)]
)
]
 其中 ${\| x chevron.r}$ 和 ${\| z chevron.r}$ 都是正交归一基。设 $omega_(Z Z' A B E)$ 表示以下状态：
#eqn("11.216",[$ \|omega⟩_(Z Z' A B E) ≡ V_(A arrow.r Z Z' A) \|phi.alt^rho⟩_(A B E) \, $])
 以至于 $omega_(Z E) = "Tr"_(Z' A B) { omega_(Z Z' A B E) }$。习题 11.5.3 表明 
#eqn("11.217",[$ H \( Z \| E \)_omega = - H \( Z \| Z' A B \)_omega \, $])
 以至于（11.212）等价于 
#eqn("11.218",[$ - H \( Z \| Z' A B \)_omega gt.eq log \( 1 \/ c \) - H \( X \| B \)_sigma . $])
 回忆习题 11.8.3 的结果，我们得到（11.218）等价于 
#eqn("11.219",[$ D \( omega_(Z Z' A B) bar.v.double I_Z ⊗ omega_(Z' A B) \) gt.eq log \( 1 \/ c \) + D \( sigma_(X B) bar.v.double I_X ⊗ sigma_B \) \, $])
，我们注意到 $sigma_B = omega_B$。因此，我们的目标是证明（11.219）。 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$D \( omega_(Z Z' A B) bar.v.double I_Z ⊗ omega_(Z' A B) \)$], text(size: 9.2pt)[(11.220)],
  [$$], [$gt.eq D (omega_(Z Z' A B) mid(bar.v.double) V V^dagger (I_Z ⊗ omega_(Z' A B)) V V^dagger)$], text(size: 9.2pt)[(11.221)],
  [$$], [$= D (rho_(A B) mid(bar.v.double) V^dagger (I_Z ⊗ omega_(Z' A B)) V)$], text(size: 9.2pt)[(11.222)],
  [$$], [$= D (U rho_(A B) U^dagger mid(bar.v.double) U V^dagger (I_Z ⊗ omega_(Z' A B)) V U^dagger) .$], text(size: 9.2pt)[(11.223)]
)
]
 第一个不等式来自量子相对熵在通道 $rho arrow.r Pi rho Pi + (I - Pi) rho (I - Pi)$ 下的单调性，其中投影算符为 $Pi ≡ V V^dagger$，同时也来自 $\( I - Pi \) omega_(Z Z' A B) \( I - Pi \) = 0$ 这一事实。第一个等号来自量子相对熵在等距映射下的不变性（习题 11.8.6）以及 $omega_(Z Z' A B) = V rho_(A B) V^dagger$ 这一事实。第二个等号再次来自量子相对熵在等距映射下的不变性。我们定义 $sigma_(X X' A B E)$ 为
#eqn("11.224",[$ \|sigma⟩_(X X' A B E) ≡ U_(A arrow.r X X' A) \|phi.alt^rho⟩_(A B E) . $])
 然后我们有（11.223）等于
#eqn("11.225",[$ D (sigma_(X X' A B) mid(bar.v.double) U V^dagger (I_Z ⊗ omega_(Z' A B)) V U^dagger) \, $])
，并且显式计算 $U V^dagger (I_Z ⊗ omega_(Z' A B)) V U^dagger$ 为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$U V^dagger (I_Z ⊗ omega_(Z' A B)) V U^dagger$], text(size: 9.2pt)[(11.226)],
  [$$], [$= U ∑_(z' \, z) ⟨z' \| z⟩_Z (chevron.l z' \|_(Z') ⊗ sqrt(Gamma_A^(z'))) omega_(Z' A B) (\| z chevron.r_(Z') ⊗ sqrt(Gamma_A^z)) U^dagger$], text(size: 9.2pt)[(11.227)],
  [$$], [$= U ∑_z (chevron.l z \|_(Z') ⊗ sqrt(Gamma_A^z)) omega_(Z' A B) (\| z chevron.r_(Z') ⊗ sqrt(Gamma_A^z)) U^dagger \,$], text(size: 9.2pt)[(11.228)]
)
]
 得到（11.225）等于
#eqn("11.229",[$ D (sigma_(X X' A B) mid(bar.v.double) U ∑_z (chevron.l z \|_(Z') ⊗ sqrt(Gamma_A^z)) omega_(Z' A B) (\| z chevron.r_(Z') ⊗ sqrt(Gamma_A^z)) U^dagger) . $])
 我们对 $X' A$ 系统进行迹操作，并利用量子相对熵的单调性以及迹的循环性来证明上述不小于
#eqn("11.230",[$ D (sigma_(X B) mid(bar.v.double) ∑_(z \, x) \| x chevron.r chevron.l x \|_X ⊗ "Tr"_(Z' A) {(\| z chevron.r chevron.l z \|_(Z') ⊗ sqrt(Gamma_A^z) Lambda_A^x sqrt(Gamma_A^z)) omega_(Z' A B)}) . $])
 利用 $sqrt(Gamma_A^z) Lambda_A^x sqrt(Gamma_A^z) = \| sqrt(Gamma_A^z) sqrt(Lambda_A^x) \|^2 lt.eq c I$ 这一事实，得到
#eqn("11.231",[$ ∑_(z \, x) \| x chevron.r chevron.l x \|_X ⊗ "Tr"_(Z' A) {(\| z chevron.r chevron.l z \|_(Z') ⊗ [c I_A - sqrt(Gamma_A^z) Lambda_A^x sqrt(Gamma_A^z)]) omega_(Z' A B)} $])
 是一个半正定算子，或者等价地，
#eqn("11.232",[$ ∑_(z \, x) \| x chevron.r chevron.l x \|_X ⊗ "Tr"_(Z' A) {(\| z chevron.r chevron.l z \|_(Z') ⊗ sqrt(Gamma_A^z) Lambda_A^x sqrt(Gamma_A^z)) omega_(Z' A B)} lt.eq c I_X ⊗ omega_B . $])
 命题 11.8.2 和 习题 11.8.9 表明（11.230）不小于
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( sigma_(X B) bar.v.double c I_X ⊗ omega_B \)$], [$= log \( 1 \/ c \) + D \( sigma_(X B) bar.v.double I_X ⊗ omega_B \)$], text(size: 9.2pt)[(11.233)],
  [$$], [$= log \( 1 \/ c \) + D \( sigma_(X B) bar.v.double I_X ⊗ sigma_B \) \,$], text(size: 9.2pt)[(11.234)]
)
]
，这最终证明了 （11.212）中的不等式。现在我们把它作为一个练习，从（11.212）中的不等式开始证明定理的陈述。]



#exer("11.9.7")[ 证明（11.212）蕴含定理 11.9.5。 ]



#exer("11.9.8")[ 证明定理 11.9.5 推出单系统上状态 $rho_A$ 的以下熵不确定性关系：
#eqn("11.235",[$ H \( X \) + H \( Z \) gt.eq log \( 1 \/ c \) + H \( A \)_rho \, $])
 其中 $H \( X \)$ 和 $H \( Z \)$ 是测量结果的香农熵。 ]




=== 11.10　量子熵的连续性



假设两个密度算符 $rho$ 和 $sigma$ 在迹距离上很接近。我们可能会因此期望几个性质成立：它们之间的保真度应该接近于一，并且我们会怀疑它们的熵应该接近。定理 9.3.1 表明，如果迹距离很小，保真度就接近于一。#idxterm("冯·诺依曼熵!连续性")

下面的一个重要定理——Fannes–Audenaert 不等式#idxterm("Fannes-奥德纳特不等式")——说明量子熵也是相近的。这个定理通常应用于量子 Shannon 理论中推导逆定理的证明。通常，任何良好协议（在渐近误差消失意义下）的规范都涉及对协议实际产生的状态与其应产生的理想状态之间的迹距离进行界定。然后，Fannes–Audenaert 不等式使我们能够将这些误差陈述转化为信息陈述，从而限制任何良好协议中通信的渐近速率。


#thmbox("定理", "11.10.1", [Fannes–Audenaert 不等式])[#idxterm("Fannes-奥德纳特不等式")设 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 并假设 $1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq epsilon ∈ [0 \, 1]$。那么以下不等式成立
#eqn("11.236",[$ lr(|H \( rho \) - H \( sigma \)|) lt.eq {epsilon log [dim \( cal(H) \) - 1] + h_2 \( epsilon \) & upright("if ") epsilon ∈ [0 \, 1 - 1 \/ dim \( cal(H) \)]\
log dim \( cal(H) \) & upright("else") . $])
 将这些结合起来，一个通用界为
#eqn("11.237",[$ lr(|H \( rho \) - H \( sigma \)|) lt.eq epsilon log dim \( cal(H) \) + h_2 \( epsilon \) . $])


]



#proofblock[这个定理的证明通过应用定理 10.7.4 中的经典结果得到。我们首先证明
#eqn("11.238",[$ H \( rho \) - H \( sigma \) lt.eq epsilon log [dim \( cal(H) \) - 1] + h_2 \( epsilon \) $])
 如果$epsilon ∈ [0 \, 1 - 1 \/ dim \( cal(H) \)]$。首先注意函数 $f \( epsilon \) ≡ epsilon log [dim \( cal(H) \) - 1] + h_2 \( epsilon \)$ 在区间 $[0 \, 1 - 1 \/ dim \( cal(H) \)]$ 上是单调不减的，因为 $f' \( epsilon \) = log [dim \( cal(H) \) - 1] + log (frac(1 - epsilon, epsilon)) gt.eq 0$ 对于 $epsilon ∈ [0 \, 1 - 1 \/ dim \( cal(H) \)]$。设 $sigma = ∑_y p \( y \) \| y chevron.r chevron.l y \|$ 为 $sigma$ 的谱分解。设 $overline(Delta)_sigma$ 表示以下完全去相干信道：
#eqn("11.239",[$ overline(Delta)_sigma \( omega \) = ∑_y \| y chevron.r chevron.l y \| omega \| y chevron.r chevron.l y \| . $])
 然后 $overline(Delta)_sigma \( sigma \) = sigma$ 并且推论 11.9.3 给出了 $H \( rho \) lt.eq H \( overline(Delta)_sigma \( rho \) \)$，因此
#eqn("11.240",[$ H \( rho \) - H \( sigma \) lt.eq H \( overline(Delta)_sigma \( rho \) \) - H \( overline(Delta)_sigma \( sigma \) \) . $])
 同时，我们从迹距离相对于信道的单调性（习题 9.1.9）知道 
#eqn("11.241",[$ lr(bar.v.double rho - sigma bar.v.double)_1 gt.eq lr(bar.v.double overline(Delta)_sigma \( rho \) - overline(Delta)_sigma \( sigma \) bar.v.double)_1 . $])
 将所有内容综合起来，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( rho \) - H \( sigma \)$], [$lt.eq H \( overline(Delta)_sigma \( rho \) \) - H \( overline(Delta)_sigma \( sigma \) \)$], text(size: 9.2pt)[(11.242)],
  [$$], [$lt.eq f (1 / 2 lr(bar.v.double overline(Delta)_sigma \( rho \) - overline(Delta)_sigma \( sigma \) bar.v.double)_1)$], text(size: 9.2pt)[(11.243)],
  [$$], [$lt.eq f (1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1) \,$], text(size: 9.2pt)[(11.244)]
)
]
， 其中第二个不等式来自定理 10.7.4，而最后一个不等式是因为 $f$ 在区间 $[0 \, 1 - 1 \/ dim \( cal(H) \)]$ 上是单调不减的。

另一个不等式 $H \( sigma \) - H \( rho \) lt.eq epsilon log [dim \( cal(H) \) - 1] + h_2 \( epsilon \)$ 可以通过相同的证明方法得到，但改为对 $rho$ 的本征基进行耗相干处理。界 $lr(|H \( rho \) - H \( sigma \)|) lt.eq log \( dim \( cal(H) \) \)$ 则显然源于熵非负且不可能超过 $log \( dim \( cal(H) \) \)$ 的事实。 ]


这个定理还有另一种变体，我们将在下面陈述。然而，我们不会给出完整的证明，而只是对其进行论证。证明概要利用了Audenaert（2007）的一个原创见解。


#thmbox("定理", "11.10.2", [Fannes–Audenaert 不等式])[#idxterm("Fannes-奥德纳特不等式")设 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 并设 $T ≡ 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1$。则以下不等式成立
#eqn("11.245",[$ lr(|H \( rho \) - H \( sigma \)|) lt.eq T log [dim \( cal(H) \) - 1] + h_2 \( T \) . $])
 此外，这个界是最优的，因为存在一对状态能在所有 $T ∈ [0 \, 1]$ 和维度 $dim \( cal(H) \)$ 下达到该界。 ]



#proofblock[以下不等式来自矩阵分析理论 Bhatia（1997，Inequality IV.62）:
#eqmulti("11.246",[$ T_0 ≡ 1 / 2 lr(bar.v.double "Eig"^arrow.b \( rho \) - "Eig"^arrow.b \( sigma \) bar.v.double)_1 lt.eq T = 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1\
lt.eq T_1 ≡ 1 / 2 lr(bar.v.double "Eig"^arrow.b \( rho \) - "Eig"^arrow.t \( sigma \) bar.v.double)_1 \, $])
 其中 $"Eig"^arrow.b \( A \)$ 是 Hermitian 矩阵 $A$ 的特征值按非增顺序排列的列表，$"Eig"^arrow.t \( A \)$ 是按非减顺序排列的列表。然后应用熵仅依赖于特征值并且对其排列不变的事实，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|H \( rho \) - H \( sigma \)|)$], [$= lr(|H \( "Eig"^arrow.b \( rho \) \) - H \( "Eig"^arrow.b \( sigma \) \)|)$], text(size: 9.2pt)[(11.247)],
  [$$], [$lt.eq T_0 log [dim \( cal(H) \) - 1] + h_2 \( T_0 \) \,$], text(size: 9.2pt)[(11.248)]
)
]
 其中不等式来源于定理 10.7.4。 类似地，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|H \( rho \) - H \( sigma \)|)$], [$= lr(|H \( "Eig"^arrow.b \( rho \) \) - H \( "Eig"^arrow.t \( sigma \) \)|)$], text(size: 9.2pt)[(11.249)],
  [$$], [$lt.eq T_1 log [dim \( cal(H) \) - 1] + h_2 \( T_1 \) .$], text(size: 9.2pt)[(11.250)]
)
]
 我们知道根据（11.246） $T = lambda T_0 + \( 1 - lambda \) T_1$ 对某些 $lambda ∈ [0 \, 1]$ 成立。应用二元熵的凹性，我们得到 
#eqmulti("11.251",[$ lr(|H \( rho \) - H \( sigma \)|) lt.eq lambda [T_0 log [dim \( cal(H) \) - 1] + h_2 \( T_0 \)]\
+ \( 1 - lambda \) [T_1 log [dim \( cal(H) \) - 1] + h_2 \( T_1 \)]\
lt.eq T log [dim \( cal(H) \) - 1] + h_2 \( T \) . $])
 该不等式是最优的，因为选择 $rho = \| 0 chevron.r chevron.l 0 \|$ 和 $sigma = \( 1 - epsilon \) \| 0 chevron.r chevron.l 0 \| + epsilon \/ \( d - 1 \) \| 1 chevron.r chevron.l 1 \| + dots.h.c + epsilon \/ \( d - 1 \) \| d - 1 chevron.r chevron.l d - 1 \|$ 可以在所有 $epsilon ∈ [0 \, 1]$ 和所有维度 $d$ 下达到界。 ]


下面一个重要定理，Alicki–Fannes–Winter（AFW）不等式#idxterm("Alicki-Fannes-Winter 不等式")，表明条件量子熵也相近。这个结论确实可以直接从Fannes–Audenaert不等式得到，但AFW不等式的主要优点在于其上界只依赖于条件熵中第一个系统的维度（不依赖于被条件化的系统）。AFW不等式还在量子香农理论中的一个逆定理证明中有应用。


#thmbox("定理", "11.10.3", [AFW 不等式])[设 $rho_(A B) \, sigma_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。假设 
#eqn("11.252",[$ 1 / 2 lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 lt.eq epsilon \, $])
 对于 $epsilon ∈ [0 \, 1]$。那么 
#eqn("11.253",[$ lr(|H \( A \| B \)_rho - H \( A \| B \)_sigma|) lt.eq 2 epsilon log dim \( cal(H)_A \) + g_2 \( epsilon \) \, $])
，其中 $g_2 \( epsilon \) ≡ \( epsilon + 1 \) log_2 \( epsilon + 1 \) - epsilon log_2 epsilon$。 如果 $rho_(X B)$ 和 $sigma_(X B)$ 是经典-量子态，并且具有以下形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X B)$], [$= ∑_x p \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_B^x \,$], text(size: 9.2pt)[(11.254)],
  [$sigma_(X B)$], [$= ∑_x q \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_B^x \,$], text(size: 9.2pt)[(11.255)]
)
]
，其中 $p$ 和 $q$ 是定义在有限字母表 $cal(X)$ 上的概率分布，${ \| x chevron.r }$ 是一个正交归一基，并且对所有 $x ∈ cal(X)$ 成立 $rho_B^x \, sigma_B^x ∈ cal(D) \( cal(H)_B \)$，那么 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|H \( X \| B \)_rho - H \( X \| B \)_sigma|)$], [$lt.eq epsilon log dim \( cal(H)_X \) + g_2 \( epsilon \) \,$], text(size: 9.2pt)[(11.256)],
  [$lr(|H \( B \| X \)_rho - H \( B \| X \)_sigma|)$], [$lt.eq epsilon log dim \( cal(H)_B \) + g_2 \( epsilon \) .$], text(size: 9.2pt)[(11.257)]
)
]


]



#proofblock[当 $epsilon = 0$ 时，界限显然成立，因此从此我们假设 $epsilon ∈ \( 0 \, 1 \]$。所有的上界随 $epsilon$ 单调不减，因此只需假设 $1 / 2 lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 = epsilon$。设 $rho_(A B) - sigma_(A B) = P_(A B) - Q_(A B)$ 为 $rho_(A B) - sigma_(A B)$ 的分解，分为正部分 $P_(A B) gt.eq 0$ 和负部分 $Q_(A B) gt.eq 0$（如引理 9.1.1 的证明中）。设 $Delta_(A B) ≡ P_(A B) \/ epsilon$。由于 $"Tr"{ P_(A B) } = 1 / 2 lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1$（参见引理 9.1.1 的证明），因此 $Delta_(A B)$ 是一个密度算符。现在考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(A B)$], [$= sigma_(A B) + \( rho_(A B) - sigma_(A B) \)$], text(size: 9.2pt)[(11.258)],
  [$$], [$= sigma_(A B) + P_(A B) - Q_(A B)$], text(size: 9.2pt)[(11.259)],
  [$$], [$lt.eq sigma_(A B) + P_(A B)$], text(size: 9.2pt)[(11.260)],
  [$$], [$= sigma_(A B) + epsilon Delta_(A B)$], text(size: 9.2pt)[(11.261)],
  [$$], [$= (1 + epsilon) (frac(1, 1 + epsilon) sigma_(A B) + frac(epsilon, 1 + epsilon) Delta_(A B))$], text(size: 9.2pt)[(11.262)],
  [$$], [$= (1 + epsilon) omega_(A B) \,$], text(size: 9.2pt)[(11.263)]
)
]
，其中我们定义 $omega_(A B) ≡ frac(1, 1 + epsilon) sigma_(A B) + frac(epsilon, 1 + epsilon) Delta_(A B)$。现在设 $Delta'_(A B) ≡ 1 / epsilon [(1 + epsilon) omega_(A B) - rho_(A B)]$。根据（11.258）–（11.263），可知 $Delta'_(A B)$ 是半正定的。此外，可以检查 $"Tr"{ Delta'_(A B) } = 1$，从而 $Delta'_(A B)$ 是一个密度算符。还可以迅速检查 
#eqn("11.264",[$ omega_(A B) = frac(1, 1 + epsilon) rho_(A B) + frac(epsilon, 1 + epsilon) Delta'_(A B) = frac(1, 1 + epsilon) sigma_(A B) + frac(epsilon, 1 + epsilon) Delta_(A B) . $])
。现在考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_omega$], [$= - D \( omega_(A B) bar.v.double I_A ⊗ omega_B \)$], text(size: 9.2pt)[(11.265)],
  [$$], [$= H \( omega_(A B) \) + "Tr"{ omega_(A B) log omega_B }$], text(size: 9.2pt)[(11.266)],
  [$$], [$lt.eq h_2 (frac(epsilon, 1 + epsilon)) + frac(1, 1 + epsilon) H \( rho_(A B) \) + frac(epsilon, 1 + epsilon) H \( Delta'_(A B) \)$], text(size: 9.2pt)[],
  [$$], [$+ frac(1, 1 + epsilon) "Tr"{ rho_(A B) log omega_B } + frac(epsilon, 1 + epsilon) "Tr"{ Delta'_(A B) log omega_B }$], text(size: 9.2pt)[(11.267)],
  [$$], [$= h_2 (frac(epsilon, 1 + epsilon)) - frac(1, 1 + epsilon) D \( rho_(A B) bar.v.double I_A ⊗ omega_B \)$], text(size: 9.2pt)[],
  [$$], [$- frac(epsilon, 1 + epsilon) D \( Delta'_(A B) bar.v.double I_A ⊗ omega_B \)$], text(size: 9.2pt)[(11.268)],
  [$$], [$lt.eq h_2 (frac(epsilon, 1 + epsilon)) + frac(1, 1 + epsilon) H \( A \| B \)_rho + frac(epsilon, 1 + epsilon) H \( A \| B \)_(Delta') .$], text(size: 9.2pt)[(11.269)]
)
]
。第一个等号来自习题 11.8.3，且 第二个等式来自量子相对熵的定义。第一个不等式成立是因为对于系统 $Y$ 和 $A B$ 的经典-量子态 $H \( A B \) lt.eq H \( Y \) + H \( A B \| Y \)$ （见习题 11.9.4），这里取状态为 
#eqn("11.270",[$ frac(1, 1 + epsilon) \| 0 chevron.r chevron.l 0 \|_Y ⊗ rho_(A B) + frac(epsilon, 1 + epsilon) \| 1 chevron.r chevron.l 1 \|_Y ⊗ Delta'_(A B) . $])
。第三个等式来自代数以及量子相对熵的定义。最后一个不等式来自习题 11.8.3。根据条件熵的凹性（习题 11.7.5），我们有 
#eqn("11.271",[$ H \( A \| B \)_omega gt.eq frac(1, 1 + epsilon) H \( A \| B \)_sigma + frac(epsilon, 1 + epsilon) H \( A \| B \)_Delta . $])
。将对 $H \( A \| B \)_omega$ 的上下界结合起来，并观察 $g_2 \( epsilon \) = (1 + epsilon) h_2 #h(-0.17em) (frac(epsilon, 1 + epsilon))$，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_sigma - H \( A \| B \)_rho$], [$lt.eq g_2 \( epsilon \) + epsilon [H \( A \| B \)_(Delta') - H \( A \| B \)_Delta]$], text(size: 9.2pt)[(11.272)],
  [$$], [$lt.eq g_2 \( epsilon \) + 2 epsilon log dim \( cal(H)_A \) \,$], text(size: 9.2pt)[(11.273)]
)
]
，其中第二个不等式来自条件熵的维数界（定理 11.5.1）。

对于经典-量子态的陈述成立，因为在这种情况下，密度算符 $Delta$ 是经典-量子态，并且我们知道 $H \( X \| B \)_Delta \, H \( B \| X \)_Delta gt.eq 0$（参见习题 11.9.4）。 ]



#exer("11.10.1")[证明
#eqn("11.274",[$ lr(|I \( A chevron.r B \)_rho - I \( A chevron.r B \)_sigma|) lt.eq 2 epsilon log dim \( cal(H)_A \) + g_2 \( epsilon \) \, $])
与$1 / 2 lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 lt.eq epsilon ∈ [0 \, 1]$。 ]



#exer("11.10.2")[证明对于任何 $rho_(A B)$ 和 $sigma_(A B)$ 满足 $1 / 2 lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 lt.eq epsilon ∈ [0 \, 1]$。 ]


我们还可以利用这些结果来改进互信息的非负性以及互信息和条件互信息的维数上界。条件互信息非负性的改进（强子可加性）将在第12章出现。互信息的改进是通过 $rho_(A B)$ 与其边际乘积之间的迹距离来量化的。条件互信息的改进则是通过 $rho_(A B C)$ 与其“恢复版本” $rho_(B C)$ 之间的迹距离来量化的，这代表了马尔可夫链的量子推广。因此，这些结果代表了定理 10.8.2 和定理 10.8.3 中陈述的量子推广。


#thmbox("定理", "11.10.4", none)[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$ 并且设 $Delta ≡ 1 / 2 lr(bar.v.double rho_(A B) - rho_A ⊗ rho_B bar.v.double)_1$。那么 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)$], [$gt.eq frac(2, ln 2) Delta^2 \,$], text(size: 9.2pt)[(11.276)],
  [$I \( A \; B \)_rho$], [$lt.eq 2 Delta log [min {dim \( cal(H)_A \) \, dim \( cal(H)_B \)}] + g_2 \( Delta \) .$], text(size: 9.2pt)[(11.277)]
)
]


]



#proofblock[第一个不等式是对习题 11.8.2 和量子 Pinsker 不等式（定理 11.9.1）的直接应用。设 $omega_(A B) ≡ rho_A ⊗ rho_B$。下一个不等式是因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$= lr(|I \( A \; B \)_rho - I \( A \; B \)_omega|)$], text(size: 9.2pt)[(11.278)],
  [$$], [$= lr(|H \( A \)_rho - H \( A \| B \)_rho - [H \( A \)_omega - H \( A \| B \)_omega]|)$], text(size: 9.2pt)[(11.279)],
  [$$], [$= lr(|H \( A \| B \)_omega - H \( A \| B \)_rho|)$], text(size: 9.2pt)[(11.280)],
  [$$], [$lt.eq 2 Delta log dim \( cal(H)_A \) + g_2 \( Delta \) \,$], text(size: 9.2pt)[(11.281)]
)
]
，在最后一行我们应用了定理 11.10.3。另一个不等式 
#eqn("11.282",[$ I \( A \; B \)_rho lt.eq 2 Delta log dim \( cal(H)_B \) + g_2 \( Delta \) $])
 是通过以另一种方式展开互信息得到的。 ]



#thmbox("定理", "11.10.5", none)[ 设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$ 并设 
#eqn("11.283",[$ Delta ≡ 1 / 2 inf_(cal(R)_(C arrow.r A C)) lr(bar.v.double rho_(A B C) - cal(R)_(C arrow.r A C) \( rho_(B C) \) bar.v.double)_1 \, $])
， 其中优化是相对于信道 $cal(R) : cal(L) \( cal(H)_C \) arrow.r cal(L) \( cal(H)_A ⊗ cal(H)_C \)$ 进行的。则 
#eqn("11.284",[$ I \( A \; B \| C \)_rho \, I \( A \; B \| C \)_sigma lt.eq 2 Delta log dim \( cal(H)_B \) + g_2 \( Delta \) \, $])
， 其中 $sigma_(A B C) ≡ cal(R)_(C arrow.r A C)^(*) \( rho_(B C) \)$ 以及 $cal(R)_(C arrow.r A C)^(*)$ 是（11.283）中的最优恢复信道。 ]



#proofblock[设 $Delta_(cal(R)) ≡ 1 / 2 lr(bar.v.double rho_(A B C) - cal(R)_(C arrow.r A C) \( rho_(B C) \) bar.v.double)_1$ 对于某个 $cal(R)_(C arrow.r A C)$ 并定义 $omega_(A B C) ≡ cal(R)_(C arrow.r A C) \( rho_(B C) \)$。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \| C \)_rho$], [$= H \( B \| C \)_rho - H \( B \| A C \)_rho$], text(size: 9.2pt)[(11.285)],
  [$$], [$lt.eq H \( B \| A C \)_omega - H \( B \| A C \)_rho$], text(size: 9.2pt)[(11.286)],
  [$$], [$lt.eq 2 Delta_(cal(R)) log dim \( cal(H)_B \) + g_2 \( Delta_(cal(R)) \) .$], text(size: 9.2pt)[(11.287)]
)
]
。 第一个不等式来自量子数据处理（定理 11.9.3），第二个来自定理 11.10.3。由于此不等式对所有恢复通道都成立，且上界在 $Delta_(cal(R))$ 中是单调非减的，因此我们可以得出定理陈述中的不等式。现在考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \| C \)_sigma$], [$= H \( B \| C \)_sigma - H \( B \| A C \)_sigma$], text(size: 9.2pt)[(11.288)],
  [$$], [$lt.eq H \( B \| C \)_sigma - H \( B \| C \)_rho$], text(size: 9.2pt)[(11.289)],
  [$$], [$lt.eq 2 Delta log dim \( cal(H)_B \) + g_2 \( Delta \) .$], text(size: 9.2pt)[(11.290)]
)
]
。 这些不等式的理由与上述不等式相同（我们还需要使用迹距离对部分迹的单调性）。 ]




=== 11.11　历史与延伸阅读



量子熵及其相关指标，如条件熵和互信息，是有用的信息度量，足以支持本书的研究。然而，量子熵绝不是唯一值得研究的信息测度。近年来，诸如最小熵和最大熵（及其平滑变体）等熵度量出现了，它们有助于发展一个更通用的理论，该理论适用于我们本书所研究的i.i.D.设定之外。事实上，可以将该理论视为比本书中提出的理论更为基础，因为“单次”结果往往蕴含本书中研究的i.i.d.结果。而非发展 关于该理论的完整内容，我们参考了几篇该领域的优秀文献（Renner, 2005；（Datta, 2009）；Datta 和 Renner, 2009；Koenig 等, 2009；Tomamichel, 2016）。

条件熵可能为负的事实在 Wehrl（1978）；Horodecki 和 Horodecki（1994）；Cerf 和 Adami（1997）中都有讨论。Holevo（1973a）证明了以他名字命名的重要界限。直到后来，人们才明白该界限是量子相对熵单调性的一个结果。Lieb 和 Ruskai（1973a）；Lieb 和 Ruskai（1973b）通过引用 Lieb（1973）早期的结果，建立了量子熵的强次可加性以及条件量子熵的凹性，并且 Lieb 和 Ruskai（1973a）还表明，量子相对熵对部分迹的单调性是条件量子熵凹性的一个结果（定理 11.9.2 给出的证明归功于他们）。Araki 和 Lieb（1970） 证明了习题 11.7.10 中的不等式。Umegaki（1962）建立了量子相对熵的现代定义。它对态是非负的这一事实被称为 Klein 不等式（参见 Lanford 和 Robinson（1968）对 Klein 的归属）。Lindblad（1975）基于 Lieb 和 Ruskai（1973a; 1973b）的结果，建立了可分 Hilbert 空间中量子相对熵的单调性；Uhlmann（1977）将 Lindblad 的结果推广到更一般的情形。Coles 等人（2012）证明了命题 11.8.2。Ohya 和 Petz（1993，定理 1.15）证明了量子 Pinsker 不等式（在此表述为定理 11.9.1）。相干信息最早出现在 Schumacher 和 Nielsen（1996）中，他们证明了它遵循量子数据处理不等式（这是 第一个线索表明，相干信息将是表征量子容量的重要信息量。

熵不确定性关系有着悠久而有趣的历史。我们在这里不回顾这段历史，而是指向综述文章（Coles 等，2015）。熵不确定性关系一直备受关注，也许最显著的进展是在量子存储存在情况下的熵不确定性关系（Berta 等，2010）。我们给出的定理 11.9.5 的证明与（Coles 等，2012）中的证明相同，而后者又借鉴了（Tomamichel 和 Renner，2011）中的思想。

Fannes（1973）证明了他以自己名字命名的不等式，Audenaert（2007）对其进行了显著改进。Winter（2015b）证明了定理 11.10.3 中的不等式。早些时候，Alicki 和 Fannes（2004）证明了定理 11.10.3 中不等式的一个较弱版本（然而在量子信息理论中的许多用途上非常有用）。Berta 等人（2015b）Berta、Seshadreesan 和 Wilde 证明了定理 11.10.5（另见 Fawzi 和 Renner（2015））。]
]