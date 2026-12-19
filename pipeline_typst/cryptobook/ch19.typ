#import "style.typ": *
// 依据参考中文译本整理（原书 v0.6 结构）
= 基于Sigma协议的身份识别与签名

在上一章中，我们研究了身份识别协议。特别是在 18.6.1.1
小节中，我们展示了如何使用安全的签名方案来建立一个挑战-应答身份识别方案，该方案提供了最高级别的安全，即针对主动攻击的安全（见定义18.8）。在本章中，我们考虑相反的方向。

首先，我们使用一种完全不同的技术开发了一种新的身份识别协议，它实现了对窃听攻击的安全性（见定义18.6）。这个协议本身就很有意义，因为它相当优雅，而且可以在DL假设下被证明是安全的。

其次，我们展示了如何将该协议转化为一个非常有效的签名方案，即#strong[Schnorr签名方案]。在DL假设下，该方案在随机预言机模型下是安全的。

第三，我们归纳这些技术并引入了#strong[Sigma协议]的概念。我们利用这些更普适的技术开发了几个新的身份识别协议和签名方案。

在下一章中，我们将这些技术用于更高级的用途，设计出允许一方向另一方证明某些事实是真实的协议，同时不透露任何不必要的信息。例如，我们将展示如何证明加密值$m$位于某个范围内而不透露关于$m$的任何其他信息。

== Schnorr身份识别协议

我们首先描述一种称为#strong[Schnorr身份识别]的安全的身份识别协议。如果假定离散对数问题是困难的，那么该协议对窃听攻击是安全的。

令 $bb(G)$ 是一个 $q$ 阶循环群，其中 $q$ 是素数，$g in bb(G)$
是一个生成元。假设证明者 $P$ 有一个私钥
$alpha in bb(Z)_q$，且与之对应的公钥为
$u = g^alpha in bb(G)$。为了向验证者 $V$ 证明自己的身份，$P$ 想让 $V$
相信自己知道 $alpha$。最简单的方法是 $P$ 直接将 $alpha$ 发送给
$V$。这个方法其实就是我们在18.3 中讨论过的口令协议版本 1，此时函数
$H ( alpha ) := g^alpha$扮演单向函数的角色。尽管这个协议提供了针对直接攻击的安全性，但它对窃听攻击是完全不安全的。相对，
Schnorr 协议是一个经过巧妙设计的交互式协议，它允许 $P$ 说服 $V$
相信自己知道以 $g$ 为基数的离散对数 $u$，但又并不需要真的将这个值发送给
$V$。

下面是它的工作原理。令 $cal(C) subset bb(Z)_q$，则Schnorr身份识别协议
$cal(I)_(upright(s c h)) = ( G \, P \, V )$ 的原理如下：

- 密钥生成算法 $G$ 按如下方式运行：
  $ alpha arrow.l^(upright(R)) bb(Z)_q \, quad u arrow.l g^alpha $
  验证密钥为 $v k := u$，私钥为 $s k := alpha$。

- $P$ 与 $V$ 之间的协议按照下面的方式运行。其中证明者 $P$ 由
  $s k = alpha$ 初始化，验证者 $V$ 由 $v k = u$ 初始化：

  + $P$ 计算
    $alpha_(upright(t)) arrow.l^(upright(R)) bb(Z)_q$，$u_(upright(t)) arrow.l g^(alpha_(upright(t)))$，并将
    $u_(upright(t))$ 发送给 $V$；

  + $V$ 计算 $c arrow.l^(upright(R)) cal(C)$，并将 $c$ 发送给 $P$；

  + $P$ 计算
    $alpha_(upright(z)) arrow.l alpha_(upright(t)) + alpha c in bb(Z)_q$，并将
    $alpha_(upright(z))$ 发送给 $V$；

  + $V$ 检查 $g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c$
    是否成立，如果成立就输出 $sans(a c c e p t)$，否则输出
    $sans(r e j e c t)$。

图 19.1 展示了该协议的工作流程。

#fig("fig:19-1")[
Schnorr身份识别协议
]
$P ( alpha )$ 和 $V ( u )$ 之间的一次交互产生一个#strong[对话
(conversation)]
$( u_(upright(t)) \, c \, alpha_(upright(z)) ) in bb(G) times cal(C) times bb(Z)_q$。如果
$V$ 的检查通过，即$g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c$
成立，我们就称该对话为 #strong[$u$ 的接受对话 (accepting conversation
for $u$)]。不难看出，$P$ 和 $V$
之间的交互总是能够产生一个接受对话，因为如果有
$u_(upright(t)) = g^(alpha_(upright(t)))$ 且
$alpha_(upright(z)) = alpha_(upright(t)) + alpha c$，则有：
$ g^(alpha_(upright(z))) = g^(alpha_(upright(t)) + alpha c) = g^(alpha_(upright(t))) dot.op ( g^alpha )^c = u_(upright(t)) dot.op u^c $
因此，Schnorr 协议能够满足身份识别协议所必需的基本正确性要求。

我们称集合 $cal(C)$ 为#strong[挑战空间 (challenge
space)]。为了满足安全需求，我们要求 $| cal(C) |$
是超多项式的。事实上我们可以简单地取 $cal(C)$ 为
$bb(Z)_q$，但是技术上也可以允许更小的挑战空间。尽管我们最终会证明Schnorr协议在DL假设下对窃听攻击是安全的，但我们现在先从一个更简单的定理开始，它只证明了Schnorr协议对#emph[直接]攻击的安全性（攻击游戏
18.1）。

在证明这一点时，我们将表明，任何能够以不可忽略的概率成功执行直接仿冒攻击的对手，都能被转换成一个从验证密钥
$u$ 中高效地恢复私钥
$alpha$的算法。由于这个原因，Schnorr的协议有时也被称为离散对数的知识证明。

#thm("19.1")[
基于 $bb(G)$ 上的离散对数假设，假设 $N := | cal(C) |$
是超多项式的，Schnorr 身份认证协议对直接攻击是安全的。

特别地，假设 $cal(A)$ 是一个有效冒充对手，它通过攻击游戏 18.1
中的直接攻击方式攻击 $cal(I)_(upright(s c h))$ 的优势为
$epsilon.alt := upright(I D 1 sans(a d v)) [ cal(A) \, cal(I)_(upright(s c h)) ]$。那么必然存在一个有效的离散对数对手
$cal(B)$，其运行时间大致是 $cal(A)$ 的两倍，其优势为
$epsilon.alt' := upright(D L sans(a d v)) [ cal(B) \, bb(G) ]$，并且有：

#eqn("19.1")[$ epsilon.alt' gt.eq epsilon.alt^2 - epsilon.alt / N $]
也即：

#eqn("19.2")[$ epsilon.alt lt.eq 1 / N + sqrt(epsilon.alt') $]
]
#proof[
假设攻击游戏 18.1 中的对手 $cal(A)$ 在攻击 $cal(I)_(upright(s c h))$
时有优势 $epsilon.alt$。在该游戏中，挑战者生成验证密钥
$u = g^alpha$。在对手 $cal(A)$
的冒充尝试中，它基于某个任意的对手策略生成了协议的第一条交互信息
$u_(upright(t))$。为了赢得游戏，对手 $cal(A)$ 必须用一个有效应答
$alpha_(upright(z))$ 来响应随机挑战 $c in cal(C)$，使得
$g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c$。直观地讲，如果
$cal(A)$ 能以概率 $epsilon.alt$
对一个这样的随机挑战产生一个有效应答，那么它就应该能以概率
$epsilon.alt^2$
对#emph[两个]随机挑战产生一个有效的应答。要使这一直觉变得严谨，需要一个有点技术性的论证，我们将在随后的引理中给出。

下面，我们先介绍如何使用 $cal(A)$ 计算随机数 $u in bb(G)$
的离散对数。我们使用 $u$ 作为 $cal(I)_(upright(s c h))$ 的验证密钥，并让
$cal(A)$ 生成协议的第一条交互 $u_(upright(t))$。然后我们向 $cal(A)$
提供一个随机挑战 $c$，并希望 $cal(A)$ 产生一个有效应答
$alpha_(upright(z))$。如果这确实发生了，我们就将 $cal(A)$
的内部状态“回溯”到它刚刚生成 $u_(upright(t))$ 后的那一刻，然后给
$cal(A)$ 提供另一个随机挑战 $c'$，并希望 $cal(A)$ 产生另一个有效应答
$alpha'_(upright(z))$。

如果上面这些都发生了，那么对于一个给定的验证密钥
$u$，我们就得到了两个接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 和
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$，且这两个对话的第一条交互
$u_(upright(t))$ 相同。此外，由于 $cal(C)$
是超多项式的，因此我们可以以压倒性的概率得到 $c' eq.not c$
。基于以上信息，我们可以很容易地计算出
$upright(sans(D l o g))_g u$。事实上，由于上面的两个对话都是接受对话，我们有下面两个等式：
$ g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c \, quad g^(alpha'_(upright(z))) = u_(upright(t)) dot.op u^(c') $
用第一式除以第二式， $u_(upright(t))$ 就被抵消了，于是我们有：
#eqn("19.3")[$ g^(Delta alpha) = u^(Delta c) $]
其中$Delta alpha := alpha_(upright(z)) - alpha'_(upright(z))$，$Delta c := c - c'$。由于
$Delta c eq.not 0$，且循环群 $bb(G)$ 的阶 $q$ 是素数，所以倒数
$1 \/ Delta c$ 存在于 $bb(Z)_q$ 中。我们可以将式 (19.3)
中等式的左右两边都升阶 $1 \/ Delta c$，于是有：
$ g^(Delta alpha \/ Delta c) = u $ 因此，我们可以有效计算离散对数
$upright(sans(D l o g))_g u$，其值为 $Delta alpha \/ Delta c$。

读者应该注意到，这里提出的从两个接受对话中提取离散对数的技术，与事实
10.3 中使用的想法基本相同。事实上，使用 10.6.1 节中的术语，我们可以看到
$( alpha_(upright(z)) \, - c )$ 和 $( alpha'_(upright(z)) \, - c' )$
是 $u_(upright(t))$ 相对于$g$ 和 $u$ 的不同表示。事实 10.3
告诉了我们如何从这两个表示中计算出 $upright(sans(D l o g))_g u$。

]
这个定理与我们在本文中迄今为止所介绍的所有其他安全定理有着质的不同。事实上，在这个定理的证明中，虽然我们表明每个攻击
$cal(I)_(upright(s c h))$ 的对手 $cal(A)$
都可以转化为破解离散对数问题的对手 $cal(B)$，但我们构造的对手 $cal(B)$
#emph[并不是] $cal(A)$ 的基本包装器，因为对手 $cal(B)$ 要运行 $cal(A)$
#emph[两次]。此外，这个定理在量上也是不同的，因为安全归约根本就不是很严密：如果
$cal(A)$ 以概率 $epsilon.alt$ 获胜，那么 $cal(B)$ 只能保证以
$approx epsilon.alt^2$ 的概率获胜。

因此，为了使上述想法更严谨，我们需要先引入下面的引理：

#lem("19.2", title: "回溯引理")[
令 $S$ 和 $T$ 是两个非空有限集，$f : S times T arrow.r { 0 \, 1 }$
是一个函数。令 $sans(X)$、$sans(Y)$ 和 $sans(Y)'$
是相互独立的随机变量，其中 $sans(X)$ 在集合 $S$ 中取值，$sans(Y)$ 和
$sans(Y)'$ 都在 $T$ 上均匀分布。令
$epsilon.alt := Pr [ f ( sans(X) \, sans(Y) ) = 1 ]$，$N := | T |$，则有：
$ Pr [ f ( sans(X) \, sans(Y) ) = 1 and f ( sans(X) \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)' ] gt.eq epsilon.alt^2 - epsilon.alt / N $

]
#proof[
对于每个 $s in S$，令
$g ( s ) := Pr [ f ( s \, sans(Y) ) = 1 ]$。首先，我们可以观察到
$E [ g ( sans(X) ) ] = epsilon.alt$，这是因为：
$ E [ g ( sans(X) ) ] & = sum_(s in S) g ( s ) Pr [ sans(X) = s ] = sum_(s in S) Pr [ f ( s \, sans(Y) ) = 1 ] Pr [ sans(X) = s ]\
 & = sum_(s in S) Pr [ f ( s \, sans(Y) ) = 1 and sans(X) = s ] upright(" （独立性）")\
 & = sum_(s in S) Pr [ f ( sans(X) \, sans(Y) ) = 1 and sans(X) = s ]\
 & = Pr [ f ( sans(X) \, sans(Y) ) = 1 ] upright(" （全概率）")\
 & = epsilon.alt $

其次，考虑一个固定的 $s in S$，令 $cal(U)_s$ 为
$f ( s \, sans(Y) ) = 1 and f ( s \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)'$
成立的事件，我们称：
$ Pr [ cal(U)_s ] = g ( s )^2 - frac(g ( s ), N) $
为了证明这一点，令 $N_s$ 是满足 $f ( s \, t ) = 1$ 的 $t in T$
的数量，那么有 $N_s$ 种方法可以选择满足 $f ( s \, sans(Y) ) = 1$ 的
$sans(Y)$。而对于每个 $sans(Y)$ 的选择，有 $N_s - 1$ 种方法可以选择满足
$f ( s \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)'$ 的
$sans(Y)'$。由于 $g ( s ) = N_s \/ N$，因此我们有：
$ Pr [ cal(U)_s ] = frac(N_s ( N_s - 1 ), N^2) = N_s^2 / N^2 - N_s / N^2 = g ( s )^2 - frac(g ( s ), N) $

最后，令 $cal(U)$ 为
$f ( sans(X) \, sans(Y) ) = 1 and f ( sans(X) \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)'$
成立的事件，我们有：
$ Pr [ cal(U) ] & = sum_(s in S) Pr [ cal(U) and sans(X) = s ] upright(" （全概率）")\
 & = sum_(s in S) Pr [ f ( s \, sans(Y) ) = 1 and f ( s \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)' and sans(X) = s ]\
 & = sum_(s in S) Pr [ f ( s \, sans(Y) ) = 1 and f ( s \, sans(Y)' ) = 1 and sans(Y) eq.not sans(Y)' ] dot.op Pr [ sans(X) = s ] upright(" （独立性）")\
 & = sum_(s in S) Pr [ cal(U)_s ] dot.op Pr [ sans(X) = s ] = sum_(s in S) [ g ( s )^2 - frac(g ( s ), N) ] dot.op Pr [ sans(X) = s ]\
 & = E [ g ( sans(X) )^2 ] - frac(g ( sans(X) ), N)\
 & gt.eq E [ g ( sans(X) ) ]^2 - frac(E [ g ( s ) ], N) = epsilon.alt^2 - epsilon.alt / N $
上面我们使用了这样一个一般事实：对于任意随机变量 $sans(Z)$ 都有
$E [ sans(Z)^2 ] gt.eq E [ sans(Z) ]^2$，在这里我们的这个
$sans(Z) = g ( sans(X) )$。这是詹森不等式的一个特例。

]
#proof[
利用具有优势 $epsilon.alt$ 的冒充对手 $cal(A)$
，我们能够建立一个具有优势 $epsilon.alt'$ 的 DL 对手
$cal(B)$，如下所示。对手 $cal(B)$ 从其挑战者那里得到一个 DL 问题实例
$u = g^alpha$，而我们的目标是让 $cal(B)$ 在 $cal(A)$ 的帮助下计算出
$alpha$。$cal(B)$ 的计算过程可以分为两个阶段。

在第一阶段，$cal(B)$ 扮演 $cal(A)$ 的挑战者的角色，将 $u$ 的值交给
$cal(A)$ 作为验证公钥。在这一步中，$cal(B)$
的目标是计算出两个具有不同挑战的 $u$ 的接受对话，即：
$ ( u_(upright(t)) \, c \, alpha_(upright(z)) ) \, quad ( u_(upright(t)) \, c' \, alpha'_(upright(z)) ) $
其中：
$ g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c \, quad g^(alpha'_(upright(z))) = u_(upright(t)) dot.op u^(c') \, quad c eq.not c' $

以下是 $cal(B)$ 做到这一点的方法：

+ $cal(A)$ 扮演证明者，并将 $u_(upright(t))$ 发送给扮演验证者的
  $cal(B)$；

+ $cal(B)$ 向 $cal(A)$ 发送一个随机数 $c in cal(C)$；

+ $cal(A)$ 向 $cal(B)$ 发送 $alpha_(upright(z))$；

+ $cal(B)$ 对 $cal(A)$ 进行“回溯”操作，使 $cal(A)$ 的内部状态与步骤 1
  结束时完全相同，然后 $cal(B)$ 向 $cal(A)$ 发送一个新的随机数
  $c' in cal(C)$；

+ $cal(A)$ 向 $cal(B)$ 发送 $alpha'_(upright(z))$。

下面我们应用回溯引理 19.2。在该引理中，随机变量 $sans(Y)$ 与挑战 $c$
对应，$sans(Y)'$ 与挑战 $c'$ 对应，$sans(X)$ 与 $cal(A)$ 、$cal(B)$ 和
$cal(B)$ 的挑战者的所有其他随机选择对应，具体包括群 $bb(G)$ 和群元素
$g \, u \, u_t in bb(G)$。当产生的对话是 $u$
的一个接受对话时，引理中的函数 $f$ 为 $1$，否则就为 $0$。因此，如果
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 是 $u$ 的接受对话，则
$f ( sans(X) \, sans(Y) ) = 1$，如果
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$ 是 $u$
的接受性对话，则 $f ( sans(X) \, sans(Y)' ) = 1$。应用该引理，我们发现
$cal(B)$ 得到两个不同挑战的接受对话的概率至少为
$epsilon.alt^2 - epsilon.alt \/ N$。

所以现在假设 $cal(B)$ 已经成功计算出两个这样的接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 和
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$。在第二阶段，$cal(B)$
用这两个对话来计算
$alpha$。事实上，正如在上面的证明思路中已经讨论过的，我们可以计算$alpha = Delta alpha \/ Delta c$，其中$Delta alpha := alpha_z - alpha'_z$，$Delta c := c - c'$。

这就得到了式 (19.1)。下面我们论证式 (19.2) 可由式 (19.1)
推出。为此，我们不妨假设 $epsilon.alt gt.eq 1 \/ N$，否则式 (19.2)
显然是成立的。因此我们有：
$ ( epsilon.alt - 1 / N )^2 & = epsilon.alt^2 - frac(2 epsilon.alt, N) + 1 / N^2 lt.eq epsilon.alt^2 - frac(2 epsilon.alt, N) + epsilon.alt / N upright(" （因为 ") epsilon.alt gt.eq 1 / N upright("）")\
 & = epsilon.alt^2 - epsilon.alt / N lt.eq epsilon.alt' upright(" （式 (19.1)）") $
因此式 (19.2) 得证。

回顾一下，我们展示了如何从恶意验证者 $cal(A)$ 中有效地#emph[提取]私钥
$alpha$，进而证明了针对直接攻击的安全性。这使我们能够利用恶意验证者来解决$bb(G)$中的离散对数问题。我们的#emph[提取器]通过回溯证明者的状态来获得两个接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 和
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$，其中
$c eq.not c'$。在安全性证明中回溯证明者 $cal(A)$
是可能的，因为我们完全控制了 $cal(A)$
的执行环境。在现实世界中，由于不能对诚实证明 $P$
进行回溯，攻击者就不能使用这种策略从 $P$ 那里提取私钥。

]
=== 诚实验证者零知识和针对窃听的安全性

