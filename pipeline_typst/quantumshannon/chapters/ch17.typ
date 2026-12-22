#import "../template.typ": *
== 第 17 章　覆盖引理

覆盖引理的目标#idxterm("覆盖引理")可能与填充引理的目标相反，因为它适用于一种情境，其中一方希望使消息对另一方_不可区分_（而不是像前一章的填充引理中那样试图使它们可区分）。也就是说，当一方试图向另一方模拟一个有噪声的信道，而不是试图模拟一个无噪声的信道时，覆盖引理是有用的。一方可以通过随机“覆盖”另一方的希尔伯特空间来完成这个任务（这个观点为覆盖引理命名）。

人们当然可以通过从大量量子态中均匀随机选择一个量子态，并将所选择的量子态传递给第三方而不指明选择的是哪一个态，从而模拟噪声。但这种方法的问题在于，如果我们选择随机态的集合很大，这可能会非常昂贵，而我们希望尽可能少地使用资源来模拟噪声。也就是说，在模拟噪声时，我们希望从中均匀随机选择量子态的集合尽可能小。覆盖引理在某种意义上类似于打包引理，因为它的应用条件是通用的（涉及投影算子和一个集合的界限），并且当我们在独立同分布环境下应用它时，它提供了一种有效的噪声模拟方案。

覆盖引理在量子香农理论中的一个应用是构建用于通过量子信道传输私人经典信息的编码（在第23章讨论）。私人经典传输的证明方法涉及巧妙地将信息打包，使鲍勃能够区分它们，同时覆盖伊芙的空间，使伊芙无法区分针对鲍勃的信息。覆盖引理的其他一些应用包括秘密密钥提取、确定破坏双体态相关性所需的噪声量，以及压缩独立同分布量子态上的独立同分布测量结果。

我们以一个简单的例子开始本章，以解释覆盖引理背后的主要思想。第 17.2 节随后讨论了其一般设置并给出了其陈述。我们将其证明拆解为几个不同的部分：‘Chernoff 集合’的构建、‘Chernoff 码’的构建、算子 Chernoff 界的应用，以及误差分析。

我们用来证明覆盖引理的主要工具是算子切尔诺夫界。这一界是概率论中标准切尔诺夫界的推广，它指出一列独立同分布随机变量的样本均值会以指数速度收敛到其真实均值。算子版本的切尔诺夫界的证明出现在第 17.3 节。切尔诺夫界中的指数收敛比切比雪夫不等式的多项式收敛要强得多，并且有助于在第 23 章建立优良的私人经典码的存在性。



=== 17.1　介绍示例



假设爱丽丝像以前一样试图与鲍勃通信，但现在有一个窃听者伊芙在监听他们的通信。爱丽丝希望她发送给鲍勃的消息是私密的，以便伊芙无法获得关于她发送的消息的任何信息。

Alice 如何才能使她发送的信息保持私密？最强的安全标准是确保无论 Eve 收到什么，都与 Alice 正在发送的内容无关。为了保护隐私，Alice 可能不得不牺牲她能与 Bob 交流的信息量，但这种牺牲对她来说是值得的，因为她确实不希望 Eve 知道任何关于发给 Bob 的预期信息。

我们首先给出一个示例，以激发 Alice 使用的一般方法来保护她的信息隐私。假设 Alice 可以向 Bob 发送四条消息之一 ${a \, b \, c \, d}$，并且假设他可以将它们完美地接收为可区分的量子态。她以相等的概率从这些消息中选择。此外，假设 Alice 和 Eve 都知道，Eve 接收到的状态对应于 Alice 的每条消息之一，如下四种状态之一：
#eqn("17.1",[$ a arrow.r \| 0 chevron.r \, b arrow.r \| 1 chevron.r \, c arrow.r \| + chevron.r \, d arrow.r \| - chevron.r . $])
。注意，Eve 的每个状态都位于一个量子比特的二维希尔伯特空间中。我们将上述组合中的量子态称为“Eve 的组合”。

对于这个例子，我们并不太关心鲍勃收到什么，而只是假设他可以区分艾丽丝发送的四条消息。在不失一般性的情况下，我们假设他在某个首选的正交归一基（例如 ${\|a⟩ \, \|b⟩ \, \|c⟩ \, \|d⟩}$）中收到未被更改的消息，以便他能够区分这四条消息，我们将这个集合称为“鲍勃的集合”。

然后，Alice 和 Eve 都知道，如果 Eve 不知道 Alice 选择了哪条信息，那么 Eve 的集合的期望密度算符就是最大混合态：
#eqn("17.2",[$ 1 / 4 \| 0 chevron.r chevron.l 0 \| + 1 / 4 \| 1 chevron.r chevron.l 1 \| + 1 / 4 \| + chevron.r chevron.l + \| + 1 / 4 \|-⟩ chevron.l - \| = pi \, $])
，其中 $pi ≡ I \/ 2$ 是一个量子比特的最大混合态。Alice 如何确保 Eve 的信息与她发送的信息无关？Alice 可以从 Eve 的集合中的状态中选择子集或子集合，以模拟 Eve 的集合的期望密度算符。我们称这些新的模拟集合为“假集合”。Alice 按照均匀分布选择假集合的成员状态，以随机化 Eve 的知识。每个新的假集合的密度算符就是其“假期望密度算符”。

哪些态适合作为假集合的成员？态 $\| 0 chevron.r$ 和 $\| 1 chevron.r$ 的等概率混合足以模拟伊芙集合的期望密度算符，因为这个新集合的假期望密度算符如下：$[\| 0 chevron.r chevron.l 0 \| + \| 1 chevron.r chevron.l 1 \|] \/ 2 = pi$。态 $\| + chevron.r$ 和 $\|-⟩$ 的等概率混合也可以，因为另一个假集合的假期望密度算符如下：$[\| + chevron.r chevron.l + \| + \| - chevron.r chevron.l - \|] \/ 2 = pi$。

因此，爱丽丝可以通过这种方式编码私有比特。她首先生成一个随机比特，用于在每个伪集合中选择特定消息。如果她想私下向鲍勃传输“0”，她会根据随机比特选择$a$或$b$；如果她想私下向鲍勃传输“1”，她会根据随机比特选择$c$或$d$。在这些情况下，伊芙得到的期望密度算符是最大混合态。因此，伊芙无法通过任何测量区分爱丽丝传输的原始消息，从这个意义上说，她无法比随机猜测策略做得更好。另一方面，鲍勃可以在基�${\|a⟩ \, \|b⟩ \, \|c⟩ \, \|d⟩}$下进行测量以确定爱丽丝的私有比特。在只传输一个私有比特的情况下 传输后，Eve 可以以概率 $1 \/ 2$ 正确猜测其值，但如果 Alice 使用这种技术发送更多的私密比特，Alice 和 Bob 可以将该概率降低为指数级小（如果以这种方式传输 $n$ 个私密比特，猜测概率为 $2^(- n)$）。

