#import "../template.typ": *
== 第 23 章　私密经典通信

我们现在已经在第 20 章–第 22 章中看到，爱丽丝如何将经典或量子信息传递给鲍勃，也许甚至借助共享纠缠。有人可能会认为，这些通信任务是量子香农理论中最基本的任务，因为它们增进了我们对通过量子信道传输信息本质的理解。然而，在讨论经典信息的传输时，我们并没有规定这些经典信息是应该公开，使任何第三方可能部分或完全访问，还是私有，使任何第三方都无法访问。

本章建立了#idxterm("私有经典通信")私人经典容量定理，该定理给出了Alice可以在没有其他人知晓的情况下向Bob私下传递经典信息的最大速率。 宇宙知道她送给他的东西。对应于这一定理的信息处理任务的一个变体，是量子中最早被研究的任务之一 信息论，Bennett–Brassard-84 #idxterm("量子密钥分发")量子密钥分发协议是第一个提出利用量子力学在双方之间建立共享秘密密钥的协议。私有经典容量定理对量子密钥分发非常重要，因为它确定了双方生成共享秘密密钥的最大速率。

私人经典通信的另一个同样重要但不那么明显的用途是在相干信息速率下建立量子通信协议。第22.2节演示了一种迂回的方法来得出可以以相干信息速率可靠地通信量子信息的结论——回想一下，我们“相干化”了辅助纠缠的经典容量定理，然后利用了相干通信恒等式和纠缠的催化使用。通过私人经典编码建立相干信息速率的可实现性是另一种达到相同结果的方法，其附加好处是所得到的协议不需要纠缠的催化使用。

量子通信通过隐私的直觉来源于#idxterm("不可克隆定理")不可克隆定理。假设爱丽丝能够向鲍勃传递私密的经典信息，使得信道的环境（伊芙）无法区分爱丽丝正在向鲍勃传递哪个信息。也就是说，如果传输的信息是私密的，那么伊芙的状态与爱丽丝的信息完全无关。那么我们可以预期，通过利用私密经典码字的叠加，可能制作出这个私密经典码的相干版本。由于伊芙的状态与爱丽丝通过信道发送的量子信息无关，她无法“窃取”爱丽丝叠加态中的任何相干性。鉴于信道到鲍勃的整体演化情况， Eve是单一的，并且由于在该方案中Eve没有接收到任何量子信息，我们应当预期量子信息会出现在信道的接收端，以便Bob可以解码它。如果Eve能够获得关于私有经典信息的任何信息，那么当他们构建该私有经典代码的相干版本时，Bob就无法解码所有量子信息。否则，他们将违反不可克隆定理。我们将在下一章讨论私有经典通信的这一重要应用。

本章遵循与前几章类似的结构。我们首先详细说明用于私人经典通信的信息处理任务。第 23.2 节随后陈述了私人经典容量定理，接下来的两个部分分别证明可达性部分和反面部分。我们最后对私人经典容量进行一般性讨论，并简要概述秘钥辅助下的私人经典容量。



=== 23.1　信息处理任务



我们首先描述用于私人经典通信的信息处理任务（我们定义一个$(n \, P \, epsilon)$私人经典编码）。Alice从一个消息集合$cal(M)$中选择一个消息$m$。Alice准备一些状态$rho_(A^(' n))^m$作为量子信道$cal(N)_(A' arrow.r B)$的多次使用的输入，并传输它，在Bob的接收端产生以下状态：
#eqn("23.1",[$ cal(N)_(A^(' n) arrow.r B^n) \( rho_(A^(' n))^m \) \, $])
其中$cal(N)_(A^(' n) arrow.r B^n) ≡ \( cal(N)_(A' arrow.r B) \)^(⊗ n)$。

鲍勃使用解码 POVM ${Lambda_m}$ 来检测爱丽丝传送的消息 $m$。特定消息 $m$ 的出错概率如下：
#eqn("23.2",[$ p_e \( m \) = "Tr"{(I - Lambda_m) cal(N)_(A^(' n) arrow.r B^n) \( rho_(A^(' n))^m \)} \, $])
，因此最大出错概率为 
#eqn("23.3",[$ p_e^(*) ≡ max_(m ∈ cal(M)) p_e \( m \) \, $])
，其中 $p_e^(*) lt.eq epsilon ∈ [0 \, 1]$ 对于一个 $\( n \, P \, epsilon \)$ 码。该码的速率 $P$ 为 
#eqn("23.4",[$ P ≡ 1 / n log lr(|cal(M)|) . $])
。

到目前为止，上述私人经典编码的规范几乎与第 20.2 节中概述的经典信息传输规范相同。区分私人经典编码与公共编码的是以下额外的隐私条件。设 $U_(A' arrow.r B E)^(cal(N))$ 为信道 $cal(N)_(A' arrow.r B)$ 的等距扩展，因此送到环境 Eve 的互补信道 $hat(cal(N))_(A' arrow.r E)$ 如下：
#eqn("23.5",[$ hat(cal(N))_(A' arrow.r E) \( sigma \) ≡ "Tr"_B { cal(U)_(A' arrow.r B E)^(cal(N)) \( sigma \) } . $])
 如果 Alice 发送消息 $m$，则 Eve 的状态如下：
#eqn("23.6",[$ omega_(E^n)^m ≡ hat(cal(N))_(A^(' n) arrow.r E^n) \( rho_(A^(' n))^m \) . $])
 我们对 $epsilon$-隐私的条件是，无论 Alice 通过信道发送哪个消息 $m$，Eve 的状态总是接近一个固定状态 $sigma_(E^n)$：
#eqn("23.7",[$ ∀ m ∈ cal(M) : 1 / 2 lr(bar.v.double omega_(E^n)^m - sigma_(E^n) bar.v.double)_1 lt.eq epsilon . $])
 这个定义是隐私的最强定义，因为它意味着 Eve 无法获知关于 Alice 通过信道发送的消息 $med m$ 的任何信息。 该信道。图 23.1 描述了用于私密经典通信的信息处理任务。
#fig("23.1", [用于私人经典通信的信息处理任务。爱丽丝将一些私人信息$m$编码成量子码字$rho_(A^(' n))^m$，并通过量子信道的多次使用进行传输。这种协议的目标是鲍勃能够可靠地识别该信息，而信道的环境伊芙不应能够了解其中的任何内容。])[#image("/figures/F12136.png", width: 90%)]


如果存在一个适用于所有$epsilon ∈ \( 0 \, 1 \)$、$delta > 0$且足够大的$med n$的$(n \, P - delta \, epsilon)$私有经典编码，其中$epsilon$描述了编码的可靠性和隐私性，那么$cal(N)_(A' arrow.r B)$的私有经典通信速率$med P$是可实现的。信道$cal(N)_(A' arrow.r B)$的私有经典容量$C_P \( cal(N) \)$等于所有可实现私有经典通信速率的上确界。



==== 23.1.1　Eve的互信息



我们简要评论一下（23.7）中的条件如何意味着伊芙对传输消息的互信息很小。由（23.7）可得
#eqn("23.8",[$ epsilon gt.eq 1 / 2 ∑_(m ∈ cal(M)) 1 / lr(|cal(M)|) lr(bar.v.double omega_(E^n)^m - sigma_(E^n) bar.v.double)_1 = 1 / 2 lr(bar.v.double omega_(M E^n) - pi_M ⊗ sigma_(E^n) bar.v.double)_1 \, $])
，其中
#eqn("23.9",[$ omega_(M E^n) ≡ ∑_(m ∈ cal(M)) 1 / lr(|cal(M)|) \| m chevron.r chevron.l m \|_M ⊗ omega_(E^n)^m . $])
。 （23.8）中的标准意味着伊芙关于$M$的 Holevo 信息很小：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( M \; E^n \)_omega$], [$= H \( M \)_omega - H \( M \| E^n \)_omega$], text(size: 9.2pt)[(23.10)],
  [$$], [$= H \( M \| E^n \)_(pi ⊗ sigma) - H \( M \| E^n \)_omega$], text(size: 9.2pt)[(23.11)],
  [$$], [$lt.eq epsilon log lr(|cal(M)|) + g_2 \( epsilon \) .$], text(size: 9.2pt)[(23.12)]
)
]
。不等式是通过将 AFW 不等式（定理 11.10.3）应用到两个熵上得到的。因此，如果$epsilon$在$n$上呈指数小（对于我们的编码将会是这种情况），那么在渐近极限下可以使伊芙关于消息的信息变得任意小。



