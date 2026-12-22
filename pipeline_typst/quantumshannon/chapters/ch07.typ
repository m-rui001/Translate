#import "../template.typ": *
== 第 7 章　相干协议

我们在上一章介绍了三种协议：纠缠分发、量子传输和超密编码。这三种协议中，后两种，即量子传输和超密编码，可能比纠缠分发更有趣，因为它们展示了将所有三种基本资源结合起来以完成信息处理任务的有趣方法。

似乎传送（teleportation）和超密编码（super-dense coding）可能是彼此的“逆”协议，因为当爱丽丝（Alice）和鲍勃（Bob）“交换他们的设备”时，传送就源自超密编码。但当我们考虑它们各自的资源不等式时，这些协议之间存在根本的不对称性。回想一下，传送的资源不等式是
#eqn("7.1",[$ 2 [c arrow.r c] + [q q] gt.eq [q arrow.r q] \, $])
，而超密编码的资源不等式是
#eqn("7.2",[$ [q arrow.r q] + [q q] gt.eq 2 [c arrow.r c] . $])
。这些协议的不对称性在于它们并不是在资源反转下的	_对偶_。如果两个协议在资源反转下是对偶的，那么一个消耗的资源正是另一个产生的资源，反之亦然。考虑超密编码在（7.2）中的资源不等式会生成两个经典比特信道。瞥一眼传送资源不等式左侧的情况} （7.1）中，我们看到由超密编码生成的两个经典比特信道不足以生成（7.1）右侧的无噪声量子比特信道——该协议除了消耗两个无噪声经典比特信道外，还需要消耗无噪声纠缠。

是否有一种方法可以使量子传送和超密编码在资源逆转下成为对偶？一种方法是如果我们假设_纠缠是免费的资源_。这个假设很强，从实际角度上我们可能很难为其辩护，因为无噪纠缠极其脆弱。它也是一种强大的资源，正如量子传送和超密编码协议所证明的。但在量子通信理论中，我们经常做出这样的假设——这样的假设往往可以显著简化问题。继续我们的发展，假设纠缠是免费的资源，而且我们不必将其计入资源计算。在这个假设下，量子传送的资源不等式变为
#eqn("7.3",[$ 2 [c arrow.r c] gt.eq [q arrow.r q] \, $])
，而超密编码的资源不等式变为
#eqn("7.4",[$ [q arrow.r q] gt.eq 2 [c arrow.r c] . $])
 在“自由纠缠”假设下，量子传送和超密编码在资源反转下是对偶的，我们得到以下_资源等式_：
#eqn("7.5",[$ [q arrow.r q] = 2 [c arrow.r c] . $])



#exer("7.0.1")[ 假设一个量子通道在无限量纠缠辅助下的量子容量等于某个数 $Q$。那么该纠缠辅助通道传输经典信息的容量是多少？ ]



#exer("7.0.2")[ 我们如何才能得到以下资源等式？（提示：假设某些资源是免费的。）
#eqn("7.6",[$ [q arrow.r q] = [q q] . $])
 你使用了哪些无噪声协议来展示上述资源等式？上述资源等式是一个强有力的陈述：在你找到的假设下，纠缠和量子通信是等价的。 ]



#exer("7.0.3")[ 假设一个量子信道的纠缠生成能力等于某个数 $E$。当通过免费的、前向的经典通信辅助时，该信道的量子容量是多少？ ]


上述假设对于寻找在资源逆转下使协议成为对偶的简单方法是有用的，我们将在稍后的量子香农理论各种容量定理的证明中利用它们。但事实证明，还有一种更巧妙的方法，使量子传送和超密编码在资源逆转下成为对偶。在本章中，我们引入了一种新的资源——无噪声相干比特信道。这个资源产生量子传送和超密编码协议的“相干”版本，它们在资源逆转下是对偶的。这种相干通信技术的好处是，我们可以利用它来简化量子香农理论各种编码定理的证明。它还导致对之间关系的更深理解 上一章的传送和超密编码协议。



=== 7.1　连贯沟通的定义