我们可以明确计算Eve关于私有比特的信息。考虑如果Eve不知道Alice发送的是哪条消息时，她对状态的描述——它是以下状态的等概率混合：${\| 0 chevron.r \, \| 1 chevron.r \, \| + chevron.r \, \| - chevron.r}$（等于最大混合态$pi$）。如果Eve知道Alice发送的是哪条消息，她对状态的描述“改善”为${\| 0 chevron.r \, \| 1 chevron.r}$或${\| + chevron.r \, \| - chevron.r}$状态的等概率混合，每个都有密度算符$pi$。以下经典-量子态描述了这种情况：
#eqmulti("17.3",[$ rho_(M K E) ≡ 1 / 4 \| 0 chevron.r chevron.l 0 \|_M ⊗ \| 0 chevron.r chevron.l 0 \|_K ⊗ \| 0 chevron.r chevron.l 0 \|_E + 1 / 4 \| 0 chevron.r chevron.l 0 \|_M ⊗ \| 1 chevron.r chevron.l 1 \|_K ⊗ \| 1 chevron.r chevron.l 1 \|_E\
+ 1 / 4 \| 1 chevron.r chevron.l 1 \|_M ⊗ \| 0 chevron.r chevron.l 0 \|_K ⊗ \| + chevron.r chevron.l + \|_E + 1 / 4 \| 1 chevron.r chevron.l 1 \|_M ⊗ \| 1 chevron.r chevron.l 1 \|_K ⊗ \| - chevron.r chevron.l - \|_E \, $])
，假设Eve从不访问$K$寄存器。对$K$寄存器进行迹消得到约化态$rho_(M E)$：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho_(M E)$], [$= 1 / 4 \| 0 chevron.r chevron.l 0 \|_M ⊗ \| 0 chevron.r chevron.l 0 \|_E + 1 / 4 \| 0 chevron.r chevron.l 0 \|_M ⊗ \| 1 chevron.r chevron.l 1 \|_E$], text(size: 9.2pt)[],
  [$$], [$+ 1 / 4 \| 1 chevron.r chevron.l 1 \|_M ⊗ \| + chevron.r chevron.l + \|_E + 1 / 4 \| 1 chevron.r chevron.l 1 \|_M ⊗ \| - chevron.r chevron.l - \|_E$], text(size: 9.2pt)[(17.4)],
  [$$], [$= 1 / 2 \| 0 chevron.r chevron.l 0 \|_M ⊗ 1 / 2 [\| 0 chevron.r chevron.l 0 \|_E + \| 1 chevron.r chevron.l 1 \|_E] + 1 / 2 \| 1 chevron.r chevron.l 1 \|_M ⊗ 1 / 2 [\| + chevron.r chevron.l + \|_E + \| - chevron.r chevron.l - \|_E]$], text(size: 9.2pt)[(17.5)],
  [$$], [$= 1 / 2 \| 0 chevron.r chevron.l 0 \|_M ⊗ pi_E + 1 / 2 \| 1 chevron.r chevron.l 1 \|_M ⊗ pi_E$], text(size: 9.2pt)[(17.6)],
  [$$], [$= pi_M ⊗ pi_E .$], text(size: 9.2pt)[(17.7)]
)
]
。那么Eve的寄存器与$M$中的私有比特完全独立，她关于$M$中私有比特的信息可通过评估互信息得到 关于还原状态 $rho_(M E)$ 的信息：$I \( M \; E \)_rho = 0$，因为该状态是乘积态。因此，使用这个方案，正如我们之前所讨论的，伊芙对私有位没有任何信息。

我们希望让这个方案尽可能少地使用噪声，因为爱丽丝希望在保持隐私的同时向鲍勃传输尽可能多的信息。因此，爱丽丝应该尽量让虚假集合使用尽可能少的随机性。在上面的例子中，爱丽丝无法使虚假集合更小，因为更小的规模会向伊芙泄露信息。



=== 17.2　环境设定与覆盖引理的陈述



覆盖引理的设定是上述示例设定的推广。它本质上使用相同的策略来保护信息的私密性，但在更一般的情况下，数学分析会变得更加复杂。通常，我们不能像上述示例中那样实现完美的隐私，而只要求近似隐私。在 i.i.d. 的设定下，近似隐私在渐进极限下会变为完美隐私。

我们首先为覆盖引理定义相关的集合。我们称之为“真实集合”，以将其与“虚假集合”区分开来。


#thmbox("定义", "17.2.1", [真实集合])[ 假设 $cal(X)$ 是一个大小为 $lr(|cal(X)|)$ 的集合，其元素为 $x$。假设我们有一个量子态的集合 ${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$，其中每个值 $x$ 根据某个随机变量 $X$ 出现的概率为 $p_X \( x \)$，并且假设我们将每个值 $x$ 编码为量子态 $sigma_x ∈ cal(D) \( cal(H) \)$。该集合的期望密度算符为 $sigma ≡ ∑_(x ∈ cal(X)) p_X \( x \) sigma_x$。 ]


伪集合的定义与我们在示例中构建伪集合的方式类似。它只是从真实集合中根据均匀分布选择的状态的一个子集。


#thmbox("定义", "17.2.2", [伪集合])[设 $cal(S)$ 为一个集合，使得 $cal(S) subset.eq cal(X)$。伪集合定义如下：
#eqn("17.8",[$ {1 \/ lr(|cal(S)|) \, sigma_s}_(s ∈ cal(S)) . $])
 设 $overline(sigma)$ 表示伪集合的“伪期望密度算符”：
#eqn("17.9",[$ overline(sigma) \( cal(S) \) ≡ 1 / lr(|cal(S)|) ∑_(s ∈ cal(S)) sigma_s . $])


]


在这个例子中，爱丽丝能够从伊芙那里获得完美的隐私。我们需要一个好的隐私衡量标准，因为通常不可能获得完美的隐私，但爱丽丝可以改为仅获得近似隐私。我们将这个衡量标准称为“混淆误差”，因为它决定了爱丽丝能够多好地混淆伊芙接收到的状态。


#thmbox("定义", "17.2.3", [混淆错误])[集合 $cal(S)$ 的混淆错误 $o_e \( cal(S) \)$ 是衡量伪期望密度算符 $overline(sigma) \( cal(S) \)$ 与实际期望密度算符 
#eqn("17.10",[$ o_e \( cal(S) \) = lr(bar.v.double overline(sigma) \( cal(S) \) - sigma bar.v.double)_1 . $])
 接近程度的度量：

]


爱丽丝的目标是尽可能减小她的虚假集合的大小，同时仍然保持对伊芙的隐私。覆盖引理通过确定每个虚假集合可以多小以获得一定的混淆误差来量化这一权衡。

