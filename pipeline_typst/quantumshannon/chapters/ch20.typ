#import "../template.typ": *
== 第 20 章　经典通信

本章开始我们对量子香农理论中“动态”信息处理任务的探索，其中“动态”一词表示量子信道连接发送者和接收者，他们的目标是利用这一资源进行通信。我们特别考虑这样一种情景：发送者爱丽丝希望向接收者鲍勃传递经典信息，而我们在此证明的容量定理是香农在经典信息理论中的嘈杂信道编码定理（在第 2.2 节回顾）的一种特定推广。在后续章节中，我们将看到香农定理的其他推广，取决于可用于辅助通信的资源，或者他们是试图传递经典信息还是量子信息。出于这个原因及其他原因， 量子香农理论比经典信息理论丰富得多。

在量子信道上传输经典信息的天真方法是让爱丽丝和鲍勃简单地模仿香农噪声信道编码定理中使用的方法。也就是说，他们根据某种分布随机选择一个经典编码$p_X \( x \)$，而鲍勃根据某种POVM对量子信道的输出进行单独测量。输出端的POVM会引入某种条件概率分布$p_(Y \| X) \( y \| x \)$，我们可以进一步将其视为一个诱导的经典信道。该信道的经典互信息$I \( X \; Y \)$是一个可实现的通信速率，而爱丽丝和鲍勃的最佳策略是对所有爱丽丝输入信道的情况以及鲍勃在输出端可能进行的所有测量优化互信息。由此得到的量是 等于鲍勃的优化可访问信息，我们之前在第 10.9.2 节讨论过。

如果上述编码策略是最优的，那么对于经典通信的信息处理任务来说，就不会有太多有趣的内容可说（事实上，第 15 章和第 16 章中我们开发的所有工具也就不再需要！）。这可能是第一个暗示上述策略不一定最优的线索。此外，我们从第 11 章知道，霍列沃信息是可获取信息的上界，而这个上界可能会让我们想知道，它是否也可以作为经典通信的可实现速率，鉴于可获取信息是可实现的。

本章的主要定理是经典容量定理（也称为霍列沃–舒马赫–韦斯特莫兰定理），它指出量子信道的霍列沃信息是经典通信的可实现速率。与可获取信息相比，霍列沃信息在数学上更容易操作。其可实现性的证明表明，上述策略通常不是最优的，证明还显示，通过对所有信道输出执行集体测量，发送方和接收方可以将霍列沃信息作为经典通信的速率实现。因此，这一策略从根本上利用了译码器上的量子力学效应，并表明要达到霍列沃信息，这种方法是必要的。 虽然该策略在解码器处利用了集体测量，但它并未在编码器处使用纠缠态。也就是说，发送方可以输入在所有信道输入之间纠缠的量子态，而这种编码器纠缠可能会提高经典通信速率。

经典容量定理的一个主要缺点（在量子香农理论中的许多其他结果也是如此）是，它只证明了Holevo信息是经典通信的可实现速率——其反定理是一个“多字母”反定理，这意味着在一般情况下可能需要在潜在无限次的信道使用上评估Holevo信息。容量定理的多字母性质意味着对于一般信道的优化任务是不可解的，因此进一步意味着我们对一般量子信道的实际经典容量知之甚少。现在，有许多自然的量子信道，如去极化信道和相位退相干信道，其经典容量是已知的（Holevo信息变为“ 对于这些信道的“单字母”），这些结果意味着我们已经完全理解了这些信道的经典信息传输能力。所有这些结果都与量子信道的 Holevo 信息的可加性有关，我们在第 13 章中已经研究过。

我们提到过，Holevo–Schumacher–Westmoreland 编码策略在编码器中并未使用纠缠输入。但一个自然的问题是，考虑到纠缠是许多量子协议的资源，编码器上的纠缠是否可以提升经典信息传输速率。这个问题被称为加性猜想，并且多年未解，但 Hastings（2009）提供了一个证明，表明纠缠输入可以增加某些信道的通信速率。因此，对于这些信道，单字 Holevo 信息并不是经典容量的恰当刻画（然而，这并不是说除了 Holevo 信息之外没有其他可能的单字方式来刻画经典容量）。这些结果 表明我们在一般情况下对经典通信的了解仍然很少，而且量子香农理论仍然是一个活跃的研究领域。

我们将本章结构安排如下。我们首先详细讨论前面提到的天真策略，以便理解它与 Holevo–Schumacher–Westmoreland 策略之间的区别。第 20.2 节描述了任何量子信道上经典通信协议所需的步骤。第 20.3 节提供了经典容量定理的陈述，其两个小节分别证明了相应的直接编码定理和逆定理。直接编码定理利用了两个工具：第 15 章的量子典型性和第 16 章的打包引理。逆定理利用了第 11 章的两个工具：熵的连续性（定理 11.10.3 中的 AFW 不等式）和量子数据处理不等式（定理 11.9.4）。然后，我们详细说明如何计算若干示例信道的经典容量，例如 #idxterm("纠缠破坏信道")纠缠破坏信道、量子Hadamard信道、擦除信道和去极化信道——这些是我们已经完全理解其经典容量的信道。最后，我们将讨论Holevo信息可以是超可加的证明（也就是说，编码器处的纠缠输入可以增强某些信道的经典通信速率）。



=== 20.1　天真方法：产品测量




#fig("20.1", [对于爱丽丝和鲍勃在多次独立使用量子信道传递经典信息而言，最天真的策略。爱丽丝希望发送某个消息 $M$，并根据消息 $M$ 选择一些张量积态作为信道的输入。她把编码字通过信道发送，鲍勃随后接收到它的一个带噪版本。他对自己的量子系统进行单独测量，并产生对原始消息 $M$ 的某种估计 $M'$。该方案实际上是一个经典方案，因为它没有利用诸如纠缠或集体测量等量子力学特性。])[#image("/figures/F10759.png", width: 90%)]
 我们首先更详细地讨论发送方和接收方在通过量子信道多次传输经典信息时可以利用的最天真的策略。图20.1展示了这种天真的方法。第一种方法模拟了香农经典方法的某些特征，但没有使用任何量子力学效应。爱丽丝和鲍勃事先约定了一个码本，使得码本中的每个经典码字 $x^n \( m \)$ 对应爱丽丝希望传输的某个信息 $m$。爱丽丝可以利用一组 ${rho_x}$ 密度算符作为量子信道的输入。也就是说，量子码字的形式为 
#eqn("20.1",[$ rho_(x^n \( m \)) ≡ rho_(x_1 \( m \)) ⊗ rho_(x_2 \( m \)) ⊗ dots.h.c ⊗ rho_(x_n \( m \)) . $])
。然后，鲍勃通过利用某种 POVM ${Lambda_y}$ 对量子信道输出进行单独测量。该方案 诱导如下条件概率分布：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$p_(Y_1 dots.h.c Y_n \| X_1 dots.h.c X_n) \( y_1 dots.h.c y_n \| x_1 \( m \) dots.h.c x_n \( m \) \)$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{Lambda_(y_1) ⊗ dots.h.c ⊗ Lambda_(y_n) (cal(N) ⊗ dots.h.c ⊗ cal(N)) (rho_(x_1 \( m \)) ⊗ dots.h.c ⊗ rho_(x_n \( m \)))}$], text(size: 9.2pt)[(20.2)],
  [$$], [$= "Tr"{(Lambda_(y_1) ⊗ dots.h.c ⊗ Lambda_(y_n)) (cal(N) \( rho_(x_1 \( m \)) \) ⊗ dots.h.c ⊗ cal(N) \( rho_(x_n \( m \)) \))}$], text(size: 9.2pt)[(20.3)],
  [$$], [$= product_(i = 1)^n "Tr"{Lambda_(y_i) cal(N) \( rho_(x_i \( m \)) \)} \,$], text(size: 9.2pt)[(20.4)]
)
]
，我们立即意识到这等价于许多独立同分布的以下经典信道实例：
#eqn("20.5",[$ p_(Y \| X) \( y \| x \) ≡ "Tr"{Lambda_y cal(N) \( rho_x \)} . $])
。因此，如果他们利用该方案，他们可以通信的最佳速率等于以下表达式：
#eqn("20.6",[$ I_("acc") \( cal(N) \) ≡ max_({p_X \( x \) \, rho_x \, Lambda}) I \( X \; Y \) \, $])
，其中对经典互信息的最大化是关于所有输入分布、所有输入密度算符以及 Bob 可以在信道输出端执行的所有 POVM。这一信息量被称为信道的可获取信息 #idxterm("可获取的信息！一个频道的")。
#fig("20.2", [一种编码策略，可以仅通过在编码器和解码器中利用纠缠，就超越之前的简单策略。])[#image("/figures/F10760.png", width: 90%)]
 如果信道真正是一个量子信道，上述策略不一定是最优策略——它没有利用任何量子效应，例如纠缠或集体测量（集体测量的一个例子 测量是一种贝尔测量，就像在量子传输中一样）。为了考虑这种效应，对协议的第一个简单修改是考虑对张量积通道 $cal(N) ⊗ cal(N)$ 编码，而不是原始通道。输入态将在两个通道使用之间进行纠缠，而输出测量则一次对两个通道输出进行。在这种方式下，它们将在编码器端利用纠缠态，并在解码器端进行集合测量。图 20.2 展示了修改后的协议，并且他们可以通过这种策略实现的经典通信速率是 $1 / 2 I_("acc") \( cal(N) ⊗ cal(N) \)$。这个数量总是至少与 $I_("acc") \( cal(N) \)$ 一样大，因为张量积通道 $cal(N) ⊗ cal(N)$ 策略的一个特例是选择分布 $p_X \( x \)$，其 状态$rho_x$，以及POVM$Lambda$是那些最大化$I_("acc") \( cal(N) \)$的张量积。然后我们可以通过为张量积信道$cal(N)^(⊗ k)$（其中$k$是正整数）构建码，以归纳方式扩展这个构造，这种扩展策略对于任意有限的$k$实现了$1 / k I_("acc") \( cal(N)^(⊗ k) \)$的经典通信速率。这些结果随后表明，信道的最终经典容量是信道可达信息的正规化：
#eqn("20.7",[$ I_("reg") \( cal(N) \) ≡ lim_(k arrow.r oo) 1 / k I_("acc") \( cal(N)^(⊗ k) \) . $])


对于一般量子信道，可获得信息的正规化是难以处理的，但如果可获得信息是可加的（在第13章讨论的意义上可加），优化任务可能会大大简化。在这种情况下，正规化的可获得信息 $I_("reg") \( cal(N) \)$ 将等于可获得信息 $I_("acc") \( cal(N) \)$。然而，即使该量是可加的，实际执行优化仍可能很困难。可获得信息的一个简单上界是信道的 Holevo 信息 $chi \( cal(N) \)$，其定义为 
#eqn("20.8",[$ chi \( cal(N) \) ≡ max_rho I \( X \; B \) \, $])
，其中最大化是针对具有以下形式的经典-量子状态 $rho_(X B)$ 的：
#eqn("20.9",[$ rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( psi_(A')^x \) . $])
。Holevo 信息是表征量子信道上经典通信的更理想的量，因为它始终是可获得信息的上界 可获取的信息，并且它不涉及对测量的优化。

