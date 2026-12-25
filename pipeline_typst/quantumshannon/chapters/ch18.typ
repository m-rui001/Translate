#import "../template.typ": *
== 第 18 章　舒马赫压缩

在经典信息论中，基本任务之一是信息的压缩。假设可以多次使用无噪声经典信道，那么发送方和接收方能利用这一资源进行压缩数据传输的最佳方式是什么？香农的压缩定理表明，在独立同分布（i.i.d.）的情况下，香农熵是压缩速率的基本极限（回顾第 14.4 节的发展）。也就是说，如果以高于香农熵的速率进行压缩，那么在渐近极限下可以完美恢复压缩数据，否则则无法做到。#footnote[从技术上讲，我们并没有证明香农数据压缩定理的逆定理，但本章的逆定理已经足够] 香农的经典定理也是如此。这个定理确立了熵在香农信息论中的重要作用。

在量子世界中，很有可能有一天发送者和接收者可以使用许多无噪声量子信道，#footnote[我们希望如此！如果哪天出现可行的、相干的容错量子计算机，它们将有望从量子压缩协议中受益。] 发送者可以利用这一资源传输压缩的量子信息。但这在量子环境下到底意味着什么呢？量子信息源的一个简单模型#idxterm("量子信息源")是一个量子态的集合${p_X \( x \) \, \| psi_x chevron.r}$；也就是说，源以概率$p_X \( x \)$输出状态$\| psi_x chevron.r$，而这些状态${\| psi_x chevron.r}$不一定要组成一个正交归一基。暂且假设同时可以获得经典数据$x$，尽管在实际中这可能并不一定成立。 压缩这个量子信息源的一种天真策略是忽略出来的量子态，而处理经典数据，并利用第 14.4 节的香农压缩协议。也就是说，发送方以等于香农熵 $H \( X \)$ 的速率压缩从量子信息源发出的序列 $x^n$，通过无噪声量子信道发送压缩的经典比特，接收方在其端重现经典序列 $x^n$，最后重构对应于经典序列 $med x^n$ 的量子态序列 $\| psi_(x^n) chevron.r$。

上述策略肯定会有效，但它没有利用无噪声量子信道是量子的这一事实！显然，无噪声量子信道在实际中会非常昂贵，而上述策略在这方面是浪费的，因为它本可以仅利用经典信道（无法保持叠加态的信道）来实现相同的目标。Schumacher 压缩是一种策略，它有效利用无噪声量子信道将量子信息源压缩到等于量子熵的速率。从实际角度来看，这有很大的好处——回想习题 11.9.3，如果集合中的态是非正交的，则量子信息源的量子熵严格低于该信息源的 Shannon 熵。为了执行 对于该协议，发送方和接收方只需要知道源的密度算符 $rho ≡ ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|$。此外，舒马赫压缩在以下意义上被证明是最优的：任何以低于量子熵的速率压缩上述形式的量子信息源的协议，在渐近极限下都不可能具有消失的误差。

舒马赫压缩因此给出了量子熵的操作性解释#idxterm("冯·诺依曼熵！操作性解释")，将其视为量子数据压缩速率的基本极限。此外，它在信息理论意义上为“量子比特”一词奠定了坚实的基础，作为衡量量子信息源中“包含的”量子信息量的标准。

本章开始时，我们首先提供与量子数据压缩对应的一般信息处理任务的详细说明。然后，我们证明量子熵是可实现的压缩率，并接着展示它是最优的（这两个部分分别是量子数据压缩的直接编码定理和逆定理）。我们通过详细说明一个具体的例子，说明在量子数据压缩中可以获得多少节省。本章的最后一节以更一般形式的舒马赫压缩介绍为结尾。



=== 18.1　信息处理任务