覆盖引理的假设在某种程度上类似于打包引理的假设。但正如本章简介中所述，覆盖引理的目标大不相同。


#thmbox("引理", "17.2.1", [覆盖引理])[设 ${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$ 为定义 17.2.1 中的一个集合。假设给定一个总子空间投影算符 $Pi$ 和码字子空间投影算符 ${Pi_x}_(x ∈ cal(X))$，它们投影到 $cal(H)$ 的子空间，并且这些投影算符以及每个状态 $sigma_x$ 满足以下条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{sigma_x Pi}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(17.11)],
  [$"Tr"{sigma_x Pi_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(17.12)],
  [$"Tr"{Pi}$], [$lt.eq D \,$], text(size: 9.2pt)[(17.13)],
  [$Pi_x sigma_x Pi_x$], [$lt.eq 1 / d Pi_x \,$], text(size: 9.2pt)[(17.14)]
)
]
，其中 $epsilon ∈ \( 0 \, 1 \)$、$D > 0$ 和 $d ∈ \( 0 \, D \)$。假设 $cal(M)$ 是一个大小为 $lr(|cal(M)|)$ 的集合，其元素为 $m$。令一个随机覆盖码 $cal(C) ≡ {C_m}_(m ∈ cal(M))$ 由随机码字 $C_m$ 组成，其中码字 $C_m$ 是根据分布 $p_X \( x \)$ 独立选择的，并产生一个伪集合 ${1 \/ lr(|cal(M)|) \, sigma_(C_m)}_(m ∈ cal(M))$。那么随机覆盖码 $cal(C)$ 的混淆误差 $o_e \( cal(C) \)$ 很有可能很小：
#eqn("17.15",[$ Pr_(cal(C)) {o_e \( cal(C) \) lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)} gt.eq 1 - 2 D exp (- epsilon^3 / 4 frac(lr(|cal(M)|) d, D)) \, $])
 当 $epsilon$ 很小且 $lr(|cal(M)|) gt.double epsilon^3 d \/ D$ 时。因此，给定伪集合存在高概率 ${1 \/ lr(|cal(M)|) \, sigma_(c_m)}_(m ∈ cal(M))$ 的期望密度算子与原始集合${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$的期望密度算符无异。正因如此，伪集合${1 \/ lr(|cal(M)|) \, sigma_(c_m)}_(m ∈ cal(M))$“覆盖”了原始集合${p_X \( x \) \, sigma_x}_(x ∈ cal(X))$。]




=== 17.3　算子切尔诺夫界



在给出覆盖引理的证明之前，我们首先陈述并证明算子切尔诺夫界，这是建立覆盖引理的最关键工具。算子切尔诺夫界是大偏差理论中的一个定理，本质上表明大量独立同分布的算子值随机变量的样本平均值接近它们的期望值（对算子值随机变量有一些约束条件）。


#thmbox("引理", "17.3.1", [算子Chernoff界])[设$xi_1 \, dots.h \, xi_K ∈ cal(L) \( cal(H) \)$为$K$独立同分布的半正定算子值随机#idxterm("切尔诺夫算子界")变量。假设每个$xi_k$的所有特征值均在零到一之间：
#eqn("17.16",[$ ∀ k ∈ [K] : 0 lt.eq xi_k lt.eq I . $])
 设$overline(xi)$为$K$算子值随机变量的样本均值：
#eqn("17.17",[$ overline(xi) = 1 / K ∑_(k = 1)^K xi_k . $])
 假设每个算子$xi_k$的期望$bb(E)_xi {xi_k} ≡ mu$是正定的，因此$mu$超过按数字$a ∈ (0 \, 1)$缩放的单位算子：$mu gt.eq a I .$ 那么对于每个$eta$，其中$0 < eta < 1 \/ 2$和$(1 + eta) a lt.eq 1$，我们可以界定样本均值$overline(xi)$落在算子区间$[(1 plus.minus eta) mu]$内的概率：
#eqn("17.18",[$ Pr_xi {(1 - eta) mu lt.eq overline(xi) lt.eq (1 + eta) mu} gt.eq 1 - 2 dim \( cal(H) \) exp (- frac(K eta^2 a, 4)) . $])
 因此，当$K$变大时，样本均值算子$overline(xi)$非常可能接近真实期望算子$mu$。 ]


我们通过从算子马尔可夫不等式逐步推进到算子切尔诺夫界的证明来证明上述引理。回想我们写作$A gt.eq B$是指$A - B$是正半定算子，否则我们写作$A gt.eq.not B$。在下文中，我们采用约定 $exp { A } = ∑_i exp \( a_i \) \| i chevron.r chevron.l i \|$ 对于谱分解为 $A = ∑_i a_i \| i chevron.r chevron.l i \|$ 的厄米算子 $A$ （这与我们通常的约定 $exp { A } = ∑_(i : a_i eq.not 0) exp \( a_i \) \| i chevron.r chevron.l i \|$ 不同）。


#thmbox("引理", "17.3.2", [算子马尔可夫不等式])[ 设 $X ∈ cal(L) \( cal(H) \)$ 为一个正半定算子值随机变量。设 $bb(E) {X}$ 表示其期望。设 $A$ 为 $cal(L) \( cal(H) \)$ 中的一个固定正定算子。则 
#eqn("17.19",[$ Pr {X lt.eq.not A} lt.eq "Tr"{bb(E) {X} A^(- 1)} . $])


]



#proofblock[注意如果 $X lt.eq.not A$ 则 $A^(- 1 \/ 2) X A^(- 1 \/ 2) lt.eq.not I$。这进一步意味着 $A^(- 1 \/ 2) X A^(- 1 \/ 2)$ 的最大特征值超过 1：$lr(bar.v.double A^(- 1 \/ 2) X A^(- 1 \/ 2) bar.v.double)_oo > 1$。令 $I_(X lt.eq.not A)$ 表示事件 $X lt.eq.not A$ 的指示函数。我们则有 
#eqn("17.20",[$ I_(X lt.eq.not A) lt.eq "Tr"{A^(- 1 \/ 2) X A^(- 1 \/ 2)} . $])
 上述不等式成立是因为如果指示函数为零，则右侧非负。如果指示函数为一，则右侧大于一，因为其最大特征值大于一，并且对半正定算子迹大于最大特征值。我们则得到以下不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {X lt.eq.not A}$], [$= bb(E) {I_(X lt.eq.not A)} lt.eq bb(E) {"Tr"{A^(- 1 \/ 2) X A^(- 1 \/ 2)}}$], text(size: 9.2pt)[(17.21)],
  [$$], [$= bb(E) {"Tr"{X A^(- 1)}} = "Tr"{bb(E) {X} A^(- 1)} \,$], text(size: 9.2pt)[(17.22)]
)
]
 其中不等式来自（17.20），第二个等号来自迹的循环性。 ]