我们已经证明了在离散对数假设下，Schnorr
协议对#emph[直接]攻击是安全的。事实上在相同的假设下，Schnorr
协议对于#emph[窃听]攻击也是安全的。现在，在某次窃听攻击中，对手获得了
$v k$ 和一张记录列表，该表的内容是$P$（在输入$s k$上）与
$V$（在输入$v k$上）之间的若干对话。我们的想法是证明这些对话对于对手来说没有任何帮助，因为在给定
$v k$ 而没有给定 $s k$
的情况下，对手也可以自己有效地生成这些对话。如果我们能证明这一点，我们也就大功告成了。事实上，假设
$cal(A)$
是一个对手，它通过窃听成功发动仿冒攻击的优势是不可忽略不计的。然后，我们用另一个对手
$cal(B)$ 来替代 $cal(A)$，它的工作方式与 $cal(A)$ 是一样的，只是现在
$cal(B)$ 自己生成了对话列表，而不是从挑战者那里获取记录。这样，$cal(B)$
就发动了一个直接攻击，但是它与发动仿冒攻击的 $cal(A)$ 具有相同的优势。

下面，我们将上面的想法扩展到更一般的情况，引入#strong[诚实验证者零知识]
的概念。

#defn("19.4", title: "知识健全性")[
令 $cal(I) = ( G \, P \, V )$
是一个身份识别协议。如果存在一个有效的概率性算法
$S i m$（称为#strong[模拟器 simulator]）使得对于 $G$ 的任意可能输出
$( v k \, s k )$，$S i m$ 在输入 $v k$ 上的输出分布与 $P$
（在输入$s k$上）与 $V$（在输入$v k$上）
之间对话记录的分布相同，我们就称 $cal(I)$ 是#strong[诚实验证者零知识
(honest verifier zero knowledge, HVZK)] 的。

]
下面，我们对其中的一些术语进行说明。所谓“零知识”的意思是，对手从 $P$
那里什么也学不到，因为对手可以在不知道 $s k$ 的情况下自己使用算法
$S i m$ 模拟对话。而“诚实验证者”表达了这样一个事实，即这种模拟只对 $P$
和#emph[诚实的]验证者 $V$
之间的对话有效，而对于#emph[非诚实]的验证者，比如#emph[主动]攻击中可能出现的验证者，都是无效的。零知识的概念，包括诚实验证者零知识以及许多其他的变体，还会出现在身份识别协议之外的许多其他类型的协议中。

#thm("19.3")[
如果一个身份识别协议 $cal(I) = ( G \, P \, V )$
对于直接攻击是安全的，且该协议是 HVZK
的，那么该协议对于窃听攻击也是安全的。

特别地，如果 $cal(I)$ 是带有模拟器 $S i m$ 的
HVZK，那么对于每一个通过攻击游戏 18.2 中的窃听攻击来攻击 $cal(I)$
的冒充对手 $cal(A)$，如果 $cal(A)$ 最多能获得 $Q$
次交互记录，必然存在一个通过攻击游戏 18.1 中的直接攻击来攻击 $cal(I)$
的对手 $cal(B)$，其中 $cal(B)$ 是一个围绕 $cal(A)$ 的基本包装器，并且
$cal(B)$ 最多运行 $Q$ 次 $S i m$，满足：
$ upright(I D 2 sans(a d v)) [ cal(A) \, cal(I) ] = upright(I D 1 sans(a d v)) [ cal(B) \, cal(I) ] $

]
#proof[
$cal(B)$ 的工作方式与 $cal(A)$
相同，只是它不是从挑战者那里获得交互记录，而是用 $S i m$
自己生成交互记录。对手 $cal(B)$ 的工作方式如图 19.2 所示。

]
#fig("fig:19-2")[
定理 19.3 的证明中的对手 $cal(B)$
]
下面让我们回到 Schnorr 身份识别协议。

#thm("19.4")[
Schnorr 身份识别协议是 HVZK 的。

]
#proof[
证明的思路是在生成模拟对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 时，我们不需要像 $P$
和 $V$
之间的真实对话那样，按照给定的顺序生成对话中的消息。事实上，模拟器
$S i m$ 是以#emph[倒序]生成信息的。在输入 $v k = u$ 时，模拟器 $S i m$
计算：
$ alpha_(upright(z)) arrow.l^(upright(R)) bb(Z)_q \, quad c arrow.l^(upright(R)) cal(C) \, quad u_(upright(t)) arrow.l g^(alpha_(upright(z))) / u^c $
并输出对话 $( u_(upright(t)) \, c \, alpha_(upright(z)) )$。

现在我们论证 $S i m$ 在输入 $v k = u$
上的输出具有正确的分布。一个关键性的观察是，在真实交互中，$c$ 和
$alpha_(upright(z))$ 是相互独立的，$c$ 在 $cal(C)$ 上均匀分布，而
$alpha_z$ 在 $bb(Z)_q$ 上均匀分布。此外，给定 $c$ 和
$alpha_(upright(z))$，$u_(upright(t))$ 的值可由等式
$g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c$
唯一确定。而这显然与模拟器的输出分布相同。

]
作为一个推论，我们立即可以得到：

#thm("19.5")[
如果 Schnorr
身份识别协议对直接攻击是安全的，那么它对窃听攻击也是安全的。

特别地，对于每个通过攻击游戏 18.2 中的窃听攻击来攻击
$cal(I)_(upright(s c h))$ 的冒充对手 $cal(A)$，都有一个通过攻击游戏 18.1
中的直接攻击来攻击 $cal(I)_(upright(s c h))$ 的对手 $cal(B)$，其中
$cal(B)$ 是一个围绕 $cal(A)$ 的基本包装器，满足：
$ upright(I D 2 sans(a d v)) [ cal(A) \, cal(I)_(upright(s c h)) ] = upright(I D 1 sans(a d v)) [ cal(B) \, cal(I)_(upright(s c h)) ] $

]
乍看之下，我们关于 Schnorr
协议的结论似乎是反直觉的，甚至可能是矛盾的。在只知道 $v k$
的情况下，怎么可能既很难进行冒充攻击，又容易产生对话呢？答案是，在进行冒充攻击时，验证者
$V$
主动地参与对话，而消息的时间和顺序至关重要：扮演证明者的对手必须在看到
$V$ 生成的挑战 $c$ #emph[之前]生成第一条消息
$u_(upright(t))$。然而，模拟器可以自由地以任何方便的顺序生成信息：在定理
19.4 的证明中，模拟器先生成了 $c$ 和 $alpha_(upright(z))$，然后才计算
$u_(upright(t))$。这些结果表明，如果挑战空间很小，Schnorr
协议将是完全#emph[不安全]的：在冒充尝试中，对手可以使用模拟器准备一个接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$，然后将
$u_(upright(t))$ 发送给 $V$，然后希望 $V$ 选择的挑战等于其准备的挑战
$c$。如果真的是这样，对手就可以用 $alpha_(upright(z))$ 应答从而使 $V$
接受对话。因此，以 $1 \/ | cal(C) |$ 的优势破解 Schnorr
识别协议是很容易的。所以为了确保安全性，挑战空间的大小 $| cal(C) |$
必须是超多项式的。

Schnorr 识别协议对攻击游戏 18.3
中的#emph[主动]攻击是否安全是一个开放的问题：目前还没有已知的有效主动攻击，但也没有证据可以排除离散对数假设下的这种攻击。在本章的稍后部分，我们将介绍一个对Schnorr身份识别的细小变化，它被证明在DL假设下对主动攻击是安全的。

== 从身份识别协议到签名

在本节中，我们将展示如何将 Schnorr
协议转换为一个签名方案。在离散对数假设下，该签名方案在随机预言机模型下是安全的。在本章的稍后部分，我们将看到这个构造实际上是一个更一般的结构的一个具体实例。

我们从 Schnorr 识别协议 $cal(I)_(upright(s c h))$ 开始，它定义在阶为素数
$q$ 的循环群 $bb(G)$ 上，该群有生成元 $g in bb(G)$。此外，其挑战空间
$cal(C) subset.eq bb(Z)_q$。除此之外，我们还需要一个哈希函数
$H : cal(M) times bb(G) arrow.r cal(C)$，该函数在安全证明中被建模为一个随机预言机。这里的
$cal(M)$ 将会是签名方案的消息空间。

签名方案的构造思想是，对于消息 $m in cal(M)$ 的签名是一个元组
$( u_(upright(t)) \, alpha_(upright(z)) )$，其中
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 是在 Schnorr 识别协议
$cal(I)_(upright(s c h))$ 中对验证密钥 $u$ 的接受对话，挑战则来自
$c arrow.l H ( m \, u_(upright(t)) )$。直观地讲，哈希函数 $H$
在这里扮演 Schnorr 身份识别协议中验证者的角色。

具体地，Schnorr 签名方案为
$cal(S)_(upright(s c h)) = ( G \, S \, V )$，其中：

- 密钥生成算法 $G$ 按如下方式运行：
  $ alpha arrow.l^(upright(R)) bb(Z)_q \, quad u arrow.l g^alpha $
  其中公钥为 $p k := u$，私钥为 $s k := alpha$。

- 为了使用私钥 $s k = alpha$ 对消息 $m in cal(M)$ 进行签名，签名算法 $S$
  按如下方式运行：
  $ alpha_(upright(t)) arrow.l^(upright(R)) bb(Z)_q \, quad u_(upright(t)) arrow.l g^(alpha_(upright(t))) \, quad c arrow.l H ( m \, u_(upright(t)) ) \, quad alpha_(upright(z)) arrow.l alpha_(upright(t)) + alpha c $
  输出签名 $sigma := ( u_(upright(t)) \, alpha_(upright(z)) )$。

- 为了使用公钥 $p k = u$ 验证消息 $m in cal(M)$ 的签名
  $sigma = ( u_(upright(t)) \, alpha_(upright(z)) )$，签名验证算法 $V$
  计算 $c arrow.l H ( m \, u_(upright(t)) )$，当
  $g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c$ 成立时输出
  $sans(a c c e p t)$，否则输出 $sans(r e j e c t)$。

尽管我们把签名算法描述为一种随机化算法，但这并不是必须的。练习 13.6
展示了如何对签名算法进行去随机化。这种去随机化在实践中很重要，因为它可以避免不良随机性攻击，就像练习
19.1 所展示的那样。

我们下面将要说明，如果把 $H$ 建模为一个随机预言机，那么如果 Schnorr
识别协议对窃听攻击是安全的，那么 Schnorr
签名方案也一定是安全的。而我们已经在定理 19.5
中证明了前者。然而，首先考虑窃听攻击游戏的一个稍微增强的版本是有好处的。

=== 一个有用的抽象：重复冒充攻击

我们考虑一种增强版本的针对识别协议的冒充攻击，在这种攻击中，我们允许对手反复进行冒充尝试，这些冒充尝试针对的是验证者的不同实例，它们同时运行，并使用相同的验证公钥。我们可以为直接攻击、窃听攻击和主动攻击定义这个概念，但我们目前先考虑窃听攻击，因为这就是我们的应用所需要的。另外，我们只考虑无状态和有验证公钥的识别协议。

下面是攻击游戏的更多细节。

#game("19.1", title: "$r$ 次重复冒充窃听攻击")[
给定识别协议 $cal(I) = ( G \, P \, V )$，正整数 $r$ 和对手
$cal(A)$，攻击游戏按以下流程运行。其密钥生成阶段和窃听阶段与攻击游戏
18.2 完全相同。

唯一不同的是冒充阶段。现在，我们允许对手 $cal(A)$ 与最多 $r$
个验证者同时互动。挑战者扮演这些验证者的角色，他们都使用在密钥生成阶段产生的相同的验证公钥。如果对手使这些验证者中的任何一个输出
$sans(a c c e p t)$，我们就称它赢得了该游戏。

我们将 $cal(A)$ 对于 $cal(I)$ 和 $r$ 的优势记为
$upright(r I D 2 sans(a d v)) [ cal(A) \, cal(I) \, r ]$，其值等于
$cal(A)$ 赢得该游戏的概率。

]
下面的引理将表明，$r$
次重复冒充窃听攻击等价于普通的窃听攻击。也就是说，赢得攻击游戏 19.1
并不会比赢得攻击游戏 18.2 更容易。

#lem("19.6")[
令 $cal(I)$ 是一个身份识别协议。对于每个 $r$ 次重复冒充窃听攻击对手
$cal(A)$，都存在一个标准窃听对手 $cal(B)$，其中 $cal(B)$ 是一个围绕
$cal(A)$ 的基本包装器，满足：

$ upright(r I D 2 sans(a d v)) [ cal(A) \, cal(I) \, r ] lt.eq r dot.op upright(I D 2 sans(a d v)) [ cal(B) \, cal(I) ] $

]
#proof[
这是一个简单的"猜测论证"。对手 $cal(B)$ 随机选择
$omega in { 1 \, dots.h \, r }$，然后扮演 $cal(A)$
的挑战者。它首先从自己的挑战者那里获得验证公钥和几条对话记录，并将这些传递给
$cal(A)$。在冒充阶段，对于验证者的第 $j$ 个实例，如果
$j eq.not omega$，对手 $cal(B)$ 自己扮演验证者；否则，如果
$j = omega$，对手 $cal(B)$ 就作为 $cal(A)$ 和攻击游戏 18.2
中它自己的挑战者之间的简单管道。显然，$cal(A)$ 在与 $cal(B)$
游戏时让其中一个验证者输出 $sans(a c c e p t)$ 的概率与攻击游戏 19.1
中相同。此外，如果 $cal(B)$ 猜到了其中一个输出 $sans(a c c e p t)$
的验证者的索引，它就赢得了攻击游戏，这发生的概率至少是 $1 \/ r$。

]
=== Schnorr 签名的安全性分析

我们下面将表明，只要 Schnorr 身份识别协议对窃听攻击是安全的，Schnorr
签名方案在随机预言机模型下就是安全的。

#thm("19.7")[
如果 $H$ 是一个随机预言机，且 Schnorr
身份识别协议对窃听攻击是安全的，那么 Schnorr 签名方案也是安全的。

特别地，令 $cal(A)$ 是如攻击游戏 13.1 的随机预言机模型那样攻击
$cal(S)_(upright(s c h))$ 的一个对手，假设 $cal(A)$ 最多发起
$Q_(upright(s))$ 次签名查询和 $Q_(upright(r o))$
次随机预言机查询。那么必然存在一个 $( Q_(upright(r o)) + 1 )$
次重复冒充攻击对手 $cal(B)$ 能够通过攻击游戏 19.1 中的窃听攻击来攻击
$cal(I)_(upright(s c h))$，其中 $cal(B)$ 是一个围绕 $cal(A)$
的基本包装器，满足：

#eqn("19.5")[$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S)_(upright(s c h)) ] lt.eq Q_(upright(s)) ( Q_(upright(s)) + Q_(upright(r o)) + 1 ) \/ q + upright(r I D 2 sans(a d v)) [ cal(B) \, cal(I)_(upright(s c h)) \, Q_(upright(r o)) + 1 ] $]
]
#proof[
我们的目标是将伪造签名的对手 $cal(A)$ 转化为在 $r$
次重复冒充窃听攻击中破坏 Schnorr 身份识别协议安全性的对手 $cal(B)$，其中
$r := Q_(upright(r o)) + 1$。

第一个想法是，我们必须以某种方式在不使用私钥的情况下响应 $cal(A)$
的签名查询。想要实现这一点，可以通过利用窃听攻击中获取的对话记录来建立所需的签名，并“修正”随机预言机
$H$，使其与签名一致。只有当随机预言机在已经被查询过的位置重新被查询时，这种修复才会失败。但由于随机预言机的输入包括一个随机群元素，因此发生的概率极低。这也就是公式
(19.5) 中出现 $Q_s ( Q_s + Q_(upright(r o)) + 1 ) \/ q$ 修正项的原因。

一旦摆脱了签名查询，我们认为，如果对手成功地伪造了签名，它就可以有效地被用于对
$cal(I)_(upright(s c h))$ 的 $r$ 次重复冒充窃听攻击。我们再次利用了 $H$
被建模为一个随机预言机的事实。由于签名伪造必须被包含在没有被作为签名查询而提交的信息中，因此相应的随机预言机查询必须与所有签名查询的位置相异。由于伪造签名与签名查询不能同时作为同一条消息提交，因此相应的随机预言机查询必须与所有签名查询的位置相异。所以，该位置上随机预言机的输出值在身份识别协议的运行中基本上可以视作一个随机挑战。我们事先并不知道哪一个随机预言机查询对应于一个伪造签名，这就是我们必须使用
$r$ 次重复冒充窃听攻击游戏的原因。

]
#proof[
为了简化分析，我们将假设当 $cal(A)$ 输出一个伪造签名
$( m \, sigma )$，$sigma = ( u_(upright(t)) \, alpha_(upright(z)) )$
时，$cal(A)$ 一定已经在 $( m \, u_(upright(t)) )$
这一点上显式地查询了随机预言机。如有必要，我们会修改 $cal(A)$
以确保这种情况，以使得修改后的 $cal(A)$ 所进行的随机预言机查询次数最多为
$Q_(upright(r o)) + 1$。

我们下面将定义两个攻击游戏。游戏 0 基本上就是原始的签名攻击游戏，其中
$H$ 被建模为一个随机预言机。游戏 1 是一个少量修改后的版本。对于
$j = 0 \, 1$，我们记 $W_j$ 是 $cal(A)$ 在游戏 $j$ 中获胜的事件。

#strong[游戏 0。] 挑战者的工作方式与攻击游戏 13.1
的随机预言机版本相同。与往常一样，我们用一个关联数组
$M a p : cal(M) times bb(G) arrow.r cal(C)$
来实现随机预言机。我们还维护一个关联数组
$E x p l i c i t : cal(M) times bb(G) arrow.r bb(Z)$
以记录那些随机预言机第一次被对手显式查询的位置，而不包含被签名算法隐式地查询的位置。挑战者的工作逻辑如图
19.3。

#fig("fig:19-3")[
游戏0的挑战者
]
为了处理一个签名查询
$m_i$，挑战者像往常一样运行签名算法：它首先生成一个随机的
$alpha_(upright(t) i) in bb(Z)_q$ 并计算
$u_(upright(t) i) arrow.l g^(alpha_(upright(t) i))$。然后它为
$M a p [ m_i \, u_(upright(t) i) ]$ 的值生成一个随机“默认”值
$c_i in cal(C)$，如果通过行(1)的测试发现
$M a p [ m_i \, u_(upright(t) i) ]$
已经被定义，那么就使用那个先前定义的值，而不是默认值。

为了处理一个随机预言机查询 $( hat(m)_j \, hat(u)_j )$，如果
$M a p [ hat(m)_j \, hat(u)_j ]$
的值尚未被之前的签名查询或随机预言机查询所定义，就在此时定义它，并设定
$E x p l i c i t [ hat(m)_j \, hat(u)_j ] arrow.l j$。

假设对手提交一个伪造尝试 $( m \, u_t \, alpha_(upright(z)) )$，且 $m$
与作为签名查询提交的所有 $m_i$
都不同，根据我们的简化假设，对手必须在之前曾将
$( m \, u_(upright(t)) )$ 作为随机预言机查询提交，因此此时
$( m \, u_(upright(t)) )$ 一定在
$upright(D o m a i n) ( E x p l i c i t )$ 中。由此可见，如果
$( u_(upright(t)) \, alpha_(upright(z)) )$
是一个有效签名，那么挑战者将输出 “win”，因此:
$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S)_(upright(s c h)) ] lt.eq Pr [ W_0 ] $