我们首先讨论任何量子压缩协议试图完成的一般任务。三个参数 $n$、$R$ 和 $epsilon$，分别对应原始量子数据序列的长度、速率和误差，描述了任何此类协议。一个 $(n \, R \, epsilon)$ 量子压缩编码由四个步骤组成：状态准备、编码、传输和解码。图 18.1 描绘了量子压缩的一般协议。
#fig("18.1", [量子压缩的最一般协议。Alice 从某个量子信息源的输出开始，该源的密度算符在某个系统上是 $rho^(⊗ n)$ $A^n$。不可访问的参考系统保存该密度算符的纯化。她执行某个 CPTP 编码映射 $cal(E)$，通过 $n R$ 次无噪声量子比特信道发送压缩的量子比特，Bob 执行某个 CPTP 解码映射 $cal(D)$ 来解压量子比特。如果初态和最终态在渐近极限下不可区分 $n arrow.r oo$，该方案即为成功。])[#image("/figures/F10155.svg", width: 90%)]


#strong[状态准备。] 量子信息源根据集合 ${p_X \( x \) \, \| psi_x chevron.r}$ 输出一系列量子态 $\| psi_(x^n) chevron.r_(A^n)$，其中 
#eqn("18.1",[$ \| psi_(x^n) chevron.r_(A^n) ≡ \|psi_(x_1)⟩_(A_1) ⊗ dots.h.c ⊗ \|psi_(x_n)⟩_(A_n) . $])
。 从对经典序列 $x^n$ 一无所知的人的角度来看，密度算符等于张量幂态 $rho^(⊗ n)$，其中 
#eqn("18.2",[$ rho ≡ ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| . $])
。 此外，我们可以考虑上述密度算符的纯化。也就是说，一个相关的图景是想象量子信息源产生形式为 
#eqn("18.3",[$ \| phi_rho chevron.r_(R A) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_R \| psi_x chevron.r_A \, $])
 的态，其中 $R$ 是一个不可访问参考系统的标记（不要与速率 $R$ 混淆！）。产生的 i.i.d. 态为 $\( \| phi_rho chevron.r_(R A) \)^(⊗ n)$。

#strong[编码。] 爱丽丝根据某个压缩通道 $cal(E)_(A^n arrow.r W)$ 对系统 $A^n$ 进行编码，其中 $W$ 是大小为 $2^(n R)$ 的量子系统。回想一下 $R$ 是压缩率：
#eqn("18.4",[$ R = 1 / n log dim \( cal(H)_W \) . $])


#strong[传输。] 爱丽丝使用 $n R$ 无噪声量子比特信道将系统 $W$ 传输给鲍勃。

#strong[解码。]鲍勃通过解压通道向系统发送$W$$cal(D)_(W arrow.r hat(A)^n)$。

如果压缩状态和解压缩状态在归一化迹距离上与原始状态$\( \| phi_rho chevron.r_(R A) \)^(⊗ n)$
#eqn("18.5",[$ 1 / 2 lr(bar.v.double (phi_(R A)^rho)^(⊗ n) - \( cal(D)_(W arrow.r hat(A)^n) compose cal(E)_(A^n arrow.r W) \) \( (phi_(R A)^rho)^(⊗ n) \) bar.v.double)_1 lt.eq epsilon . $])
接近$epsilon$，则该协议具有$epsilon ∈ [0 \, 1]$错误。 如果存在一个$(n \, R + delta \, epsilon)$量子压缩码对于所有$delta > 0 \, epsilon ∈ \( 0 \, 1 \)$以及足够大的$n$可用，我们称量子压缩率$R$是_可实现的_。 $rho$的_量子数据压缩极限_等于所有可实现量子压缩率的下确界。


#exer("18.1.1")[ 为该表演提供备选评价 舒马赫压缩的平均集合迹距为
#eqn("18.6",[$ 1 / 2 ∑_(x^n) p_(X^n) \( x^n \) lr(bar.v.double psi_(x^n) - \( cal(D)_(W arrow.r hat(A)^n) compose cal(E)_(A^n arrow.r W) \) \( psi_(x^n) \) bar.v.double)_1 . $])
 证明一个满足（18.5）条件的量子压缩协议 平均系综迹距离不大于 $epsilon$。 （提示：考虑使用迹距相对于 量子信道，并以特定信道作用于参考系统。） ]




=== 18.2　量子数据压缩定理



舒马赫的压缩定理确立了量子熵作为量子数据压缩的基本极限。


#thmbox("定理", "18.2.1", [量子数据压缩])[ 假设 $rho_A$ 是对应于量子信息源的密度算符。则量子熵 $H \( A \)_rho$ 等于 $rho$ 的量子数据压缩极限。 ]




