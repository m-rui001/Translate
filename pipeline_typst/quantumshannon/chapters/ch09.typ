#import "../template.typ": *
== 第 9 章　距离度量

我们在第6章、第7章和第8章中详细讨论了主要的无噪声量子通信协议，如量子隐形传态、超密编码，它们的相干版本以及纠缠分发。每种协议都依赖于无噪声资源可用的假设。例如，纠缠分发协议假设有一个无噪声的量子比特通道可用来生成无噪声的纠缠比特。这种理想化使我们能够在不必考虑更复杂问题的情况下发展协议的主要原理，但在实践中，当存在噪声时，这些协议并不能如预期那样工作。

鉴于量子系统在实际中会受到噪声影响，我们希望有一种方法来确定协议的性能如何。最简单的方法是使用两种输出量子态的_距离度量_来比较理想协议的输出与实际协议的输出。也就是说，假设一个量子信息处理协议理想情况下应输出某个量子态$\| psi chevron.r$，但协议的实际输出是一个密度算符为$rho$的量子态。那么性能度量$P \( psi \, rho \)$应指示理想输出与实际输出的接近程度。图9.1 描述了理想协议与另一个有噪声的协议的比较。

本章介绍了两种距离度量，它们可以让我们确定两个量子态彼此有多接近。我们讨论的第一种距离度量是_迹距离_，第二种是_保真度_。（然而，请注意，保真度在严格的数学意义上并不是一种距离度量——尽管如此，我们仍将其作为量子态的“接近度”度量，因为它具有直观的操作解释。）这两种度量大多可以互换，但我们介绍两者是因为在特定情况下使用其中之一通常更为方便。

距离度量在量子香农理论中尤其重要，因为它们为我们提供了一种方法来确定协议的执行效果。回想一下香农的方法（在第 2 章中概述）对于无噪声和有噪声编码定理都是允许协议中存在轻微的错误，但要证明当块长度很大时，这种错误会消失。在后面的章节中，当我们证明量子编码定理时，我们借用了这种展示渐近小错误的技术，并以迹距离或保真度作为性能的衡量标准。
#fig("9.1", [距离度量量化了给定理想协议的输出（左侧所示）与利用噪声资源的实际协议（右侧所示的噪声量子通道 $cal(N)_(A arrow.r B)$）之间的差距。])[#image("/figures/F03969.png", width: 100%)]




=== 9.1　Trace Distance



我们首先介绍#idxterm("迹距离")迹距离。我们的介绍有些数学性，因为我们利用线性算子的范数来定义它。尽管带有这种数学色彩，本节仍提供了迹距离的直观操作解释。



==== 9.1.1　Trace Norm




#thmbox("定义", "9.1.1", [迹范数])[ 操作符的_迹范数_ #idxterm("迹范数")或_Schatten 1-范数_ $lr(bar.v.double M bar.v.double)_1$定义为
#eqn("9.1",[$ lr(bar.v.double M bar.v.double)_1 ≡ "Tr"{\| M \|} \, $])
，其中$\| M \| ≡ sqrt(M^dagger M)$。 ]



#thmbox("命题", "9.1.1", none)[ 一个算子 $M ∈ cal(L) \( cal(H) \, cal(H)' \)$ 的迹范数等于其奇异值的总和。 ]



#proofblock[回忆定义 3.3.1 中的内容，任何函数 $f$ 作用于厄米算子 $A$ 时，结果如下：
#eqn("9.2",[$ f \( A \) ≡ ∑_(i : alpha_i ∈ "Dom" \( f \)) f \( alpha_i \) \| i chevron.r chevron.l i \| \, $])
，其中 $∑_i alpha_i \| i chevron.r chevron.l i \|$ 是 $A$ 的谱分解。根据这两个定义，很容易证明 $M$ 的迹范数等于其奇异值的总和。实际上，设 $M = U Sigma V$ 为 $M$ 的奇异值分解，其中 $U$ 和 $V$ 是酉矩阵，$Sigma$ 是一个对角线上包含非负奇异值的矩形矩阵。然后我们可以写出
#eqn("9.3",[$ M = ∑_(i = 0)^(d - 1) sigma_i \| u_i chevron.r chevron.l v_i \| \, $])
，其中 $d$ 是 $M$ 的秩，${sigma_i}$ 是 $M$ 的严格正奇异值，${\| u_i chevron.r}$ 是 $U$ 对应集合 ${sigma_i}$ 的正交列，${\| v_i chevron.r}$ 是 $V$ 对应集合 ${sigma_i}$ 的正交行。 然后
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$M^dagger M$], [$= [∑_(j = 0)^(d - 1) sigma_j \| v_j chevron.r chevron.l u_j \|] [∑_(i = 0)^(d - 1) sigma_i \| u_i chevron.r chevron.l v_i \|]$], text(size: 9.2pt)[(9.4)],
  [$$], [$= ∑_(i \, j = 0)^(d - 1) sigma_j sigma_i \| v_j chevron.r chevron.l u_j \| \| u_i chevron.r chevron.l v_i \|$], text(size: 9.2pt)[(9.5)],
  [$$], [$= ∑_(i = 0)^(d - 1) sigma_i^2 \| v_i chevron.r chevron.l v_i \| \,$], text(size: 9.2pt)[(9.6)]
)
]
以便
#eqn("9.7",[$ sqrt(M^dagger M) = ∑_(i = 0)^(d - 1) sqrt(sigma_i^2) \| v_i chevron.r chevron.l v_i \| = ∑_(i = 0)^(d - 1) sigma_i \| v_i chevron.r chevron.l v_i \| \, $])
最终意味着
#eqn("9.8",[$ "Tr"{\| M \|} = ∑_(i = 0)^(d - 1) sigma_i . $])
 这也意味着
#eqn("9.9",[$ lr(bar.v.double M bar.v.double)_1 = "Tr"{ sqrt(M M^dagger) } \, $])
因为$M M^dagger$和$M^dagger M$的奇异值相同（这是习题 4.1.4 的关键）。同样可以很容易地证明，厄米算子的迹范数等于其特征值的绝对值之和。]


迹范数确实是一个_范数_，因为它满足以下三个性质：非负性、齐次性和三角不等式。


#thmbox("性质", "9.1.1", [非负定性])[ 一个算符 $M$ 的迹范数是非负定的:
#eqn("9.10",[$ lr(bar.v.double M bar.v.double)_1 gt.eq 0 . $])
 当且仅当算符 $M$ 为零算符时，迹范数才等于零:
#eqn("9.11",[$ lr(bar.v.double M bar.v.double)_1 = 0 arrow.l.r.double M = 0 . $])


]



#thmbox("性质", "9.1.2", [齐次性])[ 对于任意常数 $c ∈ bb(C)$, 
#eqn("9.12",[$ lr(bar.v.double c M bar.v.double)_1 = lr(|c|) lr(bar.v.double M bar.v.double)_1 . $])


]



#thmbox("性质", "9.1.3", [三角不等式])[对于任意两个算子 $M \, N ∈ cal(L) \( cal(H) \, cal(H)' \)$，下列三角不等式成立：
#eqn("9.13",[$ lr(bar.v.double M + N bar.v.double)_1 lt.eq lr(bar.v.double M bar.v.double)_1 + lr(bar.v.double N bar.v.double)_1 . $])


]


非负定性是因为一个算子的奇异值之和是非负的，并且当且仅当奇异值之和等于零时，所有奇异值都等于零（从而算子也等于零）。齐次性直接来自于 $\| c M \| = \| c \| \| M \|$ 的事实。我们稍后将给出三角不等式的证明（不过仅针对特殊情况）。下面的习题 9.1.1 要求你证明它对方形算子也成立。

迹范数的另外三个重要性质是它在等距变换下的不变性、凸性以及变分刻画。下面的每个性质在量子香农理论中常常作为有用的工具出现。


#thmbox("性质", "9.1.4", [等距不变性])[迹范数在乘以等距变换$U$和$V$时是不变的:
#eqn("9.14",[$ lr(bar.v.double U M V^dagger bar.v.double)_1 = lr(bar.v.double M bar.v.double)_1 . $])


]



#thmbox("性质", "9.1.5", [凸性])[ 对于任意两个算子 $M \, N ∈ cal(L) \( cal(H) \, cal(H)' \)$ 和 $lambda ∈ \[ 0 \, 1 \]$，下列不等式成立 
#eqn("9.15",[$ lr(bar.v.double lambda M + \( 1 - lambda \) N bar.v.double)_1 lt.eq lambda lr(bar.v.double M bar.v.double)_1 + \( 1 - lambda \) lr(bar.v.double N bar.v.double)_1 . $])


]


等距不变性成立，因为 $M$ 和 $U M V^dagger$ 具有相同的奇异值。凸性直接来自三角不等式和齐次性（因此，从这个意义上说，任何范数都是凸的）。


#thmbox("性质", "9.1.6", [变分表征])[ 对于方阵算子 $M ∈ cal(L) \( cal(H) \)$，其迹范数的以下变分表征成立 
#eqn("9.16",[$ lr(bar.v.double M bar.v.double)_1 = max_U lr(|"Tr"{M U}|) \, $])
，其中优化是针对所有酉算子的。 ]



#proofblock[上述表征通过对 $M$ 进行奇异值分解得到 $M = W D V$，其中 $W$ 和 $V$ 为酉矩阵，$D$ 为奇异值的对角矩阵。应用柯西–施瓦茨不等式得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|"Tr"{M U}|)$], [$= lr(|"Tr"{W D V U}|) = lr(|"Tr"{sqrt(D) sqrt(D) V U W}|)$], text(size: 9.2pt)[(9.17)],
  [$$], [$lt.eq sqrt("Tr"{sqrt(D) sqrt(D)}) sqrt("Tr"{(sqrt(D) V U W)^dagger sqrt(D) V U W})$], text(size: 9.2pt)[(9.18)],
  [$$], [$= "Tr"{D} = lr(bar.v.double M bar.v.double)_1 .$], text(size: 9.2pt)[(9.19)]
)
]
 该不等式是希尔伯特–施密特内积柯西–施瓦茨不等式的结果：
#eqn("9.20",[$ lr(|"Tr"{A^dagger B}|) lt.eq sqrt("Tr"{A^dagger A}) sqrt("Tr"{B^dagger B}) . $])
 通过选择 $U = V^dagger W^dagger$ 可以得到等号，从而恢复 （（9.16））。 ]



#exer("9.1.1")[ 证明三角不等式(性质 9.1.3)对于方形算子$M \, N ∈ cal(L) \( cal(H) \)$成立。(提示：使用性质 9.1.6 中的刻画。) ]




==== 9.1.2　距离迹标的距离



迹范数引入了一种自然的距离度量，称为_迹距离_。


#thmbox("定义", "9.1.2", [迹距离])[ 给定任意两个算符 $M \, N ∈ cal(L) \( cal(H) \, cal(H)' \)$，它们之间的迹距离如下：
#eqn("9.21",[$ lr(bar.v.double M - N bar.v.double)_1 . $])


]


迹距离作为衡量两个量子态（其密度算符分别为 $rho$ 和 $sigma$）可区分性的一种方法尤其有用。以下界限适用于任意两个密度算符 $rho$ 和 $sigma$ 之间的迹距离：
#eqn("9.22",[$ 0 lt.eq lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq 2 . $])
 有时采用 	_归一化_ 的迹距离 $1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1$ 会很有用，这样 $1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 ∈ [0 \, 1]$。公式（9.22）中的下界适用于两个量子态相等的情况——量子态 $rho$ 和 $sigma$ 当且仅当它们的迹距离为零时相等。迹距离为零的物理含义是没有任何测量可以区分 $rho$ 和 $sigma$。公式（9.22）中的上界来自三角不等式：
#eqn("9.23",[$ lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq lr(bar.v.double rho bar.v.double)_1 + lr(bar.v.double sigma bar.v.double)_1 = 2 . $])
 当 $rho$ 和 $sigma$ 在正交子空间上有支撑时，迹距离达到最大值。 稍后，我们将在引入保真度之后证明这是唯一发生这种情况的情形。最大迹距离的物理含义是存在一种测量方法可以完美区分 $rho$ 与 $sigma$。我们在第 9.1.4 节中更详细地讨论了迹距离的这些操作性解释。


#exer("9.1.2")[ 证明两个量子比特密度算符 $rho$ 和 $sigma$ 之间的迹距离等于它们各自的布洛赫向量 $arrow(r)$ 和 $arrow(s)$ 之间的欧几里得距离，其中 
#eqn("9.24",[$ rho = 1 / 2 (I + arrow(r) dot.op arrow(sigma)) \, sigma = 1 / 2 (I + arrow(s) dot.op arrow(sigma)) . $])
。 也就是说，证明 $lr(bar.v.double rho - sigma bar.v.double)_1 = lr(bar.v.double arrow(r) - arrow(s) bar.v.double)_2$。 ]



#exer("9.1.3")[ 证明迹距离服从望远镜性质：
#eqn("9.25",[$ lr(bar.v.double rho_1 ⊗ rho_2 - sigma_1 ⊗ sigma_2 bar.v.double)_1 lt.eq lr(bar.v.double rho_1 - sigma_1 bar.v.double)_1 + lr(bar.v.double rho_2 - sigma_2 bar.v.double)_1 \, $])
 对于任意密度算符 $rho_1$、$rho_2$、$sigma_1$、$sigma_2$。 （提示：首先证明 $lr(bar.v.double rho ⊗ omega - sigma ⊗ omega bar.v.double)_1 = lr(bar.v.double rho - sigma bar.v.double)_1 \,$ 对于任意密度算符 $rho$、$sigma$、$omega$。） ]



#exer("9.1.4")[ 证明迹距离对于等距量子通道是不变的，其意义如下：
#eqn("9.26",[$ lr(bar.v.double rho - sigma bar.v.double)_1 = lr(bar.v.double U rho U^dagger - U sigma U^dagger bar.v.double)_1 \, $])
 其中 $U$ 是一个等距变换。 式（9.26）的物理含义是，对两个态同时应用等距量子通道不会增加或减少它们的可区分性。 ]




==== 9.1.3　作为概率差的追踪距离



我们现在陈述并证明一个重要的引理，它提供了一种描述迹距离的替代且有用的方法。这种特定的描述在随后的许多关于迹距离的引理证明中都有应用。


#thmbox("引理", "9.1.1", none)[ 量子态 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 之间的归一化迹距离 $1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1$ 等于两个态 $rho$ 和 $sigma$ 对相同测量结果 $Lambda$:
#eqn("9.27",[$ 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 = max_(0 lt.eq Lambda lt.eq I) "Tr"{Lambda (rho - sigma)} . $])
 可能产生的最大概率差。 上述最大化是针对所有特征值被上界为一的半正定算子 $Lambda ∈ cal(L) \( cal(H) \)$ 进行的。 ]



