#import "../template.typ": *
== 第 16 章　装填引理

打包引理是一种通用方法，使一方能够将经典信息“打包”或编码到希尔伯特空间中，以便另一方能够区分这些编码的信息。第一方可以准备一个量子态的集合，而另一方可以使用一组投影算子，从而构建量子测量。如果该集合和投影算子满足#idxterm("打包引理")打包引理的条件，那么它保证存在一种方案，使第二方能够区分第一方准备的经典信息。

打包引理的陈述相当一般，这种方法有一个很大的优点，因为我们可以将其作为许多编码定理的基础。我们可以使用打包引理证明的编码定理示例包括霍莱沃–舒马赫–韦斯特莫兰（HSW）定理#idxterm("HSW 定理")，用于通过量子信道传输经典信息，以及纠缠辅助经典容量定理，用于通过纠缠辅助量子信道传输经典信息（此外，第22章显示这两种协议足以生成量子香农理论中已知的大多数协议）。结合下一章的覆盖引理，打包引理提供了一种通过量子信道传输私人经典信息的方法。 通道，而这种技术反过来又提供了一种通过量子通道传递量子信息的方法。只要我们能够确定满足打包引理条件的系综和投影算子集合，我们就可以以直接的方式应用它。例如，我们在第 20 章证明 HSW 编码定理，主要依靠上一章中证明的典型子空间和条件典型子空间的性质，其中的一些性质与打包引理的条件是等价的。

打包引理是一个“单次”引理，因为它适用于一个不局限于量子信道的独立同分布使用的一般场景。这种“单次”方法部分解释了我们为什么能够将其应用于各种情境。证明“单次”结果并将其应用于独立同分布场景的技巧，是量子香农理论中的一种常见攻击方法（第17章也通过建立覆盖引理来实现这一点，这有助于确定在量子信道上发送私人经典信息的方法）。

我们在下一节开始一个简单的例子，说明打包引理的主要思想。然后我们推广这一设置，并给出打包引理的陈述。我们在几个部分中剖析其证明，这些部分解释了代码的随机选择、量子测量（称为“平方根测量”）的构造，以及错误分析。然后我们展示如何使打包引理去随机化，从而存在一些方案，可以将经典信息打包到希尔伯特空间中，并且每个经典信息被确定的错误概率可以忽略不计。最后，我们展示另一种量子测量，称为顺序解码器，也可以被接收方用来解码传输的消息。



=== 16.1　入门示例



假设爱丽丝想要向鲍勃传递经典信息，并且进一步假设她可以使用以下 BB84 系列为鲍勃准备消息：
#eqn("16.1",[$ {\| 0 chevron.r \, \| 1 chevron.r \, \| + chevron.r \, \| - chevron.r} \, $])
，其中每个状态出现的概率相等。让我们将上述每个状态标记为经典索引 $a$、$b$、$c$ 和 $d$，以便 $a$ 标记 $\| 0 chevron.r$，$b$ 标记 $\| 1 chevron.r$，等等。她不能使用所有状态来传输经典信息，因为例如 $\| 0 chevron.r$ 和 $\| + chevron.r$ 是非正交状态，并且没有测量可以以高概率区分它们。

爱丽丝如何使用这个组合与鲍勃通信？她可以选择BB84组合中的一个子集来传输经典信息。她可以选择状态$\| 0 chevron.r$和$\| 1 chevron.r$来编码一个经典比特的信息。然后鲍勃可以在基�${\| 0 chevron.r \, \| 1 chevron.r}$上进行完整的投影测量，以确定爱丽丝编码的信息。或者，爱丽丝和鲍勃可以以类似的方式使用状态$\| + chevron.r$和$\| - chevron.r$来编码一个经典比特的信息。

在上面的例子中，Alice 只能使用标签 $a$ 和 $b$ 发送两个消息。我们说标签 $a$ 和 $b$ 构成了_代码_。状态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 是_码字_，投影算符 $\| 0 chevron.r chevron.l 0 \|$ 和 $\| 1 chevron.r chevron.l 1 \|$ 各是一个_码字投影算符_，而投影算符 $\| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \|$ 是_代码投影算符_（在这种情况下，代码投影算符投影到整个希尔伯特空间）。

上述例子中的构造提供了一种方法，用于使用某个集合将经典信息“打包”到希尔伯特空间中，但打包的空间是有限的。对于 例如，不可能将多于一比特的经典信息编码到一个量子比特中，使得其他人能够可靠地访问这些经典信息——这就是#idxterm("霍列沃界") Holevo界（习题 11.9.2）的陈述。



=== 16.2　打包引理的设定



我们将上述例子推广，以展示爱丽丝如何有效地将经典信息打包到希尔伯特空间中，使得鲍勃能够以高概率检索这些信息。假设爱丽丝用于通信的资源是她可以为鲍勃准备的一组量子态的集合 ${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$，其中这些态 $sigma_x$ 并不一定完全可区分。我们将该集合定义如下：


#thmbox("定义", "16.2.1", [集合])[ 假设 $cal(X)$ 是一个大小为 $lr(|cal(X)|)$ 的集合，其元素为 $x$，并且假设 $X$ 是一个概率密度函数为 $p_X \( x \)$ 的随机变量。假设我们有一个量子态的集合 ${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$，其中我们将每个实现 $x$ 编码为量子态 $sigma_x ∈ cal(D) \( cal(H) \)$。该集合的期望密度算符为 
#eqn("16.2",[$ sigma ≡ ∑_(x ∈ cal(X)) p_X \( x \) sigma_x . $])


]


爱丽丝如何利用这个集合可靠地将经典信息传送给鲍勃？正如上一节的例子所示，爱丽丝可以从集合 $cal(X)$ 中选择一部分消息，而鲍勃的任务是尽可能区分这部分状态。我们为他提供了一些工具：一个	_编码_子空间投影 $Pi$ 和一组具有某些理想属性的 	_码字_子空间投影 ${Pi_x}_(x ∈ cal(X))$（我们将在下文更详细地解释这些术语）。大致来说，他可以使用这些投影来构建一个量子测量，从而确定爱丽丝发送的消息。他希望几乎可以确定接收到的状态位于编码子空间投影 $Pi$ 所投影的子空间中。他还希望使用码字子空间投影 ${Pi_x}_(x ∈ cal(X))$ 来 确定爱丽丝发送的经典信息。如果集合和投影算子满足某些条件，即打包引理的四个条件，那么鲍勃就有可能建立一个测量，使爱丽丝能够可靠地与他通信。

假设 Alice 为编码经典信息选择了 $cal(X)$ 的某个子集 $cal(C)$。Alice 选择的子集 $cal(C)$ 构成一个_码_。我们用带有元素标记为 $m$ 的消息集 $cal(M)$ 对码 $cal(C)$ 进行索引。集合 $cal(M)$ 包含 Alice 想要传送给 Bob 的消息，我们假设她以相等的概率选择每条消息 $m$。因此，Alice 用来传输经典信息的子集合如下：
#eqn("16.3",[$ {1 / lr(|cal(M)|) \, sigma_(c_m)} \, $])
，其中每个 $c_m$ 是一个_码字_，其取值依赖于消息 $m$ 并取值于 $cal(X)$。

