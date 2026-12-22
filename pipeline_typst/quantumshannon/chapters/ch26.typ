#import "../template.typ": *
== 第 26 章　总结与展望

本简短的最后一章作为本书中许多结果的简明总结，它强调了我们未涉及的信息处理任务，并讨论了新的方向。我们在总结中利用了资源不平等形式主义。

资源不平等是一种可实现性的陈述：
#eqn("26.1",[$ ∑_k alpha_k gt.eq ∑_j beta_j \, $])
 意味着左侧的资源 ${alpha_k}$ 可以模拟右侧的资源 ${beta_j}$。这种模拟可以是精确且有限的，也可以是渐近完美的。我们可以将资源分类如下：


#listblock((
li([1.], [单元，无噪音或噪声。]),
li([2.], [动态或静态。此外，动态资源可以是 #emph("relative") （见下文）]),
li([3.], [经典、量子或混合。]),
))


单位资源如下：$[c arrow.r c]$表示一个无噪声经典比特信道，$[q arrow.r q]$表示一个无噪声量子比特信道，$[q q]$表示一个无噪声纠缠比特（ebit），$[q arrow.r q q]$表示一个无噪声相干比特信道。我们还有$[c arrow.r c]_("priv")$表示一个无噪声私有经典比特信道，以及$[c c]_("priv")$表示一比特无噪声秘密密钥。无噪声资源的一个例子是Alice和Bob共享的纯双体态$\| phi.alt chevron.r_(A B)$，或从Alice到Bob的恒等信道$"id"_(A arrow.r B)$。噪声资源的一个例子可以是混合双体态$rho_(A B)$，或一个有噪声的信道$cal(N)_(A' arrow.r B)$。单位资源是无噪声资源的一种特殊情况，而无噪声资源又是噪声资源的一种特殊情况。

共享状态 $rho_(A B)$ 是噪声静态资源的一个例子，而信道 $cal(N)$ 是噪声动态资源的一个例子。我们在资源不等式中用 $⟨rho⟩$ 或 $⟨cal(N)⟩$ 表示它们。如果有必要，我们可以更精确地写成 $⟨cal(N)⟩$ 作为动态相对资源 $chevron.l cal(N)_(A' arrow.r B) : sigma_(A') chevron.r$，意思是协议只有在信道输入状态为 $sigma_(A')$ 时才能正常工作。

当一个资源是经典的还是量子的，这一点是明显的，混合资源的一个例子是经典-量子态
#eqn("26.2",[$ rho_(X A) = ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_A^x . $])




=== 26.1　单元协议



第6章讨论了纠缠分发
#eqn("26.3",[$ [q arrow.r q] gt.eq [q q] \, $])
、量子隐形传态
#eqn("26.4",[$ 2 [c arrow.r c] + [q q] gt.eq [q arrow.r q] \, $])
和超密编码
#eqn("26.5",[$ [q arrow.r q] + [q q] gt.eq 2 [c arrow.r c] . $])
。第7章介绍了相干密集编码
#eqn("26.6",[$ [q arrow.r q] + [q q] gt.eq 2 [q arrow.r q q] \, $])
和相干隐形传态
#eqn("26.7",[$ 2 [q arrow.r q q] gt.eq [q arrow.r q] + [q q] . $])
。这两个资源不等式在资源反转下是对偶的这一事实，意味着相干通信恒等式：
#eqn("26.8",[$ 2 [q arrow.r q q] = [q arrow.r q] + [q q] . $])
。我们还拥有以下资源不等式：
#eqn("26.9",[$ [q arrow.r q] gt.eq [q arrow.r q q] gt.eq [q q] . $])


本书未涵盖的其他单元协议包括一次性密码本
#eqn("26.10",[$ [c arrow.r c]_("pub") + [c c]_("priv") gt.eq [c arrow.r c]_("priv") \, $])
、秘密密钥分发
#eqn("26.11",[$ [c arrow.r c]_("priv") gt.eq [c c]_("priv") \, $])
以及私有到公共传输
#eqn("26.12",[$ [c arrow.r c]_("priv") gt.eq [c arrow.r c]_("pub") . $])
。最后一个协议假设接收方可以在本地复制信息，并将其放入Eve可以访问的寄存器中。



=== 26.2　无噪声量子香农理论



无噪声量子香农理论包括涉及单位资源和一个非单位无噪声资源的资源不等式，例如恒等信道或纯双体态。

Schumacher 压缩#idxterm("舒马赫压缩") 来自第18章提供了一种方法来模拟作用于混合态$rho_A$的恒等通道$"id"_(A arrow.r B)$， 通过利用无噪声量子比特通道，以等于熵$H \( A \)_rho$:
#eqn("26.13",[$ H \( A \)_rho [q arrow.r q] gt.eq ⟨"id"_(A arrow.r B) : rho_A⟩ . $])
的速率。 我们还知道，如果有$n$次恒等通道的使用，那么第24章中量子通信的相干信息的可达性意味着我们可以以等于$H \( B \) - H \( E \)$的速率发送量子数据， 其中熵是相对于某个输入密度算符$rho_A$计算的。但$H \( E \) = 0$因为该通道是恒等通道（环境没有获得任何信息），且$H \( B \) = H \( A \)_rho$因为爱丽丝的输入直接传给鲍勃。这给了我们以下资源不等式：
#eqn("26.14",[$ ⟨"id"_(A arrow.r B) : rho_A⟩ gt.eq H \( A \)_rho [q arrow.r q] \, $])
 并且结合（26.13）和（26.14）得到以下资源等式：
#eqn("26.15",[$ ⟨"id"_(A arrow.r B) : rho_A⟩ = H \( A \)_rho [q arrow.r q] . $])


纠缠浓缩 #idxterm("纠缠浓缩") 从第 19 章将大量纯双体态$\| phi.alt chevron.r_(A B)$的副本转换为以纠缠熵为速率的ebits
#eqn("26.16",[$ ⟨phi.alt_(A B)⟩ gt.eq H \( A \)_phi.alt [q q] . $])
。 纠缠稀释 #idxterm("纠缠稀释") 利用次线性的经典通信量将ebits稀释为纯双体态$n$的副本$\| phi.alt chevron.r_(A B)$。忽略次线性的经典通信速率得到以下资源不等式
#eqn("26.17",[$ H \( A \)_phi.alt [q q] gt.eq ⟨phi.alt_(A B)⟩ . $])
。 将纠缠浓缩与纠缠稀释结合得到以下资源等式
#eqn("26.18",[$ ⟨phi.alt_(A B)⟩ = H \( A \)_phi.alt [q q] . $])


无噪声量子香农理论是令人满意的，因为我们可以获得资源_等式_，说明无噪声量子比特信道与相对恒等信道以及纯粹的双分量状态与 ebit 之间的可互换性。



=== 26.3　噪声量子香农理论



嘈杂的量子香农理论具有涉及一个嘈杂资源（例如嘈杂通道或嘈杂状态）与其他单位资源相互作用的资源不等式。我们可以进一步将资源不等式分类为动态或静态，取决于所涉及的嘈杂资源是动态的还是静态的。

我们首先回顾本书中提出的动态资源不等式。这些协议涉及噪声信道与其他基本资源的相互作用。噪声量子香农理论中的许多协议会从以下形式的状态生成随机码：
#eqn("26.19",[$ rho_(X A B E) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi.alt_(A A')^x \) \, $])
，其中$phi.alt_(A A')^x$是纯二分态，$U_(A' arrow.r B E)^(cal(N))$是信道$cal(N)_(A' arrow.r B)$的等距扩展。上述形式的一个特殊情况也很重要：
#eqn("26.20",[$ sigma_(A B E) ≡ cal(U)_(A' arrow.r B E)^(cal(N)) \( phi.alt_(A A') \) \, $])
，其中$phi.alt_(A A')$是纯二分态。在量子信道上进行经典通信的Holevo–Schumacher–Westmoreland #idxterm("HSW 定理")编码（第 20 章）具有以下资源不等式：
#eqn("26.21",[$ ⟨cal(N)⟩ gt.eq I \( X \; B \)_rho [c arrow.r c] . $])
。在量子信道上进行私人经典通信的Devetak–Cai–Winter–Yeung #idxterm("私有经典通信")编码（第 23 章）如下：
#eqn("26.22",[$ ⟨cal(N)⟩ gt.eq (I \( X \; B \)_rho - I \( X \; E \)_rho) [c arrow.r c]_("priv") . $])
。将私人经典码升级为可以相干操作的编码得到 Devetak 在量子信道上的相干通信方法（第 24 章）：
#eqn("26.23",[$ ⟨cal(N)⟩ gt.eq I \( A chevron.r B \)_sigma [q arrow.r q q] \, $])
 我们展示了该方法可以渐近地转换为量子通信协议：#idxterm("LSD 定理") Bennett–Shor–Smolin–Thapliyal 用于在量子信道上进行纠缠辅助经典通信的编码（第 21 章）如下资源不等式：
#eqn("26.25",[$ ⟨cal(N)⟩ + H \( A \)_sigma [q q] gt.eq I \( A \; B \)_sigma [c arrow.r c] . $])
 我们展示了如何将该协议升级为纠缠辅助相干通信（第 22 章）协议：
#eqn("26.26",[$ ⟨cal(N)⟩ + H \( A \)_sigma [q q] gt.eq I \( A \; B \)_sigma [q arrow.r q q] \, $])
 并结合相干通信恒等式，得到以下纠缠辅助量子通信协议：#idxterm("纠缠辅助量子通信")
#eqn("26.27",[$ ⟨cal(N)⟩ + 1 / 2 I \( A \; E \)_sigma [q q] gt.eq 1 / 2 I \( A \; B \)_sigma [q arrow.r q] . $])
 进一步结合纠缠分发，得到量子通信的资源不等式（26.24）。通过将 HSW 和 BSST 协议结合起来（这需要在编码层面进行，而不是 在资源不平等的层面——参见第22章，我们得到了一个用于纠缠辅助的经典与量子信息通信的协议#idxterm("权衡编码")：
#eqn("26.28",[$ ⟨cal(N)⟩ + 1 / 2 I \( A \; E \| X \)_sigma [q q] gt.eq 1 / 2 I \( A \; B \| X \)_sigma [q arrow.r q] + I \( X \; B \)_sigma [c arrow.r c] . $])
 该协议可以在将其与（26.3）–（26.5）中的三个基本协议结合后恢复动态量子香农理论中涉及噪声信道和三种基本资源的任何协议。重要的特殊情况包括有限纠缠的纠缠辅助经典通信
#eqn("26.29",[$ ⟨cal(N)⟩ + H \( A \| X \)_sigma [q q] gt.eq I \( A X \; B \)_sigma [c arrow.r c] \, $])
以及同时进行经典和量子通信
#eqn("26.30",[$ ⟨cal(N)⟩ gt.eq I \( X \; B \)_sigma [c arrow.r c] + I \( A chevron.r B X \)_sigma [q arrow.r q] . $])
。

第22章涉及了静态量子香农理论中的一些重要协议。这些协议涉及一些噪声态$rho_(A B)$与单位资源的相互作用。相干辅助态传输的协议是（26.26）中协议的静态对应：
#eqn("26.31",[$ chevron.l W_(S arrow.r A B) : rho_S chevron.r + H \( A \)_rho [q arrow.r q] gt.eq I \( A \; B \)_rho [q arrow.r q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
，其中$W$是将状态从源$S$分配给两个方$A$和$B$的某种同构，$"id"_(S arrow.r hat(B) B)$是恒等映射。在上述协议中忽略源和状态传输，则得到量子辅助相干通信的协议：
#eqn("26.32",[$ chevron.l rho chevron.r + H \( A \)_rho [q arrow.r q] gt.eq I \( A \; B \)_rho [q arrow.r q q] . $])
。我们还可以将（26.31）与单位协议结合，得到#idxterm("态转移！量子辅助")量子辅助态传输：
#eqn("26.33",[$ chevron.l W_(S arrow.r A B) : rho_S chevron.r + 1 / 2 I \( A \; R \)_phi [q arrow.r q] gt.eq 1 / 2 I \( A \; B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
，以及#idxterm("状态转移！经典辅助")经典辅助态传输：
#eqn("26.34",[$ chevron.l W_(S arrow.r A B) : rho_S chevron.r + I \( A \; R \)_phi [c arrow.r c] gt.eq I \( A chevron.r B \)_phi [q q] + chevron.l "id"_(S arrow.r hat(B) B) : rho_S chevron.r \, $])
，其中$\| phi chevron.r_(A B R)$是$rho_(A B)$的纯化。我们还可以得到噪声超密编码#idxterm("超密集编码！嘈杂")
#eqn("26.35",[$ chevron.l rho chevron.r + H \( A \)_rho [q arrow.r q] gt.eq I \( A \; B \)_rho [c arrow.r c] \, $])
。 以及通过将（26.32）与相干通信恒等式#idxterm("连贯的沟通身份")和单元协议结合，实现的嘈杂传送#idxterm("量子传输！嘈杂")
#eqn("26.36",[$ ⟨rho⟩ + I \( A \; B \)_rho [c arrow.r c] gt.eq I \( A chevron.r B \)_rho [q arrow.r q] \, $])
。



=== 26.4　本书未涵盖的协议



本书没有涵盖许多重要的协议，因为我们这里的重点主要是量子信道上的通信。其中一个例子是_量子态重分配_。假设 Alice 和 Bob 共享一个三方态 $rho_(A C B)$ 的多个副本，其中 Alice 拥有 $A C$ 的部分，Bob 拥有 $B$ 的部分。态重分配的目标#idxterm("州重新分配") 是让 Alice 使用最少的资源将态的 $C$ 部分传输给 Bob。将纯态 $phi_(R A C B)$ 识别为 $rho_(A C B)$ 的纯化态，其中 $R$ 是纯化系统，这一点很有用。Devetak 和 Yard（2008）；Yard 和 Devetak（2009）展示了以下态重分配协议的存在：
#eqmulti("26.37",[$ chevron.l W_(S arrow.r A C \| B) : rho_S chevron.r + 1 / 2 I \( C \; R B \)_phi [q arrow.r q] + 1 / 2 I \( C \; A \)_phi [q q] gt.eq\
chevron.l W_(S arrow.r A \| C B) : rho_S chevron.r + 1 / 2 I \( C \; B \)_phi [q arrow.r q] + 1 / 2 I \( C \; B \)_phi [q q] \, $])
，其中 $W_(S arrow.r A C \| B)$ 是某种将系统 $S$ 分配的同构映射。 对于 Alice 为 $A C$，Bob 为 $B$，$W_(S arrow.r A \| C B)$ 的定义类似。他们还证明了上述资源不等式为量子通信速率 $Q$ 和纠缠消耗速率 $E$ 提供了一个最优成本对，伴随 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$Q$], [$= 1 / 2 I \( C \; R \| B \)_phi \,$], text(size: 9.2pt)[(26.38)],
  [$E$], [$= 1 / 2 [I \( C \; A \)_phi - I \( C \; B \)_phi] .$], text(size: 9.2pt)[(26.39)]
)
]
。因此，他们的协议为条件量子互信息 $1 / 2 I \( C \; R \| B \)_phi$ 提供了一个直接的操作性解释，即其作为量子态重分配中所需量子通信的净速率。