==== 18.2.1　直接编码定理



舒马赫的压缩协议表明，量子熵 $H \( A \)_rho$ 是量子数据压缩的可实现速率。它与第 14.4 节的香农压缩协议非常相似，但在量子环境下有一些必要的细微差别。编码的基本步骤是执行典型子空间测量和将典型子空间压缩的幺正映射。解码器随后执行该幺正映射的逆操作以解压状态。如果典型子空间测量成功地投影到典型子空间上，协议就是成功的，否则则失败。就像在经典情况下，大数定律保证在渐近极限下协议是成功的，正如 $n arrow.r oo$ 所示。图 18.2 提供了一个说明。 该协议，我们现在提供一个严格的论证。
#fig("18.2", [舒马赫的压缩协议。爱丽丝开始拥有多个量子信息源输出的副本。她对对应于状态$rho$的典型子空间进行测量，然后将典型子空间压缩为维度为$2^(n [H \( rho \) + delta])$的空间，对应于$n [H \( rho \) + delta]$个量子比特。她通过无噪声量子比特信道的$n [H \( rho \) + delta]$次使用传输这些压缩的量子比特。鲍勃执行这一同构的逆操作以解压量子比特。由于典型子空间的性质，该协议在渐近极限下是成功的。])[#image("/figures/F10156.svg", width: 90%)]


爱丽丝开始时拥有 $n$ 份状态 $(phi_(R A)^rho)^(⊗ n)$。假设 $rho$ 的谱分解如下：
#eqn("18.7",[$ rho = ∑_z p_Z \( z \) \| z chevron.r chevron.l z \| \, $])
，其中 $p_Z \( z \)$ 是某个概率分布，${\| z chevron.r}$ 是某个正交归一基。她的第一步是对 $A^n$ 的典型子空间进行典型子空间测量，其中典型投影是相对于密度算符 $rho$ 的。回想第 14.4 节香农压缩协议中，我们利用了一个一一对应函数 $f$，它将典型序列集合映射到一组二进制序列 ${0 \, 1}^(n [H \( rho \) + delta])$。现在，我们可以构造一个线性映射 $U_f$，这是这个经典函数 $med f$ 的相干版本。它仅仅将正交归一基 ${ \| z^n chevron.r_(A^n) }$ 映射到基 ${ \|f \( z^n \)⟩_W }$：
#eqn("18.8",[$ U_f ≡ ∑_(z^n ∈ T_delta^(Z^n)) \|f \( z^n \)⟩_W chevron.l z^n \|_(A^n) \, $])
，其中 $Z$ 是与分布 $p_Z \( z \)$ 对应的随机变量。 以便 $T_delta^(Z^n)$ 是它的典型集合。上述算符的逆是一个等距变换，因为输入空间 span${\| z^n chevron.r_(A^n) : z^n ∈ T_delta^(Z^n)}$ 是一个大小至多为 $2^(n [H \( rho \) + delta])$ 的子空间（回忆性质 15.1.2）嵌入在一个大小为 $[dim \( cal(H)_A \)]^n$ 的更大空间中，且输出空间大小至多为 $2^(n [H \( rho \) + delta])$。因此，她的下一步是执行基于典型子空间测量成功的条件下的压缩。我们可以将编码写成单个量子通道如下：
#eqn("18.9",[$ cal(E)_(A^n arrow.r W) \( X_(A^n) \) ≡ U_f Pi_(A^n)^delta X_(A^n) Pi_(A^n)^delta U_f^dagger + "Tr"{ \( I_(A^n) - Pi_(A^n)^delta \) X_(A^n) } sigma_W \, $])
，其中 $X_(A^n) ∈ cal(L) \( cal(H)_(A^n) \)$ 和 $sigma_W$ 是支持在 $"span"{ \|f \( z^n \)⟩_W : z^n ∈ T_delta^(Z^n) }$ 中的任意密度算符。然后，Alice 将 $W$ 系统的 $cal(E)_(A^n arrow.r W) \( (phi_(R A)^rho)^(⊗ n) \)$（已压缩的量子比特）通过 $n [H \( rho \) + delta]$ 次无噪声量子比特信道发送出去。

