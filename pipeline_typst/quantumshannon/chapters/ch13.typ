#import "../template.typ": *
== 第 13 章　量子信道的信息

我们在第10章和第11章介绍了几种经典和量子熵量：熵、条件熵、联合熵、互信息、相对熵和条件互信息。这些熵量都是静态的，因为它们都是相对于某些方拥有的随机变量或量子系统来计算的。

在本章中，我们介绍几种用于信道的动态熵量，无论它们是经典的还是量子的。我们通过利用前两章的静态量进行推导。这些量的产生方式是将一个部分的状态通过信道发送，计算输入-输出状态的静态量，然后对我们可以通过信道传输的所有可能状态最大化这个静态量。这个过程从而产生了一个动态量，用于量化信道保持相关性的能力。例如，我们可以将一个纯纠缠态的部分 $\| phi.alt chevron.r_(A A')$ 通过一个量子信道 $cal(N)_(A' arrow.r B)$ —— 这种传输产生了一些双体态 $cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$。然后我们会评估互信息的 得到的状态并最大化与所有这种纯输入状态的互信息：
#eqn("13.1",[$ max_(phi.alt_(A A')) I \( A \; B \)_omega \, $])
，其中$omega_(A B) ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$。上述量是信道保持相关性的动态信息度量——第 13.4 节将该量引入为信道的互信息$med cal(N)$。

目前，我们只是将本章中的量视为衡量通道保持相关性的能力。以后，我们将展示这些量在通道执行某一特定任务（例如经典信息或量子信息的传输）方面具有明确的操作性解释。#footnote[实际上，将操作性解释赋予信息量度是本书的主要目标之一！] 这样的操作性解释赋予熵量度意义——否则，如果没有具体对应的操作性任务，很难从信息理论的角度理解一个量度。

回想一下，熵对于任意两个独立随机变量 $X_1$ 和 $X_2$ 遵循可加性性质：
#eqn("13.2",[$ H \( X_1 \, X_2 \) = H \( X_1 \) + H \( X_2 \) . $])
 上述可加性性质可以推广到一大串独立同分布的随机变量 $X_1 \, dots.h \, X_n$。也就是说，归纳应用（13.2）可以显示 $n H \( X \)$ 等于该序列的熵：
#eqn("13.3",[$ H \( X_1 \, dots.h \, X_n \) = ∑_(i = 1)^n H \( X_i \) = ∑_(i = 1)^n H \( X \) = n H \( X \) \, $])
 其中随机变量 $X$ 的分布与每个 $X_1 \, dots.h \, X_n$ 相同。类似地，对于处于积态 $rho ⊗ sigma$ 的任意两个量子系统，量子熵也是可加的：
#eqn("13.4",[$ H \( rho ⊗ sigma \) = H \( rho \) + H \( sigma \) \, $])
 并且将（13.4）归纳应用于一系列量子态，可以得到以下类似的简单公式：$H \( rho^(⊗ n) \) = n H \( rho \)$。可加性是一种理想的特性，也是我们对任何在独立系统上评估的信息度量的自然期望。

类比静态度量，我们希望动态信息度量也具备可加性。如果不可加性成立，我们就无法真正理解一个给定的度量，因为我们将不得不对可能无限多的独立信道使用进行度量评估。对如此多的信道使用进行评估通常是一个不可能的优化问题。此外，需要在如此多的信道使用上进行最大化的要求，并不能将某个给定度量明确为信道执行某项任务能力的唯一衡量。通常可能存在其他度量在多次信道使用极限下与原始度量相等。因此，如果不可加性成立，一个度量的实质意义并不大。

我们将本章用于讨论几种动态度量。一般情况下，只有三种动态度量满足可加性：经典信道的互信息、经典窃听信道的私人信息以及量子信道的互信息。对于所有其他度量，已知存在信道的反例，它们不满足可加性。在本章中，我们不讨论这些反例，而是只关注那些满足可加性的信道类别，以尝试从技术层面理解可加性。可加性的证明技术利用了前两章引入的许多思想，并为我们提供了在量子香农理论中最重要的问题之一上运用所学知识的机会。



=== 13.1　经典信道的互信息



假设我们想要确定通过经典信道可以传输多少信息。回想我们在第2章中对经典信道的简化模型，其中一些条件概率密度描述了噪声的影响。也就是说，如果我们将一个随机变量输入到信道中，就会得到另一个随机变量。

衡量该信道信息吞吐量的一个好方法是什么？互信息可能是最好的出发点。假设随机变量 $X$ 和 $Y$ 是伯努利分布。如果经典信道无噪声且 $X$ 完全随机，则输入和输出随机变量 $X$ 和 $Y$ 完全相关，互信息 $I \( X \; Y \)$ 等于一比特，并且发送方可以像我们预期的那样每次传输一比特。如果经典信道完全有噪声（即无论输入如何，输出都具有恒定的概率分布），输入和输出随机变量是独立的，互信息等于零比特。这一观察结果符合我们的直觉，即 发送者不应该能够通过这个完全噪声的信道传输任何信息。

在上面经典信道的模型中，条件概率密度 $p_(Y \| X) \( y \| x \)$ 保持不变，但我们可以通过修改输入随机变量 $X$ 的概率密度 $p_X \( x \)$ 来“玩一玩”。#footnote[回想第 2.2.4 节中的想法，Alice 和 Bob 实际上是根据密度 $p_X \( x \)$ 随机选择信道编码的。] 因此，我们仍然可以通过修改这个输入密度来“有空间”优化信道 $cal(N)$ 的互信息。这给出了如下定义：


#thmbox("定义", "13.1.1", [经典信道的互信息])[经典信道$cal(N) ≡ p_(Y \| X)$的互信息$I \( cal(N) \)$定义如下:
#eqn("13.5",[$ I \( cal(N) \) ≡ max_(p_X \( x \)) I \( X \; Y \) . $])


]




==== 13.1.1　经典信道的正则化互信息



我们现在考虑是否利用一个经典信道的多次使用$cal(N)$，并允许其输入之间存在相关性，可以增加其互信息。也就是说，假设我们有两个独立使用的经典信道$cal(N)$。令$X_1$和$X_2$分别表示输入到信道的第一份和第二份副本的随机变量，令$Y_1$和$Y_2$表示输出随机变量。信道的每一次使用都相当于映射$p_(Y \| X) \( y \| x \)$，因此信道使用是独立且同分布的。令$cal(N) ⊗ cal(N)$表示对应于映射
#eqn("13.6",[$ p_(Y_1 \, Y_2 \| X_1 \, X_2) \( y_1 \, y_2 \| x_1 \, x_2 \) = p_(Y_1 \| X_1) \( y_1 \| x_1 \) p_(Y_2 \| X_2) \( y_2 \| x_2 \) \, $])
的联合信道，其中$p_(Y_1 \| X_1) \( y_1 \| x_1 \)$和$p_(Y_2 \| X_2) \( y_2 \| x_2 \)$都等于映射$p_(Y \| X) \( y \| x \)$。一个经典联合信道的互信息如下：
#eqn("13.7",[$ I \( cal(N) ⊗ cal(N) \) ≡ max_(p_(X_1 \, X_2) \( x_1 \, x_2 \)) I \( X_1 \, X_2 \; Y_1 \, Y_2 \) . $])


我们可能会认为，通过允许信道输入之间通过相关分布$p_(X_1 \, X_2) \( x_1 \, x_2 \)$建立关联，可以增加这个经典信道的互信息。也就是说，如果经典联合信道$cal(N) ⊗ cal(N)$的互信息严格大于两个单独互信息之和，可能会存在某种超加性效应
#eqn("13.8",[$ I \( cal(N) ⊗ cal(N) \) >^(?) 2 I \( cal(N) \) . $])
。 图13.1显示了与上述问题相对应的情景
#fig("13.1", [该图展示了确定两个经典信道 $cal(N)_1$ 和 $cal(N)_2$ 的互信息是否可加的情景。可加性的问题等同于经典相关性是否能够增强两个经典信道的互信息。在定理 13.1.1 中证明的结果是，对于任意两个经典信道，其互信息是可加的，因此经典相关性不能增强它。])[#image("/figures/F07203.png", width: 80%)]
。

实际上，我们可以将上述论点推向极端，通过如下方式定义经典信道的正则化互信息 $I_("reg") \( cal(N) \)$：
#eqn("13.9",[$ I_("reg") \( cal(N) \) ≡ lim_(n arrow.r oo) 1 / n I \( cal(N)^(⊗ n) \) . $])
 在上述定义中，量 $I \( cal(N)^(⊗ n) \)$ 定义如下：
#eqn("13.10",[$ I \( cal(N)^(⊗ n) \) ≡ max_(p_(X^n) \( x^n \)) I \( X^n \; Y^n \) \, $])
 并且 $cal(N)^(⊗ n)$ 表示对应于以下条件概率分布的 $n$ 信道：
#eqn("13.11",[$ p_(Y^n \| X^n) \( y^n \| x^n \) = product_(i = 1)^n p_(Y_i \| X_i) \( y_i \| x_i \) \, $])
 其中 $X^n ≡ X_1 \, X_2 \, dots.h \, X_n$、$x^n ≡ x_1 \, x_2 \, dots.h \, x_n$ 和 $Y^n ≡ Y_1 \, Y_2 \, dots.h \, Y_n$。在将不等式（13.8）引入正则化后，潜在的超加性效应将具有以下形式：
#eqn("13.12",[$ I_("reg") \( cal(N) \) >^(?) I \( cal(N) \) . $])



#exer("13.1.1")[ 在$I_("reg") \( cal(N) \)$上求得有限上界。因此， 这个量总是有限的。 ]


下一节表明，上述严格不等式对于经典信道并不成立，这意味着其互信息中不会出现这种超加效应。事实上，经典信道的互信息遵循一个加性属性，这代表了我们对经典信息理论理解的基石之一。这个加性属性的表述是
#eqn("13.13",[$ I \( cal(N) ⊗ cal(M) \) = I \( cal(N) \) + I \( cal(M) \) $])
 对于任意两个经典信道 $cal(N)$ 和 $cal(M)$，因此可以通过归纳论证得出
#eqn("13.14",[$ I_("reg") \( cal(N) \) = I \( cal(N) \) \, $])
。因此，输入之间的经典关联不会增加经典信道的互信息。

我们强调经典信息论中可加性的重要性，因为最近的研究表明，在量子香农理论中可能会出现超加性效应（例如，参见第 20.5 节）。这些量子结果意味着我们对量子香农理论的理解尚不完整，但它们也展示了一个令人着迷的可能性，即量子关联可以增加量子信道的信息通量。



==== 13.1.2　Additivity



经典信道的互信息满足重要且自然的可加性性质。我们证明了对两个不同经典信道的互信息发生的最强形式的可加性。设 $cal(N)_1$ 和 $cal(N)_2$ 表示两个不同的经典信道，对应各自的映射 $p_(Y_1 \| X_1) \( y_1 \| x_1 \)$ 和 $p_(Y_2 \| X_2) \( y_2 \| x_2 \)$，并设 $cal(N)_1 ⊗ cal(N)_2$ 表示对应映射 
#eqn("13.15",[$ p_(Y_1 \, Y_2 \| X_1 \, X_2) \( y_1 \, y_2 \| x_1 \, x_2 \) = p_(Y_1 \| X_1) \( y_1 \| x_1 \) p_(Y_2 \| X_2) \( y_2 \| x_2 \) . $])
 的联合信道。联合信道的互信息如下：
#eqn("13.16",[$ I \( cal(N)_1 ⊗ cal(N)_2 \) ≡ max_(p_(X_1 \, X_2) \( x_1 \, x_2 \)) I \( X_1 \, X_2 \; Y_1 \, Y_2 \) . $])
 下列定理陈述了可加性性质。


#thmbox("定理", "13.1.1", [经典信道的互信息可加性])[ 经典联合信道 $cal(N)_1 ⊗ cal(N)_2$ 的互信息是它们各自互信息的总和：
#eqn("13.17",[$ I \( cal(N)_1 ⊗ cal(N)_2 \) = I \( cal(N)_1 \) + I \( cal(N)_2 \) . $])


]



#proofblock[我们首先证明不等式 $I \( cal(N)_1 ⊗ cal(N)_2 \) gt.eq I \( cal(N)_1 \) + I \( cal(N)_2 \)$。这个不等式比另一方向更容易证明。设 $p_(X_1)^(*) \( x_1 \)$ 和 $p_(X_2)^(*) \( x_2 \)$ 分别表示达到 $I \( cal(N)_1 \)$ 和 $I \( cal(N)_2 \)$ 最大值的分布。则所有输入和输出随机变量的联合概率分布如下：
#eqn("13.18",[$ p_(X_1 \, X_2 \, Y_1 \, Y_2) \( x_1 \, x_2 \, y_1 \, y_2 \) = p_(X_1)^(*) \( x_1 \) p_(X_2)^(*) \( x_2 \) p_(Y_1 \| X_1) \( y_1 \| x_1 \) p_(Y_2 \| X_2) \( y_2 \| x_2 \) . $])
 注意 $X_1$ 和 $Y_1$ 与 $X_2$ 和 $Y_2$ 独立。则以下不等式链成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( cal(N)_1 \) + I \( cal(N)_2 \)$], [$= I \( X_1 \; Y_1 \) + I \( X_2 \; Y_2 \)$], text(size: 9.2pt)[(13.19)],
  [$$], [$= I \( X_1 \, X_2 \; Y_1 \, Y_2 \)$], text(size: 9.2pt)[(13.20)],
  [$$], [$lt.eq I \( cal(N)_1 ⊗ cal(N)_2 \) .$], text(size: 9.2pt)[(13.21)]
)
]
 第一个等号是通过对最大化分布 $p_(X_1)^(*) \( x_1 \)$ 和 $p_(X_2)^(*) \( x_2 \)$ 评估互信息 $I \( cal(N)_1 \)$ 和 $I \( cal(N)_2 \)$ 得到的。第二个等号是因为互信息对独立的联合随机变量 $(X_1 \, Y_1)$ 和 $(X_2 \, Y_2)$ 是可加的。最后一个不等号是因为输入分布 $p_(X_1)^(*) \( x_1 \) p_(X_2)^(*) \( x_2 \)$ 是一个 在联合信道 $cal(N)_1 ⊗ cal(N)_2$ 的互信息最大化中，需要更一般形式 $p_(X_1 \, X_2) \( x_1 \, x_2 \)$ 的特定输入分布。