#proofblock[考虑差分算子 $rho - sigma$ 是厄米的，因此我们可以将其对角化如下：
#eqbody([$ rho - sigma = ∑_i lambda_i \| i chevron.r chevron.l i \| \, $])
，其中 ${ \| i chevron.r }$ 是一组正交归一的本征向量，${ lambda_i }$ 是一组实本征值。我们定义 
#eqn("9.28",[$ P ≡ ∑_(i : lambda_i gt.eq 0) lambda_i \| i chevron.r chevron.l i \| \, Q ≡ ∑_(i : lambda_i < 0) lr(|lambda_i|) \| i chevron.r chevron.l i \| \, $])
，这意味着 $P$ 和 $Q$ 是半正定的，并且 
#eqn("9.29",[$ rho - sigma = P - Q . $])
。同时考虑 $P Q = 0$，并设 $Pi_P$ 和 $Pi_Q$ 分别表示 $P$ 和 $Q$ 支持空间上的投影：
#eqn("9.30",[$ Pi_P ≡ ∑_(i : lambda_i gt.eq 0) \| i chevron.r chevron.l i \| \, Pi_Q ≡ ∑_(i : lambda_i < 0) \| i chevron.r chevron.l i \| . $])
。于是得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_P P Pi_P$], [$= P \, Pi_Q Q Pi_Q = Q \,$], text(size: 9.2pt)[(9.31)],
  [$Pi_P Q Pi_P$], [$= 0 \, Pi_Q P Pi_Q = 0 .$], text(size: 9.2pt)[(9.32)]
)
]
。以下性质同样成立：
#eqn("9.33",[$ lr(|rho - sigma|) = lr(|P - Q|) = P + Q . $])
，因为 $P$ 和 $Q$ 的支持空间是正交的，并且算子 $P - Q$ 的绝对值取其本征值的绝对值。因此，
#eqn("9.34",[$ lr(bar.v.double rho - sigma bar.v.double)_1 = "Tr"{lr(|rho - sigma|)} = "Tr"{P + Q} = "Tr"{P} + "Tr"{Q} . $])
。但是 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{P} - "Tr"{Q}$], [$= "Tr"{P - Q} = "Tr"{rho - sigma}$], text(size: 9.2pt)[(9.35)],
  [$$], [$= "Tr"{rho} - "Tr"{sigma} = 0 .$], text(size: 9.2pt)[(9.36)]
)
]
，最后的等式是因为两个量子态的迹都是单位值。因此，$"Tr"{P} = "Tr"{Q}$ 和 
#eqn("9.37",[$ lr(bar.v.double rho - sigma bar.v.double)_1 = 2 dot.op "Tr"{P} . $])
。 那么考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_P (rho - sigma)}$], [$= "Tr"{Pi_P (P - Q)} = "Tr"{Pi_P P}$], text(size: 9.2pt)[(9.38)],
  [$$], [$= "Tr"{P} = 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 .$], text(size: 9.2pt)[(9.39)]
)
]
现在我们证明算符$Pi_P$是最大化算符。设$Lambda$为任意一个谱上界为一的正半定算子。那么
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Lambda (rho - sigma)}$], [$= "Tr"{Lambda (P - Q)} lt.eq "Tr"{Lambda P}$], text(size: 9.2pt)[(9.40)],
  [$$], [$lt.eq "Tr"{P} = 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 .$], text(size: 9.2pt)[(9.41)]
)
]
第一个不等式是因为$Lambda$和$Q$是非负的，因此$"Tr"{ Lambda Q }$是非负的。第二个不等式成立，因为$Lambda lt.eq I$。最终等式由（9.37）导出。]



#exer("9.1.5")[ 设 $rho = \| 0 chevron.r chevron.l 0 \|$ 和 $sigma = \| + chevron.r chevron.l + \|$。计算 $P$、 $Q$、$Pi_P$ 和 $Pi_Q$，如 （9.28） 和 （9.30） 所定义，对于此 $rho$ 和 $sigma$ 的选择。计算 迹距离 $lr(bar.v.double rho - sigma bar.v.double)_1$。 ]



#exer("9.1.6")[ 证明任意厄米算子$omega$的迹范数由以下优化给出：
#eqn("9.42",[$ lr(bar.v.double omega bar.v.double)_1 = max_(- I lt.eq Lambda lt.eq I) "Tr"{Lambda omega} . $])


]




==== 9.1.4　追踪距离的操作解释



我们现在提供一个#idxterm("迹距离！操作性解释")轨迹距离的操作性解释，将其视为两种量子态的可区分性。该解释来自于一个假设检验#idxterm("量子假设检验")情景。假设 Bob 为 Alice 准备两种量子态中的一种$rho_0$或$rho_1$进行区分。进一步假设他事先同样可能准备$rho_0$或$rho_1$。令 $X$ 表示分配给先验概率的伯努利随机变量，使得 $p_X \( 0 \) = p_X \( 1 \) = 1 \/ 2$。Alice 可以执行具有元素 $Lambda ≡ {Lambda_0 \, Lambda_1}$ 的二进制 POVM 来区分这两种态。也就是说，如果她从测量中得到结果“0”，Alice 猜测所讨论的态为$rho_0$；如果她得到结果“1”，则猜测所讨论的态为$rho_1$。令 $Y$ 表示 伯努利随机变量分配给她测量的经典结果。这个假设检验情境下的成功概率 $p_("succ") \( Lambda \)$ 是在状态为 $rho_0$ 时检测到“0”的概率与在状态为 $rho_1$ 时检测到“1”的概率之和：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_("succ") \( Lambda \)$], [$= p_(Y \| X) \( 0 \| 0 \) p_X \( 0 \) + p_(Y \| X) \( 1 \| 1 \) p_X \( 1 \)$], text(size: 9.2pt)[(9.43)],
  [$$], [$= "Tr"{Lambda_0 rho_0} 1 / 2 + "Tr"{Lambda_1 rho_1} 1 / 2 .$], text(size: 9.2pt)[(9.44)]
)
]
 我们可以使用完备关系 $Lambda_0 + Lambda_1 = I$ 来简化这个表达式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_("succ") \( Lambda \)$], [$= 1 / 2 ("Tr"{Lambda_0 rho_0} + "Tr"{(I - Lambda_0) rho_1})$], text(size: 9.2pt)[(9.45)],
  [$$], [$= 1 / 2 ("Tr"{Lambda_0 rho_0} + "Tr"{rho_1} - "Tr"{Lambda_0 rho_1})$], text(size: 9.2pt)[(9.46)],
  [$$], [$= 1 / 2 ("Tr"{Lambda_0 rho_0} + 1 - "Tr"{Lambda_0 rho_1})$], text(size: 9.2pt)[(9.47)],
  [$$], [$= 1 / 2 (1 + "Tr"{Lambda_0 (rho_0 - rho_1)}) .$], text(size: 9.2pt)[(9.48)]
)
]
 现在 Alice 在选择 POVM $Lambda = {Lambda_0 \, Lambda_1}$ 来区分状态 $rho_0$ 和 $rho_1$ 时有自由，她希望选择一个可以最大化成功概率 $p_("succ") \( Lambda \)$ 的测量。因此，我们可以定义相对于所有测量的成功概率如下：
#eqn("9.49",[$ p_("succ") ≡ max_Lambda p_("succ") \( Lambda \) = max_Lambda 1 / 2 (1 + "Tr"{Lambda_0 (rho_0 - rho_1)}) . $])
 我们可以根据引理 9.1.1 中的表征，将上述量用迹距离重新表述，因为该表达式 最大化运算内部仅涉及算子$med Lambda_0$:
#eqn("9.50",[$ p_("succ") = 1 / 2 (1 + 1 / 2 lr(bar.v.double rho_0 - rho_1 bar.v.double)_1) . $])
。因此，归一化迹距离具有操作意义，即它与在量子假设检验实验中区分两个量子态$rho_0$和$rho_1$的最大成功概率呈线性关系。从上述成功概率的表达式可以清楚地看出，当$lr(bar.v.double rho_0 - rho_1 bar.v.double)_1$等于零时，这些态是不可区分的。也就是说，对于Alice而言，随机猜测状态可能是什么是一样的，在这种情况下，她也只能有$1 \/ 2$的概率是正确的。另一方面，当$lr(bar.v.double rho_0 - rho_1 bar.v.double)_1$达到最大值时，这些态是完全可区分的，而区分它们的测量由两个投影算子组成：一个投影到 $rho_0 - rho_1$ 和其他在 $rho_0 - rho_1$ 的负特征空间上投影。从这个意义上说，我们可以说归一化的迹距离是在假设检验实验中偏离随意猜测的程度。


#exer("9.1.7")[ 假设在上述假设检验情境中，先验概率不是均匀的，而分别等于 $p_0$ 和 $p_1$。证明成功概率改为由 
#eqn("9.51",[$ p_("succ") = 1 / 2 (1 + lr(bar.v.double p_0 rho_0 - p_1 rho_1 bar.v.double)_1) . $])
 给出

]




==== 9.1.5　Trace 距离引理



我们提出了引理 9.1.1 的几个有用推论及其相应的证明。这些推论包括三角不等式、对接近状态的度量以及迹距离的单调性。每一个这些推论都在量子香农理论的许多证明中有应用。


#thmbox("引理", "9.1.2", none)[ 【三角不等式】迹距离 #idxterm("迹距离！三角不等式") 遵守三角不等式。对于任意三个量子态 $rho$、$sigma$、$tau ∈ cal(D) \( cal(H) \)$，以下不等式成立：
#eqn("9.52",[$ lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq lr(bar.v.double rho - tau bar.v.double)_1 + lr(bar.v.double tau - sigma bar.v.double)_1 . $])


]



#proofblock[选择 $Pi$ 作为 $lr(bar.v.double rho - sigma bar.v.double)_1$ 的最大化算子（根据 引理 9.1.1），使得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double rho - sigma bar.v.double)_1$], [$= 2 dot.op "Tr"{Pi (rho - sigma)}$], text(size: 9.2pt)[(9.53)],
  [$$], [$= 2 dot.op "Tr"{Pi (rho - tau)} + 2 dot.op "Tr"{Pi (tau - sigma)}$], text(size: 9.2pt)[(9.54)],
  [$$], [$lt.eq lr(bar.v.double rho - tau bar.v.double)_1 + lr(bar.v.double tau - sigma bar.v.double)_1 .$], text(size: 9.2pt)[(9.55)]
)
]
 最后一个不等式成立是因为一般情况下，最大化 $lr(bar.v.double rho - sigma bar.v.double)_1$ 的算子 $Pi$ 并不是同时最大化 $lr(bar.v.double rho - tau bar.v.double)_1$ 和 $lr(bar.v.double tau - sigma bar.v.double)_1$ 的算子。 ]



#thmbox("推论", "9.1.1", [关于近似态的测量])[ 假设我们有两个量子态 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 和一个算符 $Pi ∈ cal(L) \( cal(H) \)$，使得 $0 lt.eq Pi lt.eq I$。那么 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi rho}$], [$gt.eq "Tr"{Pi sigma} - 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1$], text(size: 9.2pt)[(9.56)],
  [$$], [$gt.eq "Tr"{Pi sigma} - lr(bar.v.double rho - sigma bar.v.double)_1 .$], text(size: 9.2pt)[(9.57)]
)
]


]



#proofblock[考虑以下论证：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1$], [$= max_(0 lt.eq Lambda lt.eq I) {"Tr"{Lambda (sigma - rho)}}$], text(size: 9.2pt)[(9.58)],
  [$$], [$gt.eq "Tr"{Pi (sigma - rho)}$], text(size: 9.2pt)[(9.59)],
  [$$], [$= "Tr"{Pi sigma} - "Tr"{Pi rho} .$], text(size: 9.2pt)[(9.60)]
)
]
 第一个等式由引理 9.1.1 得出。 第一个不等式是因为 $Lambda$ 是最大化算子，并且 只能导致比另一个算子 $Pi$ 产生的概率差异更大 这样 $0 lt.eq Pi lt.eq I$。 ]


我们在量子香农理论中使用推论 9.1.1 的最常见方式是在以下情景下。假设对量子态 $sigma$:
#eqn("9.61",[$ "Tr"{Pi sigma} gt.eq 1 - epsilon \, $])
 的算符 $Pi$ 测量以高概率成功，其中 $epsilon$ 是一个很小的正数。进一步假设另一个量子态 $rho$ 在迹距离上与 $sigma$:
#eqn("9.62",[$ lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq epsilon . $])
 $epsilon$-接近。则推论 9.1.1 给出了一个直观的结果，即通过将（9.61）和（9.62）代入（9.57），该测量在与 $sigma$:
#eqn("9.63",[$ "Tr"{Pi rho} gt.eq 1 - 2 epsilon \, $])
 接近的状态 $rho$ 上也能以高概率成功。


#exer("9.1.8")[ 证明（9.57）对任意厄米算符$rho$和$sigma$成立，方法是利用习题 9.1.6 的结果。 ]


接下来我们讨论在丢弃一个系统时迹距离的单调性。这个推论的解释是，丢弃一个系统不会增加两个量子态的可区分性。也就是说，对于更大的系统进行全局测量可能比对单个子系统进行局部测量更能区分这两个状态。实际上，单调性的证明正是完全遵循了这个直觉，图 9.2 描述了其背后的直觉。
#fig("9.2", [图中的任务是让 Bob 使用二值测量区分状态 $rho_(A B)$ 和状态 $sigma_(A B)$。
如果 Bob 无法访问系统 $B$，他可以仅在系统 $A$ 上执行最优测量。
如果他也可以访问系统 $B$，那么他可以在系统 $A$ 和 $B$ 上执行最优联合测量。
我们预计，如果他执行联合测量，可以更可靠地区分这些状态，因为其他系统 $B$ 中可能存在更多关于状态的信息。
由于迹距离是可区分性的一种度量，我们预计它应当满足以下不等式：$lr(bar.v.double rho_A - sigma_A bar.v.double)_1 lt.eq lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1$（如果用于可区分性测试的系统较少，则状态的可区分性较低）。])[#image("/figures/F03970.png", width: 100%)]



#thmbox("推论", "9.1.2", [迹距离的单调性])[ 设 $rho_(A B) \, sigma_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。 迹距离#idxterm("迹距离！单调性") 在丢弃子系统时是单调的：
#eqn("9.64",[$ lr(bar.v.double rho_A - sigma_A bar.v.double)_1 lt.eq lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 . $])


]



#proofblock[考虑
#eqn("9.65",[$ lr(bar.v.double rho_A - sigma_A bar.v.double)_1 = 2 dot.op "Tr"{Lambda_A (rho_A - sigma_A)} \, $])
 对于某个半正定算符$Lambda_A lt.eq I_A$。那么
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$2 dot.op "Tr"{Lambda_A (rho_A - sigma_A)}$], [$= 2 dot.op "Tr"{(Lambda_A ⊗ I_B) (rho_(A B) - sigma_(A B))}$], text(size: 9.2pt)[(9.66)],
  [$$], [$lt.eq 2 dot.op max_(0 lt.eq Lambda_(A B) lt.eq I) "Tr"{Lambda_(A B) (rho_(A B) - sigma_(A B))}$], text(size: 9.2pt)[(9.67)],
  [$$], [$= lr(bar.v.double rho_(A B) - sigma_(A B) bar.v.double)_1 .$], text(size: 9.2pt)[(9.68)]
)
]
 第一个等号成立是因为量子理论的局部预测应当与其全局预测一致（如第 4.3.3.2 节所讨论）。不等号成立是因为局部算符$Lambda_A$给出的概率差从不超过对所有全局算符求最大值的结果。最后的等号成立是根据引理 9.1.1 中迹距离的特征。 ]