鲍勃需要一种方法来确定爱丽丝传输的经典信息。量子力学提供的获取经典信息的最通用方法是 POVM。因此，鲍勃执行某种由 POVM ${ Lambda_m }_(m ∈ cal(M))$ 描述的测量。鲍勃通过使用码字子空间投影 ${Pi_x}_(x ∈ cal(X))$ 和码子空间投影 $Pi$ 来构造这个 POVM（我们在打包引理的证明中给出了一个明确构造，称为“平方根”测量——稍后我们将给出一种不同的构造，称为顺序解码）。如果爱丽丝传输信息 $m$，鲍勃正确检索该信息 $m$ 的概率如下：
#eqn("16.4",[$ "Tr"{Lambda_m sigma_(c_m)} . $])
 因此，使用码 $cal(C)$ 时，给定信息 $m$ 的错误概率如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$p_e \( m \, cal(C) \)$], [$≡ 1 - "Tr"{Lambda_m sigma_(c_m)}$], text(size: 9.2pt)[(16.5)],
  [$$], [$= "Tr"{(I - Lambda_m) sigma_(c_m)} .$], text(size: 9.2pt)[(16.6)]
)
]


我们对爱丽丝和鲍勃选择的代码 $cal(C)$ 的性能感兴趣，并且我们考虑三种不同的性能衡量方法。


#listblock((
li([1.], [衡量性能的第一个也是最强的指标是 _maximal 代码错误概率_$cal(C)$。代码$cal(C)$具有 最大错误概率 $epsilon$ if
#eqn("16.7",[$ epsilon = max_(m ∈ cal(M)) p_e \( m \, cal(C) \) . $])
]),
li([2.], [性能的较弱度量是_代码的平均错误概率_$macron(p)_e \( cal(C) \)$#emph[]$cal(C)$，其中
#eqn("16.8",[$ macron(p)_e \( cal(C) \) ≡ 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) p_e \( m \, cal(C) \) . $])
]),
li([3.], [第三个性能度量甚至比前两个还要弱，但在数学证明中却被证明是最有用的。它使用了一种概念上不同的码的概念，称为_随机码_。假设 Alice 和 Bob 根据某个概率密度 (M09602) 从所有可能的码集合中随机选择一个码 (M09601)（因此码本身 (M09603) 成为一个随机变量！）。第三个性能度量是 _随机码的平均错误概率的期望_ (M09604)，其中期望是针对所有可能的码集合的，每个码根据某个密度 (M09605) 选择：(D09479)。我们将看到，考虑这个性能标准可以简化打包引理的数学证明。然后我们将使用一系列 将从最弱性能标准的结果强化为第一个且最强性能标准的论据。]),
))




=== 16.3　打包引理的陈述




#thmbox("引理", "16.3.1", [打包引理])[ 假设我们有一个如定义 16.2.1 中的集合。假设存在一个码子空间投影算符 $Pi$ 和码字子空间投影算符 ${Pi_x}_(x ∈ cal(X))$，它们投影到 $cal(H)$ 的子空间上，并且这些投影算符与该集合满足以下条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi sigma_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.11)],
  [$"Tr"{Pi_x sigma_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.12)],
  [$"Tr"{Pi_x}$], [$lt.eq d \,$], text(size: 9.2pt)[(16.13)],
  [$Pi sigma Pi$], [$lt.eq 1 / D Pi \,$], text(size: 9.2pt)[(16.14)]
)
]
 其中 $epsilon ∈ \( 0 \, 1 \)$，$D > 0$ 和 $d ∈ \( 0 \, D \)$。假设 $cal(M)$ 是一个 大小为 $lr(|cal(M)|)$，元素为 $m$。我们根据 $p_X \( x \)$ 独立随机生成一组 $cal(C) = {C_m}_(m ∈ cal(M))$ 随机变量 $C_m$，使得每个随机变量 $C_m$ 取值于 $cal(X)$ 并对应于消息 $m$，但其分布与具体消息 $m$ 独立。集合 $cal(C)$ 构成一个随机码。 那么存在一个相应的 POVM ${ Lambda_m }_(m ∈ cal(M))$ 可以可靠地区分状态 ${ sigma_(C_m) }_(m ∈ cal(M))$，其含义是检测正确状态的平均概率的期望很高：当 $D \/ d$ 很大、$lr(|cal(M)|) lt.double D \/ d$ 与 $epsilon$ 很小时，
#eqn("16.15",[$ bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_(m ∈ cal(M)) "Tr"{Lambda_m sigma_(C_m)}} gt.eq 1 - 2 (epsilon + 2 sqrt(epsilon)) - 4 lr(|cal(M)|) d / D \, $])
。]


条件（16.11）说明，具有投影算子$Pi$的编码子空间以高概率包含每个消息$sigma_x$。条件（16.12）说明，每个码字子空间投影算子$Pi_x$以高概率包含其对应的状态$sigma_x$。条件（16.13）说明，每个码字子空间投影算子$Pi_x$的维数小于某个正数$d ∈ \( 0 \, D \)$。条件（16.14）说明，当将集合的期望密度算符$sigma$投影到具有投影算子$Pi$的子空间时，其近似为最大混合态。条件（16.11）和（16.14）意味着
#eqn("16.16",[$ "Tr"{Pi} gt.eq D (1 - epsilon) \, $])
，因此当$epsilon$较小时，编码子空间投影算子$Pi$的维数大约为$D$。我们展示如何构造一个包含Alice希望发送的消息的编码。 这四个条件对于构建具有理想属性的解码POVM至关重要，即它能够以高概率区分编码的消息。

打包引理的主要思想是，我们可以将 $lr(|cal(M)|)$ 个经典信息打包到对应投影算符为 $Pi .$ 的子空间中。然后，在尝试使用码字子空间投影算符 $Pi_x$ 检测经典信息时，会有很小的错误概率。其直观理解与图 2.6 所示相同。我们试图将尽可能多的大小为 $d$ 的子空间打包进一个大小为 $D$ 的更大空间。在第 20 章 HSW 编码定理的证明中，$D$ 的大小将为 $≈ 2^(n H \( B \))$，而 $d$ 的大小将为 $≈ 2^(n H \( B \| X \))$，这表明我们可以打包 $≈ 2^(n [H \( B \) - H \( B \| X \)]) = 2^(n I \( X \; B \))$ 个信息，同时仍能可靠地区分它们。



=== 16.4　打包引理的证明



该证明技术采用类似香农的论证，其中我们随机生成一个编码。我们首先展示如何构造一个POVM，即“相当好的”或“平方根”测量，它可以以高概率解码经典信息。然后我们证明平均误码率的期望很小（这里的期望是针对所有随机编码的）。在下一节的一个推论中，我们最终使用标准的类似香农的论证来表明存在一个编码，其对所有信息的最大误码率都很小。



==== 16.4.1　代码构建