#strong[游戏 1。] 游戏 1 与游戏 0 基本相同，只是删去了图 19.3
中行(1)的测试。直接应用差分引理，我们就可以得到：
$ | Pr [ W_1 ] - Pr [ W_0 ] | lt.eq frac(Q_(upright(s)) ( Q_(upright(s)) + Q_(upright(r o)) + 1 ), q) $
事实上，对于第 $i$ 个签名查询，$u_(upright(t) i)$ 在 $bb(G)$
上均匀分布，联合约束意味着随机预言机已经在 $( m \, u_(upright(t) i) )$
位置上被查询过的概率最多是
$Q_s ( Q_s + Q_(upright(r o)) + 1 ) \/ q$，查询既可能是对手发出的，也可能是之前的签名查询间接导致的。联合约束还意味着对于任何签名来说，发生该情况的概率的总上界为
$Q_s ( Q_s + Q_(upright(r o)) + 1 ) \/ q$。

做出这一改变的意义在于，现在在游戏 1
中，一个新的随机挑战被用来处理每个签名查询，就像 Schnorr
身份识别协议中的诚实验证者一样。

基于此，很容易构建一个对手 $cal(B)$，它对挑战者进行
$r = Q_(upright(r o)) + 1$ 的 $r$ 次重复冒充窃听攻击游戏，并且自己在游戏
1 中扮演 $cal(A)$ 的挑战者的角色，因而：
$ Pr [ W_1 ] = upright(r I D 2 sans(a d v)) [ cal(B) \, cal(I)_(upright(s c h)) \, r ] $
$cal(B)$ 的工作逻辑如图 19.4 所示。对于 $j = 1 \, dots.h \, r$，我们用
$V_j$ 表示在 $r$ 次重复冒充窃听攻击游戏中的第 $j$ 个验证者。这样定理
19.7 得证。

]
#fig("fig:19-4")[
对手$cal(B)$
]
#strong[将已有的结论结合起来。] 如果我们把定理 19.7、引理 19.6、定理
19.5 和定理 19.1 的结论结合起来，我们就可以得到下面的从对 Schnorr
签名方案的攻击到计算离散对数的问题归约。

#emph[令 $cal(A)$ 是一个按照攻击游戏 13.1 中的随机预言机版本攻击
$cal(S)_(upright(s c h))$ 的有效对手。此外，假设 $cal(A)$ 最多能发出
$Q_s$ 次签名查询和 $Q_(upright(r o))$
次随机预言机查询。那么必然存在一个有效离散对数对手
$cal(B)$，其运行时间大约是 $cal(A)$ 的两倍，满足：]

#eqn("19.6")[$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S)_(upright(s c h)) ] lt.eq frac(Q_s ( Q_s + Q_(upright(r o)) + 1 ), q) + frac(Q_(upright(r o)) + 1, N) + ( Q_(upright(r o)) + 1 ) sqrt(upright(D L sans(a d v)) [ cal(B) \, bb(G) ]) $]
#emph[其中 $N$ 是挑战空间的大小。]

这种归约并不是非常严格。将标量 $( Q_(upright(r o)) + 1 )$ 直接与
$sqrt(upright(D L sans(a d v)) [ cal(B) \, bb(G) ])$
相乘是很有问题的。事实上可以得到一个更严格的归约，方法是用
$sqrt(Q_(upright(r o)) + 1)$ 代替
$( Q_(upright(r o)) + 1 )$，这显然要好得多。诀窍是把引理 19.6
中的“猜测阶段”和定理 19.1
中的“回溯阶段”结合起来，变成一个单一且直接的归约。

#lem("19.8")[
考虑定义在群 $bb(G)$ 上的 Schnorr 身份识别协议
$cal(I)_(upright(s c h))$，其中 $bb(G)$ 的阶为素数 $q$，有生成元
$g in bb(G)$，其挑战空间 $cal(C)$ 的大小为 $N$。对于每个优势为
$epsilon.alt := upright(r I D 2 sans(a d v)) [ cal(A) \, cal(I)_(upright(s c h)) \, r ]$
的攻击 $cal(I)_(upright(s c h))$ 的有效 $r$ 次重复冒充窃听攻击对手
$cal(A)$ ，必然存在一个有效离散对数对手 $cal(B)$，其运行时间约为
$cal(A)$ 的两倍，其优势为
$epsilon.alt' := upright(D L sans(a d v)) [ cal(B) \, bb(G) ]$，使得：
#eqn("19.7")[$ epsilon.alt' gt.eq epsilon.alt^2 / r - epsilon.alt / N $]
这意味着： #eqn("19.8")[$ epsilon.alt lt.eq r / N + sqrt(r epsilon.alt') $]

]
#proof[
让我们首先回顾一下 $cal(A)$ 的攻击游戏是如何进行的。首先，攻击游戏 19.1
中的挑战者向 $cal(A)$ 发送一个用于 Schnorr 身份识别协议的验证公钥
$u in bb(G)$。然后，挑战者向 $cal(A)$
发送了几份交互的对话记录。最后，$cal(A)$
进入冒充阶段，它试图让$r$个验证者中的至少一个输出$sans(a c c e p t)$。更详细的过程是这样的。对于第
$j$ 次运行，其中 $j$ 不大于 $r$，对手 $cal(A)$ 向挑战者发送
$u_(upright(t) j)$，挑战者用随机挑战 $c_j in cal(C)$
来应答。在收到所有挑战后，$cal(A)$ 要么输出
$sans(f a i l)$，要么输出一个数对 $( i \, alpha_(upright(z)) )$，使得
$( u_(upright(t) i) \, c_i \, alpha_(upright(z)) )$ 是验证公钥 $u$
的接受对话。在后一种情况下，我们称 $cal(A)$ #emph[在验证者 $i$
处成功]。注意到 $cal(A)$ 的优势是
$epsilon.alt = sum_(j = 1)^r epsilon.alt_j$，其中 $epsilon.alt_j$ 是
$cal(A)$ 在验证者 $j$ 处成功的概率。

请注意，我们上面的描述其实稍稍简化了对手 $cal(A)$
在冒充阶段的行为。然而，由于对手可以自己观察到对话是否被接受，所以这并不是一个真正的限制：任何对手都可以被置于上面所描述的形式中，而完全不改变其优势，也不会显著增加其运行时间。另外，在定理
19.7 的证明中构建的 $r$ 次重复冒充窃听攻击对手本质上已经是这种形式了。

我们下面描述我们的离散对数对手 $cal(B)$，它被给予一个
$u in bb(G)$，任务是计算出 $sans(D l o g)_g u$。像往常一样，$cal(B)$
扮演 $cal(A)$ 的挑战者的角色。首先，$cal(B)$ 将 $u$ 作为验证公钥发送给
$cal(A)$。然后，$cal(B)$ 使用定理 19.4
中的模拟器生成对话记录，并将这些记录交给 $cal(A)$。最后，$cal(B)$ 让
$cal(A)$ 完成冒充阶段，并向 $cal(A)$ 提供随机挑战
$c_1 \, dots.h \, c_r$。如果 $cal(A)$ 输出一个数对
$( i \, alpha_(upright(z)) )$，使得
$( u_(upright(t) i) \, c_i \, alpha_(upright(z)) )$ 是验证公钥 $u$
的接受对话，那么 $cal(B)$ 将 $cal(A)$ 回溯到它向第 $i$ 个验证者提交
$u_(upright(t) i)$ 的时刻。然后对手 $cal(B)$ 用一个新的随机挑战
$c' in cal(C)$ 来替换挑战 $c_i$，然后让 $cal(A)$
继续使用与之前相同的挑战
$c_j$，$j = i + 1 \, dots.h \, r$完成冒充阶段的剩余部分。如果 $cal(A)$
输出一个数对 $( i' \, alpha'_(upright(z)) )$ 使得 $i' = i$ 且
$( u_(upright(t) i) \, c' \, alpha'_(upright(z)) )$ 是验证公钥 $u$
的接受对话，并且 $c' eq.not c$，那么 $cal(B)$
就可以使用这两个接受对话来计算 $sans(D l o g)_g u$，就像定理 19.1
的证明中那样。在这种情况下，我们称 $cal(B)$ #emph[在验证者 $i$
处成功]。可以注意到 $cal(B)$ 的优势是
$epsilon.alt' = sum_(j = 1)^r epsilon.alt'_j$，其中 $epsilon.alt'_j$ 是
$cal(B)$ 在验证者 $j$ 处成功的概率。

剩下的工作就是证明式 (19.7)，注意式 (19.8) 可以用与定理 19.1
的证明中几乎相同的方法从式 (19.7) 推出。

我们声称，对于 $j = 1 \, dots.h \, r$，必有：
#eqn("19.9")[$ epsilon.alt'_j gt.eq epsilon.alt_j^2 - epsilon.alt_j / N $]
事实上，对于给定索引 $j$，上述不等式必然成立，这是回溯引理 19.2
已经证明了的，其中的 $sans(Y)$ 对应于挑战 $c_j$，$sans(Y)'$ 对应于挑战
$c'$，而 $sans(X)$ 对应于 $cal(A)$、$cal(B)$ 和 $cal(B)$
的挑战者的所有其他随机选择。如果 $cal(A)$ 在验证者 $j$ 处成功，则引理
19.2 中的函数 $f$ 就被定义为 $1$。因此，如果 $i = j$ 且
$( u_(upright(t) j) \, c_j \, alpha_(upright(z)) )$
是一个接受对话，就有 $f ( sans(X) \, sans(Y) ) = 1$。同样地，如果
$i' = j$ 且 $( u_(upright(t) j) \, c' \, alpha'_(upright(z)) )$
是一个接受对话，就有 $f ( sans(X) \, sans(Y)' ) = 1$。

由式 (19.9)，我们可以得到：
$ epsilon.alt' = sum_(j = 1)^r epsilon.alt'_j gt.eq sum_(j = 1)^r epsilon.alt_j^2 - sum_(j = 1)^r epsilon.alt_j / N gt.eq epsilon.alt^2 / r - epsilon.alt / N $
最后一个不等式基于这样一个事实：对于任意函数
$g : { 1 \, dots.h \, r } arrow.r bb(R)$，必然有：
$ r sum_(j = 1)^r g ( j )^2 gt.eq ( sum_(j = 1)^r g ( j ) )^2 $
这个结论也是显然的。比如在概率论中，对于任意随机变量 $sans(X)$，必有
$E [ sans(X)^2 ] gt.eq E [ sans(X) ]^2$。特别地，如果令
$sans(X) := g ( sans(R) )$，其中 $sans(R)$ 是在 ${ 1 \, dots.h \, r }$
上的均匀分布，就转化成了我们上面的场景。

]
基于这个结论，我们可以把式 (19.6) 中的约束替换成：
$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S)_(upright(s c h)) ] lt.eq frac(Q_(upright(s)) ( Q_(upright(s)) + Q_(upright(r o)) + 1 ), q) + frac(Q_(upright(r o)) + 1, N) + sqrt(( Q_(upright(r o)) + 1 ) dot.op upright(D L sans(a d v)) [ cal(B) \, bb(G) ]) $

=== 一个具体实现与一种优化方法

我们可以将 $bb(G)$ 看作是定义在有限域 $bb(F)_p$ 上的椭圆曲线群
P256，其中 $p$ 是一个 $256$ 位素数，具体信息可以参见 15.3 节。使用 $128$
位的挑战就足够了。在这种情况下，Schnorr 签名
$( u_(upright(t)) \, alpha_(upright(z)) )$ 中的每个组成部分都是 $256$
位的，一个 Schnorr 签名总共约为 $512$ 位。

由于挑战的长度比群元素的编码长度要短得多，下面介绍的 Schnorr
签名优化方案可以获得更短的签名。回顾一下，我们之前将 $m$ 上的签名定义为
$( u_(upright(t)) \, alpha_(upright(z)) )$，满足：
$ g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c $ 其中
$c := H ( m \, u_(upright(t)) )$。现在，与之前不同，我们可以把签名定义为数对
$( c \, alpha_(upright(z)) )$，它满足：
$ c = H ( m \, u_(upright(t)) ) $ 其中
$u_(upright(t)) = g^(alpha_(upright(z))) \/ u^c$。变换
$( u_(upright(t)) \, alpha_(upright(z)) ) mapsto ( H ( m \, u_(upright(t)) ) \, alpha_(upright(z)) )$
可以将一个常规的对 $m$ 的 Schnorr 签名映射到一个优化 Schnorr
签名上，而变换
$( c \, alpha_(upright(z)) ) mapsto ( g^(alpha_(upright(z))) \/ u^c \, alpha_(upright(z)) )$
可以将一个优化 Schnorr 签名映射到一个常规 Schnorr
签名上。由此可见，伪造一个优化 Schnorr 签名等价于伪造一个常规 Schnorr
签名。进一步优化的话，我们还可以在公钥中存储 $u^(- 1)$ 而不是
$u$，这将加快签名验证的速度。

通过上述参数的选择，我们可以将签名的长度从 $512$ 位减少到大约
$128 + 256 = 384$ 位，这大约减少 $25 %$ 的长度。

== 案例研究：ECDSA签名

1991 年，当需要制定数字签名的联邦标准时，美国国家标准研究所 (NIST)
考虑了一些可行的候选方案。由于 Schnorr 系统受专利保护，NIST
选择了一种基于 $bb(Z)_p^(*)$
的素阶子群的临时签名方案，该方案后来被称为#strong[数字签名算法(Digital
Signature Algorithm,
DSA)]。该标准后来被更新以支持定义在有限域上的椭圆曲线群。由此产生的签名方案被称为
#strong[ECDSA]，后来被用在许多现实世界的系统中。我们下面会简要介绍 ECDSA
的工作原理，并讨论几个影响它安全性的问题。

ECDSA 签名方案 $( G \, S \, V )$ 使用有限域 $bb(F)_p$ 上的椭圆曲线点群
$bb(G)$。令 $g$ 是 $bb(G)$ 的一个生成元，素数 $q$ 是群 $bb(G)$
的阶。我们还需要一个定义在 $( cal(M) \, bb(Z)_q^(*) )$ 上的哈希函数
$H$。该方案的工作原理如下：

- $G ( )$：选择 $alpha arrow.l^(upright(R)) bb(Z)_q^(*)$，令
  $u arrow.l g^alpha in bb(G)$。输出 $s k := alpha$，$p k := u$。

- $S ( s k \, m )$：使用私钥 $s k = alpha$ 签署消息 $m in cal(M)$： \
  重复： \
  选取 $alpha_(upright(t)) arrow.l^(upright(R)) bb(Z)_q^(*)$，计算
  $u_(upright(t)) arrow.l g^(alpha_(upright(t)))$ \
  令 $u_(upright(t)) = ( x \, y ) in bb(G)$，其中 $x \, y in bb(F)_p$
  \
  将 $x$ 当作 $[ 0 \, p )$ 区间中的一个整数，令
  $r arrow.l [ x ]_q in bb(Z)_q$，即计算 $x$ 模 $q$ \
  计算 $s arrow.l (H ( m ) + r alpha) \/ alpha_t in bb(Z)_q$ \
  直至 $r eq.not 0$ 且 $s eq.not 0$ \
  输出 $( r \, s )$

- $V ( p k \, m \, sigma )$：使用公钥 $p k = u in bb(G)$ 验证对消息
  $m in cal(M)$ 的签名 $sigma = ( r \, s ) in ( bb(Z)_q^(*) )^2$： \
  计算
  $a arrow.l H ( m ) \/ s in bb(Z)_q$，$b arrow.l r \/ s in bb(Z)_q$ \
  计算 $hat(u)_(upright(t)) arrow.l g^a u^b in bb(G)$ \
  令 $hat(u)_(upright(t)) = ( hat(x) \, hat(y) ) in bb(G)$，其中
  $hat(x) \, hat(y) in bb(F)_p$ \
  将 $hat(x)$ 当作 $[ 0 \, p )$ 区间中的一个整数，令
  $hat(r) arrow.l [ hat(x) ]_q in bb(Z)_q$，即计算 $hat(x)$ 模 $q$ \
  如果 $r = hat(r)$ 则输出 $sans(a c c e p t)$，否则输出
  $sans(r e j e c t)$

当使用椭圆曲线 P256 时，$p$ 和 $q$ 都是 $256$ 位素数，因此一个 ECDSA
签名 $sigma = ( r \, s )$ 的长度为 $512$ 位。

很容易说明该签名方案是正确的。对于 $G$ 输出的任意密钥对
$( p k \, s k )$ 和任意消息 $m in bb(Z)_q$，如果
$sigma arrow.l^(upright(R)) S ( s k \, m )$，那么
$V ( p k \, m \, sigma )$ 必然输出 $sans(a c c e p t)$。原因是 $V$
计算出的 $hat(u)_(upright(t))$ 与 $S$ 计算出的 $u_(upright(t))$
必然是相同的。

在特定强假设和理想的群 $bb(G)$ 下 ECDSA 是安全的。

为了保证安全性，签名期间产生的随机值 $alpha_(upright(t))$ 必须是新从
$bb(Z)_q^(*)$
中均匀挑选出的值。否则该方案会在强意义上变得不安全，因为攻击者可以得到签名私钥
$alpha$。针对索尼 PlayStation 3
的攻击就曾经利用了这个漏洞，因为在该设计中，$alpha_(upright(t))$
对于所有发出的签名都是相同的。除此之外，一些针对比特币钱包的攻击也利用了这个问题，因为在一些硬件平台上生成质量较高的随机数是很困难的。一个常用的解决方案是修改签名算法，使得
$alpha$ 是使用安全性高的 PRF
确定性地生成的，这种修改后的算法被称为#strong[确定性 ECDSA]。Schnorr
签名协议也有同样的问题，因此这种优化也同样适用于它。

#note[
#strong[ECDSA不是强安全的.]

尽管 Schnorr 签名协议是强安全的（见练习 19.15），但 ECDSA
方案却不是。给定一个对消息 $m$ 的 ECDSA 签名
$sigma = ( r \, s )$，任何人都可以对 $m$ 生成其他合法签名。比如说
$sigma' := ( r \, - s ) in ( bb(Z)_q^(*) )^2$ 也是一个对消息 $m$
的合法签名。这个 $sigma'$ 之所以合法，是因为椭圆曲线上的点
$u_(upright(t)) in bb(G)$ 的横坐标与另一点
$1 \/ u_(upright(t)) in bb(G)$ 的横坐标是相同的。

]
== Sigma协议：基本定义

Schnorr 协议是一类被称为 #strong[Sigma
协议]的协议族的其中一个特例。在本节中，我们将介绍与 Sigma
协议相关的基本概念。随后我们将考察 Sigma 协议的一些实例及其应用：

- 我们将考察如何使用 Sigma 协议来构建新的安全识别方案和签名方案；

- 我们将考察如何建立对于#emph[主动]攻击也能保证安全性的身份识别方案，即使这种方案不依赖于随机预言机启发法。回顾一下，我们之前介绍的
  Schnorr 协议只能保证对窃听攻击的安全性；