我们现在证明非平凡不等式 $I \( cal(N)_1 ⊗ cal(N)_2 \) lt.eq I \( cal(N)_1 \) + I \( cal(N)_2 \)$。令 $p_(X_1 \, X_2)^(*) \( x_1 \, x_2 \)$ 表示使 $I \( cal(N)_1 ⊗ cal(N)_2 \)$ 最大化的分布，并令 
#eqn("13.22",[$ q_(X_1 \| X_2) \( x_1 \| x_2 \) upright("and") q_(X_2) \( x_2 \) $])
 为满足 
#eqn("13.23",[$ p_(X_1 \, X_2)^(*) \( x_1 \, x_2 \) = q_(X_1 \| X_2) \( x_1 \| x_2 \) q_(X_2) \( x_2 \) . $])
 的分布。回忆联合信道 $cal(N)_1 ⊗ cal(N)_2$ 的条件概率分布如下：
#eqn("13.24",[$ p_(Y_1 \, Y_2 \| X_1 \, X_2) \( y_1 \, y_2 \| x_1 \, x_2 \) = p_(Y_1 \| X_1) \( y_1 \| x_1 \) p_(Y_2 \| X_2) \( y_2 \| x_2 \) . $])
 通过对 $y_2$ 求和，我们观察到当给定 $X_1$ 时，$Y_1$ 和 $X_2$ 是独立的，因为 
#eqn("13.25",[$ p_(Y_1 \| X_1 \, X_2) \( y_1 \| x_1 \, x_2 \) = p_(Y_1 \| X_1) \( y_1 \| x_1 \) . $])
。此外，联合分布 $p_(X_1 \, Y_1 \, Y_2 \| X_2) \( x_1 \, y_1 \, y_2 \| x_2 \)$ 具有形式 
#eqn("13.26",[$ p_(X_1 \, Y_1 \, Y_2 \| X_2) \( x_1 \, y_1 \, y_2 \| x_2 \) = p_(Y_1 \| X_1) \( y_1 \| x_1 \) q_(X_1 \| X_2) \( x_1 \| x_2 \) p_(Y_2 \| X_2) \( y_2 \| x_2 \) . $])
。然后当条件化于 $X_2$ 时，$Y_2$ 与 $X_1$ 和 $Y_1$ 是条件独立的。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( cal(N)_1 ⊗ cal(N)_2 \)$], [$= I \( X_1 \, X_2 \; Y_1 \, Y_2 \)$], text(size: 9.2pt)[(13.27)],
  [$$], [$= H \( Y_1 \, Y_2 \) - H \( Y_1 \, Y_2 \| X_1 \, X_2 \)$], text(size: 9.2pt)[(13.28)],
  [$$], [$= H \( Y_1 \, Y_2 \) - H \( Y_1 \| X_1 \, X_2 \) - H \( Y_2 \| Y_1 \, X_1 \, X_2 \)$], text(size: 9.2pt)[(13.29)],
  [$$], [$= H \( Y_1 \, Y_2 \) - H \( Y_1 \| X_1 \) - H \( Y_2 \| X_2 \)$], text(size: 9.2pt)[(13.30)],
  [$$], [$lt.eq H \( Y_1 \) + H \( Y_2 \) - H \( Y_1 \| X_1 \) - H \( Y_2 \| X_2 \)$], text(size: 9.2pt)[(13.31)],
  [$$], [$= I \( X_1 \; Y_1 \) + I \( X_2 \; Y_2 \)$], text(size: 9.2pt)[(13.32)],
  [$$], [$lt.eq I \( cal(N)_1 \) + I \( cal(N)_2 \) .$], text(size: 9.2pt)[(13.33)]
)
]
。第一个等号根据（13.16）中 $I \( cal(N)_1 ⊗ cal(N)_2 \)$ 的定义并通过对分布 $p_(X_1 \, X_2)^(*) \( x_1 \, x_2 \)$、$p_(Y_1 \| X_1) \( y_1 \| x_1 \)$ 和 $p_(Y_2 \| X_2) \( y_2 \| x_2 \)$ 计算互信息得出。第二个等号通过展开互信息得出 信息 $I \( X_1 \, X_2 \; Y_1 \, Y_2 \)$。第三个等式来源于熵的链式法则。第四个等式来源于 $H \( Y_1 \| X_1 \, X_2 \) = H \( Y_1 \| X_1 \)$，因为在条件 $X_1$ 下 $Y_1$ 与 $X_2$ 独立，如（13.24）中所指出的。同时，该等式成立是因为在条件 $Y_2$ 下 $H \( Y_2 \| Y_1 \, X_1 \, X_2 \) = H \( Y_2 \| X_2 \)$ 与 $X_1$ 和 $Y_1$ 条件独立，如（13.26）中所指出的。第一个不等式来源于熵的次可加性（习题 10.3.3）。最后一个等式来源于互信息的定义，最终的不等式是因为 $X_1$ 和 $X_2$ 的边际分布只能实现小于或等于 $I \( cal(N)_1 \)$ 和 $I \( cal(N)_2 \)$ 的相应最大化边际分布的互信息。]


定理 13.1.1 的一个简单推论是，输入随机变量之间的相关性不能增加经典信道的互信息。证明可以通过一个直接的归纳法得到。因此，（13.5）中关于经典信道互信息的_单字母_表达式足以理解经典信道维持其输入与输出之间相关性的能力。


#thmbox("推论", "13.1.1", none)[ 经典信道的正则化互信息等于其互信息：
#eqn("13.34",[$ I_("reg") \( cal(N) \) = I \( cal(N) \) . $])


]



#proofblock[我们使用对 $n$ 的归纳法来证明该结果，通过显示 $I \( cal(N)^(⊗ n) \) = n I \( cal(N) \)$ 对所有 $n$ 成立，从而意味着在（13.9）中的极限不是必要的。 $n = 1$ 的基本情况是显然的。假设该结果对 $n$ 成立：$I \( cal(N)^(⊗ n) \) = n I \( cal(N) \)$。以下等式链随后证明了归纳步骤：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( cal(N)^(⊗ n + 1) \)$], [$= I \( cal(N) ⊗ cal(N)^(⊗ n) \)$], text(size: 9.2pt)[(13.35)],
  [$$], [$= I \( cal(N) \) + I \( cal(N)^(⊗ n) \)$], text(size: 9.2pt)[(13.36)],
  [$$], [$= I \( cal(N) \) + n I \( cal(N) \) .$], text(size: 9.2pt)[(13.37)]
)
]
 第一个等号成立是因为信道 $cal(N)^(⊗ n + 1)$ 等价于 $cal(N)$ 和 $cal(N)^(⊗ n)$ 的并行拼接。第二个关键等号来自于定理 13.1.1 的应用，因为 $cal(N)$ 和 $cal(N)^(⊗ n)$ 的分布按（13.24）分解。最后一个等号根据归纳假设成立。 ]




==== 13.1.3　正则化的问题



关于正则化信息量的主要问题是，它不能唯一地描述给定信息处理任务的信道容量，无论该任务是经典的还是量子的。这激发了证明信息量可加性的任务。

我们现在通过一个例子来说明这一点。设 $I_a \( cal(N) \)$ 表示经典信道 $cal(N)$ 的以下函数：
#eqn("13.38",[$ I_a \( cal(N) \) = max_(p_X \( x \)) [H \( X \) - a H \( X \| Y \)] \, $])
，其中 $a > 1$。根据定义，我们可以得出 
#eqn("13.39",[$ I \( cal(N) \) gt.eq I_a \( cal(N) \) \, $])
，实际上对于任何固定的正整数 $n$，都有 
#eqn("13.40",[$ 1 / n I \( cal(N)^(⊗ n) \) gt.eq 1 / n I_a \( cal(N)^n \) \, $])
。然而，当我们对量 $I_a \( cal(N) \)$ 进行正规化时，即考虑以下极限：
#eqn("13.41",[$ lim_(n arrow.r oo) 1 / n I_a \( cal(N)^(⊗ n) \) = lim_(n arrow.r oo) 1 / n max_(p_(X^n) \( x^n \)) [H \( X^n \) - a H \( X^n \| Y^n \)] . $])
，会发生一些有趣的事情。设 $n$ 为一个大的固定整数（足够大以使大数定律起作用）。也就是说，我们可以固定常数 $epsilon ∈ \( 0 \, 1 \)$ 和 $delta > 0$。根据香农的信道编码定理，我们知道对信道 $cal(N)$，存在一个码 ${x^n \( m \)}_(m ∈ cal(M))$，其码率为 $1 / n log lr(|cal(M)|) = I \( cal(N) \) - delta$，长度为 $n$，使得解码时的错误概率不大于 $epsilon$。 因此，我们可以选择$p_(X^n) \( x^n \)$作为该码的码字的均匀分布，对于该选择，我们得到
#eqn("13.42",[$ H \( X^n \) = log lr(|cal(M)|) = n [I \( cal(N) \) - delta] . $])
。此外，我们可以应用Fano不等式（定理10.7.3）得出
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( X^n \| Y^n \)$], [$lt.eq h_2 \( epsilon \) + epsilon log [lr(|cal(M)|) - 1]$], text(size: 9.2pt)[(13.43)],
  [$$], [$lt.eq h_2 \( epsilon \) + epsilon n [I \( cal(N) \) - delta] .$], text(size: 9.2pt)[(13.44)]
)
]
。将这些不等式结合起来意味着
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / n I_a \( cal(N)^(⊗ n) \)$], [$= 1 / n max_(p_(X^n) \( x^n \)) [H \( X^n \) - a H \( X^n \| Y^n \)]$], text(size: 9.2pt)[(13.45)],
  [$$], [$gt.eq 1 / n (n [I \( cal(N) \) - delta] - a [h_2 \( epsilon \) + epsilon n [I \( cal(N) \) - delta]])$], text(size: 9.2pt)[(13.46)],
  [$$], [$= (1 - a epsilon) I \( cal(N) \) - a delta epsilon - 1 / n [delta - a h_2 \( epsilon \)] .$], text(size: 9.2pt)[(13.47)]
)
]
。取极限$n arrow.r oo$则得到
#eqn("13.48",[$ lim_(n arrow.r oo) 1 / n I_a \( cal(N)^(⊗ n) \) gt.eq (1 - a epsilon) I \( cal(N) \) - a delta epsilon . $])
。然而，随着$n$变大，我们可以使$epsilon$和$delta$都趋于零（原则上我们可以将$epsilon$和$delta$写为$n$的显式函数，并且随着$n arrow.r oo$趋于零）。这就证明了
#eqn("13.49",[$ lim_(n arrow.r oo) 1 / n I_a \( cal(N)^(⊗ n) \) gt.eq I \( cal(N) \) . $])
。然而，对于每一个$n$，我们都有
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / n [H \( X^n \) - a H \( X^n \| Y^n \)]$], [$lt.eq 1 / n [H \( X^n \) - H \( X^n \| Y^n \)]$], text(size: 9.2pt)[(13.50)],
  [$$], [$lt.eq lim_(n arrow.r oo) 1 / n I \( cal(N)^(⊗ n) \)$], text(size: 9.2pt)[(13.51)],
  [$$], [$= I \( cal(N) \) \,$], text(size: 9.2pt)[(13.52)]
)
]
，最后的等式来自推论13.1.1。这两个界限使我们得出结论
#eqn("13.53",[$ lim_(n arrow.r oo) 1 / n I_a \( cal(N)^(⊗ n) \) = I \( cal(N) \) . $])
。因此，即使对于给定信道$cal(N)$，我们也可能在$I_a \( cal(N) \)$和$I \( cal(N) \)$之间存在严格不等式。 单拷贝水平（甚至对于有限 $n$ 的多拷贝水平），这种差异在极限 $n arrow.r oo$ 下对于任何有限 $a > 1$ 都会被冲淡或“模糊”。出于这个原因，我们应始终对容量的正则化表征保持警惕，意识到它是不完整的。只有当我们拥有某个信息量的可加性时，我们才能得出它完全表征给定信息处理任务的容量。不幸的是，正则化是困扰大多数量子香农理论的问题（除了少数任务，例如第 21 章讨论的纠缠辅助经典通信）。



==== 13.1.4　优化经典信道的互信息



（13.5）中的定义看起来像是一个适合经典信道的互信息定义，但它提出的最大化问题有多难呢？ 定理 13.1.2 下面陈述了互信息 $I \( X \; Y \)$ 的一个重要性质，这使我们能够回答这个问题。假设我们固定条件密度 $p_(Y \| X) \( y \| x \)$，但可以改变输入密度 $p_X \( x \)$。定理 13.1.2 下面指出，互信息 $I \( X \; Y \)$ 是密度 $p_X \( x \)$ 的一个凹函数。特别地，这一结果意味着信道互信息 $I \( cal(N) \)$ 具有全局最大值，因此优化问题是一个可以利用凸优化方法进行直接计算的问题。


#thmbox("定理", "13.1.2", none)[ 假设我们固定条件概率密度 $p_(Y \| X) \( y \| x \)$。那么互信息 $I \( X \; Y \)$ 在边际密度 $p_X \( x \)$ 上是凹的：
#eqn("13.54",[$ lambda I \( X_1 \; Y \) + (1 - lambda) I \( X_2 \; Y \) lt.eq I \( Z \; Y \) \, $])
 其中随机变量 $X_1$ 的密度为 $p_(X_1) \( x \)$，$X_2$ 的密度为 $p_(X_2) \( x \)$，$Z$ 的密度为 $lambda p_(X_1) \( x \) + (1 - lambda) p_(X_2) \( x \)$ 对于 $lambda ∈ \[ 0 \, 1 \]$。 ]



#proofblock[让我们固定密度 $p_(Y \| X) \( y \| x \)$。密度 $p_Y \( y \)$ 是 $p_X \( x \)$ 的线性函数，因为 $p_Y \( y \) = ∑_x p_(Y \| X) \( y \| x \) p_X \( x \)$。因此 $H \( Y \)$ 在 $p_X \( x \)$ 上是凹的。回想条件熵 $H \( Y \| X \) = ∑_x p_X \( x \) H \( Y \| X = x \)$。当条件概率密度 $p_(Y \| X) \( y \| x \)$ 固定时，熵 $H \( Y \| X = x \)$ 是固定的。因此，$H \( Y \| X \)$ 是 $p_X \( x \)$ 的线性函数。这两个结果意味着当条件密度 $p_(Y \| X) \( y \| x \)$ 固定时，相互信息 $I \( X \; Y \)$ 在边际密度 $p_X \( x \)$ 上是凹的。 ]