我们提出一种类似香农的随机编码论证，以简化随后出现的数学内容。我们通过根据分布$p_X \( x \)$独立生成$lr(|cal(M)|)$个码字，随机构造一个代码$cal(C)$。令$cal(C) ≡ {c_m}_(m ∈ cal(M))$为$lr(|cal(M)|)$个独立随机变量$C_m$的$c_m$次实现的集合。每个$C_m$以概率$p_X \( c_m \)$取值于$cal(X)$，并表示随机代码$cal(C)$中的一个经典码字。选择特定代码$cal(C)$的概率$p \( cal(C) \)$等于以下内容：
#eqn("16.17",[$ p \( cal(C) \) = product_(m = 1)^(lr(|cal(M)|)) p_X \( c_m \) . $])
。以这种方式选择代码有很大优势。任意两个不同随机码字$C_m$和$C_(m')$的两个函数$f$和$g$的乘积$f \( C_m \) g \( C_(m') \)$的期望值，其中 期望是关于代码的随机选择，其因素如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(C)) {f \( C_m \) g \( C_(m') \)}$], [$= ∑_c p \( c \) f \( c_m \) g \( c_(m') \)$], text(size: 9.2pt)[(16.18)],
  [$$], [$= ∑_(c_1 ∈ cal(X)) p_X \( c_1 \) dots.h.c ∑_(c_(lr(|cal(M)|)) ∈ cal(X)) p_X \( c_(lr(|cal(M)|)) \) f \( c_m \) g \( c_(m') \)$], text(size: 9.2pt)[(16.19)],
  [$$], [$= ∑_(c_m ∈ cal(X)) p_X \( c_m \) f \( c_m \) ∑_(c_(m') ∈ cal(X)) p_X \( c_(m') \) g \( c_(m') \)$], text(size: 9.2pt)[(16.20)],
  [$$], [$= bb(E)_X {f \( X \)} bb(E)_X {g \( X \)} .$], text(size: 9.2pt)[(16.21)]
)
]
 这种分解发生是因为我们选择代码的方式是随机的，我们在配码引理的证明中利用了这个事实。我们按顺序使用以下事件：


#listblock((
li([1.], [我们选择一个随机代码，如上所述。]),
li([2.], [我们向发送者和接收方透露代码（即他们被允许 在开始沟通之前，先会面商定策略）。]),
li([3.], [发送方从$cal(M)$中随机选择一条消息$m$（根据某个随机变量$M$以均匀概率），并将其编码为码字$c_m$。发送方传输的量子态随后等于$sigma_(c_m)$。]),
li([4.], [接收方对 POVM 执行 ${ Lambda_m }_(m ∈ cal(M))$ 确定发送方发送的消息以及每个 POVM 元素 $Lambda_m$ 对应代码中的一条消息 $m$。接收方获得 通过测量得到经典结果，我们用随机模型来建模 变量 $M'$。从测量中获得正确结果的条件概率 $Pr {M' = m \| M = m}$ 为 等于 
#eqn("16.22",[$ Pr {M' = m \| M = m} = "Tr"{Lambda_m sigma_(c_m)} . $])
]),
li([5.], [如果接收器解码$M' = M$则解码正确，如果解码$M' eq.not M$则解码错误。]),
))




==== 16.4.2　POVM 构造



我们不能直接在 POVM 中使用投影算子 $Pi_x$，因为它们不满足成为 POVM 的条件。也就是说，$∑_(x ∈ cal(X)) Pi_x = I$ 并不一定成立。此外，码字子空间投影算子 $Pi_x$ 的支撑可能超出码子空间投影算子 $Pi$ 的范围。我们在分析中必须涉及码子空间投影算子，因为我们需要调用打包引理的条件（16.14）。

为了解决这些问题，首先考虑以下一组算符：
#eqn("16.23",[$ ∀ x Upsilon_x ≡ Pi Pi_x Pi . $])
 算符 $Upsilon_x$ 是一个半正定算符，而将码字子空间投影算符 $Pi_x$ 用码子空间投影算符 $Pi$ “覆盖”的效果是切除 $Pi_x$ 的支撑中不在 $Pi$ 支撑内的部分。根据打包引理的条件（16.11）–（16.12），我们感兴趣的态落在 $Pi_x$ 支撑中超出 $Pi$ 支撑部分的概率应该很小。算符 $Upsilon_x$ 具有理想的性质，即它们的支撑仅在对应于码子空间投影算符 $Pi$ 的子空间内。所以我们已经解决了上述提到的第二个问题。 练习 16.5.4 探讨了解决这个问题的另一种方法。

我们现在通过构造一个包含以下元素的集合 ${Lambda_m}_(m ∈ cal(M))$ 来解决上面提出的第一个问题：
#eqn("16.24",[$ Lambda_m ≡ (∑_(m' = 1)^(lr(|cal(M)|)) Upsilon_(c_(m')))^(- 1 \/ 2) Upsilon_(c_m) (∑_(m' = 1)^(lr(|cal(M)|)) Upsilon_(c_(m')))^(- 1 \/ 2) . $])
 集合 ${Lambda_m}_(m ∈ cal(M))$ 的元素组成了 #idxterm("平方根测量") “相当好的”或“平方根”测量。这些元素通常具有 $∑_(m = 1)^(lr(|cal(M)|)) Lambda_m lt.eq I$ 的性质，我们可以通过将元素 $Lambda_0 ≡ I - ∑_(m = 1)^(lr(|cal(M)|)) Lambda_m$ 插入集合 ${Lambda_m}_(m ∈ cal(M))$ 中，将该集合“补全”为一个完整的 POVM。额外的元素 $Lambda_0$ 对应于 解码失败。注意，一个半正定算子 $A$ 的逆平方根 $A^(- 1 \/ 2)$ 定义为仅在 $A$ 的支撑上进行的逆平方根运算，根据定义 3.3.1 中的通常惯例。比较好的测量的思想是 POVM 元素 ${Lambda_m}_(m = 1)^(lr(|cal(M)|))$ 对应于发送的消息，而元素 $Lambda_0$ 对应于一个错误结果（无法 识别任何消息)。



==== 16.4.3　错误分析



在进行误差分析之前，我们需要以下算子不等式，这对于分析误差概率将是有帮助的：


#thmbox("引理", "16.4.1", [林–长冈])[设 $S \, T ∈ cal(L) \( cal(H) \)$ 为半正定算子，并且 $I - S$ 也是半正定的。 #idxterm("林—永冈算子不等式")则对于严格正的常数 $c$，下列算子不等式成立
#eqn("16.25",[$ I - (S + T)^(- 1 \/ 2) S (S + T)^(- 1 \/ 2) lt.eq (1 + c) (I - S) + (2 + c + c^(- 1)) T . $])


]



#proofblock[对于任意两个算子 $A \, B ∈ cal(L) \( cal(H) \)$，以下算子不等式成立
#eqn("16.26",[$ (A - c B)^dagger (A - c B) gt.eq 0 \, $])
 这等价于
