#import "../template.typ": *
== 第 19 章　纠缠操控

纠缠是量子信息中最有用的资源之一。如果爱丽丝和鲍勃以最大纠缠态的形式共享无噪声纠缠，那么他们可以在彼此之间通过经典通信实现量子比特的传送，或者他们可以加倍无噪声量子比特通道传输经典信息的容量。我们将在第21章看到更多的应用，其中他们可以利用无噪声纠缠来辅助在量子通道上传输经典或量子数据。

鉴于最大纠缠的实用性，一个合理的问题是，如果两个空间上分离的方共享非最大纠缠的纯态，他们能完成什么。在量子香农理论框架下，我们进一步假设这两个方共享相同纯纠缠态的多个副本。我们在本章中发现，他们可以通过对各自系统执行局部操作，将这些非最大纠缠态“集中”成最大纠缠的量子比特，并且他们能够实现的最优速率等于“纠缠熵”（原始态的边缘密度算符的量子熵）。因此，纠缠浓缩#idxterm("纠缠浓缩")是无噪声量子香农理论中的另一个基本任务，它 为量子熵提供了不同的操作性解释。纠缠浓缩可能与舒马赫压缩互为补充，因为它为“ebit”一词提供了坚实的量子信息理论解释（就像舒马赫压缩为“qubit”一词所做的那样），并且它在展示纠缠熵是纯双体态纠缠的唯一度量方面起作用。

更一般地说，爱丽丝和鲍勃可以尝试将大量的纯态 $\| psi chevron.r_(A B)$ 副本转化为尽可能多的另一种双体系纯态 $\| phi.alt chevron.r_(A B)$ 副本，仅通过执行局部操作并交换经典信息（称为“LOCC”，#idxterm("LOCC")是“局部操作和经典通信”的缩写）。在允许他们进行的操作上设置限制是很重要的——如果他们可以对系统执行任意全局操作，那么这个任务就变得简单。我们将这种任务称为“纠缠操控”#idxterm("纠缠操控")，作为前面提到的纠缠浓缩任务的推广。

本章的主要结果是，这类纠缠操纵任务的最优转换速率等于$H \( A \)_psi \/ H \( A \)_phi.alt$。也就是说，如果目标是通过LOCC将$\| psi chevron.r_(A B)^(⊗ n)$转换为与$\| phi.alt chevron.r_(A B)^(⊗ n E)$具有非常高保真度的状态，那么这种转化在$n$较大时是可能的，当且仅当$E lt.eq H \( A \)_psi \/ H \( A \)_phi.alt$。这个转换速率$H \( A \)_psi \/ H \( A \)_phi.alt$被称为“纠缠操纵极限”。该定理的可实现性部分通过将任务分为两部分来实现。在第一部分中，Alice和Bob执行纠缠浓缩，将$\| psi chevron.r_(A B)^(⊗ n)$转换为$≈ n H \( A \)_psi$个ebits。下一部分利用一种称为“纠缠稀释”的协议#idxterm("纠缠稀释")，其通过LOCC将$n H \( A \)_phi.alt$个ebits转换为$≈ n$个$\| phi.alt chevron.r_(A B)$的副本。适当调整转换率， 由此可得 $n H \( A \)_psi$ 个量子纠缠比特可以转换为 $≈ n [H \( A \)_psi \/ H \( A \)_phi.alt]$ 份 $\| phi.alt chevron.r_(A B)$，完成直接部分。本定理的逆部分可通过利用一种称为纠缠相对熵的信息量的性质来得出（我们需要的主要性质是，它在 LOCC 通道作用下不会增加，它从不小于相干信息，并且对纯态等于纠缠熵）。

上述提到的纠缠操作定理是量子纠缠资源理论中最重要的结果之一。它表明，当存在大量副本时，纯态纠缠从一种形式转换为另一种形式本质上是可逆的。也就是说，当 $n$ 非常大时，Alice 和 Bob 可以首先将 $\| psi chevron.r_(A B)^(⊗ n)$ 集中为 $≈ n H \( A \)_psi$ ebits。然后，他们可以执行纠缠稀释协议，将这些 $≈ n H \( A \)_psi$ ebits 转回原始状态 $\| psi chevron.r_(A B)^(⊗ n \( 1 - delta \))$，其中 $delta ∈ \( 0 \, 1 \)$ 是一个可以在 $n$ 增大时趋于零的小数。或者，他们可以将原始状态转换为某个除了 ebit 之外的“中间”状态，其速率由纠缠熵的比值给出，但主要 EBIT的优点是它的纠缠熵等于一，因此我们可以将其视为一种单位资源。

证明量子熵#idxterm("冯·诺依曼熵！操作性解释")是纠缠浓缩可实现速率的技术利用了类型方法，该方法在第14.7节和第15.3节分别概述了经典和量子典型性（最重要的性质是性质14.7.5，它指出指数化熵是典型类型类大小的下界）。事后看来，典型类型类在大$n$极限下呈指数增长（与典型集合本身的数量级相同）或许令人惊讶，我们很快会发现这一结果的量子香农理论后果。从某种意义上说，纠缠消减的协议只是纠缠浓缩的“反向运行”，并且额外利用了量子传送。

我们在本章开始时讨论一个关于三份态的纠缠浓缩的简单例子，然后概述更一般的纠缠浓缩和稀释协议是如何运作的。第19.2节给出LOCC的正式定义，并引入纠缠的相对熵（一种LOCC单调量）。第19.3节则详细说明了纠缠操作的信息处理任务，第19.4节陈述了纠缠操作定理，并证明了直接编码部分和逆定理部分。



=== 19.1　纠缠操作概述



本节概述了纠缠浓缩与稀释的主要思想。



==== 19.1.1　三拷贝纠缠浓缩示例

 #idxterm("纠缠浓缩")一个简单的例子说明了纠缠浓缩的基本思想。考虑以下部分纠缠态：
#eqn("19.1",[$ \|Phi_theta⟩_(A B) ≡ cos \( theta \) \| 00 chevron.r_(A B) + sin \( theta \) \| 11 chevron.r_(A B) \, $])
 其中 $theta$ 是某个参数，使得 $0 < theta < pi \/ 2$。Schmidt 分解（定理 3.8.1）保证了上述状态是考虑纯双体纠缠态在量子比特上的最一般形式。现在假设 Alice 和 Bob 共享上述状态的三份拷贝。我们可以用简单的代数重写上述状态的三份拷贝：
#eqmulti("19.2",[$ \|Phi_theta⟩_(A_1 B_1) \|Phi_theta⟩_(A_2 B_2) \|Phi_theta⟩_(A_3 B_3) = cos^3 \( theta \) \| 000 chevron.r_A \| 000 chevron.r_B + sin^3 \( theta \) \| 111 chevron.r_A \| 111 chevron.r_B\
+ sqrt(3) cos \( theta \) sin^2 \( theta \) 1 / sqrt(3) (\| 110 chevron.r_A \| 110 chevron.r_B + \| 101 chevron.r_A \| 101 chevron.r_B + \| 011 chevron.r_A \| 011 chevron.r_B)\
+ sqrt(3) cos^2 \( theta \) sin \( theta \) 1 / sqrt(3) (\| 100 chevron.r_A \| 100 chevron.r_B + \| 010 chevron.r_A \| 010 chevron.r_B + \|001⟩_A \|001⟩_B) \, $])
 其中我们已将 Alice 和 Bob 各自侧的所有系统重新命名为 $A ≡ A_1 A_2 A_3$ 和 $B ≡ B_1 B_2 B_3$。观察系数为 $cos^3 \( theta \)$ 的子空间，其态具有零个“1”的情况是一维的。具有三个“1”的态的子空间也是一维的。 但是，系数为 $cos \( theta \) sin^2 \( theta \)$ 的子空间，其态矢量中有两个“1”，是三维的，对于每个态矢量中有一个“1”的子空间也是如此。

