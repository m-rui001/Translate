#import "../template.typ": *
== 第 22 章　利用有噪资源的相干通信

本章展示了来自第7章的相干通信#idxterm("连贯的交流")的威力以及前一章用于纠缠辅助经典编码的特定协议。回想一下，#idxterm("相干密集编码")相干密集编码是密集编码协议的一个版本，其中发送方和接收方以相干方式执行其所有步骤。#footnote[以相干方式执行协议意味着我们用受控幺正代替条件幺正，用受控门代替测量（例如，比较图6.2和图7.3）。] 由于我们前一章的纠缠辅助经典编码协议实际上只是一个华丽的密集编码协议，发送方和接收方可以以相干方式执行其每一步，从而生成一个纠缠辅助相干编码协议。然后，通过利用两者的事实 相干比特等价于一个量子比特和一个纠缠比特，我们得到了一个纠缠辅助量子编码的协议，该协议在完成这一任务时消耗的纠缠远少于天真的策略。接下来，我们将该纠缠辅助量子编码协议与纠缠分发（第 6.2.1 节）相结合，并得到一个以渠道相干信息为速率的量子通信协议（第 13.5 节）。这系列步骤展示了第 24 章中量子容量定理直接部分的另一种证明。

纠缠辅助经典通信是超密编码的一种推广，其中无噪声量子比特通道变为任意有噪声的量子通道，而无噪声的纠缠比特仍保持无噪声。超密编码的另一种推广是一种名为#idxterm("嘈杂超密编码")_有噪声超密编码_的协议，其中共享纠缠变为共享有噪声状态$rho_(A B)$，而无噪声量子比特通道保持无噪声。有趣的是，我们在本章中使用的有噪声超密编码协议，本质上等价于上一章用于纠缠辅助经典通信的协议，只是对不同的环境做了一些小的修改。我们还可以构建有噪声超密编码的相干版本，从而导致 我们称之为_相干态转移_的协议。相干态转移不仅完成了在Alice和Bob之间生成相干通信的任务，而且还允许Alice将她所占的状态$rho_(A B)$转移给Bob。通过将相干态转移与相干通信恒等式以及量子传送结合，我们分别得到了量子辅助态转移和经典辅助态转移的协议。后者协议给条件量子熵$H \( A \| B \)_rho$提供了操作上的解释——如果它为正，则该协议以$H \( A \| B \)_rho$的速率消耗纠缠；如果它为负，则该协议以$\| H \( A \| B \)_rho \|$的速率生成纠缠。

本章的最后部分表明，我们用于纠缠辅助经典通信的特定协议比第一段所暗示的更强大。它允许发送者向接收者同时传送相干比特和非相干经典比特，并且他们可以在这两种资源之间进行权衡。纠缠辅助协议的结构使这种可能性成为可能，通过利用注记 21.4.1 并将其与第 20 章的 HSW 经典通信协议结合起来。然后，通过利用相干通信恒等式，我们得到一个用于纠缠辅助的经典与量子信息通信的协议。第 25 章展示了该协议、量子传送、超密编码和纠缠分发足以实现 任何涉及经典比特、量子比特和纠缠比特三种基本资源的动态量子香农理论任务。这四种协议给出了一个三维的可实现率区域，这是目前已知的对任何信息处理任务的最佳描述，这些任务是发送者和接收者希望使用量子信道及三种基本资源来完成的。第25章将全面讨论这个三重权衡情景。



=== 22.1　纠缠辅助量子通信



纠缠辅助经典容量定理指出，一个信道的量子互信息等于其在共享纠缠的帮助下传输经典信息的容量，而第 21.4 节的直接编码定理提供了一个实现该容量的协议。我们并没有过多关注该协议消耗纠缠的速率，但直接计算显示，它在每次信道使用中消耗 $H \( A \)_phi$ 个纠缠比特，其中 $\| phi chevron.r_(A B)$ 是他们在协议开始前共享的双体状态。这个结果之所以成立，是因为他们可以将 $n$ 份状态 $\| phi chevron.r_(A B)$ 浓缩为 $≈ n H \( A \)_phi$ 个纠缠比特，正如我们在第 19 章中学到的。同样，他们可以在次线性数量的经典信息的帮助下，将 $n H \( A \)_phi$ 个纠缠比特“稀释”为 $≈ n$ 份 $\| phi chevron.r_(A B)$。 不计入资源数量的通信，如第 19 章中也讨论的那样。

假设现在爱丽丝有兴趣利用信道和共享纠缠来向鲍勃传输量子信息。我们可以将第 21.4 节中的协议转换为传输量子信息的协议，有一种简单的（正如我们将看到的，天真的）方法：他们可以将其与量子传送结合。这种天真的策略需要额外消耗纠缠比特（ebits） 为了获得足够的纠缠以与传送结合，$1 / 2 I \( A \; B \)_rho$的速率是 $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$。为了理解这一点，考虑以下资源不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨cal(N)⟩ + (H \( A \)_rho + 1 / 2 I \( A \; B \)_rho) [q q]$], [$gt.eq I \( A \; B \)_rho [c arrow.r c] + 1 / 2 I \( A \; B \)_rho [q q]$], text(size: 9.2pt)[(22.1)],
  [$$], [$gt.eq 1 / 2 I \( A \; B \)_rho [q arrow.r q] .$], text(size: 9.2pt)[(22.2)]
)
]
 第一个不等式是通过利用信道和 $n H \( A \)_rho$ ebits 来产生速率为 $I \( A \; B \)_rho$ 的经典通信（同时不使用额外的 $n 1 / 2 I \( A \; B \)_rho$ ebits）而得到的。然后，Alice 利用 ebits 和经典通信在一个 传送协议用于将 $n 1 / 2 I \( A \; B \)_rho$ 量子比特发送给 Bob。这种量子通信速率在理论上是最优的——如果不是这样，就可以将（22.1）–（22.2）中的协议与超密集编码相结合，从而超过由纠缠辅助经典容量定理给出的经典通信最优速率。

虽然上述协议实现了纠缠辅助的量子容量，但我们仍会认为，每次信道使用消耗 $H \( A \)_rho + 1 / 2 I \( A \; B \)_rho$ ebits 的纠缠速率可能略高于必要，因为量子隐形传态和超级密集编码在资源逆转下并非对偶关系。也就是说，如果我们将该协议与超级密集编码和量子隐形传态无限结合，它会消耗无限量的纠缠。在实际操作中，这种与量子隐形传态和超级密集编码之间的“反复”将是消耗宝贵纠缠资源的糟糕方式。

我们如何才能更明智地使用共享纠缠？回想一下，第7章的相干通信在这方面是有帮助的，至少在无噪声的情况下是如此。发送者和接收者可以将相干传送和相干密集编码	_无限次_结合，而不会有纠缠的净损失，这本质上是因为这两种协议在资源逆转下是对偶的。以下定理展示了我们如何将第21.4节中的协议升级为生成相干通信的协议，而不仅仅是经典通信。由此产生的协议是一种方式，使相干密集编码的一种版本中一个无噪声资源被一个有噪声的资源取代。


#thmbox("定理", "22.1.1", [纠缠辅助相干通信])[下列资源不等式对应于在量子信道$cal(N)_(A' arrow.r B)$上可实现的纠缠辅助相干通信协议#idxterm("纠缠辅助！相干通信")
#eqn("22.3",[$ ⟨cal(N)⟩ + H \( A \)_rho [q q] gt.eq I \( A \; B \)_rho [q arrow.r q q] \, $])
：其中$rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$。 ]



#proofblock[假设 Alice 和 Bob 共享许多份某个纯的双体纠缠态 $\| phi chevron.r_(A B)$。考虑第 21.4 节直接编码定理中的编码。我们可以说它是一组 $D^2 ≈ 2^(n I \( A \; B \)_rho)$ 个单位算符 $U \( s \( m \) \)$，Alice 可以从中选择，并且她对自己所持有的纠缠部分 $A^n$ 应用特定的单位算符 $U \( s \( m \) \)$ 来编码消息 $m$。同时，Bob 拥有一个作用在其所持纠缠部分和信道输出上的检测 POVM ${Lambda_(B^(' n) B^n)^m}$，他可以利用它来检测消息 $m$。正如我们在第 7 章中通过对密集编码的所有步骤进行相干操作从而构建相干超密编码协议一样，我们也可以为第 21.4 节中的纠缠辅助经典编码协议做同样的处理。我们追踪该协议中的步骤。 假设爱丽丝与她无法访问的参考系统$R$共享一个状态：
#eqn("22.4",[$ \| psi chevron.r_(R A_1) ≡ ∑_(l \, m = 1)^(D^2) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \, $])
，其中${\|l⟩}$和${\|m⟩}$分别是$R$和$A_1$的一些正交规范基。我们说，如果爱丽丝和鲍勃执行映射$\| m chevron.r_(A_1) arrow.r \|m⟩_(A_1) \| m chevron.r_(B_1)$，它将上述状态转换为
#eqn("22.5",[$ ∑_(l \, m = 1)^(D^2) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) \| m chevron.r_(B_1) . $])
，那么他们已经实现了一个相干信道。我们说他们	_近似_地实现了相干信道，如果协议产生的状态在迹距离上与上述状态$epsilon$接近。如果我们能证明$epsilon ∈ \( 0 \, 1 \)$在多次信道使用的极限下趋于零，那么近似相干信道的模拟在渐近极限下变得完美。爱丽丝的第一步是将她持有的纠缠状态$\| phi chevron.r_(A^n B^n)$的份附加到$\| psi chevron.r_(R A_1)$上，并从她的位置应用以下受控幺正操作 系统 $A_1$ 对她的系统 $A^n$:
#eqn("22.6",[$ ∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ U_(A^n) \( s \( m \) \) . $])
 由此产生的全局状态如下：