#eqn("16.27",[$ c^(- 1) A^dagger A + c B^dagger B gt.eq A^dagger B + B^dagger A . $])
 现在选择 $A = sqrt(T) R$ 和 $B = sqrt(T) (I - R)$，其中 $R ∈ cal(L) \( cal(H) \)$，并代入上述不等式，得到
#eqn("16.28",[$ c^(- 1) R^dagger T R + c (I - R)^dagger T (I - R) gt.eq R^dagger T (I - R) + (I - R)^dagger T R . $])
 因此，我们得到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$T$], [$= R^dagger T R + R^dagger T (I - R) + (I - R)^dagger T R + (I - R)^dagger T (I - R)$], text(size: 9.2pt)[(16.29)],
  [$$], [$lt.eq (1 + c^(- 1)) R^dagger T R + (1 + c) (I - R)^dagger T (I - R) .$], text(size: 9.2pt)[(16.30)]
)
]
 设 $R = (S + T)^(1 \/ 2)$，我们得到
#eqmulti("16.31",[$ T lt.eq (1 + c^(- 1)) (S + T)^(1 \/ 2) T (S + T)^(1 \/ 2)\
+ (1 + c) (I - (S + T)^(1 \/ 2)) T (I - (S + T)^(1 \/ 2)) . $])
 由于 $T lt.eq S + T$，我们可以得出
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$T$], [$lt.eq (1 + c^(- 1)) (S + T)^(1 \/ 2) T (S + T)^(1 \/ 2)$], text(size: 9.2pt)[],
  [$$], [$+ (1 + c) (I - (S + T)^(1 \/ 2)) (S + T) (I - (S + T)^(1 \/ 2))$], text(size: 9.2pt)[(16.32)],
  [$$], [$= (S + T)^(1 \/ 2) [(1 + c^(- 1)) T + (1 + c) (I + S + T - 2 (S + T)^(1 \/ 2))] (S + T)^(1 \/ 2)$], text(size: 9.2pt)[(16.33)],
  [$$], [$= (S + T)^(1 \/ 2) [(2 + c + c^(- 1)) T + (1 + c) (I + S - 2 (S + T)^(1 \/ 2))] (S + T)^(1 \/ 2)$], text(size: 9.2pt)[(16.34)],
  [$$], [$lt.eq (S + T)^(1 \/ 2) [(2 + c + c^(- 1)) T + (1 + c) (I + S - 2 S)] (S + T)^(1 \/ 2)$], text(size: 9.2pt)[(16.35)],
  [$$], [$= (S + T)^(1 \/ 2) [(2 + c + c^(- 1)) T + (1 + c) (I - S)] (S + T)^(1 \/ 2) .$], text(size: 9.2pt)[(16.36)]
)
]
 最后的不等式成立是因为 $S lt.eq S^(1 \/ 2) lt.eq (S + T)^(1 \/ 2)$。这利用了假设 $S lt.eq I$ 以及平方根函数是算子单调的这一事实，意味着如果 $X lt.eq Y$ 对于正半定算子 $X$ 和 $Y$ 成立，则 $X^(1 \/ 2) lt.eq Y^(1 \/ 2)$。将这个算子不等式的两边同时乘以 $(S + T)^(- 1 \/ 2)$，我们得到
#eqn("16.37",[$ (S + T)^(- 1 \/ 2) T (S + T)^(- 1 \/ 2) lt.eq (2 + c + c^(- 1)) T + (1 + c) (Pi_(S + T) - S) \, $])
 其中 $Pi_(S + T)$ 表示 $S + T$ 的支撑投影算子，因此 $Pi_(S + T) T Pi_(S + T) = T$ 和 $Pi_(S + T) S Pi_(S + T) = S$。然后考虑
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$I - (S + T)^(- 1 \/ 2) S (S + T)^(- 1 \/ 2)$], text(size: 9.2pt)[],
  [$$], [$= I - (S + T)^(- 1 \/ 2) (S + T) (S + T)^(- 1 \/ 2) + (S + T)^(- 1 \/ 2) T (S + T)^(- 1 \/ 2)$], text(size: 9.2pt)[(16.38)],
  [$$], [$= I - Pi_(S + T) + (S + T)^(- 1 \/ 2) T (S + T)^(- 1 \/ 2)$], text(size: 9.2pt)[(16.39)],
  [$$], [$lt.eq (1 + c) (I - Pi_(S + T)) + (2 + c + c^(- 1)) T + (1 + c) (Pi_(S + T) - S)$], text(size: 9.2pt)[(16.40)],
  [$$], [$= (2 + c + c^(- 1)) T + (1 + c) (I - S) .$], text(size: 9.2pt)[(16.41)]
)
]
 至此证明结束。 ]


假设我们选择了特定编码 $cal(C)$。令 $p_e \( m \, cal(C) \)$ 为在发送消息 $m$ 时使用编码 $cal(C)$ 的情况下解码错误的概率：
#eqn("16.42",[$ p_e \( m \, cal(C) \) ≡ "Tr"{(I - Lambda_m) sigma_(c_m)} . $])
 在引理 16.4.1 中，我们可以设置 
#eqn("16.43",[$ T = ∑_(m' eq.not m)^(lr(|cal(M)|)) Upsilon_(c_(m')) \, S = Upsilon_(c_m) \, $])
 并选择 $c = 1$,#footnote[在这里我们的目的，只需选择参数 $c = 1$ 即可，但对于更精细的错误分析，必须选择参数 $c$ 以随其他编码参数变化。] 使得（16.25）中的界变为 
#eqn("16.44",[$ I - Lambda_m lt.eq 2 (I - Upsilon_(c_m)) + 4 ∑_(m' eq.not m)^(lr(|cal(M)|)) Upsilon_(c_(m')) . $])
 然后利用（16.44）和迹的线性性，我们得到错误概率的如下上界：
#eqn("16.45",[$ p_e \( m \, cal(C) \) lt.eq 2 "Tr"{(I - Upsilon_(c_m)) sigma_(c_m)} + 4 ∑_(m' eq.not m)^(lr(|cal(M)|)) "Tr"{Upsilon_(c_(m')) sigma_(c_m)} . $])
 上述对编码 $cal(C)$ 的消息错误概率的界，其解释与经典香农式证明中类似。我们通过错误解码消息 $m$ 的概率来界定错误概率。 将消息算子 $Upsilon_(c_m)$（（16.45）中的第一项）与将传输消息与不同于传输消息的消息 $c_(m')$ 混淆的概率相加（（16.45）中的第二项）。

考虑右侧（16.45）中的第一项 $"Tr"{(I - Upsilon_(c_m)) sigma_(c_m)}$。我们可以通过应用（16.11）–（16.12）以及温和算子引理（引理 9.4.2）将其上界限制为一个小数。考虑以下不等式链：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Upsilon_(c_m) sigma_(c_m)}$], [$= "Tr"{Pi Pi_(c_m) Pi sigma_(c_m)}$], text(size: 9.2pt)[(16.46)],
  [$$], [$= "Tr"{Pi_(c_m) Pi sigma_(c_m) Pi}$], text(size: 9.2pt)[(16.47)],
  [$$], [$gt.eq "Tr"{Pi_(c_m) sigma_(c_m)} - lr(bar.v.double Pi sigma_(c_m) Pi - sigma_(c_m) bar.v.double)_1$], text(size: 9.2pt)[(16.48)],
  [$$], [$gt.eq 1 - epsilon - 2 sqrt(epsilon) .$], text(size: 9.2pt)[(16.49)]
)
]
 第一个等号来自（16.23）中 $Upsilon_(c_m)$ 的定义。第二个等号来自迹的循环性。第一个不等号来自应用习题 9.1.8。最后一个不等号来自对 $"Tr"{Pi_(c_m) sigma_(c_m)}$ 应用（16.11），以及对 $lr(bar.v.double Pi sigma_(c_m) Pi - sigma_(c_m) bar.v.double)_1$ 应用（16.12）和温和算子引理（引理 9.4.2）。上述上界进而得出以下结果：