因此，一个自然的问题是，Alice 和 Bob 是否能够达到 Holevo 信息速率，本章的主要定理指出这是可能的。由此产生的编码方案与 Shannon 信道编码定理中的技术有一些相似之处，但主要区别在于解码 POVM 是对所有信道输出的集体测量。



=== 20.2　信息处理任务





==== 20.2.1　古典交流



我们现在讨论信息处理任务的最一般形式，并给出经典通信速率 $C$ 可实现的标准——即，我们定义在量子信道上进行经典通信的 $(n \, C \, epsilon)$ 码。艾丽斯开始时选择一些她想要传送给鲍勃的经典信息 $m$——她从一组信息 ${1 \, dots.h \, lr(|cal(M)|)}$ 中选择。设 $M$ 表示对应艾丽斯信息选择的随机变量，设 $lr(|cal(M)|)$ 表示它的基数。然后她准备一些状态 $rho_(A^(' n))^m$ 作为信道多次独立使用的输入——输入系统是信道输入系统 $A'$ 的 $n$ 份拷贝。她将该状态通过 $n$ 次信道独立使用 $cal(N)$ 传输，鲍勃接收端的状态为 
#eqn("20.10",[$ cal(N)^(⊗ n) \( rho_(A^(' n))^m \) . $])
。 鲍勃有一些解码 POVM ${Lambda_m}$，他可以利用它来确定爱丽丝传输的消息。图 20.3 展示了通过量子信道进行经典通信的这样一个通用协议
#fig("20.3", [通过量子信道进行经典通信的最一般协议。Alice 选择某个消息 $M$ 并将其编码为量子码字，以输入到多次独立使用的嘈杂量子信道中。Bob 对所有信道输出执行某种 POVM，以确定 Alice 传输的消息。])[#image("/figures/F10761.png", width: 90%)]
。

设 $M'$ 表示 Bob 对消息的估计的随机变量。 他确定正确消息 $m$ 的概率如下：
#eqn("20.11",[$ Pr {M' = m \| M = m} = "Tr"{Lambda_m cal(N)^(⊗ n) \( rho_(A^(' n))^m \)} \, $])
 因此，对于特定消息 $m$ 的错误概率为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_e \( m \)$], [$≡ 1 - Pr {M' = m \| M = m}$], text(size: 9.2pt)[(20.12)],
  [$$], [$= "Tr"{(I - Lambda_m) cal(N)^(⊗ n) \( rho_(A^(' n))^m \)} .$], text(size: 9.2pt)[(20.13)]
)
]
 任意编码方案的最大错误概率为 
#eqn("20.14",[$ p_e^(*) ≡ max_(m ∈ cal(M)) p_e \( m \) . $])
 通信速率 $C$ 为 
#eqn("20.15",[$ C ≡ 1 / n log lr(|cal(M)|) \, $])
 如果 $p_e^(*) lt.eq epsilon$，则该代码具有 $epsilon ∈ [0 \, 1]$ 错误。

如果存在一个 $(n \, C - delta \, epsilon)$ 编码对于所有 $delta > 0$, $epsilon ∈ \( 0 \, 1 \)$，则一个经典通信的速率 $C$ 对于一个信道 $cal(N)$ 是可实现的 并且足够大的 $n$。 $cal(N)$ 的经典容量 $C \( cal(N) \)$ 等于所有可实现经典通信速率的上确界。



==== 20.2.2　随机性分布



发送方和接收方可以利用量子信道进行另一种但相关的任务，即_随机性分配_。在这里，爱丽丝在本地准备一个均匀随机的经典系统，她将其复制，并且目标是让鲍勃拥有这个副本，从而在协议结束时，爱丽丝和鲍勃共享如下形式的状态：
#eqn("20.16",[$ overline(Phi)_(M M') ≡ ∑_(m ∈ cal(M)) 1 / lr(|cal(M)|) \| m chevron.r chevron.l m \|_M ⊗ \| m chevron.r chevron.l m \|_(M') . $])
。这种共享随机性作为资源并不是特别有用，但这种观点有助于证明本章的反定理，以及在后续遇到量子香农理论中的其他信息处理任务时的应用。需要注意的主要一点是，无噪经典比特信道总能生成一比特无噪共享随机性。因此，如果一个量子信道具有特定的经典通信容量，它就可以 总是实现相同的随机分布能力。事实上，随机分布的能力只能大于经典通信的能力，因为共享随机是比经典通信更弱的资源。这种关系提供了一种通过随机分布能力从上方限制经典通信能力的简单方法。

最一般的随机性分发协议如下。Alice首先在本地准备一个形式如（20.16）中的状态。然后，她执行一个编码通道，将该状态转化为如下状态：
#eqn("20.17",[$ ∑_(m ∈ cal(M)) 1 / lr(|cal(M)|) \| m chevron.r chevron.l m \|_M ⊗ rho_(A^(' n))^m \, $])
，并通过量子通道$cal(N)$的$n$次独立使用传输$A^(' n)$系统，产生如下状态：
#eqn("20.18",[$ omega_(M B^n) ≡ ∑_(m ∈ cal(M)) 1 / lr(|cal(M)|) \| m chevron.r chevron.l m \|_M ⊗ cal(N)^(⊗ n) \( rho_(A^(' n))^m \) . $])
。 Bob随后对接收的系统执行量子测量仪（利用某些POVM ${Lambda_m}$），结果状态为
#eqn("20.19",[$ ∑_(m \, m' ∈ cal(M)) 1 / lr(|cal(M)|) \| m chevron.r chevron.l m \|_M ⊗ sqrt(Lambda_(m')) cal(N)^(⊗ n) \( rho_(A^(' n))^m \) sqrt(Lambda_(m')) ⊗ \| m' chevron.r chevron.l m' \|_(M') . $])
。 状态
#eqn("20.20",[$ omega_(M M') = ∑_(m \, m' ∈ cal(M)) 1 / lr(|cal(M)|) "Tr"{Lambda_(m') cal(N)^(⊗ n) \( rho_(A^(' n))^m \)} \| m chevron.r chevron.l m \|_M ⊗ \| m' chevron.r chevron.l m' \|_(M') $])
随后应在迹距离上与（20.16）中的原始状态$epsilon$接近，对于随机性分发的$\( n \, C \, epsilon \)$协议：
#eqn("20.21",[$ 1 / 2 lr(bar.v.double overline(Phi)_(M M') - omega_(M M') bar.v.double)_1 lt.eq epsilon . $])
。

如果存在一个$(n \, C - delta \, epsilon)$随机分布编码，对于所有$delta > 0$、$epsilon ∈ \( 0 \, 1 \)$，以及足够大的$n$，则随机分布的速率$C$是可实现的。随机分布的容量等于所有可实现速率的上确界。显然，从定义上可以得出，一个信道的经典容量永远不会超过随机分布的容量。



=== 20.3　经典容量定理



我们现在陈述本章的主要定理，即#idxterm("经典容量定理")经典容量定理。


#thmbox("定理", "20.3.1", [Holevo–Schumacher–Westmoreland])[ 一个量子信道的经典容量 #idxterm("HSW 定理") 等于该信道Holevo信息的正规化：
#eqn("20.22",[$ C \( cal(N) \) = chi_("reg") \( cal(N) \) \, $])
 其中 
#eqn("20.23",[$ chi_("reg") \( cal(N) \) ≡ lim_(k arrow.r oo) 1 / k chi \( cal(N)^(⊗ k) \) \, $])
 而信道 $cal(N)$ 的Holevo信息 $chi \( cal(N) \)$ 定义在（20.8）。 ]


上述表征中的正规化反映了我们对量子通道经典容量更好公式的无知。接下来的两节中上述定理的证明表明，上述量确实等于经典容量，但正规化意味着上述表征对于一般的量子通道是不可处理的。然而， 如果某个特定信道的 Holevo 信息是可加的（按照第 13 章讨论的意义），那么$chi_("reg") \( cal(N) \) = chi \( cal(N) \)$，该信道的经典容量公式将简化，我们可以声称对该信道的经典传输能力有完整的理解。这种容量的“全有或全无”情况在量子香农理论中相当常见，并且它意味着我们 关于通过量子信道进行经典信息传输，仍有许多需要理解的内容。

接下来的两个部分通过两个方面证明上述容量定理：直接编码定理和逆定理。直接编码定理的证明展示了（20.22）中 LHS $gt.eq$ RHS 的不等式。也就是说，它表明正则化 Holevo 信息是经典通信的可实现速率，并利用典型子空间和条件典型子空间以及装箱引理来实现这一点。逆定理的证明显示了（20.22）中 LHS $lt.eq$ RHS 的不等式。也就是说，它表明任何具有可实现速率 $C$（在大 $n$ 极限下误差趋于零）的协议序列的速率应低于正则化 Holevo 信息。逆定理的证明利用了前述的随机性思想。 分布、熵的连续性，以及量子数据处理不等式。



==== 20.3.1　直接编码定理



我们首先证明直接编码定理。#idxterm("HSW 定理！直接部分")假设一个量子信道$cal(N)$连接 Alice 和 Bob，并且他们可以使用该量子信道的多次独立使用。Alice 可以选择一些她可以利用来为该信道制作随机码的状态集合${p_X \( x \) \, rho^x}$。她根据以下分布独立选择$lr(|cal(M)|)$码字${x^n \( m \)}_(m ∈ {1 \, dots.h \, lr(|cal(M)|)})$:
#eqn("20.24",[$ p'_(X^(' n)) \( x^n \) = {[∑_(x^n ∈ T_delta^(X^n)) p_(X^n) \( x^n \)]^(- 1) p_(X^n) \( x^n \) & : x^n ∈ T_delta^(X^n)\
0 & : x^n ∈.not T_delta^(X^n) \, $])
其中$X^(' n)$是具有分布$p'_(X^(' n)) \( x^n \)$的随机变量，$p_(X^n) \( x^n \) = p_X \( x_1 \) dots.h.c p_X \( x_n \)$，$T_delta^(X^n)$表示分布$p_(X^n) \( x^n \)$的强典型序列集合（见第 14.7 节）。这种“修剪”分布与独立同分布分布$p_(X^n) \( x^n \)$大致相近，因为典型集合的概率质量几乎为一。事实上，根据（19.86），如果$Pr {X^n ∈ T_delta^(X^n)} gt.eq 1 - epsilon$，我们有如下结论:
#eqn("20.25",[$ ∑_(x^n ∈ cal(X)^n) lr(|p'_(X^(' n)) \( x^n \) - p_(X^n) \( x^n \)|) lt.eq 2 epsilon . $])
 实际上，我们可以从典型性得知，对于所有 $epsilon ∈ \( 0 \, 1 \)$ 和足够大的 $n$，$Pr {X^n ∈ T_delta^(X^n)} gt.eq 1 - epsilon$ 成立。

这些经典码字 ${x^n \( m \)}_(m ∈ {1 \, dots.h \, lr(|cal(M)|)})$ 导致量子码字具有以下形式：
#eqn("20.26",[$ rho^(x^n \( m \)) ≡ rho^(x_1 \( m \)) ⊗ dots.h.c ⊗ rho^(x_n \( m \)) \, $])
，通过利用集合中的量子态 ${p_X \( x \) \, rho^x}$。然后爱丽丝将这些码字通过信道传输，从而得到以下张量积密度算符：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma^(x^n \( m \))$], [$≡ sigma^(x_1 \( m \)) ⊗ dots.h.c ⊗ sigma^(x_n \( m \))$], text(size: 9.2pt)[(20.27)],
  [$$], [$≡ cal(N) \( rho^(x_1 \( m \)) \) ⊗ dots.h.c ⊗ cal(N) \( rho^(x_n \( m \)) \) .$], text(size: 9.2pt)[(20.28)]
)
]
。然后鲍勃通过利用某种作用在所有信道输出上的检测 POVM ${Lambda_m}$ 来检测爱丽丝传输的是哪个码字。

此时，我们想要利用打包引理（第 16 章 引理 16.3.1）。回想一下，应用打包引理需要四个对象，并且它们应满足四个不等式。第一个需要的对象是一个可以从中随机选择编码的集合，在我们的例子中，该集合是 ${p'_(X^(' n)) \( x^n \) \, sigma^(x^n)}$。下一个对象是该集合的期望密度算符：
#eqn("20.29",[$ bb(E)_(X^(' n)) {sigma^(X^(' n))} = ∑_(x^n ∈ cal(X)^n) p'_(X^(' n)) \( x^n \) sigma^(x^n) . $])
。最后，我们需要一个消息子空间投影算符和一个总子空间投影算符，我们分别令它们为状态 $sigma^(x^n)$ 的条件典型投影算符 $Pi_(B^n \| x^n)^delta$ 和张量积状态 $sigma^(⊗ n)$ 的典型投影算符 $Pi_(B^n)^delta$，其中 $sigma ≡ ∑_x p_X \( x \) sigma^x$。从直观上讲，张量积状态 $sigma^(⊗ n)$ 应该接近期望状态 $bb(E)_(X^(' n)) {sigma^(X^(' n))}$，下一个练习要求你验证这一说法。


#exer("20.3.1")[ 证明，对于所有足够大的 $n$，期望态 $bb(E)_(X^(' n)) {sigma^(X^(' n))}$ 和张量积态 $sigma^(⊗ n)$ 之间的迹距离很小：
#eqn("20.30",[$ lr(bar.v.double bb(E)_(X^(' n)) {sigma^(X^(' n))} - sigma^(⊗ n) bar.v.double)_1 lt.eq 2 epsilon \, $])
 其中 $epsilon$ 是任意小的正数，使得 $Pr {X^n ∈ T_delta^(X^n)} gt.eq 1 - epsilon$。 ]