鲍勃的解码 $cal(D)_(W arrow.r A^n)$ 本质上执行线性映射 $U_f$ 的逆运算，其实现为以下量子通道：
#eqn("18.10",[$ cal(D)_(W arrow.r A^n) \( Y_W \) ≡ U_f^dagger Y_W U_f + "Tr"{ \( I - U_f U_f^dagger \) Y_W } tau_(A^n) \, $])
，其中 $Y_W ∈ cal(L) \( cal(H)_W \)$ 和 $tau_(A^n) ∈ cal(D) \( cal(H)_(A^n) \)$。

我们现在可以分析该协议在（18.5）中的性能标准下的表现。考虑到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(cal(D)_(W arrow.r A^n) compose cal(E)_(A^n arrow.r W)) \( (phi_(R A)^rho)^(⊗ n) \)$], text(size: 9.2pt)[],
  [$$], [$= cal(D)_(W arrow.r A^n) (U_f Pi_(A^n)^delta (phi_(R A)^rho)^(⊗ n) Pi_(A^n)^delta U_f^dagger + "Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } ⊗ sigma_W)$], text(size: 9.2pt)[(18.11)],
  [$$], [$= cal(D)_(W arrow.r A^n) (U_f Pi_(A^n)^delta (phi_(R A)^rho)^(⊗ n) Pi_(A^n)^delta U_f^dagger)$], text(size: 9.2pt)[],
  [$$], [$+ cal(D)_(W arrow.r A^n) ("Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } ⊗ sigma_W)$], text(size: 9.2pt)[(18.12)],
  [$$], [$= Pi_(A^n)^delta (phi_(R A)^rho)^(⊗ n) Pi_(A^n)^delta + "Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } ⊗ cal(D)_(W arrow.r A^n) \( sigma_W \) .$], text(size: 9.2pt)[(18.13)]
)
]
 然后
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lr(bar.v.double (phi_(R A)^rho)^(⊗ n) - (cal(D)_(W arrow.r A^n) compose cal(E)_(A^n arrow.r W)) \( (phi_(R A)^rho)^(⊗ n) \) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$lt.eq lr(bar.v.double (phi_(R A)^rho)^(⊗ n) - Pi_(A^n)^delta (phi_(R A)^rho)^(⊗ n) Pi_(A^n)^delta bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$+ lr(bar.v.double "Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } ⊗ cal(D)_(W arrow.r A^n) \( sigma_W \) bar.v.double)_1$], text(size: 9.2pt)[(18.14)],
  [$$], [$lt.eq 2 sqrt(epsilon) + epsilon .$], text(size: 9.2pt)[(18.15)]
)
]
 第一个不等式来源于三角不等式。第二个不等式来源于典型子空间的第一个性质：
#eqn("18.16",[$ "Tr"{Pi_(A^n)^delta (phi_(R A)^rho)^(⊗ n)} = "Tr"{Pi_(A^n)^delta rho^(⊗ n)} gt.eq 1 - epsilon \, $])
 温和算子引理（引理 9.4.2），以及事实 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lr(bar.v.double "Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } ⊗ cal(D)_(W arrow.r A^n) \( sigma_W \) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double "Tr"_(A^n) { \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } bar.v.double)_1 lr(bar.v.double cal(D)_(W arrow.r A^n) \( sigma_W \) bar.v.double)_1$], text(size: 9.2pt)[(18.17)],
  [$$], [$lt.eq "Tr"{ \( I_(A^n) - Pi_(A^n)^delta \) (phi_(R A)^rho)^(⊗ n) } lt.eq epsilon .$], text(size: 9.2pt)[(18.18)]
)
]


我们注意到，对于（18.9）中的典型子空间测量，重要的是要将其（如所示）实现为非破坏性的量子测量。也就是说，这个测量唯一应该获取的信息是状态是否典型。否则，对量子信息的扰动会太大，协议在压缩的预期任务上就会失败。原则上，对如此多的量子比特进行如此精准的控制是可能的，但在实践中实现起来相当艰巨！



==== 18.2.2　逆定理



我们现在通过考虑满足（18.5）中成功标准的最一般压缩协议来证明量子数据压缩的逆定理，并展示这样一系列误差趋近于零的协议，其压缩率应高于源的量子熵。Alice希望压缩一个作用于希尔伯特空间$A^n$的状态$rho^(⊗ n)$。该状态的一个纯化状态$phi.alt_(R^n A^n) ≡ (phi_(R A)^rho)^(⊗ n)$表示联合系统$med A^n$和$R^n$的状态，其中$R^n$为纯化系统（再次强调，我们不应将参考系统$R^n$与速率$R$混淆）。如果她能够压缩任何$med A^n$上的系统并忠实恢复，那么她也应该能够对该状态的纯化进行相同操作。$(n \, R + delta \, epsilon)$压缩编码具有 它具有在仅有误差$epsilon$的情况下以速率$R + delta ≡ [log dim \( cal(H)_W \)] \/ n$压缩的特性。量子数据处理是
#eqn("18.19",[$ A^n accent(cal(E)_(A^n arrow.r W), ⃯) W accent(cal(D)_(W arrow.r hat(A)^n), ⃯) hat(A)^n $])
，并且对于误差为$epsilon$的量子压缩协议，以下不等式成立：
#eqn("18.20",[$ 1 / 2 lr(bar.v.double omega_(R^n hat(A)^n) - (phi_(R A)^rho)^(⊗ n) bar.v.double)_1 lt.eq epsilon \, $])
，其中
#eqn("18.21",[$ omega_(R^n hat(A)^n) ≡ cal(D)_(W arrow.r hat(A)^n) \( cal(E)_(A^n arrow.r W) \( (phi_(R A)^rho)^(⊗ n) \) \) . $])
。令$tau_(R^n W) ≡ cal(E)_(A^n arrow.r W) \( (phi_(R A)^rho)^(⊗ n) \)$。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$2 log dim \( cal(H)_W \)$], [$gt.eq I \( W \; R^n \)_tau$], text(size: 9.2pt)[(18.22)],
  [$$], [$gt.eq I \( hat(A)^n \; R^n \)_omega$], text(size: 9.2pt)[(18.23)],
  [$$], [$gt.eq I \( A^n \; R^n \)_(phi^(⊗ n)) - f \( n \, epsilon \)$], text(size: 9.2pt)[(18.24)],
  [$$], [$= n I \( A \; R \)_phi - f \( n \, epsilon \)$], text(size: 9.2pt)[(18.25)],
  [$$], [$= 2 n H \( A \)_phi - f \( n \, epsilon \) .$], text(size: 9.2pt)[(18.26)]
)
]
。第一个不等式是量子互信息$I \( E \; F \) lt.eq 2 log (min {lr(|E|) \, lr(|F|)})$维度界的结果（见习题11.6.3）。第二个不等式来源于量子数据处理不等式（Bob使用解码器处理$W$以得到$hat(A)^n$）。第三个不等式是因为$H \( R^n \)_omega = H \( R^n \)_(phi^(⊗ n))$，因此
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lr(|I \( hat(A)^n \; R^n \)_omega - I \( A^n \; R^n \)_(phi^(⊗ n))|)$], text(size: 9.2pt)[],
  [$$], [$= lr(|H \( R^n \)_omega - H \( R^n \| hat(A)^n \)_omega - [H \( A^n \)_(phi^(⊗ n)) - H \( R^n \| A^n \)_(phi^(⊗ n))]|)$], text(size: 9.2pt)[(18.27)],
  [$$], [$= lr(|H \( R^n \| A^n \)_(phi^(⊗ n)) - H \( R^n \| hat(A)^n \)_omega|)$], text(size: 9.2pt)[(18.28)],
  [$$], [$lt.eq f \( n \, epsilon \) ≡ 2 epsilon n log dim \( cal(H)_R \) + g_2 \( epsilon \) .$], text(size: 9.2pt)[(18.29)]
)
]
。上面的不等式直接来源于AFW不等式（定理11.10.3），应用于（18.20）中的成功准则。函数$f \( n \, epsilon \)$具有$lim_(epsilon arrow.r 0) lim_(n arrow.r oo) 1 / n f \( n \, epsilon \) = 0$的性质。（18.25）中的等式成立是因为量子互信息 信息对于张量积状态是可加的。等式（18.26）成立是因为纯双体态的量子互信息等于其边际熵的两倍。把所有内容结合起来，我们发现
#eqn("18.30",[$ R + delta = 1 / n log dim \( cal(H)_W \) gt.eq H \( A \)_(phi^rho) - frac(1, 2 n) f \( n \, epsilon \) . $])
。取极限 $n arrow.r oo$ 和 $epsilon \, delta arrow.r 0$ 我们可以得出结论，量子数据压缩的可实现速率 $R$ 必然满足 $R gt.eq H \( A \)_(phi^rho)$。