量子逆香农定理的一个简单版本#idxterm("量子逆香农定理")提供了一种方法，通过利用经典通信和纠缠来模拟通道$cal(N)_(A' arrow.r B)$对某些输入态$rho_(A')$的作用（Bennett 等，2002；Bennett 等，2014；Berta 等，2011）：
#eqn("26.40",[$ H \( B \)_sigma [q q] + I \( R \; B \)_sigma [c arrow.r c] gt.eq chevron.l cal(N)_(A' arrow.r B) : rho_(A') chevron.r \, $])
其中$sigma_(R B) ≡ cal(N)_(A' arrow.r B) \( phi_(R A') \)$，$phi_(R A')$是$rho_(A')$的纯化态。量子逆香农定理的一个用途是，它给出了在共享纠缠的情况下，一个通道如何模拟另一个通道的指示。在通道$cal(N)_(A' arrow.r B)$的模拟中，环境也被模拟，并最终由 Alice 拥有。因此，他们最终模拟了量子反馈通道$cal(U)_(A' arrow.r A B)^(cal(N))$，我们可以将（26.40）重新表述如下：
#eqn("26.41",[$ H \( B \)_sigma [q q] + I \( R \; B \)_sigma [c arrow.r c] gt.eq chevron.l cal(U)_(A' arrow.r A B)^(cal(N)) : rho_(A') chevron.r . $])
 有可能将经典通信升级为相干通信 通信（Devetak, 2006），导致以下连贯的、完全量子版本的量子反香农定理（Abeyesinghe 等, 2009）：