如果打包引理的四个条件#idxterm("打包引理")得到满足（见（16.11）–（16.14）），那么存在一种编码方案，其检测POVM可以使最大错误概率任意低，只要编码中的消息数量不过高。我们现在展示如何通过利用典型投影和条件典型投影的性质来满足这四个条件。以下三个条件是由典型子空间的性质得出的：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(B^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.31)],
  [$"Tr"{Pi_(B^n \| x^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.32)],
  [$"Tr"{Pi_(B^n \| x^n)^delta}$], [$lt.eq 2^(n (H \( B \| X \) + c delta)) \,$], text(size: 9.2pt)[(20.33)]
)
]
其中$c$是一个严格正的常数。第一个不等式来自性质 15.2.7。第二个不等式来自性质 15.2.4，第三个不等式来自性质 15.2.5。我们将把打包引理中第四个不等式的证明留作练习。


#exer("20.3.2")[ 证明下列不等式成立：
#eqn("20.34",[$ Pi_(B^n)^delta bb(E)_(X^(' n)) {sigma_(B^n)^(X^(' n))} Pi_(B^n)^delta lt.eq [1 - epsilon]^(- 1) 2^(- n (H \( B \) - c' delta)) Pi_(B^n)^delta \, $])
 其中 $c'$ 是一个严格正的常数。（提示：首先证明 $bb(E)_(X^(' n)) {sigma_(B^n)^(X^(' n))} lt.eq [1 - epsilon]^(- 1) sigma_(B^n)$，然后应用典型子空间的第三个性质——性质 15.1.3。） ]


在这四个条件成立的情况下，根据推论 16.5.1（打包引理的去随机化版本），存在一个确定性编码和一个 POVM ${Lambda_m}$，只要消息集的大小 $lr(|cal(M)|)$ 足够小，就可以以任意低的最大错误概率检测传输的状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_e^(*)$], [$≡ max_m "Tr"{(I - Lambda_m) cal(N)^(⊗ n) \( rho^(x^n \( m \)) \)}$], text(size: 9.2pt)[(20.35)],
  [$$], [$lt.eq 4 (epsilon + 2 sqrt(epsilon)) + 16 [1 - epsilon]^(- 1) 2^(- n (H \( B \) - H \( B \| X \) - \( c + c' \) delta)) lr(|cal(M)|)$], text(size: 9.2pt)[(20.36)],
  [$$], [$= 4 (epsilon + 2 sqrt(epsilon)) + 16 [1 - epsilon]^(- 1) 2^(- n (I \( X \; B \) - \( c + c' \) delta)) lr(|cal(M)|) .$], text(size: 9.2pt)[(20.37)]
)
]
 因此，我们可以选择消息集的大小为 $lr(|cal(M)|) = 2^(n (I \( X \; B \) - \( c + c' + 1 \) delta))$，使得通信速率为 Holevo 信息 $med I \( X \; B \)$：
#eqn("20.38",[$ 1 / n log lr(|cal(M)|) = I \( X \; B \) - \( c + c' + 1 \) delta \, $])
，最大错误概率的界限变为 
#eqn("20.39",[$ p_e^(*) lt.eq 4 (epsilon + 2 sqrt(epsilon)) + 16 [1 - epsilon]^(- 1) 2^(- n delta) . $])
 设 $epsilon' ∈ \( 0 \, 1 \)$ 和 $delta' > 0$。通过选择 $n$ 足够大，很明显我们可以同时拥有 $4 (epsilon + 2 sqrt(epsilon)) + 16 [1 - epsilon]^(- 1) 2^(- n delta) lt.eq epsilon'$ 和 $\( c + c' + 1 \) delta lt.eq delta'$。因此，相对于以下经典-量子态的 Holevo 信息 $I \( X \; B \)_rho$：
#eqn("20.40",[$ rho_(X B) ≡ ∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho^x \) \, $])
，是通过 $cal(N)$ 进行经典信息传输的可实现速率。

爱丽丝和鲍勃只需根据最大化 $I \( X \; B \)_rho$ 的集合 ${p_X \( x \) \, rho^x}$ 随机选择一个码，就可以实现信道 $cal(N)$ 的 Holevo 信息 $chi \( cal(N) \)$。最后，他们可以通过为张量积信道 $cal(N)^(⊗ k)$ 编码来实现速率 $1 / k chi \( cal(N)^(⊗ k) \)$，而这个最后的结果意味着他们可以通过使所编码的区块任意大来实现正则化 $chi_("reg") \( cal(N) \)$。这就完成了编码定理直接部分的证明。

在转向对逆定理的证明之前，我们会更多地评论编码器中纠缠的作用。首先，上述针对信道 $cal(N)$ 的编码方案并没有利用编码器的纠缠输入，因为码字状态 $rho^(x^n \( m \))$ 在信道输入之间是可分离的。只有当我们对张量积信道 $cal(N)^(⊗ k)$ 进行编码时，纠缠才会起作用。在这里，码字状态的形式为 
#eqn("20.41",[$ rho_(x^n \( m \)) ≡ rho_(A^(' k))^(x_1 \( m \)) ⊗ dots.h.c ⊗ rho_(A^(' k))^(x_n \( m \)) . $])
。也就是说，状态 $rho_(A^(' k))^(x_i \( m \))$ 作用在 $k$ 信道输入的张量积希尔伯特空间上，并且可以跨这些 $k$ 系统产生纠缠。编码器中的纠缠是否能提高一般量子信道的经典通信速率，是……的研究对象。 过去几年中有大量的密集工作，但现在已知存在一种信道，在这种信道中，在编码器处利用纠缠明显优于不利用纠缠（见第 20.5 节）。

值得重新审视打包引理（引理 16.3.1）的证明，以便更好地理解接收端的解码 POVM。打包引理中使用的特定解码 POVM 元素具有如下形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Lambda_m$], [$≡ (∑_(m' ∈ cal(M)) Gamma_(m'))^(- 1 / 2) Gamma_m (∑_(m' ∈ cal(M)) Gamma_(m'))^(- 1 / 2) \,$], text(size: 9.2pt)[(20.42)],
  [$Gamma_m$], [$≡ Pi_(B^n)^delta Pi_(B^n \| x^n \( m \))^delta Pi_(B^n)^delta .$], text(size: 9.2pt)[(20.43)]
)
]
（只需将条件典型投影算符 $Pi_(B^n \| x^n \( m \))^delta$ 和典型投影算符 $Pi_(B^n)^delta$ 代入（16.24）即可。）具有上述元素的 POVM 被称为“平方根”测量，因为它具有特定形式的 #idxterm("平方根测量")。我们在解码器处使用这种测量是因为它具有良好的分析性质，使我们能够获得平均误差概率期望的良好界（特别是，我们可以利用引理 16.4.1 中的算子不等式）。这种测量是集体测量，因为条件典型 投影算符和典型投影算符都作用于所有的信道输出，我们从这些投影算符构造平方根测量。这样的解码 POVM 比第 20.1 节中概述的朴素策略要复杂得多，在那些策略中，Bob 是逐个测量信道输出——正是为了构造这个解码 POVM 并证明它在渐近上是良好的，Holevo、Schumacher 和 Westmoreland 的工作受到了高度赞扬。然而，目前没有已知的方法可以高效地实现这个解码 POVM，并且在 Shannon 的噪声经典信道编码定理证明中解码器的原始效率问题，同样困扰着量子世界中的解码器。

或者，Bob 的解码操作可以采取顺序解码器的形式#idxterm("顺序解码")，如第 16.6 节中所讨论的。也就是说，Bob 会一个接一个地执行测量${ Pi_(B^n \| x^n \( m \))^delta \, I_(B^n) - Pi_(B^n \| x^n \( m \))^delta }$，试图了解传输了哪条信息。这种解码策略也是一种集体测量策略，因为上述每一个测量都是作用于所有信道输出的集体测量。这种方案也低效：即使每个单独测试都有高效实现，但在最坏情况下需要执行的测试数量是指数级的，因为码本中的信息数量是指数级的（关于 $n$ 的指数）。


#exer("20.3.3")[ 证明具有以下形式的POVM元的测量足以实现量子信道的Holevo信息：
#eqn("20.44",[$ Lambda_m ≡ (∑_(m' ∈ cal(M)) Pi_(B^n \| x^n \( m' \))^delta)^(- 1 \/ 2) Pi_(B^n \| x^n \( m \))^delta (∑_(m' ∈ cal(M)) Pi_(B^n \| x^n \( m' \))^delta)^(- 1 \/ 2) . $])


]




===== 20.3.1.1　直接部分的替代校样



HSW 定理正向部分至少有两种替代证明，这些证明可作为其他情境的构建模块。第一种基于弱典型性，第二种被称为_恒构成编码_方法。我们在这里简要讨论这些方法。

设 ${ p_X \( x \) \, rho_(A')^x }$ 为信道 $cal(N)_(A' arrow.r B)$ 输入的状态集合，它在输出端产生集合 ${ p_X \( x \) \, sigma_B^x }$，其中 $sigma_B^x ≡ cal(N)_(A' arrow.r B) \( rho_(A')^x \)$。设 $sigma_B ≡ ∑_x p_X \( x \) sigma_B^x$ 为输出集合的期望密度算符。在弱典型性方法中，码字 ${ x^n \( m \) }$ 是根据乘积分布 $p_(X^n) \( x^n \) = product_(i = 1)^n p_X \( x_i \)$ 独立随机选择的。然后将总子空间投影设为 $sigma_B^(⊗ n)$ 的弱典型投影 $Pi_(B^n)^delta$，每个消息子空间投影（对于码字 $x^n \( m \)$）设为弱条件典型投影 $Pi_(B^n \| x^n \( m \))^delta$。根据弱典型性的性质（见第 15 章），下列关于平均版打包引理（见习题 16.5.3）的条件得到满足：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) "Tr"{Pi_(B^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.45)],
  [$∑_(x^n ∈ cal(X)^n) p_(X^n) \( x^n \) "Tr"{Pi_(B^n \| x^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.46)],
  [$"Tr"{Pi_(B^n \| x^n)^delta}$], [$lt.eq 2^(n (H \( B \| X \) + delta)) \,$], text(size: 9.2pt)[(20.47)],
  [$Pi_(B^n)^delta sigma_B^(⊗ n) Pi_(B^n)^delta$], [$lt.eq 2^(- n \( H \( B \) - delta \)) Pi_(B^n)^delta .$], text(size: 9.2pt)[(20.48)]
)
]
 我们可以因此得出速率 $I \( X \; B \)$ 对于经典信道是可实现的。 通过利用这个略微不同的方案，进行 $cal(N)_(A' arrow.r B)$ 上的通信。 (Holevo 信息是关于输出集合 ${ p_X \( x \) \, sigma_B^x }$ 的。)

我们接下来提到的方案是恒定组成#idxterm("恒组成编码")编码方案。再次考虑输出集合${ p_X \( x \) \, sigma_B^x }$及其期望值$sigma_B ≡ ∑_x p_X \( x \) sigma_B^x$。现在选择一个典型类型类$T_t$，如定义 14.7.4 和第 14.7.4 节中所述。这是所有序列$x^n$的集合，其经验分布$t \( x \)$与真实分布$p_X \( x \)$的偏差不超过$delta > 0$。同一类型类中的所有序列通过排列相互关联，并且它们都是强典型的。随机选择代码的想法是从典型类型类$t$中独立并均匀地随机选取所有码字。因此，我们选择码字的集合现在是${ 1 \/ lr(|T_t|) \, sigma_(B^n)^(x^n) }_(x^n ∈ T_t)$，我们希望展示，通过这样做，我们仍然可以达到等于$I \( X \; B \)$的速率。设
#eqn("20.49",[$ tilde(sigma)_(B^n) ≡ lr(|T_t|)^(- 1) ∑_(x^n ∈ T_t) sigma_(B^n)^(x^n) \, overline(sigma)_B ≡ ∑_(x ∈ cal(X)) t \( x \) sigma_B^x . $])
 请注意 $1 / 2 lr(bar.v.double overline(sigma)_B - sigma_B bar.v.double)_1 lt.eq lr(|cal(X)|) delta \/ 2$，因此 $lr(|H \( B \)_(overline(sigma)) - H \( B \)_sigma|) lt.eq eta \( lr(|cal(X)|) delta \)$，以及紧接在（14.119）之后定义的 $eta \( dot.op \)$，使得 $lim_(delta arrow.r 0) eta \( lr(|cal(X)|) delta \) = 0$。我们可以将总子空间投影取为 $overline(sigma)_B^(⊗ n)$ 的强典型投影 $Pi_(B^n)^delta$，并将消息子空间投影（对于码字 $x^n \( m \)$）取为强条件典型投影 $Pi_(B^n \| x^n \( m \))^delta$。然后我们需要验证打包引理（推论 16.5.1）的条件是否成立。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi_(B^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.50)],
  [$"Tr"{Pi_(B^n \| x^n)^delta sigma_(B^n)^(x^n)}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(20.51)],
  [$"Tr"{Pi_(B^n \| x^n)^delta}$], [$lt.eq 2^(n (H \( B \| X \) + c delta)) .$], text(size: 9.2pt)[(20.52)]
)
]
 第一个不等式成立是因为每个 $x^n ∈ T_t$ 对 $t \( x \)$ 是强典型的，因此我们可以应用性质 15.2.7。后两个不等式是强条件典型性的性质。因此我们需要去确定最后一个条件的情况。设 $t^n \( x^n \) ≡ product_(i = 1)^n t \( x_i \)$，即 $t \( x \)$ 实现的乘积分布。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(sigma)_(B^n)$], [$= 1 / lr(|T_t|) ∑_(x^n ∈ T_t) sigma_(B^n)^(x^n) = ∑_(x^n ∈ cal(X)^n) frac(I \( x^n ∈ T_t \), lr(|T_t|)) sigma_(B^n)^(x^n)$], text(size: 9.2pt)[(20.53)],
  [$$], [$lt.eq ∑_(x^n ∈ cal(X)^n) (n + 1)^(lr(|cal(X)|)) t^n \( x^n \) sigma_(B^n)^(x^n) = (n + 1)^(lr(|cal(X)|)) overline(sigma)_B^(⊗ n) .$], text(size: 9.2pt)[(20.54)]
)
]
 该不等式成立是根据发展所得到的 （14.114）–（14.117）。利用这个，我们发现
#eqn("20.55",[$ Pi_(B^n)^delta tilde(sigma)_(B^n) Pi_(B^n)^delta lt.eq 2^(- n \( H \( B \)_(overline(sigma)) - 1 / n lr(|cal(X)|) log \( n + 1 \) \)) Pi_(B^n)^delta \, $])
是我们为打包引理（推论 16.5.1）所需的最后一个条件。然后，我们可以得出结论，对于使用恒定构型码的经典通信，速率$H \( B \)_(overline(sigma)) - H \( B \| X \)$是可实现的。然而，由于$lr(|H \( B \)_(overline(sigma)) - H \( B \)_sigma|) lt.eq eta \( lr(|cal(X)|) delta \)$，我们也可以得出结论，对于使用恒定构型码的经典通信，速率$I \( X \; B \)$是可实现的，其中霍尔沃信息是相对于原始输出集合${ p_X \( x \) \, sigma_B^x }$计算的。



==== 20.3.2　逆定理



经典容量定理的第二部分是逆定理#idxterm("HSW 定理！逆定理")，我们在本节中给出了一个简单的证明。假设 Alice 和 Bob 正在尝试实现随机性分配而不是经典通信——正如我们在第 20.2 节中之前所论证的，这类任务的容量只能比经典通信的容量大。回想在此类任务中，Alice 首先准备一个最大相关状态$overline(Phi)_(M M')$，使得随机性分配的速率等于$1 / n log lr(|cal(M)|)$。在编码、通道传输和解码之后，Alice 和 Bob 共享一个形式如（20.19）所示的状态。我们现在展示，正规化后的 Holevo 信息（见（20.23））对随机性分配的容量有界。因此，正规化后的 Holevo 信息也从上界约束了经典通信的容量。 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log lr(|cal(M)|)$], [$= I \( M \; M' \)_(overline(Phi))$], text(size: 9.2pt)[(20.56)],
  [$$], [$lt.eq I \( M \; M' \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(20.57)],
  [$$], [$lt.eq I \( M \; B^n \)_omega + f \( lr(|cal(M)|) \, epsilon \)$], text(size: 9.2pt)[(20.58)],
  [$$], [$lt.eq chi \( cal(N)^(⊗ n) \) + f \( lr(|cal(M)|) \, epsilon \) .$], text(size: 9.2pt)[(20.59)]
)
]
 第一个等号成立是因为共享随机态的互信息 $overline(Phi)_(M M')$ 等于 $log lr(|cal(M)|)$ 比特。第一个不等号根据（20.21）中的误差准则并应用 AFW 不等式（定理 11.10.3）得出。也就是说，由于 $H \( M \)_(overline(Phi)) = H \( M \)_omega$，我们知道 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lr(|I \( M \; M' \)_(overline(Phi)) - I \( M \; M' \)_omega|)$], text(size: 9.2pt)[(20.60)],
  [$$], [$= lr(|H \( M \)_(overline(Phi)) - H \( M \| M' \)_(overline(Phi)) - [H \( M \)_omega - H \( M \| M' \)_omega]|)$], text(size: 9.2pt)[(20.61)],
  [$$], [$= lr(|H \( M \| M' \)_omega - H \( M \| M' \)_(overline(Phi))|)$], text(size: 9.2pt)[(20.62)],
  [$$], [$lt.eq f \( lr(|cal(M)|) \, epsilon \) ≡ epsilon log lr(|cal(M)|) + g_2 \( epsilon \) .$], text(size: 9.2pt)[(20.63)]
)
]
 第二个不等号源于量子互信息的量子数据处理不等式（定理 11.9.4）——回想一下，Bob 使用量子操作处理 $B^n$ 系统以得到经典系统 $M'$。此外，量子互信息是基于（20.18）形式的经典-量子状态进行评估的。最后一个不等号成立是因为（20.18）中的经典-量子状态具有特定的分布和选择。 状态的，并且这个选择总是导致量子互信息的值不大于张量积通道的Holevo信息$cal(N)^(⊗ n)$。综合所有内容，我们得到
