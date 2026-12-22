#import "../template.typ": *
== 第 5 章　纯化量子理论

我们对量子理论发展的最后一章或许提供了最强有力的视角，它通过提供一个数学工具——纯化定理——提供了一种完全不同的思考量子系统噪声的方式。这个定理指出，我们对一组量子态缺乏的信息可以被看作是由于与另一个我们无法访问的系统的纠缠而产生的。我们无法访问的系统称为_纯化系统_。在这种量子理论的纯化视角下，噪声演化源于量子系统与其环境的相互作用。量子系统与其环境的相互作用导致量子系统与环境之间的相关性，而这种相互作用会导致信息的丧失 信息，因为我们无法访问环境。因此，环境就是嘈杂量子信道输出的净化。

在第3章中，我们介绍了无噪声量子理论。无噪声量子理论是一个有用的理论，可以帮助我们开始理解一些独特的量子行为的直觉，但它是量子信息处理的理想化模型。在第4章中，我们介绍了噪声量子理论，作为无噪声量子理论的推广。噪声量子理论可以描述受噪声影响的不完美量子系统的行为。

在本章中，我们实际上展示了我们可以将有噪声量子理论_视为无噪声量子理论的一种特例_。这个关系起初可能看起来很奇怪，但净化定理使我们能够建立这种联系。本章中我们介绍的量子理论是无噪声量子理论，但我们将其命名为_净化量子理论_，以便将其与第 3 章中对无噪声量子理论的描述区分开来。

净化量子理论表明，可以将噪声视为系统与另一个系统纠缠的结果。我们实际上在上一章介绍局部密度算符的概念时已经初步看到这种现象，但当时并未详细强调它。例子是最大纠缠的贝尔态$\|Phi^(+)⟩_(A B)$。该态是两个系统$A$和$B$上的纯态，但Alice的局部密度算符是最大混合态$pi_A$。我们看到，局部密度算符是一个数学对象，它允许我们对任何局部测量或演化做出所有预测。我们还看到，密度算符来源于一个集合，但也可以做相反的解释，即一个集合 对应于任何密度算符的凸分解。在某种意义上，我们可以将这个局部密度算符视为来自一个集合，在该集合中我们以相等的概率选择状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ $1 \/ 2$。纯化的思想甚至认为，具有密度算符 $pi_A$ 的 Alice 的噪声集合来源于她的系统与 Bob 系统的纠缠。我们将在本章量子理论的最后一章中更详细地探讨这一思想。



=== 5.1　Purification




#fig("5.1", [该图展示了一个密度算符 $rho_A$ 的纯化 $\| psi chevron.r_(R A)$。上图表明参考系统 $R$ 通常与系统 $A$ 纠缠。纯化定理的一种解释是，密度算符 $rho_A$ 中固有的噪声是由于与参考系统 $R$ 的纠缠造成的。])[#image("/figures/F03004.png", width: 90%)]


假设我们在系统 $A$ 上给定一个密度算符 $rho_A$。每一个这样的密度算符都有一个_纯化_，定义如下，并在图 5.1 中所示：


#thmbox("定义", "5.1.1", [净化])[ 一个密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$ 的 _净化_#idxterm("净化") 是在 _参考_ 系统 $R$ 和原始系统 $A$ 上的纯双体态 $\| psi chevron.r_(R A) ∈ cal(H)_R ⊗ cal(H)_A$，其性质是在系统 $A$ 上的约化态等于 $rho_A$:
#eqn("5.1",[$ rho_A = "Tr"_R {\| psi chevron.r chevron.l psi \|_(R A)} . $])


]


假设密度算符 $rho_A$ 的谱分解如下：
#eqn("5.2",[$ rho_A = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_A . $])
 我们声称以下状态 $\| psi chevron.r_(R A)$ 是 $rho_A$ 的一个纯化：
#eqn("5.3",[$ \| psi chevron.r_(R A) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_R \| x chevron.r_A \, $])
 其中向量集合 ${ \| x chevron.r_R }_x$ 是参考系统 $R$ 的一组正交归一向量。接下来的练习要求你验证这个声明。


#exer("5.1.1")[ 证明状态 $\| psi chevron.r_(R A)$，如（5.3）中定义，是密度算符 $rho_A$ 的一个纯化，其谱分解如（5.2）所示。 ]



#exer("5.1.2")[设 $rho_A$ 为一个密度算符，并且设 $sqrt(rho_A)$ 为其唯一的正半定平方根（即 $rho_A = sqrt(rho_A) sqrt(rho_A)$）。我们定义 $rho_A$ 的规范纯化如下：
#eqn("5.4",[$ (I_R ⊗ sqrt(rho_A)) \| Gamma chevron.r_(R A) \, $])
 其中 $\| Gamma chevron.r_(R A)$ 是未归一化的最大纠缠向量（见公式 (3.233)）。证明公式 (5.4) 是 $rho_A$ 的纯化。 ]




==== 5.1.1　净化的解释

 #idxterm("净化！解释")净化的概念有一个有趣的物理解释：我们可以认为，特定量子系统中固有的噪声源于与某个外部参考系统的纠缠，而我们无法访问该系统。也就是说，我们可以认为，密度算符 $rho_A$ 是由系统 $A$ 与参考系统 $R$ 的纠缠以及我们无法访问系统 $R$ 所产生的。

换句话说，净化的概念为我们提供了一种从根本上不同的方式来解释噪声。这种解释认为，局部系统上的任何噪声都是由于与我们无法访问的另一个系统的纠缠引起的。这种解释可以扩展到来自嘈杂量子信道的噪声。我们可以将这种噪声视为我们所拥有的系统与我们无法控制的外部环境相互作用所产生的。

全局状态 $\| psi chevron.r_(R A)$ 是纯态，但约化态 $rho_A$ 通常不是纯态，因为我们在获取它时对参考系统进行了迹化。约化态 $rho_A$ 当且仅当全局状态 $\| psi chevron.r_(R A)$ 是纯积态时才是纯态。



==== 5.1.2　净化的等价性



#idxterm("净化！等价")定理 5.1.1 说明，对于给定的密度算符 $rho_A$ 的所有净化存在一种等价关系。它是施密特分解（定理 3.8.1）的一个推论。在阐述该定理之前，回顾一下定义 4.6.3 中的等距映射的定义。


#thmbox("定理", "5.1.1", none)[  所有密度算符的净化都可以通过作用于净化系统的一个幺正变换联系起来。也就是说，  设$rho_A$为一个密度算符，$\| psi chevron.r_(R_1 A)$和$\| phi chevron.r_(R_2 A)$为$rho_A$的净化，使得$dim \( cal(H)_(R_1) \) lt.eq dim \( cal(H)_(R_2) \)$。那么存在一个幺正变换$U_(R_1 arrow.r R_2)$，使得
#eqn("5.5",[$ \| phi chevron.r_(R_2 A) = (U_(R_1 arrow.r R_2) ⊗ I_A) \| psi chevron.r_(R_1 A) . $])


]



#proofblock[首先，假设 $rho_A$ 的特征值是不同的，因此 $rho_A$ 的唯一谱分解如下：
#eqn("5.6",[$ rho_A = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_A . $])
 然后 $\| phi chevron.r_(R_2 A)$ 的 Schmidt 分解必然具有如下形式：