在这种情况下，纠缠浓缩的协议非常直接。Alice 执行由算符 $Pi_0$、$Pi_1$、$Pi_2$、$Pi_3$ 构成的投影测量，其中 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pi_0$], [$≡ \| 000 chevron.r chevron.l 000 \|_A \,$], text(size: 9.2pt)[(19.3)],
  [$Pi_1$], [$≡ \| 001 chevron.r chevron.l 001 \|_A + \| 010 chevron.r chevron.l 010 \|_A + \| 100 chevron.r chevron.l 100 \|_A \,$], text(size: 9.2pt)[(19.4)],
  [$Pi_2$], [$≡ \| 110 chevron.r chevron.l 110 \|_A + \| 101 chevron.r chevron.l 101 \|_A + \| 011 chevron.r chevron.l 011 \|_A \,$], text(size: 9.2pt)[(19.5)],
  [$Pi_3$], [$≡ \| 111 chevron.r chevron.l 111 \|_A .$], text(size: 9.2pt)[(19.6)]
)
]
。投影算符 $Pi_i$ 的下标 $i$ 对应于相应子空间中基态的汉明重量。Bob 可以在他那边执行相同的“汉明重量”测量。以概率 $cos^6 \( theta \) + sin^6 \( theta \)$，该过程会失败，因为它导致 $\| 000 chevron.r_A \| 000 chevron.r_B$ 或 $\| 111 chevron.r_A \| 111 chevron.r_B$，这两者都是没有任何纠缠的乘积态。但以概率 $3 cos^2 \( theta \) sin^4 \( theta \)$，该态位于汉明重量为二的子空间，其形式如下：
#eqn("19.7",[$ 1 / sqrt(3) (\| 110 chevron.r_A \| 110 chevron.r_B + \| 101 chevron.r_A \| 101 chevron.r_B + \| 011 chevron.r_A \| 011 chevron.r_B) \, $])
；以概率 $3 cos^4 \( theta \) sin^2 \( theta \)$，该态位于汉明重量为一的子空间，其形式如下：
#eqn("19.8",[$ 1 / sqrt(3) (\| 100 chevron.r_A \| 100 chevron.r_B + \| 010 chevron.r_A \| 010 chevron.r_B + \| 001 chevron.r_A \| 001 chevron.r_B) . $])
。 然后，Alice 和 Bob 可以在各自的系统上执行局部等距操作，将这些态中的任意一个旋转到具有施密特秩三的最大纠缠态：
#eqn("19.9",[$ 1 / sqrt(3) (\| 0 chevron.r_A \| 0 chevron.r_B + \| 1 chevron.r_A \| 1 chevron.r_B + \| 2 chevron.r_A \| 2 chevron.r_B) . $])




==== 19.1.2　纠缠浓缩概述

 #idxterm("纠缠浓缩")上面概述的简单协议是纠缠浓缩协议的基础，但在这种情况下它不幸地以非忽略的概率失败。另一方面，如果我们允许 Alice 和 Bob 拥有大量纯双体纠缠态的副本，由于典型性性质，在渐近极限下失败的概率变得可以忽略，并且每个类型类子空间包含一个指数级大的最大纠缠态。第 19.4.2 节中直接编码定理的证明使这一直觉得以精确化。

将上述程序推广到任意数量的副本是很直接的。假设 Alice 和 Bob 共享 $n$ 个部分纠缠态 $\|Phi_theta⟩$ 的副本。我们可以将该态写成如下形式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$\|Phi_theta⟩_(A^n B^n)$], [$= ∑_(k = 0)^n cos^(n - k) \( theta \) sin^k \( theta \) ∑_(x : w \( x \) = k) \| x chevron.r_(A^n) \| x chevron.r_(B^n)$], text(size: 9.2pt)[(19.10)],
  [$$], [$= ∑_(k = 0)^n sqrt(binom(n, k)) cos^(n - k) \( theta \) sin^k \( theta \) (1 / sqrt(binom(n, k)) ∑_(x : w \( x \) = k) \| x chevron.r_(A^n) \| x chevron.r_(B^n)) \,$], text(size: 9.2pt)[(19.11)]
)
]
，其中 $w \( x \)$ 是二进制向量 $x$ 的汉明权重。Alice 执行“汉明权重”测量，其投影算符如下：
#eqn("19.12",[$ Pi_k = ∑_(x : w \( x \) = k) \| x chevron.r chevron.l x \|_(A^n) \, $])
，然后他们共享的最大纠缠态的 Schmidt 秩为 $binom(n, k)$。

对协议在大 $n$ 下性能的粗略分析，通过利用斯特林近似和典型性得出。回顾斯特林近似为 $n ! ≈ sqrt(2 pi n) (n \/ e)^n$ 并将 $k \/ n$ 视为常数（就像典型序列的情况一样），这给出了 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$binom(n, k)$], [$= frac(n !, k ! n - k !) ≈ frac(sqrt(2 pi n) (n \/ e)^n, sqrt(2 pi k) (k \/ e)^k sqrt(2 pi (n - k)) ((n - k) \/ e)^(n - k))$], text(size: 9.2pt)[(19.13)],
  [$$], [$= sqrt(frac(n, 2 pi k (n - k))) frac(n^n, (n - k)^(n - k) k^k)$], text(size: 9.2pt)[(19.14)],
  [$$], [$= sqrt(frac(1, 2 pi n (k / n) (1 - k / n))) (frac(n - k, n))^(- (n - k)) (k / n)^(- k)$], text(size: 9.2pt)[(19.15)],
  [$$], [$= \[ "poly" \( n \) \]^(- 1) dot.op 2^(n [- ((n - k) \/ n) log ((n - k) \/ n) - \( k \/ n \) log \( k \/ n \)])$], text(size: 9.2pt)[(19.16)],
  [$$], [$= \[ "poly" \( n \) \]^(- 1) dot.op 2^(n h_2 \( k \/ n \)) \,$], text(size: 9.2pt)[(19.17)]
)
]
，其中 $med h_2$ 是公式（1.1）中的二元熵函数，poly$\( n \)$ 表示至多关于 $med n$ 的多项式项。当 $n$ 很大时，指数项 $2^(n h_2 \( k \/ n \))$ 占主导地位，而多项式项 $(2 pi n (k / n) (1 - k / n))^(- 1 \/ 2)$ 开始表现得仅像一个常数。因此，该协议要求 Alice 对分布 $(cos^2 \( theta \) \, sin^2 \( theta \))$ 进行强典型子空间测量，然后该态以高概率约化为以下形式：
#eqn("19.18",[$ 1 / sqrt(cal(N)) ∑_(k = 0 :\
lr(|k \/ n - sin^2 \( theta \)|) lt.eq delta)^n sqrt(binom(n, k)) cos^(n - k) \( theta \) sin^k \( theta \) (1 / sqrt(binom(n, k)) ∑_(x : w \( x \) = k) \| x chevron.r_(A^n) \| x chevron.r_(B^n)) \, $])
，其中 $cal(N) gt.eq 1 - epsilon$ 是一个适当的归一化常数。 然后，Alice 和 Bob 都执行汉明权重测量，状态会根据测量结果$med k$简化为形式为
#eqn("19.19",[$ 1 / sqrt(\[ "poly" \( n \) \]^(- 1) dot.op 2^(n h_2 \( k \/ n \))) ∑_(x : w \( x \) = k) \| x chevron.r_(A^n) \| x chevron.r_(B^n) \, $])
的状态。在上述过程中，我们采用了（19.13）–（19.17）中的近似，因为 $k \/ n$ 由于典型性而近似为常数 $k \/ n ≈ sin^2 \( theta \)$。上述状态是一个施密特秩为 $\[ "poly" \( n \) \]^(- 1) dot.op 2^(n h_2 \( k \/ n \))$ 的最大纠缠态，并且由假设该状态首先投影到典型子空间，可以推出
#eqn("19.20",[$ h_2 \( k \/ n \) gt.eq h_2 \( sin^2 \( theta \) \) - delta = h_2 \( cos^2 \( theta \) \) - delta \, $])
。然后，Alice 和 Bob 可以执行局部操作将该状态旋转至近似 $n h_2 \( cos^2 \( theta \) \)$ 个 ebit。因此，该过程将原始非最大纠缠态浓缩为 ebit，其速率等于状态 $\|Phi_theta⟩_(A B)$ 在（19.1）中的纠缠熵。上述证明有些粗略，并且仅适用于纠缠的量子比特系统在 一个纯态。《直接编码定理》的证明在第 19.4.2 节中将该证明推广到 $d$ 维系统上的纯纠缠态。



==== 19.1.3　纠缠稀释素描