#eqn("20.64",[$ 1 / n log lr(|cal(M)|) (1 - epsilon) lt.eq 1 / n chi \( cal(N)^(⊗ n) \) + 1 / n g_2 \( epsilon \) . $])
因此，如果我们考虑一系列$\( n \, [log lr(|cal(M)|)] \/ n \, epsilon_n \)$的经典通信协议，其速率为$C - delta_n = 1 / n log lr(|cal(M)|)$，使得$lim_(n arrow.r oo) epsilon_n = lim_(n arrow.r oo) delta_n = 0$，那么上述界限变为
#eqn("20.65",[$ (C - delta_n) (1 - epsilon_n) lt.eq 1 / n chi \( cal(N)^(⊗ n) \) + 1 / n g_2 \( epsilon_n \) . $])
取极限当$n arrow.r oo$时，则可以确立一个可实现速率$C$必然满足$C lt.eq chi_("reg") \( cal(N) \)$，其中$chi_("reg") \( cal(N) \)$是公式（20.23）给出的正则化Holevo公式。



=== 20.4　频道示例



注意，在（20.59）中关于速率$C$的最终上界是通道的多字母Holevo信息。相比于$1 / n chi \( cal(N)^(⊗ n) \)$，将$chi \( cal(N) \)$作为$C$的上界会更理想，因为前者更简单，而后者所涉及的优化问题在一般情况下对于有限的计算资源（对于大的$n$）是无法计算的。然而，如果我们对通道的结构没有其他了解，则（20.59）中的上界是已知的最佳上界，因此，关于经典容量的已知最佳描述就是（20.22）中给出的那一个。