#eqn("22.7",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) U_(A^n) \( s \( m \) \) \| phi chevron.r_(A^n B^n) . $])
 根据幺正算子 $U \( s \( m \) \)$ 的结构（见（21.38）和（21.40）），上述状态等价于以下状态：
#eqn("22.8",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) U_(B^n)^T \( s \( m \) \) \| phi chevron.r_(A^n B^n) . $])
 有趣的是，注意到 Alice 在（22.6）中应用受控门与她应用非本地受控门 $∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ U_(B^n)^T \( s \( m \) \)$ 是相同的，这是由于纠缠状态 $\| phi chevron.r_(A^n B^n)$ 的非本地（或许还有些神秘！）特性。然后，Alice 将她的系统 $A^n$ 通过多次使用量子信道 $cal(N)_(A arrow.r B')$ 发送出去，其等距扩展为 $U_(A arrow.r B' E)^(cal(N))$。令 $\| phi chevron.r_(B^(' n) E^n B^n)$ 表示由 $n$ 次信道等距扩展 $U_(A arrow.r B' E)^(cal(N))$ 作用在状态 $\| phi chevron.r_(A^n B^n)$ 上所得到的状态：
#eqn("22.9",[$ \| phi chevron.r_(B^(' n) E^n B^n) ≡ U_(A^n arrow.r B^(' n) E^n)^(cal(N)) \| phi chevron.r_(A^n B^n) \, $])
 其中 $U_(A^n arrow.r B^(' n) E^n)^(cal(N)) ≡ \( U_(A arrow.r B' E)^(cal(N)) \)^(⊗ n)$。在 Alice 通过等距扩展传输后，状态变为
#eqn("22.10",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) U_(B^n)^T \( s \( m \) \) \| phi chevron.r_(B^(' n) E^n B^n) \, $])
 现在 Bob 持有其在纠缠中的股份 $B^n$ 以及信道输出 $B^(' n)$。（注意，(22.6) 中受控幺正操作的作用与信道的作用是可交换的。）Bob 不进行使用 POVM ${Lambda_(B^(' n) B^n)^m}$ 的非相干测量，而是应用一个相干的温和测量（参见第 5.4 节），其同构形式如下：
#eqn("22.11",[$ ∑_m sqrt(Lambda_(B^(' n) B^n)^m) ⊗ \| m chevron.r_(B_1) . $])
 利用习题 5.4.1 的结果，我们可以很容易地检查到，所得状态与以下状态在迹距离上相差 $2 sqrt(2 epsilon)$：
#eqn("22.12",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) U_(B^n)^T \( s \( m \) \) \| phi chevron.r_(B^(' n) E^n B^n) \| m chevron.r_(B_1) . $])
 因此，在协议的其余部分，我们假装它们作用于上述状态。Alice 和 Bob 希望相干地消除其指标 $m$ 与环境的耦合，因此 Bob 执行以下受控幺正操作：
#eqn("22.13",[$ ∑_m \| m chevron.r chevron.l m \|_(B_1) ⊗ U_(B^n)^(*) \( s \( m \) \) \, $])
 最终状态为 
#eqmulti("22.14",[$ ∑_(l \, m = 1)^(D^2) alpha_(l \, m) \|l⟩_R \|m⟩_(A_1) \| phi chevron.r_(B^(' n) E^n B^n) \| m chevron.r_(B_1)\
= (∑_(l \, m = 1)^(D^2) alpha_(l \, m) \|l⟩_R \| m chevron.r_(A_1) \| m chevron.r_(B_1)) ⊗ \| phi chevron.r_(B^(' n) E^n B^n) . $])
 因此，该协议实现了一个$D^2$维相干信道，误差可以任意小，这意味着定理陈述中的资源不等式成立。图22.1描绘了辅助纠缠的相干编码协议。]



#fig("22.1", [纠缠辅助相干通信的协议。请注意，它是纠缠辅助经典通信协议的相干版本，就像相干密集编码是超密集编码的相干版本一样（比较此图和图 21.3 与图 6.2 和图 7.3）。爱丽丝不是应用条件幺正，而是从她的系统 $A_1$ 对她所持有的纠缠部分施加受控幺正，并通过多次使用嘈杂信道发送编码后的状态。鲍勃不是执行 POVM，而是从他的系统 $B^(' n)$ 和 $B^n$ 对一个辅助量 $B_1$ 执行相干温和测量。最后，他施加类似的受控幺正，以将环境与他的辅助量状态 $B_1$ 解耦。])[#image("/figures/F11709.png", width: 100%)]


现在，通过利用第 7.5 节的相干通信恒等式，将定理 22.1.1 的协议转换为用于纠缠辅助量子通信的协议已经成为一个简单的任务。


#thmbox("推论", "22.1.1", none)[ 【纠缠辅助量子通信】以下资源不等式对应于通过量子信道$cal(N)_(A' arrow.r B)$实现纠缠辅助量子#idxterm("纠缠辅助量子通信")通信的可实现协议
#eqn("22.15",[$ ⟨cal(N)⟩ + 1 / 2 I \( A \; E \)_phi [q q] gt.eq 1 / 2 I \( A \; B \)_phi [q arrow.r q] \, $])
：其中$\| phi chevron.r_(A B E) ≡ U_(A' arrow.r B E)^(cal(N)) \| phi chevron.r_(A A')$和$U_(A' arrow.r B E)^(cal(N))$是信道$cal(N)_(A' arrow.r B)$的等距扩展。 ]



#proofblock[考虑第 7.5 节中的相干通信恒等式#idxterm("连贯的沟通身份")。该恒等式指出，一个 $D^2$ 维的相干信道可以完美模拟一个 $D$ 维的量子信道以及一个具有 Schmidt 秩为 $D$ 的最大纠缠态 $\|Phi⟩_(A B)$。用 cobits、qubits 和 ebits 表示，相干通信恒等式对于 $D$ 维系统的资源等价为：
#eqn("22.16",[$ 2 log D [q arrow.r q q] = log D [q arrow.r q] + log D [q q] . $])
 考虑以下一系列资源不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨cal(N)⟩ + H \( A \)_phi [q q]$], [$gt.eq I \( A \; B \)_phi [q arrow.r q q]$], text(size: 9.2pt)[(22.17)],
  [$$], [$gt.eq 1 / 2 I \( A \; B \)_phi [q arrow.r q] + 1 / 2 I \( A \; B \)_phi [q q] .$], text(size: 9.2pt)[(22.18)]
)
]
 第一个资源不等式是定理 22.1.1 的陈述，第二个资源不等式则是通过应用相干传送得到的。如果我们允许催化协议，其中允许某些资源的使用，但要求在结束时归还该资源， 我们有一个用于纠缠辅助量子通信的协议：
#eqn("22.19",[$ ⟨cal(N)⟩ + 1 / 2 I \( A \; E \)_phi [q q] gt.eq 1 / 2 I \( A \; B \)_phi [q arrow.r q] \, $])
 因为$H \( A \)_phi - 1 / 2 I \( A \; B \)_phi = 1 / 2 I \( A \; E \)_phi$（参见习题 11.6.6）。]


当比较公式（22.1）–（22.2）中天真的协议的纠缠消耗速率与推论 22.1.1 中协议的纠缠消耗速率时，我们发现前者每次信道使用需要额外的 $I \( A \; B \)_rho$ 对量子纠缠。同时，推论 22.1.1 提供了一个对量子容量定理可达性部分的简单证明，正如我们在下一节中将看到的那样。


