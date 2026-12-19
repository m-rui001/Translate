#import "style.typ": *
// 依据参考中文译本整理（原书 v0.6 结构）
= 来自通用哈希的消息完整性

在上一章中，我们展示了如何使用安全的 PRF 构建安全的
MAC。特别地，我们讨论了 ECBC、NMAC 和 $upright(P M A C)_0$
等几个构造。我们描述了这些 MAC 的安全定理，但将其证明留到了本章。

在本章中，我们将描述一个使用哈希函数构建 MAC
的一般范式。我们所说的#strong[哈希函数 (hash function)]
一般是指能将某个大集合 $cal(M)$ 中的输入映射到 $cal(T)$ 中的短输出的函数
$H$。$cal(T)$ 中的元素通常被称为#strong[消息摘要 (message
digest)]。本章中所使用的带密钥的哈希函数，还需要将一个密钥 $k$
作为输入。

从更高的层次上看，由哈希函数构建的 MAC
分两步工作。首先，我们使用哈希函数将消息 $m$ 哈希成一个简短的摘要
$t$。然后，我们将摘要 $t$ 应用到一个 PRF 上，如图 7.1 所示。

正如我们将要看到的，ECBC、NMAC 和 $upright(P M A C)_0$ 都是这种“先哈希后
PRF” 范式的实例。例如，对于 ECBC 来说（见图 6.5.a），我们把 CBC
函数作为一个哈希函数，它将长的输入哈希成短的摘要。最后，我们使用一个 PRF
和密钥 $k_2$ 来处理哈希生成的摘要。先哈希后 PRF
范式让我们能够直接和相当容易地推导出 ECBC、NMAC 和 $upright(P M A C)_0$
的安全性。

先哈希后 PRF 范式是非常通用的，它让我们能够使用各种哈希函数建立新的
MAC。其中的一些哈希函数非常快，所产生的 MAC 也比上一章介绍的要更加高效。

#fig("fig:7-1")[
先哈希后 PRF 范式
]
== 通用哈希函数

我们从定义#strong[带密钥哈希函数]开始我们讨论------它是密码学中广泛使用的一种工具。一个带密钥哈希函数
$H$ 接受两个输入：一个密钥 $k$ 和一个消息 $m$，输出一个短摘要
$t := H ( k \, m )$。密钥 $k$ 可以被视作一个哈希函数选择子：对于每个
$k$，我们都能得到一个特定的从消息到摘要的函数
$H ( k \, dot.op )$。更确切地说，带密钥哈希函数的定义如下：

#defn("7.1", title: "带密钥哈希函数")[
一个#strong[带密钥哈希函数 (keyed hash function)] $H$
是一个确定性算法，它接受一个#strong[密钥] $k$ 和一条#strong[消息] $m$
作为输入，其输出 $t := H ( k \, x )$
被称作#strong[摘要]。与之前一样，我们有以下几个相关的空间：密钥 $k$
所处的密钥空间 $cal(K)$，消息 $m$ 所处的消息空间 $cal(M)$，以及摘要 $t$
所处的摘要空间 $cal(T)$。我们称哈希函数 $H$ 定义在
$( cal(K) \, cal(M) \, cal(T) )$ 上。

]
我们注意到，输出的摘要 $t in cal(T)$ 可以比输入的消息 $m$
短得多。通常，摘要会有一些固定的长度，比如 $128$ 或 $256$
比特，且与输入消息的长度无关。一个哈希函数 $H ( k \, dot.op )$
可以将数千兆字节长的消息映射成 $256$ 比特的摘要。

如果存在两条消息 $m_0 \, m_1 in cal(M)$ 满足：
$ H ( k \, #h(0em) m_0 ) = H ( k \, #h(0em) m_1 ) quad upright("and") quad m_0 eq.not m_1 $
我们就称 $m_0$ 和 $m_1$ 制造了一次#strong[密钥 $k in cal(K)$ 下 $H$
的碰撞 (collision for $H$ under key $k$)]。由于摘要空间 $cal(T)$
通常比消息空间 $cal(M)$
小得多，因此理论上存在很多这样的碰撞。然而，对于哈希函数，我们期望它具备的一个属性是，真正#emph[找到]一个碰撞是很难的。正如我们最终会看到的，有许多方法来表述这个“抗碰撞”的特性。这些表述在对手试图找到碰撞时能够获得多少关于密钥的信息方面有微妙的不同。在本章中，我们重点讨论这个抗碰撞特性的最弱表述，即对手必须在#emph[完全没有密钥信息]的情况下找到一个碰撞。一方面，这个属性十分弱，我们实际上可以建立非常有效的哈希函数来满足这个属性，而不需要对对手的计算能力作任何假设。但另一方面，这个属性又足够强大，它能确保先哈希后
PRF 范式可以产生一个安全的 MAC。

满足这种非常弱的抗碰撞特性的哈希函数被称为#strong[通用哈希函数
(universal hash function,
UHF)]。通用哈希函数被用于计算机科学的各个分支，最常见的场景就是哈希表的构建。UHF也被广泛用于密码学中。在我们分析先哈希后
PRF 范式的安全性之前，我们先给 UHF
下一个更正式的定义。像往常一样，为了使这个直观的概念更加精确，我们先定义一个攻击游戏。

#game("7.1", title: "通用哈希函数")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(T) )$ 上的带密钥哈希函数 $H$
和一个给定对手 $cal(A)$，攻击游戏运行如下：

- 挑战者随机选取一个 $k arrow.l^(upright(R)) cal(K)$，并自己保留这个
  $k$。

- $cal(A)$ 输出两条互不相同的消息 $m_0 \, m_1 in cal(M)$。

如果 $H ( k \, m_0 ) = H ( k \, m_1 )$，我们就称 $cal(A)$
赢得上述游戏。我们将 $cal(A)$ 就 $H$ 的优势定义为
$upright(U H F) sans(a d v) [ cal(A) \, H ]$，即 $cal(A)$
赢得攻击游戏的概率。

]
我们下面定义几个不同的 UHF
概念，这些概念取决于对手的能力以及它在上述攻击游戏中的优势。

#defn("7.2")[
令 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数。

- 如果对于所有的对手 $cal(A)$（甚至不是有效的对手），都有
  $upright(U H F) sans(a d v) [ cal(A) \, H ] lt.eq epsilon.alt$，我们就称
  $H$ 是一个
  #strong[$epsilon.alt$-约束通用哈希函数($epsilon.alt$-bounded universal
  hash function)]，或 #strong[$epsilon.alt$-UHF]。

- 如果存在某个可忽略不计的 $epsilon.alt$，使得 $H$ 是一个
  $epsilon.alt$-UHF，我们就称 $H$ 是一个#strong[统计性 UHF (statistical
  UHF)]。

- 如果对于所有的有效对手
  $cal(A)$，$upright(U H F) sans(a d v) [ cal(A) \, H ]$
  都可忽略不计，我们就称 $H$ 是一个#strong[计算性 UHF (computational
  UHF)]。

]
统计性 UHF
对所有的对手都是安全的，无论对手是否有效：没有对手能够以不可忽略不计的优势赢得针对一个统计性
UHF 的攻击游戏
7.1。我们之所以考虑计算上没有限制的对手，主要是因为，与我们在本文中讨论的大多数其他安全概念不同，所谓的好的
UHF，是指那些我们知道如何建立，而又不对对手设定任何计算性限制的东西。请注意，每个统计性
UHF 都是计算性 UHF，但反之则不一定。

如果 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数，那么 $epsilon.alt$-UHF 属性的另一种描述如下（见练习
7.3）：
#eqn("7.1")[$  & upright("对于每一对互不相同的消息") #h(0em) m_0 \, m_1 in cal(M) upright("，我们都有") #h(0em) Pr [ H ( k \, m_0 ) = H ( k \, m_1 ) ] lt.eq epsilon.alt upright("，")\
 & upright("这里的概率来自对") #h(0em) k in cal(K) #h(0em) upright("的随机选择。") $]

=== 多次查询 UHF

考虑一个对计算性 UHF
的推广。这里，如果对手能够输出一个包含互不相同的消息的列表，该列表中的某一对消息对于
$H ( k \, dot.op )$
来说是一个碰撞，我们就称该对手获胜。重点在于，尽管对手可能并不知道列表中到底哪一对消息导致了碰撞，但仍然赢得了游戏。更详细地，我们用下面的攻击游戏来定义多次查询
UHF：

#game("7.2", title: "多次查询 UHF")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(T) )$ 上的带密钥哈希函数 $H$
和一个给定对手 $cal(A)$，攻击游戏运行如下：

- 挑战者随机选取一个 $k arrow.l^(upright(R)) cal(K)$，并自己保留这个
  $k$。

- $cal(A)$ 输出若干条各不相同的消息 $m_1 \, dots.h \, m_s in cal(M)$。

如果存在索引 $i eq.not j$ 使得 $H ( k \, m_i ) = H ( k \, m_j )$
成立，我们就称 $cal(A)$ 赢得了上述游戏。我们将 $cal(A)$ 就 $H$
的优势定义为 $upright(M U H F) sans(a d v) [ cal(A) \, H ]$，即
$cal(A)$ 赢得攻击游戏的概率。如果 $cal(A)$ 总是输出一个大小为
$s lt.eq Q$ 的列表，我们就称其为 #strong[$Q$ 次查询 UHF 对手 ($Q$-query
UHF adversary)]。

]
#defn("7.3")[
如果对于所有的有效对手
$cal(A)$，$upright(M U H F) sans(a d v) [ cal(A) \, H ]$
的值都可忽略不计，我们就称 $( cal(K) \, cal(M) \, cal(T) )$
上的哈希函数 $H$ 是一个#strong[多次查询 UHF (multi-query UHF)]。

]
下面的引理 7.1 表明，每个 UHF 都是多次查询
UHF。然而，对于具体的构造，我们有时可以得到更好的安全上界。

#lem("7.1")[
如果 $H$ 是一个计算性 UHF，那么它也是一个多次查询 UHF。

特别地，对于每个 $Q$ 次查询 UHF 对手 $cal(A)$，必然存在一个 UHF 对手
$cal(B)$，其中 $cal(B)$ 是一个围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.2")[$ upright(M U H F) sans(a d v) [ cal(A) \, H ] lt.eq ( Q^2 \/ 2 ) dot.op upright(U H F) sans(a d v) [ cal(B) \, H ] $]
]
#proof[
UHF 对手 $cal(B)$ 运行 $cal(A)$ 并获得 $s lt.eq Q$ 条各不相同的消息
$m_1 \, dots.h \, m_s$。随后，它从 ${ 1 \, dots.h \, s }$
中随机选取一对不同的索引 $i$ 和 $j$，并输出 $m_i$ 和 $m_j$。$cal(A)$
生成的列表中包含 $H ( k \, dot.op )$ 的碰撞的概率为
$upright(M U H F) sans(a d v) [ cal(A) \, H ]$，而 $cal(B)$
选出的索引恰好能够制造碰撞的概率最小为 $2 \/ Q^2$。因此
$upright(U H F) sans(a d v) [ cal(B) \, H ]$ 至少是
$upright(M U H F) sans(a d v) [ cal(A) \, H ] dot.op ( 2 \/ Q^2 )$，符合要求。

]
=== 数学细节

同之前一样，我们使用 2.3 节中定义的术语对 UHF
给出一个更加精确的数学定义。

#defn("7.4", title: "带密钥哈希函数")[
一个#strong[带密钥哈希函数]是一个有效算法 $H$，以及三个具有系统参数化
$P$ 的空间族：
$ upright(bold(K)) = { cal(K)_(lambda \, Lambda) }_(lambda \, Lambda) \, quad upright(bold(M)) = { cal(M)_(lambda \, Lambda) }_(lambda \, Lambda) \, quad upright(bold(T)) = { cal(T)_(lambda \, Lambda) }_(lambda \, Lambda) $
满足：

+ $upright(bold(K))$，$upright(bold(M))$ 和 $upright(bold(T))$
  是可有效识别的。

+ $upright(bold(K))$ 是可有效采样的。

+ 算法 $H$ 是一个有效的确定性算法，对于输入
  $lambda in bb(Z)_(gt.eq 1)$，$Lambda in upright(S u p p) ( P ( lambda ) )$，$k in cal(K)_(lambda \, Lambda)$
  和 $m in cal(M)_(lambda \, Lambda)$，$H$ 输出
  $cal(T)_(lambda \, Lambda)$ 中的一个元素。

]
在定义 UHF 时，我们通过安全参数 $lambda$ 将攻击游戏 7.1 参数化，现在优势
$upright(U H F) sans(a d v) [ cal(A) \, H ]$ 是安全参数 $lambda$
的一个函数。

信息论属性（式 (7.1)）是文献中为没有安全参数或系统参数的单个哈希函数定义
$epsilon.alt$-UHF
的一个比较传统的方法；在我们的渐进过程中，如果对于每个安全参数和系统参数设置，式
(7.1) 的属性都成立，那么我们对一个 $epsilon.alt$-UHF
的定义就必然能够得到满足。

== 构造 UHF

构建良好的通用哈希函数(UHF)的挑战是构建一个使用短密钥实现小碰撞概率的函数。最理想的情况是密钥的长度不取决与被哈希的消息的长度。我们下面给出三种构造。第一种构造是基于算术模运算和多项式的一个#emph[统计性]
UHF 的优雅构造。第二种构造基于 6.4 节中介绍的 CBC
和级联函数。我们表明，这两者都是#emph[计算性] UHF。第三种构造基于 6.11
节中介绍的 $upright(P M A C)_0$。

