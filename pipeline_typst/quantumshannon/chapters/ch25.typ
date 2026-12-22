#import "../template.typ": *
== 第 25 章　通信资源的权衡

本章统一了我们在本书中所学习的所有信道编码定理。发送方和接收方可以完成的最一般的信息处理任务之一是传输经典信息和量子信息，并通过多次独立使用量子信道以及借助经典通信、量子通信和共享纠缠来生成纠缠。#footnote[回想一下，第 8 章讨论了 这一任务的一种特殊情况适用于发送者和接收者无法使用量子信道的多次独立使用的情境。所得到的通信速率是_净_速率，即资源的生成速率减去其消耗速率。由于我们有三种资源，所有可实现的速率都是位于……的速率三元组$(C \, Q \, E)$ 三维容量区域，其中 $C$ 是经典通信的净速率，$Q$ 是量子通信的净速率，$E$ 是纠缠消耗/生成的净速率。这个一般情形的容量定理被称为量子动态容量定理，它是我们在本章证明的主要定理。前几章信道编码定理中给出的所有速率都是这个三维容量区域中的特殊点。

量子动态容量定理的证明#idxterm("量子动力学容量定理")分为两部分：直接编码定理和逆定理。直接编码定理表明，实现三维容量区域中任意点的策略非常简单：我们只需将推论 22.5.2 中用于纠缠辅助经典和量子通信的协议与三种基本协议——量子隐形传态、超密编码和纠缠分发——结合起来即可。可实现速率区域的解释是，它是第 8 章中的#idxterm("单位 资源 容量 区域")单位资源容量区域沿着可通过推论 22.5.2 中的协议实现的点平移得到的。在逆定理的证明中，我们分析了可以消耗和生成经典的最一般协议 通信、量子通信和纠缠，以及对量子信道的多次独立使用的消耗，我们表明这种协议的净速率受可实现速率区域正则化的约束。在一般情况下，我们的刻画是多字母的，这意味着容量区域的计算需要对潜在无限次数的信道使用进行优化，因此是不可解的。然而，无论是第 5.2.3.2 节的量子哈达玛信道 #idxterm("哈达玛通道")，还是量子擦除信道，都是特殊类别的信道，对于这些信道无需正则化，我们可以针对信道的单次实例计算其容量区域。容量区域的另一个重要信道类别 已知的是纯损耗玻色子信道的类别（尽管理想性证明只是基于一个长期存在的猜想，许多研究人员认为该猜想是正确的）。这些纯损耗玻色子信道模拟自由空间通信或光纤中的损耗，因此由于它们在实际应用中的重要性，研究它们的动力显得尤为突出。

在这个三维环境下，关于通信的最重要问题之一是，是否真的有必要利用推论 22.5.2 中给出的权衡编码策略。也就是说，是否最好只是对信道使用的一部分使用经典通信编码，对另一部分使用量子通信编码，再对另一部分使用纠缠辅助编码，等等？这种策略被称为时间共享，它允许发送方和接收方实现容量区域中任意速率三元组的凸组合。这个问题的答案取决于信道。例如，时间共享对于量子擦除信道是最优的，但对于去相干信道或纯耗散玻色信道则不是。实际上，对于纯耗散信道的权衡编码 玻色子信道在性能上可以比时间共享带来巨大的提升。我们如何知道在一般情况下哪一个的表现会更好呢？这很难说，但至少我们知道，正如我们在第 22.5.2 节中所论证的，时间共享是权衡编码的一个特例。因此，从这个角度来看，简单地总是使用权衡策略可能是有意义的。

我们将本章的内容组织如下。我们首先回顾与量子动态容量区域对应的信息处理任务。第 25.2 节陈述了量子动态容量定理，并展示了我们之前学习的许多容量定理如何作为其特例出现。接下来的两节分别证明了直接编码定理和逆定理。第 25.4.2 节介绍了量子动态容量公式，这对于分析量子动态容量区域是否为单字母形式非常重要。在本章的最后一节，我们计算并绘制了去相干通道、擦除通道和纯损耗玻色通道的量子动态容量区域。



=== 25.1　信息处理任务




#fig("25.1", [生成经典通信、量子通信和纠缠的最通用协议，利用相同的各自资源和量子信道的多次使用。Alice 从她的经典寄存器 $M$、她的量子寄存器 $A_1$ 以及她在寄存器 $T_A$ 中的纠缠部分开始。她根据某个编码通道 $cal(E)$ 进行编码，该通道输出一个量子寄存器 $S_A$、多个寄存器 $A^(' n)$、一个量子寄存器 $A_2$ 和一个经典寄存器 $L$。她将 $A^(' n)$ 输入量子信道 $cal(N)$ 的多次使用，并通过无噪声量子信道传输 $A_2$，通过无噪声经典信道传输 $L$。Bob 接收信道输出 $B^n$、量子寄存器 $A_2$ 和经典寄存器 $L$ 并执行解码。 $cal(D)$ 恢复量子信息和经典信息。解码还会与系统 $S_A$ 生成纠缠。许多协议是上述协议的特例。例如，如果寄存器 $L$、$S_A$、$S_B$ 和 $A_2$ 为空，则该协议是辅助纠缠的经典和量子信息通信。])[#image("/figures/F13114.png", width: 80%)]
 图 25.1 展示了利用噪声量子信道 $cal(N)_(A' arrow.r B)$ 及相应资源生成经典通信、量子通信和纠缠的最一般协议。Alice 拥有两个经典寄存器（每个标记为 $M$ 且维度为 $2^(n C_("out"))$）、一个量子寄存器 $A_1$（维度为 $2^(n Q_("out"))$，与参考系统 $R$ 纠缠）、以及另一个量子寄存器 $T_A$（维度为 $2^(n E_("∈"))$），其中包含她与 Bob 最大纠缠态 $Phi_(T_A T_B)$ 的部分：
#eqn("25.1",[$ omega_(M M R A_1 T_A T_B) ≡ overline(Phi)_(M M) ⊗ Psi_(R A_1) ⊗ Phi_(T_A T_B) . $])
 她将其中一个经典寄存器以及寄存器 $A_1$ 和 $T_A$ 输入编码信道 $cal(E)_(M A_1 T_A arrow.r A^(' n) S_A L A_2)$，该信道输出一个量子寄存器 $S_A$（维度为 $2^(n E_("out"))$）和一个量子寄存器 $A_2$（维度为 $2^(n Q_("∈"))$）、一个经典寄存器 $L$（维度为 $2^(n C_("∈"))$，以及许多量子系统$A^(' n)$。寄存器$S_A$用于与Bob创建纠缠。编码后的状态$cal(E)$如下：
#eqn("25.2",[$ omega_(M A^(' n) S_A L A_2 R T_B) ≡ cal(E)_(M A_1 T_A arrow.r A^(' n) S_A L A_2) \( omega_(M M R A_1 T_A T_B) \) . $])
 她通过量子信道$cal(N)_(A' arrow.r B)$的多次使用$cal(N)_(A^(' n) arrow.r B^n) ≡ \( cal(N)_(A' arrow.r B) \)^(⊗ n)$发送系统$A^(' n)$，通过无噪声经典信道传输$L$，并通过无噪声量子信道传输$A_2$，产生以下状态：
#eqn("25.3",[$ omega_(M B^n S_A L A_2 R T_B) ≡ cal(N)_(A^(' n) arrow.r B^n) \( omega_(M A^(' n) S_A L A_2 R T_B) \) . $])
 上述状态具有以下形式：
#eqn("25.4",[$ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A^(' n) arrow.r B^n) \( rho_(A A^(' n))^x \) \, $])
，其中$A ≡ R T_B A_2 S_A$和$X ≡ M L$。然后Bob应用一个解码信道$cal(D)_(B^n A_2 T_B L arrow.r B_1 S_B hat(M))$，该信道输出一个量子系统$B_1$、一个量子系统$S_B$和一个经典寄存器$hat(M)$。令$omega'$表示最终状态。对于误差为$epsilon ∈ \( 0 \, 1 \)$的协议，以下条件成立：
#eqn("25.5",[$ 1 / 2 lr(bar.v.double overline(Phi)_(M hat(M)) ⊗ Psi_(R B_1) ⊗ Phi_(S_A S_B) - omega'_(M B_1 S_B hat(M) S_A R) bar.v.double)_1 lt.eq epsilon \, $])
，这意味着Alice和Bob在$M$中建立了最大化的经典相关性 以及 $hat(M)$ 和 $S_A$ 与 $S_B$ 之间的最大纠缠。上述条件还意味着编码方案保持与参考系统 $R$ 的纠缠。该协议的净速率三元组如下：$\( C_("out") - C_("∈") \, Q_("out") - Q_("∈") \, E_("out") - E_("∈") \)$。如果对应的速率为正，则协议产生资源；如果对应的速率为负，则协议消耗资源。上述形式的协议是一个 $\( n \, C_("out") - C_("∈") \, Q_("out") - Q_("∈") \, E_("out") - E_("∈") \, epsilon \)$ 协议。

如果存在一系列用于所有 $delta > 0$、$epsilon ∈ \( 0 \, 1 \)$ 且足够大的 $med n$ 的 $(n \, C - delta \, Q - delta \, E - delta \, epsilon)$ 协议，我们称一个速率三元组 $(C \, Q \, E)$ 对 $cal(N)$ 是可实现的。量子动态容量区域 $cal(C)_("CQE") \( cal(N) \)$ 等于所有可实现速率的并集。



=== 25.2　量子动态容量定理



动态容量定理 #idxterm("量子动力学容量定理") 给出了在结合经典通信、量子通信和共享纠缠的无噪声资源时，嘈杂量子信道的可靠通信速率的界限。该定理适用于无论协议是消耗无噪声资源还是生成它们的情况。


#thmbox("定理", "25.2.1", [量子动态容量])[量子信道$cal(N)$的动态容量区域$cal(C)_("CQE") \( cal(N) \)$等于以下表达式：
#eqn("25.6",[$ cal(C)_("CQE") \( cal(N) \) = overline(⋃_(k = 1)^oo 1 / k cal(C)_("CQE")^(\( 1 \)) \( cal(N)^(⊗ k) \)) \, $])
 其中上横线表示集合的闭包。区域$cal(C)_("CQE")^(\( 1 \)) \( cal(N) \)$等于状态依赖区域$cal(C)_("CQE" \, sigma)^(\( 1 \)) \( cal(N) \)$的并集：
#eqn("25.7",[$ cal(C)_("CQE")^(\( 1 \)) \( cal(N) \) ≡ ⋃_sigma cal(C)_("CQE" \, sigma)^(\( 1 \)) \( cal(N) \) . $])
 状态依赖区域$cal(C)_("CQE" \, sigma)^(\( 1 \)) \( cal(N) \)$是所有速率$C$、$Q$和$E$的集合，使得
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + 2 Q$], [$lt.eq I \( A X \; B \)_sigma \,$], text(size: 9.2pt)[(25.8)],
  [$Q + E$], [$lt.eq I \( A chevron.r B X \)_sigma \,$], text(size: 9.2pt)[(25.9)],
  [$C + Q + E$], [$lt.eq I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma .$], text(size: 9.2pt)[(25.10)]
)
]
 上述熵量是相对于一个经典–量子状态$sigma_(X A B)$的，其中
#eqn("25.11",[$ sigma_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( phi.alt_(A A')^x \) \, $])
 并且状态$phi.alt_(A A')^x$是纯态。在进行（25.6）中的正规化处理时，隐含着应当考虑$A^(' k)$上的状态，而不是$A'$上的状态。 ]


上述定理是一个“多字母”容量定理，这是由于（25.6）中的正规化。然而，我们在第 25.5.1 节中表明，对于哈达玛类信道，这种正规化不是必须的。我们将上述定理分两部分进行证明：


#listblock((
li([1.], [第 25.3 节中的直接编码定理表明，将 推论 22.5.2 的协议与量子传送、超密编码和纠缠分发结合，可以实现上述区域。]),
li([2.], [第 25.4 节中的逆定理证明了 任何编码方案都无法比 的正则化更好 （25.6），即一系列协议，具有 递减误差应使通信速率低于上述数值。]),
))



#exer("25.2.1")[ 证明为了确定定理 25.2.1 中的状态相关区域，仅需计算以下四个熵：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| X \)_sigma$], [$= ∑_x p_X \( x \) H \( A \)_(phi.alt_x) \,$], text(size: 9.2pt)[(25.12)],
  [$H \( B \)_sigma$], [$= H (∑_x p_X \( x \) cal(N)_(A' arrow.r B) \( phi.alt_(A')^x \)) \,$], text(size: 9.2pt)[(25.13)],
  [$H \( B \| X \)_sigma$], [$= ∑_x p_X \( x \) H \( cal(N)_(A' arrow.r B) \( phi.alt_(A')^x \) \) \,$], text(size: 9.2pt)[(25.14)],
  [$H \( E \| X \)_sigma$], [$= ∑_x p_X \( x \) H \( cal(N)_(A' arrow.r E)^c \( phi.alt_(A')^x \) \) \,$], text(size: 9.2pt)[(25.15)]
)
]
 其中状态 $sigma_(X A B E)$ 扩展了（25.11）中的状态，形式为 
#eqn("25.16",[$ sigma_(X A B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi.alt_(A A')^x \) \, $])
 其中 $U_(A' arrow.r B E)^(cal(N))$ 是通道 $cal(N)_(A' arrow.r B E)$ 的一个等距扩展。 ]




==== 25.2.1　量子动力容量定理的特殊案例



我们首先考虑上述容量定理的五种特殊情况，这些情况出现于当 $Q$ 和 $E$ 均为零、$C$ 和 $E$ 均为零，或者 $C$、$Q$ 或 $E$ 中的一个为零时。前两种情况分别对应第 20 章的经典容量定理和第 24 章的量子容量定理。其他每种特殊情况都在三维容量区域中描绘出一个二维可实现速率区域。这五种编码情景如下：


#listblock((
li([1.], [经典通信（C）在没有纠缠辅助或 量子通信。可实现的速率区域位于$\( C \, 0 \, 0 \)$射线上 从原点延伸。]),
li([2.], [量子通信（Q）在没有纠缠辅助时或 经典通信。可实现的速率区域位于 $\( 0 \, Q \, 0 \)$ 射线上 从原点延伸。]),
li([3.], [当没有经典通信时，纠缠辅助量子通信（QE）。可实现的速率区域位于定理 25.2.1 中三维区域的 $(0 \, Q \, - E)$ 象限平面上。]),
li([4.], [当没有纠缠辅助时，经典增强量子通信（CQ）。可实现的速率区域位于定理 25.2.1 中三维区域的 $(C \, Q \, 0)$ 象限平面上。]),
li([5.], [当没有量子通信时的纠缠辅助经典通信（CE）。可实现的速率区域位于定理 25.2.1 中三维区域的 $(C \, 0 \, - E)$ 象限平面。]),
))




==== 25.2.2　经典容量



下列定理给出了量子通道用于经典通信的一维容量区域。


#thmbox("定理", "25.2.2", [霍莱沃–舒马赫–韦斯特摩兰])[经典容量区域 $cal(C)_(italic(C))(cal(N))$ 由
#eqn("25.17",[$ cal(C)_(italic(C))(cal(N))=overline(⋃_(k=1)^(∞)frac(1, k)cal(C)_(italic(C))^((1))(cal(N)^(⊗ k))). $])
给出 该地区$cal(C)_(italic(C))^((1))(cal(N))$是以下地区联合体。 依赖州的地区$cal(C)_(italic(C),sigma)^((1))(cal(N))$， 其中 $cal(C)_(italic(C),sigma)^((1))(cal(N))$ 是所有的集合 $C gt.eq 0$，使得
#eqn("25.18",[$ C lt.eq I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma . $])
 熵量相对于状态$sigma_(X A B)$（25.11）为值。 ]