如果我们不关心协议的经典通信成本，那么纠缠稀释更容易描绘。假设目标是从 $≈ n H \( A \)_phi.alt$ 个纠缠比特创建 $n$ 份 $\| phi.alt chevron.r_(A B)$ 副本。那么 Alice 可以在她的实验室中准备 $n$ 份 $\| phi.alt chevron.r_(A B)$ 副本。她对 $B$ 系统进行舒马赫压缩，这将这些系统压缩到 $≈ n H \( A \)_phi.alt$ 个量子比特，同时只对状态造成很小的扰动（当 $n$ 很大时）。如果她和 Bob 共享 $≈ n H \( A \)_phi.alt$ 个纠缠比特，那么她可以将压缩后的量子比特传送给 Bob（这需要 $≈ n 2 H \( A \)_phi.alt$ 个经典比特）。Bob 接收压缩后的量子比特并解压它们，这就是协议的结束。因此，这个版本的纠缠稀释协议相当直接。稍后，我们将看到经典 通信成本可以小得多——实际上，一个修改后的协议所需的经典比特数量是$n$的子线性，因此在大的$n$极限下所需的经典通信速率趋于零。



=== 19.2　LOCC 与纠缠相对熵



#idxterm("局部操作和经典通信")在描述纠缠操作的信息处理任务之前，我们应当正式定义我们所说的 LOCC，即允许的一组操作。一个 LOCC 通道由以下操作的有限次组合组成：


#listblock((
li([1.], [Alice 执行量子仪器，该仪器同时具有量子和 古典作品。她将古典作品转交给鲍勃，鲍勃随后表演 一个基于所接收经典数据的量子通道。这一序列 动作对应于以下形式的通道：
#eqn("19.21",[$ ∑_x cal(F)_A^x ⊗ cal(G)_B^x \, $])
 其中 ${ cal(F)_A^x }$ 是一组完全正的映射 使得$∑_x cal(F)_A^x$是一个量子通道，且 ${ cal(G)_B^x }$ 是一组量子通道。]),
li([2.], [情况反过来，由 Bob 执行最初的乐器， 他将经典数据转发给爱丽丝，爱丽丝随后执行量子信道 基于经典数据。这一动作序列对应于 在（19.21）中，$A$ 和 $B$ 标签互换。]),
))


一个信息#idxterm("LOCC")度量是一个_LOCC 单调量_#idxterm("LOCC 单调性")，如果它在 LOCC 通道下不会增加。这样的一种信息度量是纠缠的相对熵，定义如下：


#thmbox("定义", "19.2.1", [纠缠的相对熵])[#idxterm("纠缠的相对熵")设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。$rho_(A B)$ 的纠缠相对熵等于 $rho_(A B)$ 与最接近的可分离态之间的“相对熵距离”
#eqn("19.22",[$ E_R \( A \; B \)_rho ≡ min_(sigma_(A B) ∈ "SEP" \( A : B \)) D \( rho_(A B) bar.v.double sigma_(A B) \) . $])


]


根据相对熵对通道的单调性（定理 11.8.1）以及 LOCC 通道将可分状态映射为可分状态的事实，可以得出 $E_R \( A \; B \)_rho$ 是 LOCC 单调量。也就是说，从上面给出的 LOCC 通道的定义可以看出，这类操作具有如下形式的 Kraus 算子 ${ F_A^z ⊗ G_B^z }$，因此 LOCC 通道 $Lambda_(A B)$ 对可分状态 $sigma_(A B) = ∑_y p \( y \) omega_A^y ⊗ tau_B^y$ 的作用如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Lambda_(A B) \( sigma_(A B) \)$], [$= ∑_z (F_A^z ⊗ G_B^z) [∑_y p \( y \) omega_A^y ⊗ tau_B^y] (F_A^z ⊗ G_B^z)^dagger$], text(size: 9.2pt)[(19.23)],
  [$$], [$= ∑_(z \, y) p \( y \) F_A^z omega_A^y (F_A^z)^dagger ⊗ G_B^z tau_B^y (G_B^z)^dagger \,$], text(size: 9.2pt)[(19.24)]
)
]
，显然这是一个可分状态。因此，这意味着对于任意可分状态 $sigma_(A B)$ 和 LOCC 通道 $Lambda_(A B arrow.r A' B')$，我们得到 
#eqn("19.25",[$ D \( rho_(A B) bar.v.double sigma_(A B) \) gt.eq D \( Lambda_(A B arrow.r A' B') \( rho_(A B) \) bar.v.double Lambda_(A B arrow.r A' B') \( sigma_(A B) \) \) gt.eq E_R \( A' \; B' \)_(Lambda \( rho \)) \, $])
，其中第一个不等式来自相对熵的单调性（定理 11.8.1）。由于该不等式对所有 $sigma_(A B) ∈ "SEP" \( A : B \)$ 成立，我们可以得出 
#eqn("19.26",[$ E_R \( A \; B \)_rho gt.eq E_R \( A' \; B' \)_(Lambda \( rho \)) \, $])
，这等价于以下内容：


#thmbox("定理", "19.2.1", none)[ 纠缠的相对熵是一个 LOCC 单调量。 ]


我们需要纠缠相对熵的另外两个性质：


#thmbox("命题", "19.2.1", none)[ 设 $rho_(A B) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B \)$。则纠缠的相对熵永远不小于相干信息：
#eqn("19.27",[$ E_R \( A \; B \)_rho gt.eq max { I \( A chevron.r B \)_rho \, I \( B chevron.r A \)_rho } . $])


]



#proofblock[设 $sigma_(A B) ∈ "SEP" \( A #h(-0.17em) : #h(-0.17em) B \)$。那么 
#eqn("19.28",[$ sigma_(A B) = ∑_y p \( y \) omega_A^y ⊗ tau_B^y lt.eq ∑_y p \( y \) I_A ⊗ tau_B^y = I_A ⊗ sigma_B . $])
 算子不等式成立是因为 $omega_A^y lt.eq I_A$，这 意味着 $∑_y p \( y \) (I_A - omega_A^y) ⊗ tau_B^y$ 是半正定的。然后我们可以得出 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho_(A B) bar.v.double sigma_(A B) \)$], [$gt.eq D \( rho_(A B) bar.v.double I_A ⊗ sigma_B \)$], text(size: 9.2pt)[(19.29)],
  [$$], [$gt.eq min_(sigma_B) D \( rho_(A B) bar.v.double I_A ⊗ sigma_B \)$], text(size: 9.2pt)[(19.30)],
  [$$], [$= I \( A chevron.r B \)_rho .$], text(size: 9.2pt)[(19.31)]
)
]
 第一个不等式由命题 11.8.2 得出。 等号由习题 11.8.3 得出。由于 该不等式对所有 $sigma_(A B) ∈ "SEP" \( A #h(-0.17em) : #h(-0.17em) B \)$ 成立，我们可以 得出 $E_R \( A \; B \)_rho gt.eq I \( A chevron.r B \)_rho$。另一个 不等式通过对称的证明得到。 ]



#thmbox("命题", "19.2.2", none)[ 设 $\| psi chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B$ 为一个纯双分量态。则纠缠的相对熵等于纠缠熵：
#eqn("19.32",[$ H \( A \)_psi = E_R \( A \; B \)_psi . $])


]



#proofblock[根据命题 19.2.1，我们知道 $E_R \( A \; B \)_psi gt.eq I \( A chevron.r B \)_psi = H \( A \)_psi$。所以剩下的是证明另一个不等式。假设 $\| psi chevron.r_(A B)$ 有如下 Schmidt 分解：
#eqn("19.33",[$ \| psi chevron.r_(A B) = ∑_x sqrt(p \( x \)) \| x chevron.r_A ⊗ \| x chevron.r_B . $])
 记 $Delta$ 为下列通道：
#eqn("19.34",[$ Delta \( X \) ≡ P X P + \( I - P \) X \( I - P \) \, $])
 其中 $P ≡ ∑_x \| x chevron.r chevron.l x \|_A ⊗ \| x chevron.r chevron.l x \|_B$。 令 