=== 23.2　私有经典容量定理



我们现在陈述本章的主要定理，即#idxterm("私有经典容量定理")私有经典容量定理。


#thmbox("定理", "23.2.1", [Devetak–Cai–Winter–Yeung])[量子信道$med cal(N)_(A' arrow.r B)$的私有经典容量$C_P \( cal(N) \)$等于该信道的正则化私有信息
#eqn("23.13",[$ C_P \( cal(N) \) = P_("reg") \( cal(N) \) \, $])
，其中
#eqn("23.14",[$ P_("reg") \( cal(N) \) ≡ lim_(k arrow.r oo) 1 / k P \( cal(N)^(⊗ k) \) . $])
。 私有信息$P \( cal(N) \)$定义为
#eqn("23.15",[$ P \( cal(N) \) ≡ max_rho [I \( X \; B \)_sigma - I \( X \; E \)_sigma] \, $])
，其中$rho_(X A')$是具有以下形式的经典-量子状态：
#eqn("23.16",[$ rho_(X A') ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A')^x \, $])
，并且$sigma_(X B E) ≡ cal(U)_(A' arrow.r B E)^(cal(N)) \( rho_(X A') \)$，其中$U_(A' arrow.r B E)^(cal(N))$是信道$cal(N)_(A' arrow.r B)$的等距扩展。 #idxterm("私有经典容量定理") ]


我们首先证明编码定理的可实现性部分，然后进行反向证明。回想一下，当信道是#idxterm("可降解信道")可退化时，私密信息是可加的（定理 13.6.3）。因此，对于这一类信道来说，（23.14）中的正则化不是必需的，信道的私密信息等于私密经典容量（实际上，定理 13.6.2 和下一章的结果表明，可退化信道的私密信息也等于其量子容量）。在一般情况下，为了刻画私密容量，私密信息的正则化似乎是必要的，因为存在一个信道的例子，其私密信息是超加性的。



=== 23.3　直接编码定理



本节给出了一个证明，即（23.15）中的私人信息是量子信道$cal(N)_(A' arrow.r B)$上#idxterm("私有经典容量定理！直接部分")私人经典通信的可实现速率。我们首先介绍该协议背后的直觉。艾丽斯的目标是构建一个满足两个属性的双索引码本${x^n \( m \, k \)}_(m ∈ cal(M) \, k ∈ cal(K))$：


#listblock((
li([1.], [Bob 应该能够检测到消息$med m$ 以及” 垃圾“变量$med k$，概率很高。来自经典 第 20 章的编码定理，我们的直觉是 只要他能做到，就应该能做到这一点。]),
li([2.], [随机化在“垃圾”变量$med k$上应大致覆盖伊芙的典型子空间 系统，使得每一个关于消息$m$的伊芙状态都像是 常数，独立于消息$med m$ 爱丽丝发送（我们想要代码） 满足（23.7））。我们从覆盖层获得的直觉 引理（第 17 章）是 “垃圾”变量集 $cal(K)$ 需要 至少按顺序为$lr(|cal(K)|) ≈ 2^(n I \( X \; E \))$ 爱丽丝大致覆盖了伊芙典型的亚空间。]),
))


我们生成代码的方法再次是随机的，因为我们可以调用在多次信道使用的渐近极限下成立的典型性特性。因此，如果爱丽丝选择满足上述标准的代码，她可以向鲍勃发送大约 $lr(|cal(M)|) ≈ 2^(n [I \( X \; B \) - I \( X \; E \)])$ 个可区分的信号，使得它们对伊芙而言是不可区分的。本节剩余部分致力于证明上述直觉是正确的。 图 23.2 显示了私有经典代码的结构。
#fig("23.2", [用于私密经典通信的编码结构。在这个说明性示例中，Alice 有八个码字，每个码字都表示为 $bullet$，并通过 $m ∈ {1 \, 2}$ 和 $k ∈ {1 \, 2 \, 3 \, 4}$ 进行索引。因此，她有兴趣发送两条消息之一，并且有一个“垃圾”变量 $med k$ 可用于对 Eve 的状态进行随机化。每个经典码字 $x^n \( m \, k \)$ 映射到 Bob 的典型子空间上的一个可区分子空间（图中显示了两个映射，同时显示了八个可区分子空间）。根据打包引理，我们的直觉是 Alice 可以可靠地发送大约 $2^(n I \( X \; B \))$ 个可区分信号。码字 ${x^n \( 1 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 和 ${x^n \( 2 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 各自被分组在一个框中，以表示它们构成了隐私放大集。在对 $k$ 进行随机化时，码字 ${x^n \( 1 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 均匀覆盖伊芙的典型子空间（${x^n \( 2 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 集合也是如此），这样在渐近极限下，伊芙几乎不可能区分爱丽丝是在发送 ${x^n \( 1 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 还是 ${x^n \( 2 \, k \)}_(k ∈ {1 \, 2 \, 3 \, 4})$ 中的码字。通过这种方式，伊芙无法确定爱丽丝正在传输哪条消息。渐近极限下，每个隐私放大集合的最小大小是 $≈ 2^(n I \( X \; E \))$。])[#image("/figures/F12137.png", width: 90%)]