#exer("22.1.1")[ 假设 Alice 可以获得通道 $U_(A' arrow.r B E)^(cal(N))$ 的环境 $E$。这样的通道被称为 _相干反馈等距_。展示他们如何使用相干反馈等距 $U_(A' arrow.r B E)^(cal(N))$ 实现如下资源不等式：
#eqn("22.20",[$ chevron.l U_(A' arrow.r B E)^(cal(N)) chevron.r gt.eq 1 / 2 I \( A \; B \)_phi [q arrow.r q] + 1 / 2 I \( E \; B \)_phi [q q] \, $])
 其中 $\| phi chevron.r_(A B E) = U_(A' arrow.r B E)^(cal(N)) \| phi chevron.r_(A A')$ 和 $rho_(A') = "Tr"_A { phi_(A A') }$。该协议是第 7.4 节相干传送的推广，因为在 $U_(A' arrow.r B E)^(cal(N))$ 相当于两个相干通道的情况下，它退化为相干传送。 ]




=== 22.2　量子通信



我们可以通过将定理 22.1.1 的协议与纠缠分发进一步结合，简单地得到一个量子通信协议。所得到的协议再次以催化的方式使用纠缠，即利用协议开始时 Alice 和 Bob 之间共享的一定量纠缠，但在协议结束时产生相同数量的纠缠，因此该协议的净纠缠消耗速率为零。所得到的量子通信速率与我们在第 24 章中为量子信道编码定理计算的速率相同（尽管那里给出的协议并未以催化方式使用共享纠缠）。


#thmbox("推论", "22.2.1", [量子通信])[连贯的信息 $Q \( cal(N) \)$ 是量子通信在 量子通道$cal(N)$。即以下资源不等式 保留时间：
#eqn("22.21",[$ ⟨cal(N)⟩ gt.eq Q \( cal(N) \) [q arrow.r q] \, $])
 其中 $Q \( cal(N) \) ≡ max_phi I \( A chevron.r B \)_rho$ 和 $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi_(A A') \)$。 ]



#proofblock[如果我们进一步将定理 22.1.1 的纠缠辅助量子通信协议与以速率 $1 / 2 I \( A \; E \)_rho$ 的纠缠分发相结合，我们得到以下资源不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$⟨cal(N)⟩ + 1 / 2 I \( A \; E \)_rho [q q]$], text(size: 9.2pt)[],
  [$$], [$gt.eq 1 / 2 [I \( A \; B \)_rho - I \( A \; E \)_rho] [q arrow.r q] + 1 / 2 I \( A \; E \)_rho [q arrow.r q]$], text(size: 9.2pt)[(22.22)],
  [$$], [$gt.eq 1 / 2 [I \( A \; B \)_rho - I \( A \; E \)_rho] [q arrow.r q] + 1 / 2 I \( A \; E \)_rho [q q] \,$], text(size: 9.2pt)[(22.23)]
)
]
 在进行资源抵消后，变为 
#eqn("22.24",[$ ⟨cal(N)⟩ gt.eq I \( A chevron.r B \)_rho [q arrow.r q] \, $])
 因为 $I \( A chevron.r B \)_rho = 1 / 2 [I \( A \; B \)_rho - I \( A \; E \)_rho]$（参见习题 11.6.6）。它们可以通过从最大化信道相干信息的状态 $phi_(A A')$ 生成码，来实现信道的相干信息。 ]




=== 22.3　噪声超密集编码



回想一下，超密编码的资源不平等式是
#eqn("22.25",[$ [q arrow.r q] + [q q] gt.eq 2 [c arrow.r c] . $])
。前一章中的纠缠辅助经典通信协议是将该协议推广到噪声环境的一种方法，只需将（22.25）中的无噪声量子比特信道替换为多次使用的噪声量子信道即可。这个替换就形成了前一章中提出的纠缠辅助经典通信的情境。

推广超密编码的另一种方法#idxterm("超密集编码！嘈杂")是让纠缠状态有噪声，同时保持量子通道无噪声。我们允许爱丽丝和鲍勃访问多份共享的有噪声状态$rho_(A B)$以及多次使用无噪声的量子比特通道，目标是生成无噪声的经典通信。人们可能会期望由此产生的协议类似于纠缠辅助经典通信的协议，事实确实如此。由此产生的协议被称为_有噪声的超密编码_：


#thmbox("定理", "22.3.1", [有噪声超密编码])[ 以下资源不等式对应于量子辅助经典通信的可实现协议，其中共享一个量子态：
#eqn("22.26",[$ chevron.l rho_(A B) chevron.r + H \( A \)_rho [q arrow.r q] gt.eq I \( A \; B \)_rho [c arrow.r c] \, $])
 其中 $rho_(A B)$ 是在协议开始时 Alice 和 Bob 共享的某个双边态。 ]



#proofblock[协议存在性的证明与定理 21.4.1 的证明类似，但为了适应我们这里的不同情境，需要进行一些修改。我们只需要建立一种方法，使 Alice 和 Bob 能随机选择一个编码，然后我们可以利用打包引理（引理 16.3.1）来证明 Bob 可以使用一个检测 POVM 来检测 Alice 的消息。选择随机编码的方法与他们在定理 21.4.1 的证明中所做的完全相同，因此我们只强调证明的关键部分。首先考虑状态 $rho_(A B)$，假设 $\| phi chevron.r_(A B R)$ 是该状态的一个净化态，且 $R$ 是一个 Alice 和 Bob 无法访问的参考系统。我们可以说状态 $\| phi chevron.r_(A B R)$ 是由某个作用于纯态系统 $A'$ 的同构映射 $U_(A' arrow.r B R)^(cal(N))$ 产生的 $\| phi chevron.r_(A A')$，以便 $\| phi chevron.r_(A A')$ 由 $\| phi chevron.r_(A B R) = U_(A' arrow.r B R)^(cal(N)) \| phi chevron.r_(A A')$ 定义。我们也可以认为状态 $rho_(A B)$ 是通过将状态 $\| phi chevron.r_(A A')$ 发送通过一个通道 $cal(N)_(A' arrow.r B)$ 得到的，该通道是通过对 $U_(A' arrow.r B R)^(cal(N))$ 的环境 $R$ 进行迹出获得的。我们这里的设置正变得越来越接近定理 21.4.1 的证明中的设置，现在我们展示它如何几乎相同。观察状态 $\| phi chevron.r_(A A')^(⊗ n)$ 可以进行类型分解，类似于（21.32）–（21.35）中的类型分解：
#eqn("22.27",[$ \| phi chevron.r_(A A')^(⊗ n) = ∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n A^(' n)) . $])
 同样地，我们可以将 $\| phi chevron.r_(A B R)^(⊗ n)$ 写成 
#eqn("22.28",[$ \| phi chevron.r_(A B R)^(⊗ n) = ∑_t sqrt(p \( t \)) \| Phi_t chevron.r_(A^n \| B^n R^n) \, $])
，其中 $A^n \| B^n R^n$ 中的竖线表示系统 $A^n$ 和 $B^n R^n$ 之间的双方分割。Alice 可以随机均匀选择形式如（21.38）中的单元算符 $U_(A^n) \( s \)$，并且关于这个随机选择的单元算符的期望密度算符是 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(rho)_(A^n B^n)$], [$≡ bb(E)_S {U_(A^n) \( S \) rho_(A^n B^n) U_(A^n)^dagger \( S \)}$], text(size: 9.2pt)[(22.29)],
  [$$], [$= ∑_t p \( t \) pi_(A^n)^t ⊗ cal(N)_(A^(' n) arrow.r B^n) \( pi_(A^(' n))^t \) \,$], text(size: 9.2pt)[(22.30)]
)
]
，通过利用（21.75）–（21.85）中的发展。 对于爱丽丝想要发送的每一条消息 $m$，她都会均匀随机地选择一个形式如（21.39）中的向量 $s$，我们可以用 $s \( m \)$ 来表示在爱丽丝完成分配后向量 $s$ 与消息 $m$ 的明确关联。这会导致以下形式的量子辅助码字#footnote[我们称这些码字为“量子辅助”，因为我们允许在将它们传递给鲍勃时使用量子通信的辅助。]：
#eqn("22.31",[$ U_(A^n) \( s \( m \) \) rho_(A^n B^n) U_(A^n)^dagger \( s \( m \) \) . $])
 我们现在想利用 #idxterm("打包引理") 打包引理（引理 16.3.1），并且为了这样做，我们需要消息子空间投影算子和总子空间投影算子。我们分别选择它们为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$U_(A^n) \( s \) Pi_(A^n B^n)^(rho \, delta) U_(A^n)^dagger \( s \) \,$], text(size: 9.2pt)[(22.32)],
  [$$], [$Pi_(A^n)^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta) \,$], text(size: 9.2pt)[(22.33)]
)
]
，其中 $Pi_(A^n B^n)^(rho \, delta)$、$Pi_(A^n)^(rho \, delta)$ 和 $Pi_(B^n)^(rho \, delta)$ 分别是 $rho_(A^n B^n)$、$rho_(A^n)$ 和 $rho_(B^n)$ 的典型投影算子。以下四个 打包引理的条件成立，原因与在（21.61）–（21.64）中成立的原因相同：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{(Pi_(A^n)^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) (U_(A^n) \( s \) rho_(A^n B^n) U_(A^n)^dagger \( s \))}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(22.34)],
  [$"Tr"{(U_(A^n) \( s \) Pi_(A^n B^n)^(rho \, delta) U_(A^n)^dagger \( s \)) (U_(A^n) \( s \) rho_(A^n B^n) U_(A^n)^dagger \( s \))}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(22.35)],
  [$"Tr"{U_(A^n) \( s \) Pi_(A^n B^n)^(rho \, delta) U_(A^n)^dagger \( s \)}$], [$lt.eq 2^(n [H \( A B \)_rho + c delta]) \,$], text(size: 9.2pt)[(22.36)]
)
]