如果我们知道某个信道与其任意数量副本的张量积的 Holevo 信息是可加的，那么就不需要正则化 $chi_("reg") \( cal(N) \)$，而定理 20.3.1 中的表述可以简化为非常好的形式：信道的 Holevo 信息 $chi \( cal(N) \)$。有许多信道的例子其经典容量可以简化为该信道的 Holevo 信息，我们在本节中详细说明其中几类例子：#idxterm("纠缠破坏信道")纠缠破坏信道、量子 Hadamard 信道、消失信道和量子去极化信道。证明每个信道的 Holevo 信息可加性依赖于每个信道的结构特性，不幸的是，相关内容有限。 从这些证明中学习，以便能够对一般量子通道的霍尔沃信息的加性做出任何判断。尽管如此，对于一些我们可以计算其经典容量的自然通道来说，这是很好的，同时详细研究这些证明也很有教育意义，以了解每个通道的哪些特性使它们的霍尔沃信息具有加性。



==== 20.4.1　纠缠断开通道的经典容量



我们已经在第 13.3.1 节看到，纠缠破坏信道的 Holevo 信息是可加的。因此，我们可以得出结论，纠缠破坏信道的容量由 $chi \( cal(N) \)$ 给出。

我们现在将讨论的重点放在 cq 信道上。回想第 4.6.7 节，如果信道的作用等价于首先对输入进行完整的投影测量，然后根据测量所得的经典变量的值准备量子态，那么量子信道就是一种特殊的纠缠破坏信道（cq 信道）。此外，定理 13.3.3 说明，对于此类信道，Holevo 信息是关于我们优化的输入分布的凹函数。因此，计算 cq 信道的经典容量可以通过优化技术来完成，因为 Holevo 信息对它们是可加的。

子小节{与一般通道的关系}

我们总是可以利用关于 cq 纠缠破坏通道的上述结果，来得到任何量子通道的经典容量的合理下界 $cal(N)$。发送方爱丽丝可以通过修改任意量子通道输入的处理，来模拟一个纠缠破坏通道。她可以首先在基 ${\| x chevron.r chevron.l x \|}$ 中测量她模拟通道的输入，根据测量结果准备一个状态 $rho_x$，随后将该状态输入到通道 $cal(N)$。这些操作等价于以下通道：
#eqn("20.66",[$ sigma arrow.r ∑_x chevron.l x \| sigma \| x chevron.r cal(N) \( rho_x \) \, $])
，而这个模拟通道的容量等于 
#eqn("20.67",[$ I \( X \; B \)_rho \, $])
，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho_x \) \,$], text(size: 9.2pt)[(20.68)],
  [$p_X \( x \)$], [$≡ chevron.l x \| sigma \| x chevron.r .$], text(size: 9.2pt)[(20.69)]
)
]
。当然，爱丽丝有自由选择她希望输入到模拟通道的任意状态 $sigma$，并且她也有能力…… 准备她希望依赖于第一次测量结果进行调节的任何状态$rho_x$，因此我们应当让她在所有这些输入上最大化Holevo信息。因此，由实际通道组成的纠缠破坏通道的容量等于原通道的Holevo信息
#eqn("20.70",[$ max_(p_X \( x \) \, rho_x) I \( X \; B \)_rho . $])
。这个容量也被称为通道的乘积态容量，因为它是通过在编码器输入非纠缠、可分离态（实际上Alice可以仅输入乘积态）获得的容量，并且即使不允许在编码器处使用纠缠，它仍然可以作为量子通道真实经典容量的一个良好下界。



==== 20.4.2　量子哈达玛通道的经典容量



回想第 5.2.3.2 节中提到的，量子哈达玛通道 #idxterm("哈达玛通道") 是那些其互补通道为纠缠破坏型的通道，这一性质使我们能够证明原始通道的 Holevo 信息是可加的。几种重要的自然通道是量子哈达玛通道。一个简单的例子是无噪声量子比特通道，因为 Bob 可以对他的系统进行投影测量，并将一个恒定状态发送给 Eve。一个不那么简单的量子哈达玛通道例子是广义消相干通道（见第 5.2.3.1 节），但这个通道的最大经典容量显然是 $log d$ 比特每次通道使用，因为该通道可以无误地传输一个优选的正交基。一个具有更有趣经典容量的量子哈达玛通道已知。 作为一个克隆通道，由通用克隆机引发的通道（不过我们不会详细讨论这个通道）。


#thmbox("定理", "20.4.1", none)[ 量子哈达玛通道 $cal(N)_("H")$ 和任何其他通道 $cal(N)$ 的 Holevo 信息是可加的：
#eqn("20.71",[$ chi \( cal(N)_("H") ⊗ cal(N) \) = chi \( cal(N)_("H") \) + chi \( cal(N) \) . $])


]



#proofblock[首先，回忆定理 13.3.2 中的内容，当最大化 Holevo 信息时，只需考虑通道输入的纯态集合。也就是说，我们只需要考虑以下形式的经典-量子态：
#eqn("20.72",[$ sigma_(X A') ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \|_(A') \, $])
 其中 $A'$ 是某个通道 $cal(N)_(A' arrow.r B)$ 的输入。令 $omega_(X B E) ≡ cal(U)_(A' arrow.r B E)^(cal(N)) \( sigma_(X A') \)$ ，其中 $U_(A' arrow.r B E)^(cal(N))$ 是该通道的等距扩展，$cal(U)_(A' arrow.r B E)^(cal(N))$ 表示对应的通道。 因此，$cal(N)_(A' arrow.r B)$ 的 Holevo 信息等于另一种表达式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chi \( cal(N) \)$], [$≡ max_sigma I \( X \; B \)_omega$], text(size: 9.2pt)[(20.73)],
  [$$], [$= max_sigma [H \( B \)_omega - H \( B \| X \)_omega]$], text(size: 9.2pt)[(20.74)],
  [$$], [$= max_sigma [H \( B \)_omega - H \( E \| X \)_omega] \,$], text(size: 9.2pt)[(20.75)]
)
]
 第二个等号来自量子互信息的定义，第三个等号是因为在给定 $X$ 的情况下，通道的输入是纯态，并且熵 $H \( B \| X \)_omega$ 和 $H \( E \| X \)_omega$ 相等。


#exer("20.4.1")[ 证明在对经典-量子状态求下列熵差的最大值时，只考虑纯态输入是充分的：
#eqn("20.76",[$ max_sigma [H \( B \)_omega - H \( E \| X \)_omega] . $])


]


假设现在 $sigma$ 是一个最大化联合信道 $cal(N)_("H") ⊗ cal(N)$ 的 Holevo 信息的状态，并且假设它具有以下形式：
#eqn("20.77",[$ sigma_(X A'_1 A'_2) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \|_(A'_1 A'_2) . $])
 令 
#eqn("20.78",[$ omega_(X B_1 B_2 E_1 E_2) ≡ \( cal(U)_(A'_1 arrow.r B_1 E_1)^(cal(N)_("H")) ⊗ cal(U)_(A'_2 arrow.r B_2 E_2)^(cal(N)) \) \( sigma_(X A'_1 A'_2) \) . $])
 Hadamard 信道是 #idxterm("可降解信道") 可降的，并且从 Bob 到 Eve 的降解信道具有特定形式：它是一个产生经典变量 $Y$ 的测量，随后根据测量结果制备一个状态。令 $cal(D)_(B_1 arrow.r Y)^1$ 为产生经典变量 $Y$ 的降解信道的第一部分，并令 $theta_(X Y E_1 B_2 E_2) ≡ cal(D)_(B_1 arrow.r Y)^1 \( omega_(X B_1 B_2 E_1 E_2) \)$。令 $cal(D)_(Y arrow.r E'_1)^2$ 为产生状态 $E_1$ 的降解信道的第二部分，该状态依赖于经典变量 $Y$，并令 $tau_(X E'_1 E_1 B_2 E_2) ≡ cal(D)_(Y arrow.r E'_1)^2 \( theta_(X Y E_1 B_2 E_2) \)$。图 20.4 总结了这些结构关系。