#eqn("16.50",[$ "Tr"{(I - Upsilon_(c_m)) sigma_(c_m)} = 1 - "Tr"{Upsilon_(c_m) sigma_(c_m)} lt.eq epsilon + 2 sqrt(epsilon) \, $])
 通过代入（16.45），我们得到对错误概率的如下界：
#eqn("16.51",[$ p_e \( m \, cal(C) \) lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 ∑_(m' eq.not m)^(lr(|cal(M)|)) "Tr"{Upsilon_(c_(m')) sigma_(c_m)} . $])


如果我们假设爱丽丝根据均匀分布选择消息 $m$，则对于编码 $cal(C)$，所有传输消息的平均错误概率 $macron(p)_e \( cal(C) \)$ 是 
#eqn("16.52",[$ macron(p)_e \( cal(C) \) = 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) p_e \( m \, cal(C) \) \, $])
。从（16.51）中，我们可以看到平均错误概率 $macron(p)_e \( cal(C) \)$ 符合以下界限：
#eqn("16.53",[$ macron(p)_e \( cal(C) \) lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) ∑_(m' eq.not m)^(lr(|cal(M)|)) "Tr"{Upsilon_(c_(m')) sigma_(c_m)} . $])


在这一点上，进一步界定平均错误概率有些困难，因为为了做到这一点，我们必须考虑的项的组合数量实在是太多了$"Tr"{ Upsilon_(c_(m')) sigma_(c_m) }$。因此，我们现在引用经典的香农论证以简化数学处理。我们不再考虑平均错误概率，而是考虑相对于所有可能的随机码$cal(C)$的平均错误概率$bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$的期望。考虑这个错误量显著简化了数学处理，因为我们构造码的方式。我们可以利用概率分布$p_X \( x \)$来计算期望$bb(E)_(cal(C))$，因为我们是按照这个分布构造我们的码的。上述界限变为如下形式，现在将每个码字表示为随机变量$C_m$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$], [$lt.eq bb(E)_(cal(C)) {2 (epsilon + 2 sqrt(epsilon)) + 4 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) ∑_(m' eq.not m)^(lr(|cal(M)|)) "Tr"{Upsilon_(C_(m')) sigma_(C_m)}}$], text(size: 9.2pt)[(16.54)],
  [$$], [$= 2 (epsilon + 2 sqrt(epsilon)) + 4 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) ∑_(m' eq.not m)^(lr(|cal(M)|)) bb(E)_(cal(C)) {"Tr"{Upsilon_(C_(m')) sigma_(C_m)}} \,$], text(size: 9.2pt)[(16.55)]
)
]
 等号来源于期望的线性性。

我们现在计算所有随机码 $cal(C)$ 上 $"Tr"{ Upsilon_(C_(m')) sigma_(C_m) }$ 的期望值：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(C)) {"Tr"{Upsilon_(C_(m')) sigma_(C_m)}}$], [$= bb(E)_(cal(C)) {"Tr"{Pi Pi_(C_(m')) Pi sigma_(C_m)}}$], text(size: 9.2pt)[(16.56)],
  [$$], [$= bb(E)_(cal(C)) {"Tr"{Pi_(C_(m')) Pi sigma_(C_m) Pi}}$], text(size: 9.2pt)[(16.57)],
  [$$], [$= bb(E)_(C_m \, C_(m')) {"Tr"{Pi_(C_(m')) Pi sigma_(C_m) Pi}} .$], text(size: 9.2pt)[(16.58)]
)
]
 第一个等号来自（16.23）中的定义，第二个等号由迹的循环性得出。第三个等号是因为只涉及 $m$ 和 $m'$ 的码字。随机变量 $C_m$ 和 $C_(m')$ 的独立性（来自码的构造）使得上述表达式等于 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) } Pi bb(E)_(C_m) { sigma_(C_m) } Pi}$], [$= "Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) } Pi sigma Pi}$], text(size: 9.2pt)[(16.59)],
  [$$], [$lt.eq "Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) } 1 / D Pi}$], text(size: 9.2pt)[(16.60)],
  [$$], [$= 1 / D "Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) } Pi} \,$], text(size: 9.2pt)[(16.61)]
)
]
，其中第一个等号利用了 $bb(E)_(C_m) {sigma_(C_m)} = ∑_(x ∈ cal(X)) p \( x \) sigma_x = sigma$ 和 $Pi$ 对期望值而言是常数。第一个不等式使用了打包引理的第四个条件（16.14），以及 $Pi sigma Pi$、$Pi$ 和 $Pi_(C_(m'))$ 都是半正定算子的事实，以及 $"Tr"{C A} gt.eq "Tr"{C B}$ 对 $C gt.eq 0$ 和 $A gt.eq B$ 的适用性。继续，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1 / D "Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) } Pi}$], [$lt.eq 1 / D "Tr"{bb(E)_(C_(m')) { Pi_(C_(m')) }}$], text(size: 9.2pt)[(16.62)],
  [$$], [$= 1 / D bb(E)_(C_(m')) {"Tr"{ Pi_(C_(m')) }}$], text(size: 9.2pt)[(16.63)],
  [$$], [$lt.eq d / D .$], text(size: 9.2pt)[(16.64)]
)
]
 第一个不等式来源于$Pi lt.eq I$和$Pi_(C_(m'))$是正半定算子这一事实。最后一个不等式来源于（16.13）。通过考虑从（16.56）到（16.64）的推导，下面的不等式成立：
#eqn("16.65",[$ bb(E)_(cal(C)) {"Tr"{Upsilon_(C_(m')) sigma_(C_m)}} lt.eq d / D . $])
 我们将其代入（16.55），以显示所有码的平均错误概率$macron(p)_e \( cal(C) \)$的期望$bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$服从打包引理中给出的界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$], [$lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) ∑_(m' eq.not m)^(lr(|cal(M)|)) bb(E)_(cal(C)) {"Tr"{sigma_(c_m) Upsilon_(c_(m'))}}$], text(size: 9.2pt)[(16.66)],
  [$$], [$lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) ∑_(m' eq.not m)^(lr(|cal(M)|)) d / D$], text(size: 9.2pt)[(16.67)],
  [$$], [$lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 (lr(|cal(M)|) - 1) d / D$], text(size: 9.2pt)[(16.68)],
  [$$], [$lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 lr(|cal(M)|) d / D .$], text(size: 9.2pt)[(16.69)]
)
]




