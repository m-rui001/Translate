#import "../template.typ": *
== 第 24 章　量子通信

The #idxterm("量子容量定理") quantum capacity theorem is one of the most important theorems in quantum Shannon theory. It is a fundamentally “ quantum” theorem in that it demonstrates that a fundamentally quantum information quantity, the coherent information, is an achievable rate for quantum communication over a quantum channel. The fact that the coherent information does not have a strong analog in classical Shannon theory truly separates the quantum and classical theories of information.

无克隆定理 #idxterm("不可克隆定理")（第 3.5.4 节）提供了量子容量定理背后的直觉。任何量子通信协议的目标都是让 Alice 与接收者 Bob 建立量子关联。我们现在已经很清楚，每一个量子通道都有一个等距扩展，因此我们可以考虑另一个接收者，即环境 Eve，她位于更大幺正演化的第二输出端口。如果 Eve 能够了解到 Alice 尝试传送给 Bob 的量子信息的任何内容，那么 Bob 将无法获取这些信息——否则，他们将违反无克隆定理。因此，Alice 应该找出通道输入的某个子空间，在该子空间中她可以放置她的量子信息，使得只有 Bob 能够访问，而 Eve 无法访问。这个子空间的维度是

根据上述不可克隆理论，连贯信息的指数增长或许就不足为奇了。#idxterm("连贯的信息")连贯信息是一个熵差$H \( B \) - H \( E \)$——量度爱丽丝能够与鲍勃建立的量子关联减去伊芙能够获得的量。#footnote[回想习题 11.6.6，我们也可以将连贯信息写为鲍勃与爱丽丝的互信息减去与伊芙的互信息的一半：$I \( A chevron.r B \) = 1 \/ 2 [I \( A \; B \) - I \( A \; E \)]$。]

我们在推论 22.2.1 中证明了量子数据传输中相干信息的可达性，但我们为证明可达性所采用的迂回路径可能并未对实现相干信息的量子码的结构提供太多洞见。本章中的方法有所不同，并应能更清楚地说明这种结构。具体而言，我们展示了如何制作前一章私有经典码的相干版本。通过利用这些码的隐私特性，我们可以形成亚空间，让 Alice 能够存储她的量子信息，同时 Eve 无法访问。因此，这种方法更贴近上述“不可克隆直觉”。

对于一般量子信道的量子容量，我们所拥有的最佳表征是正规化相干信息。事实证明，对于#idxterm("可降解信道")可退化信道类来说，正规化并非必要，这意味着我们对这些信道的量子数据传输能力有完整的理解。然而，如果一个信道不可退化，可能会有一些令人吃惊的结果，这些结果表明我们对一般情况下的量子数据传输理解是不完整的。首先，对于去极化信道，相干信息可以严格超加。这意味着，实现量子容量的最佳策略不一定是熟悉的方法，即从单个信道实例生成随机量子码。

This result is also in marked contrast with the “ classical” strategies that achieve the unassisted and entanglement-assisted classical capacities of the depolarizing channel. Second, perhaps the most surprising result in quantum Shannon theory is that it is possible to “ superactivate” #idxterm("超激活") the quantum capacity. That is, suppose that two channels on their own have zero capacity for transmitting quantum information (for the phenomenon to occur, these channels are specific channels). Then it is possible for the joint channel (the tensor product of the individual channels) to have a non-zero quantum capacity, in spite of them being individually useless for quantum data transmission. This latter result implies that we are rather distant from having a complete quantum theory of information, in spite of the

本书回顾了许多成功案例。

We structure this chapter as follows. We first overview the information-processing task relevant for quantum communication. Next, we discuss the no-cloning intuition for quantum capacity in some more detail, presenting the specific example of a quantum erasure channel. 第 24.3 节 states the quantum capacity theorem, and the following two sections prove the direct coding and converse theorems corresponding to it. 第 24.7 节 computes the quantum capacity of two #idxterm("可降解信道")degradable channels: the quantum erasure channel and the amplitude damping channel. We then discuss superadditivity of coherent information and superactivation of quantum capacity in 第 24.8 节. Finally, we prove the existence of an entanglement distillation protocol, whose proof bears some similarities to the proof of the direct coding part of the quantum capacity theorem.



=== 24.1　信息处理任务



我们在本章开始技术开发时，首先描述量子通信的信息处理任务（我们定义了一个$(n \, Q \, epsilon)$量子通信编码）。首先，我们可以将几种不同的任务视为量子通信，但量子容量的最强定义对应于一个被称为_纠缠传输_的任务。假设 Alice 与她无法访问的参考系统共享纠缠。然后他们的目标是设计一个量子编码方案，使 Alice 能将这种纠缠传输给 Bob。为此，假设 Alice 与参考系统共享一个任意状态 $\| phi chevron.r_(R A_1)$，其中系统 $R$ 和 $A_1$ 具有相同的维度。然后 Alice 对系统 $A_1$ 执行一些编码操作，为输入到量子信道的多个实例做好准备。 $cal(N)_(A' arrow.r B)$. 得到的状态如下：$cal(E)_(A_1 arrow.r A^(' n)) \( phi_(R A_1) \)$。爱丽丝通过多次独立使用通道 $cal(N)_(A' arrow.r B)$ 传输系统 $A^(' n)$，得到以下状态：$cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(A_1 arrow.r A^(' n)) \( phi_(R A_1) \) \)$，其中 $cal(N)_(A^(' n) arrow.r B^n) ≡ \( cal(N)_(A' arrow.r B) \)^(⊗ n)$。在鲍勃从通道输出接收到系统 $B^n$ 后，他执行一些解码通道 $cal(D)_(B^n arrow.r B_1)$，其中 $B_1$ 是与 $A_1$ 同维度的某个系统。鲍勃解码后的最终状态如下：
#eqn("24.1",[$ omega_(R B_1) ≡ cal(D)_(B^n arrow.r B_1) \( cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(A_1 arrow.r A^(' n)) \( phi_(R A_1) \) \) \) . $])
 图 24.1 描述了上述所有步骤。对于 $\( n \, Q \, epsilon \)$ 协议，以下条件应对所有状态 $\| phi chevron.r_(R A_1)$ 成立：
#eqn("24.2",[$ 1 / 2 lr(bar.v.double phi_(R A_1) - omega_(R B_1) bar.v.double)_1 lt.eq epsilon . $])
 该方案的速率 $Q$ 等于每次通道使用传输的量子比特数：
#eqn("24.3",[$ Q ≡ 1 / n log dim \( cal(H)_(A_1) \) . $])


如果存在一个 $(n \, Q - delta \, epsilon)$ 量子通信编码对于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 以及足够大的 $n$，则 $Q$ 的传输率对 $cal(N)$ 是可实现的。量子容量 $C_Q \( cal(N) \)$ 定义为 $cal(N)$ 的所有可实现传输率的上确界。
#fig("24.1", [用于纠缠传输的信息处理任务。爱丽丝试图通过对她的系统进行编码并通过多次独立使用的嘈杂量子信道传输编码后的量子数据，来保持与一些不可访问的参考系统的纠缠。鲍勃对他接收到的系统进行解码，如果该协议对纠缠传输有效，那么协议结束时的状态将接近爱丽丝与参考系统最初共享的状态。])[#image("/figures/F12436.png", width: 90%)]


上述量子通信的概念涵盖了其他量子信息处理任务，如混合态传输、纯态传输和纠缠生成。如果 Alice 能够保持与参考系统的纠缠，她可以传输任何混合态或纯态。此外，如果她能够保持与参考系统的纠缠，她也可以与 Bob 生成纠缠——她只需要在本地创建一个纠缠态，并将上述协议应用到纠缠态的其中一个系统上。


#exer("24.1.1")[ 证明一个 $\( n \, Q \, epsilon \)$ 量子通信协议满足以下条件：
#eqn("24.4",[$ 1 / 2 lr(bar.v.double "id"_(A_1 arrow.r B_1) - cal(D)_(B^n arrow.r B_1) compose cal(N)_(A' arrow.r B)^(⊗ n) compose cal(E)_(A_1 arrow.r A^(' n)) bar.v.double)_diamond.stroked lt.eq epsilon \, $])
 其中 $lr(bar.v.double dot.op bar.v.double)_diamond.stroked$ 表示菱形范数，定义在第 9.1.6 节。 ]




=== 24.2　无克隆与量子通信



我们首先讨论量子擦除信道上的量子通信，然后陈述并证明量子容量定理。考虑量子擦除信道，它以概率$1 - epsilon$将Alice的输入态传给Bob，以概率$epsilon$向Bob发送擦除标志：
#eqn("24.5",[$ rho arrow.r (1 - epsilon) rho + epsilon \| e chevron.r chevron.l e \| \, $])
其中对所有输入$rho$有$chevron.l e \| rho \| e chevron.r = 0$。回想一下该信道的一个等距扩展如下（见习题5.2.6）：
#eqn("24.6",[$ \| psi chevron.r_(R A) arrow.r sqrt(1 - epsilon) \| psi chevron.r_(R B) \| e chevron.r_E + sqrt(epsilon) \| psi chevron.r_(R E) \| e chevron.r_B \, $])
因此该信道现在有另一种解释，即以概率$epsilon$Eve获得该态，同时以概率$1 - epsilon$给她擦除标志。

现在假设#idxterm("擦除信道")擦除参数被设置为$1 \/ 2$。#idxterm("不可克隆定理")在这种情况下，传输给伊芙的信道与传输给鲍勃的信道是相同的，也就是说，两者的信道都是$rho arrow.r 1 \/ 2 (rho + \| e chevron.r chevron.l e \|)$。我们可以通过调用不可克隆定理来论证这样信道的量子容量应等于零。更具体地说，假设存在一种方案（如图24.1所示的编码器和解码器）使爱丽丝和鲍勃能够在这种信道上以非零速率可靠地传输量子信息。如果是这样，伊芙可以简单地使用与鲍勃相同的解码器，她也应该能够获得爱丽丝正在传输的量子信息。但鲍勃和伊芙都能够解码爱丽丝传输的量子信息的能力违反了不可克隆定理。因此，这种信道的量子容量应为零。


#exer("24.2.1")[ 证明，如果幅度阻尼通道的阻尼参数等于 $1 \/ 2$，其量子容量消失。 ]


不可克隆定理在量子信道上的量子通信分析中起着更一般的作用。在构造量子编码时，我们试图找到输入希尔伯特空间的一个“不可克隆”子空间，该子空间能够防护对手Eve的干扰。如果Eve能够获得该子空间中的任何量子信息，那么根据前一段中提出的不可克隆论证，这些信息就不可能传递给Bob。因此，我们可能会怀疑上一章用于私密经典通信的编码可能在量子通信中也起作用，因为我们构造它们的方式确保了Eve无法获得Alice传输给Bob的私人信息。需要的主要见解是构造一个连贯版本的 这些私人经典代码，使得爱丽丝和鲍勃在叠加态下进行每一步（就像我们在第22章中所做的那样）。



=== 24.3　量子容量定理



本章的主要定理如下量子容量定理。


#thmbox("定理", "24.3.1", [量子容量])[一个量子通道 $cal(N)_(A' arrow.r B)$ 的量子容量 #idxterm("量子容量定理") $C_Q \( cal(N) \)$ 等于该通道的正则化相干信息：
#eqn("24.7",[$ C_Q \( cal(N) \) = Q_("reg") \( cal(N) \) \, $])
 其中 
#eqn("24.8",[$ Q_("reg") \( cal(N) \) ≡ lim_(k arrow.r oo) 1 / k Q \( cal(N)^(⊗ k) \) . $])
 通道相干信息 $Q \( cal(N) \)$ 定义为 
#eqn("24.9",[$ Q \( cal(N) \) ≡ max_phi.alt I \( A chevron.r B \)_sigma \, $])
 其中优化是针对所有纯的双体状态 $phi.alt_(A A')$ 和 $sigma_(A B) ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$。 ]


我们分两部分证明这个定理：直接编码定理和逆定理。直接编码定理的证明通过利用前一章的私人经典编码进行。逆定理的证明类似于前几章的方法——我们利用AFW不等式和量子数据处理来获得量子容量的上界。一般来说，正规化的相干信息是我们对量子容量的最佳刻画，但对于#idxterm("可降解信道")可退化信道类别，正规化并不是必要的。由于许多感兴趣的信道是可退化的（包括去相干、振幅阻尼和擦除信道），我们可以计算它们的量子容量。



=== 24.4　直接编码定理

 #idxterm("量子容量定理！直接部分") 量子容量定理中直接编码部分的证明是通过利用上一章构造的私有经典码的性质（见第 23.3 节）来实现的。我们简要回顾这一构造。假设有一个经典–量子–量子信道连接 Alice、Bob 和 Eve。具体来说，如果 Alice 输入一个经典字母 $x$ 到信道中，那么 Bob 会收到一个密度算符 $rho_B^x$，而 Eve 会收到一个密度算符 $omega_E^x$。定理 23.2.1 的直接编码部分建立了存在一个码本 ${x^n \( m \, k \)}_(m ∈ cal(M) \, k ∈ cal(K))$，该码本从分布 $p_X \( x \)$ 中选择，并有一个对应的解码 POVM ${ Lambda_(B^n)^(m \, k) }$，使得 Bob 可以高概率地检测到 Alice 的信息 $med m$ 和随机变量 $k$：
#eqn("24.10",[$ ∀ m ∈ cal(M) \, k ∈ cal(K) : "Tr"{Lambda_(B^n)^(m \, k) rho_(B^n)^(x^n \( m \, k \))} gt.eq 1 - epsilon \, $])
 当伊芙获得关于爱丽丝的消息$m$:
#eqn("24.11",[$ ∀ m ∈ cal(M) : lr(bar.v.double 1 / lr(|cal(K)|) ∑_(k ∈ cal(K)) omega_(E^n)^(x^n \( m \, k \)) - omega^(⊗ n) bar.v.double)_1 lt.eq epsilon \, $])
的可忽略信息时，其中$omega$是伊芙的期望密度算符:
#eqn("24.12",[$ omega ≡ ∑_x p_X \( x \) omega_E^x . $])
 上述陈述对于所有$epsilon ∈ \( 0 \, 1 \)$和足够大的$n$都成立，只要
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|cal(M)|)$], [$≈ 2^(n [I \( X \; B \) - I \( X \; E \)]) \,$], text(size: 9.2pt)[(24.13)],
  [$lr(|cal(K)|)$], [$≈ 2^(n I \( X \; E \)) .$], text(size: 9.2pt)[(24.14)]
)
]