（25.18）中的界从不大于（25.10）中的界，其中使用了$Q = 0$和$E = 0$，假设$I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma lt.eq I \( A X \; B \)_sigma$成立。上述对经典容量区域的描述在表面上可能与第20章中的描述略有不同，直到我们做出几个观察。首先，我们将相干信息$I \( A chevron.r B X \)_sigma$重写为$H \( B \| X \)_sigma - H \( E \| X \)_sigma$。然后$I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma = H \( B \)_sigma - H \( E \| X \)_sigma$。接下来，形式为$\| phi^x chevron.r_(A')$的纯态足以达到量子信道的经典容量（参见定理13.3.2）。然后$H \( E \| X \)_sigma = H \( B \| X \)_sigma$，使得对于这种形式的态有$I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma = H \( B \)_sigma - H \( B \| X \)_sigma = I \( X \; B \)_sigma$。因此，（25.18）中的表达式绝不会超过经典容量，并且在Holevo信息处达到其最大值。

子小节{量子容量}

下列定理给出了量子通道的#idxterm("量子容量定理")一维量子容量区域$cal(C)_("Q") \( cal(N) \)$$cal(N)$。


#thmbox("定理", "25.2.3", [量子容量])[量子容量区域 $cal(C)_(italic(Q))(cal(N))$ 由 
#eqn("25.19",[$ cal(C)_(italic(Q))(cal(N))=overline(⋃_(k=1)^(∞)frac(1, k)cal(C)_(italic(Q))^((1))(cal(N)^(⊗ k))). $])
 给出。 区域 $cal(C)_(italic(Q))^((1))(cal(N))$ 是状态依赖区域 $cal(C)_(italic(Q),sigma)^((1))(cal(N))$ 的并集，其中 $cal(C)_(italic(Q),sigma)^((1))(cal(N))$ 是所有 $Q gt.eq 0$ 的集合，使得 
#eqn("25.20",[$ Q lt.eq I \( A chevron.r B X \)_sigma . $])
 成立。 熵量是相对于状态 $sigma_(X A B)$ 在（25.11）中的计算，并且密度 $p_X \( x \)$ 是简并的。 ]


（25.20）中的界是（25.9）中界的一个特殊情况，带有 $E = 0$。定理 25.2.1 中的其他界在 $C \, E = 0$ 时比（25.9）中的界更宽松。

子小节{纠缠辅助量子容量}

以下定理给出了量子通道的二维纠缠辅助量子容量区域。


#thmbox("定理", "25.2.4", [Devetak–Harrow–Winter])[纠缠辅助量子容量区域$cal(C)_(italic("QE"))(cal(N))$由
#eqn("25.21",[$ cal(C)_(italic("QE"))(cal(N))=overline(⋃_(k=1)^(∞)frac(1, k)cal(C)_(italic("QE"))^((1))(cal(N)^(⊗ k))). $])
给出 区域$cal(C)_(italic("QE"))^((1))(cal(N))$是状态依赖区域$cal(C)_(italic("QE"),sigma)^((1))(cal(N))$的并集， 其中$cal(C)_(italic("QE"),sigma)^((1))(cal(N))$是所有$Q \, E gt.eq 0$的集合，满足
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$2 Q$], [$lt.eq I \( A X \; B \)_sigma \,$], text(size: 9.2pt)[(25.22)],
  [$Q$], [$lt.eq I \( A chevron.r B X \)_sigma + lr(|E|) .$], text(size: 9.2pt)[(25.23)]
)
]
 熵量是相对于状态$sigma_(X A B)$在（25.11）中，并且限制条件是密度$p_X \( x \)$是简并的。 ]


（25.22）和（25.23）中的界是（25.8）和（25.9）中相应界的一个特例，条件为 $C = 0$。定理 25.2.1 中的其他界在 $C = 0$ 时比（25.8）和（25.9）中的界要松。注意，该区域是一般五边形的并集（参见图 25.2 中的 $Q E$ 平面，示例展示了并集中一个一般五边形）。



===== 25.2.2.1　经典增强量子容量



以下定理给出了量子信道$cal(N)$上经典增强量子通信的二维容量区域$cal(C)_("CQ") \( cal(N) \)$。


#thmbox("定理", "25.2.5", [Devetak–Shor])[ 经典增强量子容量区域 $cal(C)_(italic("CQ"))(cal(N))$ 如下所示 
#eqn("25.24",[$ cal(C)_(italic("CQ"))(cal(N))=overline(⋃_(k=1)^(∞)frac(1, k)cal(C)_(italic("CQ"))^((1))(cal(N)^(⊗ k))). $])
 区域 $cal(C)_(italic("CQ"))^((1))(cal(N))$ 是状态依赖区域 $cal(C)_(italic("CQ"),sigma)^((1))(cal(N))$ 的并集， 其中 $cal(C)_(italic("CQ"),sigma)^((1))(cal(N))$ 是所有 $C \, Q gt.eq 0$ 的集合，使得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + Q$], [$lt.eq I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma \,$], text(size: 9.2pt)[(25.25)],
  [$Q$], [$lt.eq I \( A chevron.r B X \)_sigma .$], text(size: 9.2pt)[(25.26)]
)
]
 熵量是相对于（25.11）中的状态 $sigma_(X A B)$ 计算的。 ]


（25.25）和（25.26）中的界是（25.9）和（25.10）中相应界的一个特殊情况，带有 $E = 0$。 （25.8）中的第一个不等式是多余的，因为 $Q lt.eq I \( A chevron.r B X \)_sigma = H \( A \| E X \)_sigma lt.eq H \( A \| X \)_sigma$，将其与（25.25）中的不等式结合即可得到（25.8）。注意该区域是梯形的并集（参见图 25.2 中的 $C Q$ 平面，示例展示了并集中一个矩形）。



===== 25.2.2.2　受限纠缠下的纠缠辅助经典信道容量




#thmbox("定理", "25.2.6", [Shor])[ 量子通道的纠缠辅助经典容量区域 $cal(C)_(italic("CE"))(cal(N))$ 是 $cal(N)$ 
#eqn("25.27",[$ cal(C)_(italic("CE"))(cal(N))=overline(⋃_(k=1)^(∞)frac(1, k)cal(C)_(italic("CE"))^((1))(cal(N)^(⊗ k))). $])
。 该区域 $cal(C)_(italic("CE"))^((1))(cal(N))$ 是状态依赖区域 $cal(C)_(italic("CE"),sigma)^((1))(cal(N))$ 的并集，其中 $cal(C)_(italic("CE"),sigma)^((1))(cal(N))$ 是所有 $C \, E gt.eq 0$ 的集合，使得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C$], [$lt.eq I \( A X \; B \)_sigma \,$], text(size: 9.2pt)[(25.28)],
  [$C$], [$lt.eq I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma + lr(|E|) \,$], text(size: 9.2pt)[(25.29)]
)
]
。 这里的熵量是相对于（25.11）中的状态 $sigma_(X A B)$ 来计算的。 ]


（25.28）和（25.29）中的界限是（25.8）和（25.10）中相应界限的特殊情况，带有 $Q = 0$。请注意，该区域是一般多面体的并集（参见图 25.2 中的 CE 平面，示例展示了该并集中一个一般多面体）。



=== 25.3　直接编码定理



单位资源可达区域是 Alice#idxterm("量子动态容量定理！直接部分") 和 Bob 使用纠缠分发、量子隐形传态和超级密集编码协议（见第 8 章）能够实现的区域。它是对应这些协议的速率三元组的锥：
#eqn("25.30",[$ {alpha (0 \, - 1 \, 1) + beta (2 \, - 1 \, - 1) + gamma (- 2 \, 1 \, - 1) : alpha \, beta \, gamma gt.eq 0} . $])
 我们也可以用矩阵方程表示单位资源容量区域中的任意速率三元组$(C \, Q \, E)$：
#eqn("25.31",[$ mat(delim: "[", C; Q; E) = mat(delim: "[", 0, 2, - 2; - 1, - 1, 1; 1, - 1, - 1) mat(delim: "[", alpha; beta; gamma) . $])
 上述矩阵的逆矩阵如下：
#eqn("25.32",[$ mat(delim: "[", - 1 / 2, - 1, 0; 0, - 1 / 2, - 1 / 2; - 1 / 2, - 1 / 2, - 1 / 2) \, $])
 并给出了单位资源可达区域的如下不等式集合：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + 2 Q$], [$lt.eq 0 \,$], text(size: 9.2pt)[(25.33)],
  [$Q + E$], [$lt.eq 0 \,$], text(size: 9.2pt)[(25.34)],
  [$C + Q + E$], [$lt.eq 0 \,$], text(size: 9.2pt)[(25.35)]
)
]
 通过对（25.31）中的矩阵方程求逆并应用约束条件 $alpha \, beta \, gamma gt.eq 0$。

现在，让我们包含推论 22.5.2 中关于纠缠辅助经典和量子信息通信的协议。推论 22.5.2 表明，我们可以通过对 $cal(N)_(A' arrow.r B)$:
#eqn("25.36",[$ (I \( X \; B \)_sigma \, 1 / 2 I \( A \; B \| X \)_sigma \, - 1 / 2 I \( A \; E \| X \)_sigma) \, $])
 的信道编码实现以下速率三元组，对于任何形式为 $sigma_(X A B E)$ 的状态 
#eqn("25.37",[$ sigma_(X A B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi.alt_(A A')^x \) \, $])
，其中 $U_(A' arrow.r B E)^(cal(N))$ 是量子信道 $cal(N)_(A' arrow.r B)$ 的等距扩展。具体来说，我们在推论 22.5.2 中展示了，在大区块极限下，可以以消失的误差实现上述速率。因此，可实现速率区域为（25.31）中单位资源可实现区域的如下翻译：
#eqn("25.38",[$ mat(delim: "[", C; Q; E) = mat(delim: "[", 0, 2, - 2; - 1, - 1, 1; 1, - 1, - 1) mat(delim: "[", alpha; beta; gamma) + mat(delim: "[", I \( X \; B \)_sigma; 1 / 2 I \( A \; B \| X \)_sigma; - 1 / 2 I \( A \; E \| X \)_sigma) . $])
。现在我们可以确定使用上述编码策略的可实现速率区域的界限。我们将（25.31）中矩阵的逆作用于左侧和右侧，得到
#eqn("25.39",[$ mat(delim: "[", - 1 / 2, - 1, 0; 0, - 1 / 2, - 1 / 2; - 1 / 2, - 1 / 2, - 1 / 2) mat(delim: "[", C; Q; E) - mat(delim: "[", - 1 / 2, - 1, 0; 0, - 1 / 2, - 1 / 2; - 1 / 2, - 1 / 2, - 1 / 2) mat(delim: "[", I \( X \; B \)_sigma; 1 / 2 I \( A \; B \| X \)_sigma; - 1 / 2 I \( A \; E \| X \)_sigma) = mat(delim: "[", alpha; beta; gamma) . $])
。然后使用以下恒等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B \)_sigma + I \( A \; B \| X \)_sigma$], [$= I \( A X \; B \)_sigma \,$], text(size: 9.2pt)[(25.40)],
  [$1 / 2 I \( A \; B \| X \)_sigma - 1 / 2 I \( A \; E \| X \)_sigma$], [$= I \( A chevron.r B X \)_sigma \,$], text(size: 9.2pt)[(25.41)]
)
]
 根据约束 $alpha \, beta \, gamma gt.eq 0$，我们得到不等式（25.8）–（25.10），恰好对应于定理 25.2.1 中的状态相关区域。在（25.11）中对所有可能的状态 $sigma$ 取并集并进行正规化即可得到完整的动态可达速率区域。

