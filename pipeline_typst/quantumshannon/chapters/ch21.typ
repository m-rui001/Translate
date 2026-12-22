#import "../template.typ": *
== 第 21 章　纠缠辅助经典通信

We have learned that shared entanglement is often helpful in quantum #idxterm("纠缠辅助的经典通信") communication. This is certainly true for the case of a noiseless qubit channel. Without shared entanglement, the most classical information that a sender can reliably transmit over a noiseless qubit channel is just one classical bit (recall 习题 4.2.2 and #idxterm("霍列沃界")the Holevo bound in 习题 11.9.2). With shared entanglement, they can achieve the super-dense coding resource inequality from 第 7 章:
#eqn("21.1",[$ [q arrow.r q] + [q q] gt.eq 2 [c arrow.r c] . $])
 That is, using one noiseless qubit channel and one shared noiseless ebit, the sender can reliably transmit two classical bits.

一个自然值得我们考虑的问题是，共享纠缠是否能在噪声量子信道上帮助传输经典信息$cal(N)$。作为第一个简化假设，我们让爱丽丝和鲍勃能够获得无限供应的纠缠，不管他们希望以何种形式使用，并且我们希望知道爱丽丝在这样的纠缠辅助量子信道上可以可靠地向鲍勃传输多少经典信息。也就是说，我们希望确定以下资源不等式中经典通信的最高可达速率$med C$
#eqn("21.2",[$ ⟨cal(N)⟩ + oo [q q] gt.eq C [c arrow.r c] . $])
。