我们现在可以构建一个连贯的版本的上述代码，这个版本适用于量子数据传输。首先，假设存在一个具有以下谱分解的密度算符：
#eqn("24.15",[$ rho_(A') ≡ ∑_x p_X \( x \) \| psi_x chevron.r chevron.l psi_x \|_(A') . $])
。现在假设信道$med cal(N)_(A' arrow.r B)$有一个等距扩展$U_(A' arrow.r B E)^(cal(N))$，因此输入$\| psi_x chevron.r_(A')$会产生以下在Bob和Eve之间共享的状态：
#eqn("24.16",[$ \| psi_x chevron.r_(B E) ≡ U_(A' arrow.r B E)^(cal(N)) \| psi_x chevron.r_(A') . $])
。根据定理23.2.1的直接编码部分，我们知道存在一个具有（24.10）–（24.11）中性质的私有经典码${x^n \( m \, k \)}_(m ∈ cal(M) \, k ∈ cal(K))$，其速率为
#eqn("24.17",[$ I \( X \; B \)_sigma - I \( X \; E \)_sigma \, $])
，其中$sigma_(X B E)$是以下形式的经典-量子状态：
#eqn("24.18",[$ sigma_(X B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| psi_x chevron.r chevron.l psi_x \|_(B E) . $])
。以下等式表明（24.17）中的私有信息等于上面特定状态$sigma_(X B E)$的相干信息：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B \)_sigma - I \( X \; E \)_sigma$], [$= H \( B \)_sigma - H \( B \| X \)_sigma - H \( E \)_sigma + H \( E \| X \)_sigma$], text(size: 9.2pt)[(24.19)],
  [$$], [$= H \( B \)_sigma - H \( B \| X \)_sigma - H \( E \)_sigma + H \( B \| X \)_sigma$], text(size: 9.2pt)[(24.20)],
  [$$], [$= H \( B \)_sigma - H \( E \)_sigma .$], text(size: 9.2pt)[(24.21)]
)
]
。第一个等号来自恒等式$I \( C \; D \) = H \( D \) - H \( D \| C \)$。第二个 当以经典变量$med X$为条件时，系统$B E$的状态是纯态，因此得到等式。注意，最后的表达式仅是（24.15）中密度算符$rho$的函数，并且它也等于该信道对于特定输入状态$rho$的相干信息（参见习题 11.5.2）。

现在我们展示如何通过对上述私有经典码进行相干版本的构造，来构造一个实现相干信息速率的量子码$H \( B \)_sigma - H \( E \)_sigma$。假设Alice与参考系统$R$共享一个态$\| phi chevron.r_(R A_1)$，其中
#eqn("24.22",[$ \| phi chevron.r_(R A_1) ≡ ∑_(l \, m ∈ cal(M)) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \, $])
和${ \|l⟩_R }$是$R$的一组正交归一基，而${ \| m chevron.r_(A_1) }$是$A_1$的一组正交归一基。同时，我们设定$lr(|cal(M)|) ≈ 2^(n [H \( B \)_sigma - H \( E \)_sigma])$。我们希望Alice和Bob执行一个量子通信协议，使得Bob可以在他的系统上重建Alice在上述态中的部分，而Alice不再与参考系统纠缠（我们希望最终状态接近$\| phi chevron.r_(R A_1)$，其中Bob持有$A_1$系统）。为此，Alice创建一个量子码本${ \|phi.alt_m⟩_(A^(' n)) }_(m ∈ cal(M))$，其量子码字为：
#eqn("24.23",[$ \|phi.alt_m⟩_(A^(' n)) ≡ 1 / sqrt(lr(|cal(K)|)) ∑_(k ∈ cal(K)) e^(i gamma_(m \, k)) \| psi^(x^n \( m \, k \)) chevron.r_(A^(' n)) \, $])
，其中态$\| psi^(x^n \( m \, k \)) chevron.r_(A^(' n))$是第$n$个 在（24.15）中，谱分解产生的态扩展，经典序列$x^n \( m \, k \)$来自私密经典通信的码本，我们稍后会规定如何选择相位$gamma_(m \, k)$。所有态$\| psi^(x^n \( m \, k \)) chevron.r_(A^(' n))$都是正交正规的，因为它们是从（24.15）中的谱分解中选取的，而从第 23.3.4节的删节保证它们是不同的（否则它们就不是好的码字！）。态 $\| psi^(x^n \( m \, k \)) chevron.r_(A^(' n))$ 是正交规范的，这意味着量子码字 $\|phi.alt_m⟩_(A^(' n))$ 也是正交规范的。

爱丽丝的第一个动作是将$m$的值在$A_1$寄存器中一致地复制到另一个寄存器$A_2$，以使（24.22）中的状态变为
#eqn("24.24",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \| m chevron.r_(A_2) . $])
。然后爱丽丝从$A_2$到$A^(' n)$执行一些等距编码，将上述未编码状态转换为以下编码状态：
#eqn("24.25",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \|phi.alt_m⟩_(A^(' n)) \, $])
，其中每个$\|phi.alt_m⟩_(A^(' n))$都是（24.23）中形式的量子码字。爱丽丝通过量子信道的多次使用传输系统$A^(' n)$，导致参考系统、爱丽丝、鲍勃和伊芙之间共享以下状态：
#eqn("24.26",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \|phi.alt_m⟩_(B^n E^n) \, $])
，其中$\|phi.alt_m⟩_(B^n E^n)$根据（24.16）和（24.23）定义。回想（24.10），鲍勃可以以高概率检测到消息$m$和私有经典码中的变量$k$：
#eqn("24.27",[$ ∀ m \, k : "Tr"{Lambda_(B^n)^(m \, k) psi_(B^n)^(x^n \( m \, k \))} gt.eq 1 - epsilon . $])
。因此鲍勃构造了该POVM的相干版本：
#eqn("24.28",[$ ∑_(m ∈ cal(M) \, k ∈ cal(K)) sqrt(Lambda_(B^n)^(m \, k)) ⊗ \| m chevron.r_(B_1) \| k chevron.r_(B_2) . $])
。 然后他执行这个相干 POVM，得到状态
#eqn("24.29",[$ ∑_(m' ∈ cal(M) \,\
k' ∈ cal(K)) ∑_(l \, m) ∑_(k ∈ cal(K)) 1 / sqrt(lr(|cal(K)|)) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) sqrt(Lambda_(B^n)^(m' \, k')) e^(i gamma_(k \, m)) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \|m' \, k'⟩_(B_1 B_2) . $])
。我们希望上述状态在迹距离上接近以下状态：
#eqn("24.30",[$ ∑_(l \, m) ∑_(k ∈ cal(K)) 1 / sqrt(lr(|cal(K)|)) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) e^(i delta_(m \, k)) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| m chevron.r_(B_1) \| k chevron.r_(B_2) \, $])
，其中 $delta_(m \, k)$ 是我们稍后将指定的一些相位。为此，考虑集合 ${ \|chi_(m \, k)⟩_(B^n E^n B_1 B_2) }_(m \, k)$ 和 ${ \| phi_(m \, k) chevron.r_(B^n E^n B_1 B_2) }_(m \, k)$ 形成正交归一基，且 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|chi_(m \, k)⟩_(B^n E^n B_1 B_2)$], [$≡ \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| m chevron.r_(B_1) \| k chevron.r_(B_2) \,$], text(size: 9.2pt)[(24.31)],
  [$\| phi_(m \, k) chevron.r_(B^n E^n B_1 B_2)$], [$≡ ∑_(m' ∈ cal(M) \, k' ∈ cal(K)) sqrt(Lambda_(B^n)^(m' \, k')) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| m' chevron.r_(B_1) \| k' chevron.r_(B_2) .$], text(size: 9.2pt)[(24.32)]
)
]
。另外，考虑不同基中对应状态间的重叠较高：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$⟨chi_(m \, k) \| phi_(m \, k)⟩$], text(size: 9.2pt)[],
  [$$], [$= chevron.l psi^(x^n \( m \, k \)) \|_(B^n E^n) chevron.l m \|_(B_1) chevron.l k \|_(B_2) ∑_(m' ∈ cal(M) \, k' ∈ cal(K)) sqrt(Lambda_(B^n)^(m' \, k')) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| m' chevron.r_(B_1) \| k' chevron.r_(B_2)$], text(size: 9.2pt)[(24.33)],
  [$$], [$= ∑_(m' ∈ cal(M) \, k' ∈ cal(K)) chevron.l psi^(x^n \( m \, k \)) \|_(B^n E^n) sqrt(Lambda_(B^n)^(m' \, k')) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) ⟨m \| m'⟩_(B_1) ⟨k \| k'⟩_(B_2)$], text(size: 9.2pt)[(24.34)],
  [$$], [$= chevron.l psi^(x^n \( m \, k \)) \|_(B^n E^n) sqrt(Lambda_(B^n)^(m \, k)) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n)$], text(size: 9.2pt)[(24.35)],
  [$$], [$gt.eq chevron.l psi^(x^n \( m \, k \)) \|_(B^n E^n) Lambda_(B^n)^(m \, k) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n)$], text(size: 9.2pt)[(24.36)],
  [$$], [$= "Tr"{Lambda_(B^n)^(m \, k) psi_(B^n)^(x^n \( m \, k \))}$], text(size: 9.2pt)[(24.37)],
  [$$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(24.38)]
)
]
，其中第一个不等式来源于 $sqrt(Lambda_(B^n)^(m \, k)) gt.eq Lambda_(B^n)^(m \, k)$ 对于 $Lambda_(B^n)^(m \, k) lt.eq I$的事实，第二个不等式来源于（24.27）。通过应用附录 A 中的引理 A.0.3，我们知道存在相位 $gamma_(m \, k)$ 和 $delta_(m \, k)$ 使得 
#eqn("24.39",[$ ⟨chi_m \| phi_m⟩ gt.eq 1 - epsilon \, $])
，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|chi_m⟩_(B^n E^n B_1 B_2)$], [$≡ 1 / sqrt(lr(|cal(K)|)) ∑_k e^(i delta_(m \, k)) \|chi_(m \, k)⟩_(B^n E^n B_1 B_2) \,$], text(size: 9.2pt)[(24.40)],
  [$\| phi_m chevron.r_(B^n E^n B_1 B_2)$], [$≡ 1 / sqrt(lr(|cal(K)|)) ∑_k e^(i gamma_(m \, k)) \| phi_(m \, k) chevron.r_(B^n E^n B_1 B_2) .$], text(size: 9.2pt)[(24.41)]
)
]
。因此，我们选择相位的方式使上述不等式成立。然后我们可以应用上述结果来证明（24.29）中的状态与状态在高度保真。 （24.30）:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(∑_(l \, m) alpha_(l \, m)^(*) chevron.l l \|_R chevron.l m \|_(A_1) ⟨chi_m\|_(B^n E^n B_1 B_2)) (∑_(l' \, m') alpha_(l' \, m') \|l'⟩_R \| m' chevron.r_(A_1) \| phi_(m') chevron.r_(B^n E^n B_1 B_2))$], text(size: 9.2pt)[],
  [$$], [$= ∑_(l \, m \, l' \, m') alpha_(l \, m)^(*) alpha_(l' \, m') ⟨l \| l'⟩_R ⟨m \| m'⟩_(A_1) ⟨chi_m \| phi_(m')⟩_(B^n E^n B_1 B_2)$], text(size: 9.2pt)[(24.42)],
  [$$], [$= ∑_(l \, m) lr(|alpha_(l \, m)|)^2 ⟨chi_m \| phi_m⟩_(B^n E^n B_1 B_2)$], text(size: 9.2pt)[(24.43)],
  [$$], [$gt.eq 1 - epsilon .$], text(size: 9.2pt)[(24.44)]
)
]
 因此，在 Bob 执行相干 POVM 后得到的状态在迹距离上接近以下状态：
#eqmulti("24.45",[$ ∑_(l \, m ∈ cal(M)) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) 1 / sqrt(lr(|cal(K)|)) ∑_(k ∈ cal(K)) e^(i delta_(m \, k)) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| m chevron.r_(B_1) \| k chevron.r_(B_2)\
= ∑_(l \, m ∈ cal(M)) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) \| tilde(phi.alt)_m chevron.r_(B^n E^n B_2) \| m chevron.r_(B_1) \, $])
 其中
#eqn("24.46",[$ \| tilde(phi.alt)_m chevron.r_(B^n E^n B_2) ≡ 1 / sqrt(lr(|cal(K)|)) ∑_(k ∈ cal(K)) e^(i delta_(m \, k)) \| psi^(x^n \( m \, k \)) chevron.r_(B^n E^n) \| k chevron.r_(B_2) . $])
 考虑 Eve 在特定 $m$ 值下的状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$[tilde(phi.alt)_m]_(E^n)$], [$= "Tr"_(B^n B_2) {\| tilde(phi.alt)_m chevron.r chevron.l tilde(phi.alt)_m \|_(B^n E^n B_2)}$], text(size: 9.2pt)[(24.47)],
  [$$], [$= "Tr"_(B^n B_2) {∑_(k \, k' ∈ cal(K)) 1 / lr(|cal(K)|) e^(i \( delta_(m \, k') - delta_(m \, k) \)) \| psi^(x^n \( m \, k \)) chevron.r chevron.l psi^(x^n (m \, k')) \|_(B^n E^n) ⊗ \| k chevron.r chevron.l k' \|_(B_2)}$], text(size: 9.2pt)[(24.48)],
  [$$], [$= 1 / lr(|cal(K)|) ∑_(k ∈ cal(K)) psi_(E^n)^(x^n \( m \, k \)) .$], text(size: 9.2pt)[(24.49)]
)
]
 我们现在可以应用私有经典码的第二个性质。回顾（24.11）中的隐私条件，可保证 Eve 的状态在迹距离上与张量幂状态 $[cal(N)_(A' arrow.r E)^c \( rho \)]^(⊗ n)$ 相差不大，差值为 $epsilon$，其中 $cal(N)_(A' arrow.r E)^c$ 是互补信道，$rho$ 是（24.15）中的密度算符。令 $\| theta_(cal(N)^c \( rho \)) chevron.r_(E^n B_3)$ 为该张量幂状态的某个纯化。根据 Uhlmann 定理以及迹距离与保真度的关系（见定义 9.2.3 和定理 9.3.1），对于每个 $m$ 值，存在某个同构 $U_(B^n B_2 arrow.r B_3)^m$ 使得以下状态在迹距离上 $2 sqrt(epsilon)$-接近（见 习题 9.2.9)：