#exer("9.1.9")[设 $rho \, sigma ∈ cal(D) \( cal(H)_A \)$ 和 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为量子通道。证明迹距离关于通道 $cal(N)$ 的作用是单调的 
#eqn("9.69",[$ lr(bar.v.double cal(N) \( rho \) - cal(N) \( sigma \) bar.v.double)_1 lt.eq lr(bar.v.double rho - sigma bar.v.double)_1 . $])
 （提示：使用推论 9.1.2 和习题 9.1.4 的结果。） ]


前一练习的结果值得解读。它指出，量子通道 $cal(N)$ 使两个量子态 $rho$ 和 $sigma$ 变得不那么容易区分。也就是说，噪声通道倾向于“模糊”两个态，使它们看起来比量子通道作用之前更相似。


#exer("9.1.10")[ 证明一个测量可以达到迹距离，具体如下：
#eqn("9.70",[$ lr(bar.v.double rho - sigma bar.v.double)_1 = max_({Lambda_x}) ∑_x lr(|"Tr"{ Lambda_x rho } - "Tr"{ Lambda_x sigma }|) \, $])
 其中 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 并且优化是针对所有 POVM ${ Lambda_x }$ 进行的。提示：使用习题 9.1.9 的结果来显示对于任何 POVM 的选择，以下界成立：
#eqn("9.71",[$ lr(bar.v.double rho - sigma bar.v.double)_1 gt.eq ∑_x lr(|"Tr"{ Lambda_x rho } - "Tr"{ Lambda_x sigma }|) . $])
 接下来，使用引理 9.1.1 的证明中的推导来构造一个达到该界的最优测量。（进一步提示：考虑测量 ${ Pi_P \, Pi_Q }$。） ]



#exer("9.1.11")[ 证明迹距离是_强凸的_。也就是说，对于两个集合 ${p_(X_1) \( x \) \, rho_x}$ 和 ${p_(X_2) \( x \) \, sigma_x}$，如果对所有 $x$ 满足 $rho_x \, sigma_x ∈ cal(D) \( cal(H) \)$，则以下不等式成立 
#eqmulti("9.72",[$ lr(bar.v.double ∑_x p_(X_1) \( x \) rho_x - ∑_x p_(X_2) \( x \) sigma_x bar.v.double)_1\
lt.eq ∑_x lr(|p_(X_1) \( x \) - p_(X_2) \( x \)|) + ∑_x p_(X_1) \( x \) lr(bar.v.double rho_x - sigma_x bar.v.double)_1 . $])


]




==== 9.1.6　信道可区分性与钻石范数

 #idxterm("钻石范数距离")#idxterm("信道可区分性") 鉴于迹距离在量子状态区分方面的操作性解释（参见第9.1.4节），下一个自然的问题是理解我们如何区分一个量子信道与另一个量子信道。也就是说，我们希望理解从操作意义上看两个量子信道彼此有多接近。为此，有一个假设检验情景，它扩展了第9.1.4节的情景。在第9.1.4节的状态区分协议中，实际上只有两步：Bob 随机准备两种状态中的一种并将该状态发送给 Alice，然后 Alice 进行测量以尝试弄清楚 Bob 准备的是哪一种。

在区分信道时，有一个额外的自由度：信道接受一个输入量子态，然后将其转换为输出量子态。这表明我们应该在信道可区分性场景中允许一个额外的步骤，即爱丽丝准备一个量子态。设 $cal(N) \, cal(M) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为量子信道。增强的假设检验场景包含以下步骤：


#listblock((
li([1.], [Alice 准备了一个状态 $rho_A$，并将其发送给 Bob。]),
li([2.], [Bob 抛出公平的硬币，根据结果，他会根据 $rho_A$ 采取行动。 其中 $cal(N)$ 或 $cal(M)$。Bob 发送 通向爱丽丝。]),
li([3.], [然后爱丽丝进行测量以弄清楚鲍勃应用了哪个通道。]),
))


根据我们在前一节的推导，我们可以立即得出，使用这种协议区分通道的成功概率等于
#eqn("9.73",[$ 1 / 2 (1 + 1 / 2 lr(bar.v.double cal(N)_(A arrow.r B) \( rho_A \) - cal(M)_(A arrow.r B) \( rho_A \) bar.v.double)_1) . $])
 然而，很明显，爱丽丝通过针对她选择的输入态最大化该量，可能会提高成功概率。这导致成功概率的以下表达式：
#eqn("9.74",[$ 1 / 2 (1 + 1 / 2 max_(rho_A ∈ cal(D) \( cal(H)_A \)) lr(bar.v.double cal(N)_(A arrow.r B) \( rho_A \) - cal(M)_(A arrow.r B) \( rho_A \) bar.v.double)_1) . $])


这表明我们应该考虑数量
#eqn("9.75",[$ max_(rho_A ∈ cal(D) \( cal(H)_A \)) lr(bar.v.double cal(N)_(A arrow.r B) \( rho_A \) - cal(M)_(A arrow.r B) \( rho_A \) bar.v.double)_1 $])
作为我们衡量通道$cal(N)$和$cal(M)$可区分性的标准。然而，仍然存在一个问题，因为区分通道的协议并不如它可能的那样通用。也就是说，它排除了爱丽丝为了区分通道而准备纠缠态的可能性。区分通道的最通用协议包括以下步骤（见图 9.3）：


#listblock((
li([1.], [Alice 在系统 $R$ 和 $A$ 上准备了一个状态 $rho_(R A)$ 并发送 系统 $A$ 到 Bob。参考系统 $R$ 可以具有任意大的维度。]),
li([2.], [Bob 抛出公平的硬币，根据结果，他会根据 $A$ 采取行动。 系统中具有$cal(N)$或$cal(M)$的系统，产生输出 系统 $B$。鲍勃将系统 $B$ 发送给爱丽丝。]),
li([3.], [然后，Alice 对系统 $R$ 和 $B$ 进行测量，以确定 Bob 使用了哪个通道。]),
))



#fig("9.3", [爱丽丝区分不同通道的协议（在正文中描述）。])[#image("/figures/F03971.png", width: 100%)]
 在这样的协议中，我们允许爱丽丝准备一个纠缠态的可能性。事实证明，有时候可能会有巨大的差异 在爱丽丝判断哪个通道被应用的能力上，如果我们允许或不允许准备纠缠态（这取决于通道）。

根据之前的相同推理，并允许对爱丽丝可能准备的所有输入态进行优化，爱丽丝在区分通道时的成功概率如下：
#eqn("9.76",[$ 1 / 2 (1 + 1 / 2 sup_n max_(rho_(R_n A)) lr(bar.v.double ("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( rho_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( rho_(R_n A) \) bar.v.double)_1) \, $])
 其中 $rho_(R_n A) ∈ cal(D) \( cal(H)_(R_n) ⊗ cal(H)_A \)$。在上述公式中，$n$ 是一个正整数，对应于参考系统 $R_n$ 的维数。事前我们需要对该维数取上确界，因为我们尚未对参考系统所需的维数设定界限。上述公式中出现的通道距离度量被称为通道之间的菱形范数距离：


#thmbox("定义", "9.1.3", [钻石范数距离])[ 设 $cal(N) \, cal(M) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为量子通道。钻石范数距离定义为 
#eqn("9.77",[$ lr(bar.v.double cal(N) - cal(M) bar.v.double)_suit.diamond.stroked ≡ sup_n max_(rho_(R_n A)) lr(bar.v.double ("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( rho_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( rho_(R_n A) \) bar.v.double)_1 \, $])
， 其中 $rho_(R_n A) ∈ cal(D) \( cal(H)_(R_n) ⊗ cal(H)_A \)$。 ]


鉴于上述定义，一个自然的问题是我们是否可以对所需参考系统的维度加以限制。事实上，这是可能的，正如下列定理所述：


#thmbox("定理", "9.1.1", none)[ 设 $cal(N) \, cal(M) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为量子通道。那么 
#eqn("9.78",[$ lr(bar.v.double cal(N) - cal(M) bar.v.double)_suit.diamond.stroked = max_(\| psi chevron.r_(R A)) lr(bar.v.double ("id"_R ⊗ cal(N)_(A arrow.r B)) \( \| psi chevron.r chevron.l psi \|_(R A) \) - ("id"_R ⊗ cal(M)_(A arrow.r B)) \( \| psi chevron.r chevron.l psi \|_(R A) \) bar.v.double)_1 \, $])
 其中优化是关于所有 $\| psi chevron.r_(R A) ∈ cal(H)_R ⊗ cal(H)_A$ 的，使得 $lr(bar.v.double \| psi chevron.r_(R A) bar.v.double)_2 = 1$，且 $dim \( cal(H)_R \) = dim \( cal(H)_A \)$。 ]



#proofblock[该定理是迹范数的凸性和施密特分解的一个直接结果。事实上，设 $rho_(R_n A)$ 为系统 $R_n$ 和 $A$ 的任意密度算符。设 $∑_x p_X \( x \) \| psi^x chevron.r chevron.l psi^x \|_(R_n A)$ 为 $rho_(R_n A)$ 的谱分解。根据迹范数的凸性，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lr(bar.v.double ("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( rho_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( rho_(R_n A) \) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double ∑_x p_X \( x \) [("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( \| psi^x chevron.r chevron.l psi^x \|_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( \| psi^x chevron.r chevron.l psi^x \|_(R_n A) \)] bar.v.double)_1$], text(size: 9.2pt)[(9.79)],
  [$$], [$lt.eq ∑_x p_X \( x \) lr(bar.v.double [("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( \| psi^x chevron.r chevron.l psi^x \|_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( \| psi^x chevron.r chevron.l psi^x \|_(R_n A) \)] bar.v.double)_1$], text(size: 9.2pt)[(9.80)],
  [$$], [$lt.eq lr(bar.v.double [("id"_(R_n) ⊗ cal(N)_(A arrow.r B)) \( \| psi_(*)^x chevron.r chevron.l psi_(*)^x \|_(R_n A) \) - ("id"_(R_n) ⊗ cal(M)_(A arrow.r B)) \( \| psi_(*)^x chevron.r chevron.l psi_(*)^x \|_(R_n A) \)] bar.v.double)_1 \,$], text(size: 9.2pt)[(9.81)]
)
]
， 其中最后的不等式是因为平均值永远不大于最大值，并且我们设 $\| psi_(*)^x chevron.r_(R_n A)$ 表示给出最大值的态向量。根据施密特分解定理（定理 3.8.1），$\| psi_(*)^x chevron.r_(R_n A)$ 的施密特秩不大于 $dim \( cal(H)_A \)$，这意味着 $\| psi_(*)^x chevron.r_(R_n A)$ 可以嵌入张量积希尔伯特空间 $cal(H)_R ⊗ cal(H)_A$，使得 $dim \( cal(H)_R \) = dim \( cal(H)_A \)$。由于这个界对任意密度算符 $rho_(R_n A)$ 都成立，因此定理的结论得证。 ]


根据上述定理的结果，我们可以将（9.78）中的结果视为钻石范数距离的定义。钻石范数距离的主要用途是比较量子通道。例如，在研究量子通道的经典容量（第20章）时，我们希望比较给定协议模拟无噪声经典通道的效果，而钻石范数距离提供了一种自然的方法。量子容量定理（第24章）的情况类似：在这里，我们希望比较协议模拟无噪声量子通道的效果，并且可以使用钻石范数距离来量化性能。


#exer("9.1.12")[ 假设 Alice 被限制使用系统 $R_n$ 和 $A$ 上的可分离态来区分两个量子通道 $cal(N)$ 和 $cal(M)$。 证明这样做的成功概率由 
#eqn("9.82",[$ 1 / 2 (1 + 1 / 2 max_(\| psi chevron.r_A) lr(bar.v.double cal(N)_(A arrow.r B) \( \| psi chevron.r chevron.l psi \|_A \) - cal(M)_(A arrow.r B) \( \| psi chevron.r chevron.l psi \|_A \) bar.v.double)_1) \, $])
 给出，其中 $\| psi chevron.r chevron.l psi \|_A ∈ cal(D) \( cal(H)_A \)$。 ]



#exer("9.1.13")[ 假设通道 $cal(N)$ 和 $cal(M)$ 定义如下：
#eqn("9.83",[$ cal(N) \( X_A \) = "Tr"{ X_A } rho_B \, cal(M) \( X_A \) = "Tr"{ X_A } sigma_B \, $])
 其中 $X_A ∈ cal(L) \( cal(H)_A \)$ 和 $rho_B \, sigma_B ∈ cal(D) \( cal(H)_B \)$。证明 
#eqn("9.84",[$ lr(bar.v.double cal(N) - cal(M) bar.v.double)_suit.diamond.stroked = lr(bar.v.double rho_B - sigma_B bar.v.double)_1 . $])


]




=== 9.2　保真度





==== 9.2.1　Pure-State Fidelity



衡量两个量子态接近程度的另一种方法是 #idxterm("忠诚") _保真度_。我们首先介绍它最简单的形式。假设我们 将一个特定的纯态 $\| psi chevron.r$ 输入到一个量子信息处理协议中。理想情况下，我们可能希望该协议输出与输入相同的状态，但假设它输出了一个纯态 $\| phi.alt chevron.r$。纯态保真度 $F \( psi \, phi.alt \)$ 是衡量输出态与输入态接近程度的一个标准。


#thmbox("定义", "9.2.1", [纯态保真度])[ 设 $\| psi chevron.r \, \| phi.alt chevron.r ∈ cal(H)$ 为纯态。纯态保真度是状态 $\| psi chevron.r$ 和 $\| phi.alt chevron.r$ 的重叠平方: 
#eqn("9.85",[$ F \( psi \, phi.alt \) ≡ lr(|⟨psi \| phi.alt⟩|)^2 . $])


]


纯态保真度在操作上可解释为输出状态$\| phi.alt chevron.r$通过某人进行的测试的概率，该测试用于判断输出状态是否与已知的输入状态$\| psi chevron.r$相同（参见习题 9.2.2）。

纯态保真度是对称的$F \( psi \, phi.alt \) = F \( phi.alt \, psi \)$，并且它遵循以下界限：
#eqn("9.86",[$ 0 lt.eq F \( psi \, phi.alt \) lt.eq 1 . $])
 当且仅当两个态相同时，它等于1；当且仅当两个态正交时，它等于0。保真度度量在严格的数学意义上\*不是\*距离度量，因为当两个态相等时它等于1，而距离度量在两个态相等时应等于0。


#exer("9.2.1")[ 假设两个纯量子态 $\| psi chevron.r \, \| phi.alt chevron.r ∈ cal(H)$ 如下：
#eqn("9.87",[$ \| psi chevron.r ≡ ∑_x sqrt(p \( x \)) \| x chevron.r \, \| phi.alt chevron.r ≡ ∑_x sqrt(q \( x \)) \| x chevron.r \, $])
 其中 ${\| x chevron.r}$ 是 $cal(H)$ 的某个正交归一基。证明这两个态之间的保真度 $F \( psi \, phi.alt \)$ 相当于分布 $p \( x \)$ 和$med q \( x \)$ 的 _Bhattacharyya 重叠_（经典保真度）：
#eqn("9.88",[$ F \( psi \, phi.alt \) = [∑_x sqrt(p \( x \) q \( x \))]^2 . $])


]




==== 9.2.2　期望保真度



现在让我们假设给定协议的输出不是一个纯态，而是一个具有密度算符 $rho$ 的混合态。通常，一个量子信息处理协议可能存在噪声，并将纯输入态 $\| psi chevron.r$ 映射为混合态。我们希望有一种方法来比较这两种状态。