=== 16.5　去随机化与删节



上述版本的打包引理是一个随机版本，它显示了平均错误概率的期望很小。我们现在证明一个去随机化版本，它保证存在一个对每条消息最大错误概率较小的编码。最后两个论证通常被称为去随机化和剔除。


#thmbox("推论", "16.5.1", none)[ 假设我们有定义 16.2.1 中的集合。假设存在一个码子空间投影算子 $Pi$ 和码字子空间投影算子 ${Pi_x}_(x ∈ cal(X))$，它们投影到 $cal(H)$ 的子空间上，并且这些投影算子与集合具有以下性质：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi sigma_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.70)],
  [$"Tr"{Pi_x sigma_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.71)],
  [$"Tr"{Pi_x}$], [$lt.eq d \,$], text(size: 9.2pt)[(16.72)],
  [$Pi sigma Pi$], [$lt.eq 1 / D Pi \,$], text(size: 9.2pt)[(16.73)]
)
]
 其中 $epsilon ∈ \( 0 \, 1 \)$ 和 $d ∈ \( 0 \, D \)$。假设 $cal(M)$ 是一个大小为 $lr(|cal(M)|)$ 的集合，其元素为 $m$。那么存在一个码 $cal(C)_0 = {c_m}_(m ∈ cal(M))$，其码字 $c_m$ 取决于信息 $m$ 并取值于 $cal(X)$，并且存在一个对应的 POVM ${ Lambda_m }_(m ∈ cal(M))$ 能够可靠地区分状态 ${ sigma_(c_m) }_(m ∈ cal(M))$，其意义是检测正确状态的概率很高：
#eqn("16.74",[$ ∀ m ∈ cal(M) "Tr"{Lambda_m sigma_(c_m)} gt.eq 1 - 4 (epsilon + 2 sqrt(epsilon)) - 16 lr(|cal(M)|) d / D \, $])
 如果 $epsilon$ 很小且 $lr(|cal(M)|) lt.double D \/ d$。我们 然后可以分别使用代码$cal(C)_0$和POVM${ Lambda_m }_(m ∈ cal(M))$来编码和解码$lr(|cal(M)|)$经典信息，且成功概率很高。]



#proofblock[根据前一引理中的构造生成一个随机码。 则平均误码率的期望满足包装引理中陈述的界。 现在我们进行一些标准的类似香农的论证，以加强前一引理的结果。

#strong[去随机化.] 平均错误概率的期望 $bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)}$ 满足以下界限: 
#eqn("16.75",[$ bb(E)_(cal(C)) {macron(p)_e \( cal(C) \)} lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 lr(|cal(M)|) d / D . $])
 由此可以得出，至少有一个码的平均错误概率 $cal(C)_0 = {c_m}_(m ∈ cal(M))$ 满足相同的界限: 
#eqn("16.76",[$ macron(p)_e \( cal(C)_0 \) lt.eq 2 (epsilon + 2 sqrt(epsilon)) + 4 lr(|cal(M)|) d / D . $])
 选择这个码 $cal(C)_0$ 作为码，并且可以通过穷举搜索在实践中找到这个码 $cal(C)_0$。这个过程被称为 _去随机化_.


#exer("16.5.1")[ 使用马尔可夫不等式来证明以下强命题：如果 $epsilon' ≡ 2 (epsilon + 2 sqrt(epsilon)) + 4 lr(|cal(M)|) d / D$ 很小，那么绝大多数随机构造的代码的平均错误概率小于 $sqrt(epsilon')$。 ]


#strong[净化。] #idxterm("删改")我们现在通过使用净化论证，从平均错误概率转向最大错误概率。我们从习题 2.2.1 知道 $p_e \( m \) lt.eq 2 [2 (epsilon + 2 sqrt(epsilon)) + 4 lr(|cal(M)|) d / D]$ 对于至少一半的索引成立（如果不成立，那么这些索引将对平均错误概率 $macron(p)_e$ 的贡献超过 $epsilon'$）。丢弃解码概率最差的一半码字，并根据新的索引集合重新定义码。若我们重新定义消息集 $cal(M)'$ 使得消息大小为 $lr(|cal(M)'|) = lr(|cal(M)|) \/ 2$，则错误界限变为 $p_e \( m \) lt.eq 2 [2 (epsilon + 2 sqrt(epsilon)) + 8 lr(|cal(M)'|) d / D]$。然后我们可以使用原始码的解码 POVM，并保证每个码字的错误概率不会大于此值（或者，我们也可以使用从码字子空间构建的修改平方根解码 POVM）。 在补完后剩余的投影器）。这些步骤对代码参数的影响微乎其微，尤其是当我们后来考虑大量噪声量子信道的使用时。]



#exer("16.5.2")[ 使用马尔可夫不等式#idxterm("马尔可夫不等式") 为了证明一个更强有力的删节论证（继 习题 16.5.1).证明我们能够保留一个 码字的较大比例 $1 - root(4, epsilon')$ （剔除$root(4, epsilon')$）使剩余的每一个 codeword的错误概率小于$root(4, epsilon')$。 ]



#exer("16.5.3")[ 证明打包引理及其推论对于相同的集合和一组投影算符成立，其中下列条件成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_(x ∈ cal(X)) p_X \( x \) "Tr"{sigma_x Pi}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.77)],
  [$∑_(x ∈ cal(X)) p_X \( x \) "Tr"{sigma_x Pi_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(16.78)],
  [$"Tr"{Pi_x}$], [$lt.eq d \,$], text(size: 9.2pt)[(16.79)],
  [$Pi sigma Pi$], [$lt.eq 1 / D Pi .$], text(size: 9.2pt)[(16.80)]
)
]


]



#exer("16.5.4")[ 证明包装的变体 引理成立，其中 POVM 形式如下：
#eqn("16.81",[$ Lambda_m ≡ (∑_(m' = 1)^(lr(|cal(M)|)) Pi_(c_(m')))^(- 1 \/ 2) Pi_(c_m) (∑_(m' = 1)^(lr(|cal(M)|)) Pi_(c_(m')))^(- 1 \/ 2) . $])
 也就是说，实际上并不需要” 在平方根测量中，每个算子都被 coat” 整体信息子空间投影仪。 ]




=== 16.6　顺序解码



我们现在通过使用一种完全不同的解码方案来证明打包引理的一个变体，这种方案称为	_顺序解码_。该方案让接收器使用码字子空间投影仪进行顺序测试，依次“询问”“第一个码字发送了吗？”，“第二个呢？”，“第三个呢？”，等等，直到其中一个测量结果为“是”.