图 25.2 展示了由（25.8）–（25.10）指定的一般多面体的一个例子，其中通道是去相干参数为 $p = 0.2$ 的量子比特退相干通道 $rho arrow.r \( 1 - p \) rho + p Z rho Z$，输入态为 
#eqn("25.42",[$ sigma_(X A A') ≡ 1 / 2 \( \| 0 chevron.r chevron.l 0 \|_X ⊗ phi.alt_(A A')^0 + \| 1 chevron.r chevron.l 1 \|_X ⊗ phi.alt_(A A')^1 \) \, $])
，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|phi.alt^0⟩_(A A')$], [$≡ sqrt(1 \/ 4) \| 00 chevron.r_(A A') + sqrt(3 \/ 4) \| 11 chevron.r_(A A') \,$], text(size: 9.2pt)[(25.43)],
  [$\|phi.alt^1⟩_(A A')$], [$≡ sqrt(3 \/ 4) \| 00 chevron.r_(A A') + sqrt(1 \/ 4) \| 11 chevron.r_(A A') .$], text(size: 9.2pt)[(25.44)]
)
]
。通道产生的态 $sigma_(X A B E)$ 为 $cal(U)_(A' arrow.r B E)^(cal(N)) \( sigma_(X A A') \)$，其中 $U_(A' arrow.r B E)^(cal(N))$ 是量子比特退相干通道的等距扩展。图注提供了关于状态依赖区域 $cal(C)_("CQE" \, sigma)^(\( 1 \))$ 的详细解释（注意图 25.2 显示的是状态依赖区域，而不是完整容量区域）。
#fig("25.2", [一个与状态 $sigma_(X A B E)$ 对应的状态依赖可达区域 $cal(C)_("CQE" sigma)^(\( 1 \)) \( cal(N) \)$ 的示例，该状态源自具有去相干参数 $p = 0.2$ 的量子比特去相干通道。图中描绘了对应于纠缠消耗以及经典和量子通信生成的八分体。输入通道的状态 $cal(N)$ 是 $sigma_(X A A')$，其定义见（25.42）。该图显示了状态依赖区域的七个可达角点。通过在任意两种不同编码策略之间进行时间共享，我们可以实现这七个点的凸包。通过消耗比必要更多的纠缠，我们也可以实现任何位于可达点之上的点。这七个可达点对应于纠缠辅助量子通信（EAQ）以及推论 22.5.3 用于经典增强的协议。 量子通信（CEQ）、定理 22.5.1 中用于有限纠缠辅助经典通信的协议（EAC）、量子通信（LSD）、将 CEF 与纠缠分发和超密编码结合的协议（CEF-SD-ED）、推论 22.5.2 中用于纠缠辅助经典和量子信息通信的协议（CEF）、以及将 CEF 与量子传送结合的协议（CEF-TP）。注意，我们可以通过将 CEF 与超密编码结合来获得 EAC，因此点 CEQ、CEF、EAC 和 CEF-SD-ED 都位于平面 III。注意，我们可以通过纠缠分发从 CEF 获得 CEQ，并且我们可以通过纠缠分发从 EAQ 获得 LSD，从 CEF-TP 获得 EAQ。因此，点 CEF、CEQ、LSD、EAQ 和 CEF-TP 都位于平面 II。最后，注意我们可以获得 通过将CEF与传送、超密编码和纠缠分发的单位协议结合，可以得到所有角点。（25.8）–（25.10）中的界唯一地指定了相应的平面 I-III。我们通过对所有状态 $sigma$ 的状态依赖区域 $cal(C)_sigma^(\( 1 \)) \( cal(N) \)$ 取并集并进行规整化，如定理 25.2.1 中所述，从而获得完整的可达区域。上述区域是将第 8 章中的单位资源容量区域转化为用于纠缠辅助经典和量子信息通信的协议的结果。])[#image("/figures/F13115.png", width: 90%)]




=== 25.4　逆定理



我们提供了一个催化的、#idxterm("量子动态容量定理！反向")信息论反证的动态容量区域证明，表明（25.6）给出了它的多字母表征。催化方法意味着我们正在考虑最一般的协议，该协议不仅消耗和生成经典通信、量子通信和纠缠，还包括使用情况。 嘈杂量子信道的。这种方法的优点是我们可以“一举”证明逆定理。我们使用AFW不等式、量子互信息的链式法则、量子熵的基本性质以及量子数据处理不等式来证明逆定理。

我们证明（25.8）–（25.10）中的界对于随机性分布同样成立，而不是经典通信，因为生成共享随机性的容量只能优于生成经典通信的容量（经典通信可以生成共享随机性）。我们还考虑了一种保持与参考系统最大纠缠的协议，而不是生成量子通信的协议。

我们证明了逆定理对于以下形式的态成立：
#eqn("25.45",[$ sigma_(X A B^n) ≡ ∑_x p \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B)^(⊗ n) \( rho_(A A^(' n))^x \) \, $])
，其中态$rho_(A A^(' n))^x$是混合态。我们将该态与在（25.3）中定义的$omega_(X A B^n)$对应，设定$A ≡ R S_A A_2 T_B$和$X ≡ L M$。我们这样做，而不是证明（25.11）形式的态。然后我们在第 25.4.1 节中展示，不必考虑混合态的集合——即，我们可以同样用纯态的集合，从而得出定理 25.2.1 的陈述。

我们首先证明（25.8）中的界。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$n \( C_("out") + 2 Q_("out") \)$], text(size: 9.2pt)[],
  [$$], [$= I \( M \; hat(M) \)_(overline(Phi)) + I \( R \; B_1 \)_Phi$], text(size: 9.2pt)[(25.46)],
  [$$], [$= I \( R M \; B_1 hat(M) \)_(Phi ⊗ overline(Phi))$], text(size: 9.2pt)[(25.47)],
  [$$], [$lt.eq I \( R M \; B_1 hat(M) \)_(omega') + n delta'$], text(size: 9.2pt)[(25.48)],
  [$$], [$lt.eq I \( R M \; B^n A_2 L T_B \)_omega + n delta'$], text(size: 9.2pt)[(25.49)],
  [$$], [$= I \( R A_2 T_B L M \; B^n \)_omega + I \( R M \; A_2 T_B L \)_omega - I \( B^n \; A_2 T_B L \)_omega + n delta'$], text(size: 9.2pt)[(25.50)],
  [$$], [$lt.eq I \( R S_A A_2 T_B L M \; B^n \)_omega + I \( R M \; A_2 T_B L \)_omega + n delta'$], text(size: 9.2pt)[(25.51)],
  [$$], [$= I \( A X \; B^n \)_omega + I \( R M \; T_B \)_omega + I \( R M \; L \| T_B \)_omega + I \( R M \; A_2 \| T_B L \)_omega + n delta'$], text(size: 9.2pt)[(25.52)],
  [$$], [$lt.eq I \( A X \; B^n \)_omega + n \( C_("∈") + 2 Q_("∈") \) + n delta' .$], text(size: 9.2pt)[(25.53)]
)
]
 第一个等号成立是因为在各自的状态 $overline(Phi)_(M hat(M))$ 和 $Phi_(R B_1)$ 上计算量子互信息。第二个等号成立是因为互信息对张量积状态是可加的（见习题 11.6.8）。第一个不等号来自（25.5）中的条件以及应用 AFW 不等式，其中 $delta'$ 是一个在 $n arrow.r oo$ 和 $epsilon arrow.r 0$ 趋于零时消失的参数。第二个不等号来源于量子数据处理。第三个等号是习题 11.7.1 中某个恒等式的结果。第三个不等号来源于量子数据处理以及 $I \( B^n \; A_2 T_B L \)_omega gt.eq 0$ 的事实。第四个等号通过识别 $A ≡ R S_A A_2 T_B$ 和 $X ≡ L M$ 来成立，同时也来自链式法则，这意味着 $I \( R M \; A_2 T_B L \)_omega = I \( R M \; T_B \)_omega + I \( R M \; L \| T_B \)_omega + I \( R M \; A_2 \| T_B L \)_omega$。 最终的不等式成立，因为 $I \( R M \; T_B \)_omega = 0$ 并且依据维度界限 $I \( R M \; L \| T_B \)_omega lt.eq log dim \( cal(H)_L \) = n C_("∈")$ 和 $I \( R M \; A_2 \| T_B L \)_omega lt.eq 2 log dim \( cal(H)_(A_2) \) = n 2 Q_("∈")$（参见习题 11.7.9）。因此，(25.8) 对净速率成立。

我们现在证明（25.9）中的第二个界。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$n \( Q_("out") + E_("out") \)$], [$= I \( R chevron.r B_1 \)_Phi + I \( S_A chevron.r S_B \)_Phi$], text(size: 9.2pt)[(25.54)],
  [$$], [$= I \( R S_A chevron.r B_1 S_B \)_(Phi ⊗ Phi)$], text(size: 9.2pt)[(25.55)],
  [$$], [$lt.eq I \( R S_A chevron.r B_1 S_B \)_(omega') + n delta'$], text(size: 9.2pt)[(25.56)],
  [$$], [$lt.eq I \( R S_A chevron.r B^n A_2 T_B L M \)_omega + n delta'$], text(size: 9.2pt)[(25.57)],
  [$$], [$lt.eq I \( R S_A A_2 T_B chevron.r B^n L M \)_omega + log dim \( cal(H)_(A_2) ⊗ cal(H)_(T_B) \) + n delta'$], text(size: 9.2pt)[(25.58)],
  [$$], [$= I \( A chevron.r B^n X \)_omega + n \( Q_("∈") + E_("∈") \) + n delta' .$], text(size: 9.2pt)[(25.59)]
)
]
 第一个等号是通过计算各自状态的相干信息 $Phi_(R B_1)$ 和 $Phi_(S_A S_B)$ 得到的。第二个等号是因为 $Phi_(R B_1) ⊗ Phi_(S_A S_B)$ 是一个乘积态，并且相干信息对于张量积状态是可加的。第一个不等式来源于（25.5）中的条件，以及当 $n arrow.r oo$ 和 $epsilon arrow.r 0$ 消失时，应用参数为 $delta'$ 的 AFW 不等式。第二个不等式来源于量子数据处理。第三个不等式来源于习题 11.8.5 中的维数界。最后的等号是通过识别 $A ≡ R S_A A_2 T_B$ 和 $X ≡ L M$，并注意到 $log dim \( cal(H)_(A_2) \) = n Q_("∈")$ 和 $log dim \( cal(H)_(T_B) \) = n E_("∈")$。因此，（25.9）对于净速率成立。

我们证明（25.10）中的最后一个界限。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$n \( C_("out") + Q_("out") + E_("out") \)$], text(size: 9.2pt)[],
  [$$], [$= I \( M \; hat(M) \)_(overline(Phi)) + I \( R S_A chevron.r B_1 S_B \)_(Phi ⊗ Phi)$], text(size: 9.2pt)[(25.60)],
  [$$], [$lt.eq I \( M \; hat(M) \)_(omega') + I \( R S_A chevron.r B_1 S_B \)_(omega') + n delta'$], text(size: 9.2pt)[(25.61)],
  [$$], [$lt.eq I \( M \; B^n A_2 T_B L \)_omega + I \( R S_A chevron.r B^n A_2 T_B L M \)_omega + n delta'$], text(size: 9.2pt)[(25.62)],
  [$$], [$= I \( M L \; B^n \)_omega + I \( R S_A A_2 T_B chevron.r B^n L M \)_omega + I \( M \; L \)_omega$], text(size: 9.2pt)[],
  [$$], [$+ H \( A_2 T_B \| B^n \)_omega - I \( A_2 B^n T_B \; L \)_omega + n delta'$], text(size: 9.2pt)[(25.63)],
  [$$], [$lt.eq I \( X \; B^n \)_omega + I \( A chevron.r B^n X \)_omega + I \( M \; L \)_omega + H \( A_2 T_B \| B^n \)_omega + n delta'$], text(size: 9.2pt)[(25.64)],
  [$$], [$lt.eq I \( X \; B^n \)_omega + I \( A chevron.r B^n X \)_omega + n \( C_("∈") + Q_("∈") + E_("∈") \) + n delta' .$], text(size: 9.2pt)[(25.65)]
)
]
 第一个等号来自对状态 $overline(Phi)_(M hat(M))$ 的互信息以及乘积状态 $Phi_(R B_1) ⊗ Phi_(S_A S_B)$ 的相干信息的求值。第一个不等号来自（25.5）中的条件，以及当 $n arrow.r oo$ 和 $epsilon arrow.r 0$ 消失时应用 AFW 不等式得到 $delta'$。第二个不等号来源于量子数据处理。第二个等号是一个恒等式，通过将所有量展开为无条件熵并看到两项等于 $H \( M \)_omega + H \( B^n A_2 T_B L \)_omega - H \( R S_A B^n A_2 T_B L M \)_omega$ 来验证。第三个不等号通过识别 $A ≡ R T_B A_2 S_A$ 和 $X ≡ M L$ 得到，同时因为 $I \( A_2 B^n T_B \; L \)_omega gt.eq 0$。最后一个不等号来自维度界限 $I \( M \; L \)_omega lt.eq log dim \( cal(H)_L \) = n C_("∈")$ 和 $H \( A_2 T_B \| B^n \)_omega lt.eq log dim \( cal(H)_(A_2) ⊗ cal(H)_(T_B) \) = n \( Q_("∈") + E_("∈") \)$。因此，（25.10）适用于净速率。 这就结束了逆定理的证明。



==== 25.4.1　纯态系综是足够的



我们证明，在我们的逆定理的证明中，考虑如定理 25.2.1 所述的纯态集合，而不是如（25.45）所述的混合态集合，是足够的。我们首先确定混合态集合的谱分解，将分解中纯态的索引建模为经典变量 $Y$，然后将该经典变量 $Y$ 放入经典寄存器中。因此，通信速率只能得到改善，并且考虑纯态集合是足够的。

考虑到在公式（25.45）中的每个混合态都可以表示为以下形式的谱分解：
#eqn("25.66",[$ rho_(A A')^x = ∑_y p \( y \| x \) psi_(A A')^(x \, y) . $])
 因此我们可以将该集合表示如下：
#eqn("25.67",[$ rho_(X A B) ≡ ∑_(x \, y) p \( x \) p \( y \| x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( psi_(A A')^(x \, y) \) . $])
 公式（25.8）–（25.10）中关于动态容量区域的不等式涉及互信息 $I \( A X \; B \)_rho$、Holevo 信息 $I \( X \; B \)_rho$ 和相干信息 $I \( A chevron.r B X \)_rho$。正如我们在下面所示，如果将变量 $y$ 作为经典变量的一部分，每一个熵量在每种情况下都只能得到提高。这一改善然后意味着在动态容量定理中只需要考虑纯态。

设 $theta_(X Y A B)$ 表示以下形式的扩展状态：
#eqn("25.68",[$ theta_(X Y A B) ≡ ∑_x p \( x \) p \( y \| x \) \| x chevron.r chevron.l x \|_X ⊗ \| y chevron.r chevron.l y \|_Y ⊗ cal(N)_(A' arrow.r B) \( psi_(A A')^(x \, y) \) . $])
 如果我们将经典变量 $X$ 和 $Y$ 合并为一个经典变量，那么该状态实际上是（25.11）中的一种形式。 以下三个不等式均来源于量子数据处理不等式的应用：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B \)_rho$], [$= I \( X \; B \)_theta lt.eq I \( X Y \; B \)_theta \,$], text(size: 9.2pt)[(25.69)],
  [$I \( A X \; B \)_rho$], [$= I \( A X \; B \)_theta lt.eq I \( A X Y \; B \)_theta$], text(size: 9.2pt)[(25.70)],
  [$I \( A chevron.r B X \)_rho$], [$= I \( A chevron.r B X \)_theta lt.eq I \( A chevron.r B X Y \)_theta .$], text(size: 9.2pt)[(25.71)]
)
]
 每一个不等式都证明了相应的霍尔沃信息、互信息和相干信息的期望结果，并且在定理 25.2.1 中考虑纯态集合就足够了。 同样的论证在将 $cal(N)_(A' arrow.r B)$ 替换为 $cal(N)_(A' arrow.r B)^(⊗ n)$ 时仍然成立。



==== 25.4.2　量子动力容量公式



在这里，我们介绍量子动态容量公式，并展示其可加性如何意味着计算容量区域的帕累托最优权衡面只需要对单一通道副本进行优化，而不需要对可能无限多个副本进行优化。帕累托最优权衡面由容量区域中所有帕累托最优的点组成，其意义在于不可能在不影响其他资源的情况下改进某一资源（在我们的情况下，这些点实际上是区域的边界点）。然后，我们展示之前书中讨论的几个重要容量公式如何是量子动态容量公式的特例。


#thmbox("定义", "25.4.1", [量子动态容量公式])[一个#idxterm("量子动力学容量公式")量子信道$cal(N)$的量子动态容量公式定义如下：
#eqn("25.72",[$ D_(arrow(lambda)) \( cal(N) \) ≡ max_sigma lambda_1 I \( A X \; B \)_sigma + lambda_2 I \( A chevron.r B X \)_sigma + lambda_3 [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma] \, $])
 其中$sigma$是形式如（25.11）的状态，并且$arrow(lambda) ≡ \( lambda_1 \, lambda_2 \, lambda_3 \)$是拉格朗日乘子向量，使得$lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$。 ]



#thmbox("定义", "25.4.2", none)[ 正则化量子动态容量公式定义如下：
#eqn("25.73",[$ D_(arrow(lambda))^("reg") \( cal(N) \) ≡ lim_(k arrow.r oo) 1 / k D_(arrow(lambda)) \( cal(N)^(⊗ k) \) . $])


]



#thmbox("引理", "25.4.1", none)[ 假设量子动态容量公式对于信道 $cal(N)$ 和任意其他信道 $cal(M)$::
#eqn("25.74",[$ D_(arrow(lambda)) \( cal(N) ⊗ cal(M) \) = D_(arrow(lambda)) \( cal(N) \) + D_(arrow(lambda)) \( cal(M) \) . $])
 是可加的。 那么信道 $cal(N)$ 的正则化量子动态容量公式等于量子动态容量公式::
#eqn("25.75",[$ D_(arrow(lambda))^("reg") \( cal(N) \) = D_(arrow(lambda)) \( cal(N) \) . $])
。 从这个意义上说，正则化公式可以“单字母化”。 ]



#proofblock[我们使用对 $n$ 的归纳法来证明该结果。对于 $n = 1$ 的基本情况是平凡的。假设该结果对 $n$ 成立：$D_(arrow(lambda)) \( cal(N)^(⊗ n) \) = n D_(arrow(lambda)) \( cal(N) \)$。那么以下一系列等式证明了归纳步骤：
#eqn("25.76",[$ D_(arrow(lambda)) \( cal(N)^(⊗ n + 1) \) = D_(arrow(lambda)) \( cal(N) ⊗ cal(N)^(⊗ n) \) = D_(arrow(lambda)) \( cal(N) \) + D_(arrow(lambda)) \( cal(N)^(⊗ n) \) = D_(arrow(lambda)) \( cal(N) \) + n D_(arrow(lambda)) \( cal(N) \) . $])
 第一个等号通过展开张量积得到。第二个关键等号来自（25.74）中的假设，设 $cal(M) = cal(N)^(⊗ n)$。最后一个等号由归纳假设得到。 ]



#thmbox("定理", "25.4.1", none)[ 量子动力容量公式的单字母化意味着 计算动态容量的最优帕累托权衡曲面 区域需要对频道的单一副本进行优化。 ]



#proofblock[我们在证明中采用了优化理论的思想（参见 Boyd 和 Vandenberghe（2004））。我们想要刻画容量区域中所有帕累托最优的点。这样的任务是帕累托权衡分析理论中一个标准的向量优化问题（参见 Boyd 和 Vandenberghe（2004）第4.7节）。

设 $arrow(w) ≡ \( w_C \, w_Q \, w_E \) ∈ bb(R)^3$ 为权重向量，$arrow(R) ≡ \( C \, Q \, E \)$ 为速率向量，$cal(E) ≡ { p_X \( x \) \, phi.alt_(A A')^x }$ 为一组集合。我们这里的主要目标是证明该计算问题可以归结为对于所有满足 $lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$ 的 $arrow(lambda)$ 值计算量子动态容量公式（25.72）。因此，我们现在可以专注于信道的单次副本，并在完成后推导出定理的陈述。我们可以将计算单副本容量区域边界的任务表述为以下优化问题：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$P^(*) \( arrow(w) \)$], [$≡ sup_(arrow(R) \, cal(E)) arrow(w) dot.op arrow(R)$], text(size: 9.2pt)[(25.77)],
  [$upright("subject → ") C + 2 Q$], [$lt.eq I \( A X \; B \)_sigma \,$], text(size: 9.2pt)[(25.78)],
  [$Q + E$], [$lt.eq I \( A chevron.r B X \)_sigma \,$], text(size: 9.2pt)[(25.79)],
  [$C + Q + E$], [$lt.eq I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma \,$], text(size: 9.2pt)[(25.80)]
)
]
，其中优化是针对所有速率向量 $arrow(R) = \( C \, Q \, E \)$ 和集合 $cal(E) = { p_X \( x \) \, phi.alt_(A A')^x }$ 进行的，并且 $sigma_(X A B)$ 是（25.11）形式的状态。

优化任务的几何解释是，我们试图找到动态容量区域的一个支撑平面，使得权重向量 $arrow(w)$ 是该平面的法向量，并且它与 $arrow(R)$ 的内积值表征平面的偏移量，从而 $P^(*) \( arrow(w) \)$ 对所有 $arrow(w) ∈ bb(R)^3$ 描述了该区域的边界。注意，最优值 $P^(*) \( arrow(w) \)$ 有时可能是无限的。例如，如果 $arrow(w) = \( - 1 \, - 1 \, - 1 \)$，那么最优速率是 $arrow(R) = \( - oo \, - oo \, - oo \)$，这对应于简单地消耗所有资源（动态容量定理并没有对同时消耗所有资源作出任何约束，而是对在消耗一些资源的同时生成某些资源作出约束）。

目前，让我们固定一个集合 $cal(E)$，并让 $P^(*) \( arrow(w) \, cal(E) \) ≡ sup_(arrow(R)) arrow(w) dot.op arrow(R)$ 满足（25.78）–（25.80）中的约束条件。然后，优化问题就变成了所谓的线性规划，因为目标函数在 $arrow(R)$ 中是线性的，而约束条件是涉及 $arrow(R)$ 的线性不等式。然后，我们可以定义如下拉格朗日函数，为（25.78）–（25.80）中的各个约束引入拉格朗日乘子 $lambda_1 \, lambda_2 \, lambda_3$: 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \)$], text(size: 9.2pt)[],
  [$$], [$≡ w_C C + w_Q Q + w_E E + lambda_1 [I \( A X \; B \)_sigma - (C + 2 Q)]$], text(size: 9.2pt)[],
  [$$], [$+ lambda_2 [I \( A chevron.r B X \)_sigma - (Q + E)]$], text(size: 9.2pt)[],
  [$$], [$+ lambda_3 [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma - (C + Q + E)]$], text(size: 9.2pt)[(25.81)],
  [$$], [$= (w_C - lambda_1 - lambda_3) C + (w_Q - 2 lambda_1 - lambda_2 - lambda_3) Q + (w_E - lambda_2 - lambda_3) E$], text(size: 9.2pt)[],
  [$$], [$+ lambda_1 I \( A X \; B \)_sigma + lambda_2 I \( A chevron.r B X \)_sigma + lambda_3 [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma] .$], text(size: 9.2pt)[(25.82)]
)
]
 拉格朗日对偶函数定义为 