这个问题的答案是量子香农理论中已知的最强结果之一，它由纠缠辅助经典容量定理给出。该定理指出，一个量子信道$med cal(N)$的互信息$I \( cal(N) \)$等于它的纠缠辅助经典容量，其中
#eqn("21.3",[$ I \( cal(N) \) ≡ max_(phi_(A A')) I \( A \; B \)_rho \, $])
 $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$，且最大化是针对所有形式为$phi_(A A')$的纯双体态进行的。我们应强调，为了刻画容量，不需要对这个公式进行正规化（正如前一章所做的那样，以及在量子香农理论中经常需要的那样）。该公式的数值	_等于_容量。此外，公式（21.3）所提出的优化任务是一个直接的凸优化程序。任何局部最大值都是全局最大值，因为

量子互信息关于输入状态是凹的 $phi_(A')$（回想第 13 章的定理 13.4.2），且密度算符的集合是凸的。

从信息理论家的角度来看，我们只有在存在一个可处理的公式等于实现特定操作任务的最优速率时，才可以说容量定理已经被解决。该公式应适用于任意量子信道，并且应是该信道的一个函数。否则，容量定理仍然未解决。上述句子中有几个关键术语需要我们更详细地解释。公式应是可处理的，这意味着它提出了一个在信道输入系统维数下高效可解的优化任务。公式应给出给定信息处理任务的最优可实现速率，这意味着如果速率超过信道的容量，那么任何此类协议的错误概率应

随着信道使用次数的增加，从零开始有界。#footnote[我们甚至可以进一步加强这一要求，要求误差概率在渐进极限下呈指数方式趋向于一。满足这样的要求就构成了对	_强反定理_的证明。] 最后，也许最严格的（尽管相关的）标准是公式本身（而	_不是_其正规化版本）应该给出任意量子信道的容量。尽管 HSW 编码定理在证明信道的 Holevo 信息是经典通信可实现速率方面取得了成功，量子信道的经典容量仍然没有解决，因为存在一个信道的例子其 Holevo 信息不等于该信道的容量（参见第 20.5 节）。

因此，考虑到我们为公式提供容量所设定的严格要求，公式（21.3）等于任意通道的纠缠辅助经典容量，这一点相当令人印象深刻。从这个意义上说，共享纠缠简化了量子香农理论。

本章介绍了纠缠辅助经典信道容量定理的综合研究。我们首先定义信息处理任务，包括在纠缠辅助量子信道上进行经典通信的一般协议的所有步骤。然后，我们给出一个受超密编码启发的纠缠辅助经典编码策略的简单例子，进而启发了一般情形下的策略。第 21.3 节陈述了纠缠辅助经典信道容量定理。第 21.4 节给出了直接编码定理的证明，利用了第 15 章的强量子典型性理论和第 16 章的打包引理。它证明了公式（21.3）中的速率是纠缠辅助经典通信可实现的速率。在从协议退一步观察之后，我们可以 意识到它仅仅是应用于嘈杂量子信道的一个美化的超密编码。第 21.5 节给出了纠缠辅助经典容量定理的逆定理的证明。它利用了一些熟悉的工具，如 AFW 不等式、量子数据处理不等式，以及量子互信息的链式法则（全部来自第 11 章），最后部分利用了量子信道互信息的可加性（来自第 13 章）。逆定理证明了（21.3）中的速率是最优的。在完成容量定理的证明后，我们随后展示了一个有趣的结果，即由量子反馈信道辅助的量子信道的经典容量等于该信道的纠缠辅助经典容量。我们以此结束 本章通过计算量子擦除信道和振幅阻尼信道的纠缠辅助经典容量，完成了研究，我们将两个其他信道的纠缠辅助容量计算留作练习。



=== 21.1　信息处理任务



我们首先明确地定义纠缠辅助经典通信的信息处理任务。也就是说，我们定义一个$(n \, C \, epsilon)$纠缠辅助经典编码，以及一个速率$C$可实现的含义。在协议开始之前，我们假设Alice和Bob共享任意形式的纯态纠缠。令$Psi_(T_A T_B)$表示该状态。Alice从消息集合$cal(M)$中选择某个消息$m$。令$M$表示与Alice选择的消息对应的随机变量，令$lr(|cal(M)|)$为集合$cal(M)$的基数。她根据自己选择的消息$m$对自己所持的纠缠状态$Psi_(T_A T_B)$施加某个编码通道$cal(E)_(T_A arrow.r A^(' n))^m$。全局状态随后变为
#eqn("21.4",[$ cal(E)_(T_A arrow.r A^(' n))^m \( Psi_(T_A T_B) \) . $])
。Alice通过$n$的独立使用将系统$A^(' n)$传输出去. 嘈杂信道 $cal(N)_(A' arrow.r B)$，导致以下状态：
#eqn("21.5",[$ cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(T_A arrow.r A^(' n))^m \( Psi_(T_A T_B) \) \) \, $])
，其中 $cal(N)_(A^(' n) arrow.r B^n) ≡ \( cal(N)_(A' arrow.r B) \)^(⊗ n)$。 Bob 接收系统 $B^n$，并将其与他持有的纠缠部分 $T_B$ 结合，随后对信道输出 $B^n$ 和他持有的纠缠部分 $T_B$ 执行 POVM ${ Lambda_(B^n T_B)^m }$，以检测 Alice 传输的消息 $m$。图 21.1 展示了这种纠缠辅助经典通信的一般协议。
#fig("21.1", [用于纠缠辅助经典通信的最通用协议。爱丽丝将编码器应用于她的经典信息 $M$ 和她持有的纠缠份额 $T_A$，然后将编码后的系统 $A^(' n)$ 输入到多次信道使用中。鲍勃接收信道的输出，将其与他持有的纠缠份额结合，并执行一些解码操作来估计爱丽丝传输的信息。])[#image("/figures/F11206.png", width: 90%)]


设 $M'$ 表示对应于 Bob 的解码 POVM 输出的随机变量（这表示 Bob 对消息的估计）。Bob 正确解码 Alice 消息的概率是 
#eqn("21.6",[$ Pr { M' = m \| M = m } = "Tr"{ Lambda_(B^n T_B)^m cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(T_A arrow.r A^(' n))^m \( Psi_(T_A T_B) \) \) } \, $])
，因此消息 $m$ 的错误概率 $p_e \( m \)$ 是 
#eqn("21.7",[$ p_e \( m \) ≡ "Tr"{ (I - Lambda_(B^n T_B)^m) cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(T_A arrow.r A^(' n))^m \( Psi_(T_A T_B) \) \) } . $])
。该编码方案的最大错误概率 $p_e^(*)$ 是 
#eqn("21.8",[$ p_e^(*) ≡ max_(m ∈ cal(M)) p_e \( m \) . $])
。通信速率 $C$ 是 
#eqn("21.9",[$ C ≡ 1 / n log lr(|cal(M)|) \, $])
，并且如果 $p_e^(*) lt.eq epsilon$，该码有 $epsilon$ 错误。

如果存在一个在所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 且足够大的 $n$ 下可用的$(n \, C - delta \, epsilon)$纠缠辅助经典码，则一个纠缠辅助经典通信速率 $C$ 是_可实现的_。量子信道 $cal(N)$ 的纠缠辅助经典容量 $C_("EA") \( cal(N) \)$ 等于所有可实现速率的上确界。



=== 21.2　初步示例



让我们首先回顾一些关于量子多比特（qudits）的内容。 最大纠缠量子多比特态定义为 $\|Phi⟩_(A B) ≡ d^(- 1 \/ 2) ∑_(i = 0)^(d - 1) \| i chevron.r_A \| i chevron.r_B$。 回想第 3.7.2 节中提到的 Heisenberg–Weyl 算符 $X \( x \)$ 和 $Z \( z \)$ 是 Pauli 矩阵在 $d$ 维中的扩展：
#eqn("21.10",[$ X \( x \) ≡ ∑_(x' = 0)^(d - 1) \| x + x' chevron.r chevron.l x' \| \, Z \( z \) ≡ ∑_(z' = 0)^(d - 1) e^(2 pi i z z' \/ d) \| z' chevron.r chevron.l z' \| . $])
 设 $\| Phi^(x \, z) chevron.r_(A B)$ 表示当 Alice 对其在最大纠缠态 $\|Phi⟩_(A B)$ 中的部分应用算符 $X \( x \) Z \( z \)$ 时得到的状态：
#eqn("21.11",[$ \| Phi^(x \, z) chevron.r_(A B) ≡ (X_A \( x \) Z_A \( z \) ⊗ I_B) \|Phi⟩_(A B) . $])
 回想习题 3.7.11 中提到的状态集合 ${\| Phi^(x \, z) chevron.r_(A B)}_(x \, z = 0)^(d - 1)$ 形成了一个完整的正交归一基：
#eqn("21.12",[$ chevron.l Phi^(x_1 \, z_1) \| Phi^(x_2 \, z_2) chevron.r_(A B) = delta_(x_1 \, x_2) delta_(z_1 \, z_2) \, ∑_(x \, z = 0)^(d - 1) \| Phi^(x \, z) chevron.r chevron.l Phi^(x \, z) \|_(A B) = I_(A B) . $])
 设 $pi_(A B)$ 表示 Alice 和 Bob 系统上的最大混合态：$pi_(A B) ≡ I_(A B) \/ d^2$，并设 $pi_A$ 和 $pi_B$ 分别表示 Alice 和 Bob 系统上的最大混合态：$pi_A ≡ I_A \/ d$ 和 $pi_B ≡ I_B \/ d$。注意 $pi_(A B) = pi_A ⊗ pi_B$。
#fig("21.2", [一个简单的方案，受超密编码启发，使爱丽丝和鲍勃能够利用共享纠缠和嘈杂信道，在鲍勃的接收端建立一个集合。])[#image("/figures/F11207.png", width: 100%)]


我们现在考虑一个简单的策略，该策略受到超密编码和定理 20.3.1 中 HSW 编码方案的启发，Alice 和 Bob 可以使用该策略进行纠缠辅助的经典通信。也就是说，我们展示了如何通过类似超密编码的策略在 Bob 的接收端产生一个特定的集合，然后我们可以应用 HSW 编码定理，从而确定存在一个良好的纠缠辅助经典通信编码。假设 Alice 和 Bob 拥有一个最大纠缠的 qudit 态 $\|Phi⟩_(A B)$。Alice 随机均匀地选择两个符号 $x$ 和 $z$，每个符号在 ${0 \, dots.h \, d - 1}$ 中。她将算符 $X \( x \) Z \( z \)$ 作用于最大纠缠态的她那一部分 $\|Phi⟩_(A B)$，所得状态为 $\| Phi^(x \, z) chevron.r_(A B)$。然后她通过嘈杂通道 $cal(N)_(A arrow.r B')$ 发送她的系统 $A$，而 Bob 从信道接收输出 $B'$。整个系统上的噪声信道是 $cal(N)_(A arrow.r B') ⊗ "id"_B$，Bob 接收到的集合如下：
#eqn("21.13",[$ {d^(- 2) \, (cal(N)_(A arrow.r B') ⊗ "id"_B) \( Phi_(A B)^(x \, z) \)} . $])
 这构成了一个可以通过一次使用信道和一个共享纠缠态来准备的集合（图 21.2 展示了所有这些步骤）。但一般来说，我们允许他们利用多次使用信道以及所需的任意多的纠缠。然后，Bob 可以对他所持有的纠缠份额和信道输出进行集体测量，以确定 Alice 正在传输的消息。

考虑到上述情景类似于 HSW 编码。上一章的定理 20.3.1 表明，上述集合的 Holevo 信息是通过这个纠缠辅助量子信道进行经典通信的可实现速率。因此，我们可以通过计算集合（21.13）中的 Holevo 信息，直接陈述并证明定理 20.3.1 的以下推论。


#thmbox("推论", "21.2.1", none)[ 量子互信息 $I \( A \; B \)_sigma$ 是该州的可实现比率 $sigma_(A B) ≡ cal(N)_(A' arrow.r B) \( Phi_(A A') \)$ 量子信道上的纠缠辅助经典通信 $cal(N)_(A' arrow.r B)$。 ]



#proofblock[注意（21.13）中的集合映射到以下经典–量子态：
#eqn("21.14",[$ rho_(X Z B' B) ≡ ∑_(x \, z = 0)^(d - 1) 1 / d^2 \| x chevron.r chevron.l x \|_X ⊗ \| z chevron.r chevron.l z \|_Z ⊗ (cal(N)_(A arrow.r B') ⊗ "id"_B) \( Phi_(A B)^(x \, z) \) . $])
 该经典–量子态的Holevo信息为 $I \( X Z \; B' B \)_rho = H \( B' B \)_rho - H \( B' B \| X Z \)_rho$，并且根据定理 20.3.1 的直接部分，它是经过纠缠辅助的经典通信在通道 $cal(N)_(A' arrow.r B)$ 上的可实现速率。我们现在进行计算。首先，我们通过对经典寄存器 $X Z$ 进行迹操作来确定熵 $H \( B' B \)_rho$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_(X Z) { rho_(X Z B' B) }$], [$= ∑_(x \, z = 0)^(d - 1) 1 / d^2 (cal(N)_(A arrow.r B') ⊗ "id"_B) \( Phi_(A B)^(x \, z) \)$], text(size: 9.2pt)[(21.15)],
  [$$], [$= (cal(N)_(A arrow.r B') ⊗ "id"_B) (∑_(x \, z = 0)^(d - 1) 1 / d^2 Phi_(A B)^(x \, z))$], text(size: 9.2pt)[(21.16)],
  [$$], [$= (cal(N)_(A arrow.r B') ⊗ "id"_B) \( pi_(A B) \)$], text(size: 9.2pt)[(21.17)],
  [$$], [$= cal(N)_(A arrow.r B') \( pi_A \) ⊗ pi_B \,$], text(size: 9.2pt)[(21.18)]
)
]
 第三个等式由（21.12）得到。因此，熵 $H \( B' B \)$ 如下：
#eqn("21.19",[$ H \( B' B \) = H \( cal(N)_(A arrow.r B') \( pi_A \) \) + H \( pi_B \) . $])
 我们现在确定条件量子熵 $H \( B' B \| X Z \)_rho$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$H \( B' B \| X Z \)_rho$], text(size: 9.2pt)[],
  [$$], [$= ∑_(x \, z = 0)^(d - 1) 1 / d^2 H ((cal(N)_(A arrow.r B') ⊗ "id"_B) \( Phi_(A B)^(x \, z) \))$], text(size: 9.2pt)[(21.20)],
  [$$], [$= 1 / d^2 ∑_(x \, z = 0)^(d - 1) H (cal(N)_(A arrow.r B') [(X_A \( x \) Z_A \( z \)) \( Phi_(A B) \) (Z_A^dagger \( z \) X_A^dagger \( x \))])$], text(size: 9.2pt)[(21.21)],
  [$$], [$= 1 / d^2 ∑_(x \, z = 0)^(d - 1) H (cal(N)_(A arrow.r B') [Z_B^T \( z \) X_B^T \( x \) \( Phi_(A B) \) X_B^(*) \( x \) Z_B^(*) \( z \)])$], text(size: 9.2pt)[(21.22)],
  [$$], [$= 1 / d^2 ∑_(x \, z = 0)^(d - 1) H (Z_B^T \( z \) X_B^T \( x \) [(cal(N)_(A arrow.r B')) \( Phi_(A B) \)] (X_B^(*) \( x \) Z_B^(*) \( z \)))$], text(size: 9.2pt)[(21.23)],
  [$$], [$= H \( cal(N)_(A arrow.r B') \( Phi_(A B) \) \) .$], text(size: 9.2pt)[(21.24)]
)
]
 第一个等式成立是因为系统 $X Z$ 是经典的（回顾第 11.4.1 节中的结果）。第二个等式由态 $Phi_(A B)^(x \, z)$ 的定义得出。第三个等式通过利用“转置技巧”得到 习题 3.7.12.第四个等式得出，因为作用在 Bob 系统上的转置酉子与信道的作用交换。最后，态的熵相对于酉子不变。因此，状态$rho_(X Z B' B)$在（21.14）中的Holevo信息$I \( X Z \; B' B \)_rho$等于
#eqn("21.25",[$ I \( X Z \; B' B \)_rho = H \( cal(N) \( pi_A \) \) + H \( pi_B \) - H \( (cal(N)_(A arrow.r B') ⊗ "id"_B) \( Phi_(A B) \) \) . $])
。等价地，我们可以将其写为量子互信息$I \( A \; B \)_sigma$，并以态$sigma_(A B) ≡ cal(N)_(A' arrow.r B) \( Phi_(A A') \)$为单位计算。]


对于某些信道，推论 21.2.1 中的量子互信息等于该信道的纠缠辅助经典容量。发生这种情况的例子有去极化信道、退相干信道以及擦除信道等。但也有一些信道的例子，比如幅度阻尼信道，其中推论 21.2.1 中的量子互信息不等于纠缠辅助容量。在一般情况下，可能直观地认为信道在（21.3）中的量子互信息等于该信道的纠缠辅助容量，而接下来的章节的目标就是证明这一结果。


#exer("21.2.1")[ 考虑在纠缠辅助去极化信道上发送和检测经典信息的以下策略。爱丽丝均匀随机选择一个状态 $\|Phi^(x_1 \, z_1)⟩_(A B)$ 并通过量子去极化信道 $cal(N)_(A arrow.r B')^("D")$ 发送 $A$ 系统，其中 
#eqn("21.26",[$ cal(N)_(A arrow.r B')^("D") \( rho \) ≡ \( 1 - p \) rho + p pi . $])
。鲍勃接收到信道的输出 $B'$ 并将其与他持有的纠缠部分 $B$ 结合。他随后在贝尔基 ${\| Phi^(x_2 \, z_2) chevron.r chevron.l Phi^(x_2 \, z_2) \|_(B' B)}$ 上对这些系统进行测量。确定诱导的经典信道 $p_(Z_2 X_2 \| Z_1 X_1) \( z_2 \, x_2 \| z_1 \, x_1 \)$ 的简化表达式，其中 
#eqn("21.27",[$ p_(Z_2 X_2 \| Z_1 X_1) \( z_2 \, x_2 \| z_1 \, x_1 \) ≡ ⟨Phi^(x_2 \, z_2)\| (cal(N)_(A arrow.r B')^("D") ⊗ "id"_B) (\| Phi^(x_1 \, z_1) chevron.r chevron.l Phi^(x_1 \, z_1) \|_(A B)) \|Phi^(x_2 \, z_2)⟩ . $])
。证明该信道 $p_(Z_2 X_2 \| Z_1 X_1) \( z_2 \, x_2 \| z_1 \, x_1 \)$ 的经典容量等于去极化信道的纠缠辅助经典容量（你可以假设去极化信道的纠缠辅助经典容量由 推论 21.2.1 给出）。 因此，接收方无需对许多信道输出执行集体测量以实现容量——在接收端执行单信道贝尔测量即可。]




=== 21.3　纠缠辅助容量定理



我们现在陈述纠缠辅助经典容量定理。第 21.4 节证明了该定理的直接部分，第 21.5 节证明了其反向部分。#idxterm("纠缠辅助容量定理")


#thmbox("定理", "21.3.1", [Bennett–Shor–Smolin–Thapliyal])[ 量子信道的纠缠辅助经典容量等于该信道的互信息：
#eqn("21.28",[$ C_("EA") \( cal(N) \) = I \( cal(N) \) \, $])
 其中信道 $cal(N)$ 的互信息 $I \( cal(N) \)$ 定义为 $I \( cal(N) \) ≡ max_(phi_(A A')) I \( A \; B \)_rho$， $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$， 并且 $phi_(A A')$ 是一个纯双体态。 ]




=== 21.4　直接编码定理



直接编码定理是一个可达性的陈述：#idxterm("纠缠辅助容量定理！直接部分")


#thmbox("定理", "21.4.1", [直接编码])[以下资源不等式对应于一个可实现的协议，用于在量子信道上进行纠缠辅助的经典通信 $cal(N)_(A' arrow.r B)$:
#eqn("21.29",[$ ⟨cal(N)⟩ + H \( A \)_rho [q q] gt.eq I \( A \; B \)_rho [c arrow.r c] \, $])
 其中 $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$。 ]



#proofblock[我们假设 Alice 和 Bob 共享 $n$ 份任意的纯双体纠缠态 $\| phi chevron.r_(A B)$。在第 21.1 节讨论的纠缠辅助通信设置中，这是允许的。或者，他们可以利用第 19.4.2.3 节讨论的纠缠稀释协议，将 $n H \( A \)$ 份共享的 ebit 转换为 $≈ n$ 份 $\| phi chevron.r_(A B)$，进行转换时需要使用次线性数量的经典通信，其速率可以忽略。我们希望应用类似于第 21.2 节中概述的编码技巧。例如，利用习题 3.7.12 中的转置技巧可能很有用，但我们不能直接使用它，因为该技巧仅适用于最大纠缠态。然而，我们可以利用 Alice 和 Bob 共享许多该态的事实 $\| phi chevron.r_(A B)$ 可以分解成最大纠缠态的直和。首先，回忆每个纯的双体系统状态都有一个 Schmidt 分解#idxterm("施密特分解")（参见 定理 3.8.1）：
#eqn("21.30",[$ \| phi chevron.r_(A B) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_A \| x chevron.r_B \, $])
 其中 $p_X \( x \) > 0$ 对所有 $x$、$∑_x p_X \( x \) = 1$ 和 ${ \| x chevron.r_A }$ 成立，并且 ${ \| x chevron.r_B }$ 是 Alice 和 Bob 各自系统的正交归一基。我们取 $n$ 个上述状态的副本，得到如下形式的状态：
#eqn("21.31",[$ \| phi chevron.r_(A^n B^n) ≡ ∑_(x^n) sqrt(p_(X^n) \( x^n \)) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n) \, $])
 其中 $x^n ≡ x_1 dots.h.c x_n$、$p_(X^n) \( x^n \) ≡ p_X \( x_1 \) dots.h.c p_X \( x_n \)$ 和 $\| x^n chevron.r ≡ \| x_1 chevron.r dots.h.c \| x_n chevron.r$。我们可以用其 #idxterm("类型 类！子空间") 类型分解来表示上述状态（参见 第 14.7.1 节）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| phi chevron.r_(A^n B^n)$], [$= ∑_t ∑_(x^n ∈ T_t) sqrt(p_(X^n) \( x^n \)) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n)$], text(size: 9.2pt)[(21.32)],
  [$$], [$= ∑_t sqrt(p_(X^n) \( x_t^n \)) ∑_(x^n ∈ T_t) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n)$], text(size: 9.2pt)[(21.33)],
  [$$], [$= ∑_t sqrt(p_(X^n) \( x_t^n \) d_t) 1 / sqrt(d_t) ∑_(x^n ∈ T_t) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n)$], text(size: 9.2pt)[(21.34)],
  [$$], [$= ∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n B^n) \,$], text(size: 9.2pt)[(21.35)]
)
]
 定义如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p \( t \)$], [$≡ p_(X^n) \( x_t^n \) d_t \,$], text(size: 9.2pt)[(21.36)],
  [$\| Phi_t chevron.r_(A^n B^n)$], [$≡ 1 / sqrt(d_t) ∑_(x^n ∈ T_t) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n) .$], text(size: 9.2pt)[(21.37)]
)
]
 （21.32）中的第一个等号是通过将状态分解为不同类型类子空间得到的。下一个等号成立是因为 $p_(X^n) \( x^n \)$ 对于同一类型类中的所有序列 $x^n$ 都相同，并且分布是 i.i.d. （令 $x_t^n$ 为类型类 $T_t$ 中所有序列的某个代表序列）。第三个等式通过引入 $d_t$ 作为类型类子空间 $T_t$ 的维数得出，而（21.35）中的最后一个等式则来自定义。注意状态 $\| Phi_t chevron.r_(A^n B^n)$ 是最大纠缠的。

每个状态 $\| Phi_t chevron.r_(A^n B^n)$ 都是具有 Schmidt 秩 $d_t$ 的最大纠缠状态，因此我们可以对作用于类型类子空间的算符应用转置技巧。受第 21.2 节中的类似密集编码策略的启发，我们允许 Alice 从作用于 $A^n$ 份额的 $\| Phi_t chevron.r_(A^n B^n)$ 的 $d_t^2$ 算符的 Heisenberg–Weyl #idxterm("海森堡-韦尔算符") 集合中选择幺正算符。我们将其中一个算符记为 $V \( x_t \, z_t \) ≡ X \( x_t \) Z \( z_t \)$，其中 $x_t \, z_t ∈ {0 \, dots.h \, d_t - 1}$。如果她对每个类型类子空间都这样做，并在每个子空间中应用相位 $(- 1)^(b_t)$，那么作用于她所有 $A^n$ 系统的最终幺正算符 $U \( s \)$ 就是这些幺正算符的直和：
#eqn("21.38",[$ U \( s \) ≡ xor_t (- 1)^(b_t) V \( x_t \, z_t \) \, $])
，其中 $s$ 是包含指定幺正算符 $U \( s \)$ 所需的所有索引的向量：
#eqn("21.39",[$ s ≡ ((x_t \, z_t \, b_t))_t . $])
。记 $cal(S)$ 为所有可能向量 $s$ 的集合。转置 这一技巧适用于这些特定的酉算子：
#eqn("21.40",[$ (U_(A^n) \( s \) ⊗ I_(B^n)) \| phi chevron.r_(A^n B^n) = (I_(A^n) ⊗ U_(B^n)^T \( s \)) \| phi chevron.r_(A^n B^n) $])
 因为它在每个类型类子空间中都适用：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(U_(A^n) \( s \) ⊗ I_(B^n)) \| phi chevron.r_(A^n B^n)$], text(size: 9.2pt)[],
  [$$], [$= (xor_t (- 1)^(b_t) V_(A^n) \( x_t \, z_t \)) ∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n B^n)$], text(size: 9.2pt)[(21.41)],
  [$$], [$= ∑_t sqrt(p \( t \)) (- 1)^(b_t) V_(A^n) \( x_t \, z_t \) \| Phi_t chevron.r_(A^n B^n)$], text(size: 9.2pt)[(21.42)],
  [$$], [$= ∑_t sqrt(p \( t \)) (- 1)^(b_t) V_(B^n)^T \( x_t \, z_t \) \| Phi_t chevron.r_(A^n B^n)$], text(size: 9.2pt)[(21.43)],
  [$$], [$= (xor_t (- 1)^(b_t) V_(B^n)^T \( x_t \, z_t \)) ∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n B^n)$], text(size: 9.2pt)[(21.44)],
  [$$], [$= (I_(A^n) ⊗ U_(B^n)^T \( s \)) \| phi chevron.r_(A^n B^n) .$], text(size: 9.2pt)[(21.45)]
)
]


现在我们需要建立一种方法，使爱丽丝能够选择一个随机代码。对于每条爱丽丝希望传输的消息 $m ∈ cal(M)$，她均匀随机地选择向量 $s ∈ cal(S)$ 的元素，从而得到一个特定的酉算符 $U \( s \)$。我们可以写作 $s \( m \)$ ，而不仅仅是 $s$，以表示向量 $s$ 与消息 $m$ 的明确关联——我们可以将每个选择的向量 $s \( m \)$ 看作一个经典编码字，编码本为 ${s \( m \)}_(m ∈ {1 \, dots.h \, lr(|cal(M)|)})$。这个随机选择程序导致产生如下形式的纠缠辅助量子编码字：
#eqn("21.46",[$ \| phi_m chevron.r_(A^n B^n) ≡ (U_(A^n) \( s \( m \) \) ⊗ I_(B^n)) \| phi chevron.r_(A^n B^n) . $])
 然后，爱丽丝通过量子信道 $cal(N)_(A arrow.r B')$ 的多次使用传输她的系统 $A^n$，从而得到完全由鲍勃控制的以下状态：
#eqn("21.47",[$ cal(N)_(A^n arrow.r B^(' n)) \( \| phi_m chevron.r chevron.l phi_m \|_(A^n B^n) \) . $])
 有趣的是，上述状态等于状态在 （21.50）如下，通过利用（21.40）中的转置技巧：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$cal(N)_(A^n arrow.r B^(' n)) \( \| phi_m chevron.r chevron.l phi_m \|_(A^n B^n) \)$], text(size: 9.2pt)[],
  [$$], [$= cal(N)_(A^n arrow.r B^(' n)) \( U_(A^n) \( s \( m \) \) \| phi chevron.r chevron.l phi \|_(A^n B^n) U_(A^n)^dagger \( s \( m \) \) \)$], text(size: 9.2pt)[(21.48)],
  [$$], [$= cal(N)_(A^n arrow.r B^(' n)) \( U_(B^n)^T \( s \( m \) \) \| phi chevron.r chevron.l phi \|_(A^n B^n) U_(B^n)^(*) \( s \( m \) \) \)$], text(size: 9.2pt)[(21.49)],
  [$$], [$= U_(B^n)^T \( s \( m \) \) cal(N)_(A^n arrow.r B^(' n)) \( \| phi chevron.r chevron.l phi \|_(A^n B^n) \) U_(B^n)^(*) \( s \( m \) \) .$], text(size: 9.2pt)[(21.50)]
)
]
 注意，转置技巧使我们能够像在推论 21.2.1 的证明示例中那样，将信道的作用与爱丽丝的编码酉变换 $U \( s \( m \) \)$ 交换。设
#eqn("21.51",[$ rho_(B^(' n) B^n) ≡ cal(N)_(A^n arrow.r B^(' n)) \( \| phi chevron.r chevron.l phi \|_(A^n B^n) \) $])
 使得
#eqn("21.52",[$ cal(N)_(A^n arrow.r B^(' n)) \( \| phi_m chevron.r chevron.l phi_m \|_(A^n B^n) \) = U_(B^n)^T \( s \( m \) \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \( m \) \) . $])



#thmbox("注记", "21.4.1", [张量功率通道输出状态])[使用 上述编码方案，即信道输出的简化状态 （通过忽略鲍勃在$B^n$中所占纠缠份额得到）是相同的 张量幂态，独立于爱丽丝在 通道输入：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_(B^n) { cal(N)_(A^n arrow.r B^(' n)) \( \| phi_m chevron.r chevron.l phi_m \|_(A^n B^n) \) }$], [$= rho_(B^(' n))$], text(size: 9.2pt)[(21.53)],
  [$$], [$= cal(N)_(A^n arrow.r B^(' n)) \( phi_(A^n) \) \,$], text(size: 9.2pt)[(21.54)]
)
]
 其中 $phi_(A^n) = ("Tr"_B { phi_(A B) })^(⊗ n)$。这直接由 （21.52）并对部分路径进行 $B^n$。我们在下一章中利用这一特性，在那里我们构建代码 通过以下方式传输经典和量子信息 共同的纠缠。 ]


在爱丽丝通过信道传输了她的纠缠辅助量子码字之后，鲍勃的任务是确定爱丽丝传输了哪个信息 $m$，他应该使用某个依赖于码选择随机性的 POVM ${Lambda^m}$ 来完成。图 21.3 描述了该协议。
#fig("21.3", [(a) 爱丽丝与鲍勃共享许多份纯双分量状态$\|phi⟩^(⊗ n)$。她根据形式如（21.38）中的某个酉变换$m$来编码信息。她通过量子信道的多次使用传输其共享的纠缠辅助量子码字，而鲍勃的任务是确定她传输了哪条信息。(b) 爱丽丝在其共享的纠缠$\|phi⟩^(⊗ n)$上的局部作用即对其部分$A^n$进行酉变换$U \( s \( m \) \)$，等同于她在鲍勃的共享部分$B^n$上非局部地作用$U^T \( s \( m \) \)$。这是因为（21.38）中酉变换的特殊结构所致。])[#image("/figures/F11208.png", width: 100%)]


此时，我们希望利用第 16 章的#idxterm("打包引理")打包引理，以建立 Bob 的可靠解码 POVM 的存在性。回想一下，打包引理需要四个对象，并且这四个对象应满足（16.11）–（16.14）中的四个不等式。第一个需要的对象是一个集合，Alice 和 Bob 可以从中随机选择编码，在我们的案例中，该集合是
#eqn("21.55",[$ {1 / lr(|cal(S)|) \, U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \)}_(s ∈ cal(S)) . $])
。下一个需要的对象是该集合的期望密度算符：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(rho)_(B^(' n) B^n)$], [$≡ bb(E)_S {U^T \( S \)_(B^n) rho_(B^(' n) B^n) U^(*) \( S \)_(B^n)}$], text(size: 9.2pt)[(21.56)],
  [$$], [$= 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \) .$], text(size: 9.2pt)[(21.57)]
)
]
。我们随后证明，该期望密度算符具有以下更简单的形式：
#eqn("21.58",[$ overline(rho)_(B^(' n) B^n) = ∑_t p \( t \) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) ⊗ pi_(B^n)^t \, $])
，其中$p \( t \)$是（21.36）中的分布，$pi_(A^n)^t$是类型类子空间上的最大混合态：$pi_(A^n)^t ≡ I_t \/ d_t$。打包引理所需的最后两个对象是消息子空间投影算符和总子空间投影算符。 我们分别将这些指定为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$U_(B^n)^T \( s \) Pi_(B^(' n) B^n)^(rho \, delta) U_(B^n)^(*) \( s \) \,$], text(size: 9.2pt)[(21.59)],
  [$$], [$Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) \,$], text(size: 9.2pt)[(21.60)]
)
]
，其中$Pi_(B^(' n) B^n)^(rho \, delta)$、$Pi_(B^(' n))^(rho \, delta)$和$Pi_(B^n)^(rho \, delta)$是多份状态$rho_(B' B) ≡ cal(N)_(A arrow.r B') \( phi_(A B) \)$、$rho_(B') = "Tr"_B { rho_(B' B) }$和$rho_B = "Tr"_(B') { rho_(B' B) }$的典型投影算子。注意每个消息子空间投影算子的大小为$≈ 2^(n H \( B' B \))$，而总子空间投影算子的大小为$≈ 2^(n [H \( B' \) + H \( B \)])$。通过维度计算，这表明我们可以使用这种编码技术容纳$≈ 2^(n [H \( B' \) + H \( B \)]) \/ 2^(n H \( B' B \)) = 2^(n I \( B' \; B \))$条消息。

如果满足打包引理的四个条件（参见（16.11）–（16.14）），那么存在一个检测POVM，可以可靠地解码Alice所传输的信息，只要编码中的消息数量不过高。 （16.11）–（16.14）中的四个条件在我们的例子中对应以下四个条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{(Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(21.61)],
  [$"Tr"{(U_(B^n)^T \( s \) Pi_(B^(' n) B^n)^(rho \, delta) U_(B^n)^(*) \( s \)) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(21.62)],
  [$"Tr"{U_(B^n)^T \( s \) Pi_(B^(' n) B^n)^(rho \, delta) U_(B^n)^(*) \( s \)}$], [$lt.eq 2^(n [H \( B' B \)_rho + c delta]) \,$], text(size: 9.2pt)[(21.63)]
)
]

#eqmulti("21.64",[$ (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) overline(rho)_(B^(' n) B^n) (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta))\
lt.eq 2^(- n [H \( B' \)_rho + H \( B \)_rho - eta \( n \, delta \) - c delta]) (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) \, $])
，其中$c$是某个正常数，$eta \( n \, delta \)$是一个函数，当$n arrow.r oo$和$delta arrow.r 0$趋于零时，该函数也趋于零。

我们现在证明（21.61）–（21.64）中的四个不等式，按照难度递增的顺序进行。条件（21.62）成立，因为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$"Tr"{(U_(B^n)^T \( s \) Pi_(B^(' n) B^n)^(rho \, delta) U_(B^n)^(*) \( s \)) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{Pi_(B^(' n) B^n)^(rho \, delta) rho_(B^(' n) B^n)}$], text(size: 9.2pt)[(21.65)],
  [$$], [$gt.eq 1 - epsilon .$], text(size: 9.2pt)[(21.66)]
)
]
。等式成立是由于迹的循环性以及$U^(*) U^T = I$。该不等式成立是通过利用典型投影算子的单位概率性质（性质 15.1.1）。由此不等式可观察到，我们选择每个消息子空间投影算子，使其恰好是应当高概率识别纠缠辅助量子码字$U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \)$的那个。

接下来我们考虑（21.63）中的条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{U_(B^n)^T \( s \) Pi_(B^(' n) B^n)^(rho \, delta) U_(B^n)^(*) \( s \)}$], [$= "Tr"{Pi_(B^(' n) B^n)^(rho \, delta)}$], text(size: 9.2pt)[(21.67)],
  [$$], [$lt.eq 2^(n [H \( B' B \)_rho + c delta]) .$], text(size: 9.2pt)[(21.68)]
)
]
 等式再次由于迹的循环性而成立，不等式则源自典型子空间的“指数级较小的基数”性质（性质 15.1.2）。

考虑（21.61）中的条件。首先，定义 $hat(P) = I - P$。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)$], [$= \( I - hat(Pi)_(B^(' n))^(rho \, delta) \) ⊗ \( I - hat(Pi)_(B^n)^(rho \, delta) \)$], text(size: 9.2pt)[(21.69)],
  [$$], [$= (I_(B^(' n)) ⊗ I_(B^n)) - \( hat(Pi)_(B^(' n))^(rho \, delta) ⊗ I_(B^n) \)$], text(size: 9.2pt)[],
  [$$], [$- \( I_(B^(' n)) ⊗ hat(Pi)_(B^n)^(rho \, delta) \) + \( hat(Pi)_(B^(' n))^(rho \, delta) ⊗ hat(Pi)_(B^n)^(rho \, delta) \)$], text(size: 9.2pt)[(21.70)],
  [$$], [$gt.eq (I_(B^(' n)) ⊗ I_(B^n)) - \( hat(Pi)_(B^(' n))^(rho \, delta) ⊗ I_(B^n) \) - \( I_(B^(' n)) ⊗ hat(Pi)_(B^n)^(rho \, delta) \) .$], text(size: 9.2pt)[(21.71)]
)
]
 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$"Tr"{\( Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) \) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], text(size: 9.2pt)[],
  [$$], [$gt.eq "Tr"{U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \)}$], text(size: 9.2pt)[],
  [$$], [$#h(2em) - "Tr"{\( hat(Pi)_(B^(' n))^(rho \, delta) ⊗ I_(B^n) \) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], text(size: 9.2pt)[],
  [$$], [$#h(2em) - "Tr"{\( I_(B^(' n)) ⊗ hat(Pi)_(B^n)^(rho \, delta) \) (U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \))}$], text(size: 9.2pt)[(21.72)],
  [$$], [$= 1 - "Tr"{hat(Pi)_(B^(' n))^(rho \, delta) rho_(B^(' n))} - "Tr"{hat(Pi)_(B^n)^(rho \, delta) rho_(B^n)}$], text(size: 9.2pt)[(21.73)],
  [$$], [$gt.eq 1 - 2 epsilon .$], text(size: 9.2pt)[(21.74)]
)
]
 第一条不等式来源于（21.69）–（21.71）的发展。第一条等式是因为 $"Tr"{U_(B^n)^T \( s \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \)} = 1$，并通过分别对 $B^n$ 和 $B^(' n)$ 进行部分迹得到（同时注意我们可以对第二个应用转置技巧）。最后一条不等式来源于典型投影算符 $Pi_(B^(' n))^(rho \, delta)$ 和 $Pi_(B^n)^(rho \, delta)$ 的单位概率特性（性质 15.1.1）。

（21.64）中的最后一个不等式证明起来最费力。我们首先需要证明期望密度算符 $overline(rho)_(B^(' n) B^n)$ 采用了（21.58）中给出的形式。为了简化推导，我们首先在不应用信道的情况下求期望，然后在推导结束时将信道作用于状态。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(rho)_(A^n B^n)$], [$= 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) U_(B^n)^T \( s \) \| phi chevron.r chevron.l phi \|_(A^n B^n) U_(B^n)^(*) \( s \)$], text(size: 9.2pt)[(21.75)],
  [$$], [$= 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) U_(B^n)^T \( s \) (∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n B^n)) (∑_(t') chevron.l Phi_(t') \|_(A^n B^n) sqrt(p \( t' \))) U_(B^n)^(*) \( s \)$], text(size: 9.2pt)[(21.76)],
  [$$], [$= 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) (∑_t sqrt(p \( t \)) (- 1)^(b_t \( s \)) (V_(B^n)^T \( \( z_t \, x_t \) \( s \) \)) \| Phi_t chevron.r_(A^n B^n))$], text(size: 9.2pt)[],
  [$$], [$(∑_(t') chevron.l Phi_(t') \|_(A^n B^n) (- 1)^(b_(t') \( s \)) (V_(B^n)^(*) \( \( z_(t') \, x_(t') \) \( s \) \)) sqrt(p \( t' \))) .$], text(size: 9.2pt)[(21.77)]
)
]
。让我们首先考虑 $t = t'$ 的情况。则（21.77）中的表达式变为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) ∑_t p \( t \) (V_(B^n)^T \( \( z_t \, x_t \) \( s \) \)) \| Phi_t chevron.r chevron.l Phi_t \|_(A^n B^n) (V_(B^n)^(*) \( \( z_t \, x_t \) \( s \) \))$], text(size: 9.2pt)[(21.78)],
  [$$], [$= ∑_t p \( t \) [1 / d_t^2 ∑_(x_t \, z_t) V_(B^n)^T \( z_t \, x_t \) \| Phi_t chevron.r chevron.l Phi_t \|_(A^n B^n) V_(B^n)^(*) \( z_t \, x_t \)]$], text(size: 9.2pt)[(21.79)],
  [$$], [$= ∑_t p \( t \) pi_(A^n)^t ⊗ pi_(B^n)^t .$], text(size: 9.2pt)[(21.80)]
)
]
。这些等式成立是因为对 $cal(S)$ 中所有元素求和意味着我们在类型类子空间上均匀地混合了最大纠缠态 $\| Phi_t chevron.r_(A^n B^n)$ ，而习题 4.7.6 告诉我们每个类型类子空间上得到的状态等于 $"Tr"_(B^n) {[Phi_t]_(A^n B^n)} ⊗ pi_(B^n)^t = pi_(A^n)^t ⊗ pi_(B^n)^t$。现在让我们考虑 $t eq.not t'$ 的情况。则（21.77）中的表达式变为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) ∑_(t' \, t eq.not t') sqrt(p \( t \) p \( t' \)) (- 1)^(b_t \( s \) + b_(t') \( s \)) ×$], text(size: 9.2pt)[],
  [$$], [$(V_(B^n)^T (\( z_t \, x_t \) \( s \))) \| Phi_t chevron.r chevron.l Phi_(t') \|_(A^n B^n) (V_(B^n)^(*) (\( z_(t') \, x_(t') \) \( s \)))$], text(size: 9.2pt)[],
  [$$], [$= ∑_(t' \, t eq.not t') frac(1, d_t^2 d_(t')^2 4) ∑_(b_t \, b_(t') \, x_t \, z_t \, x_(t') \, z_(t')) sqrt(p \( t \) p \( t' \)) (- 1)^(b_t + b_(t')) ×$], text(size: 9.2pt)[],
  [$$], [$V_(B^n)^T \( z_t \, x_t \) \| Phi_t chevron.r chevron.l Phi_(t') \|_(A^n B^n) V_(B^n)^(*) \( z_(t') \, x_(t') \)$], text(size: 9.2pt)[(21.81)],
  [$$], [$= ∑_(t' \, t eq.not t') frac(1, d_t^2 d_(t')^2) ∑_(b_t \, b_(t')) (- 1)^(b_t + b_(t')) / 4 ×$], text(size: 9.2pt)[],
  [$$], [$(∑_(x_t \, z_t \, x_(t') \, z_(t')) sqrt(p \( t \) p \( t' \)) V_(B^n)^T \( z_t \, x_t \) \| Phi_t chevron.r chevron.l Phi_(t') \|_(A^n B^n) V_(B^n)^(*) \( z_(t') \, x_(t') \))$], text(size: 9.2pt)[(21.82)],
  [$$], [$= 0 .$], text(size: 9.2pt)[(21.83)]
)
]
。由此可得 
#eqn("21.84",[$ 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) U_(B^n)^T \( s \) \| phi chevron.r chevron.l phi \|_(A^n B^n) U_(B^n)^(*) \( s \) = ∑_t p \( t \) pi_(A^n)^t ⊗ pi_(B^n)^t \, $])
。 并且通过线性，可以得到
#eqmulti("21.85",[$ 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) U_(B^n)^T \( s \) cal(N)_(A^n arrow.r B^(' n)) \( \| phi chevron.r chevron.l phi \|_(A^n B^n) \) U_(B^n)^(*) \( s \)\
= ∑_t p \( t \) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) ⊗ pi_(B^n)^t . $])


我们现在证明打包引理中（21.64）的最终条件。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) overline(rho)_(B^(' n) B^n) (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta))$], text(size: 9.2pt)[],
  [$$], [$= (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) (∑_t p \( t \) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) ⊗ pi_(B^n)^t) (Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta))$], text(size: 9.2pt)[(21.86)],
  [$$], [$= ∑_t p \( t \) (Pi_(B^(' n))^(rho \, delta) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) pi_(B^n)^t Pi_(B^n)^(rho \, delta))$], text(size: 9.2pt)[(21.87)],
  [$$], [$= ∑_t p \( t \) (Pi_(B^(' n))^(rho \, delta) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) frac(Pi_(B^n)^t, "Tr"{Pi_(B^n)^t}) Pi_(B^n)^(rho \, delta))$], text(size: 9.2pt)[(21.88)],
  [$$], [$lt.eq ∑_t p \( t \) (Pi_(B^(' n))^(rho \, delta) cal(N)_(A^n arrow.r B^(' n)) \( pi_(A^n)^t \) Pi_(B^(' n))^(rho \, delta) ⊗ 2^(- n [H \( B \)_rho - eta \( n \, delta \)]) Pi_(B^n)^(rho \, delta)) .$], text(size: 9.2pt)[(21.89)]
)
]
 第一个等号来自（21.85）。第二个等号通过简单操作得到。第三个等号是因为最大混态$pi_(B^n)^t$等于归一化的类型类投影算子$Pi_(B^n)^t$。不等号来自性质 15.3.2 以及 $Pi_(B^n)^(rho \, delta) Pi_(B^n)^t Pi_(B^n)^(rho \, delta) lt.eq Pi_(B^n)^(rho \, delta)$（典型类型投影算子的支撑总在典型投影算子的支撑中，而非典型类型的支撑与典型投影算子的交集为空）。继续，由线性性，上述最后一行等于
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$Pi_(B^(' n))^(rho \, delta) cal(N)_(A^n arrow.r B^(' n)) (∑_t p \( t \) pi_(A^n)^t) Pi_(B^(' n))^(rho \, delta) ⊗ 2^(- n [H \( B \)_rho - eta \( n \, delta \)]) Pi_(B^n)^(rho \, delta)$], text(size: 9.2pt)[],
  [$$], [$= Pi_(B^(' n))^(rho \, delta) cal(N)_(A^n arrow.r B^(' n)) \( phi_(A^n) \) Pi_(B^(' n))^(rho \, delta) ⊗ 2^(- n [H \( B \)_rho - eta \( n \, delta \)]) Pi_(B^n)^(rho \, delta)$], text(size: 9.2pt)[(21.90)],
  [$$], [$lt.eq 2^(- n [H \( B' \)_rho - c delta]) Pi_(B^(' n))^(rho \, delta) ⊗ 2^(- n [H \( B \)_rho - eta \( n \, delta \)]) Pi_(B^n)^(rho \, delta)$], text(size: 9.2pt)[(21.91)],
  [$$], [$= 2^(- n [H \( B' \)_rho + H \( B \)_rho - eta \( n \, delta \) - c delta]) Pi_(B^(' n))^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) .$], text(size: 9.2pt)[(21.92)]
)
]
 第一个等号是因为 $phi_(A^n) = ∑_t p \( t \) pi_(A^n)^t$。不等号来自典型投影算子的等分性质（性质 15.1.3）。最后的等号通过重新排列项得到。

在满足（21.61）–（21.64）中四个条件的情况下，根据推论 16.5.1（打包引理的去随机化版本），存在一个确定性编码和一个 POVM ${Lambda_(B^(' n) B^n)^m}$，只要消息集的大小 $lr(|cal(M)|)$ 足够小，就可以以任意低的最大错误概率检测传输的状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_e^(*)$], [$≡ max_m "Tr"{(I - Lambda_(B^(' n) B^n)^m) U_(B^n)^T \( s \( m \) \) rho_(B^(' n) B^n) U_(B^n)^(*) \( s \( m \) \)}$], text(size: 9.2pt)[(21.93)],
  [$$], [$lt.eq 4 (2 epsilon + 2 sqrt(2 epsilon)) + 16 dot.op 2^(- n [H \( B' \)_rho + H \( B \)_rho - eta \( n \, delta \) - c delta]) 2^(n [H \( B' B \)_rho + c delta]) lr(|cal(M)|)$], text(size: 9.2pt)[(21.94)],
  [$$], [$= 4 (2 epsilon + 2 sqrt(2 epsilon)) + 16 dot.op 2^(- n [I \( B' \; B \)_rho - eta \( n \, delta \) - 2 c delta]) lr(|cal(M)|) .$], text(size: 9.2pt)[(21.95)]
)
]
 我们可以选择消息集的大小为 $lr(|cal(M)|) = 2^(n [I \( B' \; B \) - eta \( n \, delta \) - 3 c delta])$，这样通信速率为 
#eqn("21.96",[$ 1 / n log lr(|cal(M)|) = I \( B' \; B \) - eta \( n \, delta \) - 3 c delta \, $])
，而最大错误概率的界限为 
#eqn("21.97",[$ p_e^(*) lt.eq 4 (2 epsilon + 2 sqrt(2 epsilon)) + 16 dot.op 2^(- n c delta) . $])
。设 $epsilon' ∈ \( 0 \, 1 \)$ 和 $delta' > 0$。显然，通过选择足够大的 $n$ 和足够小的 $delta$，我们可以同时得到 $4 (2 epsilon + 2 sqrt(2 epsilon)) + 16 dot.op 2^(- n c delta) lt.eq epsilon'$ 和 $eta \( n \, delta \) + 3 c delta lt.eq delta'$。因此，相对于状态 $rho_(B' B) ≡ cal(N)_(A arrow.r B') \( phi_(A B) \)$ 的量子互信息 $I \( B' \; B \)_rho$ 是纠缠辅助通信的一个可实现速率。 通过信道 $cal(N)$ 传输经典信息。为了获得定理 21.3.1 的精确表述，我们可以简单地将量子互信息重写为针对状态 $rho_(A B) ≡ cal(N)_(A' arrow.r B) (phi_(A A'))$ 的 $I \( A \; B \)_rho$。Alice 和 Bob 可以通过确定最大化量子互信息 $I \( A \; B \)_rho$ 的状态 $phi_(A A')$，并从状态 $rho_(A B)$ 生成辅助纠缠的经典编码，从而实现通信的最大速率。]




=== 21.5　逆定理



本节包含了#idxterm("纠缠辅助容量定理！反命题")纠缠辅助经典容量定理逆命题部分的证明。让我们先假设 Alice 和 Bob 正在尝试多次使用纠缠辅助信道来完成随机分发的任务（回想一下，我们在第 20.3.2 节中对经典容量定理的逆命题也采用了这种方法）。关于速率的上界 爱丽丝能够向鲍勃分发随机性的速率也可作为他们通信速率的上限，因为无噪声经典通道可以分发随机性。在这样的任务中，爱丽丝和鲍勃在某个状态 $Psi_(T_A T_B)$ 中共享纠缠。爱丽丝首先准备最大关联态 $overline(Phi)_(M M')$，如公式（20.16）所定义，并且该状态中的随机性速率为 $1 / n log lr(|cal(M)|)$。 然后，Alice 对经典系统 $M'$ 及她拥有的 $Psi_(T_A T_B)$ 的部分 $T_A$ 应用某种编码通道 $cal(E)_(M' T_A arrow.r A^n)$。生成的状态为 
#eqn("21.98",[$ theta_(M A^n T_B) ≡ cal(E)_(M' T_A arrow.r A^n) \( overline(Phi)_(M M') ⊗ Psi_(T_A T_B) \) . $])
。她通过对通道 $cal(N)_(A arrow.r B)$ 的多次使用 $cal(N)_(A^n arrow.r B^n)$ 发送她的 $A^n$ 系统，Bob 接收这些系统 $B^n$，产生状态 
#eqn("21.99",[$ omega_(M T_B B^n) ≡ cal(N)_(A^n arrow.r B^n) \( cal(E)_(M' T_A arrow.r A^n) \( overline(Phi)_(M M') ⊗ Psi_(T_A T_B) \) \) . $])
。最后，Bob 对上述状态执行某种解码通道 $cal(D)_(B^n T_B arrow.r hat(M))$，得到 
#eqn("21.100",[$ omega'_(M hat(M)) ≡ cal(D)_(B^n T_B arrow.r hat(M)) \( omega_(M T_B B^n) \) . $])
。用于随机分发的 $\( n \, [log lr(|cal(M)|)] \/ n \, epsilon \)$ 协议是这样：协议产生的实际状态 $omega'_(M hat(M))$ 在迹距离上与理想共享随机状态 $epsilon$ 相差不大：
#eqn("21.101",[$ 1 / 2 lr(bar.v.double omega'_(M hat(M)) - overline(Phi)_(M hat(M)) bar.v.double)_1 lt.eq epsilon . $])
。

我们现在展示，通道的量子互信息可以作为任何可靠的纠缠辅助随机分发协议的速率上界（满足公式（21.101）中的误差标准的协议）。考虑如下情况：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|cal(M)|)$], [$= I \( M \; hat(M) \)_(overline(Phi))$], text(size: 9.2pt)[(21.102)],
  [$$], [$lt.eq I \( M \; hat(M) \)_(omega') + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.103)],
  [$$], [$lt.eq I \( M \; B^n T_B \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.104)],
  [$$], [$= I \( T_B M \; B^n \)_omega + I \( M \; T_B \)_omega - I \( B^n \; T_B \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.105)],
  [$$], [$= I \( T_B M \; B^n \)_omega - I \( B^n \; T_B \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.106)],
  [$$], [$lt.eq I \( T_B M \; B^n \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.107)],
  [$$], [$lt.eq I \( cal(N)^(⊗ n) \) + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(21.108)],
  [$$], [$= n I \( cal(N) \) + f \( lr(|cal(M)|) \, epsilon \) .$], text(size: 9.2pt)[(21.109)]
)
]
 第一个等号是通过评估共享随机态的量子互信息 $overline(Phi)_(M hat(M))$ 得到的。第一个不等号遵循于与（20.57）（HSW定理的逆定理的第一个不等式）完全相同的原因，使用 $f \( lr(|cal(M)|) \, epsilon \) ≡ epsilon log lr(|cal(M)|) + (1 + epsilon) h_2 \( epsilon \/ [1 + epsilon] \)$。第二个不等号来自量子数据处理（定理 11.9.4）——Bob 用解码器 $cal(D)_(B^n T_B arrow.r hat(M))$ 对态 $omega_(M T_B B^n)$ 进行处理以得到态 $omega'_(M hat(M))$。第二个等号来自量子互信息的链式法则（参见习题 11.7.1）。第三个 平等是因为系统 $M$ 和 $T_B$ 处于乘积态，因此 $I \( M \; T_B \)_omega = 0$。第三个不等式是因为 $I \( B^n \; T_B \)_omega gt.eq 0$。注意到状态 $omega_(M T_B B^n) = cal(N)_(A^n arrow.r B^n) \( theta_(M A^n T_B) \)$，因此系统 $M$ 和 $T_B$ 扩展了输入到 $cal(N)^(⊗ n)$ 的 $A^n$ 系统。因此，$M T_B$ 和 $B^n$ 之间的互信息永远不会超过该信道的最大互信息，我们需要应用习题 13.4.4 的结果。最后，量子信道的互信息是加法的（定理 13.4.1），并且推论 13.4.1 意味着 $I \( cal(N)^(⊗ n) \) = n I \( cal(N) \)$。然后我们可以将上述界限重新写为如下形式：
#eqn("21.110",[$ 1 / n log lr(|cal(M)|) \( 1 - epsilon \) lt.eq I \( cal(N) \) + frac(1 + epsilon, n) h_2 \( epsilon \/ [1 + epsilon] \) . $])


因此，如果我们考虑一系列速率为 $C - delta_n = 1 / n log lr(|cal(M)|)$ 的 $\( n \, [log lr(|cal(M)|)] \/ n \, epsilon_n \)$ 纠缠辅助经典通信协议，使得 $lim_(n arrow.r oo) epsilon_n = lim_(n arrow.r oo) delta_n = 0$，那么上述界限变为 
#eqn("21.111",[$ (C - delta_n) (1 - epsilon_n) lt.eq I \( cal(N) \) + frac(1 + epsilon_n, n) h_2 \( epsilon_n \/ [1 + epsilon_n] \) . $])
。 取极限 $n arrow.r oo$ 后，就可以确定可实现的速率 $C$ 必然满足 $C lt.eq I \( cal(N) \)$。这表明了量子信道纠缠辅助经典容量的单信封上界，并完成了定理 21.3.1 的证明。



==== 21.5.1　反馈不会增加容量



纠缠辅助经典信道容量 #idxterm("纠缠辅助的经典通信（带反馈）") 公式是与香农经典信道容量公式最接近的正式类比。量子信道 $cal(N)$ 的互信息 $I \( cal(N) \)$ 是所有双分输入态上量子互信息的最优值：
#eqn("21.112",[$ I \( cal(N) \) = max_(phi.alt_(A A')) I \( A \; B \) \, $])
，并且根据定理 21.4.1，它等于该信道的纠缠辅助经典容量。经典信道 $med p_(Y \| X)$ 的互信息 $I \( p_(Y \| X) \)$ 是所有输入信道的相关输入上经典互信息的最优值：
#eqn("21.113",[$ I \( p_(Y \| X) \) = max_(X X') I \( X \; Y \) \, $])
，其中 $X X'$ 是分布为 $p_(X \, X') \( x \, x' \) = p_X \( x \) delta_(x \, x')$ 的相关随机变量。根据香农的噪声编码定理，该公式等于经典信道的经典容量。这两个公式不仅在形式上相似，而且具有重要的性质，即“ 单字母，”意思是上述公式等于容量（这对上一章的霍列沃信息通常并不成立）。

我们现在考虑纠缠辅助经典容量的另一种方式，即它是香农公式在量子世界中完全量子化推广的良好候选。虽然这可能令人惊讶，但众所周知，从接收方到发送方免费访问经典反馈信道不会增加经典信道的容量。我们将这一结果陈述如下定理。


#thmbox("定理", "21.5.1", [反馈不会增加经典容量])[经典信道$med p_(Y \| X) \( y \| x \)$的反馈容量等于该信道的互信息：
#eqn("21.114",[$ sup {C : C upright(" is achievable for ") p_(Y \| X) upright(" with feedback ")} = I \( p_(Y \| X) \) \, $])
 其中$med I \( p_(Y \| X) \)$在（21.113）中定义。 ]



#proofblock[我们首先定义 $(n \, C - delta \, epsilon)$ 经典反馈码为：其中每个码字 $x^n \( m \)$ 的符号 $x_i \( m \, Y^(i - 1) \)$ 都是消息 $m ∈ cal(M)$ 和接收端先前接收的所有值 $Y_1$， …， $Y_(i - 1)$ 的函数。解码器由解码函数 $g : cal(Y)^n arrow.r {1 \, 2 \, dots.h \, lr(|cal(M)|)}$ 组成，使得
#eqn("21.115",[$ Pr {M' eq.not M} lt.eq epsilon \, $])
 其中 $M' ≡ g \( Y^n \)$。下界LHS$≥$RHS由此而来，因为我们总能避免使用反馈信道，通过使用香农的噪声编码定理实现经典信道的互信息。上界 LHS $≤$RHS 则不那么明显，但它是从信道无记忆结构和反馈码结构推导出来的。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|cal(M)|)$], [$= H \( M \) = I \( M \; M' \) + H \( M \| M' \)$], text(size: 9.2pt)[(21.116)],
  [$$], [$lt.eq I \( M \; M' \) + 1 + epsilon log lr(|cal(M)|)$], text(size: 9.2pt)[(21.117)],
  [$$], [$lt.eq I \( M \; Y^n \) + 1 + epsilon log lr(|cal(M)|) .$], text(size: 9.2pt)[(21.118)]
)
]
 第一个等式是因为我们假设消息 $M$ 均匀分布。 第一个不等式来自Fano不等式（参见定理10.7.3）以及（21.115）中的假设，即该协议在误差$epsilon$范围内是良好的。最后一个不等式来自经典数据处理。继续，我们可以对$I \( M \; Y^n \)$进行上界估计：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( M \; Y^n \)$], [$= H \( Y^n \) - H \( Y^n \| M \) = H \( Y^n \) - ∑_(k = 1)^n H \( Y_k \| Y^(k - 1) M \)$], text(size: 9.2pt)[(21.119)],
  [$$], [$= H \( Y^n \) - ∑_(k = 1)^n H \( Y_k \| Y^(k - 1) M X_k \) = H \( Y^n \) - ∑_(k = 1)^n H \( Y_k \| X_k \)$], text(size: 9.2pt)[(21.120)],
  [$$], [$lt.eq ∑_(k = 1)^n H \( Y_k \) - H \( Y_k \| X_k \) = ∑_(k = 1)^n I \( X_k \; Y_k \)$], text(size: 9.2pt)[(21.121)],
  [$$], [$lt.eq n max_(X X') I \( X \; Y \) .$], text(size: 9.2pt)[(21.122)]
)
]
 第一个等号来自互信息的定义。第二个等号来自熵的链式法则（参见习题10.3.2）。第三个等号的成立是因为$X_k$是$Y^(k - 1)$和$M$的函数。第四个等号的成立是因为$Y_k$在给定$X_k$的条件下与$Y^(k - 1)$和$M$条件独立（$Y^(k - 1) M arrow.r X_k arrow.r Y_k$形成马尔可夫链）。第一个不等式来自熵的次可加性。第五个等号由定义得出，而最后一个不等式的成立是因为各个 总和中的互信息永远不会超过所有输入的最大值。综合所有因素，我们对经典信道反馈辅助容量的最终界限为
#eqn("21.123",[$ C - delta lt.eq I \( p_(Y \| X) \) + 1 / n + epsilon / n log lr(|cal(M)|) \, $])
，变为$C lt.eq I \( p_(Y \| X) \)$为$n arrow.r oo$和$epsilon \, delta arrow.r 0$。]


鉴于上述结果，我们可能会想，类似的结果是否也适用于纠缠辅助的经典容量。这样的结果将更有力地将纠缠辅助的经典容量确立为香农编码定理的一个良好推广。事实上，下面的定理表明，这一结果是成立的。


#thmbox("定理", "21.5.2", [量子反馈不会增加EAC容量])[ 由量子反馈通道辅助的量子通道的经典容量等于该通道的纠缠辅助经典容量：
#eqn("21.124",[$ sup {C \| C upright(" is achievable for ") cal(N) upright(" with quantum feedback")} = I \( cal(N) \) \, $])
 其中 $I \( cal(N) \)$ 在（21.112）中定义。 ]



#proofblock[我们定义对量子反馈信道的自由访问意味着存在一个连接接收方 Bob 与发送方 Alice 的任意大维度的无噪声量子信道。界 LHS $gt.eq$ RHS 是成立的，因为 Bob 可以使用量子反馈信道与 Alice 建立任意大量的纠缠。然后他们只需执行第 21.4 节中的协议即可实现纠缠辅助经典信道容量。

左边界 LHS $lt.eq$ 右边界 RHS 不那么明显，它需要与定理 21.5.1 的证明不同的证明。我们首先需要确定在量子反馈信道辅助下进行经典通信的最一般协议。图 21.4 描绘了这样的一个协议。
#fig("21.4", [三轮使用量子反馈信道进行经典通信的最通用协议。])[#image("/figures/F11209.png", width: 100%)]
 协议开始于 Alice 准备一个经典寄存器 $M$，其中含有一个要发送的均匀随机消息，该消息与某个系统 $A'_0$ 相关联。Bob 利用量子反馈信道向 Alice 发送一个量子系统 $X_0$，该系统与某个量子系统 $B'_1$ 相关联。Alice 执行编码 $cal(E)_(A'_0 X_0 arrow.r A'_1 A_1)^1$。Alice 将系统 $A_1$ 通过信道的第一次使用 $cal(N)$ 发送出去。Bob 现在应用解码信道 $cal(D)_(B_1 B'_1 arrow.r X_1 B'_2)^1$。Alice 的下一次编码发生，整个过程重复。最后 鲍勃的解码信道输出一个经典系统$M'$，其中包含鲍勃对爱丽丝传输信息的估计。在应用第$n$个信道$cal(N)_(A_n arrow.r B_n)$之后，寄存器$M B_n B'_n$的状态具有以下形式：
#eqn("21.125",[$ omega_(M B_n B'_n)^((n)) ≡ cal(N)_(A_n arrow.r B_n) \( rho_(M B'_n A_n)^((n)) \) \, $])
，其中$rho_(M B'_n A_n)^((n))$是在应用第$n$个编码信道后寄存器$M B'_n A_n$的状态。设$psi_(R^((n)) M B'_n A_n)^((n))$是$rho_(M B'_n A_n)^((n))$的一个纯化，并且设
#eqn("21.126",[$ omega_(R^((n)) M B_n B'_n)^((n)) ≡ cal(N)_(A_n arrow.r B_n) \( psi_(R^((n)) M B'_n A_n)^((n)) \) . $])


该协议是具有量子反馈的经典通信中最通用的协议。我们现在可以继续证明上界 LHS $lt.eq$ RHS。为此，我们假设随机变量 $M$ 用于模拟 Alice 的消息选择是均匀随机变量，而 Bob 在协议结束时通过测量他所有的系统 $B_n$ 和 $B'_n$ 得到一个随机变量 $M'$。对于任何 $epsilon$-良好的经典通信协议，界限 $Pr {M' eq.not M} lt.eq epsilon$ 适用。考虑以下不等式链（这些步骤基本上与（21.116）–（21.118）中的相同）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|cal(M)|)$], [$= H \( M \) = I \( M \; M' \) + H \( M \| M' \)$], text(size: 9.2pt)[(21.127)],
  [$$], [$lt.eq I \( M \; M' \) + 1 + epsilon log lr(|cal(M)|)$], text(size: 9.2pt)[(21.128)],
  [$$], [$lt.eq I \( M \; B_n B'_n \)_(omega^((n))) + 1 + epsilon log lr(|cal(M)|) \,$], text(size: 9.2pt)[(21.129)]
)
]
，其中最后的互信息是关于（21.125）中的状态。这个不等式链之所以成立，与（21.116）–（21.118）中的理由相同，最后一步是根据量子数据处理得出的。 继续，我们有
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( M \; B_n B'_n \)_(omega^((n)))$], [$= I \( M \; B_n \| B'_n \)_(omega^((n))) + I \( M \; B'_n \)_(omega^((n)))$], text(size: 9.2pt)[(21.130)],
  [$$], [$lt.eq I \( M B'_n \; B_n \)_(omega^((n))) + I \( M \; B'_n \)_(omega^((n)))$], text(size: 9.2pt)[(21.131)],
  [$$], [$lt.eq I \( R^((n)) M B'_n \; B_n \)_(omega^((n))) + I \( M \; B'_n \)_(omega^((n))) .$], text(size: 9.2pt)[(21.132)]
)
]
 第一个等式是互信息的链式法则。第一个不等式是因为$I \( M \; B_n \| B'_n \) = I \( M B'_n \; B_n \) - I \( B'_n \; B_n \) lt.eq I \( M B'_n \; B_n \)$。第二个不等式来自量子数据处理。现在，鉴于互信息$I \( R^((n)) M B'_n \; B_n \)$是关于（21.125）中的态，并且该态具有如下形式
#eqn("21.133",[$ cal(N)_(A_n arrow.r B_n) \( phi.alt_(R A_n) \) \, $])
，其中$phi.alt_(R A_n)$是某个纯态，$R$是某个未进入信道的系统（此处被标识为$R^((n)) M B'_n$），我们可以对所有此类输入进行优化，以得到
#eqn("21.134",[$ I \( R^((n)) M B'_n \; B_n \)_(omega^((n))) lt.eq I \( cal(N) \) \, $])
，其中$I \( cal(N) \)$是信道的量子互信息。这意味着
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( M \; B_n B'_n \)_(omega^((n)))$], [$lt.eq I \( cal(N) \) + I \( M \; B'_n \)_(omega^((n)))$], text(size: 9.2pt)[(21.135)],
  [$$], [$lt.eq I \( cal(N) \) + I \( M \; B_(n - 1) B'_(n - 1) \)_(omega^((n - 1))) .$], text(size: 9.2pt)[(21.136)]
)
]
，最后一个不等式来自量子数据处理（系统$B'_n$是将$n - 1$解码器应用于系统$B_(n - 1) B'_(n - 1)$的结果）。此时，我们意识到上述步骤链（21.130）–（21.136）可以 应用于$I \( M \; B_(n - 1) B'_(n - 1) \)_(omega^((n - 1)))$，因此我们迭代此序列，直到一直回到协议的开头。将所有因素综合起来，我们得到任意可实现速率$C$的以下上界，适用于经典量子反馈通信：
#eqn("21.137",[$ C - delta lt.eq I \( cal(N) \) + 1 / n + epsilon / n log lr(|cal(M)|) \, $])
，变为$C lt.eq I \( cal(N) \)$，变为$n arrow.r oo$和$epsilon \, delta arrow.r 0$。]



#thmbox("推论", "21.5.1", none)[ 具有无限量子信道的容量 纠缠和经典反馈等同于纠缠辅助 经典容量为$cal(N)$。 ]



#proofblock[这个结果成立是因为 $I \( cal(N) \)$ 是此容量的下界（仅通过避免使用经典反馈信道）。此外，$I \( cal(N) \)$ 是此容量的上界，因为纠缠和经典反馈信道可以通过量子隐形传态模拟任意大的量子反馈信道，上述定理给出了该情形的上界为 $I \( cal(N) \)$。 ]




=== 21.6　频道示例



本节展示了如何计算量子擦除信道和振幅阻尼信道的纠缠辅助经典容量，同时将量子去极化信道和去相位信道的容量留作练习。对于这三种信道（擦除、去极化和去相位），类似超密编码的策略足以实现信道容量。该策略包括爱丽丝对与鲍勃共享的纠缠比特进行局部旋转，通过噪声信道发送其中一半，然后鲍勃在贝尔基底上进行测量以确定爱丽丝发送的内容。该过程在爱丽丝和鲍勃之间引入了一个经典信道，其容量等于原量子信道的纠缠辅助容量（对于去极化、去相位和擦除信道的情况）。对于振幅阻尼 对于该信道，这种类似超密集编码的策略无法达到容量——通常情况下，Bob需要对所有信道输出进行大规模的集体测量，才能确定Alice的消息。

图 21.5 绘制了这四个信道在纠缠辅助下的容量随噪声参数变化的情况。如预期，去极化信道的表现最差，因为它是一个“最坏情况”信道——它要么传输量子态，要么将其替换为完全随机的量子态。擦除信道的容量则是一条线性下降到零的直线——这是因为接收方可以轻松确定他从信道接收到信号的比例。去相干信道最终会变成一个完全经典的信道，对于这种信道，纠缠无法将容量提高到每次使用信道超过一比特。最后，也许最有趣的曲线是幅度阻尼信道的曲线。当噪声参数小于 $1 \/ 2$ 时，该信道的容量是凸的；而当噪声参数较大时则是凹的。 当它大于 $1 \/ 2$.
#fig("21.5", [振幅阻尼信道、擦除信道、退极化信道和去相位信道的纠缠辅助经典容量，作为每个信道噪声参数的函数。])[#image("/figures/F11210.png", width: 80%)]
 时



==== 21.6.1　量子抹除通道



回想一下，量子擦除信道#idxterm("擦除信道")对输入密度算符$rho_(A')$的作用如下：
#eqn("21.138",[$ rho_(A') arrow.r (1 - epsilon) rho_B + epsilon \| e chevron.r chevron.l e \|_B \, $])
，其中$epsilon ∈ [0 \, 1]$是擦除概率，而$\| e chevron.r_B$是一个与输入状态$rho$的支撑正交的擦除状态。


#thmbox("命题", "21.6.1", none)[ 具有擦除概率 $epsilon$ 的量子擦除信道的纠缠辅助经典信道容量等于 $2 (1 - epsilon) log d_A$，其中 $d_A$ 是输入系统的维度。 ]



#proofblock[要确定该信道的纠缠辅助经典容量，我们需要计算其互信息。因此，考虑通过信道发送一个双分量状态$phi.alt_(A A')$的一部分会产生输出
#eqn("21.139",[$ sigma_(A B) ≡ (1 - epsilon) phi.alt_(A B) + epsilon phi.alt_A ⊗ \| e chevron.r chevron.l e \|_B . $])
。我们现在可以尝试计算并优化量子互信息$I \( A \; B \)_sigma$。然而，注意到 Bob 可以对他的状态应用以下同构映射$U_(B arrow.r B X)$：
#eqn("21.140",[$ U_(B arrow.r B X) ≡ Pi_B ⊗ \| 0 chevron.r_X + \| e chevron.r chevron.l e \|_B ⊗ \| 1 chevron.r_X \, $])
，其中$Pi_B$是输入状态支撑的投影算子（对于量子比特，它就是$\| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \|$）。应用这个同构映射得到的状态为$sigma_(A B X)$，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(A B X)$], [$≡ U_(B arrow.r B X) sigma_(A B) U_(B arrow.r B X)^dagger$], text(size: 9.2pt)[(21.141)],
  [$$], [$= (1 - epsilon) phi.alt_(A B) ⊗ \| 0 chevron.r chevron.l 0 \|_X + epsilon phi.alt_A ⊗ \| e chevron.r chevron.l e \|_B ⊗ \| 1 chevron.r chevron.l 1 \|_X .$], text(size: 9.2pt)[(21.142)]
)
]
。量子互信息$I \( A \; B X \)_sigma$等于$I \( A \; B \)_sigma$，因为在同构映射下熵不变$U_(B arrow.r B X)$。现在我们计算$I \( A \; B X \)_sigma$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B X \)_sigma$], [$= H \( A \)_sigma + H \( B X \)_sigma - H \( A B X \)_sigma$], text(size: 9.2pt)[(21.143)],
  [$$], [$= H \( A \)_phi.alt + H \( B \| X \)_sigma - H \( A B \| X \)_sigma$], text(size: 9.2pt)[(21.144)],
  [$$], [$= H \( A \)_phi.alt + (1 - epsilon) [H \( B \)_phi.alt - H \( A B \)_phi.alt]$], text(size: 9.2pt)[],
  [$$], [$+ epsilon [H \( B \)_(\| e chevron.r chevron.l e \|) - H \( A B \)_(phi.alt_A ⊗ \| e chevron.r chevron.l e \|)]$], text(size: 9.2pt)[(21.145)],
  [$$], [$= H \( A \)_phi.alt + (1 - epsilon) H \( B \)_phi.alt - epsilon [H \( A \)_phi.alt + H \( B \)_(\| e chevron.r)]$], text(size: 9.2pt)[(21.146)],
  [$$], [$= (1 - epsilon) [H \( A \)_phi.alt + H \( B \)_phi.alt]$], text(size: 9.2pt)[(21.147)],
  [$$], [$= 2 (1 - epsilon) H \( A \)_phi.alt$], text(size: 9.2pt)[(21.148)],
  [$$], [$lt.eq 2 (1 - epsilon) log d_A .$], text(size: 9.2pt)[(21.149)]
)
]
。第一个等号根据量子互信息的定义成立。 第二个等式是由 $phi.alt_A = "Tr"_(B X) {sigma_(A B X)}$、熵的链式法则，以及在两边消去 $H \( X \)$ 得到的。第三个等式成立是因为 $X$ 寄存器是一个经典寄存器，指示是否发生擦除。第四个等式成立是因为 $H \( A B \)_phi.alt = 0$、$H \( B \)_(\| e chevron.r chevron.l e \|) = 0$ 和 $H \( A B \)_(phi.alt_A ⊗ \| e chevron.r chevron.l e \|) = H \( A \)_phi.alt + H \( B \)_(\| e chevron.r chevron.l e \|)$。第五个等式再次成立是因为 $H \( B \)_(\| e chevron.r chevron.l e \|) = 0$ 并通过合并项得到。最后的等式成立是因为 $H \( A \)_phi.alt = H \( B \)_phi.alt$（$phi.alt_(A B)$ 是一个纯双体态）。最后的不等式成立是因为系统 $A$ 上状态的熵从不大于 $A$ 维数的对数。我们可以得出结论，最大纠缠态 $Phi_(A A')$ 达到了量子擦除信道的纠缠辅助经典容量，因为 $H \( A \)_Phi = log d_A$。]


实现量子擦除信道的纠缠辅助经典容量的策略很直接。Alice 和 Bob 只需在所有信道使用上采用超密编码策略（这意味着 Bob 使用他持有的纠缠对每个信道输出进行测量——不需要对所有信道输出进行大规模的集体测量）。在相当一部分 $1 - epsilon$ 时间内，这一策略有效，Alice 可以向 Bob 传送 $2 log d_A$ 比特。在另一部分 $epsilon$ 时间内，所有信息都丢失到环境中。为了使该策略有效，Alice 和 Bob 需要利用从 Bob 到 Alice 的反馈信道，以便 Bob 可以报告哪些信息传送成功，哪些没有，但推论 21.5.1 表明这种反馈不能提高容量。 因此，他们能够实现的通信速率等于容量 $2 (1 - epsilon) log d_A$。



==== 21.6.2　振幅阻尼通道



我们现在计算振幅阻尼信道的纠缠辅助经典容量#idxterm("振幅阻尼信道")$cal(N)_("AD")$。回想一下，该信道对输入量子比特处于状态$rho$时的作用如下
#eqn("21.150",[$ cal(N)_("AD") \( rho \) = A_0 rho A_0^dagger + A_1 rho A_1^dagger \, $])
：其中，对于$gamma ∈ [0 \, 1]$，
#eqn("21.151",[$ A_0 ≡ \| 0 chevron.r chevron.l 0 \| + sqrt(1 - gamma) \| 1 chevron.r chevron.l 1 \| \, A_1 ≡ sqrt(gamma) \| 0 chevron.r chevron.l 1 \| . $])



#thmbox("命题", "21.6.2", none)[ 具有阻尼参数 $gamma ∈ [0 \, 1]$ 的幅度阻尼信道的纠缠辅助经典容量等于 
#eqn("21.152",[$ I \( cal(N)_("AD") \) = max_(p ∈ [0 \, 1]) h_2 \( p \) + h_2 \( (1 - gamma) p \) - h_2 \( gamma p \) \, $])
 其中 $h_2 \( x \) ≡ - x log x - \( 1 - x \) log \( 1 - x \)$ 是二元熵函数。 ]



#proofblock[假设输入量子比特密度算符 $rho$ 在计算基中的矩阵表示为 
#eqn("21.153",[$ rho = mat(delim: "[", 1 - p, eta^(*); eta, p) . $])
。可以很容易地验证，Bob 的密度算符具有如下矩阵表示：
#eqn("21.154",[$ cal(N)_("AD") \( rho \) = mat(delim: "[", 1 - (1 - gamma) p, sqrt(1 - gamma) eta^(*); sqrt(1 - gamma) eta, (1 - gamma) p) \, $])
，并且通过计算元素 $"Tr"{ A_i rho A_j^dagger } \| i chevron.r chevron.l j \|$，我们可以得到 Eve 的密度算符的矩阵表示：
#eqn("21.155",[$ cal(N)_("AD")^c \( rho \) = mat(delim: "[", 1 - gamma p, sqrt(gamma) eta^(*); sqrt(gamma) eta, gamma p) \, $])
，其中 $cal(N)_("AD")^c$ 是 Eve 的互补信道。通过比较（21.154）和（21.155），我们可以看到，传递给 Eve 的信道是带阻尼参数 $1 - gamma$ 的振幅阻尼信道。$cal(N)_("AD")$ 的纠缠辅助经典容量等于其互信息：
#eqn("21.156",[$ I \( cal(N)_("AD") \) = max_(phi.alt_(A A')) I \( A \; B \)_sigma \, $])
，其中 $phi.alt_(A A')$ 是某个纯双体输入态，并且 $sigma_(A B) = cal(N)_("AD") \( phi.alt_(A A') \)$。我们需要确定最大化上述公式的输入密度算符，作为 $gamma$ 的函数。 目前，优化依赖于三个参数：$p$、$"Re"{eta}$和$"Im"{eta}$。我们可以证明，只考虑在$p$上优化并结合$eta = 0$是足够的。（21.156）中的公式也具有以下形式：
#eqn("21.157",[$ I \( cal(N)_("AD") \) = max_rho [H \( rho \) + H \( cal(N)_("AD") \( rho \) \) - H \( cal(N)_("AD")^c \( rho \) \)] \, $])
，因为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_sigma$], [$= H \( A \)_phi.alt + H \( B \)_sigma - H \( A B \)_sigma$], text(size: 9.2pt)[(21.158)],
  [$$], [$= H \( A' \)_phi.alt + H \( cal(N)_("AD") \( rho \) \) - H \( E \)_sigma$], text(size: 9.2pt)[(21.159)],
  [$$], [$= H \( rho \) + H \( cal(N)_("AD") \( rho \) \) - H \( cal(N)_("AD")^c \( rho \) \)$], text(size: 9.2pt)[(21.160)],
  [$$], [$≡ I_("mut") \( rho \, cal(N)_("AD") \) .$], text(size: 9.2pt)[(21.161)]
)
]
（21.157）中的三个熵仅依赖于（21.153）–（21.155）中三个密度算符的特征值，分别如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / 2 (1 plus.minus sqrt(\( 1 - 2 p \)^2 + 4 lr(|eta|)^2)) \,$], text(size: 9.2pt)[(21.162)],
  [$$], [$1 / 2 (1 plus.minus sqrt((1 - 2 (1 - gamma) p)^2 + 4 lr(|eta|)^2 (1 - gamma))) \,$], text(size: 9.2pt)[(21.163)],
  [$$], [$1 / 2 (1 plus.minus sqrt((1 - 2 gamma p)^2 + 4 lr(|eta|)^2 gamma)) .$], text(size: 9.2pt)[(21.164)]
)
]
。上述特征值的顺序为 Alice、Bob 和 Eve。所有上述特征值形式相似，并且它们对$eta$的依赖仅通过其幅度。因此，只需考虑$eta ∈ bb(R)$（这消除了一个参数）。接下来，如果我们翻转$eta$的符号，特征值不会发生变化（这等于将原始状态$rho$旋转） $Z$，到 $Z rho Z$），因此互信息变化不大：
#eqn("21.165",[$ I_("mut") \( rho \, cal(N)_("AD") \) = I_("mut") \( Z rho Z \, cal(N)_("AD") \) . $])
 根据上述关系及输入密度算符中量子互信息的凹性（定理11702⟧定理 13.4.2），以下不等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I_("mut") \( rho \, cal(N)_("AD") \)$], [$= 1 / 2 [I_("mut") \( rho \, cal(N)_("AD") \) + I_("mut") \( Z rho Z \, cal(N)_("AD") \)]$], text(size: 9.2pt)[(21.166)],
  [$$], [$lt.eq I_("mut") \( (rho + Z rho Z) \/ 2 \, cal(N)_("AD") \)$], text(size: 9.2pt)[(21.167)],
  [$$], [$= I_("mut") \( overline(Delta) \( rho \) \, cal(N)_("AD") \) \,$], text(size: 9.2pt)[(21.168)]
)
]
，其中 $overline(Delta)$ 是计算基中的完全去相位通道。这表明在优化量子互信息时，考虑对角密度算符$rho$即可。因此，（21.162）–（21.164）中的特征值分别变为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [${p \, 1 - p} \,$], text(size: 9.2pt)[(21.169)],
  [$$], [${(1 - gamma) p \, 1 - (1 - gamma) p} \,$], text(size: 9.2pt)[(21.170)],
  [$$], [${gamma p \, 1 - gamma p} \,$], text(size: 9.2pt)[(21.171)]
)
]
，给出了命题陈述中的最终表达式。]



#exer("21.6.1")[ 考虑二态量子比特 #idxterm("去极化信道")去极化信道：$rho arrow.r \( 1 - p \) rho + p pi$。证明其 辅助纠缠的经典容量等于
#eqn("21.172",[$ 2 + (1 - 3 p \/ 4) log \( 1 - 3 p \/ 4 \) + (3 p \/ 4) log \( p \/ 4 \) . $])


]



#exer("21.6.2")[ 考虑#idxterm("相位消相干信道")去相干信道：$rho arrow.r (1 - p \/ 2) rho + \( p \/ 2 \) Z rho Z$。 证明它的纠缠辅助经典容量等于$2 - h_2 \( p \/ 2 \)$，其中$p$是去相干参数。 ]




=== 21.7　结论语



共享纠缠具有简化量子香农理论的理想特性。纠缠辅助容量定理是量子香农理论中已知的最强结果之一，因为它表明一个信道的量子互信息等于其纠缠辅助容量。该信道函数在输入态上是凹的，并且输入态的集合是凸的，这意味着找到局部最大值等同于找到全局最大值。逆定理和信道互信息的可加性表明无需对公式进行正则化。此外，量子反馈不会提高这一容量，就像在香农的经典设置中一样。从这些意义上说，纠缠辅助的经典容量是 香农容量公式在量子环境下的最自然推广。

容量定理的直接编码部分利用了一种类似于超密编码的策略——实际上，这种技术是在多个共享纠缠态的类型类子空间中执行超密编码。如果初始共享态是最大纠缠态，这种策略	_等价于_超密编码。我们在本章概述的特定协议具有一个吸引人的特点，即我们可以很容易地使其相干化，类似于相干密编码是超密编码协议的相干版本。我们在下一章采用这种方法，并展示可以使用此技术生成大量其他协议，最终导向量子容量定理直接编码部分的证明。

本章介绍了对某些具有实际意义的信道进行纠缠辅助经典容量计算的方法：去极化信道、去相位信道、振幅阻尼信道和擦除信道。每种信道都有一个单一参数来控制其噪声程度，而每种情况下的容量都是该参数的直接函数。人们也可以进行类似类型的分析来确定任何信道的纠缠辅助容量，尽管通常需要使用凸优化的技术。

不幸的是，从此以后，量子香农理论只会变得更加复杂。#footnote[我们也可以将这种“不幸”的情况视为进行量子香农理论开放性研究的幸运。] 对于我们将要研究的其他容量定理，例如私有经典容量或量子容量，我们目前所掌握的最佳表达式仅在对公式进行正规化后才有效。在某些情况下，这些公式可以完全描述信道在这些特定操作任务下的能力，但在一般情况下，这些公式并不是特别有用。量子香农理论未来研究的一个重要目标是改进这些公式，希望我们能够进一步推进我们的研究 对实现与这些其他能力问题相对应的信息处理任务的最佳策略的理解。



=== 21.8　历史与延伸阅读



Adami 和 Cerf（1997）认为量子信道的互信息将在量子香农理论中起重要作用，并且他们证明了其几个最重要的性质。Bennett 等人（1999）；Bennett 等人（2002）后来展示了信道的量子互信息在操作上可解释为其纠缠辅助经典容量。我们对纠缠辅助经典容量定理直接部分的证明与 Hsieh 等人（2008a）Hsieh、Devetak 和 Winter（）中的证明相同。我们利用这种方法是因为它能够导出下一章的所有结果，这意味着该协议足以生成量子香农理论中已知的所有协议（私人经典通信除外）。Giovannetti 和 Fazio（2005） 确定了振幅阻尼信道的多个容量，Wolf 和 P'erez-Garc{}a（2007） 对此进行了进一步观察。Bowen（2004）证明，在无界量子反馈辅助下，信道的经典容量等于其纠缠辅助的经典容量。

对于纠缠辅助通信容量，也有关于强反定理和二阶特征的研究（关于这些术语的讨论见第 20.7 节）。Bennett 等人（2014）证明了#idxterm("量子逆香农定理")量子逆香农定理，该定理量化了在发送者和接收者之间共享无限纠缠的情况下，模拟量子信道所需的经典通信速率。Berta 等人（2011）提供了量子逆香农定理的另一种证明。通过模拟论证，#idxterm("量子逆香农定理")量子逆香农定理意味着纠缠辅助容量的强反定理（Bennett 等人, 2014）。Gupta 和 Wilde（2015）通过利用 Rényi 熵给出了强反定理的直接证明。Cooney 等人（2016）后来表明，同样的强反定界仍然成立于 量子反馈通道的存在，强化了Bowen（2004）的结果。Datta等人（2016）建立了一个关于纠缠辅助经典通信的二阶可实现性结果，并利用Matthews和Wehner（2014）的先前结果证明，对于某些通道这一表征是紧的。