#eqmulti("22.37",[$ (Pi_(A^n)^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) overline(rho)_(A^n B^n) (Pi_(A^n)^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta))\
lt.eq 2^(- n [H \( A \)_rho + H \( B \)_rho - eta \( n \, delta \) - c delta]) (Pi_(A^n)^(rho \, delta) ⊗ Pi_(B^n)^(rho \, delta)) \, $])
其中 $c$ 是某个正常数，$eta \( n \, delta \)$ 是一个函数，当 $n arrow.r oo$ 和 $delta arrow.r 0$ 时趋近于零。暂且假设 Alice 只是通过多次使用无噪声量子比特通道将她的 $A^n$ 系统发送给 Bob。由此，根据推论 16.5.1（打包引理的去随机化版本）可得，存在一个编码和一个 POVM ${Lambda_(A^n B^n)^m}$，能够以任意低的最大错误概率检测形式如（22.31）中传输的码字，只要 Alice 的消息集大小 $lr(|cal(M)|)$ 足够小：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_e^(*)$], [$≡ max_m "Tr"{(I - Lambda_(A^n B^n)^m) U \( s \( m \) \)_(B^n) rho_(A^n B^n) U_(B^n)^(*) \( s \( m \) \)}$], text(size: 9.2pt)[(22.38)],
  [$$], [$lt.eq 4 (epsilon + 2 sqrt(epsilon)) + 16 dot.op 2^(- n [H \( A \)_rho + H \( B \)_rho - eta \( n \, delta \) - c delta]) 2^(n [H \( A B \)_rho + c delta]) lr(|cal(M)|)$], text(size: 9.2pt)[(22.39)],
  [$$], [$= 4 (epsilon + 2 sqrt(epsilon)) + 16 dot.op 2^(- n [I \( A \; B \)_rho - eta \( n \, delta \) - 2 c delta]) lr(|cal(M)|) .$], text(size: 9.2pt)[(22.40)]
)
]
 因此，我们可以选择消息集的大小为 $lr(|cal(M)|) = 2^(n [I \( A \; B \) - eta \( n \, delta \) - 3 c delta])$，使得经典通信速率为 
#eqn("22.41",[$ 1 / n log lr(|cal(M)|) = I \( A \; B \)_rho - eta \( n \, delta \) - 3 c delta \, $])
 最大错误概率的界限变为
#eqn("22.42",[$ p_e^(*) lt.eq 4 (epsilon + 2 sqrt(epsilon)) + 16 dot.op 2^(- n c delta) . $])
 设 $epsilon' ∈ \( 0 \, 1 \)$ 和 $delta' > 0$。通过选择 $n$ 足够大且 $delta$ 足够小，我们可以使 $4 (epsilon + 2 sqrt(epsilon)) + 16 dot.op 2^(- n c delta) lt.eq epsilon'$ 和 $eta \( n \, delta \) + 3 c delta lt.eq delta'$ 成立。因此，相对于状态 $rho_(A B)$ 的量子互信息 $I \( A \; B \)_rho$ 是具有 $rho$ 的嘈杂超密编码的可实现速率。
#fig("22.2", [与定理 22.3.1 中的资源不等式对应的嘈杂超密编码协议。爱丽丝首先将她的部分投影到其典型子空间（未绘出）。然后，她根据她的消息 $m$ 对她所持有的状态 $rho_(A^n B^n)$ 应用一个单位编码 $U \( s \( m \) \)$。她将她的状态压缩到大约 $n H \( A \)_rho$ 量子比特，并通过无噪声量子比特信道传输这些量子比特。鲍勃解压该状态，并执行一个解码 POVM，以高概率获得爱丽丝的消息 $m$。])[#image("/figures/F11710.png", width: 100%)]


我们现在总结该协议（带有最终修改）。Alice 和 Bob 从状态 $rho_(A^n B^n)$ 开始。Alice 首先对她的系统 $A^n$ 执行典型子空间测量。该测量以高概率成功，并将她的系统 $A^n$ 的大小减少到大小大约等于 $n H \( A \)_rho$ qubits 的子空间。如果 Alice 希望发送消息 $m$，她会将单位操作 $U_(A^n) \( s \( m \) \)$ 应用于她持有的状态部分。然后她从 $A^n$ 的子空间执行到 $n H \( A \)_rho$ qubits 的压缩等距映射。她通过 $n H \( A \)_rho$ 个无噪声量子信道传输她的 qubits，Bob 接收它们。Bob 从 $n H \( A \)_rho$ 个无噪声 qubits 的空间执行解压等距映射到与 Alice 原始系统 $A^n$ 同构的空间。然后他执行解码 POVM ${Lambda_(A^n B^n)^m}$ 并确定 Alice 的消息 $m$。 消失得无比小的错误概率。_注意_：对协议的唯一修改是在一开始进行典型子空间测量，可以很容易地验证，这个测量不会影响（22.34）–（22.37）中的任何条件。图 22.2 描述了该协议。]




=== 22.4　State Transfer



我们也可以构造一个#idxterm("状态转移！相干")噪声超密编码协议的相干版本，其方式类似于定理 22.1.1 的证明构造纠缠辅助经典通信的相干版本。然而，噪声超密编码的相干版本实现了一个额外的任务：传输爱丽丝所持有的部分 将状态 $rho_(A B)^(⊗ n)$ 传递给 Bob。由此产生的协议被称为相干状态转移，根据该协议，我们可以推导出一种用于量子通信辅助的状态转移协议，或简称量子辅助状态转移协议#footnote[在量子香农理论文献中，该协议还有几种其他称呼：状态转移、完全量子 Slepian–Wolf、状态合并，以及合并母协议。]。


#thmbox("定理", "22.4.1", [相干态转移])[以下资源不平等 对应于一种可实现的相干状态传输协议，使用 #idxterm("相干态传输") 状态 $rho_(A B)$：
#eqn("22.43",[$ ⟨W_(S arrow.r A B) : rho_S⟩ + H \( A \)_rho [q arrow.r q] gt.eq I \( A \; B \)_rho [q arrow.r q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
 其中 $rho_(A B)$ 是爱丽丝和鲍勃共享的二分状态，在 协议开始。 ]


（22.43）中的资源不平等包含了一些我们尚未见过的符号。表达式 $⟨W_(S arrow.r A B) : rho_S⟩$ 意味着一个源方 $S$ 通过对状态 $rho_S$ 应用某个等距映射 $W_(S arrow.r A B)$，将状态 $rho_S$ 的多个副本分发给 Alice 和 Bob。这种资源实际上等价于 Alice 和 Bob 共享状态 $rho_(A B)$ 的多个副本，这一资源在 定理 22.3.1 中被表示为 $⟨rho_(A B)⟩$。 表达式 $chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r$ 意味着源方将恒等映射应用于 $rho_S$ 并将完整状态交给 Bob。我们现在可以陈述资源不等式（22.43）的含义：使用 $n$ 份状态 $rho_(A B)$ 和 $n H \( A \)_rho$ 个无噪声量子比特通道，Alice 可以向 Bob 模拟 $n I \( A \; B \)_rho$ 个无噪声相干通道，同时将她所占的状态 $rho_(A B)^(⊗ n)$ 转移给他。


#proofblock[证明过程类似于定理 22.1.1 的证明。设 $\| phi chevron.r_(A B R)$ 为 $rho_(A B)$ 的纯化。Alice 从一个与参考系统 $R_1$ 共享的状态开始，她希望在该系统上模拟相干通道：
#eqn("22.44",[$ \| psi chevron.r_(R_1 A_1) ≡ ∑_(l \, m = 1)^(D^2) alpha_(l \, m) \|l⟩_(R_1) \| m chevron.r_(A_1) \, $])
 其中 $D^2 ≈ 2^(n I \( A \; B \)_rho)$。她将 $\| psi chevron.r_(R_1 A_1)$ 附加到 $\| phi chevron.r_(A^n B^n R^n) ≡ \| phi chevron.r_(A B R)^(⊗ n)$，并对她的系统 $A^n$ 施加典型子空间测量。（在下文中，我们对典型投影状态使用相同的符号，因为这些状态在一个极小误差下是相同的。）她对她的系统 $A_1 A^n$ 施加以下控制幺正变换：