#thmbox("定义", "9.2.2", [期望保真度])[ 纯态$\| psi chevron.r ∈ cal(H)$与混合态$rho ∈ cal(D) \( cal(H) \)$之间的期望保真度#idxterm("忠诚！预期")$F \( psi \, rho \)$为
#eqn("9.89",[$ F \( psi \, rho \) ≡ chevron.l psi \| rho \| psi chevron.r . $])


]


我们现在为上述保真度定义提供理由。让我们根据谱分解分解$rho$$rho = ∑_x p_X \( x \) \| phi.alt_x chevron.r chevron.l phi.alt_x \|$。回想一下，我们可以将这个输出密度算符看作来自集合${p_X \( x \) \, \| phi.alt_x chevron.r}$。我们通过定义期望纯态保真度，将上一段中的纯态保真度推广，其中期望是针对集合中的状态的：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$F \( psi \, rho \)$], [$≡ bb(E)_X [lr(|⟨psi \| phi.alt_X⟩|)^2]$], text(size: 9.2pt)[(9.90)],
  [$$], [$= ∑_x p_X \( x \) lr(|⟨psi \| phi.alt_x⟩|)^2$], text(size: 9.2pt)[(9.91)],
  [$$], [$= ∑_x p_X \( x \) ⟨psi \| phi.alt_x⟩ ⟨phi.alt_x \| psi⟩$], text(size: 9.2pt)[(9.92)],
  [$$], [$= chevron.l psi \| (∑_x p_X \( x \) \| phi.alt_x chevron.r chevron.l phi.alt_x \|) \| psi chevron.r$], text(size: 9.2pt)[(9.93)],
  [$$], [$= chevron.l psi \| rho \| psi chevron.r .$], text(size: 9.2pt)[(9.94)]
)
]
。当输入态为纯态且输出态为混态时，紧凑公式$F \( psi \, rho \) = chevron.l psi \| rho \| psi chevron.r$是描述保真度的好方法。我们可以看到，上述保真度度量是（9.85）中纯态保真度的推广。它遵循相同的界限：
#eqn("9.95",[$ 0 lt.eq F \( psi \, rho \) lt.eq 1 \, $])
，当且仅当状态$rho$等于$\| psi chevron.r chevron.l psi \|$时等于一，并且当且仅当$rho$的支持与$\| psi chevron.r chevron.l psi \|$正交时等于零。


#exer("9.2.2")[ 给定一个状态 $sigma ∈ cal(D) \( cal(H) \)$，我们想要看看它是否能够通过接近一个纯态 $\| phi chevron.r ∈ cal(H)$ 的测试。我们可以测量 POVM ${\| phi chevron.r chevron.l phi \| \, I - \| phi chevron.r chevron.l phi \|}$，结果 $phi$ 对应于“通过”，结果 $I - phi$ 对应于“未通过”。证明此时保真度等于 $Pr { #h(-0.17em) upright("“pass”") }$。 ]



#exer("9.2.3")[ 利用推论 9.1.1 的结果，证明以下不等式对纯态 $\| phi.alt chevron.r ∈ cal(H)$ 和混合态 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 成立：
#eqn("9.96",[$ F \( phi.alt \, rho \) lt.eq F \( phi.alt \, sigma \) + 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 . $])


]




==== 9.2.3　Uhlmann Fidelity



当两个量子态都是混合态时，保真度 #idxterm("忠诚！乌尔曼") 的最一般形式是什么？我们可以借用上面关于纯态保真度的思路，即利用两个纯态之间的重叠。假设我们想要确定代表某个量子系统 $A$ 不同状态的两个混合态 $rho_A$ 和 $sigma_A$ 之间的保真度。令 $\| phi.alt^rho chevron.r_(R A)$ 和 $\|phi.alt^sigma⟩_(R A)$ 分别表示将混合态纯化到某个参考系统 $R$ 的特定纯化（此处暂假设参考系统与系统 $A$ 具有相同维度）。我们可以将两个混合态 $rho_A$ 和 $sigma_A$ 之间的 Uhlmann 保真度 $F \( rho_A \, sigma_A \)$ 定义为它们各自纯化之间的最大重叠，其中最大化是针对所有纯化 $\| phi.alt^rho chevron.r_(R A)$ 和 $\|phi.alt^sigma⟩_(R A)$ 进行的。 各自的状态 $rho_A$ 和$med sigma_A$：
#eqn("9.97",[$ F \( rho_A \, sigma_A \) ≡ max_(\| phi.alt^rho chevron.r_(R A) \, \|phi.alt^sigma⟩_(R A)) lr(|chevron.l phi.alt^rho \| phi.alt^sigma chevron.r_(R A)|)^2 . $])
 我们可以将保真度表示为对幺正矩阵的最大化（回想定理 5.1.1 的结果，所有的纯化在参考系统上的幺正操作下都是等价的）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$F \( rho_A \, sigma_A \)$], [$= max_(U^rho \, U^sigma) lr(|chevron.l phi.alt^rho \|_(R A) ((U_R^rho)^dagger ⊗ I_A) (U_R^sigma ⊗ I_A) \|phi.alt^sigma⟩_(R A)|)^2$], text(size: 9.2pt)[(9.98)],
  [$$], [$= max_(U^rho \, U^sigma) lr(|chevron.l phi.alt^rho \|_(R A) (U_R^rho)^dagger U_R^sigma ⊗ I_A \|phi.alt^sigma⟩_(R A)|)^2 .$], text(size: 9.2pt)[(9.99)]
)
]
 不需要对两个幺正矩阵集合进行最大化，因为乘积 $(U_R^rho)^dagger U_R^sigma$ 仅代表一个幺正矩阵。两混合态之间的最终保真度表达式由 Uhlmann 保真度定义。


#thmbox("定义", "9.2.3", [乌尔曼保真度])[ 两个混合态 $rho_A$ 和 $sigma_A$ 之间的乌尔曼保真度 $F \( rho_A \, sigma_A \)$ 是它们各自净化态之间的最大重叠，其中最大化是对作用于净化系统 $R$ 上的所有酉算子 $U$ 进行的：
#eqn("9.100",[$ F \( rho_A \, sigma_A \) = max_U lr(|chevron.l phi.alt^rho \|_(R A) U_R ⊗ I_A \|phi.alt^sigma⟩_(R A)|)^2 . $])


]


我们会发现，这种保真度的概念同时推广了（9.85）中的纯态保真度和（9.94）中的期望保真度。这是成立的，因为用Schatten 1-范数表示的两个混合态的保真度公式，与上述Uhlmann刻画是等价的：
#eqn("9.101",[$ F \( rho_A \, sigma_A \) = lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1^2 . $])
 我们将这一结果称为Uhlmann定理。


#thmbox("定理", "9.2.1", [乌尔曼定理])[ 以下两种保真度的表达式是相等的：
#eqn("9.102",[$ F \( rho_A \, sigma_A \) = max_U lr(|chevron.l phi.alt^rho \|_(R A) U_R ⊗ I_A \|phi.alt^sigma⟩_(R A)|)^2 = lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1^2 . $])


]



#proofblock[设 $\| phi.alt^rho chevron.r_(R A)$ 表示 $rho_A$ 的典型纯化（参见习题 5.1.2）: 
#eqn("9.103",[$ \| phi.alt^rho chevron.r_(R A) ≡ (I_R ⊗ sqrt(rho_A)) \| Gamma chevron.r_(R A) \, $])
 其中 $\| Gamma chevron.r_(R A)$ 是未归一化的最大纠缠向量: 
#eqn("9.104",[$ \| Gamma chevron.r_(R A) ≡ ∑_i \| i chevron.r_R \| i chevron.r_A . $])
 因此，状态 $\| phi.alt^rho chevron.r_(R A)$ 是 $rho$ 的一个特定纯化。设 $\|phi.alt^sigma⟩_(R A)$ 表示 $sigma_A$ 的典型纯化: 
#eqn("9.105",[$ \|phi.alt^sigma⟩_(R A) ≡ (I_R ⊗ sqrt(sigma_A)) \| Gamma chevron.r_(R A) . $])
 考虑重叠 $lr(|chevron.l phi.alt^rho \| U_R ⊗ I_A \| phi.alt^sigma chevron.r|)^2$ 如下: 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|chevron.l phi.alt^rho \| U_R ⊗ I_A \| phi.alt^sigma chevron.r|)^2$], [$= lr(|chevron.l Gamma \|_(R A) (U_R ⊗ sqrt(rho_A)) (I_R ⊗ sqrt(sigma_A)) \| Gamma chevron.r_(R A)|)^2$], text(size: 9.2pt)[(9.106)],
  [$$], [$= lr(|chevron.l Gamma \|_(R A) (U_R ⊗ sqrt(rho_A) sqrt(sigma_A)) \| Gamma chevron.r_(R A)|)^2$], text(size: 9.2pt)[(9.107)],
  [$$], [$= lr(|chevron.l Gamma \|_(R A) (I_R ⊗ sqrt(rho_A) sqrt(sigma_A) U_A^T) \|Gamma⟩_(R A)|)^2$], text(size: 9.2pt)[(9.108)],
  [$$], [$= lr(|"Tr"{sqrt(rho_A) sqrt(sigma_A) U_A^T}|)^2 .$], text(size: 9.2pt)[(9.109)]
)
]
 第一个等号由代入（9.103）和（9.105）得到。第三个等号来自习题 3.7.12。最后一个等号来自习题 4.1.3。我们最终可以调用性质 9.1.6 来证明 
#eqn("9.110",[$ max_(U_A) lr(|"Tr"{sqrt(rho_A) sqrt(sigma_A) U_A^T}|)^2 = lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1^2 \, $])
 由此得出（9.102）。 ]



#exer("9.2.4")[ 使用表达式 $lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1^2$ 表示保真度，并利用 Hilbert–Schmidt 内积的柯西–施瓦茨不等式（来自（9.20））来证明两个密度算符之间的量子保真度永远不超过 1。 ]



#thmbox("注记", "9.2.1", none)[ 请注意，我们可以更一般地为任意两个半正定算符定义保真度函数，这在某些情况下可能很有用。也就是说，设 $P$ 和 $Q$ 为作用在同一希尔伯特空间上的半正定算符。然后我们定义 
#eqn("9.111",[$ F \( P \, Q \) ≡ lr(bar.v.double sqrt(P) sqrt(Q) bar.v.double)_1^2 . $])
 通过对希尔伯特-施密特内积（见（9.20））应用柯西-施瓦茨不等式，以及迹范数在性质 9.1.6 中的表征，我们得到 
#eqn("9.112",[$ F \( P \, Q \) lt.eq "Tr"{ P } "Tr"{ Q } . $])


]



#thmbox("注记", "9.2.2", none)[ 请注意，在上述推导中，我们假设参考系统 $R$ 的维度与系统 $A$ 的维度相等。然而，这并不是我们可以采用的最一般定义。我们也可以定义保真度为 
#eqn("9.113",[$ F \( rho_A \, sigma_A \) = sup_(dim \( cal(H)_R \)) max_(\| phi.alt^rho chevron.r_(R A) \, \|phi.alt^sigma⟩_(R A)) lr(|chevron.l phi.alt^rho \|_(R A) \|phi.alt^sigma⟩_(R A)|)^2 \, $])
，其中除了对净化进行优化外，还对参考系统 $R$ 的维度进行额外的优化。然而，重复类似上述的分析也会使我们得出结论，即对于该定义 
#eqn("9.114",[$ F \( rho_A \, sigma_A \) = lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1^2 $])
 亦成立。事实上，我们有 
#eqn("9.115",[$ lr(|chevron.l phi.alt^rho \|_(R A) \|phi.alt^sigma⟩_(R A)|)^2 = lr(|[chevron.l Gamma \|_(R' A) sqrt(rho_A) (V_(R' arrow.r R))^dagger] [U_(R' arrow.r R) sqrt(sigma_A) \|Gamma⟩_(R' A)]|)^2 \, $])
，其中 $R'$ 是一个维度等于 $dim \( cal(H)_A \)$ 的参考系统，并且 $U_(R' arrow.r R)$ 和 $V_(R' arrow.r R)$ 是某些等距映射，鉴于所有净化都通过作用于参考系统的等距映射相关（定理 5.1.1）。继续进行相同 连同习题 9.1.6 中迹范数的刻画分析表明 $lr(|chevron.l phi.alt^rho \|_(R A) \|phi.alt^sigma⟩_(R A)|) lt.eq lr(bar.v.double sqrt(rho_A) sqrt(sigma_A) bar.v.double)_1$，因此拥有一个任意大的参考系统也无济于事。]




==== 9.2.4　Fidelity 的属性



我们讨论保真度的一些进一步性质，这些性质通常证明是有用的。其中一些性质类似于迹距离的相似性质。从（9.102）中对保真度的描述可以看出，它在其参数中是对称的：
#eqn("9.116",[$ F \( rho \, sigma \) = F \( sigma \, rho \) . $])
 它遵循以下界限：
#eqn("9.117",[$ 0 lt.eq F \( rho \, sigma \) lt.eq 1 . $])
 下界仅当两个状态 $rho$ 和 $sigma$ 的支撑是正交时适用。为了理解这一点，假设 $rho$ 和 $sigma$ 的支撑是正交的。这意味着 $sqrt(rho) sqrt(sigma) = 0$，因此 $F \( rho \, sigma \) = bar.v.double sqrt(rho) sqrt(sigma) bar.v.double_1^2 = 0$。另一方面，假设 $F \( rho \, sigma \) = 0$。那么根据定义，这意味着 $bar.v.double sqrt(rho) sqrt(sigma) bar.v.double_1^2 = 0$，并且根据迹范数的非负定性，我们得到 $sqrt(rho) sqrt(sigma) = 0$。这进一步意味着 $rho$ 和 $sigma$ 的支撑是正交的。上界见（9.117）。 仅当两个状态 $rho$ 和 $sigma$ 相等时适用。


#exer("9.2.5")[ 证明当两个态都是纯态时，公式（9.101）中的保真度定义会简化为（9.85）；当一个态是纯态而另一个态是混合态时，会简化为（9.89）。 ]



#thmbox("性质", "9.2.1", [乘法性])[设 #idxterm("保真度！可乘性")$rho_1 \, sigma_1 ∈ cal(D) \( cal(H)_1 \)$ 和 $rho_2 \, sigma_2 ∈ cal(D) \( cal(H)_2 \)$。保真度对于张量积是乘法的：
#eqn("9.118",[$ F \( rho_1 ⊗ rho_2 \, sigma_1 ⊗ sigma_2 \) = F \( rho_1 \, sigma_1 \) F \( rho_2 \, sigma_2 \) . $])
 该结果通过使用（9.101）中的保真度定义成立。 ]


下面的单调性引理类似于迹距离的单调性引理（引理 9.1.2），并且也具有类似的解释，即在舍弃子系统时，量子态会变得更加相似（不易区分）。


#thmbox("引理", "9.2.1", [单调性])[ 设 $rho_(A B) \, sigma_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。保真度 #idxterm("保真度！单调性") 在进行部分迹时是非递减的： 
#eqn("9.119",[$ F \( rho_(A B) \, sigma_(A B) \) lt.eq F \( rho_A \, sigma_A \) \, $])
 其中 
#eqn("9.120",[$ rho_A = "Tr"_B { rho_(A B) } \, sigma_A = "Tr"_B { sigma_(A B) } . $])


]