=== 构造 1：使用多项式构建 UHF

我们从一个使用多项式模一个素数的 UHF 构造开始。令 $ell$
是一个（多项式边界的）长度参数，并令 $p$
是一个素数。我们定义一个哈希函数 $H_(upright(p o l y))$，它能将一条消息
$m in bb(Z)_p^(lt.eq ell)$ 哈希为一个单一元素
$t in bb(Z)_p$。其密钥空间为 $cal(K) := bb(Z)_p$。

令 $m$ 是一条消息，即
$m = ( a_1 \, dots.h \, a_v ) in bb(Z)_p^(lt.eq ell)$，其中
$0 lt.eq v lt.eq ell$。令 $k in bb(Z)_p$ 是一个密钥。哈希函数
$H_(upright(p o l y)) ( k \, m )$ 的定义如下：
#eqn("7.3")[$ H_(upright(p o l y)) (] k \, thin ( a_1 \, dots.h \, a_v ) )] = k^v + a_1 k^(v - 1) + a_2 k^(v - 2) + dots.h.c + a_(v - 1) k + a_v in bb(Z)_p $]
也就是说，我们使用 $( 1 \, a_1 \, a_2 \, dots.h \, a_v )$ 作为一个 $v$
阶多项式 $f ( X )$ 的系数向量，然后在一个秘密点 $k$ 处评估
$f ( X )$。

这个哈希函数的一个非常有用的特性是，它可以在不提前知道消息长度的情况下进行评估。我们可以随时在消息分组可用时将其输入到哈希函数中。当消息结束时，我们会得到最终的哈希值。我们使用
Horner 的多项式评估方法来实现这一点：

输入：消息 $m = ( a_1 \, dots.h \, a_v ) in bb(Z)_p^(lt.eq ell)$
和密钥 $k in bb(Z)_p$ \
输出：$t = H_(upright(p o l y)) ( k \, m )$

\1. 置 $t arrow.l 1$ \
\2. 对于 $i = 1 \, dots.h \, v$： \
\3. 令 $t arrow.l t dot.op k + a_i in bb(Z)_p$ \
\4. 输出 $t$

不难看出，这种算法产生的数值与式 (7.3)
中定义的相同。观察到，对于一条长消息，我们可以使用很少的额外空间来一次处理一个分组。每次迭代都只需要一次乘法和一次加法。

在包含多个乘法单元------比如四个------的机器上，我们可以使用 Horner
方法的 $4$ 路并行版本来加快 $H_(upright(p o l y))$ 的评估速度。假设 $m$
的长度是 $4$ 的倍数，我们只需将上面的第 $2$ 行和第 $3$
行替换为以下内容：

\2. 对于 $i = 1 \, dots.h \, v$，每次迭代将 $i$ 递增 $4$： \
\3. 令
$t arrow.l t dot.op k^4 + a_i dot.op k^3 + a_(i + 1) dot.op k^2 + a_(i + 2) dot.op k + a_(i + 3) #h(0em) in bb(Z)_p$

我们可以预先计算 $bb(Z)_p$ 上的 $k_2$，$k_3$ 和
$k_4$。然后，在每次迭代中，我们都并行地执行四个乘法计算来处理四个消息分组。

#note[
#strong[作为一个 UHF 的安全性。]

接下来我们表明，$H_(upright(p o l y))$ 是一个 $( ell \/ p )$-UHF。如果
$p$ 是超多项式的，这就意味着 $( ell \/ p )$ 可忽略不计，也就意味着
$H_(upright(p o l y))$ 是一个统计性 UHF。

]
#lem("7.2")[
式 (7.3) 中定义的
$( bb(Z)_p \, ( bb(Z)_p )^(lt.eq ell) \, bb(Z)_p )$ 上的函数
$H_(upright(p o l y))$ 是一个 $( ell \/ p )$-UHF。

]
#proof[
考虑 $( bb(Z)_p )^(lt.eq ell)$ 中的两条互不相同的消息
$m_0 = ( a_1 \, dots.h \, a_u )$ 和
$m_1 = ( b_1 \, dots.h \, b_v )$。我们想要说明
$Pr [ H_(upright(p o l y)) ( k \, m_0 ) = H_(upright(p o l y)) ( k \, m_1 ) ] lt.eq ell \/ q$，其中的概率基于从
$bb(Z)_p$ 中随机选择的密钥 $k$。定义 $bb(Z)_p [ X ]$ 上的两个多项式：
#eqn("7.4")[$  & f ( X ) := X^u + a_1 X^(u - 1) + a_2 X^(u - 2) + dots.h.c + a_(u - 1) X + a_u\
 & g ( X ) := X^v + b_1 X^(v - 1) + b_2 X^(v - 2) + dots.h.c + b_(v - 1) X + b_v $]
于是，根据 $H_(upright(p o l y))$ 的定义，我们需要证明：
$ Pr [ f ( k ) = g ( k ) ] lt.eq ell \/ p $ 其中，$k$ 均匀分布在
$bb(Z)_p$ 上。换句话说，我们需要限定使得 $f ( k ) - g ( k ) = 0$
成立的点 $k in bb(Z)_p$ 的数量。由于 $m_0$ 和 $m_1$ 互不相同，所以
$f ( X ) - g ( X )$ 是一个非零的多项式。此外，该多项式最高为 $ell$
阶，因此它在 $bb(Z)_p$ 上最多有 $ell$ 个根。于是，最多有 $ell$ 个
$k in bb(Z)_p$ 使得 $f ( k ) = g ( k )$ 成立，因而，对于一个随机的
$k in bb(Z)_p$，必然有 $Pr [ f ( k ) = g ( k ) ] lt.eq ell \/ p$
成立，满足要求。

]
#note[
#strong[为什么 $H_(upright(p o l y)) ( k \, m )$ 的首项是 $k^v$？]

在式 (7.3) 中，对 $H_(upright(p o l y)) ( k \, m )$ 的定义包括一个首项
$k^v$，该项确保该函数是一个适用于变长输入的统计性 UHF。如果我们在定义
$H_(upright(f p o l y)) ( k \, m )$ 时不包含该项，即：
#eqn("7.5")[$ H_(upright(f p o l y)) (] k \, thin ( a_1 \, dots.h \, a_v ) )] := a_1 k^(v - 1) + a_2 k^(v - 2) + dots.h.c + a_(v - 1) k + a_v in bb(Z)_p $]
那么对于变长输入来说，其结果就不是 UHF。比如说，以下两条消息
$m_0 = ( a_1 \, a_2 ) in bb(Z)_p^2$ 和
$m_1 = ( 0 \, a_1 \, a_2 ) in bb(Z)_p^3$ 在所有的密钥 $k in bb(Z)_p$
下都是对 $H_(upright(f p o l y))$ 的碰撞。尽管如此，在练习 7.16
中，我们将会表明，如果我们把 $H_(upright(f p o l y))$
的输入空间限制在定长的消息上，比如
$cal(M) := bb(Z)_p^ell$，那么它仍然是一个统计性
UHF。更具体地说，$H_(upright(f p o l y))$ 是一个
$( ell - 1 ) \/ p$-UHF。相比之下，式 (7.3) 中定义的函数
$H_(upright(f p o l y))$ 对于包含变长输入的输入空间 $bb(Z)_p^ell$
来说是一个统计性 UHF。

]
#rem("7.1")[
函数 $H_(upright(p o l y))$ 接受 $bb(Z)_p^(lt.eq ell)$ 中的输入，并输出
$bb(Z)_p$ 上的值。这并不是十分理想，因为我们更倾向于使用对长为 $n$
比特的分组进行操作的函数，其中的 $n$ 是某个正整数。我们可以调整式 (7.3)
中对 $H_(upright(p o l y))$ 的定义，使其不在 $bb(Z)_p$
上工作，而是在有限域 $upright(G F) ( 2^n )$ 上进行算术运算。使用与引理
7.2 完全相同的分析方法，我们可以看到，这个版本的 $H_(upright(p o l y))$
是一个 $( \/ 2^n )$-UHF。它输出 $upright(G F) ( 2^n )$
上的值。在练习 7.1 中，我们将会表明，简单地将 $H_(upright(p o l y))$
定义为模 $2^n$ 运算（即工作在 $bb(Z)_(2^n)$ 上）将得到一个完全不安全的
UHF。

]
#note[
#strong[使用 UHF 时的注意事项。]

UHF
可能很脆弱------一个对手如果知道了函数在几个点上的值，就完全有可能回复密钥。例如，$H_(upright(p o l y)) ( k \, dot.op )$
在一个点上的值就会完全暴露密钥 $k in bb(Z)_p$。事实上，如果
$m = ( a_1 )$，由于
$H_(upright(p o l y)) ( k \, m ) = k + a_1$，那么同时拥有 $m$ 和
$H_(upright(p o l y)) ( k \, m )$ 的对手立即就能得到
$k in bb(Z)_p$。因此，在我们对 UHF
的所有应用中，我们都必须始终通过加密或者其他方式向对手隐藏 UHF 的值。

]
#note[
#strong[数学细节。]

$H_(upright(p o l y))$ 的定义需要一个素数 $p$。到目前为止，我们只是假设
$p$ 是一个在最开始时选取的公共值，并且永远固定。在正式的 UHF 框架（见
7.1.2 小节）中，素数 $p$ 是一个系统参数，用 $Lambda$
来表示。它由一个#emph[系统参数生成算法] $P$ 生成，该算法将安全参数
$lambda$ 作为输入，并输出某个素数 $p$。

更确切地说，令 $L : bb(Z) arrow.r bb(Z)$
是某个将安全参数映射到指定比特长度的素数的函数。那么
$H_(upright(p o l y))$ 的正式定义应当包括对算法 $P$ 的描述，它将安全参数
$lambda$ 作为输入，并输出一个长度为 $L ( lambda )$ 的素数
$p$。具体地，$Lambda := p$，并且：
$ cal(K)_(lambda \, p) = bb(Z)_p \, quad quad cal(M)_(lambda \, p) = bb(Z)^(lt.eq ell ( lambda )) \, quad quad cal(T)_(lambda \, p) = bb(Z)_p $
其中 $ell : bb(Z) arrow.r bb(Z)^(gt.eq 0)$ 是多项式边界的。根据引理
7.2，我们可知：
$ upright(U H F) sans(a d v) [ cal(A) \, H_(upright(p o l y)) ] ( lambda ) lt.eq ell ( lambda ) \/ 2^(L ( lambda )) $
只要 $2^(L ( lambda ))$ 是超多项式的，上式就是一个 $lambda$
的可忽略不计函数。

]
=== 构造2：CBC 和级联都是计算性 UHF

接下来，我们表明，6.4 节中所定义的 CBC 和级联构造都是计算性
UHF。更一般地，我们表明，任何可扩展的无前缀安全 PRF 都是计算性
UHF。回顾一下，如果对于所有的
$k in cal(K)$，$x \, y in cal(X)^(lt.eq ell - 1)$ 和
$a in cal(X)$，我们都有：
$ upright("如果") quad F ( k \, x ) = F ( k \, y ) quad upright("则") quad F ( k \, #h(0em) x thin bar.v.double thin a ) = F ( k \, #h(0em) y thin bar.v.double thin a ) $
那么定义在 $( cal(K) \, cal(X)^(lt.eq ell) \, cal(Y) )$ 上的 PRF $F$
就是可扩展的。在上一章中，我们已经证明了 CBC 和级联构造都是无前缀安全
PRF，并且两者都是可扩展的。

#thm("7.3")[
令 $P F$ 是一个定义在 $( cal(K) \, cal(X)^(lt.eq ell + 1) \, cal(Y) )$
上的可扩展的，且无前缀安全的 PRF，其中 $| cal(Y) |$ 是超多项式的，且
$| cal(X) | > 1$。那么 $P F$ 也是一个定义在
$( cal(K) \, cal(X)^(lt.eq ell) \, cal(Y) )$ 上的计算性 UHF。

特别地，对于每个就 $P F$ 进行攻击游戏 7.1 的 UHF 对手
$cal(A)$，都必然存在一个无前缀 PRF 对手 $cal(B)$，其中 $cal(B)$
是一个围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.6")[$ upright(U H F) sans(a d v) [ cal(A) \, P F ] lt.eq upright(P R F^(p f)) sans(a d v) [ cal(B) \, P F ] + frac(1, | cal(Y) |) $]
此外，$cal(B)$ 只会对 $P F$ 发起两次查询。

]
#proof[
令 $cal(A)$ 是一个攻击 $P F$ 的 UHF 对手。我们下面构造一个攻击 $P F$
的无前缀 PRF 对手 $cal(B)$。$cal(B)$ 在攻击游戏 4.2
中扮演对手，它的目标是区分实验 $0$ 和实验 $1$，在实验 $0$
中，它用一个随机数 $k in cal(K)$ 查询一个函数
$f arrow.l P F ( k \, dot.op )$，而在实验 $1$ 中，它查询一个随机函数
$f arrow.l^(upright(R)) upright(F u n s) [ cal(X)^(lt.eq ell + 1) \, cal(Y) ]$。