#eqn("26.42",[$ 1 / 2 I \( A \; B \)_sigma [q q] + 1 / 2 I \( R \; B \)_sigma [q arrow.r q] gt.eq chevron.l cal(U)_(A' arrow.r A B)^(cal(N)) : rho_(A') chevron.r . $])
 将这个资源不等式与习题 22.1.1 的以下不等式结合起来
#eqn("26.43",[$ chevron.l cal(U)_(A' arrow.r A B)^(cal(N)) : rho_(A') chevron.r gt.eq 1 / 2 I \( A \; B \)_sigma [q q] + 1 / 2 I \( R \; B \)_sigma [q arrow.r q] $])
，得到以下令人满意的资源等式：
#eqn("26.44",[$ chevron.l cal(U)_(A' arrow.r A B)^(cal(N)) : rho_(A') chevron.r = 1 / 2 I \( A \; B \)_sigma [q q] + 1 / 2 I \( R \; B \)_sigma [q arrow.r q] . $])
 上述资源等式是连贯通信恒等式的推广。量子反香农定理的一个更一般的版本量化了在任意输入状态上模拟量子信道的多个独立实例所需的资源，这种情况下的证明更加复杂（Bennett 等, 2014；Berta 等, 2011）。

我们没有涵盖的其他协议包括#idxterm("远程状态制备")远程状态制备（Bennett 等，2001；Bennett 等，2005；Abeyesinghe 和 Hayden，2003）、具有量子侧信息的经典压缩（Devetak 和 Winter，2003）、公共资源与私有资源及信道之间的权衡（Wilde 和 Hsieh，2012）、压缩中的权衡（Hayden 等，2002）、具有三种单位资源的噪声状态的权衡（Hsieh 和 Wilde，2010）、测量压缩（Winter，2004）、具有量子侧信息的测量压缩（Wilde 等，2012；Wilde, Hayden, Buscemi, 和 Hsieh）、以及测量信道模拟（Berta 等，2014）。资源不等式形式在量子香农理论中通过想象一些情况对设计新协议非常有帮助。 资源要统一，其他的要嘈杂。