#eqn("25.83",[$ g \( arrow(w) \, cal(E) \, arrow(lambda) \) ≡ sup_(arrow(R)) cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \) . $])
 通过观察可知，除非 $w_C = lambda_1 + lambda_3$、$w_Q = 2 lambda_1 + lambda_2 + lambda_3$、$w_E = lambda_2 + lambda_3$ 满足条件，否则 $g \( arrow(w) \, cal(E) \, arrow(lambda) \)$ 是无穷的，或者等价地（通过反转这些方程），除非 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lambda_1$], [$= 1 / 2 (w_Q - w_E) \,$], text(size: 9.2pt)[(25.84)],
  [$lambda_2$], [$= 1 / 2 (- 2 w_C + w_Q + w_E) \,$], text(size: 9.2pt)[(25.85)],
  [$lambda_3$], [$= 1 / 2 (2 w_C - w_Q + w_E) .$], text(size: 9.2pt)[(25.86)]
)
]
，否则 $g \( arrow(w) \, cal(E) \, arrow(lambda) \)$ 是无穷的。 因此我们看到 
#eqn("25.87",[$ g \( arrow(w) \, cal(E) \, arrow(lambda) \) = lambda_1 I \( A X \; B \)_sigma + lambda_2 I \( A chevron.r B X \)_sigma + lambda_3 [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma] $])
 如果（25.84）–（25.86）成立，否则为 $g \( arrow(w) \, cal(E) \, arrow(lambda) \) = + oo$。注意，（25.87）包含了量子动态容量公式（25.72）中的表达式。

当$lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$时，拉格朗日对偶函数给出$P^(*) \( arrow(w) \, cal(E) \)$的上界。要理解这一点，令$arrow(R)$为满足固定$cal(E)$下（25.78）–（25.80）的速率向量。然后
#eqn("25.88",[$ arrow(w) dot.op arrow(R) lt.eq cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \) lt.eq g \( arrow(w) \, cal(E) \, arrow(lambda) \) . $])
 我们可以通过对所有满足$lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$的$arrow(lambda)$取下确界，得到$P^(*) \( arrow(w) \, cal(E) \)$的最紧上界：
#eqn("25.89",[$ P^(*) \( arrow(w) \, cal(E) \) lt.eq D^(*) \( arrow(w) \, cal(E) \) ≡ inf_(lambda_1 \, lambda_2 \, lambda_3 gt.eq 0) g \( arrow(w) \, cal(E) \, arrow(lambda) \) . $])
 右侧的优化问题被称为_对偶优化问题_，不等式$P^(*) \( arrow(w) \, cal(E) \) lt.eq D^(*) \( arrow(w) \, cal(E) \)$被称为_弱对偶性_，它总是成立的。令
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lambda_1^(*)$], [$= 1 / 2 (w_Q - w_E) \,$], text(size: 9.2pt)[(25.90)],
  [$lambda_2^(*)$], [$= 1 / 2 (- 2 w_C + w_Q + w_E) \,$], text(size: 9.2pt)[(25.91)],
  [$lambda_3^(*)$], [$= 1 / 2 (2 w_C - w_Q + w_E) .$], text(size: 9.2pt)[(25.92)]
)
]
 然后通过观察，可以发现
#eqn("25.93",[$ D^(*) \( arrow(w) \, cal(E) \) = lambda_1^(*) I \( A X \; B \)_sigma + lambda_2^(*) I \( A chevron.r B X \)_sigma + lambda_3^(*) [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma] $])
 如果$lambda_1^(*) \, lambda_2^(*) \, lambda_3^(*) gt.eq 0$，否则等于$+ oo$。

在计算对偶最优值 $D^(*) \( arrow(w) \, cal(E) \)$ 时，我们首先相对于速率向量 $arrow(R)$ 最大化拉格朗日函数 $cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \)$，然后相对于拉格朗日乘子 $arrow(lambda)$ 最小化，即 
#eqn("25.94",[$ D^(*) \( arrow(w) \, cal(E) \) = inf_(lambda_1 \, lambda_2 \, lambda_3 gt.eq 0) sup_(arrow(R)) cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \) . $])
。如果我们反过来进行优化，会发生什么？通过观察，可以考虑 
#eqn("25.95",[$ inf_(lambda_1 \, lambda_2 \, lambda_3 gt.eq 0) cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \) = {arrow(w) dot.op arrow(R) & upright("if （25.78）–（25.80） hold")\
- oo & upright("else") . $])
。因此，我们得到 
#eqn("25.96",[$ sup_(arrow(R)) inf_(lambda_1 \, lambda_2 \, lambda_3 gt.eq 0) cal(L) \( arrow(w) \, arrow(R) \, cal(E) \, arrow(lambda) \) = P^(*) \( arrow(w) \, cal(E) \) . $])
。_强对偶性_ 的陈述是 $P^(*) \( arrow(w) \, cal(E) \) = D^(*) \( arrow(w) \, cal(E) \)$，从上述可以看出，这相当于最小值和最大值的交换。强对偶性对任何线性规划都成立，Boyd 和 Vandenberghe（2004，练习 5.23）指出，只要至少原问题或对偶问题是可行的。对于我们的原问题，这意味着应该存在一个值 $arrow(R)$ 满足（25.78）–（25.80）中的约束。由于这种情况总是存在，我们 可以得出结论，强对偶性成立：
#eqn("25.97",[$ P^(*) \( arrow(w) \, cal(E) \) = D^(*) \( arrow(w) \, cal(E) \) \, $])
，这反过来意味着（25.77）中的最优值 $P^(*) \( arrow(w) \)$ 可以重写为 
#eqn("25.98",[$ P^(*) \( arrow(w) \) = sup_(cal(E)) P^(*) \( arrow(w) \, cal(E) \) = sup_(cal(E)) D^(*) \( arrow(w) \, cal(E) \) . $])
。通过与（25.93）结合，我们看到，如果 $lambda_1^(*) \, lambda_2^(*) \, lambda_3^(*) gt.eq 0$，最优原问题值为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$P^(*) \( arrow(w) \)$], [$= sup_(cal(E)) D^(*) \( arrow(w) \, cal(E) \)$], text(size: 9.2pt)[(25.99)],
  [$$], [$= sup_(cal(E)) lambda_1^(*) I \( A X \; B \)_sigma + lambda_2^(*) I \( A chevron.r B X \)_sigma + lambda_3^(*) [I \( X \; B \)_sigma + I \( A chevron.r B X \)_sigma] \,$], text(size: 9.2pt)[(25.100)]
)
]
，否则等于 $+ oo$，其中 $lambda_1^(*) \, lambda_2^(*) \, lambda_3^(*)$ 在（25.90）–（25.92）中定义。因此，现在很清楚，（25.72）中的量子动态容量公式在计算量子动态容量区域中起着重要作用。如果它是可加的，那么计算帕累托最优权衡面就只需要对单一信道副本进行优化。]


子小节{量子动力容量公式的特殊情况}

我们现在展示量子信道的几种容量公式是如何成为量子动态容量公式的特例的，包括：纠缠辅助经典容量（定理 21.3.1）、量子容量公式（定理 24.3.1）以及经典容量公式（定理 20.3.1）。

我们首先给出这些特殊情况的几何解释，然后再进行证明。回想一下，动态容量区域可以简单地理解为沿着纠缠辅助经典通信和量子通信的权衡曲线平移三面单位资源容量区域（参见图 25.4，显示去相干信道的区域示例）。在（25.77）中的任意特定权重向量 $(w_C \, w_Q \, w_E)$ 都会给出一组平行平面，这些平面切割 $(C \, Q \, E)$ 空间，而标量优化任务的目标是找到其中一个作为支撑平面的平面，它与动态容量区域权衡曲面上的一个点（或一组点）相交。我们考虑三种特殊的平面：


#listblock((
li([1.], [第一个对应于包含超密集向量的平面 编码与瞬移。该平面的法向量为$\( 1 \, 2 \, 0 \)$，且 假设我们在（25.77）中将权重向量设为 这个向量。然后优化程序会找到 一种权衡曲面，使得具有该法向量的平面是一个支撑 该区域的平面。优化程序会将约束条件单独选出 （25.78），以及通过检查 （25.90）–（25.92）, 这等价于将$arrow(lambda)^(*) = \( 1 \, 0 \, 0 \)$设为量子 动态容量公式（25.100）。我们下图显示 使得优化程序等价于寻找 纠缠辅助容量（定理 21.3.1），即 量子动力容量公式成为纠缠辅助公式 容量公式。]),
li([2.], [下一个平面包含传送和纠缠的矢量 分布。该平面的正向向量为$(0 \, 1 \, 1)$。 将（25.77）中的权重向量设置为该向量 使优化程序将约束单独标出 （25.79），以及通过检查 （25.90）–（25.92）, 这等价于在量子中设置 $arrow(lambda)^(*) = \( 0 \, 1 \, 0 \)$ 动态容量公式（25.100）。我们下图显示 也就是说，优化程序就等价于找到量子 容量（定理 24.3.1），即 量子动力容量公式成为量子容量的 LSD 公式。]),
li([3.], [第三个平面包含超密集编码向量和 纠缠分布。该平面的正向向量为$(1 \, 1 \, 1)$。将权重向量设为 （25.77） 此向量使优化程序将约束单独标出 （25.80），并通过检查 （25.90）–（25.92）, 这等价于将$arrow(lambda)^(*) = \( 0 \, 0 \, 1 \)$设为量子空间 动态容量公式（25.100）。我们下图显示 即优化过程等价于求得经典容量 （定理 20.3.1），即量子动力学容量 公式成为经典容量的HSW公式。]),
))



#thmbox("推论", "25.4.1", none)[ 当 $lambda_1 = 1$、$lambda_2 = 0$ 和 $lambda_3 = 0$:
#eqn("25.101",[$ max_(sigma_(X A A')) I \( A X \; B \)_sigma = max_(phi.alt_(A A')) I \( A \; B \)_rho \, $])
 时，量子动态容量公式等于纠缠辅助经典容量公式，其中 $sigma_(X A A') ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| phi.alt^x chevron.r chevron.l phi.alt^x \|_(A A')$、$sigma_(X A B) ≡ cal(N)_(A' arrow.r B) \( sigma_(X A A') \)$ 和 $rho_(A B) ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$。 ]



#proofblock[不等式 $max_sigma I \( A X \; B \)_sigma gt.eq max_(phi.alt_(A A')) I \( A \; B \)_rho$ 成立，因为状态 $sigma_(X A A')$ 具有 （25.11） 中的形式，而且我们总可以选择 $p_X \( x \) = delta_(x \, x_0)$ 和 $phi.alt_(A A')^(x_0)$ 为最大化 $I \( A \; B \)$ 的状态。