#fig("20.4", [关于可加性问题的结构关系总结，如果一个信道是量子Hadamard信道。爱丽丝首先准备一个形式如（20.77）中的状态。她将一个系统$A'_1$通过量子Hadamard信道传输，另一个系统$A'_2$通过另一个信道传输。Hadamard信道输出端的第一个鲍勃$B_1$可以模拟到第一个伊芙$E_1$的信道，因为第一个信道是量子Hadamard信道。他对自己的系统进行完整的投影测量，得到一个经典变量$Y$，然后根据该经典变量的值$Y$准备某个状态。图的底部标注了每一步系统的状态。])[#image("/figures/F10762.png", width: 90%)]
 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B_1 B_2 \)_omega$], [$= H \( B_1 B_2 \)_omega - H \( B_1 B_2 \| X \)_omega$], text(size: 9.2pt)[(20.79)],
  [$$], [$= H \( B_1 B_2 \)_omega - H \( E_1 E_2 \| X \)_omega$], text(size: 9.2pt)[(20.80)],
  [$$], [$lt.eq H \( B_1 \)_omega + H \( B_2 \)_omega - H \( E_1 \| X \)_omega - H \( E_2 \| E_1 X \)_omega$], text(size: 9.2pt)[(20.81)],
  [$$], [$= H \( B_1 \)_omega - H \( E_1 \| X \)_omega + H \( B_2 \)_omega - H \( E_2 \| E'_1 X \)_tau$], text(size: 9.2pt)[(20.82)],
  [$$], [$lt.eq H \( B_1 \)_omega - H \( E_1 \| X \)_omega + H \( B_2 \)_theta - H \( E_2 \| Y X \)_theta$], text(size: 9.2pt)[(20.83)],
  [$$], [$lt.eq chi \( cal(N)_("H") \) + chi \( cal(N) \) .$], text(size: 9.2pt)[(20.84)]
)
]
 第一个等式来源于量子互信息的定义。第二个等式成立是因为当通道的条件输入 $\| phi.alt_x chevron.r_(A'_1 A'_2)$ 为纯态时，$H \( B_1 B_2 \| X \)_omega = H \( E_1 E_2 \| X \)_omega$。下一个不等式来源于熵的次可加性 $H \( B_1 B_2 \)_omega lt.eq H \( B_1 \)_omega + H \( B_2 \)_omega$ 以及熵的链式法则：$H \( E_1 E_2 \| X \)_omega = H \( E_1 \| X \)_omega + H \( E_2 \| E_1 X \)_omega$。第三个等式来源于对项的重新排列，并且认识到系统上 $tau$ 的状态 $E'_1 E_2 X$ 等于同一系统上 $omega$ 的状态。第二个不等式来自量子数据处理不等式 $I \( E_2 \; E'_1 \| X \)_tau lt.eq I \( E_2 \; Y \| X \)_theta$。最后一个不等式的成立是因为状态 $omega$ 是形式如（20.75）中的状态，因为熵差从不大于第一个信道的 Holevo 信息，并且根据习题 20.4.1 的结果。同样的推理也适用 对于另一个熵差，并注意到经典系统是复合系统 $X Y$。]




==== 20.4.3　量子擦除信道的经典容量

 #idxterm("量子擦除信道")量子擦除信道是我们可以计算经典容量的最简单信道之一。回想第 4.7.6 节中，qudit 擦除信道定义如下：
#eqn("20.85",[$ rho arrow.r \( 1 - epsilon \) rho + epsilon \| e chevron.r chevron.l e \| \, $])
 其中 $rho$ 是一个 $d$ 维的 qudit 输入态，$epsilon ∈ [0 \, 1]$，且 $\| e chevron.r$ 是正交于信道输入空间的擦除符号。


#thmbox("定理", "20.4.2", [擦除信道的经典容量])[ $d$ 维量子擦除信道的经典容量等于 $(1 - epsilon) log d$。 ]



#proofblock[通过选择输入集合为 ${1 \/ d \, \| i chevron.r}$ 并评估 Holevo 信息，可以实现速率 $(1 - epsilon) log d$。因此，我们需要证明不可能实现比这更高的速率。设 $cal(M)_(A_1 arrow.r B_1)$ 为某个量子信道，并设 $cal(N)_(A_2 arrow.r B_2)^epsilon$ 表示量子擦除信道。设 $rho_(X A_1 A_2)$ 为以下经典-量子状态 
#eqn("20.86",[$ rho_(X A_1 A_2) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ phi.alt_(A_1 A_2)^x \, $])
，并假设它实现了 Holevo 信息 $chi \( cal(M) ⊗ cal(N)^epsilon \)$。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$omega_(X B_1 B_2)$], [$≡ \( cal(M)_(A_1 arrow.r B_1) ⊗ cal(N)_(A_2 arrow.r B_2)^epsilon \) \( rho_(X A_1 A_2) \)$], text(size: 9.2pt)[(20.87)],
  [$$], [$= ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ [\( 1 - epsilon \) cal(M)_(A_1 arrow.r B_1) \( phi.alt_(A_1 A_2)^x \) + epsilon cal(M)_(A_1 arrow.r B_1) \( phi.alt_(A_1)^x \) ⊗ \| e chevron.r chevron.l e \|_(B_2)] .$], text(size: 9.2pt)[(20.88)]
)
]
。考虑等距映射 $[\| 0 chevron.r chevron.l 0 \|_(B_2) + dots.h \| d - 1 chevron.r chevron.l d - 1 \|_(B_2)] ⊗ \| 0 chevron.r_Y + \| e chevron.r chevron.l e \|_(B_2) ⊗ \| 1 chevron.r_Y$ 将上述状态映射为以下状态：
#eqmulti("20.89",[$ omega_(X B_1 B_2 Y) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(M)_(A_1 arrow.r B_1) \( phi.alt_(A_1 A_2)^x \) ⊗ \( 1 - epsilon \) \| 0 chevron.r chevron.l 0 \|_Y\
+ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(M)_(A_1 arrow.r B_1) \( phi.alt_(A_1)^x \) ⊗ \| e chevron.r chevron.l e \|_(B_2) ⊗ epsilon \| 1 chevron.r chevron.l 1 \|_Y \, $])
，其中 $Y$ 寄存器是一个标志，指示是否发生了擦除。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chi \( cal(M) ⊗ cal(N)^epsilon \)$], [$= I \( X \; B_1 B_2 \)_omega$], text(size: 9.2pt)[(20.90)],
  [$$], [$= I \( X \; B_1 B_2 Y \)_omega$], text(size: 9.2pt)[(20.91)],
  [$$], [$= I \( X \; B_1 B_2 \| Y \)_omega + I \( X \; Y \)_omega$], text(size: 9.2pt)[(20.92)],
  [$$], [$= I \( X \; B_1 B_2 \| Y \)_omega$], text(size: 9.2pt)[(20.93)],
  [$$], [$= (1 - epsilon) I \( X \; B_1 A_2 \)_(cal(M) \( phi.alt^x \)) + epsilon I \( X \; B_1 \)_(cal(M) \( phi.alt^x \))$], text(size: 9.2pt)[(20.94)],
  [$$], [$lt.eq (1 - epsilon) chi \( cal(M) ⊗ "id" \) + epsilon chi \( cal(M) \)$], text(size: 9.2pt)[(20.95)],
  [$$], [$= chi \( cal(M) \) + (1 - epsilon) chi \( "id" \)$], text(size: 9.2pt)[(20.96)],
  [$$], [$= chi \( cal(M) \) + (1 - epsilon) log d .$], text(size: 9.2pt)[(20.97)]
)
]
。第二个等式成立是因为前述等距映射将 $B_1 B_2$ 映射为 $B_1 B_2 Y$。第三个等式根据互信息的链式法则得出，第四个等式是因为 $I \( X \; Y \)_omega = 0$。第五 平等成立是因为 $Y$ 是一个经典系统，因此我们可以将互信息展开为各个互信息的凸组合。不等式成立是因为对所有输入集合最大化霍列沃信息。倒数第二个等式成立是因为恒等通道是哈达玛通道，因此定理 20.4.1 蕴含 $chi \( cal(M) ⊗ "id" \) = chi \( cal(M) \) + chi \( "id" \)$。

通过设定 $cal(M) = \( cal(N)^epsilon \)^(⊗ [n - 1])$ 并迭代上述步骤，我们看到 $chi \( \( cal(N)^epsilon \)^(⊗ n) \) lt.eq n (1 - epsilon) log d$，因此正则化 Holevo 信息不能超过 $(1 - epsilon) log d$。由于该速率也是可实现的，这就完成了证明。 ]




==== 20.4.4　去极化信道的经典容量



量子位去极化信道#idxterm("去极化信道")是我们可以计算其经典容量的信道的另一个例子。此外，我们将看到，实现该信道的经典容量需要一种非常“经典”的策略——在信道输入端准备经典态${\| x chevron.r chevron.l x \|}$并在相同基下测量每个信道输出就足够了（参见习题 20.4.3）。然而，我们将在第 24 章看到，当考虑其量子容量时，去极化信道具有一些相当奇特、独特的量子特性，即使其经典容量的特性相当经典。

回想第 4.7.4 节，去极化信道是以下映射：
#eqn("20.98",[$ cal(N)_("D") \( rho \) = \( 1 - p \) rho + p pi \, $])
，其中 $pi$ 是最大混合态。


#thmbox("定理", "20.4.3", [退极化信道的经典容量])[ Qudit 退极化信道 $cal(N)_("D")$ 的经典容量如下：
#eqn("20.99",[$ chi \( cal(N)_("D") \) = log d + (1 - p + p / d) log (1 - p + p / d) + (d - 1) p / d log (p / d) . $])


]



#proofblock[该定理证明的第一部分依赖于一个比较技术性的结果，即张量积信道$cal(N)_("D") ⊗ cal(N)$的Holevo信息是可加的（其中第一个信道是去极化信道，另一个信道是任意的）：
#eqn("20.100",[$ chi \( cal(N)_("D") ⊗ cal(N) \) = chi \( cal(N)_("D") \) + chi \( cal(N) \) . $])
 这一结果归功于King（2003），并且它利用了去极化信道的一些性质。该结果表明，去极化信道的经典容量等于其Holevo信息。现在我们将展示如何计算去极化信道的Holevo信息。为此，我们首先确定信道的最小输出熵。


#thmbox("定义", "20.4.1", [最小输出熵])[ 通道的最小输出#idxterm("最小输出熵")熵$H^min \( cal(N) \)$是通道输出处熵的最小值$cal(N)$：
#eqn("20.101",[$ H^min \( cal(N) \) ≡ min_rho H \( cal(N) \( rho \) \) \, $])
 其中最小化是在输入通道的所有状态上进行的。 ]



#exer("20.4.2")[ 证明在计算最小输出熵时，仅对信道的纯态输入进行最小化是充分的。也就是说，
#eqn("20.102",[$ H^min \( cal(N) \) = min_(\| psi chevron.r) H \( cal(N) \( \| psi chevron.r chevron.l psi \| \) \) . $])


]


退极化信道是一个高度对称的信道。例如，如果我们将一个纯态 $\| psi chevron.r$ 输入到信道中，输出如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\( 1 - p \) psi + p pi$], [$= \( 1 - p \) psi + p / d I$], text(size: 9.2pt)[(20.103)],
  [$$], [$= \( 1 - p \) psi + p / d \( psi + I - psi \)$], text(size: 9.2pt)[(20.104)],
  [$$], [$= (1 - p + p / d) psi + p / d \( I - psi \) .$], text(size: 9.2pt)[(20.105)]
)
]
 注意，输出态的特征值对于任何纯态都是相同的，并且它们等于 $1 - p + p / d$（重数为一）和 $p / d$（重数为 $d - 1$）。因此，退极化信道的最小输出熵就是 