#eqn("24.50",[$ U_(B^n B_2 arrow.r B_3)^m \| tilde(phi.alt)_m chevron.r_(B^n E^n B_2) ≈^(2 sqrt(epsilon)) \| theta_(cal(N)^c \( rho \)) chevron.r_(E^n B_3) . $])
 然后，Bob 在他的系统 $med B^n$、$B_1$ 和 $B_2$ 上执行以下受控等距变换
#eqn("24.51",[$ ∑_m \| m chevron.r chevron.l m \|_(B_1) ⊗ U_(B^n B_2 arrow.r B_3)^m \, $])
，得到一个在迹距离上接近以下状态的状态：
#eqn("24.52",[$ (∑_(l \, m ∈ cal(M)) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \| m chevron.r_(B_1)) ⊗ \| theta_(cal(N)^c \( rho \)) chevron.r_(E^n B_3) . $])
。在这一点上，关键的观察是 $E^n B_3$ 上的状态实际上与系统 $R$、$A_1$ 和 $B_1$ 上的状态解耦，因此 Bob 可以直接丢弃他的系统 $B_3$。因此，他们已经成功地从系统 $A_1$ 到 $A_1 B_1$ 实现了一个近似的相干信道。

我们现在允许爱丽丝向鲍勃传递经典信息，以便他们实现量子通信信道，而不仅仅是一个单纯的相干信道（稍后我们将论证这种自由的前向经典通信并非必要）。爱丽丝对寄存器$A_1$执行傅里叶变换，得到以下状态：
#eqn("24.53",[$ 1 / sqrt(d_(A_1)) ∑_(l \, m \, j ∈ cal(M)) alpha_(l \, m) exp {2 pi i m j \/ d_(A_1)} \|l⟩_R \| j chevron.r_(A_1) \| m chevron.r_(B_1) \, $])
其中$d_(A_1) ≡ dim \( cal(H)_(A_1) \)$。然后她在计算基上测量寄存器$A_1$，得到某个测量结果$med j$以及以下测量后状态：
#eqn("24.54",[$ (∑_(l \, m ∈ cal(M)) alpha_(l \, m) exp {2 pi i m j \/ d_(A_1)} \|l⟩_R \| m chevron.r_(B_1)) ⊗ \| j chevron.r_(A_1) . $])
。她通过经典信道将测量结果$j$发送给鲍勃，协议以鲍勃执行以下幺正操作结束：
#eqn("24.55",[$ Z^dagger \( j \) \| m chevron.r_(B_1) = exp {- 2 pi i m j \/ d_(A_1)} \| m chevron.r_(B_1) \, $])
，从而在参考系统和鲍勃的系统$B_1$上得到所需的状态：
#eqn("24.56",[$ ∑_(l \, m ∈ cal(M)) alpha_(l \, m) \|l⟩_R \|m⟩_(B_1) . $])
。上述协议中积累的所有误差都是一些有限的和 $epsilon$ 项，并且多次应用三角不等式意味着在大区块长度的渐近极限下，实际状态接近所需状态。图 24.2 描述了量子通信该协议的所有步骤。
#fig("24.2", [量子通信协议中的所有步骤。爱丽丝和鲍勃的目标是在确保伊芙的状态与爱丽丝试图传达给鲍勃的信息无关的前提下，尽可能多地传递量子信息。图中描绘了爱丽丝和鲍勃执行的一系列受控幺正操作，以及最终的测量和经典通信，这使得爱丽丝能够以相干信息速率向鲍勃进行量子通信。])[#image("/figures/F12437.png", width: 90%)]


我们现在论证经典通信并非必要——存在一种不需要使用此前向经典信道的方案。在回顾上述协议并浏览图 24.2 后，我们意识到爱丽丝的编码器是以下形式的量子仪器：
#eqn("24.57",[$ cal(E) \( rho \) ≡ ∑_j cal(E)_j \( rho \) ⊗ \| j chevron.r chevron.l j \| . $])
 每个映射 $cal(E)_j$ 是迹非增的，并且它对纯态输入 $\| phi chevron.r_(R A_1)$ 的作用如下：
#eqn("24.58",[$ chevron.l j \|_(A_1) F_(A_1) (∑_(m') \| phi.alt_(m') chevron.r chevron.l m' \|_(A_2)) (∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ \| m chevron.r_(A_2)) \| phi chevron.r_(R A_1) \, $])
 其中 $∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ \|m⟩_(A_2)$ 是爱丽丝在（24.24）中的相干复制器，$∑_(m') \| phi.alt_(m') chevron.r chevron.l m' \|_(A_2)$ 是她在（24.25）中的量子编码器，$F_(A_1)$ 是傅里叶变换，而 $chevron.l j \|_(A_1)$ 表示对特定测量结果 $j$ 的投影。我们可以将上述表达式简化如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$= chevron.l j \|_(A_1) ∑_(m') \| tilde(m)' chevron.r chevron.l m' \|_(A_1) (∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ \|phi.alt_m⟩_(A_2)) \| phi chevron.r_(R A_1)$], text(size: 9.2pt)[(24.59)],
  [$$], [$= chevron.l j \|_(A_1) ∑_m \| tilde(m) chevron.r chevron.l m \|_(A_1) ⊗ \|phi.alt_m⟩_(A_2) \| phi chevron.r_(R A_1)$], text(size: 9.2pt)[(24.60)],
  [$$], [$= (1 / sqrt(lr(|cal(M)|)) ∑_m e^(i 2 pi m j \/ lr(|cal(M)|)) \|phi.alt_m⟩_(A_2) chevron.l m \|_(A_1)) \| phi chevron.r_(R A_1) .$], text(size: 9.2pt)[(24.61)]
)
]
 由此可得，每个 $cal(E)_j$ 的迹都是均匀的，并且与输入态 $\| phi chevron.r_(R A_1)$ 无关：
#eqn("24.62",[$ "Tr"{cal(E)_j \( phi_(R A_1) \)} = 1 / lr(|cal(M)|) . $])
 注意，将（24.61）中的映射乘以 $sqrt(lr(|cal(M)|))$ 给出了一个适当的等距映射，可以作为编码。令 $cal(E)'_j$ 表示重新缩放后的等距映射。每个编码器对应一个解码映射 $cal(D)_j$，其由 Bob 在（24.28）中的相干测量、在（24.51）中的分离器以及在（24.55）中的相位移器组成。因此，我们可以将从我们的经典协调协议输出的状态表示如下：
#eqn("24.63",[$ ∑_j cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) . $])
 从前几段的分析中，我们知道对于经典协调方案，理想状态与实际状态之间的迹距离很小：
#eqn("24.64",[$ lr(bar.v.double ∑_j cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) - phi_(R A_1) bar.v.double)_1 lt.eq epsilon' \, $])
 其中 $epsilon'$ 是某个任意小的正数。因此，这两个状态之间的保真度很高：
#eqn("24.65",[$ F (∑_j cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) \, phi_(R A_1)) gt.eq 1 - epsilon' . $])
 但我们可以将保真度重写如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$F (∑_j cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) \, phi_(R A_1))$], text(size: 9.2pt)[],
  [$$], [$= chevron.l phi \|_(R A_1) ∑_j cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) \| phi chevron.r_(R A_1)$], text(size: 9.2pt)[(24.66)],
  [$$], [$= ∑_j chevron.l phi \|_(R A_1) cal(D)_j (cal(N)^(⊗ n) (cal(E)_j (phi_(R A_1)))) \| phi chevron.r_(R A_1)$], text(size: 9.2pt)[(24.67)],
  [$$], [$= ∑_j 1 / lr(|cal(M)|) [chevron.l phi \|_(R A_1) cal(D)_j (cal(N)^(⊗ n) (cal(E)'_j (phi_(R A_1)))) \| phi chevron.r_(R A_1)]$], text(size: 9.2pt)[(24.68)],
  [$$], [$gt.eq 1 - epsilon' \,$], text(size: 9.2pt)[(24.69)]
)
]
 这意味着至少有一对编码器–解码器 $\( cal(E)'_j \, cal(D)_j \)$ 具有任意高的保真度。因此，Alice 和 鲍勃只需事先同意使用高保真度的方案 $\( cal(E)'_j \, cal(D)_j \)$，从而无需前向经典通信通道。

这里给出的协议实现了相干信息速率的通信。为了实现定理陈述中正规化的相干信息速率，爱丽丝和鲍勃对超通道 $\( cal(N)_(A' arrow.r B) \)^(⊗ k)$ 应用相同的协议，而不是对通道 $cal(N)_(A' arrow.r B)$。



=== 24.5　逆定理

 #idxterm("量子容量定理！反命题") 本节证明量子容量定理的逆部分，说明正规化的相干信息是任何量子信道量子容量的上界。对于可降解信道类，#idxterm("可降解信道")相干信息本身就是量子容量的上界——这表明我们完全理解这些信道的量子数据传输能力。

对于这个逆向证明，我们假设 Alice 正在尝试与 Bob 生成纠缠。对于这个任务的容量是量子数据传输容量的上界，因为我们总是可以使用无噪声量子信道来建立纠缠。我们还允许 Alice 向 Bob 免费发送前向经典通信，并且我们证明这个资源无法增加量子容量（本质上是因为相干信息是凸的）。在一个生成纠缠的协议中，Alice 首先在她的本地实验室中准备施密特秩为 $lr(|A|)$ 的最大纠缠态 $Phi_(A A_1)$，其中 $1 / n log lr(|A|)$ 是这个纠缠态的速率。她执行一些编码操作 $cal(E)_(A_1 arrow.r A^(' n) M)$，输出许多系统 $A^(' n)$ 和一个经典寄存器 $M$。然后她输入 系统 $A^(' n)$ 对量子信道的多次独立使用 $cal(N)_(A' arrow.r B)$，产生状态 
#eqn("24.70",[$ omega_(A M B^n) ≡ cal(N)_(A^(' n) arrow.r B^n) \( cal(E)_(A_1 arrow.r A^(' n) M) \( Phi_(A A_1) \) \) \, $])
，其中 $cal(N)_(A^(' n) arrow.r B^n) ≡ \( cal(N)_(A' arrow.r B) \)^(⊗ n)$。 Bob 接收信道的输出 $B^n$ 和经典寄存器 $M$ 并执行一些解码操作 $cal(D)_(B^n M arrow.r B_1)$，产生状态 
#eqn("24.71",[$ omega'_(A B_1) ≡ cal(D)_(B^n M arrow.r B_1) \( omega_(A M B^n) \) . $])
。 对于纠缠生成的 $\( n \, [log lr(|A|)] \/ n \, epsilon \)$ 协议，满足以下条件：
#eqn("24.72",[$ 1 / 2 lr(bar.v.double omega'_(A B_1) - Phi_(A B_1) bar.v.double)_1 lt.eq epsilon . $])


然后，反向证明按照以下步骤进行：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|A|)$], [$= I \( A chevron.r B_1 \)_Phi$], text(size: 9.2pt)[(24.73)],
  [$$], [$lt.eq I \( A chevron.r B_1 \)_(omega') + f \( lr(|A|) \, epsilon \)$], text(size: 9.2pt)[(24.74)],
  [$$], [$lt.eq I \( A chevron.r B^n M \)_omega + f \( lr(|A|) \, epsilon \) .$], text(size: 9.2pt)[(24.75)]
)
]
 第一个等号成立是因为最大纠缠态的相干信息等于其一个系统维度的对数。第一个不等号是通过将AFW不等式应用于（24.72）中的条件得出的，$f \( lr(|A|) \, epsilon \) ≡ 2 epsilon log lr(|A|) + g_2 \( epsilon \)$。第二个不等号来自量子数据处理。现在考虑状态$omega_(M A B^n)$是以下形式的经典-量子状态：
#eqn("24.76",[$ omega_(M A B^n) ≡ ∑_m p_M \( m \) \| m chevron.r chevron.l m \|_M ⊗ cal(N)_(A^(' n) arrow.r B^n) \( rho_(A A^(' n))^m \) . $])
 我们接着可以对每个状态$rho_m$进行谱分解，如下所示：
#eqn("24.77",[$ rho_(A A^(' n))^m = ∑_l p_(L \| M) \( l \| m \) \| phi.alt_(l \, m) chevron.r chevron.l phi.alt_(l \, m) \|_(A A^(' n)) \, $])
 并将上述状态扩展如下：
#eqn("24.78",[$ omega_(M L A B^n) ≡ ∑_(m \, l) p_M \( m \) p_(L \| M) \( l \| m \) \| m chevron.r chevron.l m \|_M ⊗ \| l chevron.r chevron.l l \|_L ⊗ cal(N)_(A^(' n) arrow.r B^n) \( phi.alt_(A A^(' n))^(l \, m) \) \, $])
 使得$omega_(M A B^n) = "Tr"_L {omega_(M L A B^n)}$。我们继续对相关项进行界定：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B^n M \)_omega$], [$lt.eq I \( A chevron.r B^n M L \)_omega$], text(size: 9.2pt)[(24.79)],
  [$$], [$= ∑_(m \, l) p_M \( m \) p_(L \| M) \( l \| m \) I \( A chevron.r B^n \)_(cal(N) \( phi.alt^(l \, m) \))$], text(size: 9.2pt)[(24.80)],
  [$$], [$lt.eq I \( A chevron.r B^n \)_(cal(N) \( phi.alt_(l \, m)^(*) \))$], text(size: 9.2pt)[(24.81)],
  [$$], [$lt.eq Q \( cal(N)^(⊗ n) \) .$], text(size: 9.2pt)[(24.82)]
)
]
 第一个不等号来自量子数据处理不等式。