我们现在展示另一个不等式 $max_sigma I \( A X \; B \)_sigma lt.eq max_(phi.alt_(A A')) I \( A \; B \)_rho$。考虑以下状态对 $sigma_(X A A')$ 进行纯化：
#eqn("25.102",[$ \| phi chevron.r_(X R A A') ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_R \| phi.alt^x chevron.r_(A A') . $])
。然后通过量子数据处理，我们得到 
#eqn("25.103",[$ I \( A X \; B \)_sigma lt.eq I \( R A X \; B \)_(cal(N) \( phi \)) lt.eq max_(phi.alt_(A A')) I \( A \; B \)_rho \, $])
，其中第二个不等式成立是因为系统 $R A X$ 的 $phi_(X R A A')$ 对 $A'$ 进行了纯化，并且右边的公式涉及对所有此类纯化的优化。 ]



#thmbox("推论", "25.4.2", none)[ 量子动态容量公式等于LSD量子容量公式，当 $lambda_1 = 0$、$lambda_2 = 1$ 和 $lambda_3 = 0$:
#eqn("25.104",[$ max_sigma I \( A chevron.r B X \) = max_(phi.alt_(A A')) I \( A chevron.r B \) . $])


{cocourse}


#proofblock[不等式 $max_sigma I \( A chevron.r B X \) gt.eq max_(phi.alt_(A A')) I \( A chevron.r B \)$ 成立，因为状态 $sigma$ 的形式符合（25.11），并且我们总是可以选择 $p_X \( x \) = delta_(x \, x_0)$ 和 $phi.alt_(A A')^(x_0)$ 为能够使 $I \( A chevron.r B \)$ 最大的状态。不等式 $max_sigma I \( A chevron.r B X \) lt.eq max_(phi.alt_(A A')) I \( A chevron.r B \)$ 成立，因为 $I \( A chevron.r B X \) = ∑_x p_X \( x \) I \( A chevron.r B \)_(cal(N) \( phi.alt_x \))$ 和最大值永远不会小于平均值。 ]



#thmbox("推论", "25.4.3", none)[ 当 $lambda_1 = 0$、$lambda_2 = 0$ 和 $lambda_3 = 1$:
#eqn("25.105",[$ max_sigma [I \( A chevron.r B X \)_sigma + I \( X \; B \)_sigma] = max_({p_X \( x \) \, psi_x}) I \( X \; B \) . $])
 时，量子动态容量公式等于 HSW 经典容量公式

{cocourse}


#proofblock[不等式 $max_sigma I \( A chevron.r B X \)_sigma + I \( X \; B \)_sigma gt.eq max_({p_X \( x \) \, psi_x}) I \( X \; B \)$ 可以通过选择 $sigma$ 为最大化 $I \( X \; B \)$ 的纯态系综，并注意到对于纯态系综 $I \( A chevron.r B X \)_sigma$ 为零而得到。我们现在证明不等式 $max_sigma I \( A chevron.r B X \)_sigma + I \( X \; B \)_sigma lt.eq max_({p_X \( x \) \, psi_x}) I \( X \; B \)$。考虑通过对状态 $sigma_(X A B E)$ 的 $A$ 系统进行完整投影测量得到的状态 $omega_(X Y B E)$。然后
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B X \)_sigma + I \( X \; B \)_sigma$], [$= H \( B \)_sigma - H \( E \| X \)_sigma$], text(size: 9.2pt)[(25.106)],
  [$$], [$= H \( B \)_omega - H \( E \| X \)_omega$], text(size: 9.2pt)[(25.107)],
  [$$], [$lt.eq H \( B \)_omega - H \( E \| X Y \)_omega$], text(size: 9.2pt)[(25.108)],
  [$$], [$= H \( B \)_omega - H \( B \| X Y \)_omega$], text(size: 9.2pt)[(25.109)],
  [$$], [$= I \( X Y \; B \)_omega$], text(size: 9.2pt)[(25.110)],
  [$$], [$lt.eq max_({p_X \( x \) \, psi_x}) I \( X \; B \) .$], text(size: 9.2pt)[(25.111)]
)
]
。第一个等号通过展开条件相干信息和 Holevo 信息得到。第二个等号是因为被测量的 $A$ 系统不涉及熵。第一个不等号是因为条件不会增加熵。第三个等号是因为在条件于 $X$ 和 $Y$ 时，状态 $omega$ 为纯态。第四个等号由定义得到，而最后一个不等号显而易见。 结束证明



=== 25.5　频道示例



在最后这一部分，我们证明了一大类被称为哈达玛（Hadamard）信道的信道（见第 5.2.3.2 节）具有单字母动态容量区域。我们通过分析这类信道的量子动态容量公式来证明这个结果。退相干信道是哈达玛信道的一个特殊情况，因此我们可以计算其动态容量区域。我们还展示了量子擦除信道也具有单字母动态容量区域，并且在此过程中，我们看到时间共享是该信道的最优编码策略。最后，我们概述了纯损耗玻色信道的动态容量区域，这是一种很好的自由空间通信或光纤损耗模型。然而，我们只陈述主要结果，而不涉及过多细节。 对于这个通道（这样做需要量子光学理论和无限维希尔伯特空间的知识，这超出了本书的范围）。对于这个通道的结论是，权衡编码相比时间共享可以带来显著的增益。



==== 25.5.1　Quantum Hadamard Channels



下面我们#idxterm("哈达玛通道")显示，如果量子信道是哈达玛信道，则（25.6）中的正则化不是必需的。这个结果成立是因为哈达玛信道具有特殊结构（见第 5.2.3.2 节）。


#thmbox("定理", "25.5.1", none)[ 量子Hadamard信道 $cal(N)_("H")$ 的动态容量区域 $cal(C)_("CQE") \( cal(N)_("H") \)$ 等于其单信封区域 $cal(C)_("CQE")^(\( 1 \)) \( cal(N)_("H") \)$。 ]


上述定理的证明分为两个部分：1）下面的引理指出，当其中一个通道是哈达玛（Hadamard）通道时，量子动态容量公式是可加的；2）引理 25.4.1 中的归纳论证建立了单信封化（single-letterization）。


#thmbox("引理", "25.5.1", none)[ 对于一个 Hadamard 通道 $cal(N)_H$、任意其他通道 $cal(N)$，以及所有 $arrow(lambda)$，如果 $lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$:
#eqn("25.112",[$ D_(arrow(lambda)) \( cal(N)_H ⊗ cal(N) \) = D_(arrow(lambda)) \( cal(N)_H \) + D_(arrow(lambda)) \( cal(N) \) . $])
，以下加法关系成立

]



#proofblock[我们首先注意到，对于任意两个信道，不等式 $D_(arrow(lambda)) \( cal(N)_H ⊗ cal(N) \) gt.eq D_(arrow(lambda)) \( cal(N)_H \) + D_(arrow(lambda)) \( cal(N) \)$ 都成立，只需在最大化中选择状态 $sigma$ 为单独最大化 $D_(arrow(lambda)) \( cal(N)_H \)$ 和 $D_(arrow(lambda)) \( cal(N) \)$ 的状态的张量积。

所以我们证明了当第一个通道是哈达玛通道时，非平凡不等式$D_(arrow(lambda)) \( cal(N)_H ⊗ cal(N) \) lt.eq D_(arrow(lambda)) \( cal(N)_H \) + D_(arrow(lambda)) \( cal(N) \)$成立。由于第一个通道是哈达玛通道，它是#idxterm("可降解信道")可退化的，并且它的退化通道有一个特定的结构：存在通道$cal(D)_(B_1 arrow.r Y)^1$和$cal(D)_(Y arrow.r E_1)^2$，其中$Y$是一个经典寄存器，使得退化通道是$cal(D)_(Y arrow.r E_1)^2 compose cal(D)_(B_1 arrow.r Y)^1$。假设我们考虑输入到张量积通道的状态是
#eqn("25.113",[$ rho_(X A A'_1 A'_2) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ phi.alt_(A A'_1 A'_2)^x \, $])
，并且这个状态是使$D_(arrow(lambda)) \( cal(N)_H ⊗ cal(N) \)$达到最大值的状态。假设第一个通道的输出是
#eqn("25.114",[$ theta_(X A B_1 E_1 A'_2) ≡ cal(U)_(A'_1 arrow.r B_1 E_1)^(cal(N)_H) \( rho_(X A A'_1 A'_2) \) \, $])
，第二个通道的输出是
#eqn("25.115",[$ omega_(X A B_1 E_1 B_2 E_2) ≡ cal(U)_(A'_2 arrow.r B_2 E_2)^(cal(N)) \( theta_(X A B_1 E_1 A'_2) \) . $])
。最后，我们定义以下状态作为将退化通道的第一部分（一次完整的投影测量）作用于$omega$的结果：
#eqn("25.116",[$ sigma_(X Y A E_1 B_2 E_2) ≡ cal(D)_(B_1 arrow.r Y)^1 \( omega_(X A B_1 E_1 B_2 E_2) \) . $])
。特别地，当系统$A E_1 B_2 E_2$上的状态$sigma$是纯态时 以$X$和$Y$为条件。然后，下面的不等式链成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$D_(arrow(lambda)) (cal(N)_H ⊗ cal(N))$], text(size: 9.2pt)[],
  [$$], [$= lambda_1 I \( A X \; B_1 B_2 \)_omega + lambda_2 I \( A chevron.r B_1 B_2 X \)_omega + lambda_3 [I \( X \; B_1 B_2 \)_omega + I \( A chevron.r B_1 B_2 X \)_omega]$], text(size: 9.2pt)[(25.117)],
  [$$], [$= lambda_1 H \( B_1 B_2 E_1 E_2 \| X \)_omega + lambda_2 H \( B_1 B_2 \| X \)_omega + (lambda_1 + lambda_3) H \( B_1 B_2 \)_omega$], text(size: 9.2pt)[],
  [$$], [$#h(2em) - (lambda_1 + lambda_2 + lambda_3) H \( E_1 E_2 \| X \)_omega$], text(size: 9.2pt)[(25.118)],
  [$$], [$= lambda_1 H \( B_1 E_1 \| X \)_omega + lambda_2 H \( B_1 \| X \)_omega + (lambda_1 + lambda_3) H \( B_1 \)_omega$], text(size: 9.2pt)[],
  [$$], [$#h(2em) - (lambda_1 + lambda_2 + lambda_3) H \( E_1 \| X \)_omega + lambda_1 H \( B_2 E_2 \| B_1 E_1 X \)_omega + lambda_2 H \( B_2 \| B_1 X \)_omega$], text(size: 9.2pt)[],
  [$$], [$#h(2em) + (lambda_1 + lambda_3) H \( B_2 \| B_1 \)_omega - (lambda_1 + lambda_2 + lambda_3) H \( E_2 \| E_1 X \)_omega$], text(size: 9.2pt)[(25.119)],
  [$$], [$lt.eq lambda_1 H \( B_1 E_1 \| X \)_theta + lambda_2 H \( B_1 \| X \)_theta + (lambda_1 + lambda_3) H \( B_1 \)_theta$], text(size: 9.2pt)[],
  [$$], [$#h(2em) - (lambda_1 + lambda_2 + lambda_3) H \( E_1 \| X \)_theta + lambda_1 H \( B_2 E_2 \| Y X \)_sigma + lambda_2 H \( B_2 \| Y X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$#h(2em) + (lambda_1 + lambda_3) H \( B_2 \)_sigma - (lambda_1 + lambda_2 + lambda_3) H \( E_2 \| Y X \)_sigma$], text(size: 9.2pt)[(25.120)],
  [$$], [$= lambda_1 I \( A A'_2 X \; B_1 \)_theta + lambda_2 I \( A A'_2 chevron.r B_1 X \)_theta + lambda_3 [I \( X \; B_1 \)_theta + I \( A A'_2 chevron.r B_1 X \)_theta]$], text(size: 9.2pt)[],
  [$$], [$#h(2em) + lambda_1 I \( A E_1 Y X \; B_2 \)_sigma + lambda_2 I \( A E_1 chevron.r B_2 Y X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$#h(2em) + lambda_3 [I \( Y X \; B_2 \)_sigma + I \( A E_1 chevron.r B_2 Y X \)_sigma]$], text(size: 9.2pt)[(25.121)],
  [$$], [$lt.eq D_(arrow(lambda)) (cal(N)_H) + D_(arrow(lambda)) \( cal(N) \) .$], text(size: 9.2pt)[(25.122)]
)
]
 第一个等号是通过在状态$rho$上评估量子动态容量公式$D_(arrow(lambda)) (cal(N)_H ⊗ cal(N))$得到的。接下来的两个等号是通过重新排列熵并且因为系统$A B_1 E_1 B_2 E_2$上的状态$omega$在以$X$为条件时是纯态而得到的。中间的不等式是关键的，它源于通道的Hadamard结构：我们利用条件熵关于量子通道的单调性，因此
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( B_2 \| B_1 X \)_omega$], [$lt.eq H \( B_2 \| Y X \)_sigma \,$], text(size: 9.2pt)[(25.123)],
  [$H \( B_2 E_2 \| B_1 E_1 X \)_omega$], [$lt.eq H \( B_2 E_2 \| Y X \)_sigma \,$], text(size: 9.2pt)[(25.124)],
  [$H \( E_2 \| Y X \)_sigma$], [$lt.eq H \( E_2 \| E_1 X \)_omega \,$], text(size: 9.2pt)[(25.125)],
  [$H \( B_2 \| B_1 \)_omega$], [$lt.eq H \( B_2 \)_omega .$], text(size: 9.2pt)[(25.126)]
)
]
 接下来的等号是通过重新排列熵得到的，而最后的不等式是因为$theta$是第一个通道形式（25.11）的状态，而$sigma$是第二个通道形式（25.11）的状态。]




==== 25.5.2　去相位通道



下面的定理表明，当有噪量子信道是一个量子比特去相干信道时，完整的动态容量区域具有特别简单的形式，其中#idxterm("相位消相干信道")$overline(Delta)_p$
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(Delta)_p \( rho \)$], [$≡ \( 1 - p \) rho + p overline(Delta) \( rho \) \,$], text(size: 9.2pt)[(25.127)],
  [$overline(Delta) \( rho \)$], [$≡ chevron.l 0 \| rho \| 0 chevron.r \| 0 chevron.r chevron.l 0 \| + chevron.l 1 \| rho \| 1 chevron.r \| 1 chevron.r chevron.l 1 \| \,$], text(size: 9.2pt)[(25.128)]
)
]
和$p ∈ [0 \, 1]$。图25.3绘制了去相干通道的容量区域，其中去相干参数为$p = 0.2$。图25.4绘制了完整区域的特殊二维情况，对于不同的去相干参数值$p$。图中显示，权衡编码仅略微优于时间共享。
#fig("25.3", [一个关于具有退相干参数 $p = 0.2$ 的量子比特退相干通道的动态容量区域的图。该图显示 CEF 权衡曲线（来自推论 22.5.2 的协议）位于动态容量区域的边界上。区域的其余部分只是 CEF 点和单位协议——量子传输（TP）、超密编码（SD）和纠缠分发（ED）的组合。])[#image("/figures/F13116.png", width: 80%)]

#fig("25.4", [(a) CQ 取舍曲线和 (b) CE 取舍曲线的绘图，针对 $p$-去相干量子比特信道，针对 $p = 0$、$0.1$、$0.2$、…、$0.9$、$1$。$p = 0$ 的取舍曲线对应于无噪声量子比特信道，是每个图中最右边的取舍曲线。$p = 1$ 的取舍曲线对应于经典信道的取舍曲线，是每个图中最左边的取舍曲线。这两个极端之间的每条取舍曲线都优于时间分配策略，但这两个极端本身并不优于时间分配。])[#image("/figures/F13117.png", width: 90%)]



#thmbox("定理", "25.5.2", none)[ 具有去相干参数 $p ∈ \[ 0 \, 1 \]$ 的去相干信道的动态容量区域 $cal(C)_("CQE") \( overline(Delta)_p \)$ 是所有 $C$、$Q$ 和 $E$ 的集合，使得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + 2 Q$], [$lt.eq 1 + h_2 \( nu \) - h_2 \( gamma \( nu \, p \) \) \,$], text(size: 9.2pt)[(25.129)],
  [$Q + E$], [$lt.eq h_2 \( nu \) - h_2 \( gamma \( nu \, p \) \) \,$], text(size: 9.2pt)[(25.130)],
  [$C + Q + E$], [$lt.eq 1 - h_2 \( gamma \( nu \, p \) \) \,$], text(size: 9.2pt)[(25.131)]
)
]
 其中 $nu ∈ [0 \, 1 \/ 2]$、$h_2$ 是二元熵函数，并且 
#eqn("25.132",[$ gamma \( nu \, p \) ≡ 1 / 2 + 1 / 2 sqrt(1 - 16 dot.op p / 2 (1 - p / 2) nu \( 1 - nu \)) . $])


]



#proofblock[去相干通道是哈达玛通道，因此该区域可以用单信道表示，并且只需简化在单个通道副本上计算的量子动态容量公式。我们随后注意到，只需考虑一组纯态，其在$A'$上的约简在去相干基中是对角的（参见以下练习）。