#eqn("5.7",[$ \| phi chevron.r_(R_2 A) = ∑_x sqrt(p_X \( x \)) \| phi_x chevron.r_(R_2) \| x chevron.r_A \, $])
 其中 ${ \| phi_x chevron.r_(R_2) }$ 是 $R_2$ 系统的正交归一基，同样，$\| psi chevron.r_(R_1 A)$ 的 Schmidt 分解必然具有如下形式：
#eqn("5.8",[$ \| psi chevron.r_(R_1 A) = ∑_x sqrt(p_X \( x \)) \| psi_x chevron.r_(R_1) \| x chevron.r_A . $])
 （如果不是这种情况，那么我们就无法得到$"Tr"_(R_2) { \| phi chevron.r chevron.l phi \|_(R_2 A) } = "Tr"_(R_1) { \| psi chevron.r chevron.l psi \|_(R_1 A) } = rho_A$，如定理陈述中所给。） 基于以上，我们可以将等距映射 $U_(R_1 arrow.r R_2)$ 取为 
#eqn("5.9",[$ U_(R_1 arrow.r R_2) = ∑_x \| phi_x chevron.r_(R_2) chevron.l psi_x \|_(R_1) \, $])
， 这是一个等距映射，因为 $U^dagger U = I_(R_1)$。如果 $rho_A$ 的特征值不不同，那么 Schmidt 分解有更多的自由度，但在这里我们可以自由选择它们如上，然后推导过程相同。 ]


该定理引出了一个将给定密度算符的所有凸分解联系起来的方法，回应了第 4.1.1.2 节提出的一个问题：


#thmbox("推论", "5.1.1", none)[ 设一个密度算符 $rho$ 的两个凸分解如下：
#eqn("5.10",[$ rho = ∑_(x = 1)^d p_X \( x \) \| psi_x chevron.r chevron.l psi_x \| = ∑_(y = 1)^(d') p_Y \( y \) \| phi.alt_y chevron.r chevron.l phi.alt_y \| \, $])
 其中 $d' lt.eq d$。则存在一个等距映射 $U$ 使得 
#eqn("5.11",[$ sqrt(p_X \( x \)) \| psi_x chevron.r = ∑_y U_(x \, y) sqrt(p_Y \( y \)) \| phi.alt_y chevron.r . $])


]



#proofblock[设 ${ \| x chevron.r_R }$ 为一个净化系统的正交归一基， 其状态数等于 $max {d \, d'}$。那么第一个分解的净化如下：
#eqn("5.12",[$ \| psi chevron.r_(R A) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_R ⊗ \| psi_x chevron.r_A \, $])
 而第二个分解的净化为 
#eqn("5.13",[$ \| phi.alt chevron.r_(R A) ≡ ∑_y sqrt(p_Y \( y \)) \| y chevron.r_R ⊗ \| phi.alt_y chevron.r_A . $])
。 根据 定理 5.1.1，我们知道存在 一个同构 $U_R$ 使得 $\| psi chevron.r_(R A) = (U_R ⊗ I_A) \| phi.alt chevron.r_(R A)$。然后考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sqrt(p_X \( x \)) \| psi_x chevron.r_A$], [$= ∑_(x') sqrt(p_X \( x' \)) chevron.l x \|_R \| x' chevron.r_R ⊗ \| psi_(x') chevron.r_A = (chevron.l x \|_R ⊗ I_A) \| psi chevron.r_(R A)$], text(size: 9.2pt)[(5.14)],
  [$$], [$= (chevron.l x \|_R U_R ⊗ I_A) \| phi.alt chevron.r_(R A) = ∑_y sqrt(p_Y \( y \)) chevron.l x \|_R U_R \| y chevron.r_R \| phi.alt_y chevron.r_A$], text(size: 9.2pt)[(5.15)],
  [$$], [$= ∑_y sqrt(p_Y \( y \)) U_(x \, y) \| phi.alt_y chevron.r_A \,$], text(size: 9.2pt)[(5.16)]
)
]
， 在最后一步中我们定义了 $U_(x \, y) = chevron.l x \|_R U_R \| y chevron.r_R$。 ]



#exer("5.1.3")[ 找到以下经典-量子态的纯化：
#eqn("5.17",[$ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])


]



#exer("5.1.4")[ 设 ${p_X \( x \) \, rho_A^x}$ 为一组密度算符。假设 $\|psi^x⟩_(R A)$ 是 $rho_A^x$ 的一个纯化。该组的期望密度算符为 $rho_A ≡ ∑_x p_X \( x \) rho_A^x .$。求 $rho_A$ 的一个纯化。 ]




==== 5.1.3　量子态的扩展



我们还可以定义一个量子态的_扩展_#idxterm("扩展")$rho_A$：


#thmbox("定义", "5.1.2", [扩展])[ 密度算符 $rho_A ∈ cal(D) \( cal(H)_A \)$ 的一个扩展是一个密度算符 $Omega_(R A) ∈ cal(D) \( cal(H)_R ⊗ cal(H)_A \)$，使得 $rho_A = "Tr"_R {Omega_(R A)} .$ ]