#exer("18.2.1")[ 我们已经针对（18.5）中的误差标准证明了舒马赫压缩的逆定理。然而，情况可能是，如果我们使用（18.6）中较不严格的误差标准，我们可能能够实现更小的量子数据压缩率。请通过证明逆定理在这个较不严格的误差标准下依然成立来说明情况并非如此。（提示：推导过程与（18.22）–（18.26）基本相同，只是你应该让参考系统为经典系统，包含一个经典标签，用以标记在 i.i.d. 集合中选择了哪个状态。） ]




=== 18.3　量子压缩示例



我们现在强调一个特殊例子，当存在无噪声量子比特信道时，舒马赫压缩会在压缩率上带来很大节省。假设该集合的形式如下：
#eqn("18.31",[$ {(1 / 2 \, \| 0 chevron.r) \, (1 / 2 \, \| + chevron.r)} . $])
 这个集合被称为Bennett-92集合，因为它在Bennett的量子密钥分发协议中非常有用。最简单的策略是让Alice和Bob利用Shannon的压缩协议。也就是说，Alice会忽略这些态的量子特性，并假设可以获得它们的经典标签，然后对经典标签进行编码。然而，两态的均匀分布的熵等于一比特，她将必须以每次信道使用一比特的速率传输经典信息。

另一种策略是使用舒马赫压缩。上述集合的密度算符是
#eqn("18.32",[$ 1 / 2 \| 0 chevron.r chevron.l 0 \| + 1 / 2 \| + chevron.r chevron.l + \| \, $])
，其具有如下谱分解：
#eqn("18.33",[$ cos^2 \( pi \/ 8 \) \|+'⟩ ⟨+'\| + sin^2 \( pi \/ 8 \) \|-'⟩ ⟨-'\| \, $])
，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|+'⟩$], [$≡ cos \( pi \/ 8 \) \| 0 chevron.r + sin \( pi \/ 8 \) \| 1 chevron.r \,$], text(size: 9.2pt)[(18.34)],
  [$\|-'⟩$], [$≡ sin \( pi \/ 8 \) \| 0 chevron.r - cos \( pi \/ 8 \) \| 1 chevron.r .$], text(size: 9.2pt)[(18.35)]
)
]
。分布$[cos^2 \( pi \/ 8 \) \, sin^2 \( pi \/ 8 \)]$的二进制熵$h_2 \( cos^2 \( pi \/ 8 \) \)$大约等于
#eqn("18.36",[$ 0.6009 upright(" qubits,") $])
，因此通过使用舒马赫压缩，他们可以在压缩率方面节省相当多的资源。只要集合中包括非正交量子态，这种类型的节省总会发生。