- 在下一章，我们还将看到如何将 Sigma
  协议应用于其他与身份识别和签名无关的应用。例如，我们将看到如何加密一条消息
  $m$，然后向持怀疑态度的验证者“证明” $m$
  满足某些属性，而不向验证者透露关于 $m$ 的任何其他信息。

再回顾一下 Schnorr 识别协议。直观地说，该协议允许证明者 $P$
说服持怀疑态度的验证者 $V$ 它知道一个满足某些关系的秘密，但不向 $V$
透露任何关于该秘密的有用信息。对于 Schnorr 的协议，证明者的秘密是私钥
$alpha in bb(Z)_q$，它满足关系 $g^alpha = u$。

下面，我们尝试将其推广到更普遍也更有趣的关系类型。

#defn("19.4", title: "知识健全性")[
一个#strong[有效关系(effective relation)]是一个二元关系
$cal(R) subset.eq cal(X) times cal(Y)$，其中 $cal(X)$、$cal(Y)$ 和
$cal(R)$ 是可有效识别的有限集。$cal(Y)$ 中的元素称为#strong[陈述
(statements)]。如果 $( x \, y ) in cal(R)$，我们就称 #strong[$x$ 是
$y$ 的见证(witness for $y$)]。

]
下面，我们定义 Sigma 协议的语法。

#defn("19.4", title: "知识健全性")[
令 $cal(R) subset.eq cal(X) times cal(Y)$ 是一个有效关系。一个 $cal(R)$
上的 #strong[Sigma 协议]是一个对算法 $( P \, V )$。

- $P$ 是一个交互式协议算法，称为#strong[证明者
  (prover)]，它接受一个见证-陈述对 $( x \, y ) in cal(R)$ 作为输入。

- $V$ 是一个交互式协议算法，称为#strong[验证者
  (verifier)]，它接受一个陈述 $y in cal(Y)$ 作为输入，输出
  $sans(a c c e p t)$ 或 $sans(r e j e c t)$。

- $P$ 和 $V$ 之间的交互按如下流程进行：

  - 为了启动协议，$P$ 计算出一条消息 $t$，称为#strong[承诺
    (commitment)]，并将 $t$ 发送给 $V$；

  - 收到 $P$ 的承诺 $t$ 后，$V$ 从一个有限的#strong[挑战空间 (challenge
    space)] $cal(C)$ 中随机选取一个#strong[挑战 (challenge)] $c$，并将
    $c$ 发送给 $P$；

  - 收到 $V$ 的挑战 $c$ 后，$P$ 计算出一个#strong[应答 (response)]
    $z$，并将 $z$ 发送给 $V$；

  - 收到 $P$ 的应答 $z$ 后，$V$ 输出 $sans(a c c e p t)$ 或
    $sans(r e j e c t)$。$V$
    的输出必须严格作为陈述$y$和#strong[对话(conversation)]
    $( t \, c \, z )$的函数。特别地，除了挑战 $c$
    的随机选择之外，$V$不做任何其他随机选择，即所有其他计算都完全是确定性的。

我们要求，对于所有的 $( x \, y ) in cal(R)$，当 $P ( x \, y )$ 与
$V ( y )$ 完成交互时，$V$ 总是会输出 $sans(a c c e p t)$。

]
#fig("fig:19-5")[
Sigma协议的执行
]
图 19.5 展示了 Sigma 协议的执行流程。Sigma
协议的得名是因为这种协议中信息流的形状依稀让人想起希腊字母 $Sigma$。

如定义所述，我们要求验证者的输出是陈述 $y$ 和对话 $( t \, c \, z )$
的函数。当 $V$ 输出 $sans(a c c e p t)$ 时，我们称对话
$( t \, c \, z )$ 是一个 $y$ #strong[的接受对话 (accepting
conversation for
$y$)]。显然验证者与诚实的证明者之间只会产生接受对话；但当证明者不诚实或不遵循协议时，也有可能产生非接受对话。

在大多数 Sigma
协议的应用中，我们都会要求挑战空间的大小是超多项式的，为了简洁地表达该要求，我们有时也说协议需要#strong[大的挑战空间]。

#exm("19.1")[
显然 Schnorr 识别协议 $( G \, P \, V )$ 中的算法 $( P \, V )$ 是关系
$cal(R) subset.eq cal(X) times cal(Y)$ 上的 Sigma 协议的一个特例，其中：
$ cal(X) = bb(Z)_q \, quad cal(Y) = bb(G) \, quad cal(R) = { ( alpha \, u ) in bb(Z)_q times bb(G) : g^alpha = u } $
挑战空间 $cal(C)$ 是 $bb(Z)_q$ 的一个子集。我们称 $( P \, V )$ 为
#strong[Schnorr的Sigma 协议 (Schnorr's Sigma protocol)]。

读者应该注意到，与识别协议不同的是，Sigma 协议本身并没有指定生成
$cal(R)$ 中元素的算法。

还需要注意的是，关系 $cal(R)$ 以群 $bb(G)$ 作为参数，具体包括群 $bb(G)$
的阶 $q$ 和生成元
$g in bb(G)$。一般来说，我们允许用这种系统参数的方式来定义有效关系，这些参数在系统设置时产生，并公开给所有协议参与方。

Schnorr的Sigma 协议的陈述是一个群元素 $u in bb(G)$，而 $u$ 的见证是使得
$g^alpha = u$ 成立的
$alpha in bb(Z)_q$。因此每个陈述都对应着唯一的一个见证。一个 $u$
的接受对话是一个形如 $( u_(upright(t)) \, c \, alpha_(upright(z)) )$
的三元组，其中
$u_(upright(t)) in bb(G)$，$c in cal(C)$，$alpha_(upright(z)) in bb(Z)_q$，满足：
$ g^(alpha_(upright(z))) = u_(upright(t)) dot.op u^c $

读者可能已经注意到，在 Schnorr 身份识别协议中，验证者 $P$ 只需要接受见证
$alpha$ 作为输入，而不是像 Sigma 协议中所要求的见证-陈述对
$( alpha \, u )$。事实上，还有很多其他的 Sigma
协议的实例也同样不要求证明者在计算中显式地使用陈述。

]
=== 知识健全性

接下来我们为 Sigma 协议定义一个关键的安全属性，称为#strong[知识健全性
(knowledge soundness)]。

#defn("19.4", title: "知识健全性")[
令 $( P \, V )$ 是一个关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的
Sigma 协议，如果存在一个有效确定性算法
$E x t$（称为#strong[见证提取器]）具备下述属性：给定一个陈述
$y in cal(Y)$ 和 $y$ 的两个接受对话 $( t \, c \, z )$ 和
$( t \, c' \, z' )$ 作为输入，其中 $c eq.not c'$，算法 $E x t$
总是能输出 $x in cal(X)$ 使得 $( x \, y ) in cal(R)$，即 $x$ 是 $y$
的一个见证；我们就称 Sigma 协议 $( P \, V )$
能够提供#strong[知识健全性]。

]
#exm("19.2")[
回顾例 19.1，我们很容易验证 Schnorr的Sigma
协议具备知识健全性。见证提取器 $sans(E x t)$ 以 $u in bb(G)$
为输入，并接受 $u$ 的两个接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 和
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$，其中
$c eq.not c'$。正如定理 19.1
的证明中所进行的操作，我们也可以从这两个接受对话中计算出相应的见证
$alpha = sans(D l o g)_g u$，其值为
$Delta alpha \/ Delta c in bb(Z)_q$，其中
$Delta alpha := alpha_(upright(z)) - alpha'_(upright(z))$，$Delta c := c - c'$。

]
假设 $( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的
Sigma 协议。此外，假设 $( P \, V )$
提供知识健全性并且具有大的挑战空间。那么在某种意义上， $( P \, V )$
充当了一个#strong[知识证明 (proof of knowledge)]。考虑任意一个证明者
$P^(*)$（甚至可能是一个潜在的“作弊”的验证者），使 $V$
以不可忽略的概率接受一个陈述 $y$。那么$P^(*)$一定“知道” $y$
的一个见证，方法如下：如定理 19.1 的证明中那样，我们可以回溯 $P^(*)$
来得到 $y$ 的两个接受对话 $( t \, c \, z )$ 和
$( t \, c' \, z' )$，其中$c eq.not c'$，然后使用见证提取器计算出见证
$x$。

更一般地说，当一个密码学家说 $P^(*)$ 一定“知道”一个陈述 $y$
的见证时，她的意思是可以通过回溯从 $P^(*)$ 中提取出见证
$x$。虽然我们不会正式定义“知识证明”的概念，但我们将在一些应用中应用知识健全性。

=== 特殊诚实验证者零知识

我们之前在
19.1.1小节中介绍了用于身份认证协议的诚实验证者零知识(HVZK)的概念。我们现在可以很容易地将这个概念应用到
Sigma 协议的场景中。

令 $( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的
Sigma 协议。直观上我们想表达的是，对于
$( x \, y ) in cal(R)$，$P ( x \, y )$ 和 $V ( y )$
之间的对话不应该透露任何关于见证 $x$
的信息。下面我们将会严格定义这个直观上的概念，即我们可以在不了解见证 $x$
的前提下有效模拟 $P ( x \, y )$ 和 $V ( y )$
之间的对话。然而，我们将增加一些额外的要求，这将简化一些构造和应用。

#defn("19.5", title: "特殊诚实验证者零知识")[
令 $( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的
Sigma 协议，其挑战空间为 $cal(C)$。如果存在一个有效概率算法
$S i m$（称为#strong[模拟器]）以 $( y \, c ) in cal(Y) times cal(C)$
为输入，并满足以下性质：

+ 对于所有输入 $( y \, c ) in cal(Y) times cal(C)$ ，算法 $S i m$
  总是输出一个数对 $( t \, z )$，使得 $( t \, c \, z )$ 是 $y$
  的一个接受对话；

+ 对于任意 $( x \, y ) in cal(R)$，如果我们计算：
  $ c arrow.l^(upright(R)) cal(C) \, quad ( t \, z ) arrow.l^(upright(R)) S i m ( y \, c ) $
  则 $( t \, c \, z )$ 的分布与 $P ( x \, y )$ 与 $V ( y )$
  之间对话记录的分布相同。

则称 Sigma 协议 $( P \, V )$ 是#strong[特殊诚实验证者零知识(special
honest verifier zero knowledge)]的，简称为#strong[特殊 HVZK (special
HVZK)] 的。

]
读者有必要认识到这个定义的几个特点。首先，$S i m$ 将挑战 $c$
作为一个额外的输入。其次，要求即使陈述 $y$ 没有对应的见证，模拟器
$S i m$ 仍然能够产生一个接受对话。这两个特性是“特殊
HVZK”中“特殊”一词的原因。

#exm("19.3")[
回到例 19.2，我们很容易验证 Schnorr的Sigma 协议是特殊 HVZK
的。事实上，我们可以将定理 19.4
的证明中的模拟器应用到这个场景中。对于输入 $u in bb(G)$ 和
$c in cal(C)$，模拟器计算：
$ alpha_(upright(z)) arrow.l^(upright(R)) bb(Z)_q \, quad u_(upright(t)) arrow.l g^(alpha_(upright(z))) \/ u^c $
并输出
$( u_(upright(t)) \, alpha_(upright(z)) )$。读者可以自行验证该模拟器是否满足定义
19.5 的所有要求。

]
== Sigma协议：范例

到目前为止，我们所见过的唯一的 Sigma 协议是 Schnorr
协议，它允许一个证明者说服一个持怀疑态度的验证者，它“知道”一个给定群元素的离散对数，却不向验证者透露任何关于离散对数的信息。在本节中，我们将介绍另外几个
Sigma 协议的例子。这些例子不仅有助于充实 Sigma
协议的普遍理论，也有许多实际应用，其中的一些我们将在下面讨论。

=== 用于表示的 Okamoto 协议

令 $bb(G)$ 是一个由 $g in bb(G)$ 生成的素阶 $q$ 的循环群，$h in bb(G)$
是任意群元素。我们现在将 $h$
看作是一个系统参数。所谓系统参数会在系统初始化时一次性生成，并对所有参与方公开。对于一个
$u in bb(G)$，如果给定 $g$ 和 $h$，可以使用一个数对
$( alpha \, beta ) in bb(Z)_q^2$ 来表示 $u$，方法是
$g^alpha h^beta = u$。

Okamoto 协议允许证明者说服持怀疑态度的验证者，它“知道”一个给定的
$u in bb(G)$
的表示，但不需要向验证者透露任何有关该表示的具体信息。更确切地说，它是一个对于关系：
#eqn("19.11")[$ cal(R) = #scale(x: 240%, y: 240%)[{] (] ( alpha \, beta ) \, u )] in bb(Z)_q^2 times bb(G) : g^alpha h^beta = u #scale(x: 240%, y: 240%)[}] $]
的 Sigma 协议。陈述 $u in bb(G)$ 的一个见证 $u$ 是一个使得
$g^alpha h^beta = u$ 成立的数对 $( alpha \, beta ) in bb(Z)_q^2$，即
$u$ 的一个表示。因此，在这个例子中，每个陈述都对应着多个见证，准确的说是
$q$ 个见证。

通常假定 Okamoto 协议的挑战空间 $cal(C)$ 是 $bb(Z)_q$ 的一个子集。协议
$( P \, V )$ 按如下方式运行，其中证明者 $P$ 由
$( ( alpha \, beta ) \, u ) in cal(R)$ 初始化，验证者 $V$ 由
$u in bb(G)$ 初始化：

+ $P$ 计算：
  $ alpha_(upright(t)) arrow.l^(upright(R)) bb(Z)_q \, quad beta_(upright(t)) arrow.l^(upright(R)) bb(Z)_q \, quad u_(upright(t)) arrow.l g^(alpha_(upright(t))) h^(beta_(upright(t))) $
  并将承诺 $u_(upright(t))$ 发送给 $V$；

+ $V$ 选取$c arrow.l^(upright(R)) cal(C)$，然后将挑战 $c$ 发送给 $P$；

+ $P$ 计算：
  $ alpha_(upright(z)) arrow.l alpha_(upright(t)) + alpha c in bb(Z)_q \, quad beta_(upright(z)) arrow.l beta_(upright(t)) + beta c in bb(Z)_q $
  并将应答 $( alpha_(upright(z)) \, beta_(upright(z)) )$ 发送给 $V$；

+ $V$
  检查$g^(alpha_(upright(z))) h^(beta_(upright(z))) =^(?) u_(upright(t)) dot.op u^c$是否成立。如果是，$V$
  输出 $sans(a c c e p t)$，否则 $V$ 输出 $sans(r e j e c t)$。

参见图 19.6。

#fig("fig:19-6")[
Okamoto 协议
]
#thm("19.10")[
Okamoto 协议是针对式 (19.11) 中定义的关系$cal(R)$的一个 Sigma
协议。此外，Okamoto 协议提供知识健全性，且是特殊 HVZK 的。

]
#proof[
显然，Okamoto 协议具有 Sigma 协议所要求的语法结构。陈述 $u in bb(G)$
的一个接受对话形如：
$ ( u_(upright(t)) \, c \, ( alpha_(upright(z)) \, beta_(upright(z)) ) ) quad upright("s.t.") quad g^(alpha_(upright(z))) h^(beta_(upright(z))) = u_(upright(t)) dot.op u^c $

#emph[正确性.] 我们首先必须验证 Okamoto
协议是否满足基本的正确性要求，即诚实证明者和诚实验证者之间的交互总是能够产生一个接受对话。这很容易验证，因为如果：
$ u_(upright(t)) = g^(alpha_(upright(t))) h^(beta_(upright(t))) \, quad alpha_(upright(z)) = alpha_(upright(t)) + alpha c \, quad beta_(upright(z)) = beta_(upright(t)) + beta c $
则我们有：
$ g^(alpha_(upright(z))) h^(beta_(upright(z))) = g^(alpha_(upright(t)) + alpha c) h^(beta_(upright(t)) + beta c) = g^(alpha_(upright(t))) h^(beta_(upright(t))) dot.op ( g^alpha h^beta )^c = u_(upright(t)) dot.op u^c $

#emph[知识健全性.] 我们下面证明 Okamoto
协议提供知识健全性。假设我们现在有两个陈述 $u$ 的接受对话：
$ ( u_(upright(t)) \, c \, ( alpha_(upright(z)) \, beta_(upright(z)) ) ) \, quad ( u_(upright(t)) \, c' \, ( alpha'_(upright(z)) \, beta'_(upright(z)) ) ) $
其中 $c eq.not c'$。我们需要说明如何从这两个对话中有效提取 $u$
的表示。这里的计算与 Schnorr 协议中的计算非常类似。注意到：
$ g^(alpha_(upright(z))) h^(beta_(upright(z))) = u_(upright(t)) dot.op u^c \, quad g^(alpha'_(upright(z))) h^(beta'_(upright(z))) = u_(upright(t)) dot.op u^(c') $
将第一个等式除以第二个等式，$u_(upright(t))$ 就被抵消了，于是我们有：
$ g^(Delta alpha) h^(Delta beta) = u^(Delta c) \, quad Delta alpha := alpha_(upright(z)) - alpha'_(upright(z)) \, quad Delta beta := beta_(upright(z)) - beta'_(upright(z)) \, quad Delta c := c - c' $
因此，见证提取器可以用：
$ alpha arrow.l Delta alpha \/ c \, quad beta arrow.l Delta beta \/ c $
有效地计算出 $u$ 的一个表示
$( alpha \, beta ) in bb(Z)_q^2$。需要注意的是，由于
$c eq.not c'$，$Delta c$ 在 $bb(Z)_q$
中是可逆的。我们在这里利用了$q$是一个素数这个事实。

#emph[特殊 HVZK.] 最后，我们通过给出一个模拟器来证明 Okamoto 协议是特殊
HVZK 的。这同样与 Schnorr 协议非常相似。对于输入 $u in bb(G)$ 和
$c in cal(C)$，模拟器计算：
$ alpha_(upright(z)) arrow.l^(upright(R)) bb(Z)_q \, quad beta_(upright(z)) arrow.l^(upright(R)) bb(Z)_q \, quad u_(upright(t)) arrow.l g^(alpha_(upright(z))) h^(beta_(upright(z))) \/ u^c $
并输出
$( u_(upright(t)) \, ( alpha_(upright(z)) \, beta_(upright(z)) ) )$。可以发现，输出总是会产生一个符合要求的接受对话。

下面我们论证，当 $c in cal(C)$ 是随机选出的时候，模拟器在输入 $u \, c$
上的输出具有正确的分布。注意到在真实的对话中，$c$，$alpha_(upright(z))$
与 $beta_(upright(z))$ 相互独立，其中 $c$ 在 $cal(C)$
上均匀分布，$alpha_(upright(z))$ 和 $beta_(upright(z))$ 在 $bb(Z)_q$
上均匀分布。此外，如果给定 $c$、$alpha_(upright(z))$ 和
$beta_(upright(z))$，$u_(upright(t))$ 的值由方程：

$ g^(alpha_(upright(z))) h^(beta_(upright(z))) = u_(upright(t)) dot.op u^c $
唯一决定。而这显然与模拟器的输出分布是一致的。

]
=== 用于 DH 三元组的 Chaum-Pedersen 协议

Chaum-Pedersen
协议允许证明者在不向验证者透露任何其他信息的情况下，说服一个持怀疑态度的验证者相信一个给定的三元组是DH
三元组。

令 $bb(G)$ 是一个 $q$ 阶循环群，其中 $q$ 是素数，$g in bb(G)$
是生成元。回忆一下 10.5 节，对于
$alpha \, beta \, gamma in bb(Z)_q$，如果
$gamma = alpha beta$，我们就称元组 $( g^alpha \, g^beta \, g^gamma )$
为一个 DH 三元组 (DH-triple)。等价地，当且仅当存在 $beta in bb(Z)_q$
使得 $v = g^beta$且$w = u^beta$ 时，元组 $( u \, v \, w )$ 才是一个 DH
三元组。

Chaum-Pedersen 协议是关系：
#eqn("19.12")[$ cal(R) := #scale(x: 240%, y: 240%)[{] (] beta \, ( u \, v \, w ) )] in bb(Z)_q times bb(G)^3 : v = g^beta \, w = u^beta #scale(x: 240%, y: 240%)[}] $]
上的 Sigma 协议。陈述 $( u \, v \, w ) in bb(G)^3$ 的见证是使得
$v = g^beta$ 且 $w = u^beta$ 的一个
$beta in bb(Z)_q$。因此，当且仅当陈述是一个 DH
三元组时，它才会存在一个见证。 与我们之前介绍的其它例子不同，在
Chaum-Pedersen 协议中，并非所有的陈述都必然存在见证。

图 19.7 是 Chaum-Pedersen 协议 $( P \, V )$ 的流程图，挑战空间
$cal(C)$ 是 $bb(Z)_q$ 的一个子集。

#fig("fig:19-7")[
Chaum-Pedersen 协议
]
#thm("19.10")[
Chaum-Pedersen 协议是式 (19.12) 中定义的关系$cal(R)$上的一个 Sigma
协议。此外，Chaum-Pedersen 协议提供知识健全性，且是特殊 HVZK 的。

]
#proof[
显然，Chaum-Pedersen 协议具有 Sigma 协议所要求的语法结构。陈述
$( u \, v \, w ) in bb(G)^3$ 的一个接受对话形如：
$ (] ( v_(upright(t)) \, w_(upright(t)) ) \, c \, beta_(upright(z)) )] quad upright("s.t.") quad g^(beta_(upright(z))) = v_(upright(t)) dot.op v^c \, quad y^(beta_(upright(z))) = w_(upright(t)) dot.op w^c $
不难证明，一个诚实证明者与一个诚实验证者之间总是能够产生接受对话。