这个概念可能有用，但请记住，我们总是可以找到扩展 $Omega_(R A)$ 的一个净化 $\| psi chevron.r_(R' R A)$。



=== 5.2　等距演化



量子通道同样允许进行净化。我们通过一个简单的例子来说明这个想法。



==== 5.2.1　示例：位翻转通道的等距延伸



考虑来自（4.330）的比特翻转信道——它以某个概率 $1 - p$ 应用恒等算符，以概率 $p$ 应用比特翻转泡利算符 $X$。假设我们将一个量子比特系统 $A$ 以状态 $\| psi chevron.r$ 输入到这个信道。对应输出状态的集合具有以下形式：
#eqn("5.18",[$ {{1 - p \, \| psi chevron.r} \, {p \, X \| psi chevron.r}} \, $])
，其生成状态的密度算符为 
#eqn("5.19",[$ \( 1 - p \) \| psi chevron.r chevron.l psi \| + p X \| psi chevron.r chevron.l psi \| X . $])
。以下状态是上述密度算符的一个净化（你应快速检查该关系成立）：
#eqn("5.20",[$ sqrt(1 - p) \| psi chevron.r_A \| 0 chevron.r_E + sqrt(p) X \| psi chevron.r_A \| 1 chevron.r_E . $])
。我们将原系统标记为 $A$，将净化系统标记为 $E$。在此背景下，我们可以将净化系统视为信道的环境。

对于上述比特翻转信道的动态，还有另一种解释方法。我们不必先确定信道的集合然后再进行净化，而可以说信道直接实现了从系统 $A$ 到更大的联合系统 $A E$ 的以下映射 
#eqn("5.21",[$ \| psi chevron.r_A arrow.r sqrt(1 - p) \| psi chevron.r_A \| 0 chevron.r_E + sqrt(p) X \| psi chevron.r_A \| 1 chevron.r_E . $])
。我们看到，任何 $p ∈ \( 0 \, 1 \)$，即信道中的任何噪声量，都可能导致输入系统与环境 $E$ 的纠缠。然后，我们通过丢弃（迹出）环境系统 $E$ 来获得信道的噪声动态。


#exer("5.2.1")[ 找到两个输入态，使得（5.21）中的映射不会在系统 $A$ 和 $E$ 之间产生纠缠。 ]


（5.21）中的映射是比特翻转信道的一个	_等距扩展_#idxterm("等长伸展")。我们将其标记为$U_(A arrow.r A E)$，其中该符号表示输入系统为$A$，输出系统为$A E$。正如在定义 4.6.3 周围讨论的，等距映射类似于幺正算子，但不同之处在于它将一个希尔伯特空间（输入系统）的态映射到一个更大的希尔伯特空间（可能是联合系统）。它通常不具有方阵表示，而是具有矩形矩阵表示。式（5.21）中等距操作的矩阵表示由以下矩阵元素组成：
#eqn("5.22",[$ mat(delim: "[", chevron.l 0 \|_A chevron.l 0 \|_E U_(A arrow.r A E) \| 0 chevron.r_A, chevron.l 0 \|_A chevron.l 0 \|_E U_(A arrow.r A E) \| 1 chevron.r_A; chevron.l 0 \|_A chevron.l 1 \|_E U_(A arrow.r A E) \| 0 chevron.r_A, chevron.l 0 \|_A chevron.l 1 \|_E U_(A arrow.r A E) \| 1 chevron.r_A; chevron.l 1 \|_A chevron.l 0 \|_E U_(A arrow.r A E) \| 0 chevron.r_A, chevron.l 1 \|_A chevron.l 0 \|_E U_(A arrow.r A E) \| 1 chevron.r_A; chevron.l 1 \|_A chevron.l 1 \|_E U_(A arrow.r A E) \| 0 chevron.r_A, chevron.l 1 \|_A chevron.l 1 \|_E U_(A arrow.r A E) \| 1 chevron.r_A) = mat(delim: "[", sqrt(1 - p), 0; 0, sqrt(p); 0, sqrt(1 - p); sqrt(p), 0) . $])


我们没有理由必须像在（5.21）中那样选择环境态。我们本可以选择环境态为任何正交归一基——等距行为只要求环境上的态是可区分的。这与所有净化都可以通过作用于净化系统的一个等距变换相互关联的事实有关（参见定理 5.1.1）。



===== 5.2.1.1　等距映射是更大系统上的幺正算子的一部分



我们可以将（5.21）中的动力学视为最初纯净的环境与量子比特状态 $\| psi chevron.r$ 之间的相互作用。因此，实现等距映射的一个等效方法是通过两步过程。我们首先假设信道的环境在相互作用开始之前处于纯净状态 $med \| 0 chevron.r_E$。量子比特 $\| psi chevron.r$ 与环境的联合状态为 
#eqn("5.23",[$ \| psi chevron.r_A \| 0 chevron.r_E . $])
。 这两个系统随后根据一个酉算符 $V_(A E)$ 进行相互作用。我们可以通过（5.21）中的等距映射来指定酉算符的两列（我们稍后会更清楚地说明）：
#eqn("5.24",[$ V_(A E) \| psi chevron.r_A \| 0 chevron.r_E = sqrt(1 - p) \| psi chevron.r_A \| 0 chevron.r_E + sqrt(p) X \| psi chevron.r_A \| 1 chevron.r_E . $])
。 为了指定完整的酉算符 $V_(A E)$，我们还必须明确当量子比特和环境的初始状态为 
#eqn("5.25",[$ \| psi chevron.r_A \| 1 chevron.r_E . $])
 时映射的行为。 我们选择如下映射，从而使整体相互作用为酉的：
#eqn("5.26",[$ V_(A E) \| psi chevron.r_A \| 1 chevron.r_E = sqrt(p) \| psi chevron.r_A \| 0 chevron.r_E - sqrt(1 - p) X \| psi chevron.r_A \| 1 chevron.r_E . $])



#exer("5.2.2")[ 通过确定其对计算基态的作用，检查由（5.24）和（5.26）定义的算符 $V_(A E)$ 是否为酉算符 基${\| 0 chevron.r_A \| 0 chevron.r_E \, \| 0 chevron.r_A \| 1 chevron.r_E \, \| 1 chevron.r_A \| 0 chevron.r_E \, \| 1 chevron.r_A \| 1 chevron.r_E}$，并展示对于每一个输入，这些输出形成一个正交归一基。 ]



#exer("5.2.3")[ 验证由（5.24）和（5.26）定义的全酉算符$V_(A E)$的矩阵表示是
#eqn("5.27",[$ mat(delim: "[", sqrt(1 - p), sqrt(p), 0, 0; 0, 0, sqrt(p), - sqrt(1 - p); 0, 0, sqrt(1 - p), sqrt(p); sqrt(p), - sqrt(1 - p), 0, 0) \, $])
， 通过考虑矩阵元$chevron.l i \|_A ⟨j\|_E V \| k chevron.r_A \|l⟩_E$。 ]




===== 5.2.1.2　互补渠道



我们可能不仅对量子信道的接收方输出感兴趣。我们也可能希望确定信道的环境输出。随着我们在量子香农理论研究中的深入，这一思想变得越来越重要。我们应该考虑量子协议中的所有参与方，而纯化的量子理论使我们能够做到这一点。我们将环境视为量子协议中的一方，因为环境也可能从发送方接收到一些量子信息。

我们可以通过对量子信道中除了环境之外的所有系统进行迹运算，来获得环境的输出。发送方到环境的映射被称为#idxterm("互补通道")_互补信道_。在我们关于比特翻转信道的等距扩展的示例（5.21）中，如果信道输入为$\| psi chevron.r_A$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$"Tr"_A {(sqrt(1 - p) \| psi chevron.r_A \| 0 chevron.r_E + sqrt(p) X \| psi chevron.r_A \| 1 chevron.r_E) (sqrt(1 - p) chevron.l psi \|_A chevron.l 0 \|_E + sqrt(p) chevron.l psi \|_A X chevron.l 1 \|_E)}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"_A {\( 1 - p \) \| psi chevron.r chevron.l psi \|_A ⊗ \| 0 chevron.r chevron.l 0 \|_E + sqrt(p \( 1 - p \)) X \| psi chevron.r chevron.l psi \|_A ⊗ \| 1 chevron.r chevron.l 0 \|_E}$], text(size: 9.2pt)[],
  [$$], [$+ "Tr"_A {sqrt(p (1 - p)) \| psi chevron.r chevron.l psi \|_A X ⊗ \| 0 chevron.r chevron.l 1 \|_E + p X \| psi chevron.r chevron.l psi \|_A X ⊗ \| 1 chevron.r chevron.l 1 \|_E}$], text(size: 9.2pt)[(5.28)],
  [$$], [$= \( 1 - p \) \| 0 chevron.r chevron.l 0 \|_E + sqrt(p (1 - p)) chevron.l psi \| X \| psi chevron.r \| 1 chevron.r chevron.l 0 \|_E$], text(size: 9.2pt)[],
  [$$], [$+ sqrt(p \( 1 - p \)) chevron.l psi \| X \| psi chevron.r \| 0 chevron.r chevron.l 1 \|_E + p \| 1 chevron.r chevron.l 1 \|_E$], text(size: 9.2pt)[(5.29)],
  [$$], [$= \( 1 - p \) \| 0 chevron.r chevron.l 0 \|_E + sqrt(p (1 - p)) chevron.l psi \| X \| psi chevron.r (\| 1 chevron.r chevron.l 0 \|_E + \| 0 chevron.r chevron.l 1 \|_E) + p \| 1 chevron.r chevron.l 1 \|_E$], text(size: 9.2pt)[(5.30)],
  [$$], [$= \( 1 - p \) \| 0 chevron.r chevron.l 0 \|_E + sqrt(p (1 - p)) 2 "Re"{alpha^(*) beta} (\| 1 chevron.r chevron.l 0 \|_E + \| 0 chevron.r chevron.l 1 \|_E) + p \| 1 chevron.r chevron.l 1 \|_E \,$], text(size: 9.2pt)[(5.31)]
)
]
，我们可以检查到环境接收到以下输出态；在最后一行中，我们假设量子比特为$\| psi chevron.r ≡ alpha \| 0 chevron.r + beta \| 1 chevron.r$。