#eqn("22.45",[$ ∑_m \| m chevron.r chevron.l m \|_(A_1) ⊗ U_(A^n) \( s \( m \) \) \, $])
，得到整体状态 
#eqn("22.46",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_(R_1) \|m⟩_(A_1) U_(A^n) \( s \( m \) \) \| phi chevron.r_(A^n B^n R^n) . $])
。Alice 对她的 $A^n$ 系统进行压缩，通过 $n H \( A \)_rho$ 无噪声量子比特通道发送给 Bob，Bob 接收后将其解压，并将其放入与 $A^n$ 同构的系统 $hat(B)^n$ 中。最终得到的状态是相同的 作为$\| phi chevron.r_(A^n B^n R^n)$，系统中系统$A^n$被替换为$hat(B)^n$。鲍勃对以下形式进行一个连贯的温和测量：
#eqn("22.47",[$ ∑_m sqrt(Lambda_(hat(B)^n B^n)^m) ⊗ \| m chevron.r_(B_1) \, $])
，从而得到一个状态，其迹距离接近
#eqn("22.48",[$ ∑_(l \, m) alpha_(l \, m) \|l⟩_(R_1) \|m⟩_(A_1) \| m chevron.r_(B_1) U_(hat(B)^n) \( s \( m \) \) \| phi chevron.r_(hat(B)^n B^n R^n) . $])
。最后他执行受控酉函数
#eqn("22.49",[$ ∑_m \| m chevron.r chevron.l m \|_(B_1) ⊗ U_(hat(B)^n)^dagger \( s \( m \) \) \, $])
，得到状态
#eqn("22.50",[$ (∑_(l \, m) alpha_(l \, m) \|l⟩_(R_1) \|m⟩_(A_1) \| m chevron.r_(B_1)) ⊗ \| phi chevron.r_(hat(B)^n B^n R^n) . $])
。因此，爱丽丝以任意小的误差模拟了$n I \( A \; B \)_rho$相干信道给鲍勃，同时将她在状态中的份额$\| phi chevron.r_(A^n B^n R^n)$传递给他。图22.3展示了该协议。]



#fig("22.3", [相干态传输协议，是噪声超密编码协议的相干版本，它除了完成相干通信之外，还完成态传输的任务。])[#image("/figures/F11711.png", width: 90%)]


通过将上述协议与相干通信恒等式结合，我们获得了#idxterm("态转移！量子辅助")量子辅助态转移的以下资源不等式：


#thmbox("推论", "22.4.1", [量子辅助状态转移])[以下资源 不等式对应于量子辅助态的可实现协议 使用共享状态 $rho_(A B)$：
#eqn("22.51",[$ chevron.l W_(S arrow.r A B) : rho_S chevron.r + 1 / 2 I \( A \; R \)_phi [q arrow.r q] gt.eq 1 / 2 I \( A \; B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
 进行传输 其中 $rho_(A B)$ 是爱丽丝和鲍勃共享的二分态态 协议的开始，而$\| phi chevron.r_(A B R)$则是对其的净化。 ]



#proofblock[考虑以下资源不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l W_(S arrow.r A B)$], [$: rho_S chevron.r + H \( A \)_phi [q arrow.r q]$], text(size: 9.2pt)[],
  [$$], [$gt.eq I \( A \; B \)_phi [q arrow.r q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r$], text(size: 9.2pt)[(22.52)],
  [$$], [$gt.eq 1 / 2 I \( A \; B \)_phi [q arrow.r q] + 1 / 2 I \( A \; B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \,$], text(size: 9.2pt)[(22.53)]
)
]
 其中第一个来自相干态传输，第二个来自相干通信恒等式。通过资源消去，我们得到定理陈述中的资源不等式，因为$1 / 2 I \( A \; R \)_phi = H \( A \)_rho - 1 / 2 I \( A \; B \)_rho$。 ]



#thmbox("推论", "22.4.2", none)[ 【经典辅助状态传输】以下资源不等式对应于一个可实现的协议#idxterm("状态转移！经典辅助")，用于使用共享状态$rho_(A B)$的经典辅助状态传输：
#eqn("22.54",[$ chevron.l W_(S arrow.r A B) : rho_S chevron.r + I \( A \; R \)_phi [c arrow.r c] gt.eq I \( A chevron.r B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
，其中$rho_(A B)$是 Alice 和 Bob 在协议开始时共享的一个二分系统状态，$\| phi chevron.r_(A B R)$是其纯化。 ]



#proofblock[我们只需将上述协议与传送结合起来：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l W_(S arrow.r A B)$], [$: rho_S chevron.r + I \( A \; R \)_phi [c arrow.r c] + 1 / 2 I \( A \; R \)_phi [q q]$], text(size: 9.2pt)[],
  [$$], [$gt.eq chevron.l W_(S arrow.r A B) : rho_S chevron.r + 1 / 2 I \( A \; R \)_phi [q arrow.r q]$], text(size: 9.2pt)[(22.55)],
  [$$], [$gt.eq 1 / 2 I \( A \; B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r .$], text(size: 9.2pt)[(22.56)]
)
]
 利用 $1 / 2 I \( A \; B \)_phi - 1 / 2 I \( A \; R \)_phi = I \( A chevron.r B \)_phi$ 的事实，我们得到推论陈述中的资源不等式。 ]


上述协议为相干信息（或负条件熵 $- H \( A \| B \)_rho$）提供了一个极好的操作解释。当相干信息为正时，协议结束时 Alice 和 Bob 将共享该速率的纠缠（因此如果有额外的经典通信可用，他们可以进行量子态传送）。当相干信息为负时，为了完成态传输过程，他们需要以每份 $H \( A \| B \)_rho$ 纠缠比特的速率消耗纠缠。


#exer("22.4.1")[ 假设在上述协议中，Alice 实际上拥有参考 $R$。证明 Alice 和 Bob 可以实现以下资源不等式：
#eqn("22.57",[$ ⟨psi_(A B R)⟩ + 1 / 2 I \( A \; R \)_psi [q arrow.r q] gt.eq 1 / 2 (H \( A \)_psi + H \( B \)_psi + H \( R \)_psi) [q q] \, $])
 其中 $\| psi chevron.r_(A B R)$ 是某个纯态。 ]




==== 22.4.1　量子互信息的双重作用



在（22.15）中用于纠缠辅助量子通信的资源不平等与在（22.51）中用于量子辅助态传输的资源不平等看起来非常相似。两者都包含一个有噪资源，并且都消耗无噪声量子资源以生成另一个无噪声量子资源。我们称这两种协议通过_源–信道对偶_相关，因为我们可以通过将信道更改为态反之亦然，从一种协议得到另一种协议。

此外，这两种协议都要求所消耗的无噪声量子资源的速率等于我们试图保持量子相干性的系统 $A$ 与我们无法访问的环境之间量子互信息的一半。在这两种情况下，我们的目标都是打破系统 $A$ 与环境之间的相关性，而量子互信息量化了打破这些相关性所需的量子相干性。在（22.15）和（22.51）中的两种协议生成的无噪声量子资源的速率等于系统 $A$ 与系统 $B$ 之间量子互信息的一半。因此，量子互信息也量化了我们能够在两个系统之间建立多少量子相关性。 系统——它同时扮演着量化相关性破坏与创造的双重角色。



=== 22.5　权衡编码



假设#idxterm("权衡编码")你是一名在量子通信公司工作的通信工程师。进一步假设，你的公司已经通过纠缠辅助的经典通信获得了相当大的利润，其通信速率超过了其他公司能实现的速率，这仅仅是因为你的公司能够在其网络中的多个节点之间生成高质量的无噪声纠缠，而竞争对手无法做到这一点。但现在假设你的客户群已经变得非常庞大，以至于没有足够的纠缠来支持实现纠缠辅助经典容量定理（定理 21.3.1）中给出的速率的协议。你的老板希望你充分利用这种情况，通过确定在固定纠缠预算下的经典通信最优速率。 他希望你能够设计一个协议，以便通信速率只会略微下降。你告诉他你会尽力而为。

在这种情况下你应该做什么？你首先可能会想到，我们已经确定了无辅助的经典编码，其通信速率等于信道 Holevo 信息 $chi \( cal(N) \)$，我们也已经确定了辅助纠缠的编码，其通信速率等于信道互信息 $I \( cal(N) \)$。似乎一个合理的策略是将这两种策略混合，使用信道使用的一部分 $lambda$ 来进行无辅助的经典编码，而将另一部分 $1 - lambda$ 用于辅助纠缠编码。这种策略实现的速率为 
#eqn("22.58",[$ lambda chi \( cal(N) \) + (1 - lambda) I \( cal(N) \) \, $])
，并且其误差不大于各个编码的误差之和（因此，随着时间推移该误差渐近消失）。同时，它以较低的速率 $(1 - lambda) E$ ebit 每 使用消耗纠缠。 信道使用，如果$E$是原始协议在纠缠辅助经典通信中消耗的纠缠量。这种简单的混合策略被称为_时间共享_。你认为这种策略可能表现良好，并向你的老板提出了建议。在你的老板审查了你的提案后，他将其退回给你，并告诉你他已经想到了这个解决方案，并建议你必须更聪明一点——否则，他怀疑现有客户群会注意到通信速率的下降。