第一个等式成立是因为寄存器 $M$ 和 $L$ 都是经典的，并且我们可以应用习题 11.5.5 的结果。第二个不等式成立是因为期望值总是小于最大值（我们定义 $phi.alt_(l \, m)^(*)$ 为达到该最大值的状态）。最后一个不等式成立是因为信道相干信息的定义是对所有纯态双体输入的相干信息的最大值。综合起来，我们得到 
#eqbody([$ 1 / n log lr(|A|) (1 - 2 epsilon) lt.eq 1 / n Q \( cal(N)^(⊗ n) \) + frac(g_2 \( epsilon \), n) . $])
。因此，如果我们考虑一系列速率为 $Q - delta_n = 1 / n log lr(|A|)$ 的 $\( n \, [log lr(|A|)] \/ n \, epsilon_n \)$ 量子通信协议，使得 $lim_(n arrow.r oo) epsilon_n = lim_(n arrow.r oo) delta_n = 0$，那么上述界限成为 
#eqn("24.83",[$ (Q - delta_n) (1 - 2 epsilon_n) lt.eq 1 / n Q \( cal(N)^(⊗ n) \) + frac(g_(\() epsilon_n \), n) . $])
。当 $n arrow.r oo$ 趋于极限时，就可以证明一个可实现的速率 $Q$ 必然满足 $Q lt.eq Q_("reg") \( cal(N) \)$，其中 $Q_("reg") \( cal(N) \)$ 是在（24.8）中给出的经正规化的相干信息。

这就结束了量子容量定理反向部分的证明。

关于对合定理，我们有一些评论。首先，我们看到经典通信不能提高量子容量，因为相干信息是凸的。即使没有经典通信，我们也可以得到量子容量的相同上界。其次，对于量子通信，考虑等距编码器是足够的——也就是说，没有必要在编码器中利用一般的噪声CPTP映射。从直觉上讲，这是有道理的，因为如果噪声编码能在无噪声的量子数据传输中有帮助，那似乎很奇怪。我们在（24.78）中的增强态以及随后的发展显示了这一点（再次因为相干信息是凸的）。

We can significantly strengthen the statement of the quantum capacity theorem for the class of #idxterm("可降解信道")degradable quantum channels because the following equality holds for them:
#eqn("24.84",[$ Q \( cal(N)^(⊗ n) \) = n Q \( cal(N) \) . $])
 This inequality follows from the additivity of coherent information for degradable channels (定理 13.5.1). Also, the task of optimizing the coherent information for these channels is straightforward because it is a concave function of the input density operator (定理 13.5.2) and the set of density operators is convex.



=== 24.6　量子稳定子码的插曲



We now describe a well-known class of quantum #idxterm("稳定器码") error-correcting codes known as the stabilizer codes, and we prove that a randomly chosen stabilizer code achieves a quantum communication rate known as the hashing bound of a Pauli channel (the hashing bound is equal to the coherent information of a Pauli channel when sending one share of a Bell state through it). The proof of this theorem is different from our proof above that the coherent information rate is achievable, and we consider it instructive to see this other approach for the special case of stabilizer codes used for protecting quantum information sent over many independent instances of a Pauli channel. Before delving into the proof, we first briefly introduce the simple repetition code and the more general stabilizer quantum codes.



==== 24.6.1　量子比特重复码

 #idxterm("重复码！量子")最简单的量子纠错码是重复码，它将一个量子比特$\| psi chevron.r ≡ alpha \| 0 chevron.r + beta \| 1 chevron.r$编码到三个物理量子比特中，如下所示：
#eqn("24.85",[$ alpha \| 0 chevron.r + beta \| 1 chevron.r arrow.r alpha \| 000 chevron.r + beta \| 111 chevron.r . $])
 一种执行此编码的简单方法是将两个处于状态$\| 0 chevron.r$的辅助量子比特附加到原始量子比特上，并从第一个量子比特对第二个量子比特以及第一个对最后一个执行CNOT门。这个编码说明了量子纠错的基本原理之一：编码完成后，量子信息分布在三个物理量子比特之间的关联中。（当然，这对于我们在量子信道容量定理的直接部分构建的码也是如此。）

上述编码可以保护被编码的量子比特免受一种人工噪声的影响，该噪声会使第一个、第二个或第三个量子比特发生比特翻转（且不会发生其他错误）。例如，如果第二个量子比特发生比特翻转，编码态将如下变化：
#eqn("24.86",[$ X_2 (alpha \| 000 chevron.r + beta \| 111 chevron.r) = alpha \| 010 chevron.r + beta \| 101 chevron.r \, $])
，其中符号 $X_2$ 表示帕uli算符 $X$ 作用在第二个量子比特上。接收者恢复此类错误的步骤是对所有三个量子比特进行集体测量，该测量仅获取错误的信息，而不获取编码的量子数据。在这种情况下，接收者可以对算符 $Z_1 Z_2$ 和 $Z_2 Z_3$ 进行测量，以仅了解错误，从而保持相干叠加。可以轻松验证 $Z_1 Z_2$ 和 $Z_2 Z_3$ 如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Z_1 Z_2$], [$≡ Z ⊗ Z ⊗ I = [(\| 00 chevron.r chevron.l 00 \| + \| 11 chevron.r chevron.l 11 \|) - (\| 01 chevron.r chevron.l 01 \| + \| 10 chevron.r chevron.l 10 \|)] ⊗ I \,$], text(size: 9.2pt)[(24.87)],
  [$Z_2 Z_3$], [$≡ I ⊗ Z ⊗ Z = I ⊗ [(\| 00 chevron.r chevron.l 00 \| + \| 11 chevron.r chevron.l 11 \|) - (\| 01 chevron.r chevron.l 01 \| + \| 10 chevron.r chevron.l 10 \|)] \,$], text(size: 9.2pt)[(24.88)]
)
]
 揭示这些测量会返回 $+ 1$，如果基态的奇偶性为偶数；如果奇偶性为奇数，则返回 $- 1$。因此，对于我们在（（24.86））中的示例错误，综合症测量将返回 $- 1$ 对应 $Z_1 Z_2$，以及 $- 1$ 对应 $Z_2 Z_3$，接收者可以利用这些来识别发生的错误。然后，他可以执行比特翻转算符 $X_2$ 来逆转错误的作用。可以验证，以下综合症表可以识别发生的错误类型：
#eqn("24.89",[$ mat(delim: #none, "测量结果", "错误"; +1, +1, I; +1, -1, X_3; -1, +1, X_1; -1, -1, X_2) $])
。因此，如果发生的唯一错误是无错误或单量子比特的比特翻转错误，那么就可以完美纠正这些错误。如果发生除了这些以外的错误，那么就无法使用此码来纠正它们。



==== 24.6.2　Stabilizer Codes



我们可以将上述量子比特重复码背后的主要思想概括起来，以形成量子稳定子码的类别。然后，这些稳定子码将经典线性纠错理论推广到量子情况。

在重复编码中，注意在（24.85）中的编码态是算子$Z_1 Z_2$和$Z_2 Z_3$的+1特征态，即它满足
#eqn("24.90",[$ Z_1 Z_2 (alpha \| 000 chevron.r + beta \| 111 chevron.r) = alpha \| 000 chevron.r + beta \| 111 chevron.r = Z_2 Z_3 (alpha \| 000 chevron.r + beta \| 111 chevron.r) . $])
。我们说算子$Z_1 Z_2$和$Z_2 Z_3$稳定该编码态。稳定算子在乘法下形成一个群，因为如果我们将其中两个相乘，就会得到另一个稳定算子：可以验证算子$Z_1 Z_3$稳定编码态，并且$Z_1 Z_3 = \( Z_1 Z_2 \) \( Z_2 Z_3 \)$。此外，两个算子$Z_1 Z_2$和$Z_2 Z_3$是可交换的，这意味着编码态位于这些算子的共同特征空间中，并且可以以任意顺序测量算子$Z_1 Z_2$和$Z_2 Z_3$，以了解发生的错误。

我们现在描述量子稳定子码的理论。回想一下，一个量子比特的泡利矩阵是 $I$、$X$、$Y$ 和 $Z$，它们在计算基上的作用如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (1fr,1fr,1fr,1fr,3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, left + horizon, left + horizon, right + horizon),
  [$I \| 0 chevron.r$], [$= \| 0 chevron.r \,$], [$I \| 1 chevron.r$], [$= \| 1 chevron.r \,$], text(size: 9.2pt)[(24.91)],
  [$X \| 0 chevron.r$], [$= \| 1 chevron.r \,$], [$X \| 1 chevron.r$], [$= \| 0 chevron.r \,$], text(size: 9.2pt)[(24.92)],
  [$Y \| 0 chevron.r$], [$= i \| 1 chevron.r \,$], [$Y \| 1 chevron.r$], [$= - i \| 0 chevron.r \,$], text(size: 9.2pt)[(24.93)],
  [$Z \| 0 chevron.r$], [$= \| 0 chevron.r \,$], [$Z \| 1 chevron.r$], [$= - \| 1 chevron.r .$], text(size: 9.2pt)[(24.94)]
)
]
 $X$ 操作被称为“比特翻转”操作，$Z$ 被称为“相位翻转”操作，$Y$ 被称为“比特和相位翻转”操作。作用在 $n$ 个量子比特上的泡利群 $cal(G)_n$ 由这些算符的 $n$ 重张量积及相位因子 $plus.minus 1$ 和 $plus.minus i$ 构成：
#eqn("24.95",[$ cal(G)_n ≡ {plus.minus 1 \, plus.minus i} ⊗ {I \, X \, Y \, Z}^(⊗ n) . $])
 相位因子的引入，以及关系 $Y = i X Z$、$Z = i Y X$ 和 $X = i Z Y$，以及 $X$、$Y$ 和 $Z$ 中任意一个与其他两个反交换的事实，确保了集合 $cal(G)_n$ 在乘法下是封闭的。在量子纠错理论中，这一点十分有用。 考虑按其中心商的保利群：$cal(G)_n \/ {plus.minus 1 \, plus.minus i}$，主要是因为全局相位在物理上不可观测。这个保利群的简化版本有 $4^n$ 个元素。

设 $cal(S)$ 是泡利群 $cal(G)_n$ 的一个阿贝尔子群。任何这样的子群 $cal(S)$ 的大小为 $2^(n - k)$，对于某个整数 $k$ 满足 $0 lt.eq k lt.eq n$。这个子群 $cal(S)$ 可以由一个大小为 $n - k$ 的生成集合生成，以便 $cal(S) = ⟨S_1 \, dots.h \, S_(n - k)⟩$。如果 
#eqn("24.96",[$ S \| psi chevron.r = \| psi chevron.r ∀ S ∈ cal(S) . $])
，状态 $\| psi chevron.r$ 被子群 $cal(S)$ 稳定。对 $n$ 个量子比特的完整 $2^n$ 维空间中由 $cal(S)$ 稳定的 $2^k$ 维子空间被称为码空间，或者等价地，一个 $[n \, k]$ 稳定子码，将 $k$ 个逻辑量子比特编码到 $n$ 个物理量子比特中。接收者执行的解码操作类似于重复码——他只需测量组成 $cal(S)$ 一些生成集合的 $n - k$ 运算符，并根据这些测量结果执行恢复操作。

我们可以在编码在$[n \, k]$稳定器码中的量子信息上定义逻辑操作。这些操作是在不将编码信息移出码空间的情况下操纵码空间中的量子信息的操作。这些逻辑操作是$cal(S)$正规化子的一部分，定义为
#eqn("24.97",[$ N \( cal(S) \) ≡ {U ∈ bb(U) \( 2^n \) : U cal(S) U^dagger = cal(S)} \, $])
，其中$bb(U) \( 2^n \)$表示$n$量子比特的酉群。我们可以很容易地看出，任何$U ∈ N \( cal(S) \)$都不会将码空间中的状态$\| psi chevron.r$移出。首先，对于所有$U ∈ N \( cal(S) \)$，可得$U^dagger ∈ N \( cal(S) \)$，因此对于所有$S ∈ cal(S)$，我们有
#eqn("24.98",[$ S U \| psi chevron.r = U U^dagger S U \| psi chevron.r = U S_U \| psi chevron.r = U \| psi chevron.r \, $])
，其中$S_U = U^dagger S U$和$S_U ∈ cal(S)$来自正规化子的定义。由此我们得出结论，状态$U \| psi chevron.r$在码空间中，因为它被所有$S ∈ cal(S)$稳定：$S U \| psi chevron.r = U \| psi chevron.r$。 它也随之得出 $cal(S) subset.eq N \( cal(S) \)$ 因为 $cal(S)$ 是阿贝尔群，这意味着 
#eqn("24.99",[$ S_1 S_2 S_1^dagger = S_2 S_1 S_1^dagger = S_2 ∀ S_1 \, S_2 ∈ cal(S) . $])


在量子纠错中，我们关注的是纠正一组固定的错误 $cal(E) subset.eq cal(G)_n$，使得 $cal(E)$ 的每个元素作用于 $n$ 个物理量子比特。在这样做时，如果存在一对 $E_1 \, E_2 ∈ cal(E)$，我们可能无法纠正集合 $cal(E)$ 中的所有错误。考虑对于所有 $S ∈ cal(S)$，我们有 
#eqn("24.101",[$ E_1^dagger E_2 S = (- 1)^(g \( S \, E_1 \) + g \( S \, E_2 \)) S E_1^dagger E_2 \, $])
，其中我们定义 $g \( P \, Q \)$ 为 $P Q = (- 1)^(g \( P \, Q \)) Q P$ 对于所有 $P \, Q ∈ cal(G)_n$。上述关系随后对所有 $S ∈ cal(S)$ 意味着以下关系：
#eqn("24.102",[$ E_1^dagger E_2 S \( E_1^dagger E_2 \)^dagger = (- 1)^(g \( S \, E_1 \) + g \( S \, E_2 \)) S . $])
。由于我们假设 $E_1^dagger E_2 ∈ N \( cal(S) \)$，对于所有 $S ∈ cal(S)$ 使上述关系成立的唯一方式是 $g \( S \, E_1 \) = g \( S \, E_2 \)$。因此，在纠错过程中，Bob 将测量一组 ${S_j}$ 的生成元，并且由于在 $E \| psi chevron.r$ 上测量 $S_j$ 的结果为 $g \( S \, E \)$，错误 $E_1$ 和 $E_2$ 将被分配相同的综合征。 由于它们具有相同的综合征，接收方将必须使用相同的恢复操作来纠正这些错误，这只有在对于码空间中的所有状态$\| psi chevron.r$都满足$E_1 \| psi chevron.r = E_2 \| psi chevron.r$时才可能。后一条件仅在$E_1^dagger E_2 ∈ cal(S)$时成立，从而引导我们得出量子稳定子码的纠错条件：