==== 23.3.1　维度参数



在给出可达性证明之前，我们通过一些维数论证来确认上述直觉，并展示如何满足打包引理和覆盖引理的条件。假设 Alice 有一个集合 ${ p_X \( x \) \, rho_(A')^x }$，她可以从中生成随机码。令 $U_(A' arrow.r B E)^(cal(N))$ 表示信道 $cal(N)_(A' arrow.r B)$ 的等距扩展，令 $rho_(B E)^x$ 表示 Alice 输入 $rho_(A')^x$ 后 Bob 和 Eve 的联合状态：
#eqn("23.17",[$ rho_(B E)^x ≡ cal(U)_(A' arrow.r B E)^(cal(N)) \( rho_(A')^x \) . $])
 对于给定字母 $x$，Bob 和 Eve 的局部各自密度算符如下：
#eqn("23.18",[$ rho_B^x ≡ "Tr"_E {rho_(B E)^x} \, rho_E^x ≡ "Tr"_B {rho_(B E)^x} . $])
 Bob 和 Eve 的期望各自密度算符如下：
#eqn("23.19",[$ rho_B = ∑_x p_X \( x \) rho_B^x \, rho_E = ∑_x p_X \( x \) rho_E^x . $])
 给定特定输入序列 $x^n$，我们将上述状态的第 $n$ 个扩展定义如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(B^n)^(x^n)$], [$≡ "Tr"_(E^n) {rho_(B^n E^n)^(x^n)} \,$], text(size: 9.2pt)[(23.20)],
  [$rho_(E^n)^(x^n)$], [$≡ "Tr"_(B^n) {rho_(B^n E^n)^(x^n)} \,$], text(size: 9.2pt)[(23.21)],
  [$rho_(B^n)$], [$= ∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) rho_(B^n)^(x^n) \,$], text(size: 9.2pt)[(23.22)],
  [$rho_(E^n)$], [$= ∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) rho_(E^n)^(x^n) .$], text(size: 9.2pt)[(23.23)]
)
]
 表 23.1 对这些各种密度算符及其 相应的典型子空间和投影算符。
#tbl[
#tabcap("23.1")[此表列出了构建随机私有码所涉及的若干数学量。第一列列出这些量所属的参与方。第二列列出随机的经典或量子态。第三列给出了相应的典型集合或子空间。最后一列列出了量子态的典型子空间上的相应投影算子。]
#table(columns: 4, align: center, stroke: 0.5pt + luma(170), inset: 5pt, row-gutter: 4pt,
  table.header([#strong[派对]], [#strong[数量]], [#strong[典型集/子空间]], [#strong[投影仪]]),
  [爱丽丝], [$X$], [$T_delta^(X^n)$], [不适用],
  [鲍勃], [$rho_(B^n)$], [$T_(B^n)^delta$], [$Pi_(B^n)^delta$],
  [Bob 以 $x^n$ 为条件], [$rho_(B^n)^(x^n)$], [$T_(B^n \| x^n)^delta$], [$Pi_(B^n \| x^n)^delta$],
  [夏娃], [$rho_(E^n)$], [$T_(E^n)^delta$], [$Pi_(E^n)^delta$],
  [根据 $x^n$ 调整的伊芙], [$rho_(E^n)^(x^n)$], [$T_(E^n \| x^n)^delta$], [$Pi_(E^n \| x^n)^delta$]
)
]


以下与打包引理对应的四个条件适用于 Bob 的状态 ${rho_(B^n)^(x^n)}$、Bob 的平均密度算符 $rho_(B^n)$、Bob 的典型子空间 $T_(B^n)^delta$ 以及 Bob 的条件典型子空间 $T_(B^n \| x^n)^delta$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(B^n)^delta rho_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(23.24)],
  [$"Tr"{Pi_(B^n \| x^n)^delta rho_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(23.25)],
  [$"Tr"{Pi_(B^n \| x^n)^delta}$], [$lt.eq 2^(n (H \( B \| X \) + c delta)) \,$], text(size: 9.2pt)[(23.26)],
  [$Pi_(B^n)^delta rho_(B^n) Pi_(B^n)^delta$], [$lt.eq 2^(- n (H \( B \) - c delta)) Pi_(B^n)^delta \,$], text(size: 9.2pt)[(23.27)]
)
]
，其中 $c$ 是某个正常数（参见性质 15.2.7、性质 15.1.1、性质 15.1.2 和性质 15.1.3）。

对于伊芙的状态 ${rho_(E^n)^(x^n)}$、伊芙的典型子空间 $T_(E^n)^delta$ 以及伊芙的条件典型子空间 $T_(E^n \| x^n)^delta$，覆盖引理对应的以下四个条件成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(E^n)^delta rho_(E^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(23.28)],
  [$"Tr"{Pi_(E^n \| x^n)^delta rho_(E^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(23.29)],
  [$"Tr"{Pi_(E^n)^delta}$], [$lt.eq 2^(n (H \( E \) + c delta)) \,$], text(size: 9.2pt)[(23.30)],
  [$Pi_(E^n \| x^n)^delta rho_(E^n)^(x^n) Pi_(E^n \| x^n)^delta$], [$lt.eq 2^(- n (H \( E \| X \) - c delta)) Pi_(E^n \| x^n)^delta .$], text(size: 9.2pt)[(23.31)]
)
]