也许直觉上很难理解这样一种测量策略为什么会奏效。毕竟，到目前为止，我们已经清楚地知道测量可能会扰动量子系统的状态。然而，打包引理所表明的是，如果可用好的码字投影算符，并且我们不尝试打包过多的信息，那么可靠的解码是可能的。这也意味着所选择的码字大致是正交的。从这个意义上说，如果我们知道要区分的状态大致是正交的，那么这样一种顺序解码策略能够奏效或许就不那么令人惊讶了。分析顺序解码器性能的主要工具是“非交换联合界”（引理 16.6.1），它是概率论中的联合界的推广。

在这里，我们将证明分成几个部分，其中一些分析与上一节中呈现的分析类似。证明的部分包括码本生成、POVM 构造和误差分析。我们从 Packing 引理（引理 16.3.1）的所有对象和前提出发。

#strong[码本生成。] 这一部分与之前完全相同，因此我们转而参考第 16.4.1 节中对此部分的讨论。

#strong[POVM 构造]。Bob 解码 Alice 发送的状态的方法如下：Bob 应首先询问“接收到的状态在码子子空间中吗？”他可以通过执行测量 ${Pi \, I - Pi}$ 来进行操作实现。接着，他按顺序询问，“接收到的码字在第 $i$ 个码字子空间中吗？”这在某种意义上等同于问题：“接收到的码字是第 $i$ 个发送的码字吗？”他可以通过执行码字子空间测量 ${Pi_(c_i) \, I - Pi_(c_i)}$ 来操作性地提出这些问题。

为什么这种顺序解码方案应该能很好地工作？假设艾丽斯传输消息$m$，一个原因是编码状态$sigma_(c_m)$以高概率落在编码子空间内，如（16.11）所示。此外，投影算符$Pi_(c_m)$是编码状态$sigma_(c_m)$的“良好检测器”，这是由于（16.12）所示。

#strong[错误分析]。在我们的序贯解码方案下，正确检测第$m$个码字的概率等于
#eqn("16.82",[$ upright("Tr") {Pi_(c_m) hat(Pi)_(c_(m - 1)) dots.h.c hat(Pi)_(c_1) Pi sigma_(c_m) Pi hat(Pi)_(c_1) dots.h.c hat(Pi)_(c_(m - 1)) Pi_(c_m)} \, $])
，我们将其简写为$hat(Pi)_(c_m) ≡ I - Pi_(c_m)$。也就是说，接收机应首先对投影到码字子空间得到一个“是”，然后得到$m - 1$个“不是”，最后在第$m$次测试中得到一个“是”。因此，第$m$个码字检测错误的概率为
#eqn("16.83",[$ 1 - upright("Tr") {Pi_(c_m) hat(Pi)_(c_(m - 1)) dots.h.c hat(Pi)_(c_1) Pi sigma_(c_m) Pi hat(Pi)_(c_1) dots.h.c hat(Pi)_(c_(m - 1)) Pi_(c_m)} \, $])
，该方案的平均错误概率等于
#eqn("16.84",[$ 1 - 1 / lr(|cal(M)|) ∑_m upright("Tr") {Pi_(c_m) hat(Pi)_(c_(m - 1)) dots.h.c hat(Pi)_(c_1) Pi sigma_(c_m) Pi hat(Pi)_(c_1) dots.h.c hat(Pi)_(c_(m - 1)) Pi_(c_m)} . $])
。我们不分析平均错误概率，而是分析平均错误概率的期望值，其中期望是针对码字的随机选择：
#eqn("16.85",[$ 1 - bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{Pi_(C_m) hat(Pi)_(C_(m - 1)) dots.h.c hat(Pi)_(C_1) Pi sigma_(C_m) Pi hat(Pi)_(C_1) dots.h.c hat(Pi)_(C_(m - 1)) Pi_(C_m)}} . $])


我们只稍微改写上面的表达式，通过观察 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$1$], [$= bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{sigma_(C_m)}}$], text(size: 9.2pt)[(16.86)],
  [$$], [$= bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{Pi sigma_(C_m)} + upright("Tr") {hat(Pi) sigma_(C_m)}}$], text(size: 9.2pt)[(16.87)],
  [$$], [$lt.eq bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{Pi sigma_(C_m) Pi}} + epsilon \,$], text(size: 9.2pt)[(16.88)]
)
]
，在最后一行我们使用了（16.11）。将其代入（16.85）（现在先忽略小的 $epsilon$ 项）得到的上界为 
#eqn("16.89",[$ bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{Pi sigma_(C_m) Pi} - "Tr"{Pi_(C_m) hat(Pi)_(C_(m - 1)) dots.h.c hat(Pi)_(C_1) Pi sigma_(C_m) Pi hat(Pi)_(C_1) dots.h.c hat(Pi)_(C_(m - 1)) Pi_(C_m)}} . $])


我们现在需要一个用于分析此错误概率的工具，这被称为非交换联合界：


#thmbox("引理", "16.6.1", [非交换并界])[ #idxterm("非交换联合界") 设 $omega$ 满足 $omega gt.eq 0$ 和 $"Tr"{ omega } lt.eq 1$。设 $P_1$, …, $P_L$ 为厄米投影算子。则 
#eqn("16.90",[$ "Tr"{ omega } - "Tr"{ P_L dots.h.c P_1 omega P_1 dots.h.c P_L } lt.eq 2 sqrt(∑_(i = 1)^L "Tr"{ \( I - P_i \) omega }) . $])


]



#proofblock[只需证明以下对向量 $\| psi chevron.r$ 的界，其中 $lr(bar.v.double \| psi chevron.r bar.v.double)_2^2 lt.eq 1$:
#eqn("16.91",[$ lr(bar.v.double \| psi chevron.r bar.v.double)_2^2 - lr(bar.v.double P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2 lt.eq 2 sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2) . $])
。这是因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double \| psi chevron.r bar.v.double)_2^2$], [$= "Tr"{ \| psi chevron.r chevron.l psi \| } \,$], text(size: 9.2pt)[(16.92)],
  [$lr(bar.v.double P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2$], [$= "Tr"{ P_L dots.h.c P_1 \| psi chevron.r chevron.l psi \| P_1 dots.h.c P_L } \,$], text(size: 9.2pt)[(16.93)],
  [$lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2$], [$= "Tr"{ \( I - P_i \) \| psi chevron.r chevron.l psi \| } \,$], text(size: 9.2pt)[(16.94)]
)
]
 且满足所给条件的任意 $omega$ 都可以写成凸组合 $omega = ∑_z p \( z \) \| psi_z chevron.r chevron.l psi_z \|$，其中 $p \( z \)$ 是概率分布，且每个 $\| psi_z chevron.r$ 满足 $lr(bar.v.double \| psi_z chevron.r bar.v.double)_2^2 lt.eq 1$。然后，利用平方根函数的凹性，从（16.91）可以得出（16.90）。所以我们现在专注于证明（16.91）。我们首先展示 