#thmbox("定理", "24.6.1", none)[ 如果每一对 $E_1 \, E_2 ∈ cal(E)$ 都满足 
#eqn("24.103",[$ E_1^dagger E_2 ∈.not N \( cal(S) \) without cal(S) . $])
，则可以使用量子稳定器码纠正一组错误 $cal(E)$

]


满足纠错条件的一种简单方法是要求$cal(E)$中的每对错误都满足$E_1^dagger E_2 ∈.not N \( cal(S) \)$。在这种情况下，每个错误都会分配一个唯一的综合征，并且满足此性质的代码和错误集被称为非简并码。不满足该性质的对应错误集的代码被称为简并码。



==== 24.6.3　哈希界限

 #idxterm("哈希边界")我们现在提供一个证明，说明 Pauli 通道的哈希界限（将一个 Bell 态的一份通过 Pauli 通道发送时的相干信息）是量子通信的可实现速率。我们对量子容量定理直接部分的证明已经足以作为这一结论的证明，但我们认为使用稳定子码理论来提供该结论的证明是有启发性的。证明的主要思路是从所有稳定子码的集合中随机选择一个稳定子码，并证明这样的码能够纠正由张量积 Pauli 通道产生的典型错误。


#thmbox("定理", "24.6.2", [哈希界限])[存在一种稳定子量子纠错码，使得 实现泡利信道的哈希上界 $R = 1 - H \( bold(p)) \)$ 以下表格：
#eqn("24.104",[$ rho arrow.r p_I rho + p_X X rho X + p_Y Y rho Y + p_Z Z rho Z \, $])
 其中 $bold(p)) = (p_I \, p_X \, p_Y \, p_Z)$ 和 $H \( bold(p)) \)$ 是该概率向量的熵。 ]



#proofblock[我们考虑一个只纠正典型错误的解码器。也就是说，考虑如下定义典型错误集：
#eqn("24.105",[$ T_delta^(bold(p))^n) ≡ {a^n : lr(|- 1 / n log (Pr {E_(a^n)}) - H \( bold(p)) \)|) lt.eq delta} \, $])
，其中 $a^n$ 是由对应泡利算子${I \, X \, Y \, Z}$的字母组成的某个序列，$Pr {E_(a^n)}$ 是 i.i.d. 泡利通道产生某个张量积错误 $E_(a^n) ≡ E_(a_1) ⊗ dots.h.c ⊗ E_(a_n)$ 的概率。该典型集由可能的错误组成，其意义在于
#eqn("24.106",[$ ∑_(a^n ∈ T_delta^(bold(p))^n)) Pr {E_(a^n)} gt.eq 1 - epsilon \, $])
 对于所有 $epsilon ∈ \( 0 \, 1 \)$ 和足够大的 $n$。在这种情况下，稳定子码的纠错条件是，若 
#eqn("24.107",[$ E_(a^n)^dagger E_(b^n) ∈.not N \( cal(S) \) without cal(S) \, $])
 对于所有错误对 $E_(a^n)$ 和 $E_(b^n)$ 且满足 $a^n \, b^n ∈ T_delta^(bold(p))^n)$，则 ${ E_(a^n) : a^n ∈ T_delta^(bold(p))^n) }$ 是可纠正的错误集。此外，我们考虑在随机选择一个稳定子码的情况下错误概率的期望。我们按如下方式进行：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(S)) {p_e}$], [$= bb(E)_(cal(S)) {∑_(a^n) Pr {E_(a^n)} I \( E_(a^n) upright(" is uncorrectable using ") cal(S) \)}$], text(size: 9.2pt)[(24.108)],
  [$$], [$lt.eq bb(E)_(cal(S)) {∑_(a^n ∈ T_delta^(bold(p))^n)) Pr {E_(a^n)} I \( E_(a^n) upright(" is uncorrectable using ") cal(S) \)} + epsilon$], text(size: 9.2pt)[(24.109)],
  [$$], [$= ∑_(a^n ∈ T_delta^(bold(p))^n)) Pr {E_(a^n)} bb(E)_(cal(S)) {I \( E_(a^n) upright(" is uncorrectable using ") cal(S) \)} + epsilon$], text(size: 9.2pt)[(24.110)],
  [$$], [$= ∑_(a^n ∈ T_delta^(bold(p))^n)) Pr {E_(a^n)} Pr_(cal(S)) {E_(a^n) upright(" is uncorrectable using ") cal(S)} + epsilon .$], text(size: 9.2pt)[(24.111)]
)
]
 第一个等式由定义得出——$I$ 是一个指示函数，如果 $E_(a^n)$ 使用 $cal(S)$ 无法纠正则等于一，否则等于零。第一个不等式由（24.106）得出——我们仅纠正典型错误，因为非典型错误集的概率质量可忽略不计。第二个等式通过交换期望值和求和得出。第三个等式是因为指示函数的期望值等于其所选事件发生的概率。继续，我们现在给出当 $a^n ∈ T_delta^(bold(p))^n)$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$Pr_(cal(S)) {E_(a^n) upright(" is uncorrectable using ") cal(S)}$], text(size: 9.2pt)[],
  [$$], [$= Pr_(cal(S)) {∃ E_(b^n) : b^n ∈ T_delta^(bold(p))^n) \, b^n eq.not a^n \, E_(a^n)^dagger E_(b^n) ∈ N \( cal(S) \) without cal(S)}$], text(size: 9.2pt)[(24.112)],
  [$$], [$lt.eq Pr_(cal(S)) {∃ E_(b^n) : b^n ∈ T_delta^(bold(p))^n) \, b^n eq.not a^n \, E_(a^n)^dagger E_(b^n) ∈ N \( cal(S) \)}$], text(size: 9.2pt)[(24.113)],
  [$$], [$= Pr_(cal(S)) {⋃_(b^n ∈ T_delta^(bold(p))^n) \, b^n eq.not a^n) E_(a^n)^dagger E_(b^n) ∈ N \( cal(S) \)}$], text(size: 9.2pt)[(24.114)],
  [$$], [$lt.eq ∑_(b^n ∈ T_delta^(bold(p))^n) \, b^n eq.not a^n) Pr_(cal(S)) {E_(a^n)^dagger E_(b^n) ∈ N \( cal(S) \)}$], text(size: 9.2pt)[(24.115)],
  [$$], [$lt.eq ∑_(b^n ∈ T_delta^(bold(p))^n) \, b^n eq.not a^n) 2^(- (n - k))$], text(size: 9.2pt)[(24.116)],
  [$$], [$lt.eq 2^(n [H \( bold(p)) \) + delta]) 2^(- (n - k))$], text(size: 9.2pt)[(24.117)],
  [$$], [$= 2^(- n [1 - H \( bold(p)) \) - k \/ n - delta]) .$], text(size: 9.2pt)[(24.118)]
)
]
 时，使用 $cal(S) }$ 无法纠正 $Pr_(cal(S)) { E_(a^n)$ 的概率的上界。第一个等式来自量子稳定子码的纠错条件，其中 $N \( cal(S) \)$ 是 $cal(S)$ 的正规化子。第一个不等式通过忽略潜在的简并性得出 代码——如果错误位于归一化子$N \( cal(S) \)$中，且概率只能因$N \( cal(S) \) without cal(S) subset.eq N \( cal(S) \)$而更大，则认为该错误不可纠正。第二个等式是通过认识到存在准则和事件并集的概率相等而得出的。第二个不等式是通过应用并集界限得出的。第三个不等式源于这样一个事实：对于一个固定算符 $E_(a^n)^dagger E_(b^n)$ 不等于与随机稳定子算子恒等子交换的概率，其概率可以如下：
#eqn("24.119",[$ Pr_(cal(S)) {E_(a^n)^dagger E_(b^n) ∈ N \( cal(S) \)} = frac(2^(n + k) - 1, 2^(2 n) - 1) lt.eq 2^(- (n - k)) . $])
 对稳定子码的随机选择等价于固定算子 $Z_1$、…、$Z_(n - k)$，并执行一个均匀随机的 Clifford 酉算符$U$。固定算子与$U Z_1 U^dagger$、…、$U Z_(n - k) U^dagger$交换的概率即为非单位算符的数量 在归一化子（$2^(n + k) - 1$）中除以非单位算符的总数（$2^(2 n) - 1$）。应用上述界限后，我们利用典型性界限$\| T_delta^(bold(p))^n) \| lt.eq 2^(n [H \( bold(p)) \) + delta])$。再代入（24.111），我们发现
#eqn("24.120",[$ bb(E)_(cal(S)) {p_e} lt.eq 2^(- n [1 - H \( bold(p)) \) - k \/ n - delta]) + epsilon . $])
只要速率为$k \/ n = 1 - H \( bold(p)) \) - 2 delta$，错误概率的期望值就任意地小，因此至少存在一种稳定子码的选择，其错误概率的界限与之相同。]




=== 24.7　示例通道



我们现在展示如何计算两个示例信道的量子容量：量子擦除信道和振幅阻尼信道。对于特定的信道参数，这两种信道都是可降解的，从而简化了它们的量子容量的计算。



==== 24.7.1　量子抹除通道



回想一下，#idxterm("擦除信道")量子擦除信道对输入密度算符$rho_(A')$的作用如下
#eqn("24.121",[$ rho_(A') arrow.r (1 - epsilon) rho_B + epsilon \| e chevron.r chevron.l e \|_B \, $])
：其中$epsilon ∈ [0 \, 1]$是擦除概率，而$\| e chevron.r_B$是一个擦除态，与任何输入态$rho$的支撑正交。


#thmbox("命题", "24.7.1", none)[ 设 $d_A$ 为量子擦除信道输入系统的维数。其量子容量为 量子擦除 擦除概率为 $epsilon$ 的通道在 $epsilon ∈ \[ 0 \, 1 \/ 2 \]$ 时等于 $(1 - 2 epsilon) log d_A$，否则等于零。 ]



#proofblock[量子擦除信道是反可降的#idxterm("不可降解通道") 对于$epsilon ∈ [1 \/ 2 \, 1]$。这可以从 习题 5.2.6 以及擦除信道对于$epsilon ∈ [0 \, 1 \/ 2]$ 是#idxterm("可降解信道")可降的事实得出（见习题 13.5.2）。从 习题 13.5.6 以及事实表明，如果 $cal(N)$ 是可反降的，那么 $cal(N)^(⊗ n)$ 也是可反降的，因此我们可以得出 $epsilon ∈ [1 \/ 2 \, 1]$ 的量子容量等于零。

为了确定 $epsilon ∈ [0 \, 1 \/ 2]$ 的量子容量，我们知道在这个范围内它是可退化的（参见习题 13.5.2），因此只需计算它的相干信息。我们可以以类似于命题 21.6.1 中的方法进行计算。考虑将一个纯的双方态 $phi.alt_(A A')$ 的一部分通过信道发送，产生输出 
#eqn("24.122",[$ sigma_(A B) ≡ (1 - epsilon) phi.alt_(A B) + epsilon phi.alt_A ⊗ \| e chevron.r chevron.l e \|_B . $])
。回想一下，Bob 可以对他的态应用以下幺正映射 $U_(B arrow.r B X)$: 
#eqn("24.123",[$ U_(B arrow.r B X) ≡ Pi_B ⊗ \| 0 chevron.r_X + \| e chevron.r chevron.l e \|_B ⊗ \| 1 chevron.r_X \, $])
，其中 $Pi_B$ 是输入态的支撑上的投影算符（对于量子比特，它就是 $\| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \|$）。应用这个幺正映射会得到状态 $sigma_(A B X)$，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(A B X)$], [$≡ U_(B arrow.r B X) sigma_(A B) U_(B arrow.r B X)^dagger$], text(size: 9.2pt)[(24.124)],
  [$$], [$= (1 - epsilon) phi.alt_(A B) ⊗ \| 0 chevron.r chevron.l 0 \|_X + epsilon phi.alt_A ⊗ \| e chevron.r chevron.l e \|_B ⊗ \| 1 chevron.r chevron.l 1 \|_X .$], text(size: 9.2pt)[(24.125)]
)
]
。相干信息 $I \( A chevron.r B X \)_sigma$ 等于 $I \( A chevron.r B \)_sigma$，因为熵在幺正映射 $U_(B arrow.r B X)$ 下不变。现在我们计算 $I \( A chevron.r B X \)_sigma$: 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B X \)_sigma$], [$= H \( B X \)_sigma - H \( A B X \)_sigma$], text(size: 9.2pt)[(24.126)],
  [$$], [$= H \( B \| X \)_sigma - H \( A B \| X \)_sigma$], text(size: 9.2pt)[(24.127)],
  [$$], [$= (1 - epsilon) [H \( B \)_phi.alt - H \( A B \)_phi.alt]$], text(size: 9.2pt)[],
  [$$], [$+ epsilon [H \( B \)_(\| e chevron.r chevron.l e \|) - H \( A B \)_(phi.alt_A ⊗ \| e chevron.r chevron.l e \|)]$], text(size: 9.2pt)[(24.128)],
  [$$], [$= (1 - epsilon) H \( B \)_phi.alt - epsilon [H \( A \)_phi.alt + H \( B \)_(\| e chevron.r chevron.l e \|)]$], text(size: 9.2pt)[(24.129)],
  [$$], [$= (1 - 2 epsilon) H \( A \)_phi.alt$], text(size: 9.2pt)[(24.130)],
  [$$], [$lt.eq (1 - 2 epsilon) log d_A .$], text(size: 9.2pt)[(24.131)]
)
]
。第一个等号来自相干信息的定义。 第二个等号由$phi.alt_A = "Tr"_(B X) {sigma_(A B X)}$、熵链式定律以及在两边都抵消$H \( X \)$来得出。第三个等号是因为$X$寄存器是一个经典寄存器，用来指示抹除是否发生。第四个等号由$H \( A B \)_phi.alt = 0$、$H \( B \)_(\| e chevron.r chevron.l e \|) = 0$和$H \( A B \)_(phi.alt_A ⊗ \| e chevron.r chevron.l e \|) = H \( A \)_phi.alt + H \( B \)_(\| e chevron.r chevron.l e \|)$推导出。第五个等号再次得出，因为$H \( B \)_(\| e chevron.r chevron.l e \|) = 0$通过收集项，以及$H \( A \)_phi.alt = H \( B \)_phi.alt$（$phi.alt_(A B)$是一个纯二分态）。最终不等式得出，因为系统$A$上的状态熵永远不大于$A$维数的对数。我们可以得出结论：最大纠缠态$Phi_(A A')$能够达到$epsilon ∈ [0 \, 1 \/ 2]$的量子抹除通道的量子容量，因为$H \( A \)_Phi = log d_A$。]




==== 24.7.2　振幅阻尼通道



我们现在计算振幅阻尼信道$cal(N)_("AD")$的量子容量#idxterm("振幅阻尼信道")。回想这个信道对输入量子比特处于状态$rho$时的作用如下
#eqn("24.132",[$ cal(N)_("AD") \( rho \) = A_0 rho A_0^dagger + A_1 rho A_1^dagger \, $])
： 其中，对于$gamma ∈ [0 \, 1]$，
#eqn("24.133",[$ A_0 ≡ \| 0 chevron.r chevron.l 0 \| + sqrt(1 - gamma) \| 1 chevron.r chevron.l 1 \| \, A_1 ≡ sqrt(gamma) \| 0 chevron.r chevron.l 1 \| . $])
 这里的发展类似于命题 21.6.2 证明中的发展。


#thmbox("命题", "24.7.2", none)[ 具有阻尼参数的幅度阻尼信道的量子容量 $gamma ∈ [0 \, 1]$ 等于以下
#eqn("24.134",[$ max_(p ∈ [0 \, 1]) h_2 \( \( 1 - gamma \) p \) - h_2 \( gamma p \) \, $])
 每当$gamma ∈ \[ 0 \, 1 \/ 2 \]$（回想一下$h_2 \( x \)$是二元进制时） 熵函数）。对于$gamma ∈ [1 \/ 2 \, 1]$，即量子容量 等于零。 ]