=== 26.5　网络量子香农理论



近年来，网络量子香农理论领域#idxterm("网络量子香农理论")应运而生，其动机是有一天我们将处理一个量子互联网，在这个互联网中，越来越复杂的信道可以将多个发送者与多个接收者连接起来。量子多重接入信道有多个发送者和一个接收者。各种作者已经考虑了多重接入信道上的经典通信（Winter, 2001；Fawzi 等, 2012；Wilde 和 （Savov, 2012）；Wilde 和 Guha, 2012；Boche 和 Notzel, 2014）、多重接入信道上的量子通信（Horodecki 等, 2005；Yard 等, 2008）、纠缠辅助协议（Hsieh 等, 2008aHsieh, Devetak, 和 Winter）以及非加性效应（Czekaj 和 Horodecki, 2009；Grudka 和 Horodecki, 2010）。量子广播信道有一个发送者 以及多个接收器。在这种情况下，各种作者已经讨论了类似的情景（Yard 等, 2011；Dupuis 等, 2010；Guha 和 Shapiro, 2007；Savov 和 （Wilde, 2015）；Radhakrishnan 等, 2014；Hirche 和 Morgan, 2015；Seshadreesan 等 (2015b)Seshadreesan, Takeoka, 和 Wilde）。量子干扰信道有多个发送器和多个接收器，其中某些发送器-接收器对有兴趣进行通信。在这一方向上的最新进展见 （Fawzi 等, 2012；（Sen, 2011）；Hirche 等, 2016）。人们还可以考虑分布式压缩任务，并且各种作者已经在这一方向上有贡献（Ahn 等, 2006；Abeyesinghe 等, 2009；Savov, 2008）。我们可以想象未来的教科书包含几个章节，汇总所有的进展 网络量子香农理论以及处理在此类信道上编码所需的新技术。Savov（2012）在他的博士论文中强调了这一方向的许多内容（至少对于经典通信而言）。