#emph[知识健全性.] 假设我们有两个陈述 $( u \, v \, w )$ 的接受对话
$ (] ( v_(upright(t)) \, w_(upright(t)) ) \, c \, beta_(upright(z)) )] \, quad (] ( v_(upright(t)) \, w_(upright(t)) ) \, c' \, beta'_(upright(z)) )] $
其中 $c eq.not c'$。不难发现 $ beta := Delta beta \/ Delta c $ 是陈述
$( u \, v \, w ) in bb(G)^3$
对应的见证，其中$Delta beta := beta_(upright(z)) - beta'_(upright(z))$，$Delta c := c - c'$。

#emph[特殊 HVZK.] 对于输入 $( u \, v \, w ) in bb(G)^3$ 和
$c in cal(C)$ 时，模拟器计算：
$ beta_(upright(z)) arrow.l^(upright(R)) bb(Z)_q \, quad v_(upright(t)) arrow.l g^(beta_(upright(z))) \/ v^c \, quad w_(upright(t)) arrow.l u^(beta_(upright(z))) \/ w^c $
并输出
$( ( v_(upright(t)) \, w_(upright(t)) ) \, c \, beta_(upright(z)) )$。可以发现，输出总是会产生一个符合要求的接受对话。

下面我们论证，当 $c in cal(C)$ 是随机选出的时候，模拟器在输入
$( ( u \, v \, w ) \, c )$
上的输出具有正确的分布。注意到在真实的对话中，$c$ 和 $beta_(upright(z))$
相互独立，其中 $c$ 在 $cal(C)$ 上均匀分布，$beta_(upright(z))$ 在
$bb(Z)_q$ 上均匀分布。此外，如果给定 $c$ 和
$beta_(upright(z))$，$v_(upright(t))$ 和 $w_(upright(t))$ 的值由
$ g^(beta_(upright(z))) = v_(upright(t)) dot.op v^c \, quad u^(beta_(upright(z))) = w_(upright(t)) dot.op w^c $
唯一决定。而这显然与模拟器的输出分布是一致的。

]
=== 用于任意线性关系的 Sigma 协议

读者可能已经注意到 Schnorr、Okamoto 和 Chaum-Pedersen
协议之间的某些相似之处。事实上，它们都是用于证明一组元素之间线性关系的通用
Sigma 协议的特例。

与之前一样，令 $bb(G)$ 是一个 $q$ 阶循环群，其中 $q$
是素数，$g in bb(G)$ 是生成元。考察形如：
#eqn("19.13")[$ phi.alt ( x_1 \, dots.h \, x_n ) := {u_1 = product_(j = 1)^n g_(1 j)^(x_j) #h(0em) #h(0em) and #h(0em) #h(0em) dots.h.c #h(0em) #h(0em) and #h(0em) #h(0em) u_m = product_(j = 1)^n g_(m j)^(x_j)} $]
的布尔表达式 $phi.alt$。其中所有的 $g_(i j)$ 和 $u_i$ 都是 $bb(G)$
中的元素，这些元素中的有些可以是系统参数甚至是常数，有些是表达式特有的。$phi.alt$
中的 $x_i$ 是公式的变量。当我们给 $x_1 \, dots.h \, x_n$ 赋 $bb(Z)_q$
中的值时，如果式 (19.13) 中的所有等式都成立，$phi.alt$ 就会输出 true。

对于这类公式的集合 $cal(F)$，我们可以定义关系：
#eqn("19.14")[$ cal(R) := #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] ( alpha_1 \, dots.h \, alpha_n ) \, phi.alt #scale(x: 180%, y: 180%)[)] in bb(Z)_q^n times cal(F) : #h(0em) #h(0em) phi.alt ( x_1 \, dots.h \, x_n ) = upright(t r u e) thin #scale(x: 240%, y: 240%)[}] $]
因此，陈述是一个表达式 $phi.alt in cal(F)$，$phi.alt$
的见证是能使得表达式 $phi.alt$ 输出 true 的 $x_1 \, dots.h \, x_n$
的一组赋值
$( alpha_1 \, dots.h \, alpha_n ) in bb(Z)_q^n$。我们之所以称其为“线性”关系集，是因为如果我们取离散对数，式
(19.13) 就可以改写为如下的线性方程组：
$ upright(sans(D l o g))_g ( u_j ) = sum_(j = 1)^n x_i dot.op upright(sans(D l o g))_g ( g_(i j) ) quad ( i = 1 \, 2 \, dots.h \, m ) $
而见证就是上述线性方程组的一组解。

#fig("fig:19-8")[
通用线性协议
]
图 19.8 展示了关系 $cal(R)$ 上的#strong[通用线性协议 (generic linear
protocol)] $( P \, V )$。证明者拥有 $phi.alt$ 和见证
$( alpha_1 \, dots.h \, alpha_n ) in bb(Z)_q^n$，挑战空间 $cal(C)$ 是
$bb(Z)_q$ 的一个子集。这样，到目前为止我们所介绍的所有 Sigma
协议都是这个通用线性协议的特例：

- Schnorr 协议对应着 $phi.alt_1 ( x ) := { u = g^x }$ 的情况。

- Okamoto 协议对应着 $phi.alt_2 ( x \, y ) := { u = g^x h^y }$
  的情况。

- Chaum-Pedersen 协议对应着
  $phi.alt_3 ( x ) := { v = g^x and w = u^x }$ 的情况。

我们可以通过模仿Schnorr、Okamoto和Chaum-Pedersen的相应定理的证明来证明以下定理。我们把它作为一个练习留给读者。

#thm("19.11")[
图 19.8 所描述的通用线性协议是式 (19.14) 中定义的关系 $cal(R)$ 上的一个
Sigma 协议。此外，该协议提供知识健全性，且是特殊 HVZK 的。

]
我们还可以进一步泛化这个通用线性协议，方法是允许式 (19.13)
中的各个方程定义在不同的群上。唯一的要求是所有群都有相同的素阶
$q$。这种更通用的线性协议的典型出现场景是有两类方程，其中一类定义在密码学所感兴趣的群
$bb(G)$ 上，群的阶为素数 $q$；另一类定义在 $bb(Z)_q$ 上，其形式为
$kappa_i = sum_(j = 1)^n lambda_(i j) x_j$，其中 $kappa_i$ 和
$lambda_(i j)$ 是 $bb(Z)_q$ 中的元素。

=== 一种用于同态原像的 Sigma 协议

到目前为止我们介绍的所有 Sigma
协议，包括通用线性协议，都可以用群同态的语言来更清楚、更简洁地描述。令
$bb(H)_1$ 和 $bb(H)_2$
是两个阶已知的有限阿贝尔群，$psi : bb(H)_1 arrow.r bb(H)_2$
是一个群同态。我们将群 $bb(H)_1$ 中的运算表示为加法形式，将群 $bb(H)_2$
中的运算表示为乘法形式。

#fig("fig:19-9")[
用于同态原像的 Sigma 协议
]
令 $u in bb(H)_2$。图 19.9 展示了一个 Sigma
协议，它允许证明者说服验证者它“知道” $u$ 在 $psi$
下的原像。具体地，该协议是关系：
#eqn("19.15")[$ cal(R) := #scale(x: 240%, y: 240%)[{] #scale(x: 180%, y: 180%)[(] alpha \, ( u \, psi ) #scale(x: 180%, y: 180%)[)] in bb(H)_1 times ( bb(H)_1 times cal(F) ) : psi ( alpha ) = u #scale(x: 240%, y: 240%)[}] $]
上的一个 Sigma 协议。其中 $alpha in bb(H)_1$ 是 $u in bb(H)_2$ 在 $psi$
下的原像。图 19.9 中的证明者持有见证 $alpha in bb(H)_1$，验证者持有像
$u in bb(H)_2$，双方共有 $( bb(H)_1 \, bb(H)_2 \, psi )$。挑战空间
$cal(C)$ 为 ${ 0 \, 1 \, dots.h \, N - 1 } subset.eq bb(Z)$，其中 $N$
为特定整数。

下面让我们看看这个协议是如何包含到目前为止所有的 Sigma 协议实例的。令
$bb(G)$ 是一个素阶 $q$ 的群，且有生成元 $g \, h \, u in bb(G)$：

- Okamoto 协议对应着 $bb(H)_1 := bb(Z)_q^2$，$bb(H)_2 := bb(G)$ 且
  $psi_1 ( x \, y ) := g^x h^y$ 的特殊情况。

- Chaum-Pedersen 协议对应着
  $ bb(H)_1 := bb(Z)_q \, quad bb(H)_2 := bb(G)^2 \, quad psi_2 ( x ) := ( g^x \, u^x ) $
  的特殊情况。我们甚至可以令 $bb(H)_2 = bb(G)_1 times bb(G)_2$，其中
  $g in bb(G)_1$，$u in bb(G)_2$，并且
  $| bb(G)_1 | = | bb(G)_2 |$。那么对于一个给定的
  $( v \, w ) in bb(G)_1 times bb(G)_2$，提供$( v \, w )$ 在 $psi_2$
  上的一个原像与计算群 $bb(G)_1$ 和 $bb(G)_2$ 上的离散对数问题
  $sans(D l o g)_g ( v ) = sans(D l o g)_u ( w )$ 等价。

- 图 19.8 中的通用线性协议对应着
  $ bb(H)_1 := ( bb(Z)_q )^n \, quad bb(H)_2 := bb(G)^m \, quad psi_3 ( x_1 \, dots.h \, x_n ) := (thin product_(j = 1)^n g_(1 j)^(x_j) \, thin dots.h \, thin product_(j = 1)^n g_(m j)^(x_j)) $
  的特殊情况。其中，对于所有的$i = 1 \, dots.h \, m$和$j = 1 \, dots.h \, n$，都有$g_(i j) in bb(G)$。

我们可以很容易地验证 $psi_1 \, psi_2 \, psi_3$
的映射都是群同态的。通过在图 19.9
中的协议使用这些同态映射，我们可以得到本节中介绍的所有 Sigma 协议实例。

#thm("19.12")[
图 19.9 中的协议是式 (19.15) 中定义的关系 $cal(R)$ 上的一个 Sigma
协议。此外，该协议是特殊 HVZK 的，而且只要
$| bb(H)_1 | times | bb(H)_2 |$ 的最小素因子至少是
$| cal(C) |$，该协议就提供知识健全性。

]
定理 19.12 的证明完全模仿了 Schnorr 协议相应定理的证明。对
$| bb(H)_1 | times | bb(H)_2 |$
的最小素因子的下限要求，是为了确保见证提取器可以从两个接受对话
$( u_(upright(t)) \, c \, alpha_(upright(z)) )$ 和
$( u_(upright(t)) \, c' \, alpha'_(upright(z)) )$ 中获得一个映射 $psi$
的原像。就如同在 Schnorr
协议中的见证提取器中那样，我们可以得到$psi ( Delta alpha ) = u^(Delta c)$，其中$Delta alpha := ( alpha_z - alpha'_z ) in bb(H)_1$，$Delta c = ( c - c' ) in bb(Z)$。限制
$| bb(H)_1 |$ 和 $| bb(H)_2 |$ 素因子的下界是为了确保(1)我们可以在
$bb(H)_1$ 中用 $Delta c$ 除以
$Delta alpha$，并且(2)我们可以在等式两边同时升幂
$( ( Delta c )^(- 1) #h(0em) mod med | bb(H)_2 | ) in bb(Z)$，以求得等式右项的
$Delta c$
次方根。然后，我们就可以得到$psi ( Delta alpha \/ Delta c ) = u$，因此
$Delta alpha \/ Delta c in bb(H)_1$ 就是 $u in bb(H)_2$ 在映射 $psi$
下的原像。

=== 一种用于 RSA 的 Sigma 协议

为了避免读者认为 Sigma
协议只适用于与离散对数有关的问题，我们下面介绍一个与 RSA 有关的协议。

令 $( n \, e )$ 是一个 RSA 公钥，$e$ 是一个素数。我们将 $( n \, e )$
视为一个系统参数。Guillou-Quisquater (GQ)
协议允许证明者说服持怀疑态度的验证者，它“知道” $y in bb(Z)_n^(*)$
的一个 $e$ 次方根，而不透露任何其他信息。更确切地说，GQ 协议是关系：
#eqn("19.16")[$ cal(R) = #scale(x: 240%, y: 240%)[{] ( x \, y ) in bb(Z)_n^(*) times bb(Z)_n^(*) : x^e = y #scale(x: 240%, y: 240%)[}] $]
上的一个 Sigma 协议。陈述 $y in bb(Z)_n^(*)$ 的见证是
$x in bb(Z)_n^(*)$，满足 $x^e = y$。由于 $( n \, e )$ 是一个 RSA
公钥，因此由 $x in bb(Z)_n^(*)$ 到 $y = x^e in bb(Z)_n^(*)$
的映射是一个双射。因此每个陈述都对应着唯一的见证。

#fig("fig:19-10")[
Guillou-Quisquater 协议
]
图 19.10 展示了 GQ 协议 $( P \, V )$ 的工作流程。其挑战空间 $cal(C)$
是 ${ 0 \, dots.h \, e - 1 }$ 的一个子集。需要注意的是，当 $e$
很小时，挑战空间也很小。如果需要，我们可以用练习 19.5
中介绍的方法将其扩大。然而在使用该协议时，我们通常会将 $e$
设定为一个大素数来确保挑战空间是足够大的。

图 19.10 中的 GQ 协议也是图 19.9 中展示的用于同态原像的 Sigma
协议的一个特例。此时群同态是
$psi : bb(Z)_n^(*) arrow.r bb(Z)_n^(*)$，定义为
$psi ( x ) = x^e$。然而，我们无法像定理 19.12 那样证明 GO
协议提供知识健全性，因为群 $bb(Z)_n^(*)$
的阶是未知的。相反地，我们必须对这些属性进行单独证明。我们有下面的定理。

#thm("19.14")[
GQ协议是式 (19.16)
中定义的关系$cal(R)$上的一个Sigma协议。此外，它提供知识健全性，并且是特殊HVZK的。

]
#proof[
$y$ 的一个接受对话形如
$( x_(upright(t)) \, c \, x_(upright(z)) )$，其中
$x_(upright(z))^e = y_(upright(t)) dot.op y^c$。读者很容易验证基本的正确性要求，即一个诚实证明者和一个诚实验证者之间的交互总是会产生一个接受对话。

#emph[知识健全性.] 下面我们将证明 GQ
协议具备知识健全性。假设我们有两个陈述 $y$ 的接受对话
$( x_(upright(t)) \, c \, x_(upright(z)) )$ 和
$( x_(upright(t)) \, c' \, x'_(upright(z)) )$，其中
$c eq.not c'$。我们必须证明能够有效计算出 $y$ 的 $e$ 次方根。观察到：
$ x_(upright(z))^e = y_(upright(t)) dot.op y^c \, quad ( x'_(upright(z)) )^e = y_(upright(t)) dot.op y^(c') $
将第一个方程除以第二个方程，可以得到： $ ( Delta x )^e = y^(Delta c) $
其中：$Delta x := x_(upright(z)) \/ x'_(upright(z))$，$Delta c := c - c'$。由于
$c eq.not c'$，且 $c$ 和 $c'$ 都属于区间
${ 0 \, dots.h \, e - 1 }$，因此有 $0 < | Delta c | < e$，所以
$e divides.not Delta c$。此外由于 $e$ 是素数，所以
$gcd ( e \, Delta c ) = 1$。因此当给定
$e$，$f := Delta c$，$w := Delta x$ 时，我们可以利用定理 10.6 求得 $y$
的 $e$ 次方根。