#thmbox("引理", "17.3.3", none)[ 【伯恩斯坦技巧】设 $X$、$X_1$、…、$X_K ∈ cal(L) \( cal(H) \)$ 是独立同分布的厄米算子值随机变量，且设 $A$ 为一个固定的厄米算子。则对于任意可逆算子 $T$，下列界成立 
#eqn("17.23",[$ Pr {∑_(k = 1)^K X_k lt.eq.not K A} lt.eq dim \( cal(H) \) lr(bar.v.double bb(E) {exp {T (X - A) T^dagger}} bar.v.double)_oo^K . $])


]



#proofblock[该引理的证明依赖于统计力学中的黄金–汤普森迹不等式，该不等式对任何两个厄米算子 $A$ 和 $B$ 都成立（此处不作证明）：
#eqn("17.24",[$ "Tr"{exp {A + B}} lt.eq "Tr"{exp {A} exp {B}} . $])
 考虑以下一系列不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {∑_(k = 1)^K X_k lt.eq.not K A}$], [$= Pr {∑_(k = 1)^K (X_k - A) lt.eq.not 0}$], text(size: 9.2pt)[(17.25)],
  [$$], [$= Pr {∑_(k = 1)^K T (X_k - A) T^dagger lt.eq.not 0}$], text(size: 9.2pt)[(17.26)],
  [$$], [$= Pr {exp {∑_(k = 1)^K T (X_k - A) T^dagger} lt.eq.not I}$], text(size: 9.2pt)[(17.27)],
  [$$], [$lt.eq "Tr"{bb(E) {exp {∑_(k = 1)^K T (X_k - A) T^dagger}}} .$], text(size: 9.2pt)[(17.28)]
)
]
 前两个等式是直接的，第三个等式成立是因为对于对易算子 $A$ 和 $B$，$A lt.eq B$ 等价于 $exp {A} lt.eq exp {B}$。不等式通过应用算子马尔科夫不等式（引理 17.3.2）得到。继续，我们有
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$= bb(E) {"Tr"{exp {∑_(k = 1)^K T (X_k - A) T^dagger}}}$], text(size: 9.2pt)[(17.29)],
  [$$], [$lt.eq bb(E) {"Tr"{exp {∑_(k = 1)^(K - 1) T (X_k - A) T^dagger} exp {T (X_K - A) T^dagger}}}$], text(size: 9.2pt)[(17.30)],
  [$$], [$= bb(E)_(X_1 \, dots.h \, X_(K - 1)) {"Tr"{exp {∑_(k = 1)^(K - 1) T (X_k - A) T^dagger} bb(E)_(X_K) {exp {T (X_K - A) T^dagger}}}}$], text(size: 9.2pt)[(17.31)],
  [$$], [$= bb(E)_(X_1 \, dots.h \, X_(K - 1)) {"Tr"{exp {∑_(k = 1)^(K - 1) T (X_k - A) T^dagger} bb(E)_X {exp {T (X - A) T^dagger}}}} .$], text(size: 9.2pt)[(17.32)]
)
]
 第一个等式是通过交换期望值与迹得到的。不等式是通过应用黄金–汤普森迹不等式得到的。第二个和第三个等式是由独立同分布假设得到的。继续，
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$lt.eq bb(E)_(X_1 \, dots.h \, X_(K - 1)) {"Tr"{exp {∑_(k = 1)^(K - 1) T (X_k - A) T^dagger}}} lr(bar.v.double bb(E)_X {exp {T (X - A) T^dagger}} bar.v.double)_oo$], text(size: 9.2pt)[(17.33)],
  [$$], [$lt.eq "Tr"{I} lr(bar.v.double bb(E)_X {exp {T (X - A) T^dagger}} bar.v.double)_oo^K$], text(size: 9.2pt)[(17.34)],
  [$$], [$= dim \( cal(H) \) lr(bar.v.double bb(E)_X {exp {T (X - A) T^dagger}} bar.v.double)_oo^K .$], text(size: 9.2pt)[(17.35)]
)
]
 第一个不等式是根据 $"Tr"{A B} lt.eq "Tr"{A} lr(bar.v.double B bar.v.double)_oo$ 对正半定的 $A$ 成立而得到的。 第二个不等式是通过反复应用相同步骤得到的。最后的等式是因为单位算子的迹等于希尔伯特空间的维数。这证明了“伯恩斯坦技巧”引理。]



#proofblock[ 我们首先证明对于独立同分布的厄米算子值随机变量 $X$、$X_1$、…、$X_K$，下列不等式成立，该随机变量满足 $bb(E) {X} lt.eq m I$、$A gt.eq a I$ 和 $1 gt.eq a > m gt.eq 0$:
#eqn("17.36",[$ Pr {∑_(k = 1)^K X_k lt.eq.not K A} lt.eq dim \( cal(H) \) exp {- K D \( a bar.v.double m \)} \, $])
，其中 $D \( a bar.v.double m \)$ 是二元相对熵：
#eqn("17.37",[$ D \( a bar.v.double m \) = a ln a - a ln m + (1 - a) ln (1 - a) - (1 - a) ln (1 - m) . $])
。

我们首先应用贝尔斯坦技巧（引理 17.3.3）与 $T = sqrt(t) I$，对于 $t > 0$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {∑_(k = 1)^K X_k lt.eq.not K A}$], [$lt.eq Pr {∑_(k = 1)^K X_k lt.eq.not K a I}$], text(size: 9.2pt)[(17.38)],
  [$$], [$lt.eq dim \( cal(H) \) lr(bar.v.double bb(E) {exp {t X} exp {- t a}} bar.v.double)_oo^K .$], text(size: 9.2pt)[(17.39)]
)
]
。

因此，很显然最好优化 $t$，以便 
#eqn("17.40",[$ lr(bar.v.double bb(E) {exp {t X} exp {- t a}} bar.v.double)_oo < 1 \, $])
，从而随着 $K$ 的增加实现指数衰减。现在考虑以下不等式：
#eqn("17.41",[$ exp {t X} - I lt.eq X (exp {t} - 1) \, $])
， 这成立因为对于所有实数 $x ∈ [0 \, 1]$, 存在类似的不等式：
#eqn("17.42",[$ (exp {t x} - 1) lt.eq x \( exp {t} - 1 \) . $])
。