上述性质表明，我们可以使用打包引理和覆盖引理的方法来构建私密编码。考虑两个集合$cal(M)$和$cal(K)$，它们各自的大小如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|cal(M)|)$], [$= 2^(n [I \( X \; B \) - I \( X \; E \) - 6 c delta]) \,$], text(size: 9.2pt)[(23.32)],
  [$lr(|cal(K)|)$], [$= 2^(n [I \( X \; E \) + 3 c delta]) \,$], text(size: 9.2pt)[(23.33)]
)
]
，这样由有序对$\( m \, k \)$索引的乘积集合$cal(M) × cal(K)$的大小为
#eqn("23.34",[$ lr(|cal(M) × cal(K)|) = lr(|cal(M)|) lr(|cal(K)|) = 2^(n [I \( X \; B \) - 3 c delta]) . $])
。这些集合的大小表明，我们可以使用乘积集合$cal(M) × cal(K)$来发送经典信息，但我们可以使用$lr(|cal(M)|)$“隐私放大”集合，每个集合的大小为$lr(|cal(K)|)$，以减少伊芙对消息$med m$的了解（见图23.2）。



==== 23.3.2　随机代码构建



我们现在论证若爱丽丝根据集合
#eqn("23.35",[$ { p'_(X^(' n)) \( x^n \) \, rho_(A^(' n))^(x^n) } \, $])
随机选择，则存在一个好的私有经典码，码率为$P ≈ I \( X \; B \) - I \( X \; E \)$，其中$p'_(X^(' n)) \( x^n \)$是剪枝后的分布（参见第20.3.1节——回想一下该分布接近i.i.d.分布）。让我们根据分布$p'_(X^(' n)) \( x^n \)$选择$lr(|cal(M)|) lr(|cal(K)|)$个随机变量$X^n \( m \, k \)$，其中随机变量$X^n \( m \, k \)$的取值位于$cal(X)^n$。在随机选择这些码字后，码$cal(C) = {x^n \( m \, k \)}_(m ∈ cal(M) \, k ∈ cal(K))$就成为一个固定的码字集合$x^n \( m \, k \)$，它依赖于消息$m$和随机化变量$k$。

我们首先考虑 Bob 能多好地区分这对 $\( m \, k \)$，并论证随机码在平均错误概率的期望值上是好的，即所有码的平均错误概率期望值较低。打包引理是我们论证的基础。通过将打包引理（引理 16.3.1）应用于（23.24）–（23.27），存在一个 POVM ${ Lambda_(m \, k) }_(\( m \, k \) ∈ cal(M) × cal(K))$ 对应于码的随机选择，可以可靠地区分状态 ${ rho_(B^n)^(X^n \( m \, k \)) }_(m ∈ cal(M) \, k ∈ cal(K))$，具体含义如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$], [$= 1 - bb(E)_(cal(C)) {frac(1, lr(|cal(M)|) lr(|cal(K)|)) ∑_(m ∈ cal(M)) ∑_(k ∈ cal(K)) "Tr"{Lambda_(m \, k) rho_(B^n)^(X^n \( m \, k \))}}$], text(size: 9.2pt)[(23.36)],
  [$$], [$lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 (frac(2^(n (H \( B \| X \) + c delta)) lr(|cal(M) × cal(K)|), 2^(n (H \( B \) - c delta))))$], text(size: 9.2pt)[(23.37)],
  [$$], [$= 2 (epsilon + 2 sqrt(epsilon)) + 4 (frac(2^(n (H \( B \| X \) + c delta)) 2^(n [I \( X \; B \) - 3 c delta]), 2^(n (H \( B \) - c delta))))$], text(size: 9.2pt)[(23.38)],
  [$$], [$= 2 (epsilon + 2 sqrt(epsilon)) + 4 dot.op 2^(- n c delta) ≡ epsilon' \,$], text(size: 9.2pt)[(23.39)]
)
]
 其中第一个等号根据定义得到，第一个不等号通过将打包引理应用于（23.24）–（23.27）的条件得到，第二个等号通过代入（23.34）得到，而最后一个等号通过直接计算得到。通过选择足够大的 $n$，我们可以让 $epsilon'$ 任意地小。

现在让我们考虑相应的伊芙的密度算符 $rho_(E^n)^(X^n \( m \, k \))$。考虑将随机码 $cal(C)$ 分成 $lr(|cal(M)|)$ 个隐私放大集，每个集的大小为 $lr(|cal(K)|)$。每个密度算符的隐私放大集 $cal(C)_m ≡ { rho_(E^n)^(X^n \( m \, k \)) }_(k ∈ cal(K))$ 根据覆盖引理（引理 17.2.1）构成一个良好的覆盖码。每个隐私放大集 $cal(C)_m$ 的虚假密度算符如下：
#eqn("23.40",[$ hat(rho)_(E^n)^m ≡ 1 / lr(|cal(K)|) ∑_(k ∈ cal(K)) rho_(E^n)^(X^n \( m \, k \)) \, $])
，因为爱丽丝均匀随机地选择随机变量 $k$。每个隐私放大集 $cal(C)_m$ 的混淆误差 $o_e \( cal(C)_m \)$ 如下：
#eqn("23.41",[$ o_e \( cal(C)_m \) ≡ lr(bar.v.double hat(rho)_(E^n)^m - rho_(E^n) bar.v.double)_1 \, $])
，其中 $rho_(E^n)$ 在（23.23）中定义。覆盖引理（引理 17.2.1）指出，每个随机隐私放大集 $cal(C)_m$ 的混淆误差具有很高的 如果 $n$ 足够大并且 $lr(|cal(K)|)$ 按照（23.33）选择，则小概率为：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$Pr {o_e \( cal(C)_m \) lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)}$], text(size: 9.2pt)[],
  [$$], [$gt.eq 1 - 2 d_E^n exp {frac(- epsilon^3, 4) frac(lr(|cal(K)|) 2^(n (H \( E \| X \) - c delta)), 2^(n (H \( E \) + c delta)))}$], text(size: 9.2pt)[(23.42)],
  [$$], [$= 1 - 2 d_E^n exp {frac(- epsilon^3, 4) frac(2^(n [I \( X \; E \) + 3 c delta]) 2^(n (H \( E \| X \) - c delta)), 2^(n (H \( E \) + c delta)))}$], text(size: 9.2pt)[(23.43)],
  [$$], [$= 1 - 2 d_E^n exp {frac(- epsilon^3, 4) 2^(n c delta)} .$], text(size: 9.2pt)[(23.44)]
)
]
。特别地，让我们选择足够大的 $n$ 以使以下界成立：
#eqn("23.45",[$ Pr {o_e \( cal(C)_m \) lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)} gt.eq 1 - epsilon / lr(|cal(M)|) . $])
。我们能够这样做，是因为 $exp {- epsilon^3 2^(n c delta) \/ (4)}$ 随 $n$ 的增大而双指数衰减这一重要事实。（我们在这里也可以看到，为何必须有由任意小但严格为正的 $delta$ 提供的“回旋余地”。）