读者应该注意到，这里给出的从两个接受对话中计算 RSA 逆变换的技术与定理
10.7 的证明中使用的方法基本相同。事实上，这两个接受对话制造了哈希函数
$H_(upright(r s a)) ( a \, b ) = a^e y^b$ 上的一次碰撞
$( ( x_(upright(z)) \, - c #h(0em) mod med e ) \, ( x'_(upright(z)) \, - c' #h(0em) mod med e ) )$。

#emph[特殊 HVZK.] 最后，我们通过给出一个模拟器来证明 GQ 协议是特殊 HVZK
的。对于输入 $y in bb(Z)_n^(*)$ 和 $c in cal(C)$，模拟器计算：
$ x_(upright(z)) arrow.l^(upright(R)) bb(Z)_n^(*) \, quad y_(upright(t)) arrow.l x_(upright(z))^e \/ y^c $
并输出
$( y_(upright(t)) \, x_(upright(z)) )$。注意到在真实的对话中，$c$ 和
$x_(upright(z))$ 是相互独立的，$c$ 在 $cal(C)$ 上均匀分布，$x_z$ 在
$bb(Z)_n^(*)$ 上均匀分布。此外，如果给定 $c$ 和 $x_z$，$y_t$
的值由方程$x_(upright(z))^e = y_(upright(t)) dot.op y^c$唯一决定。而这显然与模拟器的输出分布是一致的。

]
== 基于Sigma协议的身份识别和签名

通过模仿 Schnorr 构造，我们很容易将任何 Sigma
协议转换成相应的识别方案和签名方案。

假设我们有一个关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的 Sigma
协议 $( P \, V )$。除了算法 $P$ 和 $V$ 之外，我们还需要一个 $cal(R)$
#strong[上的密钥生成算法]。它是一个概率算法 $G$，生成一个公私钥对
$( p k \, s k )$，其中
$p k = y$，$s k = ( x \, y )$，$( x \, y ) in cal(R)$。

为了得到安全的识别和签名方案，我们需要以下的“单向性”特征：给定 $G$
输出的公钥 $p k = y in cal(Y)$，应该很难计算出一个 $hat(x) in cal(X)$
满足
$( hat(x) \, y ) in cal(R)$。我们用下面的攻击游戏来更加精准地描述这个概念。

#game("19.2", title: "单向密钥生成")[
令 $G$ 是 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个密钥生成算法。对于一个给定对手
$cal(A)$，攻击游戏按如下方式运行：

- 挑战者运行 $( p k \, s k ) arrow.l^(upright(R)) G ( )$，并将
  $p k = y$ 发送给 $cal(A)$；

- $cal(A)$ 输出 $hat(x) in cal(X)$。

如果 $( hat(x) \, y ) in cal(R)$，我们就称对手赢得了攻击游戏。我们将
$cal(A)$ 相对于 $bb(G)$ 的优势定义为
$upright(O W sans(a d v)) [ cal(A) \, bb(G) ]$，其值为 $cal(A)$
赢得游戏的概率。

]
#defn("19.6")[
如果对于所有有效对手
$cal(A)$，$upright(O W sans(a d v)) [ cal(A) \, bb(G) ]$
的值都是可忽略不计的，我们就称密钥生成算法 $G$ 是#strong[单向的]。

]
#exm("19.4")[
对于例 19.1 介绍的 Schnorr的Sigma 协议，最自然的密钥生成算法是计算
$alpha arrow.l^(upright(R)) bb(Z)_q$ 和
$u arrow.l g^alpha in bb(G)$，并输出 $p k := u$ 和
$s k := ( alpha \, u )$。在离散对数假设下，这种密钥生成算法显然是单向的。

]
#exm("19.5")[
考虑 19.5.5 小节介绍的 GQ 协议，其中 RSA 公钥 $( n \, e )$
被视为一个系统参数。最自然的密钥生成算法是计算
$x arrow.l^(upright(R)) bb(Z)_n^(*)$ 和
$y arrow.l x^e in bb(Z)_n^(*)$，并输出 $p k := y$ 和
$s k := ( x \, y )$。在 RSA
假设下，这种密钥生成算法显然也是单向的（见定理10.5）。

]
一个含有密钥生成算法 $G$ 的 Sigma 协议 $( P \, V )$
能够提供一个身份识别方案
$( G \, P \, V )$。接下来的两个定理将证明它对窃听攻击是安全的。

#thm("19.14")[
令 $( P \, V )$ 是一个具有大挑战空间的有效关系 $cal(R)$ 上的 Sigma
协议。令 $G$ 是$cal(R)$ 的一个密钥生成算法。如果 $( P \, V )$
提供知识健全性，并且 $G$ 是单向的，那么身份识别方案
$cal(I) := ( G \, P \, V )$ 对于直接攻击是安全的。

特别地，假设 $cal(A)$ 是一个有效冒充对手，它通过攻击游戏 18.1
中的直接攻击来攻击 $cal(I)$，其优势为
$epsilon.alt := upright(I D 1 sans("adv")) [ cal(A) , cal(I) ]$。则必然存在一个有效对手
$cal(B)$如攻击游戏 19.2 那样攻击 $G$，其运行时间大约是 $cal(A)$
的两倍，其优势
$epsilon.alt' := upright(O W sans(a d v)) [ cal(A) \, bb(G) ]$，那么：

#eqn("19.17")[$ epsilon.alt' gt.eq epsilon.alt^2 - epsilon.alt / N $]
其中 $N$ 是挑战空间的大小，这意味着：

#eqn("19.18")[$ epsilon.alt lt.eq 1 / N + sqrt(epsilon.alt') $]
]
#proof[
我们可以模仿定理 19.1 的证明。利用冒充对手
$cal(A)$，我们可以使用下述方法建立一个打破 $G$ 的单向性的对手
$cal(B)$。对手 $cal(B)$ 从其挑战者那里得到一个公钥
$p k = y$，而我们的目标是让 $cal(B)$ 在 $cal(A)$ 的帮助下计算出一个满足
$( hat(x) \, y ) in cal(R)$的$hat(x)$。$cal(B)$
的行为可以分为两个阶段。

在第一阶段，$cal(B)$ 扮演 $cal(A)$ 的挑战者的角色，给 $cal(A)$ 提供值
$p k = y$ 作为验证公钥。使用与定理 19.1 的证明中相同的回溯方法，对手
$cal(B)$ 可以以至少 $epsilon.alt^2 - epsilon.alt \/ N$ 的概率获得 $y$
的两个接受对话 $( t \, c \, z )$ 和 $( t \, c' \, z' )$，其中
$c eq.not c'$。更具体地说，$cal(B)$ 等待来自 $cal(A)$ 的承诺 $t$，接着向
$cal(A)$ 发送一个随机挑战 $c$，并等待 $cal(A)$ 的应答
$z$。在此之后，$cal(B)$ 将 $cal(A)$ 的内部状态回溯到它产生 $t$
的那一时刻，然后向 $cal(A)$ 发送另一个随机挑战 $c'$，并等待 $cal(A)$
的应答 $z'$。根据回溯引理（引理19.2），这个过程将以至少
$epsilon.alt^2 - epsilon.alt \/ N$ 的概率产生两个接受对话。

在计算的第二阶段，$cal(B)$
将这两个接受对话送入见证提取器（由知识健全性保证存在），以为 $y$
提取一个见证 $hat(x)$。

这样我们就证明了式 (19.17)，而式 (19.18)可以通过与定理 19.1
相同的方式得到。

]
定理 19.3 显然适用于从特殊 HVZK 的 Sigma 协议衍生出来的身份识别协议：

#thm("19.15")[
令 $( P \, V )$ 是一个有效关系 $cal(R)$ 上的 Sigma 协议。令 $G$
$cal(R)$ 的一个密钥生成算法。如果一个身份识别协议
$cal(I) = ( G \, P \, V )$
对于直接攻击是安全的，且$( P \, V )$是特殊 HVZK 的，那么 $cal(I)$
对于窃听攻击也是安全的。

特别地，对于每一个通过攻击游戏 18.2 中的窃听攻击来攻击 $cal(I)$
的冒充对手 $cal(A)$，必然存在一个通过攻击游戏 18.1 中的直接攻击来攻击
$cal(I)$ 的对手 $cal(B)$，其中 $cal(B)$ 是 $cal(A)$
的一个基本包装器，使得：

$ upright(I D 2 sans(a d v)) [ cal(A) \, cal(I) ] = upright(I D 1 sans(a d v)) [ cal(B) \, cal(I) ] $

]
#exm("19.6")[
如果我们用例 19.5 中的密钥生成算法 $G$ 来增强 GQ 协议
$( P \, V )$，我们就能够得到识别方案
$cal(I)_(upright(G Q)) = ( G \, P \, V )$，只要挑战空间足够大，该识别方案在
RSA 假设下对窃听攻击就是安全的。

]
=== 用于签名的 Fiat-Shamir 启发式算法

使用 19.2 节中介绍的技术，我们就可以将 Sigma
协议转换为签名方案。这个普适的技术最早由 Fiat 和 Shamir
提出，它包含如下几个部分：

- 一个关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的 Sigma 协议
  $( P \, V )$。我们假设对话形如 $( t \, c \, z )$，其中
  $t in cal(T)$，$c in cal(C)$，$z in cal(Z)$；

- 一个关系 $cal(R)$ 的密钥生成算法 $G$；

- 一个哈希函数
  $H : cal(M) times cal(T) arrow.r cal(C)$，它被建模为一个随机预言机。集合
  $cal(M)$ 也同样是签名方案的消息空间。

由 $G$ 和 $( P \, V )$ 派生出的#strong[Fiat-Shamir
签名方案]的工作原理如下：

- 密钥生成算法为 $G$，所以公钥形如 $p k = y$,
  其中$y in cal(Y)$，私钥形如 $s k = ( x \, y ) in cal(R)$。

- 使用私钥 $s k = ( x \, y )$ 对消息 $m in cal(M)$
  进行签名，签名算法运行如下：

  - 运行验证者 $P ( x \, y )$ 并获得一个承诺 $t in cal(T)$；

  - 计算挑战 $c arrow.l H ( m \, t )$；

  - 最后，将 $c$ 发送给证明者并得到一个应答 $z$，然后输出签名
    $sigma := ( t \, z ) in cal(T) times cal(Z)$。

- 为了使用公钥 $p k = y$ 验证对消息 $m in cal(M)$ 的签名
  $sigma = ( t \, z ) in cal(T) times cal(Z)$，验证算法计算
  $c arrow.l H ( m \, t )$，并检查 $( t \, c \, z )$ 是否是 $y$
  的接受对话。

正如我们对 Schnorr 协议所做的那样，我们下面会证明如果对应的识别方案
$( G \, P \, V )$ 对窃听攻击是安全的，那么 Fiat-Shamir
签名方案在随机预言机模型下是安全的。然而，我们还需要一个技术上的假设，基本上所有我们感兴趣的
Sigma 协议都满足这个假设。

#defn("19.7", title: "不可预测承诺")[
令 $( P \, V )$ 是关系 $cal(R) subset.eq cal(X) times cal(Y)$ 上的
Sigma 协议，并假定所有对话 $( t \, c \, z )$ 都位于
$cal(T) times cal(C) times cal(Z)$ 中。如果对于任意 $( x \, y )$ 和
$hat(t) in cal(T)$，$P ( x \, y )$ 和 $V ( y )$ 之间的交互会以最多
$delta$ 的概率产生一个对话 $( t \, c \, z )$ 满足 $t = hat(t)$，则称
$( P \, V )$ 有 #strong[$delta$-不可预测承诺 ($delta$-unpredictable
commitments)]。如果 $( P \, V )$ 有 $delta$-不可预测承诺，且 $delta$
的值不可忽略不计，我们就称 $( P \, V )$ 有不可预测承诺。

]
#thm("19.16")[
如果 $H$ 被建模为一个随机预言机，身份识别方案
$cal(I) = ( G \, P \, V )$ 对窃听攻击是安全的，并且 $( P \, V )$
有不可预测承诺，那么从 $G$ 和 $( P \, V )$ 派生出的 Fiat-Shamir
签名方案 $cal(S)$ 是安全的。

特别地，令 $cal(A)$ 是一个像在攻击游戏 13.1 的随机预言机版本中一样的攻击
$cal(S)$ 的对手。此外，假设 $cal(A)$ 最多可以发起 $Q_(upright(s))$
次签名查询和 $Q_(upright(r o))$ 次随机预言机查询，并且 $( P \, V )$ 有
$delta$-不可预测承诺。那么必然存在一个 $( Q_(upright(r o)) + 1 )$
次重复冒充攻击对手 $cal(B)$，它能够通过攻击游戏 19.1 中的窃听攻击来攻击
$cal(I)$，其中 $cal(B)$ 是 $cal(A)$ 的一个基本包装器，使得：

$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S) ] lt.eq Q_(upright(s)) ( Q_(upright(s)) + Q_(upright(r o)) + 1 ) delta + upright(r I D 2 sans(a d v)) [ cal(B) \, cal(I) \, Q_(upright(r o)) + 1 ] $

]
这个定理的证明与定理 19.7 的证明几乎相同，读者可以尝试自己证明该定理。

把以上结论结合起来，假设我们从一个 Sigma 协议 $( P \, V )$
开始，该协议是特殊 HVZK 的，并且它能提供知识健全性。此外，假设
$( P \, V )$ 有不可预测承诺和一个大的挑战空间。那么，如果我们把
$( P \, V )$ 和一个单向密钥生成算法 $G$ 结合起来，就可以利用
Fiat-Shamir 签名构造法基于一个随机预言机 $H$
构建一个安全的签名方案。事实上，Schnorr 签名方案就是这个结构的一个特例。

就像我们对 Schnorr 签名所做的那样，我们也可以使用引理 19.6 将问题从 $r$
次重复冒充归约到 $1$ 次冒充。但是更严格的归约也是有可能的，事实上引理
19.8 的证明在这里也是成立的，基本上不需要更改太多内容：

#lem("19.17")[
令 $( P \, V )$ 是一个关系 $cal(R) subset.eq cal(X) times cal(Y)$
上的特殊 HVZK 的 Sigma 协议，$G$ 是 $cal(R)$
上的一个密钥生成算法，考虑由此产生的身份识别协议
$cal(I) = ( G \, P \, V )$。假设 $cal(A)$ 是一个如攻击游戏 19.1
中那样的针对 $cal(I)$ 的有效的 $r$ 次重复冒充窃听攻击对手，其优势为
$epsilon.alt := upright(r I D 2 sans(a d v)) [ cal(A) \, cal(I) \, r ]$。那么必然存在一个如攻击游戏
19.2 中那样的针对 $G$ 的有效对手 $cal(B)$，其运行时间大约是 $cal(A)$
的两倍，其优势为
$epsilon.alt := upright(O W sans(a d v)) [ cal(B) \, G ]$，使得：
$ epsilon.alt' gt.eq epsilon.alt^2 / r - epsilon.alt / N $ 其中 $N$
是挑战空间的大小，这意味着：
#eqn("19.20")[$ epsilon.alt lt.eq r / N + sqrt(r epsilon.alt') $]
]
利用这一点，在 $( P \, V )$ 是特殊 HVZK
的情况下，我们可以进一步确定定理 19.16 中给出的安全上界：

#emph[假设 $cal(A)$ 是一个如攻击游戏 13.1 的随机预言机版本那样攻击
$cal(S)$ 的有效对手。此外，假设 $cal(A)$ 最多发起 $Q_(upright(s))$
次签名查询和 $Q_(upright(r o))$
次随机预言机查询。那么必然存在一个如攻击游戏 19.2 中那样的针对 $G$
的有效对手 $cal(B)$，其运行时间大约是 $cal(A)$ 的两倍，使得：]

$ upright(S I G^(r o) sans(a d v)) [ cal(A) \, cal(S) ] lt.eq Q_(upright(s)) ( Q_(upright(s)) + Q_(upright(r o)) + 1 ) delta + frac(Q_(upright(r o)) + 1, N) + sqrt(( Q_(upright(r o)) + 1 ) dot.op upright(O W sans(a d v)) [ cal(B) \, G ]) $

#emph[其中 $N$ 是挑战空间的大小。]

==== GQ 签名方案

将上面介绍的 Fiat-Shamir 签名构造应用于 GQ 协议（见 19.5.5
小节），我们就可以构造出一个基于 RSA 的新签名方案。该方案利用 RSA 公钥
$( n \, e )$ 作为系统参数，其中的指数 $e$
是一个大素数。如果有需要的话，该系统参数可以被许多用户共享。我们需要一个哈希函数
$H : cal(M) times cal(T) arrow.r cal(C)$，其中 $cal(T)$ 是由
$bb(Z)_n^(*)$ 中的所有元素编码后组成的集合，$cal(M)$
是签名方案的消息空间，$cal(C)$ 是 ${ 0 \, dots.h \, e - 1 }$
的一个子集。GQ 签名方案 $cal(S)_(upright(G Q)) = ( G \, S \, V )$
的组成部分如下：

- 密钥生成算法 $G$ 计算：
  $ x arrow.l^(upright(R)) bb(Z)_n^(*) \, quad y arrow.l x^e $ 公钥为
  $p k := y$，私钥为 $s k := x$。

- 为了使用私钥 $s k = x$ 对消息 $m in cal(M)$
  签名，签名算法$S ( s k \, m )$计算：
  $ x_(upright(t)) arrow.l^(upright(R)) bb(Z)_n^(*) \, quad y_(upright(t)) arrow.l x_(upright(t))^e \, quad c arrow.l H ( m \, y_(upright(t)) ) \, quad x_(upright(z)) arrow.l x_(upright(t)) dot.op x^c $
  输出签名 $sigma := ( y_(upright(t)) \, x_(upright(z)) )$。

- 为了使用公钥 $p k = y$ 验证对消息 $m in cal(M)$ 的签名
  $sigma = ( y_(upright(t)) \, x_(upright(z)) )$，签名验证算法 $V$
  计算
  $c := H ( m \, y_t )$，当$x_(upright(z))^e = y_(upright(t)) dot.op y^c$时输出$sans(a c c e p t)$，否则输出$sans(r e j e c t)$。

正如我们在例 19.6 中看到的那样，在 RSA 假设下，只要挑战空间足够大，GQ
识别方案对窃听攻击就是安全的。另外，可以观察到 GQ 协议有
$1 \/ phi.alt ( n )$-不可预测承诺。由定理 19.16 可知，在 RSA
假设下，相应的签名方案在随机预言机模型下是安全的。

GQ 签名相比 RSA 签名（如
$cal(S)_(upright(R S A - F D H))$）的优势在于，它的签名算法要快得多。使用
$cal(S)_(upright(R S A - F D H))$ 签名需要进行一个大指数运算，而 GQ
签名虽然需要进行 $e$ 和 $c$ 这两个指数运算，但这两个指数都只有 $128$
位。当签名者是一个计算力孱弱的设备时，快速签名的能力是很重要的，比如使用芯片的信用卡在每笔交易中签名的场景。

#note[
#strong[一个优化.]

GQ 签名方案可以用和 Schnorr
签名方案相同的方式进行优化。在之前，我们定义的对消息 $m$
的签名是一个数对 $( y_(upright(t)) \, x_(upright(z)) )$，它满足：
$ x_(upright(z))^e = y_(upright(t)) dot.op y^c $ 其中
$c := H ( m \, y_(upright(t)) )$。为了进一步优化该签名方案，我们可以将签名定义为数对
$( c \, x_(upright(z)) )$，它满足：
$ c = H ( m \, y_(upright(t)) ) $ 其中
$y_(upright(t)) := x_(upright(z))^e \/ y^c$。此外，我们可以在公钥中存储
$y^(- 1)$ 而不是 $y$，这能够进一步将加快验证速度。

事实证明，这种优化也可以应用于Fiat-Shamir签名构造的大多数实例，参见练习
19.17。

]
== Sigma协议的组合：AND和OR证明

在本节中，我们将展示如何将 Sigma 协议组合起来构成新的 Sigma 协议。在 AND
证明结构中，证明者可以说服验证者它“知道”一对陈述的见证。在 OR
证明结构中，证明者可以说服验证者它“知道”两个陈述中其中一个的见证。

=== AND 证明构造