检查上述示例的几个情况是有帮助的。考虑噪声参数$p = 0$或$p = 1$的情况。在这种情况下，环境会接收到各自的状态$\| 0 chevron.r$或$\| 1 chevron.r$。因此，在这些情况下，环境没有接收到通过通道传输的状态$\| psi chevron.r$的任何量子信息——它没有了解概率幅$alpha$或$beta$的任何信息。这种观点是观察在这些情况下通道确实无噪声的完全不同方式。如果通道的环境无法了解我们通过它传输的状态，即通道没有向环境泄露量子信息，那么该通道就是无噪声的。现在让我们考虑$p ∈ \( 0 \, 1 \)$的情况。正如$p$ 当 $1 \/ 2$ 从上方或下方接近时，非对角项的振幅 $sqrt(p \( 1 - p \))$ 是一个单调函数，在 $1 \/ 2$ 达到峰值。因此，在峰值 $1 \/ 2$，非对角项最强，意味着环境通常在“窃取”原始量子态的很大一部分相干性 $\| psi chevron.r$。


#exer("5.2.4")[ 证明，对于具有 $p = 1 \/ 2$ 的位翻转信道，接收端的输出密度算符与环境获得的密度算符相同。 ]




==== 5.2.2　量子信道的等距扩展



我们现在给出量子通道等距扩展的一般定义：


#thmbox("定义", "5.2.1", [等距扩展])[设 $cal(H)_A$ 和 $cal(H)_B$ 为希尔伯特空间，且设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为量子通道。设 $cal(H)_E$ 为一个希尔伯特空间，其维度不少于通道 $cal(N)$ 的 Choi 秩。通道 $cal(N)$ 的等距扩展 #idxterm("等长伸展") 或 Stinespring 扩张 #idxterm("斯廷斯特林膨胀") $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 是一个线性等距映射，使得 
#eqn("5.32",[$ "Tr"_E { U X_A U^dagger } = cal(N)_(A arrow.r B) \( X_A \) \, $])
 对 $X_A ∈ cal(L) \( cal(H)_A \)$ 成立。事实证明 $U$ 是等距映射等价于以下条件：
#eqn("5.33",[$ U^dagger U = I_A \, U U^dagger = Pi_(B E) \, $])
，其中 $Pi_(B E)$ 是张量积希尔伯特空间 $cal(H)_B ⊗ cal(H)_E$ 的投影。 ]



#thmbox("记号", "5.2.1", none)[ 我们通常将一个通道 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 写作 $cal(N)_(A arrow.r B)$，以明确标示输入和输出系统。同样地，我们也经常将 $cal(N)$ 的一个等距扩展 $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 写作 $U_(A arrow.r B E)^(cal(N))$，以明确其与 $cal(N)$ 的关联，以及它接收输入系统 $A$ 并具有输出系统 $B$ 和 $E$ 的事实。 系统 $E$ 通常被称为“环境”系统。最后，对于一个等距扩展 $U_(A arrow.r B E)^(cal(N))$，存在一个相关的量子通道 $cal(U)_(A arrow.r B E)^(cal(N))$，其定义为 
#eqn("5.34",[$ cal(U)_(A arrow.r B E)^(cal(N)) \( X_A \) = U X_A U^dagger \, $])
，适用于 $X_A ∈ cal(L) \( cal(H)_A \)$。请注意，$cal(U)_(A arrow.r B E)^(cal(N))$ 是一个具有单个 Kraus 算子 $U$ 的量子通道，前提是 $U^dagger U = I_A$。 ]


我们可以将量子信道的等距扩展视为该信道的纯化：环境系统 $E$ 类似于第 5.1 节中的纯化系统，因为我们对其进行迹操作以返回原始信道。等距扩展 	_扩展_ 原始信道，因为如果我们对环境系统 $E$ 进行迹操作，它会生成量子信道 $cal(N)_(A arrow.r B)$ 的演化。它还表现为 	_等距_——类似于表现得有些像酉算子的矩形矩阵。等距矩阵的矩阵表示是从酉矩阵中选择部分列形成的矩形矩阵。性质 $U^dagger U = I_A$ 表明等距类似于酉算子的行为，因为我们可以 仅通过取共轭转置就可以确定逆运算。性质$U U^dagger = Pi_(B E)$区分了等距运算和幺正运算。它表明等距映射将输入系统$A$中的量子态映射到联合系统$B E$的特定子空间。投影算符$Pi_(B E)$投影到等距映射将输入量子态映射到的子空间。图 5.2 描述了一个等距扩展的量子电路。


#fig("5.2", [该图描述了量子通道 $cal(N)_(A arrow.r B)$ 的一个等距扩展 $U_(A arrow.r B E)^(cal(N))$。扩展 $U_(A arrow.r B E)^(cal(N))$ 包括系统 $E$ 上不可访问的环境，作为量子信息的“接收者”。忽略环境 $E$ 则得到量子通道 $cal(N)_(A arrow.r B)$。])[#image("/figures/F03005.png", width: 90%)]




===== 5.2.2.1　从Kraus算子的等距扩展



可以直接从一组 Kraus 算子确定量子通道的等距扩展。考虑一个量子通道 $cal(N)_(A arrow.r B)$，其具有如下 Kraus 表示：
#eqn("5.35",[$ cal(N)_(A arrow.r B) \( rho_A \) = ∑_j N_j rho_A N_j^dagger . $])
 量子通道 $cal(N)_(A arrow.r B)$ 的等距扩展是如下线性映射：
#eqn("5.36",[$ U_(A arrow.r B E)^(cal(N)) ≡ ∑_j N_j ⊗ \|j⟩_E . $])
 验证上述映射是一个等距映射是直接的：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(U^(cal(N)))^dagger U^(cal(N))$], [$= (∑_k N_k^dagger ⊗ chevron.l k \|_E) (∑_j N_j ⊗ \| j chevron.r_E)$], text(size: 9.2pt)[(5.37)],
  [$$], [$= ∑_(k \, j) N_k^dagger N_j ⟨k \| j⟩$], text(size: 9.2pt)[(5.38)],
  [$$], [$= ∑_k N_k^dagger N_k$], text(size: 9.2pt)[(5.39)],
  [$$], [$= I_A .$], text(size: 9.2pt)[(5.40)]
)
]
 最后一个等式来自 Kraus 算子的完备性条件。因此，我们得到 $U^(cal(N)) (U^(cal(N)))^dagger$ 是联合系统 $B E$ 上的一个投影算子，这可以通过（4.259）中给出的相同推理得出。最后，我们应验证 $U^(cal(N))$ 是 $cal(N)$ 的扩展。将通道 $cal(U)_(A arrow.r B E)^(cal(N))$ 应用于任意密度算符 $rho_A$ 给出如下映射：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(U)_(A arrow.r B E)^(cal(N)) \( rho_A \)$], [$≡ U^(cal(N)) rho_A (U^(cal(N)))^dagger$], text(size: 9.2pt)[(5.41)],
  [$$], [$= (∑_j N_j ⊗ \| j chevron.r_E) rho_A (∑_k N_k^dagger ⊗ chevron.l k \|_E)$], text(size: 9.2pt)[(5.42)],
  [$$], [$= ∑_(j \, k) N_j rho_A N_k^dagger ⊗ \| j chevron.r chevron.l k \|_E \,$], text(size: 9.2pt)[(5.43)]
)
]
，并对环境系统进行迹运算会返回原量子通道 $cal(N)_(A arrow.r B)$：
#eqn("5.44",[$ "Tr"_E {cal(U)_(A arrow.r B E)^(cal(N)) (rho_A)} = ∑_j N_j rho_A N_j^dagger = cal(N)_(A arrow.r B) \( rho_A \) . $])