#eqn("19.35",[$ overline(psi)_(A B) ≡ ∑_x p \( x \) \| x chevron.r chevron.l x \|_A ⊗ \| x chevron.r chevron.l x \|_B . $])
 注意 $overline(psi)_(A B)$ 是一个可分状态。考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \)_psi$], [$= I \( A chevron.r B \)_psi$], text(size: 9.2pt)[(19.36)],
  [$$], [$= D \( psi_(A B) bar.v.double I_A ⊗ psi_B \)$], text(size: 9.2pt)[(19.37)],
  [$$], [$gt.eq D \( Delta \( psi_(A B) \) bar.v.double Delta \( I_A ⊗ psi_B \) \)$], text(size: 9.2pt)[(19.38)],
  [$$], [$= D \( psi_(A B) bar.v.double overline(psi)_(A B) \)$], text(size: 9.2pt)[(19.39)],
  [$$], [$gt.eq min_(sigma_(A B) ∈ "SEP" \( A : B \)) D \( psi_(A B) bar.v.double sigma_(A B) \)$], text(size: 9.2pt)[(19.40)],
  [$$], [$= E_R \( A \; B \)_psi .$], text(size: 9.2pt)[(19.41)]
)
]
 第二个等号来自习题 11.8.3。 第一个不等号来自量子相对熵的单调性（定理 11.8.1）。 第三个等号的依据是 $Delta \( psi_(A B) \) = psi_(A B)$ 和 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Delta \( I_A ⊗ psi_B \)$], [$= P \( I_A ⊗ psi_B \) P + \( I - P \) \( I_A ⊗ psi_B \) \( I - P \) .$], text(size: 9.2pt)[(19.42)],
  [$$], [$= overline(psi)_(A B) + \( I - P \) \( I_A ⊗ psi_B \) \( I - P \) .$], text(size: 9.2pt)[(19.43)]
)
]
。 由于 $psi_(A B)$ 不在 $P$ 投影的子空间之外有支撑，所以有 
#eqn("19.44",[$ D \( psi_(A B) bar.v.double overline(psi)_(A B) + \( I - P \) \( I_A ⊗ psi_B \) \( I - P \) \) = D \( psi_(A B) bar.v.double overline(psi)_(A B) \) . $])
。 这就完成了证明。 ]




=== 19.3　纠缠操作任务



我们现在可以定义一个$(n \, m \/ n \, epsilon)$纠缠操控协议。Alice和Bob从$n$份纯粹的双体纠缠态$\| psi chevron.r_(A B)$开始。然后，他们执行一个LOCC通道$Lambda_(A^n B^n arrow.r A^m B^m)^(\( n \))$，试图将原始状态$\( \| psi chevron.r_(A B) \)^(⊗ n)$转化为$m$份另一种双体纯态$\| phi.alt chevron.r_(A B)$。令$omega_(A^m B^m)$表示LOCC通道后的状态：
#eqn("19.45",[$ omega_(A^m B^m) ≡ Lambda_(A^n B^n arrow.r A^m B^m)^(\( n \)) \( psi_(A B)^(⊗ n) \) . $])
 如果最终状态$omega_(A^m B^m)$与$phi.alt_(A B)^(⊗ m)$在$epsilon$-程度上接近，则协议有$epsilon$误差：
#eqn("19.46",[$ 1 / 2 lr(bar.v.double omega_(A^m B^m) - phi.alt_(A B)^(⊗ m) bar.v.double)_1 lt.eq epsilon \, $])
 其中$epsilon ∈ [0 \, 1]$和纠缠转换率为$m \/ n$。

如果存在一个 $(n \, E - delta \, epsilon)$ 纠缠操纵协议，适用于所有 $epsilon ∈ \( 0 \, 1 \)$、$delta > 0$ 以及足够大的 $n$，我们称某一特定的纠缠操纵速率 $E$ 是可实现的。用于转换 $\| psi chevron.r_(A B) arrow.r \| phi.alt chevron.r_(A B)$ 的纠缠操纵极限 $E \( psi arrow.r phi.alt \)$ 等于所有可实现速率的上确界。



=== 19.4　纠缠操纵定理



我们首先陈述纠缠操作定理，然后在下面分两部分证明它（逆定理和直接编码定理）。


#thmbox("定理", "19.4.1", [纠缠操作])[设 $\| psi chevron.r_(A B) \, \| phi.alt chevron.r_(A B) ∈ cal(H)_A ⊗ cal(H)_B$ 为纯双体态。转换 $\| psi chevron.r_(A B) arrow.r \| phi.alt chevron.r_(A B)$ 的纠缠操作极限等于比率 $H \( A \)_psi \/ H \( A \)_phi.alt$:
#eqn("19.47",[$ E \( psi arrow.r phi.alt \) = frac(H \( A \)_psi, H \( A \)_phi.alt) . $])


]



#thmbox("注记", "19.4.1", none)[ 定理 19.4.1 意味着纠缠浓缩和稀释协议各自都是最优的。也就是说，如果目标是将 $n$ 份 $\| psi chevron.r_(A B)$ 转换为尽可能多的 ebit，那么 ebit 生成的最大速率等于 $H \( A \)_psi$。此外，如果目标是将 $n R$ 个 ebit 转换为 $n$ 份 $\| psi chevron.r_(A B)$，那么 ebit 消耗的最小速率 $R$ 等于 $H \( A \)_psi$。 ]




==== 19.4.1　逆定理



我们现在证明纠缠操作的逆定理，即对于转换$\| psi chevron.r_(A B) arrow.r \| phi.alt chevron.r_(A B)$的纠缠操作极限不超过$H \( A \)_psi \/ H \( A \)_phi.alt$。假设存在一系列LOCC变换${Lambda^(\( n \))}$，每个变换都将$n$份纯态$\| psi chevron.r_(A B)$转换为$m_n$份近似纯态$\| phi.alt chevron.r_(A B)$。也就是说，$Lambda^(\( n \))$满足
#eqn("19.48",[$ 1 / 2 lr(bar.v.double Lambda^(\( n \)) \( psi_(A B)^(⊗ n) \) - phi.alt_(A B)^(⊗ m_n) bar.v.double)_1 lt.eq epsilon \, $])
，其中$epsilon ∈ \( 0 \, 1 \)$。令$omega_(A^(m_n) B^(m_n)) ≡ Lambda^(\( n \)) \( psi_(A B)^(⊗ n) \)$。为了界定速率$m_n \/ n$，我们使用纠缠的相对熵。考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$n H \( A \)_psi$], [$= H \( A^n \)_(psi^(⊗ n))$], text(size: 9.2pt)[(19.49)],
  [$$], [$= E_R \( A^n \; B^n \)_(psi^(⊗ n))$], text(size: 9.2pt)[(19.50)],
  [$$], [$gt.eq E_R \( A^(m_n) \; B^(m_n) \)_omega$], text(size: 9.2pt)[(19.51)],
  [$$], [$gt.eq I \( A^(m_n) chevron.r B^(m_n) \)_omega$], text(size: 9.2pt)[(19.52)],
  [$$], [$gt.eq I \( A^(m_n) chevron.r B^(m_n) \)_(phi.alt^(⊗ m_n)) - f \( m_n \, epsilon \)$], text(size: 9.2pt)[(19.53)],
  [$$], [$= H \( A^(m_n) \)_(phi.alt^(⊗ m_n)) - f \( m_n \, epsilon \)$], text(size: 9.2pt)[(19.54)],
  [$$], [$= m_n H \( A \)_phi.alt - f \( m_n \, epsilon \) .$], text(size: 9.2pt)[(19.55)]
)
]
。第一个等号成立是因为对于张量积态，熵是可加的。第二个等号来自命题19.2.2。第一个不等式成立是因为纠缠的相对熵是LOCC单调量（定理19.2.1）。第二个不等式来自命题19.2.1。第三个不等式 是条件熵连续性的结果（AFW不等式），利用$f \( m_n \, epsilon \) ≡ 2 epsilon m_n log dim \( cal(H)_A \) + g_2 \( epsilon \)$。第三个等号成立是因为纯态的相干信息等于边际熵。最后一个等号成立是因为张量积态的熵是可加的。将所有这些结合起来，我们得到
#eqn("19.56",[$ m_n / n (1 - 2 epsilon log dim \( cal(H)_A \) \/ H \( A \)_phi.alt) lt.eq frac(H \( A \)_psi, H \( A \)_phi.alt) + frac(g_2 \( epsilon \), n H \( A \)_phi.alt) . $])
。因此，如果我们考虑一系列$\( n \, m_n \/ n \, epsilon \)$纠缠操控协议，其速率为$E - delta_n = m_n \/ n$，且满足$lim_(n arrow.r oo) delta_n = 0$，那么上述界限成为
#eqn("19.57",[$ (E - delta_n) (1 - 2 epsilon log dim \( cal(H)_A \) \/ H \( A \)_phi.alt) lt.eq frac(H \( A \)_psi, H \( A \)_phi.alt) + frac(g_2 \( epsilon \), n H \( A \)_phi.alt) . $])
。当取极限$n arrow.r oo$ 和$epsilon arrow.r 0$时，我们发现对于$psi arrow.r phi.alt$，任何可实现的纠缠操控速率$E$ 必然满足以下界限：
#eqn("19.58",[$ E lt.eq frac(H \( A \)_psi, H \( A \)_phi.alt) . $])