#proofblock[考虑固定的( M04504)对( M04505) 和 ( M04506) 的纯化， 以及固定的( M04507)对( M04508) 和 ( M04509) 的纯化。然后( D04087)， 其中第一个不等式成立是因为对幺正算子( M04510) 的最大化包含了 ( M04511)， 而等号是乌尔曼定理的结果。鉴于该不等式对所有幺正算子( M04512) 都成立， 我们可以得出( D04088)，其中等号同样是乌尔曼定理的结果。 ]



#thmbox("性质", "9.2.2", [联合凹性])[ 设 $rho_x \, sigma_x ∈ cal(D) \( cal(H) \)$ 对所有 $x$ 成立，并且设 $p_X$ 是一个概率分布。根保真度 #idxterm("保真度！联合凹性") 对其输入参数是联合凹的：
#eqn("9.124",[$ sqrt(F) (∑_x p_X \( x \) rho_x \, ∑_x p_X \( x \) sigma_x) gt.eq ∑_x p_X \( x \) sqrt(F) \( rho_x \, sigma_x \) . $])


]



#proofblock[我们通过利用习题 5.1.4 的结果来证明联合凹性。假设 $\| phi.alt^(rho_x) chevron.r_(R A)$ 和 $\| phi.alt^(sigma_x) chevron.r_(R A)$ 分别是 $rho_x$ 和 $sigma_x$ 的 Uhlmann 纯化（这些是最大化 Uhlmann 保真度的纯化）。那么 
#eqn("9.125",[$ F \( phi.alt_(R A)^(rho_x) \, phi.alt_(R A)^(sigma_x) \) = F \( rho_x \, sigma_x \) . $])
 选择某个正交基 ${\| x chevron.r_X}$。那么 
#eqn("9.126",[$ \| phi.alt^rho chevron.r ≡ ∑_x sqrt(p_X \( x \)) \| phi.alt^(rho_x) chevron.r_(R A) \| x chevron.r_X \, \| phi.alt^sigma chevron.r ≡ ∑_x sqrt(p_X \( x \)) \| phi.alt^(sigma_x) chevron.r_(R A) \| x chevron.r_X $])
 分别是 $∑_x p_X \( x \) rho_x$ 和 $∑_x p_X \( x \) sigma_x$ 的纯化。下面的第一个不等式根据 Uhlmann 定理成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sqrt(F) (∑_x p_X \( x \) rho_x \, ∑_x p_X \( x \) sigma_x)$], [$gt.eq lr(|chevron.l phi.alt^rho \| phi.alt^sigma chevron.r|)$], text(size: 9.2pt)[(9.127)],
  [$$], [$= lr(|∑_x p_X \( x \) chevron.l phi.alt^(rho_x) \| phi.alt^(sigma_x) chevron.r|)$], text(size: 9.2pt)[(9.128)],
  [$$], [$gt.eq ∑_x p_X \( x \) lr(|chevron.l phi.alt^(rho_x) \| phi.alt^(sigma_x) chevron.r|)$], text(size: 9.2pt)[(9.129)],
  [$$], [$= ∑_x p_X \( x \) sqrt(F) (rho_x \, sigma_x) \,$], text(size: 9.2pt)[(9.130)]
)
]
 证明由此结束。 ]



#thmbox("性质", "9.2.3", [凹性])[ 令 $rho \, sigma \, tau ∈ cal(D) \( cal(H) \)$ 和 $lambda ∈ [0 \, 1]$。保真度关于其一个参数 #idxterm("忠诚！凹陷") 是凹的：
#eqn("9.131",[$ F \( lambda rho + (1 - lambda) tau \, sigma \) gt.eq lambda F \( rho \, sigma \) + (1 - lambda) F \( tau \, sigma \) . $])


]



#proofblock[设 $\| psi^sigma chevron.r_(R S)$ 为 $sigma_S$ 的一个固定纯化。设 $\| psi^rho chevron.r_(R S)$ 为 $rho_S$ 的一个纯化，使得 
#eqn("9.132",[$ lr(|⟨psi^sigma \| psi^rho⟩|)^2 = F \( rho \, sigma \) . $])
。 类似地，设 $\| psi^tau chevron.r_(R S)$ 为 $tau_S$ 的一个纯化，使得 
#eqn("9.133",[$ lr(|⟨psi^sigma \| psi^tau⟩|)^2 = F \( tau \, sigma \) . $])
。 然后考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) lambda F \( rho \, sigma \) + (1 - lambda) F \( tau \, sigma \)$], text(size: 9.2pt)[],
  [$$], [$= lambda lr(|⟨psi^sigma \| psi^rho⟩|)^2 + (1 - lambda) lr(|⟨psi^sigma \| psi^tau⟩|)^2$], text(size: 9.2pt)[(9.134)],
  [$$], [$= lambda ⟨psi^sigma \| psi^rho⟩ ⟨psi^rho \| psi^sigma⟩ + (1 - lambda) ⟨psi^sigma \| psi^tau⟩ ⟨psi^tau \| psi^sigma⟩$], text(size: 9.2pt)[(9.135)],
  [$$], [$= chevron.l psi^sigma \|_(R S) (lambda \| psi^rho chevron.r chevron.l psi^rho \|_(R S) + (1 - lambda) \| psi^tau chevron.r chevron.l psi^tau \|_(R S)) \| psi^sigma chevron.r_(R S)$], text(size: 9.2pt)[(9.136)],
  [$$], [$= F \( \| psi^sigma chevron.r chevron.l psi^sigma \|_(R S) \, lambda \| psi^rho chevron.r chevron.l psi^rho \|_(R S) + (1 - lambda) \| psi^tau chevron.r chevron.l psi^tau \|_(R S) \)$], text(size: 9.2pt)[(9.137)],
  [$$], [$lt.eq F \( psi_S^sigma \, lambda psi_S^rho + (1 - lambda) psi_S^tau \)$], text(size: 9.2pt)[(9.138)],
  [$$], [$= F \( lambda rho + (1 - lambda) tau \, sigma \) .$], text(size: 9.2pt)[(9.139)]
)
]
。 第一步是使用（9.132）和（9.133）进行重写。第四个等式是 习题 9.2.5 的结果。不等式来源于保真度对于部分迹的单调性 (引理 9.2.1)。 ]



#exer("9.2.6")[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$。证明我们可以使用（9.101）中的定义将根保真度表示为 
#eqn("9.140",[$ sqrt(F) \( rho \, sigma \) = "Tr"{sqrt(rho^(1 \/ 2) sigma rho^(1 \/ 2))} = "Tr"{sqrt(sigma^(1 \/ 2) rho sigma^(1 \/ 2))} \, $])
。 ]



#exer("9.2.7")[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$。证明保真度对于一个同构 $U ∈ cal(L) \( cal(H) \, cal(H)' \)$:
#eqn("9.141",[$ F \( rho \, sigma \) = F \( U rho U^dagger \, U sigma U^dagger \) . $])
 是不变的

]



#exer("9.2.8")[ 设 $rho \, sigma ∈ cal(D) \( cal(H)_A \)$ 并设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 是一个量子通道。证明保真度对于通道 $cal(N)$ 是单调的：
#eqn("9.142",[$ F \( rho \, sigma \) lt.eq F \( cal(N) \( rho \) \, cal(N) \( sigma \) \) . $])


]



#exer("9.2.9")[ 假设 Alice 使用一个有噪声的量子通道和一系列量子通道生成以下状态，与 Bob 和 Eve 共享：
#eqn("9.143",[$ 1 / sqrt(M) ∑_m \| m chevron.r_A \|m⟩_(B_1) \|phi.alt_m⟩_(B_2 E) \, $])
，其中 ${ \| m chevron.r_A }$ 和 ${ \| m chevron.r_(B_1) }$ 是正交归一基，${ \| phi.alt_m chevron.r_(B_2 E) }$ 是一组状态。Alice 拥有系统 $A$，Bob 拥有系统 $B_1$ 和 $B_2$，Eve 拥有系统 $E$。令 $phi.alt_E^m$ 表示对 Bob 的系统 $B_2$ 进行偏迹后的 $\|phi.alt_m⟩_(B_2 E)$，即
#eqn("9.144",[$ phi.alt_E^m ≡ "Tr"_(B_2) {\| phi.alt_m chevron.r chevron.l phi.alt_m \|_(B_2 E)} . $])
。进一步假设 $F \( phi.alt_E^m \, theta_E \) = 1$，其中 $theta_E$ 是一个对 Eve 的系统 $E$ 的 	_常数_ 密度算符（与 $med m$ 无关）。确定一个 Bob 可以在他的系统 $B_1$ 和 $B_2$ 上执行的酉操作，使得他可以 	_解耦_ Eve 的系统 $med E$，其含义是解耦酉操作后的状态如下：
#eqn("9.145",[$ (1 / sqrt(M) ∑_m \| m chevron.r_A \|m⟩_(B_1)) ⊗ \|phi.alt_theta⟩_(B_2 E) \, $])
，其中 $\|phi.alt_theta⟩_(B_2 E)$ 是一个净化态 状态 $theta_E$。结果是，在 Bob 执行解耦单元操作后，Alice 和 Bob 在各自的系统 $A$ 和 $B_1$ 之间共享最大纠缠。图 9.4 显示了该协议。]



#exer("9.2.10")[证明根保真度具有以下性质：
#eqn("9.146",[$ sqrt(F) (omega_(X B) \, tau_(X B)) = ∑_x sqrt(p \( x \) q \( x \)) sqrt(F) (omega_x \, tau_x) \, $])
 其中
#eqn("9.147",[$ omega_(X B) ≡ ∑_x p \( x \) \| x chevron.r chevron.l x \|_X ⊗ omega_x \, tau_(X B) ≡ ∑_x q \( x \) \| x chevron.r chevron.l x \|_X ⊗ tau_x \, $])
 $p$ 和 $q$ 是概率分布，${\| x chevron.r}$ 是某个正交归一基，且 $omega_x \, tau_x ∈ cal(D) \( cal(H) \)$ 对所有 $x$ 成立。 ]



#fig("9.4", [该图描述了与习题 9.2.9 相关的协议。爱丽丝通过一个量子信道传输纠缠态的一个份额，该信道具有同构扩展通道 $cal(U)$。鲍勃和伊芙接收同构映射的输出量子系统。鲍勃执行一些量子操作，使得爱丽丝、鲍勃和伊芙共享（9.143）中的状态。习题 9.2.9 要求你确定鲍勃可以执行的解偶联合操作，以将他的系统 $B_1$ 与伊芙解耦。])[#image("/figures/F03972.png", width: 80%)]




==== 9.2.5　测量实现保真度

 #idxterm("保真度！实现测量")概率分布有一个经典的保真度概念，有时称为经典保真度或Bhattacharyya重叠。它定义如下：


#thmbox("定义", "9.2.4", [经典保真度])[ 设 $p$ 和 $q$ 为定义在有限字母表 $cal(X)$ 上的概率分布。经典保真度 $F \( p \, q \)$ 定义如下：
#eqn("9.148",[$ F \( p \, q \) ≡ [∑_(x ∈ cal(X)) sqrt(p \( x \) q \( x \))]^2 . $])


]



#exer("9.2.11")[ 证明经典保真度是量子保真度的一个特例。也就是说，设 $p$ 和 $q$ 为定义在有限字母表 $cal(X)$ 上的概率分布，然后将这些分布的条目分别放在可交换矩阵 $rho$ 和 $sigma$ 的对角线上。证明 $F \( p \, q \) = F \( rho \, sigma \)$。 ]


现在假设我们有两个密度算符 $rho \, sigma ∈ cal(D) \( cal(H) \)$，并进一步假设我们对这些态执行一个 POVM ${ Lambda_x }$，得到以下概率分布：
#eqn("9.149",[$ p \( x \) = "Tr"{ Lambda_x rho } \, q \( x \) = "Tr"{ Lambda_x sigma } . $])
。然后我们可以使用公式（9.148）计算测量结果分布的经典保真度，这是一种衡量相对于特定测量两个量子态可区分性的度量。根据量子保真度对量子通道的单调性（习题 9.2.8），得出量子保真度 $F \( rho \, sigma \)$ 永远不超过该经典保真度 
#eqn("9.150",[$ F \( rho \, sigma \) lt.eq [∑_(x ∈ cal(X)) sqrt("Tr"{ Lambda_x rho } "Tr"{ Lambda_x sigma })]^2 . $])
。特别地，这一界是由习题 9.2.8 推导出来的，其中这里的通道被理解为形式为 $omega arrow.r ∑_x "Tr"{ Lambda_x omega } \| x chevron.r chevron.l x \|$ 的测量通道，然后我们应用习题 9.2.11 的结果。也许令人惊讶的是 即总存在一种测量能够达到上述上限，从而导致保真度的以下另一种表述：


#thmbox("定理", "9.2.2", [测量实现保真度])[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$。则 
#eqn("9.151",[$ F \( rho \, sigma \) = min_({ Lambda_x }) [∑_(x ∈ cal(X)) sqrt("Tr"{ Lambda_x rho } "Tr"{ Lambda_x sigma })]^2 \, $])
 其中最小化是针对所有 POVM 进行的。 ]



#proofblock[正如在定理陈述之前所说明的，对于任何 POVM，不等式（9.150）都是成立的。因此这里我们构造一个特定的 POVM（称为 Fuchs-Caves 测量）来达到该界。首先考虑 $sigma$ 为正定（因此可逆）的情况。考虑以下算符（称为 $rho$ 和 $sigma^(- 1)$ 的算符几何均值）：
#eqn("9.152",[$ M = sigma^(- 1 \/ 2) [sigma^(1 \/ 2) rho sigma^(1 \/ 2)]^(1 \/ 2) sigma^(- 1 \/ 2) . $])
 算符 $M$ 是半正定的，因此可以进行谱分解：
#eqn("9.153",[$ M = ∑_y lambda_y \| y chevron.r chevron.l y \| \, $])
 其中 ${ lambda_y }$ 是一组非负特征值，${ \| y chevron.r }$ 是对应的特征向量集合。

我们将证明在（9.151）中最优的测量是${ \| y chevron.r chevron.l y \| }$。我们首先注意到，一个简单的计算给出了
#eqn("9.154",[$ M sigma M = rho . $])
。 现在考虑测量${ \| y chevron.r chevron.l y \| }$的经典保真度：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_y sqrt("Tr"{ \| y chevron.r chevron.l y \| rho } "Tr"{ \| y chevron.r chevron.l y \| sigma })$], [$= ∑_y sqrt(chevron.l y \| rho \| y chevron.r chevron.l y \| sigma \| y chevron.r)$], text(size: 9.2pt)[(9.155)],
  [$$], [$= ∑_y sqrt(chevron.l y \| M sigma M \| y chevron.r chevron.l y \| sigma \| y chevron.r)$], text(size: 9.2pt)[(9.156)],
  [$$], [$= ∑_y sqrt(chevron.l y \| lambda_y sigma lambda_y \| y chevron.r chevron.l y \| sigma \| y chevron.r)$], text(size: 9.2pt)[(9.157)],
  [$$], [$= ∑_y lambda_y chevron.l y \| sigma \| y chevron.r .$], text(size: 9.2pt)[(9.158)]
)
]
。 第二个等式来自（9.154）。第三个等式是因为$M \| y chevron.r = lambda_y \| y chevron.r$。继续，上面最后一行等于
#eqn("9.159",[$ "Tr"{∑_y lambda_y \| y chevron.r chevron.l y \| sigma} = "Tr"{M sigma} = "Tr"{[sigma^(1 \/ 2) rho sigma^(1 \/ 2)]^(1 \/ 2)} = sqrt(F) \( rho \, sigma \) . $])
。 最后一个等式来自习题 9.2.6。