我们首先介绍相干比特信道#idxterm("相干比特信道")，将其作为具有“量子反馈”（在特定意义上）的经典信道。回想习题6.1.1，一个经典比特信道等价于在计算基下以退相干参数$p = 1 \/ 2$进行退相干的退相干信道。与该完全退相干信道对应的CPTP映射如下：
#eqn("7.7",[$ cal(N) \( rho \) = 1 / 2 (rho + Z rho Z) . $])
 上述信道的一个等距扩展$U_(A arrow.r B E)^(cal(N))$随后通过应用（5.36）得到：
#eqn("7.8",[$ U_(A arrow.r B E)^(cal(N)) = 1 / sqrt(2) (I_(A arrow.r B) ⊗ \| + chevron.r_E + Z_(A arrow.r B) ⊗ \| - chevron.r_E) \, $])
 其中我们选择环境的正交归一基态$E$为$\| + chevron.r$和$\| - chevron.r$（回想我们在选择环境基态时具有单位自由度）。通过展开算子$I$和$med Z$以及态$\| + chevron.r$和$\| - chevron.r$，可以轻松地表明该等距$U_(A arrow.r B E)^(cal(N))$如下：
#eqn("7.9",[$ U_(A arrow.r B E)^(cal(N)) = \| 0 chevron.r_B chevron.l 0 \|_A ⊗ \| 0 chevron.r_E + \| 1 chevron.r_B chevron.l 1 \|_A ⊗ \| 1 chevron.r_E . $])
 因此，一个经典比特信道等效于以下映射，其作用通过线性扩展：
#eqn("7.10",[$ \| i chevron.r_A arrow.r \| i chevron.r_B \| i chevron.r_E : i ∈ {0 \, 1} . $])


相干比特信道类似于上述经典比特信道映射，不同之处在于我们假设爱丽丝以某种方式重新控制了信道的环境：
#eqn("7.11",[$ \| i chevron.r_A arrow.r \| i chevron.r_B \| i chevron.r_A : i ∈ {0 \, 1} . $])
 在此上下文中，“相干”也与线性同义——即维护和线性变换叠加态。相干比特信道类似于经典复制，因为它在保持相干叠加的同时复制基态。我们将相干比特信道的资源表示如下：
#eqn("7.12",[$ [q arrow.r q q] . $])
 图7.1提供了相干比特信道的可视化图示。
#fig("7.1", [该图展示了相干比特信道的操作。这是经典比特信道的“相干化”，其中发送方 $A$ 可以访问环境的输出。])[#image("/figures/F03651.png", width: 90%)]



#exer("7.1.1")[ 证明以下资源不等式成立：
#eqn("7.13",[$ [q arrow.r q q] gt.eq [c arrow.r c] . $])
 也就是说，设计一个协议，使用一次无噪声相干比特通道生成一个无噪声经典比特通道。 ]




=== 7.2　相干比特信道的实现



我们如何实际实现一个连贯的比特通道？实现它最简单的方法是借助一个本地 CNOT 门和一个无噪声量子比特通道。该协议如下进行（图 7.2 展示了该协议）：


#listblock((
li([1.], [Alice 拥有一个处于 $\| psi chevron.r_A ≡ alpha \| 0 chevron.r_A + beta \| 1 chevron.r_A$ 状态的信息量子比特。她准备了一个辅助装置 量子比特状态为$\| 0 chevron.r_(A')$。]),
li([2.], [Alice 执行从 qubit $A$ 到 qubit $A'$ 的局部 CNOT 门。 得到的状态为
#eqn("7.14",[$ alpha \| 0 chevron.r_A \| 0 chevron.r_(A') + beta \| 1 chevron.r_A \| 1 chevron.r_(A') . $])
]),
li([3.], [Alice 用一次无噪声传输量子比特 $A'$ 给 Bob 量子比特通道$"id"_(A' arrow.r B)$。所得结果 状态是
#eqn("7.15",[$ alpha \| 0 chevron.r_A \| 0 chevron.r_B + beta \| 1 chevron.r_A \| 1 chevron.r_B \, $])
 现在很明显，爱丽丝和鲍勃已经实现了一个无噪音的连贯 如（7.11）中定义的位信道。]),
))



#fig("7.2", [一个使用一次无噪声量子比特通道来实现无噪声相干通道的简单协议。])[#image("/figures/F03652.png", width: 90%)]