=== 13.2　窃听通道的私人信息



现在假设我们将上述两用户的经典通信场景#idxterm("窃听信道的私人信息")扩展到三用户通信场景，其中涉及的各方为爱丽丝、鲍勃和伊芙。假设爱丽丝希望与鲍勃进行通信，同时保持她的消息对伊芙的私密性。对应此设置的信道$cal(N)$被称为窃听信道，其具有以下条件概率密度
#eqn("13.55",[$ p_(Y \, Z \| X) \( y \, z \| x \) . $])
：爱丽丝可以访问输入随机变量$X$，鲍勃接收输出随机变量$Y$，伊芙接收随机变量$Z$。图 13.2 描述了此设置
#fig("13.2", [经典窃听信道的设置。])[#image("/figures/F07204.png", width: 90%)]
。

我们希望为这种情景建立一个信息吞吐量的度量。直观上，它似乎应该是爱丽丝能够与鲍勃建立的相关性减去伊芙接收到的相关性：$I \( X \; Y \) - I \( X \; Z \)$。然而，更一般的程序允许爱丽丝选择一个辅助随机变量$U$，然后在给定$U$的值的情况下选择$X$，从而得到以下信息量：
#eqn("13.56",[$ I \( U \; Y \) - I \( U \; Z \) . $])
。但爱丽丝可以在她这边对所有这样的输入分布$p_(U \, X) \( u \, x \)$进行最大化。这引出了以下定义：


#thmbox("定义", "13.2.1", [有线窃听信道的私人信息])[经典有线窃听信道$cal(N) ≡ p_(Y \, Z \| X)$的私人信息$P \( cal(N) \)$定义如下：
#eqn("13.57",[$ P \( cal(N) \) ≡ max_(p_(U \, X) \( u \, x \)) \[ I \( U \; Y \) - I \( U \; Z \) \] . $])


]


可以对私人信息提供操作性的解释，但我们在这里不这样做。我们反而关注私人信息的可加性属性 $P \( cal(N) \)$。

有人可能会想，上述量是否非负，因为它等于两个互信息的差。非负性确实成立，并且有一个简单的证明可以说明这一事实。


#thmbox("性质", "13.2.1", none)[ 一个窃听信道的私有 #idxterm("私人信息！窃听信道！正性") 信息 $P \( cal(N) \)$ 是非负的：
#eqn("13.58",[$ P \( cal(N) \) gt.eq 0 . $])


]



#proofblock[我们可以在最大化 $P \( cal(N) \)$ 时选择联合密度 $p_(U \, X) \( u \, x \)$ 为某些值 $u_0$ 和 $x_0$ 的退化分布 $p_(U \, X) \( u \, x \) = delta_(u \, u_0) delta_(x \, x_0)$。那么两个互信息 $I \( U \; Y \)$ 和 $I \( U \; Z \)$ 都会消失，并且它们的差也会消失。私有信息 $P \( cal(N) \)$ 只能大于或等于零，因为上述选择是密度 $p_(U \, X) \( u \, x \)$ 的一个特定选择，而 $P \( cal(N) \)$ 需要对所有此类分布进行最大化。 ]



#exer("13.2.1")[ 证明加入一个辅助随机变量不会增加经典信道的互信息。也就是说，设 $cal(N) ≡ p_(Y \| X)$ 并证明 $I \( cal(N) \) = max_(p_(U \, X)) I \( U \; Y \)$。解释为什么辅助随机变量可能会增加经典窃听信道的私有信息。 ]




==== 13.2.1　私人信息添加性



一般经典窃听信道的私有#idxterm("私人信息！关于窃听信道！退化信道的可加性")信息是可加的。这个结果本质上来源于互信息链式法则的应用。图 13.3 展示了与确定私有信息是否可加相关的分析场景
#fig("13.3", [该图显示了确定两个经典窃听信道$cal(N)_1$和$cal(N)_2$的私有信息是否可加的情景。可加性的问题等价于经典关联是否能够增强两个经典窃听信道的私有信息。定理13.2.1中陈述的结果是，对于两个窃听信道，私有信息是可加的，因此经典关联不能增强私有信息。])[#image("/figures/F07205.png", width: 80%)]
。


#thmbox("定理", "13.2.1", [私人信息的可加性])[设 $cal(N)_i$ 为一个古典窃听信道，其分布为 $p_(Y_i \, Z_i \| X_i)$，适用于 $i ∈ { 1 \, 2 }$。古典联合信道 $cal(N)_1 ⊗ cal(N)_2$ 的私人信息等于各个信道私人信息的总和：
#eqn("13.59",[$ P \( cal(N)_1 ⊗ cal(N)_2 \) = P \( cal(N)_1 \) + P \( cal(N)_2 \) . $])


]



#proofblock[不等式 $P \( cal(N)_1 ⊗ cal(N)_2 \) gt.eq P \( cal(N)_1 \) + P \( cal(N)_2 \)$ 很简单，我们留给读者作为练习来完成。

因此我们证明了以下非平凡不等式：$P \( cal(N)_1 ⊗ cal(N)_2 \) lt.eq P \( cal(N)_1 \) + P \( cal(N)_2 \)$。令$p_(U \, X_1 \, X_2) \( u \, x_1 \, x_2 \)$为我们可以考虑的关于量$P \( cal(N)_1 ⊗ cal(N)_2 \)$的任意概率分布，其中$U$是一个辅助随机变量。联合信道具有以下概率分布：
#eqn("13.60",[$ p_(Y_1 \, Z_1 \| X_1) \( y_1 \, z_1 \| x_1 \) p_(Y_2 \, Z_2 \| X_2) \( y_2 \, z_2 \| x_2 \) . $])
 考虑以下一系列等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$I \( U \; Y_1 Y_2 \) - I \( U \; Z_1 Z_2 \)$], text(size: 9.2pt)[],
  [$$], [$= I \( U \; Y_1 \) + I \( U \; Y_2 \| Y_1 \) - I \( U \; Z_2 \) - I \( U \; Z_1 \| Z_2 \)$], text(size: 9.2pt)[(13.61)],
  [$$], [$= I \( U \; Y_1 \| Z_2 \) + I \( U \; Y_2 \| Y_1 \) - I \( U \; Z_2 \| Y_1 \) - I \( U \; Z_1 \| Z_2 \)$], text(size: 9.2pt)[(13.62)],
  [$$], [$= I \( U \; Y_1 \| Z_2 \) - I \( U \; Z_1 \| Z_2 \) + I \( U \; Y_2 \| Y_1 \) - I \( U \; Z_2 \| Y_1 \) .$], text(size: 9.2pt)[(13.63)]
)
]
 第一个等式来源于互信息链式法则的应用。第二个等式来自恒等式
#eqn("13.64",[$ I \( U \; Y_1 \) - I \( U \; Z_2 \) = I \( U \; Y_1 \| Z_2 \) - I \( U \; Z_2 \| Y_1 \) \, $])
，可通过定义进行验证。第三个等式是一个简单的重新排列。现在我们关注项$I \( U \; Y_1 \| Z_2 \) - I \( U \; Z_1 \| Z_2 \)$。注意，这些随机变量的概率分布可以写作
#eqn("13.65",[$ p_(Y_1 \, Z_1 \| X_1) \( y_1 \, z_1 \| x_1 \) p_(X_1 \| U) \( x_1 \| u \) p_(U \| Z_2) \( u \| z_2 \) p_(Z_2) \( z_2 \) \, $])
，其中$p_(U \| Z_2) \( u \| z_2 \) = ∑_(x_2) p_(U \, X_2 \| Z_2) \( u \, x_2 \| z_2 \)$。（这种分布因式分解的事实正是独立窃听信道假设起作用的地方。）考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$I \( U \; Y_1 \| Z_2 \) - I \( U \; Z_1 \| Z_2 \)$], text(size: 9.2pt)[],
  [$$], [$= ∑_(z_2) p_(Z_2) \( z_2 \) [I \( U \; Y_1 \| Z_2 = z_2 \) - I \( U \; Z_1 \| Z_2 = z_2 \)]$], text(size: 9.2pt)[(13.66)],
  [$$], [$lt.eq max_(z_2) [I \( U \; Y_1 \| Z_2 = z_2 \) - I \( U \; Z_1 \| Z_2 = z_2 \)]$], text(size: 9.2pt)[(13.67)],
  [$$], [$lt.eq P \( cal(N)_1 \) .$], text(size: 9.2pt)[(13.68)]
)
]
 第一个等式是因为条件互信息可以展开为互信息的凸组合。最后一个不等式是因为 $p_(U \| Z_2) \( u \| z_2 \)$ 是辅助随机变量 $U \| Z_2 = z_2$ 的特定分布。通过同样的推理，我们得到
#eqn("13.69",[$ I \( U \; Y_2 \| Y_1 \) - I \( U \; Z_2 \| Y_1 \) lt.eq P \( cal(N)_2 \) \, $])
，然后可以得出
#eqn("13.70",[$ I \( U \; Y_1 Y_2 \) - I \( U \; Z_1 Z_2 \) lt.eq P \( cal(N)_1 \) + P \( cal(N)_2 \) . $])
由于该不等式对任意辅助随机变量$U$成立，我们最终可以得出$P \( cal(N)_1 ⊗ cal(N)_2 \) lt.eq P \( cal(N)_1 \) + P \( cal(N)_2 \)$的结论。]



#exer("13.2.2")[ 证明各个单独的私有信息的总和永远不会大于经典联合信道的私有信息:
#eqn("13.71",[$ P \( cal(N)_1 ⊗ cal(N)_2 \) gt.eq P \( cal(N)_1 \) + P \( cal(N)_2 \) . $])


]



#exer("13.2.3")[ 证明一个窃听信道的正则化私有信息 $cal(N)$ 等于它的私有信息：$lim_(n arrow.r oo) 1 / n P \( cal(N)^(⊗ n) \) = P \( cal(N) \)$。 ]




==== 13.2.2　降级窃听信道



对于一种特定类型的窃听信道，称为物理退化窃听信道，私有信息的公式可以简化。当$X$、$Y$和$Z$形成以下马尔可夫链$X arrow.r Y arrow.r Z$时，窃听信道是物理退化的。也就是说，信道分布可分解为$p_(Y \, Z \| X) \( y \, z \| x \) = p_(Z \| Y) \( z \| y \) p_(Y \| X) \( y \| x \)$，因此存在某个信道$p_(Z \| Y) \( z \| y \)$，Bob可以将其应用于自己的输出，以模拟到Eve的信道$p_(Z \| X) \( z \| x \)$:
#eqn("13.72",[$ p_(Z \| X) \( z \| x \) = ∑_y p_(Z \| Y) \( z \| y \) p_(Y \| X) \( y \| x \) . $])
。这个条件使我们能够应用数据处理不等式，从而给出退化窃听信道的私有信息的简化公式，此公式无需辅助随机变量。


#thmbox("命题", "13.2.1", none)[ 降级经典窃听信道 $cal(N) ≡ p_(Y \, Z \| X)$ 的私人信息 $P \( cal(N) \)$ 简化如下：
#eqn("13.73",[$ P \( cal(N) \) ≡ max_(p_X \( x \)) \[ I \( X \; Y \) - I \( X \; Z \) \] . $])


]



#proofblock[考虑通过选择左侧的分布为 $p_(U \, X) \( u \, x \) = p_X \( x \) delta_(x \, u)$，我们总是有 
#eqn("13.74",[$ max_(p_(U \, X) \( u \, x \)) \[ I \( U \; Y \) - I \( U \; Z \) \] gt.eq max_(p_X \( x \)) \[ I \( X \; Y \) - I \( X \; Z \) \] \, $])
。也就是说，我们将 $U$ 设为一个与信道输入相同字母表大小的随机变量，然后直接将 $U$ 发送到信道中。要证明另一个不等式，我们需要使用可降解性的假设，这意味着 $U - X - Y - Z$ 是一个马尔可夫链。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( U \; Y \)$], [$= I \( X \; Y \) + I \( U \; Y \| X \) - I \( X \; Y \| U \)$], text(size: 9.2pt)[(13.75)],
  [$$], [$= I \( X \; Y \) - I \( X \; Y \| U \) .$], text(size: 9.2pt)[(13.76)]
)
]
。第一个等号来自对互信息链式法则的两次应用。第二个等号是因为 $U - X - Y$ 是一个马尔可夫链，所以 $I \( U \; Y \| X \) = 0$。通过相同的推理，我们得到 $I \( U \; Z \) = I \( X \; Z \) - I \( X \; Z \| U \)$。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( U \; Y \) - I \( U \; Z \)$], [$= I \( X \; Y \) - I \( X \; Y \| U \) - [I \( X \; Z \) - I \( X \; Z \| U \)]$], text(size: 9.2pt)[(13.77)],
  [$$], [$= I \( X \; Y \) - I \( X \; Z \) - [I \( X \; Y \| U \) - I \( X \; Z \| U \)]$], text(size: 9.2pt)[(13.78)],
  [$$], [$lt.eq I \( X \; Y \) - I \( X \; Z \)$], text(size: 9.2pt)[(13.79)],
  [$$], [$lt.eq max_(p_X \( x \)) \[ I \( X \; Y \) - I \( X \; Z \) \] .$], text(size: 9.2pt)[(13.80)]
)
]
。该不等式来自于假设窃听信道是可降的，因此我们可以应用数据处理不等式并得出 $I \( X \; Y \| U \) gt.eq I \( X \; Z \| U \)$。 由于该不等式对任何辅助随机变量 $U$ 都成立，我们可以得出 
#eqn("13.81",[$ max_(p_(U \, X) \( u \, x \)) \[ I \( U \; Y \) - I \( U \; Z \) \] lt.eq max_(p_X \( x \)) \[ I \( X \; Y \) - I \( X \; Z \) \] \, $])
，从而完成证明。]