应用此不等式得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$bb(E) {exp {t X}}$], [$lt.eq bb(E) {X} (exp {t} - 1) + I$], text(size: 9.2pt)[(17.43)],
  [$$], [$lt.eq m I (exp {t} - 1) + I$], text(size: 9.2pt)[(17.44)],
  [$$], [$= (m exp {t} + 1 - m) I .$], text(size: 9.2pt)[(17.45)]
)
]
， 这又推出 
#eqn("17.46",[$ lr(bar.v.double bb(E) {exp {t X} exp {- t a}} bar.v.double)_oo lt.eq (m exp {t} + 1 - m) exp {- t a} . $])
。 选择 
#eqn("17.47",[$ t = ln (a / m dot.op frac(1 - m, 1 - a)) > 0 \, $])
， 根据假设 $a > m$，得出 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$(m exp {t} + 1 - m) exp {- t a}$], text(size: 9.2pt)[],
  [$$], [$= (m (a / m dot.op frac(1 - m, 1 - a)) + 1 - m) exp {- ln (a / m dot.op frac(1 - m, 1 - a)) a}$], text(size: 9.2pt)[(17.48)],
  [$$], [$= (a dot.op frac(1 - m, 1 - a) + 1 - m) exp {- a ln (a / m) - a ln (frac(1 - m, 1 - a))}$], text(size: 9.2pt)[(17.49)],
  [$$], [$= (frac(1 - m, 1 - a)) exp {- a ln (a / m) - a ln (frac(1 - m, 1 - a))}$], text(size: 9.2pt)[(17.50)],
  [$$], [$= exp {- a ln (a / m) - (1 - a) ln (frac(1 - a, 1 - m))}$], text(size: 9.2pt)[(17.51)],
  [$$], [$= exp {- D \( a bar.v.double m \)} \,$], text(size: 9.2pt)[(17.52)]
)
]
， 从而证明了（17.36）中的所需界。

通过将 $Y_k = I - X_k$ 和 $B = I - A$ 代入（17.36），并具有相反条件 $bb(E) {X} gt.eq m I$、$A lt.eq a I$ 和 $0 lt.eq a < m lt.eq 1$，我们可以证明以下不等式对独立同分布运算符 $X$、$X_1$、…、$X_K$ 成立：
#eqn("17.53",[$ Pr {∑_(k = 1)^K X_k gt.eq.not K A} lt.eq dim \( cal(H) \) exp {- K D \( a bar.v.double m \)} . $])


为了完成算符切尔诺夫界限的证明，考虑以下变量 $Z_k = L mu^(- 1 \/ 2) X_k mu^(- 1 \/ 2)$ 与 $mu ≡ bb(E) {X} gt.eq L I$。然后是 $bb(E) {Z_k} = L I$ 和 $0 lt.eq Z_i lt.eq I$。以下事件因此等价于
#eqn("17.54",[$ (1 - eta) mu lt.eq 1 / K ∑_(k = 1)^K X_k lt.eq (1 + eta) mu arrow.l.r.double (1 - eta) L I lt.eq 1 / K ∑_(k = 1)^K Z_k lt.eq (1 + eta) L I \, $])
 我们可以应用（17.36）、（17.53）、以及 该联盟必须获得
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$Pr {((1 - eta) mu lt.eq.not 1 / K ∑_(k = 1)^K X_k) ⋃ (1 / K ∑_(k = 1)^K X_k lt.eq.not (1 + eta) mu)}$], text(size: 9.2pt)[],
  [$$], [$lt.eq dim \( cal(H) \) exp {- K D \( (1 - eta) L bar.v.double L \)} + dim \( cal(H) \) exp {- K D \( (1 + eta) L bar.v.double L \)}$], text(size: 9.2pt)[(17.55)],
  [$$], [$lt.eq 2 dim \( cal(H) \) exp {- K frac(eta^2 L, 4)} \,$], text(size: 9.2pt)[(17.56)]
)
]
 其中最后一行利用了以下不等式，适用于$- 1 \/ 2 lt.eq eta lt.eq 1 \/ 2$和$(1 + eta) L lt.eq 1$：
#eqn("17.57",[$ D \( (1 + eta) L bar.v.double L \) gt.eq frac(eta^2 L, 4) . $])
 最后这个不等式是从微积分论证推导出来的。要理解它，请定义 $f \( eta \) ≡ D \( (1 + eta) L bar.v.double L \)$，并注意 $f' \( eta \) = L ln \( 1 + eta \) - L ln \( 1 - eta L \/ \( 1 - L \) \)$ 和 $f'' \( eta \) = L \/ \[ \( 1 + eta \) \( 1 - \( 1 + eta \) L \) \] gt.eq L \/ \( 1 + eta \)$。根据泰勒定理， 由此可得 $f \( eta \) = f \( 0 \) + eta f' \( 0 \) + eta^2 / 2 f'' \( xi \)$ 对于某些 $xi ∈ \[ 0 \, eta \]$。既然$f \( 0 \) = f' \( 0 \) = 0$，则可得出$f \( eta \) = eta^2 / 2 f'' \( xi \) gt.eq frac(eta^2 L, 2 \( 1 + xi \)) gt.eq frac(eta^2 L, 2 \( 1 + eta \))$。既然$eta < 1$，则是$1 \/ \( 1 + eta \) gt.eq 1 \/ 2$， 这意味着 $frac(eta^2 L, 2 \( 1 + eta \)) gt.eq frac(eta^2 L, 4)$，最终得到 （17.57）。 引理 17.3.1 的证明到此结束。 ]




=== 17.4　覆盖引理证明



覆盖引理证明的第一步是构造一个接近原始集合但满足算子Chernoff界条件（引理 17.3.1）的替代集合。我们称这个替代集合为“Chernoff集合”。然后，我们使用Chernoff集合生成一个随机码，即一组$M$个独立同分布的随机变量。将这个随机码称为“Chernoff码”。我们对Chernoff码应用算子Chernoff界，以获得Chernoff码混淆误差的良好界。最后，我们证明该界对于由原始集合生成的覆盖码也成立，因为原始集合与Chernoff集合在迹距离上接近。



==== 17.4.1　切尔诺夫合奏团的构建