上述协议实现了以下资源不平等：
#eqn("7.16",[$ [q arrow.r q] gt.eq [q arrow.r q q] \, $])
，证明了量子通信可以产生相干通信。


#exer("7.2.1")[ 证明以下资源不等式成立：
#eqn("7.17",[$ [q arrow.r q q] gt.eq [q q] . $])
 也就是说，设计一个协议，使用一次无噪声相干比特通道生成一个无噪声 Ebit。 ]



#exer("7.2.2")[ 证明以下两个资源不等式不可能成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$[q arrow.r q q]$], [$gt.eq [q arrow.r q] \,$], text(size: 9.2pt)[(7.18)],
  [$[q q]$], [$gt.eq [q arrow.r q q] .$], text(size: 9.2pt)[(7.19)]
)
]


]


我们现在有以下资源不等式链：
#eqn("7.20",[$ [q arrow.r q] gt.eq [q arrow.r q q] gt.eq [q q] . $])
 因此，相干比特信道的能力介于无噪声量子比特信道和无噪声纠缠比特信道之间。


#exer("7.2.3")[ 实现无噪声相干比特通道的另一种方法是通过一种我们称之为“由纠缠和经典通信辅助的相干通信”的传送变体。假设 Alice 和 Bob 共享一个 ebit $\|Phi^(+)⟩_(A B)$。Alice 可以向该状态附加一个辅助量子比特 $\| 0 chevron.r_(A')$，并从 $A$ 到 $A'$ 执行局部 CNOT 操作，以得到以下状态：
#eqn("7.21",[$ \| Phi_("GHZ") chevron.r_(A A' B) = 1 / sqrt(2) (\| 000 chevron.r_(A A' B) + \| 111 chevron.r_(A A' B)) . $])
 Alice 将一个信息量子比特 $\| psi chevron.r_(A_1) ≡ alpha \| 0 chevron.r_(A_1) + beta \| 1 chevron.r_(A_1)$ 追加到上述状态之前，使全局状态如下：
#eqn("7.22",[$ \| psi chevron.r_(A_1) \| Phi_("GHZ") chevron.r_(A A' B) . $])
 假设 Alice 对系统 $A_1$、$A$ 和 $A'$ 执行通常的传送操作。给出 Alice 和 Bob 应该执行的步骤，以生成状态 $alpha \| 0 chevron.r_(A') \| 0 chevron.r_B + beta \| 1 chevron.r_(A') \| 1 chevron.r_B$，从而实现无噪声相干比特通道。	_提示：_该协议的资源不等式如下：
#eqn("7.23",[$ [q q] + [c arrow.r c] gt.eq [q arrow.r q q] . $])
 这应该与对应于 $[q q] + 2 [c arrow.r c] gt.eq [q arrow.r q]$ 的传送协议进行比较。]



#exer("7.2.4")[ 通过修改上述协议中的步骤，确定一个由经典通信和纠缠辅助的相干通信的 qudit 版本。 ]




=== 7.3　Coherent Dense Coding



在前一节中，我们介绍了两种实现无噪声相干比特通道的协议：前一节中的简单方法，以及由经典通信和纠缠辅助的相干通信（习题 7.2.3）。现在，我们引入一种不同的方法来实现两个相干比特通道，它可以更明智地利用可用资源。我们将其命名为#idxterm("超密集编码！相干")_相干超密编码_，因为它是超密编码协议的相干版本。
#fig("7.3", [该图描述了相干超密编码的协议。])[#image("/figures/F03653.png", width: 90%)]


协议按以下步骤进行（图 7.3 显示了该协议）：