在量子环境中也存在类似的可退化性概念，第 13.5 节展示了可退化量子通道具有可加的相干信息。量子通道的相干信息是衡量发送者通过该通道向接收者传输量子信息多少的指标，因此是在考虑量子数据传输时需要关注的重要量。


#exer("13.2.4")[ 证明降级窃听信道的私人信息也可以写成 $max_(p_X \( x \)) I \( X \; Y \| Z \)$。 ]




=== 13.3　Holevo 关于量子通道的信息



我们现在将注意力转向量子信道的动态信息测度的情况，并且我们从经典相关性的测度开始。假设爱丽丝希望通过量子信道与鲍勃建立经典相关性。爱丽丝可以在她的实验室中准备一个集合${p_X \( x \) \, rho^x}$，其中的状态$rho^x$是量子信道的可接受输入。她把经典索引$x$的副本保存在某个经典寄存器$X$中。该集合的期望密度算符是以下经典-量子状态：
#eqn("13.82",[$ rho_(X A) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])


这种准备是爱丽丝将经典数据与要输入信道的量子状态相关联的最一般方式。设$rho_(X B)$为通过量子信道$cal(N)_(A arrow.r B)$发送系统$A$后产生的状态：
#eqn("13.83",[$ rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A arrow.r B) \( rho_A^x \) . $])


我们希望确定量子信道保持经典相关性的能力的度量。我们可以借鉴第 13.1 节中的经典情形的思想，同时结合第 11 章的静态量子度量。输入–输出经典相关性的一个良好度量是上述经典–量子态的 Holevo 信息：$I \( X \; B \)_rho$。这个度量对应于爱丽丝选择的特定制备，但注意她可以以某种方式制备输入系综以实现尽可能高的相关性。在所有可能制备上最大化 Holevo 信息就得到了一个称为信道 Holevo 信息的动态度量。


#thmbox("定义", "13.3.1", [量子信道的Holevo信息])[ 信道$cal(N)$的Holevo信息$chi \( cal(N) \)$是Alice可以与Bob建立的经典相关性的度量：
#eqn("13.84",[$ chi \( cal(N) \) ≡ max_(rho_(X A)) I \( X \; B \)_rho \, $])
 其中最大化是针对所有形式为（13.82）的输入经典-量子状态进行的，并且$I \( X \; B \)_rho$是相对于（13.83）中的状态评估的。 ]




==== 13.3.1　特定通道的 Holevo 信息加法



量子通道的Holevo信息通常不是可加的（这绝非显而易见！）。对于这种情况的可加性问题并不是经典相关性是否可以增强Holevo信息，而是量子相关性是否可以增强它。也就是说，爱丽丝可以为量子通道的两次使用选择形式为${ p_X \( x \) \, rho_(A_1 A_2)^x }$的输入集合。条件密度算符$rho_(A_1 A_2)^x$可以是纠缠的，这些量子相关性可能会增加Holevo信息。

量子通道的霍尔沃信息可加性问题曾是量子信息理论中一个长期未解的猜想——许多研究人员认为量子关联不会增强霍尔沃信息，并且可加性将成立。但最近的研究已证明可加性猜想的一个反例，或许事后看来也不足为奇，这个反例利用最大纠缠态来展示超加性（参见第20.5节）。 图13.4显示了与霍尔沃信息可加性问题对应的情境。
#fig("13.4", [确定两个量子通道 $cal(N)_1$ 和 $cal(N)_2$ 的 Holevo 信息是否可加的场景。可加性问题等同于量子关联是否能够增强两个量子通道的 Holevo 信息。定理 13.3.1 中指出的结果是，对于一个纠缠破坏通道与任何其他量子通道的张量积，Holevo 信息是可加的，因此在这种情况下量子关联无法增强 Holevo 信息。这或许是直观的，因为纠缠破坏通道会以量子纠缠的形式破坏量子关联。])[#image("/figures/F07206.png", width: 64%)]


Holevo信息的可加性可能不适用于所有量子信道，但有可能证明其在某些类别的量子信道中是可加的。其中一个适用可加性的类别是#idxterm("纠缠破坏信道")纠缠破坏信道，而在这种情况下，可加性的证明也许是最简单的。


#thmbox("定理", "13.3.1", [纠缠破坏信道的可加性])[ 假设量子信道 $cal(N)^("EB")$ 是#idxterm("纠缠破坏信道") 纠缠破坏的，而另一信道 $cal(M)$ 是任意的。则张量积信道 $cal(N)^("EB") ⊗ cal(M)$ 的 Holevo 信息 $med chi \( cal(N)^("EB") ⊗ cal(M) \)$ 等于各个信道的 Holevo 信息 $med chi \( cal(N)^("EB") \)$ 和$med chi \( cal(M) \)$ 的和：
#eqn("13.85",[$ chi \( cal(N)^("EB") ⊗ cal(M) \) = chi \( cal(N)^("EB") \) + chi \( cal(M) \) . $])


]



#proofblock[对任意两个量子信道 $cal(N)^("EB")$ 和 $cal(M)$，平凡不等式 $chi \( cal(N)^("EB") ⊗ cal(M) \) gt.eq chi \( cal(N)^("EB") \) + chi \( cal(M) \)$ 都成立，因为我们可以选择左边的输入集合为各自最大化右边各项的张量积。

我们现在证明非平凡的不等式 $chi \( cal(N)^("EB") ⊗ cal(M) \) lt.eq chi \( cal(N)^("EB") \) + chi \( cal(M) \)$，当 $cal(N)^("EB")$ 是去纠缠通道时此不等式成立。设 $rho_(X B_1 B_2)$ 为最大化 Holevo 信息 $chi \( cal(N)^("EB") ⊗ cal(M) \)$ 的状态，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X B_1 B_2)$], [$≡ \( cal(N)_(A_1 arrow.r B_1)^("EB") ⊗ cal(M) \) \( rho_(X A_1 A_2) \) \,$], text(size: 9.2pt)[(13.86)],
  [$rho_(X A_1 A_2)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A_1 A_2)^x .$], text(size: 9.2pt)[(13.87)]
)
]
。设 $rho_(X B_1 A_2)$ 为仅在去纠缠通道 $cal(N)_(A_1 arrow.r B_1)^("EB")$ 作用后得到的状态。我们可以将该状态表示如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X B_1 A_2)$], [$≡ cal(N)_(A_1 arrow.r B_1)^("EB") \( rho_(X A_1 A_2) \) = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A_1 arrow.r B_1)^("EB") \( rho_(A_1 A_2)^x \)$], text(size: 9.2pt)[(13.88)],
  [$$], [$= ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ ∑_y p_(Y \| X) \( y \| x \) sigma_(B_1)^(x \, y) ⊗ theta_(A_2)^(x \, y)$], text(size: 9.2pt)[(13.89)],
  [$$], [$= ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_(B_1)^(x \, y) ⊗ theta_(A_2)^(x \, y) .$], text(size: 9.2pt)[(13.90)]
)
]
。第三个等式成立是因为通道 $cal(N)^("EB")$ 会破坏状态 $rho_(A_1 A_2)^x$ 中的任何纠缠，剩下一个可分状态 $∑_y p_(Y \| X) \( y \| x \) sigma_(B_1)^(x \, y) ⊗ theta_(A_2)^(x \, y)$。然后状态 $rho_(X B_1 B_2)$ 的形式为 
#eqn("13.91",[$ rho_(X B_1 B_2) = ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_(B_1)^(x \, y) ⊗ cal(M) \( theta_(A_2)^(x \, y) \) . $])
。设 $omega_(X Y B_1 B_2)$ 为 $rho_(X B_1 B_2)$ 的扩展，其中 
#eqn("13.92",[$ omega_(X Y B_1 B_2) ≡ ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| y chevron.r chevron.l y \|_Y ⊗ sigma_(B_1)^(x \, y) ⊗ cal(M) \( theta_(A_2)^(x \, y) \) \, $])
 和 $"Tr"_Y {omega_(X Y B_1 B_2)} = rho_(X B_1 B_2)$。则以下不等式链成立 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chi \( cal(N)^("EB") ⊗ cal(M) \)$], [$= I \( X \; B_1 B_2 \)_rho$], text(size: 9.2pt)[(13.93)],
  [$$], [$= I \( X \; B_1 \)_rho + I \( X \; B_2 \| B_1 \)_rho$], text(size: 9.2pt)[(13.94)],
  [$$], [$lt.eq chi \( cal(N)^("EB") \) + I \( X \; B_2 \| B_1 \)_rho$], text(size: 9.2pt)[(13.95)]
)
]
。第一个等式成立是因为我们取 $rho_(X B_1 B_2)$ 为最大化张量积通道 $cal(N)^("EB") ⊗ cal(M)$ 的 Holevo 信息 $chi \( cal(N)^("EB") ⊗ cal(M) \)$ 的状态。第二个等式是一个应用 链式法则用于条件互信息（性质 11.7.1）。该不等式成立是因为 Holevo 信息 $I \( X \; B_1 \)_rho$ 是针对以下状态 
#eqn("13.96",[$ rho_(X B_1) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A_1 arrow.r B_1)^("EB") \( rho_(A_1)^x \) \, $])
 定义的，而信道的 Holevo 信息 $cal(N)_(A_1 arrow.r B_1)^("EB")$ 则定义为相对于所有输入集合的最大 Holevo 信息。现在让我们关注项 $I \( X \; B_2 \| B_1 \)_rho$。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B_2 \| B_1 \)_rho$], [$= I \( X \; B_2 \| B_1 \)_omega$], text(size: 9.2pt)[(13.97)],
  [$$], [$lt.eq I \( X B_1 \; B_2 \)_omega$], text(size: 9.2pt)[(13.98)],
  [$$], [$lt.eq I \( X Y B_1 \; B_2 \)_omega$], text(size: 9.2pt)[(13.99)],
  [$$], [$= I \( X Y \; B_2 \)_omega + I \( B_1 \; B_2 \| X Y \)_omega$], text(size: 9.2pt)[(13.100)],
  [$$], [$= I \( X Y \; B_2 \)_omega$], text(size: 9.2pt)[(13.101)],
  [$$], [$lt.eq chi \( cal(M) \) .$], text(size: 9.2pt)[(13.102)]
)
]
。第一个等号成立是因为 $omega_(X Y B_1 B_2)$ 在系统 $X$、$B_1$ 和 $B_2$ 上的约化态等于 $rho_(X B_1 B_2)$。第一个不等号遵循链式法则：$I \( X \; B_2 \| B_1 \) = I \( X B_1 \; B_2 \) - I \( B_1 \; B_2 \) lt.eq I \( X B_1 \; B_2 \)$。第二个不等号遵循量子数据处理不等式。第二个等号同样来自条件互信息的链式法则。第三个等号是关键，它利用了 #idxterm("纠缠破坏信道") 的纠缠破坏性质。通过检查可以得出。 （13.92）并且观察到，系统 $B_1$ 和 $B_2$ 上的状态 $omega_(X Y B_1 B_2)$ 在以经典变量 $X$ 和 $Y$ 为条件时是积态，因此系统 $B_1$ 之间的条件互信息 并且在给定 $X$ 和 $Y$ 的情况下，$B_2$ 等于零。最终的不等式成立是因为 $omega_(X Y B_2)$ 是在 $chi \( cal(M) \)$ 最大化时所需形式的一个特殊状态。]



#thmbox("推论", "13.3.1", none)[  一个纠缠破坏量子信道#idxterm("纠缠破坏信道")的正则化Holevo信息$med cal(N)^("EB")$等于其Holevo信息:
#eqn("13.103",[$ chi_("reg") \( cal(N)^("EB") \) = chi \( cal(N)^("EB") \) . $])


]



#proofblock[这个性质的证明使用了与推论 13.1.1 中相同的归纳论证，并利用了上面定理 13.3.1 中的可加性性质。 ]




==== 13.3.2　优化 Holevo 信息



子小节{纯状态足够}

以下定理使我们能够简化公式（13.84）所提出的优化问题——我们表明，只考虑输入端的纯态集合就足够了。


#thmbox("定理", "13.3.2", none)[ 只需针对纯态最大化 Holevo 信息即可：
#eqn("13.104",[$ chi \( cal(N) \) = max_(rho_(X A)) I \( X \; B \)_rho = max_(tau_(X A)) I \( X \; B \)_tau \, $])
 其中
#eqn("13.105",[$ tau_(X A) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \|_A \, $])
 且 $rho_(X B)$ 和 $tau_(X B)$ 是将 $A$ 系统的 $rho_(X A)$ 和 $tau_(X A)$ 分别发送通过量子信道 $cal(N)_(A arrow.r B)$ 后得到的态。 ]



#proofblock[假设 $rho_(X A)$ 是任意具有（13.82）形式的状态。考虑状态 $rho_A^x$:
#eqn("13.106",[$ rho_A^x = ∑_y p_(Y \| X) \( y \| x \) psi_A^(x \, y) \, $])
 的谱分解，其中状态 $psi_A^(x \, y)$ 是纯态。然后令 $sigma_(X Y A)$ 表示以下状态：
#eqn("13.107",[$ sigma_(X Y A) ≡ ∑_x p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| y chevron.r chevron.l y \|_Y ⊗ psi_A^(x \, y) \, $])
，使得 $"Tr"_Y { sigma_(X Y A) } = rho_(X A)$。同时，注意 $sigma_(X Y A)$ 是具有 $X Y$ 作为经典系统的 $tau_(X A)$ 形式的状态。令 $sigma_(X Y B)$ 表示通过量子信道 $cal(N)_(A arrow.r B)$ 发送 $A$ 系统后得到的状态。那么以下关系成立：
#eqn("13.108",[$ I \( X \; B \)_rho = I \( X \; B \)_sigma lt.eq I \( X Y \; B \)_sigma . $])
 该等号成立是因为 $"Tr"_Y { sigma_(X Y B) } = rho_(X B)$，不等号则由量子数据处理不等式得出。因此，仅考虑仅由纯态组成的集合就够了，因为状态 $sigma_(X Y B)$ 是 $tau_(X B)$ 形式的状态，组合系统 $X Y$ 作为经典系统发挥作用。 ]


子小节{分布中的凹性和信号中的凸性 州份}

我们现在证明，当信号态固定时，Holevo 信息#idxterm("通道的Holevo信息！凹性")作为输入分布的函数是凹的。