#exer("25.5.1")[ 证明下列性质对于广义消相干通道$cal(N)_D$、其互补通道$cal(N)_D^c$、完全消相干通道$overline(Delta)$以及所有输入状态$rho$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(N)_D \( overline(Delta) \( rho \) \)$], [$= overline(Delta) \( cal(N)_D \( rho \) \) \,$], text(size: 9.2pt)[(25.133)],
  [$cal(N)_D^c \( overline(Delta) \( rho \) \)$], [$= cal(N)_D^c \( rho \) .$], text(size: 9.2pt)[(25.134)]
)
]
都成立。 推论得到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( rho \)$], [$lt.eq H \( overline(Delta) \( rho \) \) \,$], text(size: 9.2pt)[(25.135)],
  [$H \( cal(N)_D \( rho \) \)$], [$lt.eq H \( overline(Delta) \( cal(N)_D \( rho \) \) \) = H \( cal(N)_D \( overline(Delta) \( rho \) \) \) \,$], text(size: 9.2pt)[(25.136)],
  [$H \( cal(N)_D^c \( rho \) \)$], [$= H \( cal(N)_D^c \( overline(Delta) \( rho \) \) \) \,$], text(size: 9.2pt)[(25.137)]
)
]
， 因此只需考虑消相干通道的对角输入状态。 ]


接下来我们证明，对于刻画该区域的边界点，考虑以下形式的集合是充分的：
#eqn("25.138",[$ 1 / 2 \| 0 chevron.r chevron.l 0 \|_X ⊗ psi_(A A')^0 + 1 / 2 \| 1 chevron.r chevron.l 1 \|_X ⊗ psi_(A A')^1 \, $])
 其中 $psi_(A A')^0$ 和 $psi_(A A')^1$ 是纯态，定义如下对于 $nu ∈ [0 \, 1 \/ 2]$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"_A {psi_(A A')^0}$], [$= nu \| 0 chevron.r chevron.l 0 \|_(A') + (1 - nu) \| 1 chevron.r chevron.l 1 \|_(A') \,$], text(size: 9.2pt)[(25.139)],
  [$"Tr"_A {psi_(A A')^1}$], [$= (1 - nu) \| 0 chevron.r chevron.l 0 \|_(A') + nu \| 1 chevron.r chevron.l 1 \|_(A') .$], text(size: 9.2pt)[(25.140)]
)
]
 我们现在证明上述命题。我们不失一般性地假设退相干基为计算基。考虑一个经典-量子态，它有有限数量 $N$ 的条件密度算符 $phi.alt_(A A')^x$，其约化到 $A'$ 为对角形式：
#eqn("25.141",[$ rho_(X A A') ≡ ∑_(x = 0)^(N - 1) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ phi.alt_(A A')^x . $])
 我们可以通过对原始条件密度算符进行“比特翻转”，形成一个条件密度算符数量加倍的新经典-量子态：
#eqn("25.142",[$ sigma_(X A A') ≡ 1 / 2 ∑_(x = 0)^(N - 1) p_X \( x \) (\| x chevron.r chevron.l x \|_X ⊗ phi.alt_(A A')^x + \| x + N chevron.r chevron.l x + N \|_X ⊗ X_(A') phi.alt_(A A')^x X_(A')) \, $])
 其中 $X$ 是 $sigma_X$ “比特翻转”泡利算符。考虑以下对所有 $lambda_1 \, lambda_2 \, lambda_3 gt.eq 0$ 成立的不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lambda_1 I \( A X \; B \)_rho + lambda_2 I \( A chevron.r B X \)_rho + lambda_3 [I \( X \; B \)_rho + I \( A chevron.r B X \)_rho]$], text(size: 9.2pt)[],
  [$$], [$= lambda_1 H \( A \| X \)_rho + (lambda_1 + lambda_3) H \( B \)_rho + lambda_2 H \( B \| X \)_rho - (lambda_1 + lambda_2 + lambda_3) H \( E \| X \)_rho$], text(size: 9.2pt)[(25.143)],
  [$$], [$lt.eq (lambda_1 + lambda_3) H \( B \)_sigma + lambda_1 H \( A \| X \)_sigma + lambda_2 H \( B \| X \)_sigma - (lambda_1 + lambda_2 + lambda_3) H \( E \| X \)_sigma$], text(size: 9.2pt)[(25.144)],
  [$$], [$= (lambda_1 + lambda_3) + lambda_1 H \( A \| X \)_sigma + lambda_2 H \( B \| X \)_sigma - (lambda_1 + lambda_2 + lambda_3) H \( E \| X \)_sigma$], text(size: 9.2pt)[(25.145)],
  [$$], [$= (lambda_1 + lambda_3) + ∑_x p_X \( x \) [lambda_1 H \( A \)_(phi.alt_x) + lambda_2 H \( B \)_(phi.alt_x) - (lambda_1 + lambda_2 + lambda_3) H \( E \)_(phi.alt_x)]$], text(size: 9.2pt)[(25.146)],
  [$$], [$lt.eq (lambda_1 + lambda_3) + max_x [lambda_1 H \( A \)_(phi.alt_x) + lambda_2 H \( B \)_(phi.alt_x) - (lambda_1 + lambda_2 + lambda_3) H \( E \)_(phi.alt_x)]$], text(size: 9.2pt)[(25.147)],
  [$$], [$= (lambda_1 + lambda_3) + lambda_1 H \( A \)_(phi.alt_(*)^x) + lambda_2 H \( B \)_(phi.alt_(*)^x) - (lambda_1 + lambda_2 + lambda_3) H \( E \)_(phi.alt_(*)^x) .$], text(size: 9.2pt)[(25.148)]
)
]
 第一个等式遵循标准的熵操作。第二个等式成立是因为条件熵 $H \( B \| X \)$ 在与信道对易的输入态上的位翻转酉变换下是不变的：$H \( B \)_(X rho_B^x X) = H \( B \)_(rho_B^x)$。此外，对输入态进行位翻转不会改变去相干信道的互补信道输出的特征值：
#eqn("25.149",[$ H \( E \)_(cal(N)^c \( X rho_(A')^x X \)) = H \( E \)_(cal(N)^c \( rho_(A')^x \)) . $])
。第一个不等式成立是因为熵是凹的，即局部态 $sigma_B$ 是 $rho_B$ 的混合版本。第三个等式成立因为 
#eqn("25.150",[$ H \( B \)_(sigma_B) = H (∑_x 1 / 2 p_X \( x \) \( rho_B^x + X rho_B^x X \)) = H (1 / 2 ∑_x p_X \( x \) I) = 1 . $])
。第四个等式成立因为系统 $X$ 是经典的。第二个不等式成立是因为随机变量的一个实现的最大值不低于其期望值。最终的等式仅仅通过将 $phi.alt_(*)^x$ 定义为条件密度算符而得到。 系统 $A$、$B$ 和 $E$ 是通过发送一个状态通过信道而产生的，该状态约化到 $A'$ 的形式为 $nu \| 0 chevron.r chevron.l 0 \|_(A') + (1 - nu) \| 1 chevron.r chevron.l 1 \|_(A')$。因此，（25.138）中的一类集合足以达到该区域边界上的一个点。在上述形式的状态上评估 定理 25.2.1 中的熵量后，就得出了 定理 25.5.2 中的区域表达式。]




==== 25.5.3　量子抹除通道



我们还可以获得量子擦除信道的量子动态容量区域的一个简单描述，适用于 $epsilon ∈ [0 \, 1 \/ 2]$。回顾一下，擦除信道定义如下：
#eqn("25.151",[$ cal(N)^epsilon \( rho \) = (1 - epsilon) rho + epsilon \| e chevron.r chevron.l e \| \, $])
 其中 $rho$ 是一个 $d$ 维的输入态，$\| e chevron.r$ 是与所有输入正交的擦除标志态（因此输出空间的维度为 $d + 1$），$epsilon ∈ [0 \, 1]$ 是擦除概率。 定理 25.5.3 描述了这种信道的量子动态容量区域，并确定时间分配是一种最优策略。图 25.5 绘制了一个具有 $epsilon = 1 \/ 4$ 的量子比特擦除信道区域的示例。
#fig("25.5", [（量子比特）量子擦除信道的量子动态容量区域，带有 $epsilon = 1 \/ 4$。图表显示时间共享是最优的。])[#image("/figures/F13118.png", width: 90%)]



#thmbox("定理", "25.5.3", none)[ 设 $cal(N)^epsilon$ 为量子擦除信道，且 $epsilon ∈ [0 \, 1 \/ 2]$。那么量子动态容量区域 $cal(C)_("CQE") \( cal(N)^epsilon \)$ 等于通过改变 $lambda ∈ [0 \, 1]$ 所得到的下列区域的并集：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + 2 Q$], [$lt.eq (1 - epsilon) (1 + lambda) log d \,$], text(size: 9.2pt)[],
  [$Q + E$], [$lt.eq (1 - 2 epsilon) lambda log d \,$], text(size: 9.2pt)[],
  [$C + Q + E$], [$lt.eq (1 - epsilon - epsilon lambda) log d .$], text(size: 9.2pt)[]
)
]
 该区域对于 $epsilon ∈ \( 1 \/ 2 \, 1 \]$ 是可实现的。 ]



#proofblock[我们需要证明上述区域是可实现的，并且正则化量子动态容量公式也可以简化为该区域。对于可实现性部分，我们选择一个特定的集合，并使用它来证明上述速率区域是可实现的。设 $\| phi.alt chevron.r_(A A') ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_A \| x chevron.r_(A')$，其中 ${ \| x chevron.r_A }$ 和 ${ \| x chevron.r_(A') }$ 分别是系统 $A$ 和 $A'$ 的标准计算基。观察到 $H \( p_X \) = H \( A \)_phi.alt$。我们将输入集合取为 ${ 1 \/ d \, X \( x \)_(A') \| phi.alt chevron.r_(A A') }$，其中 $X \( x \)_(A')$ 是海森堡–韦伊尔（Heisenberg–Weyl）移位算符。该集合具有这样的性质，即系统 $A'$ 上的期望密度算符是最大混合态 $pi_(A')$。用于评价 定理 25.2.1 中速率的经典–量子状态如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X A B)$], [$≡ ∑_x 1 / d \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B)^epsilon \[ X \( x \)_(A') \| phi.alt chevron.r chevron.l phi.alt \|_(A A') X^dagger \( x \)_(A') \]$], text(size: 9.2pt)[(25.152)],
  [$$], [$= (1 - epsilon) rho_(X A A')^0 + epsilon rho_(X A B)^1 \,$], text(size: 9.2pt)[(25.153)]
)
]
，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X A A')^0$], [$≡ ∑_x 1 / d \| x chevron.r chevron.l x \|_X ⊗ X \( x \)_(A') \| phi.alt chevron.r chevron.l phi.alt \|_(A A') X^dagger \( x \)_(A') \,$], text(size: 9.2pt)[(25.154)],
  [$rho_(X A B)^1$], [$≡ ∑_x 1 / d \| x chevron.r chevron.l x \|_X ⊗ phi.alt_A ⊗ \| e chevron.r chevron.l e \|_B .$], text(size: 9.2pt)[(25.155)]
)
]
。然后，根据 定理 25.2.1，我们看到只需 计算以下三个信息量：$I \( A X \; B \)_rho$、$I \( A chevron.r B X \)_rho$和$I \( X \; B \)_rho$。考虑到我们可以在$B$系统上执行以下等距变换而不影响任何信息量：
#eqn("25.156",[$ [\| 0 chevron.r chevron.l 0 \| + dots.h + \| d - 1 chevron.r chevron.l d - 1 \|] ⊗ \| 0 chevron.r_Y + \| e chevron.r chevron.l e \| ⊗ \| 1 chevron.r_Y . $])
 令$omega_(X A B Y)$表示由此得到的状态：
#eqn("25.157",[$ omega_(X A B Y) ≡ (1 - epsilon) rho_(X A A')^0 ⊗ \| 0 chevron.r chevron.l 0 \|_Y + epsilon rho_(X A B)^1 ⊗ \| 1 chevron.r chevron.l 1 \|_Y . $])
 然后，观察$omega_(X A Y) = pi_X ⊗ phi.alt_A ⊗ [(1 - epsilon) \| 0 chevron.r chevron.l 0 \|_Y + epsilon \| 1 chevron.r chevron.l 1 \|_Y]$，我们发现
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A X \; B \)_rho$], [$= I \( A X \; B Y \)_omega = I \( A X \; B \| Y \)_omega \,$], text(size: 9.2pt)[(25.158)],
  [$I \( A chevron.r B X \)_rho$], [$= I \( A chevron.r B X Y \)_omega = I \( A chevron.r B X \| Y \)_omega \,$], text(size: 9.2pt)[(25.159)],
  [$I \( X \; B \)_rho$], [$= I \( X \; B Y \)_omega = I \( X \; B \| Y \)_omega .$], text(size: 9.2pt)[(25.160)]
)
]
 现在我们依次评估每一个：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A X \; B \| Y \)_omega$], [$= (1 - epsilon) I \( A X \; A' \)_(rho^0) + epsilon I \( A X \; B \)_(rho^1)$], text(size: 9.2pt)[],
  [$$], [$= (1 - epsilon) (log d + H \( p_X \)) \,$], text(size: 9.2pt)[(25.161)],
  [$I \( A chevron.r B X \| Y \)_omega$], [$= (1 - epsilon) I \( A chevron.r A' X \)_(rho^0) + epsilon I \( A chevron.r B X \)_(rho^1)$], text(size: 9.2pt)[],
  [$$], [$= (1 - epsilon) H \( p_X \) + epsilon [- H \( p_X \)]$], text(size: 9.2pt)[],
  [$$], [$= (1 - 2 epsilon) H \( p_X \) \,$], text(size: 9.2pt)[(25.162)],
  [$I \( X \; B \| Y \)_omega$], [$= (1 - epsilon) I \( X \; A' \)_(rho^0) + epsilon I \( X \; B \)_(rho^1)$], text(size: 9.2pt)[],
  [$$], [$= (1 - epsilon) (log d - H \( p_X \)) .$], text(size: 9.2pt)[(25.163)]
)
]
 然后，根据定理 25.2.1，我们可以实现定理陈述中的速率区域。也就是说，我们可以选择分布$p_X$，使得对所有$lambda ∈ [0 \, 1]$，都有$H \( p_X \) = lambda log d$。

我们现在对所有正整数 $n$ 对 $\( cal(N)^epsilon \)^(⊗ n)$ 的量子动态容量公式从上方进行界定，因此可以得出定理所述区域对 $epsilon ∈ [0 \, 1 \/ 2]$ 是最优的。首先，让我们考虑消去通道 $cal(N)_(A_1 arrow.r B_1)^epsilon$ 和任意可降通道 $cal(M)_(A_2 arrow.r B_2)$ 的量子动态容量公式。我们使用与上文相同的思路，将（25.156）中的等距映射应用于消去通道的输出 $B_1$。 $cal(N)_(A_1 arrow.r B_1)^epsilon ⊗ cal(M)_(A_2 arrow.r B_2)$ 的量子动态容量公式变为 
#eqmulti("25.164",[$ lambda_1 I \( A X \; B_1 Y B_2 \)_sigma + lambda_2 I \( A chevron.r B_1 Y B_2 X \)_sigma\
+ lambda_3 [I \( X \; B_1 Y B_2 \)_sigma + I \( A chevron.r B_1 Y B_2 X \)_sigma] \, $])
，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(X A B_1 B_2 Y)$], [$≡ sigma_(X A A_1 B_2)^0 ⊗ (1 - epsilon) \| 0 chevron.r chevron.l 0 \|_Y + sigma_(X A B_1 B_2)^1 ⊗ epsilon \| 1 chevron.r chevron.l 1 \|_Y \,$], text(size: 9.2pt)[(25.165)],
  [$sigma_(X A A_1 B_2)^0$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(M)_(A_2 arrow.r B_2) \( phi.alt_(A A_1 A_2)^x \) \,$], text(size: 9.2pt)[(25.166)],
  [$sigma_(X A B_1 B_2)^1$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(M)_(A_2 arrow.r B_2) \( phi.alt_(A A_2)^x \) ⊗ \| e chevron.r chevron.l e \|_(B_1) .$], text(size: 9.2pt)[(25.167)]
)
]
 注意到 $sigma_(X A B_2)^0 = sigma_(X A B_2)^1 = sigma_(X A B_2)$，因此 