#listblock((
li([1.], [在协议开始之前，Alice 和 Bob 在状态 $\|Phi^(+)⟩_(A B)$ 中共享一个 ebit。]),
li([2.], [爱丽丝首先将两个量子比特 $A_1$ 和 $A_2$ 准备在状态 $\|a_1⟩_(A_1) \|a_2⟩_(A_2)$，并将该状态附加到纠缠比特上。全局状态如下：
#eqn("7.24",[$ \|a_1⟩_(A_1) \|a_2⟩_(A_2) \|Phi^(+)⟩_(A B) \, $])
，其中 $a_1$ 和 $a_2$ 是二进制值。这个准备步骤让人回想起超密编码协议（回想一下，在超密编码协议中，爱丽丝有两个经典比特想要传送）。]),
li([3.], [Alice 从 $A_2$ 执行 CNOT 门，从 $A_2$ 到 $A$，并且 执行一个受控的“M03738”门，从寄存器$A_1$到注册表$A$。该 结果状态如下：
#eqn("7.25",[$ \|a_1⟩_(A_1) \|a_2⟩_(A_2) Z_A^(a_1) X_A^(a_2) \|Phi^(+)⟩_(A B) . $])
]),
li([4.], [爱丽丝将寄存器 $A$ 中的量子比特传输给鲍勃。我们将此寄存器重命名为 $B_1$，并将鲍勃的另一个寄存器 $B$ 重命名为 $B_2$。]),
li([5.], [Bob 对他的寄存器 $B_1$ 到 $B_2$ 执行 CNOT 门，并对 $B_1$ 执行 Hadamard 门。最终状态如下：
#eqn("7.26",[$ \|a_1⟩_(A_1) \|a_2⟩_(A_2) \|a_1⟩_(B_1) \|a_2⟩_(B_2) . $])
]),
))


上述协议实现了两个相干比特通道：一个从 $A_1$ 到 $B_1$，另一个从 $A_2$ 到 $B_2$。你可以验证该协议对于 $A_1$ 和 $A_2$ 上任意两比特态的叠加都是可行的——正是由于这个原因，该协议实现了两个相干比特通道。对应于相干超密编码的资源不等式是 
#eqn("7.27",[$ [q q] + [q arrow.r q] gt.eq 2 [q arrow.r q q] . $])



#exer("7.3.1")[ 构建一个#emph("qudit")版本的相干超密编码，实现以下资源不等式：
#eqn("7.28",[$ log d [q q] + log d [q arrow.r q] gt.eq 2 log d [q arrow.r q q] . $])
 (_提示_：受控-NOT门的qudit推广是$∑_(i = 0)^(d - 1) \| i chevron.r chevron.l i \| ⊗ X \( i \) \,$，其中$X$在（3.208）中定义；受控-$Z$门是$∑_(j = 0)^(d - 1) \| j chevron.r chevron.l j \| ⊗ Z \( j \) \,$，其中$Z$在（3.210）中定义；Hadamard门是傅里叶变换门。) ]




=== 7.4　Coherent Teleportation



我们现在介绍一个我们称之为#idxterm("量子传输！相干")_相干传送_的传送协议的相干版本。设一个$Z$相干比特通道$Delta_Z$是能够复制$Z$算符的本征态的通道（这与我们之前定义的相干比特通道相同）。设一个$X$相干比特通道$Delta_X$是能够复制$X$算符本征态的通道：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Delta_X : \| + chevron.r_A$], [$arrow.r \| + chevron.r_A \| + chevron.r_B \,$], text(size: 9.2pt)[(7.29)],
  [$\| - chevron.r_A$], [$arrow.r \| - chevron.r_A \| - chevron.r_B .$], text(size: 9.2pt)[(7.30)]
)
]
 选择哪一个基来定义相干比特通道并不重要——重要的是它能够复制某个基的正交态。


#exer("7.4.1")[ 演示如何使用$Z$相干位模拟$X$相干位信道 频道和本地运营。 ]


协议按以下步骤进行（图 7.4 显示了该协议）：
#fig("7.4", [该图描述了相干传送的协议。])[#image("/figures/F03654.png", width: 100%)]