#thmbox("定理", "13.3.3", none)[ Holevo 信息 $I \( X \; B \)$ 在输入分布上是凹的，当信号态固定时，这意味着 
#eqn("13.109",[$ lambda I \( X \; B \)_sigma + (1 - lambda) I \( X \; B \)_tau lt.eq I \( X \; B \)_omega \, $])
 其中 $sigma_(X B)$ 和 $tau_(X B)$ 的形式为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho^x \) \,$], text(size: 9.2pt)[(13.110)],
  [$tau_(X B)$], [$≡ ∑_x q_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho^x \) \,$], text(size: 9.2pt)[(13.111)]
)
]
 且 $omega_(X B)$ 是态 $sigma_(X B)$ 和 $tau_(X B)$ 的混合形式， 形式为 
#eqn("13.112",[$ omega_(X B) ≡ ∑_x [lambda p_X \( x \) + (1 - lambda) q_X \( x \)] \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho^x \) \, $])
 其中 $0 lt.eq lambda lt.eq 1$。 ]



#proofblock[设 $omega_(X U B)$ 为状态 
#eqn("13.113",[$ omega_(X U B) ≡ ∑_x [p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ lambda \| 0 chevron.r chevron.l 0 \|_U + q_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ (1 - lambda) \| 1 chevron.r chevron.l 1 \|_U] ⊗ cal(N) \( rho^x \) . $])
 观察 $"Tr"_U {omega_(X U B)} = omega_(X B)$。那么凹性陈述等价于 $I \( X \; B \| U \)_omega lt.eq I \( X \; B \)_omega$。我们可以将其重写为 $H \( B \| U \)_omega - H \( B \| U X \)_omega lt.eq H \( B \)_omega - H \( B \| X \)_omega$。观察到 $H \( B \| U X \)_omega = H \( B \| X \)_omega$，即可以计算出这两个条件熵都等于 
#eqn("13.114",[$ ∑_x [lambda p_X \( x \) + (1 - lambda) q_X \( x \)] H \( cal(N) \( rho^x \) \) . $])
 因此，凹性陈述变为 $H \( B \| U \)_omega lt.eq H \( B \)_omega$， 这是量子熵凹性的直接结果。 ]


当输入分布固定时，Holevo 信息#idxterm("通道的Holevo信息！凹性")作为信号态的函数是凸的。


#thmbox("定理", "13.3.4", none)[ Holevo 信息 $I \( X \; B \)$ 在输入分布固定时对于信号态是凸的，意思是 
#eqn("13.115",[$ lambda I \( X \; B \)_sigma + (1 - lambda) I \( X \; B \)_tau gt.eq I \( X \; B \)_omega \, $])
 其中 $sigma_(X B)$ 和 $tau_(X B)$ 的形式为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( sigma^x \) \,$], text(size: 9.2pt)[(13.116)],
  [$tau_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( tau^x \) \,$], text(size: 9.2pt)[(13.117)]
)
]
 且 $omega_(X B)$ 是态 $sigma_(X B)$ 和 $tau_(X B)$ 的混合形式，形式为 
#eqn("13.118",[$ omega_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( lambda sigma^x + (1 - lambda) tau^x \) \, $])
 其中 $0 lt.eq lambda lt.eq 1$。 ]



#proofblock[设 $omega_(X U B)$ 为状态 
#eqn("13.119",[$ omega_(X U B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ [lambda \| 0 chevron.r chevron.l 0 \|_U ⊗ cal(N) \( sigma^x \) + (1 - lambda) \| 1 chevron.r chevron.l 1 \|_U ⊗ cal(N) \( tau^x \)] . $])
 注意到 $"Tr"_U {omega_(X U B)} = omega_(X B)$。那么输入状态的凸性等价于以下陈述 $I \( X \; B \| U \)_omega gt.eq I \( X \; B \)_omega$。考虑 $I \( X \; B \| U \)_omega = I \( X \; B U \)_omega - I \( X \; U \)_omega$，根据量子互信息的链式法则。由于输入分布 $p_X \( x \)$ 是固定的，$X$ 与凸性变量 $U$ 之间不存在相关性，因此 $I \( X \; U \)_omega = 0$。因此，上述不等式等价于 $I \( X \; B U \)_omega gt.eq I \( X \; B \)_omega$，这可由量子数据处理不等式得出。 ]


在上面的两个定理中，我们已经证明了 Holevo 信息是凹的还是凸的，这取决于信号态还是输入分布是固定的。因此，随着信道输入维度的增大，一般量子信道的 Holevo 信息的计算变得困难，因为 Holevo 信息的局部最大值不一定是全局最大值。然而，如果信道具有经典输入和量子输出，计算 Holevo 信息就很简单，因为唯一的输入参数是输入分布，我们已经证明 Holevo 信息是输入分布的凹函数。



=== 13.4　量子信道的互信息



我们现在考虑一个量度量子通道保留量子相关性的能力的方法。我们得出这个量度的方法类似于之前看到的方法。爱丽丝在她的实验室中准备一些纯量子态，并将系统输入到量子通道——这个传输产生了如下的双体状态：量子互信息是一种衡量状态中存在的相关性的静态方法。为了最大化量子通道能够建立的相关性，爱丽丝应当针对她可以输入通道的所有可能的纯态最大化量子互信息。这个过程导致了量子通道互信息的定义：

量子通道的互信息对应于一个重要的操作任务，这一点从上述讨论中并不是特别明显。假设 Alice 和 Bob 共享无限的双体纠缠，无论他们希望以何种形式，并且假设他们能够使用大量独立的通道 $cal(N)_(A' arrow.r B)$ 实例。然后，通道的互信息对应于他们在这种环境下可以传输的最大经典信息量。这个情景是第 6 章中超密编码协议的有噪声类比（回想第 6.4 节的讨论）。通过量子隐形传态，他们可以传输的最大量量子信息是通道互信息的一半。我们将在第 21 章讨论如何严格证明这些陈述。



==== 13.4.1　Additivity



鉴于霍尔沃信息不是可加的，可能几乎没有理由期望量子信道的量子互信息是可加的。但也许令人惊讶的是，量子信道的互信息确实是可加的！这一结果意味着我们完全理解了这种信息吞吐量的度量，也意味着我们理解了与其对应的操作任务（前一节讨论的辅助纠缠经典编码）。

我们可能会直观地尝试通过这个操作任务来解释这种现象——爱丽丝和鲍勃的终端之间已经共享了无限的纠缠，因此信道输入端的纠缠相关性不会像霍尔沃信息那样产生任何超加性效应。这种解释有些粗略，但也许加性证明最能解释为什么加性成立。证明中的关键工具是互信息的链式法则，以及一次熵的次可加性应用（推论 11.8.1）。图 13.5 展示了对应量子信道互信息加性分析的情景。
#fig("13.5", [该图显示了确定两个量子信道$cal(N)_1$和$cal(N)_2$的互信息是否可加的情景。可加性问题等价于量子信道输入之间的量子关联是否能够增强两个量子信道的互信息。定理13.4.1中陈述的结果是，对于任意两个量子信道，互信息是可加的，因此量子关联不能增强它。])[#image("/figures/F07207.png", width: 64%)]



#thmbox("定理", "13.4.1", [量子信道互信息的可加性])[ 设 $cal(N)$ 和 $cal(M)$ 为任意量子信道。则张量积信道 $cal(N) ⊗ cal(M)$ 的互信息等于它们各自互信息的和：
#eqn("13.122",[$ I \( cal(N) ⊗ cal(M) \) = I \( cal(N) \) + I \( cal(M) \) . $])


]



#proofblock[我们首先证明平凡的不等式 $I \( cal(N) ⊗ cal(M) \) gt.eq I \( cal(N) \) + I \( cal(M) \)$。令 $phi.alt_(A_1 A'_1)$ 和 $psi_(A_2 A'_2)$ 为分别最大化各自互信息 $I \( cal(N) \)$ 和 $I \( cal(M) \)$ 的状态。令 
#eqn("13.123",[$ rho_(A_1 A_2 B_1 B_2) ≡ \( cal(N)_(A'_1 arrow.r B_1) ⊗ cal(M)_(A'_2 arrow.r B_2) \) \( phi.alt_(A_1 A'_1) ⊗ psi_(A_2 A'_2) \) . $])
   注意到状态 $rho_(A_1 A_2 B_1 B_2)$ 是在最大化 $I \( cal(N) ⊗ cal(M) \)$ 时所需形式的一种特定状态，通过取 $A ≡ A_1 A_2$。那么以下成立 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( cal(N) \) + I \( cal(M) \)$], [$= I \( A_1 \; B_1 \)_(cal(N) \( phi.alt \)) + I \( A_2 \; B_2 \)_(cal(M) \( psi \))$], text(size: 9.2pt)[(13.124)],
  [$$], [$= I \( A_1 A_2 \; B_1 B_2 \)_rho$], text(size: 9.2pt)[(13.125)],
  [$$], [$lt.eq I \( cal(N) ⊗ cal(M) \) .$], text(size: 9.2pt)[(13.126)]
)
]
 第一个等号是通过对最大化状态 $phi.alt_(A_1 A'_1)$ 和 $psi_(A_2 A'_2)$ 的互信息 $I \( cal(N) \)$ 和 $I \( cal(M) \)$ 进行计算得到的。第二个等号来自互信息对于张量积状态是可加的 (习题 11.6.8)。最后的不等式成立，因为输入状态 $phi.alt_(A_1 A'_1) ⊗ psi_(A_2 A'_2)$ 是更一般形式 $phi.alt_(A A'_1 A'_2)$ 的一种特定输入状态，这种形式在最大化张量积信道 $cal(N) ⊗ cal(M)$ 的量子互信息时所需。

我们现在证明非平凡的不等式 $I \( cal(N) ⊗ cal(M) \) lt.eq I \( cal(N) \) + I \( cal(M) \)$。设 $phi.alt_(A A'_1 A'_2)$ 为最大化互信息 $I \( cal(N) ⊗ cal(M) \)$ 的状态，并且设 
#eqn("13.127",[$ rho_(A B_1 B_2) ≡ \( cal(N)_(A'_1 arrow.r B_1) ⊗ cal(M)_(A'_2 arrow.r B_2) \) \( phi.alt_(A A'_1 A'_2) \) \, $])
。 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( cal(N) ⊗ cal(M) \)$], [$= I \( A \; B_1 B_2 \)_rho$], text(size: 9.2pt)[(13.128)],
  [$$], [$= I \( A \; B_1 \)_rho + I \( A B_1 \; B_2 \)_rho - I \( B_1 \; B_2 \)_rho$], text(size: 9.2pt)[(13.129)],
  [$$], [$lt.eq I \( A \; B_1 \)_rho + I \( A B_1 \; B_2 \)_rho$], text(size: 9.2pt)[(13.130)],
  [$$], [$lt.eq I \( cal(N) \) + I \( cal(M) \) .$], text(size: 9.2pt)[(13.131)]
)
]
 第一个等号来自（13.121）中 $I \( cal(N) ⊗ cal(M) \)$ 的定义，并在最大化状态 $phi.alt$ 上评估 $I \( A \; B_1 B_2 \)$。第二个等号通过展开量子互信息得到，使用习题 11.7.1。第一个不等号成立是因为 $I \( B_1 \; B_2 \)_rho gt.eq 0$。最后一个不等号成立是因为 $I \( A \; B_1 \)_rho lt.eq I \( cal(N) \)$ 和 $I \( A B_1 \; B_2 \)_rho lt.eq I \( cal(M) \)$，此处我们应用了习题 13.4.4 的结果，以及 $A$ 系统扩展了 $A_1$ 系统，该系统是通道 $cal(N)$ 的输入，并且 $A B_1$ 系统扩展了 $A_2$ 系统，该系统是通道 $cal(M)$ 的输入。 ]



#thmbox("推论", "13.4.1", none)[ 量子信道 $cal(N)$ 的正规化互信息等于其互信息：
#eqn("13.132",[$ I_("reg") \( cal(N) \) = I \( cal(N) \) . $])


]



#proofblock[这个性质的证明使用了与推论 13.1.1 中相同的归纳论证，并利用了上面定理 13.4.1 中的可加性性质。 ]



#exer("13.4.1")[ 设 $rho_(X A B)$ 表示以下形式的态：
#eqn("13.133",[$ rho_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N)_(A' arrow.r B) \( phi.alt_(A A')^x \) . $])
 考虑量子通道互信息的以下交替定义：
#eqn("13.134",[$ I_("alt") \( cal(N) \) ≡ max_(rho_(X A B)) I \( A X \; B \) \, $])
 其中最大化是针对形式为 $rho_(X A B)$ 的态进行的。 证明 
#eqn("13.135",[$ I_("alt") \( cal(N) \) = I \( cal(N) \) . $])


]



#exer("13.4.2")[ 计算具有去相干参数$med p$的去相干信道的互信息。 ]



#exer("13.4.3")[ 计算一个擦除信道的互信息，擦除参数为$med epsilon$。 ]



#exer("13.4.4")[设 $cal(N)_(A' arrow.r B)$ 为一个量子信道。证明在确定量子信道的互信息时，只考虑纯态 $phi.alt_(A A')$ 是足够的。也就是说，在优化任务中不需要考虑混合态 $rho_(A A')$，因为 
#eqn("13.136",[$ max_(phi.alt_(A A')) I \( A \; B \)_(cal(N) \( phi.alt \)) = max_(rho_(A A')) I \( A \; B \)_(cal(N) \( rho \)) . $])
 （提示：考虑纯化并使用量子数据处理不等式。） ]




==== 13.4.2　优化量子通道的互信息



我们现在展示量子信道的互信息作为输入态的函数是凹的。这个结果使我们能够使用标准的凸优化技术来计算这个量。