首先，我们给出一些关于 $cal(B)$ 如何工作的直觉。$cal(B)$ 从运行 UHF 对手
$cal(A)$ 开始，获得两条不同消息 $m_0 \, m_1 in cal(X)^(lt.eq ell)$。根据
$cal(A)$ 的定义，我们知道，在实验 $0$ 中，我们有：
$ Pr [ f ( m_0 ) = f ( m_1 ) ] = upright(U H F) sans(a d v) [ cal(A) \, P F ] $
而在实验 $1$ 中，由于 $f$ 是一个随机函数，并且
$m_0 eq.not m_1$，我们有：
$ Pr [ f ( m_0 ) = f ( m_1 ) ] = 1 \/ | cal(Y) | $ 因此，如果
$cal(B)$ 能在 $m_0$ 和 $m_1$ 处查询 $f$，它就能以
$#scale(x: 120%, y: 120%)[|] upright(U H F) sans(a d v) [ cal(A) \, P F ] - 1 \/ | cal(Y) | #scale(x: 120%, y: 120%)[|]$
的优势区分这两个实验，这就证明了该定理。

不幸的是，对 $cal(B)$ 的这种设计并不奏效，因为 $m_0$ 可能是 $m_1$
的一个真前缀。在这种情况下，$cal(B)$ 不会被允许在 $m_0$ 和 $m_1$ 处查询
$f$，因为 $cal(B)$
应当是一个无前缀对手。然而，可扩展的属性提供了一个简单的解决方案：我们可以在
$m_0$ 和 $m_1$ 之后各附加一个分组 $a in cal(X)$，这样
$m_0 thin bar.v.double thin a$ 就不再是 $m_1 thin bar.v.double thin a$
的真前缀了。如果
$m_0 = ( a_1 \, dots.h \, a_u )$，$m_1 = ( b_1 \, dots.h \, b_v )$，那么任何的
$a eq.not b_(u + 1)$ 都能解决这个问题。此外，根据可扩展属性，我们知道：
$ P F ( k \, thin m_0 ) = P F ( k \, thin m_1 ) quad arrow.r.double quad P F ( k \, thin m_0 thin bar.v.double thin a ) = P F ( k \, thin m_1 thin bar.v.double thin a ) $
由于 $m_0 thin bar.v.double thin a$ 不再是
$m_1 thin bar.v.double thin a$ 的真前缀，所以我们的 $cal(B)$
可以对这两个输入查询 $f$。于是，$cal(B)$ 在区分实验 $0$ 和实验 $1$
方面就能够获得预期的优势。

更详细地说，$cal(B)$ 的工作流程如下：

运行 $cal(A)$，获得 $cal(X)^(lt.eq ell)$ 上的两条互不相同的消息 $m_0$ 和
$m_1$，其中 \
$m_0 = ( a_1 \, dots.h \, a_u )$，且
$m_1 = ( b_1 \, dots.h \, b_v )$ \
假设 $u lt.eq v$（否则就交换两条消息） \
如果 $m_0$ 是 $m_1$ 的真前缀： \
选择某个 $a in cal(X)$ 使得 $a eq.not b_(u + 1)$ \
令
$m'_0 arrow.l m_0 thin bar.v.double thin a$，$m'_1 arrow.l m_1 thin bar.v.double thin a$
\
否则： \
令 $m'_0 arrow.l m_0$，$m'_1 arrow.l m_1$ \
\/\/ #emph[此时，我们能够确定 $m'_0$不是$m'_1$的真前缀，反之亦然] \
在 $m'_0$ 和 $m'_1$ 处查询 $f$，得到 $t_0 := f ( m'_0 )$ 和
$t_1 := f ( m'_1 )$ \
如果 $t_0 = t_1$ 则输出 $1$，否则就输出 $0$

观察到 $cal(B)$ 是一个无前缀 PRF 对手，且只对 $f$
进行了两次查询，与要求一致。现在，对于 $b = 0 \, 1$，令 $p_b$ 是
$cal(B)$ 在实验 $b$ 中输出 $1$ 的概率。那么，在实验 $0$ 中，我们知道：
#eqn("7.7")[$ p_0 := Pr [ f ( m'_0 ) = f ( m'_1 ) ] gt.eq Pr [ f ( m_0 ) = f ( m_1 ) ] = upright(U H F) sans(a d v) [ cal(A) \, P F ] $]
而在实验 $1$ 中，我们知道：
#eqn("7.8")[$ p_1 := Pr [ f ( m'_0 ) = f ( m'_1 ) ] = 1 \/ | cal(Y) | $]
因此，根据式 (7.7) 和 (7.8)，我们有：
$ upright(P R F^(p f)) sans(a d v) [ cal(B) \, P F ] = | p_0 - p_1 | gt.eq p_0 - p_1 gt.eq upright(U H F) sans(a d v) [ cal(A) \, P F ] - 1 \/ | cal(Y) | $
由此可得式 (7.6) 成立。

]
#note[
#strong[$P F$ 是一个多次查询 UHF。]

引理 7.1 表明，$P F$ 也是一个多次查询
UHF。然而，对该事实的一个直接的证明能够给出一个更好对安全上界。

]
#thm("7.4")[
令 $P F$ 是一个定义在 $( cal(K) \, cal(X)^(lt.eq ell + 1) \, cal(Y) )$
上的可扩展的，且无前缀安全 PRF，其中 $| cal(X) |$ 和 $| cal(Y) |$
都是超多项式的，且 $ell$ 是多项式边界的。那么 $P F$ 是一个定义在
$( cal(K) \, cal(X)^(lt.eq ell) \, cal(Y) )$ 上的多次查询 UHF。

特别地，如果 $| cal(X) | > ell Q$，那么对于每个 $Q$ 次查询 UHF 对手
$cal(A)$，都必然存在一个 $Q$ 次查询无前缀 PRF 对手 $cal(B)$，其中
$cal(B)$ 是一个围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.9")[$ upright(M U H F) sans(a d v) [ cal(A) \, P F ] lt.eq upright(P R F^(p f)) sans(a d v) [ cal(B) \, P F ] + frac(Q^2, 2 | cal(Y) |) $]
]
#proof[
该证明的证明与定理 7.3 的证明相似。对手 $cal(B)$ 首先运行 $Q$ 次查询 UHF
对手 $cal(A)$，以获得 $cal(X)^(lt.eq ell)$ 上的几条各不相同的消息
$m_1 \, dots.h \, m_s$，其中 $s lt.eq Q$。接下来，$cal(B)$ 找到一个
$a in cal(X)$，使得 $a$ 不等于 $m_1 \, dots.h \, m_s$
中的任何一个消息分组。由于 $| cal(X) |$
是超多项式的，我们可以假设它大于 $ell Q$，因此这个 $a$ 一定存在。令
$m'_i := m_i thin bar.v.double thin a$，其中
$i = 1 \, dots.h \, s$。于是，根据 $a$ 的定义，集合
${ m'_1 \, dots.h \, m'_s }$ 是一个无前缀集合。无前缀对手 $cal(B)$
现在在 $m'_1 \, dots.h \, m'_s$ 处向挑战者发起查询，并得到应答
$t_1 \, dots.h \, t_s$。如果存在 $i eq.not j$ 使得 $t_i = t_j$，$cal(B)$
就输出 $1$，否则就输出 $0$。

为了分析 $cal(B)$ 的优势，对于 $b = 0 \, 1$，我们令 $p_b$ 为 $cal(B)$
在实验 $b$ 中输出 $1$ 的概率。与式 (7.7) 中一样，可扩展属性意味着：
$ p_0 gt.eq upright(M U H F) sans(a d v) [ cal(A) \, P F ] $ 在实验
$1$ 中，联合约束意味着：
$ p_1 lt.eq frac(Q ( Q - 1 ), 2 | cal(Y) |) $ 因此：
$ upright(P R F^(p f)) sans(a d v) [ cal(B) \, P F ] = | p_0 - p_1 | gt.eq p_0 - p_1 gt.eq upright(M U H F) sans(a d v) [ cal(A) \, P F ] - frac(Q^2, 2 | cal(Y) |) $
于是，式 (7.9) 成立。

]
#note[
#strong[定理 7.3 和定理 7.4 的应用。]

将定理 7.4 应用于 CBC 和级联，可以证明两者都是计算性
UHF。我们在下面的推论中将说明由此产生的误差界限，该界限可由 CBC
定理（定理 6.3）和级联定理（定理
6.4）中的界限推出。#footnote[请注意，定理 7.4 迫使我们在应用定理 6.3 和
6.4 时用 $ell + 1$ 来代替 $ell$。]

]
#cor("7.5")[
令 $F$ 是一个定义在 $( cal(K) \, cal(X) \, cal(Y) )$ 上的安全的
PRF。那么，接受 $cal(X)^(lt.eq ell)$ 上的输入的 CBC 构造
$F_(upright(C B C))$（假设 $cal(Y) = cal(X)$
的大小是超多项式的）和级联构造 $F^(*)$（假设
$cal(Y) = cal(K)$）对于多项式约束的 $ell$ 都是计算性 UHF。

特别地，对于每个 $Q$ 次查询 UHF 对手 $cal(A)$，必然存在两个无前缀 PRF
对手 $cal(B)_1$ 和 $cal(B)_2$，它们都是 $cal(A)$ 的基本包装器，满足：

#eqn("7.10")[$ upright(M U H F) sans(a d v) [ cal(A) \, F_(upright(C B C)) ] lt.eq upright(P R F^(p f)) sans(a d v) [ cal(B)_1 \, F ] + frac(Q^2 ( ell + 1 )^2 + Q^2, 2 | cal(Y) |) $]
和

#eqn("7.11")[$ upright(M U H F) sans(a d v) [ cal(A) \, F^(*) ] lt.eq Q ( ell + 1 ) dot.op upright(P R F^(p f)) sans(a d v) [ cal(B)_2 \, F ] + frac(Q^2, 2 | cal(Y) |) $]
]
在式 (7.10) 和 (7.11) 中令 $Q := 2$，可以得到作为 UHF 的
$F_(upright(C B C))$ 和 $F^(*)$ 的误差上界。

=== 构造 3：使用小的 PRF 构建的一种并行 UHF

CBC 和级联构造都能从小领域的 PRF 中产生高效的
UHF，但是它们本身都是串行性的，因而无法利用硬件的并行性。幸运的是，从一个小领域的
PRF 中构造一个适用于并行架构的 UHF
并不困难。一个被称为异或哈希(XOR-hash)的例子，用$F^xor$ 表示，如图 7.2
所示。异或哈希定义在 $( cal(K) \, cal(X)^(lt.eq ell) \, cal(Y) )$
上，其中 $cal(Y) = { 0 \, 1 }^n$，并且是由一个定义在
$( cal(K) \, cal(X) times { 1 \, dots.h \, ell } \, cal(Y) )$ 上的 PRF
$F$ 构建来的。异或哈希的工作方式如下：

#fig("fig:7-2")[
一个来自小 PRF 的并行 PRF
]
输入：$k in cal(K)$ 和
$m = ( a_1 \, dots.h \, a_v ) in cal(X)^(lt.eq ell)$，其中
$0 lt.eq v lt.eq ell$ \
输出：一个 $cal(Y)$ 中的标签

令 $t arrow.l 0^n$ \
对于 $i = 1 \, dots.h \, v$： \
令 $t arrow.l t xor F ( k \, thin ( a_i \, i ) )$ \
输出 $t$

对 $F^xor$ 的评估可以很容易地以并行的方式完成。下面的定理表明，$F^xor$
是一个计算性 UHF。请注意，与我们之前介绍的 UHF 构造不同，$F^xor$
的安全性不取决于输入消息的长度。在下一节中，我们将使用 $F^xor$
来构建一个适用于并行架构的安全的 MAC。

#thm("7.6")[
令 $F$ 是一个安全的 PRF，并且 $| cal(Y) |$ 是超多项式的。那么 $F^xor$
是一个计算性 UHF。

特别地，对于每个 UHF 对手 $cal(A)$，都必然存在一个 PRF 对手
$cal(B)$，其中 $cal(B)$ 是一个围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.12")[$ upright(U H F) sans(a d v) [ cal(A) \, F^xor ] lt.eq upright(P R F) sans(a d v) [ cal(B) \, F ] + frac(1, | cal(Y) |) $]
]
#proof[
该证明是一个由两个游戏组成的序列。

#strong[游戏 $upright(bold(0))$]。 该游戏的挑战者计算：

选取 $k arrow.l^(upright(R)) cal(K)$，令 $f arrow.l F ( k \, dot.op )$

对手输出 $cal(X)^(lt.eq ell)$ 中的两条互不相同的消息 $U$ 和 $V$。令
$u := | U |$，$v := | V |$。定义 $W_0$ 为在游戏 $0$ 中，条件：
#eqn("7.13")[$ xor.big_(i = 0)^(u - 1) f ( U [ i ] \, i ) = xor.big_(j = 0)^(v - 1) f ( V [ j ] \, j ) $]
成立的事件。显然，我们有：
#eqn("7.14")[$ Pr [ W_0 ] = upright(U H F) sans(a d v) [ cal(A) \, F^xor ] $]
#strong[游戏 $upright(bold(1))$]。
我们打出“PRF牌”，将挑战者的计算修改为：

选取
$f arrow.l^(upright(R)) upright(F u n s) [ cal(X) times { 1 \, dots.h \, ell } \, cal(Y) ]$

我们定义 $W_1$ 为在游戏 $1$ 中,式 (7.13) 中的条件成立的事件。