==== 19.4.2　直接编码定理



正如本章引言中所讨论的，我们将直接编码定理分为两个部分：纠缠浓缩和纠缠稀释。我们首先讨论纠缠浓缩。为此，有必要讨论一个相关的、完全经典的任务，即随机性浓缩（也称为随机性提取）。



===== 19.4.2.1　随机性浓缩

 #idxterm("随机性集中")在随机性浓缩协议中，目标是从给定的分布中提取尽可能多的近似均匀随机位。由于我们在量子香农理论框架下操作，假设一个序列 $x^n$ 是根据独立同分布 (i.i.d.) 分布 
#eqn("19.59",[$ p_(X^n) \( x^n \) ≡ product_(i = 1)^n p_X \( x_i \) . $])
 生成的。回想第 14.7.1 节中的类型方法。假设 Alice 执行映射 
#eqn("19.60",[$ x^n arrow.r \( t \( x^n \) \, f_t \( x^n \) \) \, $])
，其中 $t \( x^n \)$ 是序列 $x^n$ 的类型（或经验分布），函数 $f_t \( x^n \)$ 是一个索引，用于跟踪给定类型类 $T_t^(X^n)$ 中序列 $x^n$ 中符号的顺序。注意，该映射是可逆的（给定一个输出，可以唯一确定输入）。

例如，所有三位的序列映射如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$000$], [$arrow.r (0 \, 0) \, 001 arrow.r (1 \, 0) \, 010 arrow.r (1 \, 1) \,$], text(size: 9.2pt)[(19.61)],
  [$011$], [$arrow.r (2 \, 0) \, 100 arrow.r (1 \, 2) \, 101 arrow.r (2 \, 1) \,$], text(size: 9.2pt)[(19.62)],
  [$110$], [$arrow.r (2 \, 2) \, 111 arrow.r (3 \, 0) .$], text(size: 9.2pt)[(19.63)]
)
]
 对于二进制序列，类型是汉明重量。因此，$000$ 的类型是 $0$，并且它是该类型类中唯一的序列，因此获得索引 $0$。 此外，$011$ 的类型是 $2$，我们将其标记为该类型类中的第一个序列，索引为 $0$。序列 $101$ 的类型是 $2$，它是该类型类中的第二个序列，索引为 $1$，以此类推。

执行此映射有什么用？首先考虑观察特定类型 $t$ 和索引 $f$ 的联合概率等于 
#eqn("19.64",[$ p_(t \( X^n \) \, f_t \( X^n \)) \( t \, f \) = p_(X^n) \( x^n \) \, $])
，其中 $x^n ∈ T_t^(X^n)$。这是因为映射 $x^n arrow.r \( t \( x^n \) \, f_t \( x^n \) \)$ 是可逆的。进一步考虑对于 $x^n ∈ T_t^(X^n)$，我们有 
#eqn("19.65",[$ p_(X^n) \( x^n \) = product_(x ∈ cal(X)) p_X \( x \)^(N \( x \| x^n \)) = product_(x ∈ cal(X)) p_X \( x \)^(N \( x \| x_t^n \)) = p_(X^n) \( x_t^n \) \, $])
，其中 $x_t^n$ 是类型类 $T_t^(X^n)$ 的一个代表序列（也具有类型 $t$）。那么观察特定类型 $t$ 的概率等于 
#eqn("19.66",[$ p_(t \( X^n \)) \( t \) = ∑_(x^n ∈ T_t^(X^n)) p_(X^n) \( x^n \) = ∑_(x^n ∈ T_t^(X^n)) p_(X^n) \( x_t^n \) = lr(|T_t^(X^n)|) product_(x ∈ cal(X)) p_X \( x \)^(N \( x \| x_t^n \)) . $])
。也就是说，$p_(t \( X^n \)) \( t \)$ 仅依赖于类型类 $lr(|T_t^(X^n)|)$ 的大小和类型 $t$ 的经验分布。这些考虑随后意味着条件概率分布 $p_(f_t \( X^n \) \| t \( X^n \))$ 是均匀的，因为 
#eqn("19.67",[$ p_(f_t \( X^n \) \| t \( X^n \)) \( f \| t \) = frac(p_(t \( X^n \) \, f_t \( X^n \)) \( t \, f \), p_(t \( X^n \)) \( t \)) = 1 / lr(|T_t^(X^n)|) . $])
。也就是说，在观察特定类型 $t$ 的情况下，所有序列 在类型类 $T_t^(X^n)$ 中是均匀分布的。因此，映射 $x^n arrow.r \( t \( x^n \) \, f_t \( x^n \) \)$ 以上述方式“重塑”了 $x^n$ 的分布。

这种“分布重塑”引出了随机性集中协议的第一个想法。给定序列 $x^n$，通过可逆映射 $x^n arrow.r \( t \( x^n \) \, f_t \( x^n \) \)$ 发送它。给定类型 $t$，值 $f = f_t \( x^n \)$ 在大小为 $lr(|T_t^(X^n)|)$ 的集合上是均匀随机的，因此我们可以恢复 $log lr(|T_t^(X^n)|)$ 个均匀随机比特。

上述方法有两个主要问题。首先，一些类型类非常小，几乎没有随机性或根本没有随机性。其次，上述过程产生的随机量不一致：它因类型而异。我们希望的是有一种方法，可以将随机序列 $X^n$ 映射为恰好 $n R$ 位，并且这些 $n R$ 位的分布几乎无法与均匀分布区分开来。

我们如何才能实现这一点？首先，我们应该进行一个预处理步骤，在该步骤中，只有当 $x^n$ 是一个强典型序列时，才继续使用上述方法，否则就声明失败。等价地，只有当 $t \( x^n \)$ 是一个强典型类型时，我们才继续操作，使得经验分布 $N \( x \| x^n \)$ 满足 $max_x lr(|N \( x \| x^n \) - p_X \( x \)|) lt.eq delta$ 对某些 $delta > 0$ 成立。对于足够大的 $n$，根据大数定律（或典型性的“高概率”属性），我们保证该预处理步骤以不大于任意小常数 $epsilon ∈ \( 0 \, 1 \)$ 的概率失败。根据性质 14.7.5，该预处理步骤保证每个强典型类型类的大小有如下界限：
#eqn("19.68",[$ lr(|T_t^(X^n)|) gt.eq 2^(n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \)]) . $])
 注意，我们还有以下上界：
#eqn("19.69",[$ lr(|T_t^(X^n)|) lt.eq 2^(n [H \( X \) + c delta]) \, $])
 因为典型类型类的大小不能超过强典型集的大小，对于某个常数 $c > 0$。因此，预处理步骤解决了第一个问题，因为它保证如果成功的话，我们将至少拥有 $n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \)]$ 个均匀随机位。

从这里，我们可以通过执行散列函数来解决第二个问题，将每个典型类型类散列到大小为 $2^(n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \)]) 2^(- n delta)$ 的集合中，从而将集合的大小减少 $2^(n delta)$ 倍。尽管大小的减少是 $n$ 的指数级，但我们在随机集中率（这是在大 $n$ 极限下的主要关注参数）上只损失 $delta$。也就是说，在协议结束时，我们将得到 $n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \) - delta]$ 位，几乎无法区分于均匀随机位。正如 $n arrow.r oo$ 所示，随机集中率等于每个源符号 $H \( X \)$ 个均匀随机位。

为了得到完整的证明，我们需要以下哈希引理，它提供了一种方法，将在较大集合上的均匀随机变量哈希到较小集合上的变量：


#thmbox("引理", "19.4.1", [哈希])[设 $k$ 和 $l$ 为正整数，使得 $k gt.eq l$（实际上可以认为 $k$ 远大于 $l$）。设 $W_k$ 在集合 ${ 1 \, dots.h \, k }$ 上均匀分布，$W_l$ 在集合 ${ 1 \, dots.h \, l }$ 上均匀分布，且 $W_r$ 在集合 ${1 \, dots.h \, r = ⌈k \/ l⌉}$ 上均匀分布。则存在一个一一对应函数 $g : {1 \, dots.h \, k} arrow.r {1 \, dots.h.c \, l} × {1 \, dots.h \, r}$ 使得
#eqn("19.70",[$ 1 / 2 lr(bar.v.double p_(W_l) × p_(W_r) - p_(g \( W_k \)) bar.v.double)_1 lt.eq l / k . $])


]