#thmbox("定理", "13.4.2", none)[ 互信息$I \( A \; B \)$是凹的 在输入状态下，即
#eqn("13.137",[$ ∑_x p_X \( x \) I \( A \; B \)_(rho_x) lt.eq I \( A \; B \)_sigma \, $])
 其中$rho_(A B)^x ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A')^x \)$、$sigma_(A') ≡ ∑_x p_X \( x \) rho_(A')^x$、$phi.alt_(A A')$是$sigma_(A')$和$sigma_(A B) ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$的纯化。 ]



#proofblock[设 $rho_(X A B E)$ 为下列经典-量子态：
#eqn("13.138",[$ rho_(X A B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi.alt_(A A')^x \) \, $])
 其中 $U_(A' arrow.r B E)^(cal(N))$ 是通道的等距扩展。 考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_x p_X \( x \) I \( A \; B \)_(rho_x)$], [$= I \( A \; B \| X \)_rho$], text(size: 9.2pt)[(13.139)],
  [$$], [$= H \( A \| X \)_rho + H \( B \| X \)_rho - H \( A B \| X \)_rho$], text(size: 9.2pt)[(13.140)],
  [$$], [$= H \( B E \| X \)_rho + H \( B \| X \)_rho - H \( E \| X \)_rho$], text(size: 9.2pt)[(13.141)],
  [$$], [$= H \( B \| E X \)_rho + H \( B \| X \)_rho$], text(size: 9.2pt)[(13.142)],
  [$$], [$lt.eq H \( B \| E \)_rho + H \( B \)_rho$], text(size: 9.2pt)[(13.143)],
  [$$], [$= H \( B \| E \)_sigma + H \( B \)_sigma$], text(size: 9.2pt)[(13.144)],
  [$$], [$= I \( A \; B \)_sigma .$], text(size: 9.2pt)[(13.145)]
)
]
 第一个等号成立是因为在 $I \( A \; B \| X \)_rho$ 中的条件系统 $X$ 是经典的。 第二个等号通过展开量子互信息得到。 第三个等号成立是因为在条件于 $X$ 时，$A B E$ 上的状态是纯态。 第四个等号由条件量子熵的定义得到。 该不等式来自量子熵的强次可加性和凹性。 等号通过检查状态 $sigma$ 的定义得到，最后一个等号成立是因为系统 $A B E$ 上的状态是纯态。 ]




=== 13.5　量子信道的相干信息



本节介绍了一种替代的、重要的量度量子信道保持量子关联能力的方法：信道的相干信息。我们得到这一量度的方法类似于我们得到量子信道互信息的方法。爱丽丝准备一个纯态，并将该系统输入一个量子信道。这次传输导致了一个双体态，其中 由信道产生的态的相干信息如下，从而引出了我们的下一个定义。


#thmbox("定义", "13.5.1", [量子通道的相干信息])[量子通道的相干信息$Q \( cal(N) \)$是相对于所有输入纯态的相干信息的最大值：
#eqn("13.147",[$ Q \( cal(N) \) ≡ max_(phi.alt_(A A')) I \( A chevron.r B \)_rho . $])


]


量子信道的相干信息对应于一个重要的操作任务（可能是量子信息中最重要的任务）。它是爱丽丝向鲍勃传输量子信息容量的一个良好下界，但在某些特殊情况下，它实际上等于量子信道的这种量子通信容量。我们在第 24 章中证明了这些结果。


#exer("13.5.1")[ 设 $I_c \( rho \, cal(N) \)$ 表示当状态 $rho$ 作为输入时，信道 $cal(N)$ 的相干信息：
#eqn("13.148",[$ I_c \( rho \, cal(N) \) ≡ H \( cal(N) \( rho \) \) - H \( cal(N)^c \( rho \) \) \, $])
 其中 $cal(N)^c$ 是原信道 $cal(N)$ 的互补信道。证明 
#eqn("13.149",[$ Q \( cal(N) \) = max_rho I_c \( rho \, cal(N) \) . $])
 上述右边表达式的另一种等效写法是 
#eqn("13.150",[$ max_(phi.alt_(A A')) [H \( B \)_psi - H \( E \)_psi] \, $])
 其中 $\| psi chevron.r_(A B E) ≡ U_(A' arrow.r B E)^(cal(N)) \| phi.alt chevron.r_(A A')$ 和 $U_(A' arrow.r B E)^(cal(N))$ 是信道 $cal(N)$ 的等距扩展。 ]


下列性质指出，一个信道的相干信息总是非负的，即使任何给定状态的相干信息有时可能为负。


#thmbox("性质", "13.5.1", [量子通道相干信息的非负性])[量子通道 $cal(N)$ 的相干信息 $Q \( cal(N) \)$ 是非负的：#idxterm("连贯的信息！一个频道！积极性") 
#eqn("13.151",[$ Q \( cal(N) \) gt.eq 0 . $])


]



#proofblock[我们可以选择输入态 $phi.alt_(A A')$ 为形如 $psi_A ⊗ phi_(A')$ 的乘积态。该态的相干信息为零：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A chevron.r B \)_(psi ⊗ cal(N) \( phi \))$], [$= H \( B \)_(cal(N) \( phi \)) - H \( A B \)_(psi ⊗ cal(N) \( phi \))$], text(size: 9.2pt)[(13.152)],
  [$$], [$= H \( B \)_(cal(N) \( phi \)) - H \( A \)_psi - H \( B \)_(cal(N) \( phi \))$], text(size: 9.2pt)[(13.153)],
  [$$], [$= 0 .$], text(size: 9.2pt)[(13.154)]
)
]
 第一个等号是通过对乘积态计算相干信息得到的。第二个等号是因为 $A B$ 上的态是乘积态。最后一个等号是因为 $A$ 上的态是纯态。 随后，非负性成立，因为一个信道的相干信息只能大于或等于这个值，考虑到它涉及对所有输入态的最大化，而上述态只是一个特定的输入态。 ]




==== 13.5.1　部分通道连贯信息的加法



量子通道的相干信息#idxterm("相干信息！一个信道的！可降级信道的可加性")通常对于任意量子通道不是可加的。人们可能会认为这种情况不太理想，但这意味着量子香农理论比其经典对应理论更加丰富。试图理解为什么以及如何这个量不是可加的，已经导致了许多突破（见第 24.8 节）。

_可降解_量子信道#idxterm("可降解信道")构成了一类特殊的信道，其相干信息是可加的。这些信道具有一种类似于第 13.2 节中降级窃听信道的性质。要理解这一性质，请回想任何量子信道$cal(N)_(A' arrow.r B)$都有一个互补信道$cal(N)_(A' arrow.r E)^c$，其实现方法是考虑信道的等距扩展并对 Bob 的系统进行迹运算。


#thmbox("定义", "13.5.2", [可降解量子通道])[如果存在降解通道，则量子通道$cal(N)_(A' arrow.r B)$是可降解的。 $cal(D)_(B arrow.r E)$ 使得
#eqn("13.155",[$ cal(N)_(A' arrow.r E)^c \( rho_(A') \) = cal(D)_(B arrow.r E) \( cal(N)_(A' arrow.r B) \( rho_(A') \) \) \, $])
 对于任意输入状态$rho_(A')$，其中$cal(N)_(A' arrow.r E)^c$是$cal(N)_(A' arrow.r B)$互补的通道。 ]


可降解量子信道的直觉是，从 Alice 到 Eve 的信道比从 Alice 到 Bob 的信道更嘈杂，也就是说，Bob 可以通过对他的系统施加一个降解信道来模拟到 Eve 的信道。用于分析可加性的图像与图 13.5 中的相同。

也存在抗降解信道，其定义方式相反：


#thmbox("定义", "13.5.3", [不可降解量子信道])[#idxterm("不可降解通道")如果存在一个降解信道$cal(D)_(E arrow.r B)$使得
#eqn("13.156",[$ cal(D)_(E arrow.r B) \( cal(N)_(A' arrow.r E)^c \( rho_(A') \) \) = cal(N)_(A' arrow.r B) \( rho_(A') \) \, $])
，则一个量子信道$cal(N)_(A' arrow.r B)$是不可降解的。 对于任何输入态$rho_(A')$，其中$cal(N)_(A' arrow.r E)^c$是$cal(N)_(A' arrow.r B)$的互补信道。 ]



#thmbox("定理", "13.5.1", [可降量子信道的可加性])[#idxterm("可降解信道")设$med cal(N)$和$cal(M)$为任何可降量子信道。则张量积信道$cal(N) ⊗ cal(M)$的相干信息是它们各自相干信息的和：
#eqn("13.157",[$ Q \( cal(N) ⊗ cal(M) \) = Q \( cal(N) \) + Q \( cal(M) \) . $])


]



#proofblock[我们将不等式 $Q \( cal(N) ⊗ cal(M) \) gt.eq Q \( cal(N) \) + Q \( cal(M) \)$ 的证明留作下面的习题 13.5.3，同时我们来证明当量子通道 $cal(N)$ 和 $cal(M)$ 可降解时成立的非平凡不等式 $Q \( cal(N) ⊗ cal(M) \) lt.eq Q \( cal(N) \) + Q \( cal(M) \)$。考虑一个纯态 $phi.alt_(A A'_1 A'_2)$，作为两个量子通道的输入。令 $U_(A'_1 arrow.r B_1 E_1)^(cal(N))$ 表示第一个通道的等距扩展，令 $U_(A'_2 arrow.r B_2 E_2)^(cal(M))$ 表示第二个通道的等距扩展。令
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(A B_1 E_1 A'_2)$], [$≡ U^(cal(N)) phi.alt (U^(cal(N)))^dagger \,$], text(size: 9.2pt)[(13.158)],
  [$theta_(A A'_1 B_2 E_2)$], [$≡ U^(cal(M)) phi.alt (U^(cal(M)))^dagger \,$], text(size: 9.2pt)[(13.159)],
  [$rho_(A B_1 E_1 B_2 E_2)$], [$≡ (U^(cal(N)) ⊗ U^(cal(M))) phi.alt ((U^(cal(N)))^dagger ⊗ (U^(cal(M)))^dagger) .$], text(size: 9.2pt)[(13.160)]
)
]
 我们需要证明在两个通道都是可降解的情况下 $Q \( cal(N) ⊗ cal(M) \) = Q \( cal(N) \) + Q \( cal(M) \)$。此外，令 $rho_(A B_1 E_1 B_2 E_2)$ 为一个使 $Q \( cal(N) ⊗ cal(M) \)$ 最大化的状态。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Q \( cal(N) ⊗ cal(M) \)$], [$= I \( A chevron.r B_1 B_2 \)_rho$], text(size: 9.2pt)[(13.161)],
  [$$], [$= H \( B_1 B_2 \)_rho - H \( A B_1 B_2 \)_rho$], text(size: 9.2pt)[(13.162)],
  [$$], [$= H \( B_1 B_2 \)_rho - H \( E_1 E_2 \)_rho$], text(size: 9.2pt)[(13.163)],
  [$$], [$= H \( B_1 \)_rho - H \( E_1 \)_rho + H \( B_2 \)_rho - H \( E_2 \)_rho$], text(size: 9.2pt)[],
  [$$], [$- [I \( B_1 \; B_2 \)_rho - I \( E_1 \; E_2 \)_rho]$], text(size: 9.2pt)[(13.164)],
  [$$], [$lt.eq H \( B_1 \)_rho - H \( E_1 \)_rho + H \( B_2 \)_rho - H \( E_2 \)_rho$], text(size: 9.2pt)[(13.165)],
  [$$], [$= H \( B_1 \)_sigma - H \( A A'_2 B_1 \)_sigma + H \( B_2 \)_theta - H \( A A'_1 B_2 \)_theta$], text(size: 9.2pt)[(13.166)],
  [$$], [$= I \( A A'_2 chevron.r B_1 \)_sigma + I \( A A'_1 chevron.r B_2 \)_theta$], text(size: 9.2pt)[(13.167)],
  [$$], [$lt.eq Q \( cal(N) \) + Q \( cal(M) \) .$], text(size: 9.2pt)[(13.168)]
)
]
 第一个等号根据 $Q \( cal(N) ⊗ cal(M) \)$ 的定义以及因为我们将 $rho$ 设置为一个使张量积通道相干信息最大化的状态而成立。第二个等号由此得出 根据相干信息的定义，第三个等式成立是因为状态$rho$在系统$A B_1 E_1 B_2 E_2$上是纯态。第四个等式成立是通过展开上一行的熵。第一个不等式成立是因为从$B_1$到$E_1$以及从$B_2$到$E_2$存在退化通道，这使我们可以应用量子数据处理不等式得到$I \( B_1 \; B_2 \)_rho gt.eq I \( E_1 \; E_2 \)_rho$。第五个等式成立是因为在给定的约化系统上，$rho$、$sigma$和$theta$的熵相等，并且状态$sigma$在系统$A A'_2 B_1 E_1$上是纯态，状态$theta$在系统$A A'_1 B_2 E_2$上是纯态。最后一个等式成立是根据相干信息的定义，最终的不等式成立是因为相干信息小于它们各自的值。 对所有可能输入状态进行最大化。]



#thmbox("推论", "13.5.1", none)[ 可降级#idxterm("可降解信道")量子通道的正则化相干信息等于其相干信息：$Q_("reg") \( cal(N) \) = Q \( cal(N) \)$。 ]



#proofblock[这个性质的证明使用了与推论 13.1.1 中相同的归纳论证，并利用了上面定理 13.5.1 中的可加性性质。 ]



#exer("13.5.2")[ #idxterm("可降解信道")考虑量子擦除信道，其中擦除参数 $epsilon ∈ [0 \, 1 \/ 2]$。找到降级该信道的信道，再现从输入到环境的信道。 ]



#exer("13.5.3")[证明张量积信道 $cal(N) ⊗ cal(M)$ 的相干信息从不小于它们各自相干信息的和：$Q \( cal(N) ⊗ cal(M) \) gt.eq Q \( cal(N) \) + Q \( cal(M) \)$。 ]



#exer("13.5.4")[#idxterm("可降解信道")利用相对熵的单调性证明相干信息为 可降解通道的次加法：$Q \( cal(N) \) + Q \( cal(M) \) gt.eq Q \( cal(N) ⊗ cal(M) \)$。 ]



#exer("13.5.5")[ 考虑一个称为反相干信息的量：
#eqn("13.169",[$ Q_("rev") \( cal(N) \) ≡ max_(phi.alt_(A A')) I \( B chevron.r A \)_omega \, $])
 其中 $omega_(A B) ≡ cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$。证明反向相干信息与 相加 对于任意量子通道$cal(N)$和$cal(M)$： $Q_("rev") \( cal(N) ⊗ cal(M) \) = Q_("rev") \( cal(N) \) + Q_("rev") \( cal(M) \)$。 ]



#exer("13.5.6")[ 证明一个反可降解信道的#idxterm("不可降解通道")相干信息等于零。（提示：考虑使用习题 11.6.6 中的恒等式。） ]