这种随机构造仅通过选择$n$足够大，就已经具备了我们在私有码中寻找的一些理想特性。Bob检测$m \, k$对的平均错误概率的期望很小，并且每个隐私放大集合的混淆错误很可能也很小。我们的希望是存在某种码，使得Bob可以保证检索消息$m$时，Eve的状态与该消息$m$无关。我们将在接下来的两节中论证，这样的优良私有码确实存在。



==== 23.3.3　去随机化



我们现在应用一个类似于在HSW编码定理证明中需要的去随机化论证。此处的论证更加微妙，因为我们希望找到一个具有良好经典通信性能的编码，同时保证它也具有良好的隐私性。我们需要确定在所有编码中存在一个良好私有编码的概率。如果这个概率非零，那么我们可以确定存在一个良好的私有编码。

正如我们在本节开头所说，一个好的私有编码具有两个特性：编码对于经典通信是$epsilon$-好的，并且它也是$epsilon$-私有的。设$E_0$表示随机编码$cal(C)$在经典通信中是$epsilon$-好的事件：
#eqn("23.46",[$ E_0 = {macron(p)_e \( cal(C) \) lt.eq epsilon} \, $])
此处我们暂时将性能标准限制为平均错误概率。设$E_m$表示随机编码中第$m$条消息是$epsilon$-私有的事件：
#eqn("23.47",[$ E_m = {o_e \( cal(C)_m \) lt.eq epsilon} . $])
我们希望上述所有事件都为真，或者等价地，我们希望上述事件的交集发生：
#eqn("23.48",[$ E_("priv") ≡ E_0 ∩ ⋂_(m ∈ cal(M)) E_m . $])
如果在所有编码上，上述事件发生的概率为正，则存在一个特定的编码满足上述条件。 让我们改为考虑上述事件的补集（不存在良好私有代码的事件）：
#eqn("23.49",[$ E_("priv")^c = E_0^c ∪ ⋃_(m ∈ cal(M)) E_m^c . $])
 然后我们可以利用概率论中的并集界来界定补充事件$med E_("priv")^c$的概率如下：
#eqn("23.50",[$ Pr {E_0^c ∪ ⋃_(m ∈ cal(M)) E_m^c} lt.eq Pr {E_0^c} + ∑_(m ∈ cal(M)) Pr {E_m^c} . $])
 因此，如果我们可以使事件 $E_("priv")^c$ 的概率很小，那么事件 $E_("priv")$（存在良好私有代码）的概率就会很高。

让我们首先界定事件 $E_0^c$ 的概率。马尔可夫不等式指出，对于非负随机变量 $Y$ 和严格正的 $alpha$，下列关系成立：
#eqn("23.51",[$ Pr {Y gt.eq alpha} lt.eq frac(bb(E) {Y}, alpha) . $])
 我们可以应用马尔可夫不等式，因为随机平均误差概率 $macron(p)_e \( cal(C) \)$ 总是非负的：
#eqn("23.52",[$ Pr {E_0^c} = Pr {macron(p)_e \( cal(C) \) gt.eq (epsilon')^(3 \/ 4)} lt.eq frac(bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}, (epsilon')^(3 \/ 4)) lt.eq epsilon' / (epsilon')^(3 \/ 4) = root(4, epsilon') . $])
 所以我们现在对补事件 $E_0^c$ 的概率有了一个很好的界限。

现在让我们界定事件 $E_m^c$ 的概率。上一节中的界限已经给出了我们所需的内容：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {E_m^c}$], [$= Pr {o_e \( cal(C)_m \) > epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)}$], text(size: 9.2pt)[(23.53)],
  [$$], [$< epsilon / lr(|cal(M)|) \,$], text(size: 9.2pt)[(23.54)]
)
]
，这意味着 
#eqn("23.55",[$ ∑_(m ∈ cal(M)) Pr {E_m^c} < lr(|cal(M)|) epsilon / lr(|cal(M)|) = epsilon . $])


所以现在可以得出互补事件的概率很小：
#eqn("23.56",[$ Pr {E_("priv")^c} lt.eq root(4, epsilon') + epsilon \, $])
 并且有很高的概率存在一个好的代码：
#eqn("23.57",[$ Pr {E_("priv")} gt.eq 1 - (root(4, epsilon') + epsilon) . $])


因此，存在一个特定的编码 $cal(C)$，其解码经典信息时的平均错误概率很小：
#eqn("23.58",[$ macron(p)_e \( cal(C) \) lt.eq (epsilon')^(3 \/ 4) \, $])
，并且每个隐私放大集合的混淆错误也很小：
#eqn("23.59",[$ ∀ m : o_e \( cal(C)_m \) lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon) . $])
。去随机化后的编码 $cal(C)$ 如下：
#eqn("23.60",[$ cal(C) ≡ {x^n \( m \, k \)}_(m ∈ cal(M) \, k ∈ cal(K)) \, $])
，使得每个码字 $x^n \( m \, k \)$ 都是一个确定性变量。去随机化编码的每个隐私放大集合如下：
#eqn("23.61",[$ cal(C)_m ≡ {x^n \( m \, k \)}_(k ∈ cal(K)) . $])


回顾来看，（23.57）中的结果或许令人惊讶。通过以随机方式选择私有代码，并将私有代码的区块长度 $n$ 选择得足够大，用这种方式构建的绝大多数代码都是好的私有代码！



==== 23.3.4　删节



我们希望进一步加强上述结果，使得代码不仅具有较低的平均错误概率，而且具有较低的最大错误概率。我们像以前一样从代码中删除码字，但在使用删除论证时必须小心，因为我们需要确保代码在删除码字后仍然具有良好的隐私性。