#exer("5.2.5")[ 证明所有量子通道的等距扩展在环境系统上是等距的情况下是等价的（这类似于定理 5.1.1 的结果）。 ]



#exer("5.2.6")[ 证明擦除信道的一个等距扩展是
#eqmulti("5.45",[$ U_(A arrow.r B E)^(cal(N)) = sqrt(1 - epsilon) \( \| 0 chevron.r_B chevron.l 0 \|_A + \| 1 chevron.r_B chevron.l 1 \|_A \) ⊗ \| e chevron.r_E\
+ sqrt(epsilon) \| e chevron.r_B chevron.l 0 \|_A ⊗ \| 0 chevron.r_E + sqrt(epsilon) \| e chevron.r_B chevron.l 1 \|_A ⊗ \| 1 chevron.r_E\
= sqrt(1 - epsilon) I_(A arrow.r B) ⊗ \| e chevron.r_E + sqrt(epsilon) I_(A arrow.r E) ⊗ \| e chevron.r_B . $])


]



#exer("5.2.7")[ 确定当爱丽丝将任意纯态 $\| psi chevron.r$ 输入到擦除通道的等距扩展中时得到的结果状态。验证当擦除概率为 $epsilon = 1 \/ 2$ 时，鲍勃和伊芙接收到相同的集合（他们具有相同的局部密度算符）。 ]



#exer("5.2.8")[ 证明擦除信道的等距扩展的矩阵表示是 
#eqn("5.46",[$ mat(delim: "[", chevron.l 0 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 0 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 0 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 0 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 0 \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 0 \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 1 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 1 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 1 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 1 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 1 \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 1 \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l e \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l e \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l e \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l e \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l e \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l e \|_B chevron.l e \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A) = mat(delim: "[", 0, 0; 0, 0; sqrt(1 - epsilon), 0; 0, 0; 0, 0; 0, sqrt(1 - epsilon); sqrt(epsilon), 0; 0, sqrt(epsilon); 0, 0) . $])


]



#exer("5.2.9")[ 证明振幅阻尼通道的等距扩展 $U_(A arrow.r B E)^(cal(N))$ 的矩阵表示是 
#eqn("5.47",[$ mat(delim: "[", chevron.l 0 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 0 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 0 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 0 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 1 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 1 \|_B chevron.l 0 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A; chevron.l 1 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 0 chevron.r_A, chevron.l 1 \|_B chevron.l 1 \|_E U_(A arrow.r B E)^(cal(N)) \| 1 chevron.r_A) = mat(delim: "[", 0, sqrt(gamma); 1, 0; 0, 0; 0, sqrt(1 - gamma)) . $])


]



#exer("5.2.10")[ 考虑一个完整的酉$V_(A E arrow.r B E)$，使得
#eqn("5.48",[$ "Tr"_E {V (rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E) V^dagger} $])
给出了幅度阻尼通道。证明$V$的矩阵表示是
#eqmulti("5.49",[$ mat(delim: "[", chevron.l 0 \|_B chevron.l 0 \|_E V \| 0 chevron.r_A \| 0 chevron.r_E, chevron.l 0 \|_B chevron.l 0 \|_E V \| 0 chevron.r_A \| 1 chevron.r_E, chevron.l 0 \|_B chevron.l 0 \|_E V \| 1 chevron.r_A \| 0 chevron.r_E, chevron.l 0 \|_B chevron.l 0 \|_E V \| 1 chevron.r_A \| 1 chevron.r_E; chevron.l 0 \|_B chevron.l 1 \|_E V \| 0 chevron.r_A \| 0 chevron.r_E, chevron.l 0 \|_B chevron.l 1 \|_E V \| 0 chevron.r_A \| 1 chevron.r_E, chevron.l 0 \|_B chevron.l 1 \|_E V \| 1 chevron.r_A \| 0 chevron.r_E, chevron.l 0 \|_B chevron.l 1 \|_E V \| 1 chevron.r_A \| 1 chevron.r_E; chevron.l 1 \|_B chevron.l 0 \|_E V \| 0 chevron.r_A \| 0 chevron.r_E, chevron.l 1 \|_B chevron.l 0 \|_E V \| 0 chevron.r_A \| 1 chevron.r_E, chevron.l 1 \|_B chevron.l 0 \|_E V \| 1 chevron.r_A \| 0 chevron.r_E, chevron.l 1 \|_B chevron.l 0 \|_E V \| 1 chevron.r_A \| 1 chevron.r_E; chevron.l 1 \|_B chevron.l 1 \|_E V \| 0 chevron.r_A \| 0 chevron.r_E, chevron.l 1 \|_B chevron.l 1 \|_E V \| 0 chevron.r_A \| 1 chevron.r_E, chevron.l 1 \|_B chevron.l 1 \|_E V \| 1 chevron.r_A \| 0 chevron.r_E, chevron.l 1 \|_B chevron.l 1 \|_E V \| 1 chevron.r_A \| 1 chevron.r_E)\
= mat(delim: "[", 0, - sqrt(1 - gamma), sqrt(gamma), 0; 1, 0, 0, 0; 0, 0, 0, 1; 0, sqrt(gamma), sqrt(1 - gamma), 0) . $])


]



#exer("5.2.11")[ 考虑前一练习中的振幅阻尼通道的完整幺正算符。证明Eve接收到的密度算符
#eqn("5.50",[$ "Tr"_B {V (rho_A ⊗ \| 0 chevron.r chevron.l 0 \|_E) V^dagger} $])
有以下矩阵表示：
#eqn("5.51",[$ mat(delim: "[", gamma p, sqrt(gamma) eta^(*); sqrt(gamma) eta, 1 - gamma p) upright(" if ") rho_A = mat(delim: "[", 1 - p, eta; eta^(*), p) . $])
 通过与（4.356）进行比较，观察到Eve的输出是振幅阻尼通道输出的比特翻转，阻尼参数为$1 - gamma$。 ]




===== 5.2.2.2　互补渠道



在纯化量子理论中，考虑参与给定协议的所有方是有用的。其中一方是信道的环境，即使它不一定是协议中的积极参与者。然而，在密码学环境中，从某种意义上说，环境是活跃的，我们将其与窃听者联系起来，因此将其人格化为“伊芙”。

对于任何量子信道 $cal(N)_(A arrow.r B)$，都存在该信道的一个等距扩展 $U_(A arrow.r B E)^(cal(N))$。#idxterm("互补通道")互补信道 $cal(N)_(A arrow.r E)^c$ 是从发送方到环境的量子信道，形式上定义如下：


#thmbox("定义", "5.2.2", [补充通道])[设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为一个量子通道，并设 $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 为通道 $cal(N)$ 的一个等距扩展。与 $U$ 相关的 $cal(N)$ 的补充通道 $cal(N)^c : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_E \)$ 定义如下： 
#eqn("5.52",[$ cal(N)^c \( X_A \) = "Tr"_B {U X_A U^dagger} \, $])
 对 $X_A ∈ cal(L) \( cal(H)_A \)$。 ]