对于$sigma$不可逆的情况，我们重复上述分析，将$rho$替换为$Pi_sigma rho Pi_sigma$，其中$Pi_sigma$是对$sigma$的支持空间的投影。在这种情况下，几何平均算子$M$的支持包含在$sigma$的支持中，并且可以像在（9.153）中那样找到$M$的谱分解，使得
#eqn("9.160",[$ sqrt(F) \( Pi_sigma rho Pi_sigma \, sigma \) = ∑_y sqrt("Tr"{ \| y chevron.r chevron.l y \| Pi_sigma rho Pi_sigma } "Tr"{ \| y chevron.r chevron.l y \| sigma }) . $])
。由于特征向量${ \| y chevron.r }$不一定张成整个空间，我们可以增加额外的正交单位向量，这些向量都与${ \| y chevron.r }$中的向量正交，以使它们一起形成一个合法的测量。由于$Pi_sigma rho Pi_sigma$和$sigma$都与所有新增向量正交，这些测量结果的概率都等于零，因此它们对（9.160）中的求和值没有任何贡献。最后，我们有
#eqn("9.161",[$ F \( Pi_sigma rho Pi_sigma \, sigma \) = F \( rho \, sigma \) $])
，因为$sigma^(1 \/ 2) = Pi_sigma sigma^(1 \/ 2) = sigma^(1 \/ 2) Pi_sigma$，所以 那
#eqn("9.162",[$ sqrt(F) \( rho \, sigma \) = "Tr"{sqrt(sigma^(1 \/ 2) rho sigma^(1 \/ 2))} = "Tr"{sqrt(sigma^(1 \/ 2) Pi_sigma rho Pi_sigma sigma^(1 \/ 2))} = sqrt(F) \( Pi_sigma rho Pi_sigma \, sigma \) \, $])
 结束证明。]




=== 9.3　追踪距离与保真度的关系



在量子香农理论中，我们关心的是证明给定的量子信息处理协议近似于一个理想协议。我们可能通过展示理想协议的量子输出，例如 $rho$，与实际协议的量子输出，例如 $sigma$，接近来实现这一点。例如，我们可以展示 $rho$ 与 $sigma$ 之间的保真度很高：
#eqn("9.163",[$ F \( rho \, sigma \) gt.eq 1 - epsilon \, $])
，其中 $epsilon$ 是一个小的正实数，它根据上述保真度标准决定了 $rho$ 多好地近似 $sigma$。通常，在量子香农理论的论证中，我们将取极限以证明有可能使 $epsilon$ 足够小。当性能参数 $epsilon$ 变得微不足道时，我们期望 $rho$ 和 $sigma$ 变得近似相等，以致于它们是 当 $epsilon$ 在某些极限下消失时，完全相等。

我们自然会认为，如果保真度很高，则迹距离应该很小，因为当保真度为一时，迹距离会消失，反之亦然（回想一下在（9.22）和（9.117）中界的饱和条件）。下一个定理通过建立迹距离与保真度之间的几种关系，使这种直觉变得精确。


#thmbox("定理", "9.3.1", [保真度与迹距离之间的关系])[ 以下界限适用于两个量子态之间的迹距离和保真度 $rho \, sigma ∈ cal(D) \( cal(H) \)$:
#eqn("9.164",[$ 1 - sqrt(F \( rho \, sigma \)) lt.eq 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq sqrt(1 - F \( rho \, sigma \)) . $])


]



#proofblock[我们首先展示纯态之间的保真度与迹距离之间存在精确关系。让我们选择两个任意的纯态 $\| psi chevron.r \, \| phi.alt chevron.r ∈ cal(H)$。我们可以将状态 $\| phi.alt chevron.r$ 表示为状态 $\| psi chevron.r$ 与一个与 $\| psi chevron.r$ 正交的向量 $\| psi^perp chevron.r$ 的组合：
#eqn("9.165",[$ \| phi.alt chevron.r = cos \( theta \) \| psi chevron.r + sin \( theta \) \| psi^perp chevron.r . $])
 首先，这两个纯态之间的保真度为 
#eqn("9.166",[$ F \( psi \, phi.alt \) = lr(|⟨phi.alt \| psi⟩|)^2 = cos^2 \( theta \) . $])
 现在让我们确定迹距离。密度算符 $\| phi.alt chevron.r chevron.l phi.alt \|$ 如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| phi.alt chevron.r chevron.l phi.alt \|$], [$= (cos \( theta \) \| psi chevron.r + sin \( theta \) \| psi^perp chevron.r) (cos \( theta \) chevron.l psi \| + sin \( theta \) chevron.l psi^perp \|)$], text(size: 9.2pt)[(9.167)],
  [$$], [$= cos^2 \( theta \) \| psi chevron.r chevron.l psi \| + sin \( theta \) cos \( theta \) \| psi^perp chevron.r chevron.l psi \|$], text(size: 9.2pt)[],
  [$$], [$+ cos \( theta \) sin \( theta \) \| psi chevron.r chevron.l psi^perp \| + sin^2 \( theta \) \| psi^perp chevron.r chevron.l psi^perp \| .$], text(size: 9.2pt)[(9.168)]
)
]
 算符 $\| psi chevron.r chevron.l psi \| - \| phi.alt chevron.r chevron.l phi.alt \|$ 关于基 ${\| psi chevron.r \, \| psi^perp chevron.r}$ 的矩阵表示为 
#eqn("9.169",[$ mat(delim: "[", 1 - cos^2 \( theta \), - sin \( theta \) cos \( theta \); - sin \( theta \) cos \( theta \), - sin^2 \( theta \)) . $])
 可以直观地证明上述矩阵的特征值为 $lr(|sin \( theta \)|)$ 和 $- lr(|sin \( theta \)|)$，因此 $\| psi chevron.r$ 与 $\| phi.alt chevron.r$ 之间的迹距离为特征值的绝对和：
#eqn("9.170",[$ lr(bar.v.double \| psi chevron.r chevron.l psi \| - \| phi.alt chevron.r chevron.l phi.alt \| bar.v.double)_1 = 2 lr(|sin \( theta \)|) . $])
 考虑以下三角关系：
#eqn("9.171",[$ (frac(2 lr(|sin \( theta \)|), 2))^2 = 1 - cos^2 \( theta \) . $])
 应用它可以得到纯态的保真度与迹距离之间的以下关系：
#eqn("9.172",[$ (1 / 2 lr(bar.v.double \| psi chevron.r chevron.l psi \| - \| phi.alt chevron.r chevron.l phi.alt \| bar.v.double)_1)^2 = 1 - F \( psi \, phi.alt \) \, $])
 通过将（9.166）代入（9.171）的右边，以及将（9.170）代入（9.171）的左边。因此，
#eqn("9.173",[$ 1 / 2 lr(bar.v.double \| psi chevron.r chevron.l psi \| - \| phi.alt chevron.r chevron.l phi.alt \| bar.v.double)_1 = sqrt(1 - F \( psi \, phi.alt \)) . $])
 为了证明混合态的上界 $rho_A$ 和 $sigma_A$，选择各自状态 $rho_A$ 和 $sigma_A$ 的纯化 $\| phi.alt^rho chevron.r_(R A)$ 和 $\|phi.alt^sigma⟩_(R A)$，使得 
#eqn("9.174",[$ F \( rho_A \, sigma_A \) = lr(|chevron.l phi.alt^sigma \| phi.alt^rho chevron.r|)^2 = F \( phi.alt_(R A)^rho \, phi.alt_(R A)^sigma \) . $])
 （回想这些纯化根据 Uhlmann 定理是存在的。）然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / 2 lr(bar.v.double rho_A - sigma_A bar.v.double)_1$], [$lt.eq 1 / 2 lr(bar.v.double phi.alt_(R A)^rho - phi.alt_(R A)^sigma bar.v.double)_1$], text(size: 9.2pt)[(9.175)],
  [$$], [$= sqrt(1 - F \( phi.alt_(R A)^rho \, phi.alt_(R A)^sigma \))$], text(size: 9.2pt)[(9.176)],
  [$$], [$= sqrt(1 - F \( rho_A \, sigma_A \)) \,$], text(size: 9.2pt)[(9.177)]
)
]
 其中第一个不等式是根据丢弃系统下迹距离的单调性（引理 9.1.2）得出的。

为了证明混合态 $rho$ 和 $sigma$ 的下界，回顾习题 9.1.10 和定理 9.2.2。习题 9.1.10 说明迹距离是由作用于状态 $rho$ 和 $sigma$ 的 POVM ${Lambda_m}$ 得到的两种概率分布之间的最大经典迹距离：
#eqn("9.178",[$ lr(bar.v.double rho - sigma bar.v.double)_1 = max_({Lambda_m}) ∑_m lr(|p_m - q_m|) \, $])
 其中 
#eqn("9.179",[$ p_m ≡ "Tr"{Lambda_m rho} \, q_m ≡ "Tr"{Lambda_m sigma} . $])
 。此外，定理 9.2.2 表明量子保真度是由对状态 $rho$ 和 $sigma$ 进行测量 ${Gamma_m}$ 得到的两种概率分布 $p'_m$ 和 $q'_m$ 之间的最小经典保真度：
#eqn("9.180",[$ F \( rho \, sigma \) = min_({Gamma_m}) (∑_m sqrt(p'_m q'_m))^2 \, $])
 其中 
#eqn("9.181",[$ p'_m ≡ "Tr"{Gamma_m rho} \, q'_m ≡ "Tr"{Gamma_m sigma} . $])
 。我们回到证明。假设 POVM ${ Gamma_m }$ 达到最小经典保真度，并产生概率分布 $p'_m$ 和 $q'_m$，因此 
#eqn("9.182",[$ F \( rho \, sigma \) = (∑_m sqrt(p'_m q'_m))^2 . $])
 。考虑到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_m (sqrt(p'_m) - sqrt(q'_m))^2$], [$= ∑_m p'_m + q'_m - 2 sqrt(p'_m q'_m)$], text(size: 9.2pt)[(9.183)],
  [$$], [$= 2 - 2 sqrt(F \( rho \, sigma \)) .$], text(size: 9.2pt)[(9.184)]
)
]
 。同样有 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_m (sqrt(p'_m) - sqrt(q'_m))^2$], [$lt.eq ∑_m lr(|sqrt(p'_m) - sqrt(q'_m)|) lr(|sqrt(p'_m) + sqrt(q'_m)|)$], text(size: 9.2pt)[(9.185)],
  [$$], [$= ∑_m lr(|p'_m - q'_m|)$], text(size: 9.2pt)[(9.186)],
  [$$], [$lt.eq ∑_m lr(|p_m - q_m|)$], text(size: 9.2pt)[(9.187)],
  [$$], [$= lr(bar.v.double rho - sigma bar.v.double)_1 .$], text(size: 9.2pt)[(9.188)]
)
]
 。第一个不等式成立是因为 $lr(|sqrt(p'_m) - sqrt(q'_m)|) lt.eq lr(|sqrt(p'_m) + sqrt(q'_m)|)$。 第二个不等式成立，因为在一般情况下，最小化经典保真度的分布 $p'_m$ 和 $q'_m$ 的经典迹距小于最大化经典迹距的分布 $p_m$ 和 $q_m$。因此，由此得到以下不等式
#eqn("9.189",[$ 2 - 2 sqrt(F \( rho \, sigma \)) lt.eq lr(bar.v.double rho - sigma bar.v.double)_1 \, $])
，并且定理陈述中的下界随之得出。]


定理 9.3.1 使我们能够完善对迹距离和保真度极值的理解。我们已经论证了，当且仅当 $rho = sigma$ 时，两个状态 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 的迹距离等于零。定理 9.3.1 使我们能够得出，当且仅当 $rho = sigma$ 时，$F \( rho \, sigma \) = 1$。类似地，我们已经论证了，当且仅当 $rho$ 的支撑与 $sigma$ 的支撑正交时，$F \( rho \, sigma \) = 0$。定理 9.3.1 使我们能够得出，当且仅当 $rho$ 的支撑与 $sigma$ 的支撑正交时，$lr(bar.v.double rho - sigma bar.v.double)_1 = 2$。

以下两个推论是定理 9.3.1 的简单结果。


#thmbox("推论", "9.3.1", none)[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 并 固定 $epsilon ∈ \[ 0 \, 1 \]$。假设 $rho$ 在迹距离上与 $sigma$ $epsilon$-接近：
#eqn("9.190",[$ lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq epsilon . $])
 那么 $rho$ 与 $sigma$ 之间的保真度大于 $1 - epsilon$：
#eqn("9.191",[$ F \( rho \, sigma \) gt.eq 1 - epsilon . $])


]



#thmbox("推论", "9.3.2", none)[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$ 并固定 $epsilon ∈ \[ 0 \, 1 \]$。 假设 $rho$ 与 $sigma$ 之间的保真度大于 $1 - epsilon$:
#eqn("9.192",[$ F \( rho \, sigma \) gt.eq 1 - epsilon . $])
， 则 $rho$ 在迹距离上与 $sigma$ $2 sqrt(epsilon)$-接近:
#eqn("9.193",[$ lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])


]



#exer("9.3.1")[ 设 $rho \, sigma ∈ cal(D) \( cal(H) \)$。证明以下下界 关于量子假设检验中误差概率$p_e$的测定 区分 $rho$ 与 $sigma$：
#eqn("9.194",[$ p_e gt.eq 1 / 2 (1 - sqrt(1 - F \( rho \, sigma \))) . $])
 （提示：回想第 9.1.4 节中的开发情况。） ]




=== 9.4　温和测量



温和测量#idxterm("温和的测量")和温和算子引理是定理 9.3.1 的特定应用，它们涉及量子态的扰动。在量子理论中，我们通常预期某些测量可能会扰动我们正在测量的量子态。例如，假设一个量子比特处于状态 $\| 0 chevron.r$。沿 $X$ 方向的测量会以相等的概率得到 $+ 1$ 和 $- 1$，同时将状态剧烈扰动，使其分别变为 $\| + chevron.r$ 或 $\|-⟩$。另一方面，如果某个结果非常可能，我们可能预期测量不会对状态造成很大扰动。例如，假设我们改为沿 $Z$ 方向测量该量子比特。测量以单位概率返回 $med + 1$，同时不会对量子比特造成扰动。“温和测量 下面的“引理”通过表明具有高度可能出现的一个结果的测量仅会对我们测量的量子态造成很小的干扰，从而在量化上说明了量子态的干扰（因此，该测量是“温和”或“柔和”的）。


#thmbox("引理", "9.4.1", [温和测量])[考虑一个密度算符 $rho$ 和一个测量算符 $med Lambda$，其中 $0 lt.eq Lambda lt.eq I$。该测量算符可以是 POVM 的一个元素。假设测量算符 $Lambda$ 有较高的概率检测到状态 $rho$：
#eqn("9.195",[$ "Tr"{Lambda rho} gt.eq 1 - epsilon \, $])
 其中 $epsilon ∈ \[ 0 \, 1 \]$（如果 $epsilon$ 接近零，则检测概率较高）。那么测量后的状态 