另一种通信策略被称为_权衡编码_。我们将在接下来的章节中探讨这种策略，并在第 25 章中在更广泛的背景下讨论。权衡编码在许多感兴趣的信道上胜过时间共享，但对于其他信道，它仅退化为时间共享。目前尚不清楚_先验_地如何确定哪些信道能从权衡编码中受益，但这确实取决于爱丽丝和鲍勃进行编码的信道。第 25 章将对这里的发展进行跟进，证明这种权衡编码策略在某些信道上是可证明最优的，而对于一般信道，它在正则化公式意义上是最优的。权衡编码是我们处理上述具有固定纠缠预算情况的最佳已知方法，你的老板应该会对这些结果感到满意。 此外，我们可以将下面概述的协议升级为一种能够实现经典信息和量子信息的纠缠辅助通信的协议。



==== 22.5.1　有限纠缠的经典交流



我们首先展示以下定理中给出的资源不等式是可实现的，然后我们在权衡编码的背景下对其进行解释。我们将该协议命名为_CE权衡编码_，因为它反映了经典通信与纠缠消耗之间的权衡。


#thmbox("定理", "22.5.1", [CE权衡编码])[ 以下资源不等式对应于量子信道上纠缠辅助经典通信的可实现协议 $cal(N)_(A' arrow.r B)$:
#eqn("22.59",[$ ⟨cal(N)⟩ + H \( A \| X \)_rho [q q] gt.eq I \( A X \; B \)_rho [c arrow.r c] \, $])
 其中 $rho_(X A B)$ 是以下形式的状态：