#proofblock[假设输入量子比特密度算符 $rho$ 在计算基下的矩阵表示为 
#eqn("24.135",[$ rho = mat(delim: "[", 1 - p, eta^(*); eta, p) . $])
。可以很容易验证，Bob 的密度算符的矩阵表示如下：
#eqn("24.136",[$ cal(N)_("AD") \( rho \) = mat(delim: "[", 1 - (1 - gamma) p, sqrt(1 - gamma) eta^(*); sqrt(1 - gamma) eta, (1 - gamma) p) \, $])
，并且通过计算元素 $"Tr"{ A_i rho A_j^dagger } \| i chevron.r chevron.l j \|$，我们可以得到 Eve 的密度算符的矩阵表示：
#eqn("24.137",[$ cal(N)_("AD")^c \( rho \) = mat(delim: "[", 1 - gamma p, sqrt(gamma) eta^(*); sqrt(gamma) eta, gamma p) \, $])
，其中 $cal(N)_("AD")^c$ 是 Eve 的互补信道。通过比较（24.136）和（24.137），我们可以看到 Eve 的信道是一个衰减振幅信道，衰减参数为 $1 - gamma$。可以验证该信道在 $gamma ∈ [1 \/ 2 \, 1]$ 时是不可降的 #idxterm("不可降解通道")，在 $gamma ∈ [0 \, 1 \/ 2]$ 时是可降的（_练习_：找出降解信道）。按照前一个命题中的相同推理，量子容量在 $gamma ∈ [1 \/ 2 \, 1]$ 时等于零，并且它等于优化后的 $gamma ∈ \[ 0 \, 1 \/ 2 \]$的相干信息。因此，我们现在关注后一种情况。$cal(N)_("AD")$的量子容量等于其相干信息：
#eqn("24.138",[$ Q \( cal(N)_("AD") \) = max_(phi.alt_(A A')) I \( A chevron.r B \)_sigma \, $])
，其中$phi.alt_(A A')$是某个纯双体输入态，并且$sigma_(A B) = cal(N)_("AD") \( phi.alt_(A A') \)$。我们需要确定最大化上述公式的输入密度算符作为$gamma$的函数。到目前为止，该优化取决于三个参数：$p$、$"Re"{eta}$和$"Im"{eta}$。我们可以证明，只需考虑对仅含$p$且$eta = 0$的优化即可。（24.138）中的公式也具有以下形式：
#eqn("24.139",[$ Q \( cal(N)_("AD") \) = max_rho [H \( cal(N)_("AD") \( rho \) \) - H \( cal(N)_("AD")^c \( rho \) \)] \, $])
，因为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B \)_sigma$], [$= H \( B \)_sigma - H \( A B \)_sigma$], text(size: 9.2pt)[(24.140)],
  [$$], [$= H \( cal(N)_("AD") \( rho \) \) - H \( E \)_sigma$], text(size: 9.2pt)[(24.141)],
  [$$], [$= H \( cal(N)_("AD") \( rho \) \) - H \( cal(N)_("AD")^c \( rho \) \)$], text(size: 9.2pt)[(24.142)],
  [$$], [$≡ I_("coh") \( rho \, cal(N)_("AD") \) .$], text(size: 9.2pt)[(24.143)]
)
]
。（24.139）中的两个熵仅依赖于（24.136）–（24.137）中两个密度算符的特征值，分别如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / 2 (1 plus.minus sqrt((1 - 2 (1 - gamma) p)^2 + 4 lr(|eta|)^2 (1 - gamma))) \,$], text(size: 9.2pt)[(24.144)],
  [$$], [$1 / 2 (1 plus.minus sqrt((1 - 2 gamma p)^2 + 4 lr(|eta|)^2 gamma)) .$], text(size: 9.2pt)[(24.145)]
)
]
。上述特征值的顺序为Bob和Eve。以上所有 特征值具有类似的形式，并且它们对 $eta$ 的依赖仅通过其幅值。因此，考虑 $eta ∈ bb(R)$ 就足够了（这消去了一个参数）。接下来，如果我们翻转 $eta$ 的符号，特征值不会改变（这相当于将原始状态 $rho$ 通过 $Z$ 旋转到 $Z rho Z$），因此，相干信息也不会改变：
#eqn("24.146",[$ I_("coh") \( rho \, cal(N)_("AD") \) = I_("coh") \( Z rho Z \, cal(N)_("AD") \) . $])
 根据上述关系以及对于 #idxterm("可降解信道") 可降解信道中输入密度算符的相干信息的凹性（定理 $med$ 13.5.2），以下不等式成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I_("coh") \( rho \, cal(N)_("AD") \)$], [$= 1 / 2 [I_("coh") \( rho \, cal(N)_("AD") \) + I_("coh") \( Z rho Z \, cal(N)_("AD") \)]$], text(size: 9.2pt)[(24.147)],
  [$$], [$lt.eq I_("coh") \( (rho + Z rho Z) \/ 2 \, cal(N)_("AD") \)$], text(size: 9.2pt)[(24.148)],
  [$$], [$= I_("coh") \( overline(Delta) \( rho \) \, cal(N)_("AD") \) \,$], text(size: 9.2pt)[(24.149)]
)
]
 其中 $overline(Delta)$ 是计算基下的完全退相干信道。这表明，在优化相干信息时，只考虑对角密度算符 $rho$ 是足够的。因此，其中的特征值在 （24.144）–（24.145）分别变成
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [${(1 - gamma) p \, 1 - (1 - gamma) p} \,$], text(size: 9.2pt)[(24.150)],
  [$$], [${gamma p \, 1 - gamma p} \,$], text(size: 9.2pt)[(24.151)]
)
]
，给出了命题陈述中的最终表达式。]



#exer("24.7.1")[ 考虑去相干信道：$rho arrow.r (1 - p \/ 2) rho + \( p \/ 2 \) Z rho Z$。证明其量子容量等于$1 - h_2 \( p \/ 2 \)$，其中$p$是去相干参数。 ]




=== 24.8　关于量子容量的讨论



量子容量对于#idxterm("可降解信道")可退化信道这一类特别良好且易于理解。因此，我们不应对这一类信道抱有任何惊讶。如果一个信道不是可退化的，目前我们无法对其量子容量的确切数值做出太多判断，但对非可退化信道的研究在量子香农理论中引出了许多惊讶的现象，本节将讨论其中两种惊讶。第一种是去极化信道的相干信息的超加性，第二种是一个引人注目的现象，称为量子容量的	_超激活_，即两个单独量子容量为零的信道可以组合成一个量子容量非零的信道。



==== 24.8.1　相干信息的超加性



回想一下，#idxterm("去极化信道")去极化#idxterm("相干信息！一个通道！超加性")信道$cal(N)^(upright("D"))$以概率$1 - p$传输其输入，并以概率$p ∈ [0 \, 1]$将其替换为最大混合态$pi$：
#eqn("24.152",[$ cal(N)^(upright("D")) \( rho \) = \( 1 - p \) rho + p pi . $])
 我们关注该信道输入和输出为量子比特的情况。去极化信道是一个不可退化量子信道的例子。#footnote[Smith 和 Smolin（2007）给出了判断信道是否可退化的明确条件。] 因此，我们可能会预期它在量子容量方面表现出一些奇怪的行为。事实上，已知当信道变得非常嘈杂时，其相干信息严格地是超加性的：
#eqn("24.153",[$ 5 Q \( cal(N)^(upright("D")) \) < Q \( \( cal(N)^(upright("D")) \)^(⊗ 5) \) . $])
 我们如何证明这一结果是正确的呢？首先，我们可以计算该信道在一次信道使用下的相干信息。可以 证明最大纠缠态 $Phi_(A A')$ 对于所有相干信息非负的值最大化了信道相干信息 $Q \( cal(N)^(upright("D")) \)$。要看出这一点，可以考虑到去极化信道是单位协变的，因此对于任意单位算符 $U$ 和任意量子比特输入密度算符 $rho$，都有 $cal(N)^(upright("D")) \( U rho U^dagger \) = U cal(N)^(upright("D")) \( rho \) U^dagger$。因此，为了优化 $cal(N)^(upright("D"))$ 的相干信息，仅需考虑形式为 $sqrt(mu) \| 00 chevron.r_(A A') + sqrt(1 - mu) \| 11 chevron.r_(A A')$ 的态，其中 $mu ∈ [0 \, 1]$。对所有此类态进行数值优化得到图 24.3 的图示，显示最大纠缠态（$mu = 1 \/ 2$）对于所有相干信息非负的去极化参数值 $p$ 是最优的，而对于其它值，具有 $mu = 0$ 的积态是最优的。
#fig("24.3", [该图绘制了去极化信道的最大相干信息（虚线）与去极化参数$p ∈ [0 \, 1]$的关系。它还绘制了优化相干信息取值的状态的值$mu ∈ [0 \, 1]$（实线）与去极化参数$p$的关系，考虑形式为$sqrt(mu) \| 00 chevron.r_(A A') + sqrt(1 - mu) \| 11 chevron.r_(A A')$的状态。图中表明，对于所有相干信息大于零的值，最大值在$mu = 1 \/ 2$（最大纠缠态）处取得，其他情况下则为$mu = 0$。])[#image("/figures/F12438.png", width: 80%)]
 因此，我们可以按如下方式计算相干信息：
#eqn("24.154",[$ Q \( cal(N)^(upright("D")) \) = H \( B \)_Phi - H \( A B \)_(cal(N)^(upright("D")) \( Phi \)) = 1 - H \( A B \)_(cal(N)^(upright("D")) \( Phi \)) \, $])
 其中 $H \( B \)_Phi = 1$ 是因为在输入到信道的是最大纠缠态的一个部分时，Bob 系统上的输出状态是最大混合态。为了计算 $H \( A B \)_(cal(N)^(upright("D")) \( Phi \))$，注意 $A B$ 上的状态是 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\( 1 - p \) Phi_(A B) + p pi_A ⊗ pi_B$], [$= \( 1 - p \) Phi_(A B) + p / 4 I_(A B)$], text(size: 9.2pt)[(24.155)],
  [$$], [$= \( 1 - p \) Phi_(A B) + p / 4 ([I_(A B) - Phi_(A B)] + Phi_(A B))$], text(size: 9.2pt)[(24.156)],
  [$$], [$= (1 - frac(3 p, 4)) Phi_(A B) + p / 4 (I_(A B) - Phi_(A B)) .$], text(size: 9.2pt)[(24.157)]
)
]
 由于 $Phi_(A B)$ 和 $I_(A B) - Phi_(A B)$ 正交，该状态的特征值是 $1 - 3 p \/ 4$，其重数为一，以及 $p \/ 4$，其重数为三。因此，熵 $H \( A B \)_(cal(N)^(upright("D")) \( Phi \))$ 是 
#eqn("24.158",[$ H \( A B \)_(cal(N)^(upright("D")) \( phi.alt \)) = - (1 - frac(3 p, 4)) log (1 - frac(3 p, 4)) - frac(3 p, 4) log (p / 4) \, $])
，而单份相干信息的最终表达式为 
#eqn("24.159",[$ Q \( cal(N)^(upright("D")) \) = 1 + (1 - frac(3 p, 4)) log (1 - frac(3 p, 4)) + frac(3 p, 4) log (p / 4) . $])