#eqn("9.196",[$ rho' ≡ frac(sqrt(Lambda) rho sqrt(Lambda), "Tr"{Lambda rho}) $])
 与原始状态 $rho$ 在迹距离上是 $2 sqrt(epsilon)$-接近的：
#eqn("9.197",[$ lr(bar.v.double rho - rho' bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])
 因此，如果 $epsilon$ 很小，测量不会对状态 $rho$ 造成太大干扰。 ]



#proofblock[首先假设 $rho$ 是一个纯态 $\| psi chevron.r chevron.l psi \|$。那么测量后的状态为
#eqn("9.198",[$ frac(sqrt(Lambda) \| psi chevron.r chevron.l psi \| sqrt(Lambda), chevron.l psi \| Lambda \| psi chevron.r) . $])
。 原始状态 $\| psi chevron.r$ 与上述测量后状态之间的保真度如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l psi \| (frac(sqrt(Lambda) \| psi chevron.r chevron.l psi \| sqrt(Lambda), chevron.l psi \| Lambda \| psi chevron.r)) \| psi chevron.r$], [$= frac(lr(|chevron.l psi \| sqrt(Lambda) \| psi chevron.r|)^2, chevron.l psi \| Lambda \| psi chevron.r) gt.eq frac(lr(|chevron.l psi \| Lambda \| psi chevron.r|)^2, chevron.l psi \| Lambda \| psi chevron.r)$], text(size: 9.2pt)[(9.199)],
  [$$], [$= chevron.l psi \| Lambda \| psi chevron.r gt.eq 1 - epsilon .$], text(size: 9.2pt)[(9.200)]
)
]
。 第一个不等式成立是因为当 $Lambda lt.eq I$ 时，$sqrt(Lambda) gt.eq Lambda$。第二个不等式则是根据引理的假设得出。 现在考虑当我们有混合态 $rho_A$ 和 $rho'_A$ 时的情况。假设 $\| psi chevron.r_(R A)$ 和 $\|psi'⟩_(R A)$ 分别是 $rho_A$ 和 $rho'_A$ 的纯化，其中
#eqn("9.201",[$ \|psi'⟩_(R A) ≡ frac(I_R ⊗ sqrt(Lambda_A) \| psi chevron.r_(R A), sqrt(chevron.l psi \| I_R ⊗ Lambda_A \| psi chevron.r_(R A))) . $])
。 然后我们可以应用保真度的单调性（引理 9.2.1）以及上述关于纯态的结果来证明 
#eqn("9.202",[$ F \( rho_A \, rho'_A \) gt.eq F \( psi_(R A) \, psi'_(R A) \) gt.eq 1 - epsilon . $])
。 我们通过利用推论 9.3.2 得到迹距离 $lr(bar.v.double rho_A - rho'_A bar.v.double)_1$ 的界。 ]


以下是关于温和测量引理的一种变体：


#thmbox("引理", "9.4.2", [温和算符])[考虑一个密度算符 $rho$ 和一个测量算符 $Lambda$，其中 $0 lt.eq Lambda lt.eq I$。该测量算符可以是 POVM 的一个元素。假设测量算符 $Lambda$ 具有检测状态 $rho$ 的高概率:
#eqn("9.203",[$ "Tr"{Lambda rho} gt.eq 1 - epsilon \, $])
 其中 $epsilon ∈ \[ 0 \, 1 \]$ （如果 $epsilon$ 接近零，则概率很高）。那么 $sqrt(Lambda) rho sqrt(Lambda)$ 在迹距离上与原始状态 $rho$ $2 sqrt(epsilon)$-接近:
#eqn("9.204",[$ lr(bar.v.double rho - sqrt(Lambda) rho sqrt(Lambda) bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])


]



#proofblock[考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) lr(bar.v.double rho - sqrt(Lambda) rho sqrt(Lambda) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double (I - sqrt(Lambda) + sqrt(Lambda)) rho - sqrt(Lambda) rho sqrt(Lambda) bar.v.double)_1$], text(size: 9.2pt)[(9.205)],
  [$$], [$lt.eq lr(bar.v.double (I - sqrt(Lambda)) rho bar.v.double)_1 + lr(bar.v.double sqrt(Lambda) rho (I - sqrt(Lambda)) bar.v.double)_1$], text(size: 9.2pt)[(9.206)],
  [$$], [$= "Tr" lr(|(I - sqrt(Lambda)) sqrt(rho) dot.op sqrt(rho)|) + "Tr" lr(|sqrt(Lambda) sqrt(rho) dot.op sqrt(rho) (I - sqrt(Lambda))|)$], text(size: 9.2pt)[(9.207)],
  [$$], [$lt.eq sqrt("Tr"{(I - sqrt(Lambda))^2 rho} "Tr"{rho}) + sqrt("Tr"{Lambda rho} "Tr"{rho (I - sqrt(Lambda))^2})$], text(size: 9.2pt)[(9.208)],
  [$$], [$lt.eq sqrt("Tr"{(I - Lambda) rho}) + sqrt("Tr"{rho (I - Lambda)})$], text(size: 9.2pt)[(9.209)],
  [$$], [$= 2 sqrt("Tr"{(I - Lambda) rho}) lt.eq 2 sqrt(epsilon) .$], text(size: 9.2pt)[(9.210)]
)
]
 第一个不等式是三角不等式的结果。第二个等式来源于迹范数的定义以及$rho$是正半定算子的事实。第二个不等式来源于希尔伯特–施密特内积的柯西–施瓦茨不等式（参见（9.20））。第三个不等式成立，因为$(1 - sqrt(x))^2 lt.eq 1 - x$ 对于 $0 lt.eq x lt.eq 1$、$"Tr"{rho} = 1$ 和 $"Tr"{Lambda rho} lt.eq 1$。最后一个不等式来源于应用（9.203）以及平方根函数的单调递增性。 ]



#exer("9.4.1")[ 证明温和算子引理对次归一正半定算子也成立 $rho$（算子 $rho$ 满足 $"Tr"{rho} lt.eq 1$）。 ]


以下是关于温和测量引理的另一种变体，适用于#idxterm("温和的测量！适用于合奏")量子态的集合。


#thmbox("引理", "9.4.3", [对集合的温和测量])[设 ${p_X \( x \) \, rho_x}$ 是具有平均密度算符 $overline(rho) ≡ ∑_x p_X \( x \) rho_x$ 的集合。给定一个正半定算符 $Lambda$，其满足 $Lambda lt.eq I$ 及 $"Tr"{overline(rho) Lambda} gt.eq 1 - epsilon$，其中 $epsilon ∈ \[ 0 \, 1 \]$，则 
#eqn("9.211",[$ ∑_x p_X \( x \) lr(bar.v.double rho_x - sqrt(Lambda) rho_x sqrt(Lambda) bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])


]



#proofblock[我们可以在温和算子引理的证明中应用相同的步骤，得到如下不等式，对于所有 $x$:
#eqn("9.212",[$ lr(bar.v.double rho_x - sqrt(Lambda) rho_x sqrt(Lambda) bar.v.double)_1^2 lt.eq 4 (1 - "Tr"{Lambda rho_x}) . $])
 适用。 对不等式的两边取期望值，得到如下不等式：
#eqn("9.213",[$ ∑_x p_X \( x \) lr(bar.v.double rho_x - sqrt(Lambda) rho_x sqrt(Lambda) bar.v.double)_1^2 lt.eq 4 (1 - "Tr"{Lambda rho}) lt.eq 4 epsilon . $])
 对上述不等式取平方根，得到如下不等式：
#eqn("9.214",[$ sqrt(∑_x p_X \( x \) lr(bar.v.double rho_x - sqrt(Lambda) rho_x sqrt(Lambda) bar.v.double)_1^2) lt.eq 2 sqrt(epsilon) . $])
 平方根的凹性随后意味着 
#eqn("9.215",[$ ∑_x p_X \( x \) sqrt(lr(bar.v.double rho_x - sqrt(Lambda) rho_x sqrt(Lambda) bar.v.double)_1^2) lt.eq 2 sqrt(epsilon) \, $])
 证毕。 ]



#exer("9.4.2")[设 ${rho_A^k}$ 为一组密度#idxterm("温和的测量！连贯")算符，${Lambda_A^k}$ 为一个 POVM，使得对于所有 $k$:
#eqn("9.216",[$ "Tr"{Lambda_A^k rho_A^k} gt.eq 1 - epsilon . $])
 设 $\|phi.alt^k⟩_(R A)$ 为 $rho_A^k$ 的纯化。证明存在一个相干温和测量 $cal(D)_(A arrow.r A K)$，其意义如第 5.4 节所述，使得 
#eqn("9.217",[$ lr(bar.v.double cal(D)_(A arrow.r A K) \( phi.alt_(R A)^k \) - phi.alt_(R A)^k ⊗ \| k chevron.r chevron.l k \|_K bar.v.double)_1 lt.eq 2 sqrt(epsilon \( 2 - epsilon \)) . $])
 （提示：使用习题 5.4.1 的结果。） ]




=== 9.5　量子信道的保真度



拥有能够衡量量子通道$cal(N)$如何良好地保持量子信息的度量是很有用的。在本章的前几节中，我们开发了静态距离度量，例如迹距离和保真度。我们现在希望利用这些度量来定义动态度量。

这种“第一次猜测”衡量方法是最小保真度 $F_min \( cal(N) \)$，其中 
#eqn("9.218",[$ F_min \( cal(N) \) ≡ min_(\| psi chevron.r) F \( psi \, cal(N) \( psi \) \) . $])
。这个衡量方法看起来可能是一个不错的选择，因为我们通常不知道 Alice 在发送给 Bob 之前向一个有噪声的通道输入的状态。

在定义最小保真度时，我们选择对纯态进行极小化，这似乎有些奇怪。混态不是量子理论中出现的最一般状态吗？事实证明，根保真度的联合凹性（性质 9.2.2）和平方函数的单调性意味着我们在计算最小保真度时无需考虑混态。考虑以下不等式序列：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sqrt(F) (rho \, cal(N) \( rho \))$], [$= sqrt(F) (∑_x p_X \( x \) \| x chevron.r chevron.l x \| \, cal(N) (∑_x p_X \( x \) \| x chevron.r chevron.l x \|))$], text(size: 9.2pt)[(9.219)],
  [$$], [$= sqrt(F) (∑_x p_X \( x \) \| x chevron.r chevron.l x \| \, ∑_x p_X \( x \) cal(N) \( \| x chevron.r chevron.l x \| \))$], text(size: 9.2pt)[(9.220)],
  [$$], [$gt.eq ∑_x p_X \( x \) sqrt(F) \( \| x chevron.r chevron.l x \| \, cal(N) \( \| x chevron.r chevron.l x \| \) \)$], text(size: 9.2pt)[(9.221)],
  [$$], [$gt.eq sqrt(F) \( \| x_min chevron.r chevron.l x_min \| \, cal(N) \( \| x_min chevron.r chevron.l x_min \| \) \) .$], text(size: 9.2pt)[(9.222)]
)
]
 第一个等号是通过对密度算符 $rho$ 进行谱分解得到的。第二个等号是由量子操作 $cal(N)$ 的线性性得到的。第一个不等式是由根保真度的联合凹性（性质 9.2.2）得到的，最后一个不等式是因为存在某个纯态 $\|x_min⟩$（$rho$ 的本征态之一），其保真度永远不会 比上一行预期的保真度更大。



==== 9.5.1　量子通道的期望保真度



一般来说，最低保真度在量子通道上比其他量子信息保留的度量指标用处更小。最低保真度的困难在于它需要对可能很大的输入态空间进行优化。由于在一般情况下它可能比较难以操作和计算，我们引入了其他方法来确定量子通道的性能。

我们可以通过限制 Alice 发送的状态并对这些状态的保真度取平均值，来简化我们对保真度的概念。也就是说，假设 Alice 正在从一个集合 ${p_X \( x \) \, rho_x}$ 中传输状态，我们希望确定一个量子通道 $cal(N)$ 对这一量子信息源的保持程度。通过量子通道 $cal(N)$ 发送特定状态 $rho_x$ 会产生状态 $cal(N) \( rho_x \)$。发送状态 $rho_x$ 与接收状态 $cal(N) \( rho_x \)$ 之间的保真度如前所定义，为 $F \( rho_x \, cal(N) \( rho_x \) \)$。我们定义该集合的_期望保真度_如下：
#eqn("9.223",[$ overline(F) \( cal(N) \) ≡ bb(E)_X [F \( rho_X \, cal(N) \( rho_X \) \)] = ∑_x p_X \( x \) F \( rho_x \, cal(N) \( rho_x \) \) . $])
期望保真度表明 Alice 平均能够将该集合传输给 Bob 的能力。它的取值范围依然在零到一之间，正如通常的保真度一样。

期望保真度的一种更一般的形式是考虑任意量子态的期望性能，而不是局限于一个集合。也就是说，设定一个量子态 $\| psi chevron.r$ 并对其施加一个随机幺正算符 $U$，其中幺正算符是根据 Haar 测度选择的（这是幺正算符上的均匀分布）。状态 $U \| psi chevron.r$ 表示一个随机量子态，我们可以以其为依据取期望，从而定义以下更一般的期望保真度概念：
#eqn("9.224",[$ overline(F) \( cal(N) \) ≡ bb(E)_U [F \( U \| psi chevron.r chevron.l psi \| U^dagger \, cal(N) \( U \| psi chevron.r chevron.l psi \| U^dagger \) \)] . $])
 上述期望保真度的公式随后变为 Haar 测度下的以下积分：
#eqn("9.225",[$ overline(F) \( cal(N) \) = integral chevron.l psi \| U^dagger cal(N) \( U \| psi chevron.r chevron.l psi \| U^dagger \) U \| psi chevron.r d U . $])




==== 9.5.2　纠缠保真度

 
#fig("9.5", [纠缠保真度比较了理想场景（左图所示）的输出与噪声场景（右图所示）的输出。])[#image("/figures/F03973.png", width: 100%)]
 我们现在考虑量子通道保持量子#idxterm("保真度！纠缠保真度")信息能力的另一种度量。假设爱丽丝想要传输一个密度算符为$rho_A$的量子态。它可以被净化为$\| psi chevron.r_(R A)$一个参考系统$R$。通过恒等通道 id$""_A$ 发送$A$系统的$\| psi chevron.r_(R A)$会返回$\| psi chevron.r_(R A)$。通过量子通道$cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_A \)$发送$A$系统的$\| psi chevron.r_(R A)$会得到状态$sigma_(R A) ≡ ("id"_R ⊗ cal(N)_A) \( psi_(R A) \)$。纠缠保真度定义如下：


#thmbox("定义", "9.5.1", [纠缠保真度])[ 对于上文定义的 $rho$、$cal(N)$、$sigma$ 和 $\| psi chevron.r$，其纠缠保真度由 $F_e \( rho \, cal(N) \) ≡ chevron.l psi \| sigma \| psi chevron.r$ 给出。 ]


它是量度量子通道 $cal(N)$ 与另一个系统保持纠缠程度的指标。图 9.5 直观地描绘了纠缠保真度所比较的两个状态。