也就是说，我们通过从等距扩展的输出中迹出鲍勃的系统 $B$ 来获得一个互补通道。它通过使伊芙的系统与鲍勃的系统耦合来捕捉伊芙“看到”的噪声。


#exer("5.2.12")[ 证明Eve的密度算符（互补信道的输出）具有以下形式：
#eqn("5.53",[$ rho arrow.r ∑_(i \, j) "Tr"{ N_i rho N_j^dagger } \| i chevron.r chevron.l j \| \, $])
 如果我们将信道的等距扩展取为（5.36）中的形式。 ]


互补信道的唯一性仅限于作用在伊芙系统上的等距变换。它继承了量子信道的等距扩展仅在作用于伊芙系统的等距变换下唯一的这个性质。对于所有实际用途来说，这种唯一性的缺失不会影响我们对伊芙所看到的噪声的研究，因为第11章中的噪声度量对于作用在伊芙系统上的等距变换是保持不变的。



==== 5.2.3　等距扩展的进一步示例





===== 5.2.3.1　广义去相干通道



广义消相干通道#idxterm("去相干信道！广义")是指在某个首选正交基中保持对角态的通道${\| x chevron.r}$，但它可以为表示在该基下的密度算符的非对角元添加任意相位。广义消相干通道的等距扩展在基上的作用如下${\| x chevron.r}$:
#eqn("5.54",[$ U_(A arrow.r B E)^(cal(N)_("D")) \| x chevron.r_A = \| x chevron.r_B \| phi_x chevron.r_E \, $])
，其中$\| phi_x chevron.r_E$是环境的一些态（这些态不必相互正交）。因此，我们可以将该等距映射表示如下
#eqn("5.55",[$ U_(A arrow.r B E)^(cal(N)_("D")) ≡ ∑_x \| x chevron.r_B \| phi_x chevron.r_E chevron.l x \|_A \, $])
，它对密度算符的作用为$rho$:
#eqn("5.56",[$ U^(cal(N)_("D")) rho (U^(cal(N)_("D")))^dagger = ∑_(x \, x') chevron.l x \| rho \| x' chevron.r \| x chevron.r chevron.l x' \|_B ⊗ \| phi_x chevron.r chevron.l phi_(x') \|_E . $])
。对环境进行迹运算得到通道对接收端的作用$cal(N)_("D")$:
#eqn("5.57",[$ cal(N)_("D") \( rho \) = ∑_(x \, x') chevron.l x \| rho \| x' chevron.r chevron.l phi_(x') \| phi_x chevron.r \| x chevron.r chevron.l x' \|_B \, $])
，我们可以看到该通道保持了${\| x chevron.r chevron.l x \|}$的对角分量$rho$，但它会将$rho$的$d (d - 1)$非对角元乘以任意相位，这取决于 在环境态的$d (d - 1)$与$⟨phi_(x') \| phi_x⟩$重叠之处（其中$x eq.not x'$）。追踪出接收方会得到作用于环境的互补通道$cal(N)_("D")^c$
#eqn("5.58",[$ cal(N)_("D")^c \( rho \) = ∑_x chevron.l x \| rho \| x chevron.r \| phi_x chevron.r chevron.l phi_x \|_E . $])
。注意，作用于环境的通道是#idxterm("纠缠破坏信道")纠缠破坏的。也就是说，该通道的作用与首先进行完整投影测量的作用相同 在基 ${\| x chevron.r}$ 上并准备一个状态 $\| phi_x chevron.r_E$，该状态依赖于测量结果（这是一个经典–量子信道，如第 4.6.7 节所讨论）。此外，接收者 Bob 可以通过对他接收到的状态执行相同的操作来模拟该信道的作用。


#exer("5.2.13")[ 明确地显示以下量子比特去相干信道是广义去相干信道的一个特殊情况：
#eqn("5.59",[$ rho arrow.r \( 1 - p \) rho + p Z rho Z . $])


]




===== 5.2.3.2　Quantum Hadamard Channels



量子Hadamard信道#idxterm("哈达玛通道")是那些其补充信道是#idxterm("纠缠破坏信道")纠缠破坏型的信道，因此广义退相干信道是量子Hadamard信道的一个子类。我们可以将量子Hadamard信道的输出写成输入密度算符的一个表示与另一算符的Hadamard积（逐元素相乘）。为了讨论这是如何产生的，假设一个信道$med cal(N)_(A arrow.r B)$的补充信道$med cal(N)_(A arrow.r E)^c$是纠缠破坏型的。然后，利用其Kraus算符$\|xi_i⟩_E ⟨zeta_i\|_A$是单位秩（见定理4.6.1）以及（5.36）中等距扩展的构造，我们可以将$cal(N)^c$的等距扩展$med U^(cal(N)^c)$写为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$U^(cal(N)^c) rho_A (U^(cal(N)^c))^dagger$], [$= ∑_(i \, j) \|xi_i⟩_E ⟨zeta_i\|_A rho_A \|zeta_j⟩_A ⟨xi_j\|_E ⊗ \|i⟩_B chevron.l j \|_B$], text(size: 9.2pt)[(5.60)],
  [$$], [$= ∑_(i \, j) ⟨zeta_i\|_A rho_A \|zeta_j⟩_A \|xi_i⟩_E ⟨xi_j\|_E ⊗ \| i chevron.r_B chevron.l j \|_B .$], text(size: 9.2pt)[(5.61)]
)
]
。集合${ \|xi_i⟩_E }$和${ \|zeta_i⟩_A }$各自不一定由正交归一态组成，但集合${ \| i chevron.r_B }$是正交归一的，因为它是环境。 互补信道。对系统 $E$ 做迹运算可以得到原始信道，从系统 $A$ 到 $B$:
#eqn("5.62",[$ cal(N)_(A arrow.r B)^("H") \( rho_A \) = ∑_(i \, j) ⟨zeta_i\|_A rho_A \|zeta_j⟩_A ⟨xi_j \| xi_i⟩_E \| i chevron.r_B chevron.l j \|_B . $])
 令 $Sigma$ 表示具有元素 $med [Sigma]_(i \, j) = ⟨zeta_i\|_A rho_A \|zeta_j⟩_A$ 的矩阵，表示输入状态 $rho$，并且令 $Gamma$ 表示具有元素 $med [Gamma]_(i \, j) = ⟨xi_i \| xi_j⟩_E$ 的矩阵。然后，从（5.62）可以清楚地看出，该信道的输出是 $Sigma$ 与 $Gamma^dagger$ 在基 ${ \| i chevron.r_B }$ 下的阿达马积 $*$:
#eqn("5.63",[$ cal(N)_(A arrow.r B)^("H") \( rho \) = Sigma * Gamma^dagger . $])
 因此，这类信道被称为阿达马信道。

Hadamard 信道是 #idxterm("可降解信道")_可降解的_，如以下定义所示：


#thmbox("定义", "5.2.3", [可降解信道])[#idxterm("可降解信道") 设 $cal(N)_(A arrow.r B)$ 为一个量子信道，并设 $cal(N)_(A arrow.r E)^c$ 表示 $cal(N)_(A arrow.r B)$ 的互补信道。如果存在一个降解信道 $cal(D)_(B arrow.r E)$ 使得 
#eqn("5.64",[$ cal(D)_(B arrow.r E) \( cal(N)_(A arrow.r B) \( X_A \) \) = cal(N)_(A arrow.r E)^c \( X_A \) \, $])
 对于所有 $X_A ∈ cal(L) \( cal(H)_A \)$ 都成立，则信道 $cal(N)_(A arrow.r B)$ 是可降解的。 ]