#eqn("16.95",[$ lr(bar.v.double \| psi chevron.r - P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2 lt.eq ∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2 . $])
。为此，考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double \| psi chevron.r - P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2$], [$= lr(bar.v.double (I - P_L) \| psi chevron.r bar.v.double)_2^2 + lr(bar.v.double P_L (\| psi chevron.r - P_(L - 1) dots.h.c P_1 \| psi chevron.r) bar.v.double)_2^2$], text(size: 9.2pt)[(16.96)],
  [$$], [$lt.eq lr(bar.v.double (I - P_L) \| psi chevron.r bar.v.double)_2^2 + lr(bar.v.double \| psi chevron.r - P_(L - 1) dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2$], text(size: 9.2pt)[(16.97)],
  [$$], [$lt.eq ∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2 .$], text(size: 9.2pt)[(16.98)]
)
]
。第一个等号来自勾股定理。第一个不等号是因为投影不会增加向量的范数。最后一个不等号通过归纳法得出。现在对（16.95）取平方根：
#eqn("16.99",[$ lr(bar.v.double \| psi chevron.r - P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2 lt.eq sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2) \, $])
，由此我们可以通过三角不等式得出以下结论：
#eqn("16.100",[$ lr(bar.v.double \| psi chevron.r bar.v.double)_2 - lr(bar.v.double P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2 lt.eq sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2) . $])
。然后将其重新排列如下：
#eqn("16.101",[$ lr(bar.v.double \| psi chevron.r bar.v.double)_2 - sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2) lt.eq lr(bar.v.double P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2 $])
。 然后对两边平方得到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(lr(bar.v.double \| psi chevron.r bar.v.double)_2 - sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2))^2$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double \| psi chevron.r bar.v.double)_2^2 - 2 lr(bar.v.double \| psi chevron.r bar.v.double)_2 sqrt(∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2) + ∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2$], text(size: 9.2pt)[(16.102)],
  [$$], [$lt.eq lr(bar.v.double P_L dots.h.c P_1 \| psi chevron.r bar.v.double)_2^2 .$], text(size: 9.2pt)[(16.103)]
)
]
 通过去掉非负项$∑_(i = 1)^L lr(bar.v.double (I - P_i) \| psi chevron.r bar.v.double)_2^2$，这就意味着（16.91）。]



#thmbox("注记", "16.6.1", none)[ 我们可以将（16.90）中的界看作是“非交换并界”，因为它类似于概率论中的以下并界：
#eqn("16.104",[$ Pr {(A_1 ∩ dots.h.c ∩ A_N)^c} = Pr {A_1^c ∪ dots.h.c ∪ A_N^c} lt.eq ∑_(i = 1)^N Pr {A_i^c} \, $])
 其中 $A_1$, …, $A_N$ 是事件。投影逻辑的类似界将会是
#eqn("16.105",[$ "Tr"{(I - P_1 dots.h.c P_N dots.h.c P_1) rho} lt.eq ∑_(i = 1)^N "Tr"{(I - P_i) rho} \, $])
 如果我们将 $P_1 dots.h.c P_N$ 看作是子空间交的投影算符。然而，上述界仅在投影算符 $P_1$, …, $P_N$ 交换时成立（选择 $P_1 = \| + chevron.r chevron.l + \|$, $P_2 = \| 0 chevron.r chevron.l 0 \|$ 和 $rho = \| 0 chevron.r chevron.l 0 \|$ 可以得到一个反例）。 如果这些投影算符不交换，那么非交换并界似乎是下一个最好的界，并且足以满足我们这里的需求。 ]


继续，我们随后将非交换并界应用于（16.89）中的表达式，使用$omega = Pi sigma_(C_m) Pi$和顺序投影算符$Pi_(C_m)$、$hat(Pi)_(C_(m - 1))$、…、$hat(Pi)_(C_1)$。这给出了（16.89）的以下上界：
#eqmulti("16.106",[$ bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m 2 [upright("Tr") {(I - Pi_(C_m)) Pi sigma_(C_m) Pi} + ∑_(i = 1)^(m - 1) upright("Tr") {Pi_(C_i) Pi sigma_(C_m) Pi}]^(1 \/ 2)}\
lt.eq 2 [bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m upright("Tr") {(I - Pi_(C_m)) Pi sigma_(C_m) Pi} + ∑_(i eq.not m) upright("Tr") {Pi_(C_i) Pi sigma_(C_m) Pi}}]^(1 \/ 2) \, $])
，其中不等式来源于平方根函数的凹性，并通过对除第$m$个码字之外的所有码字进行求和（这些项只能增加表达式）。此时，我们有两个误差项需要分析，这些误差项本质上与（16.45）中的相同。因此，我们可以调用之前的分析来得出
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$upright("Tr") {(I - Pi_(c_m)) Pi sigma_(c_m) Pi}$], [$lt.eq epsilon + 2 sqrt(epsilon) \,$], text(size: 9.2pt)[(16.107)],
  [$bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m ∑_(i eq.not m) upright("Tr") {Pi_(C_i) Pi sigma_(C_m) Pi}}$], [$lt.eq lr(|cal(M)|) d / D \,$], text(size: 9.2pt)[(16.108)]
)
]
，从而得到最终的上界
#eqmulti("16.109",[$ 1 - bb(E)_(cal(C)) {1 / lr(|cal(M)|) ∑_m "Tr"{Pi_(C_m) hat(Pi)_(C_(m - 1)) dots.h.c hat(Pi)_(C_1) Pi sigma_(C_m) Pi hat(Pi)_(C_1) dots.h.c hat(Pi)_(C_(m - 1)) Pi_(C_m)}}\
lt.eq 2 sqrt(epsilon + 2 sqrt(epsilon) + lr(|cal(M)|) d / D) + epsilon . $])
。然后，我们可以像之前一样进行去随机化和除去部分码字，以建立存在一个码和顺序解码器，其最大误码概率不大于$4 \( epsilon + 2 sqrt(epsilon) + 2 lr(|cal(M)|) d \/ D \)^(1 \/ 2) + 2 epsilon$。


#exer("16.6.1")[ 遵循习题 16.5.4，证明顺序解码器的一个变体，其中没有初始的代码子空间投影，对于解码传输的消息效果良好。 ]



#exer("16.6.2")[ 证明在仅假设 习题16.5.3中的条件。 ]




=== 16.7　历史与延伸阅读



Holevo（1998）和Schumacher及Westmoreland（1997）并没有使用打包引理来证明经典编码定理，而是使用其他方法来界定误差概率。（16.25）中的算子不等式是打包引理的核心。Hayashi和Nagaoka（2003）证明了这个算子不等式，以便发展量子信息谱方法的更一般设定，其中没有独立同分布（i.i.d.）的限制，并且对信道本质上没有任何结构。Hsieh等人（2008a）Hsieh、Devetak和Winter（）后来在纠缠辅助经典编码的背景下利用了这个算子不等式，并遵循Hayashi和Nagaoka（2003）的方法来证明打包引理。

Giovannetti 等人（2012）；Lloyd 等人（2011）将顺序解码方法引入量子信息理论。Sen（2011）证明了非交换联合界，并将其应用于量子信息理论中的各种问题。Wilde（2013）将非交换联合界扩展到非投影测验（形式为 ${ Lambda \, I - Lambda }$ 对 $Lambda gt.eq 0$），并建立了经典通信顺序解码的“一次性”表征。