同之前一样，存在一个 PRF 对手 $cal(B)$ 使得：
#eqn("7.15")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_0 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] lt.eq upright(P R F) sans(a d v) [ cal(B) \, F ] $]
证明的关键在于约束 $Pr [ W_1 ]$，即约束式 (7.13) 对消息 $U$ 和 $V$
成立的概率。不妨假设 $u gt.eq v$，并在必要时调换 $U$ 和
$V$。不难发现，由于 $U$ 和 $V$
是互不相同的两条消息，那么一定存在一个索引 $i^(*)$，使得式 (7.13)
中左侧的数对 $( U [ i^(*) ] \, i^(*) )$ 不会出现在右侧的数对
$( V [ j ] \, j )$ 中：如果 $u > v$，那么令 $i^(*) = u - 1$
即可完成任务；否则，如果 $u = v$，那么一定存在某个 $i^(*)$，使得
$U [ i^(*) ] eq.not V [ i^(*) ]$，那么该 $i^(*)$ 就能完成任务。

我们可以将式 (7.13) 改写为：
#eqn("7.16")[$ f ( U [ i^(*) ] \, i^(*) ) = xor.big_(i eq.not i^(*)) f ( U [ i ] \, i ) med med xor med med xor.big_j f ( V [ j ] \, j ) $]
由于式 (7.16) 的左右两侧相互独立，并且左侧均匀分布在 $cal(Y)$
上，所以等号成立的概率为 $1 \/ | cal(Y) |$。由此可得：
#eqn("7.17")[$ Pr [ W_1 ] = 1 \/ | cal(Y) | $] 于是，根据式
(7.14)，(7.15) 和 (7.17)，定理得证。

]
在练习 7.27 中，我们将对定理 7.6 进行推广，得到 $F^xor$ 作为一个多次查询
UHF 的约束。

== PRF(UHF)组合：使用 UHF 构建 MAC

现在，我们想要表明，只要哈希是一个计算性 UHF，我们就能利用先哈希后 PRF
范式产生一个安全的 PRF。ECBC、NMAC 和 $upright(P M A C)_0$
都可以被看作是这种构造的实例，它们的安全性很容易由先哈希后 PRF
范式的安全性推出。

#fig("fig:7-3")[
PRF(UHF)组合：MAC签名
]
令 $H$ 是一个定义在 $( cal(K)_H \, cal(M) \, cal(X) )$
上的带密钥哈希函数，令 $F$ 是一个定义在
$( cal(K)_F \, cal(X) \, cal(T) )$ 上的 PRF。同之前一样，我们假设
$cal(M)$ 中的消息比 $cal(X)$ 中的元素长得多，因此 $H$
可以将较长的输入哈希成较短的摘要。我们下面通过将哈希函数 $H$ 与 PRF $F$
相结合，来构建一个新的 PRF $F'$，如图 7.3 所示。更确切地说，$F'$
的定义如下：
#eqn("7.18")[$ F' (] ( k_1 \, k_2 ) \, thin m )] = F (] k_2 \, thin H ( k_1 \, m ) )] $]
我们将 $F'$ 称为 #strong[$F$ 和 $H$ 的组合 (composition of $F$ and
$H$)]。它接受 $cal(M)$ 中的输入，使用一个 $cal(K)_H times cal(K)_F$
中的密钥 $( k_1 \, k_2 )$，并输出 $cal(T)$
中的元素。于是，我们就得到了一个输出空间与底层的 $F$ 相同的
PRF，但是他接受更长的输入。下面的定理表明，$F'$ 是一个安全的 PRF。

#thm("7.7", title: "PRF(UHF)组合")[
假设 $H$ 是一个计算性 UHF，$F$ 是一个安全 PRF，则式 (7.18) 中定义的 $F'$
是一个安全的 PRF。

特别地，对于每个按照攻击游戏 4.2 攻击 $F'$ 的 PRF 对手
$cal(A)$，假设他最多能够向其挑战者发起 $Q$ 次查询，则必然存在一个攻击
$F$ 的 PRF 对手 $cal(B)_F$ 和一个攻击 $H$ 的 UHF 对手 $cal(B)_H$，其中
$cal(B)_F$ 和 $cal(B)_H$ 都是围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.19")[$ upright(P R F) sans(a d v) [ cal(A) \, F' ] lt.eq upright(P R F) sans(a d v) [ cal(B)_F \, F ] + ( Q^2 \/ 2 ) dot.op upright(U H F) sans(a d v) [ cal(B)_H \, H ] $]
更一般地，必然存在一个 $Q$ 次查询 UHF 对手 $cal(B)'_H$，其中 $cal(B)'_H$
是一个围绕 $cal(A)$ 的基本包装器，满足：

#eqn("7.20")[$ upright(P R F) sans(a d v) [ cal(A) \, F' ] lt.eq upright(P R F) sans(a d v) [ cal(B)_F \, F ] + upright(M U H F) sans(a d v) [ cal(B)'_H \, H ] $]
]
为了理解为什么 $H$ 一定要是一个
UHF，我们不妨先假设它不是的情况。特别地，我们假设很容易找到互不相同的
$m_0 \, m_1 in cal(M)$，即使不知道 $k_1$ 也能使得
$H ( k_1 \, m_0 ) = H ( k_1 \, m_1 )$。这种 $H$
的碰撞意味着$F' ( ( k_1 \, k_2 ) \, thin m_0 ) = F' ( ( k_1 \, k_2 ) \, thin m_1 )$。但是，$F'$
显然不是一个安全 PRF，因为对手可以要求
$t_0 := F' ( ( k_1 \, k_2 ) \, thin m_0 )$，$t_1 := F' ( ( k_1 \, k_2 ) \, thin m_1 )$，然后只在
$t_0 = t_1$ 时输出 $1$。当与 $F'$ 交互时，对手总是会输出
$1$，但对于一个随机函数，他更常会输出 $0$。 因此，对手就能够成功地将
$F'$ 和一个随机函数区分开来。上述论证表明，要使 $F'$ 成为一个
PRF，它必须保证在不知道 $k_1$ 的情况下很难找到 $H$
的碰撞。换句话说，要使 $F'$ 成为一个 PRF，哈希函数 $H$ 必须是一个
UHF。定理 7.7 表明，这个条件就足够了。

#rem("7.2")[
定理 7.7 中的约束是严格的。考虑一下我们在 7.2.1 小节中讨论过的 UHF
$H_(upright(p o l y))$。更具体地说，让我们假设 $ell = 2$，此时
$H_(upright(p o l y))$ 的消息空间是 $bb(Z)_p^2$，输出空间是
$bb(Z)_p$，碰撞概率是 $epsilon.alt = 1 \/ p$。在练习 7.26
中，我们会要求你证明，对于任意固定的哈希密钥 $k_1$，在
$H_(upright(p o l y)) ( k_1 \, dot.op )$ 的 $sqrt(p)$
个随机输入中，碰撞发生的概率有一个常数下界；此外，对于任何这样的碰撞，我们都可以有效地恢复密钥
$k_1$。现在，考虑由使用 $H_(upright(p o l y))$ 的 PRF(UHF) 组合得到的
MAC。如果对手发现两条消息 $m_0 \, m_1$ 能够引发内部碰撞（即导致
$H_(upright(p o l y))$ 的碰撞），它就能够恢复 $H_(upright(p o l y))$
的密钥，继而破解 MAC。这表明，式 (7.19) 中出现的
$( Q^2 \/ 2 ) epsilon.alt$ 项没有办法被大幅度的改进。

]
#note[
#strong[定理 7.7 的证明。]

我们现在证明，对 $F$ 和 $H$ 的组合能够得到一个安全的 PRF。

]
#proof[
令 $cal(A)$ 是一个有效 PRF 对手，它就 $F'$ 进行攻击游戏
4.2。我们下面推导 $upright(P R F) sans(a d v) [ cal(A) \, F' ]$
的上界。也就是说，我们想要对 $cal(A)$ 区分 $F'$ 和
$upright(F u n s) [ cal(M) \, cal(X) ]$
中的一个真随机函数的能力进行约束。同之前一样，我们首先注意到，用一个真随机函数
$f$ 替换底层的安全 PRF $F$ 并不会对 $cal(A)$
的优势造成太大的改变。接下来，我们将表明，由于 $f$
是一个真随机函数，所以 $cal(A)$ 能将 $F' := f ( H ( k_1 \, m ) )$
与一个真随机函数区分开来的唯一方法是，他能找到两个输入 $m_0 \, m_1$ 使得
$H ( k_1 \, m_0 ) = H ( k_1 \, m_1 )$。但由于 $H$ 是一个计算性
UHF，所以 $cal(A)$ 无法有效地找到 $H ( k_1 \, dot.op )$
的碰撞。因此，将 $F'$ 和一个随机函数区分开来是不可能的。

]
#proof[
我们首先证明式 (7.20)，那么根据引理 7.1，我们可以由式 (7.20) 推出式
(7.19)。我们令 $cal(A)$ 在三个游戏中与三个密切相关的挑战者交互。对于
$j = 0 \, 1 \, 2$，我们定义 $W_j$ 为 $cal(A)$ 在游戏 $j$ 结束时输出 $1$
的事件。

#strong[游戏 $upright(bold(0))$]。 游戏 $0$ 的挑战者与就 $F'$
进行攻击游戏 4.2 的实验 $0$ 的挑战者是相同的。不失一般性，我们假设
$cal(A)$ 对 $F'$ 的查询是各不相同的。挑战者的工作方式如下：

选取
$k_1 arrow.l^(upright(R)) cal(K)_H$，$k_2 arrow.l^(upright(R)) cal(K)_F$
\
当从 $cal(A)$ 处收到第 $i$ 个查询 $m_i in cal(M)$
($i = 1 \, 2 \, dots.h$) 时： \
令 $x_i arrow.l H ( k_1 \, thin m_i )$ \
令 $t_i arrow.l F ( k_2 \, thin x_i )$ \
将 $t_i$ 发送给对手

注意，由于 $cal(A)$ 的查询被确保是各不相同的，因此所有的 $m_i$
值也是各不相同的。

#strong[游戏 $upright(bold(1))$]。 与之前一样，现在，我们打出
“PRF牌”，用 $upright(F u n s) [ cal(X) \, cal(T) ]$
中的一个真随机函数 $f$ 代替函数
$F ( k_2 \, dot.op )$，我们把它实现为一个忠实的侏儒（见 4.4.2
小节）。那么，游戏 $1$ 中挑战者的工作方式如下：

选取
$k_1 arrow.l^(upright(R)) cal(K)_H$，$t'_1 \, dots.h \, t'_Q arrow.l^(upright(R)) cal(T)$
\
当从 $cal(A)$ 处收到第 $i$ 个查询 $m_i in cal(M)$
($i = 1 \, 2 \, dots.h$) 时： \
令 $x_i arrow.l H ( k_1 \, thin m_i )$ \
令 $t_i arrow.l t'_i$ \
($*$) 如果存在某个 $j < i$ 使得 $x_i = x_j$，则令 $t_i arrow.l t_j$ \
将 $t_i$ 发送给对手

对于 $i = 1 \, dots.h \, Q$，$t'_i$ 会事先被选为 $t_i = f ( x_i )$
的默认随机值。尽管消息是各不相同的，但它们的哈希值可能存在重复。因此，标有
($*$) 的一行确保挑战者模仿了一个
$upright(F u n s) [ cal(X) \, cal(T) ]$
中函数------如果两个哈希值发生冲突，挑战者就对两个查询给出同样的应答。和往常一样，我们可以很容易地证明，存在一个
PRF 对手 $cal(B)_F$，其运行时间与 $cal(A)$ 差不多，使得：
#eqn("7.21")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_1 ] - Pr [ W_0 ] #scale(x: 120%, y: 120%)[|] = upright(P R F) sans(a d v) [ cal(B)_F \, F ] $]
#strong[游戏 $upright(bold(2))$]。 接下来，我们通过删去标有 ($*$)
的那一行，使我们的侏儒变得健忘。