我们首先建立一些定义来构建中间集合。然后我们使用这些中间集合来构建Chernoff集合。我们通过使用投影算符$Pi_x$来切出状态$sigma_x$的一部分支撑，从而构建第一个“初始”集合${p_X \( x \) \, sigma'_x}$：
#eqn("17.58",[$ ∀ x sigma'_x ≡ Pi_x sigma_x Pi_x . $])
 上述“切割”操作会切除$sigma_x$中不在$Pi_x$支撑内的任何部分。第一个初始集合的期望算符$sigma'$如下：
#eqn("17.59",[$ sigma' ≡ ∑_(x ∈ cal(X)) p_X \( x \) sigma'_x . $])
 然后我们继续使用投影算符$Pi$进行切割，并形成第二个初始集合${p_X \( x \) \, sigma_x^('')}$，如下：
#eqn("17.60",[$ ∀ x sigma_x^('') ≡ Pi sigma'_x Pi . $])
 第二个初始集合的期望算符如下：
#eqn("17.61",[$ sigma^('') ≡ ∑_(x ∈ cal(X)) p_X \( x \) sigma_x^('') . $])
 令$hat(Pi)$为投影到由$sigma^('')$的特征向量生成的子空间的投影算符，其对应的特征值大于 $epsilon \/ D$。我们预计，当 $D$ 较大且 $epsilon$ 较小时，这种额外的切片不会对状态产生很大改变。我们通过使用投影算符 $hat(Pi)$ 对原始集合的支持进行更多元素的切片，构造 Chernoff 集合中的状态 $omega_x$：
#eqn("17.62",[$ ∀ x omega_x ≡ hat(Pi) sigma_x^('') hat(Pi) . $])
 Chernoff 集合的期望算符 $omega$ 如下：
#eqn("17.63",[$ omega ≡ ∑_(x ∈ cal(X)) p_X \( x \) omega_x . $])
 Chernoff 集合满足应用算子 Chernoff 界所需的条件。我们先不应用算子 Chernoff 界，暂且展示如何构造随机覆盖码。



==== 17.4.2　切尔诺夫代码构建



我们提出了类似香农的随机编码论证。我们通过根据分布$p_X \( x \)$独立生成$lr(|cal(M)|)$个码字，随机构造一个覆盖码$cal(C)$。令$cal(C) = {c_m}_(m ∈ cal(M))$为$lr(|cal(M)|)$个独立随机变量$C_m$的实现$c_m$的集合。每个$C_m$以概率$p_X \( c_m \)$在$cal(X)$中取一个值$c_m$，并表示随机码$cal(C)$中的一个码字。这个过程生成了由$lr(|cal(M)|)$个量子态${omega_(c_m)}_(m ∈ cal(M))$组成的切尔诺夫码$cal(C)$。切尔诺夫码中态的伪期望算符$overline(omega) \( cal(C) \)$如下：
#eqn("17.64",[$ overline(omega) \( cal(C) \) ≡ 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) omega_(c_m) \, $])
，因为我们假设爱丽丝根据均匀分布对切尔诺夫码中的码字进行随机化（注意，我们用于选择码的分布与爱丽丝所使用的分布之间存在差异）。 用于随机化所选的码字)。每个算子 $omega_(C_m)$ 的期望 $bb(E)_(cal(C)) {omega_(C_m)}$ 等于期望算子 $omega$，这是由于我们构造覆盖码的方式。我们还可以根据带撇号的集合定义码，如下所示：${sigma_(c_m)}_(m ∈ cal(M))$、${sigma'_(c_m)}_(m ∈ cal(M))$、${sigma_(c_m)^('')}_(m ∈ cal(M))$。这些码分别具有如下形式的伪期望算子：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$overline(sigma) \( cal(C) \)$], [$≡ 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) sigma_(c_m) \,$], text(size: 9.2pt)[(17.65)],
  [$overline(sigma)' \( cal(C) \)$], [$≡ 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) sigma'_(c_m) \,$], text(size: 9.2pt)[(17.66)],
  [$overline(sigma)^('') \( cal(C) \)$], [$≡ 1 / lr(|cal(M)|) ∑_(m = 1)^(lr(|cal(M)|)) sigma_(c_m)^('') .$], text(size: 9.2pt)[(17.67)]
)
]


#strong[应用算子切尔诺夫界。] 在应用算子切尔诺夫界之前，我们进行最后一次修改。算子 $omega_(c_m)$ 位于零算子 $med 0$ 与 $med 1 / d hat(Pi)$ 之间的算子区间：
#eqn("17.68",[$ ∀ m ∈ cal(M) : 0 lt.eq omega_(c_m) lt.eq 1 / d hat(Pi) . $])
 上述陈述成立，因为算子 $sigma'_x$ 满足 $sigma'_x = Pi_x sigma_x Pi_x lt.eq 1 / d Pi_x$（覆盖引理的第四个条件），并且该条件推导出以下不等式：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$sigma'_x = Pi_x sigma_x Pi_x$], [$lt.eq 1 / d Pi_x$], text(size: 9.2pt)[(17.69)],
  [$arrow.r.double Pi sigma'_x Pi = sigma_x^('')$], [$lt.eq 1 / d Pi Pi_x Pi lt.eq 1 / d Pi$], text(size: 9.2pt)[(17.70)],
  [$arrow.r.double omega_x = hat(Pi) sigma_x^('') hat(Pi)$], [$lt.eq 1 / d hat(Pi) Pi hat(Pi) lt.eq 1 / d hat(Pi) .$], text(size: 9.2pt)[(17.71)]
)
]
 因此，我们考虑另一组算子（不一定是密度算子），其中我们将每个 $omega_(c_m)$ 缩放 $d$ 以至于 
#eqn("17.72",[$ ∀ m ∈ cal(M) : 0 lt.eq d omega_(c_m) lt.eq hat(Pi) . $])
 该代码满足算子切尔诺夫界的条件，具有 $a = epsilon d \/ D$ 并且 $hat(Pi)$ 作为它投影到的子空间上的恒等算子。现在我们可以应用算子切尔诺夫界。 以界定样本平均值 $overline(omega) ≡ lr(|cal(M)|)^(- 1) ∑_(m ∈ cal(M)) omega_(c_m)$ 落在算子区间 $[(1 plus.minus epsilon) omega]$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {(1 - epsilon) omega lt.eq overline(omega) lt.eq (1 + epsilon) omega}$], [$= Pr {d (1 - epsilon) omega lt.eq d overline(omega) lt.eq d (1 + epsilon) omega}$], text(size: 9.2pt)[(17.73)],
  [$$], [$gt.eq 1 - 2 "Tr"{hat(Pi)} exp (- frac(lr(|cal(M)|) epsilon^2 (epsilon d \/ D), 4))$], text(size: 9.2pt)[(17.74)],
  [$$], [$gt.eq 1 - 2 D exp (- epsilon^3 / 4 frac(lr(|cal(M)|) d, D)) .$], text(size: 9.2pt)[(17.75)]
)
]
 的概率



==== 17.4.3　覆盖代码混淆错误



随机覆盖码是一组 $lr(|cal(M)|)$ 量子态 ${sigma_(C_m)}_(m ∈ cal(M))$，这些量子态来源于原始集合。回想一下，我们的目标是证明随机覆盖码 $cal(C)$,
#eqn("17.76",[$ o_e \( cal(C) \) = lr(bar.v.double overline(sigma) \( cal(C) \) - sigma bar.v.double)_1 \, $])
 的混淆误差很可能很小。