为了证明量子Hadamard通道是可降的，让Bob在基${ \| i chevron.r_B }$上对他的状态进行完整的投影测量，并根据测量结果准备状态$\|xi_i⟩_E$。这个过程模拟了互补通道$med cal(N)_(A arrow.r E)^c$，同时也意味着降解通道$cal(D)_(B arrow.r E)$是#idxterm("纠缠破坏信道")纠缠破坏的。更准确地说，降解通道$med cal(D)_(B arrow.r E)$的Kraus算符是${ \|xi_i⟩_E chevron.l i \|_B }$，因此
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(D)_(B arrow.r E) \( cal(N)_(A arrow.r B)^("H") \( sigma_A \) \)$], [$= ∑_i \|xi_i⟩_E chevron.l i \|_B cal(N)_(A arrow.r B) \( sigma_A \) \| i chevron.r_B ⟨xi_i\|_E$], text(size: 9.2pt)[(5.65)],
  [$$], [$= ∑_i chevron.l zeta_i \|_A sigma_A \|zeta_i⟩_A \|xi_i⟩ ⟨xi_i\|_E \,$], text(size: 9.2pt)[(5.66)]
)
]
显示这个降解通道模拟了互补通道$med cal(N)_(A arrow.r E)^("H")$。注意，我们可以将这个降解通道视为两个通道的组合：第一个通道$cal(D)_(B arrow.r Y)^1$进行完整的投影测量，得到一个经典变量$Y$，第二个通道$cal(D)_(Y arrow.r E)^2$根据测量结果进行状态准备 关于经典变量 $Y$ 的值。因此我们可以写成 $cal(D)_(B arrow.r E) = cal(D)_(Y arrow.r E)^2 compose cal(D)_(B arrow.r Y)^1$。这种特定形式的通道对其量子容量（见第 24 章）以及其更一般的容量（见第 25 章）有影响。注意，上节中的广义去相干通道是一个量子 Hadamard 通道，因为通道到其环境的部分是 #idxterm("纠缠破坏信道") 杀纠缠的。



==== 5.2.4　量子信道的等距扩展与伴随



回想一下第 4.4.5 节中量子通道伴随的概念。我们在这里展示了一种使用其等距扩展表示量子通道伴随的替代方法。


#thmbox("命题", "5.2.1", none)[ 设 $cal(N) : cal(L) \( cal(H)_A \) arrow.r cal(L) \( cal(H)_B \)$ 为一个量子通道，并设 $U : cal(H)_A arrow.r cal(H)_B ⊗ cal(H)_E$ 为它的一个等距扩展。则伴随映射 $cal(N)^dagger : cal(L) \( cal(H)_B \) arrow.r cal(L) \( cal(H)_A \)$ 可以写成如下形式：
#eqn("5.67",[$ cal(N)^dagger \( Y_B \) = U^dagger \( Y_B ⊗ I_E \) U \, $])
 对 $Y_B ∈ cal(L) \( cal(H)_B \)$。 ]



#proofblock[我们可以通过使用伴随映射的定义（定义 4.4.6）、等距扩展的定义（定义 5.2.1）以及部分迹的定义（定义 4.3.4）来看到这一点。考虑从伴随映射的定义出发，$cal(N)^dagger$ 满足 
#eqn("5.68",[$ ⟨Y_B \, cal(N) \( X_A \)⟩ = ⟨cal(N)^dagger \( Y_B \) \, X_A⟩ \, $])
 对所有 $X_A ∈ cal(L) \( cal(H)_A \)$ 和 $Y_B ∈ cal(L) \( cal(H)_B \)$。然后 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$⟨Y_B \, cal(N) \( X_A \)⟩$], [$= "Tr"{ Y_B^dagger cal(N) \( X_A \) }$], text(size: 9.2pt)[(5.69)],
  [$$], [$= "Tr"{ Y_B^dagger "Tr"_E { U X_A U^dagger } }$], text(size: 9.2pt)[(5.70)],
  [$$], [$= "Tr"{ \( Y_B^dagger ⊗ I_E \) U X_A U^dagger }$], text(size: 9.2pt)[(5.71)],
  [$$], [$= "Tr"{ U^dagger \( Y_B^dagger ⊗ I_E \) U X_A }$], text(size: 9.2pt)[(5.72)],
  [$$], [$= "Tr"{ [U^dagger \( Y_B ⊗ I_E \) U]^dagger X_A }$], text(size: 9.2pt)[(5.73)],
  [$$], [$= ⟨U^dagger (Y_B ⊗ I_E) U \, X_A⟩ .$], text(size: 9.2pt)[(5.74)]
)
]
 第二个等式来自等距扩展的定义。第三个等式通过应用部分迹的定义得到。第四个等式利用了迹的循环性。由于我们已经证明了 $⟨Y_B \, cal(N) \( X_A \)⟩ = ⟨U^dagger (Y_B ⊗ I_E) U \, X_A⟩$ 对所有 $X_A ∈ cal(L) \( cal(H)_A \)$ 和 $Y_B ∈ cal(L) \( cal(H)_B \)$ 成立，式（5.67）中的陈述也就成立了。 ]


我们可以用另一种方式验证公式（5.67）。假设我们有如下通道$cal(N)$的 Kraus 表示：
#eqn("5.75",[$ cal(N) \( X_A \) = ∑_l V_l X_A V_l^dagger \, $])
 其中对所有 $l$，有 $V_l ∈ cal(L) \( cal(H)_A \, cal(H)_B \)$ 和 $∑_l V_l^dagger V_l = I_A$。该通道的一个等距扩展 $U$ 如公式（5.36）所示：