#listblock((
li([1.], [Alice 拥有一个信息量子比特 $\| psi chevron.r_A$ 其中
#eqn("7.31",[$ \| psi chevron.r_A ≡ alpha \| 0 chevron.r_A + beta \| 1 chevron.r_A . $])
 她通过$Z$相干比特通道发送量子比特：
#eqn("7.32",[$ \| psi chevron.r_A accent(Delta_Z, ⃯) alpha \| 0 chevron.r_A \| 0 chevron.r_(B_1) + beta \| 1 chevron.r_A \| 1 chevron.r_(B_1) ≡ \| tilde(psi) chevron.r_(A B_1) . $])
 让我们将上述状态$\| tilde(psi) chevron.r_(A B_1)$重写为：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| tilde(psi) chevron.r_(A B_1)$], [$= alpha (frac(\|+⟩_A + \| - chevron.r_A, sqrt(2))) \| 0 chevron.r_(B_1) + beta (frac(\| + chevron.r_A - \|-⟩_A, sqrt(2))) \| 1 chevron.r_(B_1)$], text(size: 9.2pt)[(7.33)],
  [$$], [$= 1 / sqrt(2) [\| + chevron.r_A (alpha \| 0 chevron.r_(B_1) + beta \| 1 chevron.r_(B_1)) + \| - chevron.r_A (alpha \| 0 chevron.r_(B_1) - beta \| 1 chevron.r_(B_1))] .$], text(size: 9.2pt)[(7.34)]
)
]
]),
li([2.], [爱丽丝通过一个 $X$ 相干比特通道发送她的量子比特 $A$，其输出系统为 $A$ 和 $B_2$：
#eqmulti("7.35",[$ \| tilde(psi) chevron.r_(A B_1) accent(Delta_X, ⃯) 1 / sqrt(2) \| + chevron.r_A \| + chevron.r_(B_2) (alpha \| 0 chevron.r_(B_1) + beta \| 1 chevron.r_(B_1))\
+ 1 / sqrt(2) \| - chevron.r_A \| - chevron.r_(B_2) (alpha \| 0 chevron.r_(B_1) - beta \| 1 chevron.r_(B_1)) . $])
]),
li([3.], [Bob 随后从 qubit $B_1$ 到 qubit $B_2$ 执行 CNOT 门。 考虑 CNOT 门与源量子比特的作用 计算基底和 +/$-$ 基底下的目标量子比特如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\| 0 chevron.r \| + chevron.r$], [$arrow.r \| 0 chevron.r \| + chevron.r \,$], text(size: 9.2pt)[(7.36)],
  [$\| 0 chevron.r \| - chevron.r$], [$arrow.r \| 0 chevron.r \| - chevron.r \,$], text(size: 9.2pt)[(7.37)],
  [$\| 1 chevron.r \| + chevron.r$], [$arrow.r \| 1 chevron.r \| + chevron.r \,$], text(size: 9.2pt)[(7.38)],
  [$\| 1 chevron.r \| - chevron.r$], [$arrow.r - \| 1 chevron.r \| - chevron.r \,$], text(size: 9.2pt)[(7.39)]
)
]
 这样最后一个条目捕捉到的相位为$pi$（$e^(i pi) = - 1$）。然后是这样 CNOT 门将整体状态提升至 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$1 / sqrt(2) [\| + chevron.r_A \| + chevron.r_(B_2) (alpha \| 0 chevron.r_(B_1) + beta \| 1 chevron.r_(B_1)) + \| - chevron.r_A \| - chevron.r_(B_2) (alpha \| 0 chevron.r_(B_1) + beta \| 1 chevron.r_(B_1))]$], text(size: 9.2pt)[],
  [$$], [$= 1 / sqrt(2) [\| + chevron.r_A \| + chevron.r_(B_2) \| psi chevron.r_(B_1) + \| - chevron.r_A \|-⟩_(B_2) \| psi chevron.r_(B_1)]$], text(size: 9.2pt)[(7.40)],
  [$$], [$= 1 / sqrt(2) [\| + chevron.r_A \| + chevron.r_(B_2) + \| - chevron.r_A \| - chevron.r_(B_2)] \| psi chevron.r_(B_1)$], text(size: 9.2pt)[(7.41)],
  [$$], [$= \|Phi^(+)⟩_(A B_2) \| psi chevron.r_(B_1) .$], text(size: 9.2pt)[(7.42)]
)
]
 因此，爱丽丝将她的信息量子位传送到鲍勃那里，爱丽丝和鲍勃都被传送了 在协议结束时拥有一个 ebit。]),
))


相干传送的资源不平等如下：
#eqn("7.43",[$ 2 \[ q arrow.r q q \] gt.eq \[ q q \] + \[ q arrow.r q \] . $])