我们现在展示，通过将其与 Chernoff 集合联系起来，这种随机覆盖码的混淆误差很可能很小。我们的证明方法只是多次利用三角不等式、温和算子引理（引理 9.4.2）以及习题 9.1.8。三角不等式为混淆误差提供了如下界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$o_e \( cal(C) \)$], [$= lr(bar.v.double overline(sigma) \( cal(C) \) - sigma bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) - (overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \)) + (overline(omega) \( cal(C) \) - omega) + (omega - sigma^('')) - (sigma - sigma^('')) bar.v.double)_1$], text(size: 9.2pt)[(17.77)],
  [$$], [$lt.eq lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1 + lr(bar.v.double overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$+ lr(bar.v.double overline(omega) \( cal(C) \) - omega bar.v.double)_1 + lr(bar.v.double omega - sigma^('') bar.v.double)_1 + lr(bar.v.double sigma - sigma^('') bar.v.double)_1 .$], text(size: 9.2pt)[(17.78)]
)
]
我们展示如何为上述五个项中的每一个获得一个良好的界。

首先考虑（17.78）中的最右边项 $lr(bar.v.double sigma - sigma^('') bar.v.double)_1$。考虑通过应用（17.12）和柔性算子引理，投影态 $sigma'_x = Pi_x sigma_x Pi_x$ 接近原始态 $sigma_x$：
#eqn("17.79",[$ lr(bar.v.double sigma_x - sigma'_x bar.v.double)_1 lt.eq 2 sqrt(epsilon) . $])
 考虑
#eqn("17.80",[$ lr(bar.v.double sigma'_x - sigma_x^('') bar.v.double)_1 lt.eq 2 sqrt(epsilon + 2 sqrt(epsilon)) $])
，因为 $sigma_x^('') = Pi sigma'_x Pi$ 并且从对 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{Pi sigma'_x}$], [$gt.eq "Tr"{Pi sigma_x} - lr(bar.v.double sigma_x - sigma'_x bar.v.double)_1$], text(size: 9.2pt)[(17.81)],
  [$$], [$gt.eq 1 - epsilon - 2 sqrt(epsilon) \,$], text(size: 9.2pt)[(17.82)]
)
]
 应用柔性算子引理得到，其中第一个不等式来自习题 9.1.8，第二个来自（17.11）和（17.79）。然后，对于所有 $x$，态 $sigma_x^('')$ 接近原始态 $sigma_x$，因为
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double sigma_x - sigma_x^('') bar.v.double)_1$], [$lt.eq lr(bar.v.double sigma_x - sigma'_x bar.v.double)_1 + lr(bar.v.double sigma'_x - sigma_x^('') bar.v.double)_1$], text(size: 9.2pt)[(17.83)],
  [$$], [$lt.eq 2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon)) \,$], text(size: 9.2pt)[(17.84)]
)
]
，这里我们首先应用了三角不等式和来自（17.79）与（17.80）的界。迹距离的凸性则给出了 $lr(bar.v.double sigma - sigma^('') bar.v.double)_1$ 的界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double sigma - sigma^('') bar.v.double)_1$], [$= lr(bar.v.double ∑_(x ∈ cal(X)) p_X \( x \) sigma_x - ∑_(x ∈ cal(X)) p_X \( x \) sigma_x^('') bar.v.double)_1$], text(size: 9.2pt)[(17.85)],
  [$$], [$= lr(bar.v.double ∑_(x ∈ cal(X)) p_X \( x \) (sigma_x - sigma_x^('')) bar.v.double)_1$], text(size: 9.2pt)[(17.86)],
  [$$], [$lt.eq ∑_(x ∈ cal(X)) p_X \( x \) lr(bar.v.double sigma_x - sigma_x^('') bar.v.double)_1$], text(size: 9.2pt)[(17.87)],
  [$$], [$lt.eq ∑_(x ∈ cal(X)) p_X \( x \) (2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon)))$], text(size: 9.2pt)[(17.88)],
  [$$], [$= 2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon)) .$], text(size: 9.2pt)[(17.89)]
)
]


我们现在考虑（17.78）中的第二个最右项 $lr(bar.v.double omega - sigma^('') bar.v.double)_1$。根据覆盖引理中的第三个条件（17.13），$sigma^('')$ 的支撑的维数比 $D$ 小。因此，小于 $epsilon \/ D$ 的特征值对 $"Tr"{sigma^('')}$ 的贡献至多为 $epsilon$。特别地，如果 $∑_i lambda_i \| i chevron.r chevron.l i \|$ 是 $sigma^('')$ 的谱分解，并且对所有 $i$ 和 $∑_i lambda_i lt.eq 1$ 有 $lambda_i gt.eq 0$，我们有 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{sigma^('')} - "Tr"{omega}$], [$= ∑_i lambda_i - ∑_(i : lambda_i gt.eq epsilon \/ D) lambda_i$], text(size: 9.2pt)[(17.90)],
  [$$], [$= ∑_(i : lambda_i < epsilon \/ D) lambda_i lt.eq epsilon / D dot.op D = epsilon .$], text(size: 9.2pt)[(17.91)]
)
]
。我们可以利用这一点如下界定 $omega$ 的迹：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{omega}$], [$gt.eq "Tr"{sigma^('')} - epsilon$], text(size: 9.2pt)[(17.92)],
  [$$], [$= ∑_(x ∈ cal(X)) p_X \( x \) "Tr"{sigma_x^('')} - epsilon$], text(size: 9.2pt)[(17.93)],
  [$$], [$gt.eq (∑_(x ∈ cal(X)) p_X \( x \)) (1 - epsilon - 2 sqrt(epsilon)) - epsilon$], text(size: 9.2pt)[(17.94)],
  [$$], [$= 1 - 2 (epsilon + sqrt(epsilon)) \,$], text(size: 9.2pt)[(17.95)]
)
]
，其中第一个不等式应用了上面的“特征值界定”论证，第二个不等式使用了（17.82）中的界。这一论证表明，谢罗夫夫群的平均算符的迹几乎等于一。然后我们可以将温和算符引理应用于 $"Tr"{omega} gt.eq 1 - 2 (epsilon + sqrt(epsilon))$，得到 
#eqn("17.96",[$ lr(bar.v.double omega - sigma^('') bar.v.double)_1 lt.eq 2 sqrt(2 (epsilon + sqrt(epsilon))) . $])
。

我们现在考虑（17.78）中的中间项 $lr(bar.v.double overline(omega) - omega bar.v.double)_1$。切尔诺夫界给出了一个概率估计，而不是像我们上面展示的另外两个界那样的确定性估计。因此，我们暂时假设切尔诺夫码的伪算子 $overline(omega)$ 接近切尔诺夫集合的平均算子 $omega$：
#eqn("17.97",[$ overline(omega) \( cal(C) \) ≡ 1 / lr(|cal(M)|) ∑_(m ∈ cal(M)) omega_(c_m) ∈ [(1 plus.minus epsilon) omega] . $])
 在这个假设下，利用附录 A 的引理 A.0.2 和 $"Tr"{omega} lt.eq 1$，成立 