#eqn("22.60",[$ rho_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( phi_(A A')^x \) \, $])
 并且状态 $phi_(A A')^x$ 是纯态。 ]



#proofblock[上述权衡编码定理的证明利用了HSW编码定理（定理 20.3.1）和纠缠辅助经典容量定理（定理 21.4.1）的直接部分。特别地，我们利用了HSW定理的常组成编码变体，如第 20.3.1.1 节所述，以及定理 21.4.1 中纠缠辅助量子码字在对 Bob 的纠缠部分进行迹运算后是张量幂态的性质（这是注记 21.4.1 中提到的观察）。假设 Alice 和 Bob 对信道 $cal(N)_(A' arrow.r B)$ 使用常组成 HSW 码。这样的代码由一个码本 ${rho^(x^n \( m \))}_m$ 和 $≈ 2^(n I \( X \; B \)_rho)$ 个量子码字组成。Holevo 信息 $I \( X \; B \)_rho$ 是关于某个经典-量子状态 $rho_(X B)$ 的，其中 
#eqn("22.61",[$ rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( rho_(A')^x \) \, $])
 并且每个码字 $rho^(x^n \( m \))$ 是如下形式的张量积状态 
#eqn("22.62",[$ rho_(x^n \( m \)) = rho^(x_1 \( m \)) ⊗ rho^(x_2 \( m \)) ⊗ dots.h.c ⊗ rho^(x_n \( m \)) . $])
。与码本对应的是某个解码 POVM ${Lambda_(B^n)^m}$，Bob 可以使用它以任意高的概率解码通过信道传输的每个码字，对所有 $epsilon ∈ \( 0 \, 1 \)$ 都适用：
#eqn("22.63",[$ ∀ m "Tr"{Lambda_(B^n)^m cal(N)_(A^(' n) arrow.r B^n) \( rho_(A^(' n))^(x^n \( m \)) \)} gt.eq 1 - epsilon . $])
。回想第 20.3.1.1 节中描述的常数组成 HSW 编码变体，我们从典型型类中选择每个码字 $x^n \( m \)$，该型类相对于分布 $p_X \( x \)$ 是典型的。令 $t \( x \)$ 表示典型型类的经验分布，并且存在某个 $delta > 0$ 使得 $max_x lr(|t \( x \) - p_X \( x \)|) lt.eq delta$。这意味着每个经典码字 $x^n \( m \)$ 大约包含 $n p_X \( a_1 \)$ 次符号 $a_1 ∈ cal(X)$，$n p_X \( a_2 \)$ 次符号 $a_2 ∈ cal(X)$，以此类推，对于字母表 $cal(X)$ 中的所有字母均适用。 然而，对于典型的类型类，所有序列的经验分布完全相同，因此存在某种排列 $pi_m$，使每个序列按字母表 $cal(X)$ 的字典序重新排列。也就是说，这个排列 $pi_m$ 将序列 $x^n \( m \)$ 排列成 $lr(|cal(X)|)$ 的块，每个块长度为 $n t \( a_1 \)$，…，$n t \( a_(lr(|cal(X)|)) \)$：
#eqn("22.64",[$ pi_m \( x^n \( m \) \) = underbrace(a_1 dots.h.c a_1, n t \( a_1 \)) underbrace(a_2 dots.h.c a_2, n t \( a_2 \)) dots.h.c underbrace(a_(lr(|cal(X)|)) dots.h.c a_(lr(|cal(X)|)), n t \( a_(lr(|cal(X)|)) \)) . $])
。同样地，对应的置换算符 $pi_m$ 应用于量子态 $rho^(x^n \( m \))$，对应序列 $x^n \( m \)$：
#eqn("22.65",[$ pi_m \( rho^(x^n \( m \)) \) = underbrace(rho^(a_1) ⊗ dots.h.c ⊗ rho^(a_1), n t \( a_1 \)) ⊗ underbrace(rho^(a_2) ⊗ dots.h.c ⊗ rho^(a_2), n t \( a_2 \)) ⊗ dots.h.c ⊗ underbrace(rho^(a_(lr(|cal(X)|))) ⊗ dots.h.c ⊗ rho^(a_(lr(|cal(X)|))), n t \( a_(lr(|cal(X)|)) \)) . $])
。现在，我们假设 $n$ 相当大，大到每个 $n t \( a_1 \)$、…， $n t \( a_(lr(|cal(X)|)) \)$ 足够大，使得大数定律适用于置换序列中的每个块 $pi_m \( x^n \( m \) \)$ 以及张量积态 $pi_m \( rho^(x^n \( m \)) \)$。设$phi_(A A')^x$为每个$rho_(A')^x$的净化 在集合体 ${p_X \( x \) \, rho_(A')^x}$ 中，我们假设 Alice 可以访问系统 $A'$，Bob 可以访问系统 $A$。然后，对于每个 HSW 量子编码字 $rho_(A^(' n))^(x^n \( m \))$，存在某个净化 $phi_(A^n A^(' n))^(x^n \( m \))$，其中 
#eqn("22.66",[$ phi_(A^n A^(' n))^(x^n \( m \)) ≡ phi_(A_1 A'_1)^(x_1 \( m \)) ⊗ phi_(A_2 A'_2)^(x_2 \( m \)) ⊗ dots.h.c ⊗ phi_(A_n A'_n)^(x_n \( m \)) \, $])
 Alice 可以访问系统 $A^(' n) ≡ A'_1 dots.h.c A'_n$，Bob 可以访问系统 $A^n ≡ A_1 dots.h.c A_n$。对任何净化的张量积态 $phi^(x^n)$ 应用排列 $pi_m$ 得到 
#eqn("22.67",[$ pi_m \( phi^(x^n \( m \)) \) = underbrace(phi^(a_1) ⊗ dots.h.c ⊗ phi^(a_1), n t \( a_1 \)) ⊗ underbrace(phi^(a_2) ⊗ dots.h.c ⊗ phi^(a_2), n t \( a_2 \)) ⊗ dots.h.c ⊗ underbrace(phi^(a_(lr(|cal(X)|))) ⊗ dots.h.c ⊗ phi^(a_(lr(|cal(X)|))), n t \( a_(lr(|cal(X)|)) \)) \, $])
，我们假设排列作用于净化系统 $A^n$ 和系统 $A^(' n)$。

我们现在可以为折衷编码制定一个策略。Alice 从一个标准的按字典序排列的经典序列 $hat(x)^n$ 开始，其形式如（22.64）中所示。根据这个序列，她将状态 ${ phi_(A A')^(a_i) }$ 安排成 $lr(|cal(X)|)$ 块，每块长度为 $n_i ≡ n t \( a_i \) ≈ n p_X \( a_i \)$——所得到的状态形式与（22.67）中相同。由于 $n t \( a_i \)$ 足够大以使大数定律起作用，对于每一块，存在一个具有 $≈ 2^(n_i I \( A \; B \)_(cal(N) \( phi^(a_i) \)))$ 个辅助纠缠量子码字的辅助纠缠经典码，其中量子互信息 $I \( A \; B \)_(cal(N) \( phi^(a_i) \))$ 是相对于状态 $cal(N)_(A' arrow.r B) \( phi_(A A')^(a_i) \)$ 的。然后，这些 $lr(|cal(X)|)$ 个辅助纠缠经典码中的每一个消耗 $≈ n_i H \( A \)_(phi_A^(a_i))$ 个纠缠比特（即，每个状态 $(phi^(a_i))^(⊗ n_i)$ 是通过纠缠稀释和可忽略速率的经典通信从 $≈ n_i H \( A \)_(phi_A^(a_i))$ 个纠缠比特产生的）。 每个区块的纠缠辅助量子码字的形式为
#eqn("22.68",[$ U_(A^(n_i)) \( s \( l_i \) \) \( phi_(A^(n_i) A^(' n_i))^(a_i) \) U_(A^(n_i))^dagger \( s \( l_i \) \) \, $])
，其中$l_i$是大小为$≈ 2^(n_i I \( A \; B \)_(phi^(a_i)))$的信息集合中的一条消息，状态为$phi_(A^(n_i) A^(' n_i))^(a_i) = phi_(A_1 A'_1)^(a_i) ⊗ dots.h.c ⊗ phi_(A_(n_i) A'_(n_i))^(a_i)$，并且酉操作$U_(A^(n_i)) \( s \( l_i \) \)$的形式如（21.38）所示。注意，⟦22.68⟧中的码字在对Bob的系统$A^(n_i)$进行迹运算后都等于$rho_(A^(' n_i))^(a_i)$，无论Alice施加的具体酉操作是什么（这是注记21.4.1的内容）。然后，Alice确定将标准序列$hat(x)^n$排列为码字序列$x^n \( m \)$所需的排列$pi_m^(- 1)$，并将排列算符$pi_m^(- 1)$作用于她的系统$A^(' n)$，使她的信道输入密度算符成为HSW量子码字$rho_(A^(' n))^(x^n \( m \))$（我们对Bob的系统$A^n$进行迹运算并应用注记21.4.1以得到该结果）。她发送 她将系统 $A^(' n)$ 通过通道发送给 Bob。如果 Bob 忽略他在 $A^n$ 中纠缠的份额，他从通道接收到的状态是 $cal(N)_(A^(' n) arrow.r B^n) \( rho_(A^(' n))^(x^n \( m \)) \)$。然后，他将自己的 HSW 测量 ${ Lambda_(B^n)^m }$ 应用于从通道接收到的系统 $B^n$，并确定序列 $x^n \( m \)$，从而以几乎单位概率确定消息 $m$。此外，这个测量对状态的扰动可以忽略，因此测量后的状态在迹距离上与 Alice 通过通道发送的状态 $2 sqrt(epsilon)$ 近似相等（在下文中，我们假设测量不会改变状态，并在证明的最后收集误差项）。现在他知道 $m$ 后，他将置换算子 $pi_m$ 应用于他的系统 $B^n$，我们假设他已经 根据标准顺序$hat(x)^n$按字典顺序排列的纠缠部分$A^n$。他的状态随后如下：
#eqn("22.69",[$ ⨂_(i = 1)^(lr(|cal(X)|)) U_(A^(n_i)) \( s \( l_i \) \) (phi_(A^(n_i) A^(' n_i))^(a_i)) U_(A^(n_i))^dagger \( s \( l_i \) \) . $])
 在这一点上，他可以通过对系统$A^(n_i) A^(' n_i)$进行集体测量来解码$i$块中的消息$l_i$。他对每一个$lr(|cal(X)|)$个纠缠辅助经典码都这样操作，这样就完成了权衡编码的协议。总错误累积不会大于纠缠稀释误差，即第一次测量的$epsilon$、状态扰动的$2 sqrt(epsilon)$，以及$lr(|cal(X)|)$块最终测量误差的$lr(|cal(X)|) epsilon$之和。图 22.4 描述了一个例子的该协议。
#fig("22.4", [一种用于辅助与非辅助经典通信之间折衷编码的简单协议。Alice 希望发送经典消息 $m$，同时还发送消息 $l_1$、$l_2$ 和 $l_3$。她的 HSW 码本将消息 $m$ 映射到序列 $1231213$，进而得到 HSW 量子编码字 $rho^1 ⊗ rho^2 ⊗ rho^3 ⊗ rho^1 ⊗ rho^2 ⊗ rho^1 ⊗ rho^3$。这些状态的净化是如下纯态的张量积：$phi^1 ⊗ phi^2 ⊗ phi^3 ⊗ phi^1 ⊗ phi^2 ⊗ phi^1 ⊗ phi^3$，其中 Bob 拥有张量积中每个状态的净化。她开始时将这些状态按字典序排列成三块（该字母表中有三个字母）。对于每个块 $i$，她使用本地幺正操作对纠缠辅助经典码进行消息 $l_i$ 的编码。然后，她根据相关置换对自己所持的纠缠态进行置换 带有消息 $m$。她将她的系统输入到信道的多次使用中，Bob 接收输出。他的第一步操作是忽略他所持有的纠缠份额，并对所有信道输出执行集体 HSW 测量。他很可能可以确定消息 $m$，同时对信道输出的状态造成可忽略的扰动。根据消息 $m$，他执行 Alice 在编码器使用的排列的逆操作。他将他所持有的纠缠份额与排列后的信道输出结合。他最后的三次测量是 Alice 在编码器使用的三种纠缠辅助码，它们以高概率检测消息 $l_1$、$l_2$ 和 $l_3$。])[#image("/figures/F11712.png", width: 90%)]


我们现在展示经典通信的总速率如何加起来为 $I \( A X \; B \)_rho$，其中 $rho_(X A B)$ 是形式如（22.60）中的状态。首先，我们可以应用量子互信息的链式法则观察到总速率 $I \( A X \; B \)_rho$ 是 Holevo 信息 $I \( X \; B \)_rho$ 与条件量子互信息 $I \( A \; B \| X \)_rho$ 的和：
#eqn("22.70",[$ I \( A X \; B \)_rho = I \( X \; B \)_rho + I \( A \; B \| X \)_rho . $])
 它们实现速率 $I \( X \; B \)_rho$ 因为 Bob 首先解码 HSW 量子码字，其中可以有 $≈ 2^(n I \( X \; B \))$ 个。他的下一步是对 $lr(|cal(X)|)$ 个区块进行排列和解码，每个区块由在 $≈ n p_X \( x \)$ 次信道使用上的纠缠辅助经典码组成。每个纠缠辅助经典码传输 $≈ n p_X \( x \) I \( A \; B \)_(cal(N) \( phi^x \))$ 比特并消耗 $≈ n p_X \( x \) H \( A \)_(phi^x)$ 个量子比特。因此，这最后一部分的经典通信总速率为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$frac(upright("生成的比特数"), upright("信道使用次数"))$], [$≈ frac(∑_x n p_X \( x \) I \( A \; B \)_(cal(N) \( phi^x \)), ∑_x n p_X \( x \))$], text(size: 9.2pt)[(22.71)],
  [$$], [$= ∑_x p_X \( x \) I \( A \; B \)_(cal(N) \( phi^x \))$], text(size: 9.2pt)[(22.72)],
  [$$], [$= I \( A \; B \| X \)_rho \,$], text(size: 9.2pt)[(22.73)]
)
]
，类似地，纠缠消耗的总速率为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$frac(upright("消耗的 ebit 数"), upright("信道使用次数"))$], [$≈ frac(∑_x n p_X \( x \) H \( A \)_(phi^x), ∑_x n p_X \( x \))$], text(size: 9.2pt)[(22.74)],
  [$$], [$= ∑_x p_X \( x \) H \( A \)_(phi^x)$], text(size: 9.2pt)[(22.75)],
  [$$], [$= H \( A \| X \)_rho .$], text(size: 9.2pt)[(22.76)]
)
]
 这在定理的陈述中给出了资源不平等。]




==== 22.5.2　权衡编码包含时间共享



在继续讨论其他折衷编码设置之前，我们展示时间共享如何作为一种折衷编码策略的特例出现。回想（22.58）式，时间共享可以实现任意 $lambda$ 的速率 $lambda chi \( cal(N) \) + (1 - lambda) I \( cal(N) \)$，条件是 $0 lt.eq lambda lt.eq 1$。假设 $phi.alt_(A A')$ 是使信道互信息 $I \( cal(N) \)$ 最大化的纯态，并假设 ${ p_X \( x \) \, psi_(A')^x }$ 是使信道 Holevo 信息 $chi \( cal(N) \)$ 最大化的纯态集合（回想定理 13.3.2，为了最大化信道的 Holevo 信息，仅需考虑纯态）。时间共享仅是在这两种策略之间进行混合，我们可以构造一个形式如（22.60）式的经典-量子态，对于该态，时间共享结果成为所构造折衷码执行的策略：
#eqmulti("22.77",[$ sigma_(U X A B) ≡ (1 - lambda) \| 0 chevron.r chevron.l 0 \|_U ⊗ \| 0 chevron.r chevron.l 0 \|_X ⊗ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)\
+ lambda \| 1 chevron.r chevron.l 1 \|_U ⊗ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| 0 chevron.r chevron.l 0 \|_A ⊗ cal(N)_(A' arrow.r B) \( psi_(A')^x \) . $])
 在上文中，寄存器 $U$ 充当经典二进制标志，用于指示编码是一个纠缠辅助的经典容量达成编码，还是一个达到通道 Holevo 信息的编码。使用权衡编码时，Alice 可以向 Bob 传输的经典比特数为 $I \( A U X \; B \)_sigma$，其中我们假设 $U$ 和 $X$ 共同构成经典寄存器。然后，我们可以通过应用链式法则来评估该互信息：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A U X \; B \)_sigma$], [$= I \( A \; B \| X U \)_sigma + I \( X \; B \| U \)_sigma + I \( U \; B \)_sigma$], text(size: 9.2pt)[(22.78)],
  [$$], [$= (1 - lambda) I \( A \; B \)_(cal(N) \( phi.alt \)) + lambda [∑_x p_X \( x \) I \( A \; B \)_(\| 0 chevron.r chevron.l 0 \| ⊗ cal(N) \( psi^x \))] +$], text(size: 9.2pt)[],
  [$$], [$(1 - lambda) I \( X \; B \)_(\| 0 chevron.r chevron.l 0 \| ⊗ cal(N) \( phi.alt \)) + lambda I \( X \; B \)_({p \( x \) \, psi^x}) + I \( U \; B \)_sigma$], text(size: 9.2pt)[(22.79)],
  [$$], [$gt.eq (1 - lambda) I \( cal(N) \) + lambda chi \( cal(N) \) .$], text(size: 9.2pt)[(22.80)]
)
]
。第二个等式通过评估前两个条件互信息得出。不等式来自于假设 $I \( cal(N) \) = I \( A \; B \)_(cal(N) \( phi.alt \))$ 和 $chi \( cal(N) \) = I \( X \; B \)_({p \( x \) \, psi^x})$，量子互信息在乘积态上消失的事实，以及 $I \( U \; B \)_sigma gt.eq 0$。因此，在某些情况下，这种策略可能比时间共享略好一些，但对于某些通道 哪个 $phi.alt_(A') = ∑_x p \( x \) psi_(A')^x$，这种策略等同于时间共享，因为在后一种情况下 $I \( U \; B \)_sigma = 0$。