#eqn("25.168",[$ sigma_(X A B_2 Y) = sigma_(X A B_2) ⊗ [(1 - epsilon) \| 0 chevron.r chevron.l 0 \|_Y + epsilon \| 1 chevron.r chevron.l 1 \|_Y] . $])
 首先我们处理量子互信息项：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A X \; B_1 Y B_2 \)_sigma$], [$= I \( A X \; B_1 B_2 \| Y \)_sigma$], text(size: 9.2pt)[(25.169)],
  [$$], [$= (1 - epsilon) I \( A X \; A_1 B_2 \)_(sigma^0) + epsilon I \( A X \; B_2 \)_(sigma^1)$], text(size: 9.2pt)[(25.170)],
  [$$], [$= (1 - epsilon) [I \( A X \; B_2 \)_(sigma^0) + I \( A X \; A_1 \| B_2 \)_(sigma^0)] + epsilon I \( A X \; B_2 \)_(sigma^1)$], text(size: 9.2pt)[(25.171)],
  [$$], [$= (1 - epsilon) [I \( A X \; B_2 \)_sigma + I \( A X \; A_1 \| B_2 \)_(sigma^0)] + epsilon I \( A X \; B_2 \)_sigma$], text(size: 9.2pt)[(25.172)],
  [$$], [$= (1 - epsilon) I \( A X \; A_1 \| B_2 \)_(sigma^0) + I \( A X \; B_2 \)_sigma .$], text(size: 9.2pt)[(25.173)]
)
]
 我们可以将项 $I \( A X \; A_1 \| B_2 \)_(sigma^0)$ 从上方界定如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A X \; A_1 \| B_2 \)_(sigma^0)$], [$= H \( A_1 \| B_2 \)_(sigma^0) - H \( A_1 \| B_2 A X \)_(sigma^0)$], text(size: 9.2pt)[(25.174)],
  [$$], [$= H \( A_1 \| B_2 \)_(sigma^0) + H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.175)],
  [$$], [$lt.eq log d + H \( A_1 \| E_2 X \)_(sigma^0) \,$], text(size: 9.2pt)[(25.176)]
)
]
，其中 $sigma^0$ 在（25.184）中定义。由此得到以下界：
#eqn("25.177",[$ I \( A X \; B_1 Y B_2 \)_sigma lt.eq (1 - epsilon) [log d + H \( A_1 \| E_2 X \)_(sigma^0)] + I \( A X \; B_2 \)_sigma . $])
 现在我们处理Holevo信息项，发展过程类似：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B_1 Y B_2 \)_sigma$], [$= I \( X \; B_1 B_2 \| Y \)_sigma$], text(size: 9.2pt)[(25.178)],
  [$$], [$= (1 - epsilon) I \( X \; A_1 B_2 \)_(sigma^0) + epsilon I \( X \; B_2 \)_(sigma^1)$], text(size: 9.2pt)[(25.179)],
  [$$], [$= (1 - epsilon) [I \( X \; B_2 \)_(sigma^0) + I \( X \; A_1 \| B_2 \)_(sigma^0)] + epsilon I \( X \; B_2 \)_(sigma^1)$], text(size: 9.2pt)[(25.180)],
  [$$], [$= (1 - epsilon) [I \( X \; B_2 \)_sigma + I \( X \; A_1 \| B_2 \)_(sigma^0)] + epsilon I \( X \; B_2 \)_sigma$], text(size: 9.2pt)[(25.181)],
  [$$], [$= (1 - epsilon) I \( X \; A_1 \| B_2 \)_(sigma^0) + I \( X \; B_2 \)_sigma .$], text(size: 9.2pt)[(25.182)]
)
]
 我们最终处理共轭信息项。为此，需要注意的是，擦除信道的等距扩展如下：$\| psi chevron.r_A arrow.r sqrt(1 - epsilon) \| psi chevron.r_B \| e chevron.r_E + sqrt(epsilon) \| e chevron.r_B \| psi chevron.r_E$。接收方和环境都可以在各自的系统上执行（25.156）中的等距变换，而不影响信息量。设$U_(A_2 arrow.r B_2 E_2)^(cal(M))$为$cal(M)_(A_2 arrow.r B_2)$的等距扩展，并定义
#eqmulti("25.183",[$ \| sigma chevron.r_(X X' A B_1 B_2 E_1 E_2 Y Z) ≡ \| sigma^0 chevron.r_(X X' A A_1 B_2 E_1 E_2) ⊗ sqrt(1 - epsilon) \| 0 chevron.r_Y \| 1 chevron.r_Z\
+ \| sigma^1 chevron.r_(X X' A B_1 B_2 A_1 E_2) ⊗ sqrt(epsilon) \| 1 chevron.r_Y \| 0 chevron.r_Z \, $])
，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| sigma^0 chevron.r_(X X' A A_1 B_2 E_1 E_2)$], [$≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(X') ⊗ U_(A_2 arrow.r B_2 E_2)^(cal(M)) \| phi.alt^x chevron.r_(A A_1 A_2) \| e chevron.r_(E_1) \,$], text(size: 9.2pt)[(25.184)],
  [$\| sigma^1 chevron.r_(X X' A B_1 B_2 A_1 E_2)$], [$≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_X \| x chevron.r_(X') ⊗ U_(A_2 arrow.r B_2 E_2)^(cal(M)) \| phi.alt^x chevron.r_(A A_1 A_2) \| e chevron.r_(B_1) .$], text(size: 9.2pt)[(25.185)]
)
]
然后
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$I \( A chevron.r B_1 Y B_2 X \)_sigma = I \( A chevron.r B_1 B_2 \| X Y \)_sigma$], text(size: 9.2pt)[],
  [$$], [$= H \( B_1 B_2 \| Y X \)_sigma - H \( E_1 E_2 \| Y X \)_sigma$], text(size: 9.2pt)[(25.186)],
  [$$], [$= [(1 - epsilon) H \( A_1 B_2 \| X \)_(sigma^0) + epsilon H \( B_2 \| X \)_(sigma^1)]$], text(size: 9.2pt)[],
  [$$], [$- [(1 - epsilon) H \( E_2 \| X \)_(sigma^0) + epsilon H \( A_1 E_2 \| X \)_(sigma^1)]$], text(size: 9.2pt)[(25.187)],
  [$$], [$= [(1 - epsilon) (H \( B_2 \| X \)_(sigma^0) + H \( A_1 \| B_2 X \)_(sigma^0)) + epsilon H \( B_2 \| X \)_(sigma^1)]$], text(size: 9.2pt)[],
  [$$], [$- [(1 - epsilon) H \( E_2 \| X \)_(sigma^0) + epsilon (H \( E_2 \| X \)_(sigma^1) + H \( A_1 \| E_2 X \)_(sigma^1))]$], text(size: 9.2pt)[(25.188)],
  [$$], [$= [(1 - epsilon) (H \( B_2 \| X \)_sigma + H \( A_1 \| B_2 X \)_(sigma^0)) + epsilon H \( B_2 \| X \)_sigma]$], text(size: 9.2pt)[],
  [$$], [$- [(1 - epsilon) H \( E_2 \| X \)_sigma + epsilon (H \( E_2 \| X \)_sigma + H \( A_1 \| E_2 X \)_(sigma^1))]$], text(size: 9.2pt)[(25.189)],
  [$$], [$= H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - epsilon) H \( A_1 \| B_2 X \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^1)$], text(size: 9.2pt)[(25.190)],
  [$$], [$= H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - epsilon) H \( A_1 \| B_2 X \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^0) .$], text(size: 9.2pt)[(25.191)]
)
]
。应用信道$cal(M)$的可降性假设（因此$H \( A_1 \| B_2 X \)_(sigma^0) lt.eq H \( A_1 \| E_2 X \)_(sigma^0)$），我们得到上界
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lt.eq H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - epsilon) H \( A_1 \| E_2 X \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.192)],
  [$$], [$= H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - 2 epsilon) H \( A_1 \| E_2 X \)_(sigma^0) .$], text(size: 9.2pt)[(25.193)]
)
]
。同时根据（25.182）和（25.191）也可以得到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$I \( X \; B_1 Y B_2 \)_sigma + I \( A chevron.r B_1 Y B_2 X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$= (1 - epsilon) I \( X \; A_1 \| B_2 \)_(sigma^0) + I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$+ (1 - epsilon) H \( A_1 \| B_2 X \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.194)],
  [$$], [$= I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$+ (1 - epsilon) H \( A_1 \| B_2 \)_(sigma^0) - (1 - epsilon) H \( A_1 \| B_2 X \)_(sigma^0)$], text(size: 9.2pt)[],
  [$$], [$+ (1 - epsilon) H \( A_1 \| B_2 X \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.195)],
  [$$], [$= I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - epsilon) H \( A_1 \| B_2 \)_(sigma^0) - epsilon H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.196)],
  [$$], [$lt.eq I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma + (1 - epsilon) log d - epsilon H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[(25.197)]
)
]
。现在将（25.177）、（25.193）和（25.197）综合起来，我们得到（25.164）中量子动态容量公式的如下上界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lambda_1 I \( A X \; B_1 Y B_2 \)_sigma + lambda_2 I \( A chevron.r B_1 Y B_2 X \)_sigma$], text(size: 9.2pt)[],
  [$$], [$+ lambda_3 [I \( X \; B_1 Y B_2 \)_sigma + I \( A chevron.r B_1 Y B_2 X \)_sigma]$], text(size: 9.2pt)[(25.198)],
  [$$], [$lt.eq lambda_1 (1 - epsilon) [log d + H \( A_1 \| E_2 X \)_(sigma^0)] + lambda_2 (1 - 2 epsilon) H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[],
  [$$], [$+ lambda_3 [(1 - epsilon) log d - epsilon H \( A_1 \| E_2 X \)_(sigma^0)]$], text(size: 9.2pt)[],
  [$$], [$+ lambda_1 I \( A X \; B_2 \)_sigma + lambda_2 [H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]$], text(size: 9.2pt)[],
  [$$], [$+ lambda_3 [I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]$], text(size: 9.2pt)[(25.199)],
  [$$], [$= (lambda_1 + lambda_3) (1 - epsilon) log d + [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] H \( A_1 \| E_2 X \)_(sigma^0)$], text(size: 9.2pt)[],
  [$$], [$+ lambda_1 I \( A X \; B_2 \)_sigma + lambda_2 [H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]$], text(size: 9.2pt)[],
  [$$], [$+ lambda_3 [I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma] .$], text(size: 9.2pt)[(25.200)]
)
]
。在$lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon gt.eq 0$的情况下，我们可以应用数据 处理（$H \( A_1 \| E_2 X \)_(sigma^0) lt.eq H \( A_1 \| X \)_(sigma^0)$）以发现最后一行从未大于
#eqmulti("25.201",[$ (lambda_1 + lambda_3) (1 - epsilon) log d + [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] H \( A_1 \| X \)_(sigma^0)\
+ lambda_1 I \( A X \; B_2 \)_sigma + lambda_2 [H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]\
+ lambda_3 [I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma] . $])
。如果我们现在取$cal(M)_(A_2 arrow.r B_2) = \( cal(N)^epsilon \)^(⊗ n - 1)$并将此发展迭代$n - 1$次，我们发现
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / n D_(arrow(lambda)) \( \( cal(N)^epsilon \)^(⊗ n) \)$], [$lt.eq (lambda_1 + lambda_3) (1 - epsilon) log d$], text(size: 9.2pt)[],
  [$$], [$+ [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] [1 / n ∑_(i = 1)^n H \( A_i \| X \)]$], text(size: 9.2pt)[(25.202)],
  [$$], [$lt.eq (lambda_1 + lambda_3) (1 - epsilon) log d$], text(size: 9.2pt)[],
  [$$], [$+ [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] max_(i \, x) H \( A_i \)_(phi.alt^x) .$], text(size: 9.2pt)[(25.203)]
)
]
。这证明了每当$lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon gt.eq 0$时该区域的最优性。对于$lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon < 0$的情况，我们从（25.200）开始，并对通道$"Tr"_(B_2) { cal(U)_(A_2 arrow.r B_2 E_2)^(cal(M)) \( dot.op \) }$使用数据处理，得到$H \( A_1 \| E_2 X \)_(sigma^0) gt.eq H \( A_1 \| A_2 X \)_(sigma^0)$，以发现
#eqmulti("25.204",[$ (lambda_1 + lambda_3) (1 - epsilon) log d + [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] H \( A_1 \| E_2 X \)_(sigma^0) + lambda_1 I \( A X \; B_2 \)_sigma\
+ lambda_2 [H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma] + lambda_3 [I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]\
lt.eq (lambda_1 + lambda_3) (1 - epsilon) log d + [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] H \( A_1 \| A_2 X \)_(sigma^0)\
+ lambda_1 I \( A X \; B_2 \)_sigma + lambda_2 [H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma]\
+ lambda_3 [I \( X \; B_2 \)_sigma + H \( B_2 \| X \)_sigma - H \( E_2 \| X \)_sigma] . $])
。如果我们现在取$cal(M)_(A_2 arrow.r B_2) = \( cal(N)^epsilon \)^(⊗ n - 1)$并将此发展迭代$n - 1$次，我们发现
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / n D_(arrow(lambda)) \( \( cal(N)^epsilon \)^(⊗ n) \)$], [$lt.eq (lambda_1 + lambda_3) (1 - epsilon) log d$], text(size: 9.2pt)[],
  [$$], [$+ [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] [1 / n ∑_(i = 1)^n H \( A_i \| A^(i - 1) X \)]$], text(size: 9.2pt)[(25.205)],
  [$$], [$= (lambda_1 + lambda_3) (1 - epsilon) log d$], text(size: 9.2pt)[],
  [$$], [$+ [lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon] [1 / n H \( A^n \| X \)]$], text(size: 9.2pt)[(25.206)],
  [$$], [$lt.eq (lambda_1 + lambda_3) (1 - epsilon) log d .$], text(size: 9.2pt)[(25.207)]
)
]
。最后一行是因为熵是非负的。这个不等式表明，不等式$lambda_1 (1 - epsilon) + lambda_2 (1 - 2 epsilon) - lambda_3 epsilon < 0$成立意味着在定理的陈述中选择$lambda = 0$是最优的（这正对应于我们在最大化无辅助经典容量的情况）。这完成了证明。]




==== 25.5.4　纯耗散玻色信道



量子通信中最重要的实用#idxterm("玻色通道")信道之一被称为纯损耗玻色子信道。这个信道可以模拟光子通过自由空间或光纤电缆的通信，因为在这些环境中噪声的主要来源只是光子的损失。纯损耗玻色子信道有一个参数$eta ∈ [0 \, 1]$，用来表征平均有多少光子能够通过信道到达接收方。环境中的伊芙能够收集所有没有到达接收方的光子——这一部分是$1 - eta$。通常，我们还会限制发送方允许通过信道发送的平均光子数（如果不这样做，那么可用的能量可能是无限的，这 从实际的角度来看，这是不符合物理的，而且，某些信道容量变为无限，这从信息理论的角度来看就不那么有趣了。因此，我们让 $N_S ∈ \[ 0 \, oo \)$ 表示发射器可用的平均光子数。该信道的容量随后是这两个参数 $eta$ 和 $med N_S$ 的函数。