#exer("13.5.7")[ 证明一个#idxterm("纠缠破坏信道")纠缠破坏信道是反可降解的。 ]




==== 13.5.2　优化连贯信息



我们想要确定最大化量子信道的相干信息有多困难。对于一般信道，这个问题是困难的，但对于可降解#idxterm("可降解信道")量子信道的类，它却是直接的。下面的定理 13.5.2 陈述了可降解量子信道$cal(N)$的相干信息$Q \( cal(N) \)$的一个重要性质，这使我们能够回答这个问题。该定理指出，可降解量子信道的相干信息$Q \( cal(N) \)$是对输入密度算符$rho_(A')$的一个凹函数，我们就是在这个密度算符上进行最大化。特别地，这一结果意味着相干信息$Q \( cal(N) \)$的局部最大值就是全局最大值，因为密度算符的集合是凸的，因此优化问题是一个可以直接计算的问题 利用凸优化方法。下面的定理利用了习题 13.5.1 中对信道相干信息的刻画。


#thmbox("定理", "13.5.2", none)[ 假设一个量子通道 $cal(N)$ 是可降解的。#idxterm("可降解信道") 那么相干信息$I_c (rho \, cal(N))$为 输入密度算符中的凹面：
#eqn("13.170",[$ ∑_x p_X \( x \) I_c \( rho_x \, cal(N) \) lt.eq I_c (∑_x p_X \( x \) rho_x \, cal(N)) \, $])
 其中 $p_X \( x \)$ 是一个概率密度函数，每个 $rho_x$ 是一个 密度算符。 ]



#proofblock[考虑以下状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma_(X B)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(N) \( rho_x \) \,$], text(size: 9.2pt)[(13.171)],
  [$theta_(X E)$], [$≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ (cal(T) compose cal(N)) (rho_x) \,$], text(size: 9.2pt)[(13.172)]
)
]
 其中 $cal(T)$ 是通道 $cal(N)$ 的退化通道，因此 $cal(T) compose cal(N) = cal(N)^c$。然后以下命题成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( X \; B \)_sigma$], [$gt.eq I \( X \; E \)_theta$], text(size: 9.2pt)[(13.173)],
  [$therefore H \( B \)_sigma - H \( B \| X \)_sigma$], [$gt.eq H \( E \)_theta - H \( E \| X \)_theta$], text(size: 9.2pt)[(13.174)],
  [$therefore H \( B \)_sigma - H \( E \)_theta$], [$gt.eq H \( B \| X \)_sigma - H \( E \| X \)_theta$], text(size: 9.2pt)[(13.175)]
)
]

#eqmulti("13.176",[$ therefore H (cal(N) (∑_x p_X \( x \) rho_x)) - H (cal(N)^c (∑_x p_X \( x \) rho_x))\
gt.eq ∑_x p_X \( x \) [H (cal(N) \( rho_x \)) - H (cal(N)^c \( rho_x \))] $])

#eqn("13.177",[$ therefore I_c (∑_x p_X \( x \) rho_x \, cal(N)) gt.eq ∑_x p_X \( x \) I_c (rho_x \, cal(N)) . $])
 第一个命题是关键命题，它由量子数据处理不等式以及映射 $cal(T)$ 将 Bob 的状态退化为 Eve 的状态这一事实推导得到。第二个和第三个命题由量子互信息的定义以及重新排列熵推导得到。第四个命题通过将密度算符代入前一命题中的熵得到。最后一个命题根据习题 13.5.1 中相干信息的另一种定义得到。 ]




=== 13.6　量子信道的私人信息



量子通道的私有信息#idxterm("量子通道的私人信息")是我们在本章考虑的最后一个信息度量。爱丽丝希望与鲍勃建立经典关联，但不希望通道的环境能够访问这些经典关联。她准备的集合类似于我们为霍列沃信息考虑的集合。她准备的集合的期望密度算符是一个形如
#eqn("13.178",[$ rho_(X A') ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A')^x . $])
的经典–量子态。将$A'$系统通过量子通道$cal(N)$的一个等距扩展$U_(A' arrow.r B E)^(cal(N))$发送，会得到一个状态$rho_(X B E)$。她能够与鲍勃建立的私有经典关联的一个良好度量是她能够与鲍勃建立的经典关联减去伊芙能够获得的经典关联的差值： $I \( X \; B \)_rho - I \( X \; E \)_rho$，引出我们的下一个定义（第23章讨论与该信息量对应的操作任务）。


#thmbox("定义", "13.6.1", [量子通道的私人信息])[私人信息 $P \( cal(N) \)$ ⟧ 的量子信道$cal(N)$定义如下：
#eqn("13.179",[$ P \( cal(N) \) ≡ max_(rho_(X A')) I \( X \; B \)_rho - I \( X \; E \)_rho \, $])
 其中，对于所有形如 的状态，最大化为 （13.178）并评估熵量 关于国家 $cal(U)_(A' arrow.r B E)^(cal(N)) \( rho_(X A') \)$。 ]



#thmbox("性质", "13.6.1", none)[ 量子信道$cal(N)$的私人信息$P \( cal(N) \)$是非负的：
#eqn("13.180",[$ P \( cal(N) \) gt.eq 0 . $])


]



#proofblock[我们可以选择输入态 $rho_(X A')$ 为形式为 $\| 0 chevron.r chevron.l 0 \|_X ⊗ psi_(A')$ 的态，其中 $psi_(A')$ 是纯的。输出态的私人信息消失
#eqn("13.181",[$ I \( X \; B \)_(\| 0 chevron.r chevron.l 0 \| ⊗ cal(N) \( psi \)) - I \( X \; E \)_(\| 0 chevron.r chevron.l 0 \| ⊗ cal(N)^c \( psi \)) = 0 . $])
。 这个等式仅通过对上述态计算两个互信息就能得到。由于信道的私人信息涉及对所有输入态的最大化，而上述态是一个特定的输入态，因此上述性质成立。 ]


规范化的私人信息如下：
#eqn("13.182",[$ P_("reg") \( cal(N) \) = lim_(n arrow.r oo) 1 / n P \( cal(N)^(⊗ n) \) . $])




==== 13.6.1　私人信息与连贯信息



量子通道的私人信息与该通道的相干信息有特殊的关系。它总是至少与相干信息一样大 对于某些信道，它等于该信道。以下定理陈述了前面的不等式，下一定理则陈述了#idxterm("可降解信道")可退化量子信道的等价性。


#thmbox("定理", "13.6.1", none)[ 任何量子信道 $cal(N)$ 的私人信息 $P \( cal(N) \)$ 永远不小于其相干信息 $Q \( cal(N) \)$:
#eqn("13.183",[$ Q \( cal(N) \) lt.eq P \( cal(N) \) . $])


]



#proofblock[我们可以通过几个步骤来看到这个关系。考虑一个纯态 $phi.alt_(A A')$，其使相干信息 $Q \( cal(N) \)$ 最大化，并且令 $phi.alt_(A B E)$ 表示将 $A'$ 系通过信道 $cal(N)$ 的等距扩展 $U_(A' arrow.r B E)^(cal(N))$ 后产生的状态。令 $phi.alt_(A')$ 表示该状态在 $A'$ 系的约化。假设它具有如下谱分解：
#eqn("13.184",[$ phi.alt_(A') = ∑_x p_X \( x \) \| phi.alt_x chevron.r chevron.l phi.alt_x \|_(A') . $])
 我们可以创建一个增强的经典–量子状态，将一个经典变量与索引 $x$ 关联：
#eqn("13.185",[$ sigma_(X A') ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| phi.alt_x chevron.r chevron.l phi.alt_x \|_(A') . $])
 令 $sigma_(X B E)$ 表示将 $A'$ 系通过信道 $cal(N)$ 的等距扩展 $U_(A' arrow.r B E)^(cal(N))$ 后产生的状态。则以下不等式链成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Q \( cal(N) \)$], [$= I \( A chevron.r B \)_phi.alt$], text(size: 9.2pt)[(13.186)],
  [$$], [$= H \( B \)_phi.alt - H \( E \)_phi.alt$], text(size: 9.2pt)[(13.187)],
  [$$], [$= H \( B \)_sigma - H \( E \)_sigma$], text(size: 9.2pt)[(13.188)],
  [$$], [$= H \( B \)_sigma - H \( B \| X \)_sigma - H \( E \)_sigma + H \( B \| X \)_sigma$], text(size: 9.2pt)[(13.189)],
  [$$], [$= I \( X \; B \)_sigma - H \( E \)_sigma + H \( E \| X \)_sigma$], text(size: 9.2pt)[(13.190)],
  [$$], [$= I \( X \; B \)_sigma - I \( X \; E \)_sigma$], text(size: 9.2pt)[(13.191)],
  [$$], [$lt.eq P \( cal(N) \) .$], text(size: 9.2pt)[(13.192)]
)
]
 第一个等号来自对 状态 $phi.alt_(A B E)$ 最大化了该信道的相干信息。第二个等式成立是因为状态 $phi.alt_(A B E)$ 是纯的。第三个等式成立是根据（13.185）中 $sigma_(X B E)$ 的定义及其与 $phi.alt_(A B E)$ 的关系。第四个等式是通过加上并减去 $H \( B \| X \)_sigma$ 得到的，接下来的等式是根据互信息 $I \( X \; B \)_sigma$ 的定义得出的。 当以 $X$ 为条件时，系统 $B$ 和 $E$ 上的 $sigma_(X B E)$ 状态是纯态这一事实。最后的等式来自于互信息的定义 $I \( X \; E \)_sigma$。最终不等式得出，因为状态$sigma_(X B E)$是（13.178）中形如某的特定状态，而$P \( cal(N) \)$涉及对所有该形态的极大化。]



#thmbox("定理", "13.6.2", none)[ 假设一个量子通道 $cal(N)$ 可降解 #idxterm("可降解信道")。 则其私有信息 $P \( cal(N) \)$ 等于其相干信息 $Q \( cal(N) \)$：
#eqn("13.193",[$ P \( cal(N) \) = Q \( cal(N) \) . $])


]



#proofblock[我们证明可降解量子通道的$P \( cal(N) \) lt.eq Q \( cal(N) \)$不等式，因为我们已经证明了对任意量子通道$cal(N)$，$Q \( cal(N) \) lt.eq P \( cal(N) \)$成立。考虑一个经典-量子状态$rho_(X B E)$，它是通过通道的同构延拓$U_(A' arrow.r B E)^(cal(N))$传输状态（13.178）中的$A'$系统而产生的。进一步假设该状态最大化了$P \( cal(N) \)$。我们可以对集合中的每个$rho_(A')^x$取谱分解如下：
#eqn("13.194",[$ rho_(A')^x = ∑_y p_(Y \| X) \( y \| x \) psi_(A')^(x \, y) \, $])
，其中每个状态$psi_(A')^(x \, y)$都是纯态。我们可以构造如下$rho_(X B E)$状态的扩展：
#eqn("13.195",[$ sigma_(X Y B E) ≡ ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| y chevron.r chevron.l y \|_Y ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( psi_(A')^(x \, y) \) . $])
。那么以下不等式链成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$P \( cal(N) \)$], [$= I \( X \; B \)_rho - I \( X \; E \)_rho$], text(size: 9.2pt)[(13.196)],
  [$$], [$= I \( X \; B \)_sigma - I \( X \; E \)_sigma$], text(size: 9.2pt)[(13.197)],
  [$$], [$= I \( X Y \; B \)_sigma - I \( Y \; B \| X \)_sigma - [I \( X Y \; E \)_sigma - I \( Y \; E \| X \)_sigma]$], text(size: 9.2pt)[(13.198)],
  [$$], [$= I \( X Y \; B \)_sigma - I \( X Y \; E \)_sigma - [I \( Y \; B \| X \)_sigma - I \( Y \; E \| X \)_sigma] .$], text(size: 9.2pt)[(13.199)]
)
]
。第一个等号根据$P \( cal(N) \)$的定义成立，并且因为我们将$rho$设为使其最大化的状态。第二个等号成立是因为$rho_(X B E) = "Tr"_Y {sigma_(X Y B E)}$。 第三个等式来源于量子互信息的链式法则。第四个等式来源于熵的重新排列。继续，
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lt.eq I \( X Y \; B \)_sigma - I \( X Y \; E \)_sigma$], text(size: 9.2pt)[(13.200)],
  [$$], [$= H \( B \)_sigma - H \( B \| X Y \)_sigma - H \( E \)_sigma + H \( E \| X Y \)_sigma$], text(size: 9.2pt)[(13.201)],
  [$$], [$= H \( B \)_sigma - H \( B \| X Y \)_sigma - H \( E \)_sigma + H \( B \| X Y \)_sigma$], text(size: 9.2pt)[(13.202)],
  [$$], [$= H \( B \)_sigma - H \( E \)_sigma$], text(size: 9.2pt)[(13.203)],
  [$$], [$lt.eq Q \( cal(N) \) .$], text(size: 9.2pt)[(13.204)]
)
]
 第一个不等式（关键的一步）成立是因为存在一个从 $B$ 到 $E$ 的退化信道，因此量子数据处理不等式意味着 $I \( Y \; B \| X \)_sigma gt.eq I \( Y \; E \| X \)_sigma$。第二个等式是熵的重写，第三个等式成立是因为在条件化于经典系统 $X$ 和 $Y$ 时，系统 $sigma$ 在系统 $B$ 和 $E$ 上的状态是纯态，第四个等式通过消去熵得到。最后一个不等式成立是因为熵差 $H \( B \)_sigma - H \( E \)_sigma$ 小于对所有可能输入状态的该差的最大值。]




==== 13.6.2　可降级通道私人信息的添加性



#idxterm("量子通道的私人信息！可退化通道的可加性") 一般量子通道的私有信息不是可加的，但在 #idxterm("可降解信道") 可降解量子通道的情况下是可加的。证明的方法与证明定理 13.5.1 的方法有些相似，本质上利用了可降解性。图 13.6 展示了考虑私有信息可加性的情景。
#fig("13.6", [该图展示了确定两个量子信道$cal(N)_1$和$cal(N)_2$的私有信息是否可加的情景。可加性问题等价于量子信道输入之间的量子关联是否能够增强两个量子信道的私有信息。定理13.6.3中指出，对于任意两个可降解量子信道，私有信息是可加的，因此在这种情况下量子关联无法增强它。])[#image("/figures/F07208.png", width: 64%)]