#eqn("5.76",[$ U = ∑_l V_l ⊗ \| l chevron.r_E \, $])
 其中 ${ \| l chevron.r_E }$ 是某组正交归一基。然后我们可以显式计算公式（5.67）：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$U^dagger \( Y_B ⊗ I_E \) U$], [$= (∑_l V_l^dagger ⊗ chevron.l l \|_E) \( Y_B ⊗ I_E \) (∑_(l') V_(l') ⊗ \| l' chevron.r_E)$], text(size: 9.2pt)[(5.77)],
  [$$], [$= ∑_(l \, l') V_l^dagger Y_B V_(l') chevron.l l \| l' chevron.r_E = ∑_l V_l^dagger Y_B V_l = cal(N)^dagger \( Y_B \) \,$], text(size: 9.2pt)[(5.78)]
)
]
 最后的等式是根据我们之前在（4.238）中计算的结果得出的。



=== 5.3　相干量子测量仪

 #idxterm("量子仪器！相干")考虑量子测量仪的等距扩展是很有用的（我们在第 4.6.8 节讨论了量子测量仪）。当我们回想起量子测量仪是从量子系统到量子系统和经典系统的最一般映射时，这种观点尤为重要。

回想一下第 4.6.8 节，量子仪器对输入 $rho_A ∈ cal(D) \( cal(H)_A \)$ 的作用如下：
#eqn("5.79",[$ rho_A arrow.r ∑_j cal(E)_(A arrow.r B)^j \( rho_A \) ⊗ \| j chevron.r chevron.l j \|_J \, $])
，其中每一个 $cal(E)_(A arrow.r B)^j$ 都是完全正的、迹不增（CPTNI）映射，具有如下形式：
#eqn("5.80",[$ cal(E)_(A arrow.r B)^j \( rho_A \) = ∑_k M_(j \, k) rho_A M_(j \, k)^dagger \, $])
，使得对所有 $j$，都有 $∑_k M_(j \, k)^dagger M_(j \, k) lt.eq I$。

我们现在描述一种特定的相干演化，当我们对某些自由度进行迹操作时，它实现了上述变换。每个 CPTNI 映射 $cal(E)_j$ 的纯扩展如下：
#eqn("5.81",[$ U_(A arrow.r B E)^(cal(E)_j) ≡ ∑_k M_(j \, k) ⊗ \| k chevron.r_E \, $])
 其中算符 $M_(j \, k)$ 作用于输入系统 $A$，而环境系统 $E$ 足够大以容纳所有 CPTNI 映射 $cal(E)_j$。也就是说，如果第一个映射 $cal(E)_1$ 有状态 ${\| 1 chevron.r_E \, dots.h \, \|d_1⟩_E}$，那么第二个映射 $cal(E)_2$ 有状态 ${\|d_1 + 1⟩_E \, dots.h \, \|d_1 + d_2⟩_E}$，以便在 $E$ 上的状态对于仪器中的所有不同映射 $cal(E)_j$ 是正交的。我们可以将这个纯扩展嵌入到（5.79）中的演化，如下所示：
#eqn("5.82",[$ rho_A arrow.r ∑_j cal(U)_(A arrow.r B E)^(cal(E)_j) \( rho_A \) ⊗ \| j chevron.r chevron.l j \|_J \, $])
 其中 $cal(U)_(A arrow.r B E)^(cal(E)_j) \( rho_A \) = U_(A arrow.r B E)^(cal(E)_j) \( rho_A \) \( U_(A arrow.r B E)^(cal(E)_j) \)^dagger$。这种演化并不是完全相干的，但对其稍作修改即可使其完全相干：
#eqn("5.83",[$ ∑_j U_(A arrow.r B E)^(cal(E)_j) ⊗ \| j chevron.r_J ⊗ \| j chevron.r_(E_J) . $])
 相干仪器的完整作用如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_A$], [$arrow.r ∑_(j \, j') U_(A arrow.r B E)^(cal(E)_j) rho_A (U_(A arrow.r B E)^(cal(E)_(j')))^dagger ⊗ \| j chevron.r chevron.l j' \|_J ⊗ \| j chevron.r chevron.l j' \|_(E_J)$], text(size: 9.2pt)[(5.84)],
  [$$], [$= ∑_(j \, k \, j' \, k') M_(j \, k) rho_A M_(j' \, k')^dagger ⊗ \| k chevron.r chevron.l k' \|_E ⊗ \| j chevron.r chevron.l j' \|_J ⊗ \| j chevron.r chevron.l j' \|_(E_J) .$], text(size: 9.2pt)[(5.85)]
)
]
 然后可以检验，对环境自由度$E$ 和 $E_J$ 进行迹操作会重现量子仪器在（5.79）中的作用。



=== 5.4　相干测量



我们通过讨论一个相干测量来结束本章。最后这一节，结合量子信道的等距扩展的概念，表明仅通过使用幺正演化和冯·诺依曼（完全投影）测量，就足以以所谓的“传统主义者”方式描述所有量子理论。

假设我们有一组测量算符 ${M_j}_j$，使得 $∑_j M_j^dagger M_j = I$。在有噪声的量子理论中，我们发现对密度算符为 $rho$ 的量子系统进行测量后的测量后态为 
#eqn("5.86",[$ frac(M_j rho M_j^dagger, p_J \( j \)) \, $])
，其中测量结果 $j$ 以概率 
#eqn("5.87",[$ p_J \( j \) = "Tr"{M_j^dagger M_j rho} . $])
 出现。

我们希望能够以	_相干_的方式在系统 $S$ 上执行上述测量。（5.36）中的同构映射给出了我们如何构建这种相干测量的一个提示。我们可以将相干测量构建为如下同构映射：
#eqn("5.88",[$ U_(S arrow.r S S') ≡ ∑_j M_S^j ⊗ \|j⟩_(S') . $])
 将该同构映射应用于密度算符 $rho_S$，得到以下状态：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(U)_(S arrow.r S S') \( rho_S \)$], [$= U_(S arrow.r S S') rho_S \( U_(S arrow.r S S') \)^dagger$], text(size: 9.2pt)[(5.89)],
  [$$], [$= ∑_(j \, j') M_S^j rho_S \( M_S^(j') \)^dagger ⊗ \| j chevron.r chevron.l j' \|_(S') .$], text(size: 9.2pt)[(5.90)]
)
]
 然后我们可以对系统 $S'$ 应用带有投影算符 ${\| j chevron.r chevron.l j \|}_j$ 的完备投影测量，这将得到以下测量后状态：
#eqmulti("5.91",[$ frac(\( I_S ⊗ \| j chevron.r chevron.l j \|_(S') \) \( cal(U)_(S arrow.r S S') \( rho_S \) \) \( I_S ⊗ \| j chevron.r chevron.l j \|_(S') \), "Tr"{\( I_S ⊗ \| j chevron.r chevron.l j \|_(S') \) \( U_(S arrow.r S S') \( rho_S \) \)})\
= frac(M_S^j rho_S \( M_S^j \)^dagger, "Tr"{\( M_S^j \)^dagger M_S^j rho_S}) ⊗ \| j chevron.r chevron.l j \|_(S') . $])
 结果与（5.86）中的相同。事实上，这与第 4.2 节中提出的量子测量的另一种描述方法相同。


#exer("5.4.1")[ 假设存在一组密度算符 $rho_S^k$ 和一个 POVM ${Lambda_S^k}$ 能以高概率识别这些态，即满足 
#eqn("5.92",[$ ∀ k "Tr"{Lambda_S^k rho_S^k} gt.eq 1 - epsilon \, $])
，其中 $epsilon ∈ \( 0 \, 1 \)$。构造一个相干测量 $U_(S arrow.r S S')$ 并证明该相干测量具有高成功概率，即满足 
#eqn("5.93",[$ lr(|⟨phi.alt_k\|_(R S) chevron.l k \|_(S') U_(S arrow.r S S') \|phi.alt_k⟩_(R S)|) gt.eq 1 - epsilon \, $])
，其中每个 $\|phi.alt_k⟩_(R S)$ 是 $rho_k$ 的一个纯化。 ]




=== 5.5　历史与延伸阅读



量子力学的净化视角长期以来一直是量子信息理论的一部分（例如，参见 Nielsen 和 Chuang（2000）或 Yard（2005））。Stinespring（1955）的早期工作表明，每一个线性 CPTP 映射都可以实现为一个线性等距映射，其输出位于更大的希尔伯特空间上，然后进行部分迹。Giovannetti 和 Fazio（2005）讨论了在我们练习中出现的关于振幅阻尼信道的一些观察结果。Devetak 和 Shor（2005）在权衡编码的背景下引入了广义退相干信道，并且他们还引入了可降量子信道的概念。King 等人（2007）研究了量子 Hadamard 信道。相干仪器和测量出现在 （Devetak 和 （Winter, 2004）；（Devetak, 2005）；Hsieh 等, (2008a)Hsieh、Devetak 和 Winter, ）作为若干量子编码定理中使用的解码器的一部分。我们在第 24 章和第 25 章中利用它们。