#proofblock[将集合 ${1 \, dots.h \, k}$ 分成 $l$ 个区间，每个区间的大小不超过 $r = ⌈k \/ l⌉$。然后取 $g \( w_k \)$ 为一一映射，它输出区间索引以及该区间内的位置。$g \( W_k \)$ 的分布是均匀随机的，对于 $k$ 个可能的 $l dot.op ⌈k \/ l⌉$ 输出值等于 $1 \/ k$，其余位置为零（如果 $k \/ l$ 不是整数，则为未填充的位置）。联合随机变量 $\( W_l \, W_r \)$ 的分布也是均匀随机的，对于每个可能的 $l dot.op ⌈k \/ l⌉$ 值等于 $1 \/ (l dot.op ⌈k \/ l⌉)$。然后这些分布在恰好 $k$ 个可能的输出值上重叠，这意味着两个分布之间的迹距离如下：
#eqn("19.71",[$ lr(bar.v.double p_(g \( W_k \)) - p_(W_l) × p_(W_r) bar.v.double)_1 = k lr(|1 / k - frac(1, l dot.op ⌈k \/ l⌉)|) + (l dot.op ⌈k \/ l⌉ - k) lr(|frac(1, l dot.op ⌈k \/ l⌉)|) . $])
。 考虑到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$k lr(|1 / k - frac(1, l dot.op ⌈k \/ l⌉)|)$], [$= k lr(|frac(⌈k \/ l⌉, k dot.op ⌈k \/ l⌉) - frac(k \/ l, k dot.op ⌈k \/ l⌉)|)$], text(size: 9.2pt)[(19.72)],
  [$$], [$= 1 / ⌈k \/ l⌉ lr(|⌈k \/ l⌉ - k \/ l|) lt.eq 1 / ⌈k \/ l⌉ lt.eq l / k .$], text(size: 9.2pt)[(19.73)]
)
]
。 此外，
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$(l dot.op ⌈k \/ l⌉ - k) lr(|frac(1, l dot.op ⌈k \/ l⌉)|)$], [$= (⌈k \/ l⌉ - k \/ l) lr(|1 / ⌈k \/ l⌉|)$], text(size: 9.2pt)[(19.74)],
  [$$], [$lt.eq 1 / ⌈k \/ l⌉ lt.eq l / k .$], text(size: 9.2pt)[(19.75)]
)
]
。 这就完成了证明。 ]


我们现在可以指定完整的随机性浓缩协议。它从根据$p_(X^n) \( x^n \)$随机生成的序列$x^n$开始。Alice计算该序列是否为强典型序列，如果不是则宣布协议失败。设$tilde(X)^n$为具有以下分布的随机变量：
#eqn("19.76",[$ p_(tilde(X)^n) \( x^n \) ≡ {p_(X^n) \( x^n \) \/ ∑_(x^n ∈ T_delta^(X^n)) p_(X^n) \( x^n \) & upright("if ") x^n ∈ T_delta^(X^n)\
0 & upright("else") \, $])
，其中$T_delta^(X^n)$是强典型集合。该随机变量表示在序列为强典型的条件下的分布。设定速率
#eqn("19.77",[$ R = H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \) - delta . $])
。令$tau_delta$表示分布$p_X$的所有强典型类型集合，序列长度为$n$，容差为$delta$。注意$lr(|tau_delta|) lt.eq (n + 1)^(lr(|cal(X)|))$（参见性质14.7.1），因此记录类型只需要$lr(|cal(X)|) log \( n + 1 \)$位。如果$x^n$是强典型的，则Alice应用一一对应映射
#eqn("19.78",[$ x^n arrow.r \( t \( x^n \) \, g_t \( f_t \( x^n \) \) \) \, $])
。 其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$t$], [$: T_delta^(X^n) arrow.r tau_delta \,$], text(size: 9.2pt)[(19.79)],
  [$g_t$], [$: T_t^(X^n) arrow.r {0 \, 1}^(n R) × {0 \, 1}^(n [\( 1 + c \) delta + eta \( lr(|cal(X)|) delta \) + lr(|cal(X)|) 1 / n log \( n + 1 \)]) \,$], text(size: 9.2pt)[(19.80)]
)
]
与$g_t$是一一对应函数，由引理19.4.1保证，且具有$k = lr(|T_t^(X^n)|)$和$l = 2^(n R)$。令$W_("out")$表示在集合${0 \, 1}^(n R)$上的统一随机变量，令$W_("rem") \| t \( tilde(X)^n \) = t$表示在${0 \, 1}^(n [\( 1 + c \) delta + eta \( lr(|cal(X)|) delta \) + lr(|cal(X)|) 1 / n log \( n + 1 \)])$的大小为$⌈k \/ l⌉$的子集上的条件随机变量。根据我们在（19.67）周围的讨论，条件随机变量$f_t \( tilde(X)^n \) \| t \( tilde(X)^n \) = t$，对于$t ∈ tau_delta$，是一个统一随机变量。因此，我们可以应用引理19.4.1，取$k = lr(|T_t^(X^n)|)$和$l = 2^(n R)$，并得到
#eqmulti("19.81",[$ 1 / 2 lr(bar.v.double p_(g_t \( f_t \( tilde(X)^n \) \) \| t \( tilde(X)^n \) = t) - p_(W_("out")) × p_(W_("rem") \| t \( tilde(X)^n \) = t) bar.v.double)_1 lt.eq 2^(n R) / lr(|T_t^(X^n)|)\
lt.eq 2^(n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \) - delta]) / 2^(n [H \( X \) - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \)]) = 2^(- n delta) . $])
。然后这个界足以让我们得出结论
#eqn("19.82",[$ 1 / 2 lr(bar.v.double p_(t \( tilde(X)^n \) \, g_t \( f_t \( tilde(X)^n \) \)) - p_(t \( tilde(X)^n \) \, W_("rem")) × p_(W_("out")) bar.v.double)_1 lt.eq 2^(- n delta) \, $])
，因为
#eqmulti("19.83",[$ lr(bar.v.double p_(t \( tilde(X)^n \) \, g_t \( f_t \( tilde(X)^n \) \)) - p_(t \( tilde(X)^n \) \, W_("rem")) × p_(W_("out")) bar.v.double)_1\
= ∑_(t ∈ tau_delta) p_(t \( tilde(X)^n \)) \( t \) lr(bar.v.double p_(g_t \( f_t \( tilde(X)^n \) \) \| t \( tilde(X)^n \) = t) - p_(W_("out")) × p_(W_("rem") \| t \( tilde(X)^n \) = t) bar.v.double)_1 . $])
。

对于所有 $epsilon ∈ \( 0 \, 1 \)$ 和足够大的 $n$，我们知道 $P ≡ ∑_(x^n ∈ T_delta^(X^n)) p_(X^n) \( x^n \) gt.eq 1 - epsilon$。然后我们可以得出分布 $p_(tilde(X)^n)$ 和 $p_(X^n)$ 几乎无法区分，因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double p_(X^n) - p_(tilde(X)^n) bar.v.double)_1$], [$= ∑_(x^n ∈ T_delta^(X^n)) lr(|p_(X^n) \( x^n \) - p_(X^n) \( x^n \) \/ P|) + ∑_(x^n ∈.not T_delta^(X^n)) p_(X^n) \( x^n \)$], text(size: 9.2pt)[(19.84)],
  [$$], [$= ∑_(x^n ∈ T_delta^(X^n)) lr(|1 - P|) frac(p_(X^n) \( x^n \), P) + ∑_(x^n ∈.not T_delta^(X^n)) p_(X^n) \( x^n \)$], text(size: 9.2pt)[(19.85)],
  [$$], [$lt.eq 2 epsilon .$], text(size: 9.2pt)[(19.86)]
)
]
。然后我们最终可以得出 
#eqn("19.87",[$ 1 / 2 lr(bar.v.double p_(t \( X^n \) \, g_t \( f_t \( X^n \) \)) - p_(t \( tilde(X)^n \) \, W_("rem")) × p_(W_("out")) bar.v.double)_1 lt.eq epsilon + 2^(- n delta) \, $])
，通过将三角不等式应用于（19.82）和（19.86），并利用 
#eqn("19.88",[$ lr(bar.v.double p_(r \( Z \)) - p_(r \( Y \)) bar.v.double)_1 = lr(bar.v.double p_Z - p_Y bar.v.double)_1 $])
 对随机变量 $Z$ 和 $Y$ 以及一对一映射 $r$ 的事实。