我们可以以类似于习题 2.2.1 的方式，将马尔可夫不等式应用于精简上。可以将马尔可夫不等式应用于（23.52）中平均误码率的上界，以表明最多只有 $sqrt(epsilon')$ 的码字其误码率大于 $root(4, epsilon')$。我们可以仅从私有码中剔除表现最差的 $sqrt(epsilon')$ 个码字。但以这种方式剔除并不能保证每个隐私增益集合中的码字数量相同。因此，我们在每个隐私增益集合中剔除表现最差的 $sqrt(epsilon')$ 部分码字。然后，我们再剔除表现最差的 $sqrt(epsilon')$ 部分隐私增益集合。剔除后的集合 $cal(M)'$ 和 $cal(K)'$ 都变为其原始大小的 $1 - sqrt(epsilon')$。我们将剔除后的码定义如下：
#eqn("23.62",[$ cal(C)' ≡ {x^n \( m \, k \)}_(m ∈ cal(M)' \, k ∈ cal(K)') \, $])
 经过删节的代码具有以下隐私放大集合：
#eqn("23.63",[$ cal(C)'_m ≡ {x^n \( m \, k \)}_(k ∈ cal(K)') . $])
 当 $n$ 较大时，删节对私有代码的速率影响可以忽略不计。

在执行上述删去操作后，每个隐私增幅集合仍然具有良好的隐私属性吗？每个删去后的隐私增幅集合的虚假密度算符如下：
#eqn("23.64",[$ hat(rho)_(E^n)^(m') ≡ 1 / lr(|cal(C)'_m|) ∑_(k ∈ cal(K)') rho_(E^n)^(x^n \( m \, k \)) . $])
 可以证明，去随机化码中的虚假密度算符在迹距离上与删去码中的虚假密度算符$2 sqrt(epsilon')$接近：
#eqn("23.65",[$ ∀ m ∈ cal(M)' lr(bar.v.double hat(rho)_(E^n)^(m') - hat(rho)_(E^n)^m bar.v.double)_1 lt.eq 2 sqrt(epsilon') \, $])
 因为这些算符在删去后只损失了它们质量的一小部分。

我们现在不再使用带撇号的符号来表示删减后的代码。因此，删减后的代码$med cal(C)$具有良好的隐私性：
#eqn("23.66",[$ ∀ m ∈ cal(M) lr(bar.v.double hat(rho)_(E^n)^m - rho_(E^n) bar.v.double)_1 lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon) + 2 sqrt(epsilon') \, $])
以及可靠的通信性：
#eqn("23.67",[$ ∀ m ∈ cal(M) \, k ∈ cal(K) p_e \( cal(C) \, m \, k \) lt.eq root(4, epsilon') . $])
。第一个表达式是通过将三角不等式应用于（23.59）和（23.65）得出的。

我们通过总结私有编码的操作来结束证明。爱丽丝从消息集合 $cal(M)$ 中选择消息 $med m$，并从 $cal(K)$ 中均匀随机选择随机变量 $k$。她将这些编码为 $x^n \( m \, k \)$，并将量子码字 $rho_(A^(' n))^(x^n \( m \, k \))$ 输入信道。鲍勃接收到状态 $rho_(B^n)^(x^n \( m \, k \))$ 并执行 POVM ${ Lambda_(m \, k) }_(\( m \, k \) ∈ cal(M) × cal(K))$，以概率 $1 - root(4, epsilon')$ 正确确定对 $m$ 和 $k$。该编码保证伊芙几乎不知消息 $med m$ 的内容。该私有编码的私有通信速率 $med P$ 等于以下表达式：
#eqn("23.68",[$ P ≡ 1 / n log lr(|cal(M)|) = I \( X \; B \) - I \( X \; E \) - 6 c delta . $])
 这就完成了直接编码定理的证明。

我们注意到，上述证明即使在 Eve 并未获得信道的完全净化的情况下也适用。也就是说，假设该信道有一个输入 $A'$ 对 Alice，两个输出 $B$ 和 $E$ 分别给 Bob 和 Eve。那么该信道对某个环境 $F$ 存在等距扩展。在这种情况下，对于某个使 Holevo 信息差非负的经典–量子态输入，私有信息 $I \( X \; B \) - I \( X \; E \)$ 仍然是可实现的。然而，总是可以将两个输出 $E$ 和 $F$ 都交给窃听者（这就是我们在上述定理中证明的设定）。将信道的完全净化交给环境可以确保传输的信息对“宇宙的其他部分”（任何其他人）是私密的 预期接收方），因此它在任何私密信息传输协议中都能提供最高标准的安全性。



=== 23.4　逆定理

 #idxterm("私有经典容量定理！反向")我们现在证明私人经典容量定理的逆部分，这表明私人信息的正则化是私人经典容量的上界。我们假设爱丽丝和鲍勃试图完成秘密密钥生成的任务。正如我们在其他逆向证明中所论证的那样（参见第 20.3.2 节和第 21.5 节），生成这种静态资源的容量只能比私人经典通信的容量大，因为爱丽丝和鲍勃总是可以使用无噪声的私人信道来建立共享秘密密钥。在这样的任务中，爱丽丝首先准备一个最大相关状态 $overline(Phi)_(M M')$ 并将 $M'$ 变量编码为码字 $rho_(A^(' n))^m$。这种编码会导致一个状态的 以下形式，在 Alice 通过信道的多次独立使用传输她的系统 $A^(' n)$ 之后：
#eqn("23.69",[$ omega_(M B^n E^n) ≡ 1 / lr(|cal(M)|) ∑_(m ∈ cal(M)) \| m chevron.r chevron.l m \|_M ⊗ cal(U)_(A^(' n) arrow.r B^n E^n)^(cal(N)) \( rho_(A^(' n))^m \) . $])
 Bob 最终应用解码信道 $cal(D)_(B^n arrow.r M')$ 来恢复他所共享的秘密密钥：
#eqn("23.70",[$ omega_(M M' E^n) ≡ cal(D)_(B^n arrow.r M') \( omega_(M B^n E^n) \) . $])
 对于一个 $\( n \, [log lr(|cal(M)|)] \/ n \, epsilon \)$ 秘密密钥生成协议，以下条件成立：
#eqn("23.71",[$ 1 / 2 lr(bar.v.double omega_(M M' E^n) - overline(Phi)_(M M') ⊗ sigma_(E^n) bar.v.double)_1 lt.eq epsilon \, $])
 使得 Eve 的状态 $med sigma_(E^n)$ 是一个与秘密密钥 $overline(Phi)_(M M')$ 无关的恒定状态。特别地，上述条件意味着 Eve 关于 $M$ 的信息量很小：
#eqn("23.72",[$ I \( M \; E^n \)_omega lt.eq f \( lr(|cal(M)|) \, epsilon \) \, $])
 我们在此应用第 23.1.1 节中的推理，使用 $med f \( lr(|cal(M)|) \, epsilon \) ≡ epsilon log lr(|cal(M)|) + g_2 \( epsilon \)$。秘密密钥生成的速率等于 $1 / n log lr(|cal(M)|)$。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|cal(M)|)$], [$= I \( M \; M' \)_(overline(Phi))$], text(size: 9.2pt)[(23.73)],
  [$$], [$lt.eq I \( M \; M' \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(23.74)],
  [$$], [$lt.eq I \( M \; B^n \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(23.75)],
  [$$], [$lt.eq I \( M \; B^n \)_omega - I \( M \; E^n \)_omega + 2 f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(23.76)],
  [$$], [$lt.eq P \( cal(N)^(⊗ n) \) + 2 f \( lr(|cal(M)|) \, epsilon \) .$], text(size: 9.2pt)[(23.77)]
)
]
 第一个等号成立是因为共享随机态 $overline(Phi)_(M M')$ 的互信息等于 $log lr(|cal(M)|)$。第一个不等式是通过将 AFW 不等式应用于（23.71）得出的。 第二个不等式来自量子数据处理。第三个不等式来自（23.72），而最后一个不等式是因为（23.69）中的经典-量子态具有特定分布和状态选择，而这种选择总是导致私密信息的值不大于张量积通道 $cal(N)^(⊗ n)$ 的私密信息。将所有这些结合起来，我们得到 
#eqn("23.78",[$ 1 / n log lr(|cal(M)|) (1 - 2 epsilon) lt.eq 1 / n P \( cal(N)^(⊗ n) \) + 2 / n g_2 \( epsilon \) . $])
。因此，如果我们考虑一系列 $\( n \, [log lr(|cal(M)|)] \/ n \, epsilon_n \)$ 私密经典通信协议，其速率为 $P - delta_n = 1 / n log lr(|cal(M)|)$，且 $lim_(n arrow.r oo) epsilon_n = lim_(n arrow.r oo) delta_n = 0$，那么上述界变为 
#eqn("23.79",[$ (P - delta_n) (1 - 2 epsilon_n) lt.eq 1 / n P \( cal(N)^(⊗ n) \) + 2 / n g_2 \( epsilon_n \) . $])
。取极限当 $n arrow.r oo$ 时，就可以确定可实现速率 $P$ 必然满足 $P lt.eq P_("reg") \( cal(N) \)$，其中 $P_("reg") \( cal(N) \)$ 是在（23.14）中给出的正则化私密信息。


#exer("23.4.1")[ 证明从爱丽丝到鲍勃的正向公共经典通道的自由访问 不能提高量子通道的私有经典容量。 ]




=== 23.5　私人经典容量的讨论



最后一节讨论了私人经典容量的一些重要方面。其中两个结果与定理 23.2.1 只提供了私人经典容量的正则化表征有关，最后一个问题则是询问如果发送者和接收者在通信开始前共享一个密钥，能够实现什么样的私人经典通信速率。有关完整细节，我们建议读者参考量子香农理论文献中的原始论文。



==== 23.5.1　私人信息的超加性



定理 23.2.1 说明，一个量子信道#idxterm("私人信息！超加性")的私有经典容量等于该信道的正则化私有信息。如我们之前所说（在第 21 章开头），从实际角度来看，正则化公式并不是特别有用，因为无法执行它所提出的优化任务；从信息理论的角度来看，它也不理想，因为这种正则化并不能将公式确定为容量的唯一度量。

鉴于正则化公式的不理想性质，对于任意量子信道来说，在定理 23.2.1 中真的有必要进行正则化吗？有趣的是，在一般情况下答案似乎是“是的”（然而，如果信道是#idxterm("可降解信道")可降解的，我们知道就没有必要）。原因是存在一个信道$cal(N)$的例子，其私有信息严格超加性：
#eqn("23.80",[$ m P \( cal(N) \) < P (cal(N)^(⊗ m)) \, $])
对于某个正整数$med m$。具体来说，Smith 等人显示了某个特定 Pauli 信道的私有信息表现出这种超加性（Smith et al., 2008）。为此，他们计算了该信道的私有信息$P \( cal(N) \)$。接下来，他们考虑在将量子比特传入信道之前执行一个$m$量子比特的“重复码”。重复码是一种量子 执行以下编码的代码：
#eqn("23.81",[$ alpha \| 0 chevron.r + beta \| 1 chevron.r arrow.r alpha \| 0 chevron.r^(⊗ m) + beta \| 1 chevron.r^(⊗ m) . $])
 在将特定状态通过重复编码然后通过 $m$ 个信道实例发送时评估私有信息，得到的值高于 $m P \( cal(N) \)$，这意味着在（23.80）中存在严格不等式。因此，私有信息公式 $P \( cal(N) \)$ 的可加性在一般情况下不成立。

这一结果的含义是，我们实际上并不理解在不可降解的量子信道上私密传输信息的最佳方式，因此这仍然是正在进行研究的课题。



==== 23.5.2　私有经典容量的超可加性



特定信道的私人信息可能是超加性的（如前一节所讨论的），因此正则化的 #idxterm("私有经典容量！超级加性") 私人信息是我们对该信息处理任务容量的最佳刻画。在 尽管如此，我们仍然可能希望某个最终的私有经典容量公式是可加的（某个公式，而不是私有信息 $P \( cal(N) \)$）。有趣的是，事实也并非如此。

为了澄清这一点，假设$P^(?) \( cal(N) \)$是某个私有经典容量的公式。如果它是加法公式，那么它应当是信道函数的可加性函数：
#eqn("23.82",[$ P^(?) \( cal(N) ⊗ cal(M) \) = P^(?) \( cal(N) \) + P^(?) \( cal(M) \) . $])
 Li #emph("et al")。通过巧妙地通过信道构造（Li等，2009）来证明，任何提出的私有容量公式都不可能成立这一点（Li 等，2009）。具体来说，他们构造了一个特定的信道$cal(N)$，其容量为单字母的 #emph("classical")。信道的经典容量明显上界，这意味着其私有经典容量也同样如此。设$D$为上界，使得$P^(?) \( cal(N) \) lt.eq D$。此外，他们考虑了50%的擦除通道，这个通道将输入状态传递给Bob，并将抹除符号传递给Eve，使用。 概率$med 1 \/ 2$ 并以概率$med 1 \/ 2$ 将输入状态提供给 Eve，同时向 Bob 发送一个擦除符号。这样的信道在发送私有经典信息方面的容量为零，本质上是因为 Eve 获得的信息量平均与 Bob 相同。因此，$P^(?) \( cal(M) \) = 0$。尽管如此，Li 等人表明张量积信道 $cal(N) ⊗ cal(M)$ 的私有经典容量超过 $D$。我们可以因此得出结论，这两个信道允许私有经典容量的超加性：
#eqn("23.83",[$ P^(?) \( cal(N) ⊗ cal(M) \) > P^(?) \( cal(N) \) + P^(?) \( cal(M) \) \, $])
，并且（23.82）在一般情况下不成立。更深入地说，他们的结果表明，即使找到比定理 23.2.1 中的公式更理想的表征，其私有经典容量本身也是非加性的。因此，可能很难 获得一般量子信道的私人经典容量的理想表征。



==== 23.5.3　秘密密钥辅助私有经典通信



定理 23.2.1 的直接编码部分展示了如何以私有信息速率 $P \( cal(N) \)$ 通过量子信道 $cal(N)$ 发送私有经典信息 #idxterm("私有经典通信！秘密密钥辅助")。一个自然的扩展是考虑在通信开始前 Alice 和 Bob 共享一个密钥的情景。Alice 和 Bob 共享的且对 Eve 保密的秘密密钥是如下形式的三方态：
#eqn("23.84",[$ overline(Phi)_(A B) ⊗ sigma_E \, $])
，其中 $overline(Phi)_(A B)$ 是最大相关态，$sigma_E$ 是一个在 Eve 系统上的状态，与 Alice 和 Bob 共享的密钥无关。像纠缠辅助容量定理一样，我们假设他们从某个第三方获取该秘密密钥，并且第三方确保密钥保持安全。

所得的容量定理被称为秘密密钥辅助的私有经典容量定理，它描述了秘密密钥消耗与私有经典通信之间的权衡。在这种情形下的主要思想是展示存在一个协议，可以以每次信道使用传输$I \( X \; B \)$私有比特的速率发送私有经典信息，同时以每次信道使用消耗$I \( X \; E \)$秘密密钥比特的速率，其中这些信息量是相对于定理 23.2.1 中的状态而言的。实现这些速率的协议几乎与我们在直接编码定理证明中给出的协议完全相同，只是有一个区别。不是以$I \( X \; E \)$的速率牺牲经典比特来随机化伊芙对消息的知识 （回想一下，我们的随机化变量必须从大小为 $≈ 2^(n I \( X \; E \))$ 的集合中均匀随机选择），发送方利用秘密密钥来实现这一点。反向证明表明，该策略是最优的（具有多字母表征）。因此，我们得出以下容量定理。


#thmbox("定理", "23.5.1", [使用密钥辅助的容量定理])[量子信道$cal(N)$的使用密钥辅助的私有经典容量区域$C_("SKA") \( cal(N) \)$由
#eqn("23.85",[$ C_("SKA") \( cal(N) \) = overline(⋃_(k = 1)^oo 1 / k tilde(C)_("SKA")^(\( 1 \)) \( cal(N)^(⊗ k) \)) \, $])
给出，其中上横线表示集合的闭包。$tilde(C)_("SKA")^(\( 1 \)) \( cal(N) \)$是所有$P \, S gt.eq 0$的集合，满足
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$P$], [$lt.eq I \( X \; B \)_sigma - I \( X \; E \)_sigma + S \,$], text(size: 9.2pt)[(23.86)],
  [$P$], [$lt.eq I \( X \; B \)_sigma .$], text(size: 9.2pt)[(23.87)]
)
]
，其中$P$是私有经典通信的速率，$S$是密钥消耗的速率，状态$sigma_(X B E)$具有以下形式：
#eqn("23.88",[$ sigma_(X B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) (rho_(A')^x) \, $])
，并且$U_(A' arrow.r B E)^(cal(N))$是信道的一个等距扩展。 ]


证明上述不等式是可达的，可以通过在定理 23.2.1 的直接编码部分的协议与前述用于秘密密钥辅助私人经典通信的协议之间进行时间共享来实现。



=== 23.6　历史与延伸阅读



Bennett 和 Brassard（1984）设计了第一个通过量子信道发送私有经典数据的协议。那里给出的协议后来被称为量子密钥分发，现在已经成为一个独立发展的繁荣领域（Scarani 等，2009）。Devetak（2005）和 Cai 等（2004）证明了本章所给出的私有经典容量的表征（两者都使用了本章回顾的技术）。Hsieh 等（2008b）Hsieh, Luo 和 Brun（）证明了第 23.5.3 节所给出的秘密密钥辅助协议的可实现性，Wilde（2011）证明了逆定理并陈述了秘密密钥辅助容量定理。后续工作表征了公共经典通信、私有经典之间的完整权衡 通信和密钥（Hsieh 和 Wilde, 2009；Wilde 和 Hsieh, 2012a）。Smith 等（2008）表明私人信息可以表现出超加性，而 Li 等（2009）表明私人经典容量通常是非加性的。Elkouss 和 Strelchuk（2015）展示了一个显著的超加性效应，这表明需要一个正规化表达式来确定任意信道的私人容量。Smith（2008）随后表明，对称侧信道辅助的私人经典容量是可加的。Datta 和 Hsieh（2010）展示了适用于量子信道的通用私人编码。

一种不同的、更弱的安全概念是基于窃听者无法从她系统上进行的任何测量中学到太多信息。虽然这种概念看起来可能与我们在本章讨论的安全概念相似，但实际上它有很大不同（König 等，2007），并且是#idxterm("信息锁定")信息的基础。 锁定效应（DiVincenzo 等，2004）。存在令人印象深刻的信息锁定方案（Hayden 等（2004b）Hayden、Leung、Shor 和 Winter；Dupuis 等，2013；Fawzi 等，2013），最近， 锁定 #idxterm("锁定容量") 通道容量被引入并加以限定（Guha 等，2014）， 针对特定通道进行了计算（Winter(2015a)，），并进一步发展（Lupo 和 Lloyd, 2014；Lupo 和 Lloyd, 2015）。