#exer("18.3.1")[ 在上述例子中，假设爱丽丝将一个经典标签与这些状态相关联，因此这个集合变成了
#eqn("18.37",[$ {(1 / 2 \, \| 0 chevron.r chevron.l 0 \| ⊗ \| 0 chevron.r chevron.l 0 \|) \, (1 / 2 \, \| 1 chevron.r chevron.l 1 \| ⊗ \| + chevron.r chevron.l + \|)} . $])
 这是否有助于减少她需要传输给鲍勃的量子比特数量？ ]




=== 18.4　舒马赫主题的变奏



我们可以提出关于舒马赫压缩主题的几种变体。例如，假设量子信息源对应于以下集合：
#eqn("18.38",[$ {p_X \( x \) \, rho_A^x} \, $])
，其中每一个$rho_x$都是混合态。那么，这种情况不像更简单的量子信息源模型那样“明确”，且该源的熵不一定作为最终可压缩率的下界。这取决于我们为混合态压缩选择的优值指标，并且至少有三种有趣的优值指标可以考虑。为了看到这些不同的指标，请注意如下状态作为（18.38）中混合态源的纯化：
#eqn("18.39",[$ \| phi.alt chevron.r_(X X' R A) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(X') \|phi.alt^(rho^x)⟩_(R A) \, $])
，其中$\| phi.alt^(rho^x) chevron.r_(R A)$是$rho_A^x$的纯化，因此$A$的纯化系统是联合系统$X X' R$。 对于任何编码-解码对 $\( cal(E)_(A^n arrow.r W) \, cal(D)_(W arrow.r hat(A)^n) \)$，需要考虑的三个优值指标如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / 2 lr(bar.v.double phi.alt_(X X' R A)^(⊗ n) - \( cal(D)_(W arrow.r hat(A)^n) compose cal(E)_(A^n arrow.r W) \) \( phi.alt_(X X' R A)^(⊗ n) \) bar.v.double)_1 \,$], text(size: 9.2pt)[(18.40)],
  [$$], [$1 / 2 ∑_(x^n) p_(X^n) \( x^n \) lr(bar.v.double phi.alt_(R^n A^n)^(rho^(x^n)) - \( cal(D)_(W arrow.r hat(A)^n) compose cal(E)_(A^n arrow.r W) \) \( phi.alt_(R^n A^n)^(rho^(x^n)) \) bar.v.double)_1 \,$], text(size: 9.2pt)[(18.41)],
  [$$], [$1 / 2 ∑_(x^n) p_(X^n) \( x^n \) lr(bar.v.double rho_(A^n)^(x^n) - \( cal(D)_(W arrow.r hat(A)^n) compose cal(E)_(A^n arrow.r W) \) \( rho_(A^n)^(x^n) \) bar.v.double)_1 .$], text(size: 9.2pt)[(18.42)]
)
]
 请注意，在某个 $epsilon ∈ [0 \, 1]$ 下满足第一个误差标准意味着第二个标准也被满足，而这反过来又意味着第三个标准被满足（这可以通过与习题 18.1.1 的提示中类似的推理得出）。