假设我们有一个 $cal(R)_0 subset.eq cal(X)_0 times cal(Y)_0$ 上的 Sigma
协议 $( P_0 \, V_0 )$ 和一个
$cal(R)_1 subset.eq cal(X)_1 times cal(Y)_1$ 上的 Sigma 协议
$( P_1 \, V_1 )$。此外，我们假设这两个 Sigma 协议都使用相同的挑战空间
$cal(C)$。我们可以把它们组合起来构造一个关系：
#eqn("19.22")[$ cal(R)_(upright(A N D)) = #scale(x: 240%, y: 240%)[{] (] ( x_0 \, x_1 ) \, ( y_0 \, y_1 ) )] in (cal(X)_0 times cal(X)_1) times (cal(Y)_0 times cal(Y)_1) : #h(0em) ( x_0 \, y_0 ) in cal(R)_0 \, #h(0em) ( x_1 \, y_1 ) in cal(R)_1 #scale(x: 240%, y: 240%)[}] $]
上的 Sigma 协议。换句话说，给定一对陈述 $y_0 in cal(Y)_0$ 和
$y_1 in cal(Y)_1$，这个 #strong[AND
协议]允许证明者说服持怀疑态度的验证者，它同时“知道” $y_0$
的一个见证#emph[和] $y_1$ 的一个见证。该协议 $( P \, V )$
运行如下，其中验证者 $P$ 由
$( ( x_0 \, x_1 ) \, ( y_0 \, y_1 ) ) in cal(R)_(upright(A N D))$
初始化，验证者 $V$ 由 $( y_0 \, y_1 ) in cal(Y)_0 times cal(Y)_1$
初始化：

+ $P$ 运行 $P_0 ( x_0 \, y_0 )$ 得到一个承诺 $t_0$，运行
  $P_1 ( x_1 \, y_1 )$ 得到一个承诺 $t_1$，并将承诺对
  $( t_0 \, t_1 )$发送给 $V$；

+ $V$ 选取 $c arrow.l^(upright(R)) cal(C)$，并将挑战 $c$ 发送给 $P$；

+ $P$ 将挑战 $c$ 投入 $P_0 ( x_0 \, y_0 )$ 和
  $P_1 ( x_1 \, y_1 )$，得到应答 $z_0$ 和 $z_1$，并将应答对
  $( z_0 \, z_1 )$ 发送给 $V$；

+ $V$ 检查 $( t_0 \, c \, z_0 )$ 是否是 $y_0$
  的一个接受对话，$( t_1 \, c \, z_1 )$ 是否是 $y_1$ 的一个接受对话。

#thm("19.20")[
AND 协议 $( P \, V )$ 是式 (19.22)
中定义的关系$cal(R)_(upright(A N D))$上的 Sigma 协议。若
$( P_0 \, V_0 )$ 和 $( P_1 \, V_1 )$ 提供知识健全性，则
$( P \, V )$ 亦然。若 $( P_0 \, V_0 )$ 和 $( P_1 \, V_1 )$
都是特殊 HVZK 的，则 $( P \, V )$ 亦然。

]
#proof[
正确性显然成立。

对于知识健全性，如果 $( P_0 \, V_0 )$ 有提取器
$E x t_0$，$( P_1 \, V_1 )$ 有提取器 $E x t_1$，那么 $( P \, V )$
的提取器是：
$ E x t #scale(x: 180%, y: 180%)[(] & ( y_0 \, y_1 ) \, ( ( t_0 \, t_1 ) \, c \, ( z_0 \, z_1 ) ) \, #h(0em) #h(0em) ( ( t_0 \, t_1 ) \, c' \, ( z'_0 \, z'_1 ) ) #scale(x: 180%, y: 180%)[)] :=\
 & #scale(x: 180%, y: 180%)[(] E x t_0 ( y_0 \, ( t_0 \, c \, z_0 ) \, ( t_0 \, c' \, z'_0 ) ) \, #h(0em) #h(0em) E x t_1 ( y_1 \, ( t_1 \, c \, z_1 ) \, ( t_1 \, c' \, z'_1 ) ) #scale(x: 180%, y: 180%)[)] $

对于特殊 HVZK，如果 $( P_0 \, V_0 )$ 有模拟器
$S i m_0$，$( P_1 \, V_1 )$ 有模拟器 $S i m_1$，那么 $( P \, V )$
的模拟器是：
$ S i m (] ( y_0 \, y_1 ) \, thin c )] := (] ( t_0 \, t_1 ) \, ( z_0 \, z_1 ) )] $
其中：
$ ( t_0 \, z_0 ) arrow.l^(upright(R)) S i m_0 ( y_0 \, c ) \, quad ( t_1 \, z_1 ) arrow.l^(upright(R)) S i m_1 ( y_1 \, c ) $

读者可以自己填补证明的细节部分。我们必须指出，在构建模拟器 $S i m$
的过程中，我们利用了这样一个事实，即在特殊 HVZK
的定义中，挑战是对模拟器的输入，我们可以将其交给 $S i m_0$ 和 $S i m_1$
两方。

]
=== OR 证明构造

假设我们有一个 $cal(R)_0 subset.eq cal(X)_0 times cal(Y)_0$ 上的 Sigma
协议 $( P_0 \, V_0 )$ 和一个
$cal(R)_1 subset.eq cal(X)_1 times cal(Y)_1$ 上的 Sigma 协议
$( P_1 \, V_1 )$。我们还要附加几个假设：

- 这两个 Sigma 协议都使用相同的挑战空间 $cal(C)$，形如
  $cal(C) = { 0 \, 1 }^n$。(注意，在我们看到的挑战是数字的例子中，我们总是可以将比特串编码为二进制符号的数字。)

- 这两个 Sigma 协议都是特殊 HVZK 的，它们分别有模拟器 $S i m_0$ 和
  $S i m_1$。

我们可以把它们组合起来构造一个关系：
#eqn("19.23")[$ cal(R)_(upright(O R)) = #scale(x: 240%, y: 240%)[{] (] ( b \, x ) \, ( y_0 \, y_1 ) )] in (] { 0 \, 1 } times ( cal(X)_0 union cal(X)_1 ) )] times (] cal(Y)_0 times cal(Y)_1 )] : #h(0em) ( x \, y_b ) in cal(R)_b #scale(x: 240%, y: 240%)[}] $]
上的 Sigma 协议。换句话说，给定一对陈述 $y_0 in cal(Y)_0$ 和
$y_1 in cal(Y)_1$，这个 #strong[OR
协议]允许证明者说服持怀疑态度的验证者，它“知道” $y_0$ 的一个见证或
$y_1$
的一个见证，除此之外不会再透露任何其他信息。更具体地，该协议不会透露证明者所拥有的到底是
$y_0$ 的还是 $y_1$ 的见证。

协议 $( P \, V )$ 运行如下，其中验证者 $P$ 由
$( ( b \, x ) \, ( y_0 \, y_1 ) ) in cal(R)_(upright(O R))$
初始化，验证者 $V$ 由 $( y_0 \, y_1 ) in cal(Y)_0 times cal(Y)_1$
初始化，且 $d := 1 - b$：

+ $P$ 选取 $c_d arrow.l^(upright(R)) cal(C)$ 并计算
  $( t_d \, z_d ) arrow.l^(upright(R)) S i m_d ( y_d \, c_d )$ \
  $P$ 运行 $P_b ( x \, y_b )$ 得到一个承诺 $t_b$，并将承诺对
  $( t_0 \, t_1 )$ 发送给 $V$；

+ $V$ 选取 $c arrow.l^(upright(R)) cal(C)$，并将挑战 $c$ 发送给 $P$；

+ $P$ 计算 $c_b arrow.l c xor c_d$ \
  $P$ 将挑战 $c_b$ 转发给 $P_b ( x \, y_b )$，得到一个响应 $z_b$，并将
  $( c_0 \, z_0 \, z_1 )$ 发送给 $V$；

+ $V$ 计算 $c_1 arrow.l c xor c_0$，并检查 $( t_0 \, c_0 \, z_0 )$
  是否是 $y_0$ 的接受对话，以及 $( t_1 \, c_1 \, z_1 )$ 是否是 $y_1$
  的接受对话。

#thm("19.20")[
OR 协议 $( P \, V )$ 是式 (19.23)
中定义的关系$cal(R)_(upright(O R))$上的特殊 HVZK 的 Sigma 协议。若
$( P_0 \, V_0 )$ 和 $( P_1 \, V_1 )$ 提供知识健全性，则
$( P \, V )$ 亦然。

]
#proof[
正确性显然成立。

对于知识健全性，如果 $( P_0 \, V_0 )$ 有提取器
$E x t_0$，$( P_1 \, V_1 )$ 有提取器 $E x t_1$，那么 $( P \, V )$
的提取器 $E x t$ 的输入是 $( y_0 \, y_1 )$ 和一对接受对话：
$ (] ( t_0 \, t_1 ) \, #h(0em) c \, #h(0em) ( c_0 \, z_0 \, z_1 ) )] \, quad (] ( t_0 \, t_1 ) \, #h(0em) c' \, #h(0em) ( c'_0 \, z'_0 \, z'_1 ) )] $
令 $c_1 := c xor c_0$，$c'_1 := c xor c'_0$。一个重要的观察是，如果
$c eq.not c'$，那么 $c_0 eq.not c'_0$ 和 $c_1 eq.not c'_1$
中必有一个成立。因此 $E x t$ 按如下方式运行：

如果 $c_0 eq.not c'_0$ \
则输出
$#scale(x: 180%, y: 180%)[(] 0 \, #h(0em) E x t_0 ( y_0 \, ( t_0 \, c_0 \, z_0 ) \, ( t_0 \, c'_0 \, z'_0 ) ) #scale(x: 180%, y: 180%)[)]$
\
否则输出
$#scale(x: 180%, y: 180%)[(] 1 \, #h(0em) E x t_1 ( y_1 \, ( t_1 \, c_1 \, z_1 ) \, ( t_1 \, c'_1 \, z'_1 ) ) #scale(x: 180%, y: 180%)[)]$

对于特殊 HVZK，$( P \, V )$ 的模拟器是：
$ S i m ( ( y_0 \, y_1 ) \, c ) := ( ( t_0 \, t_1 ) \, ( c_0 \, z_0 \, z_1 ) ) $
其中：

$ c_0 arrow.l^(upright(R)) cal(C) \, quad c_1 arrow.l c xor c_0 \, quad ( t_0 \, z_0 ) arrow.l^(upright(R)) S i m_0 ( y_0 \, c_0 ) \, quad ( t_1 \, z_1 ) arrow.l^(upright(R)) S i m_1 ( y_1 \, c_1 ) $

读者可以自己填补证明的细节部分。我们必须指出，为了确保正确性，我们利用了这样一个事实：对于特殊
HVZK，模拟器总是会输出一个接受对话。

]
== 见证独立性及其应用

我们下面研究 Sigma 协议的一个有用的属性，称为#strong[见证独立性(witness
independence)]。

我们已经知道，一个给定陈述可能有若干个对应的见证。粗略地说，见证独立性意味着，如果一个“作弊”的验证者
$V^(*)$（它不需要遵守协议）与诚实证明者 $P$ 交互，$V^(*)$ 无法知道 $P$
在使用#emph[哪个]见证。特别地，即使 $V^(*)$
非常强大或者非常聪明，以至于它在与 $P$
交互后能够计算出一个见证，这个见证也与 $P$
所使用的见证无关。当然，只有在一个特定陈述对应着一个以上的见证时，这个属性才有意义。

下面，我们首先更精确地定义这个属性。其次我们将表明，特殊 HVZK
能够导出见证独立性。这也许有点令人惊讶，因为 HVZK
是一个关于#emph[诚实]验证者的属性，而见证独立性适用于#emph[所有]的验证者（甚至是没有计算性上界的作弊验证者）。最后，我们会展示如何使用见证独立性来设计能够抵抗主动攻击的身份识别协议。这些识别协议简单而高效，其安全性可以基于离散对数假设或
RSA 假设，并且不依赖随机预言机启发法。

=== 见证独立性的定义

我们用一个攻击游戏来定义见证独立性。