#eqn("20.106",[$ H^min \( cal(N)_("D") \) = - (1 - p + p / d) log (1 - p + p / d) - (d - 1) p / d log (p / d) . $])
。 现在我们计算退极化信道的 Holevo 信息。回想定理 13.3.2，我们只需考虑通过条件态为纯态的经典-量子态来优化 Holevo 信息（形式如（20.72）中的态 $sigma_(X A')$）。此外，Holevo 信息具有如下形式：
#eqn("20.107",[$ max_sigma I \( X \; B \)_omega = max_sigma [H \( B \)_omega - H \( B \| X \)_omega] \, $])
 其中 $omega_(X B)$ 是输出态。考虑以下增强输入集合：
#eqmulti("20.108",[$ rho_(X I J A') ≡\
1 / d^2 ∑_x ∑_(i \, j = 0)^(d - 1) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| i chevron.r chevron.l i \|_I ⊗ \| j chevron.r chevron.l j \|_J ⊗ X \( i \) Z \( j \) psi_(A')^x Z^dagger \( j \) X^dagger \( i \) \, $])
 其中 $X \( i \)$ 和 $Z \( j \)$ 是第 3.7.2 节的广义泡利算符。假设我们对 $I J$ 系统进行迹操作。那么状态 $rho_(X A')$ 如下：
#eqn("20.109",[$ rho_(X A') = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ pi_(A') \, $])
，回忆习题 4.7.6 的结果。此外，注意对退相干通道输入最大混合态，其输出也是最大混合态。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B \)_omega$], [$= H \( B \)_omega - H \( B \| X \)_omega$], text(size: 9.2pt)[(20.110)],
  [$$], [$lt.eq H \( B \)_rho - H \( B \| X \)_omega$], text(size: 9.2pt)[(20.111)],
  [$$], [$= log d - H \( B \| X I J \)_rho$], text(size: 9.2pt)[(20.112)],
  [$$], [$= log d - ∑_x p_X \( x \) H \( B \)_(cal(N)_D \( psi^x \))$], text(size: 9.2pt)[(20.113)],
  [$$], [$lt.eq log d - min_x H \( B \)_(cal(N)_D \( psi^x \))$], text(size: 9.2pt)[(20.114)],
  [$$], [$lt.eq log d - H^min \( cal(N)_("D") \) .$], text(size: 9.2pt)[(20.115)]
)
]
 第一个等号通过展开量子互信息得到。第一个不等式来自熵的凹性。第二个等号是因为 $rho$ 在系统 $B$ 上的状态是最大混合态 $pi$，并通过以下等式链得到：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( B \| X I J \)_rho$], [$= 1 / d^2 ∑_x ∑_(i \, j = 0)^(d - 1) p_X \( x \) H \( B \)_(cal(N)_D \( X \( i \) Z \( j \) psi^x Z^dagger \( j \) X^dagger \( i \) \))$], text(size: 9.2pt)[(20.116)],
  [$$], [$= 1 / d^2 ∑_x ∑_(i \, j = 0)^(d - 1) p_X \( x \) H \( B \)_(X \( i \) Z \( j \) cal(N)_D \( psi^x \) Z^dagger \( j \) X^dagger \( i \))$], text(size: 9.2pt)[(20.117)],
  [$$], [$= ∑_x p_X \( x \) H \( B \)_(cal(N)_D \( psi^x \))$], text(size: 9.2pt)[(20.118)],
  [$$], [$= H \( B \| X \)_omega .$], text(size: 9.2pt)[(20.119)]
)
]
 （20.113）中的第三个等号来自上述等式链。（20.114）中的第二个不等式来自 因为期望值不可能小于最小值（这一步对于退极化通道来说并不是严格必要的）。最后的不等式是因为 $min_x H \( B \)_(cal(N)_D \( psi^x \)) gt.eq H^min \( cal(N)_("D") \)$（尽管对于退极化通道实际上是等式）。

以下形式的集合足以实现 去极化通道的经典容量：
#eqn("20.120",[$ 1 / d ∑_(i = 0)^(d - 1) \| i chevron.r chevron.l i \|_I ⊗ \| i chevron.r chevron.l i \|_(A') \, $])
 因为我们只需要求$A'$上的约化态等于 最大混合态。经典容量的最终表达式 去偏振信道如定理 20.4.3 所述， 我们在图20.5中绘制其作为函数 维度为$d$，去极化参数为$p$。 ]



#fig("20.5", [量子去极化通道的经典容量作为通道维度$d$和去极化参数$p$的函数。当$p = 1$时，经典容量消失，因为通道将输入替换为最大混合态。当$log d$时，经典容量达到最大值，当$p = 0$时，因为没有噪声。在这两个极端之间，经典容量是$p$和$d$的平滑函数，由（20.99）中的表达式给出。])[#image("/figures/F10763.png", width: 90%)]



#exer("20.4.3")[ 我们实际上知道，对于实现去极化信道经典容量的方法，甚至还有更多的结论。证明可以通过从一个集合 ${1 / d \, \| x chevron.r chevron.l x \|}$ 中选择状态，并在每个信道输出端以相同基进行完整投影测量来实现去极化信道的经典容量。也就是说，第 20.1 节中概述的简单方案足以达到去极化信道的经典容量。（提示：首先证明，通过将状态 $\| x chevron.r$ 输入去极化信道并在输出端测量 $\| y chevron.r$ 所诱导的经典信道 $p_(Y \| X) \( y \| x \)$ 如下：
#eqn("20.121",[$ p_(Y \| X) \( y \| x \) = \( 1 - p \) delta_(x \, y) + p / d . $])
 然后证明如果 $p_X \( x \)$ 是均匀的，则分布 $p_Y \( y \)$ 也是均匀的。最后，证明 
#eqn("20.122",[$ H \( Y \| X \) = - (1 - p + p / d) log (1 - p + p / d) - (d - 1) (p / d) log (p / d) . $])
 得出结论：诱导通道$p_(Y \| X) \( y \| x \)$的经典容量与量子去极化通道的容量相同。）]



#exer("20.4.4")[ 协变信道 $cal(N)_("C")$ 是指 由一个酉态$U$作用于输入态，在 通道发生等价于存在酉表示的通道 $R_U$ 的酉态 $U$ 作用于通道输出：
#eqn("20.123",[$ cal(N)_("C") \( U rho U^dagger \) = R_U cal(N)_("C") \( rho \) R_U^dagger . $])
 显示 Holevo 信息 $chi \( cal(N)_("C") \)$ 的 协变信道等于 
#eqn("20.124",[$ chi \( cal(N)_("C") \) = log d - H \( cal(N)_("C") \( psi \) \) \, $])
 其中 $psi$ 是一个任意纯态。 ]




=== 20.5　霍列沃信息的超加性



许多研究人员曾一度认为Holevo信息对于所有量子通道都是可加的，这意味着它将是经典容量的良好表征#idxterm("信道的 Holevo 信息！超加性") 在一般情况下——这个猜想被称为可加性猜想。研究人员认为这个猜想会成立，因为他们发现了一些通道满足该猜想，但没有 在不同信道的证明中出现的任何共同主题，他们很快就开始朝另一个方向寻找反例以反驳它。过了一段时间，Hastings（2009）发现了加性猜想的反例的存在，证明它在一般情况下不成立。这一结果表明，即使是量子领域中最基本的问题之一 香农理论仍然是一个广阔的领域，并且编码器处的纠缠可以帮助提高量子信道上的经典通信速率。

我们首先回顾一下 Holevo 信息与张量积通道的最小输出熵之间的关系。假设我们有两个通道 $cal(N)$ 和 $cal(M)$。如果满足 
#eqn("20.125",[$ chi \( cal(N) ⊗ cal(M) \) = chi \( cal(N) \) + chi \( cal(M) \) . $])
，则张量积通道的 Holevo 信息是可加的。由于对于任意两个通道，Holevo 信息始终是超加的：
#eqn("20.126",[$ chi \( cal(N) ⊗ cal(M) \) gt.eq chi \( cal(N) \) + chi \( cal(M) \) $])
（回想一下定理 13.3.1 证明开头的陈述），我们说它是非可加的，如果它是严格超加的：
#eqn("20.127",[$ chi \( cal(N) ⊗ cal(M) \) > chi \( cal(N) \) + chi \( cal(M) \) . $])
。张量积通道的最小输出熵 $H^min \( cal(N) ⊗ cal(M) \)$ 是一个与 Holevo 信息相关的量（见定义 20.4.1）。如果满足 
#eqn("20.128",[$ H^min \( cal(N) ⊗ cal(M) \) = H^min \( cal(N) \) + H^min \( cal(M) \) . $])
，它是可加的。由于最小输出熵始终是次可加的：
#eqn("20.129",[$ H^min \( cal(N) ⊗ cal(M) \) lt.eq H^min \( cal(N) \) + H^min \( cal(M) \) \, $])
，我们说它是非可加的，如果它是严格次可加的：
#eqn("20.130",[$ H^min \( cal(N) ⊗ cal(M) \) < H^min \( cal(N) \) + H^min \( cal(M) \) . $])
。事实上，这两者的可加性是相关的——可以证明 霍尔沃信息的加法性意味着最小输出熵的加法性，反之亦然（我们将其中一个推论留作练习）。因此，研究人员更关注最小输出熵的加法性，而不是霍尔沃信息的加法性，因为它是一个更容易操作的量。