一般来说，我们应该如何处理混合源情况？让我们考虑直接编码定理和逆定理。对于这种情况的直接编码定理本质上等价于舒马赫量子压缩协议——在一般情况下似乎没有更好的方法。源的密度算符等于
#eqn("18.43",[$ rho_A = ∑_x p_X \( x \) rho_A^x . $])
。如果我们从典型子空间投影算符$Pi_(A^n)^delta$构建典型子空间测量对应于状态$\( rho_A \)^(⊗ n)$，则可以实现压缩率$R gt.eq H \( A \)_rho$，之前的误差分析表明，这对于公式（18.40）中的误差标准是成立的，这意味着它也适用于上面提到的其他两个误差标准。

虽然直接编码定理保持不变，但反定理有所变化。如果我们要求反定理对（18.40）中的误差标准成立，那么（18.22）–（18.26）中的证明方法表明熵 $H \( A \)_rho$ 可以作为反定界。因此，在这种情况下，我们有一个最优性的陈述。然而，如果我们要求反定理对（18.41）中的误差标准成立，那么相同的证明方法给出了一个 $1 / 2 I \( X R \; A \)_phi.alt$ 的反定界。如果我们要求反定理对（18.42）中的误差标准成立，那么习题 18.2.1 中的证明方法给出了一个 $I \( X \; A \)_phi.alt$ 的反定界。一般来说，这后两个下界是不可比的，但我们可以推断，每个满足（18.41）中误差标准的压缩方案序列应该有一个压缩 速率大于或等于 $max { 1 / 2 I \( X R \; A \)_phi.alt \, I \( X \; A \)_phi.alt }$，因为（18.41）中的误差标准比（18.42）中的更严格。