纠缠保真度对于我们选择的输入的哪种纯化是不变的。这很简单地得出，因为所有的纯化都通过作用于纯化系统的等距变换相关联。也就是说，设 $\| psi chevron.r_(R_1 A)$ 是 $rho_A$ 的一个纯化，设 $\| phi chevron.r_(R_2 A)$ 是另一个纯化，并且设 $U_(R_1 arrow.r R_2)$ 是一个通过 $\| phi chevron.r_(R_2 A) = U_(R_1 arrow.r R_2) \| psi chevron.r_(R_1 A)$ 关联它们的等距变换。那么 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$chevron.l phi \|_(R_2 A) ("id"_(R_2) ⊗ cal(N)_A) (phi_(R_2 A)) \| phi chevron.r_(R_2 A)$], text(size: 9.2pt)[],
  [$$], [$= chevron.l psi \|_(R_1 A) U_(R_1 arrow.r R_2)^dagger [("id"_(R_2) ⊗ cal(N)_A) (U_(R_1 arrow.r R_2) psi_(R_1 A) U_(R_1 arrow.r R_2)^dagger)] U_(R_1 arrow.r R_2) \| psi chevron.r_(R_1 A)$], text(size: 9.2pt)[(9.226)],
  [$$], [$= chevron.l psi \|_(R_1 A) U_(R_1 arrow.r R_2)^dagger U_(R_1 arrow.r R_2) [("id"_(R_1) ⊗ cal(N)_A) \( psi_(R_1 A) \)] U_(R_1 arrow.r R_2)^dagger U_(R_1 arrow.r R_2) \| psi chevron.r_(R_1 A)$], text(size: 9.2pt)[(9.227)],
  [$$], [$= chevron.l psi \|_(R_1 A) [("id"_(R_1) ⊗ cal(N)_A) \( psi_(R_1 A) \)] \| psi chevron.r_(R_1 A) \,$], text(size: 9.2pt)[(9.228)]
)
]
，其中第二个等号是因为等距变换与恒等映射 id$""_(R_2)$ 交换，最后一个等号是因为 $U_(R_1 arrow.r R_2)$ 是一个等距变换，以便 $U_(R_1 arrow.r R_2)^dagger U_(R_1 arrow.r R_2) = I_(R_1)$。

考虑纠缠保持任务的一个好处是，它意味着量子通信任务。也就是说，如果爱丽丝能够设计出一种能够保持与另一个系统纠缠的方案，那么同样的方案也能够保持她传输的量子信息。

以下定理给出了一个简单的方法，可以用给定噪声量子通道的克劳斯算符来表示纠缠保真度。


#thmbox("定理", "9.5.1", none)[ 设 $rho_A ∈ cal(D) \( cal(H)_A \)$ 并设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_A \)$ 是一个量子通道。假设 ${K^m}$ 是 $cal(N)$ 的 Kraus 算子集合。则纠缠保真度 $F_e \( rho \, cal(N) \)$ 等于以下表达式：
#eqn("9.229",[$ F_e \( rho \, cal(N) \) = ∑_m lr(|"Tr"{rho_A K^m}|)^2 . $])


]



#proofblock[鉴于纠缠保真度对于纯化的选择是不变的，我们可以简单地使用 $\| psi chevron.r_(R A)$ 对 $rho_A$ 的标准纯化，即 
#eqn("9.230",[$ \| psi chevron.r_(R A) = (I_R ⊗ sqrt(rho_A)) \|Gamma⟩_(R A) \, $])
， 其中 $\| Gamma chevron.r_(R A)$ 是来自（3.233）的未归一化的最大纠缠向量。然后我们发现 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) chevron.l psi \|_(R A) ("id"_R ⊗ cal(N)_A) \( psi_(R A) \) \| psi chevron.r_(R A)$], text(size: 9.2pt)[],
  [$$], [$= chevron.l psi \|_(R A) ∑_m (I_R ⊗ K_A^m) \| psi chevron.r chevron.l psi \|_(R A) (I_R ⊗ (K_A^m)^dagger) \| psi chevron.r_(R A)$], text(size: 9.2pt)[(9.231)],
  [$$], [$= ∑_m chevron.l psi \|_(R A) (I_R ⊗ K_A^m) \| psi chevron.r chevron.l psi \|_(R A) (I_R ⊗ (K_A^m)^dagger) \| psi chevron.r_(R A)$], text(size: 9.2pt)[(9.232)],
  [$$], [$= ∑_m lr(|chevron.l psi \|_(R A) (I_R ⊗ K_A^m) \| psi chevron.r_(R A)|)^2 .$], text(size: 9.2pt)[(9.233)]
)
]
。 然后考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) chevron.l psi \|_(R A) (I_R ⊗ K_A^m) \| psi chevron.r_(R A)$], text(size: 9.2pt)[],
  [$$], [$= chevron.l Gamma \|_(R A) (I_R ⊗ sqrt(rho_A)) (I_R ⊗ K_A^m) (I_R ⊗ sqrt(rho_A)) \| Gamma chevron.r_(R A)$], text(size: 9.2pt)[(9.234)],
  [$$], [$= chevron.l Gamma \|_(R A) (I_R ⊗ sqrt(rho_A) K_A^m sqrt(rho_A)) \| Gamma chevron.r_(R A)$], text(size: 9.2pt)[(9.235)],
  [$$], [$= "Tr"{sqrt(rho_A) K_A^m sqrt(rho_A)}$], text(size: 9.2pt)[(9.236)],
  [$$], [$= "Tr"{rho_A K_A^m} \,$], text(size: 9.2pt)[(9.237)]
)
]
， 我们使用习题 4.1.3 来建立第三个等式。因此我们得到 
#eqn("9.238",[$ chevron.l psi \|_(R A) ("id"_R ⊗ cal(N)_A) \( psi_(R A) \) \| psi chevron.r_(R A) = ∑_m lr(|"Tr"{rho_A K^m}|)^2 \, $])
， 由此证明完毕。 ]



#exer("9.5.1")[  设$rho_1 \, rho_2 ∈ cal(D) \( cal(H) \)$，并设$cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H) \)$是一个量子通道。固定$lambda ∈ \[ 0 \, 1 \]$。证明纠缠保真度在输入状态上是凸的：
#eqn("9.239",[$ F_e \( lambda rho_1 + (1 - lambda) rho_2 \, cal(N) \) lt.eq lambda F_e \( rho_1 \, cal(N) \) + (1 - lambda) F_e \( rho_2 \, cal(N) \) . $])
 （提示：定理 9.5.1 的结果在这里很有用。） ]



#exer("9.5.2")[ 证明纠缠保真度不依赖于给定量子通道的特定 Kraus 算子选择。（提示：回想总是存在一个等距变换将两种不同的 Kraus 表示联系起来，即，对于一组 ${K^m}$ Kraus 算子和另一组 ${L^n}$，我们有 
#eqn("9.240",[$ K^m = ∑_n u_(m n) L^n \, $])
，其中 $u_(m n)$ 是一个酉矩阵的元素。） ]




==== 9.5.3　期望保真度与纠缠保真度



纠缠保真度和期望保真度提供了看似不同的方法来量化嘈杂量子信道保持量子信息的能力。有没有什么方法可以展示它们之间的关系？

事实证明，它们确实是相关的。首先，考虑纠缠保真度是通道在保持状态 $rho$:
#eqn("9.241",[$ F_e \( rho \, cal(N) \) lt.eq F \( rho \, cal(N) \( rho \) \) . $])
 方面的保真度的下界。上述结果可以简单地从保真度在部分迹下的单调性（引理 9.2.1）得到。我们可以通过结合纠缠保真度的凸性（习题 9.5.1）和（9.241）中的界限 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$F_e (∑_x p_X \( x \) rho_x \, cal(N))$], [$lt.eq ∑_x p_X \( x \) F_e \( rho_x \, cal(N) \)$], text(size: 9.2pt)[(9.242)],
  [$$], [$lt.eq ∑_x p_X \( x \) F \( rho_x \, cal(N) \( rho_x \) \)$], text(size: 9.2pt)[(9.243)],
  [$$], [$= overline(F) \( cal(N) \) .$], text(size: 9.2pt)[(9.244)]
)
]
 来证明纠缠保真度始终小于（9.223）中的期望保真度。因此，任何与某个参考系统保持纠缠的通道，都保持一组态的期望保真度。在大多数情况下，我们只将纠缠保真度作为噪声量子通道性能的定义度量。

当我们根据哈尔测度选择一个随机量子态时，纠缠保真度与期望保真度之间的关系变得更加精确（也更加优美）。可以证明，在（9.224）中的期望保真度与纠缠保真度的关系如下：
#eqn("9.245",[$ overline(F) \( cal(N) \) = frac(d F_e \( pi \, cal(N) \) + 1, d + 1) \, $])
 其中 $d$ 是输入系统的维数，$pi$ 是可以净化到最大纠缠态的最大混合态。


#exer("9.5.3")[ 证明 （9.245） 中的关系对 a 成立 量子去极化通道。 ]




=== 9.6　希尔伯特–施密特距离度量



我们开发的最后一种距离度量是 Hilbert–Schmidt 距离度量#idxterm("希尔伯特-施密特距离")。它与我们熟悉的向量欧几里得距离度量最为相似，因为它由 $ell_2$-范数引入。这个距离度量并不像迹距离和保真度那样有一个令人满意的操作意义。此外，它对于量子信道作用来说既不普遍增加也不普遍减少，因此	_不应_将其用作量子态的可区分性度量。然而，在计算中有时利用这种距离度量并通过下面习题 9.6.1 中的界将其与迹距离联系起来是有用的。

让我们将算子 $M ∈ cal(L) \( cal(H) \, cal(H)' \)$ 的 Hilbert–Schmidt 范数定义如下：
#eqn("9.246",[$ lr(bar.v.double M bar.v.double)_2 ≡ sqrt("Tr"{M^dagger M}) . $])
 很容易证明，上述范数满足范数的三个要求：非负性、齐次性和三角不等式。可以通过对算子 $M$ 的奇异值平方求和再开平方的方式来计算这个范数。其推理与命题 9.1.1 的证明相同。

Hilbert–Schmidt 范数引入了以下 Hilbert–Schmidt 距离度量：
#eqn("9.247",[$ lr(bar.v.double M - N bar.v.double)_2 \, $])
，其中 $M \, N ∈ cal(L) \( cal(H) \, cal(H)' \)$。然后我们可以通过将 $rho$ 和 $sigma$ 代入上述公式，替代 $M$ 和 $N$，将此距离度量应用于量子态 $rho$ 和 $sigma$。

希尔伯特–施密特距离度量有时在量子香农理论中编码定理的证明中有所使用，因为通常比起迹距离，它更容易找到好的界。在某些情况下，我们可能会对密度算符的集合取期望，而这个期望通常简化为计算方差或协方差。


#exer("9.6.1")[ 证明对于任何算子 $X$
#eqn("9.248",[$ lr(bar.v.double X bar.v.double)_1^2 lt.eq d lr(bar.v.double X bar.v.double)_2^2 \, $])
 下列不等式成立，其中 $d$ 是 $X$ 的秩。(提示：使用希尔伯特–施密特内积的柯西–施瓦茨不等式。) ]



#exer("9.6.2")[ 存在希尔伯特–施密特距离单调性的明确反例。设 $A = \| 01 chevron.r chevron.l 00 \| + \| 11 chevron.r chevron.l 10 \|$ 和 $B = \| 01 chevron.r chevron.l 01 \| + \| 11 chevron.r chevron.l 11 \|$ 为通道 $cal(N) \( omega \) = A omega A^dagger + B omega B^dagger$ 的 Kraus 算符，并考虑态 $rho = \| 0 chevron.r chevron.l 0 \| ⊗ pi$ 和 $sigma = \| 1 chevron.r chevron.l 1 \| ⊗ pi$，其中 $pi = I \/ 2$。首先验证 $cal(N)$ 是一个量子通道，然后通过明确计算显示在此例中 $lr(bar.v.double rho - sigma bar.v.double)_2 < lr(bar.v.double cal(N) \( rho \) - cal(N) \( sigma \) bar.v.double)_2$。另一方面，设 $rho = \| 0 chevron.r chevron.l 0 \|$、$sigma = \| 1 chevron.r chevron.l 1 \|$ 和 $cal(N) \( omega \) = 1 / 2 (omega + X omega X)$。证明在另一个例子中 $lr(bar.v.double rho - sigma bar.v.double)_2 > lr(bar.v.double cal(N) \( rho \) - cal(N) \( sigma \) bar.v.double)_2$。信息：不要使用希尔伯特–施密特距离作为可区分性度量！ ]




=== 9.7　历史与延伸阅读



Holevo（1972）引入并研究了两个量子态 $rho$ 和 $sigma$ 的一个函数，该函数与定义 9.2.3 和定理 9.2.1 中的 Uhlmann 保真度密切相关：
#eqn("9.249",[$ F_H \( rho \, sigma \) ≡ ["Tr"{ sqrt(rho) sqrt(sigma) }]^2 . $])
。这个函数现在被称为 Holevo 保真度，并被 Luo 和 Zhang（2004）重新发现为“量子亲和度”。Holevo（1972）证明了 $F_H \( rho \, sigma \)$ 与归一化迹距离之间存在如下关系：
#eqn("9.250",[$ 1 - sqrt(F_H \( rho \, sigma \)) lt.eq 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq sqrt(1 - F_H \( rho \, sigma \)) \, $])
，这与定理 9.3.1 中呈现的不等式非常相似。事实上，通过运用不等式 $F_H \( rho \, sigma \) lt.eq F \( rho \, sigma \)$，以及（9.250）和定理 9.3.1，我们得出定理 9.3.1 的以下推广：
#eqn("9.251",[$ 1 - sqrt(F \( rho \, sigma \)) lt.eq 1 - sqrt(F_H \( rho \, sigma \)) lt.eq 1 / 2 lr(bar.v.double rho - sigma bar.v.double)_1 lt.eq sqrt(1 - F \( rho \, sigma \)) lt.eq sqrt(1 - F_H \( rho \, sigma \)) $])
 尽管 Holevo 保真度 $F_H$ 拥有这些有趣的关系和各种特性，但在本章中我们将注意力集中在 Uhlmann 保真度上，因为它在量子信息及其他领域被广泛使用。出于这个原因，我们简单地将 Uhlmann 保真度称为“保真度”。

Fuchs（1996）和 Fuchs 与 van de Graaf（1998）是学习关于迹距离和保真度的良好起点。其他值得注意的资料有 Nielsen 与 Chuang（2000）、Yard（2005）和 von Kretschmann（2007）。Helstrom（1969）；Helstrom（1976）在量子假设检验的背景下展示了迹距离的操作意义。Uhlmann（1976）首次证明了以他命名的定理，而 Jozsa（1994）随后给出了该定理在有限维量子系统情况下的证明。 定理 9.2.2 归功于 Fuchs 和 Caves（1995）。Schumacher（1996）引入了纠缠保真度，Barnum 等（2000）对此作了进一步的观察。Nielsen（2002）提供了纠缠保真度与期望保真度之间精确关系的简单证明。

Winter（1999a）（）; Winter（1999b）（）最初证明了“温和测量”引理。在那里，他用它来获得HSW编码定理直接部分的一个变体。后来，他用它来证明量子多重接入信道（Winter, 2001）的可实现速率。Ogawa和Nagaoka（2007）随后将该界改进为$2 sqrt(epsilon)$。

Hilbert–Schmidt 距离单调性的反例归因于小泽（2000）。