#game("19.3", title: "见证独立性")[
令 $Pi = ( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个 Sigma 协议。对于一个给定对手 $cal(A)$，我们为每个
$( x \, y ) in cal(R)$ 定义一个实验 $( x \, y )$，它按如下方式运行：

- 最初，对手 $cal(A)$ 被赋予一个值 $y$。

- 然后，对手 $cal(A)$ 与证明者 $P ( x \, y )$
  的几个实例进行交互。在这些交互中，挑战者进行证明者的计算，而对手扮演作弊验证者的角色（即它不需要遵循
  $V$
  的协议）。这些交互可能是并行的（特别地，对手可能会发出挑战，这些挑战取决于所有证明者实例到目前为止所输出的承诺和应答）。

- 在游戏结束时，对手 $cal(A)$ 输出某个值
  $s$，它属于一个有限的#strong[输出空间] $cal(S)$（该空间可能取决于
  $cal(A)$）。

对于每个 $( x \, y ) in cal(R)$ 和 $s in cal(S)$，我们定义
$theta_(cal(A) \, Pi) ( x \, y \, s )$ 为 $cal(A)$ 在实验
$( x \, y )$ 中输出 $s$ 的概率。

]
#defn("19.8")[
令 $Pi = ( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$
上的一个 Sigma 协议。如果对于任意对手 $cal(A)$ 和任意满足
$( x \, y ) in cal(R)$ 与 $( x' \, y ) in cal(R)$ 的 $y in cal(Y)$
和 $x \, x' in cal(X)$，以及任意 $cal(A)$ 的输出空间中的 $s$，都有：
$ theta_(cal(A) \, Pi) ( x \, y \, s ) = theta_(cal(A) \, Pi) ( x' \, y \, s ) $
我们就称 $( P \, V )$ 是#strong[见证独立]的。

]
该定义指出，对于任意 $y in cal(Y)$ 和
$s in cal(S)$，$theta_(cal(A) \, Pi) ( x \, y \, s )$ 的值对于所有满足
$( x \, y ) in cal(R)$ 的 $x in cal(X)$
都相同。注意，在这个定义中，$cal(A)$不需要是有效的。我们还可以注意到，在该定义中，如果
Sigma
协议使用了一个系统参数，而这个参数本身可能是随机产生的，我们坚持认为该属性应该对每个可能的系统参数的选择都成立。

这个定义在很强的意义上抓住了一个想法，即对手的行为只取决于陈述，而不取决于证明者所选用的特定见证。

在分析识别方案时，有时可以很方便地应用见证独立性的定义。假设
$( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$ 上的 Sigma
协议，$G$ 是 $cal(R)$ 的一个密钥生成算法。假设我们运行密钥生成算法得到
$p k = y$ 和 $s k = ( x \, y )$，然后用对手 $cal(A)$ 运行攻击游戏 19.3
中的实验 $( x \, y )$。让我们定义随机变量
$sans(X)$，$sans(Y)$，$sans(S)$ 如下：

- $sans(X)$ 代表由 $G$ 生成的见证 $x$；

- $sans(Y)$ 代表由 $G$ 生成的陈述 $y$；

- $sans(S)$ 代表对手的输出 $s in cal(S)$。

#fact("19.20")[
如果 $( P \, V )$ 是见证独立的，那么对于所有的
$( x \, y ) in cal(R)$ 和 $s in cal(S)$，我们都有：
#eqn("19.24")[$ Pr [ sans(X) = x and sans(S) = s thin | thin sans(Y) = y ] = Pr [ sans(X) = x thin | thin sans(Y) = y ] dot.op Pr [ sans(S) = s thin | thin sans(Y) = y ] $]
]
我们把事实 19.20 的证明留给读者，作为一个简单的练习。式 (19.24)
表明，对于任何特定的以 $sans(Y) = y$ 为条件的$y$，随机变量 $sans(X)$ 和
$sans(S)$ 都是独立的。我们可以用许多不同的方式重写式
(19.24)，举例来说，它等价于：
#eqn("19.25")[$ Pr [ sans(X) = x thin | thin sans(S) = s and sans(Y) = y ] = Pr [ sans(X) = x thin | thin sans(Y) = y ] $]
#exm("19.7")[
下面的定理 19.21 将表明，19.7.2 小节介绍的 OR 协议和 19.5.1 小节介绍的
Okamoto 协议都是见证独立的协议。

]
=== 特殊 HVZK 意味着见证独立性

我们下面证明特殊 HVZK 能够导出见证独立性。

#thm("19.21", title: [特殊 HVZK $==>$ 见证独立性])[
如果一个 Sigma 协议是特殊 HVZK 的，那么它必然也是见证独立的。

]
#proof[
令 $( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$ 上的一个
Sigma 协议。假设所有的对话 $( t \, c \, z )$ 都落在
$cal(T) times cal(C) times cal(Z)$ 中。

令 $sans(C o i n s)$ 为一个随机变量，它代表 $P$ 可能做出的随机选择
$c o i n s$。比如在 Schnorr 协议中，$c o i n s$ 就是
$alpha_(upright(t)) in bb(Z)_q$ 的取值，并且 $sans(C o i n s)$ 在
$bb(Z)_q$ 上均匀分布。证明者 $P$ 的逻辑可以完全由某个函数 $gamma$
来描述，该函数将 $( x \, y \, c \, c o i n s )$ 映射到 $( t \, z )$
上，其中
$( x \, y ) in cal(R)$，$( t \, c \, z ) in cal(T) times cal(C) times cal(Z)$。

考虑 $P ( x \, y )$ 和 $V ( y )$ 之间的真实交互产生一个特定对话
$( t \, c \, z )$ 的概率，其值为：
#eqn("19.26")[$ Pr [ gamma ( x \, y \, c \, sans(C o i n s) ) = ( t \, z ) ] thin \/ thin | cal(C) | $]
现在考虑一个由特殊 HVZK 属性保证的模拟器 $S i m$。对于任意
$( x \, y ) in cal(R)$，$c in cal(C)$ 和
$( t \, z ) in cal(T) times cal(Z)$，我们定义
$p ( y \, t \, c \, z )$ 为 $S i m ( y \, c )$ 输出 $( t \, z )$
的概率。在随机挑战上运行模拟器所产生的对话等于特定对话
$( t \, c \, z )$ 的概率为：
#eqn("19.27")[$ p ( y \, t \, c \, z ) thin \/ thin | cal(C) | $] 由于式
(19.26) 和式 (19.27) 中的概率必然相等，我们能够得出结论，对于任意的
$( x \, y ) in cal(R)$ 和
$( t \, c \, z ) in cal(T) times cal(C) times cal(Z)$，都有：
$ Pr [ gamma ( x \, y \, c \, sans(C o i n s) ) = ( t \, z ) ] = p ( y \, t \, c \, z ) $
且该值并不取决于 $x$。虽然细节有点复杂，但这个事实是证明的关键。

现在考虑攻击游戏 19.3 中的实验 $( x \, y )$，假设对手 $cal(A)$
与证明者 $P$ 的 $Q$ 个拷贝交互。我们用函数 $gamma^(*)$
来描述所有这些证明者实例的逻辑，该函数将
$( x \, y \, c^(*) \, c o i n s^(*) )$ 映射到 $( t^(*) \, z^(*) )$
上，其中 $t^(*)$，$c^(*)$，$z^(*)$ 和 $c o i n s^(*)$ 是长度为 $Q$
的向量。此外，如果用 $sans(C o i n s)^(*)$ 表示随机变量
$sans(C o i n s)$ 的 $Q$ 个独立副本组成的向量，那么对于任意
$( x \, y ) in cal(R)$ 和
$( t^(*) \, c^(*) \, z^(*) ) in cal(T)^Q times cal(C)^Q times cal(Z)^Q$，我们都有：
$ Pr [ gamma^(*) ( x \, y \, c^(*) \, sans(C o i n s)^(*) ) = ( t^(*) \, z^(*) ) ] = product_i p ( y \, t^(*) [ i ] \, c^(*) [ i ] \, z^(*) [ i ] ) $
这个概率也是不取决于 $x$ 的。

令 $sans(C o i n s)'$ 为一个随机变量，它代表对手可能做出的随机选择
$c o i n s'$。用函数 $gamma'$ 描述对手的运行逻辑，该函数将
$( y \, t^(*) \, z^(*) \, c o i n s' )$ 映射到 $( c^(*) \, s )$
上，其中
$( t^(*) \, c^(*) \, z^(*) ) in cal(T)^Q times cal(C)^Q times cal(Z)^Q$，$s in cal(S)$
是对手的输出，$c o i n s'$ 表示对手的特定随机选择。

令 $sans(S)_(x \, y)$ 为一个随机变量，它代表对手 $cal(A)$
在攻击游戏中的实验 $( x \, y )$ 中的输出。令 $sans(T)_(x \, y)$
为一个随机变量，它代表可能的交互记录
$t = ( t^(*) \, c^(*) \, z^(*) )$。对于 $s in cal(S)$ 和
$t = ( t^(*) \, c^(*) \, z^(*) )$，定义事件
$bold(Gamma)^(*) ( x \, y \; t )$ 和 $bold(Gamma)' ( y \, s \; t )$
如下：
$ bold(Gamma)^(*) ( x \, y \; t ) : gamma^(*) ( x \, y \, c^(*) \, sans(C o i n s)^(*) ) = ( t^(*) \, z^(*) ) \, quad bold(Gamma)' ( y \, s \; t ) : gamma' ( y \, t^(*) \, z^(*) \, sans(C o i n s)' ) = ( c^(*) \, s ) $
注意，$bold(Gamma)^(*) ( x \, y \; t )$ 和
$bold(Gamma)' ( y \, s \; t )$
是独立事件。另外，正如我们上面所观察到的，概率
$Pr [ bold(Gamma)^(*) ( x \, y \; t ) ]$ 与 $x$ 无关。

对于 $s in cal(S)$，通过对所有可能的交互记录 $t$
进行求和，用全概率公式可以计算出 $Pr [ sans(S)_(x \, y) = s ]$：
$ Pr [ sans(S)_(x \, y) = s ] & = sum_t Pr [ sans(S)_(x \, y) = s and sans(T)_(x \, y) = t ]\
 & = sum_t Pr [ bold(Gamma)^(*) ( x \, y \; t ) and bold(Gamma)' ( y \, s \; t ) ]\
 & = sum_t Pr [ bold(Gamma)^(*) ( x \, y \; t ) ] dot.op Pr [ bold(Gamma)' ( y \, s \; t ) ] upright(" （独立性）") $
在最后一个式子中，我们可以观察到
$Pr [ bold(Gamma)^(*) ( x \, y \; t ) ]$ 和
$Pr [ bold(Gamma)' ( y \, s \; t ) ]$ 都与 $x$
无关，这就证明了定理。

]
=== 主动安全的身份识别协议

我们下面将展示如何使用见证独立性来设计主动安全的识别协议。该构造是相当通用的，其基本构件是一个
Sigma 协议和一个单向密钥生成算法。我们还利用了 19.7.2 小节中介绍的 OR
证明构造。

令 $( P \, V )$ 是 $cal(R) subset.eq cal(X) times cal(Y)$ 上的一个
Sigma 协议。我们假设 $( P \, V )$ 是特殊 HVZK 的，其挑战空间形如
$cal(C) = { 0 \, 1 }^n$。以上假设使得我们可以应用 19.7.2 小节中介绍的 OR
证明构造。在安全分析中，我们还需要假设 $( P \, V )$ 具备知识健全性。

正如我们在 19.6 节中所介绍的，为了使用 $( P \, V )$
构建一个身份识别协议，我们还需要一个关系 $cal(R)$ 上的单向密钥生成算法
$G$。识别方案 $cal(I) := ( G \, P \, V )$
对#emph[窃听]是安全的。然而不需要太多努力，也不需要做任何额外的假设，我们就可以建立一个能够抵抗#emph[主动]攻击的身份识别协议（如
18.6 节的定义）。

首先，我们通过对 $( P_0 \, V_0 ) := ( P \, V )$ 和
$( P_1 \, V_1 ) := ( P \, V )$ 应用 OR 证明构造建立一个新的 Sigma
协议 $( P' \, V' )$。令 $cal(R)' := cal(R)_(upright(O R))$ 为对应于该
OR 构造的关系：$cal(R)'$ 上的陈述形如
$Y = ( y_0 \, y_1 ) in cal(Y)^2$，而 $Y$ 的见证形如
$X = ( b \, x ) in { 0 \, 1 } times cal(X)$，其中
$( x \, y_b ) in cal(R)$。对于一个见证$X = ( b \, x )$，我们称 $b$
这一比特为其#strong[类型 (type)]。

其次，我们为关系 $cal(R)'$ 构造一个新的密钥生成算法
$G'$，它按以下方式运行：

$( y_0 \, ( x_0 \, y_0 ) ) arrow.l^(upright(R)) G ( )$，
$( y_1 \, ( x_1 \, y_1 ) ) arrow.l^(upright(R)) G ( )$ \
$b arrow.l^(upright(R)) { 0 \, 1 }$ \
$Y arrow.l ( y_0 \, y_1 )$ \
$X arrow.l ( b \, x_b )$ \
输出 $( Y \, ( X \, Y ) )$

$G'$ 的一个关键属性是，作为随机变量，$Y$ 和 $b$
是相互独立的。也就是说，当我们获取陈述 $Y$ 时，我们无法推断 $X$ 是
$( 0 \, x_0 )$ 还是 $( 1 \, x_1 )$。

我们下面证明识别协议 $cal(I)' := ( G' \, P' \, V' )$
对于主动攻击是安全的。

#thm("19.22")[
令 $( P \, V )$ 是有效关系 $cal(R)$ 上的 Sigma 协议，有形如
${ 0 \, 1 }^n$ 的大挑战空间。假设 $( P \, V )$ 是特殊 HVZK
的，且能提供知识健全性。进一步地，假设 $cal(R)$ 上的密钥生成算法 $G$
是单向的。那么上面定义的识别方案 $cal(I)' := ( G' \, P' \, V' )$
对主动攻击是安全的。

特别地，假设 $cal(A)$ 是一个冒充对手，它使用攻击游戏 18.3
中的主动攻击方式来攻击 $cal(I)'$，其优势为
$epsilon.alt := upright(I D 3 sans(a d v)) [ cal(A) \, cal(I)' ]$。那么必然存在一个有效对手
$cal(B)$，其运行时间大约是 $cal(A)$ 的两倍，使得：

$ upright(O W sans(a d v)) [ cal(B) \, G ] gt.eq 1 / 2 (epsilon.alt^2 - epsilon.alt / N) $

其中 $N := 2^n$。

]
#proof[
我们首先回顾一下针对 $( P' \, V' )$
的主动冒充攻击是怎么进行的。它包含三个阶段。

#emph[密钥生成阶段。]挑战者运行密钥生成算法 $G'$，获得一个公钥
$p k' = Y$ 和一个私钥 $s k' = ( X \, Y )$，并将 $p k'$ 发送给对手
$cal(A)$。

#emph[主动探测阶段。]对手 $cal(A)$ 与验证者 $P' ( s k' )$
交互。这里挑战者扮演证明者的角色，而对手 $cal(A)$
扮演可能作弊的验证者的角色。对手可能与多个证明者实例同时交互。

#emph[冒充尝试。]与直接攻击一样，对手现在与验证者 $V' ( p k' )$
进行交互，试图使其输出
$sans(a c c e p t)$。这里挑战者扮演验证者的角色，而对手 $cal(A)$
则扮演可能作弊的证明者。在该阶段，对手会提供一个承诺，挑战者将用一个随机的挑战来应答。如果对手对随机挑战的应答能够产生一个接受对话，它就赢得了游戏。

所以，令 $epsilon.alt$ 为 $cal(A)$ 赢得该游戏的概率。

现在，我们描述我们想要构造的对手 $cal(B)$，它被设计用来打破 $G$
的单向性假设。首先，$cal(B)$ 的挑战者计算
$( y^(*) \, ( x^(*) \, y^(*) ) ) arrow.l^(upright(R)) G ( )$，并将
$y^(*)$ 发送给 $cal(B)$。$cal(B)$ 的目标是计算一个 $y^(*)$ 的见证。

对手 $cal(B)$ 首先扮演 $cal(A)$ 的挑战者，在所有三个阶段中运行一次
$cal(A)$。在密钥生成阶段，$cal(B)$ 计算
$( p k' \, s k' ) = ( Y \, ( X \, Y ) )$，方法如下：

$b arrow.l^(upright(R)) { 0 \, 1 }$ \
$( y \, ( x \, y ) ) arrow.l^(upright(R)) G ( )$ \
如果 $b = 0$ \
则 $Y arrow.l ( y \, y^(*) )$ \
否则 $Y arrow.l ( y^(*) \, y )$ \
$X arrow.l ( b \, x )$

注意 $( p k' \, s k' )$ 的分布正好与 $G'$ 的输出分布相同。

在运行所有三个阶段后，$cal(B)$ 将 $cal(A)$
回溯到第三阶段中挑战者（作为验证者）向 $cal(A)$
发送随机挑战的那一时刻，并向 $cal(A)$
发送一个新的随机挑战。如果这样做能够构造出两个不同挑战的接受对话，那么根据知识健全性，$cal(B)$
必然可以为陈述 $Y$ 提取一个见证
$hat(X) = ( hat(b) \, hat(x) )$。此外，如果 $hat(b) eq.not b$，那么
$hat(x)$ 就是 $y^(*)$ 的一个见证。

因此，剩下的工作就是分析 $cal(B)$ 的成功概率了。现在，如果 $cal(B)$ 从
$cal(A)$ 中提取了一个见证 $hat(X)$，并且 $hat(X)$ 和 $X$
的类型不同，那么 $cal(B)$ 就成功了。根据回溯引理（引理 19.2），我们知道
$cal(B)$ 从 $cal(A)$ 中提取某个见证 $hat(X)$ 的最小概率为
$epsilon.alt^2 - epsilon.alt \/ N$。此外，我们知道 $Y$ 本身没有向
$cal(A)$ 透露任何关于 $X$
的类型的信息，而见证独立性在本质上说，主动探测阶段没有向 $cal(A)$
透露更多关于 $X$ 的类型的信息。因此，对于 $cal(B)$
所提取的任何#emph[特定]见证，其类型与 $X$ 匹配的概率恰好是
$1 \/ 2$，这意味着 $cal(B)$ 的总体成功概率最小是
$1 \/ 2 times ( epsilon.alt^2 - epsilon.alt \/ N )$，恰如要求。

如果我们愿意，我们也可以直接使用见证独立性的定义（以式 (19.25)
的形式），使上述关于 $cal(B)$ 的成功概率的论证更严格一些。为此，我们用
$sans(X)$，$sans(hat(X))$，$sans(Y)$ 表示随机变量，用 $X$，$hat(X)$，$Y$
来表示这些随机变量的特定取值。如果 $cal(B)$
未能提取到一个见证，我们就定义 $sans(hat(X)) := #h(0em) perp$。记
$sigma$ 为 $cal(B)$ 的成功概率，那么我们有：
$ sigma = Pr [ ( sans(hat(X)) \, sans(Y) ) in cal(R)' #h(0em) and #h(0em) upright(t y p e) ( sans(X) ) eq.not upright(t y p e) ( sans(hat(X)) ) ] $
使用全概率公式，我们可以对所有 $( hat(X) \, Y ) in cal(R)'$ 求和：
$ sigma & = sum_(( hat(X) \, Y ) in cal(R)') Pr [ upright(t y p e) ( sans(X) ) eq.not upright(t y p e) ( sans(hat(X)) ) and sans(hat(X)) = hat(X) and sans(Y) = Y ]\
 & = sum_(( hat(X) \, Y ) in cal(R)') Pr [ upright(t y p e) ( sans(X) ) eq.not upright(t y p e) ( sans(hat(X)) ) #h(0em) | #h(0em) sans(hat(X)) = hat(X) and sans(Y) = Y ] dot.op Pr [ sans(hat(X)) = hat(X) and sans(Y) = Y ]\
 & = sum_(( hat(X) \, Y ) in cal(R)') Pr [ upright(t y p e) ( sans(X) ) eq.not upright(t y p e) ( sans(hat(X)) ) #h(0em) | #h(0em) sans(Y) = Y ] dot.op Pr [ sans(hat(X)) = hat(X) and sans(Y) = Y ] upright(" （见证独立性）")\
 & = 1 / 2 sum_(( hat(X) \, Y ) in cal(R)') Pr [ sans(hat(X)) = hat(X) and sans(Y) = Y ] upright(" （") sans(Y) upright(" 与 ") upright(t y p e) ( sans(X) ) upright(" 相互独立）")\
 & = 1 / 2 Pr [ ( sans(hat(X)) \, sans(Y) ) in cal(R)' ] gt.eq 1 / 2 (epsilon.alt^2 - epsilon.alt / N) $

]
#note[
#strong[具体的实例化.]

上述构造立即就为我们提供了两个具体的识别协议，它们对于主动攻击都是安全的。一个来自
Schnorr 协议，其安全性基于离散对数假设；另一个来自 GQ 协议，其安全性基于
RSA
假设。这两个主动安全协议的成本（在计算和带宽方面）大约是其抗窃听的对应协议的两倍。

]
=== Okamoto 身份识别协议

我们刚刚看到了如何建立一个身份识别协议，其对主动攻击的安全性是基于离散对数假设的。现在，我们介绍一种更高效的方法，这种方法基于
Okamoto 协议。

首先让我们回顾一下 19.5.1 小节介绍的 Okamoto 协议 $( P \, V )$。除了由
$g in bb(G)$ 生成的 $q$ 阶循环群 $bb(G)$，这个协议还利用了第二个群元素
$h in bb(G)$，我们将其看作是一个系统参数。该协议最自然的密钥生成算法 $G$
是计算 $alpha \, beta arrow.l^(upright(R)) bb(Z)_q$，并输出 $p k = u$ 和
$s k = ( ( alpha \, beta ) \, u )$，其中
$u := g^alpha h^beta in bb(G)$。这就给我们提供了一个新的身份识别协议
$cal(I)_(upright(O)) = ( G \, P \, V )$，我们称之为 #strong[Okamoto
身份识别协议]。利用见证独立性的概念，我们不难证明 $cal(I)_(upright(O))$
对主动攻击是安全的。

#thm("19.23")[
令 $cal(I)_(upright(O)) = ( G \, P \, V )$ 是一个 Okamoto
身份识别协议。假设其挑战空间很大，同时假设系统参数 $h$ 是从 $bb(G)$
中均匀随机选取的。那么，只要$bb(G)$上的离散对数假设成立，$cal(I)_(upright(O))$
对主动攻击就是安全的。

特别地，假设 $cal(A)$ 是一个冒充攻击对手，它通过攻击游戏 18.3
中的主动攻击来攻击 $cal(I)_(upright(O))$，其优势为
$epsilon.alt := upright(I D 3 sans(a d v)) [ cal(A) \, cal(I)_(upright(O)) ]$。那么必然存在一个有效对手
$cal(B)$，其运行时间大约是 $cal(A)$ 的两倍，满足：
$ upright(D L sans(a d v)) [ cal(B) \, bb(G) ] gt.eq (1 - 1 / q) (epsilon.alt^2 - epsilon.alt / N) $
其中 $N$ 是挑战空间的大小。

]
#proof[
定理 19.23 的证明与定理 19.22 的证明结构基本相同。

假设 $cal(A)$ 在攻击游戏 18.3 中攻击 $cal(I)_(upright(O))$ 时的优势为
$epsilon.alt$。我们的离散对数对手 $cal(B)$
从它的挑战者处收到一个随机的群元素 $h in bb(G)$。$cal(B)$ 的目标是利用
$cal(A)$ 计算 $sans(D l o g)_g h$。

对手 $cal(B)$ 首先会扮演 $cal(A)$ 的挑战者的角色，在攻击游戏 18.3
中的所有三个阶段运行一次 $cal(A)$。我们的对手 $cal(B)$ 使用群元素 $h$
作为 Okamoto 协议的系统参数，但在其他方面遵循攻击游戏 18.3
中挑战者的逻辑，没有其他修改。其运行流程如下：

#emph[密钥生成阶段。] $cal(B)$ 计算
$alpha \, beta arrow.l^(upright(R)) bb(Z)_q$，$u arrow.l g^alpha h^beta$，并将公钥
$p k := u$ 发送给 $cal(A)$，自己保留私钥
$s k := ( ( alpha \, beta ) \, u )$。

#emph[主动探测阶段。] $cal(A)$ 与证明者 $P ( s k )$
的若干实例进行交互（可能是同时进行的）。这些证明者的角色由 $cal(B)$
来扮演。

#emph[冒充尝试。] $cal(A)$ 试图让验证者 $V ( p k )$ 输出
$sans(a c c e p t)$。验证者的角色由 $cal(B)$ 扮演。

在运行所有三个阶段后，$cal(B)$ 将 $cal(A)$ 回溯到第三阶段中验证者向
$cal(A)$ 发送随机挑战的那一时刻，并向 $cal(A)$
发送一个新的随机挑战。如果这样做能够构造出两个不同挑战的接受对话，那么根据知识健全性，$cal(B)$
必然可以为陈述 $u$ 提取一个见证
$( hat(alpha) \, hat(beta) )$。此外，如果
$( alpha \, beta ) eq.not ( hat(alpha) \, hat(beta) )$，我们就拥有
$u$ 的两个不同的表示，这样 $cal(B)$ 就能采用事实 10.3 中的方法计算
$sans(D l o g)_g h$。

如果我们的对手 $cal(B)$ 能从 $cal(A)$ 中提取一个与 $( alpha \, beta )$
不同的见证，那么它就成功了。根据回溯引理（引理 19.2），我们知道 $cal(B)$
从 $cal(A)$ 中提取出#emph[某个]见证的最小概率为
$epsilon.alt^2 - epsilon.alt \/ N$。此外，我们知道 $u$ 本身并没有揭示
$cal(B)$ 使用的是 $u$ 的 $q$
个可能见证中的哪一个，而见证独立性表明，主动探测阶段没有向 $cal(A)$
透露更多关于这个见证的信息。 因此，对于 $cal(B)$ 从 $cal(A)$
那里提取的任何#emph[特定]见证，它恰好等于 $( alpha \, beta )$ 的概率是
$1 \/ q$。这意味着 $cal(B)$ 的总体成功概率最小是
$( 1 - 1 \/ q ) times ( epsilon.alt^2 - epsilon.alt \/ N )$，恰如要求。

]
== 一个有趣的应用：一种两轮见证独立协议

待写。

== 笔记

要添加的文献引用。

== 练习

#exer("19.1")[

]
#exer("19.2")[

]
#exer("19.3")[

]
#exer("19.4")[

]
#exer("19.5")[

]
#exer("19.6")[

]
#exer("19.7")[

]
#exer("19.8")[

]
#exer("19.9")[

]
#exer("19.10")[

]
#exer("19.11")[

]
#exer("19.12")[

]
#exer("19.13")[

]
#exer("19.14")[

]
#exer("19.15")[

]
#exer("19.16")[

]
#exer("19.17")[

]
#exer("19.18")[

]
#exer("19.19")[

]
#exer("19.20")[

]
#exer("19.21")[

]
#exer("19.22")[

]
#exer("19.23")[

]
#exer("19.24")[

]
#exer("19.25")[

]
#exer("19.26")[

]
#exer("19.27")[

]
#exer("19.28")[

]