让我们考虑上述情况的一个特殊例子，这允许比较（18.40）和（18.42）中的两种不同误差标准及其最佳速率。假设混合态$rho_x$作用于正交子空间，并令$rho_A = ∑_x p_X \( x \) rho_x$表示该混合态的期望密度算符。${ rho_x }$中的态因此可以通过一个投影到不同正交子空间的测量完全区分。因此，Alice 可以执行此测量并将经典标签与每个状态关联，从而得到以下经典-量子状态：
#eqn("18.44",[$ sigma_(X A) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])
 此外，她原则上可以在不以任何方式扰动状态的情况下做到这一点，因此状态$sigma_(X A)$的熵等同于状态$rho_A$的原始熵：
#eqn("18.45",[$ H \( A \)_rho = H \( X A \)_sigma . $])


将舒马赫压缩应用于这样的源，在最优速率等于$H \( A \)_rho$时满足（18.40）中的误差准则。该压缩率等于
#eqn("18.46",[$ H \( X A \)_sigma = H \( X \)_sigma + H \( A \| X \)_sigma \, $])
，在这种情况下，$H \( A \| X \)_sigma gt.eq 0$因为条件系统是经典的。此外，如果至少有一个$rho^x$是真正混合的，那么我们有严格的不等式$H \( A \| X \)_sigma > 0$。然而，如果我们只关心满足（18.42）中的误差准则的方案，那么比舒马赫压缩更好的策略是让Alice直接测量经典变量$X$，用香农压缩压缩它，并传输给Bob，以便他可以在信道的另一端重建量子态。这里的压缩率等于香农熵$H \( X \)_sigma$，在这个例子中可以证明低于$H \( X A \)_rho$。由于$I \( X \; A \)_sigma = H \( X \)_sigma$（见下面练习）, 这个例子在（18.42）中的误差准则下具有最佳速率，并且我们看到如果考虑混合态压缩中的不同误差准则，最佳速率可能会有明显的差异。

下一个练习要求你验证正交子空间上的混合态集合是否达到 $I \( X \; A \)_phi.alt$ 的下界。


#exer("18.4.1")[ 证明一个正交混合态集合的 Holevo 信息 子空间的香农信息等于其 Holevo 信息。因此， 这是满足下界的一组集合的一个例子 $I \( X \; A \)_phi.alt$ 关于可压缩性。 ]




=== 18.5　结论语



舒马赫压缩是发现的第一个量子香农理论结果，也是我们在本书中遇到的最简单的一个。其证明与香农无噪声编码定理的证明极为相似，主要区别在于，在量子情况下进行测量时，我们需要更加小心，以免获取超过必要的信息。对于未来的量子协议，我们获得的直觉是，如果我们的主要目标是在通信任务中保持低错误率，那么通常只考虑高概率子空间的情况就足够了，而不必考虑整个空间。实际上，这种直觉对于理解信息处理任务（如纠缠浓缩、经典通信、私有经典）也是必要的。 通信，以及量子通信。

尽管在这方面已经做出了相当大的努力，但对于混合态量子信息源的量子压缩率的上下界进行表征的问题仍然是开放的。只有在一些特殊情况下，例如第18.4节中提到的例子，我们才知道有与施马赫原始定理中相匹配的上下界。



=== 18.6　历史与延伸阅读



Ohya 和 Petz（1993）提出了典型子空间的概念，Schumacher（1995）独立引入了典型子空间，并进一步证明了量子数据压缩定理。Jozsa 和 Schumacher（1994）随后推广了该证明，Lo（1995）进一步将定理推广到混合态源。在 Horodecki（1998）；Barnum 等人（2001a）中还有其他推广。存在几种通用量子数据压缩方案（Jozsa 等，1998；Jozsa 和 Presnell，2003；Bennett 等，2006），在这些方案中，发送方无需掌握量子信息源的描述即可压缩其输出。关于量子数据压缩的实际方案还在量子霍夫曼编码的研究中有所讨论（Braunstein 等，2000）。

超越此处考虑的设置，研究人员已经考虑了量子数据压缩的误差指数、强反定理以及二阶刻画（我们在第 20.7 节解释这些术语的含义）。Winter（1999b）建立了一个强反定理，Hayashi（2002）推导了误差指数，而 Datta 和 Leditzky（2015）建立了二阶刻画。