#exer("20.5.1")[ 证明最小输出熵的非可加性意味着霍列沃信息的非可加性：
#eqmulti("20.131",[$ H^min \( cal(N)_1 ⊗ cal(N)_2 \) < H^min \( cal(N)_1 \) + H^min \( cal(N)_2 \)\
arrow.r.double chi \( cal(N)_1 ⊗ cal(N)_2 \) > chi \( cal(N)_1 \) + chi \( cal(N)_2 \) . $])
 (_提示_：考虑每个信道 $cal(N)_i$ 的增强版本 $cal(N)'_i$，其第一个输入与 $cal(N)_i$ 的输入相同，第二个输入为控制输入，信道的作用等价于测量辅助输入 $sigma$ 并施加广义泡利算符：
#eqn("20.132",[$ cal(N)'_i \( rho ⊗ sigma \) ≡ ∑_(k \, l) X \( k \) Z \( l \) cal(N)_i \( rho \) Z^dagger \( l \) X^dagger \( k \) chevron.l k \| chevron.l l \| sigma \| k chevron.r \|l⟩ . $])
 增强信道 $cal(N)'_i$ 的霍列沃信息是多少？增强信道的张量积 $cal(N)'_1 ⊗ cal(N)'_2$ 的霍列沃信息是多少？) 在证明上述命题后，我们还可以得出结论：霍列沃信息的可加性意味着最小输出熵的可加性。 ]


我们简要概述构造一个Holevo信息不可加通道的主要思想。考虑如下形式的随机幺正通道：
#eqn("20.133",[$ cal(E) \( rho \) ≡ ∑_(i = 1)^D p_i U_i rho U_i^dagger \, $])
，其输入状态的维数为$N$，随机幺正操作的数量为$D$。这个通道被称为“随机幺正”，因为它以概率$p_i$对状态$rho$应用特定的幺正操作$U_i$。构造的巧妙之处实际上并不是提供这个通道的确定性实例，而是提供一个通道的随机实例，其中分布和幺正操作都是随机选择的，并且所选择的幺正操作的维数$N$和数量$D$满足以下关系：
#eqn("20.134",[$ 1 lt.double D lt.double N . $])
 要考虑的另一个用来反驳可加性的通道是共轭通道
#eqn("20.135",[$ overline(cal(E)) \( rho \) ≡ ∑_(i = 1)^D p_i overline(U)_i rho overline(U)_i^dagger \, $])
，其中$p_i$和$U_i$与通道$cal(E)$的各自概率分布和幺正矩阵相同，这里$overline(U)_i$表示$U_i$的复共轭。目标是要展示，在所有这种形式的通道中，有非零概率使得输出最小熵是非加性的：
#eqn("20.136",[$ H^min \( cal(E) ⊗ overline(cal(E)) \) < H^min \( cal(E) \) + H^min \( overline(cal(E)) \) . $])


对于能够使张量积信道的最小输出熵$H^min \( cal(E) ⊗ overline(cal(E)) \)$达到饱和的状态，一个好的候选是最大纠缠态$\|Phi⟩$，其形式为
#eqn("20.137",[$ \|Phi⟩ ≡ 1 / sqrt(N) ∑_(i = 0)^(N - 1) \| i chevron.r \| i chevron.r . $])
。考虑张量积信道$cal(E) ⊗ overline(cal(E))$作用于最大纠缠态$Phi$的效果：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$\( cal(E) ⊗ overline(cal(E)) \) \( Phi \)$], text(size: 9.2pt)[],
  [$$], [$= ∑_(i \, j = 1)^D p_i p_j \( U_i ⊗ overline(U)_j \) Phi \( U_i^dagger ⊗ overline(U)_j^dagger \)$], text(size: 9.2pt)[(20.138)],
  [$$], [$= ∑_(i = j) p_i^2 \( U_i ⊗ overline(U)_i \) Phi \( U_i^dagger ⊗ overline(U)_i^dagger \) + ∑_(i eq.not j) p_i p_j \( U_i ⊗ overline(U)_j \) Phi \( U_i^dagger ⊗ overline(U)_i^dagger \)$], text(size: 9.2pt)[(20.139)],
  [$$], [$= (∑_(i = 1)^D p_i^2) Phi + ∑_(i eq.not j) p_i p_j \( U_i ⊗ overline(U)_j \) Phi \( U_i^dagger ⊗ overline(U)_i^dagger \) \,$], text(size: 9.2pt)[(20.140)]
)
]
，最后一行利用了这样一个事实：对于任何算子$M$有$(M ⊗ I) \|Phi⟩ = (I ⊗ M^T) \|Phi⟩$（这意味着$(U ⊗ overline(U)) \|Phi⟩ = \|Phi⟩$）。当将上述状态与通过对信道输入积态得到的状态进行比较时，在某种意义上，上述状态比积态噪声更小，因为$D$的相同指标随机幺正组合对最大纠缠态没有影响。使用Hastings（2009）的方法，我们可以使这种直觉更加精确。 并获得最小输出熵的以下上界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H^min \( cal(E) ⊗ overline(cal(E)) \)$], [$lt.eq H \( \( cal(E) ⊗ overline(cal(E)) \) \( Phi \) \)$], text(size: 9.2pt)[(20.141)],
  [$$], [$lt.eq 2 ln D - frac(ln D, D) \,$], text(size: 9.2pt)[(20.142)]
)
]
 当 $N$ 和 $D$ 足够大时。然而，使用同一论文中的技术，我们还可以证明 
#eqn("20.143",[$ H^min \( cal(E) \) gt.eq ln D - delta S^max \, $])
 其中 
#eqn("20.144",[$ delta S^max ≡ c / D + "poly" \( D \) O (sqrt(frac(ln N, N))) \, $])
 $c$ 是一个常数，而 poly$\( D \)$ 表示 $D$ 的多项式项。因此，对于足够大的 $D$ 和 $N$，可以得出 
#eqn("20.145",[$ 2 delta S^max < frac(ln D, D) \, $])
 并且我们得到存在一个通道，其中加法性被违反，因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H^min \( cal(E) ⊗ overline(cal(E)) \)$], [$lt.eq 2 ln D - frac(ln D, D)$], text(size: 9.2pt)[(20.146)],
  [$$], [$< 2 ln D - 2 delta S^max$], text(size: 9.2pt)[(20.147)],
  [$$], [$lt.eq H^min \( cal(E) \) + H^min \( overline(cal(E)) \) .$], text(size: 9.2pt)[(20.148)]
)
]




=== 20.6　结论语



HSW 定理为某些类型信道的经典容量提供了很好的刻画，但同时，它也显示了我们对通用量子信道上的经典传输理解的不足。更准确地说，当 Holevo 信息是可加的时，它是量子信道经典容量的有用刻画，但正则化的 Holevo 信息作为经典容量的刻画并不特别有用，因为我们甚至无法计算这个量。这表明可能存在其他更好地刻画经典容量的公式（如果这样的公式是可加的）。截至本书撰写时，这样的公式尚未知晓。

尽管HSW定理存在一些缺点，但它仍然很有趣，因为它至少提供了一步超越通过正规化可达信息来描述量子信道经典容量的最天真的方法。HSW的主要见解是构造了一个显式的POVM（对应于编码的随机选择），允许发送者和接收者以等于信道Holevo信息的速率进行通信。该定理对于确定不同通信场景下可实现的速率也很有用：例如，当两个发送者试图通过噪声介质向单个接收者通信，或者当单个发送者试图向接收者传输经典信息和量子信息时。

去极化信道是量子信道的一个例子，其经典容量有一个简单的表达式。此外，该表达式表明，要实现信道容量所需的方案相当经典——发送方只需从某个正交归一基中随机均匀地选择码字，接收方只需对每个信道输出在相同的正交归一基上进行测量。因此，该编码方案是经典的，因为纠缠在编码器中不起作用，并且解码测量作用于单个信道输出。

最后，我们讨论了 Hastings 构造的一个量子信道，对于该信道，预示的可加性猜想并不成立。也就是说，存在一个信道，在编码器处的纠缠可以提高通信速率。这种超加效应是一种独特的量子现象（回想一下定理 13.1.1 说明经典信道的经典互信息是加性的，因此输入处的相关性不能增加容量）。这一结果表明，我们目前基于信道 Holevo 信息对量子信道经典容量的最佳已知刻画，还远不能令人满意地表征真实容量，我们在这里仍有许多需要发现的内容。



=== 20.7　历史与延伸阅读



Holevo（1973a）是第一个证明以他命名的界限的人，该界限涉及使用量子信道传输经典信息，而Holevo（1998）以及Schumacher和Westmoreland（1997）在许多年后证明了Holevo信息是经典数据传输的可实现速率。就在这些工作之前，Hausladen等人（1996）证明了对于接受经典输入并根据输入输出纯态的信道的特殊情况，Holevo信息是可实现的。他们还发表了一篇初步文章（Hausladen等人，1995），在该文章中他们回答了一个引人注目的问题（对于纯态的特殊情况）：“你能在量子力学中放入多少比特？”

Shor(2002a)（） established the additivity of the Holevo information for #idxterm("纠缠破坏信道")entanglement-breaking channels. Bowen and Nagarajan（2005） proved that the classical capacity of an entanglement-breaking channel is not enhanced by a classical feedback channel from receiver to sender. King（2002） first proved additivity of the Holevo information for unital qubit channels and later showed it for the depolarizing channel （King, 2003）. Shor(2004a)（） later showed the equivalence of several additivity conjectures (that they are either all true or all false). Hayden（2007）, Winter（2007）, and a joint paper between them （Hayden and Winter, 2008） proved some results leading up to the work of Hastings（2009）, who demonstrated a counterexample to the additivity conjecture. Thus, by Shor's aforementioned

在论文中，所有的可加性猜想通常都是错误的。为了理解Hastings的结果，已经有许多后续工作（Brandao 和 Horodecki, 2010；Fukuda 和 King, 2010；Fukuda 等, 2010；Aubrun 等, 2011）。

在一项具有里程碑意义的成果中，Giovannetti 等人（2015）建立了所有相位不敏感量子高斯通道的经典容量，这建立在从 Holevo 和 Werner（2001）开始的一系列长期研究的基础上。

其他一些论文尝试从假设检验的角度理解HSW编码定理。Hayashi和Nagaoka（2003）开启了这方面的大量工作，而Hayashi（2006）在他的书中涵盖了相当多的量子假设检验内容。Mosonyi和Datta（2009）在这方面进行了后续工作，Wang和Renner（2012）以及Wilde（2013）也是如此。

研究人员在完善HSW定理方面投入了相当多的精力，涉及误差指数、强反向指数以及二阶特性。从本章给出的HSW定理证明中，我们可以看到，如果将经典通信的速率$R$选取为比容量低一个加性常数，那么随着信道使用次数$n$的增加，可以使解码误差以指数速度快速衰减到零。对于给定通信速率的误差的最优指数衰减速率称为误差指数。Burnashev和Holevo（1998）推导了纯态经典-量子信道的最优误差指数的下界，而Holevo（2000）则推导了混态经典-量子信道的误差指数下界。

Hayashi（2007）后来在混合态经典-量子信道方面改进了这一结果。Dalai（2013）推导了经典-量子信道的最优误差指数的上界，称为球面堆积界。

One can also ask about the behavior of the error probability when the communication rate exceeds the capacity by an additive constant. This regime is known as the strong converse regime, and a channel obeys the strong converse property if the error probability tends to one when the communication rate exceeds the capacity. Winter(1999a)（） and Ogawa and Nagaoka（1999） proved the strong converse for the classical capacity of classical–quantum channels, Koenig and Wehner（2009） for channels with certain symmetry, Wilde et al.（2014） for #idxterm("纠缠破坏信道")entanglement-breaking and Hadamard channels, Bardhan et al.（2015） for phase-insensitive quantum Gaussian channels, and Ding and Wilde（2015） for entanglement-breaking channels assisted by a noiseless classical feedback channel.

二阶表征研究的是当误码率固定为常数时，通信速率能以多快的速度收敛到容量。这里的主要工具之一是中心极限定理的 Berry–Esseen 精炼（参见例如 Feller（1971）；Tyurin（2010））。Tomamichel 和 Tan（2015）为经典-量子信道推导了最优的二阶表征（甚至进一步将其建立在“图像可加”信道上）。Wilde 等（2016）则表征了纯损耗玻色信道可实现的二阶策略（其反向部分仍然未解决）。