利用 $cal(A)$ 无法有效地找到 $H$ 的碰撞这一事实，我们说明 $cal(A)$
无法区分游戏 $1$ 和游戏 $2$。正是地说，我们利用差分引理（定理
4.7）来分析 $| Pr [ W_2 ] - Pr [ W_1 ] |$ 的值。令 $Z$ 为游戏 $2$
中存在某个 $i eq.not j$ 使得 $x_i = x_j$ 的事件。那么，事件 $Z$
本质上就是就 $H$ 的多次查询 UHF 游戏（攻击游戏
7.2）的获胜条件。特别地，存在一个 $Q$ 次查询 UHF 对手
$cal(B)'_H$，它能以 $Pr [ Z ]$ 的概率赢得攻击游戏 7.2。对手
$cal(B)'_H$ 简单地模仿游戏 $2$ 中的挑战者，直至 $cal(A)$ 停机，然后输出
$cal(A)$ 的查询 $m_1 \, m_2 \, dots.h$
作为其最终的列表。这之所以是有效的，是因为在游戏 $2$
中，挑战者并不需要真正获取到哈希密钥 $k_1$，他只是用 $cal(T)$
中的一个随机元素来响应每次查询。因此，对手 $cal(B)'_H$ 可以在不知道
$k_1$ 的情况下轻松地模仿游戏 $2$ 中的挑战者。根据 $Z$
的定义，我们有$upright(M U H F) sans(a d v) [ cal(B)'_H \, H ] = Pr [ Z ]$。

显然，除非事件 $Z$ 发生，否则游戏 $1$ 和游戏 $2$
的进程是完全相同的；特别是，当且仅当 $W_1 and macron(Z)$
发生时，$W_2 and macron(Z)$ 才会发生。应用差分定理，我们可得：
#eqn("7.22")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_2 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] lt.eq Pr [ Z ] = upright(M U H F) sans(a d v) [ cal(B)'_H \, H ] $]
#strong[完成证明]。 游戏 $2$ 的挑战者为 $cal(A)$ 模拟了
$upright(F u n s) [ cal(M) \, cal(T) ]$ 中的一个真随机函数，因此与就
$F'$ 的实验 $1$ 的 PRF 挑战者是相同的。于是，我们得到：
$ upright(P R F) sans(a d v) [ cal(A) \, F' ] & = #scale(x: 120%, y: 120%)[|] Pr [ W_2 ] - Pr [ W_0 ] #scale(x: 120%, y: 120%)[|]\
 & lt.eq #scale(x: 120%, y: 120%)[|] Pr [ W_2 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] + #scale(x: 120%, y: 120%)[|] Pr [ W_1 ] - Pr [ W_0 ] #scale(x: 120%, y: 120%)[|]\
 & = upright(P R F) sans(a d v) [ cal(B)_F \, F ] + upright(M U H F) sans(a d v) [ cal(B)'_H \, H ] $
这就证明了式 (7.20)，正如定理所要求的。

]
=== 使用 PRF(UHF)组合：ECBC 和 NMAC 的安全性

使用定理 7.7，我们可以快速地证明许多 MAC
构造的安全性，事实上，我们只需证明 MAC 算法可以被分解为一个 PRF 与一个
UHF 的组合。我们首先说明 ECBC 和 NMAC
可以被这样描述，并在接下来的两个小节中给出更多的例子。

ECBC 和 NMAC 的安全性直接来源于 PRF(UHF)
组合。这两种方案的证明过程如下：

- 首先，我们证明了 CBC 和级联都是无前缀安全的 PRF（定理 6.3 和 定理
  6.4）。我们观察到，这两者都是可扩展的。

- 接着，我们表明了，任何可扩展的无前缀安全的 PRF 也都是计算性 UHF（定理
  7.3）。特别是，CBC 和级联都是计算性 UHF。

- 最后，我们证明了，一个计算性 UHF 和一个 PRF 的组合是一个安全的
  PRF（定理 7.7）。因此，ECBC 和 NMAC 都是安全的 PRF。

更一般地，加密 PRF 构造（定理 6.5）是 PRF(UHF)
组合的一个实例，因此，对它的证明可以由定理 7.7 得到。ECBC 和 NMAC
的安全性定理（定理 6.6 和定理 6.7）中的具体约束可以通过将式 (7.10) 和式
(7.11) 分别接驳到式 (7.20) 中得到。

我们可以通过直接证明 CBC 和级联都是计算性 UHF 来简化 ECBC 和 NMAC
的安全性证明。我们已经证明了它们都是无前缀安全的
PRF，这比上面的我们的需求还要强。然而，这个更强的结果还能帮助我们构建其他的安全
MAC，比如 CMAC（见 6.7 节）。

=== 将 PRF(UHF)组合与多项式 UHF 一起使用

当然，我们可以将 PRF(UHF) 构造与一个基于多项式的 UHF------比如
$H_(upright(p o l y))$------一起使用。视乎底层硬件，这种构造可能比
ECBC，NMAC 或 $upright(P M A C)_0$ 要快得多，尤其是对于很长的消息。

回顾一下，$H_(upright(p o l y))$ 将 $bb(Z)_p^(lt.eq ell)$ 中的消息哈希为
$bb(Z)_p$ 上的摘要，其中 $p$
是一个素数。现在，我们很可能想使用一个分组长度为 $n$
比特的分组密码作为这里的 PRF，比如 AES。

为了使其发挥作用，我们必须以某种方式进行调整，使哈希函数的摘要空间等于
PRF 的输入空间。一种方法是选定一个素数 $p$，使其比 $2^n$
稍小一点。这样，我们就可以将哈希摘要编码为 PRF
的输入。尽管这种方法是可行的，但是它有一个问题，就是我们必须将哈希函数的输入视为
$bb(Z)_p$ 上元素的序列。因此，比如说，在 AES
中，$n = 128$，我们可以选择一个 $128$
比特的素数。但这样一来，哈希函数的输入就需要被拆分为------比如，$120$
比特（即$15$字节）------的分组。如果我们也能直接将输入的哈希值处理成 $n$
比特分组的序列，那就更方便了。练习 7.23 的 (d)
部分将展示如何做到这一点，它会使用一个比 $2^n$
稍#emph[大]一点的素数。还有一种方法是，我们不把哈希值建立在素数 $p$
的模算术运算上，而是建立在有限域 $upright(G F) ( 2^n )$
的算术运算上，如备注 7.1 所述。

=== 使用 PRF(UHF)组合：$upright(P M A C)_0$的安全性

接下来，我们表明，6.11 节中讨论的 $upright("PMAC")_0$ 构造也是 PRF(UHF)
组合的一个实例。回顾一下，$upright("PMAC")_0$ 由两个 PRF 构建而成，$F_1$
定义在 $( cal(K)_1 \, bb(Z)_p \, cal(Y) )$ 上，$F_2$ 定义在
$( cal(K)_2 \, cal(Y) \, cal(Z) )$ 上，其中 $cal(Y) := { 0 \, 1 }^n$。

在此，读者应当回顾一下 $upright("PMAC")_0$ 的构造，特别是图
6.9。我们可以看到，$upright("PMAC")_0$ 在本质上就是 PRF $F_2$
和某个带密钥哈希函数 $hat(H)$ 的组合，后者也就是图 6.9 的其余部分。

现在，我们的目标是证明 $hat(H)$ 是一个计算性
UHF。为了做到这一点，我们注意到，$hat(H)$ 可以被看作是 7.2.3
小节中的异或哈希构造的一个实例，应用于定义在
$( bb(Z)_p times cal(K)_1 \, bb(Z)_p times { 1 \, dots.h \, ell } \, cal(Y) )$
上的 PRF $F'$，如下所示：
$ F' (] ( k \, k_1 ) \, thin ( a \, i ) )] = F_1 ( k_1 \, thin a + i dot.op k ) $

所以，我们只需证明 $F'$ 是一个安全的 PRF。但事实证明，我们可以将 $F'$
本身视作 PRF(UHF) 组合的一个实例。也就是说，它是 PRF $F_1$ 与定义在
$( bb(Z)_p \, bb(Z)_p times { 1 \, dots.h \, ell } \, bb(Z)_p )$
上的带密钥哈希函数 $H$
的组合，其中$H ( k \, ( a \, i ) ) := a + i dot.op k$。然而，$H$
只是 $H_(upright(f p o l y))$ 的一个实例（见 7.2.1）。特别是，根据练习
7.16 的结论，$H$ 是一个 $1 \/ p$-UHF。

根据上述观察，我们就可以确定 $upright("PMAC")_0$ 的安全性。定理 6.11
中的具体的安全约束（式 (6.28)）来自于定理 7.7 中的安全边界（式
(7.20)）以及练习 7.27 中对异或哈希的更精确的分析。

在 $upright("PMAC")_0$ 的设计中，我们假设 $F_1$ 的输入空间等于
$bb(Z)_p$。虽然这简化了分析，但却使它在实践中更难操作。正如 7.3.2
小节所述，我们更倾向于使用输入分组长度为 $n$ 比特的分组密码定义的
PRF，比如 AES。我们可以应用 7.3.2 小节中所讨论的技术来得到
$upright("PMAC")_0$ 的一个变体，其输入空间由 $n$ 比特分组的序列，而不是
$bb(Z)_p$ 中元素的序列组成。一个例子可见练习 7.25。

== Carter-Wegman MAC

在本节中，我们将提出一个和之前不同的范式来构建安全的 MAC 系统。与
PRF(UHF) 组合相比，这个范式能够提供另一种权衡。

回顾一下，在 PRF(UHF) 组合中，当使用 $epsilon.alt$-UHF 时，对手在看到
$Q$ 个签名消息后，破解 MAC 的优势会增长到
$epsilon.alt dot.op Q^2 \/ 2$。因此，为了确保签名多条消息时的安全性，$epsilon.alt$-UHF
的 $epsilon.alt$ 必须足够小，以便使 $epsilon.alt dot.op Q^2 \/ 2$
也很小。但这也可能会损害像 $H_(upright(p o l y))$ 这样的
$epsilon.alt$-UHF 的性能，因为 $epsilon.alt$
越小，哈希函数的计算速度就越慢。比如说，假设我们要求在签署了 $Q = 2^32$
条消息后，对手破解 MAC 的优势仍然不超过 $2^(- 64)$，那么 $epsilon.alt$
的值最大就只能是 $1 \/ 2^127$。

我们的第二个 MAC 范式，称为 Carter-Wegman MAC，保持了与 PRF(UHF)
组合相同的安全级别，但是 $epsilon.alt$
要大得多。在参数和上面的例子相同的情况下，$epsilon.alt$ 只需要是
$1 \/ 2^64$。这可以显著提升哈希函数的计算速度，尤其是在消息很长的情况下。但是，该构造的缺点是所产生的标签可能比
PRF(UHF) 组合所产生的标签要长。在练习 7.5 中，我们将探索另一种随机化的
MAC 构造，它在 $epsilon.alt$ 相同的条件下实现了与 Carter-Wegman MAC
相同的安全性，但是生成的标签可以更短。

Carter-Wegman MAC 是我们的第一个随机化 MAC
系统实例。它的签名算法是随机性的，也就是说，每条消息都对应着许多条合法的标签。

为了描述 Carter-Wegman MAC，我们首先固定某个大整数 $N$，并设置
$cal(T) := bb(Z)_N$，即大小是 $N$ 的群，且群中的加法被定义为“模 $N$”
的算术运算。我们使用一个哈希函数 $H$ 和一个输出为 $bb(Z)_N$ 上的元素的
PRF $F$：

- $H$ 是一个定义在 $( cal(K)_H \, cal(M) \, cal(T) )$
  上的带密钥哈希函数，

- $F$ 是一个定义在 $( cal(K)_F \, cal(R) \, cal(T) )$ 上的 PRF。

Carter-Wegman MAC，表示为 $cal(I)_(upright(C W))$，接受 $cal(M)$
上的元素作为输入，输出 $cal(R) times cal(T)$ 中的标签。它使用
$cal(K)_H times cal(K)_F$ 中的密钥。由 #strong[$F$ 和 $H$ 派生的
Carter-Wegman MAC] 的工作原理如下（另见图 7.4）：

- 对于密钥 $( k_1 \, k_2 )$ 和消息 $m$，我们定义：

  $S (] ( k_1 \, k_2 ) \, thin m )] :=$
  \
  $r arrow.l^(upright(R)) cal(R)$ \
  $v arrow.l H ( k_1 \, m ) + F ( k_2 \, r ) quad in bb(Z)_N$ \/\/
  #emph[模]$N$#emph[加法] \
  输出 $( r \, v )$

- 对于密钥 $( k_1 \, k_2 )$，消息 $m$ 和标签
  $( r \, v )$，我们定义：

  $V (] ( k_1 \, k_2 ) \, thin m \, thin ( r \, v ) )] :=$
  \
  $v^(*) arrow.l H ( k_1 \, m ) + F ( k_2 \, r ) quad in bb(Z)_N$
  \/\/ #emph[模]$N$#emph[加法] \
  如果 $v = v^(*)$ 就输出 $sans(a c c e p t)$，否则输出
  $sans(r e j e c t)$

#fig("fig:7-4")[
Carter-Wegman MAC 签名算法
]
Carter-Wegman 签名算法中使用了一个随机元
$r in cal(R)$。正如我们将要看到的，集合 $cal(R)$
需要足够大，以使得两条标签使用同一个随机元 $r$ 的概率可忽略不计。

#note[
#strong[一种加密 UHF MAC。]

Carter-Wegman MAC 也可以描述为对哈希函数的输出进行的一种加密。事实上，令
$cal(E) = ( E \, D )$ 为一个密码：
$ E ( k \, m ) := #scale(x: 120%, y: 120%)[{] r arrow.l^(upright(R)) cal(R) \, #h(0em) upright("output ") (] r \, m + F ( k \, r ) )] #scale(x: 120%, y: 120%)[}] quad quad upright("and") quad quad D (] k \, ( r \, c ) )] := c - F ( k \, r ) $
其中，$F$ 是一个定义在 $( cal(K)_F \, cal(R) \, cal(T) )$ 上的 PRF。当
$F$ 是一个安全 PRF 时，这个密码是 CPA 安全的，如例 5.2
所述。那么，Carter-Wegman MAC 可以表示为：

$S (] ( k_1 \, k_2 ) \, thin m )] := E (] k_2 \, H ( k_1 \, m ) )]$

$V (] ( k_1 \, k_2 ) \, thin m \, thin t )] := cases(delim: "{", sans(a c c e p t) \, & upright("if ") D ( k_2 \, t ) = H ( k_1 \, m ) \,, sans(r e j e c t) \, & upright("otherwise"))$

我们称之为#strong[由 $cal(E)$ 和 $H$ 派生的加密 UHF MAC 系统]。