因此，时间共享作为权衡编码的一个特例出现。通常，我们可以尝试通过在定理 22.5.1 中对所有形式如（22.60）的状态选择进行优化，来看权衡编码是否在某些信道上胜过时间共享。



==== 22.5.3　在相干通信与经典通信之间的交易



我们通过将$lr(|cal(X)|)$纠缠辅助经典码升级为纠缠辅助相干码，简单地得到定理 22.5.1 的以下推论。该升级的方式与定理 22.1.1 的证明中的方法相同，因此我们省略证明。


#thmbox("推论", "22.5.1", none)[ 以下资源不等式对应于量子信道$cal(N)$:
#eqn("22.81",[$ ⟨cal(N)⟩ + H \( A \| X \)_rho [q q] gt.eq I \( A \; B \| X \)_rho [q arrow.r q q] + I \( X \; B \)_rho [c arrow.r c] \, $])
上纠缠辅助相干通信的可实现协议，其中$rho_(X A B)$是以下形式的状态：
#eqn("22.82",[$ rho_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( phi_(A A')^x \) \, $])
，并且状态$phi_(A A')^x$是纯态。 ]




==== 22.5.4　经典通信与纠缠辅助通信之间的交易 量子通信



我们以一个协议结束本节，该协议实现了辅助纠缠的经典和量子信息通信。它对于量子信道与三种资源——无噪声经典通信、无噪声量子通信和无噪声纠缠——之间的权衡是至关重要的。我们在第25章中详细研究了这种权衡，在那里我们展示了将该协议与量子传送、超密编码和纠缠分发相结合，足以实现动态量子香农理论中涉及这三种基本资源的任何任务。


#thmbox("推论", "22.5.2", [CQE 权衡编码])[以下资源 不等式对应于纠缠辅助的可实现协议 通过量子信道传递经典和量子信息 $cal(N)_(A' arrow.r B)$：
#eqn("22.83",[$ ⟨cal(N)⟩ + 1 / 2 I \( A \; E \| X \)_rho [q q] gt.eq 1 / 2 I \( A \; B \| X \)_rho [q arrow.r q] + I \( X \; B \)_rho [c arrow.r c] \, $])
 其中$rho_(X A B E)$是一个形式如次的状态：
#eqn("22.84",[$ rho_(X A B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi_(A A')^x \) \, $])
 状态$phi_(A A')^x$是纯态，$U_(A' arrow.r B E)^(cal(N))$是通道$cal(N)_(A' arrow.r B)$的等距延伸。 ]



#proofblock[考虑以下资源不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$⟨cal(N)⟩ + H \( A \| X \)_rho [q q]$], text(size: 9.2pt)[],
  [$$], [$gt.eq I \( A \; B \| X \)_rho [q arrow.r q q] + I \( X \; B \)_rho [c arrow.r c]$], text(size: 9.2pt)[(22.85)],
  [$$], [$gt.eq 1 / 2 I \( A \; B \| X \)_rho [q q] + 1 / 2 I \( A \; B \| X \)_rho [q arrow.r q] + I \( X \; B \)_rho [c arrow.r c] .$], text(size: 9.2pt)[(22.86)]
)
]
 第一个不等式是推论 22.5.1 中的陈述，第二个不等式来源于相干通信恒等式。经过资源抵消并注意到 $H \( A \| X \)_rho - 1 / 2 I \( A \; B \| X \)_rho = 1 / 2 I \( A \; E \| X \)_rho$，得到的资源不等式等价于（22.83）中的不等式。 ]




==== 22.5.5　经典通信与量子通信之间的交易



我们考虑的最后一种权衡编码协议是经典通信与量子通信之间的权衡。下面资源不等式的证明是通过将推论 22.5.2 中的协议与纠缠分发相结合得到的，方式与我们在推论 22.2.1 中所做的非常相似。因此，我们省略了证明。


#thmbox("推论", "22.5.3", none)[ 【CQ 权衡编码】以下资源不等式对应于在量子信道上实现同时经典和量子通信的可实现协议 $cal(N)_(A' arrow.r B)$:
#eqn("22.87",[$ ⟨cal(N)⟩ gt.eq I \( A chevron.r B X \)_rho [q arrow.r q] + I \( X \; B \)_rho [c arrow.r c] \, $])
 其中 $rho_(X A B)$ 是如下形式的状态:
#eqn("22.88",[$ rho_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( phi_(A A')^x \) \, $])
 且状态 $phi_(A A')^x$ 是纯态。 ]




=== 22.6　结论语



本章的主题是量子相干性的维持。如果爱丽丝和鲍勃在叠加态下执行编码和解码，他们可以执行强大的协议。在纠缠辅助的相干通信和相干态传输中，爱丽丝执行受控门而非条件门，鲍勃进行相干测量，将测量结果放入辅助寄存器而不破坏叠加态。此外，这两种协议中鲍勃的最终操作都是执行受控解耦单元操作，确保环境的状态与爱丽丝和鲍勃的最终状态无关。因此，相同的协议可以完成纠缠辅助相干通信和相干态传输的不同任务，而这些又可以生成一系列其他协议。 通过将它们与纠缠分发以及相干和非相干版本的传输与超密编码相结合。在这些其他生成的协议中，有纠缠辅助量子通信、量子通信、量子辅助态传输以及经典辅助态传输。本章的练习探讨了如果爱丽丝可以访问不同协议的环境时的进一步可能性——在这种情况下会产生最通用的相干传输版本。

权衡编码是本章最后部分的主题。在这里，我们讨论的问题是：在给定一定数量的某种资源的情况下，艾丽斯和鲍勃能够生成多少另一种资源？嘈杂的量子信道是信息可以传播的媒介最基本的描述，因此理解如何以最佳方式有效利用这种资源以实现各种目的非常重要。我们确定了一种协议，仅通过结合我们已经找到的用于经典通信和纠缠辅助相干通信的协议，就能实现经典和量子信息的纠缠辅助通信任务。第 25 章在更广泛的背景下继续探讨权衡编码的主题，并证明这里给出的协议，当 结合传送、超密编码和纠缠分发，对于一些感兴趣的信道是最优的，并且在一般情况下基本上是最优的。



=== 22.7　历史与延伸阅读



Devetak 等人（2004）；Devetak 等人（2008）表明，可以使纠缠辅助经典通信和有噪声超密编码的协议保持相干，从而得到定理 22.1.1 和推论 22.4.1。他们分别将这些协议称为“父协议”和“母协议”，因为通过将它们与纠缠分发、量子隐形传态和超密编码结合，可以生成量子香农理论中的许多其他协议。Horodecki 等人（2001）提出了一个有噪声超密编码的协议，但我们这里的协议利用了 Hsieh 等人（2008a）Hsieh、Devetak 和 Winter（）中的编码技术。Shor（2004b）（）首次证明了辅助与非辅助经典通信之间的交换编码定理，Devetak 和 Shor（2005）对此进行了后续研究。 通过找到经典通信和量子通信之间的折衷编码方案而得到的结果。过了一段时间，谢和怀尔德（Hsieh and Wilde, 2010a）将这两种编码方案推广，以得出定理 22.5.2 的结果。本章中给出的这些折衷结果的证明与（Shor (2004b); Devetak 和 Shor, 2005; Hsieh 和 Wilde (2010a)）中出现的证明不同。