随机性浓缩协议的最后一步包括丢弃包含 $t$ 的类型寄存器和 $W_("rem")$ 寄存器。关于丢弃的迹距离的单调性意味着 
#eqn("19.89",[$ 1 / 2 lr(bar.v.double "Tr"_(W_("rem")) { p_(g_t \( f_t \( X^n \) \)) } - p_(W_("out")) bar.v.double)_1 lt.eq epsilon + 2^(- n delta) . $])
。尽管随机性浓缩的最后一步包括这种丢弃，但我们使用一一函数开发了该协议，因为这对于我们随后讨论的纠缠浓缩之后开发纠缠稀释协议是必不可少的。



===== 19.4.2.2　纠缠浓缩

 #idxterm("纠缠浓缩")我们实际上在上一节中完成了“大部分工作”，当时在开发随机性浓缩的方法时。我们现在只需要以相干的方式应用（19.78）中的一对一映射，就可以得到纠缠浓缩的方法。在纠缠浓缩的设置下，Alice 和 Bob 从 $n$ 份状态 $\| psi chevron.r_(A B)$ 开始。假设 $\| psi chevron.r_(A B)$ 有如下形式的 Schmidt 分解：
#eqn("19.90",[$ \| psi chevron.r_(A B) = ∑_(x ∈ cal(X)) sqrt(p_X \( x \)) \| x chevron.r_A \| x chevron.r_B . $])
 那么状态 $\| psi chevron.r_(A B)^(⊗ n)$ 具有如下形式：
#eqn("19.91",[$ \| psi chevron.r_(A B)^(⊗ n) = ∑_(x^n ∈ cal(X)^n) sqrt(p_(X^n) \( x^n \)) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n) . $])
 因此我们需要找出 Alice 和 Bob 可以各自执行的局部量子通道，以便将该状态转换为尽可能多的 ebit。在执行此操作之前，我们陈述以下引理，这将使我们能够量化 经典协议的相干版本的性能：


#thmbox("引理", "19.4.2", none)[ 设 $p_X$ 和 $q_X$ 为概率分布，使得 
#eqn("19.92",[$ lr(bar.v.double p_X - q_X bar.v.double)_1 lt.eq epsilon . $])
 那么量子态 $\| psi^p chevron.r_(A B) ≡ ∑_x sqrt(p_X \( x \)) \| x chevron.r_A \| x chevron.r_B$ 和 $\| psi^q chevron.r_(A B) ≡ ∑_x sqrt(q_X \( x \)) \| x chevron.r_A \| x chevron.r_B$ 满足 
#eqn("19.93",[$ lr(bar.v.double psi_(A B)^p - psi_(A B)^q bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])


]



#proofblock[考虑$\| psi^p chevron.r_(A B)$与$\| psi^q chevron.r_(A B)$之间的量子保真度等于分布$p_X$与$q_X$的经典保真度：
#eqn("19.94",[$ sqrt(F) \( psi_(A B)^p \, psi_(A B)^q \) = lr(|chevron.l psi^q \| psi^p chevron.r_(A B)|) = ∑_x sqrt(q_X \( x \) p_X \( x \)) . $])
 根据推论 9.3.1，我们可以得出 $F \( psi_(A B)^p \, psi_(A B)^q \) gt.eq 1 - epsilon$。 推论 9.3.2 反过来又意味着（19.93）。 ]


设 $U_(A^n arrow.r T W_("out") W_("rem"))$ 表示下列单射映射在（19.78）中的等距实现：
#eqn("19.95",[$ U_(A^n arrow.r T W_("out") W_("rem")) ≡ ∑_(x^n ∈ T_delta^(X^n)) \| t \( x^n \) \, g_t \( f_t \( x^n \) \) chevron.r_(T W_("out") W_("rem")) chevron.l x^n \|_(A^n) . $])
 然后我们将爱丽丝的编码设为如下量子信道：
#eqn("19.96",[$ cal(E)_(A^n arrow.r T W_("out") W_("rem")) \( Y_(A^n) \) ≡ U Pi_(A^n)^delta Y_(A^n) Pi_(A^n)^delta U^dagger + "Tr"{ \( I_(A^n) - Pi_(A^n)^delta \) Y_(A^n) } sigma_(T W_("out") W_("rem")) \, $])
 其中 $Pi_(A^n)^delta$ 是密度算符 $∑_(x ∈ cal(X)) p_X \( x \) \| x chevron.r chevron.l x \|_A$ 的强典型投影算符，$sigma_(T W_("out") W_("rem"))$ 是寄存器 $T W_("out") W_("rem")$ 的某个状态。该信道将爱丽丝系统的典型子空间等距嵌入到寄存器 $T W_("out") W_("rem")$ 中。设 $cal(E)_(B^n arrow.r \( T W_("out") W_("rem") \)_B)$ 表示鲍勃的相同编码，并且设 $cal(E)_(A^n)$ 和 $cal(E)_(B^n)$ 分别作为爱丽丝和鲍勃编码的简写。

令 $\| tilde(psi)^n chevron.r_(A^n B^n)$ 表示以下状态：
#eqn("19.97",[$ \| tilde(psi)^n chevron.r_(A^n B^n) ≡ ∑_(x^n ∈ cal(X)^n) sqrt(p_(tilde(X)^n) \( x^n \)) \| x^n chevron.r_(A^n) \| x^n chevron.r_(B^n) \, $])
   其中分布 $p_(tilde(X)^n)$ 定义在（19.76）中。通过调用（19.86）和引理 19.4.2，我们得到 
#eqn("19.98",[$ lr(bar.v.double psi_(A B)^(⊗ n) - tilde(psi)_(A^n B^n)^n bar.v.double)_1 lt.eq 2 sqrt(2 epsilon) . $])
   迹距离的单调性随后表明 
#eqn("19.99",[$ lr(bar.v.double \( cal(E)_(A^n) ⊗ cal(E)_(B^n) \) \( psi_(A B)^(⊗ n) \) - \( cal(E)_(A^n) ⊗ cal(E)_(B^n) \) \( tilde(psi)_(A^n B^n)^n \) bar.v.double)_1 lt.eq 2 sqrt(2 epsilon) . $])
   考虑分布 $p_(t \( tilde(X)^n \) \, W_("rem")) × p_(W_("out"))$ 的相干版本是以下状态：
#eqn("19.100",[$ Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R) \, $])
   其中 $Upsilon_(T_A W_(A') T_B W_(B'))$ 是分布 $p_(t \( tilde(X)^n \) \, W_("rem"))$ 的相干版本，   定义为 
#eqn("19.101",[$ \| Upsilon chevron.r_(T_A W_(A') T_B W_(B')) ≡ ∑_(t ∈ tau_delta \, w) sqrt(p_(t \( tilde(X)^n \) \, W_("rem")) \( t \, w \)) \| t \, w chevron.r_(T_A W_(A')) \| t \, w chevron.r_(T_B W_(B')) \, $])
   以及 $\| Phi^(+) chevron.r_(A B) ≡ [\| 00 chevron.r_(A B) + \| 11 chevron.r_(A B)] \/ sqrt(2)$。通过调用（19.82）和引理 19.4.2，我们得到 
#eqn("19.102",[$ lr(bar.v.double \( cal(E)_(A^n) ⊗ cal(E)_(B^n) \) \( tilde(psi)_(A^n B^n)^n \) - Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R) bar.v.double)_1 lt.eq 2 sqrt(2 dot.op 2^(- n delta)) . $])
   将三角不等式应用于（19.99）和（19.102），我们得到 
#eqn("19.103",[$ lr(bar.v.double \( cal(E)_(A^n) ⊗ cal(E)_(B^n) \) \( psi_(A B)^(⊗ n) \) - Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R) bar.v.double)_1 lt.eq 2 [sqrt(2 epsilon) + sqrt(2 dot.op 2^(- n delta))] . $])


最后一步是让 Alice 和 Bob 丢弃寄存器 $T_A T_B W_(A') W_(B')$，这意味着 
#eqn("19.104",[$ lr(bar.v.double \( \( "Tr"_(T_A W_(A')) compose cal(E)_(A^n) \) ⊗ \( "Tr"_(T_B W_(B')) compose cal(E)_(B^n) \) \) \( psi_(A B)^(⊗ n) \) - (Phi_(A B)^(+))^(⊗ n R) bar.v.double)_1 lt.eq 2 [sqrt(2 epsilon) + sqrt(2 dot.op 2^(- n delta))] . $])
。生成 Ebit 的速率等于 $R = H \( A \)_psi - eta \( lr(|cal(X)|) delta \) - lr(|cal(X)|) 1 / n log \( n + 1 \) - delta$。不需要经典通信。至此，纠缠浓缩的证明完成。