为什么要对哈希函数的输出进行加密？回顾一下，在 PRF(UHF) 组合 MAC
中，如果对手发现了两条消息 $m_1 \, m_2$ 在哈希函数上有碰撞（即
$H ( k_1 \, m_1 ) = H ( k_1 \, m_2 )$），那么 $m_1$ 的 MAC 和 $m_2$
的 MAC
就是一样的。因此，通过请求许多消息的标签，对手就能识别出在哈希函数上发生碰撞的消息
$m_1$ 和 $m_2$（假设在 PRF 上发生碰撞是不太可能的）。UHF 上的碰撞
$m_1 \, m_2$ 可以暴露出关于哈希函数密钥 $k_1$ 的信息，继而可以完全破坏
MAC。为了防止这种情况，我们必须使用一个足够小的
$epsilon.alt$-UHF，以确保在极高的概率下，对手永远无法找到一个哈希函数的碰撞。相对的，通过使用
CPA
安全的密码对哈希函数的输出进行加密，我们可以确保对手无法了解哈希函数在何时发生了碰撞：即使
$H ( k_1 \, m_1 ) = H ( k_2 \, m_2 )$，$m_1$ 和 $m_2$
的标签也大概率是不同的。这就使得我们可以用一个小得多的 $epsilon.alt$
来维持安全性。

问题在于，即使 $( E \, D )$ 是 CPA 安全的，且 $H$ 是一个
$epsilon.alt$-UHF，加密 UHF MAC
一般也是不安全的。例如，我们将在下面的备注 7.5 中表明，当哈希函数 $H$
被实例化为 $H_(upright(p o l y))$ 时，Carter-Wegma MAC
是不安全的。为了得到一个安全的 Carter-Wegman
MAC，我们需要进一步加强哈希函数
$H$，要求它满足一个更强的属性，即下面将要定义的差异不可预测性。练习 9.16
将会探讨加密 UHF MAC 的其他方面。

]
#note[
#strong[Carter-Wegman MAC 的安全性。]

为了证明 $cal(I)_(upright(C W))$ 的安全性，我们需要哈希函数 $H$
满足一个比一般的 UHF
更强的属性。我们把这个更强的属性称为#strong[差异不可预测性 (difference
unpredicability)]。粗略地说，它意味着对于任意两条不同消息，预测它们哈希值的差异（在
$bb(Z)_N$ 中）是很难的。和之前一样，有一个攻击游戏：

]
#game("7.3", title: "差异不可预测性")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(T) )$ 上的带密钥哈希函数
$H$，其中 $cal(T) = bb(Z)_N$，以及一个给定对手
$cal(A)$，攻击游戏运行如下：

- 挑战者随机选取 $k arrow.l^(upright(R)) cal(K)$，并自己保留 $k$。

- $cal(A)$ 输出两条互不相同的消息 $m_0 \, m_1 in cal(M)$ 和一个值
  $delta in cal(T)$。

如果 $H ( k \, m_1 ) - H ( k \, m_0 ) = delta$，我们就称 $cal(A)$
赢得了该游戏。我们把 $cal(A)$ 就 $H$ 的优势记为
$upright(D U F) sans(a d v) [ cal(A) \, H ]$，即 $cal(A)$
赢得该游戏的概率。

]
#defn("7.5")[
令 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数：

- 如果对于所有对手 $cal(A)$（甚至是非有效的对手），都有
  $upright(D U F) sans(a d v) [ cal(A) \, H ] lt.eq epsilon.alt$，我们就称
  $H$ 是一个 #strong[$epsilon.alt$-约束差异不可预测函数
  ($epsilon.alt$-bounded difference unpredictable function)] 或
  #strong[$epsilon.alt$-DUF]。

- 如果对于某个可忽略不计的 $epsilon.alt$，$H$ 是一个
  $epsilon.alt$-DUF，我们就称 $H$ 是一个#strong[统计性 DUF]。

- 如果对于所有有效对手
  $cal(A)$，$upright(D U F) sans(a d v) [ cal(A) \, H ]$
  都可忽略不计，我们就称 $H$ 是一个#strong[计算性 DUF]。

]
#rem("7.3")[
需要注意的是，由于我们定义的是一个 DUF，为了让讨论更加简单，摘要空间
$cal(T)$ 必须形如 $bb(Z)_N$，其中的 $N$
是某个整数。更一般地，我们可以为一个带密钥哈希函数定义一个差异不可预测的概念，其摘要空间配备一个适当的差异算子（用抽象代数的语言来说，$cal(T)$
应该是一个#emph[阿贝尔群]）。除了 $bb(Z)_N$，另一个流行的摘要空间是所有
$n$ 比特序列的集合，即
${ 0 \, 1 }^n$，相对应的差异算子为异或操作。在这种情况下，我们使用术语
#strong[$epsilon.alt$-XOR-DUF] 和统计性/计算性 #strong[XOR-DUF] 来和
$epsilon.alt$-DUF 和统计性/计算性 DUF 对应。

]
当 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数时，$epsilon.alt$-DUF 属性的另一种描述如下：

#emph[对于每个不同消息对 $m_0 \, m_1 in cal(M)$ 和每个
$delta in cal(T)$，不等式
$Pr [ H ( k \, m_1 ) - H ( k \, m_0 ) = delta ] lt.eq epsilon.alt$
都成立。这里，概率在对 $k in cal(K)$ 的随机选择上。]

显然，如果 $H$ 是一个 $epsilon.alt$-DUF，那么它也是一个
$epsilon.alt$-UHF：一个 UHF 对手可以被转换成一个DUF
对手，它们能以相同的概率获胜（只要取 $delta = 0$ 即可）。

我们下面举一个统计性 DUF 的简单例子，它与式 (7.3) 中定义的哈希函数
$H_(upright(p o l y))$ 非常类似。回顾一下，$H_(upright(p o l y))$
是一个定义在 $( bb(Z)_p \, ( bb(Z)_p )^(lt.eq ell) \, bb(Z)_p )$
上的 UHF。它显然不是一个 DUF：对于 $a in bb(Z)_p$，置
$m_0 := ( a )$，$m_1 := ( a + 1 )$，那么 $m_0$ 和 $m_1$ 都是
$bb(Z)_p$ 上的长为 $1$ 的元组。于是，对于每个密钥 $k$，我们都有：
$ H_(upright(p o l y)) ( k \, m_1 ) - H_(upright(p o l y)) ( k \, m_0 ) = ( k + a + 1 ) - ( k + a ) = 1 $
这就让攻击者赢得了 DUF 攻击游戏。

简单修改一下 $H_(upright(p o l y))$ 就能够得到一个好的 DUF。对于一条消息
$m = ( a_1 \, a_2 \, dots.h \, a_v ) in bb(Z)_p^(lt.eq ell)$ 和密钥
$k in bb(Z)_p$，定义一个新的哈希函数
$H_(upright(x p o l y)) ( k \, m )$ 如下：
#eqn("7.23")[$ H_(upright(x p o l y)) := k dot.op H_(upright(p o l y)) ( k \, m ) = k^(v + 1) + a_1 k^v + a_2 k^(v - 1) + dots.h.c + a_v k in bb(Z)_p $]
#lem("7.8")[
式 (7.23) 中定义的
$( bb(Z)_p \, ( bb(Z)_p )^(lt.eq ell) \, bb(Z)_p )$ 上的函数
$H_(upright(x p o l y))$ 是一个 $( ell + 1 ) \/ p$-DUF。

]
#proof[
考虑 $( bb(Z)_p )^(lt.eq ell)$ 上的两条互不相同的消息
$m_0 = ( a_1 \, dots.h \, a_u )$ 和 $m_1 = ( b_1 \, dots.h \, b_v )$
以及一个任意的值 $delta in bb(Z)_p$。我们想要证明
$Pr [ H_(upright(x p o l y)) ( k \, m_1 ) - H_(upright(x p o l y)) ( k \, m_0 ) = delta ] lt.eq ( l + 1 ) \/ p$，这里的概率定义在
$bb(Z)_p$ 中随机选择的密钥 $k$ 上。正如引理 7.2 的证明那样，输入值 $m_0$
和 $m_1$ 定义了 $bb(Z)_p [ X ]$ 上的两个多项式 $f ( X )$ 和
$g ( X )$，就像式 (7.4) 中的那样。然而，当且仅当 $k$ 是多项式
$X ( g ( X ) - f ( X ) ) - delta$
的根时，$H_(upright(x p o l y)) ( k \, m_1 ) - H_(upright(x p o l y)) ( k \, m_0 ) = delta$
才成立，而前者是一个最高 $ell + 1$ 阶的非零多项式，因而最多有 $ell + 1$
个 $bb(Z)_p$ 上的根。因此，选出一个这样的 $k$ 的概率最多是
$( l + 1 ) \/ p$。

]
#rem("7.4")[
通过将所有的算术运算从 $bb(Z)_p$ 移到有限域 $upright(G F) ( 2^n )$
上，我们就可以使得 $H_(upright(x p o l y))$ 能够对 $n$
比特分组进行操作。与引理 7.8
中的分析类似，我们能够证明，这样构造出来的哈希函数是一个
$( l + 1 ) \/ 2^n$-XOR-DUF。

]
我们下面来看看对 Carter-Wegman 构造的安全分析。

#thm("7.9", title: "Carter-Wegman 的安全性")[
令 $F$ 是一个定义在 $( cal(K)_F \, cal(R) \, cal(T) )$ 上的安全的
PRF，其中 $| cal(R) |$ 是超多项式的。令 $H$ 是一个定义在
$( cal(K)_H \, cal(M) \, cal(T) )$ 上的计算性 DUF。那么由 $F$ 和 $H$
派生的 Carter-Wegman MAC $cal(I)_(upright(C W))$ 是一个安全的 MAC。

特别地，对于任意按照攻击游戏 6.1 攻击 $cal(I)_(upright(C W))$ 的 MAC
对手 $cal(A)$，都必然存在一个 PRF 对手 $cal(B)_F$ 和一个 DUF 对手
$cal(B)_H$，其中 $cal(B)_F$ 和 $cal(B)_F$ 都是围绕 $cal(A)$
的基本包装器，满足：

#eqn("7.24")[$ upright(M A C) sans(a d v) [ cal(A) \, cal(I)_(upright(C W)) ] lt.eq upright(P R F) sans(a d v) [ cal(B)_F \, F ] + upright(D U F) sans(a d v) [ cal(B)_H \, H ] + frac(Q^2, 2 | cal(R) |) + frac(1, | cal(T) |) $]
]
#rem("7.5")[
为了理解为什么 $H$ 需要是一个
DUF，我们不妨先假设它不是。特别地，假设我们很容易在不知道 $k_1$
的情况下找到互不相同的 $m_0 \, m_1 in cal(M)$ 以及 $delta in cal(T)$
使得
$H ( k_1 \, m_1 ) = H ( k_1 \, m_0 ) + delta$。然后，对手就可以请求消息
$m_0$ 的标签，并得到 $( r \, v )$，满足
$v = H ( k_1 \, m_0 ) + F ( k_2 \, r )$。由于：
$ v = H ( k_1 \, m_0 ) + F ( k_2 \, r ) quad arrow.r.double quad v + delta = H ( k_1 \, m_1 ) + F ( k_2 \, r ) $
所以标签 $( r \, v + delta )$ 是 $m_1$
的一个有效标签。因此，$(] m_1 \, ( r \, v + delta ) )]$
就是 $cal(I)_(upright(C W))$ 上的一个存在性伪造。这表明，当哈希函数 $H$
被实例化为 $H_(upright(p o l y))$ 时，Carter-Wegman MAC 很容易被破解。

]
#rem("7.6")[
我们还可以注意到，式 (7.24) 中的 $Q^2 \/ 2 | cal(R) |$
项对应的是两个签名查询产生相同随机元的概率。事实上，如果发生这样的碰撞，对于某些
DUF（包括 $H_(upright(p o l y))$），Carter-Wegman MAC
可能会被完全破解------见练习 7.13 和 7.14。

]
#proof[
令 $cal(A)$ 是一个就 $cal(I)_(upright(C W))$ 进行攻击游戏 6.1 的有效 MAC
对手。我们下面推导
$upright(M A C) sans(a d v) [ cal(A) \, cal(I)_(upright(C W)) ]$
的上界。同之前一样，我们首先用一个真随机函数
$f in upright(F u n s) [ cal(R) \, cal(T) ]$ 替换底层的安全 PRF
$F$，并论证这不会使对手的优势发生很大变化。然后我们表明，只有以下三种情况可以使对手产生一个伪造的消息-标签对，而且每种情况发生的概率都很小：

+ 挑战者可能不走运，他恰好选取了同一个随机元 $r in cal(R)$
  来应答两个不同的签名查询。这种情况发生的概率最大是
  $Q^2 \/ ( 2 | cal(R) | )$。

+ 对手可能输出一个仿冒 MAC
  $(] m \, ( r \, v ) )]$，其中
  $r in cal(R)$ 是一个新的随机元，它从来没有被用来应答 $cal(A)$
  的签名查询。那么，$f ( r )$ 与 $cal(A)$ 的观察无关，因而，等式
  $v = H ( k_1 \, m ) + f ( r )$ 将以最大 $1 \/ | cal(T) |$
  的概率成立。