#thmbox("定理", "13.6.3", [可降量子信道的可加性])[设 $cal(N)$ 和 $cal(M)$ 为任意#idxterm("可降解信道")可降量子信道。那么张量积信道 $cal(N) ⊗ cal(M)$ 的私人信息等于它们各自私人信息之和：
#eqn("13.205",[$ P \( cal(N) ⊗ cal(M) \) = P \( cal(N) \) + P \( cal(M) \) . $])
 此外，还成立 
#eqn("13.206",[$ P \( cal(N) ⊗ cal(M) \) = Q \( cal(N) ⊗ cal(M) \) = Q \( cal(N) \) + Q \( cal(M) \) . $])


]



#proofblock[我们首先证明更平凡的不等式 $P \( cal(N) ⊗ cal(M) \) gt.eq P \( cal(N) \) + P \( cal(M) \)$。令 $rho_(X_1 A'_1)$ 和 $sigma_(X_2 A'_2)$ 为形式如（13.178）中的状态，它们分别最大化各自的私有信息 $P \( cal(N) \)$ 和 $P \( cal(M) \)$。令 $theta_(X_1 X_2 A'_1 A'_2)$ 为这两个状态的张量积：$theta = rho ⊗ sigma$。令 $rho_(X_1 B_1 E_1)$ 和 $sigma_(X_2 B_2 E_2)$ 为通过各自的等距扩展 $U_(A'_1 arrow.r B_1 E_1)^(cal(N))$ 和 $U_(A'_2 arrow.r B_2 E_2)^(cal(M))$ 发送 $rho_(X_1 A'_1)$ 和 $sigma_(X_2 A'_2)$ 后产生的状态。令 $theta_(X_1 X_2 B_1 B_2 E_1 E_2)$ 为通过张量积通道 $cal(U)_(A'_1 arrow.r B_1 E_1)^(cal(N)) ⊗ cal(U)_(A'_2 arrow.r B_2 E_2)^(cal(M))$ 发送 $theta_(X_1 X_2 A'_1 A'_2)$ 后产生的状态。则 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$P \( cal(N) \) + P \( cal(M) \)$], text(size: 9.2pt)[],
  [$$], [$= I \( X_1 \; B_1 \)_rho - I \( X_1 \; E_1 \)_rho + I \( X_2 \; B_2 \)_sigma - I \( X_2 \; E_2 \)_sigma$], text(size: 9.2pt)[(13.207)],
  [$$], [$= I \( X_1 X_2 \; B_1 B_2 \)_theta - I \( X_1 X_2 \; E_1 E_2 \)_theta$], text(size: 9.2pt)[(13.208)],
  [$$], [$lt.eq P \( cal(N) ⊗ cal(M) \) .$], text(size: 9.2pt)[(13.209)]
)
]
 第一个等号来自私有信息 $P \( cal(N) \)$ 和 $P \( cal(M) \)$ 的定义，并通过在最大化它们的各自状态 $rho_(X_1 A'_1)$ 和 $sigma_(X_2 A'_2)$ 上进行评价得到。第二个等号成立是因为互信息在张量积状态上是可加的（参见习题 11.6.8）。 最后的不等式成立，因为状态$theta_(X_1 X_2 B_1 B_2 E_1 E_2)$是张量积通道$cal(N) ⊗ cal(M)$私有信息最大化所需形式的特定状态。

我们现在证明不等式 $P \( cal(N) ⊗ cal(M) \) lt.eq P \( cal(N) \) + P \( cal(M) \)$。令 $rho_(X A'_1 A'_2)$ 为最大化 $P \( cal(N) ⊗ cal(M) \)$ 的状态，其中 
#eqn("13.210",[$ rho_(X A'_1 A'_2) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A'_1 A'_2)^x \, $])
，并且令 $rho_(X B_1 B_2 E_1 E_2)$ 为通过张量积通道 $cal(U)_(A'_1 arrow.r B_1 E_1)^(cal(N)) ⊗ cal(U)_(A'_2 arrow.r B_2 E_2)^(cal(M))$ 发送 $rho_(X A'_1 A'_2)$ 后得到的状态。考虑每个状态 $rho_(A'_1 A'_2)^x$ 的谱分解：
#eqn("13.211",[$ rho_(A'_1 A'_2)^x = ∑_y p_(Y \| X) \( y \| x \) psi_(A'_1 A'_2)^(x \, y) \, $])
，其中每个状态 $psi_(A'_1 A'_2)^(x \, y)$ 都是纯态。令 $sigma_(X Y A'_1 A'_2)$ 为 $rho_(X A'_1 A'_2)$ 的一个扩展，其中 
#eqn("13.212",[$ sigma_(X Y A'_1 A'_2) ≡ ∑_(x \, y) p_(Y \| X) \( y \| x \) p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ \| y chevron.r chevron.l y \|_Y ⊗ psi_(A'_1 A'_2)^(x \, y) \, $])
，并且令 $sigma_(X Y B_1 E_1 B_2 E_2)$ 为通过张量积通道 $cal(U)_(A'_1 arrow.r B_1 E_1)^(cal(N)) ⊗ cal(U)_(A'_2 arrow.r B_2 E_2)^(cal(M))$ 发送 $sigma_(X Y A'_1 A'_2)$ 后得到的状态。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$P \( cal(N) ⊗ cal(M) \)$], text(size: 9.2pt)[(13.213)],
  [$$], [$= I \( X \; B_1 B_2 \)_rho - I \( X \; E_1 E_2 \)_rho$], text(size: 9.2pt)[(13.214)],
  [$$], [$= I \( X \; B_1 B_2 \)_sigma - I \( X \; E_1 E_2 \)_sigma$], text(size: 9.2pt)[(13.215)],
  [$$], [$= I \( X Y \; B_1 B_2 \)_sigma - I \( X Y \; E_1 E_2 \)_sigma$], text(size: 9.2pt)[],
  [$$], [$- [I \( Y \; B_1 B_2 \| X \)_sigma - I \( Y \; E_1 E_2 \| X \)_sigma]$], text(size: 9.2pt)[(13.216)],
  [$$], [$lt.eq I \( X Y \; B_1 B_2 \)_sigma - I \( X Y \; E_1 E_2 \)_sigma$], text(size: 9.2pt)[(13.217)],
  [$$], [$= H \( B_1 B_2 \)_sigma - H \( B_1 B_2 \| X Y \)_sigma - H \( E_1 E_2 \)_sigma + H \( E_1 E_2 \| X Y \)_sigma$], text(size: 9.2pt)[(13.218)],
  [$$], [$= H \( B_1 B_2 \)_sigma - H \( B_1 B_2 \| X Y \)_sigma - H \( E_1 E_2 \)_sigma + H \( B_1 B_2 \| X Y \)_sigma$], text(size: 9.2pt)[(13.219)],
  [$$], [$= H \( B_1 B_2 \)_sigma - H \( E_1 E_2 \)_sigma$], text(size: 9.2pt)[(13.220)],
  [$$], [$= H \( B_1 \)_sigma - H \( E_1 \)_sigma + H \( B_2 \)_sigma - H \( E_2 \)_sigma$], text(size: 9.2pt)[],
  [$$], [$- [I \( B_1 \; B_2 \)_sigma - I \( E_1 \; E_2 \)_sigma]$], text(size: 9.2pt)[(13.221)],
  [$$], [$lt.eq H \( B_1 \)_sigma - H \( E_1 \)_sigma + H \( B_2 \)_sigma - H \( E_2 \)_sigma$], text(size: 9.2pt)[(13.222)],
  [$$], [$lt.eq Q \( cal(N) \) + Q \( cal(M) \)$], text(size: 9.2pt)[(13.223)],
  [$$], [$= P \( cal(N) \) + P \( cal(M) \) .$], text(size: 9.2pt)[(13.224)]
)
]
 第一个等号来自 $P \( cal(N) ⊗ cal(M) \)$ 的定义，并在最大化它的状态 $rho$ 上进行评估。第二个等号成立是因为状态 $sigma_(X Y B_1 E_1 B_2 E_2)$ 在对系统 $Y$ 进行迹操作后等于状态 $rho_(X B_1 E_1 B_2 E_2)$。第三个等号来自链式法则。 互信息：$I \( X Y \; B_1 B_2 \) = I \( Y \; B_1 B_2 \| X \) + I \( X \; B_1 B_2 \)$。由于存在从 $B_1$ 到 $E_1$ 以及从 $B_2$ 到 $E_2$ 的退化信道，因此有 $I \( Y \; B_1 B_2 \| X \)_sigma gt.eq I \( Y \; E_1 E_2 \| X \)_sigma$。然后，第一个不等式成立因为 $I \( Y \; B_1 B_2 \| X \)_sigma - I \( Y \; E_1 E_2 \| X \)_sigma gt.eq 0$。第四个等式通过展开互信息得出，第五个等式成立因为在给定经典系统 $X$ 和 $Y$ 的条件下，系统 $B_1 B_2 E_1 E_2$ 上的状态 $sigma$ 是纯态。第六个等式由代数得出，第七个等式通过重写熵得出。由于存在从 $B_1$ 到 $E_1$ 以及从 $B_2$ 到 $E_2$ 的退化信道，因此有 $I \( B_1 \; B_2 \)_sigma gt.eq I \( E_1 \; E_2 \)_sigma$。然后，不等式成立因为 $I \( B_1 \; B_2 \)_sigma - I \( E_1 \; E_2 \)_sigma gt.eq 0$。第三个不等式成立因为熵差 $H \( B_i \) - H \( E_i \)$ 总是小于 通道，最终的等式成立是因为当通道可降解时，通道的相干信息等于其私有信息（定理 13.6.2）。]



#thmbox("推论", "13.6.1", none)[ 假设一个量子信道 $cal(N)$ 是 #idxterm("可降解信道") 可降的。则该信道的正则化私有信息 $P_("reg") \( cal(N) \)$ 等于其私有信息 $P \( cal(N) \)$:
#eqn("13.225",[$ P_("reg") \( cal(N) \) = P \( cal(N) \) . $])


]



#proofblock[证明可以通过与推论 13.1.1 中相同的归纳论证以及利用定理 13.6.3 的结果来完成，并利用张量幂通道 $cal(N)^(⊗ n)$ 如果原始通道 $cal(N)$ 可降解，则它也是可降解的事实。 ]




=== 13.7　总结



我们以一张表总结本章内容，该表概述了关于经典信道的互信息 $I \( p_(Y \| X) \)$、经典窃听信道的私密信息 $P \( p_(Y \, Z \| X) \)$、量子信道的 Holevo 信息 $chi \( cal(N) \)$、量子信道的互信息 $I \( cal(N) \)$、量子信道的相干信息 $Q \( cal(N) \)$ 以及量子信道的私密信息 $P \( cal(N) \)$ 的主要结果。该表利用了以下定义：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(X A')$], [$≡ ∑ p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ phi.alt_(A')^x \,$], text(size: 9.2pt)[(13.226)],
  [$sigma_(X A')$], [$≡ ∑ p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A')^x .$], text(size: 9.2pt)[(13.227)]
)
]


 [c]{c|c|c|c|c} #strong[数量] & #strong[输入] & #strong[输出] & #strong[公式] & #strong[单字母]#linebreak() $I \( p_(Y \| X) \)$ & $p_X$ & $p_X p_(Y \| X)$ & $max_(p_X) I \( X \; Y \)$ & 所有频道#linebreak() $P \( p_(Y \, Z \| X) \)$ & $p_X$ & $p_X p_(Y \, Z \| X)$ & $max_(p_(U \, X)) I \( U \; Y \) - I \( U \; Z \)$ & 所有频道#linebreak() $chi \( cal(N) \)$ & $rho_(X A')$ & $cal(N)_(A' arrow.r B) \( rho_(X A') \)$ & $max_rho I \( X \; B \)$ & 部分频道#linebreak() $I \( cal(N) \)$ & $phi.alt_(A A')$ & $cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$ & $max_phi.alt I \( A \; B \)$ & 所有频道#linebreak() $Q \( cal(N) \)$ & $phi.alt_(A A')$ & $cal(N)_(A' arrow.r B) \( phi.alt_(A A') \)$ & $max_phi.alt I \( A chevron.r B \)$ & 可降解#idxterm("可降解信道")#linebreak() $P \( cal(N) \)$ & $sigma_(X A')$ & $U_(A' arrow.r B E)^(cal(N)) \( sigma_(X A') \)$ & $max_sigma I \( X \; B \) - I \( X \; E \)$ & 可降解#linebreak() 



=== 13.8　历史与延伸阅读



Boyd 和 Vandenberghe（2004）是关于凸优化理论和实践的良好参考，对计算容量公式很有帮助。Wyner（1975）引入了经典的窃听信道，并证明了在退化窃听信道中私有信息是可加的。Csiszár 和 Körner（1978）证明了在一般窃听信道中私有信息是可加的。 Holevo（1998）和Schumacher及Westmoreland（1997）提供了量子信道Holevo信息的操作解释。Shor（2002a）证明了对#idxterm("纠缠破坏信道")破坏纠缠信道Holevo信息的可加性。Adami和Cerf（1997）引入了量子信道的互信息，并且他们证明了在本章出现的其几个重要性质：非负性、可加性，以及 凹性。Bennett 等（1999）；Bennett 等（2002）后来给出了该信息量的操作性解释，即量子信道的纠缠辅助经典容量。Lloyd（1997）、Shor（2002b）和 Devetak（2005）给出了越来越严格的证明，表明量子信道的相干信息是量子通信的可实现速率。Devetak 和 Shor（2005）证明了量子信道的相干信息对于可降解#idxterm("可降解信道")信道是可加的。Yard 等（2008）证明了当信道可降解时，量子信道的相干信息是输入态的凹函数。Devetak 等（2006）；García-Patrón 等（2009）讨论了量子信道的逆相干信息，并证明它对所有量子信道都是可加的。 Devetak（2005）和Cai等人（2004）独立引入了量子通道的私有经典容量，这两篇论文都证明了它是通过量子通道进行私有经典通信的可实现速率。Smith（2008）表明，对于可降解量子通道，私有经典信息是可加的，并且等于相干信息。