#exer("25.5.2")[ 证明当 $eta = 1 \/ 2$ 时，纯损耗玻色通道的量子容量消失。 ]


在本节中，我们展示了该信道的权衡编码如何在时间共享上获得显著的增益。该信道的权衡编码相当于一种功率共享策略，其中发送方将可用光子的 $lambda ∈ \[ 0 \, 1 \]$ 分给编码的量子部分，另一部分 $1 - lambda$ 分给编码的经典部分。这种功率共享策略在理论上是最优的（基于一个长期存在的猜想），并可以在很大程度上优于时间共享（例如，比去相干信道的情况更明显）。具体来说，回顾一下权衡编码策略：发送方和接收方从如下形式的集合中生成随机码：
#eqn("25.208",[$ {p_X \( x \) \, \| phi.alt_x chevron.r_(A A')} \, $])
，其中 $p_X \( x \)$ 是某种分布，而态 $\| phi.alt_x chevron.r_(A A')$ 与该分布相关联，Alice 将系统 $A'$ 输入信道中。 对于纯损耗玻色通道，事实证明，最优的集成选择形式如下：
#eqn("25.209",[$ {p_((1 - lambda) N_S) \( alpha \) \, D_(A') \( alpha \) \| psi_("TMS") \( lambda \) chevron.r_(A A')} \, $])
，其中 $alpha$ 是一个复变量。分布 $p_((1 - lambda) N_S) \( alpha \)$ 是方差为 $(1 - lambda) N_S$ 的各向同性高斯分布：
#eqn("25.210",[$ p_((1 - lambda) N_S) \( alpha \) ≡ frac(1, pi (1 - lambda) N_S) exp {- lr(|alpha|)^2 \/ [(1 - lambda) N_S]} \, $])
，其中 $lambda ∈ [0 \, 1]$ 是功率分配或光子数分配参数，表示分配给编码的量子部分的光子数，而 $1 - lambda$ 表示分配给经典部分的光子数。在（25.209）中，$D_(A') \( alpha \)$ 是作用于系统 $A'$ 的“平移”酉算符#idxterm("位移算符")（详情见下文），而 $\| psi_("TMS") \( lambda \) chevron.r_(A A')$ 是如下形式的“双模挤压”（TMS）态 #idxterm("双模挤压态")：
#eqn("25.211",[$ \| psi_("TMS") \( lambda \) chevron.r_(A A') ≡ ∑_(n = 0)^oo sqrt([lambda N_S]^n / [lambda N_S + 1]^(n + 1)) \| n chevron.r_A \| n chevron.r_(A') \, $])
，其中 $\| n chevron.r$ 是具有确定光子数 $n$ 的态。令 $theta \( lambda \)$ 表示在追踪模式 $A$ 后得到的态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$theta \( lambda \)$], [$≡ "Tr"_A {\| psi_("TMS") \( lambda \) chevron.r chevron.l psi_("TMS") \( lambda \) \|_(A A')}$], text(size: 9.2pt)[(25.212)],
  [$$], [$= ∑_(n = 0)^oo [lambda N_S]^n / [lambda N_S + 1]^(n + 1) \| n chevron.r chevron.l n \|_(A') .$], text(size: 9.2pt)[(25.213)]
)
]
 简化态 $theta \( lambda \)$ 被称为具有平均光子数 $lambda N_S$ 的热 #idxterm("热态") 态。我们可以通过计算光子数 $med n$ 在几何分布 $[lambda N_S]^n \/ [lambda N_S + 1]^(n + 1)$ 下的期望值来轻松检查其平均光子数为 $lambda N_S$：
#eqn("25.214",[$ ∑_(n = 0)^oo n [lambda N_S]^n / [lambda N_S + 1]^(n + 1) = lambda N_S . $])
 对我们来说，位移算符 $D_(A') \( alpha \)$ 的最重要性质是，对它们按照高斯分布 $p_((1 - lambda) N_S) \( alpha \)$ 随机选择进行平均时，每个算符作用于态 $theta$，会得到具有平均光子数 $med N_S$ 的热态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(theta)$], [$≡ integral d alpha p_((1 - lambda) N_S) \( alpha \) D \( alpha \) theta \( lambda \) D^dagger \( alpha \)$], text(size: 9.2pt)[(25.215)],
  [$$], [$= ∑_(n = 0)^oo [N_S]^n / [N_S + 1]^(n + 1) \| n chevron.r chevron.l n \|_(A') .$], text(size: 9.2pt)[(25.216)]
)
]
 因此，（25.209）中集合的选择满足输入到信道的光子平均数等于 $N_S$ 的约束。

为了计算这个纯损耗玻色子信道的量子动态容量区域，有助于观察到，平均光子数为 $N_S$ 的热态的熵等于 
#eqn("25.217",[$ g \( N_S \) ≡ (N_S + 1) log (N_S + 1) - N_S log \( N_S \) \, $])
，因为我们将在热态上评估所有相关的熵。根据习题 25.2.1，我们知道只需评估以下四个熵：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| X \)_sigma$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \) \,$], text(size: 9.2pt)[(25.218)],
  [$H \( B \)_sigma$], [$= H \( cal(N) \( overline(theta) \) \) \,$], text(size: 9.2pt)[(25.219)],
  [$H \( B \| X \)_sigma$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N) \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \) \) \,$], text(size: 9.2pt)[(25.220)],
  [$H \( E \| X \)_sigma$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N)^c \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \) \) \,$], text(size: 9.2pt)[(25.221)]
)
]
，其中 $cal(N)$ 是纯损耗玻色子信道，它将输入光子的 $eta$ 传输给接收方，而 $cal(N)^c$ 是将输入光子的 $1 - eta$ 传输给环境 Eve 的互补信道。我们继续计算上述四个熵：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \)$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( theta \( lambda \) \)$], text(size: 9.2pt)[(25.222)],
  [$$], [$= H \( theta \( lambda \) \) = g (lambda N_S) .$], text(size: 9.2pt)[(25.223)]
)
]
。第一个等号成立是因为 $D \( alpha \)$ 是一个酉算符，第三个等号成立是因为 $theta$ 是平均光子数为 $N_S$ 的热态。 继续，我们有
#eqn("25.224",[$ H \( cal(N) \( overline(theta) \) \) = g \( eta N_S \) \, $])
，因为$overline(theta)$是平均光子数为$N_S$的热态，但该通道平均只让$eta$的输入光子通过。（25.220）中的第三个熵等于
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N) \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \) \)$], text(size: 9.2pt)[],
  [$$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( D \( sqrt(eta) alpha \) cal(N) \( theta \( lambda \) \) D^dagger \( sqrt(eta) alpha \) \)$], text(size: 9.2pt)[(25.225)],
  [$$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N) \( theta \( lambda \) \) \)$], text(size: 9.2pt)[(25.226)],
  [$$], [$= H \( cal(N) \( theta \( lambda \) \) \) = g \( lambda eta N_S \) .$], text(size: 9.2pt)[(25.227)]
)
]
。第一个等号成立是因为位移算符对于纯损耗通道是协变的（这里我们不作严格证明）。第二个等号成立是因为$D \( alpha \)$是一个幺正算符。最后一个等号成立是因为$theta \( lambda \)$是平均光子数为$lambda N_S$的热态，但该通道平均只让$eta$的输入光子通过。根据同样的推理（只是补充通道只让输入光子的$1 - eta$通过），（25.221）中的第四个熵等于
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N)^c \( D \( alpha \) theta \( lambda \) D^dagger \( alpha \) \) \)$], text(size: 9.2pt)[],
  [$$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( D \( sqrt(1 - eta) alpha \) cal(N)^c \( theta \( lambda \) \) D^dagger \( sqrt(1 - eta) alpha \) \)$], text(size: 9.2pt)[(25.228)],
  [$$], [$= integral d alpha p_((1 - lambda) N_S) \( alpha \) H \( cal(N)^c \( theta \( lambda \) \) \)$], text(size: 9.2pt)[(25.229)],
  [$$], [$= H \( cal(N)^c \( theta \( lambda \) \) \) = g \( lambda \( 1 - eta \) N_S \) .$], text(size: 9.2pt)[(25.230)]
)
]
。 然后，根据习题 25.2.1 的结果以及一个匹配的逆命题（该逆命题在 $eta gt.eq 1 \/ 2$ 成立时成立，#footnote[我们应澄清，逆命题仅在一个长期存在的最小输出熵猜想成立的情况下才成立（研究人员已收集大量证据表明它应该成立）。]），我们得到纯损耗玻色子信道量子动态容量区域的以下表征。
#fig("25.6", [(a) 假设一个通道平均将 $3 \/ 4$ 的光子传输到接收器，同时在传输途中损失了另外 $1 \/ 4$ 的光子。这样的通道每次使用可以可靠传输最多 $log (3 \/ 4) - log (1 \/ 4) ≈ 1.58$ 个量子比特，并且在发射端每次使用的平均光子预算大约为 $200$ 个光子，就足以几乎达到这个量子容量。一种降低的权衡编码策略是
将量子数据速率提高到每信道使用约 $1.4$ 个量子比特，同时保持相同的平均光子预算，使发送方能够可靠地每信道使用额外传输 $4.5$ 个经典比特，而时间共享在这个光子预算下仅允许额外每信道使用传输 $1$ 个经典比特。折衷编码在经典数据速率上的 $6.5$ dB 提升超过 对于这个示例的时间共享足够强，以至于要求量子通信工程师采用折衷编码策略，从而利用这种理论性能增益。（b）发送方和接收方共享纠缠，发送方希望在最小化纠缠消耗的同时传输经典信息。在一个平均光子预算为每次信道使用$200$光子的信道上，该信道仅传播输入的$3 \/ 4$光子，发送方可以可靠地以每次信道使用约$10.7$比特的速率传输经典信息，同时以每次信道使用约$9.1$纠缠比特的速率消耗纠缠。通过折衷编码，发送方可以显著降低纠缠消耗率至每次信道使用约$5$纠缠比特，同时仍然 以每信道使用传输约$10.5$个经典比特，对于每减少$2.6$ dB的纠缠消耗率，经典通信速率仅下降$0.08$ dB。如果他们希望在未来的辅助通信回合中使用额外的纠缠，这些纠缠消耗的节省可能对他们有用。])[#image("/figures/F13119.png", width: 90%)]



#thmbox("定理", "25.5.4", none)[ 假设（Guha, 2008）的强猜想2成立，对于传输率为 $eta gt.eq 1 \/ 2$ 的纯损耗玻色子信道，其量子动态容量区域是如下形式区域的并集：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$C + 2 Q$], [$lt.eq g \( lambda N_S \) + g \( eta N_S \) - g \( (1 - eta) lambda N_S \) \,$], text(size: 9.2pt)[(25.231)],
  [$Q + E$], [$lt.eq g \( eta lambda N_S \) - g \( (1 - eta) lambda N_S \) \,$], text(size: 9.2pt)[(25.232)],
  [$C + Q + E$], [$lt.eq g \( eta N_S \) - g \( (1 - eta) lambda N_S \) \,$], text(size: 9.2pt)[(25.233)]
)
]
 其中 $lambda ∈ [0 \, 1]$ 是光子数共享参数， 而 $g \( N \)$ 是在（25.217）中定义的熵。该区域对于所有 $eta ∈ \[ 0 \, 1 \]$ 可实现。 ]


图25.6 描述了上述定理中该区域的两个重要特例：（a）在没有纠缠辅助的情况下经典通信与量子通信之间的权衡；（b）纠缠辅助与非辅助经典通信之间的权衡。该图显示了权衡编码相对于时间共享所带来的显著改进。

上述容量区域的其他特殊情况包括：当 $lambda_1 \, lambda_2 \, Q \, E = 0$ 和 $lambda_3 = 1$ 时，无辅助经典容量 $g \( eta N_S \)$；当 $lambda_2 = 1$ 和 $lambda_1 \, lambda_3 \, C \, E = 0$ 时，量子容量 $g \( eta N_S \) - g \( \( 1 - eta \) N_S \)$；以及当 $lambda_1 = 1$、$lambda_2 \, lambda_3 \, Q = 0$ 和 $E = - oo$ 时，纠缠辅助经典容量 $g \( N_S \) + g \( eta N_S \) - g \( \( 1 - eta \) N_S \)$。



=== 25.6　历史与延伸阅读



Shor（2004b）考虑了由限速纠缠辅助的信道的经典容量。他计算了一个权衡曲线，该曲线确定发送者如何在消耗无噪声纠缠与生成无噪声经典通信之间实现最优权衡。这个权衡曲线还界定了一个速率区域，该区域由纠缠消耗速率和生成的经典通信速率组成。Shor的结果随后启发了Devetak和Shor（2005）考虑一种情景，即发送者利用量子信道同时传输无噪声经典信息和量子信息，这种情景后来在（Hsieh和Wilde（2010a）；Hsieh和Wilde（2010b））中被称为“经典增强量子编码”，并且源于量子误差理论中提出的方案。 修正（Kremsky 等，2008；Wilde 和 Brun，2008）。Devetak 和 Shor（2005）提供了对一般信道的经典增强量子容量区域的多字母表征，但他们能够证明，广义去相干信道和擦除信道都允许单字母容量区域。

上述情景是动态双资源量子香农理论的一部分，在该理论中，发送方可以利用量子信道产生两种无噪声资源，或者发送方可以在拥有一种无噪声资源的基础上利用量子信道产生另一种无噪声资源。该理论最终发展至 Devetak 等人（2004；2008）的工作，他们为几乎所有可考虑的两种资源和量子信道的组合提供了多字母表征。其他研究人员同时也考虑了在动态双资源量子香农理论之外的任务中，无噪声资源如何相互权衡，例如量子压缩（Koashi 和 Imoto, 2001；Barnum 等人, 2001b；Barnum, Hayden, Jozsa, 和 Winter；Hayden 等人, 2002），远程状态 准备（Abeyesinghe 和 Hayden, 2003；Bennett 等, 2005），以及混合量子存储（Kuperberg, 2003）。

Hsieh 和 Wilde（2010a）; Hsieh 和 Wilde（2010b）; Wilde 和 Hsieh（2012b）通过提供纠缠辅助量子信道同时传输经典和量子信息的多字母表征，考虑了动态的三重资源量子香农理论。Hsieh 和 Wilde（2010a）还构建了一种新的协议，称为“经典增强父协议”，该协议在通过纠缠辅助量子信道同时传输经典和量子信息方面优于时间共享策略。Brádler 等（2010）表明，量子哈达玛德信道具有单字母容量区域。后续研究继续了这些探索信息权衡的工作（Jochym-O'Connor 等，2011；Wilde 和 Hsieh（2012a））。

Wilde 等人 (2012c)Wilde、Hayden 和 Guha（）；Wilde 等人 (2012b)Wilde、Hayden 和 Guha（）发现了纯耗散玻色通道的量子动态容量区域（基于长期存在的最小输出熵猜想）。那里的结果建立在玻色通道的大量文献基础上。Giovannetti 等人 (2004b)Giovannetti、Guha、Lloyd、Maccone、Shapiro 和 Yuen（）发现了纯耗散玻色通道的经典容量。其他人则发现了纯耗散玻色通道的纠缠辅助经典和量子容量（Bennett 等人, 2002；Holevo 和 Werner, 2001；Giovannetti 等人 (2003a)Giovannetti、Lloyd、Maccone 和 Shor；Giovannetti 等人 (2003b)Giovannetti、Lloyd、Maccone 和 Shor）及其量子容量。 （Wolf 等，2007；Guha 等，2008）。长期存在的最小输出熵猜想（不同于 Giovannetti 等人（2015）证明的那个）在 Giovannetti 等人（2004a）Giovannetti、Guha、Lloyd、Maccone 和 Shapiro（）；Guha 等（2008）；Giovannetti 等（2010）的论文中有详细描述。]
]
]
]