#eqn("17.98",[$ lr(bar.v.double overline(omega) \( cal(C) \) - omega bar.v.double)_1 lt.eq epsilon \, $])
。

我们考虑（17.78）中的第二个最左边的项 $lr(bar.v.double overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1$。以下不等式成立：
#eqn("17.99",[$ "Tr"{overline(omega) \( cal(C) \)} gt.eq 1 - 3 epsilon - 2 sqrt(epsilon) \, $])
，因为在（17.95）中我们已经证明了 $"Tr"{omega} gt.eq 1 - 2 (epsilon + sqrt(epsilon))$，并且三角不等式意味着 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{overline(omega) \( cal(C) \)}$], [$= lr(bar.v.double overline(omega) \( cal(C) \) bar.v.double)_1$], text(size: 9.2pt)[(17.100)],
  [$$], [$= lr(bar.v.double omega - (omega - overline(omega) \( cal(C) \)) bar.v.double)_1$], text(size: 9.2pt)[(17.101)],
  [$$], [$gt.eq lr(bar.v.double omega bar.v.double)_1 - lr(bar.v.double omega - overline(omega) \( cal(C) \) bar.v.double)_1$], text(size: 9.2pt)[(17.102)],
  [$$], [$= "Tr"{omega} - lr(bar.v.double omega - overline(omega) \( cal(C) \) bar.v.double)_1$], text(size: 9.2pt)[(17.103)],
  [$$], [$gt.eq (1 - 2 (epsilon + sqrt(epsilon))) - epsilon$], text(size: 9.2pt)[(17.104)],
  [$$], [$= 1 - 3 epsilon - 2 sqrt(epsilon) .$], text(size: 9.2pt)[(17.105)]
)
]
。将温和算子引理应用于 $"Tr"{overline(omega) \( cal(C) \)} gt.eq 1 - 3 epsilon - 2 sqrt(epsilon)$ 得到 
#eqn("17.106",[$ lr(bar.v.double overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1 lt.eq 2 sqrt(3 epsilon + 2 sqrt(epsilon)) . $])
。

我们最终对（17.78）中的最左边项 $lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1$ 进行了界定。我们可以利用迹距离的凸性和（17.84）来得到以下界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1$], [$lt.eq 1 / lr(|cal(M)|) ∑_(m ∈ cal(M)) lr(bar.v.double sigma_(C_m) - sigma_(C_m)^('') bar.v.double)_1$], text(size: 9.2pt)[(17.107)],
  [$$], [$lt.eq 2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon)) .$], text(size: 9.2pt)[(17.108)]
)
]


我们现在结合上述所有界与三角不等式，以便界定覆盖码 $cal(C)$:
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$o_e \( cal(C) \)$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double overline(sigma) \( cal(C) \) - sigma bar.v.double)_1$], text(size: 9.2pt)[(17.109)],
  [$$], [$= lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) - (overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \)) + (overline(omega) \( cal(C) \) - omega) + (omega - sigma^('')) - (sigma - sigma^('')) bar.v.double)_1$], text(size: 9.2pt)[(17.110)],
  [$$], [$lt.eq lr(bar.v.double overline(sigma) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1 + lr(bar.v.double overline(omega) \( cal(C) \) - overline(sigma)^('') \( cal(C) \) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$+ lr(bar.v.double overline(omega) \( cal(C) \) - omega bar.v.double)_1 + lr(bar.v.double omega - sigma^('') bar.v.double)_1 + lr(bar.v.double sigma - sigma^('') bar.v.double)_1$], text(size: 9.2pt)[(17.111)],
  [$$], [$lt.eq (2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon))) + (2 sqrt(3 epsilon + 2 sqrt(epsilon))) + epsilon$], text(size: 9.2pt)[],
  [$$], [$+ (2 sqrt(2 (epsilon + sqrt(epsilon)))) + (2 sqrt(epsilon) + 2 sqrt(epsilon + 2 sqrt(epsilon)))$], text(size: 9.2pt)[(17.112)],
  [$$], [$= epsilon + 4 sqrt(epsilon) + 4 sqrt(epsilon + 2 sqrt(epsilon)) + 2 sqrt(3 epsilon + 2 sqrt(epsilon)) + 2 sqrt(2 (epsilon + sqrt(epsilon)))$], text(size: 9.2pt)[(17.113)],
  [$$], [$lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon) .$], text(size: 9.2pt)[(17.114)]
)
]
 的混淆误差。从以上可以观察到，当数量 $epsilon$ 界定了 Chernoff 码在状态 $omega_(C_m)$ 下的混淆误差 $o_e \( cal(C) \)$ 时，隐含着数量 $epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)$ 界定了原始码在状态 $sigma_(C_m)$ 下的混淆误差 $o_e \( cal(C) \)$ 的事件。因此，我们可以通过应用 Chernoff 界来界定覆盖码混淆误差的概率：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Pr {o_e \( cal(C) \, {sigma_(C_m)} \) lt.eq epsilon + 4 sqrt(epsilon) + 24 root(4, epsilon)}$], [$gt.eq Pr {o_e \( cal(C) \, {omega_(C_m)} \) lt.eq epsilon}$], text(size: 9.2pt)[(17.115)],
  [$$], [$gt.eq 1 - 2 D exp (- epsilon^3 / 4 frac(lr(|cal(M)|) d, D)) .$], text(size: 9.2pt)[(17.116)]
)
]
 这个论证表明，随机覆盖码很可能是良好的，即它具有较低的混淆误差。


#exer("17.4.1")[ 证明覆盖引理对相同的集合和一组投影算子成立，其中满足以下条件：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$∑_(x ∈ cal(X)) p_X \( x \) "Tr"{sigma_x Pi}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(17.117)],
  [$∑_(x ∈ cal(X)) p_X \( x \) "Tr"{sigma_x Pi_x}$], [$gt.eq 1 - epsilon \,$], text(size: 9.2pt)[(17.118)],
  [$"Tr"{Pi}$], [$lt.eq D \,$], text(size: 9.2pt)[(17.119)],
  [$Pi_x sigma_x Pi_x$], [$lt.eq 1 / d Pi_x .$], text(size: 9.2pt)[(17.120)]
)
]


]



#exer("17.4.2")[ 证明存在一种特定的覆盖码，其特性是混淆误差很小。 ]




=== 17.5　历史与延伸阅读



Ahlswede 和 Winter（2002）在量子识别的背景下引入了算子切尔诺夫界。Winter 和 Massar（2001）；Winter（2004）后来将其应用于量子测量压缩。Devetak 和 Winter（2003）将覆盖引理应用于具有量子辅助信息的经典压缩以及从量子态中提取秘密密钥（Devetak 和 Winter，2005）。Devetak（2005）和 Cai 等人（2004）将其应用于量子通道上的私人经典通信，而 Groisman 等人（2005）将其应用于研究双体态相关性的破坏。