#exer("7.4.2")[ 证明一个 cobit 通道和一个 ebit 如何生成 GHZ 态。也就是说，演示一个实现以下资源不等式的协议：
#eqn("7.44",[$ [q q]_(A B) + [q arrow.r q q]_(B C) gt.eq [q q q]_(A B C) . $])


]



#exer("7.4.3")[ 概述上述相干传送协议的多位量子比特（qudit）版本。该协议应实现以下资源不等式：
#eqn("7.45",[$ 2 log d \[ q arrow.r q q \] gt.eq log d \[ q q \] + log d \[ q arrow.r q \] . $])


]



#exer("7.4.4")[ 通过修改原始的量子传送协议，概述一个催化版本的相干量子传送协议。让Alice拥有一个信息量子比特$\| psi chevron.r_(A')$，并让Alice和Bob共享一个ebit$\|Phi^(+)⟩_(A B)$。将贝尔测量替换为受控非门和Hadamard门，将经典比特信道替换为相干比特信道，并将Bob的条件单元操作替换为受控单元操作。得到的资源不等式应为以下形式：
#eqn("7.46",[$ 2 [q arrow.r q q] + [q q] gt.eq [q arrow.r q] + 2 [q q] . $])
 该协议是催化性的，因为当我们从两边各抵消一个ebit时，它给出了（7.43）中的资源不等式。 ]




=== 7.5　一致的沟通身份



本章的基本结果是#idxterm("连贯的沟通身份")_相干通信恒等式_：
#eqn("7.47",[$ 2 \[ q arrow.r q q \] = \[ q q \] + \[ q arrow.r q \] . $])
 我们通过结合（7.27）中的相干超密编码的资源不等式和（7.43）中的相干量子传送的资源不等式得出该恒等式。相干通信恒等式表明，相干超密编码和相干量子传送在资源反转下是对偶的——相干量子传送消耗的资源与相干超密编码产生的资源相同，反之亦然。

相干通信标识的主要应用是在嘈杂的量子香农理论中。我们稍后会发现，其应用是在“升级”输出私有经典信息的协议中。假设一个协议输出私有经典比特。超密编码协议就是这样一个例子，正如第 6.2.3 节最后一段所论述的那样。那么，可以通过使协议相干来升级该协议，类似于我们通过用受控幺正操作替代条件幺正操作来使超密编码变得相干的方式。

我们通过一个例子使这个想法更加精确。对于纠缠辅助经典编码的资源不等式（在第 21 章中有更详细的讨论）具有以下形式：
#eqn("7.48",[$ ⟨cal(N)⟩ + E [q q] gt.eq C [c arrow.r c] \, $])
 其中 $cal(N)$ 是连接 Alice 和 Bob 的一个噪声量子信道，$E$ 是某种纠缠消耗速率，$C$ 是某种经典通信速率。可以将生成的经典比特升级为相干比特，原因与我们在超密编码升级中使用的理由类似。由此得到的资源不等式具有以下形式：
#eqn("7.49",[$ ⟨cal(N)⟩ + E [q q] gt.eq C [q arrow.r q q] . $])
 现在我们可以在（7.47）中使用相干通信恒等式，并论证任何实现上述资源不等式的协议都可以实现以下不等式：
#eqn("7.50",[$ ⟨cal(N)⟩ + E [q q] gt.eq C / 2 [q arrow.r q] + C / 2 [q q] \, $])
 仅需在相干超密编码协议中使用生成的相干比特。 然后我们可以提出一个“催化论证”来取消资源不等式两边的纠缠比特。最终的资源不等式如下：
#eqn("7.51",[$ ⟨cal(N)⟩ + (E - C / 2) [q q] gt.eq C / 2 [q arrow.r q] . $])
 上述资源不等式对应于一个_纠缠辅助量子通信_的协议，并且事实证明对于某些信道，这是最优的，正如该协议的反定理所示。这种最优性归因于经典比特向相干比特的高效转换以及相干通信恒等式的应用。



=== 7.6　历史与延伸阅读



Harrow（2004）提出了相干通信的概念。后来，相干比特信道的概念被推广到连续变量情况（Wilde 等，2007）。相干通信在量子香农理论中有许多应用，我们将在后续章节中研究。