+ 对手可能输出一个仿冒 MAC
  $(] m \, ( r \, v ) )]$，其中
  $r = r_j$，且
  $(] m_j \, ( r_j \, v_j ) )]$
  是某个唯一确定的消息-标签对。但此时：
  $ v_j = H ( k_1 \, m_j ) + f ( r_j ) quad upright("and") quad v = H ( k_1 \, m ) + f ( r_j ) $
  用左式减去右式，$f ( r_j )$ 项就被消去了，我们可得：
  $ v_j - v = H ( k_1 \, m_j ) - H ( k_1 \, m ) $ 由于 $H$
  是一个计算性 DUF，所以对手找到这种关系的概率可忽略不计。

]
#proof[
为了让上面的直观论证更加严谨，我们考虑 $cal(A)$
在下面三个密切相关的游戏中的行为。对于 $j = 0 \, 1 \, 2$，我们定义 $W_j$
为 $cal(A)$ 赢得游戏 $j$ 的事件。游戏 $0$ 将和就 $cal(I)$ 的攻击游戏 6.1
完全相同。接下来，我们依次对每个游戏稍作修改，并论证对手无法发现这些修改。最后，我们论证
$Pr [ W_3 ]$ 可忽略不计，这也就证明了 $Pr [ W_0 ]$
也是可忽略不计的，而这正是定理所要求的。

#strong[游戏 $upright(bold(0))$]。 我们首先详细描述攻击游戏 6.1 中就
$cal(I)_(upright(C W))$
的挑战者。在这个描述中，我们假设对手在攻击游戏的某个特定的执行中实际发起了
$s$ 次签名查询，且 $s$ 不大于 $Q$。

初始化： \
选取
$k_1 arrow.l^(upright(R)) cal(K)_H$，$k_2 arrow.l^(upright(R)) cal(K)_F$
\
选取
$r_1 \, dots.h \, r_Q arrow.l^(upright(R)) cal(R)$\/\/#emph[准备游戏所需的随机元]
\
当收到第 $i$ 个签名查询 $m_i in cal(M)$ ($i = 1 \, dots.h \, s$) 时： \
令 $v_i arrow.l H ( k_1 \, m_i ) + F ( k_2 \, r_i ) in cal(T)$ \
将 $( r_i \, v_i )$ 发送给对手 \
当收到伪造尝试
$( m \, ( r \, v ) ) in.not { ( m_1 \, ( r_1 \, v_1 ) ) \, dots.h \, ( m_s \, ( r_s \, v_s ) ) }$
时： \
如果 $v = H ( k_1 \, m ) + F ( k_2 \, r )$： \
则输出“赢” \
否则输出“输”

于是，根据构造，我们有：
#eqn("7.25")[$ upright(M A C) sans(a d v) [ cal(A) \, cal(I)_(upright(C W)) ] = Pr [ W_0 ] $]
#strong[游戏 $upright(bold(1))$]。
接下来，与之前一样，我们打出“PRF牌”，用
$upright(F u n s) [ cal(R) \, cal(T) ]$ 中的一个真随机函数 $f$
代替函数 $F ( k_2 \, dot.op )$，我们用一个忠实的侏儒来实现它（如 4.4.2
小节）。因此，游戏 $1$ 中，我们的挑战者的工作方式如下：

初始化： \
选取 $k_1 arrow.l^(upright(R)) cal(K)_H$ \
选取
$r_1 \, dots.h \, r_Q arrow.l^(upright(R)) cal(R)$\/\/#emph[准备游戏所需的随机元]
\
选取
$u'_0 \, u'_1 \, dots.h \, u'_Q arrow.l^(upright(R)) cal(T)$\/\/#emph[准备$f$的默认输出]
\
当收到第 $i$ 个签名查询 $m_i in cal(M)$ ($i = 1 \, dots.h \, s$) 时： \
令 $u_i arrow.l u'_i$ \
($1$) 如果存在某个 $j < i$ 使得 $r_j = r_i$，就令 $u_i arrow.l u_j$ \
令 $v_i arrow.l H ( k_1 \, m_i ) + u_i in cal(T)$ \
将 $( r_i \, v_i )$ 发送给对手 \
当收到伪造尝试
$( m \, ( r \, v ) ) in.not { ( m_1 \, ( r_1 \, v_1 ) ) \, dots.h \, ( m_s \, ( r_s \, v_s ) ) }$
时： \
($2$) 如果存在某个 $j = 1 \, dots.h \, s$ 使得 $r = r_j$： \
则令 $u arrow.l u_j$ \
否则令 $u arrow.l u'_0$ \
如果 $v = H ( k_1 \, m ) + u$： \
则输出“赢” \
否则输出“输”

对于 $i = 1 \, dots.h \, Q$，值 $u'_i$ 是为 $u_i = f ( r_i )$
事先选定的默认随机值。标有 ($1$) 和 ($2$)
的两行测试确保我们的侏儒是忠实的，即我们确实模拟了一个
$upright(F u n s) [ cal(R) \, cal(T) ]$ 上的函数。在 ($2$)
中，如果$u = f ( r )$已经被定义过了，我们就使用这个值；否则，我们就使用新的随机值$u'_0$来表示$u$。

和之前一样，我们可以证明，存在一个与 $cal(A)$ 一样有效的 PRF 对手
$cal(B)_F$，使得：
#eqn("7.26")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_1 ] - Pr [ W_0 ] #scale(x: 120%, y: 120%)[|] = upright(P R F) sans(a d v) [ cal(B)_F \, F ] $]
#strong[游戏 $upright(bold(2))$]。
我们让我们的侏儒变得健忘。我们通过删去挑战者的逻辑中标有 ($1$)
的那一行来做到这一点。此外，我们在标有 ($2$)
的那一行之前插入下面的特殊测试：

如果存在某个
$1 lt.eq i lt.eq j lt.eq s$使得$r_i = r_j$，就输出“输”（并停机）

令 $Z$ 为存在某个 $1 lt.eq i lt.eq j lt.eq Q$ 使得 $r_i = r_j$
成立的事件。根据联合约束，我们可知$Pr [ Z ] lt.eq Q^2 \/ ( 2 | cal(R) | )$。此外，如果
$Z$ 没有发生，那么游戏 $1$ 和游戏 $2$
的进程就完全相同。因此，根据差分引理（定理 4.7），我们可得：
#eqn("7.27")[$ #scale(x: 120%, y: 120%)[|] Pr [ W_2 ] - Pr [ W_1 ] #scale(x: 120%, y: 120%)[|] lt.eq Pr [ Z ] lt.eq Q^2 \/ ( 2 | cal(R) | ) $]
为了约束 $Pr [ W_2 ]$，我们将 $W_2$ 分解成两个事件：

- 事件 $W'_2$：$cal(A)$ 在游戏 $2$ 中获胜，且存在 $j = 1 \, dots.h \, s$
  使得 $r = r_j$；

- 事件 $W''_2$：$cal(A)$ 在游戏 $2$ 中获胜，且对于所有的
  $j = 1 \, dots.h \, s$ 都有 $r eq.not r_j$。

于是，我们有
$W_2 = W'_2 union W''_2$。因此，我们只需要单独分析这两个事件即可，因为：
#eqn("7.28")[$ Pr [ W_2 ] lt.eq Pr [ W'_2 ] + Pr [ W''_2 ] $]
我们先考虑 $W''_2$。如果出现这种情况，则有 $u = u'$，并且
$v = u + H ( k_1 \, m )$；也就是说
$u'_0 = v - H ( k_1 \, m )$。但由于 $u'_0$ 和 $v - H ( k_1 \, m )$
相互独立，这发生的概率为 $1 \/ | cal(T) |$。所以，我们有：
#eqn("7.29")[$ Pr [ W''_2 ] lt.eq 1 \/ | cal(T) | $]
接下来，考虑 $W'_2$。在这里，我们的目标是说明，对于一个与 $cal(A)$
一样有效的 DUF 对手 $cal(B)_F$，有：
#eqn("7.30")[$ Pr [ W'_2 ] lt.eq upright(D U F) sans(a d v) [ cal(B)_H \, H ] $]
为此，考虑一下，如果 $cal(A)$ 在游戏 $2$ 中获胜，并且存在某个
$j = 1 \, dots.h \, s$ 使得 $r = r_j$，会发生什么。由于 $cal(A)$
获胜，并且我们在游戏 $2$ 中标有 ($2$) 的那一行之前插入了特殊测试，因此
$r_1 \, dots.h \, r_s$ 的值必然是各不相同的，故而只存在一个这样的索引
$j$，并且 $u = u_j$。因此，我们有下面这两个等式：
$ v_j = H ( k_1 \, m_j ) + u_j quad upright("and") quad v = H ( k_1 \, m ) + u_j $
将两式相减，我们可得：
#eqn("7.31")[$ v_j - v = H ( k_1 \, m_j ) - H ( k_1 \, m ) $]
我们声称 $m eq.not m_j$。事实上，如果 $m = m_j$，则式 (7.31) 就意味着
$v = v_j$，进而有
$( m \, ( r \, v ) ) = ( m_j \, ( r_j \, v_j ) )$；然而，由于我们已经要求
$cal(A)$
不能提交之前已经提交过的签名作为伪造尝试，所以这是不可能发生的。

所以，如果事件 $W'_2$ 发生，则必有 $m eq.not m_j$，并且式 (7.31)
成立。但请注意，在游戏 $2$ 中，挑战者的应答与 $k_1$
完全无关，因此我们可以很容易地将 $cal(A)$ 转化为 DUF 对手
$cal(B)_H$，它在攻击游戏 7.3 中获胜的概率至少为 $Pr [ W'_2 ]$。对手
$cal(B)_H$ 的工作原理如下：它与 $cal(A)$ 交互，并模拟游戏 $2$
中的挑战者，简单地用一对随机的 $( r_i \, v_i ) in cal(R) times cal(T)$
来回应每一个签名查询；当 $cal(A)$ 输出它的伪造尝试
$( m \, ( r \, v ) )$ 时，$cal(B)_H$ 检查是否存在某个
$j = 1 \, dots.h \, s$ 使得 $r = r_j$ 且 $m eq.not m_j$
成立；如果确实如此，$cal(B)_H$ 就输出三元组
$( m_j \, m \, v_j - v )$。现在，式 (7.30) 中的约束就很清楚了。

根据式 (7.25)，(7.26)，(7.27)，(7.28)，(7.29) 和
(7.30)，可证得该定理。

]
=== 将 Carter-Wegman 与多项式 UHF 一起使用

如果我们想在基于多项式的 DUF（如 $H_(upright(x p o l y))$）中使用
Carter-Wegman 构造，我们就必须进行一些调整，使得哈希函数的摘要空间与 PRF
的输出空间相等。同样地，问题在于，在我们的例子中，$H_(upright(x p o l y))$
的输出在 $bb(Z)_p$ 中，而对于典型的实现，PRF 的输出是 $n$ 比特的分组。

与我们在 7.3.2 小节中所做的类似，我们可以选择一个仅比 $2^n$
稍大一点的素数作为 $p$。这样，我们就可以将哈希函数的输入也看作是 $n$
比特的分组。练习 7.23 的 (d)
部分将展示如何做到这一点。我们也可以使用一个比 $2^n$ 稍小一点的素数
$p$（见练习 7.23 的 (a)
部分），但这不太方便，因为哈希函数的输入必须被拆分成不大于 $n$
的分组。另外，我们也可以使用 $H_(upright(x p o l y))$
的一种变体，其中所有的算术运算都在有限域 $upright(G F) ( 2^n )$
上，如备注 7.4 所述。

== 基于nonce的MAC

在Carter-Wegman构造（见 7.4
节）中，我们只要求随机元满足一个基本属性，即它们是各不相同的。这就促使我们研究基于
nonce 的MAC，它其实就是对基于 nonce 的加密（见 5.5
节）的一种类比。这种方法不仅可以减少标签的大小，还可以提高安全性。

#strong[基于 nonce 的 MAC] 与普通的 MAC 类似，由一对#emph[确定性]算法
$S$ 和 $V$
组成，分别用于签署和验证标签。然而，这些算法还需要一个额外的输入
$cal(N)$，称为 nonce，它位于一个 #strong[nonce
空间] $cal(N)$ 中。算法 $S$ 和 $V$ 的工作方式如下：

- $S$ 接受一个密钥 $k in cal(K)$，一条消息 $m in cal(M)$ 和一个 nonce
  $cal(N) in cal(N)$ 作为输入，输出一个标签
  $t in cal(T)$。

- $V$ 接受四个值 $k , m , t , cal(N)$ 作为输入，其中
  $k$ 是一个密钥，$m$ 是一条消息，$t$ 是一个标签，而
  $cal(N)$ 是一个 nonce。它输出
  $sans(a c c e p t)$ 或 $sans(r e j e c t)$。

我们称基于 nonce 的 MAC 定义在
$( cal(K) , cal(M) , cal(T) , cal(N) )$
上。和之前一样，我们要求，#emph[只要 $S$ 和 $V$ 被赋予相同的
nonce]，那么由 $S$ 生成的标签总是会被 $V$ 接受。MAC
必须满足下面所述的#strong[正确性属性]：对于所有的密钥 $k$，所有的消息
$m$ 以及所有的 nonce
$cal(N) in cal(N)$，都有： $ Pr [ V ( k , thin m , thin S ( k , m , cal(N) ) , thin cal(N) ) = sans("accept") ] = 1 $

正如 5.5
节所述，为了确保安全性，发送方应避免（在同一密钥上）使用两次相同的
nonce。如果发送方能够维护状态，那么它就可以用一个简单的计数器来实现
nonce。此外，它也可以随机选择 nonce，只要 nonce
空间足够大，它就可以确保两次产生相同 nonce 的概率可忽略不计。