=== 26.6　未来方向



量子香农理论已经从关于舒马赫压缩的第一个也是最简单的结果，发展到大量协议，这些协议表明我们可以在嘈杂的量子信道上传输多少数据，或者我们可以压缩多少不同类型的信息——在任何任务中的核心问题是，“我们可以从给定的非单位资源中提取多少单位资源，或许借助其他非单位资源？”本书可能会给人一种印象，即量子香农理论这一领域已经解决了很多问题，未来几乎没有什么可做的，但实际上情况远非如此！仍有很多工作需要完成以提升我们的理解，本最后一节简要概述了其中一些重要问题。

找到一个比HSW公式更好的经典容量公式。我们对经典容量的最佳刻画是HSW公式的正则化版本，而正如我们之前提到的，这在几方面都是不令人满意的。同样地，找到一个更好的私有经典容量公式、量子容量公式，甚至是权衡容量公式。所有这些公式都是不令人满意的，因为在一般情况下它们似乎都需要正则化。可能存在一种情况，即在某些信道的有限张量次幂上计算的熵表达式就足以刻画不同任务的容量，但这是一个难以回答的问题。有趣的是，最近的工作表明，可以尝试探究这个问题在算法上是否可行。 不可判定（参见 Wolf 等人（2011））。诸如量子容量超激活的效应（参见第 24.8.2 节）和私有容量非加性的效应（参见第 23.5.2 节）凸显了我们实际上对一般情况下相应信息处理任务的了解有多么有限。此外，更全面地理解这些效应，并查看是否有办法在实际通信方案中利用它们，也非常重要。最后，另一种方向是扩大具有加性容量的信道数量。例如，找到不可降量子信道的量子容量将是一个伟大的成果。关于二阶特征、错误指数和强对偶性，仍有许多问题未解答。在这些方向上的研究结果能够对通信任务提供更精细的刻画。我们已经 已经在相关章节的结尾突出显示了这些方向的进展。

继续探索网络量子香农理论。单发送方、单接收方的信道设置是一个有用的研究模型，并适用于许多实际场景，但最终，我们将处理连接多个输入到多个输出的信道。在这些场景下对信息传输有这样的理解，可能有助于指导实际通信方案的设计，甚至可能为前一段中提到的未解决问题提供启示。

附录