===== 19.4.2.3　纠缠稀释

 #idxterm("纠缠稀释")我们已经在第 19.1.3 节概述过一个纠缠稀释协议。然而，那里的协议草图使用的经典通信远超过必要。这里，我们展示了纠缠稀释所需的经典通信率在 $n$ 变大时会消失。这个结果表明，对于纯态的纠缠资源理论确实是一个可逆理论，从这个意义上说，我们唯一需要计算的资源是纠缠转换率，因为经典通信率可以忽略不计。

我们现在讨论这样一个纠缠稀释协议。主要思想实际上只是将上一节的纠缠浓缩协议“倒着运行”。因此，我们保留系统标签与上一节相同。设爱丽丝和鲍勃在开始时共享以下最大纠缠态：
#eqn("19.105",[$ Phi_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R) \, $])
 考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$log dim \( cal(H)_(T_A) \)$], [$= lr(|cal(X)|) log n \,$], text(size: 9.2pt)[(19.106)],
  [$log dim \( cal(H)_(W_(A')) \)$], [$= n \( 1 + c \) delta + n eta \( lr(|cal(X)|) delta \) + lr(|cal(X)|) log n \,$], text(size: 9.2pt)[(19.107)]
)
]
，这意味着状态 $Phi_(T_A W_(A') T_B W_(B'))$ 中的总 ebit 数量等于 $n \( 1 + c \) delta + n eta \( lr(|cal(X)|) delta \) + 2 lr(|cal(X)|) log n$，并且他们总体共享的 ebit 总数等于 $n H \( A \)_psi + n c delta + lr(|cal(X)|) log n$。爱丽丝在她的实验室中本地准备状态 $Upsilon_(T_A W_(A') T_B W_(B'))$，并使用状态 $Phi_(T_A W_(A') T_B W_(B'))$ 将 $Upsilon$ 的 $T_B W_(B')$ 系统传送给鲍勃。这需要 
#eqn("19.108",[$ 2 [n \( 1 + c \) delta + n eta \( lr(|cal(X)|) delta \) + 2 lr(|cal(X)|) log n] $])
 位经典通信。此时，爱丽丝和鲍勃共享以下状态：
#eqn("19.109",[$ Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R) . $])
 然后他们各自执行以下量子信道，这本质上是（19.96）中编码的“逆过程”：
#eqn("19.110",[$ cal(E)^((- 1)) \( Z \) = U^dagger Z U + "Tr"{ \( I - U U^dagger \) Z } omega \, $])
，其中$U$是（19.95）中定义的等距映射$$，并且$omega$是任何在$"span"{ \| x^n chevron.r : x^n ∈ T_delta^(X^n) }$中有支撑的状态。事实上，由于$tilde(psi)_(A^n B^n)^n$完全在$"span"{ \| x^n chevron.r : x^n ∈ T_delta^(X^n) }$中有支撑，因此可以推得
#eqn("19.111",[$ \( cal(E)_(A^n)^(\( - 1 \)) ⊗ cal(E)_(B^n)^(\( - 1 \)) \) \( cal(E)_(A^n) ⊗ cal(E)_(B^n) \) \( tilde(psi)_(A^n B^n)^n \) = tilde(psi)_(A^n B^n)^n \, $])
，这与在（19.102）中应用迹距离的单调性一起，意味着
#eqn("19.112",[$ lr(bar.v.double tilde(psi)_(A^n B^n)^n - \( cal(E)_(A^n)^(\( - 1 \)) ⊗ cal(E)_(B^n)^(\( - 1 \)) \) (Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R)) bar.v.double)_1 lt.eq 2 sqrt(2 dot.op 2^(- n delta)) . $])
。将三角不等式应用于（19.98）和（19.112），我们得到
#eqn("19.113",[$ lr(bar.v.double psi_(A B)^(⊗ n) - \( cal(E)_(A^n)^(\( - 1 \)) ⊗ cal(E)_(B^n)^(\( - 1 \)) \) (Upsilon_(T_A W_(A') T_B W_(B')) ⊗ (Phi_(A B)^(+))^(⊗ n R)) bar.v.double)_1 lt.eq 2 [sqrt(epsilon) + sqrt(2 dot.op 2^(- n delta))] \, $])
，这就得出了误差分析的结论。

形成 $psi_(A B)^(⊗ n)$ 所需的 ebit 速率等于每份 $psi_(A B)$ $H \( A \)_psi + c delta + lr(|cal(X)|) / n log n$ 个 ebit，所需的经典通信速率为每份 $psi_(A B)$ $2 [\( 1 + c \) delta + eta \( lr(|cal(X)|) delta \) + 2 lr(|cal(X)|) 1 / n log n]$ 个 cbit。对于大的 $n$，我们可以取 $delta$ 的数量级为 $sqrt(n)$，中心极限定理表明我们可以实现任何常数误差 $epsilon ∈ \( 0 \, 1 \)$（这是一个典型性修改版本，其中 $delta$ 随 $n$ 变化）。同时，ebit 速率收敛到 $H \( A \)_psi$，而经典通信速率则消失。

子小节{纠缠操作}

我们现在可以将纠缠浓缩和稀释结合起来，给出一个可实现的纠缠操作协议的通用策略。这里的目标是将 $n$ 份 $psi_(A B)$ 转换为尽可能多的 $phi.alt_(A B)$ 份。为此，Alice 和 Bob 首先进行纠缠浓缩协议，该协议将 $n$ 份 $psi_(A B)$ 转换为 $≈ n H \( A \)_psi$ 个近似 Ebit。然后，使用纠缠稀释和可忽略的经典通信率，他们可以将这些 $≈ n H \( A \)_psi$ 个近似 Ebit 转换为 $≈ n [H \( A \)_psi \/ H \( A \)_psi]$ 个近似 $phi.alt_(A B)$ 副本。随着 $n$ 变大，协议的误差可以任意小，纠缠转换的速率接近 $H \( A \)_psi \/ H \( A \)_psi$。



=== 19.5　结论语



纠缠浓缩是量子香农理论中最早被发现的协议之一。该协议利用了经典信息理论的基本工具之一（类型方法），但它以相干的方式应用该方法，使得类型类测量仅获取类型本身，而不会获得其他信息。在这方面，该协议类似于舒马赫压缩（因为它仅获取执行协议所需的必要信息，并保留相干叠加），我们将在未来的量子香农理论协议中继续看到以相干方式应用经典技术的这一思想。例如，量子信道上的量子通信协议就是在量子信道上传输私有经典信息的协议的相干版本。



=== 19.6　历史与延伸阅读



Elias（1972）在一篇早期论文中构建了一个随机性集中协议。Bennett 等人（1996a）Bennett、Bernstein、Popescu 和 Schumacher（）提出了两种不同的纠缠集中协议（其中一种我们在本章中进行了开发）。Nielsen（1999）随后将纠缠集中协议与支配理论联系起来。Lo 和 Popescu（2001）；Lo 和 Popescu（1999）研究了纠缠集中以及逆协议（纠缠稀释）的经典通信成本。Hayden 和 Winter（2003）描述了纠缠稀释的经典通信成本，Harrow 和 Lo（2004）也做了类似的研究。Kaye 和 Mosca（2001）开发了用于纠缠集中的实际网络，最近，Blume-Kohout 等人（2014）通过考虑...将这一研究方向进一步推进。 用于纠缠浓缩的流式协议。Hayashi 和 Matsumoto（2001）还开发了用于通用纠缠浓缩的协议。

Vedral 和 Plenio（1998）引入了纠缠相对熵，作为量子信息理论中最早的 LOCC 单调量之一。命题 19.2.1 归功于 Plenio 等（2000）。

超越这里考虑的设置，研究人员还考虑了纠错指数、强反定理以及纠缠操控任务的二阶刻画（我们在第 20.7 节解释这些术语的含义）。Lo 和 Popescu（2001）为纠缠浓缩建立了强反定理。Hayashi 等人（2003）推导了纠缠浓缩的错误指数和精确强反定理。Kumagai 和 Hayashi（2013）建立了纠缠浓缩和稀释的精确二阶刻画。