=== 安全的基于 nonce 的 MAC

当 nonce 是由对手选取的时候，基于 nonce 的 MAC
在选择消息攻击下必然是存在性不可伪造的。然而，对手决不可以使用以前曾经被使用过的
nonce 来请求标签。这抓住了一个想法，即只要 nonce
不被重复使用，就可以由任意的选取得到。基于 nonce 的 MAC
的安全性由下面的攻击游戏定义。

#game("7.4", title: "基于 nonce 的 MAC 的安全性")[
对于一个定义在 $( cal(K) , cal(M) , cal(T) , cal(N) )$
上的给定的基于 nonce 的 MAC 系统 $cal(I) = ( S \, V )$
以及一个给定对手 $cal(A)$，攻击游戏运行如下：

- 挑战者随机选取一个 $k arrow.l^(upright(R)) cal(K)$。

- $cal(A)$ 对挑战者发起多次查询。对于 $i = 1 \, 2 \, dots.h$，第 $i$
  次签名查询是一个数对 $( m_i , cal(N)_i )$，其中
  $m_i in cal(M)$，$cal(N)_i in cal(N)$。我们要求，对于所有的
  $j < i$，都有
  $cal(N)_i eq.not cal(N)_j$。挑战者计算
  $t_i arrow.l^(upright(R)) S ( k , m_i , cal(N)_i )$，并将
  $t_i$ 发送给 $cal(A)$。

- 最终，$cal(A)$
  输出一个候选的伪造三元组$( m , t , cal(N) ) in cal(M) times cal(T) times cal(N)$，其中：
  $ ( m , t , cal(N) ) in.not { ( m_1 , t_1 , cal(N)_1 ) , thin ( m_2 , t_1 , cal(N)_2 ) , thin dots.h } $

如果$V ( k , m , t , cal(N) ) = sans("accept")$，我们就称
$cal(A)$ 赢得了该游戏。我们将 $cal(A)$ 就 $cal(I)$ 的优势定义为
$upright(n M A C) sans(a d v) [ cal(A) \, cal(I) ]$，即 $cal(A)$
赢得该游戏的概率。

]
#defn("7.6")[
如果对于所有的有效对手
$cal(A)$，$upright(n M A C) sans(a d v) [ cal(A) \, cal(I) ]$
的值都可忽略不计，我们就称基于 nonce 的 MAC 系统 $cal(I)$ 是安全的。

]
#note[
#strong[基于 nonce 的 Carter-Wegman MAC。]

Carter-Wegman MAC（见 7.4 节）可以被重构为一个基于 nonce 的
MAC：我们简单地将随机元 $r in cal(R)$ 视作一个
nonce，将它作为输入，而不是标签的一个随机生成的部分，提供给签名算法。使用
7.4 节中的符号，这样的 MAC 系统就形如： $ S((k_1, k_2), m, cal(N)) := H(k_1, m) + F(k_2, cal(N)) \ V((k_1, k_2), m, t, cal(N)) := cases(delim: "{", "accept" & "若" t = S((k_1, k_2), m, cal(N)), "reject" & "否则") $ 我们可以得到下面的安全定理，它是定理 7.9 的一个基于
nonce 的版本。该定理的证明与定理 7.9 基本相同。

]
#thm("7.10")[
使用定理 7.9 中的符号，我们有以下约束：
$ upright(n M A C) sans(a d v) [ cal(A) \, cal(I)_(upright(C W)) ] lt.eq upright(P R F) sans(a d v) [ cal(B)_F \, F ] + upright(D U F) sans(a d v) [ cal(B)_H \, H ] + frac(1, | cal(T) |) $

]
这个约束比式 (7.24) 要严格得多：$Q^2$
这一项已经没有了。当然，它之所以消失了，是因为我们坚持同一个 nonce
不会被使用两次。如果 nonce 实际上是由签名者随机生成的，那么 $Q^2$
项就仍然需要加回来；然而，如果签名者将 nonce
作为一个计数器来实现，那么我们就可以避免 $Q^2$
这项------唯一的要求是签名者不会签署超过 $| cal(R) |$ 个值。关于 $F$
的实现，请参见练习 7.12，该练习探讨了一个比较具体的问题。

与备注 7.6 中的讨论类似，当使用基于 nonce 的 Carter-Wegman MAC
时，至关重要的是 nonce
不能被重复用于不同的消息上。如果发生这种情况，Carter-Wegman MAC
就可能会被完全破坏------见练习 7.13 和 7.14。

== 无条件安全的一次性MAC

在第2章中，我们看到，只要密钥只被用于加密单一消息，一次性密码本就能提供无条件的安全性。即使是以指数级时间运行的算法也不能打破一次性密码本的语义安全性。不幸的是，如果密钥被使用超过一次，其安全性就完全丧失了。

在本节中，我们对 MAC
提出一个类似的问题：如果密钥只被用来为单条消息提供完整性，那么，我们能否建立一个无条件安全的“一次性
MAC”？

我们可以使用为定义 MAC 安全性的标准 MAC 攻击游戏 6.1 来模拟一次性
MAC。为了捕捉 MAC
的一次性属性，我们允许对手只发出#emph[一个]签名查询。我们用
$upright(M A C)_1 sans(a d v) [ cal(A) \, cal(I) ]$
来表示对手在这个受限的游戏中的优势。这个游戏抓住了这样一个事实，即对手只能看到一个信息-标签对，然后试图用这个数对构造一个存在性伪造。

无条件安全意味着，$upright(M A C)_1 sans(a d v) [ cal(A) \, cal(I) ]$
对所有对手 $cal(A)$
来说都是可忽略不计的，即使是计算性无界的对手。在本节中，我们将展示如何使用哈希函数来实现有效且无条件安全的一次性
MAC。

=== 成对不可预测函数

令 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数。直观地说，如果下述情况对随机选出的密钥 $k in cal(K)$
成立，那么 $H$ 就是一个#strong[成对不可预测函数 (pairwise unpredictable
function)]：给定值$H ( k \, m_0 )$，对于任意
$m_1 eq.not m_0$，都很难预测
$H ( k \, m_1 )$。和之前一样，我们用一个攻击游戏来严格定义这个概念。

#game("7.5", title: "成对不可预测性")[
对于一个定义在 $( cal(K) \, cal(M) \, cal(T) )$ 上的带密钥哈希函数 $H$
以及一个给定对手 $cal(A)$，攻击游戏运行如下：

- 挑战者随机选取一个 $k arrow.l^(upright(R)) cal(K)$，并自己保留 $k$。

- $cal(A)$ 向挑战者发送一条消息 $m_0 in cal(M)$，挑战者应答
  $t_0 = H ( k \, m_0 )$。

- $cal(A)$ 输出 $( m_1 \, t_1 ) in cal(M) times cal(T)$，其中
  $m_1 eq.not m_0$。

如果 $t_1 = H ( k \, m_1 )$，我们就称 $cal(A)$ 赢得了该游戏。我们将
$cal(A)$ 就 $H$ 的优势记为
$upright(P U F) sans(a d v) [ cal(A) \, H ]$，即 $cal(A)$
赢得该游戏的概率。

]
#defn("7.7")[
如果对于所有对手 $A$（甚至是非有效对手），都有
$upright(P U F) sans(a d v) [ cal(A) \, H ] lt.eq epsilon.alt$，我们就称
$H$ 是一个 #strong[$epsilon.alt$-约束成对不可预测函数
($epsilon.alt$-bounded pairwise unpredictable function)]，简称
#strong[$epsilon.alt$-PUF]。

]
显然，如果 $H$ 是一个$epsilon.alt$-PUF，那么 $H$ 也是一个
$epsilon.alt$-UHF；此外，如果 $cal(T)$ 形如 $bb(Z)_N$（或者像备注 7.3
中那样是一个阿贝尔群），那么 $H$ 也是一个 $epsilon.alt$-DUF。

=== 构建不可预测函数

到目前为止，我们知道，任何 $epsilon.alt$-PUF 也都是
$epsilon.alt$-DUF，反之亦然（见练习 7.28）。然而，我们表明，任何
$epsilon.alt$-DUF 都可以被调整成为一个
$epsilon.alt$-PUF。这种调整需要增加密钥的长度。

令 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的哈希函数，其中 $cal(T) = bb(Z)_N$，$N$
为某个函数。下面，我们建立一个新的哈希函数 $H'$，它由 $H$
派生而来，且其输入空间与输出空间与 $H$ 相同，但其密钥空间是
$cal(K) times cal(T)$。函数 $H'$ 的定义如下：
#eqn("7.32")[$ H' (] ( k_1 \, k_2 ) \, thin m )] = H ( k_1 \, m ) + k_2 quad in cal(T) $]
#lem("7.11")[
如果 $H$ 是一个 $epsilon.alt$-DUF，那么 $H'$ 也是一个
$epsilon.alt$-PUF。

]
#proof[
令 $cal(A)$ 是一个攻击 $H'$ 的对手，行为与一个 PUF 相似。$cal(A)$
发起一个查询 $m_0$，然后收到 $t_0 := H ( k_1 \, m_0 ) + k_2$
作为应答。注意到 $t_0$ 均匀分布在 $cal(T)$ 上，并且与 $k_1$
无关。更重要的是，如果 $cal(A)$ 对 $H ( k_1 \, m_1 ) + k_2$ 的预测值
$t_1$ 是正确的，那么 $t_1 - t_0$ 就是差值
$H ( k_1 \, m_1 ) - H ( k_1 \, m_0 )$ 的正确预测值。

因此，我们可以定义一个 DUF 对手 $cal(B)$ 如下：它运行 $cal(A)$，当
$cal(A)$ 提交其查询 $m_0$ 时，$cal(B)$ 应答一个随机的
$t_0 in cal(T)$；当 $cal(A)$ 输出 $( m_1 \, t_1 )$ 时，对手 $cal(B)$
输出 $( m_0 \, m_1 \, t_1 - t_0 )$。显然有：
$ upright(P U F) sans(a d v) [ cal(A) \, H' ] lt.eq upright(D U F) sans(a d v) [ cal(B) \, H ] lt.eq epsilon.alt $

]
特别是，引理 7.11 展示了如何将式 (7.23) 中定义的函数
$H_(upright(x p o l y))$ 转换成一个
$( l + 1 ) \/ p$-PUF。我们可以得到下面这个定义在
$( bb(Z)_p^2 \, thin bb(Z)_p^(lt.eq ell) \, thin bb(Z)_p )$
上的带密钥哈希函数：
#eqn("7.33")[$ H'_(upright(x p o l y)) (] ( k_1 \, k_2 ) \, thin ( a_1 \, dots.h \, a_v ) )] := k_1^(v + 1) + a_1 k_1^v + dots.h.c + a_v k_1 + k_2 $]
=== 从 PUF 到无条件安全的一次性 MAC

现在，让我们回到建立无条件安全的一次性 MAC 的问题上。事实上，PUF
正好是一个非常适合这项工作的工具。

令 $H$ 是一个定义在 $( cal(K) \, cal(M) \, cal(T) )$
上的带密钥哈希函数。我们可以用 $H$ 来定义#strong[由 $H$ 派生]的 MAC 系统
$cal(I) = ( S \, V )$：

$S ( k \, thin m ) := H ( k \, thin m )$

$V ( k \, thin m \, thin t ) := cases(delim: "{", sans(a c c e p t) \, & upright("if ") H ( k \, m ) = t, sans(r e j e c t) \, & upright("otherwise"))$

下面的定理表明，PUF 是一次性密码本在 MAC
中的类比，因为两者都为一次性的使用提供了无条件的安全性。从定义就可以直接得到对该结论的证明。

#thm("7.12")[
令 $H$ 是一个$epsilon.alt$-PUF，$cal(I)$ 是由 $H$ 派生的 MAC
系统，那么对于所有的对手 $cal(A)$（甚至是非有效的对手），我们都有
$upright(M A C)_1 sans(a d v) [ cal(A) \, cal(I) ] lt.eq epsilon.alt$。

]
7.6.2 小节中的 PUF 构造与 Carter-Wegman MAC 非常相似。唯一的区别是 PRF
被一个真随机的填充 $k_2$ 所取代。因此，定理 7.12 表明，带有真随机填充的
Carter-Wegman MAC 也是一个无条件安全的一次性 MAC。

== 一个有趣的应用：计时攻击

待写。

== 笔记

对文献的引用有待补充。

== 练习

#exer("7.1")[

]
#exer("7.2")[

]
#exer("7.3")[

]
#exer("7.4")[

]
#exer("7.5")[

]
#exer("7.6")[

]
#exer("7.7")[

]
#exer("7.8")[

]
#exer("7.9")[

]
#exer("7.10")[

]
#exer("7.11")[

]
#exer("7.12")[

]
#exer("7.13")[

]
#exer("7.14")[

]
#exer("7.15")[

]
#exer("7.16")[

]
#exer("7.17")[

]
#exer("7.18")[

]
#exer("7.19")[

]
#exer("7.20")[

]
#exer("7.21")[

]
#exer("7.22")[

]
#exer("7.23")[

]
#exer("7.24")[

]
#exer("7.25")[

]
#exer("7.26")[

]
#exer("7.27")[

]
#exer("7.28")[

]
#exer("7.29")[

]
#exer("7.30")[

]