传输量子数据的另一种策略是使用五量子比特重复码对最大纠缠态的一份进行编码：
#eqmulti("24.160",[$ 1 / sqrt(2) (\| 00 chevron.r_(A A_1) + \| 11 chevron.r_(A A_1))\
arrow.r 1 / sqrt(2) (\| 000000 chevron.r_(A A_1 A_2 A_3 A_4 A_5) + \| 111111 chevron.r_(A A_1 A_2 A_3 A_4 A_5)) \, $])
，并计算以下关于将系统$A_1 dots.h.c A_5$通过信道后的状态所得的相干信息：
#eqn("24.161",[$ 1 / 5 I \( A chevron.r B_1 B_2 B_3 B_4 B_5 \) . $])
（我们将上述相干信息按五进行归一化，以便公平比较实现该速率的编码和实现（24.159）中速率的编码。）我们知道，通过将量子容量定理的直接部分应用于信道$\( cal(N)^(upright("D")) \)^(⊗ 5)$，可以实现（24.161）中的速率，从操作上看，这一策略相当于将随机量子码与五量子比特重复码进行级联。值得注意的结果是，当信道变得非常嘈杂时，这种级联策略可以超过单次拷贝相干信息。 图 24.4 表明，即使单拷贝相干信息在（24.159）中消失，串联策略仍具有正的相干信息。这证明了相干信息的超加性。
#fig("24.4", [图中绘制了（24.159）（两图底部曲线）和（24.161）（两图中顶部曲线）中相干信息与去极化噪声参数$p$的关系。左图为线性刻度，右图为对数尺度。左图的显著特征是，当信道无噪声时，上曲线的量子数据率为1，下曲线的量子数据率为1/5（后者速率适用于五量子比重复码）。当$p$接近0.25时，两种数据率都会变小，但右图显示，即使随机编码策略的速率为零，重复码串接策略仍能获得正的相干信息。这是一个通道的示例，对于 相干信息可以是超加性的。])[#image("/figures/F12439.png", width: 90%)]


为什么会出现这种现象？最简单（尽管可能并不完全令人满意）的解释是，它源于一种被称为_简并_的现象。考虑一个用重复码编码的量子比特$alpha \| 0 chevron.r + beta \| 1 chevron.r$：
#eqn("24.162",[$ alpha \| 00000 chevron.r + beta \| 11111 chevron.r . $])
如果发生“错误”$Z_1 ⊗ Z_2$，实际上对该状态没有影响。对于其他两量子比特组合的$Z$错误也是如此。当信道噪声较低时，由于这些两量子比特错误组合不太可能发生，码对这些错误的简并性帮助不大。然而，当信道变得非常嘈杂时，这些错误更可能发生，而重复码的简并性所带来的帮助可以抵消速率的损失。

也许奇怪的是，去极化信道的相干信息表现出这样的行为。这个信道看起来足够简单，我们可以说，实现该信道无需辅助和使用纠缠辅助的经典容量的策略都是非常“经典”的策略。回想一下，实现无需辅助的经典容量的最佳策略是通过从某个正交基中均匀随机选择状态来生成随机码，而接收方在同一正交基中测量每个信道输出。为了实现纠缠辅助的经典容量，我们通过均匀随机选择贝尔态来选择随机码，接收方在贝尔基中测量每个信道输出及其持有的每个纠缠态的部分。两者

这些结果是由各自容量的可加性得出的。尽管有这些其他结果，实现去极化通道量子容量的最佳策略仍然知之甚少。



==== 24.8.2　量子容量的超激活



Perhaps the#idxterm("超激活") most startling result in quantum communication is a phenomenon known as #emph("superactivation"). Suppose that Alice is connected to Bob by a quantum channel $cal(N)_1$ with zero capacity for transmitting quantum data. Also, suppose that there is some other zero quantum capacity channel $cal(N)_2$ connecting them. Intuitively, we would expect that Alice should not be able to transmit quantum data reliably over the tensor-product channel $cal(N)_1 ⊗ cal(N)_2$. That is, using these channels in parallel seems like it should not give any advantage over using the individual channels alone if they are both individually useless for quantum data transmission (this is the intuition that we have whenever a capacity formula is additive). But two examples of zero-capacity channels are

已知它们可以彼此_超级激活_，使得联合通道具有非零的量子容量。这如何可能？

首先，考虑一个50%的量子擦除信道$med cal(N)_1$，它以概率1/2传输其输入态，以概率1/2将其替换为正交的擦除态。正如我们之前通过不可克隆定理所论证的，这样的信道在可靠发送量子数据方面的容量为零（另见命题24.7.1）。现在考虑其他信道$cal(N)_2$。下列定理指出，联合信道$cal(N)_1 ⊗ cal(N)_2$的相干信息至少等于$cal(N)_2$单独的私人信息的一半。


#thmbox("定理", "24.8.1", none)[ 设 ${ p_X \( x \) \, rho_(A_2)^x }$ 为信道 $cal(N)_2$ 的输入集合，设 $cal(N)_1$ 为 50% 擦除信道。则存在一个纯态 $phi_(R A_1 A_2)$，使得联合信道 $cal(N)_1 ⊗ cal(N)_2$ 的相干信息 $H \( B_1 B_2 \) - H \( E_1 E_2 \)$ 等于第二个信道的私有信息 $I \( X \; B_2 \) - I \( X \; E_2 \)$ 的一半：
#eqn("24.163",[$ H \( B_1 B_2 \)_omega - H \( E_1 E_2 \)_omega = 1 / 2 [I \( X \; B_2 \)_rho - I \( X \; E_2 \)_rho] \, $])
 其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$omega_(R B_1 B_2 E_1 E_2)$], [$≡ \( cal(U)_(A_1 arrow.r B_1 E_1)^(cal(N)_1) ⊗ cal(U)_(A_2 arrow.r B_2 E_2)^(cal(N)_2) \) (phi_(R A_1 A_2)) \,$], text(size: 9.2pt)[(24.164)],
  [$rho_(X B_2 E_2)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A_2 arrow.r B_2 E_2)^(cal(N)_2) \( rho_(A_2)^x \) \,$], text(size: 9.2pt)[(24.165)]
)
]
，并且 $U_(A_1 arrow.r B_1 E_1)^(cal(N)_1)$ 与 $U_(A_2 arrow.r B_2 E_2)^(cal(N)_2)$ 分别是 $cal(N)_1$ 和 $cal(N)_2$ 的等距扩展。这意味着 
#eqn("24.166",[$ Q \( cal(N)_1 ⊗ cal(N)_2 \) gt.eq P \( cal(N)_2 \) \/ 2 . $])


]



#proofblock[考虑对应于集合 ${ p_X \( x \) \, rho_(A_2)^x }$ 的下列经典-量子态:
#eqn("24.167",[$ rho_(X A_2) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A_2)^x . $])
 设 $rho_(X B_2 E_2) ≡ cal(U)_(A_2 arrow.r B_2 E_2)^(cal(N)_2) \( rho_(X A_2) \)$。该态的一个纯化为 
#eqn("24.168",[$ \| phi chevron.r_(X A_1 A_2) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(A'_1) \| phi.alt_x chevron.r_(A_1^('') A_2) \, $])
，其中我们将 $A_1 ≡ A'_1 A_1^('')$ 进行识别，并且每个 $\| phi.alt_x chevron.r_(A_1^('') A_2)$ 是 $rho_(A_2)^x$ 的纯化，因此态 $\| phi chevron.r_(X A_1 A_2)$ 是 $rho_(X A_2)$ 的纯化。设 $\| phi chevron.r_(X B_1 E_1 B_2 E_2)$ 为通过张量积通道 $cal(U)_(A_1 arrow.r B_1 E_1)^(cal(N)_1) ⊗ cal(U)_(A_2 arrow.r B_2 E_2)^(cal(N)_2)$ 发送 $A_1$ 和 $A_2$ 后得到的态。识别系统 $B_1 ≡ B'_1 B_1^('')$ 和 $E_1 ≡ E'_1 E_1^('')$，我们可以通过回忆擦除通道在（24.6）中的等距扩展来将此态写为:
#eqmulti("24.169",[$ \| phi chevron.r_(X B_1 E_1 B_2 E_2) ≡ 1 / sqrt(2) ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(B'_1) \| phi.alt_x chevron.r_(B_1^('') B_2 E_2) \| e chevron.r_(E_1)\
+ 1 / sqrt(2) ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(E'_1) \| phi.alt_x chevron.r_(E_1^('') B_2 E_2) \| e chevron.r_(B_1) . $])
 回忆 Bob 可以对 $B_1$ 执行形式如（24.123）中的等距变换，以识别他收到的是态还是擦除符号，并设 $Z_B$ 为指示结果的标志寄存器。Eve 也可以执行相同操作，设 $Z_E$ 指示她的标志寄存器。

得到的状态如下：
#eqmulti("24.170",[$ \| psi chevron.r_(X B_1 E_1 B_2 E_2 Z_B Z_E) ≡ 1 / sqrt(2) \| psi^0 chevron.r_(X B_1 E_1 B_2 E_2) \| 0 chevron.r_(Z_B) \| 1 chevron.r_(Z_E)\
+ 1 / sqrt(2) \| psi^1 chevron.r_(X B_1 E_1 B_2 E_2) \| 1 chevron.r_(Z_B) \| 0 chevron.r_(Z_E) \, $])
 其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| psi^0 chevron.r_(X B_1 E_1 B_2 E_2)$], [$≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(B'_1) \| phi.alt_x chevron.r_(B_1^('') B_2 E_2) \| e chevron.r_(E_1) \,$], text(size: 9.2pt)[(24.171)],
  [$\| psi^1 chevron.r_(X B_1 E_1 B_2 E_2)$], [$≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(E'_1) \| phi.alt_x chevron.r_(E_1^('') B_2 E_2) \| e chevron.r_(B_1) .$], text(size: 9.2pt)[(24.172)]
)
]
 然后我们可以评估通过擦除信道发送系统 $A_1$ 和通过其他信道 $cal(N)_2$ 发送 $A_2$ 后所得到状态的相干信息：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$H \( B_1 B_2 \)_phi - H \( E_1 E_2 \)_phi$], text(size: 9.2pt)[],
  [$$], [$= H \( B_1 Z_B B_2 \)_psi - H \( E_1 Z_E E_2 \)_psi$], text(size: 9.2pt)[(24.173)],
  [$$], [$= H \( B_1 B_2 \| Z_B \)_psi + H \( Z_B \)_psi - H \( E_1 E_2 \| Z_E \)_psi - H \( Z_E \)_psi$], text(size: 9.2pt)[(24.174)],
  [$$], [$= H \( B_1 B_2 \| Z_B \)_psi - H \( E_1 E_2 \| Z_E \)_psi$], text(size: 9.2pt)[(24.175)],
  [$$], [$= 1 / 2 [H \( B_1 B_2 \)_(psi^0) + H \( B_2 \)_(psi^1)] - 1 / 2 [H \( E_2 \)_(psi^0) + H \( E_1 E_2 \)_(psi^1)]$], text(size: 9.2pt)[(24.176)],
  [$$], [$= 1 / 2 [H \( X E_2 \)_(psi^0) + H \( B_2 \)_(psi^1)] - 1 / 2 [H \( E_2 \)_(psi^0) + H \( X B_2 \)_(psi^1)]$], text(size: 9.2pt)[(24.177)],
  [$$], [$= 1 / 2 [H \( X E_2 \)_rho + H \( B_2 \)_rho] - 1 / 2 [H \( E_2 \)_rho + H \( X B_2 \)_rho]$], text(size: 9.2pt)[(24.178)],
  [$$], [$= 1 / 2 [I \( X \; B_2 \)_rho - I \( X \; E_2 \)_rho] .$], text(size: 9.2pt)[(24.179)]
)
]
 第一个等号成立是因为 Bob 和 Eve 可以执行同构变换来识别他们收到的是状态还是擦除标志。第二个等号成立是因为熵的链式规则，第三个等号成立是因为对于 50% 擦除信道，标志寄存器 $Z_B$ 和 $Z_E$ 的熵相等。第四个等号成立是因为当对另一个 $Z$ 寄存器进行迹运算时，寄存器 $Z_B$ 和 $Z_E$ 是经典的，因此我们可以将条件熵评估为统一的凸和

不同的可能性：Bob 是否获取了传输的状态，以及 Eve 是否获取了传输的状态。第五个等式成立是因为状态 $psi^0$ 和 $psi^1$ 是纯的。第六个等式成立是因为 $psi_(X E_2)^0 = rho_(X E_2)$、$psi_(B_2)^1 = rho_(B_2)$、$psi_(E_2)^0 = rho_(E_2)$ 和 $psi_(X B_2)^1 = rho_(X B_2)$。最后一个等式由量子互信息的定义得出。]


凭借上述定理，我们需要找到一个量子信道的例子，该信道具有零量子容量，但存在一个集合可以记录非零的私密信息。如果这样的信道存在，我们可以将其与50%的擦除信道结合，以在联合信道中实现非零的相干信息（从而实现非零的量子容量）。实际上，这样的信道确实存在，它被称为纠缠束缚信道。它能够生成私有经典通信，但无法传输量子信息（读者可参见Horodecki等人（1996）；Horodecki（1997）了解关于这些信道的更多细节）。因此，50%的擦除信道和纠缠束缚信道可以相互超激活。

超激活这一令人震惊的现象对量子数据传输具有重要意义。首先，它意味着量子信道传输量子信息的能力取决于其使用的上下文。例如，如果存在其他看似无用的信道，可能有可能传输比单独使用这些信道时更多的量子信息。其次，更重要的是对于量子香农理论，它意味着无论最终找到什么公式来描述量子容量（除了定理 24.3.1 中的正则化相干信息之外的某种描述），在某些情况下它应该是强非加性的（以超激活的意义上的强非加性）。也就是说，假设 $Q^(?) \( cal(N) \)$ 是某个未知的量子容量公式，$cal(N)$ 是，而 $Q^(?) \( cal(M) \)$ 是 相同的公式表征了$cal(M)$的量子容量。然后，这个公式在某些情况下通常应该是强非加性的：
#eqn("24.180",[$ Q^(?) \( cal(N) ⊗ cal(M) \) > Q^(?) \( cal(N) \) + Q^(?) \( cal(M) \) . $])
 超激活的发现使我们意识到，目前我们距离理解量子信道上的可靠量子通信速率，比我们曾经想象的要远得多。



=== 24.9　纠缠提纯



我们以本章的结束， #idxterm("纠缠提纯") 通过将定理 24.3.1 中直接编码部分的技术最终应用于纠缠提取任务来收尾。纠缠提取是一种协议，其中 Alice 和 Bob 从某些双体态的许多副本开始 $rho_(A B)$。他们试图通过使用局部操作和从 Alice 到 Bob 的前向经典通信，以某个正的速率从中提取 ebit。如果该状态是纯态，那么 Alice 和 Bob 应该简单地执行第 19 章中的纠缠浓缩协议，在这种情况下不需要前向经典通信。否则，他们可以执行以下定理证明中给出的协议。


#thmbox("定理", "24.9.1", [Devetak–Winter])[ 假设 Alice 和 Bob 共享状态 $rho_(A B)^(⊗ n)$，其中 $n$ 是任意大的正整数。 如果允许从 Alice 到 Bob 的前向经典通信，那么他们可以以速率 $I \( A chevron.r B \)_rho$ 提取 ebit。 ]


我们应该提到，我们已经使用推论 22.4.2 中给出的协议证明了上述定理中的陈述。然而，利用本章的技术来证明纠缠提纯协议的存在仍然是有益的。


#proofblock[假设 Alice 和 Bob 从一个一般的双分量状态 $rho_(A B)$ 开始，并且它的纯化为 $psi_(A B E)$。我们可以将该纯化写成 Schmidt 形式如下：
#eqn("24.181",[$ \| psi chevron.r_(A B E) ≡ ∑_(x ∈ cal(X)) sqrt(p_X \( x \)) \| x chevron.r_A ⊗ \| psi_x chevron.r_(B E) . $])
 上述状态的第 $n$ 次扩展为 
#eqn("24.182",[$ \| psi chevron.r_(A^n B^n E^n) ≡ ∑_(x^n ∈ cal(X)^n) sqrt(p_(X^n) \( x^n \)) \| x^n chevron.r_(A^n) ⊗ \| psi_(x^n) chevron.r_(B^n E^n) . $])
 协议开始于 Alice 执行由类型投影算符给出的类型类测量（回忆一下（15.118）中典型投影算符可分解为类型类投影算符的和）：
#eqn("24.183",[$ Pi_t^n ≡ ∑_(x^n ∈ T_t^(X^n)) \| x^n chevron.r chevron.l x^n \| . $])
 如果测量得到的类型不是典型类型，则 Alice 中止协议（此结果出现的概率可以任意小）。如果是典型类型，则他们可以进一步考虑一个特定类型类 $t$ 上的编码，其结构如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$L M K$], [$≈ lr(|T_t|) ≈ 2^(n H \( X \)) \,$], text(size: 9.2pt)[(24.184)],
  [$K$], [$≈ 2^(n I \( X \; E \)) \,$], text(size: 9.2pt)[(24.185)],
  [$M K$], [$≈ 2^(n I \( X \; B \)) \,$], text(size: 9.2pt)[(24.186)]
)
]
 其中 $t$ 是类型类，并且熵是针对以下去相位状态计算的：
#eqn("24.187",[$ ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| psi_x chevron.r chevron.l psi_x \|_(B E) . $])
 由此可得 $M ≈ 2^(n (I \( X \; B \) - I \( X \; E \))) = 2^(n [H \( B \) - H \( E \)])$ 和 $L ≈ 2^(n H \( X \| B \))$。我们将码字标记为 $x^n \( l \, m \, k \)$，其中 $x^n \( l \, m \, k \) ∈ T_t$。因此，我们改为操作从类型类测量得到的以下状态 $\| tilde(psi)_t chevron.r_(A^n B^n E^n)$：
#eqn("24.188",[$ \| tilde(psi)_t chevron.r_(A^n B^n E^n) ≡ 1 / sqrt(lr(|T_t|)) ∑_(x^n ∈ T_t) \| x^n chevron.r_(A^n) ⊗ \| psi_(x^n) chevron.r_(B^n E^n) . $])
。该协议如下进行。Alice 首先对系统 $A^n$ 进行不完全测量，其测量算符如下：
#eqn("24.189",[$ {Gamma_l ≡ ∑_(m \, k) \| m \, k chevron.r chevron.l x^n \( l \, m \, k \) \|_(A^n)}_l . $])
。该测量将上述状态塌缩如下：
#eqn("24.190",[$ 1 / sqrt(M K) ∑_(m \, k) \| m \, k chevron.r_(A^n) ⊗ \|psi_(x^n \( l \, m \, k \))⟩_(B^n E^n) . $])
。Alice 将 $l$ 中的经典信息传给 Bob，使用 $n H \( X \| B \)$ 位经典信息。Bob 需要知道 $l$，这样他才能了解他们正在操作的码。然后 Bob 构造以下保形变换，一个类似于（24.28）中相干 POVM 的测量（由用于私有经典通信码的 POVM 构造）：
#eqn("24.191",[$ ∑_(m \, k) sqrt(Lambda_(B^n)^(m \, k)) ⊗ \| m \, k chevron.r_B . $])
。在执行上述相干 POVM 后，状态接近下列状态 一：
#eqn("24.192",[$ 1 / sqrt(M K) ∑_(m \, k) \| m \, k chevron.r_(A^n) ⊗ \| m \, k chevron.r_B \|psi_(x^n \( l \, m \, k \))⟩_(B^n E^n) . $])
 爱丽丝随后在傅里叶变换基底下测量$k$寄存器：⟦D12600。爱丽丝执行此测量，是因为她希望鲍勃和伊芙保持在$k$变量中的纠缠状态。该测量得出的状态为
#eqn("24.194",[$ 1 / sqrt(M K) ∑_(m \, k) \| m chevron.r_(A^n) ⊗ e^(i 2 pi k s \/ K) \| m \, k chevron.r_B \|psi_(x^n \( l \, m \, k \))⟩_(B^n E^n) . $])
 爱丽丝随后使用$n I \( X \; E \)$位将$s$变量传达给鲍勃。鲍勃随后对寄存器中$B$的$k$变量施加相位变换
#eqn("24.195",[$ Z^dagger \( s \) = ∑_k e^(- i 2 pi s k \/ K) \| k chevron.r chevron.l k \| \, $])
，其中D12602⟧位于寄存器$B$中的$k$变量上。所得状态为
#eqn("24.196",[$ 1 / sqrt(M K) ∑_(m \, k) \| m chevron.r_(A^n) ⊗ \| m \, k chevron.r_B \|psi_(x^n \( l \, m \, k \))⟩_(B^n E^n) . $])
 然后他们按照协议最后步骤（24.45）–（24.52）从定理24.3.1的直接编码部分继续，提取出一个接近最大纠缠状态的状态，形式为
#eqn("24.197",[$ 1 / sqrt(M) ∑_m \| m chevron.r_(A^n) ⊗ \|m⟩_B \, $])
，其速率等于$(log M) \/ n = H \( B \) - H \( E \)$。]



#exer("24.9.1")[ 认为上述协议无法像 推论 22.4.2 中的议定书。 ]




=== 24.10　历史与延伸阅读



量子容量定理有着悠久的历史，并导致了量子信息理论中的许多重要发现。Shor（1995）在他关于量子纠错的开创性论文中首次提出了寻找量子信道量子容量的问题。DiVincenzo 等人（1998）通过将随机码与重复码串联，证明了去极化信道的相干信息是超加性的（事后看来，这一结果非常了不起，因为当时甚至都不知道相干信息）。Smith 和 Smolin（2007）后来将这一结果扩展，表明相干信息对于多个 Pauli 信道的例子是强超加性的。Schumacher 和 Nielsen（1996）证明了相干信息遵循量子数据处理不等式，就像经典数据处理一样。 互信息的不等式。Schumacher 和 Westmoreland（1998）开始建立私人通信与量子通信之间的联系。Bennett 等人（1996c）Bennett、DiVincenzo、Smolin 和 Wootters（）以及 Barnum 等人（2000）证明了前向经典通信无法增加量子容量。在同一篇论文中，Bennett 等人（1996c）Bennett、DiVincenzo、Smolin 和 Wootters（）提出了纠缠提纯的概念，这与量子容量有联系。

Schumacher（1996）；Schumacher 和 Nielsen（1996）；Barnum 等（1998）；Barnum 等（2000）在一系列论文中对量子容量定理取得了重要进展，这些论文确立了量子容量的相干信息上界。Lloyd（1997）、Shor（2002b）和 Devetak（2005）通常被认为证明了量子容量的相干信息下界，尽管检视 Lloyd 的证明会发现，它可能不如后两者的证明严谨。Shor（2002b）在一次讲座中给出了下界的证明，尽管他从未在期刊上发表这项证明。后来，Hayden 等（2008b）Hayden、Shor 和 Winter 发表了一篇论文，详细说明了他们认为的量子容量定理的证明。 在精神上接近 Shor (2002b) 的证明（）。在 Shor 的证明之后，Devetak（2005）通过分析来自私有经典码字的叠加，提供了量子容量下界的详细证明。这正是我们在本章中采用的方法。我们还应提到，Hamada（2005）展示了如何通过使用随机稳定子码对某些输入态实现相干信息，而 Harrington 和 Preskill（2001）则展示了如何针对非常特定类型的信道实现相干信息速率。

Gottesman（1997）建立了量子纠错的稳定子形式。我们在本章对稳定子码的讨论紧密地遵循了Smith（2006）博士论文中的发展。

另一种证明量子容量定理 #idxterm("解耦方法") 的方法被称为解耦方法（Hayden 等人 (2008a)Hayden、Horodecki、Winter 和 Yard）。这种方法利用了 Schumacher 和 Westmoreland（2002）引入的一个基本概念。假设参考系、Bob 和 Eve 在 Alice 通过一个有噪声的通道传输她与参考系共享的纠缠部分后，拥有一个三方纯纠缠态 $\| psi chevron.r_(R B E)$。那么，如果参考系统和 Eve 系统上的约化态 $psi_(R E)$ 近似解耦，即 
#eqn("24.198",[$ lr(bar.v.double psi_(R E) - psi_R ⊗ sigma_E bar.v.double)_1 lt.eq epsilon \, $])
，其中 $sigma_E$ 是任意态，这意味着 Bob 可以解码 Alice 打算发送给他的量子信息。这是为什么呢？假设该态完全解耦。那么其中一种纯化为 状态 $psi_(R E)$ 是他们在信道作用之后共享的状态 $\| psi chevron.r_(R B E)$。另一个 $psi_(R E) = psi_R ⊗ sigma_E$ 的纯化是 
#eqn("24.199",[$ \| psi chevron.r_(R B_1) ⊗ \|sigma⟩_(B_2 E) \, $])
，其中 $\| psi chevron.r_(R B_1)$ 是 Alice 通过信道发送的原始状态，$\|sigma⟩_(B_2 E)$ 是纯化环境状态 $sigma_E$ 的其他某个状态。由于所有纯化都通过等距变换相关，并且由于 Bob 拥有 $R$ 和 $E$ 的纯化，因此存在某个单位变换 $U_(B arrow.r B_1 B_2)$ 使得 
#eqn("24.200",[$ U_(B arrow.r B_1 B_2) \| psi chevron.r_(R B E) = \| psi chevron.r_(R B_1) ⊗ \|sigma⟩_(B_2 E) . $])
。这个单位变换就是 Bob 的解码器！因此，解耦条件意味着 Bob 的解码器是存在的，所以只需要证明存在一个将参考系统与环境解耦的编码器即可。简而言之，量子力学的结构允许以这种方式证明量子容量定理。

许多研究人员现在在各种情境中利用了解耦方法。这个方法在 Devetak 的量子容量定理证明中是隐含的（Devetak, 2005）。Horodecki 等人（2005）；Horodecki 等人（2007）利用它证明了状态合并协议的存在性。Yard 和 Devetak（2009）以及 Ye 等人（2008）在他们的状态重分配协议证明中使用了它。Dupuis 等人（2010）使用这一方法证明了广播信道纠缠辅助量子容量的最佳已知表征。Dupuis 的论文及后续工作将这一解耦方法推广到传统独立同分布（i.i.d.）设置之外的情境（Dupuis, 2010；Dupuis 等人, 2014）。Datta 及其同事也应用了这一方法。 在各种情境中采用的方法（Buscemi 和 Datta, 2010；Datta 和 Hsieh, 2011；Datta 和 Hsieh, 2013），Wilde 和 Hsieh（2010）使用该方法研究了利用噪声信道和噪声态的量子通信。

Bennett 等人（1997）发现了擦除信道的量子容量，Giovannetti 和 Fazio（2005）计算了振幅阻尼信道的量子容量。Smith 和 Yard（2008）展示了超激活，后来又展示了在实验室中更容易实现的信道的超激活（Smith 等人，2011）。Devetak 和 Winter（2005）证明了相干信息在纠缠提纯中是可实现的。Cubitt 等人（2015）以及 Elkouss 和 Strelchuk（2015）展示了一个显著的超加性效应，这表明确定任意信道的量子容量需要一个正则化的表达式。

关于误差指数、强反律以及量子容量的二阶刻画，也有一些研究结果（关于这些术语的含义，请参见第20.7节）。Berta 等人（2013）证明了一个被称为量子信道纠缠消耗的量是量子通信的强反律速率。Morgan 和 Winter（2014）为可降解信道的量子容量建立了他们所谓的“相当强的反律”，这意味着当通信速率从低于量子容量变为高于量子容量时，保真度会出现从1到$1 \/ 2$的急剧变化（这是在多次使用信道的极限下）。Wilde 和 Winter（2014）证明了，当通信速率超过量子容量时，随机选择的编码... 量子擦除信道的容量导致保真度随着信道使用次数的增加而呈指数级快速下降（然而，强反定理将证明这种行为对所有编码都成立）。Tomamichel 等人（2017）证明了一种称为 Rains 上限的量（在 Rains（2001）中定义——另见 Audenaert 等人（2002）的后续工作）是任意信道的量子通信的强反定率，这反过来又建立了任意去相干信道的强反定理。

Beigi 等人（2015）和 Tomamichel 等人（2015）建立了量子容量的二阶可实现性刻画。Beigi 等人（2015）通过使用“Petz 恢复映射”解码器实现，而 Tomamichel 等人（2015）则利用 Morgan 和 Winter（2014）的去耦定理版本实现。Tomamichel 等人（2015）还通过使用 Rains 界给出了量子通信的二阶对偶界，并且他们获得了去相干信道的量子通信的精确二阶刻画。
